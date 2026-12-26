/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Lottery.Selection
public import TopologyByExample.Forcing.UniverseSpectrum.Spectrum.Questions

/-!
# A closed formula for each entire profile

The thirteen signs are evaluated in the same model. In particular
any matching profile is unique.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.UniverseProfile

universe u

variable (v : UniverseProfile)

/-- Pin all thirteen answers by a single closed formula. -/
def sentence : SentenceFor.{u} v.Holds :=
  ((Test.ch.signed v.ch).and <|
    (Test.power.signed v.largePower).and <|
    (Test.splitting.signed v.smallSplitting).and <|
    (Test.tower.signed v.largeTower).and <|
    (Test.bounding.signed v.largeBounding).and <|
    (Test.dominating.signed v.largeDominating).and <|
    (Test.covering.signed v.largeCovering).and <|
    (Test.uniformity.signed v.largeUniformity).and <|
    (Test.noQSet.signed v.noQSet).and <|
    (Test.borel.signed v.borel).and <|
    (Test.martin.signed v.martin).and <|
    (Test.souslin.signed v.souslinHypothesis).and <|
      Test.partition.signed v.closedPartition).congr fun _ _ => by
    constructor
    · rintro ⟨ch, p, s, t, b, d, c, n, q, l, m, o, k⟩
      exact ⟨ch, p, s, t, b, d, c, n, q, l, m, o, k⟩
    · rintro ⟨ch, p, s, t, b, d, c, n, q, l, m, o, k⟩
      exact ⟨ch, p, s, t, b, d, c, n, q, l, m, o, k⟩

theorem sentence_iff (N : Set ZFSet.{u}) [TransitiveModel N] (ρ : ℕ → ZFSet.{u}) :
    Realize N (sentence.{u} v).formula ρ ↔ v.Holds N :=
  (realize_of_isSentence (sentence.{u} v).closed ρ).trans (v.sentence.correct N)

theorem byRequests (M : CTM.{u}) : M.ByRequests (fun N => v.Holds N.carrier) :=
  v.sentence.byRequests M

theorem Holds.unique {v w : UniverseProfile} {N : Set ZFSet.{u}} [TransitiveModel N]
    (h : v.Holds N) (g : w.Holds N) : v = w := by
  have key {a b : Bool} {p : Prop} (ha : a ↔ p) (hb : b ↔ p) : a = b :=
    Bool.eq_iff_iff.mpr (ha.trans hb.symm)
  cases v
  cases w
  exact UniverseProfile.mk.injEq .. |>.mpr
    ⟨key h.ch g.ch, key h.largePower g.largePower, key h.smallSplitting g.smallSplitting,
      key h.largeTower g.largeTower, key h.largeBounding g.largeBounding,
      key h.largeDominating g.largeDominating, key h.largeCovering g.largeCovering,
      key h.largeUniformity g.largeUniformity, key h.noQSet g.noQSet, key h.borel g.borel,
      key h.martin g.martin, key h.souslinHypothesis g.souslinHypothesis,
      key h.closedPartition g.closedPartition⟩

end TopologyByExample.Forcing.UniverseProfile
