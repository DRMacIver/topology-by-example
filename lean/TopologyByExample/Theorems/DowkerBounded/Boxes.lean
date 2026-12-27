/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DowkerBounded.Circle
public import TopologyByExample.Theorems.DowkerBounded.Shifts

/-!
# Avoiding profile shifts one coordinate at a time

Combine all exclusions sharing a trace minimum. A gap at each such minimum suffices for
a bounded simultaneous visit, independently of the starting oscillation count.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Order

namespace TopologyByExample.DowkerBounded

open OpenProblems.Solutions.MooreLSpace

variable {I : Ω → Set UnitAddCircle} {z : Ω → UnitAddCircle}
    {P : Finset Profile} {s : Profile → ℕ}

open Classical in
/-- Distinct shifts prescribed at one minimum. -/
def offsets (P : Finset Profile) (s : Profile → ℕ) (y : Ω) : Finset ℕ :=
  (P.filter fun p ↦ first p.1 = y).image s

/-- The translated closed windows leave a gap at each minimum. -/
def Room (I : Ω → Set UnitAddCircle) (z : Ω → UnitAddCircle)
    (P : Finset Profile) (s : Profile → ℕ) : Prop :=
  ∀ y, ∃ w, ∀ i ∈ offsets P s y, w + i • z y ∉ closure (I y)

/-- Bound the number of distinct offsets at each minimum separately. -/
theorem room_of_gaps {k : Ω → ℕ} (hg : ∀ y, Gaps (I y) (k y))
    (hs : ∀ y, (offsets P s y).card ≤ k y) : Room I z P s := by
  classical
  intro y
  let g (i : ℕ) := i • z y
  obtain ⟨w, hw⟩ := hg y ((offsets P s y).image g)
    (Finset.card_image_le.trans (hs y))
  exact ⟨w, fun i hi ↦ hw _ (Finset.mem_image_of_mem _ hi)⟩

theorem offsets_le (P : Finset Profile) (s : Profile → ℕ) (y : Ω) :
    (offsets P s y).card ≤ P.card := by
  classical
  exact Finset.card_image_le.trans (Finset.card_filter_le _ _)

theorem offsets_one (h : ∀ p ∈ P, s p = 0) (y : Ω) : (offsets P s y).card ≤ 1 := by
  classical
  refine Finset.card_le_one.mpr ?_
  intro i hi j hj
  obtain ⟨p, hp, rfl⟩ := Finset.mem_image.mp hi
  obtain ⟨q, hq, rfl⟩ := Finset.mem_image.mp hj
  exact (h p (Finset.mem_filter.mp hp).1).trans (h q (Finset.mem_filter.mp hq).1).symm

/-- Visit one positive window and miss every translated window from the profile list. -/
theorem simultaneous_phases (hz : LinearIndependent ℤ z) {x : Ω} (ho : IsOpen (I x))
    (hn : (I x).Nonempty) (hx : ∀ p ∈ P, first p.1 < x) (hr : Room I z P s) :
    ∃ N : ℕ, ∀ n : ℕ, ∃ m ≤ N, (n + m) • z x ∈ I x ∧
      ∀ p ∈ P, (n + m + s p) • z (first p.1) ∉ I (first p.1) := by
  classical
  let T := insert x (P.image fun p ↦ first p.1)
  let V (y : Ω) := if y = x then I x else
    ⋂ i : offsets P s y, {w : UnitAddCircle | w + i.val • z y ∉ closure (I y)}
  have hv (y : Ω) : IsOpen (V y) := by
    dsimp only [V]
    split
    · exact ho
    exact isOpen_iInter_of_finite fun _ ↦
      isClosed_closure.isOpen_compl.preimage (continuous_id.add continuous_const)
  have hu (y : Ω) : (V y).Nonempty := by
    dsimp only [V]
    split
    · exact hn
    obtain ⟨w, hw⟩ := hr y
    exact ⟨w, mem_iInter.mpr fun i ↦ hw i.val i.property⟩
  obtain ⟨N, hN⟩ := uniform_hits hz T V (fun _ _ ↦ hv _) (fun _ _ ↦ hu _)
  refine ⟨N, fun n ↦ ?_⟩
  obtain ⟨m, hm, h⟩ := hN n
  refine ⟨m, hm, by simpa only [V, ↓reduceIte] using h x (Finset.mem_insert_self _ _), ?_⟩
  intro p hp
  have hmem : s p ∈ offsets P s (first p.1) :=
    Finset.mem_image_of_mem _ (Finset.mem_filter.mpr ⟨hp, rfl⟩)
  have ht := h (first p.1) (Finset.mem_insert_of_mem (Finset.mem_image_of_mem _ hp))
  simp only [V, (hx p hp).ne, ↓reduceIte] at ht
  rw [add_smul]
  exact fun ha ↦ mem_iInter.mp ht ⟨s p, hmem⟩ (subset_closure ha)

end TopologyByExample.DowkerBounded
