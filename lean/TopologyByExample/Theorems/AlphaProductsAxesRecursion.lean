/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsAxesBlocks
public import TopologyByExample.Axioms.PseudoIntersectionTower
import all TopologyByExample.Theorems.AlphaProductsPlans

/-!
# One family of supports for all finite powers of the axes

At each stage add one support of each height. Empty supports are
permitted. When a row-finite set has no finite cover modulo finite,
a new support of height zero can ensure it fails a test on side one.
When a feasible list of candidates occurs, add the blocks given by
simultaneous selection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Cardinal

namespace TopologyByExample.Alpha.Axes

open TopologyByExample.Alpha.Matrix Crossed CardinalCharacteristics

variable {I : Type}

/-- Structure required of the completed family of supports. -/
structure Complete (P : Supports I) : Prop where
  /-- Each support meets every row finitely. -/
  rows : ∀ i, RowFinite (P i)
  /-- Distinct supports have finite intersection. -/
  ad : ∀ ⦃i j⦄, i ≠ j → (P i ∩ P j).Finite
  /-- Every row-finite set is covered modulo finite by finitely many supports,
  or meets a support of height zero in an infinite set. -/
  cover : ∀ A, RowFinite A → Strong.Covered (fun _ ↦ P) A ∨ ∃ i, (A ∩ P (0, i)).Infinite
  /-- Each possible list of candidates is resolved using a block at every height. -/
  resolve : ∀ x s, Possible P x s → ∃ i, Resolves P x s (fun a ↦ P (a, i))

private structure Step where
  block : ℕ → Set D
  rows : ∀ i, RowFinite (block i)
  disj : Pairwise (Disjoint on block)

private abbrev Task := Set D ⊕ (Tuple × Candidates)

private def flatten (t : I → Step) : Supports I := fun j ↦ (t j.2).block j.1

private def Works (P : Supports I) (t : Step) (d : Task) : Prop :=
  (∀ j n, (P j ∩ t.block n).Finite) ∧
  match d with
  | .inl A => RowFinite A → Strong.Covered (fun _ ↦ P) A ∨ (A ∩ t.block 0).Infinite
  | .inr (x, s) => Possible P x s → Resolves P x s t.block

private def empty : Step :=
  ⟨fun _ ↦ ∅, fun _ _ ↦ by simp, fun _ _ _ ↦ disjoint_empty _⟩

private theorem step (P : Supports I) (hi : #(ℕ × I) < pseudoIntersectionNumber) (d : Task) :
    ∃ t, Works P t d := by
  rcases d with A | ⟨x, s⟩
  · by_cases h : RowFinite A ∧ ¬Strong.Covered (fun _ ↦ P) A
    · obtain ⟨B, hb, ho, hi⟩ := Strong.choose_right hi h.1 h.2
      let C (a : ℕ) := if a = 0 then B else (∅ : Set D)
      have hr (a : ℕ) : RowFinite (C a) := by
        cases a with
        | zero => exact hb
        | succ n => intro i; simp [C]
      have hd : Pairwise (Disjoint on C) := by
        intro a b h
        change Disjoint (C a) (C b)
        by_cases ha : a = 0
        · subst a
          simp [C, Ne.symm h]
        simp [C, ha]
      refine ⟨⟨C, hr, hd⟩, fun i n ↦ ?_, fun _ ↦ .inr hi⟩
      cases n with
      | zero => exact ho i
      | succ n => simp [C]
    exact ⟨empty, by simp [empty], fun hr ↦
      .inl (Classical.byContradiction fun hn ↦ h ⟨hr, hn⟩)⟩
  by_cases h : Possible P x s
  · obtain ⟨B, hb, hd, ho, hr⟩ := choose_blocks hi h
    exact ⟨⟨B, hb, hd⟩, ho, fun _ ↦ hr⟩
  exact ⟨empty, by simp [empty], fun he ↦ (h he).elim⟩

private abbrev Level := continuum.{0}.ord.ToType

private theorem size : #Level = 𝔠 := by simp [Level]

private theorem enumeration : ∃ e : Level → Task, Surjective e := by
  have hx : #Tuple = 𝔠 := by
    simp only [Tuple, mk_arrow, lift_id, mk_nat, mk_eq_aleph0 D, aleph0_power_aleph0,
      continuum_power_aleph0]
  have hy : #Candidates = 𝔠 := by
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

/-- Under 𝔭 = 𝔠 there are supports at all heights resolving every feasible list. -/
theorem exists_complete (h : pseudoIntersectionNumber = 𝔠) :
    ∃ (I : Type) (P : Supports I), Complete P := by
  obtain ⟨e, he⟩ := enumeration
  let P := flatten (stage h e)
  let inc (a : Level) (b : Iio a) := b.val
  refine ⟨_, P, fun j ↦ (stage h e j.2).rows j.1, ?_, ?_, ?_⟩
  · rintro ⟨i, a⟩ ⟨j, b⟩ hij
    rcases lt_trichotomy a b with hab | rfl | hba
    · exact (spec h e b).1 (i, ⟨a, hab⟩) j
    · have hn : i ≠ j := fun h ↦ hij (by rw [h])
      exact finite_empty.subset (disjoint_iff_inter_eq_empty.mp
        ((stage h e a).disj hn)).subset
    rw [inter_comm]
    exact (spec h e a).1 (j, ⟨b, hba⟩) i
  · intro A hr
    obtain ⟨a, ha⟩ := he (.inl A)
    have hs := (spec h e a).2
    rw [ha] at hs
    rcases hs hr with h | h
    · exact .inl (h.extend (liftIndex (inc a)) fun _ _ ↦ rfl)
    exact .inr ⟨a, h⟩
  intro x s hs
  obtain ⟨a, ha⟩ := he (.inr (x, s))
  have ht := (spec h e a).2
  rw [ha] at ht
  exact ⟨a, (ht (hs.restrict (inc a) fun _ ↦ rfl)).extend (inc a) fun _ ↦ rfl⟩

end TopologyByExample.Alpha.Axes
