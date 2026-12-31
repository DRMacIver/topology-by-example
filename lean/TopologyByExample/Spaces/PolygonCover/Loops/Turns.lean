/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PolygonCover.Loops.Deck
public import TopologyByExample.Spaces.PolygonCover.Edges.Action
public import TopologyByExample.Spaces.PolygonCover.Loops.Angles

/-!
# Integral lifts from equivariant maps to a circle

Lift a based loop to the cubical space, then lift its image on the circle
to a real argument. The two endpoint uniqueness statements show that
concatenation gives the crossed homomorphism law.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PolygonCover

/-- The point on the real line reached after these two lifts. -/
def Arrives (m : C(Full, Circle)) (b : ℝ) (g : Loops base) (r : ℝ) : Prop :=
  ∃ a : Full, ∃ p : Arc origin a, Sent project p (path g) ∧
    ∃ q : Arc b r, Sent Circle.exp q (p.map m)

variable {m : C(Full, Circle)} {b r t : ℝ} {g h : Loops base}

theorem Arrives.unique (u : Arrives m b g r) (v : Arrives m b g t) : r = t := by
  obtain ⟨a, p, hp, q, hq⟩ := u
  obtain ⟨a', p', hp', q', hq'⟩ := v
  obtain rfl := hp.endpoint hp' covering.isCoveringMap
  obtain rfl := hp.injective hp' covering.isCoveringMap
  exact hq.endpoint hq' Circle.isCoveringMap_exp

theorem Arrives.combine {s : F} {n : ℤ}
    (e : m.comp (shift (deck g)) = (reflect s n).comp m)
    (u : Arrives m b g (turn s n b)) (v : Arrives m b h t) :
    Arrives m b (g * h) (turn s n t) := by
  obtain ⟨a, p, hp, q, hq⟩ := u
  obtain ⟨a', p', hp', q', hq'⟩ := v
  obtain rfl := endpoint g hp
  let k := shift (deck g)
  have hk : Sent project (p'.map k) (path h) := hp'.pre k (project_shift _)
  refine ⟨_, p.trans (p'.map k), hp.trans hk, q.trans (q'.map (turn s n)), ?_⟩
  erw [map_trans]
  refine hq.trans ?_
  have he : Sent Circle.exp (q'.map (turn s n)) (p'.map (m.comp (shift (deck g)))) := by
    rw [e, Path.Homotopic.Quotient.map_comp]
    exact hq'.diagram _ _ (exp_turn s n)
  rw [Path.Homotopic.Quotient.map_comp] at he
  exact he

theorem arrives_turn (hb : Circle.exp b = m origin) (g : Loops base) {s y : F}
    (e : m.comp (shift (deck g)) = (reflect s y).comp m) :
    ∃ n : ℤ, (n : F) = y ∧ Arrives m b g (turn s n b) := by
  obtain ⟨p, hp⟩ := lift_loop g
  obtain ⟨r, q, hq⟩ := Sent.lift Circle.isCoveringMap_exp (p.map m) b hb
  have hr : Circle.exp r = reflect s y (Circle.exp b) := by
    rw [hb]
    exact hq.choose_spec.choose.trans (DFunLike.congr_fun e origin)
  obtain ⟨n, hn, rfl⟩ := turn_exists hr
  exact ⟨n, hn, _, p, hp, q, hq⟩

/-- Lift two sign characters by measuring the real change of argument. -/
theorem lifts_of_circle {s y : Loops base → F} (hs : Character s)
    (e : ∀ g, m.comp (shift (deck g)) = (reflect (s g) (y g)).comp m) : Lifts s y := by
  obtain ⟨b, hb⟩ := Circle.exp_surjective (m origin)
  choose n hn h using fun g ↦ arrives_turn hb g (e g)
  have hm (g k : Loops base) : n (g * k) = n g + sign (s g) * n k := by
    have eg : m.comp (shift (deck g)) = (reflect (s g) (n g)).comp m := by rw [hn, e]
    have h' := (h g).combine eg (h k)
    rw [turn_comp, ← hs g k] at h'
    exact turn_injective _ _ ((h _).unique h')
  exact ⟨⟨n, hm⟩, funext hn⟩

end TopologyByExample.PolygonCover
