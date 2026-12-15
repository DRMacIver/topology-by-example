/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.StoneCechRemainder
public import Mathlib.SetTheory.Cardinal.Cofinality.Ordinal
public import Mathlib.SetTheory.Cardinal.Continuum
import TopologyByExample.Crosswalk.AssertDecl

/-!
# An independent matrix of clopen sets in the natural number remainder

For each length use all maps from binary strings of that length to themselves.
A pair of infinite strings selects those maps taking the first prefix to the
second. In a fixed row distinct columns have only finitely many codes in
common. Finitely many choices in distinct rows admit a common code at every
sufficiently large length.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open Set Cardinal Topology

namespace TopologyByExample.Cardinals.Standard

namespace Matrix

open Filter StoneCechRemainder

private abbrev Bits := ℕ → Bool
private abbrev Block (n : ℕ) := Fin n → Bool
private abbrev Code := Σ n : ℕ, Block n → Block n

private def initialBits (n : ℕ) (x : Bits) : Block n := fun i ↦ x i.val

private def code : Code → ℕ := (Countable.exists_injective_nat Code).choose

private theorem code_inj : Function.Injective code :=
  (Countable.exists_injective_nat Code).choose_spec

private def entry (x y : Bits) : Set ℕ :=
  code '' {p | p.2 (initialBits p.1 x) = initialBits p.1 y}

private theorem disjoint {x y z : Bits} (h : y ≠ z) :
    Disjoint (basicSet (entry x y)) (basicSet (entry x z)) := by
  obtain ⟨k, hk⟩ := Function.ne_iff.mp h
  apply disjoint_basic_of_finite_inter
  have hf : (⋃ n ∈ Iic k, range (fun f ↦ code ⟨n, f⟩)).Finite :=
    (finite_Iic k).biUnion fun n _ ↦ finite_range _
  apply hf.subset
  rintro _ ⟨⟨⟨n, f⟩, hn, rfl⟩, p, hp, he⟩
  obtain rfl := code_inj he
  have heq : initialBits n y = initialBits n z := Eq.trans (Eq.symm hn) hp
  have hnk : n ≤ k := le_of_not_gt fun hkn ↦ hk (congrFun heq ⟨k, hkn⟩)
  exact mem_iUnion₂.mpr ⟨n, hnk, f, rfl⟩

private theorem intersect {I : Type} (x y : I → Bits) (hx : Function.Injective x)
    (F : Finset I) : (⋂ i ∈ F, basicSet (entry (x i) (y i))).Nonempty := by
  classical
  have he : ∀ᶠ n in atTop, ∀ i j : F, initialBits n (x i) = initialBits n (x j) → i = j := by
    refine eventually_all.mpr fun i ↦ eventually_all.mpr fun j ↦ ?_
    by_cases h : i = j
    · exact Eventually.of_forall fun _ _ ↦ h
    obtain ⟨k, hk⟩ := Function.ne_iff.mp (hx.ne (Subtype.val_injective.ne h))
    exact (eventually_gt_atTop k).mono fun n hn hpre ↦
      (hk (congrFun hpre ⟨k, hn⟩)).elim
  obtain ⟨N, hN⟩ := eventually_atTop.mp he
  let f (k : ℕ) : Block (N + k) → Block (N + k) :=
    Function.extend (fun i : F ↦ initialBits (N + k) (x i))
      (fun i ↦ initialBits (N + k) (y i)) id
  let g := fun k ↦ code ⟨N + k, f k⟩
  have hg : Function.Injective g := fun _ _ h ↦
    Nat.add_left_cancel (congrArg Sigma.fst (code_inj h))
  obtain ⟨u, hu⟩ := basic_nonempty_of_infinite (infinite_range_of_injective hg)
  refine ⟨u, mem_iInter₂.mpr fun i hi ↦ ?_⟩
  apply Filter.mem_of_superset hu
  rintro _ ⟨k, rfl⟩
  refine ⟨⟨N + k, f k⟩, ?_, rfl⟩
  have h : Function.Injective (fun j : F ↦ initialBits (N + k) (x j)) :=
    fun a b ↦ hN _ (Nat.le_add_right _ _) a b
  exact h.extend_apply (fun i ↦ initialBits (N + k) (y i)) id ⟨i, hi⟩

/-- Each row consists of continuum many disjoint clopens. Every transversal
has a common point by compactness. -/
theorem exists_matrix {I : Type} (hi : #I = 𝔠) :
    ∃ U : I → I → Set StoneCechRemainder, (∀ i j, IsOpen (U i j)) ∧
      (∀ i, Pairwise (fun j k ↦ Disjoint (U i j) (U i k))) ∧
      ∀ f : I → I, ∃ x, ∀ i, x ∈ U i (f i) := by
  obtain ⟨e⟩ : Nonempty (I ≃ Bits) := Cardinal.eq.mp (by
    rw [hi, show Bits = (ℕ → Bool) from rfl, mk_arrow, lift_id, lift_id, mk_bool, mk_nat,
      two_power_aleph0])
  refine ⟨fun i j ↦ basicSet (entry (e i) (e j)), fun _ _ ↦ (isClopen_basicSet _).isOpen,
    fun _ _ _ h ↦ disjoint (e.injective.ne h), fun f ↦ ?_⟩
  obtain ⟨x, hx⟩ := CompactSpace.iInter_nonempty (fun i ↦
    (isClopen_basicSet (entry (e i) (e (f i)))).isClosed)
    (intersect e (e ∘ f) e.injective)
  exact ⟨x, mem_iInter.mp hx⟩

assert_standard_axioms exists_matrix

end Matrix

end TopologyByExample.Cardinals.Standard
