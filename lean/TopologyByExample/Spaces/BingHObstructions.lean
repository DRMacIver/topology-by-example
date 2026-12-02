/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BingHProfile

/-!
# Discrete sets and two open colours in Example H

The distinguished evaluations form a closed discrete uncountable set. There
are also uncountably many isolated high functions. Two disjoint classes of high
functions, distinguished by the empty-coordinate residue modulo four, both
accumulate at every distinguished point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.BingExampleH

/-- The binary lift remembers its entire support. -/
theorem liftBinary_injective (n : ℕ) : Function.Injective (fun s ↦ liftBinary s n) := by
  classical
  intro s t he
  ext q
  have h := congrArg (fun x : Space ↦ x.value q % 2) he
  rw [liftBinary_parity, liftBinary_parity] at h
  by_cases hs : q ∈ s <;> by_cases ht : q ∈ t <;> simp_all

/-- There are uncountably many pairwise disjoint nonempty open singleton sets. -/
theorem not_countableChainCondition :
    ¬∀ S : Set (Set Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  intro h
  let e : ℝ → Space := fun p ↦ liftBinary {({p} : Coord)} 0
  have he : Function.Injective e := by
    intro p q hpq
    exact singleton_injective (singleton_injective ((liftBinary_injective 0) hpq))
  let f : ℝ → Set Space := fun p ↦ {e p}
  have hf : Function.Injective f := fun _ _ hh ↦ he (singleton_injective hh)
  have hc := h (range f) (by
    rintro _ ⟨p, rfl⟩
    exact ⟨isOpen_singleton_of_not_principal (liftBinary_not_principal _ _),
      singleton_nonempty _⟩) (by
    rintro _ ⟨p, rfl⟩ _ ⟨q, rfl⟩ hpq
    exact disjoint_singleton.2 (fun he ↦ hpq (congrArg singleton he)))
  exact not_countable_univ (countable_of_injective_of_countable_image hf.injOn
    (by simpa only [image_univ] using hc))

/-- The uncountable closed discrete distinguished set excludes Lindelöfness. -/
theorem not_lindelofSpace : ¬LindelofSpace Space := by
  intro h
  let := h
  have hc := isClosed_principals.isLindelof.countable_of_isDiscrete isDiscrete_principals
  have hc' := hc.preimage point_injective
  exact not_countable_univ (by simpa only [preimage_range] using hc')

/-- A high function of either prescribed empty-coordinate colour. -/
def colouredLift (p : ℝ) (n b : ℕ) : Space := by
  classical
  exact ⟨fun q ↦ 4 * (n + 2) + 2 * b + if p ∈ q then 1 else 0⟩

/-- Both colours realise every finite parity specification at their labelled point. -/
theorem colouredLift_mem_tail (p : ℝ) (n b : ℕ) (f : Finset Coord) :
    colouredLift p n b ∈ tail (point p) f n := by
  classical
  constructor
  · intro q
    dsimp [colouredLift]
    split_ifs <;> omega
  · intro q _
    by_cases h : p ∈ q <;> norm_num [colouredLift, point, h, Nat.add_mod, Nat.mul_mod]

/-- The high lift is not distinguished. -/
theorem colouredLift_not_principal (p : ℝ) (n b : ℕ) :
    colouredLift p n b ∉ range point := by
  rintro ⟨q, hq⟩
  have h := (colouredLift_mem_tail p n b ∅).1 ∅
  rw [← hq, point_empty] at h
  omega

/-- Isolated points of the specified empty-coordinate residue. -/
def colour (b : ℕ) : Set Space := {x | x ∉ range point ∧ x.value ∅ % 4 = 2 * b}

/-- Each colour is open because all its points are isolated. -/
theorem isOpen_colour (b : ℕ) : IsOpen (colour b) :=
  isOpen_of_disjoint_principals (disjoint_left.2 fun _ h hp ↦ h.1 hp)

/-- The two colours are disjoint. -/
theorem disjoint_colours : Disjoint (colour 0) (colour 1) := by
  apply disjoint_left.2
  intro x hx hy
  have hx' := hx.2
  have hy' := hy.2
  omega

/-- The high lift belongs to its specified colour. -/
theorem colouredLift_mem_colour (p : ℝ) (n b : ℕ) (hb : b < 2) :
    colouredLift p n b ∈ colour b := by
  refine ⟨colouredLift_not_principal p n b, ?_⟩
  have hb' : b = 0 ∨ b = 1 := by omega
  rcases hb' with rfl | rfl <;> norm_num [colouredLift, Nat.add_mod, Nat.mul_mod]

/-- Every distinguished point lies in the closure of either colour. -/
theorem point_mem_closure_colour (p : ℝ) (b : ℕ) (hb : b < 2) :
    point p ∈ closure (colour b) := by
  apply (mem_closure_iff_nhds_basis (nhds_point p)).2
  intro a _
  exact ⟨colouredLift p a.2 b, colouredLift_mem_colour p a.2 b hb,
    Or.inr (colouredLift_mem_tail p a.2 b a.1)⟩

/-- Example H is not extremally disconnected. -/
theorem not_extremallyDisconnected : ¬ExtremallyDisconnected Space := by
  intro h
  let := h
  exact disjoint_left.1
    (ExtremallyDisconnected.disjoint_closure_of_disjoint_isOpen disjoint_colours
      (isOpen_colour 0) (isOpen_colour 1))
    (point_mem_closure_colour 0 0 (by decide)) (point_mem_closure_colour 0 1 (by decide))

end TopologyByExample.BingExampleH
