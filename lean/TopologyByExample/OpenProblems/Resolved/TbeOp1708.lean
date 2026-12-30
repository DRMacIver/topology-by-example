/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70
public import TopologyByExample.Axioms.SetTheoryFoundation
import TopologyByExample.OpenProblems.Resolved.Expansion
import TopologyByExample.OpenProblems.Resolved.LocallyCountable
import TopologyByExample.OpenProblems.Resolved.Stationary
import TopologyByExample.Theorems.CozeroComplements
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.LocalCountabilityImplications
import TopologyByExample.Theorems.LocalToGlobal
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.TinyBundle025
import TopologyByExample.Theorems.WeissCountablyCompact

/-!
# Perfectly normal manifolds under Martin's axiom

For Rudin's metrization theorem we use the discrete partition theorem in
the one-point compactification, then the component argument of Alster and
Zenor for locally connected, locally compact perfectly normal spaces.
Pressing down on a sequence of boundary points forces a countable atlas.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Topology TopologicalSpace Filter Order
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.TbeOp1708

open SetTheory CountableStationary Opit2Ch57To70

variable {X : Type} [TopologicalSpace X] [PerfectlyNormalSpace X]

private theorem tight [FirstCountableTopology X] (h : MartinsAxiomKappa ℵ₁) :
    CountablyTightSpace (OnePoint X) := by
  have ht : CountablyTightSpace X := CompactHausdorff.sequential_countablyTight
  refine countablyTightSpace_onePoint_iff.mpr fun S hs ↦ ?_
  have hcc : IsCountablyCompact (closure S) := by
    apply IsCountablyCompact.of_seq_clusterPt
    intro u hu
    choose C hc hc' he using fun n : {i | u i ∈ closure S} ↦ ht.out _ _ n.property
    let T := ⋃ i, C i
    have hk := hs T (iUnion_subset hc) (countable_iUnion hc')
    have hu' : ∀ᶠ i in atTop, u i ∈ closure T :=
      hu.mono fun i hi ↦ closure_mono (subset_iUnion C ⟨i, hi⟩) (he _)
    obtain ⟨x, hx, hx'⟩ := hk.isCountablyCompact.seq_clusterPt u hu'
    exact ⟨x, closure_mono (iUnion_subset hc) hx, hx'⟩
  have : CountablyCompactSpace (closure S) := isCountablyCompact_iff_countablyCompactSpace.mp hcc
  exact isCompact_iff_compactSpace.mpr
    (compactSpace_of_countablyCompact_perfectlyNormal_of_maAlephOne h)

variable [T2Space X] [LocallyCompactSpace X]

/-- Compact boundaries keep the components of small neighbourhoods apart. -/
private theorem expand {D : Set X} (hc : IsClosed D) (hd : IsDiscrete D) :
    ∃ V : ℕ → Set X, (∀ n, IsOpen (V n) ∧ D ⊆ V n) ∧
      ∀ x ∈ D, ∃ n, ∀ y ∈ D, y ∈ connectedComponentIn (V n) x → y = x := by
  obtain ⟨f, hf, he⟩ := isZeroSet_of_closed_perfectlyNormal hc
  obtain ⟨B, hb, hb'⟩ := (nhds_basis_opens (0 : ℝ)).exists_antitone_subbasis
  let V (n) := f ⁻¹' B n
  have hv (n) : IsOpen (V n) ∧ D ⊆ V n := by
    refine ⟨(hb n).2.preimage hf, ?_⟩
    rw [← he]
    exact preimage_mono (singleton_subset_iff.mpr (hb n).1)
  refine ⟨V, hv, fun x hx ↦ ?_⟩
  obtain ⟨U, hu, hdU⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd x hx
  have hxU : x ∈ U := (show x ∈ U ∩ D from hdU.symm ▸ mem_singleton _).1
  obtain ⟨K, hk, hi, hs⟩ := exists_compact_subset hu hxU
  have hloc (y) (hy : y ∈ K) (hy' : y ∈ D) : y = x :=
    show y ∈ ({x} : Set X) from hdU ▸ (show y ∈ U ∩ D from ⟨hs hy, hy'⟩)
  have hzero : (0 : ℝ) ∉ f '' (K \ interior K) := by
    rintro ⟨y, ⟨hk', hn⟩, hy⟩
    have hyd : y ∈ D := by rw [← he]; exact hy
    exact hn ((hloc y hk' hyd).symm ▸ hi)
  have hm := ((hk.diff isOpen_interior).image hf).isClosed.isOpen_compl.mem_nhds hzero
  obtain ⟨n, -, hn⟩ := hb'.toHasBasis.mem_iff.mp hm
  refine ⟨n, fun y hy hym ↦ hloc y ?_ hy⟩
  apply interior_subset (s := K)
  refine isPreconnected_connectedComponentIn.subset_of_closure_inter_subset isOpen_interior
    ⟨x, mem_connectedComponentIn ((hv n).2 hx), hi⟩ ?_ hym
  intro z hz
  by_contra he'
  exact hn (show f z ∈ B n from connectedComponentIn_subset (V n) x hz.2)
    ⟨z, ⟨closure_minimal interior_subset hk.isClosed hz.1, he'⟩, rfl⟩

variable [LocallyConnectedSpace X] [FirstCountableTopology X]

/-- A stationary part of a right-separated sequence has disjoint open neighbourhoods. -/
private theorem separate (h : MartinsAxiomKappa ℵ₁) (x : OmegaOne → X)
    (U : OmegaOne → Set X) (ho : ∀ i, IsOpen (U i)) (hx : ∀ i, x i ∈ U i)
    (ha : ∀ i j, i < j → x j ∉ U i) :
    ∃ (S : Set OmegaOne) (G : OmegaOne → Set X), IsStationary S ∧
      (∀ i ∈ S, IsOpen (G i) ∧ x i ∈ G i) ∧ S.PairwiseDisjoint G := by
  classical
  let e : X → OnePoint X := (↑)
  have : CountablyTightSpace (OnePoint X) := tight h
  obtain ⟨V, c, hv, hsep⟩ := LocallyCountable.exists_discrete_partition
    (S := univ) (w := e ∘ x) (W := fun i ↦ e '' U i)
    h (fun n ↦ Expansion.countablyTightSpace_pow n)
    (fun i _ ↦ OnePoint.isOpenMap_coe _ (ho i))
    (fun i _ ↦ mem_image_of_mem e (hx i)) (fun i _ ↦ (OmegaOne.countable_Iic i).mono
      fun j hj ↦ le_of_not_gt fun hij ↦ ha i j hij
        (OnePoint.coe_injective.mem_set_image.mp hj.2))
  obtain ⟨k, hk⟩ := exists_fiber IsStationary.univ c (to_countable _)
  let A := {i ∈ univ | c i = k}
  have hd : IsDiscrete (x '' A) := by
    refine isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_
    rintro _ ⟨i, hi, rfl⟩
    refine ⟨e ⁻¹' V i, (hv i trivial).1.preimage OnePoint.continuous_coe,
      Subset.antisymm ?_ (singleton_subset_iff.mpr ⟨(hv i trivial).2, i, hi, rfl⟩)⟩
    rintro _ ⟨hz, j, hj, rfl⟩
    by_cases hij : i = j
    · exact congrArg x hij.symm
    exact (hsep i trivial j trivial hij (hi.2.trans hj.2.symm) hz).elim
  obtain ⟨O, F, hO, hF, he⟩ := hd.isLocallyClosed
  obtain ⟨W, hw, hw'⟩ := hO.isClosed_compl.isGδ.eq_iInter_nat
  have hcov : O = ⋃ n, (W n)ᶜ := by rw [← compl_iInter, ← hw', compl_compl]
  rw [hcov, iUnion_inter] at he
  let D (n) := (W n)ᶜ ∩ F
  have hf (i) (hi : i ∈ A) : ∃ n, x i ∈ D n :=
    mem_iUnion.mp (he ▸ (show x i ∈ x '' A from ⟨i, hi, rfl⟩))
  choose! f hf using hf
  obtain ⟨n, hn⟩ := exists_fiber hk f (to_countable _)
  let T := {i ∈ A | f i = n}
  have ht (i) (hi : i ∈ T) : x i ∈ D n := hi.2 ▸ hf i hi.1
  have hsub : D n ⊆ x '' A := he.symm ▸ subset_iUnion D n
  obtain ⟨B, hb, he'⟩ := expand ((hw n).isClosed_compl.inter hF) (hd.mono hsub)
  choose! g hg using fun i (hi : i ∈ T) ↦ he' (x i) (ht i hi)
  obtain ⟨m, hm⟩ := exists_fiber hn g (to_countable _)
  refine ⟨_, fun i ↦ connectedComponentIn (B m) (x i), hm, fun i hi ↦
    ⟨(hb m).1.connectedComponentIn, mem_connectedComponentIn ((hb m).2 (ht i hi.1))⟩, ?_⟩
  intro i hi j hj hij
  refine disjoint_left.mpr fun z hzi hzj ↦ ?_
  have hmem : x j ∈ connectedComponentIn (B m) (x i) := by
    rw [connectedComponentIn_eq hzi, ← connectedComponentIn_eq hzj]
    exact mem_connectedComponentIn ((hb m).2 (ht j hj.1))
  rw [← hi.2] at hmem
  have heq := hg i hi.1 _ (ht j hj.1) hmem
  rcases hij.lt_or_gt with hlt | hlt
  · exact ha i j hlt (heq.symm ▸ hx i)
  · exact ha j i hlt (heq ▸ hx j)

/-- Grow an atlas from the boundary of the union of earlier charts. -/
private theorem lindelof [ConnectedSpace X] (h : MartinsAxiomKappa ℵ₁)
    (U : X → Set X) (ho : ∀ x, IsOpen (U x)) (hx : ∀ x, x ∈ U x)
    (hs : ∀ x, SecondCountableTopology (U x)) : LindelofSpace X := by
  classical
  by_contra hn
  have step (i : OmegaOne) (f : ∀ j < i, X) :
      ∃ x, x ∉ (⋃ j : Iio i, U (f j j.property)) ∧
        (⊥ < i → x ∈ closure (⋃ j : Iio i, U (f j j.property))) := by
    let A := ⋃ j : Iio i, U (f j j.property)
    have : Countable (Iio i) := (OmegaOne.countable_Iio i).to_subtype
    have hl : IsLindelof A := isLindelof_iUnion fun j ↦ by
      have := hs (f j j.property)
      exact IsLindelof.of_coe
    by_cases ha : A.Nonempty
    · have hc : ¬ IsClosed A := by
        intro hc
        have he := IsClopen.eq_univ (s := A) ⟨hc, isOpen_iUnion fun _ ↦ ho _⟩ ha
        exact hn (isLindelof_univ_iff.mp (he ▸ hl))
      obtain ⟨x, hx', hn'⟩ := not_subset.mp (mt isClosed_of_closure_subset hc)
      exact ⟨x, hn', fun _ ↦ hx'⟩
    obtain ⟨x⟩ := (inferInstance : Nonempty X)
    exact ⟨x, fun h' ↦ ha ⟨_, h'⟩, fun hi ↦
      (ha ⟨_, mem_iUnion.mpr ⟨⟨⊥, hi⟩, hx _⟩⟩).elim⟩
  choose next hn' using step
  let x : OmegaOne → X := wellFounded_lt.fix next
  have hbound (i : OmegaOne) : x i ∉ (⋃ j : Iio i, U (x j)) ∧
      (⊥ < i → x i ∈ closure (⋃ j : Iio i, U (x j))) := by
    have he : x i = next i (fun j _ ↦ x j) := wellFounded_lt.fix_eq _ i
    rw [he]
    exact hn' i (fun j _ ↦ x j)
  obtain ⟨S, G, hstat, hg, hdis⟩ := separate h x (U ∘ x) (fun i ↦ ho _) (fun i ↦ hx _)
    fun i j hij hu ↦ (hbound j).1 (mem_iUnion.mpr ⟨⟨i, hij⟩, hu⟩)
  have ht : IsStationary (S ∩ Ioi ⊥) := fun C hC ↦ by
    obtain ⟨i, hi, hc, hg'⟩ := hstat (hC.inter cof_ne (isClub_Ioi ⊥))
    exact ⟨i, ⟨hi, hg'⟩, hc⟩
  have hit (i) (hi : i ∈ S ∩ Ioi ⊥) : ∃ j < i, (G i ∩ U (x j)).Nonempty := by
    obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp ((hbound i).2 hi.2) _ (hg i hi.1).1 (hg i hi.1).2
    obtain ⟨j, hj⟩ := mem_iUnion.mp hy'
    exact ⟨j, j.property, y, hy, hj⟩
  choose! r hr hr' using hit
  obtain ⟨j, hj⟩ := exists_isStationary_preimage_singleton cof_ne ht hr
  let T := {i ∈ S ∩ Ioi ⊥ | r i = j}
  have := hs (x j)
  obtain ⟨D, hd, _, hD⟩ := exists_countable_dense_subset (U (x j))
  have hitD (i : T) : ∃ y : D, y.val ∈ G i := by
    have hm : (G i ∩ U (x j)).Nonempty := i.property.2 ▸ hr' i.val i.property.1
    obtain ⟨z, hz, hz'⟩ := hm
    obtain ⟨w, hw, hw'⟩ := mem_closure_iff.mp (hD hz') _ (hg _ i.property.1.1).1 hz
    exact ⟨⟨w, hw'⟩, hw⟩
  choose y hy using hitD
  have : Countable D := hd.to_subtype
  have hinj : Function.Injective y := by
    intro i k he
    apply Subtype.ext
    by_contra hne
    exact disjoint_left.mp (hdis i.property.1.1 k.property.1.1 hne) (hy i)
      (show (y i).val ∈ G k by rw [he]; exact hy k)
  exact not_countable_of_isStationary hj (countable_coe_iff.mp hinj.countable)

/-- Under Martin's axiom at ℵ₁, a perfectly normal manifold cannot have a
Dowker square (TBE-OP-1708). -/
public theorem disproved (h : MartinsAxiomKappa ℵ₁) :
    ¬ GalwayPerfectlyNormalManifoldDowkerSquare := by
  rintro ⟨n, M, t, -, ⟨ht, hc, hcharts⟩, hp, hd⟩
  choose U ho hx he using hcharts
  have hs (x) : SecondCountableTopology (U x) :=
    (he x).some.isEmbedding.secondCountableTopology
  have : LocallySecondCountableSpace M := ⟨fun x ↦ ⟨U x, (ho x).mem_nhds (hx x), hs x⟩⟩
  have : FirstCountableTopology M := LocallySecondCountableSpace.firstCountable
  have : WeaklyLocallyCompactSpace M := by
    refine ⟨fun x ↦ ?_⟩
    have : LocallyCompactSpace (U x) := (he x).some.locallyCompactSpace_iff.mpr inferInstance
    obtain ⟨K, hk, hm⟩ := exists_compact_mem_nhds (⟨x, hx x⟩ : U x)
    exact ⟨_, hk.image continuous_subtypeVal,
      (ho x).isOpenEmbedding_subtypeVal.isOpenMap.image_mem_nhds hm⟩
  have : LocallyConnectedSpace M := by
    refine locallyConnectedSpace_iff_subsets_isOpen_isConnected.mpr fun x S hS ↦ ?_
    have : LocallyConnectedSpace (U x) :=
      (he x).some.symm.isQuotientMap.isCoinducing.locallyConnectedSpace
    obtain ⟨V, hv, hv', hvx, hv''⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp
      this ⟨x, hx x⟩ _ (continuous_subtypeVal.continuousAt hS)
    exact ⟨_, image_subset_iff.mpr hv, (ho x).isOpenEmbedding_subtypeVal.isOpenMap _ hv',
      mem_image_of_mem Subtype.val hvx, hv''.image _ continuous_subtypeVal.continuousOn⟩
  have := lindelof h U ho hx hs
  have : SecondCountableTopology M := LocallySecondCountableSpace.secondCountable
  have : ParacompactSpace (M × M) := paracompactSpace_of_regularSpace_of_lindelofSpace
  exact hd.2.2 inferInstance

end TopologyByExample.OpenProblems.Resolved.TbeOp1708
