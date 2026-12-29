/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.FinalRows.DecodeGraph

/-!
# Finite cylinders of a row

Every finite bit pattern admits a total extension, and its cylinder is
open. Hence each clopen test is the union of finitely many such cylinders.
Two patterns extending to the same row admit a common finite extension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.FinalRows

open Set Function Filter TransitiveModel FarRelationRows CantorTree UniverseCode

namespace Decode

variable {I : Type} {X s q : ZFSet.{0}} (c : UniverseCode I X)

/-- The finite bit assignments on columns and integer positions. -/
abbrev cubes (X : ZFSet.{0}) := patterns V (ZFSet.prod X ZFSet.omega)

theorem box_nonempty (hs : s ∈ cubes X) : (box c s).Nonempty := by
  classical
  obtain ⟨-, hsub, hf, -⟩ := (mem_patterns (mem_univ _)).mp hs
  have hval (p : I × ℕ) (hp : (c.pairs nat).enc p ∈ dom s) :
      apply s ((c.pairs nat).enc p) ∈ zfNat 2 :=
    (ZFSet.pair_mem_prod.mp (hsub (pair_apply_mem hf hp))).2
  let x (i : I) (n : ℕ) := if h : (c.pairs nat).enc (i, n) ∈ dom s then
    alphabet.decode ⟨_, hval (i, n) h⟩ else false
  refine ⟨x, ?_⟩
  intro a ha
  obtain ⟨y, hy, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hsub ha)
  obtain ⟨p, rfl⟩ := ((c.pairs nat).mem_iff _).mp hy
  obtain ⟨v, rfl⟩ := (alphabet.mem_iff _).mp hb
  have hdom : (c.pairs nat).enc p ∈ dom s := mem_dom.mpr ⟨_, ha⟩
  rw [point_mem]
  apply alphabet.inj
  rw [show x p.1 p.2 = _ from dite_eq_left hdom]
  exact (alphabet.enc_decode _).trans (apply_eq_of_mem hf ha)

theorem box_open (hs : s ∈ cubes X) : IsOpen (box c s) := by
  obtain ⟨hm, hsub, hf, hd⟩ := (mem_patterns (mem_univ _)).mp hs
  have hfin := (isFiniteIn_of_isFunction_dom_finite hm hf hd).finite
  have he : box c s = ⋂ a ∈ {a | a ∈ s}, {x | a ∈ point c x} := by
    ext x
    simp only [box, mem_ofPred, mem_iInter]
    rfl
  rw [he]
  refine hfin.isOpen_biInter fun a ha ↦ ?_
  obtain ⟨y, hy, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hsub ha)
  obtain ⟨p, rfl⟩ := ((c.pairs nat).mem_iff _).mp hy
  obtain ⟨v, rfl⟩ := (alphabet.mem_iff _).mp hb
  simp only [point_mem]
  exact (isOpen_discrete ({v} : Set Bool)).preimage
    (show Continuous (fun x : I → ℕ → Bool ↦ x p.1 p.2) by fun_prop)

theorem box_basis {U : Set (I → ℕ → Bool)} (ho : IsOpen U) {x} (hx : x ∈ U) :
    ∃ s ∈ cubes X, x ∈ box c s ∧ box c s ⊆ U := by
  have hc : Continuous (curry : (I × ℕ → Bool) → I → ℕ → Bool) :=
    continuous_pi fun i ↦ continuous_pi fun n ↦ continuous_apply (i, n)
  obtain ⟨D, W, hW, hsub⟩ := isOpen_pi_iff.mp (ho.preimage hc) (uncurry x) hx
  let f (p : I × ℕ) := alphabet.enc (x p.1 p.2)
  refine ⟨part (c.pairs nat) D f, part_mem _ D.finite_toSet (fun _ ↦ alphabet.mem _), ?_, ?_⟩
  · intro a ha
    obtain ⟨p, -, rfl⟩ := (mem_part _).mp ha
    exact (point_mem c).mpr rfl
  · intro y hy
    change curry (uncurry y) ∈ U
    refine hsub (show uncurry y ∈ Set.pi (D : Set (I × ℕ)) W from ?_)
    intro p hp
    have h : y p.1 p.2 = x p.1 p.2 :=
      (point_mem c).mp (hy ((mem_part _).mpr ⟨p, hp, rfl⟩))
    change y p.1 p.2 ∈ W p
    rw [h]
    exact (hW p hp).2

theorem box_cover {U : Set (I → ℕ → Bool)} (hu : IsClopen U) :
    ∃ (K : Finset U) (s : U → ZFSet.{0}), (∀ i, s i ∈ cubes X ∧ box c (s i) ⊆ U) ∧
      ∀ x ∈ U, ∃ i ∈ K, x ∈ box c (s i) := by
  choose s hs hx hsub using fun x : U ↦ box_basis c hu.isOpen x.property
  obtain ⟨K, hk⟩ := hu.isClosed.isCompact.elim_finite_subcover (fun i ↦ box c (s i))
    (fun i ↦ box_open c (hs i)) (fun x h ↦ mem_iUnion_of_mem ⟨x, h⟩ (hx ⟨x, h⟩))
  exact ⟨K, s, fun i ↦ ⟨hs i, hsub i⟩, fun _ h ↦ by
    simpa only [mem_iUnion, exists_prop] using hk h⟩

theorem union_mem {x : I → ℕ → Bool} (hs : s ∈ cubes X) (hq : q ∈ cubes X)
    (hx : x ∈ box c s) (hy : x ∈ box c q) : s ∪ q ∈ cubes X := by
  have hf := isFunction_of_isFunc ((c.pairs nat).isFunc_graph alphabet (uncurry x))
  have hsub : s ∪ q ⊆ point c x := fun _ h ↦ (ZFSet.mem_union.mp h).elim (hx ·) (hy ·)
  obtain ⟨hs, hss, hfs, hds⟩ := (mem_patterns (mem_univ _)).mp hs
  obtain ⟨hq, hsq, hfq, hdq⟩ := (mem_patterns (mem_univ _)).mp hq
  have hfin := isFiniteIn_union hs hq (isFiniteIn_of_isFunction_dom_finite hs hfs hds)
    (isFiniteIn_of_isFunction_dom_finite hq hfq hdq)
  exact (mem_patterns (mem_univ _)).mpr ⟨mem_univ _,
    fun _ h ↦ (ZFSet.mem_union.mp h).elim (hss ·) (hsq ·),
    ⟨fun _ h ↦ hf.1 _ (hsub h), fun _ _ _ h h' ↦ hf.2 _ _ _ (hsub h) (hsub h')⟩,
    isFiniteIn_of_finite (mem_univ _) (finite_dom hfin.finite)⟩

end Decode

end TopologyByExample.Forcing.FinalRows
