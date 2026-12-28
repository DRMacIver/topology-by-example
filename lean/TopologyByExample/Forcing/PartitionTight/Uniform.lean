/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Model.Elements
public import TopologyByExample.Forcing.PartitionForcing.Definability
public import TopologyByExample.Forcing.PartitionTight.Arithmetic
public import TopologyByExample.Forcing.PartitionTight.Labels
import TopologyByExample.Forcing.CreatureQSet.Primitive
import TopologyByExample.Forcing.Model.Naturals

/-!
# Uniformly arithmetical relations in transitive models

The sets of natural numbers in a transitive model of set theory are closed under arithmetical
definitions. We also show that a relation between sets of natural numbers which is defined by an
arithmetical formula is definable over the model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PartitionTight

open TransitiveModel PartitionForcing CreatureQSet Encodable

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {α β : Type*} [Primcodable α] [Primcodable β]

/-- The subsets of `ω` are the sets of the form `natSet S`. -/
theorem exists_natSet {x : ZFSet.{u}} (hx : x ⊆ ZFSet.omega) : ∃ S : Set ℕ, natSet S = x := by
  refine ⟨{n | zfNat n ∈ x}, ZFSet.ext fun z ↦ ⟨fun h ↦ ?_, fun h ↦ ?_⟩⟩
  · obtain ⟨-, n, hn, rfl⟩ := ZFSet.mem_sep.mp h
    exact hn
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp (hx h)
    exact zfNat_mem_natSet.mpr h

/-- The sets `natSet S` are subsets of `ω`. -/
theorem natSet_subset (S : Set ℕ) : natSet.{u} S ⊆ ZFSet.omega := fun _ h ↦ (ZFSet.mem_sep.mp h).1

/-- Definable sets of natural numbers belong to the model. -/
theorem mem_reals {P : ZFSet.{u} → Prop} (hP : Definable1 V P) {S : Set ℕ}
    (h : ∀ n, P (zfNat n) ↔ n ∈ S) : S ∈ reals V := by
  have h' := pairSep_mem (P := fun x _ ↦ P x) (M := V) (by
    unfold Definable2
    exact Definable1.app hP (DefTerm.var 0)) omega_mem (singleton_mem (empty_mem V))
  suffices h : natSet S = dom _ from (show natSet S ∈ V from h ▸ dom_mem h')
  ext z
  rw [mem_dom]
  constructor
  · intro hz
    obtain ⟨hz, n, hn, rfl⟩ := ZFSet.mem_sep.mp hz
    exact ⟨∅, ZFSet.mem_pairSep.mpr ⟨_, hz, _, ZFSet.mem_singleton.mpr rfl, rfl, (h n).mpr hn⟩⟩
  · rintro ⟨y, hy⟩
    obtain ⟨_, hz, _, -, he, hz'⟩ := ZFSet.mem_pairSep.mp hy
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hz
    exact zfNat_mem_natSet.mpr ((h n).mp hz')

/-- **The sets of natural numbers in a transitive model are closed under arithmetical
definitions.** -/
theorem arithClosed_reals : ArithClosed (reals V) := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  refine ⟨?_, fun {S} hS ↦ ?_, fun {S T} hS hT ↦ ?_, fun {S} hS ↦ ?_, fun {S f} hS hf ↦ ?_⟩
  · refine mem_reals (P := fun x ↦ x = ∅) (by zfdef) fun n ↦ ?_
    exact ⟨fun h ↦ zfNat_injective (h.trans rfl), fun h ↦ by rw [Set.mem_singleton_iff.mp h]; rfl⟩
  · have hS : natSet.{u} S ∈ V := hS
    exact mem_reals (P := fun x ↦ ¬ x ∈ natSet S) (by zfdef) fun n ↦ by simp
  · have hS : natSet.{u} S ∈ V := hS
    have hT : natSet.{u} T ∈ V := hT
    exact mem_reals (P := fun x ↦ x ∈ natSet S ∧ x ∈ natSet T) (by zfdef) fun n ↦ by simp
  · have hS : natSet.{u} S ∈ V := hS
    obtain ⟨φ, hφ, h⟩ := exists_graph_of_primrec (V := V) (f := Nat.pair) Primrec₂.natPair
    refine mem_reals (P := fun x ↦ ∃ y ∈ ZFSet.omega.{u}, ∃ z ∈ ZFSet.omega.{u},
      ZFSet.pair (ZFSet.pair x y) z ∈ φ ∧ z ∈ natSet S) (by zfdef) fun n ↦ ?_
    simp only [exists_mem_omega, h, zfNat_mem_natSet]
    simp
  · have hS : natSet.{u} S ∈ V := hS
    obtain ⟨φ, hφ⟩ := exists_width_of_primrec (V := V) hf
    have hφV := hφ.mem
    refine mem_reals (P := fun x ↦ ∃ y ∈ ZFSet.omega.{u}, ZFSet.pair x y ∈ φ ∧ y ∈ natSet S)
      (by zfdef) fun n ↦ ?_
    simp only [exists_mem_omega, CreatureQSet.Width.pair_iff hφ, zfNat_mem_natSet]
    simp

/-- A relation between two sets of natural numbers and an element of a countable type is
arithmetical, uniformly in the sets. -/
def UAr (V : Set ZFSet.{u}) (R : Set ℕ → Set ℕ → α → Prop) : Prop :=
  ∃ P : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop, Definable3 V P ∧
    ∀ G U : Set ℕ, G ∈ reals V → U ∈ reals V → ∀ n : ℕ,
      P (natSet G) (natSet U) (zfNat n) ↔ ∃ a, decode n = some a ∧ R G U a

namespace UAr

variable {R Q : Set ℕ → Set ℕ → α → Prop}

omit [TransitiveModel V] in
/-- Equivalent properties. -/
theorem of_iff (h : UAr V R) (e : ∀ G U a, R G U a ↔ Q G U a) : UAr V Q := by
  have : R = Q := funext fun G ↦ funext fun U ↦ funext fun a ↦ propext (e G U a)
  exact this ▸ h

/-- For fixed sets in the model the property is arithmetical. -/
theorem ar (h : UAr V R) {G U : Set ℕ} (hG : G ∈ reals V) (hU : U ∈ reals V) :
    Ar (reals V) (R G U) := by
  obtain ⟨P, hP, h⟩ := h
  have hG' : natSet.{u} G ∈ V := hG
  have hU' : natSet.{u} U ∈ V := hU
  exact mem_reals (P := fun x ↦ P (natSet G) (natSet U) x) (by zfdef [hP]) (h G U hG hU)

/-- A sentence defines a relation which belongs to the model. -/
theorem definable {R : Set ℕ → Set ℕ → Prop} (h : UAr V fun G U (_ : ℕ) ↦ R G U) :
    ∃ P : ZFSet.{u} → ZFSet.{u} → Prop, Definable2 V P ∧ ∀ G U : Set ℕ, G ∈ reals V →
      U ∈ reals V → (P (natSet G) (natSet U) ↔ R G U) := by
  obtain ⟨P, hP, h⟩ := h
  exact ⟨fun g u ↦ P g u (zfNat 0), by zfdef [hP], fun G U hG hU ↦ (h G U hG hU 0).trans (by simp)⟩

/-- Substitution of a primitive recursive function. -/
theorem comp {P : Set ℕ → Set ℕ → β → Prop} (h : UAr V P) {f : α → β} (hf : Primrec f) :
    UAr V (fun G U a ↦ P G U (f a)) := by
  obtain ⟨P', hP', h⟩ := h
  have hF : Primrec fun n : ℕ ↦ ((decode n : Option α).map fun a ↦ encode (f a) + 1).getD 0 :=
    Primrec.option_getD.comp (Primrec.option_map .decode
      (Primrec.succ.comp (Primrec.encode.comp (hf.comp .snd)))) (.const 0)
  obtain ⟨φ, hφ⟩ := exists_width_of_primrec (V := V) (Primrec.nat_iff.mp hF)
  have hφV := hφ.mem
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  refine ⟨fun g u x ↦ ∃ y ∈ ZFSet.omega.{u}, ZFSet.pair x (insert y y) ∈ φ ∧ P' g u y,
    by zfdef [hP'], fun G U hG hU n ↦ ?_⟩
  simp only [exists_mem_omega, h G U hG hU]
  have hs (k : ℕ) : ZFSet.pair (zfNat.{u} n) (insert (zfNat k) (zfNat k)) ∈ φ ↔
      k + 1 = ((decode n : Option α).map fun a ↦ encode (f a) + 1).getD 0 :=
    CreatureQSet.Width.pair_iff hφ (m := k + 1)
  simp only [hs]
  cases hn : (decode n : Option α) with
  | none => simp
  | some a => simp

/-- Decidable properties with a primitive recursive decision function. -/
theorem prim {R : α → Prop} (h : PrimrecPred R) : UAr V (fun _ _ ↦ R) := by
  obtain ⟨_, h⟩ := h
  have hF : Primrec fun n : ℕ ↦ ((decode n : Option α).map fun a ↦
      encode (decide (R a))).getD 0 :=
    Primrec.option_getD.comp (Primrec.option_map .decode
      (Primrec.encode.comp (h.comp .snd))) (.const 0)
  obtain ⟨φ, hφ⟩ := exists_width_of_primrec (V := V) (Primrec.nat_iff.mp hF)
  have hφV := hφ.mem
  have h1 : zfNat.{u} 1 ∈ V := zfNat_mem 1
  refine ⟨fun g u x ↦ ZFSet.pair x (zfNat 1) ∈ φ, by zfdef, fun G U hG hU n ↦ ?_⟩
  simp only [CreatureQSet.Width.pair_iff hφ]
  cases hn : (decode n : Option α) with
  | none => simp
  | some a =>
    by_cases ha : R a
    · simp [ha]
    · simp [ha]

/-- Membership in the first set. -/
theorem mem_left {f : α → ℕ} (hf : Primrec f) : UAr V (fun G _ a ↦ f a ∈ G) :=
  comp (P := fun G _ n ↦ n ∈ G) ⟨fun g _ x ↦ x ∈ g, by zfdef, fun G U _ _ n ↦ by simp⟩ hf

/-- Membership in the second set. -/
theorem mem_right {f : α → ℕ} (hf : Primrec f) : UAr V (fun _ U a ↦ f a ∈ U) :=
  comp (P := fun _ U n ↦ n ∈ U) ⟨fun _ u x ↦ x ∈ u, by zfdef, fun G U _ _ n ↦ by simp⟩ hf

/-- Conjunction. -/
theorem and (h : UAr V R) (h' : UAr V Q) : UAr V (fun G U a ↦ R G U a ∧ Q G U a) := by
  obtain ⟨P, hP, h⟩ := h
  obtain ⟨P', hP', h'⟩ := h'
  refine ⟨fun g u x ↦ P g u x ∧ P' g u x, by zfdef [hP, hP'], fun G U hG hU n ↦ ?_⟩
  simp only [h G U hG hU, h' G U hG hU]
  cases hn : (decode n : Option α) with
  | none => simp
  | some a => simp

/-- Negation. -/
theorem not (h : UAr V R) : UAr V (fun G U a ↦ ¬ R G U a) := by
  have h1 : UAr V (fun _ _ (_ : α) ↦ True) := prim (PrimrecPred.of_eq
    (p := fun _ : α ↦ (0 : ℕ) = 0) (Primrec.eq.comp (.const 0) (.const 0)) (by simp))
  obtain ⟨P, hP, h⟩ := h
  obtain ⟨P', hP', h'⟩ := h1
  refine ⟨fun g u x ↦ P' g u x ∧ ¬ P g u x, by zfdef [hP, hP'], fun G U hG hU n ↦ ?_⟩
  simp only [h G U hG hU, h' G U hG hU]
  cases hn : (decode n : Option α) with
  | none => simp
  | some a => simp

/-- Disjunction. -/
theorem or (h : UAr V R) (h' : UAr V Q) : UAr V (fun G U a ↦ R G U a ∨ Q G U a) :=
  (not (and (not h) (not h'))).of_iff fun _ _ _ ↦ by tauto

/-- Implication. -/
theorem imp (h : UAr V R) (h' : UAr V Q) : UAr V (fun G U a ↦ R G U a → Q G U a) :=
  (not (and h (not h'))).of_iff fun _ _ _ ↦ by tauto

/-- Equivalence. -/
theorem iff (h : UAr V R) (h' : UAr V Q) : UAr V (fun G U a ↦ (R G U a ↔ Q G U a)) :=
  (and (imp h h') (imp h' h)).of_iff fun _ _ _ ↦ by tauto

/-- Existential quantification. -/
theorem ex {P : Set ℕ → Set ℕ → α → β → Prop}
    (h : UAr V (fun G U (p : α × β) ↦ P G U p.1 p.2)) : UAr V (fun G U a ↦ ∃ b, P G U a b) := by
  obtain ⟨P', hP', h⟩ := h
  obtain ⟨φ, hφ, hp⟩ := exists_graph_of_primrec (V := V) (f := Nat.pair) Primrec₂.natPair
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  refine ⟨fun g u x ↦ ∃ y ∈ ZFSet.omega.{u}, ∃ z ∈ ZFSet.omega.{u},
    ZFSet.pair (ZFSet.pair x y) z ∈ φ ∧ P' g u z, by zfdef [hP'], fun G U hG hU n ↦ ?_⟩
  simp only [exists_mem_omega, hp, h G U hG hU]
  constructor
  · rintro ⟨k, _, rfl, ⟨a, b⟩, hd, hab⟩
    simp only [Encodable.decode_prod_val, Nat.unpair_pair] at hd
    cases hn : (decode n : Option α) with
    | none => simp [hn] at hd
    | some a' =>
      cases hk : (decode k : Option β) with
      | none => simp [hn, hk] at hd
      | some b' =>
        simp only [hn, hk, Option.bind_some, Option.map_some, Option.some.injEq,
          Prod.mk.injEq] at hd
        obtain ⟨rfl, rfl⟩ := hd
        exact ⟨_, rfl, _, hab⟩
  · rintro ⟨a, ha, b, hb⟩
    exact ⟨encode b, _, rfl, (a, b), by simp [Encodable.decode_prod_val, ha], hb⟩

/-- Universal quantification. -/
theorem all {P : Set ℕ → Set ℕ → α → β → Prop}
    (h : UAr V (fun G U (p : α × β) ↦ P G U p.1 p.2)) : UAr V (fun G U a ↦ ∀ b, P G U a b) :=
  (not (ex (P := fun G U a b ↦ ¬ P G U a b) (not h))).of_iff fun _ _ _ ↦ by simp

/-- Equality of primitive recursive functions. -/
theorem eq {f g : α → β} (hf : Primrec f) (hg : Primrec g) : UAr V (fun _ _ a ↦ f a = g a) := by
  classical exact prim (Primrec.eq.comp hf hg)

/-- Comparison of primitive recursive functions. -/
theorem le {f g : α → ℕ} (hf : Primrec f) (hg : Primrec g) : UAr V (fun _ _ a ↦ f a ≤ g a) :=
  prim (Primrec.nat_le.comp hf hg)

/-- Strict comparison of primitive recursive functions. -/
theorem lt {f g : α → ℕ} (hf : Primrec f) (hg : Primrec g) : UAr V (fun _ _ a ↦ f a < g a) :=
  prim (Primrec.nat_lt.comp hf hg)

/-- Membership in a list. -/
theorem listMem {f : α → β} {l : α → List β} (hf : Primrec f) (hl : Primrec l) :
    UAr V (fun _ _ a ↦ f a ∈ l a) := by
  classical
  exact (prim ((Primrec.eq (α := β)).exists_mem_list.comp hl hf)).of_iff fun _ _ _ ↦ by simp

/-- Initial segments. -/
theorem listPrefix {f g : α → List β} (hf : Primrec f) (hg : Primrec g) :
    UAr V (fun _ _ a ↦ f a <+: g a) :=
  (eq hf (Primrec.list_take.comp (Primrec.list_length.comp hf) hg)).of_iff fun _ _ _ ↦
    List.prefix_iff_eq_take.symm

/-- Inclusion of lists. -/
theorem listSubset {f g : α → List β} (hf : Primrec f) (hg : Primrec g) :
    UAr V (fun _ _ a ↦ f a ⊆ g a) :=
  (all (P := fun _ _ a b ↦ b ∈ f a → b ∈ g a) (imp (listMem .snd (hf.comp .fst))
    (listMem .snd (hg.comp .fst)))).of_iff fun _ _ _ ↦ Iff.rfl

end UAr

/-- Prove that a property is arithmetical in two sets, uniformly, or that a function is primitive
recursive, from the shape of the expression. The arguments are known facts of these kinds. -/
syntax "uarith" ("[" term,* "]")? : tactic

open Lean in
macro_rules
| `(tactic| uarith) => `(tactic| uarith [])
| `(tactic| uarith [$hs,*]) => do
  let alts ← hs.getElems.mapM fun t ↦ `(tactic| first
    | with_reducible exact $t
    | with_reducible refine Primrec.comp $t ?_
    | with_reducible refine Primrec₂.comp $t ?_ ?_
    | with_reducible refine UAr.comp $t ?_)
  let user ← alts.foldrM (init := ← `(tactic| fail)) fun a b ↦
    `(tactic| first | ($a:tactic) | ($b:tactic))
  `(tactic| repeat' ((try beta_reduce); first
    | with_reducible exact primrec_self
    | with_reducible exact Primrec.id
    | with_reducible exact Primrec.fst
    | with_reducible exact Primrec.snd
    | with_reducible exact Primrec.const _
    | ($user:tactic)
    | with_reducible refine Primrec.fst.comp ?_
    | with_reducible refine Primrec.snd.comp ?_
    | with_reducible refine Primrec.pair ?_ ?_
    | with_reducible refine Primrec.option_some.comp ?_
    | with_reducible refine Primrec.option_getD.comp ?_ ?_
    | with_reducible refine Primrec.encode.comp ?_
    | with_reducible refine Primrec.decode.comp ?_
    | with_reducible refine Primrec.list_getElem?.comp ?_ ?_
    | with_reducible refine Primrec.list_append.comp ?_ ?_
    | with_reducible refine Primrec.list_cons.comp ?_ ?_
    | with_reducible refine Primrec.list_length.comp ?_
    | with_reducible refine Primrec.list_take.comp ?_ ?_
    | with_reducible refine Primrec.list_drop.comp ?_ ?_
    | with_reducible refine Primrec.succ.comp ?_
    | with_reducible refine Primrec.nat_add.comp ?_ ?_
    | with_reducible refine Primrec.nat_sub.comp ?_ ?_
    | with_reducible refine UAr.and ?_ ?_
    | with_reducible refine UAr.or ?_ ?_
    | with_reducible refine UAr.not ?_
    | with_reducible refine UAr.eq ?_ ?_
    | with_reducible refine UAr.le ?_ ?_
    | with_reducible refine UAr.lt ?_ ?_
    | with_reducible refine UAr.listMem ?_ ?_
    | with_reducible refine UAr.listPrefix ?_ ?_
    | with_reducible refine UAr.listSubset ?_ ?_
    | with_reducible refine UAr.ex ?_
    | with_reducible refine UAr.all ?_
    | with_reducible refine UAr.mem_left ?_
    | with_reducible refine UAr.mem_right ?_
    | with_reducible refine UAr.iff ?_ ?_
    | with_reducible refine UAr.imp ?_ ?_))

end TopologyByExample.Forcing.PartitionTight
