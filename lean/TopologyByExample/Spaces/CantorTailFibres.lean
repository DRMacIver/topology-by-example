/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactOuterCharacter
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.Develop
import Mathlib.Data.Nat.Pairing
import Mathlib.Topology.Metrizable.Basic

/-!
# A semimetrizable space without countable type

Put an isolated countable fibre over each point of Cantor space. A basic
neighbourhood of a core point excludes its own fibre and contains a
uniform tail of nearby fibres. The height cutoff permits symmetric
neighbourhood bases while keeping each fibre closed and discrete.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CantorTailFibres

/-- Ordinary Cantor space. -/
abbrev C := ℕ → Bool

/-- The compact core with a row of isolated points above each point. -/
inductive Space where
  /-- A core point. -/
  | core (x : C)
  /-- An isolated point. -/
  | dot (x : C) (n : ℕ)

open Space

instance : Nontrivial Space :=
  ⟨core (fun _ ↦ false), dot (fun _ ↦ false) 0, fun h ↦ by cases h⟩

/-- A basic neighbourhood at a core point. -/
def block (x : C) (U : Set C) (n : ℕ) : Set Space := {z | match z with
  | core y => y ∈ U
  | dot y j => y ∈ U ∧ y ≠ x ∧ n ≤ j}

private theorem block_mono (x : C) {U V : Set C} (hs : U ⊆ V) {m n : ℕ} (hn : n ≤ m) :
    block x U m ⊆ block x V n := by
  rintro (y | ⟨y, j⟩) h
  · exact hs h
  exact ⟨hs h.1, h.2.1, hn.trans h.2.2⟩

instance : TopologicalSpace Space where
  IsOpen W := ∀ x, core x ∈ W → ∃ U : Set C, IsOpen U ∧ x ∈ U ∧ ∃ n, block x U n ⊆ W
  isOpen_univ := fun _ _ ↦ ⟨univ, isOpen_univ, trivial, 0, subset_univ _⟩
  isOpen_inter _ _ hv hw x hx := by
    obtain ⟨A, ha, hxA, a, hs⟩ := hv x hx.1
    obtain ⟨B, hb, hxB, b, ht⟩ := hw x hx.2
    exact ⟨A ∩ B, ha.inter hb, ⟨hxA, hxB⟩, max a b, subset_inter
      ((block_mono x inter_subset_left (le_max_left a b)).trans hs)
      ((block_mono x inter_subset_right (le_max_right a b)).trans ht)⟩
  isOpen_sUnion S h x hx := by
    obtain ⟨W, hw, hm⟩ := mem_sUnion.mp hx
    obtain ⟨U, ho, hu, n, hs⟩ := h W hw x hm
    exact ⟨U, ho, hu, n, hs.trans (subset_sUnion_of_mem hw)⟩

private theorem open_block (x : C) {U : Set C} (ho : IsOpen U) (n : ℕ) :
    IsOpen (block x U n) := by
  intro y hy
  by_cases he : y = x
  · subst y
    exact ⟨U, ho, hy, n, Subset.rfl⟩
  refine ⟨U \ {x}, ho.sdiff isClosed_singleton, ⟨hy, he⟩, n, ?_⟩
  rintro (z | ⟨z, j⟩) h
  · exact h.1
  exact ⟨h.1.1, h.1.2, h.2.2⟩

private theorem open_dot (x : C) (n : ℕ) : IsOpen ({dot x n} : Set Space) := by
  intro y h
  cases (show core y = dot x n from h)

private def marker (n : ℕ) : C := fun k ↦ decide (n = k)
private def zero : C := fun _ ↦ false

private def code : Space → C × C
  | core x => (x, zero)
  | dot y n => (y, marker n)

private theorem injective_code : Function.Injective code := by
  rintro (x | ⟨x, i⟩) (y | ⟨y, j⟩) h
  · exact congrArg core (congrArg Prod.fst h)
  · have he := congrFun (congrArg Prod.snd h) j
    simp [code, zero, marker] at he
  · have he := congrFun (congrArg Prod.snd h) i
    simp [code, zero, marker] at he
  have he := congrFun (congrArg Prod.snd h) i
  simp [code, marker] at he
  exact congrArg₂ dot (congrArg Prod.fst h) he.symm

private theorem continuous_code : Continuous code := by
  have ht : Tendsto marker atTop (𝓝 zero) := by
    refine tendsto_pi_nhds.mpr fun i ↦ tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_gt_atTop i] with n hn
    simp [marker, zero, hn.ne']
  refine continuous_def.mpr fun W hw x hx ↦ ?_
  obtain ⟨U, V, hu, hxu, hv, hzv, hs⟩ := mem_nhds_prod_iff'.mp (hw.mem_nhds hx)
  obtain ⟨n, hn⟩ := eventually_atTop.mp (ht (hv.mem_nhds hzv))
  refine ⟨U, hu, hxu, n, ?_⟩
  rintro (y | ⟨y, j⟩) h
  · exact hs ⟨h, hzv⟩
  exact hs ⟨h.1, hn _ h.2.2⟩

instance : T2Space Space := T2Space.of_injective_continuous injective_code continuous_code

/-- The point and the binary code of its height give a continuous injection. -/
theorem submetrizable : SubmetrizableSpace Space := by
  refine ⟨_, continuous_iff_le_induced.mp continuous_code, ?_⟩
  let : TopologicalSpace Space := induced code inferInstance
  exact (IsEmbedding.induced injective_code).metrizableSpace

/-- For a symmetric system at core points, give each dot the corresponding core neighbours. -/
def symmBall (U : C → Set C) (n : ℕ) : Space → Set Space
  | core x => block x (U x) n
  | dot y j => insert (dot y j) {z | ∃ x, z = core x ∧ dot y j ∈ block x (U x) n}

private theorem symmBall_symm (U : C → Set C) (h : ∀ x y, y ∈ U x → x ∈ U y) (n : ℕ) :
    ∀ x y, y ∈ symmBall U n x → x ∈ symmBall U n y := by
  rintro (x | ⟨x, i⟩) (y | ⟨y, j⟩) hxy
  · exact h x y hxy
  · exact .inr ⟨x, rfl, hxy⟩
  · rcases hxy with he | ⟨z, he, hz⟩
    · cases he
    cases he
    exact hz
  rcases hxy with he | ⟨z, he, -⟩
  · exact .inl he.symm
  cases he

/-- One level controls the metric radius and a second controls the height cutoff. -/
theorem semimetrizable : Develop.Semi Space := by
  let := TopologicalSpace.metrizableSpaceMetric C
  let B (i : ℕ) (x : C) := Metric.ball x (1 / (i + 1 : ℝ))
  let e := Nat.pairEquiv
  let V (n : ℕ) := symmBall (B (e.symm n).1) (e.symm n).2
  refine ⟨inferInstance, V, fun _ ↦ symmBall_symm _ (fun _ _ h ↦ Metric.mem_ball'.mp h) _,
    fun z ↦ hasBasis_iff.mpr fun W ↦ ⟨fun hw ↦ ?_, ?_⟩⟩
  · cases z with
    | core x =>
      obtain ⟨A, hs, ha, hx⟩ := mem_nhds_iff.mp hw
      obtain ⟨U, hu, hxU, n, ht⟩ := ha x hx
      obtain ⟨i, -, hi⟩ := Metric.nhds_basis_ball_inv_nat_succ.mem_iff.mp (hu.mem_nhds hxU)
      refine ⟨e (i, n), trivial, ?_⟩
      simpa only [V, Equiv.symm_apply_apply, symmBall, B] using
        ((block_mono x hi (le_refl n)).trans ht).trans hs
    | dot y j =>
      refine ⟨e (0, j + 1), trivial, ?_⟩
      simp only [V, Equiv.symm_apply_apply, symmBall]
      rintro _ (rfl | ⟨x, _, h⟩)
      · exact mem_of_mem_nhds hw
      exact (Nat.not_succ_le_self _ h.2.2).elim
  rintro ⟨n, -, hn⟩
  refine mem_of_superset ?_ hn
  cases z with
  | core x =>
    exact (open_block x Metric.isOpen_ball _).mem_nhds
      (Metric.mem_ball_self (by positivity))
  | dot y j =>
    exact mem_of_superset ((open_dot y j).mem_nhds rfl) (singleton_subset_iff.mpr (.inl rfl))

private theorem compact_core : IsCompact (range core) := by
  refine isCompact_range (continuous_def.mpr ?_)
  intro W hw
  refine isOpen_iff_forall_mem_open.mpr fun x hx ↦ ?_
  obtain ⟨U, hu, hm, _, hs⟩ := hw x hx
  exact ⟨U, fun _ h ↦ hs h, hu, hm⟩

private theorem cofinite_tails {W : Set Space} (hw : IsOpen W) (hs : range core ⊆ W) :
    ∃ s : Finset C, ∀ y ∉ s, ∀ᶠ j in atTop, dot y j ∈ W := by
  choose U ho hm m ht using fun x ↦ hw x (hs (mem_range_self x))
  obtain ⟨s, hc⟩ := isCompact_univ.elim_finite_subcover U ho
    fun x _ ↦ mem_iUnion.mpr ⟨x, hm x⟩
  refine ⟨s, fun y hy ↦ ?_⟩
  obtain ⟨x, hx, hxy⟩ := mem_iUnion₂.mp (hc (mem_univ y))
  filter_upwards [eventually_ge_atTop (m x)] with j hj
  exact ht x ⟨hxy, fun e ↦ hy (e.symm ▸ hx), hj⟩

private theorem open_away (y : C) {W : Set Space}
    (h : ∀ z ∉ W, ∃ n, z = dot y n) : IsOpen W := by
  intro x _
  by_cases he : x = y
  · subst x
    refine ⟨univ, isOpen_univ, trivial, 0, fun z hz ↦ ?_⟩
    by_contra hn
    obtain ⟨n, rfl⟩ := h z hn
    exact hz.2.1 rfl
  refine ⟨{y}ᶜ, isClosed_singleton.isOpen_compl, he, 0, fun z hz ↦ ?_⟩
  by_contra hn
  obtain ⟨n, rfl⟩ := h z hn
  exact hz.1 rfl

private theorem finite_on_fibres {K : Set Space} (hk : IsCompact K) (x : C) :
    ∀ᶠ j in atTop, dot x j ∉ K := by
  let U (n : ℕ) := {z : Space | ∀ j, z = dot x j → j ≤ n}
  have ho (n : ℕ) : IsOpen (U n) := by
    apply open_away x
    intro z hz
    by_contra! hn
    exact hz fun j hj ↦ (hn j hj).elim
  have hc : K ⊆ ⋃ n, U n := by
    intro z _
    by_cases h : ∃ j, z = dot x j
    · obtain ⟨j, rfl⟩ := h
      exact mem_iUnion.mpr ⟨j, fun _ he ↦ (dot.inj he).2.ge⟩
    exact mem_iUnion.mpr ⟨0, fun j hj ↦ (h ⟨j, hj⟩).elim⟩
  have hd : Directed (· ⊆ ·) U :=
    directed_of_isDirected_le fun _ _ h _ hz j hj ↦ (hz j hj).trans h
  obtain ⟨n, hn⟩ := hk.elim_directed_cover U ho hc hd
  filter_upwards [eventually_gt_atTop n] with j hj hm using hj.not_ge (hn hm j rfl)

/-- The compact core has no compact enlargement of countable character. -/
theorem not_countableType : ¬ CountableTypeSpace Space := by
  intro h
  obtain ⟨K, hs, hk, hb⟩ := h _ compact_core
  obtain ⟨U, ho, hu⟩ := (hasBasis_nhdsSet K).exists_antitone_subbasis
  choose s ht using fun n ↦ cofinite_tails (ho n).1 (hs.trans (ho n).2)
  have hc := countable_iUnion (fun n ↦ (s n).finite_toSet.countable)
  have hsub : (univ : Set C) ⊆ ⋃ n, (s n : Set C) := by
    intro x _
    let W := K ∪ (range (dot x))ᶜ
    have hw : IsOpen W := open_away x fun _ hz ↦ by
      obtain ⟨j, hj⟩ := not_not.mp fun h ↦ hz (.inr h)
      exact ⟨j, hj.symm⟩
    obtain ⟨n, -, hn⟩ := hu.toHasBasis.mem_iff.mp (hw.mem_nhdsSet.mpr subset_union_left)
    refine mem_iUnion.mpr ⟨n, ?_⟩
    by_contra hnx
    obtain ⟨j, hj, hm⟩ := ((ht n x hnx).and (finite_on_fibres hk x)).exists
    exact (hn hj).elim hm fun he ↦ he (mem_range_self j)
  obtain ⟨f, hf⟩ := (hc.mono hsub).exists_eq_range univ_nonempty
  obtain ⟨i, he⟩ := (show (fun n ↦ !(f n n)) ∈ range f from hf ▸ mem_univ _)
  have := congrFun he i
  simp at this

end TopologyByExample.CantorTailFibres
