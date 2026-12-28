/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.Resolved.ScatteredIdeal

/-!
# The Cantor set with countable scattered sets as proper closed sets

Take the Cantor set as a set of points, and declare the whole set and the countable scattered sets
to be closed. A countable set is dense if and only if it is not scattered, and every uncountable set
contains a countable set which is not scattered, so the space is hereditarily separable. Any two
countable nonscattered sets are related by a bijection preserving scattered sets, so the space is
countable dense homogeneous. The complements of the tails of an infinite scattered sequence form an
increasing countable open cover without a point-finite open refinement, because any countably many
nonempty open sets have a common point.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.ScatteredTopology

open ScatteredIdeal

/-- The points of the Cantor set. -/
def Space : Type := ℕ → Bool

/-- The proper closed sets are the countable scattered sets. -/
instance : TopologicalSpace Space := TopologicalSpace.ofClosed
  {A : Set (ℕ → Bool) | A = univ ∨ A.Countable ∧ Scat A} (Or.inr ⟨countable_empty, scat_empty⟩)
  (fun 𝒜 h𝒜 ↦ by
    by_cases h : ∃ A ∈ 𝒜, A.Countable ∧ Scat A
    · obtain ⟨A, hA, hc, hs⟩ := h
      exact Or.inr ⟨hc.mono (sInter_subset_of_mem hA), hs.mono (sInter_subset_of_mem hA)⟩
    · push Not at h
      refine Or.inl (sInter_eq_univ.2 fun A hA ↦ (h𝒜 hA).resolve_right fun h' ↦ h A hA h'.1 h'.2))
  (by
    rintro A (rfl | hA) B (rfl | hB)
    · exact Or.inl (univ_union _)
    · exact Or.inl (univ_union _)
    · exact Or.inl (union_univ _)
    · exact Or.inr ⟨hA.1.union hB.1, hA.2.union hB.2⟩)

theorem isClosed_iff {A : Set Space} :
    IsClosed A ↔ A = univ ∨ A.Countable ∧ Scat (A : Set (ℕ → Bool)) := by
  rw [← isOpen_compl_iff]
  change (Aᶜᶜ : Set Space) ∈ _ ↔ _
  rw [compl_compl]
  rfl

theorem not_countable_univ : ¬ (univ : Set Space).Countable := fun h ↦
  not_countable (α := ℕ → Bool) (countable_univ_iff.1 h)

/-- A nonempty open set has a countable complement. -/
theorem countable_compl {U : Set Space} (hU : IsOpen U) (hne : U.Nonempty) : Uᶜ.Countable := by
  rcases isClosed_iff.1 hU.isClosed_compl with h | h
  · exact absurd (compl_univ_iff.1 h) hne.ne_empty
  · exact h.1

theorem dense_of_not_scat {D : Set Space} (hD : ¬ Scat (D : Set (ℕ → Bool))) : Dense D := by
  rw [dense_iff_closure_eq]
  exact (isClosed_iff.1 isClosed_closure).resolve_right fun h ↦ hD (h.2.mono subset_closure)

theorem not_scat_of_dense {D : Set Space} (hc : D.Countable) (hD : Dense D) :
    ¬ Scat (D : Set (ℕ → Bool)) := fun h ↦ by
  have hcl : IsClosed D := isClosed_iff.2 (Or.inr ⟨hc, h⟩)
  rw [← hcl.closure_eq, hD.closure_eq] at hc
  exact not_countable_univ hc

theorem countableDenseHomogeneous : CountableDenseHomogeneousSpace Space := by
  refine ⟨fun D E hDc hD hEc hE ↦ ?_⟩
  obtain ⟨h, hDE, h1, h2⟩ :=
    exists_perm hDc (not_scat_of_dense hDc hD) hEc (not_scat_of_dense hEc hE)
  let h' : Space ≃ Space := h
  have key (u : Space ≃ Space)
      (hu : ∀ A : Set Space, Scat (A : Set (ℕ → Bool)) → Scat (u.symm '' A : Set (ℕ → Bool))) :
      Continuous u := by
    refine continuous_iff_isClosed.2 fun A hA ↦ ?_
    rw [← Equiv.image_symm_eq_preimage]
    rcases isClosed_iff.1 hA with rfl | ⟨hc, hs⟩
    · rw [image_univ_of_surjective u.symm.surjective]
      exact isClosed_univ
    · exact isClosed_iff.2 (Or.inr ⟨hc.image _, hu A hs⟩)
  exact ⟨⟨h', key h' h2, key h'.symm h1⟩, hDE⟩

theorem hereditarilySeparable : HereditarilySeparableSpace Space := by
  refine ⟨fun S ↦ ?_⟩
  by_cases hS : S.Countable
  · have : Countable S := hS.to_subtype
    infer_instance
  · obtain ⟨Q, hQS, hQc, hQ⟩ := exists_countable_not_scat hS
    let Q' : Set Space := Q
    refine ⟨⟨Subtype.val ⁻¹' Q', hQc.preimage_of_injOn Subtype.val_injective.injOn, ?_⟩⟩
    have h : (Subtype.val '' ((Subtype.val : S → Space) ⁻¹' Q') : Set Space) = Q' :=
      image_preimage_eq_of_subset (by rw [Subtype.range_coe]; exact hQS)
    rw [Subtype.dense_iff, h, (dense_of_not_scat (D := Q') hQ).closure_eq]
    exact subset_univ _

/-- The characteristic function of a one-point set. -/
def pt (k : ℕ) : Space := fun n ↦ decide (n = k)

theorem pt_injective : Function.Injective pt := fun i j h ↦ by
  have := congrFun h i
  simpa [pt] using this

theorem scat_range : Scat (range pt : Set (ℕ → Bool)) := by
  rintro B hB ⟨x, hx⟩
  obtain ⟨k, rfl⟩ := hB hx
  refine ⟨_, hx, {y : ℕ → Bool | y k = true}, ?_, Subset.antisymm ?_ ?_⟩
  · exact (isOpen_discrete ({true} : Set Bool)).preimage
      (continuous_apply (A := fun _ : ℕ ↦ Bool) k)
  · rintro y ⟨hy, hyB⟩
    obtain ⟨j, rfl⟩ := hB hyB
    have : k = j := of_decide_eq_true hy
    rw [this]
    rfl
  · exact singleton_subset_iff.2 ⟨decide_eq_true rfl, hx⟩

theorem not_countablyMetacompact : ¬ CountablyMetacompactSpace Space := by
  intro h
  let O : ℕ → Set Space := fun n ↦ (pt '' Ici n)ᶜ
  have hO n : IsOpen (O n) := by
    have : IsClosed (pt '' Ici n) := isClosed_iff.2 (Or.inr
      ⟨(countable_range pt).mono (image_subset_range _ _),
        scat_range.mono (image_subset_range _ _)⟩)
    exact this.isOpen_compl
  have hmono {m n : ℕ} (hmn : m ≤ n) : O m ⊆ O n :=
    compl_subset_compl.2 (image_mono (Ici_subset_Ici.2 hmn))
  obtain ⟨V, hVo, hVc, hVf, hVr⟩ := h.pointFinite_refinement (range O) (countable_range O)
    (by rintro _ ⟨n, rfl⟩; exact hO n) (by
      refine eq_univ_of_forall fun x ↦ ?_
      by_cases hx : ∃ k, pt k = x
      · obtain ⟨k, rfl⟩ := hx
        refine ⟨_, ⟨k + 1, rfl⟩, fun ⟨j, hj, hjk⟩ ↦ ?_⟩
        rw [pt_injective hjk] at hj
        exact absurd (mem_Ici.1 hj) (by omega)
      · exact ⟨_, ⟨0, rfl⟩, fun ⟨j, _, hj⟩ ↦ hx ⟨j, hj⟩⟩)
  let V' : Set (Set Space) := {v ∈ V | v.Nonempty}
  by_cases hfin : V'.Finite
  · have hn : ∀ v ∈ V', ∃ n, v ⊆ O n := by
      rintro v ⟨hv, -⟩
      obtain ⟨_, ⟨n, rfl⟩, hvn⟩ := hVr v hv
      exact ⟨n, hvn⟩
    choose! n hn using hn
    obtain ⟨N, hN⟩ := (hfin.image n).bddAbove
    obtain ⟨v, hv, hvN⟩ : pt N ∈ ⋃₀ V := hVc ▸ mem_univ _
    have hv' : v ∈ V' := ⟨hv, _, hvN⟩
    exact hmono (hN (mem_image_of_mem n hv')) (hn v hv' hvN) ⟨N, self_mem_Ici, rfl⟩
  · have hinf : V'.Infinite := hfin
    let u := hinf.natEmbedding
    have hc : (⋃ i, ((u i : Set Space))ᶜ).Countable := countable_iUnion fun i ↦
      countable_compl (hVo _ (u i).property.1) (u i).property.2
    obtain ⟨x, hx⟩ : ∃ x : Space, x ∉ ⋃ i, ((u i : Set Space))ᶜ := by
      by_contra hall
      push Not at hall
      exact not_countable_univ (hc.mono fun x _ ↦ hall x)
    simp only [mem_iUnion, mem_compl_iff, not_exists, not_not] at hx
    refine Set.infinite_range_of_injective
      (f := fun i ↦ (⟨u i, (u i).property.1⟩ : V))
      (fun i j (hij : (⟨u i, (u i).property.1⟩ : V) = ⟨u j, (u j).property.1⟩) ↦ ?_)
      ((hVf x).subset ?_)
    · have h1 : (u i : Set Space) = u j := congrArg (fun z : V ↦ (z : Set Space)) hij
      exact u.injective (Subtype.ext h1)
    · rintro _ ⟨i, rfl⟩
      exact hx i

/-- TBE-OP-8176. -/
theorem op8176 : FrontierMined.Curated100Frontier8176 :=
  ⟨Space, inferInstance, countableDenseHomogeneous, hereditarilySeparable,
    not_countablyMetacompact⟩

/-- TBE-OP-8229. -/
theorem op8229 : FrontierMined.Curated100Frontier8229 :=
  ⟨Space, inferInstance, countableDenseHomogeneous, hereditarilySeparable, fun _ ↦
    not_countablyMetacompact inferInstance⟩

/-- TBE-OP-8439. -/
theorem op8439 : FrontierMined.Curated100Frontier8439 :=
  ⟨Space, inferInstance, countableDenseHomogeneous, hereditarilySeparable, fun _ ↦
    not_countablyMetacompact inferInstance⟩

end TopologyByExample.OpenProblems.Resolved.ScatteredTopology
