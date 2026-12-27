---
name: 'The Menger product threshold'
order: 18
status: lean
lean: TopologyByExample.MichaelScale.Scale.productive_menger_iff
---
## Statement

Choose $s$ to be dominating if $\mathfrak b=\mathfrak d$.
Then $M_s\times Y$ is Menger for every Menger $Y$ exactly when
$\mathfrak d=\aleph_1$.

## Proof

*Necessity.* Taking a singleton forces $\mathfrak b=\aleph_1$ by the
[Lindelöf test](scale.md). If $\mathfrak b<\mathfrak d$ use the
[Menger space of codes](small-codes.md) and the
[closed diagonal](diagonal.md).

*Sufficiency.* Suppose $\mathfrak d=\aleph_1$. Use the compact sets
$K_n$ from the [tail argument](tail.md), one for each cover of
the product. On $Y$ make finite selections meeting each point
infinitely often, by applying Menger on each of countably many
disjoint infinite sets of rounds. This yields one cutoff $k(n)$
per cover. Beyond some countable initial segment each scale term
eventually exceeds $k$ since the scale is dominating. Thus every
pair over this tail is covered. Make additional Menger selections
on the remaining countably many copies of $Y$, using a separate
infinite set of rounds for each. $\blacksquare$
