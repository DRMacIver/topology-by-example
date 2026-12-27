/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.CellSphere

/-!
# Cohomology of the boundary of a simplex

An extension to the simplex has coboundary either zero or
the fundamental cochain. In the latter case correct by a
facet. Contraction of the remaining cocycle gives a complete
classification.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

theorem Simplex.scalar {p : ℕ} {a : Co (Simplex p)} (h : d a = 0) :
    cl a = 0 ∨ cl a = 1 := by
  have hd := congrArg cl (Simplex.contraction a)
  rw [h, map_zero, zero_add, cl_d, map_add] at hd
  have he := eq_of_sum_zero hd.symm
  rw [he]
  rcases F_cases (a (.mk (Simplex.origin p))) with hx | hx
  · left
    have hz : Simplex.retract a = 0 := by
      funext z
      obtain ⟨k, x, rfl⟩ := z.mk_surjective
      rw [Simplex.retract_apply, hx, ite_self]
      rfl
    rw [hz, map_zero]
  · right
    have hz : Simplex.retract a = unitCo _ := by
      funext z
      obtain ⟨k, x, rfl⟩ := z.mk_surjective
      rw [Simplex.retract_apply, hx, unitCo_mk]
    rw [hz, H.one_def]

namespace Sphere

open Cell

variable {m n : ℕ}

theorem restriction {b : Co (Simplex (m + 1))} (hb : Normal n b) (hd : d b = 0) :
    cl (pull (incl m) b) = 0 ∨ n = 0 ∧ cl (pull (incl m) b) = 1 := by
  rw [← act_cl _ hd]
  cases n with
  | zero =>
    rcases Simplex.scalar hd with he | he
    · exact Or.inl (by rw [he, map_zero])
    · exact Or.inr ⟨rfl, by rw [he, act_one]⟩
  | succ n =>
    rw [positiveAcyclic_iff.mp (Simplex.positive_acyclic _) hb.pure hd, map_zero]
    exact Or.inl rfl

theorem classify (hm : 0 < m) {x : H (Sphere m)} (hx : Pure n x.val) :
    x = 0 ∨ n = 0 ∧ x = 1 ∨ n = m ∧ x = cl (generator m) := by
  obtain ⟨b, hb, he⟩ := (Normal.from_class hx).extend (incl m)
  have hr : Rel (SSet.boundary (m + 1)) (d b) := by
    change pull (incl m) (d b) = 0
    rw [← d_pull, he, x.d_val]
  rcases rel_classify hb.diff hr with hd | ⟨hn, hd⟩
  · have h := restriction hb hd
    rw [he, H.cl_val_eq] at h
    exact h.imp_right Or.inl
  · have hn' := Nat.succ.inj hn
    subst n
    have h := restriction (hb.add (normal_ambient m))
      (by rw [map_add, hd, differential, twice_zero])
    rw [map_add, he, map_add, H.cl_val_eq] at h
    exact Or.inr (Or.inr ⟨rfl, eq_of_sum_zero (h.resolve_right fun e ↦ hm.ne' e.1)⟩)

theorem simple (hm : 0 < m) {U : Family (Sphere m) Unit}
    (hd : U.deg () = m) (hv : U.val () = cl (generator m)) : U.simple.Basis := by
  have h1 : U.simple.deg {()} = m := by simp [Family.simple, hd]
  have h2 : U.simple.val {()} = cl (generator m) := by simp [Family.simple, hv]
  have h0 : (1 : H (Sphere m)) ≠ 0 :=
    H.one_ne_zero (SSet.yonedaEquiv (point m))
  constructor
  · intro n x hx
    rcases classify hm hx with rfl | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · exact ⟨∅, fun i h ↦ (Finset.notMem_empty _ h).elim, U.simple.total_empty⟩
    · exact ⟨{∅}, by simp [Family.At, Family.simple_deg_empty], by
        rw [Family.total_singleton, Family.simple_val_empty]⟩
    · exact ⟨{{()}}, by simpa [Family.At] using h1, by
        rw [Family.total_singleton, h2]⟩
  · intro n s hs e
    have hd' (i : Finset Unit) : i = ∅ ∨ i = {()} := by
      rcases i.eq_empty_or_nonempty with h | ⟨j, hj⟩
      · exact Or.inl h
      · cases j
        exact Or.inr (Finset.ext fun j ↦ by cases j; simp [hj])
    by_contra he
    obtain ⟨i, hi⟩ := Finset.ne_empty_iff_nonempty.mp he
    have ht : s = {i} := by
      ext j
      rw [Finset.mem_singleton]
      refine ⟨fun hj ↦ ?_, fun h ↦ h.symm ▸ hi⟩
      have h := (hs i hi).trans (hs j hj).symm
      rcases hd' i with rfl | rfl <;> rcases hd' j with rfl | rfl <;>
        first | rfl | (rw [Family.simple_deg_empty, h1] at h; omega)
    rw [ht, Family.total_singleton] at e
    rcases hd' i with rfl | rfl
    · exact h0 ((U.simple_val_empty).symm.trans e)
    · exact nonzero hm (h2.symm.trans e)

end Sphere

end TopologyByExample.CellLike
