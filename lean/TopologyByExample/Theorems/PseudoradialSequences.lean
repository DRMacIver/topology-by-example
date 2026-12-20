/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.DeltaPytkeev
public import TopologyByExample.Theorems.PseudoRelative
import Mathlib.Basic.Denumerable

/-!
# The Pytkeev property in countably tight pseudoradial spaces

Use countable tightness first on the original set, then on the set of subsequential
limits of its countable subset. Tails of the chosen subsequences witness the
Pytkeev property.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [T1Space X]

private theorem cluster_of_enumeration {B : Set X} {x : X} (hx : x ∈ closure B)
    (hn : x ∉ B) (e : ℕ ≃ B) : MapClusterPt x atTop (fun n ↦ (e n).val) := by
  let u (n : ℕ) := (e n).val
  refine mapClusterPt_iff_frequently.mpr fun U hU ↦ frequently_atTop.mpr fun m ↦ ?_
  have hF : x ∉ u '' Iio m := by
    rintro ⟨n, _, rfl⟩
    exact hn (e n).property
  have hV := inter_mem hU (((finite_Iio m).image u).isClosed.isOpen_compl.mem_nhds hF)
  obtain ⟨y, ⟨hy, hy'⟩, hyB⟩ := mem_closure_iff_nhds.mp hx _ hV
  obtain ⟨n, he⟩ := e.surjective ⟨y, hyB⟩
  have hu : u n = y := congrArg Subtype.val he
  exact ⟨n, le_of_not_gt fun h ↦ hy' ⟨n, h, hu⟩, show u n ∈ U from hu.symm ▸ hy⟩

/-- A countably tight pseudoradial T₁ space has the Pytkeev property. -/
theorem pytkeevSpace_of_pseudoradial [RadialMore.Pseudo X] [CountablyTightSpace X] :
    PytkeevSpace X := by
  constructor
  intro A x hx hn
  obtain ⟨B, hBA, hc, hxB⟩ := CountablyTightSpace.out A x hx
  have hnb : x ∉ B := fun h ↦ hn (hBA h)
  have : Countable B := hc
  have : Infinite B := infinite_coe_iff.mpr fun hf ↦ hnb (hf.isClosed.closure_subset hxB)
  obtain ⟨e⟩ : Nonempty (ℕ ≃ B) := nonempty_equiv_of_countable
  let u (n : ℕ) := (e n).val
  have hu : Function.Injective u := Subtype.val_injective.comp e.injective
  let S := {y : X | ∃ φ : ℕ → ℕ, StrictMono φ ∧ Tendsto (u ∘ φ) atTop (𝓝 y)}
  have hxS : x ∈ closure S := by
    refine mem_closure_iff.mpr fun U ho hxu ↦ ?_
    exact RadialMore.Pseudo.subsequence_in_open ho hxu (cluster_of_enumeration hxB hnb e)
  obtain ⟨C, hCS, hcC, hxC⟩ := CountablyTightSpace.out S x hxS
  have : Countable C := hcC
  obtain ⟨z, -, hz⟩ := mem_closure_iff.mp hxC univ isOpen_univ (mem_univ x)
  have : Nonempty C := ⟨⟨z, hz⟩⟩
  choose φ hφ ht using fun y : C ↦ hCS y.property
  obtain ⟨d, hd⟩ := exists_surjective_nat (C × ℕ)
  let tail (p : C × ℕ) (n : ℕ) := u (φ p.1 (p.2 + n))
  refine ⟨fun n ↦ range (tail (d n)), fun n ↦ ⟨range_subset_iff.mpr fun _ ↦
    hBA (e _).property, infinite_range_of_injective ?_⟩, fun U ho hxu ↦ ?_⟩
  · exact fun _ _ h ↦ Nat.add_left_cancel ((hφ _).injective (hu h))
  obtain ⟨y, hy, hyC⟩ := mem_closure_iff.mp hxC U ho hxu
  obtain ⟨m, hm⟩ := eventually_atTop.mp (ht ⟨y, hyC⟩ (ho.mem_nhds hy))
  obtain ⟨n, hn⟩ := hd (⟨y, hyC⟩, m)
  refine ⟨n, ?_⟩
  change range (tail (d n)) ⊆ U
  rw [hn]
  exact range_subset_iff.mpr fun k ↦ hm (m + k) (Nat.le_add_right _ _)

end TopologyByExample
