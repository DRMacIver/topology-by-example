/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UniformPaths.Cover
public import TopologyByExample.Spaces.UniformPaths.Surjections
public import TopologyByExample.Spaces.UniformPaths.Forced
public import TopologyByExample.Spaces.UniformPaths.Samples

/-!
# A uniformly pathwise connected continuum with no null-homotopic surjection

We give a construction proving the negative answer to Bellamy's question reported by
I. Krzemińska and J. R. Prajs, A non-g-contractible uniformly path connected continuum
(1999), DOI 10.1016/S0166-8641(97)00194-6. The proof here combines parallel turns,
labelled spokes, and a lifting obstruction. A bounded real lift of an onto map's phase
would force the spiral to reach more spoke labels than a compact countably parametrized
family can reach.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Set Topology Function TopologicalSpace

namespace TopologyByExample.UniformPaths

open scoped OnePoint unitInterval

/-- The circular phase of an onto self-map has no continuous lift to the real line. -/
theorem no_lift {f : X → X} (hf : Continuous f) (hs : Surjective f)
    {F : X → ℝ} (hF : Continuous F) (e : ∀ x, (F x : Phase) = phase (f x)) : False := by
  let := isPreconnected_iff_preconnectedSpace.mp spiral_preconnected
  let g : spiral → X := fun x => f x.val
  let G : spiral → ℝ := fun x => F x.val
  have hg : Continuous g := hf.comp continuous_subtypeVal
  have hG : Continuous G := hF.comp continuous_subtypeVal
  obtain ⟨M, hM⟩ := (isCompact_range hF.abs).bddAbove
  have hb : ∀ x, |G x| ≤ M := fun x => hM ⟨x.val, rfl⟩
  have hl : ∀ᶠ n : ℕ in atTop, centre n ∞ ∈ range g := by
    filter_upwards [maps_spiral hf hs] with n hn
    obtain ⟨x, hx, he⟩ := hn
    exact ⟨⟨x, hx⟩, he⟩
  let := countable_K
  have h : Continuous fun p : K × I => f (turn p.1 ∞ p.2) :=
    hf.comp (continuous_turn.comp
      (show Continuous (fun p : K × I => ((p.1, ∞), p.2)) by fun_prop))
  apply misses_label h
  intro k
  obtain ⟨n, hn, ⟨x, hx⟩, he⟩ := forced_labels hg hG (fun y => e y.val) hb hl k
  obtain ⟨i, t, rfl⟩ := mem_iUnion.mp hx
  exact ⟨n, hn, ((i : K), t), he⟩

/-- This continuum admits no null-homotopic continuous self-surjection. -/
theorem no_null_surjection : ¬NullSurjection X := by
  rintro ⟨f, o, H, hf, hs, hH, h₀, h₁⟩
  have h : Continuous (fun p => phase (H p)) := continuous_phase.comp hH
  obtain ⟨F, hF, e⟩ := lift_null h (f := phase ∘ f) (o := phase o)
    (fun x => congrArg phase (h₀ x)) (fun x => congrArg phase (h₁ x))
  exact no_lift hf hs hF e

/-- A nondegenerate compact connected metric space with uniform path families
covering the whole space between each pair, and no null-homotopic self-surjection. -/
theorem counterexample :
    ∃ (Y : Type) (_ : MetricSpace Y), Nontrivial Y ∧ CompactSpace Y ∧ ConnectedSpace Y ∧
      UniformCover Y ∧ ¬NullSurjection Y :=
  ⟨X, inferInstance, inferInstance, inferInstance, inferInstance, cover, no_null_surjection⟩

end TopologyByExample.UniformPaths
