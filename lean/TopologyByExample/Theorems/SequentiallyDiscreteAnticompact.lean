/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import Mathlib.Data.Fintype.Pigeonhole
public import Mathlib.Order.OrderIsoNat
public import Mathlib.Order.Zorn
public import Mathlib.Topology.Compactness.CompactlyGeneratedSpace
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.GDelta.MetrizableSpace
public import Mathlib.Topology.Order.MonotoneConvergence
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactSequentiality
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.WeakConvergence

/-!
# `TopologyByExample.Theorems.SequentiallyDiscreteAnticompact`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.WeakSeparationPFA
section _Consolidated_001

/-!
# Sequentiality and anticompactness under PFA and the tower hypothesis

In a countably tight space with KC square all compact subspaces are Hausdorff
and countably tight. Under PFA and equality of the tower number and the continuum
these subspaces are sequential and sequentially compact. This gives sequentiality
in compactly generated spaces and anticompactness in sequentially discrete spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Cardinal

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Countable tightness is hereditary. -/
theorem CountablyTightSpace.subtype [h : CountablyTightSpace X] (K : Set X) :
    CountablyTightSpace K := by
  refine ⟨fun A x hx ↦ ?_⟩
  rw [IsEmbedding.subtypeVal.closure_eq_preimage_closure_image] at hx
  obtain ⟨B, hB, hc, hb⟩ := h.out (Subtype.val '' A) x.val hx
  refine ⟨Subtype.val ⁻¹' B, (preimage_mono hB).trans
    (preimage_image_eq _ Subtype.val_injective).le, hc.preimage Subtype.val_injective, ?_⟩
  rw [IsEmbedding.subtypeVal.closure_eq_preimage_closure_image,
    image_preimage_eq_of_subset (hB.trans (image_subset_range _ _))]
  exact hb

/-- Sequential discreteness is hereditary. -/
theorem SequentiallyDiscreteSpace.subtype [SequentiallyDiscreteSpace X] (K : Set X) :
    SequentiallyDiscreteSpace K where
  eventually_eq_of_tendsto u x hx :=
    (SequentiallyDiscreteSpace.eventually_eq_of_tendsto (Subtype.val ∘ u) x.val
      ((continuous_subtypeVal.tendsto x).comp hx)).mono fun _ h ↦ Subtype.ext h

namespace CompactHausdorff

/-- Under PFA and `𝔱 = 𝔠`, every countably tight compactly generated space with KC square
is sequential. -/
theorem sequential_of_pfa_tower_kcSquare [h : KCSquare X] [CompactlyGeneratedSpace X]
    [CountablyTightSpace X] (hp : SetTheory.PFA) (ht : towerNumber = 𝔠) :
    SequentialSpace X := by
  refine ⟨fun A hA ↦ CompactlyGeneratedSpace.isClosed fun K hK ↦ ?_⟩
  obtain ⟨hc, h₂⟩ := kcSquare_iff.mp h K hK
  have := isCompact_iff_compactSpace.mp hK
  have := CountablyTightSpace.subtype K
  have := sequential_of_pfa_tower (X := K) hp ht
  rw [inter_comm, ← Subtype.image_preimage_coe]
  exact hc.isClosedMap_subtypeVal _ (hA.preimage continuous_subtypeVal.seqContinuous).isClosed

/-- Under PFA and `𝔱 = 𝔠`, a countably tight Hausdorff space in which each point has a
compact neighbourhood is sequential. -/
theorem sequential_of_pfa_tower_t2_weaklyLocallyCompact [T2Space X] [WeaklyLocallyCompactSpace X]
    [CountablyTightSpace X] (hp : SetTheory.PFA) (ht : towerNumber = 𝔠) :
    SequentialSpace X :=
  have := kcSquare_of_t2Space (X := X)
  sequential_of_pfa_tower_kcSquare hp ht

/-- Under PFA and `𝔱 = 𝔠`, compact subsets of countably tight sequentially discrete spaces
with KC square are finite. -/
theorem anticompact_of_pfa_tower_kcSquare [h : KCSquare X] [CountablyTightSpace X]
    [SequentiallyDiscreteSpace X] (hp : SetTheory.PFA) (ht : towerNumber = 𝔠) :
    AnticompactSpace X where
  finite_of_isCompact K hK := by
    have := (kcSquare_iff.mp h K hK).2
    have := isCompact_iff_compactSpace.mp hK
    have := CountablyTightSpace.subtype K
    have := SequentiallyDiscreteSpace.subtype K
    have := seqCompact_of_pfa_tower_tight (X := K) hp ht
    exact Set.finite_coe_iff.mp SequentiallyDiscreteSpace.finite

end CompactHausdorff

namespace Forcing

/-- The two hypotheses used for the negative direction hold together in a countable
transitive model, relative to a countable transitive ground model with a supercompact.
This projects the joint model certificate used for sequence closures. -/
def weakSeparationModel : ConsistentRelativeToSupercompact
    (SetTheory.PFA ∧ towerNumber = 𝔠) where
  sentence := .and pfaSentence towerNumberEqContinuumSentence
  isSentence := by
    change max _ _ = 0
    rw [isSentence_pfaSentence, isSentence_towerNumberEqContinuumSentence]
    rfl
  faithful := and_congr satisfies_pfaSentence_univ_iff
    satisfies_towerNumberEqContinuumSentence_univ_iff
  model := by
    intro M κ hκ
    obtain ⟨N, _, hp, _, _, _, _, _, _, _, _, _, _, ht, _⟩ :=
      exists_ctm_model12_pfa_of_supercompact M hκ
    have : TransitiveModel N.carrier := N.model
    exact ⟨N, hp, satisfies_towerNumberEqContinuumSentence_iff.mpr ht⟩

end Forcing

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.SequentiallyDiscreteAnticompact
section _Consolidated_002

/-!
# Compact subsets of sequentially discrete spaces

A space is *sequentially discrete* if every convergent sequence is eventually equal to its limit.
Such a space is `T₁`, and may still contain infinite compact sets (the Stone–Čech
compactification of `ℕ` is an example). This file shows that it cannot if the space is small in
one of several senses: then every compact subset is finite, that is, the space is anticompact.

## Main results

* `SequentiallyDiscreteSpace.t1Space`: a sequentially discrete space is `T₁`.
* `SequentiallyDiscreteSpace.exists_isOpen_infinite_diff`: every point has an open neighbourhood
  missing infinitely many points of a given infinite set.
* `SequentiallyDiscreteSpace.infinite_iInter_of_antitone`: a decreasing sequence of infinite
  closed sets, the first of them compact, has an infinite intersection.
* `SequentiallyDiscreteSpace.finite_of_compactSpace_of_hereditarilyLindelofSpace`: a compact,
  hereditarily Lindelöf, sequentially discrete space is finite. By Zorn's lemma there would
  otherwise be a minimal infinite closed set, since the intersection of a chain of closed sets is
  the intersection of countably many of them; and a neighbourhood of one of its points missing
  infinitely many others contradicts minimality.
* `SequentiallyDiscreteSpace.anticompactSpace_of_hereditarilyLindelofSpace`,
  `SequentiallyDiscreteSpace.anticompactSpace_of_countable`: a sequentially discrete space that
  is hereditarily Lindelöf, in particular one that is countable, is anticompact.
* `SequentiallyDiscreteSpace.anticompactSpace_of_gdeltaSpace`,
  `SequentiallyDiscreteSpace.anticompactSpace_of_perfectlyNormalSpace`,
  `SequentiallyDiscreteSpace.anticompactSpace_of_submetrizableSpace`: the same holds if closed
  sets are `Gδ`, in particular in a perfectly normal space, and in a submetrizable space. In
  each case the compact subspaces are hereditarily Lindelöf.
* `SequentiallyDiscreteSpace.anticompactSpace_of_scatteredSpace`: a scattered sequentially
  discrete space is anticompact.
* `SequentiallyDiscreteSpace.anticompactSpace_of_radialSpace`: a radial sequentially discrete
  space is anticompact.
* `SequentiallyDiscreteSpace.anticompactSpace_of_orderTopology`: a sequentially discrete
  linearly ordered space is anticompact.

An anticompact space is coherent (`coherentSpace_of_anticompactSpace`) and well-filtered
(`anticompact_wellFilteredSpace`), and an anticompact `T₁` space is KC
(`kcSpace_of_anticompactSpace_of_t1Space`) and has KC square
(`kcSquare_of_t1Space_of_anticompactSpace`), so each result above gives all of these.

No separation axiom is assumed anywhere.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

namespace SequentiallyDiscreteSpace

/-! ### Separation and thinning -/

/-- A sequentially discrete space is `T₁`: its sequences have unique limits. -/
theorem t1Space [SequentiallyDiscreteSpace X] : T1Space X :=
  have := uniqueSequentialLimitsSpace_of_sequentiallyDiscreteSpace (X := X)
  t1Space_of_uniqueSequentialLimitsSpace

/-- In a sequentially discrete space every point `x` has an open neighbourhood missing infinitely
many points of a given infinite set: otherwise an injective sequence in the set would converge
to `x`. -/
theorem exists_isOpen_infinite_diff [SequentiallyDiscreteSpace X] {A : Set X} (hA : A.Infinite)
    (x : X) : ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ (A \ U).Infinite := by
  by_contra! h
  let a := hA.natEmbedding A
  have ht : Tendsto (fun n ↦ (a n : X)) atTop (𝓝 x) := by
    rw [tendsto_nhds]
    intro U hU hxU
    have hfin : {n | (a n : X) ∉ U}.Finite := by
      refine Set.Finite.of_finite_image (f := fun n ↦ (a n : X))
        ((h U hU hxU).subset ?_)
        (Subtype.val_injective.comp a.injective).injOn
      rintro _ ⟨n, hn, rfl⟩
      exact ⟨(a n).property, hn⟩
    rw [← Nat.cofinite_eq_atTop]
    exact mem_of_superset hfin.compl_mem_cofinite fun n hn ↦ not_not.1 hn
  obtain ⟨N, hN⟩ := eventually_atTop.1 (eventually_eq_of_tendsto _ _ ht)
  have he : a N = a (N + 1) := Subtype.ext ((hN N le_rfl).trans (hN (N + 1) N.le_succ).symm)
  exact N.succ_ne_self (a.injective he).symm

/-- In a sequentially discrete space every finite set has an open neighbourhood missing
infinitely many points of a given infinite set. -/
theorem exists_isOpen_superset_infinite_diff [SequentiallyDiscreteSpace X] {A : Set X}
    (hA : A.Infinite) {E : Set X} (hE : E.Finite) :
    ∃ U : Set X, IsOpen U ∧ E ⊆ U ∧ (A \ U).Infinite := by
  induction E, hE using Set.Finite.induction_on with
  | empty => exact ⟨∅, isOpen_empty, subset_rfl, by simpa using hA⟩
  | @insert x E _ _ ih =>
    obtain ⟨U, hU, hEU, hAU⟩ := ih
    obtain ⟨V, hV, hxV, hAV⟩ := exists_isOpen_infinite_diff hAU x
    exact ⟨U ∪ V, hU.union hV,
      insert_subset (Or.inr hxV) (hEU.trans subset_union_left), by rwa [← sdiff_sdiff]⟩

/-! ### Decreasing sequences of infinite closed sets -/

/-- In a sequentially discrete space the intersection of a decreasing sequence of infinite closed
sets, the first of which is compact, is infinite.

If the intersection `E` were finite, choose a point of each set outside `E`. These points form an
infinite set almost contained in every set of the sequence. Some neighbourhood of `E` misses
infinitely many of them, but by compactness it contains one of the sets. -/
theorem infinite_iInter_of_antitone [SequentiallyDiscreteSpace X] {F : ℕ → Set X} (hF : Antitone F)
    (hc : ∀ n, IsClosed (F n)) (h0 : IsCompact (F 0)) (hi : ∀ n, (F n).Infinite) :
    (⋂ n, F n).Infinite := by
  intro hfin
  choose k hk using fun n ↦ ((hi n).sdiff hfin).nonempty
  have hrange : (range k).Infinite := by
    intro hr
    have := hr.to_subtype
    obtain ⟨z, hz⟩ := Finite.exists_infinite_fiber (rangeFactorization k)
    have hz' : (rangeFactorization k ⁻¹' {z}).Infinite := Set.infinite_coe_iff.1 hz
    have hzmem : (z : X) ∈ ⋂ n, F n := by
      refine mem_iInter.2 fun n ↦ ?_
      obtain ⟨m, hm, hnm⟩ := hz'.exists_gt n
      have hkm : k m = z := congrArg Subtype.val hm
      exact hkm ▸ hF hnm.le (hk m).1
    obtain ⟨m, hm⟩ := hz'.nonempty
    have hkm : k m = z := congrArg Subtype.val hm
    exact (hk m).2 (hkm ▸ hzmem)
  obtain ⟨O, hO, hEO, hinf⟩ := exists_isOpen_superset_infinite_diff hrange hfin
  obtain ⟨N, hN⟩ : ∃ N, F N ⊆ O := by
    by_contra! hne
    obtain ⟨y, hy⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
      (fun n ↦ F n \ O) (fun n ↦ sdiff_subset_sdiff_left (hF n.le_succ))
      (fun n ↦ not_subset.1 (hne n)) (h0.diff hO) (fun n ↦ (hc n).sdiff hO)
    rw [mem_iInter] at hy
    exact (hy 0).2 (hEO (mem_iInter.2 fun n ↦ (hy n).1))
  refine hinf (((finite_Iio N).image k).subset ?_)
  rintro _ ⟨⟨n, rfl⟩, hnO⟩
  refine ⟨n, ?_, rfl⟩
  by_contra hn
  exact hnO (hN (hF (not_lt.1 hn) (hk n).1))

/-! ### Hereditarily Lindelöf spaces -/

/-- A compact, hereditarily Lindelöf, sequentially discrete space is finite.

Otherwise Zorn's lemma gives a minimal infinite closed set: the intersection of a chain of
infinite closed sets is the intersection of countably many of them, because the complement is
Lindelöf, and is therefore infinite by
`SequentiallyDiscreteSpace.infinite_iInter_of_antitone`. But some point of a minimal infinite
closed set has a neighbourhood missing infinitely many of its points. -/
theorem finite_of_compactSpace_of_hereditarilyLindelofSpace [SequentiallyDiscreteSpace X]
    [CompactSpace X] [HereditarilyLindelofSpace X] : Finite X := by
  by_contra hX
  rw [not_finite_iff_infinite] at hX
  let 𝓕 : Set (Set X) := {F | IsClosed F ∧ F.Infinite}
  obtain ⟨M, hM⟩ : ∃ M, Minimal (· ∈ 𝓕) M := by
    refine zorn_superset 𝓕 fun c hc𝓕 hchain ↦ ?_
    rcases c.eq_empty_or_nonempty with rfl | ⟨F₀, hF₀⟩
    · exact ⟨univ, ⟨isClosed_univ, infinite_univ⟩, by simp⟩
    refine ⟨⋂₀ c, ⟨isClosed_sInter fun F hF ↦ (hc𝓕 hF).1, ?_⟩,
      fun F hF ↦ sInter_subset_of_mem hF⟩
    -- Countably many members of the chain have the same intersection.
    obtain ⟨r, hrc, hr, hcover⟩ :=
      (HereditarilyLindelofSpace.isLindelof (⋂₀ c)ᶜ).elim_countable_subcover_image
        (b := c) (c := fun F ↦ Fᶜ) (fun F hF ↦ (hc𝓕 hF).1.isOpen_compl) (by
          intro x hx
          simp only [mem_compl_iff, mem_sInter, not_forall] at hx
          obtain ⟨F, hF, hxF⟩ := hx
          exact mem_biUnion hF hxF)
    obtain ⟨G, hG⟩ := (hr.insert F₀).exists_eq_range (insert_nonempty _ _)
    have hGc : ∀ n, G n ∈ c := fun n ↦
      insert_subset hF₀ hrc (hG ▸ mem_range_self n)
    -- Each initial intersection contains its least member, so it is infinite.
    have hleast : ∀ n, ∃ j, ∀ i ≤ n, G j ⊆ G i := by
      intro n
      induction n with
      | zero => exact ⟨0, fun i hi ↦ by rw [Nat.le_zero.1 hi]⟩
      | succ n ih =>
        obtain ⟨j, hj⟩ := ih
        rcases hchain.total (hGc j) (hGc (n + 1)) with h | h
        · exact ⟨j, fun i hi ↦ (Nat.le_succ_iff.1 hi).elim (hj i) fun he ↦ he ▸ h⟩
        · exact ⟨n + 1, fun i hi ↦
            (Nat.le_succ_iff.1 hi).elim (fun hi ↦ h.trans (hj i hi)) fun he ↦ he ▸ subset_rfl⟩
    let H : ℕ → Set X := fun n ↦ ⋂ i ∈ Iic n, G i
    have hH : (⋂ n, H n).Infinite :=
      infinite_iInter_of_antitone (fun m n hmn ↦ biInter_subset_biInter_left (Iic_subset_Iic.2 hmn))
        (fun n ↦ isClosed_biInter fun i _ ↦ (hc𝓕 (hGc i)).1)
        (isClosed_biInter fun i _ ↦ (hc𝓕 (hGc i)).1).isCompact
        (fun n ↦ by
          obtain ⟨j, hj⟩ := hleast n
          exact (hc𝓕 (hGc j)).2.mono (subset_iInter₂ hj))
    refine hH.mono fun x hx ↦ ?_
    have hxG : ∀ n, x ∈ G n := fun n ↦ mem_iInter₂.1 (mem_iInter.1 hx n) n (mem_Iic.2 le_rfl)
    by_contra hxc
    obtain ⟨F, hFr, hxF⟩ := mem_iUnion₂.1 (hcover hxc)
    obtain ⟨n, rfl⟩ : F ∈ range G := hG ▸ mem_insert_of_mem _ hFr
    exact hxF (hxG n)
  obtain ⟨x, hxM⟩ := hM.prop.2.nonempty
  obtain ⟨U, hU, hxU, hMU⟩ := exists_isOpen_infinite_diff hM.prop.2 x
  exact (hM.le_of_le ⟨hM.prop.1.sdiff hU, hMU⟩ sdiff_subset hxM).2 hxU

/-- A hereditarily Lindelöf sequentially discrete space is anticompact. -/
theorem anticompactSpace_of_hereditarilyLindelofSpace [SequentiallyDiscreteSpace X]
    [HereditarilyLindelofSpace X] : AnticompactSpace X where
  finite_of_isCompact K hK := by
    have : CompactSpace K := isCompact_iff_compactSpace.mp hK
    have := SequentiallyDiscreteSpace.subtype K
    exact Set.finite_coe_iff.mp finite_of_compactSpace_of_hereditarilyLindelofSpace

/-- A countable sequentially discrete space is anticompact. -/
theorem anticompactSpace_of_countable [SequentiallyDiscreteSpace X] [Countable X] :
    AnticompactSpace X :=
  have : HereditarilyLindelofSpace X := ⟨fun s _ ↦ s.to_countable.isLindelof⟩
  anticompactSpace_of_hereditarilyLindelofSpace

/-! ### Spaces whose compact subspaces are hereditarily Lindelöf -/

/-- A sequentially discrete space in which closed sets are `Gδ` is anticompact: its compact
subspaces are hereditarily Lindelöf. -/
theorem anticompactSpace_of_gdeltaSpace [SequentiallyDiscreteSpace X] [GDeltaSpace X] :
    AnticompactSpace X where
  finite_of_isCompact K hK := by
    have : CompactSpace K := isCompact_iff_compactSpace.mp hK
    have : GDeltaSpace K := GDeltaSpace.of_isInducing IsInducing.subtypeVal
    have : HereditarilyLindelofSpace K := GDeltaSpace.hereditarilyLindelof
    have := SequentiallyDiscreteSpace.subtype K
    exact Set.finite_coe_iff.mp finite_of_compactSpace_of_hereditarilyLindelofSpace

/-- A perfectly normal sequentially discrete space is anticompact. -/
theorem anticompactSpace_of_perfectlyNormalSpace [SequentiallyDiscreteSpace X]
    [PerfectlyNormalSpace X] : AnticompactSpace X :=
  have := GDeltaSpace.of_perfectlyNormal (X := X)
  anticompactSpace_of_gdeltaSpace

/-- A compact sequentially discrete space with a continuous injection into a metrizable space is
finite: the injection is an embedding, so the space is compact and metrizable. -/
theorem finite_of_compactSpace_of_injective_metrizable {Y : Type*} [TopologicalSpace Y]
    [TopologicalSpace.MetrizableSpace Y] [SequentiallyDiscreteSpace X] [CompactSpace X] {f : X → Y}
    (hf : Continuous f) (hinj : Function.Injective f) : Finite X := by
  have : TopologicalSpace.MetrizableSpace X :=
    (hf.isClosedEmbedding hinj).isEmbedding.metrizableSpace
  have := GDeltaSpace.of_perfectlyNormal (X := X)
  have : HereditarilyLindelofSpace X := GDeltaSpace.hereditarilyLindelof
  exact finite_of_compactSpace_of_hereditarilyLindelofSpace

/-- A submetrizable sequentially discrete space is anticompact: a compact subspace has the same
topology in the coarser metrizable topology. -/
theorem anticompactSpace_of_submetrizableSpace [SequentiallyDiscreteSpace X]
    [SubmetrizableSpace X] : AnticompactSpace X where
  finite_of_isCompact K hK := by
    let τ : TopologicalSpace K := inferInstance
    have hc : CompactSpace K := isCompact_iff_compactSpace.mp hK
    have hd := SequentiallyDiscreteSpace.subtype K
    have hf : Continuous (Subtype.val : K → X) := continuous_subtypeVal
    obtain ⟨t, hle, ht⟩ := SubmetrizableSpace.exists_metrizable_le (X := X)
    exact Set.finite_coe_iff.mp (@finite_of_compactSpace_of_injective_metrizable K τ X t ht hd hc
      Subtype.val (continuous_le_rng hle hf) Subtype.val_injective)

/-! ### Scattered spaces -/

/-- Call an open set *thin* if the closed sets it contains are finite. In a sequentially discrete
space a closed set covered by finitely many thin sets is finite. -/
private theorem finite_of_subset_sUnion [SequentiallyDiscreteSpace X] {t : Set (Set X)}
    (ht : t.Finite)
    (hthin : ∀ V ∈ t, IsOpen V ∧ ∀ C : Set X, IsClosed C → C ⊆ V → C.Finite)
    {C : Set X} (hC : IsClosed C) (hCt : C ⊆ ⋃₀ t) : C.Finite := by
  induction t, ht using Set.Finite.induction_on generalizing C with
  | empty => exact (subset_empty_iff.1 (by simpa using hCt)) ▸ finite_empty
  | @insert V t _ _ ih =>
    have hopen : IsOpen (⋃₀ t) := isOpen_sUnion fun W hW ↦ (hthin W (mem_insert_of_mem _ hW)).1
    have hE : (C \ ⋃₀ t).Finite := by
      refine (hthin V (mem_insert _ _)).2 _ (hC.sdiff hopen) ?_
      rintro x ⟨hxC, hxt⟩
      rw [sUnion_insert] at hCt
      exact (hCt hxC).resolve_right hxt
    by_contra hCinf
    obtain ⟨O, hO, hEO, hinf⟩ := exists_isOpen_superset_infinite_diff hCinf hE
    refine hinf (ih (fun W hW ↦ hthin W (mem_insert_of_mem _ hW)) (hC.sdiff hO) ?_)
    rintro x ⟨hxC, hxO⟩
    by_contra hxt
    exact hxO (hEO ⟨hxC, hxt⟩)

/-- A compact, scattered, sequentially discrete space is finite.

Call an open set thin if the closed sets it contains are finite. By compactness every closed set
inside the union `G` of the thin sets is finite. If `G` is not the whole space, its complement has
an isolated point `p`, with an open neighbourhood `V` meeting the complement only in `p`. Since
`V` is not thin it contains an infinite closed set `C`, and a neighbourhood `O` of `p` misses
infinitely many points of `C`. Then `C \ O` is an infinite closed subset of `G`. -/
theorem finite_of_compactSpace_of_scatteredSpace [SequentiallyDiscreteSpace X] [CompactSpace X]
    [ScatteredSpace X] : Finite X := by
  let 𝒯 : Set (Set X) := {V | IsOpen V ∧ ∀ C : Set X, IsClosed C → C ⊆ V → C.Finite}
  have hfin : ∀ D : Set X, IsClosed D → D ⊆ ⋃₀ 𝒯 → D.Finite := by
    intro D hD hDG
    rw [sUnion_eq_biUnion] at hDG
    obtain ⟨t, ht𝒯, ht, hDt⟩ :=
      hD.isCompact.elim_finite_subcover_image (b := 𝒯) (c := id) (fun V hV ↦ hV.1) hDG
    exact finite_of_subset_sUnion ht (fun V hV ↦ ht𝒯 hV) hD (by rwa [sUnion_eq_biUnion])
  rcases (⋃₀ 𝒯)ᶜ.eq_empty_or_nonempty with hT | hT
  · rw [compl_empty_iff] at hT
    exact Set.finite_univ_iff.1 (hfin univ isClosed_univ hT.ge)
  obtain ⟨p, hpT, U, hU, hUT⟩ := ScatteredSpace.exists_isolated hT
  obtain ⟨V, hVU, hV, hpV⟩ := mem_nhds_iff.1 hU
  obtain ⟨C, hC, hCV, hCinf⟩ : ∃ C : Set X, IsClosed C ∧ C ⊆ V ∧ C.Infinite := by
    by_contra! h
    exact hpT (mem_sUnion_of_mem hpV ⟨hV, fun C hC hCV ↦ h C hC hCV⟩)
  obtain ⟨O, hO, hpO, hinf⟩ := exists_isOpen_infinite_diff hCinf p
  refine (hinf (hfin _ (hC.sdiff hO) ?_)).elim
  rintro x ⟨hxC, hxO⟩
  by_contra hxT
  exact hxO ((hUT ⟨hVU (hCV hxC), hxT⟩ : x = p) ▸ hpO)

/-- A scattered sequentially discrete space is anticompact. -/
theorem anticompactSpace_of_scatteredSpace [SequentiallyDiscreteSpace X] [ScatteredSpace X] :
    AnticompactSpace X where
  finite_of_isCompact K hK := by
    have : CompactSpace K := isCompact_iff_compactSpace.mp hK
    have : ScatteredSpace K :=
      ScatteredSpace.of_injective Subtype.val_injective continuous_subtypeVal
    have := SequentiallyDiscreteSpace.subtype K
    exact Set.finite_coe_iff.mp finite_of_compactSpace_of_scatteredSpace

/-! ### Radial spaces -/

/-- A radial sequentially discrete space is anticompact.

A countably infinite subset `A` of a compact set has an accumulation point `x`. By radiality a
well-ordered subset of `A \ {x}` converges to `x`. It is countable, so a sequence in it converges
to `x`, although none of its terms is `x`. -/
theorem anticompactSpace_of_radialSpace [SequentiallyDiscreteSpace X] [RadialSpace X] :
    AnticompactSpace X where
  finite_of_isCompact K hK := by
    by_contra hKinf
    let a := (show K.Infinite from hKinf).natEmbedding K
    let A : Set X := range fun n ↦ (a n : X)
    have hAinf : A.Infinite :=
      infinite_range_of_injective (Subtype.val_injective.comp a.injective)
    have hAK : A ⊆ K := by
      rintro _ ⟨n, rfl⟩
      exact (a n).property
    obtain ⟨x, -, hx⟩ := hAinf.exists_accPt_of_subset_isCompact hK hAK
    rw [accPt_principal_iff_clusterPt, ← mem_closure_iff_clusterPt] at hx
    obtain ⟨S, _, _, _, hSA, hS⟩ := RadialSpace.out (A \ {x}) x hx
    have : Countable S := ((countable_range _).mono (hSA.trans sdiff_subset)).to_subtype
    obtain ⟨u, hu⟩ := (atTop : Filter S).exists_seq_tendsto
    obtain ⟨n, hn⟩ := (eventually_eq_of_tendsto _ x (hS.comp hu)).exists
    exact (hSA (u n).property).2 hn

/-! ### Linearly ordered spaces -/

/-- A sequentially discrete linearly ordered space is anticompact: an infinite compact set
contains a strictly monotone sequence, which converges to its supremum or infimum. -/
theorem anticompactSpace_of_orderTopology [LinearOrder X] [OrderTopology X]
    [SequentiallyDiscreteSpace X] : AnticompactSpace X where
  finite_of_isCompact K hK := by
    by_contra hKinf
    let a := (show K.Infinite from hKinf).natEmbedding K
    obtain ⟨g, hg⟩ := exists_increasing_or_nonincreasing_subseq (· < ·) fun n ↦ (a n : X)
    let u : ℕ → X := fun n ↦ a (g n)
    have huinj : Function.Injective u :=
      (Subtype.val_injective.comp a.injective).comp g.injective
    have hcl : IsCompact (closure (range u)) := by
      refine hK.of_isClosed_subset isClosed_closure (closure_minimal ?_ hK.isClosed)
      rintro _ ⟨n, rfl⟩
      exact (a (g n)).property
    have hne : (closure (range u)).Nonempty := (range_nonempty u).closure
    have key : ∀ x, ¬Tendsto u atTop (𝓝 x) := fun x hx ↦ by
      obtain ⟨N, hN⟩ := eventually_atTop.1 (eventually_eq_of_tendsto _ _ hx)
      exact N.succ_ne_self (huinj ((hN N le_rfl).trans (hN (N + 1) N.le_succ).symm)).symm
    rcases hg with hinc | hdec
    · obtain ⟨x, -, hx⟩ := hcl.exists_isLUB hne
      rw [← isLUB_iff_of_subset_of_subset_closure subset_closure subset_rfl] at hx
      refine key x (tendsto_atTop_isLUB (fun m n hmn ↦ ?_) hx)
      exact hmn.lt_or_eq.elim (fun h ↦ (hinc m n h).le) fun h ↦ h ▸ le_rfl
    · obtain ⟨x, -, hx⟩ := hcl.exists_isGLB hne
      rw [← isGLB_iff_of_subset_of_subset_closure subset_closure subset_rfl] at hx
      refine key x (tendsto_atTop_isGLB (fun m n hmn ↦ ?_) hx)
      exact hmn.lt_or_eq.elim (fun h ↦ not_lt.1 (hdec m n h)) fun h ↦ h ▸ le_rfl

end SequentiallyDiscreteSpace

end TopologyByExample

end
end _Consolidated_002
