---
name: 'Selective ultrafilters and the levels of a perfect tree'
kind: general
concerns:
  spaces: [stone-cech-remainder, cantor-set]
status: lean
lean: TopologyByExample.ParameterizedHL.selective_iff_levels
---
## Statement

A free [ultrafilter](../glossary/filter-and-ultrafilter.md)
$U$ on $\mathbb N$ is [selective](selective-ultrafilter-finite-partitions.md)
if and only if it has the following property.

For each $k\in\mathbb N$ and $t\subseteq[0,k)$ let $g(k,t,\cdot)$
colour the binary strings of length $k$ with two colours. There are
$A\in U$, a colour $e$ and a nonempty perfect $P\subseteq 2^{\mathbb N}$
such that every infinite $B\subseteq A$ has infinitely many $k\in B$
with
$$
g(k,B\cap[0,k),x\mathbin{\upharpoonright}k)=e
\quad\text{for every }x\in P.
$$

## Proof

*From selectivity.* The sets outside $U$ form an ideal containing
the finite sets. For any decreasing sequence $(R_n)$ in $U$, the
[diagonal selection property](selective-ultrafilter-finite-partitions.md)
gives $D\in U$ with $j\in R_{i+1}$ for $i<j$ in $D$.
Intersecting with $R_0$ gives a positive diagonal. Apply the
[positive level theorem](halpern-lauchli-positive-levels.md) with
one tree and $S=\mathbb N$.

*To selectivity.* Given $f\colon\mathbb N\to\mathbb N$, colour by
whether the first two elements of $t$ have equal $f$-values, using
a fixed colour for shorter histories. Obtain $A,e,P$ as above.
For $i<j$ in $A$ take $B=\{i\}\cup(A\cap[j,\infty))$ and a
successful $k\in B$ above $j$. The first two history elements are
$i,j$, so $e$ says whether $f(i)=f(j)$. As $e$ is fixed, $f$ is
constant or injective on $A$, which is selectivity. $\blacksquare$
