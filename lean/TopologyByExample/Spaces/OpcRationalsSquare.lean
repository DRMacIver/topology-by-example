/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OpcRationals

/-!
# The square of the one-point compactification of the rationals

The square `OnePoint ℚ × OnePoint ℚ` of the one-point compactification of `ℚ` is not semiregular:
every neighbourhood of `(∞, ∞)` contains a product of two neighbourhoods of `∞`, each of them
dense, so it is dense; and the complement of the closed point `(0, 0)` is a neighbourhood of
`(∞, ∞)` other than the whole space.

## Main statements

* `TopologyByExample.OpcRationalsSquare.dense_of_mem_nhds_infty`: every neighbourhood of
  `(∞, ∞)` is dense.
* `TopologyByExample.OpcRationalsSquare.not_semiregularSpace`.

## Tags

one-point compactification, rationals, product, semiregular

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

namespace OpcRationalsSquare

open _root_.OnePoint

/-- Every neighbourhood of `(∞, ∞)` in the square of `OnePoint ℚ` is dense: it contains a product
of two neighbourhoods of `∞`, each of them dense. -/
theorem dense_of_mem_nhds_infty {s : Set (OnePoint ℚ × OnePoint ℚ)} (hs : s ∈ 𝓝 (∞, ∞)) :
    Dense s := by
  obtain ⟨u, hu, v, hv, huv⟩ := mem_nhds_prod_iff.1 hs
  exact ((OpcRationals.dense_of_mem_nhds_infty hu).prod
    (OpcRationals.dense_of_mem_nhds_infty hv)).mono huv

/-- The square of `OnePoint ℚ` is not semiregular: every neighbourhood of `(∞, ∞)` is dense, and
the complement of the closed point `(0, 0)` is a neighbourhood of `(∞, ∞)` other than the whole
space. -/
theorem not_semiregularSpace : ¬SemiregularSpace (OnePoint ℚ × OnePoint ℚ) :=
  not_semiregularSpace_of_forall_mem_nhds_dense (x := (∞, ∞)) (fun _ ↦ dense_of_mem_nhds_infty)
    (isOpen_compl_singleton.mem_nhds (show ((∞ : OnePoint ℚ), (∞ : OnePoint ℚ)) ≠
      (((0 : ℚ) : OnePoint ℚ), ((0 : ℚ) : OnePoint ℚ)) by simp [Prod.ext_iff]))
    (compl_ne_univ.2 (singleton_nonempty _))

end OpcRationalsSquare

end TopologyByExample
