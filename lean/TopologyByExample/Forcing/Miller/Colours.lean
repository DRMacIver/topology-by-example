/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.Graft
public import TopologyByExample.Forcing.Miller.Width
import all TopologyByExample.Forcing.Proper.Laver
import Mathlib.Data.Set.Finite.Range

/-!
# A finite list of colours at a Miller fusion step

At each protected split, keep one colour occurring on unboundedly
many grafting sites and one attainable colour for each reservation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

variable {ι : Type*} [Finite ι]

private theorem unbounded_colour {P : ι → ZFSet.{u} → Prop}
    (hd : ∀ m ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, m ∈ k ∧ ∃ i, P i k) :
    ∃ i, ∀ m ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, m ∈ k ∧ P i k := by
  by_contra! h
  have aux (A : Set ι) (ha : A.Finite) :
      ∃ m ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega, m ∈ k → ∀ i ∈ A, ¬ P i k := by
    induction A, ha using Set.Finite.induction_on with
    | empty => exact ⟨_, ZFSet.omega_zero, fun _ _ _ i hi ↦ (Set.notMem_empty i hi).elim⟩
    | @insert i A _ _ ih =>
      obtain ⟨b, hb, hbound⟩ := ih
      obtain ⟨c, hc, hnew⟩ := h i
      refine ⟨b ∪ c, union_mem_of_isOrdinal isOrdinal_omega hb hc, fun k hk hbc j hj ↦ ?_⟩
      obtain ⟨hb', hc'⟩ := mem_of_union_mem_omega hb hc hk hbc
      rcases hj with rfl | hj
      · exact hnew k hk hc'
      exact hbound k hk hb' j hj
  obtain ⟨m, hm, h'⟩ := aux Set.univ Set.finite_univ
  obtain ⟨k, hk, hl, i, hi⟩ := hd m hm
  exact h' k hk hl i trivial hi

private theorem split_colours {T t : ZFSet.{u}} {n : ℕ} (C : ι → ZFSet.{u} → Prop)
    (hc : ∀ v ∈ T, ∃ i, C i v) (ht : MillerProtected (zfNat n) T t) :
    ∃ g : Fin (n + 1) → ι,
      (∀ m ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, m ∈ k ∧
        MillerSite (zfNat n) T (snoc t k) ∧ ∃ i, C (g i) (snoc t k)) ∧
      ∀ k ∈ ZFSet.omega, MillerReserved (zfNat n) T t k → ∃ i, C (g i) (snoc t k) := by
  let P (i k) := MillerSite (zfNat n) T (snoc t k) ∧ C i (snoc t k)
  have h : ∀ m ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, m ∈ k ∧ ∃ i, P i k := by
    intro m hm
    obtain ⟨k, hk, hl, hs⟩ := ht.sites (zfNat_mem_omega n) hm
    obtain ⟨i, hi⟩ := hc _ hs.1
    exact ⟨k, hk, hl, i, hs, hi⟩
  obtain ⟨i, hi⟩ := unbounded_colour h
  have he (j : Fin n) : ∃ c, ∀ k ∈ ZFSet.omega, MillerNext T t (zfNat j.val) k →
      C c (snoc t k) := by
    obtain ⟨k, hk, hnext⟩ := ht.split.next (zfNat_mem_omega j.val)
    obtain ⟨c, hc⟩ := hc _ hnext.2.1
    exact ⟨c, fun _ hl hn ↦ (hnext.unique hn hk hl) ▸ hc⟩
  choose f hf using he
  refine ⟨Fin.cases i f, ?_, ?_⟩
  · intro m hm
    obtain ⟨k, hk, hl, hs, h'⟩ := hi m hm
    exact ⟨k, hk, hl, hs, 0, h'⟩
  rintro k hk ⟨m, hm, hr⟩
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hm)
  let a : Fin n := ⟨j, zfNat_mem_iff.mp hm⟩
  exact ⟨a.succ, hf a k hk hr⟩

/-- A list of at most `millerWidth n` colours suffices to retain all
the required grafting sites. -/
theorem miller_choose_colours {T : ZFSet.{u}} (hT : IsMillerTree M T)
    (n : ℕ) (C : ι → ZFSet.{u} → Prop) (hc : ∀ v ∈ T, ∃ i, C i v) :
    ∃ f : Fin (millerWidth n) → ι,
      MillerSites (zfNat n) T (ZFSet.sep
        (fun v ↦ MillerSite (zfNat n) T v ∧ ∃ i, C (f i) v) T) := by
  obtain ⟨g, hg⟩ := miller_protected_nodes hT n
  choose c h1 h2 using fun i ↦ split_colours C hc ((hg _).mp ⟨i, rfl⟩)
  rw [millerWidth, pow_succ]
  let e : Fin ((n + 1) ^ n) × Fin (n + 1) ≃ Fin ((n + 1) ^ n * (n + 1)) := finProdFinEquiv
  let f (i) := c (e.symm i).1 (e.symm i).2
  have hf (i j) : f (e (i, j)) = c i j := by simp only [f, e.symm_apply_apply]
  refine ⟨f, fun _ hv ↦ (ZFSet.mem_sep.mp hv).2.1, ?_, ?_⟩
  · intro u hu m hm
    obtain ⟨i, rfl⟩ := (hg _).mpr hu
    obtain ⟨k, hk, hl, hs, j, hc⟩ := h1 i m hm
    exact ⟨k, hk, hl, ZFSet.mem_sep.mpr ⟨hs.1, hs, e (i, j), by rw [hf]; exact hc⟩⟩
  intro u hu k hk hr hb
  obtain ⟨i, rfl⟩ := (hg _).mpr hu
  obtain ⟨j, hc⟩ := h2 i k hk hr
  exact ZFSet.mem_sep.mpr ⟨hr.child, hu.site hk hr.child hb, e (i, j), by rw [hf]; exact hc⟩

end TopologyByExample.Forcing
