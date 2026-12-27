/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.PowersUnderCH
public import TopologyByExample.Forcing.Combinatorics.ClosingChain
public import TopologyByExample.Forcing.Definability.PureToDefinable
public import TopologyByExample.Forcing.Iteration.CS.Aleph2CC
public import TopologyByExample.Forcing.Iteration.CS.Cofinal
public import TopologyByExample.Forcing.Iteration.CS.ExtensionProperty
public import TopologyByExample.Forcing.Iteration.CS.KappaCC
public import TopologyByExample.Forcing.Iteration.CS.LimitStep
public import TopologyByExample.Forcing.Iteration.CS.Poset
public import TopologyByExample.Forcing.Iteration.CS.Proper
public import TopologyByExample.Forcing.Iteration.CS.Recursion
public import TopologyByExample.Forcing.Iteration.CS.Reflect
public import TopologyByExample.Forcing.Iteration.CS.Restrict
public import TopologyByExample.Forcing.Iteration.CS.SubmodelNames
public import TopologyByExample.Forcing.Iteration.CS.Successor
public import TopologyByExample.Forcing.Iteration.MixNames
public import TopologyByExample.Forcing.Iteration.TwoStep.CanonicalNames
public import TopologyByExample.Forcing.Iteration.TwoStep.Generic
public import TopologyByExample.Forcing.Iteration.TwoStep.Poset
public import TopologyByExample.Forcing.Iteration.TwoStep.Proper
public import TopologyByExample.Forcing.Preservation.KappaCC
public import TopologyByExample.Forcing.Proper.GenericSubmodel
public import TopologyByExample.Forcing.Proper.GenericSubmodelIso
public import TopologyByExample.Forcing.Proper.HThetaExtension
public import TopologyByExample.Forcing.Proper.HThetaTruth
public import TopologyByExample.Forcing.Proper.IsomorphicSubmodels
public import TopologyByExample.Forcing.Proper.SkolemHullFamily
public import TopologyByExample.Forcing.Sentences.Blocks

/-!
# Skolem hulls have finite character

Every element of the Skolem hull of `X ∪ B` lies in the hull of `F ∪ B` for some finite `F ⊆ X`.

This file was written by Gemini (Google's AI model) and refactored by
Antigravity (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- If `X₁ ⊆ X₂ ⊆ A`, then each finite stage of the recursion for the Skolem hull of `X₁` is
contained in the same stage for `X₂`. -/
private theorem skolemRecStep_wfRec_mono {A R X₁ X₂ : ZFSet.{u}}
    (hX₁A : X₁ ⊆ A) (hX₂A : X₂ ⊆ A) (hSub : X₁ ⊆ X₂) (n : ℕ) :
    wfRec (skolemRecStep A R (finSeqs A) (satRel A) X₁) (zfNat.{u} n) ⊆
      wfRec (skolemRecStep A R (finSeqs A) (satRel A) X₂) (zfNat.{u} n) := by
  induction n with
  | zero =>
    rw [skolemRecStep_wfRec_zero hX₁A, skolemRecStep_wfRec_zero hX₂A]
    exact hSub
  | succ n ih =>
    rw [skolemRecStep_wfRec_succ, skolemRecStep_wfRec_succ]
    intro x hx
    rcases ZFSet.mem_union.mp hx with hxY | hxS
    · exact ZFSet.mem_union.mpr (Or.inl (ih hxY))
    · obtain ⟨hxA, c, hcC, s, hsF, hRng, hWit, hMin⟩ := ZFSet.mem_sep.mp hxS
      refine ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sep.mpr ⟨hxA, c, hcC, s, hsF, ?_, hWit, hMin⟩))
      intro p hp
      obtain ⟨k, v, hpEq, hvY₁⟩ := hRng p hp
      exact ⟨k, v, hpEq, ih hvY₁⟩

/-- For two finite sequences `s₁, s₂` in `X` there is a finite sequence in `X` whose range contains
the ranges of `s₁` and `s₂`. -/
private theorem exists_finSeq_union_ran {X s₁ s₂ : ZFSet.{u}}
    (hs₁ : s₁ ∈ finSeqs X) (hs₂ : s₂ ∈ finSeqs X) :
    ∃ s ∈ finSeqs X, ran s₁ ⊆ ran s ∧ ran s₂ ⊆ ran s := by
  obtain ⟨m₁, hm₁W, hs₁F⟩ := mem_finSeqs.mp hs₁
  obtain ⟨m₂, hm₂W, hs₂F⟩ := mem_finSeqs.mp hs₂
  obtain ⟨k₁, rfl⟩ := mem_omega_iff.mp hm₁W
  obtain ⟨k₂, rfl⟩ := mem_omega_iff.mp hm₂W
  let f : Fin (k₁ + k₂) → ZFSet.{u} := fun i =>
    if h : i.val < k₁ then apply s₁ (zfNat i.val) else apply s₂ (zfNat (i.val - k₁))
  let s : ZFSet.{u} := ZFSet.range (fun i : Fin (k₁ + k₂) => ZFSet.pair (zfNat i.val) (f i))
  have hsF : ZFSet.IsFunc (zfNat.{u} (k₁ + k₂)) X s := by
    refine ⟨fun p hp => ?_, fun j hj => ?_⟩
    · obtain ⟨i, rfl⟩ := ZFSet.mem_range.mp hp
      refine ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr i.isLt, ?_⟩
      dsimp only [f]
      split_ifs with h
      · exact apply_mem_codomain hs₁F (zfNat_mem_iff.mpr h)
      · exact apply_mem_codomain hs₂F (zfNat_mem_iff.mpr (by omega))
    · obtain ⟨t, ht, rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive.mem_trans hj (zfNat_mem_omega (k₁ + k₂)))
      have htk : t < k₁ + k₂ := zfNat_mem_iff.mp hj
      refine ⟨f ⟨t, htk⟩, ZFSet.mem_range.mpr ⟨⟨t, htk⟩, rfl⟩, fun y hy => ?_⟩
      obtain ⟨i, hi⟩ := ZFSet.mem_range.mp hy
      obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hi
      have hit : i = ⟨t, htk⟩ := Fin.ext (zfNat_injective h1)
      rw [← h2, hit]
  refine ⟨s, mem_finSeqs.mpr ⟨zfNat (k₁ + k₂), zfNat_mem_omega (k₁ + k₂), hsF⟩,
    fun y hy => ?_, fun y hy => ?_⟩
  · obtain ⟨j, hjy⟩ := mem_ran.mp hy
    have hj : j ∈ zfNat.{u} k₁ := (ZFSet.pair_mem_prod.mp (hs₁F.1 hjy)).1
    obtain ⟨t, rfl⟩ := mem_omega_iff.mp
      (isOrdinal_omega.isTransitive.mem_trans hj (zfNat_mem_omega k₁))
    have htk₁ : t < k₁ := zfNat_mem_iff.mp hj
    have hyEq : y = apply s₁ (zfNat t) := (apply_eq_of_mem (isFunction_of_isFunc hs₁F) hjy).symm
    refine mem_ran.mpr ⟨zfNat t, ZFSet.mem_range.mpr ⟨⟨t, Nat.lt_add_right k₂ htk₁⟩, ?_⟩⟩
    dsimp only [f]; rw [dite_eq_left htk₁, hyEq]
  · obtain ⟨j, hjy⟩ := mem_ran.mp hy
    have hj : j ∈ zfNat.{u} k₂ := (ZFSet.pair_mem_prod.mp (hs₂F.1 hjy)).1
    obtain ⟨t, rfl⟩ := mem_omega_iff.mp
      (isOrdinal_omega.isTransitive.mem_trans hj (zfNat_mem_omega k₂))
    have htk₂ : t < k₂ := zfNat_mem_iff.mp hj
    have hyEq : y = apply s₂ (zfNat t) := (apply_eq_of_mem (isFunction_of_isFunc hs₂F) hjy).symm
    refine mem_ran.mpr
      ⟨zfNat (k₁ + t), ZFSet.mem_range.mpr ⟨⟨k₁ + t, Nat.add_lt_add_left htk₂ k₁⟩, ?_⟩⟩
    dsimp only [f]
    have hnot : ¬ (k₁ + t < k₁) := by omega
    rw [dite_eq_right hnot, Nat.add_sub_cancel_left, hyEq]

/-- Every element of `skolemHull A R (X ∪ B)` belongs to `skolemHull A R (ran s ∪ B)` for some
finite sequence `s ∈ finSeqs X`. -/
theorem skolemHull_finite_char {A R X B : ZFSet.{u}} (hXA : X ⊆ A) (hBA : B ⊆ A) :
    ∀ x ∈ skolemHull A R (X ∪ B),
      ∃ s ∈ finSeqs X, x ∈ skolemHull A R (ran s ∪ B) := by
  have hStage : ∀ n : ℕ,
      ∀ x ∈ wfRec (skolemRecStep A R (finSeqs A) (satRel A) (X ∪ B)) (zfNat.{u} n),
      ∃ s ∈ finSeqs X,
        x ∈ wfRec (skolemRecStep A R (finSeqs A) (satRel A) (ran s ∪ B)) (zfNat.{u} n) := by
    intro n; induction n with
    | zero =>
      intro x hx
      have hXBA : X ∪ B ⊆ A := fun z hz =>
        (ZFSet.mem_union.mp hz).elim (fun h => hXA h) (fun h => hBA h)
      rw [skolemRecStep_wfRec_zero hXBA] at hx
      rcases ZFSet.mem_union.mp hx with hxX | hxB
      · let s : ZFSet.{u} := {ZFSet.pair ∅ x}
        have hsF : ZFSet.IsFunc (zfNat.{u} 1) X s := by
          refine ⟨fun p hp => ?_, fun j hj => ?_⟩
          · rw [ZFSet.mem_singleton] at hp; subst hp
            exact ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr Nat.zero_lt_one, hxX⟩
          · obtain ⟨t, rfl⟩ := mem_omega_iff.mp
              (isOrdinal_omega.isTransitive.mem_trans hj (zfNat_mem_omega 1))
            have ht0 : t = 0 := Nat.lt_one_iff.mp (zfNat_mem_iff.mp hj)
            subst ht0
            refine ⟨x, ZFSet.mem_singleton.mpr rfl, fun y hy =>
              (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hy)).2⟩
        have hsIn : s ∈ finSeqs X := mem_finSeqs.mpr ⟨zfNat 1, zfNat_mem_omega 1, hsF⟩
        have hSubA : ran s ∪ B ⊆ A := fun z hz => by
          rcases ZFSet.mem_union.mp hz with hz1 | hz2
          · obtain ⟨j, hjz⟩ := mem_ran.mp hz1
            exact hXA (ZFSet.pair_mem_prod.mp (hsF.1 hjz)).2
          · exact hBA hz2
        refine ⟨s, hsIn, ?_⟩
        rw [skolemRecStep_wfRec_zero hSubA]
        exact ZFSet.mem_union.mpr (Or.inl (mem_ran.mpr ⟨∅, ZFSet.mem_singleton.mpr rfl⟩))
      · have hs0 : (∅ : ZFSet.{u}) ∈ finSeqs X :=
          mem_finSeqs.mpr ⟨∅, ZFSet.omega_zero,
            ⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ h => (ZFSet.notMem_empty _ h).elim⟩⟩
        have hSubA : ran (∅ : ZFSet.{u}) ∪ B ⊆ A := fun z hz => by
          rcases ZFSet.mem_union.mp hz with hz1 | hz2
          · obtain ⟨j, hjz⟩ := mem_ran.mp hz1; exact (ZFSet.notMem_empty _ hjz).elim
          · exact hBA hz2
        refine ⟨∅, hs0, ?_⟩
        rw [skolemRecStep_wfRec_zero hSubA]
        exact ZFSet.mem_union.mpr (Or.inr hxB)
    | succ n ih =>
      intro x hx
      rw [skolemRecStep_wfRec_succ] at hx
      rcases ZFSet.mem_union.mp hx with hxPrev | hxNew
      · obtain ⟨s, hsIn, hxs⟩ := ih x hxPrev
        refine ⟨s, hsIn, ?_⟩
        rw [skolemRecStep_wfRec_succ]
        exact ZFSet.mem_union.mpr (Or.inl hxs)
      · obtain ⟨hxA, c, hcC, t, htF, htRng, hWit, hMin⟩ := ZFSet.mem_sep.mp hxNew
        obtain ⟨m, hmW, htFunc⟩ := mem_finSeqs.mp htF
        obtain ⟨k, rfl⟩ := mem_omega_iff.mp hmW
        -- Collect finite sequences `s_j ∈ finSeqs X` for all `j < k` into one `s ∈ finSeqs X`.
        have hMerge : ∀ r ≤ k, ∃ s ∈ finSeqs X, ∀ j < r,
            apply t (zfNat.{u} j) ∈
              wfRec (skolemRecStep A R (finSeqs A) (satRel A) (ran s ∪ B)) (zfNat.{u} n) := by
          intro r; induction r with
          | zero =>
            intro _
            refine ⟨∅, mem_finSeqs.mpr ⟨∅, ZFSet.omega_zero,
              ⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ h => (ZFSet.notMem_empty _ h).elim⟩⟩,
              fun _ h => (Nat.not_lt_zero _ h).elim⟩
          | succ r ihR =>
            intro hrk
            obtain ⟨s₁, hs₁In, hs₁All⟩ := ihR (Nat.le_of_lt hrk)
            have hrMem : ZFSet.pair (zfNat.{u} r) (apply t (zfNat.{u} r)) ∈ t :=
              pair_apply_mem (isFunction_of_isFunc htFunc)
                ((dom_eq_of_isFunc htFunc).symm ▸ zfNat_mem_iff.mpr hrk)
            obtain ⟨_, _, hpEq, hrIn⟩ := htRng _ hrMem
            have hrEq : apply t (zfNat.{u} r) ∈
                wfRec (skolemRecStep A R (finSeqs A) (satRel A) (X ∪ B)) (zfNat.{u} n) :=
              (ZFSet.pair_inj.mp hpEq).2 ▸ hrIn
            obtain ⟨s₂, hs₂In, hs₂Mem⟩ := ih _ hrEq
            obtain ⟨s, hsIn, hSub1, hSub2⟩ := exists_finSeq_union_ran hs₁In hs₂In
            have hRanSubA : ∀ u ∈ finSeqs X, ran u ∪ B ⊆ A := fun u hu z hz => by
              rcases ZFSet.mem_union.mp hz with hz1 | hz2
              · obtain ⟨_, _, huF⟩ := mem_finSeqs.mp hu
                obtain ⟨_, hju⟩ := mem_ran.mp hz1
                exact hXA (ZFSet.pair_mem_prod.mp (huF.1 hju)).2
              · exact hBA hz2
            refine ⟨s, hsIn, fun j hj => ?_⟩
            rcases Nat.eq_or_lt_of_le (Nat.lt_succ_iff.mp hj) with rfl | hjr
            · exact skolemRecStep_wfRec_mono (hRanSubA s₂ hs₂In) (hRanSubA s hsIn)
                (fun z hz => (ZFSet.mem_union.mp hz).elim
                  (fun h => ZFSet.mem_union.mpr (Or.inl (hSub2 h)))
                  (fun h => ZFSet.mem_union.mpr (Or.inr h))) n hs₂Mem
            · exact skolemRecStep_wfRec_mono (hRanSubA s₁ hs₁In) (hRanSubA s hsIn)
                (fun z hz => (ZFSet.mem_union.mp hz).elim
                  (fun h => ZFSet.mem_union.mpr (Or.inl (hSub1 h)))
                  (fun h => ZFSet.mem_union.mpr (Or.inr h))) n (hs₁All j hjr)
        obtain ⟨s, hsIn, hsAll⟩ := hMerge k le_rfl
        refine ⟨s, hsIn, ?_⟩
        rw [skolemRecStep_wfRec_succ]
        refine ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sep.mpr
          ⟨hxA, c, hcC, t, htF, fun p hp => ?_, hWit, hMin⟩))
        obtain ⟨j, hj, v, _, rfl⟩ := ZFSet.mem_prod.mp (htFunc.1 hp)
        obtain ⟨r, rfl⟩ := mem_omega_iff.mp
          (isOrdinal_omega.isTransitive.mem_trans hj (zfNat_mem_omega k))
        have hrk : r < k := zfNat_mem_iff.mp hj
        have hvEq : v = apply t (zfNat r) := (apply_eq_of_mem (isFunction_of_isFunc htFunc) hp).symm
        exact ⟨zfNat r, v, rfl, hvEq ▸ hsAll r hrk⟩
  intro x hx
  obtain ⟨n, hxn⟩ := skolemHull_mem_iff.mp hx
  obtain ⟨s, hsIn, hxs⟩ := hStage n x hxn
  exact ⟨s, hsIn, skolemHull_mem_iff.mpr ⟨n, hxs⟩⟩

end

end TopologyByExample.Forcing
