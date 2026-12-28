/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.KanThurston.Passage

/-!
# Extension of actions after inserting a loop

The two orders at the ends of the passage map to one ambient order.
Extend their actions there and take the product. On the product with
the parameter order, twists around an infinite-order loop reconcile
the two extensions, independently on every component of the overlap.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.KanThurston

open Equiv FinitePoset Cylinder

variable {X Y W R H J K G A : Type} [PartialOrder X] [PartialOrder Y] [PartialOrder R]
  [PartialOrder W] [PartialOrder H] [PartialOrder J] [Group G]

theorem Flat.step_of_eq (L : Flat X G) {x y : X} (p : x ≤ y) (h : x = y) :
    L.step p = 1 := by
  subst y
  exact L.unit x

namespace RisingLoop

variable (E : RisingLoop J H K) (f : R →o X) (g : R →o Y) (u : X →o W) (v : Y →o W)
  (e : ∀ x, v (g x) = u (f x)) (L : Flat W G) (M : Flat (R × H) G)
  (h : Flat.Agree (u.comp f) (slice R E.b) L M)

theorem first_across (x : R) :
    ((Flat.glue _ _ L M h).pull (E.first f u)).across x = 1 := by
  have hp : (x, E.path E.l) = (x, E.b) := by rw [E.start]
  change (M.step hp.le)⁻¹ * L.step (le_refl (u (f x))) = 1
  rw [M.step_of_eq _ hp, L.unit, inv_one, one_mul]

theorem wind_across (x : R) :
    ((Flat.glue _ _ L M h).pull (E.wind f g u v e)).across x = 1 := by
  have hp : (x, E.path E.r) = (x, E.b) := by rw [E.finish]
  change (L.step (e x).le)⁻¹ * M.step hp.le = 1
  rw [M.step_of_eq _ hp, L.step_of_eq _ (e x), inv_one, one_mul]

variable (S : Flat (Passage f g E.l E.r) G)

/-- Restriction to the first cylinder. -/
abbrev firstLabels := S.pull (left (Band.tip f E.l E.r) g)

/-- Restriction to the product with the parameter order. -/
abbrev pathLabels := (E.firstLabels f g S).pull (right f (slice R E.l))

/-- At the first end, transport the chosen values across the first short cylinder. -/
def entry (d : X → A → G) (x : R) (s : A) := (E.firstLabels f g S).across x * d (f x) s

/-- At the second end, transport the chosen values back across the last short cylinder. -/
def exit (d : Y → A → G) (x : R) (s : A) := (S.across x)⁻¹ * d (g x) s

variable (T : Flat W (Perm A)) (d : X → A → G) (w : Y → A → G)
  (hd : Equivariant u ((E.firstLabels f g S).pull (left f (slice R E.l))) T d)
  (hw : Equivariant v (S.pull (right (Band.tip f E.l E.r) g)) T w)

include hd in
theorem entry_step {x y : R} (p : x ≤ y) (s : A) :
    E.entry f g S d y (T.step ((u.comp f).monotone p) s) =
      (E.pathLabels f g S).step ((slice R E.l).monotone p) * E.entry f g S d x s := by
  have he : d (f y) (T.step ((u.comp f).monotone p) s) =
      (E.firstLabels f g S).step ((left f (slice R E.l)).monotone (f.monotone p)) * d (f x) s :=
    hd (f.monotone p) s
  rw [entry, entry, he, ← mul_assoc, Flat.natural_across _ p, mul_assoc]
  rfl

include hw e in
theorem exit_step {x y : R} (p : x ≤ y) (s : A) :
    E.exit f g S w y (T.step ((u.comp f).monotone p) s) =
      (E.pathLabels f g S).step ((slice R E.r).monotone p) * E.exit f g S w x s := by
  have he : w (g y) ((T.pull (v.comp g)).step p s) =
      S.step ((right (Band.tip f E.l E.r) g).monotone (g.monotone p)) * w (g x) s :=
    hw (g.monotone p) s
  have hc : v.comp g = u.comp f := OrderHom.ext _ _ (funext e)
  rw [hc] at he
  change (S.across y)⁻¹ * w (g y) ((T.pull (u.comp f)).step p s) =
    S.step ((left (Band.tip f E.l E.r) g).monotone ((Band.tip f E.l E.r).monotone p)) *
      ((S.across x)⁻¹ * w (g x) s)
  rw [he, inv_mul_eq_iff_eq_mul, ← mul_assoc, S.natural_across p, mul_assoc, mul_inv_cancel_left]

end RisingLoop

end TopologyByExample.KanThurston
