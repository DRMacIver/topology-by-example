---
value: true
status: lean
lean: TopologyByExample.IteratedBing.ultranormal
---
Let $F,G$ be disjoint closed subsets of $X$. We define a separator
one level at a time, using a single coordinate to record the preceding
choice. Put $C_0=F\cap X_0$ and
$$
C_{n+1}=(F\cap X_{n+1})\cup
\{y\in X_{n+1}\setminus G:(0,C_n)\in y\}.
$$
Then $C=\bigcup_n C_n$ contains $F$ and misses $G$.

If $x\in C_n$, take a finite set of coordinates witnessing openness
of $X\setminus G$ at $x$ and add $(0,C_n)$. Every point of the next
level agreeing with $x$ there misses $G$ and contains $(0,C_n)$,
so belongs to $C_{n+1}$. Thus $C$ is open.

If $x\in X_n\setminus C_n$, start instead with a finite set witnessing
openness of $X\setminus F$ at $x$ and add the same coordinate.
Agreement now forces a point of the next level to lie outside $F$
and omit $(0,C_n)$, so it lies outside $C_{n+1}$. Thus $X\setminus C$
is open as well. $\blacksquare$

In particular, the space is [normal](../../theorems/ultranormal-implies-normal.md).
