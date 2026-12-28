/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Definability
public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Sets
public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Uniform
public import TopologyByExample.OpenProblems.Resolved.TightModel.P22Model
public import TopologyByExample.OpenProblems.Resolved.TightModel.SequenceSyntax
import all TopologyByExample.OpenProblems.Resolved.TightModel.SequenceSyntax

/-!
# Reducing a bad cover to a basis without a finite subcover

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TightIteration

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {A B C L f κ σ τ r p q i j X Y : ZFSet.{u}} {G : Set ZFSet.{u}}

open StageReflection TreePromises LevelSelection CoherentTree

variable {T α β γ δ Ω μ a b e t u x y z l g D S R : ZFSet.{u}}
  {I : CSIterSpec M (aleph2In M.carrier)} {W : Set ZFSet.{u}} [TransitiveModel W]
  {hg : FinalGeneric I G} {H : Set ZFSet.{u}}

open SmallCompact CohenSymmetry

namespace SpaceCase

variable {U U' D' F Z m n w k s v : ZFSet.{u}} {K : Set ZFSet.{u}}

/-- No finite subfamily of this family covers the point set. -/
def Uncovered (V : Set ZFSet.{u}) (X B : ZFSet.{u}) :=
  ∀ D ∈ V, D ⊆ B → IsFiniteIn V D → ¬ CoversAt X D

/-- The properties of a reading needed for the selection forcing. -/
def Good (V : Set ZFSet.{u}) (X B : ZFSet.{u}) :=
  (BaseAt X B ∧ RegularAt X B) ∧ SequentialAt V ZFSet.omega X B ∧ Uncovered V X B

/-- The assertion is uniform, so can be transferred between generic branches. -/
theorem uniform : TreePoset.Uniform.{u} fun V _ ρ ↦ Good V (ρ 0) (ρ 1) := by
  have hs : TreePoset.Uniform.{u} fun V _ ρ ↦ SequentialAt V ZFSet.omega (ρ 0) (ρ 1) := by
    obtain ⟨φ, hφ⟩ := (seq_def.{u} 0 1 2).exists_formula
    exact StageChoice.Term.omega.bind (P := fun V _ ρ ↦ SequentialAt V (ρ 0) (ρ 1) (ρ 2))
      ⟨φ, fun V _ ↦ hφ V trans⟩
  have hu : TreePoset.Uniform.{u} fun V _ ρ ↦ Uncovered V (ρ 0) (ρ 1) := by
    unfold Uncovered CoversAt
    udef
  refine TreePoset.Uniform.and ?_ (hs.and hu)
  unfold BaseAt CoversAt RegularAt
  udef

/-- Transfer any finite list of requests along an arbitrary relation.
Finiteness suffices for the resulting choices to be in the model. -/
theorem finite_select (hy : Y ∈ V) (hf : Set.Finite {x | x ∈ F})
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hr : ∀ x ∈ F, ∃ y ∈ Y, R x y) :
    ∃ D ∈ V, D ⊆ Y ∧ IsFiniteIn V D ∧ ∀ x ∈ F, ∃ y ∈ D, R x y := by
  classical
  choose! f hfy hfr using hr
  obtain ⟨D, hd, hi, he⟩ := exists_isFiniteIn_of_finite (M := V) (hf.image f) (by
    rintro _ ⟨x, hx, rfl⟩
    exact trans hy (hfy x hx))
  refine ⟨D, hd, fun y h ↦ ?_, hi, fun x hx ↦ ⟨_, (he _).mpr ⟨_, hx, rfl⟩, hfr x hx⟩⟩
  obtain ⟨x, hx, rfl⟩ := (he _).mp h
  exact hfy x hx

/-- Discard the basic sets which are not subordinate to the given cover. -/
theorem corefine (hb : B ∈ V) (hbase : BaseAt X B) (hr : RegularAt X B)
    (hs : SequentialAt V ZFSet.omega X B) (hn : ¬ CompactAt V ZFSet.omega X B) :
    ∃ D ∈ V, D ⊆ B ∧ Good V X D := by
  unfold CompactAt at hn
  push Not at hn
  obtain ⟨F, hf, hfb, hfc, hn⟩ := hn
  let D := ZFSet.sep (fun U ↦ ∃ W ∈ F, U ⊆ W) B
  have hd : D ∈ V := sep_mem_of_definable (by zfdef) hb
  have hh : D ⊆ B := ZFSet.sep_subset
  have hfd : F ⊆ D := fun _ h ↦ ZFSet.mem_sep.mpr ⟨hfb h, _, h, fun _ h ↦ h⟩
  have hdown {U W : ZFSet.{u}} (hu : U ∈ D) (hw : W ∈ B) (hs : W ⊆ U) : W ∈ D := by
    obtain ⟨_, Z, hz, huz⟩ := ZFSet.mem_sep.mp hu
    exact ZFSet.mem_sep.mpr ⟨hw, _, hz, fun _ h ↦ huz (hs h)⟩
  refine ⟨_, hd, hh, ⟨⟨fun _ h ↦ hbase.1 _ (hh h), ?_, ?_⟩, ?_⟩, ?_, ?_⟩
  · intro x hx
    obtain ⟨U, hu, hx⟩ := hfc x hx
    exact ⟨U, hfd hu, hx⟩
  · intro U hu Z hz x hx hx'
    obtain ⟨W, hw, hwx, hwu, hwz⟩ := hbase.2.2 U (hh hu) Z (hh hz) x hx hx'
    exact ⟨W, hdown hu hw hwu, hwx, hwu, hwz⟩
  · intro U hu x hx
    obtain ⟨W, hw, hwx, hwy⟩ := hr U (hh hu) x hx
    obtain ⟨Z, hz, hzx, hzu, hzw⟩ := hbase.2.2 _ (hh hu) _ hw _ hx hwx
    refine ⟨Z, hdown hu hz hzu, hzx, fun y hy hyu ↦ ?_⟩
    obtain ⟨A, ha, hya, hwa⟩ := hwy y hy hyu
    obtain ⟨C, hc, hyc⟩ := hfc _ hy
    obtain ⟨L, hl, hyl, hlc, hla⟩ := hbase.2.2 _ (hfb hc) _ ha _ hyc hya
    exact ⟨_, hdown (hfd hc) hl hlc, hyl, fun _ hz h ↦ hwa _ (hzw hz) (hla h)⟩
  · intro f hf h
    obtain ⟨x, hx, g, hg, hg', hi, hc⟩ := hs f hf h
    exact ⟨_, hx, _, hg, hg', hi, fun _ hu ↦ hc _ (hh hu)⟩
  intro A _ had hi hcov
  obtain ⟨C, hc, hcf, hfin, he⟩ := finite_select hf (IsFiniteIn.finite hi)
    (R := fun U W ↦ U ⊆ W) (fun _ h ↦ (ZFSet.mem_sep.mp (had h)).2)
  apply hn C hc hcf ((StationaryIdeal.finite_iff _ _).mpr hfin)
  intro x hx
  obtain ⟨U, hu, hx⟩ := hcov _ hx
  obtain ⟨W, hw, hsub⟩ := he U hu
  exact ⟨_, hw, hsub hx⟩

end SpaceCase

end TopologyByExample.Forcing.TightIteration
