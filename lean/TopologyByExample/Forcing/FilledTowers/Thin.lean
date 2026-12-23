/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TowerAutomorphisms.Limit
public import TopologyByExample.Forcing.FilledTowers.Pairs
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Precaliber.Toolkit
import all TopologyByExample.Forcing.TowerAutomorphisms.Pairs
import all TopologyByExample.Forcing.TowerAutomorphisms.Thin
import all TopologyByExample.Forcing.FilledTowers.Pairs

/-!
# Uniform sets of conditions of an iteration with tower forcings

Each uncountable set of normal conditions of the stage `η + 1` with `η` in `D.T` has an uncountable
subset whose members have the same last stem and the same number of promises at `η` with levels
below `β`, and whose supports have only `η` and coordinates below `β` in common in pairs. Here `β`
is `0`, or a stage in `D.T` such that the last stage of `D.T` before it belongs to all supports.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MixedTower

open TransitiveModel CccPrecaliber Tower

variable {D : Code.{u}} {N : CTM.{u}} {B : Book N} {β η A : ZFSet.{u}}

/-- Uncountably many conditions have the same number of promises with levels below `β`. -/
private theorem exists_list_piece (ok : D.Ok N.carrier) (hη : η ∈ aleph2In N.carrier)
    (hηT : η ∈ D.T) (hβ : β ∈ N.carrier)
    (hA : A ∈ N.carrier) (hAd : A ⊆ fsDomain N.carrier (insert η η))
    (hAu : ¬ IsCountableIn N.carrier A) (hAn : ∀ q ∈ A, η ∈ dom q ∧ ∃ k L, NormalAt D k L q)
    (B : Book N) :
    ∃ A' ∈ N.carrier, A' ⊆ A ∧ ¬ IsCountableIn N.carrier A' ∧ ∃ J : ℕ,
      ∀ q ∈ A', ∃ g ∈ N.carrier, Lists D.toCode η β J q g := by
  have hω : ZFSet.omega.{u} ∈ N.carrier := omega_mem
  have hO : aleph1In N.carrier ∈ N.carrier := aleph1In_mem
  have hηM := trans aleph2In_mem hη
  have hE := ok.E_mem
  have hXU := sUnion_mem ok.X_mem
  let R (J q : ZFSet.{u}) : Prop := ∃ g ∈ N.carrier, ZFSet.IsFunc J (ZFSet.sUnion D.X) g ∧
    ∀ x ∈ ZFSet.sUnion D.X, (∃ l ∈ J, ZFSet.pair l x ∈ g) ↔
      ((∃ a ∈ aleph1In N.carrier, ZFSet.pair η a ∈ q ∧ ZFSet.pair η (ZFSet.pair a x) ∈ D.E) ∧
        ∃ ζ ∈ β, ∃ ν ∈ N.carrier, x = ZFSet.pair ζ ν)
  have hR : Definable2 N.carrier R := by zfdef
  have hiff {J : ℕ} {q : ZFSet.{u}} (hq : q ∈ A) :
      R (zfNat J) q ↔ ∃ g ∈ N.carrier, Lists D.toCode η β J q g := by
    refine exists_congr fun g ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
      forall₂_congr fun x hx ↦ iff_congr Iff.rfl ?_
    obtain ⟨hqf, -, -, ha⟩ := cond_spec (B.index_succ hη) (hAd hq)
    have ha := ha η (hAn q hq).1
    have h1 : (∃ a ∈ aleph1In N.carrier, ZFSet.pair η a ∈ q ∧
        ZFSet.pair η (ZFSet.pair a x) ∈ D.E) ↔ x ∈ D.pr η (apply q η) := by
      refine Iff.trans ⟨fun ⟨a, _, h1, h2⟩ ↦ ⟨hx, ?_⟩, fun h ↦ ⟨_, ha.1, ha.2, h.2⟩⟩
        ZFSet.mem_sep.symm
      rwa [apply_eq_of_mem hqf h1]
    refine (and_congr h1 ⟨fun ⟨ζ, h1, ν, _, h2⟩ ↦ ⟨ζ, h1, ν, h2⟩,
      fun ⟨ζ, h1, ν, h2⟩ ↦ ⟨ζ, h1, ν, ?_, h2⟩⟩).trans ZFSet.mem_sep.symm
    subst h2
    exact trans (trans (trans hXU hx) (show {ζ, ν} ∈ ZFSet.pair ζ ν by simp [ZFSet.pair]))
      (show ν ∈ ({ζ, ν} : ZFSet.{u}) by simp)
  have hm (J : ZFSet.{u}) (hJ : J ∈ ZFSet.omega) : ZFSet.sep (R J) A ∈ N.carrier := by
    have hJN := trans hω hJ
    exact sep_mem_of_definable (by simp only [R]; zfdef) hA
  by_contra! hno
  refine hAu (isCountableIn_of_cover hω hA isCountableIn_omega hR (fun J hJ ↦ ?_) fun q hq ↦ ?_)
  · by_contra hu
    obtain ⟨J, rfl⟩ := mem_omega_iff.mp hJ
    obtain ⟨q, hq, h⟩ := hno _ (hm _ hJ) ZFSet.sep_subset hu J
    obtain ⟨hqA, hqR⟩ := ZFSet.mem_sep.mp hq
    obtain ⟨g, hg, h'⟩ := (hiff hqA).mp hqR
    exact h g hg h'
  · obtain ⟨hηq, k, L, hL⟩ := hAn q hq
    obtain ⟨J, g, hg, hgf, h⟩ := exists_list hXU (S := {x | x ∈ low (D.pr η (apply q η)) β})
      ((ok.finite L hL.mem).subset fun x hx ↦ low_subset (hL.prom η hηq hηT ▸ low_subset hx))
      fun x hx ↦ (ZFSet.mem_sep.mp (low_subset hx)).1
    exact ⟨_, zfNat_mem_omega J, (hiff hq).mpr ⟨g, hg, hgf, fun x _ ↦ h x⟩⟩

/-- Uncountable sets of normal conditions have uniform uncountable subsets. -/
theorem exists_thin (ok : D.Ok N.carrier) (hη : η ∈ aleph2In N.carrier) (hηT : η ∈ D.T)
    (hA : A ∈ N.carrier)
    (hAd : A ⊆ fsDomain N.carrier (insert η η)) (hAu : ¬ IsCountableIn N.carrier A)
    (hAn : ∀ q ∈ A, η ∈ dom q ∧ ∃ k L, NormalAt D k L q) (B : Book N) :
    ∃ A' ∈ N.carrier, A' ⊆ A ∧ ¬ IsCountableIn N.carrier A' ∧ ∃ ρ β,
      IsRootStage D B η ρ β ∧ (∀ q ∈ A', ρ ⊆ dom q) ∧
      (∃ k, ∀ q ∈ A', η ∈ dom q ∧ ∃ L, NormalAt D k L q) ∧
      (∀ q ∈ A', ∀ q' ∈ A', D.st η (apply q η) = D.st η (apply q' η)) ∧
      (∀ q ∈ A', ∀ q' ∈ A', q ≠ q' → ∀ γ ∈ dom q, γ ∈ dom q' → γ ∈ β ∨ γ = η) ∧
      ∃ J : ℕ, ∀ q ∈ A', ∃ g ∈ N.carrier, Lists D.toCode η β J q g := by
  have hα := B.index_succ hη
  obtain ⟨A₁, hA₁, hs₁, hu₁, hst⟩ := exists_stem_piece ok hη hηT hA hAd hAu hAn B
  obtain ⟨A₂, hA₂, hs₂, hu₂, ρ, hρ⟩ := exists_delta hα hA₁ (fun _ h ↦ hAd (hs₁ h)) hu₁
  have hA₂A {q : ZFSet.{u}} (h : q ∈ A₂) : q ∈ A := hs₁ (hs₂ h)
  have hd {q : ZFSet.{u}} (h : q ∈ A₂) := hAd (hA₂A h)
  obtain ⟨q₀, hq₀, q₁, hq₁, hne⟩ := exists_ne_of_uncountable hA₂ hu₂
  have hρd {q : ZFSet.{u}} (hq : q ∈ A₂) : ρ ⊆ dom q := by
    obtain ⟨q', hq', hne'⟩ : ∃ q' ∈ A₂, q ≠ q' := by
      by_cases h : q = q₀
      exacts [⟨q₁, hq₁, h ▸ hne⟩, ⟨q₀, hq₀, h⟩]
    exact fun x hx ↦ (ZFSet.mem_inter.mp (hρ q hq q' hq' hne' ▸ hx)).1
  obtain ⟨β, hβ⟩ := exists_isRootStage (B := B) hη hηT (hd hq₀) (hAn q₀ (hA₂A hq₀)).2
    (hAn q₁ (hA₂A hq₁)).2 (hρ q₀ hq₀ q₁ hq₁ hne)
  obtain ⟨A₃, hA₃, hs₃, hu₃, hJ⟩ := exists_list_piece ok hη hηT (B.index_mem hβ.index) hA₂
    (fun _ h ↦ hd h) hu₂ (fun q h ↦ hAn q (hA₂A h)) B
  obtain ⟨hη₀, k, L₀, hL₀⟩ := hAn q₀ (hA₂A hq₀)
  refine ⟨A₃, hA₃, fun _ h ↦ hA₂A (hs₃ h), hu₃, ρ, β, hβ,
    fun q hq ↦ hρd (hs₃ hq), ⟨k, fun q hq ↦ ?_⟩, fun q hq q' hq' ↦
      hst q (hs₂ (hs₃ hq)) q' (hs₂ (hs₃ hq')), fun q hq q' hq' hne γ h h' ↦ ?_, hJ⟩
  · obtain ⟨hηq, k', L, hL⟩ := hAn q (hA₂A (hs₃ hq))
    obtain rfl : k = k' := (hL₀.stem η hη₀ hηT).unique
      (hst q₀ (hs₂ hq₀) q (hs₂ (hs₃ hq)) ▸ hL.stem η hηq hηT)
    exact ⟨hηq, L, hL⟩
  · exact ((ZFSet.mem_insert_iff.mp ((cond_spec hα (hd (hs₃ hq))).2.2.1 h)).imp id fun hγ ↦
      hβ.mem γ (hρ q (hs₃ hq) q' (hs₃ hq') hne ▸ ZFSet.mem_inter.mpr ⟨h, h'⟩) hγ).symm

end TopologyByExample.Forcing.MixedTower
