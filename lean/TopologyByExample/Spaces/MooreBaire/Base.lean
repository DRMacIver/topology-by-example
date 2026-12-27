/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreBaire.Tree
public import TopologyByExample.Theorems.Develop

/-!
# A Moore space with a σ-discrete π-base

At a point of depth d all stars beyond d remain inside the copy.
The cylinders of fixed length over a fixed depth form a discrete family,
including at the branch points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Set Topology Function TopologicalSpace

namespace TopologyByExample.MooreBaire

open Space

private theorem star (a : Space) (U : Set Space) (hu : U ∈ 𝓝 a) :
    ∃ n, ∀ b, a ∈ basic n b → basic n b ⊆ U := by
  obtain ⟨k, hk⟩ := basic_basis hu
  cases a with
  | point f =>
    refine ⟨k, ?_⟩
    rintro (⟨t, q⟩ | g) h
    · exact h.elim
    change g = f at h
    exact h.symm ▸ hk
  | leaf t q =>
    let n := max (t.1 + 1) k
    refine ⟨n, ?_⟩
    rintro (⟨u, p⟩ | g) h
    · obtain ⟨rfl, he⟩ := mem_cyl.mp h
      exact (cyl_sub he.symm le_rfl).trans ((basic_sub _ (le_max_right _ _)).trans hk)
    exact ((Nat.not_succ_le_self _) ((le_max_left _ _).trans h.1)).elim

instance : Develop.Developable Space where
  out := ⟨basic, fun n a ↦ ⟨basic_open n a, self_mem n a⟩, star⟩

instance : Develop.Moore Space := Develop.moore ⟨inferInstance, inferInstance⟩

/-- The cylinders at a fixed depth and a fixed length, coded by one number. -/
def family (k : ℕ) : Set (Set Space) :=
  {U | ∃ (t : Node) (q : Q), t.1 = k.unpair.1 ∧ U = cyl t q.val k.unpair.2}

theorem family_open (k : ℕ) (U : family k) : IsOpen U.val ∧ U.val.Nonempty := by
  obtain ⟨t, q, _, he⟩ := U.property
  rw [he]
  exact ⟨cyl_open _ _ _, leaf t q, rfl, Same.refl _ _⟩

private theorem cyl_eq {n : ℕ} {t u : Node} {x y : Bits}
    (h : (cyl t x n ∩ cyl u y n).Nonempty) : cyl t x n = cyl u y n := by
  obtain ⟨(⟨v, q⟩ | f), hp, hq⟩ := h
  · obtain ⟨rfl, hx⟩ := mem_cyl.mp hp
    obtain ⟨rfl, hy⟩ := mem_cyl.mp hq
    exact Subset.antisymm (cyl_sub (hy.trans hx.symm) le_rfl)
      (cyl_sub (hx.trans hy.symm) le_rfl)
  exact hp.elim

theorem family_discrete (k : ℕ) (a : Space) :
    ∃ U, IsOpen U ∧ a ∈ U ∧ ∀ i j : family k,
      (U ∩ i.val).Nonempty → (U ∩ j.val).Nonempty → i = j := by
  cases a with
  | leaf t q =>
    refine ⟨cyl t q.val k.unpair.2, cyl_open _ _ _, ⟨rfl, Same.refl _ _⟩, ?_⟩
    intro i j hi hj
    obtain ⟨_, _, _, he⟩ := i.property
    obtain ⟨_, _, _, he'⟩ := j.property
    rw [he] at hi
    rw [he'] at hj
    exact Subtype.ext (he.trans ((cyl_eq hi).symm.trans ((cyl_eq hj).trans he'.symm)))
  | point f =>
    refine ⟨fan f (k.unpair.1 + 1), fan_open _ _, rfl, ?_⟩
    intro i j hi _
    obtain ⟨t, q, ht, he⟩ := i.property
    rw [he] at hi
    obtain ⟨(⟨u, p⟩ | g), hp, hq⟩ := hi
    · obtain ⟨rfl, _⟩ := mem_cyl.mp hq
      exact ((Nat.not_succ_le_self _) (hp.1.trans_eq ht)).elim
    exact hq.elim

theorem contains_leaf {U : Set Space} (ho : IsOpen U) (hne : U.Nonempty) :
    ∃ t q, leaf t q ∈ U := by
  obtain ⟨(⟨t, q⟩ | f), h⟩ := hne
  · exact ⟨t, q, h⟩
  obtain ⟨n, hn⟩ := open_iff.mp ho _ h
  obtain ⟨q, hq, _⟩ := (split_cylinder (f n) 0).1
  exact ⟨stem f n, q, hn (mem_fan.mpr ⟨le_rfl, hq⟩)⟩

theorem pi_base (U : Set Space) (ho : IsOpen U) (hne : U.Nonempty) :
    ∃ k, ∃ i : family k, i.val ⊆ U := by
  obtain ⟨t, q, hq⟩ := contains_leaf ho hne
  obtain ⟨n, hn⟩ := open_iff.mp ho _ hq
  refine ⟨Nat.pair t.1 n, ⟨cyl t q.val n, t, q, ?_⟩, hn⟩
  rw [Nat.unpair_pair]
  exact ⟨rfl, rfl⟩

end TopologyByExample.MooreBaire
