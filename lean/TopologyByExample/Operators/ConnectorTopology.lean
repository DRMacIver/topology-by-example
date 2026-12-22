/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Operators.ConnectorExtension
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.Connectedness

/-!
# Local properties and paths in connector extensions

All points have an isolated point in every neighbourhood. At an original point
or a connector, adjoining a fixed finite set to a local base downstairs gives a
local base upstairs.

Written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.ConnectorExtension

variable {X : Type*} [TopologicalSpace X]

private theorem hub_open : IsOpen ({hub} : Set (ConnectorExtension X)) := by
  simpa [sheet] using (open_sheet (isOpen_empty (X := X)))

private theorem pole_open : IsOpen ({pole} : Set (ConnectorExtension X)) := by
  refine ⟨?_, by simp⟩
  convert isOpen_empty (X := X) using 1
  ext
  simp

theorem isolated : HasIsolatedPoint (ConnectorExtension X) := ⟨hub, hub_open⟩

private theorem witness (z : ConnectorExtension X) :
    ∃ t, IsOpen ({t} : Set (ConnectorExtension X)) ∧ t ⤳ z := by
  cases z with
  | tip x => exact ⟨_, open_tip x, specializes_rfl⟩
  | base x => exact ⟨_, hub_open, specializes_iff_forall_open.mpr fun _ h ↦ h.2.1 x⟩
  | gate x => exact ⟨_, pole_open, specializes_iff_forall_open.mpr fun _ h hx ↦ (h.2.2 x hx).2.1⟩
  | hub => exact ⟨_, hub_open, specializes_rfl⟩
  | pole => exact ⟨_, pole_open, specializes_rfl⟩

theorem baire : BaireSpace (ConnectorExtension X) := by
  refine ⟨fun f _ hd ↦ dense_iff_inter_open.mpr fun U hu hU ↦ ?_⟩
  obtain ⟨z, hz⟩ := hU
  obtain ⟨t, ho, ht⟩ := witness z
  exact ⟨t, ht.mem_open hu hz, mem_iInter.mpr fun n ↦ (hd n).mem_of_isOpen_singleton ho⟩

theorem piCharacter : CountablePiCharacter (ConnectorExtension X) := by
  constructor
  intro z
  obtain ⟨t, ho, ht⟩ := witness z
  refine ⟨{{t}}, ⟨?_, fun _ h hz ↦ ⟨_, rfl, singleton_subset_iff.mpr (ht.mem_open h hz)⟩⟩,
    countable_singleton _⟩
  rintro _ rfl
  exact ⟨ho, singleton_nonempty _⟩

theorem not_semiregular [Nonempty X] : ¬SemiregularSpace (ConnectorExtension X) := by
  intro h
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨V, hv, hm, hs⟩ := h.isTopologicalBasis.exists_subset_of_mem_open
    (mem_singleton (hub : ConnectorExtension X)) hub_open
  change interior (closure V) = V at hv
  have hi : base x ∈ interior (closure V) := by
    refine mem_interior_iff_mem_nhds.mpr (mem_of_superset
      ((open_sheet isOpen_univ).mem_nhds (show base x ∈ sheet univ by simp [sheet])) ?_)
    rintro _ (rfl | ⟨y, _, rfl⟩)
    · exact subset_closure hm
    · exact mem_closure_iff.mpr fun _ hu hy ↦ ⟨hub, hu.2.1 y hy, hm⟩
  rw [hv] at hi
  exact absurd (hs hi) (by simp)

theorem not_t1 [Nonempty X] : ¬T1Space (ConnectorExtension X) := by
  intro _
  obtain ⟨x⟩ := ‹Nonempty X›
  have h : hub ⤳ base x := specializes_iff_forall_open.mpr fun _ h ↦ h.2.1 x
  exact absurd (specializes_iff_eq.mp h) (by simp)

theorem fixed [T1Space X] [Nontrivial X] :
    HomeomorphismFixedPointProperty (ConnectorExtension X) := by
  constructor
  intro f
  obtain ⟨g, rfl⟩ := lift_surjective f
  exact ⟨hub, rfl⟩

theorem paths [Nonempty X] : PathPreconnectedSpace (ConnectorExtension X) := by
  have step {p q : ConnectorExtension X}
      (h : ∀ U : Set (ConnectorExtension X), IsOpen U → p ∈ U → q ∈ U) : Joined p q :=
    ((specializes_iff_forall_open.mpr h).joinedIn (mem_univ _) (mem_univ _)).joined.symm
  have hg (x : X) : Joined (gate x) hub :=
    step fun _ h hx ↦ h.2.1 x (h.2.2 x hx).1
  have connect (p : ConnectorExtension X) : Joined p hub := by
    cases p with
    | base x => exact step fun _ h ↦ h.2.1 x
    | gate x => exact hg x
    | tip x => exact (step (p := gate x) fun _ h hx ↦ (h.2.2 x hx).2.2).symm.trans (hg x)
    | hub => exact Joined.refl _
    | pole =>
      obtain ⟨x⟩ := ‹Nonempty X›
      exact (step (p := gate x) fun _ h hx ↦ (h.2.2 x hx).2.1).symm.trans (hg x)
  exact ⟨fun p q ↦ (connect p).trans (connect q).symm⟩

private theorem base_nhds (x : X) :
    𝓝 (base x) = Filter.map base (𝓝 x) ⊔ pure hub := by
  ext U
  rw [mem_sup, Filter.mem_map, mem_pure]
  constructor
  · intro hu
    obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
    exact ⟨mem_of_superset (ho.1.mem_nhds hx) (preimage_mono hv), hv (ho.2.1 x hx)⟩
  rintro ⟨hu, hh⟩
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
  refine mem_of_superset ((open_sheet ho).mem_nhds (.inr (mem_image_of_mem _ hx))) ?_
  exact insert_subset hh (image_subset_iff.mpr hv)

private theorem gate_nhds (x : X) :
    𝓝 (gate x) = 𝓝 (base x) ⊔ 𝓟 {gate x, pole, tip x} := by
  ext U
  rw [mem_sup, mem_principal]
  constructor
  · intro hu
    obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
    obtain ⟨a, b, c⟩ := ho.2.2 x hx
    exact ⟨mem_of_superset (ho.mem_nhds a) hv,
      insert_subset (hv hx) (insert_subset (hv b) (singleton_subset_iff.mpr (hv c)))⟩
  rintro ⟨hu, hs⟩
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
  have hw : IsOpen (V ∪ {gate x, pole, tip x}) := by
    refine ⟨?_, ?_, ?_⟩
    · convert ho.1 using 1
      ext
      simp
    · intro y hy
      exact Or.inl (ho.2.1 y (by simpa using hy))
    · rintro y (hy | hy)
      · obtain ⟨a, b, c⟩ := ho.2.2 y hy
        exact ⟨Or.inl a, Or.inl b, Or.inl c⟩
      · obtain rfl : y = x := by simpa using hy
        exact ⟨Or.inl hx, by simp⟩
  exact mem_of_superset (hw.mem_nhds (by simp)) (union_subset hv hs)

theorem firstCountable [FirstCountableTopology X] :
    FirstCountableTopology (ConnectorExtension X) := by
  constructor
  intro p
  cases p with
  | base x => rw [base_nhds]; infer_instance
  | gate x => rw [gate_nhds, base_nhds]; infer_instance
  | tip x => rw [(isOpen_singleton_iff_nhds_eq_pure _).mp (open_tip x)]; infer_instance
  | hub => rw [(isOpen_singleton_iff_nhds_eq_pure _).mp hub_open]; infer_instance
  | pole => rw [(isOpen_singleton_iff_nhds_eq_pure _).mp pole_open]; infer_instance

end TopologyByExample.ConnectorExtension
