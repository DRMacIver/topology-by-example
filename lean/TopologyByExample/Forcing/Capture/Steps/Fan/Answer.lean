/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Fan.Pure
public import TopologyByExample.Forcing.PartitionForcing.Table

/-!
# Values of a finite table at a stem

An ordinary table of dense decisions determines a unique pure answer at each node
above the stem, separately for each coordinate. At each node and coordinate a large set
of immediate successors has the same answer.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFan

open TransitiveModel PartitionForcing
open CreatureQSet (lab)

namespace System

variable {V : Set ZFSet.{u}} [TransitiveModel V] {s t T X D B n x y : ZFSet.{u}}
  (F : System V)

/-- A table of decisions below `T` with finite possible values in each section of `B`. -/
structure FiniteTable (s T X D B : ZFSet.{u}) : Prop where
  mem : T ∈ F.poset.P
  stem : F.Stem T s
  table : Table F.poset T X D
  letters : B ∈ V
  sub : B ⊆ ZFSet.prod ZFSet.omega X
  finite : ∀ j, (slice B j).Finite
  values : ∀ S n x, ZFSet.pair S (ZFSet.pair n x) ∈ D → ZFSet.pair n x ∈ B

/-- A pure decision of the value of the table at one coordinate. -/
def Answer (D T t n x : ZFSet.{u}) : Prop :=
  F.Pure (fun S y ↦ ZFSet.pair S (ZFSet.pair n y) ∈ D) T t x

/-- The pure answers for an internal table are definable. -/
theorem definable_answer (hd : D ∈ V) (ht : T ∈ V) : Definable3 V (F.Answer D T) := by
  have hp := F.poset.P_mem
  unfold Answer Pure Often
  zfdef [F.definable_stem, definable_le F.poset]

variable {F}

/-- Every ordinary decision gives a pure answer at its stem. -/
theorem answer_of_entry {P S : ZFSet.{u}} (hd : Table F.poset P X D)
    (hle : F.poset.Le S T) (ht : F.Stem S t) (h : ZFSet.pair S (ZFSet.pair n x) ∈ D) :
    F.Answer D T t n x :=
  ⟨_, hle.mem_left, hle, ht, fun U hu hus ↦ ⟨U, hu, .refl hu, hd.down _ _ _ _ h hus⟩⟩

/-- Two pure answers with the same stem agree. -/
theorem Answer.unique (hx : F.Answer D T t n x) {P : ZFSet.{u}} (hd : Table F.poset P X D)
    (hy : F.Answer D T t n y) : x = y := by
  obtain ⟨S, hS, -, hs, h₁⟩ := hx
  obtain ⟨U, hU, -, hu, h₂⟩ := hy
  obtain ⟨A, ha, has, hau⟩ := hs.compat hS hu hU
  obtain ⟨C, hc, hca, h₁⟩ := h₁ A ha has
  obtain ⟨E, -, hec, h₂⟩ := h₂ C hc (hca.trans hau)
  exact hd.uniq _ _ _ _ (hd.down _ _ _ _ h₁ hec) h₂

/-- A pure answer persists at a large set of children. -/
theorem Answer.large (hx : F.Answer D T t n x) :
    ∃ A ∈ F.fan t, ∀ k ∈ A, snoc t k ∈ T ∧ F.Answer D T (snoc t k) n x := by
  obtain ⟨S, hS, hst, hs, h⟩ := hx
  refine ⟨lab S t, hs.2.2 _ hs.1 (fun _ h ↦ h), fun k hk ↦ ?_⟩
  have htk := (ZFSet.mem_sep.mp hk).2
  obtain ⟨hle, ht⟩ := hs.cone hS htk (subset_snoc _ _)
  exact ⟨(F.le_iff.mp hst).2.2 htk, _, hle.mem_left, hle.trans hst, ht,
    fun P hp hpc ↦ h _ hp (hpc.trans hle)⟩

namespace FiniteTable

variable (H : F.FiniteTable s T X D B)
include H

/-- At every node above the stem there is a pure answer in the relevant finite alphabet. -/
theorem exists_answer (ht : t ∈ T) (hst : s ⊆ t) (hn : n ∈ ZFSet.omega) :
    ∃ x ∈ X, ZFSet.pair n x ∈ B ∧ F.Answer D T t n x := by
  have hd := H.table
  have hdv := hd.mem
  have hnv := trans (omega_mem (M := V)) hn
  let A := ZFSet.sep (fun x ↦ ZFSet.pair n x ∈ B) X
  have ha : A ∈ V := slice_sep_mem H.letters hd.set hnv
  have hf : A.toSet.Finite := by
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hn
    exact (H.finite j).subset fun _ h ↦ (ZFSet.mem_sep.mp h).2
  obtain ⟨hle, hc⟩ := H.stem.cone H.mem ht hst
  have hr : Definable2 V fun S x ↦ ZFSet.pair S (ZFSet.pair n x) ∈ D := by zfdef
  obtain ⟨x, hx, S, hS, hs, hst', ho⟩ := pure_finite_of_down hle.mem_left hc hr ha hf
    (fun _ _ _ h e ↦ hd.down _ _ _ _ h e) fun U hu ↦ by
      obtain ⟨Q, hq, x, hx⟩ := hd.dense n hn U (hu.trans hle)
      exact ⟨_, hq, x, ZFSet.mem_sep.mpr ⟨(hd.sub _ _ _ hx).2.2, H.values _ _ _ hx⟩, hx⟩
  obtain ⟨hx, hnx⟩ := ZFSet.mem_sep.mp hx
  exact ⟨x, hx, hnx, S, hS, hs.trans hle, hst', ho⟩

/-- If the answers at every stem of a stronger tree are listed, the table hits the list. -/
theorem hit {S L : ZFSet.{u}} (hle : F.poset.Le S T) (hn : n ∈ ZFSet.omega)
    (h : ∀ t ∈ S, s ⊆ t → ∀ x ∈ X, F.Answer D T t n x → ZFSet.pair n x ∈ L) :
    Hit F.poset D S L n := by
  intro U hu
  obtain ⟨P, hp, x, hx⟩ := H.table.dense _ hn _ (hu.trans hle)
  obtain ⟨t, ht⟩ := (F.mem_poset.mp hp.mem_left).2
  have hpt := hp.trans (hu.trans hle)
  exact ⟨_, hp, x, hx, h t ((F.le_iff.mp (hp.trans hu)).2.2 ht.1)
    (ht.mono hpt H.stem) x (H.table.sub _ _ _ hx).2.2 (answer_of_entry H.table hpt ht hx)⟩

end FiniteTable

end System

end TopologyByExample.Forcing.CaptureFan
