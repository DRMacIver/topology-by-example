/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch04

/-!
# Halbeisen, Related Result 2: Monochromatic triangles in K_6-free graphs

The related result records a graph without a six-vertex complete subgraph that forces a monochromatic
triangle in every 2-colouring of its edges, and shows that on seven vertices no such graph exists. The
graphs are Mathlib `SimpleGraph`s on `Fin 7` and `Fin 8`; a colouring of the edges is a total function
`Finset _ → Fin 2` as in the chapter conventions, and only its values on pairs that are edges matter.
A triangle is a three-element clique (`SimpleGraph.IsNClique 3`), and "monochromatic" is the glossary
notion `IsMonochromatic` with `n = 2`. The graph of the first claim is the complete graph on eight
vertices with the five edges of a 5-cycle deleted; the cycle is given by an injective map from `Fin 5`,
which is the book's notion of a 5-cycle on the eight vertices. Reading "deleted" as removing the edges
of the cycle is forced: removing its vertices would leave only three vertices.

The claims are Related Results, so they are stated as propositions and not proved here. The book's
history (Erdős and Hajnal's question, and the attribution to Graham) is not formalised.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

-- LOCAL DEF
/-- Halbeisen, Related Result 2 (construction). The complete graph on eight vertices with the five
edges of the 5-cycle `f 0, f 1, f 2, f 3, f 4` deleted. new. -/
def cycleDeletedFromK8 (f : Fin 5 → Fin 8) : SimpleGraph (Fin 8) :=
  ⊤ \ SimpleGraph.fromEdgeSet
    ({s(f 0, f 1), s(f 1, f 2), s(f 2, f 3), s(f 3, f 4), s(f 4, f 0)} : Set (Sym2 (Fin 8)))

/-- Halbeisen, Related Result 2 (first claim, no `K_6`). For every 5-cycle, given by an injective map
`f : Fin 5 → Fin 8`, deleting its edges from the complete graph on eight vertices leaves a graph with no
complete subgraph on six vertices. new. -/
def RelatedResult.cycleDeletedFromK8_cliqueFree_six : Prop :=
  ∀ f : Fin 5 → Fin 8, Function.Injective f → (cycleDeletedFromK8 f).CliqueFree 6

/-- Halbeisen, Related Result 2 (first claim, monochromatic triangle). For every 5-cycle, given by an
injective map `f : Fin 5 → Fin 8`, deleting its edges from the complete graph on eight vertices leaves a
graph such that every 2-colouring of its edges has a triangle whose three edges all receive the same
colour. new. -/
def RelatedResult.cycleDeletedFromK8_monochromatic_triangle : Prop :=
  ∀ f : Fin 5 → Fin 8, Function.Injective f → ∀ π : Finset (Fin 8) → Fin 2,
    ∃ T : Finset (Fin 8), (cycleDeletedFromK8 f).IsNClique 3 T ∧ IsMonochromatic π 2 (T : Set (Fin 8))

/-- Halbeisen, Related Result 2 (second claim, minimality). Every graph on seven vertices with no
complete subgraph on six vertices admits a 2-colouring of its edges with no monochromatic triangle. new. -/
def RelatedResult.sevenVertex_cliqueFree_six_colouring : Prop :=
  ∀ G : SimpleGraph (Fin 7), G.CliqueFree 6 → ∃ π : Finset (Fin 7) → Fin 2,
    ∀ T : Finset (Fin 7), G.IsNClique 3 T → ¬ IsMonochromatic π 2 (T : Set (Fin 7))

end Halbeisen
