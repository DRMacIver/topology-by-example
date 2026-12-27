/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.Query
public import Mathlib.SetTheory.Ordinal.Basic

/-!
# Order collapse of a subset of a well-order

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

variable {T : Type} [LinearOrder T] {s t : Set T} {g : T → T}

/-- An isomorphism onto a lower set, represented by a function on the
ambient order. Its values outside s are immaterial. -/
structure Compression (g : T → T) (s t : Set T) : Prop where
  strict : StrictMonoOn g s
  maps : MapsTo g s t
  surj : SurjOn g s t
  lower : IsLowerSet t

namespace Compression

theorem inj (h : Compression g s t) : InjOn g s := h.strict.injOn

theorem below (h : Compression g s t) {x : T} (hx : x ∈ s) :
    Compression g (s ∩ Iio x) (Iio (g x)) := by
  refine ⟨fun _ hx _ hy hlt ↦ h.strict hx.1 hy.1 hlt,
    fun _ hy ↦ h.strict hy.1 hx hy.2, ?_, IsLowerSet.Iio _⟩
  intro y hy
  obtain ⟨z, hz, rfl⟩ := h.surj (h.lower (le_of_lt hy) (h.maps hx))
  exact ⟨z, ⟨hz, (h.strict.lt_iff_lt hz hx).mp hy⟩, rfl⟩

variable [WellFoundedLT T]

theorem le (h : Compression g s t) {x : T} (hx : x ∈ s) : g x ≤ x := by
  induction x using (wellFounded_lt (α := T)).induction with
  | h x ih =>
    by_contra! hb
    obtain ⟨y, ⟨hy, hyx⟩, he⟩ := (h.below hx).surj hb
    exact (show y < x from hyx).not_ge (he ▸ ih y hyx hy)

theorem fixed (h : Compression g s t) {x : T} (hx : x ∈ s) (hs : Iio x ⊆ s) :
    g x = x := by
  induction x using (wellFounded_lt (α := T)).induction with
  | h x ih =>
    by_contra hn
    have hl := lt_of_le_of_ne (h.le hx) hn
    have he := ih (g x) hl (hs hl) ((Iio_subset_Iio hl.le).trans hs)
    exact (h.strict (hs hl) hx hl).ne he

theorem exists_below {b : T} (hs : s ⊆ Iio b) :
    ∃ d ≤ b, ∃ g : T → T, Compression g s (Iio d) := by
  classical
  let e : (· < · : s → s → Prop) ↪r (· < · : T → T → Prop) :=
    RelEmbedding.ofMonotone Subtype.val (fun _ _ h ↦ h)
  let c := e.collapse
  let g (x) := if h : x ∈ s then c ⟨x, h⟩ else x
  have he {x} (hx : x ∈ s) : g x = c ⟨x, hx⟩ := dite_eq_left hx
  have hc : Compression g s (range c) := by
    refine ⟨fun x hx y hy h ↦ ?_, fun x hx ↦ ⟨⟨x, hx⟩, (he hx).symm⟩, ?_, c.isLowerSet_range⟩
    · rw [he hx, he hy]
      exact c.map_rel_iff.mpr h
    · rintro _ ⟨x, rfl⟩
      exact ⟨x.val, x.property, he x.property⟩
  have hb : b ∈ (range c)ᶜ := by
    intro h
    obtain ⟨x, hx, e⟩ := hc.surj h
    exact (hc.le hx).not_gt ((show x < b from hs hx).trans_eq e.symm)
  let d := wellFounded_lt.min (range c)ᶜ ⟨_, hb⟩
  have hd : d ∉ range c := wellFounded_lt.min_mem (range c)ᶜ ⟨_, hb⟩
  have hm (x) (hx : x ∉ range c) : d ≤ x :=
    le_of_not_gt (wellFounded_lt.not_lt_min (range c)ᶜ hx)
  have eq : range c = Iio d := Set.ext fun x ↦
    ⟨fun hx ↦ lt_of_not_ge fun h ↦ hd (hc.lower h hx),
      fun hx ↦ Classical.byContradiction fun hn ↦ (hm x hn).not_gt hx⟩
  exact ⟨d, hm b hb, g, eq ▸ hc⟩

end Compression

end TopologyByExample.Approachability
