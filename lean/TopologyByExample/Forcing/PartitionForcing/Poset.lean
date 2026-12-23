/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Fusion
public import TopologyByExample.Forcing.PPoint.LimitChoice
import TopologyByExample.Forcing.PPoint.LimitReflect
import TopologyByExample.Forcing.Internal.ElementarySeparation

/-!
# Forcing with thin trees

For a code of a point-countable family of closed sets, the conditions are the thin trees,
together with the full binary tree as weakest condition. When the code is not that of a
point-countable family, only the weakest condition remains. The forcing is finitely decisive:
countably many requirements which are dense in a countable elementary submodel can be met below
a single condition by finite sets of prescribed size. This implies properness.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PartitionForcing

open TransitiveModel PPointLimit

/-- Countably many requirements, each dense in a countable elementary submodel `N`, are met below
some condition by finite subsets of `N`, the `n`-th of size at most `2 ^ n`. -/
def FinitelyDecisive (V : Set ZFSet.{u}) [TransitiveModel V] (Q : ForcingPoset V) : Prop :=
  ∀ θ N, Model V θ N → Q.P ∈ N → Q.le ∈ N → ∀ D ∈ V,
    (∀ n a, ZFSet.pair n a ∈ D → a ∈ N ∧ a ∈ Q.P) →
    (∀ n ∈ ZFSet.omega.{u}, ∀ r ∈ N, r ∈ Q.P → ∃ a, ZFSet.pair n a ∈ D ∧ Q.Le a r) →
    ∀ p ∈ N, p ∈ Q.P → ∃ q, Q.Le q p ∧ ∃ A ∈ V, A ⊆ D ∧ ∀ n : ℕ,
      Set.encard {a | ZFSet.pair (zfNat n) a ∈ A} ≤ 2 ^ n ∧
      ∀ r, Q.Le r q → ∃ a, ZFSet.pair (zfNat n) a ∈ A ∧ Q.Compat r a

variable {V : Set ZFSet.{u}} [TransitiveModel V] {I R S T : ZFSet.{u}}

/-- Being a thin tree is definable. -/
theorem definable_isThin (hI : I ∈ V) (hR : R ∈ V) : Definable1 V (IsThin V I R) := by
  have hb : rndBinSeqs.{u} ∈ V := rndBinSeqs_mem
  have h : Definable1 V fun T ↦ (T ⊆ rndBinSeqs.{u} ∧ SacksShape T) ∧
      ∀ i ∈ I, ∀ t ∈ T, ∃ s ∈ T, t ⊆ s ∧ ZFSet.pair i s ∉ R := by
    zfdef [definable_sacksShape]
  exact h.of_iff fun ρ hρ ↦ ⟨fun h ↦ ⟨⟨hρ 0, h.1⟩, h.2⟩, fun h ↦ ⟨h.1.2, h.2⟩⟩

/-- The conditions: the full binary tree, and the thin trees if the family is point-countable. -/
def IsCond (V : Set ZFSet.{u}) (I R T : ZFSet.{u}) : Prop :=
  T = rndBinSeqs.{u} ∨ PointCountable V I R ∧ IsThin V I R T

/-- The set of conditions. -/
def thinP (V : Set ZFSet.{u}) [TransitiveModel V] (I R : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (IsCond V I R) (powersetIn V rndBinSeqs.{u})

/-- The order of the forcing is inclusion. -/
def thinLe (V : Set ZFSet.{u}) [TransitiveModel V] (I R : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun S T ↦ S ⊆ T) (thinP V I R) (thinP V I R)

/-- The members of the set of conditions. -/
theorem mem_thinP : T ∈ thinP V I R ↔ IsCond V I R T := by
  refine ZFSet.mem_sep.trans ⟨And.right, fun h ↦ ⟨(mem_powersetIn rndBinSeqs_mem).mpr ?_, h⟩⟩
  rcases h with rfl | ⟨-, h, -⟩
  · exact ⟨rndBinSeqs_mem, fun _ h ↦ h⟩
  · exact ⟨h.1, h.2.1⟩

/-- The set of conditions belongs to the model. -/
theorem thinP_mem (hI : I ∈ V) (hR : R ∈ V) : thinP V I R ∈ V := by
  have hb : rndBinSeqs.{u} ∈ V := rndBinSeqs_mem
  refine sep_mem_of_definable ?_ (powersetIn_mem hb)
  have h := definable_isThin hI hR
  unfold IsCond
  zfdef [h]

/-- The members of the order relation. -/
theorem pair_mem_thinLe : ZFSet.pair S T ∈ thinLe V I R ↔
    IsCond V I R S ∧ IsCond V I R T ∧ S ⊆ T := by
  constructor
  · intro h
    obtain ⟨_, h₁, _, h₂, he, h⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨mem_thinP.mp h₁, mem_thinP.mp h₂, h⟩
  · exact fun ⟨h₁, h₂, h⟩ ↦ ZFSet.mem_pairSep.mpr
      ⟨_, mem_thinP.mpr h₁, _, mem_thinP.mpr h₂, rfl, h⟩

omit [TransitiveModel V] in
/-- Conditions consist of finite binary sequences. -/
theorem IsCond.subset (h : IsCond V I R T) : T ⊆ rndBinSeqs.{u} := by
  rcases h with rfl | ⟨-, h, -⟩
  · exact fun _ h ↦ h
  · exact h.2.1

/-- The forcing with thin trees for the family coded by `R`. -/
def thinPoset (V : Set ZFSet.{u}) [TransitiveModel V] (hI : I ∈ V) (hR : R ∈ V) :
    ForcingPoset V where
  P := thinP V I R
  le := thinLe V I R
  one := rndBinSeqs.{u}
  P_mem := thinP_mem hI hR
  le_mem := pairSep_mem (by zfdef) (thinP_mem hI hR) (thinP_mem hI hR)
  one_mem := rndBinSeqs_mem
  one_mem_P := mem_thinP.mpr (.inl rfl)
  le_subset := by
    intro z hz
    obtain ⟨_, h₁, _, h₂, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨h₁, h₂⟩
  le_refl := fun _ h ↦ pair_mem_thinLe.mpr ⟨mem_thinP.mp h, mem_thinP.mp h, fun _ h ↦ h⟩
  le_trans := fun _ _ _ h k ↦ by
    obtain ⟨hp, -, h₁⟩ := pair_mem_thinLe.mp h
    obtain ⟨-, hr, h₂⟩ := pair_mem_thinLe.mp k
    exact pair_mem_thinLe.mpr ⟨hp, hr, fun _ h ↦ h₂ (h₁ h)⟩
  le_one := fun _ h ↦ pair_mem_thinLe.mpr ⟨mem_thinP.mp h, .inl rfl, (mem_thinP.mp h).subset⟩

variable {hI : I ∈ V} {hR : R ∈ V}

/-- The order of the forcing is inclusion between conditions. -/
theorem thinPoset_le : (thinPoset V hI hR).Le S T ↔
    IsCond V I R S ∧ IsCond V I R T ∧ S ⊆ T := pair_mem_thinLe

/-- The conditions of the forcing. -/
theorem thinPoset_mem : T ∈ (thinPoset V hI hR).P ↔ IsCond V I R T := mem_thinP

omit [TransitiveModel V] in
/-- A condition below a thin tree is a thin tree. -/
theorem IsThin.mono (h : IsThin V I R T) (hS : IsCond V I R S) (hs : S ⊆ T) : IsThin V I R S := by
  rcases hS with rfl | hS
  · exact (ZFSet.ext fun _ ↦ ⟨fun h ↦ hs h, fun h' ↦ h.1.2.1 h'⟩ : rndBinSeqs.{u} = T) ▸ h
  · exact hS.2

/-- Forcing with thin trees is finitely decisive. -/
theorem thinPoset_finitelyDecisive (hI : I ∈ V) (hR : R ∈ V) :
    FinitelyDecisive V (thinPoset V hI hR) := by
  intro θ N hm hPN hLN D hD hDN hdense p hpN hp
  let Q := thinPoset V hI hR
  have hNV := hm.elem.1
  have ht := definable_isThin hI hR
  by_cases htriv : ∀ x ∈ Q.P, x = p
  · have hone : p = rndBinSeqs.{u} := (htriv _ Q.one_mem_P).symm
    refine ⟨p, .refl hp, ZFSet.sep (fun z ↦ ∃ n ∈ ZFSet.omega.{u}, z = ZFSet.pair n p) D,
      sep_mem_of_definable (by have := trans Q.P_mem hp; zfdef) hD, ZFSet.sep_subset,
      fun n ↦ ⟨?_, fun r hr ↦ ?_⟩⟩
    · have hs : {a | ZFSet.pair (zfNat n) a ∈ ZFSet.sep
          (fun z ↦ ∃ n ∈ ZFSet.omega.{u}, z = ZFSet.pair n p) D} ⊆ {p} := by
        rintro a ha
        obtain ⟨-, m, -, he⟩ := ZFSet.mem_sep.mp ha
        exact (ZFSet.pair_inj.mp he).2
      refine (Set.encard_le_encard hs).trans ?_
      rw [Set.encard_singleton]
      exact one_le_pow₀ one_le_two
    · obtain ⟨a, ha, hap⟩ := hdense _ (zfNat_mem_omega n) p hpN hp
      obtain rfl := htriv a hap.mem_left
      exact ⟨a, ZFSet.mem_sep.mpr ⟨ha, _, zfNat_mem_omega n, rfl⟩, r, hr.mem_left,
        .refl hr.mem_left, hr⟩
  push Not at htriv
  obtain ⟨x, hx, hxp⟩ := htriv
  have hP' : ZFSet.sep (fun x ↦ ¬x = p) Q.P ∈ N :=
    elemSubmodel_sep_mem_of_pureDelta0 hm.mem hm.regular hm.omega hm.elem hPN
      (PureDelta0.eq 0 1).not [p] (by simpa using hpN) fun _ _ ↦ Iff.rfl
  obtain ⟨p₀, hp₀N, hp₀, hp₀p⟩ : ∃ p₀ ∈ N, IsThin V I R p₀ ∧ p₀ ⊆ p := by
    obtain ⟨x, hxN, hx⟩ := hm.pick hP' ⟨x, ZFSet.mem_sep.mpr ⟨hx, hxp⟩⟩
    obtain ⟨hxP, hxp⟩ := ZFSet.mem_sep.mp hx
    rcases mem_thinP.mp hp with rfl | hp'
    · exact ⟨x, hxN, ((mem_thinP.mp hxP).resolve_left hxp).2, (mem_thinP.mp hxP).subset⟩
    · exact ⟨p, hpN, hp'.2, fun _ h ↦ h⟩
  have hc : PointCountable V I R := by
    rcases mem_thinP.mp hp with rfl | hp'
    · exact ((mem_thinP.mp hx).resolve_left hxp).1
    · exact hp'.1
  have hbV : rndBinSeqs.{u} ∈ V := rndBinSeqs_mem
  let E := ZFSet.sep (IsThin V I R) N
  have hEV : E ∈ V := sep_mem_of_definable ht hNV
  let D' := ZFSet.sep (fun z ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ a ∈ E, z = ZFSet.pair n a) D
  have hpool : Pool V I R E D' := by
    refine ⟨hEV, sep_mem_of_definable (by zfdef) hD, fun r hr ↦ (ZFSet.mem_sep.mp hr).2,
      fun r hr t ht ↦ ?_, fun n hn r hr ↦ ?_, fun n a h ↦ ?_⟩
    · obtain ⟨hrN, hr⟩ := ZFSet.mem_sep.mp hr
      have htN : t ∈ N := elemSubmodel_countable_subset hm.mem hm.regular hm.omega hm.elem.2.2 hrN
        (isCountableIn_of_subset hr.1.1 (finSeqs_mem_of_mem omega_mem)
          hr.1.subset_finSeqs isCountableIn_finSeqs_omega) ht
      exact ZFSet.mem_sep.mpr ⟨elemSubmodel_sep_mem_of_pureDelta0 hm.mem hm.regular
        hm.omega hm.elem hrN ((PureDelta0.subset 0 1).or (PureDelta0.subset 1 0)) [t]
        (by simpa using htN) fun _ _ ↦ Iff.rfl, hr.subtree ht⟩
    · obtain ⟨hrN, hr⟩ := ZFSet.mem_sep.mp hr
      obtain ⟨a, ha, har⟩ := hdense n hn r hrN (mem_thinP.mpr (.inr ⟨hc, hr⟩))
      obtain ⟨h₁, -, h₂⟩ := thinPoset_le.mp har
      exact ⟨a, ZFSet.mem_sep.mpr ⟨ha, n, hn, a,
        ZFSet.mem_sep.mpr ⟨(hDN _ _ ha).1, hr.mono h₁ h₂⟩, rfl⟩, h₂⟩
    · obtain ⟨-, m, -, b, hb, he⟩ := ZFSet.mem_sep.mp h
      exact (ZFSet.pair_inj.mp he).2 ▸ hb
  obtain ⟨q, hq, hqp, A, hA, hAD, hAn⟩ := exists_fusion hpool hI hR hc
    (ZFSet.mem_sep.mpr ⟨hp₀N, hp₀⟩)
  refine ⟨q, thinPoset_le.mpr ⟨.inr ⟨hc, hq⟩, mem_thinP.mp hp, fun _ h ↦ hp₀p (hqp h)⟩, A, hA,
    fun _ h ↦ (ZFSet.mem_sep.mp (hAD h)).1, fun n ↦ ⟨(hAn n).1, fun r hr ↦ ?_⟩⟩
  obtain ⟨h₁, -, h₂⟩ := thinPoset_le.mp hr
  obtain ⟨a, ha, p', hp', hpr, hpa⟩ := (hAn n).2 r (hq.mono h₁ h₂) h₂
  exact ⟨a, ha, p', mem_thinP.mpr (.inr ⟨hc, hp'⟩), thinPoset_le.mpr ⟨.inr ⟨hc, hp'⟩, h₁, hpr⟩,
    thinPoset_le.mpr ⟨.inr ⟨hc, hp'⟩, mem_thinP.mp (hDN _ _ (ZFSet.mem_sep.mp (hAD ha)).1).2, hpa⟩⟩

/-- A finitely decisive forcing is proper. -/
theorem FinitelyDecisive.isProper {Q : ForcingPoset V} (hQ : FinitelyDecisive V Q) :
    IsProperIn V Q := by
  intro θ hθ hr h1 hpow N hel hP hL p hp hpN
  have hm : Model V θ N := ⟨hθ, hr, h1, hel⟩
  have hNV := hel.1
  obtain ⟨e, he, hen⟩ := hasSurjectionIn_of_hasInjectionIn hel.1 omega_mem hpN hel.2.1
  have hPV := Q.P_mem
  let D := ZFSet.pairSep (fun n a ↦ a ∈ N ∧ ∀ d ∈ N, ZFSet.pair n d ∈ e → d ⊆ Q.P →
    (∀ x ∈ Q.P, ∃ y ∈ d, Q.Le y x) → a ∈ d) ZFSet.omega Q.P
  have hD : D ∈ V := pairSep_mem (by zfdef [definable_le Q]) omega_mem Q.P_mem
  have hDi (n a) : ZFSet.pair n a ∈ D ↔ n ∈ ZFSet.omega ∧ a ∈ Q.P ∧ a ∈ N ∧
      ∀ d ∈ N, ZFSet.pair n d ∈ e → d ⊆ Q.P → (∀ x ∈ Q.P, ∃ y ∈ d, Q.Le y x) → a ∈ d := by
    constructor
    · intro h
      obtain ⟨_, h₁, _, h₂, he, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨h₁, h₂, h⟩
    · exact fun ⟨h₁, h₂, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨_, h₁, _, h₂, rfl, h⟩
  obtain ⟨q, hqp, A, -, hAD, hA⟩ := hQ θ N hm hP hL D hD
    (fun n a h ↦ ⟨((hDi n a).mp h).2.2.1, ((hDi n a).mp h).2.1⟩) (fun n hn r hrN hr' ↦ by
      obtain ⟨d, hd⟩ := mem_dom.mp ((dom_eq_of_isFunc hen.1).symm ▸ hn)
      have hdN := (ZFSet.pair_mem_prod.mp (hen.1.1 hd)).2
      have huniq {d'} (h : ZFSet.pair n d' ∈ e) : d' = d :=
        (isFunction_of_isFunc hen.1).2 _ _ _ h hd
      by_cases hden : d ⊆ Q.P ∧ ∀ x ∈ Q.P, ∃ y ∈ d, Q.Le y x
      · obtain ⟨a, had, haN, har⟩ := elemSubmodel_dense_witness hθ hr hel.2.2 Q hP hL hdN
          hden.2 hr' hrN
        exact ⟨a, (hDi n a).mpr ⟨hn, har.mem_left, haN, fun d' _ h _ _ ↦ huniq h ▸ had⟩, har⟩
      · exact ⟨r, (hDi n r).mpr ⟨hn, hr', hrN, fun d' _ h h₁ h₂ ↦
          (hden (huniq h ▸ ⟨h₁, h₂⟩)).elim⟩, .refl hr'⟩) p hpN hp
  refine ⟨q, hqp.mem_left, hqp, hqp.mem_left, fun d hdN hds hdd v hv ↦ ?_⟩
  obtain ⟨n, hn, hnd⟩ := hen.2 d hdN
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨a, ha, hc⟩ := (hA n).2 v hv
  have h := (hDi _ _).mp (hAD ha)
  exact ⟨a, ZFSet.mem_inter.mpr ⟨h.2.2.2 d hdN hnd hds hdd, h.2.2.1⟩, hc⟩

end TopologyByExample.Forcing.PartitionForcing
