/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.CompactHausdorffBatch7ScatteredRadial
public import TopologyByExample.OpenProblems.Definitions

/-!
# Locally compact topologies on `ω₁ × ℕ` from ladders of tuples

A *ladder of tuples* assigns to every countable ordinal `μ` a number `q μ` and a sequence of
`q μ`-tuples of distinct points of `ω₁ × ℕ` with first coordinates (levels) below `μ`, whose levels
converge to `μ` if `q μ > 0`. We construct a locally compact Hausdorff topology on `ω₁ × ℕ` such
that

* the tuples at `μ` converge coordinatewise to `((μ, 0), …, (μ, q μ - 1))`;
* the set of points of level less than `μ` is open, and it is closed if `q μ = 0`.

The basic neighbourhoods `nhd x m` of a point `x = (μ, i)` consist of `x` and basic neighbourhoods
of the `i`-th coordinates of all tuples at `μ` with index `k ≥ m`. The latter are chosen by
recursion on `μ` such that for different tuples and different coordinates they are disjoint.

This is a variant of a construction of A. J. Ostaszewski.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.CptLadderSpace

/-- The points: countable ordinals (levels) with a natural number. -/
abbrev Pt := OmegaOne × ℕ

/-- A ladder of tuples. -/
structure Ladder where
  /-- The length of the tuples at a level. -/
  q : OmegaOne → ℕ
  /-- The coordinate `i < q μ` of the `k`-th tuple at the level `μ`. -/
  z : OmegaOne → ℕ → ℕ → Pt
  /-- A sequence of ordinals below the levels of the tuples. -/
  g : OmegaOne → ℕ → OmegaOne
  lt_z : ∀ μ k i, i < q μ → g μ k < (z μ k i).1
  z_lt : ∀ μ k i, i < q μ → (z μ k i).1 < μ
  cof : ∀ μ, 0 < q μ → ∀ β < μ, ∀ᶠ k in atTop, β ≤ g μ k
  step : ∀ μ j k i, i < q μ → j < k → (z μ j i).1 ≤ g μ k
  inj : ∀ μ k i j, i < q μ → j < q μ → z μ k i = z μ k j → i = j

variable (L : Ladder)

namespace Ladder

/-- The neighbourhoods with index `n` of the coordinates of the `k`-th tuple at `μ` are above
`g μ k` and disjoint. -/
def Good (μ : OmegaOne) (T : Pt → ℕ → Set Pt) (k n : ℕ) : Prop :=
  ∀ i < L.q μ, (∀ y ∈ T (L.z μ k i) n, L.g μ k < y.1) ∧
    ∀ j < L.q μ, i ≠ j → Disjoint (T (L.z μ k i) n) (T (L.z μ k j) n)

/-- The neighbourhoods at the level `μ` in terms of those of lower level. -/
def level (μ : OmegaOne) (T : Pt → ℕ → Set Pt) (i m : ℕ) : Set Pt :=
  insert (μ, i) {y | i < L.q μ ∧ ∃ k ≥ m, y ∈ T (L.z μ k i) (sInf {n | L.Good μ T k n})}

open Classical in
/-- The neighbourhoods, by recursion on the level. -/
noncomputable def nhds' : OmegaOne → ℕ → ℕ → Set Pt :=
  WellFounded.fix (C := fun _ ↦ ℕ → ℕ → Set Pt) (wellFounded_lt (α := OmegaOne)) fun μ r ↦
    L.level μ fun y n ↦ if h : y.1 < μ then r y.1 h y.2 n else ∅

/-- The basic neighbourhoods. -/
noncomputable def nhd (x : Pt) (m : ℕ) : Set Pt := L.nhds' x.1 x.2 m

/-- The index of the neighbourhoods chosen for the `k`-th tuple at `μ`. -/
noncomputable def pick (μ : OmegaOne) (k : ℕ) : ℕ := sInf {n | L.Good μ L.nhd k n}

variable {L}

theorem mem_nhd {x y : Pt} {m : ℕ} : y ∈ L.nhd x m ↔
    y = x ∨ x.2 < L.q x.1 ∧ ∃ k ≥ m, y ∈ L.nhd (L.z x.1 k x.2) (L.pick x.1 k) := by
  classical
  obtain ⟨μ, i⟩ := x
  let T : Pt → ℕ → Set Pt := fun y n ↦ if _h : y.1 < μ then L.nhd y n else ∅
  have h₀ : L.nhds' μ = L.level μ T := WellFounded.fix_eq _ _ μ
  have h₁ : L.nhd (μ, i) m = L.level μ T i m := congrFun (congrFun h₀ i) m
  have h₂ (k i) (hi : i < L.q μ) (n) : T (L.z μ k i) n = L.nhd (L.z μ k i) n :=
    dite_eq_left (L.z_lt μ k i hi)
  have h₃ (k n) : L.Good μ T k n ↔ L.Good μ L.nhd k n := by
    refine forall₂_congr fun i hi ↦ ?_
    rw [h₂ k i hi]
    refine and_congr_right fun _ ↦ forall₂_congr fun j hj ↦ ?_
    rw [h₂ k j hj]
  rw [h₁, level, mem_insert_iff, mem_ofPred_eq]
  refine or_congr_right (and_congr_right fun hi ↦ ?_)
  refine exists_congr fun k ↦ and_congr_right fun _ ↦ ?_
  simp only [h₃, h₂ k i hi]
  rfl

theorem self_mem (x : Pt) (m : ℕ) : x ∈ L.nhd x m := mem_nhd.2 (Or.inl rfl)

theorem nhd_anti (x : Pt) : Antitone (L.nhd x) := fun a b hab y hy ↦ by
  rcases mem_nhd.1 hy with rfl | ⟨hi, k, hk, h⟩
  · exact self_mem _ _
  · exact mem_nhd.2 (Or.inr ⟨hi, k, hab.trans hk, h⟩)

theorem level_le {x y : Pt} {m : ℕ} (h : y ∈ L.nhd x m) : y.1 ≤ x.1 := by
  obtain ⟨μ, i⟩ := x
  induction μ using WellFoundedLT.induction generalizing i m with
  | ind μ ih =>
    rcases mem_nhd.1 h with rfl | ⟨hi, k, -, hy⟩
    · exact le_rfl
    · exact (ih _ (L.z_lt μ k i hi) _ hy).trans (L.z_lt μ k i hi).le

theorem level_lt {x y : Pt} {m : ℕ} (h : y ∈ L.nhd x m) (hne : y ≠ x) : y.1 < x.1 := by
  rcases mem_nhd.1 h with rfl | ⟨hi, k, -, hy⟩
  · exact (hne rfl).elim
  · exact (level_le hy).trans_lt (L.z_lt _ k _ hi)

/-- Neighbourhoods are above given lower levels and disjoint for different points, and suitable
neighbourhoods are chosen for all tuples. -/
theorem main (μ : OmegaOne) :
    (∀ i, ∀ γ < μ, ∀ᶠ m in atTop, ∀ y ∈ L.nhd (μ, i) m, γ < y.1) ∧
      (∀ i, ∀ y : Pt, y.1 ≤ μ → y ≠ (μ, i) →
        ∀ᶠ m in atTop, Disjoint (L.nhd (μ, i) m) (L.nhd y m)) ∧
      ∀ k, L.Good μ L.nhd k (L.pick μ k) := by
  induction μ using WellFoundedLT.induction with
  | ind μ ih =>
    have hsep (x y : Pt) (hx : x.1 < μ) (hy : y.1 < μ) (hne : x ≠ y) :
        ∀ᶠ m in atTop, Disjoint (L.nhd x m) (L.nhd y m) := by
      rcases le_total y.1 x.1 with h | h
      · exact (ih x.1 hx).2.1 x.2 y h hne.symm
      · exact ((ih y.1 hy).2.1 y.2 x h hne).mono fun m hm ↦ hm.symm
    have hgood (k) : L.Good μ L.nhd k (L.pick μ k) := by
      have h : ∀ᶠ n in atTop, L.Good μ L.nhd k n := by
        have h₁ : ∀ᶠ n in atTop, ∀ i ∈ Finset.range (L.q μ),
            ∀ y ∈ L.nhd (L.z μ k i) n, L.g μ k < y.1 := by
          refine (Finset.eventually_all _).2 fun i hi ↦ ?_
          have hi := Finset.mem_range.1 hi
          exact (ih _ (L.z_lt μ k i hi)).1 _ _ (L.lt_z μ k i hi)
        have h₂ : ∀ᶠ n in atTop, ∀ i ∈ Finset.range (L.q μ), ∀ j ∈ Finset.range (L.q μ),
            i ≠ j → Disjoint (L.nhd (L.z μ k i) n) (L.nhd (L.z μ k j) n) := by
          refine (Finset.eventually_all _).2 fun i hi ↦ (Finset.eventually_all _).2 fun j hj ↦ ?_
          have hi := Finset.mem_range.1 hi
          have hj := Finset.mem_range.1 hj
          by_cases hij : i = j
          · exact Eventually.of_forall fun _ h ↦ (h hij).elim
          · exact (hsep _ _ (L.z_lt μ k i hi) (L.z_lt μ k j hj)
              fun h ↦ hij (L.inj μ k i j hi hj h)).mono fun _ h _ ↦ h
        filter_upwards [h₁, h₂] with n h₁ h₂ i hi
        exact ⟨h₁ i (Finset.mem_range.2 hi),
          fun j hj ↦ h₂ i (Finset.mem_range.2 hi) j (Finset.mem_range.2 hj)⟩
      exact Nat.sInf_mem (s := {n | L.Good μ L.nhd k n}) h.exists
    have havoid (i) (γ) (hγ : γ < μ) : ∀ᶠ m in atTop, ∀ y ∈ L.nhd (μ, i) m, γ < y.1 := by
      by_cases hi : i < L.q μ
      · obtain ⟨m₀, hm₀⟩ := eventually_atTop.1 (L.cof μ (Nat.zero_lt_of_lt hi) γ hγ)
        filter_upwards [eventually_ge_atTop m₀] with m hm y hy
        rcases mem_nhd.1 hy with rfl | ⟨-, k, hk, h⟩
        · exact hγ
        · exact (hm₀ k (hm.trans hk)).trans_lt ((hgood k i hi).1 y h)
      · refine Eventually.of_forall fun m y hy ↦ ?_
        rcases mem_nhd.1 hy with rfl | ⟨h, -⟩
        · exact hγ
        · exact (hi h).elim
    refine ⟨havoid, fun i y hy hne ↦ ?_, hgood⟩
    rcases hy.lt_or_eq with hlt | heq
    · filter_upwards [havoid i y.1 hlt] with m hm
      exact Set.disjoint_left.2 fun t h₁ h₂ ↦ (hm t h₁).not_ge (level_le h₂)
    · refine Eventually.of_forall fun m ↦ Set.disjoint_left.2 fun t h₁ h₂ ↦ ?_
      obtain ⟨ν, j⟩ := y
      obtain rfl : ν = μ := heq
      have hij : i ≠ j := fun h ↦ hne (by rw [h])
      rcases mem_nhd.1 h₁ with rfl | ⟨hi, k, -, hk⟩
      · exact (level_lt h₂ hne.symm).ne rfl
      · rcases mem_nhd.1 h₂ with rfl | ⟨hj, k', -, hk'⟩
        · exact (level_lt h₁ hne).ne rfl
        · rcases lt_trichotomy k k' with h | rfl | h
          · exact ((hgood k' j hj).1 t hk').not_ge ((level_le hk).trans (L.step _ k k' i hi h))
          · exact Set.disjoint_left.1 ((hgood k i hi).2 j hj hij) hk hk'
          · exact ((hgood k i hi).1 t hk).not_ge ((level_le hk').trans (L.step _ k' k j hj h))

/-- Basic neighbourhoods are neighbourhoods of all their points. -/
theorem exists_nhd_subset {x y : Pt} {m : ℕ} (h : y ∈ L.nhd x m) : ∃ n, L.nhd y n ⊆ L.nhd x m := by
  obtain ⟨μ, i⟩ := x
  induction μ using WellFoundedLT.induction generalizing i m with
  | ind μ ih =>
    rcases mem_nhd.1 h with rfl | ⟨hi, k, hk, hy⟩
    · exact ⟨m, Subset.rfl⟩
    · obtain ⟨n, hn⟩ := ih _ (L.z_lt μ k i hi) _ hy
      exact ⟨n, hn.trans fun t ht ↦ mem_nhd.2 (Or.inr ⟨hi, k, hk, ht⟩)⟩

end Ladder

/-- The space of a ladder. -/
def Space (_ : Ladder) : Type := Pt

namespace Space

variable {L}

/-- The level of a point. -/
def lev (x : Space L) : OmegaOne := Prod.fst x

/-- The basic neighbourhoods as sets of points of the space. -/
noncomputable def ball (x : Space L) (m : ℕ) : Set (Space L) := L.nhd x m

instance : TopologicalSpace (Space L) where
  IsOpen U := ∀ x ∈ U, ∃ m, ball x m ⊆ U
  isOpen_univ := fun _ _ ↦ ⟨0, subset_univ _⟩
  isOpen_inter := fun U V hU hV x hx ↦ by
    obtain ⟨m, hm⟩ := hU x hx.1
    obtain ⟨n, hn⟩ := hV x hx.2
    exact ⟨max m n, subset_inter ((L.nhd_anti x (le_max_left m n)).trans hm)
      ((L.nhd_anti x (le_max_right m n)).trans hn)⟩
  isOpen_sUnion := fun S hS x ⟨U, hU, hx⟩ ↦ by
    obtain ⟨m, hm⟩ := hS U hU x hx
    exact ⟨m, hm.trans (subset_sUnion_of_mem hU)⟩

theorem isOpen_iff {U : Set (Space L)} : IsOpen U ↔ ∀ x ∈ U, ∃ m, ball x m ⊆ U := Iff.rfl

theorem isOpen_ball (x : Space L) (m : ℕ) : IsOpen (ball x m) :=
  fun _ hy ↦ Ladder.exists_nhd_subset hy

theorem self_mem_ball (x : Space L) (m : ℕ) : x ∈ ball x m := Ladder.self_mem x m

theorem hasBasis (x : Space L) : (𝓝 x).HasBasis (fun _ ↦ True) (ball x) := by
  refine ⟨fun U ↦ ⟨fun hU ↦ ?_, fun ⟨m, _, hm⟩ ↦
    mem_of_superset ((isOpen_ball x m).mem_nhds (self_mem_ball x m)) hm⟩⟩
  obtain ⟨V, hVU, hV, hx⟩ := mem_nhds_iff.1 hU
  obtain ⟨m, hm⟩ := hV x hx
  exact ⟨m, trivial, hm.trans hVU⟩

/-- The initial parts of the space are open. -/
theorem isOpen_lev_lt (μ : OmegaOne) : IsOpen {x : Space L | lev x < μ} :=
  fun _ hx ↦ ⟨0, fun _ hy ↦ (Ladder.level_le hy).trans_lt hx⟩

/-- The initial part below a level without tuples is closed. -/
theorem isClosed_lev_lt {μ : OmegaOne} (h : L.q μ = 0) : IsClosed {x : Space L | lev x < μ} := by
  refine ⟨fun x (hx : ¬lev x < μ) ↦ ?_⟩
  rcases (not_lt.1 hx).lt_or_eq with hlt | heq
  · obtain ⟨m, hm⟩ := ((Ladder.main (L := L) x.1).1 x.2 μ hlt).exists
    exact ⟨m, fun y hy hyμ ↦ lt_asymm (hm y hy) hyμ⟩
  · refine ⟨0, fun y hy hyμ ↦ ?_⟩
    rcases Ladder.mem_nhd.1 hy with rfl | ⟨h', -⟩
    · exact hx hyμ
    · have : L.q x.1 = 0 := by rw [← h, heq]; rfl
      omega

instance : T2Space (Space L) := by
  refine ⟨fun x y hne ↦ ?_⟩
  have h : ∃ m, Disjoint (ball x m) (ball y m) := by
    rcases le_total (lev y) (lev x) with h | h
    · exact ((Ladder.main (L := L) x.1).2.1 x.2 y h hne.symm).exists
    · obtain ⟨m, hm⟩ := ((Ladder.main (L := L) y.1).2.1 y.2 x h hne).exists
      exact ⟨m, hm.symm⟩
  obtain ⟨m, hm⟩ := h
  exact ⟨_, _, isOpen_ball x m, isOpen_ball y m, self_mem_ball x m, self_mem_ball y m, hm⟩

/-- Basic neighbourhoods are compact. -/
theorem isCompact_ball (x : Space L) (m : ℕ) : IsCompact (ball x m) := by
  obtain ⟨μ, i⟩ := x
  induction μ using WellFoundedLT.induction generalizing i m with
  | ind μ ih =>
    refine isCompact_iff_ultrafilter_le_nhds.2 fun f hf ↦ ?_
    by_cases hall : ∀ n, ball (L := L) (μ, i) n ∈ f
    · exact ⟨(μ, i), self_mem_ball _ m, ((hasBasis _).ge_iff).2 fun n _ ↦ hall n⟩
    · push Not at hall
      obtain ⟨n, hn⟩ := hall
      have hc : IsCompact (⋃ k ∈ {k | m ≤ k ∧ k < n ∧ i < L.q μ},
          ball (L := L) (L.z μ k i) (L.pick μ k)) :=
        Set.Finite.isCompact_biUnion ((finite_Iio n).subset fun k (hk : m ≤ k ∧ k < n ∧ _) ↦ hk.2.1)
          fun k hk ↦ ih _ (L.z_lt μ k i hk.2.2) _ _
      have hsub : ball (L := L) (μ, i) m ∩ (ball (L := L) (μ, i) n)ᶜ ⊆
          ⋃ k ∈ {k | m ≤ k ∧ k < n ∧ i < L.q μ}, ball (L := L) (L.z μ k i) (L.pick μ k) := by
        rintro y ⟨hy, hyn⟩
        rcases Ladder.mem_nhd.1 hy with rfl | ⟨hi, k, hk, h⟩
        · exact (hyn (self_mem_ball _ n)).elim
        · exact mem_iUnion₂.2 ⟨k, ⟨hk, lt_of_not_ge fun hnk ↦
            hyn (Ladder.mem_nhd.2 (Or.inr ⟨hi, k, hnk, h⟩)), hi⟩, h⟩
      obtain ⟨y, hy, hfy⟩ := isCompact_iff_ultrafilter_le_nhds.1 hc f (le_principal_iff.2
        (mem_of_superset (inter_mem (le_principal_iff.1 hf)
          (Ultrafilter.compl_mem_iff_notMem.2 hn)) hsub))
      refine ⟨y, ?_, hfy⟩
      obtain ⟨k, ⟨hk, -, hi⟩, h⟩ := mem_iUnion₂.1 hy
      exact Ladder.mem_nhd.2 (Or.inr ⟨hi, k, hk, h⟩)

instance : WeaklyLocallyCompactSpace (Space L) :=
  ⟨fun x ↦ ⟨ball x 0, isCompact_ball x 0, (isOpen_ball x 0).mem_nhds (self_mem_ball x 0)⟩⟩

/-- The tuples at a level converge to the first points of this level. -/
theorem tendsto (μ : OmegaOne) {i : ℕ} (hi : i < L.q μ) :
    Tendsto (fun k ↦ (show Space L from L.z μ k i)) atTop (𝓝 (show Space L from (μ, i))) := by
  refine (hasBasis (L := L) (μ, i)).tendsto_right_iff.2 fun m _ ↦ ?_
  filter_upwards [eventually_ge_atTop m] with k hk
  exact Ladder.mem_nhd.2 (Or.inr ⟨hi, k, hk, Ladder.self_mem _ _⟩)

/-- Compact sets are bounded. -/
theorem exists_bound {K : Set (Space L)} (hK : IsCompact K) : ∃ b, ∀ x ∈ K, lev x < b := by
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover (fun μ : OmegaOne ↦ {x : Space L | lev x < μ})
    isOpen_lev_lt fun x _ ↦ mem_iUnion.2 ⟨Order.succ (lev x), Order.lt_succ (lev x)⟩
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable t.countable_toSet
  refine ⟨b, fun x hx ↦ ?_⟩
  obtain ⟨μ, hμ, h⟩ := mem_iUnion₂.1 (ht hx)
  exact lt_of_lt_of_le h (hb hμ)

end Space

end TopologyByExample.OpenProblems.Resolved.CptLadderSpace
