/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
import all TopologyByExample.Spaces.CompactHausdorffBatch8Fedorchuk77
import TopologyByExample.Spaces.CompactHausdorffBatch12SuslinFedorchuk77
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CompactHausdorffDyadicTheorems
import TopologyByExample.Theorems.CompactHausdorffTransfers

/-!
# Removing convergent sequences by resolving points

Over a first-countable zero-dimensional compactum Z put a copy of an
infinite sequentially discrete compactum F at each point. At p choose a
decreasing clopen neighbourhood basis. Label the annuli by distinct
points of F. In the Watson resolution a sequence converging to a point
of the fibre over p must eventually have constant label there. Since
each label is excluded close enough to p off that fibre, the sequence
itself must eventually be constant.

Countable tightness of the fibre suffices for countable tightness of the
resolution. For each member of the basis at p choose countably many
points whose labels approximate the putative closure point. Taking a
minimal closed subspace projecting onto Z retains the countable chain
condition when Z has it.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Function Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.CompactHausdorff

open Fedorchuk77Internal

variable {Z F : Type} [TopologicalSpace Z] [TopologicalSpace F]

private theorem annular_map [T1Space Z] [FirstCountableTopology Z] [ZeroDimensionalSpace Z]
    [Infinite F] (p : Z) :
    ∃ f : Z → F, (∀ q, q ≠ p → ContinuousAt f q) ∧
      ∀ t, ∀ᶠ q in 𝓝 p, q ≠ p → f q ≠ t := by
  classical
  obtain ⟨U, hu, hb⟩ := (nhds_basis_isClopen p).exists_antitone_subbasis
  have hex (q : Z) (hq : q ≠ p) : ∃ n, q ∉ U n := by
    obtain ⟨n, -, hn⟩ := hb.toHasBasis.mem_iff.mp
      (isClosed_singleton.isOpen_compl.mem_nhds hq.symm)
    exact ⟨n, fun h ↦ hn h rfl⟩
  let d (q : Z) := if h : q ≠ p then Nat.find (hex q h) else 0
  have hd (q) (hq : q ≠ p) : q ∉ U (d q) := by
    rw [show d q = Nat.find (hex q hq) by simp [d, hq]]
    exact Nat.find_spec (hex q hq)
  have he (q) (hq : q ≠ p) (k) (hk : k < d q) : q ∈ U k := by
    by_contra hn
    apply hk.not_ge
    rw [show d q = Nat.find (hex q hq) by simp [d, hq]]
    exact Nat.find_min' (hex q hq) hn
  let e := Infinite.natEmbedding F
  refine ⟨fun q ↦ e (d q), fun q hq ↦ ?_, fun t ↦ ?_⟩
  · have hsmall : ∀ᶠ r in 𝓝 q, ∀ k < d q, r ∈ U k :=
      (eventually_all_finite (finite_Iio (d q))).mpr fun k h ↦
        (hu k).1.isOpen.mem_nhds (he q hq k h)
    refine (continuousAt_const (y := e (d q))).congr ?_
    filter_upwards [hsmall, (hu (d q)).1.isClosed.isOpen_compl.mem_nhds (hd q hq),
      isClosed_singleton.isOpen_compl.mem_nhds hq] with r hr hnr hrp
    apply congrArg e
    exact le_antisymm (le_of_not_gt fun h ↦ hd r hrp (hr _ h))
      (le_of_not_gt fun h ↦ hnr (he r hrp _ h))
  · by_cases ht : t ∈ range e
    · obtain ⟨k, rfl⟩ := ht
      filter_upwards [(hu k).1.isOpen.mem_nhds (hu k).2] with q hq
      exact fun h he ↦ hd q h (e.injective he ▸ hq)
    exact Eventually.of_forall fun q _ he ↦ ht ⟨d q, he⟩

open Classical in
private noncomputable def label (h : Z → Z → F) (p : Z) (x : Z × F) : F :=
  if x.1 = p then x.2 else h p x.1

omit [TopologicalSpace Z] [TopologicalSpace F] in
private theorem mem_resolution {h : Z → Z → F} {p : Z} {U : Set Z} {V : Set F}
    {x : Z × F} (hp : p ∈ U) :
    x ∈ resNbhd h p U V ↔ x.1 ∈ U ∧ label h p x ∈ V := by
  by_cases he : x.1 = p <;> simp [resNbhd, label, he, hp]

private theorem resolution_sequentiallyDiscrete [SequentiallyDiscreteSpace F]
    {h : Z → Z → F} (ha : ∀ p t, ∀ᶠ q in 𝓝 p, q ≠ p → h p q ≠ t) :
    @SequentiallyDiscreteSpace (Z × F) (resTop h) := by
  classical
  let : TopologicalSpace (Z × F) := resTop h
  refine ⟨fun u x ht ↦ ?_⟩
  have hl : Tendsto (label h x.1 ∘ u) atTop (𝓝 x.2) := by
    refine tendsto_nhds.mpr fun V ho hx ↦ ?_
    filter_upwards [ht.eventually (resNbhd_mem_nhds (h := h) isOpen_univ
      (mem_univ x.1) ho hx)] with n hn using ((mem_resolution (mem_univ x.1)).mp hn).2
  have hp : Tendsto (Prod.fst ∘ u) atTop (𝓝 x.1) :=
    ((continuous_fst_resTop (h := h)).tendsto x).comp ht
  filter_upwards [SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _ hl,
    hp.eventually (ha x.1 x.2)] with n hn he
  by_cases heq : (u n).1 = x.1
  · exact Prod.ext heq (by simpa [label, heq] using hn)
  exact (he heq (by simpa [label, heq] using hn)).elim

private theorem resolution_countablyTight [T1Space Z] [FirstCountableTopology Z]
    [CountablyTightSpace F] {h : Z → Z → F} (hh : ∀ p q, q ≠ p → ContinuousAt (h p) q) :
    @CountablyTightSpace (Z × F) (resTop h) := by
  classical
  let : TopologicalSpace (Z × F) := resTop h
  refine ⟨fun A x hx ↦ ?_⟩
  obtain ⟨U, hu, hb⟩ := (nhds_basis_opens x.1).exists_antitone_subbasis
  let B (n : ℕ) := A ∩ Prod.fst ⁻¹' U n
  let f := label h x.1
  have hc (n) : x.2 ∈ closure (f '' B n) := by
    refine mem_closure_iff.mpr fun V hv hy ↦ ?_
    obtain ⟨z, hz, za⟩ := mem_closure_iff.mp hx _
      (isOpen_resNbhd (h := h) (hu n).2 (hu n).1 hv) (Or.inl ⟨rfl, hy⟩)
    obtain ⟨hzu, hzf⟩ := (mem_resolution (hu n).1).mp hz
    exact ⟨f z, hzf, z, ⟨za, hzu⟩, rfl⟩
  choose D hd hcnt hcl using fun n ↦ CountablyTightSpace.out _ _ (hc n)
  choose u hu' he using fun n (d : D n) ↦ hd n d.property
  have hD (n) : Countable (D n) := (hcnt n).to_subtype
  refine ⟨⋃ n, range (u n), iUnion_subset fun n ↦ range_subset_iff.mpr fun d ↦
    (hu' n d).1, countable_iUnion fun n ↦ countable_range _, ?_⟩
  refine mem_closure_iff.mpr fun G hg hxg ↦ ?_
  obtain ⟨S, ⟨q, W, V, hw, hq, hv, rfl⟩, hm, hs⟩ :=
    (isTopologicalBasis_resTop hh).isOpen_iff.mp hg x hxg
  obtain ⟨W', V', hwo, hxw, hvo, hxv, hsub⟩ := resNbhd_open_refinement hh hw hq hv hm
  obtain ⟨n, -, hn⟩ := hb.toHasBasis.mem_iff.mp (hwo.mem_nhds hxw)
  obtain ⟨d, hdv, hdd⟩ := mem_closure_iff.mp (hcl n) _ hvo hxv
  let i : D n := ⟨d, hdd⟩
  refine ⟨u n i, hs (hsub ((mem_resolution hxw).mpr ⟨hn (hu' n i).2, ?_⟩)),
    mem_iUnion.mpr ⟨n, mem_range_self i⟩⟩
  change f (u n i) ∈ V'
  rw [he n i]
  exact hdv

/-- Let Z be a nonseparable ccc compactum that is first countable and
zero-dimensional, and F an infinite zero-dimensional compactum of countable
tightness without nontrivial convergent sequences, both of size at most 𝔠.
A minimal closed subspace of a resolution of Z by F, mapping onto Z, is a
nonseparable ccc zero-dimensional compactum of size at most 𝔠. It has countable
tightness and no nontrivial convergent sequence. -/
public theorem exists_countablyTight_resolution [CompactSpace Z] [T2Space Z]
    [FirstCountableTopology Z] [ZeroDimensionalSpace Z]
    [CompactSpace F] [T2Space F] [CountablyTightSpace F] [ZeroDimensionalSpace F] [Infinite F]
    (hz : ¬ SeparableSpace Z)
    (hw : ∀ S : Set (Set Z), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) (hc : #Z ≤ 𝔠) (hf : #F ≤ 𝔠)
    (hn : ¬ HasNontrivialConvergentSequence F) :
    ∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧ T2Space X ∧ #X ≤ 𝔠 ∧
      ¬ SeparableSpace X ∧
      (∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
        S.Countable) ∧ CountablyTightSpace X ∧ ¬ HasNontrivialConvergentSequence X ∧
      ZeroDimensionalSpace X := by
  choose h hh ha using fun p : Z ↦ annular_map (F := F) p
  let : TopologicalSpace (Z × F) := resTop h
  have : CompactSpace (Z × F) := compactSpace_resTop hh
  have : T2Space (Z × F) := t2Space_resTop
  have : ZeroDimensionalSpace (Z × F) := zeroDimensional_resTop hh
  have : CountablyTightSpace (Z × F) := resolution_countablyTight hh
  have := not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete hn
  have : SequentiallyDiscreteSpace (Z × F) := resolution_sequentiallyDiscrete ha
  have hp := continuous_fst_resTop (h := h)
  obtain ⟨K, hk, hs, hm⟩ := exists_minimal_closed_surj hp Prod.fst_surjective
  have hsur : Surjective (fun x : K ↦ x.val.1) := by
    intro p
    obtain ⟨x, hx, he⟩ := (show p ∈ Prod.fst '' K by rw [hs]; trivial)
    exact ⟨⟨x, hx⟩, he⟩
  refine ⟨K, inferInstance, isCompact_iff_compactSpace.mp hk.isCompact, inferInstance,
    (mk_le_of_injective (Subtype.val_injective (p := (· ∈ K)))).trans
      (cardinalityAtMostContinuum_prod hc hf),
    not_separable_of_continuous_surj (hp.comp continuous_subtypeVal) hsur hz,
    ccc_of_irreducible_surj hp hk hs hm hw, countablyTight_of_isEmbedding .subtypeVal,
    ?_, zeroDimensionalSpace_of_isInducing .subtypeVal⟩
  rintro ⟨⟨u, t, hi, ht⟩⟩
  exact sequentiallyDiscrete_not_hasNontrivialConvergentSequence (X := Z × F)
    ⟨⟨Subtype.val ∘ u, t.val, Subtype.val_injective.comp hi,
      (continuous_subtypeVal.tendsto t).comp ht⟩⟩

end TopologyByExample.CompactHausdorff
