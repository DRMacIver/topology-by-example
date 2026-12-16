---
name: No biconnected space is a cut-point space
kind: implication
hypotheses: [biconnected]
conclusion: ~cut-point-space
status: lean
lean: TopologyByExample.BiconnectedSpace.not_cutPointSpace
---
## Statement

No [biconnected](../properties/biconnected.md) space is a
[cut-point space](../properties/cut-point-space.md).

## Proof

Suppose $X$ is biconnected and is a cut-point space. Then $X$ has a
[dispersion point](biconnected-has-cut-point-implies-dispersion-point.md)
$p$. Since $p$ is a cut point, there is another point $q$. Separate
$X\setminus\{q\}$ into two nonempty sets $A$ and $B$ with $p\in A$.

The subspace $B\cup\{q\}$ is connected. Indeed, if it split into
two separated parts $C,D$ with $q\in C$, then $D\subseteq B$ would also
be separated from $A$. Hence $D$ and $A\cup C$ would separate $X$.
But $B\cup\{q\}$ is a connected subset of $X\setminus\{p\}$ containing
at least two points, contradicting the choice of $p$. $\blacksquare$
