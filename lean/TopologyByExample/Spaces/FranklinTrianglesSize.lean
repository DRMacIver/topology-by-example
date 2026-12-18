/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FranklinTriangles
import Mathlib.Analysis.Real.Cardinality

/-!
# Size and cellularity of Franklin's triangles

Each member of the almost disjoint family has a triangle with nonempty
relative interior in the union. Two different members yield disjoint
open sets even when the natural numbers chosen on them agree.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal
open TopologyByExample.FranklinCompact
open scoped unitInterval

namespace TopologyByExample.FranklinTriangles

private def param (p : ℕ × ↥M × ℝ × ℝ) : V := p.2.2.1 • v p.1 + p.2.2.2 • d p.2.1

private theorem cover : K ⊆ range param := by
  obtain ⟨A⟩ : Nonempty ↥M := Cardinal.mk_ne_zero_iff.mp (by
    rw [show #M = 𝔠 from mk_madFamily]
    exact continuum_ne_zero)
  intro x hx
  rcases hx with rfl | ⟨B, b, _, _, rfl⟩ | ⟨n, a, _, _, rfl⟩ | ⟨n, B, a, b, _, _, _, _, rfl⟩
  · exact ⟨(0, A, 0, 0), by simp [param]⟩
  · exact ⟨(0, B, 0, b), by simp [param]⟩
  · exact ⟨(n, A, a, 0), by simp [param]⟩
  · exact ⟨(n, B, a, b), rfl⟩

private def ray (t : I) : ↥K :=
  ⟨(t : ℝ) • v 0, Or.inr (Or.inr (Or.inl ⟨0, t, t.property.1, t.property.2, rfl⟩))⟩

private theorem ray_injective : Function.Injective ray := by
  intro s t he
  apply Subtype.ext
  simpa [ray, v] using congrArg (fun x : ↥K ↦ x.val (.inl 0)) he

instance : Nontrivial ↥K := ray_injective.nontrivial

/-- The triangles together have the same cardinality as a single radial segment. -/
theorem card : #K = 𝔠 := by
  refine le_antisymm ((mk_le_mk_of_subset cover).trans (mk_range_le.trans ?_))
    (mk_unitInterval.symm.trans_le (mk_le_of_injective ray_injective))
  simp only [M, mk_prod, lift_id, mk_nat, mk_madFamily, mk_real, continuum_mul_self,
    aleph0_mul_continuum, le_refl]

/-- Each member of the almost disjoint family supplies its own nonempty open set. -/
theorem not_countableChainCondition :
    ¬∀ S : Set (Set ↥K), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  classical
  intro hccc
  choose n hn using fun A : ↥M ↦
    (isMaximalAlmostDisjoint_madFamily.infinite_members A.val A.property).nonempty
  let U (A : ↥M) := {x : ↥K | 0 < x.val (.inl (n A)) ∧ x.val (.inl (n A)) < x.val (.inr A)}
  have hc (i : ℕ ⊕ ↥M) : Continuous (fun x : ↥K ↦ x.val i) :=
    (continuous_apply (A := fun _ : ℕ ⊕ ↥M ↦ ℝ) i).comp continuous_subtypeVal
  have ho (A : ↥M) : IsOpen (U A) :=
    (isOpen_lt (continuous_const (y := (0 : ℝ))) (hc (.inl (n A)))).inter
      (isOpen_lt (hc (.inl (n A))) (hc (.inr A)))
  have hne (A : ↥M) : (U A).Nonempty := by
    refine ⟨⟨(1 / 2 : ℝ) • v (n A) + (1 / 2 : ℝ) • d A,
      Or.inr (Or.inr (Or.inr ⟨n A, A, 1 / 2, 1 / 2, hn A,
        by norm_num, by norm_num, by norm_num, rfl⟩))⟩, ?_⟩
    norm_num [U, v, d, hn A]
  have unique {p : ℕ × ↥M × ℝ × ℝ} {x : ↥K} (he : param p = x.val)
      {A : ↥M} (hx : x ∈ U A) : A = p.2.1 := by
    rcases p with ⟨m, B, a, b⟩
    change A = B
    obtain ⟨hp, hh⟩ := hx
    rw [← he] at hp hh
    have heq : n A = m := by
      by_contra h
      simp [param, v, d, h] at hp
    subst m
    by_contra h
    simp [param, v, d, hn A, h] at hh
  have eq {x : ↥K} {A B : ↥M} (ha : x ∈ U A) (hb : x ∈ U B) : A = B := by
    obtain ⟨p, hp⟩ := cover x.property
    exact (unique hp ha).trans (unique hp hb).symm
  have hc : (range U).Countable := by
    apply hccc
    · rintro _ ⟨A, rfl⟩
      exact ⟨ho A, hne A⟩
    · rintro _ ⟨A, rfl⟩ _ ⟨B, rfl⟩ h
      exact disjoint_left.mpr fun _ ha hb ↦ h (congrArg U (eq ha hb))
  have hi : Function.Injective U := by
    intro A B h
    obtain ⟨x, hx⟩ := hne A
    exact eq hx (h ▸ hx)
  have : Countable ↥M := countable_univ_iff.mp (by simpa using hc.preimage hi)
  exact aleph0_lt_continuum.not_ge (mk_madFamily.symm.trans_le mk_le_aleph0)

end TopologyByExample.FranklinTriangles
