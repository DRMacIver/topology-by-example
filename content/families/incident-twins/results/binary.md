---
name: 'The exact number of binary tests'
order: 23
when: [selective]
status: lean
lean: TopologyByExample.IncidentTwins.Graph.binary_iff
---
## Statement

Suppose $K$ is selective and $I$ is infinite. A continuous
injection $X\to\{0,1\}^I$ exists if and only if $|A|\le |I|$.

## Proof

*Sufficiency.* Use all the bits of the [key](keys.md) and the
indicators of the [tails](tails.md) $V(a,0,0)$ for all $a\in A$.
The bits suffice except at twin pairs, which their own indicators
separate. These tests use at most $|I|$ coordinates. Fill unused
coordinates with zeros.

*Necessity.* Restrict to the [old subspace](tails.md) and apply
[the binary test bound there](../../isolated-twin-deletions/results/binary.md). $\blacksquare$
