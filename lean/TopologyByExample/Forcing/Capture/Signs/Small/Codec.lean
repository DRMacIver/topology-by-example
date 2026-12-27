/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Pack
public import TopologyByExample.Forcing.Capture.Signs.Small.Syntax

/-!
# Representing countable types in the language

Natural numbers, pairs and finite collections are represented by the
corresponding hereditarily finite objects. Their images can be recognized
by a trace test.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Language

/-- A countable type represented by finite objects. -/
class Codec (m : Language.{u}) (α : Type*) where
  /-- Encoding of each element. -/
  encode : α → ZFSet.{u}
  /-- Distinct codes. -/
  inj : Function.Injective encode
  /-- Codes are objects. -/
  mem : ∀ a, encode a ∈ m.objects
  /-- The range of codes is a test. -/
  known : Unary m.space m.tests (fun x ↦ ∃ a, encode a = x)

variable {m : Language.{u}} {α β : Type*}

/-- Write a value as an object. -/
abbrev write (m : Language.{u}) [Codec m α] (a : α) : ZFSet.{u} :=
  Codec.encode (m := m) a

theorem inj (m : Language.{u}) [Codec m α] : Function.Injective (m.write (α := α)) :=
  Codec.inj

theorem written (m : Language.{u}) [Codec m α] (a : α) : m.write a ∈ m.objects :=
  Codec.mem a

theorem arg (m : Language.{u}) [Codec m α] (a : α) : m.write a ∈ m.space :=
  m.sub (m.written a)

theorem encoded (m : Language.{u}) (α : Type*) [Codec m α] :
    Unary m.space m.tests (fun x ↦ ∃ a : α, m.write a = x) := Codec.known

instance nat (m : Language.{u}) : Codec m ℕ where
  encode := zfNat
  inj := zfNat_injective
  mem := fun n ↦ m.domain.nat (zfNat_mem_omega n)
  known := by
    refine Read.of_iff m.alg.toDomain (Read.pred m.alg m.naturals (.var 0)) fun _ _ ↦ ?_
    exact mem_omega_iff.trans (exists_congr fun _ ↦ eq_comm)

instance fin (m : Language.{u}) (n : ℕ) : Codec m (Fin n) where
  encode := pos
  inj := pos_inj
  mem := fun i ↦ m.domain.nat (pos_omega i)
  known := by
    exact Read.of_iff m.alg.toDomain
      (Read.mem m.alg (.var 0) (.const (m.arg n))) fun _ _ ↦ mem_pos

instance bool (m : Language.{u}) : Codec m Bool where
  encode b := if b then zfNat 1 else zfNat 0
  inj := by
    intro a b h
    have hn : zfNat.{u} 0 ≠ zfNat 1 := zfNat_injective.ne (by decide)
    cases a <;> cases b <;> simp_all
  mem := by
    intro b
    split <;> exact m.domain.nat (zfNat_mem_omega _)
  known := by
    have h := m.alg
    have h₀ := m.alg.nat (zfNat_mem_omega 0)
    have h₁ := m.alg.nat (zfNat_mem_omega 1)
    have ht : Unary m.space m.tests fun x ↦ zfNat 0 = x ∨ zfNat 1 = x := by trace_def h
    exact Read.of_iff h.toDomain ht fun _ _ ↦ by simp

instance prod (m : Language.{u}) [Codec m α] [Codec m β] : Codec m (α × β) where
  encode a := ZFSet.pair (m.write a.1) (m.write a.2)
  inj := by
    intro a b h
    exact Prod.ext (m.inj (ZFSet.pair_inj.mp h).1) (m.inj (ZFSet.pair_inj.mp h).2)
  mem := fun a ↦ m.domain.pair (m.written a.1) (m.written a.2)
  known := by
    have h := m.alg
    have ht : Unary m.space m.tests fun x ↦
        ZFSet.pair (unpack x).1 (unpack x).2 = x ∧
        (∃ a : α, m.write a = (unpack x).1) ∧ (∃ b : β, m.write b = (unpack x).2) := by
      trace_def h [m.encoded α, m.encoded β]
    refine Read.of_iff h.toDomain ht fun ρ _ ↦ ?_
    constructor
    · rintro ⟨hx, ⟨a, ha⟩, ⟨b, hb⟩⟩
      exact ⟨(a, b), (congrArg₂ ZFSet.pair ha hb).trans hx⟩
    · rintro ⟨⟨a, b⟩, he⟩
      rw [← he]
      exact by simp

instance finset (m : Language.{u}) [Codec m α] : Codec m (Finset α) where
  encode := pack m.write
  inj := pack_inj m.inj
  mem := fun _ ↦ pack_mem m.domain fun a _ ↦ m.written a
  known := by
    classical
    have h := m.alg
    have hk := m.known
    have ht : Unary m.space m.tests fun x ↦
        x ∈ m.objects ∧ ∀ i ∈ x, ∃ a : α, m.write a = i := by
      trace_def h [m.encoded α]
    refine Read.of_iff h.toDomain ht fun ρ _ ↦ ?_
    constructor
    · rintro ⟨hx, hh⟩
      have hfin := (m.finite _ hx).preimage (m.inj (α := α)).injOn
      refine ⟨hfin.toFinset, ZFSet.ext fun y ↦ mem_pack.trans ?_⟩
      simp only [Set.Finite.mem_toFinset, Set.mem_preimage, Set.mem_ofPred_eq]
      exact ⟨fun ⟨_, ha, he⟩ ↦ he ▸ ha, fun hy ↦ by
        obtain ⟨a, ha⟩ := hh y hy
        exact ⟨a, ha.symm ▸ hy, ha⟩⟩
    rintro ⟨s, he⟩
    rw [← he]
    refine ⟨pack_mem m.domain fun a _ ↦ m.written a, fun i hi ↦ ?_⟩
    obtain ⟨a, _, ha⟩ := mem_pack.mp hi
    exact ⟨a, ha⟩

@[simp] theorem write_nat (m : Language.{u}) (n : ℕ) : m.write n = zfNat n := rfl

@[simp] theorem write_pair (m : Language.{u}) [Codec m α] [Codec m β] (a : α) (b : β) :
    m.write (a, b) = ZFSet.pair (m.write a) (m.write b) := rfl

@[simp] theorem write_finset (m : Language.{u}) [Codec m α] (s : Finset α) :
    m.write s = pack m.write s := rfl

end Language

end TopologyByExample.Forcing.CaptureSmall
