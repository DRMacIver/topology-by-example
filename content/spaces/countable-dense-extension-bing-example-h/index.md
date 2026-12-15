---
name: "Countable dense extension of Bing's Example H"
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.CountableDenseExtensionBingExampleH.Space
  module: TopologyByExample.Spaces.CountableDenseExtensionBingExampleH
forms:
  subject: 'the countable dense extension of Bing''s Example H'
---
## Definition

Let $Z$ be [Bing's Example H](../bing-example-h/index.md) and let $D = \{d_0, d_1, d_2, \dots\}$ be a countably infinite set disjoint from $Z$. On $X = Z \cup D$ a set is open when it has the form $V \cup E$, where $V$ is open in $Z$, $E \subseteq D$, and $D \setminus E$ is finite whenever $V \ne \varnothing$. These sets form a topology: the empty set and $X$ are of this form, and if one of $V_i \cup E_i$ in a union has $V_i$ nonempty, then its $E_i$ is cofinite in $D$, so the union has cofinite trace on $D$; the same holds for finite intersections.

## Description

Every point of $D$ is isolated, since $\{d\} = \varnothing \cup \{d\}$ is open. No point of $Z$ is isolated, because every open set containing a point of $Z$ contains all but finitely many points of $D$. The set $D$ is therefore dense, and $Z$ is a closed subspace with its own topology. The sequence $(d_n)$ converges to every point of $Z$.

The singletons of points of $D$ form a countable $\pi$-base, so the space has [countable $\pi$-weight](countable-pi-weight.md) and is therefore [separable](../../theorems/countable-pi-weight-implies-separable.md). It is [T₁](t1.md), since Bing's Example H is. It is [not countably tight](countable-tightness.md): a closed subspace is a copy of $Z$, and in $Z$ countable tightness fails.

Every closed set of $X$ is a $G_\delta$ set. Indeed $Z$ is perfectly normal, so every closed set of $Z$ is a $G_\delta$ set. A closed set $C$ is the intersection over $n$ of the open sets $V_n \cup (E \cup \{d_k : k \ge n\})$, where $E = C \cap D$ and $(V_n)$ are open sets of $Z$ with intersection $C \cap Z$. So the space is a [$G_\delta$-space](gdelta-space.md).

Two distinct points $z, z'$ of $Z$ are limits of the same sequence $(d_n)$. The set $D \cup \{z\}$ is compact but not closed, so the space is [not KC](kc-space.md), hence [not Hausdorff](../../theorems/t2-implies-kc.md), [not $k_1$-Hausdorff](../../theorems/k1-hausdorff-implies-kc-space.md), and [not anticompact](../../theorems/anticompact-t1-implies-kc-space.md). The map $n \mapsto d_n$ and its two limits $z, z'$ give two continuous maps on $\omega + 1$ whose coincidence set is not closed, so the space is [not $k_2$-Hausdorff](k2-hausdorff.md). Finally the space is [not countable dense homogeneous](countable-dense-homogeneous.md): the sets $D$ and $D \cup \{z\}$ are countable and dense, but a homeomorphism maps the set $D$ of isolated points onto itself.
