/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.WedgeAt
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# Homeomorphisms after attaching a space at a generic point

Attach a space A at its generic point to a T₁ space S. When A has at least
two points, it consists precisely of those points comparable with some
distinct point in the specialisation preorder. Every homeomorphism restricts
to A and descends to S. The compact-open topology is induced by these two
actions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology

namespace TopologyByExample.IndependentProjection.OrderAttach

open WedgeAt

variable {A S : Type} {a : A} {s : S}

/-- The left and right inclusions cover the attachment. -/
theorem parts (z : WedgeAt A S a s) : (∃ x, z = inl x) ∨ ∃ y, z = inr y := by
  rcases (WedgeAt.range_inl_union_range_inr.symm ▸ mem_univ z :
    z ∈ range inl ∪ range inr) with ⟨x, hx⟩ | ⟨y, hy⟩
  · exact Or.inl ⟨x, hx.symm⟩
  · exact Or.inr ⟨y, hy.symm⟩

/-- The fibre over the attachment point is the left summand. -/
theorem fibre (z : WedgeAt A S a s) : retractRight z = s ↔ z ∈ range inl := by
  constructor
  · intro h
    rcases parts z with ⟨x, rfl⟩ | ⟨y, rfl⟩
    · exact mem_range_self x
    rw [retractRight_inr] at h
    exact ⟨a, inl_eq_inr_iff.mpr ⟨rfl, h⟩⟩
  · rintro ⟨x, rfl⟩
    exact retractRight_inl x

/-- Away from the attachment point the right retraction is one-to-one. -/
theorem away {z : WedgeAt A S a s} (hz : retractRight z ≠ s) :
    inr (retractRight z) = z := by
  rcases parts z with ⟨x, rfl⟩ | ⟨y, rfl⟩
  · exact (hz (retractRight_inl x)).elim
  rw [retractRight_inr]

variable [TopologicalSpace A] [TopologicalSpace S] (ha : ∀ x, a ⤳ x)
include ha

/-- The section of the right retraction always specialises to the original point. -/
theorem specialises (z : WedgeAt A S a s) : inr (retractRight z) ⤳ z := by
  rcases parts z with ⟨x, rfl⟩ | ⟨y, rfl⟩
  · rw [retractRight_inl, inr_base, ← inl_base]
    exact (ha x).map WedgeAt.continuous_inl
  rw [retractRight_inr]

/-- The projection to the right summand is open. -/
theorem open_retract (s : S) : IsOpenMap (retractRight : WedgeAt A S a s → S) := by
  intro U hU
  have eq : retractRight '' U = inr ⁻¹' U := by
    ext y
    constructor
    · rintro ⟨z, hz, rfl⟩
      exact (specialises ha z).mem_open hU hz
    · exact fun h ↦ ⟨inr y, h, retractRight_inr y⟩
  rw [eq]
  exact hU.preimage WedgeAt.continuous_inr

variable [T1Space S]
local notation "W" => WedgeAt A S a s

private theorem descend_apply (e : W ≃ₜ W) (z : W) :
    retractRight (e (inr (retractRight z))) = retractRight (e z) :=
  (((specialises ha z).map e.continuous).map continuous_retractRight).eq

private def descend (e : W ≃ₜ W) : S ≃ₜ S where
  toFun y := retractRight (e (inr y))
  invFun y := retractRight (e.symm (inr y))
  left_inv y := by simp only [descend_apply ha, Homeomorph.symm_apply_apply, retractRight_inr]
  right_inv y := by simp only [descend_apply ha, Homeomorph.apply_symm_apply, retractRight_inr]
  continuous_toFun := continuous_retractRight.comp (e.continuous.comp WedgeAt.continuous_inr)
  continuous_invFun := continuous_retractRight.comp (e.symm.continuous.comp WedgeAt.continuous_inr)

variable [Nontrivial A]

private theorem maps_left (e : W ≃ₜ W) (x : A) : e (inl x) ∈ range inl := by
  have eq (u : A) : retractRight (e (inl a)) = retractRight (e (inl u)) :=
    (((ha u).map WedgeAt.continuous_inl).map e.continuous |>.map continuous_retractRight).eq
  by_contra h
  obtain ⟨y, hy⟩ := exists_ne x
  have hx := mt (fibre _).mp h
  have hxy := (eq x).symm.trans (eq y)
  have hy' : retractRight (e (inl y)) ≠ s := hxy ▸ hx
  exact hy (inl_injective (e.injective ((away hy').symm.trans ((congrArg inr hxy.symm).trans
    (away hx)))))

private theorem restrict_apply (e : W ≃ₜ W) (x : A) :
    inl (retractLeft (e (inl x))) = e (inl x) := by
  obtain ⟨y, hy⟩ := maps_left ha e x
  rw [← hy, retractLeft_inl]

private def restrict (e : W ≃ₜ W) : A ≃ₜ A where
  toFun x := retractLeft (e (inl x))
  invFun x := retractLeft (e.symm (inl x))
  left_inv x := by simp only [restrict_apply ha, Homeomorph.symm_apply_apply, retractLeft_inl]
  right_inv x := by simp only [restrict_apply ha, Homeomorph.apply_symm_apply, retractLeft_inl]
  continuous_toFun := continuous_retractLeft.comp (e.continuous.comp WedgeAt.continuous_inl)
  continuous_invFun := continuous_retractLeft.comp (e.symm.continuous.comp WedgeAt.continuous_inl)

private theorem maps_iff (e : W ≃ₜ W) {K U : Set W} (hU : IsOpen U) :
    MapsTo e K U ↔ MapsTo (restrict ha e) (inl ⁻¹' K) (inl ⁻¹' U) ∧
      MapsTo (descend ha e) (retractRight '' K) (inr ⁻¹' U) := by
  constructor
  · refine fun h ↦ ⟨fun {x} hx ↦ ?_, ?_⟩
    · change inl (retractLeft (e (inl x))) ∈ U
      rw [restrict_apply ha]
      exact h hx
    · rintro _ ⟨z, hz, rfl⟩
      change inr (retractRight (e (inr (retractRight z)))) ∈ U
      rw [descend_apply ha]
      exact (specialises ha _).mem_open hU (h hz)
  rintro ⟨h, g⟩ z hz
  by_cases he : e z ∈ range inl
  · obtain ⟨y, hy⟩ := he
    obtain ⟨x, hx⟩ := maps_left ha e.symm y
    rw [hy, Homeomorph.symm_apply_apply] at hx
    subst z
    rw [← restrict_apply ha e x]
    exact h hz
  · have h' := g (mem_image_of_mem retractRight hz)
    change inr (retractRight (e (inr (retractRight z)))) ∈ U at h'
    rwa [descend_apply ha, away (mt (fibre _).mp he)] at h'

attribute [local instance] compactOpenHomeoTopology

omit ha in
private theorem co_continuous_iff {Z B : Type} [TopologicalSpace Z] [TopologicalSpace B]
    (f : Z → (B ≃ₜ B)) :
    Continuous f ↔ ∀ K, IsCompact K → ∀ U, IsOpen U → IsOpen {z | MapsTo (f z) K U} := by
  rw [continuous_induced_rng]
  change Continuous (fun z ↦ (f z).toContinuousMap) ↔ _
  rw [ContinuousMap.compactOpen_eq, continuous_generateFrom_iff]
  constructor
  · exact fun h K hK U hU ↦ h _ ⟨K, hK, U, hU, rfl⟩
  · rintro h _ ⟨K, hK, U, hU, rfl⟩
    exact h K hK U hU

private theorem restrict_continuous :
    Continuous (restrict ha : (W ≃ₜ W) → (A ≃ₜ A)) := by
  rw [co_continuous_iff]
  intro K hK U hU
  have ht := (co_continuous_iff (id : (W ≃ₜ W) → _)).mp continuous_id _
    (hK.image WedgeAt.continuous_inl) _ (hU.preimage continuous_retractLeft)
  simp only [MapsTo, forall_mem_image] at ht
  exact ht

omit [Nontrivial A] in
private theorem descend_continuous :
    Continuous (descend ha : (W ≃ₜ W) → (S ≃ₜ S)) := by
  rw [co_continuous_iff]
  intro K hK U hU
  have ht := (co_continuous_iff (id : (W ≃ₜ W) → _)).mp continuous_id _
    (hK.image WedgeAt.continuous_inr) _ (hU.preimage continuous_retractRight)
  simp only [MapsTo, forall_mem_image] at ht
  exact ht

private theorem continuous_of_both {Z : Type} [TopologicalSpace Z] (f : Z → (W ≃ₜ W))
    (h : Continuous (fun z ↦ restrict ha (f z))) (g : Continuous (fun z ↦ descend ha (f z))) :
    Continuous f := by
  rw [co_continuous_iff]
  intro K hK U hU
  simp_rw [maps_iff ha _ hU]
  exact ((co_continuous_iff _).mp h _
    ((isClosedEmbedding_inl isClosed_singleton).isCompact_preimage hK)
    _ (hU.preimage WedgeAt.continuous_inl)).inter ((co_continuous_iff _).mp g _
    (hK.image continuous_retractRight) _ (hU.preimage WedgeAt.continuous_inr))

/-- The two compact-open topological group structures suffice on the attachment. -/
theorem compactOpen [CompactOpenHomeoGroup A] [CompactOpenHomeoGroup S] :
    CompactOpenHomeoGroup W := by
  have h := restrict_continuous (s := s) ha
  have g := descend_continuous (s := s) ha
  constructor
  · apply continuous_of_both ha
    · refine (CompactOpenHomeoGroup.continuous_comp.comp
        ((h.comp continuous_fst).prodMk (h.comp continuous_snd))).congr ?_
      intro p
      ext x
      exact congrArg (retractLeft ∘ p.2) (restrict_apply ha p.1 x)
    · refine (CompactOpenHomeoGroup.continuous_comp.comp
        ((g.comp continuous_fst).prodMk (g.comp continuous_snd))).congr ?_
      intro p
      ext y
      exact descend_apply ha p.2 (p.1 (inr y))
  · exact continuous_of_both ha _ (CompactOpenHomeoGroup.continuous_symm.comp h)
      (CompactOpenHomeoGroup.continuous_symm.comp g)

end TopologyByExample.IndependentProjection.OrderAttach
