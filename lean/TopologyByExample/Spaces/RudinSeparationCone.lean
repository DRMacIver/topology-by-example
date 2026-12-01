/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RudinPairChain
public import TopologyByExample.Theorems.DiscreteFamilies

/-!
# Separation cones below endpoints of uncountable cofinality

A locally avoidable relation on pairs of points is avoided by a strict coordinate
cone below any ambient endpoint all of whose coordinate cofinalities are
uncountable. First fix a finite cofinality bound and use paired chains; then
combine the countably many resulting bounds. These are Lemmas 6 and 5 of Rudin's
collectionwise-normality argument.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped Cardinal Ordinal

namespace TopologyByExample.RudinDowker

/-- With a fixed finite cofinality bound, a locally avoidable pair relation is
absent from some strict cone below the ambient endpoint. -/
theorem exists_bounded_pair_free_cone (n : ℕ) (t : Ambient)
    (ht : ∀ k, ℵ₀ < (ordinal (t k)).cof) (P : Space → Space → Prop)
    (hP : ∀ x : Space, ∃ U : Set Space, IsOpen U ∧ x ∈ U ∧
      ∀ y ∈ U, ∀ z ∈ U, ¬P y z) :
    ∃ f : Ambient, (∀ k, f k < t k) ∧
      ∀ p : BoundedPair n t P, ¬(∀ c k, f k < (p.point c).coord k) := by
  classical
  by_contra! h
  obtain ⟨r, hr⟩ := exists_recurrent_cofinalityTuple n
  obtain ⟨q, hstrict, hlow⟩ := exists_bounded_pair_chain n t ht P r h
  obtain ⟨x, hx⟩ := exists_mixed_pair_limit n t ht r hr (fun a ↦ (q a).point)
    (fun a ↦ (q a).bound) (fun a ↦ (q a).cofinality) hstrict hlow
  obtain ⟨U, hU, hxU, hUP⟩ := hP x
  obtain ⟨a, ha⟩ := hx U hU hxU
  exact hUP _ (ha false) _ (ha true) (q a).property

/-- Combine the finite cofinality bounds: below an endpoint with uncountable
coordinate cofinalities, one cone avoids every locally avoidable pair relation. -/
theorem exists_pair_free_cone (t : Ambient)
    (ht : ∀ k, ℵ₀ < (ordinal (t k)).cof) (P : Space → Space → Prop)
    (hP : ∀ x : Space, ∃ U : Set Space, IsOpen U ∧ x ∈ U ∧
      ∀ y ∈ U, ∀ z ∈ U, ¬P y z) :
    ∃ f : Ambient, (∀ k, f k < t k) ∧
      ∀ x y : Space, (∀ k, x.coord k ≤ t k) → (∀ k, y.coord k ≤ t k) →
        (∀ k, f k < x.coord k) → (∀ k, f k < y.coord k) → ¬P x y := by
  classical
  choose lower hlower hfree using fun n ↦ exists_bounded_pair_free_cone n t ht P hP
  let s : ℕ → Ordinal.{0} := fun k ↦ ⨆ n, ordinal (lower n k)
  have hs (k : ℕ) : s k < ordinal (t k) :=
    Ordinal.iSup_lt_of_lt_cof (by simpa using ht k)
      (fun n ↦ ordinal_lt_ordinal.2 (hlower n k))
  let f : Ambient := fun k ↦ coordinate k (s k) ((hs k).le.trans (ordinal_le _))
  have hfl (n k : ℕ) : lower n k ≤ f k := by
    apply ordinal_le_ordinal.1
    simpa only [f, ordinal_coordinate] using Ordinal.le_iSup (fun n ↦ ordinal (lower n k)) n
  refine ⟨f, fun k ↦ ordinal_lt_ordinal.1 (by
    simpa only [f, ordinal_coordinate] using hs k), ?_⟩
  intro x y hxt hyt hfx hfy hPxy
  obtain ⟨i, hi⟩ := x.cofinalities
  obtain ⟨j, hj⟩ := y.cofinalities
  let n := max i j
  have hxc (k : ℕ) : (ordinal (x.coord k)).cof ≤ Cardinal.aleph (n + 1) :=
    (hi k).2.le.trans (Cardinal.aleph.monotone (by exact_mod_cast (show i ≤ n + 1 by omega)))
  have hyc (k : ℕ) : (ordinal (y.coord k)).cof ≤ Cardinal.aleph (n + 1) :=
    (hj k).2.le.trans (Cardinal.aleph.monotone (by exact_mod_cast (show j ≤ n + 1 by omega)))
  let p : BoundedPair n t P := {
    point := fun c ↦ if c then y else x
    property := hPxy
    bound := by intro c; cases c <;> assumption
    cofinality := by intro c; cases c <;> assumption }
  apply hfree n p
  intro c k
  cases c with
  | false => exact (hfl n k).trans_lt (hfx k)
  | true => exact (hfl n k).trans_lt (hfy k)

/-- The cone meets at most one member of a discrete family, among points below
the specified ambient endpoint. -/
theorem exists_discrete_family_cone {ι : Type*} (H : ι → Set Space)
    (hH : IsDiscreteFamily H) (t : Ambient)
    (ht : ∀ k, ℵ₀ < (ordinal (t k)).cof) :
    ∃ f : Ambient, (∀ k, f k < t k) ∧
      ∀ i j, ∀ x ∈ H i, ∀ y ∈ H j,
        (∀ k, x.coord k ≤ t k) → (∀ k, y.coord k ≤ t k) →
        (∀ k, f k < x.coord k) → (∀ k, f k < y.coord k) → i = j := by
  let P : Space → Space → Prop := fun x y ↦ ∃ i j, x ∈ H i ∧ y ∈ H j ∧ i ≠ j
  have hP : ∀ x : Space, ∃ U : Set Space, IsOpen U ∧ x ∈ U ∧
      ∀ y ∈ U, ∀ z ∈ U, ¬P y z := by
    intro x
    obtain ⟨U, hU, hxU, hUi⟩ := hH x
    refine ⟨U, hU, hxU, ?_⟩
    rintro y hy z hz ⟨i, j, hyi, hzj, hij⟩
    exact hij (hUi i j ⟨y, hy, hyi⟩ ⟨z, hz, hzj⟩)
  obtain ⟨f, hft, hfree⟩ := exists_pair_free_cone t ht P hP
  refine ⟨f, hft, ?_⟩
  intro i j x hx y hy hxt hyt hfx hfy
  by_contra hij
  exact hfree x y hxt hyt hfx hfy ⟨i, j, hx, hy, hij⟩

end TopologyByExample.RudinDowker
