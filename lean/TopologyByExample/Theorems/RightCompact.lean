/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RightAttachment
public import TopologyByExample.Theorems.Metacompactness
import Mathlib.Topology.Order.IsLUB
import Mathlib.Topology.Instances.RatLemmas

/-!
# Compactness obstructions in the right attachment

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.RightAttachment

variable {X : Type*} [TopologicalSpace X]

private theorem gap {u : ℕ → ℚ} (hu : StrictMono u) (q : ℚ) :
    ∃ r > q, ∀ n, q < u n → r ≤ u n := by
  classical
  by_cases h : ∃ n, q < u n
  · exact ⟨u (Nat.find h), Nat.find_spec h, fun n hn ↦ hu.monotone (Nat.find_min' h hn)⟩
  exact ⟨q + 1, lt_add_one _, fun n hn ↦ (h ⟨n, hn⟩).elim⟩

private theorem no_acc {u : ℕ → ℚ} (hu : StrictMono u) (x : RightAttachment X) :
    ¬ AccPt x (𝓟 (range fun n ↦ shadow (u n))) := by
  rw [accPt_principal_iff_nhdsWithin, ← mem_closure_iff_nhdsWithin_neBot]
  intro h
  cases x with
  | tip =>
    obtain ⟨_, rfl, ⟨n, he⟩, _⟩ := mem_closure_iff.mp h _ open_tip rfl
    cases he
  | plain p =>
    obtain ⟨_, ⟨z, rfl⟩, ⟨n, he⟩, _⟩ :=
      mem_closure_iff.mp h _ isOpenEmbedding_plain.isOpen_range (mem_range_self p)
    cases he
  | shadow q =>
    obtain ⟨r, hr, hgap⟩ := gap hu q
    obtain ⟨_, hw, ⟨n, rfl⟩, hne⟩ :=
      mem_closure_iff.mp h _ (open_shadow q r hr) (shadow_mem.mpr ⟨le_rfl, hr⟩)
    obtain ⟨hle, hlt⟩ := shadow_mem.mp hw
    exact hlt.not_ge (hgap n (lt_of_le_of_ne hle fun he ↦ hne (congrArg shadow he.symm)))

omit [TopologicalSpace X] in
private theorem infinite_shadows {u : ℕ → ℚ} (hu : StrictMono u) :
    (range fun n ↦ shadow (X := X) (u n)).Infinite :=
  infinite_range_of_injective fun _ _ h ↦ hu.injective (shadow.inj h)

/-- A strictly increasing sequence of shadows has no accumulation point. -/
theorem not_limitPointCompact :
    ¬ (∀ S : Set (RightAttachment X), S.Infinite → ∃ x, AccPt x (𝓟 S)) := by
  intro h
  obtain ⟨u, hu, _, _⟩ := exists_seq_strictMono_tendsto' (show (0 : ℚ) < 1 from zero_lt_one)
  obtain ⟨x, hx⟩ := h _ (infinite_shadows hu)
  exact no_acc hu x hx

/-- Every shadow neighbourhood contains a strictly increasing sequence of shadows. -/
theorem not_weaklyLocallyCompact : ¬ WeaklyLocallyCompactSpace (RightAttachment X) := by
  intro h
  obtain ⟨K, hk, hx⟩ := h.exists_compact_mem_nhds (shadow 0)
  obtain ⟨U, hs, ho, hm⟩ := mem_nhds_iff.mp hx
  obtain ⟨_, r, hr, hw, _⟩ := ho.2 0 hm
  obtain ⟨u, hu, hib, _⟩ := exists_seq_strictMono_tendsto' hr
  obtain ⟨x, _, ha⟩ := (infinite_shadows hu).exists_accPt_of_subset_isCompact hk
    (range_subset_iff.mpr fun n ↦ hs (hw _ ⟨(hib n).1.le, (hib n).2⟩))
  exact no_acc hu x ha

/-- Each member of the cover has bounded shadow coordinates, while all refinement
members meeting the shadows contain the tip. -/
theorem not_countablyMetacompact : ¬ CountablyMetacompactSpace (RightAttachment X) := by
  classical
  intro h
  let U (q : ℚ) := wedge (X := X) q (q + 1) ∪ range plain
  have ho (q : ℚ) : IsOpen (U q) :=
    (open_shadow _ _ (lt_add_one q)).union isOpenEmbedding_plain.isOpen_range
  have hc : ⋃₀ range U = univ := by
    rw [sUnion_range]
    refine eq_univ_of_forall ?_
    rintro (_ | q | p)
    · exact mem_iUnion.mpr ⟨0, Or.inl (tip_mem _ _)⟩
    · exact mem_iUnion.mpr ⟨q, Or.inl (shadow_mem.mpr ⟨le_rfl, lt_add_one q⟩)⟩
    exact mem_iUnion.mpr ⟨0, Or.inr (mem_range_self p)⟩
  obtain ⟨V, hv, hvu, hf, hsub⟩ := h.pointFinite_refinement _ (countable_range U)
    (forall_mem_range.mpr ho) hc
  have bound (v : V) : ∃ r : ℚ, ∀ q, shadow q ∈ v.val → q < r := by
    obtain ⟨_, ⟨r, rfl⟩, hs⟩ := hsub _ v.property
    refine ⟨r + 1, fun q hq ↦ ?_⟩
    rcases hs hq with hw | ⟨_, he⟩
    · exact (shadow_mem.mp hw).2
    cases he
  choose b hb using bound
  obtain ⟨q, hq⟩ := ((hf tip).image b).bddAbove
  obtain ⟨v, hv', hm⟩ :=
    mem_sUnion.mp (hvu.symm ▸ mem_univ (shadow q) : shadow q ∈ ⋃₀ V)
  exact (hb ⟨v, hv'⟩ q hm).not_ge (hq ⟨⟨v, hv'⟩, ((hv v hv').2 q hm).1, rfl⟩)

end TopologyByExample.RightAttachment
