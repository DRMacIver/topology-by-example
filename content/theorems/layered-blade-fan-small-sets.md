---
name: Countable subsets of layered blade fans
kind: transfer
operator: layered-blade-fan
clauses:
  - [result.anticompact]
  - [~result.separable]
  - [~result.countable-tightness]
  - [~result.semiregular]
  - [~result.countably-paracompact]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.BladeFan.anticompactSpace
lean_proof: "⟨TopologyByExample.BladeFan.anticompactSpace (X := X) (b := true), TopologyByExample.BladeFan.not_separableSpace (X := X) (b := true), TopologyByExample.BladeFan.not_countablyTightSpace (X := X) (b := true), TopologyByExample.BladeFan.not_semiregular (X := X) (k := some true), TopologyByExample.BladeFan.not_countablyParacompact (X := X) (k := some true)⟩"
---
## Statement

Let $X$ be a nonempty space. The [layered blade fan](../operators/layered-blade-fan.md) $\Phi_{1}^{\ast}(X)$ is [anticompact](../properties/anticompact.md). It is neither [separable](../properties/separable.md) nor [countably tight](../properties/countable-tightness.md) nor [semiregular](../properties/semiregular.md) nor [countably paracompact](../properties/countably-paracompact.md).

## Proof

A countable subset of $\Phi_{1}^{\ast}(X)$ meets only countably many blades, so it is in $\mathcal J$, and it is closed and discrete. An infinite compact set would contain an infinite closed discrete subset, which is impossible. So all compact sets are finite. A countable set is closed, and it is not the whole space by the first fact in the [description of the fan](../operators/layered-blade-fan.md). So $\Phi_{1}^{\ast}(X)$ is not separable. The same fact shows that no point $w$ is isolated, so $w$ is in the closure of the complement of $\{w\}$. It is not in the closure of a countable subset of this complement, as such a set is closed. So $\Phi_{1}^{\ast}(X)$ is not countably tight.

Let $y\in X\times C$ and put $q_n=(y,1-\tfrac1{n+2})$ for $n\in\mathbb N$. The set $F_n=\{q_m:m\ge n\}$ is in $\mathcal J$, so it is closed in $\Phi_{1}^{\ast}(X)$. In $K$ the point $z=(y,1)$ is in the closure of every $F_n$.

The complement $W$ of $F_0$ is an open neighbourhood of $z$ in $\Phi_{1}^{\ast}(X)$. If $\Phi_{1}^{\ast}(X)$ were semiregular, then $W$ would contain an open neighbourhood $G$ of $z$ that is the interior of its closure. By the third fact, the closure of $G$ is its closure in $K$, and $G$ is the interior of this set in $K$. So $G$ would be open in $K$ and contain some $q_m$, a contradiction.

The sets $F_n$ are decreasing and have empty intersection. If $\Phi_{1}^{\ast}(X)$ were countably paracompact, there would be [open sets $G_n\supseteq F_n$ whose closures have empty intersection](countably-paracompact-decreasing-closed-sets.md). But the closure of $G_n$ in $\Phi_{1}^{\ast}(X)$ is its closure in $K$, and this contains $z$ for every $n$. $\blacksquare$
