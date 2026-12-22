---
value: false
status: lean
lean: TopologyByExample.BoxRealPower.not_cozero
references:
  - {source: mathoverflow-510750, locator: "Answer to question 510295", note: "The closed box obstruction is adapted to a one-sided box and proved via the quotient by eventual equality."}
---
Let $U$ consist of the sequences with at least one negative coordinate.
This is a cozero set. It is open in the ordinary metrizable product,
and the identity from the box product to the ordinary product is
continuous.

Let $q$ identify sequences that agree from some index onwards.
As shown in the [analysis of this quotient](results/paracompact-under-ch.md),
$q$ is a continuous closed map to a [P-space](../../properties/p-space.md).
These facts hold without the continuum hypothesis. Thus cozero
complementation would imply that
[$q(X\setminus\overline U)$ is closed](../../theorems/cozero-exterior-closed-image.md).

The open box of strictly positive sequences is disjoint from $U$,
so lies in $X\setminus\overline U$. Its closure contains the zero
sequence, since each coordinate in a basic neighbourhood of zero
can be chosen positive. Hence $q(0)$ would belong to
$q(X\setminus\overline U)$. But every eventually zero sequence
lies in $\overline U$, since in any basic neighbourhood one can
make a zero coordinate negative. $\blacksquare$
