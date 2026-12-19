/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CpFan
public import TopologyByExample.Theorems.DeltaPytkeev
public import TopologyByExample.Theorems.PseudoRelative
import Mathlib.Data.Nat.Pairing
import Mathlib.Basic.Denumerable

/-!
# The Pytkeev property from subsequence limits

In a T₁ space of countable tightness, subsequential limits near each cluster
point of an injective sequence suffice for the Pytkeev property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.PytkeevSpace

variable {X : Type*} [TopologicalSpace X] [T1Space X] [CountablyTightSpace X]

/-- It suffices to find subsequential limits in every neighbourhood of
each cluster point of an injective sequence. -/
theorem of_subsequence (h : ∀ (u : ℕ → X) (x : X), Function.Injective u →
    MapClusterPt x atTop u → ∀ U : Set X, IsOpen U → x ∈ U →
      ∃ y ∈ U, ∃ φ : ℕ → ℕ, StrictMono φ ∧ Tendsto (u ∘ φ) atTop (𝓝 y)) :
    PytkeevSpace X := by
  constructor
  intro A x hx hn
  obtain ⟨B, hB, hbc, hxb⟩ := CountablyTightSpace.out A x hx
  have hinf : ∀ T ⊆ B, x ∈ closure T → T.Infinite :=
    fun _ ht hxt hf ↦ hn (hB (ht (hf.isClosed.closure_subset hxt)))
  have : Infinite B := infinite_coe_iff.mpr (hinf B Subset.rfl hxb)
  have : Countable B := hbc
  obtain ⟨e⟩ : Nonempty (ℕ ≃ B) := nonempty_equiv_of_countable
  let u (n : ℕ) := (e n).val
  have hu : Function.Injective u := Subtype.val_injective.comp e.injective
  have hc : MapClusterPt x atTop u := by
    refine mapClusterPt_iff_frequently.mpr fun U hU ↦ ?_
    rw [Nat.frequently_atTop_iff_infinite]
    intro hf
    have ht : x ∈ closure (B ∩ U) := ((mem_closure_iff_frequently.mp hxb).and_eventually
      (show ∀ᶠ y in 𝓝 x, y ∈ U from hU)).mem_closure
    apply hinf _ inter_subset_left ht
    refine (hf.image u).subset ?_
    rintro y ⟨hy, hyu⟩
    obtain ⟨n, hn⟩ := e.surjective ⟨y, hy⟩
    have he : u n = y := congrArg Subtype.val hn
    exact ⟨n, show u n ∈ U from he.symm ▸ hyu, he⟩
  let S := {y : X | ∃ φ : ℕ → ℕ, StrictMono φ ∧ Tendsto (u ∘ φ) atTop (𝓝 y)}
  have hxs : x ∈ closure S := mem_closure_iff.mpr (h u x hu hc)
  obtain ⟨C, hC, hcc, hxc⟩ := CountablyTightSpace.out S x hxs
  have : Countable C := hcc
  have : Nonempty C := (closure_nonempty_iff.mp ⟨x, hxc⟩).to_subtype
  obtain ⟨d, hd⟩ := exists_surjective_nat C
  choose φ hφ ht using fun i ↦ hC (d i).property
  let T (i k : ℕ) := range fun j : ℕ ↦ u (φ i (k + j))
  refine ⟨fun n ↦ T (Nat.unpair n).1 (Nat.unpair n).2, fun n ↦ ⟨?_, ?_⟩, ?_⟩
  · exact range_subset_iff.mpr fun _ ↦ hB (e _).property
  · exact infinite_range_of_injective fun _ _ he ↦
      Nat.add_left_cancel ((hφ _).injective (hu he))
  intro U ho hxu
  obtain ⟨y, hyu, hy⟩ := mem_closure_iff.mp hxc _ ho hxu
  obtain ⟨i, hi⟩ := hd ⟨y, hy⟩
  have hdi : (d i).val ∈ U := by rw [hi]; exact hyu
  obtain ⟨k, hk⟩ := eventually_atTop.mp (ht i (ho.mem_nhds hdi))
  refine ⟨Nat.pair i k, ?_⟩
  simp only [Nat.unpair_pair]
  exact range_subset_iff.mpr fun j ↦ hk (k + j) (Nat.le_add_right k j)

/-- Every T₁ pseudoradial space of countable tightness is Pytkeev. -/
theorem of_pseudoradial [RadialMore.Pseudo X] : PytkeevSpace X :=
  of_subsequence fun _ _ _ hc _ ho hx ↦ RadialMore.Pseudo.subsequence_in_open ho hx hc

end TopologyByExample.PytkeevSpace
