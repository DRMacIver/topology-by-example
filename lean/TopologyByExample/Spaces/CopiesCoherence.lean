/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.T1CoreCompactCopies
import all TopologyByExample.Spaces.T1CoreCompactCopies
import all TopologyByExample.Spaces.DomainTheoryFrontierSpaces
public import TopologyByExample.Operators.SmythPowerdomain.Basic

/-!
# Failure of coherence for countably many copies of the Hofmann–Lawson space

A section over a subset of a principal upper set becomes compact on adding
any one higher-index copy of the lower bound. Coherence would therefore
force every subset of a principal upper set to be compact.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CopiesCoherence

open OpenProblems.Solutions.TbeOp4888

private theorem section_tendsto {X : Type} [TopologicalSpace X] {x : X} {S : Set X}
    (hs : ∀ y ∈ S, SpecLE x y) (n : ℕ) :
    Tendsto (fun y : S ↦ (⟨y.val, 0⟩ : Copies X)) cofinite (𝓝 ⟨x, n⟩) := by
  let f : S → Copies X := fun y ↦ ⟨y.val, 0⟩
  have hi : Function.Injective f := fun _ _ h ↦ Subtype.ext (congrArg Copies.base h)
  apply tendsto_nhds_generateFrom_iff.mpr
  rintro _ ⟨U, hu, F, hf, rfl⟩ hx
  refine mem_of_superset (hf.preimage hi.injOn).compl_mem_cofinite ?_
  intro y hy
  exact ⟨specLE_iff_forall_isOpen.mp (hs y.val y.property) U hu hx.1, hy⟩

/-- Coherence of the space of copies forces every subset of a principal upper set
of the original space to be compact. -/
theorem compact_of_coherent {X : Type} [TopologicalSpace X] [CoherentSpace (Copies X)]
    {x : X} {S : Set X} (hs : ∀ y ∈ S, SpecLE x y) : IsCompact S := by
  let f : S → Copies X := fun y ↦ ⟨y.val, 0⟩
  have hc (n : ℕ) : IsCompact (insert (⟨x, n⟩ : Copies X) (range f)) := by
    apply Tendsto.isCompact_insert_range_of_cofinite
    exact section_tendsto hs n
  have hk := CoherentSpace.isCompact_inter _ _ (hc 1) (SmythPowerdomain.isSaturated_of_t1Space _)
    (hc 2) (SmythPowerdomain.isSaturated_of_t1Space _)
  have he : insert (⟨x, 1⟩ : Copies X) (range f) ∩ insert ⟨x, 2⟩ (range f) = range f := by
    ext y
    simp only [mem_inter_iff, mem_insert_iff]
    have : (⟨x, 1⟩ : Copies X) ≠ ⟨x, 2⟩ := by simp
    grind
  rw [he] at hk
  have hm : Copies.base '' range f = S := by
    rw [← range_comp]
    exact Subtype.range_val
  simpa only [hm] using hk.image isOpenQuotientMap_base.continuous

/-- The space of copies of Hofmann–Lawson is not coherent. -/
theorem not_coherentSpace : ¬CoherentSpace (Copies HofmannLawsonSpace) := by
  intro h
  obtain ⟨p⟩ := (inferInstance : Nonempty HofmannLawsonSpace)
  let S := {q : HofmannLawsonSpace | p.val.1 = q.val.1 ∧ q.val.2.val.val < p.val.2.val.val}
  have higher {a : ℝ} (ha : 0 ≤ a) (hp : a < p.val.2.val.val) :
      ∃ q ∈ S, a < q.val.2.val.val := by
    obtain ⟨z, hz, hz', he⟩ := exists_matching_lowerOpenUnit p.val.1.val ha hp
      p.val.2.val.property.2.le
    exact ⟨⟨(p.val.1, z), he⟩, ⟨rfl, hz'⟩, hz⟩
  have hc : IsCompact S := compact_of_coherent (x := p)
    fun _ hq ↦ HofmannLawsonSpace.specLE_iff.mpr ⟨hq.1, hq.2.le⟩
  obtain ⟨q, hq, _⟩ := higher le_rfl p.val.2.val.property.1
  have ht := continuous_snd.comp HofmannLawsonSpace.isEmbedding_val.continuous
  obtain ⟨_, ⟨z, hz, rfl⟩, hm⟩ := LowerOpenUnit.exists_max_of_isCompact
    (hc.image ht) ((show S.Nonempty from ⟨q, hq⟩).image _)
  obtain ⟨r, hr, hzr⟩ := higher z.val.2.val.property.1.le hz.2
  exact hzr.not_ge (hm _ (mem_image_of_mem _ hr))

/-- The projection onto the Hofmann–Lawson space is surjective. -/
theorem not_countable : ¬Countable (Copies HofmannLawsonSpace) :=
  fun _ ↦ HofmannLawsonSpace.not_countable isOpenQuotientMap_base.surjective.countable

/-- The continuous projection has noncompact image. -/
theorem not_compactSpace : ¬CompactSpace (Copies HofmannLawsonSpace) :=
  fun _ ↦ HofmannLawsonSpace.not_compactSpace
    (isOpenQuotientMap_base.surjective.compactSpace isOpenQuotientMap_base.continuous)

/-- Baireness descends along the open quotient projection. -/
theorem not_baireSpace : ¬BaireSpace (Copies HofmannLawsonSpace) :=
  fun _ ↦ HofmannLawsonSpace.not_baireSpace isOpenQuotientMap_base.baireSpace

private theorem exists_outside : ∃ x : Set.Icc (0 : ℝ) 1, x.val ∉ hofmannLawsonDiagSet := by
  obtain ⟨a, ha⟩ := hlParam_surjective hlParamDefault
  let z := (BernsteinRecursion.pairs hlInterval mk_hlInterval a).2
  have hz : z ∈ Set.Icc (0 : ℝ) 1 := by
    have hmem : z ∈ hlInterval a := (BernsteinRecursion.pairs_spec hlInterval mk_hlInterval a).2.1
    simpa only [hlInterval, ha, hlParamDefault, Rat.cast_zero, Rat.cast_one] using hmem
  refine ⟨⟨z, hz⟩, ?_⟩
  rintro ⟨b, hb, _⟩
  exact disjoint_left.mp (BernsteinRecursion.disjoint_ranges hlInterval mk_hlInterval)
    (show z ∈ range (fun i ↦ (BernsteinRecursion.pairs hlInterval mk_hlInterval i).1)
      from ⟨b, hb.symm⟩) ⟨a, rfl⟩

/-- A countable neighbourhood base at a copy would force countably many
generizations of the original point. Irrational vertical fibres rule this out. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology (Copies HofmannLawsonSpace) := by
  intro h
  obtain ⟨x, hx⟩ := exists_outside
  obtain ⟨z, hz, hz', he⟩ := exists_matching_lowerOpenUnit x.val le_rfl zero_lt_one le_rfl
  let p : HofmannLawsonSpace := ⟨(x, z), he⟩
  let S := {q : HofmannLawsonSpace | SpecLE p q}
  have ht := section_tendsto (S := S) (x := p) (fun _ hq ↦ hq) 1
  have hc := ht.countable_compl_preimage_ker
  rw [ker_nhds] at hc
  have hu : (univ : Set S).Countable := by
    apply hc.mono
    intro q _
    simp
  have : Countable S := countable_univ_iff.mp hu
  have hs := (countable_range fun q : S ↦ q.val.val.2.val.val).union
    (countable_range fun r : ℚ ↦ (r : ℝ))
  apply hz.not_ge
  apply Cardinal.Real.Ioo_countable_iff.mp
  apply hs.mono
  intro t ht
  by_cases hr : ∃ q : ℚ, (q : ℝ) = t
  · exact .inr hr
  let q : HofmannLawsonSpace := ⟨(x, ⟨⟨t, ht.1, ht.2.trans hz'⟩⟩), iff_of_false hx hr⟩
  exact .inl ⟨⟨q, HofmannLawsonSpace.specLE_iff.mpr ⟨rfl, ht.2.le⟩⟩, rfl⟩

end TopologyByExample.CopiesCoherence
