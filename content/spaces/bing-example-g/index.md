---
name: "Bing's Example G"
aliases: []
cross_ids:
  steen-seebach: [142]
  pi-base: S000136
construction: base
forms:
  subject: Bing’s Example G
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: "TopologyByExample.BingExampleG.Space"
  module: TopologyByExample.Spaces.General.Bundle22
references:
  - {source: steen-seebach-2e, locator: "Examples 142–143, pp. 157–158"}
---
## Definition

Let $P = \mathcal{P}(\mathbb{R})$ be the power set of $\mathbb{R}$, and let $X = \{0, 1\}^P$ be the set of all functions $x : P \to \{0, 1\}$. The *support* of $x \in X$ is $\operatorname{supp}(x) = \{A \in P : x(A) = 1\}$. For each $r \in \mathbb{R}$, define the *principal point* $x_r \in X$ by
$$x_r(A) = \begin{cases} 1 & \text{if } r \in A, \\ 0 & \text{if } r \notin A, \end{cases}$$
and let $M = \{x_r : r \in \mathbb{R}\}$ be the set of principal points. Distinct real numbers give distinct principal points (since $x_r(\{s\}) = 1$ if and only if $r = s$), and each $x_r$ has uncountable support $\{A \subseteq \mathbb{R} : r \in A\}$ of cardinality $2^{\mathfrak{c}}$.

For $x \in X$ and a finite subset $F \subseteq P$, define the *finite-coordinate cylinder*
$$C(x, F) = \{y \in X : y(A) = x(A) \text{ for all } A \in F\}.$$
For a single coordinate $A \in P$, write $C^+(A) = \{y \in X : y(A) = 1\}$ for the *positive cylinder* at $A$ and $C^-(A) = \{y \in X : y(A) = 0\}$ for the *negative cylinder* at $A$.

**Bing's Example G** is the set $X$ equipped with the topology in which a set $U \subseteq X$ is open if, for every $x_r \in U \cap M$, there is a finite subset $F \subseteq P$ such that $C(x_r, F) \subseteq U$. This is a topology: the condition passes to arbitrary unions, and to finite intersections because $C(x_r, F_1) \cap C(x_r, F_2) = C(x_r, F_1 \cup F_2)$. Equivalently, the topology refines the product topology on $\{0, 1\}^P$ by isolating every point outside $M$ while keeping the product neighbourhoods at points of $M$. In particular, every finite-coordinate cylinder $C(x, F)$ is open, every singleton $\{y\}$ with $y \notin M$ is open, and $M$ is closed.

## Description

The space is [completely normal](completely-normal.md), [countably paracompact](countably-paracompact.md), [zero-dimensional](zero-dimensional.md) and [scattered](scattered.md), yet it is [not metacompact](metacompact.md), [not fully T₄](fully-t4.md) and [not perfectly normal](perfectly-normal.md). It is also [not first countable](first-countable.md), [not weakly locally compact](weakly-locally-compact.md), [not extremally disconnected](extremally-disconnected.md), does [not satisfy the countable chain condition](countable-chain-condition.md), has [cardinality strictly greater than $2^{\mathfrak{c}}$](cardinality-at-most-2-to-c.md), and contains a [closed discrete subspace of cardinality $\mathfrak{c}$](closed-discrete-continuum.md). Its closed [Michael subspace](../michael-bing-subspace/index.md) is [metacompact](../michael-bing-subspace/metacompact.md) and [perfectly normal](../michael-bing-subspace/perfectly-normal.md), yet still [not fully T₄](../michael-bing-subspace/fully-t4.md).
