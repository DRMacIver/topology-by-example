/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.Irreducible
import Mathlib.Tactic.TypeStar

/-!
# Covering by closures of members of an open cover

Quasi-H-closed spaces require a finite selection, almost Lindelöf spaces a countable
selection. Both are preserved by continuous surjections and finite sums. Regularity
turns the selected closures into an ordinary subcover of the same size by first
shrinking neighbourhoods. H-closed spaces are the Hausdorff quasi-H-closed spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- Every open cover has a finite subfamily whose closures cover the space. -/
def QuasiHClosedSpace (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
    ∃ s ⊆ 𝒰, s.Finite ∧ ∀ x, ∃ U ∈ s, x ∈ closure U

/-- A Hausdorff space in which every open cover has a finite subfamily with dense union. -/
def HClosedSpace (X : Type*) [TopologicalSpace X] : Prop :=
  T2Space X ∧ QuasiHClosedSpace X

/-- Every open cover has a countable subfamily whose closures cover the space. -/
def AlmostLindelofSpace (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
    ∃ s ⊆ 𝒰, s.Countable ∧ ∀ x, ∃ U ∈ s, x ∈ closure U

/-- Size bounds used in selections of closures from open covers. -/
inductive ClosureCoverSize
  /-- Select finitely many members. -/
  | finite
  /-- Select at most countably many members. -/
  | countable

/-- A set of indices satisfies the given size bound. -/
def ClosureCoverSize.Small {ι : Type*} (b : ClosureCoverSize) (s : Set ι) : Prop :=
  match b with
  | .finite => s.Finite
  | .countable => s.Countable

/-- An open cover can be reduced to a family whose closures still cover the space. -/
def ClosureCover (b : ClosureCoverSize) (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
    ∃ s ⊆ 𝒰, b.Small s ∧ ∀ x, ∃ U ∈ s, x ∈ closure U

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y] {b : ClosureCoverSize}

/-- Passing to an image preserves the size bound. -/
theorem ClosureCoverSize.Small.image {κ : Type*} {s : Set ι} (h : b.Small s) (f : ι → κ) :
    b.Small (f '' s) := by
  cases b
  · exact Finite.image f h
  · exact Countable.image h f

/-- A union of two sets with the size bound still satisfies it. -/
theorem ClosureCoverSize.Small.union {s t : Set ι} (hs : b.Small s) (ht : b.Small t) :
    b.Small (s ∪ t) := by
  cases b
  · exact Finite.union hs ht
  · exact Countable.union hs ht

/-- A finite choice at each selected index preserves the size bound. -/
theorem ClosureCoverSize.Small.biUnion_finite {κ : Type*} {s : Set ι} (h : b.Small s)
    {f : ι → Set κ} (hf : ∀ i, (f i).Finite) : b.Small (⋃ i ∈ s, f i) := by
  cases b
  · exact Finite.biUnion h fun i _ ↦ hf i
  · exact Countable.biUnion h fun i _ ↦ (hf i).countable

namespace ClosureCover

/-- Elimination for a cover with an arbitrary index type. -/
theorem elim (h : ClosureCover b X) (U : ι → Set X) (ho : ∀ i, IsOpen (U i))
    (hc : ∀ x, ∃ i, x ∈ U i) : ∃ s : Set ι, b.Small s ∧ ∀ x, ∃ i ∈ s, x ∈ closure (U i) := by
  classical
  have he : ⋃₀ range U = univ := by
    rw [sUnion_range]
    exact eq_univ_of_forall fun x ↦ mem_iUnion.mpr (hc x)
  obtain ⟨s, hsub, hs, hcov⟩ := h (range U) (forall_mem_range.mpr ho) he
  choose f hf using (fun u : s ↦ (show ∃ i, U i = u.val from hsub u.property))
  have hsize : b.Small (range f) := by
    cases b
    · have : Finite s := (show s.Finite from hs).to_subtype
      exact finite_range f
    · have : Countable s := (show s.Countable from hs).to_subtype
      exact countable_range f
  refine ⟨range f, hsize, fun x ↦ ?_⟩
  obtain ⟨u, hu, hxu⟩ := hcov x
  exact ⟨f ⟨u, hu⟩, mem_range_self _, by rw [hf]; exact hxu⟩

/-- Select from a cover of the image of a continuous map. -/
theorem on_image (h : ClosureCover b X) {f : X → Y} (hf : Continuous f) (𝒰 : Set (Set Y))
    (ho : ∀ U ∈ 𝒰, IsOpen U) (hc : ⋃₀ 𝒰 = univ) :
    ∃ s ⊆ 𝒰, b.Small s ∧ ∀ x, ∃ U ∈ s, f x ∈ closure U := by
  obtain ⟨s, hs, hcov⟩ := h.elim (fun U : 𝒰 ↦ f ⁻¹' U.val)
    (fun U ↦ (ho _ U.property).preimage hf) fun x ↦ by
      obtain ⟨u, hu, hx⟩ := mem_sUnion.mp (hc.symm ▸ mem_univ (f x) : f x ∈ ⋃₀ 𝒰)
      exact ⟨⟨u, hu⟩, hx⟩
  refine ⟨Subtype.val '' s, image_subset_iff.mpr (fun u _ ↦ u.property),
    hs.image _, fun x ↦ ?_⟩
  obtain ⟨u, hu, hx⟩ := hcov x
  exact ⟨u.val, mem_image_of_mem _ hu, map_mem_closure hf hx (fun _ h ↦ h)⟩

/-- Both closure selection properties pass to continuous images. -/
theorem image (h : ClosureCover b X) {f : X → Y} (hf : Continuous f)
    (hs : Function.Surjective f) : ClosureCover b Y := by
  intro 𝒰 ho hc
  obtain ⟨s, hsub, hsize, hcov⟩ := h.on_image hf 𝒰 ho hc
  exact ⟨s, hsub, hsize, hs.forall.mpr hcov⟩

/-- On regular spaces closures can be replaced by the original members. -/
theorem subcover [RegularSpace X] (h : ClosureCover b X) (U : ι → Set X)
    (ho : ∀ i, IsOpen (U i)) (hc : univ ⊆ ⋃ i, U i) :
    ∃ s : Set ι, b.Small s ∧ univ ⊆ ⋃ i ∈ s, U i := by
  choose i hi using (fun x : X ↦ mem_iUnion.mp (hc (mem_univ x)))
  choose C hn hclosed hsub using
    (fun x : X ↦ exists_mem_nhds_isClosed_subset ((ho (i x)).mem_nhds (hi x)))
  obtain ⟨s, hs, hcov⟩ := h.elim (fun x ↦ interior (C x)) (fun _ ↦ isOpen_interior)
    (fun x ↦ ⟨x, mem_interior_iff_mem_nhds.mpr (hn x)⟩)
  refine ⟨i '' s, hs.image _, fun x _ ↦ ?_⟩
  obtain ⟨y, hy, hxy⟩ := hcov x
  exact mem_iUnion₂.mpr ⟨i y, mem_image_of_mem _ hy,
    hsub y (closure_minimal interior_subset (hclosed y) hxy)⟩

/-- The empty space satisfies either requirement. -/
theorem of_empty [IsEmpty X] : ClosureCover b X := by
  refine fun _ _ _ ↦ ⟨∅, empty_subset _, ?_, fun x ↦ isEmptyElim x⟩
  cases b
  · exact finite_empty
  · exact countable_empty

/-- Closure selections for a binary sum are equivalent to selections in both summands. -/
theorem sum_iff : ClosureCover b (X ⊕ Y) ↔ ClosureCover b X ∧ ClosureCover b Y := by
  constructor
  · intro h
    constructor
    · rcases isEmpty_or_nonempty X with he | ⟨⟨x⟩⟩
      · exact of_empty
      exact h.image (f := Sum.elim id (fun _ ↦ x)) (continuous_id.sumElim continuous_const)
        (fun z ↦ ⟨.inl z, rfl⟩)
    · rcases isEmpty_or_nonempty Y with he | ⟨⟨y⟩⟩
      · exact of_empty
      exact h.image (f := Sum.elim (fun _ ↦ y) id) (continuous_const.sumElim continuous_id)
        (fun z ↦ ⟨.inr z, rfl⟩)
  · rintro ⟨hX, hY⟩ 𝒰 ho hc
    obtain ⟨s, hs, hs', hxs⟩ := hX.on_image continuous_inl 𝒰 ho hc
    obtain ⟨t, ht, ht', hyt⟩ := hY.on_image continuous_inr 𝒰 ho hc
    refine ⟨s ∪ t, union_subset hs ht, hs'.union ht', ?_⟩
    rintro (x | y)
    · obtain ⟨u, hu, hx⟩ := hxs x
      exact ⟨u, .inl hu, hx⟩
    · obtain ⟨u, hu, hy⟩ := hyt y
      exact ⟨u, .inr hu, hy⟩

end ClosureCover

namespace QuasiHClosedSpace

/-- The finite-dense-union formulation of quasi-H-closedness. -/
theorem iff_dense :
    QuasiHClosedSpace X ↔ ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = univ →
      ∃ F : Finset (Set X), (∀ U ∈ F, U ∈ 𝒰) ∧ Dense (⋃ U ∈ F, U) := by
  constructor
  · intro h 𝒰 ho hc
    obtain ⟨s, hs, hf, hcov⟩ := h 𝒰 ho hc
    refine ⟨hf.toFinset, fun U hU ↦ hs (hf.mem_toFinset.mp hU), fun x ↦ ?_⟩
    rw [Finset.closure_biUnion]
    obtain ⟨U, hU, hx⟩ := hcov x
    exact mem_iUnion₂.mpr ⟨U, hf.mem_toFinset.mpr hU, hx⟩
  · intro h 𝒰 ho hc
    obtain ⟨F, hs, hd⟩ := h 𝒰 ho hc
    refine ⟨F, hs, F.finite_toSet, fun x ↦ ?_⟩
    have hx := hd x
    rw [Finset.closure_biUnion] at hx
    obtain ⟨U, hU, hxU⟩ := mem_iUnion₂.mp hx
    exact ⟨U, hU, hxU⟩

/-- Compact spaces are quasi-H-closed. -/
theorem of_compact [CompactSpace X] : QuasiHClosedSpace X := by
  intro 𝒰 ho hc
  obtain ⟨s, hs, hf, hcov⟩ := isCompact_univ.elim_finite_subcover_image
    (c := id) ho (by simp only [id, ← sUnion_eq_biUnion, hc, subset_univ])
  refine ⟨s, hs, hf, fun x ↦ ?_⟩
  obtain ⟨U, hU, hx⟩ := mem_iUnion₂.mp (hcov (mem_univ x))
  exact ⟨U, hU, subset_closure hx⟩

/-- In a hyperconnected space one nonempty member suffices when the space is nonempty. -/
theorem of_preirreducible [PreirreducibleSpace X] : QuasiHClosedSpace X := by
  rcases isEmpty_or_nonempty X with he | ⟨⟨x⟩⟩
  · exact ClosureCover.of_empty (b := .finite)
  intro 𝒰 ho hc
  obtain ⟨U, hU, hx⟩ := mem_sUnion.mp (hc.symm ▸ mem_univ x : x ∈ ⋃₀ 𝒰)
  refine ⟨{U}, singleton_subset_iff.mpr hU, finite_singleton _, fun y ↦
    ⟨U, mem_singleton _, mem_closure_iff.mpr fun V hV hy ↦ ?_⟩⟩
  exact nonempty_preirreducible_inter hV (ho U hU) ⟨y, hy⟩ ⟨x, hx⟩

/-- Regular quasi-H-closed spaces are compact. -/
theorem compact [RegularSpace X] (h : QuasiHClosedSpace X) : CompactSpace X := by
  refine ⟨isCompact_of_finite_subcover fun U ho hc ↦ ?_⟩
  obtain ⟨s, hs, hcov⟩ := ClosureCover.subcover (b := .finite) h U ho hc
  have hf : s.Finite := hs
  exact ⟨hf.toFinset, by simpa only [hf.mem_toFinset] using hcov⟩

/-- Finite selections give countable selections. -/
theorem almostLindelof (h : QuasiHClosedSpace X) : AlmostLindelofSpace X := by
  intro 𝒰 ho hc
  obtain ⟨s, hs, hf, hcov⟩ := h 𝒰 ho hc
  exact ⟨s, hs, hf.countable, hcov⟩

/-- Quasi-H-closedness passes to continuous images. -/
theorem image (h : QuasiHClosedSpace X) {f : X → Y} (hf : Continuous f)
    (hs : Function.Surjective f) : QuasiHClosedSpace Y :=
  ClosureCover.image (b := .finite) h hf hs

/-- Homeomorphism invariance of quasi-H-closedness. -/
theorem invariant (e : X ≃ₜ Y) : QuasiHClosedSpace X ↔ QuasiHClosedSpace Y :=
  ⟨fun h ↦ image h e.continuous e.surjective,
    fun h ↦ image h e.symm.continuous e.symm.surjective⟩

/-- A sum is quasi-H-closed exactly when both summands are. -/
theorem sum_iff : QuasiHClosedSpace (X ⊕ Y) ↔ QuasiHClosedSpace X ∧ QuasiHClosedSpace Y :=
  ClosureCover.sum_iff (b := .finite)

/-- Quasi-H-closedness passes from a countable power to the original space. -/
theorem of_power (h : QuasiHClosedSpace (ℕ → X)) : QuasiHClosedSpace X :=
  image h (continuous_apply 0) (fun x ↦ ⟨fun _ ↦ x, rfl⟩)

end QuasiHClosedSpace

namespace AlmostLindelofSpace

/-- A countable subcover gives a countable selection of closures. -/
theorem of_lindelof [LindelofSpace X] : AlmostLindelofSpace X := by
  intro 𝒰 ho hc
  obtain ⟨s, hs, hcnt, hcov⟩ := isLindelof_univ.elim_countable_subcover_image
    (c := id) ho (by simp only [id, ← sUnion_eq_biUnion, hc, subset_univ])
  refine ⟨s, hs, hcnt, fun x ↦ ?_⟩
  obtain ⟨U, hU, hx⟩ := mem_iUnion₂.mp (hcov (mem_univ x))
  exact ⟨U, hU, subset_closure hx⟩

/-- Regular almost Lindelöf spaces are Lindelöf. -/
theorem lindelof [RegularSpace X] (h : AlmostLindelofSpace X) : LindelofSpace X :=
  ⟨isLindelof_of_countable_subcover fun U ho hc ↦
    ClosureCover.subcover (b := .countable) h U ho hc⟩

/-- The almost Lindelöf property passes to continuous images. -/
theorem image (h : AlmostLindelofSpace X) {f : X → Y} (hf : Continuous f)
    (hs : Function.Surjective f) : AlmostLindelofSpace Y :=
  ClosureCover.image (b := .countable) h hf hs

/-- Homeomorphism invariance of the almost Lindelöf property. -/
theorem invariant (e : X ≃ₜ Y) : AlmostLindelofSpace X ↔ AlmostLindelofSpace Y :=
  ⟨fun h ↦ image h e.continuous e.surjective,
    fun h ↦ image h e.symm.continuous e.symm.surjective⟩

/-- A sum is almost Lindelöf exactly when both summands are. -/
theorem sum_iff :
    AlmostLindelofSpace (X ⊕ Y) ↔ AlmostLindelofSpace X ∧ AlmostLindelofSpace Y :=
  ClosureCover.sum_iff (b := .countable)

/-- Both factors of a nonempty almost Lindelöf product are almost Lindelöf. -/
theorem factors [Nonempty X] [Nonempty Y] :
    (AlmostLindelofSpace (X × Y) → AlmostLindelofSpace X) ∧
    (AlmostLindelofSpace (X × Y) → AlmostLindelofSpace Y) :=
  ⟨fun h ↦ image h continuous_fst Prod.fst_surjective,
    fun h ↦ image h continuous_snd Prod.snd_surjective⟩

/-- The almost Lindelöf property is reflected by countable powers. -/
theorem of_power (h : AlmostLindelofSpace (ℕ → X)) : AlmostLindelofSpace X :=
  image h (continuous_apply 0) (fun x ↦ ⟨fun _ ↦ x, rfl⟩)

end AlmostLindelofSpace

namespace HClosedSpace

/-- H-closed spaces are Hausdorff. -/
theorem t2 (h : HClosedSpace X) : T2Space X := h.1

/-- H-closed spaces are quasi-H-closed. -/
theorem quasiHClosed (h : HClosedSpace X) : QuasiHClosedSpace X := h.2

/-- The Hausdorff specialisation of quasi-H-closedness. -/
theorem of_quasiHClosed [T2Space X] (h : QuasiHClosedSpace X) : HClosedSpace X :=
  ⟨inferInstance, h⟩

/-- Homeomorphism invariance of H-closedness. -/
theorem invariant (e : X ≃ₜ Y) : HClosedSpace X ↔ HClosedSpace Y := by
  constructor
  · rintro ⟨h, h'⟩
    exact ⟨e.t2Space, (QuasiHClosedSpace.invariant e).mp h'⟩
  · rintro ⟨h, h'⟩
    exact ⟨e.symm.t2Space, (QuasiHClosedSpace.invariant e).mpr h'⟩

end HClosedSpace
end TopologyByExample
