/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaArity.Family
public import TopologyByExample.Theorems.AlphaArity.Order

/-!
# All possible patterns of α₄ in arbitrary products

A list of factors is an arbitrary function to a fixed index set V.
Repetitions and infinite index sets are allowed. The elementary conditions
on products of nonempty non-indiscrete α₄ spaces are exact under 𝔭 = 𝔠
for any nonempty V of cardinality at most the continuum. The realizing
spaces can be taken to lie in the fourth gap, each countable Hausdorff
and almost discrete.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Cardinal

namespace TopologyByExample.Alpha.Arity

open CardinalCharacteristics

/-! ## Distinct tags for repeated factors

Each factor has continuum many possible tags. A choice of one branch
per coordinate uses at most as many different tags for a given factor
as that factor has occurrences. Below the continuum these bounds are
attained simultaneously.
-/

section

variable {V J : Type} {D : Set (V → Cardinal.{0})}

private def copies (v : V) := {p : V × Set ℕ | p.1 = v}

private def tags (A : Set (V × Set ℕ)) (v : V) := {n | (v, n) ∈ A}

private def faces (D : Set (V → Cardinal.{0})) : Set (Set (V × Set ℕ)) :=
  {A | (fun v ↦ #(tags A v)) ∈ D}

private theorem hereditary (hd : IsLowerSet D) : IsLowerSet (faces D) := by
  intro B A hAB hB
  exact hd (show (fun v ↦ #(tags A v)) ≤ (fun v ↦ #(tags B v)) from
    fun _ ↦ mk_le_mk_of_subset fun _ h ↦ hAB h) hB

private theorem range_face (hd : IsLowerSet D) (f : J → V) (hf : multiplicity f ∈ D)
    (g : J → V × Set ℕ) (hg : ∀ j, g j ∈ copies (f j)) : range g ∈ faces D := by
  refine hd (show (fun v ↦ #(tags (range g) v)) ≤ multiplicity f from fun v ↦ ?_) hf
  let t (i : {j // f j = v}) := (g i.val).2
  refine (mk_le_mk_of_subset (show tags (range g) v ⊆ range t from ?_)).trans mk_range_le
  rintro n ⟨j, he⟩
  exact ⟨⟨j, (show (g j).1 = f j from hg j).symm.trans (congrArg Prod.fst he)⟩,
    congrArg Prod.snd he⟩

private theorem tagged (hj : #J < 𝔠) (hd : IsLowerSet D) (f : J → V) :
    Compatible (faces D) (copies ∘ f) ↔ multiplicity f ∈ D := by
  refine ⟨fun h ↦ ?_, range_face hd f⟩
  obtain ⟨e⟩ : #J ≤ #(Set ℕ) := hj.le.trans_eq mk_set_nat.symm
  let g j := (f j, e j)
  have hg := h g fun _ ↦ rfl
  refine hd (show multiplicity f ≤ fun v ↦ #(tags (range g) v) from fun v ↦ ?_) hg
  refine mk_le_of_injective (f := fun i : {j // f j = v} ↦
    (⟨e i.val, i.val, Prod.ext i.property rfl⟩ : tags (range g) v)) ?_
  exact fun _ _ h ↦ Subtype.ext (e.injective (congrArg Subtype.val h))

/-- Any downward closed collection of multiplicity vectors on a family
of at most continuum many spaces can be prescribed below the continuum,
provided one copy of each individual factor is allowed. -/
theorem realize_multiplicities (h : pseudoIntersectionNumber = 𝔠) [Nonempty V] (hv : #V ≤ 𝔠)
    (hd : IsLowerSet D) (hs : ∀ v, multiplicity (fun _ : Unit ↦ v) ∈ D) :
    ∃ (X : V → Type) (_ : ∀ v, TopologicalSpace (X v)), (∀ v, Witness (X v)) ∧
      ∀ (J : Type) (f : J → V), Outcome J (∀ j, X (f j)) (#J < 𝔠 ∧ multiplicity f ∈ D) := by
  have hk (p : V × Set ℕ) : {p} ∈ faces D := by
    have hr := range_face hd _ (hs p.1) (fun _ ↦ p) fun _ ↦ rfl
    exact (hereditary hd) (singleton_subset_iff.mpr (mem_range_self (f := fun _ : Unit ↦ p) ())) hr
  have h0 : ∅ ∈ faces D := (hereditary hd) (empty_subset _) (hk (Classical.arbitrary _))
  have hV : #(V × Set ℕ) ≤ 𝔠 := by
    rw [mk_prod, lift_id, lift_id, mk_set_nat]
    grw [hv]
    exact continuum_mul_self.le
  obtain ⟨X, t, hw, hp⟩ := realize_family h hV h0 (hereditary hd) hk
  have ha (v : V) : (copies v).Nonempty := ⟨(v, ∅), rfl⟩
  refine ⟨X ∘ copies, fun v ↦ t _, fun v ↦ hw _ (ha v), fun J f ↦ ?_⟩
  exact (hp J (copies ∘ f) (fun j ↦ ha _)).congr (and_congr_right fun hj ↦ tagged hj hd f)

end

/-! ## Exact classification -/

variable {V : Type} {Q : ∀ J : Type, (J → V) → Prop}

/-- The restrictions on a pattern of successful products. -/
structure Pattern (Q : ∀ J : Type, (J → V) → Prop) : Prop where
  /-- Each individual factor is allowed. -/
  singleton : ∀ v, Q Unit (fun _ ↦ v)
  /-- Decreasing the multiplicities preserves success. -/
  lower : ∀ (I J : Type) (f : I → V) (g : J → V),
    multiplicity f ≤ multiplicity g → Q J g → Q I f
  /-- Only products with fewer than continuum many factors can succeed. -/
  small : ∀ (J : Type) (f : J → V), Q J f → #J < 𝔠

private theorem four_of {k : Kind} {X : Type*} [TopologicalSpace X] (h : Space k X) :
    Space .four X := by
  rcases four_or_three h with rfl | h₃
  · exact h
  exact three_four h₃

/-- The restrictions for any of the five α-properties hold unconditionally
for arbitrary nonempty non-indiscrete factors having that property. -/
theorem pattern_of_products {X : V → Type*} [∀ v, TopologicalSpace (X v)]
    [∀ v, Nonempty (X v)] [∀ v, NontrivialTopology (X v)] {k : Kind}
    (hx : ∀ v, Space k (X v))
    (hp : ∀ (J : Type) (f : J → V), Space k (∀ j, X (f j)) ↔ Q J f) :
    Pattern Q := by
  refine ⟨fun v ↦ (hp _ _).mp ?_, fun I J f g h hg ↦ ?_, fun J f hf ↦ ?_⟩
  · exact (space_iff (Homeomorph.piUnique fun _ : Unit ↦ X v)).mpr (hx v)
  · exact (hp _ _).mp (of_larger_multiplicity h ((hp _ _).mpr hg))
  exact (small_of_four (four_of ((hp J f).mpr hf))).trans_le boundingNumber_le_continuum

private def hull (Q : ∀ J : Type, (J → V) → Prop) : Set (V → Cardinal.{0}) :=
  {m | ∃ (J : Type) (f : J → V), Q J f ∧ m ≤ multiplicity f}

private theorem hull_lower (Q : ∀ J : Type, (J → V) → Prop) : IsLowerSet (hull Q) := by
  rintro _ _ h ⟨J, f, hf, hle⟩
  exact ⟨J, f, hf, h.trans hle⟩

private theorem mem_hull (hp : Pattern Q) {J : Type} (f : J → V) :
    multiplicity f ∈ hull Q ↔ Q J f := by
  refine ⟨?_, fun h ↦ ⟨J, f, h, le_rfl⟩⟩
  rintro ⟨I, g, hg, hle⟩
  exact hp.lower J I f g hle hg

/-- The order and size restrictions are exact for α₄. Every permitted
pattern is simultaneously realized by sequentiality and both Fréchet
properties in the countable products, all of which have countable strong
fan tightness. -/
theorem classify (h : pseudoIntersectionNumber = 𝔠) [Nonempty V] (hv : #V ≤ 𝔠)
    (Q : ∀ J : Type, (J → V) → Prop) :
    (∃ (X : V → Type) (_ : ∀ v, TopologicalSpace (X v)), (∀ v, Witness (X v)) ∧
      ∀ (J : Type) (f : J → V), Outcome J (∀ j, X (f j)) (Q J f)) ↔ Pattern Q := by
  constructor
  · rintro ⟨X, t, hw, hs⟩
    have ha (v) := (hw v).almostDiscrete
    have ht (v) := (hw v).hausdorff
    have hn (v) : Nontrivial (X v) := AlmostDiscreteSpace.nontrivial
    exact pattern_of_products (X := X) (fun v ↦ (hw v).gap.1) fun J f ↦ (hs J f).four
  intro hp
  obtain ⟨X, t, hw, hs⟩ := realize_multiplicities h hv (hull_lower Q) fun v ↦
    (mem_hull hp _).mpr (hp.singleton v)
  refine ⟨X, t, hw, fun J f ↦ (hs J f).congr ?_⟩
  rw [mem_hull hp]
  exact and_iff_right_of_imp (hp.small J f)

/-- Any of the five α-properties of products of nonempty, non-indiscrete
spaces having that property can be modeled by α₄ on products of countable
Hausdorff almost discrete spaces in gap four. -/
theorem simulate (h : pseudoIntersectionNumber = 𝔠) [Nonempty V] (hv : #V ≤ 𝔠)
    {X : V → Type*} [∀ v, TopologicalSpace (X v)] [∀ v, Nonempty (X v)]
    [∀ v, NontrivialTopology (X v)] {k : Kind} (hx : ∀ v, Space k (X v)) :
    ∃ (Y : V → Type) (_ : ∀ v, TopologicalSpace (Y v)), (∀ v, Witness (Y v)) ∧
      ∀ (J : Type) (f : J → V), Outcome J (∀ j, Y (f j)) (Space k (∀ j, X (f j))) :=
  (classify h hv _).mpr (pattern_of_products hx fun _ _ ↦ Iff.rfl)

end TopologyByExample.Alpha.Arity
