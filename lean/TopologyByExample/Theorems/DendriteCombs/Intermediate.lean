/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteCombs.Display
public import TopologyByExample.Theorems.DendriteIsolation.Finite
public import TopologyByExample.Theorems.DendriteArms.Subtree
public import TopologyByExample.Theorems.MonotoneDendrites.Realization

/-!
# Isolation implies a dense realization of any intermediate order

Suppose a separated order is placed in a dendrite and contains an
order of dense cuts of the same dendrite. Its monotone realization maps
back monotonically. For isolated dendrites this gives dense cuts of the
given order inside the original dendrite.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.DendriteTheory TopologyByExample.DendriteC2

open TopologyByExample.MonotoneDendrites

namespace TopologyByExample.DendriteCombs

open DendriteIsolation

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
  {I J : Type} [PartialOrder I] [PartialOrder J] {r s : X}
  {e : I → X} {f : J → X}

/-- Transport a cut system along a homeomorphism. -/
theorem image_cuts [DendriteC2.Tree X] [DendriteC2.Tree Y]
    (he : Cuts r e) (g : X ≃ₜ Y) : Cuts (g r) (g ∘ e) := by
  have hs (a b : X) : Strict (g r) (g a) (g b) ↔ Strict r a b :=
    and_congr (DendriteArms.arc_embedding g.continuous g.injective _ _ _)
      (not_congr g.injective.eq_iff)
  refine ⟨fun i j ↦ (he.placed _ _).trans
    (DendriteArms.arc_embedding g.continuous g.injective _ _ _).symm, fun x y h ↦ ?_⟩
  obtain ⟨a, rfl⟩ := g.surjective x
  obtain ⟨b, rfl⟩ := g.surjective y
  obtain ⟨i, hi, hi'⟩ := he.dense a b ((hs _ _).mp h)
  exact ⟨i, (hs _ _).mpr hi, (hs _ _).mpr hi'⟩

/-- A separated order between a dense cut order of an isolated dendrite
and its full rooted order has a dense realization in the same dendrite. -/
theorem intermediate (hX : DendriteSpace X) (hx : Isolated X)
    (he : Cuts r e) (hf : Placed s f) (g : I ↪o J) (hs : SeparatedBelow J) :
    ∃ p : X, ∃ a : J → X, Cuts p a := by
  have := tree_of_dendrite hX
  obtain ⟨Y, t, q, hY, hq, hg⟩ := hf.realize hs hX
  have := tree_of_dendrite hY
  obtain ⟨u, hu, -⟩ := (hg.placed.comp g).map he
  obtain ⟨w⟩ := hx Y hY ⟨q, hq⟩ ⟨u, hu⟩
  exact ⟨_, _, image_cuts hg w.symm⟩

/-- For ordered combs one only needs density of the spine, since
separation in the sides is part of the data. -/
theorem comb_display (hX : DendriteSpace X) (hx : Isolated X)
    (he : Cuts r e) {L : Type} [LinearOrder L] [DenselyOrdered L] {T : L → Tooth}
    {a : Comb T → X} (ha : Placed s a) (g : I ↪o Comb T) :
    ∃ p : X, ∃ b : Comb T → X, Display p b := by
  obtain ⟨p, b, hb⟩ := intermediate hX hx he ha g (Comb.separated T)
  exact ⟨p, b, Display.of_cuts hb⟩

end TopologyByExample.DendriteCombs
