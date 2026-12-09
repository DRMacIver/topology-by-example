/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0219.Prop35
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1

/-!
# The countable power of the Sorgenfrey line is a D-space

Problem TBE-OP-0219 (Pearl, *Problems from Topology Proceedings*, Contributed Problems D40, after
van Douwen and Pfeffer) asks whether the countable power `ℕ → ℝₗ` of the Sorgenfrey line is a
D-space: for every neighbourhood assignment `N` there is a closed discrete set `D` with
`⋃ d ∈ D, N d` the whole space. Patrakeev proved that it is.

## Main results

* `TopologyByExample.Patrakeev.correct_of_rih` (the reverse induction step in Patrakeev's proof
  of his Theorem 3.4): if `P` is a closed `{0, …, n-1}`-broom and `N` is correct on every closed
  `{0, …, m-1}`-broom inside `P` with `m > n`, then `N` is correct on `P`.
* `TopologyByExample.Patrakeev.isDSpace_sorgenfreyPow` (Patrakeev's Theorem 3.4): `ℕ → ℝₗ` is a
  D-space.
* `TopologyByExample.OpenProblems.Solutions.TbeOp0219.proved`: the problem's statement.

The step is proved as in the paper: covering sets `D_m` are chosen recursively by
Proposition 3.5, the `m`-th one handling the points whose neighbourhood contains their box of
rank `m` and that are not yet covered. Unlike the paper, we work in `ℕ → ℝₗ` directly rather than
in the power of `[0, 1)` (see `Prop35`), so no homeomorphism is needed.

## References

* M. Patrakeev, "Reverse induction proof of D property of the countable power of the Sorgenfrey
  line", Acta Math. Hungar. 165 (2021), 112–133, arXiv:2004.10775. Read directly (the whole
  paper); the formalization follows it, with the departures listed in the module docstrings of
  `Cube`, `Lemma410`, `Lemma54`, `Lemma49` and `Prop35`.
* E. K. van Douwen and W. F. Pfeffer, "Some properties of the Sorgenfrey line and related
  spaces", Pacific J. Math. 81 (1979), 371–377 (the question). Not read; cited from Patrakeev.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology
open scoped TopologyByExample.SorgenfreyLine

namespace TopologyByExample.Patrakeev

/-- The reverse induction step in Patrakeev's proof of his Theorem 3.4, for `ℕ → ℝₗ`. -/
theorem correct_of_rih {N : SPow → Set SPow} (hN : IsNA N) {n : ℕ} {P : Set SPow}
    (hP : IsClosed P) (hPb : IsBroom (Iio n) P) (hRIH : RIH N n P) : Correct N P := by
  classical
  have hS : ∀ m, ∀ R ⊆ P, IsClosed R → ∃ D ⊆ R, IsClosedDiscrete D ∧
      ∀ r ∈ R, box r m ⊆ N r → r ∈ ⋃ d ∈ D, N d := by
    intro m R hRP hR
    refine prop_3_5 hN hP hPb hRIH _ m ((Finset.range m).filter fun i => n ≤ i) rfl
      (fun i hi => Finset.mem_range.1 (Finset.mem_filter.1 hi).1) R hRP hR ?_
    intro p hp q hq i ⟨hi, hiA⟩
    have : i < n := by
      by_contra h
      exact hiA (Finset.mem_filter.2 ⟨Finset.mem_range.2 hi, not_lt.1 h⟩)
    exact hPb p (hRP hp) q (hRP hq) i this
  choose! Dm hDmR hDmcd hDmcov using hS
  obtain ⟨U, hU0, hU_succ⟩ : ∃ U : ℕ → Set SPow, U 0 = ∅ ∧
      ∀ k, U (k + 1) = U k ∪ ⋃ d ∈ Dm k (P \ U k), N d :=
    ⟨fun m => Nat.rec ∅ (fun k Uk => Uk ∪ ⋃ d ∈ Dm k (P \ Uk), N d) m, rfl, fun _ => rfl⟩
  obtain ⟨D, hD⟩ : ∃ D : ℕ → Set SPow, ∀ k, D k = Dm k (P \ U k) := ⟨_, fun _ => rfl⟩
  have hU_open : ∀ k, IsOpen (U k) := by
    intro k
    induction k with
    | zero => rw [hU0]; exact isOpen_empty
    | succ k ih => rw [hU_succ]; exact ih.union (isOpen_biUnion fun d _ => (hN d).2)
  have hRk : ∀ k, P \ U k ⊆ P ∧ IsClosed (P \ U k) := fun k =>
    ⟨sdiff_subset, hP.sdiff (hU_open k)⟩
  have hU_mono : Monotone U := monotone_nat_of_le_succ fun k => by
    rw [hU_succ]; exact subset_union_left
  have hDk : ∀ k, D k ⊆ P \ U k := fun k => hD k ▸ hDmR k _ (hRk k).1 (hRk k).2
  have hU_cov : ∀ k, U k ⊆ ⋃ d ∈ ⋃ j, D j, N d := by
    intro k
    induction k with
    | zero => rw [hU0]; exact empty_subset _
    | succ k ih =>
      rw [hU_succ]
      refine union_subset ih fun x hx => ?_
      obtain ⟨d, hd, hxd⟩ := mem_iUnion₂.1 hx
      exact mem_iUnion₂.2 ⟨d, mem_iUnion.2 ⟨k, (hD k).symm ▸ hd⟩, hxd⟩
  have hmemU : ∀ p ∈ P, ∀ M, box p M ⊆ N p → p ∈ U (M + 1) := by
    intro p hp M hM
    rw [hU_succ]
    by_cases hpU : p ∈ U M
    · exact Or.inl hpU
    · exact Or.inr (hDmcov M _ (hRk M).1 (hRk M).2 p ⟨hp, hpU⟩ hM)
  refine ⟨⋃ j, D j, iUnion_subset fun j => (hDk j).trans sdiff_subset, ?_, ?_⟩
  · intro r hr
    have hrP : r ∈ P :=
      closure_minimal (iUnion_subset fun j => (hDk j).trans sdiff_subset) hP
        (closure_mono sdiff_subset hr)
    obtain ⟨M, hM⟩ := exists_box_subset ((hN r).2.mem_nhds (hN r).1)
    have hrU := hmemU r hrP M hM
    have hfin : IsClosedDiscrete (⋃ j ∈ Finset.range (M + 1), D j) :=
      isClosedDiscrete_biUnion_finset _ _ fun j _ => hD j ▸ hDmcd j _ (hRk j).1 (hRk j).2
    apply hfin r
    refine closure_mono ?_ (mem_closure_inter_of_mem_nhds hr ((hU_open _).mem_nhds hrU))
    rintro y ⟨⟨hy, hyr⟩, hyU⟩
    refine ⟨?_, hyr⟩
    obtain ⟨j, hyj⟩ := mem_iUnion.1 hy
    refine mem_iUnion₂.2 ⟨j, Finset.mem_range.2 ?_, hyj⟩
    by_contra hj
    exact (hDk j hyj).2 (hU_mono (not_lt.1 hj) hyU)
  · intro p hp
    obtain ⟨M, hM⟩ := exists_box_subset ((hN p).2.mem_nhds (hN p).1)
    exact hU_cov _ (hmemU p hp M hM)

/-- **Patrakeev's Theorem 3.4.** The countable power of the Sorgenfrey line is a D-space: every
neighbourhood assignment is covered by the neighbourhoods of the points of a closed discrete set.
-/
theorem isDSpace_sorgenfreyPow (N : SPow → Set SPow) (hN : IsNA N) :
    ∃ D : Set SPow, IsClosed D ∧ IsDiscrete D ∧ ⋃ d ∈ D, N d = univ := by
  obtain ⟨D, -, hD, hcov⟩ := reverse_induction
    (fun N hN n P hP hPb hR => correct_of_rih hN hP hPb hR) N hN
  exact ⟨D, hD.isClosed_and_isDiscrete.1, hD.isClosed_and_isDiscrete.2,
    eq_univ_of_univ_subset hcov⟩

end TopologyByExample.Patrakeev

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0219

/-- **TBE-OP-0219.** The countable product of Sorgenfrey lines is a D-space (Patrakeev). -/
theorem proved : PearlTopologyProceedings1.PearlD40CountableProductSorgenfreyLineIsDSpace :=
  fun N hN => Patrakeev.isDSpace_sorgenfreyPow N hN

end TopologyByExample.OpenProblems.Solutions.TbeOp0219
