/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2408.Extension

/-!
# TBE-OP-2408: Polish `G`-completions need not preserve dimension

Megrelishvili asked (Open Problems in Topology II, Chapter 43, Question 2.10, Problem 995)
whether every second-countable `G`-Tychonoff space of covering dimension at most `n`, for a
Polish group `G`, embeds densely and equivariantly in a Polish `G`-space of covering dimension at
most `n`. J. van Mill, *On the `G`-compactifications of the rational numbers*, Monatsh. Math.
157 (2009) 257–266, answered this negatively: for a homogeneous metrizable compactum `X` such that
`X` minus any point is countable dense homogeneous, and a countable dense `D ⊆ X`, there is a
Polish group acting on `D` for which `X` is the only Čech-complete equivariant extension of `D`
in which `D` is dense; he takes `X` to be the Hilbert cube.

We formalize the case `n = 0` in an interval variant of van Mill's argument. The space is the
set `D` of rational points of `(0, 1)`, of covering dimension `0`; the group `Aut` is the group of
order automorphisms of `D` with the topology of pointwise convergence (a Polish group), acting
on `D` and, by increasing homeomorphisms, on the unit interval. We prove that every Polish space
`Y` containing `D` densely and equivariantly is connected (`connectedSpace_of_extension`), so
`Y` does not have covering dimension `0`. Van Mill proves more, that such a `Y` is equivalent
to `X`; the connectedness argument here, which uses the Baire category theorem on the set of
points where the embedding has a limit, and the use of the interval and of the order
automorphism group in place of van Mill's homeomorphism group with its Polish refinement, are
departures made for this formalization.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section
noncomputable section

open Set Filter Topology Function unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2408

open Opit2Ch38To55

/-- The action of `Aut` on `D` is a continuous action. -/
theorem isGAction_actD : IsGAction actD :=
  ⟨continuous_actD₂, fun _ ↦ rfl, fun _ _ _ ↦ rfl⟩

/-- The action of `Aut` on the unit interval is a continuous action. -/
theorem isGAction_act : IsGAction act :=
  ⟨continuous_act₂, fun x ↦ by rw [act_one, id], fun g h x ↦ by rw [act_mul, comp_apply]⟩

/-- `D` is `Aut`-Tychonoff: it embeds equivariantly in the unit interval. -/
theorem isGTychonoff_actD : IsGTychonoff actD :=
  ⟨isGAction_actD, I, inferInstance, act, Subtype.val, inferInstance, inferInstance,
    isGAction_act, IsEmbedding.subtypeVal, fun g d ↦ (act_apply g d).symm⟩

/-- Every Polish space containing `D` densely and equivariantly is connected. -/
theorem connectedSpace_of_extension {Y : Type} [TopologicalSpace Y] [PolishSpace Y]
    {actY : Aut → Y → Y} (hact : IsGAction actY) {e : D → Y} (he : Continuous e)
    (hd : DenseRange e) (heq : ∀ g d, e (actD g d) = actY g (e d)) : ConnectedSpace Y := by
  have hcont : ∀ g, Continuous (actY g) := fun g ↦
    hact.1.comp (continuous_const.prodMk continuous_id)
  obtain ⟨S, hS, hDS, hSlim⟩ := exists_isGδ_tendsto he
  -- A point of `S` in `(0, 1)` outside `D`, by the Baire category theorem.
  set C : Set I := D ∪ {0, 1}
  have hC : C.Countable := countable_D.union (toFinite _).countable
  have hCd : Dense Cᶜ := by
    have := dense_biInter_of_isOpen (f := fun c : I ↦ ({c}ᶜ : Set I))
      (fun c _ ↦ isOpen_compl_singleton) hC fun c _ ↦ dense_compl_singleton c
    convert this using 1
    ext x
    simp only [mem_compl_iff, mem_iInter₂]
    exact ⟨fun hx c hc h ↦ hx (h ▸ hc), fun h hx ↦ h x hx rfl⟩
  obtain ⟨a, haS, haC⟩ := (Dense.inter_of_Gδ hS hC.isGδ_compl (dense_D.mono hDS) hCd).nonempty
  simp only [C, mem_compl_iff, mem_union, mem_insert_iff, mem_singleton_iff, not_or] at haC
  obtain ⟨haD, ha0, ha1⟩ := haC
  have ha0' : 0 < a := lt_of_le_of_ne nonneg' (Ne.symm ha0)
  have ha1' : a < 1 := lt_of_le_of_ne le_one' ha1
  obtain ⟨y, hy⟩ := hSlim a haS
  refine connectedSpace_of_tendsto he hd fun x hx0 hx1 ↦ ?_
  by_cases hx : x ∈ D
  · refine ⟨e ⟨x, hx⟩, ?_⟩
    have := he.continuousAt (x := ⟨x, hx⟩)
    rwa [ContinuousAt, nhds_subtype] at this
  · obtain ⟨g, rfl⟩ := exists_act_eq haD hx ha0' ha1' hx0 hx1
    exact ⟨actY g y, tendsto_act hcont heq hy g⟩

/-- **Megrelishvili's Problem 995 has a negative answer** (van Mill, 2009): the Polish group
`Aut` acts on the zero-dimensional second-countable `Aut`-Tychonoff space `D`, and every Polish
dense equivariant extension of `D` is connected, hence not of covering dimension `0`. -/
theorem disproved : ¬ Opit2Ch38To55.MegrelishviliPolishGroupMetricGCompletionSameDim := by
  intro hP
  obtain ⟨Y, _, actY, e, hY, hact, hemb, hd, heq, hdim⟩ :=
    hP Aut D actD 0 inferInstance inferInstance inferInstance inferInstance isGTychonoff_actD
      coveringDimLe_zero_D
  have := connectedSpace_of_extension hact hemb.continuous hd heq
  obtain ⟨d, hd⟩ := dense_D.nonempty
  obtain ⟨d', hd', -, hd'd⟩ := dense_D.exists_between (mem_D_pos hd)
  have hne : e ⟨d', hd'⟩ ≠ e ⟨d, hd⟩ := fun h ↦
    hd'd.ne (congr_arg Subtype.val (hemb.injective h))
  exact not_coveringDimLe_zero hne hdim

end TopologyByExample.OpenProblems.Solutions.TbeOp2408
