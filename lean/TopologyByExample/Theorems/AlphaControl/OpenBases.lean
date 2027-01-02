/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaControl.OpenCodes
import all TopologyByExample.Theorems.AlphaOpenCodes
import all TopologyByExample.Theorems.CoverGames

/-!
# The T₁ criterion for spaces with countable bases

In a second countable T₁ space, the Fσ condition for open sets is
equivalent to the absence of a sequence of open sets each adding a
nondiscrete subspace. Without such a sequence every open set is a
finite union of basic opens together with a relatively discrete
remainder. Each fixed finite choice gives a closed interval of codes.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace TallIdeal

namespace TopologyByExample.Alpha

open Control Games

variable {X : Type*} [TopologicalSpace X] {f : ℕ → X}

private theorem finite_basic {B : Set (Set X)} (hb : IsTopologicalBasis B)
    (h : ¬ OpenLayers X) {U : Set X} (hu : IsOpen U) :
    ∃ F : Set (Set X), (F.Finite ∧ F ⊆ B) ∧ ⋃₀ F ⊆ U ∧ ∀ x ∈ U, IsOpen (insert x (⋃₀ F)) := by
  by_contra hn
  let R := {F : Set (Set X) // (F.Finite ∧ F ⊆ B) ∧ ⋃₀ F ⊆ U}
  have step (F : R) : ∃ W ∈ B, W ⊆ U ∧ ¬IsDiscrete (W \ ⋃₀ F.val) := by
    have he : ¬∀ x ∈ U, IsOpen (insert x (⋃₀ F.val)) :=
      fun h ↦ hn ⟨F.val, F.property.1, F.property.2, h⟩
    push Not at he
    obtain ⟨x, hx, ho⟩ := he
    have hv : IsOpen (⋃₀ F.val) := isOpen_sUnion fun _ ht ↦ hb.isOpen (F.property.1.2 ht)
    have hx' : x ∉ ⋃₀ F.val := fun hm ↦ ho ((insert_eq_of_mem hm).symm ▸ hv)
    obtain ⟨W, hw, hxw, hs⟩ := hb.isOpen_iff.mp hu x hx
    refine ⟨W, hw, hs, fun hd ↦ ho ?_⟩
    obtain ⟨V, hv', he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd x ⟨hxw, hx'⟩
    have he' : insert x (⋃₀ F.val) = (V ∩ W) ∪ ⋃₀ F.val := by
      refine Subset.antisymm (insert_subset ?_ subset_union_right)
        (union_subset (fun y hy ↦ ?_) (subset_insert _ _))
      · exact .inl ⟨(he.symm.subset rfl).1, hxw⟩
      by_cases hm : y ∈ ⋃₀ F.val
      · exact .inr hm
      exact .inl (he.subset ⟨hy.1, hy.2, hm⟩)
    rw [he']
    exact (hv'.inter (hb.isOpen hw)).union hv
  choose W hw hs hd using step
  let next (F : R) : R := ⟨insert (W F) F.val, ⟨F.property.1.1.insert _,
    insert_subset (hw F) F.property.1.2⟩, by
      rw [sUnion_insert]
      exact union_subset (hs F) F.property.2⟩
  let F : ℕ → R := Nat.rec ⟨∅, ⟨finite_empty, empty_subset _⟩, by simp⟩ fun _ ↦ next
  have he (n : ℕ) : ⋃₀ (F n).val = ⋃ i < n, W (F i) := by
    induction n with
    | zero => exact (by simp : ⋃₀ (∅ : Set (Set X)) = ⋃ i < 0, W (F i))
    | succ n ih =>
      change ⋃₀ insert (W (F n)) (F n).val = _
      rw [sUnion_insert, ih, biUnion_lt_succ, union_comm]
  exact h ⟨fun i ↦ W (F i), fun i ↦ hb.isOpen (hw (F i)), fun i ↦ he i ▸ hd (F i)⟩

private def interval (V : Set X) : Set (X → Bool) :=
  (⋂ x ∈ V, {z | z x = true}) ∩ ⋂ x, {z | z x = true → IsOpen (insert x V)}

private theorem compact_interval (V : Set X) : IsCompact (interval V) := by
  refine IsClosed.isCompact (IsClosed.inter
    (isClosed_iInter fun x ↦ isClosed_iInter fun _ ↦
      isClosed_eq (continuous_apply x) continuous_const) (isClosed_iInter fun x ↦ ?_))
  exact (isClosed_discrete {b : Bool | b = true → IsOpen (insert x V)}).preimage
    (continuous_apply x : Continuous (fun z : X → Bool ↦ z x))

/-- If no sequence of open sets adds successive nondiscrete layers,
a countable base gives an Fσ code for all open traces. -/
theorem sigmaCompact_openCodes_of_no_layers [SecondCountableTopology X]
    (h : ¬ OpenLayers X) (f : ℕ → X) : IsSigmaCompact (openCodes f) := by
  classical
  obtain ⟨B, hc, -, hb⟩ := exists_countable_basis X
  let project (z : X → Bool) := z ∘ f
  have hp : Continuous project := continuous_pi fun _ ↦ continuous_apply _
  have he : openCodes f = ⋃ F ∈ {F | F.Finite ∧ F ⊆ B}, project '' interval (⋃₀ F) := by
    ext z
    constructor
    · rintro ⟨U, hu, hz⟩
      obtain ⟨F, hf, hs, ho⟩ := finite_basic hb h hu
      let w (x : X) := decide (x ∈ U)
      have hw : w ∈ interval (⋃₀ F) :=
        ⟨mem_iInter₂.mpr fun x hx ↦ decide_eq_true (hs hx),
          mem_iInter.mpr fun x hx ↦ ho x (of_decide_eq_true hx)⟩
      refine mem_iUnion₂.mpr ⟨F, hf, w, hw, funext fun i ↦ Bool.eq_iff_iff.mpr ?_⟩
      change decide (f i ∈ U) = true ↔ i ∈ decode z
      rw [decide_eq_true_iff, hz]
      rfl
    intro hz
    obtain ⟨F, -, w, hw, rfl⟩ := mem_iUnion₂.mp hz
    refine ⟨{x | w x = true}, isOpen_iff_mem_nhds.mpr (fun x hx ↦ ?_), rfl⟩
    exact mem_of_superset ((mem_iInter.mp hw.2 x hx).mem_nhds (mem_insert _ _))
      (insert_subset hx fun y hy ↦ mem_iInter₂.mp hw.1 y hy)
  rw [he]
  exact isSigmaCompact_biUnion (countable_ofPred_finite_subset hc) fun _ _ ↦
    ((compact_interval _).image hp).isSigmaCompact

/-- The exact Fσ criterion without Hausdorffness for second countable
T₁ spaces. -/
theorem sigmaCompact_openCodes_iff_no_layers [T1Space X] [SecondCountableTopology X]
    (hf : Surjective f) : IsSigmaCompact (openCodes f) ↔ ¬OpenLayers X := by
  exact ⟨fun ha hl ↦ (hl.hard hf (fanMarkov_of_sigmaCompact_opens hf ha)).not_fSigma
    (fSigma_iff_sigmaCompact.mpr ha), fun h ↦ sigmaCompact_openCodes_of_no_layers h f⟩

/-- In all other second countable T₁ spaces, the open codes are
Fσδ-complete. -/
theorem openCodes_complete_iff_layers [T1Space X] [SecondCountableTopology X]
    (hf : Surjective f) : FSigmaDeltaComplete (openCodes f) ↔ OpenLayers X := by
  refine ⟨fun hc ↦ by_contra fun h ↦ hc.2.not_fSigma
    (fSigma_iff_sigmaCompact.mpr (sigmaCompact_openCodes_of_no_layers h f)), fun hl ↦ ?_⟩
  have h (x : X) : FanMarkov .fin x := by
    obtain ⟨σ, hs, hw⟩ := fanMarkov_iff.mp
      (fanMarkov_one_iff.mpr (show (𝓝 x).IsCountablyGenerated by infer_instance))
    exact fanMarkov_iff.mpr ⟨σ, fun n A ↦ ⟨(hs n A).1, (σ n A).finite_toSet⟩, hw⟩
  exact ⟨openCodes_fSigmaDelta hf h, hl.hard hf h⟩

end TopologyByExample.Alpha
