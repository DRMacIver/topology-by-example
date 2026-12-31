/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DowCompacta.Internal

/-!
# Transferring neighbourhood systems along initial segments

Later rows never change earlier neighbourhoods. Countable covers and finite
deletions witnessing the local conditions persist in a larger model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.DowCompacta

open TransitiveModel

/-- The diagonal belongs to the relation. No entry lies above it. -/
def Lower (d H : ZFSet.{u}) : Prop :=
  ∀ x ∈ d, ZFSet.pair x x ∈ H ∧
    ∀ t ∈ d, ZFSet.pair x t ∈ H → t = x ∨ t ∈ x

/-- Equality of the relations on an initial square. -/
def Same (b H J : ZFSet.{u}) : Prop :=
  ∀ x ∈ b, ∀ t ∈ b, ZFSet.pair x t ∈ H ↔ ZFSet.pair x t ∈ J

variable {V N : Set ZFSet.{u}} {b d H J F x t : ZFSet.{u}}

theorem Rows.base (h : Rows V d H) : Lower d H :=
  fun _ hx ↦ ⟨h.self hx, fun _ ht ↦ h.lower hx ht⟩

theorem Lower.early (h : Lower d J) (o : ZFSet.IsOrdinal b) (hx : x ∈ b)
    (hxd : x ∈ d) (htd : t ∈ d) (hxt : ZFSet.pair x t ∈ J) : t ∈ b := by
  rcases (h x hxd).2 t htd hxt with rfl | ht
  · exact hx
  exact o.isTransitive _ hx ht

theorem Same.symm (h : Same b H J) : Same b J H := fun x hx t ht ↦ (h x hx t ht).symm

theorem Same.hit (h : Same b H J) (hs : F ⊆ b) (ht : t ∈ b) :
    Hit H F t ↔ Hit J F t :=
  exists_congr fun x ↦ and_congr_right fun hx ↦ h x (hs hx) _ ht

theorem Same.trim (h : Same b H J) (o : ZFSet.IsOrdinal b) (hx : x ∈ b) (hs : F ⊆ x)
    (hu : ∀ z ∈ F, ZFSet.pair x z ∈ H) : ∀ z ∈ F, ZFSet.pair x z ∈ J :=
  fun z hz ↦ (h x hx z (o.isTransitive _ hx (hs hz))).mp (hu z hz)

theorem Same.agreement (h : Same b H J) (o : ZFSet.IsOrdinal b) (hbd : b ⊆ d)
    (hl : Lower d J) (hx : x ∈ b) {y : ZFSet.{u}} (hy : y ∈ b)
    (hs : F ⊆ x) (ha : Agreement b H x y F) : Agreement d J x y F := by
  intro t ht hxt hn
  have htb := hl.early o hx (hbd hx) ht hxt
  rw [← h _ hy _ htb, ← h _ hy _ hx]
  exact ha t htb ((h _ hx _ htb).mpr hxt)
    (fun hhit ↦ hn ((h.hit (fun _ h ↦ o.isTransitive _ hx (hs h)) htb).mp hhit))

theorem Same.cover (h : Same b H J) (o : ZFSet.IsOrdinal b) (hbd : b ⊆ d)
    (hl : Lower d J) (hR : Rows V b H) (hx : x ∈ b) :
    ∃ K ∈ V, IsCountableIn V K ∧ ∀ t ∈ d, ZFSet.pair x t ∈ J → t ∈ K := by
  obtain ⟨K, hk, hc, hu⟩ := hR.small hx
  refine ⟨K, hk, hc, fun t ht hxt ↦ ?_⟩
  have htb := hl.early o hx (hbd hx) ht hxt
  exact hu t htb ((h x hx t htb).mpr hxt)

theorem Same.rows [TransitiveModel N] (h : Same b H J) (o : ZFSet.IsOrdinal b)
    (hs : V ⊆ N) (hR : Rows V b H) : Rows N b J := by
  intro x hx
  obtain ⟨K, hk, hc, hu⟩ := hR.small hx
  refine ⟨(h x hx x hx).mp (hR.self hx), fun t ht ht' ↦
    hR.lower hx ht ((h x hx t ht).mpr ht'), ⟨K, hs hk, HasInjectionIn.mono hc hs,
    fun t ht ht' ↦ hu t ht ((h x hx t ht).mpr ht')⟩, fun y hy ↦ ?_⟩
  obtain ⟨F, hf, hfin, hsub, hm, ha⟩ := hR.agree hx hy
  refine ⟨F, hs hf, isFiniteIn_of_finite (hs hf) hfin.finite, hsub, h.trim o hx hsub hm, ?_⟩
  intro t ht hxt hn
  rw [← h y hy t ht, ← h y hy x hx]
  exact ha t ht ((h _ hx _ ht).mpr hxt)
    (fun hhit ↦ hn ((h.hit (fun _ h ↦ o.isTransitive _ hx (hsub h)) ht).mp hhit))

theorem rows_limit (hl : Lower d J)
    (ha : ∀ x ∈ d, ∀ y ∈ d, ∃ b, ZFSet.IsOrdinal b ∧ b ⊆ d ∧ x ∈ b ∧ y ∈ b ∧ Rows V b J) :
    Rows V d J := by
  intro x hx
  obtain ⟨b, ob, hb, hxb, -, hR⟩ := ha x hx x hx
  have he (a : ZFSet.{u}) : Same a J J := fun _ _ _ _ ↦ Iff.rfl
  refine ⟨(hl _ hx).1, (hl _ hx).2, (he b).cover ob hb hl hR hxb, fun y hy ↦ ?_⟩
  obtain ⟨a, oa, ha, hxa, hya, hr⟩ := ha x hx y hy
  obtain ⟨F, hf, hfin, hs, hu, hc⟩ := hr.agree hxa hya
  exact ⟨F, hf, hfin, hs, hu, (he a).agreement oa ha hl hxa hya hs hc⟩

end TopologyByExample.Forcing.DowCompacta
