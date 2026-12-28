/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
import TopologyByExample.Cardinals.StandardOrdinals
import TopologyByExample.Theorems.Consolidated.Dimension

/-!
# A cozero cover of the hyperplane of functions vanishing at one point

If this hyperplane is Lindelöf, then so is its product with the line, which
maps continuously onto the whole function space. Otherwise refine an open
cover of the hyperplane with no countable subcover by cozero sets of the
ambient space. The weight of the hyperplane bounds the number needed.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.CpImage

open Cardinals Cardinals.Standard

/-- A non-Lindelöf function space admits an X-indexed cozero cover of its
hyperplane with no countable subcover. -/
public theorem cover {X : Type} [TopologicalSpace X] [Infinite X] (p : X)
    (hn : ¬ LindelofSpace (CpSpace X)) :
    ∃ w : X → C(CpSpace X, ℝ), (∀ f : CpSpace X, f.val p = 0 → ∃ i, w i f ≠ 0) ∧
      ∀ D : Set X, D.Countable → ∃ f : CpSpace X, f.val p = 0 ∧ ∀ i ∈ D, w i f = 0 := by
  classical
  let H := {f : CpSpace X | f.val p = 0}
  have hi : IsEmbedding (Subtype.val : CpSpace X → X → ℝ) := ⟨⟨rfl⟩, Subtype.val_injective⟩
  have : T35Space (CpSpace X) := hi.t35Space
  have hw : lindelofDegree H ≤ #X := (lindelofDegree_le_weight _).trans
    ((weight_le_of_embedding (hi.comp IsEmbedding.subtypeVal)).trans
      (weight_power_le le_rfl (weight_eq_aleph0_iff.mpr inferInstance |>.trans_le
        (aleph0_le_mk X))))
  by_contra bad
  have hH : LindelofSpace H := by
    refine ⟨isLindelof_iff_countable_subcover.mpr ?_⟩
    intro I U ho hu
    choose j hj using fun x : H ↦ mem_iUnion.mp (hu (mem_univ x))
    have step (x : H) : ∃ v : C(CpSpace X, ℝ), v x.val ≠ 0 ∧
        ∀ y : H, v y.val ≠ 0 → y ∈ U (j x) := by
      obtain ⟨V, hv, he⟩ := IsInducing.subtypeVal.isOpen_iff.mp (ho (j x))
      have hx : x.val ∈ V := show x ∈ Subtype.val ⁻¹' V by rw [he]; exact hj x
      obtain ⟨u, hc, hz, hf⟩ := CompletelyRegularSpace.completely_regular_isOpen x.val V hv hx
      let v : C(CpSpace X, ℝ) := ⟨fun f ↦ 1 - (u f).val,
        continuous_const.sub (continuous_subtypeVal.comp hc)⟩
      refine ⟨v, by simp [v, hz], fun y hy ↦ ?_⟩
      rw [← he]
      by_contra hn
      exact hy (by simp [v, hf (show y.val ∈ Vᶜ from hn)])
    choose v hv hv' using step
    let W (x : H) := {y : H | v x y.val ≠ 0}
    have hoW (x : H) : IsOpen (W x) :=
      isOpen_ne_fun ((v x).continuous.comp continuous_subtypeVal) continuous_const
    have hcW : (⋃ x, W x) = univ := iUnion_eq_univ_iff.mpr fun x ↦ ⟨x, hv x⟩
    obtain ⟨S, hS, hcov⟩ := exists_indexed_subcover_of_lindelofDegree_le hw hoW hcW
    have all (f : H) : ∃ x : S, v x.val f.val ≠ 0 := by
      obtain ⟨x, hx, h⟩ := mem_iUnion₂.mp (show f ∈ ⋃ x ∈ S, W x by rw [hcov]; trivial)
      exact ⟨⟨x, hx⟩, h⟩
    obtain ⟨x, _⟩ := all ⟨⟨fun _ ↦ 0, continuous_const⟩, rfl⟩
    have : Nonempty S := ⟨x⟩
    obtain ⟨e⟩ := (Cardinal.le_def _ _).mp (Cardinal.lift_le.mp hS)
    let q : X → S := Function.invFun e
    have hq : Function.Surjective q := Function.invFun_surjective e.injective
    by_contra nc
    refine bad ⟨fun i ↦ v (q i).val, fun f hf ↦ ?_, fun D hc ↦ ?_⟩
    · obtain ⟨y, hy⟩ := all ⟨f, hf⟩
      obtain ⟨i, rfl⟩ := hq y
      exact ⟨i, hy⟩
    by_contra miss
    refine nc ⟨_, hc.image (fun i ↦ j (q i).val), fun y _ ↦ ?_⟩
    by_contra h
    refine miss ⟨y.val, y.property, fun i hi ↦ ?_⟩
    by_contra hne
    exact h (mem_iUnion₂.mpr ⟨_, mem_image_of_mem _ hi, hv' (q i).val y hne⟩)
  have : LindelofSpace (H × ℝ) := Dimension.lindelofSpace_prod_of_sigmaCompactSpace
  let add (z : H × ℝ) : CpSpace X :=
    ⟨fun x ↦ z.1.val.val x + z.2, z.1.val.property.add continuous_const⟩
  have hfst : Continuous (fun z : H × ℝ ↦ z.1.val) :=
    (continuous_subtypeVal (p := fun f ↦ f ∈ H)).comp
      (show Continuous (Prod.fst : H × ℝ → H) from continuous_fst)
  have hev (x : X) : Continuous (fun z : H × ℝ ↦ z.1.val.val x) :=
    (continuous_apply x).comp (hi.continuous.comp hfst)
  have hc : Continuous add := hi.isInducing.continuous_iff.mpr
    (continuous_pi fun x ↦ (hev x).add continuous_snd)
  have hs : Function.Surjective add := by
    intro f
    let g : CpSpace X := ⟨fun x ↦ f.val x - f.val p, f.property.sub continuous_const⟩
    refine ⟨(⟨g, sub_self _⟩, f.val p), Subtype.ext (funext fun x ↦ ?_)⟩
    exact sub_add_cancel _ _
  exact hn ⟨hs.range_eq ▸ isLindelof_range hc⟩

end TopologyByExample.OpenProblems.Resolved.CpImage
