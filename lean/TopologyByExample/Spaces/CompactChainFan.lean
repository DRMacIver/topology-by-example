/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteLocalCover
public import TopologyByExample.Theorems.GridProperties

/-!
# A fan of chains of compact spaces

Each ray consists of a sequence of copies of a doubly marked space, with
the right endpoint of each copy identified with the next left endpoint.
Neighbourhoods of the common tip contain a tail in each ray independently.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CompactChainFan

/-- Two distinct marked points. -/
structure Ends (B : Type*) where
  /-- Left endpoint. -/
  L : B
  /-- Right endpoint. -/
  R : B
  /-- The endpoints are distinct. -/
  ne : L ≠ R

variable {B : Type*}

/-- The fan, representing shared endpoints in the later block. -/
inductive Fan (e : Ends B)
  /-- The common tip. -/
  | tip
  /-- A point in a specified block on a specified ray. -/
  | pt (i n : ℕ) (x : {x : B // x ≠ e.R})

open Fan

/-- The left endpoint in the canonical representatives. -/
def left (e : Ends B) : {x : B // x ≠ e.R} := ⟨e.L, e.ne⟩

open scoped Classical in
/-- Map a copy of the marked space into the fan. -/
noncomputable def block (e : Ends B) (i n : ℕ) (x : B) : Fan e :=
  if h : x = e.R then pt i (n+1) (left e) else pt i n ⟨x, h⟩

variable {e : Ends B}

@[simp] theorem block_pt (i n : ℕ) (x : {x : B // x ≠ e.R}) :
    block e i n x = pt i n x := by simp [block, x.property]

@[simp] theorem block_left (e : Ends B) (i n : ℕ) :
    block e i n e.L = pt i n (left e) := block_pt i n (left e)

@[simp] theorem block_right (e : Ends B) (i n : ℕ) :
    block e i n e.R = pt i (n+1) (left e) := by simp [block]

@[simp] theorem block_ne_tip (e : Ends B) (i n : ℕ) (x : B) :
    block e i n x ≠ tip := by unfold block; split <;> simp

theorem block_injective (e : Ends B) (i n : ℕ) : Function.Injective (block e i n) := by
  intro x y
  unfold block
  split <;> split <;> simp_all

instance [Countable B] : Countable (Fan e) := by
  let f : Fan e → Option (ℕ × ℕ × {x : B // x ≠ e.R})
    | tip => none
    | pt i n x => some (i,n,x)
  exact Function.Injective.countable (f := f) (by intro a b; cases a <;> cases b <;> simp [f])

instance : Nontrivial (Fan e) := ⟨tip, pt 0 0 (left e), by simp⟩

variable [TopologicalSpace B]

instance : TopologicalSpace (Fan e) where
  IsOpen U := (∀ i n, IsOpen (block e i n ⁻¹' U)) ∧
    (tip ∈ U → ∀ i, ∃ N, ∀ n ≥ N, ∀ x, block e i n x ∈ U)
  isOpen_univ := ⟨fun _ _ ↦ isOpen_univ, fun _ _ ↦ ⟨0, fun _ _ _ ↦ trivial⟩⟩
  isOpen_inter _ _ ha hb := by
    refine ⟨fun i n ↦ (ha.1 i n).inter (hb.1 i n), fun ht i ↦ ?_⟩
    obtain ⟨m, hm⟩ := ha.2 ht.1 i
    obtain ⟨n, hn⟩ := hb.2 ht.2 i
    exact ⟨max m n, fun k hk x ↦ ⟨hm k (le_max_left _ _ |>.trans hk) x,
      hn k (le_max_right _ _ |>.trans hk) x⟩⟩
  isOpen_sUnion S hs := by
    refine ⟨fun i n ↦ ?_, fun ht i ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun s h ↦ (hs s h).1 i n
    obtain ⟨s, h, ht⟩ := ht
    obtain ⟨N, hn⟩ := (hs s h).2 ht i
    exact ⟨N, fun n h' x ↦ ⟨s, h, hn n h' x⟩⟩

theorem continuous_block (e : Ends B) (i n : ℕ) : Continuous (block e i n) :=
  continuous_def.mpr fun _ h ↦ h.1 i n

theorem tendsto_block (e : Ends B) (i : ℕ) (x : ℕ → B) :
    Tendsto (fun n ↦ block e i n (x n)) atTop (𝓝 tip) := by
  apply le_nhds_iff.mpr
  intro U ht ho
  obtain ⟨N, hn⟩ := ho.2 ht i
  exact eventually_atTop.mpr ⟨N, fun n h ↦ hn n h (x n)⟩

/-- Criterion for a set to be closed by inspecting its blocks and tails. -/
theorem closed_iff {S : Set (Fan e)} : IsClosed S ↔
    (∀ i n, IsClosed (block e i n ⁻¹' S)) ∧
    (tip ∉ S → ∀ i, ∃ N, ∀ n ≥ N, ∀ x, block e i n x ∉ S) := by
  rw [← isOpen_compl_iff]
  refine and_congr (forall_congr' fun _ ↦ forall_congr' fun _ ↦ ?_) Iff.rfl
  rw [preimage_compl, isOpen_compl_iff]

variable [T1Space B]

instance : T1Space (Fan e) where
  t1 a := by
    refine closed_iff.mpr ⟨fun i n ↦ ?_, fun ht i ↦ ?_⟩
    · exact ((subsingleton_singleton.preimage (block_injective e i n))).finite.isClosed
    cases a with
    | tip => exact (ht rfl).elim
    | pt j m x =>
      refine ⟨m+1, fun n hn y ↦ ?_⟩
      unfold block
      split <;> simp only [mem_singleton_iff, pt.injEq] <;> rintro ⟨_, he, _⟩ <;> omega

end TopologyByExample.CompactChainFan
