/-
Copyright (c) 2026 Evgenii Pavlov, Deklan Webster, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, Deklan Webster, Lucas Wiman
-/
module

public import Mathlib.Analysis.SpecialFunctions.Log.Basic
public import Mathlib.Data.Fintype.Order
public import Mathlib.MeasureTheory.Constructions.Polish.Basic
public import Mathlib.Topology.CompactOpen
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Metrizable.Urysohn
public import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.OpenProblems.DefinitionsExt
public import TopologyByExample.Spaces.ConcentricCircles
public import TopologyByExample.Theorems.Consolidated.GeneralLayer012
public import TopologyByExample.Theorems.Consolidated.GeneralLayer014
public import TopologyByExample.Theorems.Consolidated.GeneralLayer030
public import TopologyByExample.Theorems.Consolidated.GeneralLayer031
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer016
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer017

/-!
# `TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer007`

DAG-level domain-clustered bundle of 9 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: AffineMinimality/Gauge.lean
section _Consolidated_001

/-!
# A continuous length on a real affine group

The length controls both the translation and the operator norm of an affine transformation
and its inverse. Its conjugates separate points.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function Topology
namespace TopologyByExample.OpenProblems.Solutions.AffineMinimality
namespace Motion
variable {H : Type*} [NormedAddCommGroup H] [NormedSpace ℝ H]
/-- The operator norm of the linear part, with a lower bound of one. -/
noncomputable def bound (g : Motion H) : ℝ := max 1 ‖g.operator.val‖
/-- The sum of the norm bound for the linear part and the translation norm. -/
noncomputable def size (g : Motion H) : ℝ := bound g + ‖g.shift‖
/-- The larger size of an affine transformation and its inverse. -/
noncomputable def symSize (g : Motion H) : ℝ := max (size g) (size g⁻¹)
/-- The logarithm of the symmetric size. -/
noncomputable def len (g : Motion H) : ℝ := Real.log (symSize g)
lemma one_le_bound (g : Motion H) : 1 ≤ bound g := le_max_left ..
lemma norm_le_bound (g : Motion H) : ‖g.operator.val‖ ≤ bound g := le_max_right ..
lemma one_le_size (g : Motion H) : 1 ≤ size g :=
  (one_le_bound g).trans (le_add_of_nonneg_right (norm_nonneg _))
lemma one_le_symSize (g : Motion H) : 1 ≤ symSize g :=
  (one_le_size g).trans (le_max_left ..)
lemma size_mul (g h : Motion H) : size (g*h) ≤ size g * size h := by
  have hb : bound (g*h) ≤ bound g * bound h := by
    apply max_le
    · simpa using mul_le_mul (one_le_bound g) (one_le_bound h) zero_le_one
        (by linarith [one_le_bound g])
    · exact (norm_mul_le g.operator.val h.operator.val).trans
        (mul_le_mul (norm_le_bound g) (norm_le_bound h) (norm_nonneg _)
          (by linarith [one_le_bound g]))
  have ha := (g.operator.val.le_opNorm h.shift).trans
    (mul_le_mul_of_nonneg_right (norm_le_bound g) (norm_nonneg _))
  have hv := norm_add_le g.shift (g.act h.shift)
  change bound (g*h) + ‖g.shift + g.act h.shift‖ ≤ (bound g + ‖g.shift‖) * (bound h + ‖h.shift‖)
  change ‖g.act h.shift‖ ≤ _ at ha
  nlinarith [mul_le_mul_of_nonneg_left (one_le_bound h) (norm_nonneg g.shift),
    mul_nonneg (norm_nonneg g.shift) (norm_nonneg h.shift)]
lemma len_mul (g h : Motion H) : len (g*h) ≤ len g + len h := by
  have hp (x : Motion H) : 0 < symSize x := zero_lt_one.trans_le (one_le_symSize x)
  rw [len,len,len,← Real.log_mul (hp g).ne' (hp h).ne']
  apply Real.log_le_log (hp _)
  apply max_le
  · exact (size_mul g h).trans (mul_le_mul (le_max_left ..) (le_max_left ..)
      (zero_le_one.trans (one_le_size h)) (hp g).le)
  · rw [mul_inv_rev]
    refine (size_mul h⁻¹ g⁻¹).trans ?_
    rw [mul_comm]
    exact mul_le_mul (le_max_right ..) (le_max_right ..)
      (zero_le_one.trans (one_le_size _)) (hp g).le
lemma len_inv (g : Motion H) : len g⁻¹ = len g := by
  simp only [len, symSize, inv_inv, max_comm]
lemma continuous_len : Continuous (len (H := H)) := by
  have h : Continuous (size (H := H)) :=
    (continuous_const.max continuous_linear.norm).add continuous_shift.norm
  exact (h.max (h.comp continuous_inv)).log fun g => (zero_lt_one.trans_le (one_le_symSize g)).ne'
lemma len_one [Nontrivial H] : len (1 : Motion H) = 0 := by
  simp [len,symSize,size,bound,show (1 : Motion H).shift = 0 from rfl,
    show (1 : Motion H).operator = 1 from rfl]
lemma pos_len (g : Motion H) (hg : g.shift ≠ 0) : 0 < len g := by
  apply Real.log_pos
  exact ((one_le_bound g).trans_lt (lt_add_of_pos_right _
    (norm_pos_iff.mpr hg))).trans_le (le_max_left ..)
lemma separated (g : Motion H) (hg : g ≠ 1) : ∃ x, 0 < len (x⁻¹*g*x) := by
  by_contra! hn
  have hv (v : H) : -v + g.shift + g.act v = 0 := by
    let x : Motion H := (v,1)
    by_contra h
    exact (hn x).not_gt (pos_len _ (by exact h))
  have hz : g.shift = 0 := by simpa only [neg_zero, zero_add, act, map_zero, add_zero] using hv 0
  apply hg
  apply motion_ext hz
  apply Units.ext
  ext v
  have := hv v
  change g.act v = v
  rw [hz, add_zero] at this
  simpa only [← add_assoc, add_neg_cancel, zero_add, add_zero] using congrArg (v + ·) this
end Motion
end TopologyByExample.OpenProblems.Solutions.AffineMinimality

end

end _Consolidated_001

-- Source: SakaiRetract.lean
section _Consolidated_002

/-!
# Retractions of Sakai's ordinal space

Cutting the ordinal coordinate at a countable height gives a continuous idempotent map.
Its range embeds in the product of the real line with a countable ordinal interval, so the
range is second countable and has a countable network.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.SakaiOrdinal

/-- Retain the real coordinate and truncate the ordinal coordinate at height `a`. -/
noncomputable def retract (φ : ℝ → OmegaOne) (a : OmegaOne) (x : X φ) : X φ :=
  ⟨(x.val.1, min x.val.2 a), (min_le_left _ _).trans x.property⟩

/-- Truncation is continuous in the order topology. -/
theorem continuous_retract (φ : ℝ → OmegaOne) (a : OmegaOne) : Continuous (retract φ a) :=
  ((continuous_fst.comp continuous_subtypeVal).prodMk
    ((continuous_snd.comp continuous_subtypeVal).min continuous_const)).subtype_mk _

/-- Points at or below the chosen height are fixed. -/
theorem retract_eq_of_le {φ : ℝ → OmegaOne} {a : OmegaOne} {x : X φ} (hx : x.val.2 ≤ a) :
    retract φ a x = x := Subtype.ext (Prod.ext rfl (min_eq_left hx))

/-- Cutting an already truncated point leaves it unchanged. -/
theorem retract_idem (φ : ℝ → OmegaOne) (a : OmegaOne) (x : X φ) :
    retract φ a (retract φ a x) = retract φ a x := retract_eq_of_le (min_le_right _ _)

/-- The range of a truncation is second countable. -/
theorem secondCountable_range_retract (φ : ℝ → OmegaOne) (a : OmegaOne) :
    SecondCountableTopology (range (retract φ a)) := by
  let R := range (retract φ a)
  have h (y : R) : y.val.val.2 ≤ a := by
    obtain ⟨x, hx⟩ := y.property
    rw [← hx]
    exact min_le_right _ _
  let e (y : R) : ℝ × Iic a := (y.val.val.1, ⟨y.val.val.2, h y⟩)
  let p (y : ℝ × Iic a) : ℝ × OmegaOne := (y.1, y.2.val)
  have hc : Continuous (fun y : R => y.val.val) := continuous_subtypeVal.comp continuous_subtypeVal
  have he : IsEmbedding e := IsEmbedding.of_comp
    ((continuous_fst.comp hc).prodMk ((continuous_snd.comp hc).subtype_mk _))
    (g := p) (continuous_fst.prodMk (continuous_subtypeVal.comp continuous_snd))
    (IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal)
  have : Countable (Iic a) := (OmegaOne.countable_Iic a).to_subtype
  exact he.secondCountableTopology

/-- Each truncation has countable network in its range. -/
theorem countableNetwork_range_retract (φ : ℝ → OmegaOne) (a : OmegaOne) :
    HasCountableNetwork (range (retract φ a)) := by
  have := secondCountable_range_retract φ a
  let R := range (retract φ a)
  refine ⟨countableBasis R, countable_countableBasis R, ?_⟩
  intro U hU x hx
  exact (isBasis_countableBasis R).exists_subset_of_mem_open hx hU

end TopologyByExample.OpenProblems.Solutions.SakaiOrdinal

end

end _Consolidated_002

-- Source: TbeOp0311/Parameter.lean
section _Consolidated_003

/-!
# The finite-support parameter space

In a product of countable metrizable spaces, the points with finite support
form a σ-compact zero-dimensional Fréchet–Urysohn space. Compact sets bounding
both support size and the codes of all non-default entries exhaust this space.
The sequence construction extends the finite support recursion used in
`Spaces.SigmaProductCantorCube` to nondiscrete coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Topology TopologicalSpace Set Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0311

variable {ι : Type} {D : ι → Type} (e : ∀ i, D i)

/-- Parameters that differ from the chosen base point in only finitely many places. -/
abbrev Param := {x : ∀ i, D i // {i | x i ≠ e i}.Finite}

variable [∀ i, MetricSpace (D i)]

scoped instance paramFrechet : FrechetUrysohnSpace (Param e) := by
  classical
  refine ⟨fun A x hx => ?_⟩
  let r (n : ℕ) := (1 / 2 : ℝ) ^ n
  have approx (n) (F : Finset ι) : ∃ a ∈ A, ∀ i ∈ F, dist (a.val i) (x.val i) < r n := by
    let U (i : ι) := (fun a : Param e => a.val i) ⁻¹' Metric.ball (x.val i) (r n)
    have ho : IsOpen (⋂ i ∈ F, U i) := isOpen_biInter_finset fun i _ =>
      Metric.isOpen_ball.preimage ((continuous_apply i).comp continuous_subtypeVal)
    have hr : 0 < r n := by unfold r; positivity
    obtain ⟨a, h, ha⟩ := mem_closure_iff.mp hx _ ho
      (mem_iInter₂.mpr fun i _ => Metric.mem_ball_self hr)
    exact ⟨a, ha, fun i hi => mem_iInter₂.mp h i hi⟩
  choose a ha hdist using approx
  let F : ℕ → Finset ι := Nat.rec (motive := fun _ => Finset ι) x.property.toFinset
    (fun n s => s ∪ (a n s).property.toFinset)
  have hs (n : ℕ) : F (n+1) = F n ∪ (a n (F n)).property.toFinset := rfl
  have hm : Monotone F := monotone_nat_of_le_succ fun n => by
    rw [hs]
    exact Finset.subset_union_left
  refine ⟨fun n => a n (F n), fun n => ha _ _, ?_⟩
  rw [tendsto_subtype_rng, tendsto_pi_nhds]
  intro i
  rcases Classical.em (∃ n : ℕ, i ∈ F n) with hi | hi
  · obtain ⟨m, hm'⟩ := hi
    refine Metric.tendsto_nhds.mpr fun ε hε => ?_
    have ht : Tendsto r atTop (𝓝 0) :=
      tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)
    filter_upwards [eventually_ge_atTop m, ht.eventually (gt_mem_nhds hε)] with n h h'
    exact (hdist n _ i (hm h hm')).trans h'
  · push Not at hi
    refine tendsto_nhds_of_eventually_eq (Eventually.of_forall fun n => ?_)
    have h₁ : x.val i = e i := by
      have h : i ∉ x.property.toFinset := hi 0
      simpa only [ne_eq, Finite.mem_toFinset, mem_ofPred_eq, Decidable.not_not] using h
    have h₂ := hi (n + 1)
    rw [hs, Finset.mem_union, not_or] at h₂
    rw [h₁]
    simpa only [ne_eq, Finite.mem_toFinset, mem_ofPred_eq, Decidable.not_not] using h₂.2

variable [∀ i, Countable (D i)]

scoped instance paramZeroDimensional : ZeroDimensionalSpace (Param e) :=
  zeroDimensionalSpace_of_isInducing (Y := ∀ i, D i) (f := Subtype.val)
    IsEmbedding.subtypeVal.isInducing

scoped instance paramSigmaCompact : SigmaCompactSpace (Param e) := by
  classical
  let (i : ι) : Encodable (D i) := Encodable.ofCountable _
  let C (n : ℕ) (i : ι) : Set (D i) := insert (e i) (Encodable.encode ⁻¹' Iic n)
  have ck (n i) : IsCompact (C n i) :=
    ((finite_Iic n).preimage Encodable.encode_injective.injOn |>.insert (e i)).isCompact
  let S (n : ℕ) : Set (∀ i, D i) :=
    {x | ∀ F : Finset ι, (∀ i ∈ F, x i ≠ e i) → F.card ≤ n}
  have cl (n) : IsClosed (S n) := by
    apply isClosed_of_closure_subset
    intro x hx F hF
    have ho : IsOpen (⋂ i ∈ F, {y : ∀ i, D i | y i ≠ e i}) :=
      isOpen_biInter_finset fun i _ => isClosed_eq (continuous_apply i) continuous_const
        |>.isOpen_compl
    obtain ⟨y, hy, hyS⟩ := mem_closure_iff.mp hx _ ho (mem_iInter₂.mpr hF)
    exact hyS F (mem_iInter₂.mp hy)
  let K (n) := {x : ∀ i, D i | ∀ i, x i ∈ C n i} ∩ S n
  have hk (n) : IsCompact (K n) := (isCompact_pi_infinite (ck n)).inter_right (cl n)
  let v : Param e → (∀ i, D i) := Subtype.val
  refine ⟨fun n => v ⁻¹' K n, fun n => ?_, eq_univ_of_forall fun x => ?_⟩
  · apply (IsEmbedding.subtypeVal
      (p := fun x : ∀ i, D i => {i | x i ≠ e i}.Finite)).isCompact_iff.mpr
    change IsCompact (v '' (v ⁻¹' K n))
    rw [image_preimage_eq_of_subset]
    · exact hk n
    intro x hx
    refine ⟨⟨x, ?_⟩, rfl⟩
    by_contra h
    obtain ⟨F, hF, hcard⟩ := Set.Infinite.exists_subset_card_eq h (n+1)
    have hle := hx.2 F fun i hi => hF hi
    rw [hcard] at hle
    exact Nat.not_succ_le_self n hle
  · let u (i : ι) := Encodable.encode (x.val i)
    obtain ⟨m, hm⟩ := Set.Finite.exists_le (Set.Finite.image u x.property)
    refine mem_iUnion.mpr ⟨max m x.property.toFinset.card, ?_, ?_⟩
    · intro i
      by_cases hi : x.val i = e i
      · exact Or.inl hi
      exact Or.inr ((hm _ ⟨i, hi, rfl⟩).trans (le_max_left _ _))
    · intro F hF
      refine le_trans (Finset.card_le_card ?_) (le_max_right _ _)
      exact fun i hi => x.property.mem_toFinset.mpr (hF i hi)

end TopologyByExample.OpenProblems.Solutions.TbeOp0311

end

end _Consolidated_003

-- Source: TbeOp1443/Reduction.lean
section _Consolidated_004

/-!
# From a stratification of `C_k(ℚ)` to compact assignments

`exists_assignment_of_isStratifiable`: if `C(ℚ, ℝ)` with the compact-open topology is
stratifiable, there are compact sets `F n W ⊆ W` (for `n : ℕ` and `W ⊆ ℚ`) and, for every compact
`K ⊆ ℚ`, an index `n` and a compact set `L` such that `F n W` meets `L` whenever `W` is clopen and
meets `K`.

This is a countable-index form of one direction of a characterization due to Gartside and
Reznichenko (*Near metric properties of function spaces*, Fund. Math. 164 (2000), Lemma 29). The
proof here works directly from the stratification `G`: for compact `K`, the open set
`U_K = {g | g < 1 on K}` contains `0`, so some `G n U_K` is a neighbourhood of `0`, which gives `n`
and `L`; for clopen `W`, the indicator function `χ_W` lies outside the closure of
`G n {χ_W}ᶜ`, which gives `F n W`. Monotonicity of `G` and a Urysohn function vanishing on `L` and
off `W`, and equal to `1` on `F n W`, give the hitting property.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1443

/-- Every neighbourhood of `f` in the compact-open topology contains all maps agreeing with `f`
on some compact set. -/
theorem exists_compact_eqOn_subset {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {f : C(X, Y)} {N : Set C(X, Y)} (hN : N ∈ 𝓝 f) :
    ∃ L : Set X, IsCompact L ∧ ∀ g : C(X, Y), EqOn g f L → g ∈ N := by
  have hle : (⨅ L ∈ {L : Set X | IsCompact L}, 𝓟 {g : C(X, Y) | EqOn g f L}) ≤ 𝓝 f := by
    rw [ContinuousMap.nhds_compactOpen]
    refine le_iInf₂ fun K hK ↦ le_iInf₂ fun U _ ↦ le_iInf fun hfKU ↦ ?_
    refine iInf₂_le_of_le K hK (principal_mono.2 fun g hg x hx ↦ ?_)
    rw [hg hx]
    exact hfKU hx
  have hdir : DirectedOn ((fun L ↦ 𝓟 {g : C(X, Y) | EqOn g f L}) ⁻¹'o (· ≥ ·))
      {L : Set X | IsCompact L} := fun L₁ h₁ L₂ h₂ ↦
    ⟨L₁ ∪ L₂, h₁.union h₂, principal_mono.2 fun _ hg ↦ hg.mono subset_union_left,
      principal_mono.2 fun _ hg ↦ hg.mono subset_union_right⟩
  obtain ⟨L, hL, hLN⟩ := (mem_biInf_of_directed hdir ⟨∅, isCompact_empty⟩).1 (hle hN)
  exact ⟨L, hL, fun g hg ↦ hLN hg⟩

/-- The indicator function of a clopen subset of `ℚ`, as a continuous map. -/
noncomputable def chi (W : Set ℚ) (hW : IsClopen W) : C(ℚ, ℝ) :=
  ⟨W.indicator 1, hW.continuous_indicator continuous_const⟩

/-- The indicator function is `1` on the set. -/
theorem chi_apply_of_mem {W : Set ℚ} (hW : IsClopen W) {x : ℚ} (hx : x ∈ W) : chi W hW x = 1 :=
  by simp only [chi, ContinuousMap.coe_mk, hx, indicator_of_mem, Pi.one_apply]

/-- The indicator function is `0` off the set. -/
theorem chi_apply_of_notMem {W : Set ℚ} (hW : IsClopen W) {x : ℚ} (hx : x ∉ W) :
    chi W hW x = 0 := by
  simp only [chi, ContinuousMap.coe_mk, hx, not_false_eq_true, indicator_of_notMem]

/-- A stratification of `C(ℚ, ℝ)` yields compact assignments with the hitting property. -/
theorem exists_assignment_of_isStratifiable (h : IsStratifiableSpace C(ℚ, ℝ)) :
    ∃ F : ℕ → Set ℚ → Set ℚ, (∀ n W, IsCompact (F n W) ∧ F n W ⊆ W) ∧
      ∀ K : Set ℚ, IsCompact K → ∃ n, ∃ L : Set ℚ, IsCompact L ∧
        ∀ W, IsClopen W → (W ∩ K).Nonempty → ¬ Disjoint (F n W) L := by
  classical
  obtain ⟨_, G, hG, hGU, hGmono⟩ := h
  have hW : ∀ n (W : Set ℚ) (hW : IsClopen W), ∃ L, IsCompact L ∧
      ∀ g : C(ℚ, ℝ), EqOn g (chi W hW) L → g ∉ G n {chi W hW}ᶜ := by
    intro n W hW
    have hopen : IsOpen ({chi W hW}ᶜ : Set C(ℚ, ℝ)) := isOpen_compl_singleton
    have hnot : chi W hW ∉ closure (G n {chi W hW}ᶜ) := fun hmem ↦ (hG n _ hopen).2 hmem rfl
    obtain ⟨L, hL, hLN⟩ :=
      exists_compact_eqOn_subset (isClosed_closure.isOpen_compl.mem_nhds hnot)
    exact ⟨L, hL, fun g hg hgG ↦ hLN g hg (subset_closure hgG)⟩
  choose L hLc hL using hW
  refine ⟨fun n W ↦ if hW : IsClopen W then L n W hW ∩ W else ∅, fun n W ↦ ?_, fun K hK ↦ ?_⟩
  · dsimp only
    split_ifs with hW
    · exact ⟨(hLc n W hW).inter_right hW.isClosed, inter_subset_right⟩
    · exact ⟨isCompact_empty, empty_subset _⟩
  set UK : Set C(ℚ, ℝ) := {g | MapsTo g K (Iio 1)} with hUKdef
  have hUK : IsOpen UK := ContinuousMap.isOpen_setOfPred_mapsTo hK isOpen_Iio
  have h0 : (0 : C(ℚ, ℝ)) ∈ UK := fun x _ ↦ by simp only [ContinuousMap.zero_apply, mem_Iio,
      zero_lt_one]
  rw [← hGU UK hUK] at h0
  obtain ⟨n, hn⟩ := mem_iUnion.1 h0
  obtain ⟨M, hM, hMG⟩ := exists_compact_eqOn_subset ((hG n UK hUK).1.mem_nhds hn)
  refine ⟨n, M, hM, fun W hW hWK hdisj ↦ ?_⟩
  simp only [hW, ↓reduceDIte] at hdisj
  have hsep : Disjoint (M ∪ Wᶜ) (L n W hW ∩ W) :=
    disjoint_union_left.2 ⟨hdisj.symm, disjoint_compl_left.mono_right inter_subset_right⟩
  obtain ⟨g, hg0, hg1, -⟩ := exists_continuous_zero_one_of_isClosed
    (hM.isClosed.union hW.isOpen.isClosed_compl) ((hLc n W hW).isClosed.inter hW.isClosed) hsep
  have hgUK : g ∈ G n UK := hMG g fun x hx ↦ by simpa using hg0 (Or.inl hx)
  have hsub : UK ⊆ {chi W hW}ᶜ := by
    rintro f hf rfl
    obtain ⟨x, hxW, hxK⟩ := hWK
    have h1 : chi W hW x < 1 := hf hxK
    rw [chi_apply_of_mem hW hxW] at h1
    exact lt_irrefl _ h1
  refine hL n W hW g (fun x hx ↦ ?_) (hGmono n UK _ hUK isOpen_compl_singleton hsub hgUK)
  by_cases hxW : x ∈ W
  · rw [hg1 ⟨hx, hxW⟩, chi_apply_of_mem hW hxW]
    rfl
  · rw [hg0 (Or.inr hxW), chi_apply_of_notMem hW hxW]
    rfl

end TopologyByExample.OpenProblems.Solutions.TbeOp1443

end

end _Consolidated_004

-- Source: TbeOp2878/Recursion.lean
section _Consolidated_005

/-!
# A two-colouring from splits

Let `X` be a countable space without isolated points in which every open set `P ∋ x` can be
split at `x` (`IsSplit`): there are a clopen `U ∋ x` inside `P`, a continuous involution `t`
fixing `x` and leaving `U` invariant, and an open `D` with `U \ {x} = D ⊔ t '' D`. Then `X` is
resolvable.

The colouring is built in countably many steps. A state consists of a partial colouring with
domain `K` and a set of *families*; a family is an open set `P` with a set of *copies* `(f, s)`,
`f` a continuous self-map of `X` and `s` a bit. The images `f '' P` of all copies of all families
are pairwise disjoint, disjoint from `K`, and cover the complement of `K`. Points `f p`, `f' p`
of one family at the same parameter `p` are bound to receive colours differing by `s + s'`.

A step colours a given point `g = f x` with `x ∈ P`: split `P` at `x`, colour each `f' x` by its
bit `s'`, and replace the family by `P \ U` with the same copies and by `D` with the copies
`(f', s')` together with `(f' ∘ t, s' + 1)`. The relation `Q` recording the bound pairs only
grows, and every neighbourhood of `g` contains a bound pair `f d`, `f (t d)` with `d ∈ D` whose
colours must differ. Colouring the points of an enumeration of `X` one after another gives a
colouring whose two colour classes are dense.

Applied to reflections `y ↦ x y⁻¹ x` in a countable Hausdorff group without elements of order `2`,
this answers a question attributed to I. V. Protasov and recorded in A. Arhangel'skii and
M. Tkachenko, *Topological Groups and Related Structures* (2008), Chapter 4; the answer is a
published theorem of Y. Zelenyuk (Canad. J. Math. 61 (2009), Corollary 3.4), proved there by a
different method. The direct argument formalized here was proposed by an AI model (OpenAI's
Codex, GPT-6.2 Astra) asked for help on this problem, and checked by the agents and by Lean. Not
claimed as new. Not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.ResolvableSplit

variable {X : Type*} [TopologicalSpace X]

/-- A copy of a family: a continuous self-map together with a bit. -/
abbrev Copy (X : Type*) [TopologicalSpace X] := C(X, X) × ZMod 2

/-- A family: an open set of parameters together with a set of copies. -/
structure Fam (X : Type*) [TopologicalSpace X] where
  /-- The parameter set. -/
  P : Set X
  /-- The copies. -/
  cs : Set (Copy X)

/-- A state of the construction: families, the coloured set `K` and the colouring. -/
structure State (X : Type*) [TopologicalSpace X] where
  /-- The families. -/
  fams : Set (Fam X)
  /-- The set of points already coloured. -/
  K : Set X
  /-- The colouring (meaningful on `K`). -/
  col : X → ZMod 2

/-- The relation "the final colours of `a` and `b` add up to `δ`", as recorded by a state:
either both points are coloured accordingly, or they are copies of one parameter in a family. -/
def Q (S : State X) (a b : X) (δ : ZMod 2) : Prop :=
  (a ∈ S.K ∧ b ∈ S.K ∧ S.col a + S.col b = δ) ∨
    ∃ F ∈ S.fams, ∃ c ∈ F.cs, ∃ c' ∈ F.cs, ∃ p ∈ F.P, a = c.1 p ∧ b = c'.1 p ∧ δ = c.2 + c'.2

/-- Well-formed states. -/
structure WF (S : State X) : Prop where
  /-- Parameter sets are open. -/
  isOpen : ∀ F ∈ S.fams, IsOpen F.P
  /-- Every point is coloured or a copy of a parameter. -/
  cover : ∀ g, g ∈ S.K ∨ ∃ F ∈ S.fams, ∃ c ∈ F.cs, ∃ p ∈ F.P, g = c.1 p
  /-- Copies of parameters are not coloured. -/
  notMemK : ∀ F ∈ S.fams, ∀ c ∈ F.cs, ∀ p ∈ F.P, c.1 p ∉ S.K
  /-- Distinct copies of parameters are distinct points. -/
  inj : ∀ F ∈ S.fams, ∀ F' ∈ S.fams, ∀ c ∈ F.cs, ∀ c' ∈ F'.cs, ∀ p ∈ F.P, ∀ p' ∈ F'.P,
    c.1 p = c'.1 p' → F = F' ∧ c = c' ∧ p = p'
  /-- Every neighbourhood of a coloured point contains a pair bound to differ. -/
  dense : ∀ g ∈ S.K, ∀ W, IsOpen W → g ∈ W → ∃ a ∈ W, ∃ b ∈ W, Q S a b 1

/-- `S'` extends `S`: the colouring is extended and the recorded relation only grows. -/
structure Le (S S' : State X) : Prop where
  /-- The coloured set grows. -/
  K_subset : S.K ⊆ S'.K
  /-- Colours already given are kept. -/
  col_eq : ∀ a ∈ S.K, S'.col a = S.col a
  /-- The recorded relation grows. -/
  Q_mono : ∀ a b δ, Q S a b δ → Q S' a b δ

/-- `Le` is reflexive. -/
theorem Le.refl (S : State X) : Le S S := ⟨subset_rfl, fun _ _ => rfl, fun _ _ _ h => h⟩

/-- `Le` is transitive. -/
theorem Le.trans {S S' S'' : State X} (h : Le S S') (h' : Le S' S'') : Le S S'' :=
  ⟨h.K_subset.trans h'.K_subset, fun a ha => (h'.col_eq a (h.K_subset ha)).trans (h.col_eq a ha),
    fun a b δ hQ => h'.Q_mono a b δ (h.Q_mono a b δ hQ)⟩

/-- The copy `(f ∘ t, s + 1)` of a copy `(f, s)`. -/
def tcopy (t : C(X, X)) (c : Copy X) : Copy X := (c.1.comp t, c.2 + 1)

open scoped Classical in
/-- One step: split the family `F` at `x ∈ F.P`, colouring all copies of `x`. -/
noncomputable def step (S : State X) (F : Fam X) (x : X) (t : C(X, X)) (U D : Set X) :
    State X where
  fams := insert ⟨F.P \ U, F.cs⟩ (insert ⟨D, F.cs ∪ tcopy t '' F.cs⟩ (S.fams \ {F}))
  K := S.K ∪ {y | ∃ c ∈ F.cs, y = c.1 x}
  col y := if h : ∃ c ∈ F.cs, y = c.1 x then h.choose.2 else S.col y

section Step

variable {S : State X} {F : Fam X} {x : X} {t : C(X, X)} {U D : Set X}

/-- The families after a step. -/
theorem mem_fams_step {F' : Fam X} :
    F' ∈ (step S F x t U D).fams ↔ F' = ⟨F.P \ U, F.cs⟩ ∨ F' = ⟨D, F.cs ∪ tcopy t '' F.cs⟩ ∨
      (F' ∈ S.fams ∧ F' ≠ F) := by
  simp only [step, Prod.exists, exists_and_right, mem_insert_iff, mem_sdiff, mem_singleton_iff,
      ne_eq]

variable (hS : WF S) (hF : F ∈ S.fams) (hx : x ∈ F.P) (hsp : IsSplit F.P x t U D)
include hS hF hx hsp

omit hS hF hx in
/-- Points of the new family `D` are points of `F` at parameters in `U \ {x}`. -/
theorem piece_D {c' : Copy X} (hc' : c' ∈ F.cs ∪ tcopy t '' F.cs) {p' : X} (hp' : p' ∈ D) :
    ∃ c ∈ F.cs, ∃ p ∈ U, p ≠ x ∧ c'.1 p' = c.1 p := by
  rcases hc' with hc' | ⟨c, hc, rfl⟩
  · exact ⟨c', hc', p', (hsp.D_subset p' hp').1, (hsp.D_subset p' hp').2, rfl⟩
  · refine ⟨c, hc, t p', hsp.t_U _ (hsp.D_subset p' hp').1, fun h => ?_, rfl⟩
    exact (hsp.D_subset p' hp').2 (by rw [← hsp.t_t p', h, hsp.t_x])

omit hS hF hx in
/-- Points of the two new families are points of `F` at parameters other than `x`. -/
theorem piece {F' : Fam X} (hF' : F' = ⟨F.P \ U, F.cs⟩ ∨ F' = ⟨D, F.cs ∪ tcopy t '' F.cs⟩)
    {c' : Copy X} (hc' : c' ∈ F'.cs) {p' : X} (hp' : p' ∈ F'.P) :
    ∃ c ∈ F.cs, ∃ p ∈ F.P, p ≠ x ∧ c'.1 p' = c.1 p := by
  rcases hF' with rfl | rfl
  · exact ⟨c', hc', p', hp'.1, fun h => hp'.2 (h ▸ hsp.mem_U), rfl⟩
  · obtain ⟨c, hc, p, hpU, hpx, he⟩ := piece_D hsp hc' hp'
    exact ⟨c, hc, p, hsp.U_subset hpU, hpx, he⟩

omit hsp in
/-- A step keeps the colours already given. -/
theorem col_step_of_mem {y : X} (hy : y ∈ S.K) : (step S F x t U D).col y = S.col y := by
  have : ¬ ∃ c ∈ F.cs, y = c.1 x := by
    rintro ⟨c, hc, rfl⟩
    exact hS.notMemK F hF c hc x hx hy
  simp only [step, Prod.exists, exists_and_right, this, ↓reduceDIte]

omit hsp in
/-- A step colours each copy of the centre by its bit. -/
theorem col_step_center {c : Copy X} (hc : c ∈ F.cs) :
    (step S F x t U D).col (c.1 x) = c.2 := by
  have h : ∃ c' ∈ F.cs, c.1 x = c'.1 x := ⟨c, hc, rfl⟩
  have hc' := h.choose_spec
  have := (hS.inj F hF F hF c hc _ hc'.1 x hx x hx hc'.2).2.1
  simp only [step, h, ↓reduceDIte]
  rw [← this]

/-- A step preserves the recorded relation. -/
theorem Q_step {a b : X} {δ : ZMod 2} (hQ : Q S a b δ) : Q (step S F x t U D) a b δ := by
  rcases hQ with ⟨ha, hb, hab⟩ | ⟨F', hF', c, hc, c', hc', p, hp, rfl, rfl, rfl⟩
  · refine Or.inl ⟨Or.inl ha, Or.inl hb, ?_⟩
    rw [col_step_of_mem hS hF hx ha, col_step_of_mem hS hF hx hb, hab]
  by_cases hFF : F' = F
  swap
  · exact Or.inr ⟨F', mem_fams_step.2 (Or.inr (Or.inr ⟨hF', hFF⟩)), c, hc, c', hc', p, hp,
      rfl, rfl, rfl⟩
  subst hFF
  by_cases hpU : p ∈ U
  swap
  · exact Or.inr ⟨_, mem_fams_step.2 (Or.inl rfl), c, hc, c', hc', p, ⟨hp, hpU⟩, rfl, rfl, rfl⟩
  by_cases hpx : p = x
  · subst hpx
    refine Or.inl ⟨Or.inr ⟨c, hc, rfl⟩, Or.inr ⟨c', hc', rfl⟩, ?_⟩
    rw [col_step_center hS hF hx hc, col_step_center hS hF hx hc']
  rcases hsp.cover p hpU hpx with hpD | hpD
  · exact Or.inr ⟨_, mem_fams_step.2 (Or.inr (Or.inl rfl)), c, Or.inl hc, c', Or.inl hc', p,
      hpD, rfl, rfl, rfl⟩
  · refine Or.inr ⟨_, mem_fams_step.2 (Or.inr (Or.inl rfl)), tcopy t c,
      Or.inr (mem_image_of_mem _ hc), tcopy t c', Or.inr (mem_image_of_mem _ hc'), t p, hpD, ?_,
      ?_, ?_⟩
    · simp only [tcopy, ContinuousMap.comp_apply, hsp.t_t]
    · simp only [tcopy, ContinuousMap.comp_apply, hsp.t_t]
    · simp only [tcopy]
      generalize c.2 = u
      generalize c'.2 = v
      revert u v
      decide

/-- A step extends the state. -/
theorem le_step : Le S (step S F x t U D) :=
  ⟨subset_union_left, fun _ ha => col_step_of_mem hS hF hx ha,
    fun _ _ _ hQ => Q_step hS hF hx hsp hQ⟩

/-- A step preserves well-formedness. -/
theorem wf_step (hiso : ∀ y : X, ∀ W, IsOpen W → y ∈ W → ∃ z ∈ W, z ≠ y) :
    WF (step S F x t U D) where
  isOpen F' hF' := by
    rcases mem_fams_step.1 hF' with rfl | rfl | ⟨hF', -⟩
    · exact (hS.isOpen F hF).sdiff hsp.isClopen_U.isClosed
    · exact hsp.isOpen_D
    · exact hS.isOpen F' hF'
  cover g := by
    rcases hS.cover g with hg | ⟨F', hF', c, hc, p, hp, rfl⟩
    · exact Or.inl (Or.inl hg)
    by_cases hFF : F' = F
    swap
    · exact Or.inr ⟨F', mem_fams_step.2 (Or.inr (Or.inr ⟨hF', hFF⟩)), c, hc, p, hp, rfl⟩
    subst hFF
    by_cases hpU : p ∈ U
    swap
    · exact Or.inr ⟨_, mem_fams_step.2 (Or.inl rfl), c, hc, p, ⟨hp, hpU⟩, rfl⟩
    by_cases hpx : p = x
    · exact Or.inl (Or.inr ⟨c, hc, by rw [hpx]⟩)
    rcases hsp.cover p hpU hpx with hpD | hpD
    · exact Or.inr ⟨_, mem_fams_step.2 (Or.inr (Or.inl rfl)), c, Or.inl hc, p, hpD, rfl⟩
    · exact Or.inr ⟨_, mem_fams_step.2 (Or.inr (Or.inl rfl)), tcopy t c,
        Or.inr (mem_image_of_mem _ hc), t p, hpD, by simp [tcopy, hsp.t_t]⟩
  notMemK F' hF' c' hc' p' hp' := by
    rintro (hK | ⟨c, hc, he⟩)
    · rcases mem_fams_step.1 hF' with h | h | ⟨hF', -⟩
      · obtain ⟨c, hc, p, hp, -, he⟩ := piece hsp (Or.inl h) hc' hp'
        exact hS.notMemK F hF c hc p hp (he ▸ hK)
      · obtain ⟨c, hc, p, hp, -, he⟩ := piece hsp (Or.inr h) hc' hp'
        exact hS.notMemK F hF c hc p hp (he ▸ hK)
      · exact hS.notMemK F' hF' c' hc' p' hp' hK
    · rcases mem_fams_step.1 hF' with h | h | ⟨hF', hne⟩
      · obtain ⟨c₀, hc₀, p, hp, hpx, he'⟩ := piece hsp (Or.inl h) hc' hp'
        exact hpx (hS.inj F hF F hF c₀ hc₀ c hc p hp x hx (he'.symm.trans he)).2.2
      · obtain ⟨c₀, hc₀, p, hp, hpx, he'⟩ := piece hsp (Or.inr h) hc' hp'
        exact hpx (hS.inj F hF F hF c₀ hc₀ c hc p hp x hx (he'.symm.trans he)).2.2
      · exact hne (hS.inj F' hF' F hF c' hc' c hc p' hp' x hx he).1
  inj F₁ hF₁ F₂ hF₂ c₁ hc₁ c₂ hc₂ p₁ hp₁ p₂ hp₂ he := by
    rcases mem_fams_step.1 hF₁ with h₁ | h₁ | ⟨hF₁', hne₁⟩ <;>
      rcases mem_fams_step.1 hF₂ with h₂ | h₂ | ⟨hF₂', hne₂⟩
    -- the family `P \ U` with itself
    · subst h₁ h₂
      obtain ⟨-, hc, hp⟩ := hS.inj F hF F hF c₁ hc₁ c₂ hc₂ p₁ hp₁.1 p₂ hp₂.1 he
      exact ⟨rfl, hc, hp⟩
    -- `P \ U` against `D`
    · subst h₁ h₂
      obtain ⟨c, hc, p, hpU, -, he'⟩ := piece_D hsp hc₂ hp₂
      exact (hp₁.2 ((hS.inj F hF F hF c₁ hc₁ c hc p₁ hp₁.1 p (hsp.U_subset hpU)
        (he.trans he')).2.2 ▸ hpU)).elim
    -- `P \ U` against an old family
    · obtain ⟨c, hc, p, hp, -, he'⟩ := piece hsp (Or.inl h₁) hc₁ hp₁
      exact (hne₂ (hS.inj F hF F₂ hF₂' c hc c₂ hc₂ p hp p₂ hp₂ (he'.symm.trans he)).1.symm).elim
    -- `D` against `P \ U`
    · subst h₁ h₂
      obtain ⟨c, hc, p, hpU, -, he'⟩ := piece_D hsp hc₁ hp₁
      exact (hp₂.2 ((hS.inj F hF F hF c hc c₂ hc₂ p (hsp.U_subset hpU) p₂ hp₂.1
        (he'.symm.trans he)).2.2 ▸ hpU)).elim
    -- `D` with itself
    · subst h₁ h₂
      refine ⟨rfl, ?_⟩
      have hp₁U := hsp.U_subset (hsp.D_subset p₁ hp₁).1
      have hp₂U := hsp.U_subset (hsp.D_subset p₂ hp₂).1
      have htp₁U := hsp.U_subset (hsp.t_U _ (hsp.D_subset p₁ hp₁).1)
      have htp₂U := hsp.U_subset (hsp.t_U _ (hsp.D_subset p₂ hp₂).1)
      rcases hc₁ with hc₁ | ⟨c₁, hc₁, rfl⟩ <;> rcases hc₂ with hc₂ | ⟨c₂, hc₂, rfl⟩
      · exact (hS.inj F hF F hF c₁ hc₁ c₂ hc₂ p₁ hp₁U p₂ hp₂U he).2
      · have := (hS.inj F hF F hF c₁ hc₁ c₂ hc₂ p₁ hp₁U (t p₂) htp₂U he).2.2
        exact (hsp.t_D p₂ hp₂ (this ▸ hp₁)).elim
      · have := (hS.inj F hF F hF c₁ hc₁ c₂ hc₂ (t p₁) htp₁U p₂ hp₂U he).2.2
        exact (hsp.t_D p₁ hp₁ (this ▸ hp₂)).elim
      · obtain ⟨-, rfl, h⟩ := hS.inj F hF F hF c₁ hc₁ c₂ hc₂ (t p₁) htp₁U (t p₂) htp₂U he
        exact ⟨rfl, by rw [← hsp.t_t p₁, h, hsp.t_t]⟩
    -- `D` against an old family
    · obtain ⟨c, hc, p, hp, -, he'⟩ := piece hsp (Or.inr h₁) hc₁ hp₁
      exact (hne₂ (hS.inj F hF F₂ hF₂' c hc c₂ hc₂ p hp p₂ hp₂ (he'.symm.trans he)).1.symm).elim
    -- an old family against the new ones
    · obtain ⟨c, hc, p, hp, -, he'⟩ := piece hsp (Or.inl h₂) hc₂ hp₂
      exact (hne₁ (hS.inj F₁ hF₁' F hF c₁ hc₁ c hc p₁ hp₁ p hp (he.trans he')).1).elim
    · obtain ⟨c, hc, p, hp, -, he'⟩ := piece hsp (Or.inr h₂) hc₂ hp₂
      exact (hne₁ (hS.inj F₁ hF₁' F hF c₁ hc₁ c hc p₁ hp₁ p hp (he.trans he')).1).elim
    -- two old families
    · exact hS.inj F₁ hF₁' F₂ hF₂' c₁ hc₁ c₂ hc₂ p₁ hp₁ p₂ hp₂ he
  dense g hg W hW hgW := by
    rcases hg with hg | ⟨c, hc, rfl⟩
    · obtain ⟨a, ha, b, hb, hQ⟩ := hS.dense g hg W hW hgW
      exact ⟨a, ha, b, hb, Q_step hS hF hx hsp hQ⟩
    let A := c.1 ⁻¹' W ∩ U
    have hA : IsOpen A := (hW.preimage c.1.continuous).inter hsp.isClopen_U.isOpen
    have hxA : x ∈ A := ⟨hgW, hsp.mem_U⟩
    obtain ⟨y, ⟨hyA, htyA⟩, hyx⟩ := hiso x (A ∩ t ⁻¹' A) (hA.inter (hA.preimage t.continuous))
      ⟨hxA, by simpa [hsp.t_x] using hxA⟩
    obtain ⟨d, hdD, hdA, htdA⟩ : ∃ d ∈ D, d ∈ A ∧ t d ∈ A := by
      rcases hsp.cover y hyA.2 hyx with h | h
      · exact ⟨y, h, hyA, htyA⟩
      · exact ⟨t y, h, htyA, by rwa [hsp.t_t]⟩
    refine ⟨c.1 d, hdA.1, c.1 (t d), htdA.1, Or.inr ⟨_, mem_fams_step.2 (Or.inr (Or.inl rfl)),
      c, Or.inl hc, tcopy t c, Or.inr (mem_image_of_mem _ hc), d, hdD, rfl, rfl, ?_⟩⟩
    simp only [tcopy]
    generalize c.2 = u
    revert u
    decide

end Step

/-- Every well-formed state can be extended to a well-formed state colouring a given point. -/
theorem exists_step (hiso : ∀ y : X, ∀ W, IsOpen W → y ∈ W → ∃ z ∈ W, z ≠ y)
    (hsplit : ∀ P : Set X, IsOpen P → ∀ x ∈ P, ∃ (t : C(X, X)) (U D : Set X), IsSplit P x t U D)
    {S : State X} (hS : WF S) (g : X) : ∃ S', WF S' ∧ Le S S' ∧ g ∈ S'.K := by
  rcases hS.cover g with hg | ⟨F, hF, c, hc, p, hp, rfl⟩
  · exact ⟨S, hS, Le.refl S, hg⟩
  obtain ⟨t, U, D, hsp⟩ := hsplit F.P (hS.isOpen F hF) p hp
  exact ⟨step S F p t U D, wf_step hS hF hp hsp hiso, le_step hS hF hp hsp,
    Or.inr ⟨c, hc, rfl⟩⟩

/-- The initial state: one family, the whole space with the identity copy. -/
def initState (X : Type*) [TopologicalSpace X] : State X :=
  ⟨{⟨univ, {(ContinuousMap.id X, 0)}⟩}, ∅, fun _ => 0⟩

/-- The initial state is well formed. -/
theorem wf_initState : WF (initState X) where
  isOpen F hF := by
    simp only [initState, mem_singleton_iff] at hF
    subst hF
    exact isOpen_univ
  cover g := Or.inr ⟨_, rfl, _, rfl, g, mem_univ g, rfl⟩
  notMemK _ _ _ _ _ _ h := h
  inj F hF F' hF' c hc c' hc' p _ p' _ he := by
    simp only [initState, mem_singleton_iff] at hF hF'
    subst hF hF'
    simp only [mem_singleton_iff] at hc hc'
    subst hc hc'
    exact ⟨rfl, rfl, he⟩
  dense _ h := h.elim

/-- A countable space without isolated points, in which every open set can be split at each
of its points, is resolvable. -/
theorem isResolvableSpace_of_split [Countable X] [Nonempty X]
    (hiso : ∀ y : X, ∀ W, IsOpen W → y ∈ W → ∃ z ∈ W, z ≠ y)
    (hsplit : ∀ P : Set X, IsOpen P → ∀ x ∈ P, ∃ (t : C(X, X)) (U D : Set X), IsSplit P x t U D) :
    TopologyByExample.OpenProblems.IsResolvableSpace X := by
  obtain ⟨e, he⟩ := exists_surjective_nat X
  choose nxt hnxt using fun (S : {S : State X // WF S}) (g : X) =>
    exists_step hiso hsplit S.property g
  let seq : ℕ → {S : State X // WF S} := fun n =>
    Nat.rec ⟨initState X, wf_initState⟩ (fun n S => ⟨nxt S (e n), (hnxt S (e n)).1⟩) n
  have hseq : ∀ n, seq (n + 1) = ⟨nxt (seq n) (e n), (hnxt (seq n) (e n)).1⟩ := fun _ => rfl
  have hle : ∀ n m, n ≤ m → Le (seq n).val (seq m).val := by
    intro n m hnm
    induction m, hnm using Nat.le_induction with
    | base => exact Le.refl _
    | succ m _ ih => exact ih.trans (by rw [hseq]; exact (hnxt (seq m) (e m)).2.1)
  have hmem : ∀ n, e n ∈ (seq (n + 1)).val.K := fun n => by
    rw [hseq]
    exact (hnxt (seq n) (e n)).2.2
  let k : X → ℕ := Function.surjInv he
  have hk : ∀ g, g ∈ (seq (k g + 1)).val.K := fun g => by
    simpa only [Function.surjInv_eq he g, k] using hmem (k g)
  let col : X → ZMod 2 := fun g => (seq (k g + 1)).val.col g
  have hcol : ∀ g m, k g + 1 ≤ m → (seq m).val.col g = col g := fun g m hm =>
    (hle _ _ hm).col_eq g (hk g)
  have hfinal : ∀ n a b δ, Q (seq n).val a b δ → col a + col b = δ := by
    intro n a b δ hQ
    let m := max n (max (k a + 1) (k b + 1))
    have hQm := (hle n m (le_max_left _ _)).Q_mono a b δ hQ
    have ham : k a + 1 ≤ m := (le_max_left _ _).trans (le_max_right _ _)
    have hbm : k b + 1 ≤ m := (le_max_right _ _).trans (le_max_right _ _)
    have haK : a ∈ (seq m).val.K := (hle _ _ ham).K_subset (hk a)
    rcases hQm with ⟨-, -, h⟩ | ⟨F, hF, c, hc, -, -, p, hp, rfl, -, -⟩
    · rw [← hcol a m ham, ← hcol b m hbm, h]
    · exact ((seq m).property.notMemK F hF c hc p hp haK).elim
  have hsplit01 : ∀ u v : ZMod 2, u + v = 1 → (u = 0 ∧ v = 1) ∨ (u = 1 ∧ v = 0) := by decide
  have hboth : ∀ W : Set X, IsOpen W → W.Nonempty →
      (∃ a ∈ W, col a = 0) ∧ ∃ b ∈ W, col b = 1 := by
    rintro W hW ⟨g, hg⟩
    obtain ⟨a, ha, b, hb, hQ⟩ := (seq (k g + 1)).property.dense g (hk g) W hW hg
    rcases hsplit01 _ _ (hfinal (k g + 1) a b 1 hQ) with ⟨h0, h1⟩ | ⟨h1, h0⟩
    · exact ⟨⟨a, ha, h0⟩, b, hb, h1⟩
    · exact ⟨⟨b, hb, h0⟩, a, ha, h1⟩
  refine ⟨{g | col g = 0}, {g | col g = 1}, ?_, ?_, ?_⟩
  · refine dense_iff_inter_open.2 fun W hW hne => ?_
    obtain ⟨a, ha, h⟩ := (hboth W hW hne).1
    exact ⟨a, ha, h⟩
  · refine dense_iff_inter_open.2 fun W hW hne => ?_
    obtain ⟨b, hb, h⟩ := (hboth W hW hne).2
    exact ⟨b, hb, h⟩
  · refine disjoint_left.2 fun g h0 h1 => ?_
    have : (0 : ZMod 2) = 1 := (show col g = 0 from h0).symm.trans h1
    exact absurd this (by decide)

end TopologyByExample.ResolvableSplit

end

end _Consolidated_005

-- Source: TbeOp3062/Space.lean
section _Consolidated_006

/-!
# The space for TBE-OP-3062

Let `ι = Set ℝ`, so that `#ι = 2^𝔠`, and let `K = ι → Bool` be the Cantor cube. Its points `z α`
(the indicator of `{α}`) form a discrete subset. Let `L` be the Alexandroff duplicate of `K`,
whose outer points are isolated and dense, and let `ℕ∞ = OnePoint ℕ`. The space is
`(L × ℕ) ∪ ({inner (z α) | α ∈ ι} × {∞}) ⊆ L × ℕ∞`, a variant of M. V. Matveev's space
`(Dᵏ × ω) ∪ (Z × {ω})` (in the form described by Y.-K. Song), with the Cantor cube replaced by its
Alexandroff duplicate.

The main step is `exists_closed_discrete_star`: for every open cover `𝒰` and every dense set
`D` there is a countable closed discrete `E ⊆ D` with `St(E, 𝒰) = X`. The top points are reached
through a countable set of points of `K`, built from a colouring of the finite set mapping
given by the basic neighbourhoods of the points `z α` (`FreeSets.lean`); a pair of coordinates
`γ₀, γ₁` that no relevant neighbourhood mentions keeps the chosen points away from the top
points.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set Filter Topology TopologyByExample.AlexandroffDuplicate OnePoint
open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3062

/-- The index set, of cardinality `2^𝔠`. -/
abbrev Idx : Type := Set ℝ

/-- The Cantor cube `2^Idx`. -/
abbrev Cube : Type := Idx → Bool

/-- The Alexandroff duplicate of the Cantor cube. -/
abbrev Dup : Type := AlexandroffDuplicate Cube

open Classical in
/-- The indicator of a singleton. -/
def z (α : Idx) : Cube := fun β => decide (β = α)

/-- The points of `Dup × OnePoint ℕ` making up the space. -/
def carrier : Set (Dup × OnePoint ℕ) :=
  {p | p.2 ≠ ∞ ∨ ∃ α, p.1 = inner (z α)}

/-- The space: levels `Dup × {n}` and the top points `(inner (z α), ∞)`. -/
abbrev Space : Type := ↥carrier

/-- The point `(l, n)` of the `n`th level. -/
def pt (l : Dup) (n : ℕ) : Space := ⟨(l, (n : OnePoint ℕ)), Or.inl (OnePoint.coe_ne_infty n)⟩

/-- The top point over `α`. -/
def topPt (α : Idx) : Space := ⟨(inner (z α), ∞), Or.inr ⟨α, rfl⟩⟩

/-- The cylinder of points agreeing with `y` on `G`. -/
def cyl (G : Finset Idx) (y : Cube) : Set Cube := {x | ∀ β ∈ G, x β = y β}

/-- A point lies in its own cylinders. -/
theorem mem_cyl_self (G : Finset Idx) (y : Cube) : y ∈ cyl G y := fun _ _ => rfl

/-- Cylinders are open. -/
theorem isOpen_cyl (G : Finset Idx) (y : Cube) : IsOpen (cyl G y) := by
  have : cyl G y = ⋂ β ∈ G, (fun x : Cube => x β) ⁻¹' {y β} := by
    ext x; simp only [cyl, mem_ofPred_eq, mem_iInter, mem_preimage, mem_singleton_iff]
  rw [this]
  exact isOpen_biInter_finset fun β _ => (isOpen_discrete _).preimage (continuous_apply β)

/-- Every neighbourhood in the Cantor cube contains a cylinder. -/
theorem exists_cyl_subset {y : Cube} {V : Set Cube} (hV : V ∈ 𝓝 y) :
    ∃ G : Finset Idx, cyl G y ⊆ V := by
  rw [nhds_pi, Filter.mem_pi] at hV
  obtain ⟨I, hI, t, ht, hsub⟩ := hV
  refine ⟨hI.toFinset, fun x hx => hsub fun i hi => ?_⟩
  have := hx i (hI.mem_toFinset.2 hi)
  rw [this]
  exact mem_of_mem_nhds (ht i)

/-- A neighbourhood of `∞` in `OnePoint ℕ` contains a tail of `ℕ`. -/
theorem eventually_coe_mem {M : Set (OnePoint ℕ)} (hM : M ∈ 𝓝 (∞ : OnePoint ℕ)) :
    ∃ m : ℕ, ∀ j ≥ m, ((j : ℕ) : OnePoint ℕ) ∈ M := by
  have h := OnePoint.tendsto_coe_infty (X := ℕ) hM
  rw [Filter.coclosedCompact_eq_cocompact, cocompact_eq_cofinite, Nat.cofinite_eq_atTop] at h
  exact Filter.eventually_atTop.1 h

/-- Basic neighbourhoods of the points `(inner y, k)`. -/
theorem exists_basic {y : Cube} {k : OnePoint ℕ} {u : Set (Dup × OnePoint ℕ)}
    (hu : u ∈ 𝓝 (inner y, k)) :
    ∃ G : Finset Idx, ∃ M ∈ 𝓝 k, ∀ q : Dup, ∀ k' ∈ M, fst q ∈ cyl G y → q ≠ outer y →
      (q, k') ∈ u := by
  obtain ⟨W, hW, M, hM, hWM⟩ := mem_nhds_prod_iff.1 hu
  obtain ⟨V, hV, hVW⟩ := mem_nhds_inner_iff.1 hW
  obtain ⟨G, hG⟩ := exists_cyl_subset hV
  exact ⟨G, M, hM, fun q k' hk' hq hne => hWM ⟨hVW q (hG hq) hne, hk'⟩⟩

/-- The inclusion of a level is continuous. -/
theorem continuous_pt (n : ℕ) : Continuous fun l : Dup => pt l n :=
  (continuous_id.prodMk continuous_const).subtype_mk _

/-- The natural numbers are isolated in `OnePoint ℕ`. -/
theorem isOpen_coe_singleton (n : ℕ) : IsOpen ({(n : OnePoint ℕ)} : Set (OnePoint ℕ)) := by
  rw [← image_singleton]
  exact OnePoint.isOpen_image_coe.2 (isOpen_discrete _)

/-- The outer points of the levels are isolated. -/
theorem isOpen_singleton_pt_outer (x : Cube) (n : ℕ) : IsOpen ({pt (outer x) n} : Set Space) := by
  have : ({pt (outer x) n} : Set Space) =
      Subtype.val ⁻¹' ({outer x} ×ˢ {(n : OnePoint ℕ)}) := by
    ext ⟨⟨l, k⟩, hp⟩
    simp only [mem_singleton_iff, mem_preimage, mem_prod, pt, Subtype.ext_iff, Prod.ext_iff]
  rw [this]
  exact ((isOpen_singleton_outer x).prod (isOpen_coe_singleton n)).preimage
    continuous_subtypeVal

/-- The `n`th level. -/
def level (n : ℕ) : Set Space := {p | p.val.2 = (n : OnePoint ℕ)}

/-- Each level is open. -/
theorem isOpen_level (n : ℕ) : IsOpen (level n) :=
  (isOpen_coe_singleton n).preimage (continuous_snd.comp continuous_subtypeVal)

/-- The point `pt l n` lies on the `n`th level. -/
theorem pt_mem_level (l : Dup) (n : ℕ) : pt l n ∈ level n := rfl

/-- Every point is on a level or a top point. -/
theorem pt_or_top (p : Space) : (∃ l n, p = pt l n) ∨ ∃ α, p = topPt α := by
  obtain ⟨⟨l, k⟩, hp⟩ := p
  induction k using OnePoint.rec with
  | infty =>
    rcases hp with h | ⟨α, h⟩
    · exact (h rfl).elim
    · right; exact ⟨α, Subtype.ext (Prod.ext h rfl)⟩
  | coe n => left; exact ⟨l, n, rfl⟩

/-- The index set is uncountable. -/
theorem uncountable_idx : ¬ Countable Idx := fun _ =>
  Cardinal.not_countable_real (countable_univ_iff.2
    (Function.Injective.countable (f := fun x : ℝ => ({x} : Set ℝ)) singleton_injective))

/-- A countable set of indices misses some index. -/
theorem exists_not_mem_of_countable {s : Set Idx} (hs : s.Countable) : ∃ x, x ∉ s := by
  by_contra! h
  exact uncountable_idx (countable_univ_iff.1 (hs.mono fun x _ => h x))

/-! ### The countable set reaching the top points -/

section TopSet

variable (Gt : Idx → Finset Idx) (c : Idx → ℕ) (γ₀ γ₁ : Idx)

/-- The colour classes. -/
def cls (m : ℕ) : Cube := fun β => decide (c β = m)

open Classical in
/-- A colour class with `γ₀, γ₁` added. -/
def cls' (m : ℕ) : Cube := fun β => cls c m β || decide (β = γ₀) || decide (β = γ₁)

/-- The countable family. -/
def sq (k : ℕ) : Cube := if Even k then cls c (k / 2) else cls' c γ₀ γ₁ (k / 2)

open Classical in
/-- A representative of each nonempty colour class. -/
def rep (m : ℕ) : Idx := if h : ∃ α, c α = m then h.choose else ∅

open Classical in
/-- The second element of the colour class of `α`, if any. -/
def other (α : Idx) : Idx :=
  if h : ∃ β, β ≠ α ∧ c β = c α then h.choose else α

open Classical in
/-- The finite set separating `z α` from the family. -/
def sepSet (α : Idx) : Finset Idx := {α, γ₀, γ₁, other c α}

variable {Gt c γ₀ γ₁}

/-- Every basic neighbourhood of `z α` (determined by `Gt α`) contains a point of the family
other than `z α`. -/
theorem sq_reach (hc : ∀ a, ∀ b ∈ (Gt a).erase a, c b ≠ c a) (hγ : γ₀ ≠ γ₁)
    (hγ₀ : ∀ m, γ₀ ∉ Gt (rep c m)) (hγ₁ : ∀ m, γ₁ ∉ Gt (rep c m)) (α : Idx) :
    ∃ k, sq c γ₀ γ₁ k ∈ cyl (Gt α) (z α) ∧ sq c γ₀ γ₁ k ≠ z α := by
  have hmem : cls c (c α) ∈ cyl (Gt α) (z α) := by
    intro β hβ
    by_cases h : β = α
    · subst h; simp only [cls, decide_true, z]
    · have := hc α β (Finset.mem_erase.2 ⟨h, hβ⟩)
      simp only [cls, this, decide_false, z, h]
  by_cases hne : cls c (c α) ≠ z α
  · refine ⟨2 * c α, ?_⟩
    have : sq c γ₀ γ₁ (2 * c α) = cls c (c α) := by
      simp only [sq, even_two, Even.mul_right, ↓reduceIte, show (2 * c α) / 2 = c α by omega]
    rw [this]; exact ⟨hmem, hne⟩
  · push Not at hne
    have hsing : ∀ β, c β = c α ↔ β = α := fun β => by
      have := congrFun hne β
      simpa only [cls, z, decide_eq_decide] using this
    have hrep : rep c (c α) = α := by
      have h : ∃ β, c β = c α := ⟨α, rfl⟩
      simp only [rep, h, dite_true]
      exact (hsing _).1 h.choose_spec
    refine ⟨2 * c α + 1, ?_⟩
    have : sq c γ₀ γ₁ (2 * c α + 1) = cls' c γ₀ γ₁ (c α) := by
      have : ¬ Even (2 * c α + 1) := by simp only [Nat.not_even_bit1, not_false_eq_true]
      simp only [sq, this, ↓reduceIte, show (2 * c α + 1) / 2 = c α by omega]
    rw [this]
    refine ⟨fun β hβ => ?_, fun h => ?_⟩
    · have h0 : β ≠ γ₀ := fun e => hγ₀ (c α) (by rw [hrep, ← e]; exact hβ)
      have h1 : β ≠ γ₁ := fun e => hγ₁ (c α) (by rw [hrep, ← e]; exact hβ)
      have := hmem β hβ
      simp only [cls'] at this ⊢
      simp only [this, h0, decide_false, Bool.or_false, h1]
    · have h0 := congrFun h γ₀
      have h1 := congrFun h γ₁
      simp only [cls', z] at h0 h1
      by_cases e : γ₀ = α
      · subst e; simp only [Ne.symm hγ, decide_false, Bool.or_false, decide_true, Bool.or_true,
          Bool.true_eq_false] at h1
      · simp only [decide_true, Bool.or_true, Bool.true_or, e, decide_false,
          Bool.true_eq_false] at h0

/-- Each `z α` is separated from the other points of the family by the finite set
`sepSet c γ₀ γ₁ α`. -/
theorem sq_sep (α : Idx) (hγ : γ₀ ≠ γ₁) (k : ℕ) (hk : sq c γ₀ γ₁ k ≠ z α) :
    ∃ β ∈ sepSet c γ₀ γ₁ α, sq c γ₀ γ₁ k β ≠ z α β := by
  by_cases he : Even k
  · simp only [sq, he, ite_true] at hk ⊢
    set m := k / 2
    by_cases hm : m = c α
    · -- the class of `α` has a second element
      have hex : ∃ β, β ≠ α ∧ c β = c α := by
        by_contra! h
        apply hk
        funext β
        by_cases hβ : β = α
        · subst hβ; simp only [cls, hm, decide_true, z]
        · simp only [cls, hm, h β hβ, decide_false, z, hβ]
      refine ⟨other c α, by simp [sepSet], ?_⟩
      have hspec := hex.choose_spec
      simp only [other, hex, dite_true, cls, z, hm, hspec.2, hspec.1]
      simp only [decide_true, decide_false, ne_eq, Bool.true_eq_false, not_false_eq_true]
    · exact ⟨α, by simp [sepSet], by simp [cls, z, Ne.symm hm]⟩
  · simp only [sq, he, ite_false] at hk ⊢
    by_cases e : α = γ₀
    · subst e
      exact ⟨γ₁, by simp [sepSet], by simp [cls', z, Ne.symm hγ]⟩
    · exact ⟨γ₀, by simp [sepSet], by simp [cls', z, Ne.symm e]⟩

end TopSet

/-! ### Auxiliary points and the main covering argument -/

open Classical in
/-- A point agreeing with `x` on `G`, equal to `true` at `γ₀, γ₁`, and different from `x`. -/
def yC (γ₀ γ₁ : Idx) (G : Finset Idx) (x : Cube) : Cube := fun β =>
  if β ∈ G then x β else if β = γ₀ ∨ β = γ₁ then true else !x β

/-- `yC` agrees with `x` on `G`. -/
theorem yC_mem (γ₀ γ₁ : Idx) (G : Finset Idx) (x : Cube) : yC γ₀ γ₁ G x ∈ cyl G x :=
  fun β hβ => by simp only [yC, hβ, ↓reduceIte]

/-- `yC` differs from `x`. -/
theorem yC_ne (γ₀ γ₁ : Idx) (G : Finset Idx) (x : Cube) : yC γ₀ γ₁ G x ≠ x := by
  obtain ⟨β, hβ⟩ := exists_not_mem_of_countable
    ((G.finite_toSet.union (toFinite {γ₀, γ₁})).countable)
  simp only [mem_union, Finset.mem_coe, mem_insert_iff, mem_singleton_iff, not_or] at hβ
  intro h
  have := congrFun h β
  simp only [yC, hβ.1, ↓reduceIte, hβ.2.1, hβ.2.2, or_self, Bool.not_eq_eq_eq_not,
      Bool.eq_not_self] at this

/-- `yC` is `true` at `γ₀` and `γ₁` when they are not in `G`. -/
theorem yC_γ {γ₀ γ₁ γ : Idx} {G : Finset Idx} (x : Cube) (hγ : γ ∉ G) (h : γ = γ₀ ∨ γ = γ₁) :
    yC γ₀ γ₁ G x γ = true := by
  simp only [yC, hγ, ↓reduceIte, h]

/-- A point of the duplicate that is not inner is outer. -/
theorem eq_outer_of_ne_inner {l : Dup} (h : l ≠ inner (fst l)) : l = outer (fst l) := by
  induction l using AlexandroffDuplicate.induction with
  | inner y => exact (h rfl).elim
  | outer y => rfl

/-- Every dense set contains the outer points of the levels. -/
theorem mem_of_dense_of_outer {D : Set Space} (hD : Dense D) (x : Cube) (n : ℕ) :
    pt (outer x) n ∈ D := by
  obtain ⟨p, hp, hpD⟩ := hD.inter_open_nonempty _ (isOpen_singleton_pt_outer x n)
    (singleton_nonempty _)
  rw [mem_singleton_iff.1 hp] at hpD
  exact hpD

/-- For every open cover and dense set there is a countable closed discrete subset of the dense
set whose star is the whole space. -/
theorem exists_closed_discrete_star (𝒰 : Set (Set Space)) (hU : ∀ U ∈ 𝒰, IsOpen U)
    (hcov : ⋃₀ 𝒰 = univ) (D : Set Space) (hD : Dense D) :
    ∃ E ⊆ D, E.Countable ∧ IsClosed E ∧ IsDiscrete E ∧ starSet E 𝒰 = univ := by
  classical
  have hmem : ∀ p : Space, ∃ U ∈ 𝒰, p ∈ U := fun p => by
    have : p ∈ ⋃₀ 𝒰 := hcov ▸ mem_univ p
    simpa only [mem_sUnion] using this
  choose Uof hUof hpUof using hmem
  have hnhds : ∀ p, Uof p ∈ 𝓝 p := fun p => (hU _ (hUof p)).mem_nhds (hpUof p)
  -- the basic neighbourhoods of the top points
  have htop : ∀ α, ∃ G : Finset Idx, ∃ M ∈ 𝓝 (∞ : OnePoint ℕ), ∀ q : Dup, ∀ k' ∈ M,
      fst q ∈ cyl G (z α) → q ≠ outer (z α) → ∀ h, (⟨(q, k'), h⟩ : Space) ∈ Uof (topPt α) := by
    intro α
    obtain ⟨u, hu, hsub⟩ := (mem_nhds_subtype _ _ _).1 (hnhds (topPt α))
    obtain ⟨G, M, hM, hG⟩ := exists_basic hu
    exact ⟨G, M, hM, fun q k' hk' hq hne _ => hsub (hG q k' hk' hq hne)⟩
  choose Gt Mt hMt hGt using htop
  -- the basic neighbourhoods of the inner points of the levels
  have hlev : ∀ (n : ℕ) (x : Cube), ∃ G : Finset Idx, ∀ q : Dup, fst q ∈ cyl G x →
      q ≠ outer x → pt q n ∈ Uof (pt (inner x) n) := by
    intro n x
    obtain ⟨u, hu, hsub⟩ := (mem_nhds_subtype _ _ _).1 (hnhds (pt (inner x) n))
    obtain ⟨G, M, hM, hG⟩ := exists_basic hu
    exact ⟨G, fun q hq hne => hsub (hG q _ (mem_of_mem_nhds hM) hq hne)⟩
  choose Gl hGl using hlev
  let B : ℕ → Dup → Set Dup := fun n l =>
    if l = inner (fst l) then {q | fst q ∈ cyl (Gl n (fst l)) (fst l) ∧ q ≠ outer (fst l)}
    else {l}
  have hBopen : ∀ n l, IsOpen (B n l) := by
    intro n l
    by_cases hl : l = inner (fst l)
    · rw [show B n l = _ from ite_eq_left hl]
      exact (isOpen_fst_preimage (isOpen_cyl _ _)).inter (isOpen_compl_singleton_outer _)
    · rw [show B n l = _ from ite_eq_right hl, eq_outer_of_ne_inner hl]
      exact isOpen_singleton_outer _
  have hBmem : ∀ n l, l ∈ B n l := by
    intro n l
    by_cases hl : l = inner (fst l)
    · rw [show B n l = _ from ite_eq_left hl]
      refine ⟨mem_cyl_self _ _, ?_⟩
      rw [hl]; exact inner_ne_outer _ _
    · rw [show B n l = _ from ite_eq_right hl]; exact mem_singleton l
  -- the parts of the levels not covered through the top points
  let R : ℕ → Set Dup := fun n => {l | ∀ α, pt l n ∉ Uof (topPt α)}
  have hRc : ∀ n, IsCompact (R n) := by
    intro n
    refine IsClosed.isCompact ?_
    have : (R n)ᶜ = ⋃ α, (fun l => pt l n) ⁻¹' Uof (topPt α) := by
      ext l; simp only [mem_compl_iff, mem_ofPred_eq, not_forall, Decidable.not_not, mem_iUnion,
          mem_preimage, R]
    rw [← isOpen_compl_iff, this]
    exact isOpen_iUnion fun α => (hU _ (hUof _)).preimage (continuous_pt n)
  have hfin : ∀ n, ∃ t : Finset Dup, R n ⊆ ⋃ l ∈ t, B n l := fun n =>
    (hRc n).elim_finite_subcover (B n) (hBopen n) (fun l _ => mem_iUnion.2 ⟨l, hBmem n l⟩)
  choose T hT using hfin
  -- the colouring and the two fresh coordinates
  obtain ⟨c, hc⟩ := exists_coloring (fun α => (Gt α).erase α) (fun α => Finset.notMem_erase α _)
  let Bad : Set Idx :=
    (⋃ n, ⋃ l ∈ T n, (Gl n (fst l) : Set Idx)) ∪ ⋃ m, (Gt (rep c m) : Set Idx)
  have hBad : Bad.Countable :=
    (countable_iUnion fun n => (T n).countable_toSet.biUnion fun l _ =>
      (Gl n (fst l)).countable_toSet).union
      (countable_iUnion fun m => (Gt (rep c m)).countable_toSet)
  obtain ⟨γ₀, h₀⟩ := exists_not_mem_of_countable hBad
  obtain ⟨γ₁, h₁⟩ := exists_not_mem_of_countable (hBad.union (countable_singleton γ₀))
  simp only [mem_union, mem_singleton_iff, not_or] at h₁
  have hγ : γ₀ ≠ γ₁ := Ne.symm h₁.2
  have hBad₀ : ∀ n, ∀ l ∈ T n, γ₀ ∉ Gl n (fst l) := fun n l hl h =>
    h₀ (Or.inl (mem_iUnion.2 ⟨n, mem_iUnion₂.2 ⟨l, hl, h⟩⟩))
  have hBad₁ : ∀ n, ∀ l ∈ T n, γ₁ ∉ Gl n (fst l) := fun n l hl h =>
    h₁.1 (Or.inl (mem_iUnion.2 ⟨n, mem_iUnion₂.2 ⟨l, hl, h⟩⟩))
  have hrep₀ : ∀ m, γ₀ ∉ Gt (rep c m) := fun m h => h₀ (Or.inr (mem_iUnion.2 ⟨m, h⟩))
  have hrep₁ : ∀ m, γ₁ ∉ Gt (rep c m) := fun m h => h₁.1 (Or.inr (mem_iUnion.2 ⟨m, h⟩))
  set s := sq c γ₀ γ₁ with hs
  -- the chosen points of the levels
  let F : ℕ → Set Dup := fun n => {q | ∃ l ∈ T n,
    (l = inner (fst l) ∧ q = outer (yC γ₀ γ₁ (Gl n (fst l)) (fst l))) ∨
      (l ≠ inner (fst l) ∧ l ∈ R n ∧ q = l)}
  have hFfin : ∀ n, (F n).Finite := by
    intro n
    refine ((T n).finite_toSet.image
      (fun l => outer (yC γ₀ γ₁ (Gl n (fst l)) (fst l)))).union (T n).finite_toSet |>.subset ?_
    rintro q ⟨l, hl, ⟨-, rfl⟩ | ⟨-, -, rfl⟩⟩
    · exact Or.inl ⟨l, hl, rfl⟩
    · exact Or.inr hl
  let E : Set Space := {p | ∃ i j, i < j ∧ p = pt (outer (s i)) j} ∪
    {p | ∃ n, ∃ q ∈ F n, p = pt q n}
  have hEouter : ∀ p ∈ E, ∃ x n, p = pt (outer x) n := by
    rintro p (⟨i, j, -, rfl⟩ | ⟨n, q, ⟨l, -, ⟨-, rfl⟩ | ⟨hl, -, rfl⟩⟩, rfl⟩)
    · exact ⟨_, _, rfl⟩
    · exact ⟨_, _, rfl⟩
    · exact ⟨_, n, by rw [← eq_outer_of_ne_inner hl]⟩
  refine ⟨E, fun p hp => ?_, ?_, ?_, ?_, ?_⟩
  · obtain ⟨x, n, rfl⟩ := hEouter p hp
    exact mem_of_dense_of_outer hD x n
  · refine Countable.union ?_ ?_
    · refine (countable_range fun ij : ℕ × ℕ => pt (outer (s ij.1)) ij.2).mono ?_
      rintro p ⟨i, j, -, rfl⟩
      exact ⟨(i, j), rfl⟩
    · refine (countable_iUnion fun n => ((hFfin n).image fun q => pt q n).countable).mono ?_
      rintro p ⟨n, q, hq, rfl⟩
      exact mem_iUnion.2 ⟨n, q, hq, rfl⟩
  · -- closedness
    rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
    intro p hp
    rcases pt_or_top p with ⟨l, n, rfl⟩ | ⟨α, rfl⟩
    · let Fn : Set Space := {p | ∃ i < n, p = pt (outer (s i)) n} ∪ (fun q => pt q n) '' F n
      have hFn : Fn.Finite := by
        refine Finite.union ?_ ((hFfin n).image _)
        refine ((finite_lt_nat n).image fun i => pt (outer (s i)) n).subset ?_
        rintro p ⟨i, hi, rfl⟩
        exact ⟨i, hi, rfl⟩
      have hEn : E ∩ level n ⊆ Fn := by
        rintro e ⟨⟨i, j, hij, rfl⟩ | ⟨m, q, hq, rfl⟩, he⟩
        · have : j = n := by simpa only [level, pt, mem_ofPred_eq, some_eq_iff] using he
          subst this
          exact Or.inl ⟨i, hij, rfl⟩
        · have : m = n := by simpa only [level, pt, mem_ofPred_eq, some_eq_iff] using he
          subst this
          exact Or.inr ⟨q, hq, rfl⟩
      have hFnE : Fn ⊆ E := by
        rintro e (⟨i, hi, rfl⟩ | ⟨q, hq, rfl⟩)
        · exact Or.inl ⟨i, n, hi, rfl⟩
        · exact Or.inr ⟨n, q, hq, rfl⟩
      refine mem_of_superset ((isOpen_level n).inter hFn.isClosed.isOpen_compl |>.mem_nhds
        ⟨pt_mem_level l n, fun h => hp (hFnE h)⟩) ?_
      rintro e ⟨he, heF⟩ heE
      exact heF (hEn ⟨heE, he⟩)
    · let Y : Set (Dup × OnePoint ℕ) :=
        ({q | fst q ∈ cyl (Gt α ∪ sepSet c γ₀ γ₁ α) (z α)} ∩ {outer (z α)}ᶜ) ×ˢ Mt α
      have hY : Y ∈ 𝓝 ((topPt α : Space) : Dup × OnePoint ℕ) :=
        prod_mem_nhds (((isOpen_fst_preimage (isOpen_cyl _ _)).inter
          (isOpen_compl_singleton_outer _)).mem_nhds ⟨mem_cyl_self _ _, inner_ne_outer _ _⟩)
          (hMt α)
      refine mem_of_superset (continuous_subtypeVal.continuousAt.preimage_mem_nhds hY) ?_
      rintro e ⟨⟨hcyl, hne⟩, hM⟩ heE
      have hcyl' : ∀ β, β ∈ Gt α ∨ β ∈ sepSet c γ₀ γ₁ α → fst e.val.1 β = z α β :=
        fun β hβ => hcyl β (Finset.mem_union.2 hβ)
      rcases heE with ⟨i, j, -, rfl⟩ | ⟨n, q, ⟨l, hl, ⟨hli, rfl⟩ | ⟨hli, hlR, hql⟩⟩, rfl⟩
      · have hne' : s i ≠ z α := fun h => hne (by simp [pt, h])
        obtain ⟨β, hβ, hβne⟩ := sq_sep α hγ i hne'
        exact hβne (hcyl' β (Or.inr hβ))
      · have e0 := hcyl' γ₀ (Or.inr (by simp [sepSet]))
        have e1 := hcyl' γ₁ (Or.inr (by simp [sepSet]))
        simp only [pt, fst_outer] at e0 e1
        rw [yC_γ _ (hBad₀ n l hl) (Or.inl rfl)] at e0
        rw [yC_γ _ (hBad₁ n l hl) (Or.inr rfl)] at e1
        simp only [z, true_eq_decide_iff] at e0 e1
        exact hγ (e0.trans e1.symm)
      · have hqR : q ∈ R n := hql ▸ hlR
        exact hqR α (hGt α q _ hM (fun β hβ => hcyl' β (Or.inl hβ)) hne _)
  · -- discreteness
    rw [isDiscrete_iff_discreteTopology, discreteTopology_iff_isOpen_singleton]
    rintro ⟨p, hp⟩
    obtain ⟨x, n, rfl⟩ := hEouter p hp
    have : ({⟨pt (outer x) n, hp⟩} : Set E) = Subtype.val ⁻¹' {pt (outer x) n} := by
      ext ⟨q, hq⟩; simp only [mem_singleton_iff, Subtype.ext_iff, mem_preimage]
    rw [this]
    exact (isOpen_singleton_pt_outer x n).preimage continuous_subtypeVal
  · -- the star is everything
    have hhit : ∀ α, (E ∩ Uof (topPt α)).Nonempty := by
      intro α
      obtain ⟨k, hk, hkne⟩ := sq_reach (Gt := Gt) hc hγ hrep₀ hrep₁ α
      obtain ⟨m, hm⟩ := eventually_coe_mem (hMt α)
      refine ⟨pt (outer (s k)) (max m (k + 1)), Or.inl ⟨k, _, by omega, rfl⟩, ?_⟩
      exact hGt α (outer (s k)) _ (hm _ (le_max_left _ _)) hk (by simpa using hkne) _
    refine eq_univ_of_forall fun p => ?_
    have key : ∃ U ∈ 𝒰, (E ∩ U).Nonempty ∧ p ∈ U := by
      rcases pt_or_top p with ⟨l, n, rfl⟩ | ⟨α, rfl⟩
      · by_cases h : ∃ α, pt l n ∈ Uof (topPt α)
        · obtain ⟨α, hα⟩ := h
          exact ⟨_, hUof _, hhit α, hα⟩
        · push Not at h
          obtain ⟨l', hl'T, hlB⟩ := mem_iUnion₂.1 (hT n (show l ∈ R n from h))
          by_cases hli : l' = inner (fst l')
          · rw [show B n l' = _ from ite_eq_left hli] at hlB
            have hl'U := hGl n (fst l') l hlB.1 hlB.2
            refine ⟨_, hUof _, ⟨pt (outer (yC γ₀ γ₁ (Gl n (fst l')) (fst l'))) n,
              Or.inr ⟨n, _, ⟨l', hl'T, Or.inl ⟨hli, rfl⟩⟩, rfl⟩, ?_⟩, hl'U⟩
            exact hGl n (fst l') _ (yC_mem _ _ _ _)
              (by simpa using yC_ne γ₀ γ₁ (Gl n (fst l')) (fst l'))
          · rw [show B n l' = _ from ite_eq_right hli, mem_singleton_iff] at hlB
            exact ⟨_, hUof _, ⟨pt l n, Or.inr ⟨n, l, ⟨l', hl'T, Or.inr ⟨hli, hlB ▸ h, hlB⟩⟩,
              rfl⟩, hpUof _⟩, hpUof _⟩
      · exact ⟨_, hUof _, hhit α, hpUof _⟩
    obtain ⟨U, hU𝒰, hEU, hpU⟩ := key
    exact mem_sUnion.2 ⟨U, ⟨hU𝒰, hEU⟩, hpU⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3062

end

end

end _Consolidated_006

-- Source: TbeOp3190/Reduction.lean
section _Consolidated_007

/-!
# From a condensation to a good code

Let `f : C_p(X) → Y` be a continuous bijection onto a Hausdorff `σ`-compact space, `ℚ ⊆ X ⊆ ℝ`.

* Using the countable network of `C_p(X)`, `Y` has a countable family `O` of open sets separating
  its points in the Hausdorff sense (`exists_separating`).
* Each compact subset of `Y` is second countable: it embeds into the countable power of the
  Sierpiński space by `y ↦ (y ∈ O k)ₖ` (`secondCountable_of_isCompact`). Hence it is Polish, and
  by the Lusin–Souslin theorem the injective Borel map `y ↦ (y ∈ O k)ₖ` into the Cantor space
  sends `Y` onto a Borel set (`measurableSet_range_encode`).
* Each `f⁻¹(O k)` is a countable union of rational boxes; the countably many points involved
  together with the rationals are enumerated by `d`, and the boxes are rewritten as rational
  boxes of `ℝ^ℕ`. This gives a good code for `X` (`exists_good_code`).

These steps replace the paper's reduction to a second-countable target, its Borel injection of a
countable union of metrizable compacta onto a `σ`-compact metrizable space, and its use of
Kuratowski's extension theorem for Borel maps.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3190

section Separating

variable {Y : Type*} [TopologicalSpace Y]

/-- A family of sets separates the points of `Y` in the Hausdorff sense. -/
def Separating (O : ℕ → Set Y) : Prop :=
  ∀ y y', y ≠ y' → ∃ k k', y ∈ O k ∧ y' ∈ O k' ∧ Disjoint (O k) (O k')

/-- A Hausdorff continuous image of `C_p(X)` has a countable family of open sets separating its
points. -/
theorem exists_separating [T2Space Y] {X : Set ℝ} {f : CpSpace X → Y} (hf : Continuous f)
    (hs : Surjective f) : ∃ O : ℕ → Set Y, (∀ k, IsOpen (O k)) ∧ Separating O := by
  let J := Finset (ℚ × ℚ × ℚ × ℚ) × Finset (ℚ × ℚ × ℚ × ℚ)
  have key : ∀ j : J, ∃ V : Set Y × Set Y, IsOpen V.1 ∧ IsOpen V.2 ∧
      ((∃ W W' : Set Y, IsOpen W ∧ IsOpen W' ∧ Disjoint W W' ∧ f '' net X j.1 ⊆ W ∧
        f '' net X j.2 ⊆ W') →
        Disjoint V.1 V.2 ∧ f '' net X j.1 ⊆ V.1 ∧ f '' net X j.2 ⊆ V.2) := by
    intro j
    by_cases h : ∃ W W' : Set Y, IsOpen W ∧ IsOpen W' ∧ Disjoint W W' ∧ f '' net X j.1 ⊆ W ∧
        f '' net X j.2 ⊆ W'
    · obtain ⟨W, W', hW, hW', hd, h1, h2⟩ := h
      exact ⟨(W, W'), hW, hW', fun _ ↦ ⟨hd, h1, h2⟩⟩
    · exact ⟨(univ, univ), isOpen_univ, isOpen_univ, fun h' ↦ (h h').elim⟩
  choose V hV using key
  let Fam : J × Bool → Set Y := fun p ↦ if p.2 then (V p.1).1 else (V p.1).2
  obtain ⟨φ, hφ⟩ := exists_surjective_nat (J × Bool)
  refine ⟨Fam ∘ φ, fun k ↦ ?_, fun y y' hne ↦ ?_⟩
  · simp only [comp_apply, Fam]
    split_ifs
    · exact (hV _).1
    · exact (hV _).2.1
  obtain ⟨W, W', hW, hW', hyW, hyW', hd⟩ := t2_separation hne
  obtain ⟨s, hys, hsW⟩ := exists_net_image hf hs hW hyW
  obtain ⟨s', hys', hsW'⟩ := exists_net_image hf hs hW' hyW'
  have hP := (hV (s, s')).2.2 ⟨W, W', hW, hW', hd, hsW, hsW'⟩
  obtain ⟨k, hk⟩ := hφ ((s, s'), true)
  obtain ⟨k', hk'⟩ := hφ ((s, s'), false)
  refine ⟨k, k', ?_, ?_, ?_⟩
  · simp only [comp_apply, hk, Fam, ite_true]
    exact hP.2.1 hys
  · simp only [comp_apply, hk', Fam, Bool.false_eq_true, ite_false]
    exact hP.2.2 hys'
  · simp only [comp_apply, hk, hk', Fam, ite_true, Bool.false_eq_true, ite_false]
    exact hP.1

/-- A compact subset of a space with a countable separating family of open sets is second
countable. -/
theorem secondCountable_of_isCompact {O : ℕ → Set Y} (hO : ∀ k, IsOpen (O k))
    (hsep : Separating O) {L : Set Y} (hL : IsCompact L) : SecondCountableTopology L := by
  have : CompactSpace L := isCompact_iff_compactSpace.mp hL
  let Ψ : L → (ℕ → Prop) := fun y k ↦ (y : Y) ∈ O k
  have hΨ : Continuous Ψ := continuous_pi fun k ↦
    isOpen_iff_continuous_mem.mp ((hO k).preimage continuous_subtypeVal)
  have hinj : Injective Ψ := by
    intro y y' he
    by_contra hne
    obtain ⟨k, k', hk, hk', hd⟩ := hsep y y' fun h ↦ hne (Subtype.ext h)
    have : (y' : Y) ∈ O k := by
      have := congrFun he k
      simp only [Ψ] at this
      exact this ▸ hk
    exact disjoint_left.mp hd this hk'
  have hopen (k : ℕ) : IsOpen {p : ℕ → Prop | p k} :=
    isOpen_iff_continuous_mem.mpr (continuous_apply k)
  have : T2Space (range Ψ) := by
    refine ⟨fun a b hab ↦ ?_⟩
    obtain ⟨_, y, rfl⟩ := a
    obtain ⟨_, y', rfl⟩ := b
    have hne : (y : Y) ≠ y' := fun h ↦ hab (by rw [Subtype.ext h])
    obtain ⟨k, k', hk, hk', hd⟩ := hsep y y' hne
    refine ⟨Subtype.val ⁻¹' {p | p k}, Subtype.val ⁻¹' {p | p k'},
      (hopen k).preimage continuous_subtypeVal, (hopen k').preimage continuous_subtypeVal,
      hk, hk', ?_⟩
    rw [disjoint_left]
    rintro ⟨_, z, rfl⟩ h1 h2
    exact disjoint_left.mp hd h1 h2
  have hemb : IsClosedEmbedding (rangeFactorization Ψ) :=
    (hΨ.subtype_mk _).isClosedEmbedding fun y y' he ↦ hinj (congrArg Subtype.val he)
  exact hemb.isEmbedding.secondCountableTopology

open Classical in
/-- The encoding of a point by its membership pattern in a sequence of sets. -/
def encode (O : ℕ → Set Y) (y : Y) : ℕ → Bool := fun k ↦ decide (y ∈ O k)

omit [TopologicalSpace Y] in
/-- The encoding by a separating family is injective. -/
theorem encode_injective {O : ℕ → Set Y} (hsep : Separating O) : Injective (encode O) := by
  intro y y' he
  by_contra hne
  obtain ⟨k, k', hk, hk', hd⟩ := hsep y y' hne
  classical
  have := congrFun he k
  simp only [encode, hk, decide_true] at this
  exact disjoint_left.mp hd (of_decide_eq_true this.symm) hk'

/-- The encoding of a compact set by a countable separating family of open sets is Borel. -/
theorem measurableSet_image_encode [T2Space Y] {O : ℕ → Set Y} (hO : ∀ k, IsOpen (O k))
    (hsep : Separating O) {L : Set Y} (hL : IsCompact L) :
    MeasurableSet (encode O '' L) := by
  have : CompactSpace L := isCompact_iff_compactSpace.mp hL
  have : SecondCountableTopology L := secondCountable_of_isCompact hO hsep hL
  have := TopologicalSpace.metrizableSpace_of_t3_secondCountable L
  let := TopologicalSpace.metrizableSpaceMetric L
  let : MeasurableSpace L := borel L
  have : BorelSpace L := ⟨rfl⟩
  have hmeas : Measurable (encode O ∘ Subtype.val : L → ℕ → Bool) := by
    refine measurable_pi_iff.mpr fun k ↦ measurable_to_countable' fun b ↦ ?_
    have ho : IsOpen (Subtype.val ⁻¹' O k : Set L) := (hO k).preimage continuous_subtypeVal
    cases b
    · convert ho.measurableSet.compl using 1
      ext y; simp only [comp_apply, encode, mem_preimage, mem_singleton_iff,
          decide_eq_false_iff_not, mem_compl_iff]
    · convert ho.measurableSet using 1
      ext y; simp only [comp_apply, encode, mem_preimage, mem_singleton_iff, decide_eq_true_eq]
  have h := MeasurableSet.image_of_measurable_injOn MeasurableSet.univ hmeas
    ((encode_injective hsep).comp Subtype.val_injective).injOn
  rwa [image_univ, range_comp, Subtype.range_coe] at h

/-- The encoding of a `σ`-compact Hausdorff space by a countable separating family of open sets
has Borel range. -/
theorem measurableSet_range_encode [T2Space Y] [SigmaCompactSpace Y] {O : ℕ → Set Y}
    (hO : ∀ k, IsOpen (O k)) (hsep : Separating O) : MeasurableSet (range (encode O)) := by
  rw [← image_univ, ← iUnion_compactCovering, image_iUnion]
  exact MeasurableSet.iUnion fun n ↦
    measurableSet_image_encode hO hsep (isCompact_compactCovering Y n)

end Separating

section Code

variable {X : Set ℝ}

open Classical in
/-- The extension by zero of a continuous function on `X` to a function on `ℝ`. -/
def extend (h : CpSpace X) : ℝ → ℝ := fun t ↦ if ht : t ∈ X then h.val ⟨t, ht⟩ else 0

/-- The extension by zero is continuous on `X`. -/
theorem continuousOn_extend (h : CpSpace X) : ContinuousOn (extend h) X := by
  rw [continuousOn_iff_continuous_domRestrict]
  convert h.property using 1
  funext t
  simp only [domRestrict_apply, extend, t.property, ↓reduceDIte, Subtype.coe_eta]

/-- The extension by zero agrees with the function on `X`. -/
theorem extend_of_mem (h : CpSpace X) {t : ℝ} (ht : t ∈ X) : extend h t = h.val ⟨t, ht⟩ := by
  simp only [extend, ht, ↓reduceDIte]

/-- Every trace of `X` on points of `X` comes from a continuous function on `X`. -/
theorem exists_of_mem_traces {d : ℕ → ℝ} (hd : range d ⊆ X) {z : ℕ → ℝ}
    (hz : z ∈ traces X d) : ∃ h : CpSpace X, extend h ∘ d = z := by
  obtain ⟨g, hg, rfl⟩ := hz
  refine ⟨⟨X.domRestrict g, continuousOn_iff_continuous_domRestrict.mp hg⟩, ?_⟩
  funext n
  exact extend_of_mem (X := X) _ (hd ⟨n, rfl⟩)

/-- A condensation of `C_p(X)` onto a Hausdorff `σ`-compact space gives a good code `c` for `X`
with `ℚ ⊆ range c.d ⊆ X`. -/
theorem exists_good_code (hQX : range ((↑) : ℚ → ℝ) ⊆ X) {Y : Type*} [TopologicalSpace Y]
    [T2Space Y] [SigmaCompactSpace Y] {f : CpSpace X → Y} (hf : Continuous f)
    (hb : Bijective f) :
    ∃ c : Code, range c.d ⊆ X ∧ range ((↑) : ℚ → ℝ) ⊆ range c.d ∧ Good c X := by
  classical
  obtain ⟨O, hO, hsep⟩ := exists_separating hf hb.2
  have hcov (k : ℕ) := exists_countable_cbox_cover ((hO k).preimage hf)
  choose F hFc hF using hcov
  let D : Set ℝ := range ((↑) : ℚ → ℝ) ∪
    ⋃ k, ⋃ b ∈ F k, (fun t : X × ℚ × ℚ ↦ (t.1 : ℝ)) '' (b : Set (X × ℚ × ℚ))
  have hDc : D.Countable := (countable_range _).union (countable_iUnion fun k ↦
    (hFc k).biUnion fun b _ ↦ (b.finite_toSet.image _).countable)
  have hDX : D ⊆ X := by
    rintro x (hx | hx)
    · exact hQX hx
    · simp only [mem_iUnion, mem_image] at hx
      obtain ⟨_, _, _, t, _, rfl⟩ := hx
      exact t.1.property
  have hDne : D.Nonempty := ⟨0, Or.inl ⟨0, by simp⟩⟩
  obtain ⟨d, hd⟩ := hDc.exists_eq_range hDne
  let idx : ℝ → ℕ := invFun d
  have hidx {x : ℝ} (hx : x ∈ D) : d (idx x) = x := by
    rw [hd] at hx; exact invFun_eq hx
  have hpt {k : ℕ} {b : Finset (X × ℚ × ℚ)} (hb : b ∈ F k) {t : X × ℚ × ℚ} (ht : t ∈ b) :
      (t.1 : ℝ) ∈ D :=
    Or.inr (mem_iUnion.mpr ⟨k, mem_biUnion hb ⟨t, ht, rfl⟩⟩)
  let tr : Finset (X × ℚ × ℚ) → Finset (ℕ × ℚ × ℚ) :=
    fun b ↦ b.image fun t ↦ (idx t.1, t.2.1, t.2.2)
  let c : Code := ⟨d, fun k ↦ tr '' F k, range (encode O), measurableSet_range_encode hO hsep⟩
  have hdX : range d ⊆ X := hd ▸ hDX
  -- Membership of a trace in the `k`-th set of the code.
  have hkey (h : CpSpace X) (k : ℕ) : extend h ∘ d ∈ c.set k ↔ f h ∈ O k := by
    have hval {b : Finset (X × ℚ × ℚ)} (hb : b ∈ F k) {t : X × ℚ × ℚ} (ht : t ∈ b) :
        (extend h ∘ d) (idx t.1) = h.val t.1 := by
      simp only [comp_apply, hidx (hpt hb ht), extend_of_mem h t.1.property]
    change extend h ∘ d ∈ ⋃ b' ∈ tr '' F k, ratBox b' ↔ h ∈ f ⁻¹' O k
    rw [hF k]
    simp only [mem_iUnion, exists_prop, mem_image]
    constructor
    · rintro ⟨_, ⟨b, hb, rfl⟩, hz⟩
      refine ⟨b, hb, fun t ht ↦ ?_⟩
      have := hz _ (Finset.mem_image.mpr ⟨t, ht, rfl⟩)
      rwa [hval hb ht] at this
    · rintro ⟨b, hb, hh⟩
      refine ⟨tr b, ⟨b, hb, rfl⟩, fun t' ht' ↦ ?_⟩
      obtain ⟨t, ht, rfl⟩ := Finset.mem_image.mp ht'
      rw [hval hb ht]
      exact hh t ht
  have henc (h : CpSpace X) : c.enc (extend h ∘ d) = encode O (f h) := by
    funext k
    simp only [Code.enc, encode, hkey h k]
  refine ⟨c, hdX, hd ▸ subset_union_left, ?_, ?_⟩
  · intro z₁ hz₁ z₂ hz₂ he
    obtain ⟨h₁, rfl⟩ := exists_of_mem_traces hdX hz₁
    obtain ⟨h₂, rfl⟩ := exists_of_mem_traces hdX hz₂
    rw [henc, henc] at he
    rw [hb.1 (encode_injective hsep he)]
  · apply subset_antisymm
    · rintro _ ⟨z, hz, rfl⟩
      obtain ⟨h, rfl⟩ := exists_of_mem_traces hdX hz
      exact ⟨f h, (henc h).symm⟩
    · rintro _ ⟨y, rfl⟩
      obtain ⟨h, rfl⟩ := hb.2 y
      exact ⟨extend h ∘ d, ⟨extend h, continuousOn_extend h, rfl⟩, henc h⟩

end Code

end TopologyByExample.OpenProblems.Solutions.TbeOp3190

end

end _Consolidated_007

-- Source: TbeOp3749/NoWeakSelection.lean
section _Consolidated_008

/-!
# No continuous weak selection on the sine curve with two limit points

Let `X = G ∪ {(0, 1), (0, -1)}`, `G` the graph of `g(t) = (t, sin t⁻¹)` over `(0, 1]`, and suppose
`f` is a continuous weak selection on `X`. The set `D = {(s, t) : 0 < s < t ≤ 1}` is convex, hence
connected. The sets of `(s, t) ∈ D` with `f(g s, g t) = g s`, respectively `= g t`, are closed in
`D` (equalizers of continuous maps into a Hausdorff space), disjoint (as `g s ≠ g t`) and cover
`D`. So `f` picks the point of smaller parameter for every pair, or the point of larger parameter
for every pair.

Now take `uₖ = (π / 2 + 2πk)⁻¹` and `vₖ = (3π / 2 + 2πk)⁻¹`, so that `g uₖ → (0, 1)`,
`g vₖ → (0, -1)` and `uₖ₊₁ < vₖ < uₖ`. Both pairs `(g uₖ, g vₖ)` and `(g uₖ₊₁, g vₖ)` tend to
`((0, 1), (0, -1))`, and `f` takes the point `g vₖ` on one of them and a point `g uₖ` or `g uₖ₊₁`
on the other. Continuity of `f` would make `f((0, 1), (0, -1))` equal to both `(0, 1)` and
`(0, -1)`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Set Topology TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3749

/-- The parameter region `{(s, t) : 0 < s < t ≤ 1}`. -/
def region : Set (ℝ × ℝ) := {p | 0 < p.1 ∧ p.1 < p.2 ∧ p.2 ≤ 1}

/-- The parameter region is convex. -/
theorem convex_region : Convex ℝ region := by
  intro x hx y hy a b ha hb hab
  obtain ⟨hx1, hx2, hx3⟩ := hx
  obtain ⟨hy1, hy2, hy3⟩ := hy
  simp only [region, mem_ofPred_eq, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd,
    smul_eq_mul]
  rcases ha.lt_or_eq with ha' | rfl
  · refine ⟨by positivity, by nlinarith, by nlinarith⟩
  · simp only [zero_add] at hab
    subst hab
    simp only [zero_mul, one_mul, zero_add]
    exact ⟨hy1, hy2, hy3⟩

/-- The point of smaller parameter of a pair in the region. -/
noncomputable def ptL (d : region) : Space :=
  pt ⟨d.val.1, d.property.1, d.property.2.1.le.trans d.property.2.2⟩

/-- The point of larger parameter of a pair in the region. -/
noncomputable def ptR (d : region) : Space :=
  pt ⟨d.val.2, d.property.1.trans d.property.2.1, d.property.2.2⟩

/-- The smaller-parameter point depends continuously on the pair. -/
theorem continuous_ptL : Continuous ptL :=
  continuous_pt.comp ((continuous_fst.comp continuous_subtypeVal).subtype_mk _)

/-- The larger-parameter point depends continuously on the pair. -/
theorem continuous_ptR : Continuous ptR :=
  continuous_pt.comp ((continuous_snd.comp continuous_subtypeVal).subtype_mk _)

/-- The two points of a pair in the region are distinct. -/
theorem ptL_ne_ptR (d : region) : ptL d ≠ ptR d := fun h ↦
  d.property.2.1.ne (congrArg Subtype.val (pt_injective h))

/-- A continuous weak selection picks the point of smaller parameter for every pair, or the point
of larger parameter for every pair. -/
theorem dichotomy (f : Space × Space → Space) (hf : Continuous f)
    (hsel : ∀ x y, f (x, y) = x ∨ f (x, y) = y) :
    (∀ d : region, f (ptL d, ptR d) = ptL d) ∨ (∀ d : region, f (ptL d, ptR d) = ptR d) := by
  have : PreconnectedSpace region := Subtype.preconnectedSpace convex_region.isPreconnected
  have hc : Continuous fun d : region ↦ f (ptL d, ptR d) :=
    hf.comp (continuous_ptL.prodMk continuous_ptR)
  have hcompl : {d : region | f (ptL d, ptR d) = ptL d}ᶜ =
      {d : region | f (ptL d, ptR d) = ptR d} := by
    ext d
    simp only [mem_compl_iff, mem_ofPred_eq]
    constructor
    · exact fun h ↦ (hsel _ _).resolve_left h
    · exact fun h h' ↦ ptL_ne_ptR d (h'.symm.trans h)
  have hclopen : IsClopen {d : region | f (ptL d, ptR d) = ptL d} := by
    refine ⟨isClosed_eq hc continuous_ptL, ?_⟩
    rw [← isClosed_compl_iff, hcompl]
    exact isClosed_eq hc continuous_ptR
  rcases isClopen_iff.1 hclopen with h | h
  · right
    intro d
    have : d ∈ {d : region | f (ptL d, ptR d) = ptL d}ᶜ := by rw [h]; exact notMem_empty d
    rw [hcompl] at this
    exact this
  · left
    intro d
    have : d ∈ {d : region | f (ptL d, ptR d) = ptL d} := by rw [h]; exact mem_univ d
    exact this

/-- The space `G ∪ {(0, 1), (0, -1)}` admits no continuous weak selection. -/
theorem not_hasWeakSelection : ¬ HasWeakSelection Space := by
  rintro ⟨f, hf, hsym, hsel⟩
  let d₁ : ℕ → region := fun k ↦ ⟨(v k, u k), (v_mem k).1, v_lt_u k, (u_mem k).2⟩
  let d₂ : ℕ → region := fun k ↦ ⟨(u (k + 1), v k), (u_mem (k + 1)).1, u_succ_lt_v k, (v_mem k).2⟩
  have hL₁ : ∀ k, ptL (d₁ k) = pt ⟨v k, v_mem k⟩ := fun _ ↦ rfl
  have hR₁ : ∀ k, ptR (d₁ k) = pt ⟨u k, u_mem k⟩ := fun _ ↦ rfl
  have hL₂ : ∀ k, ptL (d₂ k) = pt ⟨u (k + 1), u_mem (k + 1)⟩ := fun _ ↦ rfl
  have hR₂ : ∀ k, ptR (d₂ k) = pt ⟨v k, v_mem k⟩ := fun _ ↦ rfl
  have hlim₁ : Tendsto (fun k ↦ f (pt ⟨u k, u_mem k⟩, pt ⟨v k, v_mem k⟩)) atTop
      (𝓝 (f (topPt, botPt))) :=
    (hf.tendsto _).comp (tendsto_pt_u.prodMk_nhds tendsto_pt_v)
  have hlim₂ : Tendsto (fun k ↦ f (pt ⟨u (k + 1), u_mem (k + 1)⟩, pt ⟨v k, v_mem k⟩)) atTop
      (𝓝 (f (topPt, botPt))) :=
    (hf.tendsto _).comp (tendsto_pt_u_succ.prodMk_nhds tendsto_pt_v)
  rcases dichotomy f hf hsel with h | h
  · have e₁ : ∀ k, f (pt ⟨u k, u_mem k⟩, pt ⟨v k, v_mem k⟩) = pt ⟨v k, v_mem k⟩ := fun k ↦ by
      rw [hsym, ← hL₁, ← hR₁, h]
    have e₂ : ∀ k, f (pt ⟨u (k + 1), u_mem (k + 1)⟩, pt ⟨v k, v_mem k⟩) =
        pt ⟨u (k + 1), u_mem (k + 1)⟩ := fun k ↦ by
      rw [← hL₂, ← hR₂, h]
    simp only [e₁] at hlim₁
    simp only [e₂] at hlim₂
    exact topPt_ne_botPt ((tendsto_nhds_unique tendsto_pt_u_succ hlim₂).trans
      (tendsto_nhds_unique hlim₁ tendsto_pt_v))
  · have e₁ : ∀ k, f (pt ⟨u k, u_mem k⟩, pt ⟨v k, v_mem k⟩) = pt ⟨u k, u_mem k⟩ := fun k ↦ by
      rw [hsym, ← hL₁, ← hR₁, h]
    have e₂ : ∀ k, f (pt ⟨u (k + 1), u_mem (k + 1)⟩, pt ⟨v k, v_mem k⟩) =
        pt ⟨v k, v_mem k⟩ := fun k ↦ by
      rw [← hL₂, ← hR₂, h]
    simp only [e₁] at hlim₁
    simp only [e₂] at hlim₂
    exact topPt_ne_botPt ((tendsto_nhds_unique tendsto_pt_u hlim₁).trans
      (tendsto_nhds_unique hlim₂ tendsto_pt_v))

end TopologyByExample.OpenProblems.Solutions.TbeOp3749

end

end _Consolidated_008

-- Source: WeakSelections/RayUniform.lean
section _Consolidated_009

/-!
# Ray-local uniformity on sequentially compact spaces

Let `R` be a tournament with the separation property (`Basic.lean`) on a sequentially compact
space. We prove `rayLU`: if `R c a` with `c ≠ a`, then `a` has a neighbourhood `V` such that
every `p` with `R p c` lies strictly below all of `V` or strictly above all of `V`.

This is the case of Motooka's Lemma 3.1 (*Weak selections and countable compactness*, Topology
Proc. 53 (2019), proof read in full) in which the given neighbourhood of `a` is the open ray
above `c`. It is exactly the case used in the closedness step of the Motooka–Yamauchi
construction (`Order.lean`), whose general hypothesis, local uniformity with respect to the
selection topology, is only ever applied to such rays. We follow Motooka's argument with one
departure: Motooka uses the regularity of the selection topology (Gutev and Nogura) to choose
neighbourhoods with small closures; for a ray this is not needed, since the separation property
directly gives a neighbourhood of `a` whose closure lies above `c`
(`Sep.exists_nhds_closure`), and the later closures only need to lie in closed rays.

The argument: if no such `V` exists, choose a decreasing sequence of neighbourhoods `V n` of `a`
inside such a small neighbourhood `Q`, points `p n` with `R (p n) c`, and `y n ∈ V n` on the
other side of `p n` from the next neighbourhood `V (n + 1)` (which lies in the open ray of
`p n` containing `a`). Along a subsequence on which the side is constant, the limits `u` of
`p` and `v` of `y` satisfy both `R u v` and `R v u`, so `u = v`; but `u` lies below `c` and `v`
above it.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.WeakSelections

variable {X : Type*} [TopologicalSpace X] {R : X → X → Prop}

/-- *Ray-local uniformity* of a relation: whenever `R c a` and `c ≠ a`, the point `a` has a
neighbourhood `V` such that each `p` with `R p c` lies strictly below every point of `V` or
strictly above every point of `V`. -/
def RayLU (R : X → X → Prop) : Prop :=
  ∀ c a, R c a → c ≠ a → ∃ V ∈ 𝓝 a, ∀ p, R p c →
    (∀ v ∈ V, R p v ∧ p ≠ v) ∨ (∀ v ∈ V, R v p ∧ v ≠ p)

/-- The limit argument behind `rayLU`: there are no sequences `p` in a closed set `K` and `y` in
a set `Q` whose closure misses `K` with `R (p n) (y n)` for all `n` and `R (y n) (p m)` for
`m < n`. -/
theorem false_of_seq [SeqCompactSpace X] (hR : IsTourn R) (hS : Sep R) {K Q : Set X}
    (hK : IsClosed K) (hKQ : ∀ v ∈ closure Q, v ∉ K) {p y : ℕ → X} (hp : ∀ n, p n ∈ K)
    (hy : ∀ n, y n ∈ Q) (h1 : ∀ n, R (p n) (y n)) (h2 : ∀ m n, m < n → R (y n) (p m)) :
    False := by
  obtain ⟨u, φ, hφ, hu⟩ := SeqCompactSpace.tendsto_subseq p
  obtain ⟨v, ψ, hψ, hv⟩ := SeqCompactSpace.tendsto_subseq (y ∘ φ)
  have hu' : Tendsto (p ∘ (φ ∘ ψ)) atTop (𝓝 u) := hu.comp hψ.tendsto_atTop
  have hθ : StrictMono (φ ∘ ψ) := hφ.comp hψ
  have huK : u ∈ K := hK.mem_of_tendsto hu' (Eventually.of_forall fun n => hp _)
  have hvQ : v ∈ closure Q := mem_closure_of_tendsto hv (Eventually.of_forall fun n => hy _)
  have huv : R u v :=
    (hS.isClosed_graph hR).mem_of_tendsto (hu'.prodMk_nhds hv)
      (Eventually.of_forall fun n => h1 _)
  have hvp : ∀ m, R v (p ((φ ∘ ψ) m)) := fun m =>
    (hS.isClosed_le hR _).mem_of_tendsto hv
      ((eventually_gt_atTop m).mono fun n hn => h2 _ _ (hθ hn))
  have hvu : R v u := (hS.isClosed_ge hR v).mem_of_tendsto hu' (Eventually.of_forall hvp)
  have := hR.antisymm u v huv hvu
  subst this
  exact hKQ u hvQ huK

/-- **Ray-local uniformity** (Motooka's Lemma 3.1 for rays). On a sequentially compact space, a
tournament with the separation property is ray-locally uniform. -/
theorem rayLU [SeqCompactSpace X] (hR : IsTourn R) (hS : Sep R) : RayLU R := by
  classical
  intro c a hca hne
  obtain ⟨Q, hQ, hQc⟩ := hS.exists_nhds_closure hR hca hne
  have hKQ : ∀ v ∈ closure Q, v ∉ {w | R w c} := fun v hv hvc =>
    (hQc v hv).2 (hR.antisymm _ _ (hQc v hv).1 hvc)
  by_contra hcon
  have key0 : ∀ V, V ∈ 𝓝 a → V ⊆ Q → ∃ p y₁ y₂, R p c ∧ y₁ ∈ V ∧ (R y₁ p ∧ y₁ ≠ p) ∧
      y₂ ∈ V ∧ (R p y₂ ∧ p ≠ y₂) := by
    intro V hV hVQ
    by_contra hk
    refine hcon ⟨V, hV, fun p hp => ?_⟩
    have hpV : p ∉ V := fun hpV => hKQ p (subset_closure (hVQ hpV)) hp
    by_contra hno
    rw [not_or, not_forall, not_forall] at hno
    obtain ⟨⟨v₂, hv₂⟩, ⟨v₁, hv₁⟩⟩ := hno
    rw [Classical.not_imp] at hv₁ hv₂
    have hp₂ : v₂ ≠ p := fun h => hpV (h ▸ hv₂.1)
    have hp₁ : p ≠ v₁ := fun h => hpV (h.symm ▸ hv₁.1)
    refine hk ⟨p, v₂, v₁, hp, hv₂.1, ⟨?_, hp₂⟩, hv₁.1, ⟨?_, hp₁⟩⟩
    · by_contra h
      exact hv₂.2 ⟨(hR.total v₂ p).resolve_left h, hp₂.symm⟩
    · by_contra h
      exact hv₁.2 ⟨(hR.total p v₁).resolve_left h, hp₁.symm⟩
  have key : ∀ V : Set X, ∃ p y₁ y₂ : X, V ∈ 𝓝 a → V ⊆ Q → R p c ∧ y₁ ∈ V ∧
      (R y₁ p ∧ y₁ ≠ p) ∧ y₂ ∈ V ∧ (R p y₂ ∧ p ≠ y₂) := by
    intro V
    by_cases hV : V ∈ 𝓝 a ∧ V ⊆ Q
    · obtain ⟨p, y₁, y₂, h⟩ := key0 V hV.1 hV.2
      exact ⟨p, y₁, y₂, fun _ _ => h⟩
    · exact ⟨a, a, a, fun h1 h2 => absurd ⟨h1, h2⟩ hV⟩
  choose P Y₁ Y₂ hkey using key
  have hPc : ∀ V, V ∈ 𝓝 a → V ⊆ Q → R (P V) c := fun V h1 h2 => (hkey V h1 h2).1
  have hY₁V : ∀ V, V ∈ 𝓝 a → V ⊆ Q → Y₁ V ∈ V := fun V h1 h2 => (hkey V h1 h2).2.1
  have hY₁ : ∀ V, V ∈ 𝓝 a → V ⊆ Q → R (Y₁ V) (P V) ∧ Y₁ V ≠ P V := fun V h1 h2 =>
    (hkey V h1 h2).2.2.1
  have hY₂V : ∀ V, V ∈ 𝓝 a → V ⊆ Q → Y₂ V ∈ V := fun V h1 h2 => (hkey V h1 h2).2.2.2.1
  have hY₂ : ∀ V, V ∈ 𝓝 a → V ⊆ Q → R (P V) (Y₂ V) ∧ P V ≠ Y₂ V := fun V h1 h2 =>
    (hkey V h1 h2).2.2.2.2
  -- the open ray of `p` containing `a`
  let ray : X → Set X := fun p => if R a p then {w | R w p ∧ w ≠ p} else {w | R p w ∧ w ≠ p}
  have hray : ∀ p, R p c → ray p ∈ 𝓝 a := by
    intro p hp
    have hap : a ≠ p := by
      rintro rfl
      exact hne (hR.antisymm _ _ hca hp)
    by_cases h : R a p
    · simp only [ray, h, ↓reduceIte]
      exact hS.lt_mem_nhds h hap
    · simp only [ray, h, ↓reduceIte]
      exact hS.flip.lt_mem_nhds ((hR.total a p).resolve_left h) hap
  let V : ℕ → Set X := fun n => Nat.rec Q (fun _ W => W ∩ ray (P W)) n
  have hVsucc : ∀ n, V (n + 1) = V n ∩ ray (P (V n)) := fun n => rfl
  have hVgood : ∀ n, V n ∈ 𝓝 a ∧ V n ⊆ Q := by
    intro n
    induction n with
    | zero => exact ⟨hQ, subset_rfl⟩
    | succ n ih =>
      rw [hVsucc]
      exact ⟨inter_mem ih.1 (hray _ (hPc _ ih.1 ih.2)), inter_subset_left.trans ih.2⟩
  have hVanti : Antitone V := antitone_nat_of_succ_le fun n => by
    rw [hVsucc]; exact inter_subset_left
  set p : ℕ → X := fun n => P (V n)
  have hpc : ∀ n, R (p n) c := fun n => hPc _ (hVgood n).1 (hVgood n).2
  have hstep : ∀ m n, m < n → ∀ w ∈ V n, w ∈ ray (p m) := fun m n hmn w hw => by
    have := hVanti (Nat.succ_le_of_lt hmn) hw
    rw [hVsucc] at this
    exact this.2
  by_cases hfr : ∃ᶠ n in atTop, R a (p n)
  · obtain ⟨φ, hφ, hφa⟩ := extraction_of_frequently_atTop hfr
    refine false_of_seq hR hS (hS.isClosed_le hR c) hKQ (p := p ∘ φ)
      (y := fun n => Y₂ (V (φ n))) (fun n => hpc _)
      (fun n => (hVgood _).2 (hY₂V _ (hVgood _).1 (hVgood _).2))
      (fun n => (hY₂ _ (hVgood _).1 (hVgood _).2).1) fun m n hmn => ?_
    have := hstep _ _ (hφ hmn) _ (hY₂V _ (hVgood _).1 (hVgood _).2)
    simp only [ray, Function.comp, hφa m, ↓reduceIte] at this ⊢
    exact this.1
  · rw [not_frequently] at hfr
    obtain ⟨φ, hφ, hφa⟩ := extraction_of_frequently_atTop hfr.frequently
    refine false_of_seq hR.flip hS.flip (hS.isClosed_le hR c) hKQ (p := p ∘ φ)
      (y := fun n => Y₁ (V (φ n))) (fun n => hpc _)
      (fun n => (hVgood _).2 (hY₁V _ (hVgood _).1 (hVgood _).2))
      (fun n => (hY₁ _ (hVgood _).1 (hVgood _).2).1) fun m n hmn => ?_
    have := hstep _ _ (hφ hmn) _ (hY₁V _ (hVgood _).1 (hVgood _).2)
    simp only [ray, Function.comp, hφa m, ↓reduceIte] at this ⊢
    exact this.1

/-- The dual form of ray-local uniformity, for the reversed relation. -/
theorem rayLU_flip [SeqCompactSpace X] (hR : IsTourn R) (hS : Sep R) : RayLU (flip R) :=
  rayLU hR.flip hS.flip

end TopologyByExample.OpenProblems.Solutions.WeakSelections

end

end _Consolidated_009
