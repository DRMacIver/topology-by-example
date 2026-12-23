---
name: Cozero complemented
aliases: []
role: secondary
cross_ids:
  pi-base: P000061
lean: TopologyByExample.CozeroComplementedSpace X
lean_invariant: TopologyByExample.Homeomorph.cozeroComplementedSpace_iff
forms:
  adjective: cozero complemented
  predicate: is cozero complemented
  negation: is not cozero complemented
  plural: are cozero complemented
  plural_negation: are not cozero complemented
---
## Definition

A *[cozero set](../glossary/zero-and-cozero-sets.md)* in $X$ is a set $\{x \in X : f(x) \ne 0\}$ for some
continuous $f : X \to \mathbb{R}$. A space $X$ is **cozero complemented**
if for every cozero set $U$ there is a cozero set $V$ disjoint from $U$
such that $U \cup V$ is dense in $X$.

## Motivation

Cozero complementation captures an algebraic regularity property of the ring $C(X)$ of continuous real-valued functions: for Tychonoff spaces, $X$ is cozero complemented if and only if the minimal prime spectrum of $C(X)$ is compact. It is a common generalisation of [basically disconnected](basically-disconnected.md) spaces (and hence [extremally disconnected](extremally-disconnected.md) spaces) as well as all metrizable spaces. The property therefore bridges point-set topology and the algebraic study of rings of continuous functions.
