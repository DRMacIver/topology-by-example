/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Universe.Realised
import all TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Forcing.Universe.QSet
import TopologyByExample.Forcing.Universe.Rows

/-!
# The sixteen cells of universes with a large continuum and a small tower number

Seven of the thirteen properties of a universe describe the splitting, bounding and dominating
numbers, the two numbers of the meagre ideal, Borel's conjecture and the partitions of Cantor space
into closed sets. When the continuum hypothesis fails and `𝔱 = ℵ₁` they take sixteen combinations
of values, the cells. A cell is a `Pattern`. This file names the sixteen cells and assembles a
profile of all thirteen properties from a cell, the size of `2^ℵ₁` and Souslin's hypothesis.

* `Pattern.cells` is the list of the sixteen cells.
* `Pattern.ordinary` and `Pattern.coding` are the profiles of a cell without and with an
  uncountable `Q`-set.
* `Pattern.Fits.ordinary` and `Pattern.Fits.coding` verify these profiles in a model.

This file was written by Codex (OpenAI's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.UniverseProfile

/-- The seven entries that a change of power or of Souslin's hypothesis can preserve. -/
structure Pattern where
  /-- Small splitting number. -/
  splitting : Bool
  /-- Large bounding number. -/
  bounding : Bool
  /-- Large dominating number. -/
  dominating : Bool
  /-- Large covering number of the meagre ideal. -/
  covering : Bool
  /-- Large uniformity of the meagre ideal. -/
  uniformity : Bool
  /-- Borel's conjecture. -/
  borel : Bool
  /-- Partition into `ℵ₁` closed sets. -/
  partition : Bool

namespace Pattern

/-- `𝔟 > ℵ₁` determines `𝔡`, `non(ℳ)` and the partition entry. -/
def largeB (s c B : Bool) : Pattern := ⟨s, true, true, c, true, B, false⟩

/-- `𝔟 = ℵ₁ < 𝔡` determines the Borel and partition entries. -/
def splitBD (s c n : Bool) : Pattern := ⟨s, false, true, c, n, false, false⟩

/-- `𝔡 = ℵ₁` determines `𝔟`, `𝔰`, `cov(ℳ)` and the Borel entry. -/
def smallD (n P : Bool) : Pattern := ⟨true, false, false, false, n, false, P⟩

/-- `𝔰, 𝔟, 𝔡, cov(ℳ), non(ℳ) > ℵ₁`. -/
def allLarge : Pattern := largeB false true false

/-- `𝔰, 𝔟, 𝔡, non(ℳ) > ℵ₁ = cov(ℳ)`, and Borel's conjecture holds, as with Mathias reals. -/
def mathias : Pattern := largeB false false true

/-- `𝔰, 𝔟, 𝔡, non(ℳ) > ℵ₁ = cov(ℳ)`, and Borel's conjecture fails. -/
def mathiasNotBorel : Pattern := largeB false false false

/-- `𝔰, 𝔡, cov(ℳ), non(ℳ) > ℵ₁ = 𝔟`, as with Mathias reals for Canjar ultrafilters. -/
def canjar : Pattern := splitBD false true true

/-- `𝔰, 𝔡, non(ℳ) > ℵ₁ = 𝔟 = cov(ℳ)`, as with Miller reals for big families of finite sets. -/
def filterMiller : Pattern := splitBD false false true

/-- `𝔟, 𝔡, cov(ℳ), non(ℳ) > ℵ₁ = 𝔰`, as with Hechler reals. -/
def hechler : Pattern := largeB true true false

/-- `𝔟, 𝔡, non(ℳ) > ℵ₁ = 𝔰 = cov(ℳ)`, and Borel's conjecture fails, as with random reals over
Hechler reals. -/
def hechlerRandom : Pattern := largeB true false false

/-- `𝔟, 𝔡, non(ℳ) > ℵ₁ = 𝔰 = cov(ℳ)`, and Borel's conjecture holds, as with Laver reals. -/
def laver : Pattern := largeB true false true

/-- `𝔡, cov(ℳ), non(ℳ) > ℵ₁ = 𝔰 = 𝔟`, as with random reals added with finite supports. -/
def iteratedRandom : Pattern := splitBD true true true

/-- `𝔡, cov(ℳ) > ℵ₁ = 𝔰 = 𝔟 = non(ℳ)`, as with Cohen reals. -/
def cohen : Pattern := splitBD true true false

/-- `𝔡, non(ℳ) > ℵ₁ = 𝔰 = 𝔟 = cov(ℳ)`, as with random reals over Cohen reals. -/
def cohenRandom : Pattern := splitBD true false true

/-- `𝔡 > ℵ₁ = 𝔰 = 𝔟 = cov(ℳ) = non(ℳ)`, as with Miller reals. -/
def miller : Pattern := splitBD true false false

/-- `non(ℳ) > ℵ₁ = 𝔰 = 𝔡 = cov(ℳ)`, and Cantor space has no partition into `ℵ₁` closed sets. -/
def randomNoPartition : Pattern := smallD true false

/-- `non(ℳ) > ℵ₁ = 𝔰 = 𝔡 = cov(ℳ)`, and Cantor space has a partition into `ℵ₁` closed sets, as with
random reals. -/
def random : Pattern := smallD true true

/-- `𝔰 = 𝔡 = cov(ℳ) = non(ℳ) = ℵ₁`, and Cantor space has no partition into `ℵ₁` closed sets. -/
def sacksNoPartition : Pattern := smallD false false

/-- `𝔰 = 𝔡 = cov(ℳ) = non(ℳ) = ℵ₁`, and Cantor space has a partition into `ℵ₁` closed sets, as with
Sacks reals. -/
def sacks : Pattern := smallD false true

/-- The sixteen cells in which CH fails and `𝔱 = ℵ₁`. -/
def cells : List Pattern :=
  [allLarge, mathias, mathiasNotBorel, canjar, filterMiller, hechler, hechlerRandom, laver,
   iteratedRandom, cohen, cohenRandom, miller, randomNoPartition, random, sacksNoPartition,
   sacks]

/-- A profile with no uncountable Q-set. -/
def ordinary (x : Pattern) (power sh : Bool) : UniverseProfile :=
  { withTree power x.splitting x.bounding x.dominating x.covering x.uniformity x.borel
      x.partition with souslinHypothesis := sh }

/-- A profile with an uncountable Q-set. -/
def coding (x : Pattern) (sh : Bool) : UniverseProfile :=
  withQSet x.splitting x.bounding x.dominating x.covering x.uniformity x.borel x.partition sh

/-- Only the seven properties peculiar to this cell. -/
def Fits (x : Pattern) (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  (x.splitting ↔ SplittingNumberEqAleph1In M) ∧
  (x.bounding ↔ ¬ BoundingNumberEqAleph1In M) ∧
  (x.dominating ↔ ¬ DominatingNumberEqAleph1In M) ∧
  (x.covering ↔ ¬ MeagreCoveringEqAleph1In M) ∧
  (x.uniformity ↔ ¬ MeagreUniformityEqAleph1In M) ∧
  (x.borel ↔ BorelIn M) ∧ (x.partition ↔ ClosedPartitionIn M)

variable {x : Pattern} {sh power : Bool} {V : Set ZFSet.{u}} [TransitiveModel V]

/-- The ordinary profile is automatic from the cell and the two selected indices in
the absence of uncountable Q-sets. -/
theorem Fits.ordinary (h : x.Fits V) (h0 : ¬ CHIn V)
    (hp : power ↔ ¬ PowerAleph1EqContinuumIn V) (hT : sh ↔ ¬ ExistsBinarySouslinTreeIn V)
    (hQ : ¬ ExistsQSetIn V) : (x.ordinary power sh).Holds V := by
  obtain ⟨hs, hb, hd, hc, hn, hB, hP⟩ := h
  have ht : TowerNumberEqAleph1In V := by
    by_contra h
    exact hQ (existsQSetIn_of_not_towerNumberEqAleph1In h)
  exact holds_of_cell ⟨iff_of_false Bool.false_ne_true h0, hp, hs, hb, hd, hc, hn, hB, hP⟩ hT
    (iff_of_true rfl hQ) ht rfl rfl

/-- Large power rules out an uncountable Q-set. -/
theorem Fits.raised (h : x.Fits V) (hc : ContinuumEqAleph2In V)
    (hp : ¬ PowerAleph1EqContinuumIn V) (hT : sh ↔ ¬ ExistsBinarySouslinTreeIn V) :
    (x.ordinary true sh).Holds V :=
  h.ordinary (continuumEqAleph2In_implies_not_chIn hc) (iff_of_true rfl hp) hT
    fun hQ ↦ hp hQ.powerAleph1EqContinuumIn

/-- Coding an uncountable Q-set gives both the failure of CH and `2^ℵ₁ = 𝔠`. -/
theorem Fits.coding (h : x.Fits V) (hT : sh ↔ ¬ ExistsBinarySouslinTreeIn V)
    (hQ : ExistsQSetIn V) (ht : TowerNumberEqAleph1In V) : (x.coding sh).Holds V := by
  obtain ⟨hs, hb, hd, hc, hn, hB, hP⟩ := h
  have hp := hQ.powerAleph1EqContinuumIn
  have h0 := powerAleph1EqContinuumIn_implies_not_chIn hp
  exact holds_of_cell ⟨iff_of_false Bool.false_ne_true h0,
    iff_of_false Bool.false_ne_true (not_not_intro hp), hs, hb, hd, hc, hn, hB, hP⟩ hT
    (iff_of_false Bool.false_ne_true (not_not_intro hQ)) ht rfl rfl

end Pattern

end TopologyByExample.Forcing.UniverseProfile
