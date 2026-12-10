/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70
public import TopologyByExample.OpenProblems.Solutions.TbeOp4110.Spectrum

/-!
# Every semispectral space is `S`-ifiable

We prove that every semispectral space `X` has an `S`-ification: a spectral map `e : X → Y` to a
spectral space through which every spectral map from `X` to a spectral space factors uniquely by
a spectral map. Here `Y` is the spectrum of the bounded lattice of ICO subsets of `X` (open sets
meeting every compact open set in a compact set), and `e x` is the lattice homomorphism sending
an ICO set to `true` iff it contains `x`. Semispectrality of `X` is not used: the construction
works for every topological space, so for the question as printed the answer is "always".

Source question: Problem BST 1 of Echi–Marzougui–Salhi, *Open Problems in Topology II*
(E. Pearl, ed., 2007), Ch. 61 (read): when is a semispectral space `S`-ifiable?

The construction (the spectrum of the lattice of ICO sets) and the argument were proposed by an
AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this problem, and checked by the
agents and by Lean. O. Echi and M. Oueld Abdallahi, "On the spectralification of a hemispectral
space", *J. Algebra Appl.* 10 (2011) 687–699, is reported to answer BST 1 by showing that
spectral spaces form a reflective subcategory of the hemispectral spaces (the paper was not read;
only a summary of its abstract was seen). Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

open Set TopologicalSpace TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Opit2Ch57To70

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4110

/-- Every semispectral space (indeed every topological space) admits an `S`-ification: a
spectral map to a spectral space through which every spectral map to a spectral space factors
uniquely by a spectral map. -/
theorem proved : BstSemispectralSIfiableIsHSpectralifiable := by
  intro X _ _
  refine ⟨Sp X, inferInstance, e, isSpectralSpace_Sp, isSpectralMap_e, ?_⟩
  intro Z _ hZ f hf
  exact existsUnique_lift hZ hf

end TopologyByExample.OpenProblems.Solutions.TbeOp4110
