/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Branch.TowerTest
public import TopologyByExample.Forcing.Model.Sections
public import TopologyByExample.Forcing.TreePoset.Poset

/-!
# A region is coded by the nodes on its first level

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBranch

open TransitiveModel
open FormulaMeta (term_prod term_singleton)

open CaptureGuides

open CaptureVertices
open TreePoset (ctbl ctbl_mem mem_ctbl)

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
variable {M : CTM.{u}} {P : ForcingPoset M.carrier}
variable {Ω π α β k l X R p q x y z f t L c : ZFSet.{u}}

/-- The nonempty horizontal slice generating a given region. -/
def Horizontal (Ω π R c : ZFSet.{u}) :=
  ∃ α ∈ Ω, (∃ k ∈ ZFSet.omega, ZFSet.pair α k ∈ R) ∧
    From Ω π R α ∧ c = ZFSet.prod {α} (natSection R α)

/-- Every such slice is a subset of the nodes. -/
theorem Horizontal.sub (h : Horizontal Ω π R c) : c ⊆ nodes Ω := by
  obtain ⟨α, ha, -, -, rfl⟩ := h
  intro z hz
  obtain ⟨β, hb, l, hl, rfl⟩ := ZFSet.mem_prod.mp hz
  rw [ZFSet.mem_singleton.mp hb]
  exact node_iff.mpr ⟨ha, (mem_natSection.mp hl).1⟩

/-- Such a slice is countable in the model. -/
theorem Horizontal.countable (h : Horizontal Ω π R c) (ho : Ω ∈ V) (hr : R ∈ V) :
    IsCountableIn V c := by
  obtain ⟨α, ha, -, -, rfl⟩ := h
  have ha' := trans ho ha
  have hs := natSection_mem hr ha'
  exact isCountableIn_prod (singleton_mem ha') hs (isCountableIn_singleton ha')
    (isCountableIn_of_subset hs omega_mem (fun _ h ↦ (mem_natSection.mp h).1) isCountableIn_omega)

/-- A slice determines the region uniquely. -/
theorem Horizontal.unique (L : Levels V Ω π) (hp : p ∈ (order L).P) (hq : q ∈ (order L).P)
    (h : Horizontal Ω π p c) (h' : Horizontal Ω π q c) : p = q := by
  obtain ⟨α, ha, ⟨k, hk, hh⟩, hf, rfl⟩ := h
  obtain ⟨β, hb, -, hg, he⟩ := h'
  have hn : ZFSet.pair α k ∈ ZFSet.prod {α} (natSection p α) :=
    ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, mem_natSection.mpr ⟨hk, hh⟩⟩
  rw [he] at hn
  obtain rfl := ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hn).1
  have he' : natSection p α = natSection q α := by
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
  exact ⟨_, prod_mem (singleton_mem ha') (natSection_mem hp' ha'), _, ha, hh, hf, rfl⟩

open CaptureFormula
open TreePoset (Uniform)

namespace Formula

variable {s t : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → ZFSet.{u}}

/-- Taking a section is uniform. -/
theorem section_at (ht : Term t) (hs : Term s) :
    Term fun V _ ρ ↦ natSection (t V ρ) (s V ρ) := by
  have h : Uniform.{u} fun _ _ ρ ↦ ρ 0 = natSection (ρ 1) (ρ 2) := by
    refine by_members₂ (f := fun _ _ ↦ natSection)
      (fun _ _ _ hx _ hy ↦ natSection_mem hx hy) ?_
    have hd : Uniform.{u} fun _ _ ρ ↦ ρ 0 ∈ ZFSet.omega ∧
        ZFSet.pair (ρ 2) (ρ 0) ∈ ρ 1 := by uform
    exact hd.of_iff fun _ _ _ _ ↦ mem_natSection.symm
  exact ⟨fun V _ ρ h ↦ natSection_mem (ht.mem V ρ h) (hs.mem V ρ h),
    app₃ (R := fun _ _ y x z ↦ y = natSection x z) h (.var 0) ht.shift hs.shift⟩

/-- The test for a horizontal slice. -/
theorem horizontal : Uniform.{u} fun V _ ρ ↦ Horizontal (aleph1In V) (ρ 0) (ρ 1) (ρ 2) := by
  unfold Horizontal From
  uform [lower, section_at, term_prod, term_singleton]

end Formula

end TopologyByExample.Forcing.CaptureBranch
