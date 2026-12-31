/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CompleteDivergenceNames
public import TopologyByExample.Forcing.Iteration.Iterand.Names
public import TopologyByExample.Forcing.Iteration.UniformForces
public import TopologyByExample.Forcing.PPoint.Basic
import TopologyByExample.Forcing.Iteration.FiniteSupport.SouslinTree
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Bookkeeping with orders computed in the intermediate models

A stage of A. Dow's *Compact C-closed spaces need not be sequential* can depend on both
a ground-model schedule and the generic filter for the preceding stages. We construct
the finite-support bookkeeping function for an arbitrary formula of this form.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.Dow.Iteration

open TopologyByExample.Forcing TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {c α F : ZFSet.{u}}
  {Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}

private def m : ℕ → ℕ
  | 0 => 0
  | 1 => 2
  | 2 => 3
  | 3 => 4
  | _ => 6

private def agree (Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop)
    (T : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  ∀ z ∈ ρ 4, (∃ A ∈ T, ZFSet.pair z A ∈ ρ 0 ∧ ∃ p ∈ A, p ∈ ρ 1) ↔
    Φ T (envCons z ρ ∘ m)

private theorem formula (hΦ : PureFormula Φ) : PureFormula (agree Φ) := by
  have hHit := PureFormula.ex ((PureDelta0.pair_mem.{u} 1 0 2).and
    (PureDelta0.bex 0 (PureDelta0.mem 0 4))).toPureFormula
  exact PureFormula.ball 4 (hHit.iff (hΦ.reindex m))

private def args (a s b d e f : ZFSet.{u}) : ℕ → ZFSet.{u}
  | 0 => a
  | 1 => s
  | 2 => b
  | 3 => d
  | 4 => e
  | _ => f

private def Admits (V : Set ZFSet.{u}) [TransitiveModel V] (φ : ZFFormula)
    (c α le F : ZFSet.{u}) : Prop :=
  ∃ P ∈ V, P = dom le ∧ ∃ s ∈ V, s = gDot P ∅ ∧
    ∃ b ∈ V, b = check ∅ α ∧ ∃ a ∈ V, a = check ∅ F ∧
      UniformForces V P le φ ∅ (args a s b (check ∅ c) (check ∅ (grid V)) (check ∅ ∅))

private theorem definable (hc : c ∈ V) (φ : ZFFormula) :
    Definable3 V (Admits V φ c) := by
  have h0 := empty_mem V
  have hx : grid V ∈ V := prod_mem aleph1In_mem aleph1In_mem
  have hf := DefinablePred.uniformForces (M := V) φ 7 9 0
    (fun | 0 => 4 | 1 => 6 | 2 => 5 | 3 => 1 | 4 => 2 | _ => 3)
  have hu : DefinablePred V fun ρ ↦ UniformForces V (ρ 3) (ρ 5) φ ∅
      (args (ρ 0) (ρ 2) (ρ 1) (check ∅ c) (check ∅ (grid V)) (check ∅ ∅)) := by
    refine ((((hf.spec h0).spec (check_mem h0 hc)).spec (check_mem h0 hx)).spec
      (check_mem h0 h0)).of_iff fun ρ _ ↦ ?_
    apply iff_of_eq
    congr 1
    funext i
    rcases i with _ | _ | _ | _ | _ | i <;> rfl
  have hP := (Delta0Pred.isDom (trans (M := V)) nonempty 2 0).toDefinable
  have hg := Iterand.definable_gDot (M := V)
  have hb := (definable2_check h0).reindex (fun | 0 => 3 | _ => 0)
  have ha := (definable2_check h0).reindex (fun | 0 => 6 | _ => 0)
  exact (DefinablePred.ex (hP.and (DefinablePred.ex (hg.and
    (DefinablePred.ex (hb.and (DefinablePred.ex (ha.and hu)))))))).of_iff fun _ _ ↦ Iff.rfl


private def Represents (φ : ZFFormula) (Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop) :=
  ∀ T, IsTransitiveClass T → ∀ ρ, (∀ i, ρ i ∈ T) → (Realize T φ ρ ↔ agree Φ T ρ)

private theorem eval {φ : ZFFormula} (hφ : Represents φ Φ) (P : ForcingPoset M.carrier)
    (hc : c ∈ M.carrier) (ha : α ∈ M.carrier) (hf : F ∈ fsNicePreorders M.carrier)
    {K : Set ZFSet.{u}} (hK : IsGeneric P K) :
    Realize (M.extend P hK).carrier φ (args F (genericSet P K) α c (grid M.carrier) ∅) ↔
      ∀ z ∈ grid M.carrier, (∃ p ∈ apply F z, p ∈ K) ↔
        Φ (M.extend P hK).carrier (query z (genericSet P K) α c) := by
  have hx : grid M.carrier ∈ M.carrier := prod_mem aleph1In_mem aleph1In_mem
  have hd := fsDomain_mem (M := M.carrier) aleph2In_mem
  obtain ⟨hF, hFf⟩ := (mem_funsIn hx (cntSubsetsIn_mem hd)).mp hf
  have hsub := subset_genericExtension P hK.one_mem
  have hg : genericSet P K ∈ (M.extend P hK).carrier :=
    ⟨_, gDot_mem P, isName_gDot P.one_mem_P, val_gDot hK.toIsFilter⟩
  rw [hφ _ (M.extend P hK).model.trans _ (by
    rintro (_ | _ | _ | _ | _ | i)
    exacts [hsub hF, hg, hsub ha, hsub hc, hsub hx, hsub (empty_mem _)])]
  refine forall_congr' fun z ↦ imp_congr_right fun hz ↦ ?_
  have he : envCons z (args F (genericSet P K) α c (grid M.carrier) ∅) ∘ m =
      query z (genericSet P K) α c := by
    funext i
    rcases i with _ | _ | _ | _ | i <;> rfl
  rw [he]
  refine iff_congr ?_ Iff.rfl
  have hi := isFunction_of_isFunc hFf
  constructor
  · rintro ⟨A, -, hA, p, hp, hk⟩
    exact ⟨p, (apply_eq_of_mem hi hA).symm ▸ hp, (mem_genericSet hK.subset).mp hk⟩
  · rintro ⟨p, hp, hk⟩
    exact ⟨apply F z, hsub (apply_mem hF (trans hx hz)), pair_apply_mem hi
      ((dom_eq_of_isFunc hFf).symm ▸ hz), p, hp, (mem_genericSet hK.subset).mpr hk⟩

private theorem admits_iff {φ : ZFFormula} (hφ : Represents φ Φ) (B : Book M)
    (hα : α ∈ aleph2In M.carrier) (hc : c ∈ M.carrier) (hf : F ∈ fsNicePreorders M.carrier) :
    Admits M.carrier φ c α (fsIterLe M.carrier B.f α) F ↔
      ∀ K (hK : IsGeneric (B.poset (B.index_lt hα)) K), ∀ z ∈ grid M.carrier,
        (∃ p ∈ apply F z, p ∈ K) ↔
          Φ (M.extend _ hK).carrier (query z (genericSet (B.poset (B.index_lt hα)) K) α c) := by
  let hi := B.index_lt hα
  let P := B.poset hi
  let ρ := args (check P.one F) (gDot P.P P.one) (check P.one α) (check P.one c)
    (check P.one (grid M.carrier)) (check P.one ∅)
  have ha := B.index_mem hi
  have hF := trans fsNicePreorders_mem hf
  have hx : grid M.carrier ∈ M.carrier := prod_mem aleph1In_mem aleph1In_mem
  have hd : dom P.le = P.P := by
    ext p
    rw [mem_dom]
    exact ⟨fun ⟨q, h⟩ ↦ (ZFSet.pair_mem_prod.mp (P.le_subset h)).1,
      fun h ↦ ⟨p, P.le_refl p h⟩⟩
  have hm : ∀ i, ρ i ∈ M.carrier := by
    rintro (_ | _ | _ | _ | _ | i)
    exacts [check_mem P.one_mem hF, gDot_mem P, check_mem P.one_mem ha, check_mem P.one_mem hc,
      check_mem P.one_mem hx, check_mem P.one_mem (empty_mem _)]
  have hn : ∀ i, IsName P.P (ρ i) := by
    rintro (_ | _ | _ | _ | _ | i)
    all_goals first | exact isName_gDot P.one_mem_P | exact isName_check P.one_mem_P _
  have hu : Admits M.carrier φ c α P.le F ↔ UniformForces M.carrier P.P P.le φ P.one ρ := by
    unfold Admits
    rw [hd]
    constructor
    · rintro ⟨_, -, rfl, _, -, rfl, _, -, rfl, _, -, rfl, h⟩
      exact h
    · exact fun h ↦ ⟨_, P.P_mem, rfl, _, gDot_mem P, rfl, _, check_mem P.one_mem ha,
        rfl, _, check_mem P.one_mem hF, rfl, h⟩
  refine hu.trans ((uniformForces_iff_forces P φ P.one_mem hm).trans
    ((forces_iff_forall_generic M P φ P.one_mem_P hm hn).trans ?_))
  refine forall_congr' fun K ↦ forall_congr' fun hK ↦ ?_
  have he : val K ∘ ρ = args F (genericSet P K) α c (grid M.carrier) ∅ := by
    funext i
    rcases i with _ | _ | _ | _ | _ | i
    all_goals first | exact val_gDot hK.toIsFilter | exact val_check hK.one_mem _
  rw [he]
  exact ⟨fun h ↦ (eval hφ P hc ha hf hK).mp (h hK.one_mem),
    fun h _ ↦ (eval hφ P hc ha hf hK).mpr h⟩


private theorem total {A B C w : ZFSet.{u}} (ha : A ∈ V) (hb : B ∈ V) (hc : C ∈ V)
    (hw : w ∈ C) {E : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (he : Definable3 V E) :
    ∃ D, Definable3 V D ∧ (∀ x ∈ V, ∀ y ∈ V, ∃! z, z ∈ C ∧ D x y z) ∧
      ∀ x ∈ A, ∀ y ∈ B, (∃ z ∈ C, E x y z) → ∀ z, D x y z → E x y z := by
  classical
  obtain ⟨R, hr, hs, hu, hm⟩ := exists_definable_pair_selector ha hb hc he
  let D (x y z : ZFSet.{u}) := R x y z ∨ (¬∃ t ∈ C, R x y t) ∧ z = w
  have hwv := trans hc hw
  refine ⟨D, by unfold D; zfdef [hr], ?_, ?_⟩
  · intro x _ y _
    by_cases h : ∃ t ∈ C, R x y t
    · obtain ⟨z, hz, hrz⟩ := h
      refine ⟨z, ⟨hz, Or.inl hrz⟩, ?_⟩
      rintro t ⟨_, ht | ⟨hn, _⟩⟩
      · exact hu _ _ _ _ ht hrz
      · exact (hn ⟨z, hz, hrz⟩).elim
    · refine ⟨w, ⟨hw, Or.inr ⟨h, rfl⟩⟩, ?_⟩
      rintro t ⟨ht, hr' | ⟨_, rfl⟩⟩
      · exact (h ⟨t, ht, hr'⟩).elim
      · rfl
  · rintro x hx y hy h z (hr' | ⟨hn, _⟩)
    · exact hs _ _ _ hr'
    · exact (hn (hm _ hx _ hy h)).elim

/-- One finite-support book interprets the specified order formula on pairs of
countable ordinals at each stage, uniformly in the preceding generic filter. -/
theorem exists_book (hGCH : GCHIn M.carrier) (hc : c ∈ M.carrier) (hΦ : PureFormula Φ) :
    ∃ B : Book M, ∀ α (hα : α ∈ aleph2In M.carrier),
      ∀ K (hK : IsGeneric (B.poset (B.index_lt hα)) K), ∀ z ∈ grid M.carrier,
        z ∈ B.rel hα K ↔
          Φ (M.extend _ hK).carrier (query z (genericSet (B.poset (B.index_lt hα)) K) α c) := by
  obtain ⟨φ, hφ⟩ := formula hΦ
  obtain ⟨_, -, hf, -⟩ := exists_fsBookkeeping_of_gch hGCH
  have h0 : (∅ : ZFSet.{u}) ∈ aleph2In M.carrier := omega_subset_alephNatIn 2 ZFSet.omega_zero
  have hd := fsDomain_mem (M := M.carrier) aleph2In_mem
  have hdd := prod_mem hd hd
  obtain ⟨D, hh, hu, hm⟩ := total aleph2In_mem (powersetIn_mem hdd) fsNicePreorders_mem
    (apply_mem_codomain hf h0) (definable hc φ)
  obtain ⟨book, hb, hbook, hD⟩ := exists_dynamic_fsBook hh hu
  let B : Book M := ⟨book, hb, hbook⟩
  refine ⟨B, ?_⟩
  intro α hα K hK z hz
  let hi := B.index_lt hα
  let P := B.poset hi
  have hs := Book.domain_mono B.index_top hi (B.index_subset hi)
  have hl : P.le ⊆ ZFSet.prod (fsDomain M.carrier (aleph2In M.carrier))
      (fsDomain M.carrier (aleph2In M.carrier)) := by
    intro x hx
    obtain ⟨p, hp, q, hq, rfl⟩ := ZFSet.mem_prod.mp (P.le_subset hx)
    exact ZFSet.pair_mem_prod.mpr ⟨hs hp, hs hq⟩
  obtain ⟨F, hF, he⟩ := nice B hα hc hΦ
  have hw := hm α hα P.le ((mem_powersetIn hdd).mpr ⟨P.le_mem, hl⟩)
    ⟨F, hF, (admits_iff hφ B hα hc hF).mpr he⟩ _ (hD α hα)
  refine Iff.trans ?_ ((admits_iff hφ B hα hc (B.name_mem hα)).mp hw K hK z hz)
  rw [Book.rel_standard, fsEvalRel, ZFSet.mem_sep, and_iff_right hz]
  exact exists_congr fun _ ↦ and_congr_right fun _ ↦ mem_genericSet hK.subset

end TopologyByExample.OpenProblems.Resolved.Dow.Iteration
