---
name: Continuous retracts of fully T₄ spaces are fully T₄
kind: general
status: lean
lean: TopologyByExample.fullyT4Space_of_retract
concerns:
  properties: [fully-t4]
---
## Statement

Let $e:X\to Y$ and $r:Y\to X$ be continuous maps with $r\circ e=\mathrm{id}_X$.
If $Y$ is [fully T₄](../properties/fully-t4.md), then so is $X$.

## Proof

Pull an open cover of $X$ back along $r$, take a point-star refinement in $Y$,
and pull that refinement back along $e$. The point-star at $x$ maps into the
point-star at $e(x)$, which lies in $r^{-1}(U)$ for some original cover member
$U$. The identity $r(e(x))=x$ then places the pulled-back point-star inside $U$.
$\blacksquare$
