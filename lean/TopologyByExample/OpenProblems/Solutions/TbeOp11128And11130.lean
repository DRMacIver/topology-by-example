/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.KleinBottle
public import TopologyByExample.Spaces.CWManifoldLandmarks

/-!
# Resolutions of `TBE-OP-11128` and `TBE-OP-11130`

For any nonempty path-connected space `Y` with basepoint `y₀`, we attach a 2-point Sierpiński
tail `Fin 2` to `Y` at `y₀`: a subset `U ⊆ Tail Y y₀` is open iff `Tail.inl ⁻¹' U` is open in `Y`,
`Tail.inl y₀ ∈ U → Tail.inr 0 ∈ U`, and `Tail.inr 1 ∈ U → Tail.inr 0 ∈ U`.
* **Path-connected:** `Tail.inl y₀` and `Tail.inr 1` both join to `Tail.inr 0` by two-valued paths.
* **Not arc-connected:** `{Tail.inr 0, Tail.inr 1}` is a 2-element open neighborhood of
  `Tail.inr 1`, so any path starting at `Tail.inr 1` maps an entire open neighborhood `[0, ε)` of
  `0` into a 2-element set and cannot be injective.
* **Retraction onto `Y`:** `r (Tail.inl y) = y`, `r (Tail.inr _) = y₀` is continuous and satisfies
  `r ∘ Tail.inl = id`, so `π₁(Y, x)` embeds as a subgroup of `π₁(Tail Y y₀, Tail.inl x)`.

Instantiating `Y = KleinBottle` (non-abelian `π₁`) resolves `TBE-OP-11128`, and instantiating
`Y = RealProjectiveThreeSpace` (non-torsion-free `π₁`) resolves `TBE-OP-11130`, both
affirmatively in ZFC.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace
open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11128And11130

/-- The space `Y` with a 2-point Sierpiński tail attached at `y₀`. -/
private inductive Tail (Y : Type*) (_ : Y) : Type _
  | inl : Y → Tail Y _
  | inr : Fin 2 → Tail Y _

private local instance instTailTop {Y : Type*} [TopologicalSpace Y] {y₀ : Y} :
    TopologicalSpace (Tail Y y₀) where
  IsOpen U :=
    IsOpen ((Tail.inl : Y → Tail Y y₀) ⁻¹' U) ∧
    (Tail.inl y₀ ∈ U → Tail.inr 0 ∈ U) ∧
    (Tail.inr 1 ∈ U → Tail.inr 0 ∈ U)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ trivial, fun _ ↦ trivial⟩
  isOpen_inter _ _ hU hV :=
    ⟨hU.1.inter hV.1,
      fun h ↦ ⟨hU.2.1 h.1, hV.2.1 h.2⟩,
      fun h ↦ ⟨hU.2.2 h.1, hV.2.2 h.2⟩⟩
  isOpen_sUnion S hS :=
    ⟨by
        rw [preimage_sUnion]
        exact isOpen_biUnion fun U hUS ↦ (hS U hUS).1,
      fun h ↦ by
        obtain ⟨U, hUS, hU⟩ := mem_sUnion.1 h
        exact mem_sUnion.2 ⟨U, hUS, (hS U hUS).2.1 hU⟩,
      fun h ↦ by
        obtain ⟨U, hUS, hU⟩ := mem_sUnion.1 h
        exact mem_sUnion.2 ⟨U, hUS, (hS U hUS).2.2 hU⟩⟩

private def retract {Y : Type*} {y₀ : Y} : Tail Y y₀ → Y
  | Tail.inl y => y
  | Tail.inr _ => y₀

private theorem continuous_retract {Y : Type*} [TopologicalSpace Y] {y₀ : Y} :
    Continuous (retract (y₀ := y₀)) := by
  rw [continuous_def]
  intro W hW
  exact ⟨hW, fun h ↦ h, fun h ↦ h⟩

private theorem continuous_inl {Y : Type*} [TopologicalSpace Y] {y₀ : Y} :
    Continuous (Tail.inl : Y → Tail Y y₀) := by
  rw [continuous_def]
  intro U hU
  exact hU.1

private theorem pathPreconnected_tail {Y : Type*} [TopologicalSpace Y] [PathConnectedSpace Y]
    (y₀ : Y) : PathPreconnectedSpace (Tail Y y₀) := by
  have hjoin_two : ∀ (a : Tail Y y₀),
      (∀ U : Set (Tail Y y₀), IsOpen U → a ∈ U → Tail.inr 0 ∈ U) → Joined a (Tail.inr 0) := by
    intro a ha
    refine ⟨⟨⟨fun t ↦ if t = 0 then a else Tail.inr 0, ?_⟩, by simp, by simp⟩⟩
    rw [continuous_def]
    intro U hU
    by_cases haU : a ∈ U
    · have h0U : Tail.inr 0 ∈ U := ha U hU haU
      have hEq : (fun t : unitInterval ↦ if t = 0 then a else Tail.inr 0) ⁻¹' U = univ := by
        apply eq_univ_of_forall; intro t; simp only [mem_preimage]
        split_ifs <;> assumption
      rw [hEq]; exact isOpen_univ
    · by_cases h0U : Tail.inr 0 ∈ U
      · have hEq : (fun t : unitInterval ↦ if t = 0 then a else Tail.inr 0) ⁻¹' U =
            {t : unitInterval | t ≠ 0} := by
          ext t; simp only [mem_preimage, mem_ofPred_eq]
          split_ifs with ht
          · exact ⟨fun h ↦ absurd h haU, fun h ↦ absurd ht h⟩
          · exact ⟨fun _ ↦ ht, fun _ ↦ h0U⟩
        rw [hEq]; exact isClosed_singleton.isOpen_compl
      · have hEq : (fun t : unitInterval ↦ if t = 0 then a else Tail.inr 0) ⁻¹' U = ∅ := by
          ext t; simp only [mem_preimage, mem_empty_iff_false, iff_false]
          split_ifs <;> assumption
        rw [hEq]; exact isOpen_empty
  have hjoin_y0 : Joined (Tail.inl y₀ : Tail Y y₀) (Tail.inr 0) :=
    hjoin_two (Tail.inl y₀) fun _ hU h ↦ hU.2.1 h
  have hjoin_1 : Joined (Tail.inr 1 : Tail Y y₀) (Tail.inr 0) :=
    hjoin_two (Tail.inr 1) fun _ hU h ↦ hU.2.2 h
  have hjoin_base : ∀ x : Tail Y y₀, Joined x (Tail.inr 0) := fun x ↦ by
    cases x with
    | inl y =>
      obtain ⟨γ⟩ := PathConnectedSpace.joined y y₀
      exact Joined.trans ⟨γ.map (continuous_inl (y₀ := y₀))⟩ hjoin_y0
    | inr i =>
      fin_cases i
      · exact Joined.refl (Tail.inr 0)
      · exact hjoin_1
  exact ⟨fun x y ↦ (hjoin_base x).trans (hjoin_base y).symm⟩

private theorem not_injectivelyPathConnected_tail {Y : Type*} [TopologicalSpace Y] (y₀ : Y) :
    ¬ InjectivelyPathConnectedSpace (Tail Y y₀) := by
  intro hArc
  obtain ⟨p, hp_inj⟩ := hArc.exists_injective_path (Tail.inr 1) (Tail.inl y₀) (by simp)
  let V : Set (Tail Y y₀) := {Tail.inr 0, Tail.inr 1}
  have hVopen : IsOpen V := by
    refine ⟨?_, ?_, ?_⟩
    · have : (Tail.inl : Y → Tail Y y₀) ⁻¹' V = ∅ := by ext y; simp [V]
      rw [this]; exact isOpen_empty
    · simp [V]
    · intro _; exact Or.inl rfl
  have hpre_open : IsOpen (p ⁻¹' V) := hVopen.preimage p.continuous
  have h0_mem : (0 : unitInterval) ∈ p ⁻¹' V := by
    change p 0 ∈ V
    rw [p.source]
    exact Or.inr rfl
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hpre_open 0 h0_mem
  let δ : ℝ := min (ε / 2) (1 / 2)
  have hδpos : 0 < δ := lt_min (by linarith) (by norm_num)
  have hδle1 : δ ≤ 1 / 2 := min_le_right _ _
  have hδltε : δ < ε := lt_of_le_of_lt (min_le_left _ _) (by linarith)
  let t0 : unitInterval := 0
  let t1 : unitInterval := ⟨δ / 2, by linarith, by linarith⟩
  let t2 : unitInterval := ⟨δ, by linarith, by linarith⟩
  have ht0 : p t0 ∈ V := h0_mem
  have ht1 : p t1 ∈ V := hball (by
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
    dsimp [t1]; rw [sub_zero, abs_of_pos (by linarith)]; linarith)
  have ht2 : p t2 ∈ V := hball (by
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
    dsimp [t2]; rw [sub_zero, abs_of_pos hδpos]; exact hδltε)
  have h01 : t0 ≠ t1 := fun h ↦ by
    have := congrArg Subtype.val h; dsimp [t0, t1] at this; linarith
  have h02 : t0 ≠ t2 := fun h ↦ by
    have := congrArg Subtype.val h; dsimp [t0, t2] at this; linarith
  have h12 : t1 ≠ t2 := fun h ↦ by
    have := congrArg Subtype.val h; dsimp [t1, t2] at this; linarith
  rcases ht0 with h0 | h0 <;> rcases ht1 with h1 | h1 <;> rcases ht2 with h2 | h2
  · exact h01 (hp_inj (h0.trans h1.symm))
  · exact h01 (hp_inj (h0.trans h1.symm))
  · exact h02 (hp_inj (h0.trans h2.symm))
  · exact h12 (hp_inj (h1.trans h2.symm))
  · exact h12 (hp_inj (h1.trans h2.symm))
  · exact h02 (hp_inj (h0.trans h2.symm))
  · exact h01 (hp_inj (h0.trans h1.symm))
  · exact h01 (hp_inj (h0.trans h1.symm))

private noncomputable def mapPi1 {Y : Type*} [TopologicalSpace Y] (y₀ x : Y) :
    FundamentalGroup Y x →* FundamentalGroup (Tail Y y₀) (Tail.inl x) :=
  FundamentalGroup.mapOfEq ⟨(Tail.inl : Y → Tail Y y₀), continuous_inl⟩ rfl

private theorem mapPi1_injective {Y : Type*} [TopologicalSpace Y] (y₀ x : Y) :
    Function.Injective (mapPi1 y₀ x) := by
  let fi : C(Y, Tail Y y₀) := ⟨(Tail.inl : Y → Tail Y y₀), continuous_inl⟩
  let fr : C(Tail Y y₀, Y) := ⟨retract (y₀ := y₀), continuous_retract⟩
  intro a b hab
  have h1 : FundamentalGroup.mapOfEq fr (show fr (Tail.inl x) = x from rfl) (mapPi1 y₀ x a) =
      FundamentalGroup.mapOfEq fr (show fr (Tail.inl x) = x from rfl) (mapPi1 y₀ x b) :=
    congrArg _ hab
  have hcomp : ∀ g : FundamentalGroup Y x,
      FundamentalGroup.mapOfEq fr (show fr (Tail.inl x) = x from rfl) (mapPi1 y₀ x g) = g := by
    intro g
    cases g with
    | of q =>
      dsimp only [mapPi1]
      rw [FundamentalGroup.mapOfEq_apply, FundamentalGroup.mapOfEq_apply]
      congr 1
      induction q using Quotient.ind with
      | _ γ =>
        apply Quotient.sound
        change Path.Homotopic _ γ
        convert Path.Homotopic.refl γ using 1
        ext t; rfl
  rwa [hcomp a, hcomp b] at h1

/-- Resolution of `TBE-OP-11128`: attaching a 2-point Sierpiński tail to the Klein bottle yields a
path-connected, non-arc-connected space with non-abelian fundamental group. -/
theorem curated100Frontier11128 : Curated100Frontier11128 := by
  obtain ⟨y₀⟩ : Nonempty KleinBottle := inferInstance
  refine ⟨Tail KleinBottle y₀, instTailTop, pathPreconnected_tail y₀, ?_,
    (fun hh ↦ (not_injectivelyPathConnected_tail y₀) (@TopologyByExample.ArcConnectedSpace.injectivelyPathConnectedSpace _ _ hh))⟩
  intro hAb
  apply KleinBottle.not_abelianFundamentalGroupSpace
  refine ⟨fun x a b ↦ ?_⟩
  apply mapPi1_injective y₀ x
  rw [map_mul, map_mul]
  exact hAb.out (Tail.inl x) _ _

/-- Resolution of `TBE-OP-11130`: attaching a 2-point Sierpiński tail to `ℝP³` yields a
path-connected, non-arc-connected space whose fundamental group is not torsion-free. -/
theorem curated100Frontier11130 : Curated100Frontier11130 := by
  have _ : PathConnectedSpace RealProjectiveThreeSpace :=
    CWManifolds.realProjectiveThreeSpace_pathConnectedSpace
  obtain ⟨y₀⟩ : Nonempty RealProjectiveThreeSpace := inferInstance
  refine ⟨Tail RealProjectiveThreeSpace y₀, instTailTop, pathPreconnected_tail y₀,
    (fun hh ↦ (not_injectivelyPathConnected_tail y₀) (@TopologyByExample.ArcConnectedSpace.injectivelyPathConnectedSpace _ _ hh)), ?_⟩
  intro hTF
  apply CWManifolds.realProjectiveThreeSpace_not_torsionFreeFundamentalGroup
  refine ⟨fun x g n hn hgn ↦ ?_⟩
  apply mapPi1_injective y₀ x
  rw [map_one]
  exact hTF.out (Tail.inl x) _ n hn (by rw [← map_pow, hgn, map_one])

end TopologyByExample.OpenProblems.Solutions.TbeOp11128And11130
