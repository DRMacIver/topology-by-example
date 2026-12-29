/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RankedSplitting.Names
public import TopologyByExample.Forcing.RankedSplitting.Internal

/-!
# Conditions witnessing a homogeneous family

Use a common condition for the statement of homogeneity, then choose a stronger condition
for each pair of codes. Two such conditions force all sufficiently high levels between their
codes to have the prescribed bit, as long as the generic filter agrees on the conditions
supporting those codes.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingCompacta.Ranked

open TransitiveModel

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
  {O Q o i j a m v A B D R : ZFSet.{u}}

private theorem exists_common (hG : IsGeneric P G)
    (ho : o ∈ M.carrier) (hi : i ∈ o) (hj : j ∈ o) (ha : a ∈ o)
    (hm : m ∈ ZFSet.omega) (hv : v ∈ ZFSet.omega)
    (hA : A ∈ M.carrier) (hB : B ∈ M.carrier) (hD : D ∈ M.carrier) (hR : R ∈ M.carrier)
    (hAn : IsName P.P A) (hBn : IsName P.P B) (hDn : IsName P.P D) (hRn : IsName P.P R)
    (hAf : ZFSet.IsFunc o (val G D) (val G A)) (hBf : ZFSet.IsFunc o (val G D) (val G B))
    (hh : Homogeneous ZFSet.omega o (val G D) (val G R) i j a m v (val G A) (val G B)) :
    ∃ p ∈ G, ∀ H, IsGeneric P H → p ∈ H →
      ZFSet.IsFunc o (val H D) (val H A) ∧ ZFSet.IsFunc o (val H D) (val H B) ∧
      Homogeneous ZFSet.omega o (val H D) (val H R) i j a m v (val H A) (val H B) := by
  obtain ⟨φ, hφ⟩ := ((PureDelta0.isFunc.{u} 4 2 0).and
    ((PureDelta0.isFunc 4 2 1).and
      (Homogeneous.pureDelta0 10 4 2 3 5 6 7 8 9 0 1))).toPureFormula
  let ρ : ℕ → ZFSet.{u} := fun
    | 0 => A | 1 => B | 2 => D | 3 => R | 4 => check P.one o
    | 5 => check P.one i | 6 => check P.one j | 7 => check P.one a
    | 8 => check P.one m | 9 => check P.one v | _ => check P.one ZFSet.omega
  have hρ : ∀ k, ρ k ∈ M.carrier := by
    rintro (_ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _)
    · exact hA
    · exact hB
    · exact hD
    · exact hR
    · exact check_mem P.one_mem ho
    · exact check_mem P.one_mem (trans ho hi)
    · exact check_mem P.one_mem (trans ho hj)
    · exact check_mem P.one_mem (trans ho ha)
    · exact check_mem P.one_mem (trans omega_mem hm)
    · exact check_mem P.one_mem (trans omega_mem hv)
    · exact check_mem P.one_mem omega_mem
  have hρn : ∀ k, IsName P.P (ρ k) := by
    rintro (_ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _)
    · exact hAn
    · exact hBn
    · exact hDn
    · exact hRn
    all_goals exact isName_check P.one_mem_P _
  have hreal (H) (hH : IsGeneric P H) :
      Realize (M.extend P hH).carrier φ (val H ∘ ρ) ↔
        ZFSet.IsFunc o (val H D) (val H A) ∧ ZFSet.IsFunc o (val H D) (val H B) ∧
          Homogeneous ZFSet.omega o (val H D) (val H R) i j a m v (val H A) (val H B) := by
    refine (hφ _ (M.extend P hH).model.trans _ fun k ↦ ⟨_, hρ k, hρn k, rfl⟩).trans ?_
    simp only [ρ, val_check hH.one_mem]
  obtain ⟨p, hp, hf⟩ := (truth_lemma hG φ hρ hρn).mp ((hreal G hG).mpr ⟨hAf, hBf, hh⟩)
  exact ⟨_, hp, fun H hH hpH ↦ (hreal H hH).mp ((truth_lemma hH φ hρ hρn).mpr ⟨_, hpH, hf⟩)⟩

/-- A sequence of conditions witnessing homogeneity under changes outside the supports
of the individual codes. -/
theorem exists_conditions (hG : IsGeneric P G)
    (ho : o ∈ M.carrier) (hi : i ∈ o) (hj : j ∈ o) (ha : a ∈ o)
    (hm : m ∈ ZFSet.omega) (hv : v ∈ ZFSet.omega)
    (hO : O ∈ M.carrier) (hQ : Q ∈ M.carrier) (hs : Q ⊆ P.P)
    (hR : R ∈ M.carrier) (hRn : IsName P.P R)
    (hA : A ∈ (M.extend P hG).carrier) (hB : B ∈ (M.extend P hG).carrier)
    (hD : D ∈ (M.extend P hG).carrier)
    (hAf : ZFSet.IsFunc o D A) (hBf : ZFSet.IsFunc o D B)
    (hAl : ∀ t ∈ o, ∃ σ ∈ M.carrier, LocalName P O Q σ ∧ val G σ = apply A t)
    (hBl : ∀ t ∈ o, ∃ σ ∈ M.carrier, LocalName P O Q σ ∧ val G σ = apply B t)
    (hh : Homogeneous ZFSet.omega o D (val G R) i j a m v A B) :
    ∃ f ∈ (M.extend P hG).carrier, ZFSet.IsFunc o P.P f ∧ (∀ t ∈ o, apply f t ∈ G) ∧
      ∀ t ∈ o, ∀ u ∈ o, ∀ n ∈ ZFSet.omega, At D A B j a t u n → m ∈ n →
        ∀ H, IsGeneric P H → apply f t ∈ H → apply f u ∈ H → (∀ q ∈ Q, q ∈ G ↔ q ∈ H) →
          (ZFSet.pair i n ∈ val H R ↔ m ∈ v) := by
  obtain ⟨X, hX, hXn, rfl⟩ := hA
  obtain ⟨Y, hY, hYn, rfl⟩ := hB
  obtain ⟨Z, hZ, hZn, rfl⟩ := hD
  obtain ⟨p, hp, hp'⟩ := exists_common hG ho hi hj ha hm hv hX hY hZ hR hXn hYn hZn hRn
    hAf hBf hh
  obtain ⟨f, hf, hff, hfs⟩ := exists_addresses hG ho hO hQ hs hX hY hXn hYn hAf hBf hAl hBl hp
  refine ⟨_, hf, hff, fun t ht ↦ (hfs t ht).1, ?_⟩
  rintro t ht u hu n hn ⟨x, -, l, -, z, -, htx, htl, huz, hl⟩ hmn H hH hft hfu heq
  obtain ⟨-, htp, hts⟩ := hfs t ht
  obtain ⟨hX', hY', hh'⟩ := hp' H hH (hH.upward hft (hG.subset hp) htp)
  obtain ⟨htx', htl'⟩ := hts H hH hft heq
  have huz' := ((hfs u hu).2.2 H hH hfu heq).1
  rw [(pair_mem_iff_apply_eq hAf ht).mp htx] at htx'
  rw [(pair_mem_iff_apply_eq hBf ht).mp htl] at htl'
  rw [(pair_mem_iff_apply_eq hAf hu).mp huz] at huz'
  exact hh' t ht u hu n hn ⟨_, (ZFSet.pair_mem_prod.mp (hX'.1 htx')).2, _,
    (ZFSet.pair_mem_prod.mp (hY'.1 htl')).2, _, (ZFSet.pair_mem_prod.mp (hX'.1 huz')).2,
    htx', htl', huz', hl⟩ hmn

end TopologyByExample.Forcing.SplittingCompacta.Ranked
