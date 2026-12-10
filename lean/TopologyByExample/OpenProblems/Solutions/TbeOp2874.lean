/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2874.Fibers
public import TopologyByExample.OpenProblems.Solutions.TbeOp2874.Tightness

/-!
# TBE-OP-2874: a countably tight group which is not `p`-sequential for any `p`

We prove `disproved : ¬ TopologicalGroups.ComfortCountablyTightGroupIsPSequential`, a negative
answer to Comfort's Question 1A.12 in *Open Problems in Topology* (1990), as printed there: a
Hausdorff topological group of countable tightness need not be `p`-sequential for any free
ultrafilter `p` on `ℕ`.

For each free ultrafilter `q` let `H q` be the group `ℕ →₀ ℤ` with the group topology in which
`x ↦ x` restricted to `ℕ \ A` (into the discrete group) is continuous for every `A ∈ q`; the
basis vectors `eₙ` tend to `0` along `q`, and a sequence of basis vectors that is not
`p`-almost constant can have a `p`-limit only if its index map sends `p` to `q`. The group `G`
is the subgroup of countably supported elements of `∏_q H q`, with the product topology. It has
countable tightness because every factor is countable (a countable set of points realising
every finite pattern on the coordinates of a countable support is enough). Given `p`, choose
`q` outside the `𝔠` many Rudin–Keisler images of `p` (there are `2^𝔠` free ultrafilters); then
the copy of `{eₙ}` on the `q`-axis is not closed but contains the `p`-limits of all its
sequences. The group has cardinality greater than `𝔠`, as it must by García-Ferreira's theorem
recorded beside the question. No published source recording this answer was found; the
argument may well be known or folklore.

The proof was written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by
Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2874

/-- The subgroup of elements with countable support in the product of the ultrafilter groups. -/
def sigmaGroup : AddSubgroup (∀ q, Fiber q) where
  carrier := {v | {q | v q ≠ 0}.Countable}
  zero_mem' := by simp
  add_mem' := by
    intro x y hx hy
    exact (hx.union hy).mono fun q hq ↦ by
      by_contra h
      apply hq
      simp_all
  neg_mem' := by intro x hx; simpa using hx

private theorem tight : CountablyTightSpace sigmaGroup :=
  countable_tightness IsInducing.subtypeVal 0 (fun x ↦ x.property)

/-- Inclusion of one coordinate group into the subgroup with countable support. -/
def axis (q : BetaNatRemainder) (x : Fiber q) : sigmaGroup := by
  classical
  refine ⟨Pi.single q x, (countable_singleton q).mono fun i h ↦ ?_⟩
  by_contra hn
  exact h (Pi.single_eq_of_ne hn _)

private theorem continuous_axis (q : BetaNatRemainder) : Continuous (axis q) := by
  classical
  apply IsInducing.subtypeVal.continuous_iff.mpr
  apply continuous_pi
  intro i
  by_cases h : i = q
  · subst i
    simp only [axis, Function.comp_apply, Pi.single_eq_same]
    exact continuous_id
  · simpa [axis, Pi.single_eq_of_ne h] using
      (continuous_const : Continuous (fun _ : Fiber q ↦ (0 : Fiber i)))

private theorem refutes (p : BetaNatRemainder) :
    ∃ F : Set sigmaGroup, ¬ IsClosed F ∧
      ∀ (s : ℕ → sigmaGroup) y, (∀ n, s n ∈ F) → Tendsto s p.val (𝓝 y) → y ∈ F := by
  classical
  obtain ⟨q, hq⟩ := exists_outside p.val
  let f := axis q ∘ point q
  refine ⟨range f, ?_, ?_⟩
  · intro hc
    have hz := hc.mem_of_tendsto
      ((continuous_axis q).continuousAt.tendsto.comp (tendsto_point q))
      (Eventually.of_forall fun n ↦ mem_range_self (f := f) n)
    obtain ⟨n, hn⟩ := hz
    have he := congrArg (fun y : sigmaGroup ↦ y.val q) hn
    exact point_ne_zero q n (by simpa [f, axis] using he)
  · intro s y hs hlim
    choose u hu using hs
    have he : s = f ∘ u := funext fun j ↦ (hu j).symm
    rw [he] at hlim
    by_cases h : ∃ k, ∀ᶠ j in p.val, u j = k
    · obtain ⟨k, hk⟩ := h
      have ht : Tendsto (f ∘ u) p.val (𝓝 (f k)) :=
        tendsto_const_nhds.congr' (hk.mono fun j hj ↦ by simp [hj])
      exact ⟨k, (tendsto_nhds_unique hlim ht).symm⟩
    · have hπ := ((continuous_apply q).comp
        (continuous_subtypeVal : Continuous (Subtype.val : sigmaGroup → _))).continuousAt (x := y)
      have ht : Tendsto (point q ∘ u) p.val (𝓝 (y.val q)) := by
        simpa [Function.comp_def, f, axis] using hπ.tendsto.comp hlim
      exact (hq u (map_eq_of_tendsto ht fun k hk ↦ h ⟨k, hk⟩)).elim

/-- The countably supported product is a Hausdorff topological group of countable tightness,
but no free ultrafilter detects its closed subsets by sequence limits. -/
theorem disproved : ¬ TopologicalGroups.ComfortCountablyTightGroupIsPSequential := by
  intro h
  have ht : @IsTopologicalGroup (Multiplicative sigmaGroup)
      (inferInstance : TopologicalSpace sigmaGroup) _ :=
    { continuous_mul := (continuous_add : Continuous fun p : sigmaGroup × sigmaGroup ↦ p.1 + p.2)
      continuous_inv := (continuous_neg : Continuous fun x : sigmaGroup ↦ -x) }
  obtain ⟨p, hp⟩ := @h (Multiplicative sigmaGroup) _ (inferInstance : TopologicalSpace sigmaGroup)
    ht (inferInstance : T2Space sigmaGroup) tight
  obtain ⟨F, hn, hF⟩ := refutes p
  exact hn (hp F hF)

end TopologyByExample.OpenProblems.Solutions.TbeOp2874
