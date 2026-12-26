/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.NumericalTests

/-!
# Imposing simultaneous degree and distinctness bounds

The earlier requirements may be strengthened by tests already
accepted by the filter. Retain all the bounds and distinctness
conditions on the parameters where they hold.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

/-- Finite families of tests can be read simultaneously. -/
theorem binary_each (a : Algebra S B) {ι : Type*} [Finite ι]
    {R : ι → ZFSet.{u} → ZFSet.{u} → Prop} (h : ∀ i, Binary S B (R i)) :
    Binary S B fun t l ↦ ∀ i, R i t l := by
  have hh (s : Set ι) (hs : s.Finite) : Binary S B fun t l ↦ ∀ i ∈ s, R i t l := by
    induction s, hs using Set.Finite.induction_on with
    | empty => exact Read.of_iff a.toDomain (Read.prop a True) fun _ _ ↦ by simp
    | @insert i s _ _ ih =>
      exact Read.of_iff a.toDomain (Read.and a (h i) ih) fun _ _ ↦ by simp
  exact Read.of_iff a.toDomain (hh Set.univ Set.finite_univ) fun _ _ ↦ by simp

namespace Motive

open Language Germ Walsh Program

variable {W v t Z : ZFSet.{u}} {n p : ℕ} {P J : Size.{u}} {K : Columns.{u}}

variable (A : Motive S B W n p)

/-- The simultaneous restrictions on the letter. -/
def Tame (d : ℕ) (t l : ZFSet.{u}) :=
  A.prior t l ∧ (∀ i j, atLetter (A.names i) t l = atLetter (A.names j) t l → i = j) ∧
    ∀ j, Weight (A.field t l j) d d

theorem tame_test (D : Frame V S X B) (hs : Stored V S B) (d : ℕ) :
    Binary S B (A.Tame d) := by
  obtain ⟨C, k, -, hc⟩ := Device.prepare D hs
  let := numerical D hs
  have a := D.alg
  have ht (j) := Device.sizes (m := language D) hc (A.written j)
  choose g hg he using ht
  let R t l i j := ((∃ z ∈ S, row (A.names i) (ZFSet.pair t l) z ∧
    row (A.names j) (ZFSet.pair t l) z) → i = j)
  have hr : Binary S B fun t l ↦ A.prior t l ∧ (∀ i j, R t l i j) ∧
      ∀ j, row (g j) (ZFSet.pair t (zfNat d)) l := by
    refine Read.and a A.test (Read.and a ?_ ?_)
    · refine binary_each a (R := fun i t l ↦ ∀ j, R t l i j) fun i ↦ ?_
      refine binary_each a (R := fun j t l ↦ R t l i j) fun j ↦ ?_
      unfold R
      trace_def a [binary_row a (A.lists i).mem, binary_row a (A.lists j).mem]
    refine binary_each a (R := fun j t l ↦ row (g j) (ZFSet.pair t (zfNat d)) l) fun j ↦ ?_
    exact (binary_row a (hg j)).app (.pair (.var 0) (.const (a.nat (zfNat_mem_omega d)))) (.var 1)
  refine Read.of_iff a.toDomain hr fun ρ hρ ↦ and_congr_right fun h ↦ ?_
  have hl := A.nat h
  refine and_congr (forall_congr' fun i ↦ forall_congr' fun j ↦ ?_)
    (forall_congr' fun j ↦ (he _ _ (hρ 0) _ hl _ (zfNat_mem_omega d)).trans (hc.bounded ..))
  have hf := A.lists i
  have hf' := A.lists j
  unfold R
  apply imp_congr_left
  simp only [hf.at_iff (hρ 0) hl, hf'.at_iff (hρ 0) hl]
  exact ⟨fun ⟨_, _, e, e'⟩ ↦ e.trans e'.symm,
    fun e ↦ ⟨_, hf'.name (hρ 0) hl, e, rfl⟩⟩

/-- Retain this smaller family of earlier requests. -/
def refineAt (D : Frame V S X B) (hs : Stored V S B) (d : ℕ) : Motive S B W n p :=
  { A with prior := A.Tame d, test := A.tame_test D hs d, nat := fun _ _ h ↦ A.nat h.1 }

open Filter CaptureGuides

/-- Simultaneous restrictions which hold on the filter. -/
structure Live {U : ZFSet.{u}} (hu : Ultra V U) (t : ZFSet.{u}) (d : ℕ) : Prop where
  /-- Every name is allowed. -/
  pool : A.Allowed t
  /-- The earlier conditions, degree bounds and inequalities are large. -/
  prior : ∀ᶠ l in letters hu, A.Tame d t l
  /-- No label is constant on the filter. -/
  moving : ∀ i, ∀ z ∈ S, ∀ᶠ l in letters hu, atLetter (A.names i) t l ≠ z
  /-- The coefficient bounds are large. -/
  faint : ∀ j m, ∀ᶠ l in letters hu, ∀ s, |A.field t l j s| ≤ threshold m

variable {A} {U a : ZFSet.{u}} {hu : Ultra V U} {d : ℕ}

theorem Live.ready (h : A.Live hu t d) (ht : t ∈ S)
    (D : Frame V S X B) (hs : Stored V S B)
    (hj : ∀ R, (∀ᶠ l in letters hu, R l) → J R) : (A.refineAt D hs d).Ready J t d := by
  refine ⟨h.pool, fun _ hl _ _ ↦ hl.2.1 _ _, fun _ hl ↦ hl.2.2, fun m ↦ hj _ ?_⟩
  refine h.prior.and (Eventually.and ?_ (eventually_all.mpr fun j ↦ h.faint j m))
  apply eventually_all.mpr
  intro i
  apply eventually_all.mpr
  intro j
  exact (Set.finite_Iio m).eventually_all.mpr fun k _ ↦ h.moving i _ ((A.lists j).seq_mem ht k)

end Motive

end TopologyByExample.Forcing.CaptureSmall
