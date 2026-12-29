/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.TransitiveWreath.Power
import TopologyByExample.OpenProblems.Resolved.Opit2Ch38To55Part03
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# A transitive action without an equivariant compactification

Pass to the orbit of a tuple containing every possible label infinitely
often. This orbit contains the original space equivariantly for the
action at one distinguished coordinate. Apply the construction to the
variant of Pestov's action used for TBE-OP-0465. Every equivariant map from the
original space to a compact Hausdorff space is constant, so a compact
Hausdorff extension of the orbit action cannot exist.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.TransitiveWreath

open Opit2Ch38To55

variable {G X : Type} [Group G] [TopologicalSpace G] [TopologicalSpace X]
  {act : G → X → X}

/-- Restriction to one orbit. -/
theorem orbit_action (h : IsGAction act) (x : X) :
    ∃ a : G → range (fun g ↦ act g x) → range (fun g ↦ act g x), IsGAction a ∧
      (∀ y z, ∃ g, a g y = z) ∧ ∀ g y, (a g y).val = act g y.val := by
  let O := range (fun g ↦ act g x)
  have stable (g : G) (y : O) : act g y.val ∈ O := by
    obtain ⟨k, hk⟩ := y.property
    exact ⟨g * k, (h.2.2 g k x).trans (congrArg (act g) hk)⟩
  let a (g : G) (y : O) : O := ⟨_, stable g y⟩
  refine ⟨a, ⟨?_, fun y ↦ Subtype.ext (h.2.1 _),
    fun g k y ↦ Subtype.ext (h.2.2 g k _)⟩, ?_, fun _ _ ↦ rfl⟩
  · exact (h.1.comp (continuous_fst.prodMk
      (continuous_subtypeVal.comp continuous_snd))).subtype_mk _
  · intro y z
    obtain ⟨k, hk⟩ := y.property
    obtain ⟨l, hl⟩ := z.property
    refine ⟨l * k⁻¹, Subtype.ext ?_⟩
    change act (l * k⁻¹) y.val = z.val
    rw [← hk, ← h.2.2, inv_mul_cancel_right]
    exact hl

/-- A compactification of the orbit would separate points of the original space. -/
theorem transfer [IsTopologicalGroup G] [T2Space G] [T35Space X]
    (h : FurstenbergScarrTransitiveTychonoffIsGTychonoff) (ha : IsGAction act) (x : X) :
    IsGTychonoff act := by
  let W := Wreath G (Index X)
  let O := range (fun w : W ↦ move act w (tuple x))
  obtain ⟨b, hb, ht, he⟩ := orbit_action (isAction ha) (tuple x)
  let e (y : X) : O := ⟨tuple y, in_orbit ha x y⟩
  have ce : Continuous e := continuous_tuple.subtype_mk _
  have emb : IsEmbedding e := by
    have htup : IsEmbedding (tuple (X := X)) :=
      IsEmbedding.of_leftInverse (f := fun p ↦ p none) (fun _ ↦ rfl)
        (continuous_apply none) continuous_tuple
    exact IsEmbedding.of_comp ce continuous_subtypeVal htup
  obtain ⟨_, Y, t, a, f, hc, h₂, hy, hf, hq⟩ :=
    h W O b inferInstance inferInstance inferInstance hb ht
  let u := atExtra (G := G) X
  refine ⟨ha, Y, t, fun g ↦ a (u g), f ∘ e, hc, h₂, ⟨?_, ?_, ?_⟩, hf.comp emb, ?_⟩
  · exact hy.1.comp ((continuous_extra.comp continuous_fst).prodMk continuous_snd)
  · intro y
    simp only [map_one, hy.2.1]
  · intro g k y
    simp only [map_mul, hy.2.2]
  · intro g y
    have hbe : b (u g) (e y) = e (act g y) := Subtype.ext
      ((he (u g) (e y)).trans (extra_tuple ha g y))
    exact (congrArg f hbe.symm).trans (hq (u g) (e y))

/-- Negative answer to the Furstenberg–Scarr question TBE-OP-0669. -/
theorem op669 : ¬FurstenbergScarrTransitiveTychonoffIsGTychonoff := by
  intro h
  obtain ⟨G, X, _, _, _, act, _, _, _, hn, ha, hconst⟩ := Solutions.TbeOp0465.proved
  obtain ⟨x, y, hne⟩ := hn.exists_pair_ne
  obtain ⟨_, Y, _, a, e, hc, ht, hb, he, hq⟩ := transfer h ha x
  exact hne (he.injective (hconst Y a e hc ht hb he.continuous hq x y))

assert_standard_axioms op669

end TopologyByExample.OpenProblems.Resolved.TransitiveWreath
