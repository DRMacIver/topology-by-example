/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.MetricSpace.PiNat
public import TopologyByExample.Forcing.Bridge.MillerPrinciplesCoding
public import TopologyByExample.Forcing.Examples.CichonInternal

/-!
# Coding nowhere dense subsets of Cantor space

The finite graphs used by the forcing constructions give exactly the usual cylinders.
Missing an extension of each graph makes the body nowhere dense, even if the set of
graphs is not closed under initial segments. In the other direction the tree of prefixes
of a nowhere dense set has this property and its body covers the set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CantorTree

open Set PiNat UniverseCode TransitiveModel

/-- The binary alphabet, coded by the finite ordinal 2. -/
def alphabet : UniverseCode Bool (zfNat 2) where
  enc b := zfNat b.toNat
  inj := by
    intro a b he
    have h := zfNat_injective he
    cases a <;> cases b <;> simp_all
  mem_iff z := by
    constructor
    · intro hz
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) hz)
      have hi := zfNat_mem_iff.mp hz
      rcases i with _ | _ | i
      · exact ⟨false, rfl⟩
      · exact ⟨true, rfl⟩
      · omega
    rintro ⟨b, rfl⟩
    exact zfNat_mem_iff.mpr (by cases b <;> decide)

/-- The graph of a binary sequence in the full universe. -/
def cantor : UniverseCode (ℕ → Bool) (cantorRealsIn univ) := nat.maps alphabet

theorem isFunc_cantor (x : ℕ → Bool) :
    ZFSet.IsFunc ZFSet.omega (zfNat 2) (cantor.enc x) :=
  nat.isFunc_graph alphabet x

theorem pair_mem_iff {x : ℕ → Bool} {i : ℕ} {b : ZFSet.{0}} :
    ZFSet.pair (zfNat i) b ∈ cantor.enc x ↔ alphabet.enc (x i) = b := by
  have hf := isFunc_cantor x
  have ha : apply (cantor.enc x) (zfNat i) = alphabet.enc (x i) := nat.apply_graph alphabet x i
  rw [← ha]
  refine ⟨apply_eq_of_mem (isFunction_of_isFunc hf), fun he ↦ ?_⟩
  rw [← he]
  exact pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ zfNat_mem_omega i)

/-- The points of the Cantor space whose code extends `s`. -/
def basic (s : ZFSet.{0}) : Set (ℕ → Bool) := {x | s ⊆ cantor.enc x}

private theorem exists_branch {s : ZFSet.{0}} (hs : s ∈ rndBinSeqs) : (basic s).Nonempty := by
  obtain ⟨n, hn, hf⟩ := mem_finSeqs.mp hs
  classical
  let x (i : ℕ) := if hi : zfNat i ∈ n then
    alphabet.decode ⟨_, apply_mem_codomain hf hi⟩ else false
  refine ⟨x, fun p hp ↦ ?_⟩
  obtain ⟨a, ha, b, _, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hp)
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hn ha)
  rw [pair_mem_iff, show x i = _ from dite_eq_left ha]
  exact (alphabet.enc_decode _).trans (apply_eq_of_mem (isFunction_of_isFunc hf) hp)

/-- The code of the first `n` values of `x`. -/
def initial (x : ℕ → Bool) (n : ℕ) := restrict (cantor.enc x) (zfNat n)

theorem initial_mem (x : ℕ → Bool) (n : ℕ) : initial x n ∈ rndBinSeqs :=
  restrict_mem_rndBinSeqs_of_cantor (isFunc_cantor x) n

private theorem initial_mono (x : ℕ → Bool) {m n : ℕ} (h : m ≤ n) :
    initial x m ⊆ initial x n := by
  intro p hp
  obtain ⟨hx, a, ha, b, rfl⟩ := mem_restrict.mp hp
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega m) ha)
  exact pair_mem_restrict.mpr ⟨hx, zfNat_mem_iff.mpr ((zfNat_mem_iff.mp ha).trans_le h)⟩

private theorem basic_initial (x : ℕ → Bool) (n : ℕ) :
    basic (initial x n) = cylinder x n := by
  ext y
  rw [mem_cylinder_iff]
  constructor
  · intro h i hi
    exact alphabet.inj (pair_mem_iff.mp (h (pair_mem_restrict.mpr
      ⟨pair_mem_iff.mpr rfl, zfNat_mem_iff.mpr hi⟩)))
  intro h p hp
  obtain ⟨hx, a, ha, b, rfl⟩ := mem_restrict.mp hp
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) ha)
  rw [pair_mem_iff, h i (zfNat_mem_iff.mp ha)]
  exact pair_mem_iff.mp hx

private theorem eq_initial {s : ZFSet.{0}} {x : ℕ → Bool} (hs : s ∈ rndBinSeqs)
    (hx : x ∈ basic s) : ∃ n, s = initial x n := by
  obtain ⟨m, hm, hf⟩ := mem_finSeqs.mp hs
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hm
  exact ⟨n, (eq_restrict_of_subset_cantor (isFunc_cantor x) hs hx).trans
    (congrArg (restrict (cantor.enc x)) (dom_eq_of_isFunc hf))⟩

theorem isOpen_basic {s : ZFSet.{0}} (hs : s ∈ rndBinSeqs) : IsOpen (basic s) := by
  obtain ⟨x, hx⟩ := exists_branch hs
  obtain ⟨n, rfl⟩ := eq_initial hs hx
  rw [basic_initial]
  exact isOpen_cylinder (fun _ ↦ Bool) x n

theorem exists_initial {x : ℕ → Bool} {U : Set (ℕ → Bool)} (hu : IsOpen U)
    (hx : x ∈ U) : ∃ n, basic (initial x n) ⊆ U := by
  obtain ⟨_, ⟨y, n, rfl⟩, hxy, hy⟩ :=
    (isTopologicalBasis_cylinders fun _ ↦ Bool).exists_subset_of_mem_open hx hu
  exact ⟨n, by rw [basic_initial, mem_cylinder_iff_eq.mp hxy]; exact hy⟩

/-- The body of a tree of finite binary graphs. -/
def body (T : ZFSet.{0}) : Set (ℕ → Bool) := {x | InTreeBody (cantor.enc x) T}

/-- A missing extension in every cylinder gives a nowhere dense body. -/
theorem isNowhereDense_body {T : ZFSet.{0}} (ht : IsNowhereDenseTree T) :
    IsNowhereDense (body T) := by
  refine Set.eq_empty_iff_forall_notMem.mpr fun x hx ↦ ?_
  obtain ⟨n, hn⟩ := exists_initial isOpen_interior hx
  obtain ⟨t, htb, hst, hnot⟩ := ht.2 _ (initial_mem x n)
  obtain ⟨y, hy⟩ := exists_branch htb
  have hcl : y ∈ closure (body T) :=
    interior_subset (hn (fun _ hp ↦ hy (hst hp)))
  obtain ⟨z, hz, hzt⟩ := mem_closure_iff_nhds.mp hcl _ ((isOpen_basic htb).mem_nhds hy)
  exact hnot (hzt _ htb hz)

/-- The tree of prefixes realised in a set of Cantor reals. -/
def tree (A : Set (ℕ → Bool)) : ZFSet.{0} :=
  ZFSet.sep (fun s ↦ ∃ x ∈ A, s ⊆ cantor.enc x) rndBinSeqs

/-- A set lies in the body of its tree. -/
theorem subset_body_tree (A : Set (ℕ → Bool)) : A ⊆ body (tree A) :=
  fun x hx _ hs hsub ↦ ZFSet.mem_sep.mpr ⟨hs, x, hx, hsub⟩

/-- A nowhere dense set gives a tree missing an extension of every string. -/
theorem isNowhereDenseTree_tree {A : Set (ℕ → Bool)} (h : IsNowhereDense A) :
    IsNowhereDenseTree (tree A) := by
  refine ⟨ZFSet.sep_subset, fun s hs ↦ ?_⟩
  obtain ⟨x, hx, hx'⟩ : ∃ x ∈ basic s, x ∉ closure A := by
    by_contra! hall
    have he := (isOpen_basic hs).interior_eq
    have hsub : basic s ⊆ interior (closure A) := he ▸ interior_mono
      (show basic s ⊆ closure A from fun _ hmem ↦ hall _ hmem)
    rw [show interior (closure A) = ∅ from h] at hsub
    exact (exists_branch hs).ne_empty (Set.eq_empty_of_subset_empty hsub)
  obtain ⟨m, rfl⟩ := eq_initial hs hx
  obtain ⟨n, hn⟩ := exists_initial isClosed_closure.isOpen_compl (show x ∈ (closure A)ᶜ from hx')
  refine ⟨_, initial_mem x (max m n), initial_mono x (le_max_left ..), fun ht ↦ ?_⟩
  obtain ⟨y, hy, hsub⟩ := (ZFSet.mem_sep.mp ht).2
  exact hn (fun _ hp ↦ hsub (initial_mono x (le_max_right ..) hp)) (subset_closure hy)

end TopologyByExample.Forcing.CantorTree
