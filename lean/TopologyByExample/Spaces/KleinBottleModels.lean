/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWKleinCover
public import TopologyByExample.Spaces.KleinBottle

/-!
# The two models of the Klein bottle are homeomorphic

The library has two planar models of the Klein bottle. `TopologyByExample.KleinBottle` is the
orbit space of `KleinGroup` acting by `(m, n) • (x, y) = (x + m, (-1)^m y + n)`, and
`TopologyByExample.CWKleinBottle` is the orbit space of `CWKleinBottle.Deck` acting by
`(a, b) • (x, y) = (2a + (-1)^b x, 2b + y)`.

The linear map `(x, y) ↦ (y / 2, x / 2)` intertwines the two actions along the group
isomorphism `(a, b) ↦ (b, a)`, and so descends to a homeomorphism of the orbit spaces,
`CWKleinBottle.homeomorphKleinBottle`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample
namespace CWKleinBottle

/-- Exchange the coordinates and halve them, taking the deck action to the `KleinGroup` action. -/
def toKleinPlane (p : ℝ × ℝ) : ℝ × ℝ := (p.2 / 2, p.1 / 2)

/-- The inverse of `toKleinPlane`: exchange the coordinates and double them. -/
def ofKleinPlane (p : ℝ × ℝ) : ℝ × ℝ := (2 * p.2, 2 * p.1)

theorem continuous_toKleinPlane : Continuous toKleinPlane := by
  unfold toKleinPlane; fun_prop

theorem continuous_ofKleinPlane : Continuous ofKleinPlane := by
  unfold ofKleinPlane; fun_prop

theorem ofKleinPlane_toKleinPlane (p : ℝ × ℝ) : ofKleinPlane (toKleinPlane p) = p := by
  simp only [ofKleinPlane, toKleinPlane]
  exact Prod.ext (by ring) (by ring)

theorem toKleinPlane_ofKleinPlane (p : ℝ × ℝ) : toKleinPlane (ofKleinPlane p) = p := by
  simp only [ofKleinPlane, toKleinPlane]
  exact Prod.ext (by ring) (by ring)

theorem σ_eq_sign (n : ℤ) : σ n = KleinGroup.sign n := by
  unfold σ KleinGroup.sign
  simp only [Int.even_iff]

/-- The deck transformation `(a, b)` corresponds to the element `(b, a)` of `KleinGroup`. -/
def deckToKlein (g : Deck) : KleinGroup := ⟨g.y, g.x⟩

/-- The element `(m, n)` of `KleinGroup` corresponds to the deck transformation `(n, m)`. -/
def kleinToDeck (h : KleinGroup) : Deck := ⟨h.snd, h.fst⟩

theorem toKleinPlane_smul (g : Deck) (p : ℝ × ℝ) :
    toKleinPlane (g • p) = deckToKlein g • toKleinPlane p := by
  rw [action, KleinGroup.smul_def]
  simp only [toKleinPlane, deckToKlein, σ_eq_sign]
  exact Prod.ext (by ring) (by ring)

theorem ofKleinPlane_smul (h : KleinGroup) (p : ℝ × ℝ) :
    ofKleinPlane (h • p) = kleinToDeck h • ofKleinPlane p := by
  rw [action, KleinGroup.smul_def]
  simp only [ofKleinPlane, kleinToDeck, σ_eq_sign]
  exact Prod.ext (by ring) (by ring)

/-- The map from the deck model of the Klein bottle to `KleinBottle`. -/
def toKleinBottle : CWKleinBottle → KleinBottle :=
  Quotient.lift (fun p ↦ KleinBottle.mk (toKleinPlane p)) <| by
    rintro p p' ⟨g, rfl⟩
    exact (congrArg KleinBottle.mk (toKleinPlane_smul g p')).trans (KleinBottle.mk_smul _ _)

/-- The map from `KleinBottle` to the deck model of the Klein bottle. -/
def ofKleinBottle : KleinBottle → CWKleinBottle :=
  Quotient.lift (s := MulAction.orbitRel KleinGroup (ℝ × ℝ)) (fun p ↦ q (ofKleinPlane p)) <| by
    rintro p p' ⟨h, rfl⟩
    exact (congrArg q (ofKleinPlane_smul h p')).trans (Quotient.sound ⟨_, rfl⟩)

theorem toKleinBottle_q (p : ℝ × ℝ) : toKleinBottle (q p) = KleinBottle.mk (toKleinPlane p) :=
  rfl

theorem ofKleinBottle_mk (p : ℝ × ℝ) : ofKleinBottle (KleinBottle.mk p) = q (ofKleinPlane p) :=
  rfl

/-- The two planar models of the Klein bottle are homeomorphic. -/
def homeomorphKleinBottle : CWKleinBottle ≃ₜ KleinBottle where
  toFun := toKleinBottle
  invFun := ofKleinBottle
  left_inv z := by
    obtain ⟨p, rfl⟩ := Quotient.mk_surjective z
    exact congrArg q (ofKleinPlane_toKleinPlane p)
  right_inv z := by
    obtain ⟨p, rfl⟩ := KleinBottle.surjective_mk z
    exact congrArg KleinBottle.mk (toKleinPlane_ofKleinPlane p)
  continuous_toFun :=
    (KleinBottle.continuous_mk.comp continuous_toKleinPlane).quotient_lift _
  continuous_invFun :=
    (q_cont.comp continuous_ofKleinPlane).quotient_lift (s := MulAction.orbitRel KleinGroup _) _

end CWKleinBottle
end TopologyByExample
