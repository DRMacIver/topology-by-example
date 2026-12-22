---
name: The cofinite-point extension has countable π-character iff the space does
kind: transfer
operator: cofinite-point
rule: iff-all
property: countable-pi-character
status: lean
lean: TopologyByExample.CountablePiCharacter.cofinitePoint
---
## Statement

The [cofinite-point extension](../operators/cofinite-point.md) $E(X)$ has
[countable $\pi$-character](../properties/countable-pi-character.md) if and only if $X$ does.

## Proof

*From $X$ to the extension.* At each point of $X$ a countable local
$\pi$-base in $X$ remains a local $\pi$-base in $E(X)$ because $X$ is open
there. If $X$ is finite, the new point $p$ is isolated, so use the singleton
$\{p\}$ at $p$.

If $X$ is infinite, choose countably infinitely many distinct points of
$X$ and take the union of their countable local $\pi$-bases. Every open
neighbourhood of $p$ misses only finitely many points and hence contains
one of the chosen points. It therefore contains a member of this countable
family, which gives a local $\pi$-base at $p$.

*From the extension to $X$.* At each point of $X$ take a countable local
$\pi$-base in $E(X)$ and keep the members lying in $X$. Every open
neighbourhood in $X$ is open in $E(X)$, so it contains a retained member. $\blacksquare$
