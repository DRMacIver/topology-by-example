/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Bridge.MillerPrinciplesCoding
public import TopologyByExample.Forcing.LindelofCones.Sentences
import Mathlib.Data.Set.Finite.Lattice
import Mathlib.Order.Interval.Finset.Nat

/-!
# Codes of ordinals, pairs and arbitrary types

The elements of a type are coded by the members of a set of the universe. We give such codes for
the ordinals below a given ordinal, for pairs and for the elements of any type, and we translate
the simplest statements about codes: order, restrictions, membership in a relation, infinite and
finite subsets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal

namespace TopologyByExample.Forcing.UniverseCode

variable {α β γ : Type} {X Y Z : ZFSet.{0}} (c : UniverseCode α X) (d : UniverseCode β Y)
  (e : UniverseCode γ Z)

/-- The coding of pairs by pairs of codes. -/
def pairs : UniverseCode (α × β) (ZFSet.prod X Y) where
  enc p := ZFSet.pair (c.enc p.1) (d.enc p.2)
  inj p q h := Prod.ext (c.inj (ZFSet.pair_inj.mp h).1) (d.inj (ZFSet.pair_inj.mp h).2)
  mem_iff x := by
    rw [ZFSet.mem_prod]
    constructor
    · rintro ⟨a, ha, b, hb, rfl⟩
      obtain ⟨a, rfl⟩ := (c.mem_iff a).mp ha
      obtain ⟨b, rfl⟩ := (d.mem_iff b).mp hb
      exact ⟨(a, b), rfl⟩
    · rintro ⟨p, rfl⟩
      exact ⟨_, c.mem _, _, d.mem _, rfl⟩

/-- The set of the elements whose codes belong to `z`. -/
def preim (z : ZFSet.{0}) : Set α := {a | c.enc a ∈ z}

@[simp]
theorem mem_preim {z : ZFSet.{0}} {a : α} : a ∈ c.preim z ↔ c.enc a ∈ z := Iff.rfl

@[simp]
theorem preim_subsetCode (s : Set α) : c.preim (c.subsetCode s) = s :=
  Set.ext fun _ ↦ c.enc_mem

theorem subsetCode_preim {z : ZFSet.{0}} (h : z ⊆ X) : c.subsetCode (c.preim z) = z := by
  ext x
  rw [c.mem_subsetCode]
  constructor
  · rintro ⟨_, ha, rfl⟩
    exact ha
  · intro hx
    obtain ⟨_, rfl⟩ := (c.mem_iff x).mp (h hx)
    exact ⟨_, hx, rfl⟩

theorem subsetCode_subset (s : Set α) : c.subsetCode s ⊆ X :=
  mem_powersetIn_univ.mp (c.pow.mem s)

theorem subsetCode_subset_iff {s t : Set α} : c.subsetCode s ⊆ c.subsetCode t ↔ s ⊆ t :=
  ⟨fun h _ ha ↦ c.enc_mem.mp (h (c.enc_mem.mpr ha)), fun h _ hx ↦
    let ⟨_, ha, he⟩ := c.mem_subsetCode.mp hx; he ▸ c.enc_mem.mpr (h ha)⟩

/-- Quantification over the subsets of the representing set. -/
theorem all_sub_iff {P : ZFSet.{0} → Prop} :
    (∀ s ∈ (univ : Set ZFSet.{0}), s ⊆ X → P s) ↔ ∀ s, P (c.subsetCode s) :=
  ⟨fun h s ↦ h _ (mem_univ _) (c.subsetCode_subset s),
    fun h _ _ hs ↦ c.subsetCode_preim hs ▸ h (c.preim _)⟩

/-- Quantification over the subsets of the representing set. -/
theorem ex_sub_iff {P : ZFSet.{0} → Prop} :
    (∃ s ∈ (univ : Set ZFSet.{0}), s ⊆ X ∧ P s) ↔ ∃ s, P (c.subsetCode s) :=
  ⟨fun ⟨_, _, hs, h⟩ ↦ ⟨c.preim _, (c.subsetCode_preim hs).symm ▸ h⟩,
    fun ⟨s, h⟩ ↦ ⟨_, mem_univ _, c.subsetCode_subset s, h⟩⟩

/-- A statement which depends only on the codes in a set holds for some set if and only if it holds
for the code of some subset. -/
theorem ex_preim_iff {P : ZFSet.{0} → Prop} {Q : Set α → Prop} (h : ∀ z, P z ↔ Q (c.preim z)) :
    (∃ z ∈ (univ : Set ZFSet.{0}), P z) ↔ ∃ s, Q s :=
  ⟨fun ⟨z, _, hz⟩ ↦ ⟨_, (h z).mp hz⟩, fun ⟨s, hs⟩ ↦
    ⟨c.subsetCode s, mem_univ _, (h _).mpr ((c.preim_subsetCode s).symm ▸ hs)⟩⟩

/-- A statement which depends only on the codes in a set holds for all sets if and only if it holds
for the codes of all subsets. -/
theorem all_preim_iff {P : ZFSet.{0} → Prop} {Q : Set α → Prop} (h : ∀ z, P z ↔ Q (c.preim z)) :
    (∀ z ∈ (univ : Set ZFSet.{0}), P z) ↔ ∀ s, Q s :=
  ⟨fun hP s ↦ c.preim_subsetCode s ▸ (h _).mp (hP _ (mem_univ _)), fun hQ z _ ↦ (h z).mpr (hQ _)⟩

/-- The code of a function consists of the pairs of codes of an element and its value. -/
theorem pair_mem_graph {f : α → β} {a : α} {b : β} :
    ZFSet.pair (c.enc a) (d.enc b) ∈ c.graph d f ↔ f a = b := by
  have hf := c.isFunc_graph d f
  have h : ZFSet.pair (c.enc a) (d.enc (f a)) ∈ c.graph d f := by
    rw [← c.apply_graph d f a]
    exact pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ c.mem a)
  exact ⟨fun hp ↦ d.inj ((isFunction_of_isFunc hf).2 _ _ _ h hp), fun he ↦ he ▸ h⟩

include c in
/-- The size of the representing set is the size of the type. -/
theorem card_eq : ZFSet.card X = #α := by
  have h : c.subsetCode univ = X := by
    ext x
    rw [c.mem_subsetCode, c.mem_iff]
    simp
  rw [← h, c.card_subsetCode, mk_univ]

/-- Quantification over the codes of functions. -/
theorem ex_graph_iff {P : ZFSet.{0} → Prop} :
    (∃ F ∈ (univ : Set ZFSet.{0}), ZFSet.IsFunc X Y F ∧ P F) ↔ ∃ f, P (c.graph d f) := by
  constructor
  · rintro ⟨F, -, hF, h⟩
    obtain ⟨f, rfl⟩ := ((c.maps d).mem_iff F).mp
      ((TransitiveModel.mem_funsIn (mem_univ X) (mem_univ Y)).mpr ⟨mem_univ _, hF⟩)
    exact ⟨f, h⟩
  · exact fun ⟨f, h⟩ ↦ ⟨_, mem_univ _, c.isFunc_graph d f, h⟩

/-- The family of sets given by a set of pairs of codes. -/
def rel (z : ZFSet.{0}) (a : α) : Set β := {b | ZFSet.pair (c.enc a) (d.enc b) ∈ z}

/-- Quantification over sets of pairs of codes. -/
theorem all_rel_iff {P : ZFSet.{0} → Prop} {Q : (α → Set β) → Prop}
    (h : ∀ z, P z ↔ Q (c.rel d z)) : (∀ z ∈ (univ : Set ZFSet.{0}), P z) ↔ ∀ A, Q A := by
  refine ⟨fun H A ↦ ?_, fun H z _ ↦ (h z).mpr (H _)⟩
  have hA : c.rel d ((c.pairs d).subsetCode {p | p.2 ∈ A p.1}) = A :=
    funext fun a ↦ Set.ext fun b ↦ (c.pairs d).enc_mem (a := (a, b))
  exact hA ▸ (h _).mp (H _ (mem_univ _))

/-- Quantification over sets of pairs of codes. -/
theorem ex_rel_iff {P : ZFSet.{0} → Prop} {Q : (α → Set β) → Prop}
    (h : ∀ z, P z ↔ Q (c.rel d z)) : (∃ z ∈ (univ : Set ZFSet.{0}), P z) ↔ ∃ A, Q A := by
  have := (c.all_rel_iff d (P := fun z ↦ ¬ P z) (Q := fun A ↦ ¬ Q A) fun z ↦ not_congr (h z)).not
  push Not at this
  exact this

/-! ### Finite, countable and infinite sets -/

theorem finitePart_iff {s : Set α} :
    FinitePartIn (univ : Set ZFSet.{0}) X (c.subsetCode s) ↔ s.Finite := by
  have h (n : ℕ) : HasInjectionIn (univ : Set ZFSet.{0}) (c.subsetCode s) (nat.enc n) ↔
      #s ≤ n := by
    rw [hasInjectionIn_univ_iff, c.card_subsetCode, show nat.enc n = zfNat n from rfl,
      zfNat_eq_toZFSet, Ordinal.card_toZFSet, Ordinal.card_nat]
  rw [FinitePartIn, and_iff_right (c.subsetCode_subset s), nat.ex_iff, exists_congr h,
    ← Cardinal.lt_aleph0_iff_set_finite]
  exact ⟨fun ⟨n, hn⟩ ↦ hn.trans_lt natCast_lt_aleph0, fun h ↦
    let ⟨n, hn⟩ := Cardinal.lt_aleph0.mp h; ⟨n, hn.le⟩⟩

/-- Quantification over the finite subsets of the representing set. -/
theorem all_finite_iff {P : ZFSet.{0} → Prop} :
    (∀ s ∈ (univ : Set ZFSet.{0}), FinitePartIn univ X s → P s) ↔
      ∀ s : Finset α, P (c.subsetCode s) := by
  constructor
  · exact fun h s ↦ h _ (mem_univ _) (c.finitePart_iff.mpr s.finite_toSet)
  · intro h s _ hs
    obtain ⟨s, rfl⟩ := (c.pow.mem_iff s).mp (mem_powersetIn_univ.mpr hs.1)
    have := h (c.finitePart_iff.mp hs).toFinset
    rwa [Finite.coe_toFinset] at this

theorem countable_iff {s : Set α} :
    HasInjectionIn (univ : Set ZFSet.{0}) (c.subsetCode s) ZFSet.omega ↔ s.Countable := by
  rw [hasInjectionIn_univ_iff, c.card_subsetCode, nat.card_eq, mk_nat, mk_le_aleph0_iff,
    countable_coe_iff]

theorem le_continuum_iff {s : Set α} :
    HasInjectionIn (univ : Set ZFSet.{0}) (c.subsetCode s)
      (TransitiveModel.powersetIn univ ZFSet.omega) ↔ #s ≤ 𝔠 := by
  rw [hasInjectionIn_univ_iff, c.card_subsetCode, nat.pow.card_eq, mk_set_nat]

/-- A set of numbers is finite if and only if it has no members above some number. -/
theorem exists_forall_lt_iff {P : ℕ → Prop} :
    (∃ k : ℕ, ∀ n, k < n → ¬ P n) ↔ {n | P n}.Finite :=
  ⟨fun ⟨k, hk⟩ ↦ (finite_Iic k).subset fun n hn ↦ not_lt.mp fun h ↦ hk n h hn,
    fun h ↦ let ⟨k, hk⟩ := h.bddAbove; ⟨k, fun _ hn hP ↦ hn.not_ge (hk hP)⟩⟩

/-- A set of numbers is infinite if and only if it has arbitrarily large members. -/
theorem forall_exists_lt_iff {P : ℕ → Prop} :
    (∀ k : ℕ, ∃ n, k < n ∧ P n) ↔ {n | P n}.Infinite := by
  rw [Set.Infinite, ← exists_forall_lt_iff]
  push Not
  rfl

/-! ### Ordinals -/

/-- The coding of the ordinals below `o` by von Neumann ordinals. -/
def ord {o : Ordinal.{0}} (h : X = o.toZFSet) : UniverseCode o.ToType X where
  enc a := toZFSetOrderIso o a
  inj a b h := (toZFSetOrderIso o).injective (Subtype.ext h)
  mem_iff x := by
    rw [h]
    refine ⟨fun h ↦ exists_toZFSetOrderIso_eq h, ?_⟩
    rintro ⟨a, rfl⟩
    exact (toZFSetOrderIso o a).property

section Ordinals

variable {o : Ordinal.{0}} {h : X = o.toZFSet}

@[simp]
theorem ord_mem_ord {a b : o.ToType} : (ord h).enc a ∈ (ord h).enc b ↔ a < b :=
  toZFSetOrderIso_mem_iff

@[simp]
theorem ord_subset_ord {a b : o.ToType} : (ord h).enc a ⊆ (ord h).enc b ↔ a ≤ b :=
  toZFSetOrderIso_subset_iff

theorem mem_ord {x : ZFSet.{0}} {a : o.ToType} : x ∈ (ord h).enc a ↔ ∃ b < a, (ord h).enc b = x :=
  mem_toZFSetOrderIso_iff

theorem all_mem_ord {P : ZFSet.{0} → Prop} {a : o.ToType} :
    (∀ x ∈ (ord h).enc a, P x) ↔ ∀ b < a, P ((ord h).enc b) :=
  ⟨fun H _ hb ↦ H _ (ord_mem_ord.mpr hb), fun H _ hx ↦
    let ⟨b, hb, he⟩ := mem_ord.mp hx; he ▸ H b hb⟩

theorem ex_mem_ord {P : ZFSet.{0} → Prop} {a : o.ToType} :
    (∃ x ∈ (ord h).enc a, P x) ↔ ∃ b < a, P ((ord h).enc b) :=
  ⟨fun ⟨_, hx, H⟩ ↦ let ⟨b, hb, he⟩ := mem_ord.mp hx; ⟨b, hb, he.symm ▸ H⟩,
    fun ⟨_, hb, H⟩ ↦ ⟨_, ord_mem_ord.mpr hb, H⟩⟩

end Ordinals

@[simp]
theorem nat_mem_nat {m n : ℕ} : nat.enc m ∈ nat.enc n ↔ m < n := zfNat_mem_iff

theorem all_mem_nat {P : ZFSet.{0} → Prop} {n : ℕ} :
    (∀ x ∈ nat.enc n, P x) ↔ ∀ m < n, P (nat.enc m) := by
  refine ⟨fun H _ hb ↦ H _ (nat_mem_nat.mpr hb), fun H x hx ↦ ?_⟩
  obtain ⟨m, hm, rfl⟩ := mem_zfNat_nat_iff.mp hx
  exact H m hm

/-- A statement about all large natural numbers. -/
theorem nat_almost_iff {P : ZFSet.{0} → Prop} :
    (∃ k ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, k ∈ n → P n) ↔ {n : ℕ | ¬ P (nat.enc n)}.Finite := by
  refine nat.ex_iff.trans (Iff.trans ?_ (exists_forall_lt_iff (P := fun n ↦ ¬ P (nat.enc n))))
  refine exists_congr fun k ↦ nat.all_iff.trans (forall_congr' fun n ↦ imp_congr nat_mem_nat ?_)
  exact not_not.symm

/-- Inclusion modulo finite sets. -/
theorem nat_almost_imp_iff {P Q : ZFSet.{0} → Prop} :
    (∃ k ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, k ∈ n → P n → Q n) ↔
      ({n : ℕ | P (nat.enc n)} \ {n | Q (nat.enc n)}).Finite :=
  nat_almost_iff.trans (by simp only [Classical.not_imp]; rfl)

/-- A statement about infinitely many natural numbers. -/
theorem nat_often_iff {P : ZFSet.{0} → Prop} :
    (∀ k ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, k ∈ n ∧ P n) ↔ {n : ℕ | P (nat.enc n)}.Infinite :=
  Iff.trans (nat.all_iff.trans (forall_congr' fun _ ↦ nat.ex_iff.trans (exists_congr fun _ ↦
    and_congr_left' nat_mem_nat))) forall_exists_lt_iff

/-! ### All types and all sets -/

/-- Each type is coded by some set. -/
theorem exists_code (α : Type) : ∃ X, Nonempty (UniverseCode α X) := by
  obtain ⟨e⟩ : Nonempty (α ≃ (#α).ord.ToType) := by
    rw [← Cardinal.eq, mk_ord_toType]
  let f := ord (o := (#α).ord) rfl
  exact ⟨_, ⟨⟨fun a ↦ f.enc (e a), f.inj.comp e.injective, fun x ↦
    (f.mem_iff x).trans e.surjective.exists⟩⟩⟩

/-- Each set codes some type. -/
theorem exists_type (X : ZFSet.{0}) : ∃ α : Type, Nonempty (UniverseCode α X) := by
  let e := (equivShrink {x // x ∈ X}).symm
  refine ⟨Shrink {x // x ∈ X}, ⟨⟨fun a ↦ e a, Subtype.val_injective.comp e.injective, fun x ↦ ?_⟩⟩⟩
  constructor
  · exact fun h ↦ ⟨e.symm ⟨x, h⟩, by rw [e.apply_symm_apply]⟩
  · rintro ⟨a, rfl⟩
    exact (e a).property

end TopologyByExample.Forcing.UniverseCode
