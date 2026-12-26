/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SymmetricDimension
public import Mathlib.Topology.Homotopy.LocallyContractible
import TopologyByExample.OpenProblems.Resolved.Hyperspaces

/-!
# Contractions of symmetric products

If every point of a Hausdorff space `X` has arbitrarily small open neighbourhoods which can be
contracted to the point inside themselves, then the symmetric products of `X` are locally
contractible (`locallyContractibleSpace`). The symmetric products of a contractible space are
contractible (`contractibleSpace`).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace unitInterval

namespace TopologyByExample.OpenProblems.Resolved.SymmetricProducts

variable {n : ℕ} {X : Type} [TopologicalSpace X]

variable (X) in
/-- Every point has arbitrarily small open neighbourhoods which contract to it. -/
@[expose] public def HasContractions : Prop :=
  ∀ a : X, ∀ U ∈ 𝓝 a, ∃ V ⊆ U, IsOpen V ∧ a ∈ V ∧ ∃ k : X → I → X,
    ContinuousOn (fun p : X × I ↦ k p.1 p.2) (V ×ˢ univ) ∧ (∀ x ∈ V, k x 0 = x) ∧
    (∀ x ∈ V, k x 1 = a) ∧ ∀ x ∈ V, ∀ t, k x t ∈ V

public instance metrizableSpace [CompactSpace X] [MetrizableSpace X] :
    MetrizableSpace (SymmetricProductSpace X n) := by
  have : SecondCountableTopology X := inferInstance
  have : MetrizableSpace (VietorisHyperspace X) := metrizableSpace_of_t3_secondCountable _
  exact IsEmbedding.subtypeVal.metrizableSpace

/-- Symmetric products of contractible spaces are contractible. -/
public theorem contractibleSpace [T1Space X] [ContractibleSpace X] [NeZero n] :
    ContractibleSpace (SymmetricProductSpace X n) := by
  obtain ⟨a, ⟨H⟩⟩ := (contractible_iff_id_nullhomotopic X).1 inferInstance
  let Φ : I × SymmetricProductSpace X n → SymmetricProductSpace X n := fun p ↦
    images p.2 fun x ↦ H (p.1, x)
  have hΦ : Continuous Φ := continuous_images continuous_snd fun p a _ ↦
    (H.continuous.comp ((continuous_fst.comp continuous_fst).prodMk continuous_snd)).continuousAt
  let A₀ : SymmetricProductSpace X n := ofSet {a} (finite_singleton a) (singleton_nonempty a)
    ((ncard_singleton a).le.trans (Nat.one_le_iff_ne_zero.2 (NeZero.ne n)))
  rw [contractible_iff_id_nullhomotopic]
  refine ⟨A₀, ⟨⟨⟨Φ, hΦ⟩, fun A ↦ pts_injective ?_, fun A ↦ pts_injective ?_⟩⟩⟩
  · change (fun x ↦ H (0, x)) '' pts A = pts A
    simp
  · change (fun x ↦ H (1, x)) '' pts A = {a}
    simp [(pts_nonempty A).image_const]

/-- Symmetric products of spaces with small contractions are locally contractible. -/
public theorem locallyContractibleSpace [T2Space X] (hX : HasContractions X) :
    LocallyContractibleSpace (SymmetricProductSpace X n) := by
  classical
  intro A W hW
  obtain ⟨U, hU, hUW⟩ := exists_nhds_family hW
  -- disjoint neighbourhoods with contractions
  obtain ⟨O, hO, hOd⟩ := (pts_finite A).t2_separation
  have h1 : ∀ a ∈ pts A, ∃ V ⊆ U a ∩ O a, IsOpen V ∧ a ∈ V ∧ ∃ k : X → I → X,
      ContinuousOn (fun p : X × I ↦ k p.1 p.2) (V ×ˢ univ) ∧ (∀ x ∈ V, k x 0 = x) ∧
      (∀ x ∈ V, k x 1 = a) ∧ ∀ x ∈ V, ∀ t, k x t ∈ V := fun a ha ↦
    hX a _ (inter_mem (hU a ha) ((hO a).2.mem_nhds (hO a).1))
  have : Nonempty X := (pts_nonempty A).to_type
  choose! V hVU hVo haV k hk hk0 hk1 hkV using h1
  let N : Set (SymmetricProductSpace X n) :=
    {B | pts B ⊆ ⋃₀ (V '' pts A) ∧ ∀ S ∈ V '' pts A, (pts B ∩ S).Nonempty}
  have hN : IsOpen N := isOpen_family ((pts_finite A).image V) (by
    rintro _ ⟨a, ha, rfl⟩
    exact hVo a ha)
  have hAN : A ∈ N := ⟨fun a ha ↦ ⟨V a, ⟨a, ha, rfl⟩, haV a ha⟩, by
    rintro _ ⟨a, ha, rfl⟩
    exact ⟨a, ha, haV a ha⟩⟩
  have hNW : N ⊆ W := by
    intro B hB
    refine hUW B (fun b hb ↦ ?_) fun a ha ↦ ?_
    · obtain ⟨_, ⟨a, ha, rfl⟩, hba⟩ := hB.1 hb
      exact mem_iUnion₂.2 ⟨a, ha, (hVU a ha hba).1⟩
    · obtain ⟨b, hb, hba⟩ := hB.2 _ ⟨a, ha, rfl⟩
      exact ⟨b, hb, (hVU a ha hba).1⟩
  -- the common contraction
  let K : X → I → X := fun x t ↦ if h : ∃ a ∈ pts A, x ∈ V a then k h.choose x t else x
  have hK : ∀ a ∈ pts A, ∀ x ∈ V a, ∀ t, K x t = k a x t := by
    intro a ha x hx t
    have h : ∃ a ∈ pts A, x ∈ V a := ⟨a, ha, hx⟩
    have h2 : h.choose = a := by
      by_contra hne
      exact disjoint_left.1 (hOd h.choose_spec.1 ha hne)
        (hVU _ h.choose_spec.1 h.choose_spec.2).2 (hVU a ha hx).2
    change (if h : ∃ a ∈ pts A, x ∈ V a then k h.choose x t else x) = _
    rw [dite_eq_left h, h2]
  have hKc : ∀ a ∈ pts A, ∀ x ∈ V a, ∀ t, ContinuousAt (fun p : X × I ↦ K p.1 p.2) (x, t) := by
    intro a ha x hx t
    have h2 : V a ×ˢ (univ : Set I) ∈ 𝓝 (x, t) :=
      ((hVo a ha).prod isOpen_univ).mem_nhds ⟨hx, mem_univ _⟩
    refine ((hk a ha).continuousAt h2).congr ?_
    filter_upwards [h2] with p hp
    exact (hK a ha p.1 hp.1 p.2).symm
  let Ψ : I × N → SymmetricProductSpace X n := fun p ↦ images p.2.val fun x ↦ K x p.1
  have hΨc : Continuous Ψ := continuous_images (continuous_subtypeVal.comp continuous_snd)
    fun p b hb ↦ by
      obtain ⟨_, ⟨a, ha, rfl⟩, hba⟩ := p.2.property.1 hb
      exact ContinuousAt.comp (f := fun q : (I × N) × X ↦ (q.2, q.1.1)) (x := (p, b))
        (hKc a ha b hba p.1)
        (continuous_snd.prodMk (continuous_fst.comp continuous_fst)).continuousAt
  have hΨN : ∀ p, Ψ p ∈ N := by
    intro p
    constructor
    · rintro _ ⟨b, hb, rfl⟩
      obtain ⟨_, ⟨a, ha, rfl⟩, hba⟩ := p.2.property.1 hb
      refine ⟨V a, ⟨a, ha, rfl⟩, ?_⟩
      dsimp only
      rw [hK a ha b hba]
      exact hkV a ha b hba p.1
    · rintro _ ⟨a, ha, rfl⟩
      obtain ⟨b, hb, hba⟩ := p.2.property.2 _ ⟨a, ha, rfl⟩
      refine ⟨_, ⟨b, hb, rfl⟩, ?_⟩
      dsimp only
      rw [hK a ha b hba]
      exact hkV a ha b hba p.1
  refine ⟨N, hNW, hN.mem_nhds hAN, ⟨A, hNW hAN⟩, ⟨⟨⟨fun p ↦ ⟨Ψ p, hNW (hΨN p)⟩,
    hΨc.subtype_mk _⟩, fun B ↦ Subtype.ext (pts_injective ?_),
    fun B ↦ Subtype.ext (pts_injective ?_)⟩⟩⟩
  · change (fun x ↦ K x 0) '' pts B.val = pts B.val
    refine (image_congr fun b hb ↦ ?_).trans (image_id _)
    obtain ⟨_, ⟨a, ha, rfl⟩, hba⟩ := B.property.1 hb
    exact (hK a ha b hba 0).trans (hk0 a ha b hba)
  · change (fun x ↦ K x 1) '' pts B.val = pts A
    apply Subset.antisymm
    · rintro _ ⟨b, hb, rfl⟩
      obtain ⟨_, ⟨a, ha, rfl⟩, hba⟩ := B.property.1 hb
      dsimp only
      rw [hK a ha b hba 1, hk1 a ha b hba]
      exact ha
    · intro a ha
      obtain ⟨b, hb, hba⟩ := B.property.2 _ ⟨a, ha, rfl⟩
      exact ⟨b, hb, (hK a ha b hba 1).trans (hk1 a ha b hba)⟩

end TopologyByExample.OpenProblems.Resolved.SymmetricProducts
