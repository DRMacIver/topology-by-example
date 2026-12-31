/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SeparableCorkscrewSequences
public import TopologyByExample.Theorems.CozeroComplements
import TopologyByExample.Theorems.CountableChainCondition

/-!
# A line attached to the space of separable corkscrew sequences

For a strongly connected space, attaching a line at a point gives a space on which a
continuous real function is determined by its restriction to the line. If the point was
not dense, the punctured line is a cozero set with no cozero complement.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set TopologicalSpace

namespace TopologyByExample.CorkscrewWithLine

section Attachment

variable {X : Type*} (p : X)

/-- The union of the horizontal base and a vertical copy of the real line over a point. -/
abbrev Attached := {z : X × ℝ // z.2 = 0 ∨ z.1 = p}

private def base (x : X) : Attached p := ⟨(x, 0), Or.inl rfl⟩

/-- The inclusion of the attached line. -/
def line (t : ℝ) : Attached p := ⟨(p, t), Or.inr rfl⟩

instance : Nontrivial (Attached p) :=
  ⟨line p 0, line p 1, fun h ↦ zero_ne_one (congrArg (fun z : Attached p ↦ z.val.2) h)⟩

variable [TopologicalSpace X]

private theorem continuous_base : Continuous (base p) :=
  (continuous_id.prodMk continuous_const).subtype_mk _

private theorem continuous_line : Continuous (line p) :=
  (continuous_const.prodMk continuous_id).subtype_mk _

/-- The two embeddings exhibit the attachment as a continuous image of a sum. -/
theorem separable_attached [SeparableSpace X] : SeparableSpace (Attached p) := by
  have hs : Function.Surjective (Sum.elim (base p) (line p)) := by
    rintro ⟨⟨x, t⟩, h⟩
    change t = 0 ∨ x = p at h
    rcases h with rfl | rfl
    · exact ⟨Sum.inl x, rfl⟩
    · exact ⟨Sum.inr t, rfl⟩
  exact hs.denseRange.separableSpace
    (continuous_sumElim.mpr ⟨continuous_base p, continuous_line p⟩)

/-- For a strongly connected base a function vanishing on the punctured line vanishes
everywhere. -/
theorem vanishes [StronglyConnectedSpace X] {f : Attached p → ℝ} (hf : Continuous f)
    (h : ∀ t : ℝ, t ≠ 0 → f (line p t) = 0) (z : Attached p) : f z = 0 := by
  have hl (t : ℝ) : f (line p t) = 0 :=
    closure_minimal (s := ({0}ᶜ : Set ℝ)) (fun r hr ↦ h r hr)
      (isClosed_singleton.preimage (hf.comp (continuous_line p))) (dense_compl_singleton 0 t)
  obtain ⟨⟨x, t⟩, hz⟩ := z
  change t = 0 ∨ x = p at hz
  rcases hz with rfl | rfl
  · exact (StronglyConnectedSpace.apply_eq_apply ⟨f ∘ base p, hf.comp (continuous_base p)⟩
      x p).trans (hl 0)
  · exact hl t

/-- If the attachment point is not dense, the punctured line has no cozero complement. -/
theorem not_cozeroComplemented_attached [StronglyConnectedSpace X] (hp : ¬Dense ({p} : Set X)) :
    ¬CozeroComplementedSpace (Attached p) := by
  intro h
  let U : Set (Attached p) := {z | z.val.2 = 0}ᶜ
  have hu : IsCozero U := ⟨fun z ↦ z.val.2, continuous_snd.comp continuous_subtypeVal,
    (compl_compl _).symm⟩
  obtain ⟨V, ⟨f, hf, hv⟩, hd, hden⟩ := h.out U hu
  have hz : ∀ z, f z = 0 := vanishes p hf fun t ht ↦ by
    change line p t ∈ f ⁻¹' {0}
    rw [hv]
    exact disjoint_left.mp hd (show line p t ∈ U from ht)
  have hs : U ∪ V ⊆ (fun z : Attached p ↦ z.val.1) ⁻¹' closure ({p} : Set X) := by
    rintro z (hu' | hv')
    · exact subset_closure (z.property.resolve_left hu')
    · have hn : z ∈ f ⁻¹' {0} := hz z
      rw [hv] at hn
      exact (hn hv').elim
  apply hp
  exact fun x ↦ closure_minimal hs
    (isClosed_closure.preimage (continuous_fst.comp continuous_subtypeVal)) (hden (base p x))

end Attachment

open CorkscrewSequences SeparableCorkscrewSequences

/-- The sequence constantly equal to the upper end of the Jones chain. -/
def upper : Example := cut 0 fun _ ↦ .pos

private theorem not_dense_upper : ¬Dense ({upper} : Set Example) := by
  intro h
  let q : Example := cut 1 fun _ ↦ .neg
  have hu : ({upper} : Set Example) ⊆ stage 0 :=
    singleton_subset_iff.mpr fun i hi ↦ cut_of_ge hi _
  have hq : q ∈ stage 0 := closure_minimal hu (isClosed_stage pos_ne_neg 0) (h q)
  exact pos_ne_neg (hq 0 le_rfl).symm

/-- The space of separable corkscrew sequences with a line attached at the constant sequence. -/
abbrev Space := Attached upper

/-- Both factors are regular, as is every subspace of their product. -/
theorem regular : RegularSpace Space := inferInstance

/-- The product and its subspaces inherit first countability. -/
theorem firstCountable : FirstCountableTopology Space :=
  TopologicalSpace.Subtype.firstCountableTopology {z : Example × ℝ | z.2 = 0 ∨ z.1 = upper}

/-- The two parts are separable. -/
theorem separable : SeparableSpace Space := separable_attached upper

/-- Separability implies the countable chain condition. -/
theorem countableChainCondition :
    ∀ S : Set (Set Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  have := separable
  exact countableChainCondition_of_separableSpace

/-- The punctured line has no cozero complement. -/
theorem not_cozeroComplemented : ¬CozeroComplementedSpace Space :=
  not_cozeroComplemented_attached upper not_dense_upper

end TopologyByExample.CorkscrewWithLine
