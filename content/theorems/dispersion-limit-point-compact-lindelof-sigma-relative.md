---
name: σ-relative compactness from limit point compactness and countable dispersion
kind: implication
hypotheses: [has-countable-dispersion-set, lindelof, limit-point-compact]
conclusion: sigma-relatively-compact
status: lean
lean: TopologyByExample.DispersionCovers.sigmaRelative
---
## Statement

Every [Lindelöf](../properties/lindelof.md)
[limit point compact](../properties/limit-point-compact.md) space
with a [countable dispersion set](../properties/has-countable-dispersion-set.md)
is [σ-relatively compact](../properties/sigma-relatively-compact.md).

## Proof

Let $C$ be the set of points whose singletons are closed. Every open
cover has a finite subfamily covering $C$. Otherwise take a countable
subcover $U_0,U_1,\ldots$ and choose $x_n\in C$ outside
$U_0\cup\cdots\cup U_n$. The range of this sequence is infinite,
since every finite set lies in some finite initial union. For
$x\in U_k$, remove from $U_k$ the closed singletons of those $x_i$
with $i<k$ and $x_i\ne x$. The resulting neighbourhood of $x$ misses
every term different from $x$. This contradicts limit point compactness.

Let $D$ be a countable dispersion set. For $A=C$ and for each
$A=\{d\}$ with $d\in D$, put
$$
B_A=\{x\in X:\overline{\{x\}}\cap A\ne\varnothing\}.
$$
An open set containing $A$ contains $B_A$, so every open cover has
a finite subfamily covering $B_A$. These countably many sets cover
$X$, since any singleton closure missing $D$ is connected and hence
a singleton. $\blacksquare$
