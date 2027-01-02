/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.QuasiDefs
public import TopologyByExample.Theorems.Develop
import Mathlib.Tactic.Linarith

/-!
# A Moore space without a compatible quasi-metric

Each node of the tree of finite sequences carries a convergent sequence of
isolated leaves. Each infinite branch is approached by its nodes and by tails
of their leaves. At depth i, the next entry of the branch controls how much
of the leaf sequence is visible. In any proposed quasi-metric a diagonal
branch can hide a nearby leaf at each of its nodes, contradicting the
triangle inequality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.QuasiMoore

/-- A finite sequence, with its length. -/
abbrev Node := Σ n : ℕ, Fin n → ℕ

/-- The three kinds of points in the space. -/
inductive Space
  /-- An infinite sequence. -/
  | branch (f : ℕ → ℕ)
  /-- A finite sequence. -/
  | node (s : Node)
  /-- An isolated point attached to a finite sequence. -/
  | leaf (s : Node) (j : ℕ)

open Space

/-- A node lies along a branch when their coordinates agree at all
indices below the length of the node. -/
def Along (s : Node) (f : ℕ → ℕ) : Prop := ∀ i : Fin s.fst, s.snd i = f i

/-- Incidence of a point with the nth basic neighbourhood of another point. -/
def Near (n : ℕ) : Space → Space → Prop
  | branch f, branch g => g = f
  | branch f, node s => Along s f ∧ n ≤ s.fst
  | branch f, leaf s j => Along s f ∧ n ≤ s.fst ∧ n ≤ j ∧ f s.fst ≤ j
  | node s, node t => t = s
  | node s, leaf t j => t = s ∧ n ≤ j
  | leaf s i, leaf t j => t = s ∧ j = i
  | _, _ => False

/-- The basic neighbourhood of level n. -/
def basic (n : ℕ) (x : Space) : Set Space := {y | Near n x y}

theorem mem_basic (n : ℕ) (x : Space) : x ∈ basic n x := by
  cases x <;> simp [basic, Near]

theorem basic_mono {m n : ℕ} (hmn : m ≤ n) (x : Space) : basic n x ⊆ basic m x := by
  intro y
  cases x <;> cases y <;> simp [basic, Near] <;> grind

/-- Open sets contain a basic neighbourhood of each of their points. -/
instance : TopologicalSpace Space where
  IsOpen U := ∀ x ∈ U, ∃ n, basic n x ⊆ U
  isOpen_univ _ _ := ⟨0, subset_univ _⟩
  isOpen_inter U V hu hv x hx := by
    obtain ⟨m, hm⟩ := hu x hx.1
    obtain ⟨n, hn⟩ := hv x hx.2
    exact ⟨max m n, subset_inter ((basic_mono (le_max_left ..) _).trans hm)
      ((basic_mono (le_max_right ..) _).trans hn)⟩
  isOpen_sUnion S hs x hx := by
    obtain ⟨U, hU, hx⟩ := hx
    obtain ⟨n, hn⟩ := hs U hU x hx
    exact ⟨n, hn.trans (subset_sUnion_of_mem hU)⟩

theorem basic_leaf (n : ℕ) (s : Node) (j : ℕ) : basic n (leaf s j) = {leaf s j} := by
  ext y
  cases y <;> simp [basic, Near]

theorem isOpen_basic (n : ℕ) (x : Space) : IsOpen (basic n x) := by
  intro y hy
  cases y with
  | leaf s j => exact ⟨0, by rw [basic_leaf]; exact singleton_subset_iff.mpr hy⟩
  | branch g =>
    cases x with
    | branch f => exact ⟨n, (show g = f from hy) ▸ Subset.rfl⟩
    | _ => contradiction
  | node s =>
    cases x with
    | leaf => contradiction
    | node t => exact ⟨n, (show s = t from hy) ▸ Subset.rfl⟩
    | branch f =>
      obtain ⟨h, hn⟩ := (show Along s f ∧ n ≤ s.fst from hy)
      refine ⟨max n (f s.fst), fun z hz ↦ ?_⟩
      cases z with
      | branch => contradiction
      | node t => exact (show t = s from hz).symm ▸ hy
      | leaf t j =>
        obtain ⟨rfl, hj⟩ := (show t = s ∧ max n (f s.fst) ≤ j from hz)
        exact ⟨h, hn, (max_le_iff.mp hj).1, (max_le_iff.mp hj).2⟩

/-- The displayed sets are a neighbourhood basis. -/
theorem basis (x : Space) : (𝓝 x).HasBasis (fun _ : ℕ ↦ True) (fun n ↦ basic n x) := by
  refine ⟨fun U ↦ ⟨fun hU ↦ ?_, ?_⟩⟩
  · obtain ⟨W, hw, ho, hx⟩ := mem_nhds_iff.mp hU
    obtain ⟨n, hn⟩ := ho x hx
    exact ⟨n, trivial, hn.trans hw⟩
  · rintro ⟨n, _, hn⟩
    exact mem_of_superset ((isOpen_basic n x).mem_nhds (mem_basic n x)) hn

private theorem branches (n : ℕ) (f g : ℕ → ℕ) (h : g ≠ f) :
    ∃ k, basic k (branch g) ⊆ (basic n (branch f))ᶜ := by
  obtain ⟨i, hi⟩ := Function.ne_iff.mp h
  have hd (s : Node) (hs : i + 1 ≤ s.fst) (hg : Along s g) (hf : Along s f) : False :=
    hi ((hg ⟨i, hs⟩).symm.trans (hf ⟨i, hs⟩))
  refine ⟨i + 1, fun z hz hz' ↦ ?_⟩
  change Near (i + 1) (branch g) z at hz
  change Near n (branch f) z at hz'
  cases z with
  | branch x => exact h ((show x = g from hz).symm.trans hz')
  | node s => exact hd s hz.2 hz.1 hz'.1
  | leaf s j => exact hd s hz.2.1 hz.1 hz'.1

theorem isClosed_basic (n : ℕ) (x : Space) : IsClosed (basic n x) := by
  rw [← isOpen_compl_iff]
  intro y hy
  cases y with
  | leaf s j => exact ⟨0, by rw [basic_leaf]; exact singleton_subset_iff.mpr hy⟩
  | node s =>
    cases x with
    | branch f =>
      refine ⟨0, fun z hz hz' ↦ hy ?_⟩
      cases z with
      | branch => contradiction
      | node t => exact (show t = s from hz) ▸ hz'
      | leaf t j =>
        obtain ⟨rfl, _⟩ := (show t = s ∧ 0 ≤ j from hz)
        exact ⟨hz'.1, hz'.2.1⟩
    | node t =>
      refine ⟨0, fun z hz hz' ↦ hy ?_⟩
      cases z <;> simp [basic, Near] at * <;> grind
    | leaf t j =>
      refine ⟨j + 1, ?_⟩
      rw [basic_leaf]
      exact fun z hz h ↦ by
        obtain rfl : z = leaf t j := h
        exact Nat.not_succ_le_self j hz.2
  | branch g =>
    cases x with
    | branch f => exact branches n f g hy
    | node s =>
      refine ⟨s.fst + 1, fun z hz hz' ↦ ?_⟩
      cases z <;> simp [basic, Near] at hz hz' <;> grind
    | leaf s j =>
      refine ⟨s.fst + 1, ?_⟩
      rw [basic_leaf]
      exact fun z hz h ↦ by
        obtain rfl : z = leaf s j := h
        exact Nat.not_succ_le_self s.fst hz.2.1

/-- Past this level a point belongs only to its own cover element. -/
def cutoff : Space → ℕ
  | branch _ => 0
  | node s => s.fst
  | leaf _ j => j

theorem center {n : ℕ} {x y : Space} (hn : cutoff x < n) (hx : x ∈ basic n y) : x = y := by
  cases x <;> cases y <;> simp [basic, Near, cutoff] at * <;> grind

instance : T1Space Space := by
  refine t1Space_iff_exists_open.mpr fun x y h ↦
    ⟨_, isOpen_basic (cutoff y + 1) x, mem_basic _ _, fun hy ↦ h ?_⟩
  exact (center (Nat.lt_succ_self _) hy).symm

instance : RegularSpace Space := by
  apply RegularSpace.of_exists_mem_nhds_isClosed_subset
  intro x U hU
  obtain ⟨n, _, hn⟩ := (basis x).mem_iff.mp hU
  exact ⟨basic n x, (basis x).mem_of_mem trivial, isClosed_basic n x, hn⟩

instance : Develop.Developable Space := by
  refine ⟨basic, fun n x ↦ ⟨isOpen_basic n x, mem_basic n x⟩, fun x U hU ↦ ?_⟩
  obtain ⟨n, _, hn⟩ := (basis x).mem_iff.mp hU
  refine ⟨max n (cutoff x + 1), fun y hy ↦ ?_⟩
  have h : x = y := center (Nat.lt_of_succ_le (le_max_right ..)) hy
  subst y
  exact (basic_mono (le_max_left ..) x).trans hn

/-- A clopen development makes this a Moore space. -/
theorem moore : Develop.Moore Space := Develop.moore ⟨inferInstance, inferInstance⟩

/-- In particular the space admits a symmetric neighbourhood system. -/
theorem semi : Develop.Semi Space := Develop.semi

private def prefixNode (f : ℕ → ℕ) (n : ℕ) : Node := ⟨n, fun i ↦ f i⟩

private theorem diagonal (k : Node → ℕ) : ∃ f : ℕ → ℕ, ∀ n, k (prefixNode f n) < f n := by
  let F (n : ℕ) (t : ∀ i < n, ℕ) := k ⟨n, fun i ↦ t i i.isLt⟩ + 1
  let f := Nat.lt_wfRel.wf.fix F
  refine ⟨f, fun n ↦ ?_⟩
  have he : f n = k (prefixNode f n) + 1 := WellFounded.fix_eq _ _ _
  exact he.symm ▸ Nat.lt_succ_self _

/-- Every proposed quasi-metric admits a branch with hidden leaves arbitrarily
close to the branch point by way of its nodes. -/
theorem not_quasiMetrizable : ¬ QuasiMetrizableSpace Space := by
  rintro ⟨q⟩
  let r (n : ℕ) : ℝ := 1 / (n + 1 : ℝ)
  have hr (n : ℕ) : 0 < r n := by unfold r; positivity
  have close (s : Node) : ∃ j, q.d (node s) (leaf s j) < r s.fst := by
    obtain ⟨j, _, hj⟩ := (basis (node s)).mem_iff.mp
      ((q.basis _).mem_of_mem (hr s.fst))
    exact ⟨j, hj (show leaf s j ∈ basic j (node s) from ⟨rfl, le_rfl⟩)⟩
  choose k hk using close
  obtain ⟨f, hf⟩ := diagonal k
  obtain ⟨ε, he, hs⟩ := (q.basis (branch f)).mem_iff.mp
    ((isOpen_basic 0 (branch f)).mem_nhds (mem_basic _ _))
  obtain ⟨m, _, hm⟩ := (basis (branch f)).mem_iff.mp
    ((q.basis _).mem_of_mem (half_pos he))
  obtain ⟨l, hl⟩ := exists_nat_one_div_lt (half_pos he)
  let n := max m l
  let s := prefixNode f n
  have h₁ : q.d (branch f) (node s) < ε / 2 :=
    hm (show node s ∈ basic m (branch f) from ⟨fun _ ↦ rfl, le_max_left _ _⟩)
  have h₂ : q.d (node s) (leaf s (k s)) < ε / 2 := by
    refine (hk s).trans (lt_of_le_of_lt (one_div_le_one_div_of_le (by positivity) ?_) hl)
    exact add_le_add_left (Nat.cast_le.mpr (le_max_right m l)) _
  have h₃ : q.d (branch f) (leaf s (k s)) < ε := by
    linarith [q.triangle (branch f) (node s) (leaf s (k s))]
  have hmem : leaf s (k s) ∈ basic 0 (branch f) := hs h₃
  exact (hf n).not_ge hmem.2.2.2

end TopologyByExample.QuasiMoore
