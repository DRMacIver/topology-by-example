---
name: Injective paths in connected pseudonormal spaces with a countable dispersion set
kind: implication
hypotheses: [has-countable-dispersion-set, pseudonormal, connected, locally-injectively-path-connected]
conclusion: injectively-path-connected
status: lean
lean: TopologyByExample.DispersionSmallTests.paths
---
## Statement

Suppose a [connected](../properties/connected.md),
[pseudonormal](../properties/pseudonormal.md) space has a
[countable dispersion set](../properties/has-countable-dispersion-set.md).
If it is [locally injectively path connected](../properties/locally-injectively-path-connected.md),
then it is [injectively path connected](../properties/injectively-path-connected.md).

## Proof

Write $aRb$ when $\overline{\{a\}}$ and $\overline{\{b\}}$ meet.
Every point closure contains a
[nonempty countable closed set](dispersion-countable-point-closure.md),
so we can apply [pseudonormal separation](minimal-closed-set-separation.md).

For $(a,b)\notin R$, first choose an open neighbourhood $U$ of $a$
whose closure misses $\overline{\{b\}}$. Then choose an open neighbourhood
$V$ of $b$ whose closure misses $\overline U$. The closure of each
singleton from $U$ lies in $\overline U$, and likewise for $V$.
Hence $U\times V$ misses $R$, proving that $R$ is closed.

Now the [splicing argument for a closed relation $R$](pseudonormal-t0-submetacompact-connected-locally-injectively-path-connected-implies-injectively-path-connected.md)
applies. For two paths with a common endpoint, closedness gives extremal
parameters at which their values are related. For unrelated endpoints
$a,b$ it also gives the open
neighbourhood $\{z:\neg(zRb)\}$ of $\overline{\{a\}}$ used to reroute a
path near $a$, and similarly at $b$. Thus equality or joinability by an
injective path is an equivalence relation. Its classes are open by local
injective path connectedness, so connectedness gives the conclusion.
$\blacksquare$
