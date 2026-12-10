/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Analysis.InnerProductSpace.l2Space
public import TopologyByExample.OpenProblems.Solutions.IsometryGroups.LpPerm
public import TopologyByExample.OpenProblems.Solutions.IsometryGroups.UnitarySOT

/-!
# The unitary action on `ℓ²` is not equinormal

Megrelishvili asks (Pearl (ed.), *Open Problems in Topology II* (2007), Ch. 43, Question 3.5,
p. 425) whether the action of the unitary group `U(ℓ²)`, with the strong operator topology, on
`ℓ²` is `G`-normal: whether any two closed `π`-disjoint subsets are separated by a bounded
continuous right-uniformly continuous function. We show that it is not.

The witness is `H = ℓ²(ℕ, ℂ)` with its unitary group. Let `e n` be the standard basis and
`c n = 1 + 1 / (n + 1)`. The sets `A = {e n}` and `B = {c n • e n}` are closed (they are
uniformly discrete) and `π`-disjoint (unitaries preserve norms, and `‖c n • e n‖ > 1`). If `f`
separated them, choose a neighbourhood `W` of the identity on which `f` moves by less than
`1 / 4`. The coordinate transpositions `s i j` tend to the identity as `i, j → ∞`, so some `N`
has `s N n ∈ W` for all `n ≥ N`. Then `f (c n • e N) > 3 / 4` for `n > N`, since
`s N n (c n • e n) = c n • e N`, and letting `n → ∞` gives `f (e N) ≥ 3 / 4`, against
`f (e N) = 0`. The argument does not use joint continuity of the action.

The argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this
problem, and checked by the agents and by Lean. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Topology TopologicalSpace
open TopologyByExample.OpenProblems.Opit2Ch38To55
open TopologyByExample.OpenProblems.Solutions.IsometryGroups

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3946

/-- The Hilbert space `ℓ²(ℕ, ℂ)`. -/
abbrev Hsp : Type := lp (fun _ : ℕ => ℂ) 2

/-- `ℓ²(ℕ, ℂ)` is separable: the span of a countable Hilbert basis is dense. -/
theorem separableSpace_Hsp : SeparableSpace Hsp := by
  let b : HilbertBasis ℕ ℂ Hsp := HilbertBasis.ofRepr (LinearIsometryEquiv.refl ℂ Hsp)
  have hspan : IsSeparable (Submodule.span ℂ (Set.range b) : Set Hsp) :=
    (Set.countable_range b).isSeparable.span
  have hcl := hspan.closure
  rw [← Submodule.topologicalClosure_coe, b.dense_span, Submodule.top_coe] at hcl
  exact isSeparable_univ_iff.1 hcl

/-- The standard basis vector `e n` of `ℓ²(ℕ, ℂ)`, scaled by `a`. -/
noncomputable abbrev basisVec (n : ℕ) (a : ℂ) : Hsp := lp.single 2 n a

/-- The norm of a scaled basis vector. -/
theorem norm_basisVec (n : ℕ) (a : ℂ) : ‖basisVec n a‖ = ‖a‖ :=
  lp.norm_single (E := fun _ : ℕ => ℂ) (p := 2) (by norm_num) n a

/-- The standard basis of `ℓ²(ℕ, ℂ)` is orthonormal. -/
theorem exists_orthonormal_seq :
    ∃ b : ℕ → Hsp, (∀ n, ‖b n‖ = 1) ∧ ∀ m n, m ≠ n → inner ℂ (b m) (b n) = 0 := by
  refine ⟨fun n => basisVec n 1, fun n => by simp, fun m n hmn => ?_⟩
  simp [basisVec, lp.inner_single_left, hmn]

/-- The scale factors `c n = 1 + 1 / (n + 1)`. -/
noncomputable abbrev scale (n : ℕ) : ℝ := 1 + 1 / ((n : ℝ) + 1)

/-- Each scale factor exceeds `1`. -/
theorem one_lt_scale (n : ℕ) : 1 < scale n := by
  have : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
  simp only [scale]; linarith

/-- The scale factors tend to `1`. -/
theorem tendsto_scale : Tendsto (fun n => ((scale n : ℝ) : ℂ)) atTop (𝓝 1) := by
  have h : Tendsto scale atTop (𝓝 (1 + 0)) :=
    tendsto_const_nhds.add tendsto_one_div_add_atTop_nhds_zero_nat
  rw [add_zero] at h
  have h' := (Complex.continuous_ofReal.tendsto 1).comp h
  rwa [Complex.ofReal_one] at h'

/-- The set `A = {e n}`. -/
noncomputable abbrev setA : Set Hsp := Set.range fun n => basisVec n 1

/-- The set `B = {c n • e n}`. -/
noncomputable abbrev setB : Set Hsp := Set.range fun n => basisVec n (scale n)

/-- A family of scaled basis vectors with scalars of norm at least `1` has closed range. -/
theorem isClosed_range_basisVec (a : ℕ → ℂ) (ha : ∀ n, 1 ≤ ‖a n‖) :
    IsClosed (Set.range fun n => basisVec n (a n)) := by
  refine Metric.isClosed_of_pairwise_le_dist one_pos ?_
  rintro _ ⟨m, rfl⟩ _ ⟨n, rfl⟩ hne
  have hmn : m ≠ n := fun h => hne (by rw [h])
  exact (ha m).trans (norm_le_dist_single hmn _ _)

/-- The coordinate transposition `i ↔ j`, as a unitary operator. -/
noncomputable def swapU (i j : ℕ) : UnitarySOT Hsp := lpPerm (Equiv.swap i j)

/-- The coordinate transpositions tend to the identity in the strong operator topology. -/
theorem tendsto_swapU :
    Tendsto (fun ij : ℕ × ℕ => swapU ij.1 ij.2) (atTop ×ˢ atTop) (𝓝 1) := by
  rw [nhds_induced, tendsto_comap_iff, tendsto_pi_nhds]
  exact fun x => tendsto_lpPerm_swap (by norm_num) x

/-- The action of the unitary group on `ℓ²(ℕ, ℂ)`, through `UnitaryOp`. -/
noncomputable abbrev act (g : UnitarySOT Hsp) (v : Hsp) : Hsp :=
  (UnitarySOT.unitarySOTHomeomorph Hsp g).val v

/-- `A` and `B` are `π`-disjoint, with the whole group as neighbourhood. -/
theorem arePiDisjoint_setA_setB : ArePiDisjoint act setA setB := by
  refine ⟨Set.univ, isOpen_univ, Set.mem_univ _, Set.disjoint_left.2 ?_⟩
  rintro y ⟨g, -, _, ⟨m, rfl⟩, rfl⟩ ⟨g', -, _, ⟨n, rfl⟩, h⟩
  have h1 := UnitarySOT.norm_apply g (basisVec m 1)
  have h2 := UnitarySOT.norm_apply g' (basisVec n (scale n))
  change g' _ = g _ at h
  rw [h, h1, norm_basisVec, norm_basisVec] at h2
  have := one_lt_scale n
  simp only [Complex.norm_real, Real.norm_eq_abs, norm_one] at h2
  rw [abs_of_pos (by linarith)] at h2
  linarith

/-- The separation clause of `G`-normality fails for the unitary action on `ℓ²(ℕ, ℂ)`. -/
theorem not_separated :
    ¬ ∃ f : Hsp → ℝ, IsRUCGFunc act f ∧ (∀ a ∈ setA, f a = 0) ∧ (∀ b ∈ setB, f b = 1) := by
  rintro ⟨f, ⟨hfc, -, hruc⟩, hA, hB⟩
  obtain ⟨W, hWo, hW1, hW⟩ := hruc (1 / 4) (by norm_num)
  have hev := tendsto_swapU.eventually (hWo.mem_nhds hW1)
  rw [prod_atTop_atTop_eq, eventually_atTop_prod_self'] at hev
  obtain ⟨N, hN⟩ := hev
  have hlarge : ∀ n, N < n → 3 / 4 < f (basisVec N (scale n)) := by
    intro n hn
    have hmove := hW _ (hN N le_rfl n hn.le) (basisVec n (scale n))
    have hs : act (swapU N n) (basisVec n (scale n)) = basisVec N (scale n) :=
      lpPerm_swap_single_right N n _
    rw [hs, hB _ ⟨n, rfl⟩] at hmove
    linarith [(abs_lt.1 hmove).1]
  have hlim : Tendsto (fun n => f (basisVec N (scale n))) atTop (𝓝 (f (basisVec N 1))) :=
    (hfc.tendsto _).comp
      ((lp.isometry_single (E := fun _ : ℕ => ℂ) (p := 2) N).continuous.tendsto 1 |>.comp
        tendsto_scale)
  have hge : 3 / 4 ≤ f (basisVec N 1) :=
    ge_of_tendsto hlim ((eventually_gt_atTop N).mono fun n hn => (hlarge n hn).le)
  rw [hA _ ⟨N, rfl⟩] at hge
  norm_num at hge

/-- **Megrelishvili's Question 3.5(a) has a negative answer**: the canonical action of the
unitary group of `ℓ²(ℕ, ℂ)`, with the strong operator topology, is not `G`-normal. -/
theorem disproved : ¬ MegrelishviliUnitaryHilbertActionEquinormal := by
  intro h
  have hG := h Hsp inferInstance separableSpace_Hsp exists_orthonormal_seq (UnitarySOT Hsp)
    (UnitarySOT.unitarySOTHomeomorph Hsp) inferInstance (fun _ => rfl) (fun _ _ _ => rfl)
  refine not_separated (hG.2 setA setB ?_ ?_ arePiDisjoint_setA_setB)
  · exact isClosed_range_basisVec (fun _ => 1) fun _ => by simp
  · refine isClosed_range_basisVec (fun n => (scale n : ℂ)) fun n => ?_
    have := one_lt_scale n
    rw [Complex.norm_real, Real.norm_eq_abs, abs_of_pos (by linarith)]
    exact this.le

end TopologyByExample.OpenProblems.Solutions.TbeOp3946
