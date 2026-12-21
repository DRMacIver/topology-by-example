/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1

/-!
# Symmetry of the Jones relation

The questions TBE-OP-0926 and TBE-OP-1226 use opposite orders for the two points
in the Jones relation. We show that the relation is symmetric on a homogeneous
metric continuum.

For each basic open set, intersect all subcontinua containing it. If some related pair
could lie in the interior and on the boundary of the same subcontinuum, homogeneity
would make the boundaries of these countably many intersections cover the space.
The Baire category theorem rules this out. The relation is therefore transitive.
Its upper sets are closed, so compactness and Zorn's lemma yield a minimal upper set.
Homogeneity makes every upper set minimal, giving symmetry.

Claude Opus 5.5 (Anthropic's AI model) formalized the argument supplied by Codex
(OpenAI's AI model). Codex also edited the proof. Both worked under the direction
of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.JonesSymmetry

open Set Topology TopologyByExample.OpenProblems

/-- Jones's relation: every subcontinuum with `x` in its interior contains `y`. -/
def JonesRel {X : Type} [TopologicalSpace X] (x y : X) : Prop :=
  ∀ K : Set X, IsCompact K → IsConnected K → x ∈ interior K → y ∈ K

theorem jonesRel_map {X : Type} [TopologicalSpace X] (h : X ≃ₜ X) {a b : X}
    (hab : JonesRel a b) : JonesRel (h a) (h b) := by
  intro K hK hc ha
  have h1 : h.symm '' K = h ⁻¹' K := congrFun h.image_symm K
  exact hab (h ⁻¹' K) (by rw [← h1]; exact hK.image h.symm.continuous)
    (by rw [← h1]; exact hc.image _ h.symm.continuous.continuousOn)
    (by rw [← h.preimage_interior]; exact ha)

/-- Related points lie in the interiors of exactly the same subcontinua. -/
theorem mem_interior_of_jonesRel {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [TopologicalSpace.MetrizableSpace X] [Nonempty X] (hhom : IsHomogeneousSpace X) :
    ∀ x y : X, JonesRel x y → ∀ K : Set X, IsCompact K → IsConnected K →
      x ∈ interior K → y ∈ interior K := by
  intro x y hxy K hK hc hx
  by_contra hy
  obtain ⟨B, hBc, -, hB⟩ := TopologicalSpace.exists_countable_basis X
  let F : B → Set X := fun U =>
    ⋂ K ∈ {K : Set X | IsCompact K ∧ IsConnected K ∧ (U : Set X) ⊆ K}, K
  have hFc : ∀ U, IsClosed (F U) := fun U => isClosed_biInter fun K hK => hK.1.isClosed
  have : Countable B := hBc.to_subtype
  have hcov : ⋃ U, (F U ∩ (interior (F U))ᶜ) = univ := by
    refine eq_univ_of_forall fun w => ?_
    obtain ⟨g, hg⟩ := hhom y w
    have hR : JonesRel (g x) w := hg ▸ jonesRel_map g hxy
    have hx2 : g x ∈ interior (g '' K) := by
      rw [← g.image_interior]; exact mem_image_of_mem g hx
    have hw2 : w ∉ interior (g '' K) := by
      rw [← g.image_interior, ← hg]; intro hm
      exact hy ((g.injective.mem_set_image).1 hm)
    obtain ⟨U, hUB, hxU, hUK⟩ := hB.mem_nhds_iff.1 (isOpen_interior.mem_nhds hx2)
    have hK2 : IsCompact (g '' K) := hK.image g.continuous
    have hc2 : IsConnected (g '' K) := hc.image _ g.continuous.continuousOn
    refine mem_iUnion.2 ⟨⟨U, hUB⟩, ?_, ?_⟩
    · refine mem_iInter₂.2 fun K' hK' => ?_
      exact hR K' hK'.1 hK'.2.1 (interior_maximal hK'.2.2 (hB.isOpen hUB) hxU)
    · intro hm
      have hsub : F ⟨U, hUB⟩ ⊆ g '' K :=
        biInter_subset_of_mem ⟨hK2, hc2, hUK.trans interior_subset⟩
      exact hw2 (interior_mono hsub hm)
  obtain ⟨U, hU⟩ := nonempty_interior_of_iUnion_of_closed
    (fun U => (hFc U).inter isOpen_interior.isClosed_compl) hcov
  obtain ⟨z, hz⟩ := hU
  rw [interior_inter] at hz
  exact interior_subset hz.2 hz.1

theorem jonesRel_trans_of_upgrade {X : Type} [TopologicalSpace X]
    (hup : ∀ x y : X, JonesRel x y → ∀ K : Set X, IsCompact K → IsConnected K →
      x ∈ interior K → y ∈ interior K) {x y z : X} (hxy : JonesRel x y) (hyz : JonesRel y z) :
    JonesRel x z :=
  fun K hK hc hx => hyz K hK hc (hup x y hxy K hK hc hx)

theorem isClosed_upper {X : Type} [TopologicalSpace X] [T2Space X] (x : X) :
    IsClosed {y : X | JonesRel x y} := by
  have : {y : X | JonesRel x y} =
      ⋂ K ∈ {K : Set X | IsCompact K ∧ IsConnected K ∧ x ∈ interior K}, K := by
    ext y; simp [JonesRel, mem_ofPred_eq]
  rw [this]
  exact isClosed_biInter fun K hK => hK.1.isClosed

/-- A minimal upper set gives symmetry at one point, and homogeneity transports it. -/
theorem symm_of_upgrade {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [Nonempty X] (hhom : IsHomogeneousSpace X)
    (hup : ∀ x y : X, JonesRel x y → ∀ K : Set X, IsCompact K → IsConnected K →
      x ∈ interior K → y ∈ interior K) (x y : X) (hxy : JonesRel x y) : JonesRel y x := by
  let U : X → Set X := fun x => {y | JonesRel x y}
  have hmono : ∀ a b, JonesRel a b → U b ⊆ U a := fun a b hab z hz =>
    jonesRel_trans_of_upgrade hup hab hz
  have hrefl : ∀ a : X, a ∈ U a := fun a K _ _ ha => interior_subset ha
  obtain ⟨m, hmS, hmin⟩ := zorn_superset (Set.range U) (by
    intro c hcS hch
    rcases c.eq_empty_or_nonempty with rfl | hne
    · obtain ⟨a⟩ := ‹Nonempty X›
      exact ⟨U a, ⟨a, rfl⟩, by simp⟩
    · have hI : (⋂₀ c).Nonempty := by
        rw [sInter_eq_iInter]
        have : Nonempty c := hne.to_subtype
        refine IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed _ ?_ ?_ ?_ ?_
        · intro a b
          by_cases hab : (a : Set X) = b
          · exact ⟨a, le_refl _, hab ▸ le_refl _⟩
          · rcases hch a.property b.property (fun e => hab e) with h | h
            · exact ⟨a, le_refl _, h⟩
            · exact ⟨b, h, le_refl _⟩
        · intro s; obtain ⟨a, ha⟩ := hcS s.property; rw [← ha]; exact ⟨a, hrefl a⟩
        · intro s; obtain ⟨a, ha⟩ := hcS s.property; rw [← ha]; exact (isClosed_upper a).isCompact
        · intro s; obtain ⟨a, ha⟩ := hcS s.property; rw [← ha]; exact isClosed_upper a
      obtain ⟨z, hz⟩ := hI
      refine ⟨U z, ⟨z, rfl⟩, fun s hs => ?_⟩
      obtain ⟨a, ha⟩ := hcS hs
      have : JonesRel a z := by have := hz s hs; rw [← ha] at this; exact this
      rw [← ha]; exact hmono a z this)
  obtain ⟨m0, rfl⟩ := hmS
  -- m0 is a minimal point: R(m0,z) → R(z,m0)
  have hm0 : ∀ z, JonesRel m0 z → JonesRel z m0 := by
    intro z hz
    have : U m0 ⊆ U z := hmin ⟨z, rfl⟩ (hmono m0 z hz)
    exact this (hrefl m0)
  obtain ⟨h, hh⟩ := hhom m0 x
  have hmy : JonesRel m0 (h.symm y) := by
    simpa [← hh] using jonesRel_map h.symm hxy
  simpa [hh] using jonesRel_map h (hm0 _ hmy)

/-- The Jones relation is symmetric on a homogeneous metric continuum. -/
theorem jonesRelSymmetric {X : Type} [TopologicalSpace X]
    (hX : IsMetricContinuum X) (hhom : IsHomogeneousSpace X) (x y : X)
    (hxy : JonesRel x y) : JonesRel y x := by
  obtain ⟨⟨-, hcpt, -, ht2⟩, hmet⟩ := hX
  have : Nonempty X := ⟨x⟩
  exact symm_of_upgrade hhom (mem_interior_of_jonesRel hhom) x y hxy

theorem sets_eq {X : Type} [TopologicalSpace X]
    (hsym : ∀ x y : X, JonesRel x y → JonesRel y x) (x : X) :
    {y : X | ¬ ∃ K : Set X, IsCompact K ∧ IsConnected K ∧ y ∉ K ∧ x ∈ interior K} =
      {y : X | ∀ K : Set X, IsCompact K → IsConnected K → y ∈ interior K → x ∈ K} := by
  ext y
  simp only [mem_ofPred_eq, not_exists, not_and]
  constructor
  · intro h
    exact hsym x y (fun K hK hc hx => by
      by_contra hy; exact h K hK hc hy hx)
  · intro h K hK hc hy hx
    exact hy (hsym y x h K hK hc hx)

/-- The two formulations of Rogers's question use the same decomposition elements. -/
theorem rogers_iff_pearl :
    Opit1GeneralContinuaAlgCp.RogersJonesDecompositionElementsHereditarilyIndecomposable ↔
      PearlTopologyProceedings1.PearlF27JonesAposyndeticDecompElementsHi := by
  constructor
  · intro h X _ h1 h2 h3 h4 x
    have := h X h1 h2 h3 h4 x
    simp only at this ⊢
    rwa [← sets_eq (jonesRelSymmetric h1 h3) x]
  · intro h X _ h1 h2 h3 h4 x
    have := h X h1 h2 h3 h4 x
    simp only at this ⊢
    rwa [sets_eq (jonesRelSymmetric h1 h3) x]

end TopologyByExample.OpenProblems.Resolved.JonesSymmetry
