/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.KanThurston.Wind

/-!
# The extension property of the winding map

Apply the transport construction to the two targets and join their
equivariant identifications across the two attaching cylinders.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.KanThurston.RisingLoop

open Equiv FinitePoset Cylinder

variable {X Y W R H J K : Type} [PartialOrder X] [PartialOrder Y] [PartialOrder R]
  [PartialOrder W] [PartialOrder H] [PartialOrder J] [Nonempty K]
  (E : RisingLoop J H K) (f : R →o X) (g : R →o Y) {u : X →o W} {v : Y →o W}

/-- If the maps from both ends admit extensions of actions, so does the
map which follows the loop between them. -/
theorem wind_extends (e : ∀ x, v (g x) = u (f x)) (hJ : Splits J)
    (hu : Extends u) (hv : Extends v) : Extends (E.wind f g u v e) := by
  intro G _ S
  let p := Band.tip f E.l E.r
  let B := S.pull (left p g)
  let C := B.pull (right f (slice R E.l))
  obtain ⟨A, hA, T, d, w, hd, hw⟩ :=
    hu.pair hv (B.pull (left f (slice R E.l))) (S.pull (right p g))
  let a := u.comp f
  let l := E.entry f g S d
  let r := E.exit f g S w
  have hl {x y : R} (h : x ≤ y) (s : A) := E.entry_step f g u S T d hd h s
  have hr {x y : R} (h : x ≤ y) (s : A) := E.exit_step f g u v e S T w hw h s
  let δ := E.discrepancy hJ C l r
  have hδ : Invariant (T.pull a) δ :=
    E.invariant_discrepancy hJ C (T.pull a) l r (@hl) (@hr)
  let M := E.twist (T.pull a) δ
  let L := T.stationary (K × G)
  have h : Flat.Agree a (slice R E.b) L M :=
    fun _ _ h ↦ (E.twist_constant _ _ hδ E.b h).symm
  let τ := Flat.glue _ _ L M h
  let σ := τ.pull (E.first f u)
  let π := τ.pull (E.wind f g u v e)
  let D (x : X) (s : A × K × G) := d x s.1 * s.2.2
  let W' (y : Y) (s : A × K × G) := w y s.1 * s.2.2
  let β := E.bridge hJ C l r
  let γ := B.fill σ D β
  refine ⟨A × K × G, inferInstance, τ, S.fill π γ W', ?_⟩
  have eqd {x y : X} (h : x ≤ y) (s : A × K × G) :
      D y (σ.step ((left f (slice R E.l)).monotone h) s) =
        B.step ((left f (slice R E.l)).monotone h) * D x s := by
    change d y (T.step (u.monotone h) s.1) * s.2.2 = _
    rw [hd h s.1, mul_assoc]
    rfl
  have eqw {x y : Y} (h : x ≤ y) (s : A × K × G) :
      W' y (π.step ((right p g).monotone h) s) =
        S.step ((right p g).monotone h) * W' x s := by
    change w y (T.step (v.monotone h) s.1) * s.2.2 = _
    rw [hw h s.1, mul_assoc]
    rfl
  have eqb := E.equivariant_bridge hJ C (T.pull a) l r hδ (@hl)
  have eql (z : R) (s : A × K × G) :
      β (slice R E.l z) (σ.across z s) = B.across z * D (f z) s := by
    have hσ : σ.across z = 1 := E.first_across f u L M h z
    rw [hσ, Perm.one_apply]
    change E.bridge hJ C l r (z, E.l) s = _
    rw [E.bridge_left]
    exact mul_assoc _ _ _
  have eqr (z : R) (s : A × K × G) :
      W' (g z) (π.across z s) = S.across z * γ (p z) s := by
    have hπ : π.across z = 1 := E.wind_across f g u v e L M h z
    rw [hπ, Perm.one_apply]
    change w (g z) s.1 * s.2.2 = S.across z * E.bridge hJ C l r (z, E.r) s
    rw [E.bridge_right]
    change _ = S.across z * ((S.across z)⁻¹ * w (g z) s.1 * s.2.2)
    rw [mul_assoc, mul_inv_cancel_left]
  intro x y hxy
  exact S.fill_fits π γ W'
    (fun _ _ h ↦ B.fill_fits σ D β (@eqd) (fun _ _ h ↦ eqb h) eql h) (@eqw) eqr hxy

end TopologyByExample.KanThurston.RisingLoop
