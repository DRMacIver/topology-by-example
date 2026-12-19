/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AttachedLineWeak
public import TopologyByExample.Theorems.AlphaProperties
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# A fan of lines with repeated origins

Each punctured line has countably many origins. To approach the apex use
origins whose second indices tend to infinity. Every line then also tends
to the apex at zero. This gives local path connectedness while retaining
the obstruction to the fourth alpha property of the sequential fan.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology Metric

namespace TopologyByExample.SplitLineFan

/-- The apex, origins and ordinary nonzero points. -/
inductive Space
  /-- Common limit of all lines. -/
  | tip
  /-- The origin of index j on line i. -/
  | origin (i j : ℕ)
  /-- A punctured line. -/
  | node (i : ℕ) (t : ℝ) (ht : t ≠ 0)

open Space

instance : Nontrivial Space := ⟨tip, origin 0 0, by simp⟩

/-- Parametrization of a punctured line, taking the prescribed value at zero. -/
noncomputable def line (i : ℕ) (p : Space) (t : ℝ) :=
  if h : t = 0 then p else node i t h

private theorem at_zero (i : ℕ) (p : Space) : line i p 0 = p := by simp [line]

private theorem off_zero (i : ℕ) (p : Space) {t : ℝ} (ht : t ≠ 0) :
    line i p t = node i t ht := by simp [line, ht]

instance : TopologicalSpace Space where
  IsOpen U := (tip ∈ U → ∀ᶠ j in atTop, ∀ i, origin i j ∈ U) ∧
    ∀ i j, IsOpen (line i (origin i j) ⁻¹' U)
  isOpen_univ := ⟨fun _ ↦ Eventually.of_forall fun _ _ ↦ trivial, fun _ _ ↦ isOpen_univ⟩
  isOpen_inter _ _ hu hv :=
    ⟨fun h ↦ ((hu.1 h.1).and (hv.1 h.2)).mono fun _ hm i ↦ ⟨hm.1 i, hm.2 i⟩,
      fun i j ↦ (hu.2 i j).inter (hv.2 i j)⟩
  isOpen_sUnion S hs := by
    constructor
    · rintro ⟨U, hu, hm⟩
      exact ((hs U hu).1 hm).mono fun _ h i ↦ mem_sUnion_of_mem (h i) hu
    intro i j
    rw [preimage_sUnion]
    exact isOpen_biUnion fun U hu ↦ (hs U hu).2 i j

private theorem line_ne_tip (i j : ℕ) (t : ℝ) : line i (origin i j) t ≠ tip := by
  unfold line
  split <;> simp

private theorem inj_line (i j : ℕ) : Function.Injective (line i (origin i j)) := by
  intro t u h
  unfold line at h
  split_ifs at h <;> grind

instance : T1Space Space where
  t1 p := by
    rw [← isOpen_compl_iff]
    constructor
    · intro _
      cases p with
      | origin a b =>
        exact (eventually_gt_atTop b).mono fun _ h _ he ↦ h.ne (origin.inj he).2.symm
      | _ => exact Eventually.of_forall fun _ _ h ↦ by cases h
    intro i j
    rw [preimage_compl, isOpen_compl_iff]
    exact ((finite_singleton p).preimage (inj_line i j).injOn).isClosed

private theorem continuous_line (i j : ℕ) : Continuous (line i (origin i j)) :=
  continuous_def.mpr fun _ hu ↦ hu.2 i j

private theorem continuous_tip_line (i : ℕ) : Continuous (line i tip) := by
  refine continuous_def.mpr fun U hu ↦ ?_
  by_cases h : tip ∈ U
  · obtain ⟨j, hj⟩ := (hu.1 h).exists
    have he : line i tip ⁻¹' U = line i (origin i j) ⁻¹' U := by
      ext t
      by_cases ht : t = 0 <;> simp [line, ht, h, hj i]
    exact he.symm ▸ hu.2 i j
  have he : line i tip ⁻¹' U = (line i (origin i 0) ⁻¹' U) \ {0} := by
    ext t
    by_cases ht : t = 0 <;> simp [line, ht, h]
  rw [he]
  exact (hu.2 i 0).sdiff isClosed_singleton

instance : LocallyPathConnectedSpace Space := by
  refine locallyPathConnectedSpace_iff_isOpen_pathComponentIn.mpr fun x U hu ↦
    ⟨?_, fun i j ↦ open_preimage_pathComponentIn (continuous_line i j) hu x⟩
  intro ht
  filter_upwards [hu.1 (pathComponentIn_subset ht)] with j hj i
  have A := open_preimage_pathComponentIn (continuous_tip_line i) hu x
  have B := open_preimage_pathComponentIn (continuous_line i j) hu (origin i j)
  have ha : line i tip 0 ∈ pathComponentIn U x := by rwa [at_zero]
  have hb : line i (origin i j) 0 ∈ pathComponentIn U (origin i j) := by
    rw [at_zero]
    exact mem_pathComponentIn_self (hj i)
  have hne : {(0 : ℝ)}ᶜ ∈ 𝓝[≠] (0 : ℝ) := self_mem_nhdsWithin
  obtain ⟨t, ⟨hx, hy⟩, ht⟩ := Filter.nonempty_of_mem (inter_mem (mem_nhdsWithin_of_mem_nhds
    ((A.inter B).mem_nhds (x := 0) ⟨ha, hb⟩)) hne)
  change JoinedIn U x (line i tip t) at hx
  change JoinedIn U (origin i j) (line i (origin i j) t) at hy
  rw [off_zero _ _ ht] at hx hy
  exact hx.trans hy.symm

private def interval (t : ℝ) (n : ℕ) : Set ℝ :=
  {u | u ∈ ball t (1 / ((n : ℝ) + 1)) ∧ (u = 0 → t = 0)}

private theorem interval_shrink (t : ℝ) : Antitone (interval t) := by
  intro m n h u hu
  exact ⟨ball_subset_ball (by gcongr) hu.1, hu.2⟩

private theorem interval_nhds (t : ℝ) (n : ℕ) : interval t n ∈ 𝓝 t := by
  have hv := ball_mem_nhds t (by positivity : 0 < 1 / ((n : ℝ) + 1))
  by_cases h : t = 0
  · exact mem_of_superset hv fun _ he ↦ ⟨he, fun _ ↦ h⟩
  exact mem_of_superset (inter_mem hv (isClosed_singleton.isOpen_compl.mem_nhds h))
    fun _ he ↦ ⟨he.1, fun hx ↦ (he.2 hx).elim⟩

private noncomputable def base : Space → ℕ → Set Space
  | tip, n => insert tip {x | ∃ i j, n ≤ j ∧ x = origin i j}
  | origin i j, n => line i (origin i j) '' interval 0 n
  | node i t _, n => line i (origin i 0) '' interval t n

/-- The weak base at the apex consists only of the apex and tails of origins. -/
theorem weak : RadialMore.Weak Space := by
  have hmem (t : ℝ) (n) := mem_of_mem_nhds (interval_nhds t n)
  refine ⟨base, ?_, ?_, fun U ↦ ?_⟩
  · rintro (_|⟨i,j⟩|⟨i,t,ht⟩) n
    · exact Or.inl rfl
    · exact ⟨0, hmem _ _, at_zero ..⟩
    · exact ⟨t, hmem _ _, off_zero _ _ ht⟩
  · intro x m n h
    cases x with
    | tip =>
      rintro y (rfl | ⟨i, j, hj, rfl⟩)
      · exact Or.inl rfl
      exact Or.inr ⟨i, j, h.trans hj, rfl⟩
    | _ => exact image_mono (interval_shrink _ h)
  constructor
  · intro hu p hp
    have small (i j : ℕ) (t : ℝ) (h : line i (origin i j) t ∈ U) :
        ∃ n, line i (origin i j) '' interval t n ⊆ U := by
      obtain ⟨n, _, hn⟩ := nhds_basis_ball_inv_nat_succ.mem_iff.mp
        ((hu.2 i j).mem_nhds (x := t) h)
      exact ⟨n, image_subset_iff.mpr fun _ hi ↦ hn hi.1⟩
    cases p with
    | tip =>
      obtain ⟨n, hn⟩ := eventually_atTop.mp (hu.1 hp)
      refine ⟨n, ?_⟩
      rintro _ (rfl | ⟨i, j, hj, rfl⟩)
      · exact hp
      exact hn j hj i
    | origin i j => exact small i j 0 (by rwa [at_zero])
    | node i t ht => exact small i 0 t (by rwa [off_zero _ _ ht])
  intro h
  constructor
  · intro ht
    obtain ⟨n, hn⟩ := h tip ht
    exact (eventually_ge_atTop n).mono fun j hj i ↦ hn (Or.inr ⟨i,j,hj,rfl⟩)
  intro i j
  refine isOpen_iff_mem_nhds.mpr fun t ht ↦ ?_
  change line i (origin i j) t ∈ U at ht
  by_cases he : t = 0
  · subst t
    rw [at_zero] at ht
    obtain ⟨n, hn⟩ := h _ ht
    exact mem_of_superset (interval_nhds 0 n) (image_subset_iff.mp hn)
  rw [off_zero _ _ he] at ht
  obtain ⟨n, hn⟩ := h _ ht
  refine mem_of_superset (interval_nhds t n) fun u hu ↦ ?_
  have hu' : u ≠ 0 := fun h ↦ he (hu.2 h)
  exact hn ⟨u, hu, (off_zero i _ hu').trans (off_zero i _ hu').symm⟩

private theorem open_line (i j : ℕ) : IsOpenMap (line i (origin i j)) := by
  intro V hv
  constructor
  · rintro ⟨t, _, he⟩
    exact (line_ne_tip i j t he).elim
  intro a b
  refine isOpen_iff_mem_nhds.mpr ?_
  rintro t ⟨u, hu, he⟩
  by_cases h : u = 0
  · subst u
    rw [at_zero] at he
    unfold line at he
    split_ifs at he with ht
    · obtain ⟨rfl, rfl⟩ := origin.inj he
      subst t
      rw [preimage_image_eq _ (inj_line ..)]
      exact hv.mem_nhds hu
  rw [off_zero _ _ h] at he
  have ht : t ≠ 0 := by
    rintro rfl
    rw [at_zero] at he
    contradiction
  rw [off_zero _ _ ht] at he
  obtain ⟨rfl, rfl⟩ := node.inj he
  refine mem_of_superset ((hv.sdiff (isClosed_singleton (x := (0 : ℝ)))).mem_nhds
    (x := u) ⟨hu, h⟩) fun v hv ↦ ?_
  exact ⟨v, hv.1, (off_zero i _ hv.2).trans (off_zero i _ hv.2).symm⟩

private theorem seq_from_line {A : Set Space} {f : ℝ → Space} (hf : Continuous f)
    {t : ℝ} (ht : t ∈ closure (f ⁻¹' A)) : f t ∈ seqClosure A := by
  obtain ⟨u, hu, h⟩ := mem_closure_iff_seq_limit.mp ht
  exact ⟨f ∘ u, hu, (hf.tendsto _).comp h⟩

private theorem seq_at_tip {A : Set Space} (h : tip ∈ closure A) : tip ∈ seqClosure A := by
  by_contra hc
  have he : ∀ᶠ j in atTop, ∀ i, origin i j ∉ A := by
    by_contra hn
    rw [eventually_atTop] at hn
    push Not at hn
    choose j hj i hi using hn
    refine hc ⟨fun n ↦ origin (i n) (j n), hi, tendsto_nhds.mpr fun U hu hp ↦ ?_⟩
    obtain ⟨N, hN⟩ := eventually_atTop.mp (hu.1 hp)
    exact (eventually_ge_atTop N).mono fun n h ↦ hN _ (h.trans (hj n)) (i n)
  have hn (i : ℕ) : (0 : ℝ) ∉ closure (line i tip ⁻¹' A) := by
    intro ht
    exact hc (by simpa only [at_zero] using seq_from_line (continuous_tip_line i) ht)
  have ho : IsOpen (insert tip (interior Aᶜ)) := by
    constructor
    · intro _
      filter_upwards [he] with j hj i
      right
      refine mem_interior.mpr ⟨_, ?_, open_line i j _ isClosed_closure.isOpen_compl,
        0, hn i, at_zero ..⟩
      rintro _ ⟨t, ht, rfl⟩
      by_cases hz : t = 0
      · simpa only [hz, at_zero, mem_compl_iff] using hj i
      · intro hm
        have : line i tip t ∈ A := by rwa [off_zero _ _ hz, ← off_zero i (origin i j) hz]
        exact ht (subset_closure this)
    · intro i j
      have hu : line i (origin i j) ⁻¹' insert tip (interior Aᶜ) =
          line i (origin i j) ⁻¹' interior Aᶜ := by
        ext t
        exact or_iff_right (line_ne_tip i j t)
      rw [hu]
      exact isOpen_interior.preimage (continuous_line i j)
  obtain ⟨z, hz, hm⟩ := mem_closure_iff.mp h _ ho (mem_insert ..)
  rcases hz with rfl|hz
  · exact hc (subset_seqClosure hm)
  exact interior_subset hz hm

private theorem seq_at {A : Set Space} {i j : ℕ} {t : ℝ}
    (ht : line i (origin i j) t ∈ closure A) : line i (origin i j) t ∈ seqClosure A := by
  refine seq_from_line (continuous_line i j) (mem_closure_iff.mpr fun U hu h ↦ ?_)
  obtain ⟨_, ⟨u, hm, rfl⟩, ha⟩ := mem_closure_iff.mp ht _ (open_line i j _ hu)
    (mem_image_of_mem _ h)
  exact ⟨u, hm, ha⟩

instance : FrechetUrysohnSpace Space where
  closure_subset_seqClosure A p hp := by
    cases p with
    | tip => exact seq_at_tip hp
    | origin i j =>
      rw [← at_zero i (origin i j)] at hp ⊢
      exact seq_at hp
    | node i t ht =>
      rw [← off_zero i (origin i 0) ht] at hp ⊢
      exact seq_at hp

private noncomputable def row (i k : ℕ) : Space :=
  node i (1 / ((k : ℝ) + 1)) (by positivity)

private theorem row_tendsto (i : ℕ) : Tendsto (row i) atTop (𝓝 tip) := by
  have ht := ((continuous_tip_line i).tendsto 0).comp
    (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ))
  rw [at_zero] at ht
  exact ht.congr (fun n ↦ off_zero _ _ (by positivity))

private theorem diagonal (d : ℕ → ℕ) : IsOpen (range (fun i ↦ row i (d i)))ᶜ := by
  constructor
  · exact fun _ ↦ Eventually.of_forall fun j i ⟨a, he⟩ ↦ by cases he
  intro i j
  have he : line i (origin i j) ⁻¹' range (fun k ↦ row k (d k)) =
      {1 / ((d i : ℝ) + 1)} := by
    ext t
    constructor
    · rintro ⟨k, hk⟩
      unfold line at hk
      split_ifs at hk
      · cases hk
      obtain ⟨rfl, rfl⟩ := node.inj hk
      rfl
    · rintro rfl
      exact ⟨i, (off_zero _ _ (by positivity)).symm⟩
  rw [preimage_compl, he]
  exact isClosed_singleton.isOpen_compl

/-- A set converging to the apex cannot meet infinitely many rows. -/
theorem not_alphaFour : ¬ Alpha.Space .four Space := by
  refine Alpha.not_four_of_fan tip row ?_ row_tendsto fun d ↦ ?_
  · intro i j m n h
    obtain ⟨rfl, he⟩ := node.inj h
    exact ⟨rfl, by simpa using he⟩
  exact ⟨_, (diagonal d).mem_nhds (show tip ∉ range _ from fun ⟨_, h⟩ ↦ by cases h),
    fun n h ↦ h (mem_range_self n)⟩

end TopologyByExample.SplitLineFan
