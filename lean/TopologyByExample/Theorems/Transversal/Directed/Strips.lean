/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Directed.Basic
public import TopologyByExample.Theorems.AlphaStrips.Family
public import TopologyByExample.Theorems.AlphaTriple.Raw
public import TopologyByExample.Theorems.AlphaTriple.Bound
import all TopologyByExample.Spaces.LeafBundle013
import all TopologyByExample.Theorems.AlphaStrips.Scale
import all TopologyByExample.Theorems.AlphaStrips.Family

/-!
# Two cofinal families of strips

One family supplies common converging choices in arbitrary thinnings
of the columns. Restrictions of the other family test the infinite
sections of any candidate for joint convergence.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.Transversal.DirectedIdeals

open Cardinal hiding univ
open CardinalCharacteristics

open TopologyByExample.Alpha.Matrix Triple

/-- A system of strips with two cofinal parts. -/
structure Supply where
  /-- All the strips. -/
  S : Strips.System
  /-- Those used for tests. -/
  T : Set BoundingIndex
  /-- Test strips have arbitrarily high indices. -/
  tests : ∀ a, ∃ b ≥ a, b ∈ T
  /-- So do the others. -/
  reserves : ∀ a, ∃ b ≥ a, b ∉ T

theorem supply_of_eq (h : boundingNumber = dominatingNumber) : Nonempty Supply := by
  obtain ⟨S⟩ := Strips.exists_system h
  have hb := aleph0_lt_boundingNumber.le
  have he : #(ℕ × BoundingIndex) ≤ #BoundingIndex := by
    simp only [mk_prod, mk_nat, lift_id, cardinal_boundingIndex, mul_eq_right hb hb aleph0_ne_zero,
      le_refl]
  let e := he.some
  have high (n : ℕ) (a : BoundingIndex) : ∃ b, a ≤ e (n, b) := by
    by_contra! hn
    let f (b : BoundingIndex) : Iio a := ⟨e (n, b), hn b⟩
    have hf : Injective f := fun _ _ h ↦ congrArg Prod.snd (e.injective (congrArg Subtype.val h))
    exact (cardinal_initial_boundingIndex a).not_ge
      (cardinal_boundingIndex.symm.trans_le (mk_le_of_injective hf))
  refine ⟨S, range fun b ↦ e (0, b), fun a ↦ ?_, fun a ↦ ?_⟩
  · obtain ⟨b, hb⟩ := high 0 a
    exact ⟨_, hb, mem_range_self b⟩
  obtain ⟨b, hb⟩ := high 1 a
  refine ⟨_, hb, ?_⟩
  rintro ⟨c, hc⟩
  exact Nat.zero_ne_one (congrArg Prod.fst (e.injective hc))

namespace Supply

variable (P : Supply)

/-- The strips in the original grid coordinates. -/
def band (a : BoundingIndex) : Set D :=
  (fun d : D ↦ Nat.pair d.1 d.2) ⁻¹' P.S.strip a

theorem mem_band {a : BoundingIndex} {n m : ℕ} :
    (n, m) ∈ P.band a ↔ P.S.lower a n ≤ m ∧ m ≤ P.S.upper a n :=
  P.S.pair_mem

theorem finite_rows (a : BoundingIndex) (n : ℕ) : (row n ∩ P.band a).Finite := by
  refine ((finite_Iic (P.S.upper a n)).image (Prod.mk n)).subset ?_
  rintro ⟨i, k⟩ ⟨hi : i = n, hk⟩
  subst i
  exact ⟨k, (P.mem_band.mp hk).2, rfl⟩

theorem finite_inter {a b : BoundingIndex} (h : a ≠ b) : (P.band a ∩ P.band b).Finite := by
  have hi : Injective (fun d : D ↦ Nat.pair d.1 d.2) :=
    fun _ _ h ↦ Prod.ext (Nat.pair_eq_pair.mp h).1 (Nat.pair_eq_pair.mp h).2
  exact (P.S.finite_inter h).preimage hi.injOn

/-- On all late strips, all but finitely many infinite sections are hit. -/
theorem catches (A : Set D) :
    ∃ a, ∀ b ≥ a, ∀ᶠ n in atTop, n ∈ many A → ∃ m, (n, m) ∈ A ∩ P.band b := by
  have ex (n k : ℕ) : ∃ m, n ∈ many A → k ≤ m ∧ (n, m) ∈ A := by
    by_cases h : n ∈ many A
    · obtain ⟨m, hm, hk⟩ := (show (fibre A n).Infinite from h).exists_gt k
      exact ⟨m, fun _ ↦ ⟨hk.le, hm⟩⟩
    exact ⟨0, fun he ↦ (h he).elim⟩
  choose f hf using ex
  obtain ⟨a, ha⟩ := P.S.catches f
  refine ⟨a, fun b hb ↦ (ha b hb).mono fun n hn he ↦ ?_⟩
  exact ⟨_, (hf n _ he).2, P.mem_band.mpr ⟨(hf n _ he).1, hn⟩⟩

/-- At every sufficiently late stage the finite sections avoid almost
the whole strip. -/
theorem above (A : Set D) :
    ∃ a, ∀ b ≥ a, ∀ᶠ n in atTop, ∀ m, (n, m) ∈ A ∩ P.band b → n ∈ many A := by
  have ex (n) : ∃ k, n ∉ many A → ∀ m, (n, m) ∈ A → m ≤ k := by
    by_cases h : n ∈ many A
    · exact ⟨0, fun hn ↦ (hn h).elim⟩
    obtain ⟨k, hk⟩ := (show (fibre A n).Finite from not_infinite.mp h).bddAbove
    exact ⟨k, fun _ _ hm ↦ hk hm⟩
  choose g hg using ex
  obtain ⟨a, ha⟩ := P.S.high g
  refine ⟨a, fun b hb ↦ ?_⟩
  have h : ∀ᶠ n in atTop, g n < P.S.lower b n := by
    rcases hb.eq_or_lt with rfl | hl
    · exact ha
    exact (ha.and (P.S.sep hl)).mono fun n hn ↦
      hn.1.trans ((P.S.le a n).trans_lt hn.2)
  exact h.mono fun n hn m hm ↦ not_not.mp fun h' ↦
    hn.not_ge ((P.mem_band.mp hm.2).1.trans (hg n h' m hm.1))

end Supply

end TopologyByExample.Alpha.Transversal.DirectedIdeals
