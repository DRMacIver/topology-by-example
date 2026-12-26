/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.GridProperties
public import Mathlib.Topology.ExtremallyDisconnected
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.UnitInterval
public import Mathlib.SetTheory.Cardinal.Basic

/-!
# Topologies given by an almost disjoint family of countable sets

Let `𝓛` be a family of countably infinite subsets of an uncountable set, its lines, with finite
pairwise intersections. The finite unions of lines and points are the proper closed sets of a T₁
topology. Every subset is compact in this topology, nonempty open sets are dense, and an infinite
set that has a finite intersection with every line is dense.

If moreover the family has enough lines (`Rich`), every continuous map of the space to itself is
constant or the identity. In particular every retract is closed.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the
direction of Deklan Webster.
-/

public section

open Set Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.LineTopology

variable {X : Type*}

/-- A family of countably infinite sets with finite pairwise intersections. -/
structure IsLines (𝓛 : Set (Set X)) : Prop where
  /-- Lines are infinite. -/
  infinite : ∀ L ∈ 𝓛, L.Infinite
  /-- Lines are countable. -/
  countable : ∀ L ∈ 𝓛, L.Countable
  /-- Different lines have a finite intersection. -/
  finite : ∀ L ∈ 𝓛, ∀ M ∈ 𝓛, L ≠ M → (L ∩ M).Finite

/-- The sets that are the union of finitely many lines and a finite set. -/
private def Small (𝓛 : Set (Set X)) (E : Set X) : Prop :=
  ∃ S ⊆ 𝓛, S.Finite ∧ ⋃₀ S ⊆ E ∧ (E \ ⋃₀ S).Finite

variable {𝓛 : Set (Set X)}

private theorem small_of_finite {E : Set X} (h : E.Finite) : Small 𝓛 E :=
  ⟨∅, empty_subset _, finite_empty, by simp, by simpa⟩

private theorem small_line {L : Set X} (h : L ∈ 𝓛) : Small 𝓛 L :=
  ⟨{L}, singleton_subset_iff.2 h, finite_singleton L, by simp, by simp⟩

private theorem Small.countable (h𝓛 : IsLines 𝓛) {E : Set X} (h : Small 𝓛 E) : E.Countable := by
  obtain ⟨S, hS, hSf, -, hE⟩ := h
  refine ((hSf.countable.sUnion fun L hL ↦ h𝓛.countable L (hS hL)).union hE.countable).mono ?_
  intro x hx
  by_cases h : x ∈ ⋃₀ S
  · exact Or.inl h
  · exact Or.inr ⟨hx, h⟩

private theorem Small.inter_finite {E C : Set X} (h : Small 𝓛 E)
    (hC : ∀ L ∈ 𝓛, L ⊆ E → (L ∩ C).Finite) : (E ∩ C).Finite := by
  obtain ⟨S, hS, hSf, hSE, hE⟩ := h
  refine Finite.subset ((hSf.biUnion fun L hL ↦
    hC L (hS hL) ((subset_sUnion_of_mem hL).trans hSE)).union hE) fun x hx ↦ ?_
  by_cases h : x ∈ ⋃₀ S
  · obtain ⟨L, hL, hxL⟩ := h
    exact Or.inl (mem_iUnion₂.2 ⟨L, hL, hxL, hx.2⟩)
  · exact Or.inr ⟨hx.1, h⟩

private theorem Small.line_subset (h𝓛 : IsLines 𝓛) {E L : Set X} (h : Small 𝓛 E) (hL : L ∈ 𝓛)
    (hi : (E ∩ L).Infinite) : L ⊆ E := by
  by_contra hLE
  refine hi (h.inter_finite fun M hM hME ↦ h𝓛.finite M hM L hL ?_)
  rintro rfl
  exact hLE hME

private theorem Small.union {E F : Set X} (hE : Small 𝓛 E) (hF : Small 𝓛 F) :
    Small 𝓛 (E ∪ F) := by
  obtain ⟨S, hS, hSf, hSE, hE⟩ := hE
  obtain ⟨T, hT, hTf, hTF, hF⟩ := hF
  refine ⟨S ∪ T, union_subset hS hT, hSf.union hTf, ?_, (hE.union hF).subset ?_⟩
  · rw [sUnion_union]
    exact union_subset_union hSE hTF
  · rw [sUnion_union]
    rintro x ⟨hx | hx, h⟩
    · exact Or.inl ⟨hx, fun h' ↦ h (Or.inl h')⟩
    · exact Or.inr ⟨hx, fun h' ↦ h (Or.inr h')⟩

private theorem small_sInter (h𝓛 : IsLines 𝓛) {𝓔 : Set (Set X)}
    (h : ∀ E ∈ 𝓔, E = univ ∨ Small 𝓛 E) {F : Set X} (hF : F ∈ 𝓔) (hFs : Small 𝓛 F) :
    Small 𝓛 (⋂₀ 𝓔) := by
  obtain ⟨S, hS, hSf, hSE, hE⟩ := hFs
  refine ⟨{L ∈ S | L ⊆ ⋂₀ 𝓔}, fun L hL ↦ hS hL.1, hSf.subset fun L hL ↦ hL.1,
    sUnion_subset fun L hL ↦ hL.2, ?_⟩
  refine Finite.subset (hE.union (hSf.biUnion (t := fun L ↦ {x ∈ L ∩ ⋂₀ 𝓔 | ¬ L ⊆ ⋂₀ 𝓔})
    fun L hL ↦ ?_)) fun x hx ↦ ?_
  · by_cases h' : L ⊆ ⋂₀ 𝓔
    · exact finite_empty.subset fun x hx ↦ (hx.2 h').elim
    · rw [subset_sInter_iff] at h'
      push Not at h'
      obtain ⟨E, hE, hLE⟩ := h'
      have hEs := (h E hE).resolve_left fun h ↦ hLE (h ▸ subset_univ L)
      exact (not_infinite.1 fun hi ↦ hLE (hEs.line_subset h𝓛 (hS hL) hi)).subset
        fun x hx ↦ ⟨hx.1.2 E hE, hx.1.1⟩
  · by_cases hxS : x ∈ ⋃₀ S
    · obtain ⟨L, hL, hxL⟩ := hxS
      exact Or.inr (mem_iUnion₂.2 ⟨L, hL, ⟨hxL, hx.1⟩, fun h ↦ hx.2 ⟨L, ⟨hL, h⟩, hxL⟩⟩)
    · exact Or.inl ⟨hx.1 F hF, hxS⟩

/-- The topology in which the proper closed sets are the finite unions of lines and points. -/
@[implicit_reducible]
def lineTopology (h𝓛 : IsLines 𝓛) : TopologicalSpace X :=
  .ofClosed {E | E = univ ∨ Small 𝓛 E} (Or.inr (small_of_finite finite_empty))
    (fun 𝓔 h ↦ by
      by_cases hu : ∃ E ∈ 𝓔, Small 𝓛 E
      · obtain ⟨E, hE, hEs⟩ := hu
        exact Or.inr (small_sInter h𝓛 h hE hEs)
      · exact Or.inl (sInter_eq_univ.2 fun E hE ↦ (h hE).resolve_right fun h ↦ hu ⟨E, hE, h⟩))
    fun E hE F hF ↦ by
      rcases hE with rfl | hE
      · exact Or.inl (univ_union _)
      · rcases hF with rfl | hF
        · exact Or.inl (union_univ _)
        · exact Or.inr (hE.union hF)

variable (h𝓛 : IsLines 𝓛)

private theorem isClosed_iff {E : Set X} : IsClosed[lineTopology h𝓛] E ↔ E = univ ∨ Small 𝓛 E := by
  rw [← @isOpen_compl_iff _ _ (lineTopology h𝓛)]
  change Eᶜᶜ ∈ {E | E = univ ∨ Small 𝓛 E} ↔ _
  rw [compl_compl]
  rfl

/-- An infinite set that has a finite intersection with every line is dense. -/
theorem eq_univ_of_isClosed {C E : Set X} (hC : C.Infinite) (h : ∀ L ∈ 𝓛, (L ∩ C).Finite)
    (hE : IsClosed[lineTopology h𝓛] E) (hCE : C ⊆ E) : E = univ :=
  ((isClosed_iff h𝓛).1 hE).resolve_right fun hs ↦
    hC ((hs.inter_finite fun L hL _ ↦ h L hL).subset fun _ hx ↦ ⟨hCE hx, hx⟩)

/-- Separability follows from the existence of such a set. -/
theorem separableSpace {C : Set X} (hC : C.Infinite) (h : ∀ L ∈ 𝓛, (L ∩ C).Finite) :
    @SeparableSpace X (lineTopology h𝓛) := by
  let := lineTopology h𝓛
  obtain ⟨D, hDC, hD, hDc⟩ : ∃ D ⊆ C, D.Infinite ∧ D.Countable := by
    refine ⟨range fun n ↦ (hC.natEmbedding C n : X), ?_, ?_, countable_range _⟩
    · rintro _ ⟨n, rfl⟩
      exact (hC.natEmbedding C n).property
    · exact infinite_range_of_injective
        (Subtype.val_injective.comp (hC.natEmbedding C).injective)
  refine ⟨D, hDc, dense_iff_closure_eq.2 (eq_univ_of_isClosed h𝓛 hD (fun L hL ↦
    (h L hL).subset (inter_subset_inter_right L hDC)) isClosed_closure subset_closure)⟩

/-! ### Compactness -/

private theorem compact_of_sdiff {Y : Type*} [TopologicalSpace Y] {A : Set Y}
    (h : ∀ U, IsOpen U → (A ∩ U).Nonempty → IsCompact (A \ U)) : IsCompact A := by
  classical
  refine isCompact_of_finite_subcover fun {ι} U hU hA ↦ ?_
  rcases A.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact ⟨∅, empty_subset _⟩
  · obtain ⟨i, hi⟩ := mem_iUnion.1 (hA hx)
    obtain ⟨t, ht⟩ := (h (U i) (hU i) ⟨x, hx, hi⟩).elim_finite_subcover U hU
      (sdiff_subset.trans hA)
    refine ⟨insert i t, fun y hy ↦ ?_⟩
    rw [Finset.set_biUnion_insert]
    by_cases hyi : y ∈ U i
    · exact Or.inl hyi
    · exact Or.inr (ht ⟨hy, hyi⟩)

/-- Every subset is compact. -/
theorem isCompact (A : Set X) : @IsCompact X (lineTopology h𝓛) A := by
  let := lineTopology h𝓛
  have hs {U : Set X} (hU : IsOpen U) {A : Set X} (hA : (A ∩ U).Nonempty) : Small 𝓛 Uᶜ := by
    refine ((isClosed_iff h𝓛).1 hU.isClosed_compl).resolve_left fun h ↦ ?_
    obtain ⟨x, -, hx⟩ := hA
    exact (h ▸ mem_univ x : x ∈ Uᶜ) hx
  have hline (L) (hL : L ∈ 𝓛) (A : Set X) : IsCompact (A ∩ L) := by
    refine compact_of_sdiff fun U hU hne ↦ Finite.isCompact ?_
    refine (not_infinite.1 fun hi ↦ ?_ : (Uᶜ ∩ L).Finite).subset fun x hx ↦ ⟨hx.2, hx.1.2⟩
    obtain ⟨x, ⟨-, hxL⟩, hxU⟩ := hne
    exact (hs hU ⟨x, mem_univ x, hxU⟩).line_subset h𝓛 hL hi hxL hxU
  refine compact_of_sdiff fun U hU hne ↦ ?_
  obtain ⟨S, hS, hSf, hSU, hE⟩ := hs hU hne
  have : A \ U = (A ∩ (Uᶜ \ ⋃₀ S)) ∪ ⋃ L ∈ S, A ∩ L := by
    ext x
    simp only [mem_union, mem_iUnion, exists_prop]
    constructor
    · intro hx
      by_cases h : x ∈ ⋃₀ S
      · obtain ⟨L, hL, hxL⟩ := h
        exact Or.inr ⟨L, hL, hx.1, hxL⟩
      · exact Or.inl ⟨hx.1, hx.2, h⟩
    · rintro (hx | ⟨L, hL, hx⟩)
      · exact ⟨hx.1, hx.2.1⟩
      · exact ⟨hx.1, hSU ⟨L, hL, hx.2⟩⟩
  rw [this]
  exact (hE.subset inter_subset_right).isCompact.union
    (hSf.isCompact_biUnion fun L hL ↦ hline L (hS hL) A)

theorem hereditarilyLindelofSpace : @HereditarilyLindelofSpace X (lineTopology h𝓛) := by
  let := lineTopology h𝓛
  exact ⟨fun A _ ↦ (isCompact h𝓛 A).isLindelof⟩

/-- Nonempty open sets are dense, so the closures of open sets are open. -/
theorem extremallyDisconnected [Uncountable X] :
    @ExtremallyDisconnected X (lineTopology h𝓛) := by
  let := lineTopology h𝓛
  refine ⟨fun U hU ↦ ?_⟩
  rcases (isClosed_iff h𝓛).1 (isClosed_closure (s := U)) with h | h
  · rw [h]
    exact isOpen_univ
  · rcases (isClosed_iff h𝓛).1 hU.isClosed_compl with h' | h'
    · rw [compl_univ_iff.1 h', closure_empty]
      exact isOpen_empty
    · refine (not_countable_univ (α := X) ?_).elim
      refine ((h.countable h𝓛).union (h'.countable h𝓛)).mono fun x _ ↦ ?_
      by_cases hx : x ∈ U
      · exact Or.inl (subset_closure hx)
      · exact Or.inr hx

/-- An injective map of the interval that meets every line in at most one point is a path. -/
theorem not_totallyPathDisconnectedSpace {j : unitInterval → X} (hj : Function.Injective j)
    (h : ∀ L ∈ 𝓛, (L ∩ range j).Finite) :
    ¬ @TotallyPathDisconnectedSpace X (lineTopology h𝓛) := by
  let := lineTopology h𝓛
  intro hX
  have hc : Continuous j := by
    refine continuous_iff_isClosed.2 fun E hE ↦ ?_
    rcases (isClosed_iff h𝓛).1 hE with rfl | hs
    · exact isClosed_univ
    · refine Finite.isClosed (Finite.of_finite_image ?_ hj.injOn)
      rw [image_preimage_eq_inter_range]
      exact hs.inter_finite fun L hL _ ↦ h L hL
  exact zero_ne_one (hj (hX.eq_of_joined (j 0) (j 1) ⟨⟨⟨j, hc⟩, rfl, rfl⟩⟩))

/-! ### Continuous self-maps -/

/-- The family has enough lines to exclude all continuous maps except constants and the
identity. -/
structure Rich (𝓛 : Set (Set X)) : Prop where
  /-- A map with countable fibres that moves many points maps an infinite set that is almost
  disjoint from all lines into a line. -/
  spread : ∀ r : X → X, (∀ a, (r ⁻¹' {a}).Countable) → #X ≤ #{x | r x ≠ x} →
    ∃ C : Set X, C.Infinite ∧ (∀ L ∈ 𝓛, (L ∩ C).Finite) ∧ ∃ D ∈ 𝓛, MapsTo r C D
  /-- There is a line through a point that avoids another point and, elsewhere, a small set. -/
  pencil : ∀ (b a : X) (Y : Set X), #Y < #X → a ≠ b → ∃ L ∈ 𝓛, b ∈ L ∧ a ∉ L ∧
    ∀ x ∈ L, x ≠ b → x ∉ Y

theorem constant_or_id [Uncountable X] (hR : Rich 𝓛) {r : X → X}
    (hr : Continuous[lineTopology h𝓛, lineTopology h𝓛] r) : (∃ a, ∀ x, r x = a) ∨ ∀ x, r x = x := by
  let := lineTopology h𝓛
  by_contra hne
  push Not at hne
  obtain ⟨hnc, b, hb⟩ := hne
  have hsmall {E : Set X} (hE : IsClosed E) (h : r ⁻¹' E ≠ univ) : Small 𝓛 (r ⁻¹' E) :=
    ((isClosed_iff h𝓛).1 (hE.preimage hr)).resolve_left h
  have hf (a : X) : (r ⁻¹' {a}).Countable := by
    refine (hsmall ((isClosed_iff h𝓛).2 (Or.inr (small_of_finite (finite_singleton a))))
      fun h ↦ ?_).countable h𝓛
    obtain ⟨x, hx⟩ := hnc a
    exact hx (h ▸ mem_univ x : x ∈ r ⁻¹' {a})
  rcases le_or_gt #X #{x | r x ≠ x} with hl | hl
  · obtain ⟨C, hC, hC𝓛, D, hD, hCD⟩ := hR.spread r hf hl
    have h := eq_univ_of_isClosed h𝓛 hC hC𝓛
      (((isClosed_iff h𝓛).2 (Or.inr (small_line hD))).preimage hr) hCD
    refine not_countable_univ (α := X) (h ▸ ?_)
    rw [← biUnion_preimage_singleton]
    exact (h𝓛.countable D hD).biUnion fun a _ ↦ hf a
  · obtain ⟨L, hL, hbL, haL, hLY⟩ := hR.pencil b (r b) _ hl hb
    refine haL ((hsmall ((isClosed_iff h𝓛).2 (Or.inr (small_line hL))) fun h ↦
      haL (h ▸ mem_univ b : b ∈ r ⁻¹' L)).line_subset h𝓛 hL ?_ hbL)
    refine Infinite.mono (s := L \ {b}) (fun x hx ↦ ⟨?_, hx.1⟩)
      ((h𝓛.infinite L hL).sdiff (finite_singleton b))
    have : r x = x := not_not.1 (hLY x hx.1 hx.2)
    rw [mem_preimage, this]
    exact hx.1

theorem closedRetracts [Uncountable X] (hR : Rich 𝓛) : @ClosedRetracts X (lineTopology h𝓛) := by
  let := lineTopology h𝓛
  refine ⟨fun A r hr hrA hA ↦ ?_⟩
  rcases constant_or_id h𝓛 hR hr with ⟨a, ha⟩ | hid
  · exact (isClosed_iff h𝓛).2 (Or.inr (small_of_finite ((finite_singleton a).subset
      fun x hx ↦ (hA hx).symm.trans (ha x))))
  · rw [show A = univ from eq_univ_of_forall fun x ↦ hid x ▸ hrA x]
    exact isClosed_univ

end TopologyByExample.OpenProblems.Resolved.LineTopology
