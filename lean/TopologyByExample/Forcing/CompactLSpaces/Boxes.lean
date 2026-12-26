/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactLSpaces.Splitting
import TopologyByExample.Forcing.CohenSymmetry.Finite
import TopologyByExample.Forcing.OstaszewskiTrees.Tasks

/-!
# Points approximated by triples

A stem is a sequence of nodes at a countable ordinal `b`, and a point over the stem is a sequence of
nodes at a later ordinal which extends it. We prove the simple rules for the points which are
approximated by a triple `(d, (f, a))`: they can be moved to larger ordinals, and a triple whose
sequence is itself a point approximated by a second one, and whose finite set is larger, has fewer
points. Several sequences can be joined to one, and the parts of a sequence are given by a relation
in the model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactLSpaces

open TransitiveModel Runs SubOstaszewski Approximation

local notation "Seqs" => finSeqs ZFSet.omega

/-- The sequence `t` of nodes at `h` extends the sequence `v` at `b`, whose nodes are different. -/
@[expose] def Stem (V : Set ZFSet.{u}) [TransitiveModel V] (S b v h t : ZFSet.{u}) : Prop :=
  Tr (rights V S b) (ZFSet.pair h (ZFSet.pair t ∅)) b v

/-- Two triples approximate a common point over the stem. -/
@[expose] def Meets (V : Set ZFSet.{u}) [TransitiveModel V] (S b v o o' : ZFSet.{u}) : Prop :=
  ∃ h ∈ aleph1In V, ∃ t ∈ Seqs, Stem V S b v h t ∧ Tr (lefts V S b) o h t ∧
    Tr (lefts V S b) o' h t

/-- The triple `o` approximates `(d, t)`, and its finite set is contained in `a`. -/
@[expose] def FitsBox (V : Set ZFSet.{u}) [TransitiveModel V] (S b d t a o : ZFSet.{u}) : Prop :=
  Tr (lefts V S b) o d t ∧ ∃ d' ∈ aleph1In V, ∃ f' ∈ Seqs, ∃ a' ∈ finSets V,
    o = ZFSet.pair d' (ZFSet.pair f' a') ∧ a' ⊆ a

/-- The sequence `t` is the part of `f` of length `m` starting at `j * m`. -/
@[expose] def IsPart (m j : ℕ) (f t : ZFSet.{u}) : Prop :=
  ∀ i ∈ ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u}, ZFSet.pair i k ∈ t ↔
    ∃ i' ∈ ZFSet.omega.{u}, ZFSet.pair i i' ∈ tup.{u} m (fun i ↦ j * m + i) ∧ ZFSet.pair i' k ∈ f

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {S a a' b c d e h o t v x γ : ZFSet.{u}} {m m' N : ℕ} {r w z z' : ℕ → ℕ}

theorem Meets.symm (h : Meets V S b v o c) : Meets V S b v c o := by
  obtain ⟨h, hh, t, ht, h₁, h₂, h₃⟩ := h
  exact ⟨h, hh, t, ht, h₁, h₃, h₂⟩

/-! ### Finite sets of ordinals -/

theorem union_finSets (ha : a ∈ finSets V) (hc : c ∈ finSets V) : a ∪ c ∈ finSets V := by
  obtain ⟨ha, haf⟩ := mem_finSets.mp ha
  obtain ⟨hc, hcf⟩ := mem_finSets.mp hc
  refine mem_finSets.mpr ⟨fun x hx ↦ (ZFSet.mem_union.mp hx).elim (ha ·) (hc ·),
    (haf.union hcf).subset fun x hx ↦ ZFSet.mem_union.mp hx⟩

theorem empty_finSets : ∅ ∈ finSets V :=
  mem_finSets.mpr ⟨fun x hx ↦ (ZFSet.notMem_empty x hx).elim, by simp⟩

/-- The union of finitely many finite sets. -/
theorem exists_union (A : Fin N → ZFSet.{u}) (hA : ∀ j, A j ∈ finSets V) :
    ∃ a ∈ finSets V, ∀ x, x ∈ a ↔ ∃ j, x ∈ A j := by
  induction N with
  | zero => exact ⟨∅, empty_finSets, fun x ↦ ⟨fun h ↦ (ZFSet.notMem_empty x h).elim,
      fun ⟨j, _⟩ ↦ j.elim0⟩⟩
  | succ N ih =>
    obtain ⟨a, ha, h⟩ := ih (fun j ↦ A j.succ) fun j ↦ hA _
    exact ⟨A 0 ∪ a, union_finSets (hA 0) ha, fun x ↦ by
      rw [ZFSet.mem_union, h, Fin.exists_fin_succ]⟩

/-- Finitely many countable ordinals have a common bound. -/
theorem exists_bound (A : Fin N → ZFSet.{u}) (hA : ∀ j, A j ∈ aleph1In V) :
    ∃ γ ∈ aleph1In V, ∀ j, A j ∈ γ ∨ A j = γ := by
  have ho := isOrdinal_aleph1In (M := V)
  induction N with
  | zero => exact ⟨_, omega_subset_aleph1In (zfNat_mem_omega 0), fun j ↦ j.elim0⟩
  | succ N ih =>
    obtain ⟨γ, hγ, h⟩ := ih (fun j ↦ A j.succ) fun j ↦ hA _
    rcases (ho.mem hγ).mem_trichotomous (ho.mem (hA 0)) with h' | h' | h'
    · refine ⟨A 0, hA 0, Fin.cases (.inr rfl) fun j ↦ .inl ?_⟩
      rcases h j with h | h
      exacts [(ho.mem (hA 0)).isTransitive.mem_trans h h', h ▸ h']
    · exact ⟨γ, hγ, Fin.cases (.inr h'.symm) h⟩
    · exact ⟨γ, hγ, Fin.cases (.inl h') h⟩

/-! ### Triples and points -/

/-- The parts of a triple. -/
theorem exists_form (ho : o ∈ objects V S b) : ∃ d m r a,
    o = ZFSet.pair d (ZFSet.pair (tup m r) a) ∧ d ∈ aleph1In V ∧ a ∈ finSets V ∧
      (b ∈ d ∨ b = d) ∧ (∀ x ∈ a, x ∈ d ∨ x = d) ∧ Apart V S b d (tup m r) := by
  obtain ⟨d, f, a, rfl⟩ := exists_of_mem_objects ho
  obtain ⟨hd, hf, ha, h1, h2, h3⟩ := mem_objects.mp ho
  obtain ⟨m, r, rfl⟩ := exists_tup hf
  exact ⟨d, m, r, a, rfl, hd, ha, h1, h2, h3⟩

theorem mem_of_rights (h : Tr (rights V S b) o γ t) : o ∈ objects V S b ∧ γ ∈ aleph1In V ∧
    t ∈ Seqs := by
  obtain ⟨h1, h2⟩ := ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp h).1
  exact ⟨h1, ZFSet.pair_mem_prod.mp h2⟩

theorem mem_of_lefts (h : Tr (lefts V S b) o γ t) : o ∈ objects V S b ∧ γ ∈ aleph1In V ∧
    t ∈ Seqs := by
  obtain ⟨h1, h2⟩ := ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp h).1
  exact ⟨h1, ZFSet.pair_mem_prod.mp h2⟩

/-- Sequences which agree up to `b` with separated ones are separated. -/
theorem Apart.of_agree (h : Apart V S b d (tup m r)) (hz : ∀ i < m, ∀ x ∈ aleph1In V,
    x ∈ b ∨ x = b → Same S γ (zfNat (z i)) d (zfNat (r i)) x) : Apart V S b γ (tup m z) := by
  refine apart_tup.mpr fun i hi j hj hij ↦ ?_
  obtain ⟨x, hx, hxb, h⟩ := apart_tup.mp h i hi j hj hij
  exact ⟨x, hx, hxb, fun h' ↦ h ((hz i hi x hx hxb).symm.trans (h'.trans (hz j hj x hx hxb)))⟩

theorem stem_tup : Stem V S b (tup m w) h (tup m z) ↔ b ∈ aleph1In V ∧ h ∈ aleph1In V ∧
    (b ∈ h ∨ b = h) ∧ Apart V S b h (tup m z) ∧ ∀ i < m, ∀ x ∈ aleph1In V, x ∈ b ∨ x = b →
      Same S h (zfNat (z i)) b (zfNat (w i)) x := by
  constructor
  · intro h'
    have ho := (mem_of_rights h').1
    obtain ⟨hh, -, -, -, -, ha⟩ := mem_objects.mp ho
    obtain ⟨hb, hbh, hag⟩ := (tr_rights_tup ho).mp h'
    exact ⟨hb, hh, hbh, ha, hag⟩
  · rintro ⟨hb, hh, hbh, ha, hag⟩
    exact (tr_rights_tup (mem_objects.mpr ⟨hh, tup_mem _ _, empty_finSets, hbh,
      fun x hx ↦ (ZFSet.notMem_empty x hx).elim, ha⟩)).mpr ⟨hb, hbh, hag⟩

/-- Points over a stem have the length of the stem. -/
theorem Stem.exists_tup (h' : Stem V S b (tup m w) h t) : ∃ z, t = tup m z := by
  have ho := (mem_of_rights h').1
  obtain ⟨-, ht, -⟩ := mem_objects.mp ho
  obtain ⟨m', z, rfl⟩ := CompactLSpaces.exists_tup ht
  obtain rfl := (length_eq ho).2 h'
  exact ⟨z, rfl⟩

/-- Points over a stem can be moved to larger ordinals. -/
theorem Stem.lift (h' : Stem V S b (tup m w) h (tup m z)) (hγ : γ ∈ aleph1In V)
    (hh : h ∈ γ ∨ h = γ) (hz : ∀ i, ∀ x ∈ aleph1In V, x ∈ h ∨ x = h →
      Same S γ (zfNat (z' i)) h (zfNat (z i)) x) : Stem V S b (tup m w) γ (tup m z') := by
  have ho := isOrdinal_aleph1In (M := V)
  obtain ⟨hb, hh', hbh, ha, hag⟩ := stem_tup.mp h'
  have hle {x} (hx : x ∈ b ∨ x = b) : x ∈ h ∨ x = h := by
    rcases hx with hx | rfl
    · rcases hbh with h | rfl
      exacts [.inl ((ho.mem hh').isTransitive.mem_trans hx h), .inl hx]
    · exact hbh
  refine stem_tup.mpr ⟨hb, hγ, ?_, ha.of_agree fun i _ x hx hxb ↦ hz i x hx (hle hxb),
    fun i hi x hx hxb ↦ (hz i x hx (hle hxb)).trans (hag i hi x hx hxb)⟩
  rcases hbh with h | rfl
  · rcases hh with h' | rfl
    exacts [.inl ((ho.mem hγ).isTransitive.mem_trans h h'), .inl h]
  · exact hh

/-- Approximated pairs can be moved to larger ordinals. -/
theorem lefts_lift (h' : Tr (lefts V S b) o h (tup m z)) (hγ : γ ∈ aleph1In V)
    (hh : h ∈ γ ∨ h = γ) (hz : ∀ i, ∀ x ∈ aleph1In V, x ∈ h ∨ x = h →
      Same S γ (zfNat (z' i)) h (zfNat (z i)) x) : Tr (lefts V S b) o γ (tup m z') := by
  have ho := isOrdinal_aleph1In (M := V)
  have hO := (mem_of_lefts h').1
  obtain ⟨d, m', r, a, rfl, hd, ha, -, had, -⟩ := exists_form hO
  obtain rfl := (length_eq hO).1 h'
  obtain ⟨hh', hdh, h⟩ := (tr_lefts_tup hO).mp h'
  refine (tr_lefts_tup hO).mpr ⟨hγ, ?_, fun i hi x hx ↦ ?_⟩
  · rcases hh with h | rfl
    exacts [(ho.mem hγ).isTransitive.mem_trans hdh h, hdh]
  · refine (hz i x ((mem_finSets.mp ha).1 hx) (.inl ?_)).trans (h i hi x hx)
    rcases had x hx with h | rfl
    exacts [(ho.mem hh').isTransitive.mem_trans h hdh, hdh]

/-- If `o` fits below `(d, r, a)`, then it approximates the pairs which agree with `r` on `a`. -/
theorem FitsBox.lefts (h' : FitsBox V S b d (tup m r) a o) (hh : h ∈ aleph1In V)
    (hd : d ∈ h ∨ d = h)
    (hz : ∀ i < m, ∀ x ∈ a, Same S h (zfNat (z i)) d (zfNat (r i)) x) :
    Tr (lefts V S b) o h (tup m z) := by
  have ho := isOrdinal_aleph1In (M := V)
  obtain ⟨hL, d', -, f', -, a', -, rfl, haa⟩ := h'
  have hO := (mem_of_lefts hL).1
  obtain ⟨m', r', rfl⟩ := exists_tup (mem_objects.mp hO).2.1
  obtain rfl := (length_eq hO).1 hL
  obtain ⟨-, hdd, h⟩ := (tr_lefts_tup hO).mp hL
  refine (tr_lefts_tup hO).mpr ⟨hh, ?_, fun i hi x hx ↦ (hz i hi x (haa hx)).trans (h i hi x hx)⟩
  rcases hd with h' | rfl
  exacts [(ho.mem hh).isTransitive.mem_trans hdd h', hdd]

/-- The part of a sequence is unique. -/
theorem isPart_iff {j : ℕ} (hj : j < N) (ht : t ∈ Seqs) :
    IsPart m j (tup (N * m) z) t ↔ t = tup m fun i ↦ z (j * m + i) := by
  have hlt {i : ℕ} (hi : i < m) : j * m + i < N * m :=
    calc j * m + i < j * m + m := by omega
      _ = (j + 1) * m := by ring
      _ ≤ N * m := Nat.mul_le_mul_right m hj
  have key : IsPart m j (tup.{u} (N * m) z) (tup m fun i ↦ z (j * m + i)) := by
    intro i hi k hk
    constructor
    · intro h
      obtain ⟨i, him, rfl, rfl⟩ := pair_mem_tup.mp h
      exact ⟨_, zfNat_mem_omega _, pair_zfNat_mem_tup.mpr ⟨him, rfl⟩,
        pair_zfNat_mem_tup.mpr ⟨hlt him, rfl⟩⟩
    · rintro ⟨i', -, h1, h2⟩
      obtain ⟨i, him, rfl, rfl⟩ := pair_mem_tup.mp h1
      obtain ⟨-, rfl⟩ := pair_zfNat_mem_tup.mp h2
      exact pair_zfNat_mem_tup.mpr ⟨him, rfl⟩
  refine ⟨fun h ↦ ?_, fun h ↦ h ▸ key⟩
  have hsub {t : ZFSet.{u}} (ht : t ∈ Seqs) {x} (hx : x ∈ t) : ∃ i ∈ ZFSet.omega.{u},
      ∃ k ∈ ZFSet.omega.{u}, x = ZFSet.pair i k := by
    obtain ⟨m, r, rfl⟩ := exists_tup ht
    obtain ⟨i, hi, k, hk, rfl, -⟩ := ZFSet.mem_pairSep.mp hx
    exact ⟨i, hi, k, hk, rfl⟩
  ext x
  constructor
  · intro hx
    obtain ⟨i, hi, k, hk, rfl⟩ := hsub ht hx
    exact (key i hi k hk).mpr ((h i hi k hk).mp hx)
  · intro hx
    obtain ⟨i, hi, k, hk, rfl⟩ := hsub (tup_mem _ _) hx
    exact (h i hi k hk).mpr ((key i hi k hk).mp hx)

/-! ### Triples over a larger ordinal -/

/-- A triple which passes through a pair at `γ` is a triple over `γ`. -/
theorem objects_of_rights (h : Tr (rights V S b) o γ t) (hb : b ∈ aleph1In V)
    (hbγ : b ∈ γ ∨ b = γ) : o ∈ objects V S γ ∧ Tr (rights V S γ) o γ t := by
  have ho := isOrdinal_aleph1In (M := V)
  obtain ⟨hO, hγ, ht⟩ := mem_of_rights h
  obtain ⟨d, f, a, rfl⟩ := exists_of_mem_objects hO
  obtain ⟨hd, hf, ha, hbd, had, hap⟩ := mem_objects.mp hO
  have h' := (tr_rights hO).mp h
  have hO' : ZFSet.pair d (ZFSet.pair f a) ∈ objects V S γ := by
    refine mem_objects.mpr ⟨hd, hf, ha, h'.2.2.1, had, fun i hi j hj n hn k hk h1 h2 hij ↦ ?_⟩
    obtain ⟨x, hx, hxb, h⟩ := hap i hi j hj n hn k hk h1 h2 hij
    refine ⟨x, hx, ?_, h⟩
    rcases hbγ with hb | rfl
    · rcases hxb with hx | rfl
      exacts [.inl ((ho.mem hγ).isTransitive.mem_trans hx hb), .inl hb]
    · exact hxb
  exact ⟨hO', (tr_rights hO').mpr h'⟩

/-- Approximation does not depend on the ordinal below which the nodes differ. -/
theorem lefts_congr (h : o ∈ objects V S b) (h' : o ∈ objects V S c) :
    Tr (lefts V S b) o γ t ↔ Tr (lefts V S c) o γ t := by
  obtain ⟨d, f, a, rfl⟩ := exists_of_mem_objects h
  exact (tr_lefts h).trans (tr_lefts h').symm

end TopologyByExample.Forcing.CompactLSpaces
