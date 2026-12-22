/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerIteration.Ground
public import TopologyByExample.Forcing.HechlerIteration.Cond
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7b
import all TopologyByExample.Forcing.HechlerIteration.Ground

/-!
# Preservation of an eventually splitting sequence

A ground model sequence of length `ω₁` that eventually splits every infinite set of natural
numbers keeps this property in finite support iterations of Hechler forcing. The successor step
uses the countably many test sets of `TopologyByExample.Forcing.HechlerIteration.Step`. At a limit
stage a name for a set of natural numbers has countable support. For each index in the support
the previous stages supply an infinite set that approximates the named set.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

namespace Hechler

private theorem delta0_isRestrict (r q δ : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    ρ r ⊆ ρ q ∧ ∀ z ∈ ρ q, z ∈ ρ r ↔ ∃ a b, z = ZFSet.pair a b ∧ a ∈ ρ δ) :=
  (PureDelta0.subset r q).and (PureDelta0.ball q ((PureDelta0.mem 0 (r + 1)).iff
    (PureDelta0.bex_pair 0 (PureDelta0.mem 1 (δ + 3)))))

private theorem isRestrict_iff {r q δ : ZFSet.{u}} :
    (r ⊆ q ∧ ∀ z ∈ q, z ∈ r ↔ ∃ a b, z = ZFSet.pair a b ∧ a ∈ δ) ↔ r = restrict q δ := by
  have h (z : ZFSet.{u}) : z ∈ restrict q δ ↔ z ∈ q ∧ ∃ a b, z = ZFSet.pair a b ∧ a ∈ δ := by
    rw [mem_restrict]
    exact and_congr_right fun _ ↦ ⟨fun ⟨a, ha, b, h⟩ ↦ ⟨a, b, h, ha⟩,
      fun ⟨a, b, h, ha⟩ ↦ ⟨a, ha, b, h⟩⟩
  constructor
  · rintro ⟨h1, h2⟩
    ext z
    rw [h]
    exact ⟨fun hz ↦ ⟨h1 hz, (h2 z (h1 hz)).mp hz⟩, fun hz ↦ (h2 z hz.1).mpr hz.2⟩
  · rintro rfl
    exact ⟨fun z hz ↦ ((h z).mp hz).1, fun z hz ↦ (h z).trans (and_iff_right hz)⟩

section Poset

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- A set of pairs of a natural number and a condition, used as a name for a set of natural
numbers. -/
private structure IsCode (P : ForcingPoset M) (Γ : ZFSet.{u}) : Prop where
  mem : Γ ∈ M
  sub : ∀ j q, ZFSet.pair j q ∈ Γ → j ∈ ZFSet.omega.{u} ∧ q ∈ P.P

/-- A condition that decides which members of `B` above `m` are excluded. -/
private theorem IsCode.exists_avoid {P : ForcingPoset M} {Γ : ZFSet.{u}} (h : IsCode P Γ)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) {B m p : ZFSet.{u}} (hB : B ∈ M)
    (hm : m ∈ ZFSet.omega.{u}) (hp : p ∈ G)
    (hav : ∀ j ∈ ZFSet.omega.{u}, m ∈ j → j ∈ B → ∀ q ∈ G, ZFSet.pair j q ∉ Γ) :
    ∃ r ∈ G, P.Le r p ∧ ∀ j ∈ ZFSet.omega.{u}, m ∈ j → j ∈ B → ∀ q, ZFSet.pair j q ∈ Γ →
      ¬ P.Compat r q := by
  let E := ZFSet.sep (fun r ↦ ∃ j ∈ ZFSet.omega.{u}, m ∈ j ∧ j ∈ B ∧ ∃ q ∈ P.P,
    ZFSet.pair j q ∈ Γ ∧ ZFSet.pair r q ∈ P.le) P.P
  have hE : E ∈ M := by
    have hraw := PureDelta0.bex.{u} 1 ((PureDelta0.mem 3 0).and ((PureDelta0.mem 0 4).and
      (PureDelta0.bex 5 ((PureDelta0.pair_mem 1 0 7).and (PureDelta0.pair_mem 2 0 8)))))
    exact sep_mem_of_definable ((hraw.toDefinable1 (M := M) [ZFSet.omega, m, B, P.P, Γ, P.le] (by
      simp [omega_mem, trans omega_mem hm, hB, P.P_mem, h.mem, P.le_mem])).of_iff
        fun _ _ ↦ Iff.rfl) P.P_mem
  obtain ⟨r, hr, hrp, hav'⟩ := b3_exists_cond_avoiding_of_generic P hG hp hE fun r hr hrG ↦ by
    obtain ⟨hrP, j, hj, hmj, hjB, q, hq, hjq, hle⟩ := ZFSet.mem_sep.mp hr
    exact hav j hj hmj hjB q (hG.upward hrG hq hle) hjq
  refine ⟨r, hr, hrp, fun j hj hmj hjB q hjq ⟨s, hs, hsr, hsq⟩ ↦ ?_⟩
  exact hav' s hs hsr (ZFSet.mem_sep.mpr ⟨hs, j, hj, hmj, hjB, q, (h.sub j q hjq).2, hjq, hsq⟩)

/-- A condition that forces the named set to be infinite. -/
private theorem IsCode.exists_forces_often {P : ForcingPoset M} {Γ : ZFSet.{u}} (h : IsCode P Γ)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (ho : Often fun j ↦ ∃ q ∈ G, ZFSet.pair j q ∈ Γ) :
    ∃ p ∈ G, ∀ m ∈ ZFSet.omega.{u}, ∀ r ∈ P.P, P.Le r p → ∃ j ∈ ZFSet.omega.{u}, m ∈ j ∧
      ∃ q, ZFSet.pair j q ∈ Γ ∧ P.Compat r q := by
  let E := ZFSet.sep (fun r ↦ ∃ m ∈ ZFSet.omega.{u}, ∀ j ∈ ZFSet.omega.{u}, m ∈ j → ∀ q ∈ P.P,
    ZFSet.pair j q ∈ Γ → ¬ ∃ s ∈ P.P, ZFSet.pair s r ∈ P.le ∧ ZFSet.pair s q ∈ P.le) P.P
  have hE : E ∈ M := by
    have hraw := PureDelta0.bex.{u} 1 (PureDelta0.ball 2 ((PureDelta0.mem 1 0).imp
      (PureDelta0.ball 4 ((PureDelta0.pair_mem 1 0 6).imp (PureDelta0.bex 5
        ((PureDelta0.pair_mem 0 4 8).and (PureDelta0.pair_mem 0 1 8))).not))))
    exact sep_mem_of_definable ((hraw.toDefinable1 (M := M) [ZFSet.omega, P.P, Γ, P.le] (by
      simp [omega_mem, P.P_mem, h.mem, P.le_mem])).of_iff fun _ _ ↦ Iff.rfl) P.P_mem
  obtain ⟨p, hp, -, hav⟩ := b3_exists_cond_avoiding_of_generic P hG hG.one_mem hE
    fun r hr hrG ↦ by
      obtain ⟨-, m, hm, hno⟩ := ZFSet.mem_sep.mp hr
      obtain ⟨j, hj, hmj, q, hq, hjq⟩ := ho m hm
      obtain ⟨s, hs, hsr, hsq⟩ := hG.directed hrG hq
      exact hno j hj hmj q (hG.subset hq) hjq ⟨s, hG.subset hs, hsr, hsq⟩
  refine ⟨p, hp, fun m hm r hr hrp ↦ ?_⟩
  by_contra hno
  refine hav r hr hrp (ZFSet.mem_sep.mpr ⟨hr, m, hm, fun j hj hmj q hq hjq hs ↦ ?_⟩)
  exact hno ⟨j, hj, hmj, q, hjq, hs⟩

end Poset

section Iteration

variable (M : CTM.{u}) {book : ZFSet.{u}} (hb : book ∈ M.carrier)
  (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)

/-- Every set of natural numbers has a code with countably many conditions for each number. -/
private theorem exists_code {α x : ZFSet.{u}}
    (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hb hbf α hα) G) (hx : x ∈ (M.extend _ hG).carrier) :
    ∃ Γ, IsCode (fsIterPoset M.carrier book hb hbf α hα) Γ ∧
      (∀ j ∈ ZFSet.omega.{u}, j ∈ x ↔ ∃ q ∈ G, ZFSet.pair j q ∈ Γ) ∧
      ∃ S ∈ M.carrier, IsCountableIn M.carrier S ∧ ∀ j q, ZFSet.pair j q ∈ Γ → dom q ⊆ S := by
  obtain ⟨g, hg, hgx⟩ := b3_exists_fsCntFun_of_subset M hb hbf hα hG hx
  have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h2 : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hP2 : fsDomain M.carrier (aleph2In M.carrier) ∈ M.carrier := fsDomain_mem h2
  have hP := (fsIterPoset M.carrier book hb hbf α hα).P_mem
  obtain ⟨hgM, hgf⟩ := (mem_funsIn h1 (cntSubsetsIn_mem hP2)).mp hg
  obtain ⟨D, hD, hDm⟩ := exists_graph h1 hP hgM hgf
  let Γ := D ∩ ZFSet.prod ZFSet.omega (fsDomain M.carrier α)
  have hΓm (j q : ZFSet.{u}) : ZFSet.pair j q ∈ Γ ↔
      j ∈ ZFSet.omega.{u} ∧ q ∈ fsDomain M.carrier α ∧ q ∈ apply g j := by
    rw [ZFSet.mem_inter, hDm, ZFSet.pair_mem_prod]
    exact ⟨fun h ↦ ⟨h.2.1, h.2.2, h.1.2.2⟩,
      fun h ↦ ⟨⟨omega_subset_aleph1In h.1, h.2.1, h.2.2⟩, h.1, h.2.1⟩⟩
  have hΓ : Γ ∈ M.carrier := inter_mem hD (prod_mem hw hP)
  refine ⟨Γ, ⟨hΓ, fun j q h ↦ ⟨((hΓm j q).mp h).1, ((hΓm j q).mp h).2.1⟩⟩, fun j hj ↦ ?_, ?_⟩
  · rw [hgx j (omega_subset_aleph1In hj)]
    constructor
    · rintro ⟨q, hq, hqG⟩
      have hqG := (mem_genericSet hG.subset).mp hqG
      exact ⟨q, hqG, (hΓm j q).mpr ⟨hj, hG.subset hqG, hq⟩⟩
    · rintro ⟨q, hqG, hq⟩
      exact ⟨q, ((hΓm j q).mp hq).2.2, (mem_genericSet hG.subset).mpr hqG⟩
  · obtain ⟨F, hF, hFi, hFs, hFe⟩ := exists_family hΓ hw hP
    let Q := ZFSet.sUnion F
    have hQ : Q ∈ M.carrier := sUnion_mem hF
    have hQc : IsCountableIn M.carrier Q := by
      refine isCountableIn_sUnion_of_isCountableIn hF hFi fun s hs ↦ ?_
      obtain ⟨j, hj, rfl⟩ := hFe s hs
      have hc := (mem_cntSubsetsIn hP2).mp (apply_mem_codomain hgf (omega_subset_aleph1In hj))
      exact hasInjectionIn_trans (trans hF hs) hc.1 hw (hasInjectionIn_of_subset (trans hF hs)
        fun q hq ↦ ((hΓm j q).mp (ZFSet.mem_sep.mp hq).2).2.2) hc.2.2
    let T := ZFSet.sep (fun p ↦ ∃ q ∈ Q, ∃ γ ∈ aleph2In M.carrier, p = ZFSet.pair q γ ∧ γ ∈ dom q)
      (ZFSet.prod Q (aleph2In M.carrier))
    have hT : T ∈ M.carrier := by
      have hraw := PureDelta0.bex.{u} 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.mem_dom 0 1)))
      exact sep_mem_of_definable ((hraw.toDefinable1 (M := M.carrier) [Q, aleph2In M.carrier] (by
        simp [hQ, h2])).of_iff fun _ _ ↦ Iff.rfl) (prod_mem hQ h2)
    obtain ⟨F', hF', hFi', hFs', hFe'⟩ := exists_family hT hQ h2
    have hTm {q γ : ZFSet.{u}} (hq : ZFSet.pair q γ ∈ T) : q ∈ Q ∧ γ ∈ dom q := by
      obtain ⟨-, q', hq', γ', -, he, h⟩ := ZFSet.mem_sep.mp hq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hq', h⟩
    refine ⟨ZFSet.sUnion F', sUnion_mem hF', isCountableIn_sUnion_of_isCountableIn hF'
      (hasInjectionIn_trans hF' hQ hw hFi' hQc) fun s hs ↦ ?_, fun j q hjq γ hγ ↦ ?_⟩
    · obtain ⟨q, hq, rfl⟩ := hFe' s hs
      obtain ⟨X, hX, hqX⟩ := ZFSet.mem_sUnion.mp hq
      obtain ⟨j, hj, rfl⟩ := hFe X hX
      have hq' := (mem_fsDomain (FSCond.stage_mem hα)).mp (ZFSet.mem_sep.mp hqX).1
      exact hasInjectionIn_trans (trans hF' hs) (dom_mem hq'.1) hw
        (hasInjectionIn_of_subset (trans hF' hs) fun γ hγ ↦ (hTm (ZFSet.mem_sep.mp hγ).2).2)
        (isCountableIn_of_isFiniteIn (dom_mem hq'.1) hq'.2.2.2)
    · obtain ⟨hj, hqα, hqg⟩ := (hΓm j q).mp hjq
      have hqQ : q ∈ Q := ZFSet.mem_sUnion.mpr ⟨_, hFs j hj, ZFSet.mem_sep.mpr ⟨hqα, hjq⟩⟩
      have hγ2 := FSCond.stage_sub hα (FSCond.mem_dom_or_lt hα hqα hγ)
      exact ZFSet.mem_sUnion.mpr ⟨_, hFs' q hqQ, ZFSet.mem_sep.mpr ⟨hγ2, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hqQ, hγ2⟩, q, hqQ, γ, hγ2, rfl, hγ⟩⟩⟩

/-- A section of the sequence and its complement are sets of the ground model. -/
private theorem cuts_of_sides {A η : ZFSet.{u}} (hA : A ∈ M.carrier) (hη : η ∈ M.carrier)
    {P : ZFSet.{u} → Prop} (h : ∀ B ∈ M.carrier,
      (∀ j ∈ ZFSet.omega.{u}, j ∈ B ↔ ZFSet.pair η j ∈ A) ∨
      (∀ j ∈ ZFSet.omega.{u}, j ∈ B ↔ ZFSet.pair η j ∉ A) → Often fun j ↦ j ∈ B ∧ P j) :
    Cuts A η P := by
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have h1 (j : ZFSet.{u}) (hj : j ∈ ZFSet.omega.{u}) :
      j ∈ sec A ZFSet.omega η ↔ ZFSet.pair η j ∈ A := ZFSet.mem_sep.trans (and_iff_right hj)
  have h2 (j : ZFSet.{u}) (hj : j ∈ ZFSet.omega.{u}) :
      j ∈ ZFSet.omega \ sec A ZFSet.omega η ↔ ZFSet.pair η j ∉ A := by
    rw [ZFSet.mem_sdiff, and_iff_right hj, h1 j hj]
  have hs := sec_mem hA hw hη
  exact ⟨(h _ hs (Or.inl h1)).mono fun j hj h ↦ ⟨(h1 j hj).mp h.1, h.2⟩,
    (h _ (sdiff_mem hw hs) (Or.inr h2)).mono fun j hj h ↦ ⟨(h2 j hj).mp h.1, h.2⟩⟩

private theorem Cuts.side {A η B : ZFSet.{u}} {P : ZFSet.{u} → Prop} (h : Cuts A η P)
    (hB : (∀ j ∈ ZFSet.omega.{u}, j ∈ B ↔ ZFSet.pair η j ∈ A) ∨
      (∀ j ∈ ZFSet.omega.{u}, j ∈ B ↔ ZFSet.pair η j ∉ A)) : Often fun j ↦ j ∈ B ∧ P j := by
  rcases hB with hB | hB
  · exact h.1.mono fun j hj h ↦ ⟨(hB j hj).mpr h.1, h.2⟩
  · exact h.2.mono fun j hj h ↦ ⟨(hB j hj).mpr h.1, h.2⟩

/-- Of a finite set of ordinals, the members in `S` have a largest element. -/
private theorem exists_last {d S : ZFSet.{u}} (hd : IsFiniteIn M.carrier d)
    (ho : ∀ γ ∈ d, ZFSet.IsOrdinal γ) :
    (∀ γ ∈ d, γ ∉ S) ∨ ∃ γ ∈ d, γ ∈ S ∧ ∀ δ ∈ d, δ ∈ S → δ ∈ insert γ γ := by
  obtain ⟨n, e, -, he⟩ := hd
  have aux (k : ℕ) (hk : k ≤ n) : (∀ i ∈ zfNat k, apply e i ∉ S) ∨ ∃ γ ∈ d, γ ∈ S ∧
      ∀ i ∈ zfNat k, apply e i ∈ S → apply e i ∈ insert γ γ := by
    induction k with
    | zero => exact Or.inl fun i hi ↦ (ZFSet.notMem_empty i hi).elim
    | succ k ih =>
      have hkd := apply_mem_codomain he.1.1 (zfNat_mem_iff.mpr (Nat.lt_of_succ_le hk))
      by_cases hS : apply e (zfNat k) ∈ S
      · right
        rcases ih (Nat.le_of_succ_le hk) with h | ⟨γ, hγ, hγS, h⟩
        · refine ⟨_, hkd, hS, fun i hi hiS ↦ ?_⟩
          rcases ZFSet.mem_insert_iff.mp hi with rfl | hi
          · exact ZFSet.mem_insert _ _
          · exact (h i hi hiS).elim
        · rcases (ho _ hkd).mem_trichotomous (ho γ hγ) with hlt | heq | hgt
          · refine ⟨γ, hγ, hγS, fun i hi hiS ↦ ?_⟩
            rcases ZFSet.mem_insert_iff.mp hi with rfl | hi
            · exact ZFSet.mem_insert_of_mem _ hlt
            · exact h i hi hiS
          · refine ⟨γ, hγ, hγS, fun i hi hiS ↦ ?_⟩
            rcases ZFSet.mem_insert_iff.mp hi with rfl | hi
            · exact heq ▸ ZFSet.mem_insert _ _
            · exact h i hi hiS
          · refine ⟨_, hkd, hS, fun i hi hiS ↦ ?_⟩
            rcases ZFSet.mem_insert_iff.mp hi with rfl | hi
            · exact ZFSet.mem_insert _ _
            · rcases ZFSet.mem_insert_iff.mp (h i hi hiS) with h' | h'
              · exact ZFSet.mem_insert_of_mem _ (h' ▸ hgt)
              · exact ZFSet.mem_insert_of_mem _ ((ho _ hkd).isTransitive _ hgt h')
      · rcases ih (Nat.le_of_succ_le hk) with h | ⟨γ, hγ, hγS, h⟩
        · left
          intro i hi
          rcases ZFSet.mem_insert_iff.mp hi with rfl | hi
          · exact hS
          · exact h i hi
        · refine Or.inr ⟨γ, hγ, hγS, fun i hi hiS ↦ ?_⟩
          rcases ZFSet.mem_insert_iff.mp hi with rfl | hi
          · exact (hS hiS).elim
          · exact h i hi hiS
  have hs {γ : ZFSet.{u}} (hγ : γ ∈ d) : ∃ i ∈ zfNat n, apply e i = γ := by
    obtain ⟨i, hi, h⟩ := he.2.2 γ hγ
    exact ⟨i, hi, apply_eq_of_mem (isFunction_of_isFunc he.1.1) h⟩
  rcases aux n le_rfl with h | ⟨γ, hγ, hγS, h⟩
  · left
    intro γ hγ
    obtain ⟨i, hi, rfl⟩ := hs hγ
    exact h i hi
  · refine Or.inr ⟨γ, hγ, hγS, fun δ hδ hδS ↦ ?_⟩
    obtain ⟨i, hi, rfl⟩ := hs hδ
    exact h i hi hδS

private theorem exists_upper_index {ξ₀ ξ₁ : ZFSet.{u}} (h₀ : ξ₀ ∈ aleph1In M.carrier)
    (h₁ : ξ₁ ∈ aleph1In M.carrier) : ∃ ξ ∈ aleph1In M.carrier,
      (∀ {η}, η ∈ aleph1In M.carrier → ξ ∈ η → ξ₀ ∈ η) ∧
      ∀ {η}, η ∈ aleph1In M.carrier → ξ ∈ η → ξ₁ ∈ η := by
  have hlt {ξ ξ' η : ZFSet.{u}} (hξ' : ξ' ∈ aleph1In M.carrier) (hη : η ∈ aleph1In M.carrier)
      (hs : ξ' ⊆ ξ) (h : ξ ∈ η) : ξ' ∈ η := by
    have hoη := isOrdinal_aleph1In.mem hη
    rcases (isOrdinal_aleph1In.mem hξ').mem_trichotomous hoη with h' | rfl | h'
    · exact h'
    · exact (ZFSet.mem_irrefl _ (hs h)).elim
    · exact (ZFSet.mem_asymm h (hs h')).elim
  rcases (isOrdinal_aleph1In.mem h₀).subset_total (isOrdinal_aleph1In.mem h₁) with h | h
  · exact ⟨ξ₁, h₁, fun hη ↦ hlt h₀ hη h, fun _ h ↦ h⟩
  · exact ⟨ξ₀, h₀, fun _ h ↦ h, fun hη ↦ hlt h₁ hη h⟩

/-- The set defined by the restrictions of a code to a stage. -/
private def Row (M : Set ZFSet.{u}) [TransitiveModel M] (Γ δ : ZFSet.{u}) (G : Set ZFSet.{u})
    (j : ZFSet.{u}) : Prop :=
  ∃ q, ZFSet.pair j q ∈ Γ ∧ restrict q δ ∈ G

/-- If `B` meets each approximation in an infinite set then it meets the named set in an infinite
set. -/
private theorem limit_hit {α Γ B S : ZFSet.{u}}
    (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hb hbf α hα) G)
    (hΓ : IsCode (fsIterPoset M.carrier book hb hbf α hα) Γ)
    (hS : ∀ j q, ZFSet.pair j q ∈ Γ → dom q ⊆ S) (hB : B ∈ M.carrier)
    (h0 : Often fun j ↦ j ∈ B ∧ ∃ q, ZFSet.pair j q ∈ Γ)
    (h1 : ∀ γ ∈ S, γ ∈ α → Often fun j ↦ j ∈ B ∧ Row M.carrier Γ (insert γ γ) G j) :
    Often fun j ↦ j ∈ B ∧ ∃ q ∈ G, ZFSet.pair j q ∈ Γ := by
  intro m hm
  by_contra hno
  obtain ⟨p, hp, -, hav⟩ := hΓ.exists_avoid hG hB hm hG.one_mem fun j hj hmj hjB q hq hjq ↦
    hno ⟨j, hj, hmj, hjB, q, hq, hjq⟩
  have hpα := hG.subset hp
  have hpd := (mem_fsDomain (FSCond.stage_mem hα)).mp hpα
  have hoα := FSCond.ordinal hα
  rcases exists_last M (S := S) hpd.2.2.2
    (fun γ hγ ↦ hoα.mem (FSCond.mem_dom_or_lt hα hpα hγ)) with h | ⟨γ, hγ, hγS, h⟩
  · obtain ⟨j, hj, hmj, hjB, q, hjq⟩ := h0 m hm
    refine hav j hj hmj hjB q hjq ?_
    have h02 : (∅ : ZFSet.{u}) ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
      ZFSet.mem_insert_of_mem _ (omega_subset_alephNatIn 2 ZFSet.omega_zero)
    have hr (r : ZFSet.{u}) : restrict r ∅ = ∅ :=
      (ZFSet.eq_empty _).mpr fun z hz ↦ by
        obtain ⟨-, a, ha, -⟩ := mem_restrict.mp hz
        exact ZFSet.notMem_empty a ha
    have hP0 := (fsIterPoset M.carrier book hb hbf ∅ h02).one_mem_P
    refine FSCond.compat_of_restrict (ZFSet.empty_subset _) h02 hpα (hΓ.sub j q hjq).2
      (fun γ hγ ↦ ?_) hP0 ?_ ?_
    · obtain ⟨h2, h3⟩ := ZFSet.mem_inter.mp hγ
      exact (h γ h2 (hS j q hjq h3)).elim
    · rw [hr]
      exact (fsIterPoset M.carrier book hb hbf ∅ h02).le_refl _ hP0
    · rw [hr]
      exact (fsIterPoset M.carrier book hb hbf ∅ h02).le_refl _ hP0
  · have hγα := FSCond.mem_dom_or_lt hα hpα hγ
    obtain ⟨j, hj, hmj, hjB, q, hjq, hqG⟩ := h1 γ hγS hγα m hm
    refine hav j hj hmj hjB q hjq ?_
    have hs : insert γ γ ⊆ α := fun x hx ↦ by
      rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
      · exact hγα
      · exact hoα.isTransitive _ hγα hx
    have hδ := FSCond.succ_stage hα hγα
    obtain ⟨r, hr, hrp, hrq⟩ := hG.directed hp hqG
    have hqα := (hΓ.sub j q hjq).2
    have h2 := fsIter_le_restrict hα hδ hs hrp
    have h3 := fsIter_le_restrict hα hδ hs hrq
    rw [restrict_eq_self_of_mem_fsDomain (FSCond.stage_mem hδ) (restrict_mem_fsDomain
      (FSCond.stage_mem hα) (FSCond.stage_mem hδ) hs hqα)] at h3
    exact FSCond.compat_of_restrict hs hδ hpα hqα (fun x hx ↦
      h x (ZFSet.mem_inter.mp hx).1 (hS j q hjq (ZFSet.mem_inter.mp hx).2))
      (FSCond.restrict_mem_res hG hs hδ hr).2 h2 h3

/-- The property holds at a stage if it holds in the ground model and at the successor of each
earlier stage. -/
private theorem limit {A α : ZFSet.{u}} (hA : A ∈ M.carrier)
    (h0 : EventuallySplits M.carrier A (aleph1In M.carrier))
    (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (h : ∀ γ ∈ α, ∀ (hγ : insert γ γ ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
      (K : Set ZFSet.{u}) (hK : IsGeneric (fsIterPoset M.carrier book hb hbf _ hγ) K),
      EventuallySplits (M.extend _ hK).carrier A (aleph1In M.carrier))
    {G : Set ZFSet.{u}} (hG : IsGeneric (fsIterPoset M.carrier book hb hbf α hα) G) :
    EventuallySplits (M.extend _ hG).carrier A (aleph1In M.carrier) := by
  intro x hx ho
  obtain ⟨Γ, hΓ, hΓx, S, hS, hSc, hΓS⟩ := exists_code M hb hbf hα hG hx
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have h1 : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M hb hbf α hα) hG
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hP : fsDomain M.carrier α ∈ M.carrier := (fsIterPoset M.carrier book hb hbf α hα).P_mem
  have hαM := FSCond.stage_mem hα
  have hGs : genericSet _ G ∈ (M.extend _ hG).carrier :=
    genericSet_mem_genericExtension _ hG.toIsFilter
  -- the approximation in the ground model
  let X := ZFSet.sep (fun j ↦ ∃ q ∈ fsDomain M.carrier α, ZFSet.pair j q ∈ Γ) ZFSet.omega
  have hX : X ∈ M.carrier :=
    sep_mem_of_definable (((PureDelta0.bex 1 (PureDelta0.pair_mem 1 0 3)).toDefinable1
      (M := M.carrier) [fsDomain M.carrier α, Γ] (by simp [hP, hΓ.mem])).of_iff
        fun _ _ ↦ Iff.rfl) hw
  have hXm (j : ZFSet.{u}) (hj : j ∈ ZFSet.omega.{u}) : j ∈ X ↔ ∃ q, ZFSet.pair j q ∈ Γ :=
    ZFSet.mem_sep.trans ⟨fun ⟨_, q, _, h⟩ ↦ ⟨q, h⟩, fun ⟨q, h⟩ ↦ ⟨hj, q, (hΓ.sub j q h).2, h⟩⟩
  obtain ⟨ξ₀, hξ₀, hc₀⟩ := h0 X hX (ho.mono fun j hj hjx ↦ by
    obtain ⟨q, -, hq⟩ := (hΓx j hj).mp hjx
    exact (hXm j hj).mpr ⟨q, hq⟩)
  -- the approximations at the successors of the members of the support
  have hα' : insert α α ∈ M.carrier := insert_mem hαM hαM
  let W := ZFSet.sep (fun p ↦ ∃ γ ∈ S, ∃ j ∈ ZFSet.omega.{u}, p = ZFSet.pair γ j ∧ γ ∈ α ∧
    ∃ q ∈ fsDomain M.carrier α, ZFSet.pair j q ∈ Γ ∧ ∃ δ ∈ insert α α, δ = insert γ γ ∧
      ∃ r ∈ genericSet (fsIterPoset M.carrier book hb hbf α hα) G,
        r ⊆ q ∧ ∀ z ∈ q, z ∈ r ↔ ∃ a b, z = ZFSet.pair a b ∧ a ∈ δ) (ZFSet.prod S ZFSet.omega)
  have hW : W ∈ (M.extend _ hG).carrier := by
    have hraw := PureDelta0.bex.{u} 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
      ((PureDelta0.mem 1 5).and (PureDelta0.bex 6 ((PureDelta0.pair_mem 1 0 8).and
        (PureDelta0.bex 9 ((PureDelta0.isSucc 3 0).and (PureDelta0.bex 11
          (delta0_isRestrict 0 2 1)))))))))
    refine sep_mem_of_definable ((hraw.toDefinable1 (M := (M.extend _ hG).carrier)
      [S, ZFSet.omega, α, fsDomain M.carrier α, Γ, insert α α,
        genericSet (fsIterPoset M.carrier book hb hbf α hα) G] fun z hz ↦ ?_).of_iff
          fun _ _ ↦ Iff.rfl) (prod_mem (hsub hS) (hsub hw))
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl
    exacts [hsub hS, hsub hw, hsub hαM, hsub hP, hsub hΓ.mem, hsub hα', hGs]
  have hoα := FSCond.ordinal hα
  have hle {γ : ZFSet.{u}} (hγ : γ ∈ α) : insert γ γ ⊆ α := fun x hx ↦ by
    rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
    · exact hγ
    · exact hoα.isTransitive _ hγ hx
  have hWm {γ j : ZFSet.{u}} (hγ : γ ∈ S) (hj : j ∈ ZFSet.omega.{u}) :
      ZFSet.pair γ j ∈ W ↔ γ ∈ α ∧ Row M.carrier Γ (insert γ γ) G j := by
    refine ZFSet.mem_sep.trans ⟨?_, ?_⟩
    · rintro ⟨-, γ', -, j', -, hp, hγα, q, -, hq, δ, -, rfl, r, hr, hrq⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      obtain rfl := isRestrict_iff.mp hrq
      exact ⟨hγα, q, hq, (mem_genericSet hG.subset).mp hr⟩
    · rintro ⟨hγα, q, hq, hr⟩
      have hδ : insert γ γ ∈ insert α α := FSCond.succ_mem_insert hoα hγα
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨hγ, hj⟩, γ, hγ, j, hj, rfl, hγα, q, (hΓ.sub j q hq).2, hq, _,
        hδ, rfl, _, (mem_genericSet hG.subset).mpr hr, isRestrict_iff.mpr rfl⟩
  obtain ⟨ξ₁, hξ₁, hc₁⟩ := exists_uniform_index (N := (M.extend _ hG).carrier) (A := A) (hsub hA)
    (hsub hS) (let ⟨e, he, hi⟩ := hSc; ⟨e, hsub he, hi⟩) hW fun γ hγS hoW ↦ by
      obtain ⟨j₀, hj₀, -, hj₀W⟩ := hoW ∅ ZFSet.omega_zero
      have hγα := ((hWm hγS hj₀).mp hj₀W).1
      have hδ := FSCond.succ_stage hα hγα
      have hK := fsIter_generic_restrict hb hbf hα hδ (hle hγα) hG
      let K := {p | p ∈ G ∧ p ∈ fsDomain M.carrier (insert γ γ)}
      have hsubK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
      have hKs : genericSet _ K ∈ (M.extend _ hK).carrier :=
        genericSet_mem_genericExtension _ hK.toIsFilter
      let Y := ZFSet.sep (fun j ↦ ∃ q ∈ fsDomain M.carrier α, ZFSet.pair j q ∈ Γ ∧
        ∃ r ∈ genericSet (fsIterPoset M.carrier book hb hbf _ hδ) K,
          r ⊆ q ∧ ∀ z ∈ q, z ∈ r ↔ ∃ a b, z = ZFSet.pair a b ∧ a ∈ insert γ γ) ZFSet.omega
      have hY : Y ∈ (M.extend _ hK).carrier := by
        have hraw := PureDelta0.bex.{u} 1 ((PureDelta0.pair_mem 1 0 3).and
          (PureDelta0.bex 4 (delta0_isRestrict 0 1 6)))
        refine sep_mem_of_definable ((hraw.toDefinable1 (M := (M.extend _ hK).carrier)
          [fsDomain M.carrier α, Γ, genericSet (fsIterPoset M.carrier book hb hbf _ hδ) K,
            insert γ γ] fun z hz ↦ ?_).of_iff fun _ _ ↦ Iff.rfl) (hsubK hw)
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        exacts [hsubK hP, hsubK hΓ.mem, hKs, hsubK (FSCond.stage_mem hδ)]
      have hYm (j : ZFSet.{u}) (hj : j ∈ ZFSet.omega.{u}) : j ∈ Y ↔ ZFSet.pair γ j ∈ W := by
        rw [hWm hγS hj, and_iff_right hγα]
        refine ZFSet.mem_sep.trans ⟨?_, ?_⟩
        · rintro ⟨-, q, -, hq, r, hr, hrq⟩
          obtain rfl := isRestrict_iff.mp hrq
          exact ⟨q, hq, ((mem_genericSet hK.subset).mp hr).1⟩
        · rintro ⟨q, hq, hr⟩
          have hqα := (hΓ.sub j q hq).2
          exact ⟨hj, q, hqα, hq, _, (mem_genericSet hK.subset).mpr ⟨hr, restrict_mem_fsDomain hαM
            (FSCond.stage_mem hδ) (hle hγα) hqα⟩, isRestrict_iff.mpr rfl⟩
      obtain ⟨ξ, hξ, hc⟩ := h γ hγα hδ _ hK Y hY (hoW.mono fun j hj ↦ (hYm j hj).mpr)
      rw [h1]
      exact ⟨ξ, hξ, fun η hη hlt ↦ (hc η hη hlt).congr hYm⟩
  rw [h1] at hξ₁ hc₁
  obtain ⟨ξ, hξ, hs₀, hs₁⟩ := exists_upper_index M hξ₀ hξ₁
  refine ⟨ξ, hξ, fun η hη hξη ↦ (cuts_of_sides M (P := fun j ↦ ∃ q ∈ G, ZFSet.pair j q ∈ Γ) hA
    (trans aleph1In_mem hη) fun B hB hBs ↦ ?_).congr fun j hj ↦ (hΓx j hj).symm⟩
  refine limit_hit M hb hbf hα hG hΓ hΓS hB ?_ fun γ hγS hγα ↦ ?_
  · exact ((hc₀ η hη (hs₀ hη hξη)).side hBs).mono fun j hj h ↦
      ⟨h.1, (hXm j hj).mp h.2⟩
  · refine ((hc₁ η hη (hs₁ hη hξη) γ hγS (ho.mono fun j hj hjx ↦ ?_)).side hBs).mono
      fun j hj h ↦ ⟨h.1, ((hWm hγS hj).mp h.2).2⟩
    obtain ⟨q, hqG, hq⟩ := (hΓx j hj).mp hjx
    exact (hWm hγS hj).mpr ⟨hγα, q, hq,
      (FSCond.restrict_mem_res hG (hle hγα) (FSCond.succ_stage hα hγα) hqG).1⟩

/-- One step of the iteration keeps the property. -/
private theorem step {A β : ZFSet.{u}} (hA : A ∈ M.carrier) (hβ : β ∈ aleph2In M.carrier)
    (hα : insert β β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (hgood : FSStageGood M.carrier β (fsIterLe M.carrier book β) (apply book β))
    {G : Set ZFSet.{u}} (hG : IsGeneric (fsIterPoset M.carrier book hb hbf _ hα) G)
    (hK : IsGeneric (FSBook.before M hb hbf hβ) (FSCond.res M.carrier G β))
    {e : ZFSet.{u}} (he : e ∈ (M.extend _ hK).carrier)
    (hcopy : IsCopy (M.extend _ hK).carrier (fsEvalRel M.carrier (apply book β)
      (genericSet (FSBook.before M hb hbf hβ) (FSCond.res M.carrier G β))) (aleph1In M.carrier) e)
    (h : EventuallySplits (M.extend _ hK).carrier A (aleph1In M.carrier)) :
    EventuallySplits (M.extend _ hG).carrier A (aleph1In M.carrier) := by
  intro x hx ho
  obtain ⟨Γ, hΓ, hΓx, -⟩ := exists_code M hb hbf hα hG hx
  let P := fsIterPoset M.carrier book hb hbf (insert β β) hα
  let K := FSCond.res M.carrier G β
  let N := (M.extend _ hK).carrier
  let R := fsEvalRel M.carrier (apply book β) (genericSet (FSBook.before M hb hbf hβ) K)
  have hsub : M.carrier ⊆ N := subset_genericExtension _ hK.one_mem
  have hO : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have h1 : aleph1In N = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M hb hbf β (ZFSet.mem_insert_of_mem _ hβ)) hK
  have hKs : genericSet (FSBook.before M hb hbf hβ) K ∈ N :=
    genericSet_mem_genericExtension _ hK.toIsFilter
  have hββ : β ⊆ insert β β := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hβ' := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hβ
  have hαM := FSCond.stage_mem hα
  have hfn {p : ZFSet.{u}} (hp : p ∈ P.P) := ((mem_fsDomain hαM).mp hp).2.2.1
  have hval {p ξ : ZFSet.{u}} (hp : p ∈ P.P) (h : ZFSet.pair β ξ ∈ p) : ξ ∈ aleph1In M.carrier :=
    (ZFSet.pair_mem_prod.mp (((mem_fsDomain hαM).mp hp).2.1 h)).2
  have hRO : R ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) := ZFSet.sep_subset
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
  -- the two relations between numbers and conditions of the last iterand
  let Neg := ZFSet.sep (fun x ↦ ∃ j ∈ ZFSet.omega.{u}, ∃ ξ ∈ aleph1In M.carrier,
    x = ZFSet.pair j ξ ∧ ∃ p ∈ P.P, (∃ r ∈ genericSet (FSBook.before M hb hbf hβ) K,
      r ⊆ p ∧ ∀ z ∈ p, z ∈ r ↔ ∃ a b, z = ZFSet.pair a b ∧ a ∈ β) ∧ ZFSet.pair β ξ ∈ p ∧
      ∀ q ∈ P.P, ZFSet.pair j q ∈ Γ → ¬ ∃ s ∈ P.P, ZFSet.pair s p ∈ P.le ∧ ZFSet.pair s q ∈ P.le)
    (ZFSet.prod ZFSet.omega (aleph1In M.carrier))
  let Pos := ZFSet.sep (fun x ↦ ∃ j ∈ ZFSet.omega.{u}, ∃ ξ ∈ aleph1In M.carrier,
    x = ZFSet.pair j ξ ∧ ∃ p ∈ P.P, restrict p β ∈ K ∧ ZFSet.pair β ξ ∈ p ∧
      ∃ q, ZFSet.pair j q ∈ Γ ∧ P.Le p q) (ZFSet.prod ZFSet.omega (aleph1In M.carrier))
  have hNeg : Neg ∈ N := by
    have hraw := PureDelta0.bex.{u} 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
      (PureDelta0.bex 5 ((PureDelta0.bex 7 (delta0_isRestrict 0 1 9)).and
        ((PureDelta0.pair_mem 8 1 0).and (PureDelta0.ball 6 ((PureDelta0.pair_mem 3 0 10).imp
          (PureDelta0.bex 7 ((PureDelta0.pair_mem 0 2 12).and
            (PureDelta0.pair_mem 0 1 12))).not)))))))
    refine sep_mem_of_definable ((hraw.toDefinable1 (M := N) [ZFSet.omega, aleph1In M.carrier,
      P.P, genericSet (FSBook.before M hb hbf hβ) K, β, Γ, P.le] fun z hz ↦ ?_).of_iff
        fun _ _ ↦ Iff.rfl) (prod_mem (hsub hw) (hsub hO))
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl
    exacts [hsub hw, hsub hO, hsub P.P_mem, hKs, hsub (FSCond.stage_mem hβ'), hsub hΓ.mem,
      hsub P.le_mem]
  have hNegm {j ξ : ZFSet.{u}} : ZFSet.pair j ξ ∈ Neg ↔ j ∈ ZFSet.omega.{u} ∧ ∃ p ∈ P.P,
      restrict p β ∈ K ∧ ZFSet.pair β ξ ∈ p ∧ ∀ q, ZFSet.pair j q ∈ Γ → ¬ P.Compat p q := by
    refine ZFSet.mem_sep.trans ⟨?_, ?_⟩
    · rintro ⟨-, j', hj, ξ', -, hp, p, hpP, ⟨r, hr, hrp⟩, hξ, hq⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      obtain rfl := isRestrict_iff.mp hrp
      exact ⟨hj, p, hpP, (mem_genericSet hK.subset).mp hr, hξ,
        fun q hjq ↦ hq q (hΓ.sub j q hjq).2 hjq⟩
    · rintro ⟨hj, p, hpP, hr, hξ, hq⟩
      have hξ1 := hval hpP hξ
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨hj, hξ1⟩, j, hj, ξ, hξ1, rfl, p, hpP,
        ⟨_, (mem_genericSet hK.subset).mpr hr, isRestrict_iff.mpr rfl⟩, hξ, fun q _ ↦ hq q⟩
  have hPosm {j ξ : ZFSet.{u}} : ZFSet.pair j ξ ∈ Pos ↔ j ∈ ZFSet.omega.{u} ∧ ∃ p ∈ P.P,
      restrict p β ∈ K ∧ ZFSet.pair β ξ ∈ p ∧ ∃ q, ZFSet.pair j q ∈ Γ ∧ P.Le p q := by
    refine ZFSet.mem_sep.trans ⟨?_, ?_⟩
    · rintro ⟨-, j', hj, ξ', -, hp, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact ⟨hj, h⟩
    · rintro ⟨hj, p, hpP, hr, hξ, hq⟩
      have hξ1 := hval hpP hξ
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨hj, hξ1⟩, j, hj, ξ, hξ1, rfl, p, hpP, hr, hξ, hq⟩
  -- extension of one condition, or of two, to a prescribed last value
  have hext {p q ξ η ζ : ZFSet.{u}} (hp : p ∈ P.P) (hq : q ∈ P.P) (hpK : restrict p β ∈ K)
      (hqK : restrict q β ∈ K) (hpξ : ZFSet.pair β ξ ∈ p) (hqη : ZFSet.pair β η ∈ q)
      (h1 : ZFSet.pair ζ ξ ∈ R) (h2 : ZFSet.pair ζ η ∈ R) : ∃ w ∈ P.P, restrict w β ∈ K ∧
        ZFSet.pair β ζ ∈ w ∧ P.Le w p ∧ P.Le w q := by
    refine FSCond.exists_ext (hβ := hβ) hK hp hq hpK hqK
      (ZFSet.pair_mem_prod.mp (hRO h1)).1 (fun _ ↦ ?_) fun _ ↦ ?_
    · rwa [apply_eq_of_mem (hfn hp) hpξ]
    · rwa [apply_eq_of_mem (hfn hq) hqη]
  have hpass {p : ZFSet.{u}} (hp : p ∈ P.P) (hpK : restrict p β ∈ K) :
      ∃ w ∈ P.P, restrict w β ∈ K ∧ P.Le w p ∧ ∃ ξ, ZFSet.pair β ξ ∈ w ∧
        (ZFSet.pair β ξ ∈ p ∨ β ∉ dom p ∧ ξ = ∅) := by
    by_cases hd : β ∈ dom p
    · obtain ⟨ξ, hξ⟩ := mem_dom.mp hd
      exact ⟨p, hp, hpK, P.le_refl p hp, ξ, hξ, Or.inl hξ⟩
    · obtain ⟨w, hw, hwK, hwβ, hwp, -⟩ := FSCond.exists_ext (hβ := hβ) (hα := hα) hK hp hp hpK hpK
        h0 (fun h ↦ (hd h).elim) fun h ↦ (hd h).elim
      exact ⟨w, hw, hwK, hwp, ∅, hwβ, Or.inr ⟨hd, rfl⟩⟩
  obtain ⟨p₀, hp₀, hinf⟩ := hΓ.exists_forces_often hG (ho.mono fun j hj hjx ↦ (hΓx j hj).mp hjx)
  have hres {p : ZFSet.{u}} (hp : p ∈ G) : restrict p β ∈ K :=
    FSCond.restrict_mem_res hG hββ hβ' hp
  have hp₀P := hG.subset hp₀
  obtain ⟨p₁, hp₁, hp₁K, hp₁₀, ξ₀, hξ₀, hξ₀'⟩ := hpass hp₀P (hres hp₀)
  have hξ₀1 := hval hp₁ hξ₀
  -- every condition below `ξ₀` allows arbitrarily large members
  have hex (ξ : ZFSet.{u}) (hξ : ZFSet.pair ξ ξ₀ ∈ R) (m : ZFSet.{u}) (hm : m ∈ ZFSet.omega.{u}) :
      ∃ η, ZFSet.pair η ξ ∈ R ∧ ∃ j ∈ ZFSet.omega.{u}, m ∈ j ∧ ZFSet.pair j η ∈ Pos := by
    obtain ⟨p, hp, hpK, hpξ, hpp₁, -⟩ := hext hp₁ hp₁ hp₁K hp₁K hξ₀ hξ₀ hξ hξ
    let D := ZFSet.sep (fun u ↦ ∃ r ∈ P.P, ZFSet.pair r p ∈ P.le ∧
      (∃ j ∈ ZFSet.omega.{u}, m ∈ j ∧ ∃ q ∈ P.P, ZFSet.pair j q ∈ Γ ∧ ZFSet.pair r q ∈ P.le) ∧
      (u ⊆ r ∧ ∀ z ∈ r, z ∈ u ↔ ∃ a b, z = ZFSet.pair a b ∧ a ∈ β)) (fsDomain M.carrier β)
    have hPβ : fsDomain M.carrier β ∈ M.carrier := (FSBook.before M hb hbf hβ).P_mem
    have hD : D ∈ M.carrier := by
      have hraw := PureDelta0.bex.{u} 1 ((PureDelta0.pair_mem 0 3 4).and
        ((PureDelta0.bex 5 ((PureDelta0.mem 7 0).and (PureDelta0.bex 3
          ((PureDelta0.pair_mem 1 0 9).and (PureDelta0.pair_mem 2 0 6))))).and
            (delta0_isRestrict 1 0 8)))
      refine sep_mem_of_definable ((hraw.toDefinable1 (M := M.carrier) [P.P, p, P.le, ZFSet.omega,
        m, Γ, β] fun z hz ↦ ?_).of_iff fun _ _ ↦ Iff.rfl) hPβ
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl
      exacts [P.P_mem, trans P.P_mem hp, P.le_mem, hw, trans hw hm, hΓ.mem, FSCond.stage_mem hβ']
    obtain ⟨v, hv, hvD, -⟩ := hK.meets_denseBelow hpK hD fun v hv hvp ↦ by
      obtain ⟨hr, hrv, -, hrp⟩ := fsIter_compat_of_le_restrict hα hβ' hββ hp hv hvp
      obtain ⟨j, hj, hmj, q, hjq, s, hs, hsr, hsq⟩ := hinf m hm _ hr
        (P.le_trans hrp (P.le_trans hpp₁ hp₁₀))
      have hsv := fsIter_le_restrict hα hβ' hββ hsr
      rw [hrv] at hsv
      have hsv : (FSBook.before M hb hbf hβ).Le (restrict s β) v := hsv
      exact ⟨restrict s β, ZFSet.mem_sep.mpr ⟨hsv.mem_left, s, hs,
        P.le_trans hsr hrp, ⟨j, hj, hmj, q, (hΓ.sub j q hjq).2, hjq, hsq⟩,
          isRestrict_iff.mpr rfl⟩, hsv⟩
    obtain ⟨-, r, hr, hrp, ⟨j, hj, hmj, q, hq, hjq, hrq⟩, hvr⟩ := ZFSet.mem_sep.mp hvD
    obtain rfl := isRestrict_iff.mp hvr
    obtain ⟨η, hη, hηξ⟩ := FSCond.last_rel (hβ := hβ) hK hgood hrp hv hpξ
    exact ⟨η, hηξ, j, hj, hmj, hPosm.mpr ⟨hj, r, hr, hv, hη, q, hjq, hrq⟩⟩
  obtain ⟨V, hV, W, hW, htest⟩ := exists_test_sets hcopy (hsub hO) he hNeg (Pos := Pos)
    (fun j ξ η hξ hηξ ↦ by
      obtain ⟨hj, p, hp, hpK, hpξ, hq⟩ := hNegm.mp hξ
      obtain ⟨w, hw, hwK, hwη, hwp, -⟩ := hext hp hp hpK hpK hpξ hpξ hηξ hηξ
      exact hNegm.mpr ⟨hj, w, hw, hwK, hwη, fun q hjq ⟨s, hs, hsw, hsq⟩ ↦
        hq q hjq ⟨s, hs, P.le_trans hsw hwp, hsq⟩⟩)
    (fun j ξ η hξ hηξ ↦ by
      obtain ⟨hj, p, hp, hpK, hpξ, q, hjq, hpq⟩ := hPosm.mp hξ
      obtain ⟨w, hw, hwK, hwη, hwp, -⟩ := hext hp hp hpK hpK hpξ hpξ hηξ hηξ
      exact hPosm.mpr ⟨hj, w, hw, hwK, hwη, q, hjq, P.le_trans hwp hpq⟩)
    (fun j ξ hξ hξ' ↦ by
      obtain ⟨hj, p, hp, hpK, hpξ, hq⟩ := hNegm.mp hξ
      obtain ⟨-, p', hp', hpK', hpξ', q, hjq, hpq⟩ := hPosm.mp hξ'
      have hr := hcopy.refl (hval hp hpξ)
      obtain ⟨w, hw, -, -, hwp, hwp'⟩ := hext hp hp' hpK hpK' hpξ hpξ' hr hr
      exact hq q hjq ⟨w, hw, hwp, P.le_trans hwp' hpq⟩) hRO hex
  have h' : EventuallySplits N A (aleph1In N) := h1.symm ▸ h
  obtain ⟨ξ₁, hξ₁, hc₁⟩ := h'.sections (hsub hA) FS_mem isCountableIn_finSeqs_omega hV
  obtain ⟨ξ₂, hξ₂, hc₂⟩ := h'.sections (hsub hA) FS_mem isCountableIn_finSeqs_omega hW
  rw [h1] at hξ₁ hc₁ hξ₂ hc₂
  obtain ⟨ξ, hξ, hs₁, hs₂⟩ := exists_upper_index M hξ₁ hξ₂
  refine ⟨ξ, hξ, fun η hη hξη ↦ (cuts_of_sides M (P := fun j ↦ ∃ q ∈ G, ZFSet.pair j q ∈ Γ) hA
    (trans hO hη) fun B hB hBs ↦ ?_).congr fun j hj ↦ (hΓx j hj).symm⟩
  intro m hm
  by_contra hno
  obtain ⟨p, hp, hpp₀, hav⟩ := hΓ.exists_avoid hG hB hm hp₀ fun j hj hmj hjB q hq hjq ↦
    hno ⟨j, hj, hmj, hjB, q, hq, hjq⟩
  obtain ⟨w, hw, hwK, hwp, ζ, hζ, hζ'⟩ := hpass (hG.subset hp) (hres hp)
  have hζ1 := hval hw hζ
  have hζξ : ZFSet.pair ζ ξ₀ ∈ R := by
    rcases hξ₀' with hd | ⟨-, rfl⟩
    · obtain ⟨ζ', hζw, hrel⟩ := FSCond.last_rel (hβ := hβ) hK hgood (P.le_trans hwp hpp₀) hwK hd
      rwa [(hfn hw).2 _ _ _ hζ hζw]
    · exact hcopy.le_zero h0 hζ1
  obtain ⟨j, hjB, hmj, hjn⟩ := htest (B ∩ ZFSet.omega)
    (fun i hi ho ↦ ((hc₁ η hη (hs₁ hη hξη) i hi ho).side hBs).mono fun j hj h ↦
      ⟨ZFSet.mem_inter.mpr ⟨h.1, hj⟩, h.2⟩)
    (fun i hi ho ↦ ((hc₂ η hη (hs₂ hη hξη) i hi ho).side hBs).mono fun j hj h ↦
      ⟨ZFSet.mem_inter.mpr ⟨h.1, hj⟩, h.2⟩) ζ hζξ m hm
  obtain ⟨hjB, hj⟩ := ZFSet.mem_inter.mp hjB
  exact hjn (hNegm.mpr ⟨hj, w, hw, hwK, hζ, fun q hjq ⟨s, hs, hsw, hsq⟩ ↦
    hav j hj hmj hjB q hjq ⟨s, hs, P.le_trans hsw hwp, hsq⟩⟩)

/-- An eventually splitting sequence of the ground model remains eventually splitting at every
stage of an iteration of Hechler forcing. -/
theorem eventuallySplits_iteration {A : ZFSet.{u}} (hA : A ∈ M.carrier)
    (h0 : EventuallySplits M.carrier A (aleph1In M.carrier))
    (hbook : ∀ (β : ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier),
      FSStageGood M.carrier β (fsIterLe M.carrier book β) (apply book β) ∧
      ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (FSBook.before M hb hbf hβ) K),
        ∃ e ∈ (M.extend _ hK).carrier, IsCopy (M.extend _ hK).carrier
          (fsEvalRel M.carrier (apply book β) (genericSet (FSBook.before M hb hbf hβ) K))
          (aleph1In M.carrier) e)
    (α : ZFSet.{u}) (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (G : Set ZFSet.{u}) (hG : IsGeneric (fsIterPoset M.carrier book hb hbf α hα) G) :
    EventuallySplits (M.extend _ hG).carrier A (aleph1In M.carrier) := by
  induction α using ZFSet.inductionOn generalizing G with
  | h α ih =>
    refine limit M hb hbf hA h0 hα (fun β hβα hδ K hK ↦ ?_) hG
    have hβ := FSCond.stage_sub hα hβα
    have hβ' := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hβ
    have hL := fsIter_generic_restrict hb hbf hδ hβ' (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hK
    obtain ⟨e, he, hc⟩ := (hbook β hβ).2 _ hL
    exact step M hb hbf hA hβ hδ (hbook β hβ).1 hK hL he hc (ih β hβα hβ' _ hL)

end Iteration

end Hechler

end TopologyByExample.Forcing
