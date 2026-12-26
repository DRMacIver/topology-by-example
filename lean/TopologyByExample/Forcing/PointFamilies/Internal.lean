/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Layer007
public import TopologyByExample.Forcing.Layer009
public import TopologyByExample.Forcing.Bridge.Basic
public import TopologyByExample.Theorems.PointFamilies.Principle
import TopologyByExample.Forcing.LindelofCones.Syntax
import TopologyByExample.Forcing.InternalForms.Codes

/-!
# Point families in a transitive model

We state for a transitive model of ZFC that every point family has an uncountable free set of
points, we express this by a closed sentence of set theory, and we show that in the universe of all
sets the statement has its usual meaning. A point is given by a set of pairs of natural numbers, and
a sequence of points by a function in the model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- Some row of `s` consists of numbers with the property `P`. -/
def NearIn (s : ZFSet.{u}) (P : ZFSet.{u} → Prop) : Prop :=
  ∃ m ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, ZFSet.pair m j ∈ s → P j

/-- In the model `M` the sets `T` and `F` form a point family. -/
structure IsPointFamilyIn (M : Set ZFSet.{u}) (T F : ZFSet.{u}) : Prop where
  subset : ∀ t ∈ T, t ⊆ ZFSet.prod ZFSet.omega ZFSet.omega
  subset_omega : ∀ A ∈ F, A ⊆ ZFSet.omega
  nonempty : ∃ t, t ∈ T
  antitone : ∀ t ∈ T, ∀ n ∈ ZFSet.omega, ∀ m ∈ n, ∀ j ∈ ZFSet.omega,
    ZFSet.pair n j ∈ t → ZFSet.pair m j ∈ t
  row_nonempty : ∀ t ∈ T, ∀ n ∈ ZFSet.omega, ∃ j ∈ ZFSet.omega, ZFSet.pair n j ∈ t
  cluster : ∀ s ∈ M, ZFSet.IsFunc ZFSet.omega T s → ∃ t ∈ T, ∀ n ∈ ZFSet.omega,
    ∀ i ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, i ∈ k ∧ ∃ x ∈ T, ZFSet.pair k x ∈ s ∧
      NearIn x fun j ↦ ZFSet.pair n j ∈ t
  separated : ∀ t ∈ T, ∃ n ∈ ZFSet.omega, ∃ A ∈ F, ∀ s ∈ T, NearIn s (· ∈ A) ∨
    NearIn s fun j ↦ ZFSet.pair n j ∉ t
  not_covered : ∀ a ∈ M, ZFSet.IsFunc ZFSet.omega F a → ∃ t ∈ T, ∀ i ∈ ZFSet.omega, ∀ A ∈ F,
    ZFSet.pair i A ∈ a → ¬ NearIn t (· ∈ A)

/-- Each point of `D` has a neighbourhood which contains no other point of `D`. -/
def IsFreeIn (D : ZFSet.{u}) : Prop :=
  ∀ t ∈ D, ∃ n ∈ ZFSet.omega, ∀ s ∈ D, NearIn s (fun j ↦ ZFSet.pair n j ∈ t) → s = t

/-- In the model `M` every point family has an uncountable free set of points. -/
def PointFamiliesFreeIn (M : Set ZFSet.{u}) : Prop :=
  ∀ T ∈ M, ∀ F ∈ M, IsPointFamilyIn M T F →
    ∃ D ∈ M, D ⊆ T ∧ ¬ IsCountableIn M D ∧ IsFreeIn D

section Syntax

open PureDelta0

/-- All members of some row of `s` have the property `P`. -/
def NearAt (w s : ZFSet.{u}) (P : ZFSet.{u} → Prop) : Prop :=
  ∃ m ∈ w, ∀ j ∈ w, ZFSet.pair m j ∈ s → P j

/-- `t` consists of pairs of members of `w`. -/
def PairsAt (w t : ZFSet.{u}) : Prop := ∀ z ∈ t, ∃ i ∈ w, ∃ j ∈ w, z = ZFSet.pair i j

/-- The set `T` consists of relations with nonempty decreasing rows, and each `t ∈ T` has a row and
a member of `F` such that each `s ∈ T` is near the member or near the complement of the row. -/
def BasicAt (w T F : ZFSet.{u}) : Prop :=
  (∀ t ∈ T, PairsAt w t) ∧ (∀ A ∈ F, A ⊆ w) ∧ (∃ t ∈ T, t = t) ∧
  (∀ t ∈ T, ∀ n ∈ w, ∀ m ∈ n, ∀ j ∈ w, ZFSet.pair n j ∈ t → ZFSet.pair m j ∈ t) ∧
  (∀ t ∈ T, ∀ n ∈ w, ∃ j ∈ w, ZFSet.pair n j ∈ t) ∧
  ∀ t ∈ T, ∃ n ∈ w, ∃ A ∈ F, ∀ s ∈ T, NearAt w s (· ∈ A) ∨ NearAt w s fun j ↦ ZFSet.pair n j ∉ t

/-- The pair `T`, `F` satisfies the basic conditions, sequences in `T` have cluster points in `T`,
and sequences in `F` miss a member of `T`. -/
def FamilyAt (M : Set ZFSet.{u}) (w T F : ZFSet.{u}) : Prop :=
  BasicAt w T F ∧
  (∀ s ∈ M, ZFSet.IsFunc w T s → ∃ t ∈ T, ∀ n ∈ w, ∀ i ∈ w, ∃ k ∈ w, i ∈ k ∧ ∃ x ∈ T,
    ZFSet.pair k x ∈ s ∧ NearAt w x fun j ↦ ZFSet.pair n j ∈ t) ∧
  ∀ a ∈ M, ZFSet.IsFunc w F a → ∃ t ∈ T, ∀ i ∈ w, ∀ A ∈ F, ZFSet.pair i A ∈ a →
    ¬ NearAt w t (· ∈ A)

private theorem nearAt_mem (w s A : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ NearAt (ρ w) (ρ s) (· ∈ ρ A)) :=
  bex w (ball (w + 1) ((pair_mem 1 0 (s + 2)).imp (mem 0 (A + 2))))

private theorem nearAt_row (w s n t : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ NearAt (ρ w) (ρ s) fun j ↦ ZFSet.pair (ρ n) j ∈ ρ t) :=
  bex w (ball (w + 1) ((pair_mem 1 0 (s + 2)).imp (pair_mem (n + 2) 0 (t + 2))))

private theorem nearAt_not (w s n t : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ NearAt (ρ w) (ρ s) fun j ↦ ZFSet.pair (ρ n) j ∉ ρ t) :=
  bex w (ball (w + 1) ((pair_mem 1 0 (s + 2)).imp (pair_mem (n + 2) 0 (t + 2)).not))

private theorem basicAt_def (w T F : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ BasicAt (ρ w) (ρ T) (ρ F)) :=
  (ball T (ball 0 (bex (w + 2) (bex (w + 3) (isPair 1 0 2))))).and
  ((ball F (subset 0 (w + 1))).and
  ((bex T (eq 0 0)).and
  ((ball T (ball (w + 1) (ball 0 (ball (w + 3)
    ((pair_mem 2 0 3).imp (pair_mem 1 0 3)))))).and
  ((ball T (ball (w + 1) (bex (w + 2) (pair_mem 1 0 2)))).and
  (ball T (bex (w + 1) (bex (F + 2) (ball (T + 3)
    ((nearAt_mem (w + 4) 0 1).or (nearAt_not (w + 4) 0 2 3))))))))))

theorem familyAt_def (w T F : ℕ) :
    PureFormula (fun (M : Set ZFSet.{u}) ρ ↦ FamilyAt M (ρ w) (ρ T) (ρ F)) :=
  (basicAt_def w T F).toPureFormula.and
  ((PureFormula.all ((isFunc (w + 1) (T + 1) 0).imp
    (bex (T + 1) (ball (w + 2) (ball (w + 3) (bex (w + 4) ((mem 1 0).and (bex (T + 5)
      ((pair_mem 1 0 5).and (nearAt_row (w + 6) 0 3 4))))))))).toPureFormula).and
  (PureFormula.all ((isFunc (w + 1) (F + 1) 0).imp
    (bex (T + 1) (ball (w + 2) (ball (F + 3) ((pair_mem 1 0 3).imp
      (nearAt_mem (w + 4) 2 0).not))))).toPureFormula))

/-- Each `t ∈ D` has a row which is near no other member of `D`. -/
def FreeAt (w D : ZFSet.{u}) : Prop :=
  ∀ t ∈ D, ∃ n ∈ w, ∀ s ∈ D, NearAt w s (fun j ↦ ZFSet.pair n j ∈ t) → s = t

theorem freeAt_def (w D : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ FreeAt (ρ w) (ρ D)) :=
  ball D (bex (w + 1) (ball (D + 2) ((nearAt_row (w + 3) 0 1 2).imp (eq 0 2))))

theorem familyAt_iff {M : Set ZFSet.{u}} {T F : ZFSet.{u}} :
    FamilyAt M ZFSet.omega T F ↔ IsPointFamilyIn M T F := by
  have h1 : (∀ t ∈ T, PairsAt ZFSet.omega t) ↔
      ∀ t ∈ T, t ⊆ ZFSet.prod ZFSet.omega ZFSet.omega :=
    forall₂_congr fun _ _ ↦ forall₂_congr fun _ _ ↦ ZFSet.mem_prod.symm
  have h2 : (∃ t ∈ T, t = t) ↔ ∃ t, t ∈ T := by simp
  exact ⟨fun ⟨⟨a, b, c, d, e, f⟩, g, h⟩ ↦ ⟨h1.mp a, b, h2.mp c, d, e, g, f, h⟩,
    fun ⟨a, b, c, d, e, g, f, h⟩ ↦ ⟨⟨h1.mpr a, b, h2.mpr c, d, e, f⟩, g, h⟩⟩

/-- A closed sentence says in every transitive model that point families have uncountable free
sets. -/
theorem PointFamiliesFreeIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ (M : Set ZFSet.{0}) [TransitiveModel M], Satisfies M φ ↔ PointFamiliesFreeIn M := by
  let P (M : Set ZFSet.{0}) (w : ZFSet.{0}) : Prop := ∀ T ∈ M, ∀ F ∈ M, FamilyAt M w T F →
    ∃ D ∈ M, D ⊆ T ∧ ¬ HasInjectionIn M D w ∧ FreeAt w D
  have hP : PureFormula fun M ρ ↦ P M (ρ 1) :=
    PureFormula.all (PureFormula.all ((familyAt_def 3 1 0).imp (PureFormula.ex
      ((subset 0 2).toPureFormula.and ((PureFormula.hasInjectionIn 0 4).not.and
        (freeAt_def 4 0).toPureFormula)))))
  obtain ⟨φ, h, hφ⟩ := PureFormula.exists_sentence_aleph1 (P := fun M _ w ↦ P M w) hP
  exact ⟨φ, h, fun M _ ↦ (hφ M).trans
    (forall₂_congr fun _ _ ↦ forall₂_congr fun _ _ ↦ imp_congr_left familyAt_iff)⟩

end Syntax

section Universe

open Set UniverseCode PointFamily

private noncomputable abbrev V := (univ : Set ZFSet.{0})

/-- The coding of points. -/
private noncomputable abbrev R :
    UniverseCode (Set (ℕ × ℕ)) (powersetIn V (ZFSet.prod ZFSet.omega ZFSet.omega)) :=
  (nat.pairs nat).pow

/-- The coding of sets of natural numbers. -/
private noncomputable abbrev N : UniverseCode (Set ℕ) (powersetIn V ZFSet.omega) := nat.pow

private theorem pair_mem_iff {t : Set (ℕ × ℕ)} {n j : ℕ} :
    ZFSet.pair (nat.enc n) (nat.enc j) ∈ R.enc t ↔ j ∈ row t n :=
  (nat.pairs nat).enc_mem (a := (n, j))

private theorem nearIn_iff {s : Set (ℕ × ℕ)} {P : ZFSet.{0} → Prop} :
    NearIn (R.enc s) P ↔ Near s {j | P (nat.enc j)} :=
  nat.ex_iff.trans (exists_congr fun _ ↦ nat.all_iff.trans
    (forall_congr' fun _ ↦ imp_congr_left pair_mem_iff))

private theorem near_row_iff {s t : Set (ℕ × ℕ)} {n : ℕ} :
    NearIn (R.enc s) (fun j ↦ ZFSet.pair (nat.enc n) j ∈ R.enc t) ↔ Near s (row t n) :=
  nearIn_iff.trans (by simp only [pair_mem_iff, ofPred_mem_eq])

private theorem near_mem_iff {s : Set (ℕ × ℕ)} {A : Set ℕ} :
    NearIn (R.enc s) (· ∈ N.enc A) ↔ Near s A :=
  nearIn_iff.trans (by
    have h : {j : ℕ | nat.enc j ∈ N.enc A} = A := Set.ext fun _ ↦ nat.enc_mem
    rw [h])

private theorem near_not_iff {s t : Set (ℕ × ℕ)} {n : ℕ} :
    NearIn (R.enc s) (fun j ↦ ZFSet.pair (nat.enc n) j ∉ R.enc t) ↔
      ∃ m, Disjoint (row s m) (row t n) :=
  nearIn_iff.trans (exists_congr fun _ ↦ by
    simp only [pair_mem_iff, disjoint_left, subset_def, mem_ofPred_eq])

/-- Functions from the natural numbers to a coded set. -/
private theorem all_seq_iff {α : Type} {X : ZFSet.{0}} (c : UniverseCode α X) {S : Set α}
    {P : ZFSet.{0} → Prop} :
    (∀ s ∈ V, ZFSet.IsFunc ZFSet.omega (c.subsetCode S) s → P s) ↔
      ∀ s : ℕ → α, (∀ k, s k ∈ S) → P (nat.graph c s) := by
  have hX : c.subsetCode S ⊆ X := fun x hx ↦ by
    obtain ⟨a, -, rfl⟩ := c.mem_subsetCode.mp hx
    exact c.mem a
  constructor
  · intro h s hs
    refine h _ (mem_univ _) ⟨fun z hz ↦ ?_, (nat.isFunc_graph c s).2⟩
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp ((nat.isFunc_graph c s).1 hz)
    obtain ⟨k, rfl⟩ := (nat.mem_iff _).mp ha
    rw [← apply_eq_of_mem (isFunction_of_isFunc (nat.isFunc_graph c s)) hz, nat.apply_graph]
    exact ZFSet.pair_mem_prod.mpr ⟨ha, c.enc_mem.mpr (hs k)⟩
  · intro h s _ hs
    have hs' : ZFSet.IsFunc ZFSet.omega X s := ⟨fun z hz ↦ by
      obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hs.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨ha, hX hb⟩, hs.2⟩
    obtain ⟨f, rfl⟩ := ((nat.maps c).mem_iff s).mp
      ((mem_funsIn (mem_univ _) (mem_univ _)).mpr ⟨mem_univ _, hs'⟩)
    refine h f fun k ↦ c.enc_mem.mp ?_
    rw [← nat.apply_graph c]
    exact apply_mem_codomain hs (nat.mem k)

private theorem pair_mem_graph {α : Type} {X : ZFSet.{0}} (c : UniverseCode α X) {s : ℕ → α}
    {k : ℕ} {a : α} : ZFSet.pair (nat.enc k) (c.enc a) ∈ nat.graph c s ↔ s k = a := by
  have hf := nat.isFunc_graph c s
  refine ⟨fun h ↦ c.inj ?_, ?_⟩
  · rw [← nat.apply_graph c]
    exact apply_eq_of_mem (isFunction_of_isFunc hf) h
  · rintro rfl
    rw [← nat.apply_graph c]
    exact pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ nat.mem k)

private theorem family_iff {T : Set (Set (ℕ × ℕ))} {F : Set (Set ℕ)} :
    IsPointFamilyIn V (R.subsetCode T) (N.subsetCode F) ↔ IsPointFamily T F := by
  have h0 : ∀ t ∈ R.subsetCode T, t ⊆ ZFSet.prod ZFSet.omega ZFSet.omega :=
    R.all_subset_iff.mpr fun t _ ↦ mem_powersetIn_univ.mp (R.mem t)
  have h1 : ∀ A ∈ N.subsetCode F, A ⊆ ZFSet.omega :=
    N.all_subset_iff.mpr fun A _ ↦ mem_powersetIn_univ.mp (N.mem A)
  have h2 : (∃ t, t ∈ R.subsetCode T) ↔ T.Nonempty :=
    ⟨fun ⟨t, ht⟩ ↦ let ⟨a, ha, _⟩ := R.mem_subsetCode.mp ht; ⟨a, ha⟩,
      fun ⟨a, ha⟩ ↦ ⟨_, R.enc_mem.mpr ha⟩⟩
  have h3 : (∀ t ∈ R.subsetCode T, ∀ n ∈ ZFSet.omega, ∀ m ∈ n, ∀ j ∈ ZFSet.omega,
      ZFSet.pair n j ∈ t → ZFSet.pair m j ∈ t) ↔ ∀ t ∈ T, Antitone (row t) := by
    refine R.all_subset_iff.trans (forall₂_congr fun t _ ↦ nat.all_iff.trans ?_)
    refine (forall_congr' fun n ↦ all_mem_nat.trans (forall₂_congr fun m _ ↦ nat.all_iff.trans
      (forall_congr' fun j ↦ imp_congr pair_mem_iff pair_mem_iff))).trans ?_
    exact ⟨fun h ↦ antitone_iff_forall_lt.mpr fun j i hji ↦ h i j hji, fun h _ _ hj ↦ h hj.le⟩
  have h4 : (∀ t ∈ R.subsetCode T, ∀ n ∈ ZFSet.omega, ∃ j ∈ ZFSet.omega, ZFSet.pair n j ∈ t) ↔
      ∀ t ∈ T, ∀ n, (row t n).Nonempty :=
    R.all_subset_iff.trans (forall₂_congr fun t _ ↦ nat.all_iff.trans (forall_congr' fun n ↦
      nat.ex_iff.trans (exists_congr fun j ↦ pair_mem_iff)))
  have h5 : (∀ s ∈ V, ZFSet.IsFunc ZFSet.omega (R.subsetCode T) s → ∃ t ∈ R.subsetCode T,
      ∀ n ∈ ZFSet.omega, ∀ i ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, i ∈ k ∧ ∃ x ∈ R.subsetCode T,
        ZFSet.pair k x ∈ s ∧ NearIn x fun j ↦ ZFSet.pair n j ∈ t) ↔
      ∀ s : ℕ → Set (ℕ × ℕ), (∀ k, s k ∈ T) →
        ∃ t ∈ T, ∀ n i, ∃ k, i < k ∧ Near (s k) (row t n) := by
    refine (all_seq_iff R).trans (forall₂_congr fun s hs ↦ R.ex_subset_iff.trans
      (exists_congr fun t ↦ and_congr_right fun _ ↦ nat.all_iff.trans (forall_congr' fun n ↦
        nat.all_iff.trans (forall_congr' fun i ↦ nat.ex_iff.trans (exists_congr fun k ↦
          and_congr nat_mem_nat (R.ex_subset_iff.trans ?_))))))
    simp only [pair_mem_graph, near_row_iff]
    exact ⟨fun ⟨x, _, h, hx⟩ ↦ h ▸ hx, fun h ↦ ⟨_, hs k, rfl, h⟩⟩
  have h6 : (∀ t ∈ R.subsetCode T, ∃ n ∈ ZFSet.omega, ∃ A ∈ N.subsetCode F, ∀ s ∈ R.subsetCode T,
      NearIn s (· ∈ A) ∨ NearIn s fun j ↦ ZFSet.pair n j ∉ t) ↔
      ∀ t ∈ T, ∃ n, ∃ A ∈ F, ∀ s ∈ T, Near s A ∨ ∃ m, Disjoint (row s m) (row t n) :=
    R.all_subset_iff.trans (forall₂_congr fun t _ ↦ nat.ex_iff.trans (exists_congr fun n ↦
      N.ex_subset_iff.trans (exists_congr fun A ↦ and_congr_right fun _ ↦
        R.all_subset_iff.trans (forall₂_congr fun s _ ↦ or_congr near_mem_iff near_not_iff))))
  have h7 : (∀ a ∈ V, ZFSet.IsFunc ZFSet.omega (N.subsetCode F) a → ∃ t ∈ R.subsetCode T,
      ∀ i ∈ ZFSet.omega, ∀ A ∈ N.subsetCode F, ZFSet.pair i A ∈ a → ¬ NearIn t (· ∈ A)) ↔
      ∀ A : ℕ → Set ℕ, (∀ i, A i ∈ F) → ∃ t ∈ T, ∀ i, ¬ Near t (A i) := by
    refine (all_seq_iff N).trans (forall₂_congr fun a ha ↦ R.ex_subset_iff.trans
      (exists_congr fun t ↦ and_congr_right fun _ ↦ nat.all_iff.trans (forall_congr' fun i ↦
        N.all_subset_iff.trans ?_)))
    simp only [pair_mem_graph, near_mem_iff]
    exact ⟨fun h ↦ h _ (ha i) rfl, fun h _ _ h' ↦ h' ▸ h⟩
  exact ⟨fun ⟨_, _, c, d, e, f, g, h⟩ ↦
      ⟨h2.mp c, h3.mp d, h4.mp e, h5.mp f, h6.mp g, h7.mp h⟩,
    fun ⟨c, d, e, f, g, h⟩ ↦
      ⟨h0, h1, h2.mpr c, h3.mpr d, h4.mpr e, h5.mpr f, h6.mpr g, h7.mpr h⟩⟩

private theorem free_iff {D : Set (Set (ℕ × ℕ))} : IsFreeIn (R.subsetCode D) ↔ IsFree D :=
  R.all_subset_iff.trans (forall₂_congr fun _ _ ↦ nat.ex_iff.trans (exists_congr fun _ ↦
    R.all_subset_iff.trans (forall₂_congr fun _ _ ↦ imp_congr near_row_iff R.inj.eq_iff)))

private theorem countable_iff {D : Set (Set (ℕ × ℕ))} :
    IsCountableIn V (R.subsetCode D) ↔ D.Countable := by
  rw [isCountableIn_univ_iff, R.card_subsetCode, Cardinal.mk_le_aleph0_iff, countable_coe_iff]

/-- In the universe of all sets the internal statement says that every point family has an
uncountable free set of points. -/
theorem PointFamiliesFreeIn.univ_iff :
    PointFamiliesFreeIn (Set.univ : Set ZFSet.{0}) ↔ PointFamiliesFree := by
  constructor
  · intro h T F hT
    obtain ⟨D, -, hD, hDc, hf⟩ := h _ (mem_univ _) _ (mem_univ _) (family_iff.mpr hT)
    obtain ⟨D, rfl⟩ := (R.pow.mem_iff D).mp (mem_powersetIn_univ.mpr fun x hx ↦ by
      obtain ⟨a, -, rfl⟩ := R.mem_subsetCode.mp (hD hx)
      exact R.mem a)
    exact ⟨D, fun t ht ↦ R.enc_mem.mp (hD (R.enc_mem.mpr ht)),
      fun hc ↦ hDc (countable_iff.mpr hc), free_iff.mp hf⟩
  · intro h T _ F _ hT
    obtain ⟨T, rfl⟩ := (R.pow.mem_iff T).mp (mem_powersetIn_univ.mpr fun t ht ↦
      mem_powersetIn_univ.mpr (hT.subset t ht))
    obtain ⟨F, rfl⟩ := (N.pow.mem_iff F).mp (mem_powersetIn_univ.mpr fun t ht ↦
      mem_powersetIn_univ.mpr (hT.subset_omega t ht))
    obtain ⟨D, hD, hDc, hf⟩ := h T F (family_iff.mp hT)
    refine ⟨R.subsetCode D, mem_univ _, fun x hx ↦ ?_, fun hc ↦ hDc (countable_iff.mp hc),
      free_iff.mpr hf⟩
    obtain ⟨a, ha, rfl⟩ := R.mem_subsetCode.mp hx
    exact R.enc_mem.mpr (hD ha)

/-- If a countable transitive model of ZFC satisfies the internal statement, then it is consistent
with ZFC that every point family has an uncountable free set of points. -/
noncomputable def consistentWithZFCPointFamiliesFree
    (h : ∃ M : CTM.{0}, PointFamiliesFreeIn M.carrier) : ConsistentWithZFC PointFamiliesFree where
  sentence := PointFamiliesFreeIn.exists_sentence.choose
  isSentence := PointFamiliesFreeIn.exists_sentence.choose_spec.1
  faithful := (PointFamiliesFreeIn.exists_sentence.choose_spec.2 _).trans
    PointFamiliesFreeIn.univ_iff
  model := h.imp fun M ↦ (PointFamiliesFreeIn.exists_sentence.choose_spec.2 M.carrier).mpr

end Universe

end TopologyByExample.Forcing
