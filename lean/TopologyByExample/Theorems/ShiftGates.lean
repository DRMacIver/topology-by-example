/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ShiftAlphabet

/-!
# Commuting and diagonal copies inside the shift group

Below a given position all generators act only on words with a negative
letter at that position. Conjugation by the row interchange changes that
condition to row zero, while conjugation by the increment allows both.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Equiv

namespace TopologyByExample.Copies.Gates

private theorem fixed (i : ℤ) (x : Ω) (hx : ¬(Active i x ∧ (x i).1 < 0))
    (g : Perm Ω) (hg : g ∈ L i) : g x = x := by
  have fix (j : ℤ) (hj : j < i) (t : Perm Letter) : gate j t x = x := by
    have h : ¬Active j x := fun hu ↦ hx ⟨fun k hk ↦ hu k (hj.trans hk), hu i hj⟩
    funext k
    simp [gate_apply, h]
  induction hg using Subgroup.closure_induction with
  | mem g hg =>
    obtain ⟨j, hj, rfl | rfl⟩ := hg
    · exact fix j hj u
    · exact fix j hj v
  | one => rfl
  | mul g h _ _ ig ih => rw [Perm.mul_apply, ih, ig]
  | inv g _ ig => exact Perm.inv_eq_iff_eq.mpr ig.symm

private theorem separated (i : ℤ) (h : Perm Ω) (hh : h ∈ L i)
    (k : Perm Ω) (hk : k ∈ L i) : Perm.Disjoint h (a i * k * (a i)⁻¹) := by
  intro x
  by_cases hx : Active i x ∧ (x i).1 < 0
  · have he : (a i)⁻¹ x i = u.symm (x i) := by
      rw [a, gate_inv, gate_apply, ite_eq_left ⟨rfl, hx.1⟩]
    have hn : ¬(Active i ((a i)⁻¹ x) ∧ ((a i)⁻¹ x i).1 < 0) := by
      rw [he, u_neg]
      exact fun h ↦ hx.2.ne h.2
    right
    rw [Perm.mul_apply, Perm.mul_apply, fixed i _ hn k hk]
    exact (a i).apply_symm_apply x
  · exact Or.inl (fixed i x hx h hh)

/-- The two subgroups have disjoint supports, so commute elementwise. -/
theorem comm (i : ℤ) (h : Perm Ω) (hh : h ∈ L i) (k : Perm Ω) (hk : k ∈ L i) :
    Commute h (a i * k * (a i)⁻¹) :=
  (separated i h hh k hk).commute

/-- An element of both subgroups fixes every word. -/
theorem disj (i : ℤ) (h : Perm Ω) (hh : h ∈ L i)
    (hk : a i * h * (a i)⁻¹ ∈ L i) : h = 1 := by
  apply (MulAut.conj (a i)).injective
  rw [map_one]
  exact Equiv.ext fun x ↦ (separated i _ hk h hh x).elim id id

variable {j i : ℤ}

private theorem higher (h : j < i) (t : Perm Letter) (x : Ω) :
    Active i (gate j t x) ↔ Active i x := by
  constructor
  · intro ha k hk
    simpa only [other j t x (h.trans hk).ne'] using ha k hk
  · intro ha k hk
    rw [other j t x (h.trans hk).ne']
    exact ha k hk

open Classical in
private theorem conjugated (h : j < i) (t r : Perm Letter) (x : Ω) (k : ℤ) :
    (gate i t * gate j r * (gate i t)⁻¹) x k =
      if k = j ∧ Active j ((gate i t)⁻¹ x) then r (x k) else x k := by
  obtain ⟨y, rfl⟩ := (gate i t).surjective x
  have hc : (gate i t)⁻¹ (gate i t y) = y := (gate i t).symm_apply_apply y
  rw [Perm.mul_apply, hc, Perm.mul_apply]
  by_cases hk : k = i
  · subst k
    rw [ite_eq_right (fun e ↦ h.ne' e.1), gate_apply, other j r y h.ne', gate_apply i t y]
    exact ite_cond_congr (propext (and_congr_right fun _ ↦ higher h r y))
  · rw [other i t _ hk, other i t y hk, gate_apply]

private def Except (j i : ℤ) (x : Ω) : Prop :=
  ∀ k : ℤ, j < k → k ≠ i → (x k).1 < 0

private theorem test_iff (h : j < i) (x : Ω) :
    Active j x ↔ Except j i x ∧ (x i).1 < 0 := by
  refine ⟨fun ha ↦ ⟨fun k hk _ ↦ ha k hk, ha i h⟩, ?_⟩
  rintro ⟨he, hi⟩ k hk
  by_cases e : k = i
  · exact e.symm ▸ hi
  · exact he k hk e

private theorem changed_test (h : j < i) (t : Perm Letter) (x : Ω) :
    Active j ((gate i t)⁻¹ x) ↔ Except j i x ∧ (t.symm (x i)).1 < 0 := by
  have hE : Except j i (gate i t.symm x) ↔ Except j i x := by
    constructor
    · intro hx k hk he
      simpa only [other i t.symm x he] using hx k hk he
    · intro hx k hk he
      rw [other i t.symm x he]
      exact hx k hk he
  rw [test_iff h, gate_inv, hE]
  by_cases he : Except j i x
  · have ha : Active i x := fun k hk ↦ he k (h.trans hk) hk.ne'
    rw [gate_apply, ite_eq_left ⟨rfl, ha⟩]
  · simp [he]

private theorem diag_gate (h : j < i) (r : Perm Letter) (hr : gate j r ∈ L i) :
    b i * gate j r * (b i)⁻¹ = gate j r * (a i * gate j r * (a i)⁻¹) := by
  classical
  apply Equiv.ext
  intro x
  have ha : Active j ((a i)⁻¹ x) ↔ Except j i x ∧ (x i).1 = 0 := by
    rw [a, changed_test h, u_neg]
  have hb : Active j ((b i)⁻¹ x) ↔ Except j i x ∧ (x i).1 ≤ 0 := by
    rw [b, changed_test h, v_neg]
  have hc := test_iff h x
  by_cases hx : Active j x
  · have hn : ¬Active j ((a i)⁻¹ x) := fun ht ↦ (hc.mp hx).2.ne (ha.mp ht).2
    have hp : Active j ((b i)⁻¹ x) := hb.mpr ⟨(hc.mp hx).1, (hc.mp hx).2.le⟩
    have hf : (a i * gate j r * (a i)⁻¹) x = x := by
      funext k
      rw [a, conjugated h]
      exact ite_eq_right (fun ht ↦ hn ht.2)
    rw [Perm.mul_apply (gate j r), hf]
    funext k
    rw [b, conjugated h, gate_apply]
    exact ite_cond_congr (propext (and_congr_right fun _ ↦ iff_of_true hp hx))
  · have hf : gate j r x = x := by funext k; simp [gate_apply, hx]
    have he : Active j ((b i)⁻¹ x) ↔ Active j ((a i)⁻¹ x) := by
      rw [ha, hb]
      constructor
      · rintro ⟨ht, hk⟩
        exact ⟨ht, hk.antisymm (not_lt.mp fun hn ↦ hx (hc.mpr ⟨ht, hn⟩))⟩
      · exact fun ht ↦ ⟨ht.1, ht.2.le⟩
    rw [(comm i _ hr _ hr).eq, Perm.mul_apply _ (gate j r), hf]
    funext k
    rw [b, a, conjugated h, conjugated h]
    exact ite_cond_congr (propext (and_congr_right fun _ ↦ he))

/-- Raising the row number conjugates a lower word to the product of
that word and its commuting copy. -/
theorem diag (i : ℤ) (h : Perm Ω) (hh : h ∈ L i) :
    b i * h * (b i)⁻¹ = h * (a i * h * (a i)⁻¹) := by
  change MulAut.conj (b i) h = h * MulAut.conj (a i) h
  induction hh using Subgroup.closure_induction with
  | mem g hg =>
    have hm : g ∈ L i := Subgroup.subset_closure hg
    obtain ⟨j, hj, rfl | rfl⟩ := hg
    · exact diag_gate hj u hm
    · exact diag_gate hj v hm
  | one => rw [map_one, map_one, one_mul]
  | mul g k hg hk ig ik =>
    rw [map_mul, map_mul, ig, ik]
    exact (comm i k hk g hg).symm.mul_mul_mul_comm _ _
  | inv g hg ig =>
    rw [map_inv, map_inv, ig]
    exact (comm i g hg g hg).mul_inv

end TopologyByExample.Copies.Gates
