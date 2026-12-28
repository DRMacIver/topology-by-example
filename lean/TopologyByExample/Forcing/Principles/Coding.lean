/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Ambient.Order
public import TopologyByExample.Forcing.Ambient.Ordinals
public import TopologyByExample.Forcing.Combinatorics.Axioms
public import TopologyByExample.Forcing.Definability.PureNotions
import TopologyByExample.Forcing.Sequence.Finite
import Mathlib.Data.Set.Finite.Lattice
import Mathlib.Order.Interval.Finset.Nat

/-!
# Codes of numbers, sets, functions and ordinals in the universe of sets

The elements of a type are coded by the members of a set `X` of the universe (`UniverseCode`).
There are codes for the natural numbers, for the ordinals below a given ordinal and for the elements
of any type, and they lift to subsets, functions and pairs. Quantifiers over `X` and simple
statements about codes (membership, inclusion, order, values, finiteness and countability) are
translated into statements about the type.

A principle for transitive models, read in the universe, is translated in this way into its usual
form for sets of natural numbers, sequences and countable ordinals.

This file was written by Codex (OpenAI's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

open Set Function Cardinal TransitiveModel

/-- A bijection of a Lean type with the elements of a ZF set. -/
structure UniverseCode (α : Type) (X : ZFSet.{0}) where
  /-- The code of an element of the type. -/
  enc : α → ZFSet.{0}
  /-- Codes distinguish distinct elements. -/
  inj : Injective enc
  /-- The set has exactly the codes as its members. -/
  mem_iff : ∀ x, x ∈ X ↔ ∃ a, enc a = x

namespace UniverseCode

variable {α β : Type} {X Y : ZFSet.{0}} (c : UniverseCode α X) (d : UniverseCode β Y)

/-- The von Neumann codes for natural numbers. -/
def nat : UniverseCode ℕ ZFSet.omega :=
  ⟨zfNat, zfNat_injective, fun _ ↦ mem_omega_iff.trans (exists_congr fun _ ↦ eq_comm)⟩

/-- Every code belongs to the representing set. -/
theorem mem (a : α) : c.enc a ∈ X := (c.mem_iff _).mpr ⟨a, rfl⟩

/-- Translate a universal quantifier over the representing set. -/
theorem all_iff {P : ZFSet.{0} → Prop} :
    (∀ x ∈ X, P x) ↔ ∀ a, P (c.enc a) := by
  refine ⟨fun h a ↦ h _ (c.mem a), fun h x hx ↦ ?_⟩
  obtain ⟨a, rfl⟩ := (c.mem_iff _).mp hx
  exact h a

/-- Translate an existential quantifier over the representing set. -/
theorem ex_iff {P : ZFSet.{0} → Prop} :
    (∃ x ∈ X, P x) ↔ ∃ a, P (c.enc a) := by
  refine ⟨?_, fun ⟨a, ha⟩ ↦ ⟨_, c.mem a, ha⟩⟩
  rintro ⟨x, hx, h⟩
  obtain ⟨a, rfl⟩ := (c.mem_iff _).mp hx
  exact ⟨a, h⟩

/-- The ZF subset representing a Lean subset. -/
def subsetCode (s : Set α) : ZFSet.{0} := ZFSet.range fun a : s ↦ c.enc a.val

/-- Elements of a subset are exactly the codes of its members. -/
theorem mem_subsetCode {s : Set α} {z : ZFSet.{0}} :
    z ∈ c.subsetCode s ↔ ∃ a ∈ s, c.enc a = z := by
  rw [subsetCode, ZFSet.mem_range]
  exact ⟨fun ⟨a, ha⟩ ↦ ⟨_, a.property, ha⟩, fun ⟨a, ha, he⟩ ↦ ⟨⟨a, ha⟩, he⟩⟩

/-- Subset codes preserve membership. -/
theorem enc_mem {s : Set α} {a : α} : c.enc a ∈ c.subsetCode s ↔ a ∈ s := by
  rw [mem_subsetCode]
  exact ⟨fun ⟨_, h, he⟩ ↦ c.inj he ▸ h, fun h ↦ ⟨a, h, rfl⟩⟩

/-- Lift a coding to power sets. -/
def pow : UniverseCode (Set α) (powersetIn (univ : Set ZFSet.{0}) X) where
  enc := c.subsetCode
  inj := by
    intro a b h
    ext x
    rw [← c.enc_mem, ← c.enc_mem, h]
  mem_iff s := by
    rw [mem_powersetIn_univ]
    constructor
    · intro hs
      refine ⟨{a | c.enc a ∈ s}, ?_⟩
      ext x
      rw [mem_subsetCode]
      refine ⟨fun ⟨a, ha, he⟩ ↦ he ▸ (show c.enc a ∈ s from ha), fun hx ↦ ?_⟩
      obtain ⟨a, rfl⟩ := (c.mem_iff _).mp (hs hx)
      exact ⟨a, hx, rfl⟩
    rintro ⟨a, rfl⟩ x hx
    obtain ⟨i, -, rfl⟩ := c.mem_subsetCode.mp hx
    exact c.mem i

/-- Translate a universal quantifier over a subset code. -/
theorem all_subset_iff {s : Set α} {P : ZFSet.{0} → Prop} :
    (∀ x ∈ c.subsetCode s, P x) ↔ ∀ a ∈ s, P (c.enc a) := by
  refine ⟨fun h a ha ↦ h _ (c.enc_mem.mpr ha), fun h x hx ↦ ?_⟩
  obtain ⟨a, ha, rfl⟩ := c.mem_subsetCode.mp hx
  exact h _ ha

/-- Translate an existential quantifier over a subset code. -/
theorem ex_subset_iff {s : Set α} {P : ZFSet.{0} → Prop} :
    (∃ x ∈ c.subsetCode s, P x) ↔ ∃ a ∈ s, P (c.enc a) := by
  refine ⟨?_, fun ⟨_, ha, hp⟩ ↦ ⟨_, c.enc_mem.mpr ha, hp⟩⟩
  rintro ⟨x, hx, hp⟩
  obtain ⟨a, ha, rfl⟩ := c.mem_subsetCode.mp hx
  exact ⟨_, ha, hp⟩

/-- The size of a subset code agrees with that of the original subset. -/
theorem card_subsetCode (s : Set α) : ZFSet.card (c.subsetCode s) = #s := by
  have he : (c.subsetCode s : Set ZFSet.{0}) = c.enc '' s :=
    Set.ext fun _ ↦ c.mem_subsetCode
  have h := Cardinal.mk_image_eq_lift _ s c.inj
  have hc : #((c.subsetCode s) : Set ZFSet.{0}) = Cardinal.lift.{1, 0}
      (ZFSet.card (c.subsetCode s)) := ZFSet.cardinalMk_coe_sort
  rw [← he, hc, Cardinal.lift_lift] at h
  exact Cardinal.lift_inj.mp h

/-- A subset has at most ℵ₁ elements precisely when its code admits an
injection into the internal first uncountable ordinal. -/
theorem small_iff {s : Set α} :
    HasInjectionIn univ (c.subsetCode s) (aleph1In univ) ↔ #s ≤ ℵ₁ := by
  rw [hasInjectionIn_univ_iff, card_aleph1In_univ, c.card_subsetCode]

/-- Decode an element of the representing set. -/
def decode (x : X) : α := ((c.mem_iff x.val).mp x.property).choose

/-- Encoding a decoded member gives back the member. -/
theorem enc_decode (x : X) : c.enc (c.decode x) = x.val :=
  ((c.mem_iff x.val).mp x.property).choose_spec

/-- A function is represented by the graph on corresponding codes. -/
def graph (f : α → β) : ZFSet.{0} := funGraph X (fun x ↦ d.enc (f (c.decode x)))

/-- The graph on corresponding codes is a ZF function. -/
theorem isFunc_graph (f : α → β) : ZFSet.IsFunc X Y (c.graph d f) :=
  isFunc_funGraph (fun _ ↦ d.mem _)

/-- Application of the coded graph corresponds to ordinary application. -/
theorem apply_graph (f : α → β) (a : α) : apply (c.graph d f) (c.enc a) = d.enc (f a) := by
  have h : c.decode ⟨c.enc a, c.mem a⟩ = a := c.inj (c.enc_decode _)
  rw [graph, apply_funGraph _ (c.mem a)]
  exact congrArg (fun i ↦ d.enc (f i)) h

/-- Lift the two codes to their corresponding function space. -/
def maps : UniverseCode (α → β) (funsIn (univ : Set ZFSet.{0}) X Y) where
  enc := c.graph d
  inj := by
    intro a b h
    funext x
    apply d.inj
    rw [← c.apply_graph d, ← c.apply_graph d, h]
  mem_iff F := by
    rw [mem_funsIn (mem_univ X) (mem_univ Y), and_iff_right (mem_univ _)]
    refine ⟨fun h ↦ ?_, fun ⟨f, hf⟩ ↦ hf ▸ c.isFunc_graph d f⟩
    let f (a : α) := d.decode ⟨_, apply_mem_codomain h (c.mem a)⟩
    refine ⟨f, ?_⟩
    refine (funGraph_apply_eq (c.isFunc_graph d f)).symm.trans ?_
    refine Eq.trans ?_ (funGraph_apply_eq h)
    apply congrArg (funGraph X)
    funext x
    obtain ⟨a, he⟩ := (c.mem_iff _).mp x.property
    rw [← he, c.apply_graph]
    exact d.enc_decode ⟨_, apply_mem_codomain h (c.mem a)⟩

/-- Translate a universal quantifier over ZF functions. -/
theorem all_graph_iff {P : ZFSet.{0} → Prop} :
    (∀ F, ZFSet.IsFunc X Y F → P F) ↔ ∀ f, P (c.graph d f) := by
  refine ⟨fun h f ↦ h _ (c.isFunc_graph d f), fun h F hF ↦ ?_⟩
  obtain ⟨f, rfl⟩ := ((c.maps d).mem_iff F).mp
    ((mem_funsIn (mem_univ X) (mem_univ Y)).mpr ⟨mem_univ _, hF⟩)
  exact h f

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

end UniverseCode

/-! ### Sets of natural numbers -/

namespace MillerBridge

open UniverseCode

/-- The class of all sets, as the model to which the sentences are applied. -/
abbrev U := (univ : Set ZFSet.{0})
/-- The coding of sets of natural numbers. -/
abbrev R := nat.pow

/-- Codes of infinite sets of numbers are the infinite sets of numbers of the universe. -/
theorem infinite_iff {b : Set ℕ} :
    IsInfiniteSubOmega (R.enc b) ↔ b.Infinite := by
  have hs := mem_powersetIn_univ.mp (R.mem b)
  rw [IsInfiniteSubOmega, and_iff_right hs, nat.all_iff]
  constructor
  · intro h
    apply infinite_of_forall_exists_gt
    intro k
    obtain ⟨i, hi, hk⟩ := nat.ex_subset_iff.mp (h k)
    exact ⟨i, hi, zfNat_mem_iff.mp hk⟩
  intro h k
  obtain ⟨i, hi, hk⟩ := h.exists_gt k
  exact ⟨_, nat.enc_mem.mpr hi, zfNat_mem_iff.mpr hk⟩

/-- Inclusion of codes is inclusion. -/
theorem subset_iff {b x : Set ℕ} : R.enc b ⊆ R.enc x ↔ b ⊆ x := by
  constructor
  · exact fun h i hi ↦ nat.enc_mem.mp (h (nat.enc_mem.mpr hi))
  intro h i hi
  obtain ⟨n, hn, rfl⟩ := nat.mem_subsetCode.mp hi
  exact nat.enc_mem.mpr (h hn)

/-- Inclusion modulo a finite set can be read off from codes. -/
theorem almost_iff {b a : Set ℕ} :
    AlmostSubset (R.enc b) (R.enc a) ↔ ∃ k : ℕ, ∀ n ∈ b, k ≤ n → n ∈ a := by
  rw [AlmostSubset, nat.ex_iff]
  constructor
  · rintro ⟨k, hk⟩
    exact ⟨k + 1, fun n hn hkn ↦ nat.enc_mem.mp
      (hk _ (nat.enc_mem.mpr hn) (zfNat_mem_iff.mpr hkn))⟩
  rintro ⟨k, hk⟩
  refine ⟨k, fun n hn hkn ↦ ?_⟩
  obtain ⟨i, hi, rfl⟩ := nat.mem_subsetCode.mp hn
  exact nat.enc_mem.mpr (hk _ hi (zfNat_mem_iff.mp hkn).le)

end MillerBridge

open UniverseCode in
/-- Being unbounded in `ω` means to be true for infinitely many numbers. -/
theorem unbounded_omega_iff (P : ZFSet.{0} → Prop) :
    (∀ m ∈ ZFSet.omega, ∃ i ∈ ZFSet.omega, m ∈ i ∧ P i) ↔
      {i | P (nat.enc i)}.Infinite := by
  rw [nat.all_iff]
  constructor
  · intro h
    apply infinite_of_forall_exists_gt
    intro k
    obtain ⟨i, hi, hp⟩ := nat.ex_iff.mp (h k)
    exact ⟨i, hp, zfNat_mem_iff.mp hi⟩
  intro h k
  obtain ⟨i, hi, hk⟩ := h.exists_gt k
  exact ⟨_, nat.mem i, zfNat_mem_iff.mpr hk, hi⟩

end TopologyByExample.Forcing
