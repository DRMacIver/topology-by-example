/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.Solutions.TbeOp3709.Plank
public import TopologyByExample.OpenProblems.Solutions.TbeOp3709.Corkscrew
public import TopologyByExample.OpenProblems.Solutions.TbeOp3709.ListSpace
public import TopologyByExample.OpenProblems.Solutions.TbeOp3709.Wallman

/-!
# TBE-OP-3709: Tzannes's question on countably compact spaces with only constant maps

Problem C66 of Pearl's *Problems from Topology Proceedings* (posed by V. Tzannes) asks whether
there is, for every Hausdorff space `R`, a regular (first countable, separable) countably compact
space on which every continuous function into `R` is constant. The catalogue statement
`PearlC66RegularCountablyCompactOnlyConstantAnyT2` is the version without the parenthetical
"(first countable, separable)": for every Hausdorff `R` (in `Type`) there is a nontrivial regular
`T₁` countably compact space on which every continuous map into `R` is constant. We prove this
statement, in ZFC.

S. Bardyla and A. Osipov, *On regular κ-bounded spaces admitting only constant continuous mappings
into T₁ spaces of pseudo-character ≤ κ*, arXiv:1912.10423 (preprint, v2, 2020; read in full),
Theorem 3, construct for every cardinal `κ` an infinite regular `κ`-bounded space on which every
continuous map into a `T₁` space of pseudo-character at most `κ` is constant, and state that this
resolves Problems C65 and C66. Taking `κ ≥ |R|` gives the catalogue statement. Their spaces are not
separable (a separable `κ`-bounded space is compact, and a nontrivial compact regular `T₁` space
carries a nonconstant real function), so the version of C66 with the parenthetical, and the
companion statement TBE-OP-3708 for C65, which keeps it, are not answered here.

We prove the statement for every `T₁` space `R` (`exists_regular_countablyCompact_constant`). The
construction follows the outline of the paper, with these changes, which are the agents' own and
are not claimed as new:
* the gadget is a corkscrew (the library's double Jones construction) of deleted planks
  `(λ+1) × (ξ+1) ∖ {(λ, ξ)}` with `λ = (|R| + ℵ₀)⁺` and `ξ = λ⁺` (`exists_plank`); the eventual
  constancy of maps on `λ` uses a pigeonhole argument instead of the paper's argument with the
  pressing-down lemma;
* Herrlich's iterated extension, recalled in the paper, is replaced by a single space of finite
  lists in which every list is joined to the empty list by a copy of the gadget (`HSpace`);
* the Wallman `κ`-bounded extension is used only with `κ = ω` (`Wallman`), which gives countable
  compactness; its regularity comes from total countable normality of the list space, proved
  directly. The proofs of the paper's Propositions 1–3, which it takes in part from
  T. Banakh, S. Bardyla and A. Ravsky (arXiv:1906.00185), are reconstructed here; that paper,
  Herrlich's paper and Engelking's account of the Wallman extension were not read.

Not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.BardylaOsipov

/-- For every `T₁` space `R` there is a nontrivial regular `T₁` countably compact space on which
every continuous map into `R` is constant. -/
theorem exists_regular_countablyCompact_constant (R : Type) [TopologicalSpace R] [T1Space R] :
    ∃ (X : Type) (_ : TopologicalSpace X),
      Nontrivial X ∧ RegularSpace X ∧ T1Space X ∧ CountablyCompactSpace X ∧
      ∀ f : X → R, Continuous f → ∀ x y : X, f x = f y := by
  obtain ⟨Y, tY, T, K, FT, FK, h1, h2, hY, hT, hK, hTK, hFT, hFK, hFTT, hFKK, hedge⟩ :=
    exists_plank R
  let d : TopologyByExample.DoubleJones.Data Y := ⟨T, K, hT, hK, hTK⟩
  have hX0 : OmegaBounded (TopologyByExample.DoubleJones.Space d) := omegaBounded_space d hY
  have hab : (TopologyByExample.DoubleJones.Space.neg : TopologyByExample.DoubleJones.Space d)
      ≠ .pos := by
    intro h; cases h
  have hkey : ∀ g : TopologyByExample.DoubleJones.Space d → R, Continuous g →
      g .neg = g .pos :=
    fun g hg ↦ apply_neg_eq_apply_pos d FT FK hFTT hFKK hedge g hg
  obtain ⟨p, -⟩ := hFT.nonempty_of_mem univ_mem
  have hc1 := chart_ne_neg d 0 p
  have hc2 := chart_ne_pos d 0 p
  let H := HSpace (TopologyByExample.DoubleJones.Space.neg : TopologyByExample.DoubleJones.Space d)
    .pos
  have : RegularSpace H := regularSpace _ _ hX0 hab
  have hTCN : TotallyCountablyNormal H := totallyCountablyNormal _ _ hX0 hab
  have hnt : Nontrivial H := nontrivial _ _ _ hc1 hc2
  refine ⟨Wallman H, inferInstance, ?_, Wallman.regularSpace (H := H) hTCN, inferInstance,
    inferInstance, ?_⟩
  · obtain ⟨u, v, huv⟩ := hnt
    exact ⟨⟨Wallman.embed H u, Wallman.embed H v,
      fun h ↦ huv (Wallman.embed_injective (H := H) h)⟩⟩
  · intro f hf
    have hc : ∀ w : H, f (Wallman.embed H w) = f (Wallman.embed H ([] : List _)) := fun w ↦
      apply_eq_apply_nil _ _ hab hkey (f ∘ Wallman.embed H)
        (hf.comp (Wallman.continuous_embed (H := H))) w
    have hall : ∀ x, f x = f (Wallman.embed H ([] : List _)) := by
      have hcl : IsClosed (f ⁻¹' {f (Wallman.embed H ([] : List _))}) :=
        isClosed_singleton.preimage hf
      have hsub : range (Wallman.embed H) ⊆ f ⁻¹' {f (Wallman.embed H ([] : List _))} := by
        rintro _ ⟨w, rfl⟩; exact hc w
      intro x
      have hd := (Wallman.denseRange_embed (H := H)).closure_range
      exact hcl.closure_subset_iff.2 hsub (hd ▸ trivial)
    intro x y
    rw [hall x, hall y]

end TopologyByExample.BardylaOsipov

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3709

open TopologyByExample.OpenProblems.PearlTopologyProceedings1

/-- **TBE-OP-3709** (Pearl C66, Tzannes): for every Hausdorff space `R` there is a nontrivial
regular `T₁` countably compact space on which every continuous map into `R` is constant
(Bardyla–Osipov). -/
theorem proved : PearlC66RegularCountablyCompactOnlyConstantAnyT2 := by
  intro R _ _
  exact TopologyByExample.BardylaOsipov.exists_regular_countablyCompact_constant R

end TopologyByExample.OpenProblems.Solutions.TbeOp3709
