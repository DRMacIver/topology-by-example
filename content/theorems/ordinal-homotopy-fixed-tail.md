---
name: 'Homotopies of injections of $\omega_1$ fix a common tail'
kind: general
concerns: {properties: [unique-sequential-limits, totally-disconnected, connected, locally-connected, first-countable, separable]}
status: lean
lean: TopologyByExample.OrdinalHomotopies.fixed_tail
---
## Statement

Let $X$ be a space with
[unique sequential limits](../properties/unique-sequential-limits.md),
and let $F\subseteq X$ be closed and
[totally disconnected](../properties/totally-disconnected.md) as a
subspace. Suppose that every continuous map from the space
[$\omega_1$](../spaces/omega-one/index.md) of countable ordinals to $X$
is eventually constant or eventually takes its values in $F$.

Let $P$ be a [connected](../properties/connected.md),
[locally connected](../properties/locally-connected.md),
[separable](../properties/separable.md) and
[first countable](../properties/first-countable.md) space, and let
$H:P\times\omega_1\to X$ be continuous. If $\alpha\mapsto H(s,\alpha)$
is injective for some $s\in P$, then there is $\gamma<\omega_1$ such that
$$
H(t,\alpha)=H(s,\alpha)\qquad(t\in P,\ \alpha\ge\gamma).
$$

## Proof

For every point of a countable dense set in $P$, choose a tail on
which the corresponding map is constant or takes values in $F$.
These are countably many tails, so their intersection contains a tail.

Fix distinct ordinals $\alpha,\beta$ on this tail, so that
$H(s,\alpha)\ne H(s,\beta)$. Put
$f(t)=H(t,\alpha)$ and $g(t)=H(t,\beta)$. At each point of the dense set
either $f=g$ or both values lie in $F$. The equalizer is closed because
$P$ is first countable and sequential limits in $X$ are unique. Since
$F$ is closed, this alternative holds everywhere.

The set where $(f,g)=(f(s),g(s))$ is nonempty and closed. At each
of its points the two values are different, so on a connected open
neighbourhood they remain different and hence both lie in $F$.
Total disconnectedness makes both maps constant there. Thus the set is
also open and equals $P$, and in particular $f$ is constant. Every
$\alpha$ on the tail can be paired with a larger $\beta$, which proves
the claim. $\blacksquare$
