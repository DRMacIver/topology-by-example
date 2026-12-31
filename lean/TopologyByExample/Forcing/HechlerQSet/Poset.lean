/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerIteration.Step
import TopologyByExample.Forcing.Combinatorics.RelationCopies
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Forcing a sequence which avoids the members of an ideal

Let `b_ξ`, for `ξ < ω₁`, be sets of natural numbers, given as the sections of a set `B`, and let
`A` be a set of indices. A set `c` of natural numbers is small if each infinite subset of `c` has
infinite intersection with some `b_ξ` with `ξ ∈ A`. The small sets form an ideal. A condition
consists of a finite sequence of natural numbers and a function which assigns a small set to each
finite sequence. It promises that each later extension of a sequence `u` by one value avoids the
small set assigned to `u`. When `A` is empty this is Hechler forcing. The poset is a variant of
Dow's modification of Hechler forcing, in which the finite set of indices to be avoided may vary
with the finite sequence.

The set `A` is given by a relation `S`: it consists of the `ξ` with `(∅, ξ) ∈ S`. As in the case of
Hechler forcing, the copies of the poset on `ω₁` are the relations with a first-order property.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Hechler

namespace Avoid

variable {s t r v φ ψ χ : ZFSet.{u}}

/-- The condition `(s, φ)` is stronger than `(t, ψ)`. Here `φ` and `ψ` are sets of pairs of a finite
sequence and a value to be avoided. -/
@[expose] def ALe (s φ t ψ : ZFSet.{u}) : Prop :=
  t ⊆ s ∧ ψ ⊆ φ ∧ ∀ u ∈ natSeqs.{u}, ∀ k ∈ ZFSet.omega.{u}, t ⊆ u → snoc u k ⊆ s →
    ZFSet.pair u k ∉ ψ

/-- The order is transitive. -/
theorem ALe.trans (h : ALe s φ t ψ) (h' : ALe t ψ r χ) (hs : s ∈ natSeqs) (ht : t ∈ natSeqs) :
    ALe s φ r χ := by
  refine ⟨h'.1.trans h.1, h'.2.1.trans h.2.1, fun u hu k hk hru hus ↦ ?_⟩
  rcases finSeqs_prefix_linear (snoc_mem_finSeqs hu hk) ht hs hus h.1 with h1 | h1
  · exact h'.2.2 u hu k hk hru h1
  · rcases (subset_snoc_iff ht hu hk).mp h1 with rfl | h2
    · exact h'.2.2 u hu k hk hru fun _ h ↦ h
    · exact fun hp ↦ h.2.2 u hu k hk h2 hus (h'.2.1 hp)

/-- More values to avoid give a stronger condition with the same finite sequence. -/
theorem ALe.of_subset (h : ψ ⊆ φ) : ALe s φ s ψ := by
  refine ⟨fun _ h ↦ h, h, fun u hu k hk h1 h2 ↦ ?_⟩
  have : ZFSet.pair (dom u) k ∈ u := h1 (h2 (mem_snoc.mpr (Or.inl rfl)))
  exact (ZFSet.mem_irrefl _ (mem_dom.mpr ⟨k, this⟩)).elim

/-- The order is reflexive. -/
theorem ALe.refl : ALe s φ s φ := .of_subset fun _ h ↦ h

/-- One more value may be added if it is not to be avoided. -/
theorem ALe.step (ht : t ∈ natSeqs.{u}) {k : ZFSet.{u}} (hk : k ∈ ZFSet.omega.{u})
    (h : ZFSet.pair t k ∉ φ) : ALe (snoc t k) φ t φ := by
  refine ⟨subset_snoc _ _, fun _ h ↦ h, fun u hu j hj h1 h2 ↦ ?_⟩
  rcases (subset_snoc_iff (snoc_mem_finSeqs hu hj) ht hk).mp h2 with h3 | h3
  · obtain rfl := snoc_left_inj hu ht hj hk h3
    exact snoc_inj hu hj hk h3 ▸ h
  · exact (ZFSet.mem_irrefl _ (mem_dom.mpr ⟨j, h1 (h3 (mem_snoc.mpr (Or.inl rfl)))⟩)).elim

/-- The relation `R` on `O` is a copy of the poset whose conditions have second coordinate in `F`.
The set `e` pairs each element of `O` with a condition. -/
structure IsCopy (F R O e : ZFSet.{u}) : Prop where
  total : ∀ ξ ∈ O, ∃ s ∈ natSeqs.{u}, ∃ φ ∈ F, ZFSet.pair ξ (ZFSet.pair s φ) ∈ e
  surj : ∀ s ∈ natSeqs.{u}, ∀ φ ∈ F, ∃ ξ ∈ O, ZFSet.pair ξ (ZFSet.pair s φ) ∈ e
  zero : ∃ z ∈ O, z = ∅ ∧ ZFSet.pair z (ZFSet.pair z z) ∈ e
  empty : ∃ z ∈ F, z = ∅
  le_iff : ∀ ξ ∈ O, ∀ η ∈ O, ∀ s ∈ natSeqs.{u}, ∀ t ∈ natSeqs.{u}, ∀ φ ∈ F, ∀ ψ ∈ F,
    ZFSet.pair ξ (ZFSet.pair s φ) ∈ e → ZFSet.pair η (ZFSet.pair t ψ) ∈ e →
      (ZFSet.pair ξ η ∈ R ↔ ALe s φ t ψ)

/-- The set `D` of natural numbers has infinite intersection with a section of `B` whose index is
related to `∅` by `S`. -/
@[expose] def Caught (B S D : ZFSet.{u}) : Prop :=
  ∃ ξ ∈ ran S, ZFSet.pair ∅ ξ ∈ S ∧ Often fun k ↦ k ∈ D ∧ ZFSet.pair ξ k ∈ B

variable {N : Set ZFSet.{u}} [TransitiveModel N] {R O B S F e : ZFSet.{u}}

/-- The sets of pairs `(u, k)` whose sections at finite sequences `u` are small. -/
@[expose] noncomputable def small (N : Set ZFSet.{u}) [TransitiveModel N] (B S : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (fun φ ↦ ∀ u ∈ natSeqs.{u}, ∀ D ∈ powersetIn N ZFSet.omega.{u}, Often (· ∈ D) →
    (∀ k ∈ D, ZFSet.pair u k ∈ φ) → Caught B S D) (powersetIn N (ZFSet.prod natSeqs ZFSet.omega))

theorem delta0_caught (w B S D : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    ∃ z ∈ ρ w, z = ∅ ∧ ∃ ξ ∈ ran (ρ S), ZFSet.pair z ξ ∈ ρ S ∧ ∀ m ∈ ρ w, ∃ j ∈ ρ w, m ∈ j ∧
      j ∈ ρ D ∧ ZFSet.pair ξ j ∈ ρ B) :=
  PureDelta0.bex w ((PureDelta0.isEmpty 0).and (PureDelta0.bex_ran (S + 1)
    ((PureDelta0.pair_mem 1 0 (S + 2)).and (PureDelta0.ball (w + 2) (PureDelta0.bex (w + 3)
      ((PureDelta0.mem 1 0).and ((PureDelta0.mem 0 (D + 4)).and
        (PureDelta0.pair_mem 2 0 (B + 4)))))))))

theorem caught_iff {B S D : ZFSet.{u}} : (∃ z ∈ ZFSet.omega.{u}, z = ∅ ∧
    ∃ ξ ∈ ran S, ZFSet.pair z ξ ∈ S ∧ ∀ m ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u}, m ∈ j ∧
      j ∈ D ∧ ZFSet.pair ξ j ∈ B) ↔ Caught B S D :=
  ⟨fun ⟨_, _, h, h'⟩ ↦ by subst h; exact h', fun h ↦ ⟨∅, ZFSet.omega_zero, rfl, h⟩⟩

private theorem delta0_small (φ w p P B S : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    ∀ u ∈ ρ p, ∀ D ∈ ρ P, (∀ m ∈ ρ w, ∃ j ∈ ρ w, m ∈ j ∧ j ∈ D) →
      (∀ k ∈ D, ZFSet.pair u k ∈ ρ φ) →
        ∃ z ∈ ρ w, z = ∅ ∧ ∃ ξ ∈ ran (ρ S), ZFSet.pair z ξ ∈ ρ S ∧ ∀ m ∈ ρ w, ∃ j ∈ ρ w, m ∈ j ∧
          j ∈ D ∧ ZFSet.pair ξ j ∈ ρ B) :=
  PureDelta0.ball p (PureDelta0.ball (P + 1) ((PureDelta0.ball (w + 2) (PureDelta0.bex (w + 3)
    ((PureDelta0.mem 1 0).and (PureDelta0.mem 0 2)))).imp ((PureDelta0.ball 0
      (PureDelta0.pair_mem 2 0 (φ + 3))).imp (delta0_caught (w + 2) (B + 2) (S + 2) 0))))

private theorem small_pred {φ : ZFSet.{u}} : (∀ u ∈ natSeqs.{u}, ∀ D ∈ powersetIn N ZFSet.omega.{u},
    (∀ m ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u}, m ∈ j ∧ j ∈ D) →
      (∀ k ∈ D, ZFSet.pair u k ∈ φ) →
        ∃ z ∈ ZFSet.omega.{u}, z = ∅ ∧ ∃ ξ ∈ ran S, ZFSet.pair z ξ ∈ S ∧ ∀ m ∈ ZFSet.omega.{u},
          ∃ j ∈ ZFSet.omega.{u}, m ∈ j ∧ j ∈ D ∧ ZFSet.pair ξ j ∈ B) ↔
    ∀ u ∈ natSeqs.{u}, ∀ D ∈ powersetIn N ZFSet.omega.{u}, Often (· ∈ D) →
      (∀ k ∈ D, ZFSet.pair u k ∈ φ) → Caught B S D := by
  simp only [caught_iff]
  exact Iff.rfl

/-- The set of assignments of small sets belongs to the model. -/
theorem small_mem (hB : B ∈ N) (hS : S ∈ N) : small N B S ∈ N := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have h : Definable1 N (fun φ ↦ ∀ u ∈ natSeqs.{u}, ∀ D ∈ powersetIn N ZFSet.omega.{u},
      Often (· ∈ D) → (∀ k ∈ D, ZFSet.pair u k ∈ φ) → Caught B S D) := by
    refine ((delta0_small 0 1 2 3 4 5).toDefinable1 (M := N)
      [ZFSet.omega, natSeqs, powersetIn N ZFSet.omega, B, S] fun z hz ↦ ?_).of_iff fun ρ _ ↦
        small_pred (φ := ρ 0)
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl | rfl | rfl
    exacts [hw, natSeqs_mem, powersetIn_mem hw, hB, hS]
  exact sep_mem_of_definable h (powersetIn_mem (prod_mem natSeqs_mem hw))

/-- Membership in the set of assignments of small sets. -/
theorem mem_small : φ ∈ small N B S ↔ φ ∈ N ∧ φ ⊆ ZFSet.prod natSeqs ZFSet.omega ∧
    ∀ u ∈ natSeqs.{u}, ∀ D ∈ N, D ⊆ ZFSet.omega.{u} → Often (· ∈ D) →
      (∀ k ∈ D, ZFSet.pair u k ∈ φ) → Caught B S D := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  refine ZFSet.mem_sep.trans ?_
  rw [mem_powersetIn (prod_mem natSeqs_mem hw), and_assoc]
  refine and_congr_right fun _ ↦ and_congr_right fun _ ↦ forall₂_congr fun u hu ↦ ?_
  simp only [mem_powersetIn hw, and_imp]

/-- A superset of a caught set is caught. -/
theorem Caught.mono {D D' : ZFSet.{u}} (h : Caught B S D) (hs : ∀ k ∈ D, k ∈ D') :
    Caught B S D' :=
  let ⟨ξ, hξ, h1, h2⟩ := h
  ⟨ξ, hξ, h1, fun m hm ↦ let ⟨j, hj, hmj, hjD, h⟩ := h2 m hm; ⟨j, hj, hmj, hs j hjD, h⟩⟩

/-- An infinite union of two sets has an infinite member. -/
theorem often_or {P Q : ZFSet.{u} → Prop} (h : Often fun j ↦ P j ∨ Q j) : Often P ∨ Often Q := by
  by_contra hn
  obtain ⟨h1, h2⟩ := not_or.mp hn
  obtain ⟨a, ha, h1⟩ := not_often h1
  obtain ⟨b, hb, h2⟩ := not_often h2
  obtain ⟨j, hj, hm, hP⟩ := h _ (union_mem_omega ha hb)
  rcases hP with hP | hP
  · exact ZFSet.mem_asymm (h1 j hj hP)
      (mem_of_subset_of_mem ha hj (fun _ h ↦ ZFSet.mem_union.mpr (.inl h)) hm)
  · exact ZFSet.mem_asymm (h2 j hj hP)
      (mem_of_subset_of_mem hb hj (fun _ h ↦ ZFSet.mem_union.mpr (.inr h)) hm)

/-- The empty assignment is small. -/
theorem empty_small : ∅ ∈ small N B S := by
  refine mem_small.mpr ⟨empty_mem N, ZFSet.empty_subset _, fun u _ D _ _ ho h ↦ ?_⟩
  obtain ⟨k, -, -, hk⟩ := ho ∅ ZFSet.omega_zero
  exact (ZFSet.notMem_empty _ (h k hk)).elim

/-- The union of two assignments of small sets assigns small sets. -/
theorem union_small (hφ : φ ∈ small N B S) (hψ : ψ ∈ small N B S) : φ ∪ ψ ∈ small N B S := by
  obtain ⟨hφN, hφs, hφ⟩ := mem_small.mp hφ
  obtain ⟨hψN, hψs, hψ⟩ := mem_small.mp hψ
  refine mem_small.mpr ⟨union_mem hφN hψN, fun z hz ↦ (ZFSet.mem_union.mp hz).elim (hφs ·) (hψs ·),
    fun u hu D hD hDw ho h ↦ ?_⟩
  have key {χ : ZFSet.{u}} (hχN : χ ∈ N) (hχ : ∀ u ∈ natSeqs.{u}, ∀ D ∈ N, D ⊆ ZFSet.omega.{u} →
      Often (· ∈ D) → (∀ k ∈ D, ZFSet.pair u k ∈ χ) → Caught B S D)
      (ho : Often fun j ↦ j ∈ D ∧ ZFSet.pair u j ∈ χ) : Caught B S D := by
    let D' := ZFSet.sep (fun k ↦ ZFSet.pair u k ∈ χ) D
    have hD' : D' ∈ N := sep_mem_of_definable (((PureDelta0.pair_mem 1 0 2).toDefinable1 (M := N)
      [u, χ] (by simp [TransitiveModel.trans natSeqs_mem hu, hχN])).of_iff fun _ _ ↦ Iff.rfl) hD
    refine (hχ u hu D' hD' (fun _ h ↦ hDw (ZFSet.mem_sep.mp h).1) (fun m hm ↦ ?_)
      fun k hk ↦ (ZFSet.mem_sep.mp hk).2).mono fun k hk ↦ (ZFSet.mem_sep.mp hk).1
    obtain ⟨j, hj, hmj, h⟩ := ho m hm
    exact ⟨j, hj, hmj, ZFSet.mem_sep.mpr h⟩
  rcases often_or (P := fun j ↦ j ∈ D ∧ ZFSet.pair u j ∈ φ)
    (Q := fun j ↦ j ∈ D ∧ ZFSet.pair u j ∈ ψ) fun m hm ↦ by
      obtain ⟨j, hj, hmj, hjD⟩ := ho m hm
      exact ⟨j, hj, hmj, (ZFSet.mem_union.mp (h j hjD)).imp (⟨hjD, ·⟩) (⟨hjD, ·⟩)⟩ with h | h
  exacts [key hφN hφ h, key hψN hψ h]

theorem delta0_ale (w p t s φ ψ : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ρ t ⊆ ρ s ∧
    ρ ψ ⊆ ρ φ ∧ ∀ u ∈ ρ p, ∀ k ∈ ρ w, ρ t ⊆ u → (∃ v ∈ ρ p, v = snoc u k ∧ v ⊆ ρ s) →
      ZFSet.pair u k ∉ ρ ψ) :=
  (PureDelta0.subset t s).and ((PureDelta0.subset ψ φ).and
    (PureDelta0.ball p (PureDelta0.ball (w + 1) ((PureDelta0.subset (t + 2) 1).imp
      ((PureDelta0.bex (p + 2) ((PureDelta0.isSnoc 2 1 0).and (PureDelta0.subset 0 (s + 3)))).imp
        (PureDelta0.pair_mem 1 0 (ψ + 2)).not)))))

theorem ale_iff : (t ⊆ s ∧ ψ ⊆ φ ∧ ∀ u ∈ natSeqs.{u}, ∀ k ∈ ZFSet.omega.{u}, t ⊆ u →
    (∃ v ∈ natSeqs.{u}, v = snoc u k ∧ v ⊆ s) → ZFSet.pair u k ∉ ψ) ↔ ALe s φ t ψ := by
  refine and_congr_right fun _ ↦ and_congr_right fun _ ↦ forall₂_congr fun u hu ↦
    forall₂_congr fun k hk ↦ imp_congr_right fun _ ↦ ⟨fun h h' ↦
      h ⟨_, snoc_mem_finSeqs hu hk, rfl, h'⟩, ?_⟩
  rintro h ⟨_, _, rfl, h'⟩
  exact h h'

/-- The bounded formula for copies, where `p` stands for the finite sequences and `w` for `ω`. -/
@[expose] def CopyRaw (F R O e p w : ZFSet.{u}) : Prop :=
  (∀ ξ ∈ O, ∃ s ∈ p, ∃ φ ∈ F, ZFSet.pair ξ (ZFSet.pair s φ) ∈ e) ∧
  (∀ s ∈ p, ∀ φ ∈ F, ∃ ξ ∈ O, ZFSet.pair ξ (ZFSet.pair s φ) ∈ e) ∧
  (∃ z ∈ O, z = ∅ ∧ ZFSet.pair z (ZFSet.pair z z) ∈ e) ∧ (∃ z ∈ F, z = ∅) ∧
  ∀ ξ ∈ O, ∀ η ∈ O, ∀ s ∈ p, ∀ t ∈ p, ∀ φ ∈ F, ∀ ψ ∈ F,
    ZFSet.pair ξ (ZFSet.pair s φ) ∈ e → ZFSet.pair η (ZFSet.pair t ψ) ∈ e →
      (ZFSet.pair ξ η ∈ R ↔ t ⊆ s ∧ ψ ⊆ φ ∧ ∀ u ∈ p, ∀ k ∈ w, t ⊆ u →
        (∃ v ∈ p, v = snoc u k ∧ v ⊆ s) → ZFSet.pair u k ∉ ψ)

theorem delta0_copyRaw (F R O e p w : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    CopyRaw (ρ F) (ρ R) (ρ O) (ρ e) (ρ p) (ρ w)) :=
  (PureDelta0.ball O (PureDelta0.bex (p + 1) (PureDelta0.bex (F + 2) (pair_pair_mem 2 1 0 (e +
    3))))).and
    ((PureDelta0.ball p (PureDelta0.ball (F + 1) (PureDelta0.bex (O + 2) (pair_pair_mem 0 2 1 (e +
    3))))).and
    ((PureDelta0.bex O ((PureDelta0.isEmpty 0).and (pair_pair_mem 0 0 0 (e + 1)))).and
    ((PureDelta0.bex F (PureDelta0.isEmpty 0)).and
    (PureDelta0.ball O (PureDelta0.ball (O + 1) (PureDelta0.ball (p + 2) (PureDelta0.ball (p + 3)
      (PureDelta0.ball (F + 4) (PureDelta0.ball (F + 5) ((pair_pair_mem 5 3 1 (e + 6)).imp
        ((pair_pair_mem 4 2 0 (e + 6)).imp ((PureDelta0.pair_mem 5 4 (R + 6)).iff
          (delta0_ale (w + 6) (p + 6) 2 3 1 0)))))))))))))

theorem copyRaw_iff : CopyRaw F R O e natSeqs ZFSet.omega ↔ IsCopy F R O e := by
  unfold CopyRaw
  simp only [ale_iff]
  exact ⟨fun ⟨a, b, c, d, e⟩ ↦ ⟨a, b, c, d, e⟩, fun ⟨a, b, c, d, e⟩ ↦ ⟨a, b, c, d, e⟩⟩

private def Raw (T : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  ∃ p B, ρ 3 = ZFSet.pair p B ∧ ∃ w ∈ T, w = ZFSet.omega ∧
    ∃ P ∈ T, (∀ D ∈ T, D ∈ P ↔ D ⊆ w) ∧
    ∃ F ∈ T, (∀ φ ∈ T, φ ∈ F ↔ (∀ z ∈ φ, ∃ u ∈ p, ∃ k ∈ w, z = ZFSet.pair u k) ∧
      ∀ u ∈ p, ∀ D ∈ P, (∀ m ∈ w, ∃ j ∈ w, m ∈ j ∧ j ∈ D) →
        (∀ k ∈ D, ZFSet.pair u k ∈ φ) →
          ∃ z ∈ w, z = ∅ ∧ ∃ ξ ∈ ran (ρ 1), ZFSet.pair z ξ ∈ ρ 1 ∧ ∀ m ∈ w, ∃ j ∈ w, m ∈ j ∧
            j ∈ D ∧ ZFSet.pair ξ j ∈ B) ∧
    ∃ e ∈ T, CopyRaw F (ρ 0) (ρ 2) e p w

private theorem pureFormula_raw : PureFormula Raw.{u} := by
  -- after the pair `B, p` are `0, 1`; then `w`, `P`, `F`, `e`
  have h1 := ((PureDelta0.mem.{u} 0 1).iff (PureDelta0.subset 0 2)).toPureFormula.all
  have h2 := ((PureDelta0.mem.{u} 0 1).iff ((PureDelta0.ball 0 (PureDelta0.bex 6
    (PureDelta0.bex 5 (PureDelta0.isPair 1 0 2)))).and
      (delta0_small 0 3 5 2 4 7))).toPureFormula.all
  have h3 := (delta0_copyRaw.{u} 1 6 8 0 5 3).toPureFormula.ex
  exact PureFormula.bex_pair 3 (PureFormula.ex ((PureDelta0.isOmega 0).toPureFormula.and
    (PureFormula.ex (h1.and (PureFormula.ex (h2.and h3))))))

private theorem raw_iff (hB : B ∈ N) (hS : S ∈ N) : Raw N (env4 R S O (ZFSet.pair natSeqs B)) ↔
    ∃ e ∈ N, IsCopy (small N B S) R O e := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have hP {D : ZFSet.{u}} (hD : D ∈ N) : D ∈ powersetIn N ZFSet.omega ↔ D ⊆ ZFSet.omega.{u} :=
    (mem_powersetIn hw).trans (and_iff_right hD)
  have hF {φ : ZFSet.{u}} (hφ : φ ∈ N) : φ ∈ small N B S ↔
      (∀ z ∈ φ, ∃ u ∈ natSeqs.{u}, ∃ k ∈ ZFSet.omega.{u}, z = ZFSet.pair u k) ∧
      ∀ u ∈ natSeqs.{u}, ∀ D ∈ powersetIn N ZFSet.omega.{u}, Often (· ∈ D) →
        (∀ k ∈ D, ZFSet.pair u k ∈ φ) → Caught B S D := by
    refine ZFSet.mem_sep.trans (and_congr_left fun _ ↦ ?_)
    rw [mem_powersetIn (prod_mem natSeqs_mem hw), and_iff_right hφ]
    exact forall₂_congr fun z _ ↦ ZFSet.mem_prod
  have hext {X Y : ZFSet.{u}} (hX : X ∈ N) (hY : Y ∈ N) (h : ∀ x ∈ N, x ∈ X ↔ x ∈ Y) : X = Y :=
    ZFSet.ext fun x ↦ ⟨fun hx ↦ (h x (TransitiveModel.trans hX hx)).mp hx,
      fun hx ↦ (h x (TransitiveModel.trans hY hx)).mpr hx⟩
  constructor
  · rintro ⟨p, B', he, _, -, rfl, P, hPN, hPP, F, hFN, hFF, e, heN, hc⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (show ZFSet.pair natSeqs B = ZFSet.pair p B' from he)
    obtain rfl : P = powersetIn N ZFSet.omega := hext hPN (powersetIn_mem hw) fun D hD ↦
      (hPP D hD).trans (hP hD).symm
    obtain rfl : F = small N B S := hext hFN (small_mem hB hS) fun φ hφ ↦
      (hFF φ hφ).trans ((and_congr_right fun _ ↦ small_pred).trans (hF hφ).symm)
    exact ⟨e, heN, copyRaw_iff.mp hc⟩
  · rintro ⟨e, he, hc⟩
    exact ⟨natSeqs, B, rfl, _, hw, rfl, _, powersetIn_mem hw, fun D hD ↦ hP hD, _, small_mem hB hS,
      fun φ hφ ↦ (hF hφ).trans (and_congr_right fun _ ↦ small_pred.symm), e, he,
        copyRaw_iff.mpr hc⟩

/-- The first-order property that defines the iterands. -/
theorem exists_property : ∃ Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop, PureFormula Φ ∧
    ∀ (N : Set ZFSet.{u}) [TransitiveModel N] (R O B S : ZFSet.{u}), B ∈ N → S ∈ N →
      (Φ N (env4 R S O (ZFSet.pair natSeqs B)) ↔ ∃ e ∈ N, IsCopy (small N B S) R O e) :=
  ⟨Raw, pureFormula_raw, fun _ _ _ _ _ _ hB hS ↦ raw_iff hB hS⟩

/-- **Copies for a set of assignments.** Let `F` be a set of assignments which contains the empty
assignment. The poset whose conditions have second coordinate in `F` has a copy on every infinite
set `O` of size at least the continuum with `O × O` of the size of `O`. -/
theorem exists_isCopy_of_subset (hO : O ∈ N) (hωO : ZFSet.omega ⊆ O)
    (hOO : HasInjectionIn N (ZFSet.prod O O) O)
    (hp : HasInjectionIn N (powersetIn N ZFSet.omega) O) (hF : F ∈ N)
    (hFs : F ⊆ powersetIn N (ZFSet.prod natSeqs ZFSet.omega)) (hz : ∅ ∈ F) :
    ∃ R ∈ N, R ⊆ ZFSet.prod O O ∧ ∃ e ∈ N, IsCopy F R O e := by
  have hW : ZFSet.omega.{u} ∈ N := omega_mem
  have hFS : natSeqs.{u} ∈ N := natSeqs_mem
  have h0 := hωO ZFSet.omega_zero
  obtain ⟨hFi, hPi⟩ := hasInjectionIn_finSeqs_and_powersetIn hO hωO hp
  obtain ⟨R, hR, hRO, e, he, -, h1, h2, h3, h4⟩ := exists_relation_copy_prod hO hFS hF hOO hFi
    (hasInjectionIn_trans hF (powersetIn_mem (prod_mem hFS hW)) hO
      (hasInjectionIn_of_subset hF hFs) hPi) h0 empty_mem_finSeqs_omega hz
    (L := ALe) (by unfold ALe snoc; zfdef)
  exact ⟨R, hR, hRO, e, he, h1, h2, ⟨∅, h0, rfl, h3⟩, ⟨∅, hz, rfl⟩,
    fun _ _ _ _ _ _ _ _ _ _ _ _ h h' ↦ h4 _ _ _ _ _ _ h h'⟩

/-- The forcing has a copy on every infinite set `O` of size at least the continuum with `O × O` of
the size of `O`. -/
theorem exists_isCopy_of_power (hO : O ∈ N) (hωO : ZFSet.omega ⊆ O)
    (hOO : HasInjectionIn N (ZFSet.prod O O) O)
    (hp : HasInjectionIn N (powersetIn N ZFSet.omega) O) (hB : B ∈ N) (hS : S ∈ N) :
    ∃ R ∈ N, R ⊆ ZFSet.prod O O ∧ ∃ e ∈ N, IsCopy (small N B S) R O e :=
  exists_isCopy_of_subset hO hωO hOO hp (small_mem hB hS) ZFSet.sep_subset empty_small

/-- Under the continuum hypothesis the forcing has a copy on `ω₁`. -/
theorem exists_isCopy (hCH : CHIn N) (hB : B ∈ N) (hS : S ∈ N) :
    ∃ R ∈ N, R ⊆ ZFSet.prod (aleph1In N) (aleph1In N) ∧
    ∃ e ∈ N, IsCopy (small N B S) R (aleph1In N) e :=
  exists_isCopy_of_power aleph1In_mem omega_subset_aleph1In
    (hasInjectionIn_card_prod_self aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In) hCH hB
    hS

namespace IsCopy

variable (h : IsCopy F R O e)
include h

/-- The copied relation is reflexive. -/
theorem refl {ξ : ZFSet.{u}} (hξ : ξ ∈ O) : ZFSet.pair ξ ξ ∈ R := by
  obtain ⟨s, hs, φ, hφ, hc⟩ := h.total ξ hξ
  exact (h.le_iff ξ hξ ξ hξ s hs s hs φ hφ φ hφ hc hc).mpr .refl

/-- The element `∅` is the weakest condition. -/
theorem le_zero {ξ : ZFSet.{u}} (hξ : ξ ∈ O) : ZFSet.pair ξ ∅ ∈ R := by
  obtain ⟨s, hs, φ, hφ, hc⟩ := h.total ξ hξ
  obtain ⟨_, h0, rfl, hc0⟩ := h.zero
  obtain ⟨_, he, rfl⟩ := h.empty
  exact (h.le_iff ξ hξ ∅ h0 s hs ∅ empty_mem_finSeqs_omega φ hφ ∅ he hc hc0).mpr
    ⟨ZFSet.empty_subset _, ZFSet.empty_subset _, fun _ _ _ _ _ _ ↦ ZFSet.notMem_empty _⟩

/-- The copied relation is transitive. -/
theorem trans {ξ η ζ : ZFSet.{u}} (hξ : ξ ∈ O) (hη : η ∈ O) (hζ : ζ ∈ O)
    (h1 : ZFSet.pair ξ η ∈ R) (h2 : ZFSet.pair η ζ ∈ R) : ZFSet.pair ξ ζ ∈ R := by
  obtain ⟨s, hs, φ, hφ, hc⟩ := h.total ξ hξ
  obtain ⟨t, ht, ψ, hψ, hc'⟩ := h.total η hη
  obtain ⟨r, hr, χ, hχ, hc''⟩ := h.total ζ hζ
  exact (h.le_iff ξ hξ ζ hζ s hs r hr φ hφ χ hχ hc hc'').mpr
    (((h.le_iff ξ hξ η hη s hs t ht φ hφ ψ hψ hc hc').mp h1).trans
      ((h.le_iff η hη ζ hζ t ht r hr ψ hψ χ hχ hc' hc'').mp h2) hs ht)

/-- If the union of two assignments of `F` belongs to `F`, then the conditions with the same finite
sequence form a directed set. -/
theorem isCentring (hF : F ∈ N) (h0 : ∅ ∈ F)
    (hu : ∀ φ ∈ F, ∀ ψ ∈ F, φ ∪ ψ ∈ F) (hO : O ∈ N) (he : e ∈ N) :
    IsCentring N O R natSeqs
      (ZFSet.pairSep (fun s ξ ↦ ∃ φ ∈ F, ZFSet.pair ξ (ZFSet.pair s φ) ∈ e) natSeqs
      O) where
  index_mem := natSeqs_mem
  mem := pairSep_mem (by have hFS := natSeqs_mem (V := N); zfdef) natSeqs_mem hO
  countable := isCountableIn_finSeqs_omega
  total ξ hξ := by
    obtain ⟨s, hs, φ, hφ, h1⟩ := h.total ξ hξ
    exact ⟨s, hs, pair_mem_pairSep.mpr ⟨hs, hξ, φ, hφ, h1⟩⟩
  nonempty s hs := by
    obtain ⟨ξ, hξ, h1⟩ := h.surj s hs ∅ h0
    exact ⟨ξ, hξ, pair_mem_pairSep.mpr ⟨hs, hξ, _, h0, h1⟩⟩
  directed s hs ξ hξ η hη h1 h2 := by
    obtain ⟨-, -, φ, hφ, h1⟩ := pair_mem_pairSep.mp h1
    obtain ⟨-, -, ψ, hψ, h2⟩ := pair_mem_pairSep.mp h2
    have hχ := hu φ hφ ψ hψ
    obtain ⟨ζ, hζ, h3⟩ := h.surj s hs _ hχ
    exact ⟨ζ, hζ, pair_mem_pairSep.mpr ⟨hs, hζ, _, hχ, h3⟩,
      (h.le_iff ζ hζ ξ hξ s hs s hs _ hχ φ hφ h3 h1).mpr
        (.of_subset fun _ h ↦ ZFSet.mem_union.mpr (.inl h)),
      (h.le_iff ζ hζ η hη s hs s hs _ hχ ψ hψ h3 h2).mpr
        (.of_subset fun _ h ↦ ZFSet.mem_union.mpr (.inr h))⟩

/-- If the union of two assignments of `F` belongs to `F`, then the poset is `σ`-centred. -/
theorem isSigmaCentredIn_of_union (hF : F ∈ N) (hz : ∅ ∈ F)
    (hu : ∀ φ ∈ F, ∀ ψ ∈ F, φ ∪ ψ ∈ F) {P : ForcingPoset N} (hP : P.P = O) (hR : P.le = R)
    (he : e ∈ N) : IsSigmaCentredIn N P :=
  (h.isCentring hF hz hu (hP ▸ P.P_mem) he).isSigmaCentredIn hP hR

omit h in
/-- The poset of assignments of small sets is `σ`-centred. -/
theorem isSigmaCentredIn (h : IsCopy (small N B S) R O e) (hB : B ∈ N) (hS : S ∈ N)
    {P : ForcingPoset N} (hP : P.P = O) (hR : P.le = R) (he : e ∈ N) : IsSigmaCentredIn N P :=
  h.isSigmaCentredIn_of_union (small_mem hB hS) empty_small
    (fun _ hφ _ hψ ↦ union_small hφ hψ) hP hR he

end IsCopy

end Avoid

end TopologyByExample.Forcing
