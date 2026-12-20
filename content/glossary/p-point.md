---
name: '$P$-point and weak $P$-point'
aliases: ['$P$-point', 'weak $P$-point', selective ultrafilter, Ramsey ultrafilter]
topics: [countability, set-theory-and-cardinals]
summary: Points where countable intersections of neighbourhoods remain neighbourhoods ($P$-points), and points outside the closure of every countable subset not containing them (weak $P$-points).
---
## Definition

Let $X$ be a topological space and $x \in X$.

- $x$ is a **$P$-point** of $X$ if the intersection of any countable family of neighbourhoods of $x$ is again a neighbourhood of $x$ (equivalently, every [$G_\delta$ set](g-delta-and-f-sigma-sets.md) containing $x$ is a neighbourhood of $x$). A space in which every point is a $P$-point is a [$P$-space](../properties/p-space.md).
- $x$ is a **weak $P$-point** of $X$ if $x \notin \overline{C}$ for every countable subset $C \subseteq X \setminus \{x\}$.

Every $P$-point in a [T₁](../properties/t1.md) space is a weak $P$-point, because if $C \subseteq X \setminus \{x\}$ is countable then $\bigcap_{c \in C} (X \setminus \{c\})$ is a countable intersection of open neighbourhoods of $x$ disjoint from $C$.

## $P$-points in $\beta\mathbb{N} \setminus \mathbb{N}$

In the [Stone–Čech remainder](../spaces/stone-cech-remainder/index.md) $\beta\mathbb{N} \setminus \mathbb{N}$, a free [ultrafilter](filter-and-ultrafilter.md) $\mathcal{U}$ is a $P$-point if and only if for every countable family $\{A_n\}_{n \in \mathbb{N}} \subseteq \mathcal{U}$ there exists $B \in \mathcal{U}$ that is almost contained in every $A_n$ ($B \setminus A_n$ is finite for all $n$, a [pseudo-intersection](almost-disjoint-family-and-tower.md)).

Kunen proved in ZFC that weak $P$-points always exist in $\beta\mathbb{N} \setminus \mathbb{N}$ (in fact, $2^{\mathfrak{c}}$ many), whereas the existence of $P$-points in $\beta\mathbb{N} \setminus \mathbb{N}$ is independent of ZFC: they exist under the [continuum hypothesis](../axioms/ch.md) or [Martin's axiom](../axioms/martins-axiom-aleph-one.md) (more generally under $\mathfrak{d} = \mathfrak{c}$), while Shelah constructed models of ZFC with no $P$-points.
