/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.Axioms.ProperForcingAxiom
import TopologyByExample.OpenProblems.Resolved.ThreadPFA
import Mathlib.Tactic

/-!
# Closed copies of the countable ordinals in surfaces under the Proper Forcing Axiom

Under the Proper Forcing Axiom each connected manifold which is not compact and in which the
closures of countable sets are compact contains a closed copy of the space of countable ordinals. In
particular this holds for simply connected surfaces. So the positive answer to a question from the
Handbook of Set-Theoretic Topology is consistent relative to a supercompact cardinal.

The manifold is the union of an increasing family of open sets `U α` for `α < ω₁` with countable
bases, such that `U α` contains the closure of the union of all `U β` for `β < α`. The boundaries of
these unions form a closed subspace, which is mapped to `ω₁` by a continuous map with compact
preimages of initial segments. The theorem of Z. Balogh and D. H. Fremlin on such maps applies.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter Order

namespace TopologyByExample.OpenProblems.Resolved.ThreadPFA

open TopologyByExample.SetTheory EncyclopediaAndHandbook

variable {M : Type} [TopologicalSpace M]

/-- An open set all of whose points have bases of neighbourhoods in a countable family. -/
private def Nice (O : Set M) : Prop :=
  IsOpen O ∧ ∃ B : Set (Set M), B.Countable ∧ (∀ W ∈ B, IsOpen W) ∧
    ∀ z ∈ O, ∀ V, IsOpen V → z ∈ V → ∃ W ∈ B, z ∈ W ∧ W ⊆ V

private theorem Nice.iUnion {ι : Type} [Countable ι] {O : ι → Set M} (h : ∀ i, Nice (O i)) :
    Nice (⋃ i, O i) := by
  choose h1 B hB hB1 hB2 using h
  refine ⟨isOpen_iUnion h1, ⋃ i, B i, countable_iUnion hB, fun W hW ↦ ?_, fun z hz V hV hzV ↦ ?_⟩
  · obtain ⟨i, hi⟩ := mem_iUnion.1 hW
    exact hB1 i W hi
  · obtain ⟨i, hi⟩ := mem_iUnion.1 hz
    obtain ⟨W, hW, h2⟩ := hB2 i z hi V hV hzV
    exact ⟨W, mem_iUnion.2 ⟨i, hW⟩, h2⟩

private theorem Nice.isCompact (hM : IsOmegaBoundedSpace M) {O : Set M} (h : Nice O) :
    IsCompact (closure O) := by
  obtain ⟨hO, B, hB, hB1, hB2⟩ := h
  have : Countable {W ∈ B | (W ∩ O).Nonempty} := (hB.mono (sep_subset _ _)).to_subtype
  have h1 : ∀ W : {W ∈ B | (W ∩ O).Nonempty}, ∃ x, x ∈ W.val ∩ O := fun W ↦ W.property.2
  choose c hc using h1
  refine (hM _ (countable_range c)).of_isClosed_subset isClosed_closure
    (closure_minimal (fun z hz ↦ mem_closure_iff.2 fun V hV hzV ↦ ?_) isClosed_closure)
  obtain ⟨W, hW, hzW, hWV⟩ := hB2 z hz V hV hzV
  exact ⟨_, hWV (hc ⟨W, hW, z, hzW, hz⟩).1, mem_range_self _⟩

private theorem exists_nice_nhds {n : ℕ} (hM : IsGeneralNManifold n M) (x : M) :
    ∃ O : Set M, Nice O ∧ x ∈ O := by
  obtain ⟨O, hO, hx, ⟨e⟩⟩ := hM.2 x
  have : SecondCountableTopology O := e.secondCountableTopology
  refine ⟨O, ⟨hO, (fun W ↦ Subtype.val '' W) '' TopologicalSpace.countableBasis O,
    (TopologicalSpace.countable_countableBasis O).image _, ?_, fun z hz V hV hzV ↦ ?_⟩, hx⟩
  · rintro _ ⟨W, hW, rfl⟩
    exact hO.isOpenMap_subtypeVal _ (TopologicalSpace.isOpen_of_mem_countableBasis hW)
  · obtain ⟨W, hW, hzW, hWV⟩ :=
      (TopologicalSpace.isBasis_countableBasis O).exists_subset_of_mem_open
        (show (⟨z, hz⟩ : O) ∈ Subtype.val ⁻¹' V from hzV)
        (hV.preimage continuous_subtypeVal)
    exact ⟨_, ⟨W, hW, rfl⟩, ⟨_, hzW, rfl⟩, image_subset_iff.2 hWV⟩

private theorem exists_nice {n : ℕ} (hM : IsGeneralNManifold n M) {K : Set M} (hK : IsCompact K) :
    ∃ O : Set M, Nice O ∧ K ⊆ O := by
  choose O hO hO' using exists_nice_nhds hM
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover O (fun x ↦ (hO x).1)
    fun x _ ↦ mem_iUnion.2 ⟨x, hO' x⟩
  refine ⟨⋃ x : t, O x, .iUnion fun x ↦ hO x, fun y hy ↦ ?_⟩
  obtain ⟨x, hx, hy'⟩ := mem_iUnion₂.1 (ht hy)
  exact mem_iUnion.2 ⟨⟨x, hx⟩, hy'⟩

/-- The union of the previous sets. -/
private def before (U : OmegaOne → Set M) (α : OmegaOne) : Set M := ⋃ β : Iio α, U β

private theorem nice_before {U : OmegaOne → Set M} (hU : ∀ α, Nice (U α)) (α : OmegaOne) :
    Nice (before U α) :=
  have : Countable (Iio α) := (OmegaOne.countable_Iio α).to_subtype
  .iUnion fun β ↦ hU β

/-- The filtration of the manifold. -/
private theorem exists_filtration {n : ℕ} (hM : IsGeneralNManifold n M)
    (hb : IsOmegaBoundedSpace M) (m : M) :
    ∃ U : OmegaOne → Set M, (∀ α, Nice (U α)) ∧ (∀ α, m ∈ U α) ∧
      ∀ α, closure (before U α) ⊆ U α := by
  have h1 : ∀ K : Set M, ∃ O, Nice O ∧ m ∈ O ∧ (Nice K → closure K ⊆ O) := by
    intro K
    by_cases hK : Nice K
    · obtain ⟨O, hO, h2⟩ := exists_nice hM ((hK.isCompact hb).insert m)
      exact ⟨O, hO, h2 (mem_insert _ _), fun _ ↦ (subset_insert _ _).trans h2⟩
    · obtain ⟨O, hO, h2⟩ := exists_nice_nhds hM m
      exact ⟨O, hO, h2, fun h ↦ (hK h).elim⟩
  choose N hN hN' hN'' using h1
  let U : OmegaOne → Set M := wellFounded_lt.fix fun α g ↦ N (⋃ β : Iio α, g β β.property)
  have hU : ∀ α, U α = N (before U α) := fun α ↦ wellFounded_lt.fix_eq _ α
  have h2 : ∀ α, Nice (U α) := fun α ↦ by
    rw [hU]
    exact hN _
  refine ⟨U, h2, fun α ↦ ?_, fun α ↦ ?_⟩
  · rw [hU]
    exact hN' _
  · conv_rhs => rw [hU]
    exact hN'' _ (nice_before h2 α)

/-- A connected manifold which is not compact and in which closures of countable sets are compact
contains a closed copy of the countable ordinals. -/
private theorem exists_omegaOne (hPFA : PFA) {n : ℕ} (hM : IsGeneralNManifold n M)
    [ConnectedSpace M] (hb : IsOmegaBoundedSpace M) (hc : ¬ CompactSpace M) :
    ∃ e : OmegaOne → M, IsClosedEmbedding e := by
  have : T2Space M := hM.1
  obtain ⟨m⟩ : Nonempty M := inferInstance
  obtain ⟨U, hU, hm, hcl⟩ := exists_filtration hM hb m
  have hP := nice_before hU
  have hUP : ∀ {α β}, α < β → U α ⊆ before U β := fun {α _} h ↦
    subset_iUnion_of_subset ⟨α, h⟩ subset_rfl
  have hPU : ∀ α, before U α ⊆ U α := fun α ↦ subset_closure.trans (hcl α)
  have hPm : ∀ {α β}, α ≤ β → before U α ⊆ before U β := fun {α β} h ↦
    iUnion_subset fun γ ↦ hUP (γ.property.trans_le h)
  have hUm : ∀ {α β}, α ≤ β → U α ⊆ U β := fun {α β} h ↦ by
    rcases h.eq_or_lt with rfl | h
    · exact subset_rfl
    · exact (hUP h).trans (hPU β)
  -- the sets cover the manifold
  have hall : ⋃ α, U α = univ := by
    refine IsClopen.eq_univ ⟨isClosed_iff_clusterPt.2 fun y hy ↦ ?_,
      isOpen_iUnion fun α ↦ (hU α).1⟩ ⟨m, mem_iUnion.2 ⟨⊥, hm ⊥⟩⟩
    obtain ⟨O, ⟨-, B, hB, hB1, hB2⟩, hyO⟩ := exists_nice_nhds hM y
    have : Countable {W ∈ B | y ∈ W} := (hB.mono (sep_subset _ _)).to_subtype
    have h1 : ∀ W : {W ∈ B | y ∈ W}, ∃ α, (W.val ∩ U α).Nonempty := fun W ↦ by
      obtain ⟨z, hz, hz'⟩ := mem_closure_iff.1 (mem_closure_iff_clusterPt.2 hy) _
        (hB1 _ W.property.1) W.property.2
      obtain ⟨α, hα⟩ := mem_iUnion.1 hz'
      exact ⟨α, z, hz, hα⟩
    choose a ha using h1
    obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range a)
    refine mem_iUnion.2 ⟨succ b, hcl _ (mem_closure_iff.2 fun V hV hyV ↦ ?_)⟩
    obtain ⟨W, hW, hyW, hWV⟩ := hB2 y hyO V hV hyV
    obtain ⟨z, hz, hz'⟩ := ha ⟨W, hW, hyW⟩
    exact ⟨z, hWV hz, hUP (lt_succ_iff.2 (hb (mem_range_self _))) hz'⟩
  -- the space of the boundaries
  let S : Set M := {x | ∃ α, x ∈ closure (before U α) ∧ x ∉ before U α}
  have key : ∀ {x α}, x ∈ closure (before U α) → x ∉ before U α → ∀ γ, x ∈ U γ ↔ α ≤ γ :=
    fun {x α} h1 h2 γ ↦ ⟨fun h ↦ not_lt.1 fun h3 ↦ h2 (hUP h3 h), fun h ↦ hUm h (hcl α h1)⟩
  have hSU : ∀ γ, ∀ x ∈ S, x ∈ U γ → x ∈ closure (before U γ) := by
    rintro γ x ⟨α, h1, h2⟩ h3
    exact closure_mono (hPm ((key h1 h2 γ).1 h3)) h1
  have hS : IsClosed S := by
    refine isClosed_iff_clusterPt.2 fun x hx ↦ ?_
    have hne : {γ | x ∈ U γ}.Nonempty := mem_iUnion.1 (hall.symm.subset (mem_univ x))
    let γ := wellFounded_lt.min _ hne
    have hγ : x ∈ U γ := wellFounded_lt.min_mem _ hne
    refine ⟨γ, ?_, fun h ↦ ?_⟩
    · refine closure_minimal (s := U γ ∩ S) (fun y hy ↦ hSU γ y hy.2 hy.1) isClosed_closure ?_
      exact (hU γ).1.inter_closure ⟨hγ, mem_closure_iff_clusterPt.2 hx⟩
    · obtain ⟨β, hβ⟩ := mem_iUnion.1 h
      exact wellFounded_lt.not_lt_min _ (show β.val ∈ {γ | x ∈ U γ} from hβ) β.property
  choose r hr hr' using fun x : S ↦ x.property
  have hrU : ∀ γ, r ⁻¹' Iic γ = Subtype.val ⁻¹' U γ := fun γ ↦
    Set.ext fun x ↦ (key (hr x) (hr' x) γ).symm
  have hrC : ∀ γ, r ⁻¹' Iic γ = Subtype.val ⁻¹' closure (before U γ) := fun γ ↦ by
    rw [hrU]
    exact Set.ext fun x ↦ ⟨hSU γ x x.property, fun h ↦ hcl γ h⟩
  have hL : Layered r := by
    refine ⟨OrderTopology.continuous_iff.2 fun γ ↦ ⟨?_, ?_⟩, fun γ ↦ ?_, fun γ ↦ ?_, fun γ ↦ ?_⟩
    · rw [← compl_Iic, preimage_compl, hrC]
      exact (isClosed_closure.preimage continuous_subtypeVal).isOpen_compl
    · have h1 : r ⁻¹' Iio γ = ⋃ β : Iio γ, r ⁻¹' Iic β.val := by
        ext x
        simp only [mem_preimage, mem_Iio, mem_iUnion, mem_Iic]
        exact ⟨fun h ↦ ⟨⟨r x, h⟩, le_rfl⟩, fun ⟨β, h⟩ ↦ h.trans_lt β.property⟩
      rw [h1]
      refine isOpen_iUnion fun β ↦ ?_
      rw [hrU]
      exact (hU _).1.preimage continuous_subtypeVal
    · rw [hrC]
      exact hS.isClosedEmbedding_subtypeVal.isCompact_preimage ((hP γ).isCompact hb)
    · have h1 : ¬ closure (before U (succ γ)) ⊆ before U (succ γ) := by
        intro h1
        have h2 : IsClosed (before U (succ γ)) := closure_subset_iff_isClosed.1 h1
        have h3 := IsClopen.eq_univ ⟨h2, (hP _).1⟩ ⟨m, hUP (lt_succ γ) (hm γ)⟩
        refine hc ⟨?_⟩
        rw [← h3, ← h2.closure_eq]
        exact (hP _).isCompact hb
      obtain ⟨x, hx, hx'⟩ := not_subset.1 h1
      refine ⟨⟨x, succ γ, hx, hx'⟩, not_le.1 fun h ↦ ?_⟩
      have h2 : (⟨x, succ γ, hx, hx'⟩ : S) ∈ r ⁻¹' Iic γ := h
      rw [hrU] at h2
      exact hx' (hUP (lt_succ γ) h2)
    · obtain ⟨-, B, hB, hB1, hB2⟩ := hU γ
      refine ⟨(fun W ↦ Subtype.val ⁻¹' W) '' B, hB.image _, ?_, fun z hz V hV hzV ↦ ?_⟩
      · rintro _ ⟨W, hW, rfl⟩
        exact (hB1 W hW).preimage continuous_subtypeVal
      · obtain ⟨V', hV', rfl⟩ := isOpen_induced_iff.1 hV
        have h2 : z ∈ r ⁻¹' Iic γ := hz
        rw [hrU] at h2
        obtain ⟨W, hW, hzW, hWV⟩ := hB2 z h2 V' hV' hzV
        exact ⟨_, ⟨W, hW, rfl⟩, hzW, preimage_mono hWV⟩
  obtain ⟨e, he⟩ := exists_closedEmbedding hPFA hL
  exact ⟨_, hS.isClosedEmbedding_subtypeVal.comp he⟩

/-- Under the Proper Forcing Axiom each simply connected surface which is not compact and in which
the closures of countable sets are compact contains a closed copy of the space of countable
ordinals. -/
public theorem op2461 (hPFA : PFA) : SimplyConnectedOmegaBoundedSurfaceContainsOmegaOne := by
  intro M _ hM hs hb hc
  have : PathConnectedSpace M := hs.1
  exact exists_omegaOne hPFA hM hb hc

end TopologyByExample.OpenProblems.Resolved.ThreadPFA
