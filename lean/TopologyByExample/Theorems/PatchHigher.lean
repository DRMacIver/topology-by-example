/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PatchCone
public import TopologyByExample.Theorems.CWComplexProperties
import all TopologyByExample.Theorems.AnchorHigher
import TopologyByExample.Theorems.SparseTwin013

/-!
# Asphericity of the cone after compression into its base

At a basepoint in the original copy, compress a based cube relative to its
boundary. Its contraction in the base gives a contraction in the cone.
Applying compression to a map from a singleton supplies paths from all
other basepoints to the original copy.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.PatchCone

variable {X E : Type} [TopologicalSpace X] [TopologicalSpace E] (f : C(E, X))
  [AsphericalSpace X]

private theorem subsingleton_at_base (h : Compress f) (x : X) (n : ℕ) (hn : 2 ≤ n) :
    Subsingleton (HomotopyGroup.Pi n (Space f) (base f x)) := by
  let i : C(X, Space f) := ⟨base f, continuous_base f⟩
  have hi : Function.Injective i := fun _ _ he ↦ Sum.inl.inj (Option.some.inj he)
  have trivial (p : GenLoop (Fin n) (Space f) (base f x)) : GenLoop.Homotopic p GenLoop.const := by
    obtain ⟨g, hg⟩ := h p.val _ (Anchor.closed_boundary n)
      (fun t ht ↦ ⟨x, (p.property t ht).symm⟩)
    let q : GenLoop (Fin n) X x :=
      ⟨g, fun t ht ↦ hi ((hg.fst_eq_snd ht).symm.trans (p.property t ht))⟩
    have hq : GenLoop.Homotopic q GenLoop.const :=
      Quotient.exact ((AsphericalSpace.out x n hn).elim ⟦q⟧ ⟦GenLoop.const⟧)
    change g.HomotopicRel (ContinuousMap.const _ x) (Cube.boundary (Fin n)) at hq
    exact hg.trans (hq.comp_continuousMap i)
  refine ⟨fun a b ↦ Quotient.inductionOn₂ a b fun p q ↦ ?_⟩
  exact Quotient.sound ((trivial p).trans (trivial q).symm)

/-- Compression relative to closed subsets carries asphericity from the base to the cone. -/
theorem aspherical (h : Compress f) : AsphericalSpace (Space f) := by
  refine ⟨fun z n hn ↦ ?_⟩
  obtain ⟨g, hg⟩ := h (ContinuousMap.const Unit z) ∅ isClosed_empty (mapsTo_empty _ _)
  obtain ⟨H⟩ := hg.homotopic
  have hj : Joined z (base f (g ())) := ⟨H.evalAt ()⟩
  obtain ⟨e⟩ := nonempty_homotopyGroup_equiv_of_joined (N := Fin n) hj
  have := subsingleton_at_base f h (g ()) n hn
  exact e.subsingleton

end TopologyByExample.PatchCone
