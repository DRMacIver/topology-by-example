---
name: "Katětov's subspace of βℕ"
aliases: [Katětov's non-normal subspace of βℕ]
cross_ids:
  pi-base: S000216
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.KatetovSubspace (Filter.hyperfilter ℕ)"
  module: TopologyByExample.Spaces.CofiniteAndFilter.Bundle02
forms:
  subject: Katětov's subspace of βℕ
---
## Definition

Let $\beta\mathbb{N}$ be the
[Stone–Čech compactification of the natural numbers](../stone-cech-naturals/index.md): the set
of ultrafilters on $\mathbb{N}$, with the base of open sets
$\widehat{A} = \{u : A \in u\}$, $A \subseteq \mathbb{N}$. Write $\hat{k}$ for the principal
ultrafilter $\{A : k \in A\}$. An ultrafilter is *free* if it contains every subset of
$\mathbb{N}$ with finite complement.

Fix a bijection $\varphi : \mathbb{N} \to \mathbb{Q}$ and a free ultrafilter $v$ on
$\mathbb{N}$. For a real number $r$ and $n \in \mathbb{N}$ let
$s_n(r) = \lfloor 2^n r \rfloor / 2^n$, a rational number with
$r - 2^{-n} < s_n(r) \le r$, so that $s_n(r) \to r$. Let $c_r(n) = \varphi^{-1}(s_n(r))$ be its
index, let $E_r = \{c_r(n) : n \in \mathbb{N}\}$, and let
$$p_r = \{A \subseteq \mathbb{N} : \{n : c_r(n) \in A\} \in v\}.$$
It is an ultrafilter on $\mathbb{N}$, since taking preimages under $c_r$ respects inclusions,
intersections and complements, and it contains $E_r$, since $\{n : c_r(n) \in E_r\} = \mathbb{N}$.

**Katětov's subspace of $\beta\mathbb{N}$** is the subspace
$$X = \{\hat{k} : k \in \mathbb{N}\} \cup \{p_r : r \in \mathbb{R} \setminus \mathbb{Q}\}$$
of $\beta\mathbb{N}$. Write $D = \{p_r : r \in \mathbb{R} \setminus \mathbb{Q}\}$. The point
$p_r$ lies over $r$:
[for every neighbourhood $V$ of $r$, the set $\{k : \varphi(k) \in V\}$ belongs to $p_r$](results/points-over-reals.md).
For $r$ irrational, [$p_r$ is free](results/free-points.md), and
[$E_r \in p_t$ only for $t = r$](results/almost-disjoint-points.md).

## Description

The space is [separable](separable.md), and $D$ is a
[closed discrete subset of cardinality $\mathfrak{c}$](closed-discrete-continuum.md), so it is
not normal, since
[a separable space with a closed discrete subset of cardinality $\mathfrak{c}$ is not normal](../../theorems/jones-lemma-implies-not-normal.md).
It is [zero-dimensional](zero-dimensional.md), [totally separated](totally-separated.md),
[extremally disconnected](extremally-disconnected.md) and [scattered](scattered.md). It is
[not weakly locally compact](weakly-locally-compact.md) and
[not pseudocompact](pseudocompact.md).
