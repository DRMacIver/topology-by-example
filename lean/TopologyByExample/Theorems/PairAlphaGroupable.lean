/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GroupableSubcovers
import all TopologyByExample.Theorems.CoverGames
import Mathlib.Basic.Denumerable
import Mathlib.Topology.MetricSpace.Polish

/-!
# Grouping ω-covers of Polish spaces

On Baire space a sequence of open tests that any two points pass simultaneously
infinitely often admits a common eventual bound on the next passing test. Otherwise,
alternately refining two unbounded sets produces two points that never pass
simultaneously beyond a fixed threshold. Apply this to all finite tuples together.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SelectionPrinciples.OmegaChooseGroupable

open CoverGames

private abbrev Param := ℕ → ℕ

private def Bounded (T : ℕ → Set Param) (A : Set Param) : Prop :=
  ∃ f : ℕ → ℕ, ∀ x ∈ A, ∀ᶠ n in atTop, ∃ i ∈ Icc n (f n), x ∈ T i

variable {T : ℕ → Set (ℕ → ℕ)} {A : Set (ℕ → ℕ)}

private theorem bounded_of_countable {S : ℕ → Set Param} (h : ∀ i, Bounded T (S i))
    (ha : ∀ x ∈ A, ∃ i, x ∈ S i) : Bounded T A := by
  choose f hf using h
  refine ⟨fun n ↦ (Finset.Iic n).sup (fun i ↦ f i n), fun x hx ↦ ?_⟩
  obtain ⟨i, hi⟩ := ha x hx
  filter_upwards [hf i x hi, eventually_ge_atTop i] with n hn hni
  obtain ⟨j, ⟨hj, hj'⟩, hm⟩ := hn
  exact ⟨j, ⟨hj, hj'.trans (Finset.le_sup (f := fun i ↦ f i n) (Finset.mem_Iic.mpr hni))⟩, hm⟩

private def misses (T : ℕ → Set Param) (A : Set Param) (k m : ℕ) :=
  {x ∈ A | ∀ i ∈ Icc k m, x ∉ T i}

private theorem threshold (h : ¬Bounded T A) (l : ℕ) :
    ∃ k ≥ l, ∀ m, ¬Bounded T (misses T A k m) := by
  classical
  by_contra! he
  choose m hm using fun n ↦ he (max l n) (le_max_left _ _)
  obtain ⟨f, hf⟩ := bounded_of_countable hm
    (A := ⋃ n, misses T A (max l n) (m n)) (fun _ hx ↦ mem_iUnion.mp hx)
  apply h
  refine ⟨fun n ↦ max (m n) (f n), fun x hx ↦ ?_⟩
  by_cases hx' : x ∈ ⋃ n, misses T A (max l n) (m n)
  · filter_upwards [hf x hx'] with n hn
    obtain ⟨i, ⟨hi, hi'⟩, hm⟩ := hn
    exact ⟨i, ⟨hi, hi'.trans (le_max_right _ _)⟩, hm⟩
  filter_upwards with n
  by_contra! hn
  exact hx' (mem_iUnion.mpr ⟨n, hx, fun i hi ↦
    hn i ⟨(le_max_right _ _).trans hi.1, hi.2.trans (le_max_left _ _)⟩⟩)

private structure Region (T : ℕ → Set Param) where
  set : Set Param
  cut : ℕ
  large : ¬Bounded T set
  avoid : ∀ m, ¬Bounded T (misses T set cut m)

private def Refines (n m : ℕ) (a b : Region T) : Prop :=
  m < b.cut ∧ b.set ⊆ misses T a.set a.cut m ∧ ∃ j, ∀ x ∈ b.set, x n = j

private theorem refine_region (n m : ℕ) (a : Region T) : ∃ b, Refines n m a b := by
  classical
  let S j := {x ∈ misses T a.set a.cut m | x n = j}
  have : ∃ j, ¬Bounded T (S j) := by
    by_contra! he
    exact a.avoid m (bounded_of_countable he (fun x hx ↦ ⟨x n, hx, rfl⟩))
  obtain ⟨j, hj⟩ := this
  obtain ⟨k, hk, hf⟩ := threshold hj (m + 1)
  exact ⟨⟨S j, k, hj, hf⟩, hk, fun _ hx ↦ hx.1, j, fun _ hx ↦ hx.2⟩

private theorem limit_point (a : ℕ → Region T) (m : ℕ → ℕ)
    (h : ∀ n, Refines n (m n) (a n) (a (n + 1))) :
    ∃ x, ∀ n, x ∈ closure (a (n + 1)).set := by
  have hmono : Antitone (fun n ↦ (a n).set) :=
    antitone_nat_of_succ_le fun n _ hx ↦ ((h n).2.1 hx).1
  have hne (n : ℕ) : (a n).set.Nonempty := by
    by_contra hn
    exact (a n).large ⟨id, fun x hx ↦ (hn ⟨x, hx⟩).elim⟩
  choose x hx using hne
  choose y hy using fun n ↦ (h n).2.2
  have ht : Tendsto x atTop (𝓝 y) := by
    refine tendsto_pi_nhds.mpr fun n ↦ tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_ge_atTop (n + 1)] with j hj
    exact (hy n (x j) (hmono hj (hx j))).symm
  refine ⟨y, fun n ↦ mem_closure_of_tendsto ht ?_⟩
  filter_upwards [eventually_ge_atTop (n + 1)] with j hj
  exact hmono hj (hx j)

private theorem bounded_of_pairs (ho : ∀ i, IsOpen (T i))
    (h : ∀ x y : Param, ∀ k, ∃ i ≥ k, x ∈ T i ∧ y ∈ T i) : Bounded T univ := by
  classical
  by_contra he
  obtain ⟨k, -, hk⟩ := threshold he 0
  let r : Region T := ⟨univ, k, he, hk⟩
  choose step hs using fun (n : ℕ) (p : Region T × Region T) ↦
    show ∃ q : Region T × Region T,
      Refines n p.2.cut p.1 q.1 ∧ Refines n q.1.cut p.2 q.2 from by
        obtain ⟨a, ha⟩ := refine_region n p.2.cut p.1
        obtain ⟨b, hb⟩ := refine_region n a.cut p.2
        exact ⟨(a, b), ha, hb⟩
  let s : ℕ → Region T × Region T := Nat.rec (r, r) step
  let a n := (s n).1
  let b n := (s n).2
  have ha (n) : Refines n (b n).cut (a n) (a (n + 1)) := (hs n (s n)).1
  have hb (n) : Refines n (a (n + 1)).cut (b n) (b (n + 1)) := (hs n (s n)).2
  have hm : StrictMono (fun n ↦ (a n).cut) := by
    refine strictMono_nat_of_lt_succ fun n ↦ lt_of_le_of_lt ?_ (ha n).1
    cases n with
    | zero => exact le_rfl
    | succ n => exact (hb n).1.le
  obtain ⟨x, hx⟩ := limit_point a _ ha
  obtain ⟨y, hy⟩ := limit_point b _ hb
  obtain ⟨i, hi, hxi, hyi⟩ := h x y (a 0).cut
  obtain ⟨n, -, hn, hn'⟩ := hm.tendsto_atTop.exists_le_lt_succ (a := 0) hi
  rcases le_total i (b n).cut with hle | hle
  · obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp (hx n) (T i) (ho i) hxi
    exact ((ha n).2.1 hz').2 i ⟨hn, hle⟩ hz
  obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp (hy n) (T i) (ho i) hyi
  exact ((hb n).2.1 hz').2 i ⟨hle, hn'.le⟩ hz

variable {X : Type*} [TopologicalSpace X]

private theorem bounded_cover [PolishSpace X] (u : ℕ → Set X)
    (hu : range u ∈ omegaCovers X) :
    ∃ f : ℕ → ℕ, ∀ s : Finset X, ∀ᶠ n in atTop, ∃ i ∈ Icc n (f n), (s : Set X) ⊆ u i := by
  classical
  let Y := Σ k : ℕ, Fin k → X
  have : Nonempty Y := ⟨⟨0, Fin.elim0⟩⟩
  obtain ⟨g, hg, hs⟩ := PolishSpace.exists_nat_nat_continuous_surjective Y
  let D (i : ℕ) := {a : Y | ∀ j, a.2 j ∈ u i}
  have hd (i) : IsOpen (D i) := by
    refine isOpen_sigma_iff.mpr fun k ↦ ?_
    change IsOpen {a : Fin k → X | ∀ j, a j ∈ u i}
    simp only [Set.ofPred_forall]
    exact isOpen_iInter_of_finite fun j ↦
      (hu.1.isOpen (u i) (mem_range_self i)).preimage (continuous_apply j)
  have hp (x y : Param) (k : ℕ) :
      ∃ i ≥ k, x ∈ g ⁻¹' D i ∧ y ∈ g ⁻¹' D i := by
    let s := (Finset.univ.image (g x).2) ∪ (Finset.univ.image (g y).2)
    obtain ⟨v, ⟨⟨i, rfl⟩, hi⟩, hv⟩ :=
      hu.2.finite_subset_avoid s ((finite_Iio k).image u)
    exact ⟨i, le_of_not_gt (fun he ↦ hi (mem_image_of_mem u he)),
      fun j ↦ hv (Finset.mem_union_left _ (Finset.mem_image_of_mem _ (Finset.mem_univ j))),
      fun j ↦ hv (Finset.mem_union_right _ (Finset.mem_image_of_mem _ (Finset.mem_univ j)))⟩
  obtain ⟨f, hf⟩ := bounded_of_pairs (fun i ↦ (hd i).preimage hg) hp
  refine ⟨f, fun s ↦ ?_⟩
  let t : Y := ⟨s.card, fun j ↦ (s.equivFin.symm j).val⟩
  obtain ⟨x, hx⟩ := hs t
  filter_upwards [hf x (mem_univ _)] with n hn
  obtain ⟨i, hi, hxi⟩ := hn
  change g x ∈ D i at hxi
  rw [hx] at hxi
  refine ⟨i, hi, fun a ha ↦ ?_⟩
  simpa only [t, Equiv.symm_apply_apply] using hxi (s.equivFin ⟨a, ha⟩)

/-- Every Polish space admits groupable ω-subcovers. -/
theorem of_polish (h : SeparableSpace X ∧ IsCompletelyMetrizableSpace X) :
    OmegaChooseGroupable X := by
  classical
  obtain ⟨_, _⟩ := h
  have hl : CountableSubcover .omega X :=
    countableSubcover_omega_iff_lindelof_fin.mpr fun _ ↦ inferInstance
  intro U hu
  have hw : Legal .omega U := by
    refine ⟨hu.1.nonempty, hu.1.isOpen, fun _ ↦ hu.1.not_univ, fun s hs ↦ ?_⟩
    change s.Finite at hs
    simpa only [hs.coe_toFinset] using hu.2.finite_subset hs.toFinset
  obtain ⟨V, hv, hc, hcov⟩ := hl.out U hw
  have hw' : V ∈ omegaCovers X :=
    mem_omegaCovers_of_forall_finset_subset (fun v hm ↦ hu.1.isOpen v (hv hm))
      (fun he ↦ hu.1.not_univ (hv he)) (fun s ↦ hcov s s.finite_toSet)
  have : Infinite V := hw'.2.infinite.to_subtype
  have : Countable V := hc.to_subtype
  obtain ⟨e⟩ : Nonempty (ℕ ≃ V) := nonempty_equiv_of_countable
  let u (n : ℕ) := (e n).val
  have he : range u = V := by
    refine Subset.antisymm (range_subset_iff.mpr fun i ↦ (e i).property) fun v hm ↦ ?_
    exact ⟨e.symm ⟨v, hm⟩, by simp [u]⟩
  obtain ⟨f, hf⟩ := bounded_cover u (he.symm ▸ hw')
  let k : ℕ → ℕ := Nat.rec 0 fun _ n ↦ max n (f n) + 1
  have hk (n) : k (n + 1) = max (k n) (f (k n)) + 1 := rfl
  have hm : StrictMono k := strictMono_nat_of_lt_succ fun _ ↦
    Nat.lt_succ_of_le (le_max_left _ _)
  let B (n : ℕ) := u '' Ico (k n) (k (n + 1))
  have hd {i j} (hij : i < j) : Disjoint (B i) (B j) := by
    refine Set.disjoint_left.mpr ?_
    rintro _ ⟨a, ha, rfl⟩ ⟨b, hb, heq⟩
    have : b = a := e.injective (Subtype.ext heq)
    subst b
    exact ha.2.not_ge ((hm.monotone hij).trans hb.1)
  refine omegaGroupable_of_blocks hu B
    (fun n ↦ ⟨(finite_Ico _ _).image _, ⟨_, mem_image_of_mem u (left_mem_Ico.mpr
      (hm (Nat.lt_succ_self n)))⟩, image_subset_iff.mpr fun i _ ↦ hv (e i).property⟩)
    (fun _ _ h ↦ (lt_or_gt_of_ne h).elim hd (fun e ↦ (hd e).symm)) fun s ↦ ?_
  filter_upwards [hm.tendsto_atTop.eventually (hf s)] with n hn
  obtain ⟨i, ⟨hi, hi'⟩, hsi⟩ := hn
  exact ⟨_, mem_image_of_mem u (show i ∈ Ico (k n) (k (n + 1)) from
    ⟨hi, by rw [hk]; exact Nat.lt_succ_of_le (hi'.trans (le_max_right _ _))⟩), hsi⟩

end TopologyByExample.SelectionPrinciples.OmegaChooseGroupable
