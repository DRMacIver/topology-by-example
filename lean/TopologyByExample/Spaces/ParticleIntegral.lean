/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Homotopy.Lifting

/-!
# A covering space from local increments

A locally additive increment defines a covering with discrete real fibres.
Suppose specialization preserves the lifted height, and all points have a
common generalization with a fixed point of the space. Then along any path
in a simply connected space the total increment must vanish.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public noncomputable section

open Topology Filter Set
open scoped unitInterval

namespace TopologyByExample.Particles

variable {X : Type*} [TopologicalSpace X] (δ : X → X → ℝ)

/-- A height over each point, transported locally by the given increment. -/
private structure Sheet (δ : X → X → ℝ) where
  base : X
  height : ℝ

/-- In a basic neighbourhood the height varies by the prescribed increment. -/
private instance : TopologicalSpace (Sheet δ) where
  IsOpen S := ∀ p ∈ S, ∀ᶠ y in 𝓝 p.base, (⟨y, p.height + δ p.base y⟩ : Sheet δ) ∈ S
  isOpen_univ _ _ := Eventually.of_forall fun _ ↦ mem_univ _
  isOpen_inter _ _ hs ht p hp := (hs p hp.1).and (ht p hp.2)
  isOpen_sUnion _ hs p hp := by
    obtain ⟨s, hs', hp'⟩ := mem_sUnion.mp hp
    exact (hs s hs' p hp').mono fun _ h ↦ mem_sUnion.mpr ⟨s, hs', h⟩

private theorem continuous_base : Continuous (Sheet.base : Sheet δ → X) :=
  ⟨fun _ hs _ hp ↦ hs.mem_nhds hp⟩

private theorem continuous_pair {Y : Type*} [TopologicalSpace Y] {a : Y → X} {f : Y → ℝ}
    (ha : Continuous a) (d : ∀ t, ∀ᶠ u in 𝓝 t, δ (a t) (a u) = f u - f t) :
    Continuous (fun t ↦ (⟨a t, f t⟩ : Sheet δ)) := by
  refine ⟨fun S hS ↦ isOpen_iff_mem_nhds.mpr fun t ht ↦ ?_⟩
  have h : ∀ᶠ y in 𝓝 (a t), (⟨y, f t + δ (a t) y⟩ : Sheet δ) ∈ S :=
    hS ⟨a t, f t⟩ ht
  filter_upwards [(ha.tendsto t).eventually h, d t] with u hu du
  rwa [du, add_sub_cancel] at hu

private def chart (x : X) (U : Set X) (hU : IsOpen U)
    (add : ∀ y ∈ U, ∀ᶠ z in 𝓝 y, δ x z = δ x y + δ y z) :
    ((Sheet.base : Sheet δ → X) ⁻¹' U) ≃ₜ U × WithDiscreteTopology ℝ where
  toFun p := (⟨p.val.base, p.property⟩, .toTopology ⊥ (p.val.height - δ x p.val.base))
  invFun q := ⟨⟨q.1.val, q.2.ofTopology + δ x q.1.val⟩, q.1.property⟩
  left_inv := by
    rintro ⟨⟨y, r⟩, hy⟩
    simp
  right_inv := by
    rintro ⟨⟨y, hy⟩, ⟨r⟩⟩
    simp
  continuous_toFun := by
    refine .prodMk (((continuous_base δ).comp continuous_subtypeVal).subtype_mk _) ?_
    refine ⟨fun V _ ↦ isOpen_induced_iff.mpr ?_⟩
    refine ⟨{p : Sheet δ | p.base ∈ U ∧
      WithTopology.toTopology ⊥ (p.height - δ x p.base) ∈ V}, ?_, ?_⟩
    · intro p hp
      filter_upwards [hU.mem_nhds hp.1, add p.base hp.1] with z hz h
      refine ⟨hz, ?_⟩
      rw [h, add_sub_add_right_eq_sub]
      exact hp.2
    · ext p
      exact and_iff_right p.property
  continuous_invFun := by
    refine continuous_prod_of_discrete_right.mpr fun r ↦ Continuous.subtype_mk ?_ _
    apply continuous_pair δ continuous_subtypeVal
    intro y
    filter_upwards [(continuous_subtypeVal.tendsto y).eventually (add _ y.property)] with z hz
    simp [hz]

private theorem covering (add : ∀ x, ∀ᶠ y in 𝓝 x, ∀ᶠ z in 𝓝 y, δ x z = δ x y + δ y z) :
    IsCoveringMap (Sheet.base : Sheet δ → X) := by
  intro x
  obtain ⟨U, hU, ho, hx⟩ := mem_nhds_iff.mp (add x)
  exact .to_isEvenlyCovered_preimage («I» := WithDiscreteTopology ℝ)
    ⟨inferInstance, U, hx, ho, ho.preimage (continuous_base δ),
      chart δ x U ho (fun _ h ↦ hU h), fun _ ↦ rfl⟩

private theorem height_joined (zero : ∀ x y, y ⤳ x → δ x y = 0)
    (r : ℝ) (x y : X) (h : y ⤳ x) : Joined (⟨y, r⟩ : Sheet δ) ⟨x, r⟩ := by
  have h' : (⟨y, r⟩ : Sheet δ) ⤳ ⟨x, r⟩ := by
    refine specializes_iff_forall_open.mpr fun S hS hp ↦ ?_
    have hv : (⟨y, r + δ x y⟩ : Sheet δ) ∈ S := h.pure_le_nhds (hS ⟨x, r⟩ hp)
    rwa [zero x y h, add_zero] at hv
  exact (h'.joinedIn (mem_univ _) (mem_univ _)).joined

/-- If every point has a common generalization with a fixed point, any path
with nonzero total increment obstructs simple connectedness. The increment
must add locally and vanish on specializations. -/
theorem not_simplyConnected_of_increments
    (add : ∀ x, ∀ᶠ y in 𝓝 x, ∀ᶠ z in 𝓝 y, δ x z = δ x y + δ y z)
    (zero : ∀ x y, y ⤳ x → δ x y = 0) (o : X) (zig : ∀ x, ∃ z, z ⤳ x ∧ z ⤳ o)
    (a : I → X) (ha : Continuous a) (f : I → ℝ) (hf : f 0 ≠ f 1)
    (d : ∀ t, ∀ᶠ u in 𝓝 t, δ (a t) (a u) = f u - f t) : ¬ SimplyConnectedSpace X := by
  intro hX
  have join (x : X) : Joined (⟨x, f 0⟩ : Sheet δ) ⟨o, f 0⟩ := by
    obtain ⟨z, hx, ho⟩ := zig x
    exact (height_joined δ zero _ x z hx).symm.trans (height_joined δ zero _ o z ho)
  obtain ⟨p⟩ := (join (a 0)).trans (join (a 1)).symm
  let q : Path (a 0) (a 1) := ⟨⟨a, ha⟩, rfl, rfl⟩
  let lift : C(I, Sheet δ) := ⟨fun t ↦ ⟨a t, f t⟩, continuous_pair δ ha d⟩
  have cov := covering δ add
  let e : (Sheet.base : Sheet δ → X) ⁻¹' {a 0} := ⟨⟨a 0, f 0⟩, rfl⟩
  have eq : Path.Homotopic.Quotient.mk (p.map cov.continuous) = .mk q :=
    Subsingleton.elim _ _
  have hp : (cov.monodromy (.mk (p.map cov.continuous)) e : Sheet δ) = p 1 :=
    cov.monodromy_eq_apply_one (Γ := p.toContinuousMap) rfl p.source
  have hq : (cov.monodromy (.mk q) e : Sheet δ) = lift 1 :=
    cov.monodromy_eq_apply_one (Γ := lift) rfl rfl
  rw [eq, hq, p.target] at hp
  exact hf (congrArg Sheet.height hp.symm)

end TopologyByExample.Particles
