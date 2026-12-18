/-
Copyright (c) 2026 Lucas Wiman, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, Deklan Webster
-/
module

public import Mathlib.Topology.Instances.ENat
import Mathlib.Combinatorics.SimpleGraph.Acyclic
import Mathlib.Topology.Compactness.CompactlyGeneratedSpace
public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
public import TopologyByExample.Theorems.Consolidated.GeneralLayer034
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer050
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer055
public import TopologyByExample.OpenProblems.Resolved.Opit2Ch18To37

/-!
# `TopologyByExample.OpenProblems.Resolved.MultiCatLayer062`

DAG-level domain-clustered bundle of 6 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: CpIntervalPseudocompact/CountableClosed.lean
section _Consolidated_001

/-!
# A Tychonoff space whose countable subsets are closed, without `ω`-full `C(X, [0, 1])`

We build a Tychonoff space `Space` in which every countable subset is closed, but on which some
`[0, 1]`-valued function on a countable set has no continuous extension, so that
`¬ OmegaFull Space`.

The space is a subspace of `(ω₂ + 1) × (ω + 1)`, both factors with the order topology, written
here as `WithTop Omega2 × ℕ∞`. Its points are

* `(γ + 1, n)` for `γ < ω₂` and `n < ω` (these points are isolated);
* `(α, ω)` for `α` in the set `A` of points of cofinality `ω₁` below `ω₂`;
* `(ω₂, n)` for `n < ω`.

Being a subspace of a product of linearly ordered spaces, it is Tychonoff. A countable set `C`
misses a neighbourhood of every point outside it: at `(α, ω)` because the first coordinates of
points of `C` below `α` are bounded below `α`, and at `(ω₂, n)` because all first coordinates of
points of `C` are bounded below `ω₂`. Finally, a continuous `f` that is `0` at `(ω₂, n)` for even
`n` and `1` for odd `n` is close to these values on a tail of each row; taking `α ∈ A` above all
these tails, continuity at `(α, ω)` forces two isolated points of adjacent rows, with the same
first coordinate, to have values close to each other, a contradiction.

## References

* A. V. Osipov, arXiv:2610.04487v1 (2026), an arXiv preprint (read), Example 6.4, which attributes
  its space to T. Isiwata, Topology Proc. 11 (1986), Example 2 (not read). We use the subspace
  described above, with `A` the set of points of cofinality `ω₁` below `ω₂`, a variant of the
  space described there. The proofs here are the agents' own; the result is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set Filter Topology TopologyByExample.DowkerAlephTwo

namespace TopologyByExample.CpIntervalPseudocompact.CountableClosed

/-- The ordinal `ω₂ + 1`, as `ω₂` with a top point added. -/
abbrev W : Type := WithTop Omega2

/-- The order topology on `ω₂ + 1`. -/
instance : TopologicalSpace W := Preorder.topology W

instance : OrderTopology W := ⟨rfl⟩

/-- The underlying set of the space, inside `(ω₂ + 1) × (ω + 1)`. -/
def carrier : Set (W × ℕ∞) :=
  {p | (∃ γ : Omega2, p.fst = ↑(Order.succ γ) ∧ p.snd ≠ ⊤) ∨
    (∃ α ∈ E, p.fst = ↑α ∧ p.snd = ⊤) ∨ (p.fst = ⊤ ∧ p.snd ≠ ⊤)}

/-- The space: `carrier` with the subspace topology. -/
abbrev Space : Type := carrier

instance : T35Space Space := inferInstance

/-! ### Facts about `ω₂` -/

/-- The points of cofinality `ω₁` are unbounded in `ω₂`. -/
theorem exists_mem_E_gt (β : Omega2) : ∃ α ∈ E, β < α := by
  obtain ⟨α, hα, hle⟩ := isStationary_E.isCofinal (Order.succ β)
  exact ⟨α, hα, (Order.lt_succ β).trans_le hle⟩

/-- Below a point of cofinality `ω₁`, successors stay below it. -/
theorem succ_lt_of_mem_E {α γ : Omega2} (hα : α ∈ E) (hγ : γ < α) : Order.succ γ < α := by
  obtain ⟨δ, hδ, h⟩ := exists_bound_of_mem_E hα (countable_singleton γ)
    (fun s hs ↦ (mem_singleton_iff.mp hs) ▸ hγ)
  exact (Order.succ_le_of_lt (h γ rfl)).trans_lt hδ

/-! ### Topological facts -/

/-- Successor points of `ω₂` are isolated in `ω₂ + 1`. -/
theorem isOpen_singleton_succ (γ : Omega2) : IsOpen ({↑(Order.succ γ)} : Set W) := by
  have : ({↑(Order.succ γ)} : Set W) = Ioo ↑γ ↑(Order.succ (Order.succ γ)) := by
    ext x
    induction x using WithTop.recTopCoe with
    | top => simp only [mem_singleton_iff, WithTop.top_ne_coe, mem_Ioo, WithTop.coe_lt_top,
        not_top_lt, and_false]
    | coe y =>
      simp only [mem_singleton_iff, WithTop.coe_inj, mem_Ioo, WithTop.coe_lt_coe]
      constructor
      · rintro rfl
        exact ⟨Order.lt_succ γ, Order.lt_succ _⟩
      · rintro ⟨h1, h2⟩
        exact le_antisymm (Order.lt_succ_iff.mp h2) (Order.succ_le_of_lt h1)
  rw [this]
  exact isOpen_Ioo

/-- The interval `(γ, α + 1)` is the interval `(γ, α]`. -/
theorem Ioo_succ_eq (γ α : Omega2) :
    Ioo (↑γ : W) ↑(Order.succ α) = Ioc (↑γ : W) ↑α := by
  ext x
  induction x using WithTop.recTopCoe with
  | top => simp only [mem_Ioo, WithTop.coe_lt_top, not_top_lt, and_false, mem_Ioc, top_le_iff,
      WithTop.coe_ne_top]
  | coe y => simp only [mem_Ioo, WithTop.coe_lt_coe, Order.lt_succ_iff, mem_Ioc, WithTop.coe_le_coe]

/-- A point of `ω₂ + 1` below a point of `ω₂` is a point of `ω₂`. -/
theorem fst_ne_top_of_lt {x : W} {β : Omega2} (h : x < ↑β) : ∃ b : Omega2, x = ↑b := by
  induction x using WithTop.recTopCoe with
  | top => exact absurd h (not_lt.mpr le_top)
  | coe b => exact ⟨b, rfl⟩

/-! ### Countable sets are closed -/

/-- Every countable subset of the space is closed. -/
theorem isClosed_of_countable (C : Set Space) (hC : C.Countable) : IsClosed C := by
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro x hx
  rw [mem_nhds_subtype]
  -- the first coordinates (in `ω₂`) of points of `C`
  set S : Set Omega2 := WithTop.some ⁻¹' ((fun c : Space ↦ c.val.fst) '' C) with hS
  have hSc : S.Countable := (hC.image _).preimage WithTop.coe_injective
  rcases x.property with ⟨γ, h1, h2⟩ | ⟨α, hα, h1, h2⟩ | ⟨h1, h2⟩
  · refine ⟨{x.val}, IsOpen.mem_nhds ?_ rfl, ?_⟩
    · rw [← Prod.mk.eta (p := x.val), ← singleton_prod_singleton, h1]
      exact (isOpen_singleton_succ γ).prod (ENat.isOpen_singleton h2)
    · intro y hy
      rw [mem_preimage, mem_singleton_iff] at hy
      rw [Subtype.ext hy]
      exact hx
  · obtain ⟨δ, hδα, hδ⟩ := exists_bound_of_mem_E hα (S := S ∩ Iio α)
      (hSc.mono inter_subset_left) (fun s hs ↦ hs.2)
    refine ⟨Ioo (↑δ : W) ↑(Order.succ α) ×ˢ univ, (isOpen_Ioo.prod isOpen_univ).mem_nhds ?_, ?_⟩
    · refine ⟨?_, mem_univ _⟩
      rw [h1, Ioo_succ_eq]
      exact ⟨WithTop.coe_lt_coe.mpr hδα, le_rfl⟩
    · rintro y ⟨hy, -⟩ hyC
      rw [Ioo_succ_eq] at hy
      obtain ⟨b, hb⟩ := fst_ne_top_of_lt (hy.2.trans_lt (WithTop.coe_lt_coe.mpr (Order.lt_succ α)))
      rw [hb] at hy
      have hbα : b ≤ α := WithTop.coe_le_coe.mp hy.2
      rcases hbα.lt_or_eq with hlt | rfl
      · have hbS : b ∈ S ∩ Iio α := ⟨⟨y, hyC, hb⟩, hlt⟩
        exact absurd (hδ b hbS) (not_lt.mpr (WithTop.coe_lt_coe.mp hy.1).le)
      · rcases y.property with ⟨γ', h1', -⟩ | ⟨α', -, h1', h2'⟩ | ⟨h1', -⟩
        · rw [hb, WithTop.coe_inj] at h1'
          have := succ_lt_of_mem_E hα (h1' ▸ Order.lt_succ γ')
          exact (h1' ▸ this).false
        · have hxy : y = x := Subtype.ext (Prod.ext (by rw [hb, h1]) (by rw [h2, h2']))
          exact hx (hxy ▸ hyC)
        · rw [hb] at h1'
          exact WithTop.coe_ne_top h1'
  · obtain ⟨δ, hδ⟩ := exists_gt_of_countable hSc
    refine ⟨Ioi (↑δ : W) ×ˢ {x.val.snd},
      (isOpen_Ioi.prod (ENat.isOpen_singleton h2)).mem_nhds ⟨?_, rfl⟩, ?_⟩
    · rw [h1]
      exact WithTop.coe_lt_top δ
    · rintro y ⟨hy1, hy2⟩ hyC
      by_cases hft : y.val.fst = ⊤
      · have hxy : y = x := Subtype.ext (Prod.ext (by rw [hft, h1]) hy2)
        exact hx (hxy ▸ hyC)
      · obtain ⟨b, hfy⟩ := WithTop.ne_top_iff_exists.mp hft
        have hbS : b ∈ S := ⟨y, hyC, hfy.symm⟩
        rw [← hfy, mem_Ioi, WithTop.coe_lt_coe] at hy1
        exact (hδ b hbS).asymm hy1

/-! ### The space is not `ω`-full -/

/-- The point `(ω₂, n)`. -/
def topPt (n : ℕ) : Space := ⟨(⊤, (n : ℕ∞)), Or.inr (Or.inr ⟨rfl, ENat.natCast_ne_top n⟩)⟩

/-- The isolated point `(γ + 1, n)`. -/
def succPt (γ : Omega2) (n : ℕ) : Space :=
  ⟨(↑(Order.succ γ), (n : ℕ∞)), Or.inl ⟨γ, rfl, ENat.natCast_ne_top n⟩⟩

/-- The point `(α, ω)`, for `α` of cofinality `ω₁`. -/
def limPt (α : Omega2) (hα : α ∈ E) : Space := ⟨(↑α, ⊤), Or.inr (Or.inl ⟨α, hα, rfl, rfl⟩)⟩

/-- A neighbourhood of `(ω₂, n)` contains a tail of the row `n`. -/
theorem tail_of_mem_nhds_topPt {n : ℕ} {U : Set Space} (hU : U ∈ 𝓝 (topPt n)) :
    ∃ γ : Omega2, ∀ β, γ ≤ β → succPt β n ∈ U := by
  rw [mem_nhds_subtype] at hU
  obtain ⟨u, hu, hsub⟩ := hU
  change u ∈ 𝓝 ((⊤ : W), (n : ℕ∞)) at hu
  rw [nhds_prod_eq] at hu
  obtain ⟨s, hs, t, ht, hst⟩ := mem_prod_iff.mp hu
  obtain ⟨l, hl, hls⟩ := exists_Ioc_subset_of_mem_nhds hs
    ⟨↑(Classical.arbitrary Omega2), WithTop.coe_lt_top _⟩
  obtain ⟨γ, rfl⟩ := WithTop.ne_top_iff_exists.mp hl.ne
  refine ⟨γ, fun β hβ ↦ hsub (hst ⟨hls ⟨?_, le_top⟩, mem_of_mem_nhds ht⟩)⟩
  exact WithTop.coe_lt_coe.mpr (hβ.trans_lt (Order.lt_succ β))

/-- A neighbourhood of `(α, ω)` contains the isolated points `(β + 1, k)` for `β` in a left
neighbourhood of `α` and all large `k`. -/
theorem corner_of_mem_nhds_limPt {α : Omega2} (hα : α ∈ E) {U : Set Space}
    (hU : U ∈ 𝓝 (limPt α hα)) :
    ∃ δ < α, ∃ m : ℕ, ∀ β, δ ≤ β → Order.succ β ≤ α → ∀ k : ℕ, m < k → succPt β k ∈ U := by
  rw [mem_nhds_subtype] at hU
  obtain ⟨u, hu, hsub⟩ := hU
  change u ∈ 𝓝 ((α : W), (⊤ : ℕ∞)) at hu
  rw [nhds_prod_eq] at hu
  obtain ⟨s, hs, t, ht, hst⟩ := mem_prod_iff.mp hu
  obtain ⟨γ₀, hγ₀⟩ := exists_lt_of_mem_E hα
  obtain ⟨l, hl, hls⟩ := exists_Ioc_subset_of_mem_nhds hs ⟨↑γ₀, WithTop.coe_lt_coe.mpr hγ₀⟩
  obtain ⟨δ, rfl⟩ := WithTop.ne_top_iff_exists.mp (hl.trans (WithTop.coe_lt_top α)).ne
  obtain ⟨l', hl', hlt⟩ := exists_Ioc_subset_of_mem_nhds ht ⟨0, ENat.natCast_lt_top 0⟩
  obtain ⟨m, rfl⟩ := ENat.ne_top_iff_exists.mp hl'.ne
  refine ⟨δ, WithTop.coe_lt_coe.mp hl, m, fun β hβ hβα k hk ↦
    hsub (hst ⟨hls ⟨?_, ?_⟩, hlt ⟨?_, le_top⟩⟩)⟩
  · exact WithTop.coe_lt_coe.mpr (hβ.trans_lt (Order.lt_succ β))
  · exact WithTop.coe_le_coe.mpr hβα
  · change (m : ℕ∞) < k
    exact_mod_cast hk

/-- The function equal to `0` on even rows and to `1` on odd rows. -/
def parity (x : Space) : Icc (0 : ℝ) 1 :=
  if Even x.val.snd.toNat then ⟨0, left_mem_Icc.mpr zero_le_one⟩
  else ⟨1, right_mem_Icc.mpr zero_le_one⟩

/-- The function `parity` on the countable set of points `(ω₂, n)` has no continuous extension
to the space. -/
theorem not_omegaFull : ¬ OmegaFull Space := by
  intro h
  obtain ⟨f, hf⟩ := h (range topPt) (countable_range _) parity
  let g : Space → ℝ := fun x ↦ (f.val x : ℝ)
  have hgc : Continuous g := continuous_subtypeVal.comp f.property
  have near : ∀ x : Space, {y | |g y - g x| < 1 / 5} ∈ 𝓝 x := fun x ↦
    hgc.continuousAt.preimage_mem_nhds (Metric.ball_mem_nhds _ (by norm_num))
  have hrow : ∀ n : ℕ, ∃ γ : Omega2, ∀ β, γ ≤ β → |g (succPt β n) - g (topPt n)| < 1 / 5 :=
    fun n ↦ tail_of_mem_nhds_topPt (near (topPt n))
  choose γ hγ using hrow
  obtain ⟨b, hb⟩ := exists_gt_of_countable (countable_range γ)
  obtain ⟨α, hα, hbα⟩ := exists_mem_E_gt b
  obtain ⟨δ, hδα, m, hm⟩ := corner_of_mem_nhds_limPt hα (near (limPt α hα))
  have hβα : Order.succ (max b δ) ≤ α := (succ_lt_of_mem_E hα (max_lt hbα hδα)).le
  have hγβ : ∀ n, γ n ≤ max b δ := fun n ↦ (hb _ ⟨n, rfl⟩).le.trans (le_max_left _ _)
  have h0 := hγ (2 * m + 2) _ (hγβ _)
  have h1 := hγ (2 * m + 3) _ (hγβ _)
  have h2 : |g (succPt (max b δ) (2 * m + 2)) - g (limPt α hα)| < 1 / 5 :=
    hm _ (le_max_right _ _) hβα _ (by omega)
  have h3 : |g (succPt (max b δ) (2 * m + 3)) - g (limPt α hα)| < 1 / 5 :=
    hm _ (le_max_right _ _) hβα _ (by omega)
  have ev : Even (2 * m + 2) := ⟨m + 1, by ring⟩
  have od : ¬ Even (2 * m + 3) := Nat.not_even_iff_odd.mpr ⟨m + 1, by ring⟩
  have e0 : g (topPt (2 * m + 2)) = 0 := by
    change ((f.val (topPt _) : ℝ)) = 0
    rw [hf _ (mem_range_self _)]
    simp only [parity, topPt, ENat.toNat_natCast, ev, ↓reduceIte]
  have e1 : g (topPt (2 * m + 3)) = 1 := by
    change ((f.val (topPt _) : ℝ)) = 1
    rw [hf _ (mem_range_self _)]
    simp only [parity, topPt, ENat.toNat_natCast, od, ↓reduceIte]
  rw [e0] at h0
  rw [e1] at h1
  rw [abs_lt] at h0 h1 h2 h3
  linarith [h0.1, h0.2, h1.1, h1.2, h2.1, h2.2, h3.1, h3.2]

end TopologyByExample.CpIntervalPseudocompact.CountableClosed

end
end

end _Consolidated_001

-- Source: CpIntervalPseudocompact/CpBasics.lean
section _Consolidated_002

/-!
# Basic facts about `C_p(X, [0, 1])` and its evaluation maps into tori

For a Tychonoff space `X`, write `C = C_p(X, [0, 1])` with the topology of pointwise convergence.
This file proves the following standard facts.

* `exists_cp_eq_on_finset`: every function from a finite subset of `X` to `[0, 1]` is the
  restriction of a member of `C`.
* `angleMap A : C → 𝕋^A`, `f ↦ (2π f(a))_(a ∈ A)`, is continuous (`continuous_angleMap`), where
  `𝕋 = ℝ / 2πℤ` is the circle group.
* `nonempty_interior_closure_angleMap`: if `S` is dense in `C`, then for every open `O` meeting
  `S` the image `angleMap A '' (O ∩ S)` is somewhere dense in `𝕋^A`; and
  `dense_angleMap_image`: the image of `S` is dense.
* `exists_cp_eq_on_of_forall_angle`: if every point of `𝕋^A` is a difference of two points of
  `angleMap A '' C`, then every function `A → [0, 1]` is the restriction of a member of `C`.
* `C` is a regular space.

These facts were written up by the agents (they are not claimed as new) to replace a step of
the proof of Theorem 4.3 of A. V. Osipov, arXiv:2610.04487v1 (preprint), whose cited source
(V. V. Tkachuk, RACSAM 115 (2021), Theorem 3.3) was not read. Using the circle group, in which
translations are homeomorphisms, replaces Osipov's translation argument inside `[0, 1]^A`; the
map of `[0, 1]` onto the circle itself appears in Osipov's proof of another implication of the
same theorem.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set Filter Topology

namespace TopologyByExample.CpIntervalPseudocompact

open OpenProblems.QagtPartQ3

variable {X : Type} [TopologicalSpace X]

/-! ### Finite interpolation -/

/-- In a Tychonoff space, every function from a finite set of points to `[0, 1]` is the
restriction of a continuous function `X → [0, 1]`. -/
theorem exists_cp_eq_on_finset [T35Space X] (F : Finset X) (v : X → Icc (0 : ℝ) 1) :
    ∃ f : CpUnitInterval X, ∀ x ∈ F, f.val x = v x := by
  classical
  have hsep : ∀ x : X, ∃ g : X → ℝ, Continuous g ∧
      (x ∈ F → g x = 1 ∧ ∀ y ∈ F, y ≠ x → g y = 0) := by
    intro x
    by_cases hx : x ∈ F
    · have hK : IsClosed ((F.erase x : Finset X) : Set X) := (F.erase x).finite_toSet.isClosed
      have hxK : x ∉ ((F.erase x : Finset X) : Set X) := by simp only [Finset.coe_erase,
          Set.mem_sdiff, SetLike.mem_coe, mem_singleton_iff, not_true_eq_false, and_false,
          not_false_eq_true]
      obtain ⟨g, hg, hgx, hgK⟩ := CompletelyRegularSpace.completely_regular x _ hK hxK
      refine ⟨fun y ↦ 1 - (g y : ℝ), continuous_const.sub (continuous_subtypeVal.comp hg),
        fun _ ↦ ⟨by simp [hgx], fun y hy hyx ↦ ?_⟩⟩
      have : g y = 1 := hgK (by simp [hyx, hy])
      simp only [this, Icc.coe_one, sub_self]
    · exact ⟨fun _ ↦ 0, continuous_const, fun h ↦ absurd h hx⟩
  choose g hgc hg using hsep
  let s : X → ℝ := fun y ↦ ∑ x ∈ F, (v x : ℝ) * g x y
  have hs : Continuous s :=
    continuous_finsetSum _ fun x _ ↦ continuous_const.mul (hgc x)
  have hsv : ∀ y ∈ F, s y = v y := by
    intro y hy
    simp only [s]
    rw [Finset.sum_eq_single y]
    · simp only [(hg y hy).1, mul_one]
    · intro x hx hxy
      simp only [(hg x hx).2 y hy (Ne.symm hxy), mul_zero]
    · intro h
      exact absurd hy h
  refine ⟨⟨fun y ↦ projIcc 0 1 zero_le_one (s y), continuous_projIcc.comp hs⟩, ?_⟩
  intro x hx
  simp only
  rw [hsv x hx, projIcc_val]

/-! ### The evaluation maps into tori -/

/-- The evaluation map `C_p(X, [0, 1]) → 𝕋^A`, `f ↦ (2π f(a))_(a ∈ A)`. -/
def angleMap (A : Set X) (f : CpUnitInterval X) : A → Real.Angle := fun a ↦ angleOf (f.val a)

/-- The map `r ↦ 2πr` from `ℝ` to the circle `ℝ / 2πℤ`. -/
def realAngle (r : ℝ) : Real.Angle := ((2 * Real.pi * r : ℝ) : Real.Angle)

/-- `angleOf` is `realAngle` on the underlying real number. -/
theorem angleOf_eq_realAngle (x : Icc (0 : ℝ) 1) : angleOf x = realAngle x.val := rfl

/-- The map `r ↦ 2πr` into the circle is continuous. -/
theorem continuous_realAngle : Continuous realAngle :=
  Real.Angle.continuous_coe.comp (continuous_const.mul continuous_id)

/-- The map `r ↦ 2πr` into the circle is open. -/
theorem isOpenMap_realAngle : IsOpenMap realAngle := by
  have h1 : IsOpenMap ((↑) : ℝ → Real.Angle) :=
    QuotientAddGroup.isOpenMap_coe (N := AddSubgroup.zmultiples (2 * Real.pi))
  exact h1.comp (Homeomorph.mulLeft₀ (2 * Real.pi) Real.two_pi_pos.ne').isOpenMap

/-- The map `angleOf : [0, 1] → 𝕋` is continuous. -/
theorem continuous_angleOf : Continuous angleOf :=
  continuous_realAngle.comp continuous_subtypeVal

/-- The evaluation map `angleMap A` is continuous. -/
theorem continuous_angleMap (A : Set X) : Continuous (angleMap A) :=
  continuous_pi fun a ↦ continuous_angleOf.comp
    ((continuous_apply (a : X)).comp continuous_subtypeVal)

/-- Every angle is `2πx` for some `x ∈ [0, 1]`. -/
theorem exists_angleOf_eq (θ : Real.Angle) : ∃ x : Icc (0 : ℝ) 1, angleOf x = θ := by
  have hpi := Real.pi_pos
  have h1 := Real.Angle.neg_pi_lt_toReal θ
  have h2 := Real.Angle.toReal_le_pi θ
  by_cases hneg : θ.toReal < 0
  · refine ⟨⟨θ.toReal / (2 * Real.pi) + 1, ?_, ?_⟩, ?_⟩
    · rw [← sub_nonneg]
      have : -(1 / 2 : ℝ) < θ.toReal / (2 * Real.pi) := by
        rw [lt_div_iff₀ (by positivity)]; linarith
      linarith
    · have : θ.toReal / (2 * Real.pi) < 0 := div_neg_of_neg_of_pos hneg (by positivity)
      linarith
    · simp only [angleOf]
      rw [mul_add, mul_div_cancel₀ _ (by positivity), mul_one, Real.Angle.coe_add,
        Real.Angle.coe_two_pi, add_zero, Real.Angle.coe_toReal]
  · push Not at hneg
    refine ⟨⟨θ.toReal / (2 * Real.pi), div_nonneg hneg (by positivity), ?_⟩, ?_⟩
    · rw [div_le_one (by positivity)]; linarith
    · simp only [angleOf]
      rw [mul_div_cancel₀ _ (by positivity), Real.Angle.coe_toReal]

/-! ### Somewhere density of the images of dense sets -/

/-- Inside a neighbourhood of a point of `[0, 1]` there is a nonempty open set of reals contained
in `[0, 1]`. -/
theorem exists_open_subset_of_mem_nhds {p : Icc (0 : ℝ) 1} {t : Set (Icc (0 : ℝ) 1)}
    (ht : t ∈ 𝓝 p) : ∃ J : Set ℝ, IsOpen J ∧ J.Nonempty ∧ J ⊆ Icc 0 1 ∧
      ∀ q : Icc (0 : ℝ) 1, q.val ∈ J → q ∈ t := by
  rw [mem_nhds_subtype] at ht
  obtain ⟨u, hu, hut⟩ := ht
  refine ⟨interior u ∩ Ioo 0 1, isOpen_interior.inter isOpen_Ioo, ?_,
    inter_subset_right.trans Ioo_subset_Icc_self,
    fun q hq ↦ hut (show q.val ∈ u from interior_subset hq.1)⟩
  have hp : p.val ∈ closure (Ioo (0 : ℝ) 1) := by
    rw [closure_Ioo zero_ne_one]; exact p.property
  exact mem_closure_iff_nhds.mp hp _ (interior_mem_nhds.mpr hu)

/-- The key density lemma: for finitely many points `i ∈ I` and nonempty open sets `J i ⊆ [0, 1]`,
the angle images of the members `h` of a dense set with `h i ∈ J i` for `i ∈ I` are dense in the
open set of points of `𝕋^A` whose coordinates at `i ∈ I ∩ A` lie in `2π J i`. -/
theorem pi_subset_closure_angleMap [T35Space X] {S : Set (CpUnitInterval X)} (hS : Dense S)
    (A : Set X) {I : Set X} (hI : I.Finite) (J : X → Set ℝ) (hJo : ∀ i ∈ I, IsOpen (J i))
    (hJn : ∀ i ∈ I, (J i).Nonempty) (hJI : ∀ i ∈ I, J i ⊆ Icc 0 1) :
    (Subtype.val ⁻¹' I : Set A).pi (fun a ↦ realAngle '' J a) ⊆
      closure (angleMap A '' {h ∈ S | ∀ i ∈ I, (h.val i).val ∈ J i}) := by
  classical
  intro y hy
  rw [mem_closure_iff_nhds]
  intro N hN
  rw [nhds_pi, Filter.mem_pi] at hN
  obtain ⟨G, hG, s, hs, hGN⟩ := hN
  -- choose the target values
  have hv : ∀ x : X, ∃ w : Icc (0 : ℝ) 1, (x ∈ I → w.val ∈ J x) ∧
      ∀ hA : x ∈ A, (x ∈ I ∨ (⟨x, hA⟩ : A) ∈ G) → angleOf w = y ⟨x, hA⟩ := by
    intro x
    by_cases hxI : x ∈ I
    · by_cases hxA : x ∈ A
      · obtain ⟨r, hrJ, hr⟩ := hy ⟨x, hxA⟩ hxI
        exact ⟨⟨r, hJI x hxI hrJ⟩, fun _ ↦ hrJ, fun _ _ ↦ hr⟩
      · obtain ⟨r, hrJ⟩ := hJn x hxI
        exact ⟨⟨r, hJI x hxI hrJ⟩, fun _ ↦ hrJ, fun hA ↦ absurd hA hxA⟩
    · by_cases hxA : x ∈ A
      · obtain ⟨w, hw⟩ := exists_angleOf_eq (y ⟨x, hxA⟩)
        exact ⟨w, fun h ↦ absurd h hxI, fun _ _ ↦ hw⟩
      · exact ⟨0, fun h ↦ absurd h hxI, fun hA ↦ absurd hA hxA⟩
  choose v hvI hvA using hv
  have hfin : (I ∪ Subtype.val '' G).Finite := hI.union (hG.image _)
  obtain ⟨f, hf⟩ := exists_cp_eq_on_finset hfin.toFinset v
  -- the neighbourhood of `f` cut out by the constraints
  let U : Set (CpUnitInterval X) :=
    (⋂ i ∈ I, {h | (h.val i).val ∈ J i}) ∩ (⋂ a ∈ G, {h | angleMap A h a ∈ s a})
  have hU : U ∈ 𝓝 f := by
    refine inter_mem ((biInter_mem hI).mpr fun i hi ↦ ?_) ((biInter_mem hG).mpr fun a ha ↦ ?_)
    · have hc : Continuous fun h : CpUnitInterval X ↦ (h.val i).val :=
        continuous_subtypeVal.comp ((continuous_apply i).comp continuous_subtypeVal)
      refine hc.continuousAt.preimage_mem_nhds ((hJo i hi).mem_nhds ?_)
      rw [hf i (by simp [hi])]
      exact hvI i hi
    · refine ((continuous_apply a).comp (continuous_angleMap A)).continuousAt.preimage_mem_nhds
        ?_
      have : angleMap A f a = y a := by
        simp only [angleMap]
        rw [hf a (by simp [ha])]
        exact hvA a a.property (Or.inr ha)
      simp only [Function.comp_apply]
      rw [this]
      exact hs a
  obtain ⟨h, hhU, hhS⟩ := mem_closure_iff_nhds.mp (hS f) U hU
  refine ⟨angleMap A h, hGN fun a ha ↦ ?_, h, ⟨hhS, fun i hi ↦ ?_⟩, rfl⟩
  · exact (mem_iInter₂.mp hhU.2) a ha
  · exact (mem_iInter₂.mp hhU.1) i hi

/-- If `S` is dense in `C_p(X, [0, 1])` and an open set `O` meets `S`, then the image of `O ∩ S`
in `𝕋^A` is somewhere dense. -/
theorem nonempty_interior_closure_angleMap [T35Space X] {S : Set (CpUnitInterval X)}
    (hS : Dense S) (A : Set X) {O : Set (CpUnitInterval X)} (hO : IsOpen O)
    (hOS : (O ∩ S).Nonempty) : (interior (closure (angleMap A '' (O ∩ S)))).Nonempty := by
  classical
  obtain ⟨f₀, hf₀O, -⟩ := hOS
  have hO' : O ∈ 𝓝 f₀ := hO.mem_nhds hf₀O
  obtain ⟨P, hP, hPO⟩ := (mem_nhds_induced Subtype.val f₀ O).mp hO'
  rw [nhds_pi, Filter.mem_pi] at hP
  obtain ⟨I, hI, t, ht, hIP⟩ := hP
  have hJ : ∀ i : X, ∃ J : Set ℝ, IsOpen J ∧ J.Nonempty ∧ J ⊆ Icc 0 1 ∧
      ∀ q : Icc (0 : ℝ) 1, q.val ∈ J → q ∈ t i := fun i ↦ exists_open_subset_of_mem_nhds (ht i)
  choose J hJo hJn hJI hJt using hJ
  have hsub := pi_subset_closure_angleMap hS A hI J (fun i _ ↦ hJo i) (fun i _ ↦ hJn i)
    (fun i _ ↦ hJI i)
  have hmono : {h ∈ S | ∀ i ∈ I, (h.val i).val ∈ J i} ⊆ O ∩ S :=
    fun h hh ↦ ⟨hPO (hIP fun i hi ↦ hJt i _ (hh.2 i hi)), hh.1⟩
  have hopen : IsOpen ((Subtype.val ⁻¹' I : Set A).pi (fun a ↦ realAngle '' J a)) :=
    isOpen_set_pi (hI.preimage Subtype.val_injective.injOn)
      fun a _ ↦ isOpenMap_realAngle _ (hJo a)
  have hne : ((Subtype.val ⁻¹' I : Set A).pi (fun a ↦ realAngle '' J a)).Nonempty :=
    ⟨fun a ↦ realAngle (hJn a).some, fun a _ ↦ ⟨_, (hJn a).some_mem, rfl⟩⟩
  obtain ⟨y, hy⟩ := hne
  exact ⟨y, interior_maximal (hsub.trans (closure_mono (image_mono hmono))) hopen hy⟩

/-- If `S` is dense in `C_p(X, [0, 1])`, then its image in `𝕋^A` is dense. -/
theorem dense_angleMap_image [T35Space X] {S : Set (CpUnitInterval X)} (hS : Dense S)
    (A : Set X) : Dense (angleMap A '' S) := by
  have h := pi_subset_closure_angleMap hS A (I := ∅) finite_empty (fun _ ↦ univ)
    (fun i hi ↦ absurd hi (notMem_empty i)) (fun i hi ↦ absurd hi (notMem_empty i))
    (fun i hi ↦ absurd hi (notMem_empty i))
  intro y
  refine closure_mono (image_mono (sep_subset _ _)) (h ?_)
  intro a ha
  exact absurd ha (notMem_empty _)

/-! ### Extraction of an extension from differences of angles -/

/-- If every point of `𝕋^A` is the difference of two points of the image of `angleMap A`, then
every function `A → [0, 1]` is the restriction of a continuous function `X → [0, 1]`. -/
theorem exists_cp_eq_on_of_forall_angle (A : Set X)
    (h : ∀ u : A → Real.Angle, ∃ g₁ g₂ : CpUnitInterval X,
      ∀ a : A, angleMap A g₁ a = u a + angleMap A g₂ a)
    (s : X → Icc (0 : ℝ) 1) : ∃ f : CpUnitInterval X, ∀ x ∈ A, f.val x = s x := by
  obtain ⟨g₁, g₂, hg⟩ := h fun a ↦ ((Real.arccos (1 - 2 * (s a : ℝ)) : ℝ) : Real.Angle)
  let c : X → ℝ := fun x ↦ (1 - Real.cos (2 * Real.pi * ((g₁.val x : ℝ) - g₂.val x))) / 2
  have hc : Continuous c := by
    have h1 : Continuous fun x ↦ (g₁.val x : ℝ) := continuous_subtypeVal.comp g₁.property
    have h2 : Continuous fun x ↦ (g₂.val x : ℝ) := continuous_subtypeVal.comp g₂.property
    exact (continuous_const.sub (Real.continuous_cos.comp
      (continuous_const.mul (h1.sub h2)))).div_const _
  have hmem : ∀ x, c x ∈ Icc (0 : ℝ) 1 := by
    intro x
    have := Real.neg_one_le_cos (2 * Real.pi * ((g₁.val x : ℝ) - g₂.val x))
    have := Real.cos_le_one (2 * Real.pi * ((g₁.val x : ℝ) - g₂.val x))
    constructor <;> simp only [c] <;> linarith
  refine ⟨⟨fun x ↦ ⟨c x, hmem x⟩, hc.subtype_mk _⟩, fun x hx ↦ ?_⟩
  have hgx := hg ⟨x, hx⟩
  simp only [angleMap, angleOf] at hgx
  have hcos : Real.cos (2 * Real.pi * ((g₁.val x : ℝ) - g₂.val x)) = 1 - 2 * (s x : ℝ) := by
    have := congrArg Real.Angle.cos (eq_sub_of_add_eq hgx.symm)
    rw [← Real.Angle.coe_sub, Real.Angle.cos_coe, Real.Angle.cos_coe, ← mul_sub] at this
    rw [← this, Real.cos_arccos]
    · linarith [(s x).property.2]
    · linarith [(s x).property.1]
  apply Subtype.ext
  simp only [c, hcos]
  ring

/-! ### Regularity -/

/-- `C_p(X, [0, 1])` is a regular space. -/
instance : RegularSpace (CpUnitInterval X) := inferInstance

end TopologyByExample.CpIntervalPseudocompact

end
end

end _Consolidated_002

-- Source: CpIntervalPseudocompact/Pseudocompact.lean
section _Consolidated_003

/-!
# `ω`-fullness makes `C_p(X, [0, 1])` pseudocompact

If every function from a countable subset of `X` to `[0, 1]` extends to a continuous function
`X → [0, 1]` (`OmegaFull X`), then `C_p(X, [0, 1])` is pseudocompact.

The argument: if `Φ : C_p(X, [0, 1]) → ℝ` is continuous and unbounded above, pick `fₙ` with
`Φ fₙ > n` and a basic neighbourhood `Uₙ` of `fₙ` on which `Φ > n`, supported on a finite set
`Fₙ ⊆ X`. The restrictions of the `fₙ` to the countable set `A = ⋃ Fₙ` have a cluster point in the
compact space `[0, 1]^A`, which extends to some `g ∈ C(X, [0, 1])`. Near `g`, `Φ` is below
`Φ g + 1`, but by `ω`-fullness on finite sets every neighbourhood of `g` meets `Uₙ` for
arbitrarily large `n`.

This is a standard argument of `C_p`-theory (in A. V. Osipov, arXiv:2610.04487v1, preprint, the
implication from `b`-discreteness to pseudocompactness is cited from V. V. Tkachuk, Topology
Appl. 22 (1986), Lemma 3.4, which was not read). The proof here is the agents' own and is not
claimed as new.

## Main results

* `exists_basic_of_mem_nhds`: basic neighbourhoods in `C_p(X, [0, 1])`.
* `pseudocompactSpace_of_omegaFull`: the main result.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set Filter Topology

namespace TopologyByExample.CpIntervalPseudocompact

open OpenProblems.QagtPartQ3 (CpUnitInterval)

variable {X : Type} [TopologicalSpace X]

/-- Every neighbourhood of `f` in `C_p(X, [0, 1])` contains a basic neighbourhood: one given by
neighbourhoods of the values of `f` at finitely many points. -/
theorem exists_basic_of_mem_nhds {f : CpUnitInterval X} {U : Set (CpUnitInterval X)}
    (hU : U ∈ 𝓝 f) : ∃ F : Set X, F.Finite ∧ ∃ t : X → Set (Icc (0 : ℝ) 1),
      (∀ i, t i ∈ 𝓝 (f.val i)) ∧ ∀ h : CpUnitInterval X, (∀ i ∈ F, h.val i ∈ t i) → h ∈ U := by
  rw [nhds_induced, Filter.mem_comap] at hU
  obtain ⟨s, hs, hsU⟩ := hU
  rw [nhds_pi, Filter.mem_pi] at hs
  obtain ⟨F, hF, t, ht, hFt⟩ := hs
  exact ⟨F, hF, t, ht, fun h hh ↦ hsU (hFt fun i hi ↦ hh i hi)⟩

/-- Under `ω`-fullness, every continuous real function on `C_p(X, [0, 1])` is bounded above. -/
theorem bddAbove_range_of_omegaFull (hX : OmegaFull X) {Φ : CpUnitInterval X → ℝ}
    (hΦ : Continuous Φ) : BddAbove (range Φ) := by
  by_contra hb
  rw [not_bddAbove_iff] at hb
  have hb' : ∀ n : ℕ, ∃ x, (n : ℝ) < Φ x := fun n ↦ by
    obtain ⟨_, ⟨x, rfl⟩, hx⟩ := hb n
    exact ⟨x, hx⟩
  choose f hf using hb'
  -- basic neighbourhoods of `f n` on which `Φ > n`
  have hU : ∀ n : ℕ, Φ ⁻¹' Ioi (n : ℝ) ∈ 𝓝 (f n) := fun n ↦
    hΦ.continuousAt.preimage_mem_nhds (Ioi_mem_nhds (hf n))
  choose F hF t ht htU using fun n ↦ exists_basic_of_mem_nhds (hU n)
  set A : Set X := ⋃ n, F n with hA_def
  have hA : A.Countable := countable_iUnion fun n ↦ (hF n).countable
  -- a cluster point of the restrictions to `A`
  obtain ⟨σ, -, hσ⟩ := (isCompact_univ (X := A → Icc (0 : ℝ) 1)).exists_mapClusterPt
    (f := atTop) (u := fun n (a : A) ↦ (f n).val a) (by simp)
  classical
  obtain ⟨g, hg⟩ := hX A hA (fun x ↦ if hx : x ∈ A then σ ⟨x, hx⟩ else 0)
  have hgσ : ∀ a : A, g.val a = σ a := fun a ↦ by simp only [hg a a.property, Subtype.coe_prop,
      ↓reduceDIte, Subtype.coe_eta]
  -- a basic neighbourhood of `g` on which `Φ < Φ g + 1`
  have hV : Φ ⁻¹' Iio (Φ g + 1) ∈ 𝓝 g :=
    hΦ.continuousAt.preimage_mem_nhds (Iio_mem_nhds (lt_add_one _))
  obtain ⟨G, hG, s, hs, hsV⟩ := exists_basic_of_mem_nhds hV
  -- the restrictions come back to the corresponding neighbourhood of `σ` infinitely often
  have hN : {τ : A → Icc (0 : ℝ) 1 | ∀ a : A, (a : X) ∈ G → τ a ∈ s a} ∈ 𝓝 σ := by
    have hfin : {a : A | (a : X) ∈ G}.Finite :=
      hG.preimage (Subtype.val_injective.injOn)
    have : {a : A | (a : X) ∈ G}.pi (fun a ↦ s a) ∈ 𝓝 σ :=
      (set_pi_mem_nhds_iff hfin σ).2 fun a _ ↦ by rw [← hgσ a]; exact hs a
    filter_upwards [this] with τ hτ a ha using hτ a ha
  obtain ⟨n, hnN, hn⟩ := ((hσ.frequently hN).and_eventually
    (eventually_ge_atTop ⌈Φ g + 1⌉₊)).exists
  -- glue `f n` on `F n` with `g` on `G`
  obtain ⟨h, hh⟩ := hX (F n ∪ G) ((hF n).union hG).countable
    (fun x ↦ if x ∈ F n then (f n).val x else g.val x)
  have h1 : n < Φ h := by
    have : h ∈ Φ ⁻¹' Ioi (n : ℝ) := htU n h fun i hi ↦ by
      rw [hh i (Or.inl hi), ite_eq_left_iff.mpr (fun h ↦ absurd hi h)]
      exact mem_of_mem_nhds (ht n i)
    exact this
  have h2 : Φ h < Φ g + 1 := by
    have : h ∈ Φ ⁻¹' Iio (Φ g + 1) := hsV h fun i hi ↦ by
      rw [hh i (Or.inr hi)]
      split_ifs with hiF
      · have hiA : i ∈ A := mem_iUnion.2 ⟨n, hiF⟩
        exact hnN ⟨i, hiA⟩ hi
      · exact mem_of_mem_nhds (hs i)
    exact this
  have h3 : Φ g + 1 ≤ n := (Nat.le_ceil _).trans (by exact_mod_cast hn)
  linarith

/-- If `C(X, [0, 1])` is `ω`-full in `[0, 1]^X`, then `C_p(X, [0, 1])` is pseudocompact. -/
theorem pseudocompactSpace_of_omegaFull (hX : OmegaFull X) :
    PseudocompactSpace (CpUnitInterval X) where
  bddAbove_and_bddBelow_range Φ := by
    refine ⟨bddAbove_range_of_omegaFull hX Φ.continuous, ?_⟩
    have := bddAbove_range_of_omegaFull hX (Φ := fun x ↦ -Φ x) Φ.continuous.neg
    obtain ⟨M, hM⟩ := this
    refine ⟨-M, ?_⟩
    rintro _ ⟨x, rfl⟩
    have := hM ⟨x, rfl⟩
    simp only at this
    linarith

end TopologyByExample.CpIntervalPseudocompact

end
end

end _Consolidated_003

-- Source: TbeOp0336/Reduced.lean
section _Consolidated_004

/-!
# A minimal connected restriction of a two-to-one map

As in Heath's reduction to a crisp restriction, minimize the image with
connected full preimage. Confluence then forces injectivity on each
subcontinuum whose image is a proper part of that minimum.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace Topology Metric
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0336

open HoustonAndNadlerContinua

private theorem connected_inter {X ι : Type} [TopologicalSpace X] [CompactSpace X]
    [T2Space X] [Nonempty ι] (V : ι → Set X) (hd : Directed (· ⊇ ·) V)
    (hc : ∀ i, IsClosed (V i)) (hp : ∀ i, IsConnected (V i)) :
    IsConnected (⋂ i, V i) := by
  have hk (i) := (hc i).isCompact
  refine ⟨IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed V
    hd (fun i => (hp i).1) hk hc, ?_⟩
  apply (isPreconnected_iff_subset_of_fully_disjoint_closed (isClosed_iInter hc)).mpr
  intro A B ha hb hcov hdis
  obtain ⟨U, W, hu, hw, hau, hbw, hd'⟩ := normal_separation ha hb hdis
  obtain ⟨i, hi⟩ := exists_subset_nhds_of_isCompact' hd hk hc
    ((hu.union hw).mem_nhdsSet.mpr (hcov.trans (union_subset_union hau hbw)))
  rcases isPreconnected_iff_subset_of_disjoint.mp (hp i).2 U W hu hw hi
    (by rw [hd'.inter_eq, inter_empty]) with h | h
  · left
    intro x hx
    exact (hcov hx).resolve_right fun hB => disjoint_left.mp hd' (h (mem_iInter.mp hx i)) (hbw hB)
  · right
    intro x hx
    exact (hcov hx).resolve_left fun hA => disjoint_left.mp hd' (hau hA) (h (mem_iInter.mp hx i))

variable {X Y : Type} {f : X → Y}

/-- A fiber can be given by naming its two distinct points. -/
theorem pair (h : IsExactlyKToOne 2 f) (z : Y) :
    ∃ x y, x ≠ y ∧ f x = z ∧ f y = z ∧ ∀ u, f u = z → u = x ∨ u = y := by
  obtain ⟨x, y, he, hp⟩ := Set.ncard_eq_two.mp (h z).2
  have eq (u : X) : f u = z ↔ u = x ∨ u = y := by
    simpa only [mem_preimage, mem_singleton_iff, mem_insert_iff] using
      (show u ∈ f ⁻¹' {z} ↔ u ∈ ({x,y} : Set X) from hp ▸ Iff.rfl)
  exact ⟨x, y, he, (eq x).mpr (.inl rfl), (eq y).mpr (.inr rfl), fun u => (eq u).mp⟩

theorem pair_unique (h : IsExactlyKToOne 2 f) {x y z : X} (hne : x ≠ y)
    (hx : f y = f x) (hz : f z = f x) : z = x ∨ z = y := by
  obtain ⟨a, b, _, _, _, hab⟩ := pair h (f x)
  rcases hab x rfl with ha | ha <;> rcases hab y hx with hb | hb <;>
    rcases hab z hz with hc | hc <;> grind

variable [TopologicalSpace X] [TopologicalSpace Y]

/-- The preimage is connected and a duplicate pair in a subcontinuum forces it
to map onto all of K. -/
structure Reduced (f : X → Y) (K : Set Y) : Prop where
  closed : IsClosed K
  conn : IsConnected K
  pre : IsConnected (f ⁻¹' K)
  inj : ∀ H : Set X, IsCompact H → IsPreconnected H → f '' H ⊆ K → f '' H ≠ K → InjOn f H

variable [CompactSpace X] [T2Space X] [CompactSpace Y] [T2Space Y]

/-- A two-to-one map onto a space with nested intersecting subcontinua has a
minimal connected restriction. -/
theorem reduce [ConnectedSpace X] [ConnectedSpace Y] (hn : HasNestedSubcontinua Y)
    (hf : Continuous f) (h : IsExactlyKToOne 2 f) : ∃ K, Reduced f K := by
  let S : Set (Set Y) := {K | IsClosed K ∧ IsConnected K ∧ IsConnected (f ⁻¹' K)}
  have hs : univ ∈ S := ⟨isClosed_univ, isConnected_univ, by
    rw [preimage_univ]; exact isConnected_univ⟩
  have chain (c : Set (Set Y)) (hc : c ⊆ S) (hd : IsChain (· ⊆ ·) c) (hne : c.Nonempty) :
      ∃ K ∈ S, ∀ s ∈ c, K ⊆ s := by
    let := hne.to_subtype
    have dir : Directed (· ⊇ ·) (fun s : c => s.val) :=
      (show IsChain (· ⊇ ·) c from hd.symm).directedOn.directed_val
    have dir' : Directed (· ⊇ ·) (fun s : c => f ⁻¹' s.val) := by
      intro i j
      obtain ⟨k, hki, hkj⟩ := dir i j
      exact ⟨k, preimage_mono hki, preimage_mono hkj⟩
    have cl (s : c) : IsClosed s.val := (hc s.property).1
    refine ⟨⋂ s : c, s.val, ⟨isClosed_iInter cl, connected_inter _ dir cl
      (fun s => (hc s.property).2.1), ?_⟩, fun s hsc =>
        iInter_subset (fun t : c => t.val) ⟨s, hsc⟩⟩
    rw [preimage_iInter]
    exact connected_inter _ dir' (fun s => (cl s).preimage hf)
      (fun s => (hc s.property).2.2)
  obtain ⟨K, _, hk⟩ := zorn_superset_nonempty S chain univ hs
  obtain ⟨ck, hk', pk⟩ := hk.prop
  refine ⟨K, ck, hk', pk, ?_⟩
  intro H ch hh hsub hne x hx y hy he
  by_contra hxy
  apply hne
  apply Subset.antisymm hsub
  apply hk.le_of_le
  · refine ⟨(ch.image hf).isClosed, ⟨⟨_, mem_image_of_mem _ hx⟩, hh.image _ hf.continuousOn⟩,
      ⟨⟨x, mem_image_of_mem _ hx⟩, ?_⟩⟩
    have reach (a : X) (ha : a ∈ f ⁻¹' (f '' H)) :
        ∃ U ⊆ f ⁻¹' (f '' H), a ∈ U ∧ (U ∩ H).Nonempty ∧ IsPreconnected U := by
      have onto : f '' H ⊆ f '' (f ⁻¹' K) := image_mono (image_subset_iff.mp hsub)
      obtain ⟨U, _, _, hu, hau, heq⟩ := TierS.Op0088.lift_through hn hf
        (ck.preimage hf) pk.2 onto (ch.image hf) (hh.image _ hf.continuousOn)
        (hsub ha) ha
      obtain ⟨z, hz, hz'⟩ := (show f x ∈ f '' U from heq.symm ▸ mem_image_of_mem f hx)
      refine ⟨U, image_subset_iff.mp heq.subset, hau, ⟨z, hz, ?_⟩, hu⟩
      rcases pair_unique h hxy he.symm hz' with rfl | rfl <;> assumption
    refine isPreconnected_of_forall_pair fun a ha b hb => ?_
    obtain ⟨U, us, au, um, uc⟩ := reach a ha
    obtain ⟨V, vs, bv, vm, vc⟩ := reach b hb
    have hs' : H ⊆ f ⁻¹' (f '' H) := subset_preimage_image _ _
    exact ⟨(U ∪ H) ∪ V, union_subset (union_subset us hs') vs, .inl (.inl au), .inr bv,
      (uc.union' um hh).union' (vm.imp fun _ h => ⟨.inr h.2, h.1⟩) vc⟩
  · exact hsub

end TopologyByExample.OpenProblems.Solutions.TbeOp0336

end

end _Consolidated_004

-- Source: TbeOp0930.lean
section _Consolidated_005

/-!
# TBE-OP-0930. Embedding hereditarily indecomposable continua in powers of the pseudo-arc

Write an arc-like compact metric target as a limit of intervals with surjective
bonding maps. At each level, the maps to a cube with small fibers form a dense
open subset of the continuous function space. The coordinatewise bonding maps
act on this space with dense range by approximate lifting. A compatible choice
of maps at all levels gives the desired embedding.

This file was written by Codex (OpenAI's AI model) working under the direction
of Deklan Webster.
-/

@[expose] public section

noncomputable section

open Set Function Topology unitInterval
namespace TopologyByExample.OpenProblems.Bellamy

open TopologyByExample.ArcLike TopologyByExample.SequentialInverseLimit
open Opit2Ch18To37 PearlTopologyProceedings2

variable {X : Type*} [MetricSpace X] [CompactSpace X] {n m : ℕ}

private theorem small_fibers_open {Y : Type*} [MetricSpace Y] (ε : ℝ) :
    IsOpen {f : C(X, Y) | HasSmallFibers f ε} := by
  apply Metric.isOpen_iff.mpr
  intro f hf
  obtain ⟨δ, hδ, h⟩ := HasSmallFibers.exists_uniform_control f.continuous hf
  refine ⟨δ / 2, half_pos hδ, ?_⟩
  intro g hg x y he
  have hb := (ContinuousMap.dist_lt_iff (half_pos hδ)).mp (Metric.mem_ball.mp hg)
  apply h
  have hx := hb x
  rw [he, dist_comm] at hx
  exact (dist_triangle _ (g y) _).trans_lt
    ((add_lt_add hx (hb y)).trans_eq (add_halves _))

private def cubeMap (m : ℕ) (b : C(I, I)) : C(Fin m → I, Fin m → I) where
  toFun x i := b (x i)
  continuous_toFun := continuous_pi fun i ↦ b.continuous.comp (continuous_apply i)

private theorem dense_postcomp (hn : HasNestedSubcontinua X) {b : C(I, I)}
    (hb : Surjective b) :
    DenseRange ((cubeMap m b).comp : C(X, Fin m → I) → C(X, Fin m → I)) := by
  have : PathConnectedSpace I := isPathConnected_iff_pathConnectedSpace.mp
    ((convex_Icc (0 : ℝ) 1).isPathConnected (nonempty_Icc.mpr zero_le_one))
  apply Metric.denseRange_iff.mpr
  intro f ε hε
  let F (i : Fin m) : C(X, I) :=
    ⟨fun x ↦ f x i, (continuous_apply i).comp f.continuous⟩
  choose g hg using fun i ↦ approximate_lift hn b hb (F i) hε
  refine ⟨ContinuousMap.pi g, ?_⟩
  rw [dist_comm]
  exact (ContinuousMap.dist_lt_iff hε).mpr fun x ↦
    (dist_pi_lt_iff hε).mpr fun i ↦ hg i x

/-- A compact metric space of dimension at most `n` with nested intersecting
subcontinua embeds in the `m`th power of any arc-like compact metric space
when `m ≥ 2 * n + 1`. -/
theorem embeds_power_of_interval_maps {Y : Type*} [MetricSpace Y] [CompactSpace Y]
    (hY : HasIntervalMaps Y) (hn : HasNestedSubcontinua X)
    (hd : CoveringDimLe n X) (hm : 2 * n + 1 ≤ m) :
    ∃ e : X → (Fin m → Y), IsEmbedding e := by
  obtain ⟨b, hb, ⟨H⟩⟩ := hY.exists_onto_inverse_limit_homeomorph
  let B (j : ℕ) : C(C(X, Fin m → I), C(X, Fin m → I)) :=
    ⟨(cubeMap m (b j)).comp, ContinuousMap.continuous_postcomp _⟩
  let D (j : ℕ) := {f : C(X, Fin m → I) | HasSmallFibers f (1 / (j + 1 : ℝ))}
  have hD (j) : Dense (D j) := by
    apply Metric.dense_iff.mpr
    intro f ε hε
    obtain ⟨g, hg, hgf⟩ :=
      approximate_small_fibers hd hm f (show 0 < 1 / (j + 1 : ℝ) by positivity) hε
    exact ⟨g, hgf, hg⟩
  obtain ⟨f, hf, hbond⟩ := compatible_sequence B D
    (fun j ↦ dense_postcomp hn (hb j)) (fun _ ↦ small_fibers_open _) hD
  let F (i : Fin m) (j : ℕ) : C(X, I) :=
    ⟨fun x ↦ f j x i, (continuous_apply i).comp (f j).continuous⟩
  have hF (i j x) : b j (F i (j + 1) x) = F i j x :=
    congrFun (DFunLike.congr_fun (hbond j) x) i
  let G (i : Fin m) := lift (X := fun _ ↦ I) b (F i) (hF i)
  let e (x : X) (i : Fin m) := H.symm (G i x)
  have he : Continuous e := continuous_pi fun i ↦ H.symm.continuous.comp (G i).continuous
  refine ⟨e, (he.isClosedEmbedding ?_).isEmbedding⟩
  intro x y hxy
  by_contra h
  obtain ⟨j, hj⟩ := exists_nat_one_div_lt (dist_pos.mpr h)
  apply hj.not_ge
  apply le_of_lt
  apply hf j x y
  funext i
  exact congrArg (fun z : Limit (X := fun _ ↦ I) b ↦ z.val j)
    (H.symm.injective (congrFun hxy i))

/-- In particular, any chainable metric continuum can be used in place of
the chosen model of the pseudo-arc. -/
theorem embeds_chainable_power {Y : Type*} [MetricSpace Y]
    (hy : IsChainableContinuum Y) (hi : IsHereditarilyIndecomposable X)
    (hd : CoveringDimLe n X) : ∃ e : X → (Fin (2 * n + 1) → Y), IsEmbedding e := by
  have : CompactSpace Y := hy.1.1.2.1
  refine embeds_power_of_interval_maps ?_ (nested_of_hi hi) hd le_rfl
  intro ε hε
  obtain ⟨f, hf, hs, hm⟩ := hy.2 ε hε
  exact ⟨⟨f, hf⟩, hs, fun x y h ↦ hm _ x y h rfl⟩

/-- Bellamy's Conjecture 6 for the repository's constructed pseudo-arc. -/
theorem bellamy_n_dim_hi : BellamyNDimHiEmbedsTwoNPlusOnePseudoArcs := by
  intro n X _ hx hi hd
  have : TopologicalSpace.MetrizableSpace X := hx.2
  let := TopologicalSpace.metrizableSpaceMetric X
  have : CompactSpace X := hx.1.2.1
  exact embeds_power_of_interval_maps PseudoArcConstruction.arc_like
    (nested_of_hi hi) hd le_rfl

/-- TBE-OP-0506. Bellamy's Conjecture 5 follows by choosing a dimension bound. -/
theorem bellamy_finite_dim_hi : BellamyFiniteDimHiEmbedsFiniteProductPseudoArcs := by
  rintro X _ hx hi ⟨n, hd⟩
  exact ⟨2 * n + 1, bellamy_n_dim_hi n X hx hi hd⟩

/-- TBE-OP-2516. Lewis's Problem 134 supplies the dimension bound explicitly. -/
theorem lewis134 : Lewis134BellamyFiniteDimHiEmbedsFiniteProductPseudoArcs := by
  intro X _ n hx hi hd
  exact ⟨2 * n + 1, bellamy_n_dim_hi n X hx hi hd⟩

/-- TBE-OP-2926. In dimension one the bound in Lewis's Problem 135 is three. -/
theorem lewis135 : Lewis135BellamyCurveHiEmbedsThreePseudoArcs := by
  intro X _ hx hi hd _
  exact bellamy_n_dim_hi 1 X hx hi hd

end TopologyByExample.OpenProblems.Bellamy

end
end

end _Consolidated_005

-- Source: TreeLike/PeriodicPointFree/TopTools.lean
section _Consolidated_006

/-!
# General-topology tools for tree-like continua

This file collects facts about spaces with tree covers (`HasTreeCovers`) used to recognise
tree-like continua.

* `hasTreeCovers_of_separating`: a compact metrizable space has tree covers if it carries a
  sequence of continuous surjections onto Hausdorff spaces with tree covers, each factoring
  through the next, which together separate points. A single map far enough along the sequence
  has all its fibres inside members of a given open cover, and a tree cover of its target pulls
  back.
* `connectedSpace_of_hasTreeRefinements`: a nonempty space with tree refinements is connected.
* `hasTreeCovers_of_isClosed`: a closed connected subset of a space with tree covers has tree
  covers.
* `image_iInter_range_iterate`, `isClosed_iInter_range_iterate`,
  `isConnected_iInter_range_iterate`: for a self-map `f` of a compact Hausdorff space, the
  intersection of the ranges of the iterates of `f` is closed, is mapped onto itself by `f`, and
  is connected when the space is.
* `isTreeLikeContinuum_of_hasTreeCovers`: a nontrivial compact metrizable Hausdorff space with
  tree covers is a tree-like continuum in the sense of the catalogue.
* `not_all_three_of_ppf`: a self-map without periodic points of a tree-like continuum, restricted
  to the intersection of the ranges of its iterates, becomes a surjection without periodic points
  of a tree-like continuum, so it settles negatively the three catalogue forms of the
  periodic-point question for tree-like continua.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.TreeLike.PeriodicPointFree

/-! ### Connectedness -/

section Connected

variable {X : Type*} [TopologicalSpace X]

/-- A nonempty space with tree covers is connected. -/
theorem connectedSpace_of_hasTreeCovers [Nonempty X] (h : HasTreeCovers X) : ConnectedSpace X := by
  refine connectedSpace_iff_clopen.mpr ⟨‹_›, fun s hs ↦ ?_⟩
  have hWo : ∀ i, IsOpen (![s, sᶜ] i) := by
    intro i
    fin_cases i
    · exact hs.isOpen
    · exact hs.isClosed.isOpen_compl
  have hWc : ⋃ i, ![s, sᶜ] i = univ := by
    refine eq_univ_of_forall fun x ↦ mem_iUnion.mpr ?_
    by_cases hx : x ∈ s
    · exact ⟨0, hx⟩
    · exact ⟨1, hx⟩
  obtain ⟨ι, _, G, U, hT, hR⟩ := h 2 ![s, sᶜ] hWo hWc
  have hside : ∀ j, U j ⊆ s ∨ U j ⊆ sᶜ := by
    intro j
    obtain ⟨i, hi⟩ := hR j
    fin_cases i
    · exact Or.inl hi
    · exact Or.inr hi
  have hadj : ∀ a b, G.Adj a b → U a ⊆ s → U b ⊆ s := by
    intro a b hab ha
    obtain ⟨x, hxa, hxb⟩ := (hT.adj_iff a b hab.ne).mp hab
    rcases hside b with hb | hb
    · exact hb
    · exact absurd (ha hxa) (hb hxb)
  have hreach : ∀ a b (_ : G.Walk a b), U a ⊆ s → U b ⊆ s := by
    intro a b w
    induction w with
    | nil => exact id
    | cons h _ ih => exact fun ha ↦ ih (hadj _ _ h ha)
  have : Nonempty ι := hT.isTree.connected.nonempty
  obtain ⟨j₀⟩ := this
  rcases hside j₀ with h₀ | h₀
  · right
    refine eq_univ_of_univ_subset ?_
    rw [← hT.iUnion_eq]
    refine iUnion_subset fun j ↦ ?_
    obtain ⟨w⟩ := hT.isTree.connected.preconnected j₀ j
    exact hreach _ _ w h₀
  · left
    refine eq_empty_of_forall_notMem fun x hx ↦ ?_
    have hx' : x ∈ ⋃ j, U j := by rw [hT.iUnion_eq]; trivial
    obtain ⟨j, hj⟩ := mem_iUnion.mp hx'
    rcases hside j with hjs | hjs
    · obtain ⟨w⟩ := hT.isTree.connected.preconnected j j₀
      obtain ⟨y, hy⟩ := hT.nonempty j₀
      exact h₀ hy (hreach _ _ w hjs hy)
    · exact hjs hj hx

/-- A nonempty space with tree refinements is connected. -/
theorem connectedSpace_of_hasTreeRefinements [Nonempty X] (h : HasTreeRefinements X) :
    ConnectedSpace X :=
  connectedSpace_of_hasTreeCovers (hasTreeCovers_of_hasTreeRefinements h)

end Connected

/-- A nontrivial compact metrizable Hausdorff space with tree covers is a tree-like continuum in
the sense of the catalogue. -/
theorem isTreeLikeContinuum_of_hasTreeCovers {X : Type} [TopologicalSpace X] [CompactSpace X]
    [T2Space X] [MetrizableSpace X] [Nontrivial X] (h : HasTreeCovers X) :
    TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp.IsTreeLikeContinuum X :=
  have hr := hasTreeRefinements_of_treeCovers h
  ⟨⟨⟨inferInstance, inferInstance, connectedSpace_of_hasTreeRefinements hr, inferInstance⟩,
    inferInstance⟩, hr⟩

/-! ### The eventual image of a self-map -/

section Iterate

variable {X : Type*}

/-- The range of `f^[k + 1]` lies in the range of `f^[k]`. -/
theorem range_iterate_succ_subset (f : X → X) (k : ℕ) :
    Set.range (f^[k + 1]) ⊆ Set.range (f^[k]) := by
  rw [Function.iterate_succ]
  exact range_comp_subset_range _ _

/-- The ranges of the iterates of a self-map decrease. -/
theorem antitone_range_iterate (f : X → X) : Antitone fun k ↦ Set.range (f^[k]) :=
  antitone_nat_of_succ_le (range_iterate_succ_subset f)

/-- `f` maps the range of `f^[k]` onto the range of `f^[k + 1]`. -/
theorem image_range_iterate (f : X → X) (k : ℕ) :
    f '' Set.range (f^[k]) = Set.range (f^[k + 1]) := by
  rw [Function.iterate_succ', range_comp]

variable [TopologicalSpace X]

/-- In a compact Hausdorff space, the intersection of the ranges of the iterates of a continuous
self-map is closed. -/
theorem isClosed_iInter_range_iterate [CompactSpace X] [T2Space X] (f : C(X, X)) :
    IsClosed (⋂ k, Set.range (f^[k])) :=
  isClosed_iInter fun k ↦ (isCompact_range (f.continuous.iterate k)).isClosed

/-- In a compact Hausdorff space, a continuous self-map maps the intersection of the ranges of
its iterates onto itself. -/
theorem image_iInter_range_iterate [CompactSpace X] [T2Space X] (f : C(X, X)) :
    f '' (⋂ k, Set.range (f^[k])) = ⋂ k, Set.range (f^[k]) := by
  apply Subset.antisymm
  · refine (image_iInter_subset _ _).trans fun y hy ↦ mem_iInter.mpr fun k ↦ ?_
    have hk := mem_iInter.mp hy k
    rw [image_range_iterate] at hk
    exact range_iterate_succ_subset f k hk
  · intro y hy
    have hcl : ∀ k, IsClosed (f ⁻¹' {y} ∩ Set.range (f^[k])) := fun k ↦
      (isClosed_singleton.preimage f.continuous).inter
        (isCompact_range (f.continuous.iterate k)).isClosed
    have hne : ∀ k, (f ⁻¹' {y} ∩ Set.range (f^[k])).Nonempty := by
      intro k
      obtain ⟨x, hx, hfx⟩ : y ∈ f '' Set.range (f^[k]) := by
        rw [image_range_iterate]
        exact mem_iInter.mp hy (k + 1)
      exact ⟨x, hfx, hx⟩
    obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
      (fun k ↦ f ⁻¹' {y} ∩ Set.range (f^[k]))
      (fun k ↦ inter_subset_inter_right _ (range_iterate_succ_subset f k))
      hne (hcl 0).isCompact hcl
    exact ⟨x, mem_iInter.mpr fun k ↦ (mem_iInter.mp hx k).2, (mem_iInter.mp hx 0).1⟩

/-- In a compact connected Hausdorff space, the intersection of the ranges of the iterates of a
continuous self-map is connected. -/
theorem isConnected_iInter_range_iterate [CompactSpace X] [T2Space X] [ConnectedSpace X]
    (f : C(X, X)) : IsConnected (⋂ k, Set.range (f^[k])) :=
  CompactLimits.isConnected_iInter _ (antitone_range_iterate f)
    (fun k ↦ isCompact_range (f.continuous.iterate k))
    (fun k ↦ (isCompact_range (f.continuous.iterate k)).isClosed)
    (fun k ↦ isConnected_range (f.continuous.iterate k))

end Iterate

/-! ### Separating sequences of maps -/

/-- A compact metrizable space has tree covers if it carries a sequence of continuous surjections
`σ k` onto Hausdorff spaces with tree covers such that `σ (k + 1)` determines `σ k` and the maps
together separate points: some `σ k` has every fibre inside a member of a given finite open
cover, and a tree cover of its target refining the images of that cover pulls back. -/
theorem hasTreeCovers_of_separating {X : Type*} [TopologicalSpace X] [CompactSpace X]
    [MetrizableSpace X] {T : ℕ → Type*} [∀ k, TopologicalSpace (T k)] [∀ k, T2Space (T k)]
    (σ : ∀ k, C(X, T k)) (hsurj : ∀ k, Function.Surjective (σ k))
    (hmono : ∀ k x x', σ (k + 1) x = σ (k + 1) x' → σ k x = σ k x')
    (hsep : ∀ x x', x ≠ x' → ∃ k, σ k x ≠ σ k x')
    (htree : ∀ k, HasTreeCovers (T k)) : HasTreeCovers X := by
  let := TopologicalSpace.metrizableSpaceMetric X
  intro n W hWo hWc
  obtain ⟨δ, hδ, hball⟩ := lebesgue_number_lemma_of_metric isCompact_univ hWo (by rw [hWc])
  let F : ℕ → Set (X × X) := fun k ↦ {p | σ k p.1 = σ k p.2}
  have hFmono : Antitone F := antitone_nat_of_succ_le fun k p hp ↦ hmono k p.1 p.2 hp
  have hFcl : ∀ k, IsClosed (F k) := fun k ↦
    isClosed_eq ((σ k).continuous.comp continuous_fst) ((σ k).continuous.comp continuous_snd)
  have hO : IsOpen {p : X × X | dist p.1 p.2 < δ} :=
    isOpen_lt (continuous_fst.dist continuous_snd) continuous_const
  have hsub : (⋂ k, F k) ⊆ {p : X × X | dist p.1 p.2 < δ} := by
    intro p hp
    by_cases he : p.1 = p.2
    · simp only [mem_ofPred_eq, he, dist_self, hδ]
    · obtain ⟨k, hk⟩ := hsep _ _ he
      exact absurd (mem_iInter.mp hp k) hk
  obtain ⟨k, hk⟩ := exists_subset_nhds_of_isCompact' hFmono.directed_ge
    (fun k ↦ (hFcl k).isCompact) hFcl (hO.mem_nhdsSet.mpr hsub)
  have hfib : ∀ x, ∃ i, ∀ x', σ k x' = σ k x → x' ∈ W i := by
    intro x
    obtain ⟨i, hi⟩ := hball x (mem_univ x)
    exact ⟨i, fun x' hx' ↦ hi (hk (show (x', x) ∈ F k from hx'))⟩
  let V : Fin n → Set (T k) := fun i ↦ (σ k '' (W i)ᶜ)ᶜ
  have hVo : ∀ i, IsOpen (V i) := fun i ↦
    ((σ k).continuous.isClosedMap _ (hWo i).isClosed_compl).isOpen_compl
  have hVc : ⋃ i, V i = univ := by
    refine eq_univ_of_forall fun t ↦ ?_
    obtain ⟨x, rfl⟩ := hsurj k t
    obtain ⟨i, hi⟩ := hfib x
    refine mem_iUnion.mpr ⟨i, ?_⟩
    rintro ⟨x', hx', he⟩
    exact hx' (hi x' he)
  obtain ⟨ι, hι, G, U, hT, hR⟩ := htree k n V hVo hVc
  refine ⟨ι, hι, G, fun j ↦ σ k ⁻¹' U j, hT.preimage (σ k).continuous (hsurj k), fun j ↦ ?_⟩
  obtain ⟨i, hi⟩ := hR j
  refine ⟨i, fun x hx ↦ ?_⟩
  by_contra hxW
  exact hi hx ⟨x, hxW, rfl⟩

/-! ### Closed connected subsets -/

/-- A closed connected subset of a space with tree covers has tree covers: extend an open cover of
the subset by the complement, refine it by a tree cover, and keep the traces of the members that
meet the subset. The new nerve is a subgraph of the old tree, and it is connected because the
subset is. -/
theorem hasTreeCovers_of_isClosed {X : Type*} [TopologicalSpace X] (h : HasTreeCovers X)
    {C : Set X} (hC : IsClosed C) (hconn : IsConnected C) : HasTreeCovers C := by
  classical
  intro n W hWo hWc
  choose O hOo hOW using fun i ↦ isOpen_induced_iff.mp (hWo i)
  let W' : Fin (n + 1) → Set X := Fin.cons Cᶜ O
  have hW'o : ∀ i, IsOpen (W' i) := by
    intro i
    induction i using Fin.cases with
    | zero => simpa only [Fin.cons_zero, isOpen_compl_iff, W'] using hC.isOpen_compl
    | succ i => simpa only [Fin.cons_succ, W'] using hOo i
  have hW'c : ⋃ i, W' i = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : x ∈ C
    · have hxW : (⟨x, hx⟩ : C) ∈ ⋃ i, W i := hWc ▸ mem_univ _
      obtain ⟨i, hi⟩ := mem_iUnion.mp hxW
      rw [← hOW i] at hi
      exact mem_iUnion.mpr ⟨i.succ, by simpa [W'] using hi⟩
    · exact mem_iUnion.mpr ⟨0, by simpa [W'] using hx⟩
  obtain ⟨ι, hι, G, U, hT, hR⟩ := h (n + 1) W' hW'o hW'c
  let κ : Type := {j : ι // (U j ∩ C).Nonempty}
  let U' : κ → Set C := fun j ↦ Subtype.val ⁻¹' U j.val
  have hU'o : ∀ j, IsOpen (U' j) := fun j ↦ (hT.isOpen j.val).preimage continuous_subtypeVal
  have hU'ne : ∀ j, (U' j).Nonempty := fun j ↦
    let ⟨x, hxU, hxC⟩ := j.property
    ⟨⟨x, hxC⟩, hxU⟩
  have hcov : ∀ x : C, ∃ j : κ, x ∈ U' j := fun x ↦
    have hx : x.val ∈ ⋃ i, U i := hT.iUnion_eq ▸ mem_univ _
    let ⟨j, hj⟩ := mem_iUnion.mp hx
    ⟨⟨j, x.val, hj, x.property⟩, hj⟩
  have hsub : nerveGraph U' ≤ G.comap (Function.Embedding.subtype _) := by
    rintro a b ⟨hab, x, hxa, hxb⟩
    exact (hT.adj_iff a.val b.val fun he ↦ hab (Subtype.ext he)).mpr ⟨x.val, hxa, hxb⟩
  have hconnG : (nerveGraph U').Connected := by
    have : ConnectedSpace C := isConnected_iff_connectedSpace.mp hconn
    obtain ⟨x₀, hx₀⟩ := hconn.nonempty
    obtain ⟨j₀, -⟩ := hcov ⟨x₀, hx₀⟩
    have : Nonempty κ := ⟨j₀⟩
    let A : Set C := ⋃ j ∈ {j | (nerveGraph U').Reachable j₀ j}, U' j
    have hstep : ∀ a b (y : C), (nerveGraph U').Reachable j₀ a → y ∈ U' a → y ∈ U' b →
        (nerveGraph U').Reachable j₀ b := by
      intro a b y ha hya hyb
      by_cases hab : a = b
      · exact hab ▸ ha
      · exact ha.trans (SimpleGraph.Adj.reachable ⟨hab, y, hya, hyb⟩)
    have hAo : IsOpen A := isOpen_biUnion fun j _ ↦ hU'o j
    have hAc : IsOpen Aᶜ := by
      refine isOpen_iff_forall_mem_open.mpr fun y hy ↦ ?_
      obtain ⟨b, hb⟩ := hcov y
      refine ⟨U' b, fun z hz hzA ↦ ?_, hU'o b, hb⟩
      obtain ⟨a, ha, hza⟩ := mem_iUnion₂.mp hzA
      exact hy (mem_iUnion₂.mpr ⟨b, hstep a b z ha hza hz, hb⟩)
    have hA : A = univ := by
      rcases isClopen_iff.mp ⟨isOpen_compl_iff.mp hAc, hAo⟩ with hA | hA
      · obtain ⟨x, hx⟩ := hU'ne j₀
        have hxA : x ∈ A := mem_iUnion₂.mpr ⟨j₀, SimpleGraph.Reachable.refl _, hx⟩
        rw [hA] at hxA
        exact hxA.elim
      · exact hA
    have hall : ∀ b, (nerveGraph U').Reachable j₀ b := fun b ↦ by
      obtain ⟨y, hy⟩ := hU'ne b
      have hyA : y ∈ A := hA ▸ mem_univ y
      obtain ⟨a, ha, hya⟩ := mem_iUnion₂.mp hyA
      exact hstep a b y ha hya hy
    exact SimpleGraph.Connected.mk fun a b ↦ (hall a).symm.trans (hall b)
  refine ⟨κ, inferInstance, nerveGraph U', U',
    ⟨⟨hconnG, (hT.isTree.isAcyclic.of_comap _).anti hsub⟩, hU'o, hU'ne, ?_,
      fun i j hij ↦ ⟨fun h ↦ h.2, fun h ↦ ⟨hij, h⟩⟩, ?_⟩, ?_⟩
  · exact eq_univ_of_forall fun x ↦ mem_iUnion.mpr (hcov x)
  · intro a b c hab hbc hac
    have h3 := hT.inter_inter_eq_empty a.val b.val c.val (fun he ↦ hab (Subtype.ext he))
      (fun he ↦ hbc (Subtype.ext he)) (fun he ↦ hac (Subtype.ext he))
    simp only [U', ← preimage_inter, h3, preimage_empty]
  · intro j
    obtain ⟨i, hi⟩ := hR j.val
    induction i using Fin.cases with
    | zero =>
      obtain ⟨x, hxU, hxC⟩ := j.property
      exact absurd hxC (by simpa [W'] using hi hxU)
    | succ i =>
      refine ⟨i, ?_⟩
      rw [← hOW i]
      exact preimage_mono (by simpa [W'] using hi)

/-! ### Periodic-point-free self-maps -/

open TopologyByExample.OpenProblems in
/-- A continuous self-map without periodic points of a tree-like continuum gives negative answers
to the three catalogue forms of the periodic-point question for tree-like continua. The
intersection `C` of the ranges of the iterates of `f` is a closed connected subset onto which `f`
maps, so `C` is a tree-like continuum (it has two points because `f` has no fixed point) and `f`
restricts to a surjection of `C` without periodic points. -/
theorem not_all_three_of_ppf {X : Type} [TopologicalSpace X]
    (hX : Opit1GeneralContinuaAlgCp.IsTreeLikeContinuum X) (f : C(X, X))
    (hf : ∀ n, 0 < n → ∀ x, f^[n] x ≠ x) :
    ¬ PearlTopologyProceedings2.Lewis35EdwardsTreeLikeHomeoHasPeriodicPoint ∧
      ¬ PearlTopologyProceedings2.Lewis35EdwardsTreeLikeSelfMapHasPeriodicPoint ∧
      ¬ Opit1GeneralContinuaAlgCp.CookIngramLelekTreeLikePeriodicPoint := by
  obtain ⟨⟨⟨_, hc, hconn, ht2⟩, hm⟩, htr⟩ := hX
  have htc : HasTreeCovers X := hasTreeCovers_of_hasTreeRefinements htr
  have hCcl := isClosed_iInter_range_iterate f
  have hCconn := isConnected_iInter_range_iterate f
  have himg := image_iInter_range_iterate f
  set C := ⋂ k, Set.range ((⇑f)^[k])
  have : CompactSpace C := isCompact_iff_compactSpace.mp hCcl.isCompact
  have hmaps : MapsTo f C C := fun x hx ↦ himg ▸ mem_image_of_mem f hx
  let g : C(C, C) := ⟨fun x ↦ ⟨f x, hmaps x.property⟩,
    (f.continuous.comp continuous_subtypeVal).subtype_mk _⟩
  have hg_iter : ∀ n (x : C), ((⇑g)^[n] x).val = (⇑f)^[n] x.val := by
    intro n
    induction n with
    | zero => intro x; rfl
    | succ n ih =>
      intro x
      rw [Function.iterate_succ_apply', Function.iterate_succ_apply', ← ih]
      rfl
  have hgs : Function.Surjective g := by
    rintro ⟨y, hy⟩
    rw [← himg] at hy
    obtain ⟨x, hx, rfl⟩ := hy
    exact ⟨⟨x, hx⟩, rfl⟩
  have : Nontrivial C := by
    obtain ⟨x, hx⟩ := hCconn.nonempty
    refine ⟨⟨⟨x, hx⟩, g ⟨x, hx⟩, fun h ↦ hf 1 one_pos x ?_⟩⟩
    exact (congrArg Subtype.val h).symm
  exact PeriodicPoint.not_all_three_of_surjective_ppf ⟨C, inferInstance, g,
    isTreeLikeContinuum_of_hasTreeCovers (hasTreeCovers_of_isClosed htc hCcl hCconn),
    g.continuous, hgs, fun n hn x hx ↦ hf n hn x.val (by rw [← hg_iter, hx])⟩

end TopologyByExample.TreeLike.PeriodicPointFree

end

end _Consolidated_006
