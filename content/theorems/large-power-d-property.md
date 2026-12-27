---
name: 'The D-property in powers of at least continuum many factors'
kind: general
status: lean
lean: TopologyByExample.WideDiscrete.d_iff_compact
concerns:
  properties: [van-douwen-d-space, t1, compact]
---
## Statement

For a [$T_1$](../properties/t1.md) space $X$ and $|I|\ge\mathfrak c$,
the power $X^I$ is a [D-space](../properties/van-douwen-d-space.md)
if and only if $X$ is [compact](../properties/compact.md).

## Proof

*Compactness suffices.* A compact power has the D-property by taking a finite subcover of
any neighbourhood assignment.

*Compactness is necessary.* Suppose $X^I$ is a
D-space and $X$ is noncompact. A coordinate line is closed, so $X$
is itself a D-space. It cannot be countably compact, since then
each closed discrete kernel would be finite and any open cover
would have a finite subcover. Thus $X$ contains a closed discrete
copy of $\mathbb N$.

The [space of ranked supports](../spaces/ranked-supports/index.md)
is Lindelöf and fails the D-property. It embeds into a binary
cube with at most $\mathfrak c$ coordinates and hence into a
power of the discrete naturals with that many coordinates.
The [closed embedding theorem](closed-lindelof-discrete-power.md)
puts a closed copy inside $\mathbb N^I$, which in turn embeds as a
closed subspace of $X^I$. This contradicts closed heredity of the
D-property. $\blacksquare$
