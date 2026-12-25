/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Algebra.Group.End
public import Mathlib.GroupTheory.FreeGroup.Reduce
import Mathlib.Data.Fintype.Sum
import Mathlib.Data.Fintype.EquivFin

/-!
# Free groups are residually finite

For every element `g ≠ 1` of a free group there is a homomorphism to a group of permutations of a
finite set that does not map `g` to `1`. The proof is the usual one: let `g` be given by a reduced
word of length `n`. The letters of the word give partial injections of `{0, …, n}`, which can be
extended to permutations such that `g` maps `n` to `0`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Equiv

namespace TopologyByExample.OpenProblems.Resolved.FreeResiduallyFinite

variable {I : Type*}

open scoped Classical in
/-- The image of a position under the generator `i`. -/
private noncomputable def step (L : List (I × Bool)) (i : I) (k : Fin (L.length + 1)) :
    Fin (L.length + 1) :=
  if L[k.val - 1]? = some (i, true) ∧ 0 < k.val then ⟨k.val - 1, by omega⟩
  else ⟨min (k.val + 1) L.length, by omega⟩

private theorem exists_perm {L : List (I × Bool)} (hL : FreeGroup.IsReduced L)
    (i : I) : ∃ σ : Perm (Fin (L.length + 1)), ∀ j (hj : j < L.length),
      (L[j] = (i, true) → σ ⟨j + 1, by omega⟩ = ⟨j, by omega⟩) ∧
      (L[j] = (i, false) → σ ⟨j, by omega⟩ = ⟨j + 1, by omega⟩) := by
  classical
  have hred (j) (hj : j + 1 < L.length) (h : L[j].1 = L[j + 1].1) : L[j].2 = L[j + 1].2 :=
    List.isChain_iff_getElem.1 hL j hj h
  let s : Finset (Fin (L.length + 1)) := Finset.univ.filter fun k ↦
    (L[k.val - 1]? = some (i, true) ∧ 0 < k.val) ∨ L[k.val]? = some (i, false)
  have hs : Set.InjOn (step L i) s := by
    rintro ⟨a, ha⟩ hx ⟨b, hb⟩ hy hab
    simp only [s, Finset.coe_filter, Finset.mem_univ, true_and, Set.mem_ofPred_eq] at hx hy
    simp only [step] at hab
    rw [Fin.mk.injEq]
    split_ifs at hab with h1 h2 h2
    · rw [Fin.mk.injEq] at hab
      omega
    · have h3 := hy.resolve_left h2
      rw [Fin.mk.injEq] at hab
      obtain ⟨h4, h5⟩ := List.getElem?_eq_some_iff.1 h3
      obtain ⟨h6, h7⟩ := List.getElem?_eq_some_iff.1 h1.1
      have h8 : a - 1 = b + 1 := by omega
      have := hred b (by omega)
      simp [← h8, h5, h7] at this
    · have h3 := hx.resolve_left h1
      rw [Fin.mk.injEq] at hab
      obtain ⟨h4, h5⟩ := List.getElem?_eq_some_iff.1 h3
      obtain ⟨h6, h7⟩ := List.getElem?_eq_some_iff.1 h2.1
      have h8 : b - 1 = a + 1 := by omega
      have := hred a (by omega)
      simp [← h8, h5, h7] at this
    · obtain ⟨h4, h5⟩ := List.getElem?_eq_some_iff.1 (hx.resolve_left h1)
      obtain ⟨h6, h7⟩ := List.getElem?_eq_some_iff.1 (hy.resolve_left h2)
      rw [Fin.mk.injEq] at hab
      omega
  obtain ⟨σ, hσ⟩ := Finset.exists_equiv_extend_of_card_eq (t := Finset.univ) (by simp)
    (Finset.subset_univ _) hs
  refine ⟨σ.trans (Equiv.subtypeUnivEquiv Finset.mem_univ), fun j hj ↦ ⟨fun h ↦ ?_, fun h ↦ ?_⟩⟩
  · have h1 : (L[j + 1 - 1]? = some (i, true) ∧ 0 < j + 1) := by simp [hj, h]
    refine (hσ ⟨j + 1, by omega⟩ (Finset.mem_filter.2 ⟨Finset.mem_univ _, .inl h1⟩)).trans ?_
    simp only [step]
    rw [ite_eq_left h1]
    simp
  · refine (hσ ⟨j, by omega⟩ (Finset.mem_filter.2
      ⟨Finset.mem_univ _, .inr (by simp [hj, h])⟩)).trans ?_
    simp only [step]
    rw [ite_eq_right]
    · simp only [Fin.mk.injEq]
      omega
    · rintro ⟨h1, h2⟩
      obtain ⟨h6, h7⟩ := List.getElem?_eq_some_iff.1 h1
      have := hred (j - 1) (by omega)
      simp [show j - 1 + 1 = j by omega, h7, h] at this

/-- Free groups are residually finite. -/
public theorem exists_perm_ne_one (g : FreeGroup I) (hg : g ≠ 1) :
    ∃ (n : ℕ) (ψ : FreeGroup I →* Perm (Fin n)), ψ g ≠ 1 := by
  classical
  let L := g.toWord
  have hL : FreeGroup.IsReduced L := FreeGroup.isReduced_toWord
  choose σ hσ using exists_perm hL
  refine ⟨_, FreeGroup.lift σ, fun h ↦ ?_⟩
  have h1 (k : ℕ) (hk : k ≤ L.length) :
      FreeGroup.lift σ (FreeGroup.mk (L.drop (L.length - k))) ⟨L.length, by omega⟩ =
        ⟨L.length - k, by omega⟩ := by
    induction k with
    | zero => simp [← FreeGroup.one_eq_mk]
    | succ k ih =>
      have h2 : L.length - (k + 1) < L.length := by omega
      have h3 : L.length - (k + 1) + 1 = L.length - k := by omega
      rw [List.drop_eq_getElem_cons h2, h3, ← List.singleton_append, ← FreeGroup.mul_mk, map_mul,
        Perm.mul_apply, ih (by omega)]
      rcases hx : L[L.length - (k + 1)] with ⟨i, _ | _⟩
      · have := (hσ i _ h2).2 hx
        rw [FreeGroup.lift_mk]
        simp only [List.map_cons, List.map_nil, List.prod_singleton, Bool.cond_false]
        rw [Perm.inv_eq_iff_eq, this]
        simp [h3]
      · have := (hσ i _ h2).1 hx
        rw [FreeGroup.lift_mk]
        simp only [List.map_cons, List.map_nil, List.prod_singleton, Bool.cond_true]
        rw [← this]
        simp [h3]
  have h4 := h1 L.length le_rfl
  simp only [Nat.sub_self, List.drop_zero] at h4
  rw [FreeGroup.mk_toWord, h] at h4
  have h5 : L.length = 0 := congrArg Fin.val h4
  exact hg (FreeGroup.toWord_eq_nil_iff.1 (List.length_eq_zero_iff.1 h5))

end TopologyByExample.OpenProblems.Resolved.FreeResiduallyFinite
