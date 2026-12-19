/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.T2TorsionNonCompactOpenSpace
import all TopologyByExample.Spaces.T2TorsionNonCompactOpenSpace
public import TopologyByExample.Spaces.RigidSlots.Compact
public import TopologyByExample.Theorems.HomeomorphismGroupOperators

/-!
# Metrizability of the torsion example with discontinuous composition

The distinguished point has a countable clopen neighbourhood base.
All other points lie in countably many compact metrizable clopen pieces.
A single rigid connected piece witnesses infinitely many orbits.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.Spaces.T2TorsionNonCompactOpenSpace

open Point

private theorem neighbourhood (n : ℕ) : IsClopen (hood n) :=
  ⟨isClosed_hood n, isOpen_hood n⟩

/-- Use the countable apex base together with countable bases of all the pieces. -/
theorem secondCountable : SecondCountableTopology Point := by
  let B (j : ℕ) (c : Fin 3) := (fun U ↦ piece j c '' U) '' countableBasis (RigidSubtree j)
  let A := range hood ∪ ⋃ j, ⋃ c, B j c
  have hA : A.Countable := (countable_range _).union (countable_iUnion fun j ↦
    countable_iUnion fun c ↦ (countable_countableBasis _).image _)
  refine (isTopologicalBasis_of_isOpen_of_nhds (s := A) ?_ ?_).secondCountableTopology hA
  · rintro _ (⟨n, rfl⟩ | h)
    · exact (neighbourhood n).isOpen
    obtain ⟨j, c, V, hv, rfl⟩ := mem_iUnion₂.mp h
    exact (isOpenEmbedding_piece j c).isOpenMap _ ((isBasis_countableBasis _).isOpen hv)
  · rintro (_ | ⟨j, c, x⟩) U hx hu
    · obtain ⟨n, hn⟩ := hu.2 hx
      exact ⟨hood n, Or.inl ⟨n, rfl⟩, trivial, hn⟩
    obtain ⟨V, hv, hm, hs⟩ := (isBasis_countableBasis (RigidSubtree j)).exists_subset_of_mem_open
      (a := x) hx (hu.1 j c)
    exact ⟨_, Or.inr (mem_iUnion₂.mpr ⟨j, c, V, hv, rfl⟩), ⟨x, hm, rfl⟩,
      image_subset_iff.mpr hs⟩

/-- Countable basis and regularity give metrizability. -/
theorem metrizable : MetrizableSpace Point := by
  let := secondCountable
  let := t2Space
  have : RegularSpace Point := by
    apply RegularSpace.of_exists_mem_nhds_isClosed_subset
    intro z U hU
    cases z with
    | apex =>
      obtain ⟨V, hs, ho, ha⟩ := mem_nhds_iff.mp hU
      obtain ⟨n, hn⟩ := ho.2 ha
      exact ⟨_, (neighbourhood n).isOpen.mem_nhds (show apex ∈ hood n from trivial),
        (neighbourhood n).isClosed, hn.trans hs⟩
    | piece j c x =>
      have he := isOpenEmbedding_piece j c
      obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hU
      obtain ⟨K, hk, hm, hs⟩ := exists_compact_subset (ho.preimage he.continuous) hx
      exact ⟨_, he.isOpenMap.image_mem_nhds (mem_interior_iff_mem_nhds.mp hm),
        (hk.image he.continuous).isClosed,
        (image_subset_iff.mpr hs).trans hv⟩
  infer_instance

private theorem fixed {Y : Type} [TopologicalSpace Y] [T2Space Y] {g : RigidSubtree 0 → Y}
    (hg : IsOpenEmbedding g) : ∀ (h : Y ≃ₜ Y) (x : Y), x ∈ range g → h x ∈ range g → h x = x := by
  have hc : IsClopen (range g) := ⟨(isCompact_range hg.continuous).isClosed, hg.isOpen_range⟩
  have hr := isPreconnected_range hg.continuous
  rintro h _ ⟨x, rfl⟩ hx
  have hp := hr.image h h.continuous.continuousOn
  have hc' : IsClopen (h '' range g) :=
    ⟨h.isClosedMap _ hc.isClosed, h.isOpenMap _ hc.isOpen⟩
  have he : h '' range g = range g :=
    Subset.antisymm (hp.subset_isClopen hc ⟨_, ⟨_, mem_range_self x, rfl⟩, hx⟩)
      (hr.subset_isClopen hc' ⟨_, hx, _, mem_range_self x, rfl⟩)
  let a := hg.toIsEmbedding.toHomeomorph
  let b := (h.image (range g)).trans (Homeomorph.setCongr he)
  have hf := (RigidSubtree.rigidSpace 0).out (a.trans (b.trans a.symm))
  have ha : a.symm (b (a x)) = x := DFunLike.congr_fun hf x
  exact congrArg Subtype.val (a.symm_apply_eq.mp ha)

private theorem many {Y : Type} [TopologicalSpace Y] [T2Space Y] {g : RigidSubtree 0 → Y}
    (hg : IsOpenEmbedding g) : ¬ FinitelyManyOrbitsSpace Y :=
  OrbitSlot.not_finitelyManyOrbitsSpace (fixed hg) (infinite_range_of_injective hg.injective)

private theorem not_open {Y : Type} [TopologicalSpace Y] [T2Space Y] {g : RigidSubtree 0 → Y}
    (hg : IsOpenEmbedding g) : ¬ OpenOrbitsSpace Y := by
  refine OrbitSlot.not_openOrbitsSpace hg.isOpen_range ?_ (fixed hg) (range_nonempty _)
  rintro _ ⟨x, rfl⟩ h
  have he : g ⁻¹' {g x} = {x} := by
    ext y
    exact hg.injective.eq_iff
  exact RigidSubtree.not_isOpen_singleton _ _ (he ▸ h.preimage hg.continuous)

/-- The orbit of a point of the first piece cannot be open. -/
theorem not_openOrbits : ¬ OpenOrbitsSpace Point :=
  let := t2Space
  not_open (isOpenEmbedding_piece 0 0)

/-- No orbit meets the first rigid piece twice. -/
theorem infinitelyManyOrbits : ¬FinitelyManyOrbitsSpace Point :=
  let := t2Space
  many (isOpenEmbedding_piece 0 0)

/-- A product with the discrete pair remains metrizable. -/
theorem double_metrizable : MetrizableSpace DoublePoint :=
  let := metrizable
  inferInstance

/-- The double is second countable. -/
theorem double_secondCountable : SecondCountableTopology DoublePoint :=
  let := secondCountable
  inferInstance

private theorem false_embedding : IsOpenEmbedding (fun x : Point ↦ (false, x)) := by
  refine .of_continuous_injective_isOpenMap (continuous_const.prodMk continuous_id)
    (fun _ _ h ↦ congrArg Prod.snd h) ?_
  intro U hu
  rw [show (fun x : Point ↦ (false, x)) '' U = {false} ×ˢ U by
    ext ⟨b, x⟩; simp; grind]
  exact (isOpen_discrete _).prod hu

/-- The double also has a nonopen orbit. -/
theorem double_not_openOrbits : ¬ OpenOrbitsSpace DoublePoint :=
  let := t2Space
  not_open (false_embedding.comp (isOpenEmbedding_piece 0 0))

/-- The double contains the same rigid clopen piece. -/
theorem double_infinitelyManyOrbits : ¬FinitelyManyOrbitsSpace DoublePoint :=
  let := t2Space
  many (false_embedding.comp (isOpenEmbedding_piece 0 0))


/-- A factor of the double already has uncountable homeomorphism group. -/
theorem double_not_countable : ¬ CountableHomeomorphismGroup DoublePoint :=
  fun _ ↦ not_countableHomeomorphismGroup
    (HomeoGroups.prod_countableHomeo_reflects (X := Bool) (Y := Point)).2

/-- Noncommuting homeomorphisms act on the second factor. -/
theorem double_not_abelian : ¬ AbelianHomeomorphismGroup DoublePoint :=
  fun _ ↦ not_abelianHomeomorphismGroup
    (HomeoGroups.prod_abelian_reflects (X := Bool) (Y := Point)).2

/-- The two copies form a clopen partition. -/
theorem double_disconnected : ¬PreconnectedSpace DoublePoint := by
  intro h
  have hc : IsClopen ((Prod.fst : DoublePoint → Bool) ⁻¹' {true}) :=
    (isClopen_discrete _).preimage continuous_fst
  have hsub := isPreconnected_univ.subset_isClopen hc
    (show (univ ∩ _).Nonempty from ⟨(true, apex), trivial, rfl⟩)
  exact Bool.false_ne_true (hsub (mem_univ (false, apex)))

end TopologyByExample.Spaces.T2TorsionNonCompactOpenSpace
