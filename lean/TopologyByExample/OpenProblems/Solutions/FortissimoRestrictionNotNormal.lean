/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.Theorems.StonePower

/-!
# Teng's restriction space of a Fortissimo space is not normal

Let `I` be an uncountable set and `X = I ∪ {∞}` the Fortissimo space on it: the points of `I`
are isolated and the neighbourhoods of `∞` are the co-countable sets containing it. A real
function on `X` is continuous exactly when it is constant off a countable subset of `I`, with
that constant as its value at `∞`. So the restriction space `C_p(I | X)` of restrictions to `I`
of continuous functions on `X`, with the pointwise topology, is the subspace of `ℝ^I` of
functions that are constant off a countable set.

That subspace is not normal. Stone's argument for the non-normality of uncountable powers of the
discrete naturals adapts: the natural-valued functions whose fibres other than the one over `0`
(respectively `1`) have at most one point form two disjoint closed sets, and Stone's recursive
construction of a common point of any two of their neighbourhoods produces a function equal to
`1` off a countable set, which lies in the subspace.

Teng's question L41 in Pearl's list of problems from *Topology Proceedings*, catalogued as
`TBE-OP-3877`,
`TopologyByExample.OpenProblems.PearlTopologyProceedings1.PearlL41FortissimoRestrictionCpNormal`,
was answered negatively by Osipov and Reznichenko (Remark 6.9, with Example 6.8, of the paper
cited below); this file formalises a proof, by the adaptation of Stone's argument above.

## Main results

* `TopologyByExample.OpenProblems.Solutions.not_normalSpace_countablyConstant`: on an uncountable
  index set the space of countably constant real functions is not normal.
* `TopologyByExample.OpenProblems.Solutions.not_pearlL41FortissimoRestrictionCpNormal`: the
  catalogued statement is false.

## References

* A. V. Osipov and E. Reznichenko, *Lindelöf-type properties of spaces of Baire-one functions*,
  arXiv:2610.08206, Example 6.8 and Remark 6.9.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace TopologyByExample.StoneProduct
  TopologyByExample.DiscreteNaturalsPower

namespace TopologyByExample.OpenProblems.Solutions

variable {ι : Type}

/-- The real functions on `ι` that are constant off a countable set, with the topology of
pointwise convergence. -/
abbrev CountablyConstant (ι : Type) := {f : ι → ℝ // ∃ c : ℝ, {i : ι | f i ≠ c}.Countable}

/-- The natural-valued functions `ι → ℝ` whose fibres have at most one point, except the fibre
over `k`. -/
def realExceptional (k : ℕ) : Set (ι → ℝ) :=
  {g | (∀ i, ∃ n : ℕ, g i = n) ∧ ∀ i j, g i = g j → g i ≠ (k : ℝ) → i = j}

/-- Natural numbers at distance less than `1 / 2` are equal. -/
private theorem dist_natCast_eq {n m : ℕ} (h : dist (n : ℝ) (m : ℝ) < 1 / 2) : n = m := by
  by_contra hne
  rw [Real.dist_eq, abs_lt] at h
  rcases Nat.lt_or_gt_of_ne hne with h1 | h1
  · have h2 : ((n + 1 : ℕ) : ℝ) ≤ (m : ℝ) := by exact_mod_cast h1
    push_cast at h2
    linarith [h.1, h.2]
  · have h2 : ((m + 1 : ℕ) : ℝ) ≤ (n : ℝ) := by exact_mod_cast h1
    push_cast at h2
    linarith [h.1, h.2]

/-- Each set `realExceptional k` is closed. -/
theorem isClosed_realExceptional (k : ℕ) : IsClosed (realExceptional (ι := ι) k) := by
  classical
  rw [← isOpen_compl_iff]
  refine isOpen_iff_forall_mem_open.2 fun g hg ↦ ?_
  by_cases hN : ∀ i, ∃ n : ℕ, g i = n
  · have hx : ¬ ∀ i j, g i = g j → g i ≠ (k : ℝ) → i = j := fun h ↦ hg ⟨hN, h⟩
    push Not at hx
    obtain ⟨i, j, hgij, hne, hij⟩ := hx
    obtain ⟨m, hm⟩ := hN i
    obtain ⟨m', hm'⟩ := hN j
    refine ⟨(fun h : ι → ℝ ↦ h i) ⁻¹' Metric.ball (g i) (1 / 2) ∩
      (fun h : ι → ℝ ↦ h j) ⁻¹' Metric.ball (g j) (1 / 2), ?_, ?_, ?_⟩
    · intro h hh hK
      obtain ⟨hi, hj⟩ := hh
      obtain ⟨hNh, hexh⟩ := hK
      have hi' : dist (h i) (g i) < 1 / 2 := hi
      have hj' : dist (h j) (g j) < 1 / 2 := hj
      have e1 : h i = g i := by
        obtain ⟨a, ha⟩ := hNh i
        rw [ha, hm] at hi'
        rw [ha, hm, dist_natCast_eq hi']
      have e2 : h j = g j := by
        obtain ⟨a, ha⟩ := hNh j
        rw [ha, hm'] at hj'
        rw [ha, hm', dist_natCast_eq hj']
      have hgh : h i = h j := by rw [e1, e2, hgij]
      have hne' : h i ≠ (k : ℝ) := by rw [e1]; exact hne
      exact hij (hexh i j hgh hne')
    · exact (Metric.isOpen_ball.preimage (continuous_apply i)).inter
        (Metric.isOpen_ball.preimage (continuous_apply j))
    · exact ⟨by norm_num [Metric.mem_ball], by norm_num [Metric.mem_ball]⟩
  · push Not at hN
    obtain ⟨i, hi⟩ := hN
    refine ⟨(fun h : ι → ℝ ↦ h i) ⁻¹' (Set.range ((↑) : ℕ → ℝ))ᶜ, ?_, ?_, ?_⟩
    · intro h hh hK
      obtain ⟨hNh, -⟩ := hK
      obtain ⟨n, hn⟩ := hNh i
      exact hh ⟨n, hn.symm⟩
    · exact (Nat.isClosedEmbedding_coe_real.isClosedMap.isClosed_range.isOpen_compl).preimage
        (continuous_apply i)
    · intro hmem
      obtain ⟨n, hn⟩ := hmem
      exact hi n hn.symm

/-- On an uncountable index set `realExceptional 0` and `realExceptional 1` are disjoint. -/
theorem disjoint_realExceptional (hι : ¬Countable ι) :
    Disjoint (realExceptional (ι := ι) 0) (realExceptional 1) := by
  classical
  rw [Set.disjoint_left]
  intro g h0 h1
  obtain ⟨hN0, ex0⟩ := h0
  obtain ⟨-, ex1⟩ := h1
  choose x hx using hN0
  apply hι
  have hinj : Function.Injective x := by
    intro i j hij
    have hg : g i = g j := by rw [hx i, hx j, hij]
    by_cases h0' : x i = 0
    · exact ex1 i j hg (by rw [hx i, h0']; norm_num)
    · exact ex0 i j hg (by rw [hx i]; exact_mod_cast h0')
  exact Function.Injective.countable hinj

/-- Natural-valued functions as real-valued ones. -/
def natCastFun (x : ι → ℕ) : ι → ℝ := fun i ↦ (x i : ℝ)

/-- The inclusion of `ι → ℕ` in `ι → ℝ` is continuous. -/
theorem continuous_natCastFun : Continuous (natCastFun (ι := ι)) :=
  continuous_pi fun i ↦ Nat.isClosedEmbedding_coe_real.continuous.comp (continuous_apply i)

/-- A function in `exceptional k` differs from `k` at countably many points. -/
theorem countable_ne_of_mem_exceptional {x : ι → ℕ} {k : ℕ} (hx : x ∈ exceptional k) :
    {i | x i ≠ k}.Countable := by
  classical
  have hinj : Function.Injective (fun a : {i | x i ≠ k} ↦ x a) := by
    rintro ⟨a, ha⟩ ⟨b, hb⟩ hab
    exact Subtype.ext (hx a b hab ha)
  exact Set.countable_coe_iff.mp hinj.countable

/-- The inclusion sends `exceptional k` into `realExceptional k`. -/
theorem natCastFun_mem_realExceptional {x : ι → ℕ} {k : ℕ} (hx : x ∈ exceptional k) :
    natCastFun x ∈ realExceptional (ι := ι) k :=
  ⟨fun i ↦ ⟨x i, rfl⟩, fun i j hij hne ↦
    hx i j (by simpa [natCastFun] using hij) (by simpa [natCastFun] using hne)⟩

/-- The image of a function in `exceptional k` is countably constant. -/
theorem exists_countable_natCastFun_ne {x : ι → ℕ} {k : ℕ} (hx : x ∈ exceptional k) :
    ∃ c : ℝ, {i : ι | natCastFun x i ≠ c}.Countable := by
  refine ⟨k, ?_⟩
  have h : {i : ι | natCastFun x i ≠ (k : ℝ)} = {i | x i ≠ k} := by
    ext i
    simp [natCastFun]
  rw [h]
  exact countable_ne_of_mem_exceptional hx

/-- Stone's intersection argument: open neighbourhoods of `exceptional 0` and `exceptional 1` in
`ι → ℕ` have a common point equal to `1` off a countable set. -/
theorem exists_mem_inter_countable_ne_one {W W' : Set (ι → ℕ)} (hW : IsOpen W)
    (hW' : IsOpen W') (hA : exceptional 0 ⊆ W) (hA' : exceptional 1 ⊆ W') :
    ∃ z ∈ W ∩ W', {i : ι | z i ≠ 1}.Countable := by
  classical
  have hex (p : Code ι) := exists_cylinder hW (hA (p.point_mem_exceptional 0))
  choose F hF using hex
  let next (p : Code ι) := (p.exists_extension (F p)).choose
  have hnext (p : Code ι) : p ≤ next p ∧ F p ⊆ (next p).support :=
    (p.exists_extension (F p)).choose_spec
  let c : ℕ → Code ι := Nat.rec Code.empty (fun _ p ↦ next p)
  have hc : Monotone c := monotone_nat_of_le_succ fun n ↦ (hnext (c n)).1
  have hFc (n : ℕ) : F (c n) ⊆ (c (n + 1)).support := (hnext (c n)).2
  let y := Code.limit c 1
  have hyV : y ∈ W' := hA' (Code.limit_mem_exceptional c hc 1)
  obtain ⟨G, hG⟩ := exists_cylinder hW' hyV
  obtain ⟨n, hn⟩ := Code.exists_support_bound c hc G
  let z : ι → ℕ := fun i ↦ if i ∈ F (c n) then (c n).point 0 i else y i
  refine ⟨z, ⟨hF (c n) ?_, hG ?_⟩, ?_⟩
  · rw [mem_cylinder_iff]
    intro i hi
    simp only [z, ite_eq_left hi]
  · rw [mem_cylinder_iff]
    intro i hi
    by_cases hiF : i ∈ F (c n)
    · have hic : i ∈ (c n).support := hn i hi ⟨n + 1, hFc n hiF⟩
      simp only [z, ite_eq_left hiF, Code.point_of_mem _ _ hic]
      exact (Code.limit_of_mem c hc 1 hic).symm
    · simp only [z, ite_eq_right hiF]
  · refine Set.Countable.mono ?_
      (Set.countable_iUnion fun m : ℕ ↦ (c m).support.countable_toSet)
    intro i hi
    have hi' : z i ≠ 1 := hi
    simp only [mem_iUnion, Finset.mem_coe]
    by_cases hiF : i ∈ F (c n)
    · exact ⟨n + 1, hFc n hiF⟩
    · have hzi : z i = y i := ite_eq_right hiF
      have hy : y i ≠ 1 := by rwa [hzi] at hi'
      by_contra hno
      exact hy (Code.limit_of_notMem c 1 hno)

/-- On an uncountable index set the space of countably constant functions is not normal. -/
theorem not_normalSpace_countablyConstant (hι : ¬Countable ι) :
    ¬ NormalSpace (CountablyConstant ι) := by
  classical
  intro hN
  have hA0 : IsClosed (Subtype.val ⁻¹' realExceptional 0 : Set (CountablyConstant ι)) :=
    (isClosed_realExceptional 0).preimage continuous_subtypeVal
  have hA1 : IsClosed (Subtype.val ⁻¹' realExceptional 1 : Set (CountablyConstant ι)) :=
    (isClosed_realExceptional 1).preimage continuous_subtypeVal
  have hdisj : Disjoint (Subtype.val ⁻¹' realExceptional 0 : Set (CountablyConstant ι))
      (Subtype.val ⁻¹' realExceptional 1) :=
    Disjoint.preimage Subtype.val (disjoint_realExceptional hι)
  obtain ⟨U, V, hU, hV, hAU, hAV, hUV⟩ := normal_separation hA0 hA1 hdisj
  obtain ⟨U', hU', rfl⟩ := isOpen_induced_iff.mp hU
  obtain ⟨V', hV', rfl⟩ := isOpen_induced_iff.mp hV
  have hAUe : exceptional 0 ⊆ natCastFun ⁻¹' U' := fun x hx ↦
    hAU (show (⟨natCastFun x, exists_countable_natCastFun_ne hx⟩ : CountablyConstant ι) ∈
      Subtype.val ⁻¹' realExceptional 0 from natCastFun_mem_realExceptional hx)
  have hAVe : exceptional 1 ⊆ natCastFun ⁻¹' V' := fun x hx ↦
    hAV (show (⟨natCastFun x, exists_countable_natCastFun_ne hx⟩ : CountablyConstant ι) ∈
      Subtype.val ⁻¹' realExceptional 1 from natCastFun_mem_realExceptional hx)
  obtain ⟨z, ⟨hzU, hzV⟩, hzc⟩ :=
    exists_mem_inter_countable_ne_one (hU'.preimage continuous_natCastFun)
      (hV'.preimage continuous_natCastFun) hAUe hAVe
  let e : CountablyConstant ι := ⟨natCastFun z, ⟨((1 : ℕ) : ℝ), by
    have h : {i : ι | natCastFun z i ≠ ((1 : ℕ) : ℝ)} = {i | z i ≠ 1} := by
      ext i
      simp [natCastFun]
    rw [h]
    exact hzc⟩⟩
  exact Set.disjoint_left.mp hUV (show e ∈ Subtype.val ⁻¹' U' from hzU)
    (show e ∈ Subtype.val ⁻¹' V' from hzV)

/-- `TBE-OP-3877` is false: for the uncountable set `ℝ` the restriction space is not normal. -/
theorem not_pearlL41FortissimoRestrictionCpNormal :
    ¬ PearlTopologyProceedings1.PearlL41FortissimoRestrictionCpNormal := fun h ↦
  have hR : ¬ Countable ℝ := fun hc ↦ Cardinal.not_countable_real (countable_univ_iff.mpr hc)
  not_normalSpace_countablyConstant hR (h ℝ hR)

end TopologyByExample.OpenProblems.Solutions
