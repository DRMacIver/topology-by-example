/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Algebra.FilterBasis
public import Mathlib.Topology.Sequences
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.Finsupp.Basic
public import Mathlib.Data.Finsupp.Encodable
import Mathlib.Tactic

/-!
# Neighbourhoods defined by finite blocks

A test consists of finite sets of coordinates indexed by natural numbers.
Control the number of occupied coordinates on each block relative to its
index. Every such test preserves the convergence of the unit vectors to zero.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped Pointwise

namespace TopologyByExample.OpenProblems.Resolved.ProfileTests

/-- The countable Boolean group, in additive notation. -/
abbrev G := ℕ →₀ ZMod 2

/-- A test, given by a sequence of finite coordinate blocks. -/
abbrev Test := ℕ → Finset ℕ

/-- A term passes a test at a given precision. -/
def Pass (f : Test) (m : ℕ) (x : G) : Prop :=
  ∀ n, m * (x.support ∩ f n).card ≤ n

/-- All precisions of this test eventually hold. -/
def Accept (f : Test) (s : ℕ → G) : Prop :=
  ∀ m, ∀ᶠ i in atTop, Pass f m (s i)

/-- A basic neighbourhood, using finitely many tests and a common precision. -/
def checkSet (F : Finset Test) (m : ℕ) : Set G := {x | ∀ f ∈ F, Pass f m x}

variable {x y : G} {m k : ℕ} {f : Test} {F : Finset Test}

theorem Pass.mono (h : Pass f m x) (hk : k ≤ m) : Pass f k x :=
  fun n ↦ (Nat.mul_le_mul_right _ hk).trans (h n)

theorem Pass.add (hx : Pass f (m + m) x) (hy : Pass f (m + m) y) : Pass f m (x + y) := by
  intro n
  have hc : ((x + y).support ∩ f n).card ≤
      (x.support ∩ f n).card + (y.support ∩ f n).card := by
    refine (Finset.card_le_card ?_).trans (Finset.card_union_le _ _)
    intro i hi
    obtain ⟨hx, hf⟩ := Finset.mem_inter.mp hi
    rcases Finset.mem_union.mp (Finsupp.support_add hx) with h | h
    · exact Finset.mem_union_left _ (Finset.mem_inter.mpr ⟨h, hf⟩)
    exact Finset.mem_union_right _ (Finset.mem_inter.mpr ⟨h, hf⟩)
  apply (Nat.mul_le_mul_left m hc).trans
  have ha := hx n
  have hb := hy n
  rw [add_mul] at ha hb
  rw [mul_add]
  omega

/-- The topology from a family of tests. -/
@[instance_reducible] def basis (A : Set Test) : AddGroupFilterBasis G := by
  classical
  apply addGroupFilterBasisOfComm {S | ∃ F : Finset Test, ↑F ⊆ A ∧ ∃ m, checkSet F m = S}
  · exact ⟨_, ∅, by simp, 0, rfl⟩
  · rintro _ _ ⟨F, hF, m, rfl⟩ ⟨E, hE, n, rfl⟩
    refine ⟨_, ⟨F ∪ E, by simpa using union_subset hF hE, max m n, rfl⟩, ?_⟩
    intro x hx
    exact ⟨fun f hf ↦ (hx f (Finset.mem_union_left _ hf)).mono (le_max_left _ _),
      fun f hf ↦ (hx f (Finset.mem_union_right _ hf)).mono (le_max_right _ _)⟩
  · rintro _ ⟨F, hF, m, rfl⟩ f hf n
    simp
  · rintro _ ⟨F, hF, m, rfl⟩
    refine ⟨_, ⟨F, hF, m + m, rfl⟩, ?_⟩
    rintro _ ⟨x, hx, y, hy, rfl⟩ f hf
    exact (hx f hf).add (hy f hf)
  · rintro _ ⟨F, hF, m, rfl⟩
    refine ⟨_, ⟨F, hF, m, rfl⟩, ?_⟩
    intro x hx f hf n
    simpa only [Finsupp.support_neg] using hx f hf n

/-- All tests in the family are passed at the limit. -/
theorem tendsto_zero_iff {A : Set Test} {s : ℕ → G} :
    Tendsto s atTop (@nhds G (basis A).topology 0) ↔ ∀ f ∈ A, Accept f s := by
  rw [(basis A).nhds_zero_hasBasis.tendsto_right_iff]
  constructor
  · intro h f hf m
    filter_upwards [h (checkSet {f} m) ⟨{f}, by simpa, m, rfl⟩] with n hn
    exact hn f (Finset.mem_singleton_self f)
  · rintro h _ ⟨F, hF, m, rfl⟩
    exact (eventually_all_finset F).mpr fun f hf ↦ h f (hF hf) m

/-- The constant singleton test reads one coordinate. -/
def coord (i : ℕ) : Test := fun _ ↦ {i}

theorem coord_zero {i : ℕ} (h : Pass (coord i) 1 x) : x i = 0 := by
  by_contra hh
  have hsub : {i} ⊆ x.support := Finset.singleton_subset_iff.mpr (Finsupp.mem_support_iff.mpr hh)
  simpa [coord, Finset.inter_eq_right.mpr hsub] using h 0

theorem t2 {A : Set Test} (hc : ∀ i, coord i ∈ A) : @T2Space G (basis A).topology := by
  let := (basis A).topology
  rw [(basis A).t2Space_iff_sInter_subset rfl]
  intro x hx
  change x = 0
  ext i
  exact coord_zero (mem_sInter.mp hx (checkSet {coord i} 1)
    ⟨{coord i}, by simpa using hc i, 1, rfl⟩ (coord i) (Finset.mem_singleton_self _))

/-- Coordinatewise convergence to zero. -/
def Null (s : ℕ → G) : Prop := ∀ i, ∀ᶠ k in atTop, s k i = 0

theorem null_of_accept {s : ℕ → G} (h : ∀ i, Accept (coord i) s) : Null s :=
  fun i ↦ (h i 1).mono fun _ hh ↦ coord_zero hh

theorem Null.accept {s : ℕ → G} (hs : Null s)
    (h : ∀ᶠ n in atTop, ∀ k, ((s k).support ∩ f n).card ≤ 1) : Accept f s := by
  intro m
  obtain ⟨N, hn⟩ := eventually_atTop.1 (h.and (eventually_ge_atTop m))
  have hz : ∀ᶠ k in atTop, ∀ n ∈ Finset.range N, ∀ i ∈ f n, s k i = 0 :=
    (eventually_all_finset _).mpr fun _ _ ↦ (eventually_all_finset _).mpr fun i _ ↦ hs i
  filter_upwards [hz] with k hk n
  by_cases hn' : N ≤ n
  · exact (Nat.mul_le_mul_left _ ((hn n hn').1 k)).trans (by simpa using (hn n hn').2)
  have he : Disjoint (s k).support (f n) := by
    apply Finset.disjoint_left.mpr
    intro i hi hi'
    exact Finsupp.mem_support_iff.mp hi (hk n (Finset.mem_range.mpr (not_le.mp hn')) i hi')
  simp [Finset.disjoint_iff_inter_eq_empty.mp he]

theorem Null.coord {s : ℕ → G} (hs : Null s) (i : ℕ) : Accept (coord i) s :=
  hs.accept (Eventually.of_forall fun _ _ ↦ (Finset.card_le_card
    Finset.inter_subset_right).trans_eq (Finset.card_singleton _))

theorem units (A : Set Test) :
    Tendsto (fun i : ℕ ↦ Finsupp.single i (1 : ZMod 2)) atTop (@nhds G (basis A).topology 0) := by
  have hs : Null (fun i : ℕ ↦ Finsupp.single i (1 : ZMod 2)) := fun i ↦
    (eventually_gt_atTop i).mono fun _ hk ↦ Finsupp.single_eq_of_ne hk.ne
  refine tendsto_zero_iff.mpr fun f _ ↦ hs.accept (Eventually.of_forall fun _ k ↦ ?_)
  apply (Finset.card_le_card Finset.inter_subset_left).trans
  simp

/-- Every basic neighbourhood meets the given set. -/
def Near (A : Set Test) (S : Set G) : Prop :=
  ∀ F : Finset Test, ↑F ⊆ A → ∀ m, ∃ x ∈ S, x ∈ checkSet F m

theorem frechet {A : Set Test}
    (h : ∀ S, Near A S → ∃ s : ℕ → G, (∀ n, s n ∈ S) ∧ ∀ f ∈ A, Accept f s) :
    @FrechetUrysohnSpace G (basis A).topology := by
  let := (basis A).topology
  let := (basis A).isTopologicalAddGroup
  constructor
  intro S x hx
  let D := (fun y ↦ x + y) ⁻¹' S
  have hd : Near A D := by
    intro F hF m
    have hv : (fun y ↦ x + y) '' checkSet F m ∈ 𝓝 x :=
      ((basis A).nhds_hasBasis x).mem_of_mem ⟨F, hF, m, rfl⟩
    obtain ⟨_, ⟨u, hu, rfl⟩, hs⟩ := mem_closure_iff_nhds.mp hx _ hv
    exact ⟨u, hs, hu⟩
  obtain ⟨s, hs, hc⟩ := h D hd
  refine ⟨fun n ↦ x + s n, hs, ?_⟩
  simpa using (tendsto_const_nhds (x := x)).add (tendsto_zero_iff.mpr hc)

end TopologyByExample.OpenProblems.Resolved.ProfileTests
