/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Vertices.Tuple
public import TopologyByExample.Forcing.MixedIteration.Basic
public import TopologyByExample.Forcing.Sacks.Poset

/-!
# Orders of perfect trees

We use sets of perfect binary trees containing the full tree and closed under restriction
to a cylinder and under finite nonempty unions. Finite powers are ordered coordinatewise
by inclusion. Predensity is expressed in terms of common refinements of individual trees.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureVertices

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {J K S T U s n p q D : ZFSet.{u}} {m : ℕ}

/-- The cone at a node is an internal operation. -/
theorem cone_mem : ∀ T ∈ V, ∀ s ∈ V, sacksSubtree T s ∈ V :=
  fun _ ht _ hs ↦ laverSubtree_mem ht hs

/-- Taking a cone is definable. -/
theorem def_cone : Definable3 V fun U T s ↦ U = sacksSubtree T s := by
  refine definable_op₂ sacksSubtree cone_mem ?_
  have h : Definable3 V fun z T s ↦ z ∈ T ∧ (z ⊆ s ∨ s ⊆ z) := by zfdef
  exact h.of_iff fun _ _ ↦ by simp only [sacksSubtree, laverSubtree, ZFSet.mem_sep]

/-- Unions are an internal operation. -/
theorem un_mem : ∀ S ∈ V, ∀ T ∈ V, S ∪ T ∈ V := fun _ hs _ ht ↦ union_mem hs ht

/-- Taking a union is definable. -/
theorem def_un : Definable3 V fun U S T ↦ U = S ∪ T := by
  refine definable_op₂ (· ∪ ·) un_mem ?_
  have h : Definable3 V fun z S T ↦ z ∈ S ∨ z ∈ T := by zfdef
  exact h.of_iff fun _ _ ↦ ZFSet.mem_union.symm

/-- An order of perfect binary trees, with finite unions and all their restrictions. -/
structure Forest (V : Set ZFSet.{u}) [TransitiveModel V] (J : ZFSet.{u}) : Prop where
  mem : J ∈ V
  sub : J ⊆ sacksP V
  full : rndBinSeqs.{u} ∈ J
  cone : ∀ T ∈ J, ∀ s ∈ T, sacksSubtree T s ∈ J
  union : ∀ S ∈ J, ∀ T ∈ J, S ∪ T ∈ J

/-- Being an order of perfect trees is definable. -/
theorem definable_forest : Definable1 V (Forest V) := by
  have hs := sacksP_mem (M := V)
  have hf := rndBinSeqs_mem (M := V)
  have h : Definable1 V fun J ↦ J ⊆ sacksP V ∧ rndBinSeqs.{u} ∈ J ∧
      (∀ T ∈ J, ∀ s ∈ T, sacksSubtree T s ∈ J) ∧ ∀ S ∈ J, ∀ T ∈ J, S ∪ T ∈ J := by
    zfdef [def_cone, cone_mem, def_un, un_mem]
  exact h.of_iff fun _ hρ ↦ ⟨fun h ↦ ⟨hρ 0, h.1, h.2.1, h.2.2.1, h.2.2.2⟩,
    fun h ↦ ⟨h.sub, h.full, h.cone, h.union⟩⟩

/-- Existence of a common refinement in the collection. -/
def Common (J T U : ZFSet.{u}) : Prop := ∃ S ∈ J, S ⊆ T ∧ S ⊆ U

/-- Common refinements at every coordinate of two tuples. -/
def Compatible (J n p q : ZFSet.{u}) : Prop := ∀ i ∈ n, Common J (apply p i) (apply q i)

/-- A predense set of tuples of length `n`. -/
def Predense (J n D : ZFSet.{u}) : Prop :=
  (∀ d ∈ D, ZFSet.IsFunc n J d) ∧ ∀ p, ZFSet.IsFunc n J p → ∃ d ∈ D, Compatible J n p d

/-- Common refinement is definable. -/
theorem definable_common : Definable3 V Common := by
  unfold Common
  zfdef

/-- Predensity in a finite power is definable, with both the order and the arity variable. -/
theorem definable_predense : Definable3 V fun J n D ↦ n ∈ ZFSet.omega ∧ Predense J n D := by
  have h : Definable3 V fun J n D ↦ n ∈ ZFSet.omega ∧
      (∀ d ∈ D, ZFSet.IsFunc n J d) ∧
      ∀ p ∈ V, ZFSet.IsFunc n J p → ∃ d ∈ D, Compatible J n p d := by
    unfold Compatible
    zfdef [definable_common, def_app, app_mem]
  exact h.of_iff fun _ hρ ↦ ⟨fun ⟨hn, hd, h⟩ ↦
    ⟨hn, hd, fun _ hp ↦ h _ (func_mem hn (hρ 0) hp) hp⟩,
    fun ⟨hn, hd, h⟩ ↦ ⟨hn, hd, fun _ _ hp ↦ h _ hp⟩⟩

/-- A common refinement in a suborder remains one in any larger order. -/
theorem Common.mono (h : Common J S T) (hJK : J ⊆ K) : Common K S T := by
  obtain ⟨U, hu, hs, ht⟩ := h
  exact ⟨_, hJK hu, hs, ht⟩

/-- Every refinement compatible with a tree makes the original tree compatible with it. -/
theorem Common.of_sub (h : Common J S U) (hst : S ⊆ T) : Common J T U := by
  obtain ⟨R, hr, hs, hu⟩ := h
  exact ⟨_, hr, fun _ h ↦ hst (hs h), hu⟩

/-- Compatibility can be tested directly on a finite family. -/
theorem tuple_compatible {f : Fin m → ZFSet.{u}} :
    Compatible J (zfNat m) (zfFinSeq m f) q ↔
      ∀ i, Common J (f i) (apply q (zfNat i.val)) := by
  constructor
  · intro h i
    simpa only [tuple_apply] using h _ (index_mem i)
  intro h i hi
  obtain ⟨i, rfl⟩ := index_cases hi
  simpa only [tuple_apply] using h i

/-- Coordinatewise compatibility gives a single common refinement. -/
theorem Compatible.witness (hn : n ∈ ZFSet.omega) (h : Compatible J n p q) :
    ∃ r, ZFSet.IsFunc n J r ∧ Below n r p ∧ Below n r q := by
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
  have h' (i : Fin m) := h _ (index_mem i)
  unfold Common at h'
  choose f hf hle using h'
  refine ⟨_, tuple_func hf, fun i hi ↦ ?_, fun i hi ↦ ?_⟩
  · obtain ⟨i, rfl⟩ := index_cases hi
    simpa only [tuple_apply] using (hle i).1
  obtain ⟨i, rfl⟩ := index_cases hi
  simpa only [tuple_apply] using (hle i).2

namespace Forest

variable (hJ : Forest V J)

include hJ in
/-- Every condition is a perfect tree. -/
theorem tree (ht : T ∈ J) : IsSacksTree V T := mem_sacksP.mp (hJ.sub ht)

/-- The finite power of the tree forcing, with the empty product included. -/
def power (hJ : Forest V J) (m : ℕ) : ForcingPoset V where
  P := ZFSet.funs (zfNat m) J
  le := ZFSet.pairSep (Below (zfNat m)) (ZFSet.funs (zfNat m) J) (ZFSet.funs (zfNat m) J)
  one := zfFinSeq m (fun _ ↦ rndBinSeqs)
  P_mem := funs_mem (zfNat_mem_omega _) hJ.mem
  le_mem := by
    have hm := trans (omega_mem (M := V)) (zfNat_mem_omega m)
    have hp := funs_mem (zfNat_mem_omega m) hJ.mem
    exact pairSep_mem (by zfdef [definable_below]) hp hp
  one_mem := tuple_mem fun _ ↦ trans hJ.mem hJ.full
  one_mem_P := ZFSet.mem_funs.mpr (tuple_func fun _ ↦ hJ.full)
  le_subset := Filling.pairSep_subset
  le_refl := fun _ h ↦ pair_mem_pairSep.mpr ⟨h, h, .refl _ _⟩
  le_trans := fun _ _ _ h h' ↦ by
    obtain ⟨hp, -, h⟩ := pair_mem_pairSep.mp h
    obtain ⟨-, hr, h'⟩ := pair_mem_pairSep.mp h'
    exact pair_mem_pairSep.mpr ⟨hp, hr, h.trans h'⟩
  le_one := fun p hp ↦ by
    refine pair_mem_pairSep.mpr
      ⟨hp, ZFSet.mem_funs.mpr (tuple_func fun _ ↦ hJ.full), fun i hi ↦ ?_⟩
    obtain ⟨i, rfl⟩ := index_cases hi
    rw [tuple_apply]
    exact (hJ.tree (apply_mem_codomain (ZFSet.mem_funs.mp hp) hi)).2.1

/-- Conditions in the finite power are functions with values in the collection. -/
theorem mem_power : p ∈ (hJ.power m).P ↔ ZFSet.IsFunc (zfNat m) J p := ZFSet.mem_funs

/-- The order in the finite power is coordinatewise inclusion. -/
theorem le_iff : (hJ.power m).Le p q ↔ ZFSet.IsFunc (zfNat m) J p ∧
    ZFSet.IsFunc (zfNat m) J q ∧ Below (zfNat m) p q :=
  pair_mem_pairSep.trans (and_congr ZFSet.mem_funs (and_congr_left' ZFSet.mem_funs))

/-- Compatibility in the finite power is coordinatewise compatibility. -/
theorem compat_iff (hp : ZFSet.IsFunc (zfNat m) J p) (hq : ZFSet.IsFunc (zfNat m) J q) :
    (hJ.power m).Compat p q ↔ Compatible J (zfNat m) p q := by
  constructor
  · rintro ⟨r, -, hrp, hrq⟩ i hi
    obtain ⟨hr, -, h⟩ := hJ.le_iff.mp hrp
    exact ⟨_, apply_mem_codomain hr hi, h _ hi, (hJ.le_iff.mp hrq).2.2 _ hi⟩
  intro h
  obtain ⟨r, hr, hrp, hrq⟩ := h.witness (zfNat_mem_omega m)
  exact ⟨r, hJ.mem_power.mpr hr, hJ.le_iff.mpr ⟨hr, hp, hrp⟩, hJ.le_iff.mpr ⟨hr, hq, hrq⟩⟩

end Forest

end TopologyByExample.Forcing.CaptureVertices
