/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreGraphCharacter
public import TopologyByExample.Spaces.MooreGraphCountableTests

/-!
# First countability from the sequence tests

Group the neighbourhoods by their left cutoffs. Each finite initial
group has a common neighbourhood inside it, since a contrary sequence
would violate the cutoff at the corresponding right vertex.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreGraphs

open Set Filter Topology TopologicalSpace Cardinal

variable {X : Type} [TopologicalSpace X] [CountablyTightSpace X] {κ : Cardinal.{0}}

/-- Reflection of collectionwise Hausdorffness gives first countability
when the small subspaces of a countably tight space are metrizable. -/
theorem Reflection.firstCountable (h : Reflection κ) (hk : ℵ₀ ≤ κ)
    (hx : MetricUpTo κ X) : FirstCountableTopology X := by
  refine ⟨fun x ↦ ?_⟩
  have hs (S : Set (Character.Left x)) (T : Set (Character.Right x))
      (_ : #S ≤ κ) (ht : #T ≤ κ) : (Character.matrix x).Solvable S T := by
    have := hx _ (Character.mk_sample_le x hk ht)
    exact Character.solvable x S T
  obtain ⟨f, g, hf⟩ := (Character.matrix x).solve h hs
  let W (m : ℕ) := {y : X | ∀ U : Character.Left x, f U ≤ m → y ∈ U.val}
  have hw (m : ℕ) : W m ∈ 𝓝 x := by
    by_contra hn
    have ha : x ∈ closure (W m)ᶜ := by
      refine mem_closure_iff_nhds.mpr fun V hv ↦ ?_
      by_contra he
      exact hn (mem_of_superset hv fun y hy ↦ by_contradiction fun hc ↦ he ⟨y, hy, hc⟩)
    obtain ⟨s, hu, ht⟩ := hx.sequence hk ha
    let r : Character.Right x := (⟨s, ht⟩, m)
    apply hu (g r)
    intro U hU
    by_contra he
    exact (hf U r m (g r) ⟨rfl, he⟩).elim hU.not_gt (lt_irrefl _)
  have hb : (𝓝 x).HasBasis (fun _ : ℕ ↦ True) W := by
    refine ⟨fun U ↦ ⟨fun hu ↦ ?_, ?_⟩⟩
    · let a : Character.Left x := ⟨U, hu⟩
      exact ⟨f a, trivial, fun _ hy ↦ hy a le_rfl⟩
    rintro ⟨m, _, hm⟩
    exact mem_of_superset (hw m) hm
  exact hb.isCountablyGenerated

end TopologyByExample.MooreGraphs
