/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch06

/-!
# Halbeisen 6.S.power_set_boolean: algebras of sets and power sets are Boolean algebras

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

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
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
