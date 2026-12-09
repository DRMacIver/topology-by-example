/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Algebra.BigOperators.Finsupp.Basic
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.Subgroup.ZPowers.Basic

/-!
# The free Boolean group

A group is *Boolean* if every element is its own inverse, that is, `g * g = 1` for every `g`;
such a group is commutative. The *free Boolean group* `FreeBoolean X` on a type `X` is the group
of finite subsets of `X` under symmetric difference. We realise it as the multiplicative group of
finitely supported functions `X →₀ ZMod 2`: an element is determined by its support
(`FreeBoolean.support`), a finite subset of `X`, and the product of two elements has as support the
symmetric difference of their supports (`FreeBoolean.mem_support_mul`).

* `FreeBoolean.ι x` is the generator corresponding to `x : X` (the singleton `{x}`).
* `FreeBoolean.lift` is the universal property: every map from `X` to a commutative group in which
  every element is its own inverse extends uniquely to a homomorphism (`FreeBoolean.lift_ι`,
  `FreeBoolean.hom_ext`).
* `FreeBoolean.map f` is the homomorphism induced by a map `f : X → Y`.
* `FreeBoolean.ofFinset s` is the product of the generators of a finite set `s`; it is inverse to
  `FreeBoolean.support` (`FreeBoolean.finsetEquiv`).
* `FreeBoolean.word n w = ι (w 0) * ⋯ * ι (w (n - 1))` is the word map `Xⁿ → FreeBoolean X`, and
  `FreeBoolean.lengthLE X n` is the set of elements whose support has at most `n` points; it is the
  union of the ranges of the word maps of length at most `n` (`FreeBoolean.lengthLE_eq_iUnion`).
* `FreeBoolean.parity` is the homomorphism to `Multiplicative (ZMod 2)` sending each generator to
  the generator; it records the parity of the cardinality of the support.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample

universe u v w

/-- The free Boolean group on `X`: the finite subsets of `X` under symmetric difference, realised
as the multiplicative group of finitely supported functions `X → ZMod 2`. -/
def FreeBoolean (X : Type u) : Type u := Multiplicative (X →₀ ZMod 2)

namespace FreeBoolean

variable {X : Type u} {Y : Type v}

instance : CommGroup (FreeBoolean X) := inferInstanceAs (CommGroup (Multiplicative (X →₀ ZMod 2)))

instance : Inhabited (FreeBoolean X) := ⟨1⟩

/-- The identification of `FreeBoolean X` with the additive group `X →₀ ZMod 2`. -/
def toFinsupp : FreeBoolean X ≃ (X →₀ ZMod 2) := Multiplicative.toAdd

/-- The element of `FreeBoolean X` with the given indicator function. -/
def ofFinsupp : (X →₀ ZMod 2) ≃ FreeBoolean X := Multiplicative.ofAdd

@[simp] theorem toFinsupp_ofFinsupp (f : X →₀ ZMod 2) : toFinsupp (ofFinsupp f) = f := rfl

@[simp] theorem ofFinsupp_toFinsupp (g : FreeBoolean X) : ofFinsupp (toFinsupp g) = g := rfl

@[simp] theorem toFinsupp_mul (g h : FreeBoolean X) :
    toFinsupp (g * h) = toFinsupp g + toFinsupp h := rfl

@[simp] theorem toFinsupp_one : toFinsupp (1 : FreeBoolean X) = 0 := rfl

@[simp] theorem toFinsupp_inv (g : FreeBoolean X) : toFinsupp g⁻¹ = -toFinsupp g := rfl

theorem toFinsupp_injective : Function.Injective (toFinsupp : FreeBoolean X → X →₀ ZMod 2) :=
  toFinsupp.injective

@[ext] theorem ext {g h : FreeBoolean X} (hgh : ∀ x, toFinsupp g x = toFinsupp h x) : g = h :=
  toFinsupp_injective (Finsupp.ext hgh)

/-- Every element of a free Boolean group is its own inverse. -/
@[simp] theorem mul_self (g : FreeBoolean X) : g * g = 1 := by
  ext x
  simp only [toFinsupp_mul, Finsupp.coe_add, Pi.add_apply, toFinsupp_one, Finsupp.coe_zero,
    Pi.zero_apply]
  generalize toFinsupp g x = a
  fin_cases a <;> rfl

@[simp] theorem inv_eq_self (g : FreeBoolean X) : g⁻¹ = g :=
  inv_eq_of_mul_eq_one_right (mul_self g)

/-- The generator of `FreeBoolean X` corresponding to `x : X`: the singleton `{x}`. -/
def ι (x : X) : FreeBoolean X := ofFinsupp (Finsupp.single x 1)

@[simp] theorem toFinsupp_ι (x : X) : toFinsupp (ι x) = Finsupp.single x 1 := rfl

theorem ι_injective : Function.Injective (ι : X → FreeBoolean X) := by
  intro x y h
  have := congrArg toFinsupp h
  simpa using (Finsupp.single_left_injective (one_ne_zero (α := ZMod 2))) this

@[simp] theorem ι_inj {x y : X} : ι x = ι y ↔ x = y := ι_injective.eq_iff

theorem ι_ne_one (x : X) : ι x ≠ 1 := by
  intro h
  have := congrArg (fun g => toFinsupp g x) h
  simp at this

/-! ### Support -/

/-- The support of an element: the finite subset of `X` it represents. -/
def support (g : FreeBoolean X) : Finset X := (toFinsupp g).support

theorem mem_support_iff {g : FreeBoolean X} {x : X} : x ∈ support g ↔ toFinsupp g x = 1 := by
  rw [support, Finsupp.mem_support_iff]
  generalize toFinsupp g x = a
  revert a
  decide

theorem notMem_support_iff {g : FreeBoolean X} {x : X} : x ∉ support g ↔ toFinsupp g x = 0 := by
  rw [support, Finsupp.notMem_support_iff]

/-- An element of `FreeBoolean X` is determined by its support. -/
theorem support_injective : Function.Injective (support : FreeBoolean X → Finset X) := by
  intro g h hgh
  ext x
  by_cases hx : x ∈ support g
  · have hx' : x ∈ support h := hgh ▸ hx
    rw [mem_support_iff.1 hx, mem_support_iff.1 hx']
  · have hx' : x ∉ support h := hgh ▸ hx
    rw [notMem_support_iff.1 hx, notMem_support_iff.1 hx']

@[simp] theorem support_one : support (1 : FreeBoolean X) = ∅ := rfl

@[simp] theorem support_eq_empty {g : FreeBoolean X} : support g = ∅ ↔ g = 1 :=
  ⟨fun h => support_injective (h.trans support_one.symm), fun h => h ▸ support_one⟩

@[simp] theorem support_ι (x : X) : support (ι x) = {x} := by
  classical
  simp [support]

/-- The support of a product is the symmetric difference of the supports. -/
theorem mem_support_mul {g h : FreeBoolean X} {x : X} :
    x ∈ support (g * h) ↔ (x ∈ support g ↔ x ∉ support h) := by
  rw [mem_support_iff, mem_support_iff, mem_support_iff, toFinsupp_mul, Finsupp.add_apply]
  generalize toFinsupp g x = a
  generalize toFinsupp h x = b
  revert a b
  decide

theorem support_mul [DecidableEq X] (g h : FreeBoolean X) :
    support (g * h) = symmDiff (support g) (support h) := by
  ext x
  rw [mem_support_mul, Finset.mem_symmDiff]
  tauto

theorem support_mul_ι [DecidableEq X] (g : FreeBoolean X) {x : X} (hx : x ∉ support g) :
    support (g * ι x) = insert x (support g) := by
  ext y
  rw [mem_support_mul, support_ι, Finset.mem_singleton, Finset.mem_insert]
  by_cases hy : y = x
  · subst hy; simp [hx]
  · simp [hy]

/-- The product of the generators of the points of a finite set. -/
def ofFinset (s : Finset X) : FreeBoolean X := ∏ x ∈ s, ι x

@[simp] theorem ofFinset_empty : ofFinset (∅ : Finset X) = 1 := by simp [ofFinset]

@[simp] theorem support_ofFinset (s : Finset X) : support (ofFinset s) = s := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | insert a s ha ih =>
    rw [ofFinset, Finset.prod_insert ha, mul_comm, ← ofFinset, support_mul_ι _ (by rwa [ih]), ih]

@[simp] theorem ofFinset_support (g : FreeBoolean X) : ofFinset (support g) = g :=
  support_injective (support_ofFinset _)

/-- `FreeBoolean X` is in bijection with the finite subsets of `X`. -/
def finsetEquiv : FreeBoolean X ≃ Finset X where
  toFun := support
  invFun := ofFinset
  left_inv := ofFinset_support
  right_inv := support_ofFinset

/-! ### The universal property -/

theorem pow_val_add {G : Type w} [Monoid G] {y : G} (hy : y * y = 1) (a b : ZMod 2) :
    y ^ (a + b).val = y ^ a.val * y ^ b.val := by
  have h : ∀ c : ZMod 2, c = 0 ∨ c = 1 := by decide
  rcases h a with rfl | rfl <;> rcases h b with rfl | rfl
  · simp
  · simp
  · simp
  · rw [show ((1 : ZMod 2) + 1) = 0 from rfl, show (1 : ZMod 2).val = 1 from rfl]
    simp [hy]

/-- The homomorphism `FreeBoolean X →* G` extending a map `f : X → G` into a commutative group in
which every element is its own inverse. -/
noncomputable def lift {G : Type w} [CommGroup G] (hG : ∀ g : G, g * g = 1) (f : X → G) :
    FreeBoolean X →* G where
  toFun g := (toFinsupp g).prod fun x c => f x ^ c.val
  map_one' := by simp
  map_mul' g h := by
    rw [toFinsupp_mul]
    exact Finsupp.prod_add_index' (fun _ => by simp) fun x a b => pow_val_add (hG _) a b

@[simp] theorem lift_ι {G : Type w} [CommGroup G] (hG : ∀ g : G, g * g = 1) (f : X → G)
    (x : X) : lift hG f (ι x) = f x := by
  change (toFinsupp (ι x)).prod (fun x (c : ZMod 2) => f x ^ c.val) = f x
  rw [toFinsupp_ι, Finsupp.prod_single_index (by simp)]
  simp [show (1 : ZMod 2).val = 1 from rfl]

/-- Induction principle: a property of elements of `FreeBoolean X` that holds for `1` and is
preserved by multiplication by generators holds everywhere. -/
@[elab_as_elim]
theorem induction_on {motive : FreeBoolean X → Prop} (g : FreeBoolean X) (one : motive 1)
    (mul_ι : ∀ g x, motive g → motive (g * ι x)) : motive g := by
  rw [← ofFinset_support g]
  classical
  induction support g using Finset.induction_on with
  | empty => simpa using one
  | insert a s ha ih =>
    rw [ofFinset, Finset.prod_insert ha, mul_comm]
    exact mul_ι _ _ ih

/-- Two homomorphisms out of `FreeBoolean X` that agree on the generators are equal. -/
theorem hom_ext {M : Type w} [Monoid M] {φ ψ : FreeBoolean X →* M} (h : ∀ x, φ (ι x) = ψ (ι x)) :
    φ = ψ := by
  ext g
  induction g using induction_on with
  | one => simp
  | mul_ι g x ih => rw [map_mul, map_mul, ih, h]

theorem lift_unique {G : Type w} [CommGroup G] (hG : ∀ g : G, g * g = 1) (f : X → G)
    (φ : FreeBoolean X →* G) (hφ : ∀ x, φ (ι x) = f x) : φ = lift hG f :=
  hom_ext fun x => by rw [hφ, lift_ι]

/-- A homomorphism out of `FreeBoolean X` is the lift of its restriction to the generators. -/
theorem lift_comp_ι {G : Type w} [CommGroup G] (hG : ∀ g : G, g * g = 1)
    (φ : FreeBoolean X →* G) : lift hG (φ ∘ ι) = φ :=
  (lift_unique hG _ φ fun _ => rfl).symm

theorem lift_eq_prod {G : Type w} [CommGroup G] (hG : ∀ g : G, g * g = 1) (f : X → G)
    (g : FreeBoolean X) : lift hG f g = ∏ x ∈ support g, f x := by
  conv_lhs => rw [← ofFinset_support g]
  rw [ofFinset, map_prod]
  simp

/-- The generators generate `FreeBoolean X`. -/
theorem closure_range_ι : Subgroup.closure (range (ι : X → FreeBoolean X)) = ⊤ := by
  refine eq_top_iff.2 fun g _ => ?_
  clear ‹g ∈ ⊤›
  induction g using induction_on with
  | one => exact one_mem _
  | mul_ι g x ih => exact mul_mem ih (Subgroup.subset_closure (mem_range_self x))

/-! ### Functoriality -/

/-- The homomorphism `FreeBoolean X →* FreeBoolean Y` induced by a map `f : X → Y`. -/
noncomputable def map (f : X → Y) : FreeBoolean X →* FreeBoolean Y := lift mul_self (ι ∘ f)

@[simp] theorem map_ι (f : X → Y) (x : X) : map f (ι x) = ι (f x) := lift_ι _ _ _

@[simp] theorem map_id : map (id : X → X) = MonoidHom.id (FreeBoolean X) :=
  hom_ext fun x => by simp

theorem map_comp {Z : Type w} (f : X → Y) (g : Y → Z) :
    map (g ∘ f) = (map g).comp (map f) :=
  hom_ext fun x => by simp

/-! ### Parity -/

/-- The parity homomorphism: it sends every generator to the generator of
`Multiplicative (ZMod 2)`, so the image of `g` records the parity of the size of its support. -/
noncomputable def parity : FreeBoolean X →* Multiplicative (ZMod 2) :=
  lift (fun g => by
    change Multiplicative.ofAdd (g.toAdd + g.toAdd) = Multiplicative.ofAdd 0
    generalize g.toAdd = a
    fin_cases a <;> rfl) fun _ => Multiplicative.ofAdd 1

@[simp] theorem parity_ι (x : X) : parity (ι x) = Multiplicative.ofAdd 1 := lift_ι _ _ _

theorem parity_eq (g : FreeBoolean X) :
    parity g = Multiplicative.ofAdd ((support g).card : ZMod 2) := by
  rw [parity, lift_eq_prod, Finset.prod_const, ← ofAdd_nsmul, nsmul_one]

/-! ### Words -/

/-- The word map `Xⁿ → FreeBoolean X`, `w ↦ ι (w 0) * ⋯ * ι (w (n - 1))`. -/
def word (n : ℕ) (w : Fin n → X) : FreeBoolean X := ∏ i, ι (w i)

@[simp] theorem word_zero (w : Fin 0 → X) : word 0 w = 1 := by simp [word]

theorem word_succ (n : ℕ) (w : Fin (n + 1) → X) :
    word (n + 1) w = word n (fun i => w i.castSucc) * ι (w (Fin.last n)) := by
  simp [word, Fin.prod_univ_castSucc]

theorem support_mul_ι_subset [DecidableEq X] (g : FreeBoolean X) (x : X) :
    support (g * ι x) ⊆ insert x (support g) := by
  intro y hy
  rw [mem_support_mul, support_ι, Finset.mem_singleton] at hy
  rw [Finset.mem_insert]
  tauto

theorem card_support_word_le (n : ℕ) (w : Fin n → X) : (support (word n w)).card ≤ n := by
  classical
  induction n with
  | zero => simp
  | succ n ih =>
    rw [word_succ]
    exact (Finset.card_le_card (support_mul_ι_subset _ _)).trans
      ((Finset.card_insert_le _ _).trans (Nat.succ_le_succ (ih _)))

/-- Every element is the value of a word of length the size of its support. -/
theorem exists_word_eq (g : FreeBoolean X) : ∃ w : Fin (support g).card → X, word _ w = g := by
  refine ⟨fun i => ((support g).equivFin.symm i : X), ?_⟩
  conv_rhs => rw [← ofFinset_support g]
  rw [word, ofFinset, ← Finset.prod_coe_sort (support g) ι]
  exact Fintype.prod_equiv (support g).equivFin.symm _ _ fun _ => rfl

/-- The elements whose support has at most `n` points: `B_n(X)`, the values of the words of length
at most `n`. -/
def lengthLE (X : Type u) (n : ℕ) : Set (FreeBoolean X) := {g | (support g).card ≤ n}

theorem lengthLE_eq_iUnion (n : ℕ) :
    lengthLE X n = ⋃ (k : ℕ) (_ : k ≤ n), range (word (X := X) k) := by
  ext g
  simp only [lengthLE, mem_ofPred_eq, mem_iUnion, mem_range, exists_prop]
  constructor
  · intro hg
    obtain ⟨w, hw⟩ := exists_word_eq g
    exact ⟨_, hg, w, hw⟩
  · rintro ⟨k, hk, w, rfl⟩
    exact (card_support_word_le k w).trans hk

theorem iUnion_range_word : ⋃ n, range (word (X := X) n) = univ :=
  eq_univ_of_forall fun g => mem_iUnion.2 ⟨_, exists_word_eq g⟩

theorem iUnion_lengthLE : ⋃ n, lengthLE X n = univ :=
  eq_univ_of_forall fun g => mem_iUnion.2 ⟨(support g).card, show (support g).card ≤ _ from le_rfl⟩

theorem range_ι_eq : range (ι : X → FreeBoolean X) = {g | (support g).card = 1} := by
  ext g
  simp only [mem_range, mem_ofPred_eq, Finset.card_eq_one]
  constructor
  · rintro ⟨x, rfl⟩
    exact ⟨x, support_ι x⟩
  · rintro ⟨x, hx⟩
    exact ⟨x, support_injective (by rw [support_ι, hx])⟩

end FreeBoolean

end TopologyByExample
