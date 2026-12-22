/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Different.Nodes
public import TopologyByExample.Forcing.PartitionTight.Closure
import TopologyByExample.Forcing.PartitionForcing.Different.Fusion
import TopologyByExample.Forcing.ProperModels.TraceReflect
import all TopologyByExample.Forcing.Examples.PFADefs
import Mathlib.Computability.Primrec.List

/-!
# Trees of finite sequences and arithmetical predicates on lists

The finite sequences of natural numbers in the model of set theory correspond to lists of natural
numbers. A set of finite sequences, or of pairs of a natural number and a finite sequence, which
belongs to a countable elementary submodel gives a predicate on lists which is arithmetical in the
sets of natural numbers of the submodel.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.MeasuredQSet

open TransitiveModel PartitionForcing PartitionForcing.Different PartitionTight Encodable
open ProperIteration

variable {l l' : List ℕ} {s t S : ZFSet.{u}}

/-- The finite sequence in the model of set theory which corresponds to a list. -/
def node (l : List ℕ) : ZFSet.{u} := l.foldl (fun t d ↦ snoc t (zfNat d)) ∅

@[simp] theorem node_nil : node.{u} [] = ∅ := rfl

@[simp] theorem node_concat (l : List ℕ) (d : ℕ) :
    node.{u} (l ++ [d]) = snoc (node l) (zfNat d) := by simp [node, List.foldl_append]

/-- Lists give finite sequences. -/
theorem node_mem (l : List ℕ) : node.{u} l ∈ Seqs := by
  induction l using List.reverseRecOn with
  | nil => exact empty_mem_finSeqs_omega
  | append_singleton l d ih => exact node_concat l d ▸ snoc_mem_finSeqs ih (zfNat_mem_omega d)

/-- The length of the finite sequence is the length of the list. -/
@[simp] theorem lh_node (l : List ℕ) : lh (node.{u} l) = l.length := by
  induction l using List.reverseRecOn with
  | nil => exact lh_empty
  | append_singleton l d ih =>
    refine (lh_eq (node_mem _) ?_).trans (by simp : l.length + 1 = _)
    rw [node_concat, dom_snoc (node_mem l) (zfNat_mem_omega d), dom_eq (node_mem l), ih]
    rfl

/-- The values of the finite sequence are the entries of the list. -/
theorem pair_mem_node {i v : ℕ} :
    ZFSet.pair (zfNat i) (zfNat v) ∈ node.{u} l ↔ l[i]? = some v := by
  induction l using List.reverseRecOn with
  | nil => simp
  | append_singleton l d ih =>
    rw [node_concat, mem_snoc, dom_eq (node_mem l), lh_node, ZFSet.pair_inj, ih,
      zfNat_injective.eq_iff, zfNat_injective.eq_iff, List.getElem?_append]
    split_ifs with h
    · exact or_iff_right fun h' ↦ h.ne h'.1
    · rw [List.getElem?_eq_none (Nat.le_of_not_lt h), List.getElem?_singleton]
      split_ifs with h'
      · simp only [or_false, Option.some.injEq]
        exact ⟨fun h ↦ h.2.symm, fun h ↦ ⟨by omega, h.symm⟩⟩
      · simp only [or_false, iff_false, not_and]
        omega

/-- A finite sequence is contained in another set if its values are. -/
theorem seq_subset_iff (hs : s ∈ Seqs.{u}) : s ⊆ t ↔
    ∀ i v : ℕ, ZFSet.pair (zfNat i) (zfNat v) ∈ s → ZFSet.pair (zfNat i) (zfNat v) ∈ t := by
  refine ⟨fun h _ _ h' ↦ h h', fun h z hz ↦ ?_⟩
  obtain ⟨n, hn, hf⟩ := mem_finSeqs.mp hs
  obtain ⟨i, hi, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
  obtain ⟨v, rfl⟩ := mem_omega_iff.mp hv
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive.mem_trans hi hn)
  exact h i v hz

/-- Every finite sequence is given by a list. -/
theorem exists_node (hs : s ∈ Seqs.{u}) : ∃ l, node l = s := by
  have h1 (i : ℕ) (hi : i < lh s) : ∃ v : ℕ, ZFSet.pair (zfNat i) (zfNat v) ∈ s := by
    obtain ⟨v, hv⟩ := mem_dom.mp (dom_eq hs ▸ zfNat_mem_iff.mpr hi : zfNat i ∈ dom s)
    obtain ⟨n, hn, hf⟩ := mem_finSeqs.mp hs
    obtain ⟨v, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hf.1 hv)).2
    exact ⟨v, hv⟩
  choose! f hf using h1
  have key (i v : ℕ) : ZFSet.pair (zfNat i) (zfNat v) ∈ node.{u} ((List.range (lh s)).map f) ↔
      ZFSet.pair (zfNat i) (zfNat v) ∈ s := by
    rw [pair_mem_node, List.getElem?_map]
    by_cases hi : i < lh s
    · rw [List.getElem?_range hi, Option.map_some, Option.some.injEq]
      refine ⟨fun h ↦ h ▸ hf i hi, fun h ↦ ?_⟩
      exact zfNat_injective ((finSeqs_isFunction hs).2 _ _ _ (hf i hi) h)
    · rw [List.getElem?_eq_none (by simpa using hi)]
      simp only [Option.map_none, reduceCtorEq, false_iff]
      exact fun h ↦ hi (zfNat_mem_iff.mp (dom_eq hs ▸ mem_dom.mpr ⟨_, h⟩))
  exact ⟨_, subset_antisymm ((seq_subset_iff (node_mem _)).mpr fun i v ↦ (key i v).mp)
    ((seq_subset_iff hs).mpr fun i v ↦ (key i v).mpr)⟩

/-- Initial segments of finite sequences are initial segments of lists. -/
theorem node_subset_iff : node.{u} l ⊆ node l' ↔ l <+: l' := by
  rw [seq_subset_iff (node_mem l), List.prefix_iff_getElem?]
  simp only [pair_mem_node]
  refine ⟨fun h i hi ↦ h i _ (List.getElem?_eq_getElem hi), fun h i v hv ↦ ?_⟩
  obtain ⟨hi, rfl⟩ := List.getElem?_eq_some_iff.mp hv
  exact h i hi

/-- Different lists give different finite sequences. -/
theorem node_injective : Function.Injective node.{u} := fun l l' h ↦ by
  refine List.ext_getElem? fun i ↦ Option.ext fun v ↦ ?_
  rw [← pair_mem_node.{u}, h, pair_mem_node]

/-- Membership in a set of the family is arithmetical. -/
theorem ar_mem {𝒩 : Set (Set ℕ)} {A : Set ℕ} (h : A ∈ 𝒩) : Ar 𝒩 fun n : ℕ ↦ n ∈ A := by
  simp only [Ar, decode_nat, Option.some.injEq, exists_eq_left']
  exact h

section Model

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ N : ZFSet.{u}}

/-- Arithmetical relations between three natural numbers are given by sets in the submodel. -/
theorem exists_rel_model (h : ArithModel V θ N) {R : ℕ → ℕ → ℕ → Prop}
    (hR : Ar (reals N) fun p : ℕ × ℕ × ℕ ↦ R p.1 p.2.1 p.2.2) :
    ∃ ρ ∈ N, ∀ j d a : ℕ, ZFSet.pair (zfNat.{u} j) (ZFSet.pair (zfNat d) (zfNat a)) ∈ ρ ↔
      R j d a := by
  have hne := h.nonempty
  have hω := h.omega
  have hω' := prod_mem_submodel h.model hω hω
  have hp := h.prim
  obtain ⟨c₁, h1⟩ := exists_program.{u} (f := fun n ↦ n.unpair.1) (by
    exact Primrec.nat_iff.mp (Primrec.fst.comp Primrec.unpair))
  obtain ⟨c₂, h2⟩ := exists_program.{u} (f := fun n ↦ n.unpair.2.unpair.1) (by
    exact Primrec.nat_iff.mp (Primrec.fst.comp (Primrec.unpair.comp
      (Primrec.snd.comp Primrec.unpair))))
  obtain ⟨c₃, h3⟩ := exists_program.{u} (f := fun n ↦ n.unpair.2.unpair.2) (by
    exact Primrec.nat_iff.mp (Primrec.snd.comp (Primrec.unpair.comp
      (Primrec.snd.comp Primrec.unpair))))
  have hc₁ := h.nat c₁
  have hc₂ := h.nat c₂
  have hc₃ := h.nat c₃
  let S : Set ℕ := {n | ∃ a : ℕ × ℕ × ℕ, decode n = some a ∧ R a.1 a.2.1 a.2.2}
  have hS : natSet.{u} S ∈ N := hR
  refine ⟨_, sep_mem_model h.model (prod_mem_submodel h.model hω hω') (R := fun z ↦
    ∃ j ∈ ZFSet.omega.{u}, ∃ q ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega, z = ZFSet.pair j q ∧
      ∃ d ∈ ZFSet.omega.{u}, ∃ a ∈ ZFSet.omega.{u}, q = ZFSet.pair d a ∧ ∃ n ∈ ZFSet.omega.{u},
        ZFSet.pair (zfNat c₁) (ZFSet.pair n j) ∈ primSet ∧
        ZFSet.pair (zfNat c₂) (ZFSet.pair n d) ∈ primSet ∧
        ZFSet.pair (zfNat c₃) (ZFSet.pair n a) ∈ primSet ∧ n ∈ natSet S) (by bdef hne),
    fun j d a ↦ ?_⟩
  have key : Nat.pair j (Nat.pair d a) ∈ S ↔ R j d a := by
    have h1 : (decode (Nat.pair j (Nat.pair d a)) : Option (ℕ × ℕ × ℕ)) = some (j, d, a) :=
      encodek (j, d, a)
    simp only [S, Set.mem_ofPred_eq, h1, Option.some.injEq, exists_eq_left']
  rw [ZFSet.mem_sep, ← key]
  constructor
  · rintro ⟨-, _, -, _, -, he, d', hd, a', ha, he', n, hn, e1, e2, e3, h4⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    rw [(h1 _ _).mp e1, (h2 _ _).mp e2, (h3 _ _).mp e3, Nat.pair_unpair, Nat.pair_unpair]
    exact zfNat_mem_natSet.mp h4
  · intro h'
    have hq := ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega.{u} d, zfNat_mem_omega.{u} a⟩
    exact ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega j, hq⟩, _, zfNat_mem_omega j, _, hq, rfl, _,
      zfNat_mem_omega d, _, zfNat_mem_omega a, rfl, _, zfNat_mem_omega (Nat.pair j (Nat.pair d a)),
      (h1 _ _).mpr (by simp), (h2 _ _).mpr (by simp), (h3 _ _).mpr (by simp),
      zfNat_mem_natSet.mpr h'⟩

/-- **Sets of finite sequences in a submodel are arithmetical.** -/
theorem ar_node₂ (h : ArithModel V θ N) (hS : S ∈ N) :
    Ar (reals N) fun p : ℕ × List ℕ ↦ ZFSet.pair (zfNat p.1) (node p.2) ∈ S := by
  have hne := h.nonempty
  have hω := h.omega
  have h𝒩 := h.arithClosed
  have hF : finSeqs ZFSet.omega.{u} ∈ N := elemSubmodel_finSeqs_mem h.model.mem h.model.regular
    h.model.omega h.model.elem.2.2 hω hω
  obtain ⟨φ, hφ, hφi⟩ := exists_rel_model h (R := fun n a _ ↦ ∃ l : List ℕ,
    encode (a, l) = n) (by arith h𝒩)
  obtain ⟨ψ, hψ, hψi⟩ := exists_rel_model h (R := fun n i v ↦ ∃ (a : ℕ) (l : List ℕ),
    encode (a, l) = n ∧ l[i]? = some v) (by arith h𝒩)
  have h1 := h.real (R := fun x ↦ ∃ a ∈ ZFSet.omega.{u}, ∃ s ∈ finSeqs ZFSet.omega.{u},
    ZFSet.pair x (ZFSet.pair a a) ∈ φ ∧ ZFSet.pair a s ∈ S ∧
      ∀ i ∈ ZFSet.omega.{u}, ∀ v ∈ ZFSet.omega.{u},
        (ZFSet.pair i v ∈ s → ZFSet.pair x (ZFSet.pair i v) ∈ ψ) ∧
        (ZFSet.pair x (ZFSet.pair i v) ∈ ψ → ZFSet.pair i v ∈ s)) (by bdef hne)
  have h2 := ar_mem h1
  refine (h2.comp h𝒩 Primrec.encode).of_iff fun ⟨a, l⟩ ↦ ?_
  have hψ' (i v : ℕ) : ZFSet.pair (zfNat (encode (a, l))) (ZFSet.pair (zfNat i) (zfNat v)) ∈ ψ ↔
      ZFSet.pair (zfNat i) (zfNat v) ∈ node.{u} l := by
    rw [hψi, pair_mem_node]
    refine ⟨fun ⟨a', l', h1, h2⟩ ↦ ?_, fun h ↦ ⟨a, l, rfl, h⟩⟩
    obtain ⟨-, rfl⟩ := Prod.mk.inj (encode_injective h1)
    exact h2
  constructor
  · rintro ⟨_, ha, s, hs, h1, h2, h3⟩
    obtain ⟨a', rfl⟩ := mem_omega_iff.mp ha
    obtain ⟨l', h1⟩ := (hφi _ _ _).mp h1
    obtain ⟨rfl, -⟩ := Prod.mk.inj (encode_injective h1)
    have : s = node l := subset_antisymm
      ((seq_subset_iff hs).mpr fun i v h ↦ (hψ' i v).mp
        ((h3 _ (zfNat_mem_omega i) _ (zfNat_mem_omega v)).1 h))
      ((seq_subset_iff (node_mem l)).mpr fun i v h ↦
        (h3 _ (zfNat_mem_omega i) _ (zfNat_mem_omega v)).2 ((hψ' i v).mpr h))
    exact this ▸ h2
  · intro h1
    refine ⟨_, zfNat_mem_omega a, _, node_mem l, (hφi _ _ _).mpr ⟨l, rfl⟩, h1, fun i hi v hv ↦ ?_⟩
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨v, rfl⟩ := mem_omega_iff.mp hv
    exact ⟨(hψ' i v).mpr, (hψ' i v).mp⟩

/-- Trees in a submodel are arithmetical. -/
theorem ar_node (h : ArithModel V θ N) (hS : S ∈ N) :
    Ar (reals N) fun l : List ℕ ↦ node l ∈ S := by
  have hω := h.omega
  have h1 : ZFSet.prod ZFSet.omega S ∈ N := prod_mem_submodel h.model hω hS
  refine ((ar_node₂ h h1).comp h.arithClosed ((Primrec.const 0).pair .id)).of_iff fun l ↦ ?_
  exact ZFSet.pair_mem_prod.trans (and_iff_right (zfNat_mem_omega 0))

end Model

end TopologyByExample.Forcing.MeasuredQSet
