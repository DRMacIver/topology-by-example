/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomTreeIteration.Step
public import TopologyByExample.Forcing.TowerAutomorphisms.Coding
public import TopologyByExample.Forcing.TowerAutomorphisms.Order
import TopologyByExample.Forcing.RandomTreeIteration.Runs
import TopologyByExample.Forcing.SouslinFree.Ground
import TopologyByExample.Forcing.TowerAutomorphisms.Catching

/-!
# The bounding and splitting numbers in iterations of tower forcings

If the ground model satisfies the continuum hypothesis, then `𝔟 = 𝔰 = ℵ₁` in the extension by each
stage of the iteration of tower forcings. For a sequence of reals of the ground model with terms in
a Luzin set has long constant runs, and this remains true in the extension.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tower

open TransitiveModel

variable {D : Code.{u}} {M : CTM.{u}} {B : Book M} {α : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- If the rows of `r` catch a family `E` with spines in the ground model, then they do so in the
extension by each stage of the iteration of tower forcings. -/
theorem catches_tower (ok : D.Ok M.carrier) (hD : D.Full M.carrier) (ht : IsTower D B)
    {I r E : ZFSet.{u}} (hI : I ∈ M.carrier) (hIc : IsCountableIn M.carrier I) (hr : r ∈ M.carrier)
    (hE : E ∈ M.carrier) (hEI : ∀ e ∈ E, e ⊆ I) (hs : Spined M.carrier (aleph1In M.carrier) I r E)
    (h : Catches (aleph1In M.carrier) r E M.carrier) (hα : B.Index α)
    (hG : IsGeneric (B.poset hα) G) :
    Catches (aleph1In M.carrier) r E (M.extend _ hG).carrier := by
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hW : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h0 {y : ZFSet.{u}} (hy : y ∈ ({∅} : ZFSet.{u})) : y = ∅ := ZFSet.mem_singleton.mp hy
  refine (catchesLabelled_tower ok hD ht (Z := {∅}) (F := ZFSet.omega)
    (singleton_mem (empty_mem _)) hω (fun O hO ↦ ⟨O, hO, fun _ h ↦ h⟩) (fun y hy k hk ↦ ?_) hI
    (isCountableIn_prod hI hω hIc isCountableIn_omega) hr hE hEI hs (fun Y hY hYs hu ↦ ?_) α hα G
      hG).catches (ZFSet.mem_singleton.mpr rfl) ZFSet.omega_zero
  · rw [h0 hy]
    convert hk using 1
    ext x
    simp
  · have hYm {ξ : ZFSet.{u}} : ξ ∈ dom Y ↔ ZFSet.pair ξ ∅ ∈ Y := by
      refine mem_dom.trans ⟨fun ⟨y, hy⟩ ↦ ?_, fun h ↦ ⟨_, h⟩⟩
      rwa [h0 (ZFSet.pair_mem_prod.mp (hYs hy)).2] at hy
    have hu' (γ : ZFSet.{u}) (hγ : γ ∈ aleph1In M.carrier) : ∃ ξ ∈ dom Y, γ ∈ ξ := by
      obtain ⟨ξ, y, hy, h⟩ := hu γ hγ
      exact ⟨ξ, mem_dom.mpr ⟨y, hy⟩, h⟩
    obtain ⟨e, he, hc⟩ := h _ (dom_mem hY) (fun ξ hξ ↦
      (ZFSet.pair_mem_prod.mp (hYs (hYm.mp hξ))).1) hu'
    obtain ⟨ξ₀, hξ₀, -⟩ := hu' ∅ (omega_subset_aleph1In ZFSet.omega_zero)
    refine ⟨ξ₀, ∅, hYm.mp hξ₀, e, he, fun O _ _ i hi ↦ ?_⟩
    obtain ⟨ξ, hξ, hri⟩ := hc i hi
    exact ⟨ξ, ∅, hYm.mp hξ, hri, fun n _ ↦ ZFSet.notMem_empty n⟩

/-- **The bounding and splitting numbers.** Over a model of the continuum hypothesis, each stage of
the iteration of tower forcings forces that `𝔟 = 𝔰 = ℵ₁`. -/
theorem bounding_splitting_eq_aleph1 (hCH : CHIn M.carrier) (ok : D.Ok M.carrier)
    (hD : D.Full M.carrier) (ht : IsTower D B) (hα : B.Index α) (hG : IsGeneric (B.poset hα) G) :
    BoundingNumberEqAleph1In (M.extend _ hG).carrier ∧
      SplittingNumberEqAleph1In (M.extend _ hG).carrier := by
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hW : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hMG : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have h1 : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ hα) hG
  obtain ⟨x, hx, hxf, hc⟩ := exists_catches_cones hCH
  have hxf' : ZFSet.IsFunc (aleph1In (M.extend _ hG).carrier)
      (cantorRealsIn (M.extend _ hG).carrier) x := by
    rw [h1]
    refine ⟨fun z hz ↦ ?_, hxf.2⟩
    obtain ⟨ξ, hξ, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hxf.1 hz)
    obtain ⟨hyM, hyf⟩ := mem_cantorRealsIn.mp hy
    exact ZFSet.pair_mem_prod.mpr ⟨hξ, mem_cantorRealsIn.mpr ⟨hMG hyM, hyf⟩⟩
  have hr : HasRuns (M.extend _ hG).carrier x :=
    hasRuns_of_catches (N₀ := M.carrier) fun k hk b hb ↦ by
      have hbM := trans (trans hω (zfNat_mem_omega 2)) hb
      rw [h1]
      exact catches_tower ok hD ht (prod_mem hω hω)
        (isCountableIn_prod hω hω isCountableIn_omega isCountableIn_omega) (runs_mem hW hx hbM)
        (starts_mem hk) (fun e he ↦ subset_of_mem_starts he) spined_runs (hc.runs hk hb) hα hG
  exact ⟨hr.boundingNumberEqAleph1In (hMG hx) hxf', hr.splittingNumberEqAleph1In (hMG hx) hxf'⟩

end TopologyByExample.Forcing.Tower
