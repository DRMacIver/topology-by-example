/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsSelectionBaire
public import TopologyByExample.Theorems.AlphaProductsSelectionRectangle
public import TopologyByExample.Theorems.AlphaProductsSelectionSequences
public import TopologyByExample.Theorems.TinyBundle037
public import TopologyByExample.Theorems.TinyBundle063
import all TopologyByExample.Theorems.CountableWeakBases
import all TopologyByExample.Theorems.CompactHausdorffBatch3Transfers

/-!
# Open orbits of an abelian homeomorphism group

Each clopen orbit is homogeneous with an abelian homeomorphism group.
Transfer composition to this orbit and use sequential continuity of
division there. The hypotheses on the ambient space pass to clopen sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.SemitopologicalGroups

open CdhLocallyCompact HomeoGroups

variable {X : Type*} [TopologicalSpace X]

/-- Transfer multiplication on the group of homeomorphisms along evaluation
at a point. Commutativity makes both kinds of translation continuous. -/
theorem has_separate_mul [HomogeneousSpace X] [AbelianHomeomorphismGroup X] [Nonempty X] :
    ∃ _ : Group X, SeparatelyContinuousMul X := by
  classical
  let x := Classical.arbitrary X
  have : UniquelyHomogeneousSpace X := homogeneous_abelian_uniquelyHomogeneous
  let e : (X ≃ₜ X) ≃ X := Equiv.ofBijective (fun h ↦ h x)
    ⟨fun h k hk ↦ (UniquelyHomogeneousSpace.out x (k x)).unique hk rfl,
      HomogeneousSpace.out x⟩
  let : Group X := e.symm.group
  have he (a b : X) : a * b = e.symm a b := by
    change e.symm a (e (e.symm b)) = e.symm a b
    rw [e.apply_symm_apply]
  have hc (a b : X) : a * b = b * a := by
    change ((e.symm b).trans (e.symm a)) x = ((e.symm a).trans (e.symm b)) x
    rw [AbelianHomeomorphismGroup.out]
  refine ⟨inferInstance, ?_⟩
  constructor
  · intro a
    simpa only [he] using (show Continuous (fun b ↦ e.symm a b) from (e.symm a).continuous)
  · intro b
    simp_rw [fun a ↦ hc a b, he]
    exact (e.symm b).continuous

/-- Either hypothesis ensures sequential continuity of division. -/
def CechOrCountablyCompactBaire (X : Type*) [TopologicalSpace X] : Prop :=
  CechCompleteSpace X ∨ (CountablyCompactSpace X ∧ BaireSpace X ∧ T2Space X)

/-- Both alternatives pass to clopen subspaces. -/
theorem CechOrCountablyCompactBaire.clopen (h : CechOrCountablyCompactBaire X)
    {V : Set X} (hv : IsClopen V) : CechOrCountablyCompactBaire V := by
  rcases h with h | ⟨hc, hb, ht⟩
  · exact .inl (CechCompleteSpace.of_closedEmbedding hv.isClosed.isClosedEmbedding_subtypeVal)
  exact .inr ⟨isCountablyCompact_iff_countablyCompactSpace.mp
    (hc.isCountablyCompact_univ.of_isClosed_subset hv.isClosed (subset_univ _)),
    hv.isOpen.baireSpace, inferInstance⟩

/-- A homogeneous space with commuting homeomorphisms under either
completeness assumption has a group structure with sequential division. -/
theorem CechOrCountablyCompactBaire.group (h : CechOrCountablyCompactBaire X) [Nonempty X]
    [HomogeneousSpace X] [AbelianHomeomorphismGroup X] :
    ∃ _ : Group X, SeparatelyContinuousMul X ∧ SeqDivision X := by
  obtain ⟨g, hg⟩ := has_separate_mul (X := X)
  refine ⟨g, hg, ?_⟩
  rcases h with h | ⟨hc, hb, ht⟩
  · have : IsTopologicalGroup X := topological_of_cech
    exact fun _ _ _ _ ha hb ↦ ha.div' hb
  exact seqDivision_countablyCompact

variable [OpenOrbitsSpace X] [AbelianHomeomorphismGroup X]

omit [AbelianHomeomorphismGroup X] in
/-- In a space with open orbits, each orbit is also closed. -/
theorem clopen_orbit (x : X) : IsClopen (orbit x) :=
  CdhOrbits.isClopen_of_invariant fun e _ ↦ (map_mem_orbit_iff e).symm

/-- Every orbit admits translations and sequential division. -/
theorem CechOrCountablyCompactBaire.orbit_group (h : CechOrCountablyCompactBaire X) (x : X) :
    ∃ _ : Group (orbit x), SeparatelyContinuousMul (orbit x) ∧ SeqDivision (orbit x) := by
  have : Nonempty (orbit x) := ⟨x, mem_orbit_self x⟩
  have := abelianHomeomorphismGroup_of_isClopen (clopen_orbit x)
  have := CdhOrbits.homogeneous_orbit x
  exact (h.clopen (clopen_orbit x)).group

/-- It suffices to do the amalgamation inside a single open orbit. -/
theorem CechOrCountablyCompactBaire.one (h : CechOrCountablyCompactBaire X) [Space .half X] :
    Space .one X := by
  apply RadialMore.Weak.local_alphaOne
  intro x
  obtain ⟨g, _, hg⟩ := h.orbit_group x
  have : Space .half (orbit x) := of_embedding IsEmbedding.subtypeVal
  exact ⟨orbit x, (clopen_orbit x).isOpen.mem_nhds (mem_orbit_self x), hg.one⟩

/-- A sequence found in the orbit also converges in the whole space. -/
theorem CechOrCountablyCompactBaire.frechet (h : CechOrCountablyCompactBaire X) [SequentialSpace X]
    [Space .four X] : FrechetUrysohnSpace X := by
  constructor
  intro A x hx
  obtain ⟨g, _, hg⟩ := h.orbit_group x
  have : Space .four (orbit x) := of_embedding IsEmbedding.subtypeVal
  have : SequentialSpace (orbit x) := CompactHausdorff.sequentialSpace_of_isClosedEmbedding
    (clopen_orbit x).isClosed.isClosedEmbedding_subtypeVal
  have := hg.frechet
  let p : orbit x := ⟨x, mem_orbit_self x⟩
  have hp : p ∈ closure (Subtype.val ⁻¹' A) := by
    rw [IsEmbedding.subtypeVal.closure_eq_preimage_closure_image]
    refine mem_closure_iff_nhds.mpr fun U hu ↦ ?_
    obtain ⟨y, ⟨hy, hy'⟩, ha⟩ := mem_closure_iff_nhds.mp hx _
      (inter_mem hu ((clopen_orbit x).isOpen.mem_nhds p.property))
    exact ⟨y, hy, ⟨y, hy'⟩, ha, rfl⟩
  obtain ⟨s, hs, ht⟩ := mem_closure_iff_seq_limit.mp hp
  exact ⟨Subtype.val ∘ s, hs, (continuous_subtypeVal.tendsto p).comp ht⟩

end TopologyByExample.Alpha.SemitopologicalGroups
