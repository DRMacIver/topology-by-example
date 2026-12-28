/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PointKept.Readable
public import TopologyByExample.Forcing.Sequence.NaturalNumbers
public import TopologyByExample.Forcing.Sequence.Subtrees
import TopologyByExample.Forcing.Proper.ClubWitness
import TopologyByExample.Forcing.ProperForcingAxiom.Formulas
import TopologyByExample.Forcing.ProperForcingAxiom.Sentence
import TopologyByExample.Forcing.ProperForcingAxiom.Statement
import TopologyByExample.Forcing.ProperModels.TraceReflect
import TopologyByExample.Forcing.Submodels.FiniteCharacter

/-!
# Sequences of conditions in a submodel

We consider sequences of triples of a number, a condition and a finite set of tables. If such a
sequence belongs to a countable elementary submodel, then the trees and the sets of codes given by
the sequence are arithmetical in the sets of natural numbers of the submodel.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PointKept

open TransitiveModel PartitionForcing PartitionForcing.Different CreatureQSet CreatureQSet.Params
open MeasuredQSet RandomGuess PartitionTight Encodable ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ N f C 𝔽 B : ZFSet.{u}} {ℓ : ℕ → ℕ}
  {S F : ℕ → ZFSet.{u}}

/-- The sequence `f` consists of the triples of a number `ℓ i`, a member `S i` of `C` and a set
`F i` of pairs of a number and a member of `B`. -/
structure IsSeq (C 𝔽 B f : ZFSet.{u}) (ℓ : ℕ → ℕ) (S F : ℕ → ZFSet.{u}) : Prop where
  mem : ∀ i, ZFSet.pair (zfNat i) (ZFSet.pair (zfNat (ℓ i)) (ZFSet.pair (S i) (F i))) ∈ f
  unique : ∀ (i : ℕ) y, ZFSet.pair (zfNat i) y ∈ f →
    y = ZFSet.pair (zfNat (ℓ i)) (ZFSet.pair (S i) (F i))
  cond : ∀ i, S i ∈ C
  fin : ∀ i, F i ∈ 𝔽
  sub : ∀ i L H, ZFSet.pair L H ∈ F i → H ∈ B
  cone : ∀ i, ∀ v ∈ S i, subtreeAt (S i) v ∈ C

/-- Membership in the cone of a node, with bounded quantifiers. -/
theorem eq_cone_iff {c T v : ZFSet.{u}} : c = subtreeAt T v ↔ (∀ x ∈ c, x ∈ T ∧
    ((∀ y ∈ x, y ∈ v) ∨ ∀ y ∈ v, y ∈ x)) ∧
      ∀ x ∈ T, ((∀ y ∈ x, y ∈ v) ∨ ∀ y ∈ v, y ∈ x) → x ∈ c := by
  constructor
  · rintro rfl
    exact ⟨fun x hx ↦ mem_subtreeAt.mp hx, fun x hx h ↦ mem_subtreeAt.mpr ⟨hx, h⟩⟩
  · rintro ⟨h1, h2⟩
    exact ZFSet.ext fun x ↦ ⟨fun hx ↦ mem_subtreeAt.mpr (h1 x hx), fun hx ↦
      h2 x (mem_subtreeAt.mp hx).1 (mem_subtreeAt.mp hx).2⟩

namespace IsSeq

variable (h : IsSeq C 𝔽 B f ℓ S F)

include h

/-- The entries of the sequence. -/
theorem entry_iff {i : ℕ} {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} :
    (∃ m ∈ ZFSet.omega, ∃ z ∈ ZFSet.prod C 𝔽, ZFSet.pair (zfNat i) (ZFSet.pair m z) ∈ f ∧
      ∃ T ∈ C, ∃ G ∈ 𝔽, z = ZFSet.pair T G ∧ R m T G) ↔ R (zfNat (ℓ i)) (S i) (F i) := by
  constructor
  · rintro ⟨m, -, z, -, hz, T, -, G, -, rfl, hR⟩
    obtain ⟨rfl, h1⟩ := ZFSet.pair_inj.mp (h.unique i _ hz)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    exact hR
  · exact fun hR ↦ ⟨_, zfNat_mem_omega _, _, ZFSet.pair_mem_prod.mpr ⟨h.cond i, h.fin i⟩, h.mem i,
      _, h.cond i, _, h.fin i, rfl, hR⟩

/-- **The levels of a sequence in a submodel are arithmetical.** -/
theorem ar_level (hN : ArithModel V θ N) (hf : f ∈ N) (hC : C ∈ N) (h𝔽 : 𝔽 ∈ N) :
    Ar (reals N) fun p : ℕ × ℕ ↦ ℓ p.1 = p.2 := by
  have hne := hN.nonempty
  have hω := hN.omega
  have hCF := PPointLimit.Model.prod_mem hN.model hC h𝔽
  have h𝒩 := hN.arithClosed
  obtain ⟨φ, hφ, hφi⟩ := exists_rel_model hN (R := fun n i v ↦ encode (i, v) = n)
    (by arith h𝒩)
  have h1 := ar_mem (hN.real (R := fun n ↦
    ∃ i ∈ ZFSet.omega.{u}, ∃ v ∈ ZFSet.omega.{u}, ZFSet.pair n (ZFSet.pair i v) ∈ φ ∧
    ∃ m ∈ ZFSet.omega, ∃ z ∈ ZFSet.prod C 𝔽,
      ZFSet.pair i (ZFSet.pair m z) ∈ f ∧ ∃ T ∈ C, ∃ G ∈ 𝔽, z = ZFSet.pair T G ∧ m = v)
    (by bdef hne))
  refine (h1.comp h𝒩 Primrec.encode).of_iff fun ⟨i, v⟩ ↦ ?_
  constructor
  · rintro ⟨i', hi, v', hv, hn, h2⟩
    obtain ⟨i', rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨v', rfl⟩ := mem_omega_iff.mp hv
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj (encode_injective ((hφi _ _ _).mp hn))
    exact zfNat_injective ((h.entry_iff (R := fun m _ _ ↦ m = zfNat v')).mp h2)
  · rintro (rfl : ℓ i = v)
    exact ⟨_, zfNat_mem_omega i, _, zfNat_mem_omega _, (hφi _ _ _).mpr rfl,
      (h.entry_iff (R := fun m _ _ ↦ m = zfNat (ℓ i))).mpr rfl⟩

/-- **The trees of a sequence in a submodel are arithmetical.** -/
theorem ar_tree (hN : ArithModel V θ N) (hf : f ∈ N) (hC : C ∈ N) (h𝔽 : 𝔽 ∈ N) :
    Ar (reals N) fun p : ℕ × List ℕ ↦ node p.2 ∈ S p.1 := by
  have hne := hN.nonempty
  have hω := hN.omega
  have hCF := PPointLimit.Model.prod_mem hN.model hC h𝔽
  have hF : finSeqs ZFSet.omega.{u} ∈ N := elemSubmodel_finSeqs_mem hN.model.mem hN.model.regular
    hN.model.omega hN.model.elem.2.2 hω hω
  have h1 := sep_mem_model hN.model (PPointLimit.Model.prod_mem hN.model hω hF) (R := fun q ↦
    ∃ i ∈ ZFSet.omega.{u}, ∃ v ∈ finSeqs ZFSet.omega.{u}, q = ZFSet.pair i v ∧
      ∃ m ∈ ZFSet.omega, ∃ z ∈ ZFSet.prod C 𝔽, ZFSet.pair i (ZFSet.pair m z) ∈ f ∧
        ∃ T ∈ C, ∃ G ∈ 𝔽, z = ZFSet.pair T G ∧ v ∈ T) (by bdef hne)
  refine (ar_node₂ hN h1).of_iff fun ⟨i, t⟩ ↦ ?_
  rw [ZFSet.mem_sep]
  constructor
  · rintro ⟨-, i', hi, v', hv, he, h2⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact (h.entry_iff (R := fun _ T _ ↦ node t ∈ T)).mp h2
  · exact fun h2 ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega i, node_mem t⟩, _, zfNat_mem_omega i,
      _, node_mem t, rfl, (h.entry_iff (R := fun _ T _ ↦ node t ∈ T)).mpr h2⟩

/-- **The sets of codes of a sequence in a submodel are arithmetical.** -/
theorem ar_codes (hN : ArithModel V θ N) (hf : f ∈ N) (hC : C ∈ N) (h𝔽 : 𝔽 ∈ N) (hB : B ∈ N) :
    Ar (reals N) fun p : (ℕ × ℕ) × List ℕ × ℕ ↦
      p.2.2 ∈ codesAt (S p.1.1) (F p.1.1) p.1.2 p.2.1 := by
  have hne := hN.nonempty
  have hω := hN.omega
  have hg := PPointLimit.Model.prod_mem hN.model hω hω
  have hCF := PPointLimit.Model.prod_mem hN.model hC h𝔽
  have h𝒩 := hN.arithClosed
  have hF : finSeqs ZFSet.omega.{u} ∈ N := elemSubmodel_finSeqs_mem hN.model.mem hN.model.regular
    hN.model.omega hN.model.elem.2.2 hω hω
  obtain ⟨φ, hφ, hφi⟩ := exists_rel_model hN (R := fun n i j ↦ ∃ a : ℕ, encode ((i, j), a) = n)
    (by arith h𝒩)
  obtain ⟨ψ, hψ, hψi⟩ := exists_rel_model hN (R := fun n j a ↦ ∃ i : ℕ, encode ((i, j), a) = n)
    (by arith h𝒩)
  let K (j a v T G : ZFSet.{u}) : Prop := v ∈ T ∧ ∃ L ∈ ZFSet.omega.{u}, (∀ y ∈ L, y ∈ j) ∧
    ∃ H ∈ B, ZFSet.pair L H ∈ G ∧ ∃ i ∈ ZFSet.omega.{u}, (∀ y ∈ i, y ∈ j) ∧
      ∃ x ∈ natPairs, x = ZFSet.pair i j ∧ ∃ c ∈ C, ((∀ x ∈ c, x ∈ T ∧
        ((∀ y ∈ x, y ∈ v) ∨ ∀ y ∈ v, y ∈ x)) ∧
          ∀ x ∈ T, ((∀ y ∈ x, y ∈ v) ∨ ∀ y ∈ v, y ∈ x) → x ∈ c) ∧
            ZFSet.pair c (ZFSet.pair x a) ∈ H
  have hK (i j a : ℕ) (t : List ℕ) : K (zfNat j) (zfNat a) (node t) (S i) (F i) ↔
      a ∈ codesAt (S i) (F i) j t := by
    constructor
    · rintro ⟨h1, L, hL, hLj, H, -, hH, i', hi, hij, _, -, rfl, c, -, hc, h2⟩
      obtain ⟨L, rfl⟩ := mem_omega_iff.mp hL
      obtain ⟨i', rfl⟩ := mem_omega_iff.mp hi
      exact ⟨h1, L, zfNat_subset_iff.mp hLj, H, hH, i', zfNat_subset_iff.mp hij,
        eq_cone_iff.mpr hc ▸ h2⟩
    · rintro ⟨h1, L, hL, H, hH, i', hi, h2⟩
      have hHB := h.sub i _ H hH
      exact ⟨h1, _, zfNat_mem_omega L, zfNat_subset_iff.mpr hL, H, hHB, hH, _, zfNat_mem_omega i',
        zfNat_subset_iff.mpr hi, _, ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega i', zfNat_mem_omega j⟩,
        rfl, _, h.cone i _ h1, eq_cone_iff.mp rfl, h2⟩
  have h1 := sep_mem_model hN.model (PPointLimit.Model.prod_mem hN.model hω hF) (R := fun q ↦
    ∃ n ∈ ZFSet.omega.{u}, ∃ v ∈ finSeqs ZFSet.omega.{u}, q = ZFSet.pair n v ∧
      ∃ i ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u}, ∃ a ∈ ZFSet.omega.{u},
        ZFSet.pair n (ZFSet.pair i j) ∈ φ ∧ ZFSet.pair n (ZFSet.pair j a) ∈ ψ ∧
      ∃ m ∈ ZFSet.omega, ∃ z ∈ ZFSet.prod C 𝔽, ZFSet.pair i (ZFSet.pair m z) ∈ f ∧
        ∃ T ∈ C, ∃ G ∈ 𝔽, z = ZFSet.pair T G ∧ K j a v T G) (by unfold K; bdef hne)
  have h2 := (ar_node₂ hN h1).comp h𝒩 (f := fun p : (ℕ × ℕ) × List ℕ × ℕ ↦
    (encode (p.1, p.2.2), p.2.1)) (by arith h𝒩 [Primrec.encode])
  refine h2.of_iff fun ⟨⟨i, j⟩, t, a⟩ ↦ ?_
  rw [ZFSet.mem_sep]
  constructor
  · rintro ⟨-, n, -, v, -, he, i', hi, j', hj, a', ha, h3, h4, h5⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨i', rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨j', rfl⟩ := mem_omega_iff.mp hj
    obtain ⟨a', rfl⟩ := mem_omega_iff.mp ha
    obtain ⟨b, h3⟩ := (hφi _ _ _).mp h3
    obtain ⟨b', h4⟩ := (hψi _ _ _).mp h4
    obtain ⟨h6, rfl⟩ := Prod.mk.inj (encode_injective h3)
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj h6
    obtain ⟨-, rfl⟩ := Prod.mk.inj (encode_injective h4)
    exact (hK _ _ _ _).mp ((h.entry_iff (R := fun _ T G ↦ K _ _ _ T G)).mp h5)
  · intro h3
    exact ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, node_mem t⟩, _, zfNat_mem_omega _,
      _, node_mem t, rfl, _, zfNat_mem_omega i, _, zfNat_mem_omega j, _, zfNat_mem_omega a,
      (hφi _ _ _).mpr ⟨a, rfl⟩, (hψi _ _ _).mpr ⟨i, rfl⟩,
      (h.entry_iff (R := fun _ T G ↦ K _ _ _ T G)).mpr ((hK _ _ _ _).mpr h3)⟩

end IsSeq

end TopologyByExample.Forcing.PointKept
