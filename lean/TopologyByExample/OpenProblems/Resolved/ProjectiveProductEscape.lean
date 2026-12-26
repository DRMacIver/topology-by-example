/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProjectivePairs
public import TopologyByExample.OpenProblems.Resolved.ContactEscape
import TopologyByExample.OpenProblems.Resolved.ProjectiveEscape

/-!
# Escape on a product

Move the projective factor alone. Its finite avoidance conditions imply the
product conditions, since all first coordinates stay unchanged.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Resolved.ProjectiveMixed

open ProjectiveAction
attribute [local instance] coord

/-- Escape for any product with a projective line over an algebraically closed field. -/
public theorem escape {G X K : Type} [Group G] [MulAction G X] [Field K]
    [IsAlgClosed K] [NeZero (2 : K)] (z : X) :
    ContactRigid.Escape (G × projective K) (z, (none : Option K)) := by
  classical
  intro A E F hf
  obtain ⟨g, hz, hav, hdet⟩ := move (A.image Prod.snd) (E.image Prod.snd)
    (Prod.snd '' F) (hf.image _)
  refine ⟨(1, g), fun h ↦ hz (Set.mem_image_of_mem Prod.snd h), ?_, ?_⟩
  · intro a ha x hx
    obtain ⟨h, h'⟩ := hav a.2 (Finset.mem_image_of_mem _ ha) x.2 (Finset.mem_image_of_mem _ hx)
    exact ⟨fun hy ↦ h (Set.mem_image_of_mem Prod.snd hy), fun he ↦ h' (congrArg Prod.snd he)⟩
  · intro a ha b hb x hx y hy he
    refine Prod.ext ?_ ?_
    · have h' : a.1 • ((1 : G) • x.1) = b.1 • ((1 : G) • y.1) := congrArg Prod.fst he
      rw [one_smul, one_smul] at h'
      exact h'
    · exact hdet a.2 (Finset.mem_image_of_mem _ ha) b.2 (Finset.mem_image_of_mem _ hb)
        x.2 (Finset.mem_image_of_mem _ hx) y.2 (Finset.mem_image_of_mem _ hy)
        (congrArg Prod.snd he)

end TopologyByExample.OpenProblems.Resolved.ProjectiveMixed
