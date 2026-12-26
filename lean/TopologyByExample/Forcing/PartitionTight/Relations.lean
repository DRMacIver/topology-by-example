/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionTight.Closure
public import TopologyByExample.Forcing.PartitionTight.Switch
import TopologyByExample.Forcing.Internal.Naturals

/-!
# Arithmetical relations between nodes in elementary submodels

Finite sequences of labels are coded by natural numbers. We show that arithmetical relations between
these codes can be used in bounded formulas with parameters in an elementary submodel.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PartitionTight

open TransitiveModel PPointLimit CreatureQSet Encodable

/-- The code of a node. -/
def nd (w : Node) : ZFSet.{u} := zfNat (encode w)

/-- Codes are natural numbers. -/
theorem nd_mem_omega (w : Node) : nd.{u} w ∈ ZFSet.omega := zfNat_mem_omega _

/-- Every natural number is the code of a node. -/
theorem exists_encode (n : ℕ) : ∃ w : Node, encode w = n :=
  ⟨Denumerable.ofNat (List ℕ) n, Denumerable.encode_ofNat n⟩

/-- Different nodes have different codes. -/
theorem nd_injective : Function.Injective nd.{u} :=
  fun _ _ h ↦ encode_injective (zfNat_injective h)

/-- Quantifying over the codes of nodes. -/
theorem exists_node {P : ZFSet.{u} → Prop} : (∃ x ∈ ZFSet.omega.{u}, P x) ↔ ∃ w, P (nd w) := by
  rw [exists_mem_omega]
  exact ⟨fun ⟨n, h⟩ ↦ by obtain ⟨w, rfl⟩ := exists_encode n; exact ⟨w, h⟩, fun ⟨w, h⟩ ↦ ⟨_, h⟩⟩

/-- Quantifying over the codes of nodes. -/
theorem forall_node {P : ZFSet.{u} → Prop} : (∀ x ∈ ZFSet.omega.{u}, P x) ↔ ∀ w, P (nd w) := by
  refine ⟨fun h w ↦ h _ (nd_mem_omega w), fun h x hx ↦ ?_⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hx
  obtain ⟨w, rfl⟩ := exists_encode n
  exact h w

/-- Five nodes. -/
abbrev Node5 := Node × Node × Node × Node × Node

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ N A B : ZFSet.{u}}

/-- An arithmetical relation between five nodes is given by a bounded formula. -/
theorem ArithModel.exists_rel (h : ArithModel V θ N) {E : Node → Node → Node → Node → Node → Prop}
    (hE : Ar (reals N) (fun p : Node5 ↦ E p.1 p.2.1 p.2.2.1 p.2.2.2.1 p.2.2.2.2)) :
    ∃ R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop,
      (∀ a b c d e, R (nd a) (nd b) (nd c) (nd d) (nd e) ↔ E a b c d e) ∧
      ∀ t₁ t₂ t₃ t₄ t₅ : (ℕ → ZFSet.{u}) → ZFSet.{u}, BTerm N t₁ → BTerm N t₂ → BTerm N t₃ →
        BTerm N t₄ → BTerm N t₅ → BDef N (fun ρ ↦ R (t₁ ρ) (t₂ ρ) (t₃ ρ) (t₄ ρ) (t₅ ρ)) := by
  have hne := h.nonempty
  have hω := h.omega
  have hp := h.prim
  -- The components of the code of a quintuple are primitive recursive.
  have hf (f : Node5 → Node) (hf : Primrec f) : ∃ c : ℕ, ∀ (q : Node5) (w : Node),
      ZFSet.pair (zfNat c) (ZFSet.pair (zfNat (encode q)) (nd w)) ∈ primSet.{u} ↔ w = f q := by
    obtain ⟨c, hc⟩ := exists_program.{u} (Primrec.nat_iff.mp (Primrec.encode.comp (hf.comp
      (Primrec.option_getD.comp (Primrec.decode (α := Node5))
        (Primrec.const ([], [], [], [], []))))))
    refine ⟨c, fun q w ↦ ?_⟩
    rw [nd, hc, encodek, Option.getD_some, encode_inj]
  obtain ⟨c₁, h1⟩ := hf (fun p ↦ p.1) .fst
  obtain ⟨c₂, h2⟩ := hf (fun p ↦ p.2.1) (Primrec.fst.comp .snd)
  obtain ⟨c₃, h3⟩ := hf (fun p ↦ p.2.2.1) (Primrec.fst.comp (Primrec.snd.comp .snd))
  obtain ⟨c₄, h4⟩ := hf (fun p ↦ p.2.2.2.1)
    (Primrec.fst.comp (Primrec.snd.comp (Primrec.snd.comp .snd)))
  obtain ⟨c₅, h5⟩ := hf (fun p ↦ p.2.2.2.2)
    (Primrec.snd.comp (Primrec.snd.comp (Primrec.snd.comp .snd)))
  have hEN : natSet _ ∈ N := hE
  refine ⟨fun a b c d e ↦ ∃ q ∈ ZFSet.omega.{u}, q ∈ natSet {n | ∃ p : Node5, decode n = some p ∧
    E p.1 p.2.1 p.2.2.1 p.2.2.2.1 p.2.2.2.2} ∧ ZFSet.pair (zfNat c₁) (ZFSet.pair q a) ∈ primSet ∧
      ZFSet.pair (zfNat c₂) (ZFSet.pair q b) ∈ primSet ∧
      ZFSet.pair (zfNat c₃) (ZFSet.pair q c) ∈ primSet ∧
      ZFSet.pair (zfNat c₄) (ZFSet.pair q d) ∈ primSet ∧
      ZFSet.pair (zfNat c₅) (ZFSet.pair q e) ∈ primSet, fun a b c d e ↦ ?_,
    fun t₁ t₂ t₃ t₄ t₅ ht₁ ht₂ ht₃ ht₄ ht₅ ↦ ?_⟩
  · refine exists_mem_omega.trans ?_
    constructor
    · rintro ⟨n, hn, e1, e2, e3, e4, e5⟩
      obtain ⟨p, hp, hE⟩ := zfNat_mem_natSet.mp hn
      obtain rfl : encode p = n := by
        have := Denumerable.decode_eq_ofNat Node5 n
        rw [show (decode n : Option Node5) = some p from hp] at this
        rw [Option.some.inj this]
        exact Denumerable.encode_ofNat n
      rw [h1] at e1
      rw [h2] at e2
      rw [h3] at e3
      rw [h4] at e4
      rw [h5] at e5
      subst e1 e2 e3 e4 e5
      exact hE
    · intro hE
      exact ⟨encode ((a, b, c, d, e) : Node5), zfNat_mem_natSet.mpr ⟨_, encodek _, hE⟩,
        (h1 _ _).mpr rfl, (h2 _ _).mpr rfl, (h3 _ _).mpr rfl, (h4 _ _).mpr rfl, (h5 _ _).mpr rfl⟩
  · have hs (t : (ℕ → ZFSet.{u}) → ZFSet.{u}) (ht : BTerm N t) :
        BTerm N (fun ρ ↦ t (fun i ↦ ρ (i + 1))) := ht.shift
    have := h.nat c₁
    have := h.nat c₂
    have := h.nat c₃
    have := h.nat c₄
    have := h.nat c₅
    bdef hne [hs _ ht₁, hs _ ht₂, hs _ ht₃, hs _ ht₄, hs _ ht₅]

/-- Sets of nodes given by bounded formulas are arithmetical in the submodel. -/
theorem ArithModel.ar (h : ArithModel V θ N) {R : ZFSet.{u} → Prop} {P : Node → Prop}
    (hR : BDef N (fun ρ ↦ R (ρ 0))) (hP : ∀ w, R (nd w) ↔ P w) : Ar (reals N) P := by
  have := h.real hR
  unfold Ar
  convert this using 1
  ext n
  obtain ⟨w, rfl⟩ := exists_encode n
  change _ ↔ R (nd w)
  simp [hP]

end TopologyByExample.Forcing.PartitionTight
