/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.Shear
public import TopologyByExample.Theorems.MaltsevCompact.K.Symbol

/-!
# Composition of equatorial changes of chart

Reduce composition to direct sum by three triangular operations, each
homotopic to the identity. The remaining signed permutation comes from
a constant change of coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

open scoped unitInterval

variable {G : Type} [Group G] {X : Base G} {χ : G →* Circle}
  {E F H : Bundle X}

/-- Forget the homotopy parameter while retaining both base and equator. -/
abbrev omitTime (X : Base G) (χ : G →* Circle) :=
  ((Base.trivial G I).snd X).across (equator χ)

/-- Scale a matrix by the homotopy parameter. -/
def ramp (u : RimMap χ E F) : RimMap χ E.cyl F.cyl :=
  (u.pull (omitTime X χ)).scale (s := fun p ↦ ((p.1.1 : ℝ) : ℂ))
    (Complex.continuous_ofReal.comp continuous_fst.fst.subtypeVal) (fun _ _ ↦ rfl)

theorem ramp_zero (u : RimMap χ E F) (x : X) (z : Circle) (v : E.V) :
    (ramp u).a ((0, x), z) v = 0 := by
  change ((0 : ℝ) : ℂ) • u.a (x, z) v = 0
  rw [Complex.ofReal_zero, zero_smul]

theorem ramp_one (u : RimMap χ E F) (x : X) (z : Circle) (v : E.V) :
    (ramp u).a ((1, x), z) v = u.a (x, z) v := by
  change ((1 : ℝ) : ℂ) • u.a (x, z) v = _
  rw [Complex.ofReal_one, one_smul]

/-- Lower triangular changes do not affect the class. -/
theorem symbol_lower (u : RimMap χ E F) (a : Clutch χ (E.add F) H) :
    symbol (E := E.add F) (F := H) (χ := χ) ((Bridge.lower u).trans a) = symbol a := by
  let b : Clutch χ (E.add F).cyl H.cyl :=
    (Bridge.lower (ramp u)).trans (a.pull (omitTime X χ))
  symm
  apply symbol_homotopy b
  · rintro x z ⟨v,w⟩ -
    change a.f.a (x, z) (v, w + (ramp u).a ((0, x), z) v) = a.f.a (x, z) (v, w)
    rw [ramp_zero, add_zero]
  · rintro x z ⟨v,w⟩ -
    change a.f.a (x, z) (v, w + (ramp u).a ((1, x), z) v) =
      a.f.a (x, z) (v, w + u.a (x, z) v)
    rw [ramp_one]

/-- Upper triangular changes do not affect the class. -/
theorem symbol_upper (u : RimMap χ F E) (a : Clutch χ (E.add F) H) :
    symbol (E := E.add F) (F := H) (χ := χ) ((Bridge.upper u).trans a) = symbol a := by
  let b : Clutch χ (E.add F).cyl H.cyl :=
    (Bridge.upper (ramp u)).trans (a.pull (omitTime X χ))
  symm
  apply symbol_homotopy b
  · rintro x z ⟨v,w⟩ -
    change a.f.a (x, z) (v + (ramp u).a ((0, x), z) w, w) = a.f.a (x, z) (v, w)
    rw [ramp_zero, add_zero]
  · rintro x z ⟨v,w⟩ -
    change a.f.a (x, z) (v + (ramp u).a ((1, x), z) w, w) =
      a.f.a (x, z) (v + u.a (x, z) w, w)
    rw [ramp_one]

/-- The reduced clutch class takes composition to addition. -/
theorem symbol_trans (a : Clutch χ E F) (b : Clutch χ F H) :
    symbol (a.trans b) = symbol a + symbol b := by
  let A : Clutch χ (E.add F) (F.add H) := a.add b
  let B : Clutch χ (E.add F) (F.add H) := (Bridge.lower a.f.neg).trans A
  let C : Clutch χ (E.add F) (F.add H) := (Bridge.upper a.r).trans B
  let D : Clutch χ (E.add F) (F.add H) := (Bridge.lower a.f.neg).trans C
  let I₀ : Clutch χ F F := .ident _
  let T : Clutch χ (E.add F) (H.add F) := (a.trans b).add I₀
  have he : symbol T = symbol D := by
    apply symbol_congr (Bridge.ident _) (Bridge.rotate H F)
    rintro x z ⟨v,w⟩ h
    let u := a.f.a (x, z)
    let r := a.r.a (x, z)
    have hv : r (u v) = v := a.left (x, z) v (Bundle.left h)
    have hw : u (r w) = w := a.right (x, z) w (Bundle.right h)
    change (u (v + r (w + -u v)), b.f.a (x, z) (w + -u v + -u (v + r (w + -u v)))) =
      (w, -b.f.a (x, z) (u v))
    have hx : v + r (w + -u v) = r w := by rw [map_add, map_neg, hv]; abel
    rw [hx, hw, show w + -u v + -w = -u v from by abel, map_neg]
  have ht : symbol T = symbol (a.trans b) :=
    (symbol_add (a.trans b) I₀).trans (by rw [show symbol I₀ = 0 from symbol_ident _ _, add_zero])
  exact ht.symm.trans (he.trans ((symbol_lower a.f.neg C).trans ((symbol_upper a.r B).trans
    ((symbol_lower a.f.neg A).trans (symbol_add a b)))))

end TopologyByExample.MaltsevCompact.K
