/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.OpenProblems.Resolved.ProfileColumn
import all TopologyByExample.OpenProblems.Resolved.GenericCube
import Mathlib.Tactic

/-!
# Tail patterns for countable-support bit observations

At each column extend every finite pattern on earlier columns still
realized unboundedly often by a suitable list. Every such list is
considered from some stage onwards. This allows all finite patterns
on its tail.

The recursion follows the construction of a generic family in Deklan Webster's `GenericCube`,
with ω₂ in place of ω₁.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal TopologyByExample.PLotsSpace

namespace TopologyByExample.OpenProblems.Resolved.ProfileFunctional

local notation "Ω" => OmegaOne
local notation "Γ" => OmegaTwo

/-- For each countable set, sufficiently late observations have a nonzero
variation off that set. -/
def Fresh (t : Ω → Test) : Prop :=
  ∀ C : Set Γ, C.Countable → ∃ i, ∀ j > i, Flexible (t j) C

/-- Eventually all finite patterns occur on the list. -/
def Generic (m : Γ → Col) : Prop :=
  ∀ t : Ω → Test, Fresh t → ∃ r : Γ,
    ∀ (F : Finset Γ) (x : Γ → ZMod 2), (∀ b ∈ F, r < b) →
      ∃ i, ∀ b ∈ F, (t i).f (m b) = x b

private abbrev Pattern (b : Γ) := Finset (Iio b × ZMod 2)

private abbrev Task (b : Γ) := Iio b × Pattern b × ZMod 2 × Ω

private def fits (m : Γ → Col) (t : Test) {b : Γ} (p : Pattern b) : Prop :=
  ∀ v ∈ p, t.f (m v.1.val) = v.2

private def demand (L : Γ → Ω → Test) (b : Γ) (m : Γ → Col) (q : Task b) (u : Col) :
    Prop :=
  let t := L q.1.val
  let p := q.2.1
  Fresh t → (∀ i, (t i).S ⊆ Iio b) → (∀ i, ∃ j > i, fits m (t j) p) →
    ∃ j > q.2.2.2, fits m (t j) p ∧ (t j).f u = q.2.2.1

private theorem dense_demand (L : Γ → Ω → Test) (b : Γ) (m : Γ → Col) (q : Task b) :
    DenseTask b (demand L b m q) := by
  intro C hc v hv
  let t := L q.1.val
  let p := q.2.1
  by_cases h : Fresh t ∧ (∀ i, (t i).S ⊆ Iio b) ∧ ∀ i, ∃ j > i, fits m (t j) p
  · obtain ⟨i, hi⟩ := h.1 C hc
    obtain ⟨j, hj, he⟩ := h.2.2 (max i q.2.2.2)
    obtain ⟨u, hu, hu', hf⟩ := shift b (t j) (h.2.1 j) C
      (hi j ((le_max_left _ _).trans_lt hj)) v hv q.2.2.1
    exact ⟨u, hu, hu', (t j).S, (t j).small, fun w hw _ _ _ ↦
      ⟨j, (le_max_right _ _).trans_lt hj, he, ((t j).agree _ _ hw).trans hf⟩⟩
  exact ⟨v, hv, fun _ _ ↦ rfl, ∅, countable_empty,
    fun _ _ h1 h2 h3 ↦ (h ⟨h1, h2, h3⟩).elim⟩

private theorem matrix (L : Γ → Ω → Test) :
    ∃ m : Γ → Col, ∀ b, Legal b (m b) ∧ ∀ q, demand L b m q (m b) := by
  let R (b : Γ) (m : Γ → Col) (u : Col) := Legal b u ∧ ∀ q, demand L b m q u
  refine GenericCube.exists_rec R ?_ ?_
  · intro b m n u h hR
    refine ⟨hR.1, fun q hf hs he ↦ ?_⟩
    have iff_fits (t : Test) : fits m t q.2.1 ↔ fits n t q.2.1 := by
      simp only [fits, fun i : Iio b ↦ h i i.property]
    obtain ⟨j, hj, he', hu⟩ := hR.2 q hf hs fun i ↦ (he i).imp fun j h ↦
      ⟨h.1, (iff_fits _).mpr h.2⟩
    exact ⟨j, hj, (iff_fits _).mp he', hu⟩
  · intro b m
    have hz : #(ZMod 2) ≤ ℵ₁ := mk_le_aleph0.trans (aleph0_le_aleph 1)
    have ht : #(Task b) ≤ ℵ₁ := prod_le (mk_initial b)
      (prod_le (finset_le (prod_le (mk_initial b) hz)) (prod_le hz mk_omega.le))
    exact solve ht b (demand L b m) (dense_demand L b m)


private theorem pattern {b : Γ} (F : Finset Γ) (x : Γ → ZMod 2)
    (hl : ∀ c ∈ F, c < b) (m : Γ → Col) :
    ∃ p : Pattern b, ∀ t, fits m t p ↔ ∀ c ∈ F, t.f (m c) = x c := by
  classical
  let f (c : F) : Iio b × ZMod 2 := (⟨c.val, hl c.val c.property⟩, x c.val)
  refine ⟨F.attach.image f, fun t ↦ ⟨fun h c hc ↦ ?_, fun h v hv ↦ ?_⟩⟩
  · exact h (f ⟨c, hc⟩) (Finset.mem_image.mpr ⟨_, F.mem_attach _, rfl⟩)
  · obtain ⟨c, _, rfl⟩ := Finset.mem_image.mp hv
    exact h c.val c.property

/-- A matrix with the required finite patterns and nonzero entries above
the diagonal. -/
theorem generic_matrix (h : Cardinals.GCH.{0}) :
    ∃ m : Γ → Col, (∀ b, Legal b (m b)) ∧ Generic m := by
  classical
  obtain ⟨L, hl⟩ := enumeration h
  obtain ⟨m, hm⟩ := matrix L
  refine ⟨m, fun b ↦ (hm b).1, ?_⟩
  intro t ht
  obtain ⟨a, ha⟩ := hl t
  obtain ⟨s, hs⟩ := bound (prod_le mk_omega.le (mk_le_aleph0.trans (aleph0_le_aleph 1)))
    (fun p : Ω × ℕ ↦ (t p.1).seq p.2)
  have H (F : Finset Γ) (x : Γ → ZMod 2) (hF : ∀ b ∈ F, max a s < b) (i : Ω) :
      ∃ j > i, ∀ b ∈ F, (t j).f (m b) = x b := by
    induction F using Finset.induction_on_max generalizing i with
    | empty =>
      obtain ⟨j, hj⟩ := exists_gt i
      exact ⟨j, hj, by simp⟩
    | insert b F hlt ih =>
      obtain ⟨p, hp⟩ := pattern F x hlt m
      have hb := hF b (Finset.mem_insert_self _ _)
      have ha' := (le_max_left _ _).trans_lt hb
      have hs' := (le_max_right _ _).trans_lt hb
      have Hd : Fresh t → (∀ i, (t i).S ⊆ Iio b) → (∀ i, ∃ j > i, fits m (t j) p) →
          ∃ j > i, fits m (t j) p ∧ (t j).f (m b) = x b := by
        rw [← ha]
        exact (hm b).2 (⟨a, ha'⟩, p, x b, i)
      have Hs (j : Ω) : (t j).S ⊆ Iio b := by
        rintro _ ⟨n, rfl⟩
        exact (hs (j, n)).trans hs'
      obtain ⟨j, hj, he, he'⟩ := Hd ht Hs fun k ↦
        (ih (fun _ h ↦ hF _ (Finset.mem_insert_of_mem h)) k).imp fun l he ↦
          ⟨he.1, (hp _).mpr he.2⟩
      refine ⟨j, hj, fun c hc ↦ ?_⟩
      rcases Finset.mem_insert.mp hc with rfl | hc
      · exact he'
      exact (hp _).mp he c hc
  refine ⟨max a s, fun F x hF ↦ ?_⟩
  obtain ⟨j, _, he⟩ := H F x hF ⊥
  exact ⟨j, he⟩

end TopologyByExample.OpenProblems.Resolved.ProfileFunctional
