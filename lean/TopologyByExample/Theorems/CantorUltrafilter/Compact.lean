/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FreeUltrafilterTopology
public import TopologyByExample.Spaces.UltrafilterRudinDowker
public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.KCSquare
import TopologyByExample.Theorems.Subspaces.CompactTests
import TopologyByExample.Theorems.SparseTwin068

/-!
# Compact subsets of an ultrafilter closed extension

This file was written by Codex (OpenAI's AI model) and Claude (Anthropic's AI model) working
under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.CantorUltrafilter

open UltrafilterClosedExtension CompactTests

/-- Collapse the closed copy to the first added point. -/
private def collapse {R : Type*} (u : Ultrafilter ℕ) :
    UltrafilterClosedExtension R u → UltrafilterTopology u
  | inl _ => (UltrafilterTopology.equivNat u).symm 0
  | inr n => (UltrafilterTopology.equivNat u).symm n

private theorem continuous_collapse {R : Type*} [TopologicalSpace R] {u : Ultrafilter ℕ} :
    Continuous (collapse (R := R) u) := by
  apply continuous_def.mpr
  intro s hs
  rcases s.eq_empty_or_nonempty with rfl | h
  · simp
  refine UltrafilterClosedExtension.isOpen_iff.mpr (Or.inr ⟨?_, ?_⟩)
  · exact (show Continuous (fun _ : R ↦ (UltrafilterTopology.equivNat u).symm 0) from
      continuous_const).isOpen_preimage s hs
  · exact UltrafilterTopology.mem_filter.mp (UltrafilterTopology.mem_filter_of_isOpen hs h)

variable {R : Type*} [TopologicalSpace R] {u : Ultrafilter ℕ}
    {K : Set (UltrafilterClosedExtension R u)}

/-- The trace of a compact subset on the natural numbers is finite. -/
theorem finite_trace (hk : IsCompact K) : (inr ⁻¹' K).Finite := by
  have hm := UltrafilterTopology.anticompactSpace.finite_of_isCompact _
    (hk.image continuous_collapse)
  let e := (UltrafilterTopology.equivNat u).symm
  exact (hm.preimage e.injective.injOn).subset fun n hn ↦ mem_image_of_mem (collapse u) hn

/-- Compactness is tested on the closed copy, with a finite trace outside it. -/
theorem compact_iff : IsCompact K ↔ IsCompact (inl ⁻¹' K) ∧ (inr ⁻¹' K).Finite := by
  constructor
  · exact fun h ↦ ⟨isClosedEmbedding_inl.isCompact_preimage h, finite_trace h⟩
  rintro ⟨hr, hn⟩
  have he : K = inl '' (inl ⁻¹' K) ∪ inr '' (inr ⁻¹' K) := by
    refine Subset.antisymm ?_ (union_subset (image_preimage_subset _ _) (image_preimage_subset _ _))
    rintro (r | n) h
    · exact .inl ⟨r, h, rfl⟩
    exact .inr ⟨n, h, rfl⟩
  rw [he]
  exact (hr.image isClosedEmbedding_inl.continuous).union (hn.image _).isCompact

/-- The cofinal compact families of the original space need only
finitely many natural numbers appended to each member. -/
theorem hemicompact_iff :
    Hemicompact (UltrafilterClosedExtension R u) ↔ Hemicompact R := by
  refine ⟨fun _ ↦ Subspaces.hemicompact (isClosedEmbedding_inl (F := u)), ?_⟩
  rintro ⟨K, hk, hs⟩
  let B (n : ℕ) : Set (UltrafilterClosedExtension R u) :=
    inl '' K n.unpair.1 ∪ inr '' Iic n.unpair.2
  have hb (n : ℕ) : IsCompact (B n) :=
    ((hk _).image isClosedEmbedding_inl.continuous).union ((finite_Iic _).image _).isCompact
  refine ⟨B, hb, fun A ha ↦ ?_⟩
  obtain ⟨i, hi⟩ := hs _ (compact_iff.mp ha).1
  obtain ⟨j, hj⟩ := (finite_trace ha).bddAbove
  refine ⟨Nat.pair i j, ?_⟩
  simp only [B, Nat.unpair_pair]
  rintro (r | n) h
  · exact .inl ⟨r, hi h, rfl⟩
  exact .inr ⟨n, hj h, rfl⟩

/-- The KC-square property is unchanged for a free ultrafilter. -/
theorem kc_square_iff (hu : (u : Filter ℕ) ≤ cofinite) :
    KCSquare (UltrafilterClosedExtension R u) ↔ KCSquare R := by
  refine ⟨fun _ ↦ Subspaces.kcSquare (isClosedEmbedding_inl (F := u)).isEmbedding, fun h ↦ ?_⟩
  have : KCSpace R := kcSpace_of_kcSquare
  have : T1Space R := ⟨fun _ ↦ KCSpace.isClosed_of_isCompact _ isCompact_singleton⟩
  have : T1Space (UltrafilterClosedExtension R u) := t1Space hu
  apply kcSquare_iff_isClosed_diag.mpr
  intro K hk
  obtain ⟨hr, hn⟩ := compact_iff.mp hk
  let e := inl (R := R) (F := u)
  let d := inr (R := R) (F := u)
  have he : Function.diag '' K =
      Prod.map e e '' (Function.diag '' (e ⁻¹' K)) ∪ Function.diag '' (d '' (d ⁻¹' K)) := by
    apply Subset.antisymm
    · rintro _ ⟨(r | n), h, rfl⟩
      · exact .inl ⟨_, ⟨r, h, rfl⟩, rfl⟩
      exact .inr ⟨_, ⟨n, h, rfl⟩, rfl⟩
    rintro _ (⟨_, ⟨r, h, rfl⟩, rfl⟩ | ⟨_, ⟨n, h, rfl⟩, rfl⟩)
    · exact ⟨e r, h, rfl⟩
    exact ⟨d n, h, rfl⟩
  rw [he]
  exact ((isClosedEmbedding_inl.prodMap isClosedEmbedding_inl).isClosedMap _
    (kcSquare_iff_isClosed_diag.mp h _ hr)).union ((hn.image d).image Function.diag).isClosed

end TopologyByExample.CantorUltrafilter
