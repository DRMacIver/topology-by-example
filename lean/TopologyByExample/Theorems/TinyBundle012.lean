/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Bases
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Compactness.Lindelof
public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Theorems.CofiniteTopology
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.TinyBundle006

/-!
# `TopologyByExample.Theorems.TinyBundle012`

Antichain bundle of 5 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.OnePointCompactification
section _Consolidated_001

/-!
# Dense neighbourhoods and the one-point compactification

A point all of whose neighbourhoods are dense forces strong restrictions on a space: every
continuous map from the space to a Hausdorff space is constant, and the space is not semiregular
unless the point's only neighbourhood is the whole space. In the one-point compactification
`OnePoint X` the point at infinity has this property exactly when every closed compact subset of
`X` has empty interior. We also characterise when `OnePoint X` is connected and show that the
one-point compactification of a first countable space is sequentially compact.

## Main statements

* `TopologyByExample.apply_eq_of_forall_mem_nhds_dense`: if every neighbourhood of a point is
  dense, every continuous map to a Hausdorff space is constant.
* `TopologyByExample.not_semiregularSpace_of_forall_mem_nhds_dense`: if every neighbourhood of a
  point is dense and one of them is not the whole space, the space is not semiregular.
* `TopologyByExample.forall_mem_nhds_infty_dense_iff`: every neighbourhood of the point at
  infinity of `OnePoint X` is dense if and only if every closed compact subset of `X` has empty
  interior.
* `TopologyByExample.preconnectedSpace_onePoint_iff`: `OnePoint X` is connected if and only if the
  only compact clopen subset of `X` is the empty set.
* `TopologyByExample.seqCompactSpace_onePoint_of_firstCountableTopology`: the one-point
  compactification of a first countable space is sequentially compact.

## Tags

one-point compactification, dense neighbourhood, semiregular, connected, sequentially compact

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample

/-! ### Points all of whose neighbourhoods are dense -/

section DenseNhds

variable {X : Type*} [TopologicalSpace X]

/-- If every neighbourhood of `x` is dense, then every continuous map `f` from `X` to a Hausdorff
space is constant: if `f y ≠ f x`, disjoint open neighbourhoods of `f y` and `f x` would pull back
to a nonempty open set and a neighbourhood of `x` that do not meet. -/
theorem apply_eq_of_forall_mem_nhds_dense {Y : Type*} [TopologicalSpace Y] [T2Space Y] {x : X}
    (hx : ∀ s ∈ 𝓝 x, Dense s) {f : X → Y} (hf : Continuous f) (y : X) : f y = f x := by
  by_contra h
  obtain ⟨U, V, hU, hV, hyU, hxV, hUV⟩ := t2_separation h
  obtain ⟨z, hzU, hzV⟩ := (hx _ ((hV.preimage hf).mem_nhds hxV)).inter_open_nonempty _
    (hU.preimage hf) ⟨y, hyU⟩
  exact disjoint_left.1 hUV hzU hzV

/-- If every neighbourhood of `x` is dense and some neighbourhood of `x` is not the whole space,
then `X` is not semiregular: a regular open set containing `x` is dense, so it is the interior of
the whole space. -/
theorem not_semiregularSpace_of_forall_mem_nhds_dense {x : X} (hx : ∀ s ∈ 𝓝 x, Dense s)
    {s : Set X} (hs : s ∈ 𝓝 x) (hne : s ≠ univ) : ¬SemiregularSpace X := fun h ↦ by
  obtain ⟨t, ht, hxt, hts⟩ := h.isTopologicalBasis.mem_nhds_iff.1 hs
  have ht' : interior (closure t) = t := ht
  have hto : IsOpen t := ht' ▸ isOpen_interior
  rw [(hx t (hto.mem_nhds hxt)).closure_eq, interior_univ] at ht'
  exact hne (eq_univ_of_univ_subset (ht' ▸ hts))

end DenseNhds

/-! ### The one-point compactification -/

section OnePoint

variable {X : Type*} [TopologicalSpace X]

/-- Every neighbourhood of the point at infinity of `OnePoint X` is dense if and only if every
closed compact subset of `X` has empty interior. -/
theorem forall_mem_nhds_infty_dense_iff :
    (∀ s ∈ 𝓝 (∞ : OnePoint X), Dense s) ↔
      ∀ K : Set X, IsClosed K → IsCompact K → interior K = ∅ := by
  constructor
  · intro h K hKc hK
    by_contra hne
    obtain ⟨x, hx⟩ := ne_empty_iff_nonempty.1 hne
    have hW : ((↑) '' Kᶜ ∪ {∞} : Set (OnePoint X)) ∈ 𝓝 ∞ :=
      hasBasis_nhds_infty.mem_of_mem ⟨hKc, hK⟩
    obtain ⟨z, ⟨y, hy, rfl⟩, hzW⟩ := (h _ hW).inter_open_nonempty ((↑) '' interior K)
      (isOpen_image_coe.2 isOpen_interior) ⟨x, x, hx, rfl⟩
    rcases hzW with ⟨y', hy', hyy'⟩ | hinf
    · exact hy' (coe_injective hyy' ▸ interior_subset hy)
    · exact coe_ne_infty y hinf
  · intro h s hs
    obtain ⟨K, ⟨hKc, hK⟩, hKs⟩ := hasBasis_nhds_infty.mem_iff.1 hs
    refine Dense.mono hKs (dense_iff_inter_open.2 fun U hU ⟨z, hz⟩ ↦ ?_)
    cases z with
    | infty => exact ⟨∞, hz, Or.inr rfl⟩
    | coe x =>
      have hUo : IsOpen ((↑) ⁻¹' U : Set X) := hU.preimage continuous_coe
      have hnot : ¬((↑) ⁻¹' U : Set X) ⊆ K := fun hsub ↦ by
        have hint := interior_maximal hsub hUo
        rw [h K hKc hK] at hint
        exact hint hz
      obtain ⟨y, hyU, hyK⟩ := not_subset.1 hnot
      exact ⟨(y : OnePoint X), hyU, Or.inl ⟨y, hyK, rfl⟩⟩

/-- The one-point compactification of `X` is connected if and only if the only compact clopen
subset of `X` is the empty set. -/
theorem preconnectedSpace_onePoint_iff :
    PreconnectedSpace (OnePoint X) ↔ ∀ K : Set X, IsClopen K → IsCompact K → K = ∅ := by
  constructor
  · intro _ K hK hKc
    have hcl : IsClopen ((↑) '' K : Set (OnePoint X)) :=
      ⟨isClosed_image_coe.2 ⟨hK.isClosed, hKc⟩, isOpen_image_coe.2 hK.isOpen⟩
    rcases isClopen_iff.1 hcl with h | h
    · exact image_eq_empty.1 h
    · exact absurd (h ▸ mem_univ ∞) infty_notMem_image_coe
  · intro h
    have key : ∀ t : Set (OnePoint X), IsClopen t → ∞ ∉ t → t = ∅ := by
      intro t ht hinf
      have h0 := h ((↑) ⁻¹' t) ⟨ht.isClosed.preimage continuous_coe,
        ht.isOpen.preimage continuous_coe⟩ ((isClosed_iff_of_notMem hinf).1 ht.isClosed).2
      refine eq_empty_iff_forall_notMem.2 fun z hz ↦ ?_
      cases z with
      | infty => exact hinf hz
      | coe x =>
        have hx : x ∈ ((↑) ⁻¹' t : Set X) := hz
        rw [h0] at hx
        exact hx
    refine preconnectedSpace_iff_clopen.2 fun s hs ↦ ?_
    by_cases hinf : ∞ ∈ s
    · exact Or.inr (compl_empty_iff.1 (key sᶜ hs.compl (not_not_intro hinf)))
    · exact Or.inl (key s hs hinf)

/-- The one-point compactification of a first countable space is sequentially compact: a sequence
that does not converge to the point at infinity has infinitely many terms in a closed compact
subset of `X`, which is sequentially compact. -/
theorem seqCompactSpace_onePoint_of_firstCountableTopology [FirstCountableTopology X] :
    SeqCompactSpace (OnePoint X) := by
  refine ⟨fun u _ ↦ ?_⟩
  by_cases hu : Tendsto u atTop (𝓝 ∞)
  · exact ⟨∞, mem_univ _, id, strictMono_id, hu⟩
  · rw [hasBasis_nhds_infty.tendsto_right_iff] at hu
    push Not at hu
    obtain ⟨K, ⟨hKc, hK⟩, hfreq⟩ := hu
    have hsub : ∀ z : OnePoint X, z ∉ ((↑) '' Kᶜ ∪ {∞} : Set (OnePoint X)) →
        z ∈ ((↑) '' K : Set (OnePoint X)) := by
      intro z hz
      cases z with
      | infty => exact absurd (Or.inr rfl) hz
      | coe x =>
        by_contra hx
        exact hz (Or.inl ⟨x, fun hxK ↦ hx ⟨x, hxK, rfl⟩, rfl⟩)
    obtain ⟨a, -, φ, hφ, ha⟩ := (hK.isSeqCompact.image continuous_coe.seqContinuous)
      |>.subseq_of_frequently_in (hfreq.mono fun n hn ↦ hsub _ hn)
    exact ⟨a, mem_univ _, φ, hφ, ha⟩

end OnePoint

end TopologyByExample
end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.ClosedSetCollapse
section _Consolidated_002

/-!
# Collapsing a closed subset of a compact Hausdorff space

The quotient is the one-point compactification of the open complement.
The collapse map is continuous and closed; its exceptional fibre is exactly
the chosen closed set. A P-set becomes a P-point of this quotient.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace OnePoint
namespace TopologyByExample.ClosedSetCollapse

variable {X : Type*}

/-- The quotient carrier obtained by compactifying the complement. -/
abbrev Space (F : Set X) := OnePoint ↥(Fᶜ)

/-- Collapse the chosen set to the added point. -/
def collapse (F : Set X) (x : X) : Space F := by
  classical
  exact if hx : x ∈ F then ∞ else (⟨x, hx⟩ : ↥(Fᶜ))

/-- A point of the complement is unchanged by the collapse map. -/
theorem collapse_compl (F : Set X) (x : ↥(Fᶜ)) : collapse F x.val = (x : Space F) := by
  simp only [collapse, dite_eq_right x.property]

/-- The exceptional fibre is exactly the chosen set. -/
theorem preimage_infty (F : Set X) : collapse F ⁻¹' {∞} = F := by
  ext x
  by_cases hx : x ∈ F <;> simp [collapse, hx]

/-- Each ordinary point has a singleton fibre. -/
theorem collapse_eq_coe_iff (F : Set X) (x : X) (y : ↥(Fᶜ)) :
    collapse F x = (y : Space F) ↔ x = y.val := by
  by_cases hx : x ∈ F
  · simp only [collapse, dite_eq_left hx, OnePoint.infty_ne_coe, false_iff]
    exact fun he ↦ y.property (he ▸ hx)
  · simp only [collapse, dite_eq_right hx, OnePoint.coe_injective.eq_iff, Subtype.ext_iff]

/-- A nonempty exceptional set makes the collapse onto. -/
theorem surjective {F : Set X} (hF : F.Nonempty) : Function.Surjective (collapse F) := by
  intro y
  induction y using OnePoint.rec with
  | infty =>
    obtain ⟨x, hx⟩ := hF
    exact ⟨x, by simp [collapse, hx]⟩
  | coe y => exact ⟨y.val, collapse_compl F y⟩

/-- Away from infinity inverse images are images under the open subspace inclusion. -/
theorem preimage_of_not_mem {F : Set X} {U : Set (Space F)} (hu : ∞ ∉ U) :
    collapse F ⁻¹' U = Subtype.val '' (((↑) : ↥(Fᶜ) → Space F) ⁻¹' U) := by
  ext x
  constructor
  · intro hx
    by_cases hxF : x ∈ F
    · exact (hu (by simpa [collapse, hxF] using hx)).elim
    · exact ⟨⟨x, hxF⟩, by simpa [collapse, hxF] using hx, rfl⟩
  · rintro ⟨y, hy, rfl⟩
    simpa only [mem_preimage, collapse_compl] using hy

variable [TopologicalSpace X]

/-- Collapsing a closed subset of a compact Hausdorff space is continuous. -/
theorem continuous [T2Space X] {F : Set X} (hF : IsClosed F) :
    Continuous (collapse F) := by
  apply continuous_def.mpr
  intro U hU
  by_cases hi : ∞ ∈ U
  · have hn : ∞ ∉ Uᶜ := fun h ↦ h hi
    have hcomp := (OnePoint.isOpen_iff_of_mem hi).mp hU
    have he : collapse F ⁻¹' U =
        (Subtype.val '' (((↑) : ↥(Fᶜ) → Space F) ⁻¹' Uᶜ))ᶜ := by
      rw [← preimage_of_not_mem hn, preimage_compl, compl_compl]
    rw [he]
    exact (hcomp.2.image continuous_subtypeVal).isClosed.isOpen_compl
  · rw [preimage_of_not_mem hi]
    exact hF.isOpen_compl.isOpenEmbedding_subtypeVal.isOpenMap _
      (hU.preimage OnePoint.continuous_coe)

/-- The complement is locally compact. -/
theorem locallyCompact_compl [CompactSpace X] [T2Space X] {F : Set X} (hF : IsClosed F) :
    LocallyCompactSpace ↥(Fᶜ) := hF.isOpen_compl.locallyCompactSpace

/-- The collapse is a closed map. -/
theorem isClosedMap [CompactSpace X] [T2Space X] {F : Set X} (hF : IsClosed F) :
    IsClosedMap (collapse F) := by
  let := locallyCompact_compl hF
  exact (continuous hF).isClosedMap

/-- Collapsing a nonempty closed P-set produces a P-point. -/
theorem isPPoint_infty [CompactSpace X] [T2Space X] {F : Set X}
    (hF : IsClosed F) (hn : F.Nonempty) (hp : SpecialPoints.IsPSet F) :
    SpecialPoints.IsPPoint (∞ : Space F) := by
  apply SpecialPoints.IsPSet.isPPoint_image (continuous hF) (isClosedMap hF) (surjective hn)
  rwa [preimage_infty]

end TopologyByExample.ClosedSetCollapse
end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.SparseTwin057
section _Consolidated_003

/-!
# `TopologyByExample.Theorems.SparseTwin057`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.CountablyCompactFullNormality
section _Consolidated_001

/-!
# Point-star refinements in countably compact spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
namespace TopologyByExample

/-- Countably compact fully T₄ spaces are compact, without separation assumptions. -/
theorem compactSpace_of_countablyCompactSpace_of_fullyT4Space
    {X : Type*} [TopologicalSpace X] [CountablyCompactSpace X] [FullyT4Space X] :
    CompactSpace X := by
  classical
  refine ⟨isCompact_of_finite_subcover fun U hUo hU ↦ ?_⟩
  obtain ⟨V, hVo, hV, hstar⟩ := FullyT4Space.pointStar_refinement (range U)
    (forall_mem_range.mpr hUo) (by rw [sUnion_range]; exact univ_subset_iff.mp hU)
  have hchoice : ∀ x, ∃ i, ∀ v ∈ V, x ∈ v → v ⊆ U i := by
    intro x
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := hstar x
    exact ⟨i, hi⟩
  choose f hf using hchoice
  by_contra! h
  have hx : ∀ s : Finset _, ∃ x, ∀ i ∈ s, x ∉ U i := by
    intro s
    obtain ⟨x, _, hx⟩ := Set.not_subset.mp (h s)
    exact ⟨x, by simpa using hx⟩
  choose x hx using hx
  let F : ℕ → Finset _ := Nat.rec ∅ (fun _ s ↦ insert (f (x s)) s)
  have hstep : ∀ n, F (n + 1) = insert (f (x (F n))) (F n) := fun _ ↦ rfl
  have hmono : Monotone F := monotone_nat_of_le_succ fun n ↦ by
    rw [hstep]; exact Finset.subset_insert _ _
  have honce : ∀ v ∈ V, ∀ m n, m < n → x (F m) ∈ v → x (F n) ∉ v := by
    intro v hv m n hmn hm hn
    apply hx (F n) (f (x (F m)))
    · apply hmono (Nat.succ_le_of_lt hmn)
      rw [hstep]
      exact Finset.mem_insert_self _ _
    · exact hf _ v hv hm hn
  obtain ⟨a, _, ha⟩ := (CountablyCompactSpace.isCountablyCompact_univ (E := X)).seq_clusterPt
    (fun n ↦ x (F n)) (Filter.Eventually.of_forall fun _ ↦ mem_univ _)
  obtain ⟨v, hv, hav⟩ := mem_sUnion.mp (hV ▸ mem_univ a)
  have hfreq := ha.frequently ((hVo v hv).mem_nhds hav)
  rw [Nat.frequently_atTop_iff_infinite] at hfreq
  apply hfreq
  apply Set.Subsingleton.finite
  intro m hm n hn
  exact le_antisymm (le_of_not_gt fun h ↦ honce v hv n m h hn hm)
    (le_of_not_gt fun h ↦ honce v hv m n h hm hn)

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.FullNormalSeparable
section _Consolidated_002

/-!
# Separable spaces with point-star refinements are Lindelöf

A countable dense set meets every nonempty member of an open refinement.
The point-star condition assigns an original cover member to each of those
dense points; these countably many original members cover the whole space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- A separable fully T4 space is Lindelöf, without additional separation assumptions. -/
theorem lindelofSpace_of_separableSpace_of_fullyT4Space {X : Type*}
    [TopologicalSpace X] [SeparableSpace X] [FullyT4Space X] : LindelofSpace X := by
  classical
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense X
  refine ⟨isLindelof_of_countable_subcover fun U hUo hU ↦ ?_⟩
  obtain ⟨V, hVo, hV, hstar⟩ := FullyT4Space.pointStar_refinement (range U)
    (forall_mem_range.2 hUo) (by rw [sUnion_range]; exact univ_subset_iff.1 hU)
  have hchoice : ∀ x, ∃ i, ∀ v ∈ V, x ∈ v → v ⊆ U i := by
    intro x
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := hstar x
    exact ⟨i, hi⟩
  choose i hi using hchoice
  refine ⟨i '' D, hDc.image i, ?_⟩
  intro x _
  obtain ⟨v, hv, hx⟩ := mem_sUnion.1 (hV.symm ▸ mem_univ x)
  obtain ⟨d, hdv, hdD⟩ := hDd.inter_open_nonempty v (hVo v hv) ⟨x, hx⟩
  exact mem_iUnion₂.2 ⟨i d, mem_image_of_mem i hdD, hi d v hv hdv hx⟩

end TopologyByExample

end
end _Consolidated_002

end _Consolidated_003

-- Source: TopologyByExample.Theorems.AnticompactCoherent
section _Consolidated_004

/-!
# Coherence without a separation assumption

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample

/-- An intersection with a compact set in an anticompact space is finite, hence compact. -/
theorem coherentSpace_of_anticompactSpace {X : Type*} [TopologicalSpace X]
    [AnticompactSpace X] : CoherentSpace X where
  isCompact_inter s _ hs _ _ _ :=
    ((AnticompactSpace.finite_of_isCompact s hs).subset Set.inter_subset_left).isCompact

end TopologyByExample
end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.SpaceProperties.CofinitePowerCoherent
section _Consolidated_005

/-!
# A countable power of a coherent space need not be coherent

Problem TBE-OP-4933 asks whether `X^ℕ` is coherent whenever `X` is coherent, coherence meaning
that the intersection of two compact saturated sets is compact. The answer is no.

Let `X` be `ℕ` with the cofinite topology. Every subset of `X` is compact, so `X` is coherent.
In `X^ℕ`, which is `T₁`, every set is saturated. Let `sₙ` be the sequence with `sₙ 0 = n`,
`sₙ (n + 1) = 1` and all other coordinates `0`. It converges both to the constant sequence `p = 0`
and to the sequence `q` that is `1` at `0` and `0` elsewhere: the coordinate `0` tends to every
point of the cofinite topology, and every other coordinate is eventually `0`. Hence the sets
`insert p (range s)` and `insert q (range s)` are compact, while their intersection `range s` is
not: the open sets `{u | u (n + 1) ≠ 0}` cover it and each contains exactly one `sₘ`.

## References and sources

This question comes from the project's own search for operator transfers; no published source is
involved. The counterexample was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for
help on this problem, and checked by the agents and by Lean. Not claimed as new; not checked by a
human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.SpaceProperties.CofinitePowerCoherent

/-- The natural numbers with the cofinite topology. -/
abbrev X : Type := _root_.CofiniteTopology ℕ

/-- The sequence `sₙ`: `n` at coordinate `0`, `1` at coordinate `n + 1`, `0` elsewhere. -/
def s (n : ℕ) : ℕ → X := fun j =>
  _root_.CofiniteTopology.of (if j = 0 then n else if j = n + 1 then 1 else 0)

/-- The point `a` at coordinate `0` and `0` elsewhere. -/
def pt (a : ℕ) : ℕ → X := fun j => _root_.CofiniteTopology.of (if j = 0 then a else 0)

/-- In a `T₁` space every set is saturated. -/
theorem isSaturated_of_t1 {Y : Type} [TopologicalSpace Y] [T1Space Y] (S : Set Y) :
    TopologyByExample.IsSaturated S :=
  TopologyByExample.isSaturated_iff_forall_specLE.2 fun _ ha _ hab =>
    (specializes_iff_eq.1 (TopologyByExample.specLE_iff_specializes.1 hab)) ▸ ha

/-- The sequence `s` converges to `pt a` for every `a`. -/
theorem tendsto_s (a : ℕ) : Tendsto s atTop (𝓝 (pt a)) := by
  refine tendsto_pi_nhds.2 fun j => ?_
  rcases j with _ | k
  · simp only [s, pt, ite_true]
    rw [_root_.CofiniteTopology.nhds_eq]
    exact (_root_.CofiniteTopology.of.injective.tendsto_cofinite.mono_left
      atTop_le_cofinite).mono_right le_sup_right
  · refine tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_gt_atTop k] with n hn
    simp [s, pt, show k ≠ n by omega]

/-- The range of `s` is not compact. -/
theorem not_isCompact_range_s : ¬ IsCompact (range s) := by
  intro hK
  let U : ℕ → Set (ℕ → X) := fun n =>
    (fun u => u (n + 1)) ⁻¹' {_root_.CofiniteTopology.of 0}ᶜ
  have hU : ∀ n, IsOpen (U n) := fun n =>
    isOpen_compl_singleton.preimage (continuous_apply (n + 1))
  have hmem : ∀ m n, s m ∈ U n ↔ m = n := fun m n => by
    by_cases h : m = n
    · subst h; simp [U, s]
    · simp [U, s, h, Ne.symm h]
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover U hU (by
    rintro _ ⟨m, rfl⟩; exact mem_iUnion.2 ⟨m, (hmem m m).2 rfl⟩)
  obtain ⟨m, hm⟩ := Infinite.exists_notMem_finset t
  obtain ⟨i, hi, hsi⟩ := mem_iUnion₂.1 (ht ⟨m, rfl⟩)
  exact hm ((hmem m i).1 hsi ▸ hi)

/-- The countable power of `CofiniteTopology ℕ` is not coherent. -/
theorem not_coherentSpace : ¬ CoherentSpace (ℕ → CofiniteTopology ℕ) := by
  intro h
  have hnot : ∀ a, pt a ∉ range s := by
    rintro a ⟨n, hn⟩
    have := congrFun hn (n + 1)
    simp [s, pt] at this
  have hinter : insert (pt 0) (range s) ∩ insert (pt 1) (range s) = range s := by
    ext u
    constructor
    · rintro ⟨h0 | h0, h1 | h1⟩
      · subst h0
        have := congrFun h1 0
        simp [pt] at this
      all_goals assumption
    · exact fun hu ↦ ⟨Or.inr hu, Or.inr hu⟩
  have hcomp := h.isCompact_inter _ _ (tendsto_s 0).isCompact_insert_range
    (isSaturated_of_t1 _) (tendsto_s 1).isCompact_insert_range (isSaturated_of_t1 _)
  rw [hinter] at hcomp
  exact not_isCompact_range_s hcomp

private theorem isPreconnected_of_inter_nonempty {X : Type*} [TopologicalSpace X] {s : Set X}
    (h : ∀ U V : Set X, IsOpen U → IsOpen V → (s ∩ U).Nonempty → (s ∩ V).Nonempty →
      (s ∩ (U ∩ V)).Nonempty) : IsPreconnected s := by
  intro U V hU hV hsub hsU hsV
  exact h U V hU hV hsU hsV

/-- The countable power `(CofiniteTopology ℕ)^ℕ` is not biconnected, because the fibers
`{f | f 0 = 0}` and `{f | f 0 ≠ 0}` form a partition into two nontrivial connected sets. -/
public theorem not_biconnectedSpace : ¬ BiconnectedSpace (ℕ → _root_.CofiniteTopology ℕ) := by
  intro hb
  let z0 : _root_.CofiniteTopology ℕ := _root_.CofiniteTopology.of 0
  let z1 : _root_.CofiniteTopology ℕ := _root_.CofiniteTopology.of 1
  let s : Set (ℕ → _root_.CofiniteTopology ℕ) := {f | f 0 = z0}
  let t : Set (ℕ → _root_.CofiniteTopology ℕ) := {f | f 0 ≠ z0}
  have hne_cof (A B : Set (_root_.CofiniteTopology ℕ)) (hA : IsOpen A) (hB : IsOpen B)
      (hAne : A.Nonempty) (hBne : B.Nonempty) : (A ∩ B ∩ {z0}ᶜ).Nonempty := by
    have hAc : Aᶜ.Finite := (_root_.CofiniteTopology.isOpen_iff.mp hA) hAne
    have hBc : Bᶜ.Finite := (_root_.CofiniteTopology.isOpen_iff.mp hB) hBne
    have hfin : (Aᶜ ∪ Bᶜ ∪ {z0}).Finite := (hAc.union hBc).union (Set.finite_singleton z0)
    have hinf : (univ : Set (_root_.CofiniteTopology ℕ)).Infinite := Set.infinite_univ
    obtain ⟨x, -, hx⟩ := (hinf.sdiff hfin).nonempty
    simp only [mem_union, mem_compl_iff, mem_singleton_iff, not_or, not_not] at hx
    exact ⟨x, ⟨hx.1.1, hx.1.2⟩, hx.2⟩
  have hs_conn : IsPreconnected s := isPreconnected_of_inter_nonempty fun U V hU hV
      ⟨f, hfs, hfU⟩ ⟨g, hgs, hgV⟩ ↦ by
    rw [isOpen_pi_iff] at hU hV
    obtain ⟨I, u, hu, huU⟩ := hU f hfU
    obtain ⟨J, v, hv, hvV⟩ := hV g hgV
    classical
    have hex (i : ℕ) : ∃ x : _root_.CofiniteTopology ℕ,
        (i = 0 → x = z0) ∧ (i ∈ I → x ∈ u i) ∧ (i ∈ J → x ∈ v i) := by
      by_cases hi0 : i = 0
      · subst hi0
        exact ⟨z0, fun _ ↦ rfl, fun hI ↦ hfs ▸ (hu 0 hI).2, fun hJ ↦ hgs ▸ (hv 0 hJ).2⟩
      · by_cases hI : i ∈ I <;> by_cases hJ : i ∈ J
        · obtain ⟨x, ⟨hx1, hx2⟩, -⟩ :=
            hne_cof (u i) (v i) (hu i hI).1 (hv i hJ).1 ⟨f i, (hu i hI).2⟩ ⟨g i, (hv i hJ).2⟩
          exact ⟨x, fun h ↦ absurd h hi0, fun _ ↦ hx1, fun _ ↦ hx2⟩
        · exact ⟨f i, fun h ↦ absurd h hi0, fun _ ↦ (hu i hI).2, fun h ↦ absurd h hJ⟩
        · exact ⟨g i, fun h ↦ absurd h hi0, fun h ↦ absurd h hI, fun _ ↦ (hv i hJ).2⟩
        · exact ⟨z0, fun _ ↦ rfl, fun h ↦ absurd h hI, fun h ↦ absurd h hJ⟩
    choose h hh0 hhI hhJ using hex
    exact ⟨h, hh0 0 rfl, huU fun i hi ↦ hhI i hi, hvV fun i hi ↦ hhJ i hi⟩
  have ht_conn : IsPreconnected t := isPreconnected_of_inter_nonempty fun U V hU hV
      ⟨f, hft, hfU⟩ ⟨g, hgt, hgV⟩ ↦ by
    rw [isOpen_pi_iff] at hU hV
    obtain ⟨I, u, hu, huU⟩ := hU f hfU
    obtain ⟨J, v, hv, hvV⟩ := hV g hgV
    classical
    have hex (i : ℕ) : ∃ x : _root_.CofiniteTopology ℕ,
        (i = 0 → x ≠ z0) ∧ (i ∈ I → x ∈ u i) ∧ (i ∈ J → x ∈ v i) := by
      by_cases hI : i ∈ I <;> by_cases hJ : i ∈ J
      · obtain ⟨x, ⟨hx1, hx2⟩, hxne⟩ :=
          hne_cof (u i) (v i) (hu i hI).1 (hv i hJ).1 ⟨f i, (hu i hI).2⟩ ⟨g i, (hv i hJ).2⟩
        exact ⟨x, fun _ ↦ hxne, fun _ ↦ hx1, fun _ ↦ hx2⟩
      · obtain ⟨x, ⟨hx1, -⟩, hxne⟩ :=
          hne_cof (u i) univ (hu i hI).1 isOpen_univ ⟨f i, (hu i hI).2⟩ ⟨z0, trivial⟩
        exact ⟨x, fun _ ↦ hxne, fun _ ↦ hx1, fun h ↦ absurd h hJ⟩
      · obtain ⟨x, ⟨-, hx2⟩, hxne⟩ :=
          hne_cof univ (v i) isOpen_univ (hv i hJ).1 ⟨z0, trivial⟩ ⟨g i, (hv i hJ).2⟩
        exact ⟨x, fun _ ↦ hxne, fun h ↦ absurd h hI, fun _ ↦ hx2⟩
      · exact ⟨z1, fun _ h ↦ Nat.one_ne_zero (_root_.CofiniteTopology.of.injective h),
          fun h ↦ absurd h hI, fun h ↦ absurd h hJ⟩
    choose h hh0 hhI hhJ using hex
    exact ⟨h, hh0 0 rfl, huU fun i hi ↦ hhI i hi, hvV fun i hi ↦ hhJ i hi⟩
  have hdisj : Disjoint s t := Set.disjoint_left.mpr fun _ hs ht ↦ ht hs
  have hunion : s ∪ t = univ := eq_univ_of_forall fun f ↦ em (f 0 = z0)
  have hpart := hb.partition_subsingleton s t hs_conn ht_conn hdisj hunion
  rcases hpart with hs_sub | ht_sub
  · have heq := hs_sub (show (fun _ ↦ z0) ∈ s from rfl)
      (show (fun n ↦ if n = 0 then z0 else z1) ∈ s from rfl)
    have h1 := congrFun heq 1
    exact Nat.zero_ne_one (_root_.CofiniteTopology.of.injective h1)
  · have hne10 : z1 ≠ z0 := fun h ↦ Nat.one_ne_zero (_root_.CofiniteTopology.of.injective h)
    have heq := ht_sub (show (fun _ ↦ z1) ∈ t from hne10)
      (show (fun n ↦ if n = 0 then z1 else z0) ∈ t from hne10)
    have h1 := congrFun heq 1
    exact hne10 h1

end TopologyByExample.SpaceProperties.CofinitePowerCoherent
end

end _Consolidated_005
