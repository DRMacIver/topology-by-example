/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaPsi
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.WeakBaseLimits

/-!
# The Fréchet test at infinity in a compactified Ψ-space

The family generates an ideal by finite unions and finite changes.
Fréchet selection says that every set outside that ideal has an
infinite subset almost disjoint from the family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology Function OnePoint

namespace TopologyByExample.Alpha.Psi

open Orthogonal PsiSpace

variable {A B : Set (Set ℕ)}

/-- Sets covered by finitely many branches up to finitely many exceptions. -/
def Bounded (A : Set (Set ℕ)) (T : Set ℕ) : Prop :=
  ∃ F : Finset A, (T \ ⋃ a ∈ F, a.val).Finite

/-- The ideal of sets of integers whose closure misses infinity. -/
theorem bounded_iff (hA : IsAlmostDisjointFamily A) {T : Set ℕ} :
    Bounded A T ↔ ∞ ∉ closure (ground A '' T) := by
  have : T2Space (PsiSpace A) := t2Space hA.finite_inter
  constructor
  · rintro ⟨F, hf⟩ hx
    let K := ⋃ a ∈ F, basic a ∅
    have hk : IsCompact K := F.isCompact_biUnion fun a _ ↦ isCompact_basic a ∅
    have he : IsClosed ((↑) '' K : Set (OnePoint (PsiSpace A))) :=
      (hk.image continuous_coe).isClosed
    have hs : ground A '' T ⊆ ((↑) '' K) ∪ ground A '' (T \ ⋃ a ∈ F, a.val) := by
      rintro _ ⟨n, hn, rfl⟩
      by_cases h : n ∈ ⋃ a ∈ F, a.val
      · obtain ⟨a, ha, hna⟩ := mem_iUnion₂.mp h
        exact Or.inl ⟨nat n, mem_iUnion₂.mpr
          ⟨a, ha, inl_mem_basic_iff.mpr ⟨hna, by simp⟩⟩, rfl⟩
      exact Or.inr ⟨n, ⟨hn, h⟩, rfl⟩
    have h := closure_minimal hs (he.union (hf.image _).isClosed) hx
    obtain ⟨n, -, hn⟩ := h.resolve_left infty_notMem_image_coe
    exact coe_ne_infty _ hn
  intro hx
  obtain ⟨K, hk, hs⟩ := hasBasis_nhds_infty.mem_iff.mp
    (isClosed_closure.isOpen_compl.mem_nhds hx)
  rw [← compl_image_coe] at hs
  obtain ⟨F, -, hh⟩ := compact_cover hk.2
  obtain ⟨N, hn⟩ := eventually_atTop.1 hh
  refine ⟨F, (finite_Iio N).subset fun n h ↦ mem_Iio.mpr (lt_of_not_ge fun hle ↦ ?_)⟩
  have hmem : ground A n ∈ (↑) '' K := not_not.mp fun he ↦
    hs he (subset_closure (mem_image_of_mem _ h.1))
  obtain ⟨p, hp, he⟩ := hmem
  have he' : p = nat n := coe_injective he
  obtain ⟨a, ha, hna⟩ := hn n hle (he' ▸ hp)
  exact h.2 (mem_iUnion₂.mpr ⟨a, ha, hna⟩)

/-- Characterisation of Fréchet selection by the orthogonal ideal. -/
theorem frechet_iff (hA : IsAlmostDisjointFamily A) :
    FrechetUrysohnSpace (OnePoint (PsiSpace A)) ↔
      ∀ T : Set ℕ, ¬Bounded A T → ∃ S ⊆ T, S.Infinite ∧ Avoids A S := by
  have : T2Space (PsiSpace A) := t2Space hA.finite_inter
  constructor
  · intro h T ht
    have hx : ∞ ∈ closure (ground A '' T) := not_not.mp fun hn ↦ ht ((bounded_iff hA).mpr hn)
    obtain ⟨u, hu, he⟩ := mem_closure_iff_seq_limit.mp hx
    have hl : range u ⊆ ground A '' T := range_subset_iff.mpr hu
    have hg : ground A '' (ground A ⁻¹' range u) = range u :=
      image_preimage_eq_of_subset (hl.trans (image_subset_range _ _))
    refine ⟨ground A ⁻¹' range u, (image_subset_image_iff (injective A)).mp (by rwa [hg]),
      ?_, (converges hA _).mp (WeakLimits.range_converges he)⟩
    by_contra hf
    have hr := (show (ground A ⁻¹' range u).Finite from not_infinite.mp hf).image (ground A)
    rw [hg] at hr
    obtain ⟨n, -, hn⟩ := hl (hr.isClosed.mem_of_tendsto he (Eventually.of_forall mem_range_self))
    exact coe_ne_infty _ hn
  intro h
  constructor
  intro S x hx
  cases x with
  | coe x =>
    obtain ⟨v, hv, ht⟩ := mem_closure_iff_seq_limit.mp
      (show x ∈ closure (((↑) : PsiSpace A → OnePoint (PsiSpace A)) ⁻¹' S) from
        isOpenMap_coe.preimage_closure_subset_closure_preimage hx)
    exact ⟨fun n ↦ v n, hv, (continuous_coe.tendsto x).comp ht⟩
  | infty =>
    by_cases he : ∞ ∈ S
    · exact ⟨fun _ ↦ ∞, fun _ ↦ he, tendsto_const_nhds⟩
    suffices ∃ Z ⊆ S, Z.Infinite ∧ Converges ∞ Z by
      obtain ⟨Z, hz, hi, hc⟩ := this
      obtain ⟨u, -, hu, ht⟩ := tendsto_of_infinite hc hi
      exact ⟨u, fun n ↦ hz (hu n), ht⟩
    by_cases hf : (S \ range (ground A)).Finite
    · have hn : ¬Bounded A (ground A ⁻¹' S) := by
        intro hb
        have heq : S = (ground A '' (ground A ⁻¹' S)) ∪ (S \ range (ground A)) := by
          rw [image_preimage_eq_inter_range, inter_union_sdiff]
        rw [heq, closure_union, hf.isClosed.closure_eq] at hx
        exact (bounded_iff hA).mp hb (hx.resolve_right fun h ↦ he h.1)
      obtain ⟨Z, hz, hi, ha⟩ := h _ hn
      refine ⟨_, image_subset_iff.mpr hz, hi.image (injective A).injOn,
        (converges hA _).mpr ?_⟩
      rwa [preimage_image_eq _ (injective A)]
    exact ⟨_, sdiff_subset, hf, (converges hA _).mpr fun a _ ↦
      finite_empty.subset fun n h ↦ (h.1.2 (mem_range_self n)).elim⟩

/-- The trace condition used for α₄ selection also gives the Fréchet
property of the compactification. -/
theorem frechet_pair (hA : IsAlmostDisjointFamily A) (h : Pair A B) :
    FrechetUrysohnSpace (OnePoint (PsiSpace A)) := by
  classical
  apply (frechet_iff hA).mpr
  intro T ht
  by_cases hb : Avoids B T
  · have hf := h.left T hb
    let I := {a : A | (a.val ∩ T).Infinite}
    have hi : I.Finite := (hf.preimage Subtype.val_injective.injOn).subset
      fun a ha ↦ ⟨a.property, ha⟩
    let F := hi.toFinset
    let W := T \ ⋃ a ∈ F, a.val
    refine ⟨W, sdiff_subset, fun h ↦ ht ⟨F, h⟩, fun a ha ↦ ?_⟩
    by_cases hi' : (a ∩ T).Finite
    · exact hi'.subset fun n hn ↦ ⟨hn.2, hn.1.1⟩
    have hj : (⟨a, ha⟩ : A) ∈ F := hi.mem_toFinset.mpr hi'
    exact finite_empty.subset fun n hn ↦
      (hn.1.2 (mem_iUnion₂.mpr ⟨⟨a, ha⟩, hj, hn.2⟩)).elim
  unfold Avoids at hb
  push Not at hb
  obtain ⟨b, hb, hi⟩ := hb
  exact ⟨T ∩ b, inter_subset_left, hi,
    fun a ha ↦ (h.orthogonal b hb a ha).subset fun _ hy ↦ ⟨hy.1.2, hy.2⟩⟩

end TopologyByExample.Alpha.Psi
