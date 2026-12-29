/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedPoints.Graph.GraphRealize
public import TopologyByExample.Theorems.CWFixedPoints.Transfer.Plan
public import TopologyByExample.Theorems.CWFixedPoints.Transfer.Pairs

/-!
# Assigning the graph models

Label every vertex, every negative model and each strictly interior
positive model by an accepting cell. These give a realized plan with
the expected signed contributions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.EdgeSpace.Layout

variable {X Y ι κ α : Type} [TopologicalSpace X] [TopologicalSpace Y] [T2Space Y]
  [NormalSpace Y] [DecidableEq ι] [Fintype κ] [Fintype α]
  {G : EdgeSpace Y} (L : Layout G κ)

theorem assign (j : C(Y, X)) (A : ι → C(I, X) → Prop)
    (v : G.V → ι) (d : κ → ι) (g : α → ι) (p : α → κ) (hp : Function.Injective p)
    (hq : ∀ b, (L.pair (p b)).q < 1) (hc : ∀ a, (L.pair a).q < 1 → a ∈ range p)
    (hv : ∀ a, A (v a) (ContinuousMap.const I (j (G.vertex a))))
    (hd : ∀ a, A (d a) (j.comp (L.negative a).path))
    (hg : ∀ b, A (g b) (j.comp (L.positive (p b)).path)) :
    ∃ Q : Plan j A, Q.Realized ∧ ∀ i, Q.charge i =
      (∑ a, unitCharge (v a) i) + ((∑ a, if d a = i then (-1 : ℤ) else 0) +
        ∑ b, unitCharge (g b) i) := by
  let M : G.V ⊕ κ ⊕ α → IntervalModel Y :=
    Sum.elim (IntervalModel.point ∘ G.vertex) (Sum.elim L.negative (L.positive ∘ p))
  let t : G.V ⊕ κ ⊕ α → ι := Sum.elim v (Sum.elim d g)
  have hvn (u : G.V) (a : κ) :
      Disjoint (IntervalModel.point (G.vertex u)).locus (L.negative a).locus := by
    rw [IntervalModel.point_locus, disjoint_singleton_left]
    exact fun h ↦ L.away_vertex u a (L.negative_subset a h)
  have hvp (u : G.V) (b : α) :
      Disjoint (IntervalModel.point (G.vertex u)).locus (L.positive (p b)).locus := by
    rw [IntervalModel.point_locus, disjoint_singleton_left]
    exact fun h ↦ L.away_vertex u _ (L.positive_subset (hq b) h)
  have hsep : Pairwise fun a b ↦ Disjoint (M a).locus (M b).locus := by
    rintro (a | a | a) (b | b | b) h
    · simp only [M, Sum.elim_inl, Function.comp_apply, IntervalModel.point_locus]
      exact disjoint_singleton.mpr (G.inj.ne (fun he ↦ h (he ▸ rfl)))
    · exact hvn a b
    · exact hvp a b
    · exact (hvn b a).symm
    · exact (L.disjoint_slots (show a ≠ b from fun he ↦ h (he ▸ rfl))).mono
        (L.negative_subset a) (L.negative_subset b)
    · exact L.separate_signs _ (hq b)
    · exact (hvp b a).symm
    · exact (L.separate_signs _ (hq a)).symm
    exact (L.disjoint_slots (hp.ne (show a ≠ b from fun he ↦ h (he ▸ rfl)))).mono
      (L.positive_subset (hq a)) (L.positive_subset (hq b))
  have hacc (a) : A (t a) (j.comp (M a).path) := by
    rcases a with a | a | a
    · exact hv a
    · exact hd a
    exact hg a
  let Q : Plan j A := ⟨G.V ⊕ κ ⊕ α, M, t, hsep, hacc⟩
  obtain ⟨f, H, h₁, h₂, h₃, h₄⟩ := L.motion
  refine ⟨Q, ⟨f, H, ?_, ?_⟩, ?_⟩
  · rintro (a | a | a)
    · exact h₁ a
    · exact h₂ a
    exact h₃ _ (hq a)
  · intro y hy
    rcases h₄ y hy with ⟨a, rfl⟩ | ⟨a, ha⟩ | ⟨a, hq, ha⟩
    · exact ⟨.inl a, by
        change G.vertex a ∈ (IntervalModel.point (G.vertex a)).locus
        rw [IntervalModel.point_locus]; rfl⟩
    · exact ⟨.inr (.inl a), ha⟩
    obtain ⟨b, rfl⟩ := hc a hq
    exact ⟨.inr (.inr b), ha⟩
  intro i
  change (∑ a : G.V ⊕ κ ⊕ α, if t a = i then (M a).weight else 0) = _
  rw [Fintype.sum_sum_type, Fintype.sum_sum_type]
  simp only [M, t, Sum.elim_inl, Sum.elim_inr, Function.comp_apply,
    negative, positive, IntervalModel.weight_map, Crossing.weight, IntervalModel.point_weight,
    unitCharge]

end TopologyByExample.FixedPointIndex.EdgeSpace.Layout
