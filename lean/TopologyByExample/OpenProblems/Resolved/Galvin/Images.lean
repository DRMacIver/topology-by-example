/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Galvin.Boxes

/-!
# Images carrying a π-base

Suppose a continuous surjection pulls nonempty opens back to a π-base.
A winning strategy on the image then lifts to the domain. Baireness goes
the other way, even after passing to a smaller set of coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Function TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.Galvin

open Opit2Ch01To17

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- Nonempty open inverse images form a π-base. -/
@[expose] public def Refines (f : X → Y) : Prop :=
  ∀ U : Set X, IsOpen U → U.Nonempty →
    ∃ V : Set Y, IsOpen V ∧ V.Nonempty ∧ f ⁻¹' V ⊆ U

private theorem image_baire {f : X → Y} (hc : Continuous f) (hs : Surjective f)
    (hq : ∀ U, IsOpen U → U.Nonempty → ∃ V, IsOpen V ∧ V.Nonempty ∧ V ⊆ f '' U)
    (h : IsBaireSpace X) : IsBaireSpace Y := by
  intro W hw
  have hd (n) : Dense (f ⁻¹' W n) := by
    refine dense_iff_inter_open.mpr fun U hu hn ↦ ?_
    obtain ⟨V, hv, hne, hi⟩ := hq U hu hn
    obtain ⟨y, hy, hy'⟩ := (hw n).2.inter_open_nonempty _ hv hne
    obtain ⟨x, hx, rfl⟩ := hi hy
    exact ⟨x, hx, hy'⟩
  have he := h (fun n ↦ f ⁻¹' W n) (fun n ↦ ⟨(hw n).1.preimage hc, hd n⟩)
  refine dense_iff_inter_open.mpr fun U hu hn ↦ ?_
  obtain ⟨x, hx, hi⟩ := he.inter_open_nonempty _ (hu.preimage hc) (hn.preimage hs)
  exact ⟨f x, hx, mem_iInter.mpr fun n ↦ mem_iInter.mp hi n⟩

variable {I J : Type} {e : I → J} {f : X → Y}

omit [TopologicalSpace Y] in
private theorem lift_box (he : Injective e) (U : Moves J X) (y : I → Y)
    (h : ∀ i, y i ∈ f '' U.val (e i)) :
    y ∈ (fun x i ↦ f (x (e i))) '' pi univ U.val := by
  have hp (j) : ∃ x ∈ U.val j, ∀ i, e i = j → f x = y i := by
    by_cases h' : ∃ i, e i = j
    · obtain ⟨i, rfl⟩ := h'
      obtain ⟨x, hx, heq⟩ := h i
      exact ⟨x, hx, fun k hk ↦ (he hk).symm ▸ heq⟩
    obtain ⟨x, hx⟩ := (U.property j).2
    exact ⟨x, hx, fun i hi ↦ (h' ⟨i, hi⟩).elim⟩
  choose x hx hy using hp
  exact ⟨x, fun j _ ↦ hx j, funext fun i ↦ hy _ i rfl⟩

private theorem continuous_factor (he : Injective e) (hc : Continuous f) :
    @Continuous (J → X) (I → Y) (boxPowerTopology J X) (boxPowerTopology I Y)
      (fun x i ↦ f (x (e i))) := by
  let _ := boxPowerTopology J X
  let _ := boxPowerTopology I Y
  refine (basis I Y).continuous_iff.mpr ?_
  rintro _ ⟨U, hu, rfl⟩
  let V (j) := {x | ∀ i, e i = j → f x ∈ U i}
  have hv (j) : IsOpen (V j) := by
    by_cases h : ∃ i, e i = j
    · obtain ⟨i, rfl⟩ := h
      have heq : V (e i) = f ⁻¹' U i := by
        ext x
        exact ⟨fun h ↦ h i rfl, fun h k hk ↦ (he hk).symm ▸ h⟩
      rw [heq]
      exact (hu i).preimage hc
    have heq : V j = univ := eq_univ_of_forall fun x i hi ↦ (h ⟨i, hi⟩).elim
    rw [heq]
    exact isOpen_univ
  refine (basis J X).isOpen ⟨V, hv, ?_⟩
  ext x
  constructor
  · rintro hx j _ i rfl
    exact hx i (mem_univ _)
  exact fun hx i _ ↦ hx _ (mem_univ _) i rfl

/-- Images on fewer coordinates preserve Baireness for maps carrying a π-base. -/
public theorem factor_baire [Nonempty X] (he : Injective e)
    (hc : Continuous f) (hs : Surjective f) (hr : Refines f)
    (hb : BoxBaire J X) : BoxBaire I Y := by
  let _ := boxPowerTopology J X
  let _ := boxPowerTopology I Y
  refine image_baire (continuous_factor he hc) ?_ ?_ hb
  · intro y
    let U : Moves J X := ⟨fun _ ↦ univ, fun _ ↦ ⟨isOpen_univ, univ_nonempty⟩⟩
    have h (i) : y i ∈ f '' U.val (e i) := by
      obtain ⟨x, hx⟩ := hs (y i)
      exact ⟨x, mem_univ _, hx⟩
    obtain ⟨x, -, hx⟩ := lift_box he U y h
    exact ⟨x, hx⟩
  intro W hw hn
  obtain ⟨U, hU⟩ := refine_open hw hn
  choose V ho hn' hi using fun i ↦ hr _ (U.property (e i)).1 (U.property (e i)).2
  let A : Moves I Y := ⟨V, fun i ↦ ⟨ho i, hn' i⟩⟩
  refine ⟨_, move_open A, move_nonempty A, fun y hy ↦ image_mono hU (lift_box he U y ?_)⟩
  intro i
  obtain ⟨x, hx⟩ := hs (y i)
  exact ⟨x, hi i (show f x ∈ V i from hx.symm ▸ hy i (mem_univ _)), hx⟩

/-- Refine each opponent move to a nonempty open inverse image and feed the
corresponding history to the strategy on the image. -/
public theorem lift_winning (hc : Continuous f) (hs : Surjective f) (hr : Refines f)
    (h : TwoWinsBM Y) : TwoWinsBM X := by
  classical
  obtain ⟨τ, hτ, hw⟩ := h
  have hp (U : Set X) : ∃ V : Set Y, (IsOpen U ∧ U.Nonempty) →
      IsOpen V ∧ V.Nonempty ∧ f ⁻¹' V ⊆ U := by
    by_cases hu : IsOpen U ∧ U.Nonempty
    · obtain ⟨V, hv⟩ := hr U hu.1 hu.2
      exact ⟨V, fun _ ↦ hv⟩
    exact ⟨∅, fun h ↦ (hu h).elim⟩
  choose p hP using hp
  have he (U) (hu : IsOpen U ∧ U.Nonempty) : IsOpen (p U) ∧ (p U).Nonempty :=
    ⟨(hP U hu).1, (hP U hu).2.1⟩
  refine ⟨fun n s ↦ f ⁻¹' τ n (fun i ↦ p (s i)), ?_, ?_⟩
  · intro n s hv
    obtain ⟨ho, hn, hi⟩ := hτ n _ (fun i ↦ he _ (hv i))
    exact ⟨ho.preimage hc, hn.preimage hs,
      (preimage_mono hi).trans (hP _ (hv (Fin.last n))).2.2⟩
  intro U hu hi
  have hk (n) : p (U (n + 1)) ⊆ τ n (fun i ↦ p (U i.val)) :=
    hs.preimage_subset_preimage_iff.mp ((hP _ (hu _)).2.2.trans (hi n))
  obtain ⟨y, hy⟩ := hw (fun n ↦ p (U n)) (fun n ↦ he _ (hu n)) hk
  obtain ⟨x, rfl⟩ := hs y
  exact ⟨x, mem_iInter.mpr fun n ↦ mem_iInter.mp hy n⟩

end TopologyByExample.OpenProblems.Resolved.Galvin
