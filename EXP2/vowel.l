%{
#include <stdio.h>
%}

%%

[aAeEiIoOuU]     { printf("Entered character is a Vowel\n"); }

[a-zA-Z]         { printf("Entered character is an Alphabet (Consonant)\n"); }

.                { printf("Entered character is not an Alphabet\n"); }

%%

int yywrap()
{
    return 1;
}

int main()
{
    printf("Enter a character: ");
    yylex();
    return 0;
}		