---
name: A locally finite cover decomposition using hyperconnected open sets
kind: general
concerns: {properties: [nodec, sigma-locally-countable-base, sigma-locally-finite-pi-base]}
status: lean
lean: TopologyByExample.HasSigmaLocallyCountableBase.cover_of_nodec
---
## Statement

A [nodec space](../properties/nodec.md) with a
[σ-locally countable base](../properties/sigma-locally-countable-base.md)
admits such a base $\mathcal B$ and a cover by countably many locally
finite families of sets, each set meeting only countably many members
of $\mathcal B$.

## Proof

Take the given base $\mathcal B$ and a
[σ-locally finite $\pi$-base](nodec-sigma-locally-countable-base-imply-sigma-locally-finite-pi-base.md).
Keep the hyperconnected members $P$ of the $\pi$-base and take their
closures. Local finiteness of each family is preserved since every
open set meeting $\overline P$ meets $P$.

These closures cover every hyperconnected open set $V$. Indeed, when
$V$ is nonempty it contains a $\pi$-base member, which is itself
hyperconnected and dense in $V$. Each $\overline P$ meets only
countably many basic sets. For any locally countable layer of
$\mathcal B$ take an open neighbourhood of a point of $P$ meeting
only countably many members of the layer. Every basic set meeting
$\overline P$ meets $P$ and therefore this neighbourhood by
hyperconnectedness.

The space is [first countable](point-countable-base-implies-first-countable.md)
since $\mathcal B$ is
[point-countable](sigma-locally-countable-base-implies-point-countable-base.md).
Thus it is a $k_1$-space, since a sequence and its limit give a compact
witness whenever a set fails to be closed. Points lying outside all
hyperconnected open sets form a
[closed discrete set](nodec-k1-hyperconnected-open-family.md).
Add their singletons as one more locally finite family. Each meets
only countably many basic sets by point-countability. $\blacksquare$
