/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.ProperIteration.Pic
public import TopologyByExample.OpenProblems.Resolved.TightModel.MasterSyntax
public import TopologyByExample.OpenProblems.Resolved.TightModel.Satisfaction

/-!
# The isomorphism condition as a uniform test

Countable elementary submodels of H(θ) are compared by their
internal satisfaction relations. With the carrier and order as
parameters the same formula works for every stage of the iteration.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TightIteration

open TransitiveModel TreePoset StageChoice ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {H K N α β θ x y z A B f : ZFSet.{u}}
  {t s r w : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ZFSet.{u}}


variable {C L D p q h : ZFSet.{u}} (Q : ForcingPoset V)

/-- Possible pairs of models, using H as a parameter. -/
def ModelsAt (V : Set ZFSet.{u}) (H K N h : ZFSet.{u}) :=
  ∅ ∈ K ∧ ∅ ∈ N ∧ IsCountableIn V K ∧ IsCountableIn V N ∧
    Agrees H K ∧ Agrees H N ∧ IsMemIso K N h

/-- The two-model configuration has a uniform definition. -/
theorem modelsAt (ht : Term t) (hs : Term s) (hr : Term r) (hw : Term w) :
    Uniform fun V _ ρ ↦ ModelsAt V (t V ρ) (s V ρ) (r V ρ) (w V ρ) := by
  apply quaternary (F := fun V _ ↦ ModelsAt V) _ ht hs hr hw
  unfold ModelsAt
  udef [agrees, isomorphism]

/-- Both models of an isomorphism fixing an element are nonempty. -/
theorem models_of (I : IsoPair V θ K N h) (hx : x ∈ K) :
    ModelsAt V (heredCardLtIn V θ) K N h := by
  have hl := elemSubmodel_empty_mem I.mem I.regular I.omega I.left.2.2 ⟨_, hx⟩
  have hr := elemSubmodel_empty_mem I.mem I.regular I.omega I.right.2.2 ⟨_, I.image hx⟩
  exact ⟨hl, hr, I.left.2.1, I.right.2.1, (agrees_iff hl).mpr I.left.2.2,
    (agrees_iff hr).mpr I.right.2.2, I.iso⟩

/-- Isomorphism condition written on the underlying sets. -/
def PicAt (V : Set ZFSet.{u}) [TransitiveModel V] (C L : ZFSet.{u}) :=
  ∀ θ ∈ V, IsRegularCardinalIn V θ → aleph1In V ∈ θ →
  ∀ H ∈ V, Hereditary V θ H → powersetIn V C ∈ H →
  ∀ K ∈ V, ∀ N ∈ V, ∀ h ∈ V, ModelsAt V H K N h →
    C ∈ K → L ∈ K → apply h C = C → apply h L = L →
    ∀ p ∈ C, p ∈ K → ∃ q ∈ C, ZFSet.pair q p ∈ L ∧ MasterAt C L K q ∧
      ∀ a ∈ K, a ∈ C → ∀ v ∈ C, ZFSet.pair v q ∈ L → ZFSet.pair v a ∈ L →
        ZFSet.pair v (apply h a) ∈ L

/-- The uniform test for the isomorphism condition. -/
theorem picAt (ht : Term t) (hs : Term s) :
    Uniform fun V _ ρ ↦ PicAt V (t V ρ) (s V ρ) := by
  apply Term.binary (F := fun V _ ↦ PicAt V) _ ht hs
  unfold PicAt
  udef [regular, hereditary, modelsAt, evaluation, masterAt]

/-- Equivalence with the library isomorphism condition. -/
theorem pic_iff : PicAt V Q.P Q.le ↔ IsPicIn V Q := by
  constructor
  · intro h θ K N f I hp hc hl ec el p hpc hpk
    have hh := heredCardLtIn_mem I.mem
    obtain ⟨q, _, hq, hm, hv⟩ := h θ I.mem I.regular I.large _ hh
      ((hereditary_iff I.mem I.regular.1 hh).mpr rfl) hp K I.left.1 N I.right.1 f I.map_mem
      (models_of I hc) hc hl ec el p hpc hpk
    exact ⟨q, hq, (master_iff Q).mp hm, fun a ha h' v hvq ↦ hv a ha h' v hvq.mem_left hvq⟩
  intro h θ ht hr ha H hh he hp K hk N hn f hf hm hc hl ec el p hpc hpk
  obtain rfl := (hereditary_iff ht hr.1 hh).mp he
  obtain ⟨h₁, h₂, h₃, h₄, h₅, h₆, h₇⟩ := hm
  have I : IsoPair V θ K N f := ⟨ht, hr, ha, ⟨hk, h₃, (agrees_iff h₁).mp h₅⟩,
    ⟨hn, h₄, (agrees_iff h₂).mp h₆⟩, hf, h₇⟩
  obtain ⟨q, hq, hm, hv⟩ := h θ K N f I hp hc hl ec el p hpc hpk
  exact ⟨q, hq.mem_left, hq, (master_iff Q).mpr hm, fun a hak hac v _ ↦ hv a hak hac v⟩

end TopologyByExample.Forcing.TightIteration
