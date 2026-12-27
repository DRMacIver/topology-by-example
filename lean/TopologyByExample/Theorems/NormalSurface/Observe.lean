/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NormalSurface.Recursion
public import Mathlib.Topology.Separation.Regular

/-!
# The topology on the union

The projection and all the height functions separate points. In the
induced topology every chart parametrization is continuous, including
at points that lie beyond the domains of earlier charts.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.NormalSurface

open Set
open SpecialAronszajn Cardinal Filter Topology

namespace Plan

variable (e : Plan)

/-- The collapsed coordinates together with all the new heights. -/
def observe (p : Point) : (ℝ × ℝ) × (Stage → ℝ) := (collapse p, fun i ↦ (e.row i).z p)

/-- The coarsest topology making the observation map continuous. -/
@[instance_reducible] def space : TopologicalSpace Point :=
  TopologicalSpace.induced e.observe inferInstance

theorem injective : Function.Injective e.observe := by
  rintro ⟨x, y⟩ ⟨x', y'⟩ he
  have hx : x = x' := congrArg (fun u ↦ u.1.1) he
  subst x'
  have hy : (e.row (e.rank x)).z ⟨x, y⟩ = (e.row (e.rank x)).z ⟨x, y'⟩ :=
    congrArg (fun u ↦ u.2 (e.rank x)) he
  exact congrArg (Point.mk x) ((e.row _).unique hy (e.covers ⟨x, y⟩))

theorem transition (i j : Stage) : Continuous ((e.row j).z ∘ (e.row i).read) := by
  rcases le_total i j with h | h
  · exact (e.extendsOfLE h).cont
  exact (e.extendsOfLE h).reverse

-- Point has a different topology for each enumeration, with no preferred global instance.
set_option linter.concreteInstances false

variable [t : TopologicalSpace Point] (h : t = e.space)

include h

theorem embedding : IsEmbedding e.observe := ⟨⟨h⟩, e.injective⟩

theorem continuous_collapse : Continuous collapse := (e.embedding h).continuous.fst

theorem continuous_height (i : Stage) : Continuous (e.row i).z :=
  (continuous_apply i).comp (e.embedding h).continuous.snd

theorem continuous_read (i : Stage) : Continuous (e.row i).read := by
  apply (e.embedding h).isInducing.continuous_iff.mpr
  have ht : Continuous (collapse ∘ (e.row i).read) :=
    continuous_fst.prodMk (e.entry i).extendsBase.reverse
  exact ht.prodMk (continuous_pi (e.transition i))

theorem isOpen_domain (i : Stage) : IsOpen (e.row i).domain :=
  isOpen_lt (e.continuous_height h i) continuous_const

end Plan

end TopologyByExample.NormalSurface
