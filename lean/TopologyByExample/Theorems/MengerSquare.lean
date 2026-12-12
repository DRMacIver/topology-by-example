/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.FinitePowerSelection
public import TopologyByExample.Spaces.SorgenfreyPlane
public import TopologyByExample.Spaces.DeletedRadius

/-!
# Lindelöf squares and the deleted radius plane

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.MengerMore

open CoverGames TopologicalSpace

variable {X : Type} [TopologicalSpace X]

/-- Apply the countable subcover condition to finite unions covering small squares. -/
theorem lindelof_square (h : CountableSubcover .omega X) : LindelofSpace (X × X) := by
  classical
  refine ⟨isLindelof_of_countable_subcover fun {ι} U ho hc ↦ ?_⟩
  let V (F : Finset ι) := ⋃ i ∈ F, U i
  let A := {s : Set X | IsOpen s ∧ ∃ F : Finset ι, s ×ˢ s ⊆ V F}
  have ha (s : Set X) (hs : s.Finite) : ∃ t ∈ A, s ⊆ t := by
    obtain ⟨F, hf⟩ := (hs.prod hs).isCompact.elim_finite_subcover U ho
      (fun _ _ ↦ hc (mem_univ _))
    let p (f : Bool → X) := (f false, f true)
    have hp : Continuous p := (continuous_apply _).prodMk (continuous_apply _)
    have hw : IsOpen (V F) := isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦ ho i
    obtain ⟨t, ht, hst, ht'⟩ := SelectionPrinciples.exists_open_uniform_power hs.toFinset
      (hw.preimage hp) (fun f h ↦ hf ⟨hs.mem_toFinset.mp (h false trivial),
        hs.mem_toFinset.mp (h true trivial)⟩)
    refine ⟨t, ⟨ht, F, ?_⟩, by simpa using hst⟩
    rintro ⟨x, y⟩ ⟨hx, hy⟩
    exact ht' (a := fun b ↦ if b then y else x) (fun b _ ↦ by cases b <;> assumption)
  by_cases hu : univ ∈ A
  · obtain ⟨-, F, hF⟩ := hu
    exact ⟨F, F.countable_toSet, fun _ _ ↦ hF ⟨trivial, trivial⟩⟩
  obtain ⟨t, ht, -⟩ := ha ∅ finite_empty
  obtain ⟨B, hb, hct, hcov⟩ := h.out A
    ⟨⟨t, ht⟩, fun _ h ↦ h.1, fun _ ↦ hu, ha⟩
  choose! F hF using fun s (hs : s ∈ B) ↦ (hb hs).2
  refine ⟨⋃ s ∈ B, (F s : Set ι), hct.biUnion fun s _ ↦ (F s).countable_toSet, ?_⟩
  rintro ⟨x, y⟩ _
  obtain ⟨s, hs, hxy⟩ := hcov {x, y} (finite_singleton y |>.insert x)
  obtain ⟨i, hi, hm⟩ := mem_iUnion₂.mp
    (hF s hs (show (x, y) ∈ s ×ˢ s from ⟨hxy (by simp), hxy (by simp)⟩))
  exact mem_iUnion₂.mpr ⟨i, mem_iUnion₂.mpr ⟨s, hs, hi⟩, hm⟩

theorem sorgenfrey_omega : ¬CountableSubcover .omega SorgenfreyLine :=
  fun h ↦ SorgenfreyLine.not_lindelofSpace_prod (lindelof_square h)



open DeletedRadius DeletedDiscPlane in
theorem deleted_omega : ¬CountableSubcover .omega DeletedRadius := by
  intro h
  have := lindelof_square h
  let D := {x : DeletedRadius | (DeletedRadius.toPlane x).2 = 0}
  have hd : IsClosed D := isClosed_eq (continuous_snd.comp DeletedRadius.continuous_toPlane)
    continuous_const
  let g (x : D) : SorgenfreyLine := SorgenfreyLine.toReal.symm (-(DeletedRadius.toPlane x).1)
  have hg : Continuous g := by
    apply continuous_iff_continuousAt.mpr
    intro x
    apply (SorgenfreyLine.nhds_basis_Ico (g x)).tendsto_right_iff.mpr
    intro y hy
    have hc : Continuous (fun z : D ↦ SorgenfreyLine.toReal (g z)) :=
      (continuous_fst.comp (DeletedRadius.continuous_toPlane.comp continuous_subtypeVal)).neg
    have hlt : ∀ᶠ z : D in 𝓝 x, g z < y :=
      hc.continuousAt.eventually (gt_mem_nhds
        (show SorgenfreyLine.toReal (g x) < SorgenfreyLine.toReal y from hy))
    let p := DeletedRadius.toPlane x
    have ho : IsOpen (DeletedDiscPlane.ofPlane '' nbhd (Ioi (0 : ℝ)) p 1 : Set DeletedRadius) :=
      isOpen_nbhd add_notMem p 1
    filter_upwards [hlt, (ho.preimage continuous_subtypeVal).mem_nhds
      (show x ∈ _ from ⟨p, mem_nbhd_self zero_notMem _ one_pos, rfl⟩)] with z hz hm
    obtain ⟨w, hw, he⟩ := hm
    have he' : w = DeletedRadius.toPlane z := he
    subst w
    have hl : (DeletedRadius.toPlane z).1 ≤ p.1 := le_of_not_gt fun hh ↦
      hw.2 ⟨(show (DeletedRadius.toPlane z).2 = 0 from z.property).trans
        (show p.2 = 0 from x.property).symm, sub_pos.mpr hh⟩
    exact ⟨neg_le_neg hl, hz⟩
  have hs : Function.Surjective g := fun r ↦
    ⟨⟨DeletedRadius.ofPlane (-SorgenfreyLine.toReal r, 0), rfl⟩,
      SorgenfreyLine.toReal.injective (neg_neg _)⟩
  have hl : LindelofSpace (D × D) := isLindelof_univ_iff.mp (IsClosedEmbedding.isLindelof_preimage
    (hd.isClosedEmbedding_subtypeVal.prodMap hd.isClosedEmbedding_subtypeVal)
    isLindelof_univ)
  apply SorgenfreyLine.not_lindelofSpace_prod
  apply isLindelof_univ_iff.mp
  rw [← (hs.prodMap hs).range_eq]
  exact isLindelof_range (hg.prodMap hg)

end TopologyByExample.MengerMore
