/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesAdditiveFit

/-!
# Matching on a dense graph in both directions

A match on a marked source or marked image is already achieved
by injectivity of first projection. Outside the marked fibres the
remaining adjustment can be arbitrarily small.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesAdditive

open JonesGraph

/-- Two dense sets in one graph, prepared for a new motion. -/
structure Pair (f : ℝ → ℝ) (D E : Set Plane) : Prop where
  dense_left : Dense D
  dense_right : Dense E
  left : ∀ p ∈ D, f p.1 = p.2
  right : ∀ p ∈ E, f p.1 = p.2

namespace Pair

variable {D E K : Set Plane} {f : ℝ → ℝ} {m : Motion} {c d : ℝ}

theorem constraint (h : Pair f D E) (hk : K ⊆ D) (ht : MapsTo m.skew K E) :
    ∀ x ∈ Prod.fst '' K, f (m.h x) = m.h.slope x * f x + m.b x := by
  rintro _ ⟨p, hp, rfl⟩
  rw [h.left p (hk hp)]
  exact h.right _ (ht hp)

theorem forward (h : Pair f D E) (hk : K ⊆ D) (ht : MapsTo m.skew K E)
    (hf : K.Finite) (hm : Step c Motion.origin m) (hs : c + d ≤ 1 / 2) (hd : 0 < d)
    {p : Plane} (hp : p ∈ D) :
    ∃ e, Step d m e ∧ Motion.Keeps (Prod.fst '' K) m e ∧ e.skew p ∈ E := by
  by_cases hb : p.1 ∈ Prod.fst '' K
  · obtain ⟨q, hq, he⟩ := hb
    have he' : q = p := Prod.ext he (by rw [← h.left _ (hk hq), ← h.left _ hp, he])
    subst q
    exact ⟨m, (Step.refl m).mono hd.le, fun _ _ ↦ rfl, ht hq⟩
  have hl : Tendsto (fun q : Plane ↦ (p, q)) (𝓝 (m.skew p)) (𝓝 (p, m.skew p)) :=
    tendsto_const_nhds.prodMk_nhds tendsto_id
  obtain ⟨q, hq, e, he, hu, heq⟩ := h.dense_right.inter_nhds_nonempty
    (hl.eventually (Motion.fit hm hs hd (hf.image _) p hb))
  exact ⟨e, he, hu, (show e.skew p = q from heq).symm ▸ hq⟩

theorem backward (h : Pair f D E) (ht : MapsTo m.skew K E)
    (hf : K.Finite) (hm : Step c Motion.origin m) (hs : c + d ≤ 1 / 2) (hd : 0 < d)
    {q : Plane} (hq : q ∈ E) (hk : K ⊆ D) :
    ∃ e, Step d m e ∧ Motion.Keeps (Prod.fst '' K) m e ∧ ∃ p ∈ D, e.skew p = q := by
  let x := m.skew.symm q
  have hx : m.skew x = q := m.skew.apply_symm_apply q
  by_cases hb : x.1 ∈ Prod.fst '' K
  · obtain ⟨p, hp, he⟩ := hb
    have he' : (m.skew p).1 = q.1 := (congrArg m.h he).trans (congrArg Prod.fst hx)
    have hy := Prod.ext he' (by rw [← h.right _ (ht hp), ← h.right _ hq, he'])
    exact ⟨m, (Step.refl m).mono hd.le, fun _ _ ↦ rfl, p, hk hp, hy⟩
  have hl : Tendsto (fun p : Plane ↦ (p, q)) (𝓝 x) (𝓝 (x, m.skew x)) := by
    rw [hx]
    exact tendsto_id.prodMk_nhds tendsto_const_nhds
  obtain ⟨p, hp, e, he, hu, heq⟩ := h.dense_left.inter_nhds_nonempty
    (hl.eventually (Motion.fit hm hs hd (hf.image _) x hb))
  exact ⟨e, he, hu, p, hp, heq⟩

end Pair

end TopologyByExample.JonesAdditive
