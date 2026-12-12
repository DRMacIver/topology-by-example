/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableClopenCovers
public import TopologyByExample.Theorems.CdhOrbits
public import TopologyByExample.Theorems.CountableOpenOrbits

/-!
# Components under a countable group with open orbits

An orbit has a minimal nonempty clopen subset by countability and compactness
for clopen covers. Homogeneity then gives a clopen neighbourhood that is
connected at each point. Another clopen cover argument yields finiteness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.HomeoGroups

open Set CdhLocallyCompact

variable {X : Type*} [TopologicalSpace X] [CountableHomeomorphismGroup X]

private theorem exists_connected_clopen [HomogeneousSpace X] [Nonempty X] :
    ∃ U : Set X, IsClopen U ∧ IsConnected U := by
  classical
  by_contra! h
  have := homogeneous_countableHomeo_countable (X := X)
  obtain ⟨e, he⟩ := exists_surjective_nat X
  let C := {U : Set X // IsClopen U ∧ U.Nonempty}
  have step (n : ℕ) (U : C) : ∃ V : C, V.val ⊆ U.val ∧ e n ∉ V.val := by
    obtain ⟨a, b, ha, hb, hna, hnb, hd, hab⟩ := U.property.1.not_isPreconnected_iff.mp
      (fun hp ↦ h U.val U.property.1 ⟨U.property.2, hp⟩)
    by_cases hx : e n ∈ a
    · exact ⟨⟨b, hb, hnb⟩, hab.symm ▸ subset_union_right, disjoint_left.mp hd hx⟩
    exact ⟨⟨a, ha, hna⟩, hab.symm ▸ subset_union_left, hx⟩
  choose nextStep hs hm using step
  let U : ℕ → C := Nat.rec ⟨univ, isClopen_univ, univ_nonempty⟩ nextStep
  have hu : Antitone (fun n ↦ (U n).val) := antitone_nat_of_succ_le fun n ↦ hs n (U n)
  choose r hr using he
  obtain ⟨t, ht⟩ := finite_clopen_subcover (fun x ↦ (U (r x + 1)).valᶜ)
    (fun x ↦ (U (r x + 1)).property.1.compl)
    (fun x hx ↦ hm (r x) (U (r x)) (mem_of_eq_of_mem (hr x) hx))
  obtain ⟨x, hx⟩ := (U (t.sup (fun z ↦ r z + 1))).property.2
  obtain ⟨z, hz, hn⟩ := mem_iUnion₂.mp (ht (mem_univ x))
  exact hn (hu (Finset.le_sup (f := fun z ↦ r z + 1) hz) hx)

private theorem component_clopen [HomogeneousSpace X] (x : X) :
    IsClopen (connectedComponent x) := by
  have : Nonempty X := ⟨x⟩
  obtain ⟨U, hu, hc⟩ := exists_connected_clopen (X := X)
  obtain ⟨y, hy⟩ := hc.nonempty
  obtain ⟨e, rfl⟩ := HomogeneousSpace.out y x
  have he : IsClopen (e '' U) := ⟨e.isClosedMap _ hu.isClosed, e.isOpenMap _ hu.isOpen⟩
  have hx := mem_image_of_mem e hy
  have eq := Subset.antisymm (he.connectedComponent_subset hx)
    ((hc.image e e.continuous.continuousOn).subset_connectedComponent hx)
  rwa [eq]

variable [OpenOrbitsSpace X]

private theorem orbit_components (p : X) :
    (connectedComponent '' orbit p).Finite ∧ ∀ y ∈ orbit p, IsClopen (connectedComponent y) := by
  have ho : IsClopen (orbit p) :=
    CdhOrbits.isClopen_of_invariant (fun e _ ↦ (map_mem_orbit_iff e).symm)
  have := countableHomeo_of_isClopen ho
  have := CdhOrbits.homogeneous_orbit p
  have h (x : orbit p) : IsOpen (Subtype.val '' connectedComponent x) :=
    ho.isOpen.isOpenMap_subtypeVal _ (component_clopen x).isOpen
  have hs (x : orbit p) : Subtype.val '' connectedComponent x ⊆ connectedComponent x.val :=
    continuous_subtypeVal.image_connectedComponent_subset x
  constructor
  · obtain ⟨s, hs'⟩ := finite_clopen_subcover connectedComponent
      (component_clopen (X := orbit p)) (fun _ ↦ mem_connectedComponent)
    refine (s.finite_toSet.image (fun x ↦ connectedComponent x.val)).subset ?_
    rintro _ ⟨y, hy, rfl⟩
    obtain ⟨x, hx, hyx⟩ := mem_iUnion₂.mp (hs' (mem_univ (⟨y, hy⟩ : orbit p)))
    exact ⟨x, hx, connectedComponent_eq (hs x (mem_image_of_mem _ hyx))⟩
  intro y hy
  refine ⟨isClosed_connectedComponent, isOpen_iff_forall_mem_open.mpr fun z hz ↦ ?_⟩
  let w : orbit p := ⟨z, ho.connectedComponent_subset hy hz⟩
  rw [connectedComponent_eq hz]
  exact ⟨_, hs w, h w, mem_image_of_mem _ (mem_connectedComponent (x := w))⟩

/-- A countable homeomorphism group with open orbits gives finitely many clopen components. -/
theorem finite_clopen_components_of_countableHomeo_openOrbits :
    (range (connectedComponent : X → Set X)).Finite ∧
      ∀ x : X, IsClopen (connectedComponent x) := by
  obtain ⟨s, hs, hcov⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.mp
    (finitelyManyOrbits_of_countableHomeo_openOrbits (X := X))
  refine ⟨(hs.biUnion (fun p _ ↦ (orbit_components p).1)).subset ?_,
    fun x ↦ (orbit_components x).2 x (mem_orbit_self x)⟩
  rintro _ ⟨x, rfl⟩
  obtain ⟨p, hp, hx⟩ := hcov x
  exact mem_iUnion₂.mpr ⟨p, hp, mem_image_of_mem _ hx⟩

/-- A totally disconnected space with countable homeomorphism group and open orbits is finite. -/
theorem finite_of_countableHomeo_openOrbits_totallyDisconnected [TotallyDisconnectedSpace X] :
    Finite X := by
  have : DiscreteTopology X := by
    rw [discreteTopology_iff_isOpen_singleton]
    intro x
    rw [← connectedComponent_eq_singleton]
    exact (finite_clopen_components_of_countableHomeo_openOrbits.2 x).isOpen
  exact discrete_countableHomeo_finite

end TopologyByExample.HomeoGroups
