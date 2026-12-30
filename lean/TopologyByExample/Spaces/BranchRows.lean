/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.Submetrizable
import TopologyByExample.Spaces.RealExtensions
import Mathlib.SetTheory.Cardinal.Continuum
import Mathlib.Topology.Metrizable.Basic

/-!
# The Arens–Fort space on a binary tree

Each finite word on a branch carries a row of isolated points. At the
tip we require a tail of each sufficiently late row, with no uniformity
in the cutoffs. Distinct tips share only finitely many rows.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open TopologicalSpace Topology Filter Set Cardinal

namespace TopologyByExample.BranchRows

/-- A finite binary word together with a position in its row. -/
abbrev Address := (Σ n : ℕ, Fin n → Bool) × ℕ

/-- Infinite branches and isolated points of rows indexed by finite words. -/
inductive Space
  /-- The point at the end of a branch. -/
  | tip (x : ℕ → Bool)
  /-- The point at the given address in the tree. -/
  | dot (a : Address)

open Space

instance : Nontrivial Space :=
  ⟨tip (fun _ ↦ false), tip (fun _ ↦ true), fun h ↦ Bool.false_ne_true
    (congrFun (tip.inj h) 0)⟩

/-- The point in position `k` of row `n` along branch `x`. -/
def row (x : ℕ → Bool) (n k : ℕ) : Space := dot (⟨n, fun i ↦ x i⟩, k)

/-- Positions in any one row give distinct points. -/
theorem row_injective (x : ℕ → Bool) (n : ℕ) : Function.Injective (row x n) :=
  fun _ _ h ↦ congrArg Prod.snd (dot.inj h)

instance : TopologicalSpace Space where
  IsOpen U := ∀ x, tip x ∈ U → ∀ᶠ n in atTop, ∀ᶠ k in atTop, row x n k ∈ U
  isOpen_univ _ _ := Eventually.of_forall fun _ ↦ Eventually.of_forall fun _ ↦ trivial
  isOpen_inter _ _ hu hv x hx := ((hu x hx.1).and (hv x hx.2)).mono fun _ h ↦ h.1.and h.2
  isOpen_sUnion S hs x hx := by
    obtain ⟨U, hu, hx⟩ := mem_sUnion.mp hx
    exact (hs _ hu _ hx).mono fun _ h ↦ h.mono fun _ ha ↦ mem_sUnion.mpr ⟨_, hu, ha⟩

/-- Openness requires row tails at precisely the tips in the set. -/
theorem isOpen_iff (U : Set Space) : IsOpen U ↔
    ∀ x, tip x ∈ U → ∀ᶠ n in atTop, ∀ᶠ k in atTop, row x n k ∈ U := Iff.rfl

/-- Every dot is isolated. -/
theorem isOpen_dot (a : Address) : IsOpen ({dot a} : Set Space) :=
  (isOpen_iff _).mpr fun _ h ↦ Space.noConfusion (mem_singleton_iff.mp h)

/-- Each row is closed, since neighbourhoods of tips can omit it altogether. -/
theorem isClosed_row (x : ℕ → Bool) (n : ℕ) : IsClosed (range (row x n)) := by
  refine isOpen_compl_iff.mp ((isOpen_iff _).mpr fun _ _ ↦ ?_)
  refine (eventually_gt_atTop n).mono fun m hm ↦ Eventually.of_forall fun k ↦ ?_
  rintro ⟨l, he⟩
  exact hm.ne (congrArg (fun a : Address ↦ a.1.1) (dot.inj he))

/-- Read a bit, padding a finite word by zeros. -/
def bit (z : Space) (i : ℕ) : Bool :=
  match z with
  | tip x => x i
  | dot a => if hi : i < a.1.1 then a.1.2 ⟨i, hi⟩ else false

/-- Along a branch every fixed bit stabilizes independently of the position in the row. -/
theorem bit_row {i n : ℕ} (h : i < n) (x : ℕ → Bool) (k : ℕ) :
    bit (row x n k) i = x i := by simp [row, bit, h]

/-- A branch together with all its rows. -/
def branch (x : ℕ → Bool) : Set Space :=
  {z | z = tip x ∨ ∃ n k, z = row x n k}

/-- No other tip belongs to a branch. -/
theorem tip_mem_branch {x y : ℕ → Bool} : tip y ∈ branch x ↔ y = x := by
  simp [branch, row]

/-- A branch is clopen. A single differing bit eventually separates all rows. -/
theorem isClopen_branch (x : ℕ → Bool) : IsClopen (branch x) := by
  constructor
  · refine isOpen_compl_iff.mp ((isOpen_iff _).mpr fun y hy ↦ ?_)
    obtain ⟨i, hi⟩ := Function.ne_iff.mp (fun he ↦ hy (tip_mem_branch.mpr he))
    refine (eventually_gt_atTop i).mono fun n hn ↦ Eventually.of_forall fun k h ↦ ?_
    rcases h with h | ⟨m, j, h⟩
    · exact Space.noConfusion h
    have e : n = m := congrArg (fun a : Address ↦ a.1.1) (dot.inj h)
    subst m
    exact hi ((bit_row hn y k).symm.trans
      ((congrArg (fun z ↦ bit z i) h).trans (bit_row hn x j)))
  · refine (isOpen_iff _).mpr fun y hy ↦ ?_
    obtain rfl := tip_mem_branch.mp hy
    exact Eventually.of_forall fun n ↦ Eventually.of_forall fun k ↦ Or.inr ⟨n, k, rfl⟩

/-- Any set of tips is closed. -/
theorem isClosed_tips (D : Set (ℕ → Bool)) : IsClosed (tip '' D) := by
  refine isOpen_compl_iff.mp ((isOpen_iff _).mpr fun _ _ ↦ ?_)
  exact Eventually.of_forall fun _ ↦ Eventually.of_forall fun _ ↦ by simp [row]

/-- The tips form a closed discrete set. -/
theorem tips : IsClosed (range tip) ∧ IsDiscrete (range tip) := by
  refine ⟨image_univ (f := tip) ▸ isClosed_tips univ, ?_⟩
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_
  rintro _ ⟨x, rfl⟩
  refine ⟨branch x, (isClopen_branch x).isOpen, Subset.antisymm ?_
    (singleton_subset_iff.mpr ⟨Or.inl rfl, mem_range_self _⟩)⟩
  rintro _ ⟨h, y, rfl⟩
  exact congrArg tip (tip_mem_branch.mp h)

/-- The tips witness closed discrete extent at least continuum. -/
theorem closedDiscreteContinuum :
    ∃ S : Set Space, IsClosed S ∧ IsDiscrete S ∧ 𝔠 ≤ #S := by
  refine ⟨range tip, tips.1, tips.2, ?_⟩
  rw [mk_range_eq tip (fun _ _ ↦ tip.inj), mk_arrow, lift_id, lift_id, mk_bool, mk_nat,
    two_power_aleph0]

instance : SeparableSpace Space where
  exists_countable_dense := by
    refine ⟨range dot, countable_range _, ?_⟩
    rintro (x | a)
    · refine mem_closure_iff.mpr fun U ho hx ↦ ?_
      obtain ⟨n, hn⟩ := ((isOpen_iff _).mp ho x hx).exists
      obtain ⟨k, hk⟩ := hn.exists
      exact ⟨_, hk, mem_range_self _⟩
    · exact subset_closure (mem_range_self _)

instance : ScatteredSpace Space := by
  refine scatteredSpace_iff_exists_isolated.mpr fun S hs ↦ ?_
  by_cases h : ∃ a, dot a ∈ S
  · obtain ⟨a, ha⟩ := h
    exact ⟨_, ha, _, (isOpen_dot a).mem_nhds rfl, inter_subset_left⟩
  obtain ⟨x | a, hx⟩ := hs
  · refine ⟨_, hx, _, (isClopen_branch x).isOpen.mem_nhds (Or.inl rfl), ?_⟩
    rintro (y | a) hy
    · exact congrArg tip (tip_mem_branch.mp hy.1)
    · exact (h ⟨a, hy.2⟩).elim
  · exact (h ⟨a, hx⟩).elim

/-- To distinguish the points it suffices to read the bits and to test
membership in each isolated singleton. -/
noncomputable def code (z : Space) : ℕ ⊕ Address → Bool := by
  classical
  exact Sum.elim (bit z) (fun a ↦ decide (z = dot a))

/-- The code stabilizes coordinate by coordinate on the rows of a branch. -/
theorem continuous_code : Continuous code := by
  classical
  refine continuous_pi fun q ↦ continuous_def.mpr fun U _ ↦ (isOpen_iff _).mpr fun x hx ↦ ?_
  have he : ∀ᶠ n in atTop, ∀ k, code (row x n k) q = code (tip x) q := by
    cases q with
    | inl i => exact (eventually_gt_atTop i).mono fun n hn k ↦ bit_row hn x k
    | inr a =>
      refine (eventually_gt_atTop a.1.1).mono fun n hn k ↦ ?_
      have hne : row x n k ≠ dot a := fun h ↦
        hn.ne (congrArg (fun a : Address ↦ a.1.1) (dot.inj h)).symm
      simp [code, hne]
  exact he.mono fun n hn ↦ Eventually.of_forall fun k ↦
    show code (row x n k) q ∈ U from (hn k).symm ▸ (show code (tip x) q ∈ U from hx)

/-- The code separates points. -/
theorem code_injective : Function.Injective code := by
  classical
  have distinguish (z : Space) (a : Address) (h : code z = code (dot a)) : z = dot a := by
    simpa [code] using congrFun h (Sum.inr a)
  rintro (x | a) (y | b) h
  · exact congrArg tip (funext fun i ↦ congrFun h (Sum.inl i))
  · exact distinguish _ _ h
  · exact (distinguish _ _ h.symm).symm
  · exact distinguish _ _ h

instance : SubmetrizableSpace Space :=
  RealExtension.submetrizableSpace_of_continuous_injective continuous_code code_injective

instance : ZeroDimensionalSpace Space := by
  apply zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mpr
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.2) ?_
  rintro (x | a) U hz ho
  · refine ⟨branch x ∩ U, ⟨?_, (isClopen_branch x).isOpen.inter ho⟩,
      ⟨Or.inl rfl, hz⟩, inter_subset_right⟩
    refine isOpen_compl_iff.mp ((isOpen_iff _).mpr fun y hy ↦ ?_)
    have hm : tip y ∈ (branch x)ᶜ := by
      intro h
      exact hy ⟨h, (tip_mem_branch.mp h).symm ▸ hz⟩
    exact ((isOpen_iff _).mp (isClopen_branch x).isClosed.isOpen_compl y hm).mono
      fun _ h ↦ h.mono fun _ ht hn ↦ ht hn.1
  · exact ⟨{dot a}, ⟨isClosed_singleton, isOpen_dot a⟩, rfl, singleton_subset_iff.mpr hz⟩

/-- The positions of a set in a given row along a branch. -/
def hits (x : ℕ → Bool) (T : Set Space) (n : ℕ) : Set ℕ := row x n ⁻¹' T

/-- When the late rows meet a set only finitely, the tip has a neighbourhood
avoiding the set apart from the tip itself. -/
theorem avoid (x : ℕ → Bool) (T : Set Space) (h : ∀ᶠ n in atTop, (hits x T n).Finite) :
    ∃ U : Set Space, IsOpen U ∧ tip x ∈ U ∧ ∀ z ∈ U ∩ T, z = tip x := by
  let U := {z : Space | z = tip x ∨ z ∉ range tip ∧ z ∉ T}
  refine ⟨U, (isOpen_iff _).mpr ?_, Or.inl rfl, fun _ hz ↦ hz.1.resolve_right
    (fun h ↦ h.2 hz.2)⟩
  intro y hy
  have e := tip.inj (hy.resolve_right (fun h ↦ h.1 (mem_range_self y)))
  subst y
  refine h.mono fun n hn ↦ ?_
  obtain ⟨m, hm⟩ := hn.bddAbove
  refine (eventually_gt_atTop m).mono fun k hk ↦ Or.inr ⟨?_, fun h ↦ hk.not_ge (hm h)⟩
  rintro ⟨a, ha⟩
  exact Space.noConfusion ha

/-- A tip outside a set belongs to its closure exactly when arbitrarily
late rows on its branch meet the set in infinitely many points. -/
theorem tip_mem_closure_iff {x : ℕ → Bool} {T : Set Space} (hx : tip x ∉ T) :
    tip x ∈ closure T ↔ ∀ N, ∃ n ≥ N, (hits x T n).Infinite := by
  constructor
  · intro hz N
    by_contra h
    have hf : ∀ᶠ n in atTop, (hits x T n).Finite :=
      (eventually_ge_atTop N).mono fun n hn ↦ not_infinite.mp (fun hi ↦ h ⟨n, hn, hi⟩)
    obtain ⟨U, ho, hu, he⟩ := avoid x T hf
    obtain ⟨a, ha, ha'⟩ := mem_closure_iff.mp hz U ho hu
    exact hx (he a ⟨ha, ha'⟩ ▸ ha')
  · refine fun h ↦ mem_closure_iff.mpr fun U ho hu ↦ ?_
    obtain ⟨i, hi⟩ := eventually_atTop.mp ((isOpen_iff _).mp ho x hu)
    obtain ⟨n, hn, hinf⟩ := h i
    obtain ⟨j, hj⟩ := eventually_atTop.mp (hi n hn)
    obtain ⟨k, hk, hk'⟩ := hinf.exists_notMem_finite (finite_Iio j)
    exact ⟨_, hj k (le_of_not_gt hk'), hk⟩

instance : SequentiallyDiscreteSpace Space where
  eventually_eq_of_tendsto s z hs := by
    cases z with
    | dot a => exact hs ((isOpen_dot a).mem_nhds rfl)
    | tip x =>
      have small (n : ℕ) : (hits x (range s) n).Finite := by
        have hx : tip x ∈ (range (row x n))ᶜ := by
          rintro ⟨k, hk⟩
          exact Space.noConfusion hk
        obtain ⟨N, hN⟩ := eventually_atTop.mp
          (hs.eventually ((isClosed_row x n).isOpen_compl.mem_nhds hx))
        refine (((finite_Iio N).image s).preimage (row_injective x n).injOn).subset ?_
        rintro k ⟨m, he⟩
        exact ⟨m, mem_Iio.mpr (lt_of_not_ge fun h ↦ hN m h ⟨k, he.symm⟩), he⟩
      obtain ⟨U, ho, hx, he⟩ := avoid x (range s) (Eventually.of_forall small)
      exact (hs.eventually (ho.mem_nhds hx)).mono fun n h ↦ he _ ⟨h, mem_range_self n⟩

end TopologyByExample.BranchRows
