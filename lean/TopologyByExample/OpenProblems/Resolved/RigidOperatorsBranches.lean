/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.RigidOperatorsSymbol
import TopologyByExample.OpenProblems.Resolved.BanachZfcPowers
import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# A compactum with three uncountable sets of branch tests

We use the Koszmider–Laustsen almost disjoint family from TBE-OP-0752.
The separable range of the remainder of an operator gives one countable set
of exceptional branches, simultaneously for all inputs.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology Function Cardinal
open scoped OnePoint ZeroAtInfty

namespace TopologyByExample.OpenProblems.Resolved.Koszmider

open BanachCK PsiSpace

private theorem coloring (A : Type) (h : ¬ Countable A) :
    ∃ c : A → Option Bool, ∀ s : Set A, s.Countable → ∀ b, ∃ a ∉ s, c a = b := by
  have : Infinite A := ⟨fun _ ↦ h inferInstance⟩
  have hcard : #(A × Option Bool) = #A := by
    rw [mk_prod, lift_id, lift_id]
    refine Cardinal.mul_eq_left (aleph0_le_mk A) ?_ ?_
    · exact mk_le_aleph0.trans (aleph0_le_mk A)
    · simp
  obtain ⟨e⟩ := Cardinal.eq.mp hcard
  refine ⟨fun a ↦ (e.symm a).2, fun s hs b ↦ ?_⟩
  have hi : Injective (fun x ↦ e (x, b)) := fun _ _ he ↦ congrArg Prod.fst (e.injective he)
  have he : ∃ x, e (x, b) ∉ s := by
    by_contra! hh
    exact h (countable_univ_iff.mp ((hs.preimage hi).mono fun x _ ↦ hh x))
  obtain ⟨x, hx⟩ := he
  exact ⟨_, hx, by simp⟩

variable {A : Set (Set ℕ)} [T2Space (PsiSpace A)]

private abbrev Base (A : Set (Set ℕ)) := OnePoint (PsiSpace A)

private def mark (c : A → Option Bool) : Marking (Base A) A :=
  ⟨∞, fun a ↦ ↑(PsiSpace.point a), c⟩

private def U (a : A) : Set (Base A) :=
  ((↑) : PsiSpace A → Base A) '' basic a ∅

private theorem clopen_U (a : A) : IsClopen (U a) :=
  ⟨((isCompact_basic a ∅).image OnePoint.continuous_coe).isClosed,
    OnePoint.isOpen_image_coe.mpr (isOpen_basic _ _)⟩

omit [T2Space (PsiSpace A)] in
private theorem branch_mem (a b : A) : (↑(PsiSpace.point b) : Base A) ∈ U a ↔ b = a := by
  rw [U, OnePoint.coe_injective.mem_set_image, inr_mem_basic_iff]

omit [T2Space (PsiSpace A)] in
private theorem get_patch (c : A → Option Bool) (a : A) {V : Set (Base A)}
    (hc : IsClopen V) (hv : V ⊆ U a) (ha : ↑(PsiSpace.point a) ∈ V) :
    ∃ w : Patch (mark c) a, ∀ x, w.w x ≠ 0 → x ∈ V := by
  let f : C(Base A, ℝ) := ⟨V.indicator fun _ ↦ 1, hc.continuous_indicator continuous_const⟩
  have hf : ‖f‖ ≤ 1 := by
    refine (ContinuousMap.norm_le _ zero_le_one).mpr fun x ↦ ?_
    by_cases h : x ∈ V <;> simp [f, h]
  have hb : ∞ ∉ V := fun h ↦ OnePoint.infty_notMem_image_coe (hv h)
  refine ⟨⟨f, hf, indicator_of_notMem hb (fun _ ↦ (1 : ℝ)),
    indicator_of_mem ha (fun _ ↦ (1 : ℝ)), fun b he ↦
    indicator_of_notMem (fun h ↦ he ((branch_mem a b).mp (hv h))) (fun _ ↦ (1 : ℝ))⟩, fun x hx ↦ ?_⟩
  exact by_contra fun h ↦ hx (indicator_of_notMem h (fun _ ↦ (1 : ℝ)))

private theorem many_patches (c : A → Option Bool) (a : ℕ → A) (ha : Injective a) :
    ∃ w : ∀ j, Patch (mark c) (a j),
      ∀ j k x, (w j).w x ≠ 0 → (w k).w x ≠ 0 → j = k := by
  let V (j : ℕ) := U (a j) \ ⋃ k ∈ Finset.range j, U (a k)
  have aux (j : ℕ) : ∃ w : Patch (mark c) (a j), ∀ x, w.w x ≠ 0 → x ∈ V j := by
    refine get_patch c _ ((clopen_U _).diff
      ((Finset.range j).finite_toSet.isClopen_biUnion fun k _ ↦ clopen_U (a k)))
      sdiff_subset ⟨(branch_mem _ _).mpr rfl, fun h ↦ ?_⟩
    obtain ⟨k, hk, he⟩ := mem_iUnion₂.mp h
    exact (Finset.mem_range.mp hk).ne (ha ((branch_mem _ _).mp he)).symm
  choose w hw using aux
  have hu {j k : ℕ} (h : j < k) (x : Base A) (hj : (w j).w x ≠ 0) (hk : (w k).w x ≠ 0) :
      False := (hw k x hk).2 (mem_iUnion₂.mpr ⟨j, Finset.mem_range.mpr h, (hw j x hj).1⟩)
  refine ⟨w, fun j k x hj hk ↦ ?_⟩
  exact le_antisymm (not_lt.mp fun h ↦ hu h x hk hj) (not_lt.mp fun h ↦ hu h x hj hk)

private theorem branch_null (hA : CardinalCharacteristics.IsAlmostDisjointFamily A)
    (c : A → Option Bool) (a : ℕ → A) (ha : Injective a)
    (x : C(Base A, ℝ)) : Tendsto (fun j ↦ (mark c).q (a j) x) atTop (𝓝 0) := by
  refine Metric.tendsto_nhds.mpr fun ε hε ↦ ?_
  obtain ⟨F, hF, -⟩ := exists_tail_approximation
    hA.2 (removeConstant x) hε
  rw [← Nat.cofinite_eq_atTop]
  filter_upwards [(F.finite_toSet.preimage ha.injOn).eventually_cofinite_notMem] with j hj
  rw [Real.dist_0_eq_abs]
  exact hF _ hj

private theorem rich (hA : CardinalCharacteristics.IsAlmostDisjointFamily A)
    (hu : ¬ Countable A) (h : Banach.HasScalarPlusSeparableOperators ℝ C(Base A, ℝ)) :
    ∃ m : Marking (Base A) A, Rich m := by
  obtain ⟨c, hc⟩ := coloring A hu
  refine ⟨mark c, hc, fun T ↦ ?_, fun a ↦ ?_, fun s hs ↦ ?_⟩
  · obtain ⟨d, hd⟩ := h T
    have hp : Continuous (fun f : C(Base A, ℝ) ↦ removeConstant f) :=
      continuous_snd.comp onePointEquiv.continuous
    have hh := isSeparable_iff_countable_branch_support.mp (hd.image hp)
    refine ⟨d, _, hh, fun a ha x ↦ ?_⟩
    have he : removeConstant (T x - d • x) (PsiSpace.point a) = 0 :=
      not_ne_iff.mp fun hn ↦ ha ⟨_, ⟨_, ⟨x, rfl⟩, rfl⟩, hn⟩
    change T x ↑(PsiSpace.point a) - d * x ↑(PsiSpace.point a) - (T x ∞ - d * x ∞) = 0 at he
    change T x ↑(PsiSpace.point a) - T x ∞ = d * (x ↑(PsiSpace.point a) - x ∞)
    linarith
  · obtain ⟨w, -⟩ := get_patch c a (clopen_U a) Subset.rfl ((branch_mem a a).mpr rfl)
    exact ⟨w⟩
  · have hi : sᶜ.Infinite := fun hf ↦ hu (countable_univ_iff.mp
      (by simpa using hs.union hf.countable))
    let a := hi.natEmbedding
    obtain ⟨w, hw⟩ := many_patches c (fun j ↦ (a j).val) (Subtype.val_injective.comp a.injective)
    exact ⟨_, w, fun j ↦ (a j).property, hw, branch_null hA c _ (Subtype.val_injective.comp
      a.injective)⟩

/-- The Koszmider–Laustsen family supplies all branch hypotheses in ZFC. -/
theorem exists_rich :
    ∃ (D A : Type) (_ : TopologicalSpace D) (_ : CompactSpace D) (_ : T2Space D)
      (m : Marking D A), Rich m := by
  obtain ⟨A, ha, hu, h⟩ := Solutions.SmallAdFamilies.exists_psi_scalar_plus_separable
  have : T2Space (PsiSpace A) := PsiSpace.t2Space ha.2
  exact ⟨Base A, A, inferInstance, inferInstance, inferInstance, rich ha hu h⟩

end TopologyByExample.OpenProblems.Resolved.Koszmider
