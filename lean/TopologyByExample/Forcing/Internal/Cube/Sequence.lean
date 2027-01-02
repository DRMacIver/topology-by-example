/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Compacta.Tail
import TopologyByExample.Forcing.FormulaMeta.InModel

/-!
# Sequences in a binary cube inside a transitive model

Represent a point by the set of coordinates where its bit is one. The whole sequence, the
infinite set of selected indices and the limit must all belong to the model. A limit is
determined by these first two parameters alone. Consequently, even if more points appear
in an extension, a limit of an old sequence along old indices is still an old point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.InternalCube

open TransitiveModel
open Internal (OnTail)

variable {M : Set ZFSet.{u}} [TransitiveZF M] {I x a y i : ZFSet.{u}}

/-- Coordinatewise convergence of the subsequence with set of indices `a`. -/
def Converges (I x a y : ZFSet.{u}) : Prop :=
  ∀ i ∈ I, OnTail a fun n ↦ i ∈ apply x n ↔ i ∈ y

/-- Sequential compactness of the binary cube on `I` in the model. -/
def SeqCompact (M : Set ZFSet.{u}) [TransitiveZF M] (I : ZFSet.{u}) : Prop :=
  ∀ x ∈ funsIn M ZFSet.omega (powersetIn M I),
    ∃ a ∈ powersetIn M ZFSet.omega, IsInfiniteSubOmega a ∧
      ∃ y ∈ powersetIn M I, Converges I x a y

/-- The coordinates where the selected bits are eventually one. -/
def limit (I x a : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun i ↦ OnTail a fun n ↦ i ∈ apply x n) I

theorem mem_limit : i ∈ limit I x a ↔ i ∈ I ∧ OnTail a (fun n ↦ i ∈ apply x n) :=
  ZFSet.mem_sep

/-- Separation constructs the whole candidate limit in the model. -/
theorem limit_mem (hI : I ∈ M) (hx : x ∈ M) (ha : a ∈ M) :
    limit I x a ∈ powersetIn M I := by
  refine (mem_powersetIn hI).mpr ⟨?_, ZFSet.sep_subset⟩
  unfold limit OnTail
  in_model

/-- Any limit in the cube is the set of eventually positive coordinates. -/
theorem Converges.eq_limit (h : Converges I x a y) (ha : IsInfiniteSubOmega a)
    (hy : y ⊆ I) : y = limit I x a := by
  apply ZFSet.ext
  intro i
  rw [mem_limit]
  constructor
  · intro hi
    obtain ⟨k, hk, he⟩ := h i (hy hi)
    exact ⟨hy hi, k, hk, fun n hn hkn ↦ (he n hn hkn).mpr hi⟩
  rintro ⟨hi, k, hk, hki⟩
  obtain ⟨l, hl, he⟩ := h i hi
  obtain ⟨m, hm, hmkl⟩ := omega_max hk hl
  obtain ⟨n, hn, hmn⟩ := ha.2 m hm
  obtain ⟨hkn, hln⟩ := hmkl n (ha.1 hn) hmn
  exact (he n hn hln).mp (hki n hn hkn)

/-- A limit in a larger cube along old indices already lies in the old cube. -/
theorem Converges.reflect (h : Converges I x a y) (hI : I ∈ M) (hx : x ∈ M)
    (ha : a ∈ M) (hai : IsInfiniteSubOmega a) (hy : y ⊆ I) : y ∈ powersetIn M I :=
  (h.eq_limit hai hy).symm ▸ limit_mem hI hx ha

end TopologyByExample.Forcing.InternalCube
