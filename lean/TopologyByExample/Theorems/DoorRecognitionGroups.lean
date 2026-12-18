/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DoorRecognition
public import TopologyByExample.Theorems.HomeomorphismGroupCore
import Mathlib.Data.Set.Card.Arithmetic

/-!
# Symmetries of infinite door spaces

Every infinite door space has an infinite subset on which all permutations
extend by the identity to homeomorphisms.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Function Topology

namespace TopologyByExample.DoorSpace

variable {X : Type*} [TopologicalSpace X]

/-- Every permutation fixing the complement of `D` pointwise is continuous. -/
def SupportsPermutations (D : Set X) : Prop :=
  ∀ e : Equiv.Perm X, (∀ x ∉ D, e x = x) → Continuous e

omit [TopologicalSpace X] in
private theorem perm_mem {D : Set X} {e : Equiv.Perm X} (he : ∀ x ∉ D, e x = x)
    {x : X} (hx : x ∈ D) : e x ∈ D :=
  by_contra fun h ↦ h ((e.injective (he (e x) h)).symm ▸ hx)

omit [TopologicalSpace X] in
private theorem split_infinite {S : Set X} (hs : S.Infinite) (T : Set X) :
    ∃ D : Set X, D.Infinite ∧ D ⊆ S ∧ (D ⊆ T ∨ Disjoint D T) := by
  by_cases h : (S ∩ T).Infinite
  · exact ⟨_, h, inter_subset_left, .inl inter_subset_right⟩
  · have h' := hs.sdiff (not_infinite.mp h)
    exact ⟨_, h', sdiff_subset, .inr (disjoint_left.mpr fun _ hx ht ↦ hx.2 ⟨hx.1, ht⟩)⟩

omit [TopologicalSpace X] in
private theorem small_subset (F : Ultrafilter X) {S : Set X} (hs : S.Infinite) :
    ∃ D ⊆ S, D.Infinite ∧ Dᶜ ∈ F := by
  obtain ⟨U, V, he, hd, hc⟩ := hs.exists_union_disjoint_cardinal_eq_of_infinite
  have hi : U.Infinite ↔ V.Infinite := by
    rw [← Cardinal.aleph0_le_mk_set, ← Cardinal.aleph0_le_mk_set, hc]
  have hu := (infinite_union.mp (he.symm ▸ hs : (U ∪ V).Infinite)).elim id hi.mpr
  rcases F.mem_or_compl_mem U with h | h
  · exact ⟨V, subset_union_right.trans he.le, hi.mp hu, mem_of_superset h hd.subset_compl_right⟩
  · exact ⟨U, subset_union_left.trans he.le, hu, h⟩

private theorem ultrafilter_support [Infinite X] (F : Ultrafilter X)
    (hF : ∀ A : Set X, IsOpen A ↔ A ∈ F ∨ ∀ x ∈ A, IsOpen ({x} : Set X)) :
    ∃ D : Set X, D.Infinite ∧ SupportsPermutations D := by
  let I := {x : X | IsOpen ({x} : Set X)}
  obtain ⟨S, hs, -, hi⟩ := split_infinite infinite_univ I
  obtain ⟨D, hd, hinf, hm⟩ := small_subset F hs
  refine ⟨D, hinf, fun e he ↦ continuous_def.mpr fun U hu ↦ (hF _).mpr ?_⟩
  rcases (hF U).mp hu with h | h
  · exact .inl (mem_of_superset (inter_mem h hm) fun x hx ↦
      show e x ∈ U from (he x hx.2).symm ▸ hx.1)
  · right
    intro x hx
    by_cases hx' : x ∈ D
    · exact hi.elim (fun hh ↦ hh (hd hx')) fun hh ↦
        (disjoint_left.mp hh (hd (perm_mem he hx')) (h (e x) hx)).elim
    · exact h x (show x ∈ U from he x hx' ▸ (show e x ∈ U from hx))

private theorem almost_support [Infinite X] [AlmostDiscreteSpace X] :
    ∃ D : Set X, D.Infinite ∧ SupportsPermutations D := by
  obtain ⟨p, -, hi⟩ := AlmostDiscreteSpace.exists_not_isOpen_singleton (X := X)
  have support (D : Set X) (hp : p ∉ D)
      (h : ∀ e : Equiv.Perm X, (∀ x ∉ D, e x = x) →
        ∀ U : Set X, IsOpen U → p ∈ U → e ⁻¹' U ∈ 𝓝 p) : SupportsPermutations D := by
    intro e he
    apply continuous_def.mpr
    intro U hu
    apply isOpen_iff_mem_nhds.mpr
    intro x hx
    by_cases hx' : x = p
    · subst x
      exact h e he U hu (he p hp ▸ (show e p ∈ U from hx))
    · exact mem_of_superset ((hi x hx').mem_nhds rfl) (singleton_subset_iff.mpr hx)
  by_cases h : ∃ U : Set X, IsOpen U ∧ p ∈ U ∧ Uᶜ.Infinite
  · obtain ⟨U, hu, hp, hd⟩ := h
    refine ⟨Uᶜ, hd, support _ (not_not.mpr hp) fun e he V hv hq ↦ ?_⟩
    exact mem_of_superset ((hu.inter hv).mem_nhds ⟨hp, hq⟩) fun x hx ↦
      show e x ∈ V from (he x (not_not.mpr hx.1)).symm ▸ hx.2
  let C := {x : X | IsClosed ({x} : Set X)}
  obtain ⟨D, hd, hs, hc⟩ := split_infinite (finite_singleton p).infinite_compl C
  have hp : p ∉ D := fun hx ↦ hs hx rfl
  refine ⟨D, hd, support D hp fun e he U hu hU ↦ ?_⟩
  rcases hc with hc | hc
  · have hf : Uᶜ.Finite := not_infinite.mp fun hi' ↦ h ⟨U, hu, hU, hi'⟩
    let B := D ∩ e ⁻¹' Uᶜ
    have hb : B.Finite := (hf.preimage e.injective.injOn).subset inter_subset_right
    have hbc : IsClosed B := by
      simpa using hb.isClosed_biUnion (f := fun x ↦ {x}) fun _ hx ↦ hc hx.1
    refine mem_of_superset ((hu.sdiff hbc).mem_nhds ⟨hU, fun hx ↦ hp hx.1⟩) fun x hx ↦ ?_
    by_cases hd' : x ∈ D
    · exact by_contra fun hn ↦ hx.2 ⟨hd', hn⟩
    · exact show e x ∈ U from (he x hd').symm ▸ hx.1
  · refine mem_of_superset (hu.mem_nhds hU) fun x hx ↦ ?_
    by_cases hd' : x ∈ D
    · by_contra hn
      apply disjoint_left.mp hc (perm_mem he hd')
      apply isOpen_compl_iff.mp
      apply isOpen_iff_mem_nhds.mpr
      intro y hy
      by_cases hy' : y = p
      · subst y
        exact mem_of_superset (hu.mem_nhds hU) fun z hz heq ↦
          hn (show e x ∈ U from (mem_singleton_iff.mp heq) ▸ hz)
      · exact mem_of_superset ((hi y hy').mem_nhds rfl) (singleton_subset_iff.mpr hy)
    · exact show e x ∈ U from (he x hd').symm ▸ hx

/-- An infinite door space supports every permutation of some infinite subset. -/
theorem infinite_support [DoorSpace X] [Infinite X] :
    ∃ D : Set X, D.Infinite ∧ SupportsPermutations D := by
  by_cases hd : DiscreteTopology X
  · exact ⟨univ, infinite_univ, fun _ _ ↦ continuous_of_discreteTopology⟩
  by_cases ha : AlmostDiscreteSpace X
  · exact almost_support
  obtain ⟨F, hF⟩ := ultrafilterPresentation hd ha
  exact ultrafilter_support F hF

private theorem extend_perm {D : Set X} (h : SupportsPermutations D) (f : Equiv.Perm D) :
    ∃ e : X ≃ₜ X, ∀ x : D, e x = (f x).val := by
  classical
  let e := Equiv.Perm.ofSubtype f
  have he : ∀ x ∉ D, e x = x := fun _ hx ↦ Equiv.Perm.ofSubtype_apply_of_not_mem _ hx
  have hs : ∀ x ∉ D, e.symm x = x := fun x hx ↦ e.symm_apply_eq.mpr (he x hx).symm
  exact ⟨⟨e, h e he, h e.symm hs⟩, fun x ↦ Equiv.Perm.ofSubtype_apply_coe f x⟩

variable [DoorSpace X]

/-- An infinite door space has uncountably many homeomorphisms. -/
theorem finite_of_countable [CountableHomeomorphismGroup X] : Finite X := by
  by_contra! h
  obtain ⟨D, hd, hs⟩ := infinite_support (X := X)
  let _ : TopologicalSpace D := ⊥
  have : DiscreteTopology D := ⟨rfl⟩
  choose e he using fun f : D ≃ₜ D ↦ extend_perm hs f.toEquiv
  have hi : Injective e := by
    intro f g hfg
    apply Homeomorph.ext
    intro x
    apply Subtype.ext
    exact (he f x).symm.trans ((congrArg (fun k : X ≃ₜ X ↦ k x) hfg).trans (he g x))
  have := CountableHomeomorphismGroup.out (X := X)
  have : CountableHomeomorphismGroup D := ⟨hi.countable⟩
  exact hd (finite_coe_iff.mp HomeoGroups.discrete_countableHomeo_finite)

/-- An infinite door space has two noncommuting homeomorphisms. -/
theorem finite_of_abelian [AbelianHomeomorphismGroup X] : Finite X := by
  by_contra! h
  obtain ⟨D, hd, hs⟩ := infinite_support (X := X)
  let _ : TopologicalSpace D := ⊥
  have : DiscreteTopology D := ⟨rfl⟩
  have : AbelianHomeomorphismGroup D := by
    constructor
    intro f g
    obtain ⟨u, hu⟩ := extend_perm hs f.toEquiv
    obtain ⟨v, hv⟩ := extend_perm hs g.toEquiv
    apply Homeomorph.ext
    intro x
    apply Subtype.ext
    have he := congrArg (fun k : X ≃ₜ X ↦ k x) (AbelianHomeomorphismGroup.out u v)
    simpa only [Homeomorph.trans_apply, hu, hv, Homeomorph.coe_toEquiv] using he
  exact hd (finite_coe_iff.mp HomeoGroups.discrete_abelianHomeo_finite)

/-- An infinite door space has a homeomorphism of infinite order. -/
theorem finite_of_torsion [TorsionHomeomorphismGroup X] : Finite X := by
  by_contra! h
  obtain ⟨D, hd, hs⟩ := infinite_support (X := X)
  let _ : TopologicalSpace D := ⊥
  have : DiscreteTopology D := ⟨rfl⟩
  have : TorsionHomeomorphismGroup D := by
    constructor
    intro f
    obtain ⟨u, hu⟩ := extend_perm hs f.toEquiv
    have iter (x : D) (m : ℕ) : u^[m] x = (f^[m] x).val := by
      induction m with
      | zero => rfl
      | succ m ih =>
        rw [iterate_succ_apply', iterate_succ_apply', ih]
        exact hu _
    obtain ⟨n, hn, he⟩ := TorsionHomeomorphismGroup.out u
    refine ⟨n, hn, funext fun x ↦ Subtype.ext ?_⟩
    exact (iter x n).symm.trans (congrFun he x)
  exact hd (finite_coe_iff.mp HomeoGroups.discrete_torsionHomeo_finite)

end TopologyByExample.DoorSpace
