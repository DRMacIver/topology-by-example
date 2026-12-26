---
name: Finite words ordered by length and support
arity: 1
lean: "TopologyByExample.ShortWord {arg1}"
notation: 'W({arg1})'
phrase: 'the space of finite words on {arg1}'
---
## Definition

For a space $X$ take all finite words $w=(x_1,\ldots,x_n)$ on
the alphabet $X$, including the empty word. The **support** of a word
is the set of letters occurring in it. Declare $U$ open in $W(X)$ if

* its trace on the words of length $n$ is open in $X^n$ for every $n$,
* whenever $w\in U$, every strictly shorter word whose support is
  contained in that of $w$ also lies in $U$.

These requirements hold for the empty and full sets and are preserved
by arbitrary unions and finite intersections. The product topology is the only condition
on a single length. Each $X^n$ has its product
topology as a subspace, since one can extend any open set there by
taking all the shorter words and none of the longer ones.

## Notation

Write $W_n(A)$ for the words of length at most $n$ whose letters lie
in $A\subseteq X$. This set is finite for finite $A$ and open for open
$A$, by the finite product description.
