/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.Restriction

/-!
# Reduced clutching classes and their functoriality

Subtract the constant bundle at the outer pole. The resulting reduced
class is unchanged by reparametrizing either chart and by homotoping
through clutch maps. Both assertions follow from the chart description.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

open scoped unitInterval

variable {G : Type} [Group G] {X Y : Base G} {χ : G →* Circle}
  {E F H J : Bundle X} {a : Clutch χ E F}

/-- Subtracting the bundle at infinity gives a class with zero restriction there. -/
def symbol (a : Clutch χ E F) : K₀ (X.prod (sphere χ)) :=
  clutch a - k (F.over (sphere χ))

theorem symbol_add (a : Clutch χ E F) (b : Clutch χ H J) :
    symbol (E := E.add H) (F := F.add J) (χ := χ) (a.add b) = symbol a + symbol b := by
  unfold symbol
  rw [clutch_add, show k ((F.add J).over (sphere χ)) = _ from
    k_add (F.over (sphere χ)) (J.over (sphere χ))]
  abel

theorem symbol_ident (χ : G →* Circle) (E : Bundle X) :
    symbol (E := E) (F := E) (χ := χ) (.ident _) = 0 := by
  rw [symbol, clutch_ident, sub_self]

theorem symbol_pull (a : Clutch χ E F) (f : Base.Map Y X) :
    pull (f.across (sphere χ)) (symbol a) =
      symbol (E := E.pull f) (F := F.pull f) (χ := χ) (a.pull (f.across (equator χ))) := by
  rw [symbol, map_sub, pull_clutch, pull_k]
  rfl

theorem symbol_south (a : Clutch χ E F) :
    pull (south X χ) (symbol a) = k E - k F := by
  rw [symbol, map_sub, south_clutch, pull_k]
  rfl

theorem symbol_north (a : Clutch χ E F) : pull (north X χ) (symbol a) = 0 := by
  rw [symbol, map_sub, north_clutch, pull_k]
  exact sub_self _

/-- Changing both chart coordinates by base isomorphisms preserves the class. -/
theorem clutch_congr {b : Clutch χ H J} (l : Bridge E H) (r : Bridge F J)
    (h : ∀ x z v, E.p x v = v →
      b.f.a (x, z) (l.f.a x v) = r.f.a x (a.f.a (x, z) v)) : clutch a = clutch b := by
  obtain ⟨P, ⟨d⟩⟩ := realize b
  have d' : Nonempty (Display a P) := by
    refine ⟨⟨(l.pull (X.fst _)).trans d.lo, (r.pull (X.fst _)).trans d.hi, fun x z v hv ↦ ?_⟩⟩
    exact (d.seam x z _ (l.f.maps x v hv)).trans (congrArg (d.hi.f.a _) (h x z v hv))
  exact d'.some.eq.symm.trans d.eq

theorem symbol_congr {b : Clutch χ H J} (l : Bridge E H) (r : Bridge F J)
    (h : ∀ x z v, E.p x v = v →
      b.f.a (x, z) (l.f.a x v) = r.f.a x (a.f.a (x, z) v)) : symbol a = symbol b :=
  congrArg₂ (· - ·) (clutch_congr l r h) (r.iso.pull (X.fst _)).eq

theorem symbol_eq {b : Clutch χ E F}
    (h : ∀ x z v, E.p x v = v → a.f.a (x, z) v = b.f.a (x, z) v) : symbol a = symbol b :=
  congrArg (· - k (F.over (sphere χ))) (clutch_eq h)

theorem symbol_const (l : Bridge E F)
    (h : ∀ x z v, E.p x v = v → a.f.a (x, z) v = l.f.a x v) : symbol a = 0 :=
  (symbol_congr (a := a) (b := (Bridge.ident _ : Clutch χ F F)) l (.ident F)
    fun x z v hv ↦ (h x z v hv).symm).trans (symbol_ident _ _)

/-- The constant family of a bundle over the cylinder of the base. -/
abbrev Bundle.cyl (E : Bundle X) := E.pull ((Base.trivial G I).snd X)

/-- A continuous family of equatorial changes of chart gives one K class. -/
theorem symbol_homotopy {b : Clutch χ E F} (A : Clutch χ E.cyl F.cyl)
    (ha : ∀ x z v, E.p x v = v → A.f.a ((0, x), z) v = a.f.a (x, z) v)
    (hb : ∀ x z v, E.p x v = v → A.f.a ((1, x), z) v = b.f.a (x, z) v) :
    symbol a = symbol b := by
  let P := (realize A).choose
  let f : I → Base.Map (X.prod (sphere χ)) (X.cylinder.prod (sphere χ)) :=
    fun t ↦ (X.atTime t).across _
  have hf : Continuous (fun p : I × X.prod (sphere χ) ↦ f p.1 p.2) :=
    (continuous_fst.prodMk continuous_snd.fst).prodMk continuous_snd.snd
  have e : pull (f 0) (clutch A) = pull (f 1) (clutch A) := by
    unfold clutch
    rw [pull_k, pull_k]
    exact (P.family_iso f hf 0 1).eq
  have he : clutch a = clutch b :=
    (clutch_eq (a := (A.pull ((X.atTime 0).across _))) (b := a) ha).symm.trans
      ((pull_clutch A (X.atTime 0)).symm.trans (e.trans
        ((pull_clutch A (X.atTime 1)).trans
          (clutch_eq (a := (A.pull ((X.atTime 1).across _))) (b := b) hb))))
  exact congrArg (· - k (F.over (sphere χ))) he

end TopologyByExample.MaltsevCompact.K
