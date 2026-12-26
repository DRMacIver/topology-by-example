/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Readout

/-!
# Uniform choice of arrays of numerical data

The witnesses used below consist of countably many real numbers,
natural numbers and finite sets of natural numbers. A single function
on finite objects can store all their entries.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Language

variable {m : Language.{u}} {α β γ δ : Type*} [Codec m α] [Codec m β] [Codec m γ] [Codec m δ]

open Classical in
/-- Store the values of a map on encoded arguments. -/
def table (m : Language.{u}) {α : Type*} [Codec m α] (F : α → ZFSet.{u}) : Oracle.{u} :=
  fun x ↦ if h : ∃ i, m.write i = x then F h.choose else ∅

theorem table_total {F : α → ZFSet.{u}} (h : ∀ i, F i ∈ m.objects) :
    m.Total (m.table F) := by
  intro x hx
  unfold table
  split
  · exact h _
  exact m.domain.empty

theorem table_get (m : Language.{u}) [Codec m α] (F : α → ZFSet.{u}) (i : α) :
    m.table F (m.write i) = F i := by
  have h : ∃ j, m.write j = m.write i := ⟨i, rfl⟩
  rw [table, dite_eq_left h, m.inj h.choose_spec]

theorem store (m : Language.{u}) [Codec m α] [Codec m β] [Codec m γ]
    (a : α → ℝ) (b : β → ℕ) (c : γ → Finset ℕ) :
    ∃ w, m.Total w ∧ m.realAt w 0 = a ∧ m.get w 1 = b ∧ m.get w 2 = c := by
  classical
  let A (p : α × Fraction) := if fraction p.2 < a p.1 then (0 : ℕ) else 1
  let W (x : ZFSet.{u}) :=
    if (unpack x).1 = zfNat 0 then m.table (m.write ∘ A) (unpack x).2
    else if (unpack x).1 = zfNat 1 then m.table (m.write ∘ b) (unpack x).2
    else m.table (m.write ∘ c) (unpack x).2
  refine ⟨W, ?_, ?_, ?_, ?_⟩
  · intro x hx
    have hx' := (m.domain.projections hx).2
    unfold W
    split
    · exact table_total (F := m.write ∘ A) (fun _ ↦ m.written _) _ hx'
    split
    · exact table_total (F := m.write ∘ b) (fun _ ↦ m.written _) _ hx'
    exact table_total (F := m.write ∘ c) (fun _ ↦ m.written _) _ hx'
  · funext i
    have he (q : Fraction) : W (m.write ((0 : ℕ), i, q)) = m.write (0 : ℕ) ↔ fraction q < a i := by
      change W (ZFSet.pair (zfNat 0) (m.write (i, q))) = _ ↔ _
      simp only [W, unpack_pair, ite_true, table_get, Function.comp_apply, m.inj.eq_iff, A]
      split <;> simp_all
    exact (congrArg amount (funext fun q ↦ propext (he q))).trans (amount_lower _)
  · funext i
    apply get_of_eq
    change W (ZFSet.pair (zfNat 1) (m.write i)) = _
    simp only [W, unpack_pair, PartitionForcing.zfNat_injective.eq_iff, one_ne_zero, ite_false,
      ite_true, table_get, Function.comp_apply]
  · funext i
    apply get_of_eq
    change W (ZFSet.pair (zfNat 2) (m.write i)) = _
    simp only [W, unpack_pair, PartitionForcing.zfNat_injective.eq_iff,
      show (2 : ℕ) ≠ 0 from by decide, show (2 : ℕ) ≠ 1 from by decide, ite_false,
      table_get, Function.comp_apply]

theorem Arith.fix {P : ZFSet.{u} → Oracle.{u} → α → Prop}
    (h : m.Arith P) {f : ZFSet.{u} → Oracle.{u}} (hf : m.Visible f) :
    m.Arith (fun t _ ↦ P t (f t)) := by
  obtain ⟨_, ht, he⟩ := h.eval hf
  exact Arith.start ht he

theorem choose_data [Numerical m] (hm : m.Complete)
    {R : ZFSet.{u} → (α → ℝ) → (β → ℕ) → (γ → Finset ℕ) → Prop}
    (h : ∀ a b c, m.Scalar a → m.Fn b → m.Fn c →
      m.Arith (fun t f (_ : ℕ) ↦ R t (a t f) (b t f) (c t f))) :
    ∃ (a : ZFSet.{u} → α → ℝ) (b : ZFSet.{u} → β → ℕ) (c : ZFSet.{u} → γ → Finset ℕ),
      m.Scalar (fun t _ ↦ a t) ∧ m.Fn (fun t _ ↦ b t) ∧ m.Fn (fun t _ ↦ c t) ∧
      ∀ t ∈ m.space, (∃ a b c, R t a b c) → R t (a t) (b t) (c t) := by
  have ha := Scalar.realAt (α := α) m 0
  have hb := Fn.get (α := β) (β := ℕ) m 1
  have hc := Fn.get (α := γ) (β := Finset ℕ) m 2
  obtain ⟨w, hw, he⟩ := (h _ _ _ ha hb hc).select hm 0
  refine ⟨fun t ↦ m.realAt (w t) 0, fun t ↦ m.get (w t) 1, fun t ↦ m.get (w t) 2,
    Arith.fix ha hw, Arith.fix hb hw, Arith.fix hc hw, ?_⟩
  rintro t ht ⟨a, b, c, hr⟩
  obtain ⟨g, hg, rfl, rfl, rfl⟩ := store m a b c
  exact he _ ht ⟨_, hg, hr⟩

end Language

end TopologyByExample.Forcing.CaptureSmall
