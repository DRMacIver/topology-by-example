/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ShiftOrbit.Shell
public import Mathlib.Topology.LocallyConstant.Basic

/-!
# Filter images forbid nonlocally constant maps

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.ShiftOrbit

open RigidTraces (Free)
open Cardinal hiding univ

/-- Free ultrafilters that are images of restrictions of point
neighbourhood filters to arbitrary subsets of a space. -/
def images (X : Type*) [TopologicalSpace X] : Set Free :=
  {r | ∃ (x : X) (A : Set X) (f : X → ℕ), map f (𝓝[A] x) = (r.val : Filter ℕ)}

/-- A countable space can witness at most continuum many such images. -/
theorem mk_images (X : Type) [TopologicalSpace X] [Countable X] : #(images X) ≤ 𝔠 := by
  let C := X × Set X × (X → ℕ)
  have h : #(images X) ≤ #C := by
    choose x A f h using fun r : images X ↦ r.property
    refine mk_le_of_injective (f := fun r ↦ (x r, A r, f r)) ?_
    intro r s he
    obtain ⟨hx, ha, hf⟩ := Prod.mk.inj he |>.imp_right Prod.mk.inj
    exact Subtype.ext (Subtype.ext (Ultrafilter.coe_injective
      ((h r).symm.trans (by rw [hx, ha, hf, h]))))
  apply h.trans
  have hX : #X ≤ ℵ₀ := mk_le_aleph0
  have hs : #(Set X) ≤ 𝔠 := by
    rw [mk_set, ← two_power_aleph0]
    exact power_le_power_left (by norm_num) hX
  have hf : #(X → ℕ) ≤ 𝔠 := by
    rw [mk_arrow, lift_id, lift_id, mk_nat, ← aleph0_power_aleph0]
    exact power_le_power_left aleph0_ne_zero hX
  simp only [C, mk_prod, lift_id]
  exact (mul_le_mul' hX (mul_le_mul' hs hf)).trans_eq
    (by rw [continuum_mul_self, aleph0_mul_continuum])

variable {Y Z : Type*} [TopologicalSpace Y] [TopologicalSpace Z]

/-- Images of neighbourhood filters persist in every ambient space. -/
theorem images_mono {i : Z → Y} (hi : IsEmbedding i) : images Z ⊆ images Y := by
  rintro r ⟨z, A, f, h⟩
  refine ⟨i z, i '' A, extend i f (fun _ ↦ 0), ?_⟩
  rw [← hi.map_nhdsWithin_eq, map_map, show extend i f (fun _ ↦ 0) ∘ i = f from
    funext (hi.injective.extend_apply _ _), h]

namespace Action

variable {G : Type} [Group G] (a : Action G) {r : Free}

/-- Even a continuous map that merely fails local constancy at one
point forces the chosen filter to occur in the source. -/
theorem locally_constant (h : r ∉ images Z) {f : Z → a.Lift r} (hf : Continuous f) :
    IsLocallyConstant f := by
  apply (IsLocallyConstant.iff_eventually_eq _).mpr
  intro z
  by_contra hn
  let B := {x | f x = f z}
  have hb : NeBot (𝓝[Bᶜ] z) := ⟨fun he ↦ hn (mem_iff_inf_principal_compl.mpr he)⟩
  obtain ⟨e, he⟩ := a.to_identity r (f z)
  have ht : Tendsto (e ∘ f) (𝓝[Bᶜ] z) (𝓝[≠] (a.pt r 1)) := by
    rw [← he]
    refine tendsto_inf.mpr ⟨((e.continuous.comp hf).continuousAt.mono_left nhdsWithin_le_nhds),
      tendsto_principal.mpr ?_⟩
    exact mem_of_superset self_mem_nhdsWithin fun x hx h ↦ hx (e.injective h)
  exact h ⟨z, Bᶜ, a.index r ∘ (e ∘ f), r.val.unique ((a.index_tendsto r).comp ht)⟩

/-- Absence of the filter rules out a common nondiscrete subspace. -/
theorem discrete_common (h : r ∉ images Y) {i : Z → Y} {j : Z → a.Lift r}
    (hi : IsEmbedding i) (hj : IsEmbedding j) : DiscreteTopology Z := by
  have hl := a.locally_constant (fun hr ↦ h (images_mono hi hr)) hj.continuous
  refine discreteTopology_iff_isOpen_singleton.mpr fun z ↦ ?_
  rw [← show j ⁻¹' {j z} = {z} from Set.ext fun x ↦ hj.injective.eq_iff]
  exact hl _

/-- If the chosen filter does not occur in a space, continuous maps from its subspaces to the
lift are locally constant, and only discrete subspaces embed in the lift. -/
theorem subspace_maps (h : r ∉ images Y) {i : Z → Y} (hi : IsEmbedding i) {f : Z → a.Lift r}
    (hf : Continuous f) : IsLocallyConstant f ∧ (IsEmbedding f → DiscreteTopology Z) :=
  ⟨a.locally_constant (fun hr ↦ h (images_mono hi hr)) hf, fun hj ↦ a.discrete_common h hi hj⟩

end Action

end TopologyByExample.ShiftOrbit
