/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ClopenRefinementSeparation
public import TopologyByExample.Spaces.ClopenRefinementSupports
public import TopologyByExample.Spaces.ClopenRefinementCellularity
public import TopologyByExample.Spaces.OmegaOne
import TopologyByExample.Theorems.Consolidated.GeneralLayer033
import TopologyByExample.Theorems.CpExtraDensity

/-!
# The clopen refinement of nonempty finite supports

Over any infinite set there is a Hausdorff, completely normal, extremally disconnected
topology on the nonempty finite supports of the same cardinality. It satisfies the countable
chain condition and has a closed discrete subspace of full cardinality. We use the first
uncountable cardinal for the example.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Cardinal Topology

namespace TopologyByExample.ClopenRefinement

variable (A : Type) [Infinite A]

open OpenProblems.Solutions.TbeOp0375 in
/-- Independent bits on the colors can be indexed by all stages. -/
theorem independent_bits :
    ∃ h : Index (Point A) → A → Bool,
      ∀ (G : Finset (Index (Point A))) (q : Index (Point A) → Bool),
        ∃ v, ∀ j ∈ G, h j v = q j := by
  classical
  obtain ⟨e⟩ : Nonempty (Index (Point A) ≃ Set A) := by
    rw [← Cardinal.eq, mk_index, mk_point, mk_set]
  obtain ⟨h, hh⟩ := exists_funIndependent (M := A) (V := Bool)
    (mk_le_aleph0.trans (aleph0_le_mk A))
  refine ⟨fun j ↦ h (e j), fun G q ↦ ?_⟩
  obtain ⟨v, hv⟩ := hh (G.image e) (q ∘ e.symm)
  refine ⟨v, fun j hj ↦ ?_⟩
  simpa only [Function.comp_apply, Equiv.symm_apply_apply] using
    hv (e j) (Finset.mem_image_of_mem _ hj)

/-- An independent binary family on the colors, indexed by the stages. -/
noncomputable def reserve : Index (Point A) → A → Bool := (independent_bits A).choose

/-- The activated bits throughout the construction. -/
noncomputable def bits : Index (Point A) → Point A → Bool :=
  activate initial (auxiliary (reserve A)) (schedule (Point A))

noncomputable instance : TopologicalSpace (Point A) := stage initial (bits A) univ

/-- The membership test for any mark remains open. -/
theorem test_open (m : Mark A) (b : Bool) : IsOpen {x | initial m x = b} :=
  initial_open initial (bits A) univ m b

/-- Membership tests preserve Hausdorff separation. -/
theorem hausdorff : T2Space (Point A) := hausdorff_of_initial (test_open A)

/-- Every eligible pair has a clopen separator in the final topology. -/
theorem separators : HasSeparators (Point A) := by
  have := infinite_index (Point A)
  exact hasSeparators_activate initial (auxiliary (reserve A))
    (bounded_index (Point A)) (repeats_schedule (Point A))

/-- The refined topology is completely normal. -/
theorem completelyNormal : CompletelyNormalSpace (Point A) :=
  (separators A).completelyNormal

/-- The refined topology is extremally disconnected. -/
theorem extremallyDisconnected : ExtremallyDisconnected (Point A) :=
  (separators A).extremallyDisconnected

/-- The original finite prescriptions realise all labels and refine all nonempty opens. -/
theorem prescriptions :
    (∀ F G p q u, ∃ x ∈ cylinder initial (auxiliary (reserve A)) F G p q, label x = u) ∧
    (∀ U : Set (Point A), IsOpen U → U.Nonempty →
      ∃ F G p q, cylinder initial (auxiliary (reserve A)) F G p q ⊆ U) := by
  refine ⟨cylinder_label (independent_bits A).choose_spec, fun U ho hn ↦ ?_⟩
  obtain ⟨F, G, p, q, _, hs⟩ :=
    refines_activate initial (auxiliary (reserve A)) (schedule (Point A)) U ho hn
  exact ⟨F, G, p, q, hs⟩

/-- Every open set admits arbitrary extensions outside finitely many marks. -/
theorem extensions : Extensions A :=
  (refines_activate initial (auxiliary (reserve A)) (schedule (Point A))).extensions
    (independent_bits A).choose_spec

/-- Every family of disjoint nonempty open sets is countable. -/
theorem ccc : ∀ S : Set (Set (Point A)), (∀ U ∈ S, IsOpen U ∧ U.Nonempty) →
    S.PairwiseDisjoint id → S.Countable := by
  apply (refines_activate initial (auxiliary (reserve A)) (schedule (Point A))).ccc
  · intro F G p q
    obtain ⟨x, hx, _⟩ := (prescriptions A).1 F G p q (Classical.arbitrary A)
    exact ⟨x, hx⟩
  · exact ccc_pi_of_separable (Y := fun _ ↦ Bool)

/-- The example on nonempty finite supports over an index set of size aleph one. -/
abbrev Space := Point OmegaOne

/-- The example has cardinality aleph one. -/
theorem cardinality : #Space = ℵ₁ := by
  rw [Space, mk_point, OmegaOne, mk_toType, Ordinal.card_omega]

end TopologyByExample.ClopenRefinement
