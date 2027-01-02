/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OldReals.Basic
public import TopologyByExample.Forcing.OldReals.NumberPair
public import TopologyByExample.Forcing.OldReals.ProgramFormula
import TopologyByExample.Forcing.Model.Naturals

/-!
# A family of old reals inside a model

Within a transitive model, the functions and slaloms associated to a family of reals
are the relations whose paired codes belong to that family. To express arithmetic closure
by a single formula, we use the table of partial recursive programs. Closure under their
preimages is equivalent, in the presence of the other rules, to the usual requirement
for primitive recursive functions.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.OldReals

open TransitiveModel PartitionTight

/-- The family contains zero as a singleton and is closed under complements, intersections,
projections, and preimages under programs that may be partial. -/
def ArithmeticFamily (D : ZFSet.{u}) : Prop :=
  (∃ s ∈ D, ∀ n ∈ ZFSet.omega, n ∈ s ↔ n = zfNat 0) ∧
  (∀ s ∈ D, ∃ t ∈ D, ∀ n ∈ ZFSet.omega, n ∈ t ↔ n ∉ s) ∧
  (∀ s ∈ D, ∀ t ∈ D, ∃ r ∈ D, ∀ n ∈ ZFSet.omega, n ∈ r ↔ n ∈ s ∧ n ∈ t) ∧
  (∀ s ∈ D, ∃ t ∈ D, ∀ n ∈ ZFSet.omega, n ∈ t ↔ ∃ m ∈ ZFSet.omega, numPair n m ∈ s) ∧
  ∀ s ∈ D, ∀ c ∈ ZFSet.omega, ∃ t ∈ D, ∀ n ∈ ZFSet.omega,
    n ∈ t ↔ ∃ m ∈ ZFSet.omega, m ∈ s ∧ ZFSet.pair c (ZFSet.pair n m) ∈ primSet

/-- The graph `T` has a code in the family `D`. -/
def CodesGraph (D T : ZFSet.{u}) : Prop :=
  ∃ s ∈ D, ∀ n ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega, numPair n k ∈ s ↔ ZFSet.pair n k ∈ T

/-- Functions coded in an arithmetically closed family of reals dominate, and every
subfamily of these functions of size at most `ℵ₁` is captured by a slalom coded there. -/
def OldIn (V : Set ZFSet.{u}) [TransitiveModel V] : Prop :=
  ∃ D ∈ V, D ⊆ powersetIn V ZFSet.omega ∧ ArithmeticFamily D ∧
    (∀ g ∈ omegaFunsIn V, ∃ f ∈ omegaFunsIn V, CodesGraph D f ∧ EventuallyLe g f) ∧
    ∀ A ∈ V, A ⊆ omegaFunsIn V → HasInjectionIn V A (aleph1In V) →
      (∀ f ∈ A, CodesGraph D f) → ∃ T ∈ V, CodesGraph D T ∧ LocalizesIn V A T

variable {D T : ZFSet.{u}}

/-- Every element of the internal family is obtained from a set of numbers. -/
private theorem all_reals (hd : ∀ s ∈ D, s ⊆ ZFSet.omega) {P : ZFSet.{u} → Prop} :
    (∀ s ∈ D, P s) ↔ ∀ S ∈ reals D, P (natSet S) := by
  refine ⟨fun h _ hs ↦ h _ hs, fun h s hs ↦ ?_⟩
  obtain ⟨S, rfl⟩ := exists_natSet (hd s hs)
  exact h S hs

/-- Specifying membership on finite ordinals singles out a real. -/
private theorem exists_real (hd : ∀ s ∈ D, s ⊆ ZFSet.omega) {P : ZFSet.{u} → Prop} :
    (∃ s ∈ D, ∀ n ∈ ZFSet.omega, n ∈ s ↔ P n) ↔ {n | P (zfNat n)} ∈ reals D := by
  constructor
  · rintro ⟨s, hs, h⟩
    obtain ⟨S, rfl⟩ := exists_natSet (hd s hs)
    have he : S = {n | P (zfNat n)} :=
      Set.ext fun n ↦ zfNat_mem_natSet.symm.trans (h _ (zfNat_mem_omega n))
    exact he ▸ (show S ∈ reals D from hs)
  · intro h
    exact ⟨natSet {n | P (zfNat n)}, h, forall_mem_omega.mpr fun _ ↦ zfNat_mem_natSet⟩

/-- Reading a family as sets of ordinary natural numbers gives arithmetic closure. -/
theorem arithmeticFamily_iff (hd : ∀ s ∈ D, s ⊆ ZFSet.omega) :
    ArithmeticFamily D ↔ ArithClosed (reals D) := by
  simp only [ArithmeticFamily, all_reals hd, exists_real hd]
  simp only [forall_mem_omega, exists_mem_omega, numPair_zfNat, zfNat_mem_natSet,
    zfNat_injective.eq_iff]
  constructor
  · rintro ⟨hz, hc, hi, hp, hu⟩
    refine ⟨hz, fun hs ↦ hc _ hs, fun hs ht ↦ hi _ hs _ ht, fun hs ↦ hp _ hs, ?_⟩
    intro S f hs hf
    obtain ⟨c, h⟩ := exists_program.{u} hf
    change {n | f n ∈ S} ∈ reals D
    simpa only [h, exists_eq_right] using hu S hs c
  · intro h
    exact ⟨h.zero, fun _ hs ↦ h.compl hs, fun _ hs _ ht ↦ h.inter hs ht,
      fun _ hs ↦ h.proj hs, fun _ hs c ↦ preimage_mem h hs c⟩

/-- The codes for relations in a family agree with the arithmetical predicates
on pairs over its reals. -/
theorem codesGraph_iff (hd : ∀ s ∈ D, s ⊆ ZFSet.omega) {R : ℕ × ℕ → Prop}
    (hr : ∀ n k, ZFSet.pair (zfNat n) (zfNat k) ∈ T ↔ R (n, k)) :
    CodesGraph D T ↔ Ar (reals D) R := by
  let S := {q | ∃ p, Encodable.decode q = some p ∧ R p}
  have hm (n k : ℕ) : Nat.pair n k ∈ S ↔ R (n, k) := by
    change (∃ p, Encodable.decode (Encodable.encode (n, k)) = some p ∧ R p) ↔ _
    rw [Encodable.encodek]
    simp only [Option.some.injEq, exists_eq_left']
  change CodesGraph D T ↔ S ∈ reals D
  simp only [CodesGraph, forall_mem_omega, numPair_zfNat, hr, ← hm]
  constructor
  · rintro ⟨s, hs, h⟩
    obtain ⟨U, rfl⟩ := exists_natSet (hd s hs)
    have e : U = S := by
      ext q
      have := h q.unpair.1 q.unpair.2
      rwa [Nat.pair_unpair, zfNat_mem_natSet] at this
    exact e ▸ (show U ∈ reals D from hs)
  · exact fun hs ↦ ⟨natSet S, hs, fun _ _ ↦ zfNat_mem_natSet⟩

end TopologyByExample.Forcing.OldReals
