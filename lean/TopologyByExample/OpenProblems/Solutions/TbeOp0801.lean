/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
public import TopologyByExample.OpenProblems.RecentProgress3Part2
public import TopologyByExample.OpenProblems.Solutions.TbeOp0801.Obstruction
public import TopologyByExample.OpenProblems.Solutions.TbeOp0801.Half

/-!
# Failure of Michael's selection principle in complete metrizable vector spaces

TBE-OP-0801 and TBE-OP-1379 fail for the whole space of half-summable real sequences,
which also answers TBE-OP-0770 and TBE-OP-1001. The same compact test applied in an
arbitrary non-locally-convex metrizable vector space refutes TBE-OP-0771.

The construction uses the finite simplex obstruction suggested by Filippov's example
for Michael's question on convex Gδ sets. Here every face is compact in the ambient
space. The vertices become small while their convex hulls escape a fixed neighborhood.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.SelectionObstruction

open Half

/-- The general non-locally-convex absolute selector of TBE-OP-0771 cannot exist. -/
theorem disproved0771 :
    ¬ RecentProgress3Part2.RepovsSemenovNonLocallyConvexFSpaceAbsoluteSelector := by
  rintro ⟨E, ag, modE, top, hT, hcm, ha, hs, ⟨U, hU, hu, hbad⟩, hsel⟩
  let : ContinuousSMul ℝ E := ⟨hs⟩
  let : IsTopologicalAddGroup E := {
    continuous_add := ha
    continuous_neg := by
      have hneg : Continuous fun x : E => (-1 : ℝ) • x := continuous_const.smul continuous_id
      simpa only [neg_one_smul] using hneg }
  obtain ⟨X, t, F, hX, hm, hF, hopen, hno⟩ := counterexample U hU hu
    (fun V hV hv hc => hbad V hV hv fun _ hx _ hy _ ht ht' =>
      hc hx hy (sub_nonneg.mpr ht') ht (sub_add_cancel _ _))
  obtain ⟨f, hf, hf'⟩ := hsel X F inferInstance inferInstance (fun x =>
    ⟨(hF x).1, (hF x).2.1, fun _ hy _ hz _ ht ht' =>
      (hF x).2.2 hy hz (sub_nonneg.mpr ht') ht (sub_add_cancel _ _)⟩) hopen
  exact hno f hf hf'

private theorem half_test :
    ∃ (X : Type) (_ : TopologicalSpace X) (F : X → Set Space),
      CompactSpace X ∧ MetrizableSpace X ∧
      (∀ x, (F x).Nonempty ∧ IsClosed (F x) ∧ Convex ℝ (F x)) ∧
      (∀ V : Set Space, IsOpen V → IsOpen {x | (F x ∩ V).Nonempty}) ∧
      ∀ f : X → Space, Continuous f → (∀ x, f x ∈ F x) → False :=
  counterexample _ Metric.isOpen_ball (Metric.mem_ball_self one_pos) no_convex_nhds

/-- TBE-OP-1001 fails with the precise generated topology on half-summable sequences. -/
theorem disproved1001 :
    ¬ RecentProgress3Part2.DobrowolskiLHalfAbsoluteSelectorCompactMetric := by
  intro h
  obtain ⟨X, t, F, hX, hm, hF, hopen, hno⟩ := half_test
  have hp := h X F hX hm
  change (∀ x, (F x).Nonempty ∧ @IsClosed Space statedTopology (F x) ∧
    ∀ y ∈ F x, ∀ z ∈ F x, ∀ r : ℝ, 0 ≤ r → r ≤ 1 →
      ∃ u ∈ F x, ∀ i, coord u i = (1 - r) * coord y i + r * coord z i) →
    (∀ U : Set Space, @IsOpen Space statedTopology U → IsOpen {x | (F x ∩ U).Nonempty}) →
    ∃ f : X → Space, @Continuous X Space _ statedTopology f ∧ ∀ x, f x ∈ F x at hp
  rw [statedTopology_eq] at hp
  obtain ⟨f, hf, hf'⟩ := hp (fun x => ⟨(hF x).1, (hF x).2.1, fun y hy z hz r hr hr' =>
    ⟨(1 - r) • y + r • z, (hF x).2.2 hy hz (sub_nonneg.mpr hr') hr (sub_add_cancel _ _),
      fun _ => rfl⟩⟩) hopen
  exact hno f hf hf'

/-- TBE-OP-0770 already fails on compact metrizable spaces. -/
theorem disproved0770 :
    ¬ RecentProgress3Part2.DobrowolskiLHalfAbsoluteSelectorParacompact := by
  intro h
  apply disproved1001
  intro X t F hc hm
  exact h X F inferInstance inferInstance

/-- The compact metric variant of Michael's Question 3.4, TBE-OP-1379. -/
theorem disproved1379 :
    ¬ Opit1GeneralContinuaAlgCp.MichaelSelectionCompleteMetrizableTvsCompactMetric := by
  intro h
  obtain ⟨X, t, F, hX, hm, hF, hopen, hno⟩ := half_test
  let K : Set Space := univ
  let g (y : Space) : ↥K := ⟨y, mem_univ _⟩
  have hg : Continuous g := continuous_id.subtype_mk _
  let φ (x : X) := (Subtype.val : ↥K → Space) ⁻¹' F x
  have hl : Opit1GeneralContinuaAlgCp.IsLowerSemicontinuousMulti φ := by
    intro V hV
    have hhit : {x | (φ x ∩ V).Nonempty} = {x | (F x ∩ g ⁻¹' V).Nonempty} := by
      ext x
      exact ⟨fun ⟨y, hy, hyV⟩ => ⟨y.val, hy, hyV⟩, fun ⟨y, hy, hyV⟩ => ⟨g y, hy, hyV⟩⟩
    rw [hhit]
    exact hopen _ (hV.preimage hg)
  have hp := h X Space hX hm inferInstance continuous_add continuous_neg continuous_smul
    K isClosed_univ (fun _ _ _ _ _ _ _ => mem_univ _) φ hl
  have himage (x : X) : Subtype.val '' φ x = F x :=
    Subset.antisymm (image_preimage_subset _ _) fun y hy => ⟨g y, hy, rfl⟩
  have hp' : ∀ x, (φ x).Nonempty ∧ IsClosed (φ x) ∧
      Opit1GeneralContinuaAlgCp.IsRealConvex (Subtype.val '' φ x) := by
    intro x
    rw [himage]
    obtain ⟨⟨y, hy⟩, hcl, hc⟩ := hF x
    exact ⟨⟨g y, hy⟩, hcl.preimage continuous_subtypeVal, fun _ hz _ hw _ hr hr' =>
      hc hz hw hr (sub_nonneg.mpr hr') (add_sub_cancel _ _)⟩
  obtain ⟨f, hf, hf'⟩ := hp hp'
  exact hno _ (continuous_subtypeVal.comp hf) hf'

/-- Michael's selection question for complete metrizable real TVSs, TBE-OP-0801. -/
theorem disproved0801 :
    ¬ Opit1GeneralContinuaAlgCp.MichaelSelectionCompleteMetrizableTvs := by
  intro h
  apply disproved1379
  intro X Y tX a m tY hc hm
  exact h X Y inferInstance inferInstance

end TopologyByExample.OpenProblems.Solutions.SelectionObstruction
