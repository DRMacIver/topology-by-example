/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedRS
public import TopologyByExample.Spaces.SharpLayeredSpace

/-!
# TBE-OP-5749: the sharp layered space is not bihomogeneous

In a nonempty uniquely homogeneous space that is bihomogeneous, every homeomorphism `f` is an
involution: for a point `x`, a homeomorphism exchanging `x` and `f x` must be `f` itself, by
uniqueness, so `f (f x) = x`, and then `f ∘ f`, fixing `x`, is the identity. A group in which
every element is an involution is abelian. The sharp layered space is uniquely homogeneous with a
nonabelian homeomorphism group, so it is not bihomogeneous. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5749

open TopologyByExample TopologyByExample.OpenProblems

/-- A nonempty uniquely homogeneous bihomogeneous space has an abelian homeomorphism group. -/
theorem abelianHomeomorphismGroup_of_bihomogeneous {Y : Type*} [TopologicalSpace Y]
    [Nonempty Y] (hu : UniquelyHomogeneousSpace Y) (hb : BihomogeneousSpace Y) :
    AbelianHomeomorphismGroup Y := by
  obtain ⟨x⟩ := ‹Nonempty Y›
  have hinv : ∀ (f : Y ≃ₜ Y) (z : Y), f (f z) = z := by
    intro f z
    obtain ⟨h, h1, h2⟩ := hb.out x (f x)
    obtain ⟨u, -, huniq⟩ := hu.out x (f x)
    have hhf : h = f := (huniq h h1).trans (huniq f rfl).symm
    subst hhf
    obtain ⟨v, -, huniq'⟩ := hu.out x x
    have hid : h.trans h = Homeomorph.refl Y :=
      (huniq' (h.trans h) (by simp [h2])).trans (huniq' _ rfl).symm
    simpa using congrArg (fun k : Y ≃ₜ Y ↦ k z) hid
  refine ⟨fun f g ↦ Homeomorph.ext fun z ↦ ?_⟩
  simp only [Homeomorph.trans_apply]
  have e1 : g (f (g (f z))) = z := hinv (f.trans g) z
  have e2 : f (g (f z)) = g z := by
    have := congrArg g e1
    rwa [hinv g] at this
  rw [← e2, hinv f]

/-- TBE-OP-5749 fails: the sharp layered space is not bihomogeneous. -/
theorem disproved : ¬ FrontierMined.PartialMatchSharpLayeredSpaceHasBihomogeneous := fun hb ↦
  have : Nonempty Spaces.SharpLayeredSpace.X := ⟨⟨0, 0⟩⟩
  Spaces.SharpLayeredSpace.noncomm
    (abelianHomeomorphismGroup_of_bihomogeneous Spaces.SharpLayeredSpace.unique hb)

end TopologyByExample.OpenProblems.Solutions.TbeOp5749
