/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Selections.Principle
import TopologyByExample.Forcing.Tracked.Selections.Thinning

/-!
# The thinning condition for the relation of disjoint closures

Interpret each ultrafilter as its limit along a sequence in a compactum.
Separation from the closure of an entire family of such points can then
be read off from one set belonging to all the ultrafilters.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.Forcing.Tracked.Selections

open TransitiveModel FarRelationRows UniverseCode

private noncomputable abbrev O := ord aleph1In_univ

variable {Y : Type*} [TopologicalSpace Y] [CompactSpace Y] [T2Space Y]
  [CompletelyNormalSpace Y] {s : ℕ → Y} {B R : ZFSet.{0}}

private theorem capture (hc : Captures univ B) (f : ℕ → CountableOrdinal) :
    ∃ b : {b // b ∈ B ∧ b ⊆ aleph1In univ}, ∃ᶠ i in atTop, O.enc (f i) ∈ b.val := by
  obtain ⟨b, hb, hs, hf⟩ := hc _ (mem_univ _) (nat.isFunc_graph O f)
  refine ⟨⟨b, hb, hs⟩, frequently_atTop.mpr fun n ↦ ?_⟩
  obtain ⟨i, hi, hn, hh⟩ := hf _ (nat.mem n)
  obtain ⟨j, rfl⟩ := (nat.mem_iff _).mp hi
  rw [nat.apply_graph] at hh
  exact ⟨j, (nat_mem_nat.mp hn).le, hh⟩

/-- A splitting sequence in a compact completely normal Hausdorff space has
a thinnable relation of disjoint closures. -/
theorem thinnable_of_closureFar (hc : Captures univ B) (hs : IsSplittingFar (closureFar s))
    (hr : far R = closureFar s) : Thinnable univ B R := by
  intro k _ hu d _ _ _ q hq hi
  obtain ⟨q, rfl⟩ := (nat.pow.mem_iff _).mp hq
  choose v hv using fun ξ ↦ isUltraOn_iff.mp (hu _ (O.mem ξ))
  let y (ξ : CountableOrdinal) := ((v ξ).map s).lim
  have hy (ξ) : Tendsto s (v ξ) (𝓝 (y ξ)) := ((v ξ).map s).le_nhds_lim
  let D := {p : CountableOrdinal × CountableOrdinal // ZFSet.pair (O.enc p.1) (O.enc p.2) ∈ d}
  let F (p : D) := y p.val.2
  let C (b : {b // b ∈ B ∧ b ⊆ aleph1In univ}) := {p : D | O.enc p.val.1 ∈ b.val}
  have hf (p) : F p ∈ closure (range s) :=
    mem_closure_of_tendsto (hy _) (.of_forall mem_range_self)
  obtain ⟨r, hsub, hir, hh⟩ := thin hs (unbounded_enc_iff.mp hi) F hf C
    (fun f ↦ capture hc fun i ↦ (f i).val.1)
  refine ⟨_, nat.pow.mem r, sub_iff.mpr hsub, unbounded_enc_iff.mpr hir, ?_⟩
  rcases hh with h | ⟨b, h⟩
  · obtain ⟨W, ho, hw, hW⟩ := normal_exists_closure_subset isClosed_closure
      isClosed_closure.isOpen_compl h.symm.subset_compl_right
    refine .inl ⟨_, nat.pow.mem (s ⁻¹' W), ?_, fun x hx ξ hξ hξd ↦ ?_⟩
    · change far R _ _
      rw [hr]
      exact disjoint_left.mpr fun _ hx ↦ hW (closure_mono (image_preimage_subset s W) hx)
    obtain ⟨x, rfl⟩ := (O.mem_iff _).mp hx
    obtain ⟨ξ, rfl⟩ := (O.mem_iff _).mp hξ
    exact (hv ξ _).mpr (hy ξ (ho.mem_nhds
      (hw (subset_closure (mem_range_self (f := F) ⟨(x, ξ), hξd⟩)))))
  refine .inr ⟨_, b.property.1, b.property.2, fun U hu hU W hw hf' hinf ↦ ?_⟩
  obtain ⟨U, rfl⟩ := (nat.pow.mem_iff _).mp hu
  obtain ⟨W, rfl⟩ := (nat.pow.mem_iff _).mp hw
  change far R U W at hf'
  rw [hr] at hf'
  refine (unbounded_inter_iff.mp hinf) (h W (hf'.symm.mono_right
    (closure_minimal ?_ isClosed_closure)))
  rintro _ ⟨p, hp, rfl⟩
  have hmem : U ∈ v p.val.2 := (hv _ _).mp (hU _ hp _ (O.mem _) p.property)
  exact mem_closure_of_tendsto (hy _) (mem_of_superset hmem fun n hn ↦ mem_image_of_mem s hn)

end TopologyByExample.Forcing.Tracked.Selections
