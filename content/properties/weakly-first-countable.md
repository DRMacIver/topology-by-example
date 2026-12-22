---
name: Weakly first countable
role: secondary
cross_ids:
  pi-base: P000228
lean: TopologyByExample.RadialMore.Weak X
lean_invariant: TopologyByExample.RadialMore.weak_iff
forms:
  adjective: weakly first countable
  predicate: is weakly first countable
  negation: is not weakly first countable
  plural: are weakly first countable
  plural_negation: are not weakly first countable
---
## Definition

A space is **weakly first countable** if at each point $x$ one can
choose a decreasing sequence of sets $V_n(x)$ containing $x$ so that
$U$ is open exactly when each $x\in U$ has some $n$ with
$V_n(x)\subseteq U$. The sets $V_n(x)$ need not be neighbourhoods of $x$.

## Motivation

Weak first countability relaxes [first countability](first-countable.md) by
replacing countable neighbourhood bases with countable weak bases, whose members
need not be neighbourhoods themselves. Every weakly first countable space is
[sequential](sequential.md), and a space is first countable precisely when it is
both weakly first countable and [Fréchet–Urysohn](frechet-urysohn.md).
