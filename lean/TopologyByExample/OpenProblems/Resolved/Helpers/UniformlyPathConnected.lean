/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.MetricSpace.HausdorffAlexandroff
public import TopologyByExample.OpenProblems.DefinitionsExt
public import TopologyByExample.Spaces.Polish.Bundle08
public import TopologyByExample.Theorems.Consolidated.UniformlyPathConnected

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.Helpers.UniformlyPathConnected`

Consolidated from 2 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: UniformlyPathConnected/BucketHandleChainable.lean
section _Consolidated_001

/-!
# The bucket handle is a chainable continuum

The bucket handle `BucketHandle.Space`, the inverse limit of the unit interval under the tent map,
is a chainable continuum in the sense of the catalogue's `IsChainableContinuum`: for every `ε > 0`
some coordinate projection onto `[0, 1]` has all fibres of diameter less than `ε`
(`bucketHandle_chainable`). The fibres of the projections shrink uniformly by compactness
(`bucketHandle_fibres`).

The file also records the elementary facts about the tent map and its two inverse branches
(`tentBranch`) used to build points of the inverse limit in
`UniformlyPathConnected.WeaklyChainable`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Metric unitInterval
open TopologyByExample.BucketHandle

namespace TopologyByExample.OpenProblems.Solutions.UniformlyPathConnected

/-! ### The tent map -/

/-- The tent map fixes `0`. -/
theorem tent_zero : tent 0 = 0 := Subtype.ext (by
  rw [tent_of_le_half 0 (by simp)]; simp)

/-- The tent map sends `1` to `0`. -/
theorem tent_one : tent 1 = 0 := Subtype.ext (by
  rw [tent_of_half_le 1 (by simp; norm_num)]; simp)

/-- The tent map sends `1/2` to `1`. -/
theorem tent_midpoint : tent BucketHandle.midpoint = 1 := Subtype.ext (by
  rw [tent_of_le_half BucketHandle.midpoint (by norm_num [BucketHandle.midpoint])]
  norm_num [BucketHandle.midpoint])

/-- The two inverse branches `s ↦ s / 2` and `s ↦ 1 - s / 2` of the tent map. -/
noncomputable def tentBranch (b : Bool) (s : I) : I :=
  if b then ⟨1 - (s : ℝ) / 2, by constructor <;> linarith [s.property.1, s.property.2]⟩
  else ⟨(s : ℝ) / 2, by constructor <;> linarith [s.property.1, s.property.2]⟩

/-- The left inverse branch is `s ↦ s / 2`. -/
theorem coe_tentBranch_false (s : I) : (tentBranch false s : ℝ) = s / 2 := rfl

/-- The right inverse branch is `s ↦ 1 - s / 2`. -/
theorem coe_tentBranch_true (s : I) : (tentBranch true s : ℝ) = 1 - s / 2 := rfl

/-- Both branches are right inverses of the tent map. -/
theorem tent_tentBranch (b : Bool) (s : I) : tent (tentBranch b s) = s := by
  apply Subtype.ext
  have h1 := s.property.1
  have h2 := s.property.2
  cases b
  · rw [tent_of_le_half _ (by rw [coe_tentBranch_false]; linarith), coe_tentBranch_false]
    ring
  · rw [tent_of_half_le _ (by rw [coe_tentBranch_true]; linarith), coe_tentBranch_true]
    ring

/-! ### Coordinates of the bucket handle -/

/-- The bonding relation between successive coordinates of the bucket handle. -/
theorem bucketHandle_tent_succ (y : Space) (n : ℕ) : tent (y.val (n + 1)) = y.val n :=
  y.property n

/-- Each coordinate of the bucket handle is continuous. -/
theorem continuous_bucketHandle_coord (n : ℕ) : Continuous fun y : Space ↦ y.val n :=
  (continuous_apply n).comp continuous_subtypeVal

/-- Each coordinate of the bucket handle is onto `[0, 1]`. -/
theorem bucketHandle_coord_surjective (n : ℕ) : Function.Surjective fun y : Space ↦ y.val n :=
  surjective_projection n

/-- A point of the bucket handle with some coordinate `0` has `0`-th coordinate `0`. -/
theorem bucketHandle_eq_zero {y : Space} {k : ℕ} (h : y.val k = 0) : y.val 0 = 0 := by
  induction k with
  | zero => exact h
  | succ k ih => exact ih (by rw [← bucketHandle_tent_succ y k, h, tent_zero])

/-- A coordinate `y (n + 1)` equal to `1/2` forces `T (y 0) = 0`. -/
theorem tent_eq_zero_of_half {y : Space} {n : ℕ} (h : (y.val (n + 1) : ℝ) = 1 / 2) :
    tent (y.val 0) = 0 := by
  have h1 : y.val n = 1 := by
    rw [← bucketHandle_tent_succ y n, show y.val (n + 1) = BucketHandle.midpoint from Subtype.ext h,
      tent_midpoint]
  cases n with
  | zero => rw [h1, tent_one]
  | succ m =>
    have : y.val m = 0 := by rw [← bucketHandle_tent_succ y m, h1, tent_one]
    rw [bucketHandle_eq_zero this, tent_zero]

/-! ### Chainability -/

/-- A metric on the bucket handle compatible with its topology. -/
@[instance_reducible]
noncomputable def bucketHandleMetric : MetricSpace Space :=
  TopologicalSpace.metrizableSpaceMetric Space

section
attribute [local instance] bucketHandleMetric

/-- The fibres of the coordinate projections of the bucket handle shrink uniformly. -/
theorem bucketHandle_fibres {ε : ℝ} (hε : 0 < ε) :
    ∃ n, ∀ a b : Space, a.val n = b.val n → dist a b < ε := by
  let D : ℕ → Set (Space × Space) := fun n ↦ {p | p.1.val n = p.2.val n ∧ ε ≤ dist p.1 p.2}
  have hD : ∀ n, IsClosed (D n) := fun n ↦
    (isClosed_eq ((continuous_bucketHandle_coord n).comp continuous_fst)
      ((continuous_bucketHandle_coord n).comp continuous_snd)).inter
      (isClosed_le continuous_const continuous_dist)
  have hanti : Antitone D := antitone_nat_of_succ_le fun n p hp ↦
    ⟨by rw [← bucketHandle_tent_succ p.1 n, ← bucketHandle_tent_succ p.2 n, hp.1], hp.2⟩
  have hempty : (univ : Set (Space × Space)) ∩ ⋂ n, D n = ∅ := by
    refine eq_empty_iff_forall_notMem.2 fun p hp ↦ ?_
    have hp' := hp.2
    have heq : p.1 = p.2 := Subtype.ext (funext fun n ↦ (mem_iInter.1 hp' n).1)
    have := (mem_iInter.1 hp' 0).2
    rw [heq, dist_self] at this
    linarith
  obtain ⟨n, hn⟩ := isCompact_univ.elim_directed_family_closed D hD
    (Set.disjoint_iff_inter_eq_empty.2 hempty) hanti.directed_ge
  refine ⟨n, fun a b hab ↦ ?_⟩
  by_contra hlt
  exact Set.disjoint_left.1 hn (mem_univ (a, b)) ⟨hab, not_lt.1 hlt⟩

/-- The bucket handle is a chainable continuum. -/
theorem bucketHandle_chainable : IsChainableContinuum Space := by
  refine ⟨⟨⟨inferInstance, inferInstance, inferInstance, inferInstance⟩, inferInstance⟩,
    fun ε hε ↦ ?_⟩
  obtain ⟨n, hn⟩ := bucketHandle_fibres hε
  exact ⟨fun y ↦ y.val n, continuous_bucketHandle_coord n, bucketHandle_coord_surjective n,
    fun _ x₁ x₂ h₁ h₂ ↦ hn _ _ (h₁.trans h₂.symm)⟩

end

end TopologyByExample.OpenProblems.Solutions.UniformlyPathConnected

end
end _Consolidated_001

-- Source: UniformlyPathConnected/WeaklyChainable.lean
section _Consolidated_002

/-!
# Path connected homogeneous continua are images of the bucket handle

Let `X` be a compact metric space with a base point `x₀` and a compact set `K` of pairs of paths
`(p, q)` with `p 0 = x₀` and `p 1 = q 1`, such that every point of `X` is `q 0` for some pair in
`K`. Then `X` is a continuous image of the bucket handle `BucketHandle.Space`, the inverse limit of
the unit interval under the tent map (`exists_surjective_of_compact_pairs`). A point `y` of the
inverse limit is sent to `Ψ (g (β y), T (y 0))`, where `g` maps the Cantor space onto `K`
(Hausdorff–Alexandroff), `Ψ (p, q)` runs along `p` and back along `q` (`outBack`), and `β y`
(`bits`) records on which side of `1/2` each coordinate `y (n + 1)` lies.

Combined with the compact family of pairs of paths built in the proof of Prajs's theorem
(`uniformlyPathConnected_of_homogeneous`), this shows that every nonempty compact, homogeneous,
path connected metric space is a continuous image of the bucket handle
(`exists_surjective_of_homogeneous`), and hence, the bucket handle being chainable
(`bucketHandle_chainable`), that path connected homogeneous continua are weakly chainable.

*Open Problems in Topology II* (Ch. 37) states that uniformly path connected continua are weakly
chainable, without proof, and J. R. Prajs (Topology Proc. 48 (2016)) records that path connected
homogeneous continua are weakly chainable, proved in his paper in Adv. Math. 273 (2015), which was
not read. The argument here is the agents' own and uses standard facts only. Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Metric unitInterval
open TopologyByExample.BucketHandle

namespace TopologyByExample.OpenProblems.Solutions.UniformlyPathConnected

variable {X : Type*} [MetricSpace X]

/-- Run along `z.1` from `z.1 0` to `z.1 1`, then backwards along `z.2` to `z.2 0`. -/
noncomputable def outBack (z : C(I, X) × C(I, X)) (s : I) : X :=
  if (s : ℝ) ≤ 1 / 2 then z.1 (projIcc 0 1 zero_le_one (2 * s))
  else z.2 (projIcc 0 1 zero_le_one (2 - 2 * s))

/-- The path `outBack z` starts at the start of `z.1`. -/
theorem outBack_zero (z : C(I, X) × C(I, X)) : outBack z 0 = z.1 0 := by
  simp only [outBack, Icc.coe_zero, mul_zero]
  rw [ite_eq_left (by norm_num), projIcc_left]
  rfl

/-- The path `outBack z` ends at the start of `z.2`. -/
theorem outBack_one (z : C(I, X) × C(I, X)) : outBack z 1 = z.2 0 := by
  simp only [outBack, Icc.coe_one]
  rw [ite_eq_right (by norm_num), show (2 : ℝ) - 2 * 1 = 0 by norm_num, projIcc_left]
  rfl

/-- `outBack` is jointly continuous along a continuous family of pairs of paths with matching
ends. -/
theorem continuous_outBack {α : Type*} [TopologicalSpace α] {g : α → C(I, X) × C(I, X)}
    (hg : Continuous g) (hg1 : ∀ a, (g a).1 1 = (g a).2 1) :
    Continuous fun p : α × I ↦ outBack (g p.1) p.2 := by
  unfold outBack
  refine Continuous.if_le ?_ ?_ (by fun_prop) continuous_const ?_
  · exact (continuous_eval.comp ((continuous_fst.comp (hg.comp continuous_fst)).prodMk
      ((continuous_projIcc (a := (0 : ℝ)) (b := 1) (h := zero_le_one)).comp (by fun_prop))))
  · exact (continuous_eval.comp ((continuous_snd.comp (hg.comp continuous_fst)).prodMk
      ((continuous_projIcc (a := (0 : ℝ)) (b := 1) (h := zero_le_one)).comp (by fun_prop))))
  · intro p hp
    rw [hp, show (2 : ℝ) * (1 / 2) = 1 by norm_num, show (2 : ℝ) - 1 = 1 by norm_num,
      projIcc_right]
    exact hg1 p.1

/-- The Cantor coordinate of a point of the inverse limit: on which side of `1/2` each
coordinate `y (n + 1)` lies. -/
noncomputable def bits (y : Space) : ℕ → Bool := fun n ↦ decide ((1 / 2 : ℝ) ≤ y.val (n + 1))

/-- The Cantor coordinate is continuous at every point with `T (y 0) ≠ 0`. -/
theorem continuousAt_bits {y : Space} (hy : tent (y.val 0) ≠ 0) : ContinuousAt bits y := by
  refine continuousAt_pi.2 fun n ↦ ?_
  have hne : (y.val (n + 1) : ℝ) ≠ 1 / 2 := fun h ↦ hy (tent_eq_zero_of_half h)
  have hc : Continuous fun y : Space ↦ (y.val (n + 1) : ℝ) :=
    continuous_subtypeVal.comp (continuous_bucketHandle_coord (n + 1))
  rcases hne.lt_or_gt with hlt | hgt
  · have hev : ∀ᶠ y' in 𝓝 y, (y'.val (n + 1) : ℝ) < 1 / 2 :=
      hc.continuousAt.eventually (gt_mem_nhds hlt)
    refine (continuousAt_const (y := bits y n)).congr (hev.mono fun y' hy' ↦ ?_)
    simp only [bits, decide_eq_decide]
    constructor <;> intro h <;> linarith
  · have hev : ∀ᶠ y' in 𝓝 y, 1 / 2 < (y'.val (n + 1) : ℝ) :=
      hc.continuousAt.eventually (lt_mem_nhds hgt)
    refine (continuousAt_const (y := bits y n)).congr (hev.mono fun y' hy' ↦ ?_)
    simp only [bits, decide_eq_decide]
    constructor <;> intro <;> linarith

/-- The point of the inverse limit with `T (y 0) = 1` whose Cantor coordinate is `c`. -/
noncomputable def thread (c : ℕ → Bool) : ℕ → I
  | 0 => BucketHandle.midpoint
  | n + 1 => tentBranch (c n) (thread c n)

/-- Every coordinate of `thread c` lies strictly between `0` and `1`. -/
theorem thread_mem_Ioo (c : ℕ → Bool) (n : ℕ) :
    0 < (thread c n : ℝ) ∧ (thread c n : ℝ) < 1 := by
  induction n with
  | zero => norm_num [thread, BucketHandle.midpoint]
  | succ n ih =>
    simp only [thread]
    cases c n
    · rw [coe_tentBranch_false]; constructor <;> linarith
    · rw [coe_tentBranch_true]; constructor <;> linarith

/-- `thread c` is a point of the inverse limit. -/
theorem thread_mem (c : ℕ → Bool) :
    thread c ∈ SequentialInverseLimit.carrier (fun _ : ℕ ↦ tent) :=
  fun _ ↦ tent_tentBranch _ _

/-- The Cantor coordinate of `thread c` is `c`. -/
theorem bits_thread (c : ℕ → Bool) : bits ⟨thread c, thread_mem c⟩ = c := by
  funext n
  have h := thread_mem_Ioo c n
  have key : ∀ b : Bool, decide ((1 / 2 : ℝ) ≤ tentBranch b (thread c n)) = b := by
    intro b
    cases b
    · rw [coe_tentBranch_false]; simp only [decide_eq_false_iff_not, not_le]; linarith
    · rw [coe_tentBranch_true]; simp only [decide_eq_true_eq]; linarith
  exact key (c n)

/-- A compact metric space swept out by a compact family of pairs of paths `(p, q)` with
`p 0 = x₀` and `p 1 = q 1`, every point being some `q 0`, is a continuous image of the inverse
limit of the unit interval under the tent map. -/
theorem exists_surjective_of_compact_pairs (x₀ : X) (K : Set (C(I, X) × C(I, X)))
    (hK : IsCompact K) (hKp : ∀ z ∈ K, z.1 0 = x₀ ∧ z.1 1 = z.2 1)
    (hKs : ∀ x, ∃ z ∈ K, z.2 0 = x) :
    ∃ f : Space → X, Continuous f ∧ Function.Surjective f := by
  have : CompactSpace K := isCompact_iff_compactSpace.1 hK
  obtain ⟨z₀, hz₀, -⟩ := hKs x₀
  have : Nonempty K := ⟨⟨z₀, hz₀⟩⟩
  obtain ⟨g₀, hg₀, hg₀s⟩ := exists_nat_bool_continuous_surjective_of_compact K
  set g : (ℕ → Bool) → C(I, X) × C(I, X) := fun c ↦ (g₀ c).val with hg_def
  have hg : Continuous g := continuous_subtypeVal.comp hg₀
  have hgK : ∀ c, g c ∈ K := fun c ↦ (g₀ c).property
  set Φ : (ℕ → Bool) × I → X := fun p ↦ outBack (g p.1) p.2 with hΦ_def
  have hΦ : Continuous Φ := continuous_outBack hg fun c ↦ (hKp _ (hgK c)).2
  have hΦ0 : ∀ c, Φ (c, 0) = x₀ := fun c ↦ by
    simp only [hΦ_def, outBack_zero]; exact (hKp _ (hgK c)).1
  have hcpt : Continuous fun y : Space ↦ tent (y.val 0) :=
    tent.continuous.comp (continuous_bucketHandle_coord 0)
  refine ⟨fun y ↦ Φ (bits y, tent (y.val 0)), continuous_iff_continuousAt.2 fun y ↦ ?_, ?_⟩
  · by_cases hy : tent (y.val 0) = 0
    · -- near a point with `T (y 0) = 0`, the image is close to `x₀`
      refine Metric.tendsto_nhds.2 fun ε hε ↦ ?_
      have hP : ∀ c ∈ (univ : Set (ℕ → Bool)),
          ∀ᶠ w : I × (ℕ → Bool) in 𝓝 ((0 : I), c), dist (Φ (w.2, w.1)) x₀ < ε := by
        intro c _
        have ht := ((hΦ.comp continuous_swap).tendsto ((0 : I), c))
        simp only [Function.comp_def] at ht
        have := Metric.tendsto_nhds.1 ht ε hε
        simpa [Prod.swap, hΦ0] using this
      have hev := isCompact_univ.eventually_forall_of_forall_eventually
        (P := fun s c ↦ dist (Φ (c, s)) x₀ < ε) hP
      have ht : Tendsto (fun y : Space ↦ tent (y.val 0)) (𝓝 y) (𝓝 0) := hy ▸ hcpt.tendsto y
      filter_upwards [ht.eventually hev] with y' hy'
      simpa [hy, hΦ0] using hy' (bits y') (mem_univ _)
    · exact hΦ.continuousAt.comp ((continuousAt_bits hy).prodMk hcpt.continuousAt)
  · intro x
    obtain ⟨z, hzK, rfl⟩ := hKs x
    obtain ⟨c, hc⟩ := hg₀s ⟨z, hzK⟩
    refine ⟨⟨thread c, thread_mem c⟩, ?_⟩
    simp only [bits_thread]
    rw [show thread c 0 = BucketHandle.midpoint from rfl, tent_midpoint]
    simp only [hΦ_def, outBack_one, hg_def, hc]

/-- A nonempty compact, homogeneous, path connected metric space is a continuous image of the
inverse limit of the unit interval under the tent map. The compact family of pairs of paths is
the one built in the proof of `uniformlyPathConnected_of_homogeneous`. -/
theorem exists_surjective_of_homogeneous {X : Type*} [MetricSpace X] [CompactSpace X]
    [Nonempty X] [PathConnectedSpace X] (hX : ∀ x y : X, ∃ h : X ≃ₜ X, h x = y) :
    ∃ f : Space → X, Continuous f ∧ Function.Surjective f := by
  obtain ⟨x₀⟩ := ‹Nonempty X›
  have hsurj : (fun w : C(I, X) × C(I, X) ↦ w.2 0) '' goodPairs x₀ = univ :=
    eq_univ_of_forall fun x ↦ (goodPairs_dest_surjective x₀ x).imp fun z hz ↦ hz
  obtain ⟨K, hK, hKS, hKsurj⟩ := exists_isCompact_image_eq_univ
    ((continuous_eval_const 0).comp continuous_snd) hsurj
    fun z hz r hr ↦ goodPairs_dest_nhds hX x₀ hz hr
  have hcl : closure (goodPairs x₀) ⊆
      {z : C(I, X) × C(I, X) | z.1 0 = x₀ ∧ z.1 1 = z.2 1} :=
    closure_minimal (fun z hz ↦ ⟨hz.1, hz.2.1⟩)
      ((isClosed_eq ((continuous_eval_const 0).comp continuous_fst) continuous_const).inter
        (isClosed_eq ((continuous_eval_const 1).comp continuous_fst)
          ((continuous_eval_const 1).comp continuous_snd)))
  refine exists_surjective_of_compact_pairs x₀ K hK (fun z hz ↦ hcl (hKS hz)) fun x ↦ ?_
  obtain ⟨z, hzK, hz⟩ := (hKsurj.symm ▸ mem_univ x : x ∈ _ '' K)
  exact ⟨z, hzK, hz⟩

end TopologyByExample.OpenProblems.Solutions.UniformlyPathConnected

end
end _Consolidated_002
