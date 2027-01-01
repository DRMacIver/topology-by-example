---
name: 'A hitting criterion for $\alpha_2\Rightarrow\alpha_1$ when $\mathfrak b=\mathfrak c$'
kind: general
concerns:
  properties: [alpha-1, alpha-2]
status: lean
lean: TopologyByExample.Alpha.hittingBelowBounding_iff
---
## Statement

When the [bounding number](bounding-dominating-splitting-numbers.md)
satisfies $\mathfrak b=\mathfrak c$, the following are equivalent.

1. Every [$\omega$-hitting family](alpha-hitting-comparison.md)
   of infinite subsets of $\mathbb N$ has a hitting subfamily
   of size below $\mathfrak b$.
2. Every [$\alpha_2$](../properties/alpha-2.md) space has
   [$\alpha_1$](../properties/alpha-1.md).

## Proof

*From hitting to amalgamation.* This direction holds for any
$\mathfrak b$. Fix a point $x$ in an $\alpha_2$ space and
countably infinite sets $S_n$ converging to $x$. Identify
$\bigcup_n S_n$ with $\mathbb N$. Use the family $\mathcal H$
from the [amalgamation argument for the Laver model](laver-alpha-2-implies-alpha-1.md).
It consists of the infinite sets $B$ for which some set $V_B$
converges to $x$ and $(B\cap S_n)\setminus V_B$ is finite for
every $n$.

To see that $\mathcal H$ is $\omega$-hitting, take a sequence
$(A_i)$ of infinite sets. For each $i$ choose an infinite
intersection $A_i\cap S_n$ if there is one, and otherwise
choose $S_0$. Apply $\alpha_2$ to these choices to get a
converging $V$ meeting each infinitely. Enlarge $V$ to $B$ by
adding $A_i\setminus\bigcup_{n\le i}S_n$ whenever all
$A_i\cap S_n$ are finite. In this case removing the first $i+1$
rows leaves an infinite subset of $A_i$. Thus $B$ meets each
$A_i$ infinitely. For fixed $n$ only the finitely many indices
$i<n$ can add points of $S_n$, each adding finitely many. So
$V$ witnesses $B\in\mathcal H$.

Take a hitting subfamily $\mathcal G$ of size below $\mathfrak b$.
For each $B\in\mathcal G$ let $f_B(n)$ bound the indices of
$(B\cap S_n)\setminus V_B$. Choose $g$ eventually dominating
every $f_B$ and put
$$
 W=\bigcup_n\{j\in S_n\mid j>g(n)\}.
$$
This contains almost all of each row. If a neighbourhood $U$
of $x$ missed infinitely many points of $W$, some $B\in\mathcal G$
would meet $W\setminus U$ infinitely. Choose $N$ with
$f_B(n)\le g(n)$ for all $n\ge N$. Then
$$
 B\cap(W\setminus U)\subseteq
 (V_B\setminus U)\cup\bigcup_{n<N}(S_n\setminus U),
$$
which is finite by convergence. So $W$ converges as required.

*From amalgamation to hitting.* Under $\mathfrak b=\mathfrak c$,
failure of the first assertion gives a
[countable counterexample](alpha-hitting-counterexample.md)
to the second. $\blacksquare$

Equivalently the first assertion determines whether there are
[exactly nine joint profiles](alpha-hitting-nine.md) under the
same cardinal assumption.
