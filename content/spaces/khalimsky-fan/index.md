---
name: Khalimsky fan
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.KhalimskyFan
  module: TopologyByExample.Spaces.KhalimskyFanFixedPoint
forms:
  subject: the Khalimsky fan
---
## Definition

Let $F = \{\infty\} \cup (\mathbb{N} \times \mathbb{N})$ be the disjoint union of a point $\infty$ and countably many rays $R_i = \{i\} \times \mathbb{N}$ ($i \in \mathbb{N}$). A subset $U \subseteq F$ is open if:

1. for every $i \in \mathbb{N}$ and every odd $n \in \mathbb{N}$, if $(i, n) \in U$ then $(i, n - 1) \in U$ and $(i, n + 1) \in U$;
2. if $\infty \in U$, then for every $i \in \mathbb{N}$ there exists $N_i \in \mathbb{N}$ such that $(i, n) \in U$ for all $n \ge N_i$.

These sets contain $\emptyset$ and $F$ and are closed under arbitrary unions and finite intersections (taking $\max(N_i, N_i')$ for intersections), so they form a topology. Each ray $R_i$ carries the Khalimsky ray topology: even points $(i, 2k)$ are open singletons and odd points $(i, 2k + 1)$ have smallest open neighbourhood $\{(i, 2k), (i, 2k + 1), (i, 2k + 2)\}$. The sets $B(f) = \{\infty\} \cup \{(i, n) : n \ge 2 f(i)\}$ for $f : \mathbb{N} \to \mathbb{N}$ form a neighbourhood base of open sets at $\infty$.

## Description

The Khalimsky fan is [countable](countable.md), [scattered](scattered.md) (hence [T₀](../../theorems/scattered-implies-t0.md)) and [locally path connected](locally-path-connected.md). Diagonalisation on the tails along the rays shows that it is [not first countable](first-countable.md), hence not discrete and [not well-based](../../theorems/well-based-countable-tightness-implies-first-countable.md); being scattered, locally path connected and non-discrete, it is [not T₁](../../theorems/scattered-t1-implies-totally-disconnected.md).
