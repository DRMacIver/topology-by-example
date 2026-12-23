---
name: Functionally Hausdorff
aliases: []
cross_ids:
  steen-seebach: urysohn
  pi-base: P000009
lean: TopologyByExample.FunctionallyHausdorffSpace X
lean_invariant: TopologyByExample.Homeomorph.functionallyHausdorffSpace_iff
definition_note:
  note: >-
    The prose definition is the single field of the class, so the two agree by unfolding (TopologyByExample.functionallyHausdorffSpace_iff); the equivalent form with real-valued functions is TopologyByExample.functionallyHausdorffSpace_iff_real.
  lean: [TopologyByExample.functionallyHausdorffSpace_iff, TopologyByExample.functionallyHausdorffSpace_iff_real]
references:
  - {source: steen-seebach-2e, locator: "p. 16", note: "calls these spaces \"Urysohn spaces\""}
  - {source: willard, locator: "14G", note: "calls these spaces completely Hausdorff or functionally Hausdorff"}
  - {source: willard, locator: "14F", note: "uses \"Urysohn space\" for distinct points with disjoint closed neighbourhoods"}
  - {source: engelking, locator: "1.7.7, p. 58", note: "uses \"Urysohn space\" for distinct points with disjoint closed neighbourhoods"}
forms:
  adjective: functionally Hausdorff
  predicate: is functionally Hausdorff
  negation: is not functionally Hausdorff
  plural: are functionally Hausdorff
  plural_negation: are not functionally Hausdorff
---
## Definition

A space $X$ is **functionally Hausdorff** if for any two distinct points
$x \ne y$ of $X$ there is a continuous map $f : X \to [0, 1]$ with $f(x) = 0$
and $f(y) = 1$.

Equivalently, any two distinct points $x \ne y$ are separated by a continuous
function $g : X \to \mathbb{R}$, in the sense that $g(x) \ne g(y)$. Given such
a $g$, let $r : \mathbb{R} \to [0, 1]$ send $t$ to $\min(\max(t, 0), 1)$; then
$f(z) = r\bigl((g(z) - g(x)) / (g(y) - g(x))\bigr)$ is continuous, with
$f(x) = 0$ and $f(y) = 1$. Conversely a map $f$ as in the definition is such a
$g$.

## Motivation

In a functionally Hausdorff space continuous real-valued functions separate points. This lies between the [Urysohn](../theorems/functionally-hausdorff-implies-urysohn.md) axiom and the [Tychonoff](tychonoff-space.md) property, where functions also separate points from closed sets. Every [submetrizable](../theorems/submetrizable-implies-functionally-hausdorff.md) space is functionally Hausdorff. The [half-disc topology](../spaces/half-disc/index.md) is functionally Hausdorff but not [regular](regular.md), so the topology need not be determined by the continuous functions.

## Conventions

- Some authors call this property *completely Hausdorff*.
- Some authors call this property *Urysohn*; others use "Urysohn" for the
  property that distinct points have open neighbourhoods with disjoint closures,
  which is [Urysohn](urysohn.md) here (every
  [functionally Hausdorff space is Urysohn](../theorems/functionally-hausdorff-implies-urysohn.md)).
