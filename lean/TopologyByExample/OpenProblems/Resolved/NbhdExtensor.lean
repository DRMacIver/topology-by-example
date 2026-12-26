/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.JoinCoord
import Mathlib.Topology.TietzeExtension
import Mathlib.Analysis.Complex.Tietze
import Mathlib.Topology.MetricSpace.Thickening
import Mathlib.Topology.ContinuousMap.SecondCountableSpace
import Mathlib.Topology.MetricSpace.PiNat
import Mathlib.Tactic

/-!
# Neighbourhood extensors

A compact metrizable space is a neighbourhood extensor if each map into it from a closed subset of a
metrizable space extends to a neighbourhood. We show that the join of two neighbourhood extensors is
one, that a partial map which is close to the restriction of a total map extends to a total map, and
that the partial maps on closed subsets of a compact metrizable space are approximated by countably
many of them.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.NbhdExtensor

open QagtPartQ1 JoinCoord

/-- Maps from closed subsets of metrizable spaces extend to neighbourhoods. -/
def NbhdExt (K : Type) [TopologicalSpace K] : Prop :=
  ∀ (Z : Type) [TopologicalSpace Z] [MetrizableSpace Z] (A : Set Z) (f : Z → K), IsClosed A →
    ContinuousOn f A → ∃ (U : Set Z) (g : Z → K), IsOpen U ∧ A ⊆ U ∧ ContinuousOn g U ∧ EqOn g f A

theorem nbhdExt_of_isANRCompact {K : Type} [TopologicalSpace K] (h : IsANRCompact K) :
    NbhdExt K := by
  classical
  intro Z _ _ A f hA hf
  obtain ⟨⟨k₀⟩, -, -, h⟩ := h
  obtain ⟨U, hU, hAU, g, hg, hgf⟩ := h Z inferInstance A hA (A.domRestrict f) hf.domRestrict
  refine ⟨U, fun z ↦ if hz : z ∈ U then g ⟨z, hz⟩ else k₀, hU, hAU, ?_, fun a ha ↦ ?_⟩
  · rw [continuousOn_iff_continuous_domRestrict]
    refine hg.congr fun z ↦ ?_
    change _ = dite _ _ _
    rw [dite_eq_left z.property]
  · change dite _ _ _ = _
    rw [dite_eq_left (hAU ha)]
    exact hgf a ha _

/-- Extension of functions to the unit interval from closed sets. -/
theorem exists_interval_extension {Z : Type} [TopologicalSpace Z] [NormalSpace Z] {A : Set Z}
    (hA : IsClosed A) {t : Z → unitInterval} (ht : ContinuousOn t A) :
    ∃ T : Z → unitInterval, Continuous T ∧ EqOn T t A := by
  obtain ⟨T, hT⟩ := ContinuousMap.exists_restrict_eq hA ⟨A.domRestrict t, ht.domRestrict⟩
  exact ⟨T, T.continuous, fun a ha ↦ congrArg (fun F ↦ F ⟨a, ha⟩) hT⟩

/-- The extension property for sets which are closed in an open set. -/
theorem NbhdExt.exists_of_isOpen {K : Type} [TopologicalSpace K] [Nonempty K] (h : NbhdExt K)
    {Z : Type} [TopologicalSpace Z] [MetrizableSpace Z] {A O : Set Z} {f : Z → K} (hA : IsClosed A)
    (hO : IsOpen O) (hf : ContinuousOn f (A ∩ O)) :
    ∃ (U : Set Z) (g : Z → K), IsOpen U ∧ U ⊆ O ∧ A ∩ O ⊆ U ∧ ContinuousOn g U ∧
      EqOn g f (A ∩ O) := by
  classical
  obtain ⟨U, g, hU, hAU, hg, hgf⟩ := h O (Subtype.val ⁻¹' A) (fun z ↦ f z)
    (hA.preimage continuous_subtypeVal)
    (hf.comp continuous_subtypeVal.continuousOn fun z hz ↦ ⟨hz, z.property⟩)
  refine ⟨Subtype.val '' U, fun z ↦ if hz : z ∈ O then g ⟨z, hz⟩ else Classical.arbitrary K,
    hO.isOpenMap_subtypeVal U hU, Subtype.coe_image_subset _ _,
    fun z hz ↦ ⟨⟨z, hz.2⟩, hAU hz.1, rfl⟩, ?_, fun z hz ↦ ?_⟩
  · rintro _ ⟨z, hz, rfl⟩
    refine ContinuousAt.continuousWithinAt ?_
    refine (hO.isOpenEmbedding_subtypeVal.continuousAt_iff).1 ?_
    refine (hg.continuousAt (hU.mem_nhds hz)).congr (Filter.Eventually.of_forall fun w ↦ ?_)
    change _ = dite _ _ _
    rw [dite_eq_left w.property]
  · change dite _ _ _ = _
    rw [dite_eq_left hz.2]
    exact hgf (x := ⟨z, hz.2⟩) hz.1

/-- The join of two compact neighbourhood extensors is a neighbourhood extensor. -/
theorem nbhdExt_join {K L : Type} [TopologicalSpace K] [TopologicalSpace L] [CompactSpace K]
    [CompactSpace L] [Nonempty K] [Nonempty L] (hK : NbhdExt K) (hL : NbhdExt L) :
    NbhdExt (TopJoin K L) := by
  classical
  intro Z _ _ A f hA hf
  have k₀ := Classical.arbitrary K
  have l₀ := Classical.arbitrary L
  have hpf : ContinuousOn (fun z ↦ par (f z)) A := continuous_par.comp_continuousOn hf
  obtain ⟨T, hT, hTA⟩ := exists_interval_extension hA hpf
  have h1 : IsOpen {z | T z ≠ 1} := isOpen_ne.preimage hT
  have h0 : IsOpen {z | T z ≠ 0} := isOpen_ne.preimage hT
  obtain ⟨U₁, k, hU₁, -, hAU₁, hk, hkf⟩ := hK.exists_of_isOpen (f := fun z ↦ left k₀ (f z)) hA h1
    ((continuousOn_left k₀).comp (hf.mono inter_subset_left) fun z hz ↦ by
      change par (f z) ≠ 1
      exact (hTA hz.1).symm.trans_ne hz.2)
  obtain ⟨U₂, l, hU₂, -, hAU₂, hl, hlf⟩ := hL.exists_of_isOpen (f := fun z ↦ right l₀ (f z)) hA h0
    ((continuousOn_right l₀).comp (hf.mono inter_subset_left) fun z hz ↦ by
      change par (f z) ≠ 0
      exact (hTA hz.1).symm.trans_ne hz.2)
  let p : unitInterval := ⟨1 / 3, by constructor <;> norm_num⟩
  let q : unitInterval := ⟨2 / 3, by constructor <;> norm_num⟩
  have hpq : p < q := Subtype.mk_lt_mk.2 (by norm_num)
  have hp0 : 0 < p := Subtype.mk_lt_mk.2 (by norm_num)
  have hq1 : q < 1 := Subtype.mk_lt_mk.2 (by norm_num)
  let C₀ : Set Z := {z | T z ≤ p} ∩ U₂ᶜ
  let C₁ : Set Z := {z | q ≤ T z} ∩ U₁ᶜ
  have hC₀ : IsClosed C₀ := (isClosed_le hT continuous_const).inter hU₂.isClosed_compl
  have hC₁ : IsClosed C₁ := (isClosed_le continuous_const hT).inter hU₁.isClosed_compl
  have hAC₀ : ∀ z ∈ A, z ∉ U₂ → T z = 0 := fun z hz hz2 ↦
    by_contra fun h ↦ hz2 (hAU₂ ⟨hz, h⟩)
  have hAC₁ : ∀ z ∈ A, z ∉ U₁ → T z = 1 := fun z hz hz2 ↦
    by_contra fun h ↦ hz2 (hAU₁ ⟨hz, h⟩)
  let F : Z → unitInterval := fun z ↦ if z ∈ A then T z else if z ∈ C₀ then 0 else 1
  have hF₀ : EqOn F (fun _ ↦ 0) C₀ := fun z hz ↦ by
    by_cases hzA : z ∈ A
    · simp only [F, hzA, ite_true]
      exact hAC₀ z hzA hz.2
    · simp only [F, hzA, hz, ite_true, ite_false]
  have hF₁ : EqOn F (fun _ ↦ 1) C₁ := fun z hz ↦ by
    by_cases hzA : z ∈ A
    · simp only [F, hzA, ite_true]
      exact hAC₁ z hzA hz.2
    · have : z ∉ C₀ := fun h ↦ absurd (hz.1.trans h.1) (not_le.2 hpq)
      simp only [F, hzA, this, ite_false]
  have hFA : EqOn F T A := fun z hz ↦ by simp only [F, hz, ite_true]
  have hF : ContinuousOn F (A ∪ (C₀ ∪ C₁)) :=
    (hT.continuousOn.congr hFA).union_of_isClosed
      ((continuousOn_const.congr hF₀).union_of_isClosed (continuousOn_const.congr hF₁) hC₀ hC₁)
      hA (hC₀.union hC₁)
  obtain ⟨S, hS, hSF⟩ := exists_interval_extension (hA.union (hC₀.union hC₁)) hF
  let W : Set Z := (U₂ᶜ ∩ {z | p ≤ T z})ᶜ ∩ (U₁ᶜ ∩ {z | T z ≤ q})ᶜ
  have hW : IsOpen W :=
    (hU₂.isClosed_compl.inter (isClosed_le continuous_const hT)).isOpen_compl.inter
      (hU₁.isClosed_compl.inter (isClosed_le hT continuous_const)).isOpen_compl
  have hW₂ : ∀ z ∈ W, S z ≠ 0 → z ∈ U₂ := fun z hz h ↦ by
    by_contra hz2
    have hzp : T z < p := not_le.1 fun h ↦ hz.1 ⟨hz2, h⟩
    have hzC : z ∈ C₀ := ⟨hzp.le, hz2⟩
    exact h ((hSF (Or.inr (Or.inl hzC))).trans (hF₀ hzC))
  have hW₁ : ∀ z ∈ W, S z ≠ 1 → z ∈ U₁ := fun z hz h ↦ by
    by_contra hz2
    have hzp : q < T z := not_le.1 fun h ↦ hz.2 ⟨hz2, h⟩
    have hzC : z ∈ C₁ := ⟨hzp.le, hz2⟩
    exact h ((hSF (Or.inr (Or.inr hzC))).trans (hF₁ hzC))
  refine ⟨W, fun z ↦ mk (k z) (l z) (S z), hW, fun z hz ↦ ⟨fun h ↦ ?_, fun h ↦ ?_⟩, ?_,
    fun z hz ↦ ?_⟩
  · have h' : p ≤ T z := h.2
    rw [hAC₀ z hz h.1] at h'
    exact absurd h' (not_le.2 hp0)
  · have h' : T z ≤ q := h.2
    rw [hAC₁ z hz h.1] at h'
    exact absurd h' (not_le.2 hq1)
  · exact continuousOn_mk hS.continuousOn
      (fun z hz h ↦ (hk.continuousAt (hU₁.mem_nhds (hW₁ z hz h))).continuousWithinAt)
      (fun z hz h ↦ (hl.continuousAt (hU₂.mem_nhds (hW₂ z hz h))).continuousWithinAt)
  · have hSz : S z = par (f z) := ((hSF (Or.inl hz)).trans (hFA hz)).trans (hTA hz)
    change mk (k z) (l z) (S z) = f z
    conv_rhs => rw [← mk_left_right k₀ l₀ (f z)]
    rw [hSz]
    have hTz : T z = par (f z) := hTA hz
    by_cases hz0 : par (f z) = 0
    · have : k z = left k₀ (f z) := hkf ⟨hz, by
        change T z ≠ 1
        rw [hTz, hz0]
        exact zero_ne_one⟩
      rw [this, hz0]
      exact mk_zero _ _ _
    by_cases hz1 : par (f z) = 1
    · have : l z = right l₀ (f z) := hlf ⟨hz, by
        change T z ≠ 0
        rw [hTz, hz1]
        exact one_ne_zero⟩
      rw [this, hz1]
      exact mk_one _ _ _
    rw [show k z = left k₀ (f z) from hkf ⟨hz, by change T z ≠ 1; rwa [hTz]⟩,
      show l z = right l₀ (f z) from hlf ⟨hz, by change T z ≠ 0; rwa [hTz]⟩]

/-- Close maps to a compact neighbourhood extensor are joined by a homotopy. -/
theorem exists_homotopy {K : Type} [MetricSpace K] [CompactSpace K] (hK : NbhdExt K) :
    ∃ (δ : ℝ) (U : Set (K × K × unitInterval)) (h : K × K × unitInterval → K), 0 < δ ∧
      ContinuousOn h U ∧ (∀ a b t, dist a b < δ → (a, b, t) ∈ U) ∧ (∀ a b, h (a, b, 0) = a) ∧
      ∀ a b, h (a, b, 1) = b := by
  classical
  let A₀ : Set (K × K × unitInterval) := {p | p.2.2 = 0}
  let A₁ : Set (K × K × unitInterval) := {p | p.2.2 = 1}
  let A₂ : Set (K × K × unitInterval) := {p | p.1 = p.2.1}
  have hA₀ : IsClosed A₀ := isClosed_eq (by fun_prop) continuous_const
  have hA₁ : IsClosed A₁ := isClosed_eq (by fun_prop) continuous_const
  have hA₂ : IsClosed A₂ := isClosed_eq (by fun_prop) (by fun_prop)
  let f : K × K × unitInterval → K := fun p ↦ if p.2.2 = 0 then p.1 else p.2.1
  have hf₀ : EqOn f Prod.fst A₀ := fun p hp ↦ ite_eq_left hp
  have hf₁ : EqOn f (fun p ↦ p.2.1) A₁ := fun p hp ↦ ite_eq_right fun h ↦
    zero_ne_one (h.symm.trans hp)
  have hf₂ : EqOn f Prod.fst A₂ := fun p hp ↦ by
    by_cases h : p.2.2 = 0
    · exact ite_eq_left h
    · exact (ite_eq_right h).trans (Eq.symm hp)
  have hf : ContinuousOn f (A₀ ∪ (A₁ ∪ A₂)) :=
    (continuous_fst.continuousOn.congr hf₀).union_of_isClosed
      (((continuous_fst.comp continuous_snd).continuousOn.congr hf₁).union_of_isClosed
        (continuous_fst.continuousOn.congr hf₂) hA₁ hA₂) hA₀ (hA₁.union hA₂)
  obtain ⟨U, h, hU, hAU, hh, hhf⟩ := hK _ _ f (hA₀.union (hA₁.union hA₂)) hf
  let N : Set (K × K) := ((fun p : K × K × unitInterval ↦ (p.1, p.2.1)) '' Uᶜ)ᶜ
  have hN : IsOpen N :=
    (hU.isClosed_compl.isCompact.image (by fun_prop)).isClosed.isOpen_compl
  have hdN : N ∈ uniformity K := by
    rw [← nhdsSet_diagonal_eq_uniformity]
    refine hN.mem_nhdsSet.2 ?_
    rintro ⟨a, b⟩ hab ⟨⟨a', b', t⟩, hp, hp'⟩
    simp only [Prod.mk.injEq] at hp'
    obtain ⟨rfl, rfl⟩ := hp'
    exact hp (hAU (Or.inr (Or.inr hab)))
  obtain ⟨δ, hδ, hδN⟩ := Metric.mem_uniformity_dist.1 hdN
  refine ⟨δ, U, h, hδ, hh, fun a b t hab ↦ ?_, fun a b ↦ ?_, fun a b ↦ ?_⟩
  · by_contra hc
    exact hδN hab ⟨(a, b, t), hc, rfl⟩
  · exact (hhf (Or.inl rfl)).trans (hf₀ rfl)
  · exact (hhf (Or.inr (Or.inl rfl))).trans (hf₁ rfl)

/-- A partial map which is close to a total map extends to a total map. -/
theorem exists_extension_of_close {K : Type} [MetricSpace K] [CompactSpace K] (hK : NbhdExt K) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ (Y : Type) [TopologicalSpace Y] [MetrizableSpace Y] (C : Set Y)
      (φ ψ : Y → K), IsClosed C → ContinuousOn φ C → Continuous ψ →
      (∀ y ∈ C, dist (φ y) (ψ y) < δ) → ∃ g : Y → K, Continuous g ∧ EqOn g φ C := by
  classical
  obtain ⟨δ, U, h, hδ, hh, hU, h0, h1⟩ := exists_homotopy hK
  refine ⟨δ, hδ, fun Y _ _ C φ ψ hC hφ hψ hd ↦ ?_⟩
  let A₀ : Set (Y × unitInterval) := Prod.fst ⁻¹' C
  let A₁ : Set (Y × unitInterval) := {p | p.2 = 1}
  have hA₀ : IsClosed A₀ := hC.preimage continuous_fst
  have hA₁ : IsClosed A₁ := isClosed_eq continuous_snd continuous_const
  let f : Y × unitInterval → K := fun p ↦ if p.1 ∈ C then h (φ p.1, ψ p.1, p.2) else ψ p.1
  have hf₀ : EqOn f (fun p ↦ h (φ p.1, ψ p.1, p.2)) A₀ := fun p hp ↦ ite_eq_left hp
  have hf₁ : EqOn f (fun p ↦ ψ p.1) A₁ := fun p hp ↦ by
    by_cases hpC : p.1 ∈ C
    · refine (ite_eq_left hpC).trans ?_
      rw [show p.2 = 1 from hp]
      exact h1 _ _
    · exact ite_eq_right hpC
  have hc₀ : ContinuousOn (fun p : Y × unitInterval ↦ h (φ p.1, ψ p.1, p.2)) A₀ := by
    refine hh.comp (t := U) ?_ fun p hp ↦ hU _ _ _ (hd _ hp)
    exact (hφ.comp continuous_fst.continuousOn fun p hp ↦ hp).prodMk
      ((hψ.comp continuous_fst).continuousOn.prodMk continuous_snd.continuousOn)
  have hf : ContinuousOn f (A₀ ∪ A₁) := (hc₀.congr hf₀).union_of_isClosed
    ((hψ.comp continuous_fst).continuousOn.congr hf₁) hA₀ hA₁
  obtain ⟨W, G, hW, hAW, hG, hGf⟩ := hK _ _ f (hA₀.union hA₁) hf
  have hN : IsClosed (Prod.fst '' Wᶜ) := isClosedMap_fst_of_compactSpace _ hW.isClosed_compl
  have hdis : Disjoint (Prod.fst '' Wᶜ) C := Set.disjoint_left.2 fun y ⟨p, hp, hpy⟩ hy ↦
    hp (hAW (Or.inl (by change p.1 ∈ C; rwa [hpy])))
  let v : Y → unitInterval := fun y ↦ if y ∈ C then 0 else 1
  have hv₀ : EqOn v (fun _ ↦ 0) C := fun y hy ↦ ite_eq_left hy
  have hv₁ : EqOn v (fun _ ↦ 1) (Prod.fst '' Wᶜ) := fun y hy ↦
    ite_eq_right (Set.disjoint_left.1 hdis hy)
  obtain ⟨u, hu, huv⟩ := exists_interval_extension (hC.union hN) (t := v)
    ((continuousOn_const.congr hv₀).union_of_isClosed (continuousOn_const.congr hv₁) hC hN)
  have huW : ∀ y, (y, u y) ∈ W := fun y ↦ by
    by_contra hy
    have hy' : y ∈ Prod.fst '' Wᶜ := ⟨_, hy, rfl⟩
    exact hy (hAW (Or.inr ((huv (Or.inr hy')).trans (hv₁ hy'))))
  refine ⟨fun y ↦ G (y, u y), hG.comp_continuous (by fun_prop) huW, fun y hy ↦ ?_⟩
  change G (y, u y) = φ y
  rw [(huv (Or.inl hy)).trans (hv₀ hy), hGf (Or.inl hy), hf₀ hy]
  exact h0 _ _

/-- Countably many partial maps approximate all partial maps on closed sets. -/
theorem exists_countable_family {K : Type} [MetricSpace K] [CompactSpace K] [Nonempty K]
    (hK : NbhdExt K) (X : Type) [TopologicalSpace X] [CompactSpace X] [MetrizableSpace X] :
    ∃ (D V : ℕ → Set X) (ψ : ℕ → X → K), (∀ n, IsClosed (D n)) ∧ (∀ n, IsOpen (V n)) ∧
      (∀ n, D n ⊆ V n) ∧ (∀ n, ContinuousOn (ψ n) (V n)) ∧
      ∀ (C : Set X) (φ : X → K), IsClosed C → ContinuousOn φ C → ∀ ε : ℝ, 0 < ε →
        ∃ n, C ⊆ D n ∧ ∀ x ∈ C, dist (φ x) (ψ n x) < ε := by
  classical
  let Q := ℕ → unitInterval
  let _ : MetricSpace Q := metrizableSpaceMetric Q
  let _ : MetricSpace X := metrizableSpaceMetric X
  obtain ⟨a, ha⟩ : ∃ a : K → Q, IsEmbedding a :=
    Metric.PiNatEmbed.exists_embedding_to_hilbert_cube (X := K)
  have hra : IsClosed (range a) := (isCompact_range ha.continuous).isClosed
  obtain ⟨b, hb⟩ : ∃ b : Q → K, ∀ k, b (a k) = k :=
    ⟨Function.invFun a, Function.leftInverse_invFun ha.injective⟩
  have hbc : ContinuousOn b (range a) := by
    rw [continuousOn_iff_continuous_domRestrict]
    refine ha.toHomeomorph.symm.continuous.congr fun z ↦ ?_
    obtain ⟨k, hk⟩ := ha.toHomeomorph.surjective z
    subst hk
    rw [Homeomorph.symm_apply_apply]
    exact (hb k).symm
  obtain ⟨U, ρ, hU, hAU, hρ, hρb⟩ := hK Q (range a) b hra hbc
  obtain ⟨O, hO, hAO, hOU⟩ := normal_exists_closure_subset hra hU hAU
  let g : ℕ → C(X, Q) := denseSeq C(X, Q)
  refine ⟨fun n ↦ g n ⁻¹' closure O, fun n ↦ g n ⁻¹' U, fun n x ↦ ρ (g n x),
    fun n ↦ isClosed_closure.preimage (g n).continuous, fun n ↦ hU.preimage (g n).continuous,
    fun n ↦ preimage_mono hOU, fun n ↦ hρ.comp (g n).continuous.continuousOn fun _ h ↦ h,
    fun C φ hC hφ ε hε ↦ ?_⟩
  let N : Set (K × Q) := {p | p.2 ∈ O ∧ dist p.1 (ρ p.2) < ε}
  have hN : IsOpen N := by
    have h₁ : IsOpen {p : K × Q | p.2 ∈ O} := hO.preimage continuous_snd
    have h₂ : ContinuousOn (fun p : K × Q ↦ dist p.1 (ρ p.2)) {p : K × Q | p.2 ∈ O} :=
      continuous_dist.comp_continuousOn (continuous_fst.continuousOn.prodMk
        (hρ.comp continuous_snd.continuousOn fun p hp ↦ hOU (subset_closure hp)))
    exact h₂.isOpen_inter_preimage h₁ isOpen_Iio
  have hgr : range (fun k ↦ (k, a k)) ⊆ N := by
    rintro _ ⟨k, rfl⟩
    refine ⟨hAO (mem_range_self k), ?_⟩
    change dist k (ρ (a k)) < ε
    rw [hρb (mem_range_self k), hb, dist_self]
    exact hε
  obtain ⟨δ, hδ, hδN⟩ := (isCompact_range (f := fun k ↦ (k, a k))
    (continuous_id.prodMk ha.continuous)).exists_thickening_subset_open hN hgr
  obtain ⟨Φ, hΦ⟩ := ContinuousMap.exists_restrict_eq (Y := Q) hC
    ⟨C.domRestrict fun x ↦ a (φ x), (ha.continuous.comp_continuousOn hφ).domRestrict⟩
  have hΦ' : ∀ x ∈ C, Φ x = a (φ x) := fun x hx ↦ congrArg (fun F ↦ F ⟨x, hx⟩) hΦ
  obtain ⟨-, hn, ⟨n, rfl⟩⟩ := Metric.dense_iff.1 (denseRange_denseSeq C(X, Q)) Φ δ hδ
  have key : ∀ x ∈ C, (φ x, g n x) ∈ N := fun x hx ↦ by
    refine hδN (Metric.mem_thickening_iff.2 ⟨_, mem_range_self (φ x), ?_⟩)
    rw [Prod.dist_eq, dist_self, max_eq_right dist_nonneg, ← hΦ' x hx]
    exact (ContinuousMap.dist_apply_le_dist x).trans_lt hn
  exact ⟨n, fun x hx ↦ subset_closure (key x hx).1, fun x hx ↦ (key x hx).2⟩

/-- Countably many partial maps suffice to test whether a closed subset has the extension
property. -/
theorem exists_test_family {K : Type} [TopologicalSpace K] [MetrizableSpace K] [CompactSpace K]
    [Nonempty K] (hK : NbhdExt K) (X : Type) [TopologicalSpace X] [CompactSpace X]
    [MetrizableSpace X] :
    ∃ (D V : ℕ → Set X) (ψ : ℕ → X → K), (∀ n, IsClosed (D n)) ∧ (∀ n, IsOpen (V n)) ∧
      (∀ n, D n ⊆ V n) ∧ (∀ n, ContinuousOn (ψ n) (V n)) ∧
      ∀ S : Set X, IsClosed S →
        (∀ n, ∃ ψ' : X → K, ContinuousOn ψ' S ∧ EqOn ψ' (ψ n) (D n ∩ S)) → IsAbsExtensor S K := by
  classical
  let _ : MetricSpace K := metrizableSpaceMetric K
  obtain ⟨D, V, ψ, hD, hV, hDV, hψ, hfam⟩ := exists_countable_family hK X
  obtain ⟨δ, hδ, hclose⟩ := exists_extension_of_close hK
  refine ⟨D, V, ψ, hD, hV, hDV, hψ, fun S hS hext F hF f hf ↦ ?_⟩
  have k₀ := Classical.arbitrary K
  let F' : Set X := Subtype.val '' F
  have hF' : IsClosed F' := hS.isClosedEmbedding_subtypeVal.isClosedMap F hF
  have hF'S : ∀ x ∈ F', x ∈ S := by
    rintro _ ⟨x, -, rfl⟩
    exact x.property
  have hmemF : ∀ x (hx : x ∈ F'), (⟨x, hF'S x hx⟩ : S) ∈ F := by
    rintro _ ⟨x, hx, rfl⟩
    exact hx
  let f' : X → K := fun x ↦ if hx : x ∈ F' then f ⟨⟨x, hF'S x hx⟩, hmemF x hx⟩ else k₀
  have hf'e : ∀ x (hx : x ∈ F'), f' x = f ⟨⟨x, hF'S x hx⟩, hmemF x hx⟩ := fun x hx ↦
    dite_eq_left hx
  have hf' : ContinuousOn f' F' := by
    rw [continuousOn_iff_continuous_domRestrict]
    have : F'.domRestrict f' = fun x : F' ↦
        f ⟨⟨x.val, hF'S x.val x.property⟩, hmemF x.val x.property⟩ :=
      funext fun x ↦ hf'e x.val x.property
    rw [this]
    exact hf.comp ((continuous_subtypeVal.subtype_mk _).subtype_mk _)
  obtain ⟨n, hn, hd⟩ := hfam F' f' hF' hf' δ hδ
  obtain ⟨ψ', hψ', hψψ'⟩ := hext n
  obtain ⟨g, hg, hgf⟩ := hclose S F (fun x ↦ f' x.val) (fun x ↦ ψ' x.val) hF
    (hf'.comp continuous_subtypeVal.continuousOn fun x hx ↦ ⟨x, hx, rfl⟩)
    (hψ'.comp_continuous continuous_subtypeVal fun x ↦ x.property) fun x hx ↦ by
      have hxF : x.val ∈ F' := ⟨x, hx, rfl⟩
      rw [hψψ' ⟨hn hxF, x.property⟩]
      exact hd _ hxF
  exact ⟨g, hg, fun x ↦ (hgf x.property).trans (hf'e _ ⟨x.val, x.property, rfl⟩)⟩

end TopologyByExample.OpenProblems.Resolved.NbhdExtensor
