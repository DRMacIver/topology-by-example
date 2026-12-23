---
name: σ-locally compact
aliases: [exhaustible by compacts]
cross_ids:
  steen-seebach: sigma-locally-compact
  pi-base: P000025
lean: SigmaCompactSpace X ∧ WeaklyLocallyCompactSpace X
lean_invariant: TopologyByExample.Homeomorph.sigmaLocallyCompact_iff
references:
  - {source: steen-seebach-2e, locator: "p. 21", note: "definition, as σ-compact and locally compact"}
forms:
  adjective: σ-locally compact
  predicate: is σ-locally compact
  negation: is not σ-locally compact
  plural: are σ-locally compact
  plural_negation: are not σ-locally compact
---
## Definition

A space $X$ is **σ-locally compact** if it is [σ-compact](sigma-compact.md) and
[weakly locally compact](weakly-locally-compact.md).

Equivalently, $X$ is the union of compact sets $K_0, K_1, K_2, \dots$ with
$K_n \subseteq \operatorname{int} K_{n+1}$ for every $n$.

*Such a sequence makes $X$ σ-locally compact.* $X$ is a countable union of
compact sets, and each point $x$ lies in some $K_n$, so in
$\operatorname{int} K_{n+1}$, and $K_{n+1}$ is a compact neighbourhood of $x$.

*A σ-locally compact space has such a sequence.* First, every compact set
$K \subseteq X$ lies in the interior of a compact set $L$: each $x \in K$ has a
compact neighbourhood $N_x$, finitely many of the open sets
$\operatorname{int} N_x$ cover $K$, and the union $L$ of the corresponding
$N_x$ is compact with $K \subseteq \operatorname{int} L$. Now write
$X = C_0 \cup C_1 \cup C_2 \cup \dots$ with each $C_n$ compact, put
$K_0 = C_0$, and, given $K_n$, choose a compact $L_n$ with
$K_n \subseteq \operatorname{int} L_n$ and put $K_{n+1} = L_n \cup C_{n+1}$.
Each $K_n$ is compact, $K_n \subseteq \operatorname{int} K_{n+1}$, and the
$K_n$ cover $X$ because $C_n \subseteq K_n$. $\blacksquare$

## Motivation

σ-local compactness captures the spaces that can be exhausted by an increasing sequence of compact sets, each lying in the interior of the next. This exhaustion property is the standard setting for analysis, measure theory, and potential theory on non-compact spaces such as Euclidean spaces $\mathbb{R}^n$ and second-countable manifolds, where global problems can be solved by passing to a limit over compact pieces. It strictly strengthens both [σ-compactness](sigma-compact.md) and [weak local compactness](weakly-locally-compact.md) individually.

## Conventions

- A space with a sequence of compact sets as above is also called
  *exhaustible by compacts*.
