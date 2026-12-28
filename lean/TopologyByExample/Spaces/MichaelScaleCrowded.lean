/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MichaelScaleRetraction
public import TopologyByExample.Spaces.CantorSetPerfect
public import TopologyByExample.Theorems.LayerBases

/-!
# An obstruction to the strong Choquet property in every nonempty power

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Cardinal

namespace TopologyByExample.MichaelScale

open CardinalCharacteristics ScaleSets MichaelModification

/-- The ordinary finite subsets are dense in Cantor space. -/
theorem core_dense : Dense finiteSupport := by
  refine dense_iff_inter_open.mpr fun U ho hu ↦ ?_
  obtain ⟨x, hx⟩ := hu
  obtain ⟨m, hm⟩ := exists_uniform_cylinder (isCompact_singleton (x := x)) ho
    (singleton_subset_iff.mpr hx)
  exact ⟨truncate x m, hm x rfl (fun i hi ↦ truncate_apply_of_lt x hi),
    truncate_mem_finiteSupport x m⟩

/-- The unmodified countable core has no isolated point and is not Baire. -/
theorem core_not_baire : ¬BaireSpace finiteSupport := by
  intro h
  have := countable_finiteSupport.to_subtype
  have : Nonempty finiteSupport := ⟨⟨_, truncate_mem_finiteSupport (fun _ ↦ false) 0⟩⟩
  have := LayerBases.perfectSpace_of_dense core_dense
  have hd : Dense (⋂ x : finiteSupport, ({x}ᶜ : Set finiteSupport)) :=
    dense_iInter_of_isOpen (fun _ ↦ isClosed_singleton.isOpen_compl)
      (fun x ↦ dense_compl_singleton x)
  obtain ⟨x, hx⟩ := hd.nonempty
  exact mem_iInter.mp hx x rfl

/-- A code with one of the prescribed patterns always has an odd entry. -/
theorem change_odd (s : Scale) (P : BoundingIndex → Pattern) :
    ∀ x ∈ (s.change P).family.codes, ∃ i, x (2 * i + 1) = true := by
  rintro _ ⟨_, ⟨a, rfl⟩, rfl⟩
  let n := (P a).1.card
  refine ⟨(n + 1) * (s.seq a n + 1) + (P a).height, ?_⟩
  simp only [rangeCode, decide_eq_true_eq]
  exact ⟨n, dite_eq_right (lt_irrefl _)⟩

/-- When every code hits an odd position the core is a retract, so no
nonempty power is strongly Choquet. -/
theorem Scale.not_strong_choquet (s : Scale) (I : Type*) [Nonempty I]
    (ho : ∀ x ∈ s.family.codes, ∃ i, x (2 * i + 1) = true) :
    ¬StronglyChoquetSpace (I → s.Space) := by
  intro h
  let i : I := Classical.arbitrary I
  have : StronglyChoquetSpace s.Space := .of_retract (i := fun x _ ↦ x)
    (p := fun y ↦ y i) (continuous_pi fun _ ↦ continuous_id) (continuous_apply i) fun _ ↦ rfl
  let f (x : finiteSupport) : s.Space := keep _ ⟨spread x, mem_spread x.property⟩
  let g (p : s.Space) : finiteSupport := ⟨read (out p), mem_read ho p⟩
  have hf : Continuous f := closedEmbedding_keep.continuous.comp
    ((continuous_spread.comp continuous_subtypeVal).subtype_mk _)
  have hg : Continuous g := (continuous_read.comp continuous_out).subtype_mk _
  have : StronglyChoquetSpace finiteSupport :=
    .of_retract hf hg fun x ↦ Subtype.ext (read_spread x)
  exact core_not_baire StronglyChoquetSpace.baire

end TopologyByExample.MichaelScale
