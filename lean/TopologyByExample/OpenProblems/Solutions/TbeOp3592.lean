/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part2
public import TopologyByExample.OpenProblems.Solutions.SeparateContinuity.StrongQuasicontinuity
public import TopologyByExample.OpenProblems.Solutions.SeparateContinuity.GroupContinuity

/-!
# TBE-OP-3592: regular separable feebly compact semitopological groups are topological

Problem TBE-OP-3592 (Tkachenko, *Paratopological and semitopological groups versus topological
groups*, in Recent Progress in General Topology III (2014), Problem 3.19(a)) asks whether every
regular `T₁` feebly compact separable semitopological group is a topological group. The answer is
yes: E. Reznichenko, *Separately continuous maps into regular spaces and continuity of operations
in separable semitopological groups*, arXiv:2611.04891v2 (2026), Theorem 1.2. This is a recent
preprint; it was read directly.

## The proof

Let `G` be such a group.

* Feeble compactness gives open accumulation: every sequence of nonempty open sets accumulates
  at some point (`hasOpenAccumulation_of_isFeeblyCompact`, Reznichenko's Proposition 2.3).
* So `G` is a Baire space and is `Δ`-nonmeager (`HasOpenAccumulation.baireSpace`,
  `HasOpenAccumulation.deltaNonmeager`; Reznichenko's Lemma 2.2 and the facts he cites for step
  (1) of his proof).
* Reznichenko's Theorem 3.1 (`stronglyQuasicontinuousAt_of_hasOpenAccumulation`; where the
  preprint uses Oxtoby's theorem on the Banach–Mazur game, our proof uses a direct Baire category
  argument), applied to the separately continuous map `(x, y) ↦ y * x`, shows that every
  nonempty open `A` contains a nonempty open `A'` with `V * A' ⊆ A` for some neighbourhood `V`
  of `1`.
* A regular `Δ`-nonmeager semitopological group with that property is a topological group
  (`isTopologicalGroup_of_deltaNonmeager`). Reznichenko cites this step as his Theorem 1.3,
  from W. B. Moors, Topology Appl. 230 (2017) (not read) and from his *Continuity in right
  semitopological groups*, Topology Appl. 351 (2024). Our proof is a reconstruction, written for
  this development, of the argument of Theorem 10 of the arXiv version of the latter
  (arXiv:2205.06316v5), in the two-sided case and with the condition above on open sets in place
  of quasicontinuity of multiplication.

The `T₁` hypothesis of the problem is not used.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3592

open Set Filter Topology TopologyByExample.SeparateContinuity

/-- A feebly compact space (in the sense of the catalogue: every locally finite family of open
sets has only finitely many nonempty members) has open accumulation. -/
theorem hasOpenAccumulation_of_isFeeblyCompact {X : Type} [TopologicalSpace X]
    (h : RecentProgress3Part2.IsFeeblyCompact X) : HasOpenAccumulation X := by
  intro M hMo hMne
  by_contra! H
  have hlf : LocallyFinite M := by
    intro x
    have hx := H x
    simp only [AccumulatesAt, not_forall, not_exists, not_and] at hx
    obtain ⟨O, hO, N, hN⟩ := hx
    refine ⟨O, hO, (Set.finite_lt_nat N).subset fun n hn => ?_⟩
    by_contra hlt
    exact hN n (not_lt.mp hlt) (by rw [inter_comm]; exact hn)
  have hfin := h ℕ M hMo hlf
  exact Set.infinite_univ (hfin.subset fun n _ => by simpa using hMne n)

/-- **Reznichenko, Theorem 1.2.** A regular separable semitopological group with open
accumulation (for instance, a feebly compact one) is a topological group. -/
theorem isTopologicalGroup_of_separable {G : Type*} [Group G] [TopologicalSpace G]
    [SeparatelyContinuousMul G] [RegularSpace G] [TopologicalSpace.SeparableSpace G]
    (hG : HasOpenAccumulation G) : IsTopologicalGroup G := by
  have : BaireSpace G := hG.baireSpace
  refine isTopologicalGroup_of_deltaNonmeager hG.deltaNonmeager ?_
  rintro A hA ⟨a, ha⟩
  have hsq := stronglyQuasicontinuousAt_of_hasOpenAccumulation (f := fun x y : G => y * x) hG
    (fun y => continuous_const_mul y) (fun x => continuous_mul_const x) a 1
  obtain ⟨U', hU'o, hU'ne, hU'A, V', hV', hUV⟩ :=
    hsq A (hA.mem_nhds ha) A (by simpa using hA.mem_nhds ha)
  refine ⟨U', interior V', hU'o, hU'ne, hU'A, isOpen_interior,
    mem_interior_iff_mem_nhds.2 hV', ?_⟩
  rintro _ ⟨v, hv, u, hu, rfl⟩
  exact hUV u hu v (interior_subset hv)

/-- **TBE-OP-3592.** Every regular `T₁` feebly compact separable semitopological group is a
topological group. -/
theorem proved : RecentProgress3Part2.TkachenkoRegularFeeblyCompactSeparableSemitopIsTopGroup := by
  intro G _ _ hsemi hreg _ hfc hsep
  have : SeparatelyContinuousMul G := ⟨fun {a} => hsemi.1 a, fun {a} => hsemi.2 a⟩
  have := hreg
  have := hsep
  exact isTopologicalGroup_of_separable (hasOpenAccumulation_of_isFeeblyCompact hfc)

end TopologyByExample.OpenProblems.Solutions.TbeOp3592
