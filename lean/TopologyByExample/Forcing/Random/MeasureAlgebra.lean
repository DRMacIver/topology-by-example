/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CantorSpace.Luzin
public import TopologyByExample.Forcing.CantorSpace.NullCodes
public import TopologyByExample.Forcing.CantorSpace.Rothberger
public import TopologyByExample.Forcing.CantorSpace.Sierpinski
public import TopologyByExample.Forcing.Cohen.Covering
public import TopologyByExample.Forcing.Cohen.Luzin
public import TopologyByExample.Forcing.Cohen.Reals
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Order.BigOperators.Group.Finset

/-!
# Unions and intersections of trees

The measure of finite unions and intersections of trees, and of a decreasing sequence of trees.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
The level formula and intersection bound were shared with the cylinder estimates by
Codex (OpenAI's AI model) under the direction of Vinicius de Oliveira Rodrigues.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section

section MeasureAlgebra

variable {M : Set ZFSet.{u}} [TransitiveModel M]

theorem rndIsTree_union {A B : ZFSet.{u}} (hA : rndIsTree A) (hB : rndIsTree B) :
    rndIsTree (A ∪ B) :=
  ⟨fun _ hs => (ZFSet.mem_union.mp hs).elim (fun h => hA.1 h) (fun h => hB.1 h),
   fun s hs m hm hsub => (ZFSet.mem_union.mp hs).elim
     (fun h => ZFSet.mem_union.mpr (Or.inl (hA.2 s h m hm hsub)))
     (fun h => ZFSet.mem_union.mpr (Or.inr (hB.2 s h m hm hsub)))⟩

theorem rndIsTree_inter {A B : ZFSet.{u}} (hA : rndIsTree A) (hB : rndIsTree B) :
    rndIsTree (A ∩ B) :=
  ⟨fun _ hs => hA.1 (ZFSet.mem_inter.mp hs).1,
   fun s hs m hm hsub => ZFSet.mem_inter.mpr
     ⟨hA.2 s (ZFSet.mem_inter.mp hs).1 m hm hsub,
      hB.2 s (ZFSet.mem_inter.mp hs).2 m hm hsub⟩⟩

/-- Inclusion-exclusion for the proportions of nodes on one level. -/
theorem rndDensity_union_add_inter (A B : ZFSet.{u}) (n : ℕ) :
    rndDensity (A ∪ B) n + rndDensity (A ∩ B) n = rndDensity A n + rndDensity B n := by
  unfold rndDensity
  rw [← add_div, ← add_div]
  congr 1
  have hU : rndLevelSet (A ∪ B) n = rndLevelSet A n ∪ rndLevelSet B n := by
    ext v; simp only [Finset.mem_union, mem_rndLevelSet, ZFSet.mem_union]
  have hI : rndLevelSet (A ∩ B) n = rndLevelSet A n ∩ rndLevelSet B n := by
    ext v; simp only [Finset.mem_inter, mem_rndLevelSet, ZFSet.mem_inter]
  rw [hU, hI]
  exact_mod_cast Finset.card_union_add_card_inter (rndLevelSet A n) (rndLevelSet B n)

private theorem rndMeas_union_add_inter {A B : ZFSet.{u}} (hA : rndIsTree A) (hB : rndIsTree B) :
    rndMeas (A ∪ B) + rndMeas (A ∩ B) = rndMeas A + rndMeas B := by
  apply le_antisymm
  · by_contra hGt; push Not at hGt
    let δ := (rndMeas (A ∪ B) + rndMeas (A ∩ B) - (rndMeas A + rndMeas B)) / 2
    have hδDef : 2 * δ = rndMeas (A ∪ B) + rndMeas (A ∩ B) - (rndMeas A + rndMeas B) := by
      dsimp only [δ]; ring
    have hδ : 0 < δ := by linarith
    obtain ⟨n₁, hn₁⟩ := exists_rndDensity_lt (T := A) (by linarith : rndMeas A < rndMeas A + δ)
    obtain ⟨n₂, hn₂⟩ := exists_rndDensity_lt (T := B) (by linarith : rndMeas B < rndMeas B + δ)
    let N := max n₁ n₂
    have h1 := lt_of_le_of_lt (rndDensity_antitone hA (le_max_left n₁ n₂)) hn₁
    have h2 := lt_of_le_of_lt (rndDensity_antitone hB (le_max_right n₁ n₂)) hn₂
    linarith [rndMeas_le_density (A ∪ B) N, rndMeas_le_density (A ∩ B) N,
      rndDensity_union_add_inter A B N, hδDef]
  · by_contra hLt; push Not at hLt
    let δ := (rndMeas A + rndMeas B - (rndMeas (A ∪ B) + rndMeas (A ∩ B))) / 2
    have hδDef : 2 * δ = rndMeas A + rndMeas B - (rndMeas (A ∪ B) + rndMeas (A ∩ B)) := by
      dsimp only [δ]; ring
    have hδ : 0 < δ := by linarith
    obtain ⟨n₁, hn₁⟩ := exists_rndDensity_lt (T := A ∪ B)
      (by linarith : rndMeas (A ∪ B) < rndMeas (A ∪ B) + δ)
    obtain ⟨n₂, hn₂⟩ := exists_rndDensity_lt (T := A ∩ B)
      (by linarith : rndMeas (A ∩ B) < rndMeas (A ∩ B) + δ)
    let N := max n₁ n₂
    have h1 := lt_of_le_of_lt
      (rndDensity_antitone (rndIsTree_union hA hB) (le_max_left n₁ n₂)) hn₁
    have h2 := lt_of_le_of_lt
      (rndDensity_antitone (rndIsTree_inter hA hB) (le_max_right n₁ n₂)) hn₂
    linarith [rndMeas_le_density A N, rndMeas_le_density B N,
      rndDensity_union_add_inter A B N, hδDef]

theorem rndMeas_le_one (T : ZFSet.{u}) : rndMeas T ≤ 1 :=
  le_trans (rndMeas_le_density T 0) (rndDensity_le_one T 0)

/-- The intersection bound uses only level counts and holds even without prefix closure. -/
theorem rndMeas_inter_ge_sub (A B : ZFSet.{u}) :
    rndMeas A + rndMeas B - 1 ≤ rndMeas (A ∩ B) := by
  refine le_rndMeas_iff.mpr fun n ↦ ?_
  linarith [rndDensity_union_add_inter A B n, rndMeas_le_density A n,
    rndMeas_le_density B n, rndDensity_le_one (A ∪ B) n]

theorem rndMeas_inter_ge {A B : ZFSet.{u}} (_hA : rndIsTree A) (_hB : rndIsTree B) :
    rndMeas A + rndMeas B - 1 ≤ rndMeas (A ∩ B) :=
  rndMeas_inter_ge_sub _ _

theorem rndMeas_union_le_add {A B : ZFSet.{u}} (hA : rndIsTree A) (hB : rndIsTree B) :
    rndMeas (A ∪ B) ≤ rndMeas A + rndMeas B := by
  linarith [rndMeas_union_add_inter hA hB, rndMeas_nonneg (A ∩ B)]

/-- Finite union of a family `f : Fin j → ZFSet` of binary trees. -/
def rndFinUnion : {j : ℕ} → (Fin j → ZFSet.{u}) → ZFSet.{u}
  | 0, _ => ∅
  | _ + 1, f => f 0 ∪ rndFinUnion (fun i => f i.succ)

theorem mem_rndFinUnion : ∀ {j : ℕ} {f : Fin j → ZFSet.{u}} {s : ZFSet.{u}},
    s ∈ rndFinUnion f ↔ ∃ i : Fin j, s ∈ f i
  | 0, _, _ => by
    simp only [rndFinUnion, ZFSet.notMem_empty, false_iff, not_exists]
    intro i; exact Fin.elim0 i
  | _ + 1, f, s => by
    rw [rndFinUnion, ZFSet.mem_union, mem_rndFinUnion]
    constructor
    · rintro (h0 | ⟨i, hi⟩)
      · exact ⟨0, h0⟩
      · exact ⟨i.succ, hi⟩
    · rintro ⟨i, hi⟩; refine Fin.cases ?_ ?_ i hi
      · intro h0; exact Or.inl h0
      · intro j hj; exact Or.inr ⟨j, hj⟩

theorem rndFinUnion_mem : ∀ {j : ℕ} {f : Fin j → ZFSet.{u}},
    (∀ i, f i ∈ M) → rndFinUnion f ∈ M
  | 0, _, _ => TransitiveModel.empty_mem M
  | _ + 1, _, hf => TransitiveModel.union_mem (hf 0) (rndFinUnion_mem fun i => hf i.succ)

theorem rndFinUnion_isTree : ∀ {j : ℕ} {f : Fin j → ZFSet.{u}},
    (∀ i, rndIsTree (f i)) → rndIsTree (rndFinUnion f)
  | 0, _, _ => ⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ h => (ZFSet.notMem_empty _ h).elim⟩
  | _ + 1, _, hf => rndIsTree_union (hf 0) (rndFinUnion_isTree fun i => hf i.succ)

theorem rndMeas_rndFinUnion_le : ∀ {j : ℕ} {f : Fin j → ZFSet.{u}},
    (∀ i, rndIsTree (f i)) → rndMeas (rndFinUnion f) ≤ ∑ i : Fin j, rndMeas (f i)
  | 0, _, _ => by
    dsimp only [rndFinUnion]; rw [Fin.sum_univ_zero]
    have h0 : rndDensity (∅ : ZFSet.{u}) 0 = 0 := by
      unfold rndDensity rndLevelSet
      simp only [ZFSet.notMem_empty, Finset.filter_false, Finset.card_empty,
        Nat.cast_zero, zero_div]
    linarith [rndMeas_le_density ∅ 0]
  | n + 1, f, hf => by
    dsimp only [rndFinUnion]
    rw [Fin.sum_univ_succ]
    have h1 := rndMeas_union_le_add (hf 0) (rndFinUnion_isTree fun i : Fin n => hf i.succ)
    have h2 := rndMeas_rndFinUnion_le (f := fun i : Fin n => f i.succ) fun i => hf i.succ
    linarith

theorem rndMeas_rndFinUnion_eq_sum : ∀ {j : ℕ} {f : Fin j → ZFSet.{u}},
    (∀ i, rndIsTree (f i)) → (∀ a b, a ≠ b → rndMeas (f a ∩ f b) = 0) →
    rndMeas (rndFinUnion f) = ∑ i : Fin j, rndMeas (f i)
  | 0, _, _, _ => by
    dsimp only [rndFinUnion]; rw [Fin.sum_univ_zero]
    have h0 : rndDensity (∅ : ZFSet.{u}) 0 = 0 := by
      unfold rndDensity rndLevelSet
      simp only [ZFSet.notMem_empty, Finset.filter_false, Finset.card_empty,
        Nat.cast_zero, zero_div]
    linarith [rndMeas_le_density ∅ 0, rndMeas_nonneg (∅ : ZFSet.{u})]
  | n + 1, f, hf, hDisj => by
    dsimp only [rndFinUnion]
    rw [Fin.sum_univ_succ]
    have hTailTree := rndFinUnion_isTree (fun i : Fin n => hf i.succ)
    have hInter0 : rndMeas (f 0 ∩ rndFinUnion (fun i : Fin n => f i.succ)) = 0 := by
      apply le_antisymm _ (rndMeas_nonneg _)
      have hEq : f 0 ∩ rndFinUnion (fun i : Fin n => f i.succ) =
          rndFinUnion (fun i : Fin n => f 0 ∩ f i.succ) := by
        ext s; simp only [ZFSet.mem_inter, mem_rndFinUnion]
        exact ⟨fun ⟨h0, i, hi⟩ => ⟨i, h0, hi⟩, fun ⟨i, h0, hi⟩ => ⟨h0, i, hi⟩⟩
      rw [hEq]
      have hLe := rndMeas_rndFinUnion_le (f := fun i : Fin n => f 0 ∩ f i.succ)
        fun i => rndIsTree_inter (hf 0) (hf i.succ)
      have h0 : ∀ i : Fin n, rndMeas (f 0 ∩ f i.succ) = 0 :=
        fun i => hDisj 0 i.succ (Fin.succ_ne_zero i).symm
      simpa only [h0, Finset.sum_const_zero] using hLe
    have hAdd := rndMeas_union_add_inter (hf 0) hTailTree
    rw [hInter0, add_zero] at hAdd
    rw [hAdd, rndMeas_rndFinUnion_eq_sum (f := fun i : Fin n => f i.succ) (fun i => hf i.succ)
      (fun a b hab => hDisj a.succ b.succ (fun h => hab (Fin.succ_injective _ h)))]

/-- Finite intersection of the first `N` trees `G 0, ..., G (N - 1)` inside `S₀`. -/
def rndFinInter (S₀ : ZFSet.{u}) (G : ℕ → ZFSet.{u}) : ℕ → ZFSet.{u}
  | 0 => S₀
  | n + 1 => rndFinInter S₀ G n ∩ G n

theorem mem_rndFinInter {S₀ : ZFSet.{u}} {G : ℕ → ZFSet.{u}} :
    ∀ {N : ℕ} {s : ZFSet.{u}}, s ∈ rndFinInter S₀ G N ↔ s ∈ S₀ ∧ ∀ m < N, s ∈ G m
  | 0, _ => by simp only [rndFinInter, Nat.not_lt_zero, false_implies, implies_true, and_true]
  | n + 1, s => by
    rw [rndFinInter, ZFSet.mem_inter, mem_rndFinInter]
    constructor
    · rintro ⟨⟨hS, hlt⟩, hn⟩
      refine ⟨hS, fun m hm => ?_⟩
      rcases Nat.lt_succ_iff_lt_or_eq.mp hm with h | rfl
      · exact hlt m h
      · exact hn
    · rintro ⟨hS, hall⟩
      exact ⟨⟨hS, fun m hm => hall m (Nat.lt_succ_of_lt hm)⟩, hall n (Nat.lt_succ_self n)⟩

theorem rndFinInter_isTree {S₀ : ZFSet.{u}} {G : ℕ → ZFSet.{u}}
    (hS₀ : rndIsTree S₀) (hG : ∀ m, rndIsTree (G m)) :
    ∀ N, rndIsTree (rndFinInter S₀ G N)
  | 0 => hS₀
  | n + 1 => rndIsTree_inter (rndFinInter_isTree hS₀ hG n) (hG n)

/-- Compactness of finite levels: if a countable intersection `Q = { s ∈ S₀ | ∀ m, s ∈ G m }`
has every finite initial intersection of measure `≥ c`, then `rndMeas Q ≥ c`. -/
theorem rndMeas_iInter_ge {S₀ Q : ZFSet.{u}} {G : ℕ → ZFSet.{u}} {c : ℝ}
    (hQChar : ∀ s, s ∈ Q ↔ s ∈ S₀ ∧ ∀ m : ℕ, s ∈ G m)
    (hFinGe : ∀ N : ℕ, c ≤ rndMeas (rndFinInter S₀ G N)) :
    c ≤ rndMeas Q := by
  refine le_rndMeas_iff.mpr fun L => ?_
  -- Every `v ∈ Fin L → Bool` outside `rndLevelSet Q L` fails some `G m`; take `N` above them all.
  let Bad := open Classical in
    (Finset.univ : Finset (Fin L → Bool)).filter
      (fun v => rndOfFinBool.{u} v ∈ S₀ ∧ ¬ ∀ m : ℕ, rndOfFinBool.{u} v ∈ G m)
  let witness (v : Fin L → Bool) : ℕ :=
    open Classical in
    if h : ∃ m : ℕ, rndOfFinBool.{u} v ∉ G m then Classical.choose h + 1 else 0
  let N := Bad.sup witness
  have hSub : rndLevelSet (rndFinInter S₀ G N) L ⊆ rndLevelSet Q L := fun v hv => by
    obtain ⟨hvS, hvAll⟩ := mem_rndFinInter.mp (mem_rndLevelSet.mp hv)
    refine mem_rndLevelSet.mpr ((hQChar _).mpr ⟨hvS, fun m => ?_⟩)
    by_contra hNot
    have hvBad : v ∈ Bad := by
      open Classical in
      exact Finset.mem_filter.mpr ⟨Finset.mem_univ v, hvS, fun hall => hNot (hall m)⟩
    have hex : ∃ m' : ℕ, rndOfFinBool.{u} v ∉ G m' := ⟨m, hNot⟩
    have hLe : witness v ≤ N := Finset.le_sup hvBad
    have hWit : witness v = Classical.choose hex + 1 := by
      open Classical in simp only [witness, hex, ↓reduceDIte]
    exact Classical.choose_spec hex (hvAll (Classical.choose hex) (by omega))
  have hDensLe : rndDensity (rndFinInter S₀ G N) L ≤ rndDensity Q L := by
    unfold rndDensity
    exact div_le_div_of_nonneg_right (by exact_mod_cast Finset.card_le_card hSub) (by positivity)
  exact le_trans (hFinGe N) (le_trans (rndMeas_le_density _ L) hDensLe)

end MeasureAlgebra

end

end TopologyByExample.Forcing
