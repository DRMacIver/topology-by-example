/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Branch.Effective
public import TopologyByExample.Forcing.Capture.Iteration.Basic.Request
public import TopologyByExample.Forcing.TestSystems.Submodels

/-!
# A region is coded by the nodes on its first level

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBranch

open TransitiveModel
open FormulaMeta (term_singleton)

open CaptureGuides

open CaptureIteration CapturePatterns CaptureVertices
open TreePoset (ctbl ctbl_mem mem_ctbl)
open RandomGuess (checks checks_mem mem_checks)

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
variable {Ω π α β γ η ξ k l a b n B C D E F X Y U R S T p q r x y z f m t L J c i j A : ZFSet.{u}}

/-- The nonempty horizontal slice generating a given region. -/
def Horizontal (Ω π R c : ZFSet.{u}) :=
  ∃ α ∈ Ω, (∃ k ∈ ZFSet.omega, ZFSet.pair α k ∈ R) ∧
    From Ω π R α ∧ c = ZFSet.prod {α} (sectionAt R α)

/-- Every such slice is a subset of the nodes. -/
theorem Horizontal.sub (h : Horizontal Ω π R c) : c ⊆ nodes Ω := by
  obtain ⟨α, ha, -, -, rfl⟩ := h
  intro z hz
  obtain ⟨β, hb, l, hl, rfl⟩ := ZFSet.mem_prod.mp hz
  rw [ZFSet.mem_singleton.mp hb]
  exact node_iff.mpr ⟨ha, (mem_section.mp hl).1⟩

/-- Such a slice is countable in the model. -/
theorem Horizontal.countable (h : Horizontal Ω π R c) (ho : Ω ∈ V) (hr : R ∈ V) :
    IsCountableIn V c := by
  obtain ⟨α, ha, -, -, rfl⟩ := h
  have ha' := trans ho ha
  have hs := section_mem hr ha'
  exact isCountableIn_prod (singleton_mem ha') hs (isCountableIn_singleton ha')
    (isCountableIn_of_subset hs omega_mem (fun _ h ↦ (mem_section.mp h).1) isCountableIn_omega)

/-- A slice determines the region uniquely. -/
theorem Horizontal.unique (L : Levels V Ω π) (hp : p ∈ (order L).P) (hq : q ∈ (order L).P)
    (h : Horizontal Ω π p c) (h' : Horizontal Ω π q c) : p = q := by
  obtain ⟨α, ha, ⟨k, hk, hh⟩, hf, rfl⟩ := h
  obtain ⟨β, hb, -, hg, he⟩ := h'
  have hn : ZFSet.pair α k ∈ ZFSet.prod {α} (sectionAt p α) :=
    ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, mem_section.mpr ⟨hk, hh⟩⟩
  rw [he] at hn
  obtain rfl := ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hn).1
  have he' : sectionAt p α = sectionAt q α := by
    apply ZFSet.ext
    intro l
    have hi := congrArg (fun X ↦ ZFSet.pair α l ∈ X) he
    simpa only [ZFSet.pair_mem_prod, ZFSet.mem_singleton, true_and] using iff_of_eq hi
  rw [← expand L hp ha hf, ← expand L hq hb hg, he']

/-- Every region has an internal slice. -/
theorem horizontal_exists (L : Levels V Ω π) (hp : p ∈ (order L).P) :
    ∃ c ∈ V, Horizontal Ω π p c := by
  obtain ⟨hp', -, α, ha, hh, hf⟩ := (mem_order L).mp hp
  have ha' := trans L.indices ha
  exact ⟨_, prod_mem (singleton_mem ha') (section_mem hp' ha'), _, ha, hh, hf, rfl⟩

open CaptureFormula
open TreePoset (Uniform)

namespace Formula

variable {s t : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ZFSet.{u}}

/-- Taking a section is uniform. -/
theorem section_at (ht : Term t) (hs : Term s) :
    Term fun V _ ρ ↦ sectionAt (t V ρ) (s V ρ) := by
  have h : Uniform.{u} fun _ _ ρ ↦ ρ 0 = sectionAt (ρ 1) (ρ 2) := by
    refine by_members₂ (f := fun _ _ ↦ sectionAt)
      (fun _ _ _ hx _ hy ↦ section_mem hx hy) ?_
    have hd : Uniform.{u} fun _ _ ρ ↦ ρ 0 ∈ ZFSet.omega ∧
        ZFSet.pair (ρ 2) (ρ 0) ∈ ρ 1 := by uform
    exact hd.of_iff fun _ _ _ _ ↦ mem_section.symm
  exact ⟨fun V _ ρ h ↦ section_mem (ht.mem V ρ h) (hs.mem V ρ h),
    app₃ (R := fun _ _ y x z ↦ y = sectionAt x z) h (.var 0) ht.shift hs.shift⟩

/-- The test for a horizontal slice. -/
theorem horizontal : Uniform.{u} fun V _ ρ ↦ Horizontal (aleph1In V) (ρ 0) (ρ 1) (ρ 2) := by
  unfold Horizontal From
  uform [lower, section_at, product, term_singleton]

end Formula

end TopologyByExample.Forcing.CaptureBranch
