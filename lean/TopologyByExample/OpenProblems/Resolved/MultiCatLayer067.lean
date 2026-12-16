/-
Copyright (c) 2026 Deklan Webster, Lucas Wiman, David R. MacIver,
  Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, Lucas Wiman, David R. MacIver, Evgenii Pavlov
-/
module

public import Mathlib.GroupTheory.Abelianization.Defs
public import Mathlib.GroupTheory.FreeGroup.Basic
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
public import TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions
public import TopologyByExample.OpenProblems.CompactaAndHomogeneity
public import TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces
public import TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin
public import TopologyByExample.OpenProblems.Opit2Ch38To55
import TopologyByExample.OpenProblems.Resolved.CardinalInvariantsAndPartitions
import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp1242
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer060
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer063
public import TopologyByExample.OpenProblems.Resolved.MultiCatLayer066
import TopologyByExample.OpenProblems.Resolved.TkachukCpOpenProblemsPart02
public import TopologyByExample.OpenProblems.Resolved.TopologicalGroups
public import TopologyByExample.Theorems.Consolidated.GeneralLayer024
import TopologyByExample.Theorems.Networks

/-!
# `TopologyByExample.OpenProblems.Resolved.MultiCatLayer067`

DAG-level domain-clustered bundle of 10 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp0179.lean
section _Consolidated_001

/-!
# Countable spread of the square does not imply a countable network

The cosmic form of Todorčević's Conjecture (M) asks whether every regular `T₁` space whose
square has no uncountable discrete subspace has a countable network. A space with a countable
network is hereditarily separable and hereditarily Lindelöf, so this form implies the original
Conjecture (M), which asks only for those two properties. The original conjecture fails in ZFC.
Assaf Shani's *On Moore's partition* (2016), Theorems 13–14 and Corollary 15, gives a two-column
coloring of the first uncountable ordinal; Shani records an earlier announcement by Yinhe Peng and
Liuzhen Wu. Marking the diagonal of each color profile of this coloring gives a regular
nonseparable `T₁` space whose square has countable spread. That space is constructed and verified
in `TopologyByExample.OpenProblems.Solutions.TbeOp0018`, and we deduce from it that the cosmic
form fails as well. The same space refutes the version of the question asked by Gruenhage and Moore,
whose hypothesis is stated with discrete subsets instead of the spread.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0179

open Cardinal
open TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions
open TopologyByExample.OpenProblems.CompactaAndHomogeneity

/-- A cosmic space is hereditarily separable. -/
theorem hereditarilySeparableSpace_of_isCosmicSpace {X : Type*} [TopologicalSpace X]
    (h : IsCosmicSpace X) : HereditarilySeparableSpace X := by
  obtain ⟨-, -, 𝒩, h𝒩c, h𝒩⟩ := h
  have : CountableNetwork X := ⟨𝒩, h𝒩c, fun x U hU hx ↦ h𝒩 U hU x hx⟩
  exact CountableNetwork.hereditarilySeparable

/-- The cosmic form of Conjecture (M) implies the original form: a cosmic space is hereditarily
separable and hereditarily Lindelöf. -/
theorem squareCountableSpread_of_cosmic (h : TodorcevicConjectureMCosmic) :
    TodorcevicConjectureMSquareCountableSpread := fun X _ hr ht hs ↦
  have hc : IsCosmicSpace X := h X hr ht hs
  ⟨hereditarilySeparableSpace_of_isCosmicSpace hc,
    TbeOp1242.hereditarilyLindelofSpace_of_isCosmicSpace hc⟩

/-- Countable spread of the square of a regular `T₁` space does not imply that the space is
cosmic. -/
theorem disproved : ¬ TodorcevicConjectureMCosmic := fun h ↦
  TbeOp0018.disproved (squareCountableSpread_of_cosmic h)

/-- In a space of countable spread every discrete subset is countable. -/
theorem countable_of_isDiscrete {Y : Type} [TopologicalSpace Y] (hs : topSpread Y ≤ ℵ₀)
    {D : Set Y} (hD : IsDiscrete D) : D.Countable :=
  Set.countable_coe_iff.mp (mk_le_aleph0_iff.mp ((TbeOp0442.le_spread D hD).trans hs))

/-- The question of Gruenhage and Moore, stated with discrete subsets of the square, implies the
cosmic form of Conjecture (M), stated with the spread of the square. -/
theorem cosmic_of_squareNoUncountableDiscrete
    (h : GruenhageMooreSquareNoUncountableDiscreteCosmic) : TodorcevicConjectureMCosmic :=
  fun X _ hr ht hs ↦ h X hr ht fun _ hD ↦ countable_of_isDiscrete hs hD

/-- A regular `T₁` space whose square has no uncountable discrete subspace need not be cosmic. -/
theorem disproved_squareNoUncountableDiscrete :
    ¬ GruenhageMooreSquareNoUncountableDiscreteCosmic := fun h ↦
  disproved (cosmic_of_squareNoUncountableDiscrete h)

end TopologyByExample.OpenProblems.Solutions.TbeOp0179

end

end _Consolidated_001

-- Source: TbeOp0432.lean
section _Consolidated_002

/-!
# TBE-OP-0432: no Lindelöf `C_p(X)` contains a closed Sorgenfrey line

We prove `disproved : ¬ SorgenfreyLineClosedInLindelofCp`. Under pointwise addition `C_p(X)` is a
Hausdorff topological group, so a closed copy of the Sorgenfrey line in a Lindelöf `C_p(X)` would
contradict `TbeOp0688.disproved` (the Sorgenfrey line is not a closed subspace of any Lindelöf
topological group). No published source recording this answer was found.

The argument and the Lean proof were written by OpenAI's Codex (GPT-6.2 Astra) and checked by
Claude agents and by Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

public noncomputable section

open Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0432

/-- A closed embedding of the Sorgenfrey line into a Lindelöf `C_p(X)` would be a closed embedding
into a Lindelöf Hausdorff topological group (the additive group of `C_p(X)`). -/
theorem group_obstruction
    (noGroup : ¬ TopologicalGroups.ComfortSorgenfreyLineClosedInLindelofGroup) :
    ¬ CpTheoryAndFunctionSpaces.SorgenfreyLineClosedInLindelofCp := by
  rintro ⟨X, t, f, -, hL, hf⟩
  let A : AddSubgroup (X → ℝ) :=
    { carrier := {g | Continuous g}
      zero_mem' := continuous_const
      add_mem' := fun hx hy => hx.add hy
      neg_mem' := fun hx => hx.neg }
  let G := Multiplicative A
  have hL' : LindelofSpace G := hL
  have ht : IsTopologicalGroup G :=
    { continuous_mul := (continuous_add : Continuous fun p : A × A => p.1 + p.2)
      continuous_inv := (continuous_neg : Continuous fun x : A => -x) }
  have hT : T2Space G := inferInstanceAs (T2Space A)
  exact noGroup ⟨G, inferInstance, inferInstance, ht, hT, hL', f, hf⟩

/-- No Tychonoff space `X` has a Lindelöf `C_p(X)` containing a closed copy of the Sorgenfrey
line. -/
theorem disproved :
    ¬ CpTheoryAndFunctionSpaces.SorgenfreyLineClosedInLindelofCp :=
  group_obstruction TbeOp0688.disproved

end TopologyByExample.OpenProblems.Solutions.TbeOp0432

end

end _Consolidated_002

-- Source: TbeOp0433.lean
section _Consolidated_003

/-!
# TBE-OP-0433: no Lindelöf topological vector space contains a closed Sorgenfrey line

We prove `disproved : ¬ SorgenfreyLineClosedInLindelofTvs`. The additive group of a Hausdorff real
topological vector space is a Hausdorff topological group, so this is a corollary of
`TbeOp0688.disproved` (the Sorgenfrey line is not a closed subspace of any Lindelöf topological
group). No published source recording this answer was found.

The argument for TBE-OP-0688 and its Lean proof were written by OpenAI's Codex (GPT-6.2 Astra);
this reduction was written by Claude (Anthropic's AI model). Both were checked by Claude agents
and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public noncomputable section

open Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0433

/-- A closed embedding of the Sorgenfrey line into a Lindelöf Hausdorff real topological vector
space would be a closed embedding into a Lindelöf Hausdorff topological group (its additive
group). -/
theorem group_obstruction
    (noGroup : ¬ TopologicalGroups.ComfortSorgenfreyLineClosedInLindelofGroup) :
    ¬ Opit1MobiOrderedCpMauldin.SorgenfreyLineClosedInLindelofTvs := by
  rintro ⟨E, g, m, t, f, hE, hL, hf⟩
  let G := Multiplicative E
  have ht : IsTopologicalGroup G :=
    { continuous_mul := hE.2.1
      continuous_inv := hE.2.2.1 }
  exact noGroup ⟨G, inferInstance, inferInstance, ht, hE.1, hL, f, hf⟩

/-- No Lindelöf Hausdorff real topological vector space contains a closed copy of the Sorgenfrey
line. -/
theorem disproved :
    ¬ Opit1MobiOrderedCpMauldin.SorgenfreyLineClosedInLindelofTvs :=
  group_obstruction TbeOp0688.disproved

end TopologyByExample.OpenProblems.Solutions.TbeOp0433

end

end _Consolidated_003

-- Source: TbeOp0460.lean
section _Consolidated_004

/-!
# Resolution of `TBE-OP-0460`

Refutes `ArhangelskiiUniversalSeparableMetricGroupDimN` (OPIT II, Ch. 41, Question 7, `τ = ω`,
non-abelian) at `n = 1` in ZFC: any Hausdorff topological group `G` admitting topological group
embeddings of both `Multiplicative ℝ` and `Circle` contains a closed copy of the square `[0, 1]²`
via `(s, t) ↦ φ (ofAdd s) * ψ (exp (π t))` (no commutativity of `G` is required), contradicting
`CoveringDimLe 1 G` via Brouwer's dimension theorem (`TbeOp0478`).

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology Real TopologicalSpace
open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.TbeOp0478

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0460

/-- If the real line and the circle embed as topological subgroups of a (not necessarily abelian)
Hausdorff topological group `G`, then the square `[0, 1]²` has a closed embedding into `G`. -/
theorem exists_isClosedEmbedding_square_nonabelian {G : Type*} [Group G] [TopologicalSpace G]
    [IsTopologicalGroup G] [T2Space G] (φ : Multiplicative ℝ →* G) (hφ : IsEmbedding φ)
    (ψ : Circle →* G) (hψ : IsEmbedding ψ) :
    ∃ f : (Fin 2 → unitInterval) → G, IsClosedEmbedding f := by
  let f : (Fin 2 → unitInterval) → G := fun x ↦
    φ (Multiplicative.ofAdd (x 0 : ℝ)) * ψ (Circle.exp (π * (x 1 : ℝ)))
  have hf : Continuous f := by
    refine (hφ.continuous.comp ?_).mul (hψ.continuous.comp ?_)
    · exact continuous_ofAdd.comp (continuous_subtypeVal.comp (continuous_apply 0))
    · exact Circle.exp.continuous.comp
        (continuous_const.mul (continuous_subtypeVal.comp (continuous_apply 1)))
  refine ⟨f, hf.isClosedEmbedding fun x y hxy ↦ ?_⟩
  have hφψ : φ ((Multiplicative.ofAdd (y 0 : ℝ))⁻¹ * Multiplicative.ofAdd (x 0 : ℝ)) =
      ψ (Circle.exp (π * (y 1 : ℝ)) * (Circle.exp (π * (x 1 : ℝ)))⁻¹) := by
    dsimp only [f] at hxy
    rw [map_mul, map_inv, map_mul, map_inv]
    calc (φ (Multiplicative.ofAdd (y 0 : ℝ)))⁻¹ * φ (Multiplicative.ofAdd (x 0 : ℝ))
        = (φ (Multiplicative.ofAdd (y 0 : ℝ)))⁻¹ *
            (φ (Multiplicative.ofAdd (x 0 : ℝ)) * ψ (Circle.exp (π * (x 1 : ℝ)))) *
            (ψ (Circle.exp (π * (x 1 : ℝ))))⁻¹ := by group
      _ = (φ (Multiplicative.ofAdd (y 0 : ℝ)))⁻¹ *
            (φ (Multiplicative.ofAdd (y 0 : ℝ)) * ψ (Circle.exp (π * (y 1 : ℝ)))) *
            (ψ (Circle.exp (π * (x 1 : ℝ))))⁻¹ := by rw [hxy]
      _ = ψ (Circle.exp (π * (y 1 : ℝ))) * (ψ (Circle.exp (π * (x 1 : ℝ))))⁻¹ := by group
  have h0 := eq_one_of_mem_range φ hφ ψ hψ.continuous ⟨_, hφψ.symm⟩
  have h0_eq : Multiplicative.ofAdd (x 0 : ℝ) = Multiplicative.ofAdd (y 0 : ℝ) :=
    (inv_mul_eq_one.1 h0).symm
  have h0' : x 0 = y 0 := Subtype.ext (Multiplicative.ofAdd.injective h0_eq)
  rw [h0, map_one, eq_comm, map_mul, map_inv, mul_inv_eq_one] at hφψ
  have h1 := Circle.exp_injOn_Icc (a := 0) (b := π) (by linarith [pi_pos])
    ⟨mul_nonneg pi_pos.le (x 1).property.1, mul_le_of_le_one_right pi_pos.le (x 1).property.2⟩
    ⟨mul_nonneg pi_pos.le (y 1).property.1, mul_le_of_le_one_right pi_pos.le (y 1).property.2⟩
    (hψ.injective hφψ.symm)
  have h1' : x 1 = y 1 := Subtype.ext (mul_left_cancel₀ pi_pos.ne' h1)
  funext i
  fin_cases i
  · exact h0'
  · exact h1'

/-- Refutation of `TBE-OP-0460`: there is no universal 1-dimensional separable metrizable
Hausdorff topological group. -/
theorem not_arhangelskiiUniversalSeparableMetricGroupDimN :
    ¬ Opit2Ch38To55.ArhangelskiiUniversalSeparableMetricGroupDimN := by
  intro h
  obtain ⟨H, _, _, _, _, _, _, hdim, huniv⟩ := h 1
  have : T2Space (Multiplicative ℝ) := inferInstanceAs (T2Space ℝ)
  have : SeparableSpace (Multiplicative ℝ) := inferInstanceAs (SeparableSpace ℝ)
  have : MetrizableSpace (Multiplicative ℝ) := inferInstanceAs (MetrizableSpace ℝ)
  obtain ⟨φ, hφ⟩ := huniv (Multiplicative ℝ) inferInstance inferInstance inferInstance
    inferInstance realLine_coveringDimLe_one
  obtain ⟨ψ, hψ⟩ := huniv Circle inferInstance inferInstance inferInstance inferInstance
    circle_coveringDimLe_one
  obtain ⟨f, hf⟩ := exists_isClosedEmbedding_square_nonabelian φ hφ ψ hψ
  exact not_coveringDimLe_one_of_isClosedEmbedding hf hdim

end TopologyByExample.OpenProblems.Solutions.TbeOp0460

end

end _Consolidated_004

-- Source: TbeOp0502/Folding.lean
section _Consolidated_005

/-!
# Folding the real line through a crooked walk

We fold the parameter periodically into the unit interval, then traverse a
symmetric crooked walk. A short interval contains a subinterval on which the
fold is isometric. A second restriction gives a full-speed piece in the walk.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section
noncomputable section

open Set Metric TopologyByExample.PseudoArcChains

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0502.Bend

theorem fold_bound (t : ℝ) : saw 0 t ∈ Icc (0 : ℝ) 1 := by
  simpa only [width_zero] using saw_mem 0 t

theorem period (k : ℤ) (t : ℝ) : saw 0 (2 * k + t) = saw 0 t := by
  simpa only [width_zero, mul_one] using saw_period 0 k t

private theorem translate {x : ℝ} (k : ℤ) (hx : x ∈ Icc (0 : ℝ) 1) :
    saw 0 (2 * k + x) = x := by
  rw [period]
  apply saw_eq_self
  rwa [width_zero]

private theorem reflect {x : ℝ} (k : ℤ) (hx : x ∈ Icc (0 : ℝ) 1) :
    saw 0 (2 * k - x) = x := by
  rw [sub_eq_add_neg, period, saw_neg]
  apply saw_eq_self
  rwa [width_zero]

theorem mirror (t : ℝ) : saw 0 (1 - t) = 1 - saw 0 t := by
  have h := (saw_eq_iff (saw_mem 0 t)).mp rfl
  rw [width_zero] at h
  simp only [mul_one] at h
  have hm : 1 - saw 0 t ∈ Icc (0 : ℝ) 1 :=
    ⟨sub_nonneg.mpr (fold_bound t).2, sub_le_self _ (fold_bound t).1⟩
  obtain ⟨k,h | h⟩ := h
  · rw [show 1 - t = 2 * ((-k : ℤ) : ℝ) + (1 - saw 0 t) by push_cast; linarith]
    exact translate _ hm
  rw [show 1 - t = 2 * ((1 - k : ℤ) : ℝ) - (1 - saw 0 t) by push_cast; linarith]
  exact reflect _ hm

theorem lap {d : ℝ} (hd : 0 ≤ d) (hs : d ≤ 1 / 2) (t : ℝ) :
    ∃ u ∈ Icc (t - d) (t + d), |saw 0 u - saw 0 t| = d := by
  have h := (saw_eq_iff (saw_mem 0 t)).mp rfl
  rw [width_zero] at h
  simp only [mul_one] at h
  have aux : ∃ y ∈ Icc (0 : ℝ) 1, |y - saw 0 t| = d := by
    obtain ⟨ha,hb⟩ := fold_bound t
    rcases le_total (saw 0 t) (1 / 2) with a | a
    · refine ⟨saw 0 t + d, ⟨by linarith, by linarith⟩, ?_⟩
      rw [add_sub_cancel_left, abs_of_nonneg hd]
    refine ⟨saw 0 t - d, ⟨by linarith, by linarith⟩, ?_⟩
    rw [sub_right_comm, sub_self, zero_sub, abs_neg, abs_of_nonneg hd]
  obtain ⟨y,hy,e⟩ := aux
  obtain ⟨h₁,h₂⟩ := abs_le.mp e.le
  obtain ⟨k,h | h⟩ := h
  · refine ⟨2 * k + y, ⟨by linarith, by linarith⟩, ?_⟩
    rwa [translate k hy]
  refine ⟨2 * k - y, ⟨by linarith, by linarith⟩, ?_⟩
  rwa [reflect k hy]

theorem hit {y : ℝ} (hy : y ∈ Icc (0 : ℝ) 1) (t : ℝ) :
    ∃ u ∈ Icc t (t + 2), saw 0 u = y := by
  let k := ⌈(t - y) / 2⌉
  have a : (t - y) / 2 ≤ k := Int.le_ceil _
  have b : (k : ℝ) < (t - y) / 2 + 1 := Int.ceil_lt_add_one _
  exact ⟨2 * k + y, ⟨by linarith, by linarith⟩, translate k hy⟩

variable {n : ℕ} {w : CrookedWalk n}

private theorem wiggle {x y : ℝ} (hr : Regular w) (hn : 0 < n)
    (hx : 0 ≤ x) (hy : y ≤ w.length) (h : x ≤ y) :
    ∃ a ∈ Icc x y, ∃ b ∈ Icc x y,
      min 1 (y - x) ≤ 2 * |w.realization a - w.realization b| := by
  obtain ⟨i, hi, hi₁, hi₂⟩ := cell (w.length_pos hn) (show x ∈ Icc (0 : ℝ) w.length
    from ⟨hx,h.trans hy⟩)
  by_cases h₁ : y ≤ i + 1
  · refine ⟨x, left_mem_Icc.mpr h, y, right_mem_Icc.mpr h, ?_⟩
    rw [speed hr i hi ⟨hi₁,hi₂⟩ ⟨hi₁.trans h,h₁⟩, abs_of_nonpos (sub_nonpos.mpr h)]
    linarith [min_le_right (1 : ℝ) (y - x)]
  have hle : i + 1 < w.length := by
    have : (↑(i + 1 : ℕ) : ℝ) < w.length := by push_cast; linarith
    exact_mod_cast this
  have hmid : (i : ℝ) + 1 ∈ Icc x y := ⟨hi₂,by linarith⟩
  by_cases h₂ : min 1 (y - x) ≤ 2 * (i + 1 - x)
  · refine ⟨i + 1,hmid,x,left_mem_Icc.mpr h,?_⟩
    rwa [speed hr i hi (right_mem_Icc.mpr (by linarith)) ⟨hi₁,hi₂⟩,
      abs_of_nonneg (sub_nonneg.mpr hi₂)]
  let z := min y ((i : ℝ) + 1 + 1)
  have hz : z ∈ Icc ((i : ℝ) + 1) (i + 1 + 1) :=
    ⟨le_min hmid.2 (by linarith), min_le_right _ _⟩
  refine ⟨z, ⟨hi₂.trans hz.1, min_le_left _ _⟩, i + 1, hmid, ?_⟩
  have he := speed hr (i+1) hle (x := z) (y := i + 1) (by push_cast; exact hz)
    (by push_cast; constructor <;> linarith)
  rw [he, abs_of_nonneg (sub_nonneg.mpr hz.1)]
  dsimp only [z]
  rcases min_choice y ((i : ℝ) + 1 + 1) with e | e <;> rw [e] <;>
    linarith [min_le_left (1 : ℝ) (y - x), min_le_right (1 : ℝ) (y - x)]

/-- Horizontal period is twice the reciprocal frequency, and vertical step size
is at least 64 reciprocal frequencies. -/
structure Wave where
  /-- The chosen traversal height. -/
  n : ℕ
  /-- A nonconstant traversal. -/
  hn : 0 < n
  /-- Reciprocal half-period. -/
  q : ℕ
  /-- The vertical step size. -/
  t : ℝ
  /-- Positive scale. -/
  ht : 0 < t
  /-- The short laps have sufficient slope. -/
  fast : 64 ≤ t * q

namespace Wave

variable (p : Wave)

/-- Total vertical swing. -/
def swing : ℝ := p.t * p.n

/-- Horizontal span of the walk before rescaling. -/
def len : ℝ := (crookedWalk p.n).length

theorem positive : 0 < (p.q : ℝ) := by
  by_contra! h
  linarith [mul_nonpos_of_nonneg_of_nonpos p.ht.le h, p.fast]

theorem long : 1 ≤ p.len := by
  unfold len
  exact_mod_cast (crookedWalk p.n).length_pos p.hn

/-- Parameter of the repeated traversal. -/
def phase (x : ℝ) : ℝ := p.len * saw 0 (p.q * x + 1 / 2)

/-- Periodic perturbation of the identity. -/
def move (x : ℝ) : ℝ :=
  x + p.t * ((crookedWalk p.n).realization (p.phase x) - p.n / 2)

theorem phase_mem (x : ℝ) : p.phase x ∈ Icc 0 p.len := by
  obtain ⟨a,b⟩ := fold_bound (p.q * x + 1 / 2)
  have h : 0 ≤ p.len := zero_le_one.trans p.long
  exact ⟨mul_nonneg h a, mul_le_of_le_one_right h b⟩

theorem phase_continuous : Continuous p.phase :=
  continuous_const.mul ((continuous_saw 0).comp ((continuous_const.mul continuous_id).add
    continuous_const))

theorem move_bound (x : ℝ) : |p.move x - x| ≤ p.swing / 2 := by
  obtain ⟨h,k⟩ := (crookedWalk p.n).realization_mem (p.phase x)
  rw [move, add_sub_cancel_left, abs_mul, abs_of_pos p.ht, swing]
  rw [mul_div_assoc]
  exact mul_le_mul_of_nonneg_left (abs_le.mpr ⟨by linarith, by linarith⟩) p.ht.le

theorem lip : ∃ s, LipschitzWith s p.move := by
  have hl := zero_le_one.trans p.long
  have ht := p.ht
  refine ⟨⟨1 + p.t * p.len * p.q, by positivity⟩, LipschitzWith.of_dist_le_mul ?_⟩
  intro x y
  have e₁ : |p.phase x - p.phase y| ≤ p.len * (p.q * |x - y|) := by
    rw [phase, phase, ← mul_sub, abs_mul, abs_of_nonneg hl]
    apply mul_le_mul_of_nonneg_left _ hl
    have h := saw_lipschitz 0 (p.q * x + 1 / 2) (p.q * y + 1 / 2)
    rwa [add_sub_add_right_eq_sub, ← mul_sub, abs_mul, abs_of_nonneg p.positive.le] at h
  let r := (crookedWalk p.n).realization
  have e₂ : |r (p.phase x) - r (p.phase y)| ≤ |p.phase x - p.phase y| := by
    simpa only [r, Real.dist_eq, NNReal.coe_one, one_mul] using
      (crookedWalk p.n).lipschitz_realization.dist_le_mul (p.phase x) (p.phase y)
  simp only [Real.dist_eq, move]
  change |x + p.t * (r (p.phase x) - p.n / 2) - (y + p.t * (r (p.phase y) - p.n / 2))| ≤
    (1 + p.t * p.len * p.q) * |x - y|
  rw [show x + p.t * (r (p.phase x) - p.n / 2) - (y + p.t * (r (p.phase y) - p.n / 2)) =
    x - y + p.t * (r (p.phase x) - r (p.phase y)) by ring]
  refine (abs_add_le _ _).trans ?_
  rw [abs_mul, abs_of_pos ht]
  linarith [mul_le_mul_of_nonneg_left (e₂.trans e₁) ht.le]

theorem cont : Continuous p.move := p.lip.choose_spec.continuous

theorem odd (x : ℝ) : p.move (-x) = -p.move x := by
  have h : p.phase (-x) = p.len - p.phase x := by
    rw [phase, phase, show p.q * -x + 1 / 2 = 1 - (p.q * x + 1 / 2) by ring, mirror]
    ring
  have e : (crookedWalk p.n).realization (p.len - p.phase x) +
      (crookedWalk p.n).realization (p.phase x) = p.n := symmetry (reg p.n) p.hn (p.phase_mem x)
  rw [move, move, h, eq_sub_of_add_eq e]
  ring

theorem periodic (k : ℤ) (x : ℝ) : p.move (2 * k + x) = 2 * k + p.move x := by
  have h : p.phase (2 * k + x) = p.phase x := by
    rw [phase, phase, show p.q * (2 * k + x) + 1 / 2 =
      2 * ((p.q * k : ℤ) : ℝ) + (p.q * x + 1 / 2) by push_cast; ring, period]
  rw [move, move, h, add_assoc]

private theorem small {I : Set ℝ} (hI : IsConnected I)
    {x y : ℝ} (hx : x ∈ I) (hy : y ∈ I) (hxy : x ≤ y) (hs : p.q * (y - x) ≤ 4) :
    y - x ≤ diam (p.move '' I) ∨ ¬ Bornology.IsBounded (p.move '' I) := by
  by_cases bounded : Bornology.IsBounded (p.move '' I)
  swap
  · exact .inr bounded
  left
  let m := (x + y) / 2
  let a := p.q * m + 1 / 2
  let d := p.q * (y - x) / 8
  have hd : 0 ≤ d := by unfold d; exact div_nonneg (mul_nonneg p.positive.le
    (sub_nonneg.mpr hxy)) (by norm_num)
  have hsmall : d ≤ 1 / 2 := by unfold d; linarith
  obtain ⟨u,⟨hu,hv⟩,he⟩ := lap hd hsmall a
  let z := (u - 1 / 2) / p.q
  have hz : p.q * z + 1 / 2 = u := by
    unfold z
    rw [mul_div_cancel₀ _ p.positive.ne']
    ring
  have q := p.positive
  have hmid : m ∈ Icc x y := by unfold m; constructor <;> linarith
  have hsub : z ∈ Icc x y := by
    dsimp [a,m,d] at hu hv
    constructor
    · apply le_of_mul_le_mul_left _ q
      linarith [mul_le_mul_of_nonneg_left hxy q.le]
    · apply le_of_mul_le_mul_left _ q
      linarith [mul_le_mul_of_nonneg_left hxy q.le]
  have hdiff : d ≤ |p.phase z - p.phase m| := by
    rw [phase, phase, hz, ← mul_sub, abs_mul, abs_of_nonneg (zero_le_one.trans p.long)]
    change d ≤ p.len * |saw 0 u - saw 0 a|
    rw [he]
    exact le_mul_of_one_le_left hd p.long
  let S := p.phase '' Icc x y
  have hs' : IsConnected S :=
    (isConnected_Icc hxy).image _ p.phase_continuous.continuousOn
  have hs'' : S ⊆ Icc 0 p.len := image_subset_iff.mpr fun v _ ↦ p.phase_mem v
  have pick : ∃ r ∈ S, ∃ s ∈ S, d ≤ s - r := by
    rcases le_total (p.phase z) (p.phase m) with h | h
    · rw [abs_of_nonpos (sub_nonpos.mpr h)] at hdiff
      exact ⟨_, mem_image_of_mem _ hsub, _, mem_image_of_mem _ hmid, by linarith⟩
    rw [abs_of_nonneg (sub_nonneg.mpr h)] at hdiff
    exact ⟨_, mem_image_of_mem _ hmid, _, mem_image_of_mem _ hsub, hdiff⟩
  obtain ⟨r,hr,s,hss,e⟩ := pick
  obtain ⟨b,hb,c,hc,k⟩ := wiggle (reg p.n) p.hn (hs'' hr).1 (hs'' hss).2 (by linarith : r ≤ s)
  have h₁ := hs'.isPreconnected.ordConnected.out hr hss
  obtain ⟨v,hv,rfl⟩ := h₁ hb
  obtain ⟨w,hw,rfl⟩ := h₁ hc
  have h₂ := hI.isPreconnected.ordConnected.out hx hy
  have h₃ := dist_le_diam_of_mem bounded (mem_image_of_mem p.move (h₂ hv))
    (mem_image_of_mem _ (h₂ hw))
  rw [Real.dist_eq, move, move] at h₃
  have h₄ := abs_le.mp h₃
  have h₅ : |v - w| ≤ y - x := abs_le.mpr ⟨by linarith [hv.1,hw.2],by linarith [hw.1,hv.2]⟩
  have h₆ := le_trans (le_min (hsmall.trans (by norm_num : (1:ℝ)/2 ≤ 1)) e) k
  have h₇ := mul_le_mul_of_nonneg_left h₆ p.ht.le
  have h₈ := mul_le_mul_of_nonneg_right p.fast (sub_nonneg.mpr hxy)
  dsimp only [d] at h₇
  rcases abs_cases ((crookedWalk p.n).realization (p.phase v) -
      (crookedWalk p.n).realization (p.phase w)) with hp | hp <;>
    rw [hp.1] at h₇ <;> linarith [h₄.1,h₄.2,(abs_le.mp h₅).1,(abs_le.mp h₅).2]

private theorem low (x : ℝ) : ∃ z ∈ Icc x (x + 2 / p.q),
    p.move z = z - p.swing / 2 := by
  obtain ⟨u,⟨ha,hb⟩,e⟩ := hit (show (0 : ℝ) ∈ Icc 0 1 from ⟨le_rfl,zero_le_one⟩)
    (p.q * x + 1 / 2)
  let z := (u - 1 / 2) / p.q
  have hz : p.q * z + 1 / 2 = u := by unfold z; rw [mul_div_cancel₀ _ p.positive.ne']; ring
  have hq := mul_div_cancel₀ (2 : ℝ) p.positive.ne'
  refine ⟨z, ⟨le_of_mul_le_mul_left (by linarith) p.positive,
    le_of_mul_le_mul_left (by linarith) p.positive⟩, ?_⟩
  have er : (crookedWalk p.n).realization 0 = 0 := by
    simpa [(crookedWalk p.n).start] using
      (crookedWalk p.n).realization_vertex 0 (Nat.zero_le _)
  rw [move, phase, hz, e, mul_zero, er, swing]
  ring

private theorem high (x : ℝ) : ∃ z ∈ Icc (x - 2 / p.q) x,
    p.move z = z + p.swing / 2 := by
  obtain ⟨z,⟨ha,hb⟩,e⟩ := p.low (-x)
  exact ⟨-z,⟨by linarith, by linarith⟩,by rw [p.odd,e]; ring⟩

theorem swing_le : p.t ≤ p.swing := le_mul_of_one_le_right p.ht.le
  (by exact_mod_cast p.hn)

theorem short : 4 / p.q ≤ p.t / 2 := by
  rw [div_le_iff₀ p.positive]
  linarith [p.fast]

private theorem spread {I : Set ℝ} (hc : IsCompact I) (hi : IsConnected I)
    {x y : ℝ} (hx : x ∈ I) (hy : y ∈ I) (h : 2 / p.q ≤ y - x) :
    y - x + p.swing / 2 ≤ diam (p.move '' I) := by
  obtain ⟨a,⟨ha,hb⟩,e⟩ := p.low x
  obtain ⟨b,⟨hc',hd⟩,e'⟩ := p.high y
  have hsub := hi.isPreconnected.ordConnected.out hx hy
  have h₀ := dist_le_diam_of_mem (hc.image p.cont).isBounded
    (mem_image_of_mem p.move (hsub (show b ∈ Icc x y from ⟨by linarith,hd⟩)))
    (mem_image_of_mem p.move (hsub (show a ∈ Icc x y from ⟨ha,by linarith⟩)))
  rw [Real.dist_eq,e,e'] at h₀
  have hq := p.short
  rw [show (4:ℝ) / p.q = 2 * (2 / p.q) by ring] at hq
  linarith [p.swing_le, (abs_le.mp h₀).2]

theorem extremes {I : Set ℝ} (hc : IsCompact I) (hi : IsConnected I) :
    ∃ x ∈ I, ∃ y ∈ I, x ≤ y ∧ diam I = y - x := by
  obtain ⟨x,hx⟩ := hc.exists_isLeast hi.nonempty
  obtain ⟨y,hy⟩ := hc.exists_isGreatest hi.nonempty
  have e := hx.2 hy.1
  refine ⟨x,hx.1,y,hy.1,e,le_antisymm (diam_le_of_forall_dist_le (sub_nonneg.mpr e) ?_) ?_⟩
  · intro a ha b hb
    rw [Real.dist_eq,abs_le]
    constructor <;> linarith [hx.2 ha,hx.2 hb,hy.2 ha,hy.2 hb]
  · have h := dist_le_diam_of_mem hc.isBounded hy.1 hx.1
    rwa [Real.dist_eq, abs_of_nonneg (sub_nonneg.mpr e)] at h

theorem stretch {I : Set ℝ} (hc : IsCompact I) (hi : IsConnected I) :
    diam I ≤ diam (p.move '' I) := by
  obtain ⟨x,hx,y,hy,h,e⟩ := extremes hc hi
  rw [e]
  rcases le_total (2 / (p.q : ℝ)) (y - x) with h' | h'
  · linarith [p.spread hc hi hx hy h', p.swing_le, p.ht]
  rw [le_div_iff₀ p.positive] at h'
  exact (p.small hi hx hy h (by linarith)).resolve_right (not_not.mpr (hc.image p.cont).isBounded)

theorem grow {I : Set ℝ} (hc : IsCompact I) (hi : IsConnected I) (hI : p.t ≤ diam I) :
    p.swing / 2 ≤ diam (p.move '' I) := by
  obtain ⟨x,hx,y,hy,h,e⟩ := extremes hc hi
  have h₁ := p.short
  rw [show (4:ℝ) / p.q = 2 * (2 / p.q) by ring] at h₁
  linarith [p.spread hc hi hx hy (by linarith [p.ht])]

theorem enlarge {I : Set ℝ} (hi : IsConnected I) (hc : IsCompact I) (hI : p.t ≤ diam I)
    {x : ℝ} (hx : x ∈ I) {y : ℝ} {r : ℝ} (h : |y - x| ≤ r) :
    ∃ z ∈ p.move '' I, |p.move y - z| ≤ r + p.t := by
  obtain ⟨a,ha⟩ := hc.exists_isLeast hi.nonempty
  obtain ⟨b,hb⟩ := hc.exists_isGreatest hi.nonempty
  obtain ⟨u,hu,v,hv,_,e⟩ := extremes hc hi
  have hq := p.short
  rw [show (4:ℝ) / p.q = 2 * (2 / p.q) by ring] at hq
  have hgap : 2 / p.q ≤ b - a := by linarith [p.ht, ha.2 hu, hb.2 hv]
  have hsub := hi.isPreconnected.ordConnected.out ha.1 hb.1
  obtain ⟨c,⟨h₁,h₂⟩,ec⟩ := p.low a
  obtain ⟨d,⟨h₃,h₄⟩,ed⟩ := p.high b
  have cm := mem_image_of_mem p.move (hsub (show c ∈ Icc a b from ⟨h₁,by linarith⟩))
  have dm := mem_image_of_mem p.move (hsub (show d ∈ Icc a b from ⟨by linarith,h₄⟩))
  obtain ⟨h₅,h₆⟩ := abs_le.mp (p.move_bound y)
  obtain ⟨h₇,h₈⟩ := abs_le.mp h
  by_cases low : p.move y < p.move c
  · exact ⟨_,cm,by rw [abs_of_neg (sub_neg.mpr low)]; linarith [ha.2 hx,p.ht]⟩
  by_cases high : p.move d < p.move y
  · exact ⟨_,dm,by rw [abs_of_pos (sub_pos.mpr high)]; linarith [hb.2 hx,p.ht]⟩
  have hinside := (hi.image _ p.cont.continuousOn).isPreconnected.ordConnected.out cm dm
  exact ⟨p.move y,hinside ⟨le_of_not_gt low, le_of_not_gt high⟩, by
    rw [sub_self,abs_zero]; linarith [p.ht]⟩

private theorem contained {I J : Set ℝ} (hc : IsCompact (I ∪ J))
    (hs : diam (I ∪ J) ≤ 2 * p.t)
    (he : Inside 3 ((crookedWalk p.n).realization '' (p.phase '' I))
      ((crookedWalk p.n).realization '' (p.phase '' J))) :
    Inside (5 * p.t) (p.move '' I) (p.move '' J) := by
  rintro _ ⟨x,hx,rfl⟩
  obtain ⟨_,⟨_,⟨y,hy,rfl⟩,rfl⟩,h⟩ :=
    he _ (mem_image_of_mem _ (mem_image_of_mem p.phase hx))
  have h₁ := (dist_le_diam_of_mem hc.isBounded (mem_union_left _ hx)
    (mem_union_right _ hy)).trans hs
  rw [Real.dist_eq] at h₁
  refine ⟨_,mem_image_of_mem _ hy,?_⟩
  rw [move, move, abs_le]
  constructor <;> linarith [(abs_le.mp h₁).1,(abs_le.mp h₁).2,
    mul_le_mul_of_nonneg_left (abs_le.mp h).1 p.ht.le,
    mul_le_mul_of_nonneg_left (abs_le.mp h).2 p.ht.le]

theorem bend {I J : Set ℝ} (ci : IsCompact I) (hi : IsConnected I)
    (cj : IsCompact J) (hj : IsConnected J) (hz : (I ∩ J).Nonempty)
    (hs : diam (I ∪ J) ≤ 2 * p.t) : Comparable (5 * p.t) (p.move '' I) (p.move '' J) := by
  obtain ⟨z,hz⟩ := hz
  have h := nested (w := crookedWalk p.n) (hi.image _ p.phase_continuous.continuousOn)
    (hj.image _ p.phase_continuous.continuousOn)
    (image_subset_iff.mpr fun x _ ↦ p.phase_mem x)
    (image_subset_iff.mpr fun x _ ↦ p.phase_mem x)
    ⟨p.phase z, mem_image_of_mem _ hz.1, mem_image_of_mem _ hz.2⟩
  exact h.imp (p.contained (ci.union cj) hs) (p.contained (cj.union ci) (by rwa [union_comm]))

end Wave
end TopologyByExample.OpenProblems.Solutions.TbeOp0502.Bend

end
end

end _Consolidated_005

-- Source: TbeOp0502/Ray.lean
section _Consolidated_006

/-!
# The distinguished ray and its canonical lift

In L. Wiman's labelled continuum, the zero locus of the signed distance
coordinate has single-point fibres away from the initial lap of the ray.
We take the closure of the unique lifts of all later points of the ray.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section
noncomputable section

open Set Function Topology TopologicalSpace
open TopologyByExample.TreeLike TopologyByExample.TreeLike.PeriodicPointFree

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0502

/-- The principal ray with its even parametrisation. -/
def ray (t : ℝ) : Base :=
  ⟨fun i => ⟨fold (t / width i), fold_mem_unitInterval _⟩, fun i => by
    apply Subtype.ext
    change fold (deg i * fold (t / width (i + 1))) = fold (t / width i)
    rw [fold_natCast_mul_fold, width_succ]
    have hd : (deg i : ℝ) ≠ 0 := by exact_mod_cast (deg_pos i).ne'
    have hw := width_pos i
    congr 1
    field_simp⟩

theorem continuous_ray : Continuous ray :=
  (continuous_pi fun i => (continuous_fold.comp
    (continuous_id.div_const (width i))).subtype_mk _).subtype_mk _

theorem coord_ray (i : ℕ) (t : ℝ) : coord i (ray t) = saw i t := rfl

theorem ray_double (t : ℝ) : gmap (ray t) = ray (2 * t) := by
  apply Subtype.ext
  funext i
  apply Subtype.ext
  change fold (((2 : ℕ) : ℝ) * fold (t / width i)) = fold (2 * t / width i)
  rw [fold_natCast_mul_fold, Nat.cast_ofNat, mul_div_assoc]

theorem ray_even (k : ℤ) : ray (2 * k) ∈ E := by
  change fold (2 * k / width 0) = 0
  simp [width_zero, fold_intCast_mul_two]

theorem ray_ne_e {t : ℝ} (ht : 0 < t) : ray t ≠ e := by
  obtain ⟨i, hi⟩ := exists_width_gt t
  intro h
  have h' := congrArg (coord i) h
  rw [coord_ray, saw_eq_self ⟨ht.le, hi.le⟩] at h'
  change t = width i * (0 : ℝ) at h'
  exact ht.ne' (by simpa using h')

private theorem exists_ray_arc {t : ℝ} (ht : 0 ≤ t) :
    ∃ (s : unitInterval) (a : A), arc s a = ray t := by
  let m := ⌊t⌋₊
  let u : ℝ := m + 1 / 2
  have hm : (m : ℝ) ≤ t := Nat.floor_le ht
  have ht' : t < m + (1 : ℝ) := Nat.lt_floor_add_one _
  have hu : ray u ∈ A := by
    change fold (u / width 0) = 1 / 2
    rw [width_zero, div_one, fold_eq_of_mem_Icc m (by unfold u; linarith) (by unfold u; linarith)]
    unfold u
    ring
  let s : unitInterval := ⟨fold t, fold_mem_unitInterval t⟩
  have hf : m + (1 / 2 : ℝ) + (-1) ^ m * ((s : ℝ) - 1 / 2) = t := by
    change _ + _ * (fold t - _) = _
    rw [fold_eq_of_mem_Icc m hm ht'.le]
    rcases neg_one_pow_eq_or ℝ m with h | h <;> rw [h] <;> ring
  refine ⟨s, ⟨ray u, hu⟩, coord_ext fun i => ?_⟩
  obtain ⟨j, hj⟩ := exists_width_gt (max (width i) (m + 1 : ℝ))
  have hji : i ≤ j := by
    have h : Monotone width := monotone_nat_of_le_succ fun k => by
      linarith [width_pos k, width_growth k]
    exact le_of_not_gt fun h' => (max_lt_iff.mp hj).1.not_ge (h h'.le)
  rw [coord_le hji, coord_le hji (ray t)]
  congr 1
  have hmid : coord j (ray u) = u := by
    rw [coord_ray]
    apply saw_eq_self
    unfold u
    exact ⟨by positivity, by linarith [(max_lt_iff.mp hj).2]⟩
  have hidx : lapIdx (ray u) j = m := by
    have h : coord j (ray u) = lapIdx (ray u) j + (1 / 2 : ℝ) := mul_coord_of_mem_A hu j
    unfold u at hmid
    exact_mod_cast (show (lapIdx (ray u) j : ℝ) = m by linarith)
  rw [coord_ray, saw_eq_self ⟨ht, by linarith [(max_lt_iff.mp hj).2]⟩]
  change (N j : ℝ) * ((arc s ⟨ray u, hu⟩).val j : ℝ) = _
  rwa [arc_coord, mul_lapPoint (N_pos j), hidx]

/-- The distinguished point on each branch away from the split fibre. -/
def central (x : Xm) : Prop := x.val.2.2 = 0

theorem closed_central : IsClosed {x : Xm | central x} :=
  isClosed_eq (continuous_snd.comp (continuous_snd.comp continuous_subtypeVal)) continuous_const

/-- The common length parameter of all branches above a given base point. -/
def height : C(Xm, ℝ) := (coord 0).comp (baseProj wm)

theorem height_Φ (z : Hm) (s : unitInterval) (a : A) :
    height (Φx wm (z, s, a)) = s := by
  change coord 0 (arc s a) = (s : ℝ)
  rw [coord_zero, arc_coord_zero]

theorem height_mem (x : Xm) : height x ∈ unitInterval := by
  change coord 0 (baseProj wm x) ∈ unitInterval
  rw [coord_zero]
  exact ((baseProj wm x).val 0).property

/-- A label read from a point of the existing embedded continuum. -/
def Tagged (x : Xm) (z : Hm) : Prop := x.val.2.1 = (1 - height x) • ι z

theorem tagged_Φ (z : Hm) (s : unitInterval) (a : A) :
    Tagged (Φx wm (z, s, a)) z := by
  rw [Tagged, height_Φ]
  rfl

theorem exists_tag (x : Xm) : ∃ z, Tagged x z := by
  obtain ⟨⟨z, s, a⟩, rfl⟩ := Φx_surjective wm x
  exact ⟨z, tagged_Φ z s a⟩

theorem Tagged.unique {x : Xm} {z w : Hm} (hz : Tagged x z) (hw : Tagged x w)
    (h : height x < 1) : z = w :=
  ι_injective (smul_right_injective _ (sub_ne_zero.mpr h.ne') (hz.symm.trans hw))

theorem central_ext {x y : Xm} (hx : central x) (hy : central y)
    (h : baseProj wm x = baseProj wm y) {z : Hm} (hz : Tagged x z) (hw : Tagged y z) :
    x = y := by
  have he : height x = height y := congrArg (coord 0) h
  exact Subtype.ext (Prod.ext h (Prod.ext (hz.trans (by rw [he]; exact hw.symm))
    (hx.trans hy.symm)))

theorem centre_coord {a : A} {s : unitInterval} (i : ℕ) :
    |coord i (eEnd a) - coord i (arc s a)| = (s : ℝ) := by
  change |(N i : ℝ) * ((eEnd a).val i : ℝ) - (N i : ℝ) * ((arc s a).val i : ℝ)| = _
  rw [eEnd_coord, arc_coord, mul_lapPoint (N_pos i), mul_lapPoint (N_pos i)]
  rcases neg_one_pow_eq_or ℝ (lapIdx a i) with h | h <;> rw [h] <;>
    ring_nf <;> simp [abs_of_nonneg s.property.1]

theorem centre_unique {b c : Base} (hb : b ∈ E) (hc : c ∈ E)
    (h : ∀ i, |coord i b - coord i c| < 2) : b = c := by
  apply coord_ext
  intro i
  have aux {x : Base} (hx : x ∈ E) : ∃ n : ℕ, coord i x = 2 * n := by
    obtain ⟨n, -, hn⟩ := exists_nat_coord_of_mem_E hx i
    refine ⟨n, ?_⟩
    change width i * (x.val i : ℝ) = _
    rw [hn]
    exact mul_div_cancel₀ _ (width_pos i).ne'
  obtain ⟨m, hm⟩ := aux hb
  obtain ⟨n, hn⟩ := aux hc
  have H := h i
  rw [hm, hn, abs_lt] at H
  rw [hm, hn]
  have H₁ : m < n + 1 := by exact_mod_cast (show (m : ℝ) < n + 1 by linarith)
  have H₂ : n < m + 1 := by exact_mod_cast (show (n : ℝ) < m + 1 by linarith)
  rw [show n = m by omega]

theorem centre_from_close {a : A} {s : unitInterval} {b : Base} (hb : b ∈ E)
    (h : ∀ i, |coord i b - coord i (arc s a)| < 1) : eEnd a = b := by
  apply centre_unique (eEnd_mem_E _) hb
  intro i
  have H := abs_sub_le (coord i (eEnd a)) (coord i (arc s a)) (coord i b)
  rw [centre_coord, abs_sub_comm (coord i (arc s a)) (coord i b)] at H
  linarith [h i, s.property.2]

theorem tagged_of_close {x : Xm} (hx : central x) (b : E')
    (hs : height x < 1) (h : ∀ i, |coord i b.val - coord i (baseProj wm x)| < 1) :
    Tagged x (wm b) := by
  obtain ⟨⟨z, s, a⟩, rfl⟩ := Φx_surjective wm x
  rw [height_Φ] at hs
  have he : eEnd a = b.val := centre_from_close b.property.1 h
  have ha : a ≠ a0 := fun H => b.property.2 (he.symm.trans (eEnd_eq_e_iff.mpr H))
  change ρ wm (z, s, a) = 0 at hx
  rw [ρ_of_ne wm ha] at hx
  have hz : z = wm b := by
    have hsig : sideSign a ≠ 0 := abs_pos.mp (by rw [abs_sideSign]; norm_num)
    have hw : dist z (wm (eEndPt a ha)) = 0 := by
      by_contra hn
      exact (mul_ne_zero (mul_ne_zero (mul_ne_zero hsig hn) (sub_ne_zero.mpr hs.ne'))
        (by positivity)) hx
    rw [dist_eq_zero.mp hw, show eEndPt a ha = b from Subtype.ext he]
  rw [← hz]
  exact tagged_Φ z s a

theorem central_ambiguity {x y : Xm} (hx : central x) (hy : central y)
    (h : baseProj wm x = baseProj wm y) (hne : x ≠ y) :
    ∀ i, coord i (baseProj wm x) = height x ∧ height x < 1 := by
  obtain ⟨⟨z, s, a⟩, rfl⟩ := Φx_surjective wm x
  have hp := tagged_Φ z s a
  have hs : height (Φx wm (z, s, a)) < 1 := by
    by_contra! hh
    apply hne
    apply central_ext hx hy h hp
    have he : height (Φx wm (z, s, a)) = height y := congrArg (coord 0) h
    have H := le_antisymm (height_mem _).2 hh
    obtain ⟨w, hw⟩ := exists_tag y
    simp only [Tagged, ← he, H, sub_self, zero_smul] at hw ⊢
    exact hw
  have ha : a = a0 := by
    by_contra ha
    have H : ∀ i, |coord i (eEnd a) - coord i (baseProj wm (Φx wm (z, s, a)))| < 1 := by
      rw [height_Φ] at hs
      exact fun i => (centre_coord i).trans_lt hs
    apply hne
    apply central_ext hx hy h (tagged_of_close hx (eEndPt a ha) hs H)
    rw [h] at H
    exact tagged_of_close hy (eEndPt a ha) (by rwa [show height y =
      height (Φx wm (z, s, a)) from congrArg (coord 0) h.symm]) H
  intro i
  refine ⟨?_, hs⟩
  rw [height_Φ, ha]
  change (N i : ℝ) * ((arc s a0).val i : ℝ) = _
  rw [arc_coord, lapIdx_a0, mul_lapPoint (N_pos i)]
  ring

/-- The part of the ray on which the lift is unique. -/
abbrev Tail := Set.Ioi (1 : ℝ)

theorem exists_lift (t : Tail) : ∃ x, central x ∧ baseProj wm x = ray t := by
  obtain ⟨s, a, h⟩ := exists_ray_arc (show 0 ≤ (t : ℝ) from zero_le_one.trans t.property.le)
  by_cases ha : a = a0
  · subst a
    obtain ⟨z⟩ := (inferInstance : Nonempty Hm)
    exact ⟨Φx wm (z, s, a0), ρ_a0 wm z s, h⟩
  · exact ⟨Φx wm (wm (eEndPt a ha), s, a), ρ_eq_zero_of_eq wm ha rfl, h⟩

/-- The unique central lift of a point on the tail of the principal ray. -/
def tailLift (t : Tail) : Xm := (exists_lift t).choose

theorem central_tailLift (t : Tail) : central (tailLift t) := (exists_lift t).choose_spec.1

theorem base_tailLift (t : Tail) : baseProj wm (tailLift t) = ray t :=
  (exists_lift t).choose_spec.2

theorem eq_tailLift {t : Tail} {x : Xm} (hx : central x) (h : baseProj wm x = ray t) :
    x = tailLift t := by
  by_contra hn
  obtain ⟨i, hi⟩ := exists_width_gt t
  obtain ⟨he, hb⟩ := central_ambiguity hx (central_tailLift t) (h.trans (base_tailLift t).symm)
    hn i
  have ht : 1 < (t : ℝ) := t.property
  rw [h, coord_ray, saw_eq_self ⟨by linarith, hi.le⟩] at he
  linarith

theorem continuous_tailLift : Continuous tailLift := by
  apply continuous_of_isClosed_graph
  have eq : graph tailLift = {p : Tail × Xm | central p.2} ∩
      {p : Tail × Xm | baseProj wm p.2 = ray p.1} := by
    ext ⟨t, x⟩
    change tailLift t = x ↔ central x ∧ baseProj wm x = ray t
    exact ⟨by rintro rfl; exact ⟨central_tailLift t, base_tailLift t⟩,
      fun h => (eq_tailLift h.1 h.2).symm⟩
  rw [eq]
  exact (closed_central.preimage continuous_snd).inter
    (isClosed_eq ((baseProj wm).continuous.comp continuous_snd)
      (continuous_ray.comp (continuous_subtypeVal.comp continuous_fst)))

/-- The closure of the lifted tail in the tree-like continuum `Xm`. -/
def core : Set Xm := closure (range tailLift)

theorem closed_core : IsClosed core := isClosed_closure

theorem connected_core : IsConnected core := by
  have : ConnectedSpace Tail := isConnected_iff_connectedSpace.mp
    (isConnected_Ioi (a := (1 : ℝ)))
  exact (isConnected_range continuous_tailLift).closure

theorem core_central (x : core) : central x.val :=
  closure_minimal (range_subset_iff.mpr central_tailLift) closed_central x.property

/-- Base projection on the closed subcontinuum. -/
def base : C(core, Base) := (baseProj wm).comp ⟨Subtype.val, continuous_subtypeVal⟩

/-- Scaled projection on the closed subcontinuum. -/
def atLevel (i : ℕ) : C(core, ℝ) := (coord i).comp base

theorem atLevel_mem (i : ℕ) (x : core) : atLevel i x ∈ Icc 0 (width i) :=
  coord_mem _ _

theorem atLevel_le {i j : ℕ} (h : i ≤ j) (x : core) :
    atLevel i x = saw i (atLevel j x) := coord_le h _

/-- The tail of the ray as a map to its closure. -/
def tailPt (t : Tail) : core := ⟨tailLift t, subset_closure (mem_range_self _)⟩

theorem atLevel_tailPt (i : ℕ) (t : Tail) : atLevel i (tailPt t) = saw i t := by
  change coord i (baseProj wm (tailLift t)) = _
  rw [base_tailLift, coord_ray]

theorem denseRange_tailPt : DenseRange tailPt := by
  rw [DenseRange, Subtype.dense_iff, ← range_comp]
  exact subset_rfl

theorem atLevel_full (i : ℕ) : Icc 0 (width i) ⊆ range (atLevel i) := by
  intro t ht
  have : 1 < 2 * width i * ((1 : ℤ) : ℝ) + t := by
    push_cast
    linarith [ht.1, width_one i]
  refine ⟨tailPt ⟨_, this⟩, ?_⟩
  rw [atLevel_tailPt]
  exact (saw_eq_iff ht).mpr ⟨1, Or.inl rfl⟩

instance : CompactSpace core := isCompact_iff_compactSpace.mp closed_core.isCompact

instance : Nontrivial core := by
  obtain ⟨x, hx⟩ := atLevel_full 0 (show 0 ∈ Icc 0 (width 0) from ⟨le_rfl, (width_pos 0).le⟩)
  obtain ⟨y, hy⟩ := atLevel_full 0 (show 1 ∈ Icc 0 (width 0) from ⟨zero_le_one, width_one 0⟩)
  exact ⟨x, y, fun e => zero_ne_one (hx.symm.trans ((congrArg _ e).trans hy))⟩

theorem core_treeLike : Opit1GeneralContinuaAlgCp.IsTreeLikeContinuum core :=
  isTreeLikeContinuum_of_hasTreeCovers
    (hasTreeCovers_of_isClosed hasTreeCovers_Xm closed_core connected_core)

/-- Inclusion of all finite projections detects membership after projecting to the base. -/
theorem exists_matching {K : Set core} (hK : IsCompact K) {x : core}
    (h : ∀ i, atLevel i x ∈ atLevel i '' K) : ∃ y ∈ K, base y = base x := by
  let S := fun i => K ∩ {y : core | atLevel i y = atLevel i x}
  have closed (i : ℕ) : IsClosed (S i) :=
    hK.isClosed.inter (isClosed_eq (atLevel i).continuous continuous_const)
  have nonempty (i : ℕ) : (S i).Nonempty := by
    obtain ⟨y, hy, he⟩ := h i
    exact ⟨y, hy, he⟩
  have dec (i : ℕ) : S (i + 1) ⊆ S i := by
    rintro y ⟨hy, he : atLevel (i + 1) y = _⟩
    refine ⟨hy, ?_⟩
    change atLevel i y = atLevel i x
    rw [atLevel_le (Nat.le_succ i), atLevel_le (Nat.le_succ i) x, he]
  obtain ⟨y, hy⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
    S dec nonempty (closed 0).isCompact closed
  exact ⟨y, (mem_iInter.mp hy 0).1, coord_ext (fun i => (mem_iInter.mp hy i).2)⟩

/-- A compact subset projecting onto every level contains all points of the dense ray. -/
theorem eq_univ_of_full {K : Set core} (hK : IsCompact K)
    (h : ∀ i, Icc 0 (width i) ⊆ atLevel i '' K) : K = univ := by
  have sub : range tailPt ⊆ K := by
    rintro _ ⟨t, rfl⟩
    obtain ⟨y, hy, he⟩ := exists_matching hK (x := tailPt t) (fun i => h i (atLevel_mem i _))
    have he' : baseProj wm y.val = ray t := he.trans (base_tailLift t)
    exact (show y = tailPt t from Subtype.ext (eq_tailLift (core_central y) he')) ▸ hy
  exact eq_univ_of_forall fun x => closure_minimal sub hK.isClosed (denseRange_tailPt x)

end TopologyByExample.OpenProblems.Solutions.TbeOp0502

end
end

end _Consolidated_006

-- Source: TbeOp0632.lean
section _Consolidated_007

/-!
# TBE-OP-0632: no Lindelöf locally convex space contains a closed Sorgenfrey line

We prove `disproved : ¬ SorgenfreyLineClosedInLindelofLctvs`. The additive group of a Hausdorff
locally convex real topological vector space is a Hausdorff topological group, so this follows
from `TbeOp0688.disproved` (the Sorgenfrey line is not a closed subspace of any Lindelöf
topological group). Local convexity plays no role; the same argument applies to every Hausdorff
real topological vector space. No published source recording this answer was found.

The argument and the Lean proof were written by OpenAI's Codex (GPT-6.2 Astra) and checked by
Claude agents and by Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

public noncomputable section

open Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0632

/-- A closed embedding of the Sorgenfrey line into a Lindelöf locally convex space would be a
closed embedding into a Lindelöf Hausdorff topological group (its additive group). -/
theorem group_obstruction
    (noGroup : ¬ TopologicalGroups.ComfortSorgenfreyLineClosedInLindelofGroup) :
    ¬ Opit1MobiOrderedCpMauldin.SorgenfreyLineClosedInLindelofLctvs := by
  rintro ⟨E, g, m, t, f, hE, hL, hf⟩
  let G := Multiplicative E
  have ht : IsTopologicalGroup G :=
    { continuous_mul := hE.1.2.1
      continuous_inv := hE.1.2.2.1 }
  exact noGroup ⟨G, inferInstance, inferInstance, ht, hE.1.1, hL, f, hf⟩

/-- No Lindelöf Hausdorff locally convex real topological vector space contains a closed copy of
the Sorgenfrey line. -/
theorem disproved :
    ¬ Opit1MobiOrderedCpMauldin.SorgenfreyLineClosedInLindelofLctvs :=
  group_obstruction TbeOp0688.disproved

end TopologyByExample.OpenProblems.Solutions.TbeOp0632

end

end _Consolidated_007

-- Source: TbeOp1139.lean
section _Consolidated_008

/-!
# TBE-OP-1139: no Lindelöf group topology on `A_a(S)` with `S` closed

We prove `disproved : ¬ FreeAbelianGroupSorgenfreyLindelofTopologyClosed`. The abelianization of
the free group on the Sorgenfrey line `S` satisfies the universal property of the abstract free
abelian group; a Lindelöf Hausdorff group topology on it in which `S` is closed would contradict
`TbeOp0688.disproved` (the Sorgenfrey line is not a closed subspace of any Lindelöf topological
group). No published source recording this answer was found.

The argument for TBE-OP-0688 and its Lean proof were written by OpenAI's Codex (GPT-6.2 Astra);
this reduction was written by Claude (Anthropic's AI model). Both were checked by Claude agents
and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public noncomputable section

open Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1139

/-- The abelianization of the free group on `X` is an abstract free abelian group on `X`. -/
theorem isAbstractFreeAbelianGroup_abelianization_freeGroup (X : Type) :
    ArhangelskiiTkachenkoGroups2.IsAbstractFreeAbelianGroup X (Group.Abelianization (FreeGroup X))
      (fun x => Group.Abelianization.of (FreeGroup.of x)) := by
  intro H _ f
  refine ⟨Group.Abelianization.lift (FreeGroup.lift f), fun x => by simp, fun g hg => ?_⟩
  refine Group.Abelianization.hom_ext _ _ (FreeGroup.ext_hom _ _ fun x => ?_)
  simp [hg]

/-- A Lindelöf Hausdorff group topology on the free abelian group over the Sorgenfrey line in
which the line is closed would give a closed embedding into a Lindelöf Hausdorff topological
group. -/
theorem group_obstruction
    (noGroup : ¬ TopologicalGroups.ComfortSorgenfreyLineClosedInLindelofGroup) :
    ¬ ArhangelskiiTkachenkoGroups2.FreeAbelianGroupSorgenfreyLindelofTopologyClosed := by
  intro h
  obtain ⟨t, hG, hT, hL, he⟩ := h _ _ (isAbstractFreeAbelianGroup_abelianization_freeGroup _)
  exact noGroup
    ⟨Group.Abelianization (FreeGroup SorgenfreyLine), inferInstance, t, hG, hT, hL, _, he⟩

/-- The abstract free abelian group over the Sorgenfrey line admits no Lindelöf Hausdorff group
topology in which the line is a closed subspace. -/
theorem disproved :
    ¬ ArhangelskiiTkachenkoGroups2.FreeAbelianGroupSorgenfreyLindelofTopologyClosed :=
  group_obstruction TbeOp0688.disproved

end TopologyByExample.OpenProblems.Solutions.TbeOp1139

end

end _Consolidated_008

-- Source: TbeOp4041.lean
section _Consolidated_009

/-!
# A commuting involution need not force a fixed point

Take three copies of a tree-like continuum with a fixed-point-free self-map, and
identify one point in all three copies. Exchange the second and third branches.
Collapsing those branches onto the base point and applying the given map on the
first branch gives a fixed-point-free self-map commuting with the exchange.

The input is the periodic-point-free continuum constructed in the module
`TreeLike.PeriodicPointFree.Main`. The commuting-map question is Problem 34 in
Wayne Lewis, *Continuum theory problems*, Topology Proceedings 8 (1983), p. 370.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section
noncomputable section
open Set Function Topology TopologicalSpace TopologyByExample.TreeLike
namespace TopologyByExample.OpenProblems.Solutions.TbeOp4041

open _root_.TopologyByExample.OpenProblems.Solutions.TbeOp4041.Wedge

private def swap : Fin 3 ≃ Fin 3 := Equiv.swap 1 2

private def exchange {X : Type} (p : X) : Space p → Space p
  | none => none
  | some (i, a) => some (swap i, a)

private theorem exchange_put {X : Type} (p : X) (i : Fin 3) (x : X) :
    exchange p (put p i x) = put p (swap i) x := by
  classical
  by_cases h : x = p
  · subst x
    rw [put_root, put_root]
    rfl
  · simp only [put, dite_eq_right h, exchange]
    rfl

private theorem exchange_twice {X : Type} (p : X) (z : Space p) :
    exchange p (exchange p z) = z := by
  obtain ⟨i, x, rfl⟩ := exists_put (p := p) z
  rw [exchange_put, exchange_put]
  exact congrArg (fun j => put p j x) (Equiv.swap_apply_self (1 : Fin 3) 2 i)

private theorem continuous_exchange {X : Type} [TopologicalSpace X] [CompactSpace X]
    [T2Space X] (p : X) : Continuous (exchange p) := by
  apply (quotient_branchMap p).continuous_iff.mpr
  apply continuous_prod_of_discrete_left.mpr
  intro i
  convert continuous_put p (swap i) using 1
  funext x
  exact exchange_put p i x

private def involution {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    (p : X) : Space p ≃ₜ Space p where
  toFun := exchange p
  invFun := exchange p
  left_inv := exchange_twice p
  right_inv := exchange_twice p
  continuous_toFun := continuous_exchange p
  continuous_invFun := continuous_exchange p

private theorem swap_zero : swap 0 = 0 := by decide
private theorem swap_one : swap 1 = 2 := by decide

private theorem exchange_coord {X : Type} (p : X) (z : Space p) :
    coords p (exchange p z) 0 = coords p z 0 := by
  obtain ⟨i, x, rfl⟩ := exists_put (p := p) z
  rw [exchange_put, coords_put, coords_put]
  have h : 0 = swap i ↔ 0 = i := by
    simpa only [swap_zero] using (swap.injective.eq_iff (a := 0) (b := i))
  simp only [h]

/-- A tree-like continuum can have a fixed-point-free map commuting with a nontrivial involution. -/
theorem disproved :
    ¬ PearlTopologyProceedings2.Lewis34BellamyTreeLikeMapCommutingPeriodicHomeoFpp := by
  let X := PeriodicPointFree.Xm
  let hX := PeriodicPointFree.isTreeLikeContinuum_Xm
  let _ : Nontrivial X := hX.1.1.1
  let _ : ConnectedSpace X := hX.1.1.2.2.1
  let p : X := Classical.arbitrary X
  let f (z : Space p) : Space p := branch p 0 (PeriodicPointFree.fm (coords p z 0))
  have hf : Continuous f := (continuous_put p 0).comp (PeriodicPointFree.fm.continuous.comp
    ((continuous_apply 0).comp (coords_embedding p).continuous))
  have htc := PeriodicPointFree.isTreeLikeContinuum_of_hasTreeCovers
    (Wedge.hasTreeCovers p PeriodicPointFree.hasTreeCovers_Xm)
  intro h
  obtain ⟨z, hz⟩ := h (Space p) f (involution p) 2 htc hf (by decide)
    (fun z => exchange_twice p z) (by
      obtain ⟨x, hx⟩ := exists_ne p
      refine ⟨put p 1 x, fun he => ?_⟩
      change exchange p (put p 1 x) = put p 1 x at he
      rw [exchange_put, swap_one] at he
      exact ((put_eq.mp he).2.elim (by decide : (2 : Fin 3) ≠ 1) hx)) (by
      intro z
      change put p 0 (PeriodicPointFree.fm (coords p (exchange p z) 0)) =
        exchange p (put p 0 (PeriodicPointFree.fm (coords p z 0)))
      rw [exchange_coord, exchange_put, swap_zero])
  have hx := congrArg (fun a : Space p => coords p a 0) hz
  change coords p (put p 0 (PeriodicPointFree.fm (coords p z 0))) 0 = _ at hx
  simp only [coords_put, ite_true] at hx
  exact PeriodicPointFree.fm_no_periodic 1 (by decide) _ hx

end TopologyByExample.OpenProblems.Solutions.TbeOp4041

end
end

end _Consolidated_009

-- Source: WeakDimension/NoCurves.lean
section _Consolidated_010

/-!
# Compacta without one-dimensional subcompacta

A closed subspace of a weakly infinite-dimensional compactum gives a witness for
TBE-OP-0490 if it fails property C and each of its compact C-subspaces is totally
disconnected. Finite-dimensional compacta have property C, and totally
disconnected metrizable compacta have covering dimension zero.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.CoverTests

/-- A closed non-C subspace of a weakly infinite-dimensional compact metrizable space
witnesses TBE-OP-0490 if each of its compact C-subspaces is totally disconnected. -/
theorem tbe_op_0490_of_no_C_pieces {X : Type} [TopologicalSpace X]
    [CompactSpace X] [MetrizableSpace X] (hw : IsWeaklyInfiniteDimensional X)
    {S : Set X} (hs : IsClosed S) (hn : ¬ RecentProgress3Part1.IsCSpace S)
    (ht : ∀ K : Set X, K ⊆ S → IsCompact K →
      RecentProgress3Part1.IsCSpace K → IsTotallyDisconnected K) :
    ContinuaAndDimension.WeaklyInfiniteDimCompactumNoOneDimSubcompactum := by
  have : CompactSpace ↥S := isCompact_iff_compactSpace.mp hs.isCompact
  refine ⟨↥S, inferInstance, inferInstance, inferInstance,
    fun hdim ↦ hn (propertyC_of_coveringDimLe hdim),
    weak_iff_partitions.mp (weak_of_isClosed hw hs), ?_⟩
  intro K hk hdim
  let M : Set X := Subtype.val '' K
  have hMS : M ⊆ S := by
    rintro _ ⟨x, _, rfl⟩
    exact x.property
  have hMc : IsCompact M := hk.image continuous_subtypeVal
  have : CompactSpace ↥M := isCompact_iff_compactSpace.mp hMc
  have : CompactSpace ↥K := isCompact_iff_compactSpace.mp hk
  let e : ↥K ≃ₜ ↥M := IsEmbedding.subtypeVal.homeomorphImage K
  have hMdim : CoveringDimLe 1 ↥M :=
    Solutions.TbeOp1242.coveringDimLe_of_coveringDimLe_shrink
      (TopologyByExample.Homeomorph.coveringDimLe_of_homeomorph e
        (Solutions.TbeOp1242.coveringDimLe_shrink_of_coveringDimLe hdim.1))
  have htd : IsTotallyDisconnected M := ht M hMS hMc (propertyC_of_coveringDimLe hMdim)
  have : TotallyDisconnectedSpace ↥K :=
    totallyDisconnectedSpace_subtype_iff.mpr (IsEmbedding.subtypeVal.isTotallyDisconnected htd)
  exact hdim.2 (Solutions.TbeOp1242.coveringDimLe_of_coveringDimLe_shrink
    (PolishSpaces.zeroDimensional_lindelof_coveringDimLe_zero (X := ↥K)))

end TopologyByExample.OpenProblems.CoverTests

end

end _Consolidated_010
