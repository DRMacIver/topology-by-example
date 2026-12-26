---
name: The tower number is at most the bounding number
kind: general
status: lean
lean: TopologyByExample.CardinalCharacteristics.towerNumber_le_boundingNumber
references:
  - {source: handbook-set-theoretic-topology, locator: "ch. 3 (van Douwen), Theorem 3.1, p. 116", note: '$\aleph_1 \le \mathfrak{t} \le \mathfrak{b} \le \mathfrak{c}$'}
---
## Statement

The [tower number](../axioms/tower-number-aleph-one.md) and the
[bounding number](../axioms/bounding-number-aleph-one.md) satisfy
$\mathfrak t\leq\mathfrak b$.

## Proof

Let $(f_\alpha)_{\alpha<\kappa}$ be a family of functions from $\mathbb N$
to $\mathbb N$ with $\kappa<\mathfrak t$. We construct by recursion a
strictly almost decreasing sequence $(B_\alpha)_{\alpha<\kappa}$ of infinite
subsets of $\mathbb N$.

At stage $\alpha$, the earlier sets have an infinite pseudo-intersection
$A$ by the definition of $\mathfrak t$. Choose an infinite subset $B_\alpha$
of $A$ so that any two successive terms $x<y$ of $B_\alpha$ have a point of
$A$ strictly between them and satisfy
$$
y>\max\{f_\alpha(i):i\leq x\}.
$$
Each choice is possible since $A$ is unbounded. The infinitely many skipped
points belong, with finitely many exceptions, to any given earlier set.
Thus $B_\alpha$ is strictly smaller than each earlier set modulo finite sets.

The whole sequence still has length less than $\mathfrak t$, so take an
infinite pseudo-intersection and enumerate it in increasing order as
$y_0<y_1<\cdots$. For each $\alpha$, eventually both $y_n$ and $y_{n+1}$
belong to $B_\alpha$. Since $y_n\geq n$, the spacing condition gives
$y_{n+1}>f_\alpha(n)$. Hence $n\mapsto y_{n+1}$ eventually bounds every
function in the family. $\blacksquare$
