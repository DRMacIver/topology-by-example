---
name: Weakly σ-discrete ω-Lindelöf spaces are ω-Rothberger
kind: implication
hypotheses: [weakly-sigma-discrete, omega-lindelof]
conclusion: omega-rothberger
status: lean
lean: TopologyByExample.WeaklySigmaDiscreteSpace.omegaRothberger
---
## Statement

Every [weakly σ-discrete](../properties/weakly-sigma-discrete.md)
[ω-Lindelöf](../properties/omega-lindelof.md) space is
[ω-Rothberger](../properties/omega-rothberger.md).

## Proof

Every finite power of $X$ is [weakly σ-discrete](product-weakly-sigma-discrete.md)
and [Lindelöf](omega-lindelof-finite-powers.md), hence has
[countable extent](lindelof-implies-countable-extent.md). It is therefore
[Rothberger](weakly-sigma-discrete-countable-extent-imply-rothberger.md).

Given a sequence of $\omega$-covers, partition its indices into infinite
sets $I_k$ for $k\ge1$. For each $k$, replace every cover
$\mathcal U$ in the block $I_k$ by the open cover
$\{U^k:U\in\mathcal U\}$ of $X^k$. Make Rothberger choices in this
block and take the corresponding original members. Each nonempty
finite subset of $X$ is the set of coordinates of a tuple in some
$X^k$, so it lies in one of the chosen members. $\blacksquare$
