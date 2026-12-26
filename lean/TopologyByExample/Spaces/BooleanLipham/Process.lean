/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BooleanLipham.Task
public import TopologyByExample.Spaces.BooleanLipham.History
public import TopologyByExample.Spaces.BooleanLipham.Seed

/-!
# The trace and sign conditions at the end of the recursion

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.BooleanLipham

open Set Topology TopologicalSpace Function Cardinal BiconnectedGroups CardinalCharacteristics

variable {X : Type} [AddCommGroup X] [TopologicalSpace X] {f : X → ℝ}
  {H : AddSubgroup (Coordinate → X)} {B : Set X}

variable {D : Set (Set X)} {d : ℕ → Coordinate → X} {m : Coordinate → ℕ}

variable {T : Stage → Task D} {p : Stage → Entry X}

/-- Sequence meeting the assigned task at each stage. -/
@[expose] def Process (f : X → ℝ) (d : ℕ → Coordinate → X)
    (T : Stage → Task D) (p : Stage → Entry X) :=
  ∀ a, Step f d (T a) a (built d p (Iio a)) (banned p a) (p a).1 (p a).2

variable {a : Stage} {x : Coordinate → X}

omit [TopologicalSpace X] in
theorem seed_le (d : ℕ → Coordinate → X) (p : Stage → Entry X) (J : Set Stage) :
    AddSubgroup.closure (range d) ≤ built d p J :=
  AddSubgroup.closure_mono subset_union_left

omit [TopologicalSpace X] in
theorem seed_mem (d : ℕ → Coordinate → X) (p : Stage → Entry X) (J : Set Stage) (n : ℕ) :
    d n ∈ built d p J := seed_le d p J (AddSubgroup.subset_closure (mem_range_self n))

omit [TopologicalSpace X] in
theorem point_mem (d : ℕ → Coordinate → X) (p : Stage → Entry X) {J : Set Stage}
    (ha : a ∈ J) : (p a).1 ∈ built d p J :=
  AddSubgroup.subset_closure (.inr ⟨a, ha, rfl⟩)

theorem last_row (w : Wall f) (hx : x ∈ built d p univ)
    (hn : x ∉ AddSubgroup.closure (range d)) :
    ∃ b : Stage, ∃ y ∈ built d p (Iio b), x = (p b).1 + y :=
  rows_last (p := fun b ↦ (p b).1) (fun _ ↦ twice_fun w _) hx hn

theorem Process.trace (s : Process f d T p) (w : Wall f)
    (ht : Trace f d (AddSubgroup.closure (range d))) :
    Trace f d (built d p univ) := by
  intro i
  obtain ⟨c,hc⟩ := ht i
  refine ⟨c, fun z hz he ↦ hc z ?_ he⟩
  by_contra hn
  obtain ⟨b,y,hy,rfl⟩ := last_row w hz hn
  exact ((s b).fresh i y hy).1 he

theorem Process.rich (s : Process f d T p) (w : Wall f) :
    Rich f (built d p univ) := by
  intro a
  have hJ : #(Iic a) < 𝔠 := by
    rw [← insert_Iio]
    exact mk_insert_le.trans_lt (add_one_lt_of_lt aleph0_lt_continuum.le
      (BernsteinRecursion.cardinal_initial a))
  refine ⟨_, built_small d p hJ, fun z hz hn ↦ ?_⟩
  obtain ⟨b,y,hy,rfl⟩ := last_row w hz (fun he ↦ hn (seed_le d p (Iic a) he))
  refine ⟨b, lt_of_not_ge fun h ↦ hn ?_, (s b).signs y hy⟩
  exact AddSubgroup.add_mem _ (point_mem _ _ h) (rows_mono (Iio_subset_Iic_self.trans
    (Iic_subset_Iic.mpr h)) hy)

theorem Process.connected (s : Process f d T p) (ht : Surjective T) (hd : DenseRange d) :
    IsPreconnected (built d p univ : Set (Coordinate → X)) := by
  have h : Dense (built d p univ : Set (Coordinate → X)) :=
    Dense.mono (range_subset_iff.mpr (seed_mem d p univ)) hd
  apply preconnected_of_cuts h
  intro C
  obtain ⟨b,hb⟩ := ht (.inl C)
  rcases (s b).cut C hb with ⟨y,hy,he⟩ | he
  · exact ⟨y, rows_mono (subset_univ _) hy, fun hl ↦ he (.inl hl), fun hr ↦ he (.inr hr)⟩
  · exact ⟨_, point_mem _ _ (mem_univ b), fun hl ↦ he (.inl hl), fun hr ↦ he (.inr hr)⟩

end TopologyByExample.BooleanLipham
