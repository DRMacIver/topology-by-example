/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.InseparableActions
import all TopologyByExample.Theorems.InseparableActions
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.SparseTwin058
import TopologyByExample.Spaces.UpperRayObstructions
import Mathlib.Analysis.Real.Cardinality

/-!
# Finite indistinguishability classes in P-spaces

Each fibre of the neighbourhood filter map supports its full symmetric group.
Finiteness of these fibres obstructs injective paths in P-spaces, and infinite
compact sets in R₀ P-spaces.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.HomeoGroups

open Set Topology Function TopologicalSpace

variable {X : Type*} [TopologicalSpace X]

private noncomputable def extendPerm (q : Filter X) (e : Equiv.Perm (Fiber q)) : X ≃ₜ X := by
  classical
  exact fiberPerm (update (fun t ↦ Equiv.refl (Fiber t)) q e)

private theorem extendPerm_apply (q : Filter X) (e : Equiv.Perm (Fiber q)) (x : Fiber q) :
    extendPerm q e x = (e x).val := by
  classical
  simp only [extendPerm, fiberPerm_apply, update_self]

private theorem finite_fiber_abelian [AbelianHomeomorphismGroup X] (q : Filter X) :
    Finite (Fiber q) := by
  let _ : TopologicalSpace (Fiber q) := ⊥
  have : DiscreteTopology (Fiber q) := ⟨rfl⟩
  have : AbelianHomeomorphismGroup (Fiber q) := by
    constructor
    intro f g
    apply _root_.Homeomorph.ext
    intro x
    apply Subtype.ext
    have h := AbelianHomeomorphismGroup.out (extendPerm q f.toEquiv) (extendPerm q g.toEquiv)
    simpa only [Homeomorph.trans_apply, extendPerm_apply, Homeomorph.coe_toEquiv] using
      congrArg (fun e : X ≃ₜ X ↦ e x) h
  exact discrete_abelianHomeo_finite

private theorem finite_fiber_torsion [TorsionHomeomorphismGroup X] (q : Filter X) :
    Finite (Fiber q) := by
  let _ : TopologicalSpace (Fiber q) := ⊥
  have : DiscreteTopology (Fiber q) := ⟨rfl⟩
  have : TorsionHomeomorphismGroup (Fiber q) := by
    constructor
    intro f
    let g := extendPerm q f.toEquiv
    have aux (x : Fiber q) (m : ℕ) : g^[m] x = (f^[m] x).val := by
      induction m with
      | zero => rfl
      | succ m ih =>
        rw [iterate_succ_apply', iterate_succ_apply', ih]
        exact extendPerm_apply _ _ _
    obtain ⟨n, hn, he⟩ := TorsionHomeomorphismGroup.out g
    refine ⟨n, hn, funext fun x ↦ Subtype.ext ?_⟩
    rw [← aux, he]
    rfl
  exact discrete_torsionHomeo_finite

variable [PSpace X]

private theorem anticompact_of_finite_fibers [R0Space X] (hf : ∀ q : Filter X, Finite (Fiber q)) :
    AnticompactSpace X := by
  refine ⟨fun K hK ↦ ?_⟩
  by_contra hinf
  obtain ⟨D, hs, hd, hi⟩ := Set.Infinite.exists_subset_countable_infinite hinf
  have h (x : X) : ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ (V ∩ D).Finite := by
    obtain ⟨V, ho, hx, -, hv⟩ := PSpace.exists_isOpen_specializes hd isOpen_univ (mem_univ x)
    refine ⟨V, ho, hx, (finite_coe_iff.mp (hf (𝓝 x)) : {y | 𝓝 y = 𝓝 x}.Finite).subset ?_⟩
    exact fun d h ↦ (hv d h.2 h.1).inseparable
  choose V ho hx hv using h
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover V ho (fun x _ ↦ mem_iUnion.mpr ⟨x, hx x⟩)
  apply hi
  refine (t.finite_toSet.biUnion fun i _ ↦ hv i).subset ?_
  intro d hd
  obtain ⟨i, hit, hiv⟩ := mem_iUnion₂.mp (ht (hs hd))
  exact mem_iUnion₂.mpr ⟨i, hit, hiv, hd⟩

private theorem no_injective_path_of_finite_fibers (hfin : ∀ q : Filter X, Finite (Fiber q))
    {f : unitInterval → X} (hf : Continuous f) (hi : Injective f) : False := by
  have hB := isBasis_countableBasis unitInterval
  have hb (x : unitInterval) :
      ∃ b ∈ countableBasis unitInterval, x ∈ b ∧ b ⊆ f ⁻¹' nhdsKer {f x} :=
    hB.exists_subset_of_mem_open (subset_nhdsKer (mem_singleton _))
      (isOpen_preimage_nhdsKer_of_pSpace hf (f x))
  choose b hmem hx hs using hb
  have hlabel (s : Set unitInterval) : {x | b x = s}.Finite := by
    rcases ({x | b x = s} : Set unitInterval).eq_empty_or_nonempty with e | ⟨x, rfl⟩
    · exact e.symm ▸ finite_empty
    have h : {y | 𝓝 y = 𝓝 (f x)}.Finite := finite_coe_iff.mp (hfin (𝓝 (f x)))
    refine (h.preimage hi.injOn).subset ?_
    intro y hy
    have he : b y = b x := hy
    have hxy : f x ⤳ f y := mem_nhdsKer_singleton.mp (hs y (he.symm ▸ hx x))
    have hyx : f y ⤳ f x := mem_nhdsKer_singleton.mp (hs x (he ▸ hx y))
    exact hyx.antisymm hxy
  have : Countable unitInterval := countable_univ_iff.mp <|
    ((countable_countableBasis unitInterval).biUnion fun s _ ↦ (hlabel s).countable).mono
      fun x _ ↦ mem_iUnion₂.mpr ⟨b x, hmem x, rfl⟩
  have hc := Cardinal.mk_le_aleph0 (α := unitInterval)
  rw [Cardinal.mk_unitInterval] at hc
  exact Cardinal.aleph0_lt_continuum.not_ge hc

private theorem subsingleton_of_finite_fibers [h : InjectivelyPathConnectedSpace X]
    (hf : ∀ q : Filter X, Finite (Fiber q)) : Subsingleton X := by
  constructor
  intro x y
  by_contra hne
  obtain ⟨p, hp⟩ := h.exists_injective_path x y hne
  exact no_injective_path_of_finite_fibers hf p.continuous hp

private theorem discrete_of_finite_fibers [h : LocallyInjectivelyPathConnectedSpace X]
    (hf : ∀ q : Filter X, Finite (Fiber q)) : DiscreteTopology X := by
  apply discreteTopology_iff_isOpen_singleton.mpr
  intro x
  obtain ⟨U, hU, hx, -, ha⟩ := h.exists_open x univ isOpen_univ trivial
  have hs : U ⊆ {x} := by
    intro y hy
    by_contra hne
    obtain ⟨p, hp⟩ := ha.exists_injective_path (⟨y, hy⟩ : U) ⟨x, hx⟩
      (fun e ↦ hne (congrArg Subtype.val e))
    exact no_injective_path_of_finite_fibers hf
      (continuous_subtypeVal.comp p.continuous) (Subtype.val_injective.comp hp)
  rwa [← hs.antisymm (singleton_subset_iff.mpr hx)]

/-- R₀ P-spaces are anticompact
when the homeomorphism group is abelian. -/
theorem anticompact_of_pSpace_r0_abelianHomeo [R0Space X]
    [AbelianHomeomorphismGroup X] : AnticompactSpace X :=
  anticompact_of_finite_fibers finite_fiber_abelian

/-- Injectively path connected P-spaces have at most one point
when the homeomorphism group is abelian. -/
theorem subsingleton_of_pSpace_injectivePaths_abelianHomeo [InjectivelyPathConnectedSpace X]
    [AbelianHomeomorphismGroup X] : Subsingleton X :=
  subsingleton_of_finite_fibers finite_fiber_abelian

/-- Locally injectively path connected P-spaces are discrete
when the homeomorphism group is abelian. -/
theorem discrete_of_pSpace_localInjectivePaths_abelianHomeo
    [LocallyInjectivelyPathConnectedSpace X]
    [AbelianHomeomorphismGroup X] : DiscreteTopology X :=
  discrete_of_finite_fibers finite_fiber_abelian

/-- R₀ P-spaces are anticompact
when the homeomorphism group is torsion. -/
theorem anticompact_of_pSpace_r0_torsionHomeo [R0Space X]
    [TorsionHomeomorphismGroup X] : AnticompactSpace X :=
  anticompact_of_finite_fibers finite_fiber_torsion

/-- Injectively path connected P-spaces have at most one point
when the homeomorphism group is torsion. -/
theorem subsingleton_of_pSpace_injectivePaths_torsionHomeo [InjectivelyPathConnectedSpace X]
    [TorsionHomeomorphismGroup X] : Subsingleton X :=
  subsingleton_of_finite_fibers finite_fiber_torsion

/-- Locally injectively path connected P-spaces are discrete
when the homeomorphism group is torsion. -/
theorem discrete_of_pSpace_localInjectivePaths_torsionHomeo
    [LocallyInjectivelyPathConnectedSpace X]
    [TorsionHomeomorphismGroup X] : DiscreteTopology X :=
  discrete_of_finite_fibers finite_fiber_torsion

/-- R₀ P-spaces are anticompact
when the homeomorphism group is countable. -/
theorem anticompact_of_pSpace_r0_countableHomeo [R0Space X]
    [CountableHomeomorphismGroup X] : AnticompactSpace X :=
  anticompact_of_finite_fibers finite_fiber

/-- Injectively path connected P-spaces have at most one point
when the homeomorphism group is countable. -/
theorem subsingleton_of_pSpace_injectivePaths_countableHomeo [InjectivelyPathConnectedSpace X]
    [CountableHomeomorphismGroup X] : Subsingleton X :=
  subsingleton_of_finite_fibers finite_fiber

/-- Locally injectively path connected P-spaces are discrete
when the homeomorphism group is countable. -/
theorem discrete_of_pSpace_localInjectivePaths_countableHomeo
    [LocallyInjectivelyPathConnectedSpace X]
    [CountableHomeomorphismGroup X] : DiscreteTopology X :=
  discrete_of_finite_fibers finite_fiber

end TopologyByExample.HomeoGroups
