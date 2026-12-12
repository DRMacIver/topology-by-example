/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWHopfCartan
public import TopologyByExample.Theorems.CWHopfCounit

/-!
# Projected operations on representative cycles

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Hopf

-- The coefficient field varies between applications, so there is no global instance.
set_option linter.concreteInstances false

variable [Coefficients]

universe u

variable {A B C : Chains.{u}}

theorem through (f : Morphism A B) (p : Retraction A) (q : Retraction B)
    {x : V A.B} (hx : A.d x = 0) :
    q.R.app (f.app x) = q.R.app (f.app (p.R.app x)) :=
  ((p.related hx).map f).eq q

theorem compose_tmap (f : Morphism B C) (g : Morphism A B) (x) :
    (tmap f f).app ((tmap g g).app x) = (tmap (f.comp g) (f.comp g)).app x := by
  induction x using lin with
  | zero => simp
  | add _ _ ha hb => simp [ha, hb]
  | smul _ _ ha => simp [ha]
  | basis z =>
    obtain ⟨i, j⟩ := z
    rw [← tens_e, tmap_tens, tmap_tens, tmap_tens]
    rfl

variable {X : Type u} [TopologicalSpace X]

/-- A projection preserves its representative cycles. -/
theorem Split.cycle (s : Split X) {x} (h : s.P x = x) : (sing X).d x = 0 :=
  h ▸ s.closed x

namespace Split

variable (s : Split X)

/-- Tensor product of the two projections. -/
abbrev PP : Morphism (tensor (sing X) (sing X)) (tensor (sing X) (sing X)) :=
  tmap s.retraction.R s.retraction.R

/-- The diagonal projected onto chosen representatives. -/
abbrev com : Morphism (sing X) (tensor (sing X) (sing X)) := s.PP.comp (δ X)

theorem first_com {x} (h : s.P x = x) :
    capR (aug (sing X).g) (s.com.app x) = x := by
  have he : Related (sing X) (capR (aug (sing X).g) ((δ X).app x)) x :=
    freeSing.homologous sing_exact ((projOne singular singular).comp diag)
      (Transform.id singular) (TopCat.of X) (s.cycle h)
  exact (fst_map s.retraction.R s.retraction.R _).trans ((he.eq s.retraction).trans h)

theorem second_com {x} (h : s.P x = x) :
    cap (aug (sing X).g) (s.com.app x) = x := by
  have he : Related (sing X) (cap (aug (sing X).g) ((δ X).app x)) x :=
    freeSing.homologous sing_exact ((projTwo singular singular).comp diag)
      (Transform.id singular) (TopCat.of X) (s.cycle h)
  exact (snd_map s.retraction.R s.retraction.R _).trans ((he.eq s.retraction).trans h)

variable [HSpace X]

/-- Product of total singular chains induced by an H-space multiplication. -/
abbrev μ (X : Type u) [TopologicalSpace X] [HSpace X] :
    Morphism (tensor (sing X) (sing X)) (sing X) :=
  (singMap HSpace.hmul).comp (χ X)

/-- Multiplication projected onto representatives. -/
abbrev mul : Morphism (tensor (sing X) (sing X)) (sing X) :=
  s.retraction.R.comp (μ X)

private theorem cartan_mul {z : V (SX X × SX X)} (hz : (tensor (sing X) (sing X)).d z = 0) :
    Related (tensor (sing X) (sing X))
      ((δ X).app ((μ X).app z))
      ((tmap (μ X) (μ X)).app ((braid (sing X) (sing X)).app
        ((tmap (δ X) (δ X)).app z))) := by
  let m : Morphism (sing (X × X)) (sing X) := singMap HSpace.hmul
  have hn (x) : (δ X).app (m.app x) = (tmap m m).app ((δ (X × X)).app x) :=
    diag.nat (TopCat.ofHom HSpace.hmul) x
  have h := (cartan X hz).map (tmap m m)
  rw [← hn, compose_tmap] at h
  exact h

/-- The coproduct respects multiplication on cycles, with the middle factors interchanged. -/
theorem compatible {x y : V (SX X)} (hx : s.P x = x) (hy : s.P y = y) :
    s.com.app (s.mul.app (tens x y)) =
      (tmap s.mul s.mul).app ((braid (sing X) (sing X)).app
        (tens (s.com.app x) (s.com.app y))) := by
  let z := tens x y
  let b := braid (sing X) (sing X)
  let r := s.retraction.tensor s.retraction
  let w := (tmap (δ X) (δ X)).app z
  let a := (tmap (μ X) (μ X)).comp b
  have hz : (tensor (sing X) (sing X)).d z = 0 := by
    dsimp only [z]
    rw [d_tens, s.cycle hx, s.cycle hy]
    simp
  have hw : (tensor (tensor (sing X) (sing X)) (tensor (sing X) (sing X))).d w = 0 := by
    dsimp only [w]
    rw [ (tmap (δ X) (δ X)).d, hz, map_zero]
  have hm : (sing X).d ((μ X).app z) = 0 := by rw [(μ X).d, hz, map_zero]
  calc
    _ = r.R.app ((δ X).app ((μ X).app z)) := (through (δ X) s.retraction r hm).symm
    _ = r.R.app (a.app w) := (cartan_mul hz).eq r
    _ = r.R.app (a.app ((r.tensor r).R.app w)) := through a (r.tensor r) r hw
    _ = _ := by
      change (tmap s.retraction.R s.retraction.R).app
        ((tmap (μ X) (μ X)).app (b.app ((tmap s.PP s.PP).app
          ((tmap (δ X) (δ X)).app (tens x y))))) = _
      rw [compose_tmap, tmap_tens, tmap_tens]
      rfl

end Split

end TopologyByExample.CWComplexes.Hopf
