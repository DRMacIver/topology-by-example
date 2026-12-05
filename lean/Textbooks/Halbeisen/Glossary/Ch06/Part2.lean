/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Mathlib
import Halbeisen.Glossary.Basic
import Halbeisen.Glossary.Ch03
import Halbeisen.Glossary.Ch06.Part1

/-!
# Halbeisen glossary, Chapter 6, part 2: filters, ideals, propositional logic, graphs and games

This part gives the vocabulary that Chapter 6 uses for ideals and filters of Boolean algebras and of
the power set of `ω`, the two-element realisations of propositional logic, the graphs and the
subgroup conditions of the chapter's later sections, and the game and the Axiom of Determinacy at
its end.

Conventions fixed by this chapter (its opening paragraphs and section openings):

* The Boolean operations are Mathlib's: the book's `+` is `⊔`, `·` is `⊓`, `-` is `ᶜ`, `0` is `⊥`
  and `1` is `⊤`. The book's Boolean difference `u - v` is `u \ v`, and `u ⊕ v` is `symmDiff u v`.
* An ideal in a Boolean algebra is downward closed, and a filter is upward closed; the book's order
  is the Boolean order `≤`. The notions are `IsBooleanIdeal` and `IsBooleanFilter`. An ideal or
  filter "over `ω`" is one on the Boolean algebra `Set ℕ` of subsets of `ω`, with its own
  definition `IsIdealOverOmega` / `IsFilterOverOmega` that is bridged to the general notion.
  Chapter 6 states its filters as families of sets, so they are not Mathlib's `Filter ℕ`; for the
  Boolean algebra `Set α` of subsets of a set, `isBooleanFilter_iff_exists_filter` and
  `isBooleanUltrafilter_iff_exists_ultrafilter` translate to `Filter α` (not the bottom filter) and
  `Ultrafilter α`, and the Fréchet filter is the cofinite filter. An ultrafilter "over a set `S`"
  is `IsBooleanUltrafilter` on `Set α`, the type `α` standing for `S`.
* Maximal ideals and filters (which the book uses without a separate definition) are maximal for
  inclusion among Boolean ideals, respectively filters.
* The quotient of a Boolean algebra by an ideal carries the induced join, meet, complement, bottom
  and top as instances; the claim that these make it a Boolean algebra is left to the items.
* The Mathlib names of the order-theoretic notions are used in bridges: `Order.IsIdeal` and
  `Order.IsPFilter` (Mathlib's ideals and filters of a preorder) and `Order.PFilter.principal`.
* The two-element Boolean algebra is `Bool`. A realisation is a map from the propositional variables
  to `Bool`; the value `1` is `true`.
* A graph `(V, E)` is `SetGraph`: a set of vertices and a set of two-element finite subsets of it.
* Strategies in a game are functions from the list of previous moves to the next move. A play is a
  sequence of natural numbers, with the move of I at even positions and the move of II at odd ones.
* Partial functions with finite domain are modelled by maps into `Option (Fin 2)`, the value `none`
  meaning that the point is outside the domain.
* Positivity of `n` in the book's `n`-colourability and of `m`, `n` in condition (S), and the book's
  standing assumption that `Z` in conditions (T), (G) and (L) is a finite set of positive integers,
  are not built into the definitions; see the dropped-conditions list of this part.

Filters, ideals and the ideal-filter duality are in this part together with the notions of
Chapter 6 that the later sections of the chapter use. The Axiom of Determinacy is a `Prop`
(`AD`); it is never assumed.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

section BooleanIdeals

variable {B : Type u} [BooleanAlgebra B]

/-- Halbeisen 6.D.ideal_boolean. New: an ideal in a Boolean algebra is a non-empty set that contains
the bottom element, does not contain the top element, is closed under the join (the book's `+`), and
contains `w ⊓ u` whenever it contains `u`. -/
def IsBooleanIdeal (I : Set B) : Prop :=
  I.Nonempty ∧ (⊥ : B) ∈ I ∧ (⊤ : B) ∉ I ∧ (∀ u ∈ I, ∀ v ∈ I, u ⊔ v ∈ I) ∧
    ∀ w : B, ∀ u ∈ I, w ⊓ u ∈ I

/-- Halbeisen 6.D.ideal_boolean. Bridge: a Boolean ideal is exactly a Mathlib ideal of the Boolean
order (`Order.IsIdeal`: a lower set that is non-empty and directed upwards) that omits the top element. -/
theorem isBooleanIdeal_iff_isIdeal (I : Set B) :
    IsBooleanIdeal I ↔ Order.IsIdeal I ∧ (⊤ : B) ∉ I := by
  constructor
  · rintro ⟨hne, _, htop, hsup, hinf⟩
    refine ⟨⟨fun ⦃a b⦄ hba ha => ?_, hne, fun x hx y hy => ⟨x ⊔ y, hsup x hx y hy, le_sup_left, le_sup_right⟩⟩, htop⟩
    have h := hinf b a ha
    rwa [inf_eq_left.2 hba] at h
  · rintro ⟨hI, htop⟩
    refine ⟨hI.Nonempty, ?_, htop, fun u hu v hv => ?_, fun w u hu => hI.IsLowerSet inf_le_right hu⟩
    · obtain ⟨a, ha⟩ := hI.Nonempty
      exact hI.IsLowerSet bot_le ha
    · obtain ⟨z, hz, h1, h2⟩ := hI.Directed u hu v hv
      exact hI.IsLowerSet (sup_le h1 h2) hz

/-- Halbeisen 6.D.filter_boolean. New: a filter in a Boolean algebra is a non-empty set that does not
contain the bottom element, contains the top element, is closed under the meet (the book's `·`), and
contains `w ⊔ u` whenever it contains `u`. -/
def IsBooleanFilter (F : Set B) : Prop :=
  F.Nonempty ∧ (⊥ : B) ∉ F ∧ (⊤ : B) ∈ F ∧ (∀ u ∈ F, ∀ v ∈ F, u ⊓ v ∈ F) ∧
    ∀ w : B, ∀ u ∈ F, w ⊔ u ∈ F

/-- Halbeisen 6.D.filter_boolean. Bridge: a Boolean filter is exactly a Mathlib filter of the Boolean
order (`Order.IsPFilter`) that omits the bottom element. -/
theorem isBooleanFilter_iff_isPFilter (F : Set B) :
    IsBooleanFilter F ↔ Order.IsPFilter F ∧ (⊥ : B) ∉ F := by
  constructor
  · rintro ⟨hne, hbot, _, hinf, hsup⟩
    refine ⟨Order.IsPFilter.of_def hne
      (fun x hx y hy => ⟨x ⊓ y, hinf x hx y hy, inf_le_left, inf_le_right⟩) ?_, hbot⟩
    intro x y hxy hx
    have h := hsup y x hx
    rwa [sup_eq_left.2 hxy] at h
  · rintro ⟨hP, hbot⟩
    have hlow : ∀ {a b : B}, a ≤ b → a ∈ F → b ∈ F := fun {a b} hab ha =>
      hP.IsLowerSet (show OrderDual.toDual b ≤ OrderDual.toDual a from hab) ha
    obtain ⟨x, hx⟩ := hP.Nonempty
    refine ⟨⟨OrderDual.ofDual x, hx⟩, hbot, hlow (a := OrderDual.ofDual x) le_top hx,
      fun u hu v hv => ?_, fun w u hu => hlow (a := u) le_sup_right hu⟩
    obtain ⟨z, hz, h1, h2⟩ := hP.Directed (OrderDual.toDual u) hu (OrderDual.toDual v) hv
    exact hlow (a := OrderDual.ofDual z)
      (le_inf (show OrderDual.ofDual z ≤ u from h1) (show OrderDual.ofDual z ≤ v from h2)) hz

/-- Halbeisen 6.D.dual_ideal_filter. New: the dual `S*` of a set `S` of a Boolean algebra is the set of
complements of its members, `{-u : u ∈ S}`. -/
def dualOf (S : Set B) : Set B := (fun u : B => uᶜ) '' S

/-- Halbeisen 6.D.dual_ideal_filter. Basic API: `x` lies in the dual of `S` exactly when its complement
lies in `S`. -/
theorem mem_dualOf (S : Set B) (x : B) : x ∈ dualOf S ↔ xᶜ ∈ S := by
  simp only [dualOf, Set.mem_image]
  constructor
  · rintro ⟨u, hu, rfl⟩
    simpa using hu
  · intro h
    exact ⟨xᶜ, h, by simp⟩

/-- Halbeisen 6.D.dual_ideal_filter. Basic API: taking the dual twice gives the set back. -/
theorem dualOf_dualOf (S : Set B) : dualOf (dualOf S) = S := by
  ext x
  rw [mem_dualOf, mem_dualOf, compl_compl]

/-- Halbeisen 6.D.dual_ideal_filter. Claim of the book: the dual of an ideal is a filter. -/
theorem isBooleanFilter_dualOf_of_isBooleanIdeal {I : Set B} (hI : IsBooleanIdeal I) :
    IsBooleanFilter (dualOf I) := by
  obtain ⟨a, ha⟩ := hI.1
  refine ⟨⟨aᶜ, (mem_dualOf I aᶜ).2 (by rw [compl_compl]; exact ha)⟩, ?_, ?_, ?_, ?_⟩
  · rw [mem_dualOf, compl_bot]
    exact hI.2.2.1
  · rw [mem_dualOf, compl_top]
    exact hI.2.1
  · intro u hu v hv
    rw [mem_dualOf] at hu hv ⊢
    rw [compl_inf]
    exact hI.2.2.2.1 _ hu _ hv
  · intro w u hu
    rw [mem_dualOf] at hu ⊢
    rw [compl_sup]
    exact hI.2.2.2.2 _ _ hu

/-- Halbeisen 6.D.dual_ideal_filter. Claim of the book: the dual of a filter is an ideal. -/
theorem isBooleanIdeal_dualOf_of_isBooleanFilter {F : Set B} (hF : IsBooleanFilter F) :
    IsBooleanIdeal (dualOf F) := by
  obtain ⟨a, ha⟩ := hF.1
  refine ⟨⟨aᶜ, (mem_dualOf F aᶜ).2 (by rw [compl_compl]; exact ha)⟩, ?_, ?_, ?_, ?_⟩
  · rw [mem_dualOf, compl_bot]
    exact hF.2.2.1
  · rw [mem_dualOf, compl_top]
    exact hF.2.1
  · intro u hu v hv
    rw [mem_dualOf] at hu hv ⊢
    rw [compl_sup]
    exact hF.2.2.2.1 _ hu _ hv
  · intro w u hu
    rw [mem_dualOf] at hu ⊢
    rw [compl_inf]
    exact hF.2.2.2.2 _ _ hu

/-- Halbeisen 6.D.dual_ideal_filter. Basic API: a set `I` is an ideal exactly when its dual is a filter. -/
theorem isBooleanFilter_dualOf_iff (I : Set B) :
    IsBooleanFilter (dualOf I) ↔ IsBooleanIdeal I := by
  constructor
  · intro h
    have h' := isBooleanIdeal_dualOf_of_isBooleanFilter h
    rwa [dualOf_dualOf] at h'
  · exact isBooleanFilter_dualOf_of_isBooleanIdeal

/-- Halbeisen 6.D.dual_ideal_filter. Basic API: a set `F` is a filter exactly when its dual is an ideal. -/
theorem isBooleanIdeal_dualOf_iff (F : Set B) :
    IsBooleanIdeal (dualOf F) ↔ IsBooleanFilter F := by
  constructor
  · intro h
    have h' := isBooleanFilter_dualOf_of_isBooleanIdeal h
    rwa [dualOf_dualOf] at h'
  · exact isBooleanIdeal_dualOf_of_isBooleanFilter

/-- Halbeisen 6.D.ideal_filter_kinds. New: a Boolean ideal `I` is trivial when `I = {0}`. -/
def IsTrivialBooleanIdeal (I : Set B) : Prop :=
  IsBooleanIdeal I ∧ I = {(⊥ : B)}

/-- Halbeisen 6.D.ideal_filter_kinds. New: a Boolean ideal `I` is principal when some `u` satisfies
`I = {v : v ≤ u}`. -/
def IsPrincipalBooleanIdeal (I : Set B) : Prop :=
  IsBooleanIdeal I ∧ ∃ u : B, I = {v : B | v ≤ u}

/-- Halbeisen 6.D.ideal_filter_kinds. New: a Boolean ideal `I` is prime when, for every `u`, either
`u` or its complement lies in `I`. -/
def IsPrimeBooleanIdeal (I : Set B) : Prop :=
  IsBooleanIdeal I ∧ ∀ u : B, u ∈ I ∨ uᶜ ∈ I

/-- Halbeisen 6.D.ideal_filter_kinds. New: a Boolean filter `F` is trivial when `F = {1}`. -/
def IsTrivialBooleanFilter (F : Set B) : Prop :=
  IsBooleanFilter F ∧ F = {(⊤ : B)}

/-- Halbeisen 6.D.ideal_filter_kinds. New: a Boolean filter `F` is principal when some `u` satisfies
`F = {v : u ≤ v}`. -/
def IsPrincipalBooleanFilter (F : Set B) : Prop :=
  IsBooleanFilter F ∧ ∃ u : B, F = {v : B | u ≤ v}

/-- Halbeisen 6.D.ideal_filter_kinds. New: a Boolean filter `F` is an ultrafilter when, for every `u`,
either `u` or its complement lies in `F`. -/
def IsBooleanUltrafilter (F : Set B) : Prop :=
  IsBooleanFilter F ∧ ∀ u : B, u ∈ F ∨ uᶜ ∈ F

/-- Halbeisen 6.D.ideal_filter_kinds. Bridge: a prime Boolean ideal is one with the Mathlib-style
property that `x ⊓ y ∈ I` forces `x ∈ I` or `y ∈ I`. -/
theorem isPrimeBooleanIdeal_iff_mem_or_mem (I : Set B) :
    IsPrimeBooleanIdeal I ↔ IsBooleanIdeal I ∧ ∀ x y : B, x ⊓ y ∈ I → x ∈ I ∨ y ∈ I := by
  constructor
  · rintro ⟨hI, hp⟩
    refine ⟨hI, fun x y hxy => ?_⟩
    by_contra hcon
    obtain ⟨hxn, hyn⟩ := not_or.1 hcon
    rcases hp x with hx | hx
    · exact hxn hx
    have hy : y ⊓ xᶜ ∈ I := hI.2.2.2.2 y xᶜ hx
    have hsum : (x ⊓ y) ⊔ (y ⊓ xᶜ) ∈ I := hI.2.2.2.1 _ hxy _ hy
    have heq : (x ⊓ y) ⊔ (y ⊓ xᶜ) = y := by
      rw [inf_comm x y, ← inf_sup_left, sup_compl_eq_top, inf_top_eq]
    rw [heq] at hsum
    exact hyn hsum
  · rintro ⟨hI, hm⟩
    exact ⟨hI, fun u => hm u uᶜ (by rw [inf_compl_eq_bot]; exact hI.2.1)⟩

/-- Halbeisen 6.D.ideal_filter_kinds. Bridge: a Boolean ultrafilter is one with the property that
`x ⊔ y ∈ F` forces `x ∈ F` or `y ∈ F`. -/
theorem isBooleanUltrafilter_iff_mem_or_mem (F : Set B) :
    IsBooleanUltrafilter F ↔ IsBooleanFilter F ∧ ∀ x y : B, x ⊔ y ∈ F → x ∈ F ∨ y ∈ F := by
  constructor
  · rintro ⟨hF, hp⟩
    refine ⟨hF, fun x y hxy => ?_⟩
    by_contra hcon
    obtain ⟨hxn, hyn⟩ := not_or.1 hcon
    rcases hp x with hx | hx
    · exact hxn hx
    have h1 : xᶜ ⊓ (x ⊔ y) ∈ F := hF.2.2.2.1 _ hx _ hxy
    have h2 : y ⊔ (xᶜ ⊓ (x ⊔ y)) ∈ F := hF.2.2.2.2 y _ h1
    have hle : xᶜ ⊓ (x ⊔ y) ≤ y := by
      rw [inf_sup_left, compl_inf_eq_bot, bot_sup_eq]
      exact inf_le_right
    rw [sup_eq_left.2 hle] at h2
    exact hyn h2
  · rintro ⟨hF, hm⟩
    refine ⟨hF, fun u => ?_⟩
    apply hm u uᶜ
    rw [sup_compl_eq_top]
    exact hF.2.2.1

/-- Halbeisen 6.D.ideal_filter_kinds. Basic API: `I` is a prime ideal exactly when its dual is an
ultrafilter. -/
theorem isBooleanUltrafilter_dualOf_iff (I : Set B) :
    IsBooleanUltrafilter (dualOf I) ↔ IsPrimeBooleanIdeal I := by
  constructor
  · rintro ⟨hF, hmax⟩
    refine ⟨(isBooleanFilter_dualOf_iff I).1 hF, fun u => ?_⟩
    rcases hmax u with h | h
    · right
      rwa [mem_dualOf] at h
    · left
      rwa [mem_dualOf, compl_compl] at h
  · rintro ⟨hI, hp⟩
    refine ⟨(isBooleanFilter_dualOf_iff I).2 hI, fun u => ?_⟩
    rcases hp u with h | h
    · right
      rwa [mem_dualOf, compl_compl]
    · left
      rwa [mem_dualOf]

/-- Halbeisen 6.D.ideal_filter_kinds. Bridge: a principal Boolean filter is one whose underlying set
is the set of Mathlib's principal filter `Order.PFilter.principal` of some element. -/
theorem isPrincipalBooleanFilter_iff (F : Set B) :
    IsPrincipalBooleanFilter F ↔
      IsBooleanFilter F ∧ ∃ p : B, F = ((Order.PFilter.principal p : Order.PFilter B) : Set B) := by
  constructor
  · rintro ⟨hF, u, rfl⟩
    refine ⟨hF, u, ?_⟩
    ext x
    simp [Order.PFilter.mem_principal]
  · rintro ⟨hF, p, rfl⟩
    refine ⟨hF, p, ?_⟩
    ext x
    simp [Order.PFilter.mem_principal]

/-- Halbeisen 6.D.ideal_filter_kinds. Bridge: a principal Boolean ideal is one whose underlying set
is the set of Mathlib's principal ideal `Order.Ideal.principal` of some element. -/
theorem isPrincipalBooleanIdeal_iff (I : Set B) :
    IsPrincipalBooleanIdeal I ↔
      IsBooleanIdeal I ∧ ∃ p : B, I = ((Order.Ideal.principal p : Order.Ideal B) : Set B) := by
  constructor
  · rintro ⟨hI, u, rfl⟩
    refine ⟨hI, u, ?_⟩
    ext x
    simp [Order.Ideal.mem_principal]
  · rintro ⟨hI, p, rfl⟩
    refine ⟨hI, p, ?_⟩
    ext x
    simp [Order.Ideal.mem_principal]

/-- Halbeisen 6.D.ideal_filter_kinds (maximality, used where the book says that prime ideals and
ultrafilters are maximal). New: a Boolean ideal is maximal when no other Boolean ideal contains it. -/
def IsMaximalBooleanIdeal (I : Set B) : Prop :=
  IsBooleanIdeal I ∧ ∀ J : Set B, IsBooleanIdeal J → I ⊆ J → J = I

/-- Halbeisen 6.D.ideal_filter_kinds (maximality, used where the book says that prime ideals and
ultrafilters are maximal). New: a Boolean filter is maximal when no other Boolean filter contains
it. -/
def IsMaximalBooleanFilter (F : Set B) : Prop :=
  IsBooleanFilter F ∧ ∀ G : Set B, IsBooleanFilter G → F ⊆ G → G = F

end BooleanIdeals

section SetFilters

variable {α : Type u}

/-- Halbeisen 6.D.filter_boolean. Bridge for the Boolean algebra `Set α` of subsets of a set: a
Boolean filter of `Set α` is exactly the family of sets of a Mathlib filter `Filter α` that is not
the bottom filter (`Filter.NeBot`). -/
theorem isBooleanFilter_iff_exists_filter (F : Set (Set α)) :
    IsBooleanFilter F ↔ ∃ f : Filter α, f.NeBot ∧ f.sets = F := by
  constructor
  · rintro ⟨_, hbot, htop, hinf, hsup⟩
    refine ⟨{ sets := F
              univ_sets := htop
              sets_of_superset := fun {x y} hx hxy => ?_
              inter_sets := fun {x y} hx hy => hinf x hx y hy }, ⟨fun h => hbot ?_⟩, rfl⟩
    · have h := hsup y x hx
      rwa [show y ⊔ x = y from sup_eq_left.2 hxy] at h
    · have h0 := Filter.empty_mem_iff_bot.2 h
      exact h0
  · rintro ⟨f, hf, rfl⟩
    refine ⟨⟨Set.univ, Filter.univ_mem⟩, Filter.empty_notMem f, Filter.univ_mem,
      fun u hu v hv => Filter.inter_mem hu hv,
      fun w u hu => Filter.mem_of_superset hu Set.subset_union_right⟩

/-- Halbeisen 6.D.ideal_filter_kinds. Bridge for the Boolean algebra `Set α`: a Boolean ultrafilter
of `Set α` is exactly the family of sets of a Mathlib ultrafilter `Ultrafilter α`. -/
theorem isBooleanUltrafilter_iff_exists_ultrafilter (F : Set (Set α)) :
    IsBooleanUltrafilter F ↔ ∃ U : Ultrafilter α, (U : Filter α).sets = F := by
  constructor
  · rintro ⟨hF, hu⟩
    obtain ⟨f, hf, rfl⟩ := (isBooleanFilter_iff_exists_filter _).1 hF
    refine ⟨Ultrafilter.ofComplNotMemIff f fun s => ⟨fun hs => ?_, fun hs hc => ?_⟩, rfl⟩
    · rcases hu s with h | h
      · exact h
      · exact absurd h hs
    · exact Filter.empty_notMem f (by
        have h := Filter.inter_mem hs hc
        rwa [Set.inter_compl_self] at h)
  · rintro ⟨U, rfl⟩
    exact ⟨(isBooleanFilter_iff_exists_filter _).2 ⟨U, U.neBot, rfl⟩,
      fun u => Ultrafilter.mem_or_compl_mem U u⟩

end SetFilters

section OverOmega

/-- Halbeisen 6.D.ideal_over_omega. New: a family of subsets of `ω` is an ideal over `ω` when it
contains `∅`, does not contain `ω`, is closed under unions of two members, and contains `x ∩ y`
whenever it contains `x` or `y` (the book's condition, which makes the family closed downwards). -/
def IsIdealOverOmega (I : Set (Set ℕ)) : Prop :=
  (∅ : Set ℕ) ∈ I ∧ (Set.univ : Set ℕ) ∉ I ∧ (∀ x ∈ I, ∀ y ∈ I, x ∪ y ∈ I) ∧
    ∀ x y : Set ℕ, (x ∈ I ∨ y ∈ I) → x ∩ y ∈ I

/-- Halbeisen 6.D.filter_over_omega. New: a family of subsets of `ω` is a filter over `ω` when it does
not contain `∅`, contains `ω`, is closed under intersections of two members, and contains `x ∪ y`
whenever it contains `x` or `y`. -/
def IsFilterOverOmega (F : Set (Set ℕ)) : Prop :=
  (∅ : Set ℕ) ∉ F ∧ (Set.univ : Set ℕ) ∈ F ∧ (∀ x ∈ F, ∀ y ∈ F, x ∩ y ∈ F) ∧
    ∀ x y : Set ℕ, (x ∈ F ∨ y ∈ F) → x ∪ y ∈ F

/-- Halbeisen 6.D.ideal_over_omega. Bridge: an ideal over `ω` is a Boolean ideal of the Boolean
algebra `Set ℕ` of subsets of `ω`. -/
theorem isIdealOverOmega_iff_isBooleanIdeal (I : Set (Set ℕ)) :
    IsIdealOverOmega I ↔ IsBooleanIdeal I := by
  constructor
  · rintro ⟨h0, htop, hun, hint⟩
    refine ⟨⟨∅, h0⟩, h0, htop, fun u hu v hv => hun u hu v hv, fun w u hu => ?_⟩
    have h : u ∩ w ∈ I := hint u w (Or.inl hu)
    rw [Set.inter_comm] at h
    exact h
  · rintro ⟨_, h0, htop, hsup, hinf⟩
    refine ⟨h0, htop, fun x hx y hy => hsup x hx y hy, fun x y h => ?_⟩
    rcases h with hx | hy
    · have h' : y ∩ x ∈ I := hinf y x hx
      rwa [Set.inter_comm] at h'
    · exact hinf x y hy

/-- Halbeisen 6.D.filter_over_omega. Bridge: a filter over `ω` is a Boolean filter of the Boolean
algebra `Set ℕ`. -/
theorem isFilterOverOmega_iff_isBooleanFilter (F : Set (Set ℕ)) :
    IsFilterOverOmega F ↔ IsBooleanFilter F := by
  constructor
  · rintro ⟨h0, htop, hinter, hunion⟩
    refine ⟨⟨Set.univ, htop⟩, h0, htop, fun u hu v hv => hinter u hu v hv,
      fun w u hu => ?_⟩
    exact hunion w u (Or.inr hu)
  · rintro ⟨_, h0, htop, hinf, hsup⟩
    refine ⟨h0, htop, fun x hx y hy => hinf x hx y hy, fun x y h => ?_⟩
    rcases h with hx | hy
    · have h' : y ∪ x ∈ F := hsup y x hx
      rwa [Set.union_comm] at h'
    · exact hsup x y hy

/-- Halbeisen 6.D.trivial_over_omega. New: the trivial ideal over `ω` is `{∅}`. -/
def trivialIdealOverOmega : Set (Set ℕ) := {∅}

/-- Halbeisen 6.D.trivial_over_omega. New: the trivial filter over `ω` is `{ω}`. -/
def trivialFilterOverOmega : Set (Set ℕ) := {Set.univ}

/-- Halbeisen 6.D.trivial_over_omega. Claim of the book: `{∅}` is an ideal over `ω`. -/
theorem isIdealOverOmega_trivialIdealOverOmega : IsIdealOverOmega trivialIdealOverOmega := by
  unfold trivialIdealOverOmega
  have hne : (Set.univ : Set ℕ) ≠ ∅ := Set.ne_empty_iff_nonempty.2 Set.univ_nonempty
  refine ⟨Set.mem_singleton _, fun h => hne (Set.mem_singleton_iff.1 h), ?_, ?_⟩
  · intro x hx y hy
    rw [Set.mem_singleton_iff] at hx hy ⊢
    rw [hx, hy, Set.union_empty]
  · intro x y h
    rw [Set.mem_singleton_iff]
    rcases h with h | h
    · rw [Set.mem_singleton_iff] at h
      rw [h, Set.empty_inter]
    · rw [Set.mem_singleton_iff] at h
      rw [h, Set.inter_empty]

/-- Halbeisen 6.D.trivial_over_omega. Claim of the book: `{ω}` is a filter over `ω`. -/
theorem isFilterOverOmega_trivialFilterOverOmega : IsFilterOverOmega trivialFilterOverOmega := by
  unfold trivialFilterOverOmega
  have hne : (∅ : Set ℕ) ≠ Set.univ := (Set.ne_empty_iff_nonempty.2 Set.univ_nonempty).symm
  refine ⟨fun h => hne (Set.mem_singleton_iff.1 h), Set.mem_singleton _, ?_, ?_⟩
  · intro x hx y hy
    rw [Set.mem_singleton_iff] at hx hy ⊢
    rw [hx, hy, Set.inter_self]
  · intro x y h
    rw [Set.mem_singleton_iff]
    rcases h with h | h
    · rw [Set.mem_singleton_iff] at h
      rw [h, Set.univ_union]
    · rw [Set.mem_singleton_iff] at h
      rw [h, Set.union_univ]

/-- Halbeisen 6.D.frechet_ideal. New: the Fréchet ideal `I_0` is the family of finite subsets of `ω`. -/
def frechetIdeal : Set (Set ℕ) := {x | x.Finite}

/-- Halbeisen 6.D.frechet_ideal. Claim of the book: the finite subsets of `ω` form an ideal over `ω`. -/
theorem isIdealOverOmega_frechetIdeal : IsIdealOverOmega frechetIdeal := by
  refine ⟨Set.finite_empty, Set.infinite_univ, fun x hx y hy => ?_, fun x y h => ?_⟩
  · exact (show x.Finite from hx).union (show y.Finite from hy)
  · rcases h with hx | hy
    · exact (show x.Finite from hx).inter_of_left y
    · exact (show y.Finite from hy).inter_of_right x

/-- Halbeisen 6.D.frechet_filter. New: the Fréchet filter is the dual `I_0*` of the Fréchet ideal, the
family of sets whose complement in `ω` is finite. -/
def frechetFilter : Set (Set ℕ) := dualOf frechetIdeal

/-- Halbeisen 6.D.frechet_filter. Bridge: the Fréchet filter is the set underlying Mathlib's cofinite
filter on `ℕ`. -/
theorem frechetFilter_eq_cofinite :
    frechetFilter = (Filter.cofinite : Filter ℕ).sets := by
  ext x
  rw [Filter.mem_sets, Filter.mem_cofinite, frechetFilter, mem_dualOf]
  exact Iff.rfl

/-- Halbeisen 6.D.frechet_filter. Claim of the book: the Fréchet filter is a filter over `ω`. -/
theorem isFilterOverOmega_frechetFilter : IsFilterOverOmega frechetFilter :=
  (isFilterOverOmega_iff_isBooleanFilter _).2 <|
    isBooleanFilter_dualOf_of_isBooleanIdeal
      ((isIdealOverOmega_iff_isBooleanIdeal _).1 isIdealOverOmega_frechetIdeal)

/-- Halbeisen 6.D.principal_over_omega. New: for `x ⊆ ω`, the family `F_x` of the supersets of `x`. -/
def principalFilterOver (x : Set ℕ) : Set (Set ℕ) := {y | x ⊆ y}

/-- Halbeisen 6.D.principal_over_omega. New: for `x ⊆ ω`, the ideal `I_{ω∖x}` is the dual of `F_x`,
the family of sets disjoint from `x`. -/
def principalIdealOver (x : Set ℕ) : Set (Set ℕ) := dualOf (principalFilterOver x)

/-- Halbeisen 6.D.principal_over_omega. Claim of the book: for non-empty `x`, `F_x` is a filter over `ω`
and principal. -/
theorem isFilterOverOmega_principalFilterOver {x : Set ℕ} (hx : x.Nonempty) :
    IsFilterOverOmega (principalFilterOver x) := by
  obtain ⟨a, ha⟩ := hx
  refine ⟨fun h => h ha, Set.subset_univ x, fun y hy z hz => Set.subset_inter hy hz,
    fun y z h => ?_⟩
  rcases h with h | h
  · exact h.trans Set.subset_union_left
  · exact h.trans Set.subset_union_right

/-- Halbeisen 6.D.principal_over_omega. Claim of the book: for non-empty `x`, `I_{ω∖x}` is a principal
ideal over `ω`, generated by the complement of `x`. -/
theorem isPrincipalBooleanIdeal_principalIdealOver {x : Set ℕ} (hx : x.Nonempty) :
    IsPrincipalBooleanIdeal (principalIdealOver x) := by
  have hF : IsBooleanFilter (principalFilterOver x) :=
    (isFilterOverOmega_iff_isBooleanFilter _).1 (isFilterOverOmega_principalFilterOver hx)
  refine ⟨(isBooleanIdeal_dualOf_of_isBooleanFilter hF), xᶜ, ?_⟩
  ext v
  rw [principalIdealOver, mem_dualOf]
  exact Set.subset_compl_comm

end OverOmega

section ProperSubsets

variable {α : Type u}

open scoped Classical in
/-- Halbeisen 6.D.binary_mess. New: a binary function defined on a finite subset of `S` is a map
`α → Option (Fin 2)` whose domain (the points where it is not `none`) is finite and lies in `S`.
A set `B` of these is a binary mess on `S` when every finite subset `P` of `S` is the domain of some
member, and the restriction of each member to a finite set `P` is again a member. -/
def IsBinaryMess (S : Set α) (B : Set (α → Option (Fin 2))) : Prop :=
  (∀ g ∈ B, {x | g x ≠ none}.Finite ∧ {x | g x ≠ none} ⊆ S) ∧
  (∀ P : Finset α, (P : Set α) ⊆ S → ∃ g ∈ B, ∀ x, g x ≠ none ↔ x ∈ P) ∧
  (∀ g ∈ B, ∀ P : Finset α, (fun x => if x ∈ P then g x else none) ∈ B)

open scoped Classical in
/-- Halbeisen 6.D.consistent_with. New: a binary function `f : α → Fin 2` on `S` is consistent with a set
`B` of partial binary functions when the restriction of `f` to each finite subset `P` of `S` belongs
to `B`. -/
def IsConsistentWith (S : Set α) (f : α → Fin 2) (B : Set (α → Option (Fin 2))) : Prop :=
  ∀ P : Finset α, (P : Set α) ⊆ S → (fun x => if x ∈ P then some (f x) else none) ∈ B

end ProperSubsets

section Formulae

/-- Halbeisen 6.D.propositional_formulae. New: the formulae of propositional logic over the set of
propositional variables indexed by `Λ`: a variable is a formula, and so are the negation and the
conjunction and disjunction of two formulae. -/
inductive PropFormula (Λ : Type u) : Type u
  /-- Halbeisen 6.D.propositional_formulae. A propositional variable. -/
  | var : Λ → PropFormula Λ
  /-- Halbeisen 6.D.propositional_formulae. The negation of a formula. -/
  | neg : PropFormula Λ → PropFormula Λ
  /-- Halbeisen 6.D.propositional_formulae. The conjunction of two formulae. -/
  | conj : PropFormula Λ → PropFormula Λ → PropFormula Λ
  /-- Halbeisen 6.D.propositional_formulae. The disjunction of two formulae. -/
  | disj : PropFormula Λ → PropFormula Λ → PropFormula Λ

/-- Halbeisen 6.D.realisation. New: the extension of a realisation `f : Λ → Bool` (a map from the
propositional variables to the two-element Boolean algebra `Bool`) to all formulae, by recursion on
the formula: negation is complement, conjunction is the meet and disjunction the join. -/
def PropFormula.realise {Λ : Type u} (f : Λ → Bool) : PropFormula Λ → Bool
  | .var l => f l
  | .neg φ => !(PropFormula.realise f φ)
  | .conj φ ψ => PropFormula.realise f φ && PropFormula.realise f ψ
  | .disj φ ψ => PropFormula.realise f φ || PropFormula.realise f ψ

/-- Halbeisen 6.D.satisfiable. New: the realisation `f` satisfies the formula `φ` when `φ` is mapped to
the top element `1 = true`. -/
def PropFormula.Satisfies {Λ : Type u} (f : Λ → Bool) (φ : PropFormula Λ) : Prop :=
  φ.realise f = true

/-- Halbeisen 6.D.satisfiable. New: a set of formulae is satisfiable when one realisation satisfies all of
its members. -/
def Satisfiable {Λ : Type u} (S : Set (PropFormula Λ)) : Prop :=
  ∃ f : Λ → Bool, ∀ φ ∈ S, PropFormula.Satisfies f φ

end Formulae

section QuotientBA

variable {B : Type u} [BooleanAlgebra B]

/-- Halbeisen 6.D.quotient_boolean_algebra. New: `u ∼ v` when `u ∆ v` (the book's `(u - v) + (v - u)`)
lies in the ideal `I`. -/
def idealRel (I : Set B) (u v : B) : Prop := symmDiff u v ∈ I

/-- Halbeisen 6.D.quotient_boolean_algebra. New: for an ideal `I`, the relation `∼` is an equivalence
relation on `B`. -/
def idealSetoid (I : Set B) (hI : IsBooleanIdeal I) : Setoid B where
  r := idealRel I
  iseqv := by
    refine ⟨fun u => ?_, fun {u v} h => ?_, fun {u v w} h1 h2 => ?_⟩
    · show symmDiff u u ∈ I
      rw [symmDiff_self]
      exact hI.2.1
    · show symmDiff v u ∈ I
      rw [symmDiff_comm]
      exact h
    · have hl := ((isBooleanIdeal_iff_isIdeal I).1 hI).1.IsLowerSet
      exact hl (symmDiff_triangle (a := u) (b := v) (c := w)) (hI.2.2.2.1 _ h1 _ h2)

/-- Halbeisen 6.D.quotient_boolean_algebra. New: the set `C` of equivalence classes of `B` modulo the
ideal `I`, the quotient of `B` by `I`. -/
def IdealQuotient (I : Set B) (hI : IsBooleanIdeal I) : Type u :=
  Quotient (idealSetoid I hI)

/-- Halbeisen 6.D.quotient_boolean_algebra. New: the class `[u]` of `u` in the quotient of `B` by
the ideal `I`. -/
def IdealQuotient.mk (I : Set B) (hI : IsBooleanIdeal I) (u : B) : IdealQuotient I hI :=
  Quotient.mk (idealSetoid I hI) u

/-- Halbeisen 6.D.quotient_boolean_algebra. Basic API: the symmetric difference of two meets lies
below the join of the symmetric differences of their factors. -/
theorem symmDiff_inf_inf_le (a b c d : B) :
    symmDiff (a ⊓ b) (c ⊓ d) ≤ symmDiff a c ⊔ symmDiff b d :=
  calc symmDiff (a ⊓ b) (c ⊓ d) ≤ symmDiff (a ⊓ b) (c ⊓ b) ⊔ symmDiff (c ⊓ b) (c ⊓ d) :=
        symmDiff_triangle _ _ _
    _ = (symmDiff a c ⊓ b) ⊔ (c ⊓ symmDiff b d) := by
        rw [inf_symmDiff_distrib_right, inf_symmDiff_distrib_left]
    _ ≤ symmDiff a c ⊔ symmDiff b d := sup_le_sup inf_le_left inf_le_right

/-- Halbeisen 6.D.quotient_boolean_algebra. Basic API: the symmetric difference of two joins lies
below the join of the symmetric differences of their parts. -/
theorem symmDiff_sup_sup_le (a b c d : B) :
    symmDiff (a ⊔ b) (c ⊔ d) ≤ symmDiff a c ⊔ symmDiff b d := by
  have h := symmDiff_inf_inf_le aᶜ bᶜ cᶜ dᶜ
  rw [← compl_sup, ← compl_sup, compl_symmDiff_compl, compl_symmDiff_compl,
    compl_symmDiff_compl] at h
  exact h

/-- Halbeisen 6.D.quotient_boolean_algebra. New: the join on the quotient, `[u] + [v] = [u + v]`;
it is well defined because the ideal is closed under joins and downwards. -/
instance (I : Set B) (hI : IsBooleanIdeal I) : Max (IdealQuotient I hI) :=
  ⟨Quotient.map₂ (· ⊔ ·) fun a c hac b d hbd =>
    ((isBooleanIdeal_iff_isIdeal I).1 hI).1.IsLowerSet (symmDiff_sup_sup_le a b c d)
      (hI.2.2.2.1 _ hac _ hbd)⟩

/-- Halbeisen 6.D.quotient_boolean_algebra. New: the meet on the quotient, `[u] · [v] = [u · v]`. -/
instance (I : Set B) (hI : IsBooleanIdeal I) : Min (IdealQuotient I hI) :=
  ⟨Quotient.map₂ (· ⊓ ·) fun a c hac b d hbd =>
    ((isBooleanIdeal_iff_isIdeal I).1 hI).1.IsLowerSet (symmDiff_inf_inf_le a b c d)
      (hI.2.2.2.1 _ hac _ hbd)⟩

/-- Halbeisen 6.D.quotient_boolean_algebra. New: the complement on the quotient, `-[u] = [-u]`. -/
instance (I : Set B) (hI : IsBooleanIdeal I) : Compl (IdealQuotient I hI) :=
  ⟨Quotient.map (fun u => uᶜ) fun a b hab => by
    show symmDiff aᶜ bᶜ ∈ I
    rw [compl_symmDiff_compl]
    exact hab⟩

/-- Halbeisen 6.D.quotient_boolean_algebra. New: the class `[0]` of the bottom element. -/
instance (I : Set B) (hI : IsBooleanIdeal I) : Bot (IdealQuotient I hI) :=
  ⟨IdealQuotient.mk I hI ⊥⟩

/-- Halbeisen 6.D.quotient_boolean_algebra. New: the class `[1]` of the top element. -/
instance (I : Set B) (hI : IsBooleanIdeal I) : Top (IdealQuotient I hI) :=
  ⟨IdealQuotient.mk I hI ⊤⟩

/-- Halbeisen 6.D.quotient_boolean_algebra. Basic API: two elements have the same class exactly
when their symmetric difference lies in the ideal. -/
theorem IdealQuotient.mk_eq_mk_iff (I : Set B) (hI : IsBooleanIdeal I) (u v : B) :
    IdealQuotient.mk I hI u = IdealQuotient.mk I hI v ↔ symmDiff u v ∈ I :=
  Quotient.eq

/-- Halbeisen 6.D.quotient_boolean_algebra. Basic API: `[u] + [v] = [u + v]`. -/
theorem IdealQuotient.mk_sup (I : Set B) (hI : IsBooleanIdeal I) (u v : B) :
    IdealQuotient.mk I hI u ⊔ IdealQuotient.mk I hI v = IdealQuotient.mk I hI (u ⊔ v) :=
  rfl

/-- Halbeisen 6.D.quotient_boolean_algebra. Basic API: `[u] · [v] = [u · v]`. -/
theorem IdealQuotient.mk_inf (I : Set B) (hI : IsBooleanIdeal I) (u v : B) :
    IdealQuotient.mk I hI u ⊓ IdealQuotient.mk I hI v = IdealQuotient.mk I hI (u ⊓ v) :=
  rfl

/-- Halbeisen 6.D.quotient_boolean_algebra. Basic API: `-[u] = [-u]`. -/
theorem IdealQuotient.mk_compl (I : Set B) (hI : IsBooleanIdeal I) (u : B) :
    (IdealQuotient.mk I hI u)ᶜ = IdealQuotient.mk I hI uᶜ :=
  rfl

end QuotientBA

section Graphs

variable {α : Type u}

/-- Halbeisen 6.D.graph. New: a graph `G = (V, E)` consists of a set `V` of vertices and a set `E` of
two-element finite subsets of `V` (the book's `E ⊆ [V]^2`). -/
structure SetGraph (α : Type u) where
  /-- The set of vertices. -/
  vertices : Set α
  /-- The set of edges, each a two-element subset of the vertices. -/
  edges : Set (Finset α)
  /-- Every edge is a two-element subset of the vertex set. -/
  edges_subset : edges ⊆ finSubsets vertices 2

/-- Halbeisen 6.D.subgraph. New: `G'` is a subgraph of `G` when its vertices are vertices of `G` and
its edges are exactly the edges of `G` whose two ends are vertices of `G'`. -/
def SetGraph.IsSubgraph (G' G : SetGraph α) : Prop :=
  G'.vertices ⊆ G.vertices ∧ G'.edges = G.edges ∩ finSubsets G'.vertices 2

/-- Halbeisen 6.D.subgraph. New: the subgraph `G|_{V'}` of `G` with vertex set `V'`, whose edges are
the edges of `G` that lie inside `V'`. -/
def SetGraph.restrictTo (G : SetGraph α) (V' : Set α) : SetGraph α where
  vertices := V'
  edges := G.edges ∩ finSubsets V' 2
  edges_subset := fun _ he => he.2

/-- Halbeisen 6.D.subgraph. Basic API: for a set `V'` of vertices of `G`, the restriction `G|_{V'}` is a
subgraph of `G`. -/
theorem SetGraph.restrictTo_isSubgraph (G : SetGraph α) {V' : Set α} (h : V' ⊆ G.vertices) :
    (G.restrictTo V').IsSubgraph G :=
  ⟨h, rfl⟩

/-- Halbeisen 6.D.n_colourable. New: `G` is `n`-colourable when some map `γ` from the vertices to
`Fin n` gives the two ends of every edge different colours. -/
def SetGraph.IsNColourable (G : SetGraph α) (n : ℕ) : Prop :=
  ∃ γ : α → Fin n, ∀ e ∈ G.edges, ∀ x ∈ e, ∀ y ∈ e, x ≠ y → γ x ≠ γ y

end Graphs

section Conditions

/-- Halbeisen 6.D.fixed_point_free. New: a subgroup `G` of the symmetric group on `Fin n` is fixed point
free when every point is moved by some member of `G`. -/
def IsFixedPointFree (n : ℕ) (G : Subgroup (Equiv.Perm (Fin n))) : Prop :=
  ∀ i : Fin n, ∃ π ∈ G, π i ≠ i

/-- Halbeisen 6.D.condition_s. New: the pair `⟨m, n⟩` satisfies condition (S) when `n` is not a sum of
finitely many primes that are all greater than `m`. -/
def SatisfiesConditionS (m n : ℕ) : Prop :=
  ¬ ∃ s : ℕ, ∃ p : Fin s → ℕ, (∀ i, (p i).Prime ∧ m < p i) ∧ ∑ i, p i = n

/-- Halbeisen 6.D.condition_t. New: the pair `⟨Z, n⟩` satisfies condition (T) when every fixed point free
subgroup `G` of the symmetric group on `Fin n` has a subgroup `H` with finitely many proper subgroups
`K_i` of `H` whose indices in `H` sum to a number in `Z`. The book takes `Z` to be a finite set of
positive integers; the definition accepts any `Z : Set ℕ` (with `0 ∈ Z` the empty family of `K_i`
would satisfy it), so statements restore that assumption. -/
def SatisfiesConditionT (Z : Set ℕ) (n : ℕ) : Prop :=
  ∀ G : Subgroup (Equiv.Perm (Fin n)), IsFixedPointFree n G →
    ∃ H : Subgroup (Equiv.Perm (Fin n)), H ≤ G ∧
      ∃ (r : ℕ) (K : Fin r → Subgroup ↥H), (∀ i, K i ≠ ⊤) ∧ ∑ i, (K i).index ∈ Z

/-- Halbeisen 6.D.condition_g. New: a group `G` admits a homomorphism into the symmetric group on
`Fin n` whose image is fixed point free; this is the Lean reading of acting on `n` points with no
fixed points. As in the book, every group can act in this sense on the empty set (`n = 0`). -/
def CanActWithoutFixedPoints (G : Type u) [Group G] (n : ℕ) : Prop :=
  ∃ φ : G →* Equiv.Perm (Fin n), IsFixedPointFree n φ.range

/-- Halbeisen 6.D.condition_g. New: the pair `⟨Z, n⟩` satisfies condition (G) when every group (in
`Type u`) that can act without fixed points on `n` points has a subgroup that can act without fixed
points on `m` points, for some `m` in `Z`. The book's `Z` is a finite set of positive integers; with
`0 ∈ Z` the condition would hold trivially, so statements restore that assumption. -/
def SatisfiesConditionG (Z : Set ℕ) (n : ℕ) : Prop :=
  ∀ (G : Type u) [Group G], CanActWithoutFixedPoints G n →
    ∃ H : Subgroup G, ∃ m ∈ Z, CanActWithoutFixedPoints ↥H m

/-- Halbeisen 6.D.condition_l. New: the pair `⟨Z, n⟩` satisfies condition (L) when every group (in
`Type u`) that can act without fixed points on `n` points can itself act without fixed points on `m`
points for some `m` in `Z`. As for (G), the book's `Z` is a finite set of positive integers. -/
def SatisfiesConditionL (Z : Set ℕ) (n : ℕ) : Prop :=
  ∀ (G : Type u) [Group G], CanActWithoutFixedPoints G n → ∃ m ∈ Z, CanActWithoutFixedPoints G m

end Conditions

section Games

/-- Halbeisen 6.D.game_g_a. New: the history after `n` moves of a play in which I uses the strategy `σ`
at even positions and II uses `τ` at odd positions. Each strategy is a rule from the list of previous
moves to the next move. -/
def gameHistory (σ τ : List ℕ → ℕ) : ℕ → List ℕ
  | 0 => []
  | n + 1 =>
    gameHistory σ τ n ++ [if Even n then σ (gameHistory σ τ n) else τ (gameHistory σ τ n)]

/-- Halbeisen 6.D.game_g_a. New: the play of the game `G_A` (for any set `A` of sequences) determined by
the strategies `σ` of I and `τ` of II: the `n`-th move, so that the play is `⟨a₀, b₀, a₁, b₁, …⟩`. -/
def gamePlay (σ τ : List ℕ → ℕ) (n : ℕ) : ℕ :=
  (gameHistory σ τ (n + 1)).getD n 0

/-- Halbeisen 6.D.game_g_a. New: `σ` is a winning strategy for I in the game `G_A` when every play that
follows `σ` lies in `A`. -/
def IsWinningForI (A : Set (ℕ → ℕ)) (σ : List ℕ → ℕ) : Prop :=
  ∀ τ : List ℕ → ℕ, gamePlay σ τ ∈ A

/-- Halbeisen 6.D.game_g_a. New: `τ` is a winning strategy for II in the game `G_A` when every play that
follows `τ` lies outside `A`. -/
def IsWinningForII (A : Set (ℕ → ℕ)) (τ : List ℕ → ℕ) : Prop :=
  ∀ σ : List ℕ → ℕ, gamePlay σ τ ∉ A

/-- Halbeisen 6.D.game_g_a. New: the game `G_A` is determined when one of the players has a winning
strategy in it. -/
def IsDetermined (A : Set (ℕ → ℕ)) : Prop :=
  (∃ σ : List ℕ → ℕ, IsWinningForI A σ) ∨ (∃ τ : List ℕ → ℕ, IsWinningForII A τ)

/-- Halbeisen 6.D.axiom_of_determinacy. New: the Axiom of Determinacy `AD` is the statement that every
game `G_A`, for `A` a set of sequences of natural numbers, is determined. It is a `Prop` and is never
assumed. -/
def AD : Prop :=
  ∀ A : Set (ℕ → ℕ), IsDetermined A

end Games

end Halbeisen
