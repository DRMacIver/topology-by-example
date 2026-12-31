/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17
import all TopologyByExample.OpenProblems.Resolved.ProductExtension
import all TopologyByExample.OpenProblems.Resolved.ProductPrefixes
import Mathlib.Topology.PartitionOfUnity
import Mathlib.Tactic

/-!
# Continuous extensions with a stratifiable factor

Stratifiability supplies locally finite partitions of unity with prescribed
centres. Near each point, all centres used by sufficiently late partitions
belong to any given neighbourhood. Extending at the centres thus gives
successively better approximations, which continuous majorants combine
into uniform approximations.

The neighbourhoods that control the centres are close to those in
`TopologyByExample.OpenProblems.Resolved.YamazakiStrat`, by Evgenii Pavlov.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.ProductExtension

open Opit2Ch01To17

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

private structure Strata (Y : Type) [TopologicalSpace Y] where
  G : ℕ → Set Y → Set Y
  good : ∀ n U, IsOpen U → IsOpen (G n U) ∧ closure (G n U) ⊆ U
  cover : ∀ U, IsOpen U → ⋃ n, G n U = U
  mono : ∀ n U V, IsOpen U → IsOpen V → U ⊆ V → G n U ⊆ G n V

namespace Strata

variable (s : Strata Y)

include s in
private theorem hausdorff [T1Space Y] : T2Space Y := by
  refine ⟨fun x y h ↦ ?_⟩
  have hx : x ∈ ({y} : Set Y)ᶜ := h
  obtain ⟨n, hn⟩ := mem_iUnion.mp (show x ∈ ⋃ n, s.G n {y}ᶜ by
    rw [s.cover _ isClosed_singleton.isOpen_compl]; exact hx)
  have hg := s.good n _ (isClosed_singleton (x := y)).isOpen_compl
  exact ⟨_, _, hg.1, isClosed_closure.isOpen_compl, hn, fun hy ↦ hg.2 hy rfl,
    disjoint_left.mpr fun _ hu hv ↦ hv (subset_closure hu)⟩

include s in
private theorem paracompact : ParacompactSpace Y := by
  classical
  constructor
  intro ι U ho hc
  let : LinearOrder ι := WellOrderingRel.isWellOrder.linearOrder
  have wf : WellFounded (fun i j : ι ↦ i < j) := WellOrderingRel.isWellOrder.wf
  let P (i : ι) := ⋃ j < i, U j
  have po (i) : IsOpen (P i) := isOpen_iUnion fun j ↦ isOpen_iUnion fun _ ↦ ho j
  let D (n : ℕ) (i : ι) := s.G n (U i) \ closure (s.G n (P i))
  have dop (n i) : IsOpen (D n i) := (s.good n _ (ho i)).1.sdiff isClosed_closure
  have dh (n i) : D n i ⊆ U i := fun _ h ↦ (s.good n _ (ho i)).2 (subset_closure h.1)
  have dc (y : Y) : ∃ n i, y ∈ D n i := by
    obtain ⟨i, hi, hmin⟩ := wf.has_min {i | y ∈ U i}
      (mem_iUnion.mp (show y ∈ ⋃ i, U i by rw [hc]; trivial))
    obtain ⟨n, hn⟩ := mem_iUnion.mp (show y ∈ ⋃ n, s.G n (U i) by rw [s.cover _ (ho i)]; exact hi)
    refine ⟨n, i, hn, fun h ↦ ?_⟩
    obtain ⟨j, hj, hy⟩ := mem_iUnion₂.mp ((s.good n _ (po i)).2 h)
    exact hmin j hy hj
  have dd (n i j) (h : i < j) : Disjoint (D n i) (D n j) :=
    disjoint_left.mpr fun _ hi hj ↦ hj.2 (subset_closure
      (s.mono n _ _ (ho i) (po j) (subset_iUnion₂_of_subset i h Subset.rfl) hi.1))
  let T n := ⋃ i, D n i
  have ht (n) : IsOpen (T n) := isOpen_iUnion (dop n)
  let V (n : ℕ) (i : ι) := D n.unpair.1 i ∩ s.G n.unpair.2 (T n.unpair.1)
  have vo (n i) : IsOpen (V n i) := (dop _ _).inter (s.good _ _ (ht _)).1
  have vl (n) : LocallyFinite (V n) := by
    intro y
    by_cases hy : y ∈ T n.unpair.1
    · obtain ⟨i, hi⟩ := mem_iUnion.mp hy
      refine ⟨D _ i, (dop _ i).mem_nhds hi, (finite_singleton i).subset ?_⟩
      rintro j ⟨z, ⟨hz, -⟩, hzi⟩
      exact le_antisymm (le_of_not_gt fun h ↦ disjoint_left.mp (dd _ _ _ h) hzi hz)
        (le_of_not_gt fun h ↦ disjoint_left.mp (dd _ _ _ h) hz hzi)
    have hg := s.good n.unpair.2 _ (ht n.unpair.1)
    refine ⟨_, isClosed_closure.isOpen_compl.mem_nhds (mt (@hg.2 y) hy),
      (finite_empty (α := ι)).subset ?_⟩
    rintro j ⟨z, ⟨-, hz⟩, hzc⟩
    exact (hzc (subset_closure hz)).elim
  let R n := ⋃ i, V n i
  have ro (n) : IsOpen (R n) := isOpen_iUnion (vo n)
  have rc (y : Y) : ∃ n, y ∈ R n := by
    obtain ⟨j, i, hi⟩ := dc y
    have hy : y ∈ T j := mem_iUnion.mpr ⟨i, hi⟩
    obtain ⟨k, hk⟩ := mem_iUnion.mp (show y ∈ ⋃ k, s.G k (T j) by rw [s.cover _ (ht j)]; exact hy)
    exact ⟨Nat.pair j k, mem_iUnion.mpr ⟨i, by simp [V, hi, hk]⟩⟩
  let C (n : ℕ) := ⋃ j < n, ⋃ k ≤ n, closure (s.G k (R j))
  have cc (n) : IsClosed (C n) := (finite_Iio n).isClosed_biUnion fun _ _ ↦
    (finite_Iic n).isClosed_biUnion fun _ _ ↦ isClosed_closure
  let W (z : ℕ × ι) := V z.1 z.2 \ C z.1
  refine ⟨_, W, fun z ↦ (vo _ _).sdiff (cc _), eq_univ_of_forall ?_, ?_,
    fun z ↦ ⟨z.2, fun _ hy ↦ dh _ _ hy.1.1⟩⟩
  · intro y
    obtain ⟨n, hn, hmin⟩ := wellFounded_lt.has_min {n | y ∈ R n} (rc y)
    obtain ⟨i, hi⟩ := mem_iUnion.mp hn
    refine mem_iUnion.mpr ⟨(n, i), hi, fun h ↦ ?_⟩
    obtain ⟨j, hj, hk⟩ := mem_iUnion₂.mp h
    obtain ⟨k, -, hz⟩ := mem_iUnion₂.mp hk
    exact hmin j ((s.good k _ (ro j)).2 hz) hj
  intro y
  obtain ⟨j, hj⟩ := rc y
  obtain ⟨k, hk⟩ := mem_iUnion.mp (show y ∈ ⋃ k, s.G k (R j) by rw [s.cover _ (ro j)]; exact hj)
  choose N hN hf using fun n ↦ vl n y
  let F := Iic (max j k)
  have hF : F.Finite := finite_Iic _
  refine ⟨s.G k (R j) ∩ ⋂ n ∈ F, N n, inter_mem ((s.good _ _ (ro j)).1.mem_nhds hk)
    ((biInter_mem hF).mpr fun n _ ↦ hN n), ?_⟩
  refine (hF.biUnion (fun n _ ↦ (hf n).image (Prod.mk n))).subset ?_
  rintro ⟨n, i⟩ ⟨z, ⟨hi, hnot⟩, hz, hz'⟩
  have hn : n ∈ F := le_of_not_gt fun h ↦ hnot (mem_iUnion₂.mpr
    ⟨j, (max_lt_iff.mp h).1, mem_iUnion₂.mpr ⟨k, (max_lt_iff.mp h).2.le, subset_closure hz⟩⟩)
  exact mem_iUnion₂.mpr ⟨n, hn, i, ⟨z, hi, mem_iInter₂.mp hz' n hn⟩, rfl⟩

private def region (n : ℕ) (y : Y) :=
  (⋃ j ≤ n, closure (s.G j {y}ᶜ))ᶜ

private theorem region_open (n y) : IsOpen (s.region n y) :=
  ((finite_Iic n).isClosed_biUnion fun _ _ ↦ isClosed_closure).isOpen_compl

private theorem regions [T1Space Y] (n) : Set.univ ⊆ ⋃ y, s.region n y := by
  intro y _
  refine mem_iUnion.mpr ⟨y, fun h ↦ ?_⟩
  obtain ⟨j, -, hj⟩ := mem_iUnion₂.mp h
  exact (s.good j _ isClosed_singleton.isOpen_compl).2 hj rfl

private theorem centre [T1Space Y] {n j : ℕ} (h : j ≤ n) {y z : Y}
    (hz : z ∈ s.region n y) {U : Set Y} (hu : IsOpen U) (hj : z ∈ s.G j U) : y ∈ U := by
  by_contra hy
  have hs : U ⊆ {y}ᶜ := fun t ht he ↦ hy ((show t = y from he) ▸ ht)
  exact hz (mem_iUnion₂.mpr ⟨j, h, subset_closure
    (s.mono _ _ _ hu isClosed_singleton.isOpen_compl hs hj)⟩)

end Strata

/-- Use a continuous majorant to turn local uniform approximation into
arbitrarily close uniform approximation on the entire subset. -/
private theorem extend_local {S : Set X} (he : IsUOmegaEmbedded S)
    (f : C(S, ℝ)) (hf : ∀ x, 0 ≤ f x) (g : ℕ → C(X, ℝ))
    (hg : ∀ x : S, ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ᶠ y in 𝓝 x, ∀ n ≥ N, |g n y.val - f y| ≤ ε) :
    ∃ G : C(X, ℝ), ∀ x : S, G x = f x := by
  apply exact_of_approx f
  intro ε hε
  let e (n : ℕ) : C(S, ℝ) :=
    ⟨fun y ↦ (2 * |g n y - f y| / ε - 1) * n, by fun_prop (disch := positivity)⟩
  obtain ⟨H, hH⟩ := envelope e fun x ↦ by
    obtain ⟨N, hn⟩ := hg x _ (half_pos hε)
    refine ⟨N, ?_⟩
    filter_upwards [hn] with y hy
    intro n h
    exact mul_nonpos_of_nonpos_of_nonneg
      (sub_nonpos.mpr ((div_le_one hε).mpr (by linarith [hy n h]))) (Nat.cast_nonneg _)
  obtain ⟨b, hb⟩ := he H
  let B : C(X, ℝ) := ⟨fun x ↦ |b x|, b.continuous.abs⟩
  let u (n : ℕ) : C(X, ℝ) := ⟨fun y ↦ weight B n y * g n y, by fun_prop⟩
  obtain ⟨v, hv⟩ := envelope u fun x ↦ by
    obtain ⟨N, hN⟩ := weight_loc B x
    refine ⟨N, ?_⟩
    filter_upwards [hN] with y hy
    intro n hn
    simp [u, hy n hn]
  refine ⟨v, fun x ↦ ?_⟩
  have estimate (n : ℕ) (hn : weight B n x.val ≠ 0) : |g n x - f x| ≤ ε := by
    by_contra! h
    apply (weight_lt B n x.val hn).not_ge
    apply le_trans _ (((hH x).2.1 n).trans ((hb x).trans (le_abs_self _)))
    have hh : (2 : ℝ) ≤ 2 * |g n x - f x| / ε := (le_div_iff₀ hε).mpr (by linarith)
    exact le_mul_of_one_le_left (Nat.cast_nonneg n)
      (show 1 ≤ 2 * |g n x - f x| / ε - 1 by linarith)
  rw [abs_le]
  constructor
  · obtain ⟨n, hn⟩ := weight_one B x.val (abs_nonneg _)
    have hvn := (hv x.val).2.1 n
    simp only [u, ContinuousMap.coe_mk, hn, one_mul] at hvn
    linarith [(abs_le.mp (estimate n (by simp [hn]))).1]
  apply sub_le_iff_le_add'.mpr
  have hpos : 0 ≤ f x + ε := add_nonneg (hf _) hε.le
  apply (hv x.val).2.2 _ hpos
  intro n
  simp only [u, ContinuousMap.coe_mk]
  by_cases hn : weight B n x.val = 0
  · rwa [hn, zero_mul]
  have hgn : g n x ≤ f x + ε := by linarith [(abs_le.mp (estimate n hn)).2]
  exact (mul_le_mul_of_nonneg_left hgn (weight_bound B n _).1).trans
    (mul_le_of_le_one_left hpos (weight_bound B n _).2)

namespace Strata

variable [T1Space Y] [Nonempty Y] (s : Strata Y)

private theorem weights (n : ℕ) :
    ∃ w : Y → C(Y, ℝ), LocallyFinite (fun y ↦ {z | w y z ≠ 0}) ∧
      (∀ y z, w y z ∈ Icc (0 : ℝ) 1) ∧ (∀ z, ∃ y, w y z = 1) ∧
      ∀ y z, w y z ≠ 0 → z ∈ s.region n y := by
  have := s.hausdorff
  have := s.paracompact
  obtain ⟨ρ, hr⟩ := PartitionOfUnity.exists_isSubordinate isClosed_univ _
    (s.region_open n) (s.regions n)
  obtain ⟨M, hm⟩ := maximum (fun i ↦ ρ i) ρ.locallyFinite ρ.nonneg
  have pos (z) : 0 < M z := by
    obtain ⟨i, hi⟩ := ρ.exists_pos (mem_univ z)
    exact hi.trans_le ((hm z).2 i)
  let w (y) : C(Y, ℝ) := ⟨fun z ↦ ρ y z / M z,
    (ρ y).continuous.div M.continuous fun _ ↦ (pos _).ne'⟩
  have nz (y z) (h : w y z ≠ 0) : ρ y z ≠ 0 := fun he ↦ h (by simp [w, he])
  refine ⟨w, ρ.locallyFinite.subset (fun y z ↦ nz y z), fun y z ↦
    ⟨div_nonneg (ρ.nonneg y z) (pos z).le, (div_le_one (pos z)).mpr ((hm z).2 y)⟩, ?_, ?_⟩
  · intro z
    obtain ⟨y, hy⟩ := (hm z).1
    exact ⟨y, by simp [w, ← hy, div_self (pos z).ne']⟩
  exact fun y z h ↦ hr y (subset_closure (nz y z h))

private theorem interpolate (n : ℕ) (g : Y → C(X, ℝ)) :
    ∃ F : C(X × Y, ℝ), ∀ (x : X) (y : Y) (a ε : ℝ), 0 ≤ a → 0 ≤ ε →
      (∀ z, y ∈ s.region n z → |g z x - a| ≤ ε) → |F (x, y) - a| ≤ ε := by
  obtain ⟨w, hl, hb, hw, hs⟩ := s.weights n
  let u (i) : C(X × Y, ℝ) := ⟨fun z ↦ w i z.2 * max 0 (g i z.1), by fun_prop⟩
  have hlf : LocallyFinite fun i ↦ {z | u i z ≠ 0} := by
    refine (hl.preimage_continuous continuous_snd).subset fun i z h ↦ ?_
    exact left_ne_zero_of_mul h
  obtain ⟨F, hf⟩ := maximum u hlf fun i z ↦ mul_nonneg (hb i z.2).1 (le_max_left _ _)
  refine ⟨F, fun x y a ε ha he h ↦ abs_le.mpr ⟨?_, ?_⟩⟩
  · obtain ⟨i, hi⟩ := hw y
    have hle := (hf (x, y)).2 i
    simp only [u, ContinuousMap.coe_mk, hi, one_mul] at hle
    linarith [(abs_le.mp (h i (hs i _ (hi.trans_ne one_ne_zero)))).1,
      le_max_right 0 (g i x)]
  obtain ⟨i, hi⟩ := (hf (x, y)).1
  rw [hi]
  by_cases hn : w i y = 0
  · simp only [u, ContinuousMap.coe_mk, hn, zero_mul]
    linarith
  have hle : max 0 (g i x) ≤ a + ε :=
    max_le (add_nonneg ha he) (by linarith [(abs_le.mp (h i (hs i _ hn))).2])
  have hu : u i (x, y) ≤ a + ε :=
    (mul_le_of_le_one_left (le_max_left _ _) (hb i y).2).trans hle
  linarith

include s in
private theorem lift_nonnegative {A : Set X} (ha : IsCEmbedded A)
    (he : IsUOmegaEmbedded (A ×ˢ (univ : Set Y)))
    (f : C(↥(A ×ˢ (univ : Set Y)), ℝ)) (hf : ∀ p, 0 ≤ f p) :
    ∃ g : C(X × Y, ℝ), ∀ p : ↥(A ×ˢ (univ : Set Y)), g p = f p := by
  let atCentre (y : Y) : C(A, ↥(A ×ˢ (univ : Set Y))) :=
    ⟨fun x ↦ ⟨(x.val, y), x.property, trivial⟩,
      (continuous_subtypeVal.prodMk continuous_const).subtype_mk _⟩
  choose g hg using fun y ↦ ha (f.comp (atCentre y))
  choose F hF using fun n ↦ s.interpolate n g
  apply extend_local he f hf F
  intro x ε hε
  have hnb := f.continuous.continuousAt (x := x) (Metric.ball_mem_nhds _ (half_pos hε))
  obtain ⟨W, hw, hs⟩ := (mem_nhds_subtype _ _ _).mp hnb
  obtain ⟨U, V, hu, hx, hv, hy, hsub⟩ := mem_nhds_prod_iff'.mp hw
  obtain ⟨j, hj⟩ := mem_iUnion.mp (show x.val.2 ∈ ⋃ j, s.G j V by rw [s.cover _ hv]; exact hy)
  refine ⟨j, ?_⟩
  filter_upwards [continuous_subtypeVal.continuousAt
    ((hu.prod (s.good _ _ hv).1).mem_nhds (show x.val ∈ U ×ˢ s.G j V from ⟨hx, hj⟩))]
    with p hp
  intro n hn
  apply hF n p.val.1 p.val.2 (f p) ε (hf p) hε.le
  intro z hz
  let a : A := ⟨p.val.1, p.property.1⟩
  have hp' : p ∈ Subtype.val ⁻¹' W :=
    hsub ⟨hp.1, (s.good _ _ hv).2 (subset_closure hp.2)⟩
  have hz' : atCentre z a ∈ Subtype.val ⁻¹' W := hsub ⟨hp.1, s.centre hn hz hv hp.2⟩
  have h₁ : dist (f p) (f x) < ε / 2 := hs hp'
  have h₂ : dist (f (atCentre z a)) (f x) < ε / 2 := hs hz'
  change |g z a.val - f p| ≤ ε
  rw [hg, ContinuousMap.comp_apply, ← Real.dist_eq]
  exact (dist_triangle_right _ _ (f x)).trans (by linarith)

end Strata

/-- For products with a stratifiable factor, extension on the first factor
and domination on the product suffice for unrestricted extension. -/
public theorem extend_stratifiable {A : Set X} (hy : IsStratifiableSpace Y)
    (ha : IsCEmbedded A) (he : IsUOmegaEmbedded (A ×ˢ (univ : Set Y))) :
    IsCEmbedded (A ×ˢ (univ : Set Y)) := by
  intro f
  rcases isEmpty_or_nonempty Y with h | h
  · exact ⟨0, fun x ↦ isEmptyElim x.val.2⟩
  obtain ⟨ht, G, hg, hc, hm⟩ := hy
  let s : Strata Y := ⟨G, hg, hc, hm⟩
  obtain ⟨p, hp⟩ := s.lift_nonnegative ha he (f ⊔ 0) (fun _ ↦ le_max_right _ _)
  obtain ⟨q, hq⟩ := s.lift_nonnegative ha he ((-f) ⊔ 0) (fun _ ↦ le_max_right _ _)
  refine ⟨p - q, fun x ↦ ?_⟩
  change p x.val - q x.val = f x
  rw [hp, hq]
  change max (f x) 0 - max (-(f x)) 0 = f x
  grind

/-- Ohta and Yamazaki's Question 7(i), TBE-OP-3071. -/
public theorem op3071 : OhtaYamazakiStratifiableUOmegaEmbeddedImpliesCStar := by
  intro X Y _ _ A _ hy ha he f _
  exact extend_stratifiable hy ha he f

end TopologyByExample.OpenProblems.Resolved.ProductExtension
