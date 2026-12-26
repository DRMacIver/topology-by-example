/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.Algebra.Order.Ring.Nat
public import TopologyByExample.Forcing.Cardinals.CountableUnions
public import TopologyByExample.Forcing.Cardinals.FiniteSequences
public import TopologyByExample.Forcing.Satisfaction.Definable

/-!
# The satisfaction relation belongs to every model

The set of coded formulas is an element of every transitive model of ZFC and countable there. The
satisfaction relation of a set of the model is an element of the model.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Recursive layer step building `codedFormulas` by syntactic depth:
stage `0` is atomic formulas `{0,1} × (ω × ω)`; stage `k+1` adds negations, conjunctions, and
existentials of formulas from earlier stages. -/
def formLayerStep (n r : ZFSet.{u}) : ZFSet.{u} :=
  open Classical in
  if n = ∅ then
    ZFSet.prod ({zfNat.{u} 0, zfNat.{u} 1} : ZFSet.{u}) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
  else if ∃ k ∈ n, n = insert k k then
    let U := ZFSet.sUnion (ran r)
    U ∪ ZFSet.prod ({zfNat.{u} 2, zfNat.{u} 4} : ZFSet.{u}) U ∪
      ZFSet.prod ({zfNat.{u} 3} : ZFSet.{u}) (ZFSet.prod U U)
  else ∅

theorem formLayerStep_mem {n r : ZFSet.{u}} (hr : r ∈ M) : formLayerStep n r ∈ M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hNat : ∀ k : ℕ, zfNat.{u} k ∈ M := fun k => TransitiveModel.trans hW (zfNat_mem_omega k)
  unfold formLayerStep
  split_ifs
  · exact TransitiveModel.prod_mem (TransitiveModel.upair_mem (hNat 0) (hNat 1))
      (TransitiveModel.prod_mem hW hW)
  · have hUM : ZFSet.sUnion (ran r) ∈ M := TransitiveModel.sUnion_mem (ran_mem hr)
    exact TransitiveModel.union_mem
      (TransitiveModel.union_mem hUM
        (TransitiveModel.prod_mem (TransitiveModel.upair_mem (hNat 2) (hNat 4)) hUM))
      (TransitiveModel.prod_mem (TransitiveModel.singleton_mem (hNat 3))
        (TransitiveModel.prod_mem hUM hUM))
  · exact TransitiveModel.empty_mem M

theorem definable3_formLayerStep : Definable3 M (fun n r y => y = formLayerStep n r) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hC0 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- `0=n, 1=r, 2=y, 3=w`
      ρ 0 = ∅ ∧
      (∀ z ∈ ρ 2, ∃ i ∈ ρ 3, ∃ j ∈ ρ 3,
        z = ZFSet.pair (zfNat 0) (ZFSet.pair i j) ∨ z = ZFSet.pair (zfNat 1) (ZFSet.pair i j)) ∧
      (∀ i ∈ ρ 3, ∀ j ∈ ρ 3,
        ZFSet.pair (zfNat 0) (ZFSet.pair i j) ∈ ρ 2 ∧
        ZFSet.pair (zfNat 1) (ZFSet.pair i j) ∈ ρ 2)) :=
    (PureDelta0.isEmpty 0).and
      ((PureDelta0.ball 2 (PureDelta0.bex 4 (PureDelta0.bex 5
        ((PureDelta0.isTaggedPair 0 1 0 2).or (PureDelta0.isTaggedPair 1 1 0 2))))).and
       (PureDelta0.ball 3 (PureDelta0.ball 4
        ((PureDelta0.taggedPair_mem 0 1 0 4).and (PureDelta0.taggedPair_mem 1 1 0 4)))))
  -- `∃ L ∈ ran (ρ rIdx), ρ zIdx ∈ L`
  have hMemU (zIdx rIdx : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ L ∈ ran (ρ rIdx), ρ zIdx ∈ L) :=
    PureDelta0.bex_ran rIdx (PureDelta0.mem (zIdx + 1) 0)
  have hC1 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- `0=n, 1=r, 2=y, 3=w`
      ρ 0 ≠ ∅ ∧ (∃ k ∈ ρ 0, ρ 0 = insert k k) ∧
      (∀ z ∈ ρ 2,
        (∃ L ∈ ran (ρ 1), z ∈ L) ∨
        (∃ L ∈ ran (ρ 1), ∃ c ∈ L, z = ZFSet.pair (zfNat 2) c ∨ z = ZFSet.pair (zfNat 4) c) ∨
        (∃ L₁ ∈ ran (ρ 1), ∃ L₂ ∈ ran (ρ 1), ∃ c₁ ∈ L₁, ∃ c₂ ∈ L₂,
          z = ZFSet.pair (zfNat 3) (ZFSet.pair c₁ c₂))) ∧
      (∀ L ∈ ran (ρ 1), ∀ c ∈ L,
        c ∈ ρ 2 ∧ ZFSet.pair (zfNat 2) c ∈ ρ 2 ∧ ZFSet.pair (zfNat 4) c ∈ ρ 2) ∧
      (∀ L₁ ∈ ran (ρ 1), ∀ L₂ ∈ ran (ρ 1), ∀ c₁ ∈ L₁, ∀ c₂ ∈ L₂,
        ZFSet.pair (zfNat 3) (ZFSet.pair c₁ c₂) ∈ ρ 2)) :=
    (PureDelta0.isEmpty 0).not.and
      ((PureDelta0.bex 0 (PureDelta0.isSucc 0 1)).and
        ((PureDelta0.ball 2
          ((hMemU 0 2).or
            ((PureDelta0.bex_ran 2 (PureDelta0.bex 0
              ((PureDelta0.isTagged 2 0 2).or (PureDelta0.isTagged 4 0 2)))).or
             (PureDelta0.bex_ran 2 (PureDelta0.bex_ran 3 (PureDelta0.bex 1 (PureDelta0.bex 1
              (PureDelta0.isTaggedPair 3 1 0 4)))))))).and
         ((PureDelta0.ball_ran 1 (PureDelta0.ball 0
           ((PureDelta0.mem 0 4).and
             ((PureDelta0.tagged_mem 2 0 4).and (PureDelta0.tagged_mem 4 0 4))))).and
          (PureDelta0.ball_ran 1 (PureDelta0.ball_ran 2 (PureDelta0.ball 1 (PureDelta0.ball 1
            (PureDelta0.taggedPair_mem 3 1 0 6))))))))
  have hC2 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ 0 ≠ ∅ ∧ ¬ (∃ k ∈ ρ 0, ρ 0 = insert k k) ∧ ρ 2 = ∅) :=
    (PureDelta0.isEmpty 0).not.and
      ((PureDelta0.bex 0 (PureDelta0.isSucc 0 1)).not.and (PureDelta0.isEmpty 2))
  have hD3 := (hC0.or (hC1.or hC2)).toDefinable3 (M := M) [ZFSet.omega] (fun z hz => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz; exact hz ▸ hW)
  refine hD3.of_iff fun ρ _ => ?_
  simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
  unfold formLayerStep
  split_ifs with h0 hsucc
  · simp only [h0, true_and, ne_eq, not_true_eq_false, false_and, or_false]
    constructor
    · rintro ⟨hfwd, hbwd⟩
      ext z
      rw [ZFSet.mem_prod]
      constructor
      · intro hz
        obtain ⟨i, hi, j, hj, rfl | rfl⟩ := hfwd z hz
        · exact ⟨zfNat 0, ZFSet.mem_pair.mpr (Or.inl rfl), ZFSet.pair i j,
            ZFSet.pair_mem_prod.mpr ⟨hi, hj⟩, rfl⟩
        · exact ⟨zfNat 1, ZFSet.mem_pair.mpr (Or.inr rfl), ZFSet.pair i j,
            ZFSet.pair_mem_prod.mpr ⟨hi, hj⟩, rfl⟩
      · rintro ⟨t, ht, q, hq, rfl⟩
        obtain ⟨i, hi, j, hj, rfl⟩ := ZFSet.mem_prod.mp hq
        rcases ZFSet.mem_pair.mp ht with rfl | rfl
        · exact (hbwd i hi j hj).1
        · exact (hbwd i hi j hj).2
    · intro heq; rw [heq]
      refine ⟨fun z hz => ?_, fun i hi j hj => ?_⟩
      · obtain ⟨t, ht, q, hq, rfl⟩ := ZFSet.mem_prod.mp hz
        obtain ⟨i, hi, j, hj, rfl⟩ := ZFSet.mem_prod.mp hq
        rcases ZFSet.mem_pair.mp ht with rfl | rfl
        · exact ⟨i, hi, j, hj, Or.inl rfl⟩
        · exact ⟨i, hi, j, hj, Or.inr rfl⟩
      · exact ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_pair.mpr (Or.inl rfl),
            ZFSet.pair_mem_prod.mpr ⟨hi, hj⟩⟩,
          ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_pair.mpr (Or.inr rfl),
            ZFSet.pair_mem_prod.mpr ⟨hi, hj⟩⟩⟩
  · simp only [h0, hsucc, ne_eq, not_false_eq_true, true_and, false_and, false_or,
      not_true_eq_false, or_false]
    constructor
    · rintro ⟨hfwd, hbwd1, hbwd2⟩
      ext z
      simp only [ZFSet.mem_union, ZFSet.mem_sUnion, ZFSet.mem_prod, ZFSet.mem_pair,
        ZFSet.mem_singleton]
      constructor
      · intro hz
        rcases hfwd z hz with h | ⟨L, hL, c, hc, rfl | rfl⟩ |
          ⟨L₁, hL₁, L₂, hL₂, c₁, hc₁, c₂, hc₂, rfl⟩
        · exact Or.inl (Or.inl h)
        · exact Or.inl (Or.inr ⟨zfNat 2, Or.inl rfl, c, ⟨L, hL, hc⟩, rfl⟩)
        · exact Or.inl (Or.inr ⟨zfNat 4, Or.inr rfl, c, ⟨L, hL, hc⟩, rfl⟩)
        · exact Or.inr ⟨zfNat 3, rfl, ZFSet.pair c₁ c₂,
            ⟨c₁, ⟨L₁, hL₁, hc₁⟩, c₂, ⟨L₂, hL₂, hc₂⟩, rfl⟩, rfl⟩
      · rintro ((⟨L, hL, hz⟩ | ⟨t, rfl | rfl, c, ⟨L, hL, hc⟩, rfl⟩) |
          ⟨t, rfl, q, ⟨c₁, ⟨L₁, hL₁, hc₁⟩, c₂, ⟨L₂, hL₂, hc₂⟩, rfl⟩, rfl⟩)
        · exact (hbwd1 L hL z hz).1
        · exact (hbwd1 L hL c hc).2.1
        · exact (hbwd1 L hL c hc).2.2
        · exact hbwd2 L₁ hL₁ L₂ hL₂ c₁ hc₁ c₂ hc₂
    · intro heq; rw [heq]
      refine ⟨fun z hz => ?_, fun L hL c hc => ?_, fun L₁ hL₁ L₂ hL₂ c₁ hc₁ c₂ hc₂ => ?_⟩
      · simp only [ZFSet.mem_union, ZFSet.mem_sUnion, ZFSet.mem_prod, ZFSet.mem_pair,
          ZFSet.mem_singleton] at hz
        rcases hz with (h | ⟨t, rfl | rfl, c, ⟨L, hL, hc⟩, rfl⟩) |
          ⟨t, rfl, q, ⟨c₁, ⟨L₁, hL₁, hc₁⟩, c₂, ⟨L₂, hL₂, hc₂⟩, rfl⟩, rfl⟩
        · exact Or.inl h
        · exact Or.inr (Or.inl ⟨L, hL, c, hc, Or.inl rfl⟩)
        · exact Or.inr (Or.inl ⟨L, hL, c, hc, Or.inr rfl⟩)
        · exact Or.inr (Or.inr ⟨L₁, hL₁, L₂, hL₂, c₁, hc₁, c₂, hc₂, rfl⟩)
      · have hcU : c ∈ ZFSet.sUnion (ran (ρ 1)) := ZFSet.mem_sUnion.mpr ⟨L, hL, hc⟩
        exact ⟨ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inl hcU))),
          ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inr
            (ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_pair.mpr (Or.inl rfl), hcU⟩)))),
          ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inr
            (ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_pair.mpr (Or.inr rfl), hcU⟩))))⟩
      · exact ZFSet.mem_union.mpr (Or.inr (ZFSet.pair_mem_prod.mpr
          ⟨ZFSet.mem_singleton.mpr rfl, ZFSet.pair_mem_prod.mpr
            ⟨ZFSet.mem_sUnion.mpr ⟨L₁, hL₁, hc₁⟩, ZFSet.mem_sUnion.mpr ⟨L₂, hL₂, hc₂⟩⟩⟩))
  · simp only [h0, false_and, ne_eq, not_false_eq_true, hsucc, mem_ran, forall_exists_index,
      and_false, true_and, false_or]

/-- The `n`-th syntactic depth layer of `codedFormulas`. -/
def formLayer (n : ℕ) : ZFSet.{u} :=
  wfRec formLayerStep (zfNat.{u} n)

theorem formLayer_zero :
    formLayer.{u} 0 = ZFSet.prod ({zfNat.{u} 0, zfNat.{u} 1} : ZFSet.{u})
      (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) := by
  unfold formLayer
  rw [wfRec_eq, formLayerStep]
  simp only [zfNat, ↓reduceIte, insert_empty_eq]

theorem formLayer_succ (n : ℕ) :
    formLayer.{u} (n + 1) =
      let U := ZFSet.sUnion (ran (wfRecGraph formLayerStep (zfNat.{u} (n + 1))))
      U ∪ ZFSet.prod ({zfNat.{u} 2, zfNat.{u} 4} : ZFSet.{u}) U ∪
        ZFSet.prod ({zfNat.{u} 3} : ZFSet.{u}) (ZFSet.prod U U) := by
  unfold formLayer
  rw [wfRec_eq, formLayerStep]
  have hne : zfNat.{u} (n + 1) ≠ ∅ := fun h =>
    ZFSet.notMem_empty (zfNat.{u} n) (h ▸ ZFSet.mem_insert _ _)
  have hsucc : ∃ k ∈ zfNat.{u} (n + 1), zfNat.{u} (n + 1) = insert k k :=
    ⟨zfNat.{u} n, ZFSet.mem_insert _ _, rfl⟩
  simp only [hne, ↓reduceIte, hsucc]

theorem formLayer_mono {m n : ℕ} (hmn : m ≤ n) : formLayer.{u} m ⊆ formLayer.{u} n := by
  induction hmn with
  | refl => exact fun _ h => h
  | @step k _ ih =>
    intro z hz
    rw [formLayer_succ]
    refine ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inl ?_)))
    exact ZFSet.mem_sUnion.mpr ⟨formLayer.{u} k, mem_ran.mpr
      ⟨zfNat k, mem_wfRecGraph.mpr ⟨zfNat k, ZFSet.mem_insert _ _, rfl⟩⟩, ih hz⟩

theorem formLayer_sUnion_eq (n : ℕ) :
    ZFSet.sUnion (ran (wfRecGraph formLayerStep (zfNat.{u} (n + 1)))) = formLayer.{u} n := by
  ext z
  rw [ZFSet.mem_sUnion]
  constructor
  · rintro ⟨L, hL, hz⟩
    obtain ⟨k, hkL⟩ := mem_ran.mp hL
    obtain ⟨k', hk', hp⟩ := mem_wfRecGraph.mp hkL
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp
      (isOrdinal_omega.isTransitive.mem_trans hk' (zfNat_mem_omega (n + 1)))
    have hjn : j ≤ n := Nat.lt_succ_iff.mp (zfNat_mem_iff.mp hk')
    exact formLayer_mono hjn hz
  · intro hz
    exact ⟨formLayer.{u} n, mem_ran.mpr
      ⟨zfNat n, mem_wfRecGraph.mpr ⟨zfNat n, ZFSet.mem_insert _ _, rfl⟩⟩, hz⟩

theorem formLayer_succ' (n : ℕ) :
    formLayer.{u} (n + 1) =
      formLayer.{u} n ∪ ZFSet.prod ({zfNat.{u} 2, zfNat.{u} 4} : ZFSet.{u}) (formLayer.{u} n) ∪
        ZFSet.prod ({zfNat.{u} 3} : ZFSet.{u})
          (ZFSet.prod (formLayer.{u} n) (formLayer.{u} n)) := by
  rw [formLayer_succ, formLayer_sUnion_eq]

theorem mem_formLayer_iff (n : ℕ) {c : ZFSet.{u}} :
    c ∈ formLayer.{u} n ↔ ∃ φ : ZFFormula, codeFormula.{u} φ = c ∧ formDepthNat φ ≤ n := by
  induction n generalizing c with
  | zero =>
    rw [formLayer_zero, ZFSet.mem_prod]
    constructor
    · rintro ⟨t, ht, q, hq, rfl⟩
      obtain ⟨i, hi, j, hj, rfl⟩ := ZFSet.mem_prod.mp hq
      obtain ⟨a, rfl⟩ := mem_omega_iff.mp hi
      obtain ⟨b, rfl⟩ := mem_omega_iff.mp hj
      rcases ZFSet.mem_pair.mp ht with rfl | rfl
      · exact ⟨.mem a b, rfl, le_rfl⟩
      · exact ⟨.eq a b, rfl, le_rfl⟩
    · rintro ⟨φ, rfl, hd⟩
      cases φ with
      | mem a b =>
        exact ⟨zfNat 0, ZFSet.mem_pair.mpr (Or.inl rfl), _,
          ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega a, zfNat_mem_omega b⟩, rfl⟩
      | eq a b =>
        exact ⟨zfNat 1, ZFSet.mem_pair.mpr (Or.inr rfl), _,
          ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega a, zfNat_mem_omega b⟩, rfl⟩
      | not _ => simp only [formDepthNat, nonpos_iff_eq_zero, Nat.add_eq_zero_iff, one_ne_zero,
          and_false] at hd
      | and _ _ => simp only [formDepthNat, nonpos_iff_eq_zero, Nat.add_eq_zero_iff, sup_eq_zero,
          one_ne_zero, and_false] at hd
      | ex _ => simp only [formDepthNat, nonpos_iff_eq_zero, Nat.add_eq_zero_iff, one_ne_zero,
          and_false] at hd
  | succ n ih =>
    rw [formLayer_succ']
    simp only [ZFSet.mem_union, ZFSet.mem_prod, ZFSet.mem_pair, ZFSet.mem_singleton]
    constructor
    · rintro ((hc | ⟨t, rfl | rfl, x, hx, rfl⟩) | ⟨t, rfl, q, ⟨x₁, hx₁, x₂, hx₂, rfl⟩, rfl⟩)
      · obtain ⟨φ, rfl, hd⟩ := (ih (c := c)).mp hc
        exact ⟨φ, rfl, Nat.le_succ_of_le hd⟩
      · obtain ⟨φ, rfl, hd⟩ := (ih (c := x)).mp hx
        exact ⟨.not φ, rfl, Nat.succ_le_succ hd⟩
      · obtain ⟨φ, rfl, hd⟩ := (ih (c := x)).mp hx
        exact ⟨.ex φ, rfl, Nat.succ_le_succ hd⟩
      · obtain ⟨φ₁, rfl, hd₁⟩ := (ih (c := x₁)).mp hx₁
        obtain ⟨φ₂, rfl, hd₂⟩ := (ih (c := x₂)).mp hx₂
        exact ⟨.and φ₁ φ₂, rfl, Nat.succ_le_succ (max_le hd₁ hd₂)⟩
    · rintro ⟨φ, rfl, hd⟩
      cases φ with
      | mem a b =>
        exact Or.inl (Or.inl
          ((ih (c := codeFormula (.mem a b))).mpr ⟨.mem a b, rfl, Nat.zero_le n⟩))
      | eq a b =>
        exact Or.inl (Or.inl
          ((ih (c := codeFormula (.eq a b))).mpr ⟨.eq a b, rfl, Nat.zero_le n⟩))
      | not ψ =>
        exact Or.inl (Or.inr ⟨zfNat 2, Or.inl rfl, codeFormula ψ,
          (ih (c := codeFormula ψ)).mpr ⟨ψ, rfl, Nat.le_of_succ_le_succ hd⟩, rfl⟩)
      | ex ψ =>
        exact Or.inl (Or.inr ⟨zfNat 4, Or.inr rfl, codeFormula ψ,
          (ih (c := codeFormula ψ)).mpr ⟨ψ, rfl, Nat.le_of_succ_le_succ hd⟩, rfl⟩)
      | and ψ₁ ψ₂ =>
        have h12 : max (formDepthNat ψ₁) (formDepthNat ψ₂) ≤ n := Nat.le_of_succ_le_succ hd
        exact Or.inr ⟨zfNat 3, rfl, ZFSet.pair (codeFormula ψ₁) (codeFormula ψ₂),
          ⟨codeFormula ψ₁,
           (ih (c := codeFormula ψ₁)).mpr ⟨ψ₁, rfl, le_trans (le_max_left _ _) h12⟩,
           codeFormula ψ₂,
           (ih (c := codeFormula ψ₂)).mpr ⟨ψ₂, rfl, le_trans (le_max_right _ _) h12⟩,
           rfl⟩, rfl⟩

/-- `codedFormulas ∈ M` in EVERY `[TransitiveModel M]`. -/
theorem codedFormulas_mem : codedFormulas.{u} ∈ M := by
  have hGrM : wfRecGraph formLayerStep ZFSet.omega.{u} ∈ M :=
    wfRecGraph_mem (fun _ _ _ hr => formLayerStep_mem hr) definable3_formLayerStep
      TransitiveModel.omega_mem
  have hEq : codedFormulas.{u} = ZFSet.sUnion (ran (wfRecGraph formLayerStep ZFSet.omega.{u})) := by
    ext c
    rw [mem_codedFormulas, ZFSet.mem_sUnion]
    constructor
    · rintro ⟨φ, rfl⟩
      refine ⟨formLayer.{u} (formDepthNat φ), mem_ran.mpr
        ⟨zfNat (formDepthNat φ), mem_wfRecGraph.mpr
          ⟨zfNat (formDepthNat φ), zfNat_mem_omega _, rfl⟩⟩,
        (mem_formLayer_iff (formDepthNat φ)).mpr ⟨φ, rfl, le_rfl⟩⟩
    · rintro ⟨L, hL, hc⟩
      obtain ⟨k, hkL⟩ := mem_ran.mp hL
      obtain ⟨k', hk', hp⟩ := mem_wfRecGraph.mp hkL
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hk'
      obtain ⟨φ, rfl, _⟩ := (mem_formLayer_iff n).mp hc
      exact ⟨φ, rfl⟩
  rw [hEq]
  exact TransitiveModel.sUnion_mem (ran_mem hGrM)

/-- `codedFormulas` is countable in EVERY `[TransitiveModel M]`. -/
theorem isCountableIn_codedFormulas : IsCountableIn M codedFormulas.{u} := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hNat : ∀ k : ℕ, zfNat.{u} k ∈ M := fun k => TransitiveModel.trans hW (zfNat_mem_omega k)
  have hGrM : wfRecGraph formLayerStep ZFSet.omega.{u} ∈ M :=
    wfRecGraph_mem (fun _ _ _ hr => formLayerStep_mem hr) definable3_formLayerStep hW
  have hLayerMem : ∀ n : ℕ, formLayer.{u} n ∈ M := fun n =>
    TransitiveModel.trans (ran_mem hGrM) (mem_ran.mpr
      ⟨zfNat n, mem_wfRecGraph.mpr ⟨zfNat n, zfNat_mem_omega n, rfl⟩⟩)
  have hLayerCnt : ∀ n : ℕ, IsCountableIn M (formLayer.{u} n) := by
    intro n; induction n with
    | zero =>
      rw [formLayer_zero]
      exact isCountableIn_prod (TransitiveModel.upair_mem (hNat 0) (hNat 1))
        (TransitiveModel.prod_mem hW hW) (isCountableIn_upair (hNat 0) (hNat 1))
        hasInjectionIn_omega_prod_omega
    | succ n ih =>
      rw [formLayer_succ']
      have hLnM := hLayerMem n
      have h24M := TransitiveModel.upair_mem (hNat 2) (hNat 4)
      have h3M := TransitiveModel.singleton_mem (hNat 3)
      exact isCountableIn_union
        (TransitiveModel.union_mem hLnM (TransitiveModel.prod_mem h24M hLnM))
        (TransitiveModel.prod_mem h3M (TransitiveModel.prod_mem hLnM hLnM))
        (isCountableIn_union hLnM (TransitiveModel.prod_mem h24M hLnM) ih
          (isCountableIn_prod h24M hLnM (isCountableIn_upair (hNat 2) (hNat 4)) ih))
        (isCountableIn_prod h3M (TransitiveModel.prod_mem hLnM hLnM)
          (isCountableIn_singleton (hNat 3)) (isCountableIn_prod hLnM hLnM ih ih))
  have hEq : codedFormulas.{u} = ZFSet.sUnion (ran (wfRecGraph formLayerStep ZFSet.omega.{u})) := by
    ext c; rw [mem_codedFormulas, ZFSet.mem_sUnion]
    constructor
    · rintro ⟨φ, rfl⟩
      exact ⟨formLayer.{u} (formDepthNat φ), mem_ran.mpr
        ⟨zfNat (formDepthNat φ), mem_wfRecGraph.mpr
          ⟨zfNat (formDepthNat φ), zfNat_mem_omega _, rfl⟩⟩,
        (mem_formLayer_iff (formDepthNat φ)).mpr ⟨φ, rfl, le_rfl⟩⟩
    · rintro ⟨L, hL, hc⟩
      obtain ⟨k, hkL⟩ := mem_ran.mp hL
      obtain ⟨k', hk', hp⟩ := mem_wfRecGraph.mp hkL
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hk'
      obtain ⟨φ, rfl, _⟩ := (mem_formLayer_iff n).mp hc
      exact ⟨φ, rfl⟩
  rw [hEq]
  have hRanCnt : IsCountableIn M (ran (wfRecGraph formLayerStep ZFSet.omega.{u})) := by
    have hFunc : ZFSet.IsFunc ZFSet.omega.{u} (ran (wfRecGraph formLayerStep ZFSet.omega.{u}))
        (wfRecGraph formLayerStep ZFSet.omega.{u}) := by
      refine ⟨fun p hp => ?_, fun k hk => ?_⟩
      · obtain ⟨k, hk, rfl⟩ := mem_wfRecGraph.mp hp
        exact ZFSet.pair_mem_prod.mpr ⟨hk, mem_ran.mpr ⟨k, hp⟩⟩
      · refine ⟨wfRec formLayerStep k, mem_wfRecGraph.mpr ⟨k, hk, rfl⟩, fun y hy => ?_⟩
        obtain ⟨k', _, hp⟩ := mem_wfRecGraph.mp hy
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        rfl
    exact hasInjectionIn_of_hasSurjectionIn (ran_mem hGrM) hW
      ⟨wfRecGraph formLayerStep ZFSet.omega.{u}, hGrM, hFunc, fun L hL => by
        obtain ⟨k, hkL⟩ := mem_ran.mp hL
        obtain ⟨k', hk', hp⟩ := mem_wfRecGraph.mp hkL
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        exact ⟨k, hk', hkL⟩⟩
  exact isCountableIn_sUnion_of_isCountableIn (ran_mem hGrM) hRanCnt fun L hL => by
    obtain ⟨k, hkL⟩ := mem_ran.mp hL
    obtain ⟨k', hk', hp⟩ := mem_wfRecGraph.mp hkL
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hk'
    exact hLayerCnt n

/-- `PureDelta0` step predicate for building `satRel A` by recursion on syntactic depth. -/
private theorem pureDelta0_satLayerStep :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ c s, ρ 0 = ZFSet.pair c s ∧
        ((ρ 1 = ∅ ∧
          ∃ m ∈ ρ 7, ZFSet.IsFunc m (ρ 3) s ∧
            ∃ i ∈ ρ 7, ∃ j ∈ ρ 7, ∃ v₁ ∈ ρ 6, ∃ v₂ ∈ ρ 6,
              IsEvalAt m s i v₁ ∧ IsEvalAt m s j v₂ ∧
              ((c = ZFSet.pair (zfNat 0) (ZFSet.pair i j) ∧ v₁ ∈ v₂) ∨
               (c = ZFSet.pair (zfNat 1) (ZFSet.pair i j) ∧ v₁ = v₂))) ∨
         (∃ k' ∈ ρ 1, ρ 1 = insert k' k' ∧
          ∃ S ∈ ran (ρ 2), ZFSet.pair k' S ∈ ρ 2 ∧
          ∃ Lk ∈ ran (ρ 5), ZFSet.pair k' Lk ∈ ρ 5 ∧
            (ZFSet.pair c s ∈ S ∨
             (∃ φ ∈ Lk, c = ZFSet.pair (zfNat 2) φ ∧ ZFSet.pair φ s ∉ S) ∨
             (∃ φ ∈ Lk, ∃ ψ ∈ Lk, c = ZFSet.pair (zfNat 3) (ZFSet.pair φ ψ) ∧
               ZFSet.pair φ s ∈ S ∧ ZFSet.pair ψ s ∈ S) ∨
             (∃ φ ∈ Lk, c = ZFSet.pair (zfNat 4) φ ∧
               ∃ x ∈ ρ 3, ∃ s' ∈ ρ 4, IsConsFinSeq (ρ 7) (ρ 3) x s s' ∧
                 ZFSet.pair φ s' ∈ S))))) := by
  have hEval (n s i v : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      IsEvalAt (ρ n) (ρ s) (ρ i) (ρ v)) :=
    (((PureDelta0.mem i n).and (PureDelta0.pair_mem i v s)).or
      ((PureDelta0.mem i n).not.and (PureDelta0.isEmpty v))).of_iff fun _ => Iff.rfl
  have hBase := (PureDelta0.isEmpty 3).and
    (PureDelta0.bex 9 ((PureDelta0.isFunc 0 6 1).and
      (PureDelta0.bex 10 (PureDelta0.bex 11 (PureDelta0.bex 11 (PureDelta0.bex 12
        ((hEval 4 5 3 1).and ((hEval 4 5 2 0).and
          (((PureDelta0.isTaggedPair 0 3 2 6).and (PureDelta0.mem 1 0)).or
           ((PureDelta0.isTaggedPair 1 3 2 6).and (PureDelta0.eq 1 0)))))))))))
  have hOld := PureDelta0.pair_mem 4 3 1
  have hNot := PureDelta0.bex 0
    ((PureDelta0.isTagged 2 0 5).and (PureDelta0.pair_mem 0 4 2).not)
  have hAnd := PureDelta0.bex 0 (PureDelta0.bex 1
    ((PureDelta0.isTaggedPair 3 1 0 6).and
      ((PureDelta0.pair_mem 1 5 3).and (PureDelta0.pair_mem 0 5 3))))
  have hEx := PureDelta0.bex 0
    ((PureDelta0.isTagged 4 0 5).and
      (PureDelta0.bex 9 (PureDelta0.bex 11
        ((pureDelta0_isConsFinSeq 15 11 1 6 0).and (PureDelta0.pair_mem 2 0 4)))))
  have hSucc := PureDelta0.bex 3 ((PureDelta0.isSucc 0 4).and
    (PureDelta0.bex_ran 5 ((PureDelta0.pair_mem 1 0 6).and
      (PureDelta0.bex_ran 9 ((PureDelta0.pair_mem 2 0 10).and
        (hOld.or (hNot.or (hAnd.or hEx))))))))
  exact PureDelta0.bex_pair 0 (hBase.or hSucc)

/-- `satRel A ∈ M` for EVERY `A ∈ M` in EVERY `[TransitiveModel M]`. -/
theorem satRel_mem {A : ZFSet.{u}} (hAM : A ∈ M) : satRel A ∈ M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hFM : finSeqs A ∈ M := finSeqs_mem_of_mem hAM
  have hCM : codedFormulas.{u} ∈ M := codedFormulas_mem
  have hInsA : insert (∅ : ZFSet.{u}) A ∈ M :=
    TransitiveModel.insert_mem (TransitiveModel.empty_mem M) hAM
  let FL := wfRecGraph formLayerStep ZFSet.omega.{u}
  have hFLM : FL ∈ M :=
    wfRecGraph_mem (fun _ _ _ hr => formLayerStep_mem hr) definable3_formLayerStep hW
  let domSet := ZFSet.prod codedFormulas.{u} (finSeqs A)
  have hDomM : domSet ∈ M := TransitiveModel.prod_mem hCM hFM
  let l := [A, finSeqs A, FL, insert (∅ : ZFSet.{u}) A, ZFSet.omega.{u}]
  have hl : ∀ z ∈ l, z ∈ M := fun z hz => by
    simp only [l, List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption
  obtain ⟨hGM, hGDef⟩ := sep_wfRec_mem_and_def pureDelta0_satLayerStep hDomM l hl
  let G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} := fun k r =>
    ZFSet.sep (fun p =>
      ∃ c s, p = ZFSet.pair c s ∧
        ((k = ∅ ∧
          ∃ m ∈ ZFSet.omega.{u}, ZFSet.IsFunc m A s ∧
            ∃ i ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u},
              ∃ v₁ ∈ insert (∅ : ZFSet.{u}) A, ∃ v₂ ∈ insert (∅ : ZFSet.{u}) A,
              IsEvalAt m s i v₁ ∧ IsEvalAt m s j v₂ ∧
              ((c = ZFSet.pair (zfNat 0) (ZFSet.pair i j) ∧ v₁ ∈ v₂) ∨
               (c = ZFSet.pair (zfNat 1) (ZFSet.pair i j) ∧ v₁ = v₂))) ∨
         (∃ k' ∈ k, k = insert k' k' ∧
          ∃ S ∈ ran r, ZFSet.pair k' S ∈ r ∧
          ∃ Lk ∈ ran FL, ZFSet.pair k' Lk ∈ FL ∧
            (ZFSet.pair c s ∈ S ∨
             (∃ φ ∈ Lk, c = ZFSet.pair (zfNat 2) φ ∧ ZFSet.pair φ s ∉ S) ∨
             (∃ φ ∈ Lk, ∃ ψ ∈ Lk, c = ZFSet.pair (zfNat 3) (ZFSet.pair φ ψ) ∧
               ZFSet.pair φ s ∈ S ∧ ZFSet.pair ψ s ∈ S) ∨
             (∃ φ ∈ Lk, c = ZFSet.pair (zfNat 4) φ ∧
               ∃ x ∈ A, ∃ s' ∈ finSeqs A, IsConsFinSeq ZFSet.omega.{u} A x s s' ∧
                 ZFSet.pair φ s' ∈ S))))) domSet
  have hGrM : wfRecGraph G ZFSet.omega.{u} ∈ M := wfRecGraph_mem hGM hGDef hW
  have hEvalMem : ∀ {m s}, ZFSet.IsFunc m A s →
      ∀ i : ℕ, envOfFinSeq s i ∈ insert (∅ : ZFSet.{u}) A := by
    intro m s hsF i
    unfold envOfFinSeq
    split_ifs with h
    · exact ZFSet.mem_insert_of_mem _ (apply_mem_codomain hsF (dom_eq_of_isFunc hsF ▸ h))
    · exact ZFSet.mem_insert _ _
  have hStage : ∀ n : ℕ, ∀ p, p ∈ wfRec G (zfNat.{u} n) ↔
      ∃ φ : ZFFormula, formDepthNat φ ≤ n ∧ ∃ s ∈ finSeqs A,
        p = ZFSet.pair (codeFormula.{u} φ) s ∧
        Realize { z : ZFSet.{u} | z ∈ A } φ (envOfFinSeq s) := by
    intro n; induction n with
    | zero =>
      intro p
      rw [wfRec_eq]
      simp only [G, domSet, ZFSet.mem_sep, ZFSet.mem_prod, zfNat]
      constructor
      · rintro ⟨⟨c, hc, s, hs, rfl⟩, c', s', hp, ⟨_, m, hmW, hsF, i, hiW, j, hjW,
            v₁, _, v₂, _, he1, he2, hOr⟩ | ⟨k', hk', _⟩⟩
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
          obtain ⟨a, rfl⟩ := mem_omega_iff.mp hiW
          obtain ⟨b, rfl⟩ := mem_omega_iff.mp hjW
          rw [isEvalAt_iff hsF a v₁] at he1; rw [isEvalAt_iff hsF b v₂] at he2
          subst he1; subst he2
          rcases hOr with ⟨rfl, hmem⟩ | ⟨rfl, heq⟩
          · exact ⟨.mem a b, le_rfl, s, hs, rfl, hmem⟩
          · exact ⟨.eq a b, le_rfl, s, hs, rfl, heq⟩
        · exact (ZFSet.notMem_empty _ hk').elim
      · rintro ⟨φ, hd, s, hs, rfl, hreal⟩
        obtain ⟨m, hmW, hsF⟩ := mem_finSeqs.mp hs
        refine ⟨⟨codeFormula φ, codeFormula_mem_codedFormulas φ, s, hs, rfl⟩,
          codeFormula φ, s, rfl, Or.inl ⟨trivial, m, hmW, hsF, ?_⟩⟩
        cases φ with
        | mem a b =>
          exact ⟨zfNat a, zfNat_mem_omega a, zfNat b, zfNat_mem_omega b,
            envOfFinSeq s a, hEvalMem hsF a, envOfFinSeq s b, hEvalMem hsF b,
            (isEvalAt_iff hsF a _).mpr rfl, (isEvalAt_iff hsF b _).mpr rfl, Or.inl ⟨rfl, hreal⟩⟩
        | eq a b =>
          exact ⟨zfNat a, zfNat_mem_omega a, zfNat b, zfNat_mem_omega b,
            envOfFinSeq s a, hEvalMem hsF a, envOfFinSeq s b, hEvalMem hsF b,
            (isEvalAt_iff hsF a _).mpr rfl, (isEvalAt_iff hsF b _).mpr rfl, Or.inr ⟨rfl, hreal⟩⟩
        | not _ => simp only [formDepthNat, nonpos_iff_eq_zero, Nat.add_eq_zero_iff, one_ne_zero,
            and_false] at hd
        | and _ _ => simp only [formDepthNat, nonpos_iff_eq_zero, Nat.add_eq_zero_iff, sup_eq_zero,
            one_ne_zero, and_false] at hd
        | ex _ => simp only [formDepthNat, nonpos_iff_eq_zero, Nat.add_eq_zero_iff, one_ne_zero,
            and_false] at hd
    | succ n ih =>
      intro p
      rw [wfRec_eq]
      simp only [G, domSet, ZFSet.mem_sep, ZFSet.mem_prod]
      have hne0 : zfNat.{u} (n + 1) ≠ ∅ := fun h =>
        ZFSet.notMem_empty (zfNat n) (h ▸ ZFSet.mem_insert _ _)
      constructor
      · rintro ⟨⟨c, hc, s, hs, rfl⟩, c', s', hp, ⟨h0, _⟩ |
          ⟨k', hk', hkEq, S, _, hk'S, Lk, _, hk'Lk, hBody⟩⟩
        · exact (hne0 h0).elim
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
          obtain ⟨j, rfl⟩ := mem_omega_iff.mp
            (isOrdinal_omega.isTransitive.mem_trans hk' (zfNat_mem_omega (n + 1)))
          have hjn : j = n := Nat.succ.inj (zfNat_injective hkEq.symm)
          subst j
          obtain ⟨kS, _, hpS⟩ := mem_wfRecGraph.mp hk'S
          obtain ⟨hkS, rfl⟩ := ZFSet.pair_inj.mp hpS
          subst kS
          obtain ⟨kL, _, hpL⟩ := mem_wfRecGraph.mp hk'Lk
          obtain ⟨hkL, rfl⟩ := ZFSet.pair_inj.mp hpL
          subst kL
          rcases hBody with hOld | ⟨φc, hφLk, rfl, hNot⟩ |
            ⟨φc, hφLk, ψc, hψLk, rfl, hφS, hψS⟩ |
            ⟨φc, hφLk, rfl, x, hxA, s', hs'F, hcons, hφS'⟩
          · obtain ⟨φ, hd, s', hs', hp', hreal⟩ := (ih _).mp hOld
            obtain ⟨h1, rfl⟩ := ZFSet.pair_inj.mp hp'
            rw [h1]; exact ⟨φ, Nat.le_succ_of_le hd, s, hs', rfl, hreal⟩
          · obtain ⟨φ, rfl, hd⟩ := (mem_formLayer_iff n).mp hφLk
            refine ⟨.not φ, Nat.succ_le_succ hd, s, hs, rfl, fun hreal => hNot ?_⟩
            exact (ih _).mpr ⟨φ, hd, s, hs, rfl, hreal⟩
          · obtain ⟨φ, rfl, hd₁⟩ := (mem_formLayer_iff n).mp hφLk
            obtain ⟨ψ, rfl, hd₂⟩ := (mem_formLayer_iff n).mp hψLk
            obtain ⟨φ', _, s₁, _, hp₁, hreal₁⟩ := (ih _).mp hφS
            obtain ⟨ψ', _, s₂, _, hp₂, hreal₂⟩ := (ih _).mp hψS
            obtain ⟨h1, rfl⟩ := ZFSet.pair_inj.mp hp₁
            obtain ⟨h2, rfl⟩ := ZFSet.pair_inj.mp hp₂
            rw [← codeFormula_injective h1] at hreal₁
            rw [← codeFormula_injective h2] at hreal₂
            exact ⟨.and φ ψ, Nat.succ_le_succ (max_le hd₁ hd₂), s, hs, rfl, hreal₁, hreal₂⟩
          · obtain ⟨φ, rfl, hd⟩ := (mem_formLayer_iff n).mp hφLk
            obtain ⟨φ', _, s₁, _, hp₁, hreal₁⟩ := (ih _).mp hφS'
            obtain ⟨h1, rfl⟩ := ZFSet.pair_inj.mp hp₁
            rw [← codeFormula_injective h1] at hreal₁
            have hs'Eq := isConsFinSeq_unique hcons; subst hs'Eq
            obtain ⟨m, hmW, hsFunc⟩ := mem_finSeqs.mp hs
            rw [envOfFinSeq_consFinSeq hxA hmW hsFunc] at hreal₁
            exact ⟨.ex φ, Nat.succ_le_succ hd, s, hs, rfl, x, hxA, hreal₁⟩
      · rintro ⟨φ, hd, s, hs, rfl, hreal⟩
        refine ⟨⟨codeFormula φ, codeFormula_mem_codedFormulas φ, s, hs, rfl⟩,
          codeFormula φ, s, rfl, Or.inr ⟨zfNat n, ZFSet.mem_insert _ _, rfl,
            wfRec G (zfNat n),
            mem_ran.mpr ⟨zfNat n, mem_wfRecGraph.mpr ⟨zfNat n, ZFSet.mem_insert _ _, rfl⟩⟩,
            mem_wfRecGraph.mpr ⟨zfNat n, ZFSet.mem_insert _ _, rfl⟩,
            formLayer n,
            mem_ran.mpr ⟨zfNat n, mem_wfRecGraph.mpr ⟨zfNat n, zfNat_mem_omega n, rfl⟩⟩,
            mem_wfRecGraph.mpr ⟨zfNat n, zfNat_mem_omega n, rfl⟩, ?_⟩⟩
        cases φ with
        | mem a b =>
          exact Or.inl ((ih _).mpr ⟨.mem a b, Nat.zero_le n, s, hs, rfl, hreal⟩)
        | eq a b =>
          exact Or.inl ((ih _).mpr ⟨.eq a b, Nat.zero_le n, s, hs, rfl, hreal⟩)
        | not ψ =>
          have hd' : formDepthNat ψ ≤ n := Nat.le_of_succ_le_succ hd
          refine Or.inr (Or.inl ⟨codeFormula ψ, (mem_formLayer_iff n).mpr ⟨ψ, rfl, hd'⟩, rfl,
            fun hS => ?_⟩)
          obtain ⟨ψ', _, s', _, hp', hreal'⟩ := (ih _).mp hS
          obtain ⟨h1, rfl⟩ := ZFSet.pair_inj.mp hp'
          rw [← codeFormula_injective h1] at hreal'
          exact hreal hreal'
        | and ψ₁ ψ₂ =>
          have hd' : max (formDepthNat ψ₁) (formDepthNat ψ₂) ≤ n := Nat.le_of_succ_le_succ hd
          have hd₁ := le_trans (le_max_left _ _) hd'
          have hd₂ := le_trans (le_max_right _ _) hd'
          exact Or.inr (Or.inr (Or.inl ⟨codeFormula ψ₁, (mem_formLayer_iff n).mpr ⟨ψ₁, rfl, hd₁⟩,
            codeFormula ψ₂, (mem_formLayer_iff n).mpr ⟨ψ₂, rfl, hd₂⟩, rfl,
            (ih _).mpr ⟨ψ₁, hd₁, s, hs, rfl, hreal.1⟩,
            (ih _).mpr ⟨ψ₂, hd₂, s, hs, rfl, hreal.2⟩⟩))
        | ex ψ =>
          have hd' : formDepthNat ψ ≤ n := Nat.le_of_succ_le_succ hd
          obtain ⟨x, hxA, hreal'⟩ := hreal
          obtain ⟨m, hmW, hsFunc⟩ := mem_finSeqs.mp hs
          have hcons := consFinSeq_isConsFinSeq hxA hmW hsFunc
          have hcMem : consFinSeq x s ∈ finSeqs A := consFinSeq_mem_finSeqs hxA hs
          refine Or.inr (Or.inr (Or.inr ⟨codeFormula ψ, (mem_formLayer_iff n).mpr ⟨ψ, rfl, hd'⟩,
            rfl, x, hxA, consFinSeq x s, hcMem, hcons, (ih _).mpr ⟨ψ, hd', consFinSeq x s, hcMem,
              rfl, ?_⟩⟩))
          rwa [envOfFinSeq_consFinSeq hxA hmW hsFunc]
  have hSatEq : satRel A = ZFSet.sUnion (ran (wfRecGraph G ZFSet.omega.{u})) := by
    ext p
    rw [ZFSet.mem_sUnion]
    constructor
    · intro hp
      obtain ⟨c, hc, s, hs, rfl, φ, rfl, hreal⟩ := ZFSet.mem_pairSep.mp hp
      exact ⟨wfRec G (zfNat (formDepthNat φ)), mem_ran.mpr
        ⟨zfNat (formDepthNat φ), mem_wfRecGraph.mpr
          ⟨zfNat (formDepthNat φ), zfNat_mem_omega _, rfl⟩⟩,
        (hStage (formDepthNat φ) _).mpr ⟨φ, le_rfl, s, hs, rfl, hreal⟩⟩
    · rintro ⟨S, hS, hp⟩
      obtain ⟨k, hkS⟩ := mem_ran.mp hS
      obtain ⟨k', hk', hp'⟩ := mem_wfRecGraph.mp hkS
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hk'
      obtain ⟨φ, _, s, hs, rfl, hreal⟩ := (hStage n p).mp hp
      exact (pair_mem_satRel hs).mpr hreal
  rw [hSatEq]
  exact TransitiveModel.sUnion_mem (ran_mem hGrM)

end TopologyByExample.Forcing
