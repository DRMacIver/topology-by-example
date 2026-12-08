/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Metrizable.Urysohn
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import TopologyByExample.Spaces.CompactHausdorffBatch6ChCorson
public import TopologyByExample.Spaces.CompactHausdorffBatch6ZfcEdF
public import TopologyByExample.Theorems.CompactHausdorffBatch4ZfcTheorems
public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffOperatorTransfers
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.Katetov
public import TopologyByExample.Theorems.SigmaCompactZeroDimensional

/-!
# Batch 7 Parcel A: Šneider's theorem and CH ccc Corson compacta (`K^3`, `(K × K) / Δ × (ω + 1)`)

This file proves Šneider's classical ZFC metrization theorem and builds two CH `ccc` Corson
compacta from `KunenChCorson.Space h` resolving all four triples of Cluster 6
(`Cor ∧ ccc ∧ ¬T₆* / ¬hPar / ¬T₅* / ¬C₁`):

1. **Šneider's theorem (1945)** (`TopologyByExample.CompactHausdorff`, ZFC):
   * `compact_t2_gDelta_diagonal_metrizable`: every compact Hausdorff space with a `G_δ` diagonal
     is metrizable.
   * `compact_t2_not_metrizable_prod_not_perfectlyNormal`: if `X` is compact Hausdorff and not
     metrizable, then `X × X` is not perfectly normal (`¬T₆*`).
2. **Generic diagonal quotient of a Corson compactum** (`TopologyByExample.CorsonDiagQuot`):
   For any Corson compactum `X ↪ Σ(ℝ^Γ)`, the map
   `Φ(x, y) = (e x - e y, (e x - e y) ⊗ e x, (e x - e y) ⊗ e y)` realizes `(X × X) / Δ_X`
   directly inside a Σ-product of lines, preserving Corson compactness, zero-dimensionality, and
   `ccc` (from `X × X`), while failing first countability at the collapsed diagonal whenever `X`
   is non-metrizable (by Šneider's theorem).
3. **CH `ccc` Corson compacta** (under `ContinuumHypothesis`):
   * `TopologyByExample.KunenChCorsonCube.Space h`: `(K × K) × K`, which is `Cor`, `ccc`, `C₁`,
     `ZD`, `|X| ≤ 𝔠`, `w ≤ 𝔠`, `¬Sep`, and `¬T₅*` (by Katětov on `K² × K`).
   * `TopologyByExample.KunenChCorsonDiagQuotProdSeq.Space h`: `CorsonDiagQuot K × OnePoint ℕ`,
     which is `Cor`, `ccc`, `¬C₁`, `¬T₅*`, `ZD`, `|X| ≤ 𝔠`, `w ≤ 𝔠`, `¬Sep`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal TopologicalSpace Function

namespace TopologyByExample

universe u

/-! ## Part 1: Šneider's theorem (1945) in ZFC -/

namespace CompactHausdorff

/-- **Šneider's theorem (1945)**: every compact Hausdorff space whose diagonal is a `G_δ` set in
`X × X` is metrizable. -/
theorem compact_t2_gDelta_diagonal_metrizable {X : Type u} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] (hΔ : IsGδ (Set.diagonal X)) : MetrizableSpace X := by
  classical
  obtain ⟨𝒲, h𝒲o, h𝒲cnt, h𝒲eq⟩ := hΔ
  -- For each `W ∈ 𝒲`, cover compact `X` by finitely many open sets `U` with `cl(U) × cl(U) ⊆ W`.
  have hfin : ∀ W ∈ 𝒲, ∃ F : Finset (Set X),
      (∀ U ∈ F, IsOpen U ∧ closure U ×ˢ closure U ⊆ W) ∧ Set.univ ⊆ ⋃ U ∈ F, U := by
    intro W hW
    have hWo : IsOpen W := h𝒲o W hW
    have hpt : ∀ x : X, ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ closure U ×ˢ closure U ⊆ W := by
      intro x
      have hxW : (x, x) ∈ W := h𝒲eq ▸ (rfl : (x, x) ∈ Set.diagonal X) |> fun h ↦
        mem_sInter.1 h W hW
      obtain ⟨U₁, U₂, hU₁o, hU₂o, hxU₁, hxU₂, hU₁₂⟩ := isOpen_prod_iff.1 hWo x x hxW
      have hnhd : U₁ ∩ U₂ ∈ 𝓝 x := (hU₁o.inter hU₂o).mem_nhds ⟨hxU₁, hxU₂⟩
      obtain ⟨K, hKnhd, hKc, hKU⟩ := exists_mem_nhds_isClosed_subset hnhd
      obtain ⟨V, hVK, hVo, hxV⟩ := mem_nhds_iff.1 hKnhd
      refine ⟨V, hVo, hxV, ?_⟩
      have hclV : closure V ⊆ U₁ ∩ U₂ := (closure_minimal hVK hKc).trans hKU
      rintro ⟨a, b⟩ ⟨ha, hb⟩
      exact hU₁₂ ⟨(hclV ha).1, (hclV hb).2⟩
    choose U hUo hxU hUcl using hpt
    obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover U hUo fun x _ ↦ mem_iUnion.2 ⟨x, hxU x⟩
    refine ⟨t.image U, ?_, ?_⟩
    · intro V hV
      rcases Finset.mem_image.1 hV with ⟨x, _, rfl⟩
      exact ⟨hUo x, hUcl x⟩
    · intro x _
      obtain ⟨y, hyt, hxy⟩ := mem_iUnion₂.1 (ht (mem_univ x))
      exact mem_iUnion₂.2 ⟨U y, Finset.mem_image.2 ⟨y, hyt, rfl⟩, hxy⟩
  have hpick : ∀ W : 𝒲, ∃ F : Finset (Set X),
      (∀ U ∈ F, IsOpen U ∧ closure U ×ˢ closure U ⊆ W.val) ∧ Set.univ ⊆ ⋃ U ∈ F, U :=
    fun W ↦ hfin W.val W.property
  choose F hF hFcov using hpick
  let ℬ₀ : Set (Set X) := ⋃ W : 𝒲, (F W : Set (Set X))
  have hℬ₀cnt : ℬ₀.Countable := by
    have : Countable 𝒲 := h𝒲cnt.to_subtype
    exact countable_iUnion fun W ↦ (F W).countable_toSet
  let ℬ : Set (Set X) := range fun G : Finset ℬ₀ ↦ ⋂ U ∈ G, U.val
  have hℬcnt : ℬ.Countable := by
    have : Countable ℬ₀ := hℬ₀cnt.to_subtype
    exact countable_range _
  have hℬbasis : IsTopologicalBasis ℬ := by
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro _ ⟨G, rfl⟩
      refine isOpen_biInter_finset fun U _ ↦ ?_
      rcases mem_iUnion.1 U.property with ⟨W, hUW⟩
      exact (hF W U.val hUW).1
    · intro x O hxO hOo
      have hK : IsCompact Oᶜ := hOo.isClosed_compl.isCompact
      -- For every `y ∈ Oᶜ`, `(x, y) ∉ Δ`, so some `W ∈ 𝒲` misses `(x, y)`, and a member `U ∈ F W`
      -- containing `x` has `y ∉ closure U`.
      have hsep : ∀ y ∈ Oᶜ, ∃ U ∈ ℬ₀, x ∈ U ∧ y ∉ closure U := by
        intro y hy
        have hxy : x ≠ y := fun h ↦ hy (h ▸ hxO)
        have hnotΔ : (x, y) ∉ ⋂₀ 𝒲 := by rw [← h𝒲eq]; exact hxy
        simp only [mem_sInter, not_forall] at hnotΔ
        obtain ⟨W, hW𝒲, hnotW⟩ := hnotΔ
        obtain ⟨U, hUF, hxU⟩ := mem_iUnion₂.1 (hFcov ⟨W, hW𝒲⟩ (mem_univ x))
        refine ⟨U, mem_iUnion.2 ⟨⟨W, hW𝒲⟩, hUF⟩, hxU, fun hycl ↦ hnotW ?_⟩
        exact (hF ⟨W, hW𝒲⟩ U hUF).2 ⟨subset_closure hxU, hycl⟩
      have hcov : Oᶜ ⊆ ⋃ U : {U ∈ ℬ₀ | x ∈ U}, (closure U.val)ᶜ := fun y hy ↦ by
        obtain ⟨U, hUℬ, hxU, hycl⟩ := hsep y hy
        exact mem_iUnion.2 ⟨⟨U, hUℬ, hxU⟩, hycl⟩
      obtain ⟨t, ht⟩ := hK.elim_finite_subcover (fun U : {U ∈ ℬ₀ | x ∈ U} ↦ (closure U.val)ᶜ)
        (fun _ ↦ isClosed_closure.isOpen_compl) hcov
      let G : Finset ℬ₀ := t.image fun V ↦ ⟨V.val, V.property.1⟩
      refine ⟨⋂ U ∈ G, U.val, ⟨G, rfl⟩, ?_, ?_⟩
      · refine mem_iInter₂.2 fun U hUG ↦ ?_
        rcases Finset.mem_image.1 hUG with ⟨V, _, hVU⟩
        have hEq : V.val = U.val := congrArg Subtype.val hVU
        exact hEq ▸ V.property.2
      · intro z hz
        by_contra hzO
        obtain ⟨V, hVt, hzV⟩ := mem_iUnion₂.1 (ht hzO)
        have hzU : z ∈ V.val := mem_iInter₂.1 hz ⟨V.val, V.property.1⟩
          (Finset.mem_image.2 ⟨V, hVt, rfl⟩)
        exact hzV (subset_closure hzU)
  have : SecondCountableTopology X := ⟨⟨ℬ, hℬcnt, hℬbasis.eq_generateFrom⟩⟩
  exact TopologicalSpace.metrizableSpace_of_t3_secondCountable X

/-- If a compact Hausdorff space `X` is not metrizable, then `X × X` is not perfectly normal. -/
theorem compact_t2_not_metrizable_prod_not_perfectlyNormal {X : Type u} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] (hnm : ¬MetrizableSpace X) : ¬PerfectlyNormalSpace (X × X) := by
  intro hpn
  exact hnm (compact_t2_gDelta_diagonal_metrizable (hpn.closed_gdelta isClosed_diagonal))

/-- Binary product of Corson compacta is Corson compact. -/
theorem corsonCompact_prod {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    [hX : CorsonCompactSpace X] [hY : CorsonCompactSpace Y] : CorsonCompactSpace (X × Y) := by
  obtain ⟨_, _, Γ₁, e₁, he₁, hsupp₁⟩ := hX.out
  obtain ⟨_, _, Γ₂, e₂, he₂, hsupp₂⟩ := hY.out
  have : CompactSpace X := hX.out.1
  have : CompactSpace Y := hY.out.1
  have : T2Space X := hX.out.2.1
  have : T2Space Y := hY.out.2.1
  let e : X × Y → (Γ₁ ⊕ Γ₂ → ℝ) := fun p ↦ Sum.elim (e₁ p.1) (e₂ p.2)
  have he_cont : Continuous e := by
    refine continuous_pi fun s ↦ ?_
    rcases s with γ₁ | γ₂
    · exact (continuous_apply γ₁).comp (he₁.continuous.comp continuous_fst)
    · exact (continuous_apply γ₂).comp (he₂.continuous.comp continuous_snd)
  have he_inj : Injective e := by
    intro p q hEq
    exact Prod.ext
      (he₁.injective (funext fun γ₁ ↦ congrFun hEq (Sum.inl γ₁)))
      (he₂.injective (funext fun γ₂ ↦ congrFun hEq (Sum.inr γ₂)))
  refine ⟨inferInstance, inferInstance, Γ₁ ⊕ Γ₂, e, (he_cont.isClosedEmbedding he_inj).isEmbedding,
    fun p ↦ ?_⟩
  have hsub : {s : Γ₁ ⊕ Γ₂ | e p s ≠ 0} ⊆
      (Sum.inl '' {γ₁ | e₁ p.1 γ₁ ≠ 0}) ∪ (Sum.inr '' {γ₂ | e₂ p.2 γ₂ ≠ 0}) := by
    rintro (γ₁ | γ₂) hs
    · exact Or.inl ⟨γ₁, hs, rfl⟩
    · exact Or.inr ⟨γ₂, hs, rfl⟩
  exact (((hsupp₁ p.1).image _).union ((hsupp₂ p.2).image _)).mono hsub

end CompactHausdorff

/-! ## Part 2: Generic diagonal quotient of a Corson compactum -/

namespace CorsonDiagQuot

variable {X : Type u} [TopologicalSpace X]

/-- Explicit Σ-product map collapsing the diagonal of `X × X` to `0` using a Corson embedding
`e : X → (Γ → ℝ)`. -/
def phi {Γ : Type u} (e : X → (Γ → ℝ)) (p : X × X) :
    (Γ ⊕ (Γ × Γ) ⊕ (Γ × Γ)) → ℝ
  | Sum.inl γ => e p.1 γ - e p.2 γ
  | Sum.inr (Sum.inl (γ, δ)) => (e p.1 γ - e p.2 γ) * e p.1 δ
  | Sum.inr (Sum.inr (γ, δ)) => (e p.1 γ - e p.2 γ) * e p.2 δ

theorem continuous_phi {Γ : Type u} {e : X → (Γ → ℝ)} (he : Continuous e) :
    Continuous (phi e) := by
  refine continuous_pi fun s ↦ ?_
  rcases s with γ | ⟨γ, δ⟩ | ⟨γ, δ⟩
  · exact ((continuous_apply γ).comp (he.comp continuous_fst)).sub
      ((continuous_apply γ).comp (he.comp continuous_snd))
  · exact (((continuous_apply γ).comp (he.comp continuous_fst)).sub
      ((continuous_apply γ).comp (he.comp continuous_snd))).mul
      ((continuous_apply δ).comp (he.comp continuous_fst))
  · exact (((continuous_apply γ).comp (he.comp continuous_fst)).sub
      ((continuous_apply γ).comp (he.comp continuous_snd))).mul
      ((continuous_apply δ).comp (he.comp continuous_snd))

omit [TopologicalSpace X] in
theorem phi_eq_zero_iff {Γ : Type u} {e : X → (Γ → ℝ)} (he_inj : Injective e) (p : X × X) :
    phi e p = 0 ↔ p.1 = p.2 := by
  constructor
  · intro h0
    apply he_inj
    funext γ
    have hγ := congrFun h0 (Sum.inl γ)
    change e p.1 γ - e p.2 γ = 0 at hγ
    linarith
  · intro hEq
    funext s
    rcases s with γ | ⟨γ, δ⟩ | ⟨γ, δ⟩ <;> simp [phi, hEq]

omit [TopologicalSpace X] in
theorem phi_eq_iff {Γ : Type u} {e : X → (Γ → ℝ)} (he_inj : Injective e) (p q : X × X) :
    phi e p = phi e q ↔ p = q ∨ (p.1 = p.2 ∧ q.1 = q.2) := by
  constructor
  · intro hEq
    by_cases hp : p.1 = p.2
    · right
      have h0 : phi e p = 0 := (phi_eq_zero_iff he_inj p).2 hp
      exact ⟨hp, (phi_eq_zero_iff he_inj q).1 (hEq.symm.trans h0)⟩
    · left
      have hne_e : e p.1 ≠ e p.2 := fun h ↦ hp (he_inj h)
      have hex : ∃ γ : Γ, e p.1 γ - e p.2 γ ≠ 0 := by
        by_contra hall
        push Not at hall
        exact hne_e (funext fun γ ↦ sub_eq_zero.1 (hall γ))
      obtain ⟨γ, hγ⟩ := hex
      have hdiff : e p.1 γ - e p.2 γ = e q.1 γ - e q.2 γ := congrFun hEq (Sum.inl γ)
      have h1 : p.1 = q.1 := he_inj <| funext fun δ ↦ by
        have h := congrFun hEq (Sum.inr (Sum.inl (γ, δ)))
        change (e p.1 γ - e p.2 γ) * e p.1 δ = (e q.1 γ - e q.2 γ) * e q.1 δ at h
        rw [← hdiff] at h
        exact mul_left_cancel₀ hγ h
      have h2 : p.2 = q.2 := he_inj <| funext fun δ ↦ by
        have h := congrFun hEq (Sum.inr (Sum.inr (γ, δ)))
        change (e p.1 γ - e p.2 γ) * e p.2 δ = (e q.1 γ - e q.2 γ) * e q.2 δ at h
        rw [← hdiff] at h
        exact mul_left_cancel₀ hγ h
      exact Prod.ext h1 h2
  · rintro (rfl | ⟨hp, hq⟩)
    · rfl
    · rw [(phi_eq_zero_iff he_inj p).2 hp, (phi_eq_zero_iff he_inj q).2 hq]

omit [TopologicalSpace X] in
theorem countable_support_phi {Γ : Type u} {e : X → (Γ → ℝ)}
    (hsupp : ∀ x : X, {γ : Γ | e x γ ≠ 0}.Countable) (p : X × X) :
    {s : Γ ⊕ (Γ × Γ) ⊕ (Γ × Γ) | phi e p s ≠ 0}.Countable := by
  let S₁ := {γ : Γ | e p.1 γ ≠ 0}
  let S₂ := {γ : Γ | e p.2 γ ≠ 0}
  let S := S₁ ∪ S₂
  have hScnt : S.Countable := (hsupp p.1).union (hsupp p.2)
  have hsub : {s : Γ ⊕ (Γ × Γ) ⊕ (Γ × Γ) | phi e p s ≠ 0} ⊆
      (Sum.inl '' S) ∪
      ((fun q ↦ Sum.inr (Sum.inl q)) '' (S ×ˢ S₁)) ∪
      ((fun q ↦ Sum.inr (Sum.inr q)) '' (S ×ˢ S₂)) := by
    rintro (γ | ⟨γ, δ⟩ | ⟨γ, δ⟩) hs
    · refine Or.inl (Or.inl ⟨γ, ?_, rfl⟩)
      by_contra hnot
      simp only [S, S₁, S₂, mem_union, mem_ofPred_eq, not_or, not_not] at hnot
      exact hs (by simp [phi, hnot.1, hnot.2])
    · refine Or.inl (Or.inr ⟨(γ, δ), ⟨?_, ?_⟩, rfl⟩)
      · by_contra hnot
        simp only [S, S₁, S₂, mem_union, mem_ofPred_eq, not_or, not_not] at hnot
        exact hs (by simp [phi, hnot.1, hnot.2])
      · intro h0; exact hs (by simp [phi, h0])
    · refine Or.inr ⟨(γ, δ), ⟨?_, ?_⟩, rfl⟩
      · by_contra hnot
        simp only [S, S₁, S₂, mem_union, mem_ofPred_eq, not_or, not_not] at hnot
        exact hs (by simp [phi, hnot.1, hnot.2])
      · intro h0; exact hs (by simp [phi, h0])
  exact (((hScnt.image _).union ((hScnt.prod (hsupp p.1)).image _)).union
    ((hScnt.prod (hsupp p.2)).image _)).mono hsub

/-- Chosen Σ-product index type for a Corson compactum `X`. -/
def Idx (X : Type u) [TopologicalSpace X] [hX : CorsonCompactSpace X] : Type u :=
  Classical.choose hX.out.2.2

/-- Chosen Corson embedding for `X`. -/
def emb (X : Type u) [TopologicalSpace X] [hX : CorsonCompactSpace X] : X → (Idx X → ℝ) :=
  Classical.choose (Classical.choose_spec hX.out.2.2)

theorem isEmbedding_emb (X : Type u) [TopologicalSpace X] [hX : CorsonCompactSpace X] :
    IsEmbedding (emb X) :=
  (Classical.choose_spec (Classical.choose_spec hX.out.2.2)).1

theorem countable_support_emb (X : Type u) [TopologicalSpace X] [hX : CorsonCompactSpace X]
    (x : X) : {γ : Idx X | emb X x γ ≠ 0}.Countable :=
  (Classical.choose_spec (Classical.choose_spec hX.out.2.2)).2 x

/-- The diagonal quotient `(X × X) / Δ_X` of a Corson compactum `X`, realized as the image of
`phi (emb X)` inside `Σ(ℝ^{Γ'})`. -/
def Space (X : Type u) [TopologicalSpace X] [CorsonCompactSpace X] : Type u :=
  range (phi (emb X))

instance instTopologicalSpace (X : Type u) [TopologicalSpace X] [CorsonCompactSpace X] :
    TopologicalSpace (Space X) :=
  inferInstanceAs (TopologicalSpace (range (phi (emb X))))

/-- The canonical continuous surjection `X × X → Space X`. -/
def quot (X : Type u) [TopologicalSpace X] [CorsonCompactSpace X] (p : X × X) : Space X :=
  ⟨phi (emb X) p, p, rfl⟩

theorem continuous_quot (X : Type u) [TopologicalSpace X] [hX : CorsonCompactSpace X] :
    Continuous (quot X) :=
  Continuous.subtype_mk (continuous_phi (isEmbedding_emb X).continuous) _

theorem surjective_quot (X : Type u) [TopologicalSpace X] [CorsonCompactSpace X] :
    Surjective (quot X) := by
  rintro ⟨_, p, rfl⟩
  exact ⟨p, rfl⟩

theorem compactSpace (X : Type u) [TopologicalSpace X] [hX : CorsonCompactSpace X] :
    CompactSpace (Space X) := by
  have := hX.out.1
  rw [← isCompact_univ_iff, ← (surjective_quot X).range_eq, ← image_univ]
  exact (isCompact_univ : IsCompact (Set.univ : Set (X × X))).image (continuous_quot X)

instance instCompactSpace (X : Type u) [TopologicalSpace X] [CorsonCompactSpace X] :
    CompactSpace (Space X) := compactSpace X

theorem t2Space (X : Type u) [TopologicalSpace X] [CorsonCompactSpace X] :
    T2Space (Space X) :=
  inferInstanceAs (T2Space (range (phi (emb X))))

instance instT2Space (X : Type u) [TopologicalSpace X] [CorsonCompactSpace X] :
    T2Space (Space X) := t2Space X

theorem corsonCompactSpace (X : Type u) [TopologicalSpace X] [hX : CorsonCompactSpace X] :
    CorsonCompactSpace (Space X) :=
  ⟨compactSpace X, t2Space X, Idx X ⊕ (Idx X × Idx X) ⊕ (Idx X × Idx X), Subtype.val,
    IsEmbedding.subtypeVal, fun ⟨_, p, hp⟩ ↦ hp ▸ countable_support_phi (countable_support_emb X) p⟩

theorem zeroDimensionalSpace (X : Type u) [TopologicalSpace X] [hX : CorsonCompactSpace X]
    [ZeroDimensionalSpace X] : ZeroDimensionalSpace (Space X) := by
  have := hX.out.1
  have := hX.out.2.1
  have : ZeroDimensionalSpace (X × X) := inferInstance
  -- Every compact Hausdorff totally separated space is zero-dimensional.
  have hts : TotallySeparatedSpace (Space X) := ⟨fun z₁ _ z₂ _ hne ↦ by
    obtain ⟨p₁, rfl⟩ := surjective_quot X z₁
    obtain ⟨p₂, rfl⟩ := surjective_quot X z₂
    -- At least one of `p₁, p₂` lies off the diagonal; WLOG find a clopen `W ⊆ X × X` saturated
    -- under `quot X` separating `p₁` from `p₂`.
    have hsat_sep : ∀ (a b : X × X), quot X a ≠ quot X b → a.1 ≠ a.2 →
        ∃ U V : Set (Space X), IsOpen U ∧ IsOpen V ∧
          quot X a ∈ U ∧ quot X b ∈ V ∧ Set.univ ⊆ U ∪ V ∧ Disjoint U V := by
      intro a b hab ha_off
      -- Separate `a` from the compact closed set `Δ ∪ {b}` by a clopen set `W` in `X × X`.
      let F : Set (X × X) := Set.diagonal X ∪ {b}
      have hFc : IsClosed F := isClosed_diagonal.union isClosed_singleton
      have haF : a ∉ F := by
        rintro (hΔ | rfl)
        · exact ha_off hΔ
        · exact hab rfl
      obtain ⟨W, hWclop, haW, hWF⟩ :=
        exists_isClopen_mem_of_isOpen hFc.isOpen_compl haF
      -- Because `W` is disjoint from `Δ`, `W` is saturated for `quot X`!
      have hWsat : quot X ⁻¹' (quot X '' W) = W := by
        ext p
        constructor
        · rintro ⟨w, hwW, hwEq⟩
          have hphi : phi (emb X) w = phi (emb X) p := congrArg Subtype.val hwEq
          rcases (phi_eq_iff (isEmbedding_emb X).injective w p).1 hphi with rfl | ⟨hwΔ, _⟩
          · exact hwW
          · exact False.elim (hWF hwW (Or.inl hwΔ))
        · intro hp; exact ⟨p, hp, rfl⟩
      have hclosed_q : IsClosedMap (quot X) := (continuous_quot X).isClosedMap
      have hU_cl : IsClosed (quot X '' W) := hclosed_q W hWclop.1
      have hV_cl : IsClosed (quot X '' Wᶜ) := hclosed_q Wᶜ hWclop.2.isClosed_compl
      have hdisj : Disjoint (quot X '' W) (quot X '' Wᶜ) := by
        rw [disjoint_left]
        rintro _ ⟨w₁, hw₁, rfl⟩ ⟨w₂, hw₂, hEq⟩
        have hw₂W : w₂ ∈ quot X ⁻¹' (quot X '' W) := ⟨w₁, hw₁, hEq.symm⟩
        rw [hWsat] at hw₂W
        exact hw₂ hw₂W
      have huniv : (Set.univ : Set (Space X)) = (quot X '' W) ∪ (quot X '' Wᶜ) := by
        ext z
        simp only [mem_univ, mem_union, true_iff]
        obtain ⟨p, rfl⟩ := surjective_quot X z
        by_cases hp : p ∈ W
        · exact Or.inl ⟨p, hp, rfl⟩
        · exact Or.inr ⟨p, hp, rfl⟩
      have hU_o : IsOpen (quot X '' W) := by
        have : quot X '' W = (quot X '' Wᶜ)ᶜ := by
          ext z; constructor
          · intro h1 h2; exact disjoint_left.1 hdisj h1 h2
          · intro hnot
            have : z ∈ (quot X '' W) ∪ (quot X '' Wᶜ) := huniv ▸ mem_univ z
            exact this.resolve_right hnot
        rw [this]; exact hV_cl.isOpen_compl
      have hV_o : IsOpen (quot X '' Wᶜ) := by
        have : quot X '' Wᶜ = (quot X '' W)ᶜ := by
          ext z; constructor
          · intro h2 h1; exact disjoint_left.1 hdisj h1 h2
          · intro hnot
            have : z ∈ (quot X '' W) ∪ (quot X '' Wᶜ) := huniv ▸ mem_univ z
            exact this.resolve_left hnot
        rw [this]; exact hU_cl.isOpen_compl
      have hbW : b ∉ W := fun hb ↦ hWF hb (Or.inr rfl)
      exact ⟨quot X '' W, quot X '' Wᶜ, hU_o, hV_o, ⟨a, haW, rfl⟩, ⟨b, hbW, rfl⟩,
        huniv.subset, hdisj⟩
    by_cases hp1 : p₁.1 = p₁.2
    · have hp2 : p₂.1 ≠ p₂.2 := fun h ↦ hne (Subtype.ext
        ((phi_eq_iff (isEmbedding_emb X).injective p₁ p₂).2 (Or.inr ⟨hp1, h⟩)))
      obtain ⟨U, V, hUo, hVo, h2U, h1V, hcov, hdisj⟩ := hsat_sep p₂ p₁ hne.symm hp2
      exact ⟨V, U, hVo, hUo, h1V, h2U, by rwa [union_comm], hdisj.symm⟩
    · exact hsat_sep p₁ p₂ hne hp1⟩
  exact SigmaCompactSeparation.zeroDimensionalSpace_of_sigmaCompactSpace

theorem not_firstCountableTopology (X : Type u) [TopologicalSpace X] [hX : CorsonCompactSpace X]
    [Nonempty X] (hnm : ¬MetrizableSpace X) : ¬FirstCountableTopology (Space X) := by
  intro hfc
  have := hX.out.1
  have := hX.out.2.1
  let x₀ : X := Classical.arbitrary X
  let z₀ : Space X := quot X (x₀, x₀)
  have hz₀_gdelta : IsGδ ({z₀} : Set (Space X)) := by
    obtain ⟨U, hU⟩ := Filter.exists_antitone_basis (𝓝 z₀)
    refine ⟨range (fun n ↦ interior (U n)), ?_, countable_range _, ?_⟩
    · rintro _ ⟨n, rfl⟩
      exact isOpen_interior
    · rw [sInter_range]
      ext y
      simp only [mem_singleton_iff, mem_iInter]
      constructor
      · rintro rfl n
        exact mem_interior_iff_mem_nhds.2 (hU.mem n)
      · intro hy
        by_contra hne
        obtain ⟨n, hn⟩ := hU.mem_iff.1
          (isClosed_singleton.isOpen_compl.mem_nhds (Ne.symm hne))
        exact hn (interior_subset (hy n)) rfl
  have hpre : quot X ⁻¹' {z₀} = Set.diagonal X := by
    ext p
    simp only [mem_preimage, mem_singleton_iff, Set.mem_diagonal_iff]
    constructor
    · intro hEq
      have hphi : phi (emb X) p = phi (emb X) (x₀, x₀) := congrArg Subtype.val hEq
      have h0 : phi (emb X) p = 0 :=
        hphi.trans ((phi_eq_zero_iff (isEmbedding_emb X).injective _).2 rfl)
      exact (phi_eq_zero_iff (isEmbedding_emb X).injective p).1 h0
    · intro hp
      exact Subtype.ext ((phi_eq_iff (isEmbedding_emb X).injective p (x₀, x₀)).2 (Or.inr ⟨hp, rfl⟩))
  have hΔ : IsGδ (Set.diagonal X) := hpre ▸ hz₀_gdelta.preimage (continuous_quot X)
  exact hnm (CompactHausdorff.compact_t2_gDelta_diagonal_metrizable hΔ)

end CorsonDiagQuot

/-! ## Part 3: CH ccc Corson compacta resolving Cluster 6 (`#37, #38, #45, #46`) -/

section ChCorsonVariants

open KunenChCorson

/-! ### Cube `(K × K) × K` under `CH`: `Cor ∧ ccc ∧ C₁ ∧ ¬T₅* ∧ ZD` -/

namespace KunenChCorsonCube

/-- The cube `(K × K) × K` of Kunen's CH ccc Corson compactum. -/
def Space (h : ContinuumHypothesis) : Type :=
  (KunenChCorson.Space h × KunenChCorson.Space h) × KunenChCorson.Space h

instance instTopologicalSpace (h : ContinuumHypothesis) : TopologicalSpace (Space h) :=
  inferInstanceAs (TopologicalSpace
    ((KunenChCorson.Space h × KunenChCorson.Space h) × KunenChCorson.Space h))

theorem compactSpace {h : ContinuumHypothesis} : CompactSpace (Space h) :=
  inferInstanceAs (CompactSpace
    ((KunenChCorson.Space h × KunenChCorson.Space h) × KunenChCorson.Space h))
theorem t2Space {h : ContinuumHypothesis} : T2Space (Space h) :=
  inferInstanceAs (T2Space
    ((KunenChCorson.Space h × KunenChCorson.Space h) × KunenChCorson.Space h))
theorem nonempty {h : ContinuumHypothesis} : Nonempty (Space h) :=
  have := KunenChCorson.instNonempty h
  inferInstanceAs (Nonempty
    ((KunenChCorson.Space h × KunenChCorson.Space h) × KunenChCorson.Space h))
theorem nontrivial {h : ContinuumHypothesis} : Nontrivial (Space h) :=
  have := KunenChCorson.instNontrivial h
  inferInstanceAs (Nontrivial
    ((KunenChCorson.Space h × KunenChCorson.Space h) × KunenChCorson.Space h))
theorem zeroDimensionalSpace {h : ContinuumHypothesis} : ZeroDimensionalSpace (Space h) :=
  inferInstanceAs (ZeroDimensionalSpace
    ((KunenChCorson.Space h × KunenChCorson.Space h) × KunenChCorson.Space h))
theorem firstCountableTopology {h : ContinuumHypothesis} : FirstCountableTopology (Space h) :=
  have := KunenChCorson.firstCountableTopology (h := h)
  inferInstanceAs (FirstCountableTopology
    ((KunenChCorson.Space h × KunenChCorson.Space h) × KunenChCorson.Space h))
theorem corsonCompactSpace {h : ContinuumHypothesis} : CorsonCompactSpace (Space h) := by
  have := KunenChCorson.instCorsonCompactSpace h
  have : CorsonCompactSpace (KunenChCorson.Space h × KunenChCorson.Space h) :=
    CompactHausdorff.corsonCompact_prod
  exact CompactHausdorff.corsonCompact_prod
theorem ccc {h : ContinuumHypothesis} :
    ∀ S : Set (Set (Space h)),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  KunenChCorson.countableChainCondition_cube (h := h)
theorem not_completelyNormalSpace {h : ContinuumHypothesis} :
    ¬CompletelyNormalSpace (Space h) := by
  intro hcn
  have : CompletelyNormalSpace
      ((KunenChCorson.Space h × KunenChCorson.Space h) × KunenChCorson.Space h) := hcn
  have hpn : PerfectlyNormalSpace (KunenChCorson.Space h × KunenChCorson.Space h) :=
    CompactHausdorff.product_completelyNormal_compact_t1_infinite_perfectlyNormal
      (KunenChCorson.not_finite (h := h))
  exact CompactHausdorff.compact_t2_not_metrizable_prod_not_perfectlyNormal
    (KunenChCorson.not_metrizableSpace (h := h)) hpn
theorem not_separableSpace {h : ContinuumHypothesis} : ¬SeparableSpace (Space h) := by
  intro hsep
  have : SeparableSpace
      ((KunenChCorson.Space h × KunenChCorson.Space h) × KunenChCorson.Space h) := hsep
  have hsep_univ : IsSeparable (Set.univ : Set (KunenChCorson.Space h)) := by
    have h1 := (TopologicalSpace.isSeparable_univ_iff.2 this).image continuous_snd
    rwa [image_univ, Prod.snd_surjective.range_eq] at h1
  exact KunenChCorson.not_separableSpace (h := h)
    (TopologicalSpace.isSeparable_univ_iff.1 hsep_univ)
theorem weightAtMostContinuum {h : ContinuumHypothesis} : WeightAtMostContinuum (Space h) := by
  have := KunenChCorson.weightAtMostContinuum (h := h)
  have : WeightAtMostContinuum (KunenChCorson.Space h × KunenChCorson.Space h) :=
    CompactHausdorff.weightAtMostContinuum_prod
  exact CompactHausdorff.weightAtMostContinuum_prod

end KunenChCorsonCube

/-! ### `(K × K) / Δ × (ω + 1)` under `CH`: `Cor ∧ ccc ∧ ¬C₁ ∧ ¬T₅* ∧ ZD` -/

namespace KunenChCorsonDiagQuotProdSeq

/-- The product of `(K × K) / Δ` with the convergent sequence `OnePoint ℕ` under `CH`. -/
def Space (h : ContinuumHypothesis) : Type :=
  CorsonDiagQuot.Space (KunenChCorson.Space h) × OnePoint ℕ

instance instTopologicalSpace (h : ContinuumHypothesis) : TopologicalSpace (Space h) :=
  inferInstanceAs (TopologicalSpace (CorsonDiagQuot.Space (KunenChCorson.Space h) × OnePoint ℕ))

private theorem secondCountable_onePointNat : SecondCountableTopology (OnePoint ℕ) := by
  let ℬ : Set (Set (OnePoint ℕ)) :=
    (range fun n : ℕ ↦ {((n : ℕ) : OnePoint ℕ)}) ∪
    (range fun n : ℕ ↦ (((↑) : ℕ → OnePoint ℕ) '' {k : ℕ | k < n})ᶜ)
  have hℬcnt : ℬ.Countable := (countable_range _).union (countable_range _)
  have hℬbasis : IsTopologicalBasis ℬ := by
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro U (⟨n, rfl⟩ | ⟨n, rfl⟩)
      · exact (OnePoint.isOpen_iff_of_notMem (by simp)).2 (isOpen_discrete _)
      · exact ((Set.finite_lt_nat n).image _).isClosed.isOpen_compl
    · rintro x U hxU hUo
      rcases x with _ | n
      · rw [OnePoint.isOpen_iff_of_mem hxU] at hUo
        have hfin : (((↑) : ℕ → OnePoint ℕ) ⁻¹' U)ᶜ.Finite :=
          (isCompact_iff_finite).1 hUo.2
        obtain ⟨N, hN⟩ := hfin.bddAbove
        refine ⟨(((↑) : ℕ → OnePoint ℕ) '' {k : ℕ | k < N + 1})ᶜ,
          Or.inr ⟨N + 1, rfl⟩, ?_, ?_⟩
        · rintro ⟨k, _, hk⟩; exact OnePoint.coe_ne_infty k hk
        · rintro (_ | k) hk
          · exact hxU
          · by_contra hkU
            have hk_le : k ≤ N := hN hkU
            exact hk ⟨k, Nat.lt_succ_of_le hk_le, rfl⟩
      · refine ⟨{((n : ℕ) : OnePoint ℕ)}, Or.inl ⟨n, rfl⟩, rfl, ?_⟩
        rintro _ rfl; exact hxU
  exact ⟨⟨ℬ, hℬcnt, hℬbasis.eq_generateFrom⟩⟩

theorem compactSpace {h : ContinuumHypothesis} : CompactSpace (Space h) :=
  inferInstanceAs (CompactSpace (CorsonDiagQuot.Space (KunenChCorson.Space h) × OnePoint ℕ))
theorem t2Space {h : ContinuumHypothesis} : T2Space (Space h) :=
  inferInstanceAs (T2Space (CorsonDiagQuot.Space (KunenChCorson.Space h) × OnePoint ℕ))
theorem nonempty {h : ContinuumHypothesis} : Nonempty (Space h) :=
  have := KunenChCorson.instNonempty h
  ⟨(CorsonDiagQuot.quot _ (Classical.arbitrary _, Classical.arbitrary _), OnePoint.infty)⟩
theorem nontrivial {h : ContinuumHypothesis} : Nontrivial (Space h) :=
  have := nonempty (h := h)
  ⟨⟨((Classical.arbitrary (Space h)).1, OnePoint.infty),
    ((Classical.arbitrary (Space h)).1, ((0 : ℕ) : OnePoint ℕ)),
    fun hEq ↦ OnePoint.infty_ne_coe 0 (congrArg Prod.snd hEq)⟩⟩
theorem zeroDimensionalSpace {h : ContinuumHypothesis} : ZeroDimensionalSpace (Space h) := by
  have := CorsonDiagQuot.zeroDimensionalSpace (KunenChCorson.Space h)
  have : ZeroDimensionalSpace (OnePoint ℕ) := by
    have : TotallySeparatedSpace (OnePoint ℕ) := inferInstance
    exact SigmaCompactSeparation.zeroDimensionalSpace_of_sigmaCompactSpace
  exact inferInstanceAs (ZeroDimensionalSpace
    (CorsonDiagQuot.Space (KunenChCorson.Space h) × OnePoint ℕ))
theorem corsonCompactSpace {h : ContinuumHypothesis} : CorsonCompactSpace (Space h) := by
  have := CorsonDiagQuot.corsonCompactSpace (KunenChCorson.Space h)
  have : MetrizableSpace (OnePoint ℕ) := by
    have := secondCountable_onePointNat
    exact TopologicalSpace.metrizableSpace_of_t3_secondCountable (OnePoint ℕ)
  have : CorsonCompactSpace (OnePoint ℕ) :=
    CompactHausdorff.eberleinCompact_corsonCompact
      (h := CompactHausdorff.compact_metrizable_eberleinCompact)
  exact CompactHausdorff.corsonCompact_prod
theorem ccc {h : ContinuumHypothesis} :
    ∀ S : Set (Set (Space h)),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  have hQccc : ∀ S : Set (Set (CorsonDiagQuot.Space (KunenChCorson.Space h))),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
    ccc_of_continuous_surjective (CorsonDiagQuot.continuous_quot _)
      (CorsonDiagQuot.surjective_quot _) (KunenChCorson.countableChainCondition_prod (h := h))
  -- Product of a ccc space with a separable space (`OnePoint ℕ`) is ccc.
  classical
  intro S hSo hSdisj
  obtain ⟨D, hDcnt, hDdense⟩ := TopologicalSpace.exists_countable_dense (OnePoint ℕ)
  have hpick : ∀ s : S, ∃ (U : Set (CorsonDiagQuot.Space (KunenChCorson.Space h)))
      (V : Set (OnePoint ℕ)), IsOpen U ∧ IsOpen V ∧ U.Nonempty ∧ V.Nonempty ∧ U ×ˢ V ⊆ s.val := by
    intro s
    obtain ⟨⟨x, y⟩, hxy⟩ := (hSo s.val s.property).2
    obtain ⟨U, V, hUo, hVo, hxU, hyV, hUV⟩ := isOpen_prod_iff.1 (hSo s.val s.property).1 x y hxy
    exact ⟨U, V, hUo, hVo, ⟨x, hxU⟩, ⟨y, hyV⟩, hUV⟩
  choose U V hUo hVo hUne hVne hUV using hpick
  have hd_ex : ∀ s : S, ∃ d ∈ D, d ∈ V s := fun s ↦ by
    obtain ⟨d, hdV, hdD⟩ := hDdense.inter_open_nonempty (V s) (hVo s) (hVne s)
    exact ⟨d, hdD, hdV⟩
  choose d hdD hdV using hd_ex
  have : Countable D := hDcnt.to_subtype
  have hfiber : ∀ y : D, ({s : S | d s = y.val}).Countable := by
    intro y
    let T := (fun s : S ↦ U s) '' {s : S | d s = y.val}
    have hTcnt : T.Countable := by
      refine hQccc T ?_ ?_
      · rintro _ ⟨s, _, rfl⟩; exact ⟨hUo s, hUne s⟩
      · rintro _ ⟨s₁, hs₁, rfl⟩ _ ⟨s₂, hs₂, rfl⟩ hne
        change Disjoint (U s₁) (U s₂)
        rw [disjoint_left]
        intro x hx₁ hx₂
        have hy1 : y.val ∈ V s₁ := by have h := hdV s₁; rwa [hs₁] at h
        have hy2 : y.val ∈ V s₂ := by have h := hdV s₂; rwa [hs₂] at h
        have hp1 : (x, y.val) ∈ s₁.val := hUV s₁ ⟨hx₁, hy1⟩
        have hp2 : (x, y.val) ∈ s₂.val := hUV s₂ ⟨hx₂, hy2⟩
        exact disjoint_left.1 (hSdisj s₁.property s₂.property
          (fun heq ↦ hne (congrArg (fun s ↦ U s) (Subtype.ext heq)))) hp1 hp2
    have : Countable T := hTcnt.to_subtype
    have hinj : Injective (fun s : {s : S | d s = y.val} ↦
        (⟨U s.val, ⟨s.val, s.property, rfl⟩⟩ : T)) := by
      intro s₁ s₂ heq
      by_contra hne
      obtain ⟨x, hx⟩ := hUne s₁.val
      have heq' : U s₁.val = U s₂.val := congrArg Subtype.val heq
      have hy1 : y.val ∈ V s₁.val := by
        have h := hdV s₁.val; have e : d s₁.val = y.val := s₁.property; rwa [e] at h
      have hy2 : y.val ∈ V s₂.val := by
        have h := hdV s₂.val; have e : d s₂.val = y.val := s₂.property; rwa [e] at h
      have hp1 : (x, y.val) ∈ s₁.val.val := hUV s₁.val ⟨hx, hy1⟩
      have hp2 : (x, y.val) ∈ s₂.val.val := hUV s₂.val ⟨by rw [← heq']; exact hx, hy2⟩
      exact disjoint_left.1 (hSdisj s₁.val.property s₂.val.property
        (fun h ↦ hne (Subtype.ext (Subtype.ext h)))) hp1 hp2
    exact Set.countable_coe_iff.1 hinj.countable
  have hScov : (Set.univ : Set S) = ⋃ y : D, {s : S | d s = y.val} := by
    ext s; simp only [mem_univ, mem_iUnion, mem_ofPred_eq, true_iff]; exact ⟨⟨d s, hdD s⟩, rfl⟩
  have : Countable S := Set.countable_univ_iff.1 (hScov ▸ countable_iUnion hfiber)
  exact Set.to_countable S

theorem not_firstCountableTopology {h : ContinuumHypothesis} :
    ¬FirstCountableTopology (Space h) := by
  intro hfc
  have : FirstCountableTopology (CorsonDiagQuot.Space (KunenChCorson.Space h) × OnePoint ℕ) := hfc
  have := KunenChCorson.instNonempty h
  let f : CorsonDiagQuot.Space (KunenChCorson.Space h) →
      CorsonDiagQuot.Space (KunenChCorson.Space h) × OnePoint ℕ := fun z ↦ (z, OnePoint.infty)
  have hf_ind : IsInducing f :=
    IsInducing.of_comp (continuous_id.prodMk continuous_const) continuous_fst IsInducing.id
  have : FirstCountableTopology (CorsonDiagQuot.Space (KunenChCorson.Space h)) :=
    hf_ind.firstCountableTopology
  exact CorsonDiagQuot.not_firstCountableTopology (KunenChCorson.Space h)
    (KunenChCorson.not_metrizableSpace (h := h)) this

theorem not_completelyNormalSpace {h : ContinuumHypothesis} :
    ¬CompletelyNormalSpace (Space h) := by
  intro hcn
  have : CompletelyNormalSpace (CorsonDiagQuot.Space (KunenChCorson.Space h) × OnePoint ℕ) := hcn
  have hinf : ¬Finite (OnePoint ℕ) := by
    have : Infinite (OnePoint ℕ) :=
      Infinite.of_injective ((↑) : ℕ → OnePoint ℕ) OnePoint.coe_injective
    exact fun h ↦ @not_finite (OnePoint ℕ) this h
  have hpn : PerfectlyNormalSpace (CorsonDiagQuot.Space (KunenChCorson.Space h)) :=
    CompactHausdorff.product_completelyNormal_compact_t1_infinite_perfectlyNormal hinf
  have := KunenChCorson.instNonempty h
  let x₀ : KunenChCorson.Space h := Classical.arbitrary _
  let z₀ := CorsonDiagQuot.quot (KunenChCorson.Space h) (x₀, x₀)
  have hz₀_gdelta : IsGδ ({z₀} : Set (CorsonDiagQuot.Space (KunenChCorson.Space h))) :=
    hpn.closed_gdelta isClosed_singleton
  have hpre : CorsonDiagQuot.quot (KunenChCorson.Space h) ⁻¹' {z₀} =
      Set.diagonal (KunenChCorson.Space h) := by
    ext p
    simp only [mem_preimage, mem_singleton_iff, Set.mem_diagonal_iff]
    constructor
    · intro hEq
      have hphi : CorsonDiagQuot.phi (CorsonDiagQuot.emb (KunenChCorson.Space h)) p =
          CorsonDiagQuot.phi (CorsonDiagQuot.emb (KunenChCorson.Space h)) (x₀, x₀) :=
        congrArg Subtype.val hEq
      have h0 : CorsonDiagQuot.phi (CorsonDiagQuot.emb (KunenChCorson.Space h)) p = 0 :=
        hphi.trans ((CorsonDiagQuot.phi_eq_zero_iff
          (CorsonDiagQuot.isEmbedding_emb _).injective _).2 rfl)
      exact (CorsonDiagQuot.phi_eq_zero_iff (CorsonDiagQuot.isEmbedding_emb _).injective p).1 h0
    · intro hp
      exact Subtype.ext ((CorsonDiagQuot.phi_eq_iff
        (CorsonDiagQuot.isEmbedding_emb _).injective p (x₀, x₀)).2 (Or.inr ⟨hp, rfl⟩))
  have hΔ : IsGδ (Set.diagonal (KunenChCorson.Space h)) :=
    hpre ▸ hz₀_gdelta.preimage (CorsonDiagQuot.continuous_quot _)
  exact KunenChCorson.not_metrizableSpace (h := h)
    (CompactHausdorff.compact_t2_gDelta_diagonal_metrizable hΔ)

theorem not_separableSpace {h : ContinuumHypothesis} : ¬SeparableSpace (Space h) := by
  intro hsep
  have := corsonCompactSpace (h := h)
  have hmet : MetrizableSpace (Space h) := CompactHausdorff.corsonCompact_separable_metrizable
  exact not_firstCountableTopology (h := h) inferInstance

theorem weightAtMostContinuum {h : ContinuumHypothesis} : WeightAtMostContinuum (Space h) := by
  have := compactSpace (h := h)
  have := t2Space (h := h)
  have := corsonCompactSpace (h := h)
  have hccc := ccc (h := h)
  have hnoβ : ¬ContainsBetaNat (Space h) := by
    have : FrechetUrysohnSpace (Space h) := CompactHausdorff.corsonCompact_frechetUrysohn
    have : SequentialSpace (Space h) := inferInstance
    have : CountablyTightSpace (Space h) := CompactHausdorff.sequential_countablyTight
    exact fun hβ ↦ CompactHausdorff.containsBetaNat_not_countablyTight (h := hβ) this
  exact CompactHausdorff.compact_t2_ccc_not_containsBetaNat_weightAtMostContinuum hccc hnoβ

end KunenChCorsonDiagQuotProdSeq

end ChCorsonVariants

end TopologyByExample
