/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch06

/-!
# `Halbeisen.Ch06`

This module consolidates 19 items of the library, each in its own section, in dependency order:

* `Halbeisen.Ch06.S_maximal_antichain_compatible`: Halbeisen 6.S.maximal_antichain_compatible: every point outside a maximal antichain is compatible with it
* `Halbeisen.Ch06.S_well_ordering_equivalence`: Halbeisen 6.S.well_ordering_equivalence: well-orderings as linear orders with minimal elements
* `Halbeisen.Ch06.S_power_set_boolean`: Halbeisen 6.S.power_set_boolean: algebras of sets and power sets are Boolean algebras
* `Halbeisen.Ch06.S_boolean_rules`: Halbeisen 6.S.boolean_rules: further rules of Boolean algebra and of set difference
* `Halbeisen.Ch06.S_boolean_order_facts`: Halbeisen 6.S.boolean_order_facts: the Boolean order
* `Halbeisen.Ch06.S_boolean_order_lattice`: Halbeisen 6.S.boolean_order_lattice: the Boolean operations in terms of the order
* `Halbeisen.Ch06.S_boolean_self_inverse`: Halbeisen 6.S.boolean_self_inverse: every element is its own unique inverse for the symmetric sum
* `Halbeisen.Ch06.S_boolean_ring`: Halbeisen 6.S.boolean_ring: a Boolean algebra is a ring under symmetric difference and meet
* `Halbeisen.Ch06.S_maximal_ring_ideal_is_prime`: Halbeisen 6.S.maximal_ring_ideal_is_prime: maximal ring ideals are prime
* `Halbeisen.Ch06.S_principal_ultrafilter_prime_omega`: Halbeisen 6.S.principal_ultrafilter_prime_omega: principal ultrafilter and prime ideal from a singleton
* `Halbeisen.Ch06.S_principal_ultrafilters_exercise`: Halbeisen 6.S.principal_ultrafilters_exercise: principal ultrafilters and principal prime ideals over ω
* `Halbeisen.Ch06.S_frechet_filter_not_ultra`: Halbeisen 6.S.frechet_filter_not_ultra: the Fréchet filter and ideal over ω
* `Halbeisen.Ch06.I6_4`: Halbeisen 6.4: basic properties of ultrafilters
* `Halbeisen.Ch06.S_prime_ideals_maximal`: Halbeisen 6.S.prime_ideals_maximal: prime ideals and ultrafilters of Boolean algebras are maximal
* `Halbeisen.Ch06.S_compactness_reverse`: Halbeisen 6.S.compactness_reverse: the easy direction of propositional compactness
* `Halbeisen.Ch06.RR026`: Halbeisen, Related Result 26: a fixed-point lemma of Bourbaki
* `Halbeisen.Ch06.RR039`: Halbeisen, Related Result 39: choice for families of n-element sets
* `Halbeisen.Ch06.RR040`: Halbeisen, Related Result 40: local implications among the principles C_n
* `Halbeisen.Ch06.RR046`: Halbeisen, Related Result 46: the Axiom of Determinacy

The items collected here were written by Claude (Anthropic's AI model) and Claude Haiku 5.5 (Anthropic's AI
model) working under the direction of David R. MacIver, who reviews them and is responsible for them. This
file was assembled by `tools/consolidate_textbook.py`, a generator written by Claude (Anthropic's AI model)
working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

section S_maximal_antichain_compatible

/-!
## Halbeisen 6.S.maximal_antichain_compatible: every point outside a maximal antichain is compatible with it

The item is an unnumbered remark in the section on maximal antichains: if a set `A` is a maximal antichain of a
partially ordered set `P`, then every element of `P` outside `A` is compatible with some element of `A`. The
statement takes `P` to be the whole carrier `α` of a `PartialOrder`, `A` a set of elements of `α`, and uses the
glossary's forcing notions: `IsMaximalForcingAntichain` (an antichain in the forcing sense that no strictly larger
antichain contains) and `Compatible` (a common upper bound). No degenerate-case hypothesis is added.

The book's proof is omitted as obvious. The reason it holds is that a point outside `A` which is incompatible with
every member of `A` could be added to `A` to give a strictly larger antichain.

The item has no deferred parts.
-/

namespace Halbeisen

universe u

/-- Halbeisen 6.S.maximal_antichain_compatible. If `A` is a maximal antichain of a partially ordered set,
then each point outside `A` is compatible with some point of `A`. -/
theorem maximal_antichain_compatible {α : Type u} [PartialOrder α] {A : Set α}
    (hA : Halbeisen.IsMaximalForcingAntichain (· ≤ ·) A) :
    ∀ p : α, p ∉ A → ∃ q ∈ A, Halbeisen.Compatible (· ≤ ·) p q := by
  intro p hp
  by_contra hne
  have hno : ∀ q ∈ A, ¬ Halbeisen.Compatible (· ≤ ·) p q := fun q hq h => hne ⟨q, hq, h⟩
  unfold Halbeisen.IsMaximalForcingAntichain at hA
  obtain ⟨hAanti, hmax⟩ := hA
  -- Adding `p` to `A` keeps an antichain, since `p` is incompatible with every member of `A`.
  have hB : Halbeisen.IsForcingAntichain (· ≤ ·) (insert p A) := by
    intro x hx y hy hxy
    rcases hx with rfl | hx <;> rcases hy with rfl | hy
    · exact absurd rfl hxy
    · exact hno y hy
    · intro h
      obtain ⟨r, h1, h2⟩ := h
      exact hno x hx ⟨r, h2, h1⟩
    · exact hAanti x hx y hy hxy
  -- Maximality forces `insert p A = A`, so `p ∈ A`, a contradiction.
  have hpA : insert p A = A := hmax (insert p A) hB (Set.subset_insert p A)
  have hpmem : p ∈ insert p A := Set.mem_insert p A
  rw [hpA] at hpmem
  exact hp hpmem

end Halbeisen

end S_maximal_antichain_compatible

section S_well_ordering_equivalence

/-!
## Halbeisen 6.S.well_ordering_equivalence: well-orderings as linear orders with minimal elements

The item recalls the ordinal-isomorphism definition of a well-ordering from Chapter 3 and gives an
equivalent description for a linearly ordered set: the order is a well-ordering when every non-empty
subset has an element that no member of the subset lies below. The definition of the ordinal form is
not a glossary notion, so it is written out once as a local definition. The item's relation `<` is a
linear ordering in the glossary sense (Mathlib's `IsStrictTotalOrder`), and the minimal-element
condition is the glossary's clause of `IsWellOrdering`.

The item says "if" where its context asks for an equivalence. The literal reading (the minimal-element
condition implies the ordinal form) is stated as `isOrdinalWellOrdering_of_minimal`, and the reverse
implication, which the word "equivalent" supplies, as `minimal_of_isOrdinalWellOrdering`.

The item's proof, which the book leaves to the reader, is formalized here. The forward implication builds the
order type of the relation from its well-foundedness and transports the enumeration of that order to the
ordinal form. The converse takes a minimal element of the image of a set under the isomorphism, using that
the ordinals are well-ordered; it does not use linearity.
-/

namespace Halbeisen

universe u

-- LOCAL DEF

/-- The relation `lt` on `α` is a well-ordering once every non-empty subset has a minimal element. -/
private theorem isWellOrder_of_minimal {α : Type u} (lt : α → α → Prop)
    (hlin : IsStrictTotalOrder α lt)
    (hmin : ∀ C : Set α, C.Nonempty → ∃ m ∈ C, ∀ x ∈ C, ¬ lt x m) :
    IsWellOrder α lt :=
  { wf := WellFounded.wellFounded_iff_has_min.mpr (fun C hC => hmin C hC) }

/-- The order isomorphism from a well-ordering to the ordinal of its order type. -/
private noncomputable def ordinalEquiv {α : Type u} (lt : α → α → Prop) [IsWellOrder α lt] :
    α ≃ (Ordinal.type lt).ToType :=
  ((Ordinal.enum lt).toEquiv.symm.trans Ordinal.ToType.mk.toEquiv)

/-- Halbeisen 6.S.well_ordering_equivalence (local). The ordinal form of a well-ordering, as in
Proposition 3.20: the relation `lt` is isomorphic to membership on some ordinal, through a bijection
from the carrier onto the set of ordinals below it. -/
def IsOrdinalWellOrdering {α : Type u} (lt : α → α → Prop) : Prop :=
  ∃ o : Ordinal.{u}, ∃ f : α ≃ o.ToType, ∀ x y : α, lt x y ↔ f x < f y

/-- Halbeisen 6.S.well_ordering_equivalence. If the linear ordering `lt` of a set has a minimal
element in every non-empty subset, then `lt` is a well-ordering in the ordinal form. -/
theorem isOrdinalWellOrdering_of_minimal {α : Type u} (lt : α → α → Prop)
    (hlin : IsStrictTotalOrder α lt)
    (hmin : ∀ C : Set α, C.Nonempty → ∃ m ∈ C, ∀ x ∈ C, ¬ lt x m) :
    IsOrdinalWellOrdering lt := by
  have := isWellOrder_of_minimal lt hlin hmin
  refine ⟨Ordinal.type lt, ordinalEquiv lt, fun x y => ?_⟩
  simp [ordinalEquiv]
  exact (Ordinal.enum lt).symm.map_rel_iff.symm

/-- Halbeisen 6.S.well_ordering_equivalence (converse). If a linear ordering `lt` of a set is a
well-ordering in the ordinal form, then every non-empty subset has an element that no member of the
subset lies below. -/
theorem minimal_of_isOrdinalWellOrdering {α : Type u} (lt : α → α → Prop)
    (hlin : IsStrictTotalOrder α lt) (h : IsOrdinalWellOrdering lt) :
    ∀ C : Set α, C.Nonempty → ∃ m ∈ C, ∀ x ∈ C, ¬ lt x m := by
  -- Linearity is not needed here: the ordinal form already supplies the order.
  have _ := hlin
  obtain ⟨o, f, hf⟩ := h
  intro C hC
  obtain ⟨a, ⟨m, hm, rfl⟩, ha⟩ := (wellFounded_lt (α := o.ToType)).has_min (f '' C) (hC.image f)
  refine ⟨m, hm, fun x hx hxm => ha (f x) ⟨x, hx, rfl⟩ ?_⟩
  exact (hf x m).mp hxm

end Halbeisen

end S_well_ordering_equivalence

section S_power_set_boolean

/-!
## Halbeisen 6.S.power_set_boolean: algebras of sets and power sets are Boolean algebras

The item says that an algebra of sets, under union, intersection and relative complement, is a Boolean
algebra, and that the power set of any set is one under the same operations. Each claim is stated as the
existence of a `BooleanAlgebra` instance on the carrier (the subtype of the family, or the subtype of the
power set) whose suprema, infima, complements, bottom and top are the given set operations. The book's
Boolean sum and product are the Lean `⊔` and `⊓`, the complement of a member `X` is the relative complement
`S \ X`, and the constants are `∅` and `S`. The complement is relative to the ground set `S`, so the
instance does not coincide with Mathlib's complement on `Set α`, which is taken in the whole type.

No hypothesis is added beyond the book's own notion of algebra of sets, and no convention is changed.
The book omits the proof as obvious. Here it is given in full: the Boolean structure of an algebra of
sets is transported along an injection into the power set of the ground set, where the operations are
already known to form a Boolean algebra; the power set case is the special case where the family is `𝒫 S`.
-/

namespace Halbeisen

open Set

universe u

variable {α : Type u}

/-- Halbeisen 6.S.power_set_boolean. An algebra of sets `F` of subsets of a set `S` is a Boolean algebra,
with union and intersection as its sum and product, the relative complement `S \ X` as the complement of
`X`, and the empty set and `S` as its zero and one. -/
theorem isBooleanAlgebra_of_isAlgebraOfSets {S : Set α} {F : Set (Set α)} (h : IsAlgebraOfSets S F) :
    ∃ _ : BooleanAlgebra F,
      (∀ X Y : F,
        ((X ⊔ Y : F) : Set α) = (X : Set α) ∪ (Y : Set α) ∧
        ((X ⊓ Y : F) : Set α) = (X : Set α) ∩ (Y : Set α) ∧
        ((Xᶜ : F) : Set α) = S \ (X : Set α)) ∧
      ((⊥ : F) : Set α) = ∅ ∧
      ((⊤ : F) : Set α) = S := by
  -- The members of `F` carry the book's operations, computed in `Set α`. Pulling them back along
  -- the injection `X ↦ {x ∈ S | x ∈ X}` into the power set of `S` (a Boolean algebra whose
  -- complement is taken inside `S`) gives every axiom from the one already available there.
  have hempty : (∅ : Set α) ∈ F := by simpa using h.compl_mem h.2.1
  let instMax : Max F := ⟨fun X Y => ⟨X.1 ∪ Y.1, h.union_mem X.2 Y.2⟩⟩
  let instMin : Min F := ⟨fun X Y => ⟨X.1 ∩ Y.1, h.inter_mem X.2 Y.2⟩⟩
  let instCompl : Compl F := ⟨fun X => ⟨S \ X.1, h.compl_mem X.2⟩⟩
  let instSDiff : SDiff F := ⟨fun X Y => X ⊓ Yᶜ⟩
  let instHImp : HImp F := ⟨fun X Y => Y ⊔ Xᶜ⟩
  let instTop : Top F := ⟨⟨S, h.2.1⟩⟩
  let instBot : Bot F := ⟨⟨∅, hempty⟩⟩
  have hmax : ∀ a b : F, (a ⊔ b).1 = a.1 ∪ b.1 := fun _ _ => rfl
  have hmin : ∀ a b : F, (a ⊓ b).1 = a.1 ∩ b.1 := fun _ _ => rfl
  have hcompl : ∀ a : F, (aᶜ).1 = S \ a.1 := fun _ => rfl
  have hsdiff : ∀ a b : F, (a \ b).1 = a.1 ∩ (S \ b.1) := fun _ _ => rfl
  have himp' : ∀ a b : F, (a ⇨ b).1 = b.1 ∪ (S \ a.1) := fun _ _ => rfl
  have htop : (⊤ : F).1 = S := rfl
  have hbot : (⊥ : F).1 = ∅ := rfl
  obtain ⟨f, hf_def⟩ : ∃ f : F → Set S, ∀ X : F, f X = Subtype.val ⁻¹' X.1 :=
    ⟨fun X => Subtype.val ⁻¹' X.1, fun _ => rfl⟩
  let instLE : LE F := ⟨fun X Y => f X ≤ f Y⟩
  let instLT : LT F := ⟨fun X Y => f X < f Y⟩
  have hinj : Function.Injective f := by
    intro X Y hXY
    apply Subtype.ext
    ext x
    by_cases hx : x ∈ S
    · have := Set.ext_iff.mp hXY ⟨x, hx⟩
      rw [hf_def, hf_def] at this
      exact this
    · exact ⟨fun hm => absurd (h.1 _ X.2 hm) hx, fun hm => absurd (h.1 _ Y.2 hm) hx⟩
  have map_sup : ∀ a b : F, f (a ⊔ b) = f a ⊔ f b := by
    intro a b
    simp only [hf_def, hmax]
    exact Set.preimage_union
  have map_inf : ∀ a b : F, f (a ⊓ b) = f a ⊓ f b := by
    intro a b
    simp only [hf_def, hmin]
    exact Set.preimage_inter
  have map_top : f ⊤ = ⊤ := by
    simp only [hf_def, htop]
    exact Subtype.coe_preimage_self S
  have map_bot : f ⊥ = ⊥ := by
    simp only [hf_def, hbot]
    exact Set.preimage_empty
  have map_compl : ∀ a : F, f aᶜ = (f a)ᶜ := by
    intro a
    simp only [hf_def, hcompl]
    ext ⟨x, hx⟩
    simp
  have map_sdiff : ∀ a b : F, f (a \ b) = f a \ f b := by
    intro a b
    simp only [hf_def, hsdiff]
    ext ⟨x, hx⟩
    simp
  have map_himp : ∀ a b : F, f (a ⇨ b) = f a ⇨ f b := by
    intro a b
    simp only [hf_def, himp']
    rw [himp_eq]
    ext ⟨x, hx⟩
    simp
  refine ⟨Function.Injective.booleanAlgebra f hinj (fun {_ _} => Iff.rfl) (fun {_ _} => Iff.rfl)
    map_sup map_inf map_top map_bot map_compl map_sdiff map_himp, fun X Y => ⟨rfl, rfl, rfl⟩, rfl, rfl⟩

/-- Halbeisen 6.S.power_set_boolean. For any set `S`, the power set of `S`, under union, intersection and
relative complement within `S`, with the empty set as zero and `S` as one, is a Boolean algebra. -/
theorem powerset_isBooleanAlgebra (S : Set α) :
    ∃ _ : BooleanAlgebra (Set.powerset S),
      (∀ X Y : Set.powerset S,
        ((X ⊔ Y : Set.powerset S) : Set α) = (X : Set α) ∪ (Y : Set α) ∧
        ((X ⊓ Y : Set.powerset S) : Set α) = (X : Set α) ∩ (Y : Set α) ∧
        ((Xᶜ : Set.powerset S) : Set α) = S \ (X : Set α)) ∧
      ((⊥ : Set.powerset S) : Set α) = ∅ ∧
      ((⊤ : Set.powerset S) : Set α) = S :=
  isBooleanAlgebra_of_isAlgebraOfSets (F := Set.powerset S)
    ⟨fun _ hX => hX, Subset.rfl, fun _ _ _ _ => Set.sdiff_subset⟩

end Halbeisen

end S_power_set_boolean

section S_boolean_rules

/-!
## Halbeisen 6.S.boolean_rules: further rules of Boolean algebra and of set difference

This item lists further consequences of the Boolean algebra laws: idempotence, double complement,
the rules for the constants `0` and `1`, and the two De Morgan laws. Each listed equation is stated
as its own theorem for an arbitrary Boolean algebra, using Mathlib's `BooleanAlgebra` (the book's
`+`, `·`, `-`, `0`, `1` are `⊔`, `⊓`, `ᶜ`, `⊥`, `⊤`). The set-theoretic De Morgan law is stated for
subsets `X, Y` of a set `S`, as in the book. The propositional form of the De Morgan law is stated
for arbitrary propositions, which models the book's arbitrary sentences `φ` and `ψ`.

No degenerate-case hypothesis is added. No claim of this item is deferred.
-/

namespace Halbeisen

open Set

universe u

section BooleanRules

variable {B : Type u} [BooleanAlgebra B]

/-- Halbeisen 6.S.boolean_rules. In a Boolean algebra the sum of an element with itself is the
element itself. -/
theorem boolean_sup_self (u : B) : u ⊔ u = u := by
  exact sup_idem u

/-- Halbeisen 6.S.boolean_rules. In a Boolean algebra the product of an element with itself is the
element itself. -/
theorem boolean_inf_self (u : B) : u ⊓ u = u := by
  exact inf_idem u

/-- Halbeisen 6.S.boolean_rules. In a Boolean algebra the complement of the complement of an element
is the element itself. -/
theorem boolean_compl_compl (u : B) : uᶜᶜ = u := by
  exact compl_compl u

/-- Halbeisen 6.S.boolean_rules. Adding the zero element `0` (Mathlib's `⊥`) to an element leaves it
unchanged. -/
theorem boolean_sup_bot (u : B) : u ⊔ ⊥ = u := by
  exact sup_bot_eq u

/-- Halbeisen 6.S.boolean_rules. Multiplying an element by the zero element `0` (Mathlib's `⊥`)
gives `0`. -/
theorem boolean_inf_bot (u : B) : u ⊓ ⊥ = ⊥ := by
  exact inf_bot_eq u

/-- Halbeisen 6.S.boolean_rules. Adding the unit element `1` (Mathlib's `⊤`) to an element gives `1`. -/
theorem boolean_sup_top (u : B) : u ⊔ ⊤ = ⊤ := by
  exact sup_top_eq u

/-- Halbeisen 6.S.boolean_rules. Multiplying an element by the unit element `1` (Mathlib's `⊤`)
leaves it unchanged. -/
theorem boolean_inf_top (u : B) : u ⊓ ⊤ = u := by
  exact inf_top_eq u

/-- Halbeisen 6.S.boolean_rules, first De Morgan law. The complement of a sum is the product of the
complements. -/
theorem boolean_compl_sup (u v : B) : (u ⊔ v)ᶜ = uᶜ ⊓ vᶜ := by
  exact compl_sup

/-- Halbeisen 6.S.boolean_rules, second De Morgan law. The complement of a product is the sum of the
complements. -/
theorem boolean_compl_inf (u v : B) : (u ⊓ v)ᶜ = uᶜ ⊔ vᶜ := by
  exact compl_inf

end BooleanRules

section SetDifference

variable {α : Type u}

/-- Halbeisen 6.S.boolean_rules, set-theoretic De Morgan law. For subsets `X` and `Y` of `S`, the
complement in `S` of the union is the intersection of the complements in `S`. -/
theorem set_diff_union_eq_inter_diff (S X Y : Set α) (hX : X ⊆ S) (hY : Y ⊆ S) :
    S \ (X ∪ Y) = (S \ X) ∩ (S \ Y) := by
  -- The subset hypotheses are not needed: the identity holds for all sets.
  have _hXused := hX
  have _hYused := hY
  ext x
  simp only [mem_sdiff, mem_union, mem_inter_iff]
  tauto

end SetDifference

section Propositional

/-- Halbeisen 6.S.boolean_rules, propositional De Morgan law. The negation of a disjunction is
equivalent to the conjunction of the negations. The book's sentences `φ` and `ψ` are modelled by
arbitrary Lean propositions. -/
theorem not_or_iff_not_and_not (φ ψ : Prop) : ¬(φ ∨ ψ) ↔ ¬φ ∧ ¬ψ := by
  exact not_or

end Propositional

end Halbeisen

end S_boolean_rules

section S_boolean_order_facts

/-!
## Halbeisen 6.S.boolean_order_facts: the Boolean order

The item asks the reader to check that the order `u ≤ v` of a Boolean algebra, defined by `u - v = 0`, is a
partial ordering, and that it can be read off from the Boolean sum and product: `u ≤ v` holds exactly when
`u + v = v`, and exactly when `u · v = u`. In the Lean rendering the book's order is the glossary relation
`booleanLe` (the Boolean difference `u \ v` is the bottom element), the book's sum and product are Mathlib's `⊔`
and `⊓`, and the statements are about an arbitrary `BooleanAlgebra B`. Each equivalence is its own theorem.

The book's remark that `[φ] ≤ [ψ]` is equivalent to `⊢ φ → ψ` in the Lindenbaum algebra is a deferred meta claim
(class DEFERRED_META): it relates the order to the provability relation of a formal proof system, so it is not
formalized here. No degenerate-case hypothesis is needed, and no notion of the item is dropped. The book leaves
these verifications to the reader, so no proof is given in the book and the statements carry no hypothesis. Each
proof transfers the glossary bridge `booleanLe_iff_le` to Mathlib's order on the Boolean algebra and then applies
Mathlib's lattice lemmas `sup_eq_right` and `inf_eq_left`.
-/

namespace Halbeisen

universe u

/-- Halbeisen 6.S.boolean_order_facts. The Boolean order on a Boolean algebra is a partial ordering. -/
theorem booleanLe_isPartialOrder (B : Type u) [BooleanAlgebra B] : IsPartialOrder B booleanLe := by
  have h : (booleanLe : B → B → Prop) = (· ≤ ·) :=
    funext fun u => funext fun v => propext (booleanLe_iff_le u v)
  rw [h]
  infer_instance

/-- Halbeisen 6.S.boolean_order_facts. In a Boolean algebra, `u ≤ v` holds exactly when the Boolean sum
`u + v` equals `v`. -/
theorem booleanLe_iff_sup_eq_right {B : Type u} [BooleanAlgebra B] (u v : B) :
    booleanLe u v ↔ u ⊔ v = v := by
  rw [booleanLe_iff_le]
  exact sup_eq_right.symm

/-- Halbeisen 6.S.boolean_order_facts. In a Boolean algebra, `u ≤ v` holds exactly when the Boolean product
`u · v` equals `u`. -/
theorem booleanLe_iff_inf_eq_left {B : Type u} [BooleanAlgebra B] (u v : B) :
    booleanLe u v ↔ u ⊓ v = u := by
  rw [booleanLe_iff_le]
  exact inf_eq_left.symm

end Halbeisen

end S_boolean_order_facts

section S_boolean_order_lattice

/-!
## Halbeisen 6.S.boolean_order_lattice: the Boolean operations in terms of the order

Halbeisen 6.S.boolean_order_lattice (unnumbered, in the text after the Lindenbaum algebra). The Boolean
order `booleanLe` of the glossary is used throughout, so that each clause is stated for the book's own
ordering and not for Mathlib's `≤`. The book's `+`, `·`, `-`, `0`, `1` are `⊔`, `⊓`, `ᶜ`, `⊥`, `⊤`.
Each clause below is one theorem: `⊤` dominates every element and `⊥` lies under every element; the join
`u ⊔ v` is a supremum of the pair and the meet `u ⊓ v` an infimum of the pair, both measured by `booleanLe`;
and the complement `uᶜ` is the only element that joins `u` to `⊤` while meeting it in `⊥`, and it is the
smallest element doing the joining. The book's closing remark that every Boolean operation is definable from
the order is stated last, as `boolean_ops_determined_by_order`: two Boolean algebra structures on one type
whose Boolean orders agree are equal, so all the operations and constants are fixed by `booleanLe`.

No deferred part of this item is omitted: the item has none.
-/

namespace Halbeisen

universe u

/-- Halbeisen 6.S.boolean_order_lattice. The constant `⊤` (the book's `1`) is the greatest element of a
Boolean algebra for the Boolean order. -/
theorem boolean_top_greatest {B : Type u} [BooleanAlgebra B] (u : B) : booleanLe u ⊤ :=
  (booleanLe_iff_le u ⊤).2 le_top

/-- Halbeisen 6.S.boolean_order_lattice. The constant `⊥` (the book's `0`) is the least element of a
Boolean algebra for the Boolean order. -/
theorem boolean_bot_least {B : Type u} [BooleanAlgebra B] (u : B) : booleanLe ⊥ u :=
  (booleanLe_iff_le ⊥ u).2 bot_le

/-- Halbeisen 6.S.boolean_order_lattice. For `u, v` in a Boolean algebra, the sum `u ⊔ v` is an upper bound
of `{u, v}` for the Boolean order and lies below every upper bound of `{u, v}`, so it is their least upper
bound. -/
theorem boolean_sup_least_upper_bound {B : Type u} [BooleanAlgebra B] (u v : B) :
    booleanLe u (u ⊔ v) ∧ booleanLe v (u ⊔ v) ∧
      ∀ w : B, booleanLe u w → booleanLe v w → booleanLe (u ⊔ v) w := by
  simp only [booleanLe_iff_le] at *
  exact ⟨le_sup_left, le_sup_right, fun w hu hv => sup_le hu hv⟩

/-- Halbeisen 6.S.boolean_order_lattice. For `u, v` in a Boolean algebra, the product `u ⊓ v` is a lower
bound of `{u, v}` for the Boolean order and lies above every lower bound of `{u, v}`, so it is their
greatest lower bound. -/
theorem boolean_inf_greatest_lower_bound {B : Type u} [BooleanAlgebra B] (u v : B) :
    booleanLe (u ⊓ v) u ∧ booleanLe (u ⊓ v) v ∧
      ∀ w : B, booleanLe w u → booleanLe w v → booleanLe w (u ⊓ v) := by
  simp only [booleanLe_iff_le] at *
  exact ⟨inf_le_left, inf_le_right, fun w hu hv => le_inf hu hv⟩

/-- Halbeisen 6.S.boolean_order_lattice. For `u` in a Boolean algebra, an element `v` satisfies
`u ⊔ v = ⊤` and `u ⊓ v = ⊥` exactly when `v` is the complement `uᶜ`. Hence `uᶜ` is the unique element with
these two properties; in particular it has them. -/
theorem boolean_compl_unique {B : Type u} [BooleanAlgebra B] (u v : B) :
    (u ⊔ v = ⊤ ∧ u ⊓ v = ⊥) ↔ v = uᶜ := by
  constructor
  · rintro ⟨h1, h2⟩
    exact (compl_eq_iff_isCompl.2 (isCompl_iff.2 ⟨disjoint_iff.2 h2, codisjoint_iff.2 h1⟩)).symm
  · rintro rfl
    exact ⟨sup_compl_eq_top, inf_compl_eq_bot⟩

/-- Halbeisen 6.S.boolean_order_lattice. For `u` in a Boolean algebra, the complement `uᶜ` satisfies
`u ⊔ uᶜ = ⊤`, and it is the least element `v` for the Boolean order with `u ⊔ v = ⊤`. -/
theorem boolean_compl_least {B : Type u} [BooleanAlgebra B] (u : B) :
    u ⊔ uᶜ = ⊤ ∧ ∀ v : B, u ⊔ v = ⊤ → booleanLe uᶜ v := by
  refine ⟨sup_compl_eq_top, fun v hv => ?_⟩
  rw [booleanLe_iff_le]
  have h1 : uᶜ ⊓ (u ⊔ v) = uᶜ ⊓ v := by
    rw [inf_sup_left, compl_inf_eq_bot, bot_sup_eq]
  rw [hv, inf_top_eq] at h1
  exact (le_of_eq h1).trans inf_le_right

/-- Two distributive lattice structures on one type are equal when their lattices are. -/
private theorem distrib_ext_aux {B : Type u} (A C : DistribLattice B) (h : A.toLattice = C.toLattice) :
    A = C := by
  cases A
  cases C
  congr 1

/-- Two complement structures on one type agree when they agree pointwise. -/
private theorem compl_ext_aux {B : Type u} (A C : Compl B) (h : ∀ x : B, A.compl x = C.compl x) :
    A = C := by
  cases A
  cases C
  congr 1
  funext x
  exact h x

/-- If `x ⊓ a ≤ O` and `T ≤ x ⊔ b`, where `T` is a top and `O` a bottom, then `a ≤ b`. -/
private theorem compl_le_aux {B : Type u} [DistribLattice B] {T O x a b : B} (hT : ∀ z : B, z ≤ T)
    (hO : ∀ z : B, O ≤ z) (ha : x ⊓ a ≤ O) (hb : T ≤ x ⊔ b) : a ≤ b :=
  calc a ≤ a ⊓ (x ⊔ b) := le_inf le_rfl ((hT a).trans hb)
    _ = (a ⊓ x) ⊔ (a ⊓ b) := inf_sup_left a x b
    _ ≤ b := sup_le (((inf_comm a x).le.trans ha).trans (hO b)) inf_le_right

/-- Halbeisen 6.S.boolean_order_lattice (the closing remark). The Boolean-algebraic operations are defined
from the order: if `b₁` and `b₂` are two Boolean algebra structures on the same type `B` for which the
Boolean orders `booleanLe` agree, then they are equal, so the sum, product, complement, `0` and `1` of
the one are those of the other. -/
theorem boolean_ops_determined_by_order {B : Type u} (b₁ b₂ : BooleanAlgebra B)
    (h : ∀ u v : B, @booleanLe B b₁ u v ↔ @booleanLe B b₂ u v) :
    b₁ = b₂ := by
  have H : ∀ x y : B, (haveI := b₁.toDistribLattice.toLattice; x ≤ y) ↔
      (haveI := b₂.toDistribLattice.toLattice; x ≤ y) := fun x y =>
    (@booleanLe_iff_le B b₁ x y).symm.trans ((h x y).trans (@booleanLe_iff_le B b₂ x y))
  cases b₁
  rename_i dl c s hm t bo i1 i2 l1 l2 sd hh
  cases b₂
  rename_i dl' c' s' hm' t' bo' j1 j2 m1 m2 sd' hh'
  have hL : dl.toLattice = dl'.toLattice := Lattice.ext H
  have hDL : dl = dl' := distrib_ext_aux _ _ hL
  subst hDL
  have hT : t = t' := by
    have e : @Top.top B t = @Top.top B t' := le_antisymm (m1 _) (l1 _)
    exact congrArg (fun z : B => (⟨z⟩ : Top B)) e
  subst hT
  have hO : bo = bo' := by
    have e : @Bot.bot B bo = @Bot.bot B bo' := le_antisymm (l2 _) (m2 _)
    exact congrArg (fun z : B => (⟨z⟩ : Bot B)) e
  subst hO
  have hC : c = c' := compl_ext_aux _ _ fun x => le_antisymm
    (compl_le_aux l1 l2 (i1 x) (j2 x))
    (compl_le_aux l1 l2 (j1 x) (i2 x))
  subst hC
  have hS : s = s' := by
    refine congrArg (fun f : B → B → B => (⟨f⟩ : SDiff B)) (funext fun x => funext fun y => ?_)
    exact (sd x y).trans (sd' x y).symm
  subst hS
  have hM : hm = hm' := by
    refine congrArg (fun f : B → B → B => (⟨f⟩ : HImp B)) (funext fun x => funext fun y => ?_)
    exact (hh x y).trans (hh' x y).symm
  subst hM
  rfl

end Halbeisen

end S_boolean_order_lattice

section S_boolean_self_inverse

/-!
## Halbeisen 6.S.boolean_self_inverse: every element is its own unique inverse for the symmetric sum

The item observes that, in a Boolean algebra, the operation `⊕` (the book's Boolean symmetric sum, which the glossary
renders as Mathlib's `symmDiff`) sends every element `u` to the zero `0` when applied to `u` and `u`. Consequently,
with respect to `⊕`, every element is its own inverse, and this inverse is unique. The first claim is one theorem;
uniqueness is stated as: whenever `u ⊕ v = 0`, the element `v` equals `u`. The two claims are separate theorems.

The zero of the book is the bottom element `⊥` of the Boolean algebra. The item carries no degenerate-case
hypothesis and drops no condition of a glossary notion. The ring structure given by `⊕` and the meet is a
separate item (6.S.boolean_ring) and is not stated here.
-/

namespace Halbeisen

universe u

/-- Halbeisen 6.S.boolean_self_inverse. For every element `u` of a Boolean algebra, the symmetric sum of `u`
with itself is the zero element. -/
theorem boolean_sym_diff_self {B : Type u} [BooleanAlgebra B] (u : B) :
    symmDiff u u = (⊥ : B) :=
  symmDiff_self u

/-- Halbeisen 6.S.boolean_self_inverse. Uniqueness of the inverse: in a Boolean algebra, if the symmetric sum of
`u` and `v` is the zero element, then `v` equals `u`. -/
theorem boolean_sym_diff_eq_self_of_eq_bot {B : Type u} [BooleanAlgebra B] (u v : B)
    (h : symmDiff u v = (⊥ : B)) :
    v = u :=
  (symmDiff_eq_bot.mp h).symm

end Halbeisen

end S_boolean_self_inverse

section S_boolean_ring

/-!
## Halbeisen 6.S.boolean_ring: a Boolean algebra is a ring under symmetric difference and meet

The item is an exercise left to the reader: for a Boolean algebra `B`, the Boolean sum and the Boolean
product make `B` a ring, whose zero and unit are the Boolean constants. The Lean statement takes `B` to be a
`BooleanAlgebra` (glossary 6.D.boolean_algebra), renders the Boolean sum `u ⊕ v` as Mathlib's
`symmDiff u v` (glossary 6.D.boolean_sym_diff), the Boolean product as `⊓`, the zero as `⊥` and the unit as
`⊤`. The ring laws are stated one by one as a conjunction: associativity and commutativity of the sum,
the zero and additive inverses, associativity and the unit of the product, and the two distributive laws.
The book's notion of ring is the usual one, so commutativity of the product is not part of the claim, though
it holds in `B`; the statement records only the ring laws.

No hypothesis is added, and the item's own remark that every element is its own inverse (6.S.boolean_self_inverse)
is not used. The proof takes each ring law from the corresponding standard identity for symmetric difference
and meet in a Boolean algebra: associativity and commutativity of symmetric difference, the identities
involving `⊥` and `⊤`, the self-difference giving the additive inverse, associativity of meet, and the two
distributive laws of meet over symmetric difference.
-/

namespace Halbeisen

universe u

/-- Halbeisen 6.S.boolean_ring. In a Boolean algebra, with Boolean sum given by symmetric difference,
Boolean product given by meet, zero `⊥` and unit `⊤`, the ring laws hold. -/
theorem boolean_algebra_ring_laws {B : Type u} [BooleanAlgebra B] :
    (∀ a b c : B, symmDiff (symmDiff a b) c = symmDiff a (symmDiff b c)) ∧
    (∀ a b : B, symmDiff a b = symmDiff b a) ∧
    (∀ a : B, symmDiff ⊥ a = a ∧ symmDiff a ⊥ = a) ∧
    (∀ a : B, ∃ b : B, symmDiff a b = ⊥) ∧
    (∀ a b c : B, (a ⊓ b) ⊓ c = a ⊓ (b ⊓ c)) ∧
    (∀ a : B, ⊤ ⊓ a = a ∧ a ⊓ ⊤ = a) ∧
    (∀ a b c : B, a ⊓ symmDiff b c = symmDiff (a ⊓ b) (a ⊓ c) ∧
      symmDiff b c ⊓ a = symmDiff (b ⊓ a) (c ⊓ a)) := by
  refine ⟨fun a b c => symmDiff_assoc a b c, fun a b => symmDiff_comm a b,
    fun a => ⟨bot_symmDiff a, symmDiff_bot a⟩,
    fun a => ⟨a, symmDiff_self a⟩, fun a b c => inf_assoc a b c, fun a => ⟨top_inf_eq a, inf_top_eq a⟩,
    fun a b c => ⟨inf_symmDiff_distrib_left a b c, inf_symmDiff_distrib_right b c a⟩⟩

end Halbeisen

end S_boolean_ring

section S_maximal_ring_ideal_is_prime

/-!
## Halbeisen 6.S.maximal_ring_ideal_is_prime: maximal ring ideals are prime

The item notes that, in a commutative ring with an identity, every maximal ideal is prime, and leaves the
verification to the reader. The ring is a Mathlib `CommRing`, which carries the identity; the two ring-ideal
notions are the glossary's `IsMaximalRingIdeal` and `IsPrimeRingIdeal`, each of which includes the book's
requirement that the ideal differ from the whole ring. The proof passes through the glossary's bridge lemmas to
Mathlib's maximal and prime ideals, where the implication is Mathlib's `Ideal.IsMaximal.isPrime`. The item has
no deferred parts and no degenerate-case hypothesis is added.
-/

namespace Halbeisen

universe u

/-- Halbeisen 6.S.maximal_ring_ideal_is_prime. In a commutative ring with identity, every maximal ring
ideal is a prime ring ideal. -/
theorem maximal_ring_ideal_is_prime {R : Type u} [CommRing R] {I : Set R}
    (hI : IsMaximalRingIdeal I) : IsPrimeRingIdeal I := by
  obtain ⟨J, hJ, rfl⟩ := (isMaximalRingIdeal_iff _).1 hI
  exact (isPrimeRingIdeal_iff _).2 ⟨J, hJ.isPrime, rfl⟩

end Halbeisen

end S_maximal_ring_ideal_is_prime

section S_principal_ultrafilter_prime_omega

/-!
## Halbeisen 6.S.principal_ultrafilter_prime_omega: principal ultrafilter and prime ideal from a singleton

The item says that when the set `x` is a singleton `{a}` of natural numbers, the principal filter `F_x` over
`ω` is a principal ultrafilter and the dual ideal `I_{ω∖x}` is a principal prime ideal. The two claims are
stated as two theorems about the glossary objects `principalFilterOver` and `principalIdealOver`, each as a
conjunction of the glossary notions for the kind named. The book's standing hypothesis that `x` is non-empty
holds automatically for a singleton, so it is not added. A principal ultrafilter over `ω` is taken to be an
ultrafilter that is also principal, as the glossary records. No degenerate-case hypothesis is needed.
Nothing in the item is deferred and nothing is cited.
-/

namespace Halbeisen

/-- The principal filter of a singleton `{a}` is a Boolean filter: it is the filter over `ω` of
the supersets of `{a}`, which is a filter over `ω` since `{a}` is non-empty. -/
private theorem isBooleanFilter_principalFilterOver_singleton (a : ℕ) :
    IsBooleanFilter (principalFilterOver ({a} : Set ℕ)) :=
  (isFilterOverOmega_iff_isBooleanFilter _).1
    (isFilterOverOmega_principalFilterOver (Set.singleton_nonempty a))

/-- For a singleton `{a}`, each `u ⊆ ω` either contains `a`, so that `u` is a superset of `{a}`, or
misses `a`, so that its complement is. Hence the principal filter of `{a}` is an ultrafilter. -/
private theorem isBooleanUltrafilter_principalFilterOver_singleton (a : ℕ) :
    IsBooleanUltrafilter (principalFilterOver ({a} : Set ℕ)) := by
  refine ⟨isBooleanFilter_principalFilterOver_singleton a, fun u => ?_⟩
  by_cases h : a ∈ u
  · left
    show ({a} : Set ℕ) ⊆ u
    exact Set.singleton_subset_iff.2 h
  · right
    show ({a} : Set ℕ) ⊆ uᶜ
    exact Set.singleton_subset_iff.2 (Set.mem_compl h)

/-- Halbeisen 6.S.principal_ultrafilter_prime_omega. For a natural number `a`, the principal filter of the
singleton `{a}` is an ultrafilter over `ω` and is principal. -/
theorem principal_filter_singleton_ultrafilter (a : ℕ) :
    IsBooleanUltrafilter (principalFilterOver ({a} : Set ℕ)) ∧
      IsPrincipalBooleanFilter (principalFilterOver ({a} : Set ℕ)) := by
  refine ⟨isBooleanUltrafilter_principalFilterOver_singleton a, ?_⟩
  refine ⟨isBooleanFilter_principalFilterOver_singleton a, {a}, ?_⟩
  ext v
  exact Iff.rfl

/-- Halbeisen 6.S.principal_ultrafilter_prime_omega. For a natural number `a`, the dual ideal of the
singleton `{a}` is a principal ideal over `ω` and is prime. -/
theorem principal_ideal_singleton_prime (a : ℕ) :
    IsPrincipalBooleanIdeal (principalIdealOver ({a} : Set ℕ)) ∧
      IsPrimeBooleanIdeal (principalIdealOver ({a} : Set ℕ)) := by
  refine ⟨isPrincipalBooleanIdeal_principalIdealOver (Set.singleton_nonempty a), ?_⟩
  show IsPrimeBooleanIdeal (dualOf (principalFilterOver ({a} : Set ℕ)))
  refine (isBooleanUltrafilter_dualOf_iff (dualOf (principalFilterOver ({a} : Set ℕ)))).1 ?_
  rw [dualOf_dualOf]
  exact isBooleanUltrafilter_principalFilterOver_singleton a

end Halbeisen

end S_principal_ultrafilter_prime_omega

section S_principal_ultrafilters_exercise

/-!
## Halbeisen 6.S.principal_ultrafilters_exercise: principal ultrafilters and principal prime ideals over ω

The exercise asks the reader to show two things about the principal objects over ω. First, every principal
ultrafilter over ω is the principal filter `F_{a}` of a singleton `{a}` for some natural number `a`. Second,
every principal prime ideal over ω is the ideal `I_{ω∖{a}}` for some `a`. Both are stated about the glossary
notions: ultrafilters and principal filters on the Boolean algebra `Set ℕ`, and prime and principal ideals of
that algebra, with `principalFilterOver {a}` and `principalIdealOver {a}` as the objects `F_{{a}}` and
`I_{ω∖{a}}`. The glossary's `principalFilterOver` and `principalIdealOver` require a non-empty set in general,
but here the set is the singleton `{a}`, so that requirement holds and nothing is added. No degenerate-case
hypothesis is added. Nothing in the item is deferred and nothing is cited.
-/

namespace Halbeisen

/-- Halbeisen 6.S.principal_ultrafilters_exercise. Every principal ultrafilter over ω is the principal
filter of some singleton `{a}` with `a` a natural number. -/
theorem exists_principalFilterOver_singleton_of_principal_ultrafilter (F : Set (Set ℕ))
    (hU : IsBooleanUltrafilter F) (hP : IsPrincipalBooleanFilter F) :
    ∃ a : ℕ, F = principalFilterOver ({a} : Set ℕ) := by
  obtain ⟨-, u, hu⟩ := hP
  -- The generator `u` lies in `F`, and it is not empty, since the empty set is not in `F`.
  have hbot : (⊥ : Set ℕ) ∉ F := hU.1.2.1
  rcases Set.eq_empty_or_nonempty u with h0 | ⟨a, ha⟩
  · exfalso
    apply hbot
    rw [hu, h0]
    exact (le_refl (⊥ : Set ℕ) : (⊥ : Set ℕ) ≤ ⊥)
  -- The complement of `{a}` is not in `F`, since `u ⊆ {a}ᶜ` would exclude `a` from `u`.
  have hac : ({a} : Set ℕ)ᶜ ∉ F := by
    intro h
    rw [hu] at h
    have h' : u ≤ ({a} : Set ℕ)ᶜ := h
    exact h' ha (Set.mem_singleton a)
  -- Hence `{a}` lies in `F` by the ultrafilter property, so `u ⊆ {a}`, and `u = {a}`.
  have hsa : ({a} : Set ℕ) ∈ F := (hU.2 {a}).resolve_right hac
  rw [hu] at hsa
  have hle : u ≤ ({a} : Set ℕ) := hsa
  have hueq : u = ({a} : Set ℕ) := le_antisymm hle (Set.singleton_subset_iff.2 ha)
  refine ⟨a, ?_⟩
  rw [hu, hueq]
  rfl

/-- Halbeisen 6.S.principal_ultrafilters_exercise. Every principal prime ideal over ω is the principal ideal
`I_{ω∖{a}}` of some singleton `{a}` with `a` a natural number. -/
theorem exists_principalIdealOver_singleton_of_principal_prime_ideal (I : Set (Set ℕ))
    (hI : IsPrincipalBooleanIdeal I) (hP : IsPrimeBooleanIdeal I) :
    ∃ a : ℕ, I = principalIdealOver ({a} : Set ℕ) := by
  obtain ⟨hI0, u, hu⟩ := hI
  have htop : (⊤ : Set ℕ) ∉ I := hI0.2.2.1
  -- The generator `u` is not the whole of `ω`, since `ω` is not in `I`.
  have hu_ne : u ≠ ⊤ := by
    rintro rfl
    apply htop
    rw [hu]
    exact (le_top : (⊤ : Set ℕ) ≤ ⊤)
  -- Pick a point `a` outside `u`.
  have hcomp : (uᶜ : Set ℕ).Nonempty := Set.nonempty_compl.2 (by simpa using hu_ne)
  obtain ⟨a, ha⟩ := hcomp
  -- Primality applied to `{a}`: `{a}` cannot lie in `I`, as `a` is not in `u`, so `{a}ᶜ` does.
  rcases hP.2 ({a} : Set ℕ) with h1 | h2
  · exfalso
    rw [hu] at h1
    have h1' : ({a} : Set ℕ) ≤ u := h1
    exact ha (Set.singleton_subset_iff.1 h1')
  have hsub : ({a} : Set ℕ)ᶜ ≤ u := by
    rw [hu] at h2
    exact h2
  -- Conversely `u ⊆ {a}ᶜ`, since `a` is not in `u`; so `u = {a}ᶜ`.
  have hle2 : u ≤ ({a} : Set ℕ)ᶜ := by
    intro x hx hxa
    have hxa' : x = a := Set.mem_singleton_iff.1 hxa
    rw [hxa'] at hx
    exact ha hx
  have hueq : u = ({a} : Set ℕ)ᶜ := le_antisymm hle2 hsub
  refine ⟨a, ?_⟩
  have key : principalIdealOver ({a} : Set ℕ) = {v | v ≤ ({a} : Set ℕ)ᶜ} := by
    ext v
    rw [principalIdealOver, mem_dualOf]
    exact Set.subset_compl_comm
  rw [key, hu, hueq]

end Halbeisen

end S_principal_ultrafilters_exercise

section S_frechet_filter_not_ultra

/-!
## Halbeisen 6.S.frechet_filter_not_ultra: the Fréchet filter and ideal over ω

The item says that the Fréchet filter on the subsets of ω is a non-principal filter but is not an ultrafilter,
and that the Fréchet ideal is not prime but is non-principal. The glossary objects `frechetFilter` and
`frechetIdeal` are used, and the non-principal notions are the glossary's `IsPrincipalBooleanFilter` and
`IsPrincipalBooleanIdeal`, each read with the glossary's filter or ideal predicate. The book gives an explicit
witness for the failure of ultrafilter-hood: the set of even numbers and its complement are both missing from the
Fréchet filter. This witness is the local definition `evenNumbers`, and the two membership facts are stated about
it. The ultrafilter claim is then stated as a separate theorem. The book's standing non-emptiness conditions and
its other degenerate-case conditions do not arise, since the objects are fixed. No hypothesis is added and nothing
is cited.

Nothing in the item is deferred.
-/

namespace Halbeisen

-- LOCAL DEF
/-- Halbeisen 6.S.frechet_filter_not_ultra (local). The set of all doubles of natural numbers, used as the
explicit witness in the book's argument that the Fréchet filter is not an ultrafilter. -/
def evenNumbers : Set ℕ := Set.range (fun n : ℕ => 2 * n)

/-- A set of natural numbers lies in the Fréchet filter exactly when its complement is finite. -/
private lemma mem_frechetFilter_iff (x : Set ℕ) : x ∈ frechetFilter ↔ xᶜ.Finite := by
  rw [frechetFilter, mem_dualOf]
  exact Iff.rfl

/-- The set of doubles is infinite, since doubling is injective on ℕ. -/
private lemma evenNumbers_infinite : evenNumbers.Infinite := by
  unfold evenNumbers
  exact Set.infinite_range_of_injective (fun a b (h : 2 * a = 2 * b) => by omega)

/-- The complement of the set of doubles contains all odd numbers, so it is infinite. -/
private lemma compl_evenNumbers_infinite : evenNumbersᶜ.Infinite :=
  Set.Infinite.mono (s := Set.range (fun n : ℕ => 2 * n + 1))
    (fun x hx => by
      obtain ⟨n, rfl⟩ := hx
      rintro ⟨m, hm⟩
      have hm' : 2 * m = 2 * n + 1 := hm
      omega)
    (Set.infinite_range_of_injective (fun a b (h : 2 * a + 1 = 2 * b + 1) => by omega))

/-- Halbeisen 6.S.frechet_filter_not_ultra. The Fréchet filter on the subsets of ω is a filter that is not
principal. -/
theorem frechetFilter_nonprincipal :
    IsBooleanFilter frechetFilter ∧ ¬ IsPrincipalBooleanFilter frechetFilter := by
  refine ⟨(isFilterOverOmega_iff_isBooleanFilter _).1 isFilterOverOmega_frechetFilter, ?_⟩
  rintro ⟨_, u, hu⟩
  have huF : u ∈ frechetFilter := by
    rw [hu]
    exact le_refl u
  rw [mem_frechetFilter_iff] at huF
  obtain ⟨n, hn⟩ : u.Nonempty := by
    by_contra h
    rw [Set.not_nonempty_iff_eq_empty] at h
    rw [h, Set.compl_empty] at huF
    exact Set.infinite_univ huF
  have hv : u \ {n} ∈ frechetFilter := by
    rw [mem_frechetFilter_iff]
    have hc : (u \ {n})ᶜ = uᶜ ∪ {n} := by
      ext x
      simp only [Set.mem_compl_iff, Set.mem_sdiff, Set.mem_union, Set.mem_singleton_iff]
      tauto
    rw [hc]
    exact huF.union (Set.finite_singleton n)
  rw [hu] at hv
  have hsub : u ≤ u \ {n} := hv
  have hnv : n ∈ u \ {n} := hsub hn
  exact hnv.2 (Set.mem_singleton n)

/-- Halbeisen 6.S.frechet_filter_not_ultra. The set of doubles does not belong to the Fréchet filter. -/
theorem evenNumbers_not_mem_frechetFilter : evenNumbers ∉ frechetFilter := by
  rw [mem_frechetFilter_iff]
  exact compl_evenNumbers_infinite

/-- Halbeisen 6.S.frechet_filter_not_ultra. The complement of the set of doubles does not belong to the
Fréchet filter. -/
theorem compl_evenNumbers_not_mem_frechetFilter : evenNumbersᶜ ∉ frechetFilter := by
  rw [mem_frechetFilter_iff, compl_compl]
  exact evenNumbers_infinite

/-- Halbeisen 6.S.frechet_filter_not_ultra. The Fréchet filter on the subsets of ω is not an ultrafilter. -/
theorem frechetFilter_not_ultrafilter : ¬ IsBooleanUltrafilter frechetFilter := by
  rintro ⟨_, hmax⟩
  rcases hmax evenNumbers with h | h
  · exact evenNumbers_not_mem_frechetFilter h
  · exact compl_evenNumbers_not_mem_frechetFilter h

/-- Halbeisen 6.S.frechet_filter_not_ultra. The Fréchet ideal on the subsets of ω is an ideal that is not
prime. -/
theorem frechetIdeal_not_prime : ¬ IsPrimeBooleanIdeal frechetIdeal := by
  rintro ⟨_, hp⟩
  rcases hp evenNumbers with h | h
  · have h' : evenNumbers.Finite := h
    exact evenNumbers_infinite h'
  · have h' : evenNumbersᶜ.Finite := h
    exact compl_evenNumbers_infinite h'

/-- Halbeisen 6.S.frechet_filter_not_ultra. The Fréchet ideal on the subsets of ω is an ideal that is not
principal. -/
theorem frechetIdeal_nonprincipal :
    IsBooleanIdeal frechetIdeal ∧ ¬ IsPrincipalBooleanIdeal frechetIdeal := by
  refine ⟨(isIdealOverOmega_iff_isBooleanIdeal _).1 isIdealOverOmega_frechetIdeal, ?_⟩
  rintro ⟨_, u, hu⟩
  have huI : u ∈ frechetIdeal := by
    rw [hu]
    exact le_refl u
  have huF : u.Finite := huI
  have hall : ∀ n : ℕ, n ∈ u := by
    intro n
    have h1 : ({n} : Set ℕ) ∈ frechetIdeal := Set.finite_singleton n
    rw [hu] at h1
    have h2 : ({n} : Set ℕ) ≤ u := h1
    exact h2 (Set.mem_singleton n)
  have huniv : u = Set.univ := Set.eq_univ_of_forall hall
  rw [huniv] at huF
  exact Set.infinite_univ huF

end Halbeisen

end S_frechet_filter_not_ultra

section I6_4

/-!
## Halbeisen 6.4: basic properties of ultrafilters

Three facts about an ultrafilter over a set `S`, in the Boolean sense of the glossary (an ultrafilter over `S` is
a Boolean ultrafilter on the algebra of all subsets of `S`; the type `S` stands for the set). Part (a) says that a
finite cover of a set in the ultrafilter by pairwise almost disjoint pieces (pairwise intersections outside the
ultrafilter) has exactly one piece in the ultrafilter. Part (b) says that a member of the ultrafilter with at
least two elements has a proper subset that is also a member. Part (c) says that an ultrafilter containing a
finite set is principal.

The book states the family in (a) as a finite set `{x_0, …, x_{n-1}}` of subsets of `S` with distinct indices.
The statement uses an indexed family `Fin n → Set S` with distinctness of indices, as the book's pairwise
condition on `i, j ∈ n` reads. The union in (a) is the indexed union. In (b) the cardinality `|x|` is
`Cardinal.mk` of the subtype of `x`.

The proofs all rest on two features of an ultrafilter: it is closed under finite intersections and upward
closed, and for every pair `u, v` with `u ∪ v` in it, one of `u`, `v` is in it. A private lemma extends the
second feature to finite unions by induction over finite index sets, and each part then follows from it by
elementary set manipulation.

Choice of statement: none beyond the glossary notions. No degenerate-case hypothesis is added, since the book's
statements have no degenerate case once the ultrafilter is a proper Boolean filter.
-/

universe u

namespace Halbeisen

/-- Helper: if the union over a finite index set of the members of a family of sets lies in an ultrafilter,
then some member of the family lies in it. -/
private theorem ultrafilter_exists_mem_of_biUnion_mem {S : Type u} {U : Set (Set S)}
    (hU : IsBooleanUltrafilter U) {ι : Type*} (s : Finset ι) (x : ι → Set S) :
    (⋃ i ∈ s, x i) ∈ U → ∃ i ∈ s, x i ∈ U := by
  classical
  obtain ⟨hF, hprime⟩ := (isBooleanUltrafilter_iff_mem_or_mem U).1 hU
  obtain ⟨-, hbot, -, -, -⟩ := hF
  induction s using Finset.induction_on with
  | empty =>
    intro h
    exfalso
    apply hbot
    have h0 : (⋃ i ∈ (∅ : Finset ι), x i) = ⊥ := by simp
    rwa [h0] at h
  | @insert a s _ ih =>
    intro h
    rw [Finset.set_biUnion_insert] at h
    rcases hprime (x a) (⋃ i ∈ s, x i) h with h1 | h2
    · exact ⟨a, Finset.mem_insert_self a s, h1⟩
    · obtain ⟨i, hi, hi'⟩ := ih h2
      exact ⟨i, Finset.mem_insert_of_mem hi, hi'⟩

/-- Halbeisen 6.4 (a). If the pieces `x i` of a finite indexed family of subsets of `S` have union in the
ultrafilter `U` and any two distinct pieces intersect outside `U`, then exactly one piece lies in `U`. -/
theorem ultrafilter_exists_unique_of_union_mem {S : Type u} {U : Set (Set S)} (hU : IsBooleanUltrafilter U)
    {n : ℕ} (x : Fin n → Set S) (hunion : (⋃ i, x i) ∈ U)
    (hdisj : ∀ i j : Fin n, i ≠ j → (x i ∩ x j) ∉ U) :
    ∃! k : Fin n, x k ∈ U := by
  obtain ⟨hF, -⟩ := (isBooleanUltrafilter_iff_mem_or_mem U).1 hU
  obtain ⟨-, -, -, hmeet, -⟩ := hF
  obtain ⟨k, -, hk⟩ := ultrafilter_exists_mem_of_biUnion_mem hU Finset.univ x
    (by simpa using hunion)
  refine ⟨k, hk, fun y hy => ?_⟩
  by_contra hne
  exact hdisj y k hne (hmeet _ hy _ hk)

/-- Halbeisen 6.4 (b). If `x` is a member of the ultrafilter `U` with at least two elements, then some proper
subset `y` of `x` is also a member of `U`. -/
theorem ultrafilter_exists_proper_subset_mem {S : Type u} {U : Set (Set S)} (hU : IsBooleanUltrafilter U)
    {x : Set S} (hx : x ∈ U) (hcard : (2 : Cardinal.{u}) ≤ Cardinal.mk ↥x) :
    ∃ y : Set S, y ⊂ x ∧ y ∈ U := by
  obtain ⟨hF, -⟩ := (isBooleanUltrafilter_iff_mem_or_mem U).1 hU
  obtain ⟨-, -, -, hmeet, -⟩ := hF
  have hnt : Nontrivial ↥x := Cardinal.one_lt_iff_nontrivial.1 (lt_of_lt_of_le (by norm_num) hcard)
  obtain ⟨⟨a, ha⟩, ⟨b, hb⟩, hab⟩ := exists_pair_ne ↥x
  have hab' : a ≠ b := fun h => hab (Subtype.ext h)
  rcases hU.2 {a} with h1 | h1
  · refine ⟨{a}, ⟨Set.singleton_subset_iff.2 ha, fun h => hab' ?_⟩, h1⟩
    exact (Set.mem_singleton_iff.1 (h hb)).symm
  · refine ⟨x ∩ {a}ᶜ, ⟨Set.inter_subset_left, fun h => ?_⟩, hmeet x hx _ h1⟩
    exact (h ha).2 (Set.mem_singleton a)

/-- Halbeisen 6.4 (c). Whenever the ultrafilter `U` has a finite member, `U` is generated by a single element. -/
theorem ultrafilter_principal_of_finite_mem {S : Type u} {U : Set (Set S)} (hU : IsBooleanUltrafilter U)
    (hfin : ∃ x ∈ U, x.Finite) :
    IsPrincipalBooleanFilter U := by
  obtain ⟨x, hxU, hfinx⟩ := hfin
  have hcover : x = ⋃ a ∈ hfinx.toFinset, ({a} : Set S) := by
    ext a
    simp
  rw [hcover] at hxU
  obtain ⟨a, -, ha⟩ := ultrafilter_exists_mem_of_biUnion_mem hU hfinx.toFinset (fun a => ({a} : Set S)) hxU
  have hF : IsBooleanFilter U := hU.1
  obtain ⟨-, hbot, -, hmeet, hup⟩ := hF
  refine ⟨hU.1, {a}, ?_⟩
  ext v
  show v ∈ U ↔ ({a} : Set S) ≤ v
  constructor
  · intro hv
    show ({a} : Set S) ⊆ v
    rw [Set.singleton_subset_iff]
    by_contra hav
    apply hbot
    have hmem := hmeet _ ha _ hv
    have hempty : ({a} : Set S) ⊓ v = ⊥ := by
      ext b
      simp only [Set.mem_inter_iff, Set.mem_singleton_iff, Set.bot_eq_empty,
        Set.mem_empty_iff_false, iff_false, not_and]
      rintro rfl
      exact hav
    rwa [hempty] at hmem
  · intro h
    have hsup := hup v _ ha
    have hveq : v ⊔ ({a} : Set S) = v := sup_eq_left.2 h
    rwa [hveq] at hsup

end Halbeisen

end I6_4

section S_prime_ideals_maximal

/-!
## Halbeisen 6.S.prime_ideals_maximal: prime ideals and ultrafilters of Boolean algebras are maximal

The item makes two remarks. The first, that prime ideals and ultrafilters in a Boolean algebra are always
maximal, is formalized here: the two statements are the glossary's `IsPrimeBooleanIdeal` and
`IsBooleanUltrafilter` on an arbitrary Boolean algebra, each concluding the glossary's maximality notion
(`IsMaximalBooleanIdeal`, resp. `IsMaximalBooleanFilter`, maximal for inclusion among Boolean ideals,
resp. filters). The item's remaining sentences are not formalized: the claim that ZF cannot prove that the
Fréchet filter on `ω` extends to an ultrafilter, and the claim that some models of ZF have only principal
ultrafilters on `ω`. Both are deferred meta-mathematical claims about provability and models (class
`DEFERRED_META`). The item needs no hypothesis beyond the book's, and no degenerate-case hypothesis is added.
Both maximality statements are proved directly from the definitions: a prime ideal contains one of each
complementary pair, and an ultrafilter contains one of each pair, so a larger proper ideal or filter cannot
contain an element outside the smaller one.
-/

namespace Halbeisen

universe u

/-- Halbeisen 6.S.prime_ideals_maximal. In a Boolean algebra, every prime ideal is a maximal ideal. -/
theorem isMaximalBooleanIdeal_of_isPrimeBooleanIdeal {B : Type u} [BooleanAlgebra B] {I : Set B}
    (hI : IsPrimeBooleanIdeal I) : IsMaximalBooleanIdeal I := by
  obtain ⟨hI, hp⟩ := hI
  refine ⟨hI, fun J hJ hIJ => ?_⟩
  refine Set.Subset.antisymm ?_ hIJ
  intro u hu
  by_contra hnu
  have hc : uᶜ ∈ I := (hp u).resolve_left hnu
  have htop : u ⊔ uᶜ ∈ J := hJ.2.2.2.1 u hu uᶜ (hIJ hc)
  rw [sup_compl_eq_top] at htop
  exact hJ.2.2.1 htop

/-- Halbeisen 6.S.prime_ideals_maximal. In a Boolean algebra, every ultrafilter is a maximal filter. -/
theorem isMaximalBooleanFilter_of_isBooleanUltrafilter {B : Type u} [BooleanAlgebra B] {F : Set B}
    (hF : IsBooleanUltrafilter F) : IsMaximalBooleanFilter F := by
  obtain ⟨hF, hp⟩ := hF
  refine ⟨hF, fun G hG hFG => ?_⟩
  refine Set.Subset.antisymm ?_ hFG
  intro v hv
  by_contra hnv
  have hc : vᶜ ∈ F := (hp v).resolve_left hnv
  have hbot : v ⊓ vᶜ ∈ G := hG.2.2.2.1 v hv vᶜ (hFG hc)
  rw [inf_compl_eq_bot] at hbot
  exact hG.2.1 hbot

end Halbeisen

end S_prime_ideals_maximal

section S_compactness_reverse

/-!
## Halbeisen 6.S.compactness_reverse: the easy direction of propositional compactness

The item remarks that one direction of the Compactness Theorem for propositional logic is immediate: if a set of
propositional formulae is satisfiable, then each of its finite subsets is satisfiable. The statement is made for
an arbitrary collection of propositional variables, so it is universe-polymorphic, and it uses the glossary's
`Satisfiable`. The reading taken is this direction (satisfiable implies finitely satisfiable), since the book
calls it the reverse implication of the theorem and the converse is the substantial part.

No claim of the item is deferred, and no hypothesis is added. The proof takes the realisation witnessing
satisfiability of the whole set and observes that it also satisfies every subset of that set.
-/

namespace Halbeisen

universe u

/-- Halbeisen 6.S.compactness_reverse. If a set `S` of propositional formulae is satisfiable, then every
finite subset `T` of `S` is satisfiable. -/
theorem satisfiable_finite_subset_of_satisfiable {Λ : Type u} (S : Set (PropFormula Λ))
    (hS : Satisfiable S) : ∀ T : Set (PropFormula Λ), T ⊆ S → T.Finite → Satisfiable T := by
  obtain ⟨f, hf⟩ := hS
  exact fun T hTS _ => ⟨f, fun φ hφ => hf φ (hTS hφ)⟩

end Halbeisen

end S_compactness_reverse

section RR026

/-!
## Halbeisen, Related Result 26: a fixed-point lemma of Bourbaki

This file records the lemma stated in the Related Result, which is a fixed-point statement for partially
ordered sets that is related to the Kuratowski–Zorn Lemma but does not use the Axiom of Choice. It is a
single claim, stated as a proposition with no proof. The partial order is a `PartialOrder` on a type of
universe `u`, the poset is non-empty, and the assignment of upper bounds to chains is a total function on
all subsets: only its values on chains matter. Chains and upper bounds are the glossary's `IsStrictChain`
and `IsUpperBoundWrt`, which both require non-empty sets, as the book does. The inflationary map is an
arbitrary function `f` with `x ≤ f x` for every `x`, and the conclusion is the existence of a fixed point.

Two further claims of the Related Result are not stated here: that the lemma is provable in the weaker
set theory without choice, which is a claim about provability, and that choice yields the maximality
principle through this lemma, which is a claim about choice principles.
-/

universe u

namespace Halbeisen

/-- Halbeisen, Related Result 26. Bourbaki's fixed-point lemma: if a non-empty partially ordered set has a
function assigning to each chain an upper bound of that chain, and an inflationary function, then the
inflationary function has a fixed point. -/
def RelatedResult.bourbaki_fixed_point : Prop :=
  ∀ (α : Type u) [PartialOrder α], Nonempty α →
    ∀ b : Set α → α, (∀ C : Set α, IsStrictChain (· < ·) C → IsUpperBoundWrt (· ≤ ·) C (b C)) →
      ∀ f : α → α, (∀ x : α, x ≤ f x) → ∃ p₀ : α, p₀ = f p₀

end Halbeisen

end RR026

section RR039

/-!
## Halbeisen, Related Result 39: choice for families of n-element sets

This file records two of the claims of the Related Result: the bound `n < 8 m ^ 2` for pairs `⟨m, n⟩`
satisfying condition (S), and the equivalence of the conditions (T) and (G). Condition (S) for a pair is the
glossary predicate `SatisfiesConditionS`, which says that no decomposition of `n` into primes all greater than
`m` exists. The conditions (T) and (G) use the glossary predicates, and the equivalence restores the book's
standing assumptions on `Z` (finite, positive). The condition (S) for a finite set `Z` in part (c) concerns
the deferred claim about `C_Z`, and the provability claims in parts (b), (c), (d), (f) and (g), which concern
formal provability in ZF or models of set theory, are not stated here.
-/

namespace Halbeisen

universe u

/-- Halbeisen, Related Result 39(a). For positive integers `m` and `n`, if the pair `⟨m, n⟩` satisfies
condition (S), that is, `SatisfiesConditionS m n`, then `n < 8 m ^ 2`. -/
def RelatedResult.condition_s_lt_eight_mul_sq : Prop :=
  ∀ m n : ℕ, 0 < m → 0 < n → SatisfiesConditionS m n → n < 8 * m ^ 2

/-- Halbeisen, Related Result 39(e). For a finite set `Z` of positive integers and any `n`, the pair
`⟨Z, n⟩` satisfies condition (T) exactly when it satisfies condition (G). -/
def RelatedResult.condition_t_iff_condition_g : Prop :=
  ∀ Z : Set ℕ, Z.Finite → (∀ m ∈ Z, 0 < m) → ∀ n : ℕ,
    (SatisfiesConditionT Z n ↔ SatisfiesConditionG.{u} Z n)

end Halbeisen

end RR039

section RR040

/-!
## Halbeisen, Related Result 40: local implications among the principles C_n

The Related Result compares global and local implications between the choice principles for indexed families
of `n`-element sets, and relates them to condition (L) on fixed point free group actions. The implications
between choice principles hold trivially when choice is available and are not stated here; neither are the
claims about provability in ZF. What is stated are the group-theoretic facts the book uses: `A_4` has
fixed point free actions on four and on three points but none on two, so the pair `⟨{2}, 4⟩` fails
condition (L); and for `n ≥ 5`, `A_n` has a fixed point free action on `n` points but none on a smaller
non-empty set.
-/

namespace Halbeisen

/-- Halbeisen, Related Result 40. The alternating group `A_4` admits a fixed-point-free action on the
four points `Fin 4`. -/
def RelatedResult.alternating_four_acts_on_four : Prop :=
  CanActWithoutFixedPoints ↥(alternatingGroup (Fin 4)) 4

/-- Halbeisen, Related Result 40. The alternating group `A_4` cannot act without fixed points on any set of
two elements. -/
def RelatedResult.alternating_four_no_action_on_two : Prop :=
  ¬ CanActWithoutFixedPoints ↥(alternatingGroup (Fin 4)) 2

/-- Halbeisen, Related Result 40. The alternating group `A_4` can act without fixed points on a set of three
elements; the book derives this from the local implication from `C_{2,3}` to `C_4`. -/
def RelatedResult.alternating_four_acts_on_three : Prop :=
  CanActWithoutFixedPoints ↥(alternatingGroup (Fin 4)) 3

/-- Halbeisen, Related Result 40. For `Z = {2}` and `n = 4` the pair does not satisfy condition (L),
witnessed by the alternating group `A_4`: `A_4` acts without fixed points on four points, and for no `m ∈ Z`
can it act without fixed points on `m` points. The book's standing requirement that `Z` be a finite set of
positive integers is stated as a conjunct; it holds for `{2}`. -/
def RelatedResult.not_satisfies_L_two_four.{w} : Prop :=
  (({2} : Set ℕ).Finite ∧ ∀ m ∈ ({2} : Set ℕ), 0 < m) ∧
    CanActWithoutFixedPoints ↥(alternatingGroup (Fin 4)) 4 ∧
    (∀ m ∈ ({2} : Set ℕ), ¬ CanActWithoutFixedPoints ↥(alternatingGroup (Fin 4)) m) ∧
    ¬ SatisfiesConditionL.{w} ({2} : Set ℕ) 4

/-- Halbeisen, Related Result 40. For every `n ≥ 5`, the alternating group `A_n` acts without fixed points on
`n` points, and it cannot act without fixed points on any set of `m` elements with `0 < m < n`. The positivity
of `m` is the book's own convention on the sets `Z` in condition (L); the empty set admits the trivial action,
which the book does not intend to count. -/
def RelatedResult.alternating_acts_on_n_not_fewer : Prop :=
  ∀ n : ℕ, 5 ≤ n → CanActWithoutFixedPoints ↥(alternatingGroup (Fin n)) n ∧
    ∀ m : ℕ, 0 < m → m < n → ¬ CanActWithoutFixedPoints ↥(alternatingGroup (Fin n)) m

end Halbeisen

end RR040

section RR046

/-!
## Halbeisen, Related Result 46: the Axiom of Determinacy

This file records the two claims of Related Result 46 about the Axiom of Determinacy (AD) as a possible
replacement for the Axiom of Choice. The game `𝒢_A` on a set `A` of sequences of natural numbers, strategies,
determinacy and AD itself are the glossary's notions, so the claims are stated about them directly. The first
claim is that, assuming the Axiom of Choice, some set `A` has a game that is not determined; the second is that
the Axiom of Choice is therefore incompatible with AD. Both are stated in the book's hypothesis form, with the
Axiom of Choice as the glossary proposition `ZFAx.Choice` at universe `0`, and neither is proved here.

The remaining claims of the Related Result (consequences of AD for sets of reals, ultrafilters and large
cardinals, and results on consistency strength) are not stated: the consequences of AD are vacuous in ZFC, since
AD is refutable there, and the rest concern consistency or models of set theory. The historical remarks are not
mathematical claims.
-/

namespace Halbeisen

/-- Halbeisen, Related Result 46. Assuming the Axiom of Choice, there is a set `A` of sequences of natural
numbers such that the game with payoff set `A` is not determined. -/
def RelatedResult.choice_gives_undetermined_game : Prop :=
  ZFAx.Choice.{0} → ∃ A : Set (ℕ → ℕ), ¬ IsDetermined A

/-- Halbeisen, Related Result 46. The Axiom of Choice is incompatible with the Axiom of Determinacy: assuming
the Axiom of Choice, AD fails. -/
def RelatedResult.choice_refutes_ad : Prop :=
  ZFAx.Choice.{0} → ¬ AD

end Halbeisen

end RR046
