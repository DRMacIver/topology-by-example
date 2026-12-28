/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderDuality.Filling
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Local integration by elimination on a link

Partition the triangles at a vertex into two forests. In the first forest
each triangle is an edge of the dual graph, between two tetrahedra. Solve
for the tetrahedron coefficients by removing leaves and back-substituting.
The residual two-cycle vanishes on this forest. The remaining triangles
correspond to edges of the vertex link. Remove leaves of this second
forest using the cycle equation at the corresponding edges of the complex.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.FinitePoset.Dual

variable {P C R E : Type*}

/-- Every nonempty subset has an element distinguished by a single incidence. -/
def Peel (touch : E → R → Prop) (s : Set R) : Prop :=
  ∀ t ⊆ s, t.Nonempty → ∃ e r, r ∈ t ∧ touch e r ∧ ∀ b ∈ t, touch e b → b = r

theorem peel_empty (touch : E → R → Prop) : Peel touch ∅ :=
  fun _ sub ne ↦ (ne.mono sub).ne_empty rfl |>.elim

theorem Peel.insert {touch : E → R → Prop} {s : Set R} (hs : Peel touch s)
    {e : E} {r : R} (hr : touch e r) (free : ∀ b ∈ s, ¬touch e b) :
    Peel touch (insert r s) := by
  intro t sub ne
  by_cases h : r ∈ t
  · refine ⟨e, r, h, hr, fun b hb he ↦ ?_⟩
    exact (sub hb).resolve_right fun h' ↦ free b h' he
  · exact hs t (fun b hb ↦ (sub hb).resolve_left fun eq ↦ h (eq ▸ hb)) ne

/-- Transport elimination along a map which is injective on
the set being eliminated. -/
theorem Peel.pull {E' R' : Type*} {touch : E → R → Prop} {s : Set R} (hs : Peel touch s)
    {touch' : E' → R' → Prop} {s' : Set R'} (f : R' → R) (sub : MapsTo f s' s)
    (inj : InjOn f s') (lift : ∀ e r, r ∈ s' → touch e (f r) →
      ∃ e', touch' e' r ∧ ∀ b ∈ s', touch' e' b → touch e (f b)) :
    Peel touch' s' := by
  intro t ht ne
  obtain ⟨e, _, ⟨r, hr, rfl⟩, hit, unique⟩ :=
    hs (f '' t) ((sub.mono_left ht).image_subset) (ne.image f)
  obtain ⟨e', he', back⟩ := lift e r (ht hr) hit
  refine ⟨e', r, hr, he', fun b hb h ↦ inj (ht hb) (ht hr) ?_⟩
  exact unique _ (mem_image_of_mem _ hb) (back _ (ht hb) h)

namespace Chambers

variable [PartialOrder P] (D : Chambers P C R)

/-- The dual endpoints of a ridge. -/
def Touch (c : C) (r : R) : Prop := c = D.left r ∨ c = D.right r

/-- Ridges whose incident chambers both contain the chosen vertex. -/
def star (x : P) : Set R := {r | D.inc x (D.left r) ∧ D.inc x (D.right r)}

theorem solve_forest (sep : ∀ r, D.left r ≠ D.right r) (z : R → ℤ)
    (s : Finset R) (peel : Peel D.Touch ↑s) :
    ∃ p : C →₀ ℤ, ∀ r ∈ s, p (D.left r) - p (D.right r) = z r := by
  classical
  induction s using Finset.strongInductionOn with
  | _ s ih =>
    by_cases hs : (s : Set R).Nonempty
    · obtain ⟨c, r, hr, hc, only⟩ := peel _ (Subset.rfl) hs
      obtain ⟨p, hp⟩ := ih (s.erase r) (Finset.erase_ssubset hr)
        (fun t sub ↦ peel t (sub.trans (Finset.erase_subset r s)))
      let v := z r - (p (D.left r) - p (D.right r))
      refine ⟨p + Finsupp.single c (if c = D.left r then v else -v), fun b hb ↦ ?_⟩
      by_cases eq : b = r
      · subst b
        rcases hc with rfl | rfl
        · simp [(sep r).symm, v]
          omega
        · simp [sep r, (sep r).symm, v]
          omega
      · have l : c ≠ D.left b := fun h ↦ eq (only b hb (Or.inl h))
        have k : c ≠ D.right b := fun h ↦ eq (only b hb (Or.inr h))
        simpa [Finsupp.single_apply, l, k] using hp b (Finset.mem_erase.mpr ⟨eq, hb⟩)
    · exact ⟨0, fun r hr ↦ (hs ⟨r, hr⟩).elim⟩

variable {δ : (C →₀ ℤ) →ₗ[ℤ] (R →₀ ℤ)}

/-- The second incidence relation uses only edges containing the chosen vertex.
A nonzero coefficient of a cycle at such an edge needs a second incident triangle. -/
theorem local_of_peel (O : D.Orientation δ) (sep : ∀ r, D.left r ≠ D.right r)
    (x : P) (touch : E → R → Prop) (s : Finset R)
    (first : Peel D.Touch ↑s) (second : Peel touch (D.star x \ ↑s))
    (z : R →₀ ℤ)
    (cycle : ∀ b e r, r ∈ D.star x → touch e r → (z - δ b) r ≠ 0 →
      ∃ t ∈ D.star x, touch e t ∧ (z - δ b) t ≠ 0 ∧ t ≠ r) :
    ∃ p, D.LocalPrimitive (fun r ↦ O.weight r * z r) x p := by
  obtain ⟨p, hp⟩ := D.solve_forest sep (fun r ↦ O.weight r * z r) s first
  let b : C →₀ ℤ := Finsupp.ofSupportFinite (fun c ↦ O.sign c * p c)
    (p.support.finite_toSet.subset fun c h ↦ Finsupp.mem_support_iff.mpr fun e ↦
      h (by simp [e]))
  have coeff (r : R) : δ b r = O.weight r * (p (D.left r) - p (D.right r)) := by
    rw [O.coeff]
    simp only [b, Finsupp.ofSupportFinite_coe, ← mul_assoc, O.unit, one_mul]
  let t := {r | r ∈ D.star x ∧ (z - δ b) r ≠ 0}
  have sub : t ⊆ D.star x \ ↑s := by
    rintro r ⟨hx, hn⟩
    refine ⟨hx, fun hr ↦ hn ?_⟩
    rw [Finsupp.sub_apply, coeff, hp r hr, ← mul_assoc, O.unit', one_mul, sub_self]
  have empty : ¬t.Nonempty := by
    intro ne
    obtain ⟨e, r, hr, he, unique⟩ := second t sub ne
    obtain ⟨a, ha, hit, nz, diff⟩ := cycle b e r hr.1 he hr.2
    exact diff (unique a ⟨ha, nz⟩ hit)
  refine ⟨p, fun r hl hr ↦ ?_⟩
  have h : (z - δ b) r = 0 := Classical.byContradiction fun hn ↦ empty ⟨r, ⟨hl, hr⟩, hn⟩
  rw [Finsupp.sub_apply, sub_eq_zero, coeff] at h
  dsimp only
  rw [h, ← mul_assoc, O.unit', one_mul]

assert_standard_axioms local_of_peel

end Chambers

end TopologyByExample.FinitePoset.Dual
