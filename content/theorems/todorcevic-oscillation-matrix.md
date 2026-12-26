---
name: 'Common translates of a matrix of oscillation counts'
kind: general
status: lean
lean: TopologyByExample.TodorcevicPairs.Scale.oscillation_matrix
references:
  - {source: fontanella-velickovic-2011, locator: "Section 4, Theorem 13", note: 'The matrix of offsets for pairwise disjoint tuples from a scale.'}
---
## Statement

Use the scale, finite index set $I$, cofinal set $S$ and maps $x_i$ of the [simultaneous splitting lemma](todorcevic-scale-splitting.md), including the assumption that each $x_i$ tends to infinity along $S$. Write $F_{a,i}=f_{x_i(a)}$.

For ranks $\alpha<\beta$ the *oscillation* $\operatorname{osc}(f_\alpha,f_\beta)$ counts the indices $k$ such that
$$
 f_\alpha(k)\leq f_\beta(k)
 \quad\text{and}\quad f_\alpha(k+1)>f_\beta(k+1).
$$
There are only finitely many by eventual domination. The count through $r$ uses just the crossings with $k+1\leq r$.

There is a matrix $h\colon I\times I\to\mathbb N$ such that for every $m\in\mathbb N$ some $a,b\in S$ satisfy, for every $i,j\in I$,
$$
 x_i(a)<x_j(b),\qquad
 \operatorname{osc}(F_{a,i},F_{b,j})=h(i,j)+m.
$$

## Proof

When $I$ is empty there is nothing to prescribe. Otherwise we build longer and longer initial segments on two sides. Alternating the side on which the functions jump adds one crossing to every entry. We must also choose actual tuples on which no further crossings occur.

*Bounds for the final choice.* For each tuple of initial segments of any common finite length realised in $S$, select one representative index in $S$. This gives a countable set $D$. Choose $\gamma<\Gamma$ strictly above all $x_i(a)$ for $a\in D$ and $i\in I$, by [regularity](bounding-number-regular.md). On a cofinal subset of $S$ all ranks exceed $\gamma$. For each such index $b$ all $F_{b,j}$ strictly dominate $f_\gamma$ from some common position onwards. Since there are countably many possible starting positions, some $N$ works on a cofinal set $T\subseteq S$. Thus
$$
 f_\gamma(k)<F_{b,j}(k)\quad (b\in T,\ j\in I,\ k\geq N).
$$

*Alternating jumps.* A split can be extended so that its next entries all exceed a prescribed bound and its new lengths exceed any prescribed length. Indeed the indices giving these jumps after the old segments form a cofinal set, and the [splitting lemma](todorcevic-scale-splitting.md) applies on that set. Take the new lengths beyond the old ones as well.

Take a right split on $T$ with last fixed positions $r_j\geq N$. Then take a left split on $S$ with last fixed positions $l_i$ all greater than every $r_j$. Let $h(i,j)$ count the crossings of the left function over the right through $r_j$. These counts depend only on the fixed entries.

Extend the right split to last positions $t_j$ beyond every $l_i$, making its entries at $r_j+1$ larger than all the last fixed left entries. Extend the left split beyond every $t_j$, making its entries at $l_i+1$ larger than all the new last fixed right entries. For a fixed pair $i,j$ write $f,g$ for the resulting left and right functions. We have
$$
 f(l_i)<g(r_j+1),\qquad g(t_j)<f(l_i+1).
$$
Both functions are increasing. Thus $f<g$ from $r_j+1$ through $l_i$ and $f>g$ from $l_i+1$ through $t_j$. There is exactly one new upward crossing, at the step from $l_i$ to $l_i+1$. The last left positions again exceed the last right positions. Repeating $m$ times gives the counts $h(i,j)+m$ through the final right positions, now denoted by $r_j$.

*Ending the construction.* Choose $a\in D$ matching the final left segments, using a common length at least as large as all their lengths. There is an $L$ such that $F_{a,i}(k)<f_\gamma(k)$ for all $i$ and all $k\geq L$. Choose $b\in T$ matching the final right segments and jumping at each $r_j+1$ above every $F_{a,i}(L)$.

For $r_j<k\leq L$ monotonicity gives $F_{a,i}(k)<F_{b,j}(k)$. For $k>r_j$ with $k\geq L$ the same inequality follows by comparison with $f_\gamma$, since $r_j\geq N$. Thus no crossing has been added. The ranks on the left are below $\gamma$ and those on the right are above it, as required. $\blacksquare$
