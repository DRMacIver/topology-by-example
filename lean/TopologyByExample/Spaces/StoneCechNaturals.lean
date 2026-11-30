/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Logic.Equiv.List
public import Mathlib.Topology.Compactification.StoneCech
public import Mathlib.Topology.Sequences
public import TopologyByExample.Theorems.Separation

/-!
# The Stone–Čech compactification of the natural numbers

The space of ultrafilters on `ℕ` (`Ultrafilter ℕ`, with the topology whose basic open sets are
the sets `{u | A ∈ u}`) is the Stone–Čech compactification of the discrete space `ℕ`. Mathlib
shows that it is compact and Hausdorff, and that the principal ultrafilters are dense.

## Main statements

* `TopologyByExample.StoneCechNaturals.separableSpace`: the space is separable;
* `TopologyByExample.StoneCechNaturals.not_seqCompactSpace`: the sequence of principal
  ultrafilters `pure n` has no convergent subsequence, so the space is not sequentially compact;
* `TopologyByExample.StoneCechNaturals.existsUnique_continuous_comp_pure_eq`: the universal
  property: every map from `ℕ` to a compact Hausdorff space extends uniquely to a continuous map
  on the space.

## Separation axioms

* `TopologyByExample.StoneCechNaturals.exists_discreteTopology_continuum_le_mk`: `βℕ` has a
  discrete subspace of cardinality `𝔠`, so (`not_completelyNormalSpace`) it is not completely
  normal. The discrete subspace comes from an almost disjoint family of size `𝔠`: for each
  `f : ℕ → Bool`, the set of codes of the finite initial segments of `f`. Two different branches
  share only finitely many initial segments. Each branch set lies in a non-principal ultrafilter,
  the image of the cofinite ultrafilter under the enumeration of the branch, and the basic open set
  of the branch set contains no other of these ultrafilters.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.StoneCechNaturals

/-- The principal ultrafilters form a countable dense set. -/
theorem separableSpace : SeparableSpace (Ultrafilter ℕ) :=
  denseRange_pure.separableSpace continuous_of_discreteTopology

/-- The space of ultrafilters on `ℕ` is not sequentially compact: if `pure (φ n)` converged to
`p` along a strictly increasing `φ`, then the clopen set given by `{φ (2 k)}` or by its complement
would be a neighbourhood of `p` that the subsequence keeps leaving. -/
theorem not_seqCompactSpace : ¬SeqCompactSpace (Ultrafilter ℕ) := by
  intro h
  obtain ⟨p, -, φ, hφ, hp⟩ :=
    h.isSeqCompact_univ (x := fun n ↦ (pure n : Ultrafilter ℕ)) fun _ ↦ mem_univ _
  let A : Set ℕ := range fun k ↦ φ (2 * k)
  by_cases hA : A ∈ p
  · obtain ⟨N, hN⟩ := eventually_atTop.1 (hp.eventually ((ultrafilter_isOpen_basic A).mem_nhds hA))
    obtain ⟨k, hk⟩ : φ (2 * N + 1) ∈ A := by simpa using hN (2 * N + 1) (by omega)
    have := hφ.injective hk
    omega
  · have hAc : Aᶜ ∈ p := Ultrafilter.compl_mem_iff_notMem.2 hA
    obtain ⟨N, hN⟩ :=
      eventually_atTop.1 (hp.eventually ((ultrafilter_isOpen_basic Aᶜ).mem_nhds hAc))
    have h1 : φ (2 * N) ∉ A := by simpa using hN (2 * N) (by omega)
    exact h1 ⟨N, rfl⟩

/-- The universal property of the Stone–Čech compactification of `ℕ`: every map `f` from `ℕ` to a
compact Hausdorff space has exactly one continuous extension `g` to the space of ultrafilters,
in the sense that `g (pure n) = f n` for every `n`. -/
theorem existsUnique_continuous_comp_pure_eq {γ : Type*} [TopologicalSpace γ] [T2Space γ]
    [CompactSpace γ] (f : ℕ → γ) : ∃! g : Ultrafilter ℕ → γ, Continuous g ∧ g ∘ pure = f :=
  ⟨Ultrafilter.extend f, ⟨continuous_ultrafilter_extend f, ultrafilter_extend_extends f⟩,
    fun _ hg ↦ denseRange_pure.equalizer hg.1 (continuous_ultrafilter_extend f)
      (hg.2.trans (ultrafilter_extend_extends f).symm)⟩

/-! ### A discrete subspace of size continuum, and complete normality -/

open Cardinal

/-- The code of the initial segment of length `n` of a branch `f : ℕ → Bool`. -/
noncomputable def branchCode (f : ℕ → Bool) (n : ℕ) : ℕ :=
  Encodable.encode (List.ofFn fun i : Fin n ↦ f i)

/-- Initial segments of different lengths have different codes. -/
theorem branchCode_injective (f : ℕ → Bool) : Function.Injective (branchCode f) := fun m n h ↦ by
  simpa using congrArg List.length (Encodable.encode_injective h)

/-- If the initial segments of length `m` of `f` and of length `n` of `g` have the same code,
then `m = n` and `f` and `g` agree below `n`. -/
theorem eq_of_branchCode_eq {f g : ℕ → Bool} {m n : ℕ} (h : branchCode f m = branchCode g n) :
    m = n ∧ ∀ k < n, f k = g k := by
  have h' := Encodable.encode_injective h
  have hmn : m = n := by simpa using congrArg List.length h'
  subst hmn
  refine ⟨rfl, fun k hk ↦ ?_⟩
  simpa using congrFun (List.ofFn_injective h') ⟨k, hk⟩

/-- Two different branches share only finitely many initial segments. -/
theorem finite_range_branchCode_inter {f g : ℕ → Bool} (hfg : f ≠ g) :
    (range (branchCode f) ∩ range (branchCode g)).Finite := by
  obtain ⟨k, hk⟩ := Function.ne_iff.1 hfg
  refine ((finite_Iic k).image (branchCode f)).subset ?_
  rintro _ ⟨⟨m, rfl⟩, ⟨n, hn⟩⟩
  obtain ⟨rfl, h⟩ := eq_of_branchCode_eq hn.symm
  exact ⟨m, mem_Iic.2 (not_lt.1 fun hkm ↦ hk (h k hkm)), rfl⟩

/-- A non-principal ultrafilter on `ℕ` containing the initial segments of the branch `f`. -/
noncomputable def branchUltrafilter (f : ℕ → Bool) : Ultrafilter ℕ :=
  (hyperfilter ℕ).map (branchCode f)

/-- The ultrafilter of a branch contains the branch set. -/
theorem range_branchCode_mem (f : ℕ → Bool) : range (branchCode f) ∈ branchUltrafilter f :=
  Ultrafilter.mem_map.2 (by rw [preimage_range]; exact univ_mem)

/-- The ultrafilter of a branch is non-principal: it contains no finite set. -/
theorem notMem_branchUltrafilter_of_finite (f : ℕ → Bool) {s : Set ℕ} (hs : s.Finite) :
    s ∉ branchUltrafilter f := fun h ↦
  (hs.preimage (branchCode_injective f).injOn).notMem_hyperfilter (Ultrafilter.mem_map.1 h)

/-- The ultrafilter of the branch `g` contains the branch set of `f` only if `f = g`. -/
theorem range_branchCode_mem_branchUltrafilter_iff {f g : ℕ → Bool} :
    range (branchCode f) ∈ branchUltrafilter g ↔ f = g := by
  refine ⟨fun h ↦ by_contra fun hfg ↦ notMem_branchUltrafilter_of_finite g
    (finite_range_branchCode_inter hfg) (inter_mem h (range_branchCode_mem g)), ?_⟩
  rintro rfl
  exact range_branchCode_mem f

/-- Different branches have different ultrafilters. -/
theorem branchUltrafilter_injective : Function.Injective branchUltrafilter := fun f _ h ↦
  range_branchCode_mem_branchUltrafilter_iff.1 (h ▸ range_branchCode_mem f)

/-- The ultrafilters of the branches form a discrete subspace of `βℕ`. -/
instance instDiscreteTopologyRangeBranchUltrafilter :
    DiscreteTopology (range branchUltrafilter) := by
  refine discreteTopology_iff_isOpen_singleton.2 ?_
  rintro ⟨_, f, rfl⟩
  refine isOpen_induced_iff.2 ⟨_, ultrafilter_isOpen_basic (range (branchCode f)), ?_⟩
  ext ⟨_, g, rfl⟩
  simp [range_branchCode_mem_branchUltrafilter_iff, Subtype.ext_iff,
    branchUltrafilter_injective.eq_iff, eq_comm]

/-- There are `𝔠` branch ultrafilters. -/
theorem mk_range_branchUltrafilter : #(range branchUltrafilter) = 𝔠 := by
  rw [mk_range_eq _ branchUltrafilter_injective]
  simp

/-- `βℕ` has a discrete subspace of cardinality `𝔠`. -/
theorem exists_discreteTopology_continuum_le_mk :
    ∃ s : Set (Ultrafilter ℕ), DiscreteTopology s ∧ 𝔠 ≤ #s :=
  ⟨_, inferInstance, mk_range_branchUltrafilter.ge⟩

/-- `βℕ` is not completely normal: it is separable and has a discrete subspace of cardinality
`𝔠`, which Jones's lemma forbids in a separable completely normal space. -/
theorem not_completelyNormalSpace : ¬CompletelyNormalSpace (Ultrafilter ℕ) :=
  have := separableSpace
  not_completelyNormalSpace_of_continuum_le_mk mk_range_branchUltrafilter.ge

end TopologyByExample.StoneCechNaturals
