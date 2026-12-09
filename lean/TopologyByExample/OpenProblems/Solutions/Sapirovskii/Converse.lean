/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.Sapirovskii.Mapping
public import Mathlib.Order.Zorn

/-!
# Maps onto Tychonoff cubes: the characterization

**Theorem (Šapirovskiĭ, 1980, Theorem 1).** For a compact Hausdorff space `X` and a regular
uncountable cardinal `κ` the following are equivalent:
1. `X` maps continuously onto `[0,1]^κ`;
2. some closed subset of `X` maps continuously onto `2^κ`;
3. some nonempty closed `F ⊆ X` has `πχ(x, F) ≥ κ` for every `x ∈ F`.

(Šapirovskiĭ proves this for every infinite `κ`; only regular uncountable `κ` is treated here,
presented by a regular index `ι`.) The implication 3 ⇒ 1 is the mapping theorem of
`Sapirovskii/Mapping.lean`, and 1 ⇒ 2 is `exists_isClosed_surjective_of_surjective_cube`. For
2 ⇒ 3 restrict the map to a minimal closed set still mapping onto `2^κ` (Zorn); the restriction is
irreducible, irreducible maps do not raise `π`-character at a point, and every point of `2^κ` has
`π`-character at least `κ`.

## Main results

* `exists_minimal_isClosed_image_eq_univ`: minimal closed sets mapping onto the target.
* `le_topPiCharacterAt_of_minimal`: an irreducible map from a compact space onto a Hausdorff space
  does not raise the `π`-character at a point.
* `le_topPiCharacterAt_cantorCube`: every point of `ι → Bool` (`ι` uncountable) has `π`-character
  at least `#ι`.
* `exists_isClosed_le_topPiCharacterAt_of_isClosed_surjective`: 2 ⇒ 3.
* `exists_surjective_cube_iff_exists_isClosed_surjective_cantorCube`,
  `exists_surjective_cube_iff_exists_isClosed_le_topPiCharacterAt`: the characterization.
* `exists_surjective_cube_omegaOne_iff_exists_isClosed_surjective_cantorCube`,
  `exists_surjective_cube_omegaOne_iff_exists_isClosed_not_le_aleph0`: the case `κ = ω₁`.

## References

* B. E. Šapirovskiĭ, *Maps onto Tikhonov cubes*, Russian Math. Surveys 35:3 (1980), 145–156.
* I. Juhász, *Cardinal functions in topology — ten years later*, Mathematical Centre Tracts 123
  (1980), 3.18.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology Function Cardinal

namespace TopologyByExample.Sapirovskii

universe u v

/-- Every continuous surjection from a compact space onto a `T₁` space is surjective already on
some closed set `K` which is minimal among the closed sets with this property. -/
theorem exists_minimal_isClosed_image_eq_univ {Z : Type u} {T : Type v} [TopologicalSpace Z]
    [TopologicalSpace T] [CompactSpace Z] [T1Space T] {f : Z → T} (hf : Continuous f)
    (hs : Surjective f) :
    ∃ K : Set Z, IsClosed K ∧ f '' K = Set.univ ∧
      ∀ K' : Set Z, IsClosed K' → K' ⊆ K → f '' K' = Set.univ → K' = K := by
  classical
  let Fam : Set (Set Z) := {K | IsClosed K ∧ f '' K = Set.univ}
  have hchain : ∀ C ⊆ Fam, IsChain (· ⊆ ·) C → ∃ lb ∈ Fam, ∀ K ∈ C, lb ⊆ K := by
    intro C hCF hCch
    rcases C.eq_empty_or_nonempty with rfl | hCne
    · exact ⟨Set.univ, ⟨isClosed_univ, by rw [image_univ, hs.range_eq]⟩, by simp⟩
    refine ⟨⋂₀ C, ⟨isClosed_sInter fun K hK ↦ (hCF hK).1, eq_univ_iff_forall.2 fun y ↦ ?_⟩,
      fun K hK ↦ sInter_subset_of_mem hK⟩
    have : Nonempty C := hCne.to_subtype
    have hcl : ∀ K : C, IsClosed (K.val ∩ f ⁻¹' {y}) := fun K ↦
      (hCF K.property).1.inter (isClosed_singleton.preimage hf)
    obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
      (fun K : C ↦ K.val ∩ f ⁻¹' {y})
      (fun K₁ K₂ ↦ by
        rcases hCch.total K₁.property K₂.property with h | h
        · exact ⟨K₁, Subset.rfl, inter_subset_inter_left _ h⟩
        · exact ⟨K₂, inter_subset_inter_left _ h, Subset.rfl⟩)
      (fun K ↦ by
        obtain ⟨x, hxK, hfx⟩ := ((hCF K.property).2.symm ▸ mem_univ y : y ∈ f '' K.val)
        exact ⟨x, hxK, hfx⟩)
      (fun K ↦ (hcl K).isCompact) hcl
    obtain ⟨K₀, hK₀⟩ := hCne
    exact ⟨x, fun K hK ↦ (mem_iInter.1 hx ⟨K, hK⟩).1, (mem_iInter.1 hx ⟨K₀, hK₀⟩).2⟩
  obtain ⟨K, hKF, hKmin⟩ := zorn_superset Fam hchain
  exact ⟨K, hKF.1, hKF.2, fun K' hK' hsub hsurj ↦
    Subset.antisymm hsub (hKmin ⟨hK', hsurj⟩ hsub)⟩

/-- **Irreducible maps do not raise `π`-character.** Let `g : Z → T` be a continuous surjection
from a compact space onto a Hausdorff space such that no proper closed subset of `Z` maps onto `T`.
Then every local `π`-base at `z` has at least `πχ(g z, T)` members. -/
theorem le_topPiCharacterAt_of_minimal {Z T : Type u} [TopologicalSpace Z] [TopologicalSpace T]
    [CompactSpace Z] [T2Space T] {g : Z → T} (hg : Continuous g) (hs : Surjective g)
    (hmin : ∀ K : Set Z, IsClosed K → g '' K = Set.univ → K = Set.univ) (z : Z) :
    OpenProblems.topPiCharacterAt T (g z) ≤ OpenProblems.topPiCharacterAt Z z := by
  classical
  obtain ⟨𝒱, h𝒱, hc⟩ := exists_isLocalPiBase_mk_eq z
  rw [← hc]
  let sharp : Set Z → Set T := fun V ↦ (g '' Vᶜ)ᶜ
  have hsharp : ∀ V ∈ 𝒱, IsOpen (sharp V) ∧ (sharp V).Nonempty := fun V hV ↦ by
    refine ⟨(hg.isClosedMap _ (h𝒱.1 V hV).1.isClosed_compl).isOpen_compl, ?_⟩
    by_contra hemp
    rw [not_nonempty_iff_eq_empty, compl_empty_iff] at hemp
    have := hmin _ (h𝒱.1 V hV).1.isClosed_compl hemp
    obtain ⟨w, hw⟩ := (h𝒱.1 V hV).2
    exact (this ▸ mem_univ w : w ∈ Vᶜ) hw
  have hbase : IsLocalPiBase (g z) (sharp '' 𝒱) := by
    refine ⟨fun W ⟨V, hV, hVW⟩ ↦ hVW ▸ hsharp V hV, fun U hU hzU ↦ ?_⟩
    obtain ⟨V, hV, hVU⟩ := h𝒱.2 _ (hU.preimage hg) hzU
    refine ⟨sharp V, mem_image_of_mem _ hV, fun t ht ↦ ?_⟩
    obtain ⟨w, rfl⟩ := hs t
    by_contra htU
    exact ht ⟨w, fun hwV ↦ htU (hVU hwV), rfl⟩
  exact (topPiCharacterAt_le_mk hbase).trans mk_image_le

/-- Every point of the Cantor cube `ι → Bool` with `ι` uncountable has `π`-character at least
`#ι`: fewer than `#ι` basic open sets depend on fewer than `#ι` coordinates, and fixing one other
coordinate gives a neighbourhood containing none of them. -/
theorem le_topPiCharacterAt_cantorCube {ι : Type u} (hι : ℵ₀ < #ι) (y : ι → Bool) :
    #ι ≤ OpenProblems.topPiCharacterAt (ι → Bool) y := by
  classical
  refine le_topPiCharacterAt_iff.2 fun 𝒱 h𝒱 ↦ ?_
  by_contra hlt
  push Not at hlt
  have hex : ∀ V : 𝒱, ∃ v : ι → Bool, ∃ I : Finset ι, ∃ u : ι → Set Bool,
      (∀ a ∈ I, IsOpen (u a) ∧ v a ∈ u a) ∧ (I : Set ι).pi u ⊆ V.val := fun V ↦ by
    obtain ⟨v, hv⟩ := (h𝒱.1 V.val V.property).2
    obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.1 (h𝒱.1 V.val V.property).1 v hv
    exact ⟨v, I, u, hu, hsub⟩
  choose v I u hu hsub using hex
  have hS : #(⋃ V : 𝒱, (I V : Set ι)) < #ι := by
    calc #(⋃ V : 𝒱, (I V : Set ι)) ≤ #𝒱 * ⨆ V : 𝒱, #(I V : Set ι) := mk_iUnion_le _
      _ ≤ #𝒱 * ℵ₀ := mul_le_mul_right (ciSup_le' fun V ↦ (I V).finite_toSet.lt_aleph0.le) _
      _ < #ι := mul_lt_of_lt hι.le hlt hι
  obtain ⟨i, hi⟩ : ∃ i, i ∉ ⋃ V : 𝒱, (I V : Set ι) := by
    by_contra hall
    push Not at hall
    have : (⋃ V : 𝒱, (I V : Set ι)) = Set.univ := eq_univ_of_forall hall
    rw [this, mk_univ] at hS
    exact lt_irrefl _ hS
  have hUo : IsOpen ((fun p : ι → Bool ↦ p i) ⁻¹' {y i}) :=
    (isOpen_discrete _).preimage (continuous_apply i)
  obtain ⟨V, hV, hVU⟩ := h𝒱.2 _ hUo rfl
  let w : ι → Bool := Function.update (v ⟨V, hV⟩) i (!y i)
  have hw : w ∈ V := hsub ⟨V, hV⟩ fun a ha ↦ by
    have hai : a ≠ i := fun h ↦ hi (mem_iUnion.2 ⟨⟨V, hV⟩, h ▸ ha⟩)
    simp only [w, Function.update_of_ne hai]
    exact (hu ⟨V, hV⟩ a ha).2
  have := hVU hw
  simp [w] at this

/-- If `π`-character at least `κ` holds at `a`, it holds at the image of `a` under a
homeomorphism. -/
theorem le_topPiCharacterAt_homeomorph {A B : Type u} [TopologicalSpace A] [TopologicalSpace B]
    (e : A ≃ₜ B) {a : A} {κ : Cardinal.{u}} (h : κ ≤ OpenProblems.topPiCharacterAt A a) :
    κ ≤ OpenProblems.topPiCharacterAt B (e a) := by
  refine le_topPiCharacterAt_iff.2 fun 𝒱 h𝒱 ↦ ?_
  have hbase : IsLocalPiBase a ((e ⁻¹' ·) '' 𝒱) := by
    refine ⟨fun W ⟨V, hV, hVW⟩ ↦ hVW ▸ ⟨(h𝒱.1 V hV).1.preimage e.continuous, ?_⟩,
      fun U hU haU ↦ ?_⟩
    · obtain ⟨b, hb⟩ := (h𝒱.1 V hV).2
      exact ⟨e.symm b, by simpa using hb⟩
    · obtain ⟨V, hV, hVU⟩ := h𝒱.2 (e.symm ⁻¹' U) (hU.preimage e.symm.continuous) (by simpa)
      exact ⟨e ⁻¹' V, mem_image_of_mem _ hV, fun x hx ↦ by simpa using hVU hx⟩
  exact (le_topPiCharacterAt_iff.1 h _ hbase).trans mk_image_le

variable {X : Type u} [TopologicalSpace X]

/-- **Šapirovskiĭ, Theorem 1 (2 ⇒ 3).** If a closed subset of a compact space `X` maps
continuously onto `ι → Bool`, `ι` uncountable, then some nonempty closed `F ⊆ X` has all its
points of `π`-character at least `#ι` relative to `F`. -/
theorem exists_isClosed_le_topPiCharacterAt_of_isClosed_surjective [CompactSpace X]
    {ι : Type u} (hι : ℵ₀ < #ι) {Y : Set X} (hY : IsClosed Y) {φ : Y → ι → Bool}
    (hφ : Continuous φ) (hs : Surjective φ) :
    ∃ F : Set X, IsClosed F ∧ F.Nonempty ∧
      ∀ x : F, #ι ≤ OpenProblems.topPiCharacterAt F x := by
  have : CompactSpace Y := isCompact_iff_compactSpace.1 hY.isCompact
  obtain ⟨K, hK, hKs, hKmin⟩ := exists_minimal_isClosed_image_eq_univ hφ hs
  have hcK : CompactSpace K := isCompact_iff_compactSpace.1 hK.isCompact
  let g : K → ι → Bool := fun k ↦ φ k.val
  have hg : Continuous g := hφ.comp continuous_subtypeVal
  have hgs : Surjective g := fun b ↦ by
    obtain ⟨y, hy, rfl⟩ := (hKs.symm ▸ mem_univ b : b ∈ φ '' K)
    exact ⟨⟨y, hy⟩, rfl⟩
  have hgmin : ∀ L : Set K, IsClosed L → g '' L = Set.univ → L = Set.univ := fun L hL hLs ↦ by
    have hL' : IsClosed (Subtype.val '' L : Set Y) :=
      hK.isClosedEmbedding_subtypeVal.isClosedMap _ hL
    have heq := hKmin _ hL' (image_subset_iff.2 fun (k : K) _ ↦ k.property)
      (by rw [image_image]; exact hLs)
    exact eq_univ_of_forall fun k ↦ by
      obtain ⟨k', hk', hkk⟩ := (heq.symm ▸ k.property : k.val ∈ Subtype.val '' L)
      exact Subtype.val_injective hkk ▸ hk'
  have hKle : ∀ k : K, #ι ≤ OpenProblems.topPiCharacterAt K k := fun k ↦
    (le_topPiCharacterAt_cantorCube hι (g k)).trans (le_topPiCharacterAt_of_minimal hg hgs hgmin k)
  let e : K → X := Subtype.val ∘ Subtype.val
  have he : IsClosedEmbedding e :=
    hY.isClosedEmbedding_subtypeVal.comp hK.isClosedEmbedding_subtypeVal
  have hKne : (K : Set Y).Nonempty := by
    obtain ⟨b⟩ : Nonempty (ι → Bool) := inferInstance
    obtain ⟨y, hy, -⟩ := (hKs.symm ▸ mem_univ b : b ∈ φ '' K)
    exact ⟨y, hy⟩
  refine ⟨range e, he.isClosed_range, range_nonempty_iff_nonempty.2 hKne.to_subtype, fun x ↦ ?_⟩
  let h : K ≃ₜ range e := he.isEmbedding.toHomeomorph
  have hx : h (h.symm x) = x := h.apply_symm_apply x
  rw [← hx]
  exact le_topPiCharacterAt_homeomorph h (hKle _)

section Characterization

variable [CompactSpace X] [T2Space X] {ι : Type u} [LinearOrder ι] [WellFoundedLT ι]

omit [WellFoundedLT ι] in
/-- **Šapirovskiĭ, Theorem 1.** For a regular index `ι`, a compact Hausdorff space maps
continuously onto `ι → unitInterval` iff some closed subset maps continuously onto `ι → Bool`. -/
theorem exists_surjective_cube_iff_exists_isClosed_surjective_cantorCube
    (hι : IsRegularIndex ι) :
    (∃ f : X → ι → unitInterval, Continuous f ∧ Surjective f) ↔
      ∃ Y : Set X, IsClosed Y ∧ ∃ φ : Y → ι → Bool, Continuous φ ∧ Surjective φ := by
  refine ⟨fun ⟨f, hf, hs⟩ ↦ exists_isClosed_surjective_of_surjective_cube hf hs, ?_⟩
  rintro ⟨Y, hY, φ, hφ, hs⟩
  have := hι.infinite
  exact exists_continuous_surjective_cube_of_isClosedEmbedding hY.isClosedEmbedding_subtypeVal hφ hs

/-- **Šapirovskiĭ, Theorem 1.** For a regular index `ι`, a compact Hausdorff space maps
continuously onto `ι → unitInterval` iff some nonempty closed subset `F` has all its points of
`π`-character at least `#ι` relative to `F`. -/
theorem exists_surjective_cube_iff_exists_isClosed_le_topPiCharacterAt
    (hι : IsRegularIndex ι) :
    (∃ f : X → ι → unitInterval, Continuous f ∧ Surjective f) ↔
      ∃ F : Set X, IsClosed F ∧ F.Nonempty ∧
        ∀ x : F, #ι ≤ OpenProblems.topPiCharacterAt F x := by
  refine ⟨fun ⟨f, hf, hs⟩ ↦ ?_, fun ⟨F, hF, hne, h⟩ ↦
    exists_continuous_surjective_cube_of_isClosed hι hF hne h⟩
  obtain ⟨Y, hY, φ, hφ, hφs⟩ := exists_isClosed_surjective_of_surjective_cube hf hs
  exact exists_isClosed_le_topPiCharacterAt_of_isClosed_surjective hι.aleph0_lt hY hφ hφs

end Characterization

section OmegaOne

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]

/-- **Šapirovskiĭ, `ω₁` case.** A compact Hausdorff space maps continuously onto `[0,1]^{ω₁}` iff
some closed subset maps continuously onto `2^{ω₁}`. -/
theorem exists_surjective_cube_omegaOne_iff_exists_isClosed_surjective_cantorCube :
    (∃ f : X → OmegaOne → unitInterval, Continuous f ∧ Surjective f) ↔
      ∃ Y : Set X, IsClosed Y ∧ ∃ φ : Y → OmegaOne → Bool, Continuous φ ∧ Surjective φ :=
  exists_surjective_cube_iff_exists_isClosed_surjective_cantorCube isRegularIndex_omegaOne

/-- **Šapirovskiĭ, `ω₁` case.** A compact Hausdorff space maps continuously onto `[0,1]^{ω₁}` iff
some nonempty closed subset `F` has no point of countable `π`-character relative to `F`. -/
theorem exists_surjective_cube_omegaOne_iff_exists_isClosed_not_le_aleph0 :
    (∃ f : X → OmegaOne → unitInterval, Continuous f ∧ Surjective f) ↔
      ∃ F : Set X, IsClosed F ∧ F.Nonempty ∧
        ∀ x : F, ¬ OpenProblems.topPiCharacterAt F x ≤ ℵ₀ := by
  rw [exists_surjective_cube_iff_exists_isClosed_le_topPiCharacterAt isRegularIndex_omegaOne]
  simp only [mk_omegaOne_le_topPiCharacterAt_iff]

end OmegaOne

end TopologyByExample.Sapirovskii
