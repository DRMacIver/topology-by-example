/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.Filtrations
import Mathlib.Tactic

/-!
# Sets of small extent and large dispersion character

Let `κ` be a cardinal. The sets `A` considered here (`Large κ A`) are those in which every subset
with at least `κ` points has an accumulation point, and all of whose nonempty relatively open parts
have at least `κ` points. This file has the closure properties of this class and combines the two
rank functions of the previous file into one relatively regular closed part of a set.

## References

* I. Juhász, L. Soukup, Z. Szentmiklóssy, *Regular spaces of small extent are ω-resolvable*,
  Fund. Math. 228 (2015), 27–46.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function Cardinal Filter Topology Order

namespace TopologyByExample.OpenProblems.Resolved.ExtentResolvability

variable {X : Type} [TopologicalSpace X] {κ : Cardinal.{0}} {A B : Set X}

/-- A neighbourhood contains the closure of a smaller one. -/
theorem exists_open_closure_subset [RegularSpace X] {U : Set X} (hU : IsOpen U) {x : X}
    (hx : x ∈ U) : ∃ V, IsOpen V ∧ x ∈ V ∧ closure V ⊆ U := by
  obtain ⟨t, ht, htc, htU⟩ := exists_mem_nhds_isClosed_subset (hU.mem_nhds hx)
  exact ⟨interior t, isOpen_interior, mem_interior_iff_mem_nhds.mpr ht,
    (closure_minimal interior_subset htc).trans htU⟩

/-- Closed parts inherit the bound on the extent. -/
theorem ExtentLE.of_closed (h : ExtentLE κ A) (hBA : B ⊆ A) (hB : ∀ x ∈ A, x ∈ closure B → x ∈ B) :
    ExtentLE κ B := fun D hD hκ ↦ by
  obtain ⟨x, hx⟩ := h D (hD.trans hBA) hκ
  exact ⟨x, hB x hx.1 (closure_mono hD (acc_subset_closure A D hx)), hx.2⟩

/-- A union of few sets of small extent has small extent. -/
theorem ExtentLE.biUnion (hκ : κ.IsRegular) {ι : Type} {s : Set ι} (hs : #s < κ) {F : ι → Set X}
    (hF : ∀ i ∈ s, ExtentLE κ (F i)) : ExtentLE κ (⋃ i ∈ s, F i) := by
  intro D hD hDκ
  by_contra hne
  have h : ∀ i ∈ s, #(D ∩ F i : Set X) < κ := by
    intro i hi
    by_contra! hle
    obtain ⟨x, hx⟩ := hF i hi _ inter_subset_right hle
    exact hne ⟨x, mem_biUnion hi hx.1, hx.2.mono (principal_mono.mpr inter_subset_left)⟩
  have h' := (card_biUnion_lt_iff_forall_of_isRegular hκ hs).mpr h
  rw [← inter_iUnion₂, inter_eq_left.mpr hD] at h'
  exact hDκ.not_gt h'

/-- Every nonempty relatively open part of `A` has at least `κ` points. -/
def Dispersed (κ : Cardinal.{0}) (A : Set X) : Prop :=
  ∀ U, IsOpen U → (U ∩ A).Nonempty → κ ≤ #(U ∩ A : Set X)

/-- The class of sets of small extent and large dispersion character. -/
structure Large (κ : Cardinal.{0}) (A : Set X) : Prop where
  extent : ExtentLE κ A
  dispersed : Dispersed κ A

/-- A set that contains a relatively open dense part of itself is as dispersed as the big set. -/
theorem Dispersed.of_regular (h : Dispersed κ A) {V : Set X} (hV : IsOpen V) (hVB : V ∩ A ⊆ B)
    (hB : B ⊆ closure (V ∩ A)) : Dispersed κ B := by
  rintro U hU ⟨x, hxU, hxB⟩
  obtain ⟨y, hyU, hy⟩ := mem_closure_iff.mp (hB hxB) U hU hxU
  refine (h (U ∩ V) (hU.inter hV) ⟨y, ⟨hyU, hy.1⟩, hy.2⟩).trans (mk_le_mk_of_subset ?_)
  exact fun z hz ↦ ⟨hz.1.1, hVB ⟨hz.1.2, hz.2⟩⟩

/-- The relative closure of a relatively open part of a set in the class is in the class. -/
theorem Large.closure_inter (h : Large κ A) {V : Set X} (hV : IsOpen V) :
    Large κ (closure (V ∩ A) ∩ A) where
  extent := h.extent.of_closed inter_subset_right fun _ hx hc ↦
    ⟨closure_minimal inter_subset_left isClosed_closure hc, hx⟩
  dispersed := h.dispersed.of_regular hV (fun _ hx ↦ ⟨subset_closure hx, hx.2⟩) inter_subset_left

/-- Sets with at most one point have no accumulation points. -/
theorem acc_eq_empty_of_subsingleton [T1Space X] {D : Set X} (hD : D.Subsingleton) :
    acc B D = ∅ := by
  rw [eq_empty_iff_forall_notMem]
  rintro x ⟨_, hx⟩
  exact Set.not_infinite.mpr hD.finite (infinite_of_accPt hx)
where
  infinite_of_accPt {x : X} {D : Set X} (h : AccPt x (𝓟 D)) : D.Infinite := by
    intro hfin
    have h1 : (D \ {x})ᶜ ∈ 𝓝 x := (hfin.subset sdiff_subset).isClosed.isOpen_compl.mem_nhds
      fun h ↦ h.2 rfl
    obtain ⟨y, hy, hne⟩ := accPt_iff_nhds.mp h _ h1
    exact hy.1 ⟨hy.2, hne⟩

/-- **Frames.** A set with at most `λ` points that has no nonempty subset with infinitely many
disjoint dense subsets contains a relatively regular closed set `T` with a dense subset `D` and a
rank function such that no point of `T` is in the closure of a set of fewer than `θ` points of `T`
of larger rank, or in the closure of the points of `D` of smaller rank. -/
theorem exists_frame [RegularSpace X] {θ l : Cardinal.{0}} (hθ : θ.IsRegular) (hθl : θ ≤ l)
    {Q : Set X} (hQ : #Q ≤ l) (hne : Q.Nonempty) (hres : ∀ B ⊆ Q, B.Nonempty → ¬ Res ℕ B) :
    ∃ (V T D : Set X) (ρ : X → l.ord.cof.ord.ToType), IsOpen V ∧ (V ∩ Q).Nonempty ∧ V ∩ Q ⊆ T ∧
      T ⊆ closure (V ∩ Q) ∧ T ⊆ Q ∧ (∀ x ∈ Q, x ∈ closure T → x ∈ T) ∧ D ⊆ T ∧ T ⊆ closure D ∧
      (∀ i, #{x ∈ Q | ρ x ≤ i} < l) ∧
      (∀ x ∈ T, ∀ E ⊆ T, #E < θ → (∀ y ∈ E, ρ x < ρ y) → x ∉ closure E) ∧
      ∀ x ∈ T, x ∉ closure {z ∈ D | ρ z < ρ x} := by
  obtain ⟨U, hU, hUQ, ρ, ha, hb⟩ := exists_filtration hθ hθl hQ (hres Q subset_rfl hne)
  obtain ⟨U', hU', ⟨x, hxU', hxU, hxQ⟩, Z, hZ, hdZ, hc⟩ :=
    exists_left_separated ρ (hres (U ∩ Q) inter_subset_right hUQ)
  obtain ⟨V, hV, hxV, hVU⟩ := exists_open_closure_subset (hU'.inter hU) ⟨hxU', hxU⟩
  have hT : ∀ y ∈ closure (V ∩ Q) ∩ Q, y ∈ U' ∩ (U ∩ Q) := fun y hy ↦ by
    have := hVU (closure_mono inter_subset_left hy.1)
    exact ⟨this.1, this.2, hy.2⟩
  have hD : V ∩ Q ⊆ closure (V ∩ Z) := by
    refine Subset.trans ?_ (inter_subset_closure_inter hV hdZ)
    exact fun y hy ↦ ⟨hy.1, hT y ⟨subset_closure hy, hy.2⟩⟩
  refine ⟨V, closure (V ∩ Q) ∩ Q, V ∩ Z, ρ, hV, ⟨x, hxV, hxQ⟩, fun y hy ↦ ⟨subset_closure hy, hy.2⟩,
    inter_subset_left, inter_subset_right, fun y hy hyc ↦
      ⟨closure_minimal inter_subset_left isClosed_closure hyc, hy⟩, fun y hy ↦ ?_,
    inter_subset_left.trans (closure_minimal hD isClosed_closure), ha, fun y hy E hE ↦ ?_,
    fun y hy hyc ↦ ?_⟩
  · have := (hZ hy.2).2.2
    exact ⟨subset_closure ⟨hy.1, this⟩, this⟩
  · exact hb y ⟨subset_closure (hT y hy).2.1, hy.2⟩ E
      (hE.trans fun z hz ↦ ⟨subset_closure (hT z hz).2.1, hz.2⟩)
  · refine hc y (hT y hy) (closure_mono ?_ hyc)
    rintro z ⟨⟨_, hz⟩, hz'⟩
    exact ⟨hz, hz'⟩

/-- In a frame, small subsets of the dense set with at most one point of each rank have no
accumulation points. -/
theorem acc_eq_empty_of_injOn [T1Space X] {θ : Cardinal.{0}} {ι : Type} [LinearOrder ι] {ρ : X → ι}
    {T D : Set X} (hDT : D ⊆ T)
    (hb : ∀ x ∈ T, ∀ E ⊆ T, #E < θ → (∀ y ∈ E, ρ x < ρ y) → x ∉ closure E)
    (hc : ∀ x ∈ T, x ∉ closure {z ∈ D | ρ z < ρ x}) {E : Set X} (hE : E ⊆ D) (hi : InjOn ρ E)
    (hEθ : #E < θ) : acc T E = ∅ := by
  rw [eq_empty_iff_forall_notMem]
  intro x hx
  have hsub : E ⊆ {z ∈ E | ρ z < ρ x} ∪ ({z ∈ E | ρ x < ρ z} ∪ {z ∈ E | ρ z = ρ x}) := fun z hz ↦ by
    rcases lt_trichotomy (ρ z) (ρ x) with h | h | h
    exacts [Or.inl ⟨hz, h⟩, Or.inr (Or.inr ⟨hz, h⟩), Or.inr (Or.inl ⟨hz, h⟩)]
  have h := acc_mono T hsub hx
  rw [acc_union, acc_union] at h
  rcases h with h | h | h
  · refine hc x hx.1 (closure_mono ?_ (acc_subset_closure T _ h))
    rintro z ⟨hz, hz'⟩
    exact ⟨hE hz, hz'⟩
  · have hs : {z ∈ E | ρ x < ρ z} ⊆ E := sep_subset _ _
    exact hb x hx.1 {z ∈ E | ρ x < ρ z} (hs.trans (hE.trans hDT))
      ((mk_le_mk_of_subset hs).trans_lt hEθ) (by rintro z ⟨_, hz⟩; exact hz)
      (acc_subset_closure T _ h)
  · have hs : {z ∈ E | ρ z = ρ x}.Subsingleton := by
      rintro y ⟨hy, hy'⟩ z ⟨hz, hz'⟩
      exact hi hy hz (hy'.trans hz'.symm)
    rw [acc_eq_empty_of_subsingleton hs] at h
    exact h

end TopologyByExample.OpenProblems.Resolved.ExtentResolvability
