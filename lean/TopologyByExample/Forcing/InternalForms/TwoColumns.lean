/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LindelofCones.Sentences
public import TopologyByExample.Forcing.Bridge.Basic
public import TopologyByExample.Forcing.Bridge.MillerPrinciplesCoding
public import TopologyByExample.Theorems.Consolidated.GeneralLayer025
import all TopologyByExample.Theorems.Consolidated.GeneralLayer025
import TopologyByExample.Forcing.InternalForms.Alephs
import TopologyByExample.Forcing.InternalForms.Codes

/-!
# The two-column principle in a transitive model

The two-column principle is the combinatorial principle which gives a copy of `βℕ` in each large
separable compact Hausdorff space. It asks for a linearly ordered set `I` of indices, an increasing
exhaustion of the power set of `ω` by small sets `C i`, and an independence property for two columns
of sets of natural numbers. We state it for a transitive model of ZFC, we express it by a closed
sentence of set theory, and we show that in the universe of all sets it has its usual meaning.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- The set `L` of pairs is a strict linear order of `I`. -/
@[expose] def IsLinearOrderOn (I L : ZFSet.{u}) : Prop :=
  (∀ i ∈ I, ZFSet.pair i i ∉ L) ∧
    (∀ i ∈ I, ∀ j ∈ I, ∀ k ∈ I, ZFSet.pair i j ∈ L → ZFSet.pair j k ∈ L → ZFSet.pair i k ∈ L) ∧
    ∀ i ∈ I, ∀ j ∈ I, i = j ∨ ZFSet.pair i j ∈ L ∨ ZFSet.pair j i ∈ L

/-- In the model `M` the pairs of an index `i` in `I` and a subset of the `i`-th set of the family
`C` of sets of sets of natural numbers can be coded by sets of natural numbers: a relation assigns
codes to all pairs, and different pairs have no common code. -/
@[expose] def IsCodedIn (M : Set ZFSet.{u}) [TransitiveModel M] (I C : ZFSet.{u}) : Prop :=
  ∃ e ∈ M, (∀ i ∈ I, ∀ s ∈ M, s ⊆ powersetIn M ZFSet.omega → (∀ E ∈ s, ZFSet.pair i E ∈ C) →
      ∃ z ∈ powersetIn M ZFSet.omega, ZFSet.pair (ZFSet.pair i s) z ∈ e) ∧
    ∀ i ∈ I, ∀ j ∈ I, ∀ s ∈ M, s ⊆ powersetIn M ZFSet.omega →
      ∀ t ∈ M, t ⊆ powersetIn M ZFSet.omega → ∀ z ∈ powersetIn M ZFSet.omega,
        ZFSet.pair (ZFSet.pair i s) z ∈ e → ZFSet.pair (ZFSet.pair j t) z ∈ e → i = j ∧ s = t

/-- The set `F` of sets of natural numbers is a proper filter in the model `M`. -/
@[expose] def IsProperFilterIn (M : Set ZFSet.{u}) [TransitiveModel M] (F : ZFSet.{u}) : Prop :=
  ZFSet.omega ∈ F ∧ (∀ X ∈ F, ∃ n ∈ ZFSet.omega, n ∈ X) ∧
    (∀ X ∈ F, ∀ Y ∈ powersetIn M ZFSet.omega, X ⊆ Y → Y ∈ F) ∧
    ∀ X ∈ F, ∀ Y ∈ F, ∃ Z ∈ F, Z ⊆ X ∧ Z ⊆ Y

/-- The property of two columns in the model `M`, for the set `I` with the strict order `L`. Let `A`
and `B` be families of sets of natural numbers, given by sets of pairs `(i, n)`, and let `F` be a
proper filter which contains each set that contains an entry of `A` or `B` cofinally often. Then a
function `u` from the power set of `ω` to `I` is such that, for all disjoint finite sets `X` and
`Y`, some number is in all entries of `A` at the values of `u` on `X` and in all entries of `B` at
the values of `u` on `Y`. -/
@[expose] def TwoColumnsIn (M : Set ZFSet.{u}) [TransitiveModel M] (I L : ZFSet.{u}) : Prop :=
  ∀ A ∈ M, ∀ B ∈ M, ∀ F ∈ M, F ⊆ powersetIn M ZFSet.omega → IsProperFilterIn M F →
    (∀ E ∈ powersetIn M ZFSet.omega, (∀ i ∈ I, ∃ j ∈ I, ZFSet.pair j i ∉ L ∧
      ((∀ n ∈ ZFSet.omega, ZFSet.pair j n ∈ A → n ∈ E) ∨
        ∀ n ∈ ZFSet.omega, ZFSet.pair j n ∈ B → n ∈ E)) → E ∈ F) →
    ∃ u ∈ M, ZFSet.IsFunc (powersetIn M ZFSet.omega) I u ∧
      ∀ X ∈ M, FinitePartIn M (powersetIn M ZFSet.omega) X →
      ∀ Y ∈ M, FinitePartIn M (powersetIn M ZFSet.omega) Y → (∀ x ∈ X, x ∉ Y) →
        ∃ n ∈ ZFSet.omega, (∀ x ∈ X, ∀ i ∈ I, ZFSet.pair x i ∈ u → ZFSet.pair i n ∈ A) ∧
          ∀ x ∈ Y, ∀ i ∈ I, ZFSet.pair x i ∈ u → ZFSet.pair i n ∈ B

/-- The two-column principle in the model `M`: there are a linearly ordered set `I` and a family
`C` of sets of sets of natural numbers, given by a set of pairs, such that each set of natural
numbers belongs to all late members of `C`, the subsets of the members of `C` are coded by sets of
natural numbers, and `I` has the property of two columns. -/
@[expose] def TwoColumnPrincipleIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ I ∈ M, ∃ L ∈ M, IsLinearOrderOn I L ∧ (∃ C ∈ M,
    (∀ E ∈ powersetIn M ZFSet.omega, ∃ i ∈ I, ∀ j ∈ I, ZFSet.pair j i ∉ L →
      ZFSet.pair j E ∈ C) ∧ IsCodedIn M I C) ∧ TwoColumnsIn M I L

section Syntax

open PureDelta0

private theorem order_def (I L : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ IsLinearOrderOn (ρ I) (ρ L)) :=
  (ball I (pair_mem 0 0 (L + 1)).not).and
    ((ball I (ball (I + 1) (ball (I + 2) ((pair_mem 2 1 (L + 3)).imp ((pair_mem 1 0 (L + 3)).imp
      (pair_mem 2 0 (L + 3))))))).and
    (ball I (ball (I + 1) ((eq 1 0).or ((pair_mem 1 0 (L + 2)).or (pair_mem 0 1 (L + 2)))))))

private def CodedAt (T : Set ZFSet.{u}) (p I C : ZFSet.{u}) : Prop :=
  ∃ e ∈ T, (∀ i ∈ I, ∀ s ∈ T, s ⊆ p → (∀ E ∈ s, ZFSet.pair i E ∈ C) →
      ∃ z ∈ p, ZFSet.pair (ZFSet.pair i s) z ∈ e) ∧
    ∀ i ∈ I, ∀ j ∈ I, ∀ s ∈ T, s ⊆ p → ∀ t ∈ T, t ⊆ p → ∀ z ∈ p,
      ZFSet.pair (ZFSet.pair i s) z ∈ e → ZFSet.pair (ZFSet.pair j t) z ∈ e → i = j ∧ s = t

private theorem codedAt_def (p I C : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ CodedAt T (ρ p) (ρ I) (ρ C)) :=
  .ex ((PureFormula.ball (I + 1) (.all ((subset 0 (p + 3)).imp
    ((ball 0 (pair_mem 2 0 (C + 4))).imp
      (bex (p + 3) (tripleMem 2 1 0 3)))).toPureFormula)).and
    (.ball (I + 1) (.ball (I + 2) (.all ((subset 0 (p + 4)).toPureFormula.imp
      (.all ((subset 0 (p + 5)).imp (ball (p + 5) ((tripleMem 4 2 0 5).imp ((tripleMem 3 1 0 5).imp
        ((eq 4 3).and (eq 2 1)))))).toPureFormula))))))

private def FilterAt (p w F : ZFSet.{u}) : Prop :=
  w ∈ F ∧ (∀ X ∈ F, ∃ n ∈ w, n ∈ X) ∧ (∀ X ∈ F, ∀ Y ∈ p, X ⊆ Y → Y ∈ F) ∧
    ∀ X ∈ F, ∀ Y ∈ F, ∃ Z ∈ F, Z ⊆ X ∧ Z ⊆ Y

private theorem filterAt_def (p w F : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ FilterAt (ρ p) (ρ w) (ρ F)) :=
  (mem w F).and ((ball F (bex (w + 1) (mem 0 1))).and
    ((ball F (ball (p + 1) ((subset 1 0).imp (mem 0 (F + 2))))).and
      (ball F (ball (F + 1) (bex (F + 2) ((subset 0 2).and (subset 0 1)))))))

private def LateAt (p w I L A B F : ZFSet.{u}) : Prop :=
  ∀ E ∈ p, (∀ i ∈ I, ∃ j ∈ I, ZFSet.pair j i ∉ L ∧
    ((∀ n ∈ w, ZFSet.pair j n ∈ A → n ∈ E) ∨ ∀ n ∈ w, ZFSet.pair j n ∈ B → n ∈ E)) → E ∈ F

private theorem lateAt_def (p w I L A B F : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    LateAt (ρ p) (ρ w) (ρ I) (ρ L) (ρ A) (ρ B) (ρ F)) :=
  ball p ((ball (I + 1) (bex (I + 2) ((pair_mem 0 1 (L + 3)).not.and
    ((ball (w + 3) ((pair_mem 1 0 (A + 4)).imp (mem 0 3))).or
      (ball (w + 3) ((pair_mem 1 0 (B + 4)).imp (mem 0 3))))))).imp (mem 0 (F + 1)))

private def IndependentAt (T : Set ZFSet.{u}) (p w I A B : ZFSet.{u}) : Prop :=
  ∃ u ∈ T, ZFSet.IsFunc p I u ∧ ∀ X ∈ T, (X ⊆ p ∧ ∃ n ∈ w, HasInjectionIn T X n) →
    ∀ Y ∈ T, (Y ⊆ p ∧ ∃ n ∈ w, HasInjectionIn T Y n) → (∀ x ∈ X, x ∉ Y) →
      ∃ n ∈ w, (∀ x ∈ X, ∀ i ∈ I, ZFSet.pair x i ∈ u → ZFSet.pair i n ∈ A) ∧
        ∀ x ∈ Y, ∀ i ∈ I, ZFSet.pair x i ∈ u → ZFSet.pair i n ∈ B

private theorem independentAt_def (p w I A B : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
      IndependentAt T (ρ p) (ρ w) (ρ I) (ρ A) (ρ B)) :=
  .ex ((isFunc (p + 1) (I + 1) 0).toPureFormula.and
    (.all ((PureFormula.finitePart 0 (p + 2) (w + 2)).imp
      (.all ((PureFormula.finitePart 0 (p + 3) (w + 3)).imp
        ((ball 1 (mem 0 1).not).imp (bex (w + 3)
          ((ball 2 (ball (I + 5) ((pair_mem 1 0 5).imp (pair_mem 0 2 (A + 6))))).and
            (ball 1 (ball (I + 5) ((pair_mem 1 0 5).imp
              (pair_mem 0 2 (B + 6)))))))).toPureFormula)))))

private def Statement (T : Set ZFSet.{u}) (_ _ p w : ZFSet.{u}) : Prop :=
  ∃ I ∈ T, ∃ L ∈ T, IsLinearOrderOn I L ∧ (∃ C ∈ T,
    (∀ E ∈ p, ∃ i ∈ I, ∀ j ∈ I, ZFSet.pair j i ∉ L → ZFSet.pair j E ∈ C) ∧ CodedAt T p I C) ∧
    ∀ A ∈ T, ∀ B ∈ T, ∀ F ∈ T, F ⊆ p → FilterAt p w F → LateAt p w I L A B F →
      IndependentAt T p w I A B

private theorem statement_def : PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
    Statement T (ρ 0) (ρ 1) (ρ 2) (ρ 3)) :=
  .ex (.ex ((order_def 1 0).toPureFormula.and ((PureFormula.ex
    ((ball 5 (bex 3 (ball 4 ((pair_mem 0 1 4).not.imp (pair_mem 0 2 3))))).toPureFormula.and
      (codedAt_def 5 2 0))).and (.all (.all (.all ((subset 0 7).toPureFormula.imp
        ((filterAt_def 7 8 0).toPureFormula.imp ((lateAt_def 7 8 4 3 2 1 0).toPureFormula.imp
          (independentAt_def 7 8 4 2 1))))))))))

/-- A closed sentence expressing the two-column principle in every transitive model. -/
theorem TwoColumnPrincipleIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ (M : Set ZFSet.{0}) [TransitiveModel M], Satisfies M φ ↔ TwoColumnPrincipleIn M := by
  obtain ⟨φ, h, hφ⟩ := PureFormula.exists_sentence_aleph2 statement_def
  exact ⟨φ, h, fun M _ ↦ hφ M⟩

end Syntax

section Universe

open Set UniverseCode CompactHausdorff.Cohen

private noncomputable abbrev R := nat.pow

private abbrev V := (Set.univ : Set ZFSet.{0})

variable {α : Type} {X L : ZFSet.{0}} (c : UniverseCode α X)

section Order

variable [LinearOrder α] (hL : ∀ a b : α, ZFSet.pair (c.enc a) (c.enc b) ∈ L ↔ a < b)

include hL

private theorem not_mem_iff {a b : α} : ZFSet.pair (c.enc b) (c.enc a) ∉ L ↔ a ≤ b :=
  (not_congr (hL b a)).trans not_lt

private theorem late_iff {C : ZFSet.{0}} :
    (∀ E ∈ powersetIn V ZFSet.omega, ∃ i ∈ X, ∀ j ∈ X, ZFSet.pair j i ∉ L → ZFSet.pair j E ∈ C) ↔
      ∀ E : Set ℕ, ∃ i : α, ∀ j ≥ i, E ∈ c.rel R C j :=
  R.all_iff.trans (forall_congr' fun _ ↦ c.ex_iff.trans (exists_congr fun _ ↦ c.all_iff.trans
    (forall_congr' fun _ ↦ imp_congr (not_mem_iff c hL) Iff.rfl)))

end Order

private theorem coded_iff {C : ZFSet.{0}} :
    IsCodedIn V X C ↔ Nonempty ((Σ i : α, Set (c.rel R C i)) ↪ Set ℕ) := by
  have hs {i : α} {s : Set (Set ℕ)} : (∀ E ∈ R.subsetCode s, ZFSet.pair (c.enc i) E ∈ C) ↔
      s ⊆ c.rel R C i := R.all_subset_iff
  constructor
  · rintro ⟨e, -, h₁, h₂⟩
    have h (x : Σ i : α, Set (c.rel R C i)) : ∃ z : Set ℕ,
        ZFSet.pair (ZFSet.pair (c.enc x.1) (R.subsetCode (Subtype.val '' x.2))) (R.enc z) ∈ e := by
      obtain ⟨z, hz, h⟩ := h₁ _ (c.mem x.1) (R.subsetCode (Subtype.val '' x.2))
        (mem_univ _) (R.subsetCode_subset _)
        (hs.mpr (by rintro _ ⟨E, -, rfl⟩; exact E.property))
      obtain ⟨z, rfl⟩ := (R.mem_iff z).mp hz
      exact ⟨z, h⟩
    choose f hf using h
    refine ⟨f, ?_⟩
    rintro ⟨i, s⟩ ⟨j, t⟩ he
    obtain ⟨hi, hst⟩ := h₂ _ (c.mem i) _ (c.mem j) _ (mem_univ _) (R.subsetCode_subset _) _
      (mem_univ _) (R.subsetCode_subset _) _ (R.mem _) (hf ⟨i, s⟩) (he ▸ hf ⟨j, t⟩)
    obtain rfl := c.inj hi
    obtain rfl := image_injective.mpr Subtype.val_injective (R.pow.inj hst)
    rfl
  · rintro ⟨f⟩
    let D := (c.pairs R.pow).pairs R
    let g (i : α) (s : Set (Set ℕ)) : Σ i : α, Set (c.rel R C i) := ⟨i, Subtype.val ⁻¹' s⟩
    let e := D.subsetCode {q | q.1.2 ⊆ c.rel R C q.1.1 ∧ q.2 = f (g q.1.1 q.1.2)}
    have he {i : α} {s : Set (Set ℕ)} {z : Set ℕ} :
        ZFSet.pair (ZFSet.pair (c.enc i) (R.subsetCode s)) (R.enc z) ∈ e ↔
          s ⊆ c.rel R C i ∧ z = f (g i s) := D.enc_mem (a := ((i, s), z))
    refine ⟨e, mem_univ _, c.all_iff.mpr fun i ↦ R.all_sub_iff.mpr fun s h ↦
      ⟨_, R.mem _, he.mpr ⟨hs.mp h, rfl⟩⟩, c.all_iff.mpr fun i ↦ c.all_iff.mpr fun j ↦
        R.all_sub_iff.mpr fun s ↦ R.all_sub_iff.mpr fun t ↦ R.all_iff.mpr fun z h h' ↦ ?_⟩
    obtain ⟨hs, rfl⟩ := he.mp h
    obtain ⟨ht, h⟩ := he.mp h'
    have h := f.injective h
    obtain rfl : i = j := congrArg Sigma.fst h
    have h := congrArg (Subtype.val '' ·) (eq_of_heq (Sigma.mk.inj h).2)
    simp only [Subtype.image_preimage_coe] at h
    rw [inter_eq_right.mpr hs, inter_eq_right.mpr ht] at h
    exact ⟨rfl, congrArg _ h⟩

/-- The conditions for the family of members of a proper filter. -/
private def IsProper (S : Set (Set ℕ)) : Prop :=
  Set.univ ∈ S ∧ (∀ X ∈ S, ∃ n, n ∈ X) ∧ (∀ X ∈ S, ∀ Y, X ⊆ Y → Y ∈ S) ∧
    ∀ X ∈ S, ∀ Y ∈ S, ∃ Z ∈ S, Z ⊆ X ∧ Z ⊆ Y

private theorem all_filter_iff {Q : Set (Set ℕ) → Prop} :
    (∀ S, IsProper S → Q S) ↔ ∀ F : Filter ℕ, F.NeBot → Q {A | A ∈ F} := by
  constructor
  · intro h F _
    exact h _ ⟨Filter.univ_mem, fun X hX ↦ Filter.nonempty_of_mem hX, fun X hX Y hY ↦
      Filter.mem_of_superset hX hY, fun X hX Y hY ↦
        ⟨_, Filter.inter_mem hX hY, inter_subset_left, inter_subset_right⟩⟩
  · rintro h S ⟨h₁, h₂, h₃, h₄⟩
    let F : Filter ℕ :=
      { sets := S
        univ_sets := h₁
        sets_of_superset := fun {A B} hA hB ↦ h₃ A hA B hB
        inter_sets := fun {A B} hA hB ↦
          let ⟨Z, hZ, hA', hB'⟩ := h₄ A hA B hB
          h₃ Z hZ _ (subset_inter hA' hB') }
    exact h F (Filter.forall_mem_nonempty_iff_neBot.mp fun X hX ↦ h₂ X hX)

private theorem proper_iff {S : Set (Set ℕ)} :
    IsProperFilterIn V (R.subsetCode S) ↔ IsProper S := by
  have hw : ZFSet.omega = R.enc Set.univ := by
    ext x
    exact (nat.mem_iff x).trans (by simp [nat.mem_subsetCode, UniverseCode.pow])
  refine and_congr ?_ (and_congr ?_ (and_congr ?_ ?_))
  · exact (congrArg (· ∈ R.subsetCode S) hw).to_iff.trans R.enc_mem
  · exact R.all_subset_iff.trans (forall₂_congr fun X _ ↦ nat.ex_iff.trans
      (exists_congr fun n ↦ nat.enc_mem))
  · exact R.all_subset_iff.trans (forall₂_congr fun X _ ↦ R.all_iff.trans
      (forall_congr' fun Y ↦ imp_congr nat.subsetCode_subset_iff R.enc_mem))
  · exact R.all_subset_iff.trans (forall₂_congr fun X _ ↦ R.all_subset_iff.trans
      (forall₂_congr fun Y _ ↦ R.ex_subset_iff.trans (exists_congr fun Z ↦ and_congr_right fun _ ↦
        and_congr nat.subsetCode_subset_iff nat.subsetCode_subset_iff)))

private theorem independent_iff {A B : ZFSet.{0}} {f : Set ℕ → α} :
    (∀ s ∈ V, FinitePartIn V (powersetIn V ZFSet.omega) s →
      ∀ t ∈ V, FinitePartIn V (powersetIn V ZFSet.omega) t → (∀ x ∈ s, x ∉ t) →
        ∃ n ∈ ZFSet.omega,
          (∀ x ∈ s, ∀ i ∈ X, ZFSet.pair x i ∈ R.graph c f → ZFSet.pair i n ∈ A) ∧
          ∀ x ∈ t, ∀ i ∈ X, ZFSet.pair x i ∈ R.graph c f → ZFSet.pair i n ∈ B) ↔
    ∀ F G : Finset (Set ℕ), Disjoint F G → ∃ n : ℕ,
      (∀ S ∈ F, n ∈ c.rel nat A (f S)) ∧ ∀ S ∈ G, n ∈ c.rel nat B (f S) := by
  have h {F : Finset (Set ℕ)} {A : ZFSet.{0}} {n : ℕ} :
      (∀ x ∈ R.subsetCode (F : Set (Set ℕ)), ∀ i ∈ X, ZFSet.pair x i ∈ R.graph c f →
        ZFSet.pair i (nat.enc n) ∈ A) ↔ ∀ S ∈ F, n ∈ c.rel nat A (f S) := by
    refine R.all_subset_iff.trans (forall₂_congr fun S _ ↦ c.all_iff.trans ?_)
    simp only [R.pair_mem_graph c, forall_eq']
    rfl
  refine R.all_finite_iff.trans (forall_congr' fun F ↦ R.all_finite_iff.trans
    (forall_congr' fun G ↦ imp_congr ?_ (nat.ex_iff.trans (exists_congr fun n ↦ and_congr h h))))
  rw [Finset.disjoint_left]
  exact R.all_subset_iff.trans (forall₂_congr fun S _ ↦ not_congr R.enc_mem)

private theorem columns_iff [LinearOrder α]
    (hL : ∀ a b : α, ZFSet.pair (c.enc a) (c.enc b) ∈ L ↔ a < b) :
    TwoColumnsIn V X L ↔ TwoColumns α := by
  refine c.all_rel_iff nat fun A ↦ c.all_rel_iff nat fun B ↦ ?_
  have hs {A : ZFSet.{0}} {j : α} {E : Set ℕ} :
      (∀ n ∈ ZFSet.omega, ZFSet.pair (c.enc j) n ∈ A → n ∈ R.enc E) ↔ c.rel nat A j ⊆ E :=
    nat.all_iff.trans (forall_congr' fun n ↦ imp_congr Iff.rfl nat.enc_mem)
  refine Iff.trans ?_ (all_filter_iff (Q := fun S ↦
    (∀ E : Set ℕ, (∀ i, ∃ j ≥ i, c.rel nat A j ⊆ E ∨ c.rel nat B j ⊆ E) → E ∈ S) →
      ∃ u : Set ℕ → α, ∀ F G : Finset (Set ℕ), Disjoint F G → ∃ n : ℕ,
        (∀ S ∈ F, n ∈ c.rel nat A (u S)) ∧ ∀ S ∈ G, n ∈ c.rel nat B (u S)))
  refine R.all_sub_iff.trans (forall_congr' fun S ↦ imp_congr proper_iff (imp_congr ?_ ?_))
  · exact R.all_iff.trans (forall_congr' fun E ↦ imp_congr (c.all_iff.trans
      (forall_congr' fun i ↦ c.ex_iff.trans (exists_congr fun j ↦
        and_congr (not_mem_iff c hL) (or_congr hs hs)))) R.enc_mem)
  · exact (R.ex_graph_iff c).trans (exists_congr fun f ↦ independent_iff c)

/-- In the universe of all sets the internal principle is the two-column principle. -/
theorem twoColumnPrincipleIn_univ_iff :
    TwoColumnPrincipleIn (Set.univ : Set ZFSet.{0}) ↔ Hypothesis := by
  constructor
  · rintro ⟨I, -, L, -, ⟨h₁, h₂, h₃⟩, ⟨C, -, hC, hc⟩, h⟩
    obtain ⟨α, ⟨c⟩⟩ := exists_type I
    let r (a b : α) : Prop := ZFSet.pair (c.enc a) (c.enc b) ∈ L
    have : IsStrictTotalOrder α r :=
      { irrefl := fun a ↦ h₁ _ (c.mem a)
        trans := fun a b d ↦ h₂ _ (c.mem a) _ (c.mem b) _ (c.mem d)
        trichotomous := fun a b h h' ↦ c.inj
          ((h₃ _ (c.mem a) _ (c.mem b)).resolve_right fun hh ↦ hh.elim h h') }
    classical
    let o : LinearOrder α := linearOrderOfSTO r
    have hL (a b : α) : ZFSet.pair (c.enc a) (c.enc b) ∈ L ↔ a < b := Iff.rfl
    exact ⟨α, o, c.rel R C, (late_iff c hL).mp hC, (coded_iff c).mp hc, (columns_iff c hL).mp h⟩
  · rintro ⟨α, o, C, hC, hc, h⟩
    obtain ⟨I, ⟨c⟩⟩ := exists_code α
    let L := (c.pairs c).subsetCode {p | p.1 < p.2}
    have hL (a b : α) : ZFSet.pair (c.enc a) (c.enc b) ∈ L ↔ a < b :=
      (c.pairs c).enc_mem (a := (a, b))
    refine ⟨I, mem_univ _, L, mem_univ _, ⟨c.all_iff.mpr fun a ↦ ?_, c.all_iff.mpr fun a ↦
      c.all_iff.mpr fun b ↦ c.all_iff.mpr fun d ↦ ?_, c.all_iff.mpr fun a ↦
        c.all_iff.mpr fun b ↦ ?_⟩, ?_, (columns_iff c hL).mpr h⟩
    · rw [hL]
      exact lt_irrefl a
    · rw [hL, hL, hL]
      exact lt_trans
    · rw [hL, hL, c.inj.eq_iff]
      exact (lt_trichotomy a b).imp_right (Or.imp_right id) |> or_left_comm.mp
    · exact (c.ex_rel_iff R (Q := fun C ↦ (∀ E, ∃ i, ∀ j ≥ i, E ∈ C j) ∧
        Nonempty ((Σ i, Set (C i)) ↪ Set ℕ)) fun z ↦
          and_congr (late_iff c hL) (coded_iff c)).mpr ⟨C, hC, hc⟩

end Universe

end TopologyByExample.Forcing
