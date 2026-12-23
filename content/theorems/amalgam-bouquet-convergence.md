---
name: Tightness and sequences in amalgam bouquets
kind: transfer
operator: amalgam-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~arg1.countable-tightness, result.countable-tightness]
  - [~result.countable-tightness, arg1.countable-tightness]
  - [~arg1.sequential, result.sequential]
  - [~result.sequential, arg1.sequential]
  - [~arg1.t1, ~result.frechet-urysohn, arg1.discrete]
  - [~arg1.discrete, result.frechet-urysohn]
  - [~result.first-countable, arg1.finite]
status: lean
lean: TopologyByExample.LiphamAmalgam.final_convergence_transfers
lean_proof: "TopologyByExample.LiphamAmalgam.final_convergence_transfers X"
---
## Statement

Let $X$ be a nonempty space. The [amalgam bouquet](../operators/amalgam-bouquet.md) over $X$ is [countably tight](../properties/countable-tightness.md) or [sequential](../properties/sequential.md) if and only if $X$ has the same property. If $X$ is a [$T_1$ space](../properties/t1.md) and the bouquet is a [Fréchet–Urysohn space](../properties/frechet-urysohn.md), then $X$ is [discrete](../properties/discrete.md). Conversely, the bouquet over a nonempty discrete space is a Fréchet–Urysohn space. If the bouquet is [first countable](../properties/first-countable.md), then $X$ is [finite](../properties/finite.md).

## Proof

The model of this bouquet is the [Cantor tree metric amalgam](../spaces/cantor-tree-metric-amalgam/index.md). It is [completely metrizable](../spaces/cantor-tree-metric-amalgam/completely-metrizable.md) and [connected](../spaces/cantor-tree-metric-amalgam/biconnected.md), and every subset of its set of ports is closed. The proof of the first two sentences for the [countable metric bridge bouquet](countable-metric-bridge-bouquet-sequential-convergence.md) uses nothing else about the model, so it applies here with ports in place of apexes.

Let $Y$ be the model, $P$ its set of ports, $p$ the port replaced by the base and $c_x$ the map of $Y$ onto the copy with index $x$. Suppose first that $X$ is discrete, and let $A$ be a subset of the bouquet. The union of the closures of the parts of $A$ in the single copies is closed: its traces on the copies are closed, since they differ from closed sets only by points of $P$, and all subsets of $P$ are closed. So a point of $\overline A$ is in the closure of the part of $A$ in one copy, which is metrizable, and it is the limit of a sequence in $A$.

Suppose now that $X$ is infinite, let $q$ be a shared port, and let $W_1,W_2,\dots$ be neighbourhoods of $q$. Choose distinct $x_n\in X$. Since $q$ is not isolated in $Y$, there are points $y_n\notin P$ with $c_{x_n}(y_n)\in W_n$. The set of the points $c_{x_n}(y_n)$ is closed, because it misses $X$ and has at most one point in each copy. Its complement is a neighbourhood of $q$ that contains no $W_n$. So the bouquet is not first countable at $q$. $\blacksquare$
