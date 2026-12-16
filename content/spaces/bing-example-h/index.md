---
name: "Bing's Example H"
aliases: []
cross_ids: {}
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.BingExampleH.Space
  module: TopologyByExample.Spaces.General.Bundle13
references:
  - {source: bing-1951-metrization, locator: "Example H, pp. 185–186"}
forms:
  subject: Bing's Example H
---
## Definition

Put $Q = \mathcal{P}(\mathbb{R})$ and $X = \mathbb{N}^Q$. For each $p \in \mathbb{R}$, define $x_p \in X$ by $x_p(q) = 1$ if $p \in q$ and $x_p(q) = 0$ otherwise; we call the points of $M = \{x_p : p \in \mathbb{R}\}$ the *distinguished points*. Every point of $X \setminus M$ is isolated. At each distinguished point $x_p$, a basic neighbourhood is a *spike of height $n$*, defined for a finite set $F \subseteq Q$ and $n \in \mathbb{N}$ by
$$N(p, F, n) = \{x_p\} \cup \{y \in X : (\forall q \in Q)\ y(q) > n + 1 \text{ and } (\forall q \in F)\ y(q) \equiv x_p(q) \pmod{2}\}.$$

These spikes together with the singletons $\{y\}$ for $y \in X \setminus M$ form a base for a topology on $X$. Every $y \in N(p, F, n) \setminus \{x_p\}$ satisfies $y(\emptyset) > n + 1 \ge 1$, whereas $x_r(\emptyset) = 0$ for all $r \in \mathbb{R}$, so $y \notin M$ and $\{y\}$ is a basic open set inside $N(p, F, n)$. At a distinguished point $x_p$, the intersection $N(p, F_1, n_1) \cap N(p, F_2, n_2)$ contains the spike $N(p, F_1 \cup F_2, \max(n_1, n_2))$.

## Description

This space is [perfectly normal](perfectly-normal.md) and
[zero-dimensional](zero-dimensional.md), but
[not collectionwise normal](results/not-collectionwise-normal.md).
It is [countably paracompact](../../theorems/perfectly-normal-implies-countably-paracompact.md), although it is
[not metacompact](metacompact.md). Its underlying set has
[cardinality $2^{2^{\mathfrak c}}$](results/cardinality.md).
