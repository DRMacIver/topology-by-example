/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Convex.Contractible
public import Mathlib.Topology.Connected.LocallyPathConnected
public import Mathlib.Analysis.Normed.Module.Convex
import Mathlib.Analysis.LocallyConvex.WithSeminorms

/-!
# Moving a puncture past a compact set

An unbounded complementary component of a compact set contains a point
outside any ball containing the set. Move the puncture there and use the
ball to contract the inclusion. Only the complement of the compact set
needs to be open for the path argument.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric

namespace TopologyByExample

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    {K : Set E} {p q : E}

omit [NormedSpace ℝ E] in
/-- Translating by the displacement of a moving puncture gives a homotopy
between the two inclusions, with the target of the second translated back. -/
theorem homotopic_inclusion_translate (h : JoinedIn Kᶜ p q) (e : K ⊆ {p}ᶜ)
    (f : C(K, ({p}ᶜ : Set E))) (hf : ∀ x, (f x).val = x.val - q + p) :
    (ContinuousMap.inclusion e).Homotopic f := by
  obtain ⟨γ, hγ⟩ := h
  have ha (t : unitInterval) (x : K) : x.val - γ t + p ∈ ({p}ᶜ : Set E) := by
    intro he
    change x.val - γ t + p = p at he
    have hx := sub_eq_zero.mp (add_eq_right.mp he)
    exact hγ t (hx ▸ x.property)
  refine ⟨⟨⟨fun tx ↦ ⟨_, ha tx.1 tx.2⟩, ?_⟩, ?_, ?_⟩⟩
  · exact ((continuous_subtypeVal.comp continuous_snd).sub
      (γ.continuous.comp continuous_fst) |>.add continuous_const).subtype_mk _
  · intro x
    apply Subtype.ext
    change x.val - γ 0 + p = x.val
    simp
  · intro x
    apply Subtype.ext
    change x.val - γ 1 + p = (f x).val
    rw [hf, γ.target]

/-- The inclusion of a compactum in a punctured real normed space is
nullhomotopic if the puncture lies in an unbounded complementary component. -/
theorem nullhomotopic_inclusion_puncture (hk : IsCompact K) (hp : p ∉ K)
    (hu : ¬ Bornology.IsBounded (connectedComponentIn Kᶜ p)) (e : K ⊆ {p}ᶜ) :
    (ContinuousMap.inclusion e).Nullhomotopic := by
  obtain ⟨r, hr, he⟩ := hk.isBounded.subset_ball_lt 0 0
  obtain ⟨q, hq, hq'⟩ := not_subset.mp
    (show ¬ connectedComponentIn Kᶜ p ⊆ ball 0 r from fun h ↦ hu (isBounded_ball.subset h))
  have hpc := hk.isClosed.isOpen_compl.connectedComponentIn.isConnected_iff_isPathConnected.mp
    (isConnected_connectedComponentIn_iff.mpr (show p ∈ Kᶜ from hp))
  have hj := (hpc.joinedIn p (mem_connectedComponentIn hp) q hq).mono
    (connectedComponentIn_subset _ _)
  let f : C(ball (0 : E) r, ({p}ᶜ : Set E)) :=
    ⟨fun x ↦ ⟨x.val - q + p, fun h ↦ hq' (by
      have hx : x.val = q := sub_eq_zero.mp (add_eq_right.mp h)
      exact hx ▸ x.property)⟩, by fun_prop⟩
  have := (convex_ball (0 : E) r).contractibleSpace ⟨0, mem_ball_self hr⟩
  obtain ⟨a, ha⟩ := ((id_nullhomotopic _).comp_left (ContinuousMap.inclusion he)).comp_right f
  exact ⟨a, (homotopic_inclusion_translate hj e (f.comp (ContinuousMap.inclusion he))
    (fun _ ↦ rfl)).trans ha⟩

end TopologyByExample
