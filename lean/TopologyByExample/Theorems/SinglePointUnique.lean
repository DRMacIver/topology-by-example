/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Operators.ConsolidatedPart05
public import TopologyByExample.Spaces.CompactUltrafilterSpaces
public import TopologyByExample.Spaces.FreeUltrafilterTopology
public import TopologyByExample.Spaces.RealsCocountablePoint
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.WeakConvergence

/-!
# Uniqueness of limits after adding a point

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

namespace SinglePointUnique

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem reflect {i : X → Y} (hi : Function.Injective i) (hc : Continuous i)
    [h : UniqueSequentialLimitsSpace Y] : UniqueSequentialLimitsSpace X :=
  ⟨fun ha hb ↦ hi (h.eq_of_tendsto ((hc.tendsto _).comp ha) ((hc.tendsto _).comp hb))⟩

/-- The original space embeds in the one-point compactification. -/
theorem opc [UniqueSequentialLimitsSpace (OnePoint X)] : UniqueSequentialLimitsSpace X :=
  reflect OnePoint.coe_injective OnePoint.continuous_coe

private theorem tail {i : X → Y} (hi : IsOpenEmbedding i) {u : ℕ → Y} {x : X}
    (hu : Tendsto u atTop (𝓝 (i x))) :
    ∃ v : ℕ → X, ∃ N : ℕ, (∀ n, i (v n) = u (n+N)) ∧ Tendsto v atTop (𝓝 x) := by
  obtain ⟨N,hN⟩ := eventually_atTop.mp
    (hu.eventually (hi.isOpen_range.mem_nhds (mem_range_self x)))
  choose v hv using fun n ↦ (show ∃ z, i z = u (n + N) from hN _ (Nat.le_add_left N n))
  refine ⟨v,N,hv,hi.isEmbedding.tendsto_nhds_iff.mpr ?_⟩
  simpa [Function.comp_def,hv] using hu.comp (tendsto_add_atTop_nat N)

private theorem discrete_part [T1Space Y] [SequentiallyDiscreteSpace X]
    {i : X → Y} (hi : IsOpenEmbedding i) {p : Y} (h : ∀ y, y = p ∨ y ∈ range i) :
    UniqueSequentialLimitsSpace Y := by
  have aux {u : ℕ → Y} {x : X} {y : Y}
      (hx : Tendsto u atTop (𝓝 (i x))) (hy : Tendsto u atTop (𝓝 y)) : i x = y := by
    obtain ⟨v,N,hv,ht⟩ := tail hi hx
    by_contra he
    have hm := (hy.comp (tendsto_add_atTop_nat N)).eventually
      (isOpen_compl_singleton.mem_nhds (show y ∈ ({i x} : Set Y)ᶜ from Ne.symm he))
    obtain ⟨n,hn,hne⟩ :=
      ((SequentiallyDiscreteSpace.eventually_eq_of_tendsto v x ht).and hm).exists
    exact hne ((hv n).symm.trans (congrArg i hn))
  refine ⟨fun {u a b} ha hb ↦ ?_⟩
  rcases h a with rfl|⟨x,rfl⟩
  · rcases h b with rfl|⟨y,rfl⟩
    · rfl
    exact (aux hb ha).symm
  exact aux ha hb

open CofinitePoint in
/-- The extension has unique limits exactly when the original space is sequentially discrete. -/
theorem cofinitePoint_iff :
    UniqueSequentialLimitsSpace (CofinitePoint X) ↔ SequentiallyDiscreteSpace X := by
  constructor
  · intro h
    have := t1Space_of_uniqueSequentialLimitsSpace (X := CofinitePoint X)
    have := (CofinitePoint.t1Space_iff (X := X)).mp this
    apply CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete
    rintro ⟨⟨f,x,hf,ht⟩⟩
    have hc := (openEmbedding.injective.comp hf).tendsto_cofinite.mono_right cofinite_le
    rw [Nat.cofinite_eq_atTop] at hc
    cases h.eq_of_tendsto hc ((openEmbedding.continuous.tendsto x).comp ht)
  · intro _
    have := uniqueSequentialLimitsSpace_of_sequentiallyDiscreteSpace (X := X)
    have := t1Space_of_uniqueSequentialLimitsSpace (X := X)
    have := (CofinitePoint.t1Space_iff (X := X)).mpr this
    refine discrete_part openEmbedding (p := point) ?_
    rintro (_|x)
    · exact Or.inl rfl
    exact Or.inr ⟨x,rfl⟩

open RealsCocountablePoint in
/-- The real part is open, sequentially closed and Hausdorff. -/
theorem reals : UniqueSequentialLimitsSpace RealsCocountablePoint := by
  have aux {u : ℕ → RealsCocountablePoint} {x : ℝ} {y : RealsCocountablePoint}
      (hx : Tendsto u atTop (𝓝 (ofReal x))) (hy : Tendsto u atTop (𝓝 y)) :
      ofReal x = y := by
    obtain ⟨v,N,hv,ht⟩ := tail isOpenEmbedding_ofReal hx
    have h : Tendsto (ofReal ∘ v) atTop (𝓝 y) := by
      simpa [Function.comp_def,hv] using hy.comp (tendsto_add_atTop_nat N)
    obtain ⟨z,rfl⟩ := isSeqClosed_range_ofReal (fun n ↦ mem_range_self (v n)) h
    exact congrArg ofReal
      (tendsto_nhds_unique ht (isOpenEmbedding_ofReal.isEmbedding.tendsto_nhds_iff.mpr h))
  refine ⟨fun {u a b} ha hb ↦ ?_⟩
  rcases eq_infty_or_exists a with rfl|⟨x,rfl⟩
  · rcases eq_infty_or_exists b with rfl|⟨y,rfl⟩
    · rfl
    exact (aux hb ha).symm
  exact aux ha hb

open CompactUltrafilterTopology

/-- The compactified ultrafilter topology has unique sequential limits. -/
theorem ultra : UniqueSequentialLimitsSpace CompactUltrafilterTopology := by
  let e := UltrafilterTopology.equivNat (hyperfilter ℕ)
  have := UltrafilterTopology.anticompactSpace_hyperfilter
  have := UltrafilterTopology.t1Space_hyperfilter
  have := AnticompactSpace.sequentiallyDiscreteSpace (X := UltrafilterTopology (hyperfilter ℕ))
  have he : IsOpenEmbedding (nat ∘ e) := by
    apply IsOpenEmbedding.of_continuous_injective_isOpenMap _
      (nat_injective.comp e.injective)
    · intro S hs
      rcases UltrafilterTopology.isOpen_iff.mp hs with h|rfl
      · refine CompactUltrafilterTopology.isOpen_iff.mpr (Or.inr ⟨?_,?_⟩)
        · refine mem_of_superset (UltrafilterTopology.mem_filter.mp h) fun n hn ↦ ?_
          exact ⟨e.symm n,hn,by simp⟩
        · rintro ⟨x,_,hx⟩
          exact (nat_ne_infty _ hx).elim
      simp
    · refine continuous_def.mpr fun U ho ↦ ?_
      rcases CompactUltrafilterTopology.isOpen_iff.mp ho with rfl|⟨hu,_⟩
      · simp
      exact UltrafilterTopology.isOpen_iff.mpr (Or.inl (UltrafilterTopology.mem_filter.mpr hu))
  refine discrete_part he (p := infty) ?_
  rintro ⟨_|n⟩
  · exact Or.inl rfl
  exact Or.inr ⟨e.symm n,by simp [nat]⟩

/-- The positive integers and infinity form a compact set missing a closure point. -/
theorem not_kc : ¬ KCSpace CompactUltrafilterTopology := by
  intro h
  let u (n : ℕ) := nat (n + 1)
  have ht : Tendsto u atTop (𝓝 infty) := by
    refine tendsto_nhds.mpr fun U ho hu ↦ ?_
    have hf := ((CompactUltrafilterTopology.isOpen_iff.mp ho).resolve_left
      (Set.Nonempty.ne_empty ⟨_,hu⟩)).2 hu
    have hg : ∀ᶠ n : ℕ in atTop, nat n ∈ U := by
      rw [← Nat.cofinite_eq_atTop]
      exact hf
    exact (tendsto_add_atTop_nat 1).eventually hg
  have hc := h.isClosed_of_isCompact _ ht.isCompact_insert_range
  have hm : nat 0 ∈ (insert infty (range u))ᶜ := by
    rintro (he|⟨n,he⟩)
    · exact nat_ne_infty _ he
    exact Nat.succ_ne_zero _ (nat_injective he)
  have hf := ((CompactUltrafilterTopology.isOpen_iff.mp hc.isOpen_compl).resolve_left
    (Set.Nonempty.ne_empty ⟨_,hm⟩)).1
  obtain ⟨n,hn,hne⟩ := Filter.nonempty_of_mem (inter_mem hf
    (hyperfilter_le_cofinite (eventually_cofinite_ne 0)))
  cases n with
  | zero => exact hne rfl
  | succ n => exact hn (Or.inr ⟨n,rfl⟩)

end SinglePointUnique

end TopologyByExample
