/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Order.Zorn
public import TopologyByExample.Theorems.Sapirovskii.Mapping

/-!
# `TopologyByExample.Theorems.SparseTwin088`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.Sapirovskii.Converse
section _Consolidated_001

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

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.Sapirovskii.PiCharacterTightness
section _Consolidated_002

/-!
# `π`-character is bounded by tightness in compact Hausdorff spaces

**Theorem (Šapirovskiĭ, 1975).** If `X` is compact Hausdorff, then `πχ(x, X) ≤ t(X)` for every
`x ∈ X`. (Šapirovskiĭ's Theorem 1 states more: the tightness of a compact Hausdorff space equals
its hereditary `π`-character, the supremum of `πχ(y, Y)` over subspaces `Y` and points `y ∈ Y`.
Only the inequality above is proved here.)

The proof follows Juhász (*Cardinal functions in topology — ten years later*, 3.18–3.21), with
the mapping theorem of `Sapirovskii/Mapping.lean` in place of Juhász's 3.18. Let `κ ≥ t(X)` be
infinite.

* The Cantor cube `2^{κ⁺}` has tightness `> κ` (`not_isTightnessLE_cantorCube`): the constant
  function `1` is in the closure of the indicators of the initial segments, but not in the closure
  of any `κ` of them.
* Tightness `≤ κ` passes to subspaces and to images under closed continuous surjections.
* Hence no closed subset of `X` maps onto `2^{κ⁺}`, and by the mapping theorem (with the regular
  index `κ⁺`) every nonempty closed `F ⊆ X` has a point with a local `π`-base in `F` of at most `κ`
  sets (`exists_isLocalPiBase_mk_le_of_isClosed`).
* Applied to the closures of open sets, this shows that the points of `π`-character `≤ κ` are
  dense in `X`; and a point in the closure of at most `κ` of them has a local `π`-base of at most
  `κ · κ = κ` sets.

## Main results

* `IsTightnessLE X κ`: every point in the closure of a set is in the closure of at most `κ` of
  its points.
* `exists_isLocalPiBase_mk_le_of_isTightnessLE`: `t(X) ≤ κ`, `κ` infinite, gives a local `π`-base of
  at most `κ` sets at each point.
* `topPiCharacterAt_le_topTightness`, `topPiCharacter_le_topTightness`: the library forms
  `πχ(x, X) ≤ t(X)` and `πχ(X) ≤ t(X)`; `localPiCharacter_le_tightness` and
  `piCharacter_le_tightness`: the same for the floored invariants of `TopologyByExample.Cardinals`.
* `exists_countable_isLocalPiBase_of_countablyTightSpace`,
  `topPiCharacterAt_le_aleph0_of_countablyTightSpace`: countably tight compact Hausdorff spaces have
  countable `π`-character at every point.
* `exists_countable_isLocalPiBase_of_isClosed_of_countablyTightSpace`: and every nonempty closed
  subset has a point of countable `π`-character relative to it.

## References

* B. E. Šapirovskiĭ, *On the `π`-character and `π`-weight of compact Hausdorff spaces*, Dokl.
  Akad. Nauk SSSR 223:4 (1975) (in Russian; English translation in Soviet Math. Dokl. 16 (1975)),
  Theorem 1.
* I. Juhász, *Cardinal functions in topology — ten years later*, Mathematical Centre Tracts 123
  (1980), 3.20–3.21.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology Function Cardinal Order

namespace TopologyByExample.Sapirovskii

universe u

/-- A space has *tightness at most `κ`* if every point in the closure of a set `A` is in the
closure of a subset of `A` of at most `κ` points. -/
def IsTightnessLE (X : Type u) [TopologicalSpace X] (κ : Cardinal.{u}) : Prop :=
  ∀ (A : Set X) (x : X), x ∈ closure A → ∃ B ⊆ A, #B ≤ κ ∧ x ∈ closure B

variable {X : Type u} [TopologicalSpace X]

/-- Every space has tightness at most `topTightness X`. -/
theorem isTightnessLE_topTightness : IsTightnessLE X (OpenProblems.topTightness X) :=
  csInf_mem (s := {κ : Cardinal.{u} | ∀ (A : Set X) (x : X), x ∈ closure A →
    ∃ B ⊆ A, #B ≤ κ ∧ x ∈ closure B}) ⟨#X, fun A _ hx ↦ ⟨A, Subset.rfl, mk_set_le A, hx⟩⟩

/-- A countably tight space has tightness at most `ℵ₀`. -/
theorem isTightnessLE_aleph0 [CountablyTightSpace X] : IsTightnessLE X ℵ₀ := fun A x hx ↦ by
  obtain ⟨C, hCA, hC, hxC⟩ := CountablyTightSpace.out A x hx
  exact ⟨C, hCA, le_aleph0_iff_set_countable.2 hC, hxC⟩

/-- Tightness at most `κ` passes to subspaces. -/
theorem IsTightnessLE.subtype {κ : Cardinal.{u}} (h : IsTightnessLE X κ) (s : Set X) :
    IsTightnessLE s κ := by
  intro A x hx
  have hxX : x.val ∈ closure (Subtype.val '' A) :=
    image_closure_subset_closure_image continuous_subtypeVal ⟨x, hx, rfl⟩
  obtain ⟨B, hBA, hB, hxB⟩ := h _ _ hxX
  refine ⟨A ∩ Subtype.val ⁻¹' B, inter_subset_left, ?_, ?_⟩
  · exact (mk_le_mk_of_subset inter_subset_right).trans
      ((mk_preimage_of_injective _ _ Subtype.val_injective).trans hB)
  · have himg : Subtype.val '' (A ∩ Subtype.val ⁻¹' B) = B := by
      ext y
      constructor
      · rintro ⟨z, ⟨-, hz⟩, rfl⟩; exact hz
      · intro hy
        obtain ⟨z, hz, rfl⟩ := hBA hy
        exact ⟨z, ⟨hz, hy⟩, rfl⟩
    rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image, himg]
    exact hxB

/-- Tightness at most `κ` passes to images under closed continuous surjections. -/
theorem IsTightnessLE.of_isClosedMap {Y : Type u} [TopologicalSpace Y] {κ : Cardinal.{u}}
    (h : IsTightnessLE X κ) {f : X → Y} (hf : Continuous f) (hc : IsClosedMap f)
    (hs : Surjective f) : IsTightnessLE Y κ := by
  intro A y hy
  have hsub : A ⊆ f '' closure (f ⁻¹' A) := fun a ha ↦ by
    obtain ⟨x, rfl⟩ := hs a
    exact ⟨x, subset_closure ha, rfl⟩
  obtain ⟨x, hx, rfl⟩ := closure_minimal hsub (hc _ isClosed_closure) hy
  obtain ⟨B, hBA, hB, hxB⟩ := h _ _ hx
  refine ⟨f '' B, fun _ ⟨b, hb, hbe⟩ ↦ hbe ▸ hBA hb, mk_image_le.trans hB, ?_⟩
  exact image_closure_subset_closure_image hf ⟨x, hxB, rfl⟩

/-- The Cantor cube `ι → Bool` over a regular index `ι` has tightness greater than every
`κ < #ι`: the constant function `true` lies in the closure of the indicators of the initial
segments `Iio α`, but not in the closure of any fewer than `#ι` of them. -/
theorem not_isTightnessLE_cantorCube {ι : Type u} [LinearOrder ι] (hι : IsRegularIndex ι)
    {κ : Cardinal.{u}} (hκ : κ < #ι) : ¬ IsTightnessLE (ι → Bool) κ := by
  classical
  intro h
  let x : ι → ι → Bool := fun α β ↦ decide (β < α)
  have hcl : (fun _ ↦ true) ∈ closure (range x) := by
    rw [mem_closure_iff]
    intro U hU hpU
    obtain ⟨I, u, hu, hIU⟩ := isOpen_pi_iff.1 hU _ hpU
    obtain ⟨α, hα⟩ := hι.exists_gt_finset I
    refine ⟨x α, hIU fun β hβ ↦ ?_, α, rfl⟩
    simpa [x, hα β hβ] using (hu β hβ).2
  obtain ⟨B, hBx, hB, hpB⟩ := h _ _ hcl
  have hidx : ∀ b : B, ∃ α, x α = b.val := fun b ↦ hBx b.property
  choose idx hidx using hidx
  obtain ⟨γ, hγ⟩ := hι.exists_gt_range (hB.trans_lt hκ) idx
  have hclosed : IsClosed {f : ι → Bool | f γ = false} :=
    isClosed_eq (continuous_apply γ) continuous_const
  have hBsub : B ⊆ {f : ι → Bool | f γ = false} := fun b hb ↦ by
    have e : x (idx ⟨b, hb⟩) = b := hidx ⟨b, hb⟩
    have : x (idx ⟨b, hb⟩) γ = false := by simpa [x] using (hγ ⟨b, hb⟩).le
    rw [e] at this
    exact this
  have := closure_minimal hBsub hclosed hpB
  simp at this

variable [CompactSpace X] [T2Space X]

/-- **Šapirovskiĭ.** In a compact Hausdorff space of tightness at most `κ` (`κ` infinite), every
nonempty closed set `F` contains a point with a local `π`-base in `F` of at most `κ` sets. -/
theorem exists_isLocalPiBase_mk_le_of_isClosed {κ : Cardinal.{u}} (hκ : ℵ₀ ≤ κ)
    (ht : IsTightnessLE X κ) {F : Set X} (hF : IsClosed F) (hne : F.Nonempty) :
    ∃ x : F, ∃ 𝒱 : Set (Set F), IsLocalPiBase x 𝒱 ∧ #𝒱 ≤ κ := by
  by_contra hno
  push Not at hno
  have hι := isRegularIndex_stage hκ
  have : CompactSpace F := isCompact_iff_compactSpace.1 hF.isCompact
  have : Nonempty F := hne.to_subtype
  obtain ⟨A, B, hAB⟩ := exists_isDyadicSystem_of_forall_isLocalPiBase hι fun x 𝒱 h𝒱 ↦ by
    rw [CardinalFunctions.SuccessorStages.cardinal_stage]
    exact succ_le_of_lt (hno x 𝒱 h𝒱)
  obtain ⟨Y, hY, φ, hφ, hs⟩ := hAB.exists_isClosed_surjective
  have : CompactSpace Y := isCompact_iff_compactSpace.1 hY.isCompact
  refine not_isTightnessLE_cantorCube hι
    (by rw [CardinalFunctions.SuccessorStages.cardinal_stage]; exact lt_succ κ)
    (((ht.subtype F).subtype Y).of_isClosedMap hφ hφ.isClosedMap hs)

/-- In a compact Hausdorff space of tightness at most `κ` (`κ` infinite), every nonempty open set
contains a point with a local `π`-base of at most `κ` sets. -/
theorem exists_mem_isLocalPiBase_mk_le_of_isOpen {κ : Cardinal.{u}} (hκ : ℵ₀ ≤ κ)
    (ht : IsTightnessLE X κ) {U : Set X} (hU : IsOpen U) (hne : U.Nonempty) :
    ∃ x ∈ U, ∃ 𝒱 : Set (Set X), IsLocalPiBase x 𝒱 ∧ #𝒱 ≤ κ := by
  obtain ⟨x₀, hx₀U⟩ := hne
  obtain ⟨K, hKnhds, hKc, hKU⟩ := exists_mem_nhds_isClosed_subset (hU.mem_nhds hx₀U)
  obtain ⟨V, hVK, hVo, hx₀V⟩ := mem_nhds_iff.1 hKnhds
  have hFU : closure V ⊆ U := (closure_minimal hVK hKc).trans hKU
  obtain ⟨p, 𝒱F, h𝒱F, hcard⟩ :=
    exists_isLocalPiBase_mk_le_of_isClosed hκ ht isClosed_closure ⟨x₀, subset_closure hx₀V⟩
  have hopenF : ∀ P : 𝒱F, ∃ O : Set X, IsOpen O ∧ Subtype.val ⁻¹' O = P.val := fun P ↦
    isOpen_induced_iff.1 (h𝒱F.1 P.val P.property).1
  choose O hO hPO using hopenF
  refine ⟨p.val, hFU p.property, range fun P : 𝒱F ↦ O P ∩ V, ⟨?_, ?_⟩,
    mk_range_le.trans hcard⟩
  · rintro _ ⟨P, rfl⟩
    refine ⟨(hO P).inter hVo, ?_⟩
    obtain ⟨⟨z, hzF⟩, hzP⟩ := (h𝒱F.1 P.val P.property).2
    have hzO : z ∈ O P := by
      have : (⟨z, hzF⟩ : closure V) ∈ Subtype.val ⁻¹' O P := (hPO P).symm ▸ hzP
      exact this
    exact mem_closure_iff.1 hzF (O P) (hO P) hzO
  · intro W hW hpW
    obtain ⟨P, hP, hPW⟩ := h𝒱F.2 (Subtype.val ⁻¹' W) (hW.preimage continuous_subtypeVal) hpW
    refine ⟨O ⟨P, hP⟩ ∩ V, ⟨⟨P, hP⟩, rfl⟩, fun z ⟨hzO, hzV⟩ ↦ ?_⟩
    have hzP : (⟨z, subset_closure hzV⟩ : closure V) ∈ P := by
      change (⟨z, subset_closure hzV⟩ : closure V) ∈ (⟨P, hP⟩ : 𝒱F).val
      rw [← hPO ⟨P, hP⟩]
      exact hzO
    exact hPW hzP

/-- **Šapirovskiĭ's theorem, `πχ ≤ t`.** In a compact Hausdorff space of tightness at most `κ`
(`κ` infinite), every point has a local `π`-base of at most `κ` sets. -/
theorem exists_isLocalPiBase_mk_le_of_isTightnessLE {κ : Cardinal.{u}} (hκ : ℵ₀ ≤ κ)
    (ht : IsTightnessLE X κ) (p : X) :
    ∃ 𝒱 : Set (Set X), IsLocalPiBase p 𝒱 ∧ #𝒱 ≤ κ := by
  classical
  let D : Set X := {q | ∃ 𝒱 : Set (Set X), IsLocalPiBase q 𝒱 ∧ #𝒱 ≤ κ}
  have hD : Dense D := by
    rw [dense_iff_inter_open]
    intro U hU hne
    obtain ⟨x, hxU, h⟩ := exists_mem_isLocalPiBase_mk_le_of_isOpen hκ ht hU hne
    exact ⟨x, hxU, h⟩
  obtain ⟨B, hBD, hB, hpB⟩ := ht D p (hD.closure_eq ▸ mem_univ p)
  choose 𝒱 h𝒱 hc using fun q : B ↦ hBD q.property
  refine ⟨⋃ q : B, 𝒱 q, ⟨fun V hV ↦ ?_, fun U hU hpU ↦ ?_⟩, ?_⟩
  · obtain ⟨q, hq⟩ := mem_iUnion.1 hV
    exact (h𝒱 q).1 V hq
  · obtain ⟨q, hqU, hqB⟩ := mem_closure_iff.1 hpB U hU hpU
    obtain ⟨V, hV, hVU⟩ := (h𝒱 ⟨q, hqB⟩).2 U hU hqU
    exact ⟨V, mem_iUnion.2 ⟨_, hV⟩, hVU⟩
  · calc #(⋃ q : B, 𝒱 q) ≤ #B * ⨆ q : B, #(𝒱 q) := mk_iUnion_le _
      _ ≤ κ * κ := mul_le_mul' hB (ciSup_le' hc)
      _ = κ := mul_eq_self hκ

/-- **Šapirovskiĭ's theorem**: in a compact Hausdorff space, `πχ(x, X) ≤ t(X)` for every point
(library forms `topPiCharacterAt` and `topTightness`, neither floored at `ℵ₀`). -/
theorem topPiCharacterAt_le_topTightness (x : X) :
    OpenProblems.topPiCharacterAt X x ≤ OpenProblems.topTightness X := by
  set κ := OpenProblems.topTightness X
  have ht : IsTightnessLE X κ := isTightnessLE_topTightness
  rcases le_or_gt ℵ₀ κ with hκ | hκ
  · obtain ⟨𝒱, h𝒱, hc⟩ := exists_isLocalPiBase_mk_le_of_isTightnessLE hκ ht x
    exact (topPiCharacterAt_le_mk h𝒱).trans hc
  · by_cases hx : IsOpen ({x} : Set X)
    · have h1 : IsLocalPiBase x {({x} : Set X)} :=
        ⟨fun V hV ↦ by rw [mem_singleton_iff.1 hV]; exact ⟨hx, singleton_nonempty x⟩,
          fun U _ hxU ↦ ⟨{x}, mem_singleton _, singleton_subset_iff.2 hxU⟩⟩
      refine (topPiCharacterAt_le_mk h1).trans ?_
      rw [mk_singleton]
      obtain ⟨B, hB, hBc, hxB⟩ := ht {x} x (subset_closure rfl)
      have hBne : B.Nonempty := by
        by_contra hBe
        rw [not_nonempty_iff_eq_empty.1 hBe, closure_empty] at hxB
        exact hxB
      exact (Cardinal.one_le_iff_ne_zero.2 (mk_ne_zero_iff.2 hBne.to_subtype)).trans hBc
    · exfalso
      have hxcl : x ∈ closure ({x}ᶜ : Set X) := by
        by_contra hncl
        apply hx
        have : closure ({x}ᶜ : Set X) = {x}ᶜ :=
          (subset_closure).antisymm' fun y hy hyx ↦ hncl (mem_singleton_iff.1 hyx ▸ hy)
        rw [← isClosed_compl_iff, ← this]
        exact isClosed_closure
      obtain ⟨B, hB, hBc, hxB⟩ := ht _ x hxcl
      have hfin : B.Finite := lt_aleph0_iff_set_finite.1 (hBc.trans_lt hκ)
      rw [hfin.isClosed.closure_eq] at hxB
      exact hB hxB rfl

/-- **Šapirovskiĭ's theorem**: in a compact Hausdorff space, `πχ(X) ≤ t(X)`. -/
theorem topPiCharacter_le_topTightness :
    OpenProblems.topPiCharacter X ≤ OpenProblems.topTightness X :=
  ciSup_le' topPiCharacterAt_le_topTightness

/-- **Šapirovskiĭ's theorem** for the floored invariants of `TopologyByExample.Cardinals`:
`πχ(x, X) ≤ t(X)`. -/
theorem localPiCharacter_le_tightness (x : X) :
    Cardinals.localPiCharacter X x ≤ Cardinals.tightness X :=
  (topPiCharacterAt_le_topTightness x).trans (le_max_right _ _)

/-- **Šapirovskiĭ's theorem** for the floored invariants of `TopologyByExample.Cardinals`:
`πχ(X) ≤ t(X)`. -/
theorem piCharacter_le_tightness : Cardinals.piCharacter X ≤ Cardinals.tightness X :=
  max_le (le_max_left _ _) (ciSup_le' localPiCharacter_le_tightness)

/-- **Šapirovskiĭ**: every point of a countably tight compact Hausdorff space has a countable
local `π`-base. -/
theorem exists_countable_isLocalPiBase_of_countablyTightSpace [CountablyTightSpace X] (x : X) :
    ∃ 𝒱 : Set (Set X), IsLocalPiBase x 𝒱 ∧ 𝒱.Countable := by
  obtain ⟨𝒱, h𝒱, hc⟩ := exists_isLocalPiBase_mk_le_of_isTightnessLE le_rfl isTightnessLE_aleph0 x
  exact ⟨𝒱, h𝒱, le_aleph0_iff_set_countable.1 hc⟩

/-- **Šapirovskiĭ**: every point of a countably tight compact Hausdorff space has countable
`π`-character. -/
theorem topPiCharacterAt_le_aleph0_of_countablyTightSpace [CountablyTightSpace X] (x : X) :
    OpenProblems.topPiCharacterAt X x ≤ ℵ₀ :=
  topPiCharacterAt_le_aleph0_iff.2 (exists_countable_isLocalPiBase_of_countablyTightSpace x)

/-- **Šapirovskiĭ**: every nonempty closed subset of a countably tight compact Hausdorff space has
a point with a countable local `π`-base relative to it. (Closed subspaces are again countably tight
compact Hausdorff spaces.) -/
theorem exists_countable_isLocalPiBase_of_isClosed_of_countablyTightSpace [CountablyTightSpace X]
    {F : Set X} (hF : IsClosed F) (hne : F.Nonempty) :
    ∃ x : F, ∃ 𝒱 : Set (Set F), IsLocalPiBase x 𝒱 ∧ 𝒱.Countable := by
  obtain ⟨x, 𝒱, h𝒱, hc⟩ := exists_isLocalPiBase_mk_le_of_isClosed le_rfl isTightnessLE_aleph0 hF hne
  exact ⟨x, 𝒱, h𝒱, le_aleph0_iff_set_countable.1 hc⟩

end TopologyByExample.Sapirovskii

end
end _Consolidated_002
