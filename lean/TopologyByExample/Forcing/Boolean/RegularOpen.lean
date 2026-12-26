/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Heyting.Regular
public import Mathlib.Order.UpperLower.Principal
public import Mathlib.Order.CompleteBooleanAlgebra

/-!
# Boolean completion of a preorder

Stronger conditions are below weaker ones. The opens are lower sets. Regularisation
is double negation in their Heyting algebra. The characterisation by density below
a condition will give the construction inside a transitive model, where only
families in the model may be joined.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u v

/-- Regular open subsets of a preorder in its lower Alexandrov topology. -/
def RO (P : Type u) [Preorder P] := Heyting.Regular (LowerSet P)

namespace RO

variable {P : Type u} [Preorder P]

instance : CompleteBooleanAlgebra (RO P) := by
  unfold RO
  exact { (inferInstance : BooleanAlgebra (Heyting.Regular (LowerSet P))),
    (Heyting.Regular.gi (α := LowerSet P)).liftCompleteLattice with }

/-- Conditions in a Boolean value. -/
def lower (a : RO P) : LowerSet P := Heyting.Regular.val a

instance : Membership P (RO P) := ⟨fun a p => p ∈ lower a⟩

variable {a b : RO P} {p q : P}

theorem le_iff : a ≤ b ↔ ∀ ⦃p : P⦄, p ∈ a → p ∈ b := Iff.rfl

@[ext]
theorem ext (h : ∀ p, p ∈ a ↔ p ∈ b) : a = b :=
  le_antisymm (le_iff.mpr fun p => (h p).mp) (le_iff.mpr fun p => (h p).mpr)

theorem mem_of_le (h : q ≤ p) (hp : p ∈ a) : q ∈ a :=
  (lower a).lower h hp

@[simp]
theorem notMem_bot (p : P) : p ∉ (⊥ : RO P) := fun h => h

@[simp]
theorem mem_top (p : P) : p ∈ (⊤ : RO P) := trivial

@[simp]
theorem mem_inf : p ∈ a ⊓ b ↔ p ∈ a ∧ p ∈ b := Iff.rfl

/-- Boolean value of a condition. This map may identify distinct conditions. -/
def principal (p : P) : RO P := Heyting.Regular.toRegular (LowerSet.Iic p)

theorem principal_le_iff : principal p ≤ a ↔ p ∈ a :=
  (Heyting.Regular.gi.gc (LowerSet.Iic p) a).trans LowerSet.Iic_le

theorem mem_principal (p : P) : p ∈ principal p :=
  principal_le_iff.mp le_rfl

theorem principal_mono : Monotone (principal : P → RO P) :=
  fun _ _ h => principal_le_iff.mpr (mem_of_le h (mem_principal _))

@[simp]
theorem principal_ne_bot (p : P) : principal p ≠ ⊥ :=
  fun h => notMem_bot p (principal_le_iff.mp h.le)

instance [Nonempty P] : Nontrivial (RO P) :=
  let ⟨p⟩ := ‹Nonempty P›
  ⟨_, _, principal_ne_bot p⟩

theorem ne_bot_iff : a ≠ ⊥ ↔ ∃ p, p ∈ a := by
  constructor
  · intro ha
    by_contra! h
    exact ha (bot_unique (le_iff.mpr fun p hp => (h p hp).elim))
  · rintro ⟨p, hp⟩ rfl
    exact notMem_bot p hp

/-- No strengthening belongs to the given regular open. -/
theorem mem_compl : p ∈ aᶜ ↔ ∀ q ≤ p, q ∉ a := by
  change p ∈ (lower a)ᶜ ↔ _
  rw [← LowerSet.Iic_le, le_compl_iff_disjoint_right, disjoint_iff_inf_le]
  exact ⟨fun h q hq hqa => h (show q ∈ LowerSet.Iic p ⊓ lower a from ⟨hq, hqa⟩),
    fun h q hq => (h q hq.1 hq.2).elim⟩

theorem mem_of_dense (h : ∀ q ≤ p, ∃ r ≤ q, r ∈ a) : p ∈ a := by
  rw [← compl_compl a, mem_compl]
  intro q hq hqc
  obtain ⟨r, hr, hra⟩ := h q hq
  exact mem_compl.mp hqc r hr hra

/-- The values of `F` survive strengthening and are decided by density. -/
def IsRegular (F : P → Prop) : Prop :=
  (∀ ⦃p q⦄, q ≤ p → F p → F q) ∧ (∀ p, (∀ q ≤ p, ∃ r ≤ q, F r) → F p)

theorem regular (a : RO P) : IsRegular (fun p => p ∈ a) :=
  ⟨fun _ _ => mem_of_le, fun _ => mem_of_dense⟩

/-- Construct a Boolean value from a regular predicate. -/
def ofPred (F : P → Prop) (_h : IsRegular F) : RO P := ⨆ p, ⨆ _ : F p, principal p

/-- A join holds at a condition precisely if the union is dense below it. -/
theorem mem_sSup {S : Set (RO P)} :
    p ∈ sSup S ↔ ∀ q ≤ p, ∃ r ≤ q, ∃ a ∈ S, r ∈ a := by
  constructor
  · intro h q hq
    by_contra! hno
    have hd : sSup S ≤ (principal q)ᶜ := by
      refine sSup_le fun a ha => le_compl_comm.mp (principal_le_iff.mpr ?_)
      exact mem_compl.mpr fun r hr => hno r hr a ha
    exact mem_compl.mp (le_iff.mp hd (mem_of_le hq h)) q le_rfl (mem_principal q)
  · refine fun h => mem_of_dense fun q hq => ?_
    obtain ⟨r, hr, a, ha, hra⟩ := h q hq
    exact ⟨r, hr, le_iff.mp (le_sSup ha) hra⟩

theorem mem_iSup {ι : Sort v} {f : ι → RO P} :
    p ∈ ⨆ i, f i ↔ ∀ q ≤ p, ∃ r ≤ q, ∃ i, r ∈ f i := by
  rw [iSup, mem_sSup]
  simp only [Set.exists_range_iff]

theorem mem_iInf {ι : Sort v} {f : ι → RO P} :
    p ∈ ⨅ i, f i ↔ ∀ i, p ∈ f i := by
  simp only [← principal_le_iff, le_iInf_iff]

/-- Every Boolean value is recovered from the conditions that force it. -/
theorem iSup_principal (a : RO P) : (⨆ p ∈ a, principal p) = a := by
  refine le_antisymm (iSup_le fun _ => iSup_le fun hp => principal_le_iff.mpr hp) ?_
  exact le_iff.mpr fun p hp => principal_le_iff.mp (le_iSup₂_of_le p hp le_rfl)

theorem mem_principal_iff : p ∈ principal q ↔ ∀ r ≤ p, ∃ s ≤ r, s ≤ q := by
  have aux : (LowerSet.Iic q)ᶜ = lower (principal q)ᶜ :=
    (compl_compl_compl _).symm
  constructor
  · intro hp r hr
    by_contra! h
    have hrc : r ∈ (LowerSet.Iic q)ᶜ := by
      rw [← LowerSet.Iic_le, le_compl_iff_disjoint_right, disjoint_iff_inf_le]
      exact fun s hs => (h s hs.1 hs.2).elim
    rw [aux] at hrc
    exact mem_compl.mp (show r ∈ (principal q)ᶜ from hrc) r le_rfl (mem_of_le hr hp)
  · refine fun h => mem_of_dense fun r hr => ?_
    obtain ⟨s, hs, hsq⟩ := h r hr
    exact ⟨s, hs, mem_of_le hsq (mem_principal q)⟩

/-- Compatibility is precisely nonzero meet. -/
theorem inf_principal_ne_bot :
    principal p ⊓ principal q ≠ ⊥ ↔ ∃ r, r ≤ p ∧ r ≤ q := by
  constructor
  · intro h
    obtain ⟨s, hs⟩ := ne_bot_iff.mp h
    obtain ⟨t, hts, htp⟩ := mem_principal_iff.mp (mem_inf.mp hs).1 s le_rfl
    obtain ⟨r, hrt, hrq⟩ := mem_principal_iff.mp (mem_inf.mp hs).2 t hts
    exact ⟨r, hrt.trans htp, hrq⟩
  · rintro ⟨r, hrp, hrq⟩
    exact ne_bot_iff.mpr ⟨r, mem_inf.mpr
      ⟨mem_of_le hrp (mem_principal p), mem_of_le hrq (mem_principal q)⟩⟩

theorem mem_ofPred {F : P → Prop} (h : IsRegular F) : p ∈ ofPred F h ↔ F p := by
  refine ⟨fun hp => h.2 p fun q hq => ?_, fun hp =>
    principal_le_iff.mp (le_iSup₂_of_le p hp le_rfl)⟩
  obtain ⟨r, hr, t, ht⟩ := mem_iSup.mp hp q hq
  obtain ⟨s, hs, hF, hs'⟩ := mem_iSup.mp ht r le_rfl
  obtain ⟨u, hu, hut⟩ := mem_principal_iff.mp hs' s le_rfl
  exact ⟨u, (hu.trans hs).trans hr, h.1 hut hF⟩

end RO

end TopologyByExample.Forcing
