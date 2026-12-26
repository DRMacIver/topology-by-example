/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrbitRepetitionTruncations
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Compactness of spaces of repeated orbits

In a Hausdorff power, a compact neighbourhood contains the limits of
all sufficiently close truncations. An eventually constant limit forces
the factor to have just one orbit.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrbitRepetition

variable {X : Type*} [TopologicalSpace X]

/-- When the factor is homogeneous every tuple repeats all orbits. -/
theorem repeats_of_homogeneous (h : HomogeneousSpace X) (y : ℕ → X) : Repeats y := by
  intro q
  obtain ⟨p, rfl⟩ := Quotient.exists_rep q
  exact infinite_univ.mono fun i _ ↦ orbit_eq_iff.mpr (h.out (y i) p)

/-- An eventually constant tuple can occur only for a homogeneous factor. -/
theorem homogeneous_of_tail {u : ℕ → X} (hu : Repeats u) {F : Set ℕ} (hf : F.Finite)
    {a : X} (ha : ∀ i ∉ F, u i = a) : HomogeneousSpace X := by
  have he (b : X) : orbit a = orbit b := by
    obtain ⟨n, hn, hn'⟩ := ((hu (orbit b)).sdiff hf).nonempty
    rw [← ha n hn']
    exact hn
  exact ⟨fun b c ↦ orbit_eq_iff.mp ((he b).symm.trans (he c))⟩

/-- A single compact neighbourhood forces the two compactness conditions. -/
theorem compact_homogeneous_of_nhds [T2Space X] {K : Set (Space X)} (hk : IsCompact K)
    {x : Space X} (hx : K ∈ 𝓝 x) : CompactSpace X ∧ HomogeneousSpace X := by
  constructor
  · obtain ⟨i, hi⟩ := exists_line x hx
    have he : project i '' K = univ :=
      eq_univ_of_forall fun a ↦ ⟨_, hi a, project_line x i a⟩
    exact isCompact_univ_iff.mp (he ▸ hk.image (continuous_project i))
  obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hx
  obtain ⟨V, hv, rfl⟩ := (isOpen_induced_iff (f := (Subtype.val : Space X → ℕ → X))).mp ho
  obtain ⟨F, u, hf, hs⟩ := isOpen_pi_iff.mp hv x.val hx
  let y (i : ℕ) := if i ∈ F then x.val i else x.val 0
  have hy : y ∈ V := hs fun i hi ↦ by
    rw [show y i = x.val i from ite_eq_left hi]
    exact (hf i hi).2
  have ht := tendsto_truncate_val x y
  have hm : y ∈ Subtype.val '' K :=
    (hk.image continuous_subtypeVal).isClosed.mem_of_tendsto ht <|
      (ht.eventually (hv.mem_nhds hy)).mono fun n hn ↦ ⟨truncate x n y, hu hn, rfl⟩
  obtain ⟨z, _, hz⟩ := hm
  have hr : Repeats y := hz ▸ z.property
  exact homogeneous_of_tail hr F.finite_toSet (a := x.val 0) fun _ hi ↦ ite_eq_right hi

/-- In the homogeneous case the full countable product gives compactness. -/
theorem compact [CompactSpace X] (h : HomogeneousSpace X) : CompactSpace (Space X) := by
  let f : (ℕ → X) → Space X := fun y ↦ ⟨y, repeats_of_homogeneous h y⟩
  have hs : Function.Surjective f := fun y ↦ ⟨y.val, rfl⟩
  exact hs.compactSpace (continuous_id.subtype_mk _)

variable [T2Space X]

/-- Exact compactness criterion for Hausdorff factors. -/
theorem compact_iff [Nonempty (Space X)] :
    CompactSpace (Space X) ↔ CompactSpace X ∧ HomogeneousSpace X := by
  obtain ⟨x⟩ := ‹Nonempty (Space X)›
  exact ⟨fun _ ↦ compact_homogeneous_of_nhds isCompact_univ (univ_mem (f := 𝓝 x)),
    fun ⟨_, h⟩ ↦ compact h⟩

/-- Otherwise there are no compact neighbourhoods. -/
theorem nowhereLocallyCompact (h : ¬ (CompactSpace X ∧ HomogeneousSpace X)) :
    NowhereLocallyCompactSpace (Space X) := by
  refine ⟨fun K hk ↦ eq_empty_iff_forall_notMem.mpr fun x hx ↦ h ?_⟩
  exact compact_homogeneous_of_nhds hk (mem_interior_iff_mem_nhds.mp hx)

end TopologyByExample.OrbitRepetition
