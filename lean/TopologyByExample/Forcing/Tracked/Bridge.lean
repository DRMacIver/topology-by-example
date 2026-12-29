/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Separation.GDelta
public import TopologyByExample.Forcing.Tracked.Witness
import Mathlib.Topology.Clopen
import TopologyByExample.Forcing.Principles.Coding

/-!
# A perfectly normal countably compact space with a missing limit point

Take the traces of the prescribed basic sets. Each closed set has complement a
countable union of clopen sets. A disjoint closed set is countably compact, so
finitely many of those clopen sets separate the two. If the whole space were
compact, the basic neighbourhoods of the omitted point would have a common
point in the space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked

open TransitiveModel

open Set Filter Topology TopologicalSpace

variable {K X B p : ZFSet.{0}} {α : Type}

private def presentation (X : ZFSet.{0}) : UniverseCode (Shrink.{0} X) X where
  enc x := ((equivShrink X).symm x).val
  inj := Subtype.val_injective.comp (equivShrink X).symm.injective
  mem_iff x := ⟨fun hx ↦ ⟨equivShrink X ⟨x, hx⟩, by simp⟩,
    fun ⟨y, h⟩ ↦ h ▸ ((equivShrink X).symm y).property⟩

private def traceSets (c : UniverseCode α X) (B : ZFSet.{0}) : Set (Set α) :=
  {U | ∃ b ∈ B, c.preim b = U}

private theorem basis (c : UniverseCode α X) (hX : X ⊆ K) (hb : ClopenBasis K B) :
    @IsTopologicalBasis α (generateFrom (traceSets c B)) (traceSets c B) := by
  let := generateFrom (traceSets c B)
  refine ⟨?_, eq_univ_of_forall ?_, rfl⟩
  · rintro _ ⟨b, hb', rfl⟩ _ ⟨d, hd, rfl⟩ x ⟨hxb, hxd⟩
    obtain ⟨a, ha, hxa, hs⟩ := hb.2.1 b hb' d hd _ hxb hxd
    exact ⟨_, ⟨a, ha, rfl⟩, hxa, fun _ hy ↦ ZFSet.mem_inter.mp (hs hy)⟩
  · intro x
    obtain ⟨b, hb, hx⟩ := hb.1 _ (hX (c.mem x))
    exact mem_sUnion.mpr ⟨_, ⟨b, hb, rfl⟩, hx⟩

section

variable [TopologicalSpace α] {c : UniverseCode α X}
  (ht : IsTopologicalBasis (traceSets c B))

include ht

private theorem clopen (hX : X ⊆ K) (hb : ClopenBasis K B) (b) (h : b ∈ B) :
    IsClopen (c.preim b) := by
  refine ⟨isOpen_compl_iff.mp (ht.isOpen_iff.mpr ?_), ht.isOpen ⟨b, h, rfl⟩⟩
  intro x hx
  obtain ⟨d, hd, hxd, hs⟩ := hb.2.2 b h _ (hX (c.mem x)) hx
  exact ⟨_, ⟨d, hd, rfl⟩, hxd, fun _ hy ↦ hs _ hy⟩

private theorem countablyCompact (hc : Clusters univ X B) : CountablyCompactSpace α := by
  refine ⟨IsCountablyCompact.of_seq_clusterPt fun f _ ↦ ?_⟩
  obtain ⟨x, hx, h⟩ := hc _ (mem_univ _) (UniverseCode.nat.isFunc_graph c f)
  obtain ⟨a, rfl⟩ := (c.mem_iff x).mp hx
  refine ⟨a, mem_univ _, mapClusterPt_iff_frequently.mpr fun U hU ↦ ?_⟩
  obtain ⟨_, ⟨b, hb, rfl⟩, hab, hs⟩ := ht.mem_nhds_iff.mp hU
  refine frequently_atTop.mpr fun n ↦ ?_
  obtain ⟨m, hm, hnm, hfm⟩ := h b hb hab _ (zfNat_mem_omega n)
  obtain ⟨k, rfl⟩ := (UniverseCode.nat.mem_iff m).mp hm
  rw [UniverseCode.nat.apply_graph] at hfm
  exact ⟨k, (zfNat_mem_iff.mp hnm).le, hs hfm⟩

private theorem cover (hz : CountableComplements univ X B)
    {F : Set α} (hf : IsClosed F) :
    ∃ C : ZFSet.{0}, C ⊆ B ∧ Countable C ∧ Fᶜ = ⋃ b : C, c.preim b.val := by
  obtain ⟨C, _, hC, hc, he⟩ := hz _ (mem_univ _) (c.subsetCode_subset F)
  have hi : Countable (Shrink.{0} C) := by
    rw [← Cardinal.mk_le_aleph0_iff, ← (presentation C).card_eq]
    exact isCountableIn_univ_iff.mp hc
  refine ⟨C, hC, Countable.of_equiv _ (equivShrink.{0} C).symm, Set.ext fun x ↦ ?_⟩
  rw [mem_iUnion]
  have hm := he _ (c.mem x)
  constructor
  · intro hx
    obtain ⟨_, ⟨b, hb, rfl⟩, hxb, hs⟩ := ht.isOpen_iff.mp hf.isOpen_compl x hx
    obtain ⟨a, ha, hxa⟩ := hm.mp fun h ↦ by
      obtain ⟨y, hy, hyb⟩ := h b hb hxb
      obtain ⟨z, hz, rfl⟩ := c.mem_subsetCode.mp hy
      exact hs hyb hz
    exact ⟨⟨a, ha⟩, hxa⟩
  · rintro ⟨b, hxb⟩ hx
    exact hm.mpr ⟨b.val, b.property, hxb⟩ fun _ _ h ↦ ⟨_, c.enc_mem.mpr hx, h⟩

private theorem perfect [CountablyCompactSpace α]
    (hX : X ⊆ K) (hb : ClopenBasis K B) (hz : CountableComplements univ X B) :
    PerfectlyNormalSpace α := by
  refine { normal := fun F G hf hg hfg ↦ ?_, closed_gdelta := fun F hf ↦ ?_ }
  · obtain ⟨C, hC, hc, he⟩ := cover ht hz hf
    let U (b : C) := c.preim b.val
    have hu (b : C) : IsClopen (U b) := clopen ht hX hb _ (hC b.property)
    obtain ⟨s, hs⟩ := hg.isCountablyCompact.elim_finite_subcover (fun b ↦ (hu b).2)
      (he ▸ hfg.subset_compl_left)
    have h := isClopen_biUnion_finset (s := s) fun b _ ↦ hu b
    refine ⟨_, _, h.1.isOpen_compl, h.2, ?_, hs, disjoint_compl_left⟩
    intro x hx hx'
    obtain ⟨b, _, hxb⟩ := mem_iUnion₂.mp hx'
    have : x ∈ Fᶜ := by rw [he]; exact mem_iUnion.mpr ⟨b, hxb⟩
    exact this hx
  · obtain ⟨C, hC, hc, he⟩ := cover ht hz hf
    rw [← compl_compl F, he, compl_iUnion]
    exact IsGδ.iInter_of_isOpen fun b ↦ (clopen ht hX hb _ (hC b.property)).1.isOpen_compl

private theorem noncompact (hb : ClopenBasis K B) (hX : X ⊆ K) (hp : p ∈ K)
    (hom : OmittedPoint X B p) : ¬CompactSpace α := by
  intro h
  let I := {b : ZFSet.{0} // b ∈ B ∧ p ∈ b}
  obtain ⟨a, ha, hpa⟩ := hb.1 p hp
  have : Nonempty I := ⟨⟨a, ha, hpa⟩⟩
  let U (b : I) := c.preim b.val
  have hu (b : I) : IsClosed (U b) := (clopen ht hX hb _ b.property.1).1
  have hn (b : I) : (U b).Nonempty := by
    obtain ⟨x, hx, hxb⟩ := hom.1 _ b.property.1 b.property.2
    obtain ⟨y, rfl⟩ := (c.mem_iff _).mp hx
    exact ⟨y, hxb⟩
  have hd : Directed (· ⊇ ·) U := by
    intro b d
    obtain ⟨e, he, hpe, hs⟩ := hb.2.1 _ b.property.1 _ d.property.1 _ b.property.2 d.property.2
    exact ⟨⟨e, he, hpe⟩, fun _ hy ↦ (ZFSet.mem_inter.mp (hs hy)).1,
      fun _ hy ↦ (ZFSet.mem_inter.mp (hs hy)).2⟩
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    U hd hn (fun b ↦ (hu b).isCompact) hu
  obtain ⟨b, hB, hpb, hxb⟩ := hom.2 _ (c.mem x)
  exact hxb (mem_iInter.mp hx ⟨b, hB, hpb⟩)

end

/-- A clopen basis witness gives a perfectly normal countably compact noncompact space. -/
public theorem NoncompactIn.exists_space (h : NoncompactIn (univ : Set ZFSet.{0})) :
    ∃ (X : Type) (_ : TopologicalSpace X),
      PerfectlyNormalSpace X ∧ CountablyCompactSpace X ∧ ¬CompactSpace X := by
  obtain ⟨K, _, X, _, B, _, hX, hb, ⟨p, hp, hom⟩, hc, hz⟩ := h
  let c := presentation X
  let := generateFrom (traceSets c B)
  have ht := basis c hX hb
  have hcc := countablyCompact ht hc
  exact ⟨_, _, perfect ht hX hb hz, hcc, noncompact ht hb hX hp hom⟩

end TopologyByExample.Forcing.Tracked
