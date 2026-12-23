/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RetractGames
public import TopologyByExample.Theorems.GroupableSubcovers
public import TopologyByExample.Theorems.ClosedRetracts
import all TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.PointGames

/-!
# Selection games and extensions by isolated points

Let `i : X → Y` be a continuous section of a continuous map `p : Y → X`.

If every open set containing `i (p y)` contains `y`, then `X` and `Y` have the same cover games. If
every open set containing `i x` contains the preimage of a neighbourhood of `x` up to finitely many
points, then the point-cover games with finite selections lift from `X` to `Y` for every kind of
memory. If the points outside the range of `i` are isolated, then `Y` is strongly Choquet as soon as
`X` is.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {i : X → Y} {p : Y → X}

namespace CoverGames

variable {k : Kind} {r : Size} {m : Memory}

private theorem section_sim (hi : Continuous i) (hd : ∀ y, y ⤳ i (p y)) (U : Set (Set Y))
    (hU : Legal k U) : ∃ V : Set (Set X), Legal k V ∧ ∃ ρ : Set X → Set Y, MapsTo ρ V U ∧
      ∀ s, k.target s → ∀ v ∈ V, p '' s ⊆ v → s ⊆ ρ v := by
  have hsub (u) (hu : u ∈ U) (y) (hy : i (p y) ∈ u) : y ∈ u := (hd y).mem_open (hU.2.1 u hu) hy
  have hρ (v : Set X) (hv : v ∈ preimage i '' U) :
      Function.invFunOn (preimage i) U v ∈ U ∧ i ⁻¹' Function.invFunOn (preimage i) U v = v :=
    ⟨Function.invFunOn_mem hv, Function.invFunOn_eq hv⟩
  refine ⟨preimage i '' U, ⟨hU.1.image _, ?_, fun hk ⟨u, hu, he⟩ ↦ hU.2.2.1 hk ?_, fun t ht ↦ ?_⟩,
    Function.invFunOn (preimage i) U, fun v hv ↦ (hρ v hv).1, fun s _ v hv hs y hy ↦ ?_⟩
  · rintro _ ⟨u, hu, rfl⟩
    exact (hU.2.1 u hu).preimage hi
  · rwa [← eq_univ_of_forall fun y ↦ hsub u hu y (he.ge (mem_univ (p y)))]
  · obtain ⟨u, hu, hs⟩ := hU.2.2.2 _ (Kind.target_image hi ht)
    exact ⟨_, mem_image_of_mem _ hu, image_subset_iff.mp hs⟩
  · exact hsub _ (hρ v hv).1 y ((hρ v hv).2.ge (hs (mem_image_of_mem p hy)))

/-- The cover games on `X` and `Y` agree if `p : Y → X` has a continuous section `i` such that every
open set containing `i (p y)` contains `y`. -/
theorem wins_iff_of_section (hi : Continuous i) (hp : Continuous p)
    (hpi : Function.LeftInverse p i) (hd : ∀ y, y ⤳ i (p y)) : Wins k r m Y ↔ Wins k r m X :=
  ⟨fun h ↦ h.of_retract hi hp hpi, fun h ↦ h.simulate (image p) (fun _ ↦ Kind.target_image hp)
    (section_sim hi hd)⟩

/-- The countable subcover properties of `X` and `Y` agree under the same assumptions. -/
theorem countableSubcover_iff_of_section (hi : Continuous i) (hp : Continuous p)
    (hpi : Function.LeftInverse p i) (hd : ∀ y, y ⤳ i (p y)) :
    CountableSubcover k Y ↔ CountableSubcover k X :=
  ⟨fun h ↦ h.of_retract hi hp hpi, fun h ↦ h.simulate (image p) (fun _ ↦ Kind.target_image hp)
    (section_sim hi hd)⟩

/-- Suppose every open set containing `i x` contains the preimage of a neighbourhood of `x` up to
finitely many points. Then the point-cover games with finite selections lift from `X` to `Y`. -/
theorem Wins.lift_finite (h : Wins .point .fin m X)
    (hf : ∀ V : Set Y, IsOpen V → ∀ x, i x ∈ V →
      ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ (p ⁻¹' W \ V).Finite) : Wins .point .fin m Y := by
  classical
  obtain ⟨F, hF, hw⟩ := h.out
  -- the open sets of `X` captured up to a finite set by a member of the cover
  let C (U : Set (Set Y)) : Set (Set X) := {W | IsOpen W ∧ ∃ u ∈ U, (p ⁻¹' W \ u).Finite}
  have hC (U : Set (Set Y)) (hU : Legal .point U) : Legal .point (C U) := by
    have hcov (x : X) : ∃ W ∈ C U, x ∈ W := by
      obtain ⟨u, hu, hs⟩ := hU.2.2.2 {i x} ⟨i x, rfl⟩
      obtain ⟨W, hW, hx, hfin⟩ := hf u (hU.2.1 u hu) x (singleton_subset_iff.mp hs)
      exact ⟨W, ⟨hW, u, hu, hfin⟩, hx⟩
    obtain ⟨u, hu⟩ := hU.1
    refine ⟨⟨∅, isOpen_empty, u, hu, by simp⟩, fun W hW ↦ hW.1, fun h ↦ (h rfl).elim, ?_⟩
    rintro _ ⟨x, rfl⟩
    obtain ⟨W, hW, hx⟩ := hcov x
    exact ⟨W, hW, singleton_subset_iff.mpr hx⟩
  have hu (U : Set (Set Y)) (W : Set X) :
      ∃ u, W ∈ C U → u ∈ U ∧ (p ⁻¹' W \ u).Finite := by
    by_cases hW : W ∈ C U
    · obtain ⟨-, u, hu⟩ := hW
      exact ⟨u, fun _ ↦ hu⟩
    · exact ⟨∅, fun h ↦ (hW h).elim⟩
  choose u hu using hu
  have hc (U : Set (Set Y)) (y : Y) : ∃ v, Legal .point U → v ∈ U ∧ y ∈ v := by
    by_cases hU : Legal .point U
    · obtain ⟨v, hv, hs⟩ := hU.2.2.2 {y} ⟨y, rfl⟩
      exact ⟨v, fun _ ↦ ⟨hv, singleton_subset_iff.mp hs⟩⟩
    · exact ⟨∅, fun h ↦ (hU h).elim⟩
  choose c hc using hc
  -- select the captured sets and cover the finitely many remaining points
  refine ⟨fun U n ↦ u (U n) '' F (C ∘ U) n ∪
      c (U n) '' ⋃ W ∈ F (C ∘ U) n, p ⁻¹' W \ u (U n) W, fun U V n hUV ↦ ?_, fun U hU ↦ ?_⟩
  · have hn : U n = V n := hUV n (by cases m <;> simp [Memory.sees])
    simp only [hn]
    rw [hF (C ∘ U) (C ∘ V) n fun j hj ↦ congrArg C (hUV j hj)]
  · obtain ⟨hsel, hcov⟩ := hw (C ∘ U) fun n ↦ hC _ (hU n)
    have hfin (n) : (F (C ∘ U) n).Finite := (hsel n).2
    refine ⟨fun n ↦ ⟨union_subset ?_ ?_, ?_⟩, ?_⟩
    · rintro _ ⟨W, hW, rfl⟩
      exact (hu _ _ ((hsel n).1 hW)).1
    · rintro _ ⟨y, -, rfl⟩
      exact (hc _ y (hU n)).1
    · exact ((hfin n).image _).union (((hfin n).biUnion fun W hW ↦
        (hu _ _ ((hsel n).1 hW)).2).image _)
    · rintro _ ⟨y, rfl⟩
      obtain ⟨W, hW, hy⟩ := hcov {p y} ⟨p y, rfl⟩
      obtain ⟨n, hn⟩ := mem_iUnion.mp hW
      have hy : p y ∈ W := singleton_subset_iff.mp hy
      by_cases hyu : y ∈ u (U n) W
      · exact ⟨_, mem_iUnion.mpr ⟨n, Or.inl (mem_image_of_mem _ hn)⟩, singleton_subset_iff.mpr hyu⟩
      · exact ⟨_, mem_iUnion.mpr ⟨n, Or.inr (mem_image_of_mem _ (mem_biUnion hn ⟨hy, hyu⟩))⟩,
          singleton_subset_iff.mpr (hc _ y (hU n)).2⟩

end CoverGames

namespace SelectionPrinciples

/-- Groupable ω-subcovers pass from `X` to `Y` if `p : Y → X` has a continuous section `i` such that
every open set containing `i (p y)` contains `y`. -/
theorem OmegaChooseGroupable.of_section (h : OmegaChooseGroupable X) (hi : Continuous i)
    (hd : ∀ y, y ⤳ i (p y)) : OmegaChooseGroupable Y := by
  classical
  intro U hU
  have hsub (u) (hu : u ∈ U) (y) (hy : i (p y) ∈ u) : y ∈ u :=
    (hd y).mem_open (hU.1.isOpen u hu) hy
  have hV : preimage i '' U ∈ omegaCovers X := by
    refine mem_omegaCovers_of_forall_finset_subset ?_ ?_ fun s ↦ ?_
    · rintro _ ⟨u, hu, rfl⟩
      exact (hU.1.isOpen u hu).preimage hi
    · rintro ⟨u, hu, he⟩
      exact hU.1.not_univ (eq_univ_of_forall (fun y ↦ hsub u hu y (he.ge (mem_univ (p y)))) ▸ hu)
    · obtain ⟨u, hu, hs⟩ := hU.2.finite_subset (s.image i)
      exact ⟨_, mem_image_of_mem _ hu, image_subset_iff.mp (by simpa using hs)⟩
  obtain ⟨V, hVU, hVc, B, hB, hBd, hBV, hBe⟩ := h _ hV
  let ρ := Function.invFunOn (preimage i) U
  have hρ (v) (hv : v ∈ V) : ρ v ∈ U ∧ i ⁻¹' ρ v = v :=
    ⟨Function.invFunOn_mem (hVU hv), Function.invFunOn_eq (hVU hv)⟩
  have hBs (n) : B n ⊆ V := hBV ▸ subset_iUnion B n
  refine omegaGroupable_of_blocks hU (fun n ↦ ρ '' B n) (fun n ↦ ⟨(hB n).1.image _,
    (hB n).2.image _, ?_⟩) (fun j l hjl ↦ ?_) fun s ↦ ?_
  · rintro _ ⟨v, hv, rfl⟩
    exact (hρ v (hBs n hv)).1
  · refine Set.disjoint_left.mpr ?_
    rintro _ ⟨v, hv, rfl⟩ ⟨w, hw, he⟩
    have : w = v := by rw [← (hρ w (hBs l hw)).2, he, (hρ v (hBs j hv)).2]
    exact Set.disjoint_left.mp (hBd hjl) hv (this ▸ hw)
  · filter_upwards [hBe (s.image p)] with n hn
    obtain ⟨v, hv, hs⟩ := hn
    refine ⟨_, mem_image_of_mem ρ hv, fun y hy ↦ hsub _ (hρ v (hBs n hv)).1 y ?_⟩
    exact (hρ v (hBs n hv)).2.ge (hs (by simpa using ⟨y, hy, rfl⟩))

end SelectionPrinciples

/-- A space all of whose retracts are closed passes this property to its retracts. -/
theorem ClosedRetracts.of_retract (h : ClosedRetracts Y) (hi : Continuous i) (hp : Continuous p)
    (hpi : Function.LeftInverse p i) : ClosedRetracts X := by
  refine ⟨fun A f hf hA he ↦ ?_⟩
  have hc : IsClosed (i '' A) := h.out _ (i ∘ f ∘ p) (hi.comp (hf.comp hp))
    (fun y ↦ mem_image_of_mem i (hA (p y))) <| by
      rintro _ ⟨x, hx, rfl⟩
      simp only [Function.comp_apply, hpi x, he hx, id]
  simpa only [preimage_image_eq _ hpi.injective] using hc.preimage hi

/-- If the points outside the range of the section `i` are isolated and `X` is strongly Choquet,
then `Y` is strongly Choquet. -/
theorem StronglyChoquetSpace.of_isolated (h : StronglyChoquetSpace X) (hi : Continuous i)
    (hp : Continuous p) (hpi : Function.LeftInverse p i)
    (ho : ∀ y, y ≠ i (p y) → IsOpen ({y} : Set Y)) : StronglyChoquetSpace Y := by
  classical
  obtain ⟨V, hv, hw⟩ := h.out
  let f (q : Y × Set Y) : X × Set X := (p q.1, i ⁻¹' q.2)
  have hU (q : Y × Set Y) (hq : q.2 ∈ 𝓝 q.1) (he : q.1 = i (p q.1)) : (f q).2 ∈ 𝓝 (f q).1 :=
    hi.continuousAt.preimage_mem_nhds (he ▸ hq)
  refine ⟨fun n t q ↦ if q.1 = i (p q.1) then p ⁻¹' V n (f ∘ t) (f q) ∩ q.2 else {q.1},
    fun n t q hq ↦ ?_, fun q hq hr ↦ ?_⟩
  · beta_reduce
    split_ifs with he
    · exact ⟨inter_mem (hp.continuousAt.preimage_mem_nhds (hv n _ (f q) (hU q hq he)).1) hq,
        inter_subset_right⟩
    · exact ⟨(ho _ he).mem_nhds rfl, singleton_subset_iff.mpr (mem_of_mem_nhds hq)⟩
  by_cases hall : ∀ n, (q n).1 = i (p (q n).1)
  · obtain ⟨x, hx⟩ := hw (f ∘ q) (fun n ↦ hU _ (hq n) (hall n)) fun n x hx ↦ by
      have := hr n hx
      beta_reduce at this
      rw [ite_eq_left (hall n)] at this
      have h1 : p (i x) ∈ V n (f ∘ past q n) (f (q n)) := this.1
      rwa [hpi x] at h1
    exact ⟨i x, hx⟩
  · push Not at hall
    obtain ⟨n, hn⟩ := hall
    have hanti : Antitone fun j ↦ (q j).2 := antitone_nat_of_succ_le fun j y hy ↦ by
      have := hr j hy
      beta_reduce at this
      split_ifs at this with hi
      · exact this.2
      · exact mem_singleton_iff.mp this ▸ mem_of_mem_nhds (hq j)
    have hsing : (q (n + 1)).2 ⊆ {(q n).1} := by simpa only [ite_eq_right hn] using hr n
    have hmem (j) : (q n).1 ∈ (q (n + 1 + j)).2 := by
      have h1 := mem_of_mem_nhds (hq (n + 1 + j))
      have h2 := hsing (hanti (Nat.le_add_right (n + 1) j) h1)
      exact mem_singleton_iff.mp h2 ▸ h1
    exact ⟨(q n).1, fun j ↦ hanti (Nat.le_add_left j (n + 1)) (hmem j)⟩

end TopologyByExample
