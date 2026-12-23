/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.IdealForcing.Basic
public import TopologyByExample.Spaces.OmegaOne
public import Mathlib.SetTheory.Cardinal.Continuum
import TopologyByExample.Theorems.OrdinalCardinalities
import Mathlib.MeasureTheory.MeasurableSpace.Card

/-!
# Representing ideals as joins under CH

For an ideal that contains singletons, choose two disjoint sets meeting
every positive support from a prescribed family of size at most continuum.
The first meets every small Borel set countably. The Borel hulls of the restrictions
of the vertical ideals to those sets generate the whole sum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Function Topology TopologicalSpace MeasureTheory

namespace TopologyByExample.IdealForcing

open Cardinal hiding univ

noncomputable section

namespace Representation

variable {X Z : Type}

private theorem countable_union {I : Set (Set X)} (hi : IsSigmaIdealOn I)
    {S : Set (Set X)} (hc : S.Countable) (hs : S ⊆ I) : ⋃₀ S ∈ I := by
  obtain ⟨f, hf⟩ := (hc.insert ∅).exists_eq_range (insert_nonempty _ _)
  apply hi.2.2.1 _ (⋃ n, f n)
  · apply hi.2.2.2
    intro n
    have h : f n ∈ insert ∅ S := hf.symm ▸ mem_range_self n
    rcases h with he | h'
    · exact he.symm ▸ hi.1
    exact hs h'
  · rintro x ⟨s, hs', hx⟩
    have hm : s ∈ insert ∅ S := mem_insert_of_mem _ hs'
    rw [hf] at hm
    obtain ⟨n, rfl⟩ := hm
    exact mem_iUnion.mpr ⟨n, hx⟩

private theorem union {I : Set (Set X)} (hi : IsSigmaIdealOn I)
    {A B : Set X} (ha : A ∈ I) (hb : B ∈ I) : A ∪ B ∈ I := by
  have h : {A, B} ⊆ I := insert_subset ha (singleton_subset_iff.mpr hb)
  simpa using countable_union hi (show ({A, B} : Set (Set X)).Countable by simp) h

private theorem countable {I : Set (Set X)} (hi : IsSigmaIdealOn I)
    (hp : ∀ x, {x} ∈ I) {A : Set X} (ha : A.Countable) : A ∈ I := by
  have h := countable_union hi (ha.image fun x ↦ ({x} : Set X)) (by
    rintro _ ⟨x, _, rfl⟩
    exact hp x)
  simpa using h

private theorem enumerate {Y : Type} [Nonempty Y] (hc : continuum.{0} = aleph 1) (h : #Y ≤ 𝔠) :
    ∃ d : OmegaOne → Y, Surjective d := by
  have h' : #Y ≤ #OmegaOne := by rw [OrdinalCardinalities.omegaOne, ← hc]; exact h
  obtain ⟨e⟩ := h'
  exact ⟨invFun e, (leftInverse_invFun e.injective).surjective⟩

private theorem card_borel (Y : Type) [TopologicalSpace Y] [SecondCountableTopology Y]
    (S : Set (Set Y)) (hs : ∀ B ∈ S, IsBorelSet B) : #S ≤ 𝔠 := by
  let m := borel Y
  have : BorelSpace Y := ⟨rfl⟩
  have h : S ⊆ {B | MeasurableSet B} := fun B hB ↦ borel_iff.mp (hs B hB)
  apply (mk_le_mk_of_subset h).trans
  obtain ⟨g, hg, he⟩ := MeasurableSpace.CountablyGenerated.isCountablyGenerated (α := Y)
  change #{s : Set Y | @MeasurableSet Y m s} ≤ 𝔠
  rw [he]
  exact MeasurableSpace.cardinal_measurableSet_le_continuum
    (hg.le_aleph0.trans aleph0_lt_continuum.le)

private theorem two {I : Set (Set X)} (hi : IsSigmaIdealOn I)
    (hp : ∀ x, {x} ∈ I) {H N : Set X} (hh : H ∉ I) (hn : N ∈ I) :
    ∃ p : X × X, p.1 ≠ p.2 ∧ p.1 ∈ H \ N ∧ p.2 ∈ H \ N := by
  obtain ⟨x, hx, hxn⟩ := not_subset.mp (show ¬H ⊆ N from fun h ↦ hh (hi.2.2.1 _ _ hn h))
  obtain ⟨y, hy, hyn⟩ := not_subset.mp (show ¬H ⊆ N ∪ {x} from fun h ↦
    hh (hi.2.2.1 _ _ (union hi hn (hp x)) h))
  exact ⟨(x, y), fun he ↦ hyn (.inr he.symm), ⟨hx, hxn⟩, hy, fun h ↦ hyn (.inl h)⟩

variable {I : Set (Set X)} (hi : IsSigmaIdealOn I) (hp : ∀ x, {x} ∈ I)
    (H N : OmegaOne → Set X) (hh : ∀ a, H a ∉ I) (hn : ∀ a, N a ∈ I)

include hi hp hh hn in
private theorem choose_pair (a : OmegaOne) (old : ∀ b, b < a → X × X) :
    ∃ p : X × X, p.1 ≠ p.2 ∧ p.1 ∈ H a ∧ p.2 ∈ H a ∧
      (∀ b ≤ a, p.1 ∉ N b) ∧
      (∀ b (hb : b < a), p.1 ≠ (old b hb).2 ∧ p.2 ≠ (old b hb).1) := by
  have : Countable (Iic a) := OmegaOne.countable_Iic a
  have : Countable (Iio a) := OmegaOne.countable_Iio a
  let M := range fun b : Iic a ↦ N b
  let s := range fun b : Iio a ↦ (old b b.property).1
  let t := range fun b : Iio a ↦ (old b b.property).2
  have hm : ⋃₀ M ∈ I := countable_union hi (countable_range _) (by
    rintro _ ⟨b, rfl⟩
    exact hn b)
  have hs : s ∈ I := countable hi hp (countable_range _)
  have ht : t ∈ I := countable hi hp (countable_range _)
  obtain ⟨p, he, ⟨h₁, h₁'⟩, h₂, h₂'⟩ := two hi hp (hh a) (union hi hm (union hi hs ht))
  refine ⟨p, he, h₁, h₂, fun b hb h ↦ h₁' (.inl ⟨N b, ⟨⟨b, hb⟩, rfl⟩, h⟩), ?_⟩
  intro b hb
  exact ⟨fun h ↦ h₁' (.inr (.inr ⟨⟨b, hb⟩, h.symm⟩)),
    fun h ↦ h₂' (.inr (.inl ⟨⟨b, hb⟩, h.symm⟩))⟩

/-- Disjoint sets meeting every prescribed positive set, one of which has
countable trace on every member of the prescribed small family. -/
theorem hitting (hi : IsSigmaIdealOn I) (hp : ∀ x, {x} ∈ I)
    (HH NN : OmegaOne → Set X) (hH : ∀ a, HH a ∉ I) (hN : ∀ a, NN a ∈ I) :
    ∃ S T : Set X, Disjoint S T ∧
      (∀ a, (S ∩ HH a).Nonempty ∧ (T ∩ HH a).Nonempty) ∧
      ∀ a, (S ∩ NN a).Countable := by
  let p : OmegaOne → X × X :=
    wellFounded_lt.fix fun a old ↦ (choose_pair hi hp HH NN hH hN a old).choose
  have h (a : OmegaOne) : (p a).1 ≠ (p a).2 ∧ (p a).1 ∈ HH a ∧ (p a).2 ∈ HH a ∧
      (∀ b ≤ a, (p a).1 ∉ NN b) ∧
      ∀ b < a, (p a).1 ≠ (p b).2 ∧ (p a).2 ≠ (p b).1 := by
    rw [show p a = _ from WellFounded.fix_eq wellFounded_lt
      (fun c old ↦ (choose_pair hi hp HH NN hH hN c old).choose) a]
    exact (choose_pair hi hp HH NN hH hN a (fun b _ ↦ p b)).choose_spec
  refine ⟨range (fun a ↦ (p a).1), range (fun a ↦ (p a).2), ?_, ?_, ?_⟩
  · apply Set.disjoint_left.mpr
    rintro _ ⟨a, rfl⟩ ⟨b, he⟩
    rcases lt_trichotomy a b with ha | rfl | hb
    · exact ((h b).2.2.2.2 a ha).2 he
    · exact (h a).1 he.symm
    exact ((h a).2.2.2.2 b hb).1 he.symm
  · exact fun a ↦ ⟨⟨_, ⟨a, rfl⟩, (h a).2.1⟩, ⟨_, ⟨a, rfl⟩, (h a).2.2.1⟩⟩
  · intro a
    apply ((OmegaOne.countable_Iio a).image fun b ↦ (p b).1).mono
    rintro _ ⟨⟨b, rfl⟩, hx⟩
    exact ⟨b, lt_of_not_ge fun he ↦ (h b).2.2.2.1 a he hx, rfl⟩

variable [TopologicalSpace X] [TopologicalSpace Z]

/-- The Borel hull ideal obtained by testing the vertical ideals at points of S. -/
@[expose] def restricted (V : X → Set (Set Z)) (S : Set X) : Set (Set Z) :=
  {A | ∃ B, IsBorelSet B ∧ A ⊆ B ∧ ∀ x ∈ S, B ∈ V x}

/-- Borel hulls with small support for the given field of vertical ideals. -/
@[expose] def sumIdeal (I : Set (Set X)) (V : X → Set (Set Z)) : Set (Set Z) :=
  {A | ∃ B, IsBorelSet B ∧ A ⊆ B ∧ {x | B ∉ V x} ∈ I}

/-- The ideal generated by the union of the two ideals. -/
@[expose] def joinIdeal (J K : Set (Set Z)) : Set (Set Z) :=
  {A | ∃ B ∈ J, ∃ C ∈ K, A ⊆ B ∪ C}

omit [TopologicalSpace X] in
/-- Restricted tests give a Borel-generated σ-ideal. -/
theorem restricted_ideal {V : X → Set (Set Z)} (hv : ∀ x, IsSigmaIdealOn (V x))
    {S : Set X} (hs : S.Nonempty) : IsBorelSigmaIdeal (restricted V S) := by
  let := borel Z
  have : BorelSpace Z := ⟨rfl⟩
  refine ⟨⟨⟨∅, borel_iff.mpr MeasurableSet.empty, Subset.rfl, fun x _ ↦ (hv x).1⟩,
    ?_, ?_, ?_⟩, ?_⟩
  · obtain ⟨x, hx⟩ := hs
    rintro ⟨B, _, hb, h⟩
    exact (hv x).2.1 ((hv x).2.2.1 _ _ (h x hx) hb)
  · rintro A B ⟨C, hc, hbc, h⟩ hab
    exact ⟨C, hc, hab.trans hbc, h⟩
  · intro f h
    choose B hb hsub hB using h
    exact ⟨⋃ n, B n, borel_iff.mpr (MeasurableSet.iUnion fun n ↦ borel_iff.mp (hb n)),
      iUnion_mono hsub, fun x hx ↦ (hv x).2.2.2 B fun n ↦ hB n x hx⟩
  · rintro A ⟨B, hb, h, hd⟩
    exact ⟨B, hb, ⟨B, hb, Subset.rfl, hd⟩, h⟩

private theorem witnesses [SecondCountableTopology X] [SecondCountableTopology Z]
    (hc : continuum.{0} = aleph 1) (hI : IsBorelSigmaIdeal I) (hpt : ∀ x, {x} ∈ I)
    {V : X → Set (Set Z)} (hv : ∀ x, IsSigmaIdealOn (V x)) :
    ∃ S T : Set X, S.Nonempty ∧ T.Nonempty ∧ Disjoint S T ∧
      (∀ B : Set Z, IsBorelSet B → {x | B ∉ V x} ∉ I →
        (S ∩ {x | B ∉ V x}).Nonempty ∧ (T ∩ {x | B ∉ V x}).Nonempty) ∧
      ∀ A ∈ I, (S ∩ A).Countable := by
  let F := {B : Set Z | IsBorelSet B ∧ {x | B ∉ V x} ∉ I}
  let G := {A : Set X | IsBorelSet A ∧ A ∈ I}
  have hf : (univ : Set Z) ∈ F := by
    refine ⟨fun _ h _ _ ↦ h _ isOpen_univ, ?_⟩
    exact fun h ↦ hI.1.2.1 (hI.1.2.2.1 _ _ h fun x _ ↦ (hv x).2.1)
  have : Nonempty F := ⟨⟨univ, hf⟩⟩
  have : Nonempty G := ⟨⟨∅, fun _ h _ _ ↦ h _ isOpen_empty, hI.1.1⟩⟩
  obtain ⟨f, hF⟩ := enumerate hc (card_borel Z F fun _ h ↦ h.1)
  obtain ⟨g, hG⟩ := enumerate hc (card_borel X G fun _ h ↦ h.1)
  obtain ⟨S, T, hst, hh', hn'⟩ := hitting hI.1 hpt
    (fun a ↦ {x | (f a).val ∉ V x}) (fun a ↦ (g a).val)
    (fun a ↦ (f a).property.2) (fun a ↦ (g a).property.2)
  obtain ⟨a, _⟩ := hF ⟨univ, hf⟩
  refine ⟨S, T, (hh' a).1.mono inter_subset_left, (hh' a).2.mono inter_subset_left, hst,
    fun B hb hp' ↦ ?_, fun A ha ↦ ?_⟩
  · obtain ⟨b, h⟩ := hF ⟨B, hb, hp'⟩
    simpa only [h] using hh' b
  · obtain ⟨B, hb, hi', hs⟩ := hI.2 A ha
    obtain ⟨b, h⟩ := hG ⟨B, hb, hi'⟩
    have h' := hn' b
    rw [h] at h'
    exact h'.mono (inter_subset_inter_right _ hs)

variable [SecondCountableTopology X] [SecondCountableTopology Z] [T1Space X]

/-- Under CH the Borel hull of a sum of ideals on fibres of a continuous
map is a join of two restrictions. The support of a Borel set need not be Borel. -/
theorem sum_eq_join (hc : continuum.{0} = aleph 1) (hI : IsBorelSigmaIdeal I) (hpt : ∀ x, {x} ∈ I)
    {V : X → Set (Set Z)} (hv : ∀ x, IsSigmaIdealOn (V x))
    {π : Z → X} (hπ : Continuous π)
    (hmiss : ∀ x B, (∀ z ∈ B, π z ≠ x) → B ∈ V x) :
    ∃ S T : Set X, S.Nonempty ∧ T.Nonempty ∧ Disjoint S T ∧
      IsBorelSigmaIdeal (restricted V S) ∧ IsBorelSigmaIdeal (restricted V T) ∧
      sumIdeal I V = joinIdeal (restricted V S) (restricted V T) := by
  obtain ⟨S, T, hs, ht, hst, hit, small⟩ := witnesses hc hI hpt hv
  let := borel X
  let := borel Z
  have : BorelSpace X := ⟨rfl⟩
  have : BorelSpace Z := ⟨rfl⟩
  refine ⟨S, T, hs, ht, hst, restricted_ideal hv hs, restricted_ideal hv ht, ?_⟩
  ext A
  constructor
  · rintro ⟨B, hb, hsub, hB⟩
    let E := S ∩ {x | B ∉ V x}
    have he : MeasurableSet (π ⁻¹' E) := (small _ hB).measurableSet.preimage hπ.measurable
    refine ⟨B \ (π ⁻¹' E), ⟨_, borel_iff.mpr ((borel_iff.mp hb).diff he), Subset.rfl, ?_⟩,
      B ∩ (π ⁻¹' E), ⟨_, borel_iff.mpr ((borel_iff.mp hb).inter he), Subset.rfl, ?_⟩, ?_⟩
    · intro x hx
      by_cases h : B ∈ V x
      · exact (hv x).2.2.1 _ _ h sdiff_subset
      exact hmiss _ _ fun _ hz h' ↦ hz.2 (show _ ∈ E from h'.symm ▸ ⟨hx, h⟩)
    · intro x hx
      apply hmiss
      intro z hz he'
      have hn : π z ∈ S := (show π z ∈ E from hz.2).1
      exact Set.disjoint_left.mp hst (he' ▸ hn) hx
    · intro z hz
      exact (em (π z ∈ E)).symm.imp (And.intro (hsub hz)) (And.intro (hsub hz))
  · rintro ⟨B, ⟨B', hb, hB, hb'⟩, C, ⟨C', hc', hC, hC'⟩, hsub⟩
    have hf : {x | B' ∉ V x} ∈ I := by
      by_contra hn'
      obtain ⟨x, hx, hn''⟩ := (hit B' hb hn').1
      exact hn'' (hb' x hx)
    have hg : {x | C' ∉ V x} ∈ I := by
      by_contra hn'
      obtain ⟨x, hx, hn''⟩ := (hit C' hc' hn').2
      exact hn'' (hC' x hx)
    refine ⟨B' ∪ C', borel_iff.mpr ((borel_iff.mp hb).union (borel_iff.mp hc')),
      hsub.trans (union_subset_union hB hC), hI.1.2.2.1 _ _ (union hI.1 hf hg) ?_⟩
    intro x hx
    by_cases h : B' ∈ V x
    · exact .inr (fun h' ↦ hx (union (hv x) h h'))
    exact .inl h

/-- A vertical ideal testing the section above a single point. -/
@[expose] def vertical {Y : Type} (J : Set (Set Y)) (x : X) : Set (Set (X × Y)) :=
  {A | (fun y ↦ (x, y)) ⁻¹' A ∈ J}

omit [TopologicalSpace X] [SecondCountableTopology X] [T1Space X] in
private theorem vertical_ideal {Y : Type} {J : Set (Set Y)} (hj : IsSigmaIdealOn J)
    (x : X) : IsSigmaIdealOn (vertical J x) := by
  refine ⟨hj.1, hj.2.1, fun _ _ h h' ↦ hj.2.2.1 _ _ h (preimage_mono h'), ?_⟩
  intro f hf
  change (fun y ↦ (x, y)) ⁻¹' (⋃ i, f i) ∈ J
  rw [preimage_iUnion]
  exact hj.2.2.2 _ hf

/-- The Borel hull of an arbitrary Fubini product is a join of two
Borel-generated ideals each testing individual fibres. -/
theorem fubini_join {Y : Type} [TopologicalSpace Y] [SecondCountableTopology Y]
    {J : Set (Set Y)} (hc : continuum.{0} = aleph 1) (hI : IsBorelSigmaIdeal I) (hpt : ∀ x, {x} ∈ I)
    (hj : IsSigmaIdealOn J) :
    ∃ S T : Set X, S.Nonempty ∧ T.Nonempty ∧ Disjoint S T ∧
      IsBorelSigmaIdeal (restricted (vertical J) S) ∧
      IsBorelSigmaIdeal (restricted (vertical J) T) ∧
      sumIdeal I (vertical J) =
        joinIdeal (restricted (vertical J) S) (restricted (vertical J) T) := by
  apply sum_eq_join hc hI hpt (vertical_ideal hj) continuous_fst
  intro x B hb
  exact hj.2.2.1 _ _ hj.1 (fun y hy ↦ (hb (x, y) hy rfl).elim)

/-- Testing a set at a point gives the ideal of all sets missing that point. -/
@[expose] def atPoint (x : X) : Set (Set X) := {A | x ∉ A}

omit [TopologicalSpace X] [SecondCountableTopology X] [T1Space X] in
/-- Point avoidance is closed under subsets and countable unions. -/
theorem point_ideal (x : X) : IsSigmaIdealOn (atPoint x) := by
  refine ⟨id, fun h ↦ h (mem_univ _), fun _ _ h h' hx ↦ h (h' hx), ?_⟩
  intro f hf h
  obtain ⟨i, hi'⟩ := mem_iUnion.mp h
  exact hf i hi'

/-- Every positive Borel condition contains a positive singleton. -/
@[expose] def DensePoints (J : Set (Set X)) : Prop :=
  ∀ B : Set X, IsBorelSet B → B ∉ J → ∃ x ∈ B, {x} ∉ J

omit [SecondCountableTopology X] [T1Space X] in
/-- Every positive Borel set for a restriction of point tests contains a positive point. -/
theorem dense_points (S : Set X) : DensePoints (restricted atPoint S) := by
  intro B hb hp'
  by_contra h
  apply hp'
  refine ⟨B, hb, Subset.rfl, fun x hx hxb ↦ ?_⟩
  apply h
  refine ⟨x, hxb, ?_⟩
  rintro ⟨A, _, ha, hA⟩
  exact hA x hx (ha (mem_singleton x))

/-- Under CH every Borel-generated σ-ideal on a second-countable T₁ space
containing the singletons is the join of two Borel-generated σ-ideals
with dense positive singletons. -/
theorem atomic_join (hc : continuum.{0} = aleph 1) (hI : IsBorelSigmaIdeal I)
    (hpt : ∀ x, {x} ∈ I) :
    ∃ J K : Set (Set X), IsBorelSigmaIdeal J ∧ IsBorelSigmaIdeal K ∧
      DensePoints J ∧ DensePoints K ∧ I = joinIdeal J K := by
  have he : I = sumIdeal I atPoint := by
    ext A
    constructor
    · intro h
      obtain ⟨B, hb, hi', hs⟩ := hI.2 A h
      exact ⟨B, hb, hs, hI.1.2.2.1 _ _ hi' fun _ hx ↦ by_contra hx⟩
    rintro ⟨B, _, hs, h⟩
    exact hI.1.2.2.1 _ _ h fun x hx h' ↦ h' (hs hx)
  obtain ⟨S, T, _, _, _, hs, ht, he'⟩ := sum_eq_join hc hI hpt
    point_ideal continuous_id (fun x B h hx ↦ h x hx rfl)
  exact ⟨_, _, hs, ht, dense_points S, dense_points T, he.trans he'⟩

end Representation

end

end TopologyByExample.IdealForcing
