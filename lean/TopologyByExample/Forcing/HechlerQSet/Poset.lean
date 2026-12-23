/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerIteration.Step
import TopologyByExample.Forcing.Internal.Selector
import all TopologyByExample.Forcing.HechlerIteration.Poset
import all TopologyByExample.Forcing.HechlerIteration.Step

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
  t ⊆ s ∧ ψ ⊆ φ ∧ ∀ u ∈ FS.{u}, ∀ k ∈ ZFSet.omega.{u}, t ⊆ u → snoc u k ⊆ s →
    ZFSet.pair u k ∉ ψ

/-- The order is transitive. -/
theorem ALe.trans (h : ALe s φ t ψ) (h' : ALe t ψ r χ) (hs : s ∈ FS.{u}) (ht : t ∈ FS.{u}) :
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
theorem ALe.step (ht : t ∈ FS.{u}) {k : ZFSet.{u}} (hk : k ∈ ZFSet.omega.{u})
    (h : ZFSet.pair t k ∉ φ) : ALe (snoc t k) φ t φ := by
  refine ⟨subset_snoc _ _, fun _ h ↦ h, fun u hu j hj h1 h2 ↦ ?_⟩
  rcases (subset_snoc_iff (snoc_mem_finSeqs hu hj) ht hk).mp h2 with h3 | h3
  · obtain rfl := snoc_left_inj hu ht hj hk h3
    exact snoc_inj hu hj hk h3 ▸ h
  · exact (ZFSet.mem_irrefl _ (mem_dom.mpr ⟨j, h1 (h3 (mem_snoc.mpr (Or.inl rfl)))⟩)).elim

/-- The relation `R` on `O` is a copy of the poset whose conditions have second coordinate in `F`.
The set `e` pairs each element of `O` with a condition. -/
structure IsCopy (F R O e : ZFSet.{u}) : Prop where
  total : ∀ ξ ∈ O, ∃ s ∈ FS.{u}, ∃ φ ∈ F, ZFSet.pair ξ (ZFSet.pair s φ) ∈ e
  surj : ∀ s ∈ FS.{u}, ∀ φ ∈ F, ∃ ξ ∈ O, ZFSet.pair ξ (ZFSet.pair s φ) ∈ e
  zero : ∃ z ∈ O, z = ∅ ∧ ZFSet.pair z (ZFSet.pair z z) ∈ e
  empty : ∃ z ∈ F, z = ∅
  le_iff : ∀ ξ ∈ O, ∀ η ∈ O, ∀ s ∈ FS.{u}, ∀ t ∈ FS.{u}, ∀ φ ∈ F, ∀ ψ ∈ F,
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
  ZFSet.sep (fun φ ↦ ∀ u ∈ FS.{u}, ∀ D ∈ powersetIn N ZFSet.omega.{u}, Often (· ∈ D) →
    (∀ k ∈ D, ZFSet.pair u k ∈ φ) → Caught B S D) (powersetIn N (ZFSet.prod FS ZFSet.omega))

private theorem delta0_caught (w B S D : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    ∃ z ∈ ρ w, z = ∅ ∧ ∃ ξ ∈ ran (ρ S), ZFSet.pair z ξ ∈ ρ S ∧ ∀ m ∈ ρ w, ∃ j ∈ ρ w, m ∈ j ∧
      j ∈ ρ D ∧ ZFSet.pair ξ j ∈ ρ B) :=
  PureDelta0.bex w ((PureDelta0.isEmpty 0).and (PureDelta0.bex_ran (S + 1)
    ((PureDelta0.pair_mem 1 0 (S + 2)).and (PureDelta0.ball (w + 2) (PureDelta0.bex (w + 3)
      ((PureDelta0.mem 1 0).and ((PureDelta0.mem 0 (D + 4)).and
        (PureDelta0.pair_mem 2 0 (B + 4)))))))))

private theorem caught_iff {B S D : ZFSet.{u}} : (∃ z ∈ ZFSet.omega.{u}, z = ∅ ∧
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

private theorem small_pred {φ : ZFSet.{u}} : (∀ u ∈ FS.{u}, ∀ D ∈ powersetIn N ZFSet.omega.{u},
    (∀ m ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u}, m ∈ j ∧ j ∈ D) →
      (∀ k ∈ D, ZFSet.pair u k ∈ φ) →
        ∃ z ∈ ZFSet.omega.{u}, z = ∅ ∧ ∃ ξ ∈ ran S, ZFSet.pair z ξ ∈ S ∧ ∀ m ∈ ZFSet.omega.{u},
          ∃ j ∈ ZFSet.omega.{u}, m ∈ j ∧ j ∈ D ∧ ZFSet.pair ξ j ∈ B) ↔
    ∀ u ∈ FS.{u}, ∀ D ∈ powersetIn N ZFSet.omega.{u}, Often (· ∈ D) →
      (∀ k ∈ D, ZFSet.pair u k ∈ φ) → Caught B S D := by
  simp only [caught_iff]
  exact Iff.rfl

/-- The set of assignments of small sets belongs to the model. -/
theorem small_mem (hB : B ∈ N) (hS : S ∈ N) : small N B S ∈ N := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have h : Definable1 N (fun φ ↦ ∀ u ∈ FS.{u}, ∀ D ∈ powersetIn N ZFSet.omega.{u},
      Often (· ∈ D) → (∀ k ∈ D, ZFSet.pair u k ∈ φ) → Caught B S D) := by
    refine ((delta0_small 0 1 2 3 4 5).toDefinable1 (M := N)
      [ZFSet.omega, FS, powersetIn N ZFSet.omega, B, S] fun z hz ↦ ?_).of_iff fun ρ _ ↦
        small_pred (φ := ρ 0)
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl | rfl | rfl
    exacts [hw, FS_mem, powersetIn_mem hw, hB, hS]
  exact sep_mem_of_definable h (powersetIn_mem (prod_mem FS_mem hw))

/-- Membership in the set of assignments of small sets. -/
theorem mem_small : φ ∈ small N B S ↔ φ ∈ N ∧ φ ⊆ ZFSet.prod FS ZFSet.omega ∧
    ∀ u ∈ FS.{u}, ∀ D ∈ N, D ⊆ ZFSet.omega.{u} → Often (· ∈ D) →
      (∀ k ∈ D, ZFSet.pair u k ∈ φ) → Caught B S D := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  refine ZFSet.mem_sep.trans ?_
  rw [mem_powersetIn (prod_mem FS_mem hw), and_assoc]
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
  obtain ⟨j, hj, hm, hP⟩ := h _ (omega_union ha hb)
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
  have key {χ : ZFSet.{u}} (hχN : χ ∈ N) (hχ : ∀ u ∈ FS.{u}, ∀ D ∈ N, D ⊆ ZFSet.omega.{u} →
      Often (· ∈ D) → (∀ k ∈ D, ZFSet.pair u k ∈ χ) → Caught B S D)
      (ho : Often fun j ↦ j ∈ D ∧ ZFSet.pair u j ∈ χ) : Caught B S D := by
    let D' := ZFSet.sep (fun k ↦ ZFSet.pair u k ∈ χ) D
    have hD' : D' ∈ N := sep_mem_of_definable (((PureDelta0.pair_mem 1 0 2).toDefinable1 (M := N)
      [u, χ] (by simp [TransitiveModel.trans FS_mem hu, hχN])).of_iff fun _ _ ↦ Iff.rfl) hD
    refine (hχ u hu D' hD' (fun _ h ↦ hDw (ZFSet.mem_sep.mp h).1) (fun m hm ↦ ?_)
      fun k hk ↦ (ZFSet.mem_sep.mp hk).2).mono fun k hk ↦ (ZFSet.mem_sep.mp hk).1
    obtain ⟨j, hj, hmj, h⟩ := ho m hm
    exact ⟨j, hj, hmj, ZFSet.mem_sep.mpr h⟩
  rcases often_or (P := fun j ↦ j ∈ D ∧ ZFSet.pair u j ∈ φ)
    (Q := fun j ↦ j ∈ D ∧ ZFSet.pair u j ∈ ψ) fun m hm ↦ by
      obtain ⟨j, hj, hmj, hjD⟩ := ho m hm
      exact ⟨j, hj, hmj, (ZFSet.mem_union.mp (h j hjD)).imp (⟨hjD, ·⟩) (⟨hjD, ·⟩)⟩ with h | h
  exacts [key hφN hφ h, key hψN hψ h]

private theorem delta0_ale (w p t s φ ψ : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ρ t ⊆ ρ s ∧
    ρ ψ ⊆ ρ φ ∧ ∀ u ∈ ρ p, ∀ k ∈ ρ w, ρ t ⊆ u → (∃ v ∈ ρ p, v = snoc u k ∧ v ⊆ ρ s) →
      ZFSet.pair u k ∉ ρ ψ) :=
  (PureDelta0.subset t s).and ((PureDelta0.subset ψ φ).and
    (PureDelta0.ball p (PureDelta0.ball (w + 1) ((PureDelta0.subset (t + 2) 1).imp
      ((PureDelta0.bex (p + 2) ((PureDelta0.isSnoc 2 1 0).and (PureDelta0.subset 0 (s + 3)))).imp
        (PureDelta0.pair_mem 1 0 (ψ + 2)).not)))))

private theorem ale_iff : (t ⊆ s ∧ ψ ⊆ φ ∧ ∀ u ∈ FS.{u}, ∀ k ∈ ZFSet.omega.{u}, t ⊆ u →
    (∃ v ∈ FS.{u}, v = snoc u k ∧ v ⊆ s) → ZFSet.pair u k ∉ ψ) ↔ ALe s φ t ψ := by
  refine and_congr_right fun _ ↦ and_congr_right fun _ ↦ forall₂_congr fun u hu ↦
    forall₂_congr fun k hk ↦ imp_congr_right fun _ ↦ ⟨fun h h' ↦
      h ⟨_, snoc_mem_finSeqs hu hk, rfl, h'⟩, ?_⟩
  rintro h ⟨_, _, rfl, h'⟩
  exact h h'

/-- The bounded formula for copies, where `p` stands for the finite sequences and `w` for `ω`. -/
private def CopyRaw (F R O e p w : ZFSet.{u}) : Prop :=
  (∀ ξ ∈ O, ∃ s ∈ p, ∃ φ ∈ F, ZFSet.pair ξ (ZFSet.pair s φ) ∈ e) ∧
  (∀ s ∈ p, ∀ φ ∈ F, ∃ ξ ∈ O, ZFSet.pair ξ (ZFSet.pair s φ) ∈ e) ∧
  (∃ z ∈ O, z = ∅ ∧ ZFSet.pair z (ZFSet.pair z z) ∈ e) ∧ (∃ z ∈ F, z = ∅) ∧
  ∀ ξ ∈ O, ∀ η ∈ O, ∀ s ∈ p, ∀ t ∈ p, ∀ φ ∈ F, ∀ ψ ∈ F,
    ZFSet.pair ξ (ZFSet.pair s φ) ∈ e → ZFSet.pair η (ZFSet.pair t ψ) ∈ e →
      (ZFSet.pair ξ η ∈ R ↔ t ⊆ s ∧ ψ ⊆ φ ∧ ∀ u ∈ p, ∀ k ∈ w, t ⊆ u →
        (∃ v ∈ p, v = snoc u k ∧ v ⊆ s) → ZFSet.pair u k ∉ ψ)

private theorem delta0_copyRaw (F R O e p w : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    CopyRaw (ρ F) (ρ R) (ρ O) (ρ e) (ρ p) (ρ w)) :=
  (PureDelta0.ball O (PureDelta0.bex (p + 1) (PureDelta0.bex (F + 2) (code 2 1 0 (e + 3))))).and
    ((PureDelta0.ball p (PureDelta0.ball (F + 1) (PureDelta0.bex (O + 2) (code 0 2 1 (e + 3))))).and
    ((PureDelta0.bex O ((PureDelta0.isEmpty 0).and (code 0 0 0 (e + 1)))).and
    ((PureDelta0.bex F (PureDelta0.isEmpty 0)).and
    (PureDelta0.ball O (PureDelta0.ball (O + 1) (PureDelta0.ball (p + 2) (PureDelta0.ball (p + 3)
      (PureDelta0.ball (F + 4) (PureDelta0.ball (F + 5) ((code 5 3 1 (e + 6)).imp
        ((code 4 2 0 (e + 6)).imp ((PureDelta0.pair_mem 5 4 (R + 6)).iff
          (delta0_ale (w + 6) (p + 6) 2 3 1 0)))))))))))))

private theorem copyRaw_iff : CopyRaw F R O e FS ZFSet.omega ↔ IsCopy F R O e := by
  unfold CopyRaw
  simp only [ale_iff]
  exact ⟨fun ⟨a, b, c, d, e⟩ ↦ ⟨a, b, c, d, e⟩, fun ⟨a, b, c, d, e⟩ ↦ ⟨a, b, c, d, e⟩⟩

/-- The assignment `R, S, O, c, c, …`. -/
@[expose] def env (R S O c : ZFSet.{u}) : ℕ → ZFSet.{u} :=
  envCons R (envCons S (envCons O fun _ ↦ c))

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

private theorem raw_iff (hB : B ∈ N) (hS : S ∈ N) : Raw N (env R S O (ZFSet.pair FS B)) ↔
    ∃ e ∈ N, IsCopy (small N B S) R O e := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have hP {D : ZFSet.{u}} (hD : D ∈ N) : D ∈ powersetIn N ZFSet.omega ↔ D ⊆ ZFSet.omega.{u} :=
    (mem_powersetIn hw).trans (and_iff_right hD)
  have hF {φ : ZFSet.{u}} (hφ : φ ∈ N) : φ ∈ small N B S ↔
      (∀ z ∈ φ, ∃ u ∈ FS.{u}, ∃ k ∈ ZFSet.omega.{u}, z = ZFSet.pair u k) ∧
      ∀ u ∈ FS.{u}, ∀ D ∈ powersetIn N ZFSet.omega.{u}, Often (· ∈ D) →
        (∀ k ∈ D, ZFSet.pair u k ∈ φ) → Caught B S D := by
    refine ZFSet.mem_sep.trans (and_congr_left fun _ ↦ ?_)
    rw [mem_powersetIn (prod_mem FS_mem hw), and_iff_right hφ]
    exact forall₂_congr fun z _ ↦ ZFSet.mem_prod
  have hext {X Y : ZFSet.{u}} (hX : X ∈ N) (hY : Y ∈ N) (h : ∀ x ∈ N, x ∈ X ↔ x ∈ Y) : X = Y :=
    ZFSet.ext fun x ↦ ⟨fun hx ↦ (h x (TransitiveModel.trans hX hx)).mp hx,
      fun hx ↦ (h x (TransitiveModel.trans hY hx)).mpr hx⟩
  constructor
  · rintro ⟨p, B', he, _, -, rfl, P, hPN, hPP, F, hFN, hFF, e, heN, hc⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (show ZFSet.pair FS B = ZFSet.pair p B' from he)
    obtain rfl : P = powersetIn N ZFSet.omega := hext hPN (powersetIn_mem hw) fun D hD ↦
      (hPP D hD).trans (hP hD).symm
    obtain rfl : F = small N B S := hext hFN (small_mem hB hS) fun φ hφ ↦
      (hFF φ hφ).trans ((and_congr_right fun _ ↦ small_pred).trans (hF hφ).symm)
    exact ⟨e, heN, copyRaw_iff.mp hc⟩
  · rintro ⟨e, he, hc⟩
    exact ⟨FS, B, rfl, _, hw, rfl, _, powersetIn_mem hw, fun D hD ↦ hP hD, _, small_mem hB hS,
      fun φ hφ ↦ (hF hφ).trans (and_congr_right fun _ ↦ small_pred.symm), e, he,
        copyRaw_iff.mpr hc⟩

/-- The first-order property that defines the iterands. -/
theorem exists_property : ∃ Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop, PureFormula Φ ∧
    ∀ (N : Set ZFSet.{u}) [TransitiveModel N] (R O B S : ZFSet.{u}), B ∈ N → S ∈ N →
      (Φ N (env R S O (ZFSet.pair FS B)) ↔ ∃ e ∈ N, IsCopy (small N B S) R O e) :=
  ⟨Raw, pureFormula_raw, fun _ _ _ _ _ _ hB hS ↦ raw_iff hB hS⟩

/-- Under the continuum hypothesis the forcing has a copy on `ω₁`. -/
theorem exists_isCopy (hCH : CHIn N) (hB : B ∈ N) (hS : S ∈ N) :
    ∃ R ∈ N, R ⊆ ZFSet.prod (aleph1In N) (aleph1In N) ∧
    ∃ e ∈ N, IsCopy (small N B S) R (aleph1In N) e := by
  have hW : ZFSet.omega.{u} ∈ N := omega_mem
  have h1 : aleph1In N ∈ N := aleph1In_mem
  have hFS : FS.{u} ∈ N := FS_mem
  let F := small N B S
  have hFM : F ∈ N := small_mem hB hS
  have hFi : HasInjectionIn N F (aleph1In N) := by
    have hp := prod_mem hFS hW
    refine hasInjectionIn_trans hFM (powersetIn_mem hp) h1 (hasInjectionIn_of_subset hFM
      fun f hf ↦ (ZFSet.mem_sep.mp hf).1)
      (hasInjectionIn_trans (powersetIn_mem hp) (powersetIn_mem hW) h1
        (hasInjectionIn_powersetIn_of_hasInjectionIn hp hW ?_) hCH)
    exact hasInjectionIn_trans hp (prod_mem hW hW) hW
      (hasInjectionIn_prod_map hFS hW hW hW isCountableIn_finSeqs_omega (hasInjectionIn_refl hW))
      (hasInjectionIn_card_prod_self hW (isCardinalIn_alephNatIn 0) fun _ h ↦ h)
  have hz : ∅ ∈ F := empty_small
  let C := ZFSet.prod FS.{u} F
  have hC : C ∈ N := prod_mem hFS hFM
  have hz0 : ZFSet.pair ∅ ∅ ∈ C := ZFSet.pair_mem_prod.mpr ⟨empty_mem_finSeqs_omega, hz⟩
  have hCi : HasInjectionIn N C (aleph1In N) :=
    hasInjectionIn_trans hC (prod_mem h1 h1) h1 (hasInjectionIn_prod_map hFS hFM h1 h1
      (hasInjectionIn_trans hFS hW h1 isCountableIn_finSeqs_omega
        (hasInjectionIn_of_subset hW omega_subset_aleph1In)) hFi)
      (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In omega_subset_aleph1In)
  obtain ⟨e, he, hef, hes, he0⟩ := exists_pointed h1 hC (omega_subset_aleph1In ZFSet.omega_zero)
    hz0 (hasSurjectionIn_of_hasInjectionIn hC h1 hz0 hCi)
  let R := ZFSet.sep (fun p ↦ ∃ ξ ∈ aleph1In N, ∃ η ∈ aleph1In N, p = ZFSet.pair ξ η ∧
    ∃ s ∈ FS.{u}, ∃ t ∈ FS.{u}, ∃ φ ∈ F, ∃ ψ ∈ F, ZFSet.pair ξ (ZFSet.pair s φ) ∈ e ∧
      ZFSet.pair η (ZFSet.pair t ψ) ∈ e ∧ ALe s φ t ψ) (ZFSet.prod (aleph1In N) (aleph1In N))
  have hR : R ∈ N := by
    have hraw := PureDelta0.bex.{u} 1 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and
      (PureDelta0.bex 4 (PureDelta0.bex 5 (PureDelta0.bex 7 (PureDelta0.bex 8
        ((code 5 3 1 10).and ((code 4 2 0 10).and (delta0_ale 11 8 2 3 1 0)))))))))
    refine sep_mem_of_definable ((hraw.toDefinable1 (M := N) [aleph1In N, FS, F, e, ZFSet.omega]
      fun z hz ↦ ?_).of_iff fun p hp ↦ ?_) (prod_mem h1 h1)
    · simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption
    · simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun ξ ↦ and_congr_right fun _ ↦ exists_congr fun η ↦
        and_congr_right fun _ ↦ and_congr_right fun _ ↦ exists_congr fun s ↦
        and_congr_right fun _ ↦ exists_congr fun t ↦ and_congr_right fun _ ↦
        exists_congr fun φ ↦ and_congr_right fun _ ↦ exists_congr fun ψ ↦
        and_congr_right fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ ale_iff
  refine ⟨R, hR, ZFSet.sep_subset, e, he, ⟨fun ξ hξ ↦ ?_, fun s hs φ hφ ↦ ?_, ⟨∅,
    omega_subset_aleph1In ZFSet.omega_zero, rfl, he0⟩, ⟨∅, hz, rfl⟩, ?_⟩⟩
  · obtain ⟨c, hc, -⟩ := hef.2 ξ hξ
    obtain ⟨s, hs, φ, hφ, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hef.1 hc)).2
    exact ⟨s, hs, φ, hφ, hc⟩
  · obtain ⟨ξ, hξ, h⟩ := hes _ (ZFSet.pair_mem_prod.mpr ⟨hs, hφ⟩)
    exact ⟨ξ, hξ, h⟩
  · intro ξ hξ η hη s hs t ht φ hφ ψ hψ h h'
    constructor
    · intro hp
      obtain ⟨-, ξ', -, η', -, hp, s', -, t', -, φ', -, ψ', -, h1, h2, hle⟩ := ZFSet.mem_sep.mp hp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((isFunction_of_isFunc hef).2 _ _ _ h h1)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((isFunction_of_isFunc hef).2 _ _ _ h' h2)
      exact hle
    · exact fun hle ↦ ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩, ξ, hξ, η, hη, rfl,
        s, hs, t, ht, φ, hφ, ψ, hψ, h, h', hle⟩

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

omit h in
/-- Conditions with the same finite sequence form centred sets, and there are countably many
finite sequences. -/
theorem isSigmaCentredIn (h : IsCopy (small N B S) R O e) (hB : B ∈ N) (hS : S ∈ N)
    {P : ForcingPoset N} (hP : P.P = O) (hR : P.le = R) (he : e ∈ N) : IsSigmaCentredIn N P := by
  subst hP hR
  have hW : ZFSet.omega.{u} ∈ N := omega_mem
  have hFS : FS.{u} ∈ N := FS_mem
  let F := small N B S
  have hFM : F ∈ N := small_mem hB hS
  have hz : ∅ ∈ F := empty_small
  have hQ : powersetIn N P.P ∈ N := powersetIn_mem P.P_mem
  let C (s : ZFSet.{u}) := ZFSet.sep (fun ξ ↦ ∃ φ ∈ F, ZFSet.pair ξ (ZFSet.pair s φ) ∈ e) P.P
  have hC {s : ZFSet.{u}} (hs : s ∈ FS.{u}) : C s ∈ powersetIn N P.P := by
    refine (mem_powersetIn P.P_mem).mpr ⟨?_, ZFSet.sep_subset⟩
    have hraw := PureDelta0.bex.{u} 1 (code 1 3 0 4)
    refine sep_mem_of_definable ((hraw.toDefinable1 (M := N) [F, s, e]
      fun z hz ↦ ?_).of_iff fun p hp ↦ ?_) P.P_mem
    · simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl
      exacts [hFM, TransitiveModel.trans hFS hs, he]
    · simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
  let g := ZFSet.sep (fun p ↦ ∃ s ∈ FS.{u}, ∃ X ∈ powersetIn N P.P, p = ZFSet.pair s X ∧
    ∀ ξ ∈ P.P, ξ ∈ X ↔ ∃ φ ∈ F, ZFSet.pair ξ (ZFSet.pair s φ) ∈ e)
      (ZFSet.prod FS (powersetIn N P.P))
  have hg : g ∈ N := by
    have hraw := PureDelta0.bex.{u} 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
      (PureDelta0.ball 5 ((PureDelta0.mem 0 1).iff (PureDelta0.bex 7 (code 1 3 0 9))))))
    refine sep_mem_of_definable ((hraw.toDefinable1 (M := N) [FS, powersetIn N P.P, P.P, F, e]
      fun z hz ↦ ?_).of_iff fun p hp ↦ ?_) (prod_mem hFS hQ)
    · simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl
      exacts [hFS, hQ, P.P_mem, hFM, he]
    · simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
  have hgm {s X : ZFSet.{u}} : ZFSet.pair s X ∈ g ↔ s ∈ FS.{u} ∧ X = C s := by
    constructor
    · intro hp
      obtain ⟨hp, s', hs, X', hX, he, hi⟩ := ZFSet.mem_sep.mp hp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      refine ⟨hs, ZFSet.ext fun ξ ↦ ⟨fun hξ ↦ ?_, fun hξ ↦ ?_⟩⟩
      · have := ((mem_powersetIn P.P_mem).mp hX).2 hξ
        exact ZFSet.mem_sep.mpr ⟨this, (hi ξ this).mp hξ⟩
      · exact (hi ξ (ZFSet.mem_sep.mp hξ).1).mpr (ZFSet.mem_sep.mp hξ).2
    · rintro ⟨hs, rfl⟩
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hC hs⟩, s, hs, _, hC hs, rfl,
        fun ξ hξ ↦ ZFSet.mem_sep.trans (and_iff_right hξ)⟩
  have hr : ran g ∈ N := ran_mem hg
  refine ⟨ran g, hr, ?_, fun X hX ↦ ?_, fun ξ hξ ↦ ?_⟩
  · refine hasInjectionIn_trans hr hFS hW (hasInjectionIn_of_hasSurjectionIn hr hFS
      ⟨g, hg, ⟨fun p hp ↦ ?_, fun s hs ↦ ⟨C s, hgm.mpr ⟨hs, rfl⟩, fun X hX ↦ (hgm.mp hX).2⟩⟩,
        fun X hX ↦ ?_⟩) isCountableIn_finSeqs_omega
    · obtain ⟨s, hs, X, hX, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hp)
      exact ZFSet.pair_mem_prod.mpr ⟨hs, mem_ran.mpr ⟨s, hp⟩⟩
    · obtain ⟨s, hs⟩ := mem_ran.mp hX
      exact ⟨s, (hgm.mp hs).1, hs⟩
  · obtain ⟨s, hsX⟩ := mem_ran.mp hX
    obtain ⟨hs, rfl⟩ := hgm.mp hsX
    refine ⟨ZFSet.sep_subset, fun A hA hAC ⟨n, f, hf, hfb⟩ ↦ ?_⟩
    have aux (k : ℕ) : ∀ B ∈ N, B ⊆ C s → ∀ g ∈ N, IsBijection (zfNat k) B g →
        ∃ ξ ∈ C s, ∀ η ∈ B, ZFSet.pair ξ η ∈ P.le := by
      induction k with
      | zero =>
        intro B _ _ g _ hgB
        obtain ⟨ξ, hξ, hc⟩ := h.surj s hs ∅ hz
        refine ⟨ξ, ZFSet.mem_sep.mpr ⟨hξ, ∅, hz, hc⟩, fun η hη ↦ ?_⟩
        obtain ⟨i, hi, _⟩ := hgB.2.2 η hη
        exact (ZFSet.notMem_empty _ hi).elim
      | succ k ih =>
        intro B hB hBC g hg hgB
        obtain ⟨η, hη, h1, h2, h3⟩ := b3_isBijection_sdiff_singleton hB hg hgB
        obtain ⟨ξ, hξ, hle⟩ := ih _ h1 (fun x hx ↦ hBC (ZFSet.mem_sdiff.mp hx).1) _ h2 h3
        obtain ⟨hξP, φ, hφ, hcξ⟩ := ZFSet.mem_sep.mp hξ
        obtain ⟨hηP, ψ, hψ, hcη⟩ := ZFSet.mem_sep.mp (hBC hη)
        have hχ := union_small hφ hψ
        obtain ⟨ζ, hζ, hcζ⟩ := h.surj s hs _ hχ
        refine ⟨ζ, ZFSet.mem_sep.mpr ⟨hζ, _, hχ, hcζ⟩, fun x hx ↦ ?_⟩
        by_cases hxη : x = η
        · subst hxη
          exact (h.le_iff ζ hζ x hηP s hs s hs _ hχ ψ hψ hcζ hcη).mpr
            (.of_subset fun _ h ↦ ZFSet.mem_union.mpr (.inr h))
        · exact h.trans hζ hξP (ZFSet.mem_sep.mp (hBC hx)).1
            ((h.le_iff ζ hζ ξ hξP s hs s hs _ hχ φ hφ hcζ hcξ).mpr
              (.of_subset fun _ h ↦ ZFSet.mem_union.mpr (.inl h)))
            (hle x (ZFSet.mem_sdiff.mpr ⟨hx, fun h ↦ hxη (ZFSet.mem_singleton.mp h)⟩))
    obtain ⟨ξ, hξ, hle⟩ := aux n A hA hAC f hf hfb
    exact ⟨ξ, (ZFSet.mem_sep.mp hξ).1, hle⟩
  · obtain ⟨s, hs, φ, hφ, hc⟩ := h.total ξ hξ
    exact ⟨C s, mem_ran.mpr ⟨s, hgm.mpr ⟨hs, rfl⟩⟩, ZFSet.mem_sep.mpr ⟨hξ, φ, hφ, hc⟩⟩

end IsCopy

end Avoid

end TopologyByExample.Forcing
