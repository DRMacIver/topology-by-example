/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TaggedRowsFailures

/-!
# Networks for group images at the first two infinite cardinals

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.TaggedRows

open RankedP ThinBranch
open scoped symmDiff

namespace Factor

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [PSpace G]

open Cardinals

variable {H : Type} [Group H] [TopologicalSpace H] [IsTopologicalGroup H]
  {φ : G →* H}

omit [TopologicalSpace H] [IsTopologicalGroup H] in
theorem cell_bound (h : RFactorizableGroup G) {F : OmegaOne → G → Set G}
    (hf : ∀ i, Local (F i)) :
    #(⋃ i, range (fun x ↦ φ '' cell F i x) : Set (Set H)) ≤ ℵ₁ := by
  have hc (i : OmegaOne) : (range (fun x ↦ φ '' cell F i x)).Countable := by
    apply countable h
    intro x
    exact mem_of_superset (local_cell hf i x) fun y hy ↦ congrArg (Set.image φ) hy
  have he : #OmegaOne = ℵ₁ := by
    change #(Ordinal.omega 1).ToType = _
    rw [mk_toType, Ordinal.card_omega]
  refine (mk_iUnion_le _).trans ?_
  rw [he]
  exact (mul_le_mul' le_rfl ((ciSup_le' fun i ↦
    le_aleph0_iff_set_countable.mpr (hc i)).trans aleph0_lt_aleph_one.le)).trans_eq
      (mul_eq_self aleph0_lt_aleph_one.le)

theorem first (h : RFactorizableGroup G) (hp : Continuous φ)
    (hs : Function.Surjective φ) (hl : Light H ℵ₁) : networkWeight H ≤ ℵ₁ := by
  obtain ⟨F, hf, ht⟩ := tests h hp hl
  apply (networkWeight_le_iff aleph0_lt_aleph_one.le).mpr
  refine ⟨_, ?_, cell_bound (φ := φ) h hf⟩
  intro y U ho hy
  obtain ⟨x, rfl⟩ := hs y
  let := IsTopologicalGroup.rightUniformSpace H
  obtain ⟨f, hcont, he, hout⟩ :=
    CompletelyRegularSpace.completely_regular_isOpen (φ x) U ho hy
  let C := (f ∘ φ) ⁻¹' {0}
  have hc : IsClopen C := ⟨isClosed_singleton.preimage (hcont.comp hp),
    PSpace.isOpen_fiber (hcont.comp hp) 0⟩
  obtain ⟨i, hi⟩ := bound h hf x hc fun z hz ↦
    (show f (φ z) = 0 by rw [ht z x hz, he])
  refine ⟨φ '' cell F i x, mem_iUnion.mpr ⟨i, mem_range_self x⟩,
    mem_image_of_mem _ (fun _ _ ↦ rfl), ?_⟩
  rintro _ ⟨z, hz, rfl⟩
  by_contra hn
  exact zero_ne_one ((show f (φ z) = 0 from hi hz).symm.trans
    (hout (show φ z ∈ Uᶜ from hn)))

omit [IsTopologicalGroup H] in
theorem zero (h : RFactorizableGroup G) (hp : Continuous φ)
    (hs : Function.Surjective φ) (hl : Light H ℵ₀) : networkWeight H ≤ ℵ₀ := by
  obtain ⟨Y, _, g, ht, hg, hb, hw⟩ := hl
  have : SecondCountableTopology Y := weight_eq_aleph0_iff.mp
    (le_antisymm hw (aleph0_le_weight Y))
  have hc := countable (f := g ∘ φ) h fun x ↦ (PSpace.isOpen_fiber (hg.comp hp)
    (g (φ x))).mem_nhds (show x ∈ (g ∘ φ) ⁻¹' {g (φ x)} from rfl)
  rw [(hb.2.comp hs).range_eq] at hc
  have := countable_univ_iff.mp hc
  exact (networkWeight_le_card _).trans (max_le le_rfl
    ((mk_le_of_injective hb.1).trans mk_le_aleph0))

theorem small (h : RFactorizableGroup G) (hp : Continuous φ)
    (hs : Function.Surjective φ) {κ : Cardinal.{0}} (hk : ℵ₀ ≤ κ) (ht : κ ≤ ℵ₁)
    (hl : Light H κ) : networkWeight H ≤ κ := by
  rcases hk.eq_or_lt with rfl | h'
  · exact zero h hp hs hl
  obtain rfl := le_antisymm ht (aleph_one_le_iff.mpr h')
  exact first h hp hs hl

end Factor

end TopologyByExample.TaggedRows
