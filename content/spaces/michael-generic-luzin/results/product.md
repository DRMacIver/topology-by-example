---
name: Two ω-Rothberger modifications with a non-Menger product
order: 2
status: lean
lean: TopologyByExample.MichaelModification.pair_product
axioms: [ch]
---
## Statement

Assume the [continuum hypothesis](../../../axioms/ch.md). Take the
[chosen summands](summands.md) $A,B\subseteq\mathbb Z^{\mathbb N}$
and enlarge each by the eventually one sequences, obtaining $L_0,L_1$.
Let $D$ be the set of eventually zero sequences. Then both
$M(D,L_0)$ and $M(D,L_1)$ are
[$\omega$-Rothberger](../../../properties/omega-rothberger.md),
while their product is not [Menger](../../../properties/menger.md).

## Proof

The eventual constants give countable dense sets by extending finite
initial segments. Each enlargement
[preserves the tail condition](../../../families/michael-modifications/results/enlargement.md),
so both modifications have the
[$\omega$-Rothberger property](../../../families/michael-modifications/values/omega-rothberger.md).

The ordinary inclusions into $\mathbb Z^{\mathbb N}$ are continuous.
Adding them gives a continuous map from the product onto all of
$\mathbb Z^{\mathbb N}$ since $A+B=\mathbb Z^{\mathbb N}$. This
[precludes Menger selections](../../../theorems/menger-integer-power-image.md).
$\blacksquare$
