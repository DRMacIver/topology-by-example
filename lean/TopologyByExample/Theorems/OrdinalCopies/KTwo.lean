/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrdinalCopies.US
public import TopologyByExample.Theorems.CompactTests
import all TopologyByExample.Theorems.OrdinalCopies.Dimension
import all TopologyByExample.Theorems.OrdinalCopies.Traces
import all TopologyByExample.Theorems.OrdinalCopies.US

/-!
# Coincidence sets of compact probes

Two successive refinements give a simultaneous neighbourhood test for
two maps. Uniqueness of sequential limits puts the selected point
back into their coincidence set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Order

namespace TopologyByExample.OrdinalCopies

open SetTheory

open Cardinal hiding univ
open PfaPseudoradial

universe u

variable {K X : Type u} [TopologicalSpace K] [TopologicalSpace X] [CompactSpace K] [T2Space K]

private theorem constant_cut [CountablyTightSpace X] [R0Space X]
    (hd : DimensionBound X) (hp : PFA) (hc : (𝔠 : Cardinal.{0}) = ℵ_ 2)
    {g : K → X} (hg : Continuous g) {T : Set K} (ht : IsClosed T) (hn : T.Nonempty) :
    ∃ p : Cut T, Cut.Constant g p := by
  have := Cut.base ht hn
  have hno (C : Conditions.{u, u} g) (he : Nonempty C.P) := no_conditions hd hp hc hg C
  exact hd.elim (fun hf ↦ Cut.finite_dimensional hf hg hno)
    (fun hz ↦ Cut.countable_dimensional hz hg hno)

private theorem simultaneous_tests [CountablyTightSpace X] [R0Space X]
    (hd : DimensionBound X) (hp : PFA) (hc : (𝔠 : Cardinal.{0}) = ℵ_ 2)
    {g h : K → X} (hg : Continuous g) (hh : Continuous h)
    {T : Set K} (ht : IsClosed T) (hn : T.Nonempty) :
    Tests (fun a b ↦ Inseparable (g a) (g b) ∧ Inseparable (h a) (h b)) T := by
  obtain ⟨p, hpg⟩ := constant_cut hd hp hc hg ht hn
  obtain ⟨q, hqh⟩ := constant_cut hd hp hc hh p.property.1 p.property.2.1
  obtain ⟨a, ha⟩ := q.property.2.1
  obtain ⟨U, hu, he⟩ := p.property.2.2
  obtain ⟨V, hv, hf⟩ := q.property.2.2
  have hsel (x : K) : x ∈ q.val ↔ x ∈ T ∧ ∀ i, x ∈ U i ∩ V i := by
    rw [hf, he]
    simp only [mem_inter_iff, mem_iInter, forall_and, and_assoc]
  obtain ⟨hat, ham⟩ := (hsel a).mp ha
  choose N hn hcl hs using fun i ↦
    exists_mem_nhds_isClosed_subset (((hu i).inter (hv i)).mem_nhds (ham i))
  refine ⟨a, hat, fun i ↦ interior (N i),
    fun i ↦ ⟨isOpen_interior, mem_interior_iff_mem_nhds.mpr (hn i)⟩, fun b hb hm ↦ ?_⟩
  have hbq : b ∈ q.val := (hsel b).mpr ⟨hb,
    fun i ↦ hs i (closure_minimal interior_subset (hcl i) (hm i))⟩
  exact ⟨hpg a (q.sub ha) b (q.sub hbq), hqh a ha b hbq⟩

omit [T2Space K] in
private theorem image_limit {L : Set (Set K)} {U : OmegaOne → Set K} {f : ℕ → K}
    (hL : ∀ A ∈ L, ∀ᶠ n in atTop, f n ∈ A)
    (hU : ∀ i, ∀ᶠ n in atTop, f n ∈ U i)
    {g : K → X} (hg : Continuous g) {y : K}
    (he : ∀ z ∈ trace L, (∀ i, z ∈ closure (U i)) → Inseparable (g y) (g z)) :
    Tendsto (g ∘ f) atTop (𝓝 (g y)) := by
  refine tendsto_nhds.mpr fun V hv hyV ↦ ?_
  by_contra hnot
  obtain ⟨z, hz, hcl⟩ := (hv.isClosed_compl.preimage hg).isCompact.exists_mapClusterPt_of_frequently
    (l := atTop) (f := f) (by
      change ∃ᶠ n in atTop, (g ∘ f) n ∉ V
      exact not_eventually.mp hnot)
  have hm : z ∈ trace L := mem_iInter₂.mpr fun B hb ↦
    isClosed_closure.mem_of_mapClusterPt hcl ((hL B hb).mono fun _ h ↦ subset_closure h)
  have hi := he z hm fun i ↦
    isClosed_closure.mem_of_mapClusterPt hcl ((hU i).mono fun _ h ↦ subset_closure h)
  exact hz ((hi.mem_open_iff hv).mp hyV)

variable [CountablyTightSpace X] [UniqueSequentialLimitsSpace X]

private theorem agreement (hd : DimensionBound X) (hp : PFA)
    (hc : (𝔠 : Cardinal.{0}) = ℵ_ 2) {g h : K → X}
    (hg : Continuous g) (hh : Continuous h) {D : Set K} (hD : IsClosed D) :
    Within (D ∩ {a | g a = h a}) (fun y z ↦ Inseparable (g y) (g z)) := by
  have := t1Space_of_uniqueSequentialLimitsSpace (X := X)
  intro L hL
  obtain ⟨y, hy, U, hu, he⟩ := simultaneous_tests hd hp hc hg hh
    (show IsClosed (trace L) from isClosed_iInter fun _ ↦ isClosed_iInter fun _ ↦ isClosed_closure)
    hL.trace_nonempty
  have hsel (z) (hz : z ∈ trace L) (hm : ∀ i, z ∈ closure (U i)) := (he z hz hm).1
  refine ⟨y, ?_, hy, U, hu, hsel⟩
  by_contra hn
  obtain ⟨f, hf, ha, hb⟩ := small_sequence hp hL hy hn hu
  obtain ⟨B, hB⟩ := hL.nonempty
  have hyD : y ∈ D :=
    closure_minimal ((hL.sub _ hB).trans inter_subset_left) hD (mem_iInter₂.mp hy B hB)
  have hgf : g ∘ f = h ∘ f := funext fun n ↦ (hf n).2
  have hg' := image_limit ha hb hg hsel
  rw [hgf] at hg'
  have hh' := image_limit ha hb hh (y := y) (fun z hz hm ↦ (he z hz hm).2)
  exact hn ⟨hyD, UniqueSequentialLimitsSpace.eq_of_tendsto hg' hh'⟩

variable [RadialMore.Pseudo X]

/-- Two continuous probes from a compact Hausdorff space to the same
target have closed coincidence set under these hypotheses. -/
theorem kTwo (hd : DimensionBound X) (hp : PFA) (hc : (𝔠 : Cardinal.{0}) = ℵ_ 2) :
    CompactTests.KTwoHausdorff X := by
  have := t1Space_of_uniqueSequentialLimitsSpace (X := X)
  refine ⟨fun K _ _ _ g h hg hh ↦ isClosed_of_closure_subset fun z hz ↦ ?_⟩
  by_contra hne
  have hmiss : z ∈ h ⁻¹' ({g z} : Set X)ᶜ := fun he ↦ hne (Eq.symm he)
  obtain ⟨D, hDz, hD, hs⟩ :=
    exists_mem_nhds_isClosed_subset ((isClosed_singleton.isOpen_compl.preimage hh).mem_nhds hmiss)
  have hm : z ∈ closure (D ∩ {a | g a = h a}) := by
    refine mem_closure_iff_nhds.mpr fun U hu ↦ ?_
    obtain ⟨y, ⟨hy, hyd⟩, hye⟩ := mem_closure_iff_nhds.mp hz _ (inter_mem hu hDz)
    exact ⟨y, hy, hyd, hye⟩
  have hsep (y) (hy : y ∈ D ∩ {a | g a = h a}) : g z ∉ closure {g y} := by
    rw [closure_singleton, mem_singleton_iff]
    exact fun he ↦ hs hy.1 ((show g y = h y from hy.2).symm.trans he.symm)
  obtain ⟨E, he, u, _, h, hsep⟩ := lifting_of_trace hp hg (agreement hd hp hc hg hh hD) hm hsep
  exact contradiction hg he h hsep

theorem kTwo_countable [h : CountableDimensionalSpace X]
    (hp : PFA) (hc : (𝔠 : Cardinal.{0}) = ℵ_ 2) : CompactTests.KTwoHausdorff X :=
  kTwo (.inr h) hp hc

theorem kTwo_finite [h : FiniteDimensionalSpace X]
    (hp : PFA) (hc : (𝔠 : Cardinal.{0}) = ℵ_ 2) : CompactTests.KTwoHausdorff X :=
  kTwo (.inl h) hp hc

end TopologyByExample.OrdinalCopies
