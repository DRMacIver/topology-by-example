/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Bridge.Basic
public import TopologyByExample.Forcing.Layer009
public import TopologyByExample.Theorems.CountableTightness.Families
import TopologyByExample.Forcing.InternalForms.Alephs
import TopologyByExample.Forcing.InternalForms.Codes
import TopologyByExample.Forcing.LindelofCones.Syntax

/-!
# Separated families in a transitive model

The two statements `CompactFamiliesPointed` and `UncoveredFamiliesSeparated` about families of
subsets of `ω₁` are stated here for transitive models of ZFC, and each is expressed by a closed
sentence of set theory. In the universe of all sets they have their usual meaning. Sequences are
functions which belong to the model.

The definitions take the class `T`, the ordinal `o` and the set `w` as parameters; they are used for
a transitive model, its first uncountable ordinal and the set of natural numbers.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- The members of `Z` which contain a given index form a base of a regular topology on `Z`. -/
@[expose] def RegularFamilyIn (o Z : ZFSet.{u}) : Prop :=
  (∀ z ∈ Z, z ⊆ o ∧ ∃ i ∈ z, i ∈ o) ∧
  (∀ z ∈ Z, ∀ i ∈ z, ∀ j ∈ z, ∃ k ∈ z, ∀ v ∈ Z, k ∈ v → i ∈ v ∧ j ∈ v) ∧
  ∀ z ∈ Z, ∀ i ∈ z, ∃ j ∈ z, ∀ y ∈ Z, i ∈ y ∨ ∃ k ∈ y, ∀ v ∈ Z, j ∈ v → k ∉ v

/-- In `T` there is a sequence of length `o` in `Z` each point of which has an index which belongs
to no earlier point. -/
@[expose] def LeftSeparatedIn (T : Set ZFSet.{u}) (o Z : ZFSet.{u}) : Prop :=
  ∃ x ∈ T, ZFSet.IsFunc o Z x ∧ ∀ a ∈ o, ∃ y ∈ Z, ZFSet.pair a y ∈ x ∧
    ∃ i ∈ y, ∀ b ∈ a, ∀ v ∈ Z, ZFSet.pair b v ∈ x → i ∉ v

/-- In `T` each cover of `X` by basic sets has a finite subcover. -/
@[expose] def CompactFamilyIn (T : Set ZFSet.{u}) (o w X : ZFSet.{u}) : Prop :=
  ∀ I ∈ T, I ⊆ o → (∀ c ∈ T, (c ⊆ I ∧ ∃ n ∈ w, HasInjectionIn T c n) → ∃ z ∈ X, ∀ i ∈ c, i ∉ z) →
    ∃ z ∈ X, ∀ i ∈ I, i ∉ z

/-- Some point of `X` is determined by a set of indices which is countable in `T`. -/
@[expose] def PointedFamilyIn (T : Set ZFSet.{u}) (w X : ZFSet.{u}) : Prop :=
  ∃ z ∈ X, ∃ c ∈ T, c ⊆ z ∧ HasInjectionIn T c w ∧ ∀ v ∈ X, c ⊆ v → v = z

/-- Every nonempty compact regular family in the model `M` is left-separated or has a point which is
determined by countably many indices. -/
@[expose] def CompactFamiliesPointedIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ X ∈ M, (∃ z ∈ X, z ⊆ aleph1In M) → RegularFamilyIn (aleph1In M) X →
    CompactFamilyIn M (aleph1In M) ZFSet.omega X →
      LeftSeparatedIn M (aleph1In M) X ∨ PointedFamilyIn M ZFSet.omega X

/-- In `T` each sequence in `X` has a convergent subsequence. -/
@[expose] def SequencesConvergeIn (T : Set ZFSet.{u}) (w X : ZFSet.{u}) : Prop :=
  ∀ s ∈ T, ZFSet.IsFunc w X s → ∃ A ∈ T, A ⊆ w ∧ (∀ n ∈ w, ∃ k ∈ A, n ∈ k) ∧
    ∃ z ∈ X, ∀ i ∈ z, ∃ n ∈ w, ∀ k ∈ A, n ∈ k → ∀ y ∈ X, ZFSet.pair k y ∈ s → i ∈ y

/-- In `T` the sets `X` and `J` form an uncovered family. -/
@[expose] def UncoveredFamilyIn (T : Set ZFSet.{u}) (o w X J : ZFSet.{u}) : Prop :=
  J ⊆ o ∧ RegularFamilyIn o X ∧ CompactFamilyIn T o w X ∧ SequencesConvergeIn T w X ∧
  ∀ c ∈ T, c ⊆ J → HasInjectionIn T c w → ∃ z ∈ X, (∃ i ∈ z, i ∈ J) ∧ ∀ i ∈ c, i ∉ z

/-- Every uncovered family in the model `M` is left-separated. -/
@[expose] def UncoveredFamiliesSeparatedIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ X ∈ M, ∀ J ∈ M, UncoveredFamilyIn M (aleph1In M) ZFSet.omega X J →
    LeftSeparatedIn M (aleph1In M) X

section Syntax

open PureDelta0

private theorem regular_def (o Z : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ RegularFamilyIn (ρ o) (ρ Z)) :=
  (ball Z ((subset 0 (o + 1)).and (bex 0 (mem 0 (o + 2))))).and
  ((ball Z (ball 0 (ball 1 (bex 2 (ball (Z + 4) ((mem 1 0).imp ((mem 3 0).and (mem 2 0)))))))).and
  (ball Z (ball 0 (bex 1 (ball (Z + 3) ((mem 2 0).or (bex 0 (ball (Z + 5)
    ((mem 3 0).imp (mem 1 0).not)))))))))

private theorem leftSeparated_def (o Z : ℕ) :
    PureFormula (fun (T : Set ZFSet.{u}) ρ ↦ LeftSeparatedIn T (ρ o) (ρ Z)) :=
  .ex ((isFunc (o + 1) (Z + 1) 0).and (ball (o + 1) (bex (Z + 2) ((pair_mem 1 0 2).and
    (bex 0 (ball 2 (ball (Z + 5) ((pair_mem 1 0 5).imp (mem 2 0).not)))))))).toPureFormula

private theorem compact_def (o w X : ℕ) :
    PureFormula (fun (T : Set ZFSet.{u}) ρ ↦ CompactFamilyIn T (ρ o) (ρ w) (ρ X)) :=
  .all ((subset 0 (o + 1)).toPureFormula.imp ((PureFormula.all
    (((subset 0 1).toPureFormula.and (PureFormula.bex (w + 2) (PureFormula.hasInjectionIn 1 0))).imp
      (bex (X + 2) (ball 1 (mem 0 1).not)).toPureFormula)).imp
        (bex (X + 1) (ball 1 (mem 0 1).not)).toPureFormula))

private theorem pointed_def (w X : ℕ) :
    PureFormula (fun (T : Set ZFSet.{u}) ρ ↦ PointedFamilyIn T (ρ w) (ρ X)) :=
  PureFormula.bex X (.ex ((subset 0 1).toPureFormula.and
    ((PureFormula.hasInjectionIn 0 (w + 2)).and
      (ball (X + 2) ((subset 1 0).imp (eq 0 2))).toPureFormula)))

private theorem sequences_def (w X : ℕ) :
    PureFormula (fun (T : Set ZFSet.{u}) ρ ↦ SequencesConvergeIn T (ρ w) (ρ X)) :=
  .all ((isFunc (w + 1) (X + 1) 0).toPureFormula.imp (.ex ((subset 0 (w + 2)).and
    ((ball (w + 2) (bex 1 (mem 1 0))).and
      (bex (X + 2) (ball 0 (bex (w + 4) (ball 3 ((mem 1 0).imp (ball (X + 6)
        ((pair_mem 1 0 6).imp (mem 3 0)))))))))).toPureFormula))

private theorem uncovered_def (o w X J : ℕ) :
    PureFormula (fun (T : Set ZFSet.{u}) ρ ↦ UncoveredFamilyIn T (ρ o) (ρ w) (ρ X) (ρ J)) :=
  (subset J o).toPureFormula.and ((regular_def o X).toPureFormula.and
    ((compact_def o w X).and ((sequences_def w X).and
    (PureFormula.all ((subset 0 (J + 1)).toPureFormula.imp
      ((PureFormula.hasInjectionIn 0 (w + 1)).imp
        (bex (X + 1) ((bex 0 (mem 0 (J + 3))).and
          (ball 1 (mem 0 1).not))).toPureFormula))))))

/-- A closed sentence says in every transitive model that nonempty compact regular families are
left-separated or have points which are determined by countably many indices. -/
theorem CompactFamiliesPointedIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ (M : Set ZFSet.{0}) [TransitiveModel M], Satisfies M φ ↔ CompactFamiliesPointedIn M := by
  obtain ⟨φ, h, hφ⟩ := PureFormula.exists_sentence_aleph1 (P := fun T o w ↦ ∀ X ∈ T,
    (∃ z ∈ X, z ⊆ o) → RegularFamilyIn o X → CompactFamilyIn T o w X →
      LeftSeparatedIn T o X ∨ PointedFamilyIn T w X)
    (.all ((bex 0 (subset 0 2)).toPureFormula.imp ((regular_def 1 0).toPureFormula.imp
      ((compact_def 1 2 0).imp ((leftSeparated_def 1 0).or (pointed_def 2 0))))))
  exact ⟨φ, h, fun M _ ↦ hφ M⟩

/-- A closed sentence says in every transitive model that uncovered families are left-separated. -/
theorem UncoveredFamiliesSeparatedIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ (M : Set ZFSet.{0}) [TransitiveModel M], Satisfies M φ ↔ UncoveredFamiliesSeparatedIn M := by
  obtain ⟨φ, h, hφ⟩ := PureFormula.exists_sentence_aleph1 (P := fun T o w ↦ ∀ Z ∈ T, ∀ J ∈ T,
    UncoveredFamilyIn T o w Z J → LeftSeparatedIn T o Z)
    (.all (.all ((uncovered_def 2 3 1 0).imp (leftSeparated_def 2 1))))
  exact ⟨φ, h, fun M _ ↦ hφ M⟩

end Syntax

section Universe

open Set UniverseCode

private noncomputable abbrev V := (univ : Set ZFSet.{0})

/-- The coding of countable ordinals. -/
private noncomputable abbrev W : UniverseCode OmegaOne (aleph1In V) :=
  UniverseCode.ord aleph1In_univ

/-- The coding of sets of countable ordinals. -/
private noncomputable abbrev F : UniverseCode (Set OmegaOne) (powersetIn V (aleph1In V)) := W.pow

/-- Quantification over the functions to a coded subset. -/
private theorem all_func_iff {α β : Type} {X Y : ZFSet.{0}} (d : UniverseCode β Y)
    (c : UniverseCode α X) {S : Set α} {P : ZFSet.{0} → Prop} :
    (∀ s ∈ V, ZFSet.IsFunc Y (c.subsetCode S) s → P s) ↔
      ∀ s : β → α, (∀ k, s k ∈ S) → P (d.graph c s) := by
  constructor
  · intro h s hs
    refine h _ (mem_univ _) ⟨fun z hz ↦ ?_, (d.isFunc_graph c s).2⟩
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp ((d.isFunc_graph c s).1 hz)
    obtain ⟨k, rfl⟩ := (d.mem_iff _).mp ha
    obtain ⟨b, rfl⟩ := (c.mem_iff _).mp hb
    exact ZFSet.pair_mem_prod.mpr ⟨ha, c.enc_mem.mpr ((d.pair_mem_graph c).mp hz ▸ hs k)⟩
  · intro h s _ hs
    have hs' : ZFSet.IsFunc Y X s := ⟨fun z hz ↦ by
      obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hs.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨ha, c.subsetCode_subset S hb⟩, hs.2⟩
    obtain ⟨f, rfl⟩ := ((d.maps c).mem_iff s).mp
      ((mem_funsIn (mem_univ _) (mem_univ _)).mpr ⟨mem_univ _, hs'⟩)
    refine h f fun k ↦ c.enc_mem.mp ?_
    rw [← d.apply_graph c]
    exact apply_mem_codomain hs (d.mem k)

/-- Quantification over the functions to a coded subset. -/
private theorem ex_func_iff {α β : Type} {X Y : ZFSet.{0}} (d : UniverseCode β Y)
    (c : UniverseCode α X) {S : Set α} {P : ZFSet.{0} → Prop} :
    (∃ s ∈ V, ZFSet.IsFunc Y (c.subsetCode S) s ∧ P s) ↔
      ∃ s : β → α, (∀ k, s k ∈ S) ∧ P (d.graph c s) := by
  have := (all_func_iff d c (S := S) (P := fun s ↦ ¬ P s)).not
  push Not at this
  exact this

/-- A statement on the value of a coded function. -/
private theorem all_value_iff {α β : Type} {X Y : ZFSet.{0}} (d : UniverseCode β Y)
    (c : UniverseCode α X) {S : Set α} {P : ZFSet.{0} → Prop}
    {s : β → α} (hs : ∀ k, s k ∈ S) {k : β} :
    (∀ y ∈ c.subsetCode S, ZFSet.pair (d.enc k) y ∈ d.graph c s → P y) ↔ P (c.enc (s k)) := by
  refine c.all_subset_iff.trans ⟨fun h ↦ h _ (hs k) ((d.pair_mem_graph c).mpr rfl), ?_⟩
  exact fun h a _ ha ↦ (d.pair_mem_graph c).mp ha ▸ h

/-- A statement on the value of a coded function. -/
private theorem ex_value_iff {α β : Type} {X Y : ZFSet.{0}} (d : UniverseCode β Y)
    (c : UniverseCode α X) {S : Set α} {P : ZFSet.{0} → Prop}
    {s : β → α} (hs : ∀ k, s k ∈ S) {k : β} :
    (∃ y ∈ c.subsetCode S, ZFSet.pair (d.enc k) y ∈ d.graph c s ∧ P y) ↔ P (c.enc (s k)) := by
  refine c.ex_subset_iff.trans ⟨fun ⟨a, _, ha, h⟩ ↦ (d.pair_mem_graph c).mp ha ▸ h, ?_⟩
  exact fun h ↦ ⟨_, hs k, (d.pair_mem_graph c).mpr rfl, h⟩

variable {Z : Set (Set OmegaOne)}

private theorem enc_mem_iff {i : OmegaOne} {z : Set OmegaOne} : W.enc i ∈ F.enc z ↔ i ∈ z :=
  W.enc_mem

private theorem all_enc_iff {z : Set OmegaOne} {P : ZFSet.{0} → Prop} :
    (∀ i ∈ F.enc z, P i) ↔ ∀ i ∈ z, P (W.enc i) := W.all_subset_iff

private theorem ex_enc_iff {z : Set OmegaOne} {P : ZFSet.{0} → Prop} :
    (∃ i ∈ F.enc z, P i) ↔ ∃ i ∈ z, P (W.enc i) := W.ex_subset_iff

private theorem avoid_iff {c : Set OmegaOne} :
    (∃ z ∈ F.subsetCode Z, ∀ i ∈ W.subsetCode c, i ∉ z) ↔ ∃ z ∈ Z, ∀ i ∈ c, i ∉ z := by
  simp only [F.ex_subset_iff, W.all_subset_iff, enc_mem_iff]

private theorem regular_iff :
    RegularFamilyIn (aleph1In V) (F.subsetCode Z) ↔ IsRegularFamily Z := by
  have h1 : (∀ z ∈ F.subsetCode Z, z ⊆ aleph1In V ∧ ∃ i ∈ z, i ∈ aleph1In V) ↔
      ∀ z ∈ Z, z.Nonempty := by
    refine F.all_subset_iff.trans (forall₂_congr fun z _ ↦ ?_)
    refine (and_iff_right (W.subsetCode_subset z)).trans (ex_enc_iff.trans ?_)
    exact ⟨fun ⟨i, hi, _⟩ ↦ ⟨i, hi⟩, fun ⟨i, hi⟩ ↦ ⟨i, hi, W.mem i⟩⟩
  have h2 : RegularFamilyIn (aleph1In V) (F.subsetCode Z) ↔ (∀ z ∈ Z, z.Nonempty) ∧
      (∀ z ∈ Z, ∀ i ∈ z, ∀ j ∈ z, ∃ k ∈ z, ∀ v ∈ Z, k ∈ v → i ∈ v ∧ j ∈ v) ∧
      ∀ z ∈ Z, ∀ i ∈ z, ∃ j ∈ z, ∀ y ∈ Z, i ∈ y ∨ ∃ k ∈ y, ∀ v ∈ Z, j ∈ v → k ∉ v := by
    rw [RegularFamilyIn, h1]
    simp only [F.all_subset_iff, all_enc_iff, ex_enc_iff, enc_mem_iff]
  exact h2.trans ⟨fun ⟨a, b, c⟩ ↦ ⟨a, b, c⟩, fun ⟨a, b, c⟩ ↦ ⟨a, b, c⟩⟩

private theorem leftSeparated_iff :
    LeftSeparatedIn V (aleph1In V) (F.subsetCode Z) ↔ HasLeftSeparated Z := by
  refine (ex_func_iff W F).trans (exists_congr fun x ↦ ?_)
  rw [forall_and]
  refine and_congr_right fun hx ↦ W.all_iff.trans (forall_congr' fun a ↦
    (ex_value_iff W F hx).trans (ex_enc_iff.trans (exists_congr fun i ↦ and_congr_right fun _ ↦
      all_mem_ord.trans (forall₂_congr fun b _ ↦ (all_value_iff W F hx).trans ?_))))
  rw [enc_mem_iff]

private theorem family_eq {X : ZFSet.{0}} (hX : ∀ z ∈ X, z ⊆ aleph1In V) :
    ∃ Z : Set (Set OmegaOne), F.subsetCode Z = X :=
  ⟨F.preim X, F.subsetCode_preim fun z hz ↦ mem_powersetIn_univ.mpr (hX z hz)⟩

private theorem compact_iff : CompactFamilyIn V (aleph1In V) ZFSet.omega (F.subsetCode Z) ↔
    ∀ I : Set OmegaOne, (∀ c : Finset OmegaOne, (c : Set OmegaOne) ⊆ I → ∃ z ∈ Z, ∀ i ∈ c, i ∉ z) →
      ∃ z ∈ Z, ∀ i ∈ I, i ∉ z := by
  refine W.all_sub_iff.trans (forall_congr' fun I ↦ imp_congr ?_ avoid_iff)
  constructor
  · intro h c hc
    have hf := W.finitePart_iff.mpr c.finite_toSet
    exact avoid_iff.mp (h _ (mem_univ _) ⟨W.subsetCode_subset_iff.mpr hc, hf.2⟩)
  · rintro h c - ⟨hc, hn⟩
    have hcW : c ⊆ aleph1In V := fun _ hx ↦ W.subsetCode_subset I (hc hx)
    rw [← W.subsetCode_preim hcW] at hc hn ⊢
    have hf : (W.preim c).Finite := W.finitePart_iff.mp ⟨W.subsetCode_subset _, hn⟩
    refine avoid_iff.mpr ?_
    simpa using h hf.toFinset (by simpa using W.subsetCode_subset_iff.mp hc)

private theorem pointed_iff : PointedFamilyIn V ZFSet.omega (F.subsetCode Z) ↔
    ∃ z ∈ Z, ∃ c ⊆ z, c.Countable ∧ ∀ v ∈ Z, c ⊆ v → v = z := by
  refine F.ex_subset_iff.trans (exists_congr fun z ↦ and_congr_right fun _ ↦ ?_)
  have h (c : Set OmegaOne) : (HasInjectionIn V (W.subsetCode c) ZFSet.omega ∧
      ∀ v ∈ F.subsetCode Z, W.subsetCode c ⊆ v → v = F.enc z) ↔
      c.Countable ∧ ∀ v ∈ Z, c ⊆ v → v = z :=
    and_congr W.countable_iff (F.all_subset_iff.trans (forall₂_congr fun v _ ↦
      imp_congr W.subsetCode_subset_iff F.inj.eq_iff))
  constructor
  · rintro ⟨c, -, hc, hr⟩
    have hcW : c ⊆ aleph1In V := fun _ hx ↦ W.subsetCode_subset z (hc hx)
    rw [← W.subsetCode_preim hcW] at hc hr
    exact ⟨_, W.subsetCode_subset_iff.mp hc, (h _).mp hr⟩
  · rintro ⟨c, hc, hr⟩
    exact ⟨_, mem_univ _, W.subsetCode_subset_iff.mpr hc, (h _).mpr hr⟩

/-- In the universe of all sets the internal statement says that nonempty compact regular families
are left-separated or have points which are determined by countably many indices. -/
theorem CompactFamiliesPointedIn.univ_iff :
    CompactFamiliesPointedIn (Set.univ : Set ZFSet.{0}) ↔ CompactFamiliesPointed := by
  constructor
  · intro h X ⟨z, hz⟩ hr hc
    exact (h _ (mem_univ _) ⟨_, F.enc_mem.mpr hz, W.subsetCode_subset z⟩ (regular_iff.mpr hr)
      (compact_iff.mpr hc)).imp leftSeparated_iff.mp pointed_iff.mp
  · intro h X _ ⟨z, hz, _⟩ hr hc
    obtain ⟨X, rfl⟩ := family_eq fun z hz ↦ (hr.1 z hz).1
    obtain ⟨z, hz, -⟩ := F.mem_subsetCode.mp hz
    exact (h X ⟨z, hz⟩ (regular_iff.mp hr) (compact_iff.mp hc)).imp leftSeparated_iff.mpr
      pointed_iff.mpr

private theorem sequences_iff : SequencesConvergeIn V ZFSet.omega (F.subsetCode Z) ↔
    ∀ s : ℕ → Set OmegaOne, (∀ k, s k ∈ Z) → ∃ A : Set ℕ, A.Infinite ∧
      ∃ z ∈ Z, ∀ i ∈ z, ∃ n, ∀ k ∈ A, n < k → i ∈ s k := by
  refine (all_func_iff nat F).trans (forall₂_congr fun s hs ↦ nat.ex_sub_iff.trans
    (exists_congr fun A ↦ and_congr ?_ ?_))
  · refine Iff.trans ?_ (forall_exists_lt_iff (P := (· ∈ A)))
    simp only [nat.all_iff, nat.ex_subset_iff, nat_mem_nat, and_comm]
  · simp only [F.ex_subset_iff, all_enc_iff, nat.ex_iff, nat.all_subset_iff,
      nat_mem_nat, all_value_iff nat F hs, enc_mem_iff]

private theorem uncovered_iff {J : Set OmegaOne} :
    UncoveredFamilyIn V (aleph1In V) ZFSet.omega (F.subsetCode Z) (W.subsetCode J) ↔
      IsUncoveredFamily Z J := by
  have h1 {c : Set OmegaOne} : (∃ z ∈ F.subsetCode Z, (∃ i ∈ z, i ∈ W.subsetCode J) ∧
      ∀ i ∈ W.subsetCode c, i ∉ z) ↔ ∃ z ∈ Z, (∃ i ∈ z, i ∈ J) ∧ ∀ i ∈ c, i ∉ z := by
    simp only [F.ex_subset_iff, ex_enc_iff, W.all_subset_iff, W.enc_mem, enc_mem_iff]
  have h2 : (∀ c ∈ V, c ⊆ W.subsetCode J → HasInjectionIn V c ZFSet.omega →
      ∃ z ∈ F.subsetCode Z, (∃ i ∈ z, i ∈ W.subsetCode J) ∧ ∀ i ∈ c, i ∉ z) ↔
      ∀ c ⊆ J, c.Countable → ∃ z ∈ Z, (∃ i ∈ z, i ∈ J) ∧ ∀ i ∈ c, i ∉ z := by
    constructor
    · exact fun h c hc hcc ↦ h1.mp (h _ (mem_univ _) (W.subsetCode_subset_iff.mpr hc)
        (W.countable_iff.mpr hcc))
    · intro h c _ hc hcc
      have hcW : c ⊆ aleph1In V := fun _ hx ↦ W.subsetCode_subset J (hc hx)
      rw [← W.subsetCode_preim hcW] at hc hcc ⊢
      exact h1.mpr (h _ (W.subsetCode_subset_iff.mp hc) (W.countable_iff.mp hcc))
  rw [UncoveredFamilyIn, and_iff_right (W.subsetCode_subset J), regular_iff, h2, compact_iff,
    sequences_iff]
  exact ⟨fun ⟨a, b, c, d⟩ ↦ ⟨a, b, c, d⟩, fun ⟨a, b, c, d⟩ ↦ ⟨a, b, c, d⟩⟩

/-- In the universe of all sets the internal statement says that uncovered families are
left-separated. -/
theorem UncoveredFamiliesSeparatedIn.univ_iff :
    UncoveredFamiliesSeparatedIn (Set.univ : Set ZFSet.{0}) ↔ UncoveredFamiliesSeparated := by
  constructor
  · exact fun h Z J hZ ↦ leftSeparated_iff.mp
      (h _ (mem_univ _) _ (mem_univ _) (uncovered_iff.mpr hZ))
  · intro h Z _ J _ hZ
    obtain ⟨Z, rfl⟩ := family_eq fun z hz ↦ (hZ.2.1.1 z hz).1
    rw [← W.subsetCode_preim hZ.1] at hZ
    exact leftSeparated_iff.mpr (h _ _ (uncovered_iff.mp hZ))

/-- If a countable transitive model of ZFC satisfies both internal statements, then the conjunction
of the two statements about families is consistent with ZFC. -/
theorem nonempty_consistentWithZFC_families
    (h : ∃ M : CTM.{0}, CompactFamiliesPointedIn M.carrier ∧
      UncoveredFamiliesSeparatedIn M.carrier) :
    Nonempty (ConsistentWithZFC (CompactFamiliesPointed ∧ UncoveredFamiliesSeparated)) := by
  obtain ⟨φ, hφ, hφM⟩ := CompactFamiliesPointedIn.exists_sentence
  obtain ⟨ψ, hψ, hψM⟩ := UncoveredFamiliesSeparatedIn.exists_sentence
  obtain ⟨M, hM, hM'⟩ := h
  have hs := (hφM M.carrier).mpr hM
  have hs' := (hψM M.carrier).mpr hM'
  exact ⟨ConsistentWithZFC.and
    ⟨φ, hφ, (hφM _).trans CompactFamiliesPointedIn.univ_iff, M, hs⟩
    ⟨ψ, hψ, (hψM _).trans UncoveredFamiliesSeparatedIn.univ_iff, M, hs'⟩ ⟨M, hs, hs'⟩⟩

end Universe

end TopologyByExample.Forcing
