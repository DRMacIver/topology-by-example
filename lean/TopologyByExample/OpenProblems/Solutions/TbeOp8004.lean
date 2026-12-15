/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.Spaces.KnasterKuratowskiFan
public import TopologyByExample.Theorems.DispersionPoint

/-!
# Rationally many graphs over a dispersion-point space (TBE-OP-8004)

Let `F` be a nontrivial connected metric space with a point `v` such that `F ∖ {v}` is totally
disconnected (for instance the Knaster–Kuratowski fan with its apex). Inside `F × ℝ` consider the
union `X` of the graphs `G_q` of the maps `x ↦ q · d(x, v)`, `q ∈ ℚ`.

* `X` is metrizable, as a subspace of a metric space.
* `X` is connected: each `G_q` is a continuous image of `F`, and all of them contain `(v, 0)`.
* `(v, 0)` is a dispersion point: on `X ∖ {(v, 0)}` the first coordinate and the ratio
  `s / d(x, v)` (a rational number) are continuous, so a connected subset has constant first
  coordinate and constant ratio, hence is a single point.
* `X` is meagre: each `G_q` is closed, and has empty interior, since near any of its points off
  the fibre over `v` lie points `(x, r · d(x, v))` with `r ≠ q` rational, and every neighbourhood of
  `(v, 0)` in `G_q` contains such points as `v` is not isolated in `F`.

This settles TBE-OP-8004 positively.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8004

variable {F : Type*} [MetricSpace F]

/-- The union of the graphs of `x ↦ q · d(x, v)` for rational `q`. -/
def graphs (v : F) : Set (F × ℝ) := {p | ∃ q : ℚ, p.2 = q * dist p.1 v}

/-- The point of the `q`-th graph over `x`. -/
def graphPt (v : F) (q : ℚ) (x : F) : graphs v := ⟨(x, q * dist x v), q, rfl⟩

/-- The base point `(v, 0)`. -/
def base (v : F) : graphs v := graphPt v 0 v

/-- The graph maps are continuous. -/
theorem continuous_graphPt (v : F) (q : ℚ) : Continuous (graphPt v q) := by
  unfold graphPt; fun_prop

/-- Every graph passes through the base point. -/
theorem graphPt_self (v : F) (q : ℚ) : graphPt v q v = base v := by
  simp [graphPt, base]

/-- A point of `X` over `v` is the base point. -/
theorem eq_base_of_fst_eq {v : F} {p : graphs v} (h : p.val.1 = v) : p = base v := by
  obtain ⟨q, hq⟩ := p.property
  refine Subtype.ext (Prod.ext h ?_)
  rw [hq, h]
  simp [base, graphPt]

/-- The union of the graphs is connected. -/
theorem preconnectedSpace [PreconnectedSpace F] (v : F) : PreconnectedSpace (graphs v) := by
  have hU : (⋃ q : ℚ, range (graphPt v q)) = univ := by
    refine eq_univ_of_forall fun p ↦ ?_
    obtain ⟨q, hq⟩ := p.property
    exact mem_iUnion.2 ⟨q, p.val.1, Subtype.ext (Prod.ext rfl hq.symm)⟩
  refine ⟨?_⟩
  rw [← hU]
  exact isPreconnected_iUnion ⟨base v, mem_iInter.2 fun q ↦ ⟨v, graphPt_self v q⟩⟩
    fun q ↦ isPreconnected_range (continuous_graphPt v q)

/-- A preconnected set of reals made of rationals has at most one point. -/
theorem subsingleton_of_subset_range_rat {S : Set ℝ} (hS : IsPreconnected S)
    (hSQ : S ⊆ range ((↑) : ℚ → ℝ)) : S.Subsingleton := by
  intro a ha b hb
  by_contra hab
  wlog hlt : a < b generalizing a b
  · exact this hb ha (Ne.symm hab) (lt_of_le_of_ne (not_lt.1 hlt) (Ne.symm hab))
  obtain ⟨r, hr, har, hrb⟩ := exists_irrational_btwn hlt
  obtain ⟨q, hq⟩ := hSQ (hS.Icc_subset ha hb ⟨har.le, hrb.le⟩)
  exact hr ⟨q, hq⟩

/-- The base point is a dispersion point. -/
theorem isTotallyDisconnected_compl_base {v : F} (hF : IsTotallyDisconnected ({v}ᶜ : Set F)) :
    IsTotallyDisconnected ({base v}ᶜ : Set (graphs v)) := by
  intro t ht htc
  have hne : ∀ p ∈ t, p.val.1 ≠ v := fun p hp h ↦ ht hp (eq_base_of_fst_eq h)
  have hfst : ((fun p : graphs v ↦ p.val.1) '' t).Subsingleton :=
    hF _ (fun x ⟨p, hp, hpx⟩ ↦ hpx ▸ hne p hp)
      (htc.image _ (continuous_fst.comp continuous_subtypeVal).continuousOn)
  set ρ : graphs v → ℝ := fun p ↦ p.val.2 / dist p.val.1 v
  have hρ : ContinuousOn ρ t := by
    refine ContinuousOn.div (continuous_snd.comp continuous_subtypeVal).continuousOn
      ((continuous_fst.comp continuous_subtypeVal).dist continuous_const).continuousOn
      fun p hp ↦ dist_ne_zero.2 (hne p hp)
  have hρQ : ∀ p ∈ t, ρ p ∈ range ((↑) : ℚ → ℝ) := fun p hp ↦ by
    obtain ⟨q, hq⟩ := p.property
    refine ⟨q, ?_⟩
    simp only [ρ, hq]
    rw [mul_div_assoc, div_self (dist_ne_zero.2 (hne p hp)), mul_one]
  have hsnd : (ρ '' t).Subsingleton :=
    subsingleton_of_subset_range_rat (htc.image ρ hρ) (fun _ ⟨p, hp, hpx⟩ ↦ hpx ▸ hρQ p hp)
  intro p hp p' hp'
  have h1 : p.val.1 = p'.val.1 := hfst ⟨p, hp, rfl⟩ ⟨p', hp', rfl⟩
  have h2 : ρ p = ρ p' := hsnd ⟨p, hp, rfl⟩ ⟨p', hp', rfl⟩
  have hd : dist p.val.1 v ≠ 0 := dist_ne_zero.2 (hne p hp)
  refine Subtype.ext (Prod.ext h1 ?_)
  simp only [ρ, h1] at h2
  rw [← h1] at h2
  exact (div_left_inj₀ hd).1 h2

/-- The `q`-th graph as a subset of `X`. -/
def graphSet (v : F) (q : ℚ) : Set (graphs v) := {p | p.val.2 = q * dist p.val.1 v}

/-- Each graph is closed in `X`. -/
theorem isClosed_graphSet (v : F) (q : ℚ) : IsClosed (graphSet v q) :=
  isClosed_eq (continuous_snd.comp continuous_subtypeVal)
    (continuous_const.mul ((continuous_fst.comp continuous_subtypeVal).dist continuous_const))

/-- Each graph has empty interior in `X`. -/
theorem interior_graphSet [PreconnectedSpace F] [Nontrivial F] (v : F) (q : ℚ) :
    interior (graphSet v q) = ∅ := by
  refine eq_empty_iff_forall_notMem.2 fun z hz ↦ ?_
  set U := interior (graphSet v q)
  have hUo : IsOpen U := isOpen_interior
  have hUG : U ⊆ graphSet v q := interior_subset
  -- a point of `U` off the fibre over `v`
  obtain ⟨z', hz'U, hz'v⟩ : ∃ z' ∈ U, z'.val.1 ≠ v := by
    by_cases hzv : z.val.1 = v
    · have hzb : z = base v := eq_base_of_fst_eq hzv
      have hW : IsOpen (graphPt v q ⁻¹' U) := hUo.preimage (continuous_graphPt v q)
      have hvW : v ∈ graphPt v q ⁻¹' U := by
        rw [mem_preimage, graphPt_self, ← hzb]; exact hz
      by_contra hcon
      push Not at hcon
      have hsub : graphPt v q ⁻¹' U = {v} := by
        refine subset_antisymm (fun x hx ↦ ?_) (singleton_subset_iff.2 hvW)
        exact hcon _ hx
      have hcl : IsClopen ({v} : Set F) := ⟨isClosed_singleton, hsub ▸ hW⟩
      rcases isClopen_iff.1 hcl with h | h
      · exact (singleton_nonempty v).ne_empty h
      · obtain ⟨w, hw⟩ := exists_ne v
        have : w ∈ ({v} : Set F) := h ▸ mem_univ w
        exact hw this
    · exact ⟨z, hz, hzv⟩
  set x := z'.val.1
  have hd : 0 < dist x v := dist_pos.2 hz'v
  let ψ : ℚ → graphs v := fun r ↦ graphPt v r x
  have hψ : Continuous ψ := by
    unfold ψ graphPt; fun_prop
  have hψq : ψ q = z' := by
    refine Subtype.ext (Prod.ext rfl ?_)
    exact (hUG hz'U).symm
  have hV : IsOpen (ψ ⁻¹' U) := hUo.preimage hψ
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hV q (by rw [mem_preimage, hψq]; exact hz'U)
  obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn (show (q : ℝ) < q + ε by linarith)
  have hrU : ψ r ∈ U := hball (by
    rw [Metric.mem_ball, Rat.dist_eq, abs_lt]
    constructor <;> linarith)
  have h := hUG hrU
  simp only [graphSet, ψ, graphPt, mem_ofPred_eq] at h
  have : (r : ℝ) = q := mul_right_cancel₀ hd.ne' h
  exact absurd this hr1.ne'

/-- `X` is meagre in itself. -/
theorem isMeagre_univ [PreconnectedSpace F] [Nontrivial F] (v : F) :
    IsMeagre (univ : Set (graphs v)) := by
  have hU : (⋃ q : ℚ, graphSet v q) = univ := by
    refine eq_univ_of_forall fun p ↦ ?_
    obtain ⟨q, hq⟩ := p.property
    exact mem_iUnion.2 ⟨q, hq⟩
  rw [← hU]
  exact isMeagre_iUnion fun q ↦ ((isClosed_graphSet v q).isNowhereDense_iff.2
    (interior_graphSet v q)).isMeagre

/-- The fan is nontrivial. -/
theorem nontrivial_fan : Nontrivial KnasterKuratowskiFan := by
  refine ⟨⟨KnasterKuratowski.toFan KnasterKuratowski.baseParam, KnasterKuratowski.apexPt, ?_⟩⟩
  have : KnasterKuratowski.toFan KnasterKuratowski.baseParam ∈
      ({KnasterKuratowski.apexPt}ᶜ : Set KnasterKuratowskiFan) := by
    rw [← KnasterKuratowski.range_toFan]; exact mem_range_self _
  exact this

/-- TBE-OP-8004 holds: there is a metrizable space with a dispersion point that is meagre in
itself. -/
theorem curated100Frontier8004 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8004 := by
  have : PreconnectedSpace KnasterKuratowskiFan := KnasterKuratowskiFan.preconnectedSpace
  have : Nontrivial KnasterKuratowskiFan := nontrivial_fan
  refine ⟨graphs KnasterKuratowski.apexPt, inferInstance, ?_, inferInstance, fun h ↦ h ?_⟩
  · exact { toPreconnectedSpace := preconnectedSpace _
            exists_point := ⟨base _, isTotallyDisconnected_compl_base
              KnasterKuratowski.isTotallyDisconnected_compl_apexPt⟩ }
  · exact isMeagre_univ _

end TopologyByExample.OpenProblems.Solutions.TbeOp8004
