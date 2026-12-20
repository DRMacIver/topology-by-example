/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactHausdorffBatch8QSetCompacta
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.TinyBundle027

/-!
# Centres over a Q-set

Add a closed discrete set of centres to an uncountable second countable space, making
each centre specialise from its corresponding point. For a particular open cover every
open refinement has finite order at only countably many points of the original space.
When the original space is a Q-set, decreasing closed sets admit open envelopes giving
countable metacompactness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set TopologicalSpace

namespace TopologyByExample.QSetCentres

open MrowkaQSetConstruction

/-- A subspace of Cantor space of cardinality ℵ₁. -/
abbrev Q := ↥cantorQ

/-- One base point and one centre for each element of the index space. -/
inductive Space
  /-- A point of the open copy. -/
  | base (i : Q)
  /-- The corresponding centre. -/
  | centre (i : Q)

open Space

/-- The two copies are disjoint and the index set is nonempty. -/
instance : Nontrivial Space := by
  obtain ⟨i, hi⟩ := nonempty_of_not_subset (s := cantorQ) (t := ∅)
    (fun h ↦ cantorQ_uncountable (countable_empty.mono h))
  exact ⟨base ⟨i, hi.1⟩, centre ⟨i, hi.1⟩, by nofun⟩

/-- The trace on the base must be open and must contain the indices of all included centres. -/
instance : TopologicalSpace Space where
  IsOpen U := IsOpen (base ⁻¹' U) ∧ ∀ i, centre i ∈ U → base i ∈ U
  isOpen_univ := ⟨isOpen_univ, fun _ _ ↦ trivial⟩
  isOpen_inter U V hu hv := ⟨hu.1.inter hv.1, fun i hi ↦ ⟨hu.2 i hi.1, hv.2 i hi.2⟩⟩
  isOpen_sUnion S hs := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hs U hu).1
    · rintro i ⟨U, hu, hi⟩
      exact mem_sUnion_of_mem ((hs U hu).2 i hi) hu

/-- Forget which copy a point belongs to. -/
def proj : Space → Q
  | base i | centre i => i

private def wing (i : Q) : Set Space := {x | match x with
  | base _ => True
  | centre j => j = i}

private theorem wing_open (i : Q) : IsOpen (wing i) := ⟨isOpen_univ, fun _ _ ↦ trivial⟩

private theorem wing_self (x : Space) : x ∈ wing (proj x) := by
  cases x
  · trivial
  · rfl

/-- The centre singletons are locally finite, and the open copy has a countable basis. -/
theorem network : SigmaLocallyFiniteNetwork Space := by
  obtain ⟨B, hB⟩ := exists_seq_basis Q
  let L : ℕ → Set (Set Space)
    | 0 => range (fun i ↦ {centre i})
    | n + 1 => {base '' B n}
  refine ⟨L, ?_, ?_⟩
  · rintro (i | i) U ho hi
    · obtain ⟨_, ⟨n, rfl⟩, hn, hs⟩ := hB.exists_subset_of_mem_open hi ho.1
      exact ⟨_, mem_iUnion.mpr ⟨n + 1, rfl⟩, mem_image_of_mem _ hn, image_subset_iff.mpr hs⟩
    · exact ⟨_, mem_iUnion.mpr ⟨0, mem_range_self i⟩, rfl, singleton_subset_iff.mpr hi⟩
  · rintro (_ | n)
    · intro x
      refine ⟨wing (proj x), (wing_open _).mem_nhds (wing_self x), ?_⟩
      have he (b : L 0) (hb : (b.val ∩ wing (proj x)).Nonempty) :
          b.val = {centre (proj x)} := by
        obtain ⟨i, hi⟩ := b.property
        rw [← hi, singleton_inter_nonempty] at hb
        exact hi.symm.trans (congrArg (fun j ↦ ({centre j} : Set Space)) hb)
      exact Set.Subsingleton.finite fun b hb c hc ↦ Subtype.ext ((he b hb).trans (he c hc).symm)
    · have : Finite (L (n + 1)) := (finite_singleton (base '' B n)).to_subtype
      exact locallyFinite_of_finite _

private theorem gdelta (hMA : SetTheory.MartinsAxiomSigmaCentredFull)
    (hCH : Cardinal.continuum.{0} ≠ Cardinal.aleph 1) (T : Set Q) :
    ∃ G : ℕ → Set Q, (∀ m, IsOpen (G m)) ∧ T = ⋂ m, G m := by
  obtain ⟨G, hG, he⟩ := exists_gDelta_cantor_of_maSigmaCentred_not_ch hMA hCH
    cantorQ_card.le (show Subtype.val '' T ⊆ cantorQ from by rintro _ ⟨i, _, rfl⟩; exact i.property)
  refine ⟨fun m ↦ Subtype.val ⁻¹' G m, fun m ↦ (hG m).preimage continuous_subtypeVal, ?_⟩
  ext i
  rw [← Subtype.val_injective.mem_set_image, he, mem_inter_iff, and_iff_right i.property]
  simp only [mem_iInter, mem_preimage]

/-- Every decreasing sequence of closed sets with empty intersection admits open supersets
with empty intersection by writing the projected sets as relative Gδ sets. -/
theorem countablyMetacompact (hMA : SetTheory.MartinsAxiomSigmaCentredFull)
    (hCH : Cardinal.continuum.{0} ≠ Cardinal.aleph 1) : CountablyMetacompactSpace Space := by
  apply countablyMetacompactSpace_of_open_envelopes
  intro F hc ha he
  choose G ho hg using fun n ↦ gdelta hMA hCH (centre ⁻¹' F n)
  refine ⟨fun k ↦ proj ⁻¹' G k.unpair.1 k.unpair.2,
    fun k ↦ ⟨ho _ _, fun _ h ↦ h⟩, ?_, ?_⟩
  · intro k x hx
    have h : centre (proj x) ∈ F k := by
      cases x with
      | centre => exact hx
      | base i => exact by_contra fun h ↦ (hc k).isOpen_compl.2 i h hx
    have hm : proj x ∈ centre ⁻¹' F k.unpair.1 := ha (Nat.unpair_left_le k) h
    rw [hg] at hm
    exact mem_iInter.mp hm _
  · apply eq_empty_of_forall_notMem
    intro x hx
    have h : centre (proj x) ∈ ⋂ n, F n := by
      refine mem_iInter.mpr fun n ↦ ?_
      change proj x ∈ centre ⁻¹' F n
      rw [hg]
      refine mem_iInter.mpr fun m ↦ ?_
      simpa only [Nat.unpair_pair, mem_preimage] using mem_iInter.mp hx (Nat.pair n m)
    rw [he] at h
    exact h

private theorem countable_finite_order {V : Set (Set Space)}
    (hV : OpenRefinement (range wing) V) :
    {i : Q | {v ∈ V | base i ∈ v}.Finite}.Countable := by
  choose W hw hi using fun i ↦ Refinements.member hV.cover (centre i)
  have hinj : Function.Injective W := by
    intro i j he
    obtain ⟨_, ⟨t, rfl⟩, hs⟩ := hV.refines _ (hw i)
    exact (show i = t from hs (hi i)).trans
      (show j = t from hs (he.symm ▸ hi j : centre j ∈ W i)).symm
  obtain ⟨B, hB⟩ := exists_seq_basis Q
  have h (i : Q) : ∃ n, i ∈ B n ∧ B n ⊆ base ⁻¹' W i := by
    have ho := hV.isOpen _ (hw i)
    obtain ⟨_, ⟨n, rfl⟩, hn, hs⟩ := hB.exists_subset_of_mem_open (ho.2 i (hi i)) ho.1
    exact ⟨n, hn, hs⟩
  choose k hk hs using h
  let T (n : ℕ) := {i : Q | k i = n ∧ {v ∈ V | base i ∈ v}.Finite}
  have ht (n : ℕ) : (T n).Finite := by
    rcases (T n).eq_empty_or_nonempty with he | ⟨i, hi⟩
    · exact he ▸ finite_empty
    apply (hi.2.preimage hinj.injOn).subset
    intro j hj
    refine ⟨hw j, hs j ?_⟩
    rw [hj.1, ← hi.1]
    exact hk i
  exact (countable_iUnion fun n ↦ (ht n).countable).mono fun i h ↦
    (show i ∈ ⋃ n, T n from mem_iUnion.mpr ⟨k i, rfl, h⟩)

/-- No sequence of refinements of the cover separating centres attains finite order
at every base point. -/
theorem not_submetacompact : ¬SubmetacompactSpace Space := by
  intro h
  have hc : ⋃₀ range wing = univ := eq_univ_of_forall fun x ↦
    mem_sUnion_of_mem (wing_self x) (mem_range_self _)
  obtain ⟨V, hV, hf⟩ := h.refineCover (range wing) (forall_mem_range.mpr wing_open) hc
  apply cantorQ_uncountable
  apply countable_coe_iff.mp
  apply countable_univ_iff.mp
  exact (countable_iUnion fun n ↦ countable_finite_order (hV n)).mono fun i _ ↦
    mem_iUnion.mpr (hf (base i))

end TopologyByExample.QSetCentres
