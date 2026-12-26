/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Localization.Represented
public import TopologyByExample.Forcing.Cichon.Preparation.Names

/-!
# Passing between real names and countable calculations on points

The partition of unity of an integer name selects a unique integer at
every evaluation preserving its join. Conversely, if the fibres of an
integer-valued function are represented, the representing values form a
partition of unity in the original algebra.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u v w

open Filter hiding map_inf map_bot map_top

namespace TopologyByExample.Forcing.Point

open Preparation

variable {B : Type u} [CompleteBooleanAlgebra B]

theorem eventually_iSup₂ {ι : Sort v} [Countable ι] {κ : ι → Sort w}
    (f : ∀ i, κ i → B) :
    ∀ᶠ w in evaluations B, w (⨆ i, ⨆ j, f i j) ↔ ∃ i j, w (f i j) := by
  filter_upwards [eventually_iSup (fun i ↦ ⨆ j, f i j),
    eventually_countable_forall.mpr (fun i ↦ eventually_iSup (f i))] with w hw hw'
  exact hw.trans (exists_congr hw')

theorem eventually_iInf₂ {ι : Sort v} [Countable ι] {κ : ι → Sort w}
    (f : ∀ i, κ i → B) :
    ∀ᶠ w in evaluations B, w (⨅ i, ⨅ j, f i j) ↔ ∀ i j, w (f i j) := by
  filter_upwards [eventually_iInf (fun i ↦ ⨅ j, f i j),
    eventually_countable_forall.mpr (fun i ↦ eventually_iInf (f i))] with w hw hw'
  exact hw.trans (forall_congr' hw')

open Classical in
/-- Read the integer at a point, using zero if its partition is missed. -/
def read (w : Point B) (x : NatName B) : ℕ :=
  if h : ∃ i, w (x.val i) then h.choose else 0

theorem eventually_read (x : NatName B) :
    ∀ᶠ w in evaluations B, ∀ i, w (x.val i) ↔ read w x = i := by
  filter_upwards [eventually_iSup x.val] with w hw
  have hex := hw.mp (by rw [x.total, map_top]; trivial)
  intro i
  unfold read
  rw [dite_eq_left hex]
  constructor
  · intro hi
    by_contra hne
    have h : w (x.val hex.choose ⊓ x.val i) := by
      rw [map_inf]
      exact ⟨hex.choose_spec, hi⟩
    rw [disjoint_iff.mp (x.disjoint hne), map_bot] at h
    exact h
  · rintro rfl
    exact hex.choose_spec

theorem readable_read (x : NatName B) : Readable fun w ↦ read w x :=
  fun i ↦ ⟨x.val i, (eventually_read x).mono fun _ h ↦ h i⟩

/-- Read a Baire real coordinate by coordinate. -/
def real (w : Point B) (x : RealName B) : ℕ → ℕ := fun n ↦ read w (x n)

/-- Realize an integer-valued calculation by a name. -/
theorem Readable.name {f : Point B → ℕ} (hf : Readable f) :
    ∃ x : NatName B, ∀ᶠ w in evaluations B, read w x = f w := by
  choose b hb using hf
  have hall : ∀ᶠ w in evaluations B, ∀ i, w (b i) ↔ f w = i := eventually_countable_forall.mpr hb
  have ht : (⨆ i, b i) = ⊤ := by
    refine top_unique (le_of_eventually ?_)
    filter_upwards [hall] with w hw _
    exact OrderHomClass.mono w (le_iSup b (f w)) ((hw _).mpr rfl)
  have hd : Pairwise fun i j ↦ Disjoint (b i) (b j) := by
    intro i j hne
    refine disjoint_iff_inf_le.mpr (le_of_eventually ?_)
    filter_upwards [hall] with w hw hh
    rw [map_inf] at hh
    exact (hne (((hw i).mp hh.1).symm.trans ((hw j).mp hh.2))).elim
  let x : NatName B := ⟨b, ht, hd⟩
  refine ⟨x, ?_⟩
  filter_upwards [hall, eventually_read x] with w hw hx
  exact (hx (f w)).mp ((hw (f w)).mpr rfl)

/-- Realize a countable sequence of integer-valued calculations by a real name. -/
theorem real_name {f : Point B → ℕ → ℕ} (h : ∀ n, Readable (fun w ↦ f w n)) :
    ∃ x : RealName B, ∀ᶠ w in evaluations B, real w x = f w := by
  choose x hx using fun n ↦ (h n).name
  refine ⟨x, ?_⟩
  filter_upwards [eventually_countable_forall.mpr hx] with w hw
  exact funext hw

end TopologyByExample.Forcing.Point
