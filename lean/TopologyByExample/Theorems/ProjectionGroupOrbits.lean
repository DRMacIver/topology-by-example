/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionGroupCrossing
import all TopologyByExample.Theorems.ProjectionGroupCrossing
import all TopologyByExample.Theorems.ProjectionGroups
import Mathlib.Tactic.TypeStar

/-!
# Orbits meeting different quasicomponents

In an abelian action by the full homeomorphism group, every orbit meeting
both sides of a clopen partition is a pair. For totally separated spaces
this describes every nontrivial orbit. In that case each homeomorphism
squares to the identity and the compact-open topology is a group topology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.IndependentProjection

universe u

variable {X : Type*} [TopologicalSpace X]

/-- Extend the restriction to an invariant clopen set by the identity. -/
theorem extend_restriction {A : Set X} (ha : IsClopen A) (h : X ≃ₜ X)
    (he : ∀ w, h w ∈ A ↔ w ∈ A) :
    ∃ k : X ≃ₜ X, EqOn k h A ∧ EqOn k id Aᶜ := by
  classical
  have he' (w) : h.symm w ∈ A ↔ w ∈ A := by simpa using (he (h.symm w)).symm
  have glue (f : X ≃ₜ X) : Continuous (A.piecewise f id) :=
    Continuous.piecewise (fun _ hx ↦ by rw [ha.frontier_eq] at hx; exact hx.elim)
      f.continuous continuous_id
  let k : X ≃ₜ X :=
    { toFun := A.piecewise h id
      invFun := A.piecewise h.symm id
      left_inv := fun w ↦ by
        by_cases hw : w ∈ A <;> simp [piecewise, hw, he]
      right_inv := fun w ↦ by
        by_cases hw : w ∈ A <;> simp [piecewise, hw, he']
      continuous_toFun := glue h
      continuous_invFun := glue h.symm }
  exact ⟨k, fun _ hw ↦ piecewise_eq_of_mem A h id hw,
    fun _ hw ↦ piecewise_eq_of_notMem A h id hw⟩

private theorem fixed_of_exit [AbelianHomeomorphismGroup X] {A : Set X} (ha : IsClopen A)
    {x : X} (hx : x ∈ A) (g : X ≃ₜ X) (hg : g x ∉ A)
    (h : X ≃ₜ X) (hh : ∀ w, h w ∈ A ↔ w ∈ A) : h x = x := by
  obtain ⟨k, hk, he⟩ := extend_restriction ha h hh
  have e : g (k x) = k (g x) := DFunLike.congr_fun (AbelianHomeomorphismGroup.out k g) x
  rw [hk hx, he hg] at e
  exact g.injective e

/-- Commutation forces the fixed-point condition for every clopen partition. -/
theorem fixedCrossings_of_abelian [AbelianHomeomorphismGroup X]
    {A : Set X} (ha : IsClopen A) : FixedCrossings A := by
  intro x g hg h hh
  by_cases hx : x ∈ A
  · exact fixed_of_exit ha hx g (fun hm ↦ hg (iff_of_true hm hx)) h hh
  exact fixed_of_exit ha.compl hx g (fun hm ↦ hg (iff_of_false hm hx)) h
    (fun w ↦ not_congr (hh w))

/-- An orbit meeting both sides of a clopen partition has exactly two points. -/
theorem orbit_pair_of_abelian [AbelianHomeomorphismGroup X] {A : Set X} (ha : IsClopen A)
    {x : X} (g : X ≃ₜ X) (hx : x ∈ A) (hg : g x ∉ A) :
    ∀ h : X ≃ₜ X, h x = x ∨ h x = g x :=
  (fixedCrossings_of_abelian ha).pair ha (fun he ↦ hg (he.mpr hx))

/-- On a totally separated space the full group is abelian exactly when each
nontrivial orbit consists of two points. -/
theorem abelian_iff_pairs [TotallySeparatedSpace X] :
    AbelianHomeomorphismGroup X ↔
      ∀ (x : X) (g : X ≃ₜ X), g x ≠ x → ∀ h : X ≃ₜ X, h x = x ∨ h x = g x := by
  constructor
  · intro _ x g hne
    obtain ⟨A, ha, hx, hg⟩ := exists_isClopen_of_totally_separated hne.symm
    exact orbit_pair_of_abelian ha g hx hg
  intro hp
  refine ⟨fun f g ↦ ?_⟩
  ext x
  by_cases hx : ∀ h : X ≃ₜ X, h x = x
  · exact (hx _).trans (hx _).symm
  obtain ⟨h, hn⟩ := not_forall.mp hx
  exact commute_pair hn (hp x h hn) g f

/-- In a totally separated space with commuting homeomorphisms each square is trivial. -/
theorem involutive_of_totallySeparated [TotallySeparatedSpace X] [AbelianHomeomorphismGroup X]
    (h : X ≃ₜ X) : Function.Involutive h := by
  intro x
  by_contra hn
  obtain ⟨A, ha, hx, he⟩ := exists_isClopen_of_totally_separated (Ne.symm hn)
  exact he (((fixedCrossings_of_abelian ha).square ha h x).mpr hx)

/-- Commuting homeomorphisms of a totally separated space form a torsion group. -/
theorem torsion_of_totallySeparated_abelian [TotallySeparatedSpace X]
    [AbelianHomeomorphismGroup X] : TorsionHomeomorphismGroup X :=
  ⟨fun h ↦ ⟨2, by decide, funext (involutive_of_totallySeparated h)⟩⟩

attribute [local instance] compactOpenHomeoTopology

/-- To check the compact-open group operations it suffices to check convergence
at the identity, because each fixed translation is continuous. -/
theorem compactOpenHomeoGroup_of_tendsto_id (Z : Type u) [TopologicalSpace Z]
    (hc : ∀ {I : Type u} {l : Filter I} {f g : I → (Z ≃ₜ Z)},
      Tendsto f l (𝓝 (Homeomorph.refl Z)) → Tendsto g l (𝓝 (Homeomorph.refl Z)) →
      Tendsto (fun i ↦ (f i).trans (g i)) l (𝓝 (Homeomorph.refl Z)))
    (hi : ∀ {I : Type u} {l : Filter I} {f : I → (Z ≃ₜ Z)},
      Tendsto f l (𝓝 (Homeomorph.refl Z)) →
      Tendsto (fun i ↦ (f i).symm) l (𝓝 (Homeomorph.refl Z))) :
    CompactOpenHomeoGroup Z := by
  let H := Z ≃ₜ Z
  refine ⟨continuous_iff_continuousAt.2 ?_, continuous_iff_continuousAt.2 ?_⟩
  · rintro ⟨a, b⟩
    have hf : Tendsto (fun p : H × H ↦ a.symm.trans p.1) (𝓝 (a, b))
        (𝓝 (Homeomorph.refl Z)) := by
      simpa only [Function.comp_def, Homeomorph.symm_trans_self] using
        ((continuous_translate_left a.symm).comp continuous_fst).tendsto (a, b)
    have hg : Tendsto (fun p : H × H ↦ p.2.trans b.symm) (𝓝 (a, b))
        (𝓝 (Homeomorph.refl Z)) := by
      simpa only [Function.comp_def, Homeomorph.self_trans_symm] using
        ((continuous_translate_right b.symm).comp continuous_snd).tendsto (a, b)
    have h := (((continuous_translate_right b).comp (continuous_translate_left a)).tendsto
      (Homeomorph.refl _)).comp (hc hf hg)
    apply h.congr
    intro p
    ext x
    simp
  · intro a
    have hf : Tendsto (fun p : H ↦ a.symm.trans p) (𝓝 a)
        (𝓝 (Homeomorph.refl Z)) := by
      simpa only [Homeomorph.symm_trans_self] using (continuous_translate_left a.symm).tendsto a
    have h := ((continuous_translate_right a.symm).tendsto
      (Homeomorph.refl _)).comp (hi hf)
    apply h.congr
    intro p
    ext x
    simp

/-- Commuting homeomorphisms of a totally separated space form a topological group
in the compact-open topology. -/
theorem compactOpen_of_totallySeparated_abelian [TotallySeparatedSpace X]
    [AbelianHomeomorphismGroup X] : CompactOpenHomeoGroup X := by
  apply compactOpenHomeoGroup_of_tendsto_id
  · intro I l f g hf hg
    apply tendsto_iff.mpr
    intro K hK U hU hKU
    filter_upwards [tendsto_iff.mp hf K hK U hU hKU,
      tendsto_iff.mp hg K hK U hU hKU] with i ef eg
    intro x hx
    by_cases he : f i x = x
    · rw [Homeomorph.trans_apply, he]
      exact eg hx
    rcases abelian_iff_pairs.mp inferInstance x (f i) he ((f i).trans (g i)) with e | e
    · rw [e]
      exact hKU hx
    rw [e]
    exact ef hx
  intro I l f hf
  apply hf.congr
  intro i
  ext x
  exact (f i).eq_symm_apply.mpr (involutive_of_totallySeparated (f i) x)

end TopologyByExample.IndependentProjection
