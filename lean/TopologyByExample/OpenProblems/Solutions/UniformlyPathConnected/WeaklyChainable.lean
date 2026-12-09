/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.UniformlyPathConnected.BucketHandleChainable
public import TopologyByExample.OpenProblems.Solutions.UniformlyPathConnected.Main
public import Mathlib.Topology.MetricSpace.HausdorffAlexandroff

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
