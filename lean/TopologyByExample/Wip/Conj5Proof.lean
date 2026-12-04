/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactBiconnectedObstructions
public import Mathlib.Topology.UrysohnsLemma
public import Mathlib.Topology.Baire.CompleteMetrizable
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Data.Set.Card

/-!
# Structural obstructions and dichotomy for Conjecture 5

This file extends `TopologyByExample.Theorems.CompactBiconnectedObstructions` with ZFC
structural theorems advancing Conjecture 5 (whether every completely metrizable,
biconnected space without a dispersion point has at most one point).

## Main results

* `not_exists_compact_mem_nhds_of_t2_nontrivial_biconnected`:
  every nontrivial Hausdorff biconnected space is nowhere locally compact.
* `subsingleton_of_baire_t2_biconnected_exists_open_sigmaCompact`:
  no nontrivial Baire Hausdorff biconnected space contains a nonempty open set covered by
  countably many compact sets.
* `subsingleton_setOf_not_hasTotallyDisconnectedClosedNhds_of_t3_biconnected`:
  in a regular biconnected space, at most one point fails to have a totally disconnected
  closed neighbourhood.
* `exists_open_locallyTotallyDisconnected_of_t3_nontrivial_biconnected_not_dispersion`:
  any nontrivial regular biconnected space without a dispersion point has a nonempty open
  subspace (either the whole space or the complement of a single point) that is still
  nontrivial, biconnected, dispersion-free, and locally totally disconnected (preserving
  complete metrizability and Polishness).
* `exists_nontrivial_preconnected_of_finite_hits_clopen`:
  if a finite subset `F` of a space `A` meets every nonempty clopen subset of `A` and
  `Fᶜ` is nonempty, then `A` contains a nondegenerate connected subset.
* `not_connected_union_two_closed_totallyDisconnected_finite_inter`:
  no nontrivial connected T₁ space is the union of two closed totally disconnected subsets
  with finite intersection.
* `eq_biUnion_quasiComponent_of_compact_hits_clopen`:
  if a compact subset `F` meets every nonempty clopen subset of `A`, then every point of
  `A` lies in the quasi-component of some point of `F`.
* `isPreconnected_of_countable_compl_of_not_split_clopen`:
  in a normal space, a closed set with countable complement that is not split by any
  clopen set is preconnected.
* `exists_shell_not_clopen_separable_of_disconnected_iInter_clopen`:
  in a normal space, if a decreasing intersection of clopen sets is disconnected yet not
  split by any clopen set of the ambient space, then arbitrarily late clopen shells fail
  to separate two disjoint closed subsets by a clopen set.
* `exists_common_dispersionPoint_of_inter_finite_biconnected`:
  in a T₁ biconnected space, any two nondegenerate preconnected subsets with finite
  intersection share a common dispersion point in their intersection.
* `polish_biconnected_not_dispersion_dichotomy`:
  every nontrivial Polish biconnected space without a dispersion point yields either
  (1) a totally disconnected Polish subspace with a countably infinite closed proper subset
  meeting every nonempty clopen subset, or
  (2) a closed nontrivial Polish biconnected dispersion-free subspace admitting a countably
  infinite closed subset whose complement is totally disconnected.
* `widelyConnected_polish_biconnected_union_two_closed_totallyDisconnected`:
  any nontrivial Polish widely-connected biconnected space has no dispersion point and
  decomposes as the union of two closed totally disconnected subsets with countably
  infinite intersection.
* `not_exists_disjoint_small_transversals_of_polish_biconnected`:
  in a nontrivial Polish biconnected space, no two disjoint nondegenerate subsets of
  cardinality strictly less than continuum can both meet every countable closed separator.

This file was written by Gemini (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace Cardinal Ordinal Filter

namespace TopologyByExample

section NowhereLocallyCompact

variable {X : Type*} [TopologicalSpace X]

/-- Every nontrivial Hausdorff biconnected space is nowhere locally compact: no point
admits a compact neighbourhood. -/
theorem not_exists_compact_mem_nhds_of_t2_nontrivial_biconnected [T2Space X] [Nontrivial X]
    [BiconnectedSpace X] (x : X) : ¬∃ K : Set X, IsCompact K ∧ K ∈ 𝓝 x := by
  rintro ⟨K, hKc, hKx⟩
  have : PreconnectedSpace X := BiconnectedSpace.toPreconnectedSpace
  have hKtd : IsTotallyDisconnected K :=
    isTotallyDisconnected_of_isCompact_of_biconnectedSpace hKc
  let : CompactSpace K := isCompact_iff_compactSpace.mp hKc
  let : TotallyDisconnectedSpace K := totallyDisconnectedSpace_subtype_iff.mpr hKtd
  have hxK : x ∈ K := mem_of_mem_nhds hKx
  have hxint : x ∈ interior K := mem_interior_iff_mem_nhds.mpr hKx
  let x' : K := ⟨x, hxK⟩
  have hopen_int : IsOpen (((↑) : K → X) ⁻¹' interior K) :=
    isOpen_interior.preimage continuous_subtypeVal
  obtain ⟨U, hUclop, hx'U, hUint⟩ := exists_clopen_of_closed_subset_open
    (isClosed_singleton : IsClosed ({x'} : Set K)) hopen_int
    (singleton_subset_iff.mpr hxint)
  let V : Set X := ((↑) : K → X) '' U
  have hVsub : V ⊆ interior K := by
    rintro z ⟨w, hwU, rfl⟩
    exact hUint hwU
  have hVclosed : IsClosed V :=
    (hKc.isClosed.isClosedEmbedding_subtypeVal.isClosed_iff_image_isClosed).mp hUclop.isClosed
  have hVopen : IsOpen V := by
    obtain ⟨W, hWopen, hWU⟩ := isOpen_induced_iff.mp hUclop.isOpen
    have hVeq : V = W ∩ interior K := by
      ext z
      constructor
      · rintro ⟨w, hwU, rfl⟩
        refine ⟨?_, hUint hwU⟩
        have : w ∈ ((↑) : K → X) ⁻¹' W := hWU.symm ▸ hwU
        exact this
      · rintro ⟨hzW, hzint⟩
        have hzK : z ∈ K := interior_subset hzint
        refine ⟨⟨z, hzK⟩, ?_, rfl⟩
        rw [← hWU]
        exact hzW
    rw [hVeq]
    exact hWopen.inter isOpen_interior
  have hVx : x ∈ V := ⟨x', hx'U rfl, rfl⟩
  have hVuniv : V = Set.univ := IsClopen.eq_univ ⟨hVclosed, hVopen⟩ ⟨x, hVx⟩
  have hKuniv : K = Set.univ := Set.univ_subset_iff.mp (hVuniv ▸ hVsub.trans interior_subset)
  have : CompactSpace X := ⟨hKuniv ▸ hKc⟩
  exact not_subsingleton X subsingleton_of_compactSpace_of_t2Space_of_biconnectedSpace

/-- A Baire Hausdorff biconnected space with a nonempty open set covered by countably many
compact sets has at most one point. -/
theorem subsingleton_of_baire_t2_biconnected_exists_open_sigmaCompact [BaireSpace X] [T2Space X]
    [BiconnectedSpace X] {U : Set X} (hUopen : IsOpen U) (hUne : U.Nonempty)
    {K : ℕ → Set X} (hK : ∀ n, IsCompact (K n)) (hcov : U ⊆ ⋃ n, K n) :
    Subsingleton X := by
  by_contra hns
  have : Nontrivial X := not_subsingleton_iff_nontrivial.mp hns
  have hopen_compl : ∀ n, IsOpen (K n)ᶜ := fun n ↦ (hK n).isClosed.isOpen_compl
  have hdense_compl : ∀ n, Dense (K n)ᶜ := fun n ↦ by
    rw [dense_iff_inter_open]
    intro W hWo hWne
    by_contra hempty
    rw [Set.not_nonempty_iff_eq_empty] at hempty
    obtain ⟨x, hxW⟩ := hWne
    have hWK : W ⊆ K n := fun z hzW ↦ by
      by_contra hzK
      have : z ∈ W ∩ (K n)ᶜ := ⟨hzW, hzK⟩
      rwa [hempty] at this
    exact not_exists_compact_mem_nhds_of_t2_nontrivial_biconnected x
      ⟨K n, hK n, Filter.mem_of_superset (hWo.mem_nhds hxW) hWK⟩
  have hdense_inter : Dense (⋂ n, (K n)ᶜ) := dense_iInter_of_isOpen_nat hopen_compl hdense_compl
  obtain ⟨x, hxU, hxinter⟩ := dense_iff_inter_open.mp hdense_inter U hUopen hUne
  obtain ⟨n, hxn⟩ := mem_iUnion.mp (hcov hxU)
  exact (mem_iInter.mp hxinter n) hxn

end NowhereLocallyCompact

section LocalTotalDisconnectedness

variable {X : Type*} [TopologicalSpace X]

/-- A point has a totally disconnected closed neighbourhood. -/
def HasTotallyDisconnectedClosedNhds (x : X) : Prop :=
  ∃ F : Set X, IsClosed F ∧ F ∈ 𝓝 x ∧ IsTotallyDisconnected F

/-- In a regular biconnected space, at most one point fails to have a totally disconnected
closed neighbourhood. -/
theorem subsingleton_setOf_not_hasTotallyDisconnectedClosedNhds_of_t3_biconnected
    [T3Space X] [BiconnectedSpace X] :
    {x : X | ¬HasTotallyDisconnectedClosedNhds x}.Subsingleton := by
  intro x hx y hy
  by_contra hxy
  obtain ⟨U, V, hU, hV, hxU, hyV, hUV⟩ := t2_separation hxy
  obtain ⟨F, hFx, hFc, hFU⟩ := exists_mem_nhds_isClosed_subset (hU.mem_nhds hxU)
  obtain ⟨G, hGy, hGc, hGV⟩ := exists_mem_nhds_isClosed_subset (hV.mem_nhds hyV)
  have hFnot : ¬IsTotallyDisconnected F := fun htd ↦ hx ⟨F, hFc, hFx, htd⟩
  have hGnot : ¬IsTotallyDisconnected G := fun htd ↦ hy ⟨G, hGc, hGy, htd⟩
  rw [IsTotallyDisconnected] at hFnot hGnot
  push Not at hFnot hGnot
  obtain ⟨A, hAF, hAc, hAn⟩ := hFnot
  obtain ⟨B, hBG, hBc, hBn⟩ := hGnot
  have hdisj : Disjoint A B := hUV.mono (hAF.trans hFU) (hBG.trans hGV)
  exact (BiconnectedSpace.subsingleton_or_subsingleton hAc hBc hdisj).elim
    hAn.not_subsingleton hBn.not_subsingleton

/-- If a point `p₀` in a regular biconnected space has no totally disconnected closed
neighbourhood, then every closed set avoiding `p₀` is totally disconnected. -/
theorem isTotallyDisconnected_of_isClosed_notMem_of_not_hasTotallyDisconnectedClosedNhds
    [T3Space X] [BiconnectedSpace X] {p₀ : X}
    (hp₀ : ¬HasTotallyDisconnectedClosedNhds p₀) {F : Set X} (hFc : IsClosed F) (hp₀F : p₀ ∉ F) :
    IsTotallyDisconnected F := by
  by_contra hFnot
  obtain ⟨G, hGp₀, hGc, hGF⟩ := exists_mem_nhds_isClosed_subset (hFc.isOpen_compl.mem_nhds hp₀F)
  have hGnot : ¬IsTotallyDisconnected G := fun htd ↦ hp₀ ⟨G, hGc, hGp₀, htd⟩
  rw [IsTotallyDisconnected] at hFnot hGnot
  push Not at hFnot hGnot
  obtain ⟨A, hAF, hAc, hAn⟩ := hFnot
  obtain ⟨B, hBG, hBc, hBn⟩ := hGnot
  have hdisj : Disjoint A B := Set.disjoint_left.mpr fun z hzA hzB ↦ hGF (hBG hzB) (hAF hzA)
  exact (BiconnectedSpace.subsingleton_or_subsingleton hAc hBc hdisj).elim
    hAn.not_subsingleton hBn.not_subsingleton

/-- Any nontrivial regular biconnected space without a dispersion point has a nonempty open
subspace (either the whole space or the complement of a single point) that is still
nontrivial, biconnected, dispersion-free, and locally totally disconnected (every point
has a totally disconnected closed neighbourhood). -/
theorem exists_open_locallyTotallyDisconnected_of_t3_nontrivial_biconnected_not_dispersion
    [T3Space X] [Nontrivial X] [BiconnectedSpace X] (hnd : ¬HasDispersionPoint X) :
    ∃ O : Set X, IsOpen O ∧ Nontrivial O ∧ BiconnectedSpace O ∧ ¬HasDispersionPoint O ∧
      ∀ x : O, HasTotallyDisconnectedClosedNhds x := by
  by_cases hall : ∀ x : X, HasTotallyDisconnectedClosedNhds x
  · refine ⟨Set.univ, isOpen_univ, Set.nontrivial_univ.coe_sort,
      biconnectedSpace_of_isPreconnected
        (by have := BiconnectedSpace.toPreconnectedSpace (X := X); exact isPreconnected_univ),
      fun hd ↦ hnd (hasDispersionPoint_of_homeomorph (Homeomorph.Set.univ X) hd), ?_⟩
    intro ⟨x, _⟩
    obtain ⟨F, hFc, hFx, hFtd⟩ := hall x
    refine ⟨Subtype.val ⁻¹' F, hFc.preimage continuous_subtypeVal,
      continuous_subtypeVal.continuousAt.preimage_mem_nhds hFx, ?_⟩
    intro s hs hsc a ha b hb
    exact Subtype.ext (hFtd (Subtype.val '' s) (image_subset_iff.mpr hs)
      (hsc.image Subtype.val continuous_subtypeVal.continuousOn)
      (mem_image_of_mem _ ha) (mem_image_of_mem _ hb))
  · push Not at hall
    obtain ⟨p₀, hp₀⟩ := hall
    have : PreconnectedSpace X := BiconnectedSpace.toPreconnectedSpace
    have : Infinite X := infinite_of_t1_nontrivial_preconnected
    have hconn : IsPreconnected ({p₀}ᶜ : Set X) :=
      isPreconnected_compl_singleton_of_biconnected_not_dispersion hnd p₀
    have hnd' : ¬HasDispersionPoint ({p₀}ᶜ : Set X) :=
      not_hasDispersionPoint_compl_singleton_of_biconnected_not_dispersion hnd p₀
    have hinf : ({p₀}ᶜ : Set X).Infinite := (Set.finite_singleton p₀).infinite_compl
    have hnontriv : Nontrivial ({p₀}ᶜ : Set X) := hinf.nontrivial.coe_sort
    refine ⟨{p₀}ᶜ, isClosed_singleton.isOpen_compl, hnontriv,
      biconnectedSpace_of_isPreconnected hconn, hnd', ?_⟩
    intro ⟨x, hxp₀⟩
    obtain ⟨F, hFx, hFc, hFcompl⟩ :=
      exists_mem_nhds_isClosed_subset (isClosed_singleton.isOpen_compl.mem_nhds hxp₀)
    have hp₀F : p₀ ∉ F := fun h ↦ hFcompl h rfl
    have hFtd : IsTotallyDisconnected F :=
      isTotallyDisconnected_of_isClosed_notMem_of_not_hasTotallyDisconnectedClosedNhds
        hp₀ hFc hp₀F
    refine ⟨Subtype.val ⁻¹' F, hFc.preimage continuous_subtypeVal,
      continuous_subtypeVal.continuousAt.preimage_mem_nhds hFx, ?_⟩
    intro s hs hsc a ha b hb
    exact Subtype.ext (hFtd (Subtype.val '' s) (image_subset_iff.mpr hs)
      (hsc.image Subtype.val continuous_subtypeVal.continuousOn)
      (mem_image_of_mem _ ha) (mem_image_of_mem _ hb))

end LocalTotalDisconnectedness

section QuasiComponentsAndClopenHitting

variable {X : Type*} [TopologicalSpace X]

/-- The quasi-component of `x` in `X`: the intersection of all clopen sets containing `x`. -/
def quasiComponent (x : X) : Set X :=
  ⋂ (U : Set X) (_ : IsClopen U) (_ : x ∈ U), U

theorem mem_quasiComponent_self (x : X) : x ∈ quasiComponent x := by
  simp only [quasiComponent, mem_iInter]
  exact fun _ _ hx ↦ hx

theorem isClosed_quasiComponent (x : X) : IsClosed (quasiComponent x) :=
  isClosed_iInter fun _ ↦ isClosed_iInter fun hU ↦ isClosed_iInter fun _ ↦ hU.isClosed

theorem quasiComponent_subset_of_isClopen {x : X} {U : Set X} (hU : IsClopen U) (hxU : x ∈ U) :
    quasiComponent x ⊆ U := by
  intro y hy
  simp only [quasiComponent, mem_iInter] at hy
  exact hy U hU hxU

theorem quasiComponent_eq_of_mem {x y : X} (hy : y ∈ quasiComponent x) :
    quasiComponent y = quasiComponent x := by
  ext z
  simp only [quasiComponent, mem_iInter] at hy ⊢
  constructor
  · intro hz U hU hxU
    exact hz U hU (hy U hU hxU)
  · intro hz U hU hyU
    by_contra hzU
    have hxU : x ∈ U := by
      by_contra hxU'
      exact hy Uᶜ hU.compl hxU' hyU
    exact hzU (hz U hU hxU)

/-- Every clopen quasi-component is preconnected. -/
theorem isPreconnected_of_isClopen_quasiComponent {x : X} (hclop : IsClopen (quasiComponent x)) :
    IsPreconnected (quasiComponent x) := by
  rw [isPreconnected_iff_subset_of_disjoint_closed]
  intro A B hA hB hcov hdisj
  have hQ_sub : quasiComponent x ∩ A ⊆ A := inter_subset_right
  have hQA_closed : IsClosed (quasiComponent x ∩ A) := hclop.isClosed.inter hA
  have hQB_closed : IsClosed (quasiComponent x ∩ B) := hclop.isClosed.inter hB
  have hQA_open : IsOpen (quasiComponent x ∩ A) := by
    have heq : quasiComponent x ∩ A = quasiComponent x ∩ Bᶜ := by
      ext z
      simp only [mem_inter_iff, mem_compl_iff]
      constructor
      · rintro ⟨hzQ, hzA⟩
        refine ⟨hzQ, fun hzB ↦ ?_⟩
        have : z ∈ quasiComponent x ∩ (A ∩ B) := ⟨hzQ, hzA, hzB⟩
        rwa [hdisj] at this
      · rintro ⟨hzQ, hzB⟩
        exact ⟨hzQ, (hcov hzQ).resolve_right hzB⟩
    rw [heq]
    exact hclop.isOpen.inter hB.isOpen_compl
  have hQB_open : IsOpen (quasiComponent x ∩ B) := by
    have heq : quasiComponent x ∩ B = quasiComponent x ∩ Aᶜ := by
      ext z
      simp only [mem_inter_iff, mem_compl_iff]
      constructor
      · rintro ⟨hzQ, hzB⟩
        refine ⟨hzQ, fun hzA ↦ ?_⟩
        have : z ∈ quasiComponent x ∩ (A ∩ B) := ⟨hzQ, hzA, hzB⟩
        rwa [hdisj] at this
      · rintro ⟨hzQ, hzA⟩
        exact ⟨hzQ, (hcov hzQ).resolve_left hzA⟩
    rw [heq]
    exact hclop.isOpen.inter hA.isOpen_compl
  rcases hcov (mem_quasiComponent_self x) with hxA | hxB
  · left
    exact (quasiComponent_subset_of_isClopen ⟨hQA_closed, hQA_open⟩
      ⟨mem_quasiComponent_self x, hxA⟩).trans hQ_sub
  · right
    exact (quasiComponent_subset_of_isClopen ⟨hQB_closed, hQB_open⟩
      ⟨mem_quasiComponent_self x, hxB⟩).trans inter_subset_right

/-- If a compact subset `F` meets every nonempty clopen subset of `X`, then every point of
`X` lies in the quasi-component of some point of `F`. -/
theorem eq_biUnion_quasiComponent_of_compact_hits_clopen {F : Set X} (hFc : IsCompact F)
    (hhit : ∀ U : Set X, IsClopen U → U.Nonempty → (U ∩ F).Nonempty) :
    ⋃ p ∈ F, quasiComponent p = Set.univ := by
  ext x
  simp only [mem_iUnion, mem_univ, iff_true]
  by_contra hnone
  push Not at hnone
  classical
  have hex : ∀ p ∈ F, ∃ V : Set X, IsClopen V ∧ p ∈ V ∧ x ∉ V := by
    intro p hp
    have hnot : x ∉ quasiComponent p := hnone p hp
    simp only [quasiComponent, mem_iInter, not_forall] at hnot
    obtain ⟨V, hV, hpV, hxV⟩ := hnot
    exact ⟨V, hV, hpV, hxV⟩
  choose V hVclop hpV hxV using hex
  let V' : X → Set X := fun p ↦ if hp : p ∈ F then V p hp else ∅
  have hV'clop : ∀ p ∈ F, IsClopen (V' p) := fun p hp ↦ by
    dsimp only [V']
    split_ifs
    exact hVclop p hp
  obtain ⟨t, htF, htfin, htcov⟩ := hFc.elim_finite_subcover_image
    (fun p hp ↦ (hV'clop p hp).isOpen) (fun p hp ↦ mem_biUnion hp (by
      dsimp only [V']
      split_ifs
      exact hpV p hp))
  let W : Set X := ⋃ p ∈ t, V' p
  have hWclop : IsClopen W :=
    ⟨htfin.isClosed_biUnion fun p hp ↦ (hV'clop p (htF hp)).isClosed,
      isOpen_biUnion fun p hp ↦ (hV'clop p (htF hp)).isOpen⟩
  have hxW : x ∉ W := by
    simp only [W, mem_iUnion, exists_prop]
    rintro ⟨p, hpt, hmem⟩
    dsimp only [V'] at hmem
    split_ifs at hmem with hpf
    · exact hxV p hpf hmem
    · exact hmem
  have hFW : F ⊆ W := fun p hp ↦ by
    obtain ⟨q, hqt, hpq⟩ := mem_iUnion₂.mp (htcov hp)
    exact mem_iUnion₂.mpr ⟨q, hqt, hpq⟩
  obtain ⟨y, hyW, hyF⟩ := hhit Wᶜ hWclop.compl ⟨x, hxW⟩
  exact hyW (hFW hyF)

/-- If a finite subset `F` meets every nonempty clopen subset of `X` and `Fᶜ` is nonempty,
then `X` contains a nondegenerate preconnected subset. -/
theorem exists_nontrivial_preconnected_of_finite_hits_clopen {F : Set X} (hF : F.Finite)
    (hne : Fᶜ.Nonempty) (hhit : ∀ U : Set X, IsClopen U → U.Nonempty → (U ∩ F).Nonempty) :
    ∃ C : Set X, IsPreconnected C ∧ ¬C.Subsingleton := by
  have hcov : ⋃ p ∈ F, quasiComponent p = Set.univ :=
    eq_biUnion_quasiComponent_of_compact_hits_clopen hF.isCompact hhit
  obtain ⟨x, hxF⟩ := hne
  have hxmem : x ∈ ⋃ p ∈ F, quasiComponent p := hcov ▸ mem_univ x
  obtain ⟨p, hpF, hxp⟩ := mem_iUnion₂.mp hxmem
  -- Every quasi-component `quasiComponent q` (`q ∈ F`) is clopen, because it is separated
  -- from the finitely many other points of `F \ quasiComponent q` by clopen sets.
  have hQclop : IsClopen (quasiComponent p) := by
    let G : Set X := {q ∈ F | q ∉ quasiComponent p}
    have hGfin : G.Finite := hF.subset fun _ h ↦ h.1
    have hsep : ∀ q ∈ G, ∃ U : Set X, IsClopen U ∧ p ∈ U ∧ q ∉ U := by
      intro q hq
      have hqnot : q ∉ quasiComponent p := hq.2
      simp only [quasiComponent, mem_iInter, not_forall] at hqnot
      obtain ⟨U, hU, hpU, hqU⟩ := hqnot
      exact ⟨U, hU, hpU, hqU⟩
    classical
    choose U hUclop hpU hqU using hsep
    let W : Set X := ⋂ (q : X) (hq : q ∈ G), U q hq
    have hWclop : IsClopen W := by
      have heq : W = ⋂ q ∈ hGfin.toFinset, if hq : q ∈ G then U q hq else Set.univ := by
        ext z
        simp only [W, mem_iInter, Set.Finite.mem_toFinset]
        constructor
        · intro h q hq
          split_ifs
          exact h q hq
        · intro h q hq
          have := h q hq
          split_ifs at this
          exact this
      rw [heq]
      refine ⟨isClosed_biInter fun q hq ↦ ?_, isOpen_biInter_finset fun q hq ↦ ?_⟩
      · have hqG : q ∈ G := hGfin.mem_toFinset.mp hq
        split_ifs
        exact (hUclop q hqG).isClosed
      · have hqG : q ∈ G := hGfin.mem_toFinset.mp hq
        split_ifs
        exact (hUclop q hqG).isOpen
    have hpW : p ∈ W := by
      simp only [W, mem_iInter]
      exact fun q hq ↦ hpU q hq
    have hWeq : W = quasiComponent p := by
      apply Subset.antisymm
      · intro z hzW
        have hzmem : z ∈ ⋃ q ∈ F, quasiComponent q := hcov ▸ mem_univ z
        obtain ⟨q, hqF, hzq⟩ := mem_iUnion₂.mp hzmem
        by_cases hqp : q ∈ quasiComponent p
        · exact (quasiComponent_eq_of_mem hqp) ▸ hzq
        · have hqG : q ∈ G := ⟨hqF, hqp⟩
          have hzU : z ∈ U q hqG := by
            simp only [W, mem_iInter] at hzW
            exact hzW q hqG
          have hqU' : q ∈ U q hqG := by
            by_contra hqn
            exact (quasiComponent_subset_of_isClopen (hUclop q hqG).compl hqn hzq) hzU
          exact (hqU q hqG hqU').elim
      · exact quasiComponent_subset_of_isClopen hWclop hpW
    rwa [← hWeq]
  refine ⟨quasiComponent p, isPreconnected_of_isClopen_quasiComponent hQclop, fun hsub ↦ ?_⟩
  have hxp_eq : x = p := hsub hxp (mem_quasiComponent_self p)
  exact hxF (hxp_eq ▸ hpF)

/-- No nontrivial connected T₁ space can be written as the union of two closed totally
disconnected subsets with finite intersection. -/
theorem not_connected_union_two_closed_totallyDisconnected_finite_inter [T1Space X]
    [Nontrivial X] [PreconnectedSpace X] {A B : Set X}
    (hAc : IsClosed A) (hBc : IsClosed B) (hAB : A ∪ B = Set.univ)
    (hAtd : IsTotallyDisconnected A) (hBtd : IsTotallyDisconnected B)
    (hfin : (A ∩ B).Finite) : False := by
  have hinf : Infinite X := infinite_of_t1_nontrivial_preconnected
  have hcompl_inf : (A ∩ B)ᶜ.Infinite := hfin.infinite_compl
  obtain ⟨x, hx⟩ := hcompl_inf.nonempty
  have hxAB : x ∈ A ∪ B := hAB ▸ mem_univ x
  have aux {A B : Set X} (hAc : IsClosed A) (hBc : IsClosed B) (hAB : A ∪ B = Set.univ)
      (hAtd : IsTotallyDisconnected A) (hfin : (A ∩ B).Finite)
      {x : X} (hxA : x ∈ A) (hxB : x ∉ B) : False := by
    let F : Set A := Subtype.val ⁻¹' (A ∩ B)
    have hFfin : F.Finite := hfin.preimage Subtype.val_injective.injOn
    have hFne : Fᶜ.Nonempty := ⟨⟨x, hxA⟩, fun h ↦ hxB h.2⟩
    have hhit : ∀ U : Set A, IsClopen U → U.Nonempty → (U ∩ F).Nonempty := by
      intro U hUclop hUne
      by_contra hdisj
      rw [Set.not_nonempty_iff_eq_empty] at hdisj
      let V : Set X := Subtype.val '' U
      have hVclosed : IsClosed V :=
        (hAc.isClosedEmbedding_subtypeVal.isClosed_iff_image_isClosed).mp hUclop.isClosed
      have hVopen : IsOpen V := by
        obtain ⟨W, hWopen, hWU⟩ := isOpen_induced_iff.mp hUclop.isOpen
        have hVeq : V = W ∩ Bᶜ := by
          ext z
          constructor
          · rintro ⟨w, hwU, rfl⟩
            refine ⟨?_, fun hwB ↦ ?_⟩
            · have : w ∈ Subtype.val ⁻¹' W := hWU.symm ▸ hwU
              exact this
            · have : w ∈ U ∩ F := ⟨hwU, w.property, hwB⟩
              rwa [hdisj] at this
          · rintro ⟨hzW, hzB⟩
            have hzA : z ∈ A := (hAB ▸ mem_univ z : z ∈ A ∪ B).resolve_right hzB
            refine ⟨⟨z, hzA⟩, ?_, rfl⟩
            rw [← hWU]
            exact hzW
        rw [hVeq]
        exact hWopen.inter hBc.isOpen_compl
      have hVne : V.Nonempty := hUne.image Subtype.val
      have hVuniv : V = Set.univ := IsClopen.eq_univ ⟨hVclosed, hVopen⟩ hVne
      have hVmiss : ∀ y ∈ B, y ∉ V := by
        rintro y hyB ⟨w, hwU, rfl⟩
        have : w ∈ U ∩ F := ⟨hwU, w.property, hyB⟩
        rwa [hdisj] at this
      rcases B.eq_empty_or_nonempty with rfl | ⟨y, hyB⟩
      · have hAuniv : A = Set.univ := by simpa using hAB
        obtain ⟨a, b, hab⟩ := exists_pair_ne X
        exact hab (hAtd Set.univ (by rw [hAuniv]) isPreconnected_univ (mem_univ a) (mem_univ b))
      · exact hVmiss y hyB (hVuniv ▸ mem_univ y)
    obtain ⟨C, hCc, hCn⟩ := exists_nontrivial_preconnected_of_finite_hits_clopen hFfin hFne hhit
    apply hCn
    intro a ha b hb
    exact Subtype.ext (hAtd (Subtype.val '' C) (Subtype.coe_image_subset A C)
      (hCc.image Subtype.val continuous_subtypeVal.continuousOn)
      (mem_image_of_mem _ ha) (mem_image_of_mem _ hb))
  rcases hxAB with hxA | hxB
  · exact aux hAc hBc hAB hAtd hfin hxA (fun h ↦ hx ⟨hxA, h⟩)
  · exact aux hBc hAc ((union_comm B A).trans hAB) hBtd ((inter_comm B A).symm ▸ hfin) hxB
      (fun h ↦ hx ⟨h, hxB⟩)

/-- **Urysohn countable-complement connectedness:** in a normal space, if a closed subset `Q`
has countable complement and no clopen subset of the ambient space splits `Q`, then `Q` is
preconnected. -/
theorem isPreconnected_of_countable_compl_of_not_split_clopen [NormalSpace X] {Q : Set X}
    (hQc : IsClosed Q) (hcompl : Qᶜ.Countable)
    (hnosplit : ∀ U : Set X, IsClopen U → Q ⊆ U ∨ Disjoint Q U) :
    IsPreconnected Q := by
  rw [isPreconnected_iff_subset_of_disjoint_closed]
  intro A B hA hB hcov hdisj
  let C₁ : Set X := Q ∩ A
  let C₂ : Set X := Q ∩ B
  have hC₁c : IsClosed C₁ := hQc.inter hA
  have hC₂c : IsClosed C₂ := hQc.inter hB
  have hCdisj : Disjoint C₁ C₂ := Set.disjoint_left.mpr fun z h1 h2 ↦ by
    have : z ∈ Q ∩ (A ∩ B) := ⟨h1.1, h1.2, h2.2⟩
    rwa [hdisj] at this
  obtain ⟨f, hf0, hf1, _⟩ := exists_continuous_zero_one_of_isClosed hC₁c hC₂c hCdisj
  have himg_count : (f '' Qᶜ).Countable := hcompl.image f
  have hIoo_unc : ¬(Ioo (0 : ℝ) 1).Countable := by
    have hcard : #(Ioo (0 : ℝ) 1) = continuum.{0} := Cardinal.mk_Ioo_real zero_lt_one
    intro hc
    have hle : #(Ioo (0 : ℝ) 1) ≤ ℵ₀ := hc.le_aleph0
    rw [hcard] at hle
    exact Cardinal.aleph0_lt_continuum.not_ge hle
  have hex_r : ∃ r ∈ Ioo (0 : ℝ) 1, r ∉ f '' Qᶜ := by
    by_contra hnone
    push Not at hnone
    exact hIoo_unc (himg_count.mono hnone)
  obtain ⟨r, ⟨hr0, hr1⟩, hrnot⟩ := hex_r
  have hrnot_all : ∀ x : X, f x ≠ r := by
    intro x hfx
    by_cases hxQ : x ∈ Q
    · rcases hcov hxQ with hxA | hxB
      · have : f x = 0 := hf0 ⟨hxQ, hxA⟩
        linarith
      · have : f x = 1 := hf1 ⟨hxQ, hxB⟩
        linarith
    · exact hrnot ⟨x, hxQ, hfx⟩
  let U : Set X := {x : X | f x < r}
  have hUopen : IsOpen U := isOpen_lt f.continuous continuous_const
  have hUeq : U = {x : X | f x ≤ r} := by
    ext x
    simp only [U, mem_ofPred_eq]
    exact ⟨le_of_lt, fun hle ↦ lt_of_le_of_ne hle (hrnot_all x)⟩
  have hUclosed : IsClosed U := hUeq ▸ isClosed_le f.continuous continuous_const
  rcases hnosplit U ⟨hUclosed, hUopen⟩ with hQU | hQdisj
  · left
    intro z hzQ
    by_contra hzA
    have hzB : z ∈ B := (hcov hzQ).resolve_left hzA
    have hfz : f z = 1 := hf1 ⟨hzQ, hzB⟩
    have hlt : f z < r := hQU hzQ
    linarith
  · right
    intro z hzQ
    by_contra hzB
    have hzA : z ∈ A := (hcov hzQ).resolve_right hzB
    have hfz : f z = 0 := hf0 ⟨hzQ, hzA⟩
    have hlt : f z < r := hfz.symm ▸ hr0
    exact Set.disjoint_left.mp hQdisj hzQ hlt

/-- **Shell Lemma:** in a normal space `B`, if `W : ℕ → Set B` is a decreasing sequence of
clopen sets whose intersection `Q = ⋂ n, W n` splits into disjoint closed sets `C₁, C₂` that
cannot be separated by any clopen subset of `B`, then for every `N` there exists `n ≥ N`
such that the clopen shell `S = W n \ W (n + 1)` contains two disjoint closed subsets of `S`
not separable by any clopen subset of `S`. -/
theorem exists_shell_not_clopen_separable_of_disconnected_iInter_clopen [NormalSpace X]
    {W : ℕ → Set X} (hWclop : ∀ n, IsClopen (W n)) (hWanti : Antitone W)
    {C₁ C₂ : Set X} (hC₁c : IsClosed C₁) (hC₂c : IsClosed C₂) (hdisj : Disjoint C₁ C₂)
    (hcov : ⋂ n, W n = C₁ ∪ C₂)
    (hno : ∀ U : Set X, IsClopen U → C₁ ⊆ U → Disjoint C₂ U → False) (N : ℕ) :
    ∃ n ≥ N, ∃ A₁ A₂ : Set X, A₁ ⊆ W n \ W (n + 1) ∧ A₂ ⊆ W n \ W (n + 1) ∧
      IsClosed A₁ ∧ IsClosed A₂ ∧ Disjoint A₁ A₂ ∧
      ∀ V : Set X, IsClopen V → V ⊆ W n \ W (n + 1) → A₁ ⊆ V → Disjoint A₂ V → False := by
  -- Use normality to separate `C₁` and `C₂` by open sets with disjoint closures.
  obtain ⟨U₁, hU₁o, hC₁U₁, hU₁cl⟩ := normal_exists_closure_subset hC₁c hC₂c.isOpen_compl
    (Set.disjoint_left.mp hdisj)
  have hcldisj : Disjoint (closure U₁) C₂ :=
    Set.disjoint_left.mpr fun _ h1 h2 ↦ hU₁cl h1 h2
  obtain ⟨U₂, hU₂o, hC₂U₂, hU₂cl⟩ := normal_exists_closure_subset hC₂c isClosed_closure.isOpen_compl
    (Set.disjoint_left.mp hcldisj.symm)
  have hcl_disj : Disjoint (closure U₁) (closure U₂) :=
    Set.disjoint_left.mpr fun _ h1 h2 ↦ hU₂cl h2 h1
  by_contra hall
  push Not at hall
  have hsep : ∀ n ≥ N, ∃ V : Set X, IsClopen V ∧ V ⊆ W n \ W (n + 1) ∧
      (W n \ W (n + 1)) ∩ closure U₁ ⊆ V ∧ Disjoint ((W n \ W (n + 1)) ∩ closure U₂) V := by
    intro n hn
    have hScl : IsClosed (W n \ W (n + 1)) := (hWclop n).isClosed.sdiff (hWclop (n + 1)).isOpen
    obtain ⟨V, h1, h2, h3, h4, -⟩ := hall n hn ((W n \ W (n + 1)) ∩ closure U₁)
      ((W n \ W (n + 1)) ∩ closure U₂)
      inter_subset_left inter_subset_left (hScl.inter isClosed_closure)
      (hScl.inter isClosed_closure) (hcl_disj.mono inter_subset_right inter_subset_right)
    exact ⟨V, h1, h2, h3, h4⟩
  choose V hVclop hVsub hV1 hV2 using hsep
  let G₁ : Set X := C₁ ∪ ⋃ (n : ℕ) (hn : n ≥ N), V n hn
  let G₂ : Set X := (W N)ᶜ ∪ C₂ ∪ ⋃ (n : ℕ) (hn : n ≥ N), ((W n \ W (n + 1)) \ V n hn)
  have hGdisj : Disjoint G₁ G₂ := by
    refine Set.disjoint_left.mpr fun x hx1 hx2 ↦ ?_
    have hQsubW : ∀ n, ⋂ m, W m ⊆ W n := fun n ↦ iInter_subset W n
    have hC₁W : ∀ n, C₁ ⊆ W n := fun n ↦ (subset_union_left.trans hcov.symm.subset).trans (hQsubW n)
    have hC₂W : ∀ n, C₂ ⊆ W n := fun n ↦
      (subset_union_right.trans hcov.symm.subset).trans (hQsubW n)
    rcases hx1 with hxC₁ | hxV
    · rcases hx2 with (hxWN | hxC₂) | hxS
      · exact hxWN (hC₁W N hxC₁)
      · exact Set.disjoint_left.mp hdisj hxC₁ hxC₂
      · simp only [mem_iUnion] at hxS
        obtain ⟨n, hn, hxSn, _⟩ := hxS
        exact hxSn.2 (hC₁W (n + 1) hxC₁)
    · simp only [mem_iUnion] at hxV
      obtain ⟨n, hn, hxVn⟩ := hxV
      have hxSn : x ∈ W n \ W (n + 1) := hVsub n hn hxVn
      rcases hx2 with (hxWN | hxC₂) | hxS
      · exact hxWN (hWanti hn hxSn.1)
      · exact hxSn.2 (hC₂W (n + 1) hxC₂)
      · simp only [mem_iUnion] at hxS
        obtain ⟨m, hm, hxSm, hxnVm⟩ := hxS
        rcases lt_trichotomy n m with hlt | rfl | hgt
        · exact hxSn.2 (hWanti (Nat.succ_le_of_lt hlt) hxSm.1)
        · exact hxnVm hxVn
        · exact hxSm.2 (hWanti (Nat.succ_le_of_lt hgt) hxSn.1)
  have hGcov : G₁ ∪ G₂ = Set.univ := by
    ext x
    simp only [mem_union, mem_univ, iff_true]
    by_cases hxWN : x ∈ W N
    · by_cases hxall : ∀ n, x ∈ W n
      · have hxQ : x ∈ C₁ ∪ C₂ := hcov ▸ mem_iInter.mpr hxall
        rcases hxQ with hxC₁ | hxC₂
        · exact Or.inl (Or.inl hxC₁)
        · exact Or.inr (Or.inl (Or.inr hxC₂))
      · push Not at hxall
        classical
        let m := Nat.find hxall
        have hm_not : x ∉ W m := Nat.find_spec hxall
        have hm_pos : N < m := by
          by_contra hle
          push Not at hle
          exact hm_not (hWanti hle hxWN)
        let n := m - 1
        have hnN : n ≥ N := Nat.le_sub_one_of_lt hm_pos
        have hnsucc : n + 1 = m := Nat.sub_add_cancel (Nat.zero_lt_of_lt hm_pos)
        have hxn : x ∈ W n := by
          have hlt : n < m := Nat.sub_lt (Nat.zero_lt_of_lt hm_pos) Nat.zero_lt_one
          exact of_not_not (Nat.find_min hxall hlt)
        have hxSn : x ∈ W n \ W (n + 1) := ⟨hxn, hnsucc.symm ▸ hm_not⟩
        by_cases hxV : x ∈ V n hnN
        · exact Or.inl (Or.inr (mem_iUnion.mpr ⟨n, mem_iUnion.mpr ⟨hnN, hxV⟩⟩))
        · exact Or.inr (Or.inr (mem_iUnion.mpr ⟨n, mem_iUnion.mpr ⟨hnN, hxSn, hxV⟩⟩))
    · exact Or.inr (Or.inl (Or.inl hxWN))
  have hG₁open : IsOpen G₁ := by
    rw [isOpen_iff_mem_nhds]
    intro x hx
    rcases hx with hxC₁ | hxV
    · have hmem : W N ∩ U₁ ∈ 𝓝 x :=
        ((hWclop N).isOpen.inter hU₁o).mem_nhds
          ⟨(subset_union_left.trans hcov.symm.subset) hxC₁ |> fun h ↦ mem_iInter.mp h N,
            hC₁U₁ hxC₁⟩
      refine Filter.mem_of_superset hmem fun y ⟨hyWN, hyU₁⟩ ↦ ?_
      by_cases hyall : ∀ n, y ∈ W n
      · have hyQ : y ∈ C₁ ∪ C₂ := hcov ▸ mem_iInter.mpr hyall
        refine Or.inl (hyQ.resolve_right fun hyC₂ ↦ ?_)
        exact Set.disjoint_left.mp hcl_disj (subset_closure hyU₁) (subset_closure (hC₂U₂ hyC₂))
      · push Not at hyall
        classical
        let m := Nat.find hyall
        have hm_not : y ∉ W m := Nat.find_spec hyall
        have hm_pos : N < m := by
          by_contra hle
          push Not at hle
          exact hm_not (hWanti hle hyWN)
        let n := m - 1
        have hnN : n ≥ N := Nat.le_sub_one_of_lt hm_pos
        have hnsucc : n + 1 = m := Nat.sub_add_cancel (Nat.zero_lt_of_lt hm_pos)
        have hyn : y ∈ W n :=
          of_not_not (Nat.find_min hyall (Nat.sub_lt (Nat.zero_lt_of_lt hm_pos) Nat.zero_lt_one))
        have hySn : y ∈ W n \ W (n + 1) := ⟨hyn, hnsucc.symm ▸ hm_not⟩
        exact Or.inr (mem_iUnion.mpr ⟨n, mem_iUnion.mpr ⟨hnN,
          hV1 n hnN ⟨hySn, subset_closure hyU₁⟩⟩⟩)
    · simp only [mem_iUnion] at hxV
      obtain ⟨n, hn, hxVn⟩ := hxV
      exact Filter.mem_of_superset ((hVclop n hn).isOpen.mem_nhds hxVn) fun y hy ↦
        Or.inr (mem_iUnion.mpr ⟨n, mem_iUnion.mpr ⟨hn, hy⟩⟩)
  have hG₂open : IsOpen G₂ := by
    rw [isOpen_iff_mem_nhds]
    intro x hx
    rcases hx with (hxWN | hxC₂) | hxS
    · exact Filter.mem_of_superset ((hWclop N).compl.isOpen.mem_nhds hxWN) fun y hy ↦
        Or.inl (Or.inl hy)
    · have hmem : W N ∩ U₂ ∈ 𝓝 x :=
        ((hWclop N).isOpen.inter hU₂o).mem_nhds
          ⟨(subset_union_right.trans hcov.symm.subset) hxC₂ |> fun h ↦ mem_iInter.mp h N,
            hC₂U₂ hxC₂⟩
      refine Filter.mem_of_superset hmem fun y ⟨hyWN, hyU₂⟩ ↦ ?_
      by_cases hyall : ∀ n, y ∈ W n
      · have hyQ : y ∈ C₁ ∪ C₂ := hcov ▸ mem_iInter.mpr hyall
        refine Or.inl (Or.inr (hyQ.resolve_left fun hyC₁ ↦ ?_))
        exact Set.disjoint_left.mp hcl_disj (subset_closure (hC₁U₁ hyC₁)) (subset_closure hyU₂)
      · push Not at hyall
        classical
        let m := Nat.find hyall
        have hm_not : y ∉ W m := Nat.find_spec hyall
        have hm_pos : N < m := by
          by_contra hle
          push Not at hle
          exact hm_not (hWanti hle hyWN)
        let n := m - 1
        have hnN : n ≥ N := Nat.le_sub_one_of_lt hm_pos
        have hnsucc : n + 1 = m := Nat.sub_add_cancel (Nat.zero_lt_of_lt hm_pos)
        have hyn : y ∈ W n :=
          of_not_not (Nat.find_min hyall (Nat.sub_lt (Nat.zero_lt_of_lt hm_pos) Nat.zero_lt_one))
        have hySn : y ∈ W n \ W (n + 1) := ⟨hyn, hnsucc.symm ▸ hm_not⟩
        exact Or.inr (mem_iUnion.mpr ⟨n, mem_iUnion.mpr ⟨hnN, hySn, fun hyV ↦
          Set.disjoint_left.mp (hV2 n hnN) ⟨hySn, subset_closure hyU₂⟩ hyV⟩⟩)
    · simp only [mem_iUnion] at hxS
      obtain ⟨n, hn, hxSn, hxnVn⟩ := hxS
      have hSo : IsOpen ((W n \ W (n + 1)) \ V n hn) :=
        ((hWclop n).isOpen.sdiff (hWclop (n + 1)).isClosed).sdiff (hVclop n hn).isClosed
      exact Filter.mem_of_superset (hSo.mem_nhds ⟨hxSn, hxnVn⟩) fun y hy ↦
        Or.inr (mem_iUnion.mpr ⟨n, mem_iUnion.mpr ⟨hn, hy⟩⟩)
  have hG₁eq : G₁ = G₂ᶜ := by
    ext x
    constructor
    · exact fun h1 h2 ↦ Set.disjoint_left.mp hGdisj h1 h2
    · intro h2
      exact (hGcov ▸ mem_univ x : x ∈ G₁ ∪ G₂).resolve_right h2
  have hG₁clop : IsClopen G₁ := ⟨hG₁eq ▸ hG₂open.isClosed_compl, hG₁open⟩
  exact hno G₁ hG₁clop subset_union_left
    (hGdisj.symm.mono_left (subset_union_right.trans subset_union_left))

end QuasiComponentsAndClopenHitting

section TwoComponentIntersectionAndDichotomy

variable {X : Type*} [TopologicalSpace X]

private def SepPair (a b : Set X) : Prop :=
  Disjoint a (closure b) ∧ Disjoint b (closure a)

private theorem exists_sepPair {s : Set X} (hs : ¬IsPreconnected s) :
    ∃ a b, a.Nonempty ∧ b.Nonempty ∧ a ∪ b = s ∧ SepPair a b := by
  rw [isPreconnected_iff_subset_of_disjoint_closed] at hs
  push Not at hs
  obtain ⟨u, v, hu, hv, hcov, hd, hnu, hnv⟩ := hs
  obtain ⟨x, hxs, hxv⟩ := Set.not_subset.mp hnv
  obtain ⟨y, hys, hyu⟩ := Set.not_subset.mp hnu
  have hdis {z : X} (hz : z ∈ s) (hzu : z ∈ u) (hzv : z ∈ v) : False := by
    have h : z ∈ s ∩ (u ∩ v) := ⟨hz, hzu, hzv⟩
    rwa [hd] at h
  refine ⟨s ∩ u, s ∩ v, ⟨x, hxs, (hcov hxs).resolve_right hxv⟩,
    ⟨y, hys, (hcov hys).resolve_left hyu⟩, by grind, ?_, ?_⟩
  · exact Set.disjoint_left.mpr fun _ ha hb ↦
      hdis ha.1 ha.2 (closure_minimal inter_subset_right hv hb)
  · exact Set.disjoint_left.mpr fun _ hb ha ↦
      hdis hb.1 (closure_minimal inter_subset_right hu ha) hb.2

private theorem subset_left_or_right_of_sepPair {s a b : Set X} (hs : IsPreconnected s)
    (hcov : s ⊆ a ∪ b) (hd : SepPair a b) : s ⊆ a ∨ s ⊆ b := by
  have ha := Set.disjoint_left.mp hd.1
  have hb := Set.disjoint_left.mp hd.2
  have hc : s ⊆ closure a ∪ closure b :=
    hcov.trans (union_subset_union subset_closure subset_closure)
  have hi : s ∩ (closure a ∩ closure b) = ∅ := by
    apply eq_empty_iff_forall_notMem.mpr
    intro x ⟨hx, hxa, hxb⟩
    exact (hcov hx).elim (fun h ↦ ha h hxb) (fun h ↦ hb h hxa)
  exact (isPreconnected_iff_subset_of_disjoint_closed.mp hs _ _ isClosed_closure
    isClosed_closure hc hi).imp
    (fun h _ hx ↦ (hcov hx).resolve_right (fun hs' ↦ hb hs' (h hx)))
    (fun h _ hx ↦ (hcov hx).resolve_left (fun hs' ↦ ha hs' (h hx)))

private theorem isPreconnected_insert_of_sepPair [PreconnectedSpace X] {p : X} {a b : Set X}
    (hc : a ∪ b = {p}ᶜ) (hd : SepPair a b) : IsPreconnected (insert p b) := by
  by_contra hn
  obtain ⟨c, d, hcn, hdn, hcd, hsep⟩ := exists_sepPair hn
  have contra {c d : Set X} (hcn : c.Nonempty) (hdn : d.Nonempty) (hcd : c ∪ d = insert p b)
      (hsep : SepPair c d) (hpc : p ∈ c) : False := by
    have hdb : d ⊆ b := by
      intro x hx
      have hxb : x ∈ insert p b := hcd ▸ Or.inr hx
      exact hxb.resolve_left fun hxp ↦
        Set.disjoint_left.mp hsep.1 (hxp ▸ hpc) (subset_closure hx)
    have hse : SepPair (a ∪ c) d := by
      constructor
      · exact disjoint_union_left.mpr ⟨hd.1.mono_right (closure_mono hdb), hsep.1⟩
      · rw [closure_union]
        exact disjoint_union_right.mpr ⟨hd.2.mono_left hdb, hsep.2⟩
    have hall : (univ : Set X) ⊆ (a ∪ c) ∪ d := by
      intro x _
      by_cases hxp : x = p
      · exact Or.inl (Or.inr (hxp ▸ hpc))
      have hab : x ∈ a ∪ b := hc.symm ▸ hxp
      rcases hab with ha | hb
      · exact Or.inl (Or.inl ha)
      · have hcd' : x ∈ c ∪ d := hcd.symm ▸ Or.inr hb
        exact hcd'.imp_left Or.inr
    rcases subset_left_or_right_of_sepPair isPreconnected_univ hall hse with hl | hr
    · obtain ⟨x, hx⟩ := hdn
      exact Set.disjoint_left.mp hse.1 (hl trivial) (subset_closure hx)
    · obtain ⟨x, hx⟩ := hcn
      exact Set.disjoint_left.mp hse.1 (Or.inr hx) (subset_closure (hr trivial))
  have hpcd : p ∈ c ∪ d := hcd.symm ▸ mem_insert p b
  rcases hpcd with hpc | hpd
  · exact contra hcn hdn hcd hsep hpc
  · exact contra hdn hcn ((union_comm d c).trans hcd) ⟨hsep.2, hsep.1⟩ hpd

/-- In any totally disconnected set, every infinite subset `S` and finite subset `E ⊆ S`
admit a separated partition `S = W₁ ∪ W₂` with `E ⊆ W₁` and `W₂` nonempty. -/
private theorem exists_sepPair_disjoint_finite_aux {k : ℕ} :
    ∀ {S E : Set X}, IsTotallyDisconnected S → S.Infinite → E ⊆ S → E.Finite → E.ncard ≤ k →
      ∃ W₁ W₂ : Set X, W₁ ∪ W₂ = S ∧ SepPair W₁ W₂ ∧ E ⊆ W₁ ∧ W₂.Nonempty := by
  induction k with
  | zero =>
    intro S E hStd hSinf _ hEfin hcard
    have hEempty : E = ∅ := (Set.ncard_eq_zero hEfin).mp (Nat.eq_zero_of_le_zero hcard)
    have hSnot : ¬IsPreconnected S := fun hc ↦ by
      obtain ⟨a, ha, b, hb, hab⟩ := hSinf.nontrivial
      exact hab (hStd S subset_rfl hc ha hb)
    obtain ⟨A, B, _, hBne, hAB, hsep⟩ := exists_sepPair hSnot
    exact ⟨A, B, hAB, hsep, hEempty ▸ empty_subset A, hBne⟩
  | succ k ih =>
    intro S E hStd hSinf hES hEfin hcard
    have hSnot : ¬IsPreconnected S := fun hc ↦ by
      obtain ⟨a, ha, b, hb, hab⟩ := hSinf.nontrivial
      exact hab (hStd S subset_rfl hc ha hb)
    obtain ⟨A, B, hAne, hBne, hAB, hsep⟩ := exists_sepPair hSnot
    have hdisjAB : Disjoint A B := hsep.1.mono_right subset_closure
    by_cases hEB : Disjoint E B
    · refine ⟨A, B, hAB, hsep, ?_, hBne⟩
      intro x hxE
      exact (hAB.symm ▸ hES hxE).resolve_right (fun hxB ↦ Set.disjoint_left.mp hEB hxE hxB)
    by_cases hEA : Disjoint E A
    · refine ⟨B, A, (union_comm B A).trans hAB, ⟨hsep.2, hsep.1⟩, ?_, hAne⟩
      intro x hxE
      exact (hAB.symm ▸ hES hxE).resolve_left (fun hxA ↦ Set.disjoint_left.mp hEA hxE hxA)
    have hEA_ne : (E ∩ A).Nonempty := Set.not_disjoint_iff_nonempty_inter.mp hEA
    have hEB_ne : (E ∩ B).Nonempty := Set.not_disjoint_iff_nonempty_inter.mp hEB
    have hEA_fin : (E ∩ A).Finite := hEfin.subset inter_subset_left
    have hEB_fin : (E ∩ B).Finite := hEfin.subset inter_subset_left
    have hsum : (E ∩ A).ncard + (E ∩ B).ncard = E.ncard := by
      have hunion : (E ∩ A) ∪ (E ∩ B) = E := by
        rw [← inter_union_distrib_left, hAB, inter_eq_left.mpr hES]
      rw [← Set.ncard_union_eq (hdisjAB.mono inter_subset_right inter_subset_right)
        hEA_fin hEB_fin, hunion]
    have hEA_pos : 0 < (E ∩ A).ncard := Set.ncard_pos hEA_fin |>.mpr hEA_ne
    have hEB_pos : 0 < (E ∩ B).ncard := Set.ncard_pos hEB_fin |>.mpr hEB_ne
    have hEA_le : (E ∩ A).ncard ≤ k := by omega
    have hEB_le : (E ∩ B).ncard ≤ k := by omega
    have hinf_or : A.Infinite ∨ B.Infinite := by
      by_contra hboth
      push Not at hboth
      exact hSinf (hAB ▸ hboth.1.union hboth.2)
    rcases hinf_or with hAinf | hBinf
    · obtain ⟨A₁, A₂, hA12, hsepA, hEA1, hA2ne⟩ := ih
        (fun t ht ↦ hStd t (ht.trans (hAB ▸ subset_union_left)))
        hAinf inter_subset_right hEA_fin hEA_le
      have hA2A : A₂ ⊆ A := hA12 ▸ subset_union_right
      refine ⟨B ∪ A₁, A₂, by rw [union_assoc, hA12, union_comm, hAB], ⟨?_, ?_⟩, ?_, hA2ne⟩
      · exact disjoint_union_left.mpr ⟨hsep.2.mono_right (closure_mono hA2A), hsepA.1⟩
      · rw [closure_union]
        exact disjoint_union_right.mpr ⟨hsep.1.mono_left hA2A, hsepA.2⟩
      · intro x hxE
        rcases hAB.symm ▸ hES hxE with hxA | hxB
        · exact Or.inr (hEA1 ⟨hxE, hxA⟩)
        · exact Or.inl hxB
    · obtain ⟨B₁, B₂, hB12, hsepB, hEB1, hB2ne⟩ := ih
        (fun t ht ↦ hStd t (ht.trans (hAB ▸ subset_union_right)))
        hBinf inter_subset_right hEB_fin hEB_le
      have hB2B : B₂ ⊆ B := hB12 ▸ subset_union_right
      refine ⟨A ∪ B₁, B₂, by rw [union_assoc, hB12, hAB], ⟨?_, ?_⟩, ?_, hB2ne⟩
      · exact disjoint_union_left.mpr ⟨hsep.1.mono_right (closure_mono hB2B), hsepB.1⟩
      · rw [closure_union]
        exact disjoint_union_right.mpr ⟨hsep.2.mono_left hB2B, hsepB.2⟩
      · intro x hxE
        rcases hAB.symm ▸ hES hxE with hxA | hxB
        · exact Or.inl hxA
        · exact Or.inr (hEB1 ⟨hxE, hxB⟩)

/-- In any biconnected space, two nondegenerate preconnected subsets have nonempty
intersection, and removing their intersection leaves both subsets totally disconnected. -/
theorem nonempty_inter_and_totallyDisconnected_sdiff_of_biconnected [BiconnectedSpace X]
    {A B : Set X} (hAc : IsPreconnected A) (hBc : IsPreconnected B)
    (hAn : ¬A.Subsingleton) (hBn : ¬B.Subsingleton) :
    (A ∩ B).Nonempty ∧ IsTotallyDisconnected (A \ (A ∩ B)) ∧
      IsTotallyDisconnected (B \ (A ∩ B)) := by
  refine ⟨?_, ?_, ?_⟩
  · by_contra hempty
    have hdisj : Disjoint A B := Set.disjoint_iff_inter_eq_empty.mpr
      (Set.not_nonempty_iff_eq_empty.mp hempty)
    exact (BiconnectedSpace.subsingleton_or_subsingleton hAc hBc hdisj).elim hAn hBn
  · intro D hD hDc x hx y hy
    have hdisj : Disjoint D B := Set.disjoint_left.mpr fun z hzD hzB ↦
      (hD hzD).2 ⟨(hD hzD).1, hzB⟩
    rcases BiconnectedSpace.subsingleton_or_subsingleton hDc hBc hdisj with hDsub | hBsub
    · exact hDsub hx hy
    · exact (hBn hBsub).elim
  · intro D hD hDc x hx y hy
    have hdisj : Disjoint A D := Set.disjoint_left.mpr fun z hzA hzD ↦
      (hD hzD).2 ⟨hzA, (hD hzD).1⟩
    rcases BiconnectedSpace.subsingleton_or_subsingleton hAc hDc hdisj with hAsub | hDsub
    · exact (hAn hAsub).elim
    · exact hDsub hx hy

/-- In a T₁ biconnected space, any two nondegenerate preconnected subsets with finite
intersection share a common dispersion point in their intersection. -/
theorem exists_common_dispersionPoint_of_inter_finite_biconnected [T1Space X] [BiconnectedSpace X]
    {A B : Set X} (hAc : IsPreconnected A) (hBc : IsPreconnected B)
    (hAn : ¬A.Subsingleton) (hBn : ¬B.Subsingleton) (hfin : (A ∩ B).Finite) :
    ∃ p ∈ A ∩ B, IsTotallyDisconnected (A \ {p}) ∧ IsTotallyDisconnected (B \ {p}) := by
  obtain ⟨_, hAtd, hBtd⟩ :=
    nonempty_inter_and_totallyDisconnected_sdiff_of_biconnected hAc hBc hAn hBn
  have get_dp {C D : Set X} (hCc : IsPreconnected C) (hCn : ¬C.Subsingleton)
      (hCtd : IsTotallyDisconnected (C \ (C ∩ D))) (hCDfin : (C ∩ D).Finite) :
      ∃ p : C, IsTotallyDisconnected ({p}ᶜ : Set C) := by
    let : BiconnectedSpace C := biconnectedSpace_of_isPreconnected hCc
    have : Nontrivial C := (Set.not_subsingleton_iff.mp hCn).coe_sort
    by_contra hnd
    have hnd' : ¬HasDispersionPoint C := fun hd ↦ hnd hd.exists_point
    let F : Set C := Subtype.val ⁻¹' (C ∩ D)
    have hFfin : F.Finite := hCDfin.preimage Subtype.val_injective.injOn
    have hFconn : IsPreconnected Fᶜ :=
      isPreconnected_compl_finite_of_t1_nontrivial_biconnected_not_dispersion hnd' hFfin
    have : Infinite C := infinite_of_t1_nontrivial_preconnected
    obtain ⟨a, ha, b, hb, hab⟩ := hFfin.infinite_compl.nontrivial
    have himg_sub : Subtype.val '' Fᶜ ⊆ C \ (C ∩ D) := by
      rintro z ⟨w, hw, rfl⟩
      exact ⟨w.property, hw⟩
    exact hab (Subtype.ext (hCtd (Subtype.val '' Fᶜ) himg_sub
      (hFconn.image Subtype.val continuous_subtypeVal.continuousOn)
      (mem_image_of_mem _ ha) (mem_image_of_mem _ hb)))
  obtain ⟨pA, hpA⟩ := get_dp hAc hAn hAtd hfin
  obtain ⟨pB, hpB⟩ := get_dp hBc hBn ((inter_comm B A).symm ▸ hBtd)
    ((inter_comm B A).symm ▸ hfin)
  have avoid_other {C : Set X} (hCc : IsPreconnected C) (hCn : ¬C.Subsingleton)
      (p : C) (hp : IsTotallyDisconnected ({p}ᶜ : Set C)) :
      ∃ E ⊆ C, IsPreconnected E ∧ ¬E.Subsingleton ∧ E ∩ (A ∩ B) ⊆ {p.val} := by
    let : PreconnectedSpace C := isPreconnected_iff_preconnectedSpace.mp hCc
    have : Nontrivial C := (Set.not_subsingleton_iff.mp hCn).coe_sort
    have : Infinite C := infinite_of_t1_nontrivial_preconnected
    let S : Set C := {p}ᶜ
    let K : Set C := (Subtype.val ⁻¹' (A ∩ B)) ∩ S
    have hSinf : S.Infinite := (Set.finite_singleton p).infinite_compl
    have hKfin : K.Finite := (hfin.preimage Subtype.val_injective.injOn).subset inter_subset_left
    obtain ⟨W₁, W₂, hW12, hsep, hKW₁, hW₂ne⟩ :=
      exists_sepPair_disjoint_finite_aux hp hSinf inter_subset_right hKfin le_rfl
    have hconn : IsPreconnected (insert p W₂) := isPreconnected_insert_of_sepPair hW12 hsep
    refine ⟨Subtype.val '' insert p W₂, Subtype.coe_image_subset C _,
      hconn.image Subtype.val continuous_subtypeVal.continuousOn, ?_, ?_⟩
    · obtain ⟨w, hw⟩ := hW₂ne
      have hwp : w ≠ p := fun h ↦ by
        have : w ∈ ({p}ᶜ : Set C) := hW12 ▸ Or.inr hw
        exact this h
      intro hsub
      exact hwp (Subtype.ext (hsub (mem_image_of_mem _ (mem_insert_of_mem p hw))
        (mem_image_of_mem _ (mem_insert p W₂))))
    · rintro z ⟨⟨w, hw, rfl⟩, hzAB⟩
      rcases hw with rfl | hw₂
      · exact rfl
      · exfalso
        have hwp : w ∈ ({p}ᶜ : Set C) := hW12 ▸ Or.inr hw₂
        have hwK : w ∈ K := ⟨hzAB, hwp⟩
        exact Set.disjoint_left.mp (hsep.1.mono_right subset_closure) (hKW₁ hwK) hw₂
  obtain ⟨EA, hEAA, hEAc, hEAn, hEAinter⟩ := avoid_other hAc hAn pA hpA
  obtain ⟨EB, hEBB, hEBc, hEBn, hEBinter⟩ := avoid_other hBc hBn pB hpB
  have hdisj_ne : pA.val = pB.val ∧ pA.val ∈ A ∩ B := by
    obtain ⟨z, hzEA, hzEB⟩ :=
      (nonempty_inter_and_totallyDisconnected_sdiff_of_biconnected hEAc hEBc hEAn hEBn).1
    have hzAB : z ∈ A ∩ B := ⟨hEAA hzEA, hEBB hzEB⟩
    have hzA : z = pA.val := hEAinter ⟨hzEA, hzAB⟩
    have hzB : z = pB.val := hEBinter ⟨hzEB, hzAB⟩
    exact ⟨hzA.symm.trans hzB, hzA ▸ hzAB⟩
  refine ⟨pA.val, hdisj_ne.2, ?_, ?_⟩
  · intro s hs hsc x hx y hy
    let t : Set A := Subtype.val ⁻¹' s
    have hts : t ⊆ ({pA}ᶜ : Set A) := fun z hz hzp ↦ (hs hz).2 (congrArg Subtype.val hzp)
    have htc : IsPreconnected t := by
      rw [← IsInducing.subtypeVal.isPreconnected_image]
      have himg : Subtype.val '' t = s :=
        image_preimage_eq_of_subset fun z hz ↦ ⟨⟨z, (hs hz).1⟩, rfl⟩
      rwa [himg]
    exact congrArg Subtype.val (hpA t hts htc (x := ⟨x, (hs hx).1⟩) hx (y := ⟨y, (hs hy).1⟩) hy)
  · intro s hs hsc x hx y hy
    let t : Set B := Subtype.val ⁻¹' s
    have hts : t ⊆ ({pB}ᶜ : Set B) := fun z hz hzp ↦
      (hs hz).2 ((congrArg Subtype.val hzp).trans hdisj_ne.1.symm)
    have htc : IsPreconnected t := by
      rw [← IsInducing.subtypeVal.isPreconnected_image]
      have himg : Subtype.val '' t = s :=
        image_preimage_eq_of_subset fun z hz ↦ ⟨⟨z, (hs hz).1⟩, rfl⟩
      rwa [himg]
    exact congrArg Subtype.val (hpB t hts htc (x := ⟨x, (hs hx).1⟩) hx (y := ⟨y, (hs hy).1⟩) hy)

/-- Helper for Branch 1 of the dichotomy: if a side `A = U ∪ S` of a countable closed
separator `S` becomes totally disconnected on a connected open subspace `O ⊆ X` meeting
`U` and infinitely many points of `S`, then `(A ∩ O, S ∩ O)` witnesses Branch 1. -/
private theorem exists_branch1_of_totallyDisconnected_side [PolishSpace X]
    {S U O : Set X} (hSc : IsClosed S) (hScount : S.Countable) (hUo : IsOpen U)
    (hAc : IsClosed (U ∪ S)) (hdisjUS : Disjoint U S)
    (hOo : IsOpen O) (hOconn : IsPreconnected O)
    (hOtd : IsTotallyDisconnected ((U ∪ S) ∩ O)) (hUOne : (U ∩ O).Nonempty)
    (hSOinf : (S ∩ O).Infinite) :
    ∃ O : Set X, IsOpen O ∧ PolishSpace O ∧
      ∃ Z F : Set O, IsClosed Z ∧ IsTotallyDisconnected Z ∧ IsClosed F ∧ F ⊆ Z ∧
        F.Countable ∧ F.Infinite ∧ (Z \ F).Nonempty ∧
        ∀ W : Set Z, IsClopen W → W.Nonempty → (W ∩ (Subtype.val ⁻¹' F)).Nonempty := by
  let : PolishSpace O := hOo.polishSpace
  let : PreconnectedSpace O := isPreconnected_iff_preconnectedSpace.mp hOconn
  let Z : Set O := Subtype.val ⁻¹' (U ∪ S)
  let F : Set O := Subtype.val ⁻¹' S
  have hZc : IsClosed Z := hAc.preimage continuous_subtypeVal
  have hFc : IsClosed F := hSc.preimage continuous_subtypeVal
  have hZtd : IsTotallyDisconnected Z := fun s hs hsc a ha b hb ↦ by
    have himg : Subtype.val '' s ⊆ (U ∪ S) ∩ O := by
      rintro z ⟨w, hws, rfl⟩
      exact ⟨hs hws, w.property⟩
    exact Subtype.ext (hOtd (Subtype.val '' s) himg
      (hsc.image Subtype.val continuous_subtypeVal.continuousOn)
      (mem_image_of_mem _ ha) (mem_image_of_mem _ hb))
  have hFcount : F.Countable := hScount.preimage Subtype.val_injective
  have hFinf : F.Infinite := by
    have himg : Subtype.val '' F = S ∩ O := by
      ext z
      simp only [F, mem_image, mem_preimage, mem_inter_iff]
      exact ⟨by rintro ⟨w, hwS, rfl⟩; exact ⟨hwS, w.property⟩,
        by rintro ⟨hzS, hzO⟩; exact ⟨⟨z, hzO⟩, hzS, rfl⟩⟩
    intro hfin
    exact hSOinf (himg ▸ hfin.image Subtype.val)
  have hZFne : (Z \ F).Nonempty := by
    obtain ⟨x, hxU, hxO⟩ := hUOne
    exact ⟨⟨x, hxO⟩, Or.inl hxU, fun hxS ↦ Set.disjoint_left.mp hdisjUS hxU hxS⟩
  refine ⟨O, hOo, inferInstance, Z, F, hZc, hZtd, hFc, fun _ h ↦ Or.inr h,
    hFcount, hFinf, hZFne, ?_⟩
  intro W hWclop hWne
  by_contra hdisj
  rw [Set.not_nonempty_iff_eq_empty] at hdisj
  let W' : Set O := Subtype.val '' W
  have hW'closed : IsClosed W' :=
    (hZc.isClosedEmbedding_subtypeVal.isClosed_iff_image_isClosed).mp hWclop.isClosed
  have hW'open : IsOpen W' := by
    obtain ⟨G, hGo, hGW⟩ := isOpen_induced_iff.mp hWclop.isOpen
    have hWeq : W' = G ∩ (Subtype.val ⁻¹' U) := by
      ext z
      constructor
      · rintro ⟨w, hwW, rfl⟩
        refine ⟨?_, ?_⟩
        · have : w ∈ Subtype.val ⁻¹' G := hGW.symm ▸ hwW
          exact this
        · refine w.property.resolve_right fun hwS ↦ ?_
          have : w ∈ W ∩ (Subtype.val ⁻¹' F) := ⟨hwW, hwS⟩
          rwa [hdisj] at this
      · rintro ⟨hzG, hzU⟩
        refine ⟨⟨z, Or.inl hzU⟩, ?_, rfl⟩
        rw [← hGW]
        exact hzG
    rw [hWeq]
    exact hGo.inter (hUo.preimage continuous_subtypeVal)
  have hW'univ : W' = Set.univ := IsClopen.eq_univ ⟨hW'closed, hW'open⟩ (hWne.image Subtype.val)
  obtain ⟨y, hyF⟩ := hFinf.nonempty
  obtain ⟨w, hwW, hwy⟩ := hW'univ ▸ mem_univ y
  have : w ∈ W ∩ (Subtype.val ⁻¹' F) := ⟨hwW, by change w.val ∈ F; rwa [hwy]⟩
  rwa [hdisj] at this

/-- **Structural Dichotomy for Conjecture 5 (Polish case):**
Every nontrivial Polish biconnected space `X` without a dispersion point yields either:
1. a nonempty open Polish subspace `O ⊆ X`, a closed totally disconnected subset `Z ⊆ O`,
   and a countably infinite closed proper subset `F ⊆ Z` meeting every nonempty clopen
   subset of `Z`; or
2. a closed nontrivial Polish biconnected dispersion-free subspace `Y ⊆ X` together with a
   countably infinite closed subset `K ⊆ Y` whose complement `Y \ K` is totally
   disconnected. -/
theorem polish_biconnected_not_dispersion_dichotomy [PolishSpace X] [Nontrivial X]
    [BiconnectedSpace X] (hnd : ¬HasDispersionPoint X) :
    (∃ O : Set X, IsOpen O ∧ PolishSpace O ∧
      ∃ Z F : Set O, IsClosed Z ∧ IsTotallyDisconnected Z ∧ IsClosed F ∧ F ⊆ Z ∧
        F.Countable ∧ F.Infinite ∧ (Z \ F).Nonempty ∧
        ∀ U : Set Z, IsClopen U → U.Nonempty → (U ∩ (Subtype.val ⁻¹' F)).Nonempty) ∨
    (∃ Y : Set X, IsClosed Y ∧ Nontrivial Y ∧ BiconnectedSpace Y ∧ ¬HasDispersionPoint Y ∧
      ∃ K : Set Y, IsClosed K ∧ K.Countable ∧ K.Infinite ∧ IsTotallyDisconnected Kᶜ) := by
  obtain ⟨S, ⟨hSc, U, V, hUo, hVo, hUV, hUne, hVne, hcov⟩, hScount, hSinf⟩ :=
    exists_countablyInfinite_closedSeparator_of_polishSpace_biconnected_not_dispersion (X := X) hnd
  have : PreconnectedSpace X := BiconnectedSpace.toPreconnectedSpace
  let A : Set X := U ∪ S
  let B : Set X := V ∪ S
  have hdisjUS : Disjoint U S := Set.disjoint_left.mpr fun x hxU hxS ↦
    (hcov ▸ Or.inl hxU : x ∈ Sᶜ) hxS
  have hdisjVS : Disjoint V S := Set.disjoint_left.mpr fun x hxV hxS ↦
    (hcov ▸ Or.inr hxV : x ∈ Sᶜ) hxS
  have hAeq : A = Vᶜ := by
    ext x
    simp only [A, mem_union, mem_compl_iff]
    constructor
    · rintro (hxU | hxS) hxV
      · exact Set.disjoint_left.mp hUV hxU hxV
      · exact Set.disjoint_left.mp hdisjVS hxV hxS
    · intro hxV
      by_cases hxS : x ∈ S
      · exact Or.inr hxS
      · exact Or.inl ((hcov.symm ▸ hxS : x ∈ U ∪ V).resolve_right hxV)
  have hBeq : B = Uᶜ := by
    ext x
    simp only [B, mem_union, mem_compl_iff]
    constructor
    · rintro (hxV | hxS) hxU
      · exact Set.disjoint_left.mp hUV hxU hxV
      · exact Set.disjoint_left.mp hdisjUS hxU hxS
    · intro hxU
      by_cases hxS : x ∈ S
      · exact Or.inr hxS
      · exact Or.inl ((hcov.symm ▸ hxS : x ∈ U ∪ V).resolve_left hxU)
  have hAc : IsClosed A := hAeq ▸ hVo.isClosed_compl
  have hBc : IsClosed B := hBeq ▸ hUo.isClosed_compl
  have hABinter : A ∩ B = S := by
    ext x
    simp only [A, B, mem_inter_iff, mem_union]
    exact ⟨by rintro ⟨hxU | hxS, hxV | hxS⟩
              · exact (Set.disjoint_left.mp hUV hxU hxV).elim
              · exact hxS
              · exact hxS
              · exact hxS,
      fun hxS ↦ ⟨Or.inr hxS, Or.inr hxS⟩⟩
  by_cases hAtd : IsTotallyDisconnected A
  · exact Or.inl (exists_branch1_of_totallyDisconnected_side hSc hScount hUo hAc hdisjUS
      isOpen_univ isPreconnected_univ (by simpa using hAtd)
      (by simpa using hUne) (by simpa using hSinf))
  by_cases hBtd : IsTotallyDisconnected B
  · exact Or.inl (exists_branch1_of_totallyDisconnected_side hSc hScount hVo hBc hdisjVS
      isOpen_univ isPreconnected_univ (by simpa using hBtd)
      (by simpa using hVne) (by simpa using hSinf))
  rw [IsTotallyDisconnected] at hAtd hBtd
  push Not at hAtd hBtd
  obtain ⟨CA₀, hCA₀A, hCA₀c, hCA₀n⟩ := hAtd
  obtain ⟨CB₀, hCB₀B, hCB₀c, hCB₀n⟩ := hBtd
  obtain ⟨xA, hxA⟩ := hCA₀n.nonempty
  obtain ⟨xB, hxB⟩ := hCB₀n.nonempty
  let CA : Set X := connectedComponentIn A xA
  let CB : Set X := connectedComponentIn B xB
  have hCAA : CA ⊆ A := connectedComponentIn_subset A xA
  have hCBB : CB ⊆ B := connectedComponentIn_subset B xB
  have hCAc : IsPreconnected CA := isPreconnected_connectedComponentIn
  have hCBc : IsPreconnected CB := isPreconnected_connectedComponentIn
  have hCA₀CA : CA₀ ⊆ CA := hCA₀c.subset_connectedComponentIn hxA hCA₀A
  have hCB₀CB : CB₀ ⊆ CB := hCB₀c.subset_connectedComponentIn hxB hCB₀B
  have hCAn : ¬CA.Subsingleton := fun hs ↦ hCA₀n.not_subsingleton (hs.anti hCA₀CA)
  have hCBn : ¬CB.Subsingleton := fun hs ↦ hCB₀n.not_subsingleton (hs.anti hCB₀CB)
  have hCAclosed : IsClosed CA := by
    have heq : closure CA = CA :=
      (hCAc.closure.subset_connectedComponentIn (subset_closure (hCA₀CA hxA))
        (closure_minimal hCAA hAc)).antisymm subset_closure
    exact heq ▸ isClosed_closure
  have hCBclosed : IsClosed CB := by
    have heq : closure CB = CB :=
      (hCBc.closure.subset_connectedComponentIn (subset_closure (hCB₀CB hxB))
        (closure_minimal hCBB hBc)).antisymm subset_closure
    exact heq ▸ isClosed_closure
  obtain ⟨_, hCAtd, _⟩ :=
    nonempty_inter_and_totallyDisconnected_sdiff_of_biconnected hCAc hCBc hCAn hCBn
  let : BiconnectedSpace CA := biconnectedSpace_of_isPreconnected hCAc
  have : Nontrivial CA := (Set.not_subsingleton_iff.mp hCAn).coe_sort
  by_cases hCAdp : HasDispersionPoint CA
  · obtain ⟨pA, hpA⟩ := hCAdp.exists_point
    left
    have : Infinite X := infinite_of_t1_nontrivial_preconnected
    have hOopen : IsOpen ({pA.val}ᶜ : Set X) := isClosed_singleton.isOpen_compl
    have hOconn : IsPreconnected ({pA.val}ᶜ : Set X) :=
      isPreconnected_compl_singleton_of_biconnected_not_dispersion hnd pA.val
    have hOtd : IsTotallyDisconnected (A ∩ {pA.val}ᶜ) := by
      intro D hD hDc x hx y hy
      by_contra hxy
      have hDn : ¬D.Subsingleton := fun hs ↦ hxy (hs hx hy)
      obtain ⟨z, hzD, hzCA⟩ :=
        (nonempty_inter_and_totallyDisconnected_sdiff_of_biconnected hDc hCAc hDn hCAn).1
      have hDCA : D ⊆ CA := by
        have hcomp : connectedComponentIn A z = CA := (connectedComponentIn_eq hzCA).symm
        rw [← hcomp]
        exact hDc.subset_connectedComponentIn hzD (hD.trans inter_subset_left)
      let t : Set CA := Subtype.val ⁻¹' D
      have hts : t ⊆ ({pA}ᶜ : Set CA) := fun w hw hwp ↦
        (hD hw).2 (congrArg Subtype.val hwp)
      have htc : IsPreconnected t := by
        rw [← IsInducing.subtypeVal.isPreconnected_image]
        have himg : Subtype.val '' t = D :=
          image_preimage_eq_of_subset fun w hw ↦ ⟨⟨w, hDCA hw⟩, rfl⟩
        rwa [himg]
      exact hxy (congrArg Subtype.val
        (hpA t hts htc (x := ⟨x, hDCA hx⟩) hx (y := ⟨y, hDCA hy⟩) hy))
    have hUOne : (U ∩ {pA.val}ᶜ).Nonempty := by
      have hUinf : U.Infinite := by
        intro hUfin
        obtain ⟨u, hu⟩ := hUne
        have huopen : IsOpen ({u} : Set X) := by
          have : ({u} : Set X) = U \ (U \ {u}) := by grind
          rw [this]
          exact hUo.sdiff (hUfin.subset sdiff_subset).isClosed
        have huuniv : ({u} : Set X) = Set.univ :=
          IsClopen.eq_univ ⟨isClosed_singleton, huopen⟩ (singleton_nonempty u)
        obtain ⟨a, b, hab⟩ := exists_pair_ne X
        have ha : a ∈ ({u} : Set X) := huuniv.symm ▸ mem_univ a
        have hb : b ∈ ({u} : Set X) := huuniv.symm ▸ mem_univ b
        exact hab (ha.trans hb.symm)
      exact (hUinf.sdiff (Set.finite_singleton pA.val)).nonempty
    exact exists_branch1_of_totallyDisconnected_side hSc hScount hUo hAc hdisjUS
      hOopen hOconn hOtd hUOne (hSinf.sdiff (Set.finite_singleton pA.val))
  · right
    let K : Set CA := Subtype.val ⁻¹' (CA ∩ CB)
    have hKc : IsClosed K := (hCAclosed.inter hCBclosed).preimage continuous_subtypeVal
    have hKsubS : CA ∩ CB ⊆ S := fun _ ⟨hzA, hzB⟩ ↦ hABinter ▸ ⟨hCAA hzA, hCBB hzB⟩
    have hKcount : K.Countable := (hScount.mono hKsubS).preimage Subtype.val_injective
    have hKtd : IsTotallyDisconnected Kᶜ := by
      intro s hs hsc a ha b hb
      have himg : Subtype.val '' s ⊆ CA \ (CA ∩ CB) := by
        rintro z ⟨w, hws, rfl⟩
        exact ⟨w.property, hs hws⟩
      exact Subtype.ext (hCAtd (Subtype.val '' s) himg
        (hsc.image Subtype.val continuous_subtypeVal.continuousOn)
        (mem_image_of_mem _ ha) (mem_image_of_mem _ hb))
    have hKinf : K.Infinite := by
      intro hKfin
      have hconn : IsPreconnected Kᶜ :=
        isPreconnected_compl_finite_of_t1_nontrivial_biconnected_not_dispersion hCAdp hKfin
      have : Infinite CA := infinite_of_t1_nontrivial_preconnected
      obtain ⟨a, ha, b, hb, hab⟩ := hKfin.infinite_compl.nontrivial
      exact hab (hKtd Kᶜ subset_rfl hconn ha hb)
    exact ⟨CA, hCAclosed, inferInstance, inferInstance, hCAdp, K, hKc, hKcount, hKinf, hKtd⟩

/-- A nontrivial Polish widely-connected biconnected space has no dispersion point and
decomposes as the union of two closed totally disconnected subsets with countably infinite
intersection. -/
theorem widelyConnected_polish_biconnected_union_two_closed_totallyDisconnected
    [PolishSpace X] [Nontrivial X] [BiconnectedSpace X]
    (hwide : ∀ C : Set X, IsPreconnected C → ¬C.Subsingleton → Dense C) :
    ¬HasDispersionPoint X ∧
    ∃ A B : Set X, IsClosed A ∧ IsClosed B ∧ A ∪ B = Set.univ ∧
      IsTotallyDisconnected A ∧ IsTotallyDisconnected B ∧
      (A ∩ B).Countable ∧ (A ∩ B).Infinite := by
  have : PreconnectedSpace X := BiconnectedSpace.toPreconnectedSpace
  have hnd : ¬HasDispersionPoint X := by
    intro hd
    obtain ⟨p, hp⟩ := hd.exists_point
    have : Infinite X := infinite_of_t1_nontrivial_preconnected
    have hnot : ¬IsPreconnected ({p}ᶜ : Set X) := fun hc ↦ by
      obtain ⟨a, ha, b, hb, hab⟩ := (Set.finite_singleton p).infinite_compl.nontrivial
      exact hab (hp _ subset_rfl hc ha hb)
    obtain ⟨a, b, han, hbn, hab, hsep⟩ := exists_sepPair hnot
    have hconn : IsPreconnected (insert p b) := isPreconnected_insert_of_sepPair hab hsep
    obtain ⟨y, hyb⟩ := hbn
    have hpb : p ∉ b := fun h ↦ (hab ▸ Or.inr h : p ∈ ({p}ᶜ : Set X)) rfl
    have hns : ¬(insert p b).Subsingleton := fun hs ↦
      hpb (hs (mem_insert p b) (mem_insert_of_mem p hyb) ▸ hyb)
    have hdense : Dense (insert p b) := hwide (insert p b) hconn hns
    obtain ⟨x, hxa⟩ := han
    have hxcl : x ∈ closure (insert p b) := hdense x
    rw [← singleton_union, closure_union, isClosed_singleton.closure_eq, singleton_union] at hxcl
    rcases hxcl with rfl | hxb
    · exact (hab ▸ Or.inl hxa : x ∈ ({x}ᶜ : Set X)) rfl
    · exact Set.disjoint_left.mp hsep.1 hxa hxb
  refine ⟨hnd, ?_⟩
  obtain ⟨S, ⟨hSc, U, V, hUo, hVo, hUV, hUne, hVne, hcov⟩, hScount, hSinf⟩ :=
    exists_countablyInfinite_closedSeparator_of_polishSpace_biconnected_not_dispersion (X := X) hnd
  let A : Set X := U ∪ S
  let B : Set X := V ∪ S
  have hAeq : A = Vᶜ := by
    ext x
    simp only [A, mem_union, mem_compl_iff]
    constructor
    · rintro (hxU | hxS) hxV
      · exact Set.disjoint_left.mp hUV hxU hxV
      · exact (hcov ▸ Or.inr hxV : x ∈ Sᶜ) hxS
    · intro hxV
      by_cases hxS : x ∈ S
      · exact Or.inr hxS
      · exact Or.inl ((hcov.symm ▸ hxS : x ∈ U ∪ V).resolve_right hxV)
  have hBeq : B = Uᶜ := by
    ext x
    simp only [B, mem_union, mem_compl_iff]
    constructor
    · rintro (hxV | hxS) hxU
      · exact Set.disjoint_left.mp hUV hxU hxV
      · exact (hcov ▸ Or.inl hxU : x ∈ Sᶜ) hxS
    · intro hxU
      by_cases hxS : x ∈ S
      · exact Or.inr hxS
      · exact Or.inl ((hcov.symm ▸ hxS : x ∈ U ∪ V).resolve_left hxU)
  have hAc : IsClosed A := hAeq ▸ hVo.isClosed_compl
  have hBc : IsClosed B := hBeq ▸ hUo.isClosed_compl
  have hAB : A ∪ B = Set.univ := by
    ext x
    simp only [A, B, mem_union, mem_univ, iff_true]
    by_cases hxS : x ∈ S
    · exact Or.inl (Or.inr hxS)
    · have hxS' : x ∈ Sᶜ := hxS
      rcases hcov.symm ▸ hxS' with hxU | hxV
      · exact Or.inl (Or.inl hxU)
      · exact Or.inr (Or.inl hxV)
  have hABinter : A ∩ B = S := by
    ext x
    simp only [A, B, mem_inter_iff, mem_union]
    constructor
    · rintro ⟨hxU | hxS, hxV | hxS⟩
      · exact (Set.disjoint_left.mp hUV hxU hxV).elim
      · exact hxS
      · exact hxS
      · exact hxS
    · intro hxS
      exact ⟨Or.inr hxS, Or.inr hxS⟩
  have hAtd : IsTotallyDisconnected A := by
    intro C hCA hCc x hx y hy
    by_contra hxy
    have hdense : Dense C := hwide C hCc (fun hs ↦ hxy (hs hx hy))
    obtain ⟨v, hv⟩ := hVne
    have hvcl : v ∈ closure C := hdense v
    have hvA : v ∈ A := closure_minimal hCA hAc hvcl
    have hvVc : v ∈ Vᶜ := hAeq ▸ hvA
    exact hvVc hv
  have hBtd : IsTotallyDisconnected B := by
    intro C hCB hCc x hx y hy
    by_contra hxy
    have hdense : Dense C := hwide C hCc (fun hs ↦ hxy (hs hx hy))
    obtain ⟨u, hu⟩ := hUne
    have hucl : u ∈ closure C := hdense u
    have huB : u ∈ B := closure_minimal hCB hBc hucl
    have huUc : u ∈ Uᶜ := hBeq ▸ huB
    exact huUc hu
  exact ⟨A, B, hAc, hBc, hAB, hAtd, hBtd, hABinter ▸ hScount, hABinter ▸ hSinf⟩

end TwoComponentIntersectionAndDichotomy

section SmallSeparatorTransversals

universe u

variable {X : Type u} [TopologicalSpace X]

private theorem mk_closed_le_continuum' [SecondCountableTopology X] :
    #{S : Set X // IsClosed S} ≤ continuum.{u} := by
  obtain ⟨b, hbc, _, hb⟩ := TopologicalSpace.exists_countable_basis X
  let : Countable b := hbc.to_subtype
  let f : {S : Set X // IsClosed S} → Set b := fun S ↦ {U | (U : Set X) ⊆ S.valᶜ}
  have hf : Function.Injective f := by
    intro S T hST
    apply Subtype.ext
    rw [← compl_inj_iff]
    have hSopen : IsOpen S.valᶜ := S.property.isOpen_compl
    have hTopen : IsOpen T.valᶜ := T.property.isOpen_compl
    ext x
    constructor
    · intro hx
      obtain ⟨U, hUb, hxU, hUS⟩ := hb.exists_subset_of_mem_open hx hSopen
      have hUT : (⟨U, hUb⟩ : b) ∈ f T := hST ▸ hUS
      exact hUT hxU
    · intro hx
      obtain ⟨U, hUb, hxU, hUT⟩ := hb.exists_subset_of_mem_open hx hTopen
      have hUS : (⟨U, hUb⟩ : b) ∈ f S := hST.symm ▸ hUT
      exact hUS hxU
  calc
    #{S : Set X // IsClosed S} ≤ #(Set b) := Cardinal.mk_le_of_injective hf
    _ = 2 ^ #b := Cardinal.mk_set
    _ ≤ 2 ^ ℵ₀ := Cardinal.power_le_power_left two_ne_zero Cardinal.mk_le_aleph0
    _ = continuum.{u} := Cardinal.two_power_aleph0

private theorem continuum_le_mk_of_isClosed_not_countable' [PolishSpace X] {S : Set X}
    (hS : IsClosed S) (hunc : ¬S.Countable) : continuum.{u} ≤ #S := by
  obtain ⟨f, hfS, -, hfinj⟩ := hS.exists_nat_bool_injection_of_not_countable hunc
  let g : ULift.{u} (ℕ → Bool) → S := fun x ↦ ⟨f x.down, hfS (mem_range_self _)⟩
  have hginj : Function.Injective g := fun x y h ↦
    ULift.ext (hfinj (congrArg Subtype.val h))
  have hcard : #(ULift.{u} (ℕ → Bool)) = continuum.{u} := by
    rw [Cardinal.mk_uLift]
    have hnb : #(ℕ → Bool) = continuum.{0} := by
      simp [Cardinal.mk_pi, Cardinal.two_power_aleph0]
    rw [hnb, Cardinal.lift_continuum]
  rw [← hcard]
  exact Cardinal.mk_le_of_injective hginj

/-- In a Polish biconnected space, no two disjoint nondegenerate subsets of
cardinality strictly less than continuum can both meet every countable closed separator. -/
theorem not_exists_disjoint_small_transversals_of_polish_biconnected
    [PolishSpace X] [BiconnectedSpace X]
    {A₀ B₀ : Set X} (hdisj₀ : Disjoint A₀ B₀)
    (hA₀card : #A₀ < continuum.{u}) (hB₀card : #B₀ < continuum.{u})
    (hA₀ns : ¬A₀.Subsingleton) (hB₀ns : ¬B₀.Subsingleton)
    (hhit₀ : ∀ S : Set X, ClosedSeparator S → S.Countable →
      (A₀ ∩ S).Nonempty ∧ (B₀ ∩ S).Nonempty) : False := by
  let 𝒢 : Set (Set X) := {S : Set X | ClosedSeparator S ∧ ¬S.Countable}
  have h𝒢card : #𝒢 ≤ continuum.{u} := by
    let f : 𝒢 → {S : Set X // IsClosed S} := fun S ↦ ⟨S.val, S.property.1.1⟩
    have hf : Function.Injective f := fun S T h ↦
      Subtype.ext (congrArg (Subtype.val : {S : Set X // IsClosed S} → Set X) h)
    exact (Cardinal.mk_le_of_injective hf).trans mk_closed_le_continuum'
  have h𝒢size : ∀ S ∈ 𝒢, continuum.{u} ≤ #S := fun S hS ↦
    continuum_le_mk_of_isClosed_not_countable' hS.1.1 hS.2
  have hseed : #(A₀ ∪ B₀ : Set X) < continuum.{u} :=
    (Cardinal.mk_union_le A₀ B₀).trans_lt
      (Cardinal.add_lt_of_lt Cardinal.aleph0_lt_continuum.le hA₀card hB₀card)
  have hex : ∃ A B : Set X, A₀ ⊆ A ∧ B₀ ⊆ B ∧ Disjoint A B ∧
      ∀ S ∈ 𝒢, (A ∩ S).Nonempty ∧ (B ∩ S).Nonempty := by
    rcases 𝒢.eq_empty_or_nonempty with h𝒢e | h𝒢ne
    · exact ⟨A₀, B₀, subset_rfl, subset_rfl, hdisj₀,
        fun S hS ↦ by rw [h𝒢e] at hS; exact hS.elim⟩
    let Idx : Type u := (continuum.{u}).ord.ToType
    have hIdx_card : #Idx = continuum.{u} := Cardinal.mk_ord_toType _
    have hIdx_init : ∀ a : Idx, #(Iio a) < continuum.{u} := fun a ↦ by
      have h : Cardinal.ord #Idx = typeLT Idx := by
        rw [hIdx_card, Ordinal.type_toType]
      simpa only [hIdx_card] using Cardinal.mk_Iio_lt a h
    have : Nonempty 𝒢 := h𝒢ne.to_subtype
    obtain ⟨f⟩ := (Cardinal.le_def 𝒢 Idx).mp (h𝒢card.trans_eq hIdx_card.symm)
    obtain ⟨e, he_inv⟩ := f.injective.hasLeftInverse
    have he : Function.Surjective e := he_inv.surjective
    let C : Idx → Set X := fun a ↦ (e a).val
    have hC : ∀ a : Idx, continuum.{u} ≤ #(C a) := fun a ↦ h𝒢size _ (e a).property
    have step : ∀ (a : Idx) (old : ∀ b, b < a → X × X),
        ∃ p : X × X, p.1 ∈ C a ∧ p.2 ∈ C a ∧ p.1 ≠ p.2 ∧
          p.1 ∉ A₀ ∪ B₀ ∧ p.2 ∉ A₀ ∪ B₀ ∧
          ∀ b (hb : b < a), p.1 ≠ (old b hb).1 ∧ p.1 ≠ (old b hb).2 ∧
            p.2 ≠ (old b hb).1 ∧ p.2 ≠ (old b hb).2 := by
      intro a old
      let M : Set X := (A₀ ∪ B₀) ∪
        (range (fun b : Iio a ↦ (old b b.property).1) ∪
          range (fun b : Iio a ↦ (old b b.property).2))
      have hM : #M < continuum.{u} := by
        refine (Cardinal.mk_union_le _ _).trans_lt
          (Cardinal.add_lt_of_lt Cardinal.aleph0_lt_continuum.le hseed ?_)
        exact (Cardinal.mk_union_le _ _).trans_lt
          (Cardinal.add_lt_of_lt Cardinal.aleph0_lt_continuum.le
            (Cardinal.mk_range_le.trans_lt (hIdx_init a))
            (Cardinal.mk_range_le.trans_lt (hIdx_init a)))
      have hexpt {N : Set X} (hN : #N < continuum.{u}) : ∃ x ∈ C a, x ∉ N := by
        by_contra hn
        have hsub : C a ⊆ N := fun x hx ↦ by
          by_contra hxn
          exact hn ⟨x, hx, hxn⟩
        exact hN.not_ge ((hC a).trans (Cardinal.mk_le_mk_of_subset hsub))
      obtain ⟨x, hxC, hxM⟩ := hexpt hM
      have hM' : #(insert x M : Set X) < continuum.{u} :=
        Cardinal.mk_insert_le.trans_lt
          (Cardinal.add_one_lt_of_lt Cardinal.aleph0_lt_continuum.le hM)
      obtain ⟨y, hyC, hyM⟩ := hexpt hM'
      refine ⟨(x, y), hxC, hyC, fun hxy ↦ hyM (Or.inl hxy.symm),
        fun h ↦ hxM (Or.inl h), fun h ↦ hyM (Or.inr (Or.inl h)), fun b hb ↦ ?_⟩
      exact ⟨fun h ↦ hxM (Or.inr (Or.inl ⟨⟨b, hb⟩, h.symm⟩)),
        fun h ↦ hxM (Or.inr (Or.inr ⟨⟨b, hb⟩, h.symm⟩)),
        fun h ↦ hyM (Or.inr (Or.inr (Or.inl ⟨⟨b, hb⟩, h.symm⟩))),
        fun h ↦ hyM (Or.inr (Or.inr (Or.inr ⟨⟨b, hb⟩, h.symm⟩)))⟩
    let q : Idx → X × X := wellFounded_lt.fix fun a old ↦ (step a old).choose
    have hq : ∀ a : Idx, (q a).1 ∈ C a ∧ (q a).2 ∈ C a ∧ (q a).1 ≠ (q a).2 ∧
        (q a).1 ∉ A₀ ∪ B₀ ∧ (q a).2 ∉ A₀ ∪ B₀ ∧
        ∀ b < a, (q a).1 ≠ (q b).1 ∧ (q a).1 ≠ (q b).2 ∧
          (q a).2 ≠ (q b).1 ∧ (q a).2 ≠ (q b).2 := fun a ↦ by
      have hfix : q a = (step a (fun b _ ↦ q b)).choose := by
        dsimp only [q]
        rw [WellFounded.fix_eq]
      rw [hfix]
      exact (step a (fun b _ ↦ q b)).choose_spec
    let A : Set X := A₀ ∪ range (fun a ↦ (q a).1)
    let B : Set X := B₀ ∪ range (fun a ↦ (q a).2)
    refine ⟨A, B, subset_union_left, subset_union_left, ?_, ?_⟩
    · refine disjoint_union_left.mpr ⟨disjoint_union_right.mpr ⟨hdisj₀, ?_⟩,
        disjoint_union_right.mpr ⟨?_, ?_⟩⟩
      · refine Set.disjoint_left.mpr fun x hxA₀ ⟨a, ha⟩ ↦ ?_
        dsimp only at ha
        rw [← ha] at hxA₀
        exact (hq a).2.2.2.2.1 (Or.inl hxA₀)
      · refine Set.disjoint_left.mpr fun x ⟨a, ha⟩ hxB₀ ↦ ?_
        dsimp only at ha
        rw [← ha] at hxB₀
        exact (hq a).2.2.2.1 (Or.inr hxB₀)
      · refine Set.disjoint_left.mpr fun x ⟨a, ha⟩ ⟨b, hb⟩ ↦ ?_
        rcases lt_trichotomy a b with h | rfl | h
        · exact ((hq b).2.2.2.2.2 a h).2.2.1 (hb.trans ha.symm)
        · exact (hq a).2.2.1 (ha.trans hb.symm)
        · exact ((hq a).2.2.2.2.2 b h).2.1 (ha.trans hb.symm)
    · intro S hS
      obtain ⟨a, ha⟩ := he ⟨S, hS⟩
      have hCa : C a = S := congrArg Subtype.val ha
      exact ⟨⟨(q a).1, Or.inr ⟨a, rfl⟩, hCa ▸ (hq a).1⟩,
        ⟨(q a).2, Or.inr ⟨a, rfl⟩, hCa ▸ (hq a).2.1⟩⟩
  obtain ⟨A, B, hA₀A, hB₀B, hdisj, hhit₁⟩ := hex
  have hA_conn : IsPreconnected A := by
    refine isPreconnected_of_forall_closedSeparator_inter_nonempty fun S hS ↦ ?_
    by_cases hSc : S.Countable
    · exact ((hhit₀ S hS hSc).1).mono (inter_subset_inter_left S hA₀A)
    · exact (hhit₁ S ⟨hS, hSc⟩).1
  have hB_conn : IsPreconnected B := by
    refine isPreconnected_of_forall_closedSeparator_inter_nonempty fun S hS ↦ ?_
    by_cases hSc : S.Countable
    · exact ((hhit₀ S hS hSc).2).mono (inter_subset_inter_left S hB₀B)
    · exact (hhit₁ S ⟨hS, hSc⟩).2
  exact (BiconnectedSpace.subsingleton_or_subsingleton hA_conn hB_conn hdisj).elim
    (fun hs ↦ hA₀ns (hs.anti hA₀A)) (fun hs ↦ hB₀ns (hs.anti hB₀B))

end SmallSeparatorTransversals

end TopologyByExample
