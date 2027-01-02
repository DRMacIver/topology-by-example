/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaArity.UniformBatch
public import TopologyByExample.Theorems.AlphaArity.UniformTasks

/-!
# The recursion for all smaller products

Install a batch of supports whenever a feasible selection is requested.
At a maximality task install the row-finite set itself if it still meets
all earlier supports finitely. The regularity of the continuum keeps the
number of earlier supports small at every stage.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Cardinal

namespace TopologyByExample.Alpha.Arity.Uniform

open Crossed CardinalCharacteristics SetTheory

private abbrev Small := {B : Set Record // #B < 𝔠}

private def Works (M : Set Record) (B : Small) (t : Task) :=
  Batch M B.val ∧
  match t with
  | .inl P => RowFinite P → (∀ r ∈ M, (r.support ∩ P).Finite) → ∃ r ∈ B.val, r.support = P
  | .inr (A, t, a) => Possible M A.val → Selects (extensions M B.val) A.val t a

private theorem empty (M : Set Record) : Batch M ∅ :=
  ⟨mk_le_aleph0.trans_lt aleph0_lt_continuum, fun _ h ↦ h.elim,
    fun _ h ↦ h.elim, fun _ _ _ h ↦ h.elim⟩

private theorem step (hp : pseudoIntersectionNumber = 𝔠)
    (M : Set Record) (hm : #M < 𝔠) (t : Task) : ∃ B, Works M B t := by
  rcases t with P | ⟨A, t, a⟩
  · by_cases h : RowFinite P ∧ ∀ r ∈ M, (r.support ∩ P).Finite
    · let r : Record := ⟨P, ∅, 0⟩
      have hb : Batch M {r} := by
        refine ⟨mk_le_aleph0.trans_lt aleph0_lt_continuum, ?_, ?_, ?_⟩
        · rintro _ (rfl : _ = r) _ (rfl : _ = r)
          rfl
        · rintro _ (rfl : _ = r)
          exact h.1
        rintro s hs _ (rfl : _ = r)
        exact h.2 s hs
      exact ⟨⟨_, hb.small⟩, hb, fun _ _ ↦ ⟨r, rfl, rfl⟩⟩
    exact ⟨⟨_, (empty M).small⟩, empty M, fun hr ho ↦ (h ⟨hr, ho⟩).elim⟩
  by_cases h : Possible M A.val
  · obtain ⟨B, hb, ht⟩ := choose_batch (hm.trans_eq hp.symm)
      (A.property.trans_eq hp.symm) h t a
    exact ⟨⟨_, hb.small⟩, hb, fun _ ↦ ht⟩
  exact ⟨⟨_, (empty M).small⟩, empty M, fun he ↦ (h he).elim⟩

private def past (i : Level) (S : Iio i → Small) := ⋃ j, (S j).val

private theorem small (h : MartinsAxiomSigmaCentredFull) (i : Level) (S : Iio i → Small) :
    #(past i S) < 𝔠 :=
  (card_iUnion_lt_iff_forall_of_isRegular
    (isRegular_continuum_of_maSigmaCentred h) (fewer i)).mpr fun j ↦ (S j).property

private def stage (h : MartinsAxiomSigmaCentredFull) (e : Level → Task) :
    Level → Small :=
  wellFounded_lt.fix fun i old ↦
    let S (j : Iio i) := old j.val j.property
    (step (pseudoIntersectionNumber_eq_continuum_of_maSigmaCentred h)
      _ (small h i S) (e i)).choose

private theorem spec (h : MartinsAxiomSigmaCentredFull) (e : Level → Task)
    (i : Level) : Works (past i fun j ↦ stage h e j.val) (stage h e i) (e i) := by
  conv => arg 2; rw [stage, WellFounded.fix_eq]
  exact (step (pseudoIntersectionNumber_eq_continuum_of_maSigmaCentred h) _
    (small h i fun j ↦ stage h e j.val) (e i)).choose_spec

private theorem included (S : Level → Small) (i : Level) :
    past i (fun j ↦ S j.val) ⊆ ⋃ j, (S j).val :=
  iUnion_subset fun j ↦ subset_iUnion (fun k ↦ (S k).val) j.val

private theorem persists (S : Level → Small)
    (hb : ∀ i, Batch (past i fun j ↦ S j.val) (S i).val) (i : Level) :
    (⋃ j, (S j).val) ⊆ extensions (past i fun j ↦ S j.val) (S i).val := by
  intro r hr
  obtain ⟨j, hj⟩ := mem_iUnion.mp hr
  rcases lt_trichotomy j i with hji | rfl | hij
  · exact .inl (.inl (mem_iUnion.mpr ⟨⟨_, hji⟩, hj⟩))
  · exact .inl (.inr hj)
  refine .inr ⟨(hb j).rows r hj, fun s hs ↦ (hb j).ad s ?_ r hj⟩
  rcases hs with hs | hs
  · obtain ⟨k, hk⟩ := mem_iUnion.mp hs
    exact mem_iUnion.mpr ⟨⟨k.val, k.property.trans hij⟩, hk⟩
  exact mem_iUnion.mpr ⟨⟨i, hij⟩, hs⟩

/-- One family of supports works for all rules at once. -/
theorem exists_complete (h : MartinsAxiomSigmaCentredFull) :
    ∃ M, Complete M := by
  obtain ⟨e, he⟩ := enumeration h
  let S := stage h e
  have hb (i) := (spec h e i).1
  refine ⟨⋃ i, (S i).val, fun r hr ↦ ?_, ?_, ?_, ?_⟩
  · obtain ⟨i, hi⟩ := mem_iUnion.mp hr
    exact (hb i).rows _ hi
  · intro r hr s hs hne
    obtain ⟨i, hi⟩ := mem_iUnion.mp hr
    obtain ⟨j, hj⟩ := mem_iUnion.mp hs
    rcases lt_trichotomy i j with he | rfl | he
    · exact (hb j).ad r (mem_iUnion.mpr ⟨⟨i, he⟩, hi⟩) s hj
    · exact (hne ((hb i).same r hi s hj)).elim
    rw [inter_comm]
    exact (hb i).ad s (mem_iUnion.mpr ⟨⟨j, he⟩, hj⟩) r hi
  · intro P hp ho
    obtain ⟨i, hi⟩ := he (.inl P)
    have ht := (spec h e i).2
    rw [hi] at ht
    obtain ⟨r, hr, heq⟩ := ht hp fun r hr ↦ ho r (included S i hr)
    have hf := ho r (mem_iUnion.mpr ⟨i, hr⟩)
    rwa [heq, inter_self] at hf
  intro A ha hs t a
  obtain ⟨i, hi⟩ := he (.inr (⟨A, ha⟩, t, a))
  have ht := (spec h e i).2
  rw [hi] at ht
  exact (ht (hs.restrict (included S i))).restrict (persists S hb i)

end TopologyByExample.Alpha.Arity.Uniform
