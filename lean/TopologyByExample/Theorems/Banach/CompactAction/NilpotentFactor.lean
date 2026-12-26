/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.CompactAction.DualAction
public import TopologyByExample.Theorems.Banach.CompactAction.CollapseAction

/-!
# Factors obstructed by pointwise limits of involutions

If a pointwise limit T of involutions sends the whole space into a
closed invariant set after two steps but not after one step, collapsing
that set gives a factor admitting no Hilbert model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Banach

universe u

variable {G : Type*} [Group G] [TopologicalSpace G]
  {X : Type u} [TopologicalSpace X]

/-- Representability of a compact action on the weak dual of a real Hilbert space. -/
def HasHilbertModel (a : G → X → X) : Prop :=
  ∃ (H : Type u) (_ : NormedAddCommGroup H) (_ : InnerProductSpace ℝ H)
    (_ : CompleteSpace H) (π : StrongLinearAction G H) (α : X → StrongDual ℝ H),
    IsWeakStarModel a π α

/-- A pointwise limit of involutions of a Hilbert action is injective
on its own range. -/
theorem HasHilbertModel.eq_of_involution_limit {a : G → X → X} (h : HasHilbertModel a)
    {I : Type*} {l : Filter I} [l.NeBot] {g : I → G} {T : X → X}
    (hg : ∀ i, (g i)⁻¹ = g i) (ht : ∀ x, Tendsto (fun i ↦ a (g i) x) l (𝓝 (T x)))
    {x y : X} (he : T (T x) = T (T y)) : T x = T y := by
  obtain ⟨H, _, _, _, π, α, hα⟩ := h
  exact hα.eq_of_inverse_limits ht (S := T) (by simp only [hg]; exact ht) he

/-- If the square of a limit of involutions lands in a closed invariant set,
but the limit itself does not, the corresponding factor has no Hilbert model. -/
theorem IsContinuousAction.exists_nonHilbert_factor [MetrizableSpace X] [CompactSpace X]
    [DiscreteTopology G] {a : G → X → X} (ha : IsContinuousAction a)
    {s : Set X} (hc : IsClosed s) (hi : ∀ g, MapsTo (a g) s s)
    {I : Type*} {l : Filter I} [l.NeBot] {g : I → G} {T : X → X}
    (hg : ∀ i, (g i)⁻¹ = g i) (ht : ∀ x, Tendsto (fun i ↦ a (g i) x) l (𝓝 (T x)))
    (hs : ∀ x, T (T x) ∈ s) (hx : ∃ x, T x ∉ s) :
    ∃ (Y : Type u) (_ : TopologicalSpace Y) (b : G → Y → Y) (q : X → Y),
      CompactSpace Y ∧ MetrizableSpace Y ∧ IsContinuousAction b ∧
      Continuous q ∧ Function.Surjective q ∧ (∀ g x, q (a g x) = b g (q x)) ∧
      ¬HasHilbertModel b := by
  obtain ⟨x, hx⟩ := hx
  obtain ⟨Y, _, b, q, _, _, hb, hq, hqs, he, hf⟩ :=
    ha.exists_collapse hc ⟨_, hs x⟩ hi
  refine ⟨Y, inferInstance, b, q, inferInstance, inferInstance, hb, hq, hqs, he, ?_⟩
  intro hm
  choose u hu using hqs
  have hlim (z : X) : Tendsto (fun i ↦ b (g i) (q z)) l (𝓝 (q (T z))) :=
    ((hq.tendsto _).comp (ht z)).congr' (Eventually.of_forall fun i ↦ he (g i) z)
  let R (y : Y) := q (T (u y))
  have hr (y : Y) : Tendsto (fun i ↦ b (g i) y) l (𝓝 (R y)) := by
    simpa only [hu, R] using hlim (u y)
  have hR (z : X) : R (q z) = q (T z) := tendsto_nhds_unique (hr (q z)) (hlim z)
  have h₂ : R (R (q x)) = R (R (q (T x))) := by
    simp only [hR]
    exact (hf _ _).mpr (Or.inr ⟨hs x, hs (T x)⟩)
  have h₁ := hm.eq_of_involution_limit hg hr h₂
  rw [hR, hR, hf] at h₁
  exact hx (h₁.elim (fun h ↦ h ▸ hs x) And.left)

end TopologyByExample.Banach
