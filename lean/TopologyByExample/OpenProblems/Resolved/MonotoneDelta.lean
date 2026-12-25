/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70

/-!
# Tychonoff monotonically δ-normal spaces are monotonically normal

Let `H` be a monotone δ-normality operator on a Tychonoff space. Put
`H' C D = H C D \ closure (H D C)`, and let `W x U` be the union of the sets `H' {x} D` over the
zero sets `D` that are neighbourhoods of the complement of `U` and miss `x`. Then `W` is a
monotone normality operator.

This answers Question 3.6 in the chapter of C. Good and L. Haynes in *Open Problems in Topology
II* (as recorded in the catalogue). Their paper *Monotone versions of δ-normality* contains the
case of first countable spaces.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.MonotoneDeltaNormal

open Opit2Ch57To70

variable {X : Type} [TopologicalSpace X]

private theorem isRegularGDelta_le {f : X → ℝ} (hf : Continuous f) (c : ℝ) :
    IsRegularGDelta {x | f x ≤ c} := by
  have key {x : X} (h : ∀ n : ℕ, f x ≤ c + 1 / ((n : ℝ) + 1)) : f x ≤ c := by
    refine le_of_forall_pos_le_add fun ε hε ↦ ?_
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
    exact (h n).trans (by linarith)
  refine ⟨fun n ↦ {x | f x < c + 1 / ((n : ℝ) + 1)}, fun n ↦ isOpen_lt hf continuous_const,
    ?_, ?_⟩
  · refine subset_antisymm (fun x hx ↦ key fun n ↦ le_of_lt (mem_iInter.mp hx n)) fun x hx ↦
      mem_iInter.mpr fun n ↦ ?_
    exact lt_of_le_of_lt hx (lt_add_of_pos_right c Nat.one_div_pos_of_nat)
  · refine subset_antisymm (fun x hx ↦ key fun n ↦ ?_) fun x hx ↦
      mem_iInter.mpr fun n ↦ subset_closure ?_
    · have hsub : {y | f y < c + 1 / ((n : ℝ) + 1)} ⊆ {y | f y ≤ c + 1 / ((n : ℝ) + 1)} :=
        fun y (hy : _ < _) ↦ show _ ≤ _ from hy.le
      exact closure_minimal hsub (isClosed_le hf continuous_const) (mem_iInter.mp hx n)
    · exact lt_of_le_of_lt hx (lt_add_of_pos_right c Nat.one_div_pos_of_nat)

private theorem exists_fun [CompletelyRegularSpace X] {x : X} {U : Set X} (hU : IsOpen U)
    (hx : x ∈ U) : ∃ f : X → ℝ, Continuous f ∧ f x = 0 ∧ ∀ y ∉ U, f y = 1 := by
  obtain ⟨f, hf, h0, h1⟩ := CompletelyRegularSpace.completely_regular x Uᶜ hU.isClosed_compl
    (notMem_compl_iff.mpr hx)
  exact ⟨fun y ↦ f y, continuous_subtypeVal.comp hf, by simp [h0], fun y hy ↦ by simp [h1 hy]⟩

private theorem isMonotonicallyNormal [T35Space X] (h : IsMonotonicallyDeltaNormal X) :
    IsMonotonicallyNormal X := by
  obtain ⟨H, hH, hmono⟩ := h
  let H' (C D : Set X) : Set X := H C D \ closure (H D C)
  let Z (x : X) (U : Set X) : Set (Set X) :=
    {D | (∃ f : X → ℝ, Continuous f ∧ D = {y | f y ≤ 1 / 3}) ∧ x ∉ D ∧ Uᶜ ⊆ interior D}
  have hclosed {f : X → ℝ} (hf : Continuous f) : IsClosed {y | f y ≤ 1 / 3} :=
    isClosed_le hf continuous_const
  refine ⟨inferInstance, fun x U ↦ ⋃ D ∈ Z x U, H' {x} D, fun x U hU hx ↦ ⟨?_, ?_⟩, ?_⟩
  · refine isOpen_biUnion ?_
    rintro _ ⟨⟨f, hf, rfl⟩, hxD, -⟩
    exact (hH _ _ isClosed_singleton (hclosed hf) (.inr (isRegularGDelta_le hf _))
      (disjoint_singleton_left.mpr hxD)).1.sdiff isClosed_closure
  · obtain ⟨f, hf, h0, h1⟩ := exists_fun hU hx
    have hc : Continuous fun y ↦ 1 - f y := continuous_const.sub hf
    have hxD : x ∉ {y | 1 - f y ≤ 1 / 3} := by
      simp only [mem_ofPred_eq, h0]
      norm_num
    refine mem_biUnion (x := {y | 1 - f y ≤ 1 / 3}) ⟨⟨_, hc, rfl⟩, hxD, ?_⟩ ⟨?_, fun hcl ↦ ?_⟩
    · have hsub : {y | 1 - f y < 1 / 3} ⊆ {y | 1 - f y ≤ 1 / 3} :=
        fun y (hy : _ < _) ↦ show _ ≤ _ from hy.le
      refine Subset.trans (fun y hy ↦ ?_)
        (interior_maximal hsub (isOpen_lt hc continuous_const))
      simp only [mem_ofPred_eq, h1 y hy]
      norm_num
    · exact (hH _ _ isClosed_singleton (hclosed hc) (.inr (isRegularGDelta_le hc _))
        (disjoint_singleton_left.mpr hxD)).2.1 rfl
    · exact (disjoint_left.mp (hH _ _ (hclosed hc) isClosed_singleton
        (.inl (isRegularGDelta_le hc _)) (disjoint_singleton_right.mpr hxD)).2.2) hcl rfl
  · rintro x y U V - hx - hy ⟨z, hzx, hzy⟩
    by_contra! hcon
    obtain ⟨hxV, hyU⟩ := hcon
    obtain ⟨_, ⟨⟨f, hf, rfl⟩, hxD, hUD⟩, hz⟩ := mem_iUnion₂.mp hzx
    obtain ⟨_, ⟨⟨f', hf', rfl⟩, hyD', hVD'⟩, hz'⟩ := mem_iUnion₂.mp hzy
    have hxy : x ≠ y := fun e ↦ hyU (e ▸ hx)
    obtain ⟨a, ha, ha0, ha1⟩ := exists_fun (isOpen_interior.inter
      (isClosed_singleton (x := y)).isOpen_compl) ⟨hVD' hxV, hxy⟩
    obtain ⟨b, hb, hb0, hb1⟩ := exists_fun isOpen_interior (hUD hyU)
    have hay : a y = 1 := ha1 y fun h ↦ h.2 rfl
    have hc : Continuous fun w ↦ max (b w) (1 - a w) := hb.max (continuous_const.sub ha)
    let A : Set X := {w | a w ≤ 1 / 3}
    let B : Set X := {w | max (b w) (1 - a w) ≤ 1 / 3}
    have hAB : Disjoint A B := by
      refine disjoint_left.mpr fun w (h1 : a w ≤ 1 / 3) (h2 : max (b w) (1 - a w) ≤ 1 / 3) ↦ ?_
      have := (le_max_right _ _).trans h2
      linarith
    have hxA : {x} ⊆ A := singleton_subset_iff.mpr (by simp [A, ha0])
    have hyB : {y} ⊆ B := singleton_subset_iff.mpr (by simp [B, hay, hb0])
    have hAD : A ⊆ {w | f' w ≤ 1 / 3} := by
      intro w (hw : a w ≤ 1 / 3)
      by_contra hn
      have := ha1 w fun h ↦ hn (interior_subset h.1)
      linarith
    have hBD : B ⊆ {w | f w ≤ 1 / 3} := by
      intro w (hw : max (b w) (1 - a w) ≤ 1 / 3)
      by_contra hn
      have := hb1 w fun h ↦ hn (interior_subset h)
      have := (le_max_left _ _).trans hw
      linarith
    have gA := isRegularGDelta_le ha (1 / 3)
    have gB := isRegularGDelta_le hc (1 / 3)
    have gD := isRegularGDelta_le hf (1 / 3)
    have gD' := isRegularGDelta_le hf' (1 / 3)
    have dD := disjoint_singleton_left.mpr hxD
    have dD' := disjoint_singleton_left.mpr hyD'
    have h1 : z ∈ H A B := hmono _ _ _ _ isClosed_singleton (hclosed ha) (hclosed hf)
      (hclosed hc) (.inr gD) (.inl gA) dD hAB hxA hBD hz.1
    have h2 : z ∉ closure (H A B) := fun hcl ↦ hz'.2 <| closure_mono
      (hmono _ _ _ _ (hclosed ha) (hclosed hf') (hclosed hc) isClosed_singleton
        (.inl gA) (.inl gD') hAB dD'.symm hAD hyB) hcl
    exact h2 (subset_closure h1)

public section

/-- TBE-OP-3830: there is no Tychonoff monotonically δ-normal space that is not monotonically
normal. -/
theorem op3830 : ¬ GalwayMonotonicallyDeltaNormalNotMonotonicallyNormal := by
  rintro ⟨X, _, _, h, hn⟩
  exact hn (isMonotonicallyNormal h)

end

end TopologyByExample.OpenProblems.Resolved.MonotoneDeltaNormal
