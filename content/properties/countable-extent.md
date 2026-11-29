---
name: Countable extent
aliases: [ℵ₁-compact]
role: secondary
cross_ids:
  steen-seebach: aleph-1-compact
  pi-base: P000198
lean: "∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)"
---
## Definition

A space $X$ has **countable extent** if every uncountable subset of $X$ has an
accumulation point: a point $x$ every neighbourhood of which contains a point
of the subset other than $x$.

Equivalently, every closed discrete subset of $X$ is countable. A set $D$ has
no accumulation point exactly when it is closed and discrete: if no point is an
accumulation point of $D$, then each $x \notin D$ has a neighbourhood missing
$D$, so $D$ is closed, and each $x \in D$ has a neighbourhood meeting $D$ only
in $x$, so $D$ is discrete; conversely, if $D$ is closed and discrete, a point
outside $D$ has the neighbourhood $X \setminus D$, and a point $x \in D$ has a
neighbourhood meeting $D$ only in $x$.
