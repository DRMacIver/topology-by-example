---
name: 'A single point witnesses all failures of the $\alpha$-properties'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4]
status: lean
lean: TopologyByExample.Alpha.exists_profile_point
---
## Statement

Every nonempty space $X$ has a point $x$ such that, for each of
[$\alpha_1$](../properties/alpha-1.md),
[$\alpha_{1.5}$](../properties/alpha-1-5.md),
[$\alpha_2$](../properties/alpha-2.md),
[$\alpha_3$](../properties/alpha-3.md) and
[$\alpha_4$](../properties/alpha-4.md), its selection condition
holds at $x$ if and only if $X$ has the property.

## Proof

The implications
[$\alpha_1\Rightarrow\alpha_{1.5}$](alpha-1-implies-alpha-1-5.md),
[$\alpha_{1.5}\Rightarrow\alpha_2$](alpha-1-5-implies-alpha-2.md),
[$\alpha_2\Rightarrow\alpha_3$](alpha-2-implies-alpha-3.md) and
[$\alpha_3\Rightarrow\alpha_4$](alpha-3-implies-alpha-4.md)
hold also for the local conditions at any point. Indeed, the
[countable representation](alpha-countable-profile.md) gives a
space whose global properties match the local conditions at that
point. Apply the four implications to this space.

If $X$ has all five properties, any point works and $X$ is
nonempty. Otherwise take the last property in the displayed order
that $X$ fails. Choose $x$ where its selection condition fails.
The local implications show that every earlier condition fails at
$x$ as well. Every later condition holds throughout $X$, in
particular at $x$. $\blacksquare$
