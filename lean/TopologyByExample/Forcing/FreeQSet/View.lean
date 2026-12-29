/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeQSet.Formats
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
import TopologyByExample.Forcing.FormulaMeta.Tactic
import TopologyByExample.Forcing.FormulaMeta.Lib

/-!
# The visible part of a stem

The trace on a countable elementary submodel sees an initial part of a free stem,
and sees the whole stem at a Hechler or separation stage.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeQSet

open TransitiveModel TreePoset CaptureFormula

open Classical in
/-- In a free set order retain just the points of the stem below the cut.
The other two orders have countably many possible stems. -/
@[expose] def cut (n S δ s : ZFSet.{u}) :=
  if n = ∅ ∧ S ≠ ∅ then s ∩ δ else s

/-- The relation between a stem and its visible part. -/
@[expose] def Visible (t n S δ s : ZFSet.{u}) : Prop := t = cut n S δ s

/-- The part of a condition seen in a countable elementary submodel. -/
@[expose] def View (V : Set ZFSet.{u}) (z δ i t : ZFSet.{u}) : Prop :=
  ∃ n ∈ V, ∃ S ∈ V, ∃ e ∈ V, ∃ A ∈ V, ∃ P ∈ V, z = encode n S e A P ∧
    ∃ s ∈ A, ∃ F ∈ P, ZFSet.pair i (ZFSet.pair s F) ∈ e ∧ Visible t n S δ s

private theorem uniform_cut : Uniform.{u} fun _ _ ρ ↦
    Visible (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) := by
  have h : Uniform.{u} fun _ _ ρ ↦
      ((ρ 1 = ∅ ∧ ρ 2 ≠ ∅) ∧ ρ 0 = ρ 4 ∩ ρ 3) ∨
      (¬ (ρ 1 = ∅ ∧ ρ 2 ≠ ∅) ∧ ρ 0 = ρ 4) := by uform_auto
  apply h.of_iff
  intro V t ρ hρ
  unfold Visible cut
  split <;> tauto

theorem uniform_view : Uniform.{u} fun V _ ρ ↦ View V (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  unfold View encode
  uform_auto [uniform_cut]

variable {V : Set ZFSet.{u}} {T g R n S e A P z δ i s t : ZFSet.{u}}

theorem View.unpack (h : View V (encode n S e A P) δ i t) :
    ∃ a ∈ A, ∃ F ∈ P, ZFSet.pair i (ZFSet.pair a F) ∈ e ∧ t = cut n S δ a := by
  obtain ⟨_, -, _, -, _, -, _, -, _, -, h, h'⟩ := h
  obtain ⟨rfl, rfl, rfl, rfl, rfl⟩ := encode_inj.mp h
  exact h'

variable [TransitiveModel V]

theorem Describes.view_iff (h : Describes V T g R (encode n S e A P)) :
    View V (encode n S e A P) δ i t ↔
      ∃ a ∈ A, ∃ F ∈ P, ZFSet.pair i (ZFSet.pair a F) ∈ e ∧ t = cut n S δ a := by
  obtain ⟨_, hn, _, hs, _, he, _, ha, _, hp, h, -⟩ := h
  obtain ⟨rfl, rfl, rfl, rfl, rfl⟩ := encode_inj.mp h
  exact ⟨View.unpack, fun h ↦ ⟨_, hn, _, hs, _, he, _, ha, _, hp, rfl, h⟩⟩

theorem Describes.zero (h : Describes V T g R z) : View V z δ ∅ ∅ := by
  obtain ⟨n, hn, S, hs, e, he, A, ha, P, hp, rfl, h⟩ := h
  refine ⟨_, hn, _, hs, _, he, _, ha, _, hp, rfl, ?_⟩
  have h0 : ∅ = cut n S δ ∅ := by
    unfold cut
    split
    · exact ZFSet.ext fun x ↦ by rw [ZFSet.mem_inter]; simp
    · rfl
  rcases h with ⟨-, -, rfl, rfl, h⟩ | ⟨-, -, -, rfl, rfl, h⟩ | ⟨-, -, rfl, rfl, h⟩
  · obtain ⟨f, hf, -, hc⟩ := h.zero
    exact ⟨_, empty_mem_finSeqs_omega, _, hf, hc, h0⟩
  · obtain ⟨_, -, rfl, ha, hp, hc⟩ := h.zero
    exact ⟨_, ha, _, hp, hc, h0⟩
  · have hc := (pair_mem_iff_apply_eq h.func
      (omega_subset_aleph1In ZFSet.omega_zero)).mpr h.top
    exact ⟨_, empty_mem_finSubsetsIn (prod_mem omega_mem rndBinSeqs_mem), _,
      empty_mem_finSubsetsIn (prod_mem omega_mem hs), hc, h0⟩

/-- Every possible stem, hence also its restriction, belongs to the ground model. -/
theorem Describes.view {U : Set ZFSet.{u}} [TransitiveModel U]
    (h : Describes V T g R z) (ho : aleph1In V = aleph1In U) (hd : δ ∈ U)
    (hi : i ∈ aleph1In V) : ∃ t ∈ U, View V z δ i t := by
  obtain ⟨n, hn, S, hS, e, he, A, ha, P, hp, rfl, h⟩ := h
  suffices ∃ s ∈ A, ∃ F ∈ P, ZFSet.pair i (ZFSet.pair s F) ∈ e ∧ s ∈ U by
    obtain ⟨s, hs, F, hF, hi, hu⟩ := this
    have hcut : cut n S δ s ∈ U := by
      unfold cut
      split
      · exact inter_mem hu hd
      · exact hu
    exact ⟨_, hcut, _, hn, _, hS, _, he, _, ha, _, hp, rfl, _, hs, _, hF, hi, rfl⟩
  rcases h with ⟨-, -, rfl, rfl, h⟩ | ⟨-, -, -, rfl, rfl, h⟩ | ⟨-, -, rfl, rfl, h⟩
  · obtain ⟨s, hs, f, hf, hc⟩ := h.total _ hi
    exact ⟨_, hs, _, hf, hc, trans Hechler.FS_mem hs⟩
  · obtain ⟨s, hs, f, hf, hc⟩ := h.total _ hi
    obtain ⟨-, hsub, hfin, -⟩ := FreePoset.mem_freeParts.mp hs
    rw [ho] at hsub
    exact ⟨_, hs, _, hf, hc, mem_of_mem_finSubsetsIn aleph1In_mem
      (mem_finSubsetsIn_of_finite aleph1In_mem hfin hsub)⟩
  · obtain ⟨a, ha, E, hE, hv, -⟩ := exists_of_mem_sepP (h.mem hi)
    obtain ⟨hsub, hfin⟩ := (mem_finSubsetsIn_iff (prod_mem omega_mem rndBinSeqs_mem)).mp ha
    exact ⟨_, ha, _, hE, (pair_mem_iff_apply_eq h.func hi).mpr hv,
      mem_of_mem_finSubsetsIn (prod_mem omega_mem rndBinSeqs_mem)
        (mem_finSubsetsIn_of_finite (prod_mem omega_mem rndBinSeqs_mem) hfin hsub)⟩

/-- Two presentations of a single condition in the given enumeration have the same view. -/
theorem Describes.unique {t' : ZFSet.{u}} (h : Describes V T g R z)
    (pre : Hechler.IsPre (aleph1In V) R) (hi : i ∈ aleph1In V)
    (ht : View V z δ i t) (ht' : View V z δ i t') : t = t' := by
  obtain ⟨n, -, S, -, e, -, A, -, P, -, rfl, h⟩ := h
  obtain ⟨a, ha, F, hf, hv, rfl⟩ := ht.unpack
  obtain ⟨b, hb, E, he, hw, rfl⟩ := ht'.unpack
  suffices a = b by rw [this]
  rcases h with ⟨-, -, rfl, rfl, h⟩ | ⟨-, -, -, rfl, rfl, h⟩ | ⟨-, -, rfl, rfl, h⟩
  · have h₁ := ((h.le_iff _ hi _ hi _ ha _ hb _ hf _ he hv hw).mp (pre.refl _ hi)).1
    have h₂ := ((h.le_iff _ hi _ hi _ hb _ ha _ he _ hf hw hv).mp (pre.refl _ hi)).1
    exact ZFSet.ext fun _ ↦ ⟨(h₂ ·), (h₁ ·)⟩
  · have h₁ := ((h.le_iff _ hi _ hi _ ha _ hb _ hf _ he hv hw).mp (pre.refl _ hi)).1
    have h₂ := ((h.le_iff _ hi _ hi _ hb _ ha _ he _ hf hw hv).mp (pre.refl _ hi)).1
    exact ZFSet.ext fun _ ↦ ⟨(h₂ ·), (h₁ ·)⟩
  · have eq := ((pair_mem_iff_apply_eq h.func hi).mp hv).symm.trans
      ((pair_mem_iff_apply_eq h.func hi).mp hw)
    exact (ZFSet.pair_inj.mp eq).1

end TopologyByExample.Forcing.FreeQSet
