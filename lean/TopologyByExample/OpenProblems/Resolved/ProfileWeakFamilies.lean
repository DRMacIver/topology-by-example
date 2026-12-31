/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProfileFanK
import Mathlib.Tactic

/-!
# Controlling the multiplicity of finite unions in a weak base

A network of weak neighborhoods consisting of finite unions
can be too large even if each layer of the given network is small on
compact sets or on suitable open sets. For a finite family `F` keep a
point of its union only if it belongs to some further network member
that meets every member of `F` and meets only a small family in the
original layer. The possible choices of `F` are thereby controlled by
the witnesses. We can then close the resulting families under finite
intersections.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.FanK

open Opit2Ch01To17

variable {X : Type}

/-- Members of `P` meeting `K`. -/
@[expose] public def touch (P : Set (Set X)) (K : Set X) := {A ∈ P | (A ∩ K).Nonempty}

/-- The first `n+1` layers. -/
@[expose] public def upto (P : ℕ → Set (Set X)) (n : ℕ) := ⋃ k ∈ Iic n, P k

/-- Every member of a full family belongs to the initial segment at its index. -/
public theorem mem_upto {P : ℕ → Set (Set X)} {A : Set X} {i n : ℕ}
    (h : A ∈ P i) (hi : i ≤ n) : A ∈ upto P n := mem_iUnion₂.mpr ⟨i, hi, h⟩

/-- Monotonicity of initial segments. -/
public theorem upto_mono (P : ℕ → Set (Set X)) : Monotone (upto P) := by
  intro n m h A ha
  obtain ⟨i, hi, ha⟩ := mem_iUnion₂.mp ha
  exact mem_upto ha (le_trans hi h)

/-- Initial segments still have the same union. -/
public theorem iUnion_upto (P : ℕ → Set (Set X)) : ⋃ n, upto P n = ⋃ n, P n := by
  ext A
  constructor
  · intro h
    obtain ⟨n, hn⟩ := mem_iUnion.mp h
    obtain ⟨k, -, hk⟩ := mem_iUnion₂.mp hn
    exact mem_iUnion.mpr ⟨k, hk⟩
  · intro h
    obtain ⟨k, hk⟩ := mem_iUnion.mp h
    exact mem_iUnion.mpr ⟨k, mem_upto hk le_rfl⟩

/-- Members of an initial segment meeting a set. -/
public theorem touch_upto (P : ℕ → Set (Set X)) (n : ℕ) (K : Set X) :
    touch (upto P n) K = ⋃ k ∈ Iic n, touch (P k) K := by
  ext A
  constructor
  · rintro ⟨h, hi⟩
    obtain ⟨k, hk, ha⟩ := mem_iUnion₂.mp h
    exact mem_iUnion₂.mpr ⟨k, hk, ha, hi⟩
  · intro h
    obtain ⟨k, hk, ha, hi⟩ := mem_iUnion₂.mp h
    exact ⟨mem_upto ha hk, hi⟩

/-- Finite subfamilies. -/
@[expose] public def finSub (P : Set (Set X)) := {F | F.Finite ∧ F ⊆ P}

/-- Restrict a finite union using witnesses from a second layer. -/
@[expose] public def piece (P : ℕ → Set (Set X)) (good : ℕ → Set X → Prop)
    (n m : ℕ) (F : Set (Set X)) :=
  {y ∈ ⋃₀ F | ∃ B ∈ P m, good n B ∧ y ∈ B ∧ F ⊆ touch (P n) B}

/-- The restricted finite unions, indexed by pairs of layers. -/
@[expose] public def pieces (P : ℕ → Set (Set X)) (good : ℕ → Set X → Prop)
    (k : ℕ) : Set (Set X) :=
  piece P good k.unpair.1 k.unpair.2 '' finSub (P k.unpair.1)

/-- Each eligible witness meeting `K` allows only finite subfamilies of its support. -/
public theorem touch_pieces (P : ℕ → Set (Set X)) (good : ℕ → Set X → Prop)
    (k : ℕ) (K : Set X) :
    touch (pieces P good k) K ⊆
      ⋃ B ∈ {B ∈ touch (P k.unpair.2) K | good k.unpair.1 B},
        piece P good k.unpair.1 k.unpair.2 '' finSub (touch (P k.unpair.1) B) := by
  rintro A ⟨⟨F, hf, rfl⟩, y, ⟨-, B, hb, hg, hy, hs⟩, hk⟩
  exact mem_iUnion₂.mpr ⟨B, ⟨⟨hb, y, hy, hk⟩, hg⟩, F, ⟨hf.1, hs⟩, rfl⟩

/-- All finite intersections of the first few layers. -/
@[expose] public def meets (P : ℕ → Set (Set X)) (k : ℕ) : Set (Set X) :=
  sInter '' finSub (upto P k)

/-- A finite intersection meeting `K` only uses sets meeting `K`. -/
public theorem touch_meets (P : ℕ → Set (Set X)) (k : ℕ) (K : Set X) :
    touch (meets P k) K ⊆ sInter '' finSub (touch (upto P k) K) := by
  rintro A ⟨⟨F, hf, rfl⟩, x, hx, hk⟩
  exact ⟨F, ⟨hf.1, fun B hb ↦ ⟨hf.2 hb, x, hx B hb, hk⟩⟩, rfl⟩


variable [TopologicalSpace X]

/-- A set catching tails of every admissible sequence at a point. -/
@[expose] public def Catches (L : X → (ℕ → X) → Prop) (x : X) (U : Set X) : Prop :=
  ∀ s, L x s → ∀ᶠ n in atTop, s n ∈ U

/-- Finite unions through `x` catching all admissible sequences suffice. -/
@[expose] public def Enough (L : X → (ℕ → X) → Prop) (P : ℕ → Set (Set X)) : Prop :=
  ∀ x : X, ∀ U : Set X, IsOpen U → x ∈ U →
    ∃ (n : ℕ) (F : Set (Set X)), F.Finite ∧ F ⊆ {A ∈ P n | x ∈ A ∧ A ⊆ U} ∧ Catches L x (⋃₀ F)

/-- It suffices that an open neighborhood at each point excludes bad
witnesses at that point. -/
@[expose] public def Supply (P : ℕ → Set (Set X)) (good : ℕ → Set X → Prop) : Prop :=
  ∀ n (x : X), ∃ V, IsOpen V ∧ x ∈ V ∧
    ∀ m, ∀ B ∈ P m, x ∈ B → B ⊆ V → good n B

variable {L : X → (ℕ → X) → Prop}

private theorem refine_pieces {P : ℕ → Set (Set X)} {good : ℕ → Set X → Prop}
    (he : Enough L P) (hg : Supply P good) (x : X) {U : Set X} (hu : IsOpen U) (hx : x ∈ U) :
    ∃ n, ∃ A ∈ pieces P good n, Catches L x A ∧ A ⊆ U := by
  obtain ⟨n, F, hf, hF, hnear⟩ := he x U hu hx
  obtain ⟨V, hv, hxV, hgood⟩ := hg n x
  obtain ⟨m, G, -, hG, hnear'⟩ := he x V hv hxV
  refine ⟨Nat.pair n m, piece P good n m F, ?_, ?_, ?_⟩
  · rw [pieces, Nat.unpair_pair]
    exact ⟨F, ⟨hf, fun A ha ↦ (hF ha).1⟩, rfl⟩
  · intro s hs
    filter_upwards [hnear s hs, hnear' s hs] with k hk hk'
    obtain ⟨B, hb, hy⟩ := hk'
    obtain ⟨hB, hxb, hsub⟩ := hG hb
    exact ⟨hk, B, hB, hgood m B hB hxb hsub, hy, fun A ha ↦
      ⟨(hF ha).1, x, (hF ha).2.1, hxb⟩⟩
  · rintro y ⟨⟨A, ha, hy⟩, -⟩
    exact (hF ha).2.2 hy

/-- Close the restricted finite unions under finite intersections, keeping
only sets catching admissible sequences when forming the local weak base. -/
public theorem build {P : ℕ → Set (Set X)} {good : ℕ → Set X → Prop}
    (he : Enough L P) (hg : Supply P good)
    (hconst : ∀ x, L x (fun _ ↦ x))
    (hs : ∀ U : Set X, (∀ x ∈ U, Catches L x U) → IsOpen U) :
    ∃ B : X → Set (Set X), IsWeakBase B ∧ ⋃ x, B x ⊆ ⋃ k, meets (pieces P good) k := by
  let Q := pieces P good
  let B := fun x ↦ {A ∈ ⋃ k, meets Q k | Catches L x A}
  have hr (x : X) {U : Set X} (hu : IsOpen U) (hx : x ∈ U) :
      ∃ A ∈ B x, A ⊆ U := by
    obtain ⟨n, A, ha, hn, hsub⟩ := refine_pieces he hg x hu hx
    refine ⟨A, ⟨mem_iUnion.mpr ⟨n, {A}, ?_, sInter_singleton A⟩, hn⟩, hsub⟩
    exact ⟨finite_singleton _, singleton_subset_iff.mpr (mem_upto ha le_rfl)⟩
  refine ⟨B, ⟨?_, ?_⟩, iUnion_subset fun _ _ h ↦ h.1⟩
  · intro x
    obtain ⟨A, ha, -⟩ := hr x isOpen_univ (mem_univ x)
    refine ⟨⟨A, ha⟩, fun _ h ↦ (h.2 _ (hconst x)).exists.choose_spec, ?_⟩
    rintro U ⟨hu, hn⟩ V ⟨hv, hn'⟩
    obtain ⟨n, F, hf, rfl⟩ := mem_iUnion.mp hu
    obtain ⟨m, G, hg, rfl⟩ := mem_iUnion.mp hv
    refine ⟨⋂₀ F ∩ ⋂₀ G, ⟨mem_iUnion.mpr ⟨max n m, F ∪ G, ?_, sInter_union F G⟩,
      fun s h ↦ (hn s h).and (hn' s h)⟩, Subset.rfl⟩
    exact ⟨hf.1.union hg.1, union_subset
      (hf.2.trans (upto_mono Q (le_max_left _ _))) (hg.2.trans (upto_mono Q (le_max_right _ _)))⟩
  · intro U
    refine ⟨fun hu x hx ↦ hr x hu hx, fun h ↦ hs U ?_⟩
    intro x hx s hlim
    obtain ⟨A, ha, hsub⟩ := h x hx
    exact (ha.2 s hlim).mono fun _ hy ↦ hsub hy

end TopologyByExample.OpenProblems.Resolved.FanK
