/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.HereditarySyntax
public import TopologyByExample.Forcing.Proper.Definition
public import TopologyByExample.Forcing.Proper.GenericSubmodelIso

/-!
# Master conditions in a uniform specification

The order test uses raw sets for the carrier and the relation.
Its bounded quantifiers range over exactly the conditions of the
poset once the order laws are satisfied.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TightIteration

open TransitiveModel TreePoset StageChoice

variable {V : Set ZFSet.{u}} [TransitiveModel V] {H K N α β θ x y z A B f : ZFSet.{u}}
  {t s r w : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ZFSet.{u}}


variable {C L D p q h : ZFSet.{u}} (Q : ForcingPoset V)

/-- The order axioms with the empty set as maximum. -/
def OrderAt (C L : ZFSet.{u}) : Prop :=
  ∅ ∈ C ∧ L ⊆ ZFSet.prod C C ∧ (∀ p ∈ C, ZFSet.pair p p ∈ L) ∧
    (∀ p ∈ C, ∀ q ∈ C, ∀ r ∈ C, ZFSet.pair p q ∈ L → ZFSet.pair q r ∈ L →
      ZFSet.pair p r ∈ L) ∧ ∀ p ∈ C, ZFSet.pair p ∅ ∈ L

/-- Uniform order test. -/
theorem orderAt (ht : Term t) (hs : Term s) :
    Uniform fun V _ ρ ↦ OrderAt (t V ρ) (s V ρ) := by
  apply Term.binary (F := fun _ _ ↦ OrderAt) _ ht hs
  unfold OrderAt
  udef

/-- Reconstruct an order from its two sets. -/
def asPoset (hc : C ∈ V) (hl : L ∈ V) (ho : OrderAt C L) : ForcingPoset V where
  P := C
  le := L
  one := ∅
  P_mem := hc
  le_mem := hl
  one_mem := empty_mem _
  one_mem_P := ho.1
  le_subset := ho.2.1
  le_refl := ho.2.2.1
  le_trans := fun _ _ _ h h' ↦ ho.2.2.2.1 _ (ZFSet.pair_mem_prod.mp (ho.2.1 h)).1
    _ (ZFSet.pair_mem_prod.mp (ho.2.1 h)).2 _ (ZFSet.pair_mem_prod.mp (ho.2.1 h')).2 h h'
  le_one := ho.2.2.2.2

/-- Read off the order axioms. -/
theorem order_of (ho : Q.one = ∅) : OrderAt Q.P Q.le :=
  ⟨ho ▸ Q.one_mem_P, Q.le_subset, Q.le_refl, fun _ _ _ _ _ _ h h' ↦ Q.le_trans h h',
    fun p hp ↦ ho ▸ Q.le_one p hp⟩

/-- Function evaluation uses the union of the possible values. -/
theorem evaluation (ht : Term t) (hs : Term s) :
    Term fun V _ ρ ↦ apply (t V ρ) (s V ρ) := by
  have hd : Uniform.{u} fun V _ ρ ↦ ∀ w ∈ V, w ∈ ρ 0 ↔
      ∃ z ∈ V, ZFSet.pair (ρ 2) z ∈ ρ 1 ∧ w ∈ z := by udef
  have he : Uniform.{u} fun _ _ ρ ↦ ρ 0 = apply (ρ 1) (ρ 2) := by
    refine hd.of_iff fun V _ ρ hρ ↦ ?_
    have hv (w : ZFSet.{u}) : (∃ z ∈ V, ZFSet.pair (ρ 2) z ∈ ρ 1 ∧ w ∈ z) ↔
        w ∈ apply (ρ 1) (ρ 2) := by
      simp only [apply, ZFSet.mem_sUnion, ZFSet.mem_sep]
      exact ⟨fun ⟨z, _, hp, hw⟩ ↦ ⟨z, ⟨mem_ran.mpr ⟨_, hp⟩, hp⟩, hw⟩,
        fun ⟨z, ⟨hz, hp⟩, hw⟩ ↦ ⟨z, trans (ran_mem (hρ 1)) hz, hp, hw⟩⟩
    exact ⟨fun h ↦ ZFSet.ext fun w ↦ ⟨fun hw ↦ (hv w).mp ((h _ (trans (hρ 0) hw)).mp hw),
      fun hw ↦ (h _ (trans (apply_mem (hρ 1) (hρ 2)) hw)).mpr ((hv w).mpr hw)⟩,
      fun h w _ ↦ by rw [hv, h]⟩
  exact ⟨fun V _ ρ h ↦ apply_mem (ht.mem V ρ h) (hs.mem V ρ h),
    hs.shift.bind (ht.shift.shift.bind (he.reindex fun | 0 => 2 | 1 => 0 | _ => 1))⟩

/-- Membership isomorphisms of two submodels. -/
theorem isomorphism (ht : Term t) (hs : Term s) (hr : Term r) :
    Uniform fun V _ ρ ↦ IsMemIso (t V ρ) (s V ρ) (r V ρ) := by
  apply ternary (F := fun _ _ ↦ IsMemIso) _ ht hs hr
  unfold IsMemIso IsBijection IsInjection IsSurjection
  udef [evaluation]

/-- A generic condition over the first model. -/
def MasterAt (C L K q : ZFSet.{u}) :=
  q ∈ C ∧ ∀ D ∈ K, D ⊆ C → (∀ p ∈ C, ∃ a ∈ D, ZFSet.pair a p ∈ L) →
    ∀ r ∈ C, ZFSet.pair r q ∈ L → ∃ a ∈ D, a ∈ K ∧
      ∃ b ∈ C, ZFSet.pair b r ∈ L ∧ ZFSet.pair b a ∈ L

/-- Substitution for a four-place predicate. -/
theorem quaternary
    {F : ∀ (V : Set ZFSet.{u}) [TransitiveModel V],
      ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (h : Uniform fun V _ ρ ↦ F V (ρ 0) (ρ 1) (ρ 2) (ρ 3))
    (ht : Term t) (hs : Term s) (hr : Term r) (hw : Term w) :
    Uniform fun V _ ρ ↦ F V (t V ρ) (s V ρ) (r V ρ) (w V ρ) :=
  hw.bind (hr.shift.bind (hs.shift.shift.bind (ht.shift.shift.shift.bind h)))

/-- The master condition test is uniform. -/
theorem masterAt (ht : Term t) (hs : Term s) (hr : Term r) (hw : Term w) :
    Uniform fun V _ ρ ↦ MasterAt (t V ρ) (s V ρ) (r V ρ) (w V ρ) := by
  apply quaternary (F := fun _ _ ↦ MasterAt) _ ht hs hr hw
  unfold MasterAt
  udef

/-- On a genuine order this is the library's genericity condition. -/
theorem master_iff : MasterAt Q.P Q.le K q ↔ IsNGenericIn V Q K q := by
  refine and_congr_right fun _ ↦ ⟨fun h D hd hs he r hr ↦ ?_, fun h D hd hs he r _ hr ↦ ?_⟩
  · obtain ⟨a, ha, hak, hb⟩ := h D hd hs he r hr.mem_left hr
    exact ⟨a, ZFSet.mem_inter.mpr ⟨ha, hak⟩, hb⟩
  obtain ⟨a, ha, hb⟩ := h D hd hs he r hr
  exact ⟨a, (ZFSet.mem_inter.mp ha).1, (ZFSet.mem_inter.mp ha).2, hb⟩

end TopologyByExample.Forcing.TightIteration
