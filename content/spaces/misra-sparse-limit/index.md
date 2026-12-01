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

Let $E_0$ be [Misra’s two-sheet space](../misra-e0/index.md), with apices $a,b$, row points $c_\alpha$ and cells $a_{\alpha\beta},b_{\alpha\beta}$ for $\alpha,\beta<\omega_1$. Put
$$
e(\beta)=\omega\cdot(1+\beta),
$$
using ordinal addition and multiplication. This is the [increasing enumeration of the nonzero countable limit ordinals](results/enumeration.md).

A *strand* in a copy of $E_0$ is the family $(c_\beta)_{\beta<\omega_1}$ or, for a fixed $\alpha$, one of $(a_{\alpha\beta})_{\beta<\omega_1}$ and $(b_{\alpha\beta})_{\beta<\omega_1}$.

Start with $X_0=E_0$, designated as one copy. Given $X_n$ and its designated copies, take the disjoint union of $X_n$ with a fresh copy of $E_0$ for each strand $(d_\beta)$ in each designated copy and each of the ordered pairs
$$
(d_\beta,d_{\beta+1}),\qquad(d_{e(\beta)},d_\beta).
$$
Identify the first and second apices of that fresh copy with the first and second points of its pair, respectively. The quotient is $X_{n+1}$, and its designated copies are precisely those just attached.

The **sparse Misra limit** $X_\omega$ is the quotient of $\bigsqcup_{n\in\mathbb N}X_n$ identifying every point with its image under the next bonding map. It carries the quotient topology. Write $j_n:X_n\to X_\omega$ for the canonical maps.

## Description

The space is a [Hausdorff](t2.md), [totally disconnected](totally-disconnected.md) [P-space](p-space.md) of [cardinality $\aleph_1$](results/cardinality.md). It is [semiregular](semiregular.md) and [metacompact](metacompact.md), but [not Urysohn](urysohn.md), [not pseudocompact](pseudocompact.md), [not locally connected](locally-connected.md) and [not countably paracompact](countably-paracompact.md). The images of its finite stages are [closed](results/closed-stages.md) and [nowhere dense](results/nowhere-dense-stages.md).

The [all-pairs Misra limit](../misra-all-pairs-limit/index.md) instead attaches along every ordered pair of old points and is connected. The sparse construction here has [continuous Boolean maps separating each newly added non-apex point from the preceding stage](results/preconnected-stages.md).
