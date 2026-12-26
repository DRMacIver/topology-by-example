/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Arith

/-!
# Substitution of coded functions

Graphs of functions are arithmetic predicates. Quantifying over a value
of a graph permits substitution, including substitution of values read
from the oracle.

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

/-- Function with an arithmetic graph. -/
def Fn (m : Language.{u}) {α β : Type*} [Codec m α] [Codec m β]
    (g : ZFSet.{u} → Oracle.{u} → α → β) :=
  m.Arith fun t f (p : α × β) ↦ g t f p.1 = p.2

variable {g h : ZFSet.{u} → Oracle.{u} → α → β} {k : ZFSet.{u} → Oracle.{u} → α → γ}

theorem Simple.fn {g : α → β} (hg : m.Simple g) : m.Fn (fun _ _ ↦ g) := by
  obtain ⟨e, he, hg⟩ := hg
  have ht : Binary m.space m.tests fun _ x ↦ e (unpack x).1 = (unpack x).2 :=
    Read.eq m.alg (expr_term he (.left (.var 1))) (.right (.var 1))
  refine Arith.start ht ?_
  rintro t _ ⟨a, b⟩
  rw [write_pair, unpack_pair, hg, m.inj.eq_iff]

theorem Fn.id : m.Fn fun _ _ (a : α) ↦ a := Simple.id.fn

theorem Fn.const (b : β) : m.Fn fun _ _ (_ : α) ↦ b := (Simple.const b).fn

theorem Arith.comp {P : ZFSet.{u} → Oracle.{u} → β → Prop} (hp : m.Arith P)
    (hg : m.Fn g) : m.Arith fun t f a ↦ P t f (g t f a) := by
  have h := Arith.ex (T := fun t f a b ↦ g t f a = b ∧ P t f b)
    (Arith.and hg (hp.pull Simple.id.snd))
  exact h.of_iff fun _ _ _ _ _ ↦ by simp

theorem Fn.pull {φ : γ → α} (hg : m.Fn g) (h : m.Simple φ) :
    m.Fn fun t f a ↦ g t f (φ a) := by
  have hs : m.Simple fun p : γ × β ↦ (φ p.1, p.2) := by
    obtain ⟨e, he, hφ⟩ := h
    refine ⟨_, .pair (he.comp (.left .var)) (.right .var), ?_⟩
    rintro ⟨a, b⟩
    simp [hφ]
  exact Arith.pull hg hs

theorem Fn.pair (hg : m.Fn g) (hk : m.Fn k) :
    m.Fn fun t f a ↦ (g t f a, k t f a) := by
  have h₁ : m.Simple fun p : α × β × γ ↦ (p.1, p.2.1) :=
    Simple.id.fst.pair Simple.id.snd.fst
  have h₂ : m.Simple fun p : α × β × γ ↦ (p.1, p.2.2) :=
    Simple.id.fst.pair Simple.id.snd.snd
  exact ((Arith.pull hg h₁).and (Arith.pull hk h₂)).of_iff fun _ _ _ _ _ ↦ Prod.mk.injEq .. |>.symm
    |>.to_iff

theorem Fn.comp {φ : ZFSet.{u} → Oracle.{u} → γ → α} (hg : m.Fn g) (h : m.Fn φ) :
    m.Fn fun t f a ↦ g t f (φ t f a) :=
  Arith.comp hg ((h.pull Simple.id.fst).pair Simple.id.snd.fn)

theorem Fn.fst {p : ZFSet.{u} → Oracle.{u} → α → β × γ} (hp : m.Fn p) :
    m.Fn fun t f a ↦ (p t f a).1 :=
  Simple.id.fst.fn.comp hp

theorem Fn.snd {p : ZFSet.{u} → Oracle.{u} → α → β × γ} (hp : m.Fn p) :
    m.Fn fun t f a ↦ (p t f a).2 :=
  Simple.id.snd.fn.comp hp

theorem Arith.eq (hg : m.Fn g) (hh : m.Fn h) : m.Arith fun t f a ↦ g t f a = h t f a :=
  Arith.comp hg (Fn.id.pair hh)

theorem Arith.mem {s : ZFSet.{u} → Oracle.{u} → α → Finset β}
    (hg : m.Fn g) (hs : m.Fn s) : m.Arith fun t f a ↦ g t f a ∈ s t f a := by
  have hp : m.Arith fun _ _ (p : β × Finset β) ↦ p.1 ∈ p.2 := by
    have a := m.alg
    have hh : Binary m.space m.tests fun _ p ↦ (unpack p).1 ∈ (unpack p).2 := by trace_def a
    refine start hh ?_
    rintro t _ ⟨b, r⟩
    rw [write_pair, unpack_pair, write_finset, mem_pack_iff m.inj]
  exact hp.comp (hg.pair hs)

theorem Arith.lt {g h : ZFSet.{u} → Oracle.{u} → α → ℕ}
    (hg : m.Fn g) (hh : m.Fn h) : m.Arith fun t f a ↦ g t f a < h t f a := by
  have hp : m.Arith fun _ _ (p : ℕ × ℕ) ↦ p.1 < p.2 := by
    have a := m.alg
    have he : Binary m.space m.tests fun _ p ↦ (unpack p).1 ∈ (unpack p).2 := by trace_def a
    refine start he ?_
    rintro t _ ⟨n, k⟩
    rw [write_pair, unpack_pair, write_nat, write_nat, zfNat_mem_iff]
  exact hp.comp (hg.pair hh)

theorem Arith.le {g h : ZFSet.{u} → Oracle.{u} → α → ℕ}
    (hg : m.Fn g) (hh : m.Fn h) : m.Arith fun t f a ↦ g t f a ≤ h t f a :=
  (lt hh hg).not.of_iff fun _ _ _ _ _ ↦ not_lt

theorem Arith.read (hg : m.Fn g) (hk : m.Fn k) :
    m.Arith fun t f a ↦ f (m.write (g t f a)) = m.write (k t f a) := by
  have hp : m.Arith fun _ f (p : β × γ) ↦ f (m.write p.1) = m.write p.2 := by
    refine ⟨_, Formula.lookup, ?_⟩
    rintro t _ f _ ⟨b, c⟩
    rw [write_pair, unpack_pair]
  exact hp.comp (hg.pair hk)

end Language

end TopologyByExample.Forcing.CaptureSmall
