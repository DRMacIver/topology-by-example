/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.CountableClosureLine
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07

/-!
# A countably tight sequentially discrete space without a countable dispersion set
(TBE-OP-10522)

The witness is the product of the discrete space of reals with
`TopologyByExample.CountableClosureLine.RefinedLine`, that is, continuum many disjoint open copies
of the refined line. Sequential discreteness and countable tightness pass from the refined line to
the copies. A countable set misses some copy entirely, and that copy is connected with more than one
point, so the complement of the countable set is not totally disconnected.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10522

open TopologyByExample.CountableClosureLine

/-- Continuum many disjoint open copies of the refined line. -/
abbrev Space : Type := WithDiscreteTopology ℝ × RefinedLine

/-- The witness is sequentially discrete. -/
theorem sequentiallyDiscreteSpace : SequentiallyDiscreteSpace Space := by
  refine ⟨fun u x hux ↦ ?_⟩
  have h₁ : ∀ᶠ n in atTop, (u n).1 = x.1 := by
    have := (continuous_fst.tendsto x).comp hux
    rw [nhds_discrete] at this
    exact tendsto_pure.1 this
  have h₂ : ∀ᶠ n in atTop, (u n).2 = x.2 :=
    RefinedLine.sequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _
      ((continuous_snd.tendsto x).comp hux)
  filter_upwards [h₁, h₂] with n hn₁ hn₂
  exact Prod.ext hn₁ hn₂

/-- The witness is countably tight. -/
theorem countablyTightSpace : CountablyTightSpace Space := by
  refine ⟨fun A x hx ↦ ?_⟩
  obtain ⟨i, p⟩ := x
  let g : RefinedLine → Space := fun q ↦ (i, q)
  have hg : Continuous g := continuous_const.prodMk continuous_id
  have hp : p ∈ closure (g ⁻¹' A) := by
    rw [mem_closure_iff]
    intro W hW hpW
    obtain ⟨⟨j, q⟩, ⟨hj, hqW⟩, hqA⟩ :=
      (mem_closure_iff.1 hx) ({i} ×ˢ W) ((isOpen_discrete _).prod hW) ⟨rfl, hpW⟩
    have hji : j = i := hj
    subst hji
    exact ⟨q, hqW, hqA⟩
  obtain ⟨C, hCA, hCc, hpC⟩ := RefinedLine.countablyTightSpace.out _ _ hp
  exact ⟨g '' C, image_subset_iff.2 hCA, hCc.image g,
    image_closure_subset_closure_image hg ⟨p, hpC, rfl⟩⟩

/-- The witness has no countable dispersion set. -/
theorem not_hasCountableDispersionSet : ¬ HasCountableDispersionSet Space := by
  rintro ⟨D, hD, htd⟩
  let f : Space → ℝ := fun x ↦ WithTopology.equiv ℝ ⊥ x.1
  obtain ⟨r, hr⟩ := ((hD.image f).dense_compl ℝ).nonempty
  let i : WithDiscreteTopology ℝ := (WithTopology.equiv ℝ ⊥).symm r
  let g : RefinedLine → Space := fun q ↦ (i, q)
  have hg : Continuous g := continuous_const.prodMk continuous_id
  have : PreconnectedSpace RefinedLine := RefinedLine.preconnectedSpace
  have hsub : range g ⊆ Dᶜ := by
    rintro _ ⟨q, rfl⟩ hq
    exact hr ⟨g q, hq, by simp [f, g, i]⟩
  have hss := htd (range g) hsub (isPreconnected_range hg)
  have h01 : g ((0 : ℝ) : RefinedLine) = g ((1 : ℝ) : RefinedLine) :=
    hss ⟨_, rfl⟩ ⟨_, rfl⟩
  have : (0 : ℝ) = 1 := congrArg Prod.snd h01
  norm_num at this

/-- TBE-OP-10522 has a positive answer: continuum many disjoint open copies of the refined line
form a countably tight, sequentially discrete space with no countable dispersion set. -/
theorem curated100Frontier10522 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10522 :=
  ⟨Space, inferInstance, countablyTightSpace, sequentiallyDiscreteSpace,
    not_hasCountableDispersionSet⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10522
