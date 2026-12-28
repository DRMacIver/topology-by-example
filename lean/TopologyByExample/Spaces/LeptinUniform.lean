/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeptinCovers

/-!
# Refining arbitrary covers by countably many columns

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.Leptin

open RankedP

variable {I J X Z : Type} [TopologicalSpace X] [TopologicalSpace Z]

/-- Agreement in each row, with no bound on the number of rows. -/
def Match (A : Set I) (x y : Power I J) : Prop :=
  ∀ j, Agree (y j).val (x j).val A

theorem Match.mono {A B : Set I} {x y : Power I J} (h : Match A x y) (hs : B ⊆ A) :
    Match B x y :=
  fun j ↦ (h j).mono hs

/-- One countable set of columns suffices to find a common member
of the cover whenever the first component is fixed. -/
theorem uniform [LindelofSpace (X × Power I J)] {ι : Type} {U : ι → Set (X × Power I J)}
    (ho : ∀ i, IsOpen (U i)) (hc : ∀ p, ∃ i, p ∈ U i) :
    ∃ A : Set I, A.Countable ∧
      ∀ (m : X) (x : Power I J), ∃ i, ∀ y, Match A x y → (m, y) ∈ U i := by
  choose i hi using hc
  choose V W hv hm hw hx hs using
    fun p ↦ mem_nhds_prod_iff'.mp ((ho (i p)).mem_nhds (hi p))
  choose R L hl hr using fun p ↦ small ((hw p).mem_nhds (hx p))
  let B (p : X × Power I J) := V p ×ˢ window p.2 (R p) (L p)
  have hb (p : X × Power I J) : B p ∈ 𝓝 p :=
    ((hv p).prod (window_open _ _ (hl p))).mem_nhds ⟨hm p, mem_window⟩
  obtain ⟨C, hC, he⟩ := LindelofSpace.elim_nhds_subcover B hb
  refine ⟨⋃ p ∈ C, L p, hC.biUnion (fun p _ ↦ hl p), fun m x ↦ ?_⟩
  obtain ⟨p, hp, hp'⟩ := mem_iUnion₂.mp (he.symm ▸ mem_univ (m, x))
  refine ⟨i p, fun y hy ↦ hs p ⟨hp'.1, hr p (fun j hj ↦ ?_)⟩⟩
  exact ((hy j).mono (subset_biUnion_of_mem hp)).trans (hp'.2 j hj)

/-- Countably many columns keep a map from hitting two disjoint closed sets. -/
theorem avoids [LindelofSpace (X × Power I J)] {f : X × Power I J → Z}
    (hf : Continuous f) {B C : Set Z} (hd : Disjoint (closure B) (closure C)) :
    ∃ A : Set I, A.Countable ∧
      ∀ m x y, Match A x y → ¬(f (m, x) ∈ B ∧ f (m, y) ∈ C) := by
  let U (b : Bool) := f ⁻¹' (closure (if b then B else C))ᶜ
  have ho (b) : IsOpen (U b) := isClosed_closure.isOpen_compl.preimage hf
  have hc (p) : ∃ i, p ∈ U i := by
    by_cases h : f p ∈ closure B
    · exact ⟨false, fun h' ↦ Set.disjoint_left.mp hd h h'⟩
    exact ⟨true, h⟩
  obtain ⟨A, ha, h⟩ := uniform ho hc
  refine ⟨A, ha, fun m x y he hp ↦ ?_⟩
  obtain ⟨b, hb⟩ := h m x
  cases b with
  | false => exact hb y he (subset_closure hp.2)
  | true => exact hb x (fun _ ↦ Agree.refl) (subset_closure hp.1)

end TopologyByExample.Leptin
