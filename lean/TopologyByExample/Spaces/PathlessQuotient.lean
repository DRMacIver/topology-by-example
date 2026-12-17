/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PathlessConstruction
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.PointAttachment
public import TopologyByExample.Theorems.SparseTwin058
public import TopologyByExample.Theorems.TinyBundle019
public import TopologyByExample.Theorems.TinyBundle028

/-!
# Diagonal quotient product of the pathless circle limit

Let `P` be the pathless circle limit `Pathless.continuum`, a nondegenerate compact, connected,
locally connected, separable, first-countable, totally path-disconnected Hausdorff continuum of
cardinality `𝔠`.

Collapsing the diagonal `Δ_P ⊆ P × P` to a single point `q₀` produces a compact, connected,
locally connected, separable, totally path-disconnected Hausdorff quotient `DiagQuot`. Because
`P` is non-metrizable, Šneider's theorem shows that `Δ_P` is not a `G_δ` set in `P × P`, so
`{q₀}` is not `G_δ` in `DiagQuot`; hence `DiagQuot` is neither first countable nor perfectly
normal.

Taking `Space := DiagQuot × P` yields a compact Hausdorff continuous image of the compact
first-countable space `(P × P) × P`, so `Space` is Fréchet–Urysohn (and sequentially compact),
separable, connected, locally connected, totally path-disconnected, of cardinality `𝔠`, while
failing both first countability and (by Katětov's theorem) complete normality.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal TopologicalSpace
open scoped unitInterval TopologyByExample

namespace TopologyByExample.PathlessQuotient

/-- Underlying continuum `P = Pathless.continuum`. -/
abbrev P : Type := Pathless.continuum.carrier

/-- Equivalence relation on `P × P` collapsing the diagonal `Δ_P` to a single point. -/
def diagSetoid : Setoid (P × P) where
  r x y := (x.1 = x.2 ∧ y.1 = y.2) ∨ x = y
  iseqv :=
    { refl := fun _ ↦ Or.inr rfl
      symm := by
        rintro x y (⟨hx, hy⟩ | rfl)
        · exact Or.inl ⟨hy, hx⟩
        · exact Or.inr rfl
      trans := by
        rintro x y z (⟨hx, hy⟩ | rfl) (⟨hy', hz⟩ | rfl)
        · exact Or.inl ⟨hx, hz⟩
        · exact Or.inl ⟨hx, hy⟩
        · exact Or.inl ⟨hy', hz⟩
        · exact Or.inr rfl }

/-- The diagonal quotient `(P × P) / Δ_P`. -/
abbrev DiagQuot : Type := Quotient diagSetoid

/-- Quotient projection `P × P → DiagQuot`. -/
def quotMap : P × P → DiagQuot := Quotient.mk diagSetoid

/-- The collapsed diagonal point in `DiagQuot`. -/
def diagPt : DiagQuot := quotMap (Classical.arbitrary P, Classical.arbitrary P)

private theorem quotMap_eq_diagPt_iff {x : P × P} : quotMap x = diagPt ↔ x.1 = x.2 := by
  change Quotient.mk diagSetoid x = Quotient.mk diagSetoid _ ↔ _
  rw [Quotient.eq]
  change ((x.1 = x.2 ∧ Classical.arbitrary P = Classical.arbitrary P) ∨
    x = (Classical.arbitrary P, Classical.arbitrary P)) ↔ x.1 = x.2
  constructor
  · rintro (⟨h, _⟩ | rfl)
    · exact h
    · rfl
  · intro h; exact Or.inl ⟨h, rfl⟩

private theorem quotMap_eq_iff {x y : P × P} :
    quotMap x = quotMap y ↔ (x.1 = x.2 ∧ y.1 = y.2) ∨ x = y := by
  change Quotient.mk diagSetoid x = Quotient.mk diagSetoid y ↔ _
  exact Quotient.eq

private theorem continuous_quotMap : Continuous quotMap := continuous_quot_mk

private theorem isQuotientMap_quotMap : IsQuotientMap quotMap := isQuotientMap_quot_mk

private theorem quotMap_surjective : Function.Surjective quotMap := Quotient.mk_surjective

instance : CompactSpace DiagQuot :=
  isCompact_univ_iff.mp (by
    rw [← Set.range_eq_univ.mpr quotMap_surjective, ← Set.image_univ]
    exact isCompact_univ.image continuous_quotMap)

instance : Nonempty DiagQuot := ⟨diagPt⟩

instance : SeparableSpace DiagQuot :=
  ⟨by
    obtain ⟨D, hDcnt, hDdense⟩ := (inferInstance : SeparableSpace (P × P)).exists_countable_dense
    refine ⟨quotMap '' D, hDcnt.image _, dense_iff_inter_open.mpr fun U hUo ⟨q, hqU⟩ ↦ ?_⟩
    obtain ⟨x, rfl⟩ := quotMap_surjective q
    obtain ⟨y, hyU, hyD⟩ := dense_iff_inter_open.mp hDdense (quotMap ⁻¹' U)
      (hUo.preimage continuous_quotMap) ⟨x, hqU⟩
    exact ⟨quotMap y, hyU, y, hyD, rfl⟩⟩

instance : PreconnectedSpace DiagQuot :=
  ⟨by
    rw [← Set.range_eq_univ.mpr quotMap_surjective, ← Set.image_univ]
    exact isPreconnected_univ.image _ continuous_quotMap.continuousOn⟩

private theorem isOpen_quotMap_image_of_saturated {U : Set (P × P)} (hUo : IsOpen U)
    (hsat : ∀ x y, quotMap x = quotMap y → x ∈ U → y ∈ U) : IsOpen (quotMap '' U) := by
  change IsOpen (quotMap ⁻¹' (quotMap '' U))
  have heq : quotMap ⁻¹' (quotMap '' U) = U := by
    ext x
    constructor
    · rintro ⟨y, hyU, hxy⟩; exact hsat y x hxy hyU
    · intro hxU; exact ⟨x, hxU, rfl⟩
  rw [heq]; exact hUo

private theorem saturated_of_diagonal_subset {U : Set (P × P)} (hΔ : Set.diagonal P ⊆ U) :
    ∀ x y, quotMap x = quotMap y → x ∈ U → y ∈ U := by
  intro x y hxy hxU
  rcases quotMap_eq_iff.mp hxy with ⟨_, hy⟩ | rfl
  · exact hΔ hy
  · exact hxU

private theorem saturated_of_disjoint_diagonal {U : Set (P × P)}
    (hd : Disjoint U (Set.diagonal P)) :
    ∀ x y, quotMap x = quotMap y → x ∈ U → y ∈ U := by
  intro x y hxy hxU
  rcases quotMap_eq_iff.mp hxy with ⟨hx, _⟩ | rfl
  · exact (disjoint_left.mp hd hxU hx).elim
  · exact hxU

instance : T2Space DiagQuot := by
  constructor
  intro q₁ q₂ hne
  obtain ⟨x, rfl⟩ := quotMap_surjective q₁
  obtain ⟨y, rfl⟩ := quotMap_surjective q₂
  have hnotrel : ¬((x.1 = x.2 ∧ y.1 = y.2) ∨ x = y) := fun h ↦ hne (quotMap_eq_iff.mpr h)
  by_cases hx : x.1 = x.2
  · have hy : y.1 ≠ y.2 := fun hy ↦ hnotrel (Or.inl ⟨hx, hy⟩)
    have hdisj : Disjoint (Set.diagonal P) ({y} : Set (P × P)) :=
      disjoint_singleton_right.mpr hy
    obtain ⟨U, V, hUo, hVo, hΔU, hyV, hUV⟩ :=
      normal_separation isClosed_diagonal isClosed_singleton hdisj
    have hVdisj : Disjoint V (Set.diagonal P) := hUV.symm.mono_right hΔU
    refine ⟨quotMap '' U, quotMap '' V,
      isOpen_quotMap_image_of_saturated hUo (saturated_of_diagonal_subset hΔU),
      isOpen_quotMap_image_of_saturated hVo (saturated_of_disjoint_diagonal hVdisj),
      ⟨x, hΔU hx, rfl⟩, ⟨y, hyV rfl, rfl⟩, disjoint_left.mpr ?_⟩
    rintro _ ⟨a, haU, rfl⟩ ⟨b, hbV, hab⟩
    exact disjoint_left.mp hUV (saturated_of_diagonal_subset hΔU a b hab.symm haU) hbV
  · by_cases hy : y.1 = y.2
    · have hdisj : Disjoint ({x} : Set (P × P)) (Set.diagonal P) :=
        disjoint_singleton_left.mpr hx
      obtain ⟨U, V, hUo, hVo, hxU, hΔV, hUV⟩ :=
        normal_separation isClosed_singleton isClosed_diagonal hdisj
      have hUdisj : Disjoint U (Set.diagonal P) := hUV.mono_right hΔV
      refine ⟨quotMap '' U, quotMap '' V,
        isOpen_quotMap_image_of_saturated hUo (saturated_of_disjoint_diagonal hUdisj),
        isOpen_quotMap_image_of_saturated hVo (saturated_of_diagonal_subset hΔV),
        ⟨x, hxU rfl, rfl⟩, ⟨y, hΔV hy, rfl⟩, disjoint_left.mpr ?_⟩
      rintro _ ⟨a, haU, rfl⟩ ⟨b, hbV, hab⟩
      exact disjoint_left.mp hUV haU (saturated_of_diagonal_subset hΔV b a hab hbV)
    · have hxy : x ≠ y := fun h ↦ hnotrel (Or.inr h)
      obtain ⟨U, V, hUo, hVo, hxU, hyV, hUV⟩ := t2_separation hxy
      let U' := U \ Set.diagonal P
      let V' := V \ Set.diagonal P
      have hU'o : IsOpen U' := hUo.sdiff isClosed_diagonal
      have hV'o : IsOpen V' := hVo.sdiff isClosed_diagonal
      refine ⟨quotMap '' U', quotMap '' V',
        isOpen_quotMap_image_of_saturated hU'o (saturated_of_disjoint_diagonal disjoint_sdiff_left),
        isOpen_quotMap_image_of_saturated hV'o (saturated_of_disjoint_diagonal disjoint_sdiff_left),
        ⟨x, ⟨hxU, hx⟩, rfl⟩, ⟨y, ⟨hyV, hy⟩, rfl⟩, disjoint_left.mpr ?_⟩
      rintro _ ⟨a, haU', rfl⟩ ⟨b, hbV', hab⟩
      rcases quotMap_eq_iff.mp hab with ⟨hb, _⟩ | rfl
      · exact hbV'.2 hb
      · exact disjoint_left.mp hUV haU'.1 hbV'.1

instance : LocallyConnectedSpace DiagQuot := by
  rw [locallyConnectedSpace_iff_connected_subsets]
  intro q U hU
  obtain ⟨U₀, hU₀U, hU₀o, hqU₀⟩ := mem_nhds_iff.mp hU
  by_cases hqd : q = diagPt
  · subst hqd
    have hpreo : IsOpen (quotMap ⁻¹' U₀) := hU₀o.preimage continuous_quotMap
    have hΔsub : Set.diagonal P ⊆ quotMap ⁻¹' U₀ := by
      intro x hx
      change quotMap x ∈ U₀
      rwa [quotMap_eq_diagPt_iff.mpr hx]
    have hex : ∀ x : Set.diagonal P, ∃ V : Set (P × P),
        IsOpen V ∧ x.val ∈ V ∧ IsConnected V ∧ V ⊆ quotMap ⁻¹' U₀ := fun x ↦ by
      obtain ⟨V, hVsub, hVo, hxV, hVconn⟩ :=
        locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp
          (inferInstance : LocallyConnectedSpace (P × P)) x.val (quotMap ⁻¹' U₀)
          (hpreo.mem_nhds (hΔsub x.property))
      exact ⟨V, hVo, hxV, hVconn, hVsub⟩
    choose V hVo hxV hVconn hVsub using hex
    have hΔcomp : IsCompact (Set.diagonal P) := isClosed_diagonal.isCompact
    obtain ⟨F, hFcov⟩ := hΔcomp.elim_finite_subcover V hVo
      fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx⟩, hxV ⟨x, hx⟩⟩
    let W : Set (P × P) := ⋃ x ∈ F, V x
    have hWo : IsOpen W := isOpen_biUnion fun x _ ↦ hVo x
    have hΔW : Set.diagonal P ⊆ W := hFcov
    have hqW : IsOpen (quotMap '' W) :=
      isOpen_quotMap_image_of_saturated hWo (saturated_of_diagonal_subset hΔW)
    have hmem : diagPt ∈ quotMap '' W :=
      ⟨(Classical.arbitrary P, Classical.arbitrary P), hΔW rfl, rfl⟩
    have hsub : quotMap '' W ⊆ U := by
      rintro _ ⟨a, ha, rfl⟩
      obtain ⟨x, _, hax⟩ := mem_iUnion₂.mp ha
      exact hU₀U (hVsub x hax)
    have hconn : IsPreconnected (quotMap '' W) := by
      have heq : quotMap '' W = ⋃ x : F, quotMap '' V x.val := by
        ext r
        simp only [W, mem_image, mem_iUnion, exists_prop, Subtype.exists]
        exact ⟨fun ⟨z, ⟨a, b, hF, hz⟩, hzr⟩ ↦ ⟨a, b, hF, z, hz, hzr⟩,
          fun ⟨a, b, hF, z, hz, hzr⟩ ↦ ⟨z, ⟨a, b, hF, hz⟩, hzr⟩⟩
      rw [heq]
      refine isPreconnected_iUnion ⟨diagPt, mem_iInter.mpr fun x ↦ ?_⟩ fun x ↦
        (hVconn x.val).isPreconnected.image quotMap continuous_quotMap.continuousOn
      exact ⟨x.val.val, hxV x.val, quotMap_eq_diagPt_iff.mpr x.val.property⟩
    exact ⟨quotMap '' W, hqW.mem_nhds hmem, hconn, hsub⟩
  · obtain ⟨x, rfl⟩ := quotMap_surjective q
    have hx : x.1 ≠ x.2 := fun h ↦ hqd (quotMap_eq_diagPt_iff.mpr h)
    have hopen : IsOpen (quotMap ⁻¹' U₀ \ Set.diagonal P) :=
      (hU₀o.preimage continuous_quotMap).sdiff isClosed_diagonal
    obtain ⟨V, hVsub, hVo, hxV, hVconn⟩ :=
      locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp
        (inferInstance : LocallyConnectedSpace (P × P)) x _
        (hopen.mem_nhds ⟨hqU₀, hx⟩)
    have hVdisj : Disjoint V (Set.diagonal P) :=
      disjoint_left.mpr fun a ha ↦ (hVsub ha).2
    refine ⟨quotMap '' V,
      (isOpen_quotMap_image_of_saturated hVo (saturated_of_disjoint_diagonal hVdisj)).mem_nhds
        ⟨x, hxV, rfl⟩,
      hVconn.isPreconnected.image quotMap continuous_quotMap.continuousOn, ?_⟩
    rintro _ ⟨a, ha, rfl⟩
    exact hU₀U (hVsub ha).1

private theorem isOpenEmbedding_offDiag :
    IsOpenEmbedding (fun x : ((Set.diagonal P)ᶜ : Set (P × P)) ↦ quotMap x.val) := by
  have hcomp : (fun x : ((Set.diagonal P)ᶜ : Set (P × P)) ↦ quotMap x.val) =
      quotMap ∘ Subtype.val := rfl
  refine ⟨⟨?_, ?_⟩, ?_⟩
  · rw [isInducing_iff]
    ext U
    constructor
    · intro hUo
      obtain ⟨V, hVo, rfl⟩ := isOpen_induced_iff.mp hUo
      let V' := V \ Set.diagonal P
      have hV'o : IsOpen V' := hVo.sdiff isClosed_diagonal
      refine ⟨quotMap '' V',
        isOpen_quotMap_image_of_saturated hV'o (saturated_of_disjoint_diagonal disjoint_sdiff_left),
        ?_⟩
      ext ⟨a, ha⟩
      simp only [mem_preimage, mem_image, V', Set.mem_sdiff]
      constructor
      · rintro ⟨b, ⟨hbV, hbΔ⟩, hab⟩
        rcases quotMap_eq_iff.mp hab with ⟨hb, _⟩ | rfl
        · exact (hbΔ hb).elim
        · exact hbV
      · intro haV; exact ⟨a, ⟨haV, ha⟩, rfl⟩
    · rintro ⟨W, hWo, rfl⟩
      exact hWo.preimage (continuous_quotMap.comp continuous_subtypeVal)
  · intro ⟨a, ha⟩ ⟨b, hb⟩ hab
    rcases quotMap_eq_iff.mp hab with ⟨ha', _⟩ | rfl
    · exact (ha ha').elim
    · rfl
  · have hrg : range (fun x : ((Set.diagonal P)ᶜ : Set (P × P)) ↦ quotMap x.val) = {diagPt}ᶜ := by
      ext q
      obtain ⟨x, rfl⟩ := quotMap_surjective q
      simp only [mem_range, mem_compl_iff, mem_singleton_iff, quotMap_eq_diagPt_iff, Subtype.exists]
      constructor
      · rintro ⟨y, hy, hyx⟩ hx
        rcases quotMap_eq_iff.mp hyx with ⟨hy', _⟩ | rfl
        · exact hy hy'
        · exact hy hx
      · intro hx; exact ⟨x, hx, rfl⟩
    rw [hrg]
    exact isClosed_singleton.isOpen_compl

private theorem path_const_in_offDiag {a b : I} (hab : a ≤ b) {γ : C(I, DiagQuot)}
    (hγ : ∀ t ∈ Icc a b, γ t ≠ diagPt) : γ a = γ b := by
  have hP2 : TotallyPathDisconnectedSpace (P × P) := by
    constructor
    intro x y p
    exact Prod.ext
      (TotallyPathDisconnectedSpace.eq_of_joined _ _ (p.map continuous_fst))
      (TotallyPathDisconnectedSpace.eq_of_joined _ _ (p.map continuous_snd))
  have hmem : ∀ t : I, (1 - (t : ℝ)) * (a : ℝ) + (t : ℝ) * (b : ℝ) ∈ Icc (0 : ℝ) 1 := fun t ↦ by
    have h0a := a.property.1; have ha1 := a.property.2
    have h0b := b.property.1; have hb1 := b.property.2
    have h0t := t.property.1; have ht1 := t.property.2
    exact ⟨by nlinarith, by nlinarith⟩
  let seg : C(I, I) :=
    ⟨fun t ↦ ⟨(1 - (t : ℝ)) * (a : ℝ) + (t : ℝ) * (b : ℝ), hmem t⟩,
      Continuous.subtype_mk (by fun_prop) _⟩
  have hseg_mem : ∀ t : I, seg t ∈ Icc a b := fun t ↦ by
    have h0t := t.property.1; have ht1 := t.property.2
    have hab' : (a : ℝ) ≤ (b : ℝ) := hab
    constructor
    · change (a : ℝ) ≤ (1 - (t : ℝ)) * (a : ℝ) + (t : ℝ) * (b : ℝ); nlinarith
    · change (1 - (t : ℝ)) * (a : ℝ) + (t : ℝ) * (b : ℝ) ≤ (b : ℝ); nlinarith
  have hex : ∀ t : I, ∃ x : ((Set.diagonal P)ᶜ : Set (P × P)), quotMap x.val = γ (seg t) := by
    intro t
    obtain ⟨x, hx⟩ := quotMap_surjective (γ (seg t))
    have hxΔ : x.1 ≠ x.2 := fun h ↦
      hγ (seg t) (hseg_mem t) (hx.symm.trans (quotMap_eq_diagPt_iff.mpr h))
    exact ⟨⟨x, hxΔ⟩, hx⟩
  choose lift hlift using hex
  have hliftc : Continuous lift := by
    rw [isOpenEmbedding_offDiag.isInducing.continuous_iff]
    have hcomp : (fun x : ((Set.diagonal P)ᶜ : Set (P × P)) ↦ quotMap x.val) ∘ lift = γ ∘ seg :=
      funext hlift
    rw [hcomp]
    exact γ.continuous.comp seg.continuous
  let p : Path (lift 0).val (lift 1).val :=
    ⟨⟨fun t ↦ (lift t).val, continuous_subtypeVal.comp hliftc⟩, rfl, rfl⟩
  have heq : (lift 0).val = (lift 1).val := hP2.eq_of_joined _ _ ⟨p⟩
  have h0 : seg 0 = a := Subtype.ext (by simp [seg])
  have h1 : seg 1 = b := Subtype.ext (by simp [seg])
  calc γ a = γ (seg 0) := by rw [h0]
    _ = quotMap (lift 0).val := (hlift 0).symm
    _ = quotMap (lift 1).val := by rw [heq]
    _ = γ (seg 1) := hlift 1
    _ = γ b := by rw [h1]

private theorem isOpen_connectedComponentIn_I {U : Set I} (hUo : IsOpen U) (t₀ : I) :
    IsOpen (connectedComponentIn U t₀) := by
  rw [isOpen_iff_mem_nhds]
  intro t ht
  have htU : t ∈ U := connectedComponentIn_subset U t₀ ht
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hUo t htU
  let W : Set I := {s : I | dist s t < ε}
  have hWo : IsOpen W := Metric.isOpen_ball
  have htW : t ∈ W := Metric.mem_ball_self hε
  have hWU : W ⊆ U := fun s hs ↦ hball hs
  have hWconn : IsPreconnected W := by
    have hball_eq : W = ((↑) : I → ℝ) ⁻¹' Ioo ((t : ℝ) - ε) ((t : ℝ) + ε) := by
      ext s
      simp only [W, mem_ofPred_eq, mem_preimage, mem_Ioo, Subtype.dist_eq, Real.dist_eq,
        abs_sub_lt_iff]
      constructor <;> intro h <;> constructor <;> linarith
    rw [hball_eq]
    exact isPreconnected_iff_ordConnected.mpr ⟨fun a ha b hb c hc ↦
      ⟨lt_of_lt_of_le ha.1 hc.1, lt_of_le_of_lt hc.2 hb.2⟩⟩
  have hWsub : W ⊆ connectedComponentIn U t₀ := by
    have h1 := hWconn.subset_connectedComponentIn htW hWU
    rwa [← connectedComponentIn_eq ht] at h1
  exact Filter.mem_of_superset (hWo.mem_nhds htW) hWsub

instance : TotallyPathDisconnectedSpace DiagQuot := by
  constructor
  intro x y ⟨γ⟩
  let F : Set I := γ ⁻¹' {diagPt}
  let U : Set I := Fᶜ
  have hUo : IsOpen U := (isClosed_singleton.preimage γ.continuous).isOpen_compl
  by_cases hF : F = ∅
  · have hU : ∀ t ∈ Icc (0 : I) 1, γ t ≠ diagPt := fun t _ ht ↦
      Set.eq_empty_iff_forall_notMem.mp hF t ht
    simpa [γ.source, γ.target] using path_const_in_offDiag zero_le_one (γ := γ.toContinuousMap) hU
  · by_cases hU : U = ∅
    · have h0 : γ 0 = diagPt := by
        by_contra hn; exact Set.eq_empty_iff_forall_notMem.mp hU 0 hn
      have h1 : γ 1 = diagPt := by
        by_contra hn; exact Set.eq_empty_iff_forall_notMem.mp hU 1 hn
      exact γ.source.symm.trans (h0.trans (h1.symm.trans γ.target))
    · exfalso
      obtain ⟨t₀, ht₀U⟩ := Set.ne_empty_iff_nonempty.mp hU
      let J : Set I := connectedComponentIn U t₀
      have hJne : J.Nonempty := ⟨t₀, mem_connectedComponentIn ht₀U⟩
      have hJo : IsOpen J := isOpen_connectedComponentIn_I hUo t₀
      have hJconn : IsPreconnected J := isPreconnected_connectedComponentIn
      have hJconst : ∀ t ∈ J, γ t = γ t₀ := by
        intro t htJ
        rcases le_total t t₀ with hle | hle
        · refine path_const_in_offDiag hle (γ := γ.toContinuousMap) fun s hs hsd ↦ ?_
          have hsJ : s ∈ J := hJconn.ordConnected.out htJ (mem_connectedComponentIn ht₀U) hs
          exact (connectedComponentIn_subset U t₀ hsJ) hsd
        · refine (path_const_in_offDiag hle (γ := γ.toContinuousMap) fun s hs hsd ↦ ?_).symm
          have hsJ : s ∈ J := hJconn.ordConnected.out (mem_connectedComponentIn ht₀U) htJ hs
          exact (connectedComponentIn_subset U t₀ hsJ) hsd
      have hJnotclosed : ¬IsClosed J := by
        intro hJcl
        have hclopen : IsClopen J := ⟨hJcl, hJo⟩
        have huniv : J = Set.univ := hclopen.eq_univ hJne
        obtain ⟨s, hsF⟩ := Set.ne_empty_iff_nonempty.mp hF
        have hsJ : s ∈ J := by rw [huniv]; exact mem_univ s
        exact (connectedComponentIn_subset U t₀ hsJ) hsF
      have hex_bd : ∃ s ∈ closure J, s ∉ J := by
        by_contra hall
        push Not at hall
        exact hJnotclosed (closure_subset_iff_isClosed.mp hall)
      obtain ⟨s, hscl, hsnJ⟩ := hex_bd
      have hsF : s ∈ F := by
        by_contra hsU
        have hopenS : IsOpen (connectedComponentIn U s) := isOpen_connectedComponentIn_I hUo s
        obtain ⟨t, htS, htJ⟩ := (mem_closure_iff.mp hscl) _ hopenS (mem_connectedComponentIn hsU)
        have h1 : connectedComponentIn U t₀ = connectedComponentIn U t :=
          connectedComponentIn_eq htJ
        have h2 : connectedComponentIn U s = connectedComponentIn U t :=
          connectedComponentIn_eq htS
        have hEq : J = connectedComponentIn U s := h1.trans h2.symm
        exact hsnJ (by rw [hEq]; exact mem_connectedComponentIn hsU)
      have hgs : γ s = diagPt := hsF
      have hconst_cl : γ s ∈ closure ({γ t₀} : Set DiagQuot) := by
        have himg : γ '' J ⊆ {γ t₀} := by
          rintro _ ⟨t, htJ, rfl⟩; exact hJconst t htJ
        exact closure_mono himg (image_closure_subset_closure_image γ.continuous ⟨s, hscl, rfl⟩)
      rw [isClosed_singleton.closure_eq, mem_singleton_iff, hgs] at hconst_cl
      exact ht₀U hconst_cl.symm

private theorem not_isGδ_diagPt : ¬IsGδ ({diagPt} : Set DiagQuot) := by
  intro hg
  have hpre : quotMap ⁻¹' {diagPt} = Set.diagonal P := by
    ext x; exact quotMap_eq_diagPt_iff (x := x)
  have hΔ : IsGδ (Set.diagonal P) := hpre ▸ hg.preimage continuous_quotMap
  exact Pathless.not_metrizable Pathless.continuum inferInstance
    (CompactHausdorff.compact_t2_gDelta_diagonal_metrizable hΔ)

private theorem not_perfectlyNormal_diagQuot : ¬PerfectlyNormalSpace DiagQuot :=
  fun h ↦ not_isGδ_diagPt (h.closed_gdelta isClosed_singleton)

private theorem not_firstCountable_diagQuot : ¬FirstCountableTopology DiagQuot := by
  intro hfc
  obtain ⟨u, hu⟩ := (nhds diagPt).exists_antitone_basis
  have heq : ({diagPt} : Set DiagQuot) = ⋂ n, interior (u n) := by
    ext q
    simp only [mem_singleton_iff, mem_iInter]
    constructor
    · rintro rfl n
      exact mem_interior_iff_mem_nhds.mpr (hu.mem n)
    · intro hq
      by_contra hne
      obtain ⟨n, hn⟩ := hu.mem_iff.mp (isClosed_singleton.isOpen_compl.mem_nhds (Ne.symm hne))
      exact hn (interior_subset (hq n)) rfl
  have hg : IsGδ ({diagPt} : Set DiagQuot) := by
    rw [heq]; exact .iInter_of_isOpen fun _ ↦ isOpen_interior
  exact not_isGδ_diagPt hg

/-- Product of the diagonal quotient `(P × P) / Δ_P` with `P`. -/
abbrev Space : Type := DiagQuot × P

instance : CompactSpace Space := inferInstance
instance : T2Space Space := inferInstance
instance : SeparableSpace Space := inferInstance
instance : PreconnectedSpace Space := inferInstance
instance : LocallyConnectedSpace Space := inferInstance

theorem totallyPathDisconnected : TotallyPathDisconnectedSpace Space := by
  constructor
  intro x y p
  exact Prod.ext
    (TotallyPathDisconnectedSpace.eq_of_joined _ _ (p.map continuous_fst))
    (TotallyPathDisconnectedSpace.eq_of_joined _ _ (p.map continuous_snd))

theorem frechetUrysohn : FrechetUrysohnSpace Space := by
  constructor
  intro S y hy
  let f : (P × P) × P → Space := Prod.map quotMap id
  have hfc : Continuous f := continuous_quotMap.prodMap continuous_id
  have hfsurj : Function.Surjective f := quotMap_surjective.prodMap Function.surjective_id
  have hcl : f '' closure (f ⁻¹' S) = closure S := by
    rw [← hfc.isClosedMap.closure_image_eq_of_continuous hfc, image_preimage_eq _ hfsurj]
  have hyimg : y ∈ f '' closure (f ⁻¹' S) := hcl.symm ▸ hy
  obtain ⟨a, ha, rfl⟩ := hyimg
  obtain ⟨u, huS, hut⟩ := mem_closure_iff_seq_limit.mp ha
  exact ⟨fun n ↦ f (u n), fun n ↦ huS n, (hfc.continuousAt.tendsto).comp hut⟩

theorem not_firstCountable : ¬FirstCountableTopology Space := by
  intro hfc
  let emb : DiagQuot → Space := fun q ↦ (q, Classical.arbitrary P)
  have hemb : IsEmbedding emb :=
    ((continuous_id.prodMk continuous_const).isClosedEmbedding
      (fun _ _ h ↦ congrArg Prod.fst h)).isEmbedding
  have : FirstCountableTopology DiagQuot := hemb.isInducing.firstCountableTopology
  exact not_firstCountable_diagQuot this

theorem not_completelyNormal : ¬CompletelyNormalSpace Space := by
  intro hcn
  have : CompletelyNormalSpace (P × DiagQuot) :=
    (Homeomorph.prodComm DiagQuot P).symm.isEmbedding.isInducing.completelyNormalSpace
  exact not_completelyNormalSpace_prod_of_firstCountable_left (X := P) (Y := DiagQuot)
    not_perfectlyNormal_diagQuot (fun hd ↦ by
      obtain ⟨a, b, hab⟩ := exists_pair_ne P
      have he := (show IsClopen ({b} : Set P) from
        ⟨isClosed_singleton, isOpen_discrete _⟩).eq_univ (singleton_nonempty b)
      exact hab (show a ∈ ({b} : Set P) from he.symm ▸ mem_univ a)) this

theorem card : #Space = 𝔠 := by
  apply le_antisymm
  · let f : Pathless.Cube → Space := fun p ↦ (quotMap (p.1, p.2.1), p.2.2)
    have hfsurj : Function.Surjective f := fun ⟨q, z⟩ ↦ by
      obtain ⟨⟨x, y⟩, rfl⟩ := quotMap_surjective q
      exact ⟨(x, y, z), rfl⟩
    rw [← Pathless.cube_card]
    exact mk_le_of_surjective hfsurj
  · have hP : #P = 𝔠 := Pathless.Stage.card Pathless.continuum
    rw [← hP]
    exact mk_le_of_injective (f := fun p : P ↦ (diagPt, p)) fun _ _ h ↦ congrArg Prod.snd h

end TopologyByExample.PathlessQuotient
