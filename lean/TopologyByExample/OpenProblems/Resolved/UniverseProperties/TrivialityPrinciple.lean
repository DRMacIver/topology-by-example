/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Bridge.Basic
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Definitions
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.TrivialAutomorphismsTowers
import TopologyByExample.Forcing.InternalForms.Alephs
import TopologyByExample.Forcing.InternalForms.Codes
import TopologyByExample.OpenProblems.Resolved.Helpers.OcaTrivial

/-!
# Trivial automorphisms in a transitive model

The principle `AutomorphismsInduced` says that every automorphism of `P(ℕ)/Fin` is induced, modulo
finite sets, by a relation with finite rows. It implies that all autohomeomorphisms of the remainder
`βℕ \ ℕ` are trivial. We state it for a transitive model of ZFC, express it by a closed sentence of
set theory, and show that the sentence read in the universe says exactly that.

The last theorem is the way in which the principle is proved in a forcing extension. If a set codes
a tower, then its image under an automorphism codes the image of the tower. So no automorphism has
a tower which is coded by a set and whose image is coded by none.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Set Filter

namespace TopologyByExample

namespace TrivialAutomorphisms

open OpenProblems.Solutions.OcaTrivial

/-- Every automorphism of `P(ℕ)/Fin` is induced by a relation with finite rows. -/
@[expose] def AutomorphismsInduced : Prop :=
  ∀ Φ : Set ℕ → Set ℕ, LiftedAut Φ →
    ∃ g : ℕ → Set ℕ, (∀ m, (g m).Finite) ∧ ∀ X, addMap g X =* Φ X

/-- If the automorphisms of `P(ℕ)/Fin` are induced by relations with finite rows, then all
autohomeomorphisms of `βℕ \ ℕ` are trivial. -/
theorem AutomorphismsInduced.tr (h : AutomorphismsInduced) : UniverseProperty.Tr := fun g ↦
  let ⟨r, hr, hg⟩ := h _ (liftedAut_phiOf g)
  isTrivial_of_addMap g r hr hg

/-- The image of a set which codes a tower codes the image of the tower. -/
theorem Codes.image {Φ : Set ℕ → Set ℕ} (hΦ : LiftedHom Φ) {X : Set ℕ} {T : Set Cond}
    (h : Codes X T) (hT : ∀ t ∈ T, t.2 ⊆ t.1) :
    Codes (Φ X) ((fun t ↦ (Φ t.1, Φ t.2)) '' T) := by
  rintro _ ⟨t, ht, rfl⟩
  have h1 : X ∩ t.1 =* t.2 := by
    rw [almostEq_iff_eventually]
    filter_upwards [h t ht] with n h1
    rw [mem_inter_iff]
    exact ⟨fun h2 ↦ (h1 h2.2).mp h2.1, fun h2 ↦ ⟨(h1 (hT t ht h2)).mpr h2, hT t ht h2⟩⟩
  have h2 := (hΦ.inter X t.1).symm.trans (hΦ.congr h1)
  filter_upwards [almostEq_iff_eventually.mp h2] with n h2 h3
  rw [← h2, mem_inter_iff, and_iff_left h3]

/-- The clauses of a lifted automorphism in the form used inside models. -/
private theorem liftedAut_iff {Φ : Set ℕ → Set ℕ} : LiftedAut Φ ↔
    (∀ x y z, ((∀ n, n ∈ z ↔ n ∈ x ∨ n ∈ y) → Φ z =* Φ x ∪ Φ y) ∧
      ((∀ n, n ∈ z ↔ n ∈ x ∧ n ∈ y) → Φ z =* Φ x ∩ Φ y)) ∧
    (∀ x y, (∀ n, n ∈ y ↔ n ∉ x) → Φ y =* (Φ x)ᶜ) ∧
    (∀ x, x =* ∅ ↔ Φ x =* ∅) ∧ ∀ y, ∃ x, Φ x =* y := by
  have hfin {A : Set ℕ} : A =* ∅ ↔ A.Finite :=
    ⟨fun h ↦ h.finite_of_finite finite_empty, fun h ↦ .of_finite h finite_empty⟩
  simp only [hfin]
  constructor
  · intro h
    refine ⟨fun x y z ↦ ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩, fun x y hy ↦ ?_,
      fun x ↦ ⟨h.finite x, h.injective x⟩, h.surjective⟩
    · obtain rfl : z = x ∪ y := Set.ext hz
      exact h.union x y
    · obtain rfl : z = x ∩ y := Set.ext hz
      exact h.inter x y
    · obtain rfl : y = xᶜ := Set.ext hy
      refine (h.compl x).trans (h.univ_cofinite.subset fun n hn ↦ ?_)
      simp only [mem_symmDiff, Set.mem_sdiff, mem_compl_iff] at hn ⊢
      tauto
  · rintro ⟨h1, h2, h3, h4⟩
    have hu : (Φ univ)ᶜ.Finite := by
      have h5 : Φ univ =* (Φ ∅)ᶜ := h2 ∅ univ (by simp)
      refine (Set.Finite.union h5 ((h3 ∅).mp finite_empty)).subset fun n hn ↦ ?_
      simp only [mem_union, mem_symmDiff, mem_compl_iff] at hn ⊢
      tauto
    refine ⟨⟨fun x y ↦ (h1 x y _).1 fun _ ↦ Iff.rfl, fun x y ↦ (h1 x y _).2 fun _ ↦ Iff.rfl,
      fun x ↦ (h2 x _ fun _ ↦ Iff.rfl).trans (hu.subset fun n hn ↦ ?_),
      fun x ↦ (h3 x).mp⟩, hu, fun x ↦ (h3 x).mpr, h4⟩
    simp only [mem_symmDiff, Set.mem_sdiff, mem_compl_iff] at hn ⊢
    tauto

end TrivialAutomorphisms

namespace Forcing

open TransitiveModel

/-- The function `F` from `p`, the power set of `w = ω`, to itself lifts an automorphism of the
Boolean algebra of the members of `p` modulo finite sets. -/
@[expose] def LiftsAut (p w F : ZFSet.{u}) : Prop :=
  (∀ x ∈ p, ∀ y ∈ p, ∀ z ∈ p, ∀ x' ∈ p, ∀ y' ∈ p, ∀ z' ∈ p,
    ZFSet.pair x x' ∈ F → ZFSet.pair y y' ∈ F → ZFSet.pair z z' ∈ F →
    ((∀ n ∈ w, n ∈ z ↔ n ∈ x ∨ n ∈ y) →
      ∃ k ∈ w, ∀ n ∈ w, k ∈ n → (n ∈ z' ↔ n ∈ x' ∨ n ∈ y')) ∧
    ((∀ n ∈ w, n ∈ z ↔ n ∈ x ∧ n ∈ y) →
      ∃ k ∈ w, ∀ n ∈ w, k ∈ n → (n ∈ z' ↔ n ∈ x' ∧ n ∈ y'))) ∧
  (∀ x ∈ p, ∀ x' ∈ p, ∀ y ∈ p, ∀ y' ∈ p, ZFSet.pair x x' ∈ F → ZFSet.pair y y' ∈ F →
    (∀ n ∈ w, n ∈ y ↔ n ∉ x) → ∃ k ∈ w, ∀ n ∈ w, k ∈ n → (n ∈ y' ↔ n ∉ x')) ∧
  (∀ x ∈ p, ∀ x' ∈ p, ZFSet.pair x x' ∈ F →
    ((∃ k ∈ w, ∀ n ∈ w, k ∈ n → n ∉ x) ↔ ∃ k ∈ w, ∀ n ∈ w, k ∈ n → n ∉ x')) ∧
  ∀ y ∈ p, ∃ x ∈ p, ∃ x' ∈ p, ZFSet.pair x x' ∈ F ∧
    ∃ k ∈ w, ∀ n ∈ w, k ∈ n → (n ∈ x' ↔ n ∈ y)

/-- The relation `G` on `w = ω` has finite rows and induces the function `F` modulo finite
sets. -/
@[expose] def InducesMap (p w F G : ZFSet.{u}) : Prop :=
  (∀ m ∈ w, ∃ k ∈ w, ∀ n ∈ w, k ∈ n → ZFSet.pair m n ∉ G) ∧
  ∀ x ∈ p, ∀ x' ∈ p, ZFSet.pair x x' ∈ F →
    ∃ k ∈ w, ∀ n ∈ w, k ∈ n → ((∃ m ∈ x, ZFSet.pair m n ∈ G) ↔ n ∈ x')

/-- In the model `M` every automorphism of the subsets of `ω` modulo finite sets is induced by a
relation with finite rows. -/
@[expose] def AutomorphismsInducedIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ F ∈ M, ZFSet.IsFunc (powersetIn M ZFSet.omega) (powersetIn M ZFSet.omega) F →
    LiftsAut (powersetIn M ZFSet.omega) ZFSet.omega F →
    ∃ G ∈ M, G ⊆ ZFSet.prod ZFSet.omega ZFSet.omega ∧
      InducesMap (powersetIn M ZFSet.omega) ZFSet.omega F G

section Syntax

open PureDelta0

private theorem liftsAut_def : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    LiftsAut (ρ 3) (ρ 4) (ρ 0)) :=
  (ball 3 (ball 4 (ball 5 (ball 6 (ball 7 (ball 8 ((pair_mem 5 2 6).imp ((pair_mem 4 1 6).imp
    ((pair_mem 3 0 6).imp
      (((ball 10 ((mem 0 4).iff ((mem 0 6).or (mem 0 5)))).imp
        (bex 10 (ball 11 ((mem 1 0).imp ((mem 0 2).iff ((mem 0 4).or (mem 0 3))))))).and
      ((ball 10 ((mem 0 4).iff ((mem 0 6).and (mem 0 5)))).imp
        (bex 10 (ball 11 ((mem 1 0).imp
          ((mem 0 2).iff ((mem 0 4).and (mem 0 3))))))))))))))))).and
  ((ball 3 (ball 4 (ball 5 (ball 6 ((pair_mem 3 2 4).imp ((pair_mem 1 0 4).imp
    ((ball 8 ((mem 0 2).iff (mem 0 4).not)).imp
      (bex 8 (ball 9 ((mem 1 0).imp ((mem 0 2).iff (mem 0 4).not))))))))))).and
  ((ball 3 (ball 4 ((pair_mem 1 0 2).imp
    ((bex 6 (ball 7 ((mem 1 0).imp (mem 0 3).not))).iff
      (bex 6 (ball 7 ((mem 1 0).imp (mem 0 2).not))))))).and
  (ball 3 (bex 4 (bex 5 ((pair_mem 1 0 3).and
    (bex 7 (ball 8 ((mem 1 0).imp ((mem 0 2).iff (mem 0 4)))))))))))

private theorem inducesMap_def : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    InducesMap (ρ 4) (ρ 5) (ρ 1) (ρ 0)) :=
  (ball 5 (bex 6 (ball 7 ((mem 1 0).imp (pair_mem 2 0 3).not)))).and
  (ball 4 (ball 5 ((pair_mem 1 0 3).imp (bex 7 (ball 8 ((mem 1 0).imp
    ((bex 3 (pair_mem 0 1 5)).iff (mem 0 2))))))))

private theorem statement_def : PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
    ∀ F ∈ T, ZFSet.IsFunc (ρ 2) (ρ 2) F → LiftsAut (ρ 2) (ρ 3) F →
      ∃ G ∈ T, G ⊆ ZFSet.prod (ρ 3) (ρ 3) ∧ InducesMap (ρ 2) (ρ 3) F G) :=
  .all (.imp (isFunc 3 3 0).toPureFormula (.imp liftsAut_def.toPureFormula
    (.ex ((subsetProd 0 5 5).and inducesMap_def).toPureFormula)))

/-- A closed sentence expressing in every transitive model that the automorphisms of the subsets of
`ω` modulo finite sets are induced by relations with finite rows. -/
theorem AutomorphismsInducedIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ (M : Set ZFSet.{0}) [TransitiveModel M],
      Satisfies M φ ↔ AutomorphismsInducedIn M := by
  obtain ⟨φ, h, hφ⟩ := PureFormula.exists_sentence_aleph2
    (P := fun T _ _ p w ↦ ∀ F ∈ T, ZFSet.IsFunc p p F → LiftsAut p w F →
      ∃ G ∈ T, G ⊆ ZFSet.prod w w ∧ InducesMap p w F G) statement_def
  exact ⟨φ, h, fun M _ ↦ hφ M⟩

end Syntax

section Universe

open UniverseCode TrivialAutomorphisms OpenProblems.Solutions.OcaTrivial

private noncomputable abbrev R := nat.pow

private theorem mem_R {n : ℕ} {x : Set ℕ} : nat.enc n ∈ R.enc x ↔ n ∈ x := nat.enc_mem

private theorem almost_iff {P : ZFSet.{0} → Prop} {A B : Set ℕ}
    (h : ∀ n, P (nat.enc n) ↔ (n ∈ A ↔ n ∈ B)) :
    (∃ k ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, k ∈ n → P n) ↔ A =* B := by
  rw [nat.ex_iff, almostEq_iff_eventually, eventually_atTop]
  simp only [nat.all_iff, nat_mem_nat, h]
  exact ⟨fun ⟨k, hk⟩ ↦ ⟨k + 1, fun n hn ↦ hk n hn⟩, fun ⟨k, hk⟩ ↦ ⟨k, fun n hn ↦ hk n hn.le⟩⟩

private theorem liftsAut_graph {Φ : Set ℕ → Set ℕ} :
    LiftsAut (powersetIn univ ZFSet.omega) ZFSet.omega (R.graph R Φ) ↔ LiftedAut Φ := by
  rw [liftedAut_iff, LiftsAut]
  simp only [R.all_iff, R.ex_iff, R.pair_mem_graph R]
  refine and_congr ?_ (and_congr ?_ (and_congr ?_ ?_))
  · constructor
    · intro h x y z
      obtain ⟨h1, h2⟩ := h x y z _ _ _ rfl rfl rfl
      exact ⟨fun hz ↦ (almost_iff fun n ↦ by simp only [mem_R, mem_union]).mp
          (h1 (nat.all_iff.mpr fun n ↦ by simpa only [mem_R] using hz n)),
        fun hz ↦ (almost_iff fun n ↦ by simp only [mem_R, mem_inter_iff]).mp
          (h2 (nat.all_iff.mpr fun n ↦ by simpa only [mem_R] using hz n))⟩
    · rintro h x y z _ _ _ rfl rfl rfl
      exact ⟨fun hz ↦ (almost_iff fun n ↦ by simp only [mem_R, mem_union]).mpr
          ((h x y z).1 fun n ↦ by simpa only [mem_R] using nat.all_iff.mp hz n),
        fun hz ↦ (almost_iff fun n ↦ by simp only [mem_R, mem_inter_iff]).mpr
          ((h x y z).2 fun n ↦ by simpa only [mem_R] using nat.all_iff.mp hz n)⟩
  · constructor
    · exact fun h x y hy ↦ (almost_iff fun n ↦ by simp only [mem_R, mem_compl_iff]).mp
        (h x _ y _ rfl rfl (nat.all_iff.mpr fun n ↦ by simpa only [mem_R] using hy n))
    · rintro h x _ y _ rfl rfl hy
      exact (almost_iff fun n ↦ by simp only [mem_R, mem_compl_iff]).mpr
        (h x y fun n ↦ by simpa only [mem_R] using nat.all_iff.mp hy n)
  · have hf (x : Set ℕ) : (∃ k ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, k ∈ n → n ∉ R.enc x) ↔
        x =* ∅ := almost_iff fun n ↦ by simp only [mem_R, mem_empty_iff_false, iff_false]
    simp only [hf]
    exact ⟨fun h x ↦ h x _ rfl, fun h x x' hx ↦ hx ▸ h x⟩
  · refine forall_congr' fun y ↦ exists_congr fun x ↦ ?_
    simp only [exists_eq_left']
    exact almost_iff fun n ↦ by simp only [mem_R]

private theorem inducesMap_graph {Φ : Set ℕ → Set ℕ} {G : Set (ℕ × ℕ)} :
    InducesMap (powersetIn univ ZFSet.omega) ZFSet.omega (R.graph R Φ)
      ((nat.pairs nat).subsetCode G) ↔
      (∀ m, {n | (m, n) ∈ G}.Finite) ∧ ∀ X, addMap (fun m ↦ {n | (m, n) ∈ G}) X =* Φ X := by
  have hG (m n : ℕ) : ZFSet.pair (nat.enc m) (nat.enc n) ∈ (nat.pairs nat).subsetCode G ↔
      (m, n) ∈ G := (nat.pairs nat).enc_mem (a := (m, n))
  rw [InducesMap]
  refine and_congr ?_ ?_
  · rw [nat.all_iff]
    refine forall_congr' fun m ↦ ?_
    rw [almost_iff (A := {n | (m, n) ∈ G}) (B := ∅) fun n ↦ by
      simp only [hG, mem_ofPred_eq, mem_empty_iff_false, iff_false]]
    exact ⟨fun h ↦ h.finite_of_finite finite_empty, fun h ↦ .of_finite h finite_empty⟩
  · simp only [R.all_iff, R.pair_mem_graph R]
    have key (X : Set ℕ) : (∃ k ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, k ∈ n →
        ((∃ m ∈ R.enc X, ZFSet.pair m n ∈ (nat.pairs nat).subsetCode G) ↔ n ∈ R.enc (Φ X))) ↔
          addMap (fun m ↦ {n | (m, n) ∈ G}) X =* Φ X := by
      refine almost_iff fun n ↦ iff_congr ?_ mem_R
      simp only [addMap, mem_iUnion, exists_prop, mem_ofPred_eq]
      constructor
      · rintro ⟨_, hm, h⟩
        obtain ⟨m, hm', rfl⟩ := nat.mem_subsetCode.mp hm
        exact ⟨m, hm', (hG m n).mp h⟩
      · exact fun ⟨m, hm, h⟩ ↦ ⟨_, mem_R.mpr hm, (hG m n).mpr h⟩
    exact ⟨fun h X ↦ (key X).mp (h X _ rfl), fun h X X' hX ↦ hX ▸ (key X).mpr (h X)⟩

/-- In the universe of all sets the internal statement says that the automorphisms of `P(ℕ)/Fin`
are induced by relations with finite rows. -/
theorem automorphismsInducedIn_univ_iff :
    AutomorphismsInducedIn (Set.univ : Set ZFSet.{0}) ↔ AutomorphismsInduced := by
  have h1 (Φ : Set ℕ → Set ℕ) : (∃ G ∈ (univ : Set ZFSet.{0}),
      G ⊆ ZFSet.prod ZFSet.omega ZFSet.omega ∧
        InducesMap (powersetIn univ ZFSet.omega) ZFSet.omega (R.graph R Φ) G) ↔
      ∃ g : ℕ → Set ℕ, (∀ m, (g m).Finite) ∧ ∀ X, addMap g X =* Φ X := by
    rw [(nat.pairs nat).ex_sub_iff]
    simp only [inducesMap_graph]
    exact ⟨fun ⟨G, h⟩ ↦ ⟨_, h⟩, fun ⟨g, h⟩ ↦ ⟨{p | p.2 ∈ g p.1}, h⟩⟩
  constructor
  · exact fun h Φ hΦ ↦ (h1 Φ).mp (h _ (mem_univ _) (R.isFunc_graph R Φ) (liftsAut_graph.mpr hΦ))
  · intro h F _ hF hl
    obtain ⟨Φ, rfl⟩ := ((R.maps R).mem_iff F).mp
      ((TransitiveModel.mem_funsIn (mem_univ _) (mem_univ _)).mpr ⟨mem_univ _, hF⟩)
    exact (h1 Φ).mpr (h Φ (liftsAut_graph.mp hl))

/-- If in some countable transitive model of ZFC the automorphisms of the subsets of `ω` modulo
finite sets are induced by relations with finite rows, then the principle, which implies that all
autohomeomorphisms of `βℕ \ ℕ` are trivial, is certified consistent with ZFC. -/
theorem nonempty_consistentWithZFC_automorphismsInduced
    (h : ∃ M : CTM.{0}, AutomorphismsInducedIn M.carrier) :
    Nonempty (ConsistentWithZFC AutomorphismsInduced) := by
  obtain ⟨φ, h1, h2⟩ := AutomorphismsInducedIn.exists_sentence
  obtain ⟨M, hM⟩ := h
  exact ⟨⟨φ, h1, (h2 _).trans automorphismsInducedIn_univ_iff, M, (h2 _).mpr hM⟩⟩

end Universe

end Forcing

end TopologyByExample
