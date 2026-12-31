/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsCompactFinite

/-!
# Sequentiality from the finite subproducts

Sequential compactness lets us lift a prescribed limit on any
subproduct by extracting a subsequence on the remaining coordinates.
No uniqueness of limits is needed. For Fréchet–Urysohn finite
subproducts two applications of sequential closure suffice.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.Alpha.CompactProducts

variable {I : Type} {Y : I → Type*} [∀ i, TopologicalSpace (Y i)]

private def project (J : Set I) (x : ∀ i, Y i) (i : J) := x i.val

private theorem continuous_project (J : Set I) : Continuous (project (Y := Y) J) :=
  continuous_pi fun i ↦ continuous_apply i.val

variable [Countable I] [∀ i, SeqCompactSpace (Y i)]

private theorem lift {A : Set (∀ i, Y i)} (J : Set I) :
    seqClosure (project J '' A) ⊆ project J '' seqClosure A := by
  classical
  rintro x ⟨u, hu, ht⟩
  choose v hv he using hu
  have ht' : Tendsto (project J ∘ v) atTop (𝓝 x) := by
    rwa [show project J ∘ v = u from funext he]
  obtain ⟨z, φ, hφ, hz⟩ := SeqCompactSpace.tendsto_subseq v
  let w (i : I) := if hi : i ∈ J then x ⟨i, hi⟩ else z i
  refine ⟨w, ⟨v ∘ φ, fun _ ↦ hv _, tendsto_pi_nhds.mpr fun i ↦ ?_⟩, ?_⟩
  · by_cases hi : i ∈ J
    · simp only [w, dite_eq_left hi]
      exact (tendsto_pi_nhds.mp ht' ⟨i, hi⟩).comp hφ.tendsto_atTop
    simp only [w, dite_eq_right hi]
    exact tendsto_pi_nhds.mp hz i
  exact funext fun i ↦ dite_eq_left i.property

omit [∀ i, SeqCompactSpace (Y i)] in
private theorem match_finite {A : Set (∀ i, Y i)} {x : ∀ i, Y i}
    (h : ∀ J : Set I, J.Finite → project J x ∈ project J '' A) :
    x ∈ seqClosure A := by
  obtain ⟨e, he⟩ := Countable.exists_injective_nat I
  choose y hy heq using fun n ↦ h _ ((finite_Iic n).preimage he.injOn)
  refine ⟨y, hy, tendsto_pi_nhds.mpr fun i ↦ tendsto_const_nhds.congr' ?_⟩
  exact (eventually_ge_atTop (e i)).mono fun n hn ↦
    (congrFun (heq n) ⟨i, hn⟩).symm

/-- Sequentiality of the finite subproducts suffices for a countable
family of sequentially compact spaces. -/
theorem sequential_of_finite
    (h : ∀ J : Set I, J.Finite → SequentialSpace (∀ i : J, Y i)) :
    SequentialSpace (∀ i, Y i) := by
  refine ⟨fun A ha ↦ isClosed_of_closure_subset fun x hx ↦ ?_⟩
  rw [← ha.seqClosure_eq]
  refine match_finite fun J hJ ↦ ?_
  have := h J hJ
  have hc : IsClosed (project J '' A) := by
    apply IsSeqClosed.isClosed
    apply isSeqClosed_of_seqClosure_eq
    have ht := lift (A := A) J
    rw [ha.seqClosure_eq] at ht
    exact Subset.antisymm ht subset_seqClosure
  exact hc.closure_subset (mem_closure_image (continuous_project J).continuousAt hx)

/-- For Fréchet–Urysohn finite subproducts sequential closure applied
twice gives the whole closure. -/
theorem twice (h : ∀ J : Set I, J.Finite → FrechetUrysohnSpace (∀ i : J, Y i))
    (A : Set (∀ i, Y i)) : seqClosure (seqClosure A) = closure A := by
  refine Subset.antisymm (seqClosure_subset_closure.trans
    (closure_minimal seqClosure_subset_closure isClosed_closure)) fun x hx ↦ ?_
  refine match_finite fun J hJ ↦ lift J ?_
  exact (h J hJ).closure_subset_seqClosure _
    (mem_closure_image (continuous_project J).continuousAt hx)

omit [∀ i, SeqCompactSpace (Y i)] in
/-- Regular countably compact sequential spaces have sequential countable products. -/
theorem sequential_pi [∀ i, RegularSpace (Y i)] [∀ i, CountablyCompactSpace (Y i)]
    [∀ i, SequentialSpace (Y i)] : SequentialSpace (∀ i, Y i) := by
  have : ∀ i, SeqCompactSpace (Y i) := fun _ ↦ inferInstance
  refine sequential_of_finite fun J hJ ↦ ?_
  have : Finite J := hJ.to_subtype
  exact finite_sequential

end TopologyByExample.Alpha.CompactProducts
