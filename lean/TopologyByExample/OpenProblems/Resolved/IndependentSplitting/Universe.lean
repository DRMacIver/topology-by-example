/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Definitions
public import TopologyByExample.Theorems.Sapirovskii.Basic
public import TopologyByExample.Theorems.IndependentSplitting.Basic

/-!
# The independent splitting principle refutes `I`

The *independent splitting principle* `UniversePrinciple.IS` says that some node system has the
following property at each point `x`: for each stationary set `S` of countable ordinals there is a
finite set `F` such that each set `miss x β` is covered by the sets `miss x γ`, `γ ∈ F`, and
finitely many of the sets `away x γ`, `γ ∈ S`.

For such a node system no nontrivial sequence converges in the compact space `N.Space`. For any
node system this space has no point of countable `π`-character, and each point has a neighbourhood
base of at most `ℵ₁` sets, so the space does not contain `βℕ` if `ℵ₁ < 𝔠`.

* `UniversePrinciple.IS`: the principle;
* `NodeSystem.not_hasNontrivialConvergentSequence`, `NodeSystem.aleph0_lt_topPiCharacterAt`,
  `NodeSystem.not_containsBetaNat`: the three properties of the space;
* `UniversePrinciple.IS_imp_not_I`: if `ℵ₁ < 𝔠`, then the principle refutes `I`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal Set Filter Topology

namespace TopologyByExample.IndependentSplitting.NodeSystem

variable {N : NodeSystem}

theorem cof_omegaOne_ne : Order.cof OrdinalCombinatorics.OmegaOne ≠ ℵ₀ := by
  rw [RudinDowker.cof_index]
  simp

/-- If `x` has the covering property for all stationary sets, then no nontrivial sequence converges
to `x`. -/
theorem not_tendsto {x : N.Space} (hx : ∀ S, IsStationary S → CoversAt x S) {f : ℕ → N.Space}
    (hf : Function.Injective f) : ¬Tendsto f atTop (𝓝 x) := by
  intro ht
  have hfin {V : Set N.Space} (hV : IsClopen V) (hxV : x ∉ V) : {n | f n ∈ V}.Finite := by
    have := ht.eventually (hV.compl.isOpen.mem_nhds hxV)
    rw [← Nat.cofinite_eq_atTop] at this
    simpa only [eventually_cofinite, mem_compl_iff, not_not] using this
  let E (γ : OrdinalCombinatorics.OmegaOne) : Finset ℕ :=
    (hfin (isClopen_away x γ) (notMem_away x γ)).toFinset
  have hE : IsStationary (⋃ D : Finset ℕ, {γ | E γ = D}) := by
    rw [iUnion_eq_univ_iff.mpr fun γ ↦ ⟨E γ, rfl⟩]
    exact .univ
  obtain ⟨D, hD⟩ := (isStationary_iUnion_iff_of_countable cof_omegaOne_ne).mp hE
  obtain ⟨F, hF⟩ := hx _ hD
  have hsub : (univ : Set ℕ) ⊆ {n | f n = x} ∪ (⋃ γ ∈ F, {n | f n ∈ miss x γ}) ∪ D := by
    intro n _
    by_cases hn : f n = x
    · exact Or.inl (Or.inl hn)
    obtain ⟨β, hβ⟩ := exists_mem_miss hn
    obtain ⟨T, hT, hc⟩ := hF β
    obtain ⟨γ, hγ, hm⟩ | ⟨γ, hγ, hm⟩ := hc _ hβ
    · exact Or.inl (Or.inr (mem_iUnion₂.mpr ⟨γ, hγ, hm⟩))
    · refine Or.inr ?_
      rw [← show E γ = D from hT hγ]
      simpa only [E, Finite.coe_toFinset, mem_ofPred_eq] using hm
  refine infinite_univ (Finite.subset (((Subsingleton.finite ?_).union ?_).union
    D.finite_toSet) hsub)
  · exact fun a ha b hb ↦ hf (Eq.trans ha (Eq.symm hb))
  · exact F.finite_toSet.biUnion fun γ _ ↦ hfin (isClopen_miss x γ) (notMem_miss x γ)

/-- If all points have the covering property for all stationary sets, then no nontrivial sequence
converges. -/
theorem not_hasNontrivialConvergentSequence
    (h : ∀ x : N.Space, ∀ S, IsStationary S → CoversAt x S) :
    ¬HasNontrivialConvergentSequence N.Space := by
  rintro ⟨f, x, hf, ht⟩
  exact not_tendsto (h x) hf ht

/-- No point of the space of a node system has countable `π`-character. -/
theorem aleph0_lt_topPiCharacterAt (x : N.Space) :
    ℵ₀ < OpenProblems.topPiCharacterAt N.Space x := by
  classical
  refine not_le.mp fun h ↦ ?_
  obtain ⟨P, ⟨hP, hx⟩, hc⟩ := Sapirovskii.topPiCharacterAt_le_aleph0_iff.mp h
  have hd (V : P) : ∃ δ : OrdinalCombinatorics.OmegaOne, ∃ y : N.Space, ∀ z : N.Space,
      (∀ β < δ, z.val.1 β = y.val.1 β ∧ z.val.2 β = y.val.2 β) → z ∈ V.val := by
    obtain ⟨hV, y, hy⟩ := hP V.val V.property
    exact (exists_agree_subset_of_isOpen hV hy).imp fun δ h ↦ ⟨y, h⟩
  choose δ y hy using hd
  have := hc.to_subtype
  obtain ⟨η, hη⟩ := OrdinalCombinatorics.exists_bound_of_countable (countable_range δ)
  obtain ⟨V, hV, hsub⟩ := hx {z | z.val.2 η = x.val.2 η}
    ((isOpen_discrete {x.val.2 η}).preimage (continuous_snd_apply η)) rfl
  have h1 := hsub (hy ⟨V, hV⟩ ⟨(y ⟨V, hV⟩).val.1,
    Function.update (y ⟨V, hV⟩).val.2 η (!x.val.2 η)⟩ fun β hβ ↦
      ⟨rfl, Function.update_of_ne (hβ.trans (hη ⟨_, rfl⟩)).ne _ _⟩)
  simp at h1

/-- Every subspace of the space of a node system has `π`-character at most `ℵ₁` at each point. -/
theorem topPiCharacterAt_le_of_isEmbedding {Y : Type} [TopologicalSpace Y] {f : Y → N.Space}
    (hf : IsEmbedding f) (p : Y) : OpenProblems.topPiCharacterAt Y p ≤ ℵ₁ := by
  let B (F : Finset OrdinalCombinatorics.OmegaOne) : Set Y := {q | ∀ η ∈ F, f q ∉ miss (f p) η}
  refine (Sapirovskii.topPiCharacterAt_le_mk (𝒱 := range B) ⟨?_, ?_⟩).trans ?_
  · rintro _ ⟨F, rfl⟩
    refine ⟨?_, p, fun η _ ↦ notMem_miss _ η⟩
    have : B F = ⋂ η ∈ F, f ⁻¹' (miss (f p) η)ᶜ := by
      ext q
      simp [B]
    rw [this]
    exact isOpen_biInter_finset fun η _ ↦ (isClopen_miss _ η).compl.isOpen.preimage hf.continuous
  · intro U hU hp
    obtain ⟨V, hV, rfl⟩ := hf.isInducing.isOpen_iff.mp hU
    obtain ⟨F, hF⟩ := exists_finset_miss_of_isOpen hV hp
    exact ⟨B F, ⟨F, rfl⟩, fun q hq ↦ hF _ hq⟩
  · have h1 : #OrdinalCombinatorics.OmegaOne = ℵ₁ := by simp
    have : Infinite OrdinalCombinatorics.OmegaOne := infinite_iff.mpr (h1 ▸ aleph0_lt_aleph_one.le)
    exact mk_range_le.trans (by rw [mk_finset_of_infinite, h1])

/-- If `ℵ₁ < 𝔠`, then the space of a node system does not contain `βℕ`. -/
theorem not_containsBetaNat (hc : ℵ₁ < (𝔠 : Cardinal.{0})) : ¬ContainsBetaNat N.Space := by
  rintro ⟨f, hf⟩
  obtain ⟨K, -, ⟨p, hp⟩, hK⟩ :=
    OpenProblems.Solutions.TbeOp0562.exists_isClosed_continuum_le_topPiCharacterAt
  exact ((hK ⟨p, hp⟩).trans
    (topPiCharacterAt_le_of_isEmbedding (hf.comp .subtypeVal) ⟨p, hp⟩)).not_gt hc

instance : Infinite N.Space := by
  classical
  have h1 : #OrdinalCombinatorics.OmegaOne = ℵ₁ := by simp
  have : Infinite OrdinalCombinatorics.OmegaOne := infinite_iff.mpr (h1 ▸ aleph0_lt_aleph_one.le)
  refine Infinite.of_injective
    (fun α : OrdinalCombinatorics.OmegaOne ↦
      (⟨fun _ ↦ false, fun β ↦ decide (β = α)⟩ : N.Space)) fun α β h ↦ ?_
  have := congrFun (congrArg (fun y : N.Space ↦ y.val.2) h) α
  simpa using this

end TopologyByExample.IndependentSplitting.NodeSystem

namespace TopologyByExample.UniversePrinciple

open IndependentSplitting

/-- The independent splitting principle: some node system has the covering property at all points
for all stationary sets. -/
@[expose] def IS : Prop :=
  ∃ N : NodeSystem, ∀ x : N.Space, ∀ S, IsStationary S → NodeSystem.CoversAt x S

/-- If `ℵ₁ < 𝔠`, then the independent splitting principle refutes `I`. -/
theorem IS_imp_not_I (h : IS) (hc : ℵ₁ < (𝔠 : Cardinal.{0})) : ¬UniverseProperty.I := by
  obtain ⟨N, hN⟩ := h
  intro hI
  rcases hI N.Space inferInstance inferInstance inferInstance with h | ⟨x, h⟩ | h
  · exact NodeSystem.not_containsBetaNat hc h
  · exact (NodeSystem.aleph0_lt_topPiCharacterAt x).not_ge h
  · exact NodeSystem.not_hasNontrivialConvergentSequence hN h

end TopologyByExample.UniversePrinciple
