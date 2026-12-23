---
name: Neighbourhood bases and density in finite blade fans
kind: transfer
operator: finite-blade-fan
clauses:
  - [~arg1.t1, ~arg1.first-countable, result.first-countable]
  - [~arg1.t1, ~result.first-countable, arg1.first-countable]
  - [~arg1.t1, ~arg1.countable-tightness, result.countable-tightness]
  - [~arg1.t1, ~result.countable-tightness, arg1.countable-tightness]
  - [~arg1.separable, result.separable]
  - [~result.separable, arg1.separable]
  - [~arg1.t1, ~result.sequentially-discrete]
  - [~arg1.t1, ~result.sigma-locally-finite-base]
conditions: [arg1.nonempty]
status: lean
lean: TopologyByExample.BladeFan.firstCountableTopology_iff
lean_proof: "⟨fun h ↦ by let := h; exact (TopologyByExample.BladeFan.firstCountableTopology_iff (X := X)).2, fun h ↦ by let := h; exact (TopologyByExample.BladeFan.firstCountableTopology_iff (X := X)).1, fun h ↦ by let := h; exact (TopologyByExample.BladeFan.countablyTightSpace_iff (X := X)).2, fun h ↦ by let := h; exact (TopologyByExample.BladeFan.countablyTightSpace_iff (X := X)).1, (TopologyByExample.BladeFan.separableSpace_iff (X := X)).2, (TopologyByExample.BladeFan.separableSpace_iff (X := X)).1, fun h ↦ by let := h; exact TopologyByExample.BladeFan.not_sequentiallyDiscreteSpace (X := X), fun h ↦ by let := h; exact TopologyByExample.BladeFan.not_sigmaLocallyFiniteBase (X := X)⟩"
---
## Statement

Let $X$ be a nonempty space. The [finite blade fan](../operators/finite-blade-fan.md) $\Phi_{0}(X)$ is [separable](../properties/separable.md) if and only if $X$ is. Let $X$ also be [T₁](../properties/t1.md). Then $\Phi_{0}(X)$ is [first countable](../properties/first-countable.md) if and only if $X$ is, and it is [countably tight](../properties/countable-tightness.md) if and only if $X$ is. It is not [sequentially discrete](../properties/sequentially-discrete.md), and it has no [σ-locally finite base](../properties/sigma-locally-finite-base.md).

## Proof

If $\Phi_{0}(X)$ is separable, then so is $K$, which has a coarser topology, and hence [$X\times C$ is separable](uniform-cone-separable.md), and so is $X$. Conversely, let $A$ be a countable dense subset of $X$. The space $C$ has disjoint countable dense subsets $D_0,D_1,\dots$. For example, take different classes of the equivalence relation that identifies two sequences if they differ in only finitely many terms. There is also a dense sequence $t_0,t_1,\dots$ in $(0,1]$. Let $M$ be the countable set of all points $(a,c,t_n)$ with $n\in\mathbb N$, $a\in A$ and $c\in D_n$. It has at most one point in each blade. A nonempty open set of $\Phi_{0}(X)$ contains a set $(U\times V\times I)\setminus E$ with $U\subseteq X$, $V\subseteq C$ and $I\subseteq(0,1]$ open and nonempty and $E\in\mathcal J$. Choose $n$ with $t_n\in I$ and $a\in A\cap U$. The set $V\cap D_n$ is infinite, so it contains a point $c$ such that the blade of $(a,c)$ does not meet $E$. The point $(a,c,t_n)$ is in $M$ and in the given open set. So $M$ is dense.

Now let $X$ be T₁. For a point $z$ of $K$ let $S_z$ be the set that consists of $z$ and all points that are not in the same blade as $z$, with $S_\infty=K$. We use the following fact.

*The sets $U\cap S_z$ with $U$ a neighbourhood of $z$ in $K$ form a neighbourhood base of $z$ in $\Phi_{0}(X)$.* Let $z=(y,t)$ first. The points $(y,s)\ne z$ with $s\ge t/2$ form a member $E$ of $\mathcal J$, and the points of height greater than $t/2$ form an open set $U_0$. Since $(U\cap U_0)\setminus E\subseteq U\cap S_z$, the latter set is a neighbourhood of $z$. Conversely, let $U\setminus E$ be a neighbourhood of $z$ with $U$ open in $K$ and $E\in\mathcal J$. The set $E$ meets only finitely many blades. The union of those of them that do not contain $z$ is closed in $K\setminus\{\infty\}$, because $X\times C$ is T₁. Let $U'$ be $U\setminus\{\infty\}$ without these blades. Then $U'\cap S_z\subseteq U\setminus E$. For $z=\infty$ note that each $E\in\mathcal J$ is disjoint from a neighbourhood $\{\infty\}\cup\{(y,t):t<\varepsilon\}$ of $\infty$.

Let $c\in C$. The set $X\times\{c\}\times\{1\}$ is closed in $K$, and it has at most one point in common with each blade. So by the fact above its topologies as a subspace of $K$ and of $\Phi_{0}(X)$ agree, and it is a closed copy of $X$ in $\Phi_{0}(X)$. First countability and countable tightness pass to subspaces, so $X$ has these properties if $\Phi_{0}(X)$ does.

If $X$ is first countable, then $X\times C$ is first countable, and hence [$K$ is first countable](uniform-cone-first-countable.md). By the fact above, $\Phi_{0}(X)$ is first countable. If $X$ is countably tight, then $X\times C$ [is countably tight](product-countable-tightness-first-countable.md), and hence [$K$ is countably tight](uniform-cone-countable-tightness.md). Let $z$ be in the closure of a set $A$ in $\Phi_{0}(X)$. Then $z$ is in the closure of $A\cap S_z$ in $K$, and so in the closure of a countable set $B\subseteq A\cap S_z$. Since $B\subseteq S_z$, the point $z$ is in the closure of $B$ in $\Phi_{0}(X)$.

Let $x\in X$, and let $c_n\in C$ be distinct points that converge to a point $c$ different from all $c_n$. The points $(x,c_n,1)$ are in different blades, so they converge to $(x,c,1)$ in $\Phi_{0}(X)$. So $\Phi_{0}(X)$ is not sequentially discrete.

Finally, suppose that $\Phi_{0}(X)$ has a σ-locally finite base. Then so does its subspace $Y$ that consists of $\infty$ and all points $(x,c,t)$ with $c\in C$ and $t\in(0,1]$, for a fixed $x\in X$. This is the finite blade fan over the space $\{x\}$. So it is separable by what we have shown, and [second countable](countable-chain-condition-sigma-locally-finite-base-implies-second-countable.md). But the points $(x,c,t)$ with a fixed $c$ and $t\ge\tfrac12$ form an uncountable discrete subspace of $Y$, a contradiction. $\blacksquare$
