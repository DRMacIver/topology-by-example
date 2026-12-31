/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointChartAction
public import TopologyByExample.Theorems.FixedPointChartChange

/-!
# Uniform limits of restrictions of ambient isotopies

The condition of being uniformly approximable by an isotopy endpoint
is closed under changes within one chart core. The limiting maps need
not be injective. The actual approximations remain embeddings throughout
and supply coordinates on the parameter space for the next approximation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex

variable {m : ℕ} {P X : Type} [MetricSpace X]

/-- The map g is a uniform limit of maps obtained by moving b by an
ambient isotopy fixed outside O. -/
@[expose] def AmbientLimit (O : Set X) (b g : P → X) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ H : Isotopy X, (∀ t y, y ∉ O → H.map t y = y) ∧
    ∀ x, dist (H.map 1 (b x)) (g x) < ε

namespace AmbientLimit

variable {O : Set X} {b g h : P → X}

theorem refl (O : Set X) (b : P → X) : AmbientLimit O b b :=
  fun _ hε ↦ ⟨.refl _, fun _ _ _ ↦ rfl, fun _ ↦ (dist_self _).trans_lt hε⟩

theorem of_approx (ha : ∀ ε : ℝ, 0 < ε →
    ∃ g : P → X, AmbientLimit O b g ∧ ∀ x, dist (g x) (h x) < ε) :
    AmbientLimit O b h := by
  intro ε hε
  obtain ⟨g, hg, hnear⟩ := ha _ (half_pos hε)
  obtain ⟨F, hF, hd⟩ := hg _ (half_pos hε)
  refine ⟨F, hF, fun x ↦ ?_⟩
  exact (dist_triangle _ _ _).trans_lt ((add_lt_add (hd x) (hnear x)).trans_eq (add_halves ε))

variable [TopologicalSpace P] [CompactSpace P] [CompactSpace X]

/-- A change between two positions inside a small chart core preserves
ambient approximability. -/
theorem change (hm : 4 ≤ m) (hb : OnChartLines m b) (hg : AmbientLimit O b g)
    {e : (Fin m → ℝ) → X} (he : IsOpenEmbedding e) (hs : range e ⊆ O)
    (hh : Continuous h) (hc : CoreChange e g h) : AmbientLimit O b h := by
  intro ε hε
  obtain ⟨δ, hδ, hd⟩ := hc.prepare he hh (half_pos hε)
  obtain ⟨F, hF, hnear⟩ := hg _ hδ
  have hq := hb.move (F.map 1)
  obtain ⟨f, hf, hin, hout⟩ := hd _ hq.embedding hnear
  obtain ⟨H, hH, ha⟩ := hq.approximate_action hm he hf (half_pos hε)
  refine ⟨F.trans H, fun t y hy ↦ ?_, fun x ↦ ?_⟩
  · change H.map t (F.map t y) = _
    rw [hF _ _ hy, hH _ _ (fun h ↦ hy (hs h))]
  · change dist (H.map 1 (F.map 1 (b x))) _ < _
    by_cases hx : F.map 1 (b x) ∈ range e
    · obtain ⟨z, hz⟩ := hx
      exact (dist_triangle _ _ _).trans_lt
        ((add_lt_add (ha x z hz.symm) (hin x z hz.symm)).trans_eq (add_halves ε))
    rw [hH _ _ hx]
    exact (hout x hx).trans (half_lt_self hε)

end AmbientLimit

end TopologyByExample.FixedPointIndex
