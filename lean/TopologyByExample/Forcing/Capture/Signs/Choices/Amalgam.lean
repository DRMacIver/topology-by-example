/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Choices.Extensions
public import TopologyByExample.Forcing.Capture.Signs.Choices.Summaries
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Solving a group of dense requirements by successive extensions

Group the parameters by a common pair of slaloms. Starting at
approximation number `n`, the second slalom allows at most `n+1`
different finite tables. Apply them one by one. Every intermediate
question lies in the domain of every table of the group, by the
bound from the first slalom.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S B : ZFSet.{u}}

namespace Origin

open CaptureVertices CaptureFrame

variable {L A D T P K q p F e i j t : ZFSet.{u}}

variable {G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

variable {y U W M : ZFSet.{u}}

/-- A requirement has already been met by a partial approximation. -/
def Hit (P A t q : ZFSet.{u}) := ∃ r ∈ P, r ⊆ q ∧ row A t r

theorem Hit.mono (h : Hit P A t p) (hs : p ⊆ q) : Hit P A t q := by
  obtain ⟨r, hr, hrp, hh⟩ := h
  exact ⟨r, hr, fun _ hx ↦ hs (hrp hx), hh⟩

/-- Every approximation can be extended to meet the requirements for
a whole group of parameters. -/
def Solvable (P A C : ZFSet.{u}) :=
  ∀ p ∈ P, ∃ q ∈ P, p ⊆ q ∧ ∀ t ∈ C, Hit P A t q

/-- A group of parameters using a common pair of slaloms. -/
def group (S F T L M : ZFSet.{u}) :=
  ZFSet.sep (fun t ↦ apply F t ⊆ L ∧ apply T t ⊆ M) S

omit [TransitiveModel V] in
theorem amalgamate (h : Responses V S ZFSet.omega F K G)
    (hu : Summaries V S W D F T U) (hd : Contours V L D)
    (he : Numbering B P e) (ha : Answers S A e G)
    (n : ℕ) (s : Finset ZFSet.{u}) (hs : s.card ≤ n + 1) :
    ∃ i ∈ room D (n + s.card), apply e (zfNat n) ⊆ apply e i ∧
      ∀ t ∈ group S F T L M, apply (apply T t) (zfNat n) ∈ s → Hit P A t (apply e i) := by
  classical
  induction s using Finset.induction_on with
  | empty =>
    exact ⟨_, hd.start n, fun _ hx ↦ hx, fun _ _ ht ↦ (Finset.notMem_empty _ ht).elim⟩
  | @insert y s hy ih =>
    rw [Finset.card_insert_of_notMem hy] at hs ⊢
    obtain ⟨i, hi, hip, hh⟩ := ih (by omega)
    by_cases hex : ∃ t ∈ group S F T L M, apply (apply T t) (zfNat n) = y
    · obtain ⟨t, ht, rfl⟩ := hex
      obtain ⟨ht, hl, -⟩ := ZFSet.mem_sep.mp ht
      let j := apply (apply F t) i
      have hi' := hd.nat hi
      have hj : j ∈ ZFSet.omega := apply_mem_codomain (h.func ht) hi'
      have hl' : row L i j := hl (pair_apply_mem_of_isFunc (h.func ht) hi')
      have hij := (ha _ ht _ hi' _ hj (h.reply ht hi')).1
      refine ⟨j, ?_, fun _ hx ↦ hij (hip hx), fun z hz hz' ↦ ?_⟩
      · rw [← Nat.add_assoc]
        exact hd.step _ _ hi _ hj hl'
      rcases Finset.mem_insert.mp hz' with hz' | hz'
      · have hz := (ZFSet.mem_sep.mp hz).1
        have hi'' : i ∈ span D n := hd.mono (by omega : n + s.card ≤ n + (n + 1)) hi
        have hj' := (hu.exact hz n _ hi'' _ hj).mp
          (hz'.symm ▸ (hu.exact ht n _ hi'' _ hj).mpr rfl)
        refine ⟨_, apply_mem_codomain he.onto.1 hj, fun _ hx ↦ hx, ?_⟩
        exact (ha _ hz _ hi' _ hj (hj'.symm ▸ h.reply hz hi')).2
      exact (hh _ hz hz').mono hij
    refine ⟨_, hd.mono (by omega : n + s.card ≤ n + (s.card + 1)) hi, hip,
      fun t ht ht' ↦ hh t ht ?_⟩
    exact (Finset.mem_insert.mp ht').resolve_left fun he ↦ hex ⟨_, ht, he⟩

omit [TransitiveModel V] in
theorem group_solvable (h : Responses V S ZFSet.omega F K G)
    (hu : Summaries V S W D F T U) (hd : Contours V L D)
    (he : Numbering B P e) (ha : Answers S A e G) (hm : M ∈ U) :
    Solvable P A (group S F T L M) := by
  classical
  intro p hp
  obtain ⟨i, hi, hip⟩ := he.onto.2 _ hp
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hi
  have hf := finite_slice (hu.slim hm) n
  have hs : hf.toFinset.card ≤ n + 1 := by
    refine Nat.cast_le (α := ℕ∞) |>.mp ?_
    rw [← Set.encard_coe_eq_coe_finsetCard, hf.coe_toFinset]
    exact (hu.slim hm).bound n
  obtain ⟨j, hj, hsub, hh⟩ := amalgamate (M := M) h hu hd he ha n hf.toFinset hs
  rw [apply_eq_of_mem (isFunction_of_isFunc he.onto.1) hip] at hsub
  refine ⟨_, apply_mem_codomain he.onto.1 (hd.nat hj), hsub, fun t ht ↦ hh _ ht ?_⟩
  obtain ⟨ht, -, hm⟩ := ZFSet.mem_sep.mp ht
  exact hf.mem_toFinset.mpr (hm (pair_apply_mem_of_isFunc (hu.func ht) hi))

end Origin

end TopologyByExample.Forcing.CaptureSmall
