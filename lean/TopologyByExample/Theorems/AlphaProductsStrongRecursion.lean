/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsStrongSystem
public import TopologyByExample.Axioms.PseudoIntersectionTower
import all TopologyByExample.Theorems.AlphaProductsPlans

/-!
# Simultaneous construction of supports for the paired matrices

Under 𝔭 = 𝔠 we can treat every countable list of candidate tuples and every
possible complement of a right neighbourhood. Each stage adds a countable
list of left supports and one right support. We may take any of these empty.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Cardinal

namespace TopologyByExample.Alpha.Crossed.Strong

open TopologyByExample.Alpha.Matrix CardinalCharacteristics

private structure Step where
  left : ℕ → Set D
  right : Set D
  lf : ∀ i, RowFinite (left i)
  rf : RowFinite right
  disj : Pairwise (Disjoint on left)
  orth : ∀ i, (left i ∩ right).Finite

private abbrev Task := Set D ⊕ (Tuple × Array)

private def flatten {J : Type} (t : J → Step) : Supports (ℕ × J) :=
  fun b j ↦ if b then (t j.2).right else (t j.2).left j.1

private def Works {I : Type} (F : Supports I) (t : Step) (d : Task) : Prop :=
  (∀ b i n, (F b i ∩ t.left n).Finite) ∧ (∀ i, (F false i ∩ t.right).Finite) ∧
  match d with
  | .inl A => RowFinite A → Covered F A ∨ (A ∩ t.right).Infinite
  | .inr (x, s) => Feasible F x s → Resolves F x s t.left

private theorem zero_rows : RowFinite ∅ := by intro i; simp

private theorem zero_disj : Pairwise (Disjoint on (fun _ : ℕ ↦ (∅ : Set D))) :=
  fun _ _ _ ↦ disjoint_empty _

private theorem step {I : Type} (F : Supports I) (hi : #I < pseudoIntersectionNumber)
    (d : Task) : ∃ t, Works F t d := by
  let empty : Step := ⟨fun _ ↦ ∅, ∅, fun _ ↦ zero_rows, zero_rows, zero_disj, by simp⟩
  rcases d with A | ⟨x, s⟩
  · by_cases h : RowFinite A ∧ ¬Covered F A
    · obtain ⟨B, hb, ho, hi⟩ := choose_right hi h.1 h.2
      exact ⟨⟨fun _ ↦ ∅, B, fun _ ↦ zero_rows, hb, zero_disj, by simp⟩,
        by simp, ho, fun _ ↦ .inr hi⟩
    exact ⟨empty, by simp [empty], by simp [empty], fun hr ↦
      .inl (Classical.byContradiction fun hn ↦ h ⟨hr, hn⟩)⟩
  by_cases h : Feasible F x s
  · obtain ⟨P, hp, hd, ho, hr⟩ := choose_blocks hi h
    exact ⟨⟨P, ∅, hp, zero_rows, hd, by simp⟩, ho, by simp, fun _ ↦ hr⟩
  exact ⟨empty, by simp [empty], by simp [empty], fun he ↦ (h he).elim⟩

private abbrev Level := continuum.{0}.ord.ToType

private theorem size : #Level = 𝔠 := by simp [Level]

private theorem enumeration : ∃ e : Level → Task, Surjective e := by
  have hx : #Tuple = 𝔠 := by
    rw [mk_arrow, lift_id, lift_id, mk_eq_aleph0 D, mk_eq_aleph0 Coord, aleph0_power_aleph0]
  have hy : #Array = 𝔠 := by
    rw [mk_arrow, lift_id, lift_id, hx, mk_eq_aleph0 (ℕ × ℕ), continuum_power_aleph0]
  have he : #Task = #Level := by
    simp only [Task, size, mk_sum, mk_prod, lift_id, mk_set, mk_eq_aleph0 D, hx, hy,
      two_power_aleph0, mul_eq_self aleph0_le_continuum, add_eq_self aleph0_le_continuum]
  obtain ⟨e⟩ := Cardinal.eq.mp he.symm
  exact ⟨e, e.surjective⟩

private theorem small (h : pseudoIntersectionNumber = 𝔠) (a : Level) :
    #(ℕ × Iio a) < pseudoIntersectionNumber :=
  PowerMatrices.countable_union <|
    (mk_Iio_lt a (by rw [size, Ordinal.type_toType])).trans_eq (size.trans h.symm)

private def stage (h : pseudoIntersectionNumber = 𝔠) (e : Level → Task) : Level → Step :=
  wellFounded_lt.fix fun a old ↦
    (step (flatten fun b : Iio a ↦ old b.val b.property) (small h a) (e a)).choose

private theorem spec (h : pseudoIntersectionNumber = 𝔠) (e : Level → Task) (a : Level) :
    Works (flatten fun b : Iio a ↦ stage h e b.val) (stage h e a) (e a) := by
  conv => arg 2; rw [stage, WellFounded.fix_eq]
  exact (step (flatten fun b : Iio a ↦ stage h e b.val) (small h a) (e a)).choose_spec

/-- For 𝔭 = 𝔠, there are two families of supports with all required properties. -/
theorem exists_complete (h : pseudoIntersectionNumber = 𝔠) :
    ∃ (I : Type) (F : Supports I), Complete F := by
  obtain ⟨e, he⟩ := enumeration
  let F := flatten (stage h e)
  let inc (a : Level) (i : ℕ × Iio a) := (i.1, i.2.val)
  refine ⟨_, F, ?_, ?_, ?_, ?_, ?_⟩
  · rintro (_ | _) ⟨i, a⟩
    · exact (stage h e a).lf i
    exact (stage h e a).rf
  · rintro ⟨i, a⟩ ⟨j, b⟩ hij
    rcases lt_trichotomy a b with hab | rfl | hba
    · exact (spec h e b).1 false (i, ⟨a, hab⟩) j
    · have hn : i ≠ j := fun h ↦ hij (by rw [h])
      exact finite_empty.subset (disjoint_iff_inter_eq_empty.mp
        ((stage h e a).disj hn)).subset
    rw [inter_comm]
    exact (spec h e a).1 false (j, ⟨b, hba⟩) i
  · rintro ⟨i, a⟩ ⟨j, b⟩
    rcases lt_trichotomy a b with hab | rfl | hba
    · exact (spec h e b).2.1 (i, ⟨a, hab⟩)
    · exact (stage h e a).orth i
    rw [inter_comm]
    exact (spec h e a).1 true (j, ⟨b, hba⟩) i
  · intro A hr hf
    obtain ⟨a, ha⟩ := he (.inl A)
    have hs := (spec h e a).2.2
    rw [ha] at hs
    exact ((hs hr).resolve_right fun hi ↦ hi (hf (0, a))).extend (inc a) fun _ _ ↦ rfl
  intro x s hs
  obtain ⟨a, ha⟩ := he (.inr (x, s))
  have ht := (spec h e a).2.2
  rw [ha] at ht
  refine ⟨fun n ↦ (n, a), fun _ _ hin ↦ (Prod.mk.inj hin).1, ?_⟩
  exact (ht (hs.restrict (inc a) fun _ _ ↦ rfl)).extend (inc a) fun _ _ ↦ rfl

end TopologyByExample.Alpha.Crossed.Strong
