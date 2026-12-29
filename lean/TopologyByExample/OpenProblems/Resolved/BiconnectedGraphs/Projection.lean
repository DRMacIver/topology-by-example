/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Basic.Denumerable

/-!
# Countable projections in a product of real lines

An injective sequence of indices gives an open projection. Every
nonempty open set contains the inverse image of a nonempty open set
under one such projection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.BiconnectedGraphs

open TopologicalSpace


variable {I X : Type} [TopologicalSpace X] {σ : ℕ → I}

/-- Keep the first factor and read an indicated sequence of real coordinates. -/
def restrictTo (σ : ℕ → I) (p : X × (I → ℝ)) : X × (ℕ → ℝ) :=
  (p.1,p.2 ∘ σ)

theorem restrictTo_open (hs : Injective σ) :
    IsOpenMap (restrictTo σ : X × (I → ℝ) → _) := by
  classical
  intro U hu
  rw [isOpen_iff_mem_nhds]
  rintro _ ⟨p,hp,rfl⟩
  let g (q : X × (ℕ → ℝ)) : X × (I → ℝ) :=
    (q.1,fun i ↦ if i ∈ range σ then q.2 (invFun σ i) else p.2 i)
  have hg : Continuous g := by
    refine continuous_fst.prodMk (continuous_pi fun i ↦ ?_)
    by_cases hi : i ∈ range σ
    · simp only [ite_eq_left hi]
      exact (continuous_apply _).comp continuous_snd
    simp only [ite_eq_right hi]
    exact continuous_const
  have he : g (restrictTo σ p) = p := by
    refine Prod.ext rfl (funext fun i ↦ ?_)
    by_cases hi : i ∈ range σ
    · obtain ⟨n,rfl⟩ := hi
      simp only [g,restrictTo,mem_range_self,ite_true,comp_apply,leftInverse_invFun hs n]
    simp only [g,ite_eq_right hi]
  refine mem_of_superset ((hu.preimage hg).mem_nhds
    (show g (restrictTo σ p) ∈ U by rwa [he])) ?_
  intro q hq
  refine ⟨g q,hq,Prod.ext rfl (funext fun n ↦ ?_)⟩
  simp only [restrictTo,comp_apply,g,mem_range_self,ite_true,leftInverse_invFun hs n]

variable [Infinite I]

theorem cover_countable {S : Set I} (hc : S.Countable) :
    ∃ σ : ℕ → I, Injective σ ∧ S ⊆ range σ := by
  let f := Infinite.natEmbedding I
  let T := S ∪ range f
  have : Countable T := (hc.union (countable_range f)).to_subtype
  have : Infinite T := infinite_coe_iff.mpr
    ((infinite_range_of_injective f.injective).mono subset_union_right)
  obtain ⟨e⟩ : Nonempty (ℕ ≃ T) := nonempty_equiv_of_countable
  refine ⟨Subtype.val ∘ e,Subtype.val_injective.comp e.injective,?_⟩
  exact fun i hi ↦ ⟨e.symm ⟨i,Or.inl hi⟩,by simp⟩

theorem dense_of_restrictTo {A : Set (X × (I → ℝ))}
    (ha : ∀ σ, Injective σ → Dense (restrictTo σ '' A)) : Dense A := by
  classical
  refine dense_iff_inter_open.mpr fun U ho hu ↦ ?_
  obtain ⟨⟨x,y⟩,hp⟩ := hu
  have hm := ho.mem_nhds hp
  rw [nhds_prod_eq] at hm
  obtain ⟨P,hp',Q,hq,hs⟩ := mem_prod_iff.mp hm
  obtain ⟨J,W,hw,hj⟩ := isOpen_pi_iff.mp isOpen_interior _ (mem_interior_iff_mem_nhds.mpr hq)
  obtain ⟨σ,hσ,hj'⟩ := cover_countable J.finite_toSet.countable
  let V := ⋂ i ∈ J, (fun q : X × (ℕ → ℝ) ↦ q.2 (invFun σ i)) ⁻¹' W i
  have hv : IsOpen V := isOpen_biInter_finset fun i hi ↦
    (hw i hi).1.preimage ((continuous_apply _).comp continuous_snd)
  have he (i : I) (hi : i ∈ J) : σ (invFun σ i) = i := invFun_eq (hj' hi)
  have hm' : restrictTo σ (x,y) ∈ V := by
    refine mem_iInter₂.mpr fun i hi ↦ ?_
    change y (σ (invFun σ i)) ∈ W i
    rw [he i hi]
    exact (hw i hi).2
  obtain ⟨_,⟨p,hp,rfl⟩,hp',hp''⟩ := (ha σ hσ).exists_mem_open
    ((isOpen_interior.preimage continuous_fst).inter hv)
    ⟨restrictTo σ (x,y),mem_interior_iff_mem_nhds.mpr hp',hm'⟩
  refine ⟨p,hs (mk_mem_prod (interior_subset hp') (interior_subset (hj ?_))),hp⟩
  intro i hi
  have h : p.2 (σ (invFun σ i)) ∈ W i := mem_iInter₂.mp hp'' i hi
  rwa [he i hi] at h

end TopologyByExample.OpenProblems.Resolved.BiconnectedGraphs
