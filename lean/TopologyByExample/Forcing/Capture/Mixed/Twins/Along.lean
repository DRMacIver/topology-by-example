/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Definability
public import TopologyByExample.Forcing.TreePoset.Fusion
import Mathlib.Data.Set.Finite.Lattice

/-!
# Transporting finite protections

On the common height an isomorphism transports a path by moving
its tree and leaving all its digits unchanged. The induced relation
on finite sets preserves and reflects inclusion.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMarks

open TransitiveModel PPointLimit TreePoset CaptureEvents

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {P : ForcingPoset V}
  {A B C D E F I J K L R S T U X Y Z : ZFSet.{u}}
  {a b c d e f g h i j k l m n p q r s t u v w x y z α β γ δ η θ ξ : ZFSet.{u}}
  {G : Set ZFSet.{u}}

open ProperIteration

variable {K₁ K₂ N N' Q Q₁ Q₂ : ZFSet.{u}}

/-- Two sets of paths correspond by transport of the tree labels. -/
def Along (h B C : ZFSet.{u}) :=
  (∀ d ∈ B, ∃ c ∈ C, Lift h d c) ∧ ∀ c ∈ C, ∃ d ∈ B, Lift h d c

/-- Correspondence is first-order. -/
theorem def_along (hh : h ∈ V) : Definable2 V (Along h) := by
  have hl : Definable2 V (Lift h) :=
    ((pureDelta0_lift 2 0 1).toDefinable2 (M := V) [h] (by simpa using hh)).of_iff
      fun _ _ ↦ Iff.rfl
  unfold Along
  zfdef [hl]

/-- Empty sets correspond. -/
theorem along_empty : Along h ∅ ∅ :=
  ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩

/-- Moving a tree label is single-valued. -/
theorem unique_lift (H : IsoPair V θ K₁ K₂ h) (hu : Lift h d u) (hv : Lift h d v) : u = v := by
  obtain ⟨T, x, rfl, -, rfl⟩ := (lift_iff H).mp hu
  obtain ⟨S, y, he, -, rfl⟩ := (lift_iff H).mp hv
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  rfl

/-- Moving a tree label is injective. -/
theorem injective_lift (H : IsoPair V θ K₁ K₂ h) (hu : Lift h u d) (hv : Lift h v d) : u = v := by
  obtain ⟨T, x, rfl, ht, rfl⟩ := (lift_iff H).mp hu
  obtain ⟨S, y, rfl, hs, he⟩ := (lift_iff H).mp hv
  obtain ⟨he', rfl⟩ := ZFSet.pair_inj.mp he
  rw [H.inj ht hs he']

/-- Corresponding sets grow in the same order. -/
theorem Along.subset (hb : Along h B C) (hd : Along h D E) (H : IsoPair V θ K₁ K₂ h) :
    B ⊆ D ↔ C ⊆ E := by
  constructor
  · intro hs c hc
    obtain ⟨b, hb, hbc⟩ := hb.2 c hc
    obtain ⟨e, he, hbe⟩ := hd.1 b (hs hb)
    exact unique_lift H hbe hbc ▸ he
  intro hs b hb'
  obtain ⟨c, hc, hbc⟩ := hb.1 b hb'
  obtain ⟨d, hd', hdc⟩ := hd.2 c (hs hc)
  exact injective_lift H hdc hbc ▸ hd'

/-- Finite sets of paths in matching pools have corresponding images. -/
theorem along_image (H : IsoPair V θ K₁ K₂ h) (hx : X ∈ V) (hy : Y ∈ V)
    (hl : ∀ d ∈ X, ∃ c ∈ Y, Lift h d c) (hb : B ∈ b3FinSubsetsIn V X) :
    ∃ C ∈ b3FinSubsetsIn V Y, Along h B C := by
  obtain ⟨hs, hf⟩ := (mem_finSubsetsIn_iff hx).mp hb
  let C := ZFSet.sep (fun c ↦ ∃ d ∈ B, Lift h d c) Y
  have hc : Set.Finite {x | x ∈ C} := by
    refine (Set.Finite.biUnion hf (t := fun d ↦ {c | Lift h d c}) fun _ _ ↦
      Set.Subsingleton.finite fun _ hu _ hv ↦ unique_lift H hu hv).subset fun c hc ↦ ?_
    obtain ⟨-, d, hd, hdc⟩ := ZFSet.mem_sep.mp hc
    exact Set.mem_biUnion (show d ∈ {x | x ∈ B} from hd) hdc
  refine ⟨C, (mem_finSubsetsIn_iff hy).mpr ⟨ZFSet.sep_subset, hc⟩, fun d hd ↦ ?_,
    fun _ h ↦ (ZFSet.mem_sep.mp h).2⟩
  obtain ⟨c, hc, hdc⟩ := hl d (hs hd)
  exact ⟨c, ZFSet.mem_sep.mpr ⟨hc, d, hd, hdc⟩, hdc⟩

/-- Finite sets of paths in matching pools have corresponding preimages. -/
theorem along_preimage (H : IsoPair V θ K₁ K₂ h) (hx : X ∈ V) (hy : Y ∈ V)
    (hl : ∀ c ∈ Y, ∃ d ∈ X, Lift h d c) (hc : C ∈ b3FinSubsetsIn V Y) :
    ∃ B ∈ b3FinSubsetsIn V X, Along h B C := by
  obtain ⟨hs, hf⟩ := (mem_finSubsetsIn_iff hy).mp hc
  let B := ZFSet.sep (fun d ↦ ∃ c ∈ C, Lift h d c) X
  have hb : Set.Finite {x | x ∈ B} := by
    refine (Set.Finite.biUnion hf (t := fun c ↦ {d | Lift h d c}) fun _ _ ↦
      Set.Subsingleton.finite fun _ hu _ hv ↦ injective_lift H hu hv).subset fun d hd ↦ ?_
    obtain ⟨-, c, hc, hdc⟩ := ZFSet.mem_sep.mp hd
    exact Set.mem_biUnion (show c ∈ {x | x ∈ C} from hc) hdc
  refine ⟨B, (mem_finSubsetsIn_iff hx).mpr ⟨ZFSet.sep_subset, hb⟩,
    fun _ h ↦ (ZFSet.mem_sep.mp h).2, fun c hc ↦ ?_⟩
  obtain ⟨d, hd, hdc⟩ := hl c (hs hc)
  exact ⟨d, ZFSet.mem_sep.mpr ⟨hd, c, hc, hdc⟩, hdc⟩

end TopologyByExample.Forcing.CaptureMarks
