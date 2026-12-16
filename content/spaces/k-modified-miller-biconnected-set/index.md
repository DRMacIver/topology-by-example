---
name: K-modified Miller biconnected set
aliases: []
construction: base
requires: [ch]
conditions:
  - condition: nonempty
    status: lean
    lean: instance
    lean_proof: TopologyByExample.S2MillerRefinements.KModifiedMiller.nonempty required_pos_ch
  - condition: nontrivial
    status: lean
    lean: instance
    lean_proof: TopologyByExample.S2MillerRefinements.KModifiedMiller.nontrivial required_pos_ch
lean:
  type: TopologyByExample.S2MillerRefinements.KModifiedMiller.Space required_pos_ch
  module: TopologyByExample.Spaces.SetTheoretic.Bundle06
forms:
  subject: the K-modified Miller biconnected set
references:
  - source: steen-seebach-2e
    locator: Example 131, pp. 148–150
    note: source for Miller's biconnected set used in the refinement
---
## Definition

Assume the [continuum hypothesis](../../axioms/ch.md). Let $M$ be [Miller's biconnected set](../miller-biconnected-set/index.md) with its Euclidean metric $d$, and fix a point $p_0 \in M$ outside the countable dense seed $\Delta_0$ used in its construction. Choose a second point $q_0 \in M \setminus \{p_0\}$ and set $d_0 = d(p_0, q_0) > 0$. For each $n \in \mathbb{N}$, define the open annulus
$$A_n = \left\{z \in M : \frac{d_0}{2n + 4} < d(z, p_0) < \frac{d_0}{2n + 3}\right\}.$$
Because $M$ is connected and $d(\cdot, p_0)$ takes the values $0$ at $p_0$ and $d_0$ at $q_0$, the intermediate value theorem ensures that each annulus $A_n$ is nonempty. Choose a point $c_n \in A_n$ for each $n \in \mathbb{N}$, and let $K = \{c_n : n \in \mathbb{N}\}$. The sequence $(c_n)_{n \in \mathbb{N}}$ consists of pairwise distinct points outside $\{p_0\}$ converging to $p_0$ in the Euclidean topology on $M$, and $K$ has empty interior in $M$.

The **K-modified Miller biconnected set** $M_K$ is the set $M$ equipped with the finer topology whose open sets are all sets of the form
$$V \cup (W \setminus K),$$
where $V$ and $W$ are open in $M$.

## Description

Under the [continuum hypothesis](../../axioms/ch.md), the K-modified Miller biconnected set is [functionally Hausdorff](functionally-hausdorff.md), [biconnected](biconnected.md), [dispersion-free](has-dispersion-point.md), and [countably metacompact](countably-metacompact.md), yet [not regular](regular.md).

Because it is functionally Hausdorff, it is Urysohn and Hausdorff, and because it is nontrivial and functionally Hausdorff, it is not strongly connected (by [strongly connected functionally Hausdorff spaces have at most one point](../../theorems/strongly-connected-functionally-hausdorff-implies-subsingleton.md)). Being biconnected and Hausdorff, it is [connected](../../theorems/biconnected-implies-connected.md) and [totally path disconnected](../../theorems/biconnected-t2-implies-totally-path-disconnected.md), hence not path connected and not locally connected (by [biconnected Hausdorff locally connected spaces have at most one point](../../theorems/biconnected-t2-locally-connected-implies-subsingleton.md)). Because it is not regular, it is neither completely regular, normal, completely normal, perfectly normal, nor metrizable.
