/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.PowerSpectrum.Size

/-!
# Stages of the group

At each stage attach the limits of the scheduled sequences with values
already present. The stage label determines which limits to take.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Submodule

namespace TopologyByExample.OpenProblems.Resolved.PowerSpectrum

open UltrafilterProperties
open FinitePowerDrop (Equivalent)

variable {B I : Type}

/-- A family of labels and a schedule of sequences. -/
structure Plan (I B : Type) where
  /-- A different ultrafilter for each stage. -/
  P : Labels I
  /-- The family to address at this stage. -/
  family : I → Set (ℕ → Cube B)

namespace Plan

variable [LinearOrder I] [WellFoundedLT I] (A : Plan I B)

/-- The span of limits to add at stage `i` given the group `L` constructed so far. -/
def extra (i : I) (L : Submodule Bit (Cube B)) : Submodule Bit (Cube B) :=
  span Bit (ulim (A.P.p i) '' {s ∈ A.family i | ∀ n, s n ∈ L})

/-- The group after stage `i`. -/
def stage : I → Submodule Bit (Cube B) :=
  wellFounded_lt.fix fun i rec ↦
    let L := base B ⊔ ⨆ j : Iio i, rec j.val j.property
    L ⊔ A.extra i L

/-- The group before stage `i`. -/
def prior (i : I) : Submodule Bit (Cube B) :=
  base B ⊔ ⨆ j : Iio i, A.stage j.val

theorem stage_eq (i : I) : A.stage i = A.prior i ⊔ A.extra i (A.prior i) := by
  conv_lhs => unfold stage; rw [WellFounded.fix_eq]
  rfl

theorem prior_le (i : I) : A.prior i ≤ A.stage i :=
  le_sup_left.trans (A.stage_eq i).ge

theorem base_le (i : I) : base B ≤ A.stage i :=
  le_sup_left.trans (A.prior_le i)

theorem le_prior {j i : I} (h : j < i) : A.stage j ≤ A.prior i :=
  (le_iSup (fun k : Iio i ↦ A.stage k.val) ⟨j, h⟩).trans le_sup_right

theorem monotone : Monotone A.stage := by
  intro i j h
  rcases h.eq_or_lt with rfl | h
  · exact le_rfl
  exact (A.le_prior h).trans (A.prior_le j)

theorem mem_prior {x : Cube B} {i : I} (hx : x ∈ A.prior i) :
    x ∈ base B ∨ ∃ j < i, x ∈ A.stage j := by
  obtain ⟨u, hu, v, hv, rfl⟩ := mem_sup.mp hx
  rcases isEmpty_or_nonempty (Iio i) with h | h
  · have : v = 0 := by simpa using hv
    left
    simpa [this] using hu
  have hm : Monotone (fun j : Iio i ↦ A.stage j.val) := fun _ _ h ↦ A.monotone h
  obtain ⟨j, hj⟩ := (mem_iSup_of_directed _ hm.directed_le).mp hv
  exact .inr ⟨j.val, j.property, add_mem (A.base_le _ hu) hj⟩

/-- The induction principle for bounds on stages. -/
theorem stage_le (i : I) {L : Submodule Bit (Cube B)} (hb : base B ≤ L)
    (hl : ∀ j ≤ i, ∀ s : ℕ → Cube B, (∀ n, s n ∈ L) → ulim (A.P.p j) s ∈ L) :
    A.stage i ≤ L := by
  induction i using WellFoundedLT.induction with
  | ind i ih =>
    have hp : A.prior i ≤ L := sup_le hb (iSup_le fun j : Iio i ↦
      ih j.val j.property fun k hk ↦ hl k (hk.trans j.property.le))
    rw [A.stage_eq]
    refine sup_le hp (span_le.mpr ?_)
    rintro _ ⟨s, ⟨-, hs⟩, rfl⟩
    exact hl i le_rfl _ fun n ↦ hp (hs n)

theorem stage_supported (i : I) : A.stage i ≤ supported B :=
  A.stage_le i base_supported fun _ _ _ hs ↦ ulim_supported _ hs

theorem stage_hull (i : I) : A.stage i ≤ A.P.hull (Iic i) B := by
  refine A.stage_le i (span_le.mpr ?_) fun j hj _ hs ↦ A.P.ulim_mem _ hj hs
  rintro _ ⟨x, rfl⟩
  exact A.P.ev_mem _ _

theorem prior_hull (i : I) : A.prior i ≤ A.P.hull (Iio i) B := by
  refine sup_le (span_le.mpr ?_) (iSup_le fun j : Iio i ↦
    (A.stage_hull _).trans (A.P.hull_mono (Iic_subset_Iio.mpr j.property)))
  rintro _ ⟨x, rfl⟩
  exact A.P.ev_mem _ _

end Plan

end TopologyByExample.OpenProblems.Resolved.PowerSpectrum
