---
name: The sparse Misra limit
construction: base
conditions:
- condition: nonempty
  status: lean
  lean: instance
lean:
  type: TopologyByExample.MisraSparse.EnumeratedLimit
  module: TopologyByExample.Spaces.MisraEnumeratedLimit
references:
- source: misra-1972
  locator: Example 5.3 and Theorem 5.4, pp. 358–360
  note: The successor/enumeration attachment pattern is used with nonzero limit ordinals.
    Its limit is totally disconnected, contrary to the printed connectedness assertion.
---
## Definition

Let $E_0$ be [Misra’s $E_0$](../misra-e0/index.md), with apices $a$ and $b$, row points $c_\alpha$, cells $a_{\alpha\beta}$ and $b_{\alpha\beta}$, rows $R_\alpha$, and single-sheet apex neighbourhoods $A(\delta)$ and $B(\delta)$ for $\alpha, \beta, \delta < \omega_1$.

To specify which pairs of points receive attached copies of $E_0$ at each step, define a *strand* in a copy of $E_0$ to be either the sequence $(c_\beta)_{\beta < \omega_1}$ of row points or, for a fixed $\alpha < \omega_1$, one of the cell sequences $(a_{\alpha\beta})_{\beta < \omega_1}$ and $(b_{\alpha\beta})_{\beta < \omega_1}$. Define $e : \omega_1 \to \omega_1$ by
$$e(\beta) = \omega \cdot (1 + \beta)$$
using ordinal addition and multiplication; this is the [strictly increasing enumeration of the nonzero countable limit ordinals](results/enumeration.md).

Define spaces $X_n$ and their *designated copies* of $E_0$ inductively for $n \in \mathbb{N}$ as follows. Start with $X_0 = E_0$, whose sole designated copy is $X_0$ itself. Given $X_n$ and its designated copies, form the disjoint union of $X_n$ with a fresh copy of $E_0$ for each strand $(d_\beta)_{\beta < \omega_1}$ in each designated copy of $X_n$ and each ordered pair
$$(d_\beta, d_{\beta+1}) \qquad \text{or} \qquad (d_{e(\beta)}, d_\beta)$$
with $\beta < \omega_1$. In each fresh copy, identify the apex $a$ with the first point of its pair and the apex $b$ with the second point of its pair. Give the resulting quotient $X_{n+1}$ the quotient topology, write $i_n : X_n \to X_{n+1}$ for the canonical *bonding map*, and take the designated copies of $X_{n+1}$ to be precisely the copies just attached.

The **sparse Misra limit** $X_\omega$ is the quotient of $\bigsqcup_{n \in \mathbb{N}} X_n$ that identifies each point $x \in X_n$ with $i_n(x) \in X_{n+1}$, endowed with the quotient topology. Write $j_n : X_n \to X_\omega$ for the canonical map from stage $n$.

## Description

The space is a [Hausdorff](t2.md), [totally disconnected](totally-disconnected.md) [P-space](p-space.md) of [cardinality $\aleph_1$](results/cardinality.md). It is [semiregular](semiregular.md) and [metacompact](metacompact.md), but [not Urysohn](urysohn.md), [not pseudocompact](pseudocompact.md), [not locally connected](locally-connected.md), [not countably paracompact](countably-paracompact.md) and does [not satisfy the countable chain condition](countable-chain-condition.md). The images of its finite stages are [closed](results/closed-stages.md) and [nowhere dense](results/nowhere-dense-stages.md), so $X_\omega$ is [meagre](second-category.md).

Whereas the [all-pairs Misra limit](../misra-all-pairs-limit/index.md) attaches copies along every ordered pair of points and is [connected](../misra-all-pairs-limit/connected.md), here [every preconnected subset meeting a finite stage lies entirely in that stage](results/preconnected-stages.md), which yields total disconnectedness.
