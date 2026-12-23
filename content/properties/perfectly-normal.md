---
name: Perfectly normal
aliases: [perfectly T₄]
cross_ids:
  steen-seebach: perfectly-normal
  pi-base: P000015
  mathlib: PerfectlyNormalSpace
book_bundles: [t1]
lean: PerfectlyNormalSpace X
lean_invariant: TopologyByExample.Homeomorph.perfectlyNormalSpace_iff
references:
  - {source: willard, locator: "15C", note: "defines perfectly normal T₁ spaces, by functions, and shows them to be the T₄ spaces whose closed sets are $G_\\delta$"}
  - {source: steen-seebach-2e, locator: "p. 16", note: "calls this property perfectly T₄ and uses \"perfectly normal\" for perfectly normal T₁ spaces"}
forms:
  adjective: perfectly normal
  predicate: is perfectly normal
  negation: is not perfectly normal
  plural: are perfectly normal
  plural_negation: are not perfectly normal
---
## Definition

A set is a *$G_\delta$ set* if it is the intersection of countably many open sets. A
space $X$ is **perfectly normal** if it is [normal](normal.md) and every closed
subset of $X$ is a $G_\delta$ set.

Equivalently, every closed set $F \subseteq X$ is the zero set
$f^{-1}(0)$ of a continuous function $f : X \to [0, 1]$.

- Suppose that $X$ is perfectly normal, and write
  $F = \bigcap_{n=0}^{\infty} U_n$ with each $U_n$ open (taking $U_n = X$ for
  all $n$ if the family is empty, and repeating a member if it is finite). For
  each $n \in \mathbb{N}$ the sets $F$ and $X \setminus U_n$ are disjoint and
  closed, so by [Urysohn's lemma](../theorems/urysohns-lemma.md) there is a
  continuous $f_n : X \to [0, 1]$ that is $0$ on $F$ and $1$ on
  $X \setminus U_n$. The series $f = \sum_{n=0}^{\infty} 2^{-n-1} f_n$ converges
  uniformly, so $f$ is continuous, with values in $[0, 1]$. It vanishes on $F$,
  and if $x \notin F$ then $x \notin U_n$ for some $n$, so
  $f(x) \ge 2^{-n-1} f_n(x) > 0$.
- Suppose that every closed set is a zero set. A zero set $f^{-1}(0)$ is the
  intersection $\bigcap_{n=0}^{\infty} f^{-1}([0, 1/(n+1)))$ of countably many
  open sets, so it is a $G_\delta$ set. Let $A$ and $B$ be disjoint closed sets,
  with $A = f^{-1}(0)$ and $B = g^{-1}(0)$. The sets
  $U = \{x \in X : f(x) < g(x)\}$ and $V = \{x \in X : g(x) < f(x)\}$ are open
  and disjoint. A point $a \in A$ has $f(a) = 0 < g(a)$, since $a \notin B$, so
  $A \subseteq U$; likewise $B \subseteq V$. So $X$ is normal.

## Motivation

In a perfectly normal space every closed set is the zero set of a continuous real-valued function. This strengthens [normality](normal.md), and is equivalent to being normal with [every closed set a $G_\delta$ set](../theorems/normal-gdelta-space-implies-perfectly-normal.md). It holds in every [metrizable](../theorems/metrizable-implies-perfectly-normal.md) space and is [inherited by subspaces](../theorems/subspace-perfectly-normal.md), so it implies [complete normality](../theorems/perfectly-normal-implies-completely-normal.md). The [ordinal space $\omega_1$](../spaces/omega-one/index.md) is completely normal but not perfectly normal.

## Conventions

- Some authors call this property perfectly T₄ and use "perfectly normal" for
  perfectly normal T₁ spaces. Perfectly normal T₁ spaces are also called T₆
  spaces.
