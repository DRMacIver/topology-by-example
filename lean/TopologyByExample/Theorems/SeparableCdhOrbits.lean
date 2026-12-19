/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.TinyBundle030

/-!
# Separable countable dense homogeneous spaces have open orbits

Every homeomorphism orbit of a separable countable dense homogeneous space is open, with no
separation axiom and no tightness hypothesis. Consequently a connected separable countable dense
homogeneous space is homogeneous.

The proof fixes a countable dense set `A` and an orbit `O` (`CdhLocallyCompact.orbit`).

1. Every countable dense set meets every orbit: a homeomorphism carrying `A` onto `A ∪ {x}` moves
   a point of `A` to `x`.
2. Hence `A ∖ O` is not dense, and `V = X ∖ closure (A ∖ O)` is a nonempty open set whose points
   of `A` all lie in `O`.
3. If `O` had empty interior, `V ∖ O` would be dense in `V`. Around each `z ∈ V ∖ O` a translate
   of the analogous set for the orbit of `z` gives an open neighbourhood `U z` of `z` together
   with a countable set `C z ⊆ orbit z` dense in it. Countably many of the `U z`, indexed by the
   points of `A` lying in their union, already have dense union in `V`. Together with `A ∖ O`
   the corresponding sets `C z` form a countable dense set missing `O`, contradicting step 1.
4. An orbit with nonempty interior is open, since its translates of an interior point cover it.

This removes the countable-tightness hypothesis of `TightCdhOrbits.openOrbits`, which follows from
`SeparableCdhOrbits.openOrbits`.

## Main declarations

* `TopologyByExample.SeparableCdhOrbits.openOrbits`: separable countable dense homogeneous spaces
  have open orbits.
* `TopologyByExample.SeparableCdhOrbits.homogeneousSpace`: a preconnected separable countable dense
  homogeneous space is homogeneous.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.SeparableCdhOrbits

open CdhLocallyCompact (orbit mem_orbit_of_mem_orbit map_mem_orbit mem_orbit_self)

universe u

variable {X : Type u} [TopologicalSpace X]

/-- The open set of points away from the part of `A` outside the orbit of `x`. -/
def core (A : Set X) (x : X) : Set X := (closure (A \ orbit x))ᶜ

theorem isOpen_core (A : Set X) (x : X) : IsOpen (core A x) := isClosed_closure.isOpen_compl

theorem inter_core_subset (A : Set X) (x : X) : A ∩ core A x ⊆ orbit x := by
  intro a ⟨ha, hV⟩
  by_contra hax
  exact hV (subset_closure ⟨ha, hax⟩)

/-- An orbit with nonempty interior is open. -/
theorem isOpen_orbit_of_nonempty_interior {x : X} (h : (interior (orbit x)).Nonempty) :
    IsOpen (orbit x) := by
  obtain ⟨z, hz⟩ := h
  obtain ⟨e, he⟩ := interior_subset hz
  refine isOpen_iff_mem_nhds.mpr fun y hy ↦ ?_
  obtain ⟨g, rfl⟩ := hy
  let f := e.symm.trans g
  have hmap := f.isOpenMap.image_mem_nhds (mem_interior_iff_mem_nhds.mp hz)
  rw [show f z = g x by simp [f, ← he]] at hmap
  refine Filter.mem_of_superset hmap ?_
  rintro _ ⟨w, hw, rfl⟩
  exact map_mem_orbit f hw

variable [CountableDenseHomogeneousSpace X]

/-- Every countable dense set meets every orbit. -/
theorem exists_mem_orbit {A : Set X} (hA : A.Countable) (hd : Dense A) (x : X) :
    ∃ a ∈ A, a ∈ orbit x := by
  obtain ⟨f, hf⟩ := CountableDenseHomogeneousSpace.out A (insert x A) hA hd (hA.insert x)
    (hd.mono (subset_insert x A))
  obtain ⟨a, ha, hax⟩ := (show x ∈ f '' A by rw [hf]; exact mem_insert _ _)
  exact ⟨a, ha, mem_orbit_of_mem_orbit ⟨f, hax⟩ (mem_orbit_self x)⟩

theorem core_nonempty {A : Set X} (hA : A.Countable) (x : X) :
    (core A x).Nonempty := by
  by_contra h
  obtain ⟨a, ha, hax⟩ := exists_mem_orbit (hA.mono sdiff_subset)
    (dense_iff_closure_eq.mpr (compl_empty_iff.mp (not_nonempty_iff_eq_empty.mp h))) x
  exact ha.2 hax

variable [SeparableSpace X]

/-- Every orbit of a separable countable dense homogeneous space has nonempty interior. -/
theorem interior_orbit_nonempty (x : X) : (interior (orbit x)).Nonempty := by
  obtain ⟨A, hA, hd⟩ := exists_countable_dense X
  by_contra hint
  rw [not_nonempty_iff_eq_empty] at hint
  set V := core A x
  set Z := V \ orbit x
  -- `Z` is dense in `V`, because no nonempty open subset of `V` lies inside the orbit.
  have hVZ : V ⊆ closure Z := by
    intro y hy
    rw [mem_closure_iff]
    intro P hP hyP
    by_contra hPZ
    have hsub : P ∩ V ⊆ orbit x := fun w hw ↦ by
      by_contra hwx
      exact hPZ ⟨w, hw.1, hw.2, hwx⟩
    have := interior_maximal hsub (hP.inter (isOpen_core A x))
    rw [hint] at this
    exact this ⟨hyP, hy⟩
  -- Around each point `z` a translate of `A ∩ core A z` is a countable subset of the orbit of `z`
  -- dense in an open neighbourhood `U z` of `z`.
  have hex : ∀ z : X, ∃ h : X ≃ₜ X, z ∈ h '' core A z := fun z ↦ by
    obtain ⟨a, haV, ha⟩ := hd.inter_open_nonempty _ (isOpen_core A z) (core_nonempty hA z)
    obtain ⟨e, he⟩ := inter_core_subset A z ⟨ha, haV⟩
    exact ⟨e.symm, a, haV, by rw [← he, e.symm_apply_apply]⟩
  choose h hzU using hex
  let U : X → Set X := fun z ↦ h z '' core A z
  let C : X → Set X := fun z ↦ h z '' (A ∩ core A z)
  have hUo : ∀ z, IsOpen (U z) := fun z ↦ (h z).isOpenMap _ (isOpen_core A z)
  have hUC : ∀ z, U z ⊆ closure (C z) := fun z ↦ by
    simp only [U, C, ← (h z).image_closure]
    exact image_mono (inter_comm A _ ▸ (hd.open_subset_closure_inter (isOpen_core A z)))
  have hCO : ∀ z, z ∉ orbit x → Disjoint (C z) (orbit x) := fun z hz ↦ by
    refine disjoint_left.mpr ?_
    rintro _ ⟨a, ha, rfl⟩ hax
    have haz : a ∈ orbit z := inter_core_subset A z ha
    exact hz (mem_orbit_of_mem_orbit (map_mem_orbit (h z) haz) hax)
  -- Countably many of the `U z` suffice: index them by the points of `A` in their union.
  let G := ⋃ z ∈ Z, U z
  have hG : IsOpen G := isOpen_biUnion fun z _ ↦ hUo z
  have hpick : ∀ a ∈ A ∩ G, ∃ z ∈ Z, a ∈ U z := fun a ha ↦ by
    simpa only [G, mem_iUnion₂, exists_prop] using ha.2
  choose! k hkZ hkU using hpick
  let Cs := ⋃ a ∈ A ∩ G, C (k a)
  have hCs : Cs.Countable :=
    (hA.mono inter_subset_left).biUnion fun a _ ↦ (hA.mono inter_subset_left).image _
  have hAG : A ∩ G ⊆ closure Cs := fun a ha ↦
    closure_mono (subset_biUnion_of_mem (u := fun a ↦ C (k a)) ha) (hUC _ (hkU a ha))
  have hVCs : V ⊆ closure Cs := by
    calc V ⊆ closure Z := hVZ
      _ ⊆ closure G := closure_mono fun z hz ↦ mem_biUnion hz (hzU z)
      _ ⊆ closure (closure (G ∩ A)) := closure_mono (hd.open_subset_closure_inter hG)
      _ ⊆ closure Cs := by
        rw [closure_closure, inter_comm]
        exact closure_minimal hAG isClosed_closure
  -- `(A ∖ orbit x) ∪ Cs` is a countable dense set missing the orbit of `x`.
  have hB : Dense ((A \ orbit x) ∪ Cs) := by
    refine dense_iff_closure_eq.mpr (eq_univ_of_forall fun y ↦ ?_)
    rw [closure_union]
    by_cases hy : y ∈ closure (A \ orbit x)
    · exact Or.inl hy
    · exact Or.inr (hVCs hy)
  obtain ⟨b, hb, hbx⟩ := exists_mem_orbit ((hA.mono sdiff_subset).union hCs) hB x
  rcases hb with hb | hb
  · exact hb.2 hbx
  · obtain ⟨a, ha, hbC⟩ := mem_iUnion₂.mp hb
    exact disjoint_left.mp (hCO (k a) (hkZ a ha).2) hbC hbx

/-- **Separable countable dense homogeneous spaces have open orbits.** No separation axiom or
tightness hypothesis is needed. -/
theorem openOrbits : OpenOrbitsSpace X :=
  ⟨fun x ↦ isOpen_orbit_of_nonempty_interior (interior_orbit_nonempty x)⟩

/-- A preconnected separable countable dense homogeneous space is homogeneous. -/
theorem homogeneousSpace [PreconnectedSpace X] : HomogeneousSpace X :=
  haveI := openOrbits (X := X)
  HomeoGroups.openOrbits_connected_homogeneous

end TopologyByExample.SeparableCdhOrbits
