/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosureIntersections
public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Spaces.BaireSpace

/-!
# Baire space with isolated points over pairs

Attach one isolated point to each pair consisting of the zero sequence and
a term of a fixed dense sequence in Baire space. Allow an indiscrete fibre
over each original point. The isolated points are dense, and every
neighbourhood over the zero sequence contains all of them.

Singleton fibres give the T-half property. With two-point fibres every
nonempty subset has a limit point. Both spaces are second countable,
metacompact and superconnected, and neither is σ-compact.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.BairePairTips

/-- The original Baire space. -/
abbrev Ground := ℕ → ℕ

/-- A point in a fibre over Baire space or an isolated point over a pair. -/
inductive Space (B : Type)
  | base (x : Ground) (b : B)
  | tip (n : ℕ)

open Space

variable {B : Type}

instance : Nontrivial (Space B) :=
  ⟨tip 0, tip 1, fun h ↦ Nat.zero_ne_one (tip.inj h)⟩

/-- Include each fibre over the set together with all tips attached to those fibres. -/
def over (V : Set Ground) : Set (Space B) :=
  {z | match z with
    | base x _ => x ∈ V
    | tip n => 0 ∈ V ∨ denseSeq Ground n ∈ V}

private theorem over_mono {V W : Set Ground} (h : V ⊆ W) :
    (over V : Set (Space B)) ⊆ over W := by
  rintro (⟨x, b⟩ | n) hz
  · exact h hz
  exact Or.imp (fun hy ↦ h hy) (fun hy ↦ h hy) hz

instance : TopologicalSpace (Space B) where
  IsOpen U := ∀ x b, base x b ∈ U → ∃ V : Set Ground, IsOpen V ∧ x ∈ V ∧ over V ⊆ U
  isOpen_univ := fun x _ _ ↦ ⟨univ, isOpen_univ, mem_univ x, subset_univ _⟩
  isOpen_inter U W hu hw := by
    intro x b hx
    obtain ⟨V, hv, hxv, hvs⟩ := hu x b hx.1
    obtain ⟨T, ht, hxt, hts⟩ := hw x b hx.2
    exact ⟨V ∩ T, hv.inter ht, ⟨hxv, hxt⟩,
      subset_inter ((over_mono inter_subset_left).trans hvs)
        ((over_mono inter_subset_right).trans hts)⟩
  isOpen_sUnion S hs := by
    intro x b hx
    obtain ⟨U, hu, hxu⟩ := mem_sUnion.mp hx
    obtain ⟨V, hv, hxv, hsub⟩ := hs U hu x b hxu
    exact ⟨V, hv, hxv, hsub.trans (subset_sUnion_of_mem hu)⟩

theorem isOpen_over {V : Set Ground} (hv : IsOpen V) :
    IsOpen (over V : Set (Space B)) :=
  fun _ _ hx ↦ ⟨V, hv, hx, Subset.rfl⟩

theorem isOpen_tip (n : ℕ) : IsOpen ({tip n} : Set (Space B)) := by
  intro x b h
  cases h

/-- The lifts of a countable base and the isolated singletons give a countable base. -/
instance : SecondCountableTopology (Space B) := by
  obtain ⟨C, hc, -, hb⟩ := exists_countable_basis Ground
  let T (n : ℕ) : Set (Space B) := {tip n}
  refine IsTopologicalBasis.secondCountableTopology ?_
    ((hc.image over).union (countable_range T))
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
  · rintro _ (⟨V, hv, rfl⟩ | ⟨n, rfl⟩)
    · exact isOpen_over (hb.isOpen hv)
    exact isOpen_tip n
  rintro (⟨x, b⟩ | n) U hx hu
  · obtain ⟨V, hv, hxv, hsub⟩ := hu x b hx
    obtain ⟨W, hw, hxw, hs⟩ := hb.exists_subset_of_mem_open hxv hv
    exact ⟨_, Or.inl (mem_image_of_mem _ hw), hxw, (over_mono hs).trans hsub⟩
  exact ⟨_, Or.inr (mem_range_self n), rfl, singleton_subset_iff.mpr hx⟩

/-- Every nonempty open set contains a tip. -/
theorem exists_tip {U : Set (Space B)} (ho : IsOpen U) (hn : U.Nonempty) :
    ∃ n, tip n ∈ U := by
  obtain ⟨⟨x, b⟩ | n, hx⟩ := hn
  · obtain ⟨V, hv, hxv, hs⟩ := ho x b hx
    obtain ⟨n, hn⟩ := (denseRange_denseSeq Ground).exists_mem_open hv ⟨x, hxv⟩
    exact ⟨n, hs (Or.inr hn)⟩
  exact ⟨n, hx⟩

theorem denseIsolated : DenseIsolatedPoints (Space B) := by
  refine DenseIsolatedPoints.iff.mpr fun U ho hn ↦ ?_
  obtain ⟨n, h⟩ := exists_tip ho hn
  exact ⟨_, h, isOpen_tip _⟩

/-- All tips belong to every open neighbourhood of a point over zero. -/
theorem tip_of_zero {U : Set (Space B)} (ho : IsOpen U) {b : B} (hx : base 0 b ∈ U)
    (n : ℕ) : tip n ∈ U := by
  obtain ⟨V, _, hz, hs⟩ := ho _ _ hx
  exact hs (Or.inl hz)

theorem superconnected [Nonempty B] : SuperconnectedSpace (Space B) := by
  refine ⟨fun S _ _ h ↦ ⟨base 0 (Classical.arbitrary B), fun U hu ↦ ?_⟩⟩
  obtain ⟨n, hn⟩ := exists_tip (h U hu).1 (h U hu).2
  exact mem_closure_iff.mpr fun V hv hx ↦ ⟨_, tip_of_zero hv hx n, hn⟩

private theorem finite_over {C : Set (Set Ground)}
    (hf : ∀ x : Ground, {V : C | x ∈ V.val}.Finite) (z : Space B) :
    {V ∈ C | z ∈ over V}.Finite := by
  have h (x : Ground) : {V ∈ C | x ∈ V}.Finite :=
    ((hf x).image Subtype.val).subset fun V hv ↦ ⟨⟨V, hv.1⟩, hv.2, rfl⟩
  cases z with
  | base x _ => exact h x
  | tip n =>
    refine ((h 0).union (h (denseSeq Ground n))).subset fun V hv ↦ ?_
    exact Or.imp (fun hz ↦ ⟨hv.1, hz⟩) (fun hz ↦ ⟨hv.1, hz⟩) hv.2

/-- Lift a point-finite open refinement in Baire space. The sets through a
given tip come from sets through either of its two endpoints. -/
theorem metacompact [Nonempty B] : MetacompactSpace (Space B) := by
  constructor
  intro 𝒰 ho hcov
  let 𝒱 := {V : Set Ground | IsOpen V ∧ ∃ U ∈ 𝒰, over V ⊆ U}
  have hv : ⋃₀ 𝒱 = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    let b := Classical.arbitrary B
    obtain ⟨U, hu, hx⟩ := mem_sUnion.mp (hcov.symm.subset (mem_univ (base x b)))
    obtain ⟨V, hv, hxv, hs⟩ := ho U hu x b hx
    exact mem_sUnion.mpr ⟨V, ⟨hv, U, hu, hs⟩, hxv⟩
  have : ParacompactSpace Ground := paracompactSpace_of_pseudoMetrizableSpace
  obtain ⟨C, hc, he, hf, hr⟩ :=
    MetacompactSpace.pointFinite_refinement 𝒱 (fun _ h ↦ h.1) hv
  let T (n : ℕ) : Set (Space B) := {tip n}
  refine ⟨over '' C ∪ range T, ?_, eq_univ_of_forall ?_, ?_, ?_⟩
  · rintro _ (⟨V, hV, rfl⟩ | ⟨n, rfl⟩)
    · exact isOpen_over (hc V hV)
    exact isOpen_tip n
  · rintro (⟨x, b⟩ | n)
    · obtain ⟨V, hV, hx⟩ := mem_sUnion.mp (he.symm.subset (mem_univ x))
      exact mem_sUnion.mpr ⟨_, Or.inl (mem_image_of_mem _ hV), hx⟩
    exact mem_sUnion.mpr ⟨_, Or.inr (mem_range_self n), rfl⟩
  · intro z
    refine ((((finite_over hf z).image over).insert {z}).preimage
      Subtype.val_injective.injOn).subset ?_
    rintro ⟨_, ⟨V, hv, rfl⟩ | ⟨n, rfl⟩⟩ hz
    · exact Or.inr ⟨V, ⟨hv, hz⟩, rfl⟩
    exact Or.inl (congrArg singleton (show z = tip n from hz).symm)
  rintro _ (⟨V, hv, rfl⟩ | ⟨n, rfl⟩)
  · obtain ⟨W, ⟨_, U, hu, hs⟩, hw⟩ := hr V hv
    exact ⟨U, hu, (over_mono hw).trans hs⟩
  obtain ⟨U, hu, hn⟩ := mem_sUnion.mp (hcov.symm.subset (mem_univ (tip n)))
  exact ⟨U, hu, singleton_subset_iff.mpr hn⟩

/-- The original fibres form a closed set. -/
def fibres : Set (Space B) := (range tip)ᶜ

theorem base_mem_fibres (x : Ground) (b : B) : base x b ∈ fibres := by
  rintro ⟨_, h⟩
  cases h

theorem isClosed_fibres : IsClosed (fibres : Set (Space B)) :=
  isOpen_compl_iff.mp fun x b hx ↦ (hx (base_mem_fibres x b)).elim

/-- Project the closed set of fibres to Baire space. -/
def project : ↥(fibres : Set (Space B)) → Ground
  | ⟨base x _, _⟩ => x
  | ⟨tip n, h⟩ => (h (mem_range_self n)).elim

theorem continuous_project : Continuous (project (B := B)) := by
  refine continuous_def.mpr fun V hv ↦ ?_
  have he : (project (B := B) ⁻¹' V) = Subtype.val ⁻¹' over V := by
    ext z
    rcases z with ⟨⟨x, b⟩ | n, hz⟩
    · exact Iff.rfl
    exact (hz (mem_range_self n)).elim
  rw [he]
  exact (isOpen_over hv).preimage continuous_subtypeVal

theorem project_surjective [Nonempty B] : Function.Surjective (project (B := B)) :=
  fun x ↦ ⟨⟨_, base_mem_fibres x (Classical.arbitrary B)⟩, rfl⟩

/-- A closed set maps onto Baire space, ruling out σ-compactness. -/
theorem not_sigmaCompact [Nonempty B] : ¬ SigmaCompactSpace (Space B) := by
  intro h
  have := (isClosed_fibres (B := B)).sigmaCompactSpace
  apply BaireSpace.not_sigmaCompactSpace
  apply isSigmaCompact_univ_iff.mp
  rw [← (project_surjective (B := B)).range_eq]
  exact isSigmaCompact_range continuous_project

/-- In the single-fibre case all original points are closed and the tips are open. -/
theorem tHalf : THalfSpace (Space Unit) := by
  rintro (⟨x, _⟩ | n)
  · right
    apply isOpen_compl_iff.mp
    intro y b hy
    refine ⟨{x}ᶜ, isClosed_singleton.isOpen_compl, fun he ↦ hy ?_, ?_⟩
    · exact congrArg (fun z ↦ base z b) (show y = x from he)
    rintro _ hz rfl
    exact hz rfl
  exact Or.inl (isOpen_tip n)

private theorem other_point (z : Space Bool) :
    ∃ w, z ≠ w ∧ ∀ U : Set (Space Bool), IsOpen U → w ∈ U → z ∈ U := by
  cases z with
  | base x b =>
    refine ⟨base x (!b), by cases b <;> simp, fun U ho hx ↦ ?_⟩
    obtain ⟨V, _, hxv, hs⟩ := ho _ _ hx
    exact hs hxv
  | tip n => exact ⟨base 0 false, by simp, fun _ ho hx ↦ tip_of_zero ho hx n⟩

/-- In the doubled space every nonempty set has a limit point. -/
theorem exists_accPt {S : Set (Space Bool)} (hs : S.Nonempty) : ∃ z, AccPt z (𝓟 S) := by
  obtain ⟨z, hz⟩ := hs
  obtain ⟨w, hw, h⟩ := other_point z
  refine ⟨w, accPt_iff_nhds.mpr fun U hu ↦ ?_⟩
  obtain ⟨V, hv, ho, hwv⟩ := mem_nhds_iff.mp hu
  exact ⟨z, ⟨hv (h V ho hwv), hz⟩, hw⟩

theorem limitPointCompact : ∀ S : Set (Space Bool), S.Infinite → ∃ z, AccPt z (𝓟 S) :=
  fun _ hs ↦ exists_accPt hs.nonempty

end TopologyByExample.BairePairTips
