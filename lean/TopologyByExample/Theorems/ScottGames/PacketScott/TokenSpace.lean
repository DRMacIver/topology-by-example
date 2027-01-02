/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.PacketScott.TokenConvergence

/-!
# Compact levels with an entry bound

The fixed-rank argument uses a bound for every coordinate, as in
TopologyByExample.Spaces.HeCompact.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology
open Cardinal hiding univ

namespace TopologyByExample.PacketScott

variable {R : Type} [LinearOrder R] {G : Grid R}

/-- A label with its rank above every entry of its strict profile. -/
def chosenLabel [BoundEntries G] {s : ℚ} {E : Board R} (h : Strict G s E) : X G :=
  label h h.wide.strong_bound.choose_spec.below

/-- All the labels whose rank clears the entire strict profile. This
stronger condition is stable under membership limits at fixed rank. -/
def level (G : Grid R) (s : ℚ) (F : Finset (Token R)) : Set (X G) :=
  {x | ∃ E, ∃ (he : Strict G s E) (hb : Bounded E x.rk),
    (∀ z ∈ F, z ∉ E) ∧ x = label he hb.below}

theorem compact_level (G : Grid R) [BoundEntries G] (s : ℚ) (F : Finset (Token R)) :
    IsCompact (level G s F) := by
  classical
  apply isCompact_iff_ultrafilter_le_nhds'.mpr
  intro f hf
  have he : ∀ᶠ x in (f : Filter (X G)), x ∈ level G s F := hf
  have hex (x : X G) : ∃ E, Strict G s E ∧ (∀ z ∈ F, z ∉ E) ∧
      (x ∈ level G s F → Bounded E x.rk ∧ x.E = labeled s x.rk E ∧ x.ht = s) := by
    by_cases hx : x ∈ level G s F
    · obtain ⟨E, hs, hb, h, e⟩ := hx
      exact ⟨E, hs, h, fun _ ↦ ⟨hb, congrArg X.E e, congrArg X.ht e⟩⟩
    exact ⟨∅, strict_empty _ _, fun _ _ h ↦ h.elim, fun h ↦ (hx h).elim⟩
  choose p hp hm hx using hex
  let E := limSet f p
  have hs : Strict G s E := strict_lim _ _ hp
  have hr : ∃ a, Bounded E a ∧ ∀ b, (∀ᶠ x in (f : Filter (X G)), x.rk = b) → b = a := by
    by_cases h : ∃ b, ∀ᶠ x in (f : Filter (X G)), x.rk = b
    · obtain ⟨a, ha⟩ := h
      refine ⟨a, fun z hz ↦ ?_, fun b hb ↦ ?_⟩
      · obtain ⟨x, ⟨hl, e⟩, h⟩ := ((he.and ha).and
          (show ∀ᶠ x in (f : Filter (X G)), z ∈ p x from hz)).exists
        exact ((hx _ hl).1 _ h).trans_eq e
      obtain ⟨x, h, h'⟩ := (hb.and ha).exists
      exact h.symm.trans h'
    obtain ⟨a, ha⟩ := hs.wide.strong_bound
    exact ⟨a, ha, fun b hb ↦ (h ⟨b, hb⟩).elim⟩
  obtain ⟨a, hb, ha⟩ := hr
  refine ⟨label hs hb.below, ⟨E, hs, hb, ?_, rfl⟩, ?_⟩
  · intro z hz h
    obtain ⟨x, h'⟩ := (show ∀ᶠ x in (f : Filter (X G)), z ∈ p x from h).exists
    exact hm x z hz h'
  refine converges (p := id) (f := (f : Filter (X G))) ?_ ?_
  · intro t ht
    exact he.mono fun x h ↦ lt_of_lt_of_eq (show t < s from ht) (hx x h).2.2.symm
  intro z hz
  have hm' : ∀ᶠ x in (f : Filter (X G)), z ∉ p x :=
    Ultrafilter.eventually_not.mpr fun h ↦ hz (Or.inr h)
  apply Ultrafilter.eventually_not.mpr
  intro h
  have he' : ∀ᶠ x in (f : Filter (X G)), z ∈ stamp (s, 0) x.rk := by
    filter_upwards [he, hm', h] with x hl hn hz'
    change z ∈ x.E at hz'
    rw [(hx x hl).2.1] at hz'
    exact Or.resolve_right hz' hn
  exact hz (Or.inl ⟨he'.exists.choose_spec.1, ha _ (he'.mono fun _ h ↦ h.2.symm)⟩)

instance [BoundEntries G] : LocallyCompactSpace (X G) where
  local_compact_nhds x U hu := by
    classical
    obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
    obtain ⟨s, F, hw, hs⟩ := basis ho hx
    obtain ⟨t, ⟨hst, htx⟩, ht⟩ := (Ioo_infinite hw.1).exists_notMem_finset
      (F.image fun z ↦ z.1.1)
    refine ⟨saturation (level G t F), ?_, ?_, IsCompact.saturation (compact_level G t F)⟩
    · refine mem_of_superset ((open_W G t F).mem_nhds
        (show x ∈ W G t F from ⟨htx, hw.2⟩)) ?_
      intro y hy
      exact mem_saturation_iff.mpr
        ⟨chosenLabel (y.strict hy.1),
          ⟨y.E, y.strict hy.1, (y.strict hy.1).wide.strong_bound.choose_spec, hy.2, rfl⟩,
          spec_iff.mpr fun _ h ↦ Or.inr h⟩
    intro y hy
    obtain ⟨p, ⟨E, he, hb, hm, eq⟩, hp⟩ := mem_saturation_iff.mp hy
    apply hv
    apply hs
    have hle : label he hb.below ≤ y := eq ▸ spec_iff.mp hp
    refine ⟨hst.trans_le (X.hmono hle), fun z hz h ↦ ?_⟩
    have e : z.1 = (t, 0) := (Or.resolve_right (hle h) (hm z hz)).1
    have ee : z.1.1 = t := congrArg Prod.fst e
    exact ht (ee ▸ Finset.mem_image_of_mem (fun z : Token R ↦ z.1.1) hz)

end TopologyByExample.PacketScott
