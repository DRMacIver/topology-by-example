/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Engelking.Glossary.Ch8
import Engelking.Ch1.Part1
import Engelking.Ch1.Part2
import Engelking.Ch2.Part1
import Engelking.Ch3.Part1
import Engelking.Ch4.Part1
import Engelking.Ch8.Part1

/-!
# `Engelking.Ch8.Part2` (part 2 of 3)

This module consolidates 41 items of the library, each in its own section, in dependency order:

* `Engelking.Ch8.S8_2.I8_2_2`
* `Engelking.Ch8.S8_2.I8_2_5`
* `Engelking.Ch8.S8_2.I8_2_6`
* `Engelking.Ch8.S8_2.I8_2_7`
* `Engelking.Ch8.S8_2.I8_2_D_bounded_metric_uniformity`
* `Engelking.Ch8.S8_2.I8_2_D_embedding`
* `Engelking.Ch8.S8_2.I8_2_D_product_metric`
* `Engelking.Ch8.S8_2.I8_2_D_product_topology`
* `Engelking.Ch8.S8_2.I8_2_D_product_uniformity`
* `Engelking.Ch8.S8_2.I8_2_D_projection_uniformly_continuous`
* `Engelking.Ch8.S8_2.I8_2_D_subspace_metric`
* `Engelking.Ch8.S8_2.I8_2_D_subspace_topology`
* `Engelking.Ch8.S8_2.I8_2_D_subspace_uniformity`
* `Engelking.Ch8.S8_2.I8_2_D_uniform_convergence_bu`
* `Engelking.Ch8.S8_2.I8_2_D_uniform_convergence_compacta`
* `Engelking.Ch8.S8_2.I8_2_D_uniform_convergence_metric_remark`
* `Engelking.Ch8.S8_2.I8_2_D_weight_embedding`
* `Engelking.Ch8.S8_3.I8_3_1`
* `Engelking.Ch8.S8_3.I8_3_10`
* `Engelking.Ch8.S8_3.I8_3_11`
* `Engelking.Ch8.S8_3.I8_3_6`
* `Engelking.Ch8.S8_3.I8_3_5`
* `Engelking.Ch8.S8_3.I8_3_7`
* `Engelking.Ch8.S8_3.I8_3_9`
* `Engelking.Ch8.S8_3.I8_3_13`
* `Engelking.Ch8.S8_3.I8_3_15`
* `Engelking.Ch8.S8_3.I8_3_4`
* `Engelking.Ch8.S8_3.I8_3_D_cauchy_correspondence`
* `Engelking.Ch8.S8_3.I8_3_20`
* `Engelking.Ch8.S8_3.I8_3_21`
* `Engelking.Ch8.S8_3.I8_3_D_complete_invariant`
* `Engelking.Ch8.S8_3.I8_3_D_intersection_point`
* `Engelking.Ch8.S8_3.I8_3_D_tb_image`
* `Engelking.Ch8.S8_4.I8_4_1`
* `Engelking.Ch8.S8_4.I8_4_2`
* `Engelking.Ch8.S8_4.I8_4_4`
* `Engelking.Ch8.S8_4.I8_4_10`
* `Engelking.Ch8.S8_4.I8_4_5`
* `Engelking.Ch8.S8_4.I8_4_7`
* `Engelking.Ch8.S8_4.I8_4_D_SI4prime`
* `Engelking.Ch8.S8_4.I8_4_D_SI5`

The items collected here come from the raw import described in `lean/Textbooks/Engelking/manifest.yaml`. This
file was assembled by `tools/consolidate_textbook.py`, a generator written by Claude (Anthropic's AI model)
working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

section I8_2_2

open Set Topology
namespace Engelking

universe u

-- LOCAL DEF: the natural metric `|x - y|` on the closed unit interval `I`, used to induce the
-- uniformity of Example 8.2.2 (the item says "the uniformity induced by the natural metric on I").
/-- The natural metric `ρ(x, y) = |x - y|` on `I = [0,1]`. -/
def intervalMetric (x y : unitInterval) : ℝ := |(x : ℝ) - (y : ℝ)|

/-- `intervalMetric` is symmetric. -/
private lemma intervalMetric_symm (x y : unitInterval) : intervalMetric x y = intervalMetric y x :=
  abs_sub_comm _ _

/-- The entourages `{(x,y) : ρ(x,y) < 1/2^i}` of `intervalMetric` are entourages of the diagonal. -/
private lemma pseudo_diag_intervalMetric (i : ℕ) :
    IsDiagEntourage (pseudoEntourage intervalMetric i) := by
  refine ⟨fun p hp => ?_, ?_⟩
  · have hp' : p.1 = p.2 := hp
    show intervalMetric p.1 p.2 < 1 / (2 : ℝ) ^ i
    rw [hp']
    unfold intervalMetric
    rw [sub_self, abs_zero]
    positivity
  · ext p
    show intervalMetric p.2 p.1 < 1 / (2 : ℝ) ^ i ↔ intervalMetric p.1 p.2 < 1 / (2 : ℝ) ^ i
    rw [intervalMetric_symm p.2 p.1]

/-- The entourages `{(x,y) : ρ(x,y) < 1/2^i}` with `i ≥ 1` belong to `metricUniformity intervalMetric`. -/
private lemma pseudo_mem_metric {i : ℕ} (hi : 1 ≤ i) :
    pseudoEntourage intervalMetric i ∈ metricUniformity intervalMetric :=
  ⟨pseudo_diag_intervalMetric i, intervalMetric, Set.mem_singleton _, i, hi,
    pseudo_diag_intervalMetric i, subset_rfl⟩

/-- Every member of `metricUniformity intervalMetric` contains some `pseudoEntourage` with index `≥ 1`. -/
private lemma exists_pseudo_sub {V : Set (unitInterval × unitInterval)}
    (hV : V ∈ metricUniformity intervalMetric) :
    ∃ i : ℕ, 1 ≤ i ∧ pseudoEntourage intervalMetric i ⊆ V := by
  obtain ⟨-, ρ', hρ', i, hi, -, hsub⟩ := hV
  rw [Set.mem_singleton_iff.1 hρ'] at hsub
  exact ⟨i, hi, hsub⟩

/-- The sets `{t | |a - t| < r}` are open in `I`. -/
private lemma isOpen_abs_lt (a : unitInterval) (r : ℝ) :
    IsOpen {t : unitInterval | |(a : ℝ) - t| < r} :=
  isOpen_lt (continuous_const.sub continuous_subtypeVal).abs continuous_const

/-- In `I`, an open set around `a` contains the `1/2^j`-neighbourhood of `a` for some `j ≥ 1`. -/
private lemma exists_pow_sub_mem {a : unitInterval} {V : Set unitInterval} (hV : IsOpen V)
    (ha : a ∈ V) :
    ∃ j : ℕ, 1 ≤ j ∧ ∀ t : unitInterval, |(a : ℝ) - t| < 1 / (2 : ℝ) ^ j → t ∈ V := by
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hV a ha
  obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one hε (by norm_num : (1 / 2 : ℝ) < 1)
  rw [one_div_pow] at hn
  have key : 1 / (2 : ℝ) ^ (n + 1) ≤ 1 / (2 : ℝ) ^ n :=
    one_div_le_one_div_of_le (by positivity) (pow_le_pow_right₀ (by norm_num) (by omega))
  refine ⟨n + 1, by omega, fun t ht => hball ?_⟩
  rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_sub_comm]
  linarith

/-- Helper: the basic entourages of the power uniformity with indices `j a ≥ 1` on a finite set `I`. -/
private lemma mem_powUniformity_of_pos {S : Type u} (I : Finset S) (j : S → ℕ)
    (hj : ∀ a, 1 ≤ j a) :
    {p : (S → unitInterval) × (S → unitInterval) |
        ∀ a ∈ I, (p.1 a, p.2 a) ∈ pseudoEntourage intervalMetric (j a)}
      ∈ powUniformity (metricUniformity intervalMetric) S := by
  have hdiag : IsDiagEntourage
      {p : (S → unitInterval) × (S → unitInterval) |
        ∀ a ∈ I, (p.1 a, p.2 a) ∈ pseudoEntourage intervalMetric (j a)} := by
    refine ⟨?_, ?_⟩
    · intro p hp
      have hp' : p.1 = p.2 := hp
      intro a _
      show (p.1 a, p.2 a) ∈ pseudoEntourage intervalMetric (j a)
      rw [hp']
      exact (pseudo_diag_intervalMetric (j a)).1 rfl
    · ext p
      exact forall_congr' fun a => imp_congr_right fun _ =>
        isDiag_mem_swap_iff (pseudo_diag_intervalMetric (j a)) _ _
  exact ⟨hdiag, _, mem_productBase.2
    ⟨I, fun a => pseudoEntourage intervalMetric (j a), fun a => pseudo_mem_metric (hj a), rfl⟩,
    subset_rfl⟩

/-- Every `U ∈ 𝒰^S` contains an open set around each point, inside the ball of `U`. -/
private lemma exists_open_sub_ball_pow {S : Type u}
    {W : Set ((S → unitInterval) × (S → unitInterval))}
    (hW : W ∈ powUniformity (metricUniformity intervalMetric) S) (x : S → unitInterval) :
    ∃ O : Set (S → unitInterval), IsOpen O ∧ x ∈ O ∧ O ⊆ ballOf x W := by
  obtain ⟨-, W', hW', hW'W⟩ := hW
  obtain ⟨F, Ws, hWs, rfl⟩ := mem_productBase.1 hW'
  choose j _ hsub using fun a => exists_pseudo_sub (hWs a)
  refine ⟨Set.pi (F : Set S) (fun a => {t | (x a, t) ∈ pseudoEntourage intervalMetric (j a)}),
    isOpen_set_pi F.finite_toSet (fun a _ => isOpen_abs_lt (x a) (1 / (2 : ℝ) ^ (j a))), ?_, ?_⟩
  · intro a _
    show intervalMetric (x a) (x a) < 1 / (2 : ℝ) ^ (j a)
    unfold intervalMetric
    rw [sub_self, abs_zero]
    positivity
  · intro y hy
    have hy' : ∀ a ∈ F, (x a, y a) ∈ pseudoEntourage intervalMetric (j a) := hy
    have hxy : ∀ a ∈ F, ((x, y).1 a, (x, y).2 a) ∈ Ws a :=
      fun a ha => hsub a (hy' a ha)
    exact mem_ballOf.2 (hW'W hxy)

/-- The power uniformity induces the Tychonoff (product) topology on `I^S`
(the case of Example 8.2.2 with the metric uniformity of `intervalMetric`). -/
private lemma inducedBy_pow {S : Type u} :
    InducedBy (powUniformity (metricUniformity intervalMetric) S)
      (inferInstance : TopologicalSpace (S → unitInterval)) := by
  unfold InducedBy
  intro G
  constructor
  · intro hG x hxG
    obtain ⟨I, u, hu, hIG⟩ := isOpen_pi_iff.1 hG x hxG
    have key : ∀ a : S, ∃ j : ℕ, 1 ≤ j ∧
        (a ∈ I → ∀ t : unitInterval, |(x a : ℝ) - t| < 1 / (2 : ℝ) ^ j → t ∈ u a) := by
      intro a
      by_cases ha : a ∈ I
      · obtain ⟨j, hj, hprop⟩ := exists_pow_sub_mem (hu a ha).1 (hu a ha).2
        exact ⟨j, hj, fun _ => hprop⟩
      · exact ⟨1, le_rfl, fun h => absurd h ha⟩
    choose j hj hprop using key
    refine ⟨_, mem_powUniformity_of_pos I j hj, fun y hy => ?_⟩
    have hy' : ∀ a ∈ I, (x a, y a) ∈ pseudoEntourage intervalMetric (j a) := hy
    exact hIG (show y ∈ (I : Set S).pi u from fun a ha =>
      hprop a (Finset.mem_coe.1 ha) (y a) (hy' a (Finset.mem_coe.1 ha)))
  · intro h
    rw [isOpen_iff_forall_mem_open]
    intro x hx
    obtain ⟨V, hVP, hball⟩ := h x hx
    obtain ⟨O, hOopen, hxO, hOV⟩ := exists_open_sub_ball_pow hVP x
    exact ⟨O, fun y hy => hball (hOV hy), hOopen, hxO⟩

/-- Helper: the cylinder over a finitely supported index `g`, with the entourage of index `g a`
on the support of `g`. -/
private def cylinder {S : Type u} (g : S →₀ ℕ) : Set ((S → unitInterval) × (S → unitInterval)) :=
  {p | ∀ a ∈ g.support, (p.1 a, p.2 a) ∈ pseudoEntourage intervalMetric (max (g a) 1)}

/-- Helper: the cylinders belong to the power uniformity. -/
private lemma cylinder_mem_pow {S : Type u} (g : S →₀ ℕ) :
    cylinder g ∈ powUniformity (metricUniformity intervalMetric) S :=
  mem_powUniformity_of_pos g.support (fun a => max (g a) 1) (fun _ => le_max_right _ _)

/-- Helper: every member of the power uniformity contains a cylinder. -/
private lemma exists_cylinder_sub {S : Type u}
    {V : Set ((S → unitInterval) × (S → unitInterval))}
    (hV : V ∈ powUniformity (metricUniformity intervalMetric) S) :
    ∃ g : S →₀ ℕ, cylinder g ⊆ V := by
  classical
  obtain ⟨-, W', hW', hW'V⟩ := hV
  obtain ⟨F, Ws, hWs, rfl⟩ := mem_productBase.1 hW'
  choose j hj hsub using fun a => exists_pseudo_sub (hWs a)
  obtain ⟨g, hg⟩ : ∃ g : S →₀ ℕ, ∀ a, g a = if a ∈ F then j a else 0 :=
    ⟨Finsupp.onFinset F (fun a => if a ∈ F then j a else 0) (fun a ha => by
      by_contra h
      exact ha (by simp [h])), fun a => Finsupp.onFinset_apply⟩
  refine ⟨g, fun p hp => hW'V ?_⟩
  have hp0 : ∀ a ∈ g.support, (p.1 a, p.2 a) ∈ pseudoEntourage intervalMetric (max (g a) 1) :=
    hp
  intro a ha
  have hga : g a = j a := by rw [hg a]; simp [ha]
  have hsupp : a ∈ g.support := Finsupp.mem_support_iff.2 (by
    rw [hga]
    have := hj a
    omega)
  have h1 := hp0 a hsupp
  rw [hga, max_eq_left (hj a)] at h1
  exact hsub a h1

/-- Helper: the Tychonoff character bound. A base for the power uniformity gives a base at every
point `x` of `I^S`, made of interiors of balls, so `χ(x) ≤ |B|`. -/
private lemma charAt_le_mk_of_base {S : Type u} (x : S → unitInterval)
    {B : Set (Set ((S → unitInterval) × (S → unitInterval)))}
    (hB : IsBaseForUniformity (powUniformity (metricUniformity intervalMetric) S) B) :
    charAt x ≤ Cardinal.mk B := by
  refine charAt_le_iff.2 ⟨(fun W => interior (ballOf x W)) '' B, ⟨?_, ?_⟩, Cardinal.mk_image_le⟩
  · rintro _ ⟨W, hW, rfl⟩
    unfold IsNbhd
    obtain ⟨O, hOo, hxO, hOW⟩ := exists_open_sub_ball_pow (hB.1 hW) x
    exact ⟨isOpen_interior, mem_interior.2 ⟨O, hOW, hOo, hxO⟩⟩
  · intro N hN
    obtain ⟨hNo, hxN⟩ := hN
    obtain ⟨V, hVP, hball⟩ := (inducedBy_pow (S := S) N).1 hNo x hxN
    obtain ⟨W, hW, hWV⟩ := hB.2 V hVP
    refine ⟨interior (ballOf x W), ⟨W, hW, rfl⟩, ?_, ?_⟩
    · obtain ⟨O, hOo, hxO, hOW⟩ := exists_open_sub_ball_pow (hB.1 hW) x
      exact mem_interior.2 ⟨O, hOW, hOo, hxO⟩
    · intro y hy
      exact hball (mem_ballOf.2 (hWV (mem_ballOf.1 (interior_subset hy))))

/-- Engelking 8.2.2. The uniformity `𝒰^m` on the power `I^m` of the uniformity `𝒰` of the
natural metric on `I` (with `m ≥ ℵ₀` indexing the coordinates) induces the product (Tychonoff cube)
topology of `I^m`, which is the topology of the Tychonoff cube of weight `m`. -/
theorem inducedBy_powUniformity_metricUniformity_intervalMetric_tychonoffCube {m : Cardinal.{u}}
    (hm : Cardinal.aleph0 ≤ m) :
    InducedBy (powUniformity (metricUniformity intervalMetric) m.out)
      (inferInstance : TopologicalSpace (TychonoffCube m)) := by
  have _hm := hm
  exact inducedBy_pow

/-- Engelking 8.2.2. The uniformity `𝒰^m` on `I^m` (with `m ≥ ℵ₀`, built from the uniformity of the
natural metric on `I`) has weight `m`: the least cardinality of a base is `m`. The book derives the
upper bound `w(𝒰^m) ≤ m` directly and the lower bound from its Corollary 2.3.25. -/
theorem uniformityWeight_powUniformity_metricUniformity_intervalMetric {m : Cardinal.{u}}
    (hm : Cardinal.aleph0 ≤ m) :
    uniformityWeight (powUniformity (metricUniformity intervalMetric) m.out) = m := by
  have : Infinite m.out := Cardinal.infinite_iff.2 (by rw [Cardinal.mk_out]; exact hm)
  have hcard : Cardinal.mk m.out = m := Cardinal.mk_out m
  unfold uniformityWeight
  apply le_antisymm
  · -- Upper bound: the cylinders over finitely supported indices form a base of size `m`.
    have hbase : IsBaseForUniformity (powUniformity (metricUniformity intervalMetric) m.out)
        (Set.range (fun g : m.out →₀ ℕ => cylinder g)) := by
      refine ⟨?_, ?_⟩
      · rintro _ ⟨g, rfl⟩
        exact cylinder_mem_pow g
      · intro V hV
        obtain ⟨g, hg⟩ := exists_cylinder_sub hV
        exact ⟨cylinder g, ⟨g, rfl⟩, hg⟩
    have hmk : Cardinal.mk (Set.range (fun g : m.out →₀ ℕ => cylinder g)) ≤ m := by
      calc _ ≤ Cardinal.mk (m.out →₀ ℕ) := Cardinal.mk_range_le
        _ = m := by rw [Cardinal.mk_finsupp_nat, hcard, max_eq_left hm]
    refine le_trans (csInf_le' ?_) hmk
    exact ⟨_, hbase, rfl⟩
  · -- Lower bound: every base of the uniformity has cardinality at least `χ(x) = m`.
    refine le_csInf ⟨_, ⟨powUniformity (metricUniformity intervalMetric) m.out,
      ⟨subset_rfl, fun V hV => ⟨V, hV, subset_rfl⟩⟩, rfl⟩⟩ ?_
    rintro κ ⟨B, hB, rfl⟩
    exact (le_of_eq (charAt_tychonoffCube m hm (fun _ => (0 : unitInterval))).symm).trans
      (charAt_le_mk_of_base (fun _ => (0 : unitInterval)) hB)

end Engelking

end I8_2_2

section I8_2_5

open Set Topology
namespace Engelking

universe u

/-- A finite intersection of members of a uniformity is a member of it. -/
private theorem biInter_finset_mem_uniformity {X : Type u} {U : Set (Set (X × X))}
    (hU : IsUniformity U) {ι : Type u} (f : ι → Set (X × X)) (t : Finset ι)
    (hf : ∀ i ∈ t, f i ∈ U) : ⋂ i ∈ t, f i ∈ U := by
  classical
  induction t using Finset.induction_on with
  | empty =>
    obtain ⟨V, hV⟩ := hU.nonempty
    have huniv : IsDiagEntourage (univ : Set (X × X)) :=
      ⟨subset_univ _, Set.ext fun p => by simp [SetRel.inv]⟩
    simpa using hU.up V hV univ huniv (subset_univ _)
  | insert a s ha ih =>
    rw [Finset.set_biInter_insert]
    exact hU.inter _ (hf a (Finset.mem_insert_self _ _)) _
      (ih fun i hi => hf i (Finset.mem_insert_of_mem hi))

/-- Engelking 8.2.5. For a uniformity `𝒰` on a space `X`, every compact set `Z` and every open set `G`
containing `Z` admit some `V ∈ 𝒰` such that the `V`-ball `B(Z, V)` about `Z` lies in `G`. -/
theorem exists_mem_uniformity_ballOfSet_subset_of_isCompact {X : Type u} [TopologicalSpace X]
    (U : Set (Set (X × X))) (hU : IsUniformityOnSpace X U)
    (Z : Set X) (hZ : IsCompact Z) (G : Set X) (hG : IsOpen G) (hZG : Z ⊆ G) :
    ∃ V ∈ U, ballOfSet Z V ⊆ G := by
  -- For each `x ∈ Z` pick `V x ∈ 𝒰` with `B(x, 2 V x) ⊆ G`.
  have hloc : ∀ x ∈ Z, ∃ V ∈ U, ballOf x (SetRel.comp V V) ⊆ G := by
    intro x hx
    obtain ⟨W, hW, hWG⟩ := (hU.2 G).1 hG x (hZG hx)
    obtain ⟨V, hV, hVW⟩ := hU.1.comp W hW
    exact ⟨V, hV, fun y hy => hWG (mem_ballOf.2 (hVW (mem_ballOf.1 hy)))⟩
  choose! V hVU hVG using hloc
  -- The interiors of the balls `B(x, V x)`, `x ∈ Z`, cover `Z`.
  have hcov : ∀ x ∈ Z, x ∈ interior (ballOf x (V x)) := fun x hx =>
    (isNbhd_interior_ballOf_of_isUniformityOnSpace U hU x (V x) (hVU x hx)).2
  obtain ⟨t, ht⟩ := hZ.elim_finite_subcover (fun z : Z => interior (ballOf (z : X) (V z)))
    (fun _ => isOpen_interior) (fun x hx => mem_iUnion.2 ⟨⟨x, hx⟩, hcov x hx⟩)
  refine ⟨⋂ i ∈ t, V (i : X), biInter_finset_mem_uniformity hU.1 (fun i : Z => V (i : X)) t
    (fun i _ => hVU (i : X) i.2), ?_⟩
  intro y hy
  simp only [ballOfSet, mem_iUnion₂] at hy
  obtain ⟨x, hxZ, hxy⟩ := hy
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 (ht hxZ)
  have hix : ((i : X), x) ∈ V (i : X) := mem_ballOf.1 (interior_subset hxi)
  have hxyi : (x, y) ∈ V (i : X) := mem_iInter₂.1 (mem_ballOf.1 hxy) i hi
  exact hVG (i : X) i.2 (mem_ballOf.2 ⟨x, hix, hxyi⟩)

end Engelking

end I8_2_5

section I8_2_6

open Set Topology
namespace Engelking

universe u v

/-- Engelking 8.2.6. Let `X` be a Hausdorff space and let `Y` carry the topology induced by a uniformity `𝒰`.
The topology on `Y^X = C(X, Y)` induced by the uniformity of uniform convergence on compacta coincides with the
compact-open topology. -/
theorem topOfUniformity_compactConvergence_eq_compactOpen {X : Type u} [TopologicalSpace X] [T2Space X]
    {Y : Type v} [TopologicalSpace Y] {U : Set (Set (Y × Y))} (hU : IsUniformity U)
    (hY : InducedBy U (inferInstance : TopologicalSpace Y)) :
    topOfUniformity (uniformityOfCompactConvergence (X := X) U)
        (isUniformity_uniformityOfCompactConvergence (X := X) hU) =
      (ContinuousMap.compactOpen : TopologicalSpace C(X, Y)) := by
  -- The topology of `Y` is the one induced by `𝒰`, so we may identify it with that of the uniform space `(Y, 𝒰)`.
  have hYt : (inferInstance : TopologicalSpace Y) = hU.uniformSpace.toTopologicalSpace :=
    TopologicalSpace.ext_iff.2 fun G => (hY G).trans (inducedBy_topOfUniformity hU G).symm
  subst hYt
  -- Both uniformities on `C(X, Y)` have the same entourage filter (the book's uniform convergence on compacta).
  have hcore : (@isUniformity_uniformityOfCompactConvergence X _ Y hU.uniformSpace.toTopologicalSpace U hU).core =
      (@ContinuousMap.compactConvergenceUniformSpace X Y _ hU.uniformSpace).toCore := by
    apply UniformSpace.Core.ext
    exact (uniformity_compactConvergence_eq hU).symm
  rw [(@isUniformity_uniformityOfCompactConvergence X _ Y hU.uniformSpace.toTopologicalSpace U hU).topOfUniformity_eq,
    hcore]
  exact (UniformSpace.toCore_toTopologicalSpace _).trans rfl

end Engelking

end I8_2_6

section I8_2_7

open Set Topology
namespace Engelking

universe u

/-- Auxiliary: for a compact space `X`, every entourage `V̂` of uniform convergence is one of the sets of formula (3)
(take `Z = X`, which is compact), and conversely each such set contains some `V̂`. Hence the uniformity of uniform
convergence and the uniformity of uniform convergence on compacta coincide. -/
private theorem uniformityOfUniformConvergence_eq_compactConvergence {X : Type u} [TopologicalSpace X]
    [CompactSpace X] {Y : Type u} [TopologicalSpace Y] (U : Set (Set (Y × Y))) :
    uniformityOfUniformConvergence (X := X) U = uniformityOfCompactConvergence (X := X) U := by
  unfold uniformityOfUniformConvergence uniformityOfCompactConvergence uniformityOfBase
  ext V
  constructor
  · rintro ⟨hd, W, ⟨V₀, hV₀, rfl⟩, hWV⟩
    have hB : hatEntourage (X := X) V₀ ∈ compactaBase (X := X) U := by
      refine mem_compactaBase.2 ⟨V₀, hV₀, univ, isCompact_univ, ?_⟩
      ext p
      simp [hatEntourage]
    exact ⟨hd, _, hB, hWV⟩
  · rintro ⟨hd, B, hB, hBV⟩
    obtain ⟨V₀, hV₀, _, -, rfl⟩ := mem_compactaBase.1 hB
    refine ⟨hd, hatEntourage (X := X) V₀, ⟨V₀, hV₀, rfl⟩, ?_⟩
    intro p hp
    exact hBV fun x _ => hp x

/-- Engelking 8.2.7. For a compact space `X` and a uniform space `(Y, 𝒰)` whose uniformity induces the
topology of `Y`, the topology on `Y^X = C(X, Y)` induced by the uniformity of uniform convergence `𝒰̂`
is the compact-open topology. -/
theorem topOfUniformity_uniformityOfUniformConvergence_eq_compactOpen
    {X : Type u} [TopologicalSpace X] (hX : IsCompactSpace X)
    {Y : Type u} [TopologicalSpace Y] {U : Set (Set (Y × Y))} (hU : IsUniformityOnSpace Y U) :
    topOfUniformity (uniformityOfUniformConvergence (X := X) U)
        (isUniformity_uniformityOfUniformConvergence (X := X) hU.1) =
      ContinuousMap.compactOpen := by
  have : T2Space X := hX.1
  have : CompactSpace X := hX.2
  have h := topOfUniformity_compactConvergence_eq_compactOpen (X := X) hU.1 hU.2
  have key : ∀ (S : Set (Set (C(X, Y) × C(X, Y)))) (hS : IsUniformity S),
      S = uniformityOfCompactConvergence (X := X) U →
        topOfUniformity S hS = ContinuousMap.compactOpen := by
    rintro S hS rfl
    exact h
  exact key _ _ (uniformityOfUniformConvergence_eq_compactConvergence (X := X) U)

/-- Engelking 8.2.7. For a compact space `X`, the topology on `Y^X = C(X, Y)` induced by the uniformity of
uniform convergence `𝒰̂` depends only on the topology that the uniformity `𝒰` induces on `Y`: two uniformities
`𝒰` and `𝒱` on `Y`, each inducing the topology of `Y`, give the same topology on `Y^X`. -/
theorem topOfUniformity_uniformityOfUniformConvergence_eq_of_inducedBy
    {X : Type u} [TopologicalSpace X] (hX : IsCompactSpace X)
    {Y : Type u} [TopologicalSpace Y] {U V : Set (Set (Y × Y))}
    (hU : IsUniformityOnSpace Y U) (hV : IsUniformityOnSpace Y V) :
    topOfUniformity (uniformityOfUniformConvergence (X := X) U)
        (isUniformity_uniformityOfUniformConvergence (X := X) hU.1) =
      topOfUniformity (uniformityOfUniformConvergence (X := X) V)
        (isUniformity_uniformityOfUniformConvergence (X := X) hV.1) := by
  exact (topOfUniformity_uniformityOfUniformConvergence_eq_compactOpen hX hU).trans
    (topOfUniformity_uniformityOfUniformConvergence_eq_compactOpen hX hV).symm

end Engelking

end I8_2_7

section I8_2_D_bounded_metric_uniformity

open Set Topology
namespace Engelking

universe u

section Helpers

/-- The entourages `{(x,y) : σ(x,y) < 1/2^i}` of a pseudometric are entourages of the diagonal. -/
private lemma isDiag_pe_aux {Z : Type u} {σ : Z → Z → ℝ} (hσ : IsPseudometric σ) (i : ℕ) :
    IsDiagEntourage (pseudoEntourage σ i) := by
  refine ⟨?_, ?_⟩
  · intro p hp
    have hab : p.1 = p.2 := hp
    show σ p.1 p.2 < 1 / (2 : ℝ) ^ i
    rw [← hab, hσ.1 p.1]
    positivity
  · ext ⟨a, b⟩
    show σ b a < 1 / (2 : ℝ) ^ i ↔ σ a b < 1 / (2 : ℝ) ^ i
    rw [hσ.2.2.1 a b]

/-- The hat of an entourage of the diagonal is an entourage of the diagonal of `Y^X`. -/
private lemma isDiag_hat_aux {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    {E : Set (Y × Y)} (hE : IsDiagEntourage E) :
    IsDiagEntourage (hatEntourage (X := X) E) := by
  constructor
  · refine fun p hp x => ?_
    have hp' : p.1 = p.2 := hp
    rw [hp']
    exact hE.1 rfl
  · ext p
    exact forall_congr' fun x => isDiag_mem_swap_iff hE (p.1 x) (p.2 x)

/-- A bounded metric is bounded above. -/
private lemma exists_bound_aux {Z : Type u} {σ : Z → Z → ℝ} (hb : IsBoundedMetric σ) :
    ∃ M : ℝ, ∀ x y, σ x y ≤ M := by
  refine ⟨(diam σ univ).toReal, fun x y => ?_⟩
  have hb' : diam σ univ < ⊤ := hb
  have key : ENNReal.ofReal (σ x y) ≤ diam σ univ := by
    unfold diam
    exact le_iSup₂_of_le x (mem_univ x) (le_iSup₂_of_le y (mem_univ y) le_rfl)
  exact (ENNReal.ofReal_le_iff_le_toReal hb'.ne).1 key

/-- Each value `σ(f x, g x)` is at most the sup distance. -/
private lemma le_supMetric_aux {X Y : Type u} {σ : Y → Y → ℝ} (hb : IsBoundedMetric σ)
    (f g : X → Y) (x : X) :
    σ (f x) (g x) ≤ supMetric σ f g := by
  unfold supMetric
  have hbdd : BddAbove (Set.range fun z => σ (f z) (g z)) := by
    obtain ⟨M, hM⟩ := exists_bound_aux hb
    exact ⟨M, by rintro _ ⟨z, rfl⟩; exact hM _ _⟩
  exact le_ciSup hbdd x

/-- The sup distance of a pseudometric is nonnegative. -/
private lemma supMetric_nonneg_aux {X Y : Type u} {σ : Y → Y → ℝ} (hσ : IsPseudometric σ)
    (f g : X → Y) : 0 ≤ supMetric σ f g := by
  unfold supMetric
  exact Real.iSup_nonneg fun x => hσ.2.1 _ _

/-- The sup distance is bounded by any nonnegative bound on all values. -/
private lemma supMetric_le_aux {X Y : Type u} {σ : Y → Y → ℝ} (f g : X → Y) {c : ℝ} (hc : 0 ≤ c)
    (h : ∀ x, σ (f x) (g x) ≤ c) : supMetric σ f g ≤ c := by
  unfold supMetric
  exact Real.iSup_le h hc

/-- The sup distance `ρ̂` of a bounded metric is a metric on `Y^X`. -/
private lemma isMetric_supMetric_aux {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (ρ : Y → Y → ℝ) (hρ : IsMetric ρ) (hb : IsBoundedMetric ρ) :
    IsMetric (fun f g : C(X, Y) => supMetric ρ (f : X → Y) (g : X → Y)) := by
  have hp : IsPseudometric ρ := hρ.1
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ?_⟩
  · intro f
    show supMetric ρ (f : X → Y) (f : X → Y) = 0
    exact le_antisymm (supMetric_le_aux _ _ le_rfl fun x => (hp.1 _).le)
      (supMetric_nonneg_aux hp _ _)
  · intro f g
    show 0 ≤ supMetric ρ (f : X → Y) (g : X → Y)
    exact supMetric_nonneg_aux hp _ _
  · intro f g
    show supMetric ρ (f : X → Y) (g : X → Y) = supMetric ρ (g : X → Y) (f : X → Y)
    unfold supMetric
    congr 1
    funext x
    exact hp.2.2.1 _ _
  · intro f g h
    show supMetric ρ (f : X → Y) (h : X → Y) ≤
      supMetric ρ (f : X → Y) (g : X → Y) + supMetric ρ (g : X → Y) (h : X → Y)
    refine supMetric_le_aux _ _
      (add_nonneg (supMetric_nonneg_aux hp _ _) (supMetric_nonneg_aux hp _ _)) fun x => ?_
    calc ρ (f x) (h x) ≤ ρ (f x) (g x) + ρ (g x) (h x) := hp.2.2.2 _ _ _
      _ ≤ supMetric ρ (f : X → Y) (g : X → Y) + supMetric ρ (g : X → Y) (h : X → Y) :=
          add_le_add (le_supMetric_aux hb _ _ x) (le_supMetric_aux hb _ _ x)
  · intro f g h0
    have h0' : supMetric ρ (f : X → Y) (g : X → Y) = 0 := h0
    refine ContinuousMap.ext fun x => ?_
    by_contra hne
    have hpos : 0 < ρ (f x) (g x) :=
      lt_of_le_of_ne (hp.2.1 _ _) fun h => hne (hρ.2 _ _ h.symm)
    have hle := le_supMetric_aux hb (f : X → Y) (g : X → Y) x
    linarith

/-- The metric uniformity of `ρ̂` is the uniformity of uniform convergence of `metricUniformity ρ`. -/
private lemma metricUniformity_sup_aux {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (ρ : Y → Y → ℝ) (hρ : IsMetric ρ) (hb : IsBoundedMetric ρ) :
    metricUniformity (fun f g : C(X, Y) => supMetric ρ (f : X → Y) (g : X → Y)) =
      uniformityOfUniformConvergence (X := X) (metricUniformity ρ) := by
  have hp : IsPseudometric ρ := hρ.1
  have hsup : IsPseudometric (fun f g : C(X, Y) => supMetric ρ (f : X → Y) (g : X → Y)) :=
    (isMetric_supMetric_aux ρ hρ hb).1
  ext V
  constructor
  · rintro ⟨hdV, σ, hσ, i, -, -, hsub⟩
    rw [Set.mem_singleton_iff] at hσ
    rw [hσ] at hsub
    refine ⟨hdV, hatEntourage (X := X) (pseudoEntourage ρ (i + 1)),
      ⟨pseudoEntourage ρ (i + 1), ⟨isDiag_pe_aux hp (i + 1), ρ, Set.mem_singleton _, i + 1,
        by omega, isDiag_pe_aux hp (i + 1), subset_rfl⟩, rfl⟩, ?_⟩
    intro p hp'
    apply hsub
    have hp'' : ∀ x, ρ (p.1 x) (p.2 x) < 1 / (2 : ℝ) ^ (i + 1) := fun x => hp' x
    have hle : supMetric ρ (p.1 : X → Y) (p.2 : X → Y) ≤ 1 / (2 : ℝ) ^ (i + 1) :=
      supMetric_le_aux _ _ (by positivity) fun x => (hp'' x).le
    have hlt : (1 : ℝ) / 2 ^ (i + 1) < 1 / 2 ^ i :=
      one_div_lt_one_div_of_lt (by positivity) (pow_lt_pow_right₀ (by norm_num) (by omega))
    show supMetric ρ (p.1 : X → Y) (p.2 : X → Y) < 1 / (2 : ℝ) ^ i
    linarith
  · rintro ⟨hdV, W, ⟨E, hE, rfl⟩, hWV⟩
    obtain ⟨-, σ, hσ, j, hj, -, hsubE⟩ := hE
    rw [Set.mem_singleton_iff] at hσ
    rw [hσ] at hsubE
    refine ⟨hdV, fun f g : C(X, Y) => supMetric ρ (f : X → Y) (g : X → Y), Set.mem_singleton _,
      j, hj, isDiag_pe_aux hsup j, ?_⟩
    intro p hp'
    have hlt : supMetric ρ (p.1 : X → Y) (p.2 : X → Y) < 1 / (2 : ℝ) ^ j := hp'
    apply hWV
    intro x
    apply hsubE
    show ρ (p.1 x) (p.2 x) < 1 / (2 : ℝ) ^ j
    have hle := le_supMetric_aux hb (p.1 : X → Y) (p.2 : X → Y) x
    linarith

end Helpers

/-- Engelking 8.2.D.bounded-metric-uniformity. If the uniformity `𝒰` on `Y` is induced by a bounded metric `ρ`,
then the uniformity of uniform convergence `Û` on `Y^X = C(X, Y)` has weight at most `ℵ₀`. -/
theorem uniformityWeight_uniformityOfUniformConvergence_le_aleph0 {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] (ρ : Y → Y → ℝ) (U : Set (Set (Y × Y)))
    (hρ : IsMetric ρ) (hb : IsBoundedMetric ρ) (hU : metricUniformity ρ = U)
    (hτ : InducedBy U ‹TopologicalSpace Y›) :
    uniformityWeight (uniformityOfUniformConvergence (X := X) U) ≤ Cardinal.aleph0 := by
  have _ := hb
  have _ := hτ
  subst hU
  have hp : IsPseudometric ρ := hρ.1
  -- The entourages `{ (f,g) : |f x - g x| < 1/2^(n+1) for all x }` form a countable base.
  have hbase : IsBaseForUniformity (uniformityOfUniformConvergence (X := X) (metricUniformity ρ))
      (Set.range fun n : ℕ => hatEntourage (X := X) (pseudoEntourage ρ (n + 1))) := by
    refine ⟨?_, ?_⟩
    · rintro _ ⟨n, rfl⟩
      exact ⟨isDiag_hat_aux (X := X) (isDiag_pe_aux hp (n + 1)),
        hatEntourage (X := X) (pseudoEntourage ρ (n + 1)),
        ⟨pseudoEntourage ρ (n + 1), ⟨isDiag_pe_aux hp (n + 1), ρ, Set.mem_singleton _, n + 1,
          by omega, isDiag_pe_aux hp (n + 1), subset_rfl⟩, rfl⟩, subset_rfl⟩
    · rintro V ⟨hdV, W, ⟨E, hE, rfl⟩, hWV⟩
      obtain ⟨-, σ, hσ, j, hj, -, hsubE⟩ := hE
      rw [Set.mem_singleton_iff] at hσ
      rw [hσ] at hsubE
      obtain ⟨n, rfl⟩ : ∃ n, j = n + 1 := ⟨j - 1, by omega⟩
      refine ⟨hatEntourage (X := X) (pseudoEntourage ρ (n + 1)), ⟨n, rfl⟩, ?_⟩
      intro p hp'
      apply hWV
      intro x
      exact hsubE (hp' x)
  have hmem : Cardinal.mk (Set.range fun n : ℕ => hatEntourage (X := X) (pseudoEntourage ρ (n + 1)))
      ∈ {κ : Cardinal.{u} | ∃ B : Set (Set (C(X, Y) × C(X, Y))),
          IsBaseForUniformity (uniformityOfUniformConvergence (X := X) (metricUniformity ρ)) B ∧
            κ = Cardinal.mk B} :=
    ⟨_, hbase, rfl⟩
  unfold uniformityWeight
  exact le_trans (csInf_le' hmem)
    (Cardinal.mk_le_aleph0_iff.2 (Set.countable_coe_iff.2 (Set.countable_range _)))

/-- Engelking 8.2.D.bounded-metric-uniformity. Under the same hypotheses, the uniformity of uniform convergence `Û`
on `Y^X` is induced by a metric on `Y^X`. This is the consequence of the weight bound via Theorem 8.1.21. -/
theorem isMetrizableUniformity_uniformityOfUniformConvergence {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] (ρ : Y → Y → ℝ) (U : Set (Set (Y × Y)))
    (hρ : IsMetric ρ) (hb : IsBoundedMetric ρ) (hU : metricUniformity ρ = U)
    (hτ : InducedBy U ‹TopologicalSpace Y›) :
    IsMetrizableUniformity (uniformityOfUniformConvergence (X := X) U) := by
  have _ := hτ
  subst hU
  exact ⟨fun f g : C(X, Y) => supMetric ρ (f : X → Y) (g : X → Y),
    isMetric_supMetric_aux ρ hρ hb, metricUniformity_sup_aux ρ hρ hb⟩

/-- Engelking 8.2.D.bounded-metric-uniformity. For a bounded metric `ρ` on `Y`, the sup distance
`ρ̂(f, g) = sup_x ρ(f x, g x)` (formula (7)) is a metric on `Y^X = C(X, Y)`. -/
theorem isMetric_supMetric_continuousMaps {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] (ρ : Y → Y → ℝ)
    (hρ : IsMetric ρ) (hb : IsBoundedMetric ρ) :
    IsMetric (fun f g : C(X, Y) => supMetric ρ (f : X → Y) (g : X → Y)) :=
  isMetric_supMetric_aux ρ hρ hb

/-- Engelking 8.2.D.bounded-metric-uniformity. For a bounded metric `ρ` on `Y` inducing the uniformity `𝒰`, the
metric `ρ̂` of formula (7) induces the uniformity of uniform convergence `Û` on `Y^X = C(X, Y)`. -/
theorem metricUniformity_supMetric_eq_uniformityOfUniformConvergence {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] (ρ : Y → Y → ℝ) (U : Set (Set (Y × Y)))
    (hρ : IsMetric ρ) (hb : IsBoundedMetric ρ) (hU : metricUniformity ρ = U)
    (hτ : InducedBy U ‹TopologicalSpace Y›) :
    metricUniformity (fun f g : C(X, Y) => supMetric ρ (f : X → Y) (g : X → Y)) =
      uniformityOfUniformConvergence (X := X) U := by
  have _ := hτ
  subst hU
  exact metricUniformity_sup_aux ρ hρ hb

end Engelking

end I8_2_D_bounded_metric_uniformity

section I8_2_D_embedding

open Set Topology
namespace Engelking

universe u

/-- Engelking 8.2.D.embedding. For a uniformity `U` on `X` and a subset `M ⊆ X`, the inclusion map
`x ↦ x` from `M` (with the subspace uniformity) to `X` (with `U`) is uniformly continuous. -/
theorem embedding_isUniformlyContinuous {X : Type u} (U : Set (Set (X × X))) (hU : IsUniformity U)
    (M : Set X) :
    IsUniformlyContinuous (subspaceUniformity U M) U (fun x : M => (x : X)) := by
  -- The hypothesis `hU` is not needed: the inclusion is uniformly continuous for any `U`.
  exact (fun _ : IsUniformity U => isUniformlyContinuous_subspaceVal M) hU

end Engelking

end I8_2_D_embedding

section I8_2_D_product_metric

open Set Topology
namespace Engelking

universe u

/-! ### Auxiliary facts about the series defining `productMetric` -/

/-- The finite geometric sum `∑_{s<n} (1/2)^(s+1) = 1 - (1/2)^n`. -/
private lemma half_pow_sum_range (n : ℕ) :
    ∑ s ∈ Finset.range n, (1 / 2 : ℝ) ^ (s + 1) = 1 - (1 / 2 : ℝ) ^ n := by
  induction n with
  | zero => simp
  | succ n ih => rw [Finset.sum_range_succ, ih, pow_succ]; ring

/-- The diagonal-value of `productMetric` vanishes. -/
private lemma productMetric_self {X : ℕ → Type u} {ρ : ∀ i, X i → X i → ℝ}
    (hρ : ∀ i, IsMetric (ρ i)) (x : ∀ i, X i) : productMetric ρ x x = 0 := by
  have h0 : ∀ i, ρ i (x i) (x i) = 0 := fun i => (hρ i).1.1 _
  unfold productMetric
  simp [h0]

/-- `productMetric` is symmetric. -/
private lemma productMetric_symm {X : ℕ → Type u} {ρ : ∀ i, X i → X i → ℝ}
    (hρ : ∀ i, IsMetric (ρ i)) (x y : ∀ i, X i) : productMetric ρ x y = productMetric ρ y x := by
  unfold productMetric
  exact tsum_congr fun i => by rw [(hρ i).1.2.2.1 (x i) (y i)]

/-- The series defining `productMetric` is summable (its terms are dominated by `(1/2)^i`). -/
private lemma summable_productTerm_I8_2_D_product_metric {X : ℕ → Type u} (ρ : ∀ i, X i → X i → ℝ)
    (hρ : ∀ i, IsMetric (ρ i)) (hbound : ∀ i x y, ρ i x y ≤ 1) (x y : ∀ i, X i) :
    Summable (fun i : ℕ => (1 / 2 : ℝ) ^ (i + 1) * ρ i (x i) (y i)) := by
  refine Summable.of_nonneg_of_le (fun i => mul_nonneg (by positivity) ((hρ i).1.2.1 _ _))
    (fun i => ?_) (summable_geometric_two.mul_left (1 / 2 : ℝ))
  have hi : (0 : ℝ) ≤ (1 / 2) ^ i := by positivity
  have hb := hbound i (x i) (y i)
  have hnn := (hρ i).1.2.1 (x i) (y i)
  show (1 / 2 : ℝ) ^ (i + 1) * ρ i (x i) (y i) ≤ 1 / 2 * (1 / 2) ^ i
  rw [pow_succ]
  nlinarith [mul_nonneg hi (sub_nonneg.2 hb)]

/-- Each term of the series is at most the whole sum. -/
private lemma term_le_productMetric {X : ℕ → Type u} (ρ : ∀ i, X i → X i → ℝ)
    (hρ : ∀ i, IsMetric (ρ i)) (hbound : ∀ i x y, ρ i x y ≤ 1) (x y : ∀ i, X i) (i : ℕ) :
    (1 / 2 : ℝ) ^ (i + 1) * ρ i (x i) (y i) ≤ productMetric ρ x y := by
  unfold productMetric
  exact (summable_productTerm_I8_2_D_product_metric ρ hρ hbound x y).le_tsum i
    (fun j _ => mul_nonneg (by positivity) ((hρ j).1.2.1 _ _))

/-- Coordinates of a point close in `productMetric` are close in the factor metrics. -/
private lemma coord_lt {X : ℕ → Type u} (ρ : ∀ i, X i → X i → ℝ)
    (hρ : ∀ i, IsMetric (ρ i)) (hbound : ∀ i x y, ρ i x y ≤ 1) (x y : ∀ i, X i)
    (N : ℕ) (hN : productMetric ρ x y < 1 / 2 ^ N) (s K : ℕ) (hK : s + 1 + K ≤ N) :
    ρ s (x s) (y s) < 1 / 2 ^ K := by
  have h1 := term_le_productMetric ρ hρ hbound x y s
  have hN' : productMetric ρ x y < (1 / 2 : ℝ) ^ N := by rwa [one_div_pow]
  have h2 : (1 / 2 : ℝ) ^ N ≤ (1 / 2) ^ (s + 1 + K) := by
    rw [one_div_pow, one_div_pow]
    exact one_div_le_one_div_of_le (by positivity) (pow_le_pow_right₀ (by norm_num) hK)
  have h4 : (1 / 2 : ℝ) ^ (s + 1 + K) = (1 / 2) ^ (s + 1) * (1 / 2) ^ K := pow_add _ _ _
  have h3 : (1 / 2 : ℝ) ^ (s + 1) * ρ s (x s) (y s) < (1 / 2) ^ (s + 1) * (1 / 2) ^ K := by
    rw [← h4]
    exact lt_of_le_of_lt h1 (lt_of_lt_of_le hN' h2)
  have h5 : ρ s (x s) (y s) < (1 / 2 : ℝ) ^ K :=
    lt_of_mul_lt_mul_left h3 (by positivity)
  rwa [← one_div_pow]

/-- If every coordinate `s < k+1` is within `1/2^(k+1)`, the product distance is below `1/2^k`. -/
private lemma productMetric_lt_of_coords {X : ℕ → Type u} (ρ : ∀ i, X i → X i → ℝ)
    (hρ : ∀ i, IsMetric (ρ i)) (hbound : ∀ i x y, ρ i x y ≤ 1) (k : ℕ) (x y : ∀ i, X i)
    (h : ∀ s < k + 1, ρ s (x s) (y s) < 1 / 2 ^ (k + 1)) :
    productMetric ρ x y < 1 / 2 ^ k := by
  have hS := summable_productTerm_I8_2_D_product_metric ρ hρ hbound x y
  have hsplit := hS.sum_add_tsum_nat_add (k + 1)
  have hpos : (0 : ℝ) < (1 / 2) ^ (k + 1) := by positivity
  have h' : ∀ s < k + 1, ρ s (x s) (y s) < (1 / 2 : ℝ) ^ (k + 1) := fun s hs => by
    rw [one_div_pow]; exact h s hs
  -- the first `k+1` terms
  have hA : ∑ i ∈ Finset.range (k + 1), (1 / 2 : ℝ) ^ (i + 1) * ρ i (x i) (y i)
      ≤ (1 - (1 / 2 : ℝ) ^ (k + 1)) * (1 / 2) ^ (k + 1) := by
    calc ∑ i ∈ Finset.range (k + 1), (1 / 2 : ℝ) ^ (i + 1) * ρ i (x i) (y i)
        ≤ ∑ i ∈ Finset.range (k + 1), (1 / 2 : ℝ) ^ (i + 1) * (1 / 2) ^ (k + 1) :=
          Finset.sum_le_sum fun i hi =>
            mul_le_mul_of_nonneg_left (le_of_lt (h' i (Finset.mem_range.1 hi))) (by positivity)
      _ = (∑ i ∈ Finset.range (k + 1), (1 / 2 : ℝ) ^ (i + 1)) * (1 / 2) ^ (k + 1) :=
          (Finset.sum_mul _ _ _).symm
      _ = (1 - (1 / 2 : ℝ) ^ (k + 1)) * (1 / 2) ^ (k + 1) := by rw [half_pow_sum_range]
  -- the tail
  have hTS : Summable (fun i : ℕ => (1 / 2 : ℝ) ^ (k + 1) * (1 / 2) * (1 / 2) ^ i) :=
    summable_geometric_two.mul_left ((1 / 2 : ℝ) ^ (k + 1) * (1 / 2))
  have hTail : ∑' i : ℕ, (1 / 2 : ℝ) ^ (i + (k + 1) + 1) * ρ (i + (k + 1)) (x (i + (k + 1)))
      (y (i + (k + 1))) ≤ ∑' i : ℕ, (1 / 2 : ℝ) ^ (k + 1) * (1 / 2) * (1 / 2) ^ i := by
    refine Summable.tsum_le_tsum (fun i => ?_) ((summable_nat_add_iff (k + 1)).2 hS) hTS
    have hb := hbound (i + (k + 1)) (x (i + (k + 1))) (y (i + (k + 1)))
    have hpow : (1 / 2 : ℝ) ^ (i + (k + 1) + 1) = (1 / 2) ^ (k + 1) * (1 / 2) * (1 / 2) ^ i := by
      ring
    calc (1 / 2 : ℝ) ^ (i + (k + 1) + 1) * ρ (i + (k + 1)) (x (i + (k + 1))) (y (i + (k + 1)))
        ≤ (1 / 2 : ℝ) ^ (i + (k + 1) + 1) := mul_le_of_le_one_right (by positivity) hb
      _ = (1 / 2) ^ (k + 1) * (1 / 2) * (1 / 2) ^ i := hpow
  have hRHS : ∑' i : ℕ, (1 / 2 : ℝ) ^ (k + 1) * (1 / 2) * (1 / 2) ^ i = (1 / 2) ^ (k + 1) := by
    rw [tsum_mul_left, tsum_geometric_two]; ring
  have hk2 : (1 : ℝ) / 2 ^ k = 2 * (1 / 2) ^ (k + 1) := by
    rw [← one_div_pow, pow_succ]; ring
  unfold productMetric
  rw [← hsplit, hk2]
  nlinarith [mul_pos hpos hpos, hA, hTail, hRHS]

/-- A metric ball `{p | d p.1 p.2 < 1/2^k}` (for a symmetric, zero-diagonal `d`) is an entourage of the diagonal. -/
private lemma isDiag_pseudoEntourage_I8_2_D_product_metric {X : Type u} (d : X → X → ℝ) (hself : ∀ x, d x x = 0)
    (hsymm : ∀ x y, d x y = d y x) (k : ℕ) : IsDiagEntourage (pseudoEntourage d k) := by
  refine ⟨fun p hp => ?_, ?_⟩
  · have hp' : p.1 = p.2 := hp
    show d p.1 p.2 < 1 / 2 ^ k
    rw [hp', hself]
    positivity
  · ext p
    show d p.2 p.1 < 1 / 2 ^ k ↔ d p.1 p.2 < 1 / 2 ^ k
    rw [hsymm]

/-! ### The main proposition -/

/-- Engelking 8.2.D.product-metric. Let `ρ i` be metrics on `X i` (for `i : ℕ`) that are bounded by `1`,
and let `U i` be the uniformity induced by `ρ i`. Then the product uniformity `∏ U i` on `∀ i, X i`
is the uniformity induced by the product metric `productMetric ρ` (formula (2) of §4.2). -/
theorem productUniformity_eq_metricUniformity_productMetric {X : ℕ → Type u}
    (ρ : ∀ i, X i → X i → ℝ) (hρ : ∀ i, IsMetric (ρ i))
    (hbound : ∀ i x y, ρ i x y ≤ 1)
    (U : ∀ i, Set (Set (X i × X i))) (hU : ∀ i, U i = metricUniformity (ρ i)) :
    productUniformity U = metricUniformity (productMetric ρ) := by
  ext V
  constructor
  · -- Every product entourage contains a metric ball of the product metric.
    rintro ⟨hVd, W0, hW0, hWV⟩
    obtain ⟨F, W, hW, rfl⟩ := mem_productBase.1 hW0
    have hKex : ∀ i, ∃ k : ℕ, 1 ≤ k ∧ pseudoEntourage (ρ i) k ⊆ W i := by
      intro i
      have hmem : W i ∈ U i := hW i
      rw [hU i] at hmem
      obtain ⟨_, d, hd, k, hk, _, hsub⟩ := hmem
      rw [Set.mem_singleton_iff] at hd
      subst hd
      exact ⟨k, hk, hsub⟩
    choose K hK1 hKsub using hKex
    obtain ⟨n, hFn⟩ := Finset.exists_nat_subset_range F
    obtain ⟨N, hN⟩ : ∃ N : ℕ, N = 1 + ∑ j ∈ Finset.range n, (j + 1 + K j) := ⟨_, rfl⟩
    have hbN : ∀ s ∈ F, s + 1 + K s ≤ N := by
      intro s hs
      have hle := Finset.single_le_sum (f := fun j => j + 1 + K j) (fun j _ => Nat.zero_le _)
        (hFn hs)
      omega
    have hdiag : IsDiagEntourage (pseudoEntourage (productMetric ρ) N) :=
      isDiag_pseudoEntourage_I8_2_D_product_metric _ (productMetric_self hρ) (productMetric_symm hρ) N
    refine ⟨hVd, productMetric ρ, Set.mem_singleton _, N, by omega, hdiag, ?_⟩
    intro p hp
    refine hWV ?_
    rw [Set.mem_ofPred_eq]
    intro s hs
    exact hKsub s (coord_lt ρ hρ hbound p.1 p.2 N hp s (K s) (hbN s hs))
  · -- Every metric ball of the product metric contains a product cylinder.
    rintro ⟨hVd, d, hd, k, hk, hdiagB, hBV⟩
    rw [Set.mem_singleton_iff] at hd
    subst hd
    have hWmem : ∀ s, pseudoEntourage (ρ s) (k + 1) ∈ U s := by
      intro s
      rw [hU s]
      exact ⟨isDiag_pseudoEntourage_I8_2_D_product_metric _ (fun z => (hρ s).1.1 z) (fun z w => (hρ s).1.2.2.1 z w)
        (k + 1), _, Set.mem_singleton _, k + 1, by omega,
        isDiag_pseudoEntourage_I8_2_D_product_metric _ (fun z => (hρ s).1.1 z) (fun z w => (hρ s).1.2.2.1 z w) (k + 1),
        subset_rfl⟩
    refine ⟨hVd, {p | ∀ s ∈ Finset.range (k + 1), (p.1 s, p.2 s) ∈ pseudoEntourage (ρ s) (k + 1)},
      mem_productBase.2 ⟨Finset.range (k + 1), fun s => pseudoEntourage (ρ s) (k + 1), hWmem, rfl⟩, ?_⟩
    intro p hp
    rw [Set.mem_ofPred_eq] at hp
    refine hBV ?_
    show productMetric ρ p.1 p.2 < 1 / 2 ^ k
    exact productMetric_lt_of_coords ρ hρ hbound k p.1 p.2
      (fun s hs => hp s (Finset.mem_range.2 hs))

end Engelking

end I8_2_D_product_metric

section I8_2_D_product_topology

open Set Topology
namespace Engelking

universe u

/-- Auxiliary: in a uniform space whose topology `T` is induced by `U`, every ball `B(a, V)` with
`V ∈ U` contains a `T`-open set containing `a`. This is the usual fact that balls are neighbourhoods. -/
private lemma exists_open_sub_ball {X : Type u} {U : Set (Set (X × X))} {T : TopologicalSpace X}
    (hU : IsUniformity U) (hind : InducedBy U T) (a : X) {V : Set (X × X)} (hV : V ∈ U) :
    ∃ O : Set X, IsOpen[T] O ∧ a ∈ O ∧ O ⊆ ballOf a V := by
  have hVu : SetRel.inv V ∈ @uniformity X hU.uniformSpace := by
    rw [hU.uniformity_eq, (hU.diag V hV).2]
    exact (hU.mem_filter_iff).2 ⟨V, hV, subset_rfl⟩
  have hb : ballOf a V ∈ @nhds X hU.uniformSpace.toTopologicalSpace a :=
    @SetRel.ball_mem_nhds X hU.uniformSpace a (SetRel.inv V) hVu
  have hT : hU.uniformSpace.toTopologicalSpace = T := by
    refine TopologicalSpace.ext_iff.2 fun G => ?_
    exact (isOpen_topOfUniformity_iff hU).trans (hind G).symm
  rw [hT] at hb
  obtain ⟨O, hOsub, hOopen, haO⟩ := mem_nhds_iff.1 hb
  exact ⟨O, hOopen, haO, hOsub⟩

/-- Engelking 8.2.D.product-topology. Let `(X_s, 𝒰_s)` be uniform spaces, each with the topology induced
by its uniformity. Then the topology induced on `∏_s X_s` by the product uniformity `∏_s 𝒰_s` is the
Tychonoff (product) topology. -/
theorem inducedBy_productUniformity_tychonoff {ι : Type u} {Z : ι → Type u}
    [∀ s, TopologicalSpace (Z s)] {U : ∀ s, Set (Set (Z s × Z s))}
    (hU : ∀ s, IsUniformity (U s)) (hind : ∀ s, InducedBy (U s) inferInstance) :
    InducedBy (productUniformity U) (inferInstance : TopologicalSpace (∀ s, Z s)) := by
  unfold InducedBy
  intro G
  constructor
  · intro hG x hxG
    obtain ⟨I, u, hu, hIG⟩ := isOpen_pi_iff.1 hG x hxG
    have key : ∀ a, ∃ V ∈ U a, a ∈ I → ballOf (x a) V ⊆ u a := by
      intro a
      by_cases ha : a ∈ I
      · obtain ⟨V, hV, hsub⟩ := (hind a (u a)).1 (hu a ha).1 (x a) (hu a ha).2
        exact ⟨V, hV, fun _ => hsub⟩
      · obtain ⟨V, hV⟩ := (hU a).nonempty
        exact ⟨V, hV, fun h => absurd h ha⟩
    choose V hVU hVsub using key
    have hdiag : ∀ s, IsDiagEntourage (V s) := fun s => (hU s).diag (V s) (hVU s)
    have hB : {p : (∀ s, Z s) × (∀ s, Z s) | ∀ s ∈ I, (p.1 s, p.2 s) ∈ V s} ∈
        productUniformity U := by
      refine ⟨⟨?_, ?_⟩, _, mem_productBase.2 ⟨I, V, hVU, rfl⟩, subset_rfl⟩
      · intro p hp s _
        have hp' : p.1 = p.2 := hp
        rw [hp']
        exact (hdiag s).1 rfl
      · ext p
        exact forall_congr' fun s => imp_congr_right fun _ => isDiag_mem_swap_iff (hdiag s) _ _
    refine ⟨_, hB, fun y hy => ?_⟩
    have hy' : ∀ s ∈ I, (x s, y s) ∈ V s := hy
    exact hIG (show y ∈ (I : Set ι).pi u from fun s hs => hVsub s hs (hy' s hs))
  · intro h
    rw [isOpen_iff_forall_mem_open]
    intro x hx
    obtain ⟨B, hB, hBG⟩ := h x hx
    obtain ⟨-, W', hW', hW'B⟩ := hB
    obtain ⟨F, W, hW, rfl⟩ := mem_productBase.1 hW'
    choose O hOopen hxO hOW using fun s => exists_open_sub_ball (hU s) (hind s) (x s) (hW s)
    refine ⟨Set.pi (F : Set ι) O, fun y hy => ?_, isOpen_set_pi F.finite_toSet (fun s _ => hOopen s),
      fun s _ => hxO s⟩
    have hy' : ∀ s ∈ F, y s ∈ O s := hy
    have hxy : (x, y) ∈ B := hW'B (fun s hs => hOW s (hy' s hs))
    exact hBG hxy

end Engelking

end I8_2_D_product_topology

section I8_2_D_product_uniformity

open Set Topology
namespace Engelking

universe u v

/-- Engelking 8.2.D.product-uniformity. For a family of uniformities `𝒰_s` on sets `Z s`, the family of
cylinder entourages of the product diagonal (one factor entourage at each of finitely many coordinates)
satisfies the base axioms (BU1)-(BU3). -/
theorem product_cylinder_family_BU {ι : Type u} {Z : ι → Type v} (U : ∀ s, Set (Set (Z s × Z s)))
    (hU : ∀ s, IsUniformity (U s)) :
    IsBUBase (productBase U) :=
  productBase_isBUBase hU

/-- Engelking 8.2.D.product-uniformity. The family of cylinder entourages is a base for the uniformity it
generates on the product, so that the product uniformity is generated by that family. -/
theorem product_cylinder_family_isBase {ι : Type u} {Z : ι → Type v} (U : ∀ s, Set (Set (Z s × Z s)))
    (hU : ∀ s, IsUniformity (U s)) :
    IsBaseForUniformity (productUniformity U) (productBase U) :=
  isBaseForUniformity_uniformityOfBase (productBase_isBUBase hU)

/-- Engelking 8.2.D.product-uniformity. The uniformity generated by the cylinder entourages on the
product of the sets `Z s` is a uniformity, which is the Cartesian product of the uniformities. -/
theorem product_cylinder_generates_uniformity {ι : Type u} {Z : ι → Type v}
    (U : ∀ s, Set (Set (Z s × Z s))) (hU : ∀ s, IsUniformity (U s)) :
    IsUniformity (productUniformity U) :=
  isUniformity_productUniformity hU

end Engelking

end I8_2_D_product_uniformity

section I8_2_D_projection_uniformly_continuous

open Set Topology
namespace Engelking

/-- Engelking 8.2.D.projection-uniformly-continuous. For a family of uniform spaces with uniformities `U s`,
each coordinate projection of the product uniformity onto the `s`-th factor is uniformly continuous. -/
theorem projection_isUniformlyContinuous {ι : Type*} {Z : ι → Type*}
    (U : ∀ s, Set (Set (Z s × Z s))) (hU : ∀ s, IsUniformity (U s)) (s : ι) :
    IsUniformlyContinuous (productUniformity U) (U s) (fun p : ∀ t, Z t => p s) := by
  classical
  -- Pick an arbitrary entourage in each factor; only the `s`-th one will matter.
  choose V0 hV0 using fun t => (hU t).nonempty
  intro W hW
  -- The cylinder over `{s}` whose `s`-th entourage is `W`.
  set C : Set ((∀ t, Z t) × (∀ t, Z t)) :=
    {p | ∀ t ∈ ({s} : Finset ι), (p.1 t, p.2 t) ∈ Function.update V0 s W t} with hCdef
  have hC : C ∈ productBase U :=
    mem_productBase.2 ⟨{s}, Function.update V0 s W, fun t => by
      by_cases h : t = s
      · subst h; simpa using hW
      · simpa [Function.update_of_ne h] using hV0 t, rfl⟩
  refine ⟨C, ?_, ?_⟩
  · exact ⟨(productBase_isBUBase hU).2.1 hC, C, hC, subset_rfl⟩
  · intro x x' hx
    have := hx s (Finset.mem_singleton_self s)
    simpa using this

end Engelking

end I8_2_D_projection_uniformly_continuous

section I8_2_D_subspace_metric

open Set Topology
namespace Engelking

universe u

/-- Engelking 8.2.D.subspace-metric (auxiliary): for a pseudometric `ρ`, the entourage
`{(x,y) : ρ(x,y) < 1/2^i}` is an entourage of the diagonal. -/
private theorem isDiag_pseudoEntourage_of {X : Type u} {ρ : X → X → ℝ} (hρ : IsPseudometric ρ) (i : ℕ) :
    IsDiagEntourage (pseudoEntourage ρ i) := by
  constructor
  · intro p hp
    have h : p.1 = p.2 := hp
    show ρ p.1 p.2 < 1 / (2 : ℝ) ^ i
    rw [h, hρ.1 p.2]
    positivity
  · ext p
    show ρ p.2 p.1 < _ ↔ ρ p.1 p.2 < _
    rw [hρ.2.2.1 p.2 p.1]

/-- Engelking 8.2.D.subspace-metric. The restriction `ρ_M` of a metric `ρ` on `X` to a subset `M ⊆ X` is a metric
on `M`. -/
theorem isMetric_restrict_subspace {X : Type u} {ρ : X → X → ℝ} (hρ : IsMetric ρ) (M : Set X) :
    IsMetric (fun a b : M => ρ (a : X) (b : X)) := by
  refine ⟨⟨fun a => hρ.1.1 _, fun a b => hρ.1.2.1 _ _, fun a b => hρ.1.2.2.1 _ _,
    fun a b c => hρ.1.2.2.2 _ _ _⟩, fun a b h => Subtype.ext (hρ.2 _ _ h)⟩

/-- Engelking 8.2.D.subspace-metric. If the uniformity `𝒰` on `X` is induced by a metric `ρ`, then the subspace
uniformity `𝒰_M` on `M ⊆ X` coincides with the uniformity induced by the restricted metric `ρ_M` on `M`. -/
theorem subspaceUniformity_eq_metricUniformity_restrict {X : Type u} {ρ : X → X → ℝ} {U : Set (Set (X × X))}
    (hρ : IsMetric ρ) (hU : metricUniformity ρ = U) (M : Set X) :
    subspaceUniformity U M = metricUniformity (fun a b : M => ρ (a : X) (b : X)) := by
  have hρM := isMetric_restrict_subspace hρ M
  subst hU
  ext W
  rw [mem_subspaceUniformity]
  constructor
  · rintro ⟨V, hV, rfl⟩
    simp only [metricUniformity, uniformityOfPseudometrics, Set.mem_ofPred_eq, Set.mem_singleton_iff,
      exists_eq_left] at hV ⊢
    obtain ⟨hVdiag, i, hi, _, hEsub⟩ := hV
    exact ⟨isDiagEntourage_subspacePre hVdiag, i, hi, isDiag_pseudoEntourage_of hρM.1 i,
      fun p hp => hEsub hp⟩
  · intro hW
    simp only [metricUniformity, uniformityOfPseudometrics, Set.mem_ofPred_eq, Set.mem_singleton_iff,
      exists_eq_left] at hW
    obtain ⟨hWdiag, i, hi, _, hEsubW⟩ := hW
    -- the witness is `𝑬_i ∪ (M × M ∩ ...)`: the entourage of `X` that agrees with `W` on `M × M`
    have hsymm : ∀ a b : X,
        (b, a) ∈ pseudoEntourage ρ i ∪ Prod.map (Subtype.val : M → X) (Subtype.val : M → X) '' W ↔
          (a, b) ∈ pseudoEntourage ρ i ∪ Prod.map (Subtype.val : M → X) (Subtype.val : M → X) '' W := by
      intro a b
      have key : ∀ a b : X, (b, a) ∈ Prod.map (Subtype.val : M → X) (Subtype.val : M → X) '' W →
          (a, b) ∈ Prod.map (Subtype.val : M → X) (Subtype.val : M → X) '' W := by
        rintro a b ⟨r, hr, hfr⟩
        refine ⟨r.swap, (isDiag_mem_swap_iff hWdiag r.1 r.2).2 hr, ?_⟩
        calc Prod.map (Subtype.val : M → X) (Subtype.val : M → X) r.swap
            = (Prod.map (Subtype.val : M → X) (Subtype.val : M → X) r).swap := rfl
          _ = (b, a).swap := by rw [hfr]
          _ = (a, b) := rfl
      have hE : (b, a) ∈ pseudoEntourage ρ i ↔ (a, b) ∈ pseudoEntourage ρ i := by
        show ρ b a < _ ↔ ρ a b < _
        rw [hρ.1.2.2.1 b a]
      exact or_congr hE ⟨key a b, key b a⟩
    refine ⟨pseudoEntourage ρ i ∪ Prod.map (Subtype.val : M → X) (Subtype.val : M → X) '' W, ?_, ?_⟩
    · simp only [metricUniformity, uniformityOfPseudometrics, Set.mem_ofPred_eq, Set.mem_singleton_iff,
        exists_eq_left]
      refine ⟨?_, i, hi, isDiag_pseudoEntourage_of hρ.1 i, subset_union_left⟩
      constructor
      · intro p hp
        exact Or.inl ((isDiag_pseudoEntourage_of hρ.1 i).1 hp)
      · exact Set.ext fun p => hsymm p.1 p.2
    · ext p
      show ((p.1 : X), (p.2 : X)) ∈ pseudoEntourage ρ i ∪ Prod.map (Subtype.val : M → X) (Subtype.val : M → X) '' W
        ↔ p ∈ W
      constructor
      · rintro (hp | ⟨r, hr, hfr⟩)
        · exact hEsubW hp
        · have hrp : r = p := Prod.ext (Subtype.ext (congrArg Prod.fst hfr))
            (Subtype.ext (congrArg Prod.snd hfr))
          rw [← hrp]
          exact hr
      · intro hp
        exact Or.inr ⟨p, hp, rfl⟩

end Engelking

end I8_2_D_subspace_metric

section I8_2_D_subspace_topology

open Set Topology
namespace Engelking

universe u

/-- Engelking 8.2.D.subspace-topology. Let `𝒰` be a uniformity on `X` whose induced topology is
the given topology of `X`. Then the uniformity `𝒰_M` on a subset `M` induces the subspace topology
of `M`. -/
theorem inducedBy_subspaceUniformity_subtype {X : Type u} [TopologicalSpace X]
    {U : Set (Set (X × X))} (hU : IsUniformity U) (hind : InducedBy U inferInstance)
    (M : Set X) :
    InducedBy (subspaceUniformity U M) (instTopologicalSpaceSubtype : TopologicalSpace M) := by
  unfold InducedBy
  intro G
  refine isOpen_induced_iff.trans ?_
  constructor
  · rintro ⟨O, hO, rfl⟩ x hx
    obtain ⟨V, hV, hball⟩ := (hind O).1 hO x hx
    exact ⟨subspacePre M V, ⟨V, hV, rfl⟩, fun y hy => hball hy⟩
  · intro h
    let O : Set X := {p | ∃ V ∈ U, ∀ q : M, (p, (q : X)) ∈ V → q ∈ G}
    have hOopen : IsOpen O := by
      refine (hind O).2 ?_
      rintro p ⟨V, hV, hpV⟩
      obtain ⟨W, hW, hWV⟩ := hU.comp V hV
      exact ⟨W, hW, fun q hq => ⟨W, hW, fun r hr => hpV r (hWV ⟨q, hq, hr⟩)⟩⟩
    refine ⟨O, hOopen, ?_⟩
    ext x
    constructor
    · rintro ⟨V, hV, hpV⟩
      exact hpV x ((hU.diag V hV).1 rfl)
    · intro hx
      obtain ⟨W, hWmem, hball⟩ := h x hx
      obtain ⟨V, hV, rfl⟩ := hWmem
      exact ⟨V, hV, fun q hq => hball hq⟩

end Engelking

end I8_2_D_subspace_topology

section I8_2_D_subspace_uniformity

open Set Topology
namespace Engelking

universe u

/-- Auxiliary: the image of `W ⊆ M × M` in `X × X` under the inclusion `M ↪ X`. -/
private def inclImage {X : Type u} (M : Set X) (W : Set (M × M)) : Set (X × X) :=
  Prod.map (Subtype.val : M → X) (Subtype.val : M → X) '' W

/-- Auxiliary: pulling the image of `W` back to `M × M` gives `W` back. -/
private lemma subspacePre_inclImage {X : Type u} (M : Set X) (W : Set (M × M)) :
    subspacePre M (inclImage M W) = W := by
  ext p
  constructor
  · rintro ⟨r, hr, hrp⟩
    have hrp' : r = p :=
      Prod.ext (Subtype.ext (congrArg Prod.fst hrp)) (Subtype.ext (congrArg Prod.snd hrp))
    rw [← hrp']
    exact hr
  · intro hp
    exact ⟨p, hp, rfl⟩

/-- Engelking 8.2.D.subspace-uniformity. For a uniformity `𝒰` on `X` and a subset `M ⊆ X`, the family
`𝒰_M = {(M × M) ∩ V : V ∈ 𝒰}` satisfies the uniformity axioms (U1)-(U4) on `M`, so `(M, 𝒰_M)` is a
uniform space. -/
theorem subspace_family_isUniformity {X : Type u} (U : Set (Set (X × X)))
    (hU : IsUniformity U) (M : Set X) :
    IsUniformity (subspaceUniformity U M) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- nonemptiness: take the preimage of any member of `𝒰`
    obtain ⟨V, hV⟩ := hU.nonempty
    exact ⟨subspacePre M V, V, hV, rfl⟩
  · -- every member is an entourage of the diagonal of `M`
    rintro _ ⟨V, hV, rfl⟩
    constructor
    · intro p hp
      have h : p.1 = p.2 := hp
      show ((p.1 : X), (p.2 : X)) ∈ V
      rw [h]
      exact (hU.diag V hV).1 (show ((p.2 : X), (p.2 : X)) ∈ (SetRel.id : Set (X × X)) from rfl)
    · ext p
      exact isDiag_mem_swap_iff (hU.diag V hV) (p.1 : X) (p.2 : X)
  · -- (U1) upward closure inside the diagonal entourages of `M`
    rintro _ ⟨V, hV, rfl⟩ W hW hsub
    set I : Set (X × X) := inclImage M W with hI_def
    have hI : ∀ a b : X, (b, a) ∈ I → (a, b) ∈ I := by
      rintro a b ⟨r, hr, hrp⟩
      exact ⟨r.swap, (isDiag_mem_swap_iff hW r.1 r.2).2 hr,
        Prod.ext (congrArg Prod.snd hrp) (congrArg Prod.fst hrp)⟩
    have hsymm : ∀ a b : X, (b, a) ∈ V ∪ I ↔ (a, b) ∈ V ∪ I := fun a b =>
      or_congr (isDiag_mem_swap_iff (hU.diag V hV) a b) ⟨hI a b, hI b a⟩
    have hVd : IsDiagEntourage (V ∪ I) := by
      constructor
      · intro p hp
        exact Or.inl ((hU.diag V hV).1 hp)
      · ext p
        exact hsymm p.1 p.2
    refine ⟨V ∪ I, hU.up V hV (V ∪ I) hVd subset_union_left, ?_⟩
    have hpre : subspacePre M (V ∪ I) = subspacePre M V ∪ subspacePre M I :=
      Set.preimage_union
    rw [hpre, hI_def, subspacePre_inclImage]
    exact Set.union_eq_right.2 hsub
  · -- (U2) closure under finite intersections
    rintro _ ⟨V₁, h₁, rfl⟩ _ ⟨V₂, h₂, rfl⟩
    exact ⟨V₁ ∩ V₂, hU.inter V₁ h₁ V₂ h₂, Set.preimage_inter⟩
  · -- (U3) every member contains the double composite of a smaller member
    rintro _ ⟨V, hV, rfl⟩
    obtain ⟨W₀, hW₀, hWV⟩ := hU.comp V hV
    refine ⟨subspacePre M W₀, ⟨W₀, hW₀, rfl⟩, ?_⟩
    rintro ⟨a, c⟩ ⟨b, hab, hbc⟩
    exact hWV ⟨(b : X), hab, hbc⟩
  · -- (U4) the intersection of the family is the diagonal of `M`
    apply Set.Subset.antisymm
    · intro p hp
      have hall : ((p.1 : X), (p.2 : X)) ∈ ⋂₀ U := by
        rw [Set.mem_sInter]
        intro V hV
        exact Set.mem_sInter.1 hp (subspacePre M V) ⟨V, hV, rfl⟩
      rw [hU.sInter_eq] at hall
      exact Subtype.ext hall
    · rintro ⟨a, b⟩ hab
      have hab' : a = b := hab
      rw [Set.mem_sInter]
      rintro _ ⟨V, hV, rfl⟩
      exact (hU.diag V hV).1 (show ((a : X), (b : X)) ∈ (SetRel.id : Set (X × X)) from
        congrArg Subtype.val hab')

end Engelking

end I8_2_D_subspace_uniformity

section I8_2_D_uniform_convergence_bu

open Set Topology
namespace Engelking

universe u v

/-- The sets `V̂` are monotone in `V`: if `V ⊆ W` then `V̂ ⊆ Ŵ`. (Auxiliary.) -/
private theorem hatEntourage_mono {X : Type u} [TopologicalSpace X] {Y : Type v} [TopologicalSpace Y]
    {V W : Set (Y × Y)} (h : V ⊆ W) :
    hatEntourage (X := X) V ⊆ hatEntourage (X := X) W :=
  fun _ hp x => h (hp x)

/-- Engelking 8.2.D.uniform-convergence-bu (background formula, intersection): for entourages `V`, `W`
of the diagonal of `Y`, the entourage `V̂ ∩ Ŵ` on `Y^X` equals `(V ∩ W)^`. -/
theorem hatEntourage_inter_eq {X : Type u} [TopologicalSpace X] {Y : Type v} [TopologicalSpace Y]
    (V W : Set (Y × Y)) :
    hatEntourage (X := X) V ∩ hatEntourage (X := X) W = hatEntourage (X := X) (V ∩ W) := by
  ext p
  exact ⟨fun h x => ⟨h.1 x, h.2 x⟩, fun h => ⟨fun x => (h x).1, fun x => (h x).2⟩⟩

/-- Engelking 8.2.D.uniform-convergence-bu (background formula, sum): for entourages `V`, `W` of `Y`,
the composition of `V̂` and `Ŵ` in `Y^X` is contained in the entourage `(V + W)^`, where `V + W` is
the composition of `V` and `W`. -/
theorem hatEntourage_comp_subset {X : Type u} [TopologicalSpace X] {Y : Type v} [TopologicalSpace Y]
    (V W : Set (Y × Y)) :
    SetRel.comp (hatEntourage (X := X) V) (hatEntourage (X := X) W) ⊆
      hatEntourage (X := X) (SetRel.comp V W) := by
  rintro p ⟨q, h1, h2⟩ x
  exact ⟨q x, h1 x, h2 x⟩

/-- Engelking 8.2.D.uniform-convergence-bu: if `𝒰` is a uniformity on `Y`, then the family
`{V̂ : V ∈ 𝒰}` of entourages of the diagonal of `Y^X` has the base properties (BU1)-(BU3). -/
theorem hatBase_has_BU_properties {X : Type u} [TopologicalSpace X] {Y : Type v} [TopologicalSpace Y]
    (U : Set (Set (Y × Y))) (hU : IsUniformity U) :
    IsBUBase (hatBase (X := X) U) := by
  unfold IsBUBase
  obtain ⟨V₀, hV₀⟩ := hU.nonempty
  refine ⟨⟨_, ⟨V₀, hV₀, rfl⟩⟩, ?_, ?_, ?_, ?_⟩
  · -- every `V̂` is an entourage of the diagonal of `Y^X`
    rintro _ ⟨V, hV, rfl⟩
    refine ⟨fun p hp x => ?_, ?_⟩
    · have hp' : p.1 = p.2 := hp
      rw [hp']
      exact (hU.diag V hV).1 rfl
    · ext p
      exact forall_congr' fun x => isDiag_mem_swap_iff (hU.diag V hV) (p.1 x) (p.2 x)
  · -- (BU1): `V̂₁ ∩ V̂₂ = (V₁ ∩ V₂)^` and `V₁ ∩ V₂ ∈ 𝒰`
    rintro _ ⟨V₁, h₁, rfl⟩ _ ⟨V₂, h₂, rfl⟩
    refine ⟨_, ⟨V₁ ∩ V₂, hU.inter _ h₁ _ h₂, rfl⟩, ?_⟩
    exact (hatEntourage_inter_eq (X := X) V₁ V₂).ge
  · -- (BU2): `Ŵ + Ŵ ⊆ (W + W)^ ⊆ V̂` for `W + W ⊆ V`
    rintro _ ⟨V, hV, rfl⟩
    obtain ⟨W, hW, hWV⟩ := hU.comp V hV
    refine ⟨_, ⟨W, hW, rfl⟩, ?_⟩
    exact (hatEntourage_comp_subset (X := X) W W).trans (hatEntourage_mono hWV)
  · -- (BU3): the intersection of all `V̂` is the diagonal of `Y^X`
    apply Subset.antisymm
    · intro p hp
      show p.1 = p.2
      refine ContinuousMap.ext fun x => ?_
      have hmem : (p.1 x, p.2 x) ∈ ⋂₀ U := fun V hV => hp _ ⟨V, hV, rfl⟩ x
      rw [hU.sInter_eq] at hmem
      exact hmem
    · intro p hp
      have hp' : p.1 = p.2 := hp
      rintro _ ⟨V, hV, rfl⟩ x
      rw [hp']
      exact (hU.diag V hV).1 rfl

end Engelking

end I8_2_D_uniform_convergence_bu

section I8_2_D_uniform_convergence_compacta

open Set Topology
namespace Engelking

-- LOCAL DEF
/-- Engelking 8.2.D.uniform-convergence-compacta (family of finite intersections): for a uniformity
`U` on `Y`, the family of all finite nonempty intersections of sets from `compactaBase U`. Each member of
`compactaBase U` is a set `{(f, g) : (f x, g x) ∈ V for every x ∈ Z}` with `V ∈ U` and `Z` compact, which is
the set written in formula (3) of the book. -/
def compactaFinBase {X : Type*} [TopologicalSpace X] {Y : Type*} [TopologicalSpace Y]
    (U : Set (Set (Y × Y))) : Set (Set (C(X, Y) × C(X, Y))) :=
  {B | ∃ S : Set (Set (C(X, Y) × C(X, Y))), S.Finite ∧ S.Nonempty ∧ S ⊆ compactaBase (X := X) U ∧ B = ⋂₀ S}

/-- A finite intersection of diagonal entourages is a diagonal entourage (the empty intersection is `univ`). -/
private theorem isDiagEntourage_sInter_of_finite {X : Type*} [TopologicalSpace X] {Y : Type*}
    [TopologicalSpace Y] {U : Set (Set (Y × Y))} (hU : IsUniformity U) :
    ∀ S : Set (Set (C(X, Y) × C(X, Y))), S.Finite → S ⊆ compactaBase (X := X) U →
      IsDiagEntourage (⋂₀ S) := by
  intro S hS
  induction S, hS using Set.Finite.induction_on with
  | empty =>
    intro _
    rw [sInter_empty]
    refine ⟨subset_univ _, ?_⟩
    ext p
    simp [SetRel.inv]
  | @insert a s _ _ ih =>
    intro hsub
    rw [sInter_insert]
    exact (isDiagEntourage_of_mem_compactaBase hU (hsub (mem_insert a s))).inter
      (ih fun x hx => hsub (mem_insert_of_mem a hx))

/-- For a finite family `S` of members of `compactaBase U`, some member of `compactaBase U` lies inside `⋂₀ S`
(the intersection of two members contains a member, by (BU1) for `compactaBase U`). -/
private theorem exists_compactaBase_subset_sInter {X : Type*} [TopologicalSpace X] {Y : Type*}
    [TopologicalSpace Y] {U : Set (Set (Y × Y))} (hU : IsUniformity U) :
    ∀ S : Set (Set (C(X, Y) × C(X, Y))), S.Finite → S ⊆ compactaBase (X := X) U →
      ∃ W ∈ compactaBase (X := X) U, W ⊆ ⋂₀ S := by
  obtain ⟨-, -, hB1, -, -⟩ := compactaBase_isBUBase (X := X) hU
  obtain ⟨V₀, hV₀⟩ := hU.nonempty
  intro S hS
  induction S, hS using Set.Finite.induction_on with
  | empty =>
    intro _
    refine ⟨_, mem_compactaBase.2 ⟨V₀, hV₀, ∅, isCompact_empty, rfl⟩, ?_⟩
    rw [sInter_empty]
    exact subset_univ _
  | @insert a s _ _ ih =>
    intro hsub
    obtain ⟨W₁, hW₁, hW₁sub⟩ := ih fun x hx => hsub (mem_insert_of_mem a hx)
    obtain ⟨W, hW, hWsub⟩ := hB1 a (hsub (mem_insert a s)) W₁ hW₁
    refine ⟨W, hW, ?_⟩
    rw [sInter_insert]
    intro p hp
    exact ⟨(hWsub hp).1, hW₁sub (hWsub hp).2⟩

/-- Engelking 8.2.D.uniform-convergence-compacta. For a Hausdorff space `X` and a uniformity `U` on `Y`, the
family of finite intersections of the sets of formula (3) satisfies the base conditions (BU1)-(BU3). -/
theorem compactaFinBase_isBUBase {X : Type*} [TopologicalSpace X] [T2Space X]
    {Y : Type*} [TopologicalSpace Y] {U : Set (Set (Y × Y))} (hU : IsUniformity U) :
    IsBUBase (compactaFinBase (X := X) U) := by
  obtain ⟨V₀, hV₀⟩ := hU.nonempty
  obtain ⟨-, -, -, hB2, hB3⟩ := compactaBase_isBUBase (X := X) hU
  obtain ⟨B₀, hB₀⟩ : (compactaBase (X := X) U).Nonempty :=
    ⟨_, mem_compactaBase.2 ⟨V₀, hV₀, ∅, isCompact_empty, rfl⟩⟩
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · exact ⟨⋂₀ {B₀}, {B₀}, finite_singleton _, singleton_nonempty _, singleton_subset_iff.2 hB₀, rfl⟩
  · rintro B ⟨S, hSfin, -, hSsub, rfl⟩
    exact isDiagEntourage_sInter_of_finite hU S hSfin hSsub
  · -- (BU1)
    rintro _ ⟨S₁, h₁fin, h₁ne, h₁sub, rfl⟩ _ ⟨S₂, h₂fin, -, h₂sub, rfl⟩
    refine ⟨⋂₀ (S₁ ∪ S₂), ⟨S₁ ∪ S₂, h₁fin.union h₂fin, h₁ne.mono subset_union_left,
      Set.union_subset h₁sub h₂sub, rfl⟩, ?_⟩
    exact (sInter_union _ _).subset
  · -- (BU2)
    rintro _ ⟨S, hSfin, hSne, hSsub, rfl⟩
    have key : ∀ C ∈ S, ∃ W ∈ compactaBase (X := X) U, SetRel.comp W W ⊆ C :=
      fun C hC => hB2 C (hSsub hC)
    choose! f hf1 hf2 using key
    refine ⟨⋂₀ (f '' S), ⟨f '' S, hSfin.image f, hSne.image f, ?_, rfl⟩, ?_⟩
    · rintro _ ⟨C, hC, rfl⟩
      exact hf1 C hC
    · intro p hp
      obtain ⟨q, h1, h2⟩ := hp
      rw [mem_sInter]
      intro C hC
      exact hf2 C hC ⟨q, h1 (f C) ⟨C, hC, rfl⟩, h2 (f C) ⟨C, hC, rfl⟩⟩
  · -- (BU3)
    have hEq : ⋂₀ compactaFinBase (X := X) U = ⋂₀ compactaBase (X := X) U := by
      apply Subset.antisymm
      · intro p hp
        rw [mem_sInter]
        intro B hB
        have := Set.mem_sInter.1 hp (⋂₀ ({B} : Set (Set (C(X, Y) × C(X, Y)))))
          ⟨{B}, finite_singleton _, singleton_nonempty _, singleton_subset_iff.2 hB, rfl⟩
        rwa [sInter_singleton] at this
      · intro p hp
        rw [mem_sInter]
        rintro _ ⟨S, -, -, hSsub, rfl⟩
        rw [mem_sInter]
        intro C hC
        exact Set.mem_sInter.1 hp C (hSsub hC)
    rw [hEq]
    exact hB3

/-- Engelking 8.2.D.uniform-convergence-compacta. For a Hausdorff space `X` and a uniformity `U` on `Y`, the
uniformity generated by the family of finite intersections of the sets of formula (3) is a uniformity on `Y^X`. -/
theorem isUniformity_uniformityOfBase_compactaFinBase {X : Type*} [TopologicalSpace X] [T2Space X]
    {Y : Type*} [TopologicalSpace Y] {U : Set (Set (Y × Y))} (hU : IsUniformity U) :
    IsUniformity (uniformityOfBase (compactaFinBase (X := X) U)) :=
  isUniformity_uniformityOfBase (compactaFinBase_isBUBase hU)

/-- Engelking 8.2.D.uniform-convergence-compacta. For a Hausdorff space `X` and a uniformity `U` on `Y`, the
uniformity generated by the family of finite intersections of the sets of formula (3) is the uniformity of
uniform convergence on compacta `uniformityOfCompactConvergence U` (which is generated by the single sets of
formula (3)). -/
theorem uniformityOfBase_compactaFinBase_eq_uniformityOfCompactConvergence {X : Type*} [TopologicalSpace X]
    [T2Space X] {Y : Type*} [TopologicalSpace Y] {U : Set (Set (Y × Y))} (hU : IsUniformity U) :
    uniformityOfBase (compactaFinBase (X := X) U) = uniformityOfCompactConvergence (X := X) U := by
  unfold uniformityOfCompactConvergence uniformityOfBase
  ext V
  constructor
  · rintro ⟨hdiag, S, ⟨S', hS'fin, -, hS'sub, rfl⟩, hSV⟩
    obtain ⟨W, hW, hWsub⟩ := exists_compactaBase_subset_sInter hU S' hS'fin hS'sub
    exact ⟨hdiag, W, hW, hWsub.trans hSV⟩
  · rintro ⟨hdiag, W, hW, hWV⟩
    refine ⟨hdiag, ⋂₀ {W}, ⟨{W}, finite_singleton _, singleton_nonempty _, singleton_subset_iff.2 hW, rfl⟩, ?_⟩
    rw [sInter_singleton]
    exact hWV

end Engelking

end I8_2_D_uniform_convergence_compacta

section I8_2_D_uniform_convergence_metric_remark

open Set Topology
namespace Engelking

/-! ### Helpers for the truncated metric `ρ₁ = min(1, |x - y|)` on `ℝ` -/

private abbrev rho1 : ℝ → ℝ → ℝ := minOneMetric (dist : ℝ → ℝ → ℝ)

private lemma rho1_isMetric : IsMetric rho1 := isMetric_minOneMetric_real

private lemma rho1_self (a : ℝ) : rho1 a a = 0 := by
  show min 1 (dist a a) = 0
  simp

private lemma rho1_le_one (a b : ℝ) : rho1 a b ≤ 1 := min_le_left _ _

private lemma rho1_tri (a b c : ℝ) : rho1 a c ≤ rho1 a b + rho1 b c := by
  obtain ⟨⟨_, _, _, t⟩, _⟩ := rho1_isMetric
  exact t a b c

/-! ### Helpers for the metric `ρ₂ = example4214Rho2` on `ℝ` -/

/-- Squared form of `ρ₂`: `ρ₂(x,y)² = 4(x-y)² / ((1+x²)(1+y²))`. -/
private lemma rho2_sq (x y : ℝ) :
    example4214Rho2 x y ^ 2 = 4 * (x - y) ^ 2 / ((1 + x ^ 2) * (1 + y ^ 2)) := by
  have hx : (1 + x ^ 2) ≠ 0 := by positivity
  have hy : (1 + y ^ 2) ≠ 0 := by positivity
  unfold example4214Rho2
  rw [Real.sq_sqrt (by positivity)]
  field_simp
  ring

private lemma rho2_nonneg (x y : ℝ) : 0 ≤ example4214Rho2 x y := Real.sqrt_nonneg _

private lemma rho2_self (x : ℝ) : example4214Rho2 x x = 0 := by
  unfold example4214Rho2
  simp

/-- The points `(2x/(1+x²), (x²-1)/(1+x²))` of the circle, as complex numbers. -/
private noncomputable def pt2 (x : ℝ) : ℂ :=
  ⟨2 * x / (1 + x ^ 2), (x ^ 2 - 1) / (1 + x ^ 2)⟩

private lemma rho2_eq_dist (x y : ℝ) : example4214Rho2 x y = dist (pt2 x) (pt2 y) := by
  rw [Complex.dist_eq_re_im]
  rfl

private lemma isMetric_rho2 : IsMetric example4214Rho2 := by
  refine ⟨⟨fun x => ?_, fun x y => rho2_nonneg x y, fun x y => ?_, fun x y z => ?_⟩, fun x y h => ?_⟩
  · rw [rho2_eq_dist, dist_self]
  · rw [rho2_eq_dist, rho2_eq_dist, dist_comm]
  · rw [rho2_eq_dist, rho2_eq_dist, rho2_eq_dist]
    exact dist_triangle _ _ _
  · have h2 := rho2_sq x y
    rw [h] at h2
    have h3 : 4 * (x - y) ^ 2 / ((1 + x ^ 2) * (1 + y ^ 2)) = 0 := by
      rw [← h2]
      norm_num
    rcases div_eq_zero_iff.1 h3 with h4 | h4
    · have h5 : (x - y) ^ 2 = 0 := by linarith
      have h6 : x - y = 0 := (pow_eq_zero_iff two_ne_zero).1 h5
      linarith
    · exact absurd h4 (by positivity)

private lemma le_of_sq_le' {a b : ℝ} (hb : 0 ≤ b) (h : a ^ 2 ≤ b ^ 2) : a ≤ b := by
  nlinarith

private lemma lt_of_sq_lt {a b : ℝ} (ha : 0 ≤ a) (hb : 0 < b) (h : a ^ 2 < b ^ 2) : a < b := by
  nlinarith

/-- `ρ₂(x,y) ≤ 2|x - y|`. -/
private lemma rho2_le (x y : ℝ) : example4214Rho2 x y ≤ 2 * |x - y| := by
  have hsq := rho2_sq x y
  have hQ : 1 ≤ (1 + x ^ 2) * (1 + y ^ 2) := by
    nlinarith [sq_nonneg x, sq_nonneg y, mul_nonneg (sq_nonneg x) (sq_nonneg y)]
  have h1 : example4214Rho2 x y ^ 2 ≤ (2 * |x - y|) ^ 2 := by
    rw [hsq, mul_pow, sq_abs]
    have hnn : 0 ≤ 4 * (x - y) ^ 2 := by positivity
    calc 4 * (x - y) ^ 2 / ((1 + x ^ 2) * (1 + y ^ 2)) ≤ 4 * (x - y) ^ 2 := div_le_self hnn hQ
      _ = 2 ^ 2 * (x - y) ^ 2 := by norm_num
  exact le_of_sq_le' (by positivity) h1

/-- Lower bound: if `|x - y| ≥ ε` then `ρ₂(x,y)` is at least some `r > 0` depending only on `x, ε`. -/
private lemma rho2_lower (x : ℝ) {ε : ℝ} (hε : 0 < ε) :
    ∃ r > 0, ∀ y : ℝ, ε ≤ |x - y| → r ≤ example4214Rho2 x y := by
  have hA0 : 0 ≤ |x| := abs_nonneg x
  have hA1 : 0 < 1 + |x| := by linarith
  have hAε : 0 < (1 + |x|) * (1 + |x| + ε) := mul_pos hA1 (by linarith)
  refine ⟨2 * ε / ((1 + |x|) * (1 + |x| + ε)), div_pos (by linarith) hAε, fun y hD => ?_⟩
  have hr : 2 * ε / ((1 + |x|) * (1 + |x| + ε)) * ((1 + |x|) * (1 + |x| + ε)) = 2 * ε :=
    div_mul_cancel₀ _ hAε.ne'
  generalize 2 * ε / ((1 + |x|) * (1 + |x| + ε)) = r at hr ⊢
  have hD0 : 0 ≤ |x - y| := abs_nonneg _
  have hx2 : 1 + x ^ 2 ≤ (1 + |x|) ^ 2 := by nlinarith [sq_abs x]
  have hy_le : |y| ≤ |x| + |x - y| := by
    have h := abs_add_le x (y - x)
    rw [show x + (y - x) = y by ring, abs_sub_comm y x] at h
    exact h
  have hy2' : y ^ 2 ≤ (|x| + |x - y|) ^ 2 := by
    have hm := mul_le_mul hy_le hy_le (abs_nonneg _) (by positivity)
    nlinarith [sq_abs y]
  have hy2 : 1 + y ^ 2 ≤ (1 + |x| + |x - y|) ^ 2 := by
    nlinarith [abs_nonneg x, hD0]
  have hQ : (1 + x ^ 2) * (1 + y ^ 2) ≤ (1 + |x|) ^ 2 * (1 + |x| + |x - y|) ^ 2 :=
    mul_le_mul hx2 hy2 (by positivity) (by positivity)
  have key1 : ε * (1 + |x| + |x - y|) ≤ |x - y| * (1 + |x| + ε) := by
    nlinarith [mul_nonneg hA1.le (sub_nonneg.2 hD)]
  have key2 : (ε * (1 + |x| + |x - y|)) ^ 2 ≤ (|x - y| * (1 + |x| + ε)) ^ 2 := by
    have h0 : 0 ≤ ε * (1 + |x| + |x - y|) := by positivity
    nlinarith [key1, h0]
  have hsq := rho2_sq x y
  apply le_of_sq_le' (rho2_nonneg x y)
  rw [hsq, le_div_iff₀ (by positivity)]
  have hX : (1 + |x| + ε) ^ 2 * (r ^ 2 * (1 + |x|) ^ 2 * (1 + |x| + |x - y|) ^ 2)
      ≤ (1 + |x| + ε) ^ 2 * (4 * (x - y) ^ 2) := by
    have e1 : (1 + |x| + ε) ^ 2 * (r ^ 2 * (1 + |x|) ^ 2 * (1 + |x| + |x - y|) ^ 2)
        = (r * ((1 + |x|) * (1 + |x| + ε))) ^ 2 * (1 + |x| + |x - y|) ^ 2 := by ring
    have e2 : (1 + |x| + ε) ^ 2 * (4 * (x - y) ^ 2) = 4 * (|x - y| * (1 + |x| + ε)) ^ 2 := by
      rw [← sq_abs (x - y)]
      ring
    have e3 : (2 * ε) ^ 2 * (1 + |x| + |x - y|) ^ 2 = 4 * (ε * (1 + |x| + |x - y|)) ^ 2 := by
      ring
    rw [e1, e2, hr, e3]
    linarith [key2]
  have hX' := le_of_mul_le_mul_left hX (by positivity)
  have hfin : r ^ 2 * ((1 + x ^ 2) * (1 + y ^ 2)) ≤ r ^ 2 * ((1 + |x|) ^ 2 * (1 + |x| + |x - y|) ^ 2) :=
    mul_le_mul_of_nonneg_left hQ (sq_nonneg r)
  calc r ^ 2 * ((1 + x ^ 2) * (1 + y ^ 2))
      ≤ r ^ 2 * ((1 + |x|) ^ 2 * (1 + |x| + |x - y|) ^ 2) := hfin
    _ = r ^ 2 * (1 + |x|) ^ 2 * (1 + |x| + |x - y|) ^ 2 := by ring
    _ ≤ 4 * (x - y) ^ 2 := hX'

/-- The topology of `ρ₂` is the usual topology of `ℝ`. -/
private lemma metricTopology_rho2_eq :
    metricTopology example4214Rho2 = (inferInstance : TopologicalSpace ℝ) := by
  ext U
  rw [isOpen_metricTopology_iff, Metric.isOpen_iff]
  constructor
  · intro hU x hx
    obtain ⟨r, hr, hr'⟩ := hU x hx
    refine ⟨r / 2, by positivity, fun y hy => hr' y ?_⟩
    rw [Metric.mem_ball, Real.dist_eq, abs_sub_comm] at hy
    have := rho2_le x y
    linarith
  · intro hU x hx
    obtain ⟨ε, hε, hball⟩ := hU x hx
    obtain ⟨r, hr, hlow⟩ := rho2_lower x hε
    refine ⟨r, hr, fun y hy => hball ?_⟩
    rw [Metric.mem_ball, Real.dist_eq, abs_sub_comm]
    by_contra hc
    have := hlow y (not_lt.mp hc)
    linarith

/-! ### Uniform convergence helpers -/

private lemma isDiag_pe {ρ : ℝ → ℝ → ℝ} (hρ : IsMetric ρ) (i : ℕ) :
    IsDiagEntourage (pseudoEntourage ρ i) := by
  obtain ⟨⟨h0, _, hsymm, _⟩, _⟩ := hρ
  refine ⟨fun p hp => ?_, ?_⟩
  · have hp' : p.1 = p.2 := hp
    show ρ p.1 p.2 < 1 / (2 : ℝ) ^ i
    rw [hp', h0]
    positivity
  · ext p
    show ρ p.2 p.1 < 1 / (2 : ℝ) ^ i ↔ ρ p.1 p.2 < 1 / (2 : ℝ) ^ i
    rw [hsymm p.2 p.1]

private lemma pe_mem {ρ : ℝ → ℝ → ℝ} (hρ : IsMetric ρ) {i : ℕ} (hi : 1 ≤ i) :
    pseudoEntourage ρ i ∈ metricUniformity ρ := by
  unfold metricUniformity uniformityOfPseudometrics
  rw [Set.mem_ofPred_eq]
  exact ⟨isDiag_pe hρ i, ρ, Set.mem_singleton ρ, i, hi, isDiag_pe hρ i, subset_rfl⟩

private lemma isDiag_hat {V : Set (ℝ × ℝ)} (hV : IsDiagEntourage V) :
    IsDiagEntourage (hatEntourage (X := ℕ) V) := by
  obtain ⟨hid, hinv⟩ := hV
  have key : ∀ a b : ℝ, (a, b) ∈ V ↔ (b, a) ∈ V := fun a b => by
    have h := Set.ext_iff.1 hinv (b, a)
    exact h
  refine ⟨fun p hp => ?_, ?_⟩
  · have hp' : p.1 = p.2 := hp
    show ∀ x : ℕ, (p.1 x, p.2 x) ∈ V
    intro x
    have hpx : (p.1 x, p.2 x) ∈ SetRel.id := by
      show p.1 x = p.2 x
      rw [hp']
    exact hid hpx
  · ext p
    show (∀ x : ℕ, (p.2 x, p.1 x) ∈ V) ↔ ∀ x : ℕ, (p.1 x, p.2 x) ∈ V
    exact ⟨fun h x => (key _ _).1 (h x), fun h x => (key _ _).2 (h x)⟩

private lemma hat_mem_metric {ρ : ℝ → ℝ → ℝ} (hρ : IsMetric ρ) {i : ℕ} (hi : 1 ≤ i) :
    hatEntourage (X := ℕ) (pseudoEntourage ρ i) ∈
      uniformityOfUniformConvergence (X := ℕ) (metricUniformity ρ) := by
  unfold uniformityOfUniformConvergence uniformityOfBase
  rw [Set.mem_ofPred_eq]
  refine ⟨isDiag_hat (isDiag_pe hρ i), hatEntourage (pseudoEntourage ρ i), ⟨_, pe_mem hρ hi, rfl⟩, subset_rfl⟩

private lemma exists_one_div_two_pow_lt_I8_2_D_uniform_convergence_metric_remark {d : ℝ} (hd : 0 < d) :
    ∃ i : ℕ, 1 ≤ i ∧ 1 / (2 : ℝ) ^ i < d := by
  obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one hd (by norm_num : (1 / 2 : ℝ) < 1)
  refine ⟨n + 1, by omega, ?_⟩
  have h1 : (1 : ℝ) / 2 ^ (n + 1) = (1 / 2) ^ n * (1 / 2) := by
    rw [← pow_succ, one_div_pow]
  have h0 : (0 : ℝ) ≤ (1 / 2) ^ n := by positivity
  rw [h1]
  nlinarith

/-- The topology of a metric `ρ` is induced by the uniformity `metricUniformity ρ` (proved directly). -/
private lemma inducedBy_metric_top {ρ : ℝ → ℝ → ℝ} (hρ : IsMetric ρ) :
    InducedBy (metricUniformity ρ) (metricTopology ρ) := by
  intro G
  rw [isOpen_metricTopology_iff]
  constructor
  · intro hG x hx
    obtain ⟨r, hr, hball⟩ := hG x hx
    obtain ⟨i, hi, hi_lt⟩ := exists_one_div_two_pow_lt_I8_2_D_uniform_convergence_metric_remark hr
    refine ⟨pseudoEntourage ρ i, pe_mem hρ hi, fun y hy => hball y ?_⟩
    have hy' : ρ x y < 1 / (2 : ℝ) ^ i := hy
    linarith
  · intro h x hx
    obtain ⟨V, hV, hball⟩ := h x hx
    obtain ⟨_, ρ', hρ', i, _, _, hsub⟩ := hV
    rw [Set.mem_singleton_iff.1 hρ'] at hsub
    refine ⟨1 / (2 : ℝ) ^ i, by positivity, fun y hy => hball (mem_ballOf.2 (hsub hy))⟩

private lemma inducedBy_rho1 :
    InducedBy (metricUniformity rho1) (inferInstance : TopologicalSpace ℝ) := by
  have h := inducedBy_metric_top rho1_isMetric
  have e : metricTopology rho1 = (inferInstance : TopologicalSpace ℝ) := by
    ext U
    rw [isOpen_metricTopology_iff, Metric.isOpen_iff]
    constructor
    · intro hU x hx
      obtain ⟨r, hr, hr'⟩ := hU x hx
      refine ⟨min r 1, lt_min hr one_pos, fun y hy => hr' y ?_⟩
      rw [Metric.mem_ball] at hy
      have hd : dist x y < min r 1 := by rw [dist_comm]; exact hy
      show min 1 (dist x y) < r
      exact lt_of_le_of_lt (min_le_right _ _) (lt_of_lt_of_le hd (min_le_left _ _))
    · intro hU x hx
      obtain ⟨ε, hε, hball⟩ := hU x hx
      refine ⟨min ε 1, lt_min hε one_pos, fun y hy => hball ?_⟩
      rw [Metric.mem_ball, dist_comm]
      have hy' : min 1 (dist x y) < min ε 1 := hy
      rcases le_total (dist x y) 1 with h1 | h1
      · rw [min_eq_right h1] at hy'
        exact lt_of_lt_of_le hy' (min_le_left _ _)
      · rw [min_eq_left h1] at hy'
        exact absurd hy' (not_lt.mpr (min_le_right _ _))
  rw [e] at h
  exact h

private lemma inducedBy_rho2 :
    InducedBy (metricUniformity example4214Rho2) (inferInstance : TopologicalSpace ℝ) := by
  have h := inducedBy_metric_top isMetric_rho2
  rw [metricTopology_rho2_eq] at h
  exact h

/-- The sup-distance ball of radius `r` around `f` (for `ρ₁`) is open for the topology induced by
the uniformity of uniform convergence of `ρ₁`. -/
private lemma supBall_isOpen {T : TopologicalSpace C(ℕ, ℝ)}
    (hT : InducedBy (uniformityOfUniformConvergence (X := ℕ) (metricUniformity rho1)) T)
    (f : C(ℕ, ℝ)) (r : ℝ) :
    IsOpen[T] {g : C(ℕ, ℝ) | supMetric rho1 (f : ℕ → ℝ) (g : ℕ → ℝ) < r} := by
  refine (hT _).2 ?_
  intro g hg
  have hg' : supMetric rho1 (f : ℕ → ℝ) (g : ℕ → ℝ) < r := hg
  have hbdd : ∀ k : ℕ, rho1 ((f : ℕ → ℝ) k) ((g : ℕ → ℝ) k) ≤ 1 := fun k => rho1_le_one _ _
  have hbdd' : BddAbove (Set.range fun k : ℕ => rho1 ((f : ℕ → ℝ) k) ((g : ℕ → ℝ) k)) :=
    ⟨1, by rintro _ ⟨k, rfl⟩; exact hbdd k⟩
  obtain ⟨i, hi1, hi⟩ := exists_one_div_two_pow_lt_I8_2_D_uniform_convergence_metric_remark
    (show 0 < r - supMetric rho1 (f : ℕ → ℝ) (g : ℕ → ℝ) by linarith)
  refine ⟨hatEntourage (pseudoEntourage rho1 i), hat_mem_metric rho1_isMetric hi1, ?_⟩
  intro h hh
  have hh' : ∀ k : ℕ, rho1 ((g : ℕ → ℝ) k) ((h : ℕ → ℝ) k) < 1 / (2 : ℝ) ^ i := fun k => hh k
  show supMetric rho1 (f : ℕ → ℝ) (h : ℕ → ℝ) < r
  unfold supMetric at hg' hi ⊢
  have hle : (⨆ k, rho1 ((f : ℕ → ℝ) k) ((h : ℕ → ℝ) k))
      ≤ (⨆ k, rho1 ((f : ℕ → ℝ) k) ((g : ℕ → ℝ) k)) + 1 / (2 : ℝ) ^ i := by
    apply ciSup_le
    intro k
    have hfg : rho1 ((f : ℕ → ℝ) k) ((g : ℕ → ℝ) k) ≤ ⨆ j, rho1 ((f : ℕ → ℝ) j) ((g : ℕ → ℝ) j) :=
      le_ciSup hbdd' k
    have htri := rho1_tri ((f : ℕ → ℝ) k) ((g : ℕ → ℝ) k) ((h : ℕ → ℝ) k)
    linarith [hh' k]
  linarith

/-- If `G` is open for the topology induced by the uniformity of uniform convergence of `ρ₂`
and `f ∈ G`, then for some `m` every `g` pointwise `1/2^m`-close to `f` lies in `G`. -/
private lemma eventually_mem_of_open {T : TopologicalSpace C(ℕ, ℝ)}
    (hT : InducedBy (uniformityOfUniformConvergence (X := ℕ) (metricUniformity example4214Rho2)) T)
    {G : Set C(ℕ, ℝ)} (hG : IsOpen[T] G) {f : C(ℕ, ℝ)} (hf : f ∈ G) :
    ∃ m : ℕ, 1 ≤ m ∧ ∀ g : C(ℕ, ℝ),
      (∀ k : ℕ, example4214Rho2 (f k) (g k) < 1 / (2 : ℝ) ^ m) → g ∈ G := by
  obtain ⟨V, hVU, hball⟩ := (hT G).1 hG f hf
  obtain ⟨_, W, ⟨V₀, hV₀, rfl⟩, hWV⟩ := hVU
  obtain ⟨_, ρ', hρ', i, hi, _, hsub⟩ := hV₀
  rw [Set.mem_singleton_iff.1 hρ'] at hsub
  refine ⟨i, hi, fun g hg => hball ?_⟩
  exact hWV (show (f, g) ∈ hatEntourage V₀ from fun k =>
    hsub (show (f k, g k) ∈ pseudoEntourage example4214Rho2 i from hg k))

/-- The identity sequence `k ↦ k` as a continuous map `ℕ → ℝ`. -/
private def identC : C(ℕ, ℝ) := ⟨ident42, _root_.continuous_of_discreteTopology⟩

/-- The perturbed sequence `f_i` of Example 4.2.14 as a continuous map. -/
private def pertC (i : ℕ) : C(ℕ, ℝ) := ⟨perturbed42 i, _root_.continuous_of_discreteTopology⟩

private lemma exists_i_small {ε : ℝ} (hε : 0 < ε) :
    ∃ i : ℕ, 1 ≤ i ∧ 4 * (i : ℝ) / (1 + (i : ℝ) ^ 2) < ε := by
  obtain ⟨N, hN⟩ := exists_nat_gt (4 / ε)
  refine ⟨N + 1, by omega, ?_⟩
  push_cast
  have h1 : 4 < (N : ℝ) * ε := by
    rw [div_lt_iff₀ hε] at hN
    exact hN
  have h2 : 4 < ((N : ℝ) + 1) * ε := by nlinarith
  have hN0 : (0 : ℝ) < (N : ℝ) + 1 := by positivity
  rw [div_lt_iff₀ (by positivity)]
  nlinarith [mul_lt_mul_of_pos_left h2 hN0]

private lemma pert_close {ε : ℝ} (hε : 0 < ε) (i : ℕ)
    (hi : 4 * (i : ℝ) / (1 + (i : ℝ) ^ 2) < ε) :
    ∀ k : ℕ, example4214Rho2 (ident42 k) (perturbed42 i k) < ε := by
  intro k
  by_cases hk : k = i
  · subst hk
    have hp : perturbed42 k k = -(k : ℝ) := by simp [perturbed42]
    rw [hp]
    have hsq : example4214Rho2 (ident42 k) (-(k : ℝ)) ^ 2
        = (4 * (k : ℝ) / (1 + (k : ℝ) ^ 2)) ^ 2 := by
      rw [rho2_sq]
      unfold ident42
      field_simp
      ring
    have hc0 : 0 ≤ 4 * (k : ℝ) / (1 + (k : ℝ) ^ 2) := by positivity
    apply lt_of_sq_lt (rho2_nonneg _ _) hε
    rw [hsq]
    nlinarith
  · have hp : perturbed42 i k = ident42 k := Function.update_of_ne hk _ _
    rw [hp, rho2_self]
    exact hε

/-! ### Part 1: the two metrics of 4.2.14 induce the topology of `ℝ` -/

/-- Engelking 8.2.D.uniform-convergence-metric-remark. Example 4.2.14's two metrics on `ℝ` are equivalent,
so the uniformities they induce give the same open sets on `ℝ`. -/
theorem example4214_metricUniformities_induce_same_topology :
    InducedBy (metricUniformity (minOneMetric (dist : ℝ → ℝ → ℝ))) inferInstance ∧
      InducedBy (metricUniformity example4214Rho2) inferInstance := by
  exact ⟨inducedBy_rho1, inducedBy_rho2⟩

/-! ### Part 2: the uniformities of uniform convergence give different topologies -/

/-- Engelking 8.2.D.uniform-convergence-metric-remark. For the two metric uniformities of Example 4.2.14 on
`ℝ`, the topologies on `ℝ^ℕ` induced by the uniformities of uniform convergence are different. -/
theorem example4214_uniformConvergence_topologies_ne :
    ∀ T₁ T₂ : TopologicalSpace C(ℕ, ℝ),
      InducedBy (uniformityOfUniformConvergence (X := ℕ) (metricUniformity (minOneMetric (dist : ℝ → ℝ → ℝ)))) T₁ →
      InducedBy (uniformityOfUniformConvergence (X := ℕ) (metricUniformity example4214Rho2)) T₂ →
      T₁ ≠ T₂ := by
  intro T₁ T₂ h₁ h₂ heq
  subst heq
  have hG := supBall_isOpen h₁ identC (1 / 2)
  have hfG : identC ∈ {g : C(ℕ, ℝ) | supMetric rho1 (identC : ℕ → ℝ) (g : ℕ → ℝ) < 1 / 2} := by
    show supMetric rho1 (identC : ℕ → ℝ) (identC : ℕ → ℝ) < 1 / 2
    unfold supMetric
    simp [rho1_self]
  obtain ⟨m, _, hm⟩ := eventually_mem_of_open h₂ hG hfG
  obtain ⟨i, hi1, hi⟩ := exists_i_small (show (0 : ℝ) < 1 / (2 : ℝ) ^ m by positivity)
  have hmem := hm (pertC i) (pert_close (by positivity) i hi)
  have h' : supMetric rho1 ident42 (perturbed42 i) < 1 / 2 := hmem
  have h2 : supMetric rho1 ident42 (perturbed42 i) = 1 :=
    supMetric_minOneMetric_ident42_perturbed42 i hi1
  rw [h2] at h'
  norm_num at h'

/-! ### Part 3: general existence statement -/

private lemma isUniformity_metric {ρ : ℝ → ℝ → ℝ} (hρ : IsMetric ρ) :
    IsUniformity (metricUniformity ρ) := by
  obtain ⟨hpm, hsep⟩ := hρ
  obtain ⟨h0, hnn, hsymm, htri⟩ := hpm
  have hP : IsUniformPseudometricFamily ({ρ} : Set (ℝ → ℝ → ℝ)) := by
    refine ⟨fun a ha b hb => ?_, fun x y hxy => ⟨ρ, Set.mem_singleton ρ, ?_⟩⟩
    · obtain rfl := Set.mem_singleton_iff.1 ha
      obtain rfl := Set.mem_singleton_iff.1 hb
      exact Set.mem_singleton_iff.2 (funext fun x => funext fun y => max_self _)
    · exact lt_of_le_of_ne (hnn x y) (fun h => hxy (hsep x y h.symm))
  have hpm' : ∀ r ∈ ({ρ} : Set (ℝ → ℝ → ℝ)), IsPseudometric r := by
    intro r hr
    obtain rfl := Set.mem_singleton_iff.1 hr
    exact ⟨h0, hnn, hsymm, htri⟩
  exact isUniformity_uniformityOfPseudometrics {ρ} hP hpm' (Set.singleton_nonempty ρ)

set_option linter.unusedVariables false in
theorem exists_uniformities_same_topology_uniformConvergence_topologies_ne :
    ∃ (X Y : Type) (TX : TopologicalSpace X) (TY : TopologicalSpace Y)
      (U₁ U₂ : Set (Set (Y × Y))),
      IsUniformityOnSpace Y U₁ ∧ IsUniformityOnSpace Y U₂ ∧
      ∀ T₁ T₂ : TopologicalSpace C(X, Y),
        InducedBy (uniformityOfUniformConvergence (X := X) U₁) T₁ →
        InducedBy (uniformityOfUniformConvergence (X := X) U₂) T₂ →
        T₁ ≠ T₂ := by
  refine ⟨ℕ, ℝ, inferInstance, inferInstance, metricUniformity (minOneMetric (dist : ℝ → ℝ → ℝ)),
    metricUniformity example4214Rho2, ⟨isUniformity_metric rho1_isMetric, inducedBy_rho1⟩,
    ⟨isUniformity_metric isMetric_rho2, inducedBy_rho2⟩, ?_⟩
  exact example4214_uniformConvergence_topologies_ne

end Engelking

end I8_2_D_uniform_convergence_metric_remark

section I8_2_D_weight_embedding

open Set Topology
namespace Engelking

universe u

/-- Engelking 2.3.23 (auxiliary, for every cardinal `m`): a Tychonoff space `Y` of weight at most
`m` carries a family `{f_s}_{s ∈ m}` of continuous maps `Y → I` which separates points and closed
sets. The base of functionally open sets is pruned to a subfamily of cardinality at most `m`; each
retained member `{g ≠ 0}` is indexed by a point of `m` (other indices get the zero function). -/
private theorem exists_family_of_isTychonoff_weight_le {Y : Type u} [TopologicalSpace Y]
    {m : Cardinal.{u}} (hT : IsTychonoff Y) (hw : weight Y ≤ m) :
    ∃ f : m.out → Y → unitInterval, (∀ s, Continuous (f s)) ∧
      FamilySeparatesPoints f ∧ FamilySeparatesPointsAndClosedSets f := by
  obtain ⟨hT1, hTy⟩ := hT
  have _h1 := hT1
  -- The functionally open sets form a base.
  let Fn : Set (Set Y) := {U | ∃ g : Y → unitInterval, Continuous g ∧ U = {y | g y ≠ 0}}
  have hFn : IsBase Fn := by
    rw [isBase_iff_forall_isNbhd]
    refine ⟨?_, ?_⟩
    · rintro _ ⟨g, hg, rfl⟩
      exact (isOpen_ne (x := (0 : unitInterval))).preimage hg
    · intro x V hxV
      obtain ⟨f, hf, hfx, hf1⟩ := hTy x Vᶜ hxV.1.isClosed_compl (fun h => h hxV.2)
      refine ⟨{y | unitInterval.symm (f y) ≠ 0},
        ⟨fun y => unitInterval.symm (f y), unitInterval.continuous_symm.comp hf, rfl⟩, ?_, ?_⟩
      · show unitInterval.symm (f x) ≠ 0
        rw [hfx, unitInterval.symm_zero]
        exact one_ne_zero
      · intro y hy
        by_contra hyV
        have h1 : f y = 1 := hf1 y hyV
        have hy' : unitInterval.symm (f y) ≠ 0 := hy
        rw [h1, unitInterval.symm_one] at hy'
        exact hy' rfl
  obtain ⟨B₀, hB₀, hcard, hsub⟩ := exists_isBase_subset_card_le_of_weight_le hw hFn
  have hG : ∀ U ∈ B₀, ∃ g : Y → unitInterval, Continuous g ∧ U = {y | g y ≠ 0} :=
    fun U hU => hsub hU
  choose! g hgc hgU using hG
  -- An injection of the base into the index set `m.out`.
  have hle : Cardinal.mk B₀ ≤ Cardinal.mk m.out := hcard.trans (Cardinal.mk_out m).ge
  obtain ⟨ι⟩ := (Cardinal.le_def _ _).1 hle
  let fam : m.out → Y → unitInterval :=
    Function.extend ι (fun U : B₀ => g U.1) (fun _ => fun _ => 0)
  have hfam : ∀ (U : Set Y) (hU : U ∈ B₀), fam (ι ⟨U, hU⟩) = g U :=
    fun U hU => Function.Injective.extend_apply ι.injective _ _ _
  have hcont : ∀ s, Continuous (fam s) := by
    intro s
    by_cases hs : ∃ U : B₀, ι U = s
    · rcases hs with ⟨⟨U, hU⟩, rfl⟩
      rw [hfam U hU]
      exact hgc U hU
    · rw [show fam s = fun _ => 0 from Function.extend_apply' _ _ _ hs]
      exact continuous_const
  have hsepc : FamilySeparatesPointsAndClosedSets (Y := fun _ : m.out => unitInterval) fam := by
    intro x F hF hxF
    obtain ⟨U, hUB, hxU, hUF⟩ := (isBase_iff_forall_isNbhd.1 hB₀).2 x Fᶜ
      ⟨hF.isOpen_compl, hxF⟩
    have hx0 : g U x ≠ 0 := by
      have h := hxU
      rw [hgU U hUB] at h
      exact h
    refine ⟨ι ⟨U, hUB⟩, ?_⟩
    rw [hfam U hUB]
    intro hmem
    have hsub0 : g U '' F ⊆ {0} := by
      rintro _ ⟨y, hyF, rfl⟩
      rw [Set.mem_singleton_iff]
      by_contra hne
      have hyU : y ∈ U := by
        rw [hgU U hUB]
        exact hne
      exact hUF hyU hyF
    have h0 := closure_minimal hsub0 isClosed_singleton hmem
    exact hx0 (Set.mem_singleton_iff.1 h0)
  have hsep : FamilySeparatesPoints (Y := fun _ : m.out => unitInterval) fam := by
    intro x y hxy
    obtain ⟨s, hs⟩ := hsepc x {y} isClosed_singleton
      (fun h => hxy (Set.mem_singleton_iff.1 h))
    refine ⟨s, fun h => hs ?_⟩
    rw [Set.image_singleton, h]
    exact subset_closure (Set.mem_singleton _)
  exact ⟨fam, hcont, hsep, hsepc⟩

/-- Engelking 8.2.D.weight-embedding. Every Tychonoff space `X` of weight at most `m` is
embeddable (as a subspace) in the Tychonoff cube `I^m` of weight `m`. -/
theorem tychonoff_isEmbeddableIn_tychonoffCube_of_weight_le {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) (m : Cardinal.{u}) (hm : weight X ≤ m) :
    IsEmbeddableIn X (TychonoffCube m) := by
  obtain ⟨fam, hcont, hsep, hsepc⟩ := exists_family_of_isTychonoff_weight_le hX hm
  unfold IsEmbeddableIn
  exact ⟨diagonalMap fam, isEmbedding_diagonalMap_of_familySeparatesPointsAndClosedSets fam hcont
    hsep hsepc⟩

end Engelking

end I8_2_D_weight_embedding

section I8_3_1

open Set Topology
namespace Engelking

universe u

/-- Engelking 8.3.1 (auxiliary): for a pseudometric `ρ`, the entourage `{(x,y) : ρ(x,y) < 1/2^i}` is an entourage
of the diagonal. -/
private theorem isDiag_pseudoEntourage_I8_3_1 {X : Type u} {ρ : X → X → ℝ} (hρ : IsPseudometric ρ) (i : ℕ) :
    IsDiagEntourage (pseudoEntourage ρ i) := by
  constructor
  · intro p hp
    have h : p.1 = p.2 := hp
    show ρ p.1 p.2 < 1 / (2 : ℝ) ^ i
    rw [h, hρ.1 p.2]
    positivity
  · ext p
    show ρ p.2 p.1 < _ ↔ ρ p.1 p.2 < _
    rw [hρ.2.2.1 p.2 p.1]

/-- Engelking 8.3.1 (auxiliary): for every `ε > 0` there is `i ≥ 1` with `1/2^i < ε`. -/
private theorem exists_one_div_two_pow_lt_I8_3_1 {ε : ℝ} (hε : 0 < ε) :
    ∃ i : ℕ, 1 ≤ i ∧ 1 / (2 : ℝ) ^ i < ε := by
  obtain ⟨n, hn⟩ := pow_unbounded_of_one_lt (1 / ε) (by norm_num : (1 : ℝ) < 2)
  refine ⟨n + 1, by omega, ?_⟩
  rw [div_lt_iff₀ hε] at hn
  rw [div_lt_iff₀ (by positivity), pow_succ]
  have hpos : (0 : ℝ) < (2 : ℝ) ^ n := by positivity
  nlinarith

/-- Engelking 8.3.1. Let `ρ` be a metric on `X` and let `𝒰` be the uniformity induced by `ρ`. Then the uniform
space `(X, 𝒰)` is totally bounded if and only if the metric space `(X, ρ)` is totally bounded. -/
theorem isTotallyBoundedUniform_metricUniformity_iff_isTotallyBoundedMetric {X : Type u}
    (ρ : X → X → ℝ) (U : Set (Set (X × X))) (hρ : IsMetric ρ) (hU : metricUniformity ρ = U) :
    IsTotallyBoundedUniform U ↔ IsTotallyBoundedMetric ρ := by
  subst hU
  have hpm : IsPseudometric ρ := hρ.1
  -- membership in the uniformity induced by `ρ`: the entourages of the pseudoEntourages with index `≥ 1`
  have hmem : ∀ V : Set (X × X), V ∈ metricUniformity ρ ↔
      IsDiagEntourage V ∧ ∃ i : ℕ, 1 ≤ i ∧ IsDiagEntourage (pseudoEntourage ρ i) ∧
        pseudoEntourage ρ i ⊆ V := by
    intro V
    simp only [metricUniformity, uniformityOfPseudometrics, Set.mem_ofPred_eq, Set.mem_singleton_iff,
      exists_eq_left]
  constructor
  · intro hTB ε hε
    obtain ⟨i, hi, hilt⟩ := exists_one_div_two_pow_lt_I8_3_1 hε
    have hV : pseudoEntourage ρ i ∈ metricUniformity ρ :=
      (hmem _).2 ⟨isDiag_pseudoEntourage_I8_3_1 hpm i, i, hi, isDiag_pseudoEntourage_I8_3_1 hpm i, subset_rfl⟩
    obtain ⟨A, hAf, hA⟩ := hTB _ hV
    refine ⟨A, hAf, fun x => ?_⟩
    obtain ⟨x', hx', hxx'⟩ := hA x
    have hlt : ρ x x' < 1 / (2 : ℝ) ^ i := hxx'
    exact ⟨x', hx', lt_trans hlt hilt⟩
  · intro hTB V hV
    obtain ⟨_, i, hi, _, hsub⟩ := (hmem V).1 hV
    obtain ⟨A, hAf, hA⟩ := hTB (1 / (2 : ℝ) ^ i) (by positivity)
    refine ⟨A, hAf, fun x => ?_⟩
    obtain ⟨x', hx', hlt⟩ := hA x
    exact ⟨x', hx', hsub (show ρ x x' < 1 / (2 : ℝ) ^ i from hlt)⟩

end Engelking

end I8_3_1

section I8_3_10

open Set Topology
namespace Engelking

universe u v

/-- Auxiliary (the direction of Engelking 8.3.9 that is needed here): completeness in the sense of closed
families with the finite intersection property and arbitrarily small members gives Mathlib's `CompleteSpace`. -/
private theorem completeSpace_of_isCompleteUniform_I8_3_10 {Y : Type v} {V : Set (Set (Y × Y))} [UniformSpace Y]
    (hV : IsUniformity V) (hUe : uniformity Y = hV.filterBasis.filter)
    (hTop : ∀ F : Set Y, IsUniformClosed V F ↔ IsClosed F) (h : IsCompleteUniform V) :
    CompleteSpace Y := by
  have hmemU : ∀ W ∈ V, W ∈ uniformity Y := fun W hW => by
    rw [hUe]; exact (hV.mem_filter_iff).2 ⟨W, hW, subset_rfl⟩
  unfold IsCompleteUniform at h
  constructor
  intro f hf
  obtain ⟨hne, hcau⟩ := cauchy_iff.1 hf
  have := hne
  obtain ⟨𝓕, h𝓕⟩ : ∃ 𝓕 : Set (Set Y), ∀ F, F ∈ 𝓕 ↔ ∃ A ∈ f, F = closure A :=
    ⟨{F | ∃ A ∈ f, F = closure A}, fun F => Iff.rfl⟩
  have hcl : ∀ F ∈ 𝓕, IsUniformClosed V F := by
    intro F hF
    obtain ⟨A, -, rfl⟩ := (h𝓕 F).1 hF
    exact (hTop _).2 isClosed_closure
  have hfip : FiniteIntersectionPropertySet 𝓕 := by
    unfold FiniteIntersectionPropertySet FiniteIntersectionProperty
    have hex : ∀ i : 𝓕, ∃ A, A ∈ f ∧ (i : Set Y) = closure A := fun i => by
      obtain ⟨A, hA, hi⟩ := (h𝓕 _).1 i.2
      exact ⟨A, hA, hi⟩
    choose g hgf hgi using hex
    refine ⟨⟨⟨closure univ, (h𝓕 _).2 ⟨univ, Filter.univ_mem, rfl⟩⟩⟩, fun T _ => ?_⟩
    have hB : (⋂ i ∈ T, g i) ∈ f := (Filter.biInter_finset_mem T).2 fun i _ => hgf i
    obtain ⟨x, hx⟩ := Filter.nonempty_of_mem hB
    refine ⟨x, ?_⟩
    simp only [Set.mem_iInter₂] at hx ⊢
    intro i hi
    rw [hgi i]
    exact subset_closure (hx i hi)
  have harb : ContainsArbitrarilySmallSets V 𝓕 := by
    intro W hW
    obtain ⟨E, ⟨hEu, hEc⟩, hEW⟩ := uniformity_hasBasis_closed.mem_iff.1 (hmemU W hW)
    obtain ⟨t, ht, htE⟩ := hcau E hEu
    refine ⟨closure t, (h𝓕 _).2 ⟨t, ht, rfl⟩, ?_⟩
    show closure t ×ˢ closure t ⊆ W
    calc closure t ×ˢ closure t = closure (t ×ˢ t) := closure_prod_eq.symm
      _ ⊆ E := closure_minimal htE hEc
      _ ⊆ W := hEW
  obtain ⟨x, hx⟩ := h 𝓕 hcl hfip harb
  refine ⟨x, le_nhds_of_cauchy_adhp hf (clusterPt_iff_forall_mem_closure.2 fun A hA => ?_)⟩
  exact Set.mem_sInter.1 hx (closure A) ((h𝓕 _).2 ⟨A, hA, rfl⟩)

/-- Auxiliary: the bridge `isUniformlyContinuous_iff` of S8_1, for domain and codomain in arbitrary universes. -/
private theorem isUniformlyContinuous_iff_of_univ {X : Type*} {Y : Type*} {U : Set (Set (X × X))}
    {V : Set (Set (Y × Y))} (hU : IsUniformity U) (hV : IsUniformity V) {f : X → Y} :
    IsUniformlyContinuous U V f ↔ @UniformContinuous X Y hU.uniformSpace hV.uniformSpace f := by
  rw [@uniformContinuous_def X Y hU.uniformSpace hV.uniformSpace, hU.uniformity_eq, hV.uniformity_eq]
  constructor
  · intro h r hr
    obtain ⟨W, hW, hWr⟩ := (hV.mem_filter_iff).1 hr
    obtain ⟨W', hW', hW'f⟩ := h W hW
    exact Filter.mem_of_superset ((hU.mem_filter_iff).2 ⟨W', hW', subset_rfl⟩)
      fun p hp => hWr (hW'f p.1 p.2 hp)
  · intro h W hW
    obtain ⟨W', hW', hW'f⟩ := (hU.mem_filter_iff).1 (h W ((hV.mem_filter_iff).2 ⟨W, hW, subset_rfl⟩))
    exact ⟨W', hW', fun x x' hx => hW'f hx⟩

/-- Engelking 8.3.10. Let `(X, 𝒰)` be a uniform space, `(Y, 𝒱)` a complete uniform space, and `A` a subset of `X`
that is dense in the topology induced by `𝒰`. Then every uniformly continuous map `f` of the subspace `(A, 𝒰_A)`
into `(Y, 𝒱)` extends to a uniformly continuous map `F` of `(X, 𝒰)` into `(Y, 𝒱)`. -/
theorem exists_isUniformlyContinuous_extension_of_isUniformDense {X : Type u} {Y : Type v}
    (U : Set (Set (X × X))) (V : Set (Set (Y × Y))) (hU : IsUniformity U) (hV : IsUniformity V)
    (hY : IsCompleteUniform V) (A : Set X) (hA : IsUniformDense U A) (f : A → Y)
    (hf : IsUniformlyContinuous (subspaceUniformity U A) V f) :
    ∃ F : X → Y, IsUniformlyContinuous U V F ∧ ∀ a : A, F a = f a := by
  let SX : UniformSpace X := hU.uniformSpace
  let SY : UniformSpace Y := hV.uniformSpace
  have hcs : CompleteSpace Y :=
    completeSpace_of_isCompleteUniform_I8_3_10 hV hV.uniformity_eq (fun F => isUniformClosed_iff_isClosed hV) hY
  have : T0Space Y := @T1Space.t0Space Y _ (topOfUniformity_t1 V hV)
  have hdense : Dense A := (isUniformDense_iff_dense hU).1 hA
  have hfU : UniformContinuous f := by
    have h1 : @UniformContinuous A Y (isUniformity_subspaceUniformity hU A).uniformSpace SY f :=
      (isUniformlyContinuous_iff_of_univ (isUniformity_subspaceUniformity hU A) hV).1 hf
    have hUA := uniformity_subspaceUniformity_eq hU A
    unfold UniformContinuous at h1 ⊢
    rw [hUA]
    exact h1
  refine ⟨hdense.extend f, (isUniformlyContinuous_iff_of_univ hU hV).2 (hdense.uniformContinuous_extend hfU),
    fun a => hdense.extend_of_ind hfU a⟩

end Engelking

end I8_3_10

section I8_3_11

open Set Topology
namespace Engelking

universe u v

/-- Auxiliary: the bridge `isUniformlyContinuous_iff` of S8_1, for domain and codomain in arbitrary universes. -/
private theorem isUniformlyContinuous_iff_univ {X : Type*} {Y : Type*} {U : Set (Set (X × X))}
    {V : Set (Set (Y × Y))} (hU : IsUniformity U) (hV : IsUniformity V) {f : X → Y} :
    IsUniformlyContinuous U V f ↔ @UniformContinuous X Y hU.uniformSpace hV.uniformSpace f := by
  rw [@uniformContinuous_def X Y hU.uniformSpace hV.uniformSpace, hU.uniformity_eq, hV.uniformity_eq]
  constructor
  · intro h r hr
    obtain ⟨W, hW, hWr⟩ := (hV.mem_filter_iff).1 hr
    obtain ⟨W', hW', hW'f⟩ := h W hW
    exact Filter.mem_of_superset ((hU.mem_filter_iff).2 ⟨W', hW', subset_rfl⟩)
      fun p hp => hWr (hW'f p.1 p.2 hp)
  · intro h W hW
    obtain ⟨W', hW', hW'f⟩ := (hU.mem_filter_iff).1 (h W ((hV.mem_filter_iff).2 ⟨W, hW, subset_rfl⟩))
    exact ⟨W', hW', fun x x' hx => hW'f hx⟩

/-- Engelking 8.3.11. If `(X, 𝒰)` and `(Y, 𝒱)` are complete uniform spaces, `A` is dense in `X` and `B` is dense
in `Y` (both with respect to the topologies induced by the uniformities), then every uniform isomorphism of the
subspace `(A, 𝒰_A)` onto `(B, 𝒱_B)` extends to a uniform isomorphism of `(X, 𝒰)` onto `(Y, 𝒱)`. -/
theorem exists_uniformIsomorphism_extension_of_dense_complete {X : Type u} {Y : Type v}
    (U : Set (Set (X × X))) (V : Set (Set (Y × Y))) (hU : IsUniformity U) (hV : IsUniformity V)
    (hXc : IsCompleteUniform U) (hYc : IsCompleteUniform V)
    (A : Set X) (B : Set Y) (hA : IsUniformDense U A) (hB : IsUniformDense V B)
    (f : A → B) (hf : IsUniformIsomorphism (subspaceUniformity U A) (subspaceUniformity V B) f) :
    ∃ F : X → Y, IsUniformIsomorphism U V F ∧ ∀ a : A, F a = (f a : Y) := by
  obtain ⟨g, hgl, hgr, hf1, hf2⟩ := hf
  -- Extend `f` and its inverse `g` to uniformly continuous maps of `X` and `Y` (Engelking 8.3.10).
  obtain ⟨F, hFc, hFa⟩ := exists_isUniformlyContinuous_extension_of_isUniformDense U V hU hV hYc A hA
    (fun a => (f a : Y)) (IsUniformlyContinuous.comp hf1 (isUniformlyContinuous_subspaceVal B))
  obtain ⟨G, hGc, hGb⟩ := exists_isUniformlyContinuous_extension_of_isUniformDense V U hV hU hXc B hB
    (fun b => (g b : X)) (IsUniformlyContinuous.comp hf2 (isUniformlyContinuous_subspaceVal A))
  let SX : UniformSpace X := hU.uniformSpace
  let SY : UniformSpace Y := hV.uniformSpace
  have hFcont : Continuous F := ((isUniformlyContinuous_iff_univ hU hV).1 hFc).continuous
  have hGcont : Continuous G := ((isUniformlyContinuous_iff_univ hV hU).1 hGc).continuous
  -- The topologies induced by uniformities are Hausdorff (they are `T₁`, and uniform spaces are regular).
  have hT2X : T2Space X := by
    have : T0Space X := @T1Space.t0Space X _ (topOfUniformity_t1 U hU)
    exact inferInstance
  have hT2Y : T2Space Y := by
    have : T0Space Y := @T1Space.t0Space Y _ (topOfUniformity_t1 V hV)
    exact inferInstance
  have hAd : Dense A := (isUniformDense_iff_dense hU).1 hA
  have hBd : Dense B := (isUniformDense_iff_dense hV).1 hB
  -- `G ∘ F` is the identity on `A`, hence everywhere: the agreement set is closed (Engelking 1.5.4)
  -- and contains the dense set `A`.
  have hGF : ∀ x : X, G (F x) = x := by
    have hcl := Engelking.isClosed_eq_set_of_continuous_of_t2Space (hGcont.comp hFcont) (continuous_id)
    have hsub : A ⊆ {x : X | (G ∘ F) x = id x} := by
      intro x hx
      let a : A := ⟨x, hx⟩
      have h1 : F x = (f a : Y) := hFa a
      have h2 : G (f a : Y) = ((g (f a) : A) : X) := hGb (f a)
      have h3 : g (f a) = a := hgl a
      show G (F x) = x
      calc G (F x) = G (f a : Y) := congrArg G h1
        _ = ((g (f a) : A) : X) := h2
        _ = x := congrArg Subtype.val h3
    have h := closure_minimal hsub hcl
    rw [hAd.closure_eq] at h
    intro x
    exact h (mem_univ x)
  -- `F ∘ G` is the identity on `B`, hence everywhere.
  have hFG : ∀ y : Y, F (G y) = y := by
    have hcl := Engelking.isClosed_eq_set_of_continuous_of_t2Space (hFcont.comp hGcont) (continuous_id)
    have hsub : B ⊆ {y : Y | (F ∘ G) y = id y} := by
      intro y hy
      let b : B := ⟨y, hy⟩
      have h1 : G y = ((g b : A) : X) := hGb b
      have h2 : F ((g b : A) : X) = (f (g b) : Y) := hFa (g b)
      have h3 : f (g b) = b := hgr b
      show F (G y) = y
      calc F (G y) = F ((g b : A) : X) := congrArg F h1
        _ = (f (g b) : Y) := h2
        _ = y := congrArg Subtype.val h3
    have h := closure_minimal hsub hcl
    rw [hBd.closure_eq] at h
    intro y
    exact h (mem_univ y)
  exact ⟨F, ⟨G, hGF, hFG, hFc, hGc⟩, fun a => hFa a⟩

end Engelking

end I8_3_11

section I8_3_6

open Set Topology
namespace Engelking

universe u

section Helpers

/-- Bridge (auxiliary): for a uniform space `X` whose uniformity is generated by `U`, Engelking's completeness
(closed families with the finite intersection property and arbitrarily small members have non-empty intersection)
is equivalent to Mathlib's `CompleteSpace`. -/
private theorem completeUniform_iff_aux_I8_3_6 {X : Type u} [UniformSpace X] {U : Set (Set (X × X))}
    (hU : IsUniformity U) (hUe : uniformity X = hU.filterBasis.filter)
    (hTop : ∀ F : Set X, IsUniformClosed U F ↔ IsClosed F) :
    IsCompleteUniform U ↔ CompleteSpace X := by
  have hmemU : ∀ V ∈ U, V ∈ uniformity X := fun V hV => by
    rw [hUe]; exact (hU.mem_filter_iff).2 ⟨V, hV, subset_rfl⟩
  have hsmall : ∀ s ∈ uniformity X, ∃ V ∈ U, V ⊆ s := fun s hs => by
    rw [hUe] at hs; exact (hU.mem_filter_iff).1 hs
  constructor
  · intro h
    unfold IsCompleteUniform at h
    constructor
    intro f hf
    obtain ⟨hne, hcau⟩ := cauchy_iff.1 hf
    have := hne
    obtain ⟨𝓕, h𝓕⟩ : ∃ 𝓕 : Set (Set X), ∀ F, F ∈ 𝓕 ↔ ∃ A ∈ f, F = closure A :=
      ⟨{F | ∃ A ∈ f, F = closure A}, fun F => Iff.rfl⟩
    have hcl : ∀ F ∈ 𝓕, IsUniformClosed U F := by
      intro F hF
      obtain ⟨A, -, rfl⟩ := (h𝓕 F).1 hF
      exact (hTop _).2 isClosed_closure
    have hfip : FiniteIntersectionPropertySet 𝓕 := by
      unfold FiniteIntersectionPropertySet FiniteIntersectionProperty
      have hex : ∀ i : 𝓕, ∃ A, A ∈ f ∧ (i : Set X) = closure A := fun i => by
        obtain ⟨A, hA, hi⟩ := (h𝓕 _).1 i.2
        exact ⟨A, hA, hi⟩
      choose g hgf hgi using hex
      refine ⟨⟨⟨closure univ, (h𝓕 _).2 ⟨univ, Filter.univ_mem, rfl⟩⟩⟩, fun T _ => ?_⟩
      have hB : (⋂ i ∈ T, g i) ∈ f := (Filter.biInter_finset_mem T).2 fun i _ => hgf i
      obtain ⟨x, hx⟩ := Filter.nonempty_of_mem hB
      refine ⟨x, ?_⟩
      simp only [Set.mem_iInter₂] at hx ⊢
      intro i hi
      rw [hgi i]
      exact subset_closure (hx i hi)
    have harb : ContainsArbitrarilySmallSets U 𝓕 := by
      intro V hV
      obtain ⟨W, ⟨hWu, hWc⟩, hWV⟩ := uniformity_hasBasis_closed.mem_iff.1 (hmemU V hV)
      obtain ⟨t, ht, htW⟩ := hcau W hWu
      refine ⟨closure t, (h𝓕 _).2 ⟨t, ht, rfl⟩, ?_⟩
      show closure t ×ˢ closure t ⊆ V
      calc closure t ×ˢ closure t = closure (t ×ˢ t) := closure_prod_eq.symm
        _ ⊆ W := closure_minimal htW hWc
        _ ⊆ V := hWV
    obtain ⟨x, hx⟩ := h 𝓕 hcl hfip harb
    refine ⟨x, le_nhds_of_cauchy_adhp hf (clusterPt_iff_forall_mem_closure.2 fun A hA => ?_)⟩
    exact Set.mem_sInter.1 hx (closure A) ((h𝓕 _).2 ⟨A, hA, rfl⟩)
  · intro hc
    unfold IsCompleteUniform
    intro 𝓕 hcl hfip harb
    classical
    unfold FiniteIntersectionPropertySet FiniteIntersectionProperty at hfip
    obtain ⟨⟨F0⟩, hT⟩ := hfip
    obtain ⟨x0, -⟩ := hT {F0} (Finset.singleton_nonempty F0)
    have : Nonempty X := ⟨x0⟩
    have hfin : ∀ t : Set (Set X), t ⊆ 𝓕 → t.Finite → (⋂₀ t).Nonempty := by
      intro t hts htf
      rcases t.eq_empty_or_nonempty with rfl | htne
      · simp
      · obtain ⟨A0, hA0⟩ := htne
        have hS : (htf.toFinset.subtype (· ∈ 𝓕)).Nonempty :=
          ⟨⟨A0, hts hA0⟩, Finset.mem_subtype.2 (htf.mem_toFinset.2 hA0)⟩
        obtain ⟨x, hx⟩ := hT _ hS
        simp only [Set.mem_iInter₂] at hx
        exact ⟨x, Set.mem_sInter.2 fun A hA => hx ⟨A, hts hA⟩ (Finset.mem_subtype.2 (htf.mem_toFinset.2 hA))⟩
    have : (Filter.generate 𝓕).NeBot := Filter.generate_neBot_iff.2 hfin
    have hcauchy : Cauchy (Filter.generate 𝓕) := by
      refine cauchy_iff.2 ⟨inferInstance, fun s hs => ?_⟩
      obtain ⟨V, hV, hVs⟩ := hsmall s hs
      obtain ⟨F, hF, hFV⟩ := harb V hV
      exact ⟨F, Filter.mem_generate_of_mem hF, (show F ×ˢ F ⊆ V from hFV).trans hVs⟩
    obtain ⟨x, hx⟩ := CompleteSpace.complete hcauchy
    have htend : Filter.Tendsto (id : X → X) (Filter.generate 𝓕) (𝓝 x) := by
      rw [Filter.Tendsto, Filter.map_id]; exact hx
    refine ⟨x, Set.mem_sInter.2 fun F hF => ?_⟩
    exact IsClosed.mem_of_tendsto ((hTop F).1 (hcl F hF)) htend
      (Filter.eventually_mem_set.2 (Filter.mem_generate_of_mem hF))

/-- Engelking completeness of `(X, 𝒰)` is Mathlib's `CompleteSpace` for `hU.uniformSpace`. -/
private theorem completeUniform_iff_completeSpace' {X : Type u} {U : Set (Set (X × X))} (hU : IsUniformity U) :
    IsCompleteUniform U ↔ @CompleteSpace X hU.uniformSpace :=
  @completeUniform_iff_aux_I8_3_6 X hU.uniformSpace U hU hU.uniformity_eq (fun _ => isUniformClosed_iff_isClosed hU)

/-- The Mathlib uniform structure on `M` (subtype of `(X, 𝒰)`) agrees with the one built from `𝒰_M`. -/
private theorem subtype_uniformSpace_eq' {X : Type u} {U : Set (Set (X × X))} (hU : IsUniformity U) (M : Set X) :
    @instUniformSpaceSubtype X (fun x => x ∈ M) hU.uniformSpace =
      (isUniformity_subspaceUniformity hU M).uniformSpace :=
  UniformSpace.ext ((uniformity_subspaceUniformity_eq hU M).trans
    (isUniformity_subspaceUniformity hU M).uniformity_eq.symm)

/-- Completeness of the subspace `(M, 𝒰_M)` is Mathlib's `CompleteSpace` for the subtype uniform structure. -/
private theorem isCompleteUniform_subspace_iff' {X : Type u} {U : Set (Set (X × X))} (hU : IsUniformity U)
    (M : Set X) :
    IsCompleteUniform (subspaceUniformity U M) ↔
      @CompleteSpace ↥M (@instUniformSpaceSubtype X (fun x => x ∈ M) hU.uniformSpace) := by
  have hsub := isUniformity_subspaceUniformity hU M
  have hEq := subtype_uniformSpace_eq' hU M
  exact @completeUniform_iff_aux_I8_3_6 ↥M (@instUniformSpaceSubtype X (fun x => x ∈ M) hU.uniformSpace)
    (subspaceUniformity U M) hsub (uniformity_subspaceUniformity_eq hU M) (fun F => by
      rw [isUniformClosed_iff_isClosed hsub, hEq])

end Helpers

/-- Engelking 8.3.6. If a uniform space `(X, 𝒰)` is complete, then every subset `M` of `X` that is closed in the
topology induced by `𝒰` gives a complete uniform space `(M, 𝒰_M)`. -/
theorem isCompleteUniform_subspaceUniformity_of_isUniformClosed {X : Type u} {U : Set (Set (X × X))}
    (hU : IsUniformity U) (hcomplete : IsCompleteUniform U) (M : Set X) (hM : IsUniformClosed U M) :
    IsCompleteUniform (subspaceUniformity U M) := by
  let : UniformSpace X := hU.uniformSpace
  have hcX : CompleteSpace X := (completeUniform_iff_completeSpace' hU).1 hcomplete
  have hMc : IsClosed M := (isUniformClosed_iff_isClosed hU).1 hM
  have hMcomp : CompleteSpace ↥M := inferInstance
  exact (isCompleteUniform_subspace_iff' hU M).2 hMcomp

/-- Engelking 8.3.6. Let `(X, 𝒰)` be any uniform space and `M ⊆ X`. If the subspace `(M, 𝒰_M)` is complete, then
`M` is closed in the topology induced by `𝒰`. -/
theorem isUniformClosed_of_isCompleteUniform_subspaceUniformity {X : Type u} {U : Set (Set (X × X))}
    (hU : IsUniformity U) (M : Set X) (hcomplete : IsCompleteUniform (subspaceUniformity U M)) :
    IsUniformClosed U M := by
  let : UniformSpace X := hU.uniformSpace
  have : T0Space X := @T1Space.t0Space X (topOfUniformity U hU) (topOfUniformity_t1 U hU)
  have hcompM : CompleteSpace ↥M := (isCompleteUniform_subspace_iff' hU M).1 hcomplete
  have hIC : IsComplete M := completeSpace_coe_iff_isComplete.1 hcompM
  have hcl : IsClosed M := hIC.isClosed
  exact (isUniformClosed_iff_isClosed hU).2 hcl

end Engelking

end I8_3_6

section I8_3_5

open Set Topology
namespace Engelking

universe u

/-- Auxiliary: the entourage `{(x,y) : ρ(x,y) < 1/2^i}` with `i ≥ 1` belongs to the uniformity of the metric `ρ`. -/
private theorem pseudoEntourage_mem_metricUniformity {X : Type u} {ρ : X → X → ℝ} (hρ : IsMetric ρ)
    (i : ℕ) (hi : 1 ≤ i) : pseudoEntourage ρ i ∈ metricUniformity ρ := by
  obtain ⟨⟨h0, _, hsymm, _⟩, _⟩ := hρ
  have hdiag : IsDiagEntourage (pseudoEntourage ρ i) := by
    refine ⟨fun p hp => ?_, ?_⟩
    · have hp' : p.1 = p.2 := hp
      show ρ p.1 p.2 < 1 / (2 : ℝ) ^ i
      rw [hp', h0]
      positivity
    · ext p
      show ρ p.2 p.1 < _ ↔ ρ p.1 p.2 < _
      rw [hsymm p.2 p.1]
  exact ⟨hdiag, ρ, Set.mem_singleton ρ, i, hi, hdiag, subset_rfl⟩

/-- Auxiliary: if the diameter of `A` is below `ofReal r` (with `r > 0`), then `ρ x y < r` for `x, y ∈ A`. -/
private theorem pointwise_of_diam_lt {X : Type u} (ρ : X → X → ℝ) (A : Set X) {r : ℝ} (hr : 0 < r)
    (h : diam ρ A < ENNReal.ofReal r) {x y : X} (hx : x ∈ A) (hy : y ∈ A) : ρ x y < r := by
  have h1 : ENNReal.ofReal (ρ x y) ≤ diam ρ A :=
    (le_iSup₂ (f := fun b (_ : b ∈ A) => ENNReal.ofReal (ρ x b)) y hy).trans
      (le_iSup₂ (f := fun a (_ : a ∈ A) => ⨆ b ∈ A, ENNReal.ofReal (ρ a b)) x hx)
  exact (ENNReal.ofReal_lt_ofReal_iff hr).1 (lt_of_le_of_lt h1 h)

/-- Auxiliary: a pointwise bound `ρ x y ≤ r` on `A` gives the diameter bound `diam ρ A ≤ ofReal r`. -/
private theorem diam_le_of_pointwise {X : Type u} (ρ : X → X → ℝ) (A : Set X) {r : ℝ}
    (h : ∀ x ∈ A, ∀ y ∈ A, ρ x y ≤ r) : diam ρ A ≤ ENNReal.ofReal r :=
  iSup₂_le fun x hx => iSup₂_le fun y hy => ENNReal.ofReal_le_ofReal (h x hx y hy)

/-- Engelking 8.3.5. If the uniformity `𝒰` on `X` is the uniformity induced by a metric `ρ`, then the
uniform space `(X, 𝒰)` is complete if and only if the metric space `(X, ρ)` is complete. -/
theorem isCompleteUniform_iff_isCompleteMetric_of_metricUniformity {X : Type u}
    (U : Set (Set (X × X))) (ρ : X → X → ℝ) (hρ : IsMetric ρ) (hUρ : metricUniformity ρ = U) :
    IsCompleteUniform U ↔ IsCompleteMetric ρ := by
  subst hUρ
  -- Closed sets of the uniformity are exactly the closed sets of the metric topology.
  have hclosed : ∀ F : Set X,
      IsUniformClosed (metricUniformity ρ) F ↔ @IsClosed X (metricTopology ρ) F := by
    intro F
    rw [← @isOpen_compl_iff X F (metricTopology ρ)]
    exact (inducedBy_metricUniformity_metricTopology ρ hρ Fᶜ).symm
  rw [isCompleteMetric_iff_nonempty_iInter_of_fip_of_small_diam.{u, u} ρ hρ]
  constructor
  · classical
    intro hcU S F hclF hfip hsmall
    have hmem : ∀ A ∈ Set.range F, IsUniformClosed (metricUniformity ρ) A := by
      rintro A ⟨s, rfl⟩
      exact (hclosed (F s)).2 (hclF s)
    have hfip' : FiniteIntersectionPropertySet (Set.range F) := by
      obtain ⟨⟨s₀⟩, hT⟩ := hfip
      refine ⟨⟨⟨F s₀, s₀, rfl⟩⟩, fun T hT' => ?_⟩
      let g : Set.range F → S := fun A => Classical.choose A.2
      have hg : ∀ A : Set.range F, F (g A) = A.1 := fun A => Classical.choose_spec A.2
      obtain ⟨x, hx⟩ := hT (T.image g) (hT'.image g)
      refine ⟨x, Set.mem_iInter₂.2 fun A hA => ?_⟩
      have hxA := Set.mem_iInter₂.1 hx (g A) (Finset.mem_image_of_mem g hA)
      show x ∈ A.1
      rw [← hg A]
      exact hxA
    have hsm : ContainsArbitrarilySmallSets (metricUniformity ρ) (Set.range F) := by
      intro V hV
      obtain ⟨_, ρ', hρ', i, hi, _, hsub⟩ := hV
      rw [Set.mem_singleton_iff.1 hρ'] at hsub
      obtain ⟨s, hs⟩ := hsmall (1 / (2 : ℝ) ^ i) (by positivity)
      refine ⟨F s, ⟨s, rfl⟩, fun p hp => hsub ?_⟩
      exact show ρ p.1 p.2 < 1 / (2 : ℝ) ^ i from
        pointwise_of_diam_lt ρ (F s) (by positivity) hs (Set.mem_prod.1 hp).1 (Set.mem_prod.1 hp).2
    obtain ⟨x, hx⟩ := hcU (Set.range F) hmem hfip' hsm
    rw [Set.sInter_range] at hx
    exact ⟨x, hx⟩
  · intro hcM 𝓕 h𝓕cl hfip hsm
    have hsmall : ∀ ε : ℝ, 0 < ε → ∃ s : 𝓕, diam ρ (s.1) < ENNReal.ofReal ε := by
      intro ε hε
      obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one hε (by norm_num : (1 / 2 : ℝ) < 1)
      rw [one_div_pow] at hn
      have key : 1 / (2 : ℝ) ^ (n + 1) ≤ 1 / (2 : ℝ) ^ n :=
        one_div_le_one_div_of_le (by positivity) (pow_le_pow_right₀ (by norm_num) (by omega))
      obtain ⟨G, hG, hGV⟩ :=
        hsm (pseudoEntourage ρ (n + 1)) (pseudoEntourage_mem_metricUniformity hρ (n + 1) (by omega))
      refine ⟨⟨G, hG⟩, ?_⟩
      have hdiam : diam ρ G ≤ ENNReal.ofReal (1 / (2 : ℝ) ^ (n + 1)) :=
        diam_le_of_pointwise ρ G fun x hx y hy =>
          (show ρ x y < 1 / (2 : ℝ) ^ (n + 1) from hGV (Set.mk_mem_prod hx hy)).le
      exact lt_of_le_of_lt hdiam ((ENNReal.ofReal_lt_ofReal_iff hε).2 (by linarith))
    obtain ⟨x, hx⟩ := hcM 𝓕 (fun s => s.1) (fun s => (hclosed s.1).1 (h𝓕cl s.1 s.2)) hfip hsmall
    exact ⟨x, fun A hA => Set.mem_iInter.1 hx ⟨A, hA⟩⟩

end Engelking

end I8_3_5

section I8_3_7

open Set Topology
namespace Engelking

universe u

/-- Auxiliary: for a metric `ρ`, the set `{(x,y) : ρ(x,y) < 1/2^i}` is an entourage of the diagonal. -/
private theorem isDiagEntourage_pseudo_aux {X : Type u} {ρ : X → X → ℝ} (hρ : IsMetric ρ) (i : ℕ) :
    IsDiagEntourage (pseudoEntourage ρ i) := by
  obtain ⟨⟨h0, _, hsymm, _⟩, _⟩ := hρ
  refine ⟨fun p hp => ?_, ?_⟩
  · have hp' : p.1 = p.2 := hp
    show ρ p.1 p.2 < 1 / (2 : ℝ) ^ i
    rw [hp', h0]
    positivity
  · ext p
    show ρ p.2 p.1 < _ ↔ ρ p.1 p.2 < _
    rw [hsymm p.2 p.1]

/-- Auxiliary: a diagonal entourage `V` containing `{ρ < 1/2^i}` with `i ≥ 1` lies in `metricUniformity ρ`. -/
private theorem mem_metricUniformity_of_sub {X : Type u} {ρ : X → X → ℝ} (hρ : IsMetric ρ)
    {V : Set (X × X)} (hV : IsDiagEntourage V) {i : ℕ} (hi : 1 ≤ i)
    (hsub : pseudoEntourage ρ i ⊆ V) : V ∈ metricUniformity ρ :=
  ⟨hV, ρ, Set.mem_singleton ρ, i, hi, isDiagEntourage_pseudo_aux hρ i, hsub⟩

/-- Auxiliary: `{ρ < 1/2^i}` belongs to the metric uniformity for `i ≥ 1`. -/
private theorem pseudoEntourage_mem_aux {X : Type u} {ρ : X → X → ℝ} (hρ : IsMetric ρ)
    {i : ℕ} (hi : 1 ≤ i) : pseudoEntourage ρ i ∈ metricUniformity ρ :=
  mem_metricUniformity_of_sub hρ (isDiagEntourage_pseudo_aux hρ i) hi subset_rfl

/-- Auxiliary: members of the metric uniformity contain some `{ρ < 1/2^i}` with `i ≥ 1`. -/
private theorem exists_sub_of_mem_metricUniformity {X : Type u} {ρ : X → X → ℝ} {V : Set (X × X)}
    (hV : V ∈ metricUniformity ρ) : ∃ i : ℕ, 1 ≤ i ∧ pseudoEntourage ρ i ⊆ V := by
  obtain ⟨_, ρ', hρ', i, hi, _, hsub⟩ := hV
  rw [Set.mem_singleton_iff.1 hρ'] at hsub
  exact ⟨i, hi, hsub⟩

/-- Auxiliary: members of the metric uniformity are entourages of the diagonal. -/
private theorem isDiag_of_mem_metricUniformity {X : Type u} {ρ : X → X → ℝ} {V : Set (X × X)}
    (hV : V ∈ metricUniformity ρ) : IsDiagEntourage V := by
  obtain ⟨hd, _⟩ := hV
  exact hd

/-- Auxiliary: the sets `{ρ < 1/2^j}` decrease as `j` grows. -/
private theorem pseudoEntourage_anti_I8_3_7 {X : Type u} (ρ : X → X → ℝ) {i j : ℕ} (hij : i ≤ j) :
    pseudoEntourage ρ j ⊆ pseudoEntourage ρ i := by
  intro p hp
  have hp' : ρ p.1 p.2 < 1 / (2 : ℝ) ^ j := hp
  have hle : 1 / (2 : ℝ) ^ j ≤ 1 / (2 : ℝ) ^ i :=
    one_div_le_one_div_of_le (by positivity) (pow_le_pow_right₀ (by norm_num) hij)
  exact lt_of_lt_of_le hp' hle

/-- Auxiliary: for a metric `ρ`, `metricUniformity ρ` is a uniformity. -/
private theorem isUniformity_metricUniformity_aux {X : Type u} {ρ : X → X → ℝ} (hρ : IsMetric ρ) :
    IsUniformity (metricUniformity ρ) where
  nonempty := ⟨pseudoEntourage ρ 1, pseudoEntourage_mem_aux hρ le_rfl⟩
  diag := fun V hV => isDiag_of_mem_metricUniformity hV
  up := fun V hV W hW hVW => by
    obtain ⟨i, hi, hsub⟩ := exists_sub_of_mem_metricUniformity hV
    exact mem_metricUniformity_of_sub hρ hW hi (hsub.trans hVW)
  inter := fun V₁ h₁ V₂ h₂ => by
    obtain ⟨i₁, hi₁, hs₁⟩ := exists_sub_of_mem_metricUniformity h₁
    obtain ⟨i₂, _, hs₂⟩ := exists_sub_of_mem_metricUniformity h₂
    exact mem_metricUniformity_of_sub hρ
      ((isDiag_of_mem_metricUniformity h₁).inter (isDiag_of_mem_metricUniformity h₂))
      (le_trans hi₁ (le_max_left _ _))
      (subset_inter ((pseudoEntourage_anti_I8_3_7 ρ (le_max_left i₁ i₂)).trans hs₁)
        ((pseudoEntourage_anti_I8_3_7 ρ (le_max_right i₁ i₂)).trans hs₂))
  comp := fun V hV => by
    obtain ⟨i, hi, hsub⟩ := exists_sub_of_mem_metricUniformity hV
    refine ⟨pseudoEntourage ρ (i + 1), pseudoEntourage_mem_aux hρ (by omega), ?_⟩
    intro p hp
    obtain ⟨y, h1, h2⟩ := hp
    have h1' : ρ p.1 y < 1 / (2 : ℝ) ^ (i + 1) := h1
    have h2' : ρ y p.2 < 1 / (2 : ℝ) ^ (i + 1) := h2
    have htri := hρ.1.2.2.2 p.1 y p.2
    have e : 1 / (2 : ℝ) ^ i = 1 / (2 : ℝ) ^ (i + 1) + 1 / (2 : ℝ) ^ (i + 1) := by
      rw [pow_succ]; ring
    exact hsub (show ρ p.1 p.2 < 1 / (2 : ℝ) ^ i by rw [e]; linarith)
  sInter_eq := by
    apply Set.Subset.antisymm
    · intro p hp
      by_contra hne
      have hne' : p.1 ≠ p.2 := fun h => hne (show p ∈ SetRel.id from h)
      have hpos : 0 < ρ p.1 p.2 :=
        lt_of_le_of_ne (hρ.1.2.1 p.1 p.2) (fun h => hne' (hρ.2 p.1 p.2 h.symm))
      obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one hpos (by norm_num : (1 / 2 : ℝ) < 1)
      rw [one_div_pow] at hn
      have hp2 : p ∈ pseudoEntourage ρ (n + 1) :=
        Set.mem_sInter.1 hp _ (pseudoEntourage_mem_aux hρ (by omega : 1 ≤ n + 1))
      have h2 : ρ p.1 p.2 < 1 / (2 : ℝ) ^ (n + 1) := hp2
      have key : 1 / (2 : ℝ) ^ (n + 1) ≤ 1 / (2 : ℝ) ^ n :=
        one_div_le_one_div_of_le (by positivity) (pow_le_pow_right₀ (by norm_num) (by omega))
      linarith
    · intro p hp
      refine Set.mem_sInter.2 fun V hV => ?_
      have hd := isDiag_of_mem_metricUniformity hV
      exact hd.1 hp

/-- Auxiliary: the chosen preimage of a point of the range of `f`. -/
private noncomputable def chooseRep {X Y : Type*} (f : X → Y) (m : Set.range f) : X :=
  Classical.choose (Set.mem_range.1 m.2)

/-- Auxiliary: the chosen preimage maps to the point. -/
private theorem chooseRep_spec {X Y : Type*} (f : X → Y) (m : Set.range f) :
    f (chooseRep f m) = m.1 :=
  Classical.choose_spec (Set.mem_range.1 m.2)

/-- Engelking 8.3.7. Every metrizable uniform space is uniformly isomorphic to a subspace of some
complete metrizable uniform space. The completed space is taken in the same universe as the given one. -/
theorem exists_complete_metrizable_uniform_superspace {X : Type u}
    (U : Set (Set (X × X))) (hU : IsUniformity U) (hmet : IsMetrizableUniformity U) :
    ∃ (Y : Type u) (V : Set (Set (Y × Y))), IsUniformity V ∧ IsMetrizableUniformity V ∧
      IsCompleteUniform V ∧ ∃ M : Set Y, UniformlyIsomorphic U (subspaceUniformity V M) := by
  have _hU := hU
  obtain ⟨ρ, hρ, rfl⟩ := hmet
  obtain ⟨Z, σ, hσ, hcomplete, f, hf⟩ := exists_complete_metric_isometric_embedding ρ hρ
  refine ⟨Z, metricUniformity σ, isUniformity_metricUniformity_aux hσ, ⟨σ, hσ, rfl⟩,
    (isCompleteUniform_iff_isCompleteMetric_of_metricUniformity (metricUniformity σ) σ hσ rfl).2
      hcomplete, Set.range f, ?_⟩
  have hinj : Function.Injective f := by
    intro x y h
    apply hρ.2 x y
    rw [← hf x y, h, hσ.1.1]
  unfold UniformlyIsomorphic IsUniformIsomorphism
  refine ⟨fun x => ⟨f x, Set.mem_range_self x⟩, fun m => chooseRep f m, ?_, ?_, ?_, ?_⟩
  · intro x
    exact hinj (show f (chooseRep f ⟨f x, Set.mem_range_self x⟩) = f x from
      chooseRep_spec f ⟨f x, Set.mem_range_self x⟩)
  · intro m
    exact Subtype.ext (chooseRep_spec f m)
  · intro W hW
    obtain ⟨V₀, hV₀, rfl⟩ := hW
    obtain ⟨i, hi, hsub⟩ := exists_sub_of_mem_metricUniformity hV₀
    refine ⟨pseudoEntourage ρ i, pseudoEntourage_mem_aux hρ hi, fun x x' hx => ?_⟩
    have hx' : σ (f x) (f x') < 1 / (2 : ℝ) ^ i := by
      rw [hf x x']
      exact hx
    exact hsub (show (f x, f x') ∈ pseudoEntourage σ i from hx')
  · intro W hW
    obtain ⟨i, hi, hsub⟩ := exists_sub_of_mem_metricUniformity hW
    refine ⟨subspacePre (Set.range f) (pseudoEntourage σ i),
      ⟨pseudoEntourage σ i, pseudoEntourage_mem_aux hσ hi, rfl⟩, fun m m' hm => ?_⟩
    have hm' : σ m.1 m'.1 < 1 / (2 : ℝ) ^ i := hm
    have key : ρ (chooseRep f m) (chooseRep f m') < 1 / (2 : ℝ) ^ i := by
      rw [← hf, chooseRep_spec f m, chooseRep_spec f m']
      exact hm'
    exact hsub (show (chooseRep f m, chooseRep f m') ∈ pseudoEntourage ρ i from key)

end Engelking

end I8_3_7

section I8_3_9

open Set Topology
namespace Engelking

universe u

/-- Bridge (auxiliary): for a uniform space `X` whose uniformity is generated by `U`, Engelking's completeness
(closed families with the finite intersection property and arbitrarily small members have non-empty intersection)
is equivalent to Mathlib's `CompleteSpace`. -/
private theorem completeUniform_iff_aux_I8_3_9 {X : Type u} [UniformSpace X] {U : Set (Set (X × X))}
    (hU : IsUniformity U) (hUe : uniformity X = hU.filterBasis.filter)
    (hTop : ∀ F : Set X, IsUniformClosed U F ↔ IsClosed F) :
    IsCompleteUniform U ↔ CompleteSpace X := by
  have hmemU : ∀ V ∈ U, V ∈ uniformity X := fun V hV => by
    rw [hUe]; exact (hU.mem_filter_iff).2 ⟨V, hV, subset_rfl⟩
  have hsmall : ∀ s ∈ uniformity X, ∃ V ∈ U, V ⊆ s := fun s hs => by
    rw [hUe] at hs; exact (hU.mem_filter_iff).1 hs
  constructor
  · intro h
    unfold IsCompleteUniform at h
    constructor
    intro f hf
    obtain ⟨hne, hcau⟩ := cauchy_iff.1 hf
    have := hne
    obtain ⟨𝓕, h𝓕⟩ : ∃ 𝓕 : Set (Set X), ∀ F, F ∈ 𝓕 ↔ ∃ A ∈ f, F = closure A :=
      ⟨{F | ∃ A ∈ f, F = closure A}, fun F => Iff.rfl⟩
    have hcl : ∀ F ∈ 𝓕, IsUniformClosed U F := by
      intro F hF
      obtain ⟨A, -, rfl⟩ := (h𝓕 F).1 hF
      exact (hTop _).2 isClosed_closure
    have hfip : FiniteIntersectionPropertySet 𝓕 := by
      unfold FiniteIntersectionPropertySet FiniteIntersectionProperty
      have hex : ∀ i : 𝓕, ∃ A, A ∈ f ∧ (i : Set X) = closure A := fun i => by
        obtain ⟨A, hA, hi⟩ := (h𝓕 _).1 i.2
        exact ⟨A, hA, hi⟩
      choose g hgf hgi using hex
      refine ⟨⟨⟨closure univ, (h𝓕 _).2 ⟨univ, Filter.univ_mem, rfl⟩⟩⟩, fun T _ => ?_⟩
      have hB : (⋂ i ∈ T, g i) ∈ f := (Filter.biInter_finset_mem T).2 fun i _ => hgf i
      obtain ⟨x, hx⟩ := Filter.nonempty_of_mem hB
      refine ⟨x, ?_⟩
      simp only [Set.mem_iInter₂] at hx ⊢
      intro i hi
      rw [hgi i]
      exact subset_closure (hx i hi)
    have harb : ContainsArbitrarilySmallSets U 𝓕 := by
      intro V hV
      obtain ⟨W, ⟨hWu, hWc⟩, hWV⟩ := uniformity_hasBasis_closed.mem_iff.1 (hmemU V hV)
      obtain ⟨t, ht, htW⟩ := hcau W hWu
      refine ⟨closure t, (h𝓕 _).2 ⟨t, ht, rfl⟩, ?_⟩
      show closure t ×ˢ closure t ⊆ V
      calc closure t ×ˢ closure t = closure (t ×ˢ t) := closure_prod_eq.symm
        _ ⊆ W := closure_minimal htW hWc
        _ ⊆ V := hWV
    obtain ⟨x, hx⟩ := h 𝓕 hcl hfip harb
    refine ⟨x, le_nhds_of_cauchy_adhp hf (clusterPt_iff_forall_mem_closure.2 fun A hA => ?_)⟩
    exact Set.mem_sInter.1 hx (closure A) ((h𝓕 _).2 ⟨A, hA, rfl⟩)
  · intro hc
    unfold IsCompleteUniform
    intro 𝓕 hcl hfip harb
    classical
    unfold FiniteIntersectionPropertySet FiniteIntersectionProperty at hfip
    obtain ⟨⟨F0⟩, hT⟩ := hfip
    obtain ⟨x0, -⟩ := hT {F0} (Finset.singleton_nonempty F0)
    have : Nonempty X := ⟨x0⟩
    have hfin : ∀ t : Set (Set X), t ⊆ 𝓕 → t.Finite → (⋂₀ t).Nonempty := by
      intro t hts htf
      rcases t.eq_empty_or_nonempty with rfl | htne
      · simp
      · obtain ⟨A0, hA0⟩ := htne
        have hS : (htf.toFinset.subtype (· ∈ 𝓕)).Nonempty :=
          ⟨⟨A0, hts hA0⟩, Finset.mem_subtype.2 (htf.mem_toFinset.2 hA0)⟩
        obtain ⟨x, hx⟩ := hT _ hS
        simp only [Set.mem_iInter₂] at hx
        exact ⟨x, Set.mem_sInter.2 fun A hA => hx ⟨A, hts hA⟩ (Finset.mem_subtype.2 (htf.mem_toFinset.2 hA))⟩
    have : (Filter.generate 𝓕).NeBot := Filter.generate_neBot_iff.2 hfin
    have hcauchy : Cauchy (Filter.generate 𝓕) := by
      refine cauchy_iff.2 ⟨inferInstance, fun s hs => ?_⟩
      obtain ⟨V, hV, hVs⟩ := hsmall s hs
      obtain ⟨F, hF, hFV⟩ := harb V hV
      exact ⟨F, Filter.mem_generate_of_mem hF, (show F ×ˢ F ⊆ V from hFV).trans hVs⟩
    obtain ⟨x, hx⟩ := CompleteSpace.complete hcauchy
    have htend : Filter.Tendsto (id : X → X) (Filter.generate 𝓕) (𝓝 x) := by
      rw [Filter.Tendsto, Filter.map_id]; exact hx
    refine ⟨x, Set.mem_sInter.2 fun F hF => ?_⟩
    exact IsClosed.mem_of_tendsto ((hTop F).1 (hcl F hF)) htend
      (Filter.eventually_mem_set.2 (Filter.mem_generate_of_mem hF))

/-- Bridge (auxiliary): Engelking completeness of `(X, 𝒰)` is Mathlib's `CompleteSpace` for `hU.uniformSpace`. -/
private theorem completeUniform_iff_completeSpace {X : Type u} {U : Set (Set (X × X))} (hU : IsUniformity U) :
    IsCompleteUniform U ↔ @CompleteSpace X hU.uniformSpace :=
  @completeUniform_iff_aux_I8_3_9 X hU.uniformSpace U hU hU.uniformity_eq (fun _ => isUniformClosed_iff_isClosed hU)

/-- Auxiliary: if a product of uniform spaces is complete, so is each factor. The factor is embedded by
putting the point `x` in coordinate `s` and fixed points `y0 t` elsewhere; Cauchy filters are pushed forward. -/
private theorem completeSpace_of_pi {ι : Type u} {Z : ι → Type u} [∀ i, UniformSpace (Z i)]
    [CompleteSpace (∀ i, Z i)] (y0 : ∀ i, Z i) (s : ι) : CompleteSpace (Z s) := by
  classical
  constructor
  intro g hg
  have : Nonempty ι := ⟨s⟩
  have := hg.1
  obtain ⟨e, he⟩ : ∃ e : Z s → ∀ j, Z j, ∀ x, e x = Function.update y0 s x :=
    ⟨fun x => Function.update y0 s x, fun _ => rfl⟩
  have hid : (fun z : ∀ j, Z j => z s) ∘ e = id := by
    funext x; simp [he]
  have hl : Cauchy (Filter.map e g) := by
    rw [cauchy_pi_iff]
    intro i
    by_cases h : i = s
    · rw [h, Filter.map_map, hid, Filter.map_id]
      exact hg
    · have hc : (fun z : ∀ j, Z j => z i) ∘ e = fun _ => y0 i := by
        funext x; simp [he, Function.update_of_ne h]
      rw [Filter.map_map, hc, Filter.map_const]
      exact cauchy_pure
  obtain ⟨x, hx⟩ := CompleteSpace.complete hl
  refine ⟨x s, ?_⟩
  have h1 : Filter.Tendsto (fun z : ∀ j, Z j => z s) (𝓝 x) (𝓝 (x s)) :=
    (continuous_apply s).tendsto x
  have h2 : Filter.map (fun z : ∀ j, Z j => z s) (Filter.map e g) ≤ 𝓝 (x s) :=
    (Filter.map_mono (m := fun z : ∀ j, Z j => z s) hx).trans h1
  rw [Filter.map_map, hid, Filter.map_id] at h2
  exact h2

/-- Engelking 8.3.9. For a family of non-empty uniform spaces `(Z s, U s)`, `s : S`, the Cartesian product uniform
space `(∏ Z s, ∏ U s)` is complete if and only if every factor `(Z s, U s)` is complete. -/
theorem isCompleteUniform_productUniformity_iff {S : Type u} {Z : S → Type u}
    (U : ∀ s, Set (Set (Z s × Z s))) (hU : ∀ s, IsUniformity (U s)) (hne : ∀ s, Nonempty (Z s)) :
    IsCompleteUniform (productUniformity U) ↔ ∀ s, IsCompleteUniform (U s) := by
  have hP := isUniformity_productUniformity hU
  have hPS : hP.uniformSpace = @Pi.uniformSpace S Z (fun s => (hU s).uniformSpace) :=
    UniformSpace.ext (hP.uniformity_eq.trans (uniformity_productUniformity_eq hU).symm)
  rw [completeUniform_iff_completeSpace hP, hPS]
  constructor
  · intro h s
    rw [completeUniform_iff_completeSpace (hU s)]
    exact @completeSpace_of_pi S Z (fun s => (hU s).uniformSpace) h (fun s => (hne s).some) s
  · intro h
    have : ∀ s, @CompleteSpace (Z s) (hU s).uniformSpace := fun s =>
      (completeUniform_iff_completeSpace (hU s)).1 (h s)
    exact @Pi.complete S Z (fun s => (hU s).uniformSpace) this

end Engelking

end I8_3_9

section I8_3_13

open Set Topology
namespace Engelking

universe u

section Helpers

variable {X : Type u} [TopologicalSpace X]

/-- The given topology of `X` is the topology induced by any uniformity on `X` inducing it. -/
private lemma topology_eq_topOfUniformity {U : Set (Set (X × X))} (hU : IsUniformityOnSpace X U) :
    (inferInstance : TopologicalSpace X) = topOfUniformity U hU.1 := by
  refine TopologicalSpace.ext (funext fun G => propext ?_)
  exact (hU.2 G).trans (inducedBy_topOfUniformity hU.1 G).symm

/-- The uniform product topology of `U` is the product topology of `X × X`. -/
private lemma prod_topology_eq {U : Set (Set (X × X))} (hU : IsUniformityOnSpace X U) :
    uniformProductTopology U hU.1 = (inferInstance : TopologicalSpace (X × X)) := by
  unfold uniformProductTopology
  dsimp only
  rw [← topology_eq_topOfUniformity hU]

/-- Every member of `U` contains an entourage of the diagonal which is open in `X × X` (from 8.1.12). -/
private lemma exists_open_diag_subset {U : Set (Set (X × X))} (hU : IsUniformityOnSpace X U)
    {V : Set (X × X)} (hV : V ∈ U) :
    ∃ W ∈ U, IsDiagEntourage W ∧ IsOpen W ∧ W ⊆ V := by
  obtain ⟨W, ⟨hWU, hWopen⟩, hWV⟩ := (isBaseForUniformity_open_members U hU.1).2 V hV
  rw [prod_topology_eq hU] at hWopen
  exact ⟨W, hWU, hU.1.diag W hWU, hWopen, hWV⟩

/-- An entourage of the diagonal which is open in `X × X` belongs to `U` (compactness argument). -/
private lemma mem_of_open_diag {U : Set (Set (X × X))} (hU : IsUniformityOnSpace X U)
    (hX : IsCompactSpace X) {W : Set (X × X)} (hWd : IsDiagEntourage W) (hWo : IsOpen W) :
    W ∈ U := by
  classical
  have hXX : IsCompactSpace (X × X) := by
    have := hX.1
    have := hX.2
    exact ⟨inferInstance, inferInstance⟩
  have hcl := isBaseForUniformity_closed_members U hU.1
  rw [prod_topology_eq hU] at hcl
  have hsub : (⋂ s : {C : Set (X × X) // C ∈ U ∧ IsClosed C}, s.1) ⊆ W := by
    intro p hp
    have hp' : p ∈ ⋂₀ U := by
      refine mem_sInter.2 fun V hV => ?_
      obtain ⟨C, ⟨hCU, hCc⟩, hCV⟩ := hcl.2 V hV
      exact hCV (mem_iInter.1 hp ⟨C, hCU, hCc⟩)
    rw [hU.1.sInter_eq] at hp'
    exact hWd.1 hp'
  obtain ⟨T, hT⟩ := exists_finset_iInter_subset_of_compactSpace hWo hXX
    (fun s : {C : Set (X × X) // C ∈ U ∧ IsClosed C} => s.1) (fun s => s.2.2) hsub
  have key : ∀ T : Finset {C : Set (X × X) // C ∈ U ∧ IsClosed C}, ∃ V ∈ U, V ⊆ ⋂ s ∈ T, s.1 := by
    intro T
    induction T using Finset.induction_on with
    | empty =>
      obtain ⟨V0, hV0⟩ := hU.1.nonempty
      exact ⟨V0, hV0, by simp⟩
    | @insert a T _ ih =>
      obtain ⟨V, hV, hVsub⟩ := ih
      refine ⟨V ∩ a.1, hU.1.inter V hV a.1 a.2.1, fun p hp => ?_⟩
      rw [Finset.set_biInter_insert]
      exact ⟨hp.2, hVsub hp.1⟩
  obtain ⟨V, hV, hVsub⟩ := key T
  exact hU.1.up V hV W hWd (hVsub.trans hT)

/-- For a uniformity on `X` inducing its topology (`X` compact), the uniformity is the family of all
diagonal entourages containing an open diagonal entourage. -/
private lemma eq_generated_of_isCompactSpace {U : Set (Set (X × X))} (hU : IsUniformityOnSpace X U)
    (hX : IsCompactSpace X) :
    U = {V | IsDiagEntourage V ∧ ∃ W ∈ {W : Set (X × X) | IsDiagEntourage W ∧ IsOpen W}, W ⊆ V} := by
  ext V
  constructor
  · intro hV
    obtain ⟨W, hWU, hWd, hWo, hWV⟩ := exists_open_diag_subset hU hV
    exact ⟨hU.1.diag V hV, W, ⟨hWd, hWo⟩, hWV⟩
  · rintro ⟨hVd, W, ⟨hWd, hWo⟩, hWV⟩
    exact hU.1.up W (mem_of_open_diag hU hX hWd hWo) V hVd hWV

end Helpers

/-- Engelking 8.3.13. On a compact space `X` there is exactly one uniformity `𝒰` that induces the topology of `X`. -/
theorem existsUnique_isUniformityOnSpace_of_isCompactSpace {X : Type u} [TopologicalSpace X]
    (hX : IsCompactSpace X) :
    ∃! U : Set (Set (X × X)), IsUniformityOnSpace X U := by
  have hTych : IsTychonoff X := by
    rw [isTychonoff_iff]
    have := hX.1
    have := hX.2
    exact ⟨inferInstance, inferInstance⟩
  obtain ⟨U, hU1, hU2⟩ := (isUniformizable_iff_isTychonoff X).2 hTych
  refine ⟨U, ⟨hU1, hU2⟩, fun V hV => ?_⟩
  exact (eq_generated_of_isCompactSpace hV hX).trans (eq_generated_of_isCompactSpace ⟨hU1, hU2⟩ hX).symm

/-- Engelking 8.3.13. On a compact space `X`, the diagonal entourages that are open in the product topology of
`X × X` form a base for the unique uniformity inducing the topology of `X`. -/
theorem isBaseForUniformity_diagEntourage_isOpen_of_isCompactSpace {X : Type u} [TopologicalSpace X]
    (hX : IsCompactSpace X) (U : Set (Set (X × X))) (hU : IsUniformityOnSpace X U) :
    IsBaseForUniformity U {W : Set (X × X) | IsDiagEntourage W ∧ IsOpen W} := by
  refine ⟨fun W hW => mem_of_open_diag hU hX hW.1 hW.2, fun V hV => ?_⟩
  obtain ⟨W, hWU, hWd, hWo, hWV⟩ := exists_open_diag_subset hU hV
  exact ⟨W, ⟨hWd, hWo⟩, hWV⟩

end Engelking

end I8_3_13

section I8_3_15

open Set Topology
namespace Engelking

universe u

/-- Engelking 8.3.15. Every uniformity `𝒰` on a compact space `X` is complete: if the topology induced by `𝒰` is
compact, then `(X, 𝒰)` is a complete uniform space. -/
theorem isCompleteUniform_of_isCompactUniform {X : Type u} (U : Set (Set (X × X))) (hU : IsUniformity U)
    (hc : IsCompactUniform U) : IsCompleteUniform U := by
  -- The topology induced by `𝒰` is compact, so every family of closed sets with the finite intersection
  -- property has non-empty intersection. A complete uniformity needs exactly this for closed families.
  have hcs : @CompactSpace X (topOfUniformity U hU) := (isCompactUniform_iff_compactSpace hU).1 hc
  intro 𝓕 hcl hfip _
  have hclosed : ∀ A : 𝓕, @IsClosed X (topOfUniformity U hU) (A : Set X) := fun A =>
    (isUniformClosed_iff_isClosed hU).1 (hcl A A.2)
  have key := (@compactSpace_iff_closed_fip X (topOfUniformity U hU)).1 hcs
    (fun A : 𝓕 => (A : Set X)) hclosed hfip
  rw [Set.sInter_eq_iInter]
  exact key

end Engelking

end I8_3_15

section I8_3_4

open Set Topology
namespace Engelking

universe u

/-! Helper: the image of `X` under finitely many bounded functions is a totally bounded subset of
`Fin k → ℝ` (with the sup metric), because it lies in a box `∏ [a_j, b_j]`, which is compact. -/
private theorem totallyBounded_range_of_isBoundedFunction {X : Type u} {k : ℕ} (fs : Fin k → X → ℝ)
    (hfs : ∀ j, IsBoundedFunction (fs j)) :
    TotallyBounded (Set.range fun x j => fs j x) := by
  have hab : ∀ j, ∃ ab : ℝ × ℝ, range (fs j) ⊆ Icc ab.1 ab.2 := fun j => by
    obtain ⟨a, b, h⟩ := hfs j
    exact ⟨(a, b), h⟩
  choose ab hab using hab
  refine (isCompact_univ_pi fun j => isCompact_Icc (a := (ab j).1) (b := (ab j).2)).totallyBounded.subset ?_
  rintro _ ⟨x, rfl⟩
  exact Set.mem_univ_pi.2 fun j => hab j ⟨x, rfl⟩

/-- Engelking 8.3.4. For a Tychonoff space `X`, the uniform space `(X, 𝒞*)` of Example 8.1.19 is totally
bounded. -/
theorem isTotallyBoundedUniform_uniformityCStar {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) :
    IsTotallyBoundedUniform (uniformityCStar X) := by
  have _ := hX
  intro V hV
  obtain ⟨-, ρ, ⟨k, fs, hfs, rfl⟩, i, -, -, hsub⟩ := hV
  rcases isEmpty_or_nonempty X with hE | hN
  · exact ⟨∅, finite_empty, fun x => isEmptyElim x⟩
  have hδ : (0 : ℝ) < (1 / (2 : ℝ) ^ i) / 2 := by positivity
  obtain ⟨t, hts, htf, hcov⟩ :=
    Metric.finite_approx_of_totallyBounded
      (totallyBounded_range_of_isBoundedFunction fs fun j => (hfs j).2) _ hδ
  have hex : ∀ y ∈ t, ∃ x : X, ∀ j, fs j x = y j := fun y hy => by
    obtain ⟨x, hx⟩ := hts hy
    exact ⟨x, fun j => congrFun hx j⟩
  choose! g hg using hex
  refine ⟨g '' t, htf.image g, fun x => ?_⟩
  obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.1 (hcov ⟨x, rfl⟩)
  refine ⟨g y, mem_image_of_mem g hy, ?_⟩
  show (x, g y) ∈ _
  apply hsub
  show (⨆ j : Fin k, |fs j x - fs j (g y)|) < 1 / (2 : ℝ) ^ i
  have hdist : dist (fun j => fs j x) y < (1 / (2 : ℝ) ^ i) / 2 := Metric.mem_ball.1 hxy
  have hle : (⨆ j : Fin k, |fs j x - fs j (g y)|) ≤ (1 / (2 : ℝ) ^ i) / 2 := by
    refine Real.iSup_le (fun j => ?_) hδ.le
    have h2 := dist_le_pi_dist (fun j => fs j x) y j
    simp only [Real.dist_eq] at h2
    rw [hg y hy j]
    linarith
  have hpos : (0 : ℝ) < 1 / (2 : ℝ) ^ i := by positivity
  linarith

private theorem fnPseudometric_id_fin_one (x y : ℝ) :
    fnPseudometric (fun _ : Fin 1 => (id : ℝ → ℝ)) x y = |x - y| := by
  simp [fnPseudometric]

/-- Engelking 8.3.4 (remark). The real line with the uniformity `𝒞` of Example 8.1.19 is not totally
bounded. -/
theorem not_isTotallyBoundedUniform_uniformityC_real :
    ¬ IsTotallyBoundedUniform (uniformityC ℝ) := by
  intro h
  have hmem : {p : ℝ × ℝ | |p.1 - p.2| < 1} ∈ uniformityC ℝ := by
    refine ⟨?_, fnPseudometric (fun _ : Fin 1 => (id : ℝ → ℝ)), ⟨1, fun _ => id, fun _ => continuous_id, rfl⟩,
      1, le_rfl, ?_, ?_⟩
    · refine ⟨?_, ?_⟩
      · rintro ⟨x, y⟩ hp
        simp [SetRel.id] at hp
        subst hp
        simp
      · ext ⟨x, y⟩
        simp [SetRel.inv, abs_sub_comm]
    · refine ⟨?_, ?_⟩
      · rintro ⟨x, y⟩ hp
        simp [SetRel.id] at hp
        subst hp
        simp [pseudoEntourage, fnPseudometric_id_fin_one]
      · ext ⟨x, y⟩
        simp [SetRel.inv, pseudoEntourage, fnPseudometric_id_fin_one, abs_sub_comm]
    · rintro ⟨x, y⟩ hp
      have hp' : |x - y| < 1 := by
        have h := hp
        simp only [pseudoEntourage, Set.mem_ofPred_eq, fnPseudometric_id_fin_one] at h
        linarith
      exact hp'
  obtain ⟨A, hAf, hA⟩ := h _ hmem
  obtain ⟨M, hM⟩ := (hAf.image abs).bddAbove
  obtain ⟨a, ha, hxa⟩ := hA (M + 1)
  have hxa' : |M + 1 - a| < 1 := hxa
  have haM : |a| ≤ M := hM ⟨a, ha, rfl⟩
  have h1 : 1 ≤ (M + 1) - a := by linarith [le_abs_self a]
  have h2 : 1 ≤ |(M + 1) - a| := le_trans h1 (le_abs_self _)
  linarith

end Engelking

end I8_3_4

section I8_3_D_cauchy_correspondence

open Set Topology
namespace Engelking

universe u v

/-- Symmetry of entourages: a member of a uniformity is symmetric. -/
private theorem symm_mem_of_mem {X : Type u} {U : Set (Set (X × X))} (hU : IsUniformity U)
    {V : Set (X × X)} (hV : V ∈ U) {x y : X} (h : (x, y) ∈ V) : (y, x) ∈ V := by
  have hinv : SetRel.inv V = V := (hU.diag V hV).2
  have hmem : (y, x) ∈ SetRel.inv V := h
  rwa [hinv] at hmem

/-- For every entourage `V` there is an entourage `W` such that any two points at `W`-distance from a
common point are `V`-close. -/
private theorem exists_half {X : Type u} {U : Set (Set (X × X))} (hU : IsUniformity U)
    {V : Set (X × X)} (hV : V ∈ U) :
    ∃ W ∈ U, ∀ x y z : X, (x, z) ∈ W → (y, z) ∈ W → (x, y) ∈ V := by
  obtain ⟨W, hW, hWV⟩ := hU.comp V hV
  refine ⟨W, hW, fun x y z hxz hyz => hWV ?_⟩
  exact ⟨z, hxz, symm_mem_of_mem hU hW hyz⟩

/-- The family of all sets containing a tail of a net is a filter in the space `X`. -/
private theorem filterOf_isEFilter {X : Type u} (S : Net.{u, v} X) : IsEFilter S.filterOf := by
  have h : S.filterOf = {A | A ∈ Filter.map S.pt Filter.atTop} := Set.ext fun A => Net.mem_filterOf_iff
  rw [h]
  exact isEFilter_setOf_mem _

/-- Engelking 8.3.D.cauchy-correspondence. In a uniform space, a net is Cauchy exactly when the filter
it determines (the filter `𝓕(S)` of Section 1.6) is a Cauchy filter. -/
theorem isCauchyNet_iff_isCauchyFilter_filterOf {X : Type u} (U : Set (Set (X × X))) (hU : IsUniformity U)
    (S : Net.{u, v} X) :
    IsCauchyNet U S ↔ IsCauchyFilter U S.filterOf := by
  constructor
  · intro hS
    refine ⟨filterOf_isEFilter S, fun V hV => ?_⟩
    obtain ⟨W, hW, hWV⟩ := exists_half hU hV
    obtain ⟨σ₀, hσ₀⟩ := hS W hW
    refine ⟨{x | ∃ σ, σ₀ ≤ σ ∧ S.pt σ = x}, ⟨σ₀, fun σ hσ => ⟨σ, hσ, rfl⟩⟩, ?_⟩
    rintro ⟨x, y⟩ ⟨⟨σ, hσ, rfl⟩, ⟨σ', hσ', rfl⟩⟩
    exact hWV _ _ _ (hσ₀ σ hσ) (hσ₀ σ' hσ')
  · rintro ⟨-, hF⟩ V hV
    obtain ⟨A, hA, hdiam⟩ := hF V hV
    have hA' : ∃ σ₀ : S.Idx, ∀ σ : S.Idx, σ₀ ≤ σ → S.pt σ ∈ A := hA
    obtain ⟨σ₀, hσ₀⟩ := hA'
    exact ⟨σ₀, fun σ hσ => hdiam (Set.mk_mem_prod (hσ₀ σ hσ) (hσ₀ σ₀ le_rfl))⟩

/-- Engelking 8.3.D.cauchy-correspondence. In a uniform space, a filter in the family of all subsets of `X`
is a Cauchy filter exactly when the net `S(𝓕)` of Section 1.6 determined by it is a Cauchy net. -/
theorem isCauchyNet_ofFilter_iff_isCauchyFilter {X : Type u} (U : Set (Set (X × X))) (hU : IsUniformity U)
    (F : Set (Set X)) (h : IsEFilter F) :
    IsCauchyNet U (Net.ofFilter F h) ↔ IsCauchyFilter U F := by
  constructor
  · intro hS
    refine ⟨h, fun V hV => ?_⟩
    obtain ⟨W, hW, hWV⟩ := exists_half hU hV
    obtain ⟨σ₀, hσ₀⟩ := hS W hW
    refine ⟨σ₀.1.2, σ₀.2.1, ?_⟩
    rintro ⟨x, y⟩ ⟨hx, hy⟩
    have hxσ : σ₀ ≤ (⟨(x, σ₀.1.2), σ₀.2.1, hx⟩ : FilterIndex F) := by
      show (⟨(x, σ₀.1.2), σ₀.2.1, hx⟩ : FilterIndex F).1.2 ⊆ σ₀.1.2
      exact subset_rfl
    have hyσ : σ₀ ≤ (⟨(y, σ₀.1.2), σ₀.2.1, hy⟩ : FilterIndex F) := by
      show (⟨(y, σ₀.1.2), σ₀.2.1, hy⟩ : FilterIndex F).1.2 ⊆ σ₀.1.2
      exact subset_rfl
    exact hWV x y σ₀.1.1 (hσ₀ _ hxσ) (hσ₀ _ hyσ)
  · rintro ⟨-, hF⟩ V hV
    obtain ⟨B, hB, hdiam⟩ := hF V hV
    have hne : B.Nonempty := by
      rcases eq_empty_or_nonempty B with rfl | hne
      · exact absurd hB (IsFilterIn.empty_notMem h)
      · exact hne
    obtain ⟨x₀, hx₀⟩ := hne
    refine ⟨⟨(x₀, B), hB, hx₀⟩, fun σ hσ => ?_⟩
    have hsub : σ.1.2 ⊆ B := hσ
    exact hdiam (Set.mk_mem_prod (hsub σ.2.2) hx₀)

end Engelking

end I8_3_D_cauchy_correspondence

section I8_3_20

open Set Topology
namespace Engelking

universe u v

/-- Bridge (auxiliary): for a uniform space `X` whose uniformity is generated by `U`, Engelking's completeness
is equivalent to Mathlib's `CompleteSpace`. -/
private theorem i8320_completeUniform_iff_completeSpace {X : Type u} [UniformSpace X] {U : Set (Set (X × X))}
    (hU : IsUniformity U) (hUe : uniformity X = hU.filterBasis.filter)
    (hTop : ∀ F : Set X, IsUniformClosed U F ↔ IsClosed F) :
    IsCompleteUniform U ↔ CompleteSpace X := by
  have hmemU : ∀ V ∈ U, V ∈ uniformity X := fun V hV => by
    rw [hUe]; exact (hU.mem_filter_iff).2 ⟨V, hV, subset_rfl⟩
  have hsmall : ∀ s ∈ uniformity X, ∃ V ∈ U, V ⊆ s := fun s hs => by
    rw [hUe] at hs; exact (hU.mem_filter_iff).1 hs
  constructor
  · intro h
    unfold IsCompleteUniform at h
    constructor
    intro f hf
    obtain ⟨hne, hcau⟩ := cauchy_iff.1 hf
    have := hne
    obtain ⟨𝓕, h𝓕⟩ : ∃ 𝓕 : Set (Set X), ∀ F, F ∈ 𝓕 ↔ ∃ A ∈ f, F = closure A :=
      ⟨{F | ∃ A ∈ f, F = closure A}, fun F => Iff.rfl⟩
    have hcl : ∀ F ∈ 𝓕, IsUniformClosed U F := by
      intro F hF
      obtain ⟨A, -, rfl⟩ := (h𝓕 F).1 hF
      exact (hTop _).2 isClosed_closure
    have hfip : FiniteIntersectionPropertySet 𝓕 := by
      unfold FiniteIntersectionPropertySet FiniteIntersectionProperty
      have hex : ∀ i : 𝓕, ∃ A, A ∈ f ∧ (i : Set X) = closure A := fun i => by
        obtain ⟨A, hA, hi⟩ := (h𝓕 _).1 i.2
        exact ⟨A, hA, hi⟩
      choose g hgf hgi using hex
      refine ⟨⟨⟨closure univ, (h𝓕 _).2 ⟨univ, Filter.univ_mem, rfl⟩⟩⟩, fun T _ => ?_⟩
      have hB : (⋂ i ∈ T, g i) ∈ f := (Filter.biInter_finset_mem T).2 fun i _ => hgf i
      obtain ⟨x, hx⟩ := Filter.nonempty_of_mem hB
      refine ⟨x, ?_⟩
      simp only [Set.mem_iInter₂] at hx ⊢
      intro i hi
      rw [hgi i]
      exact subset_closure (hx i hi)
    have harb : ContainsArbitrarilySmallSets U 𝓕 := by
      intro V hV
      obtain ⟨W, ⟨hWu, hWc⟩, hWV⟩ := uniformity_hasBasis_closed.mem_iff.1 (hmemU V hV)
      obtain ⟨t, ht, htW⟩ := hcau W hWu
      refine ⟨closure t, (h𝓕 _).2 ⟨t, ht, rfl⟩, ?_⟩
      show closure t ×ˢ closure t ⊆ V
      calc closure t ×ˢ closure t = closure (t ×ˢ t) := closure_prod_eq.symm
        _ ⊆ W := closure_minimal htW hWc
        _ ⊆ V := hWV
    obtain ⟨x, hx⟩ := h 𝓕 hcl hfip harb
    refine ⟨x, le_nhds_of_cauchy_adhp hf (clusterPt_iff_forall_mem_closure.2 fun A hA => ?_)⟩
    exact Set.mem_sInter.1 hx (closure A) ((h𝓕 _).2 ⟨A, hA, rfl⟩)
  · intro hc
    unfold IsCompleteUniform
    intro 𝓕 hcl hfip harb
    classical
    unfold FiniteIntersectionPropertySet FiniteIntersectionProperty at hfip
    obtain ⟨⟨F0⟩, hT⟩ := hfip
    obtain ⟨x0, -⟩ := hT {F0} (Finset.singleton_nonempty F0)
    have : Nonempty X := ⟨x0⟩
    have hfin : ∀ t : Set (Set X), t ⊆ 𝓕 → t.Finite → (⋂₀ t).Nonempty := by
      intro t hts htf
      rcases t.eq_empty_or_nonempty with rfl | htne
      · simp
      · obtain ⟨A0, hA0⟩ := htne
        have hS : (htf.toFinset.subtype (· ∈ 𝓕)).Nonempty :=
          ⟨⟨A0, hts hA0⟩, Finset.mem_subtype.2 (htf.mem_toFinset.2 hA0)⟩
        obtain ⟨x, hx⟩ := hT _ hS
        simp only [Set.mem_iInter₂] at hx
        exact ⟨x, Set.mem_sInter.2 fun A hA => hx ⟨A, hts hA⟩ (Finset.mem_subtype.2 (htf.mem_toFinset.2 hA))⟩
    have : (Filter.generate 𝓕).NeBot := Filter.generate_neBot_iff.2 hfin
    have hcauchy : Cauchy (Filter.generate 𝓕) := by
      refine cauchy_iff.2 ⟨inferInstance, fun s hs => ?_⟩
      obtain ⟨V, hV, hVs⟩ := hsmall s hs
      obtain ⟨F, hF, hFV⟩ := harb V hV
      exact ⟨F, Filter.mem_generate_of_mem hF, (show F ×ˢ F ⊆ V from hFV).trans hVs⟩
    obtain ⟨x, hx⟩ := CompleteSpace.complete hcauchy
    have htend : Filter.Tendsto (id : X → X) (Filter.generate 𝓕) (𝓝 x) := by
      rw [Filter.Tendsto, Filter.map_id]; exact hx
    refine ⟨x, Set.mem_sInter.2 fun F hF => ?_⟩
    exact IsClosed.mem_of_tendsto ((hTop F).1 (hcl F hF)) htend
      (Filter.eventually_mem_set.2 (Filter.mem_generate_of_mem hF))

/-- Auxiliary: in the index order of `FilterIndex`, `a ≤ b` as soon as the set of `b` is contained in the set of `a`. -/
private theorem i8320_le_of_subset {X : Type u} {F : Set (Set X)} (a b : ULift.{v} (FilterIndex F))
    (h : b.down.1.2 ⊆ a.down.1.2) : a ≤ b :=
  h

/-- Auxiliary: the net indexed by the members of a filter `F` in the family of all subsets of `X`
(the net `S(𝓕)` of Section 1.6), with index set lifted to the universe `max u v`. -/
private noncomputable def i8320_filtNet {X : Type u} (F : Set (Set X)) (h : IsEFilter F) :
    Net.{u, max u v} X where
  Idx := ULift.{v} (FilterIndex F)
  pt σ := σ.down.1.1
  directed := ⟨fun a b => by
    have := h.filterIndex_directed
    obtain ⟨c, hac, hbc⟩ := exists_ge_ge a.down b.down
    exact ⟨ULift.up c, hac, hbc⟩⟩
  nonempty := h.filterIndex_nonempty.map ULift.up

/-- Bridge (auxiliary): Mathlib's `CompleteSpace` is equivalent to convergence of all Cauchy nets, where the
topology of the nets is `topOfUniformity U hU`. -/
private theorem i8320_completeSpace_iff_nets {X : Type u} [UniformSpace X] {U : Set (Set (X × X))}
    (hU : IsUniformity U) (hUe : uniformity X = hU.filterBasis.filter)
    (hT : topOfUniformity U hU = @UniformSpace.toTopologicalSpace X _) :
    CompleteSpace X ↔
      ∀ S : Net.{u, max u v} X, IsCauchyNet U S → ∃ x : X, @Net.IsLimit X (topOfUniformity U hU) S x := by
  constructor
  · intro hc S hS
    have hCF : IsCauchyFilter U S.filterOf := (isCauchyNet_iff_isCauchyFilter_filterOf U hU S).1 hS
    have : (Filter.atTop : Filter S.Idx).NeBot := Filter.atTop_neBot_iff.2 ⟨inferInstance, inferInstance⟩
    have hG : Cauchy (Filter.map S.pt Filter.atTop) := by
      refine cauchy_iff.2 ⟨inferInstance, fun s hs => ?_⟩
      rw [hUe] at hs
      obtain ⟨V, hV, hVs⟩ := (hU.mem_filter_iff).1 hs
      obtain ⟨A, hA, hAV⟩ := hCF.2 V hV
      exact ⟨A, Net.mem_filterOf_iff.1 hA, (show A ×ˢ A ⊆ V from hAV).trans hVs⟩
    obtain ⟨x, hx⟩ := CompleteSpace.complete hG
    refine ⟨x, ?_⟩
    rw [hT]
    exact Net.isLimit_iff_tendsto.2 hx
  · intro h
    constructor
    intro f hf
    obtain ⟨hne, hcau⟩ := cauchy_iff.1 hf
    have := hne
    have hFe : IsEFilter {A | A ∈ f} := isEFilter_setOf_mem f
    have hNc : IsCauchyNet U (i8320_filtNet.{u, v} {A | A ∈ f} hFe) := by
      intro V hV
      have hVu : V ∈ uniformity X := by
        rw [hUe]; exact (hU.mem_filter_iff).2 ⟨V, hV, subset_rfl⟩
      obtain ⟨t, ht, htV⟩ := hcau V hVu
      obtain ⟨x₀, hx₀⟩ := Filter.nonempty_of_mem ht
      refine ⟨ULift.up ⟨(x₀, t), ht, hx₀⟩, fun σ hσ => ?_⟩
      have hsub : σ.down.1.2 ⊆ t := hσ
      exact htV (Set.mk_mem_prod (hsub σ.down.2.2) hx₀)
    obtain ⟨x, hx⟩ := h _ hNc
    refine ⟨x, fun W hW => ?_⟩
    have hW' : W ∈ @nhds X (topOfUniformity U hU) x := by
      rw [hT]; exact hW
    obtain ⟨O, hOW, hO, hxO⟩ := (@mem_nhds_iff X (topOfUniformity U hU) x W).1 hW'
    obtain ⟨σ₀, hσ₀⟩ := hx O ⟨hO, hxO⟩
    have hsub : ∀ z ∈ σ₀.down.1.2, z ∈ O := fun z hz =>
      hσ₀ (ULift.up ⟨(z, σ₀.down.1.2), σ₀.down.2.1, hz⟩)
        (i8320_le_of_subset _ _ subset_rfl)
    exact Filter.mem_of_superset σ₀.down.2.1 (fun z hz => hOW (hsub z hz))

/-- Engelking 8.3.20. A uniform space `(X, 𝒰)` is complete if and only if every Cauchy net in `(X, 𝒰)` converges
to some point of `X`, for the topology induced by `𝒰`. -/
theorem isCompleteUniform_iff_forall_isCauchyNet_exists_isLimit {X : Type u}
    (U : Set (Set (X × X))) (hU : IsUniformity U) :
    IsCompleteUniform U ↔
      ∀ S : Net.{u, max u v} X, IsCauchyNet U S → ∃ x : X, @Net.IsLimit X (topOfUniformity U hU) S x :=
  (@i8320_completeUniform_iff_completeSpace X hU.uniformSpace U hU hU.uniformity_eq
    (fun _ => isUniformClosed_iff_isClosed hU)).trans
    (@i8320_completeSpace_iff_nets X hU.uniformSpace U hU hU.uniformity_eq rfl)

end Engelking

end I8_3_20

section I8_3_21

open Set Topology
namespace Engelking

universe u

/-- Bridge (auxiliary): for a uniform space `X` whose uniformity is generated by `U`, Engelking's completeness
is equivalent to Mathlib's `CompleteSpace`. This is the argument of item 8.3.9, restated privately here. -/
private theorem completeUniform_iff_completeSpace_aux {X : Type u} [UniformSpace X] {U : Set (Set (X × X))}
    (hU : IsUniformity U) (hUe : uniformity X = hU.filterBasis.filter)
    (hTop : ∀ F : Set X, IsUniformClosed U F ↔ IsClosed F) :
    IsCompleteUniform U ↔ CompleteSpace X := by
  have hmemU : ∀ V ∈ U, V ∈ uniformity X := fun V hV => by
    rw [hUe]; exact (hU.mem_filter_iff).2 ⟨V, hV, subset_rfl⟩
  have hsmall : ∀ s ∈ uniformity X, ∃ V ∈ U, V ⊆ s := fun s hs => by
    rw [hUe] at hs; exact (hU.mem_filter_iff).1 hs
  constructor
  · intro h
    unfold IsCompleteUniform at h
    constructor
    intro f hf
    obtain ⟨hne, hcau⟩ := cauchy_iff.1 hf
    have := hne
    obtain ⟨𝓕, h𝓕⟩ : ∃ 𝓕 : Set (Set X), ∀ F, F ∈ 𝓕 ↔ ∃ A ∈ f, F = closure A :=
      ⟨{F | ∃ A ∈ f, F = closure A}, fun F => Iff.rfl⟩
    have hcl : ∀ F ∈ 𝓕, IsUniformClosed U F := by
      intro F hF
      obtain ⟨A, -, rfl⟩ := (h𝓕 F).1 hF
      exact (hTop _).2 isClosed_closure
    have hfip : FiniteIntersectionPropertySet 𝓕 := by
      unfold FiniteIntersectionPropertySet FiniteIntersectionProperty
      have hex : ∀ i : 𝓕, ∃ A, A ∈ f ∧ (i : Set X) = closure A := fun i => by
        obtain ⟨A, hA, hi⟩ := (h𝓕 _).1 i.2
        exact ⟨A, hA, hi⟩
      choose g hgf hgi using hex
      refine ⟨⟨⟨closure univ, (h𝓕 _).2 ⟨univ, Filter.univ_mem, rfl⟩⟩⟩, fun T _ => ?_⟩
      have hB : (⋂ i ∈ T, g i) ∈ f := (Filter.biInter_finset_mem T).2 fun i _ => hgf i
      obtain ⟨x, hx⟩ := Filter.nonempty_of_mem hB
      refine ⟨x, ?_⟩
      simp only [Set.mem_iInter₂] at hx ⊢
      intro i hi
      rw [hgi i]
      exact subset_closure (hx i hi)
    have harb : ContainsArbitrarilySmallSets U 𝓕 := by
      intro V hV
      obtain ⟨W, ⟨hWu, hWc⟩, hWV⟩ := uniformity_hasBasis_closed.mem_iff.1 (hmemU V hV)
      obtain ⟨t, ht, htW⟩ := hcau W hWu
      refine ⟨closure t, (h𝓕 _).2 ⟨t, ht, rfl⟩, ?_⟩
      show closure t ×ˢ closure t ⊆ V
      calc closure t ×ˢ closure t = closure (t ×ˢ t) := closure_prod_eq.symm
        _ ⊆ W := closure_minimal htW hWc
        _ ⊆ V := hWV
    obtain ⟨x, hx⟩ := h 𝓕 hcl hfip harb
    refine ⟨x, le_nhds_of_cauchy_adhp hf (clusterPt_iff_forall_mem_closure.2 fun A hA => ?_)⟩
    exact Set.mem_sInter.1 hx (closure A) ((h𝓕 _).2 ⟨A, hA, rfl⟩)
  · intro hc
    unfold IsCompleteUniform
    intro 𝓕 hcl hfip harb
    classical
    unfold FiniteIntersectionPropertySet FiniteIntersectionProperty at hfip
    obtain ⟨⟨F0⟩, hT⟩ := hfip
    obtain ⟨x0, -⟩ := hT {F0} (Finset.singleton_nonempty F0)
    have : Nonempty X := ⟨x0⟩
    have hfin : ∀ t : Set (Set X), t ⊆ 𝓕 → t.Finite → (⋂₀ t).Nonempty := by
      intro t hts htf
      rcases t.eq_empty_or_nonempty with rfl | htne
      · simp
      · obtain ⟨A0, hA0⟩ := htne
        have hS : (htf.toFinset.subtype (· ∈ 𝓕)).Nonempty :=
          ⟨⟨A0, hts hA0⟩, Finset.mem_subtype.2 (htf.mem_toFinset.2 hA0)⟩
        obtain ⟨x, hx⟩ := hT _ hS
        simp only [Set.mem_iInter₂] at hx
        exact ⟨x, Set.mem_sInter.2 fun A hA => hx ⟨A, hts hA⟩ (Finset.mem_subtype.2 (htf.mem_toFinset.2 hA))⟩
    have : (Filter.generate 𝓕).NeBot := Filter.generate_neBot_iff.2 hfin
    have hcauchy : Cauchy (Filter.generate 𝓕) := by
      refine cauchy_iff.2 ⟨inferInstance, fun s hs => ?_⟩
      obtain ⟨V, hV, hVs⟩ := hsmall s hs
      obtain ⟨F, hF, hFV⟩ := harb V hV
      exact ⟨F, Filter.mem_generate_of_mem hF, (show F ×ˢ F ⊆ V from hFV).trans hVs⟩
    obtain ⟨x, hx⟩ := CompleteSpace.complete hcauchy
    have htend : Filter.Tendsto (id : X → X) (Filter.generate 𝓕) (𝓝 x) := by
      rw [Filter.Tendsto, Filter.map_id]; exact hx
    refine ⟨x, Set.mem_sInter.2 fun F hF => ?_⟩
    exact IsClosed.mem_of_tendsto ((hTop F).1 (hcl F hF)) htend
      (Filter.eventually_mem_set.2 (Filter.mem_generate_of_mem hF))

/-- Engelking 8.3.21. A uniform space `(X, 𝒰)` is complete if and only if every Cauchy filter in `(X, 𝒰)` converges
to a point of `X` in the topology induced by `𝒰`. -/
theorem isCompleteUniform_iff_forall_isCauchyFilter_exists_isFilterLimit {X : Type u}
    (U : Set (Set (X × X))) (hU : IsUniformity U) :
    IsCompleteUniform U ↔
      ∀ F : Set (Set X), IsCauchyFilter U F → ∃ x : X, @IsFilterLimit X (topOfUniformity U hU) F x := by
  let : UniformSpace X := hU.uniformSpace
  refine (completeUniform_iff_completeSpace_aux hU hU.uniformity_eq
    (fun _ => isUniformClosed_iff_isClosed hU)).trans ⟨fun hc F hF => ?_, fun h => ⟨fun {f} hf => ?_⟩⟩
  · have hcau : Cauchy hF.1.toFilter := by
      refine cauchy_iff.2 ⟨hF.1.neBot_toFilter, fun s hs => ?_⟩
      rw [hU.uniformity_eq] at hs
      obtain ⟨V, hV, hVs⟩ := (hU.mem_filter_iff).1 hs
      obtain ⟨A, hA, hAV⟩ := hF.2 V hV
      exact ⟨A, hF.1.mem_toFilter.2 hA, (show A ×ˢ A ⊆ V from hAV).trans hVs⟩
    obtain ⟨x, hx⟩ := CompleteSpace.complete hcau
    refine ⟨x, fun W hW => ?_⟩
    have hWn : W ∈ @nhds X (topOfUniformity U hU) x :=
      @IsOpen.mem_nhds X (topOfUniformity U hU) x W hW.1 hW.2
    exact hF.1.mem_toFilter.1 (hx hWn)
  · obtain ⟨hne, hcau⟩ := cauchy_iff.1 hf
    have := hne
    have hCF : IsCauchyFilter U {A | A ∈ f} := by
      refine ⟨isEFilter_setOf_mem f, fun V hV => ?_⟩
      have hVu : V ∈ uniformity X := by
        rw [hU.uniformity_eq]
        exact (hU.mem_filter_iff).2 ⟨V, hV, subset_rfl⟩
      obtain ⟨t, ht, htV⟩ := hcau V hVu
      exact ⟨t, ht, htV⟩
    obtain ⟨x, hx⟩ := h _ hCF
    refine ⟨x, fun W hW => ?_⟩
    obtain ⟨O, hOW, hO, hxO⟩ := mem_nhds_iff.1 hW
    exact Filter.mem_of_superset (hx O ⟨hO, hxO⟩) hOW

end Engelking

end I8_3_21

section I8_3_D_complete_invariant

open Set Topology
namespace Engelking

universe u

section Helpers

/-- Bridge (auxiliary, copied from 8.3.6 where it is private): Engelking completeness of a uniformity `𝒰`
on `X` is Mathlib's `CompleteSpace` for the uniform space it generates. -/
private theorem cu_iff_aux {X : Type u} [UniformSpace X] {U : Set (Set (X × X))}
    (hU : IsUniformity U) (hUe : uniformity X = hU.filterBasis.filter)
    (hTop : ∀ F : Set X, IsUniformClosed U F ↔ IsClosed F) :
    IsCompleteUniform U ↔ CompleteSpace X := by
  have hmemU : ∀ V ∈ U, V ∈ uniformity X := fun V hV => by
    rw [hUe]; exact (hU.mem_filter_iff).2 ⟨V, hV, subset_rfl⟩
  have hsmall : ∀ s ∈ uniformity X, ∃ V ∈ U, V ⊆ s := fun s hs => by
    rw [hUe] at hs; exact (hU.mem_filter_iff).1 hs
  constructor
  · intro h
    unfold IsCompleteUniform at h
    constructor
    intro f hf
    obtain ⟨hne, hcau⟩ := cauchy_iff.1 hf
    have := hne
    obtain ⟨𝓕, h𝓕⟩ : ∃ 𝓕 : Set (Set X), ∀ F, F ∈ 𝓕 ↔ ∃ A ∈ f, F = closure A :=
      ⟨{F | ∃ A ∈ f, F = closure A}, fun F => Iff.rfl⟩
    have hcl : ∀ F ∈ 𝓕, IsUniformClosed U F := by
      intro F hF
      obtain ⟨A, -, rfl⟩ := (h𝓕 F).1 hF
      exact (hTop _).2 isClosed_closure
    have hfip : FiniteIntersectionPropertySet 𝓕 := by
      unfold FiniteIntersectionPropertySet FiniteIntersectionProperty
      have hex : ∀ i : 𝓕, ∃ A, A ∈ f ∧ (i : Set X) = closure A := fun i => by
        obtain ⟨A, hA, hi⟩ := (h𝓕 _).1 i.2
        exact ⟨A, hA, hi⟩
      choose g hgf hgi using hex
      refine ⟨⟨⟨closure univ, (h𝓕 _).2 ⟨univ, Filter.univ_mem, rfl⟩⟩⟩, fun T _ => ?_⟩
      have hB : (⋂ i ∈ T, g i) ∈ f := (Filter.biInter_finset_mem T).2 fun i _ => hgf i
      obtain ⟨x, hx⟩ := Filter.nonempty_of_mem hB
      refine ⟨x, ?_⟩
      simp only [Set.mem_iInter₂] at hx ⊢
      intro i hi
      rw [hgi i]
      exact subset_closure (hx i hi)
    have harb : ContainsArbitrarilySmallSets U 𝓕 := by
      intro V hV
      obtain ⟨W, ⟨hWu, hWc⟩, hWV⟩ := uniformity_hasBasis_closed.mem_iff.1 (hmemU V hV)
      obtain ⟨t, ht, htW⟩ := hcau W hWu
      refine ⟨closure t, (h𝓕 _).2 ⟨t, ht, rfl⟩, ?_⟩
      show closure t ×ˢ closure t ⊆ V
      calc closure t ×ˢ closure t = closure (t ×ˢ t) := closure_prod_eq.symm
        _ ⊆ W := closure_minimal htW hWc
        _ ⊆ V := hWV
    obtain ⟨x, hx⟩ := h 𝓕 hcl hfip harb
    refine ⟨x, le_nhds_of_cauchy_adhp hf (clusterPt_iff_forall_mem_closure.2 fun A hA => ?_)⟩
    exact Set.mem_sInter.1 hx (closure A) ((h𝓕 _).2 ⟨A, hA, rfl⟩)
  · intro hc
    unfold IsCompleteUniform
    intro 𝓕 hcl hfip harb
    classical
    unfold FiniteIntersectionPropertySet FiniteIntersectionProperty at hfip
    obtain ⟨⟨F0⟩, hT⟩ := hfip
    obtain ⟨x0, -⟩ := hT {F0} (Finset.singleton_nonempty F0)
    have : Nonempty X := ⟨x0⟩
    have hfin : ∀ t : Set (Set X), t ⊆ 𝓕 → t.Finite → (⋂₀ t).Nonempty := by
      intro t hts htf
      rcases t.eq_empty_or_nonempty with rfl | htne
      · simp
      · obtain ⟨A0, hA0⟩ := htne
        have hS : (htf.toFinset.subtype (· ∈ 𝓕)).Nonempty :=
          ⟨⟨A0, hts hA0⟩, Finset.mem_subtype.2 (htf.mem_toFinset.2 hA0)⟩
        obtain ⟨x, hx⟩ := hT _ hS
        simp only [Set.mem_iInter₂] at hx
        exact ⟨x, Set.mem_sInter.2 fun A hA => hx ⟨A, hts hA⟩ (Finset.mem_subtype.2 (htf.mem_toFinset.2 hA))⟩
    have : (Filter.generate 𝓕).NeBot := Filter.generate_neBot_iff.2 hfin
    have hcauchy : Cauchy (Filter.generate 𝓕) := by
      refine cauchy_iff.2 ⟨inferInstance, fun s hs => ?_⟩
      obtain ⟨V, hV, hVs⟩ := hsmall s hs
      obtain ⟨F, hF, hFV⟩ := harb V hV
      exact ⟨F, Filter.mem_generate_of_mem hF, (show F ×ˢ F ⊆ V from hFV).trans hVs⟩
    obtain ⟨x, hx⟩ := CompleteSpace.complete hcauchy
    have htend : Filter.Tendsto (id : X → X) (Filter.generate 𝓕) (𝓝 x) := by
      rw [Filter.Tendsto, Filter.map_id]; exact hx
    refine ⟨x, Set.mem_sInter.2 fun F hF => ?_⟩
    exact IsClosed.mem_of_tendsto ((hTop F).1 (hcl F hF)) htend
      (Filter.eventually_mem_set.2 (Filter.mem_generate_of_mem hF))

/-- Bridge (auxiliary): Engelking completeness of `(X, 𝒰)` is Mathlib's `CompleteSpace` for `hU.uniformSpace`. -/
private theorem cu_iff_completeSpace {X : Type u} {U : Set (Set (X × X))} (hU : IsUniformity U) :
    IsCompleteUniform U ↔ @CompleteSpace X hU.uniformSpace :=
  @cu_iff_aux X hU.uniformSpace U hU hU.uniformity_eq (fun _ => isUniformClosed_iff_isClosed hU)

/-- Auxiliary: the uniform space on `ULift ℕ` used in the counterexample. -/
private abbrev UN : Type u := ULift.{u, 0} ℕ

/-- Auxiliary entourage: pairs of distinct points both beyond `N`, together with the diagonal. -/
private def tailEntourage (N : ℕ) : Set (UN.{u} × UN.{u}) :=
  {p | (N ≤ p.1.down ∧ N ≤ p.2.down) ∨ p.1 = p.2}

/-- Auxiliary uniformity on `UN`: all diagonal entourages containing some `tailEntourage N`. -/
private def tailUniformity : Set (Set (UN.{u} × UN.{u})) :=
  {V | IsDiagEntourage V ∧ ∃ N, tailEntourage N ⊆ V}

private theorem isDiagEntourage_tail (N : ℕ) : IsDiagEntourage (tailEntourage.{u} N) := by
  refine ⟨fun p hp => Or.inr hp, ?_⟩
  ext ⟨a, b⟩
  simp only [SetRel.inv, Set.mem_preimage, tailEntourage, Set.mem_ofPred_eq, Prod.swap]
  constructor
  · rintro (h | h)
    · exact Or.inl ⟨h.2, h.1⟩
    · exact Or.inr h.symm
  · rintro (h | h)
    · exact Or.inl ⟨h.2, h.1⟩
    · exact Or.inr h.symm

private theorem tailEntourage_anti {N M : ℕ} (h : N ≤ M) : tailEntourage.{u} M ⊆ tailEntourage N := by
  rintro ⟨a, b⟩ (⟨h1, h2⟩ | h')
  · exact Or.inl ⟨le_trans h h1, le_trans h h2⟩
  · exact Or.inr h'

private theorem tail_comp (N : ℕ) :
    SetRel.comp (tailEntourage.{u} N) (tailEntourage.{u} N) ⊆ tailEntourage.{u} N := by
  rintro ⟨a, c⟩ ⟨b, hab, hbc⟩
  by_cases hab' : a = b
  · subst hab'
    exact hbc
  by_cases hbc' : b = c
  · subst hbc'
    exact hab
  rcases hab with ⟨h1, _⟩ | h
  · rcases hbc with ⟨_, h4⟩ | h
    · exact Or.inl ⟨h1, h4⟩
    · exact absurd h hbc'
  · exact absurd h hab'

private theorem isUniformity_tail : IsUniformity (tailUniformity.{u}) where
  nonempty := ⟨tailEntourage 0, isDiagEntourage_tail 0, 0, subset_rfl⟩
  diag := fun _ hV => hV.1
  up := fun _ hV _ hW hVW => ⟨hW, by
    obtain ⟨_, N, hN⟩ := hV
    exact ⟨N, hN.trans hVW⟩⟩
  inter := fun V₁ hV₁ V₂ hV₂ => by
    obtain ⟨hd₁, N₁, h₁⟩ := hV₁
    obtain ⟨hd₂, N₂, h₂⟩ := hV₂
    refine ⟨hd₁.inter hd₂, max N₁ N₂, subset_inter ?_ ?_⟩
    · exact (tailEntourage_anti (le_max_left N₁ N₂)).trans h₁
    · exact (tailEntourage_anti (le_max_right N₁ N₂)).trans h₂
  comp := fun V hV => by
    obtain ⟨_, N, hN⟩ := hV
    exact ⟨tailEntourage N, ⟨isDiagEntourage_tail N, N, subset_rfl⟩, (tail_comp N).trans hN⟩
  sInter_eq := by
    apply Subset.antisymm
    · intro p hp
      by_contra hne
      have hmem : tailEntourage.{u} (p.1.down + p.2.down + 1) ∈ tailUniformity.{u} :=
        ⟨isDiagEntourage_tail _, _, subset_rfl⟩
      rcases Set.mem_sInter.1 hp _ hmem with ⟨h1, _⟩ | h
      · have h2 : p.1.down + p.2.down + 1 ≤ p.1.down := h1
        omega
      · exact hne h
    · intro p hp V hV
      exact hV.1.1 hp

private theorem fip_pair {X : Type u} {𝓕 : Set (Set X)} (hfip : FiniteIntersectionPropertySet 𝓕)
    {A B : Set X} (hA : A ∈ 𝓕) (hB : B ∈ 𝓕) : (A ∩ B).Nonempty := by
  classical
  obtain ⟨_, hT⟩ := hfip
  obtain ⟨x, hx⟩ := hT {⟨A, hA⟩, ⟨B, hB⟩} (Finset.insert_nonempty _ _)
  exact ⟨x, Set.mem_iInter₂.1 hx ⟨A, hA⟩ (Finset.mem_insert_self _ _),
    Set.mem_iInter₂.1 hx ⟨B, hB⟩ (Finset.mem_insert_of_mem (Finset.mem_singleton_self _))⟩

/-- The discrete uniformity is complete (for any set). -/
private theorem isCompleteUniform_discrete (X : Type u) : IsCompleteUniform (discreteUniformity X) := by
  intro 𝓕 _ hfip harb
  obtain ⟨F, hF, hsub⟩ := harb SetRel.id (isDiagEntourage_id X)
  obtain ⟨x, hx⟩ := fip_pair hfip hF hF
  refine ⟨x, Set.mem_sInter.2 fun G hG => ?_⟩
  obtain ⟨y, hyF, hyG⟩ := fip_pair hfip hF hG
  have hxy : x = y := hsub (Set.mk_mem_prod hx.1 hyF)
  rw [hxy]
  exact hyG

/-- The uniformity `tailUniformity` is not complete. -/
private theorem not_isCompleteUniform_tail : ¬ IsCompleteUniform (tailUniformity.{u}) := by
  intro h
  have hcl : ∀ F : Set UN.{u}, IsUniformClosed tailUniformity F := by
    intro F x hx
    refine ⟨tailEntourage (x.down + 1), ⟨isDiagEntourage_tail _, _, subset_rfl⟩, ?_⟩
    intro y hy
    have hy' : (x, y) ∈ tailEntourage.{u} (x.down + 1) := hy
    rcases hy' with ⟨h1, _⟩ | h
    · exact absurd h1 (Nat.not_succ_le_self _)
    · have hxy : x = y := h
      subst hxy
      exact hx
  have hfip : FiniteIntersectionPropertySet
      (Set.range fun n : ℕ => {q : UN.{u} | n ≤ q.down}) := by
    choose g hg using fun s : (Set.range fun n : ℕ => {q : UN.{u} | n ≤ q.down}) => s.2
    refine ⟨⟨⟨{q : UN.{u} | 0 ≤ q.down}, 0, rfl⟩⟩, fun T _ => ?_⟩
    refine ⟨ULift.up (T.sup fun s => g s), Set.mem_iInter₂.2 fun s hs => ?_⟩
    have h1 : g s ≤ T.sup fun s => g s := Finset.le_sup (f := fun s => g s) hs
    have hgs : ({q : UN.{u} | g s ≤ q.down} : Set UN.{u}) = (s : Set UN.{u}) := hg s
    show _ ∈ (s : Set UN.{u})
    rw [← hgs]
    exact h1
  have harb : ContainsArbitrarilySmallSets tailUniformity
      (Set.range fun n : ℕ => {q : UN.{u} | n ≤ q.down}) := by
    rintro V ⟨_, N, hN⟩
    refine ⟨{q : UN.{u} | N ≤ q.down}, ⟨N, rfl⟩, ?_⟩
    rintro ⟨a, b⟩ ⟨ha, hb⟩
    exact hN (Or.inl ⟨ha, hb⟩)
  obtain ⟨p, hp⟩ := h _ (fun F _ => hcl F) hfip harb
  have h3 := Set.mem_sInter.1 hp _ (Set.mem_range_self (p.down + 1))
  have h2 : p.down + 1 ≤ p.down := h3
  omega

end Helpers

/-- Engelking 8.3.D.complete-invariant. Completeness is a uniform invariant: if two uniform spaces are
uniformly isomorphic, then one of them is complete if and only if the other is. -/
theorem isCompleteUniform_iff_of_uniformlyIsomorphic {X Y : Type u} {U : Set (Set (X × X))}
    {V : Set (Set (Y × Y))} (hU : IsUniformity U) (hV : IsUniformity V)
    (hUV : UniformlyIsomorphic U V) :
    IsCompleteUniform U ↔ IsCompleteUniform V := by
  obtain ⟨f, g, hgf, hfg, hf, hg⟩ := hUV
  rw [cu_iff_completeSpace hU, cu_iff_completeSpace hV]
  have hf' : @UniformContinuous X Y hU.uniformSpace hV.uniformSpace f :=
    (isUniformlyContinuous_iff hU hV).1 hf
  have hg' : @UniformContinuous Y X hV.uniformSpace hU.uniformSpace g :=
    (isUniformlyContinuous_iff hV hU).1 hg
  let := hU.uniformSpace
  let := hV.uniformSpace
  let e : X ≃ᵤ Y :=
    { toEquiv := ⟨f, g, hgf, hfg⟩
      uniformContinuous_toFun := hf'
      uniformContinuous_invFun := hg' }
  exact UniformEquiv.completeSpace_iff e

/-- Engelking 8.3.D.complete-invariant. Completeness is not an invariant of uniformly continuous mappings:
there is a uniformly continuous map from a complete uniform space to a uniform space that is not complete. -/
theorem exists_isUniformlyContinuous_complete_source_not_complete_target :
    ∃ (X Y : Type u) (U : Set (Set (X × X))) (V : Set (Set (Y × Y))) (f : X → Y),
      IsUniformity U ∧ IsUniformity V ∧ IsCompleteUniform U ∧ ¬ IsCompleteUniform V ∧
        IsUniformlyContinuous U V f := by
  refine ⟨UN.{u}, UN.{u}, discreteUniformity UN.{u}, tailUniformity.{u}, id,
    isUniformity_discreteUniformity _, isUniformity_tail, isCompleteUniform_discrete _,
    not_isCompleteUniform_tail, ?_⟩
  intro W hW
  refine ⟨SetRel.id, isDiagEntourage_id _, ?_⟩
  intro x x' hxx
  have hxx' : x = x' := hxx
  subst hxx'
  exact hW.1.1 rfl

end Engelking

end I8_3_D_complete_invariant

section I8_3_D_intersection_point

open Set Topology
namespace Engelking

universe u

/-- Engelking 8.3.D.intersection-point. If a family of subsets of a uniform space contains arbitrarily small sets,
then the intersection of the family has at most one point. This follows from the separation axiom (U4). -/
theorem subsingleton_sInter_of_containsArbitrarilySmallSets {X : Type u} {U : Set (Set (X × X))}
    (hU : IsUniformity U) (𝓕 : Set (Set X)) (hsmall : ContainsArbitrarilySmallSets U 𝓕) :
    (⋂₀ 𝓕).Subsingleton := by
  intro x hx y hy
  -- Every entourage of `U` contains `F × F` for some `F ∈ 𝓕`, and `x, y` lie in every such `F`,
  -- so `(x, y)` lies in every entourage; by (U4) this forces `x = y`.
  have hpair : (x, y) ∈ ⋂₀ U := by
    intro V hV
    obtain ⟨F, hF, hFV⟩ := hsmall V hV
    exact hFV (Set.mk_mem_prod (Set.mem_sInter.mp hx F hF) (Set.mem_sInter.mp hy F hF))
  rw [hU.sInter_eq] at hpair
  exact hpair

end Engelking

end I8_3_D_intersection_point

section I8_3_D_tb_image

open Set Topology
namespace Engelking

universe u v

/-- Auxiliary: the image of a totally bounded uniformity under a uniformly continuous surjection is totally
bounded. Given an entourage `W`, pick `W'` from uniform continuity, take a finite `W'`-dense set `A` in the source,
and observe that its image `f '' A` is finite and `W`-dense in the target. -/
private theorem isTotallyBoundedUniform_image_aux {X : Type u} {Y : Type v}
    {U : Set (Set (X × X))} {V : Set (Set (Y × Y))} {f : X → Y}
    (hXtb : IsTotallyBoundedUniform U) (hf : IsUniformlyContinuous U V f)
    (hsurj : Set.range f = univ) :
    IsTotallyBoundedUniform V := by
  intro W hW
  obtain ⟨W', hW', hfW⟩ := hf W hW
  obtain ⟨A, hAf, hA⟩ := hXtb W' hW'
  refine ⟨f '' A, hAf.image f, fun y => ?_⟩
  have hy : y ∈ Set.range f := by
    rw [hsurj]
    exact mem_univ y
  obtain ⟨x, rfl⟩ := hy
  obtain ⟨x', hx', hxx'⟩ := hA x
  exact ⟨f x', mem_image_of_mem f hx', hfW x x' hxx'⟩

/-- Engelking 8.3.D.tb-image. If a uniformly continuous map from a totally bounded uniform space onto a uniform
space exists, then the target uniform space is totally bounded. -/
theorem isTotallyBoundedUniform_of_uniformlyContinuous_surjective {X : Type u} {Y : Type v}
    {U : Set (Set (X × X))} {V : Set (Set (Y × Y))} (hU : IsUniformity U) (hV : IsUniformity V)
    (hXtb : IsTotallyBoundedUniform U) {f : X → Y} (hf : IsUniformlyContinuous U V f)
    (hsurj : Set.range f = univ) :
    IsTotallyBoundedUniform V := by
  have _ := hU
  have _ := hV
  exact isTotallyBoundedUniform_image_aux hXtb hf hsurj

/-- Engelking 8.3.D.tb-image (in particular). Total boundedness is invariant under uniform isomorphism: two uniformly
isomorphic uniform spaces are totally bounded together. -/
theorem isTotallyBoundedUniform_iff_of_uniformlyIsomorphic {X : Type u} {Y : Type v}
    {U : Set (Set (X × X))} {V : Set (Set (Y × Y))} (hU : IsUniformity U) (hV : IsUniformity V)
    (hiso : UniformlyIsomorphic U V) :
    IsTotallyBoundedUniform U ↔ IsTotallyBoundedUniform V := by
  have _ := hU
  have _ := hV
  obtain ⟨f, g, hgl, hgr, hfc, hgc⟩ := hiso
  -- `f` is surjective since `f ∘ g = id`; `g` is surjective since `g ∘ f = id`.
  have hsurj_f : Set.range f = univ :=
    Set.eq_univ_of_forall fun y => ⟨g y, hgr y⟩
  have hsurj_g : Set.range g = univ :=
    Set.eq_univ_of_forall fun x => ⟨f x, hgl x⟩
  constructor
  · intro h
    exact isTotallyBoundedUniform_image_aux h hfc hsurj_f
  · intro h
    exact isTotallyBoundedUniform_image_aux h hgc hsurj_g

end Engelking

end I8_3_D_tb_image

section I8_4_1

open Set Topology
namespace Engelking

universe u

/-- Engelking 8.4.1. Let `δ` be a proximity on `X`. For sets `A` and `B`, if `B` is remote from `A`, then `B` is
remote from the closure of `A` (the closure given by formula (4)). -/
theorem remote_proxClosure_of_remote {X : Type u} {δ : Set X → Set X → Prop} (hδ : IsProximity δ)
    (A B : Set X) (h : ¬ δ B A) : ¬ δ B (proxClosure δ A) := by
  -- By (P5) for the remote pair `B`, `A` there are `C`, `D` with `B` remote from `C`,
  -- `A` remote from `D`, and `C ∪ D = X`. We show the closure of `A` lies in `C`.
  intro hB
  obtain ⟨C, D, hBC, hAD, hCD⟩ := hδ.remote_split B A h
  apply hBC
  refine hδ.mono_right hB ?_
  intro x hx
  -- `hx : δ {x} A`. If `x ∉ C` then `x ∈ D`, and `δ D A` would contradict `A` remote from `D`.
  by_contra hxC
  have hxD : x ∈ D := by
    have hmem : x ∈ C ∪ D := by rw [hCD]; exact mem_univ x
    rcases hmem with h1 | h1
    · exact absurd h1 hxC
    · exact h1
  apply hAD
  exact hδ.symm _ _ (hδ.mono_left hx (singleton_subset_iff.2 hxD))

end Engelking

end I8_4_1

section I8_4_2

open Set Topology
namespace Engelking

universe u

/-- Engelking 8.4.2. For a proximity `δ` on `X`, the closure (4) of the empty set is empty (condition (C01)). -/
theorem proxClosure_empty_eq {X : Type u} {δ : Set X → Set X → Prop} (hδ : IsProximity δ) :
    proxClosure δ (∅ : Set X) = ∅ :=
  proxClosure_empty hδ

/-- Engelking 8.4.2. For a proximity `δ` on `X`, every set is contained in its closure (4) (condition (C02)). -/
theorem self_subset_proxClosure {X : Type u} {δ : Set X → Set X → Prop} (hδ : IsProximity δ) (A : Set X) :
    A ⊆ proxClosure δ A :=
  subset_proxClosure hδ A

/-- Engelking 8.4.2. For a proximity `δ` on `X`, the closure (4) of a union is the union of the closures
(condition (C03)). -/
theorem proxClosure_union_eq {X : Type u} {δ : Set X → Set X → Prop} (hδ : IsProximity δ) (A B : Set X) :
    proxClosure δ (A ∪ B) = proxClosure δ A ∪ proxClosure δ B :=
  proxClosure_union hδ A B

/-- Engelking 8.4.2. For a proximity `δ` on `X`, the closure (4) of the closure of a set is contained in the
closure of that set (condition (C04)). -/
theorem proxClosure_proxClosure_subset {X : Type u} {δ : Set X → Set X → Prop} (hδ : IsProximity δ)
    (A : Set X) :
    proxClosure δ (proxClosure δ A) ⊆ proxClosure δ A := by
  intro x hx
  by_contra hxA
  -- `x ∉ Ā` means `{x}` is remote from `A`; Lemma 8.4.1 then makes `{x}` remote from `Ā`.
  exact remote_proxClosure_of_remote hδ A {x} hxA hx

/-- Engelking 8.4.2. For a proximity `δ` on `X`, the topology `proxTopology hδ` is the one generated by the
closure operator (4): its closure operator is `proxClosure δ`. -/
theorem closure_proxTopology_eq {X : Type u} {δ : Set X → Set X → Prop} (hδ : IsProximity δ) (A : Set X) :
    @closure X (proxTopology hδ) A = proxClosure δ A := by
  apply Set.Subset.antisymm
  · -- `Ā` is closed (by (C04)) and contains `A`, so the topological closure lies inside it.
    apply @closure_minimal X (proxTopology hδ) A (proxClosure δ A) (subset_proxClosure hδ A)
    exact (isClosed_proxTopology_iff hδ).2
      (Set.Subset.antisymm (proxClosure_proxClosure_subset hδ A) (subset_proxClosure hδ _))
  · -- The topological closure `F` is closed and contains `A`, so `Ā ⊆ F̄ = F`.
    have hF : @IsClosed X (proxTopology hδ) (@closure X (proxTopology hδ) A) :=
      @isClosed_closure X (proxTopology hδ) A
    have hsub : A ⊆ @closure X (proxTopology hδ) A := @subset_closure X (proxTopology hδ) A
    exact (proxClosure_mono hδ hsub).trans ((isClosed_proxTopology_iff hδ).1 hF).subset

/-- Engelking 8.4.2. For a proximity `δ` on `X`, the topology `proxTopology hδ` generated by the closure
operator (4) is a `T₁`-topology on `X`. -/
theorem t1Space_proxTopology {X : Type u} {δ : Set X → Set X → Prop} (hδ : IsProximity δ) :
    @T1Space X (proxTopology hδ) :=
  proxTopology_t1 hδ

end Engelking

end I8_4_2

section I8_4_4

open Set Topology
namespace Engelking

universe u

/-! Helpers. Throughout, `CompletelySeparated A B` means some continuous `f : X → I` has `f = 0` on `A` and
`f = 1` on `B`, and `proxNotCompletelySeparated A B` means `A`, `B` are nonempty and not completely separated. -/

/-- The empty set is completely separated from anything: the constant `0` works. -/
private lemma cs_empty_right {X : Type u} [TopologicalSpace X] (A : Set X) :
    CompletelySeparated A (∅ : Set X) :=
  ⟨fun _ => 0, continuous_const, fun _ _ => rfl, fun x hx => absurd hx (Set.notMem_empty x)⟩

/-- Every element of the unit interval is at most `1`. -/
private lemma le_one' (y : unitInterval) : y ≤ 1 := by
  rw [← Subtype.coe_le_coe]
  exact unitInterval.le_one y

/-- Complete separation is symmetric: replace `f` by `1 - f`. -/
private lemma cs_symm' {X : Type u} [TopologicalSpace X] {A B : Set X} (h : CompletelySeparated A B) :
    CompletelySeparated B A := by
  obtain ⟨f, hf, h0, h1⟩ := h
  refine ⟨fun x => unitInterval.symm (f x), unitInterval.continuous_symm.comp hf, ?_, ?_⟩
  · intro x hx
    show unitInterval.symm (f x) = 0
    rw [h1 x hx, unitInterval.symm_one]
  · intro x hx
    show unitInterval.symm (f x) = 1
    rw [h0 x hx, unitInterval.symm_zero]

/-- Passing to a subset of the target set keeps complete separation. -/
private lemma cs_mono_right {X : Type u} [TopologicalSpace X] {A B S : Set X} (h : CompletelySeparated A S)
    (hs : B ⊆ S) : CompletelySeparated A B := by
  obtain ⟨f, hf, h0, h1⟩ := h
  exact ⟨f, hf, h0, fun x hx => h1 x (hs hx)⟩

/-- Joining two completely separated targets: the pointwise maximum of the two separating functions. -/
private lemma cs_union {X : Type u} [TopologicalSpace X] {A B C : Set X} (h1 : CompletelySeparated A B)
    (h2 : CompletelySeparated A C) : CompletelySeparated A (B ∪ C) := by
  obtain ⟨f, hf, f0, f1⟩ := h1
  obtain ⟨g, hg, g0, g1⟩ := h2
  refine ⟨fun x => max (f x) (g x), hf.max hg, ?_, ?_⟩
  · intro x hx
    simp only [f0 x hx, g0 x hx, max_self]
  · rintro x (hx | hx)
    · show max (f x) (g x) = 1
      rw [f1 x hx]
      exact max_eq_left (le_one' _)
    · show max (f x) (g x) = 1
      rw [g1 x hx]
      exact max_eq_right (le_one' _)

/-- If `A` is nonempty and `B` is not related to `A`, then `A` and `B` are completely separated. -/
private lemma cs_of_not_prox {X : Type u} [TopologicalSpace X] {A B : Set X} (hA : A.Nonempty)
    (h : ¬ proxNotCompletelySeparated A B) : CompletelySeparated A B := by
  by_cases hB : B.Nonempty
  · by_contra hc
    exact h ⟨hA, hB, hc⟩
  · rw [Set.not_nonempty_iff_eq_empty] at hB
    rw [hB]
    exact cs_empty_right A

/-- A continuous `g : X → I` vanishing on `S` gives a function that is `1` on `{x | 1/2 ≤ g x}` and `0` on `S`. -/
private lemma cs_half {X : Type u} [TopologicalSpace X] (S : Set X) (g : X → unitInterval) (hg : Continuous g)
    (h0 : ∀ x ∈ S, g x = 0) : CompletelySeparated S {x | (1 / 2 : ℝ) ≤ (g x : ℝ)} := by
  have hg' : Continuous fun x => (g x : ℝ) := continuous_subtypeVal.comp hg
  have hc : Continuous fun x => max (0 : ℝ) (min 1 (2 * (g x : ℝ))) :=
    continuous_const.max (continuous_const.min (continuous_const.mul hg'))
  have hmem : ∀ r : ℝ, max (0 : ℝ) (min 1 (2 * r)) ∈ unitInterval := fun r =>
    Set.mem_Icc.mpr ⟨le_max_left _ _, max_le zero_le_one (min_le_left _ _)⟩
  refine ⟨fun x => ⟨max (0 : ℝ) (min 1 (2 * (g x : ℝ))), hmem _⟩, Continuous.subtype_mk hc _, ?_, ?_⟩
  · intro x hx
    apply Subtype.ext
    simp [h0 x hx]
  · intro x hx
    apply Subtype.ext
    have h1 : (1 : ℝ) ≤ 2 * (g x : ℝ) := by
      have : (1 / 2 : ℝ) ≤ (g x : ℝ) := hx
      linarith
    simp only [min_eq_left h1, max_eq_right zero_le_one]
    simp

/-- Relation to Mathlib's closure: the proximity closure of a set in a Tychonoff space is its closure. -/
private lemma proxClosure_eq_closure {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X) (A : Set X) :
    proxClosure (proxNotCompletelySeparated (X := X)) A = closure A := by
  obtain ⟨hT1, hsep⟩ := hX
  ext x
  constructor
  · intro hx
    have hx' : proxNotCompletelySeparated {x} A := hx
    by_contra hcl
    obtain ⟨f, hf, hfx, hf1⟩ := hsep x (closure A) isClosed_closure hcl
    apply hx'.2.2
    refine ⟨f, hf, ?_, fun z hz => hf1 z (subset_closure hz)⟩
    intro z hz
    rw [Set.mem_singleton_iff.mp hz]
    exact hfx
  · intro hx
    have hx' : x ∈ closure A := hx
    refine ⟨Set.singleton_nonempty x, closure_nonempty_iff.mp ⟨x, hx'⟩, ?_⟩
    rintro ⟨f, hf, h0, h1⟩
    have hfx : f x = 0 := h0 x rfl
    have hclosed : IsClosed {z | f z = 1} := isClosed_eq hf continuous_const
    have hsub : closure A ⊆ {z | f z = 1} := closure_minimal (fun z hz => h1 z hz) hclosed
    have hfx1 : f x = 1 := hsub hx'
    exact zero_ne_one (hfx.symm.trans hfx1)

/-- Engelking 8.4.4. For a Tychonoff space `X`, the relation `proxNotCompletelySeparated` (nonempty sets that are
not completely separated) satisfies the symmetry axiom (P1). -/
theorem tychonoff_proxNotCompletelySeparated_symm {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X)
    (A B : Set X) (h : proxNotCompletelySeparated A B) :
    proxNotCompletelySeparated B A := by
  have _ := hX
  obtain ⟨hA, hB, hc⟩ := h
  exact ⟨hB, hA, fun hBA => hc (cs_symm' hBA)⟩

/-- Engelking 8.4.4. For a Tychonoff space `X` and sets `A`, `B`, `C`, the relation `proxNotCompletelySeparated`
satisfies the axiom (P2): `A` is related to `B ∪ C` iff `A` is related to `B` or to `C`. -/
theorem tychonoff_proxNotCompletelySeparated_union_right {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X)
    (A B C : Set X) :
    proxNotCompletelySeparated A (B ∪ C) ↔
      proxNotCompletelySeparated A B ∨ proxNotCompletelySeparated A C := by
  have _ := hX
  constructor
  · intro hABC
    by_contra hcon
    have hA := hABC.1
    have h1 : CompletelySeparated A B := cs_of_not_prox hA (fun h => hcon (Or.inl h))
    have h2 : CompletelySeparated A C := cs_of_not_prox hA (fun h => hcon (Or.inr h))
    exact hABC.2.2 (cs_union h1 h2)
  · rintro (⟨hA, hB, hc⟩ | ⟨hA, hC, hc⟩)
    · exact ⟨hA, hB.mono subset_union_left, fun hcs => hc (cs_mono_right hcs subset_union_left)⟩
    · exact ⟨hA, hC.mono subset_union_right, fun hcs => hc (cs_mono_right hcs subset_union_right)⟩

/-- Engelking 8.4.4. For a Tychonoff space `X` and points `x`, `y`, the singletons `{x}` and `{y}` are related by
`proxNotCompletelySeparated` iff `x = y` (axiom (P3)). -/
theorem tychonoff_proxNotCompletelySeparated_singleton {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X)
    (x y : X) :
    proxNotCompletelySeparated {x} {y} ↔ x = y := by
  obtain ⟨hT1, hsep⟩ := hX
  constructor
  · intro h
    by_contra hxy
    obtain ⟨f, hf, hfx, hfy⟩ := hsep x {y} isClosed_singleton (fun hm => hxy (Set.mem_singleton_iff.mp hm))
    exact h.2.2 ⟨f, hf, fun z hz => by rw [Set.mem_singleton_iff.mp hz]; exact hfx,
      fun z hz => hfy z hz⟩
  · rintro rfl
    refine ⟨Set.singleton_nonempty x, Set.singleton_nonempty x, ?_⟩
    rintro ⟨f, _, h0, h1⟩
    have a := h0 x rfl
    have b := h1 x rfl
    exact zero_ne_one (a.symm.trans b)

/-- Engelking 8.4.4. For a Tychonoff space `X`, the empty set is not related by `proxNotCompletelySeparated`
to the whole space `X` (axiom (P4)). -/
theorem tychonoff_proxNotCompletelySeparated_empty_univ {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X) :
    ¬ proxNotCompletelySeparated (∅ : Set X) univ := by
  have _ := hX
  intro h
  exact h.1.ne_empty rfl

/-- Engelking 8.4.4. For a Tychonoff space `X`, if `A` and `B` are not related by `proxNotCompletelySeparated`, then
there are `C`, `D` with `A` not related to `C`, `B` not related to `D`, and `C ∪ D = X` (axiom (P5)). The sets `C` and
`D` are built from a separating function, by taking the preimages of `[1/2, 1]` and `[0, 1/2]`. -/
theorem tychonoff_proxNotCompletelySeparated_remote_split {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X)
    (A B : Set X) (h : ¬ proxNotCompletelySeparated A B) :
    ∃ C D : Set X, ¬ proxNotCompletelySeparated A C ∧ ¬ proxNotCompletelySeparated B D ∧ C ∪ D = univ := by
  have _ := hX
  by_cases hA : A.Nonempty
  · by_cases hB : B.Nonempty
    · obtain ⟨f, hf, h0, h1⟩ := cs_of_not_prox hA h
      have hfB : CompletelySeparated B {x | (1 / 2 : ℝ) ≤ ((unitInterval.symm (f x) : unitInterval) : ℝ)} :=
        cs_half B (fun x => unitInterval.symm (f x)) (unitInterval.continuous_symm.comp hf) (fun x hx => by
          simp only [h1 x hx, unitInterval.symm_one])
      refine ⟨{x | (1 / 2 : ℝ) ≤ (f x : ℝ)}, {x | (1 / 2 : ℝ) ≤ ((unitInterval.symm (f x) : unitInterval) : ℝ)},
        fun h' => ?_, fun h' => ?_, ?_⟩
      · exact h'.2.2 (cs_half A f hf h0)
      · exact h'.2.2 hfB
      · apply Set.eq_univ_of_forall
        intro x
        by_cases hx : (1 / 2 : ℝ) ≤ (f x : ℝ)
        · exact Or.inl hx
        · right
          have hx' : (f x : ℝ) < 1 / 2 := lt_of_not_ge hx
          show (1 / 2 : ℝ) ≤ ((unitInterval.symm (f x) : unitInterval) : ℝ)
          rw [unitInterval.coe_symm_eq]
          linarith
    · rw [Set.not_nonempty_iff_eq_empty] at hB
      refine ⟨∅, univ, fun h' => h'.2.1.ne_empty rfl, fun h' => ?_, Set.empty_union univ⟩
      exact h'.1.ne_empty hB
  · rw [Set.not_nonempty_iff_eq_empty] at hA
    refine ⟨univ, ∅, fun h' => h'.1.ne_empty hA, fun h' => h'.2.1.ne_empty rfl, Set.union_empty univ⟩

/-- Engelking 8.4.4. For a Tychonoff space `X`, the relation `proxNotCompletelySeparated` is a proximity on `X`,
that is, it satisfies the axioms (P1) to (P5). -/
theorem isProximity_proxNotCompletelySeparated_of_tychonoff {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) :
    IsProximity (proxNotCompletelySeparated (X := X)) :=
  { symm := fun A B h => tychonoff_proxNotCompletelySeparated_symm hX A B h
    union_right := fun A B C => tychonoff_proxNotCompletelySeparated_union_right hX A B C
    singleton := fun x y => tychonoff_proxNotCompletelySeparated_singleton hX x y
    empty_remote := tychonoff_proxNotCompletelySeparated_empty_univ hX
    remote_split := fun A B h => tychonoff_proxNotCompletelySeparated_remote_split hX A B h }

/-- Engelking 8.4.4. For a Tychonoff space `X` and a proximity `δ` given by `proxNotCompletelySeparated`, the topology
induced by `δ` is the original topology of `X`: a set is open for the induced topology iff it is open in `X`. -/
theorem proxTopology_proxNotCompletelySeparated_isOpen_iff {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X)
    (hδ : IsProximity (proxNotCompletelySeparated (X := X))) :
    ∀ G : Set X, @IsOpen X (proxTopology hδ) G ↔ IsOpen G := by
  intro G
  rw [isOpen_proxTopology_iff hδ, proxClosure_eq_closure hX, closure_eq_iff_isClosed, isClosed_compl_iff]

end Engelking

end I8_4_4

section I8_4_10

open Set Topology
namespace Engelking

universe u

/-- The relation "the closures meet" is a proximity on a compact (Hausdorff) space. Its (P3) clause uses
that singletons are closed. -/
private lemma closeRel_isProximity {X : Type u} [TopologicalSpace X] [T2Space X] [CompactSpace X] :
    IsProximity (fun A B : Set X => (closure A ∩ closure B).Nonempty) where
  symm := by
    rintro A B ⟨x, hA, hB⟩
    exact ⟨x, hB, hA⟩
  union_right := by
    intro A B C
    constructor
    · rintro ⟨x, hA, hx⟩
      rw [closure_union] at hx
      rcases hx with hB | hC
      · exact Or.inl ⟨x, hA, hB⟩
      · exact Or.inr ⟨x, hA, hC⟩
    · rintro (⟨x, hA, hB⟩ | ⟨x, hA, hC⟩)
      · exact ⟨x, hA, by rw [closure_union]; exact Or.inl hB⟩
      · exact ⟨x, hA, by rw [closure_union]; exact Or.inr hC⟩
  singleton := by
    intro x y
    have hc : ∀ a : X, closure ({a} : Set X) = {a} := fun a => isClosed_singleton.closure_eq
    show (closure {x} ∩ closure {y}).Nonempty ↔ x = y
    rw [hc, hc]
    constructor
    · rintro ⟨z, hz1, hz2⟩
      exact (Set.mem_singleton_iff.1 hz1).symm.trans (Set.mem_singleton_iff.1 hz2)
    · rintro rfl
      exact ⟨x, rfl, rfl⟩
  empty_remote := by
    show ¬ (closure (∅ : Set X) ∩ closure univ).Nonempty
    rw [closure_empty, Set.empty_inter]
    exact Set.not_nonempty_empty
  remote_split := by
    intro A B h
    have h' : ¬ (closure A ∩ closure B).Nonempty := h
    have hd : Disjoint (closure A) (closure B) :=
      Set.disjoint_iff_inter_eq_empty.2 (Set.not_nonempty_iff_eq_empty.1 h')
    obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ := normal_separation isClosed_closure isClosed_closure hd
    refine ⟨Uᶜ, Vᶜ, ?_, ?_, ?_⟩
    · show ¬ (closure A ∩ closure Uᶜ).Nonempty
      rw [(isClosed_compl_iff.2 hU).closure_eq]
      rintro ⟨x, hxA, hxU⟩
      exact hxU (hAU hxA)
    · show ¬ (closure B ∩ closure Vᶜ).Nonempty
      rw [(isClosed_compl_iff.2 hV).closure_eq]
      rintro ⟨x, hxB, hxV⟩
      exact hxV (hBV hxB)
    · rw [← Set.compl_inter, Set.disjoint_iff_inter_eq_empty.1 hUV, Set.compl_empty]

/-- For the closure relation, the closure operator (4) is the topological closure (uses T1). -/
private lemma proxClosure_closeRel {X : Type u} [TopologicalSpace X] [T1Space X] (A : Set X) :
    proxClosure (fun A B : Set X => (closure A ∩ closure B).Nonempty) A = closure A := by
  ext x
  show (closure {x} ∩ closure A).Nonempty ↔ x ∈ closure A
  rw [show closure ({x} : Set X) = {x} from isClosed_singleton.closure_eq]
  exact Set.singleton_inter_nonempty

/-- If a proximity `δ` induces the topology of `X`, its closure operator (4) is the topological closure. -/
private lemma proxClosure_eq_closure_of_topology {X : Type u} [tX : TopologicalSpace X]
    {δ : Set X → Set X → Prop} (hδ : IsProximity δ)
    (hopen : ∀ G : Set X, @IsOpen X (proxTopology hδ) G ↔ IsOpen G) (A : Set X) :
    proxClosure δ A = closure A := by
  have heq : proxTopology hδ = tX := TopologicalSpace.ext (funext fun G => propext (hopen G))
  have h := closure_proxTopology_eq hδ A
  rw [heq] at h
  exact h.symm

/-- Disjoint closed sets are remote for any proximity whose closure operator is the topological one. -/
private lemma remote_of_disjoint_closed {X : Type u} [TopologicalSpace X] [CompactSpace X]
    {δ : Set X → Set X → Prop} (hδ : IsProximity δ) (hcl : ∀ A : Set X, proxClosure δ A = closure A)
    {F G : Set X} (hF : IsClosed F) (hG : IsClosed G) (hFG : Disjoint F G) : ¬ δ F G := by
  classical
  have hpt : ∀ x : X, ∃ V : Set X, IsOpen V ∧ ¬ δ G V ∧ (x ∈ F → x ∈ V) := by
    intro x
    by_cases hxF : x ∈ F
    · have hxG : x ∉ G := fun hxG => Set.disjoint_left.1 hFG hxF hxG
      have hnot : ¬ δ {x} G := by
        intro h
        have h' : x ∈ proxClosure δ G := h
        rw [hcl, hG.closure_eq] at h'
        exact hxG h'
      obtain ⟨P, Q, hP, hQ, hPQ⟩ := (hδ.remote_split_iff_strong {x} G).1 hnot
      refine ⟨(closure Q)ᶜ, isOpen_compl_iff.2 isClosed_closure, ?_, fun _ => ?_⟩
      · intro h
        exact hQ (hδ.mono_right h (Set.compl_subset_compl.2 subset_closure))
      · intro hxcl
        have h1 : x ∈ proxClosure δ Q := by rw [hcl]; exact hxcl
        have h2 : δ {x} Q := h1
        have hQP : Q ⊆ Pᶜ := fun y hyQ hyP =>
          Set.eq_empty_iff_forall_notMem.1 hPQ y ⟨hyP, hyQ⟩
        exact hP (hδ.mono_right h2 hQP)
    · refine ⟨∅, isOpen_empty, ?_, fun h => absurd h hxF⟩
      intro h
      exact hδ.empty_remote_left G (hδ.symm _ _ h)
  choose V hVo hVn hVx using hpt
  obtain ⟨t, ht⟩ := hF.isCompact.elim_finite_subcover V hVo
    (fun x hx => Set.mem_iUnion.2 ⟨x, hVx x hx⟩)
  have key : ∀ s : Finset X, ¬ δ G (⋃ i ∈ s, V i) := by
    intro s
    refine Finset.induction_on s ?_ ?_
    · intro h
      have e : (⋃ i ∈ (∅ : Finset X), V i) = ∅ := by simp
      rw [e] at h
      exact hδ.empty_remote_left G (hδ.symm _ _ h)
    · intro a s _ ih h
      rw [Finset.set_biUnion_insert] at h
      rcases (hδ.union_right G (V a) _).1 h with h1 | h2
      · exact hVn a h1
      · exact ih h2
  intro h
  exact key t (hδ.symm _ _ (hδ.mono_left h ht))

/-- Engelking 8.4.10. On a compact space `X`, the relation "`A` and `B` are close when their closures meet"
is a proximity on the set `X` that induces the given topology of `X`. -/
theorem isProximityOnSpace_closure_inter_nonempty {X : Type u} [TopologicalSpace X] (hX : IsCompactSpace X) :
    IsProximityOnSpace X (fun A B : Set X => (closure A ∩ closure B).Nonempty) := by
  have : T2Space X := (isCompactSpace_iff.1 hX).1
  have : CompactSpace X := (isCompactSpace_iff.1 hX).2
  refine ⟨closeRel_isProximity (X := X), fun G => ?_⟩
  rw [isOpen_proxTopology_iff (closeRel_isProximity (X := X)), proxClosure_closeRel,
    closure_eq_iff_isClosed, isClosed_compl_iff]

/-- Engelking 8.4.10. On a compact space `X`, every proximity on `X` that induces the given topology of `X`
is the relation "`A` and `B` are close when their closures meet". -/
theorem eq_closure_inter_nonempty_of_isProximityOnSpace {X : Type u} [TopologicalSpace X] (hX : IsCompactSpace X)
    {δ : Set X → Set X → Prop} (hδ : IsProximityOnSpace X δ) :
    δ = (fun A B : Set X => (closure A ∩ closure B).Nonempty) := by
  have : CompactSpace X := (isCompactSpace_iff.1 hX).2
  obtain ⟨hp, hopen⟩ := hδ
  have hcl := proxClosure_eq_closure_of_topology hp hopen
  funext A B
  show δ A B = (closure A ∩ closure B).Nonempty
  apply propext
  constructor
  · intro h
    by_contra hc
    have hd : Disjoint (closure A) (closure B) :=
      Set.disjoint_iff_inter_eq_empty.2 (Set.not_nonempty_iff_eq_empty.1 hc)
    exact remote_of_disjoint_closed hp hcl isClosed_closure isClosed_closure hd
      (hp.mono_right (hp.mono_left h subset_closure) subset_closure)
  · rintro ⟨x, hxA, hxB⟩
    have h1 : δ (closure A) (closure B) := hp.of_inter_nonempty ⟨x, hxA, hxB⟩
    by_contra hAB
    have h2 : ¬ δ B A := fun h => hAB (hp.symm _ _ h)
    have h3 := remote_proxClosure_of_remote hp A B h2
    rw [hcl] at h3
    have h4 : ¬ δ (closure A) B := fun h => h3 (hp.symm _ _ h)
    have h5 := remote_proxClosure_of_remote hp B (closure A) h4
    rw [hcl] at h5
    exact h5 h1

end Engelking

end I8_4_10

section I8_4_5

open Set Topology
namespace Engelking

universe u

/-! Helpers. Throughout, `proxOfUniformity U A B` says that every entourage `V ∈ U` meets `A × B`. -/

/-- An entourage of the diagonal is symmetric: `(x, y) ∈ V` gives `(y, x) ∈ V`. -/
private lemma swap_mem_of_isDiag_I8_4_5 {X : Type u} {V : Set (X × X)} (hV : IsDiagEntourage V) {p : X × X}
    (hp : p ∈ V) : p.swap ∈ V := by
  have h : p.swap ∈ SetRel.inv V := by
    simp only [SetRel.inv, mem_preimage]
    exact hp
  rw [hV.2] at h
  exact h

/-- Failing to be close gives an entourage whose intersection with `A × B` is empty. -/
private lemma exists_empty_of_not_prox {X : Type u} {U : Set (Set (X × X))} {A B : Set X}
    (h : ¬ proxOfUniformity U A B) : ∃ V ∈ U, V ∩ (A ×ˢ B) = ∅ := by
  unfold proxOfUniformity at h
  push Not at h
  obtain ⟨V, hV, hne⟩ := h
  exact ⟨V, hV, hne⟩

/-- An entourage `W ∈ U` that never meets `A × B` witnesses that `A` and `B` are remote. -/
private lemma not_prox_of_forall {X : Type u} {U : Set (Set (X × X))} {A B : Set X} {W : Set (X × X)}
    (hW : W ∈ U) (h : ∀ p ∈ W, p ∉ A ×ˢ B) : ¬ proxOfUniformity U A B := by
  intro hp
  obtain ⟨p, hpW, hpAB⟩ := hp W hW
  exact h p hpW hpAB

/-- Engelking 8.4.5. For a uniformity `U` on `X`, the relation `proxOfUniformity U` (sets `A` and `B` are close
when every entourage in `U` meets `A × B`) is a proximity on `X`. -/
theorem isProximity_proxOfUniformity {X : Type u} {U : Set (Set (X × X))} (hU : IsUniformity U) :
    IsProximity (proxOfUniformity U) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · -- (P1) symmetry, from the symmetry of entourages
    intro A B h V hV
    obtain ⟨p, hpV, hp⟩ := h V hV
    exact ⟨p.swap, swap_mem_of_isDiag_I8_4_5 (hU.diag V hV) hpV, hp.2, hp.1⟩
  · -- (P2) `A δ (B ∪ C)` iff `A δ B` or `A δ C`
    intro A B C
    constructor
    · intro h
      by_contra hn
      rw [not_or] at hn
      obtain ⟨V1, hV1, e1⟩ := exists_empty_of_not_prox hn.1
      obtain ⟨V2, hV2, e2⟩ := exists_empty_of_not_prox hn.2
      have hI := hU.inter V1 hV1 V2 hV2
      have hempty : (V1 ∩ V2) ∩ (A ×ˢ (B ∪ C)) = ∅ := by
        refine Set.eq_empty_iff_forall_notMem.2 ?_
        rintro p ⟨⟨h1, h2⟩, ha, hb | hc⟩
        · have hm : p ∈ V1 ∩ (A ×ˢ B) := ⟨h1, ha, hb⟩
          rw [e1] at hm
          exact Set.notMem_empty p hm
        · have hm : p ∈ V2 ∩ (A ×ˢ C) := ⟨h2, ha, hc⟩
          rw [e2] at hm
          exact Set.notMem_empty p hm
      exact (not_prox_of_forall hI (fun p hp hpAB => by
        have hm : p ∈ (V1 ∩ V2) ∩ (A ×ˢ (B ∪ C)) := ⟨hp, hpAB⟩
        rw [hempty] at hm
        exact Set.notMem_empty p hm)) h
    · rintro (h | h)
      · intro V hV
        obtain ⟨p, hpV, hp⟩ := h V hV
        exact ⟨p, hpV, hp.1, Set.subset_union_left (hp.2)⟩
      · intro V hV
        obtain ⟨p, hpV, hp⟩ := h V hV
        exact ⟨p, hpV, hp.1, Set.subset_union_right (hp.2)⟩
  · -- (P3) `{x} δ {y}` iff `x = y`
    intro x y
    constructor
    · intro h
      have hxy : (x, y) ∈ ⋂₀ U := by
        rw [mem_sInter]
        intro V hV
        obtain ⟨p, hpV, hp⟩ := h V hV
        have hp1 : p.1 = x := hp.1
        have hp2 : p.2 = y := hp.2
        have hpe : p = (x, y) := Prod.ext hp1 hp2
        rw [← hpe]
        exact hpV
      rw [hU.sInter_eq] at hxy
      exact hxy
    · rintro rfl V hV
      have hxV : (x, x) ∈ V := (hU.diag V hV).1 rfl
      exact ⟨(x, x), hxV, Set.mem_singleton x, Set.mem_singleton x⟩
  · -- (P4) `∅` is remote from `X`
    intro h
    obtain ⟨V, hV⟩ := hU.nonempty
    obtain ⟨p, _, hp⟩ := h V hV
    exact Set.notMem_empty _ hp.1
  · -- (P5) remoteness can be split by a cover
    intro A B h
    obtain ⟨V, hV, hVe⟩ := exists_empty_of_not_prox h
    obtain ⟨W, hW, hWV⟩ := hU.comp V hV
    refine ⟨{t | ∀ x ∈ A, (x, t) ∉ W}, {t | ∀ y ∈ B, (y, t) ∉ W}, ?_, ?_, ?_⟩
    · exact not_prox_of_forall hW (fun p hp hpAC => hpAC.2 p.1 hpAC.1 hp)
    · exact not_prox_of_forall hW (fun p hp hpBD => hpBD.2 p.1 hpBD.1 hp)
    · ext t
      simp only [mem_union, mem_ofPred_eq, mem_univ, iff_true]
      by_contra hn
      push Not at hn
      obtain ⟨⟨x, hxA, hxt⟩, ⟨y, hyB, hyt⟩⟩ := hn
      have hty : (t, y) ∈ W := swap_mem_of_isDiag_I8_4_5 (hU.diag W hW) hyt
      have hxy : (x, y) ∈ V := hWV ⟨t, hxt, hty⟩
      have hm : (x, y) ∈ V ∩ (A ×ˢ B) := ⟨hxy, hxA, hyB⟩
      rw [hVe] at hm
      exact Set.notMem_empty _ hm

/-- Engelking 8.4.5. Unfolding the definition: `A` is close to `B` for the proximity induced by a uniformity `U`
exactly when, for every entourage `V ∈ U`, there are points `x ∈ A` and `y ∈ B` with `(x, y) ∈ V`. -/
theorem proxOfUniformity_iff_forall_exists {X : Type u} {U : Set (Set (X × X))} (A B : Set X) :
    proxOfUniformity U A B ↔ ∀ V ∈ U, ∃ x ∈ A, ∃ y ∈ B, DistLT V x y := by
  constructor
  · intro h V hV
    obtain ⟨p, hpV, hp⟩ := h V hV
    exact ⟨p.1, hp.1, p.2, hp.2, hpV⟩
  · intro h V hV
    obtain ⟨x, hx, y, hy, hxy⟩ := h V hV
    exact ⟨(x, y), hxy, hx, hy⟩

/-- Engelking 8.4.5. The topology induced by the proximity `proxOfUniformity U` on `X` coincides with the topology
`topOfUniformity U hU` induced by the uniformity `U`. -/
theorem proxTopology_proxOfUniformity_eq_topOfUniformity {X : Type u} {U : Set (Set (X × X))}
    (hU : IsUniformity U) :
    proxTopology (isProximity_proxOfUniformity hU) = topOfUniformity U hU := by
  refine TopologicalSpace.ext (funext fun G => propext ?_)
  show proxClosure (proxOfUniformity U) Gᶜ = Gᶜ ↔ ∀ x ∈ G, ∃ V ∈ U, ballOf x V ⊆ G
  constructor
  · intro h x hx
    by_contra hn
    have hcl : x ∈ proxClosure (proxOfUniformity U) Gᶜ := by
      show ∀ V ∈ U, (V ∩ ({x} ×ˢ Gᶜ)).Nonempty
      intro V hV
      have hnV : ¬ ballOf x V ⊆ G := fun hsub => hn ⟨V, hV, hsub⟩
      obtain ⟨y, hyB, hyG⟩ := Set.not_subset.1 hnV
      exact ⟨(x, y), hyB, Set.mem_singleton x, hyG⟩
    rw [h] at hcl
    exact hcl hx
  · intro h
    refine Set.Subset.antisymm ?_ (subset_proxClosure (isProximity_proxOfUniformity hU) _)
    intro x hx
    by_contra hxG
    have hxG' : x ∈ G := not_not.1 hxG
    obtain ⟨V, hV, hsub⟩ := h x hxG'
    obtain ⟨⟨a, b⟩, hpV, ha, hb⟩ := hx V hV
    have hax : a = x := ha
    subst hax
    exact hb (hsub hpV)

end Engelking

end I8_4_5

section I8_4_7

open Set Topology
namespace Engelking

universe u

/-- If the remote-or-close relation of a proximity holds between a set and a finite union, it holds with one of
the pieces. -/
private lemma prox_exists_of_iUnion {X : Type u} {δ : Set X → Set X → Prop} (hδ : IsProximity δ) {ι : Type*}
    [Fintype ι] (F : ι → Set X) (E : Set X) (h : δ (⋃ i, F i) E) : ∃ i, δ (F i) E := by
  classical
  have key : ∀ s : Finset ι, δ (⋃ i ∈ s, F i) E → ∃ i ∈ s, δ (F i) E := by
    intro s
    induction s using Finset.induction_on with
    | empty =>
      intro h'
      rw [show (⋃ i ∈ (∅ : Finset ι), F i) = ∅ by simp] at h'
      exact absurd h' (hδ.empty_remote_left E)
    | insert a s ha ih =>
      intro h'
      rw [Finset.set_biUnion_insert] at h'
      rcases (hδ.union_right E (F a) _).1 (hδ.symm _ _ h') with h1 | h2
      · exact ⟨a, Finset.mem_insert_self _ _, hδ.symm _ _ h1⟩
      · obtain ⟨i, hi, hi'⟩ := ih (hδ.symm _ _ h2)
        exact ⟨i, Finset.mem_insert_of_mem hi, hi'⟩
  obtain ⟨i, _, hi⟩ := key Finset.univ (by
    rw [show (⋃ i ∈ (Finset.univ : Finset ι), F i) = ⋃ i, F i by simp]
    exact h)
  exact ⟨i, hi⟩

/-- Engelking 8.4.7. For a proximity `δ` on `X` and sets `A`, `B ⊆ X`, we have `A δ B` if and only if every
finite `δ`-uniform cover `{A_i}_{i=1}^k` of `X` has a member `A_j` meeting both `A` and `B`. -/
theorem proximity_iff_forall_deltaUniformCover {X : Type u} {δ : Set X → Set X → Prop}
    (hδ : IsProximity δ) (A B : Set X) :
    δ A B ↔ ∀ (k : ℕ) (Ai : Fin k → Set X), IsDeltaUniformCover δ Ai →
      ∃ j : Fin k, (A ∩ Ai j).Nonempty ∧ (B ∩ Ai j).Nonempty := by
  constructor
  · intro h k Ai hcov
    unfold IsDeltaUniformCover at hcov
    obtain ⟨_, Bc, hBcov, hBA⟩ := hcov
    by_contra hno
    -- The star of `A` in the strong-inclusion cover `Bc`, and its counterpart `D` in `Ai`.
    let G : Fin k → Set X := fun j => {x | (A ∩ Ai j).Nonempty ∧ x ∈ Ai j}
    let F : Fin k → Set X := fun j => {x | (A ∩ Ai j).Nonempty ∧ x ∈ Bc j}
    let D : Set X := ⋃ j, G j
    have hBD : B ⊆ Dᶜ := by
      intro x hxB hxD
      obtain ⟨j, hj⟩ : ∃ j, x ∈ G j := Set.mem_iUnion.1 hxD
      have hj' : (A ∩ Ai j).Nonempty ∧ x ∈ Ai j := hj
      exact hno ⟨j, hj'.1, x, hxB, hj'.2⟩
    have hAsub : A ⊆ ⋃ j, F j := by
      intro a ha
      have hmem : a ∈ ⋃ j, Bc j := by rw [hBcov]; exact Set.mem_univ a
      obtain ⟨j, hj⟩ : ∃ j, a ∈ Bc j := Set.mem_iUnion.1 hmem
      have hai : a ∈ Ai j := StronglyContained.subset hδ (hBA j) hj
      exact Set.mem_iUnion.2 ⟨j, show (A ∩ Ai j).Nonempty ∧ a ∈ Bc j from ⟨⟨a, ha, hai⟩, hj⟩⟩
    have hFG : ∀ j, ¬ δ (F j) Dᶜ := by
      intro j hF
      by_cases hP : (A ∩ Ai j).Nonempty
      · have hsub : F j ⊆ Bc j := fun x hx => (show (A ∩ Ai j).Nonempty ∧ x ∈ Bc j from hx).2
        have h1 : StronglyContained δ (F j) (Ai j) :=
          StronglyContained.mono hδ (hBA j) hsub subset_rfl
        have h1' : ¬ δ (F j) (Ai j)ᶜ := h1
        have hDA : Ai j ⊆ D := fun x hx =>
          Set.mem_iUnion.2 ⟨j, show (A ∩ Ai j).Nonempty ∧ x ∈ Ai j from ⟨hP, hx⟩⟩
        exact h1' (hδ.mono_right hF (Set.compl_subset_compl.2 hDA))
      · have hempty : F j = ∅ := by
          ext x
          constructor
          · intro hx
            exact absurd (show (A ∩ Ai j).Nonempty ∧ x ∈ Bc j from hx).1 hP
          · intro hx
            exact absurd hx (Set.notMem_empty x)
        rw [hempty] at hF
        exact hδ.empty_remote_left _ hF
    have hA' : δ (⋃ j, F j) Dᶜ := hδ.mono_left (hδ.mono_right h hBD) hAsub
    obtain ⟨j, hj⟩ := prox_exists_of_iUnion hδ F Dᶜ hA'
    exact hFG j hj
  · intro h
    by_contra hnot
    obtain ⟨S, T, hAS, hBT, hST⟩ := (hδ.remote_split_iff_strong A B).1 hnot
    have hAB : A ∩ B = ∅ := by
      by_contra hne
      exact hnot (hδ.of_inter_nonempty (Set.ne_empty_iff_nonempty.1 hne))
    have hcov : IsDeltaUniformCover δ ![Aᶜ, Bᶜ] := by
      refine ⟨?_, ![Sᶜ, Tᶜ], ?_, ?_⟩
      · apply Set.eq_univ_of_forall
        intro x
        by_cases hx : x ∈ A
        · have hxB : x ∉ B := fun hB => (Set.eq_empty_iff_forall_notMem.1 hAB) x ⟨hx, hB⟩
          exact Set.mem_iUnion.2 ⟨1, show x ∈ Bᶜ from hxB⟩
        · exact Set.mem_iUnion.2 ⟨0, show x ∈ Aᶜ from hx⟩
      · apply Set.eq_univ_of_forall
        intro x
        by_cases hx : x ∈ S
        · have hxT : x ∉ T := fun hT => (Set.eq_empty_iff_forall_notMem.1 hST) x ⟨hx, hT⟩
          exact Set.mem_iUnion.2 ⟨1, show x ∈ Tᶜ from hxT⟩
        · exact Set.mem_iUnion.2 ⟨0, show x ∈ Sᶜ from hx⟩
      · intro i
        fin_cases i
        · exact StronglyContained.compl hδ hAS
        · exact StronglyContained.compl hδ hBT
    have key : ∀ j : Fin 2, ¬ ((A ∩ ![Aᶜ, Bᶜ] j).Nonempty ∧ (B ∩ ![Aᶜ, Bᶜ] j).Nonempty) := by
      rintro j ⟨⟨x, hxA, hxU⟩, ⟨y, hyB, hyU⟩⟩
      fin_cases j
      · exact (show x ∈ Aᶜ from hxU) hxA
      · exact (show y ∈ Bᶜ from hyU) hyB
    obtain ⟨j, hj⟩ := h 2 ![Aᶜ, Bᶜ] hcov
    exact key j hj

end Engelking

end I8_4_7

section I8_4_D_SI4prime

open Set Topology
namespace Engelking

universe u

/-- Engelking 8.4.D.SI4prime. For a proximity `δ` on `X`, the strong-inclusion property (SI4) is
equivalent to its intersection form: given (SI1) and De Morgan's laws, the statement "strong
containment is preserved by finite unions" holds exactly when "strong containment is preserved by
finite intersections" holds. -/
theorem stronglyContained_union_iff_inter {X : Type u} {δ : Set X → Set X → Prop} (hδ : IsProximity δ) :
    (∀ A₁ A₂ B₁ B₂ : Set X, StronglyContained δ A₁ B₁ → StronglyContained δ A₂ B₂ →
      StronglyContained δ (A₁ ∪ A₂) (B₁ ∪ B₂)) ↔
    (∀ A₁ A₂ B₁ B₂ : Set X, StronglyContained δ A₁ B₁ → StronglyContained δ A₂ B₂ →
      StronglyContained δ (A₁ ∩ A₂) (B₁ ∩ B₂)) := by
  -- Complementing both hypotheses (SI1) and both conclusions turns one form into the other,
  -- via De Morgan's laws.
  constructor
  · intro H A₁ A₂ B₁ B₂ h₁ h₂
    have h := H _ _ _ _ (h₁.compl hδ) (h₂.compl hδ)
    have h' := h.compl hδ
    simpa only [Set.compl_union, compl_compl] using h'
  · intro H A₁ A₂ B₁ B₂ h₁ h₂
    have h := H _ _ _ _ (h₁.compl hδ) (h₂.compl hδ)
    have h' := h.compl hδ
    simpa only [Set.compl_inter, compl_compl] using h'

end Engelking

end I8_4_D_SI4prime

section I8_4_D_SI5

open Set Topology
namespace Engelking

universe u

/-- Closure (4) does not make a set close to a point that was remote from it: if `A` is remote from `S`,
then `A` is remote from `S̅`. This is the content of formula (5) in the form we need. -/
private theorem not_proxClosure_of_not {X : Type u} {δ : Set X → Set X → Prop} (hδ : IsProximity δ)
    {A S : Set X} (h : ¬ δ A S) : ¬ δ A (proxClosure δ S) := by
  obtain ⟨C, D, hAC, hSD, hCD⟩ := hδ.remote_split A S h
  intro hA
  apply hAC
  refine hδ.mono_right hA ?_
  intro y hy
  by_contra hyC
  have hyD : y ∈ D := by
    have hy' : y ∈ C ∪ D := by
      rw [hCD]
      exact mem_univ y
    rcases hy' with h1 | h2
    · exact absurd h1 hyC
    · exact h2
  apply hSD
  exact hδ.symm _ _ (hδ.mono_left hy (singleton_subset_iff.2 hyD))

/-- Engelking 8.4.D.SI5. For a proximity `δ` on `X`, if `A` is strongly contained in `B` (`A ≪ B`),
then there is an open set `C` (open in the topology induced by `δ`) with `A ≪ C`, `C ⊆ C̅` and `C̅ ≪ B`.
Here `C̅` is the closure operator (4) of the proximity. -/
theorem exists_isOpen_stronglyContained_closure_stronglyContained {X : Type u}
    {δ : Set X → Set X → Prop} (hδ : IsProximity δ) {A B : Set X}
    (h : StronglyContained δ A B) :
    ∃ C : Set X, @IsOpen X (proxTopology hδ) C ∧ StronglyContained δ A C ∧
      C ⊆ proxClosure δ C ∧ StronglyContained δ (proxClosure δ C) B := by
  -- (P5') applied to `A` and `Bᶜ`: `A ≪ P`, `Bᶜ ≪ Q`, `P ∩ Q = ∅`.
  obtain ⟨P, Q, hAP, hBQ, hPQ⟩ := (hδ.remote_split_iff_strong A Bᶜ).1 h
  have hAP' : ¬ δ A Pᶜ := hAP
  have hBQ' : ¬ δ Bᶜ Qᶜ := hBQ
  -- `C` is the interior of `P`, written as the complement of the closure of `Pᶜ`.
  have hPQsub : P ⊆ Qᶜ := fun y hy hyQ =>
    (Set.eq_empty_iff_forall_notMem.1 hPQ) y ⟨hy, hyQ⟩
  -- `P` is remote from `Bᶜ`, since `P ⊆ Qᶜ` and `Bᶜ ≪ Q`.
  have hPB : ¬ δ P Bᶜ := fun hPBc =>
    hBQ' (hδ.symm _ _ (hδ.mono_left hPBc hPQsub))
  have hCP : (proxClosure δ Pᶜ)ᶜ ⊆ P := by
    intro x hx
    by_contra hxP
    exact hx (subset_proxClosure hδ Pᶜ hxP)
  have hCB : ¬ δ (proxClosure δ Pᶜ)ᶜ Bᶜ := fun hC => hPB (hδ.mono_left hC hCP)
  refine ⟨(proxClosure δ Pᶜ)ᶜ, ?_, ?_, subset_proxClosure hδ _, ?_⟩
  · -- openness: the closure of `Pᶜ` is closed
    show proxClosure δ (proxClosure δ Pᶜ)ᶜᶜ = (proxClosure δ Pᶜ)ᶜᶜ
    rw [compl_compl]
    refine Set.Subset.antisymm ?_ (subset_proxClosure hδ _)
    intro x hx
    by_contra hxK
    exact not_proxClosure_of_not (A := {x}) (S := Pᶜ) hδ hxK hx
  · -- `A ≪ C`, i.e. `A` is remote from the closure of `Pᶜ`
    show ¬ δ A (proxClosure δ Pᶜ)ᶜᶜ
    rw [compl_compl]
    exact not_proxClosure_of_not hδ hAP'
  · -- `C̅ ≪ B`
    have hBC : ¬ δ Bᶜ (proxClosure δ Pᶜ)ᶜ := fun h' => hCB (hδ.symm _ _ h')
    have hBCl : ¬ δ Bᶜ (proxClosure δ (proxClosure δ Pᶜ)ᶜ) :=
      not_proxClosure_of_not hδ hBC
    exact fun h' => hBCl (hδ.symm _ _ h')

end Engelking

end I8_4_D_SI5
