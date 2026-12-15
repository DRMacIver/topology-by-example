/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CpOmegaOnePlusOne.Metacompact

/-!
# `C_p` of a compact well-ordered space

Let `K` be a complete, well-founded linear order with a successor function, carrying the order
topology: for instance a compact ordinal space `[0, α]`. The arguments given for `[0, ω₁]` apply
verbatim to `K`:

* every subspace of `C_p(K)` is `σ`-metacompact
  (`TopologyByExample.CpOrdinal.sigmaMetacompact_subset_of_wellOrder`);
* `C_p(K)` is metacompact (`TopologyByExample.CpOrdinal.metacompactSpace_of_wellOrder`).

Both statements are transported to any space homeomorphic to such a `K`. Hereditary
`σ`-metacompactness of function spaces over one-point compactifications of trees is due to
A. Dow, H. Junnila and J. Pelant, *Weak covering properties of weak topologies*, Proc. London
Math. Soc. (3) 75 (1997), 349–368; the statements here are not claimed as new.

As elsewhere, `C_p(K)` is presented as the subtype `{f : K → ℝ // Continuous f}` of `K → ℝ`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set

namespace TopologyByExample.CpOrdinal

variable {K X : Type} [CompleteLinearOrder K] [SuccOrder K] [WellFoundedLT K]
  [TopologicalSpace K] [OrderTopology K] [TopologicalSpace X]

/-- Every subspace of `C_p(K)` is `σ`-metacompact, for `K` a complete well-ordered space with
the order topology (a compact ordinal space). -/
theorem sigmaMetacompact_subset_of_wellOrder (S : Set {f : K → ℝ // Continuous f}) :
    SigmaMetacompact ↥S :=
  isSigmaMetacompact_of_approx Order.succ id stepFn
    (fun f hf η hη ↦ finite_jumps f hf η hη) (fun f hf δ hδ ↦ exists_step_approx f hf δ hδ) S

/-- Every subspace of `C_p(X)` is `σ`-metacompact when `X` is homeomorphic to a compact
well-ordered space. -/
theorem sigmaMetacompact_subset_of_homeomorph_wellOrder (e : K ≃ₜ X)
    (S : Set {f : X → ℝ // Continuous f}) : SigmaMetacompact ↥S := by
  refine isSigmaMetacompact_of_approx (fun i ↦ e (Order.succ i)) (fun i ↦ e i)
    (fun F q x ↦ stepFn F q (e.symm x)) (fun f hf η hη ↦ ?_) (fun f hf δ hδ ↦ ?_) S
  · exact finite_jumps (f ∘ e) (hf.comp e.continuous) η hη
  · obtain ⟨F, q, hF, hq⟩ := exists_step_approx (f ∘ e) (hf.comp e.continuous) δ hδ
    exact ⟨F, q, hF, fun x ↦ by simpa using hq (e.symm x)⟩

/-- `C_p(X)` is metacompact when `X` is homeomorphic to a compact well-ordered space. -/
theorem metacompactSpace_of_homeomorph_wellOrder (e : K ≃ₜ X) :
    MetacompactSpace {f : X → ℝ // Continuous f} :=
  metacompact_of_sigma e <| isSigmaMetacompact_of_homeomorph
    (sigmaMetacompact_subset_of_homeomorph_wellOrder e univ) (Homeomorph.Set.univ _)

/-- `C_p(K)` is metacompact for `K` a complete well-ordered space with the order topology (a
compact ordinal space). -/
theorem metacompactSpace_of_wellOrder : MetacompactSpace {f : K → ℝ // Continuous f} :=
  metacompactSpace_of_homeomorph_wellOrder (Homeomorph.refl K)

end TopologyByExample.CpOrdinal
