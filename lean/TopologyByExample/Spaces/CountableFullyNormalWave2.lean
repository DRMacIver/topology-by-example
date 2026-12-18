/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Rat.Init
public import Mathlib.Topology.Instances.Rat
public import TopologyByExample.Spaces.RigidTreeLayer
public import TopologyByExample.Theorems.Category

/-!
# Countable fully normal witnesses

Three countable zero-dimensional / regular witnesses completing the main-property classification of
countable fully normal spaces:

* `rigidTreeLayer_prod_self_not_extremallyDisconnected`: the square of the rigid tree layer is not
  extremally disconnected (proved via a countable clopen partition of the complement of a
  non-isolated point).
* `WedgeOfRationals`: the countable wedge of copies of `ℚ` at `0` (a countable, regular,
  Fréchet–Urysohn, meagre space that is not first countable).
* `ArensRationals`: a countable, regular, sequential, meagre space that is not Fréchet–Urysohn
  (obtained by replacing each isolated point of the Arens space by a copy of `ℚ`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology

namespace TopologyByExample

/-! ### Square of a countable non-discrete zero-dimensional Hausdorff space -/

/-- The square of a countable, zero-dimensional, non-discrete T₂ space is not extremally
disconnected: partitioning `X \ {q}` into pairwise disjoint clopen sets `D n` yields an open
union `W = ⋃ n, D n ×ˢ D n` whose closure contains `(q, q)` without containing any neighbourhood
of `(q, q)`. -/
theorem not_extremallyDisconnected_prod_self_of_countable_zeroDim {X : Type*} [TopologicalSpace X]
    [Countable X] [T2Space X] [ZeroDimensionalSpace X] (hnd : ¬DiscreteTopology X) :
    ¬ExtremallyDisconnected (X × X) := by
  classical
  have hq : ∃ q : X, ¬IsOpen ({q} : Set X) := by
    by_contra hall
    push Not at hall
    exact hnd (discreteTopology_iff_isOpen_singleton.mpr hall)
  obtain ⟨q, hq_nopen⟩ := hq
  have hq_lim : ∀ U : Set X, IsOpen U → q ∈ U → ∃ x ∈ U, x ≠ q := by
    intro U hU hqU
    by_contra hnone
    push Not at hnone
    have heq : ({q} : Set X) = U := by
      ext x
      simp only [mem_singleton_iff]
      exact ⟨fun h ↦ h ▸ hqU, fun hx ↦ hnone x hx⟩
    exact hq_nopen (heq ▸ hU)
  have hbasis := zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mp ‹ZeroDimensionalSpace X›
  have hcover : ∀ x : {x : X // x ≠ q}, ∃ C : Set X, IsClopen C ∧ x.val ∈ C ∧ q ∉ C := by
    intro ⟨x, hxq⟩
    obtain ⟨C, hCcl, hxC, hCsub⟩ :=
      hbasis.exists_subset_of_mem_open (mem_compl_singleton_iff.mpr hxq) isOpen_compl_singleton
    exact ⟨C, hCcl, hxC, fun hqC ↦ hCsub hqC rfl⟩
  choose C hC_clopen hC_mem hC_not_q using hcover
  have hne_sub : Nonempty {x : X // x ≠ q} := by
    obtain ⟨x, _, hxq⟩ := hq_lim univ isOpen_univ trivial
    exact ⟨⟨x, hxq⟩⟩
  obtain ⟨e, he⟩ := exists_surjective_nat {x : X // x ≠ q}
  let D : ℕ → Set X := fun n ↦ C (e n) \ ⋃ k < n, C (e k)
  have hD_clopen : ∀ n, IsClopen (D n) := fun n ↦ by
    refine (hC_clopen (e n)).diff ?_
    have hfin : (⋃ k < n, C (e k)) = ⋃ k : Fin n, C (e k.val) := by
      ext x
      simp only [mem_iUnion, exists_prop]
      exact ⟨fun ⟨k, hk, hx⟩ ↦ ⟨⟨k, hk⟩, hx⟩, fun ⟨⟨k, hk⟩, hx⟩ ↦ ⟨k, hk, hx⟩⟩
    rw [hfin]
    exact ⟨isClosed_iUnion_of_finite fun k ↦ (hC_clopen (e k.val)).isClosed,
      isOpen_iUnion fun k ↦ (hC_clopen (e k.val)).isOpen⟩
  have hD_not_q : ∀ n, q ∉ D n := fun n h ↦ hC_not_q (e n) h.1
  have hD_disj : Pairwise fun m n ↦ Disjoint (D m) (D n) := by
    intro m n hmn
    refine Set.disjoint_left.mpr fun x hxm hxn ↦ ?_
    rcases lt_or_gt_of_ne hmn with hlt | hgt
    · exact hxn.2 (mem_iUnion.mpr ⟨m, mem_iUnion.mpr ⟨hlt, hxm.1⟩⟩)
    · exact hxm.2 (mem_iUnion.mpr ⟨n, mem_iUnion.mpr ⟨hgt, hxn.1⟩⟩)
  have hD_cover : ∀ x : X, x ≠ q → ∃ n, x ∈ D n := by
    intro x hxq
    have hex : ∃ n, x ∈ C (e n) := by
      obtain ⟨n, hn⟩ := he ⟨x, hxq⟩
      exact ⟨n, hn ▸ hC_mem ⟨x, hxq⟩⟩
    let n := Nat.find hex
    refine ⟨n, Nat.find_spec hex, ?_⟩
    intro hmem
    simp only [mem_iUnion, exists_prop] at hmem
    obtain ⟨k, hkn, hxk⟩ := hmem
    exact Nat.find_min hex hkn hxk
  let W : Set (X × X) := ⋃ n : ℕ, D n ×ˢ D n
  have hW_open : IsOpen W :=
    isOpen_iUnion fun n ↦ (hD_clopen n).isOpen.prod (hD_clopen n).isOpen
  have hqq_cl : (q, q) ∈ closure W := by
    rw [mem_closure_iff_nhds]
    intro T hT
    rw [nhds_prod_eq, Filter.mem_prod_iff] at hT
    obtain ⟨U, hU, V, hV, hUV⟩ := hT
    obtain ⟨U', hU'sub, hU'open, hqU'⟩ := mem_nhds_iff.mp hU
    obtain ⟨V', hV'sub, hV'open, hqV'⟩ := mem_nhds_iff.mp hV
    obtain ⟨x, ⟨hxU', hxV'⟩, hxq⟩ := hq_lim (U' ∩ V') (hU'open.inter hV'open) ⟨hqU', hqV'⟩
    obtain ⟨n, hxn⟩ := hD_cover x hxq
    exact ⟨(x, x), hUV ⟨hU'sub hxU', hV'sub hxV'⟩, mem_iUnion.mpr ⟨n, hxn, hxn⟩⟩
  intro hed
  have hcl_open : IsOpen (closure W) := hed.open_closure W hW_open
  have hnhds : closure W ∈ 𝓝 (q, q) := hcl_open.mem_nhds hqq_cl
  rw [nhds_prod_eq, Filter.mem_prod_iff] at hnhds
  obtain ⟨U, hU, V, hV, hUV⟩ := hnhds
  obtain ⟨U', hU'sub, hU'open, hqU'⟩ := mem_nhds_iff.mp hU
  obtain ⟨V', hV'sub, hV'open, hqV'⟩ := mem_nhds_iff.mp hV
  obtain ⟨x, hxU', hxq⟩ := hq_lim U' hU'open hqU'
  obtain ⟨n, hxn⟩ := hD_cover x hxq
  have hV''_open : IsOpen (V' \ D n) := hV'open.sdiff (hD_clopen n).isClosed
  obtain ⟨y, ⟨hyV', hyn⟩, hyq⟩ := hq_lim (V' \ D n) hV''_open ⟨hqV', hD_not_q n⟩
  obtain ⟨m, hym⟩ := hD_cover y hyq
  have hmn : m ≠ n := fun h ↦ hyn (h ▸ hym)
  have hxy_cl : (x, y) ∈ closure W := hUV ⟨hU'sub hxU', hV'sub hyV'⟩
  have hrect_open : IsOpen (D n ×ˢ D m) := (hD_clopen n).isOpen.prod (hD_clopen m).isOpen
  obtain ⟨⟨a, b⟩, ⟨han, hbm⟩, habW⟩ :=
    (mem_closure_iff.mp hxy_cl) (D n ×ˢ D m) hrect_open ⟨hxn, hym⟩
  obtain ⟨k, hak, hbk⟩ := mem_iUnion.mp habW
  have hkn : k = n := by
    by_contra h
    exact Set.disjoint_left.mp (hD_disj h) hak han
  have hkm : k = m := by
    by_contra h
    exact Set.disjoint_left.mp (hD_disj h) hbk hbm
  exact hmn (hkm.symm.trans hkn)

/-- The square of the rigid tree layer is not extremally disconnected. -/
theorem rigidTreeLayer_prod_self_not_extremallyDisconnected :
    ¬ExtremallyDisconnected (RigidTreeLayer.X × RigidTreeLayer.X) :=
  not_extremallyDisconnected_prod_self_of_countable_zeroDim RigidTreeLayer.not_discrete

/-- Helper: build `RegularSpace` from open neighbourhoods whose closures lie in any given
open neighbourhood. -/
private theorem regularSpace_of_open_closed_sep {X : Type*} [TopologicalSpace X]
    (h : ∀ x : X, ∀ U : Set X, IsOpen U → x ∈ U →
      ∃ V F : Set X, IsOpen V ∧ IsClosed F ∧ x ∈ V ∧ V ⊆ F ∧ F ⊆ U) : RegularSpace X := by
  refine RegularSpace.of_exists_mem_nhds_isClosed_subset fun {a s} hs ↦ ?_
  obtain ⟨U, hUs, hUopen, haU⟩ := mem_nhds_iff.mp hs
  obtain ⟨V, F, hV, hF, haV, hVF, hFU⟩ := h a U hUopen haU
  exact ⟨F, Filter.mem_of_superset (hV.mem_nhds haV) hVF, hF, hFU.trans hUs⟩

/-! ### Countable wedge of copies of `ℚ` at `0` -/

/-- The countable wedge of copies of `ℚ` identified at `0`: `apex` is the common origin and
`branch n q` is the nonzero rational `q` on the `n`-th branch. -/
inductive WedgeOfRationals : Type
  | apex : WedgeOfRationals
  | branch : ℕ → {q : ℚ // q ≠ 0} → WedgeOfRationals

namespace WedgeOfRationals

instance : TopologicalSpace WedgeOfRationals where
  IsOpen U :=
    (∀ n q, branch n q ∈ U → ∃ ε : ℚ, 0 < ε ∧ ∀ q' : {r : ℚ // r ≠ 0},
        |q'.val - q.val| < ε → branch n q' ∈ U) ∧
    (apex ∈ U → ∀ n : ℕ, ∃ ε : ℚ, 0 < ε ∧ ∀ q' : {r : ℚ // r ≠ 0},
        |q'.val| < ε → branch n q' ∈ U)
  isOpen_univ := ⟨fun _ _ _ ↦ ⟨1, zero_lt_one, fun _ _ ↦ trivial⟩,
    fun _ _ ↦ ⟨1, zero_lt_one, fun _ _ ↦ trivial⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨fun n q hq ↦ ?_, fun h0 n ↦ ?_⟩
    · obtain ⟨ε₁, hε₁, h1⟩ := hU.1 n q hq.1
      obtain ⟨ε₂, hε₂, h2⟩ := hV.1 n q hq.2
      exact ⟨min ε₁ ε₂, lt_min hε₁ hε₂, fun q' hq' ↦
        ⟨h1 q' (lt_of_lt_of_le hq' (min_le_left _ _)),
         h2 q' (lt_of_lt_of_le hq' (min_le_right _ _))⟩⟩
    · obtain ⟨ε₁, hε₁, h1⟩ := hU.2 h0.1 n
      obtain ⟨ε₂, hε₂, h2⟩ := hV.2 h0.2 n
      exact ⟨min ε₁ ε₂, lt_min hε₁ hε₂, fun q' hq' ↦
        ⟨h1 q' (lt_of_lt_of_le hq' (min_le_left _ _)),
         h2 q' (lt_of_lt_of_le hq' (min_le_right _ _))⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨fun n q ⟨U, hUS, hqU⟩ ↦ ?_, fun ⟨U, hUS, h0U⟩ n ↦ ?_⟩
    · obtain ⟨ε, hε, h⟩ := (hS U hUS).1 n q hqU
      exact ⟨ε, hε, fun q' hq' ↦ ⟨U, hUS, h q' hq'⟩⟩
    · obtain ⟨ε, hε, h⟩ := (hS U hUS).2 h0U n
      exact ⟨ε, hε, fun q' hq' ↦ ⟨U, hUS, h q' hq'⟩⟩

instance : Countable WedgeOfRationals := by
  let f : WedgeOfRationals → Option (ℕ × {q : ℚ // q ≠ 0})
    | apex => none
    | branch n q => some (n, q)
  refine Function.Injective.countable (f := f) fun x y h ↦ ?_
  cases x <;> cases y
  · rfl
  · cases h
  · cases h
  · injection h with h1
    injection h1 with h2 h3
    subst h2 h3
    rfl

instance : Nonempty WedgeOfRationals := ⟨apex⟩

instance : T1Space WedgeOfRationals := by
  refine ⟨fun x ↦ isOpen_compl_iff.mp ?_⟩
  cases x with
  | apex =>
    exact ⟨fun _ _ _ ↦ ⟨1, zero_lt_one, fun _ _ h ↦ by cases h⟩,
      fun h ↦ (h rfl).elim⟩
  | branch m r =>
    refine ⟨fun n q hq ↦ ?_, fun _ n ↦ ?_⟩
    · by_cases hnm : n = m
      · subst hnm
        have hqr : q.val ≠ r.val := fun h ↦ hq (congrArg (branch n) (Subtype.ext h))
        refine ⟨|q.val - r.val|, abs_pos.mpr (sub_ne_zero.mpr hqr), fun q' hq' hEq ↦ ?_⟩
        cases hEq
        rw [abs_sub_comm] at hq'
        exact (lt_irrefl _) hq'
      · exact ⟨1, zero_lt_one, fun _ _ hEq ↦ by cases hEq; exact hnm rfl⟩
    · refine ⟨|r.val|, abs_pos.mpr r.property, fun q' hq' hEq ↦ ?_⟩
      cases hEq
      exact (lt_irrefl _) hq'

instance : RegularSpace WedgeOfRationals := by
  refine regularSpace_of_open_closed_sep fun x U hU hxU ↦ ?_
  cases x with
  | apex =>
    have hε : ∀ n : ℕ, ∃ ε : ℚ, 0 < ε ∧ ∀ q' : {r : ℚ // r ≠ 0},
        |q'.val| < ε → branch n q' ∈ U := hU.2 hxU
    choose ε hε_pos hε_sub using hε
    let V : Set WedgeOfRationals := {z | match z with
      | apex => True | branch n q => |q.val| < ε n / 2}
    let F : Set WedgeOfRationals := {z | match z with
      | apex => True | branch n q => |q.val| ≤ ε n / 2}
    have hV_open : IsOpen V := by
      refine ⟨fun n q hq ↦ ?_, fun _ n ↦ ⟨ε n / 2, half_pos (hε_pos n), fun _ h ↦ h⟩⟩
      refine ⟨ε n / 2 - |q.val|, sub_pos.mpr hq, fun q' hq' ↦ ?_⟩
      change |q'.val| < ε n / 2
      have htri : |q'.val| ≤ |q'.val - q.val| + |q.val| := by
        simpa [sub_add_cancel] using abs_add_le (q'.val - q.val) q.val
      linarith
    have hF_closed : IsClosed F := by
      rw [← isOpen_compl_iff]
      refine ⟨fun n q hq ↦ ?_, fun h ↦ (h trivial).elim⟩
      have hgt : ε n / 2 < |q.val| := lt_of_not_ge hq
      refine ⟨|q.val| - ε n / 2, sub_pos.mpr hgt, fun q' hq' hle ↦ ?_⟩
      have htri : |q.val| ≤ |q'.val - q.val| + |q'.val| := by
        have := abs_add_le (q.val - q'.val) q'.val
        rw [sub_add_cancel, abs_sub_comm] at this
        exact this
      change |q'.val| ≤ ε n / 2 at hle
      linarith
    refine ⟨V, F, hV_open, hF_closed, trivial, fun z hz ↦ ?_, fun z hz ↦ ?_⟩
    · cases z with
      | apex => trivial
      | branch n q =>
        change |q.val| < ε n / 2 at hz
        exact le_of_lt hz
    · cases z with
      | apex => exact hxU
      | branch n q => exact hε_sub n q (lt_of_le_of_lt hz (half_lt_self (hε_pos n)))
  | branch m r =>
    obtain ⟨ε₀, hε₀_pos, hε₀_sub⟩ := hU.1 m r hxU
    let ε : ℚ := min ε₀ |r.val|
    have hε_pos : 0 < ε := lt_min hε₀_pos (abs_pos.mpr r.property)
    let V : Set WedgeOfRationals := {z | match z with
      | apex => False | branch n q => n = m ∧ |q.val - r.val| < ε / 2}
    let F : Set WedgeOfRationals := {z | match z with
      | apex => False | branch n q => n = m ∧ |q.val - r.val| ≤ ε / 2}
    have hV_open : IsOpen V := by
      refine ⟨fun n q hq ↦ ?_, fun h ↦ h.elim⟩
      rcases hq with ⟨rfl, hq⟩
      refine ⟨ε / 2 - |q.val - r.val|, sub_pos.mpr hq, fun q' hq' ↦ ⟨rfl, ?_⟩⟩
      have htri : |q'.val - r.val| ≤ |q'.val - q.val| + |q.val - r.val| := by
        simpa [sub_add_sub_cancel] using abs_add_le (q'.val - q.val) (q.val - r.val)
      linarith
    have hF_closed : IsClosed F := by
      rw [← isOpen_compl_iff]
      refine ⟨fun n q hq ↦ ?_, fun _ n ↦ ?_⟩
      · by_cases hnm : n = m
        · subst hnm
          have hgt : ε / 2 < |q.val - r.val| := lt_of_not_ge fun h ↦ hq ⟨rfl, h⟩
          refine ⟨|q.val - r.val| - ε / 2, sub_pos.mpr hgt, fun q' hq' hle ↦ ?_⟩
          have htri : |q.val - r.val| ≤ |q'.val - q.val| + |q'.val - r.val| := by
            have := abs_add_le (q.val - q'.val) (q'.val - r.val)
            rw [sub_add_sub_cancel, abs_sub_comm q.val q'.val] at this
            exact this
          linarith [hle.2]
        · exact ⟨1, zero_lt_one, fun _ _ h ↦ hnm h.1⟩
      · refine ⟨ε / 2, half_pos hε_pos, fun q' hq' hF ↦ ?_⟩
        have htri : |r.val| ≤ |q'.val| + |q'.val - r.val| := by
          have := abs_add_le q'.val (r.val - q'.val)
          rw [add_sub_cancel, abs_sub_comm] at this
          exact this
        have hle : ε ≤ |r.val| := min_le_right _ _
        linarith [hF.2]
    refine ⟨V, F, hV_open, hF_closed, ⟨rfl, by simp [half_pos hε_pos]⟩, fun z hz ↦ ?_,
      fun z hz ↦ ?_⟩
    · cases z with
      | apex => exact hz.elim
      | branch _ _ => exact ⟨hz.1, le_of_lt hz.2⟩
    · cases z with
      | apex => exact hz.elim
      | branch n q =>
        rcases hz with ⟨rfl, hle⟩
        exact hε₀_sub q (lt_of_le_of_lt hle
          (lt_of_lt_of_le (half_lt_self hε_pos) (min_le_left _ _)))

/-- `WedgeOfRationals` has no isolated points and is therefore meagre (not second category). -/
theorem not_secondCategory : ¬¬IsMeagre (univ : Set WedgeOfRationals) := by
  refine not_not.mpr (by_contra fun hnot ↦ ?_)
  obtain ⟨x, hx⟩ :=
    (hasIsolatedPoint_of_countable_of_not_isMeagre_univ hnot).exists_isOpen_singleton
  cases x with
  | apex =>
    obtain ⟨ε, hε, hsub⟩ := hx.2 rfl 0
    have hq_ne : ε / 2 ≠ 0 := ne_of_gt (half_pos hε)
    have hmem : branch 0 ⟨ε / 2, hq_ne⟩ ∈ ({apex} : Set WedgeOfRationals) :=
      hsub ⟨ε / 2, hq_ne⟩ (by rw [abs_of_pos (half_pos hε)]; exact half_lt_self hε)
    cases mem_singleton_iff.mp hmem
  | branch n q =>
    obtain ⟨ε, hε, hsub⟩ := hx.1 n q rfl
    let δ : ℚ := min (ε / 2) (|q.val| / 2)
    have hδ_pos : 0 < δ := lt_min (half_pos hε) (half_pos (abs_pos.mpr q.property))
    have hq'_ne : q.val + δ ≠ 0 := by
      intro h0
      have h1 : |q.val| = δ := by
        have : q.val = -δ := eq_neg_of_add_eq_zero_left h0
        rw [this, abs_neg, abs_of_pos hδ_pos]
      have h2 : δ ≤ |q.val| / 2 := min_le_right _ _
      linarith [abs_pos.mpr q.property]
    have hmem : branch n ⟨q.val + δ, hq'_ne⟩ ∈ ({branch n q} : Set WedgeOfRationals) := by
      refine hsub ⟨q.val + δ, hq'_ne⟩ ?_
      rw [add_sub_cancel_left, abs_of_pos hδ_pos]
      exact lt_of_le_of_lt (min_le_left _ _) (half_lt_self hε)
    have hEq := mem_singleton_iff.mp hmem
    injection hEq with _ hqEq
    have hval : q.val + δ = q.val := congrArg Subtype.val hqEq
    linarith

/-- `WedgeOfRationals` is Fréchet–Urysohn. -/
theorem frechetUrysohnSpace : FrechetUrysohnSpace WedgeOfRationals := by
  refine ⟨fun s x hx ↦ ?_⟩
  by_cases hxs : x ∈ s
  · exact ⟨fun _ ↦ x, fun _ ↦ hxs, tendsto_const_nhds⟩
  cases x with
  | apex =>
    have hex_branch : ∃ n : ℕ, ∀ k : ℕ, ∃ q : {r : ℚ // r ≠ 0},
        |q.val| < (1 : ℚ) / (k + 1) ∧ branch n q ∈ s := by
      by_contra hnone
      push Not at hnone
      choose K hK using hnone
      let U : Set WedgeOfRationals := {z | match z with
        | apex => True
        | branch n q => |q.val| < (1 : ℚ) / (K n + 1)}
      have hU_open : IsOpen U := by
        refine ⟨fun n q hq ↦ ?_, fun _ n ↦ ⟨(1 : ℚ) / (K n + 1), by positivity, fun _ h ↦ h⟩⟩
        refine ⟨(1 : ℚ) / (K n + 1) - |q.val|, sub_pos.mpr hq, fun q' hq' ↦ ?_⟩
        have htri : |q'.val| ≤ |q'.val - q.val| + |q.val| := by
          simpa [sub_add_cancel] using abs_add_le (q'.val - q.val) q.val
        change |q'.val| < (1 : ℚ) / (K n + 1)
        linarith
      obtain ⟨z, hzU, hzs⟩ := (mem_closure_iff.mp hx) U hU_open trivial
      cases z with
      | apex => exact hxs hzs
      | branch n q => exact hK n q hzU hzs
    obtain ⟨n, hn⟩ := hex_branch
    choose q hq_lt hq_mem using hn
    refine ⟨fun k ↦ branch n (q k), hq_mem, ?_⟩
    rw [tendsto_nhds]
    intro U hU h0U
    obtain ⟨ε, hε, hε_sub⟩ := hU.2 h0U n
    obtain ⟨K, hK⟩ := exists_nat_one_div_lt hε
    refine Filter.eventually_atTop.mpr ⟨K, fun k hk ↦ hε_sub (q k) ?_⟩
    refine (hq_lt k).trans (lt_of_le_of_lt ?_ hK)
    gcongr
  | branch n q₀ =>
    have hseq : ∀ k : ℕ, ∃ q : {r : ℚ // r ≠ 0},
        |q.val - q₀.val| < (1 : ℚ) / (k + 1) ∧ branch n q ∈ s := by
      intro k
      let U : Set WedgeOfRationals := {z | match z with
        | apex => False
        | branch m q => m = n ∧ |q.val - q₀.val| < (1 : ℚ) / (k + 1)}
      have hU_open : IsOpen U := by
        refine ⟨fun m q hq ↦ ?_, fun h ↦ h.elim⟩
        rcases hq with ⟨rfl, hq⟩
        refine ⟨(1 : ℚ) / (k + 1) - |q.val - q₀.val|, sub_pos.mpr hq, fun q' hq' ↦ ⟨rfl, ?_⟩⟩
        have htri : |q'.val - q₀.val| ≤ |q'.val - q.val| + |q.val - q₀.val| := by
          simpa [sub_add_sub_cancel] using abs_add_le (q'.val - q.val) (q.val - q₀.val)
        linarith
      have hmem0 : branch n q₀ ∈ U := ⟨rfl, by simp only [sub_self, abs_zero]; positivity⟩
      obtain ⟨z, hzU, hzs⟩ := (mem_closure_iff.mp hx) U hU_open hmem0
      cases z with
      | apex => exact hzU.elim
      | branch m q =>
        rcases hzU with ⟨rfl, hlt⟩
        exact ⟨q, hlt, hzs⟩
    choose q hq_lt hq_mem using hseq
    refine ⟨fun k ↦ branch n (q k), hq_mem, ?_⟩
    rw [tendsto_nhds]
    intro U hU hmemU
    obtain ⟨ε, hε, hε_sub⟩ := hU.1 n q₀ hmemU
    obtain ⟨K, hK⟩ := exists_nat_one_div_lt hε
    refine Filter.eventually_atTop.mpr ⟨K, fun k hk ↦ hε_sub (q k) ?_⟩
    refine (hq_lt k).trans (lt_of_le_of_lt ?_ hK)
    gcongr

/-- `WedgeOfRationals` is not first countable at `apex`. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology WedgeOfRationals := by
  intro hfc
  obtain ⟨B, hB⟩ := (nhds (apex : WedgeOfRationals)).exists_antitone_basis
  have hmem : ∀ k : ℕ, B k ∈ 𝓝 (apex : WedgeOfRationals) := fun k ↦ hB.mem_iff.mpr ⟨k, Subset.rfl⟩
  have hε : ∀ k : ℕ, ∃ ε : ℚ, 0 < ε ∧ ∀ q : {r : ℚ // r ≠ 0}, |q.val| < ε → branch k q ∈ B k := by
    intro k
    obtain ⟨U, hUsub, hUopen, h0U⟩ := mem_nhds_iff.mp (hmem k)
    obtain ⟨ε, hε, h⟩ := hUopen.2 h0U k
    exact ⟨ε, hε, fun q hq ↦ hUsub (h q hq)⟩
  choose ε hε_pos hε_sub using hε
  let bad : ℕ → {r : ℚ // r ≠ 0} := fun k ↦ ⟨ε k / 2, ne_of_gt (half_pos (hε_pos k))⟩
  let V : Set WedgeOfRationals := {z | ∀ k : ℕ, z ≠ branch k (bad k)}
  have hV_open : IsOpen V := by
    refine ⟨fun n q hq ↦ ?_, fun _ n ↦ ?_⟩
    · have hne : q.val ≠ (bad n).val := fun h ↦ hq n (congrArg (branch n) (Subtype.ext h))
      refine ⟨|q.val - (bad n).val|, abs_pos.mpr (sub_ne_zero.mpr hne), fun q' hq' k hEq ↦ ?_⟩
      cases hEq
      rw [abs_sub_comm] at hq'
      exact (lt_irrefl _) hq'
    · refine ⟨|(bad n).val|, abs_pos.mpr (bad n).property, fun q' hq' k hEq ↦ ?_⟩
      cases hEq
      exact (lt_irrefl _) hq'
  have hV_nhds : V ∈ 𝓝 (apex : WedgeOfRationals) :=
    hV_open.mem_nhds fun k h ↦ by cases h
  obtain ⟨k, hk⟩ := hB.mem_iff.mp hV_nhds
  have hin : branch k (bad k) ∈ B k :=
    hε_sub k (bad k) (by
      change |ε k / 2| < ε k
      rw [abs_of_pos (half_pos (hε_pos k))]
      exact half_lt_self (hε_pos k))
  exact hk hin k rfl

end WedgeOfRationals

/-! ### Crowded sequential non-Fréchet–Urysohn countable regular space (`ArensRationals`) -/

/-- The Arens space with each isolated point replaced by a copy of `ℚ`: `apex` is the apex,
`mid n` is the `n`-th intermediate point, and `leaf n m q` is `q ∈ ℚ` in the `(n, m)`-th leaf
copy of `ℚ`. -/
inductive ArensRationals : Type
  | apex : ArensRationals
  | mid : ℕ → ArensRationals
  | leaf : ℕ → ℕ → ℚ → ArensRationals

namespace ArensRationals

instance : TopologicalSpace ArensRationals where
  IsOpen U :=
    (∀ n m q, leaf n m q ∈ U → ∃ ε : ℚ, 0 < ε ∧ ∀ q' : ℚ, |q' - q| < ε → leaf n m q' ∈ U) ∧
    (∀ n, mid n ∈ U → ∃ M : ℕ, ∀ m ≥ M, ∀ q : ℚ, leaf n m q ∈ U) ∧
    (apex ∈ U → ∃ N : ℕ, ∀ n ≥ N, mid n ∈ U ∧ ∃ M : ℕ, ∀ m ≥ M, ∀ q : ℚ, leaf n m q ∈ U)
  isOpen_univ := ⟨fun _ _ _ _ ↦ ⟨1, zero_lt_one, fun _ _ ↦ trivial⟩,
    fun _ _ ↦ ⟨0, fun _ _ _ ↦ trivial⟩,
    fun _ ↦ ⟨0, fun _ _ ↦ ⟨trivial, 0, fun _ _ _ ↦ trivial⟩⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨fun n m q h ↦ ?_, fun n h ↦ ?_, fun h ↦ ?_⟩
    · obtain ⟨ε₁, hε₁, h1⟩ := hU.1 n m q h.1
      obtain ⟨ε₂, hε₂, h2⟩ := hV.1 n m q h.2
      exact ⟨min ε₁ ε₂, lt_min hε₁ hε₂, fun q' hq' ↦
        ⟨h1 q' (lt_of_lt_of_le hq' (min_le_left _ _)),
         h2 q' (lt_of_lt_of_le hq' (min_le_right _ _))⟩⟩
    · obtain ⟨M₁, h1⟩ := hU.2.1 n h.1
      obtain ⟨M₂, h2⟩ := hV.2.1 n h.2
      exact ⟨max M₁ M₂, fun m hm q ↦
        ⟨h1 m (le_trans (le_max_left _ _) hm) q, h2 m (le_trans (le_max_right _ _) hm) q⟩⟩
    · obtain ⟨N₁, h1⟩ := hU.2.2 h.1
      obtain ⟨N₂, h2⟩ := hV.2.2 h.2
      refine ⟨max N₁ N₂, fun n hn ↦ ?_⟩
      obtain ⟨hm1, M₁, hM1⟩ := h1 n (le_trans (le_max_left _ _) hn)
      obtain ⟨hm2, M₂, hM2⟩ := h2 n (le_trans (le_max_right _ _) hn)
      exact ⟨⟨hm1, hm2⟩, max M₁ M₂, fun m hm q ↦
        ⟨hM1 m (le_trans (le_max_left _ _) hm) q, hM2 m (le_trans (le_max_right _ _) hm) q⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨fun n m q ⟨U, hUS, hU⟩ ↦ ?_, fun n ⟨U, hUS, hU⟩ ↦ ?_, fun ⟨U, hUS, hU⟩ ↦ ?_⟩
    · obtain ⟨ε, hε, h⟩ := (hS U hUS).1 n m q hU
      exact ⟨ε, hε, fun q' hq' ↦ ⟨U, hUS, h q' hq'⟩⟩
    · obtain ⟨M, h⟩ := (hS U hUS).2.1 n hU
      exact ⟨M, fun m hm q ↦ ⟨U, hUS, h m hm q⟩⟩
    · obtain ⟨N, h⟩ := (hS U hUS).2.2 hU
      refine ⟨N, fun n hn ↦ ?_⟩
      obtain ⟨hm, M, hM⟩ := h n hn
      exact ⟨⟨U, hUS, hm⟩, M, fun m hm' q ↦ ⟨U, hUS, hM m hm' q⟩⟩

instance : Countable ArensRationals := by
  let f : ArensRationals → Option (ℕ × Option (ℕ × ℚ))
    | apex => none
    | mid n => some (n, none)
    | leaf n m q => some (n, some (m, q))
  refine Function.Injective.countable (f := f) fun x y h ↦ ?_
  cases x <;> cases y
  · rfl
  · cases h
  · cases h
  · cases h
  · injection h with h1
    injection h1 with h2 _
    subst h2
    rfl
  · injection h with h1
    have h2 := congrArg Prod.snd h1
    cases h2
  · cases h
  · injection h with h1
    have h2 := congrArg Prod.snd h1
    cases h2
  · injection h with h1
    injection h1 with h2 h3
    injection h3 with h4
    injection h4 with h5 h6
    subst h2 h5 h6
    rfl

instance : Nonempty ArensRationals := ⟨apex⟩

instance : T1Space ArensRationals := by
  refine ⟨fun x ↦ isOpen_compl_iff.mp ?_⟩
  cases x with
  | apex =>
    exact ⟨fun _ _ _ _ ↦ ⟨1, zero_lt_one, fun _ _ h ↦ by cases h⟩,
      fun _ _ ↦ ⟨0, fun _ _ _ h ↦ by cases h⟩,
      fun h ↦ (h rfl).elim⟩
  | mid n₀ =>
    exact ⟨fun _ _ _ _ ↦ ⟨1, zero_lt_one, fun _ _ h ↦ by cases h⟩,
      fun _ _ ↦ ⟨0, fun _ _ _ h ↦ by cases h⟩,
      fun _ ↦ ⟨n₀ + 1, fun n hn ↦ ⟨fun h ↦ by cases h; omega,
        0, fun _ _ _ h ↦ by cases h⟩⟩⟩
  | leaf n₀ m₀ q₀ =>
    refine ⟨fun n m q hq ↦ ?_, fun _ _ ↦ ⟨m₀ + 1, fun m hm _ h ↦ by cases h; omega⟩,
      fun _ ↦ ⟨n₀ + 1, fun n hn ↦ ⟨(fun h ↦ by cases h),
        0, fun _ _ _ h ↦ by cases h; omega⟩⟩⟩
    by_cases hnm : n = n₀ ∧ m = m₀
    · rcases hnm with ⟨rfl, rfl⟩
      have hne : q ≠ q₀ := fun h ↦ hq (congrArg (leaf n m) h)
      refine ⟨|q - q₀|, abs_pos.mpr (sub_ne_zero.mpr hne), fun q' hq' hEq ↦ ?_⟩
      cases hEq
      rw [abs_sub_comm] at hq'
      exact (lt_irrefl _) hq'
    · exact ⟨1, zero_lt_one, fun _ _ hEq ↦ by cases hEq; exact hnm ⟨rfl, rfl⟩⟩

instance : RegularSpace ArensRationals := by
  refine regularSpace_of_open_closed_sep fun x U hU hxU ↦ ?_
  cases x with
  | apex =>
    obtain ⟨N, hN⟩ := hU.2.2 hxU
    have hM : ∀ n : ℕ, ∃ M : ℕ, n ≥ N → ∀ m ≥ M, ∀ q : ℚ, leaf n m q ∈ U := fun n ↦ by
      by_cases hn : n ≥ N
      · obtain ⟨_, M, hM⟩ := hN n hn
        exact ⟨M, fun _ ↦ hM⟩
      · exact ⟨0, fun h ↦ (hn h).elim⟩
    choose M hM_spec using hM
    let V : Set ArensRationals := {z | match z with
      | apex => True
      | mid n => n ≥ N
      | leaf n m _ => n ≥ N ∧ m ≥ M n}
    have hV_open : IsOpen V :=
      ⟨fun _ _ _ h ↦ ⟨1, zero_lt_one, fun _ _ ↦ h⟩,
       fun n hn ↦ ⟨M n, fun m hm _ ↦ ⟨hn, hm⟩⟩,
       fun _ ↦ ⟨N, fun n hn ↦ ⟨hn, M n, fun m hm _ ↦ ⟨hn, hm⟩⟩⟩⟩
    have hV_closed : IsClosed V := by
      rw [← isOpen_compl_iff]
      exact ⟨fun _ _ _ h ↦ ⟨1, zero_lt_one, fun _ _ ↦ h⟩,
        fun _ hn ↦ ⟨0, fun _ _ _ h ↦ hn h.1⟩,
        fun h ↦ (h trivial).elim⟩
    refine ⟨V, V, hV_open, hV_closed, trivial, Subset.rfl, fun z hz ↦ ?_⟩
    cases z with
    | apex => exact hxU
    | mid n => exact (hN n hz).1
    | leaf n m q => exact hM_spec n hz.1 m hz.2 q
  | mid n₀ =>
    obtain ⟨M, hM⟩ := hU.2.1 n₀ hxU
    let V : Set ArensRationals := {z | match z with
      | apex => False
      | mid n => n = n₀
      | leaf n m _ => n = n₀ ∧ m ≥ M}
    have hV_open : IsOpen V :=
      ⟨fun _ _ _ h ↦ ⟨1, zero_lt_one, fun _ _ ↦ h⟩,
       fun n hn ↦ ⟨M, fun m hm _ ↦ ⟨hn, hm⟩⟩,
       fun h ↦ h.elim⟩
    have hV_closed : IsClosed V := by
      rw [← isOpen_compl_iff]
      exact ⟨fun _ _ _ h ↦ ⟨1, zero_lt_one, fun _ _ ↦ h⟩,
        fun _ hn ↦ ⟨0, fun _ _ _ h ↦ hn h.1⟩,
        fun _ ↦ ⟨n₀ + 1, fun n hn ↦ ⟨fun h ↦ by rw [h] at hn; omega,
          0, fun _ _ _ h ↦ by rw [h.1] at hn; omega⟩⟩⟩
    refine ⟨V, V, hV_open, hV_closed, rfl, Subset.rfl, fun z hz ↦ ?_⟩
    cases z with
    | apex => exact hz.elim
    | mid n => exact hz ▸ hxU
    | leaf n m q => exact hz.1 ▸ hM m hz.2 q
  | leaf n₀ m₀ q₀ =>
    obtain ⟨ε, hε, hε_sub⟩ := hU.1 n₀ m₀ q₀ hxU
    let V : Set ArensRationals := {z | match z with
      | leaf n m q => n = n₀ ∧ m = m₀ ∧ |q - q₀| < ε / 2
      | _ => False}
    let F : Set ArensRationals := {z | match z with
      | leaf n m q => n = n₀ ∧ m = m₀ ∧ |q - q₀| ≤ ε / 2
      | _ => False}
    have hV_open : IsOpen V := by
      refine ⟨fun n m q hq ↦ ?_, fun _ h ↦ h.elim, fun h ↦ h.elim⟩
      rcases hq with ⟨rfl, rfl, hq⟩
      refine ⟨ε / 2 - |q - q₀|, sub_pos.mpr hq, fun q' hq' ↦ ⟨rfl, rfl, ?_⟩⟩
      have htri : |q' - q₀| ≤ |q' - q| + |q - q₀| := by
        simpa [sub_add_sub_cancel] using abs_add_le (q' - q) (q - q₀)
      linarith
    have hF_closed : IsClosed F := by
      rw [← isOpen_compl_iff]
      refine ⟨fun n m q hq ↦ ?_, fun _ _ ↦ ⟨m₀ + 1, fun m hm _ h ↦ by rw [h.2.1] at hm; omega⟩,
        fun _ ↦ ⟨n₀ + 1, fun n hn ↦ ⟨fun h ↦ h.elim,
          0, fun _ _ _ h ↦ by rw [h.1] at hn; omega⟩⟩⟩
      by_cases hnm : n = n₀ ∧ m = m₀
      · rcases hnm with ⟨rfl, rfl⟩
        have hgt : ε / 2 < |q - q₀| := lt_of_not_ge fun h ↦ hq ⟨rfl, rfl, h⟩
        refine ⟨|q - q₀| - ε / 2, sub_pos.mpr hgt, fun q' hq' hle ↦ ?_⟩
        have htri : |q - q₀| ≤ |q' - q| + |q' - q₀| := by
          have := abs_add_le (q - q') (q' - q₀)
          rw [sub_add_sub_cancel, abs_sub_comm q q'] at this
          exact this
        linarith [hle.2.2]
      · exact ⟨1, zero_lt_one, fun _ _ h ↦ hnm ⟨h.1, h.2.1⟩⟩
    refine ⟨V, F, hV_open, hF_closed, ⟨rfl, rfl, by simp [half_pos hε]⟩, fun z hz ↦ ?_,
      fun z hz ↦ ?_⟩
    · cases z with
      | apex => exact hz.elim
      | mid _ => exact hz.elim
      | leaf _ _ _ => exact ⟨hz.1, hz.2.1, le_of_lt hz.2.2⟩
    · cases z with
      | apex => exact hz.elim
      | mid _ => exact hz.elim
      | leaf n m q =>
        rcases hz with ⟨rfl, rfl, hle⟩
        exact hε_sub q (lt_of_le_of_lt hle (half_lt_self hε))

/-- `ArensRationals` has no isolated points and is therefore meagre (not second category). -/
theorem not_secondCategory : ¬¬IsMeagre (univ : Set ArensRationals) := by
  refine not_not.mpr (by_contra fun hnot ↦ ?_)
  obtain ⟨x, hx⟩ :=
    (hasIsolatedPoint_of_countable_of_not_isMeagre_univ hnot).exists_isOpen_singleton
  cases x with
  | apex =>
    obtain ⟨N, hN⟩ := hx.2.2 rfl
    cases (hN N le_rfl).1
  | mid n =>
    obtain ⟨M, hM⟩ := hx.2.1 n rfl
    cases hM M le_rfl 0
  | leaf n m q =>
    obtain ⟨ε, hε, hsub⟩ := hx.1 n m q rfl
    have hmem : leaf n m (q + ε / 2) = leaf n m q :=
      hsub (q + ε / 2) (by
        rw [add_sub_cancel_left, abs_of_pos (half_pos hε)]
        exact half_lt_self hε)
    injection hmem with _ _ h4
    linarith

/-- `ArensRationals` is sequential. -/
theorem sequentialSpace : SequentialSpace ArensRationals := by
  refine ⟨fun F hF ↦ isOpen_compl_iff.mp ?_⟩
  have hleaf : ∀ n m q, leaf n m q ∉ F →
      ∃ ε : ℚ, 0 < ε ∧ ∀ q' : ℚ, |q' - q| < ε → leaf n m q' ∉ F := by
    intro n m q hq
    by_contra hno
    push Not at hno
    have hseq : ∀ k : ℕ, ∃ q' : ℚ, |q' - q| < (1 : ℚ) / (k + 1) ∧ leaf n m q' ∈ F :=
      fun k ↦ hno ((1 : ℚ) / (k + 1)) (by positivity)
    choose u hu_lt hu_mem using hseq
    have htend : Tendsto (fun k ↦ leaf n m (u k)) atTop (𝓝 (leaf n m q)) := by
      rw [tendsto_nhds]
      intro U hU hmemU
      obtain ⟨ε, hε, hε_sub⟩ := hU.1 n m q hmemU
      obtain ⟨K, hK⟩ := exists_nat_one_div_lt hε
      refine Filter.eventually_atTop.mpr ⟨K, fun k hk ↦ hε_sub (u k) ?_⟩
      refine (hu_lt k).trans (lt_of_le_of_lt ?_ hK)
      gcongr
    exact hq (hF hu_mem htend)
  have hmid : ∀ n, mid n ∉ F → ∃ M : ℕ, ∀ m ≥ M, ∀ q : ℚ, leaf n m q ∉ F := by
    intro n hn
    by_contra hno
    push Not at hno
    have hseq : ∀ k : ℕ, ∃ m ≥ k, ∃ q : ℚ, leaf n m q ∈ F := hno
    choose m hm_ge q hq_mem using hseq
    have htend : Tendsto (fun k ↦ leaf n (m k) (q k)) atTop (𝓝 (mid n)) := by
      rw [tendsto_nhds]
      intro U hU hmemU
      obtain ⟨M, hM⟩ := hU.2.1 n hmemU
      exact Filter.eventually_atTop.mpr ⟨M, fun k hk ↦ hM (m k) (le_trans hk (hm_ge k)) (q k)⟩
    exact hn (hF hq_mem htend)
  refine ⟨hleaf, hmid, fun h0 ↦ ?_⟩
  have hN : ∃ N : ℕ, ∀ n ≥ N, mid n ∉ F := by
    by_contra hno
    push Not at hno
    choose n hn_ge hn_mem using hno
    have htend : Tendsto (fun k ↦ mid (n k)) atTop (𝓝 (apex : ArensRationals)) := by
      rw [tendsto_nhds]
      intro U hU hmemU
      obtain ⟨N, hN⟩ := hU.2.2 hmemU
      exact Filter.eventually_atTop.mpr ⟨N, fun k hk ↦ (hN (n k) (le_trans hk (hn_ge k))).1⟩
    exact h0 (hF hn_mem htend)
  obtain ⟨N, hN⟩ := hN
  exact ⟨N, fun n hn ↦ ⟨hN n hn, hmid n (hN n hn)⟩⟩

/-- `ArensRationals` is not Fréchet–Urysohn: `apex` lies in the closure of `{leaf n m 0}`, yet no
sequence in that set converges to `apex`. -/
theorem not_frechetUrysohnSpace : ¬FrechetUrysohnSpace ArensRationals := by
  intro hfu
  let S : Set ArensRationals := {z | ∃ n m : ℕ, z = leaf n m 0}
  have h0cl : (apex : ArensRationals) ∈ closure S := by
    rw [mem_closure_iff]
    intro U hU h0U
    obtain ⟨N, hN⟩ := hU.2.2 h0U
    obtain ⟨_, M, hM⟩ := hN N le_rfl
    exact ⟨leaf N M 0, hM M le_rfl 0, N, M, rfl⟩
  have h0seq : (apex : ArensRationals) ∈ seqClosure S :=
    hfu.closure_subset_seqClosure S h0cl
  obtain ⟨u, huS, htend⟩ := h0seq
  choose f g hfg using huS
  by_cases hinf : ∃ n₀ : ℕ, ∀ K : ℕ, ∃ k ≥ K, f k = n₀
  · obtain ⟨n₀, hn₀⟩ := hinf
    let U : Set ArensRationals := {z | match z with
      | apex => True
      | mid n => n ≥ n₀ + 1
      | leaf n _ _ => n ≥ n₀ + 1}
    have hU_open : IsOpen U :=
      ⟨fun _ _ _ h ↦ ⟨1, zero_lt_one, fun _ _ ↦ h⟩,
       fun _ h ↦ ⟨0, fun _ _ _ ↦ h⟩,
       fun _ ↦ ⟨n₀ + 1, fun _ h ↦ ⟨h, 0, fun _ _ _ ↦ h⟩⟩⟩
    obtain ⟨K, hK⟩ := Filter.eventually_atTop.mp (htend.eventually (hU_open.mem_nhds trivial))
    obtain ⟨k, hkK, hfk⟩ := hn₀ K
    have hmem : u k ∈ U := hK k hkK
    rw [hfg k, hfk] at hmem
    change n₀ ≥ n₀ + 1 at hmem
    omega
  · push Not at hinf
    choose B hB using hinf
    let M : ℕ → ℕ := fun n ↦ (Finset.range (B n)).sup g + 1
    let U : Set ArensRationals := {z | match z with
      | apex => True
      | mid _ => True
      | leaf n m _ => m ≥ M n}
    have hU_open : IsOpen U :=
      ⟨fun _ _ _ h ↦ ⟨1, zero_lt_one, fun _ _ ↦ h⟩,
       fun n _ ↦ ⟨M n, fun _ hm _ ↦ hm⟩,
       fun _ ↦ ⟨0, fun n _ ↦ ⟨trivial, M n, fun _ hm _ ↦ hm⟩⟩⟩
    obtain ⟨K, hK⟩ := Filter.eventually_atTop.mp (htend.eventually (hU_open.mem_nhds trivial))
    have hmem : u K ∈ U := hK K le_rfl
    rw [hfg K] at hmem
    change g K ≥ M (f K) at hmem
    have hlt : K < B (f K) := by
      by_contra hge
      exact hB (f K) K (not_lt.mp hge) rfl
    have hle : g K ≤ (Finset.range (B (f K))).sup g :=
      Finset.le_sup (f := g) (Finset.mem_range.mpr hlt)
    dsimp only [M] at hmem
    omega

end ArensRationals

end TopologyByExample
