#!/usr/bin/perl

use warnings;
use strict;

unless (@ARGV) {
        print <<"END_HELP";
Usage: pwdgen template [number]
where template is a string composed of the following characters:
\tl\tlower case letter\n\tL\tupper case letter\n\tc\tlower case consonant\n\tC\tupper case consonant
\tv\tlower case vowel\n\tV\tupper case vowel\n\tn\tnumber\n\tp\tpunctuation mark\n\ta\tany character
Any character in the template which is not one of those above will be placed in the password 
at the same position.
[number] refers to the number of passwords to generate - this defaults to 10.
END_HELP

        exit(0);
}

my $count;
my $template = $ARGV[0];

if ($ARGV[1] && $ARGV[1] =~ /^\d+$/) {
        $count = $ARGV[1];
} else {
        $count = 10;
}

my @numbers         = (0..9);
my @punctuation     = qw(. ? < > : @ / ! " % ^ & * ( ) - +  = _);
my @loweralpha      = ('a'..'z');
my @upperalpha      = ('A'..'Z');
my @lowerconsonants = qw(b c d f g h j k l m n p q r s t v w x y z);
my @upperconsonants = qw(B C D F G H J K L M N P Q R S T V W X Y Z);
my @lowervowels     = qw(a e i o u);
my @uppervowels     = qw(A E I O U);
my @all             = (@loweralpha, @upperalpha, @numbers, @punctuation);

        # $symbols is a hash reference that maps template characters to references of arrays
        # containing the possible characters for each symbol type. This allows the password
        # generator to look up which set of characters to use for each symbol in the template.
        # For example, 'l' maps to all lowercase letters, 'n' to numbers, 'p' to punctuation, etc.
        # When generating a password, the code can use $symbols->{$char} to get the array reference
        # for the current template character, and then pick a random element from that array.
my $symbols = {
        'n' => \@numbers,         # 'n' = number (0-9)
        'p' => \@punctuation,    # 'p' = punctuation mark
        'l' => \@loweralpha,     # 'l' = lowercase letter
        'L' => \@upperalpha,     # 'L' = uppercase letter
        'c' => \@lowerconsonants,# 'c' = lowercase consonant
        'C' => \@upperconsonants,# 'C' = uppercase consonant
        'v' => \@lowervowels,    # 'v' = lowercase vowel
        'V' => \@uppervowels,    # 'V' = uppercase vowel
        'a' => \@all,            # 'a' = any character (letters, numbers, punctuation)
};

for (1..$count) {
        generate_password();
}

sub generate_password {
        my $password = '';

        # Generate the password by processing each character in the template
        $password =
                join '',
                map {
                        # $_ is the current character from the template string
                        # Check if the character is a special symbol (like 'l', 'L', 'n', etc.)
                        if (exists $symbols->{$_}) {
                                # $symbols->{$_} is a reference to an array of possible characters
                                # rand @{$symbols->{$_}} generates a random index for that array
                                # @{$symbols->{$_}} dereferences the array reference to get the array
                                # rand in scalar context returns a fractional number between 0 and the array size
                                # When used as an array index, Perl automatically truncates it to an integer
                                # So $symbols->{$_}[rand @{$symbols->{$_}}] picks a random element from the array
                                $symbols->{$_}[rand @{$symbols->{$_}}]
                        } else {
                                # If the character is not a special symbol, just use it as-is
                                $_
                        }
                }
                split //, $template; # Split the template into individual characters

                                # If the password contains any character that is NOT a letter, digit, whitespace, or colon,
                                # then wrap the password in double quotes when printing. This helps visually separate passwords
                                # that contain punctuation or special characters, making them easier to copy/paste or distinguish.
                                # The regex [^a-zA-Z\d\s:] matches any character that is NOT:
                                #   - a lowercase or uppercase letter (a-z, A-Z)
                                #   - a digit (\d)
                                #   - whitespace (\s)
                                #   - a colon (:)
                                if ($password =~ m/[^a-zA-Z\d\s:]/) {
                                        print '"' . $password . '"' . "\n"; # Print with quotes if special chars present
                                } else {
                                        print $password . "\n"; # Print plain if only alphanumerics, whitespace, or colon
                                }
}






