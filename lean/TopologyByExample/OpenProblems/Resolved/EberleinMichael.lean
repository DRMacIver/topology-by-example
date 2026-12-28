/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
public import TopologyByExample.OpenProblems.Resolved.EberleinLuzin
import TopologyByExample.Cardinals.SpacesGchFrontier

/-!
# A Lindelöf subspace of an Eberlein compactum which is not a Lindelöf `Σ`-space

Let `C` be an uncountable subset of the unit interval all of whose closed subsets are countable, for
example one half of a Bernstein partition. The interval with an isolated point attached over every
point of `C` is an Eberlein compactum. Its subspace consisting of the isolated points and of the
points of the interval outside `C` is Lindelöf, because an open set that contains all points outside
`C` contains all but countably many points. This is Michael's space whose product with the separable
metrizable space `C` is not Lindelöf. The product of a Lindelöf `Σ`-space with a separable
metrizable space is Lindelöf, so the subspace is not a Lindelöf `Σ`-space.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Cardinal TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.EberleinMichael

open Attach EberleinLuzin

/-- The product of a compact space and a Lindelöf space is Lindelöf. -/
theorem lindelofSpace_prod {K Y : Type} [TopologicalSpace K] [TopologicalSpace Y] [CompactSpace K]
    [LindelofSpace Y] : LindelofSpace (K × Y) := by
  classical
  refine ⟨isLindelof_of_countable_subcover fun {ι} U hU hcov ↦ ?_⟩
  have h (y : Y) : ∃ (t : Finset ι) (W : Set Y), IsOpen W ∧ y ∈ W ∧
      (univ : Set K) ×ˢ W ⊆ ⋃ i ∈ t, U i := by
    obtain ⟨t, ht⟩ := ((isCompact_univ (X := K)).prod (isCompact_singleton (x := y))
      ).elim_finite_subcover U hU ((subset_univ _).trans hcov)
    obtain ⟨V, W, -, hW, hV, hyW, hs⟩ := generalized_tube_lemma isCompact_univ
      (isCompact_singleton (x := y)) (isOpen_biUnion fun i _ ↦ hU i) ht
    exact ⟨t, W, hW, hyW rfl, (prod_mono hV Subset.rfl).trans hs⟩
  choose t W hW hyW hs using h
  obtain ⟨T, hT, hTW⟩ := isLindelof_univ.elim_countable_subcover W hW
    fun y _ ↦ mem_iUnion.2 ⟨y, hyW y⟩
  refine ⟨⋃ y ∈ T, (t y : Set ι), hT.biUnion fun y _ ↦ (t y).countable_toSet, ?_⟩
  rintro ⟨k, y⟩ -
  obtain ⟨y', hy', hy⟩ := mem_iUnion₂.1 (hTW (mem_univ y))
  have hky : (k, y) ∈ (Set.univ : Set K) ×ˢ W y' := ⟨mem_univ k, hy⟩
  obtain ⟨i, hi, hi'⟩ := mem_iUnion₂.1 (hs y' hky)
  exact mem_biUnion (mem_biUnion hy' hi) hi'

theorem mk_closed_le {X : Type} [TopologicalSpace X] [SecondCountableTopology X] :
    #{S : Set X // IsClosed S} ≤ 𝔠 := by
  have h : #{S : Set X // IsClosed S} ≤ #(Set (countableBasis X)) := by
    refine mk_le_of_injective (f := fun U ↦ {b | b.val ⊆ U.valᶜ}) fun U V h ↦ Subtype.ext ?_
    have key (U V : {S : Set X // IsClosed S}) (h : {b : countableBasis X | b.val ⊆ U.valᶜ} ⊆
        {b | b.val ⊆ V.valᶜ}) : U.valᶜ ⊆ V.valᶜ := by
      intro x hx
      obtain ⟨b, hb, hxb, hbU⟩ :=
        (isBasis_countableBasis X).exists_subset_of_mem_open hx U.property.isOpen_compl
      exact h (show (⟨b, hb⟩ : countableBasis X).val ⊆ U.valᶜ from hbU) hxb
    exact compl_injective ((key U V h.subset).antisymm (key V U h.superset))
  refine h.trans ?_
  rw [mk_set, ← two_power_aleph0]
  exact power_le_power_left two_ne_zero
    (le_aleph0_iff_set_countable.mpr (countable_countableBasis X))

/-- An uncountable subset of the unit interval all of whose closed subsets are countable. -/
theorem exists_uncountable_thin : ∃ C : Set unitInterval, ¬ C.Countable ∧
    ∀ F : Set unitInterval, IsClosed F → F ⊆ C → F.Countable := by
  let T := {F : Set unitInterval // IsClosed F ∧ ¬ F.Countable}
  have hI : #unitInterval = 𝔠 := mk_Icc_real zero_lt_one
  have hT (F : T) : #F.val = 𝔠 := by
    refine le_antisymm ((mk_set_le _).trans hI.le) ?_
    obtain ⟨f, hf, -, hinj⟩ :=
      F.property.1.exists_nat_bool_injection_of_not_countable F.property.2
    rw [← two_power_aleph0, ← mk_nat, ← mk_bool, power_def]
    exact mk_le_of_injective (f := fun x ↦ (⟨f x, hf (mem_range_self x)⟩ : F.val))
      fun x y h ↦ hinj (congrArg Subtype.val h)
  have : Nonempty T := ⟨⟨univ, isClosed_univ, fun h ↦ by
    have h2 := (le_aleph0_iff_set_countable.2 h)
    rw [mk_univ, hI] at h2
    exact absurd h2 (not_le.2 aleph0_lt_continuum)⟩⟩
  have hle : #T ≤ #(𝔠 : Cardinal.{0}).ord.ToType := by
    rw [mk_toType, card_ord]
    exact (mk_subtype_mono fun F hF ↦ hF.1).trans mk_closed_le
  obtain ⟨f, hf⟩ := Cardinals.exists_surj_of_le_mk hle
  obtain ⟨E, Z, -, -, hEZ, hE, hZ⟩ := Cardinals.exists_bernstein_split aleph0_le_continuum
    (D := (∅ : Set unitInterval)) (by rw [mk_eq_zero]; exact continuum_pos)
    (fun α ↦ (f α).val) fun α ↦ hT _
  refine ⟨E, fun h ↦ ?_, fun F hF hFE ↦ ?_⟩
  · have h2 := (le_aleph0_iff_set_countable.2 h)
    rw [hE] at h2
    exact absurd h2 (not_le.2 aleph0_lt_continuum)
  · by_contra hc
    obtain ⟨α, hα⟩ := hf ⟨F, hF, hc⟩
    obtain ⟨z, hz, hz'⟩ := hZ α
    rw [hα] at hz'
    exact disjoint_left.1 hEZ (hFE hz') hz

variable {C : Set unitInterval}

/-- The isolated points and the points of the interval outside `C`. -/
def lin (C : Set unitInterval) : Set (Dup C) := {z | ∀ b, z = base (att C) b → b ∉ C}

theorem block_mem (x : C) : block (att C) x () ∈ lin C :=
  fun b hb ↦ (block_ne_base _ _ _ b hb).elim

theorem lindelof_lin (hC : ∀ F : Set unitInterval, IsClosed F → F ⊆ C → F.Countable) :
    LindelofSpace (lin C) := by
  classical
  refine isLindelof_iff_lindelofSpace.1 (isLindelof_of_countable_subcover fun {ι} U hU hcov ↦ ?_)
  have h (b : (Cᶜ : Set unitInterval)) : ∃ (i : ι) (O : Set unitInterval) (E : Finset C),
      IsOpen O ∧ (b : unitInterval) ∈ O ∧ (∀ c ∈ O, base (att C) c ∈ U i) ∧
      ∀ x ∉ E, ∀ p, att C x p ∈ O → block (att C) x p ∈ U i := by
    have hb : base (att C) b ∈ lin C := fun b' hb' ↦ by
      rw [← base_injective _ hb']
      exact b.property
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov hb)
    obtain ⟨O, E, hO, hbO, hOU, hE⟩ := exists_nhds (hU i) hi
    exact ⟨i, O, E, hO, hbO, hOU, hE⟩
  choose i O E hO hbO hbase hblk using h
  obtain ⟨T, hT, hTO⟩ := isOpen_iUnion_countable O hO
  have hF : ((⋃ b, O b)ᶜ : Set unitInterval).Countable :=
    hC _ (isOpen_iUnion hO).isClosed_compl fun x hx ↦ by
      by_contra hxC
      exact hx (mem_iUnion.2 ⟨⟨x, hxC⟩, hbO _⟩)
  let Bad : Set C := {x | (x : unitInterval) ∈ (⋃ b, O b)ᶜ} ∪ ⋃ b ∈ T, (E b : Set C)
  have hBad : Bad.Countable :=
    (hF.preimage_of_injOn Subtype.val_injective.injOn).union
      (hT.biUnion fun b _ ↦ (E b).countable_toSet)
  choose j hj using fun x : C ↦ mem_iUnion.1 (hcov (block_mem x))
  refine ⟨i '' T ∪ j '' Bad, (hT.image _).union (hBad.image _), fun z hz ↦ ?_⟩
  rcases cases (att C) z with ⟨b, rfl⟩ | ⟨x, ⟨⟩, rfl⟩
  · have hb : b ∈ ⋃ b ∈ T, O b := hTO ▸ mem_iUnion.2 ⟨⟨b, hz b rfl⟩, hbO _⟩
    obtain ⟨b', hb', hbO'⟩ := mem_iUnion₂.1 hb
    exact mem_biUnion (Or.inl (mem_image_of_mem _ hb')) (hbase b' b hbO')
  · by_cases hx : x ∈ Bad
    · exact mem_biUnion (Or.inr (mem_image_of_mem _ hx)) (hj x)
    · have h1 : (x : unitInterval) ∈ ⋃ b, O b := by
        by_contra h
        exact hx (Or.inl h)
      rw [← hTO] at h1
      obtain ⟨b', hb', hbO'⟩ := mem_iUnion₂.1 h1
      refine mem_biUnion (Or.inl (mem_image_of_mem _ hb')) (hblk b' x (fun h ↦ hx ?_) () hbO')
      exact Or.inr (mem_biUnion hb' h)

/-- The subspace is not a Lindelöf `Σ`-space. -/
theorem not_lindelofSigma (hC : ¬ C.Countable) : ¬ IsLindelofSigmaSpace (lin C) := by
  rintro ⟨-, K, M, _, _, F, f, hK, -, hMs, hMm, hF, hf, hfs⟩
  let := metrizableSpaceMetric M
  have : SecondCountableTopology M := UniformSpace.secondCountable_of_separable M
  have h1 : LindelofSpace (K × M × C) := lindelofSpace_prod
  let g : F × C → K × M × C := fun p ↦ (p.1.val.1, p.1.val.2, p.2)
  have hg : IsClosedEmbedding g := by
    have : g = (Homeomorph.prodAssoc K M C) ∘ Prod.map Subtype.val id := rfl
    rw [this]
    exact (Homeomorph.prodAssoc K M C).isClosedEmbedding.comp
      (hF.isClosedEmbedding_subtypeVal.prodMap .id)
  have h2 : LindelofSpace (F × C) := hg.LindelofSpace
  let D : Set (F × C) := {p | proj (att C) (f p.1 : Dup C) = p.2}
  have hD : IsClosed D := isClosed_eq
    ((continuous_proj _).comp (continuous_subtypeVal.comp (hf.comp continuous_fst)))
    (continuous_subtypeVal.comp continuous_snd)
  have h3 : LindelofSpace D := hD.isClosedEmbedding_subtypeVal.LindelofSpace
  -- on `D` the second coordinate is locally constant
  have hloc (p : D) : {q : D | q.val.2 = p.val.2} ∈ 𝓝 p := by
    have hmem (q : D) (c : C) (hc : q.val.2 = c) : (f q.val.1 : Dup C) = block (att C) c () := by
      have hq : proj (att C) (f q.val.1 : Dup C) = q.val.2 := q.property
      rcases cases (att C) (f q.val.1 : Dup C) with ⟨b, hb⟩ | ⟨x, ⟨⟩, hx⟩
      · rw [hb, proj_base] at hq
        exact ((f q.val.1).property b hb (hq ▸ q.val.2.property)).elim
      · rw [hx, proj_block] at hq
        rw [hx, ← hc, show x = q.val.2 from Subtype.ext hq]
    have ho : IsOpen {q : D | (f q.val.1 : Dup C) ∈ range (block (att C) p.val.2)} :=
      (isClopen_range_block (continuous_att C) p.val.2).2.preimage
        (continuous_subtypeVal.comp (hf.comp (continuous_fst.comp continuous_subtypeVal)))
    refine Filter.mem_of_superset (ho.mem_nhds ⟨(), (hmem p _ rfl).symm⟩) ?_
    rintro q ⟨x, hx⟩
    rw [hmem q _ rfl] at hx
    exact (block_index _ hx).symm
  obtain ⟨t, ht, htc⟩ := LindelofSpace.elim_nhds_subcover _ hloc
  refine hC ((ht.image fun p : D ↦ (p.val.2 : unitInterval)).mono fun c hc ↦ ?_)
  obtain ⟨q, hq⟩ := hfs ⟨_, block_mem ⟨c, hc⟩⟩
  have hqD : (q, (⟨c, hc⟩ : C)) ∈ D := by
    change proj (att C) (f q : Dup C) = c
    rw [hq]
    rfl
  obtain ⟨p, hp, hp'⟩ := mem_iUnion₂.1 (htc ▸ mem_univ (⟨_, hqD⟩ : D))
  exact ⟨p, hp, (congrArg Subtype.val (show (⟨c, hc⟩ : C) = p.val.2 from hp')).symm⟩

/-- TBE-OP-1362: a Lindelöf subspace of an Eberlein compactum need not be a Lindelöf `Σ`-space. -/
theorem op1362 : ¬ QagtPartQ2.TkachukEberleinLindelofSubspaceIsLindelofSigma := by
  intro h
  obtain ⟨C, hC, hthin⟩ := exists_uncountable_thin
  exact not_lindelofSigma hC
    (h (Dup C) inferInstance t2Space eberlein (lin C) (lindelof_lin hthin))

end TopologyByExample.OpenProblems.Resolved.EberleinMichael
