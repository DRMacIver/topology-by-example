---
value: false
status: lean
lean: TopologyByExample.BoxRealPower.not_completelyNormal
references:
  - {source: van-douwen-1975-box-products, locator: "Section 2, p. 128", note: "Finite-prefix diagonal method and Katětov corollary, adapted to real coordinates."}
---
## Proof

The set $P = \{x \in X : \forall n \in \mathbb{N},\ x(n) > 0\} = \prod_{n \in \mathbb{N}} (0, \infty)$
is open in $X$, but it is
[not a countable union of closed sets](results/positive-sequences.md). Thus its complement is a
closed set that is not a $G_\delta$ set, so $X$ is not perfectly normal.

[Splitting off the first coordinate](results/first-coordinate-split.md) gives a homeomorphism
$X \cong \mathbb{R} \times X \cong X \times \mathbb{R}$. If $X$ were completely normal, then
$X \times \mathbb{R}$ would be completely normal. Since $\mathbb{R}$ is T₁ and the sequence
$(1/(n + 1))_{n \in \mathbb{N}}$ of nonzero reals converges to $0$,
[Katětov's theorem](../../theorems/katetov-product-not-completely-normal.md) would force $X$ to be
perfectly normal, a contradiction. $\blacksquare$
