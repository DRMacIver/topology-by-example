/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch18To37
import TopologyByExample.OpenProblems.Resolved.OrderArcs
import TopologyByExample.OpenProblems.Resolved.LeavingComponents
import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer016
import TopologyByExample.Theorems.SparseTwin009
import Mathlib.Tactic

/-!
# The ample subcontinua form a deformation retract of the hyperspace

A subcontinuum `A` of a homogeneous metric continuum `X` is ample if each neighbourhood of `A`
contains a subcontinuum with `A` in its interior. We show that the space of ample subcontinua is a
strong deformation retract of the hyperspace of all subcontinua. This answers a question of Prajs.

Let `μ` be a continuous strictly increasing function on the hyperspace. For a subcontinuum `K` and
`t ≥ 0` let `G(K, t)` be the union of all subcontinua `L` that meet `K` and satisfy
`μ(K ∪ L) ≤ μ(K) + t`. Let `c(K)` be the least value of `μ(K ∪ L) - μ(K)` for the ample `L` that
meet `K`. The deformation is `(K, s) ↦ G(K, s c(K))`. It is continuous by the theorem of Effros:
for two points near each other there is a homeomorphism of `X` near the identity which maps one of
them to the other one. By the same theorem a subcontinuum that contains an ample one is ample, and
the set of ample subcontinua is closed. These two facts are due to Prajs and Whittington.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Resolved.AmpleRetract

open SemiKelley Solutions.UniformlyPathConnected

variable {X : Type} [MetricSpace X]

/-! ### Closed relations in the hyperspace -/

private theorem isClosed_meets :
    IsClosed {p : NonemptyCompacts X × NonemptyCompacts X | ((p.1 : Set X) ∩ p.2).Nonempty} := by
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  rintro ⟨K, L⟩ h
  have hd : Disjoint (K : Set X) L := disjoint_iff_inter_eq_empty.2 (not_nonempty_iff_eq_empty.1 h)
  obtain ⟨U, V, hU, hV, hKU, hLV, hUV⟩ := SeparatedNhds.of_isCompact_isCompact K.isCompact
    L.isCompact hd
  refine ⟨{K : NonemptyCompacts X | (K : Set X) ⊆ U} ×ˢ
    {L : NonemptyCompacts X | (L : Set X) ⊆ V}, ?_,
    (NonemptyCompacts.isOpen_subsets_of_isOpen hU).prod
      (NonemptyCompacts.isOpen_subsets_of_isOpen hV), hKU, hLV⟩
  rintro ⟨K', L'⟩ ⟨h1, h2⟩ ⟨x, hx, hx'⟩
  exact disjoint_left.1 hUV (h1 hx) (h2 hx')

private theorem isClosed_mem :
    IsClosed {p : NonemptyCompacts X × X | p.2 ∈ (p.1 : Set X)} := by
  have h : Continuous fun p : NonemptyCompacts X × X ↦ (p.1, ({p.2} : NonemptyCompacts X)) :=
    continuous_fst.prodMk (NonemptyCompacts.continuous_singleton.comp continuous_snd)
  convert isClosed_meets.preimage h using 1
  ext p
  simp

variable [CompactSpace X]

/-- A compact set is moved a little by a homeomorphism that moves a given point of it to a given
nearby point. -/
private theorem exists_move (hX : ∀ x y : X, ∃ h : X ≃ₜ X, h x = y) (L : NonemptyCompacts X)
    {W : Set (NonemptyCompacts X)} (hW : W ∈ 𝓝 L) (k : X) :
    ∀ᶠ k' in 𝓝 k, ∃ h : X ≃ₜ X, h k = k' ∧ L.map h h.continuous ∈ W := by
  obtain ⟨ε, hε, hεW⟩ := Metric.mem_nhds_iff.1 hW
  obtain ⟨δ, hδ, hδh⟩ := effros_pointwise hX k (half_pos hε)
  filter_upwards [Metric.ball_mem_nhds k hδ] with k' hk'
  obtain ⟨h, h1, h2⟩ := hδh k' hk'
  refine ⟨h, h1, hεW ?_⟩
  rw [Metric.mem_ball, NonemptyCompacts.dist_eq]
  refine lt_of_le_of_lt (Metric.hausdorffDist_le_of_mem_dist (half_pos hε).le ?_ ?_)
    (half_lt_self hε)
  · rintro _ ⟨x, hx, rfl⟩
    exact ⟨x, hx, (h2 x).le⟩
  · intro x hx
    exact ⟨h x, ⟨x, hx, rfl⟩, by rw [dist_comm]; exact (h2 x).le⟩

/-! ### Ample continua -/

/-- Each neighbourhood contains a continuum which is a neighbourhood. -/
private def Ample (K : NonemptyCompacts X) : Prop :=
  ∀ U : Set X, IsOpen U → (K : Set X) ⊆ U →
    ∃ B : Set X, IsCompact B ∧ IsConnected B ∧ (K : Set X) ⊆ interior B ∧ B ⊆ U

omit [CompactSpace X] in
private theorem ample_map {A : NonemptyCompacts X} (hA : Ample A) (h : X ≃ₜ X) :
    Ample (A.map h h.continuous) := by
  intro U hU hAU
  obtain ⟨B, h1, h2, h3, h4⟩ := hA (h ⁻¹' U) (hU.preimage h.continuous) (image_subset_iff.1 hAU)
  refine ⟨h '' B, h1.image h.continuous, h2.image h h.continuous.continuousOn, ?_,
    image_subset_iff.2 h4⟩
  rw [← h.image_interior]
  exact image_mono h3

omit [CompactSpace X] in
private theorem continua_map {A : NonemptyCompacts X} (hA : A ∈ Continua X) (h : X ≃ₜ X) :
    A.map h h.continuous ∈ Continua X :=
  IsPreconnected.image hA h h.continuous.continuousOn

/-- A continuum that contains an ample one is ample. -/
private theorem ample_mono (hX : ∀ x y : X, ∃ h : X ≃ₜ X, h x = y) {A L : NonemptyCompacts X}
    (hA : Ample A) (hL : L ∈ Continua X) (h : (A : Set X) ⊆ L) : Ample L := by
  have hL : IsPreconnected (L : Set X) := hL
  intro U hU hLU
  obtain ⟨V, hV, hLV, hVU⟩ := normal_exists_closure_subset L.isCompact.isClosed hU hLU
  obtain ⟨B, -, hB, hAB, hBV⟩ := hA V hV (h.trans hLV)
  obtain ⟨a, ha⟩ := A.nonempty
  have haV : a ∈ closure V := subset_closure (hLV (h ha))
  have hBM : B ⊆ connectedComponentIn (closure V) a :=
    hB.isPreconnected.subset_connectedComponentIn (interior_subset (hAB ha))
      (hBV.trans subset_closure)
  refine ⟨connectedComponentIn (closure V) a, ?_, isConnected_connectedComponentIn_iff.2 haV,
    fun l hl ↦ ?_, (connectedComponentIn_subset _ _).trans hVU⟩
  · exact (isClosed_connectedComponentIn_of_isClosed isClosed_closure a).isCompact
  · have h1 : {K : NonemptyCompacts X | (K : Set X) ⊆ V} ∈ 𝓝 L :=
      (NonemptyCompacts.isOpen_subsets_of_isOpen hV).mem_nhds hLV
    have h2 : {K : NonemptyCompacts X | ((K : Set X) ∩ interior B).Nonempty} ∈ 𝓝 L :=
      (NonemptyCompacts.isOpen_inter_nonempty_of_isOpen isOpen_interior).mem_nhds
        ⟨a, h ha, hAB ha⟩
    rw [mem_interior_iff_mem_nhds]
    filter_upwards [exists_move hX L (inter_mem h1 h2) l] with y hy
    obtain ⟨g, rfl, hg1, b, hb1, hb2⟩ := hy
    have h3 : IsPreconnected ((L.map g g.continuous : NonemptyCompacts X) : Set X) :=
      hL.image g g.continuous.continuousOn
    have h4 := h3.subset_connectedComponentIn hb1 (hg1.trans subset_closure)
    rw [connectedComponentIn_eq (hBM (interior_subset hb2))]
    exact h4 ⟨l, hl, rfl⟩

private theorem isClosed_ample (hX : ∀ x y : X, ∃ h : X ≃ₜ X, h x = y) :
    IsClosed {K : NonemptyCompacts X | K ∈ Continua X ∧ Ample K} := by
  refine isClosed_of_closure_subset fun K hK ↦ ?_
  have hKc : K ∈ Continua X :=
    closure_minimal (inter_subset_left (s := Continua X) (t := {K | Ample K}))
    isClosed_continua hK
  refine ⟨hKc, fun U hU hKU ↦ ?_⟩
  obtain ⟨k, hk⟩ := K.nonempty
  obtain ⟨η, hη, hηU⟩ := K.isCompact.exists_thickening_subset_open hU hKU
  obtain ⟨δ, hδ, hδh⟩ := effros_pointwise hX k (half_pos hη)
  have h1 : {L : NonemptyCompacts X | (L : Set X) ⊆ Metric.thickening (η / 2) (K : Set X)} ∈ 𝓝 K :=
    (NonemptyCompacts.isOpen_subsets_of_isOpen Metric.isOpen_thickening).mem_nhds
      (Metric.self_subset_thickening (half_pos hη) _)
  have h2 : {L : NonemptyCompacts X | ((L : Set X) ∩ Metric.ball k δ).Nonempty} ∈ 𝓝 K :=
    (NonemptyCompacts.isOpen_inter_nonempty_of_isOpen Metric.isOpen_ball).mem_nhds
      ⟨k, hk, Metric.mem_ball_self hδ⟩
  obtain ⟨A, ⟨hA1, a, haA, hak⟩, hAc, hA⟩ := mem_closure_iff_nhds.1 hK _ (inter_mem h1 h2)
  obtain ⟨h, rfl, hh⟩ := hδh a hak
  have h3 : ((K ⊔ A.map h.symm h.symm.continuous : NonemptyCompacts X) : Set X) =
    (K : Set X) ∪ h.symm '' A := rfl
  have hc : K ⊔ A.map h.symm h.symm.continuous ∈ Continua X := by
    have h4 : IsPreconnected (h.symm '' (A : Set X)) := continua_map hAc h.symm
    exact IsPreconnected.union k hk ⟨h k, haA, h.symm_apply_apply k⟩ hKc h4
  obtain ⟨B, hB1, hB2, hB3, hB4⟩ := ample_mono hX (ample_map hA h.symm) hc subset_union_right U hU
    (by
    rw [h3]
    refine union_subset hKU ?_
    rintro _ ⟨x, hx, rfl⟩
    refine hηU ?_
    obtain ⟨y, hy, hxy⟩ := Metric.mem_thickening_iff.1 (hA1 hx)
    refine Metric.mem_thickening_iff.2 ⟨y, hy, ?_⟩
    have h5 := hh (h.symm x)
    rw [h.apply_symm_apply, dist_comm] at h5
    linarith [dist_triangle (h.symm x) x y])
  exact ⟨B, hB1, hB2, subset_union_left.trans hB3, hB4⟩

/-! ### The cost of an ample continuum -/

/-- The ample continua that meet a set. -/
private def Near (K : NonemptyCompacts X) : Set (NonemptyCompacts X) :=
  {L | (L ∈ Continua X ∧ Ample L) ∧ ((K : Set X) ∩ L).Nonempty}

/-- The least increase of `μ` when an ample continuum is added. -/
private noncomputable def cost (μ : NonemptyCompacts X → ℝ) (K : NonemptyCompacts X) : ℝ :=
  sInf ((fun L ↦ μ (K ⊔ L) - μ K) '' Near K)

section

variable [ConnectedSpace X] (hX : ∀ x y : X, ∃ h : X ≃ₜ X, h x = y) {μ : NonemptyCompacts X → ℝ}
  (hμ : Continuous μ) (hm : StrictMono μ)

include hX hμ

private theorem exists_cost (K : NonemptyCompacts X) :
    ∃ L ∈ Near K, cost μ K = μ (K ⊔ L) - μ K ∧ ∀ M ∈ Near K, cost μ K ≤ μ (K ⊔ M) - μ K := by
  have h1 : IsCompact (Near K) :=
    ((isClosed_ample hX).inter
      (isClosed_meets.preimage (f := fun L ↦ (K, L)) (by fun_prop))).isCompact
  have h2 : (Near K).Nonempty := by
    refine ⟨⊤, ⟨isPreconnected_univ, fun U _ h ↦ ⟨univ, isCompact_univ, isConnected_univ, ?_, h⟩⟩,
      ?_⟩
    · rw [interior_univ]
      exact subset_univ _
    · obtain ⟨k, hk⟩ := K.nonempty
      exact ⟨k, hk, mem_univ k⟩
  have h3 : Continuous fun L ↦ μ (K ⊔ L) - μ K := by fun_prop
  obtain ⟨L, hL, hL1⟩ := h1.exists_isMinOn h2 h3.continuousOn
  have h4 : IsLeast ((fun L ↦ μ (K ⊔ L) - μ K) '' Near K) (μ (K ⊔ L) - μ K) :=
    ⟨⟨L, hL, rfl⟩, forall_mem_image.2 hL1⟩
  exact ⟨L, hL, h4.csInf_eq, fun M hM ↦ h4.csInf_eq.trans_le (hL1 hM)⟩

private theorem continuous_cost : Continuous (cost μ) := by
  rw [continuous_iff_lower_upperSemicontinuous, lowerSemicontinuous_iff_isClosed_preimage,
    upperSemicontinuous_iff_isOpen_preimage]
  constructor
  · intro a
    have h1 : IsClosed {p : NonemptyCompacts X × NonemptyCompacts X |
        (p.2 ∈ Continua X ∧ Ample p.2) ∧ ((p.1 : Set X) ∩ p.2).Nonempty ∧
          μ (p.1 ⊔ p.2) - μ p.1 ≤ a} :=
      ((isClosed_ample hX).preimage continuous_snd).inter
        (isClosed_meets.inter (isClosed_le
          (f := fun p : NonemptyCompacts X × NonemptyCompacts X ↦ μ (p.1 ⊔ p.2) - μ p.1)
          (by fun_prop) continuous_const))
    convert isClosedMap_fst_of_compactSpace _ h1 using 1
    ext K
    constructor
    · intro h
      obtain ⟨L, hL, hL1, -⟩ := exists_cost hX hμ K
      exact ⟨(K, L), ⟨hL.1, hL.2, hL1 ▸ h⟩, rfl⟩
    · rintro ⟨⟨K, L⟩, ⟨h1, h2, h3⟩, rfl⟩
      obtain ⟨-, -, -, h4⟩ := exists_cost hX hμ K
      exact (h4 L ⟨h1, h2⟩).trans h3
  · intro a
    rw [isOpen_iff_mem_nhds]
    intro K hK
    obtain ⟨L, ⟨⟨hL1, hL2⟩, k, hkK, hkL⟩, hL, -⟩ := exists_cost hX hμ K
    have h1 : {p : NonemptyCompacts X × NonemptyCompacts X | μ (p.1 ⊔ p.2) - μ p.1 < a} ∈
        𝓝 (K, L) :=
      (isOpen_lt (by fun_prop) continuous_const).mem_nhds (hL.symm.trans_lt hK)
    obtain ⟨W₁, hW₁, W₂, hW₂, hW⟩ := mem_nhds_prod_iff.1 h1
    obtain ⟨V, hV, hVo, hkV⟩ := mem_nhds_iff.1 (exists_move hX L hW₂ k)
    filter_upwards [hW₁, (NonemptyCompacts.isOpen_inter_nonempty_of_isOpen hVo).mem_nhds
      ⟨k, hkK, hkV⟩] with K' hK' ⟨k', hk', hk'V⟩
    obtain ⟨h, rfl, hh⟩ := hV hk'V
    obtain ⟨-, -, -, h4⟩ := exists_cost hX hμ K'
    exact (h4 (L.map h h.continuous) ⟨⟨continua_map hL1 h, ample_map hL2 h⟩, h k, hk',
      ⟨k, hkL, rfl⟩⟩).trans_lt (hW (mk_mem_prod hK' hh))

include hm

private theorem cost_nonneg (K : NonemptyCompacts X) : 0 ≤ cost μ K := by
  obtain ⟨L, -, h, -⟩ := exists_cost hX hμ K
  rw [h, sub_nonneg]
  exact hm.monotone le_sup_left

private theorem cost_eq_zero {K : NonemptyCompacts X} (hK : K ∈ Continua X) (h : Ample K) :
    cost μ K = 0 := by
  obtain ⟨-, -, -, h1⟩ := exists_cost hX hμ K
  refine le_antisymm ?_ (cost_nonneg hX hμ hm K)
  simpa using h1 K ⟨⟨hK, h⟩, by simpa using K.nonempty⟩

end

/-! ### The growth of a continuum -/

/-- The continua that meet `K` and increase `μ` by at most `t`. -/
private def Add (μ : NonemptyCompacts X → ℝ) (K : NonemptyCompacts X) (t : ℝ) :
    Set (NonemptyCompacts X) :=
  {L | L ∈ Continua X ∧ ((K : Set X) ∩ L).Nonempty ∧ μ (K ⊔ L) ≤ μ K + t}

/-- The union of the continua that meet `K` and increase `μ` by at most `t`. -/
private def grow (μ : NonemptyCompacts X → ℝ) (K : NonemptyCompacts X) (t : ℝ) : Set X :=
  ⋃ L ∈ Add μ K t, (L : Set X)

section

variable {μ : NonemptyCompacts X → ℝ}

omit [CompactSpace X] in
private theorem self_mem_add {K : NonemptyCompacts X} (hK : K ∈ Continua X) {t : ℝ} (ht : 0 ≤ t) :
    K ∈ Add μ K t :=
  ⟨hK, by simpa using K.nonempty, by simpa using ht⟩

omit [CompactSpace X] in
private theorem subset_grow {K L : NonemptyCompacts X} {t : ℝ} (hL : L ∈ Add μ K t) :
    (L : Set X) ⊆ grow μ K t :=
  subset_biUnion_of_mem (u := fun L : NonemptyCompacts X ↦ (L : Set X)) hL

omit [CompactSpace X] in
private theorem isConnected_grow {K : NonemptyCompacts X} (hK : K ∈ Continua X) {t : ℝ}
    (ht : 0 ≤ t) : IsConnected (grow μ K t) := by
  obtain ⟨k, hk⟩ := K.nonempty
  refine ⟨⟨k, subset_grow (self_mem_add hK ht) hk⟩, isPreconnected_of_forall k fun x hx ↦ ?_⟩
  obtain ⟨L, hL, hxL⟩ := mem_iUnion₂.1 hx
  obtain ⟨l, hlK, hlL⟩ := hL.2.1
  exact ⟨K ∪ L, union_subset (subset_grow (self_mem_add hK ht)) (subset_grow hL), Or.inl hk,
    Or.inr hxL, IsPreconnected.union l hlK hlL hK hL.1⟩

variable (hμ : Continuous μ) (hm : StrictMono μ)

include hμ

private theorem isClosed_grow (K : NonemptyCompacts X) (t : ℝ) : IsClosed (grow μ K t) := by
  have h1 : IsClosed {p : NonemptyCompacts X × X |
      (p.1 ∈ Continua X ∧ ((K : Set X) ∩ p.1).Nonempty ∧ μ (K ⊔ p.1) ≤ μ K + t) ∧
        p.2 ∈ (p.1 : Set X)} := by
    have h2 : IsClosed {p : NonemptyCompacts X × X | p.1 ∈ Continua X} :=
      isClosed_continua.preimage continuous_fst
    have h3 : IsClosed {p : NonemptyCompacts X × X | ((K : Set X) ∩ p.1).Nonempty} :=
      isClosed_meets.preimage (f := fun p : NonemptyCompacts X × X ↦ (K, p.1)) (by fun_prop)
    have h4 : IsClosed {p : NonemptyCompacts X × X | μ (K ⊔ p.1) ≤ μ K + t} :=
      isClosed_le (by fun_prop) continuous_const
    exact (h2.inter (h3.inter h4)).inter isClosed_mem
  convert isClosedMap_snd_of_compactSpace _ h1 using 1
  ext x
  constructor
  · intro hx
    obtain ⟨L, hL, hxL⟩ := mem_iUnion₂.1 hx
    exact ⟨(L, x), ⟨hL, hxL⟩, rfl⟩
  · rintro ⟨⟨L, x⟩, ⟨hL, hxL⟩, rfl⟩
    exact subset_grow hL hxL

private theorem isOpen_grow_subset {U : Set X} (hU : IsOpen U) :
    IsOpen {p : NonemptyCompacts X × ℝ | grow μ p.1 p.2 ⊆ U} := by
  rw [← isClosed_compl_iff]
  have h1 : IsClosed {p : (NonemptyCompacts X × ℝ) × NonemptyCompacts X |
      (p.2 ∈ Continua X ∧ ((p.1.1 : Set X) ∩ p.2).Nonempty ∧ μ (p.1.1 ⊔ p.2) ≤ μ p.1.1 + p.1.2) ∧
        ((p.2 : Set X) ∩ Uᶜ).Nonempty} := by
    have h2 : IsClosed {p : (NonemptyCompacts X × ℝ) × NonemptyCompacts X | p.2 ∈ Continua X} :=
      isClosed_continua.preimage continuous_snd
    have h3 : IsClosed {p : (NonemptyCompacts X × ℝ) × NonemptyCompacts X |
        ((p.1.1 : Set X) ∩ p.2).Nonempty} :=
      isClosed_meets.preimage (f := fun p : (NonemptyCompacts X × ℝ) × NonemptyCompacts X ↦
        (p.1.1, p.2)) (by fun_prop)
    have h4 : IsClosed {p : (NonemptyCompacts X × ℝ) × NonemptyCompacts X |
        μ (p.1.1 ⊔ p.2) ≤ μ p.1.1 + p.1.2} := isClosed_le (by fun_prop) (by fun_prop)
    have h5 : IsClosed {p : (NonemptyCompacts X × ℝ) × NonemptyCompacts X |
        ((p.2 : Set X) ∩ Uᶜ).Nonempty} :=
      (NonemptyCompacts.isClosed_inter_nonempty_of_isClosed hU.isClosed_compl).preimage
        continuous_snd
    exact (h2.inter (h3.inter h4)).inter h5
  convert isClosedMap_fst_of_compactSpace _ h1 using 1
  ext p
  constructor
  · intro h
    obtain ⟨x, hx, hxU⟩ := not_subset.1 h
    obtain ⟨L, hL, hxL⟩ := mem_iUnion₂.1 hx
    exact ⟨(p, L), ⟨hL, x, hxL, hxU⟩, rfl⟩
  · rintro ⟨⟨p, L⟩, ⟨hL, x, hxL, hxU⟩, rfl⟩ h
    exact hxU (h (subset_grow hL hxL))

include hm

omit [CompactSpace X] hμ in
private theorem grow_zero {K : NonemptyCompacts X} (hK : K ∈ Continua X) : grow μ K 0 = K := by
  refine (iUnion₂_subset fun L hL ↦ ?_).antisymm (subset_grow (self_mem_add hK le_rfl))
  have h1 : K ⊔ L = K := by
    by_contra h
    have h2 : K < K ⊔ L := lt_of_le_of_ne le_sup_left (Ne.symm h)
    exact absurd hL.2.2 (by simpa using hm h2)
  exact fun x hx ↦ h1.le (Or.inr hx : x ∈ ((K ⊔ L : NonemptyCompacts X) : Set X))

/-- If the union meets an open set, then nearby unions meet it. -/
private theorem grow_meets (hX : ∀ x y : X, ∃ h : X ≃ₜ X, h x = y) {U : Set X} (hU : IsOpen U)
    {p : NonemptyCompacts X × ℝ} (h : (grow μ p.1 p.2 ∩ U).Nonempty) :
    ∀ᶠ q in 𝓝 p, q.1 ∈ Continua X → 0 ≤ q.2 → (grow μ q.1 q.2 ∩ U).Nonempty := by
  obtain ⟨K, t⟩ := p
  obtain ⟨x, hx, hxU⟩ := h
  obtain ⟨L, ⟨hL1, ⟨k, hkK, hkL⟩, hL2⟩, hxL⟩ := mem_iUnion₂.1 hx
  by_cases hxK : x ∈ (K : Set X)
  · filter_upwards [continuous_fst.continuousAt.preimage_mem_nhds
      ((NonemptyCompacts.isOpen_inter_nonempty_of_isOpen hU).mem_nhds ⟨x, hxK, hxU⟩)]
      with q hq h1 h2
    obtain ⟨y, hy, hyU⟩ := hq
    exact ⟨y, subset_grow (self_mem_add h1 h2) hy, hyU⟩
  -- a smaller continuum that still meets the open set
  obtain ⟨C, hC1, hkC, hC2, hC3⟩ : ∃ C ∈ Continua X, k ∈ (C : Set X) ∧ ((C : Set X) ∩ U).Nonempty ∧
      μ (K ⊔ C) < μ K + t := by
    obtain ⟨ε, hε, hεU⟩ := Metric.isOpen_iff.1 (hU.inter K.isCompact.isClosed.isOpen_compl) x
      ⟨hxU, hxK⟩
    have hsub : Metric.closedBall x (ε / 2) ⊆ U ∩ (K : Set X)ᶜ :=
      (Metric.closedBall_subset_ball (half_lt_self hε)).trans hεU
    obtain ⟨C, h1, h2, h3, h4, h5⟩ := LeavingComponents.exists_leaving L.isCompact.isClosed hL1
      (O := (Metric.closedBall x (ε / 2))ᶜ) Metric.isClosed_closedBall.isOpen_compl
      (fun h ↦ h hxL (Metric.mem_closedBall_self (half_pos hε).le))
      (d := k) ⟨hkL, fun h ↦ (hsub h).2 hkK⟩
    refine ⟨⟨⟨C, h2⟩, ⟨k, h4⟩⟩, h3, h4, ?_, ?_⟩
    · obtain ⟨y, hy, hy'⟩ := not_subset.1 h5
      exact ⟨y, hy, (hsub (not_notMem.1 hy')).1⟩
    · refine lt_of_lt_of_le (hm (lt_of_le_not_ge (sup_le le_sup_left fun y hy ↦
        Or.inr (h1 hy).1) fun h ↦ ?_)) hL2
      rcases h (Or.inr hxL : x ∈ ((K ⊔ L : NonemptyCompacts X) : Set X)) with h6 | h6
      · exact hxK h6
      · have h7 : closure (Metric.closedBall x (ε / 2))ᶜ ⊆ (Metric.ball x (ε / 2))ᶜ :=
          closure_minimal (compl_subset_compl.2 Metric.ball_subset_closedBall)
            Metric.isOpen_ball.isClosed_compl
        exact h7 (h1 h6).2 (Metric.mem_ball_self (half_pos hε))
  have h1 : {q : (NonemptyCompacts X × ℝ) × NonemptyCompacts X |
      μ (q.1.1 ⊔ q.2) < μ q.1.1 + q.1.2} ∈ 𝓝 ((K, t), C) :=
    (isOpen_lt (by fun_prop) (by fun_prop)).mem_nhds hC3
  obtain ⟨W₁, hW₁, W₂, hW₂, hW⟩ := mem_nhds_prod_iff.1 h1
  obtain ⟨V, hV, hVo, hkV⟩ := mem_nhds_iff.1 (exists_move hX C (inter_mem hW₂
    ((NonemptyCompacts.isOpen_inter_nonempty_of_isOpen hU).mem_nhds hC2)) k)
  filter_upwards [hW₁, continuous_fst.continuousAt.preimage_mem_nhds
    ((NonemptyCompacts.isOpen_inter_nonempty_of_isOpen hVo).mem_nhds ⟨k, hkK, hkV⟩)]
    with q hq ⟨k', hk', hk'V⟩ _ _
  obtain ⟨h, rfl, hh1, y, hy, hyU⟩ := hV hk'V
  have h2 : μ (q.1 ⊔ C.map h h.continuous) < μ q.1 + q.2 := hW (mk_mem_prod hq hh1)
  exact ⟨y, subset_grow ⟨continua_map hC1 h, ⟨h k, hk', ⟨k, hkC, rfl⟩⟩, h2.le⟩ hy, hyU⟩

end

/-! ### The retraction -/

/-- The ample subcontinua of a homogeneous metric continuum form a strong deformation retract of
the hyperspace of its subcontinua. -/
theorem op2054 : Opit2Ch18To37.PrajsAmpleSubcontinuaDeformationRetractOfHyperspace := by
  intro X _ hc hX
  obtain ⟨⟨_, _, _, _⟩, _⟩ := hc
  let := metrizableSpaceMetric X
  have hX : ∀ x y : X, ∃ h : X ≃ₜ X, h x = y := hX
  obtain ⟨μ, hμ, hm⟩ := exists_strictMono (X := X)
  let e := Solutions.TbeOp0508.vietoris X
  let c (K : SubcontinuumHyperspace X) : NonemptyCompacts X := e K.val
  have hc : Continuous c := e.continuous.comp continuous_subtypeVal
  have hcC (K : SubcontinuumHyperspace X) : c K ∈ Continua X := K.property.isPreconnected
  have hs (K : SubcontinuumHyperspace X) (s : unitInterval) : 0 ≤ (s : ℝ) * cost μ (c K) :=
    mul_nonneg s.property.1 (cost_nonneg hX hμ hm _)
  let P (p : SubcontinuumHyperspace X × unitInterval) : NonemptyCompacts X × ℝ :=
    (c p.1, (p.2 : ℝ) * cost μ (c p.1))
  have hP : Continuous P := by
    have := continuous_cost hX hμ
    fun_prop
  let H (p : SubcontinuumHyperspace X × unitInterval) : SubcontinuumHyperspace X :=
    ⟨⟨grow μ (P p).1 (P p).2, isClosed_grow hμ _ _, (isConnected_grow (hcC _) (hs _ _)).nonempty⟩,
      isConnected_grow (hcC _) (hs _ _)⟩
  have hH0 (K : SubcontinuumHyperspace X) (s : unitInterval) (h : (s : ℝ) * cost μ (c K) = 0) :
      H (K, s) = K := by
    refine Subtype.ext (Subtype.ext ?_)
    change grow μ (c K) ((s : ℝ) * cost μ (c K)) = K.val.val
    rw [h]
    exact grow_zero hm (hcC K)
  refine ⟨H, ?_, fun K ↦ hH0 K 0 (by simp), fun K ↦ ?_, fun K hK s ↦ hH0 K s ?_⟩
  · refine Continuous.subtype_mk (continuous_generateFrom_iff.2 ?_) _
    rintro _ (⟨U, hU, rfl⟩ | ⟨U, hU, rfl⟩)
    · exact (isOpen_grow_subset hμ hU).preimage hP
    · refine isOpen_iff_mem_nhds.2 fun p hp ↦ ?_
      filter_upwards [hP.continuousAt.eventually (grow_meets hμ hm hX hU hp)] with q hq
      exact hq (hcC _) (hs _ _)
  · obtain ⟨L, ⟨⟨hL1, hL2⟩, hL3⟩, hL, -⟩ := exists_cost hX hμ (c K)
    have h1 : L ∈ Add μ (c K) (((1 : unitInterval) : ℝ) * cost μ (c K)) :=
      ⟨hL1, hL3, by simp [hL]⟩
    let G : NonemptyCompacts X := ⟨⟨(H (K, 1)).val.val, (H (K, 1)).val.property.1.isCompact⟩,
      (H (K, 1)).val.property.2⟩
    exact ⟨G.isCompact, (H (K, 1)).property, G.nonempty,
      ample_mono hX (L := G) hL2 (H (K, 1)).property.isPreconnected (subset_grow h1)⟩
  · rw [cost_eq_zero hX hμ hm (hcC K) hK.2.2.2, mul_zero]

end TopologyByExample.OpenProblems.Resolved.AmpleRetract
