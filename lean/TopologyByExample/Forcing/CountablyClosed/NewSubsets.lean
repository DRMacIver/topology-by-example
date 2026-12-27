/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.AlephOneUnions
public import TopologyByExample.Forcing.Cardinals.CountableSubsets
public import TopologyByExample.Forcing.Cardinals.FunctionsGCH
public import TopologyByExample.Forcing.Cohen.Inclusion
public import TopologyByExample.Forcing.Cohen.Power
public import TopologyByExample.Forcing.Cohen.Size
public import TopologyByExample.Forcing.Combinatorics.Club
public import TopologyByExample.Forcing.CountablyClosed.AddSubsets
public import TopologyByExample.Forcing.CountablyClosed.Basic
public import TopologyByExample.Forcing.MartinAxiom.Statement
public import TopologyByExample.Forcing.Model.ChoiceRecursion
public import TopologyByExample.Forcing.Preservation.CountablyClosed
public import TopologyByExample.Forcing.Preservation.NiceNames

/-!
# New subsets of `ω₁`

The poset of countable partial functions on `κ × ω₁` adds `κ` subsets of `ω₁`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section

section AddOmega1Aleph2CC

variable {M : Set ZFSet.{u}} [TransitiveModel M]

private theorem addOmega1_dense_split_pair {κ ξ₁ ξ₂ : ZFSet.{u}}
    (hκM : κ ∈ M) (hξ₁ : ξ₁ ∈ κ) (hξ₂ : ξ₂ ∈ κ) (hne : ξ₁ ≠ ξ₂) :
    let D := ZFSet.sep (fun p => ∃ α ∈ aleph1In M,
      ZFSet.pair (ZFSet.pair ξ₁ α) (zfNat.{u} 1) ∈ p ∧
      ZFSet.pair (ZFSet.pair ξ₂ α) (zfNat.{u} 0) ∈ p) (addOmega1Poset M κ hκM).P
    D ∈ M ∧ (addOmega1Poset M κ hκM).IsDense D := by
  let poset := addOmega1Poset M κ hκM
  have hTransM := TransitiveModel.trans (M := M)
  have hWM : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M' : aleph1In M ∈ M := aleph1In_mem
  have h0M : zfNat.{u} 0 ∈ M := hTransM hWM (zfNat_mem_omega 0)
  have h1NumM : zfNat.{u} 1 ∈ M := hTransM hWM (zfNat_mem_omega 1)
  have h2NumM : zfNat.{u} 2 ∈ M := hTransM hWM (zfNat_mem_omega 2)
  let D := ZFSet.sep (fun p => ∃ α ∈ aleph1In M,
    ZFSet.pair (ZFSet.pair ξ₁ α) (zfNat.{u} 1) ∈ p ∧
    ZFSet.pair (ZFSet.pair ξ₂ α) (zfNat.{u} 0) ∈ p) poset.P
  have hDM : D ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1,
          (∃ z ∈ ρ 0, ∃ q ∈ z, ∃ u ∈ q, z = ZFSet.pair u (ρ 4) ∧ u = ZFSet.pair (ρ 2) α) ∧
          (∃ z ∈ ρ 0, ∃ q ∈ z, ∃ u ∈ q, z = ZFSet.pair u (ρ 5) ∧ u = ZFSet.pair (ρ 3) α)) :=
      PureDelta0.bex 1
        ((PureDelta0.bex 1 (PureDelta0.bex 0 (PureDelta0.bex 0
          ((PureDelta0.isPair 0 8 2).and (PureDelta0.isPair 6 3 0))))).and
         (PureDelta0.bex 1 (PureDelta0.bex 0 (PureDelta0.bex 0
          ((PureDelta0.isPair 0 9 2).and (PureDelta0.isPair 7 3 0))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [aleph1In M, ξ₁, ξ₂, zfNat.{u} 1, zfNat.{u} 0] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl
        · exact h1M'
        · exact hTransM hκM hξ₁
        · exact hTransM hκM hξ₂
        · exact h1NumM
        · exact h0M)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_) poset.P_mem
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine exists_congr fun α => and_congr_right fun _ => and_congr ?_ ?_
    · exact ⟨by rintro ⟨z, hz, _, _, u, _, rfl, rfl⟩; exact hz, fun hz =>
        ⟨_, hz, {ZFSet.pair ξ₁ α}, ZFSet.mem_pair.mpr (Or.inl rfl), ZFSet.pair ξ₁ α,
          ZFSet.mem_singleton.mpr rfl, rfl, rfl⟩⟩
    · exact ⟨by rintro ⟨z, hz, _, _, u, _, rfl, rfl⟩; exact hz, fun hz =>
        ⟨_, hz, {ZFSet.pair ξ₂ α}, ZFSet.mem_pair.mpr (Or.inl rfl), ZFSet.pair ξ₂ α,
          ZFSet.mem_singleton.mpr rfl, rfl, rfl⟩⟩
  refine ⟨hDM, fun p hpP => ?_⟩
  obtain ⟨hpM, hpSub, hpFn, hpDomCnt⟩ := (mem_addOmega1Poset_P hκM).mp hpP
  let used := ZFSet.sep (fun α => ZFSet.pair ξ₁ α ∈ dom p ∨ ZFSet.pair ξ₂ α ∈ dom p) (aleph1In M)
  have hUsedM : used ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∃ z ∈ ρ 1, ∃ b ∈ ρ 4, z = ZFSet.pair (ZFSet.pair (ρ 2) (ρ 0)) b) ∨
        (∃ z ∈ ρ 1, ∃ b ∈ ρ 4, z = ZFSet.pair (ZFSet.pair (ρ 3) (ρ 0)) b)) :=
      have hPP (a b c z : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ρ z = ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ c)) :=
        (PureDelta0.bex_pair z ((PureDelta0.isPair (a + 2) (b + 2) 1).and
          (PureDelta0.eq 0 (c + 2)))).of_iff fun ρ =>
          ⟨fun ⟨u, w, huw, hu, hw⟩ => by
            simp only [envCons_zero, envCons_succ] at hu hw; rw [huw, hu, hw],
           fun h => ⟨ZFSet.pair (ρ a) (ρ b), ρ c, h, rfl, rfl⟩⟩
      (PureDelta0.bex 1 (PureDelta0.bex 5 (hPP 4 2 0 1))).or
        (PureDelta0.bex 1 (PureDelta0.bex 5 (hPP 5 2 0 1)))
    have hD1 := hRaw.toDefinable1 (M := M) [p, ξ₁, ξ₂, zfNat.{u} 2] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl
      · exact hpM
      · exact hTransM hκM hξ₁
      · exact hTransM hκM hξ₂
      · exact h2NumM)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_) h1M'
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
      mem_dom]
    refine or_congr ⟨fun ⟨z, hzp, b, _, hEq⟩ => ⟨b, hEq ▸ hzp⟩,
        fun ⟨b, hb⟩ => ⟨_, hb, b, (ZFSet.pair_mem_prod.mp (hpSub hb)).2, rfl⟩⟩
      ⟨fun ⟨z, hzp, b, _, hEq⟩ => ⟨b, hEq ▸ hzp⟩,
        fun ⟨b, hb⟩ => ⟨_, hb, b, (ZFSet.pair_mem_prod.mp (hpSub hb)).2, rfl⟩⟩
  have hUsedCnt : IsCountableIn M used := by
    let domP0 := ZFSet.sep (fun x => ∃ α ∈ used, x = ZFSet.pair ξ₁ α ∨ x = ZFSet.pair ξ₂ α)
      (dom p)
    have hDP0M : domP0 ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ α ∈ ρ 1, ρ 0 = ZFSet.pair (ρ 2) α ∨ ρ 0 = ZFSet.pair (ρ 3) α) :=
        PureDelta0.bex 1 ((PureDelta0.isPair 3 0 1).or (PureDelta0.isPair 4 0 1))
      have hD1 := hRaw.toDefinable1 (M := M) [used, ξ₁, ξ₂] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl
        · exact hUsedM
        · exact hTransM hκM hξ₁
        · exact hTransM hκM hξ₂)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) (dom_mem hpM)
    let surj' := ZFSet.sep (fun pr => ∃ x ∈ domP0, ∃ α ∈ used, pr = ZFSet.pair x α ∧
      (x = ZFSet.pair ξ₁ α ∨ x = ZFSet.pair ξ₂ α)) (ZFSet.prod domP0 used)
    have hSurj'M : surj' ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ x ∈ ρ 1, ∃ α ∈ ρ 2, ρ 0 = ZFSet.pair x α ∧
            (x = ZFSet.pair (ρ 3) α ∨ x = ZFSet.pair (ρ 4) α)) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.isPair 5 0 1).or (PureDelta0.isPair 6 0 1))))
      have hD1 := hRaw.toDefinable1 (M := M) [domP0, used, ξ₁, ξ₂] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        · exact hDP0M
        · exact hUsedM
        · exact hTransM hκM hξ₁
        · exact hTransM hκM hξ₂)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hDP0M hUsedM)
    refine isCountableIn_of_hasSurjectionIn hUsedM hDP0M
      ⟨surj', hSurj'M, ⟨ZFSet.sep_subset, fun x hx => ?_⟩, fun α hα => ?_⟩
      (isCountableIn_of_subset hDP0M (dom_mem hpM) ZFSet.sep_subset hpDomCnt)
    · obtain ⟨_, α, hαU, hEq⟩ := ZFSet.mem_sep.mp hx
      refine ⟨α, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hαU⟩,
        x, hx, α, hαU, rfl, hEq⟩, fun α' hα' => ?_⟩
      obtain ⟨_, _, _, _, _, hP, hEq'⟩ := ZFSet.mem_sep.mp hα'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP
      rcases hEq with rfl | rfl <;> rcases hEq' with h | h
      · exact (ZFSet.pair_inj.mp h).2.symm
      · exact (hne (ZFSet.pair_inj.mp h).1).elim
      · exact (hne (ZFSet.pair_inj.mp h).1.symm).elim
      · exact (ZFSet.pair_inj.mp h).2.symm
    · obtain ⟨_, h1 | h2⟩ := ZFSet.mem_sep.mp hα
      · have hx : ZFSet.pair ξ₁ α ∈ domP0 := ZFSet.mem_sep.mpr ⟨h1, α, hα, Or.inl rfl⟩
        exact ⟨_, hx, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hα⟩,
          _, hx, α, hα, rfl, Or.inl rfl⟩⟩
      · have hx : ZFSet.pair ξ₂ α ∈ domP0 := ZFSet.mem_sep.mpr ⟨h2, α, hα, Or.inr rfl⟩
        exact ⟨_, hx, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hα⟩,
          _, hx, α, hα, rfl, Or.inr rfl⟩⟩
  obtain ⟨α, hα1, hαFresh⟩ : ∃ α ∈ aleph1In M, α ∉ used := by
    by_contra hAll; push Not at hAll
    exact not_isCountableIn_aleph1In (isCountableIn_of_subset h1M' hUsedM hAll hUsedCnt)
  have hαM := hTransM h1M' hα1
  have hNot1 : ZFSet.pair ξ₁ α ∉ dom p := fun h => hαFresh (ZFSet.mem_sep.mpr ⟨hα1, Or.inl h⟩)
  have hNot2 : ZFSet.pair ξ₂ α ∉ dom p := fun h => hαFresh (ZFSet.mem_sep.mpr ⟨hα1, Or.inr h⟩)
  let e1 := ZFSet.pair (ZFSet.pair ξ₁ α) (zfNat.{u} 1)
  let e2 := ZFSet.pair (ZFSet.pair ξ₂ α) (zfNat.{u} 0)
  let q := insert e1 (insert e2 p)
  have he1M : e1 ∈ M :=
    TransitiveModel.pair_mem (TransitiveModel.pair_mem (hTransM hκM hξ₁) hαM) h1NumM
  have he2M : e2 ∈ M :=
    TransitiveModel.pair_mem (TransitiveModel.pair_mem (hTransM hκM hξ₂) hαM) h0M
  have hqM : q ∈ M := TransitiveModel.insert_mem he1M (TransitiveModel.insert_mem he2M hpM)
  have hqSub : q ⊆ ZFSet.prod (ZFSet.prod κ (aleph1In M)) (zfNat.{u} 2) := by
    intro z hz
    rcases ZFSet.mem_insert_iff.mp hz with rfl | hz'
    · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ₁, hα1⟩,
        zfNat_mem_iff.mpr (by omega)⟩
    · rcases ZFSet.mem_insert_iff.mp hz' with rfl | hzp
      · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ₂, hα1⟩,
          zfNat_mem_iff.mpr (by omega)⟩
      · exact hpSub hzp
  have hqFn : IsFunction q := by
    refine ⟨fun z hz => by
        rcases ZFSet.mem_insert_iff.mp hz with rfl | hz'
        · exact ⟨_, _, rfl⟩
        · rcases ZFSet.mem_insert_iff.mp hz' with rfl | hzp
          · exact ⟨_, _, rfl⟩
          · exact hpFn.1 z hzp,
      fun x y₁ y₂ h1 h2 => ?_⟩
    rcases ZFSet.mem_insert_iff.mp h1 with h1 | h1 <;>
      rcases ZFSet.mem_insert_iff.mp h2 with h2 | h2
    · exact (ZFSet.pair_inj.mp (h1.trans h2.symm)).2
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
      rcases ZFSet.mem_insert_iff.mp h2 with h2 | h2
      · exact (hne (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp h2).1).1).elim
      · exact (hNot1 (mem_dom.mpr ⟨y₂, h2⟩)).elim
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
      rcases ZFSet.mem_insert_iff.mp h1 with h1 | h1
      · exact (hne (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp h1).1).1).elim
      · exact (hNot1 (mem_dom.mpr ⟨y₁, h1⟩)).elim
    · rcases ZFSet.mem_insert_iff.mp h1 with h1 | h1 <;>
        rcases ZFSet.mem_insert_iff.mp h2 with h2 | h2
      · exact (ZFSet.pair_inj.mp (h1.trans h2.symm)).2
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1; exact (hNot2 (mem_dom.mpr ⟨y₂, h2⟩)).elim
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2; exact (hNot2 (mem_dom.mpr ⟨y₁, h1⟩)).elim
      · exact hpFn.2 x y₁ y₂ h1 h2
  have hDomqEq : dom q = insert (ZFSet.pair ξ₁ α) (insert (ZFSet.pair ξ₂ α) (dom p)) := by
    ext x; simp only [mem_dom, q, ZFSet.mem_insert_iff]
    constructor
    · rintro ⟨y, h | h | h⟩
      · exact Or.inl (ZFSet.pair_inj.mp h).1
      · exact Or.inr (Or.inl (ZFSet.pair_inj.mp h).1)
      · exact Or.inr (Or.inr ⟨y, h⟩)
    · rintro (rfl | rfl | ⟨y, hy⟩)
      · exact ⟨zfNat 1, Or.inl rfl⟩
      · exact ⟨zfNat 0, Or.inr (Or.inl rfl)⟩
      · exact ⟨y, Or.inr (Or.inr hy)⟩
  have hqDomCnt : IsCountableIn M (dom q) := by
    rw [hDomqEq]
    exact isCountableIn_insert (TransitiveModel.pair_mem (hTransM hκM hξ₁) hαM)
      (TransitiveModel.insert_mem (TransitiveModel.pair_mem (hTransM hκM hξ₂) hαM) (dom_mem hpM))
      (isCountableIn_insert (TransitiveModel.pair_mem (hTransM hκM hξ₂) hαM) (dom_mem hpM)
        hpDomCnt)
  have hqP : q ∈ poset.P := (mem_addOmega1Poset_P hκM).mpr ⟨hqM, hqSub, hqFn, hqDomCnt⟩
  exact ⟨q, ZFSet.mem_sep.mpr ⟨hqP, α, hα1, ZFSet.mem_insert _ _,
    ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)⟩,
    (addOmega1Poset_le_iff hκM).mpr ⟨hqP, hpP, fun z hz =>
      ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ hz)⟩⟩

/-- Forcing over `M : CTM` with `Add(ω₁, κ)` produces an injection `κ ↪ 𝒫^{M[G]}(ω₁^{M[G]})` in
`M[G]`. -/
theorem addOmega1Poset_adds_kappa_subsets (M : CTM.{u}) {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (addOmega1Poset M.carrier κ hκM) G) :
    let MG := (M.extend (addOmega1Poset M.carrier κ hκM) hG).carrier
    HasInjectionIn MG κ (TransitiveModel.powersetIn MG (aleph1In MG)) := by
  let poset := addOmega1Poset M.carrier κ hκM
  let MG := (M.extend poset hG).carrier
  have hClosed : IsCountablyClosedIn M.carrier poset := addOmega1Poset_isCountablyClosed hκM
  have h1Eq : aleph1In MG = aleph1In M.carrier := countablyClosed_aleph1In_eq M poset hClosed hG
  have hκMG : κ ∈ MG := subset_genericExtension poset hG.one_mem hκM
  have hGSetMG : genericSet poset G ∈ MG := genericSet_mem_genericExtension poset hG.toIsFilter
  have hMemGSet : ∀ p, p ∈ genericSet poset G ↔ p ∈ G := fun p => mem_genericSet hG.subset
  -- `U = ⋃ G ∈ MG` is a partial function `(κ × ω₁^M) ⇀ 2`.
  have : TransitiveModel MG := (M.extend poset hG).model
  have hTransMG := TransitiveModel.trans (M := MG)
  have hNeMG := TransitiveModel.nonempty (M := MG)
  have hW : ZFSet.omega.{u} ∈ MG := TransitiveModel.omega_mem
  have h1MG : aleph1In MG ∈ MG := aleph1In_mem
  have h1M : aleph1In M.carrier ∈ MG := h1Eq ▸ h1MG
  have hOneMG : zfNat.{u} 1 ∈ MG := hTransMG hW (zfNat_mem_omega 1)
  have hU_MG : ZFSet.sUnion (genericSet poset G) ∈ MG := TransitiveModel.sUnion_mem hGSetMG
  let U := ZFSet.sUnion (genericSet poset G)
  have hP1MG := TransitiveModel.powersetIn_mem (M := MG) h1MG
  -- Define `Φ : κ → 𝒫^{MG}(ω₁^{MG})` sending `ξ ↦ { α ∈ ω₁^{MG} | pair (pair ξ α) 1 ∈ U }`.
  let Φ := ZFSet.sep (fun pr => ∃ ξ ∈ κ, ∃ S ∈ TransitiveModel.powersetIn MG (aleph1In MG),
    pr = ZFSet.pair ξ S ∧ ∀ α ∈ aleph1In MG,
      α ∈ S ↔ ZFSet.pair (ZFSet.pair ξ α) (zfNat.{u} 1) ∈ U)
    (ZFSet.prod κ (TransitiveModel.powersetIn MG (aleph1In MG)))
  have hΦM : Φ ∈ MG := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=pr, 1=κ, 2=𝒫(ω₁), 3=ω₁, 4=1, 5=U`
        ∃ ξ ∈ ρ 1, ∃ S ∈ ρ 2, ρ 0 = ZFSet.pair ξ S ∧ ∀ α ∈ ρ 3,
          α ∈ S ↔ ∃ z ∈ ρ 5, ∃ q ∈ z, ∃ u ∈ q, z = ZFSet.pair u (ρ 4) ∧ u = ZFSet.pair ξ α) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.ball 5 ((PureDelta0.mem 0 1).iff
          (PureDelta0.bex 8 (PureDelta0.bex 0 (PureDelta0.bex 0
            ((PureDelta0.isPair 0 10 2).and (PureDelta0.isPair 5 3 0)))))))))
    have hD1 := hRaw.toDefinable1 (M := MG)
      [κ, TransitiveModel.powersetIn MG (aleph1In MG), aleph1In MG, zfNat.{u} 1, U] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => ?_)
      (TransitiveModel.prod_mem hκMG hP1MG)
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine exists_congr fun ξ => and_congr_right fun _ => exists_congr fun S =>
      and_congr_right fun _ => and_congr_right fun _ => forall_congr' fun α =>
      imp_congr_right fun _ => iff_congr Iff.rfl ⟨?_, ?_⟩
    · rintro ⟨z, hzU, _, _, u, _, rfl, rfl⟩; exact hzU
    · intro hzU
      exact ⟨ZFSet.pair (ZFSet.pair ξ α) (zfNat 1), hzU, {ZFSet.pair ξ α},
        ZFSet.mem_pair.mpr (Or.inl rfl), ZFSet.pair ξ α, ZFSet.mem_singleton.mpr rfl, rfl, rfl⟩
  -- `U` is a function (since `G` is directed!).
  have hUFn : ∀ x y₁ y₂, ZFSet.pair x y₁ ∈ U → ZFSet.pair x y₂ ∈ U → y₁ = y₂ := by
    intro x y₁ y₂ h1 h2
    obtain ⟨p₁, hp₁, hx1⟩ := ZFSet.mem_sUnion.mp h1
    obtain ⟨p₂, hp₂, hx2⟩ := ZFSet.mem_sUnion.mp h2
    obtain ⟨r, hrG, hrp₁, hrp₂⟩ := hG.directed ((hMemGSet p₁).mp hp₁) ((hMemGSet p₂).mp hp₂)
    have : TransitiveModel M.carrier := M.model
    have hrFn := ((mem_addOmega1Poset_P hκM).mp (hG.subset hrG)).2.2.1
    exact hrFn.2 x y₁ y₂ (((addOmega1Poset_le_iff hκM).mp hrp₁).2.2 hx1)
      (((addOmega1Poset_le_iff hκM).mp hrp₂).2.2 hx2)
  refine ⟨Φ, hΦM, ⟨ZFSet.sep_subset, fun ξ hξκ => ?_⟩, fun ξ₁ hξ₁ ξ₂ hξ₂ S _ h1 h2 => ?_⟩
  · let Aξ := ZFSet.sep (fun α => ZFSet.pair (ZFSet.pair ξ α) (zfNat.{u} 1) ∈ U) (aleph1In MG)
    have hAξM : Aξ ∈ MG := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ z ∈ ρ 1, ∃ q ∈ z, ∃ u ∈ q, z = ZFSet.pair u (ρ 2) ∧ u = ZFSet.pair (ρ 3) (ρ 0)) :=
        PureDelta0.bex 1 (PureDelta0.bex 0 (PureDelta0.bex 0
          ((PureDelta0.isPair 0 5 2).and (PureDelta0.isPair 6 3 0))))
      have hD1 := hRaw.toDefinable1 (M := MG) [U, zfNat.{u} 1, ξ] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl
        · exact hU_MG
        · exact hOneMG
        · exact hTransMG hκMG hξκ)
      refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_) h1MG
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine ⟨?_, fun hz =>
        ⟨ZFSet.pair (ZFSet.pair ξ (ρ 0)) (zfNat 1), hz, {ZFSet.pair ξ (ρ 0)},
          ZFSet.mem_pair.mpr (Or.inl rfl), ZFSet.pair ξ (ρ 0),
          ZFSet.mem_singleton.mpr rfl, rfl, rfl⟩⟩
      rintro ⟨z, hz, _, _, u, _, rfl, rfl⟩; exact hz
    have hAξP : Aξ ∈ TransitiveModel.powersetIn MG (aleph1In MG) :=
      (TransitiveModel.mem_powersetIn h1MG).mpr ⟨hAξM, ZFSet.sep_subset⟩
    refine ⟨Aξ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξκ, hAξP⟩, ξ, hξκ, Aξ, hAξP, rfl,
      fun α hα => by simp only [ZFSet.mem_sep, hα, true_and, Aξ]⟩, fun S' hS' => ?_⟩
    obtain ⟨_, _, _, _, hS'P, hEq, hIff'⟩ := ZFSet.mem_sep.mp hS'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    have hS'Sub := ((TransitiveModel.mem_powersetIn h1MG).mp hS'P).2
    ext α; rw [ZFSet.mem_sep]
    exact ⟨fun hα => ⟨hS'Sub hα, (hIff' α (hS'Sub hα)).mp hα⟩,
      fun ⟨hα1, hIn⟩ => (hIff' α hα1).mpr hIn⟩
  · -- Injectivity: for `ξ₁ ≠ ξ₂`, density gives `α ∈ ω₁^M` with
    -- `((ξ₁, α), 1) ∈ U` and `((ξ₂, α), 0) ∈ U`.
    by_contra hne
    obtain ⟨_, _, _, _, _, hE1, hIff1⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
    obtain ⟨_, _, _, _, _, hE2, hIff2⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2
    have hWitness : ∃ p ∈ G, ∃ α ∈ aleph1In M.carrier,
        ZFSet.pair (ZFSet.pair ξ₁ α) (zfNat.{u} 1) ∈ p ∧
        ZFSet.pair (ZFSet.pair ξ₂ α) (zfNat.{u} 0) ∈ p := by
      obtain ⟨hDM, hDDense⟩ := addOmega1_dense_split_pair (M := M.carrier) hκM hξ₁ hξ₂ hne
      obtain ⟨p, hpG, hpD⟩ := hG.meets_dense _ hDM hDDense
      exact ⟨p, hpG, (ZFSet.mem_sep.mp hpD).2⟩
    obtain ⟨p, hpG, α, hα1, h1p, h2p⟩ := hWitness
    have hα1MG : α ∈ aleph1In MG := h1Eq.symm ▸ hα1
    have h1U : ZFSet.pair (ZFSet.pair ξ₁ α) (zfNat.{u} 1) ∈ U :=
      ZFSet.mem_sUnion.mpr ⟨p, (hMemGSet p).mpr hpG, h1p⟩
    have h2U : ZFSet.pair (ZFSet.pair ξ₂ α) (zfNat.{u} 0) ∈ U :=
      ZFSet.mem_sUnion.mpr ⟨p, (hMemGSet p).mpr hpG, h2p⟩
    have hαS : α ∈ S := (hIff1 α hα1MG).mpr h1U
    have h2U1 : ZFSet.pair (ZFSet.pair ξ₂ α) (zfNat.{u} 1) ∈ U := (hIff2 α hα1MG).mp hαS
    have h10 : zfNat.{u} 1 = zfNat.{u} 0 := hUFn _ _ _ h2U1 h2U
    exact Nat.one_ne_zero (zfNat_injective h10)

end AddOmega1Aleph2CC

end

end TopologyByExample.Forcing
