---
name: Continuous maps to Urysohn spaces identify the poles
status: lean
lean: TopologyByExample.NonUrysohn.eq_of_continuous
order: 2
---
## Statement

Let $Y$ be an [Urysohn](../../../properties/urysohn.md) space and
$f : X \to Y$ a continuous map. Then $f(a) = f(b)$.

## Proof

Suppose that $f(a) \ne f(b)$, and choose neighbourhoods $V$ of $f(a)$ and $W$ of
$f(b)$ with $\overline{V} \cap \overline{W} = \emptyset$. Then $f^{-1}(V)$ and
$f^{-1}(W)$ are neighbourhoods of $a$ and $b$, so their closures share a point
$z$, since [the closures of neighbourhoods of the two poles meet](pole-closures-meet.md).
By continuity $f(\overline{f^{-1}(V)}) \subseteq \overline{V}$, and likewise for
$W$, so $f(z) \in \overline{V} \cap \overline{W}$, a contradiction.
$\blacksquare$

In particular, every continuous function $X \to \mathbb{R}$ takes the same value
at $a$ and $b$: the real line is metrizable, hence
[regular](../../../theorems/metrizable-implies-regular.md) and
[Hausdorff](../../../theorems/metrizable-implies-t2.md), so T₀, and therefore
Urysohn, since [T₀ regular spaces are Urysohn](../../../theorems/t0-regular-implies-urysohn.md).
