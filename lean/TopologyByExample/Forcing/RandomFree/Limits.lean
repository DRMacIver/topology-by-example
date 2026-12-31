/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomFree.LimitPromises
public import TopologyByExample.Forcing.RandomFree.Dense
import TopologyByExample.Forcing.RandomSampling.Dominated

/-!
# Ultrafilter limits in the forcing of good sets

Consider an extension of the root condition carrying the limit promises.
The extra points eventually fit every promise of the original sequence
using late slots. Conversely, points in the moving petals eventually lie
above the supports of every promise of the extension. Thus almost all
terms of the sequence are compatible with the extension.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomFree

open TransitiveModel FarRelationRows Filter

variable {V : Set ZFSet.{u}} [TransitiveModel V]

local notation "W" => aleph1In V

variable {T θ q K a m n e U p : ZFSet.{u}} {𝒰 : Ultrafilter ZFSet.{u}}

/-- The moving points eventually miss the supports of the promises of any fixed extension. -/
theorem Uniform.avoids (h : Uniform V T q K a m n e) (ht : Sparse V T)
    (hf : ZFSet.IsFunc W (conditions V T θ) q) (hu : IsUniformUltrafilterIn V U)
    (he : ∀ X ∈ U, ∀ᶠ ξ in 𝒰, ξ ∈ X) (hk : K ∈ U) (hp : p ∈ conditions V T θ)
    (ha : a ⊆ fst p) :
    ∀ᶠ ξ in 𝒰, ∀ d t k, ZFSet.pair d (ZFSet.pair t k) ∈ snd p →
      Fits (fst p ∪ fst (apply q ξ)) d t k ZFSet.omega := by
  have b := (decode hp).1
  obtain ⟨γ, hγ, hb⟩ := b.support ht
  obtain ⟨δ, hδ, hh⟩ := h.high γ hγ
  have hw := aleph1In_mem (M := V)
  filter_upwards [he _ hk, eventually_above hu he hδ] with ξ hξ hδξ d t k hz
  have hc := (decode (apply_mem_codomain hf (hu.subset _ hk hξ))).1
  obtain ⟨hs, hsf⟩ := (mem_finSubsetsIn_iff hw).mp hc.points
  refine (b.fits d t k hz).extend (finite_of_mem_finSubsetsIn hw b.points) hsf
    (b.task ht.mem hz).2.2 fun x hx hn ↦ ?_
  exact hb d t k hz x (hs hx) (hh ξ hξ hδξ x hx fun hy ↦ hn (ha hy))

/-- A condition carrying the limit promises has room for late assignments on its extra points. -/
theorem Uniform.assign (h : Uniform V T q K a m n e) (ht : T ∈ V)
    (hf : ZFSet.IsFunc W (conditions V T θ) q) (hu : IsUniformUltrafilterIn V U)
    (he : ∀ X ∈ U, ∀ᶠ ξ in 𝒰, ξ ∈ X) (hk : K ∈ U)
    (hl : ∀ i ∈ n, ∀ᶠ ξ in 𝒰, ∀ z ∈ snd (apply q ξ), ZFSet.pair i z ∈ apply e ξ →
      Fits (fst p) (fst z) a m ZFSet.omega) :
    ∀ᶠ ξ in 𝒰, ∀ d t k, ZFSet.pair d (ZFSet.pair t k) ∈ snd (apply q ξ) →
      Fits (fst p ∪ fst (apply q ξ)) d t k ZFSet.omega := by
  have hall := (eventually_all_finite (finite_of_mem_omega h.length)).mpr hl
  filter_upwards [he _ hk, hall] with ξ hξ hx d t k hz
  have b := (decode (apply_mem_codomain hf (hu.subset _ hk hξ))).1
  obtain ⟨hk, hfit⟩ := (respects_iff ht b.points b.tasks).mp (h.early ξ hξ) d t k hz
  obtain ⟨i, hi, hzi⟩ := (h.numbers ξ hξ).1 _ hz
  have hlate := hx i hi _ hz hzi
  rw [fst_pair] at hlate
  exact (hfit.union hlate (h.root ξ hξ) hk).mono
    fun _ hz ↦ ZFSet.mem_union.mpr (ZFSet.mem_union.mp hz).symm

/-- The forcing of good sets has limits along arbitrary uniform ultrafilters
after passing to a suitable cofinal subsequence. -/
theorem Sparse.limits (ht : Sparse V T) (hθ : θ ∈ W) : Limits V (order ht.mem hθ) := by
  classical
  intro q hq hf J hj hs hc
  obtain ⟨K, hk, hks, hkc, a, m, n, e, h⟩ := thin ht.mem hq hf hj hs hc
  refine ⟨K, hk, hks, hkc, fun U hu hku ↦ ?_⟩
  obtain ⟨𝒰, he⟩ := hu.exists_ultrafilter
  choose! f hfd hlim using fun i hi ↦ h.limit ht.mem hq hf hu he hku (i := i) hi
  obtain ⟨F, hc, hi⟩ := h.mark ht.mem hf (hu.subset _ hku) hkc f hfd
  refine ⟨𝒰, he, _, mem_conditions.mpr hc, fun p hpr ↦ ?_⟩
  obtain ⟨hp, -, ha, hF⟩ := le_iff.mp hpr
  rw [fst_pair] at ha
  rw [snd_pair] at hF
  have b := (decode hp).1
  have hx := h.avoids ht hf hu he hku hp ha
  have hy := h.assign (p := p) ht.mem hf hu he hku fun i hin ↦
    hlim i hin (fst p) b.points (b.fits _ _ _ (hF (hi i hin)))
  filter_upwards [he _ hku, hx, hy] with ξ hξ h₁ h₂
  exact compatible hp (apply_mem_codomain hf (hu.subset _ hku hξ)) fun d t k hz ↦
    (ZFSet.mem_union.mp hz).elim (h₁ d t k) (h₂ d t k)

end TopologyByExample.Forcing.RandomFree
