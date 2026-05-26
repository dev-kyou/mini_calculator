%{
#undef YYSTYPE
#define YYSTYPE double
double var[26];
#include <stdio.h>
int yylex(void);
int yyerror(char *s); 
%}

%token PROGRAM
%token WRITE
%token LBRACE RBRACE
%token ID EQ
%token PLUS MINUS MULT DIV NUM
%token SEMI

%%

LANG : PROGRAM BLOCK
     ;

BLOCK : LBRACE STATEMENTS RBRACE
      ;

STATEMENTS : STATEMENTS ASTATEMENT
           | ASTATEMENT
           ;

ASTATEMENT : ID EQ E SEMI
             { var[(int)$1-'a'] = $3; }

           | WRITE E SEMI
             { printf("%f\n", $2); }
           ;

E : E PLUS T
      { $$ = $1 + $3; }

  | E MINUS T
      { $$ = $1 - $3; }

  | T
      { $$ = $1; }
  ;

T : T MULT F
      { $$ = $1 * $3; }

  | T DIV F
      { $$ = $1 / $3; }

  | F
      { $$ = $1; }
  ;

F : NUM
      { $$ = $1; }

  | ID
      { $$ = var[(int)$1 - 'a']; }
  ;

%%

#include "lex.yy.c"

int main(){
    yyparse();
    return 0;
}

int yyerror(char *s){
  printf("syntax error!\n");
}
