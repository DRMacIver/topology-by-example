/-
Copyright (c) 2026 Deklan Webster, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.CubeLift.Cells

/-!
# Constructing the lifting by countable steps

This adapts the recursion of `BorelLifting`. Impose the two kinds of local
constraint from earlier finite cells. The induction hypothesis ensures they
are compatible even on exceptional null sets.

The original proof in `BorelLifting` was written by Claude Opus 5.6 (Anthropic's AI model)
working under the direction of Deklan Webster.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.CubeLift

open MeasureTheory MeasurableSpace
open Cardinal hiding univ

variable {X : Type} [TopologicalSpace X] [MeasurableSpace X] {μ : Measure X}

private theorem exists_next (hl : Local μ) {A f : OmegaOne → Set X} {a : OmegaOne}
    (hA : ∀ b, MeasurableSet (A b)) (hf : ∀ b < a, MeasurableSet (f b))
    (hAf : ∀ b < a, f b =ᵐ[μ] A b) (hg : ∀ b < a, Respects μ A f b (f b)) :
    ∃ Y, MeasurableSet Y ∧ Y =ᵐ[μ] A a ∧ Respects μ A f a Y := by
  classical
  let S : Set (Finset (OmegaOne × Bool)) := {s | ∀ p ∈ s, p.1 < a}
  have hS : S.Countable := earlier a
  let U := ⋃ s ∈ S, cell f s ∩ away μ (cell A s \ A a)
  let V := ⋃ s ∈ S, cell f s ∩ away μ (cell A s ∩ A a)
  have hm {s} (hs : s ∈ S) : MeasurableSet (cell f s) :=
    cell_meas fun p hp ↦ hf _ (hs p hp)
  have hc (s) : MeasurableSet (cell A s) := cell_meas fun p _ ↦ hA p.1
  have hU : MeasurableSet U :=
    MeasurableSet.biUnion hS fun s hs ↦ (hm hs).inter (hl.meas _ ((hc s).diff (hA a)))
  have hV : MeasurableSet V :=
    MeasurableSet.biUnion hS fun s hs ↦ (hm hs).inter (hl.meas _ ((hc s).inter (hA a)))
  have hUV : Disjoint U V := by
    refine disjoint_left.mpr fun x hxU hxV ↦ ?_
    obtain ⟨s,hs,hx,W,hW,hxW,hW₀⟩ := mem_iUnion₂.mp hxU
    obtain ⟨t,ht,hx',Z,hZ,hxZ,hZ₀⟩ := mem_iUnion₂.mp hxV
    have hxst : x ∈ cell f (s ∪ t) :=
      fun p hp ↦ (Finset.mem_union.mp hp).elim (hx p) (hx' p)
    refine cell_pos (A := A) hl (fun p hp ↦ hg _ ?_) hxst _ (hW.inter hZ) ⟨hxW,hxZ⟩ ?_
    · exact (Finset.mem_union.mp hp).elim (hs p) (ht p)
    refine measure_mono_null (fun y hy ↦ ?_) (measure_union_null hW₀ hZ₀)
    by_cases hya : y ∈ A a
    · exact Or.inr ⟨hy.1.2,fun p hp ↦ hy.2 p (Finset.mem_union_right _ hp),hya⟩
    · exact Or.inl ⟨hy.1.1,fun p hp ↦ hy.2 p (Finset.mem_union_left _ hp),hya⟩
  have hU₀ : μ (U \ A a) = 0 := by
    simp only [U, iUnion_sdiff]
    refine (measure_biUnion_null_iff hS).mpr fun s hs ↦ measure_eq_zero_iff_ae_notMem.mpr ?_
    filter_upwards [ae_cell (μ := μ) fun p hp ↦ hAf _ (hs p hp),
      measure_eq_zero_iff_ae_notMem.mp (hl.null _ ((hc s).diff (hA a)))] with x he hn
    exact fun hx ↦ hn ⟨hx.1.2,he.mp hx.1.1,hx.2⟩
  have hV₀ : μ (V ∩ A a) = 0 := by
    simp only [V, iUnion_inter]
    refine (measure_biUnion_null_iff hS).mpr fun s hs ↦ measure_eq_zero_iff_ae_notMem.mpr ?_
    filter_upwards [ae_cell (μ := μ) fun p hp ↦ hAf _ (hs p hp),
      measure_eq_zero_iff_ae_notMem.mp (hl.null _ ((hc s).inter (hA a)))] with x he hn
    exact fun hx ↦ hn ⟨hx.1.2,he.mp hx.1.1,hx.2⟩
  refine ⟨(A a ∪ U) \ V, ((hA a).union hU).diff hV, ?_, fun s hs x hx ↦ ⟨?_,?_⟩⟩
  · refine eventuallyEqSet_iff.mpr ?_
    filter_upwards [measure_eq_zero_iff_ae_notMem.mp hU₀, measure_eq_zero_iff_ae_notMem.mp hV₀]
      with x h₁ h₂
    exact ⟨fun hx ↦ by_contra fun hxa ↦ h₁ ⟨hx.1.resolve_left hxa,hxa⟩,
      fun hx ↦ ⟨Or.inl hx,fun hxv ↦ h₂ ⟨hxv,hx⟩⟩⟩
  · intro h
    have hu : x ∈ U := mem_iUnion₂.mpr ⟨s,hs,hx,h⟩
    exact ⟨Or.inr hu,disjoint_left.mp hUV hu⟩
  · exact fun h hy ↦ hy.2 (mem_iUnion₂.mpr ⟨s,hs,hx,h⟩)

theorem representatives (hl : Local μ) (A : OmegaOne → Set X)
    (hA : ∀ a, MeasurableSet (A a)) :
    ∃ f : OmegaOne → Set X, ∀ a, MeasurableSet (f a) ∧ f a =ᵐ[μ] A a ∧
      Respects μ A f a (f a) := by
  classical
  refine TowerRecursion.exists_recursion (β := Set X)
    (fun (a : OmegaOne) f ↦ MeasurableSet (f a) ∧ f a =ᵐ[μ] A a ∧ Respects μ A f a (f a))
    (fun a f g hfg h ↦ ?_) (fun a f h ↦ ?_)
  · rw [← hfg a le_rfl]
    exact ⟨h.1,h.2.1,h.2.2.congr fun b hb ↦ hfg b hb.le⟩
  · obtain ⟨y,hy,hya,hyg⟩ := exists_next hl hA
      (fun b hb ↦ (h b hb).1) (fun b hb ↦ (h b hb).2.1) fun b hb ↦ (h b hb).2.2
    refine ⟨y,?_⟩
    rw [Function.update_self]
    exact ⟨hy,hya,hyg.congr fun b hb ↦ (Function.update_of_ne hb.ne _ _).symm⟩

end TopologyByExample.OpenProblems.Resolved.CubeLift
