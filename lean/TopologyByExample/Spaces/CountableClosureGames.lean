/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CountableClosureInterval
public import TopologyByExample.Theorems.CountableErrors
public import TopologyByExample.Theorems.GridProperties
import Mathlib.Topology.Algebra.Module.Cardinality

/-!
# Games on the interval refined by deleting sets with countable closure

The refined interval is strongly Choquet, and the second player wins the Menger game for the
covers of its compact sets. It is not semiregular, since the deleted countable sets reappear in
the interior of the closure.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.CountableClosureInterval

open Space

theorem countableErrors : CountableErrors val mk := by
  refine ⟨fun _ ↦ rfl, fun y W hW hy ↦ ?_⟩
  obtain ⟨U, C, hU, hyU, -, hC, h⟩ := hW _ hy
  have hi : Function.Injective val := fun ⟨_⟩ ⟨_⟩ h ↦ congrArg mk h
  refine ⟨U, hU, hyU, val ⁻¹' C \ {mk y}, (hC.preimage hi).mono sdiff_subset,
    fun h ↦ h.2 rfl, fun x hx hxC _ ↦ ?_⟩
  by_cases hxy : x = mk y
  · exact hxy ▸ hy
  · exact h ⟨hx, fun hc ↦ hxC ⟨hc, hxy⟩⟩

/-- The second player wins the Menger game for the covers of the compact sets. -/
theorem strategically_k_menger : CoverGames.Wins .compact .fin .history Space :=
  countableErrors.strategicKMenger fun A hA ↦ anticompact.finite_of_isCompact A hA

instance strongly_choquet : StronglyChoquetSpace Space := by
  have : Nonempty J := ⟨⟨0, by norm_num⟩⟩
  have hi : Function.Injective mk := fun _ _ h ↦ congrArg val h
  refine .of_countable_errors mk hi (fun _ ↦ 0) (fun _ ↦ univ) (fun _ ↦ Filter.univ_mem)
    (fun x z _ ↦ Or.inr (Or.inr ⟨⟨x.val, rfl⟩, ⟨z.val, rfl⟩, le_rfl⟩)) (fun y W hW ↦ ?_)
    fun y V hV ↦ ⟨val ⁻¹' V, continuous_val.continuousAt hV, fun _ h ↦ h⟩
  obtain ⟨W', hW', hWo, hy⟩ := mem_nhds_iff.mp hW
  obtain ⟨U, C, hU, hyU, -, hC, h⟩ := hWo _ hy
  exact ⟨U, hU.mem_nhds hyU, C, hC, fun z hz hzC ↦ hW' (h ⟨hz, hzC⟩)⟩

private theorem nonempty_sdiff {U C : Set J} (hU : IsOpen U) (hC : C.Countable)
    (hn : U.Nonempty) : (U \ C).Nonempty := by
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.mp hU
  obtain ⟨x, hx⟩ := hn
  have h : x.val ∈ closure (Ioo (0 : ℝ) 5) := by
    rw [closure_Ioo (by norm_num : (0 : ℝ) ≠ 5)]
    exact x.property
  obtain ⟨y, hy⟩ := mem_closure_iff.mp h V hV hx
  obtain ⟨z, hz, he⟩ := ((hC.image Subtype.val).dense_compl ℝ).inter_open_nonempty
    _ (hV.inter isOpen_Ioo) ⟨y, hy⟩
  exact ⟨⟨z, hz.2.1.le, hz.2.2.le⟩, hz.1, fun h ↦ he ⟨_, h, rfl⟩⟩

private noncomputable def seq (n : ℕ) : J :=
  ⟨1 / (n + 1), by positivity, by
    rw [div_le_iff₀ (by positivity)]
    linarith [n.cast_nonneg (α := ℝ)]⟩

private def zero : J := ⟨0, by norm_num⟩

private theorem tendsto_seq : Filter.Tendsto seq Filter.atTop (𝓝 zero) :=
  tendsto_subtype_rng.mpr (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ))

/-- No regular open neighbourhood of zero misses the points `1 / (n + 1)`. -/
theorem not_semiregular : ¬SemiregularSpace Space := fun _ ↦ by
  let W : Set Space := {x | x.val = zero ∨ x.val ∉ range seq}
  have hW : IsOpen W := fun p hp ↦ ⟨univ, insert zero (range seq), isOpen_univ, trivial,
    tendsto_seq.isCompact_insert_range.isClosed, (countable_range _).insert _,
    fun x hx ↦ Or.inr fun h ↦ hx.2 (Or.inr h)⟩
  obtain ⟨V, hV, h0, hVW⟩ := SemiregularSpace.isTopologicalBasis.exists_subset_of_mem_open
    (show mk zero ∈ W from Or.inl rfl) hW
  obtain ⟨U, C, hU, h0U, -, hC, hs⟩ := SemiregularSpace.isTopologicalBasis.isOpen hV _ h0
  have hcl : val ⁻¹' U ⊆ closure V := fun x hx ↦ mem_closure_iff.mpr fun O hO hxO ↦ by
    obtain ⟨U', C', hU', hxU, -, hC', hs'⟩ := hO _ hxO
    obtain ⟨z, hz, hzC⟩ := nonempty_sdiff (hU.inter hU') (hC.union hC') ⟨_, hx, hxU⟩
    exact ⟨mk z, hs' ⟨hz.2, fun h ↦ hzC (Or.inr h)⟩, hs ⟨hz.1, fun h ↦ hzC (Or.inl h)⟩⟩
  obtain ⟨n, hn⟩ := (tendsto_seq.eventually (hU.mem_nhds h0U)).exists
  have hmem : mk (seq n) ∈ interior (closure V) :=
    interior_maximal hcl (hU.preimage continuous_val) hn
  rw [show interior (closure V) = V from hV] at hmem
  rcases hVW hmem with h | h
  · have : (1 : ℝ) / (n + 1) = 0 := congrArg Subtype.val h
    exact absurd this (by positivity)
  · exact h ⟨n, rfl⟩

end TopologyByExample.CountableClosureInterval
