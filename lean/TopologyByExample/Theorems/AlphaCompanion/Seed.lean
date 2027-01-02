/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCompanion.Representation
public import TopologyByExample.Theorems.AlphaQuotients.Nowhere
public import TopologyByExample.Spaces.MADPsiSpace
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.PairAlternativeAlpha

/-!
# Prescribing the size and the failure of Fréchetness

When α₁ fails, some neighbourhood omits infinitely many labels.
Start the coding there with continuum many almost disjoint branches.
The ground copy of the omitted labels has infinity in its closure.
No infinite subset of those labels can converge there.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology
open Cardinal hiding univ

namespace TopologyByExample.Alpha.Companion

open Orthogonal

/-- Plant continuum many almost disjoint sets inside a prescribed infinite set. -/
theorem seed {T : Set ℕ} (h : T.Infinite) :
    ∃ B : Set (Set ℕ), IsAlmostDisjointFamily B ∧ #B = 𝔠 ∧ ∀ b ∈ B, b ⊆ T := by
  let e (i) := (h.natEmbedding T i).val
  have hi : Injective e := Subtype.val_injective.comp (h.natEmbedding T).injective
  let b (x : ℕ → Bool) := e '' (Ellentuck.branch x).val
  have hb : Injective b := fun _ _ he ↦ injective_binaryBranch ((image_injective.mpr hi) he)
  refine ⟨range b, ⟨?_, ?_⟩, ?_, ?_⟩
  · rintro _ ⟨x, rfl⟩
    exact (Ellentuck.branch x).property.image hi.injOn
  · rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ hne
    unfold b
    rw [← image_inter hi]
    exact (Ellentuck.finite_inter_branch (fun h ↦ hne (congrArg b h))).image e
  · rw [mk_range_eq _ hb]
    simp only [mk_arrow, mk_bool, mk_denumerable, lift_id, two_power_aleph0]
  rintro _ ⟨x, rfl⟩ _ ⟨n, -, rfl⟩
  exact (h.natEmbedding T n).property

variable {X : Type} [TopologicalSpace X] {x : X} {A : Set (Set ℕ)}

/-- A seed inside a single excluded set precludes Fréchet selection. -/
theorem Code.not_frechet (c : Code x A) {U : Set X} (hu : U ∈ 𝓝 x)
    {B : Set (Set ℕ)} (hb : B.Infinite) (hs : B ⊆ A)
    (he : ∀ b ∈ B, ∀ n ∈ b, c.e n ∉ U) :
    ¬FrechetUrysohnSpace (OnePoint (PsiSpace A)) := by
  intro hf
  let T := c.e ⁻¹' Uᶜ
  have ht : (trace A T).Infinite := hb.mono fun b h ↦
    ⟨hs h, (c.ad.infinite_members b (hs h)).mono fun n hn ↦ ⟨hn, he b h n hn⟩⟩
  obtain ⟨S, hS, hi, ha⟩ := (Psi.frechet_iff_nowhere c.ad).mp hf T ht
  have hc : Converges x (c.e '' S) := (c.sets _).mpr (by
    rwa [preimage_image_eq _ c.e.injective])
  refine hi (((hc U hu).preimage c.e.injective.injOn).subset ?_)
  exact fun n hn ↦ ⟨mem_image_of_mem _ hn, hS hn⟩

/-- Without an infinite excluded set, all sets converge. -/
theorem exists_excluded (h : ¬Selects .one x) : ∃ U ∈ 𝓝 x, Uᶜ.Infinite := by
  by_contra! he
  refine h fun s hs _ ↦ ⟨⋃ i, s i, Subset.rfl, countable_iUnion fun i ↦ (hs i).1,
    (hs 0).2.1.mono (subset_iUnion _ _), fun U hu ↦ (he U hu).subset fun _ hh ↦ hh.2,
    fun i ↦ finite_empty.subset fun _ hh ↦ (hh.2 (subset_iUnion _ i hh.1)).elim⟩

/-- Even a single infinite excluded set suffices for a large code. -/
theorem large_code_of_excluded [Countable X] {U : Set X} (hu : U ∈ 𝓝 x) (hi : Uᶜ.Infinite) :
    ∃ A : Set (Set ℕ), IsAlmostDisjointFamily A ∧ #A = 𝔠 ∧
      ¬FrechetUrysohnSpace (OnePoint (PsiSpace A)) ∧ Nonempty (Code x A) := by
  have := hi.to_subtype
  have : Infinite X := Infinite.of_injective
    (Subtype.val : (Uᶜ : Set X) → X) Subtype.val_injective
  obtain ⟨e⟩ : Nonempty (ℕ ≃ X) := nonempty_equiv_of_countable
  have ht : (e ⁻¹' Uᶜ).Infinite := fun hf ↦ hi (by
    simpa only [image_preimage_eq _ e.surjective] using hf.image e)
  obtain ⟨B, hb, hm, he⟩ := seed ht
  obtain ⟨A, hs, ha, hh⟩ := Psi.encode_extending x e hb
    fun b h ↦ ⟨U, hu, fun _ hn ↦ he b h hn⟩
  let c : Code x A := ⟨e, ha, hh⟩
  have hB : B.Infinite := infinite_coe_iff.mp
    (aleph0_le_mk_iff.mp (hm.symm ▸ aleph0_le_continuum))
  refine ⟨A, ha, le_antisymm ?_ (hm ▸ mk_le_mk_of_subset hs),
    c.not_frechet hu hB hs (fun b h _ hn ↦ he b h hn), ⟨c⟩⟩
  exact (mk_subtype_le _).trans (by simp only [mk_set, mk_denumerable, two_power_aleph0, le_refl])

/-- Every genuine failure admits a continuum-sized almost disjoint code
whose compactification is not Fréchet–Urysohn. -/
theorem large_code [Countable X] (h : ¬Selects .one x) :
    ∃ A : Set (Set ℕ), IsAlmostDisjointFamily A ∧ #A = 𝔠 ∧
      ¬FrechetUrysohnSpace (OnePoint (PsiSpace A)) ∧ Nonempty (Code x A) := by
  obtain ⟨U, hu, hi⟩ := exists_excluded h
  exact large_code_of_excluded hu hi

end TopologyByExample.Alpha.Companion
