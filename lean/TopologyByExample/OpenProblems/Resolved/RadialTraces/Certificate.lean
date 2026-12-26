/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.RadialTraces.Sentence
public import TopologyByExample.OpenProblems.Resolved.RadialTraces.Topology
public import TopologyByExample.Forcing.Bridge.Basic
public import TopologyByExample.Forcing.Bridge.MillerPrinciplesCoding
import TopologyByExample.Forcing.Bridge.SmallHittingBridge
import TopologyByExample.Forcing.Bridge.MillerPrinciplesBridge

/-!
# Consistency of the two-family trace principle

As in SmallHittingBridge, decode sections of arbitrary sets of ordered pairs,
here using the von Neumann ordinals below ω₁ for the first coordinate.
This certifies the combinatorial input to the argument of Dow (1997).

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

noncomputable section

namespace TopologyByExample.Forcing.Dow

open Set TransitiveModel UniverseCode Hechler Tower

private abbrev U := (univ : Set ZFSet.{0})
private abbrev O := aleph1In U

private def index : UniverseCode OmegaOne O where
  enc i := (aleph1InUnivOrderIso i).val
  inj := fun _ _ h ↦ aleph1InUnivOrderIso.injective (Subtype.ext h)
  mem_iff x := by
    constructor
    · intro hx
      obtain ⟨i, hi⟩ := aleph1InUnivOrderIso.surjective ⟨x, hx⟩
      exact ⟨i, congrArg Subtype.val hi⟩
    · rintro ⟨i, rfl⟩
      exact (aleph1InUnivOrderIso i).property

private theorem index_lt (i j : OmegaOne) : index.enc i ∈ index.enc j ↔ i < j :=
  aleph1InUnivOrderIso_mem_iff

private def family (B : ZFSet.{0}) (i : OmegaOne) : Set ℕ :=
  {k | ZFSet.pair (index.enc i) (nat.enc k) ∈ B}

private theorem onto : Function.Surjective family := by
  intro B
  let D := ZFSet.range fun p : {p : OmegaOne × ℕ // p.2 ∈ B p.1} ↦
    ZFSet.pair (index.enc p.val.1) (nat.enc p.val.2)
  refine ⟨D, ?_⟩
  ext i j
  unfold family D
  rw [mem_ofPred_eq, ZFSet.mem_range]
  refine ⟨?_, fun h ↦ ⟨⟨(i, j), h⟩, rfl⟩⟩
  rintro ⟨⟨⟨a, n⟩, h⟩, he⟩
  obtain ⟨ha, hn⟩ := ZFSet.pair_inj.mp he
  exact index.inj ha ▸ nat.inj hn ▸ h

private theorem traces_iff (B A : ZFSet.{0}) : Traces O B A ↔
    ∀ i j, i < j → (family B i \ family A j).Finite := by
  unfold Traces
  refine index.all_iff.trans (forall_congr' fun i ↦ index.all_iff.trans
    (forall_congr' fun j ↦ imp_congr (index_lt i j) ?_))
  exact (not_congr (unbounded_omega_iff _)).trans not_infinite

private theorem hits_iff (B : ZFSet.{0}) (i : OmegaOne) (C : Set ℕ) :
    Hits B (index.enc i) (· ∈ nat.subsetCode C) ↔ (C ∩ family B i).Infinite := by
  unfold Hits Often
  rw [unbounded_omega_iff, inter_comm]
  have he : {j | ZFSet.pair (index.enc i) (nat.enc j) ∈ B ∧ nat.enc j ∈ nat.subsetCode C} =
      family B i ∩ C := by
    ext j
    exact and_congr Iff.rfl nat.enc_mem
  rw [he]

private theorem often_iff (C : Set ℕ) : Often (· ∈ nat.subsetCode C) ↔ C.Infinite := by
  unfold Often
  rw [unbounded_omega_iff, show {j | nat.enc j ∈ nat.subsetCode C} = C from
    Set.ext fun _ ↦ nat.enc_mem]

/-- Faithfulness of the two-family principle in the ambient universe. -/
theorem faithful : PrincipleIn (univ : Set ZFSet.{0}) ↔ TopologyByExample.Dow.TracePrinciple := by
  have inf (B : ZFSet.{0}) : (∀ i ∈ O, Often fun j ↦ ZFSet.pair i j ∈ B) ↔
      ∀ i, (family B i).Infinite :=
    index.all_iff.trans (forall_congr' fun _ ↦ unbounded_omega_iff _)
  constructor
  · intro h B A hb ha
    obtain ⟨B, rfl⟩ := onto B
    obtain ⟨A, rfl⟩ := onto A
    obtain ⟨C, -, hs, hc, ht⟩ := h B (mem_univ _) A (mem_univ _) ((inf B).mpr hb)
      ((traces_iff B A).mpr ha)
    obtain ⟨C, rfl⟩ := (nat.pow.mem_iff _).mp (mem_powersetIn_univ.mpr hs)
    refine ⟨C, fun i ↦ (hits_iff B i C).mp (hc _ (index.mem i)), fun I hi ho ↦ ?_⟩
    obtain ⟨j, hj⟩ := index.ex_iff.mp (ht _ (mem_univ _) (MillerBridge.subset_iff.mpr hi)
      ((often_iff I).mpr ho))
    exact ⟨j, (hits_iff A j I).mp hj⟩
  intro h B _ A _ hb ha
  obtain ⟨C, hc, ht⟩ := h _ _ ((inf B).mp hb) ((traces_iff B A).mp ha)
  refine ⟨nat.subsetCode C, mem_univ _, mem_powersetIn_univ.mp (nat.pow.mem C),
    index.all_iff.mpr fun i ↦ (hits_iff B i C).mpr (hc i), fun I _ hi ho ↦ ?_⟩
  obtain ⟨I, rfl⟩ := (nat.pow.mem_iff _).mp
    (mem_powersetIn_univ.mpr (hi.trans (mem_powersetIn_univ.mp (nat.pow.mem C))))
  obtain ⟨j, hj⟩ := ht I (MillerBridge.subset_iff.mp hi) ((often_iff I).mp ho)
  exact ⟨_, index.mem j, (hits_iff A j I).mpr hj⟩

/-- The two-family principle used to exclude separable radial counterexamples
is consistent with ZFC. -/
def consistent : ConsistentWithZFC TopologyByExample.Dow.TracePrinciple := by
  let φ := Classical.choose sentence
  have h := Classical.choose_spec sentence
  refine ⟨φ, h.1, (h.2 U).trans faithful, ?_⟩
  obtain ⟨N, hn⟩ := model.{0}
  exact ⟨N, (h.2 N.carrier).mpr hn⟩

end TopologyByExample.Forcing.Dow
