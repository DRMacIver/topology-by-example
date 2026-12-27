---
name: 'Pseudocharacter at the empty support'
order: 25
status: lean
lean: TopologyByExample.RankedSigma.pseudo
---
## Statement

For each of the four spaces $X$,
$$
\psi(X)=\psi(\varnothing,X)=\max(2,|A|)^{\mathfrak c}.
$$

## Proof

The [weight](cardinals.md) gives the upper bound. Given open
sets with intersection $\{\varnothing\}$, shrink each to a
basic neighbourhood of $\varnothing$. Their tests must together
involve every available label or the singleton containing an
omitted label would belong to the intersection. There are
$\max(2,|A|)^{\mathfrak c}$ available labels and each test is
countable, giving the lower bound. $\blacksquare$
