/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StableGerm.Path
public import TopologyByExample.Theorems.FiniteTracks.Match
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Matching homotopic paths by an ambient isotopy

Pull a nearby path back by an ambient lift of the first path. The
pulled-back path lies in a chart about the starting point. The matching
isotopy in that chart gives the required local step by conjugation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.Tracks

variable {X V : Type} [MetricSpace X] [NormedAddCommGroup V] [NormedSpace ℝ V]
    [ProperSpace V] [TietzeExtension.{0, 0} V]

/-- A homotopy of paths relative to their endpoints can be realised
on the two end paths by an isotopy from and to the identity. -/
theorem match_homotopy (hc : ∀ x : X, ∃ e : V → X, IsOpenEmbedding e ∧ e 0 = x)
    (P : C(I × I, X)) {x y : X} (h₀ : ∀ a, P (a, 0) = x) (h₁ : ∀ a, P (a, 1) = y) :
    ∃ G : Isotopy X, (∀ z, G.map 1 z = z) ∧ ∀ t, G.map t (P (0, t)) = P (1, t) := by
  let Q (a : I) (_ : Unit) (t : I) := P (a, t)
  suffices Matches (Q 0) (Q 1) by
    obtain ⟨G, hg, hG⟩ := this
    exact ⟨G, hg, hG ()⟩
  apply Matches.of_near Q
  intro a
  have ha : Continuous fun t ↦ P (a, t) :=
    P.continuous.comp (continuous_const.prodMk continuous_id)
  obtain ⟨F, hf⟩ := lift_path (V := V) ha fun t ↦ by
    obtain ⟨e, he, he'⟩ := hc (P (a, t))
    exact ⟨e, he, 0, he'⟩
  have hF (t : I) : F.map t x = P (a, t) := by rw [← h₀ a]; exact hf t
  obtain ⟨e, he, he'⟩ := hc x
  have hx : x ∈ range e := ⟨0, he'⟩
  let p (w : I × I) := (F.map w.2).symm (P w)
  have hp : Continuous p := F.continuous_symm.comp (continuous_snd.prodMk P.continuous)
  have hp' (t : I) : p (a, t) = x := (F.map t).symm_apply_eq.mpr (hF t).symm
  have hu : ∀ᶠ b in 𝓝 a, ∀ t ∈ (univ : Set I), p (b, t) ∈ range e := by
    apply isCompact_univ.eventually_forall_of_forall_eventually
    intro t _
    exact hp.continuousAt.eventually (he.isOpen_range.eventually_mem (by rw [hp']; exact hx))
  filter_upwards [hu] with b hb
  have heq (t) (ht : P (b, t) = P (a, t)) : x = p (b, t) :=
    ((F.map t).symm_apply_eq.mpr (ht.trans (hF t).symm)).symm
  obtain ⟨L, -, hl, hl'⟩ := match_in_chart he (p := fun _ ↦ x) (q := fun t ↦ p (b, t))
    continuous_const (hp.comp (continuous_const.prodMk continuous_id))
    (heq _ ((h₀ b).trans (h₀ a).symm)) (fun _ ↦ hx) (fun t ↦ hb t trivial)
  refine ⟨F.inverse.trans (L.trans F), fun z ↦ ?_, fun _ t ↦ ?_⟩
  · change F.map 1 (L.map 1 ((F.map 1).symm z)) = z
    rw [hl' 1 (heq _ ((h₁ b).trans (h₁ a).symm)), Homeomorph.apply_symm_apply]
  change F.map t (L.map t (p (a, t))) = P (b, t)
  rw [hp', hl]
  exact (F.map t).apply_symm_apply _

assert_standard_axioms match_homotopy

end TopologyByExample.FixedPointIndex.Tracks
