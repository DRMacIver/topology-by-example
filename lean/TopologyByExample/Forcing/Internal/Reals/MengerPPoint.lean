/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Reals.MengerDiagonal
public import TopologyByExample.Forcing.Internal.Reals.ReapingPseudo
public import TopologyByExample.Forcing.ReapingDichotomy.Base
import TopologyByExample.Forcing.Internal.Map
import TopologyByExample.Forcing.Combinatorics.InfiniteSets
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A P-point from Menger productivity

Productivity forces the reaping number below the dominating number. A reaping
family of this size yields a directed ultrafilter base of at most the same size.
The base has pseudointersections for countable families and hence generates a
P-point inside the model. This argument works for arbitrary continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {D : ZFSet.{u}}

/-- The upward closure of the directed base is a P-point in the model. -/
theorem Tr.Base.generated_pPoint (h : Tr.Base M D) : IsPPointIn M (generatedPPoint M D) := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have inside {d} (hd : d ∈ D) : d ∈ generatedPPoint M D :=
    mem_generatedPPoint.mpr ⟨trans h.mem hd, (h.infinite _ hd).1, d, hd, fun _ h ↦ h⟩
  refine ⟨generatedPPoint_mem h.mem, fun x hx ↦ ?_, fun x y hx hy hyw hxy ↦ ?_,
    fun x y hx hy ↦ ?_, fun x hx hxw ↦ ?_, fun C hC hs hc ↦ ?_⟩
  · obtain ⟨-, hxw, d, hd, hdx⟩ := mem_generatedPPoint.mp hx
    refine ⟨hxw, fun m hm ↦ ?_⟩
    obtain ⟨i, hi, hmi⟩ := (h.infinite _ hd).2 m hm
    exact ⟨i, hdx hi, hmi⟩
  · obtain ⟨-, -, d, hd, hdx⟩ := mem_generatedPPoint.mp hx
    exact mem_generatedPPoint.mpr ⟨hy, hyw, d, hd, hdx.trans hxy⟩
  · obtain ⟨hx, hxw, a, ha, hax⟩ := mem_generatedPPoint.mp hx
    obtain ⟨hy, -, b, hb, hby⟩ := mem_generatedPPoint.mp hy
    obtain ⟨d, hd, hda, hdb⟩ := h.directed a ha b hb
    exact mem_generatedPPoint.mpr ⟨inter_mem hx hy, fun _ hi ↦ hxw (ZFSet.mem_inter.mp hi).1,
      d, hd, fun _ hi ↦ ZFSet.mem_inter.mpr ⟨hax (hda hi), hby (hdb hi)⟩⟩
  · obtain ⟨d, hd, hsub | hdis⟩ := h.decides x hx
    · exact .inl (mem_generatedPPoint.mpr ⟨hx, hxw, d, hd, hsub⟩)
    · exact .inr (mem_generatedPPoint.mpr ⟨sdiff_mem hw hx, fun _ hi ↦ (ZFSet.mem_sdiff.mp hi).1,
        d, hd, fun _ hi ↦ ZFSet.mem_sdiff.mpr ⟨(h.infinite _ hd).1 hi, hdis _ hi⟩⟩)
  · obtain ⟨T, ht⟩ := Map.select hC h.mem (P := fun x d ↦ d ⊆ x)
      (fun _ hx ↦ (mem_generatedPPoint.mp (hs hx)).2.2)
    obtain ⟨d, hd, hp⟩ := h.pseudo hC hc T.mem T.func
    exact ⟨d, inside hd, fun x hx ↦
      (hp x hx).trans (.of_subset (ht x hx)) (h.infinite _ hd).1⟩

/-- When `𝔯 < 𝔡`, a family of size less than `𝔡` generates a P-point. -/
theorem exists_pPoint_base (hd : ¬ DominatingLeReaping M) :
    ∃ D ∈ M, ¬ DominatingLe M D ∧ IsPPointIn M (generatedPPoint M D) := by
  unfold DominatingLeReaping at hd
  push Not at hd
  obtain ⟨B, hB, hr, hn⟩ := hd
  obtain ⟨D, h, -⟩ := Tr.exists_base_of_reaps hB hr hn
  exact ⟨D, h.mem, h.below, h.generated_pPoint⟩

/-- Every model of Menger productivity contains a P-point, with no cardinal bound
on the continuum. -/
theorem Mp.exists_pPoint (hp : Mp M) : ∃ U, IsPPointIn M U :=
  let ⟨_, _, _, h⟩ := exists_pPoint_base (fun hd ↦ Mp.not_of_dominatingLeReaping hd hp)
  ⟨_, h⟩

assert_standard_axioms Mp.exists_pPoint

end TopologyByExample.Forcing.Internal
