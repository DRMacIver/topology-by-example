/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaScott.IdealBasis
public import TopologyByExample.Theorems.AlphaProductsNoethJoinLocal
public import TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Local selection in the directed complete model

The only possible point of uncountable character is the top ideal.
A countable set converging to it contains only finitely many proper ideals,
so it suffices to work in the subspace consisting of the top ideal and
the isolated leaves.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology Function

namespace TopologyByExample.Alpha.ScottLadder

open Point

variable {X : Type*} {V : OmegaOne → Set X} {k : Kind}

/-- Every proper ideal has a countable neighbourhood base. -/
theorem countable_node (V : OmegaOne → Set X) {I : Order.Ideal Stage} (h : I ≠ ⊤) :
    (𝓝 (node I : Point V)).IsCountablyGenerated := by
  have : Countable I := (Stage.countable h).to_subtype
  have hb : (𝓝 (node I : Point V)).HasBasis (fun _ : I ↦ True)
      (fun a ↦ cone V a.val) := by
    refine ⟨fun {U} ↦ ⟨fun hu ↦ ?_, ?_⟩⟩
    · obtain ⟨W, hw, ho, hp⟩ := mem_nhds_iff.mp hu
      obtain ⟨a, ha, hs⟩ := ho I hp
      exact ⟨⟨a, ha⟩, trivial, hs.trans hw⟩
    rintro ⟨a, -, hs⟩
    exact mem_of_superset ((isOpen_cone V _).mem_nhds a.property) hs
  exact hb.isCountablyGenerated

/-- Remove all proper ideals. -/
def remainder (V : OmegaOne → Set X) : Set (Point V) :=
  insert (apex V) (range leaf)

/-- The top ideal in the remaining subspace. -/
def tip (V : OmegaOne → Set X) : remainder V := ⟨apex V, Or.inl rfl⟩

/-- The isolated copy in that subspace. -/
def copy (V : OmegaOne → Set X) (y : X) : remainder V :=
  ⟨leaf y, Or.inr (mem_range_self _)⟩

/-- The leaf map remains injective in the subspace. -/
theorem copy_injective (V : OmegaOne → Set X) : Injective (copy V) :=
  fun _ _ he ↦ leaf.inj (congrArg Subtype.val he)

/-- The countably many proper ideals involved miss a common test. -/
theorem few_nodes {S : Set (Point V)} (hs : S.Countable) (hc : Converges (apex V) S) :
    (S \ remainder V).Finite := by
  let B := {I | node I ∈ S ∧ I ≠ ⊤}
  have hi : Injective (node : Order.Ideal Stage → Point V) := fun _ _ he ↦ node.inj he
  have hb : B.Countable := (hs.preimage hi).mono (fun _ hp ↦ hp.1)
  have hu : (⋃ I ∈ B, Stage.pool I).Countable :=
    hb.biUnion fun _ hh ↦ Stage.pool_countable hh.2
  obtain ⟨i, hi⟩ := ne_univ_iff_exists_notMem _ |>.mp
    (show (⋃ I ∈ B, Stage.pool I) ≠ univ from fun h ↦ not_countable_univ (h ▸ hu))
  let a := Stage.single i
  refine (hc _ ((isOpen_cone V a).mem_nhds (apex_mem V a))).subset ?_
  rintro (I | y) ⟨hp, hn⟩
  · refine ⟨hp, fun he ↦ hi (mem_iUnion₂.mpr ⟨I, ⟨hp, ?_⟩, ?_⟩)⟩
    · exact fun h ↦ hn (Or.inl (congrArg node h))
    exact Stage.labels_subset_pool (show a ∈ I from he) rfl
  exact (hn (Or.inr (mem_range_self y))).elim

variable [TopologicalSpace X] {x : X}

/-- A neighbourhood basis indexed by ω₁ transfers convergence of sets
exactly along the injection onto the leaves. -/
theorem converges_copy (h : (𝓝 x).HasBasis (fun _ : OmegaOne ↦ True) V)
    (A : Set (remainder V)) : Converges (tip V) A ↔ Converges x (copy V ⁻¹' A) := by
  constructor
  · intro hc U hu
    obtain ⟨i, -, hi⟩ := h.mem_iff.mp hu
    let a := Stage.single i
    have hm : Subtype.val ⁻¹' cone V a ∈ 𝓝 (tip V) :=
      ((isOpen_cone V a).preimage continuous_subtypeVal).mem_nhds (apex_mem V a)
    exact ((hc _ hm).preimage (copy_injective V).injOn).subset
      (fun _ hh ↦ ⟨hh.1, fun he ↦ hh.2 (hi (he i rfl))⟩)
  intro hc U hu
  rw [IsEmbedding.subtypeVal.isInducing.nhds_eq_comap] at hu
  obtain ⟨W, hw, hw'⟩ := mem_comap.mp hu
  obtain ⟨O, he, ho, hp⟩ := mem_nhds_iff.mp hw
  obtain ⟨a, -, ha⟩ := ho ⊤ hp
  have hm : (⋂ i ∈ a.labels, V i) ∈ 𝓝 x :=
    (biInter_mem a.finite).mpr (fun i _ ↦ h.mem_of_mem (i := i) trivial)
  refine ((hc _ hm).image (copy V)).subset ?_
  rintro ⟨q, hq⟩ ⟨hp', hn⟩
  rcases hq with rfl | ⟨y, rfl⟩
  · exact (hn (hw' (he hp))).elim
  exact ⟨y, ⟨hp', fun hh ↦ hn (hw' (he (ha (mem_iInter₂.mp hh))))⟩, rfl⟩

/-- All five selection conditions at `x` hold exactly when the corresponding
global properties hold on the subspace without the proper ideals. -/
theorem remainder_iff (h : (𝓝 x).HasBasis (fun _ : OmegaOne ↦ True) V) :
    Space k (remainder V) ↔ Selects k x := by
  have ht : Selects k (tip V) ↔ Selects k x :=
    selects_iff (copy_injective V) (converges_copy h)
  refine ⟨fun hc ↦ ht.mp (hc.out _), fun hc ↦ ⟨?_⟩⟩
  rintro ⟨q, hq⟩
  rcases hq with rfl | ⟨y, rfl⟩
  · exact ht.mpr hc
  have hi : IsOpen ({copy V y} : Set (remainder V)) := by
    have eq : ({copy V y} : Set (remainder V)) = Subtype.val ⁻¹' {leaf y} :=
      Set.ext fun _ ↦ Subtype.ext_iff
    rw [eq]
    exact (isOpen_leaf V y).preimage continuous_subtypeVal
  apply selects_of_countable
  change (𝓝 (copy V y)).IsCountablyGenerated
  rw [(isOpen_singleton_iff_nhds_eq_pure _).mp hi]
  exact isCountablyGenerated_pure _

/-- The ideal model simultaneously realises all five local α-properties
as global ones, given a neighbourhood basis indexed by ω₁. -/
theorem space_iff_selects (h : (𝓝 x).HasBasis (fun _ : OmegaOne ↦ True) V) :
    Space k (Point V) ↔ Selects k x := by
  rw [← remainder_iff h]
  refine ⟨fun _ ↦ of_embedding IsEmbedding.subtypeVal, fun hk ↦ ⟨?_⟩⟩
  rintro (I | y)
  · by_cases hi : I = ⊤
    · subst I
      intro s hs hd
      refine of_embedding_at IsEmbedding.subtypeVal hk (tip V) s hs hd (fun n ↦ ?_)
      exact (few_nodes (hs n).1 (hs n).2.2).subset fun p hp ↦
        ⟨hp.1, fun he ↦ hp.2 ⟨⟨p, he⟩, rfl⟩⟩
    exact selects_of_countable (countable_node V hi)
  apply selects_of_countable
  rw [(isOpen_singleton_iff_nhds_eq_pure _).mp (isOpen_leaf V y)]
  exact isCountablyGenerated_pure _

end TopologyByExample.Alpha.ScottLadder
