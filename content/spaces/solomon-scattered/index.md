---
name: Solomon’s scattered space
aliases: []
cross_ids: {pi-base: S000180}
construction: base
lean:
  type: TopologyByExample.SolomonScattered
  module: TopologyByExample.Spaces.SolomonScattered
conditions:
- {condition: nonempty, status: lean, lean: instance}
- {condition: nontrivial, status: lean, lean: instance}
forms: {subject: Solomon’s scattered space}
references:
- {source: solomon-1976-scattered, locator: "construction and Claims 1–3, pp. 239–240"}
---
## Definition

Two infinite sets are *almost disjoint* if their intersection is finite. For each $r \in (0, 1)$, set $i_r = \min(r, 1 - r)$, so that reflection $x \mapsto 2r - x$ maps $(r - i_r, r)$ onto $(r, r + i_r) \subseteq (0, 1)$. Choose a *maximal almost-disjoint family* $\mathcal{F}_r$ of ranges of strictly increasing sequences in $(r - i_r, r)$ converging to $r$ in the Euclidean topology (that is, a family of pairwise almost-disjoint such ranges that is maximal under inclusion, which exists by Zorn's lemma). For each $s \in \mathcal{F}_r$, write $s^* = \{2r - x : x \in s\}$ for its reflection across $r$, and call $s \cup s^* \subseteq (0, 1)$ its *support*.

The underlying set $X$ of Solomon’s scattered space is the disjoint union of three layers:

- the *isolated layer*, a copy of $(0, 1)$ (we identify its points with real numbers in $(0, 1)$ and call $U \cap (0, 1)$ the *isolated trace* of a subset $U \subseteq X$);
- the *middle layer*, consisting of one point $p_{r, s}$ for each $r \in (0, 1)$ and $s \in \mathcal{F}_r$ (for a fixed $r \in (0, 1)$, the subset $\{p_{r, s} : s \in \mathcal{F}_r\}$ is the *middle fibre* at $r$);
- a single additional point $o$, called the *apex*.

Define the coordinate function $f : X \to (0, 1]$ by $f(x) = x$ on the isolated layer, $f(p_{r, s}) = r$ on the middle layer, and $f(o) = 1$.

A subset $U \subseteq X$ is open if it contains a basic neighbourhood of each of its points, where the basic neighbourhoods are:

- at an isolated point $x \in (0, 1)$: the singleton $\{x\}$;
- at a middle point $p_{r, s}$: the sets $\{p_{r, s}\} \cup ((s \cup s^*) \setminus K)$ for finite subsets $K \subseteq s \cup s^*$;
- at the apex $o$: the sets $f^{-1}((t, 1])$ for $0 < t < 1$, consisting of $o$ together with all isolated and middle points of coordinate strictly greater than $t$.

These basic neighbourhoods define a topology and are themselves open: every point of the isolated layer is isolated, and for any $p_{r, s} \in f^{-1}((t, 1])$ we have $r > t$, so since $s \cup s^*$ converges to $r$ in the Euclidean topology, all but finitely many points of $s \cup s^*$ lie in $(t, 1)$. Moreover, any two distinct supports $s \cup s^*$ and $s' \cup (s')^*$ (for $(r, s) \ne (r', s')$) intersect finitely (by almost-disjointness when $r = r'$, and because they converge to distinct limits when $r \ne r'$). Every support $s \cup s^*$ is also bounded strictly below $1$: if $x_0$ is the least element of the strictly increasing sequence $s \subseteq (r - i_r, r)$, then $x_0 > r - i_r \ge 2r - 1$, so every point of $s^*$ is at most $2r - x_0 < 1$, while every point of $s$ is below $r < 1$.

## Description

The space is [scattered](scattered.md), [completely regular](completely-regular.md) and [totally separated](totally-separated.md). Nevertheless, the apex has no [clopen neighbourhood base](zero-dimensional.md), so the space is not zero-dimensional. The middle fibres also prevent [normality](normal.md) and [countable metacompactness](countably-metacompact.md).
