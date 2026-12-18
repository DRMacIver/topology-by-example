/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Topology.Instances.ZMod
public import Mathlib.Topology.LocallyConstant.Basic
public import Mathlib.Topology.MetricSpace.CantorScheme
import Aesop.Frontend.Attribute
import Mathlib.Tactic.TypeStar

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.FreeBoolean`

Consolidated from 8 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: FreeBoolean/Carrier.lean
section _Consolidated_001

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
  simpa only using (Finsupp.single_left_injective (one_ne_zero (α := ZMod 2))) this

@[simp] theorem ι_inj {x y : X} : ι x = ι y ↔ x = y := ι_injective.eq_iff

theorem ι_ne_one (x : X) : ι x ≠ 1 := by
  intro h
  have := congrArg (fun g => toFinsupp g x) h
  simp only [toFinsupp_ι, Finsupp.single_eq_same, toFinsupp_one, Finsupp.coe_zero, Pi.zero_apply,
      one_ne_zero] at this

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
  simp only [support, toFinsupp_ι, ne_eq, one_ne_zero, not_false_eq_true, Finsupp.support_single]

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
  · subst hy; simp only [hx, not_true_eq_false, or_false]
  · simp only [hy, not_false_eq_true, iff_true, false_or]

/-- The product of the generators of the points of a finite set. -/
def ofFinset (s : Finset X) : FreeBoolean X := ∏ x ∈ s, ι x

@[simp] theorem ofFinset_empty : ofFinset (∅ : Finset X) = 1 := by simp [ofFinset]

@[simp] theorem support_ofFinset (s : Finset X) : support (ofFinset s) = s := by
  classical
  induction s using Finset.induction_on with
  | empty => simp only [ofFinset_empty, support_one]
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
  · simp only [add_zero, ZMod.val_zero, pow_zero, mul_one]
  · simp only [zero_add, ZMod.val_zero, pow_zero, one_mul]
  · simp only [add_zero, ZMod.val_zero, pow_zero, mul_one]
  · rw [show ((1 : ZMod 2) + 1) = 0 from rfl, show (1 : ZMod 2).val = 1 from rfl]
    simp only [ZMod.val_zero, pow_zero, pow_one, hy]

/-- The homomorphism `FreeBoolean X →* G` extending a map `f : X → G` into a commutative group in
which every element is its own inverse. -/
noncomputable def lift {G : Type w} [CommGroup G] (hG : ∀ g : G, g * g = 1) (f : X → G) :
    FreeBoolean X →* G where
  toFun g := (toFinsupp g).prod fun x c => f x ^ c.val
  map_one' := by simp only [toFinsupp_one, Finsupp.prod_zero_index]
  map_mul' g h := by
    rw [toFinsupp_mul]
    exact Finsupp.prod_add_index' (fun _ => by simp) fun x a b => pow_val_add (hG _) a b

@[simp] theorem lift_ι {G : Type w} [CommGroup G] (hG : ∀ g : G, g * g = 1) (f : X → G)
    (x : X) : lift hG f (ι x) = f x := by
  change (toFinsupp (ι x)).prod (fun x (c : ZMod 2) => f x ^ c.val) = f x
  rw [toFinsupp_ι, Finsupp.prod_single_index (by simp only [ZMod.val_zero, pow_zero])]
  simp only [show (1 : ZMod 2).val = 1 from rfl, pow_one]

/-- Induction principle: a property of elements of `FreeBoolean X` that holds for `1` and is
preserved by multiplication by generators holds everywhere. -/
@[elab_as_elim]
theorem induction_on {motive : FreeBoolean X → Prop} (g : FreeBoolean X) (one : motive 1)
    (mul_ι : ∀ g x, motive g → motive (g * ι x)) : motive g := by
  rw [← ofFinset_support g]
  classical
  induction support g using Finset.induction_on with
  | empty => simpa only [ofFinset_empty] using one
  | insert a s ha ih =>
    rw [ofFinset, Finset.prod_insert ha, mul_comm]
    exact mul_ι _ _ ih

/-- Two homomorphisms out of `FreeBoolean X` that agree on the generators are equal. -/
theorem hom_ext {M : Type w} [Monoid M] {φ ψ : FreeBoolean X →* M} (h : ∀ x, φ (ι x) = ψ (ι x)) :
    φ = ψ := by
  ext g
  induction g using induction_on with
  | one => simp only [map_one]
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
  simp only [lift_ι]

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
  hom_ext fun x => by simp only [map_ι, id_eq, MonoidHom.id_apply]

theorem map_comp {Z : Type w} (f : X → Y) (g : Y → Z) :
    map (g ∘ f) = (map g).comp (map f) :=
  hom_ext fun x => by simp only [map_ι, Function.comp_apply, MonoidHom.coe_comp]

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
  simp only [word, Fin.prod_univ_castSucc]

theorem support_mul_ι_subset [DecidableEq X] (g : FreeBoolean X) (x : X) :
    support (g * ι x) ⊆ insert x (support g) := by
  intro y hy
  rw [mem_support_mul, support_ι, Finset.mem_singleton] at hy
  rw [Finset.mem_insert]
  tauto

theorem card_support_word_le (n : ℕ) (w : Fin n → X) : (support (word n w)).card ≤ n := by
  classical
  induction n with
  | zero => simp only [word_zero, support_one, Finset.card_empty, Std.le_refl]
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

end
end _Consolidated_001

-- Source: FreeBoolean/LindelofNarrow.lean
section _Consolidated_002

/-!
# Countability lemmas for Lindelöf topological groups

This file collects the countability statements about a Lindelöf topological group `G` that feed
into Tkachenko's theorem that such a group is `ℝ`-factorizable.

* A Lindelöf group is `ω`-narrow: for every neighbourhood `U` of the identity, countably many
  translates of `U` cover `G` (`exists_countable_mul_cover`).
* For every neighbourhood `U` of the identity there are countably many open neighbourhoods `W` of
  the identity such that every conjugation `x ↦ g * x * g⁻¹` maps one of them into `U`
  (`exists_countable_conj_family`). Write `g = v * c` with `v` small and `c` in a countable set,
  and handle the conjugation by `c` first.
* A continuous real function on `G` has controlled oscillation on the translates of countably
  many neighbourhoods of the identity (`exists_countable_oscillation`).
* A Lindelöf group whose identity has a countable neighbourhood basis is second countable
  (`secondCountableTopology_of_lindelofSpace`): its right uniformity is countably generated, so it
  is pseudometrizable, and a Lindelöf pseudometrizable space is second countable.

The conjugation lemma is the argument of Guran's Theorem 3 for `ω`-narrow groups.

## References

* I. I. Guran, *On topological groups close to being Lindelöf*, Dokl. Akad. Nauk SSSR 256 (1981),
  1305–1307.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped Pointwise

namespace TopologyByExample.FreeBoolean

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [LindelofSpace G]

/-- A Lindelöf topological group is `ω`-narrow: for every neighbourhood `U` of the identity there
is a countable set `C` with `G = U * C`. -/
theorem exists_countable_mul_cover {U : Set G} (hU : U ∈ 𝓝 (1 : G)) :
    ∃ C : Set G, C.Countable ∧ ∀ g : G, ∃ c ∈ C, g * c⁻¹ ∈ U := by
  obtain ⟨t, ht, hcov⟩ := LindelofSpace.elim_nhds_subcover
    (fun c : G => (fun x => x * c⁻¹) ⁻¹' U) fun c => by
      have h := (show Continuous fun x : G => x * c⁻¹ by fun_prop).tendsto c
      rw [mul_inv_cancel] at h
      exact h hU
  rw [Set.eq_univ_iff_forall] at hcov
  refine ⟨t, ht, fun g => ?_⟩
  obtain ⟨c, hc, h⟩ := mem_iUnion₂.1 (hcov g)
  exact ⟨c, hc, h⟩

/-- In a Lindelöf topological group, for every neighbourhood `U` of the identity there is a
countable family of open neighbourhoods of the identity such that each conjugation maps some
member of the family into `U`. -/
theorem exists_countable_conj_family {U : Set G} (hU : U ∈ 𝓝 (1 : G)) :
    ∃ 𝒲 : Set (Set G), 𝒲.Countable ∧ (∀ W ∈ 𝒲, IsOpen W ∧ (1 : G) ∈ W) ∧
      ∀ g : G, ∃ W ∈ 𝒲, ∀ x ∈ W, g * x * g⁻¹ ∈ U := by
  obtain ⟨V₁, hV₁, hV₁U⟩ := exists_nhds_one_split hU
  obtain ⟨V₂, hV₂, hV₂V₁⟩ := exists_nhds_one_split hV₁
  have h1 : (1 : G) ∈ V₂ := mem_of_mem_nhds hV₂
  -- `V` is small enough that `a * b * c⁻¹ ∈ U` for all `a b c ∈ V`.
  set V : Set G := V₂ ∩ V₂⁻¹ with hVdef
  have hV : V ∈ 𝓝 (1 : G) := inter_mem hV₂ (inv_mem_nhds_one G hV₂)
  have hVU : ∀ a ∈ V, ∀ b ∈ V, ∀ c ∈ V, a * b * c⁻¹ ∈ U := by
    intro a ha b hb c hc
    refine hV₁U _ (hV₂V₁ a ha.1 b hb.1) _ ?_
    simpa only [one_mul] using hV₂V₁ 1 h1 c⁻¹ (Set.mem_inv.1 hc.2)
  obtain ⟨C, hC, hCcov⟩ := exists_countable_mul_cover hV
  let W : G → Set G := fun c => (fun x => c * x * c⁻¹) ⁻¹' interior V
  refine ⟨W '' C, hC.image W, ?_, fun g => ?_⟩
  · rintro _ ⟨c, -, rfl⟩
    refine ⟨isOpen_interior.preimage (by fun_prop), ?_⟩
    simpa [W] using mem_interior_iff_mem_nhds.2 hV
  · obtain ⟨c, hc, hgc⟩ := hCcov g
    refine ⟨W c, mem_image_of_mem W hc, fun x hx => ?_⟩
    have hx' : c * x * c⁻¹ ∈ V := interior_subset hx
    have := hVU _ hgc _ hx' _ hgc
    have e : g * c⁻¹ * (c * x * c⁻¹) * (g * c⁻¹)⁻¹ = g * x * g⁻¹ := by group
    rwa [e] at this

/-- A continuous real function on a Lindelöf topological group has oscillation less than `ε` on
suitable translates of countably many open neighbourhoods of the identity: there is a countable
family `𝒱` of open neighbourhoods of the identity such that every `x` has some `V ∈ 𝒱` with
`|f (x * u) - f x| < ε` for all `u ∈ V`. -/
theorem exists_countable_oscillation {f : G → ℝ} (hf : Continuous f) {ε : ℝ} (hε : 0 < ε) :
    ∃ 𝒱 : Set (Set G), 𝒱.Countable ∧ (∀ V ∈ 𝒱, IsOpen V ∧ (1 : G) ∈ V) ∧
      ∀ x : G, ∃ V ∈ 𝒱, ∀ u ∈ V, dist (f (x * u)) (f x) < ε := by
  have hW : ∀ y : G, ∃ V : Set G, IsOpen V ∧ (1 : G) ∈ V ∧
      ∀ v ∈ V, ∀ w ∈ V, dist (f (y * (v * w))) (f y) < ε / 2 := by
    intro y
    have h1 : (fun w => f (y * w)) ⁻¹' Metric.ball (f y) (ε / 2) ∈ 𝓝 (1 : G) := by
      have h := (hf.comp (show Continuous fun w : G => y * w by fun_prop)).tendsto 1
      simp only [Function.comp_def, mul_one] at h
      exact h (Metric.ball_mem_nhds _ (half_pos hε))
    obtain ⟨V, hVo, hV1, hVV⟩ := exists_open_nhds_one_mul_subset h1
    exact ⟨V, hVo, hV1, fun v hv w hw => hVV (mul_mem_mul hv hw)⟩
  choose V hVo hV1 hV using hW
  obtain ⟨t, htc, hcov⟩ := LindelofSpace.elim_nhds_subcover
    (fun y : G => (fun x => y⁻¹ * x) ⁻¹' V y) fun y =>
      ((hVo y).preimage (by fun_prop)).mem_nhds (by simpa using hV1 y)
  rw [Set.eq_univ_iff_forall] at hcov
  refine ⟨V '' t, htc.image V, ?_, fun x => ?_⟩
  · rintro _ ⟨y, -, rfl⟩
    exact ⟨hVo y, hV1 y⟩
  · obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.1 (hcov x)
    refine ⟨V y, mem_image_of_mem V hy, fun u hu => ?_⟩
    have e1 := hV y _ hxy u hu
    have e2 := hV y _ hxy 1 (hV1 y)
    have h1 : y * (y⁻¹ * x * u) = x * u := by group
    have h2 : y * (y⁻¹ * x * 1) = x := by group
    rw [h1] at e1
    rw [h2] at e2
    calc dist (f (x * u)) (f x) ≤ dist (f (x * u)) (f y) + dist (f y) (f x) := dist_triangle _ _ _
      _ = dist (f (x * u)) (f y) + dist (f x) (f y) := by rw [dist_comm (f y)]
      _ < ε / 2 + ε / 2 := add_lt_add e1 e2
      _ = ε := add_halves ε

omit [LindelofSpace G] in
/-- A topological group whose identity has a countable neighbourhood basis is pseudometrizable
(its right uniformity is countably generated). -/
theorem pseudoMetrizableSpace_of_isCountablyGenerated [(𝓝 (1 : G)).IsCountablyGenerated] :
    PseudoMetrizableSpace G := by
  let := IsTopologicalGroup.rightUniformSpace G
  have : (uniformity G).IsCountablyGenerated := by
    rw [uniformity_eq_comap_nhds_one']
    infer_instance
  exact ⟨⟨_, rfl, this⟩⟩

/-- A Lindelöf topological group whose identity has a countable neighbourhood basis is second
countable. -/
theorem secondCountableTopology_of_lindelofSpace [(𝓝 (1 : G)).IsCountablyGenerated] :
    SecondCountableTopology G := by
  have := pseudoMetrizableSpace_of_isCountablyGenerated (G := G)
  infer_instance

end TopologyByExample.FreeBoolean

end
end _Consolidated_002

-- Source: FreeBoolean/OkunevTamanoFat.lean
section _Consolidated_003

/-!
# Fat sets of points of `ℝⁿ`

A set `F` of points of `ι → ℝ` is *fat* (`IsFat F`) if, for every set `U` of fewer than continuum
many reals, some point of `F` has no coordinate in `U`. Fat closed sets are the test sets in the
Okunev–Tamano criterion for the finite powers of a space of Michael-line type to be Lindelöf.

The main result, `IsSplitting.isFat`, gives a sufficient condition. Call `F` *splitting* if every
nonempty relatively open piece of `F` contains, for every point `p`, a point all of whose
coordinates differ from those of `p`. A nonempty closed splitting set is fat: a binary tree of
closed balls with centres in `F`, whose two children have disjoint coordinate intervals, induces a
map from the Cantor space `ℕ → Bool` into `F` all of whose coordinate maps are injective, and fewer
than continuum many branches can have a coordinate in a set of fewer than continuum many reals.

This is the Cantor-set step in the proof of Theorem 1.12 of Okunev and Tamano. There the
injective maps from the Cantor set come from a theorem of Przymusiński, applied to the closure of
an uncountable closed discrete set given by Baturov's theorem; here they are built directly from
the splitting property.

## References

* O. Okunev and K. Tamano, *Lindelöf powers and products of function spaces*, Proc. Amer. Math. Soc.
  124 (1996), 2905–2916 (Theorem 1.12).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Metric Cardinal PiNat
open scoped Topology

namespace TopologyByExample.FreeBoolean

variable {ι : Type}

/-- A set `F` of points of `ι → ℝ` is *fat* if, for every set `U` of fewer than continuum many
reals, some point of `F` has no coordinate in `U`. -/
def IsFat (F : Set (ι → ℝ)) : Prop :=
  ∀ U : Set ℝ, #U < 𝔠 → ∃ p ∈ F, ∀ i, p i ∉ U

/-- A set `F` of points of `ι → ℝ` is *splitting* if every nonempty relatively open piece of `F`
contains, for every point `p`, a point all of whose coordinates differ from those of `p`. -/
def IsSplitting (F : Set (ι → ℝ)) : Prop :=
  ∀ V : Set (ι → ℝ), IsOpen V → (V ∩ F).Nonempty → ∀ p : ι → ℝ, ∃ q ∈ V ∩ F, ∀ i, q i ≠ p i

/-- One splitting step: near a point `c` of a splitting set there is a second point `q` of the set,
and a radius `s`, such that the closed balls of radius `s` about `c` and `q` lie in the ball of
radius `r` about `c` and have disjoint coordinate intervals. -/
theorem IsSplitting.exists_split [Fintype ι] {F : Set (ι → ℝ)} (hF : IsSplitting F)
    {c : ι → ℝ} (hc : c ∈ F) {r : ℝ} (hr : 0 < r) :
    ∃ q ∈ F, ∃ s : ℝ, 0 < s ∧ s ≤ r / 4 ∧ dist q c < r / 2 ∧ ∀ i, 2 * s < |q i - c i| := by
  obtain ⟨q, ⟨hqV, hqF⟩, hq⟩ :=
    hF (ball c (r / 2)) isOpen_ball ⟨c, mem_ball_self (by positivity), hc⟩ c
  have h1 : ∀ᶠ s in 𝓝[>] (0 : ℝ), ∀ i, 2 * s < |q i - c i| := by
    rw [Filter.eventually_all]
    intro i
    have hpos : 0 < |q i - c i| := abs_pos.2 (sub_ne_zero.2 (hq i))
    have ht : Tendsto (fun s : ℝ => 2 * s) (𝓝[>] 0) (𝓝 0) := by
      have := ((continuous_const_mul (2 : ℝ)).tendsto 0).mono_left
        (nhdsWithin_le_nhds (s := Ioi (0 : ℝ)))
      simpa only [mul_zero] using this
    exact ht.eventually (gt_mem_nhds hpos)
  have h2 : ∀ᶠ s in 𝓝[>] (0 : ℝ), s ≤ r / 4 :=
    nhdsWithin_le_nhds (ge_mem_nhds (by positivity : (0 : ℝ) < r / 4))
  have h3 : ∀ᶠ s in 𝓝[>] (0 : ℝ), 0 < s := self_mem_nhdsWithin
  obtain ⟨s, hs1, hs2, hs3⟩ := (h1.and (h2.and h3)).exists
  exact ⟨q, hqF, s, hs3, hs2, hqV, hs1⟩

/-- A nonempty closed splitting set admits a map from the Cantor space `ℕ → Bool` into it all of
whose coordinate maps are injective. -/
theorem IsSplitting.exists_cantor_map [Finite ι] {F : Set (ι → ℝ)} (hF : IsSplitting F)
    (hFc : IsClosed F) (hne : F.Nonempty) :
    ∃ f : (ℕ → Bool) → ι → ℝ, (∀ x, f x ∈ F) ∧
      ∀ i, Function.Injective fun x => f x i := by
  classical
  have := Fintype.ofFinite ι
  obtain ⟨c₀, hc₀⟩ := hne
  have step : ∀ (c : ι → ℝ) (r : ℝ), ∃ q : ι → ℝ, ∃ s : ℝ, c ∈ F → 0 < r →
      (q ∈ F ∧ 0 < s ∧ s ≤ r / 4 ∧ dist q c < r / 2 ∧ ∀ i, 2 * s < |q i - c i|) := by
    intro c r
    by_cases h : c ∈ F ∧ 0 < r
    · obtain ⟨q, hq, s, hs⟩ := hF.exists_split h.1 h.2
      exact ⟨q, s, fun _ _ => ⟨hq, hs⟩⟩
    · exact ⟨c, r, fun h1 h2 => (h ⟨h1, h2⟩).elim⟩
  choose qf sf hqs using step
  let child : Bool → (ι → ℝ) × ℝ → (ι → ℝ) × ℝ :=
    fun b x => (if b then qf x.1 x.2 else x.1, sf x.1 x.2)
  let node : List Bool → (ι → ℝ) × ℝ := fun l => l.foldr child (c₀, 1)
  have node_cons : ∀ b l, node (b :: l) = child b (node l) := fun _ _ => rfl
  have hinv : ∀ l, (node l).1 ∈ F ∧ 0 < (node l).2 ∧ (node l).2 ≤ (1 / 4 : ℝ) ^ l.length := by
    intro l
    induction l with
    | nil => exact ⟨hc₀, one_pos, by simp [node]⟩
    | cons b l ih =>
      obtain ⟨h1, h2, h3, -, -⟩ := hqs _ _ ih.1 ih.2.1
      rw [node_cons]
      refine ⟨?_, h2, ?_⟩
      · cases b
        · exact ih.1
        · exact h1
      · simp only [child, List.length_cons, pow_succ]
        nlinarith [ih.2.2]
  have hnest : ∀ l b, closedBall (node (b :: l)).1 (node (b :: l)).2 ⊆
      closedBall (node l).1 (node l).2 := by
    intro l b
    obtain ⟨-, h2, h3, h4, -⟩ := hqs _ _ (hinv l).1 (hinv l).2.1
    have hr := (hinv l).2.1
    rw [node_cons]
    cases b
    · exact closedBall_subset_closedBall (by simp only [child]; linarith)
    · refine closedBall_subset_closedBall' ?_
      simp only [child, ↓reduceIte]
      linarith
  have hsep : ∀ l (y z : ι → ℝ), y ∈ closedBall (node (false :: l)).1 (node (false :: l)).2 →
      z ∈ closedBall (node (true :: l)).1 (node (true :: l)).2 → ∀ i, y i ≠ z i := by
    intro l y z hy hz i hyz
    obtain ⟨-, -, -, -, h5⟩ := hqs _ _ (hinv l).1 (hinv l).2.1
    rw [node_cons] at hy hz
    simp only [child, mem_closedBall, ↓reduceIte, Bool.false_eq_true] at hy hz
    have hy' : |y i - (node l).1 i| ≤ sf (node l).1 (node l).2 :=
      (Real.dist_eq _ _ ▸ dist_le_pi_dist y (node l).1 i).trans hy
    have hz' : |z i - qf (node l).1 (node l).2 i| ≤ sf (node l).1 (node l).2 :=
      (Real.dist_eq _ _ ▸ dist_le_pi_dist z _ i).trans hz
    have h5 := h5 i
    rw [hyz] at hy'
    have : |qf (node l).1 (node l).2 i - (node l).1 i| ≤
        |z i - qf (node l).1 (node l).2 i| + |z i - (node l).1 i| := by
      calc |qf (node l).1 (node l).2 i - (node l).1 i|
          = |(z i - (node l).1 i) - (z i - qf (node l).1 (node l).2 i)| := by ring_nf
        _ ≤ |z i - (node l).1 i| + |z i - qf (node l).1 (node l).2 i| := abs_sub _ _
        _ = _ := add_comm _ _
    linarith
  let A : List Bool → Set (ι → ℝ) := fun l => closedBall (node l).1 (node l).2 ∩ F
  have hanti : CantorScheme.ClosureAntitone A := by
    intro l b
    refine (closure_inter_subset_inter_closure _ _).trans ?_
    rw [isClosed_closedBall.closure_eq, hFc.closure_eq]
    exact inter_subset_inter_left _ (hnest l b)
  have hdiam : CantorScheme.VanishingDiam A := by
    intro x
    have hbound : ∀ n, Metric.ediam (A (res x n)) ≤ ENNReal.ofReal (2 * (1 / 4 : ℝ) ^ n) := by
      intro n
      refine Metric.ediam_le fun y hy z hz => ?_
      rw [edist_dist]
      refine ENNReal.ofReal_le_ofReal ?_
      have h := (hinv (res x n)).2.2
      rw [res_length] at h
      calc dist y z ≤ dist y (node (res x n)).1 + dist z (node (res x n)).1 :=
            dist_triangle_right _ _ _
        _ ≤ (node (res x n)).2 + (node (res x n)).2 := add_le_add hy.1 hz.1
        _ ≤ 2 * (1 / 4 : ℝ) ^ n := by linarith
    have hlim : Tendsto (fun n : ℕ => ENNReal.ofReal (2 * (1 / 4 : ℝ) ^ n)) atTop (𝓝 0) := by
      have : Tendsto (fun n : ℕ => 2 * (1 / 4 : ℝ) ^ n) atTop (𝓝 0) := by
        simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num : (0 : ℝ) ≤ 1 / 4)
          (by norm_num)).const_mul (2 : ℝ)
      simpa only [one_div, inv_pow, Nat.ofNat_nonneg, ENNReal.ofReal_mul, ENNReal.ofReal_ofNat,
          Nat.ofNat_pos, pow_pos, ENNReal.ofReal_inv_of_pos, ENNReal.ofReal_pow,
          ENNReal.ofReal_zero] using (ENNReal.tendsto_ofReal this)
    exact tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds hlim (fun _ => bot_le)
      hbound
  have hnonempty : ∀ l, (A l).Nonempty := fun l =>
    ⟨(node l).1, mem_closedBall_self (hinv l).2.1.le, (hinv l).1⟩
  have hdom := CantorScheme.ClosureAntitone.map_of_vanishingDiam hdiam hanti hnonempty
  let f : (ℕ → Bool) → ι → ℝ := fun x => (CantorScheme.inducedMap A).2 ⟨x, hdom ▸ Set.mem_univ x⟩
  have hf : ∀ x n, f x ∈ A (res x n) := fun x n =>
    CantorScheme.map_mem (A := A) ⟨x, hdom ▸ Set.mem_univ x⟩ n
  refine ⟨f, fun x => (hf x 0).2, fun i x y hxy => ?_⟩
  by_contra hne
  have hex : ∃ n, x n ≠ y n := by
    by_contra h
    exact hne (funext fun m => not_not.1 fun hm => h ⟨m, hm⟩)
  let n := Nat.find hex
  have hres : res x n = res y n := res_eq_res.2 fun m hm => not_not.1 (Nat.find_min hex hm)
  have hn : x n ≠ y n := Nat.find_spec hex
  have hx := (hf x (n + 1)).1
  have hy := (hf y (n + 1)).1
  rw [res_succ] at hx hy
  rw [hres] at hx
  simp only at hxy
  cases hxn : x n <;> cases hyn : y n <;> rw [hxn, hyn] at hn <;> simp only [ne_eq,
    not_true_eq_false] at hn
  · rw [hxn] at hx; rw [hyn] at hy
    exact hsep _ _ _ hx hy i hxy
  · rw [hxn] at hx; rw [hyn] at hy
    exact hsep _ _ _ hy hx i hxy.symm

/-- **A nonempty closed splitting set is fat.** -/
theorem IsSplitting.isFat [Finite ι] {F : Set (ι → ℝ)} (hF : IsSplitting F) (hFc : IsClosed F)
    (hne : F.Nonempty) : IsFat F := by
  obtain ⟨f, hfF, hinj⟩ := hF.exists_cantor_map hFc hne
  intro U hU
  have hbad : #(⋃ i, {x : ℕ → Bool | f x i ∈ U}) < 𝔠 := by
    refine (mk_iUnion_le _).trans_lt ?_
    have h1 : ⨆ i, #{x : ℕ → Bool | f x i ∈ U} ≤ #U := by
      refine ciSup_le' fun i => ?_
      refine mk_le_of_injective
        (f := fun x : {x : ℕ → Bool | f x i ∈ U} => (⟨f x i, x.property⟩ : U))
        fun a b hab => Subtype.ext (hinj i (congrArg Subtype.val hab))
    have h2 : #ι < 𝔠 := (lt_aleph0_of_finite ι).trans aleph0_lt_continuum
    exact mul_lt_of_lt aleph0_le_continuum h2 (h1.trans_lt hU)
  have hall : (⋃ i, {x : ℕ → Bool | f x i ∈ U}) ≠ Set.univ := by
    intro h
    rw [h, Cardinal.mk_univ] at hbad
    have : #(ℕ → Bool) = 𝔠 := by
      rw [← Cardinal.power_def, mk_bool, mk_nat]
      exact two_power_aleph0
    exact (lt_irrefl _ (this ▸ hbad))
  obtain ⟨x, hx⟩ := (ne_univ_iff_exists_notMem _).1 hall
  simp only [mem_iUnion, Set.mem_ofPred_eq, not_exists] at hx
  exact ⟨f x, hfF x, hx⟩

end TopologyByExample.FreeBoolean

end
end _Consolidated_003

-- Source: FreeBoolean/FreeTopology.lean
section _Consolidated_004

/-!
# The free Boolean topological group

For a topological space `X`, the *free Boolean topological group* `B(X)` is the free Boolean group
`FreeBoolean X` with the finest group topology for which the generator map `ι : X → B(X)` is
continuous. It exists because the infimum (in Mathlib's order, where `t₁ ≤ t₂` means that `t₁` is
finer) of a family of group topologies is a group topology, namely the infimum of the underlying
topologies; we take the infimum of all group topologies making `ι` continuous
(`FreeBoolean.freeGroupTopology`).

* `FreeBoolean.continuous_ι`: the generator map is continuous.
* `FreeBoolean.le_of_continuous_ι`: the topology of `B(X)` is finer than every group topology on
  `FreeBoolean X` for which `ι` is continuous. Continuity of a map out of `B(X)` may therefore be
  checked in any coarser group topology in which `ι` is continuous.
* `FreeBoolean.continuous_of_continuous_comp_ι`: a homomorphism from `B(X)` to a topological group
  is continuous as soon as its restriction to `X` is. In particular, every continuous map from `X`
  to a commutative topological group in which every element is its own inverse extends to a
  continuous homomorphism (`FreeBoolean.continuous_lift`), and a continuous map `X → Y` induces a
  continuous homomorphism `B(X) → B(Y)` (`FreeBoolean.continuous_map`).
* `FreeBoolean.continuous_word`: the word maps `Xⁿ → B(X)` are continuous.
* `FreeBoolean.continuous_parity`: the parity homomorphism to the discrete group of order two is
  continuous, so the elements with supports of even (or of odd) size form a clopen subgroup (or
  coset).
* If `ι` has a continuous left inverse `r : B(X) → X` (that is, `X` is a retract of `B(X)` via
  `ι`), then `ι` is an embedding (`FreeBoolean.isEmbedding_ι_of_leftInverse`), with closed range
  when `B(X)` is Hausdorff (`FreeBoolean.isClosedEmbedding_ι_of_leftInverse`), and every
  continuous map on `X` extends continuously to `B(X)`
  (`FreeBoolean.exists_continuous_extend_of_leftInverse`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample

universe u v w

namespace FreeBoolean

variable {X : Type u} [TopologicalSpace X] {Y : Type v} [TopologicalSpace Y]

/-- The topology of the free Boolean topological group: the infimum, in the lattice of group
topologies (where smaller means finer), of all group topologies on `FreeBoolean X` for which the
generator map `ι` is continuous. -/
def freeGroupTopology (X : Type u) [TopologicalSpace X] : GroupTopology (FreeBoolean X) :=
  sInf {t | Continuous[_, t.toTopologicalSpace] (ι : X → FreeBoolean X)}

/-- The free Boolean topological group on a topological space `X`. -/
instance instTopologicalSpace : TopologicalSpace (FreeBoolean X) :=
  (freeGroupTopology X).toTopologicalSpace

instance instIsTopologicalGroup : IsTopologicalGroup (FreeBoolean X) :=
  (freeGroupTopology X).toIsTopologicalGroup

theorem instTopologicalSpace_eq :
    (instTopologicalSpace : TopologicalSpace (FreeBoolean X)) =
      sInf (GroupTopology.toTopologicalSpace ''
        {t | Continuous[_, t.toTopologicalSpace] (ι : X → FreeBoolean X)}) :=
  rfl

/-- The generator map `X → B(X)` is continuous. -/
@[continuity, fun_prop]
theorem continuous_ι : Continuous (ι : X → FreeBoolean X) := by
  rw [instTopologicalSpace_eq]
  exact continuous_sInf_rng.2 (by rintro _ ⟨g, hg, rfl⟩; exact hg)

/-- The topology of `B(X)` is finer than every group topology for which `ι` is continuous. -/
theorem le_of_continuous_ι {t : TopologicalSpace (FreeBoolean X)}
    (ht : @IsTopologicalGroup _ t _) (hι : Continuous[_, t] (ι : X → FreeBoolean X)) :
    instTopologicalSpace ≤ t :=
  sInf_le ⟨⟨t, ht⟩, hι, rfl⟩

/-- The identity of `FreeBoolean X` is continuous from the free topology to any group topology for
which `ι` is continuous. This is the form in which the universal property is used to prove the
continuity of maps out of `B(X)`. -/
theorem continuous_id_of_continuous_ι {t : TopologicalSpace (FreeBoolean X)}
    (ht : @IsTopologicalGroup _ t _) (hι : Continuous[_, t] (ι : X → FreeBoolean X)) :
    Continuous[instTopologicalSpace, t] id :=
  continuous_id_of_le (le_of_continuous_ι ht hι)

/-- A homomorphism from `B(X)` to a topological group is continuous if its restriction to `X` is
continuous. -/
theorem continuous_of_continuous_comp_ι {G : Type w} [Group G] [TopologicalSpace G]
    [IsTopologicalGroup G] (φ : FreeBoolean X →* G) (hφ : Continuous (φ ∘ ι)) : Continuous φ := by
  have hgrp : @IsTopologicalGroup _ (TopologicalSpace.induced φ ‹_›) _ :=
    isTopologicalGroup_induced φ
  have hι : Continuous[_, TopologicalSpace.induced φ ‹_›] (ι : X → FreeBoolean X) :=
    continuous_induced_rng.2 hφ
  exact continuous_iff_le_induced.2 (le_of_continuous_ι hgrp hι)

theorem continuous_hom_iff {G : Type w} [Group G] [TopologicalSpace G]
    [IsTopologicalGroup G] (φ : FreeBoolean X →* G) : Continuous φ ↔ Continuous (φ ∘ ι) :=
  ⟨fun h => h.comp continuous_ι, continuous_of_continuous_comp_ι φ⟩

/-- The topological universal property: a continuous map from `X` to a commutative topological
group in which every element is its own inverse extends to a continuous homomorphism on `B(X)`. -/
@[continuity, fun_prop]
theorem continuous_lift {G : Type w} [CommGroup G] [TopologicalSpace G] [IsTopologicalGroup G]
    (hG : ∀ g : G, g * g = 1) {f : X → G} (hf : Continuous f) : Continuous (lift hG f) :=
  continuous_of_continuous_comp_ι _ (by
    have : (lift hG f) ∘ ι = f := funext (lift_ι hG f)
    rwa [this])

/-- Functoriality: a continuous map `X → Y` induces a continuous homomorphism `B(X) → B(Y)`. -/
@[continuity, fun_prop]
theorem continuous_map {f : X → Y} (hf : Continuous f) : Continuous (map f) :=
  continuous_lift _ (continuous_ι.comp hf)

/-- The word maps `Xⁿ → B(X)` are continuous. -/
@[continuity, fun_prop]
theorem continuous_word (n : ℕ) : Continuous (word n : (Fin n → X) → FreeBoolean X) :=
  continuous_finsetProd _ fun i _ => continuous_ι.comp (continuous_apply i)

/-- The parity homomorphism is continuous for the discrete topology on the group of order two. -/
@[continuity, fun_prop]
theorem continuous_parity : Continuous (parity : FreeBoolean X → Multiplicative (ZMod 2)) :=
  continuous_lift _ continuous_const

/-- The elements of a given parity form a clopen set. -/
theorem isClopen_parity_preimage (a : Multiplicative (ZMod 2)) :
    IsClopen {g : FreeBoolean X | parity g = a} :=
  (isClopen_discrete {a}).preimage continuous_parity

/-- The elements with supports of odd size form a clopen set. -/
theorem isClopen_odd : IsClopen {g : FreeBoolean X | Odd (support g).card} := by
  have : {g : FreeBoolean X | Odd (support g).card} =
      {g | parity g = Multiplicative.ofAdd 1} := by
    ext g
    rw [mem_ofPred_eq, mem_ofPred_eq, parity_eq, EmbeddingLike.apply_eq_iff_eq,
      ZMod.natCast_eq_one_iff_odd]
  rw [this]
  exact isClopen_parity_preimage _

/-- The elements with supports of even size form a clopen set (an open subgroup). -/
theorem isClopen_even : IsClopen {g : FreeBoolean X | Even (support g).card} := by
  have : {g : FreeBoolean X | Even (support g).card} =
      {g | Odd (support g).card}ᶜ := by
    ext g
    simp only [mem_ofPred_eq, mem_compl_iff, Nat.not_odd_iff_even]
  rw [this]
  exact isClopen_odd.compl

/-! ### Retractions -/

/-- If `ι` has a continuous left inverse, then `ι` is an embedding. -/
theorem isEmbedding_ι_of_leftInverse {r : FreeBoolean X → X} (hr : Continuous r)
    (h : Function.LeftInverse r ι) : IsEmbedding (ι : X → FreeBoolean X) :=
  h.isEmbedding hr continuous_ι

/-- If `B(X)` is Hausdorff and `ι` has a continuous left inverse, then `ι` is a closed
embedding. -/
theorem isClosedEmbedding_ι_of_leftInverse [T2Space (FreeBoolean X)] {r : FreeBoolean X → X}
    (hr : Continuous r) (h : Function.LeftInverse r ι) :
    IsClosedEmbedding (ι : X → FreeBoolean X) :=
  h.isClosedEmbedding hr continuous_ι

/-- If `ι` has a continuous left inverse `r`, every continuous map on `X` extends to a continuous
map on `B(X)` (namely its composite with `r`). -/
theorem exists_continuous_extend_of_leftInverse {Z : Type w} [TopologicalSpace Z]
    {r : FreeBoolean X → X} (hr : Continuous r) (h : Function.LeftInverse r ι) {f : X → Z}
    (hf : Continuous f) : ∃ F : FreeBoolean X → Z, Continuous F ∧ F ∘ ι = f :=
  ⟨f ∘ r, hf.comp hr, funext fun x => by simp only [Function.comp_apply, h x]⟩

end FreeBoolean

end TopologyByExample

end
end _Consolidated_004

-- Source: FreeBoolean/OkunevTamano.lean
section _Consolidated_005

/-!
# Lindelöf finite powers of spaces of Michael-line type

For a set `M` of reals, `IsolatedOutside M` is the real line with the topology generated by the
Euclidean open sets and the singletons of the points outside `M`: each point outside `M` is
isolated, while each point of `M` keeps its Euclidean neighbourhoods (the Michael line is the case
`M = ℚ`).

Say that `M` *meets every fat closed set* (`MeetsFat M`) if, for every `n` and every closed fat set
`F ⊆ ℝⁿ` (`IsFat`: for every set `U` of fewer than continuum many reals some point of `F` has no
coordinate in `U`), some point of `F` has all its coordinates in `M`. The main theorem,
`IsolatedOutside.lindelofSpace_pi`, says that then every finite power of `IsolatedOutside M` is
Lindelöf. This is one direction of Theorem 1.12 of Okunev and Tamano, for the real line.

## Proof

By induction on the number `n` of factors. Fix an open cover of `(IsolatedOutside M)ⁿ` and call a
set *countably covered* if countably many members of the cover cover it. Let `W` be the union of
the Euclidean open sets that are countably covered; `W` is Euclidean open and, by second
countability, countably covered. Its complement `F` is Euclidean closed. Suppose `F` is not
countably covered.

* At a point all of whose coordinates lie in `M` the two topologies of `ℝⁿ` have the same
  neighbourhoods, so such a point lies in `W`: no point of `F` has all its coordinates in `M`.
* Each hyperplane `{p | p i = c}` is a continuous image of `(IsolatedOutside M)ⁿ⁻¹`, Lindelöf by
  induction, so it is countably covered.
* Hence `F` is splitting (`IsSplitting`): if a nonempty relatively open piece `V ∩ F` lay in the
  union of the `n` hyperplanes through the coordinates of some point, it would be countably
  covered, and so would `V ⊆ (V ∩ F) ∪ W`, putting the points of `V ∩ F` into `W`.
* So `F` is fat (`IsSplitting.isFat`), and `MeetsFat M` gives a point of `F` with all coordinates in
  `M`, a contradiction.

Okunev and Tamano argue instead with an uncountable closed discrete set provided by Baturov's
theorem and a theorem of Przymusiński; the open-cover argument above avoids both. Only finite
powers are treated here (Okunev and Tamano also handle countable powers); finite powers suffice
for free Boolean groups.

## References

* O. Okunev and K. Tamano, *Lindelöf powers and products of function spaces*, Proc. Amer. Math. Soc.
  124 (1996), 2905–2916 (Theorem 1.12).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace
open scoped Topology

namespace TopologyByExample.FreeBoolean

/-- The real line with the points outside `M` isolated: the topology is generated by the Euclidean
open sets and the singletons of the points outside `M`. -/
def IsolatedOutside (_M : Set ℝ) : Type := ℝ

/-- A set `M` of reals *meets every fat closed set* if, for every `n` and every closed fat set
`F ⊆ ℝⁿ`, some point of `F` has all its coordinates in `M`. -/
def MeetsFat (M : Set ℝ) : Prop :=
  ∀ (n : ℕ) (F : Set (Fin n → ℝ)), IsClosed F → IsFat F → ∃ p ∈ F, ∀ i, p i ∈ M

namespace IsolatedOutside

variable {M : Set ℝ}

/-- The identity map to the real line. -/
def toReal : IsolatedOutside M ≃ ℝ := Equiv.refl ℝ

/-- The topology: the coarsest topology finer than the Euclidean one in which every set of points
outside `M` is open. -/
instance : TopologicalSpace (IsolatedOutside M) :=
  induced toReal inferInstance ⊓ generateFrom {s | ∀ x ∈ s, toReal x ∉ M}

/-- The neighbourhood filter as the infimum of the Euclidean one and the generated one. -/
theorem nhds_eq_inf (x : IsolatedOutside M) :
    𝓝 x = comap toReal (𝓝 (toReal x)) ⊓
      ⨅ s ∈ {s | x ∈ s ∧ s ∈ {s : Set (IsolatedOutside M) | ∀ y ∈ s, toReal y ∉ M}}, 𝓟 s := by
  have : 𝓝 x = @nhds _ (induced toReal inferInstance) x ⊓
      @nhds _ (generateFrom {s : Set (IsolatedOutside M) | ∀ y ∈ s, toReal y ∉ M}) x :=
    nhds_inf (t₁ := induced toReal inferInstance)
      (t₂ := generateFrom {s : Set (IsolatedOutside M) | ∀ y ∈ s, toReal y ∉ M})
  rw [this, nhds_induced, nhds_generateFrom]

/-- A point outside `M` is isolated. -/
theorem nhds_of_notMem {x : IsolatedOutside M} (hx : toReal x ∉ M) : 𝓝 x = pure x := by
  refine le_antisymm ?_ (pure_le_nhds x)
  rw [nhds_eq_inf, ← principal_singleton]
  refine inf_le_of_right_le (iInf₂_le {x} ⟨rfl, ?_⟩)
  rintro y rfl
  exact hx

/-- The neighbourhoods of a point of `M` are its Euclidean neighbourhoods. -/
theorem nhds_of_mem {x : IsolatedOutside M} (hx : toReal x ∈ M) :
    𝓝 x = comap toReal (𝓝 (toReal x)) := by
  rw [nhds_eq_inf]
  refine inf_eq_left.2 (le_iInf₂ fun s hs ↦ ?_)
  exact absurd hx (hs.2 _ hs.1)

/-- The identity map to the real line is continuous. -/
@[fun_prop]
theorem continuous_toReal : Continuous (toReal : IsolatedOutside M → ℝ) := by
  refine continuous_iff_continuousAt.2 fun x ↦ ?_
  by_cases hx : toReal x ∈ M
  · rw [ContinuousAt, nhds_of_mem hx]
    exact tendsto_comap
  · rw [ContinuousAt, nhds_of_notMem hx, tendsto_pure_left]
    exact fun s hs ↦ mem_of_mem_nhds hs

/-- A point outside `M` is isolated. -/
theorem isOpen_singleton {x : IsolatedOutside M} (hx : toReal x ∉ M) : IsOpen ({x} : Set _) :=
  isOpen_singleton_iff_nhds_eq_pure x |>.2 (nhds_of_notMem hx)

/-- A set of points outside `M` is open. -/
theorem isOpen_of_forall_notMem {s : Set (IsolatedOutside M)} (hs : ∀ x ∈ s, toReal x ∉ M) :
    IsOpen s := by
  rw [← biUnion_of_singleton s]
  exact isOpen_biUnion fun x hx ↦ isOpen_singleton (hs x hx)

/-- A set containing `M` is closed. -/
theorem isClosed_of_subset {S : Set ℝ} (hS : M ⊆ S) :
    IsClosed (toReal ⁻¹' S : Set (IsolatedOutside M)) := by
  rw [← isOpen_compl_iff]
  exact isOpen_of_forall_notMem fun x hx hxM => hx (hS hxM)

/-- The coordinatewise identity map from a power of `IsolatedOutside M` to the corresponding power
of the real line. -/
def piToReal {ι : Type*} (p : ι → IsolatedOutside M) : ι → ℝ := fun i => toReal (p i)

/-- The coordinatewise identity map is continuous. -/
theorem continuous_piToReal {ι : Type*} : Continuous (piToReal : (ι → IsolatedOutside M) → ι → ℝ) :=
  continuous_pi fun i => continuous_toReal.comp (continuous_apply i)

/-- At a point all of whose coordinates lie in `M`, the neighbourhoods in a power of
`IsolatedOutside M` are the Euclidean ones. -/
theorem nhds_pi_of_forall_mem {ι : Type*} {p : ι → IsolatedOutside M}
    (hp : ∀ i, toReal (p i) ∈ M) : 𝓝 p = comap piToReal (𝓝 (piToReal p)) := by
  rw [nhds_pi, nhds_pi, Filter.pi, Filter.pi, comap_iInf]
  refine iInf_congr fun i => ?_
  rw [nhds_of_mem (hp i), comap_comap, comap_comap]
  rfl

/-- At a point all of whose coordinates lie in `M`, every neighbourhood in a power of
`IsolatedOutside M` contains the trace of a Euclidean open set containing the point. -/
theorem exists_isOpen_of_mem_nhds {ι : Type*} {p : ι → IsolatedOutside M}
    (hp : ∀ i, toReal (p i) ∈ M) {U : Set (ι → IsolatedOutside M)} (hU : U ∈ 𝓝 p) :
    ∃ V : Set (ι → ℝ), IsOpen V ∧ piToReal p ∈ V ∧ piToReal ⁻¹' V ⊆ U := by
  rw [nhds_pi_of_forall_mem hp, mem_comap] at hU
  obtain ⟨t, ht, htU⟩ := hU
  exact ⟨interior t, isOpen_interior, mem_interior_iff_mem_nhds.2 ht,
    (preimage_mono interior_subset).trans htU⟩

/-- The inductive step: if the `n`-th power of `IsolatedOutside M` is Lindelöf, so is the
`(n + 1)`-st. -/
theorem lindelofSpace_succ (hM : MeetsFat M) {n : ℕ}
    (ih : LindelofSpace (Fin n → IsolatedOutside M)) :
    LindelofSpace (Fin (n + 1) → IsolatedOutside M) := by
  classical
  refine ⟨isLindelof_of_countable_subcover fun {J} U hUo hcov => ?_⟩
  let e : (Fin (n + 1) → IsolatedOutside M) → Fin (n + 1) → ℝ := piToReal
  let CC : Set (Fin (n + 1) → ℝ) → Prop :=
    fun S => ∃ r : Set J, r.Countable ∧ e ⁻¹' S ⊆ ⋃ j ∈ r, U j
  have CC_mono : ∀ {S T}, S ⊆ T → CC T → CC S := fun hST ⟨r, hr, hT⟩ =>
    ⟨r, hr, (preimage_mono hST).trans hT⟩
  have CC_sUnion : ∀ 𝒮 : Set (Set (Fin (n + 1) → ℝ)), 𝒮.Countable → (∀ S ∈ 𝒮, CC S) →
      CC (⋃₀ 𝒮) := by
    intro 𝒮 h𝒮 hS
    choose! r hr hrS using hS
    refine ⟨⋃ S ∈ 𝒮, r S, h𝒮.biUnion hr, ?_⟩
    intro p hp
    obtain ⟨S, hS𝒮, hpS⟩ := hp
    obtain ⟨j, hj, hpj⟩ := mem_iUnion₂.1 (hrS S hS𝒮 hpS)
    exact mem_iUnion₂.2 ⟨j, mem_iUnion₂.2 ⟨S, hS𝒮, hj⟩, hpj⟩
  have CC_union : ∀ {S T}, CC S → CC T → CC (S ∪ T) := by
    intro S T hS hT
    rw [← sUnion_pair]
    exact CC_sUnion _ ((countable_singleton _).insert _) (by
      rintro X (rfl | rfl)
      exacts [hS, hT])
  have CC_slice : ∀ (i : Fin (n + 1)) (c : ℝ), CC {p | p i = c} := by
    intro i c
    let g : (Fin n → IsolatedOutside M) → Fin (n + 1) → IsolatedOutside M :=
      fun q => i.insertNth (toReal.symm c) q
    have hg : Continuous g := by fun_prop
    obtain ⟨r, hr, hsub⟩ := (isLindelof_range hg).elim_countable_subcover U hUo
      (fun x _ => hcov (mem_univ x))
    refine ⟨r, hr, fun p hp => hsub ⟨i.removeNth p, ?_⟩⟩
    have hpi : p i = toReal.symm c := hp
    simp only [g]
    rw [← hpi]
    exact Fin.insertNth_self_removeNth i p
  have CC_M : ∀ p : Fin (n + 1) → ℝ, (∀ i, p i ∈ M) → ∃ V, IsOpen V ∧ p ∈ V ∧ CC V := by
    intro p hpM
    let p' : Fin (n + 1) → IsolatedOutside M := fun i => toReal.symm (p i)
    obtain ⟨j, hj⟩ := mem_iUnion.1 (hcov (mem_univ p'))
    obtain ⟨V, hV, hpV, hVU⟩ :=
      exists_isOpen_of_mem_nhds (p := p') hpM ((hUo j).mem_nhds hj)
    exact ⟨V, hV, hpV, {j}, countable_singleton j, fun x hx => mem_iUnion₂.2 ⟨j, rfl, hVU hx⟩⟩
  let W : Set (Fin (n + 1) → ℝ) := ⋃₀ {V | IsOpen V ∧ CC V}
  have hWo : IsOpen W := isOpen_sUnion fun V hV => hV.1
  have hWCC : CC W := by
    obtain ⟨T, hTc, hTS, hTU⟩ := isOpen_sUnion_countable {V | IsOpen V ∧ CC V} fun V hV => hV.1
    simp only [W]
    rw [← hTU]
    exact CC_sUnion T hTc fun S hS => (hTS hS).2
  have hmemW : ∀ {V : Set (Fin (n + 1) → ℝ)} {x}, IsOpen V → CC V → x ∈ V → x ∈ W :=
    fun hV hVCC hx => mem_sUnion_of_mem hx ⟨hV, hVCC⟩
  let F : Set (Fin (n + 1) → ℝ) := Wᶜ
  have hFc : IsClosed F := isClosed_compl_iff.2 hWo
  suffices hF : CC F by
    obtain ⟨r, hr, hsub⟩ := CC_union hWCC hF
    refine ⟨r, hr, fun x _ => hsub ?_⟩
    simp only [F, mem_preimage, union_compl_self, mem_univ]
  by_contra hF
  have hFM : ∀ p ∈ F, ¬ ∀ i, p i ∈ M := fun p hp hpM => by
    obtain ⟨V, hV, hpV, hVCC⟩ := CC_M p hpM
    exact hp (hmemW hV hVCC hpV)
  have hsplit : IsSplitting F := by
    rintro V hV ⟨x, hxV, hxF⟩ p
    by_contra hno
    have hsub : V ∩ F ⊆ ⋃₀ (range fun i : Fin (n + 1) => {q : Fin (n + 1) → ℝ | q i = p i}) := by
      intro q hq
      have : ∃ i, q i = p i := by
        by_contra h
        exact hno ⟨q, hq, fun i hi => h ⟨i, hi⟩⟩
      obtain ⟨i, hi⟩ := this
      exact mem_sUnion_of_mem hi ⟨i, rfl⟩
    have hVF : CC (V ∩ F) := CC_mono hsub (CC_sUnion _ (countable_range _) (by
      rintro S ⟨i, rfl⟩
      exact CC_slice i (p i)))
    have hVCC : CC V := CC_mono (fun y hy => by
      by_cases hyW : y ∈ W
      · exact Or.inr hyW
      · exact Or.inl ⟨hy, hyW⟩) (CC_union hVF hWCC)
    exact hxF (hmemW hV hVCC hxV)
  have hne : F.Nonempty := by
    by_contra h
    rw [not_nonempty_iff_eq_empty] at h
    exact hF ⟨∅, countable_empty, by simp [h]⟩
  obtain ⟨p, hpF, hpM⟩ := hM (n + 1) F hFc (hsplit.isFat hFc hne)
  exact hFM p hpF hpM

/-- **Okunev–Tamano.** If `M` meets every fat closed set, every finite power `Fin n → _` of
`IsolatedOutside M` is Lindelöf. -/
theorem lindelofSpace_fin_pi (hM : MeetsFat M) : ∀ n : ℕ, LindelofSpace (Fin n → IsolatedOutside M)
  | 0 => inferInstance
  | n + 1 => lindelofSpace_succ hM (lindelofSpace_fin_pi hM n)

/-- **Okunev–Tamano.** If `M` meets every fat closed set, every finite power of
`IsolatedOutside M` is Lindelöf. -/
theorem lindelofSpace_pi (hM : MeetsFat M) (ι : Type*) [Finite ι] :
    LindelofSpace (ι → IsolatedOutside M) := by
  obtain ⟨n, ⟨e⟩⟩ := Finite.exists_equiv_fin ι
  have := lindelofSpace_fin_pi hM n
  let h : (Fin n → IsolatedOutside M) ≃ₜ (ι → IsolatedOutside M) :=
    Homeomorph.piCongrLeft (Y := fun _ => IsolatedOutside M) e.symm
  exact ⟨by simpa only [EquivLike.range_eq_univ] using isLindelof_range h.continuous⟩

end IsolatedOutside

end TopologyByExample.FreeBoolean

end
end _Consolidated_005

-- Source: FreeBoolean/Linear.lean
section _Consolidated_006

/-!
# The linear topology on a free Boolean group

Let `X` be a topological space. A partition of `X` into open sets is the same thing as an
equivalence relation `s` on `X` whose classes are open (`FreeBoolean.IsOpenSetoid`); its classes are
then also closed. For such an `s`, the homomorphism `FreeBoolean X →* FreeBoolean (X / s)` induced
by the quotient map has as kernel the subgroup `H_s` of the elements meeting every class of `s` in
an even number of points (`FreeBoolean.mem_partitionSubgroup_iff`). The *linear topology*
`FreeBoolean.linTopology X` is the coarsest topology making all these homomorphisms continuous for
the discrete topologies on their targets; it is a group topology in which every `H_s` is an open
subgroup (`FreeBoolean.isOpen_linTopology_partitionSubgroup`).

* It is a group topology in which `ι` is continuous, hence coarser than the topology of the free
  Boolean topological group (`FreeBoolean.instTopologicalSpace_le_linTopology`).
* If `X` is totally separated (any two points are separated by a clopen set), then the linear
  topology is Hausdorff (`FreeBoolean.t2Space_linTopology`) and `X` is closed in it
  (`FreeBoolean.isClosed_range_ι_linTopology`). Hence the free Boolean topological group of `X` is
  Hausdorff (`FreeBoolean.instT2Space`) and `X` is closed in it (`FreeBoolean.isClosed_range_ι`).
* If `X` is zero-dimensional (it has a base of clopen sets), then `ι` is an embedding for the linear
  topology (`FreeBoolean.isEmbedding_ι_linTopology`), hence also for the free topology
  (`FreeBoolean.isEmbedding_ι`). A zero-dimensional `T₀` space is therefore a closed subspace of
  its free Boolean topological group (`FreeBoolean.isClosedEmbedding_ι`).

The type synonym `LinFreeBoolean X` carries the linear topology, so that it can be used as a
topological group in its own right; the identity `FreeBoolean.toLin : B(X) → LinFreeBoolean X` is
a continuous isomorphism (`FreeBoolean.continuous_toLin`).

The two key facts are elementary. A finite subset `F` of a totally separated space is separated by
some open partition, that is, there is an open partition no class of which contains two points of
`F` (`FreeBoolean.exists_isOpenSetoid_injOn`); the image of an element `g` in `FreeBoolean (X / s)`
then has as support the image of the support of `g`, of the same size (`FreeBoolean.support_map`).
So `g ≠ 1` has a nontrivial image, and an element whose support does not have exactly one point
cannot have the same image as a generator.

## References

* O. Sipacheva, *A non-ℝ-factorizable product of ℝ-factorizable groups*, arXiv:2303.08878, §2
  (the group `B^lin(X)`, called `B_z(X)` by Gartside, Reznichenko and Sipacheva).
* P. M. Gartside, E. A. Reznichenko, O. V. Sipacheva, *Mal'tsev and retral spaces*, Topology Appl.
  80 (1997), 115–129.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample

universe u v

namespace FreeBoolean

variable {X : Type u} {Y : Type v}

/-! ### The image of an element under an induced homomorphism -/

theorem toFinsupp_map_apply [DecidableEq Y] (f : X → Y) (g : FreeBoolean X) (y : Y) :
    toFinsupp (map f g) y = (((support g).filter (f · = y)).card : ZMod 2) := by
  rw [map, lift_eq_prod]
  change Multiplicative.toAdd (∏ x ∈ support g, Multiplicative.ofAdd
    (Finsupp.single (f x) (1 : ZMod 2))) y = _
  rw [toAdd_prod]
  simp only [toAdd_ofAdd]
  rw [Finset.sum_apply']
  simp only [Finsupp.single_apply]
  rw [Finset.sum_boole]

/-- If `f` is injective on the support of `g`, the support of `map f g` is the image of the support
of `g`. -/
theorem support_map [DecidableEq Y] {f : X → Y} {g : FreeBoolean X}
    (hf : Set.InjOn f (support g : Set X)) : support (map f g) = (support g).image f := by
  ext y
  rw [mem_support_iff, toFinsupp_map_apply, Finset.mem_image]
  constructor
  · intro h
    by_contra hne
    push Not at hne
    have : (support g).filter (f · = y) = ∅ :=
      Finset.filter_eq_empty_iff.2 fun x hx => hne x hx
    rw [this] at h
    simp only [Finset.card_empty, Nat.cast_zero, zero_ne_one] at h
  · rintro ⟨x, hx, rfl⟩
    have : (support g).filter (f · = f x) = {x} := by
      ext z
      simp only [Finset.mem_filter, Finset.mem_singleton]
      exact ⟨fun ⟨hz, hzx⟩ => hf hz hx hzx, fun h => by subst h; exact ⟨hx, rfl⟩⟩
    rw [this]
    simp only [Finset.card_singleton, Nat.cast_one]

/-! ### Open partitions -/

/-- An equivalence relation on `X` whose classes are open: an open (hence clopen) partition. -/
def IsOpenSetoid [TopologicalSpace X] (s : Setoid X) : Prop := ∀ x, IsOpen {y | s y x}

/-- The subgroup `H_s` of the elements whose support meets every class of `s` in an even number of
points: the kernel of the homomorphism induced by the quotient map. -/
def partitionSubgroup (s : Setoid X) : Subgroup (FreeBoolean X) :=
  (map (Quotient.mk s)).ker

open scoped Classical in
theorem mem_partitionSubgroup_iff (s : Setoid X) (g : FreeBoolean X) :
    g ∈ partitionSubgroup s ↔ ∀ x, Even ((support g).filter (s · x)).card := by
  rw [partitionSubgroup, MonoidHom.mem_ker]
  constructor
  · intro h x
    have := congrArg (fun k => toFinsupp k (Quotient.mk s x)) h
    simp only [toFinsupp_map_apply, toFinsupp_one, Finsupp.coe_zero, Pi.zero_apply,
      ZMod.natCast_eq_zero_iff_even] at this
    convert this using 3 with y
    exact Quotient.eq.symm
  · intro h
    ext c
    induction c using Quotient.inductionOn with
    | h x =>
      rw [toFinsupp_map_apply, toFinsupp_one, Finsupp.coe_zero, Pi.zero_apply,
        ZMod.natCast_eq_zero_iff_even]
      convert h x using 3 with y
      exact Quotient.eq

/-- The relation "both or neither in `U`" for a set `U`. -/
def setoidOfSet (U : Set X) : Setoid X := Setoid.ker (· ∈ U)

theorem setoidOfSet_rel_iff {U : Set X} {x y : X} : setoidOfSet U y x ↔ (y ∈ U ↔ x ∈ U) := by
  change ((y ∈ U) = (x ∈ U)) ↔ _
  exact ⟨fun h => h ▸ Iff.rfl, propext⟩

theorem setOf_setoidOfSet_of_mem {U : Set X} {x : X} (hx : x ∈ U) :
    {y | setoidOfSet U y x} = U := by
  ext y
  simp only [setoidOfSet_rel_iff, hx, iff_true, ofPred_mem_eq]

variable [TopologicalSpace X]

theorem isOpenSetoid_setoidOfSet {U : Set X} (hU : IsClopen U) : IsOpenSetoid (setoidOfSet U) := by
  intro x
  by_cases hx : x ∈ U
  · rw [setOf_setoidOfSet_of_mem hx]; exact hU.isOpen
  · have : {y | setoidOfSet U y x} = Uᶜ := by
      ext y
      simp only [setoidOfSet_rel_iff, hx, iff_false, mem_ofPred_eq, mem_compl_iff]
    rw [this]; exact hU.compl.isOpen

/-- In a totally separated space, every finite set is separated by an open partition. -/
theorem exists_isOpenSetoid_injOn [TotallySeparatedSpace X] (F : Finset X) :
    ∃ s : Setoid X, IsOpenSetoid s ∧ Set.InjOn (Quotient.mk s) (F : Set X) := by
  classical
  have hsep : ∀ a b : X, ∃ U : Set X, IsClopen U ∧ (a ≠ b → a ∈ U ∧ b ∉ U) := by
    intro a b
    by_cases hab : a = b
    · exact ⟨univ, isClopen_univ, fun h => absurd hab h⟩
    · obtain ⟨U, hU, ha, hb⟩ := exists_isClopen_of_totally_separated hab
      exact ⟨U, hU, fun _ => ⟨ha, hb⟩⟩
  choose U hU hUsep using hsep
  let φ : X → (F → F → Prop) := fun y a b => y ∈ U a b
  refine ⟨Setoid.ker φ, fun x => ?_, fun a ha b hb hab => ?_⟩
  · have : {y | Setoid.ker φ y x} = ⋂ (a : F) (b : F), {y | setoidOfSet (U a b) y x} := by
      ext y
      simp only [mem_ofPred_eq, mem_iInter, setoidOfSet_rel_iff]
      change φ y = φ x ↔ _
      constructor
      · intro h a b
        exact Iff.of_eq (congrFun (congrFun h a) b)
      · intro h
        funext a b
        exact propext (h a b)
    rw [this]
    exact isOpen_iInter_of_finite fun a => isOpen_iInter_of_finite fun b =>
      isOpenSetoid_setoidOfSet (hU a b) x
  · by_contra hne
    have hk : φ a = φ b := Quotient.exact hab
    have h1 := congrFun (congrFun hk ⟨a, ha⟩) ⟨b, hb⟩
    have h2 := hUsep a b hne
    simp only [φ] at h1
    exact h2.2 (h1 ▸ h2.1)

/-! ### The linear topology -/

/-- The linear topology on `FreeBoolean X`: the coarsest topology for which every homomorphism
`FreeBoolean X →* FreeBoolean (X / s)` induced by an open partition `s` of `X` is continuous for
the discrete topology on the target. -/
@[instance_reducible]
def linTopology (X : Type u) [TopologicalSpace X] : TopologicalSpace (FreeBoolean X) :=
  ⨅ (s : Setoid X) (_ : IsOpenSetoid s), TopologicalSpace.induced (map (Quotient.mk s)) ⊥

theorem linTopology_le_induced {s : Setoid X} (hs : IsOpenSetoid s) :
    linTopology X ≤ TopologicalSpace.induced (map (Quotient.mk s)) ⊥ :=
  iInf₂_le s hs

/-- The cosets of the subgroups `H_s` are open in the linear topology. -/
theorem isOpen_linTopology_coset {s : Setoid X} (hs : IsOpenSetoid s) (g : FreeBoolean X) :
    IsOpen[linTopology X] {h | map (Quotient.mk s) h = map (Quotient.mk s) g} :=
  (TopologicalSpace.le_def.1 (linTopology_le_induced hs)) _
    ⟨{map (Quotient.mk s) g}, trivial, rfl⟩

theorem isOpen_linTopology_partitionSubgroup {s : Setoid X} (hs : IsOpenSetoid s) :
    IsOpen[linTopology X] (partitionSubgroup s : Set (FreeBoolean X)) := by
  have := isOpen_linTopology_coset hs 1
  rw [map_one] at this
  exact this

theorem isTopologicalGroup_linTopology :
    @IsTopologicalGroup (FreeBoolean X) (linTopology X) _ := by
  refine isTopologicalGroup_iInf fun s => isTopologicalGroup_iInf fun _ => ?_
  let _ : TopologicalSpace (FreeBoolean (Quotient s)) := ⊥
  have : DiscreteTopology (FreeBoolean (Quotient s)) := ⟨rfl⟩
  exact isTopologicalGroup_induced (map (Quotient.mk s))

theorem continuous_ι_linTopology : Continuous[_, linTopology X] (ι : X → FreeBoolean X) := by
  refine continuous_iInf_rng.2 fun s => continuous_iInf_rng.2 fun hs => ?_
  rw [continuous_induced_rng]
  let _ : TopologicalSpace (FreeBoolean (Quotient s)) := ⊥
  have : DiscreteTopology (FreeBoolean (Quotient s)) := ⟨rfl⟩
  refine continuous_discrete_rng.2 fun k => ?_
  by_cases hk : k ∈ range (ι : Quotient s → FreeBoolean (Quotient s))
  · obtain ⟨c, rfl⟩ := hk
    induction c using Quotient.inductionOn with
    | h x =>
      have : (map (Quotient.mk s) ∘ ι) ⁻¹' {ι (Quotient.mk s x)} = {y | s y x} := by
        ext y
        simp only [mem_preimage, Function.comp_apply, map_ι, mem_singleton_iff, ι_inj,
          mem_ofPred_eq]
        exact Quotient.eq
      rw [this]
      exact hs x
  · have : (map (Quotient.mk s) ∘ ι) ⁻¹' {k} = ∅ := by
      ext y
      simp only [mem_preimage, Function.comp_apply, map_ι, mem_singleton_iff,
        mem_empty_iff_false, iff_false]
      exact fun h => hk ⟨_, h⟩
    rw [this]
    exact isOpen_empty

/-- The free topology is finer than the linear topology. -/
theorem instTopologicalSpace_le_linTopology : instTopologicalSpace ≤ linTopology X :=
  le_of_continuous_ι isTopologicalGroup_linTopology continuous_ι_linTopology

/-- For a nontrivial element `g` of `FreeBoolean X` over a totally separated space there is an
open partition `s` such that `g ∉ H_s`. -/
theorem exists_map_ne_one [TotallySeparatedSpace X] {g : FreeBoolean X} (hg : g ≠ 1) :
    ∃ s : Setoid X, IsOpenSetoid s ∧ map (Quotient.mk s) g ≠ 1 := by
  classical
  obtain ⟨s, hs, hinj⟩ := exists_isOpenSetoid_injOn (support g)
  refine ⟨s, hs, fun h => hg ?_⟩
  have := congrArg support h
  rw [support_map hinj, support_one, Finset.image_eq_empty, support_eq_empty] at this
  exact this

theorem t2Space_linTopology [TotallySeparatedSpace X] :
    @T2Space (FreeBoolean X) (linTopology X) := by
  let _ := linTopology X
  refine ⟨fun g h hgh => ?_⟩
  obtain ⟨s, hs, hne⟩ := exists_map_ne_one (g := g * h) (by
    intro h'
    exact hgh (by rw [← mul_left_cancel_iff (a := g), mul_self, h']))
  refine ⟨_, _, isOpen_linTopology_coset hs g, isOpen_linTopology_coset hs h, rfl, rfl, ?_⟩
  refine Set.disjoint_left.2 fun k hk hk' => hne ?_
  simp only [mem_ofPred_eq] at hk hk'
  rw [map_mul, ← hk, ← hk', mul_self]

theorem isClosed_range_ι_linTopology [TotallySeparatedSpace X] :
    IsClosed[linTopology X] (range (ι : X → FreeBoolean X)) := by
  classical
  let _ := linTopology X
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro g hg
  obtain ⟨s, hs, hinj⟩ := exists_isOpenSetoid_injOn (support g)
  refine ⟨_, ?_, isOpen_linTopology_coset hs g, rfl⟩
  rintro k hk ⟨x, rfl⟩
  apply hg
  rw [range_ι_eq, mem_ofPred_eq]
  have := congrArg support hk
  rw [map_ι, support_ι, support_map hinj] at this
  rw [← Finset.card_image_of_injOn hinj, ← this, Finset.card_singleton]

theorem induced_ι_linTopology [ZeroDimensionalSpace X] :
    TopologicalSpace.induced ι (linTopology X) = ‹TopologicalSpace X› := by
  refine le_antisymm ?_ (continuous_iff_le_induced.1 continuous_ι_linTopology)
  intro U hU
  have hV : ∀ x, ∃ V : Set X, IsClopen V ∧ (x ∈ U → x ∈ V ∧ V ⊆ U) := fun x => by
    by_cases hx : x ∈ U
    · obtain ⟨V, hVc, hxV, hVU⟩ :=
        (isTopologicalBasis_isClopen.mem_nhds_iff).1 (hU.mem_nhds hx)
      exact ⟨V, hVc, fun _ => ⟨hxV, hVU⟩⟩
    · exact ⟨univ, isClopen_univ, fun h => absurd h hx⟩
  choose V hVc hV using hV
  let S : X → Set (FreeBoolean X) := fun x =>
    {h | map (Quotient.mk (setoidOfSet (V x))) h = map (Quotient.mk (setoidOfSet (V x))) (ι x)}
  refine ⟨⋃ x ∈ U, S x, ?_, ?_⟩
  · exact @isOpen_biUnion (FreeBoolean X) X (linTopology X) U S fun x _ =>
      isOpen_linTopology_coset (isOpenSetoid_setoidOfSet (hVc x)) _
  ext y
  simp only [S, mem_preimage, mem_iUnion, mem_ofPred_eq, map_ι, ι_inj]
  constructor
  · rintro ⟨x, hx, hyx⟩
    have : setoidOfSet (V x) y x := Quotient.exact hyx
    exact (hV x hx).2 (setOf_setoidOfSet_of_mem (hV x hx).1 ▸ this)
  · intro hy
    exact ⟨y, hy, rfl⟩

theorem isEmbedding_ι_linTopology [ZeroDimensionalSpace X] :
    @IsEmbedding X (FreeBoolean X) _ (linTopology X) ι :=
  @IsEmbedding.mk X (FreeBoolean X) _ (linTopology X) ι
    (@IsInducing.mk X (FreeBoolean X) _ (linTopology X) ι induced_ι_linTopology.symm) ι_injective

/-! ### Consequences for the free Boolean topological group -/

/-- The free Boolean topological group of a totally separated space is Hausdorff. -/
instance instT2Space [TotallySeparatedSpace X] : T2Space (FreeBoolean X) :=
  @t2Space_antitone _ _ _ instTopologicalSpace_le_linTopology t2Space_linTopology

/-- A totally separated space is closed in its free Boolean topological group. -/
theorem isClosed_range_ι [TotallySeparatedSpace X] :
    IsClosed (range (ι : X → FreeBoolean X)) :=
  isClosed_range_ι_linTopology.mono instTopologicalSpace_le_linTopology

/-- A zero-dimensional space is a subspace of its free Boolean topological group. -/
theorem isEmbedding_ι [ZeroDimensionalSpace X] : IsEmbedding (ι : X → FreeBoolean X) := by
  refine ⟨⟨le_antisymm (continuous_iff_le_induced.1 continuous_ι) ?_⟩, ι_injective⟩
  exact (induced_mono instTopologicalSpace_le_linTopology).trans induced_ι_linTopology.le

/-- A zero-dimensional `T₀` space is a closed subspace of its free Boolean topological group. -/
theorem isClosedEmbedding_ι [ZeroDimensionalSpace X] [T0Space X] :
    IsClosedEmbedding (ι : X → FreeBoolean X) :=
  ⟨isEmbedding_ι, isClosed_range_ι⟩

end FreeBoolean

/-- The free Boolean group on `X` with the linear topology. -/
def LinFreeBoolean (X : Type u) : Type u := FreeBoolean X

namespace LinFreeBoolean

variable {X : Type u} [TopologicalSpace X]

instance : CommGroup (LinFreeBoolean X) := inferInstanceAs (CommGroup (FreeBoolean X))

instance instTopologicalSpace : TopologicalSpace (LinFreeBoolean X) :=
  FreeBoolean.linTopology X

instance : IsTopologicalGroup (LinFreeBoolean X) :=
  FreeBoolean.isTopologicalGroup_linTopology

instance [TotallySeparatedSpace X] : T2Space (LinFreeBoolean X) :=
  FreeBoolean.t2Space_linTopology

end LinFreeBoolean

namespace FreeBoolean

variable {X : Type u} [TopologicalSpace X]

/-- The identity map from the free Boolean topological group to the linear topology, as a group
isomorphism. -/
def toLin : FreeBoolean X ≃* LinFreeBoolean X := MulEquiv.refl _

/-- The generator map into `LinFreeBoolean X`. -/
def ιLin (x : X) : LinFreeBoolean X := toLin (ι x)

theorem continuous_toLin : Continuous (toLin : FreeBoolean X → LinFreeBoolean X) :=
  continuous_id_of_le instTopologicalSpace_le_linTopology

theorem continuous_ιLin : Continuous (ιLin : X → LinFreeBoolean X) :=
  continuous_ι_linTopology

theorem isEmbedding_ιLin [ZeroDimensionalSpace X] : IsEmbedding (ιLin : X → LinFreeBoolean X) :=
  isEmbedding_ι_linTopology

theorem isClosed_range_ιLin [TotallySeparatedSpace X] :
    IsClosed (range (ιLin : X → LinFreeBoolean X)) :=
  isClosed_range_ι_linTopology

end FreeBoolean

end TopologyByExample

end
end _Consolidated_006

-- Source: FreeBoolean/OkunevTamanoPartition.lean
section _Consolidated_007

/-!
# Continuum many disjoint sets meeting every fat closed set

This file proves, in ZFC, that there are pairwise disjoint sets `M r ⊆ ℝ` (`r : ℝ`), each of which
meets every fat closed set (`exists_pairwiseDisjoint_meetsFat`). By
`IsolatedOutside.lindelofSpace_pi`, every finite power of each `IsolatedOutside (M r)` is then
Lindelöf. This is the finite-powers form of Theorem 1.5 of Okunev and Tamano.

The proof is a recursion of length `𝔠`. There are at most `𝔠` tasks `(r, n, F)` with `F ⊆ ℝⁿ`
closed and fat (a closed set is determined by the members of a countable base that miss it). Index
the stages by the well-order `𝔠.ord.ToType`, all of whose initial segments have fewer than `𝔠`
elements, and let every task occur at some stage. At a stage handling `(r, n, F)` fewer than `𝔠`
reals have been used, each earlier stage having used finitely many; as `F` is fat, it has a point
none of whose coordinates has been used, and its coordinates are put into `M r`. Different stages
use disjoint sets of reals, so the sets `M r` are pairwise disjoint.

Okunev and Tamano enumerate instead the countable families of finite-to-one continuous maps from
the Cantor set, which gives Lindelöf countable powers as well; only finite powers are needed here.

We also record that a set meeting every fat closed set is dense (`MeetsFat.dense`), and package the
partition used by Reznichenko (`exists_okunevTamano_partition`): disjoint sets `A` and `B`, each
meeting every fat closed set, whose complement `C = (A ∪ B)ᶜ` is dense and uncountable.

## References

* O. Okunev and K. Tamano, *Lindelöf powers and products of function spaces*, Proc. Amer. Math. Soc.
  124 (1996), 2905–2916 (Theorem 1.5).
* E. Reznichenko, *The product of Lindelöf groups and `ℝ`-factorizability*, arXiv:2303.06369
  (Section 3).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Cardinal TopologicalSpace

namespace TopologyByExample.FreeBoolean

/-- A superset of a set meeting every fat closed set meets every fat closed set. -/
theorem MeetsFat.mono {M M' : Set ℝ} (hM : MeetsFat M) (h : M ⊆ M') : MeetsFat M' :=
  fun n F hF hfat => (hM n F hF hfat).imp fun _ hp => ⟨hp.1, fun i => h (hp.2 i)⟩

/-- A set meeting every fat closed set meets every nondegenerate closed interval. -/
theorem MeetsFat.exists_mem_Icc {M : Set ℝ} (hM : MeetsFat M) {a b : ℝ} (hab : a < b) :
    ∃ x ∈ M, x ∈ Icc a b := by
  have hfat : IsFat {p : Fin 1 → ℝ | p 0 ∈ Icc a b} := by
    intro U hU
    have : ¬ Icc a b ⊆ U := fun h => (mk_le_mk_of_subset h).not_gt (by rwa [mk_Icc_real hab])
    obtain ⟨x, hx, hxU⟩ := not_subset.1 this
    exact ⟨fun _ => x, hx, fun _ => hxU⟩
  have hclosed : IsClosed {p : Fin 1 → ℝ | p 0 ∈ Icc a b} :=
    isClosed_Icc.preimage (continuous_apply 0)
  obtain ⟨p, hp, hpM⟩ := hM 1 _ hclosed hfat
  exact ⟨p 0, hpM 0, hp⟩

/-- A set meeting every fat closed set is dense. -/
theorem MeetsFat.dense {M : Set ℝ} (hM : MeetsFat M) : Dense M := by
  refine Metric.dense_iff.2 fun x r hr => ?_
  obtain ⟨y, hyM, hy⟩ := hM.exists_mem_Icc (by linarith : x - r / 2 < x + r / 2)
  refine ⟨y, ?_, hyM⟩
  rw [Metric.mem_ball, Real.dist_eq, abs_lt]
  constructor <;> linarith [hy.1, hy.2]

/-- There are at most continuum many closed subsets of `ℝⁿ`. -/
theorem mk_isClosed_le (n : ℕ) : #{F : Set (Fin n → ℝ) // IsClosed F} ≤ 𝔠 := by
  let B := countableBasis (Fin n → ℝ)
  let Φ : {F : Set (Fin n → ℝ) // IsClosed F} → Set B := fun F => {b | Disjoint b.val F.val}
  have hΦ : Function.Injective Φ := by
    intro F G h
    have key : ∀ H : {F : Set (Fin n → ℝ) // IsClosed F},
        H.valᶜ = ⋃₀ (Subtype.val '' Φ H) := by
      intro H
      rw [(isBasis_countableBasis _).open_eq_sUnion' H.property.isOpen_compl]
      congr 1
      ext s
      simp only [mem_ofPred_eq, mem_image, Φ, Subtype.exists, exists_and_right, exists_eq_right]
      exact ⟨fun ⟨hs, hsub⟩ => ⟨hs, subset_compl_iff_disjoint_right.1 hsub⟩,
        fun ⟨hs, hd⟩ => ⟨hs, subset_compl_iff_disjoint_right.2 hd⟩⟩
    have := key F
    rw [h, ← key G] at this
    exact Subtype.ext (compl_injective this)
  refine (mk_le_of_injective hΦ).trans ?_
  rw [mk_set, ← two_power_aleph0]
  exact power_le_power_left two_ne_zero (countable_countableBasis _).le_aleph0

/-- **Okunev–Tamano (finite powers).** There are pairwise disjoint sets `M r` of reals (`r : ℝ`),
each meeting every fat closed set. -/
theorem exists_pairwiseDisjoint_meetsFat :
    ∃ M : ℝ → Set ℝ, Pairwise (fun r r' => Disjoint (M r) (M r')) ∧ ∀ r, MeetsFat (M r) := by
  classical
  let Task := ℝ × Σ n : ℕ, {F : Set (Fin n → ℝ) // IsClosed F ∧ IsFat F}
  have hTask : #Task ≤ 𝔠 := by
    simp only [Task, mk_prod, lift_id, mk_real, mk_sigma]
    have h1 : ∀ n : ℕ, #{F : Set (Fin n → ℝ) // IsClosed F ∧ IsFat F} ≤ 𝔠 := fun n =>
      (mk_le_of_injective (f := fun F : {F : Set (Fin n → ℝ) // IsClosed F ∧ IsFat F} =>
        (⟨F.val, F.property.1⟩ : {F : Set (Fin n → ℝ) // IsClosed F}))
        fun a b h => by
          simp only [Subtype.mk.injEq] at h
          exact Subtype.ext h).trans (mk_isClosed_le n)
    have h2 : sum (fun n : ℕ => #{F : Set (Fin n → ℝ) // IsClosed F ∧ IsFat F}) ≤ 𝔠 := by
      refine (sum_le_mk_mul_iSup _).trans ?_
      rw [mk_nat]
      calc ℵ₀ * ⨆ n : ℕ, #{F : Set (Fin n → ℝ) // IsClosed F ∧ IsFat F} ≤ ℵ₀ * 𝔠 :=
            by gcongr; exact ciSup_le' h1
        _ = 𝔠 := aleph0_mul_continuum
    calc 𝔠 * sum (fun n : ℕ => #{F : Set (Fin n → ℝ) // IsClosed F ∧ IsFat F}) ≤ 𝔠 * 𝔠 :=
          by gcongr
      _ = 𝔠 := continuum_mul_self
  let T := (𝔠).ord.ToType
  have hT : #T = 𝔠 := mk_ord_toType _
  have hIio : ∀ t : T, #(Iio t) < 𝔠 := fun t => by
    have := mk_Iio_lt t (by rw [hT, Ordinal.type_toType])
    rwa [hT] at this
  have : Nonempty Task := ⟨(0, ⟨0, ⟨univ, isClosed_univ,
    fun _ _ => ⟨Fin.elim0, trivial, fun i => i.elim0⟩⟩⟩)⟩
  obtain ⟨task, htask⟩ : ∃ task : T → Task, Function.Surjective task := by
    have hle : #Task ≤ #T := hT ▸ hTask
    obtain ⟨emb⟩ := Cardinal.le_def _ _ |>.1 hle
    exact ⟨Function.invFun emb, Function.invFun_surjective emb.injective⟩
  let step : (t : T) → ((s : T) → s < t → Set ℝ) → Set ℝ := fun t rec =>
    if h : #(⋃ (s : T) (hs : s < t), rec s hs) < 𝔠 then
      range (Classical.choose ((task t).2.2.property.2 _ h)) else ∅
  let pt : T → Set ℝ := wellFounded_lt.fix (C := fun _ => Set ℝ) step
  have hpt : ∀ t, pt t = step t (fun s _ => pt s) := fun t => wellFounded_lt.fix_eq step t
  have hfin : ∀ t, (pt t).Finite := by
    intro t
    rw [hpt]
    simp only [step]
    split_ifs
    · exact finite_range _
    · exact finite_empty
  have hused : ∀ t, #(⋃ (s : T) (_ : s < t), pt s) < 𝔠 := by
    intro t
    have heq : (⋃ (s : T) (_ : s < t), pt s) = ⋃ s : Iio t, pt s := by
      ext x
      simp only [mem_iUnion, exists_prop, Subtype.exists, mem_Iio]
    rw [heq]
    refine (mk_iUnion_le _).trans_lt ?_
    have hsup : ⨆ s : Iio t, #(pt s) ≤ ℵ₀ :=
      ciSup_le' fun s => (lt_aleph0_iff_set_finite.2 (hfin s)).le
    exact (by gcongr : #(Iio t) * ⨆ s : Iio t, #(pt s) ≤ #(Iio t) * ℵ₀).trans_lt
      (mul_lt_of_lt aleph0_le_continuum (hIio t) aleph0_lt_continuum)
  have hspec : ∀ t, ∃ p : Fin (task t).2.1 → ℝ, p ∈ (task t).2.2.val ∧
      (∀ i, p i ∉ ⋃ (s : T) (_ : s < t), pt s) ∧ pt t = range p := by
    intro t
    have h := hused t
    rw [hpt]
    simp only [step, h, ↓reduceDIte]
    obtain ⟨h1, h2⟩ := Classical.choose_spec ((task t).2.2.property.2 _ h)
    exact ⟨_, h1, h2, rfl⟩
  have hdisj : ∀ s t, s < t → Disjoint (pt s) (pt t) := by
    intro s t hst
    obtain ⟨p, -, hp, hpt'⟩ := hspec t
    rw [Set.disjoint_left]
    intro x hxs hxt
    rw [hpt'] at hxt
    obtain ⟨i, rfl⟩ := hxt
    exact hp i (mem_iUnion₂.2 ⟨s, hst, hxs⟩)
  have hdisj' : ∀ s t, s ≠ t → Disjoint (pt s) (pt t) := by
    intro s t hst
    rcases lt_or_gt_of_ne hst with h | h
    · exact hdisj s t h
    · exact (hdisj t s h).symm
  refine ⟨fun r => ⋃ (t : T) (_ : (task t).1 = r), pt t, ?_, ?_⟩
  · intro r r' hrr'
    rw [Set.disjoint_left]
    intro x hx hx'
    obtain ⟨t, ht, hxt⟩ := mem_iUnion₂.1 hx
    obtain ⟨t', ht', hxt'⟩ := mem_iUnion₂.1 hx'
    have hne : t ≠ t' := by
      rintro rfl
      exact hrr' (ht.symm.trans ht')
    exact Set.disjoint_left.1 (hdisj' t t' hne) hxt hxt'
  · intro r n F hFc hfat
    obtain ⟨t, ht⟩ := htask (r, ⟨n, ⟨F, hFc, hfat⟩⟩)
    have hsp := hspec t
    revert hsp
    rw [ht]
    rintro ⟨p, hpF, -, hpt'⟩
    refine ⟨p, hpF, fun i => mem_iUnion₂.2 ⟨t, by rw [ht], ?_⟩⟩
    rw [hpt']
    exact mem_range_self i

/-- **The partition used by Reznichenko.** There are disjoint sets `A` and `B` of reals, each
meeting every fat closed set, whose complement `(A ∪ B)ᶜ` is dense and uncountable. -/
theorem exists_okunevTamano_partition :
    ∃ A B : Set ℝ, Disjoint A B ∧ MeetsFat A ∧ MeetsFat B ∧ Dense (A ∪ B)ᶜ ∧
      ¬ ((A ∪ B)ᶜ).Countable := by
  obtain ⟨M, hdisj, hM⟩ := exists_pairwiseDisjoint_meetsFat
  refine ⟨M 0, M 1, hdisj zero_ne_one, hM 0, hM 1, ?_, ?_⟩
  · refine (hM 2).dense.mono fun x hx hx01 => ?_
    rcases hx01 with h | h
    · exact Set.disjoint_left.1 (hdisj (by norm_num : (2 : ℝ) ≠ 0)) hx h
    · exact Set.disjoint_left.1 (hdisj (by norm_num : (2 : ℝ) ≠ 1)) hx h
  · intro hC
    have hpt : ∀ r : ({0, 1}ᶜ : Set ℝ), ∃ x, x ∈ M r := fun r =>
      let ⟨x, hx, _⟩ := (hM r).exists_mem_Icc zero_lt_one
      ⟨x, hx⟩
    choose g hg using hpt
    have hgC : ∀ r, g r ∈ (M 0 ∪ M 1)ᶜ := by
      intro r hr
      have hr' := r.property
      simp only [mem_compl_iff, mem_insert_iff, mem_singleton_iff, not_or] at hr'
      rcases hr with h | h
      · exact Set.disjoint_left.1 (hdisj hr'.1) (hg r) h
      · exact Set.disjoint_left.1 (hdisj hr'.2) (hg r) h
    have hinj : Function.Injective fun r => (⟨g r, hgC r⟩ : ↥((M 0 ∪ M 1)ᶜ)) := by
      intro r r' h
      by_contra hne
      have hne' : (r : ℝ) ≠ r' := fun h' => hne (Subtype.ext h')
      simp only [Subtype.mk.injEq] at h
      exact Set.disjoint_left.1 (hdisj hne') (hg r) (by rw [h]; exact hg r')
    have : ({0, 1}ᶜ : Set ℝ).Countable := by
      have := hC.to_subtype
      exact countable_coe_iff.1 (Function.Injective.countable hinj)
    exact not_countable_univ (by
      simpa using this.union ((countable_singleton 1).insert 0))

end TopologyByExample.FreeBoolean

end
end _Consolidated_007

-- Source: FreeBoolean/RetractCut.lean
section _Consolidated_008

/-!
# Retractions of free Boolean groups onto spaces given by cuts

Let `X` be a space with an injective map `v : X → α` into a linear order and a sequence of *cuts*
`d : ℕ → α` avoiding the values of `v`, such that the sets `{y | v y < d i}` and
`{y | d i < v y}` are open, any two values of `v` are separated by a cut, and the *cells*
`cutCell v d n x = {y | ∀ i < n, (v y < d i ↔ v x < d i)}` form a neighbourhood base at each point
`x ∉ T`, while at a point `x ∈ T` the sets `cutCell v d n x ∩ {y | v y ≤ v x}` do, the left ray
`{y | v y ≤ v x}` being open (`FreeBoolean.IsCutSystem`). The cells form a tree of clopen sets,
and the left rays are closed in the topology they generate, so such a space is
co-non-archimedean in Reznichenko's sense. Examples are the subsets of the line with dense
complement, with some of their left rays made open (see `RetractRays.lean`).

For such a space we construct a continuous retraction `r : B(X) → X` of the free Boolean
topological group onto `X` (`FreeBoolean.exists_retraction_of_isCutSystem`); it is also continuous
for the linear topology `FreeBoolean.linTopology X`
(`FreeBoolean.continuous_cutRetraction_linTopology`).

## The construction

For `g ∈ B(X)` and `A ⊆ X`, `FreeBoolean.parIn A g` is the parity of the number of points of the
support of `g` in `A`. If `g` is odd, a binary search along the cuts picks a point of its support:
start from `X`, and at step `k` keep the part of the current set to the left of `d k` if it meets
the support of `g` in an odd number of points, and the part to the right otherwise
(`FreeBoolean.cutChain`). The current set stays odd, so the search converges to a point of the
support (`FreeBoolean.cutRetraction`); even elements go to a fixed base point.

The first `n` steps only depend on the parities of `g` on the cells of level `n`, which gives
continuity at points of `X ∖ T`. At a point `x = r g ∈ T` one also fixes the parities on the left
ray `cutCell v d n x ∩ {y | v y ≤ v x}` and on the "rings" to the right of `x` (the sets of points
first separated from `x` by the `k`-th cut, `k ≥ n`): then the search for a nearby `g'` either
follows `x` forever or turns left of `x` at some step, so `r g'` is close to `x` and not to its
right.

## References

* P. M. Gartside, E. A. Reznichenko, O. V. Sipacheva, *Mal'tsev and retral spaces*, Topology Appl.
  80 (1997), 115–129, Theorem 7 (version 2).
* O. Sipacheva, *A non-ℝ-factorizable product of ℝ-factorizable groups*, arXiv:2303.08878,
  Lemmas 5–6.

The retraction used here differs from the published one. Gartside, Reznichenko and Sipacheva
send an odd element to the least point of its support that lies in no basic cell meeting the
support in an even number of points; here the point is found by the binary search described
above. The continuity proof uses the same kind of partition as theirs (a clopen neighbourhood
together with the cells disjoint from it). Theorem 7 (version 2) of their paper and Lemmas 5–6 of
Sipacheva's paper were read directly.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample

universe u v w

namespace FreeBoolean

variable {X : Type u}

/-! ### Parity on a set -/

theorem zmodTwo_mul_self (a : Multiplicative (ZMod 2)) : a * a = 1 := by
  change Multiplicative.ofAdd (a.toAdd + a.toAdd) = Multiplicative.ofAdd 0
  generalize a.toAdd = b
  fin_cases b <;> rfl

open scoped Classical in
/-- The parity of the number of points of the support of `g` that lie in `A`, as a homomorphism to
the group of order two. -/
def parIn (A : Set X) : FreeBoolean X →* Multiplicative (ZMod 2) :=
  lift zmodTwo_mul_self fun x => if x ∈ A then Multiplicative.ofAdd 1 else 1

theorem parIn_ι_of_mem {A : Set X} {x : X} (hx : x ∈ A) :
    parIn A (ι x) = Multiplicative.ofAdd 1 := by
  classical
  simp only [parIn, lift_ι, hx, ↓reduceIte]

theorem parIn_ι_of_notMem {A : Set X} {x : X} (hx : x ∉ A) : parIn A (ι x) = 1 := by
  classical
  simp only [parIn, lift_ι, hx, ↓reduceIte]

theorem zmodTwo_ofAdd_one_ne_one : Multiplicative.ofAdd (1 : ZMod 2) ≠ 1 := by decide

/-- If no point of the support of `g` lies in `A`, then `g` is even on `A`. -/
theorem parIn_eq_one_of_forall {A : Set X} {g : FreeBoolean X} (h : ∀ x ∈ support g, x ∉ A) :
    parIn A g = 1 := by
  classical
  rw [parIn, lift_eq_prod]
  exact Finset.prod_eq_one fun x hx => ite_eq_right (h x hx)

theorem exists_mem_of_parIn_ne_one {A : Set X} {g : FreeBoolean X} (h : parIn A g ≠ 1) :
    ∃ x ∈ support g, x ∈ A := by
  by_contra! h'
  exact h (parIn_eq_one_of_forall h')

/-- The parity on `A` is the product of the parities on `A ∩ B` and on `A \ B`. -/
theorem parIn_inter_mul_parIn_diff (A B : Set X) (g : FreeBoolean X) :
    parIn (A ∩ B) g * parIn (A \ B) g = parIn A g := by
  have : parIn (A ∩ B) * parIn (A \ B) = parIn A := by
    refine hom_ext fun x => ?_
    rw [MonoidHom.mul_apply]
    by_cases hA : x ∈ A <;> by_cases hB : x ∈ B
    · rw [parIn_ι_of_mem (show x ∈ A ∩ B from ⟨hA, hB⟩),
        parIn_ι_of_notMem (show x ∉ A \ B from fun h => h.2 hB), parIn_ι_of_mem hA, mul_one]
    · rw [parIn_ι_of_notMem (show x ∉ A ∩ B from fun h => hB h.2),
        parIn_ι_of_mem (show x ∈ A \ B from ⟨hA, hB⟩), parIn_ι_of_mem hA, one_mul]
    · rw [parIn_ι_of_notMem (show x ∉ A ∩ B from fun h => hA h.1),
        parIn_ι_of_notMem (show x ∉ A \ B from fun h => hA h.1), parIn_ι_of_notMem hA, one_mul]
    · rw [parIn_ι_of_notMem (show x ∉ A ∩ B from fun h => hA h.1),
        parIn_ι_of_notMem (show x ∉ A \ B from fun h => hA h.1), parIn_ι_of_notMem hA, one_mul]
  rw [← this, MonoidHom.mul_apply]

theorem parIn_inter_ne_one_of_parIn_diff_eq_one {A B : Set X} {g : FreeBoolean X}
    (hA : parIn A g ≠ 1) (hAB : parIn (A \ B) g = 1) : parIn (A ∩ B) g ≠ 1 := by
  rwa [← parIn_inter_mul_parIn_diff A B, hAB, mul_one] at hA

theorem parIn_diff_ne_one_of_parIn_inter_eq_one {A B : Set X} {g : FreeBoolean X}
    (hA : parIn A g ≠ 1) (hAB : parIn (A ∩ B) g = 1) : parIn (A \ B) g ≠ 1 := by
  rwa [← parIn_inter_mul_parIn_diff A B, hAB, one_mul] at hA

theorem parIn_preimage {Y : Type v} (f : X → Y) (B : Set Y) :
    parIn (f ⁻¹' B) = (parIn B).comp (map f) := by
  refine hom_ext fun x => ?_
  rw [MonoidHom.comp_apply, map_ι]
  by_cases hx : f x ∈ B
  · rw [parIn_ι_of_mem hx, parIn_ι_of_mem (show x ∈ f ⁻¹' B from hx)]
  · rw [parIn_ι_of_notMem hx, parIn_ι_of_notMem (show x ∉ f ⁻¹' B from hx)]

/-- The parity on a set saturated for `f` only depends on the image of `g` under `map f`. -/
theorem parIn_eq_of_map_eq {Y : Type v} {f : X → Y} {E : Set X}
    (hE : ∀ y z, f y = f z → y ∈ E → z ∈ E) {g g' : FreeBoolean X} (h : map f g' = map f g) :
    parIn E g' = parIn E g := by
  have hE' : E = f ⁻¹' (f '' E) := by
    ext y
    exact ⟨fun hy => ⟨y, hy, rfl⟩, fun ⟨z, hz, hzy⟩ => hE z y hzy hz⟩
  rw [hE', parIn_preimage, MonoidHom.comp_apply, MonoidHom.comp_apply, h]

/-- The parity on a set saturated for `F` is constant on the cosets of the partition subgroup of
the fibres of `F`. -/
theorem parIn_eq_of_map_ker_eq {ι' : Type w} {F : X → ι'} {E : Set X}
    (hE : ∀ y z, F y = F z → y ∈ E → z ∈ E) {g g' : FreeBoolean X}
    (h : map (Quotient.mk (Setoid.ker F)) g' = map (Quotient.mk (Setoid.ker F)) g) :
    parIn E g' = parIn E g :=
  parIn_eq_of_map_eq (fun y z hyz => hE y z (Quotient.exact hyz)) h

theorem isOpenSetoid_ker [TopologicalSpace X] {ι' : Type w} {F : X → ι'}
    (hF : IsLocallyConstant F) : IsOpenSetoid (Setoid.ker F) :=
  fun x => hF.isOpen_fiber (F x)

/-! ### Cells -/

variable {α : Type v} [LinearOrder α]

/-- The cell of level `n` of `x`: the points on the same side as `x` of each of the first `n`
cuts. -/
def cutCell (v : X → α) (d : ℕ → α) (n : ℕ) (x : X) : Set X :=
  {y | ∀ i < n, (v y < d i ↔ v x < d i)}

/-- The points to the left of the `k`-th cut. -/
def cutSet (v : X → α) (d : ℕ → α) (k : ℕ) : Set X := {y | v y < d k}

section Cells

variable {v : X → α} {d : ℕ → α}

theorem mem_cutCell_self (n : ℕ) (x : X) : x ∈ cutCell v d n x := fun _ _ => Iff.rfl

theorem mem_cutCell_comm {n : ℕ} {x y : X} : y ∈ cutCell v d n x ↔ x ∈ cutCell v d n y :=
  ⟨fun h i hi => (h i hi).symm, fun h i hi => (h i hi).symm⟩

theorem cutCell_mono {m n : ℕ} (hmn : m ≤ n) (x : X) : cutCell v d n x ⊆ cutCell v d m x :=
  fun _ hy i hi => hy i (lt_of_lt_of_le hi hmn)

theorem cutCell_succ (n : ℕ) (x : X) :
    cutCell v d (n + 1) x = cutCell v d n x ∩ {y | v y < d n ↔ v x < d n} := by
  ext y
  simp only [cutCell, mem_inter_iff, mem_ofPred_eq, Nat.lt_succ_iff_lt_or_eq]
  exact ⟨fun h => ⟨fun i hi => h i (Or.inl hi), h n (Or.inr rfl)⟩,
    fun h i hi => hi.elim (h.1 i) fun hin => hin ▸ h.2⟩

theorem cutCell_succ_of_lt {n : ℕ} {x : X} (hx : v x < d n) :
    cutCell v d (n + 1) x = cutCell v d n x ∩ cutSet v d n := by
  rw [cutCell_succ]
  congr 1
  ext y
  simp only [hx, iff_true, mem_ofPred_eq, cutSet]

theorem cutCell_succ_of_not_lt {n : ℕ} {x : X} (hx : ¬ v x < d n) :
    cutCell v d (n + 1) x = cutCell v d n x \ cutSet v d n := by
  rw [cutCell_succ, sdiff_eq]
  congr 1
  ext y
  simp only [hx, iff_false, not_lt, mem_ofPred_eq, cutSet, mem_compl_iff]

end Cells

/-- A *cut system* on a space `X`: an injective map `v : X → α` into a linear order, cuts
`d : ℕ → α` avoiding its values, with open sides, separating any two values of `v`, whose cells
form a neighbourhood base at the points outside `T` and, together with the open left rays
`{y | v y ≤ v x}`, at the points `x ∈ T`. -/
structure IsCutSystem [TopologicalSpace X] (v : X → α) (d : ℕ → α) (T : Set X) : Prop where
  /-- The map `v` is injective. -/
  injective : Injective v
  /-- The cuts avoid the values of `v`. -/
  ne : ∀ i y, v y ≠ d i
  /-- The left side of each cut is open. -/
  isOpen_lt : ∀ i, IsOpen {y | v y < d i}
  /-- The right side of each cut is open. -/
  isOpen_gt : ∀ i, IsOpen {y | d i < v y}
  /-- Any two values of `v` are separated by a cut. -/
  sep : ∀ y z, v y < v z → ∃ i, v y < d i ∧ d i < v z
  /-- The left rays at the points of `T` are open. -/
  isOpen_le : ∀ x ∈ T, IsOpen {y | v y ≤ v x}
  /-- The cells (intersected with the left ray at the points of `T`) are small. -/
  nhds : ∀ x, ∀ U ∈ 𝓝 x, ∃ n, ∀ y ∈ cutCell v d n x, (x ∈ T → v y ≤ v x) → y ∈ U

namespace IsCutSystem

variable [TopologicalSpace X] {v : X → α} {d : ℕ → α} {T : Set X}

theorem isOpen_cutCell (hc : IsCutSystem v d T) (n : ℕ) (x : X) : IsOpen (cutCell v d n x) := by
  have : cutCell v d n x = ⋂ i ∈ Iio n, {y | v y < d i ↔ v x < d i} := by
    ext y
    simp only [cutCell, mem_ofPred_eq, mem_Iio, mem_iInter]
  rw [this]
  refine (finite_Iio n).isOpen_biInter fun i _ => ?_
  by_cases hx : v x < d i
  · simpa only [hx, iff_true] using hc.isOpen_lt i
  · have : {y | v y < d i ↔ v x < d i} = {y | d i < v y} := by
      ext y
      simp only [hx, iff_false, not_lt, mem_ofPred_eq]
      exact ⟨fun h => lt_of_le_of_ne h (hc.ne i y).symm, le_of_lt⟩
    rw [this]
    exact hc.isOpen_gt i

theorem eventually_notMem_cutCell (hc : IsCutSystem v d T) {x y : X} (hxy : y ≠ x) :
    ∀ᶠ n in atTop, y ∉ cutCell v d n x := by
  have hne : v y ≠ v x := fun h => hxy (hc.injective h)
  obtain ⟨i, hi⟩ : ∃ i, ¬ (v y < d i ↔ v x < d i) := by
    rcases lt_or_gt_of_ne hne with h | h
    · obtain ⟨i, h1, h2⟩ := hc.sep y x h
      exact ⟨i, fun hiff => (lt_asymm h2) (hiff.1 h1)⟩
    · obtain ⟨i, h1, h2⟩ := hc.sep x y h
      exact ⟨i, fun hiff => (lt_asymm h2) (hiff.2 h1)⟩
  exact eventually_atTop.2 ⟨i + 1, fun n hn hy => hi (hy i (by omega))⟩

theorem eq_of_forall_mem_cutCell (hc : IsCutSystem v d T) {x y : X}
    (h : ∀ n, y ∈ cutCell v d n x) : y = x := by
  by_contra hxy
  obtain ⟨n, hn⟩ := (hc.eventually_notMem_cutCell hxy).exists
  exact hn (h n)

end IsCutSystem

/-! ### The binary search -/

section Chain

variable (v : X → α) (d : ℕ → α)

/-- The binary search along the cuts: the `k`-th set of the search for `g`. -/
def cutChain (g : FreeBoolean X) : ℕ → Set X
  | 0 => univ
  | k + 1 =>
    if parIn (cutChain g k ∩ cutSet v d k) g ≠ 1 then cutChain g k ∩ cutSet v d k
    else cutChain g k \ cutSet v d k

variable {v d}

@[simp] theorem cutChain_zero (g : FreeBoolean X) : cutChain v d g 0 = univ := rfl

theorem cutChain_succ_of_ne {g : FreeBoolean X} {k : ℕ}
    (h : parIn (cutChain v d g k ∩ cutSet v d k) g ≠ 1) :
    cutChain v d g (k + 1) = cutChain v d g k ∩ cutSet v d k := by
  rw [cutChain, ite_eq_left h]

theorem cutChain_succ_of_eq {g : FreeBoolean X} {k : ℕ}
    (h : parIn (cutChain v d g k ∩ cutSet v d k) g = 1) :
    cutChain v d g (k + 1) = cutChain v d g k \ cutSet v d k := by
  rw [cutChain, ite_eq_right (not_not.2 h)]

theorem cutChain_succ_subset (g : FreeBoolean X) (k : ℕ) :
    cutChain v d g (k + 1) ⊆ cutChain v d g k := by
  by_cases h : parIn (cutChain v d g k ∩ cutSet v d k) g ≠ 1
  · rw [cutChain_succ_of_ne h]; exact inter_subset_left
  · rw [cutChain_succ_of_eq (not_not.1 h)]; exact sdiff_subset

theorem cutChain_antitone (g : FreeBoolean X) : Antitone (cutChain v d g) :=
  antitone_nat_of_succ_le (cutChain_succ_subset g)

/-- Each set of the search is a union of cells of the same level. -/
theorem cutChain_saturated (g : FreeBoolean X) :
    ∀ k {y z : X}, z ∈ cutCell v d k y → y ∈ cutChain v d g k → z ∈ cutChain v d g k
  | 0, _, _, _, _ => trivial
  | k + 1, y, z, hz, hy => by
    rw [cutCell_succ] at hz
    have hk := cutChain_saturated g k hz.1
    by_cases h : parIn (cutChain v d g k ∩ cutSet v d k) g ≠ 1
    · rw [cutChain_succ_of_ne h] at hy ⊢
      exact ⟨hk hy.1, hz.2.2 hy.2⟩
    · rw [cutChain_succ_of_eq (not_not.1 h)] at hy ⊢
      exact ⟨hk hy.1, fun h' => hy.2 (hz.2.1 h')⟩

/-- Each set of the search lies in a single cell of the same level. -/
theorem mem_cutCell_of_mem_cutChain (g : FreeBoolean X) :
    ∀ k {y z : X}, y ∈ cutChain v d g k → z ∈ cutChain v d g k → z ∈ cutCell v d k y
  | 0, _, _, _, _ => fun _ h => absurd h (Nat.not_lt_zero _)
  | k + 1, y, z, hy, hz => by
    rw [cutCell_succ]
    refine ⟨mem_cutCell_of_mem_cutChain g k (cutChain_succ_subset g k hy)
      (cutChain_succ_subset g k hz), ?_⟩
    by_cases h : parIn (cutChain v d g k ∩ cutSet v d k) g ≠ 1
    · rw [cutChain_succ_of_ne h] at hy hz
      exact iff_of_true hz.2 hy.2
    · rw [cutChain_succ_of_eq (not_not.1 h)] at hy hz
      exact iff_of_false hz.2 hy.2

theorem cutChain_eq_cutCell {g : FreeBoolean X} {k : ℕ} {x : X} (hx : x ∈ cutChain v d g k) :
    cutChain v d g k = cutCell v d k x :=
  Subset.antisymm (fun _ hz => mem_cutCell_of_mem_cutChain g k hx hz)
    fun _ hz => cutChain_saturated g k hz hx

/-- For an odd `g`, every set of the search is odd. -/
theorem parIn_cutChain_ne_one {g : FreeBoolean X} (hg : parIn univ g ≠ 1) :
    ∀ k, parIn (cutChain v d g k) g ≠ 1
  | 0 => hg
  | k + 1 => by
    by_cases h : parIn (cutChain v d g k ∩ cutSet v d k) g ≠ 1
    · rwa [cutChain_succ_of_ne h]
    · rw [cutChain_succ_of_eq (not_not.1 h)]
      exact parIn_diff_ne_one_of_parIn_inter_eq_one (parIn_cutChain_ne_one hg k) (not_not.1 h)

/-- The first `n` steps of the search only depend on the parities of `g` on the sets met in the
first `n` steps. -/
theorem cutChain_congr {g g' : FreeBoolean X} {n : ℕ}
    (h : ∀ k < n, parIn (cutChain v d g k ∩ cutSet v d k) g' =
      parIn (cutChain v d g k ∩ cutSet v d k) g) :
    ∀ k ≤ n, cutChain v d g' k = cutChain v d g k
  | 0, _ => rfl
  | k + 1, hk => by
    have ih := cutChain_congr h k (by omega)
    have hk' := h k (by omega)
    by_cases hp : parIn (cutChain v d g k ∩ cutSet v d k) g ≠ 1
    · rw [cutChain_succ_of_ne hp, cutChain_succ_of_ne (by rwa [ih, hk']), ih]
    · have hp' := not_not.1 hp
      rw [cutChain_succ_of_eq hp', cutChain_succ_of_eq (by rw [ih, hk']; exact hp'), ih]

/-- For an odd `g`, some point of the support lies in every set of the search. -/
theorem exists_mem_cutChain {g : FreeBoolean X} (hg : parIn univ g ≠ 1) :
    ∃ x ∈ support g, ∀ k, x ∈ cutChain v d g k := by
  by_contra! h
  have : ∀ x ∈ support g, ∀ᶠ k in atTop, x ∉ cutChain v d g k := fun x hx => by
    obtain ⟨k, hk⟩ := h x hx
    exact eventually_atTop.2 ⟨k, fun m hm hxm => hk (cutChain_antitone g hm hxm)⟩
  obtain ⟨k, hk⟩ := ((eventually_all_finset _).2 this).exists
  exact parIn_cutChain_ne_one (v := v) (d := d) hg k (parIn_eq_one_of_forall hk)

end Chain

/-! ### The retraction -/

section Retraction

variable (v : X → α) (d : ℕ → α)

/-- The retraction `B(X) → X` given by the cuts: an odd element goes to the point of its support
found by the binary search, an even one to the base point `x₀`. -/
def cutRetraction (x₀ : X) (g : FreeBoolean X) : X :=
  if h : parIn univ g ≠ 1 then (exists_mem_cutChain (v := v) (d := d) h).choose else x₀

variable {v d}

theorem cutRetraction_spec {x₀ : X} {g : FreeBoolean X} (hg : parIn univ g ≠ 1) :
    cutRetraction v d x₀ g ∈ support g ∧ ∀ k, cutRetraction v d x₀ g ∈ cutChain v d g k := by
  rw [cutRetraction, dite_eq_left hg]
  exact (exists_mem_cutChain hg).choose_spec

theorem cutRetraction_of_eq_one {x₀ : X} {g : FreeBoolean X} (hg : parIn univ g = 1) :
    cutRetraction v d x₀ g = x₀ := by
  rw [cutRetraction, dite_eq_right (not_not.2 hg)]

@[simp] theorem cutRetraction_ι (x₀ x : X) : cutRetraction v d x₀ (ι x) = x := by
  have hx : parIn univ (ι x) ≠ 1 := by
    rw [parIn_ι_of_mem (mem_univ x)]; exact zmodTwo_ofAdd_one_ne_one
  have := (cutRetraction_spec (v := v) (d := d) (x₀ := x₀) hx).1
  rwa [support_ι, Finset.mem_singleton] at this

theorem leftInverse_cutRetraction (x₀ : X) : LeftInverse (cutRetraction v d x₀) ι :=
  cutRetraction_ι x₀

end Retraction

/-! ### Continuity -/

section Continuity

variable [TopologicalSpace X] {v : X → α} {d : ℕ → α} {T : Set X}

/-- The signs of a point with respect to the first `n` cuts. -/
def cutSigns (v : X → α) (d : ℕ → α) (n : ℕ) (y : X) : Fin n → Prop := fun i => v y < d i

omit [TopologicalSpace X] in
theorem cutSigns_eq_iff {n : ℕ} {y z : X} : cutSigns v d n y = cutSigns v d n z ↔
    z ∈ cutCell v d n y := by
  simp only [cutSigns, funext_iff, eq_iff_iff, cutCell, mem_ofPred_eq, Fin.forall_iff]
  exact ⟨fun h i hi => (h i hi).symm, fun h i hi => (h i hi).symm⟩

theorem isLocallyConstant_cutSigns (hc : IsCutSystem v d T) (n : ℕ) :
    IsLocallyConstant (cutSigns v d n) := by
  refine (IsLocallyConstant.iff_eventually_eq _).2 fun y => ?_
  filter_upwards [(hc.isOpen_cutCell n y).mem_nhds (mem_cutCell_self n y)] with z hz
  exact (cutSigns_eq_iff.2 hz).symm

omit [TopologicalSpace X] in
/-- Sets met in the first `n` steps of the search are unions of cells of level `n`. -/
theorem cutChain_inter_saturated {g : FreeBoolean X} {k n : ℕ} (hk : k < n) {y z : X}
    (hyz : cutSigns v d n y = cutSigns v d n z)
    (hy : y ∈ cutChain v d g k ∩ cutSet v d k) : z ∈ cutChain v d g k ∩ cutSet v d k := by
  have hz : z ∈ cutCell v d (k + 1) y :=
    cutCell_mono (Nat.succ_le_of_lt hk) y (cutSigns_eq_iff.1 hyz)
  rw [cutCell_succ] at hz
  exact ⟨cutChain_saturated g k hz.1 hy.1, hz.2.2 hy.2⟩

omit [TopologicalSpace X] in
/-- The first `n` steps of the search agree for `g` and for every `g'` with the same parities on
the cells of level `n`. -/
theorem cutChain_eq_of_map_eq {ι' : Type w} {F : X → ι'} {n : ℕ}
    (hF : ∀ y z, F y = F z → cutSigns v d n y = cutSigns v d n z) {g g' : FreeBoolean X}
    (h : map (Quotient.mk (Setoid.ker F)) g' = map (Quotient.mk (Setoid.ker F)) g) :
    ∀ k ≤ n, cutChain v d g' k = cutChain v d g k :=
  cutChain_congr fun _ hk => parIn_eq_of_map_ker_eq
    (fun _ _ hyz hy => cutChain_inter_saturated hk (hF _ _ hyz) hy) h

open Classical in
/-- The ring index of `y` relative to `x`: `none` if `y` is not to the right of `x`, and
otherwise the first cut separating `x` from `y`. -/
def ringIndex (hc : IsCutSystem v d T) (x y : X) : Option ℕ :=
  if h : v x < v y then some (Nat.find (hc.sep x y h)) else none

theorem ringIndex_of_not_lt (hc : IsCutSystem v d T) {x y : X} (h : ¬ v x < v y) :
    ringIndex hc x y = none := by
  rw [ringIndex, dite_eq_right h]

theorem ringIndex_eq_some_iff (hc : IsCutSystem v d T) {x y : X} {k : ℕ} :
    ringIndex hc x y = some k ↔ v x < v y ∧ (v x < d k ∧ d k < v y) ∧
      ∀ j < k, ¬ (v x < d j ∧ d j < v y) := by
  classical
  unfold ringIndex
  by_cases h : v x < v y
  · rw [dite_eq_left h, Option.some_inj, Nat.find_eq_iff]
    exact ⟨fun h' => ⟨h, h'⟩, fun h' => h'.2⟩
  · rw [dite_eq_right h]
    simp only [reduceCtorEq, h, not_and, not_lt, false_and]

/-- The ring of index `k` (for a cut `d k` to the right of `x`) is the right half of the cell of
level `k` of `x`. -/
theorem ringIndex_eq_some_iff_mem (hc : IsCutSystem v d T) {x y : X} {k : ℕ} (hk : v x < d k) :
    ringIndex hc x y = some k ↔ y ∈ cutCell v d k x \ cutSet v d k := by
  rw [ringIndex_eq_some_iff]
  constructor
  · rintro ⟨hxy, ⟨-, hky⟩, hj⟩
    refine ⟨fun j hj' => ?_, fun h => lt_asymm h hky⟩
    by_cases hxj : v x < d j
    · refine iff_of_true ?_ hxj
      rcases lt_or_gt_of_ne (hc.ne j y) with h | h
      · exact h
      · exact absurd ⟨hxj, h⟩ (hj j hj')
    · exact iff_of_false (fun h => hxj (hxy.trans h)) hxj
  · rintro ⟨hy, hky⟩
    have hky' : d k < v y := lt_of_le_of_ne (not_lt.1 hky) (hc.ne k y).symm
    refine ⟨hk.trans hky', ⟨hk, hky'⟩, fun j hj ⟨hxj, hjy⟩ => ?_⟩
    exact lt_asymm hjy ((hy j hj).2 hxj)

/-- Near any point, the ring index relative to a point `x ∈ T` is constant. -/
theorem ringIndex_eventually_eq (hc : IsCutSystem v d T) {x : X} (hxT : x ∈ T) (y : X) :
    ∀ᶠ z in 𝓝 y, ringIndex hc x z = ringIndex hc x y := by
  by_cases hxy : v x < v y
  · obtain ⟨m, hm⟩ : ∃ m, ringIndex hc x y = some m := ⟨_, by rw [ringIndex, dite_eq_left hxy]⟩
    obtain ⟨-, ⟨hxm, hmy⟩, hj⟩ := (ringIndex_eq_some_iff hc).1 hm
    filter_upwards [(hc.isOpen_cutCell (m + 1) y).mem_nhds (mem_cutCell_self _ y)] with z hz
    rw [hm, ringIndex_eq_some_iff]
    have hmz : d m < v z := by
      have h := hz m (Nat.lt_succ_self m)
      refine lt_of_le_of_ne (not_lt.1 fun h' => ?_) (hc.ne m z).symm
      exact lt_asymm hmy (h.1 h')
    refine ⟨hxm.trans hmz, ⟨hxm, hmz⟩, fun j hjm ⟨hxj, hjz⟩ => hj j hjm ⟨hxj, ?_⟩⟩
    have h := hz j (Nat.lt_succ_of_lt hjm)
    refine lt_of_le_of_ne (not_lt.1 fun h' => ?_) (hc.ne j y).symm
    exact lt_asymm hjz (h.2 h')
  · filter_upwards [(hc.isOpen_le x hxT).mem_nhds (not_lt.1 hxy)] with z hz
    rw [ringIndex_of_not_lt hc hxy, ringIndex_of_not_lt hc (not_lt.2 hz)]

/-- **Local continuity of the retraction.** Every neighbourhood of `r g` contains the image under
`r` of the coset of `g` modulo the partition subgroup of some open partition of `X`. -/
theorem exists_isOpenSetoid_cutRetraction_mem (hc : IsCutSystem v d T) (x₀ : X)
    (g : FreeBoolean X) {U : Set X} (hU : U ∈ 𝓝 (cutRetraction v d x₀ g)) :
    ∃ s : Setoid X, IsOpenSetoid s ∧ ∀ g', map (Quotient.mk s) g' = map (Quotient.mk s) g →
      cutRetraction v d x₀ g' ∈ U := by
  by_cases hg : parIn univ g ≠ 1
  swap
  · refine ⟨Setoid.ker fun _ : X => (), isOpenSetoid_ker (IsLocallyConstant.const ()),
      fun g' hg' => ?_⟩
    have h' : parIn univ g' = parIn univ g :=
      parIn_eq_of_map_ker_eq (fun _ _ _ _ => mem_univ _) hg'
    rw [cutRetraction_of_eq_one (not_not.1 hg)] at hU
    rw [cutRetraction_of_eq_one (h'.trans (not_not.1 hg))]
    exact mem_of_mem_nhds hU
  set x := cutRetraction v d x₀ g with hxdef
  have hxc := (cutRetraction_spec (v := v) (d := d) (x₀ := x₀) hg).2
  obtain ⟨n₀, hn₀⟩ := hc.nhds x U hU
  have hev : ∀ᶠ n in atTop, n₀ ≤ n ∧ ∀ y ∈ support g, y ∈ cutCell v d n x → y = x := by
    refine (eventually_ge_atTop n₀).and ((eventually_all_finset _).2 fun y _ => ?_)
    by_cases hyx : y = x
    · exact Eventually.of_forall fun _ _ => hyx
    · exact (hc.eventually_notMem_cutCell hyx).mono fun _ hn hy => absurd hy hn
  obtain ⟨n, hnn₀, hsupp⟩ := hev.exists
  have hnU : ∀ y ∈ cutCell v d n x, (x ∈ T → v y ≤ v x) → y ∈ U :=
    fun y hy => hn₀ y (cutCell_mono hnn₀ x hy)
  have hchain : cutChain v d g n = cutCell v d n x := cutChain_eq_cutCell (hxc n)
  by_cases hxT : x ∈ T
  · let F : X → (Fin n → Prop) × Option ℕ := fun y => (cutSigns v d n y, ringIndex hc x y)
    have hF : IsLocallyConstant F := by
      refine (IsLocallyConstant.iff_eventually_eq _).2 fun y => ?_
      filter_upwards [(IsLocallyConstant.iff_eventually_eq _).1 (isLocallyConstant_cutSigns hc n) y,
        ringIndex_eventually_eq hc hxT y] with z hz1 hz2
      exact Prod.ext hz1 hz2
    refine ⟨Setoid.ker F, isOpenSetoid_ker hF, fun g' hg' => ?_⟩
    have hodd : parIn univ g' ≠ 1 := by
      rwa [parIn_eq_of_map_ker_eq (fun _ _ _ _ => mem_univ _) hg']
    have heq := cutChain_eq_of_map_eq (fun y z h => congrArg Prod.fst h) hg' n le_rfl
    have hring : ∀ k, n ≤ k → v x < d k → parIn (cutCell v d k x \ cutSet v d k) g' = 1 := by
      intro k hk hxk
      rw [parIn_eq_of_map_ker_eq (F := F) (fun y z hyz hy => ?_) hg']
      · refine parIn_eq_one_of_forall fun y hy hyE => ?_
        have hyx := hsupp y hy (cutCell_mono hk x hyE.1)
        rw [hyx] at hyE
        exact hyE.2 hxk
      · rw [← ringIndex_eq_some_iff_mem hc hxk] at hy ⊢
        rw [← hy]
        exact (congrArg Prod.snd hyz).symm
    have key : ∀ k, n ≤ k → cutChain v d g' k = cutCell v d k x ∨
        cutChain v d g' k ⊆ cutCell v d n x ∩ {y | v y < v x} := by
      intro k hk
      induction k, hk using Nat.le_induction with
      | base => exact Or.inl (heq.trans hchain)
      | succ k hk ih =>
        rcases ih with ih | ih
        · have hodd' : parIn (cutCell v d k x) g' ≠ 1 := ih ▸ parIn_cutChain_ne_one hodd k
          rcases lt_or_ge (v x) (d k) with hxk | hxk
          · have h1 := parIn_inter_ne_one_of_parIn_diff_eq_one hodd' (hring k hk hxk)
            left
            rw [cutChain_succ_of_ne (by rwa [ih]), ih, cutCell_succ_of_lt hxk]
          · by_cases h : parIn (cutChain v d g' k ∩ cutSet v d k) g' ≠ 1
            · right
              rw [cutChain_succ_of_ne h, ih]
              exact fun y hy => ⟨cutCell_mono hk x hy.1, lt_of_lt_of_le hy.2 hxk⟩
            · left
              rw [cutChain_succ_of_eq (not_not.1 h), ih, cutCell_succ_of_not_lt (not_lt.2 hxk)]
        · exact Or.inr ((cutChain_succ_subset g' k).trans ih)
    have hz := (cutRetraction_spec (v := v) (d := d) (x₀ := x₀) hodd).2
    by_cases hex : ∃ k, n ≤ k ∧ cutChain v d g' k ⊆ cutCell v d n x ∩ {y | v y < v x}
    · obtain ⟨k, -, hk⟩ := hex
      have h := hk (hz k)
      exact hnU _ h.1 fun _ => le_of_lt h.2
    · push Not at hex
      have hge : ∀ k, n ≤ k → cutRetraction v d x₀ g' ∈ cutCell v d k x := fun k hk =>
        (key k hk).elim (fun h => h ▸ hz k) fun h => absurd h (hex k hk)
      have hall : ∀ k, cutRetraction v d x₀ g' ∈ cutCell v d k x := fun k =>
        (le_total n k).elim (hge k) fun hk => cutCell_mono hk x (hge n le_rfl)
      rw [hc.eq_of_forall_mem_cutCell hall]
      exact mem_of_mem_nhds hU
  · refine ⟨Setoid.ker (cutSigns v d n), isOpenSetoid_ker (isLocallyConstant_cutSigns hc n),
      fun g' hg' => ?_⟩
    have hodd : parIn univ g' ≠ 1 := by
      rwa [parIn_eq_of_map_ker_eq (fun _ _ _ _ => mem_univ _) hg']
    have heq := cutChain_eq_of_map_eq (F := cutSigns v d n) (fun y z h => h) hg' n le_rfl
    have hz := (cutRetraction_spec (v := v) (d := d) (x₀ := x₀) hodd).2 n
    rw [heq, hchain] at hz
    exact hnU _ hz fun h => absurd h hxT

/-- The retraction is continuous for every topology on `FreeBoolean X` in which the cosets of the
partition subgroups of open partitions are open. -/
theorem continuous_cutRetraction_of (hc : IsCutSystem v d T) (x₀ : X)
    {t : TopologicalSpace (FreeBoolean X)}
    (ht : ∀ s : Setoid X, IsOpenSetoid s → ∀ g : FreeBoolean X,
      IsOpen[t] {h | map (Quotient.mk s) h = map (Quotient.mk s) g}) :
    Continuous[t, _] (cutRetraction v d x₀) := by
  rw [continuous_iff_continuousAt]
  intro g U hU
  obtain ⟨s, hs, hsub⟩ := exists_isOpenSetoid_cutRetraction_mem hc x₀ g hU
  exact Filter.mem_map.2 (mem_of_superset (@IsOpen.mem_nhds _ t _ _ (ht s hs g) rfl)
    fun h hh => hsub h hh)

/-- **The retraction is continuous on the free Boolean topological group.** -/
theorem continuous_cutRetraction (hc : IsCutSystem v d T) (x₀ : X) :
    Continuous (cutRetraction v d x₀) :=
  continuous_cutRetraction_of hc x₀ fun _ hs g =>
    TopologicalSpace.le_def.1 instTopologicalSpace_le_linTopology _ (isOpen_linTopology_coset hs g)

/-- The retraction is continuous for the linear topology. -/
theorem continuous_cutRetraction_linTopology (hc : IsCutSystem v d T) (x₀ : X) :
    Continuous[linTopology X, _] (cutRetraction v d x₀) :=
  continuous_cutRetraction_of hc x₀ fun _ hs g => isOpen_linTopology_coset hs g

/-- **A space with a cut system is a retract of its free Boolean topological group.** -/
theorem exists_retraction_of_isCutSystem [Nonempty X] (hc : IsCutSystem v d T) :
    ∃ r : FreeBoolean X → X, Continuous r ∧ LeftInverse r ι :=
  ⟨_, continuous_cutRetraction hc (Classical.arbitrary X),
    leftInverse_cutRetraction (Classical.arbitrary X)⟩

/-- A space with a cut system is a retract of its free Boolean group with the linear topology. -/
theorem exists_retraction_linTopology_of_isCutSystem [Nonempty X] (hc : IsCutSystem v d T) :
    ∃ r : FreeBoolean X → X, Continuous[linTopology X, _] r ∧ LeftInverse r ι :=
  ⟨_, continuous_cutRetraction_linTopology hc (Classical.arbitrary X),
    leftInverse_cutRetraction (Classical.arbitrary X)⟩

end Continuity

end FreeBoolean

end TopologyByExample

end
end _Consolidated_008
