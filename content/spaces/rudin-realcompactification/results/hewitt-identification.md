---
name: Identification with the Hewitt realcompactification
status: lean
lean: TopologyByExample.RudinRealcompactification.hewitt_identification
references:
- source: rudin-1971-dowker
  locator: §IV.4, pp. 184–186
- source: simon-1971-rudin
  locator: Theorems 2–3, pp. 829–833
  note: Coordinate-cut argument; the starting ordinal bounds in this paper are larger.
---
## Statement

Let $e_X : X \to \mathbb{R}^{C(X, \mathbb{R})}$ be the evaluation map, defined by $e_X(x)(f) = f(x)$. There is a homeomorphism
$$
Y \longrightarrow \overline{e_X(X)}
$$
sending every point $x \in X$ to $e_X(x)$. Thus $Y$ is the Hewitt realcompactification of $X$.

## Proof

The inclusion $X \hookrightarrow Y$ is a [dense embedding](dense-inclusion.md), $Y$ is [realcompact](../realcompact.md), and every continuous real-valued function on $X$ [extends continuously](real-functions-extend.md) to $Y$. Applying the [evaluation criterion for realcompactification](../../../theorems/realcompactification-evaluation-criterion.md) gives the required homeomorphism. $\blacksquare$
