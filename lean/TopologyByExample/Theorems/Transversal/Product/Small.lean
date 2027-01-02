/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Product.Product
public import TopologyByExample.Theorems.Transversal.Product.Joint
public import TopologyByExample.Theorems.Transversal.Grid.Large
public import TopologyByExample.Theorems.AlphaJoins.ProductBounds
import all TopologyByExample.Theorems.AlphaJoins.ProductBounds

/-!
# The unrestricted full dichotomy on small products

First take fewer than 𝔥 arbitrary factors via common refinement.
The remaining factors have α₁ and can be treated as a single factor
provided that fewer than 𝔟 of them are non-indiscrete.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha

open Cardinal hiding univ
open CardinalCharacteristics Transversal

variable {I : Type} {Y : I → Type*} [t : ∀ i, TopologicalSpace (Y i)]

/-- Each factor inherits the unrestricted full dichotomy. -/
theorem UnrestrictedFullTransversalDichotomy.of_pi [Nonempty (∀ i, Y i)]
    (h : UnrestrictedFullTransversalDichotomy (∀ i, Y i)) (i : I) :
    UnrestrictedFullTransversalDichotomy (Y i) := by
  classical
  let e := Homeomorph.piSplitAt i Y
  obtain ⟨z⟩ := ‹Nonempty (∀ i, Y i)›
  exact h.of_inducing (e.symm.isEmbedding.comp (isEmbedding_prodMkLeft (e z).2)).isInducing

/-- A product of fewer than 𝔥 spaces with the unrestricted full dichotomy
has the unrestricted full dichotomy. -/
theorem unrestrictedFull_pi_of_small (hi : #I < distributivityNumber)
    (h : ∀ i, UnrestrictedFullTransversalDichotomy (Y i)) :
    UnrestrictedFullTransversalDichotomy (∀ i, Y i) := by
  let T := fun i ↦ induced (eval i : (∀ j, Y j) → Y i) (t i)
  constructor
  intro x
  have hj : JointConvergence x T := jointConvergence_iInf x T
  refine hj.unrestrictedFullAt (hi.trans_le distributivityNumber_le_boundingNumber)
    ((mk_set_le _).trans_lt hi) fun i ↦ ?_
  have he : @IsInducing (∀ j, Y j) (Y i) (T i) (t i) (eval i) := .induced _
  let := T i
  exact ((h i).out (x i)).of_inducing he

/-- Only the factors failing α₁ count towards the bound 𝔥. -/
theorem unrestrictedFull_pi_of_bounds
    (hb : #{i : I | NontrivialTopology (Y i)} < boundingNumber)
    (hh : #{i | ¬Space .one (Y i)} < distributivityNumber)
    (h : ∀ i, UnrestrictedFullTransversalDichotomy (Y i)) :
    UnrestrictedFullTransversalDichotomy (∀ i, Y i) := by
  classical
  let e := Homeomorph.piEquivPiSubtypeProd (fun i ↦ Space .one (Y i)) Y
  have ho := one_pi_of_small (Y := fun i : {i // Space .one (Y i)} ↦ Y i)
    (card_restrict.trans_lt hb) fun i ↦ i.property
  have hu := unrestrictedFull_pi_of_small (Y := fun i : {i // ¬Space .one (Y i)} ↦ Y i)
    hh fun i ↦ h i
  exact ((space_one_iff_two_unrestrictedFull.mp ho).2.prod hu).of_inducing e.isInducing

/-- For nonempty products with fewer than 𝔥 failures of α₁ the bounds
are necessary and sufficient. -/
theorem unrestrictedFull_pi_iff [Nonempty (∀ i, Y i)]
    (hh : #{i | ¬Space .one (Y i)} < distributivityNumber) :
    UnrestrictedFullTransversalDichotomy (∀ i, Y i) ↔
      (∀ i, UnrestrictedFullTransversalDichotomy (Y i)) ∧
      #{i : I | NontrivialTopology (Y i)} < boundingNumber :=
  ⟨fun h ↦ ⟨h.of_pi, lt_of_not_ge fun hn ↦ (Grid.failure_pi hn).1 h.full⟩,
    fun h ↦ unrestrictedFull_pi_of_bounds h.2 hh h.1⟩

end TopologyByExample.Alpha
