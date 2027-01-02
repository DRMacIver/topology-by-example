/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.DecodeSurjection
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.DecodeFormula
import TopologyByExample.Forcing.Iteration.FiniteSupport.Transfer
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Principles.Sentences
import TopologyByExample.Forcing.FormulaMeta.Combinators
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Presenting the actual product by the order on ground codes

The interpreted pullback is ccc and decodes all conditions.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Decode

open Forcing Forcing.TransitiveModel Atoms

open Book

variable {V : Set ZFSet.{u}} [TransitiveModel V] {d L g T W R Y A : ZFSet.{u}}

theorem selector (hd : d ∈ V) (hl : L ∈ V) (hg : g ∈ V)
    (ht : T ∈ V) (hf : ZFSet.IsFunc L Y T) (hw : W ∈ V) :
    ∃ π ∈ V, ZFSet.IsFunc W (Factor.array hl ht hf).product.P π ∧
      ∀ x ∈ W, Value V d L g T x (apply π x) := by
  have hv : DefinablePred V fun ρ ↦ Value V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) :=
    Forcing.FormulaMeta.uniform_toDefinablePred uniform_value V
  have h : Definable2 V (Value V d L g T) :=
    ((((hv.spec hd).spec hl).spec hg).spec ht).of_iff fun _ _ ↦ Iff.rfl
  let Q := (Factor.array hl ht hf).product
  refine exists_selector_of_definable hw Q.P_mem h fun x _ ↦ ?_
  by_cases hu : ∃ p ∈ V, Valid V d L g T x p
  · obtain ⟨p, _, hp⟩ := hu
    exact ⟨p, (Factor.legal_iff hl ht hf).1 hp.2, Or.inl hp⟩
  exact ⟨∅, Q.one_mem_P, Or.inr ⟨rfl, hu⟩⟩

theorem pull_iff (ho : ZFSet.IsOrdinal d) (hl : L ∈ V)
    (ht : T ∈ V) (hf : ZFSet.IsFunc L Y T) {π : ZFSet.{u}} (hπ : ZFSet.IsFunc W
      (Factor.array hl ht hf).product.P π)
    (hv : ∀ x ∈ W, Value V d L g T x (apply π x)) :
    Pull V d L g T W R ↔ ∀ x ∈ W, ∀ y ∈ W, ZFSet.pair x y ∈ R ↔
      (Factor.array hl ht hf).product.Le (apply π x) (apply π y) := by
  have hm {x : ZFSet.{u}} (h : x ∈ W) :=
    trans (Factor.array hl ht hf).product.P_mem (apply_mem_codomain hπ h)
  unfold Pull
  refine forall₂_congr fun x hx ↦ forall₂_congr fun y hy ↦ iff_congr Iff.rfl ?_
  constructor
  · rintro ⟨p, hp, q, hq, hx', hy', h⟩
    rw [Value.unique ho hp (hm hx) hx' (hv x hx), Value.unique ho hq (hm hy) hy' (hv y hy)] at h
    exact (Factor.entry_iff hl ht hf).1 h
  intro h
  exact ⟨_, hm hx, _, hm hy, hv x hx, hv y hy, (Factor.entry_iff hl ht hf).2 h⟩

theorem exists_pull (hd : d ∈ V) (ho : ZFSet.IsOrdinal d) (hl : L ∈ V)
    (hg : g ∈ V) (ht : T ∈ V) (hf : ZFSet.IsFunc L Y T) (hw : W ∈ V) :
    ∃ R ∈ V, R ⊆ ZFSet.prod W W ∧ Pull V d L g T W R := by
  obtain ⟨π, hπ, hπf, h⟩ := selector hd hl hg ht hf hw
  refine ⟨_, pullback_le_mem (Factor.array hl ht hf).product hw hπ, ?_,
    (pull_iff ho hl ht hf hπf h).2 fun x hx y hy ↦ ?_⟩
  · intro p hp
    obtain ⟨x, hx, y, hy, rfl, _⟩ := ZFSet.mem_pairSep.1 hp
    exact ZFSet.pair_mem_prod.2 ⟨hx, hy⟩
  exact pair_mem_pairSep.trans (and_iff_right hx |>.trans (and_iff_right hy))

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}

/-- The named relation on codes gives the actual product at every
generic filter over a ccc prefix. -/
theorem presentation (hA : A ∈ M.carrier) (hp : P.P ⊆ Syntax.W M.carrier A)
    (hc : HasCCC M.carrier P) (hG : IsGeneric P G)
    (hl : ∀ i ∈ L, label (aleph1In M.carrier) i ∈ A)
    (hL : L ∈ (M.extend P hG).carrier)
    (hT : T ∈ (M.extend P hG).carrier) (hf : ZFSet.IsFunc L Y T)
    (hs : ∀ i ∈ L, Small (M.extend P hG).carrier (apply T i))
    (h : Pull (M.extend P hG).carrier (aleph1In M.carrier) L (genericSet P G) T
      (Syntax.W M.carrier A) R) :
    ∃ B : Presentation (M.extend P hG).carrier (Syntax.W M.carrier A) R,
      B.Q = (Factor.array hL hT hf).product ∧ ∀ x ∈ Syntax.W M.carrier A,
        Value (M.extend P hG).carrier (aleph1In M.carrier) L (genericSet P G) T x
          (apply B.π x) := by
  let V := (M.extend P hG).carrier
  let Q := (Factor.array hL hT hf).product
  have hm : M.carrier ⊆ V := subset_genericExtension _ hG.one_mem
  obtain ⟨π, hπ, hπf, hv⟩ := selector (hm aleph1In_mem) hL
    (genericSet_mem_genericExtension _ hG.toIsFilter) hT hf (hm (Syntax.W_mem hA))
  have hu {x : ZFSet.{u}} (hx : x ∈ Syntax.W M.carrier A) :=
    trans Q.P_mem (apply_mem_codomain hπf hx)
  have h0 := Syntax.ordinal_mem hA (omega_subset_aleph1In ZFSet.omega_zero)
  refine ⟨⟨Q, π, hπ, hπf,
    Value.unique isOrdinal_aleph1In (hu h0) (empty_mem V) (hv ∅ h0) Value.empty, ?_,
    (pull_iff isOrdinal_aleph1In hL hT hf hπf hv).1 h, Factor.array_ccc hL hT hf⟩, rfl, hv⟩
  intro p hpm
  obtain ⟨x, hx, h⟩ := exists_valid hA hp hc hG hl hT hs ((Factor.legal_iff hL hT hf).2 hpm)
  exact ⟨x, hx, Value.unique isOrdinal_aleph1In (hu hx) (trans Q.P_mem hpm) (hv x hx) (.inl h)⟩

assert_standard_axioms presentation

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Decode
