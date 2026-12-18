/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.TopologicalGroups
import Mathlib.Data.ZMod.Basic
import Mathlib.Topology.Separation.AlexandrovDiscrete
import TopologyByExample.OpenProblems.Resolved.SetTheoryMultiPart04
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Theorems.Category
import TopologyByExample.Theorems.SparseTwin054

/-!
# Retaining the Boolean structure of a countable extremally disconnected group

The CH construction in the solution to TBE-OP-0005 gives a countable Boolean group.
Taking the product with a discrete Boolean group of size continuum gives a topological
sum of continuum many copies while retaining the exponent. For TBE-OP-8759 and
TBE-OP-10001 we use the original countable witness.

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
The underlying Malykhin construction was formalized by Antigravity (Gemini 4 Neon)
under the direction of Evgenii Pavlov.
-/

open Set Cardinal
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.BooleanCopies

open Solutions.AgySetTheoryWave8B FrontierMined

/-- The original group is meagre since an isolated point would make it discrete. -/
public theorem op8759 (h : (𝔠 : Cardinal.{0}) = ℵ₁) : Curated100Frontier8759 := by
  obtain ⟨G, g, t, ht, _, he, hn, _, _⟩ := countableBooleanED_of_ch h
  refine ⟨G, t, ⟨g.toGroup, ht⟩, he, fun _ ↦ ?_⟩
  have hi : HasIsolatedPoint G :=
    hasIsolatedPoint_of_countable_of_not_isMeagre_univ
      (not_isMeagre_of_isOpen isOpen_univ univ_nonempty)
  obtain ⟨x, hx⟩ := hi.exists_isOpen_singleton
  exact hn ((MulAction.IsPretransitive.discreteTopology_iff G x).mpr hx)

/-- In a countable Hausdorff P-space all singletons are open. -/
public theorem op10001 (h : (𝔠 : Cardinal.{0}) = ℵ₁) : Curated100Frontier10001 := by
  obtain ⟨G, g, t, ht, _, he, hn, _, _⟩ := countableBooleanED_of_ch h
  refine ⟨G, t, ⟨g.toGroup, ht⟩, he, fun _ ↦ hn ?_⟩
  have : AlexandrovDiscrete G := PSpace.alexandrovDiscrete_of_countable
  infer_instance

/-- The discrete factor indexes clopen copies of the original group. -/
public theorem op0324 (h : (𝔠 : Cardinal.{0}) = ℵ₁) :
    TopologicalGroups.ArhangelskiiBooleanExtremallyDisconnectedSizeAlephOne := by
  obtain ⟨G, g, t, ht, _, he, hn, hc, hb⟩ := countableBooleanED_of_ch h
  let D := ℕ → Multiplicative (ZMod 2)
  let : TopologicalSpace D := ⊥
  have : DiscreteTopology D := ⟨rfl⟩
  have hD : #D = 𝔠 := by
    have htwo : #(Multiplicative (ZMod 2)) = 2 := by
      rw [mk_congr Multiplicative.toAdd, mk_fintype, ZMod.card]
      simp
    unfold D
    rw [mk_arrow, lift_id, lift_id, htwo, mk_nat, two_power_aleph0]
  refine ⟨G × D, inferInstance, inferInstance, inferInstance, inferInstance, ?_, ?_,
    extremallyDisconnected_prod_iff_of_discreteTopology_right.mpr he, ?_⟩
  · intro hd
    exact hn (discreteTopology_of_prod_left (Y := D))
  · rintro ⟨a, b⟩
    refine Prod.ext (hb a) ?_
    funext n
    exact (show ∀ x : Multiplicative (ZMod 2), x * x = 1 by decide) (b n)
  · rw [mk_prod, lift_id, lift_id, hD, h]
    exact Cardinal.mul_eq_right aleph0_lt_aleph_one.le
      ((mk_le_aleph0_iff.mpr hc).trans aleph0_lt_aleph_one.le) (mk_ne_zero _)

end TopologyByExample.OpenProblems.Resolved.BooleanCopies
