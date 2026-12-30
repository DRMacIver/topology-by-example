---
name: Homotopies of ordinal injections fix a common tail
kind: general
concerns: {properties: [unique-sequential-limits, totally-disconnected, connected, locally-connected, first-countable, separable]}
status: lean
lean: TopologyByExample.OrdinalHomotopies.fixed_tail
---
## Statement

Let $X$ have [unique sequential limits](../properties/unique-sequential-limits.md)
and let $F\subseteq X$ be closed and
[totally disconnected](../properties/totally-disconnected.md).
Suppose every continuous map from the space of
[countable ordinals](../spaces/omega-one/index.md) to $X$ is eventually
constant or eventually takes its values in $F$.

Let $P$ be connected, locally connected, separable and first countable,
and $H:P\times\omega_1\to X$ continuous. If $\alpha\mapsto H(s,\alpha)$
is injective for some $s\in P$, there is $\gamma<\omega_1$ such that
$$
H(t,\alpha)=H(s,\alpha)\qquad(t\in P,\ \alpha\ge\gamma).
$$

## Proof

For every point of a countable dense set in $P$, choose a tail on
which the corresponding map is constant or takes values in $F$.
Their intersection contains a tail.

Fix distinct ordinals $\alpha,\beta$ on this tail. Put
$f(t)=H(t,\alpha)$ and $g(t)=H(t,\beta)$. At each point of the dense set
either $f=g$ or both values lie in $F$. The equalizer is closed because
$P$ is first countable and sequential limits in $X$ are unique. Since
$F$ is closed, this alternative holds everywhere.

The set where $(f,g)=(f(s),g(s))$ is nonempty and closed. At each
of its points the two values are different, so on a connected open
neighbourhood they remain different and hence both lie in $F$.
Total disconnectedness makes both maps constant there. Thus the set is
also open and equals $P$. Each ordinal on the tail can be paired with
a larger one. $\blacksquare$
