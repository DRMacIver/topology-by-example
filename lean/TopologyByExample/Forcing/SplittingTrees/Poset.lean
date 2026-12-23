/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingTrees.Split
public import TopologyByExample.Forcing.FilterMiller.Calculus
public import TopologyByExample.Forcing.ProperModels.Bounded
public import Mathlib.Computability.Primrec.List
import TopologyByExample.Forcing.FiniteNorm.Definable

/-!
# Forcing with splitting trees

The conditions are the splitting trees of finite binary sequences, and smaller trees are stronger.
We number the finite binary sequences by natural numbers and represent a tree by the set of the
numbers of the sequences which do not belong to it. So the empty set is the largest condition, and
larger sets are stronger conditions.

* `tree`, `co`: the tree given by a set, and the set representing a tree.
* `splitBounded`, `split`: the poset, given by bounded formulas.
* `mem_split`, `split_le`: its conditions and its order.
* `prefix_iff`: the relation of being an initial part is definable from the set of conditions.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Set

namespace TopologyByExample.SplittingTrees

open Forcing Forcing.TransitiveModel Forcing.FilterMiller Forcing.ProperIteration
open Encodable

/-- The number of a finite binary sequence. -/
@[expose] def num : List Bool → ℕ
  | [] => 0
  | b :: s => 2 * num s + b.toNat + 1

/-- The finite binary sequence with a given number. -/
@[expose] def str : ℕ → List Bool
  | 0 => []
  | n + 1 => n.bodd :: str n.div2
decreasing_by rw [Nat.div2_val]; omega

theorem str_num (s : List Bool) : str (num s) = s := by
  induction s with
  | nil => simp [num, str]
  | cons b s ih =>
    rw [num, str]
    have h1 : (2 * num s + b.toNat).bodd = b := by cases b <;> simp
    have h2 : (2 * num s + b.toNat).div2 = num s := by
      rw [Nat.div2_val]
      cases b <;> simp; omega
    rw [h1, h2, ih]

theorem num_str (n : ℕ) : num (str n) = n := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    cases n with
    | zero => simp [num, str]
    | succ n =>
      rw [str, num, ih _ (by rw [Nat.div2_val]; omega)]
      have := Nat.bodd_add_div2 n
      omega

/-- Finite binary sequences are numbered. -/
instance : Coded (List Bool) := ⟨num, str, str_num, num_str⟩

/-- The enumeration of the sequences is primitive recursive. -/
private theorem primrec_str : Primrec str := by
  let g (_ : Unit) (l : List (List Bool)) : Option (List Bool) :=
    some (if l.length = 0 then [] else (l.length - 1).bodd :: l.getD (l.length - 1).div2 [])
  have hp : Primrec fun p : Unit × List (List Bool) ↦ p.2.length - 1 :=
    Primrec.nat_sub.comp (Primrec.list_length.comp .snd) (.const 1)
  have hg : Primrec₂ g := Primrec.option_some.comp (.ite
    (Primrec.eq.comp (Primrec.list_length.comp .snd) (.const 0)) (.const [])
    (Primrec.list_cons.comp (Primrec.nat_bodd.comp hp)
      ((Primrec.list_getD []).comp .snd (Primrec.nat_div2.comp hp))))
  refine (Primrec.nat_strong_rec (fun _ : Unit ↦ str) hg fun _ n ↦ ?_).comp (.const ()) .id
  cases n with
  | zero => simp [g, str]
  | succ n =>
    have : n.div2 < n + 1 := by rw [Nat.div2_val]; omega
    simp [g, str, this]

section Relations

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- Primitive recursive relations between natural numbers belong to every model. -/
private theorem rel_mem {R : ℕ → ℕ → Prop} (h : PrimrecPred fun p : ℕ × ℕ ↦ R p.1 p.2) :
    ZFSet.pairSep (fun x y ↦ R (de ℕ x) (de ℕ y)) ZFSet.omega ZFSet.omega ∈ V := by
  obtain ⟨_, h⟩ := h
  have h1 : Nat.Primrec fun n ↦ encode (decide (R n.unpair.1 n.unpair.2)) :=
    Primrec.nat_iff.mp (Primrec.encode.comp (h.comp Primrec.unpair))
  have h2 : Term V (fun ρ : ℕ → ZFSet.{u} ↦ Nat.pair (de ℕ (ρ 0)) (de ℕ (ρ 1))) :=
    .natPair (.ofDef (.var 0)) (.ofDef (.var 1))
  refine pairSep_mem ?_ omega_mem omega_mem
  refine DefinablePred.of_iff (Term.eq (.primrec h1 h2) (.const 1)) fun ρ _ ↦ ?_
  simp only [Nat.unpair_pair]
  by_cases h3 : R (de ℕ (ρ 0)) (de ℕ (ρ 1)) <;> simp [h3]

/-- The coded relation of being an initial part. -/
noncomputable def pre : ZFSet.{u} :=
  ZFSet.pairSep (fun x y ↦ de (List Bool) x <+: de (List Bool) y) ZFSet.omega ZFSet.omega

/-- The coded relation between a sequence and its two extensions by one digit. -/
noncomputable def ext : ZFSet.{u} :=
  ZFSet.pairSep (fun x y ↦ ∃ b, de (List Bool) y = de (List Bool) x ++ [b])
    ZFSet.omega ZFSet.omega

/-- The coded relation between a sequence and its length. -/
noncomputable def len : ZFSet.{u} :=
  ZFSet.pairSep (fun x y ↦ (de (List Bool) x).length = de ℕ y) ZFSet.omega ZFSet.omega

/-- The coded relation between a sequence and the places where it has the digit `b`. -/
noncomputable def dig (b : Bool) : ZFSet.{u} :=
  ZFSet.pairSep (fun x y ↦ (de (List Bool) x)[de ℕ y]? = some b) ZFSet.omega ZFSet.omega

theorem dig_mem (b : Bool) : dig.{u} b ∈ V := by
  have h : PrimrecPred fun p : ℕ × ℕ ↦ (str p.1)[p.2]? = some b :=
    Primrec.eq.comp (Primrec.list_getElem?.comp (primrec_str.comp .fst) .snd) (.const (some b))
  exact rel_mem (R := fun n m ↦ (str n)[m]? = some b) h

theorem pre_mem : pre.{u} ∈ V := by
  have h : PrimrecPred fun p : ℕ × ℕ ↦ str p.1 <+: str p.2 := by
    have h1 : Primrec fun p : ℕ × ℕ ↦ str p.1 := primrec_str.comp .fst
    have h2 : Primrec fun p : ℕ × ℕ ↦ str p.2 := primrec_str.comp .snd
    exact (Primrec.eq.comp h1 (Primrec.list_take.comp (Primrec.list_length.comp h1) h2)).of_eq
      fun _ ↦ List.prefix_iff_eq_take.symm
  exact rel_mem (R := fun n m ↦ str n <+: str m) h

theorem ext_mem : ext.{u} ∈ V := by
  have h : PrimrecPred fun p : ℕ × ℕ ↦ ∃ b, str p.2 = str p.1 ++ [b] := by
    have h1 : Primrec fun p : ℕ × ℕ ↦ str p.1 := primrec_str.comp .fst
    have h2 : Primrec fun p : ℕ × ℕ ↦ str p.2 := primrec_str.comp .snd
    have h3 (b : Bool) := Primrec.eq.comp h2 (Primrec.list_append.comp h1 (.const [b]))
    exact ((h3 false).or (h3 true)).of_eq fun _ ↦ by simp
  exact rel_mem (R := fun n m ↦ ∃ b, str m = str n ++ [b]) h

theorem len_mem : len.{u} ∈ V := by
  have h : PrimrecPred fun p : ℕ × ℕ ↦ (str p.1).length = p.2 :=
    Primrec.eq.comp (Primrec.list_length.comp (primrec_str.comp .fst)) .snd
  exact rel_mem (R := fun n m ↦ (str n).length = m) h

private theorem pair_mem {α β : Type} [Coded α] [Coded β] {R : α → β → Prop} {a : α} {b : β} :
    ZFSet.pair (en.{u} a) (en b) ∈ ZFSet.pairSep (fun x y ↦ R (de α x) (de β y))
      ZFSet.omega ZFSet.omega ↔ R a b := by
  constructor
  · intro h
    obtain ⟨_, -, _, -, he, h⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    simpa using h
  · exact fun h ↦ ZFSet.mem_pairSep.mpr ⟨_, en_mem_omega a, _, en_mem_omega b, rfl, by simpa⟩

@[simp] theorem pair_mem_pre {s t : List Bool} : ZFSet.pair (en.{u} s) (en t) ∈ pre ↔ s <+: t :=
  pair_mem (R := fun s t : List Bool ↦ s <+: t)

@[simp] theorem pair_mem_ext {s t : List Bool} :
    ZFSet.pair (en.{u} s) (en t) ∈ ext ↔ ∃ b, t = s ++ [b] :=
  pair_mem (R := fun s t : List Bool ↦ ∃ b, t = s ++ [b])

@[simp] theorem pair_mem_len {s : List Bool} {k : ℕ} :
    ZFSet.pair (en.{u} s) (zfNat k) ∈ len ↔ s.length = k :=
  pair_mem (R := fun (s : List Bool) (k : ℕ) ↦ s.length = k) (b := k)

@[simp] theorem pair_mem_dig {b : Bool} {s : List Bool} {l : ℕ} :
    ZFSet.pair (en.{u} s) (zfNat l) ∈ dig b ↔ s[l]? = some b :=
  pair_mem (R := fun (s : List Bool) (l : ℕ) ↦ s[l]? = some b) (b := l)

end Relations

/-- The members of `ω` are the numbers of the sequences. -/
theorem forall_omega {P : ZFSet.{u} → Prop} :
    (∀ x ∈ ZFSet.omega, P x) ↔ ∀ s : List Bool, P (en s) :=
  ⟨fun h s ↦ h _ (en_mem_omega s), fun h _ hx ↦ en_de (α := List Bool) hx ▸ h _⟩

theorem exists_omega {P : ZFSet.{u} → Prop} :
    (∃ x ∈ ZFSet.omega, P x) ↔ ∃ s : List Bool, P (en s) :=
  ⟨fun ⟨_, hx, h⟩ ↦ ⟨de _ _, (en_de (α := List Bool) hx).symm ▸ h⟩,
    fun ⟨s, h⟩ ↦ ⟨_, en_mem_omega s, h⟩⟩

theorem forall_nat {P : ZFSet.{u} → Prop} : (∀ x ∈ ZFSet.omega, P x) ↔ ∀ k : ℕ, P (zfNat k) :=
  ⟨fun h k ↦ h _ (zfNat_mem_omega k), fun h x hx ↦ by
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hx
    exact h k⟩

theorem exists_nat {P : ZFSet.{u} → Prop} : (∃ x ∈ ZFSet.omega, P x) ↔ ∃ k : ℕ, P (zfNat k) :=
  ⟨fun ⟨x, hx, h⟩ ↦ by
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hx
    exact ⟨k, h⟩, fun ⟨k, h⟩ ↦ ⟨_, zfNat_mem_omega k, h⟩⟩

/-- The tree represented by a set: the sequences whose numbers do not belong to the set. -/
@[expose] def tree (c : ZFSet.{u}) : Set (List Bool) := {s | en s ∉ c}

/-- The set representing a tree. -/
@[expose] noncomputable def co (T : Set (List Bool)) : ZFSet.{u} := st Tᶜ

variable {c d w x : ZFSet.{u}} {T S : Set (List Bool)} {s t : List Bool} {k : ℕ}

theorem mem_tree : s ∈ tree c ↔ en s ∉ c := Iff.rfl

@[simp] theorem en_mem_co : en.{u} s ∈ co T ↔ s ∉ T := en_mem_st

@[simp] theorem tree_co : tree (co.{u} T) = T := by
  ext s
  simp [mem_tree]

theorem co_subset : co.{u} T ⊆ ZFSet.omega := st_subset _

theorem co_tree (hc : c ⊆ ZFSet.omega) : co (tree c) = c := by
  refine ZFSet.ext fun x ↦ ⟨fun h ↦ ?_, fun h ↦ ?_⟩
  · have := en_de (α := List Bool) (co_subset h)
    rw [← this, en_mem_co, mem_tree, not_not] at h
    rwa [← this]
  · rw [← en_de (α := List Bool) (hc h), en_mem_co, mem_tree, not_not, en_de (hc h)]
    exact h

/-- Larger sets represent smaller trees. -/
theorem subset_iff (hd : d ⊆ ZFSet.omega) : d ⊆ c ↔ tree c ⊆ tree d :=
  ⟨fun h _ hs hsd ↦ hs (h hsd), fun h x hx ↦ by
    by_contra hxc
    have h1 := en_de (α := List Bool) (hd hx)
    rw [← h1] at hx hxc
    exact h hxc hx⟩

/-- The coded form of `Serves`. -/
@[expose] def Srv (c s k : ZFSet.{u}) : Prop :=
  ∃ t ∈ ZFSet.omega.{u}, ZFSet.pair s t ∈ pre ∧ ZFSet.pair t k ∈ len ∧
    ∀ v ∈ ZFSet.omega.{u}, ZFSet.pair t v ∈ ext → v ∉ c

theorem srv_iff : Srv c (en s) (zfNat k) ↔ Serves (tree c) s k := by
  unfold Srv Serves
  simp only [exists_omega, forall_omega, pair_mem_pre, pair_mem_len, pair_mem_ext, mem_tree]
  exact exists_congr fun t ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
    ⟨fun h b ↦ h _ ⟨b, rfl⟩, fun h v ⟨b, hb⟩ ↦ hb ▸ h b⟩

/-- The set `c` represents a splitting tree. -/
@[expose] def IsCode (c : ZFSet.{u}) : Prop := c ⊆ ZFSet.omega ∧ IsSplitting (tree c)

theorem isCode_co (h : IsSplitting T) : IsCode (co.{u} T) := ⟨co_subset, by rwa [tree_co]⟩

/-- The formula for the conditions. -/
theorem isCode_iff : IsCode c ↔ c ⊆ ZFSet.omega ∧ en ([] : List Bool) ∉ c ∧
    (∀ s ∈ ZFSet.omega.{u}, ∀ t ∈ ZFSet.omega.{u}, ZFSet.pair s t ∈ pre → s ∈ c → t ∈ c) ∧
      ∀ s ∈ ZFSet.omega.{u}, s ∈ c ∨ ∃ K ∈ ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u}, K ⊆ k →
        Srv c s k := by
  refine and_congr_right fun _ ↦ ?_
  constructor
  · refine fun h ↦ ⟨h.nil_mem, forall_omega.mpr fun s ↦ forall_omega.mpr fun t hst hs ↦ ?_,
      forall_omega.mpr fun s ↦ or_iff_not_imp_left.mpr fun hs ↦ ?_⟩
    · by_contra ht
      exact h.down t ht s (pair_mem_pre.mp hst) hs
    · obtain ⟨K, hK⟩ := h.serves s hs
      exact ⟨_, zfNat_mem_omega K, forall_nat.mpr fun k hk ↦
        srv_iff.mpr (hK k (zfNat_subset_iff.mp hk))⟩
  · refine fun ⟨h1, h2, h3⟩ ↦ ⟨h1, fun t ht s hst hs ↦
      ht (h2 _ (en_mem_omega s) _ (en_mem_omega t) (pair_mem_pre.mpr hst) hs), fun s hs ↦ ?_⟩
    obtain ⟨K, h4⟩ := exists_nat.mp ((h3 _ (en_mem_omega s)).resolve_left hs)
    exact ⟨K, fun k hk ↦ srv_iff.mp (h4 _ (zfNat_mem_omega k) (zfNat_subset_iff.mpr hk))⟩

/-- The full binary tree is a splitting tree. -/
theorem isSplitting_univ : IsSplitting (univ : Set (List Bool)) :=
  ⟨mem_univ _, fun _ _ _ _ ↦ mem_univ _, fun s _ ↦ ⟨s.length, fun k hk ↦
    ⟨s ++ List.replicate (k - s.length) true, List.prefix_append _ _, by simp; omega,
      fun _ ↦ mem_univ _⟩⟩⟩

theorem isCode_empty : IsCode (∅ : ZFSet.{u}) := by
  refine ⟨ZFSet.empty_subset _, ?_⟩
  have : tree (∅ : ZFSet.{u}) = univ := eq_univ_of_forall fun s ↦ ZFSet.notMem_empty _
  exact this ▸ isSplitting_univ

/-- The formulas for the splitting trees and their order. -/
@[expose] noncomputable def splitBounded (M : CTM.{u}) : BoundedPoset M where
  env := fun | 0 => ZFSet.omega | 1 => pre | 2 => ext | 3 => len | _ => en ([] : List Bool)
  env_mem := by
    rintro (_ | _ | _ | _ | i)
    exacts [omega_mem, pre_mem, ext_mem, len_mem, trans omega_mem (en_mem_omega _)]
  C := fun ρ ↦ ρ 0 ⊆ ρ 1 ∧ ρ 5 ∉ ρ 0 ∧
    (∀ s ∈ ρ 1, ∀ t ∈ ρ 1, ZFSet.pair s t ∈ ρ 2 → s ∈ ρ 0 → t ∈ ρ 0) ∧
      ∀ s ∈ ρ 1, s ∈ ρ 0 ∨ ∃ K ∈ ρ 1, ∀ k ∈ ρ 1, K ⊆ k →
        ∃ t ∈ ρ 1, ZFSet.pair s t ∈ ρ 2 ∧ ZFSet.pair t k ∈ ρ 4 ∧
          ∀ v ∈ ρ 1, ZFSet.pair t v ∈ ρ 3 → v ∉ ρ 0
  C_def := (PureDelta0.subset 0 1).and ((PureDelta0.mem 5 0).not.and
    ((PureDelta0.ball 1 (.ball 2 ((PureDelta0.pair_mem 1 0 4).imp
      ((PureDelta0.mem 1 2).imp (.mem 0 2))))).and
    (.ball 1 ((PureDelta0.mem 0 1).or (.bex 2 (.ball 3 ((PureDelta0.subset 1 0).imp
      (.bex 4 ((PureDelta0.pair_mem 3 0 6).and ((PureDelta0.pair_mem 0 1 8).and
        (.ball 5 ((PureDelta0.pair_mem 1 0 8).imp (PureDelta0.mem 0 5).not))))))))))))
  L := fun ρ ↦ ρ 1 ⊆ ρ 0
  L_def := .subset 1 0
  refl := fun _ _ _ _ h ↦ h
  trans := fun _ _ _ _ _ _ _ _ _ h h' _ hz ↦ h (h' hz)
  empty := isCode_iff.mp isCode_empty
  le_empty := fun _ _ _ ↦ ZFSet.empty_subset _

theorem IsCode.subset_base (hc : IsCode c) : c ⊆ base := fun _ hz ↦
  ZFSet.mem_union.mpr (.inr (hc.1 hz))

section Poset

variable {M : CTM.{u}} {V : Set ZFSet.{u}} [TransitiveModel V] (hV : M.carrier ⊆ V)

/-- Forcing with splitting trees in a model which contains `M`. -/
@[expose] noncomputable def split : ForcingPoset V := (splitBounded M).poset hV

/-- The conditions represent splitting trees. -/
theorem mem_split : c ∈ (split hV).P ↔ c ∈ V ∧ IsCode c :=
  (BoundedPoset.mem_poset hV).trans
    ⟨fun h ↦ ⟨h.1, isCode_iff.mpr h.2.2⟩, fun h ↦ ⟨h.1, h.2.subset_base, isCode_iff.mp h.2⟩⟩

/-- The order of the poset. -/
theorem split_le : (split hV).Le c d ↔ c ∈ (split hV).P ∧ d ∈ (split hV).P ∧ d ⊆ c := by
  constructor
  · exact fun h ↦ ⟨h.mem_left, h.mem_right, ((BoundedPoset.poset_le hV).mp h).2.2.2.2⟩
  · rintro ⟨hc, hd, h⟩
    have hc := (BoundedPoset.mem_poset hV).mp hc
    have hd := (BoundedPoset.mem_poset hV).mp hd
    exact (BoundedPoset.poset_le hV).mpr ⟨hc.1, hd.1, hc.2, hd.2, h⟩

variable (V) in
omit hV in
/-- Cones of the full tree belong to every model. -/
private theorem co_cone_univ_mem (w : List Bool) : co (cone univ w) ∈ V := by
  have hp : pre.{u} ∈ V := pre_mem
  have hw : en.{u} w ∈ V := trans omega_mem (en_mem_omega w)
  have : co.{u} (cone univ w) = ZFSet.sep (fun t ↦ ZFSet.pair t (en w) ∉ pre ∧
      ZFSet.pair (en w) t ∉ pre) ZFSet.omega := by
    refine ZFSet.ext fun t ↦ ?_
    rw [ZFSet.mem_sep]
    by_cases ht : t ∈ ZFSet.omega
    · obtain ⟨t, rfl⟩ : ∃ s : List Bool, en s = t := ⟨_, en_de ht⟩
      simp [cone, ht]
    · exact iff_of_false (fun h ↦ ht (co_subset h)) fun h ↦ ht h.1
  rw [this]
  exact sep_mem_of_definable (by zfdef) omega_mem

/-- **Initial parts and conditions.** The sequence `w` is an initial part of `t` if and only if each
condition which removes `w` from the tree also removes `t`. -/
theorem prefix_iff {w t : List Bool} :
    w <+: t ↔ ∀ d ∈ (split hV).P, en w ∈ d → en t ∈ d := by
  constructor
  · intro h d hd hw
    by_contra ht
    exact ((mem_split hV).mp hd).2.2.down t ht w h hw
  · intro h
    by_contra hwt
    obtain ⟨b, hb⟩ : ∃ b, ¬ (t ++ [b] <+: w) := by
      by_contra! hb
      have := (List.prefix_of_prefix_length_le (hb true) (hb false) (by simp)).eq_of_length
        (by simp)
      simp at this
    have h1 := h (co (cone univ (t ++ [b]))) ((mem_split hV).mpr
      ⟨co_cone_univ_mem V _, isCode_co (isSplitting_univ.cone (mem_univ _))⟩)
    simp only [en_mem_co, cone, mem_univ, true_and, mem_ofPred_eq, List.prefix_append, true_or,
      not_true, imp_false, not_not] at h1
    refine h1.elim (fun h2 ↦ ?_) hb
    rcases List.prefix_concat_iff.mp h2 with rfl | h2
    exacts [hb List.prefix_rfl, hwt h2]

end Poset

end TopologyByExample.SplittingTrees
