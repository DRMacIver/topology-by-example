/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
public import TopologyByExample.OpenProblems.RecentProgress2
import Mathlib.Basic.Denumerable
import Mathlib.Logic.Equiv.Option

/-!
# Countable powers of the function space of a filter

The questions TBE-OP-1422 and TBE-OP-2296 ask the same thing. Subtracting the value
at the filter point leaves a null sequence along the filter. For this standard
splitting see Dobrowolski, Marciszewski and Mogilski, *On topological classification
of function spaces of low Borel complexity* (1991), just before Corollary 3.5.
To store the extra real coordinate, shift on the complement of a filter member
with infinite complement. For the cofinite filter shift on all the integers.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.FilterPowers

open Filter Opit1GeneralContinuaAlgCp RecentProgress2

private theorem spare (F : Filter ℕ) (hF : F ≤ cofinite) :
    ∃ e : Option ℕ ≃ ℕ, Filter.map (fun n ↦ e (some n)) F = F := by
  classical
  by_cases h : F = cofinite
  · subst F
    refine ⟨(Equiv.optionEquivSumPUnit.{0} ℕ).trans Equiv.natEquivNatSumPUnit.symm, ?_⟩
    rw [Nat.cofinite_eq_atTop]
    exact map_add_atTop_eq_nat 1
  have hs : ∃ s ∈ F, s ∉ (cofinite : Filter ℕ) := by
    by_contra! hall
    exact h (le_antisymm hF fun s hmem ↦ hall s hmem)
  obtain ⟨s, hs, hi⟩ := hs
  have : Infinite {n : ℕ // n ∉ s} := Set.infinite_coe_iff.mpr (show (sᶜ).Infinite from hi)
  obtain ⟨pack⟩ : Nonempty (({n : ℕ // n ∉ s} ⊕ PUnit.{1}) ≃ {n : ℕ // n ∉ s}) :=
    nonempty_equiv_of_countable
  let split := Equiv.sumCompl (fun n : ℕ ↦ n ∈ s)
  let e := (Equiv.optionEquivSumPUnit.{0} ℕ).trans
    ((Equiv.sumCongr split.symm (Equiv.refl PUnit.{1})).trans
      ((Equiv.sumAssoc _ _ _).trans ((Equiv.sumCongr (Equiv.refl _) pack).trans split)))
  refine ⟨e, (Filter.map_congr (show (fun n ↦ e (some n)) =ᶠ[F] id from ?_)).trans
    Filter.map_id⟩
  filter_upwards [hs] with n hn
  change split ((Equiv.sumCongr (Equiv.refl _) pack)
    (Equiv.sumAssoc _ _ _ (.inl (split.symm n)))) = n
  rw [show split.symm n = .inl ⟨n, hn⟩ from Equiv.sumCompl_symm_apply_of_pos hn]
  rfl

private theorem continuous_iff (F : Filter ℕ) (f : Option ℕ → ℝ) :
    @Continuous _ _ (filterSpaceTop F) _ f ↔
      ∀ ε : ℝ, 0 < ε → {n : ℕ | |f (some n) - f none| < ε} ∈ F := by
  let _t := filterSpaceTop F
  constructor
  · intro hf ε hε
    have h : IsOpen (f ⁻¹' Metric.ball (f none) ε) := Metric.isOpen_ball.preimage hf
    change (f none ∈ Metric.ball (f none) ε →
      {n : ℕ | f (some n) ∈ Metric.ball (f none) ε} ∈ F) at h
    simpa only [Metric.mem_ball, Real.dist_eq] using h (Metric.mem_ball_self hε)
  · intro hf
    rw [continuous_def]
    intro s hs
    change f none ∈ s → {n : ℕ | f (some n) ∈ s} ∈ F
    intro hp
    obtain ⟨ε, hε, hsub⟩ := Metric.isOpen_iff.mp hs (f none) hp
    apply mem_of_superset (hf ε hε)
    intro n hn
    exact hsub (Metric.mem_ball.mpr (by rwa [Real.dist_eq]))

private noncomputable def encode (e : Option ℕ ≃ ℕ) (f : Option ℕ → ℝ) (i : ℕ) : ℝ :=
  Option.elim (e.symm i) (f none) (fun n ↦ f (some n) - f none)

private noncomputable def decode (e : Option ℕ ≃ ℕ) (x : ℕ → ℝ) (i : Option ℕ) : ℝ :=
  Option.elim i (x (e none)) (fun n ↦ x (e (some n)) + x (e none))

/-- The filter function space is homeomorphic to the space of filter-null sequences. -/
noncomputable def cpHomeo (F : Filter ℕ) (hF : F ≤ cofinite) :
    letI := filterSpaceTop F
    CpSpace (Option ℕ) ≃ₜ ↥(filterSubspaceCF F) := by
  letI := filterSpaceTop F
  let e := (spare F hF).choose
  have he : Filter.map (fun n ↦ e (some n)) F = F := (spare F hF).choose_spec
  refine
    { toFun := fun f ↦ ⟨encode e f.val, ?_⟩
      invFun := fun x ↦ ⟨decode e x.val, ?_⟩
      left_inv := ?_
      right_inv := ?_
      continuous_toFun := ?_
      continuous_invFun := ?_ }
  · intro ε hε
    have back (s : Set ℕ) (hs : (fun n ↦ e (some n)) ⁻¹' s ∈ F) : s ∈ F := by
      rw [← he, Filter.mem_map]
      exact hs
    apply back
    change {n : ℕ | |encode e f.val (e (some n))| < ε} ∈ F
    simpa only [encode, Equiv.symm_apply_apply, Option.elim_some] using
      (continuous_iff F f.val).mp f.property ε hε
  · apply (continuous_iff F _).mpr
    intro ε hε
    have h : {i | |x.val i| < ε} ∈ Filter.map (fun n ↦ e (some n)) F := by
      rw [he]
      exact x.property ε hε
    simpa only [Filter.mem_map, Set.preimage_ofPred_eq, decode, Option.elim_some,
      Option.elim_none, add_sub_cancel_right] using h
  · intro f
    apply Subtype.ext
    funext i
    change decode e (encode e f.val) i = f.val i
    cases i <;> simp [decode, encode]
  · intro x
    apply Subtype.ext
    funext i
    change encode e (decode e x.val) i = x.val i
    obtain ⟨j, rfl⟩ := e.surjective i
    cases j <;> simp [encode, decode]
  · apply Continuous.subtype_mk
    apply continuous_pi
    intro i
    change Continuous (fun f : CpSpace (Option ℕ) ↦ encode e f.val i)
    unfold encode
    cases e.symm i
    · exact (continuous_apply none).comp continuous_subtypeVal
    · exact ((continuous_apply _).comp continuous_subtypeVal).sub
        ((continuous_apply none).comp continuous_subtypeVal)
  · apply Continuous.subtype_mk
    apply continuous_pi
    intro i
    change Continuous (fun x : ↥(filterSubspaceCF F) ↦ decode e x.val i)
    cases i with
    | none => exact (continuous_apply (e none)).comp continuous_subtypeVal
    | some n =>
      exact ((continuous_apply (e (some n))).comp continuous_subtypeVal).add
        ((continuous_apply (e none)).comp continuous_subtypeVal)

private theorem power_iff {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) :
    Nonempty (X ≃ₜ (ℕ → X)) ↔ Nonempty (Y ≃ₜ (ℕ → Y)) := by
  let h : (ℕ → X) ≃ₜ (ℕ → Y) := Homeomorph.piCongrRight (fun _ ↦ e)
  exact ⟨fun ⟨f⟩ ↦ ⟨(e.symm.trans f).trans h⟩, fun ⟨g⟩ ↦ ⟨(e.trans g).trans h.symm⟩⟩

/-- TBE-OP-2296 is equivalent to TBE-OP-1422. The common question remains open. -/
theorem filter_powers_iff :
    MarciszewskiCpFilterSpaceHomeoCountablePower ↔
      DobrowolskiMogilskiFilterSpaceHomeoCountablePower := by
  constructor
  · intro h F hne hF
    let _t := filterSpaceTop F
    apply (power_iff (cpHomeo F hF)).mp
    rw [Nat.cofinite_eq_atTop] at hF
    exact h F hne (fun n ↦ hF (Ici_mem_atTop n))
  · intro h F hne htail
    let _t := filterSpaceTop F
    have hF : F ≤ cofinite := by
      rw [Nat.cofinite_eq_atTop]
      intro s hs
      obtain ⟨n, hn⟩ := mem_atTop_sets.mp hs
      exact mem_of_superset (htail n) fun i hi ↦ hn i hi
    exact (power_iff (cpHomeo F hF)).mpr (h F hne hF)

end TopologyByExample.OpenProblems.Solutions.FilterPowers
