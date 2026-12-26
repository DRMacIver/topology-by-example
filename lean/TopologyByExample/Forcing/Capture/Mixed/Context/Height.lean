/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Context.Table
import TopologyByExample.Forcing.CohenSymmetry.Finite

/-!
# Rank estimates for the names of the vertical orders

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMixed

open TransitiveModel PPointLimit TreePoset CaptureFormula CaptureIteration

open CaptureCanonical CaptureCuts CaptureThreads CaptureStages

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W : Set ZFSet.{u}} [TransitiveModel W]
  {M : CTM.{u}}
  {P : ForcingPoset V} {Q : ForcingPoset V} {Φ : Recipe.{u}} {G J : Set ZFSet.{u}}
  {A B C D E F H I K L S T X Y Z a b c d e f i j k l m n p q r t u v w x y z
    α β γ δ κ θ σ τ : ZFSet.{u}}

/-- A finite list of parameters can be covered by an internal countable set. -/
theorem parameters (l : List ZFSet.{u}) (h : ∀ x ∈ l, x ∈ V) :
    ∃ X ∈ V, IsCountableIn V X ∧ ∀ x ∈ l, x ∈ X := by
  obtain ⟨X, hx, hf, he⟩ := CohenSymmetry.realise_finite (M := V) (s := {x | x ∈ l})
    (List.finite_toSet l) h
  exact ⟨X, hx, isCountableIn_of_isFiniteIn hx hf, fun _ hv ↦ (he _).mpr hv⟩

/-- A rank bound on the inputs to evaluation. -/
structure Height (L : Layout M) (α : ZFSet.{u}) : Prop where
  /-- An internal bound. -/
  mem : α ∈ M.carrier
  /-- An ordinal. -/
  ord : α.IsOrdinal
  /-- Large enough for horizontal orders. -/
  horizontal : L.E.rank < α.rank
  /-- Large enough for all the names. -/
  names : L.names.rank < α.rank
  /-- Large enough for the pairs coding tree nodes. -/
  pairs : (ZFSet.prod (aleph1In M.carrier) (zfNat 2)).rank < α.rank

/-- A single bound works at every generic. -/
theorem height (L : Layout M) : ∃ α, Height L α := by
  obtain ⟨A, ha, -, hs⟩ := parameters (V := M.carrier)
    [L.E, L.names, ZFSet.prod (aleph1In M.carrier) (zfNat 2)]
    (by simp [L.horizontal, L.names_mem, prod_mem aleph1In_mem (zfNat_mem 2)])
  have h (x) (hx : x ∈ [L.E, L.names, ZFSet.prod (aleph1In M.carrier) (zfNat 2)]) :
      x.rank < A.rank.toZFSet.rank := by
    rw [Ordinal.rank_toZFSet]
    exact ZFSet.rank_lt_of_mem (hs x hx)
  exact ⟨_, rank_toZFSet_mem ha, ZFSet.isOrdinal_toZFSet _, h _ (by simp), h _ (by simp),
    h _ (by simp)⟩

/-- A component of a value in a table has strictly smaller rank than the table,
even when application uses the union of all possible entries. -/
theorem rank_component (he : apply E i = ZFSet.pair a b) : a.rank < E.rank := by
  have hu : ({a} : ZFSet) ∈ apply E i := by rw [he]; exact ZFSet.mem_insert _ _
  obtain ⟨c, hc, hv⟩ := ZFSet.mem_sUnion.mp hu
  exact ((ZFSet.rank_lt_of_mem (ZFSet.mem_singleton.mpr (rfl : a = a))).trans
    (ZFSet.rank_lt_of_mem hv)).trans (rank_lt_of_pair_mem_right (ZFSet.mem_sep.mp hc).2)

namespace Height

variable {L : Layout M}

/-- The horizontal forcing is below the bound. -/
theorem hor (h : Height L α) (hi : i ∈ L.δ) : (L.hor hi).P.rank < α.rank :=
  (rank_component (L.read hi)).trans h.horizontal

/-- The evaluated order is below the bound, including when it is a
successor already formed at the preceding cut. -/
theorem vertical (h : Height L α) (hi : i ∈ L.δ) (hp : L.Live G i P) : P.P.rank < α.rank := by
  have hm : ZFSet.pair i (L.code i) ∈ L.names :=
    mem_wfRecGraph.mpr ⟨_, hi, rfl⟩
  have hv : ({P.P} : ZFSet) ∈ val G (L.code i) := by
    rw [hp.code]
    exact ZFSet.mem_insert _ _
  exact (((ZFSet.rank_lt_of_mem (ZFSet.mem_singleton.mpr (rfl : P.P = P.P))).trans
    (ZFSet.rank_lt_of_mem hv)).trans_le (rank_val_le G _)).trans
      ((rank_lt_of_pair_mem_right hm).trans h.names)

end Height

/-- Each horizontal name, including the next name if it is formed here. -/
theorem Layout.name_before (L : Layout M) (hi : i ∈ L.δ) (hj : j ∈ L.δ)
    (hs : j ⊆ insert i i) : IsName (L.hor hi).P (L.code j) := by
  rcases ((L.ord.mem hj).subset_iff_eq_or_mem (ZFSet.isOrdinal_succ (L.ord.mem hi))).mp hs with
    rfl | h
  · exact (L.next_code hi).name (L.code_mem hj)
  have hji := ((L.ord.mem hj).subset_iff_eq_or_mem (L.ord.mem hi)).mpr
    (ZFSet.mem_insert_iff.mp h)
  exact (CaptureStages.lift (G := ∅) (L.cut hj hi hji) (L.name hj).isName).1

end TopologyByExample.Forcing.CaptureMixed
