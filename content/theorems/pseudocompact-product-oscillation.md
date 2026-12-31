---
name: 'Uniform control of sections on a pseudocompact product'
kind: general
concerns:
  properties: [pseudocompact, separable, countable-tightness, countably-compact, k1-space, pseudoradial]
status: lean
lean: TopologyByExample.Alpha.SemitopologicalGroups.small_product
---
## Statement

Let $X,Y$ be [pseudocompact](../properties/pseudocompact.md) with
$X$ nonempty. Suppose $Y$ satisfies one of the five
[countable trace hypotheses](real-function-countable-traces.md).
For every separately continuous $f:X\times Y\to\mathbb R$, there is
a nonempty open $U\subseteq X$ such that
$|f(a,y)-f(b,y)|<1$ for all $a,b\in U$ and all $y\in Y$.

## Proof

Suppose no such $U$ exists. Write
$d_x(y,z)=|f(x,y)-f(x,z)|$.
We first show that for each nonempty open $V\subseteq X$ and finite
$F\subseteq X$ there are $y,z\in Y$ and $a\in V$ with
$$
d_x(y,z)<1/8 \quad(x\in F),\qquad d_a(y,z)>1/4.
$$
Otherwise, take a finite set $T\subseteq Y$ such that for each
$y\in Y$ some $z\in T$ satisfies the inequalities on $F$.
This is possible by compactness of the joint image of $Y$ under the
finitely many continuous functions $f(x,\cdot)$ for $x\in F$.
Then $d_a(y,z)\le 1/4$ for every $a\in V$. Fix $c\in V$ and shrink
$V$ about $c$ so that $|f(a,z)-f(c,z)|<1/8$ for each $z\in T$
and all remaining $a$. Thus $|f(a,y)-f(c,z)|<3/8$, giving the
forbidden bound for any two remaining points at each $y$.

Iterate the claim, taking $F$ to consist of the earlier choices
$a_i$ and choosing $a_n,y_n,z_n$ at stage $n$. Shrink the open set
about $a_n$ so that $d_a(y_n,z_n)>1/4$ throughout. Then for $i<n$
we have
$$
d_{a_i}(y_n,z_n)<1/8,\qquad d_{a_n}(y_i,z_i)>1/4.
$$

Take a free ultrafilter $u$ on $\mathbb N$. The sections $f(a_n,\cdot)$
have a [continuous pointwise limit](pseudocompact-continuous-section-limits.md)
$g$ along $u$. Apply [simultaneous realisation](pseudocompact-ultrafilter-realisation.md)
to the functions $g$ and $f(a_i,\cdot)$ for all $i$ on $Y$, first to
$(y_n)$ and then to $(z_n)$. Obtain points $y,z$ realising all these
limits.

Taking the limit in the first inequality with $i$ fixed gives
$d_{a_i}(y,z)\le 1/8$, hence $|g(y)-g(z)|\le 1/8$.
The second inequality instead gives
$|g(y_i)-g(z_i)|\ge 1/4$ for each $i$, hence
$|g(y)-g(z)|\ge 1/4$, a contradiction.
$\blacksquare$
