/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CubeBeta.Layers.Pieces
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Topology.InductiveDimension.Classes
public import TopologyByExample.Theorems.TinyBundle002

/-!
# Sequential discreteness of the finite-sum group

Keep two disjoint clopens, an accepted part and a reservoir of unused
points. A late row has parity zero on the accepted part and meets the
reservoir. Add a clopen containing exactly one new point of the row, and
leave an infinite reservoir avoiding the row. Countable separation gives
a single clopen respecting all the decisions, contradicting convergence.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CubeBeta.Layers

/-! ## Finite sums of point evaluations on clopens

The sums form a Boolean group. Testing against a clopen which isolates
a point in a finite support gives its coefficient. As a consequence,
a pointwise null sequence supported on a fixed finite set must be
eventually zero.
-/

section

open Set Filter Function TopologicalSpace

namespace Sums

variable {X : Type} [TopologicalSpace X]

/-- The parity of the points of a finite set in each clopen. -/
def parity (s : Finset X) (A : Clopens X) : ZMod 2 := ∑ x ∈ s, code id x A

/-- The group of finite sums of point evaluations at points of the space. -/
def group (X : Type) [TopologicalSpace X] := range (parity (X := X))

theorem double (x : ZMod 2) : x + x = 0 := by revert x; decide

theorem cancel (x y : ZMod 2) : x + y = 0 ↔ x = y := by revert x y; decide

theorem zero_mem : (0 : Clopens X → ZMod 2) ∈ group X :=
  ⟨∅, by ext b; simp [parity]⟩

theorem eval_mem (x : X) : code id x ∈ group X := ⟨{x}, by ext b; simp [parity]⟩

theorem add_mem {v w : Clopens X → ZMod 2} (hv : v ∈ group X) (hw : w ∈ group X) :
    v + w ∈ group X := by
  classical
  obtain ⟨s, rfl⟩ := hv
  obtain ⟨t, rfl⟩ := hw
  refine ⟨(s ∪ t) \ (s ∩ t), funext fun b ↦ ?_⟩
  let f := fun x ↦ code id x b
  change ∑ x ∈ (s ∪ t) \ (s ∩ t), f x = (∑ x ∈ s, f x) + ∑ x ∈ t, f x
  have h : s ∩ t ⊆ s ∪ t := (Finset.inter_subset_left).trans Finset.subset_union_left
  rw [← Finset.sum_union_inter, ← Finset.sum_sdiff h, add_assoc, double, add_zero]

theorem code_congr {x : X} {A B : Clopens X} (h : x ∈ A ↔ x ∈ B) :
    code id x A = code id x B := by
  by_cases hx : x ∈ A
  · exact (code_one hx).trans (code_one (h.mp hx)).symm
  exact (code_zero hx).trans (code_zero (mt h.mpr hx)).symm

theorem parity_agree {s : Finset X} {A B : Clopens X} (h : ∀ x ∈ s, x ∈ A ↔ x ∈ B) :
    parity s A = parity s B :=
  Finset.sum_congr rfl fun x hx ↦ code_congr (h x hx)

theorem parity_one {s : Finset X} {x : X} (hx : x ∈ s) {A : Clopens X}
    (ha : ∀ y ∈ s, y ∈ A ↔ y = x) : parity s A = 1 := by
  unfold parity
  rw [Finset.sum_eq_single_of_mem x hx (fun y hy hn ↦ code_zero (mt (ha y hy).mp hn))]
  exact code_one ((ha x hx).mpr rfl)

theorem parity_union {A B : Clopens X} (hd : Disjoint (A : Set X) B) (s : Finset X) :
    parity s (A ⊔ B) = parity s A + parity s B := by
  unfold parity
  rw [← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro x _
  change code id x (A ⊔ B) = code id x A + code id x B
  by_cases ha : x ∈ A
  · rw [code_one (c := id) (b := A) ha,
      code_zero (c := id) (b := B) (disjoint_left.mp hd ha), add_zero]
    exact code_one (Or.inl ha)
  rw [code_zero (c := id) (b := A) ha, zero_add]
  exact code_congr (show x ∈ A ∨ x ∈ B ↔ x ∈ B by simp [ha])

variable [ZeroDimensionalSpace X] [T1Space X]

theorem isolate {U : Set X} (hu : IsOpen U) {x : X} (hx : x ∈ U)
    {s : Set X} (hs : s.Finite) :
    ∃ A : Clopens X, (A : Set X) ⊆ U ∧ x ∈ A ∧ ∀ y ∈ s, y ∈ A ↔ y = x := by
  obtain ⟨V, hv, hxv, h⟩ := exists_isClopen_mem_of_isOpen
    (hu.sdiff (hs.sdiff (t := {x})).isClosed) (show x ∈ U \ (s \ {x}) from ⟨hx, by simp⟩)
  refine ⟨⟨V, hv⟩, fun _ hy ↦ (h hy).1, hxv, fun y hy ↦ ⟨?_, ?_⟩⟩
  · intro hv'
    exact by_contra fun hn ↦ (h hv').2 ⟨hy, hn⟩
  rintro rfl
  exact hxv

/-- The union of supports of the rows. -/
def supp (s : ℕ → Finset X) := ⋃ n, (s n : Set X)

theorem finite_support {s : ℕ → Finset X} (hs : (supp s).Finite)
    (h : ∀ A : Clopens X, ∀ᶠ n in atTop, parity (s n) A = 0) :
    ∀ᶠ n in atTop, parity (s n) = 0 := by
  have hf (x : X) : ∀ᶠ n in atTop, x ∉ s n := by
    obtain ⟨A, _, _, hA⟩ := isolate isOpen_univ (mem_univ x) hs
    filter_upwards [h A] with n hn hx
    have he := parity_one hx (A := A) fun y hy ↦ hA y (mem_iUnion.mpr ⟨n, hy⟩)
    exact (show (1 : ZMod 2) ≠ 0 by decide) (he.symm.trans hn)
  filter_upwards [(eventually_all_finite hs).mpr fun x _ ↦ hf x] with n hn
  have he : s n = ∅ := Finset.eq_empty_iff_forall_notMem.mpr fun x hx ↦
    hn x (mem_iUnion.mpr ⟨n, hx⟩) hx
  ext
  simp [he, parity]

end Sums

end

/-! ## Infinite clopen traces away from a finite set

If a compact zero-dimensional space has no convergent injective sequence,
every infinite subset can be split into two infinite parts by a clopen.
Iteration avoids a prescribed finite set.
-/

section

open Set Filter Function TopologicalSpace Topology

namespace Sums

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [ZeroDimensionalSpace X]
  (hseq : ∀ (u : ℕ → X) (x : X), Tendsto u atTop (𝓝 x) → ¬Injective u)

include hseq in
theorem split {S : Set X} (hs : S.Infinite) :
    ∃ A : Clopens X, (S ∩ (A : Set X)).Infinite ∧ (S \ (A : Set X)).Infinite := by
  by_contra hn
  let e := hs.natEmbedding S
  let u (n : ℕ) := (e n).val
  have hi : Injective u := Subtype.val_injective.comp e.injective
  obtain ⟨x, _, hx⟩ := isCompact_univ.exists_mapClusterPt (u := u) (f := atTop)
    (le_principal_iff.mpr univ_mem)
  apply hseq _ x _ hi
  refine tendsto_nhds.mpr fun U hu hxu ↦ ?_
  obtain ⟨A, ha, hxa, hsub⟩ := exists_isClopen_mem_of_isOpen hu hxu
  have hA : (S ∩ A).Infinite := by
    intro hf
    have he := (hf.preimage hi.injOn).compl_mem_cofinite
    rw [Nat.cofinite_eq_atTop] at he
    obtain ⟨n, h', h''⟩ := ((mapClusterPt_iff_frequently.mp hx A
      (ha.isOpen.mem_nhds hxa)).and_eventually he).exists
    exact h'' ⟨(e n).property, h'⟩
  have hf : (S \ A).Finite := by_contra fun h ↦ hn ⟨⟨A, ha⟩, hA, h⟩
  have he := (hf.preimage hi.injOn).compl_mem_cofinite
  rw [Nat.cofinite_eq_atTop] at he
  filter_upwards [he] with n hn'
  exact hsub (by_contra fun h ↦ hn' ⟨(e n).property, h⟩)

include hseq in
theorem reservoir {S : Set X} {R : Clopens X} (hS : (S ∩ (R : Set X)).Infinite)
    (F : Finset X) :
    ∃ A : Clopens X, (A : Set X) ⊆ R ∧ (S ∩ (A : Set X)).Infinite ∧
      ∀ x ∈ F, x ∉ A := by
  classical
  induction F using Finset.induction_on with
  | empty => exact ⟨R, Subset.rfl, hS, by simp⟩
  | @insert x F _ ih =>
    obtain ⟨A, hA, hi, hf⟩ := ih
    obtain ⟨B, hb, hb'⟩ := split hseq hi
    by_cases hx : x ∈ B
    · refine ⟨A ⊓ Bᶜ, fun y hy ↦ hA hy.1, hb'.mono ?_, ?_⟩
      · exact fun y hy ↦ ⟨hy.1.1, hy.1.2, hy.2⟩
      intro y hy h
      rcases Finset.mem_insert.mp hy with rfl | hy
      · exact h.2 hx
      exact hf y hy h.1
    refine ⟨A ⊓ B, fun y hy ↦ hA hy.1, hb.mono ?_, ?_⟩
    · exact fun y hy ↦ ⟨hy.1.1, hy.1.2, hy.2⟩
    intro y hy h
    rcases Finset.mem_insert.mp hy with rfl | hy
    · exact hx h.2
    exact hf y hy h.1

omit [CompactSpace X] [ZeroDimensionalSpace X] in
theorem later_row {s : ℕ → Finset X} {R : Clopens X}
    (hi : (supp s ∩ (R : Set X)).Infinite) (N : ℕ) :
    ∃ n ≥ N, ∃ x ∈ s n, x ∈ R := by
  have hf : (⋃ n ∈ Iio N, (s n : Set X)).Finite :=
    (finite_Iio N).biUnion fun n _ ↦ (s n).finite_toSet
  obtain ⟨x, ⟨h, hx⟩, hx'⟩ := (hi.sdiff hf).nonempty
  obtain ⟨n, hn⟩ := mem_iUnion.mp h
  exact ⟨n, le_of_not_gt fun hlt ↦ hx' (mem_iUnion₂.mpr ⟨n, hlt, hn⟩), x, hn, hx⟩

end Sums

end

section

open Set Filter Function TopologicalSpace Topology

namespace Sums

open ClopenPatterns

variable {X : Type} [TopologicalSpace X]

private structure State (s : ℕ → Finset X) where
  A : Clopens X
  R : Clopens X
  gap : Disjoint (A : Set X) R
  large : (supp s ∩ (R : Set X)).Infinite

private def State.bounds {s : ℕ → Finset X} (p : State s) (C : Clopens X) :=
  (p.A : Set X) ⊆ C ∧ (C : Set X) ⊆ (p.A ⊔ p.R : Clopens X)

variable (hseq : ∀ (u : ℕ → X) (x : X), Tendsto u atTop (𝓝 x) → ¬Injective u)
  (hsep : CountableSeparation X) {s : ℕ → Finset X}
  (h : ∀ A : Clopens X, ∀ᶠ n in atTop, parity (s n) A = 0)

include hseq h in
private theorem step [CompactSpace X] [ZeroDimensionalSpace X] [T1Space X]
    (k : ℕ) (p : State s) :
    ∃ q : State s, p.A ≤ q.A ∧ q.A ⊔ q.R ≤ p.A ⊔ p.R ∧
      ∃ n ≥ k, ∀ C : Clopens X, q.bounds C → parity (s n) C = 1 := by
  obtain ⟨N, hN⟩ := eventually_atTop.mp (h p.A)
  obtain ⟨n, hn, x, hx, hxR⟩ := later_row p.large (max k N)
  obtain ⟨R, hr, hi, hm⟩ := reservoir hseq p.large (s n)
  obtain ⟨B, hb, _, hb'⟩ := isolate (p.R.isOpen.sdiff R.isClosed)
    (show x ∈ (p.R : Set X) \ R from ⟨hxR, hm _ hx⟩) (s n).finite_toSet
  have hB : Disjoint (p.A : Set X) B :=
    p.gap.mono_right fun y hy ↦ (hb hy).1
  have hd : Disjoint ((p.A ⊔ B : Clopens X) : Set X) R := by
    rw [disjoint_left]
    rintro y (hy | hy) hy'
    · exact disjoint_left.mp p.gap hy (hr hy')
    exact (hb hy).2 hy'
  refine ⟨⟨p.A ⊔ B, R, hd, hi⟩, le_sup_left, ?_, n, (le_max_left ..).trans hn, ?_⟩
  · exact sup_le (sup_le_sup_left (show B ≤ p.R from fun y hy ↦ (hb hy).1) _)
      (le_sup_of_le_right hr)
  rintro C ⟨ha, hc⟩
  have he : parity (s n) C = parity (s n) (p.A ⊔ B) := by
    apply parity_agree
    intro y hy
    exact ⟨fun hm' ↦ (show y ∈ p.A ⊔ B ∨ y ∈ R from hc hm').resolve_right (hm y hy),
      fun hy' ↦ ha hy'⟩
  rw [he, parity_union hB, hN n ((le_max_right ..).trans hn), zero_add]
  exact parity_one hx hb'

include hseq h hsep in
theorem eventually_zero [CompactSpace X] [ZeroDimensionalSpace X] [T1Space X] :
    ∀ᶠ n in atTop, parity (s n) = 0 := by
  by_cases hf : (supp s).Finite
  · exact finite_support hf h
  let p₀ : State s := ⟨⊥, ⊤, by simp, by simpa using hf⟩
  choose f fa fr fn using step hseq h
  let p : ℕ → State s := Nat.rec p₀ f
  have ha : Monotone fun i ↦ (p i).A := monotone_nat_of_le_succ fun i ↦ fa i (p i)
  have hr : Antitone fun i ↦ (p i).A ⊔ (p i).R :=
    antitone_nat_of_succ_le fun i ↦ fr i (p i)
  let b (i) := ((p i).A ⊔ (p i).R)ᶜ
  have hd : Disjoint (⋃ i, ((p i).A : Set X)) (⋃ i, (b i : Set X)) := by
    rw [disjoint_left]
    intro x hx hy
    obtain ⟨i, hi⟩ := mem_iUnion.mp hx
    obtain ⟨j, hj⟩ := mem_iUnion.mp hy
    have hm : (p i).A ≤ (p j).A ⊔ (p j).R := by
      rcases le_total i j with h' | h'
      · exact (ha h').trans le_sup_left
      exact le_sup_left.trans (hr h')
    exact hj (hm hi)
  obtain ⟨C, hC, hC'⟩ := hsep _ _ hd
  have hb (i : ℕ) : (p i).bounds C :=
    ⟨fun _ hx ↦ hC (mem_iUnion.mpr ⟨i, hx⟩), fun _ hx ↦ by_contra fun hn ↦
      hC' (mem_iUnion.mpr ⟨i, hn⟩) hx⟩
  obtain ⟨k, hk⟩ := eventually_atTop.mp (h C)
  obtain ⟨n, hn, he⟩ := fn k (p k)
  exact ((show (1 : ZMod 2) ≠ 0 by decide)
    ((he C (hb (k + 1))).symm.trans (hk n hn))).elim

include hseq hsep in
theorem still [CompactSpace X] [ZeroDimensionalSpace X] [T1Space X]
    (u : ℕ → group X) (t : group X) (ht : Tendsto u atTop (𝓝 t)) :
    ∀ᶠ n in atTop, u n = t := by
  choose s hs using fun n ↦ add_mem (u n).property t.property
  have he (A : Clopens X) : ∀ᶠ n in atTop, parity (s n) A = 0 := by
    have hf := ((continuous_apply A).comp continuous_subtypeVal).continuousAt.tendsto.comp ht
    filter_upwards [hf.eventually ((isOpen_discrete {t.val A}).eventually_mem rfl)] with n hn
    rw [hs, Pi.add_apply, cancel]
    exact hn
  filter_upwards [eventually_zero hseq hsep he] with n hn
  apply Subtype.ext
  funext A
  exact (cancel _ _).mp (congrFun ((hs n).symm.trans hn) A)

end Sums

end

end TopologyByExample.CubeBeta.Layers
