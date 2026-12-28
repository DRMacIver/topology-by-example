/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Below.Basic
public import TopologyByExample.Forcing.Poset.Generic

/-!
# Generic filters for restriction below a condition

Intersecting with the cone and closing upwards are inverse operations
on generics containing the chosen condition and generics over its cone.
Both transformations keep the original labels.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ForcingPoset

open ZFSet

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {P : ForcingPoset M}
  {p q r : ZFSet.{u}} {G H : Set ZFSet.{u}}

/-- Restrict a filter to the cone. -/
def belowTrace (P : ForcingPoset M) (p : ZFSet.{u}) (G : Set ZFSet.{u}) : Set ZFSet.{u} :=
  {q | q ∈ G ∧ P.Le q p}

/-- The upward closure of a cone filter in the original forcing. -/
def belowLift (P : ForcingPoset M) (H : Set ZFSet.{u}) : Set ZFSet.{u} :=
  {q | ∃ r ∈ H, P.Le r q}

variable (hp : p ∈ P.P)

theorem belowTrace_generic (hg : IsGeneric P G) (he : p ∈ G) :
    IsGeneric (P.below hp) (P.belowTrace p G) where
  subset := fun _ h => (mem_below hp).mpr h.2
  one_mem := ⟨he, .refl hp⟩
  upward := by
    intro q r hq hr hqr
    have ht := ((below_le hp).mp hqr).1
    exact ⟨hg.upward hq.1 ht.mem_right ht, (mem_below hp).mp hr⟩
  directed := by
    intro q r hq hr
    obtain ⟨s, hs, hsq, hsr⟩ := hg.directed hq.1 hr.1
    exact ⟨s, ⟨hs, hsq.trans hq.2⟩, (below_le hp).mpr ⟨hsq, hq.2⟩,
      (below_le hp).mpr ⟨hsr, hr.2⟩⟩
  meets_dense := by
    intro D hm hd
    have hd' : P.IsDenseBelow p D := by
      intro q _ hq
      obtain ⟨r, hr, hrq⟩ := hd q ((mem_below hp).mpr hq)
      exact ⟨r, hr, ((below_le hp).mp hrq).1⟩
    obtain ⟨q, hq, hdq, hqp⟩ := hg.meets_denseBelow he hm hd'
    exact ⟨q, ⟨hq, hqp⟩, hdq⟩

theorem belowLift_mem (hh : IsGeneric (P.below hp) H) : p ∈ P.belowLift H :=
  ⟨p, hh.one_mem, .refl hp⟩

theorem belowLift_generic (hh : IsGeneric (P.below hp) H) :
    IsGeneric P (P.belowLift H) where
  subset := by
    rintro _ ⟨_, _, he⟩
    exact he.mem_right
  one_mem := ⟨p, hh.one_mem, le_one' hp⟩
  upward := by
    rintro _ _ ⟨r, hr, he⟩ _ hs
    exact ⟨r, hr, he.trans hs⟩
  directed := by
    rintro _ _ ⟨q, hq, he⟩ ⟨r, hr, hf⟩
    obtain ⟨s, hs, hsq, hsr⟩ := hh.directed hq hr
    have ht := ((below_le hp).mp hsq).1
    exact ⟨s, ⟨s, hs, .refl ht.mem_left⟩, ht.trans he, ((below_le hp).mp hsr).1.trans hf⟩
  meets_dense := by
    intro D hm hd
    have hd' : (P.below hp).IsDense (D ∩ P.coneSet p) := by
      intro q hq
      have ht := (mem_below hp).mp hq
      obtain ⟨r, hr, hrq⟩ := hd q ht.mem_left
      exact ⟨r, mem_inter.mpr ⟨hr, mem_coneSet.mpr (hrq.trans ht)⟩,
        (below_le hp).mpr ⟨hrq, ht⟩⟩
    obtain ⟨q, hq, he⟩ := hh.meets_dense _ (inter_mem hm (coneSet_mem hp)) hd'
    obtain ⟨hqD, hqp⟩ := mem_inter.mp he
    exact ⟨q, ⟨q, hq, .refl (mem_coneSet.mp hqp).mem_left⟩, hqD⟩

theorem belowTrace_lift (hh : IsGeneric (P.below hp) H) :
    P.belowTrace p (P.belowLift H) = H := by
  ext q
  constructor
  · rintro ⟨⟨r, hr, hrq⟩, hq⟩
    exact hh.upward hr ((mem_below hp).mpr hq) ((below_le hp).mpr ⟨hrq, hq⟩)
  · intro hq
    have he := (mem_below hp).mp (hh.subset hq)
    exact ⟨⟨q, hq, .refl he.mem_left⟩, he⟩

theorem belowLift_trace (hg : IsGeneric P G) (he : p ∈ G) :
    P.belowLift (P.belowTrace p G) = G := by
  ext q
  constructor
  · rintro ⟨r, hr, hrq⟩
    exact hg.upward hr.1 hrq.mem_right hrq
  · intro hq
    obtain ⟨r, hr, hrq, hrp⟩ := hg.directed hq he
    exact ⟨r, ⟨hr, hrp⟩, hrq⟩

/-- Restriction below p represents exactly the generics containing p. -/
def belowEquiv :
    {H // IsGeneric (P.below hp) H} ≃ {G // IsGeneric P G ∧ p ∈ G} where
  toFun H := ⟨_, belowLift_generic hp H.property, belowLift_mem hp H.property⟩
  invFun G := ⟨_, belowTrace_generic hp G.property.1 G.property.2⟩
  left_inv H := Subtype.ext (belowTrace_lift hp H.property)
  right_inv G := Subtype.ext (belowLift_trace G.property.1 G.property.2)

end TopologyByExample.Forcing.ForcingPoset
