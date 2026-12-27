/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Word

/-!
# Transgressive families of fibre classes

A transgression includes the fibre representative, an extension, and
a closed base representative of one higher degree whose pullback is
the differential of that extension. Closed factors can be adjoined
without changing this information.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Finset

variable {B E X : SSet.{0}} {f : E ⟶ B} {C : Charts f X}
  {I J K : Type*} {V : Family X I}

/-- A family of fibre extensions with zero differential. -/
def Lifts.Closed (L : Lifts C V) : Prop := ∀ i, d (L.b i) = 0

/-- Extend the unit by the unit. -/
def Lifts.unit (C : Charts f X) : Lifts C (Family.unit X) where
  b _ := unitCo E
  v _ := unitCo X
  normal _ := Normal.one _
  degree _ := (Normal.one _).pure
  trace _ := trace_unit C
  cycle _ := d_unitCo _
  weight _ := by rw [d_unitCo]; exact W.zero _ _
  represents _ := H.one_def.symm

theorem Lifts.unit_closed (C : Charts f X) : (Lifts.unit C).Closed :=
  fun _ ↦ d_unitCo _

/-- The data of positive-degree transgressive classes. -/
structure Transgressive (C : Charts f X) (K : Type*) where
  /-- Degrees in the fibre. -/
  deg : K → ℕ
  positive : ∀ k, 0 < deg k
  /-- Representatives in the base. -/
  a : K → Co B
  /-- Representatives in the total space. -/
  b : K → Co E
  /-- Representatives in the fibre. -/
  v : K → Co X
  norm_a : ∀ k, Normal (deg k + 1) (a k)
  norm_b : ∀ k, Normal (deg k) (b k)
  pure_v : ∀ k, Pure (deg k) (v k)
  cycle_a : ∀ k, d (a k) = 0
  cycle_v : ∀ k, d (v k) = 0
  trace : ∀ k, Trace C (b k) (v k)
  differential : ∀ k, d (b k) = pull f (a k)

namespace Transgressive

variable (T : Transgressive C K) (U : Family B J) (L : Lifts C V)

/-- Transgressions in base cohomology. -/
def base : Family B K :=
  ⟨fun k ↦ T.deg k + 1, fun k ↦ cl (T.a k), fun k ↦ (T.norm_a k).pure.on_cl⟩

/-- The given fibre classes. -/
def fibre : Family X K :=
  ⟨T.deg, fun k ↦ cl (T.v k), fun k ↦ (T.pure_v k).on_cl⟩

/-- The base family with powers of the transgressions as factors. -/
abbrev extended (U : Family B J) : Family B (J × Multiset K) := U.times T.base.powers

/-- The fibre family with square-free products of the given classes as factors. -/
abbrev attached (V : Family X I) : Family X (Finset K × I) := T.fibre.simple.times V

theorem weight (k : K) : W f (T.base.deg k) (d (T.b k)) := by
  rw [T.differential]
  exact weight_pull f (T.norm_a k).pure (T.norm_a k).nrm

theorem two_le (k : K) : 2 ≤ T.base.deg k := Nat.succ_le_succ (T.positive k)

variable [LinearOrder K]

/-- Chosen extensions of the fibre products, with the factors in order. -/
def lifts : Lifts C (T.attached V) where
  b z := word T.b (L.b z.2) z.1
  v z := word T.v (L.v z.2) z.1
  normal z := normal_word T.norm_b (L.normal z.2) z.1
  degree z := pure_word T.pure_v (L.degree z.2) z.1
  trace z := trace_word T.trace (L.trace z.2) z.1
  cycle z := cycle_word T.cycle_v (L.cycle z.2) z.1
  weight z := weight_d_word (fun k _ ↦ (T.weight k).mono (T.two_le k)) (L.weight z.2)
  represents z := by
    rw [cl_word T.cycle_v (L.cycle z.2), L.represents]
    rfl

theorem lifts_empty (i : I) : (T.lifts L).b (∅, i) = L.b i := word_empty _ _

theorem leading_weight (hL : L.Closed) (z : Finset K × I) {q : ℕ}
    (h : ∀ k ∈ z.1, q ≤ T.base.deg k) : W f q (d ((T.lifts L).b z)) :=
  weight_d_word (fun k hk ↦ (T.weight k).mono (h k hk))
    (by rw [hL _]; exact W.zero _ _)

end Transgressive

end TopologyByExample.CellLike
