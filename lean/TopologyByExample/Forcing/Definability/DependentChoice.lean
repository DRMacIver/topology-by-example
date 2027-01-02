/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Model.OrdinalSequence
public import TopologyByExample.Forcing.Definability.CountableChoice
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Dependent choice in a model

A serial relation in the model has a sequence following it from any given
point. Tagging points with natural numbers gives the indexed version used
in recursive constructions. This implies countable choice in the same model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- Dependent choice with a prescribed initial point. -/
def DependentChoiceIn (M : Set ZFSet.{u}) : Prop :=
  ∀ X ∈ M, ∀ R ∈ M, (∀ x ∈ X, ∃ y ∈ X, ZFSet.pair x y ∈ R) → ∀ a ∈ X,
    ∃ f ∈ M, ZFSet.IsFunc ZFSet.omega X f ∧ apply f ∅ = a ∧
      ∀ n ∈ ZFSet.omega, ZFSet.pair (apply f n) (apply f (insert n n)) ∈ R

variable {M : Set ZFSet.{u}}

/-- Full Choice implies DC. -/
theorem TransitiveModel.dependentChoice [TransitiveModel M] : DependentChoiceIn M := by
  intro X hx R hr ht a ha
  obtain ⟨f, hf, he, hs⟩ := (wellOrderableIn hx).omega_chain hx ha
    (Step := fun _ x y ↦ ZFSet.pair x y ∈ R) (by zfdef) (fun _ _ ↦ ht)
  obtain ⟨hm, hfn⟩ := (mem_funsIn omega_mem hx).mp hf
  exact ⟨f, hm, hfn, he, forall_mem_omega.mpr hs⟩

instance TransitiveModel.withDependentChoice [TransitiveModel M] :
    ModelOf DependentChoiceIn M where
  holds := TransitiveModel.dependentChoice

section

variable [TransitiveZF M] {X a : ZFSet.{u}}

/-- DC used directly on a definable step relation. -/
theorem DependentChoiceIn.chain (h : DependentChoiceIn M) (hx : X ∈ M) (ha : a ∈ X)
    {P : ZFSet.{u} → ZFSet.{u} → Prop} (hp : Definable2 M P)
    (ht : ∀ x ∈ X, ∃ y ∈ X, P x y) :
    ∃ f ∈ M, ZFSet.IsFunc ZFSet.omega X f ∧ apply f ∅ = a ∧
      ∀ n ∈ ZFSet.omega, P (apply f n) (apply f (insert n n)) := by
  obtain ⟨f, hf, hfn, h0, hs⟩ := h X hx _ (pairSep_mem hp hx hx) (by
    intro x h
    obtain ⟨y, hy, he⟩ := ht x h
    exact ⟨y, hy, pair_mem_pairSep.mpr ⟨h, hy, he⟩⟩) a ha
  exact ⟨f, hf, hfn, h0, fun n hn ↦ (pair_mem_pairSep.mp (hs n hn)).2.2⟩

/-- A definable step can depend on the index as well as the previous point. -/
theorem DependentChoiceIn.sequence (h : DependentChoiceIn M) (hx : X ∈ M) (ha : a ∈ X)
    {P : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hp : Definable3 M P)
    (ht : ∀ n ∈ ZFSet.omega, ∀ x ∈ X, ∃ y ∈ X, P n x y) :
    ∃ f ∈ M, ZFSet.IsFunc ZFSet.omega X f ∧ apply f ∅ = a ∧
      ∀ n ∈ ZFSet.omega, P n (apply f n) (apply f (insert n n)) := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  let Q (u v : ZFSet.{u}) := ∃ n ∈ ZFSet.omega, ∃ x ∈ X, ∃ y ∈ X,
    u = ZFSet.pair n x ∧ v = ZFSet.pair (insert n n) y ∧ P n x y
  have hq : Definable2 M Q := by unfold Q; zfdef [hp]
  obtain ⟨g, hg, -, h0, hstep⟩ := h.chain (prod_mem hw hx)
    (ZFSet.pair_mem_prod.mpr ⟨ZFSet.omega_zero, ha⟩) hq fun z hz ↦ by
      obtain ⟨n, hn, x, hx, rfl⟩ := ZFSet.mem_prod.mp hz
      obtain ⟨y, hy, h⟩ := ht n hn x hx
      exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨ZFSet.omega_succ hn, hy⟩,
        n, hn, x, hx, y, hy, rfl, rfl, h⟩
  have htag : ∀ n ∈ ZFSet.omega, ∃ x ∈ X, apply g n = ZFSet.pair n x := by
    intro n hn
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
    clear hn
    induction k with
    | zero => exact ⟨a, ha, h0⟩
    | succ k ih =>
      obtain ⟨x, _, h⟩ := ih
      obtain ⟨n, -, y, -, z, hz, hy, he, -⟩ := hstep _ (zfNat_mem_omega k)
      obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp (h.symm.trans hy)
      exact ⟨z, hz, he⟩
  obtain ⟨f, hf, hfn, hf'⟩ := exists_graph_of_definable hw hx (by zfdef) htag
    fun _ _ _ _ _ _ e d ↦ (ZFSet.pair_inj.mp (e.symm.trans d)).2
  refine ⟨_, hf, hfn, (ZFSet.pair_inj.mp ((hf' _ ZFSet.omega_zero).symm.trans h0)).2,
    fun n hn ↦ ?_⟩
  obtain ⟨m, -, x, -, y, -, he, he', h⟩ := hstep n hn
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((hf' n hn).symm.trans he)
  obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp ((hf' _ (ZFSet.omega_succ hn)).symm.trans he')
  exact h

theorem DependentChoiceIn.countableChoice (h : DependentChoiceIn M) : CountableChoiceIn M := by
  rw [countableChoiceIn_iff_omega]
  intro X hx R hr ht
  obtain ⟨x, hx', -⟩ := ht _ ZFSet.omega_zero
  obtain ⟨f, hf, hfn, -, he⟩ := h.sequence hx hx'
    (P := fun n _ y ↦ ZFSet.pair n y ∈ R) (by zfdef) (fun n hn _ _ ↦ ht n hn)
  obtain ⟨g, hg, hgn, hg'⟩ := exists_graph_of_definable omega_mem hx
    (P := fun n y ↦ y = apply f (insert n n)) (by zfdef)
    (fun _ hn ↦ ⟨_, apply_mem_codomain hfn (ZFSet.omega_succ hn), rfl⟩)
    (fun _ _ _ _ _ _ h k ↦ h.trans k.symm)
  exact ⟨g, hg, hgn, fun n hn ↦ (hg' n hn).symm ▸ he n hn⟩

end

instance (priority := low) ModelOf.withCountableChoiceOfDC [h : ModelOf DependentChoiceIn M] :
    ModelOf CountableChoiceIn M where
  holds := h.holds.countableChoice

end TopologyByExample.Forcing
