/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public meta import Lean.Elab.Tactic.Basic
public meta import Lean.Meta.Tactic.Apply
public import TopologyByExample.Forcing.Model.Functions
public import TopologyByExample.Forcing.Model.Naturals
public import TopologyByExample.Forcing.Poset.Basic

/-!
# Definability of composite terms

A term is definable over a transitive model when its value lies in the model and its graph is
definable. Substituting definable terms into definable predicates gives definable predicates,
and the tactic `zfdef` uses this to derive definability from the shape of a formula.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
The extension for hints with coded arguments was added by Codex (OpenAI's AI model)
working under the direction of Vinicius de Oliveira Rodrigues.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing

variable {V : Set ZFSet.{u}}

/-- A term with values in `V` and a definable graph. -/
structure DefTerm (V : Set ZFSet.{u}) (t : (ℕ → ZFSet.{u}) → ZFSet.{u}) : Prop where
  mem : ∀ ρ, (∀ i, ρ i ∈ V) → t ρ ∈ V
  graph : DefinablePred V (fun ρ ↦ ρ 0 = t (fun n ↦ ρ (n + 1)))

namespace DefinablePred

/-- Quantifying a definable predicate existentially over the model gives a definable predicate. -/
theorem ex' {P : ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (hP : DefinablePred V (fun ρ ↦ P (ρ 0) (fun n ↦ ρ (n + 1)))) :
    DefinablePred V (fun ρ ↦ ∃ x ∈ V, P x ρ) :=
  (ex hP).of_iff fun _ _ ↦ Iff.rfl

/-- Quantifying a definable predicate universally over the model gives a definable predicate. -/
theorem all' {P : ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}
    (hP : DefinablePred V (fun ρ ↦ P (ρ 0) (fun n ↦ ρ (n + 1)))) :
    DefinablePred V (fun ρ ↦ ∀ x ∈ V, P x ρ) :=
  (all hP).of_iff fun _ _ ↦ Iff.rfl

end DefinablePred

section App

variable {t s r q : (ℕ → ZFSet.{u}) → ZFSet.{u}}

/-- A definable set can be applied to a definable term. -/
theorem Definable1.app {P : ZFSet.{u} → Prop} (hP : Definable1 V P) (ht : DefTerm V t) :
    DefinablePred V (fun ρ ↦ P (t ρ)) := by
  have h : DefinablePred V (fun ρ ↦ ∃ x ∈ V, x = t ρ ∧ P x) :=
    DefinablePred.ex' (ht.graph.and hP)
  exact h.of_iff fun ρ hρ ↦ ⟨fun ⟨_, _, h, hx⟩ ↦ h ▸ hx, fun h ↦ ⟨_, ht.mem ρ hρ, rfl, h⟩⟩

/-- A definable term stays definable when a new first variable is added. -/
theorem DefTerm.shift (ht : DefTerm V t) : DefTerm V (fun ρ ↦ t (fun n ↦ ρ (n + 1))) :=
  ⟨fun _ hρ ↦ ht.mem _ fun i ↦ hρ (i + 1),
    (ht.graph.reindex (fun | 0 => 0 | n + 1 => n + 2)).of_iff fun _ _ ↦ Iff.rfl⟩

/-- A definable term stays definable when `k` new variables are added in front. -/
theorem DefTerm.lift (ht : DefTerm V t) (k : ℕ) : DefTerm V (fun ρ ↦ t (fun n ↦ ρ (n + k))) :=
  ⟨fun _ hρ ↦ ht.mem _ fun i ↦ hρ (i + k),
    (ht.graph.reindex (fun | 0 => 0 | n + 1 => n + k + 1)).of_iff fun _ _ ↦ Iff.rfl⟩

/-- A definable term stays definable when its variables are renamed. -/
theorem DefTerm.reindex (ht : DefTerm V t) (f : ℕ → ℕ) : DefTerm V (fun ρ ↦ t (fun n ↦ ρ (f n))) :=
  ⟨fun _ hρ ↦ ht.mem _ fun i ↦ hρ (f i),
    (ht.graph.reindex (fun | 0 => 0 | n + 1 => f n + 1)).of_iff fun _ _ ↦ Iff.rfl⟩

/-- A definable binary relation can be applied to definable terms. -/
theorem Definable2.app {P : ZFSet.{u} → ZFSet.{u} → Prop} (hP : Definable2 V P)
    (ht : DefTerm V t) (hs : DefTerm V s) : DefinablePred V (fun ρ ↦ P (t ρ) (s ρ)) := by
  have h₁ : DefinablePred V (fun ρ ↦ ∃ y ∈ V, y = s (fun n ↦ ρ (n + 1)) ∧ P (ρ 0) y) :=
    DefinablePred.ex' (hs.shift.graph.and
      ((hP.reindex (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl))
  have h : DefinablePred V (fun ρ ↦ ∃ x ∈ V, x = t ρ ∧ ∃ y ∈ V, y = s ρ ∧ P x y) :=
    DefinablePred.ex' (ht.graph.and h₁)
  exact h.of_iff fun ρ hρ ↦ ⟨fun ⟨_, _, h, _, _, h', hx⟩ ↦ h ▸ h' ▸ hx,
    fun h ↦ ⟨_, ht.mem ρ hρ, rfl, _, hs.mem ρ hρ, rfl, h⟩⟩

/-- A definable ternary relation can be applied to definable terms. -/
theorem Definable3.app {P : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hP : Definable3 V P)
    (ht : DefTerm V t) (hs : DefTerm V s) (hr : DefTerm V r) :
    DefinablePred V (fun ρ ↦ P (t ρ) (s ρ) (r ρ)) := by
  have h₂ : DefinablePred V (fun ρ ↦ ∃ z ∈ V, z = r (fun n ↦ ρ (n + 2)) ∧ P (ρ 1) (ρ 0) z) :=
    DefinablePred.ex' (hr.shift.shift.graph.and
      ((hP.reindex (fun | 0 => 2 | 1 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl))
  have h₁ : DefinablePred V (fun ρ ↦ ∃ y ∈ V, y = s (fun n ↦ ρ (n + 1)) ∧
      ∃ z ∈ V, z = r (fun n ↦ ρ (n + 1)) ∧ P (ρ 0) y z) :=
    DefinablePred.ex' (hs.shift.graph.and h₂)
  have h : DefinablePred V (fun ρ ↦ ∃ x ∈ V, x = t ρ ∧ ∃ y ∈ V, y = s ρ ∧
      ∃ z ∈ V, z = r ρ ∧ P x y z) :=
    DefinablePred.ex' (ht.graph.and h₁)
  exact h.of_iff fun ρ hρ ↦ ⟨fun ⟨_, _, h, _, _, h', _, _, h'', hx⟩ ↦ h ▸ h' ▸ h'' ▸ hx,
    fun h ↦ ⟨_, ht.mem ρ hρ, rfl, _, hs.mem ρ hρ, rfl, _, hr.mem ρ hρ, rfl, h⟩⟩

end App

section Terms

variable [TransitiveZF V] {t s r : (ℕ → ZFSet.{u}) → ZFSet.{u}}

/-- Variables are definable terms. -/
theorem DefTerm.var (i : ℕ) : DefTerm V (fun ρ ↦ ρ i) :=
  ⟨fun _ h ↦ h i, (DefinablePred.eq TransitiveModel.nonempty 0 (i + 1)).of_iff
    fun _ _ ↦ Iff.rfl⟩

omit [TransitiveZF V] in
/-- Members of the model are definable terms. -/
theorem DefTerm.const {c : ZFSet.{u}} (hc : c ∈ V) : DefTerm V (fun _ ↦ c) :=
  ⟨fun _ _ ↦ hc, DefinablePred.eq_const hc 0⟩

/-- A natural number is a definable term. -/
theorem DefTerm.zfNat (n : ℕ) : DefTerm V fun _ ↦ Forcing.zfNat.{u} n :=
  .const (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega n))

/-- A definable function of one variable can be applied to a definable term. -/
theorem DefTerm.app1 {F : ZFSet.{u} → ZFSet.{u}} (hF : Definable2 V fun y x ↦ y = F x)
    (hm : ∀ x ∈ V, F x ∈ V) (ht : DefTerm V t) : DefTerm V (fun ρ ↦ F (t ρ)) :=
  ⟨fun ρ hρ ↦ hm _ (ht.mem ρ hρ), hF.app (.var 0) ht.shift⟩

/-- A definable function of two variables can be applied to definable terms. -/
theorem DefTerm.app2 {F : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}}
    (hF : Definable3 V fun y a b ↦ y = F a b)
    (hm : ∀ a ∈ V, ∀ b ∈ V, F a b ∈ V) (ht : DefTerm V t) (hs : DefTerm V s) :
    DefTerm V (fun ρ ↦ F (t ρ) (s ρ)) :=
  ⟨fun ρ hρ ↦ hm _ (ht.mem ρ hρ) _ (hs.mem ρ hρ), hF.app (.var 0) ht.shift hs.shift⟩

/-- Ordered pairs of definable terms are definable terms. -/
theorem DefTerm.pair (ht : DefTerm V t) (hs : DefTerm V s) :
    DefTerm V (fun ρ ↦ ZFSet.pair (t ρ) (s ρ)) :=
  .app2 ((Delta0Pred.isPair TransitiveModel.trans TransitiveModel.nonempty 1 2 0).toDefinable)
    (fun _ ha _ hb ↦ TransitiveModel.pair_mem ha hb) ht hs

/-- The successor of a definable term is a definable term. -/
theorem DefTerm.succ (ht : DefTerm V t) : DefTerm V (fun ρ ↦ insert (t ρ) (t ρ)) :=
  .app1 (F := fun a ↦ insert a a)
    ((Delta0Pred.isSucc TransitiveModel.trans TransitiveModel.nonempty 1 0).toDefinable)
    (fun _ ha ↦ TransitiveModel.insert_mem ha ha) ht

/-- The domain of a definable term is a definable term. -/
theorem DefTerm.dom (ht : DefTerm V t) : DefTerm V (fun ρ ↦ dom (t ρ)) :=
  .app1 ((Delta0Pred.isDom TransitiveModel.trans TransitiveModel.nonempty 1 0).toDefinable)
    (fun _ ha ↦ dom_mem ha) ht

/-- The restriction of a definable term to another is a definable term. -/
theorem DefTerm.restrict (ht : DefTerm V t) (hs : DefTerm V s) :
    DefTerm V (fun ρ ↦ restrict (t ρ) (s ρ)) :=
  .app2 ((Delta0Pred.isRestrict TransitiveModel.trans TransitiveModel.nonempty 1 2 0).toDefinable)
    (fun _ ha _ hb ↦ restrict_mem ha hb) ht hs

namespace DefinablePred

/-- Existential quantification bounded by a definable term keeps definability. -/
theorem bex' {P : ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (ht : DefTerm V t)
    (hP : DefinablePred V (fun ρ ↦ P (ρ 0) (fun n ↦ ρ (n + 1)))) :
    DefinablePred V (fun ρ ↦ ∃ x ∈ t ρ, P x ρ) := by
  have h : DefinablePred V (fun ρ ↦ ∃ x ∈ V, x ∈ t ρ ∧ P x ρ) := ex' (.and
    (Definable2.app (P := fun a b ↦ a ∈ b) (mem TransitiveModel.nonempty 0 1) (.var 0) ht.shift) hP)
  exact h.of_iff fun ρ hρ ↦ ⟨fun ⟨x, _, h⟩ ↦ ⟨x, h⟩,
    fun ⟨x, h⟩ ↦ ⟨x, TransitiveModel.trans (ht.mem ρ hρ) h.1, h⟩⟩

/-- Universal quantification bounded by a definable term keeps definability. -/
theorem ball' {P : ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (ht : DefTerm V t)
    (hP : DefinablePred V (fun ρ ↦ P (ρ 0) (fun n ↦ ρ (n + 1)))) :
    DefinablePred V (fun ρ ↦ ∀ x ∈ t ρ, P x ρ) :=
  (bex' (P := fun x ρ ↦ ¬ P x ρ) ht hP.not).not.of_iff fun _ _ ↦ by simp

/-- Membership between definable terms is definable. -/
theorem mem' (ht : DefTerm V t) (hs : DefTerm V s) : DefinablePred V (fun ρ ↦ t ρ ∈ s ρ) :=
  Definable2.app (P := fun a b ↦ a ∈ b) (mem TransitiveModel.nonempty 0 1) ht hs

/-- Equality of definable terms is definable. -/
theorem eq' (ht : DefTerm V t) (hs : DefTerm V s) : DefinablePred V (fun ρ ↦ t ρ = s ρ) :=
  Definable2.app (P := fun a b ↦ a = b) (eq TransitiveModel.nonempty 0 1) ht hs

/-- Inclusion between definable terms is definable. -/
theorem subset' (ht : DefTerm V t) (hs : DefTerm V s) : DefinablePred V (fun ρ ↦ t ρ ⊆ s ρ) :=
  Definable2.app (P := fun a b ↦ a ⊆ b)
    (Delta0Pred.subset TransitiveModel.trans TransitiveModel.nonempty 0 1).toDefinable ht hs

/-- Being a function between two sets is definable, for sets given by definable terms. -/
theorem isFunc' (ht : DefTerm V t) (hs : DefTerm V s) (hr : DefTerm V r) :
    DefinablePred V (fun ρ ↦ ZFSet.IsFunc (t ρ) (s ρ) (r ρ)) :=
  Definable3.app (P := fun a b f ↦ ZFSet.IsFunc a b f)
    (Delta0Pred.isFunc TransitiveModel.trans TransitiveModel.nonempty 0 1 2).toDefinable ht hs hr

/-- Being an ordinal is definable. -/
theorem isOrdinal' (ht : DefTerm V t) : DefinablePred V (fun ρ ↦ ZFSet.IsOrdinal (t ρ)) :=
  Definable1.app (P := ZFSet.IsOrdinal) (Delta0Pred.isOrdinal TransitiveModel.trans
    TransitiveModel.nonempty 0).toDefinable ht

/-- A predicate not depending on the environment. -/
theorem prop' (p : Prop) : DefinablePred V (fun _ ↦ p) := by
  by_cases h : p
  · exact (top TransitiveModel.nonempty).of_iff fun _ _ ↦ by simp [h]
  · exact (bot TransitiveModel.nonempty).of_iff fun _ _ ↦ by simp [h]

end DefinablePred

/-- The order of a forcing poset is definable. -/
theorem definable_le (Q : ForcingPoset V) : Definable2 V Q.Le :=
  ((Q.delta0_le 1 0).toDefinable.reindex (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl

namespace DefTerm

open TransitiveModel

/-- An internal set with a definable membership test is a definable term. -/
theorem of_mem (hm : ∀ ρ, (∀ i, ρ i ∈ V) → t ρ ∈ V)
    (hd : DefinablePred V fun ρ ↦ ρ 0 ∈ t fun i ↦ ρ (i + 1)) : DefTerm V t := by
  have he : DefinablePred V fun ρ ↦
      ∀ x ∈ V, x ∈ ρ 0 ↔ x ∈ t (fun i ↦ ρ (i + 1)) :=
    DefinablePred.all' ((DefinablePred.mem' (.var 0) (.var 1)).iff
      (hd.reindex (fun | 0 => 0 | i + 1 => i + 2)))
  refine ⟨hm, he.of_iff fun ρ hρ ↦ ⟨fun h ↦ ?_, fun e _ _ ↦ e ▸ Iff.rfl⟩⟩
  exact ZFSet.ext fun x ↦ ⟨fun hx ↦ (h x (trans (hρ 0) hx)).mp hx,
    fun hx ↦ (h x (trans (hm _ fun i ↦ hρ (i + 1)) hx)).mpr hx⟩

/-- Set union of an internal family. -/
theorem sUnion (ht : DefTerm V t) : DefTerm V (fun ρ ↦ ZFSet.sUnion (t ρ)) := by
  refine of_mem (fun ρ hρ ↦ sUnion_mem (ht.mem ρ hρ)) ?_
  have h : DefinablePred V fun ρ ↦ ∃ y ∈ t (fun i ↦ ρ (i + 1)), ρ 0 ∈ y :=
    .bex' ht.shift (.mem' (.var 1) (.var 0))
  exact h.of_iff fun _ _ ↦ ZFSet.mem_sUnion.symm

/-- Range of a relation, without a functionality assumption. -/
theorem ran (ht : DefTerm V t) : DefTerm V (fun ρ ↦ Forcing.ran (t ρ)) := by
  refine of_mem (fun ρ hρ ↦ ran_mem (ht.mem ρ hρ)) ?_
  have h : DefinablePred V fun ρ ↦ ∃ x ∈ Forcing.dom (t fun i ↦ ρ (i + 1)),
      ZFSet.pair x (ρ 0) ∈ t (fun i ↦ ρ (i + 1)) :=
    .bex' ht.shift.dom (.mem' (.pair (.var 0) (.var 1)) ht.shift.shift)
  exact h.of_iff fun _ _ ↦ ⟨fun ⟨x, _, hx⟩ ↦ mem_ran.mpr ⟨x, hx⟩, fun hy ↦
    let ⟨x, hx⟩ := mem_ran.mp hy
    ⟨x, mem_dom.mpr ⟨_, hx⟩, hx⟩⟩

/-- Insert a term into a definable set. -/
theorem insert (ht : DefTerm V t) (hs : DefTerm V s) :
    DefTerm V (fun ρ ↦ Insert.insert (t ρ) (s ρ)) := by
  refine of_mem (fun ρ hρ ↦ insert_mem (ht.mem ρ hρ) (hs.mem ρ hρ)) ?_
  exact ((DefinablePred.eq' (.var 0) ht.shift).or
    (.mem' (.var 0) hs.shift)).of_iff fun _ _ ↦ ZFSet.mem_insert_iff.symm

/-- The union of two definable terms is a definable term. -/
theorem union (ht : DefTerm V t) (hs : DefTerm V s) : DefTerm V (fun ρ ↦ t ρ ∪ s ρ) :=
  of_mem (fun ρ hρ ↦ union_mem (ht.mem ρ hρ) (hs.mem ρ hρ))
    (((DefinablePred.mem' (.var 0) ht.shift).or (.mem' (.var 0) hs.shift)).of_iff
      fun _ _ ↦ ZFSet.mem_union.symm)

/-- The intersection of two definable terms is a definable term. -/
theorem inter (ht : DefTerm V t) (hs : DefTerm V s) : DefTerm V (fun ρ ↦ t ρ ∩ s ρ) :=
  of_mem (fun ρ hρ ↦ inter_mem (ht.mem ρ hρ) (hs.mem ρ hρ))
    (((DefinablePred.mem' (.var 0) ht.shift).and (.mem' (.var 0) hs.shift)).of_iff
      fun _ _ ↦ ZFSet.mem_inter.symm)

/-- Relative complement of definable terms. -/
theorem sdiff (ht : DefTerm V t) (hs : DefTerm V s) : DefTerm V (fun ρ ↦ t ρ \ s ρ) :=
  of_mem (fun ρ hρ ↦ sdiff_mem (ht.mem ρ hρ) (hs.mem ρ hρ))
    (((DefinablePred.mem' (.var 0) ht.shift).and (.not (.mem' (.var 0) hs.shift))).of_iff
      fun _ _ ↦ ZFSet.mem_sdiff.symm)

/-- The singleton of a definable term is a definable term. -/
theorem singleton (ht : DefTerm V t) : DefTerm V (fun ρ ↦ ({t ρ} : ZFSet.{u})) :=
  of_mem (fun ρ hρ ↦ singleton_mem (ht.mem ρ hρ))
    ((DefinablePred.eq' (.var 0) ht.shift).of_iff fun _ _ ↦ ZFSet.mem_singleton.symm)

/-- The product of two definable terms is a definable term. -/
theorem prod (ht : DefTerm V t) (hs : DefTerm V s) :
    DefTerm V (fun ρ ↦ ZFSet.prod (t ρ) (s ρ)) := by
  refine of_mem (fun ρ hρ ↦ prod_mem (ht.mem ρ hρ) (hs.mem ρ hρ)) ?_
  have h : DefinablePred V fun ρ ↦ ∃ x ∈ t (fun i ↦ ρ (i + 1)), ∃ y ∈ s (fun i ↦ ρ (i + 1)),
      ρ 0 = ZFSet.pair x y :=
    .bex' ht.shift (.bex' hs.shift.shift (.eq' (.var 2) (.pair (.var 1) (.var 0))))
  exact h.of_iff fun _ _ ↦ ZFSet.mem_prod.symm

/-- The value of a definable term at a definable term is a definable term. -/
theorem apply (ht : DefTerm V t) (hs : DefTerm V s) :
    DefTerm V (fun ρ ↦ Forcing.apply (t ρ) (s ρ)) := by
  refine of_mem (fun ρ hρ ↦ apply_mem (ht.mem ρ hρ) (hs.mem ρ hρ)) ?_
  have h : DefinablePred V fun ρ ↦ ∃ y ∈ Forcing.ran (t fun i ↦ ρ (i + 1)),
      ZFSet.pair (s fun i ↦ ρ (i + 1)) y ∈ t (fun i ↦ ρ (i + 1)) ∧ ρ 0 ∈ y :=
    .bex' ht.shift.ran (.and (.mem' (.pair hs.shift.shift (.var 0)) ht.shift.shift)
      (.mem' (.var 1) (.var 0)))
  exact h.of_iff fun _ _ ↦ by simp [Forcing.apply, and_assoc]

/-- The power set in the model of a definable term is a definable term. -/
theorem powersetIn (ht : DefTerm V t) :
    DefTerm V (fun ρ ↦ TransitiveModel.powersetIn V (t ρ)) := by
  refine of_mem (fun ρ hρ ↦ powersetIn_mem (ht.mem ρ hρ)) ?_
  refine (DefinablePred.subset' (.var 0) ht.shift).of_iff fun ρ hρ ↦ ?_
  rw [mem_powersetIn (ht.mem _ fun i ↦ hρ (i + 1))]
  exact (and_iff_right (hρ 0)).symm

/-- The set of functions in the model between two definable terms is a definable term. -/
theorem funsIn (ht : DefTerm V t) (hs : DefTerm V s) :
    DefTerm V (fun ρ ↦ TransitiveModel.funsIn V (t ρ) (s ρ)) := by
  refine of_mem (fun ρ hρ ↦ funsIn_mem (ht.mem ρ hρ) (hs.mem ρ hρ)) ?_
  refine (DefinablePred.isFunc' ht.shift hs.shift (.var 0)).of_iff fun ρ hρ ↦ ?_
  rw [mem_funsIn (ht.mem _ fun i ↦ hρ (i + 1)) (hs.mem _ fun i ↦ hρ (i + 1))]
  exact (and_iff_right (hρ 0)).symm

open ZFFormula in
/-- Separation with the other variables of the environment held fixed. -/
theorem sep {P : ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (ht : DefTerm V t)
    (hp : DefinablePred V fun ρ ↦ P (ρ 0) (fun i ↦ ρ (i + 1))) :
    DefTerm V fun ρ ↦ ZFSet.sep (fun x ↦ P x ρ) (t ρ) := by
  refine of_mem (fun ρ hρ ↦ ?_) (((DefinablePred.mem' (.var 0) ht.shift).and hp).of_iff
    fun _ _ ↦ by rw [ZFSet.mem_sep])
  obtain ⟨φ, σ, hσ, he⟩ := hp
  have hm := TransitiveModel.sep_mem (φ := φ.reindex consInterleaveMap)
    (interleave_mem hρ hσ) (ht.mem ρ hρ)
  refine Eq.mpr (congrArg (· ∈ V) (ZFSet.ext fun x ↦ ?_)) hm
  simp only [ZFSet.mem_sep, realize_reindex, envCons_interleave_comp]
  refine and_congr_right fun hx ↦ ?_
  exact he (envCons x ρ) fun i ↦ by cases i <;> [exact trans (ht.mem ρ hρ) hx; exact hρ _]

end DefTerm

end Terms

/-- Closes the goal that a standard constant of the model is a definable term. Modules which define
such constants add them by further macro rules. A module can also add a rule for a function, which
leaves the goals that its arguments are definable terms. -/
syntax (name := zfdefConst) "zfdef_const" : tactic

macro_rules
| `(tactic| zfdef_const) =>
  `(tactic| with_reducible exact DefTerm.const TransitiveModel.omega_mem)

meta section

namespace ZFDef

open Lean Meta Elab Tactic

/-- Select an introduction rule from the outermost connective. Applying the rule
still checks the entire goal, including the scope of bound variables. -/
def predicateRules (e : Expr) : List Name :=
  if !e.hasLooseBVars then [``DefinablePred.prop']
  else if let .forallE _ dom _ _ := e then
    if dom.isConstOf ``ZFSet then [``DefinablePred.all', ``DefinablePred.ball']
    else [``DefinablePred.imp]
  else match e.getAppFn.constName? with
    | some ``And => [``DefinablePred.and]
    | some ``Or => [``DefinablePred.or]
    | some ``Iff => [``DefinablePred.iff]
    | some ``Not => [``DefinablePred.not]
    | some ``Eq => [``DefinablePred.eq']
    | some ``Membership.mem => [``DefinablePred.mem']
    | some ``HasSubset.Subset => [``DefinablePred.subset']
    | some ``Exists => [``DefinablePred.ex', ``DefinablePred.bex']
    | some ``ZFSet.IsFunc => [``DefinablePred.isFunc']
    | some ``ZFSet.IsOrdinal => [``DefinablePred.isOrdinal']
    | _ => []

/-- Match the outermost constructor of a definability goal before attempting the
general rules. If there is no match, let the enclosing tactic continue searching. -/
elab (name := zfdefShape) "zfdef_shape" : tactic => withMainContext do
  let t := (← instantiateMVars (← getMainTarget)).consumeMData
  let some f := t.getAppArgs.back? | failure
  let .lam _ _ b _ := f.consumeMData.headBeta.consumeMData | failure
  let body := b.consumeMData.headBeta.consumeMData
  -- For terms other than variables, leave priority to the supplied graph rules.
  -- These can deliberately generate additional model-membership obligations.
  let rules := if t.isAppOf ``DefTerm && body.getAppFn.isBVar then [``DefTerm.var]
    else if t.isAppOf ``DefinablePred then predicateRules body else []
  for rule in rules do
    if ← tryTactic (withReducible do
      liftMetaTactic fun goal ↦ do goal.apply (← mkConstWithFreshMVarLevels rule)) then
      return
  failure

end ZFDef

end

/-- Extra uses of a supplied definability lemma, extended by modules with additional kinds
of variables. Ordinary applications to set terms are handled directly by `zfdef`. -/
syntax (name := zfdefHint) "zfdef_hint " term : tactic

macro_rules
| `(tactic| zfdef_hint $_) => `(tactic| fail)

/-- Derive definability over a transitive model from the shape of a formula. The optional list
gives definability results for the relations occurring in it. -/
syntax "zfdef" ("[" term,* "]")? : tactic

open Lean in
macro_rules
| `(tactic| zfdef) => `(tactic| zfdef [])
| `(tactic| zfdef [$hs,*]) => do
  let ts := hs.getElems
  let alts ← ts.mapM fun h ↦ `(tactic| first
    | with_reducible exact $h
    | with_reducible apply Definable1.app $h
    | with_reducible apply Definable2.app $h
    | with_reducible apply Definable3.app $h
    | with_reducible apply DefTerm.app1 $h
    | with_reducible apply DefTerm.app2 $h
    | zfdef_hint $h)
  let user ← alts.foldrM (init := ← `(tactic| fail)) fun a b ↦
    `(tactic| first | ($a:tactic) | ($b:tactic))
  let step ← `(tactic| ((try beta_reduce); first
      | with_reducible exact DefTerm.var _
      | with_reducible exact DefTerm.const (by assumption)
      | with_reducible exact DefTerm.const TransitiveModel.omega_mem
      | with_reducible exact DefTerm.const (TransitiveModel.empty_mem _)
      | ($user:tactic)
      | with_reducible refine DefTerm.pair ?_ ?_
      | with_reducible refine DefTerm.succ ?_
      | with_reducible refine DefTerm.dom ?_
      | with_reducible refine DefTerm.restrict ?_ ?_
      | with_reducible refine DefTerm.ran ?_
      | with_reducible refine DefTerm.sUnion ?_
      | with_reducible refine DefTerm.insert ?_ ?_
      | with_reducible refine DefTerm.sep ?_ ?_
      | with_reducible refine DefTerm.union ?_ ?_
      | with_reducible refine DefTerm.inter ?_ ?_
      | with_reducible refine DefTerm.sdiff ?_ ?_
      | with_reducible refine DefTerm.singleton ?_
      | with_reducible refine DefTerm.apply ?_ ?_
      | with_reducible refine DefTerm.prod ?_ ?_
      | with_reducible exact DefinablePred.prop' _
      | with_reducible refine DefinablePred.mem' ?_ ?_
      | with_reducible refine DefinablePred.eq' ?_ ?_
      | with_reducible refine DefinablePred.subset' ?_ ?_
      | with_reducible refine DefinablePred.isFunc' ?_ ?_ ?_
      | with_reducible refine DefinablePred.isOrdinal' ?_
      | with_reducible refine DefinablePred.not ?_
      | with_reducible refine DefinablePred.and ?_ ?_
      | with_reducible refine DefinablePred.or ?_ ?_
      | with_reducible refine DefinablePred.iff ?_ ?_
      | with_reducible refine DefinablePred.ex' ?_
      | with_reducible refine DefinablePred.all' ?_
      | with_reducible refine DefinablePred.bex' ?_ ?_
      | with_reducible refine DefinablePred.ball' ?_ ?_
      | with_reducible refine DefinablePred.imp ?_ ?_
      | zfdef_const
      | with_reducible refine DefTerm.powersetIn ?_
      | with_reducible refine DefTerm.funsIn ?_ ?_
      | with_reducible exact DefTerm.zfNat _))
  -- If a goal remains, rerun the original search so that continuation tactics
  -- see the same subgoals in the same order.
  `(tactic| (
    try unfold Definable1
    try unfold Definable2
    try unfold Definable3
    first
    | ((repeat' (first | zfdef_shape | ($step:tactic))); done)
    | repeat' ($step:tactic)))

end TopologyByExample.Forcing
