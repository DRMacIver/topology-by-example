/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreGraphCrossings
public import TopologyByExample.Theorems.Paracompactness

/-!
# Decreasing closed sets in graphs with high crossings

Every open expansion of a large set of vertices has closure missing
few vertices. The tails of a countable partition therefore have no
expansions whose closures have empty intersection.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreGraphs.Data

open Set Cardinal Space

variable {V : Type} {A : Data V} {κ : Cardinal.{0}}

/-- Large subsets on the first side force large closures on the second. -/
theorem not_countablyParacompact_of_large_closures {W : Type}
    (a b : W → V) (hinj : Function.Injective a)
    (hk : ℵ₀ ≤ κ) (hv : κ < #W)
    (h : ∀ U : Set A.Space, IsOpen U → κ < #(a ⁻¹' A.labels U) →
      #(b ⁻¹' A.labels (closure U)ᶜ) ≤ κ) :
    ¬CountablyParacompactSpace A.Space := by
  intro hc
  obtain ⟨p, hp⟩ := exists_large_fibers hk hv
  let F (n : ℕ) : Set A.Space := vertex '' (a '' {x | n ≤ p x})
  have hf (n : ℕ) : IsClosed (F n) := A.isClosed_vertex_image _
  have ha : Antitone F := fun _ _ h ↦ image_mono (image_mono fun _ hx ↦ h.trans hx)
  have he : ⋂ n, F n = ∅ := by
    refine eq_empty_iff_forall_notMem.mpr fun z hz ↦ ?_
    obtain ⟨_, ⟨x, _, rfl⟩, rfl⟩ := mem_iInter.mp hz 0
    obtain ⟨_, ⟨y, hy, rfl⟩, he⟩ := mem_iInter.mp hz (p x + 1)
    obtain rfl := hinj (vertex.inj he)
    exact Nat.not_succ_le_self _ hy
  obtain ⟨G, ho, hg, _, he⟩ :=
    CountablyParacompactSpace.exists_open_iInter_closure_eq_empty hf ha he
  have hm (n : ℕ) : κ < #(a ⁻¹' A.labels (G n)) := by
    refine (hp n).trans_le (mk_le_mk_of_subset ?_)
    exact fun x hx ↦ hg n ⟨_, ⟨x, ge_of_eq hx, rfl⟩, rfl⟩
  have hs := mk_iUnion_nat hk fun n ↦ h _ (ho n) (hm n)
  apply hv.not_ge
  rw [← mk_univ]
  refine (mk_le_mk_of_subset ?_).trans hs
  intro x _
  by_contra hn
  have ht : vertex (b x) ∈ ⋂ n, closure (G n) := by
    refine mem_iInter.mpr fun n ↦ ?_
    exact by_contradiction fun hx ↦ hn (mem_iUnion.mpr ⟨n, hx⟩)
  rw [he] at ht
  exact ht

/-- A large vertex set with high crossings prevents countable paracompactness. -/
theorem Crossings.not_countablyParacompact (h : A.Crossings κ) (hk : ℵ₀ ≤ κ)
    (hv : κ < #V) : ¬CountablyParacompactSpace A.Space :=
  not_countablyParacompact_of_large_closures id id Function.injective_id hk hv
    fun _ ↦ h.small_complement hk

end TopologyByExample.MooreGraphs.Data
