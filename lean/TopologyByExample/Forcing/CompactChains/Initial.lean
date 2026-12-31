/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactPoints.DescendStage
public import TopologyByExample.Forcing.PointChains.Coding

/-!
# Coded copies of the preparatory forcing

The preparatory order has many choices of largest element. A coding
can use any one of them. Its projection to the original order still
preserves and reflects the comparison and has the same range.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Cells

open TransitiveModel TreePoset FarRelationRows NamedOrder NoNewReals ProperIteration RowHitting

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R k z o : ZFSet.{u}}
variable {P Q : ForcingPoset V}

/-- A point list with a witness outside it, in the nontrivial case. -/
structure Initial (V : Set ZFSet.{u}) [TransitiveModel V] (R k z : ZFSet.{u}) : Prop where
  points : PointList V R k
  mem : z ∈ V
  ultra : IsUltra V (· ∈ z)
  away : ∀ ξ ∈ aleph1In V, ∃ A ∈ realsIn V, In k ξ A ∧
    ∃ a ∈ realsIn V, a ∈ z ∧ Far R A a
  noFree : NoFree V R

/-- The preparatory forcing. -/
abbrev Initial.poset (S : Initial V R k z) := descend S.points S.mem S.ultra

/-- Use a specified largest element in the coding. -/
@[expose] def withTop (P : ForcingPoset V) (ho : o ∈ P.P) (ht : ∀ p ∈ P.P, P.Le p o) :
    ForcingPoset V :=
  { P with one := o, one_mem := trans P.P_mem ho, one_mem_P := ho, le_one := ht }

/-- A coded copy of the preparatory forcing. -/
structure Preparation {V : Set ZFSet.{u}} [TransitiveModel V] (Q : ForcingPoset V) where
  /-- The far relation. -/
  R : ZFSet.{u}
  /-- The list of points indexed by the countable ordinals. -/
  k : ZFSet.{u}
  /-- An ultrafilter outside the list of points. -/
  z : ZFSet.{u}
  /-- The chosen largest element of the preparatory forcing. -/
  o : ZFSet.{u}
  start : Initial V R k z
  mem : o ∈ start.poset.P
  top : ∀ p ∈ start.poset.P, start.poset.Le p o
  /-- The coding of the preparatory forcing with the specified top. -/
  coding : Coding Q (withTop start.poset mem top)

theorem closed_of_copy {π : ZFSet.{u}} (c : IsCopy Q P π) (h : IsCountablyClosedIn V P) :
    IsCountablyClosedIn V Q := by
  rw [isCountablyClosedIn_iff_funsIn] at h ⊢
  intro f hf hd
  obtain ⟨hfv, hff⟩ := (mem_funsIn omega_mem Q.P_mem).mp hf
  let g := compFunc ZFSet.omega Q.P P.P f π
  have hg : ZFSet.IsFunc ZFSet.omega P.P g := isFunc_compFunc hff c.func
  have hm {n} (hn : n ∈ ZFSet.omega) := apply_mem_codomain hff hn
  have he {n} (hn : n ∈ ZFSet.omega) : apply g n = apply π (apply f n) :=
    apply_eq_of_mem (isFunction_of_isFunc hg) (pair_mem_compFunc.mpr
      ⟨hn, c.map_mem (hm hn), _, hm hn,
        pair_apply_mem (isFunction_of_isFunc hff) ((dom_eq_of_isFunc hff).symm ▸ hn),
        pair_apply_mem (isFunction_of_isFunc c.func) ((dom_eq_of_isFunc c.func).symm ▸ hm hn)⟩)
  have hd' (n) (hn : n ∈ ZFSet.omega) : P.Le (apply g (insert n n)) (apply g n) := by
    rw [he (ZFSet.omega_succ hn), he hn]
    exact (c.le_iff _ (hd n hn).mem_left _ (hm hn)).mp (hd n hn)
  have hgv : g ∈ V := compFunc_mem omega_mem Q.P_mem P.P_mem hfv c.mem
  obtain ⟨p, hp, hp'⟩ := h g ((mem_funsIn omega_mem P.P_mem).mpr ⟨hgv, hg⟩) hd'
  obtain ⟨q, hq, rfl⟩ := c.onto p hp
  exact ⟨q, hq, fun n hn ↦ (c.le_iff _ hq _ (hm hn)).mpr (he hn ▸ hp' n hn)⟩

namespace Preparation

variable (A : Preparation Q)

theorem copy : IsCopy Q A.start.poset A.coding.π :=
  ⟨A.coding.copy.mem, A.coding.copy.func, A.coding.copy.onto, A.coding.copy.le_iff⟩

include A in
theorem closed : IsCountablyClosedIn V Q :=
  closed_of_copy A.copy
    (descend_isCountablyClosed A.start.points A.start.mem A.start.ultra A.start.noFree)

include A in
theorem proper : IsPicIn V Q ∧ TotallyProper V Q :=
  A.coding.proper (descend_isPicIn A.start.points A.start.mem A.start.ultra A.start.noFree)
    (descend_totallyProper A.start.points A.start.mem A.start.ultra A.start.noFree)

end Preparation

end TopologyByExample.Forcing.CompactPoints.Cells
