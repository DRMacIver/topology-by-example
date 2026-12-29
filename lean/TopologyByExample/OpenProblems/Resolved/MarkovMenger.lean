/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
import TopologyByExample.OpenProblems.Resolved.SelectionAndReals
import TopologyByExample.Theorems.MillerConsequencesFree
import TopologyByExample.Theorems.MengerProductReal
public import TopologyByExample.Theorems.ProjectiveLindelof
import TopologyByExample.Theorems.FreeSelectionWords
import TopologyByExample.Theorems.LeafBundle006
import Mathlib.Algebra.BigOperators.Finsupp.Basic
import Mathlib.Topology.MetricSpace.HausdorffDistance

/-!
# Menger selection and Markov equivalence

For each separable metrizable image M of Y, evaluate the free group on the
continuous real functions on M. Each generator from X gives a finite
combination of point evaluations, and the supports together cover M.
Isolate one point at a time by multiplying the functions by a continuous
factor with small support. Multiplicativity after normalization is a closed
condition away from a zero denominator, yielding countably many closed
subspaces of X whose continuous images cover M.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Cardinal Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.MarkovMenger

noncomputable section

open CoverGames Multiplicative

variable {X Y G M : Type} [TopologicalSpace X] [TopologicalSpace Y]
  [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [T2Space G]

/-- The universal property makes the generators generate algebraically. -/
private theorem all_mem {i : X → G} (hi : Continuous i) (hu : MarkovUniversal i)
    (H : Subgroup G) (hs : ∀ x, i x ∈ H) : ∀ g, g ∈ H := by
  let f (x : X) : H := ⟨i x, hs x⟩
  obtain ⟨q, ⟨hq, he⟩, -⟩ := hu H f (hi.subtype_mk _)
  have heq : H.subtype.comp q = MonoidHom.id G :=
    (hu G i hi).unique ⟨continuous_subtypeVal.comp hq, fun x ↦ by
      rw [MonoidHom.comp_apply, he]; rfl⟩ ⟨continuous_id, fun _ ↦ rfl⟩
  intro g
  have h : (q g).val = g := DFunLike.congr_fun heq g
  exact h ▸ (q g).property

section Characters

variable [TopologicalSpace M]

private abbrev Family (M G : Type) [TopologicalSpace M] [Group G] :=
  C(M, ℝ) → G →* Multiplicative ℝ

private def pair (c : M →₀ ℝ) (f : C(M, ℝ)) : ℝ :=
  c.sum fun y r ↦ r * f y

private theorem add_pair (c d : M →₀ ℝ) (f : C(M, ℝ)) :
    pair (c + d) f = pair c f + pair d f := by
  unfold pair
  exact Finsupp.sum_add_index' (by simp) (fun _ _ _ ↦ add_mul _ _ _)

private def supported (T : Family M G) (A : Set M) : Subgroup G where
  carrier := {g | ∃ c : M →₀ ℝ, (c.support : Set M) ⊆ A ∧
    ∀ f, (T f g).toAdd = pair c f}
  one_mem' := ⟨0, by simp, by simp [pair]⟩
  mul_mem' := by
    classical
    rintro g h ⟨c, hc, he⟩ ⟨d, hd, hf⟩
    refine ⟨c + d, fun y hy ↦ ?_, fun f ↦ ?_⟩
    · exact (Finset.mem_union.mp (Finsupp.support_add hy)).elim (fun h ↦ hc h) (fun h ↦ hd h)
    rw [map_mul, toAdd_mul, he, hf, add_pair]
  inv_mem' := by
    rintro g ⟨c, hc, he⟩
    refine ⟨-c, by rwa [Finsupp.support_neg], fun f ↦ ?_⟩
    rw [map_inv, toAdd_inv, he]
    have hz := add_pair c (-c) f
    rw [add_neg_cancel] at hz
    have heq : pair 0 f = 0 := by simp [pair]
    rw [heq] at hz
    linarith

private theorem single {m : M} {c : M →₀ ℝ} {f : C(M, ℝ)}
    (hm : m ∈ c.support) (h : ∀ y ∈ c.support, y ≠ m → f y = 0) :
    pair c f = c m * f m := by
  unfold pair Finsupp.sum
  exact Finset.sum_eq_single_of_mem m hm fun y hy hne ↦ by simp [h y hy hne]

end Characters

variable [MetricSpace M]

/-- A continuous function whose cozero set is exactly the given open set. -/
private theorem cozero (U : Set M) (hu : IsOpen U) :
    ∃ f : C(M, ℝ), ∀ y, f y ≠ 0 ↔ y ∈ U := by
  rcases Uᶜ.eq_empty_or_nonempty with he | hn
  · rw [← compl_compl U, he, compl_empty]
    exact ⟨1, by simp⟩
  refine ⟨⟨fun y ↦ Metric.infDist y Uᶜ, Metric.continuous_infDist_pt _⟩, fun y ↦ ?_⟩
  exact ⟨fun h ↦ by_contra fun hny ↦ h (Metric.infDist_zero_of_mem hny),
    fun h ↦ ((hu.isClosed_compl.notMem_iff_infDist_pos hn).mp (not_not.mpr h)).ne'⟩

private theorem coverage {i : X → G} {j : Y → G}
    (hi : Continuous i) (hj : Continuous j) (hx : MarkovUniversal i) (hy : MarkovUniversal j)
    (p : Y → M) (hs : Function.Surjective p)
    (T : Family M G) (ht : ∀ f y, (T f (j y)).toAdd = f (p y)) :
    ∃ c : X → M →₀ ℝ, (∀ x f, (T f (i x)).toAdd = pair (c x) f) ∧
      ∀ m, ∃ x, m ∈ (c x).support := by
  classical
  have hj' (y : Y) : j y ∈ supported T Set.univ := by
    refine ⟨Finsupp.single (p y) 1, subset_univ _, fun f ↦ ?_⟩
    rw [ht]
    simp [pair, Finsupp.sum_single_index]
  choose c _ hc using fun x ↦ show ∃ c : M →₀ ℝ, (c.support : Set M) ⊆ Set.univ ∧
    ∀ f, (T f (i x)).toAdd = pair c f from all_mem hj hy _ hj' (i x)
  refine ⟨c, hc, fun m ↦ ?_⟩
  by_contra! hn
  have hi' (x : X) : i x ∈ supported T {m}ᶜ :=
    ⟨c x, fun z hz he ↦ hn x ((show z = m from he) ▸ hz), hc x⟩
  obtain ⟨y, rfl⟩ := hs m
  obtain ⟨d, hd, he⟩ := all_mem hi hx _ hi' (j y)
  obtain ⟨f, hf⟩ := cozero _ d.support.finite_toSet.isClosed.isOpen_compl
  have h0 : pair d f = 0 := Finset.sum_eq_zero fun z hz ↦
    mul_eq_zero_of_right _ (by_contra fun hn' ↦ (hf z).mp hn' hz)
  exact (hf _).mpr (show p y ∉ d.support from fun h ↦ hd h rfl)
    ((ht f y).symm.trans ((he f).trans h0))

private def Evaluates (c : M →₀ ℝ) (φ : C(M, ℝ)) (m : M) : Prop :=
  ∀ f : C(M, ℝ), pair c (φ * f) = pair c φ * f m

private theorem evaluates_of_isolates {c : M →₀ ℝ} {m : M} (hm : m ∈ c.support)
    {φ : C(M, ℝ)} (h : ∀ y ∈ c.support, y ≠ m → φ y = 0) :
    Evaluates c φ m := by
  intro f
  rw [single hm (f := φ * f) (fun y hy hne ↦ by simp [h y hy hne]), single hm h]
  simp [mul_assoc]

private def piece (c : X → M →₀ ℝ) (φ : C(M, ℝ)) (n : ℕ) : Set X :=
  {x | 1 / (n + 1 : ℝ) ≤ |pair (c x) φ|} ∩
    ⋂ f : C(M, ℝ), ⋂ g : C(M, ℝ),
      {x | pair (c x) (φ * (g * f)) * pair (c x) φ =
        pair (c x) (φ * f) * pair (c x) (φ * g)}

private theorem closed_piece {c : X → M →₀ ℝ}
    (h : ∀ f, Continuous fun x ↦ pair (c x) f) (φ : C(M, ℝ)) (n : ℕ) :
    IsClosed (piece c φ n) :=
  (isClosed_le continuous_const (h φ).abs).inter (isClosed_iInter fun _ ↦
    isClosed_iInter fun _ ↦ isClosed_eq ((h _).mul (h _)) ((h _).mul (h _)))

omit [TopologicalSpace X] in
private theorem ne_zero {c : X → M →₀ ℝ} {φ : C(M, ℝ)} {n : ℕ} {x : X}
    (h : x ∈ piece c φ n) : pair (c x) φ ≠ 0 :=
  abs_pos.mp ((show 0 < 1 / (n + 1 : ℝ) by positivity).trans_le h.1)

omit [TopologicalSpace X] in
private theorem exists_eval {c : X → M →₀ ℝ} {φ : C(M, ℝ)} {n : ℕ} {x : X}
    (h : x ∈ piece c φ n) : ∃ m, Evaluates (c x) φ m := by
  classical
  obtain ⟨m, hm, hne⟩ := Finset.exists_ne_zero_of_sum_ne_zero (ne_zero h)
  let U := ((↑((c x).support.erase m) : Set M))ᶜ
  obtain ⟨g, hg⟩ := cozero U ((c x).support.erase m).finite_toSet.isClosed.isOpen_compl
  have hm' : g m ≠ 0 := (hg m).mpr (by simp [U])
  have hg' (y) (hy : y ∈ (c x).support) (he : y ≠ m) : (φ * g) y = 0 := by
    have hy' : g y = 0 := by_contra fun hn ↦
      (hg y).mp hn (Finset.mem_erase.mpr ⟨he, hy⟩)
    simp [hy']
  have hpg : pair (c x) (φ * g) ≠ 0 := by
    rw [single hm hg', ContinuousMap.mul_apply, ← mul_assoc]
    exact mul_ne_zero hne hm'
  refine ⟨m, fun f ↦ mul_right_cancel₀ hpg ?_⟩
  have he := mem_iInter.mp (mem_iInter.mp h.2 f) g
  change pair (c x) (φ * (g * f)) * pair (c x) φ =
    pair (c x) (φ * f) * pair (c x) (φ * g) at he
  rw [← he, ← mul_assoc φ g f, evaluates_of_isolates hm hg' f]
  ring

private theorem maps {c : X → M →₀ ℝ} (h : ∀ f, Continuous fun x ↦ pair (c x) f)
    (φ : C(M, ℝ)) (n : ℕ) :
    ∃ a : piece c φ n → M, Continuous a ∧ ∀ x, Evaluates (c x.val) φ (a x) := by
  choose a ha using fun x : piece c φ n ↦ exists_eval x.property
  refine ⟨a, continuous_def.mpr fun U hu ↦ ?_, ha⟩
  obtain ⟨f, hf⟩ := cozero _ hu
  have he : a ⁻¹' U = {x | pair (c x.val) (φ * f) ≠ 0} := by
    ext x
    simp only [mem_preimage, mem_ofPred_eq, ha x f, mul_ne_zero_iff, hf]
    exact ⟨fun h ↦ ⟨ne_zero x.property, h⟩, And.right⟩
  rw [he]
  exact isOpen_ne_fun ((h _).comp continuous_subtypeVal) continuous_const

private theorem cover {c : X → M →₀ ℝ} [SeparableSpace M]
    (h : ∀ f, Continuous fun x ↦ pair (c x) f)
    (hs : ∀ m, ∃ x, m ∈ (c x).support) (hx : Wins .point .fin .sequence X) :
    Wins .point .fin .sequence M := by
  classical
  let B := countableBasis M
  have : Countable B := (countable_countableBasis M).to_subtype
  choose φ hφ using fun V : B ↦ cozero _ ((isBasis_countableBasis _).isOpen V.property)
  choose a ha he using fun i : B × ℕ ↦ maps h (φ i.1) i.2
  rcases isEmpty_or_nonempty M with hm | hm
  · exact SatX3.wins_of_countable
  obtain ⟨m₀⟩ := hm
  obtain ⟨V₀, hV₀, -, -⟩ := (isBasis_countableBasis M).exists_subset_of_mem_open
    (mem_univ m₀) isOpen_univ
  have : Nonempty B := ⟨⟨V₀, hV₀⟩⟩
  refine point_selection_of_iUnion_range a ha (eq_univ_of_forall fun m ↦ ?_)
    (fun i ↦ hx.closed_subspace (closed_piece h (φ i.1) i.2))
  obtain ⟨x, hm⟩ := hs m
  obtain ⟨U, hu, hmu, hsub⟩ := (isBasis_countableBasis M).exists_subset_of_mem_open
    (show m ∈ (↑((c x).support.erase m) : Set M)ᶜ by simp)
    ((c x).support.erase m).finite_toSet.isClosed.isOpen_compl
  let V : B := ⟨U, hu⟩
  have hiso (y) (hy : y ∈ (c x).support) (hne : y ≠ m) : φ V y = 0 := by
    exact by_contra fun hn ↦ hsub ((hφ V y).mp hn) (Finset.mem_erase.mpr ⟨hne, hy⟩)
  have hp : pair (c x) (φ V) ≠ 0 := by
    rw [single hm hiso]
    exact mul_ne_zero (Finsupp.mem_support_iff.mp hm) ((hφ V m).mpr hmu)
  obtain ⟨n, hn⟩ := (tendsto_one_div_add_atTop_nhds_zero_nat.eventually
    (gt_mem_nhds (abs_pos.mpr hp))).exists
  have hev := evaluates_of_isolates hm hiso
  have hpiece : x ∈ piece c (φ V) n := by
    refine ⟨hn.le, mem_iInter.mpr fun f ↦ mem_iInter.mpr fun g ↦ ?_⟩
    unfold Evaluates at hev
    simp only [mem_ofPred_eq, hev, ContinuousMap.mul_apply]
    ring
  let i : B × ℕ := (V, n)
  let z : piece c (φ V) n := ⟨x, hpiece⟩
  refine mem_iUnion.mpr ⟨i, z, ?_⟩
  by_contra hne
  obtain ⟨g, hg⟩ := cozero _ (isClosed_singleton (x := m)).isOpen_compl
  have heq : g m = g (a i z) := mul_left_cancel₀ hp ((hev g).symm.trans (he i z g))
  exact (hg m).mp (heq.symm ▸ (hg _).mpr hne) rfl

/-- A Menger space and a Markov-equivalent space have Menger images in
every separable metrizable target. -/
public theorem projective (h : SpmAndArxivSurveys.AreMEquivalent X Y)
    (hx : IsMengerSpace X) : ProjectivelyMenger Y := by
  obtain ⟨K, _, _, _, _, i, j, hi, hj, hu, hv⟩ := h
  intro Z _ _ _ p hp hs
  let _ := metrizableSpaceMetric Z
  choose T ht using fun f : C(Z, ℝ) ↦
    (hv (Multiplicative ℝ) (ofAdd ∘ f ∘ p)
      (continuous_ofAdd.comp (f.continuous.comp hp))).exists
  obtain ⟨c, hc, hcov⟩ := coverage hi.continuous hj.continuous hu hv p hs T
    (fun f y ↦ congrArg toAdd ((ht f).2 y))
  have hcont (f) : Continuous fun x ↦ pair (c x) f := by
    simp_rw [← hc]
    exact continuous_toAdd.comp ((ht f).1.comp hi.continuous)
  exact cover hcont hcov (Solutions.TbeOp0145.isMengerSpace_iff_wins.mp hx)

/-- TBE-OP-3439. A Lindelöf Tychonoff space Markov-equivalent to a Menger
space is Menger. -/
public theorem invariant : ¬ SpmAndArxivSurveys.SpmMengerNotMInvariantLindelof := by
  rintro ⟨X, Y, _, _, _, _, _, _, he, hx, hy⟩
  exact hy (Solutions.TbeOp0145.isMengerSpace_iff_wins.mpr (projective he hx).menger)

end

end TopologyByExample.OpenProblems.Resolved.MarkovMenger
