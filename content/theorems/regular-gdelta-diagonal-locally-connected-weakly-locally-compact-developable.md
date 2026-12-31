---
name: "A regular $G_\\delta$-diagonal gives a development under local connectedness and compact neighbourhoods"
kind: implication
hypotheses: [regular-gdelta-diagonal, locally-connected, weakly-locally-compact]
conclusion: developable
status: lean
lean: TopologyByExample.ChartDiagonal.developable
references:
  - {source: zenor-1972-regular-gdelta-diagonals, locator: "Theorem 5, pp. 472–473", note: "metrizability from a regular $G_\\delta$-diagonal in locally connected, locally peripherally compact spaces; the proof first obtains a development"}
---
## Statement

A [locally connected](../properties/locally-connected.md),
[weakly locally compact](../properties/weakly-locally-compact.md)
space with a [regular $G_\delta$-diagonal](../properties/regular-gdelta-diagonal.md)
is [developable](../properties/developable.md).

## Proof

The space is [Urysohn](regular-gdelta-diagonal-implies-urysohn.md),
hence Hausdorff. In a Hausdorff space compact neighbourhoods give
a base of compact neighbourhoods. Their interiors have compact
frontiers, since each frontier is closed and contained in the
corresponding compact set.

List open neighbourhoods $G_n$ of the diagonal whose closures
intersect in the diagonal, adjoining the whole square and repeating
terms if needed. The map $y\mapsto(x,y)$ is continuous, so
$\overline{G_n[x]}\subseteq\overline{G_n}[x]$. Hence the closures
of the sections at $x$ intersect in $\{x\}$. Apply the
[compact frontier criterion](closed-sections-compact-frontier-development.md). $\blacksquare$

In particular, if the space also has
[countable extent](../properties/countable-extent.md), it is
[second countable](lindelof-developable-implies-second-countable.md).
Indeed, a development gives
[subparacompactness](developable-implies-subparacompact.md), hence
[submetacompactness](subparacompact-implies-submetacompact.md).
With countable extent and T₁ this gives
[the Lindelöf property](countable-extent-t1-submetacompact-implies-lindelof.md).
