---
name: "Michael's subspace of Bing's Example G"
aliases: []
cross_ids:
  steen-seebach: [143]
  pi-base: S000137
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: "TopologyByExample.BingExampleG.Michael"
  module: TopologyByExample.Spaces.BingPart02
forms:
  subject: "Michael's subspace of Bing's Example G"
references:
  - {source: steen-seebach-2e, locator: "Examples 142–143, pp. 157–158"}
---
## Definition

Let $P = \mathcal{P}(\mathbb{R})$ be the power set of $\mathbb{R}$, and let $X = \{0, 1\}^P$ carry the topology of [Bing's Example G](../bing-example-g/index.md). As on that page, write $\operatorname{supp}(x) = \{A \in P : x(A) = 1\}$ for the *support* of $x \in X$, define the *principal point* $x_r \in X$ for each $r \in \mathbb{R}$ by $x_r(A) = 1$ if $r \in A$ and $x_r(A) = 0$ otherwise, and set $M = \{x_r : r \in \mathbb{R}\}$. For $x \in X$ and a finite subset $F \subseteq P$, write
$$
C(x, F) = \{y \in X : y(A) = x(A) \text{ for all } A \in F\}
$$
for the *finite-coordinate cylinder*, and for $A \in P$ write $C^+(A) = \{y \in X : y(A) = 1\}$ and $C^-(A) = \{y \in X : y(A) = 0\}$.

Let $X_{\mathrm{fin}} = \{x \in X : \operatorname{supp}(x) \text{ is finite}\}$ be the set of points with finite support. **Michael's subspace** is $Y = M \cup X_{\mathrm{fin}}$ equipped with the subspace topology from Bing's Example G. Since every principal point $x_r$ has uncountable support $\{A \subseteq \mathbb{R} : r \in A\}$ of cardinality $2^{\mathfrak{c}}$, the sets $M$ and $X_{\mathrm{fin}}$ are disjoint. Every point of $X \setminus M$ is isolated in Bing's Example G; consequently, $X \setminus Y$ is open (so $Y$ is a closed subspace of Bing's Example G), every point of $X_{\mathrm{fin}}$ is isolated in $Y$, and the sets $C(x_r, F) \cap Y$ for finite $F \subseteq P$ form a neighbourhood base at each $x_r \in M$.

## Description

The space is [perfectly normal](perfectly-normal.md), [metacompact](metacompact.md), [zero-dimensional](zero-dimensional.md) and [scattered](scattered.md), yet [not fully T₄](fully-t4.md) and therefore not paracompact, since [normal paracompact spaces are fully T₄](../../theorems/normal-paracompact-implies-fully-t4.md). It is also [not first countable](first-countable.md), [not extremally disconnected](extremally-disconnected.md), does [not satisfy the countable chain condition](countable-chain-condition.md), contains a [closed discrete subspace of cardinality $\mathfrak{c}$](closed-discrete-continuum.md), and has cardinality $2^{\mathfrak{c}}$ (which is [at most $2^{\mathfrak{c}}$](cardinality-at-most-2-to-c.md) and [greater than $\mathfrak{c}$](cardinality-c.md)).
