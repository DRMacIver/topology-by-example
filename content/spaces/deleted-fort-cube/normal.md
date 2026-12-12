---
value: false
status: lean
lean: TopologyByExample.Spaces.DeletedFortCube.not_normalSpace
---
## Proof

The first two coordinate axes are closed in the [deleted cube](index.md)
and disjoint because their common corner has been removed. Suppose
$U,V$ are open neighbourhoods of the two axes. For each point $a$ of
the uncountable discrete space $D$, there are finite sets $E_a,F_a\subset D$
such that
$$
(a,b,c)\in U\quad\text{if }b,c\in D\setminus E_a,
\qquad
(b,a,c)\in V\quad\text{if }b,c\in D\setminus F_a.
$$
Indeed, take basic boxes about $(a,\infty,\infty)$ and
$(\infty,a,\infty)$, using that neighbourhoods of $\infty$ omit
only finitely many points.

Choose a countably infinite $A\subset D$ and take $b$ outside
$\bigcup_{a\in A} E_a$. Choose $a\in A\setminus F_b$, then choose
$c$ outside $E_a\cup F_b$. Now $(a,b,c)\in U\cap V$, so the axes
cannot be separated by disjoint open sets. $\blacksquare$
