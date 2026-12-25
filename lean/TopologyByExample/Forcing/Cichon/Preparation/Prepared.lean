/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Preparation.Availability
public import TopologyByExample.Forcing.Cichon.Preparation.Initial
public import TopologyByExample.Forcing.Cichon.Preparation.Domination

/-!
# The initial Boolean algebra for simultaneous thinning

For the four Boolean relations we construct every length and every small-family
bound used by the thinning argument of Goldstern, Kellner, Mejía and Shelah,
*Cichoń's maximum without large cardinals*, Theorems 2.4 and 3.1. The
finite-support matrix follows the approach of Brendle, Cardona and Mejía,
*Filter-linkedness and its effect on preservation of cardinal characteristics*.
We only require the lengths used by the subsequent thinning, and use a Boolean
ultralimit argument on each finite root.

The algebra is constructed in the ambient universe. All conclusions are about
Boolean names and truth values of the four concrete relations. The cardinal
heights are parameters, and the forcing itself is defined from those heights.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

open Cardinal

namespace TopologyByExample.Forcing.Preparation

open Thinning

variable {p : Targets.{u} 4} (h : Heights p)

namespace Construction

/-- Uniform escape at regular intermediate lengths for the first three
relations. The last relation uses the cofinal sequence of rounds. -/
theorem escape_short (i : Fin 4) (hi : i < 3) {κ : Cardinal.{u}} (hκ : κ.IsRegular)
    (hlo : h.hi i ≤ κ) (hhi : κ ≤ h.top) :
    Escape (escape i) κ (Set.univ : Set (RealName (Algebra h))) := by
  obtain ⟨a⟩ := roots h κ.ord.ToType ((mk_ord_toType κ).le.trans hhi)
  have hu := (uncountable h i).trans_le hlo
  match i with
  | 0 => exact a.escape_loc (ccc h _) hκ hu (preserves h 0 (by decide) hlo)
  | 1 => exact a.escape_cn (ccc h _) hκ hu (preserves h 1 (by decide) hlo)
  | 2 => exact Engine.cohen_dom hκ hu (converges h hlo) a.pos a.inj a.cohen
  | 3 => exact (lt_irrefl _ hi).elim

/-- The exact preparation interface consumed by the thinning theorem. -/
theorem prepared : Prepared h (@bound (Algebra h) _) (@escape (Algebra h) _) where
  bounds := bounds h
  self i := by
    by_cases hi : i = 3
    · subst i
      exact escape_rounds h 3
    · exact escape_short h i (by omega) (h.hi_regular i) le_rfl (h.below i).le
  longer i j hij := escape_short h i (by omega) (h.lo_regular j) (h.gap i j hij).le
    ((h.lt j).trans (h.below j)).le
  top := escape_rows h

/-- A family of the size of the desired final continuum whose members have
Boolean equality zero in pairs. -/
theorem seed : ∃ f : p.c.ord.ToType → RealName (Algebra h),
    Pairwise fun i j => realEq (f i) (f j) = ⊥ := by
  have hsmall : p.c ≤ h.top := (((h.above 0).trans (h.lt 0)).trans (h.below 0)).le
  obtain ⟨a⟩ := roots h p.c.ord.ToType ((mk_ord_toType _).le.trans hsmall)
  exact ⟨a.reals, a.distinct⟩

end Construction

/-- The preparatory ccc algebra and all its witnesses, with no forcing input. -/
theorem exists_prepared :
    ∃ (B : Type u) (_ : CompleteBooleanAlgebra B),
      Nontrivial B ∧ BooleanCCC B ∧ Prepared h (@bound B _) (@escape B _) ∧
      ∃ f : p.c.ord.ToType → RealName B, Pairwise fun i j => realEq (f i) (f j) = ⊥ :=
  ⟨Construction.Algebra h, inferInstance, inferInstance, Construction.ccc h ⊤,
    Construction.prepared h, Construction.seed h⟩

end TopologyByExample.Forcing.Preparation
