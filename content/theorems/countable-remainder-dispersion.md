---
name: 'Adding or removing countably many points does not affect having a countable dispersion set'
kind: general
concerns:
  properties: [has-countable-dispersion-set, totally-disconnected]
status: lean
lean: TopologyByExample.LineBridges.dispersion
---
## Statement

If a subspace $Y\subseteq X$ has countable complement, then
$X$ [has a countable dispersion set](../properties/has-countable-dispersion-set.md)
if and only if $Y$ does.

## Proof

A countable dispersion set in $X$ restricts to one in $Y$,
since subspaces of totally disconnected spaces are totally
disconnected. Conversely, adjoin $X\setminus Y$ to any countable
dispersion set in $Y$. The enlarged set is countable and its
complement is unchanged. $\blacksquare$
