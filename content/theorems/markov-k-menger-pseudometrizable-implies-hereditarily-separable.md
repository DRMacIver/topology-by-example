---
name: A space that is Markov k-Menger and pseudometrizable is hereditarily separable
kind: implication
hypotheses:
- markov-k-menger
- pseudometrizable
conclusion: hereditarily-separable
status: lean
lean: TopologyByExample.ForbiddenTriples.T618
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T618 _ _ hn h1 inferInstance)
---
## Statement

If a space $X$ [is Markov k-Menger](../properties/markov-k-menger.md) and [is pseudometrizable](../properties/pseudometrizable.md), then $X$ [is hereditarily separable](../properties/hereditarily-separable.md).

## Proof

$X$ [has a σ-locally finite base](pseudometrizable-implies-sigma-locally-finite-base.md), [has a σ-locally finite $k$-network](sigma-locally-finite-base-implies-sigma-locally-finite-k-network.md), and [has a σ-locally finite network](sigma-locally-finite-k-network-implies-sigma-locally-finite-network.md). It follows that $X$ [is strategically k-Menger](markov-k-menger-implies-strategically-k-menger.md), [is k-Menger](strategically-k-menger-implies-k-menger.md), and [is k-Lindelöf](k-menger-implies-k-lindelof.md).

It follows that $X$ [is Lindelöf](k-lindelof-implies-lindelof.md) and [has a countable network](sigma-locally-finite-network-lindelof-implies-countable-network.md). Thus $X$ [is hereditarily separable](countable-network-implies-hereditarily-separable.md). $\blacksquare$

## Examples

* [The either–or topology](../spaces/either-or/index.md) is not hereditarily separable and is Markov k-Menger.
* [The discrete space $\mathbb{R}$](../spaces/discrete-reals/index.md) is not hereditarily separable and is pseudometrizable.
* [The circle](../spaces/circle/index.md) is Markov k-Menger and is pseudometrizable.
