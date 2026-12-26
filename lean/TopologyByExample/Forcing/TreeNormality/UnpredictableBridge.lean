/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TreeNormality.Unpredictable
public import TopologyByExample.Forcing.TreeNormality.UnpredictableModel
import TopologyByExample.Forcing.Internal.Naturals
import all TopologyByExample.Forcing.CoherentNormality.Bridge
import all TopologyByExample.Forcing.SplittingCompacta.Bridge

/-!
# The unpredictability principle in the universe

In the universe of all sets the internal unpredictability principle is the statement about types.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

namespace TopologyByExample.Forcing.CoherentNormality

open TransitiveModel Set OrdinalCombinatorics
  TopologyByExample.Forcing.SplittingCompacta TopologyByExample.CoherentNormality

/-- The code of a countable ordinal. -/
local notation "cod" => SplittingCompacta.val

/-- The relation between three ordinals and a number which is coded by a set. -/
private def decQ (Q : ZFSet.{0}) (e : OmegaOne) (m : ℕ) (a i : OmegaOne) : Prop :=
  Rel₄ Q (cod e) (zfNat m) (cod a) (cod i)

private theorem exists_val {P : ZFSet.{0} → Prop} {d : OmegaOne} :
    (∃ x ∈ cod d, P x) ↔ ∃ b < d, P (cod b) := by
  have := (forall_val (P := fun x ↦ ¬ P x) (d := d)).not
  push Not at this
  exact this

private theorem answers_iff {Q : ZFSet.{0}} {r : OmegaOne → OmegaOne} {e : OmegaOne} {m : ℕ} :
    Answers W Q (graphCode cod cod r) (cod e) (zfNat m) ↔ ∃ a < e, decQ Q e m a (r a) := by
  refine exists_val.trans (exists_congr fun a ↦ and_congr_right fun _ ↦ exists_W.trans ?_)
  simp only [mem_graphCode val_injective val_injective, exists_eq_left', decQ]

private theorem closedUnder_iff {h : OmegaOne → OmegaOne} {e : OmegaOne} :
    ClosedUnder W (graphCode cod cod h) (cod e) ↔ (∃ b, b < e) ∧ ∀ b < e, h b < e := by
  simp only [ClosedUnder, exists_W, forall_W, forall_val, val_mem_val,
    mem_graphCode val_injective val_injective, forall_eq']

private theorem failsBelow_iff {Q : ZFSet.{0}} {E A : Set OmegaOne} {r h : OmegaOne → OmegaOne} :
    FailsBelow W ZFSet.omega (enc cod E) Q (enc cod A) (graphCode cod cod r)
      (graphCode cod cod h) ↔ ∃ e ∈ E, (∃ b, b < e) ∧ (∀ b < e, h b < e) ∧
      ((e ∈ A ∧ ∀ n : ℕ, ∃ m, n < m ∧ ¬ ∃ a < e, decQ Q e m a (r a)) ∨
        (e ∉ A ∧ ∀ n : ℕ, ∃ m, n < m ∧ ∃ a < e, decQ Q e m a (r a))) := by
  simp only [FailsBelow, Mispredicts, exists_W, forall_mem_omega, exists_mem_omega,
    closedUnder_iff, code_mem_enc val_injective, zfNat_mem_iff, answers_iff, and_assoc]

private theorem forall_fun' {P : ZFSet.{0} → Prop} :
    (∀ p ∈ U, ZFSet.IsFunc W W p → P p) ↔
      ∀ p : OmegaOne → OmegaOne, P (graphCode cod cod p) := by
  have := (exists_fun' (P := fun p ↦ ¬ P p)).not
  push Not at this
  exact this

private theorem stationary_iff {E : Set OmegaOne} : Stationary U W (enc cod E) ↔
    ∀ h : OmegaOne → OmegaOne, ∃ e ∈ E, (∃ b, b < e) ∧ ∀ b < e, h b < e := by
  refine forall_fun'.trans (forall_congr' fun h ↦ exists_W.trans (exists_congr fun e ↦ ?_))
  rw [closedUnder_iff, code_mem_enc val_injective]

private theorem unpredictable_iff {E : Set OmegaOne} {Q : ZFSet.{0}} :
    HasUnpredictableSet U W ZFSet.omega (enc cod E) Q ↔ ∃ A : Set OmegaOne,
      ∀ r h : OmegaOne → OmegaOne, ∃ e ∈ E, (∃ b, b < e) ∧ (∀ b < e, h b < e) ∧
      ((e ∈ A ∧ ∀ n : ℕ, ∃ m, n < m ∧ ¬ ∃ a < e, decQ Q e m a (r a)) ∨
        (e ∉ A ∧ ∀ n : ℕ, ∃ m, n < m ∧ ∃ a < e, decQ Q e m a (r a))) := by
  have key (A : Set OmegaOne) : (∀ r ∈ U, ZFSet.IsFunc W W r → ∀ h ∈ U, ZFSet.IsFunc W W h →
      FailsBelow W ZFSet.omega (enc cod E) Q (enc cod A) r h) ↔ ∀ r h : OmegaOne → OmegaOne,
      ∃ e ∈ E, (∃ b, b < e) ∧ (∀ b < e, h b < e) ∧
      ((e ∈ A ∧ ∀ n : ℕ, ∃ m, n < m ∧ ¬ ∃ a < e, decQ Q e m a (r a)) ∨
        (e ∉ A ∧ ∀ n : ℕ, ∃ m, n < m ∧ ∃ a < e, decQ Q e m a (r a))) :=
    forall_fun'.trans (forall_congr' fun r ↦ forall_fun'.trans
      (forall_congr' fun h ↦ failsBelow_iff))
  constructor
  · rintro ⟨A, -, hA, h⟩
    rw [← enc_read (g := cod) fun x hx ↦ (mem_aleph1 x).mp (hA hx)] at h
    exact ⟨_, (key _).mp h⟩
  · rintro ⟨A, h⟩
    exact ⟨_, mem_univ _, enc_subset A, (key A).mpr h⟩

/-- The code of a relation between three ordinals and a number. -/
private def codeQ (Q : OmegaOne → ℕ → OmegaOne → OmegaOne → Prop) : ZFSet.{0} :=
  enc (fun p : (OmegaOne × ℕ) × OmegaOne × OmegaOne ↦
    ZFSet.pair (ZFSet.pair (cod p.1.1) (zfNat p.1.2)) (ZFSet.pair (cod p.2.1) (cod p.2.2)))
    {p | Q p.1.1 p.1.2 p.2.1 p.2.2}

private theorem decQ_codeQ (Q : OmegaOne → ℕ → OmegaOne → OmegaOne → Prop) :
    decQ (codeQ Q) = Q := by
  funext e m a i
  refine propext (code_mem_enc (g := fun p : (OmegaOne × ℕ) × OmegaOne × OmegaOne ↦
    ZFSet.pair (ZFSet.pair (cod p.1.1) (zfNat p.1.2)) (ZFSet.pair (cod p.2.1) (cod p.2.2)))
    (fun p q h ↦ ?_) (A := {p | Q p.1.1 p.1.2 p.2.1 p.2.2}) (a := ((e, m), (a, i))))
  obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp h
  obtain ⟨h₁, h₃⟩ := ZFSet.pair_inj.mp h₁
  obtain ⟨h₂, h₄⟩ := ZFSet.pair_inj.mp h₂
  exact Prod.ext (Prod.ext (val_injective h₁) (zfNat_injective h₃))
    (Prod.ext (val_injective h₂) (val_injective h₄))

/-- In the universe the internal unpredictability principle is the statement about types. -/
public theorem unpredictabilityPrincipleIn_univ :
    UnpredictabilityPrincipleIn (Set.univ : Set ZFSet.{0}) ↔ UnpredictabilityPrinciple := by
  constructor
  · intro h E Q hE
    have := h (enc cod E) (mem_univ _) (enc_subset E) (stationary_iff.mpr hE) (codeQ Q)
      (mem_univ _)
    rwa [unpredictable_iff, decQ_codeQ] at this
  · refine fun h ↦ forall_sub.mpr fun E hE Q _ ↦ unpredictable_iff.mpr (h E _ ?_)
    exact stationary_iff.mp hE

end TopologyByExample.Forcing.CoherentNormality
