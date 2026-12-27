/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ShiftIdeals.Maximal
public import Mathlib.Combinatorics.Hindman

/-!
# Principal left ideals and idempotents in the Stone–Čech semigroup

Inversion of group elements identifies the order on principal left
ideals with the order on the right shift orbit closures. This gives the
ascending chain condition for all principal left ideals and for the
usual partial order on idempotents.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter

namespace TopologyByExample.ShiftIdeals

attribute [local instance] Ultrafilter.add Ultrafilter.addSemigroup

variable {G : Type*} [AddGroup G]

/-- Principal left ideal in the Stone–Čech semigroup. -/
def leftIdeal (q : Ultrafilter G) : Set (Ultrafilter G) := range (· + q)

theorem leftIdeal_closed (q : Ultrafilter G) : IsClosed (leftIdeal q) :=
  (isCompact_range (Ultrafilter.continuous_add_left q)).isClosed

theorem leftIdeal_self (q : Ultrafilter G) : q ∈ leftIdeal q := by
  refine ⟨pure 0, Ultrafilter.coe_inj.mp (Filter.ext' ?_)⟩
  intro P
  simp [Ultrafilter.eventually_add]

theorem leftIdeal_pure (x : G) : leftIdeal (pure x) = univ := by
  apply eq_univ_iff_forall.mpr
  intro p
  refine ⟨p.map (· - x), Ultrafilter.coe_inj.mp (Filter.ext' ?_)⟩
  intro P
  simp [Ultrafilter.eventually_add, eventually_map]

theorem leftIdeal_subset {p q : Ultrafilter G} :
    leftIdeal p ⊆ leftIdeal q ↔ p ∈ leftIdeal q := by
  refine ⟨fun h ↦ h (leftIdeal_self _), ?_⟩
  rintro ⟨r, rfl⟩ _ ⟨s, rfl⟩
  exact ⟨s + r, add_assoc _ _ _⟩

/-- Inversion turns left translations into right translations. -/
def inverted (p : Free G) : Free G :=
  ⟨p.val.map Neg.neg, fun x h ↦ by
    apply p.property (-x)
    simpa [Ultrafilter.map_map, Function.comp_def] using
      congrArg (Ultrafilter.map Neg.neg) h⟩

theorem leftIdeal_mem_iff {p q : Free G} :
    p.val ∈ leftIdeal q.val ↔ inverted p ∈ orbit (inverted q) := by
  rw [mem_iff]
  constructor
  · rintro ⟨u, hu⟩ A ha
    change (Neg.neg ⁻¹' A) ∈ p.val at ha
    rw [← hu] at ha
    obtain ⟨x, hx⟩ := (show ∀ᶠ x in u, ∀ᶠ y in q.val, -(x + y) ∈ A from ha).exists
    exact ⟨-x, show ∀ᶠ y in q.val, -y + -x ∈ A from by simpa only [neg_add_rev] using hx⟩
  · intro h
    rw [← (leftIdeal_closed q.val).closure_eq]
    apply mem_closure_iff.mpr
    intro U hu hp
    obtain ⟨_, ⟨A, rfl⟩, ha, hs⟩ := ultrafilterBasis_is_basis.mem_nhds_iff.mp
      (hu.mem_nhds hp)
    have hi : (Neg.neg ⁻¹' A) ∈ (inverted p).val := by
      change ∀ᶠ t in p.val, - -t ∈ A
      simp only [neg_neg]
      exact ha
    obtain ⟨z, hz⟩ := h _ hi
    refine ⟨pure (-z) + q.val, hs ?_, pure (-z), rfl⟩
    change ∀ᶠ y in q.val, -z + y ∈ A
    simpa only [neg_add_rev, neg_neg] using (show ∀ᶠ y in q.val, -(-y + z) ∈ A from hz)

theorem leftIdeal_mono_iff {p q : Free G} :
    leftIdeal p.val ⊆ leftIdeal q.val ↔ orbit (inverted p) ⊆ orbit (inverted q) := by
  rw [leftIdeal_subset, leftIdeal_mem_iff]
  exact ⟨orbit_subset, fun h ↦ h (self_mem _)⟩

/-- Principal left ideals of the Stone–Čech semigroup of any countable
discrete group satisfy the ascending chain condition. -/
theorem no_ideal_chain [Countable G] :
    ¬∃ p : ℕ → Ultrafilter G, ∀ n, leftIdeal (p n) ⊂ leftIdeal (p (n + 1)) := by
  rintro ⟨p, hp⟩
  have hf (n : ℕ) (x : G) : p n ≠ pure x := by
    intro h
    exact (hp n).2 (by rw [h, leftIdeal_pure]; exact subset_univ _)
  let q (n : ℕ) : Free G := ⟨p n, hf n⟩
  apply no_chain (G := G)
  refine ⟨fun n ↦ inverted (q n), fun n ↦ ?_⟩
  have h : leftIdeal (q n).val ⊂ leftIdeal (q (n + 1)).val := hp n
  exact ⟨(leftIdeal_mono_iff (p := q n) (q := q (n + 1))).mp h.1,
    fun hh ↦ h.2 ((leftIdeal_mono_iff (p := q (n + 1)) (q := q n)).mpr hh)⟩

/-- There is no infinite strictly increasing sequence of idempotents
in the Stone–Čech semigroup of a countable discrete group. -/
theorem no_idempotent_chain [Countable G] :
    ¬∃ p : ℕ → Ultrafilter G, ∀ n, p n + p n = p n ∧ p n ≠ p (n + 1) ∧
      p n + p (n + 1) = p n ∧ p (n + 1) + p n = p n := by
  rintro ⟨p, hp⟩
  refine no_ideal_chain ⟨p, fun n ↦ ?_⟩
  obtain ⟨hi, hn, hl, hr⟩ := hp n
  refine ⟨leftIdeal_subset.mpr ⟨_, hl⟩, fun h ↦ hn ?_⟩
  obtain ⟨u, hu⟩ := leftIdeal_subset.mp h
  calc
    p n = p (n + 1) + p n := hr.symm
    _ = u + p n := by rw [← hu, add_assoc, hi]
    _ = p (n + 1) := hu

end TopologyByExample.ShiftIdeals
