---
name: 'The plank is the product of the ordinal spaces $\omega_1 + 1$ and $\omega + 1$'
status: lean
lean: TopologyByExample.TychonoffPlank.exists_homeomorph_ordinal
order: 2
---
## Statement

Give the set of ordinals at most $\omega_1$ and the set of ordinals at most $\omega$
their order topologies. The plank $T$ is homeomorphic to their product, by a map that
fixes the first coordinate of every point whose first coordinate is a countable
ordinal, sends the first coordinate $\omega_1$ to the ordinal $\omega_1$, fixes the
second coordinate of every point whose second coordinate is a natural number, and sends
the second coordinate $\omega$ to the ordinal $\omega$.

## Proof

A product of homeomorphisms is a homeomorphism, so it is enough to treat each factor.

*The first factor.* By
[the description of $[0, \omega_1]$ as an ordinal space](../../omega-one-plus-one/results/ordinal-space.md),
the map that fixes each countable ordinal and sends $\omega_1$ to $\omega_1$ is a
homeomorphism from $[0, \omega_1]$ to the ordinals at most $\omega_1$ with the order
topology.

*The second factor.* Let $S = \mathbb{N} \cup \{\omega\}$ be the set of ordinals at most
$\omega$ with its order topology, and let $f$ be the map from $[0, \omega]$ to $S$ that
fixes each natural number and sends $\omega$ to $\omega$. In $S$ every natural number is
isolated: $\{0\} = \{s : s < 1\}$, and $\{n\} = \{s : n - 1 < s < n + 1\}$ for
$n \ge 1$. A basic open set of $S$ containing $\omega$ is a ray $\{s : s > m\}$ with
$m \in \mathbb{N}$, or $S$ itself; each contains $\omega$ and all but finitely many natural
numbers. Conversely, a set $W \ni \omega$ that contains all natural numbers above some
$m$ contains the ray $\{s : s > m\}$, and is therefore a neighbourhood of $\omega$ in $S$.
So in $S$, as in $[0, \omega]$, every subset of $\mathbb{N}$ is open and the open sets
containing $\omega$ are exactly the sets containing $\omega$ and all but finitely many
natural numbers. Hence $f$ is a homeomorphism. $\blacksquare$
