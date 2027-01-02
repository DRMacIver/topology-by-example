/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.BaireTransferLift
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.BModelsCriterion
import TopologyByExample.Forcing.FormulaMeta.Lib
import TopologyByExample.Forcing.FormulaMeta.Tactic
import TopologyByExample.Forcing.Capture.Frame.Formula.Membership
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Decisions for the quotient as a first-order statement

A table of digits on the poset `Q` gives a table on the layered order over `Q` and on its
quotients. The statement that a condition of the quotient decides whether the real read by a
filter belongs to a set of the intermediate model is first order in the final model.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.Hechler

open TransitiveModel TreePoset Book Elementary UniversalBaire

/-- The filter `K` meets the dense sets of `N` in the quotient of `P` by the generic set `g`, which
is described by the set `S` of reductions. -/
@[expose] def QuotientMeets (g S P R N K : ZFSet.{u}) : Prop :=
  (∀ p ∈ K, ∀ q ∈ N, (∃ r ∈ g, ZFSet.pair r p ∈ S) → ZFSet.pair p q ∈ R → q ∈ K) ∧
    ∀ p ∈ K, p ∈ N → ∀ E ∈ N, (∀ q ∈ P, (∃ r ∈ g, ZFSet.pair r q ∈ S) → ZFSet.pair q p ∈ R →
      ∃ s ∈ E, (∃ r ∈ g, ZFSet.pair r s ∈ S) ∧ ZFSet.pair s q ∈ R) → ∃ q ∈ K, q ∈ N ∧ q ∈ E

/-- The triple `w` consists of a condition `x`, an element `p` and a truth value `σ`. Over all
submodels with `p` and the parameter `z`, the condition `x` decides whether the reals in `D` read
from the table `T` belong to `A`. -/
@[expose] def DecidesAt (V : Set ZFSet.{u}) (w g z S P R T D A : ZFSet.{u}) : Prop :=
  ∀ x ∈ V, ∀ p ∈ V, ∀ σ ∈ V, w = ZFSet.pair x (ZFSet.pair p σ) → ∀ N ∈ V, ∀ K ∈ V,
    ((∀ n ∈ ZFSet.omega.{u}, n ∈ N) ∧ (∀ x ∈ N, ∀ y ∈ N, ZFSet.pair x y ∈ N) ∧
      (∀ x ∈ V, ∀ y ∈ V, ZFSet.pair x y ∈ N → x ∈ N ∧ y ∈ N) ∧
        ∀ f ∈ N, ∀ x ∈ N, apply f x ∈ N) → z ∈ N → p ∈ N → QuotientMeets g S P R N K → x ∈ K →
      ∀ r ∈ D, (∀ q ∈ K, ∀ i ∈ ZFSet.omega.{u}, ∀ d ∈ ZFSet.omega.{u},
        ZFSet.pair q (ZFSet.pair i d) ∈ T → d = apply r i) → (r ∈ A ↔ ∅ ∈ σ)

/-- The statement is given by one formula. -/
theorem uniform_decidesAt : Uniform.{u} fun V _ ρ ↦
    DecidesAt V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 7) (ρ 8) := by
  unfold DecidesAt QuotientMeets
  uform_auto

/-- The first-order description of the filters used in decisions. -/
theorem quotientMeets_iff {M : CTM.{u}} {P Q : ForcingPoset M.carrier}
    (i : CompleteEmbedding P Q) {G : Set ZFSet.{u}} (hG : IsGeneric P G) {g N K : ZFSet.{u}}
    (hg : ∀ x, x ∈ g ↔ x ∈ G) : QuotientMeets g i.reductions Q.P Q.le N K ↔
      MeetsBelow (i.quotient hG) {x | x ∈ N} {x | x ∈ K} := by
  have hq (x : ZFSet.{u}) : (∃ r ∈ g, ZFSet.pair r x ∈ i.reductions) ↔
      x ∈ (i.quotient hG).P := by
    refine Iff.trans ?_ (i.mem_quotientSet_iff_reduces hG).symm
    exact exists_congr fun r ↦ and_congr (hg r) i.mem_reductions
  have hsub {x} (hx : x ∈ (i.quotient hG).P) : x ∈ Q.P := ((i.mem_quotient hG).mp hx).1
  unfold QuotientMeets
  simp only [hq]
  constructor
  · rintro ⟨h1, h2⟩
    refine ⟨fun p q hp hqN hle ↦ ?_, fun p E hp hpN hE hd ↦ h2 p hp hpN E hE fun q _ hqq hle ↦ ?_⟩
    · obtain ⟨hpq, hle⟩ := (i.quotient_le_iff hG).mp hle
      exact h1 p hp q hqN hpq hle
    · obtain ⟨r, hr, hle'⟩ := hd q hqq ((i.quotient_le_iff hG).mpr ⟨hqq, hle⟩)
      exact ⟨r, hr, (i.quotient_le_iff hG).mp hle'⟩
  · intro h
    refine ⟨fun p hp q hqN hpq hle ↦ h.upward hp hqN ((i.quotient_le_iff hG).mpr ⟨hpq, hle⟩),
      fun p hp hpN E hE hd ↦ h.meets hp hpN hE fun q hqq hle ↦ ?_⟩
    obtain ⟨r, hr, hrq, hle'⟩ := hd q (hsub hqq) hqq ((i.quotient_le_iff hG).mp hle).2
    exact ⟨r, hr, (i.quotient_le_iff hG).mpr ⟨hrq, hle'⟩⟩

variable {M : Set ZFSet.{u}} [TransitiveModel M] {Q : ForcingPoset M} {δ T₀ : ZFSet.{u}}
  {L : ZFSet.{u} → ForcingPoset M}

/-- A table on `Q` gives a table on the layered order over `Q`. -/
theorem exists_lifted_table (hL : Layers Q δ L) (ho : ZFSet.IsOrdinal δ)
    (hT : DigitTable Q T₀) : ∃ T, DigitTable (L δ) T ∧
      ∀ y n i, ZFSet.pair y (ZFSet.pair n i) ∈ T → ∃ s ∈ Q.P, (L δ).Le y (base s) ∧
        ZFSet.pair s (ZFSet.pair n i) ∈ T₀ := by
  have hP := (L δ).P_mem
  have hl := (L δ).le_mem
  have hQ := Q.P_mem
  have hT₀ := hT.mem
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hδ := ZFSet.mem_insert δ δ
  have h0 := zero_stage ho
  let R (y n i : ZFSet.{u}) : Prop := ∃ s ∈ Q.P, ZFSet.pair y (ZFSet.pair s ∅) ∈ (L δ).le ∧
    ZFSet.pair s (ZFSet.pair n i) ∈ T₀
  have hR : Definable3 M R := by unfold R; zfdef
  let T := ZFSet.sep (fun z ↦ ∃ y ∈ (L δ).P, ∃ n ∈ ZFSet.omega.{u}, ∃ i ∈ ZFSet.omega.{u},
    z = ZFSet.pair y (ZFSet.pair n i) ∧ R y n i ∧ ∀ j ∈ i, ¬ R y n j)
      (ZFSet.prod (L δ).P (ZFSet.prod ZFSet.omega ZFSet.omega))
  have hTM : T ∈ M := sep_mem_of_definable (by zfdef [hR]) (prod_mem hP (prod_mem hw hw))
  have hmem {y n i} : ZFSet.pair y (ZFSet.pair n i) ∈ T ↔ y ∈ (L δ).P ∧ n ∈ ZFSet.omega.{u} ∧
      i ∈ ZFSet.omega.{u} ∧ R y n i ∧ ∀ j ∈ i, ¬ R y n j := by
    refine ZFSet.mem_sep.trans ⟨?_, fun ⟨h1, h2, h3, h4⟩ ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨h1,
      ZFSet.pair_mem_prod.mpr ⟨h2, h3⟩⟩, y, h1, n, h2, i, h3, rfl, h4⟩⟩
    rintro ⟨-, y', h1, n', h2, i', h3, he, h4⟩
    obtain ⟨hy, he'⟩ := ZFSet.pair_inj.mp he
    obtain ⟨hn, hi⟩ := ZFSet.pair_inj.mp he'
    subst hy hn hi
    exact ⟨h1, h2, h3, h4⟩
  refine ⟨T, ⟨hTM, fun n hn y hy ↦ ?_, fun y _ n _ i hi j hj h1 h2 ↦ ?_⟩, fun y n i h ↦
    (hmem.mp h).2.2.2.1⟩
  · have h0δ : δ = ∅ ∨ ∅ ∈ δ := by
      by_cases h0 : δ = ∅
      · exact .inl h0
      exact .inr (empty_mem_of_isOrdinal ho h0)
    obtain ⟨c, hc, hr, -⟩ := hL.exists_reduction ho h0 δ hδ h0δ y hy
    obtain ⟨q, hq, rfl⟩ := hL.of_zero ho hc
    obtain ⟨s, hs, hsq, i, hi, hp⟩ := hT.dense n hn q hq
    obtain ⟨x, hx, hxs, hxy⟩ := hr (base s) (hL.base_mem h0 hs)
      ((hL.base_le_iff h0).mpr ⟨q, hq, rfl, hsq⟩)
    have hex : R x n i := ⟨s, hs, hxs, hp⟩
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hi
    clear hi hp
    induction m using Nat.strongRecOn with
    | ind m ih =>
    by_cases hlt : ∃ j < m, R x n (zfNat j)
    · obtain ⟨j, hj, h'⟩ := hlt
      exact ih j hj h'
    refine ⟨x, hx, hxy, _, zfNat_mem_omega m, hmem.mpr ⟨hx, hn, zfNat_mem_omega m, hex,
      fun j hj h' ↦ ?_⟩⟩
    obtain ⟨l, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega m) hj)
    exact hlt ⟨l, zfNat_mem_iff.mp hj, h'⟩
  · obtain ⟨-, -, -, h3, h4⟩ := hmem.mp h1
    obtain ⟨-, -, -, h5, h6⟩ := hmem.mp h2
    rcases (isOrdinal_omega.mem hi).mem_trichotomous (isOrdinal_omega.mem hj) with h | h | h
    exacts [(h6 i h h3).elim, h, (h4 j h h5).elim]

/-- A table on the large order is a table on the quotients. -/
theorem table_quotient {M : CTM.{u}} {P Q : ForcingPoset M.carrier} (i : CompleteEmbedding P Q)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) {T : ZFSet.{u}} (hT : DigitTable Q T) :
    DigitTable (i.quotient hG) T := by
  have hTM := hT.mem
  have hQ := Q.P_mem
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  refine ⟨subset_genericExtension P hG.one_mem hTM, fun n hn p hp ↦ ?_, fun p hp ↦
    hT.unique p ((i.mem_quotient hG).mp hp).1⟩
  have hnM := trans hw hn
  let D := ZFSet.sep (fun q ↦ ∃ d ∈ ZFSet.omega.{u}, ZFSet.pair q (ZFSet.pair n d) ∈ T) Q.P
  have hD : D ∈ M.carrier := sep_mem_of_definable (by zfdef) hQ
  obtain ⟨q, hq, hle⟩ := i.quotient_dense hG hD (fun p hp ↦ by
    obtain ⟨q, hq, hle, d, hd, h⟩ := hT.dense n hn p hp
    exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, d, hd, h⟩, hle⟩) p hp
  obtain ⟨-, d, hd, h⟩ := ZFSet.mem_sep.mp hq
  exact ⟨q, hle.mem_left, hle, d, hd, h⟩

/-- A filter on `Q` that is generic over a submodel gives a filter on the first stage. -/
theorem genericIn_base (hL : Layers Q δ L) (ho : ZFSet.IsOrdinal δ) {θ N k₀ : ZFSet.{u}}
    {Y : Set ZFSet.{u}} (hN : ElemModel M θ N) (hQ : Q.P ∈ N) (hY : IsElemGeneric Q N Y)
    (hk : ∀ x, x ∈ k₀ ↔ ∃ q ∈ Y, x = base q) : GenericIn (L ∅) {y | y ∈ N} k₀ := by
  have h0 := zero_stage ho
  have hbN {q} (hq : q ∈ N) : base q ∈ N := hN.pair hq hN.empty
  refine ⟨fun x hx ↦ ?_, (hk _).mpr ⟨_, hY.one_mem, hL.one ∅ h0⟩, fun x hx y hy hle ↦ ?_,
    fun x hx y hy ↦ ?_, fun D hD hd ↦ ?_⟩
  · obtain ⟨q, hq, rfl⟩ := (hk x).mp hx
    obtain ⟨hq, hqN⟩ := hY.subset q hq
    exact ⟨hL.base_mem h0 hq, hbN hqN⟩
  · obtain ⟨q, hq, rfl⟩ := (hk x).mp hx
    obtain ⟨q', hq', rfl, hle'⟩ := (hL.base_le_iff h0).mp hle
    exact (hk _).mpr ⟨q', hY.upward hq hq' (hN.unpair hy).1 hle', rfl⟩
  · obtain ⟨p, hp, rfl⟩ := (hk x).mp hx
    obtain ⟨q, hq, rfl⟩ := (hk y).mp hy
    obtain ⟨r, hr, h1, h2⟩ := hY.directed hp hq
    exact ⟨_, (hk _).mpr ⟨r, hr, rfl⟩,
      (hL.base_le_iff h0).mpr ⟨p, (hY.subset p hp).1, rfl, h1⟩,
      (hL.base_le_iff h0).mpr ⟨q, (hY.subset q hq).1, rfl, h2⟩⟩
  let E := ZFSet.sep (fun q ↦ ∃ x ∈ D, x = ZFSet.pair q ∅) Q.P
  have hE : E ∈ N := hN.sep (R := fun ρ ↦ ∃ x ∈ ρ 1, x = ZFSet.pair (ρ 0) (ρ 2))
    (by pure_delta0) [D, ∅] (by
      simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
      exact ⟨hD, hN.empty⟩) hQ fun _ _ ↦ Iff.rfl
  obtain ⟨q, hq, hqE⟩ := hY.meets_dense E hE fun q hq ↦ by
    obtain ⟨x, hx, hle⟩ := hd.2 (base q) (hL.base_mem h0 hq)
    obtain ⟨q', hq', rfl⟩ := hL.of_zero ho (hd.1 hx)
    obtain ⟨q₁, hq₁, he, hle'⟩ := (hL.base_le_iff h0).mp hle
    exact ⟨q', ZFSet.mem_sep.mpr ⟨hq', _, hx, rfl⟩, (base_inj he) ▸ hle'⟩
  obtain ⟨-, x, hx, rfl⟩ := ZFSet.mem_sep.mp hqE
  exact ⟨_, (hk _).mpr ⟨q, hq, rfl⟩, hx⟩

end TopologyByExample.Forcing.Hechler
