/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Alignment.Law
public import TopologyByExample.Forcing.Capture.Mixed.Transition.Step
public import TopologyByExample.Forcing.Capture.Mixed.Twins.Alignment
import all TopologyByExample.Forcing.Iteration.CountableSupport

/-!
# The name for the marking order is fixed

The set of two-step pairs is recovered by removing the common label
from the new points of the presentation. Swapping the coordinates of
these pairs gives a name for the set of conditions of the second
forcing. Both operations commute with the isomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureAlignment

open TransitiveModel PPointLimit TreePoset
open CaptureCuts CaptureThreads CaptureMixed

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P Q R : ForcingPoset V}
  {A B C D E F H I K L N S T U X Y Z : ZFSet.{u}}
  {a b c d e f g h i j k l m n p q r s t u v w x y z α β γ δ η θ θ' ξ τ σ ζ π : ZFSet.{u}}
  {G G' J : Set ZFSet.{u}}

open CaptureStages CaptureIteration ProperIteration CapturePairing

variable {Λ : Layout M} {κ : ZFSet.{u}}

open CaptureLift
open NoNewReals (names mem_names)

variable {P : ForcingPoset M.carrier} {R : ForcedPosetData M P} {t₀ : Presented R i}

/-- Data for the alignment argument one step past the prefix. -/
structure Step (t : Presented R i) (θ K N h : ZFSet.{u}) : Prop where
  base : Action P θ K N h
  full : Action t.poset θ K N h
  label : i ∈ K
  fixed : apply h i = i
  normal : Normal P
  quiet : CaptureMarks.Quiet P
  marking : Marking R

/-- Removing a fixed tag from a set of pairs. -/
def Untag (A B i : ZFSet.{u}) :=
  (∀ x ∈ A, ZFSet.pair i x ∈ B) ∧ ∀ z ∈ B, ∀ j x, z = ZFSet.pair j x → j = i → x ∈ A

/-- A bounded definition for removing the label. -/
theorem pure_untag : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ Untag (ρ 0) (ρ 1) (ρ 2) :=
  (PureDelta0.ball 0 (PureDelta0.pair_mem 3 0 2)).and
    (PureDelta0.ball 1 (PureDelta0.ball_pair 0 ((PureDelta0.eq 1 5).imp (PureDelta0.mem 0 3))))

/-- The test recovers the original collection. -/
theorem untag_iff : Untag A t₀.poset.P i ↔ A = twoStepP M P R := by
  constructor
  · rintro ⟨hs, ht⟩
    ext x
    rw [← tagged_iff t₀]
    exact ⟨hs _, fun hx ↦ ht _ hx _ _ rfl rfl⟩
  rintro rfl
  refine ⟨fun _ hx ↦ t₀.tag hx, ?_⟩
  rintro _ hz _ _ rfl rfl
  exact (tagged_iff t₀).mp hz

/-- Interchanging the two coordinates of the pairs. -/
def Swap (A C : ZFSet.{u}) :=
  (∀ z ∈ C, ∃ a b, ZFSet.pair a b ∈ A ∧ z = ZFSet.pair b a) ∧
    ∀ z ∈ A, ∀ a b, z = ZFSet.pair a b → ZFSet.pair b a ∈ C

/-- A bounded definition of coordinate exchange. -/
theorem pure_swap : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ Swap (ρ 0) (ρ 1) :=
  (PureDelta0.ball 1 (PureDelta0.bex_pair_mem 1 (PureDelta0.isPair 0 1 2))).and
    (PureDelta0.ball 0 (PureDelta0.ball_pair 0 (PureDelta0.pair_mem 0 1 4)))

/-- The coordinate exchange is unique. -/
theorem swap_iff : Swap A C ↔ ∀ z, z ∈ C ↔ ∃ a b, ZFSet.pair a b ∈ A ∧ z = ZFSet.pair b a := by
  constructor
  · rintro ⟨hf, hr⟩ z
    exact ⟨hf _, fun ⟨_, _, hh, he⟩ ↦ he.symm ▸ hr _ hh _ _ rfl⟩
  intro h
  exact ⟨fun _ ↦ (h _).mp, fun _ hz _ _ he ↦ (h _).mpr ⟨_, _, he ▸ hz, rfl⟩⟩

namespace Step

variable (s₀ : Step t₀ θ K N h)
include s₀

/-- The first model contains the presentation and its label. -/
theorem tagged : Tagged t₀ θ K :=
  ⟨s₀.full.toModel, s₀.label, s₀.full.points, s₀.full.order⟩

/-- The isomorphism fixes the set of two-step pairs. -/
theorem pairs : apply h (twoStepP M P R) = twoStepP M P R := by
  have hu : Untag (apply h (twoStepP M P R)) (apply h t₀.poset.P) (apply h i) :=
    (s₀.full.iso.transfer_list pure_untag [twoStepP M P R, t₀.poset.P, i]
      (by simp [s₀.tagged.pairs, s₀.full.points, s₀.label]) s₀.label).mp
        ((untag_iff (t₀ := t₀)).mpr rfl)
  rw [s₀.full.fixed, s₀.fixed] at hu
  exact (untag_iff (t₀ := t₀)).mp hu

/-- The interpreted carrier has a name fixed in the model. -/
theorem name :
    ∃ C ∈ K, IsName P.P C ∧ apply h C = C ∧
      ∀ G, ∀ hg : IsGeneric P G, val G C = (R.eval hg).P := by
  have hk := s₀.base.iso.model₁
  have hd : (twoStepPoset M P R).IsDense (twoStepP M P R) :=
    fun _ hp ↦ ⟨_, hp, .refl hp⟩
  obtain ⟨C, -, hn, -, hc, hs, hv⟩ := twoStep_swapDense_name M P R hk.mem hk.regular hk.omega
    hk.elem s₀.tagged.pairs (fun _ h ↦ h) hd
  have hh : Swap (apply h (twoStepP M P R)) (apply h C) :=
    (s₀.base.iso.transfer_list pure_swap [twoStepP M P R, C]
      (by simp [s₀.tagged.pairs, hc]) hc).mp (swap_iff.mpr hs)
  rw [s₀.pairs] at hh
  refine ⟨_, hc, hn, ZFSet.ext fun x ↦ ((swap_iff.mp hh) _).trans (hs x).symm,
    fun G hg ↦ ZFSet.ext fun r ↦ ⟨fun h ↦ (hv _ hg).1 h, fun hr ↦ ?_⟩⟩
  obtain ⟨p, hp, σ, ha, he⟩ := pair_for hg hr
  exact mem_val.mpr ⟨_, _, (hs _).mpr ⟨_, _, ha, rfl⟩, hp, he⟩

/-- Image of a tagged point. -/
theorem tag_map (ha : a ∈ K) (hb : b ∈ K) :
    apply h (ZFSet.pair i (ZFSet.pair a b)) =
      ZFSet.pair i (ZFSet.pair (apply h a) (apply h b)) := by
  have hm := s₀.full.iso
  rw [hm.map_pair s₀.label (hm.model₁.pair ha hb), s₀.fixed, hm.map_pair ha hb]

end Step

end TopologyByExample.Forcing.CaptureAlignment
