/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import Mathlib.Topology.Compactness.CompactlyCoherentSpace
public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.FilteredCompactSequences
import TopologyByExample.Theorems.OrdinalCardinalities
import all TopologyByExample.Theorems.CompactRemainders

/-!
# Pseudoradiality in compactly coherent KC spaces of size ℵ₁

The recursion adapts the argument of `CompactRemainders.compact_of_separated`.
A cover of a radially closed set with no finite subcover gives an increasing family of
open sets leaving uncovered remainders. A point where the family cannot be extended
would be the limit of a transfinite sequence escaping the cover.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter

namespace TopologyByExample.CompactRemainders

variable {X : Type*} [TopologicalSpace X] {H : Set X} {U : OmegaOne → Set X}

/-- At a stage where no neighbourhood can be adjoined, points escaping the increasing
initial segments of the cover converge to the point in question. -/
private theorem extend_cover (hc : IsCountablyCompact H) (hr : RadialMore.ChainClosed H)
    (ho : ∀ i, IsOpen (U i)) (hcov : H ⊆ ⋃ i, U i) (x : X)
    {W : Set X} (hw : Bad H U W) : ∃ V, Bad H U V ∧ W ⊆ V ∧ x ∈ V := by
  classical
  have escape (a : OmegaOne) : ∃ y ∈ H, y ∉ W ∧ ∀ b ≤ a, y ∉ U b := by
    by_contra! h
    have : Countable (Iic a) := OmegaOne.countable_Iic a
    let V (b : Iic a) := W ∪ U b
    have hv : H ⊆ ⋃ b, V b := by
      intro y hy
      by_cases hW : y ∈ W
      · exact mem_iUnion.mpr ⟨⟨a, mem_Iic.mpr le_rfl⟩, .inl hW⟩
      obtain ⟨b, hb, hyb⟩ := h y hy hW
      exact mem_iUnion.mpr ⟨⟨b, hb⟩, .inr hyb⟩
    obtain ⟨s, hs⟩ := hc.elim_finite_subcover (U := V) (fun b ↦ hw.1.union (ho b)) hv
    apply hw.2 (s.image Subtype.val)
    intro y hy
    obtain ⟨b, hb, hby⟩ := mem_iUnion₂.mp (hs hy)
    exact hby.imp_right fun h' ↦ mem_iUnion₂.mpr ⟨_, Finset.mem_image_of_mem _ hb, h'⟩
  choose y hy hw' hu using escape
  by_contra h
  have ht : Tendsto y atTop (𝓝 x) := by
    refine tendsto_nhds.mpr fun V hv hx ↦ ?_
    have hfin : ∃ s : Finset OmegaOne, H ⊆ (W ∪ V) ∪ ⋃ i ∈ s, U i := by
      by_contra! hn
      exact h ⟨_, ⟨hw.1.union hv, hn⟩, subset_union_left, .inr hx⟩
    obtain ⟨s, hs⟩ := hfin
    obtain ⟨b, hb⟩ := s.finite_toSet.bddAbove
    filter_upwards [eventually_ge_atTop b] with a ha
    rcases hs (hy a) with (hW | hV) | hU
    · exact (hw' a hW).elim
    · exact hV
    obtain ⟨i, hi, hi'⟩ := mem_iUnion₂.mp hU
    exact (hu a i ((hb hi).trans ha) hi').elim
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (hr.mem hy ht))
  obtain ⟨j, hj, hj'⟩ := (ht.eventually ((ho i).eventually_mem hi) |>.and
    (eventually_ge_atTop i)).exists
  exact hu j i hj' hj

private theorem compact_of_chainClosed (e : OmegaOne ≃ X) (hc : IsCountablyCompact H)
    (hr : RadialMore.ChainClosed H) {K : Set X} (hk : IsCompact K) (hs : H ⊆ K) :
    IsCompact H := by
  classical
  refine isCompact_iff_finite_subcover.mpr fun {ι} G ho hg ↦ ?_
  by_contra hn
  have : Nonempty ι := by
    by_contra! h
    exact hn ⟨∅, fun _ hx ↦ (mem_iUnion.mp (hg hx)).elim fun i _ ↦ isEmptyElim i⟩
  choose! p hp using fun a (ha : e a ∈ H) ↦ mem_iUnion.mp (hg ha)
  let U (a : OmegaOne) := G (p a)
  have hU (a) : IsOpen (U a) := ho _
  have hcov : H ⊆ ⋃ a, U a := by
    intro x hx
    obtain ⟨a, rfl⟩ := e.surjective x
    exact mem_iUnion.mpr ⟨a, hp a hx⟩
  have he : Bad H U ∅ := by
    refine ⟨isOpen_empty, fun s h ↦ hn ⟨s.image p, fun x hx ↦ ?_⟩⟩
    obtain ⟨a, ha, hau⟩ := mem_iUnion₂.mp ((h hx).resolve_left (notMem_empty _))
    exact mem_iUnion₂.mpr ⟨p a, Finset.mem_image_of_mem _ ha, hau⟩
  choose! f hf hs' hx using fun a W hw ↦ extend_cover hc hr hU hcov (e a) (W := W) hw
  let V : OmegaOne → Set X := (wellFounded_lt (α := OmegaOne)).fix
    (fun a rec ↦ f a (⋃ b, ⋃ h : b < a, rec b h))
  have hV (a : OmegaOne) : V a = f a (⋃ b < a, V b) := WellFounded.fix_eq _ _ _
  have step (a) : Bad H U (V a) ∧ (∀ b < a, V b ⊆ V a) ∧ e a ∈ V a := by
    induction a using WellFounded.induction (wellFounded_lt (α := OmegaOne)) with
    | h a ih =>
      have hw := combine hc hU he (a := a) (V := V) (fun b hb ↦ (ih b hb).1)
        (fun b hb ↦ (ih b hb).2.1)
      rw [hV a]
      exact ⟨hf a _ hw, fun b hb y hy ↦ hs' a _ hw (mem_iUnion₂.mpr ⟨b, hb, hy⟩), hx a _ hw⟩
  have mono : Monotone V := monotone_iff_forall_lt.mpr fun _ b hab ↦ (step b).2.1 _ hab
  obtain ⟨a, ha⟩ := hk.elim_directed_cover V (fun a ↦ (step a).1.1) (by
    intro x _
    obtain ⟨b, rfl⟩ := e.surjective x
    exact mem_iUnion.mpr ⟨b, (step b).2.2⟩) mono.directed_le
  exact (step a).1.2 ∅ ((hs.trans ha).trans subset_union_left)

/-- Every compactly coherent KC space of cardinality ℵ₁ is pseudoradial. -/
theorem pseudo_of_kc [CompactlyCoherentSpace X] [KCSpace X]
    (hsize : Cardinal.mk X = Cardinal.aleph 1) : RadialMore.Pseudo X := by
  obtain ⟨e⟩ : Nonempty (OmegaOne ≃ X) := Cardinal.lift_mk_eq'.mp (by
    rw [OrdinalCardinalities.omegaOne, hsize, Cardinal.lift_aleph, Cardinal.lift_aleph,
      Ordinal.lift_one, Ordinal.lift_one])
  refine ⟨fun A ha ↦ (CompactlyCoherentSpace.isClosed_iff A).mpr fun K hk ↦ ?_⟩
  have hc := KCSpace.isClosed_of_isCompact K hk
  have hr : RadialMore.ChainClosed (K ∩ A) := by
    intro S _ _ _ hs x ht
    exact ⟨hc.mem_of_tendsto ht (Eventually.of_forall fun i ↦ (hs i.property).1),
      ha.mem (fun i ↦ (hs i.property).2) ht⟩
  have hseq : IsSeqCompact (K ∩ A) := by
    intro u hu
    obtain ⟨x, -, φ, hφ, ht⟩ :=
      seqCompact_of_alephOne hsize K hk (x := u) (fun i ↦ (hu i).1)
    exact ⟨x, hr.mem (fun i ↦ hu (φ i)) ht, φ, hφ, ht⟩
  have h := KCSpace.isClosed_of_isCompact _ (compact_of_chainClosed e
    hseq.isCountablyCompact hr hk inter_subset_left)
  simpa using h.preimage (continuous_subtypeVal (p := (· ∈ K)))

end TopologyByExample.CompactRemainders
