/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.SparseTwin024

/-!
# A large pseudoradial semiregular space

Let `D` be the set of points of the independent-family space on an infinite set `α`. Each `S ⊆ α`
gives a subset of `D`, and these subsets are independent. Add to `D` one point for each family of
subsets of `α`. The points of `D` are isolated, and the neighbourhoods of a family `y` are given by
the finite subfamilies of `y`.

The space is `T₀` and semiregular, and `D` is a dense set with `#α` points. The space has
`2 ^ 2 ^ #α` points. It is pseudoradial: every infinite family is the limit of an increasing
transfinite sequence of families of smaller size.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology Cardinal

universe u

namespace TopologyByExample

/-- An independent family with a further point for each family of its members. -/
inductive IndependentPowerset (α : Type u) : Type u where
  /-- An isolated point. -/
  | point (d : IndependentFamilySpace α)
  /-- A family of subsets of `α`. -/
  | family (y : Set (Set α))

namespace IndependentPowerset

variable {α : Type u}

/-- The sets of the independent family that contain a point. -/
def trace : IndependentPowerset α → Set (Set α)
  | point d => {S | d ∈ IndependentFamilySpace.basicSet S}
  | family y => y

/-- The basic open set of a finite family. -/
def basic (F : Finset (Set α)) : Set (IndependentPowerset α) := {p | ↑F ⊆ trace p}

theorem basic_mono {F G : Finset (Set α)} (h : F ⊆ G) : basic G ⊆ basic F :=
  fun _ hp ↦ (Finset.coe_subset.mpr h).trans hp

instance : TopologicalSpace (IndependentPowerset α) where
  IsOpen U := ∀ y, family y ∈ U → ∃ F : Finset (Set α), ↑F ⊆ y ∧ basic F ⊆ U
  isOpen_univ _ _ := ⟨∅, by simp, subset_univ _⟩
  isOpen_inter U V hU hV y hy := by
    classical
    obtain ⟨F, hF, hFU⟩ := hU y hy.1
    obtain ⟨G, hG, hGV⟩ := hV y hy.2
    exact ⟨F ∪ G, by simp [hF, hG], subset_inter
      ((basic_mono Finset.subset_union_left).trans hFU)
      ((basic_mono Finset.subset_union_right).trans hGV)⟩
  isOpen_sUnion 𝒰 h y := by
    rintro ⟨U, hU, hy⟩
    obtain ⟨F, hF, hFU⟩ := h U hU y hy
    exact ⟨F, hF, hFU.trans (subset_sUnion_of_mem hU)⟩

theorem isOpen_iff {U : Set (IndependentPowerset α)} :
    IsOpen U ↔ ∀ y, family y ∈ U → ∃ F : Finset (Set α), ↑F ⊆ y ∧ basic F ⊆ U := Iff.rfl

theorem isOpen_basic (F : Finset (Set α)) : IsOpen (basic F) :=
  isOpen_iff.mpr fun _ hy ↦ ⟨F, hy, Subset.rfl⟩

theorem isOpen_singleton_point (d : IndependentFamilySpace α) : IsOpen {point d} :=
  isOpen_iff.mpr fun _ hy ↦ nomatch hy

theorem hasBasis_nhds_family (y : Set (Set α)) :
    (𝓝 (family y)).HasBasis (fun F : Finset (Set α) ↦ ↑F ⊆ y) basic := by
  refine ⟨fun V ↦ ⟨fun hV ↦ ?_, fun ⟨F, hF, h⟩ ↦ mem_of_superset
    ((isOpen_basic F).mem_nhds hF) h⟩⟩
  obtain ⟨U, hUV, hU, hy⟩ := mem_nhds_iff.mp hV
  obtain ⟨F, hF, h⟩ := isOpen_iff.mp hU y hy
  exact ⟨F, hF, h.trans hUV⟩

theorem exists_point_mem_basic (F : Finset (Set α)) {T : Set α} (hT : T ∉ F) :
    ∃ d, point d ∈ basic F ∧ T ∉ trace (point d) := by
  obtain ⟨d, h, h'⟩ := IndependentFamilySpace.exists_mem_basicSet_notMem F hT
  exact ⟨d, fun S hS ↦ h S hS, h'⟩

theorem exists_notMem [Infinite α] (F : Finset (Set α)) : ∃ T, T ∉ F :=
  Infinite.exists_notMem_finset F

/-- The isolated points are dense. -/
theorem dense_range_point [Infinite α] : Dense (range (point : _ → IndependentPowerset α)) := by
  rintro (d | y)
  · exact subset_closure (mem_range_self d)
  · refine (mem_closure_iff_nhds_basis (hasBasis_nhds_family y)).mpr fun F _ ↦ ?_
    obtain ⟨T, hT⟩ := exists_notMem F
    obtain ⟨d, hd, -⟩ := exists_point_mem_basic F hT
    exact ⟨_, mem_range_self d, hd⟩

instance instT0Space : T0Space (IndependentPowerset α) := by
  refine ⟨fun p q h ↦ ?_⟩
  rcases p with d | y
  · exact (h.mem_open_iff (isOpen_singleton_point d)).mp rfl |>.symm
  rcases q with d | z
  · exact (h.mem_open_iff (isOpen_singleton_point d)).mpr rfl
  · congr 1
    ext S
    simpa [basic, trace] using h.mem_open_iff (isOpen_basic {S})

theorem interior_closure_basic (F : Finset (Set α)) :
    interior (closure (basic F)) = basic F := by
  refine Subset.antisymm ?_ (interior_maximal subset_closure (isOpen_basic F))
  have hp (d) (h : point d ∈ closure (basic F)) : point d ∈ basic F := by
    obtain ⟨q, rfl, hq⟩ := mem_closure_iff.mp h _ (isOpen_singleton_point d) rfl
    exact hq
  rintro (d | y) h
  · exact hp d (interior_subset h)
  · obtain ⟨G, hG, hGF⟩ := isOpen_iff.mp isOpen_interior y h
    intro T hT
    by_contra hTy
    obtain ⟨d, hd, hdT⟩ := exists_point_mem_basic G fun hTG ↦ hTy (hG hTG)
    exact hdT (hp d (interior_subset (hGF hd)) hT)

theorem interior_closure_point [Infinite α] (d : IndependentFamilySpace α) :
    interior (closure {point d}) = {point d} := by
  classical
  refine Subset.antisymm ?_ (interior_maximal subset_closure (isOpen_singleton_point d))
  have hp (e) (h : point e ∈ closure {point d}) : e = d := by
    obtain ⟨q, rfl, hq⟩ := mem_closure_iff.mp h _ (isOpen_singleton_point e) rfl
    simpa using hq
  rintro (e | y) h
  · rw [hp e (interior_subset h)]
    rfl
  · obtain ⟨G, -, hGd⟩ := isOpen_iff.mp isOpen_interior y h
    obtain ⟨S, hS⟩ := exists_notMem G
    obtain ⟨T, hT⟩ := exists_notMem (insert S G)
    obtain ⟨e, he, heS⟩ := exists_point_mem_basic G hS
    obtain ⟨e', he', -⟩ := exists_point_mem_basic (insert S G) hT
    have h1 := hp e (interior_subset (hGd he))
    have h2 := hp e' (interior_subset (hGd (basic_mono (Finset.subset_insert S G) he')))
    exact absurd (he' (Finset.mem_insert_self S G)) (by rwa [h2, ← h1])

instance instSemiregularSpace [Infinite α] : SemiregularSpace (IndependentPowerset α) := by
  refine ⟨TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds
    (fun U hU ↦ hU ▸ isOpen_interior) ?_⟩
  rintro (d | y) U hy hU
  · exact ⟨_, interior_closure_point d, rfl, singleton_subset_iff.mpr hy⟩
  · obtain ⟨F, hF, h⟩ := isOpen_iff.mp hU y hy
    exact ⟨_, interior_closure_basic F, hF, h⟩

/-- The empty family has only one neighbourhood, so the space is compact. -/
instance instCompactSpace : CompactSpace (IndependentPowerset α) := by
  refine ⟨isCompact_of_finite_subcover fun {ι} U hU h ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp (h (mem_univ (family ∅)))
  obtain ⟨F, hF, hFi⟩ := isOpen_iff.mp (hU i) ∅ hi
  refine ⟨{i}, fun p _ ↦ mem_iUnion₂.mpr ⟨i, Finset.mem_singleton_self i, hFi ?_⟩⟩
  exact hF.trans (empty_subset _)

/-- A point converges to every subfamily of its trace. -/
theorem pure_le_nhds_family {p : IndependentPowerset α} {w : Set (Set α)} (h : w ⊆ trace p) :
    pure p ≤ 𝓝 (family w) :=
  (hasBasis_nhds_family w).ge_iff.mpr fun _ hF ↦ hF.trans h

theorem family_mem {A : Set (IndependentPowerset α)} (hA : RadialMore.ChainClosed A)
    {p : IndependentPowerset α} (hp : p ∈ A) {w : Set (Set α)} (h : w ⊆ trace p) :
    family w ∈ A :=
  hA.mem (I := Unit) (f := fun _ ↦ p) (fun _ ↦ hp)
    (tendsto_const_pure.mono_right (pure_le_nhds_family h))

/-- If a radially closed set contains the finite subfamilies of `y`, it contains `y`. -/
theorem family_mem_of_finite {A : Set (IndependentPowerset α)} (hA : RadialMore.ChainClosed A)
    {y : Set (Set α)} (h : ∀ w ⊆ y, w.Finite → family w ∈ A) : family y ∈ A := by
  suffices H : ∀ κ : Cardinal.{u}, ∀ w ⊆ y, #w = κ → family w ∈ A from H _ y Subset.rfl rfl
  intro κ
  induction κ using WellFoundedLT.induction with
  | ind κ ih =>
  intro w hw hκ
  by_cases hf : w.Finite
  · exact h w hw hf
  have hinf : ℵ₀ ≤ κ := by
    rw [← hκ]
    exact aleph0_le_mk_iff.mpr (infinite_coe_iff.mpr hf)
  let I := κ.ord.ToType
  have hI : #I = κ := by simp [I]
  obtain ⟨e⟩ : Nonempty (I ≃ w) := Cardinal.eq.mp (hI.trans hκ.symm)
  have : Nonempty I := mk_ne_zero_iff.mp (hI ▸ (aleph0_pos.trans_le hinf).ne')
  let c : I → Set (Set α) := fun i ↦ (fun j ↦ (e j).val) '' Iic i
  have hcw (i : I) : c i ⊆ w := by
    rintro _ ⟨j, -, rfl⟩
    exact (e j).property
  have hc (i : I) : #(c i) < κ := by
    refine mk_image_le.trans_lt ?_
    rw [← insert_Iio]
    refine (mk_insert_le).trans_lt (add_lt_of_lt hinf ?_ (one_lt_aleph0.trans_le hinf))
    simpa only [hI] using mk_Iio_lt i (by simp [I])
  refine hA.mem (f := fun i ↦ family (c i))
    (fun i ↦ ih _ (hc i) _ ((hcw i).trans hw) rfl) ?_
  refine (hasBasis_nhds_family w).tendsto_right_iff.mpr fun F hF ↦ ?_
  have : ∀ S ∈ F, ∀ᶠ i in atTop, S ∈ c i := by
    intro S hS
    refine (eventually_ge_atTop (e.symm ⟨S, hF hS⟩)).mono fun i hi ↦ ?_
    exact ⟨_, hi, by simp⟩
  exact ((Finset.eventually_all F).mpr this).mono fun i hi S hS ↦ hi S hS

instance instPseudo : RadialMore.Pseudo (IndependentPowerset α) := by
  refine ⟨fun A hA ↦ isClosed_of_closure_subset ?_⟩
  rintro (d | y) h
  · obtain ⟨q, rfl, hq⟩ := mem_closure_iff.mp h _ (isOpen_singleton_point d) rfl
    exact hq
  · refine family_mem_of_finite hA fun w hw hf ↦ ?_
    obtain ⟨p, hpA, hp⟩ := (mem_closure_iff_nhds_basis (hasBasis_nhds_family y)).mp h hf.toFinset
      (by simpa using hw)
    exact family_mem hA hpA (by simpa [basic] using hp)

/-- The density is at most the size of the underlying set. -/
theorem density_le [Infinite α] : Cardinals.density (IndependentPowerset α) ≤ #α := by
  refine (Cardinals.density_le_iff (aleph0_le_mk α)).mpr ⟨_, dense_range_point, ?_⟩
  exact mk_range_le.trans (IndependentFamilySpace.mk_eq α).le

/-- The space has more than `2 ^ #α` points. -/
theorem two_power_lt_mk : 2 ^ #α < #(IndependentPowerset α) := by
  refine (cantor (2 ^ #α)).trans_le ?_
  have h : #(Set (Set α)) ≤ #(IndependentPowerset α) :=
    mk_le_of_injective (f := family) fun _ _ h ↦ by injection h
  simpa only [mk_set] using h

end IndependentPowerset

/-- The independent powerset over a set of size `𝔠`. -/
abbrev ContinuumIndependentPowerset : Type := IndependentPowerset (Set ℕ)

namespace ContinuumIndependentPowerset

theorem t0Space : T0Space ContinuumIndependentPowerset := inferInstance

theorem semiregularSpace : SemiregularSpace ContinuumIndependentPowerset := inferInstance

theorem pseudoradial : RadialMore.Pseudo ContinuumIndependentPowerset := inferInstance

theorem compactSpace : CompactSpace ContinuumIndependentPowerset := inferInstance

theorem density_le_continuum : Cardinals.density ContinuumIndependentPowerset ≤ 𝔠 := by
  simpa using IndependentPowerset.density_le (α := Set ℕ)

theorem not_mk_le : ¬ #ContinuumIndependentPowerset ≤ 2 ^ 𝔠 := by
  simpa using IndependentPowerset.two_power_lt_mk (α := Set ℕ)

instance nonempty : Nonempty ContinuumIndependentPowerset := ⟨.family ∅⟩

end ContinuumIndependentPowerset

end TopologyByExample
