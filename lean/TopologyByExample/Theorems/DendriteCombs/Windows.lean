/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteCombs.Layout
public import TopologyByExample.Theorems.DendriteCombs.Insertion

/-!
# Joining layouts in vacant intervals

A layout can be inserted before an existing site if all earlier
sites and their side projections lie below it, and the inserted sites
and their side projections lie strictly below the designated site.
Such insertions at distinct sites are automatically compatible.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.DendriteTheory TopologyByExample.DendriteC2

open TopologyByExample.MonotoneDendrites

namespace TopologyByExample.DendriteCombs

namespace Layout

variable {I J L : Type} [LinearOrder I] [LinearOrder J] [LinearOrder L]
  {T : I → Tooth} {U : J → Tooth} {V : L → Tooth}
  {X : Type} [TopologicalSpace X] {r z : X}
  {P : Layout r z T} {Q : Layout r z U} {H : Layout r z V}

/-- The first site and all projections belonging to it precede the second. -/
def Before (P : Layout r z T) (Q : Layout r z U) (i : I) (j : J) : Prop :=
  Strict r (P.site i) (Q.site j) ∧ ∀ x, ¬ Under r (Q.site j) (P.point i x)

/-- The inserted layout Q occupies a vacant interval just before i. -/
structure Window (P : Layout r z T) (i : I) (Q : Layout r z U) : Prop where
  /-- All preceding sites are clear. -/
  lower : ∀ j, j < i → ∀ l, Before P Q j l
  /-- The designated site comes after all new sites. -/
  upper : ∀ l, Before Q P l i

/-- Internal comparison of sites. -/
theorem before (P : Layout r z T) {i j : I} (h : i < j) : Before P P i j :=
  ⟨P.rises h, P.upper _ _ h⟩

variable [DendriteC2.Tree X]

/-- The site comparison passes through other layouts. -/
theorem Before.trans {i : I} {j : J} {l : L} (h : Before P Q i j) (g : Before Q H j l) :
    Before P H i l :=
  ⟨h.1.trans g.1, fun x hx ↦ h.2 x (g.1.le.trans hx)⟩

/-- If the old layout attaches its points at the indicated sites,
a bound on the inserted layout suffices for compatibility. -/
theorem window_of_inside {a b : X} {i : I} (hg : Q.Inside a b)
    (hw : ∀ i x, Wing r (P.site i) z (P.point i x))
    (ha : ∀ j, j < i → Under r (P.site j) a) (hb : Under r b (P.site i)) :
    Window P i Q := by
  constructor
  · intro j hij l
    have h := (ha j hij).trans_lt (hg l).1
    refine ⟨h, fun x hx ↦ h.not_ge ?_⟩
    have hm := under_median.mpr ⟨Q.path l, hx⟩
    rwa [(hw j x).median_eq (P.path j)] at hm
  exact fun l ↦ ⟨(hg l).2.1.trans_le hb, fun x hx ↦ (hg l).2.2 x (hb.trans hx)⟩

open Extended

variable {K : Type} [LinearOrder K] {F : K → L → Tooth}

/-- Simultaneously insert layouts in their designated vacant intervals. -/
theorem insert (P : Layout r z T) (u : K ↪o I) (Q : ∀ k, Layout r z (F k))
    (h : ∀ k, Window P (u k) (Q k)) : Nonempty (Layout r z (teeth u T F)) := by
  let s : Extended u L → X
    | .old i => P.site i
    | .slot k l => (Q k).site l
  let p : ∀ i, teeth u T F i → X
    | .old i => P.point i
    | .slot k l => (Q k).point l
  have ht : ∀ i j, i < j → Strict r (s i) (s j) ∧ ∀ x, ¬ Under r (s j) (p i x) := by
    rintro (i | ⟨k, x⟩) (j | ⟨m, y⟩) he
    · exact P.before (old_lt_old.mp he)
    · exact (h m).lower _ (old_lt_slot.mp he) _
    · rcases (slot_lt_old.mp he).eq_or_lt with h' | h'
      · subst j
        exact (h k).upper x
      exact ((h k).upper x).trans (P.before h')
    rcases slot_lt_slot.mp he with hkm | ⟨rfl, hxy⟩
    · exact ((h k).upper x).trans ((h m).lower _ (u.strictMono hkm) _)
    exact (Q k).before hxy
  refine ⟨⟨s, fun i j he ↦ (ht i j he).1, ?_, p, ?_, ?_, ?_,
    fun i j he ↦ (ht i j he).2⟩⟩
  · rintro (i | ⟨k, x⟩)
    · exact P.path i
    exact (Q k).path x
  · rintro (i | ⟨k, x⟩)
    · exact P.placed i
    exact (Q k).placed x
  · rintro (i | ⟨k, x⟩)
    · exact P.outside i
    exact (Q k).outside x
  rintro (i | ⟨k, x⟩)
  · exact P.lower i
  exact (Q k).lower x

end Layout

end TopologyByExample.DendriteCombs
