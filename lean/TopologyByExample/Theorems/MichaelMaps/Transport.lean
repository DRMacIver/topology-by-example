/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MichaelMaps.Extend

/-!
# Transferring a failure of compact-covering to a larger base

Embed the old base in a metric space. Keep the old vertical sections,
carried by a continuous injection into the new height space, above the
image and put full sections everywhere else.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.MichaelMaps

variable {A B X Y : Type}

/-- Transport the graph along two maps, leaving every new fiber unrestricted. -/
def enlarge (e : A → X) (d : B → Y) (R : Set (A × B)) : Set (X × Y) :=
  {p | ∀ a, e a = p.1 → ∃ b, (a, b) ∈ R ∧ d b = p.2}

variable {e : A → X} {d : B → Y} {R : Set (A × B)}

theorem unrestricted {x : X} (hx : x ∉ range e) (y : Y) :
    (x, y) ∈ enlarge e d R :=
  fun a ha ↦ (hx ⟨a, ha⟩).elim

theorem old_fiber (he : Injective e) (d : B → Y) (R : Set (A × B)) (a : A) :
    fiber (enlarge e d R) (e a) = d '' fiber R a := by
  ext y
  constructor
  · exact fun h ↦ h a rfl
  · rintro ⟨b, hb, rfl⟩ c hc
    exact ⟨b, he hc ▸ hb, rfl⟩

variable [TopologicalSpace A] [TopologicalSpace B] [TopologicalSpace Y]

omit [TopologicalSpace A] in
theorem enlarged_compact [CompactSpace Y] (he : Injective e) (hd : Continuous d)
    (h : ∀ a, IsCompact (fiber R a)) (x : X) : IsCompact (fiber (enlarge e d R) x) := by
  by_cases hx : x ∈ range e
  · obtain ⟨a, rfl⟩ := hx
    rw [old_fiber he]
    exact (h a).image hd
  · have hu : fiber (enlarge e d R) x = univ :=
      eq_univ_of_forall fun y ↦ unrestricted hx y
    rw [hu]
    exact isCompact_univ

section

variable [TopologicalSpace X]

theorem Lifts.push {K : Set A} (h : Lifts R K) (he : Continuous e) (hi : Injective e)
    (hd : Continuous d) : Lifts (enlarge e d R) (e '' K) := by
  obtain ⟨L, hl, hs, rfl⟩ := h
  let v (p : A × B) := (e p.1, d p.2)
  have hv : Continuous v := (he.comp continuous_fst).prodMk (hd.comp continuous_snd)
  refine ⟨v '' L, hl.image hv, ?_, ?_⟩
  · rintro _ ⟨p, hp, rfl⟩ a ha
    have : a = p.1 := hi ha
    exact ⟨p.2, this.symm ▸ hs hp, rfl⟩
  · rw [image_image, image_image]

/-- A global lift of the enlarged relation would restrict to one of the old relation. -/
theorem Lifts.pull [CompactSpace A] [CompactSpace B] [T2Space X] [T2Space Y]
    (h : Lifts (enlarge e d R) univ) (he : Continuous e) (hd : Continuous d)
    (hi : Injective d) : Lifts R univ := by
  obtain ⟨L, hl, hs, hc⟩ := h
  let v (p : A × B) := (e p.1, d p.2)
  have hv : Continuous v := (he.comp continuous_fst).prodMk (hd.comp continuous_snd)
  refine ⟨v ⁻¹' L, (hl.isClosed.preimage hv).isCompact, ?_, eq_univ_of_forall ?_⟩
  · intro p hp
    obtain ⟨b, hb, he⟩ := hs hp p.1 rfl
    rw [hi he] at hb
    exact hb
  · intro a
    obtain ⟨⟨u, t⟩, hu, h⟩ := hc.symm.subset (mem_univ (e a))
    change u = e a at h
    subst u
    obtain ⟨b, _, rfl⟩ := hs hu a rfl
    exact ⟨(a, b), hu, rfl⟩

end

/-- Countable compact lifts pass to the enlarged relation by the nearest point extension. -/
theorem CountableLifts.enlarge [CompactSpace A] [MetricSpace X] [Nonempty Y]
    (h : CountableLifts R) (he : Continuous e) (hi : Injective e) (hd : Continuous d) :
    CountableLifts (MichaelMaps.enlarge e d R) := by
  intro K hk hc
  have hk' : IsCompact (e ⁻¹' K) := (hk.isClosed.preimage he).isCompact
  have hg := (h _ hk' (hc.preimage hi)).push he hi hd
  rw [image_preimage_eq_inter_range] at hg
  exact hg.extend hk fun _ hx y ↦ unrestricted hx y

end TopologyByExample.MichaelMaps
