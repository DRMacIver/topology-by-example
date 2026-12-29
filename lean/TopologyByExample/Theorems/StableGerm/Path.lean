/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StableGerm.Move
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A path as the track of a point

For a path in a manifold, consider the family obtained by stopping
at each parameter. Two nearby stopping times differ by a motion in
one chart, so the set of stops admitting an ambient lift is clopen.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.Tracks

variable {X V : Type} [MetricSpace X] [NormedAddCommGroup V] [NormedSpace ℝ V]
    [ProperSpace V] [TietzeExtension.{0, 0} V] {p : I → X}

private theorem stopped_near (hp : Continuous p) (a : I)
    {e : V → X} (he : IsOpenEmbedding e) (ha : p a ∈ range e) :
    ∀ᶠ b in 𝓝 a, ∃ G : Isotopy X, ∀ t, G.map t (p (min t a)) = p (min t b) := by
  let u (b t : I) := p (min (max (min a b) t) a)
  let v (b t : I) := p (min (max (min a b) t) b)
  have hu : Continuous fun w : I × I ↦ u w.1 w.2 := by unfold u; fun_prop
  have hv : Continuous fun w : I × I ↦ v w.1 w.2 := by unfold v; fun_prop
  have hev : ∀ᶠ b in 𝓝 a, ∀ t ∈ (univ : Set I),
      u b t ∈ range e ∧ v b t ∈ range e := by
    apply isCompact_univ.eventually_forall_of_forall_eventually
    intro t _
    apply Filter.Eventually.and
    · apply hu.continuousAt.eventually (he.isOpen_range.eventually_mem _)
      simpa only [u, min_self, min_eq_right (le_max_left a t)] using ha
    · apply hv.continuousAt.eventually (he.isOpen_range.eventually_mem _)
      simpa only [v, min_self, min_eq_right (le_max_left a t)] using ha
  filter_upwards [hev] with b hb
  have heq (t) (ht : t ≤ min a b) : u b t = v b t := by
    simp only [u, v, max_eq_left ht, min_eq_left (min_le_left a b),
      min_eq_left (min_le_right a b)]
  obtain ⟨G, -, hg, hfix⟩ := match_in_chart he
    (hu.comp (continuous_const.prodMk continuous_id))
    (hv.comp (continuous_const.prodMk continuous_id)) (heq 0 bot_le)
    (fun t ↦ (hb t trivial).1) (fun t ↦ (hb t trivial).2)
  refine ⟨G, fun t ↦ ?_⟩
  rcases le_total t (min a b) with ht | ht
  · rw [hfix _ (heq _ ht), min_eq_left (ht.trans (min_le_left _ _)),
      min_eq_left (ht.trans (min_le_right _ _))]
  simpa only [Function.comp_apply, id_eq, u, v, max_eq_right ht] using hg t

/-- A path covered by Euclidean charts is the evaluation of an isotopy
at its initial point. -/
theorem lift_path (hp : Continuous p)
    (hc : ∀ t, ∃ e : V → X, IsOpenEmbedding e ∧ p t ∈ range e) :
    ∃ F : Isotopy X, ∀ t, F.map t (p 0) = p t := by
  let S := {a : I | ∃ F : Isotopy X, ∀ t, F.map t (p 0) = p (min t a)}
  have h (a : I) : ∀ᶠ b in 𝓝 a, a ∈ S ↔ b ∈ S := by
    obtain ⟨e, he, ha⟩ := hc a
    filter_upwards [stopped_near hp a he ha] with b hb
    obtain ⟨G, hg⟩ := hb
    constructor
    · rintro ⟨F, hf⟩
      exact ⟨F.trans G, fun t ↦ (congrArg (G.map t) (hf t)).trans (hg t)⟩
    rintro ⟨F, hf⟩
    exact ⟨F.trans G.inverse, fun t ↦ (G.map t).symm_apply_eq.mpr ((hf t).trans (hg t).symm)⟩
  have ho : IsOpen S :=
    isOpen_iff_mem_nhds.mpr fun a ha ↦ (h a).mono (fun _ hb ↦ hb.mp ha)
  have hh : IsOpen Sᶜ :=
    isOpen_iff_mem_nhds.mpr fun a ha ↦ (h a).mono (fun _ hb ↦ mt hb.mpr ha)
  have h₀ : 0 ∈ S := ⟨Isotopy.refl X, fun t ↦ congrArg p (min_eq_right bot_le).symm⟩
  have hs : S = univ := IsClopen.eq_univ ⟨isOpen_compl_iff.mp hh, ho⟩ ⟨0, h₀⟩
  obtain ⟨F, hf⟩ := hs.ge (mem_univ (1 : I))
  exact ⟨F, fun t ↦ (hf t).trans (congrArg p (min_eq_left le_top))⟩

assert_standard_axioms lift_path

end TopologyByExample.FixedPointIndex.Tracks
