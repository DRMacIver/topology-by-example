/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Groupwise.Reduction.Power
import TopologyByExample.Theorems.Transversal.Groupwise.Point
import all TopologyByExample.Theorems.AlphaProperties

/-!
# A power test for arbitrary products

Fix the index set. Failure of either version of the full dichotomy
in products of spaces satisfying the unrestricted one is equivalent
to failure of the disjoint version in a power of one countable
Hausdorff almost discrete Fréchet–Urysohn space satisfying the
unrestricted dichotomy.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Alpha

open CardinalCharacteristics Transversal

variable {I : Type}

private theorem large_power (hi : boundingNumber ≤ #I) :
    ∃ t : TopologicalSpace ℕ, @T2Space ℕ t ∧ @FrechetUrysohnSpace ℕ t ∧
      @AlmostDiscreteSpace ℕ t ∧ @UnrestrictedFullTransversalDichotomy ℕ t ∧
      ¬@FullAt (I → ℕ) (@Pi.topologicalSpace I (fun _ ↦ ℕ) fun _ ↦ t) (fun _ ↦ 0) := by
  let P (_ : Set ℕ) := True
  let t := Apex.top 0 P
  have hc : Converges (0 : ℕ) univ := Apex.converges 0 P trivial
  have hu : UnrestrictedFullAt (0 : ℕ) := by
    intro s _ _
    refine ⟨univ, hc, infinite_univ.mono fun n _ ↦ ?_⟩
    change (s n \ univ).Finite
    rw [sdiff_univ]
    exact finite_empty
  have hm : 𝓝 (0 : ℕ) ≠ ⊤ := by
    have ho : IsOpen ({1}ᶜ : Set ℕ) := by
      intro _ S _
      exact (finite_singleton 1).subset fun _ hx ↦ not_not.mp hx.2
    have h := ho.mem_nhds (show (0 : ℕ) ∈ ({1}ᶜ : Set ℕ) by simp)
    intro he
    rw [he, mem_top] at h
    exact (show (1 : ℕ) ∉ ({1}ᶜ : Set ℕ) by simp) (h.symm ▸ mem_univ 1)
  refine ⟨t, Apex.hausdorff 0 P, Apex.frechet 0 P, Apex.almost 0 P trivial infinite_univ,
    Apex.unrestricted hu, (Grid.failure_pi_at (fun _ : I ↦ (0 : ℕ)) ?_).1⟩
  rw [show {_i : I | 𝓝 (0 : ℕ) ≠ ⊤} = univ from eq_univ_of_forall fun _ ↦ hm, mk_univ]
  exact hi

/-- Any failure of unrestricted preservation for a product yields
a countable Hausdorff almost discrete Fréchet–Urysohn space whose
power fails the ordinary full dichotomy at the constant zero tuple.
The power has the very same index set. -/
theorem countable_power_of_not_unrestricted_pi {Y : I → Type*} [∀ i, TopologicalSpace (Y i)]
    (h : ∀ i, UnrestrictedFullTransversalDichotomy (Y i))
    (hn : ¬UnrestrictedFullTransversalDichotomy (∀ i, Y i)) :
    ∃ t : TopologicalSpace ℕ, @T2Space ℕ t ∧ @FrechetUrysohnSpace ℕ t ∧
      @AlmostDiscreteSpace ℕ t ∧ @UnrestrictedFullTransversalDichotomy ℕ t ∧
      ¬@FullAt (I → ℕ) (@Pi.topologicalSpace I (fun _ ↦ ℕ) fun _ ↦ t) (fun _ ↦ 0) := by
  rcases lt_or_ge #I boundingNumber with hi | hi
  · obtain ⟨x, hx⟩ : ∃ x : ∀ i, Y i, ¬UnrestrictedFullAt x :=
      not_forall.mp fun ha ↦ hn ⟨ha⟩
    exact Reduction.small_power_of_failure x hi (fun i ↦ (h i).out (x i)) hx
  exact large_power hi

/-- A failure on disjoint rows among mixed products of unrestricted
factors already occurs on a power with countable base space. -/
theorem full_product_failure_iff_countable_power (I : Type) :
    (∃ (Y : I → Type) (_ : ∀ i, TopologicalSpace (Y i)),
      (∀ i, UnrestrictedFullTransversalDichotomy (Y i)) ∧
      ¬FullTransversalDichotomy (∀ i, Y i)) ↔
    ∃ t : TopologicalSpace ℕ, @T2Space ℕ t ∧ @FrechetUrysohnSpace ℕ t ∧
      @AlmostDiscreteSpace ℕ t ∧ @UnrestrictedFullTransversalDichotomy ℕ t ∧
      ¬@FullAt (I → ℕ) (@Pi.topologicalSpace I (fun _ ↦ ℕ) fun _ ↦ t) (fun _ ↦ 0) := by
  constructor
  · rintro ⟨Y, t, h, hn⟩
    exact countable_power_of_not_unrestricted_pi h fun hu ↦ hn hu.full
  rintro ⟨t, -, -, -, h, hn⟩
  exact ⟨fun _ ↦ ℕ, fun _ ↦ t, fun _ ↦ h, fun hf ↦ hn (hf.out _)⟩

/-- Allowing overlaps in the failure on a mixed product gives
exactly the same power test with disjoint rows. -/
theorem unrestricted_product_failure_iff_countable_power (I : Type) :
    (∃ (Y : I → Type) (_ : ∀ i, TopologicalSpace (Y i)),
      (∀ i, UnrestrictedFullTransversalDichotomy (Y i)) ∧
      ¬UnrestrictedFullTransversalDichotomy (∀ i, Y i)) ↔
    ∃ t : TopologicalSpace ℕ, @T2Space ℕ t ∧ @FrechetUrysohnSpace ℕ t ∧
      @AlmostDiscreteSpace ℕ t ∧ @UnrestrictedFullTransversalDichotomy ℕ t ∧
      ¬@FullAt (I → ℕ) (@Pi.topologicalSpace I (fun _ ↦ ℕ) fun _ ↦ t) (fun _ ↦ 0) := by
  constructor
  · rintro ⟨Y, t, h, hn⟩
    exact countable_power_of_not_unrestricted_pi h hn
  rintro ⟨t, -, -, -, h, hn⟩
  exact ⟨fun _ ↦ ℕ, fun _ ↦ t, fun _ ↦ h, fun hu ↦ hn (hu.full.out _)⟩

end TopologyByExample.Alpha
