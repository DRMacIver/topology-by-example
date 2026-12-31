/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BohrLayers.Lift

/-!
# Maximal graphs cover the full primary component

If the source projection missed a point of p-power order, we could
use a coset of order p to enlarge the graph. Evaluate the completed
graph on the image of a homomorphism into its domain.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BohrLayers

open BohrRank (multiplesOf)

variable {D E : Type} [AddCommGroup D] [AddCommGroup E] {N p b t : ℕ}
    {R : AddSubgroup (D × E)}

theorem Valid.unique (h : Valid p b R) {x : D} {y z : E}
    (hy : (x, y) ∈ R) (hz : (x, z) ∈ R) : y = z :=
  sub_eq_zero.mp ((h _ _ (R.sub_mem hy hz)).zero (sub_self x))

theorem Valid.full (h : Valid p b R) (hm : ∀ T, Valid p b T → R ≤ T → T ≤ R)
    (hn : Part N p b t) (hD : ∀ x : D, N • x = 0) {x : D} (hx : p ^ b • x = 0) :
    x ∈ dom R := by
  by_contra ho
  have ha (z) (hz : z ∈ dom R) : p ^ b • z = 0 := by
    obtain ⟨y, hy⟩ := mem_dom.mp hz
    exact (h z y hy).source
  obtain ⟨k, -, v, hv, hc⟩ := choose_coset hn hD ha hx ho
  obtain ⟨w, hw, hz, hk⟩ := h.lift hn.positive hv hc
  have hs := hm _ (h.adjoin hn.prime hv hc hw hz hk) le_sup_left
  exact hc.outside (mem_dom.mpr ⟨w, hs (AddSubgroup.mem_sup.mpr
    ⟨0, R.zero_mem, _, AddSubgroup.mem_zmultiples _, zero_add _⟩)⟩)

theorem Valid.evaluate (h : Valid p b R) (a : D →+ D) (ha : ∀ x, a x ∈ dom R) :
    ∃ g : D →+ E, ∀ x, (a x, g x) ∈ R := by
  choose g hg using fun x ↦ mem_dom.mp (ha x)
  refine ⟨⟨⟨g, ?_⟩, ?_⟩, hg⟩
  · exact (h _ _ (hg 0)).zero (map_zero _)
  intro x y
  apply h.unique (hg (x + y))
  rw [map_add]
  exact R.add_mem (hg x) (hg y)

end TopologyByExample.OpenProblems.Resolved.BohrLayers
