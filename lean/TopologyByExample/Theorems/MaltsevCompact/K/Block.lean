/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.Polynomial
public import TopologyByExample.Theorems.MaltsevCompact.K.Bott

/-!
# A coordinate block with constant changes of chart

A block consists of a coordinate transition on one summand and the
identity on the other, in arbitrary fixed trivializations. Clearing n
negative powers associates to it an operator on sequences reading only
the n-th and (n+1)-st entries.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

variable {G : Type} [Group G] {X : Base G} {E F : Bundle X} {χ : G →* Circle}

/-- A coordinate block with a constant complementary block. -/
structure Block (χ : G →* Circle) (E F : Bundle X) where
  /-- The summand with coordinate transition. -/
  H : Bundle X
  /-- The constant summand. -/
  J : Bundle X
  /-- Change to the split source. -/
  l : Bridge E (H.add J)
  /-- Change from the split target. -/
  r : Bridge ((H.twist χ).add J) F

namespace Block

variable (B : Block χ E F)

/-- The transition determined by a block. -/
def clutch : Clutch χ E F :=
  ((B.l.pull (X.fst _)).trans ((coordinate χ B.H).add (Bridge.ident (B.J.over _)))).trans
    (B.r.pull (X.fst _))

theorem clutch_apply (x : X) (z : Circle) (v : E.V) :
    B.clutch.f.a (x,z) v = B.r.f.a x ((z : ℂ) • (B.l.f.a x v).1, (B.l.f.a x v).2) := rfl

/-- Linear operation obtained by multiplying the transition by z^n. -/
def padded (n : ℕ) : Poly χ E (F.twist (χ ^ n)) where
  a x := {
    toFun := fun u ↦ B.r.f.a x ((B.l.f.a x (u (n+1))).1, (B.l.f.a x (u n)).2)
    map_add' := by
      intro u v
      simp only [Pi.add_apply, map_add]
      rw [← map_add (B.r.f.a x)]
      rfl
    map_smul' := by
      intro c u
      simp only [Pi.smul_apply, map_smul, RingHom.id_apply]
      rw [← map_smul (B.r.f.a x)]
      rfl }
  cont := (B.r.f.cont.comp continuous_fst).clm_apply
    ((((B.l.f.cont.comp continuous_fst).clm_apply
      ((continuous_apply (n+1)).comp continuous_snd)).fst).prodMk
      (((B.l.f.cont.comp continuous_fst).clm_apply
        ((continuous_apply n).comp continuous_snd)).snd))
  maps x u h := B.r.f.maps x _
    (Prod.ext (Bundle.left (B.l.f.maps x _ (h (n+1)))) (Bundle.right (B.l.f.maps x _ (h n))))
  equiv := by
    intro g x u h
    let w := ((B.l.f.a x (u (n+1))).1, (B.l.f.a x (u n)).2)
    have hw : ((B.H.twist χ).add B.J).p x w = w :=
      Prod.ext (Bundle.left (B.l.f.maps x _ (h (n+1)))) (Bundle.right (B.l.f.maps x _ (h n)))
    change B.r.f.a (X.act g x)
      ((B.l.f.a (X.act g x) ((χ g : ℂ) ^ (n+1) • E.V.act g (u (n+1)))).1,
        (B.l.f.a (X.act g x) ((χ g : ℂ) ^ n • E.V.act g (u n))).2) =
      ((χ ^ n) g : ℂ) • F.V.act g (B.r.f.a x w)
    rw [map_smul, map_smul, B.l.f.equiv g x _ (h (n+1)), B.l.f.equiv g x _ (h n),
      MonoidHom.pow_apply, Circle.coe_pow, ← B.r.f.equiv g x w hw, ← map_smul (B.r.f.a _),
      pow_succ, mul_smul]
    rfl

theorem padded_apply (n : ℕ) (x : X) (u : ℕ → E.V) :
    (B.padded n).a x u =
      B.r.f.a x ((B.l.f.a x (u (n+1))).1, (B.l.f.a x (u n)).2) := rfl

theorem degree (n : ℕ) : (B.padded n).Degree (n + 1) := by
  intro x u v h
  rw [padded_apply, padded_apply, h (n+1) le_rfl, h n n.le_succ]

theorem eval (n : ℕ) (x : X) (z : Circle) (v : E.V) :
    (B.padded n).eval x z v = (z : ℂ) ^ n • B.clutch.f.a (x,z) v := by
  rw [Poly.eval_apply, B.padded_apply, Poly.geom_apply, Poly.geom_apply,
    map_smul, map_smul, clutch_apply, ← map_smul (B.r.f.a _), pow_succ, mul_smul]
  rfl

end Block

end TopologyByExample.MaltsevCompact.K
