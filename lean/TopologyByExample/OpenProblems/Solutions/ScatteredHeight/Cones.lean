/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.ScatteredHeight.Cardinal

/-!
# Constructing locally compact scattered spaces from sets with ordinal ranks

A cone at x contains x and otherwise only points of lower rank. Deleting finitely
many lower cones gives a neighbourhood basis at x. Two conditions on these sets
ensure that the cones are clopen and that the ranks are the Cantor–Bendixson ranks.
Compactness of the cones follows by induction on rank.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped Cardinal OnePoint

namespace TopologyByExample.OpenProblems.Weiss

open CardinalInvariantsAndPartitions

variable {X : Type}

/-- Remove finitely many lower cones from the cone at x to obtain a subset of S. -/
def ContainsBasic (r : X → Ordinal.{0}) (U : X → Set X) (x : X) (S : Set X) : Prop :=
  ∃ F : Set X, F.Finite ∧ (∀ y ∈ F, r y < r x) ∧ U x \ (⋃ y ∈ F, U y) ⊆ S

/-- A family of sets with ordinal ranks. All four conditions are combinatorial. -/
structure IsConeFamily (r : X → Ordinal.{0}) (U : X → Set X) : Prop where
  /-- Each cone contains its centre. -/
  center (x : X) : x ∈ U x
  /-- Every other point of a cone has strictly smaller rank. -/
  lower {x y : X} : y ∈ U x → y ≠ x → r y < r x
  /-- Membership in a given cone is constant near any centre. -/
  decides (x y : X) : ContainsBasic r U x {z | z ∈ U y ↔ x ∈ U y}
  /-- Each lower rank occurs after every finite deletion. -/
  full (x : X) (β : Ordinal.{0}) : β < r x → ∀ F : Set X, F.Finite →
    (∀ y ∈ F, r y < r x) → ∃ z ∈ U x \ (⋃ y ∈ F, U y), r z = β

variable {r : X → Ordinal.{0}} {U : X → Set X}

/-- The topology given by the complements of finite unions of lower cones in each cone. -/
@[instance_reducible] def coneTopology (r : X → Ordinal.{0}) (U : X → Set X) :
    TopologicalSpace X where
  IsOpen S := ∀ x ∈ S, ContainsBasic r U x S
  isOpen_univ x _ := ⟨∅, finite_empty, by simp, subset_univ _⟩
  isOpen_inter _ _ hs ht x hx := by
    obtain ⟨F, hf, hl, hF⟩ := hs x hx.1
    obtain ⟨G, hg, hk, hG⟩ := ht x hx.2
    refine ⟨F ∪ G, hf.union hg, fun y hy ↦ hy.elim (hl y) (hk y), ?_⟩
    rintro z ⟨hz, hzn⟩
    rw [biUnion_union] at hzn
    exact ⟨hF ⟨hz, fun h ↦ hzn (Or.inl h)⟩, hG ⟨hz, fun h ↦ hzn (Or.inr h)⟩⟩
  isOpen_sUnion _ h x hx := by
    obtain ⟨S, hs, hxs⟩ := hx
    obtain ⟨F, hf, hl, hF⟩ := h S hs x hxs
    exact ⟨F, hf, hl, hF.trans (subset_sUnion_of_mem hs)⟩

namespace IsConeFamily

variable [TopologicalSpace X] (h : IsConeFamily r U)
    (ht : ∀ S : Set X, IsOpen S ↔ ∀ x ∈ S, ContainsBasic r U x S)

include h ht

private theorem clopen (y : X) : IsClopen (U y) := by
  constructor
  · rw [← isOpen_compl_iff, ht]
    intro x hx
    obtain ⟨F, hf, hl, hF⟩ := h.decides x y
    exact ⟨F, hf, hl, fun _ hz hz' ↦ hx ((hF hz).mp hz')⟩
  · rw [ht]
    intro x hx
    obtain ⟨F, hf, hl, hF⟩ := h.decides x y
    exact ⟨F, hf, hl, fun _ hz ↦ (hF hz).mpr hx⟩

private theorem hausdorff : T2Space X := by
  constructor
  intro x y hne
  by_cases hy : y ∈ U x
  · have hx : x ∉ U y := fun hx ↦ (h.lower hy hne.symm).asymm (h.lower hx hne)
    exact ⟨(U y)ᶜ, U y, (h.clopen ht y).isClosed.isOpen_compl, (h.clopen ht y).isOpen, hx,
      h.center y, disjoint_compl_left⟩
  · exact ⟨U x, (U x)ᶜ, (h.clopen ht x).isOpen, (h.clopen ht x).isClosed.isOpen_compl,
      h.center x, hy, disjoint_compl_right⟩

private theorem scattered : ScatteredSpace X := by
  apply scatteredSpace_iff_exists_isolated.mpr
  intro S hn
  obtain ⟨x, hx, hmin⟩ := (wellFounded_lt.onFun (f := r)).has_min S hn
  refine ⟨x, hx, U x, (h.clopen ht x).isOpen.mem_nhds (h.center x), ?_⟩
  rintro y ⟨hy, hys⟩
  exact by_contra fun hne ↦ hmin y hys (h.lower hy hne)

private theorem compact (x : X) : IsCompact (U x) := by
  classical
  induction x using (wellFounded_lt.onFun (f := r)).induction with
  | h x ih =>
    rw [isCompact_iff_finite_subcover]
    intro ι V ho hV
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hV (h.center x))
    obtain ⟨F, hf, hl, hF⟩ := (ht _).mp (ho i) x hi
    have hc : IsCompact (⋃ y ∈ F, U y) :=
      hf.isCompact_biUnion fun y hy ↦ ih y (hl y hy)
    have hrem : IsCompact (U x \ V i) := by
      apply hc.of_isClosed_subset ((h.clopen ht x).isClosed.sdiff (ho i))
      rintro z ⟨hz, hzn⟩
      exact by_contra fun hn ↦ hzn (hF ⟨hz, hn⟩)
    obtain ⟨t, ht'⟩ := hrem.elim_finite_subcover V ho (sdiff_subset.trans hV)
    refine ⟨insert i t, fun z hz ↦ ?_⟩
    rw [Finset.set_biUnion_insert]
    exact or_iff_not_imp_left.mpr fun hn ↦ ht' ⟨hz, hn⟩

/-- The α-th derivative consists precisely of the points at ranks at least α. -/
theorem derivative (α : Ordinal.{0}) (x : X) :
    x ∈ iteratedDerivedSet (univ : Set X) α ↔ α ≤ r x := by
  induction α using Ordinal.limitRecOn generalizing x with
  | zero => simp
  | add_one α ih =>
    rw [iteratedDerivedSet_succ, relDerivedSet_apply, mem_inter_iff, mem_derivedSet,
      accPt_iff_nhds, ih, Order.add_one_le_iff]
    constructor
    · rintro ⟨ha, _⟩
      obtain ⟨z, ⟨hz, hz'⟩, hne⟩ := ha _ ((h.clopen ht x).isOpen.mem_nhds (h.center x))
      exact ((ih z).mp hz').trans_lt (h.lower hz hne)
    · intro hlt
      refine ⟨?_, hlt.le⟩
      intro V hv
      obtain ⟨W, hs, ho, hx⟩ := mem_nhds_iff.mp hv
      obtain ⟨F, hf, hl, hF⟩ := (ht _).mp ho x hx
      obtain ⟨z, hz, he⟩ := h.full x α hlt F hf hl
      exact ⟨z, ⟨hs (hF hz), (ih z).mpr he.ge⟩, fun e ↦ hlt.ne (he.symm.trans (congrArg r e))⟩
  | limit α hα ih =>
    rw [iteratedDerivedSet_limit hα, mem_iInter₂]
    constructor
    · intro ha
      by_contra! hlt
      have hlt' := hα.succ_lt hlt
      exact (Order.lt_succ _).not_ge ((ih _ hlt' x).mp (ha _ hlt'))
    · exact fun hle β hb ↦ (ih β hb x).mpr (hb.le.trans hle)

end IsConeFamily

/-- Equipping a family of cones with the indicated topology realizes its ranks
on a locally compact Hausdorff scattered space. -/
theorem IsConeFamily.realize (r : X → Ordinal.{0}) (U : X → Set X) (hs : IsConeFamily r U) :
    ∃ _ : TopologicalSpace X, LocallyCompactSpace X ∧ T2Space X ∧ ScatteredSpace X ∧
      ∀ α : Ordinal.{0}, ∀ x : X, x ∈ iteratedDerivedSet (univ : Set X) α ↔ α ≤ r x := by
  let _ := coneTopology r U
  have htop : ∀ S : Set X, IsOpen S ↔ ∀ x ∈ S, ContainsBasic r U x S := fun _ ↦ Iff.rfl
  have := hs.hausdorff htop
  have : WeaklyLocallyCompactSpace X :=
    ⟨fun x ↦ ⟨U x, hs.compact htop x, (hs.clopen htop x).isOpen.mem_nhds (hs.center x)⟩⟩
  exact ⟨inferInstance, inferInstance, inferInstance, hs.scattered htop, hs.derivative htop⟩


end TopologyByExample.OpenProblems.Weiss
