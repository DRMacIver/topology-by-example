/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part2
public import TopologyByExample.Theorems.BanachCK.Pairs
import TopologyByExample.Theorems.BanachCK.BranchSums
import all TopologyByExample.OpenProblems.Resolved.RecentProgress3Part2
import all TopologyByExample.OpenProblems.Resolved.RecentProgress3Part2Part02

/-!
# A small continuous function space with no surjection onto its square

A set of Cantor reals with the Luzin property on pairs gives an almost
disjoint family of branches. Every bounded linear operator on its function
space acts diagonally at all but countably many branch points, after
subtracting values at infinity. For a pair of such operators, all output
differences at any common good point therefore lie in a line.

The matrix representation and clopen indicator arguments come from the
solutions of TBE-OP-0752 and TBE-OP-1724.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.SmallAdFamilies

open Set Filter Topology _root_.OnePoint RecentProgress3Part2 TbeOp1724 TbeOp0752.Operator
open BaireBranches
open scoped Cardinal

variable {A : Set (Set ℕ)} (hA : CardinalCharacteristics.IsAlmostDisjointFamily A)
  {j : A → ℕ → Bool} (hs : IsLuzinOnPairs (range j)) (hj : Function.Injective j)
  (he : ∀ a : A, branch (binary (j a)) = a.val)
  {T : C(OnePoint (Psi A), ℝ) → C(OnePoint (Psi A), ℝ)} (hT : IsBoundedLinearCK T)

include hs hj he in
private theorem offDiag :
    {a : A | ∃ b : A, a ≠ b ∧ (row hT ↑(Psi.inr a)).toFun (patch hA b) ≠ 0}.Countable := by
  have hm (k : ℕ) : Summable fun n ↦ |matrix hT k n| :=
    (row hT (natPt A k)).summable_abs_atom
  refine hs.countable_offDiag_of_tendsto hj (continuous_binary_matrix hm)
    (countable_exceptional hA hT) ?_ ?_
  · intro b hb a
    have hp : Tendsto (prefixCode (binary (j a))) atTop (atTop ⊓ 𝓟 a.val) :=
      he a ▸ tendsto_prefixCode _
    refine ((row_limit hT a (patch hA b)).comp hp).congr' (Eventually.of_forall fun n ↦ ?_)
    rw [he b]
    exact row_identity hA hT hb _
  intro b
  exact (countable_exception (T (patch hA b))).mono fun _ h ↦ sub_ne_zero.mp h

private theorem patch_self (a : A) : patch hA a ↑(Psi.inr a) = 1 := by
  have h : (↑(Psi.inr a) : OnePoint (Psi A)) ∈ clopenAd a ∅ :=
    ⟨_, Or.inl rfl, rfl⟩
  exact indicator_of_mem h (fun _ ↦ (1 : ℝ))

private theorem patch_other {a b : A} (h : a ≠ b) : patch hA b ↑(Psi.inr a) = 0 := by
  have hn : (↑(Psi.inr a) : OnePoint (Psi A)) ∉ clopenAd b ∅ := by
    rintro ⟨z, hz, heq⟩
    obtain rfl : z = Psi.inr a := OnePoint.coe_injective heq
    rcases hz with hz | ⟨n, -, hn⟩
    · exact h (Psi.inr_injective hz)
    exact Psi.inl_ne_inr n a hn
  exact indicator_of_notMem hn (fun _ ↦ (1 : ℝ))

include hA hs hj he hT in
private theorem diagonal :
    ∃ C : Set A, C.Countable ∧ ∀ a ∉ C, ∃ c : ℝ, ∀ f,
      T f ↑(Psi.inr a) - T f ∞ = c * (f ↑(Psi.inr a) - f ∞) := by
  let one := clopenInd (univ : Set (OnePoint (Psi A))) isClopen_univ
  let C := {a : A | ∃ b : A, a ≠ b ∧ (row hT ↑(Psi.inr a)).toFun (patch hA b) ≠ 0}
  let bad (f : C(OnePoint (Psi A), ℝ)) := {a : A | f ↑(Psi.inr a) ≠ f ∞}
  refine ⟨C ∪ bad (T one) ∪ ⋃ n, bad (T (spike A n)),
    ((offDiag hA hs hj he hT).union (countable_exception (T one))).union
      (countable_iUnion fun n ↦ countable_exception (T (spike A n))), ?_⟩
  intro a ha
  let c := (row hT ↑(Psi.inr a)).toFun (patch hA a)
  have hc : row hT ↑(Psi.inr a) = scalar (A := A) c ↑(Psi.inr a) := by
    refine row_eq_scalar hA hT
      (fun n ↦ by_contra fun h ↦ ha (Or.inr (mem_iUnion.mpr ⟨n, h⟩)))
      (by_contra fun h ↦ ha (Or.inl (Or.inr h))) ?_
    intro b
    change _ = c * (patch hA b ↑(Psi.inr a) - patch hA b ∞)
    by_cases hab : a = b
    · subst b
      rw [patch_self, patch_infty, sub_zero, mul_one]
    rw [patch_other hA hab, patch_infty, sub_zero, mul_zero]
    exact by_contra fun h ↦ ha (Or.inl (Or.inl ⟨b, hab, h⟩))
  exact ⟨c, fun f ↦ congrArg (fun φ ↦ φ.toFun f) hc⟩

private theorem component {K : Type} [TopologicalSpace K]
    {V : C(K, ℝ) → C(K ⊕ K, ℝ)} (hv : IsBoundedLinearCK V) (i : C(K, K ⊕ K)) :
    IsBoundedLinearCK (fun f ↦ (V f).comp i) := by
  obtain ⟨M, hm, hb⟩ := hv.2.2
  exact ⟨fun f g x ↦ hv.1 f g (i x), fun c f x ↦ hv.2.1 c f (i x),
    M, hm, fun f r hr h x ↦ hb f r hr h (i x)⟩

include hA hs hj he in
private theorem no_square (hu : ¬Countable A) :
    ¬ AreBanachIsomorphicCK (OnePoint (Psi A)) (OnePoint (Psi A) ⊕ OnePoint (Psi A)) := by
  rintro ⟨V, W, hv, -, -, hr⟩
  obtain ⟨C, hc, h₁⟩ := diagonal hA hs hj he (component hv ⟨Sum.inl, continuous_inl⟩)
  obtain ⟨D, hd, h₂⟩ := diagonal hA hs hj he (component hv ⟨Sum.inr, continuous_inr⟩)
  obtain ⟨a, ha⟩ : ∃ a : A, a ∉ C ∪ D := by
    by_contra! h
    exact hu (countable_univ_iff.mp ((hc.union hd).mono fun x _ ↦ h x))
  obtain ⟨c, hleft⟩ := h₁ a fun h ↦ ha (Or.inl h)
  obtain ⟨d, hright⟩ := h₂ a fun h ↦ ha (Or.inr h)
  let out (f g : C(OnePoint (Psi A), ℝ)) : C(OnePoint (Psi A) ⊕ OnePoint (Psi A), ℝ) :=
    ⟨Sum.elim f g, f.continuous.sumElim g.continuous⟩
  have pair (f g : C(OnePoint (Psi A), ℝ)) :
      ∃ t : ℝ, f ↑(Psi.inr a) - f ∞ = c * t ∧ g ↑(Psi.inr a) - g ∞ = d * t := by
    have hl := hleft (W (out f g))
    have hr' := hright (W (out f g))
    rw [hr] at hl hr'
    exact ⟨_, hl, hr'⟩
  obtain ⟨x, hcx, hdx⟩ := pair (patch hA a) 0
  obtain ⟨y, -, hdy⟩ := pair 0 (patch hA a)
  rw [patch_self, patch_infty, sub_zero] at hcx hdy
  rw [ContinuousMap.zero_apply, ContinuousMap.zero_apply, sub_zero] at hdx
  have hxn : x ≠ 0 := fun h ↦ one_ne_zero (hcx.trans (by rw [h, mul_zero]))
  have hd0 : d = 0 := (mul_eq_zero.mp hdx.symm).resolve_right hxn
  exact one_ne_zero (hdy.trans (by rw [hd0, zero_mul]))

/-- TBE-OP-3417 fails in the presence of a small set of Cantor reals
with the Luzin property on pairs. -/
public theorem not_square_of_luzinOnPairs (h : ExistsSmallLuzinOnPairs) :
    ¬ KoszmiderMaSmallAdCfIsomorphicSquare := by
  obtain ⟨s, hS, hu, hc⟩ := h
  let A := (fun x ↦ branch (binary x)) '' s
  have hA : CardinalCharacteristics.IsAlmostDisjointFamily A := by
    constructor
    · rintro _ ⟨x, -, rfl⟩
      exact branch_infinite _
    rintro _ ⟨x, -, rfl⟩ _ ⟨y, -, rfl⟩ hn
    exact branch_ad fun h ↦ hn (congrArg branch h)
  choose j hj he using fun a : A ↦ (show ∃ x ∈ s, branch (binary x) = a.val from a.property)
  have hi : Function.Injective j := fun a b h ↦ Subtype.ext
    ((he a).symm.trans ((congrArg (fun x ↦ branch (binary x)) h).trans (he b)))
  have hr : range j = s := by
    refine subset_antisymm (range_subset_iff.mpr hj) fun x hx ↦ ?_
    let a : A := ⟨_, ⟨x, hx, rfl⟩⟩
    exact ⟨a, binary_branch_injective (he a)⟩
  have hu' : ¬Countable A := fun _ ↦ hu (hr ▸ countable_range j)
  have hc' : #A < 𝔠 := Cardinal.mk_image_le.trans_lt hc
  intro hi'
  apply no_square hA (hr.symm ▸ hS) hi he hu'
  exact hi' A (OnePoint (Psi A)) ∞ hA hc' inferInstance (t2Space_onePoint_psi hA)
    (nonempty_homeomorph_onePoint_psi A)

end TopologyByExample.OpenProblems.Solutions.SmallAdFamilies
