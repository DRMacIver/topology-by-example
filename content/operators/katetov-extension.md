---
name: Katětov extension
arity: 1
lean: TopologyByExample.KatetovExtension {arg1}
notation: '\kappa({arg1})'
phrase: the Katětov extension of {arg1}
---
## Definition

Let $X$ be a space. For an ultrafilter $\mathcal F$ on $X$
containing every dense open set, let its *open trace* be
$$
p=\{U\in\mathcal F:U\text{ is open in }X\}.
$$
Call $p$ *free* if for every $x\in X$ some open neighbourhood of
$x$ is missing from $p$. The **Katětov extension** $\kappa(X)$
adjoins one point for each distinct free open trace $p$.

A set $W\subseteq\kappa(X)$ is open if $W\cap X$ is open in $X$
and belongs to every added point $p\in W$. These conditions are
preserved by finite intersections since each trace is closed under
finite intersections. They are preserved by arbitrary unions since
each trace contains every open superset of any of its members.

## Notes

If $U$ is open in $X$ and $U\notin p$, then
$X\setminus\overline U\in p$. Indeed, $U\cup(X\setminus\overline U)$
is dense open. An ultrafilter representing $p$ contains this union
and omits $U$, so contains the exterior of $U$.

The [original copy](../theorems/katetov-extension-embedding.md) is
open and [dense](../theorems/katetov-extension-dense.md), and the
[remainder is closed and discrete](../theorems/katetov-extension-remainder.md).
The extension of a Hausdorff space is
[H-closed](../theorems/katetov-extension-h-closed.md).
