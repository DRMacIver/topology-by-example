/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureModel.Instance
public import TopologyByExample.Forcing.MeasuredQSet.Params
import TopologyByExample.Forcing.CreatureTower.Facts

/-!
# The splitting poset with measured creatures

Under CH the posets of trees of measured creatures are splitting posets: they are given by one
formula in all larger models, are proper, preserve Souslin trees, localize functions, and split the
graphs of the functions of the family according to a set of indices. So they can be used in the
iterations for `Q`-sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MeasuredQSet

open TransitiveModel PartitionForcing CreatureQSet CreatureTower CreatureModel

/-- Thinning is a property of the system alone. -/
theorem System.Thins.of_heq {P N N' C : ℕ → ℕ} {r r' : ℕ → ℕ → ℕ → Prop} {S : System P N C r}
    {S' : System P N' C r'} (h : S'.Thins) (hr : r = r') (hN : N = N') (hS : S ≍ S') :
    S.Thins := by
  subst hr hN
  exact eq_of_heq hS ▸ h

/-- **The splitting poset with measured creatures.** -/
theorem exists_measuredSplitting {M : CTM.{u}} (hCH : CHIn M.carrier) :
    ∃ (D : Params M.carrier) (r : ℕ → ℕ → ℕ → Prop)
      (h : ∀ j, Uniform (Num.P j) (labels j) (patt j) j (r j)),
      D.r = r ∧ D.N = labels ∧ D.sys ≍ measuredSystem h ∧ D.sys.Thins ∧ TreeFacts D ∧
        ∃ F : SplittingPoset M, F.𝒲 = widths M.carrier ∧ F.𝓑 = CreatureQSet.Bound M.carrier ∧
          F.x = D.x ∧ ∃ (s : ZFSet.{u}) (hs : Width M.carrier Num.s' s),
            F.E = fullDescribed D hs := by
  obtain ⟨D, r, h, h1, h2, h3⟩ := exists_measuredParams hCH
  exact ⟨D, r, h, h1, h2, h3, System.Thins.of_heq (thins_measuredSystem h) h1 h2 h3,
    treeFacts D, exists_splittingPoset_fullDescribed (treeFacts D)⟩

end TopologyByExample.Forcing.MeasuredQSet
