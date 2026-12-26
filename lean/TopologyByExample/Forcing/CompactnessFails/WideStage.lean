/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactnessFails.WideOrder

/-!
# The iterands of a finite support iteration of large posets

At the stage `α` of an iteration in the sense of `TopologyByExample.Forcing.Frame`, a generic filter
for the earlier part evaluates the name of the iterand to a relation on `W`. If the name is good,
then this relation is a preorder with largest element `∅`, and `Frame.stagePoset` is the
corresponding poset of the extension.

The definitions and proofs are adapted from `TopologyByExample.Forcing.Iteration.FiniteSupport`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

namespace Frame

section

variable {M : Set ZFSet.{u}} [TransitiveModel M] (I : Frame M)

/-- Evaluation of a nice binary relation name `F ∈ I.names` by a generic set `GSet`. -/
def eval (F GSet : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z => ∃ t ∈ apply F z, t ∈ GSet) (ZFSet.prod I.W I.W)

theorem mem_eval {F GSet ξ η : ZFSet.{u}} :
    ZFSet.pair ξ η ∈ I.eval F GSet ↔
      ξ ∈ I.W ∧ η ∈ I.W ∧ ∃ t ∈ apply F (ZFSet.pair ξ η), t ∈ GSet := by
  simp only [eval, ZFSet.mem_sep, ZFSet.pair_mem_prod, and_assoc]

/-- `I.eval F GSet` belongs to any transitive extension `N ⊇ M` containing `GSet`. -/
theorem eval_mem_ext {N : Set ZFSet.{u}} [TransitiveModel N]
    (hSub : M ⊆ N) {F GSet : ZFSet.{u}} (hFN : F ∈ I.names) (hGM : GSet ∈ N) :
    I.eval F GSet ∈ N := by
  have hω1M : I.W ∈ M := I.W_mem
  have hω1N : I.W ∈ N := hSub hω1M
  have hFM : F ∈ M := TransitiveModel.trans I.names_mem hFN
  have hFFunc := ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem hω1M hω1M)
    (cntSubsetsIn_mem (I.conds_mem I.L_mem))).mp hFN).2
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ S ∈ ran (ρ 1), ZFSet.pair (ρ 0) S ∈ ρ 1 ∧ ∃ t ∈ S, t ∈ ρ 2) :=
    PureDelta0.bex_ran 1 ((PureDelta0.pair_mem 1 0 2).and
      (PureDelta0.bex 0 (PureDelta0.mem 0 4)))
  have hD1 := hRaw.toDefinable1 (M := N) [F, GSet] (fun z hz => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl
    · exact hSub hFM
    · exact hGM)
  have hEq : I.eval F GSet = ZFSet.sep (fun z =>
      ∃ S ∈ ran F, ZFSet.pair z S ∈ F ∧ ∃ t ∈ S, t ∈ GSet)
      (ZFSet.prod I.W I.W) := by
    ext z; simp only [eval, ZFSet.mem_sep]
    refine and_congr_right fun hz => ?_
    have hFapp := pair_apply_mem (isFunction_of_isFunc hFFunc)
      ((dom_eq_of_isFunc hFFunc).symm ▸ hz)
    exact ⟨fun ⟨t, htF, htG⟩ => ⟨apply F z, mem_ran.mpr ⟨_, hFapp⟩, hFapp, t, htF, htG⟩,
      fun ⟨S, _, hzS, t, htS, htG⟩ =>
        ⟨t, ((isFunction_of_isFunc hFFunc).2 z S _ hzS hFapp) ▸ htS, htG⟩⟩
  rw [hEq]
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, envOfList,
      List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hω1N hω1N)

end

section CTM

variable {M : CTM.{u}} (I : Frame M.carrier)

/-- Semantic characterization of `FSNameMem` over a CTM `M` at stage `α ≤ L`. -/
theorem nameMem_iff_forall_generic {book α F p ξ η : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc I.L (I.names) book)
    (hα : α ∈ insert I.L I.L)
    (hFN : F ∈ I.names) (hp : p ∈ I.conds α)
    (hξ : ξ ∈ I.W) (hη : η ∈ I.W) :
    FSNameMem (I.conds α) (I.le book α) F p ξ η ↔
      ∀ K : Set ZFSet.{u}, IsGeneric (I.poset book hBookM hBookFunc α hα) K →
        p ∈ K →
        ZFSet.pair ξ η ∈ I.eval F
          (genericSet (I.poset book hBookM hBookFunc α hα) K) := by
  let Pα := I.poset book hBookM hBookFunc α hα
  have hFM : F ∈ M.carrier := TransitiveModel.trans I.names_mem hFN
  have hFFunc := ((TransitiveModel.mem_funsIn
    (TransitiveModel.prod_mem I.W_mem I.W_mem)
    (cntSubsetsIn_mem (I.conds_mem I.L_mem))).mp hFN).2
  have hSM : apply F (ZFSet.pair ξ η) ∈ M.carrier :=
    TransitiveModel.trans (cntSubsetsIn_mem (I.conds_mem I.L_mem))
      (ZFSet.pair_mem_prod.mp (hFFunc.1 (pair_apply_mem (isFunction_of_isFunc hFFunc)
        ((dom_eq_of_isFunc hFFunc).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩)))).2
  constructor
  · intro hMem K hK hpK
    let S := apply F (ZFSet.pair ξ η)
    let D := ZFSet.sep (fun r =>
        (∃ t ∈ S, t ∈ Pα.P ∧ ZFSet.pair r t ∈ Pα.le) ∨
        (∀ u ∈ Pα.P, ¬ (ZFSet.pair u r ∈ Pα.le ∧ ZFSet.pair u p ∈ Pα.le))) Pα.P
    have hDM : D ∈ M.carrier := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          (∃ t ∈ ρ 1, t ∈ ρ 2 ∧ ZFSet.pair (ρ 0) t ∈ ρ 3) ∨
          (∀ u ∈ ρ 2, ¬ (ZFSet.pair u (ρ 0) ∈ ρ 3 ∧ ZFSet.pair u (ρ 4) ∈ ρ 3))) :=
        (PureDelta0.bex 1 ((PureDelta0.mem 0 3).and (PureDelta0.pair_mem 1 0 4))).or
        (PureDelta0.ball 2 (((PureDelta0.pair_mem 0 1 4).and (PureDelta0.pair_mem 0 5 4)).not))
      have hD1 := hRaw.toDefinable1 (M := M.carrier) [S, Pα.P, Pα.le, p] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        · exact hSM
        · exact Pα.P_mem
        · exact Pα.le_mem
        · exact TransitiveModel.trans Pα.P_mem hp)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) Pα.P_mem
    have hDDense : Pα.IsDense D := by
      intro w hw
      by_cases hComp : ∃ u ∈ Pα.P, ZFSet.pair u w ∈ Pα.le ∧ ZFSet.pair u p ∈ Pα.le
      · obtain ⟨u, huP, huw, hup⟩ := hComp
        obtain ⟨r, hrP, hru, t, htS, htP, hrt⟩ := hMem u huP hup
        exact ⟨r, ZFSet.mem_sep.mpr ⟨hrP, Or.inl ⟨t, htS, htP, hrt⟩⟩, Pα.le_trans hru huw⟩
      · exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, Or.inr fun u hu ⟨h1, h2⟩ => hComp ⟨u, hu, h1, h2⟩⟩,
          Pα.le_refl w hw⟩
    obtain ⟨r, hrK, hrD⟩ := hK.meets_dense D hDM hDDense
    rcases (ZFSet.mem_sep.mp hrD).2 with ⟨t, htS, htP, hrt⟩ | hIncomp
    · exact I.mem_eval.mpr ⟨hξ, hη, t, htS,
        (mem_genericSet hK.toIsFilter.subset).mpr (hK.toIsFilter.upward hrK htP hrt)⟩
    · obtain ⟨u, huK, hur, hup⟩ := hK.toIsFilter.directed hrK hpK
      exact (hIncomp u (hK.toIsFilter.subset huK) ⟨hur, hup⟩).elim
  · intro hAll q hqP hqp
    obtain ⟨K, hK, hqK⟩ := exists_generic M Pα hqP
    have hpK : p ∈ K := hK.toIsFilter.upward hqK hp hqp
    obtain ⟨_, _, t, htS, htG⟩ := I.mem_eval.mp (hAll K hK hpK)
    have htK : t ∈ K := (mem_genericSet hK.toIsFilter.subset).mp htG
    obtain ⟨r, hrK, hrq, hrt⟩ := hK.toIsFilter.directed hqK htK
    exact ⟨r, hK.toIsFilter.subset hrK, hrq, t, htS, hK.toIsFilter.subset htK, hrt⟩


/-- When `FSIsPreorder` holds for `F` at stage `α`, evaluating `F` by any `M`-generic filter `K`
on `P_α` produces a `ForcingPoset (M.extend P_α hK).carrier` on `(ω₁^M, eval, ∅)`. -/
def stagePoset {book α F : ZFSet.{u}} (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc I.L (I.names) book)
    (hα : α ∈ insert I.L I.L)
    (hFN : F ∈ I.names)
    (hPre : I.Good α (I.le book α) F)
    {K : Set ZFSet.{u}} (hK : IsGeneric (I.poset book hBookM hBookFunc α hα) K) :
    ForcingPoset (M.extend (I.poset book hBookM hBookFunc α hα) hK).carrier where
  P := I.W
  le := I.eval F
    (genericSet (I.poset book hBookM hBookFunc α hα) K)
  one := ∅
  P_mem := subset_genericExtension _ hK.toIsFilter.one_mem I.W_mem
  le_mem := I.eval_mem_ext
    (N := (M.extend (I.poset book hBookM hBookFunc α hα) hK).carrier)
    (fun _ hx => subset_genericExtension _ hK.toIsFilter.one_mem hx) hFN
    (genericSet_mem_genericExtension _ hK.toIsFilter)
  one_mem := TransitiveModel.empty_mem _
  one_mem_P := I.zero
  le_subset := ZFSet.sep_subset
  le_refl := fun ξ hξ =>
    (I.nameMem_iff_forall_generic hBookM hBookFunc hα hFN
      (I.poset book hBookM hBookFunc α hα).one_mem_P hξ hξ).mp
      (hPre.1 ξ hξ) K hK hK.toIsFilter.one_mem
  le_trans := fun ξ η ζ h1 h2 => by
    let Pα := I.poset book hBookM hBookFunc α hα
    obtain ⟨hξ, hη, t₁, ht₁F, ht₁G⟩ := I.mem_eval.mp h1
    obtain ⟨_, hζ, t₂, ht₂F, ht₂G⟩ := I.mem_eval.mp h2
    have ht₁K : t₁ ∈ K := (mem_genericSet hK.toIsFilter.subset).mp ht₁G
    have ht₂K : t₂ ∈ K := (mem_genericSet hK.toIsFilter.subset).mp ht₂G
    obtain ⟨p, hpK, hpt₁, hpt₂⟩ := hK.toIsFilter.directed ht₁K ht₂K
    have hpP : p ∈ I.conds α := hK.toIsFilter.subset hpK
    have hMem1 : FSNameMem (I.conds α) (I.le book α) F p ξ η :=
      fun q hqP hqp => ⟨q, hqP, Pα.le_refl q hqP, t₁, ht₁F, hK.toIsFilter.subset ht₁K,
        Pα.le_trans hqp hpt₁⟩
    have hMem2 : FSNameMem (I.conds α) (I.le book α) F p η ζ :=
      fun q hqP hqp => ⟨q, hqP, Pα.le_refl q hqP, t₂, ht₂F, hK.toIsFilter.subset ht₂K,
        Pα.le_trans hqp hpt₂⟩
    exact (I.nameMem_iff_forall_generic hBookM hBookFunc hα hFN hpP hξ hζ).mp
      (hPre.2.2 p hpP ξ hξ η hη ζ hζ hMem1 hMem2) K hK hpK
  le_one := fun ξ hξ =>
    (I.nameMem_iff_forall_generic hBookM hBookFunc hα hFN
      (I.poset book hBookM hBookFunc α hα).one_mem_P hξ
      I.zero).mp
      (hPre.2.1 ξ hξ) K hK hK.toIsFilter.one_mem

/-- Characterization of `FSIsPreorder`: holds iff every generic evaluation `fsEvalRel F K` is a
preorder on `ω₁^M` with top element `∅`. -/
theorem iter_isPreorder_iff {book α F : ZFSet.{u}} (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc I.L (I.names) book)
    (hα : α ∈ insert I.L I.L)
    (hFN : F ∈ I.names) :
    I.Good α (I.le book α) F ↔
      ∀ K : Set ZFSet.{u}, IsGeneric (I.poset book hBookM hBookFunc α hα) K →
        let R := I.eval F
          (genericSet (I.poset book hBookM hBookFunc α hα) K)
        (∀ ξ ∈ I.W, ZFSet.pair ξ ξ ∈ R) ∧
        (∀ ξ ∈ I.W, ZFSet.pair ξ ∅ ∈ R) ∧
        (∀ ξ η ζ, ZFSet.pair ξ η ∈ R → ZFSet.pair η ζ ∈ R → ZFSet.pair ξ ζ ∈ R) := by
  let Pα := I.poset book hBookM hBookFunc α hα
  have h01 : (∅ : ZFSet.{u}) ∈ I.W := I.zero
  constructor
  · intro hPre K hK
    let Q := I.stagePoset hBookM hBookFunc hα hFN hPre hK
    exact ⟨Q.le_refl, Q.le_one, fun _ _ _ h1 h2 => Q.le_trans h1 h2⟩
  · intro hAll
    refine ⟨fun ξ hξ => (I.nameMem_iff_forall_generic hBookM hBookFunc hα hFN Pα.one_mem_P
        hξ hξ).mpr fun K hK _ => (hAll K hK).1 ξ hξ,
      fun ξ hξ => (I.nameMem_iff_forall_generic hBookM hBookFunc hα hFN Pα.one_mem_P
        hξ h01).mpr fun K hK _ => (hAll K hK).2.1 ξ hξ,
      fun p hpP ξ hξ η hη ζ hζ h1 h2 =>
        (I.nameMem_iff_forall_generic hBookM hBookFunc hα hFN hpP hξ hζ).mpr fun K hK hpK =>
          (hAll K hK).2.2 ξ η ζ
            ((I.nameMem_iff_forall_generic hBookM hBookFunc hα hFN hpP hξ hη).mp h1 K hK hpK)
            ((I.nameMem_iff_forall_generic hBookM hBookFunc hα hFN hpP hη hζ).mp h2 K hK hpK)⟩

end CTM

end Frame

end TopologyByExample.Forcing
