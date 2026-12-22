/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MediumCluster5MainClosuresHelpers
public import TopologyByExample.Spaces.KhalimskySequenceInterval
public import TopologyByExample.Spaces.ScatteredDoubleInterval
public import TopologyByExample.Spaces.ScatteredOmegaOneNatTail
public import TopologyByExample.Spaces.SolomonVariantDouble

/-!
# Main-property closures for medium cluster 5 (part 2)

Closes unknown main-property cells for `ScatteredDoubleInterval`,
`ScatteredOmegaOneNatTail`, `KhalimskySequenceInterval`, `SolomonVariant.Space`,
and `SolomonVariantDouble.Space`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it. It was split from
`MediumCluster5MainClosures.lean` by Antigravity (Google's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public section
noncomputable section

open Set Filter Topology TopologicalSpace Cardinal Function OnePoint
open scoped unitInterval

namespace TopologyByExample.MediumCluster5MainClosures

/-! ## Section 5: `ScatteredDoubleInterval`, `ScatteredOmegaOneNatTail`,
`KhalimskySequenceInterval` -/

namespace ScatteredHelpers

/-- Bisection criterion for `CoherentSpace`: if `proj : X → I` is continuous and every compact
saturated set has a specialization-maximum on each nonempty fibre, and fibres are linearly
ordered by specialization, then `X` is coherent. -/
theorem coherentSpace_of_proj_unitInterval {X : Type*} [TopologicalSpace X]
    (proj : X → I) (hproj : Continuous proj)
    (hlin : ∀ x y : X, proj x = proj y → x ⤳ y ∨ y ⤳ x)
    (hmax : ∀ (K : Set X), IsCompact K → IsSaturated K → ∀ c : I,
      (K ∩ proj ⁻¹' {c}).Nonempty →
      ∃ m ∈ K ∩ proj ⁻¹' {c}, ∀ y ∈ K ∩ proj ⁻¹' {c}, y ⤳ m) :
    CoherentSpace X := by
  classical
  refine ⟨fun K₁ K₂ hK₁ hS₁ hK₂ hS₂ ↦ ?_⟩
  refine isCompact_iff_finite_subcover.2 fun {ι} U hUo hcov ↦ ?_
  by_contra hno
  let Bad (a b : ℝ) : Prop :=
    ¬∃ t : Finset ι, (K₁ ∩ K₂) ∩ proj ⁻¹' {s : I | a ≤ (s : ℝ) ∧ (s : ℝ) ≤ b} ⊆ ⋃ i ∈ t, U i
  have hbad0 : Bad 0 1 := by
    intro ⟨t, ht⟩
    apply hno
    refine ⟨t, fun x hx ↦ ht ⟨hx, (proj x).property.1, (proj x).property.2⟩⟩
  have hstep : ∀ p : {p : ℝ × ℝ // p.1 ≤ p.2 ∧ Bad p.1 p.2},
      ∃ q : {q : ℝ × ℝ // q.1 ≤ q.2 ∧ Bad q.1 q.2},
        p.val.1 ≤ q.val.1 ∧ q.val.2 ≤ p.val.2 ∧ q.val.2 - q.val.1 = (p.val.2 - p.val.1) / 2 := by
    rintro ⟨⟨a, b⟩, hle, hab⟩
    let m := (a + b) / 2
    by_cases hL : Bad a m
    · exact ⟨⟨(a, m), by dsimp only [m]; linarith, hL⟩, le_rfl, by dsimp only [m]; linarith,
        by dsimp only [m]; ring⟩
    · have hR : Bad m b := by
        intro ⟨tR, htR⟩
        have hL' : ∃ t : Finset ι, (K₁ ∩ K₂) ∩
            proj ⁻¹' {s : I | a ≤ (s : ℝ) ∧ (s : ℝ) ≤ m} ⊆ ⋃ i ∈ t, U i := by
          by_contra hnot; exact hL hnot
        obtain ⟨tL, htL⟩ := hL'
        apply hab
        refine ⟨tL ∪ tR, fun x ⟨hxK, hxa, hxb⟩ ↦ ?_⟩
        by_cases hxm : (proj x : ℝ) ≤ m
        · obtain ⟨i, hit, hxi⟩ := mem_iUnion₂.1 (htL ⟨hxK, hxa, hxm⟩)
          exact mem_iUnion₂.2 ⟨i, Finset.mem_union_left _ hit, hxi⟩
        · obtain ⟨i, hit, hxi⟩ := mem_iUnion₂.1 (htR ⟨hxK, le_of_not_ge hxm, hxb⟩)
          exact mem_iUnion₂.2 ⟨i, Finset.mem_union_right _ hit, hxi⟩
      exact ⟨⟨(m, b), by dsimp only [m]; linarith, hR⟩, by dsimp only [m]; linarith, le_rfl,
        by dsimp only [m]; ring⟩
  let seq : ℕ → {p : ℝ × ℝ // p.1 ≤ p.2 ∧ Bad p.1 p.2} :=
    Nat.rec ⟨(0, 1), zero_le_one, hbad0⟩ fun _ p ↦ Classical.choose (hstep p)
  have hspec : ∀ n, (seq n).val.1 ≤ (seq (n + 1)).val.1 ∧ (seq (n + 1)).val.2 ≤ (seq n).val.2 ∧
      (seq (n + 1)).val.2 - (seq (n + 1)).val.1 = ((seq n).val.2 - (seq n).val.1) / 2 :=
    fun n ↦ Classical.choose_spec (hstep (seq n))
  have hwidth : ∀ n, (seq n).val.2 - (seq n).val.1 = (1 / 2 : ℝ) ^ n := by
    intro n; induction n with
    | zero => simp only [Nat.rec_zero, sub_zero, one_div, pow_zero, seq]
    | succ n ih =>
      rw [(hspec n).2.2, ih, pow_succ]
      ring
  have hmono1 : Monotone (fun n ↦ (seq n).val.1) :=
    monotone_nat_of_le_succ fun n ↦ (hspec n).1
  have hanti2 : Antitone (fun n ↦ (seq n).val.2) :=
    antitone_nat_of_succ_le fun n ↦ (hspec n).2.1
  have hle : ∀ n, (seq n).val.1 ≤ (seq n).val.2 := fun n ↦ by
    have := hwidth n; have : (0 : ℝ) < (1 / 2 : ℝ) ^ n := by positivity
    linarith
  have hbdd : BddAbove (range fun n ↦ (seq n).val.1) :=
    ⟨1, by rintro _ ⟨n, rfl⟩; exact (hle n).trans (hanti2 (Nat.zero_le n))⟩
  let c0 : ℝ := sSup (range fun n ↦ (seq n).val.1)
  have hc0_in : ∀ n, (seq n).val.1 ≤ c0 ∧ c0 ≤ (seq n).val.2 := fun n ↦ by
    refine ⟨le_csSup hbdd ⟨n, rfl⟩, csSup_le (range_nonempty _) ?_⟩
    rintro _ ⟨m, rfl⟩
    exact (hmono1 (le_max_left m n)).trans ((hle (max m n)).trans (hanti2 (le_max_right m n)))
  let c : I := ⟨c0, (hc0_in 0).1, (hc0_in 0).2⟩
  have hdisj_elim : ∀ (K : Set X), IsCompact K → (K₁ ∩ K₂) ⊆ K →
      ∀ (V : Set X), IsOpen V → K ∩ proj ⁻¹' {c} ⊆ V →
      ∃ n : ℕ, (K₁ ∩ K₂) ∩
        proj ⁻¹' {s : I | (seq n).val.1 ≤ (s : ℝ) ∧ (s : ℝ) ≤ (seq n).val.2} ⊆ V := by
    intro K hKc hsubK V hVo hKV
    have hHc : IsCompact (K ∩ Vᶜ) := hKc.inter_right hVo.isClosed_compl
    have hcl : IsClosed (proj '' (K ∩ Vᶜ)) := (hHc.image hproj).isClosed
    have hc_not : c ∉ proj '' (K ∩ Vᶜ) := by
      rintro ⟨x, ⟨hxK, hxV⟩, hxc⟩
      exact hxV (hKV ⟨hxK, hxc⟩)
    obtain ⟨ε, hεpos, hball⟩ := Metric.isOpen_iff.1 hcl.isOpen_compl c hc_not
    obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one hεpos (show (1 / 2 : ℝ) < 1 by norm_num)
    refine ⟨n, fun x ⟨hx12, hxa, hxb⟩ ↦ ?_⟩
    by_contra hxnotV
    have hmem : proj x ∈ proj '' (K ∩ Vᶜ) := ⟨x, ⟨hsubK hx12, hxnotV⟩, rfl⟩
    have hdist : dist (proj x) c < ε := by
      rw [Subtype.dist_eq, Real.dist_eq, abs_lt]
      have hw := hwidth n
      have hc1 := (hc0_in n).1
      have hc2 := (hc0_in n).2
      exact ⟨by linarith, by linarith⟩
    exact hball hdist hmem
  by_cases h1 : (K₁ ∩ proj ⁻¹' {c}).Nonempty
  · by_cases h2 : (K₂ ∩ proj ⁻¹' {c}).Nonempty
    · obtain ⟨m₁, hm₁, hm₁max⟩ := hmax K₁ hK₁ hS₁ c h1
      obtain ⟨m₂, hm₂, hm₂max⟩ := hmax K₂ hK₂ hS₂ c h2
      rcases hlin m₁ m₂ (hm₁.2.trans hm₂.2.symm) with h12 | h21
      · have hm₁K₂ : m₁ ∈ K₂ := OpenNatAndRayHelpers.isSaturated_mem_of_specializes hS₂ h12 hm₂.1
        obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov ⟨hm₁.1, hm₁K₂⟩)
        obtain ⟨n, hn⟩ := hdisj_elim K₁ hK₁ inter_subset_left (U i) (hUo i)
          (fun y hy ↦ (specializes_iff_forall_open.1 (hm₁max y hy)) (U i) (hUo i) hi)
        exact (seq n).property.2
          ⟨{i}, fun x hx ↦ mem_iUnion₂.2 ⟨i, Finset.mem_singleton_self i, hn hx⟩⟩
      · have hm₂K₁ : m₂ ∈ K₁ := OpenNatAndRayHelpers.isSaturated_mem_of_specializes hS₁ h21 hm₁.1
        obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov ⟨hm₂K₁, hm₂.1⟩)
        obtain ⟨n, hn⟩ := hdisj_elim K₂ hK₂ inter_subset_right (U i) (hUo i)
          (fun y hy ↦ (specializes_iff_forall_open.1 (hm₂max y hy)) (U i) (hUo i) hi)
        exact (seq n).property.2
          ⟨{i}, fun x hx ↦ mem_iUnion₂.2 ⟨i, Finset.mem_singleton_self i, hn hx⟩⟩
    · rw [not_nonempty_iff_eq_empty] at h2
      obtain ⟨n, hn⟩ := hdisj_elim K₂ hK₂ inter_subset_right ∅ isOpen_empty (by rw [h2])
      exact (seq n).property.2 ⟨∅, fun x hx ↦ (hn hx).elim⟩
  · rw [not_nonempty_iff_eq_empty] at h1
    obtain ⟨n, hn⟩ := hdisj_elim K₁ hK₁ inter_subset_left ∅ isOpen_empty (by rw [h1])
    exact (seq n).property.2 ⟨∅, fun x hx ↦ (hn hx).elim⟩

end ScatteredHelpers

namespace ScatteredDoubleIntervalClosures

theorem mk_eq_continuum : #ScatteredDoubleInterval = 𝔠 := by
  have e : ScatteredDoubleInterval ≃ I × Bool :=
    { toFun := fun p ↦ (p.coord, p.upper)
      invFun := fun p ↦ ⟨p.1, p.2⟩
      left_inv := fun _ ↦ rfl
      right_inv := fun _ ↦ rfl }
  rw [Cardinal.mk_congr e, Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id,
    Cardinal.mk_bool]
  have hI : #I = 𝔠 := by
    refine le_antisymm ((Cardinal.mk_subtype_le _).trans_eq Cardinal.mk_real) ?_
    rw [← Cardinal.mk_Ioo_real zero_lt_one]
    exact Cardinal.mk_le_of_injective (f := fun t : Ioo (0 : ℝ) 1 ↦
      (⟨t.val, t.property.1.le, t.property.2.le⟩ : I))
      (fun _ _ h ↦ Subtype.ext (congrArg (fun x : I ↦ (x : ℝ)) h))
  rw [hI]
  exact Cardinal.mul_eq_left Cardinal.aleph0_lt_continuum.le
    ((Cardinal.natCast_lt_aleph0 (n := 2)).le.trans Cardinal.aleph0_lt_continuum.le) (by norm_num)

theorem firstCountableTopology : FirstCountableTopology ScatteredDoubleInterval := by
  refine ⟨fun p ↦ ?_⟩
  cases hb : p.upper with
  | false =>
    have hopen : IsOpen ({p} : Set ScatteredDoubleInterval) := fun y hy ↦ by
      have := congrArg ScatteredDouble.upper (mem_singleton_iff.1 hy)
      rw [hb] at this
      exact (Bool.false_ne_true this.symm).elim
    have hB : (𝓝 p).HasBasis (fun _ : Unit ↦ True) (fun _ ↦ {p}) := by
      rw [Filter.hasBasis_iff]
      intro U
      constructor
      · intro hU
        exact ⟨(), trivial, singleton_subset_iff.2 (mem_of_mem_nhds hU)⟩
      · rintro ⟨_, -, hsub⟩
        exact mem_of_superset (hopen.mem_nhds rfl) hsub
    exact hB.isCountablyGenerated
  | true =>
    let B (n : ℕ) : Set ScatteredDoubleInterval :=
      {p} ∪ {q | q.upper = false ∧ q.coord ∈ Metric.ball p.coord (1 / ((n : ℝ) + 1))}
    have hBo : ∀ n, IsOpen (B n) := fun n y hy ↦ by
      rcases hy with hy | hy
      · have hpy : p = ⟨y, true⟩ := hy.symm
        refine ⟨Metric.ball p.coord (1 / ((n : ℝ) + 1)), Metric.isOpen_ball, ?_,
          fun z hz ↦ Or.inr ⟨rfl, hz⟩⟩
        rw [hpy]; exact Metric.mem_ball_self (by positivity)
      · exact (Bool.false_ne_true hy.1.symm).elim
    have hB : (𝓝 p).HasBasis (fun _ : ℕ ↦ True) B := by
      rw [Filter.hasBasis_iff]
      intro U
      constructor
      · intro hU
        obtain ⟨W, hWU, hWo, hpW⟩ := mem_nhds_iff.1 hU
        have hpEq : p = ⟨p.coord, true⟩ := ScatteredDouble.ext rfl hb
        have hpW' : (⟨p.coord, true⟩ : ScatteredDoubleInterval) ∈ W := hpEq ▸ hpW
        obtain ⟨V, hVo, hpV, hVsub⟩ := hWo p.coord hpW'
        obtain ⟨ε, hεpos, hball⟩ := Metric.isOpen_iff.1 hVo p.coord hpV
        obtain ⟨n, hn⟩ := exists_nat_one_div_lt hεpos
        refine ⟨n, trivial, fun q hq ↦ hWU ?_⟩
        rcases hq with rfl | ⟨hqf, hqb⟩
        · exact hpW
        · have hqeq : q = ⟨q.coord, false⟩ := ScatteredDouble.ext rfl hqf
          rw [hqeq]
          exact hVsub q.coord (hball (Metric.ball_subset_ball hn.le hqb))
      · rintro ⟨n, -, hsub⟩
        exact mem_of_superset ((hBo n).mem_nhds (Or.inl rfl)) hsub
    exact hB.isCountablyGenerated

theorem not_ccc :
    ¬(∀ S : Set (Set ScatteredDoubleInterval),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  intro hccc
  let S : Set (Set ScatteredDoubleInterval) := range fun t : I ↦ ({⟨t, false⟩} : Set _)
  have hSc : S.Countable := hccc S (by
    rintro _ ⟨t, rfl⟩
    refine ⟨fun y hy ↦ (Bool.false_ne_true (congrArg ScatteredDouble.upper
      (mem_singleton_iff.1 hy)).symm).elim, singleton_nonempty _⟩) (by
    rintro _ ⟨t₁, rfl⟩ _ ⟨t₂, rfl⟩ hne
    change Disjoint _ _
    rw [Set.disjoint_left]
    rintro p hp1 hp2
    have h12 : (⟨t₁, false⟩ : ScatteredDoubleInterval) = ⟨t₂, false⟩ :=
      (mem_singleton_iff.1 hp1).symm.trans (mem_singleton_iff.1 hp2)
    have ht12 : t₁ = t₂ := congrArg ScatteredDouble.coord h12
    exact hne (ht12 ▸ rfl))
  have hIc : Countable I := by
    have : Countable S := hSc.to_subtype
    exact Function.Injective.countable
      (f := fun t : I ↦ (⟨{⟨t, false⟩}, ⟨t, rfl⟩⟩ : S))
      (fun a b h ↦ congrArg ScatteredDouble.coord
        (singleton_injective (congrArg Subtype.val h)))
  have hI : #I = 𝔠 := by
    refine le_antisymm ((Cardinal.mk_subtype_le _).trans_eq Cardinal.mk_real) ?_
    rw [← Cardinal.mk_Ioo_real zero_lt_one]
    exact Cardinal.mk_le_of_injective (f := fun t : Ioo (0 : ℝ) 1 ↦
      (⟨t.val, t.property.1.le, t.property.2.le⟩ : I))
      (fun _ _ h ↦ Subtype.ext (congrArg (fun x : I ↦ (x : ℝ)) h))
  exact Cardinal.aleph0_lt_continuum.not_ge (hI ▸ Cardinal.mk_le_aleph0)

theorem not_lindelofSpace : ¬LindelofSpace ScatteredDoubleInterval := by
  intro hL
  let U (t : I) : Set ScatteredDoubleInterval := {⟨t, true⟩} ∪ {q | q.upper = false}
  have hUo : ∀ t, IsOpen (U t) := fun t y _ ↦
    ⟨Set.univ, isOpen_univ, mem_univ y, fun z _ ↦ Or.inr rfl⟩
  have hcov : (Set.univ : Set ScatteredDoubleInterval) ⊆ ⋃ t : I, U t := fun p _ ↦ by
    cases hb : p.upper with
    | false => exact mem_iUnion.2 ⟨0, Or.inr hb⟩
    | true => exact mem_iUnion.2 ⟨p.coord, Or.inl (ScatteredDouble.ext rfl hb)⟩
  obtain ⟨S, hSc, hScov⟩ :=
    (isLindelof_univ (X := ScatteredDoubleInterval)).elim_countable_subcover U hUo hcov
  have hSeq : S = Set.univ := eq_univ_of_forall fun t ↦ by
    obtain ⟨s, hsS, hts⟩ := mem_iUnion₂.1 (hScov (mem_univ ⟨t, true⟩))
    rcases hts with h1 | h2
    · have hts' : t = s := congrArg ScatteredDouble.coord h1
      exact hts'.symm ▸ hsS
    · exact (Bool.false_ne_true h2.symm).elim
  rw [hSeq] at hSc
  have : Countable I := countable_univ_iff.1 hSc
  have hI : #I = 𝔠 := by
    refine le_antisymm ((Cardinal.mk_subtype_le _).trans_eq Cardinal.mk_real) ?_
    rw [← Cardinal.mk_Ioo_real zero_lt_one]
    exact Cardinal.mk_le_of_injective (f := fun t : Ioo (0 : ℝ) 1 ↦
      (⟨t.val, t.property.1.le, t.property.2.le⟩ : I))
      (fun _ _ h ↦ Subtype.ext (congrArg (fun x : I ↦ (x : ℝ)) h))
  exact Cardinal.aleph0_lt_continuum.not_ge (hI ▸ Cardinal.mk_le_aleph0)

theorem not_limitPointCompact :
    ¬(∀ s : Set ScatteredDoubleInterval, s.Infinite → ∃ x, AccPt x (𝓟 s)) := by
  intro h
  let s : Set ScatteredDoubleInterval :=
    range fun n : ℕ ↦ ⟨⟨1 / ((n : ℝ) + 2), by positivity, by
      have : (1 : ℝ) ≤ (n : ℝ) + 2 := by linarith
      exact div_le_one_of_le₀ this (by positivity)⟩, true⟩
  have hsinf : s.Infinite := Set.infinite_range_of_injective fun a b hab ↦ by
    have hval := congrArg (fun p : ScatteredDoubleInterval ↦ (p.coord : ℝ)) hab
    dsimp only at hval
    have ha : (0 : ℝ) < (a : ℝ) + 2 := by positivity
    have hb : (0 : ℝ) < (b : ℝ) + 2 := by positivity
    have : (a : ℝ) + 2 = (b : ℝ) + 2 := by
      have := (div_eq_div_iff ha.ne' hb.ne').1 hval
      linarith
    exact_mod_cast (show (a : ℝ) = (b : ℝ) by linarith)
  obtain ⟨x, hx⟩ := h s hsinf
  let W : Set ScatteredDoubleInterval := {x} ∪ {q | q.upper = false}
  have hWo : IsOpen W := fun y _ ↦ ⟨Set.univ, isOpen_univ, mem_univ y, fun z _ ↦ Or.inr rfl⟩
  obtain ⟨y, ⟨hyW, hys⟩, hyne⟩ := accPt_iff_nhds.1 hx W (hWo.mem_nhds (Or.inl rfl))
  rcases hyW with rfl | hyf
  · exact hyne rfl
  · obtain ⟨n, rfl⟩ := hys
    exact Bool.false_ne_true hyf.symm

theorem pseudocompactSpace : PseudocompactSpace ScatteredDoubleInterval := by
  refine ⟨fun f ↦ ?_⟩
  let g : I → ℝ := fun t ↦ f ⟨t, false⟩
  have hfeq : ∀ t : I, f ⟨t, true⟩ = g t := fun t ↦
    (ScatteredDouble.specializes_false_true t |>.map f.continuous).eq.symm
  have hgc : Continuous g := by
    rw [continuous_iff_continuousAt]
    intro t
    rw [ContinuousAt, tendsto_nhds]
    intro V hVo hgtV
    have hpre : IsOpen (f ⁻¹' V) := hVo.preimage f.continuous
    have ht_mem : ⟨t, true⟩ ∈ f ⁻¹' V := by change f ⟨t, true⟩ ∈ V; rw [hfeq]; exact hgtV
    obtain ⟨W, hWo, htW, hWsub⟩ := hpre t ht_mem
    exact mem_of_superset (hWo.mem_nhds htW) fun s hs ↦ hWsub s hs
  have hcomp : IsCompact (range g) := isCompact_range hgc
  have hreq : range f = range g := by
    ext r
    constructor
    · rintro ⟨⟨t, b⟩, rfl⟩
      cases b with
      | false => exact ⟨t, rfl⟩
      | true => exact ⟨t, (hfeq t).symm⟩
    · rintro ⟨t, rfl⟩
      exact ⟨⟨t, false⟩, rfl⟩
  rw [hreq]
  exact ⟨hcomp.bddAbove, hcomp.bddBelow⟩

theorem not_anticompactSpace : ¬AnticompactSpace ScatteredDoubleInterval := by
  intro h
  let pts (n : ℕ) : I := ⟨1 / ((n : ℝ) + 2), by positivity, by
    have : (1 : ℝ) ≤ (n : ℝ) + 2 := by linarith
    exact div_le_one_of_le₀ this (by positivity)⟩
  let K : Set ScatteredDoubleInterval :=
    insert ⟨0, true⟩ (range fun n : ℕ ↦ ⟨pts n, false⟩)
  have hKc : IsCompact K := by
    refine isCompact_iff_finite_subcover.2 fun {ι} U hUo hcov ↦ ?_
    obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 (hcov (Or.inl rfl))
    obtain ⟨V, hVo, h0V, hVsub⟩ := hUo i₀ 0 hi₀
    obtain ⟨ε, hεpos, hball⟩ := Metric.isOpen_iff.1 hVo 0 h0V
    obtain ⟨N, hN⟩ := exists_nat_one_div_lt hεpos
    have hcovn : ∀ n : ℕ, ∃ i : ι, (⟨pts n, false⟩ : ScatteredDoubleInterval) ∈ U i := fun n ↦
      mem_iUnion.1 (hcov (Or.inr ⟨n, rfl⟩))
    choose f hf using hcovn
    classical
    refine ⟨insert i₀ ((Finset.range N).image f), fun p hp ↦ ?_⟩
    rcases hp with rfl | ⟨n, rfl⟩
    · exact mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self _ _, hi₀⟩
    · by_cases hn : n < N
      · exact mem_iUnion₂.2 ⟨f n, Finset.mem_insert_of_mem (Finset.mem_image_of_mem f
          (Finset.mem_range.2 hn)), hf n⟩
      · refine mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self _ _, hVsub (pts n) (hball ?_)⟩
        rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
        dsimp only [Icc.coe_zero, pts]
        rw [sub_zero, abs_of_pos (by positivity)]
        have hle : (N : ℝ) + 1 ≤ (n : ℝ) + 2 := by
          have : (N : ℝ) ≤ (n : ℝ) := Nat.cast_le.2 (not_lt.1 hn)
          linarith
        exact lt_of_le_of_lt (one_div_le_one_div_of_le (by positivity) hle) hN
  have hfin := h.finite_of_isCompact K hKc
  have hinf : (range fun n : ℕ ↦ (⟨pts n, false⟩ : ScatteredDoubleInterval)).Infinite :=
    Set.infinite_range_of_injective fun a b hab ↦ by
      have hval := congrArg (fun p : ScatteredDoubleInterval ↦ (p.coord : ℝ)) hab
      dsimp only [pts] at hval
      have ha : (0 : ℝ) < (a : ℝ) + 2 := by positivity
      have hb : (0 : ℝ) < (b : ℝ) + 2 := by positivity
      have : (a : ℝ) + 2 = (b : ℝ) + 2 := by
        have := (div_eq_div_iff ha.ne' hb.ne').1 hval
        linarith
      exact_mod_cast (show (a : ℝ) = (b : ℝ) by linarith)
  exact hinf (hfin.subset (subset_insert _ _))

theorem coherentSpace : CoherentSpace ScatteredDoubleInterval := by
  refine ScatteredHelpers.coherentSpace_of_proj_unitInterval ScatteredDouble.coord
    ScatteredDouble.continuous_coord ?_ ?_
  · rintro ⟨x, bx⟩ ⟨y, by_⟩ hxy
    dsimp only at hxy
    subst hxy
    cases bx <;> cases by_
    · exact Or.inl specializes_rfl
    · exact Or.inl (ScatteredDouble.specializes_false_true x)
    · exact Or.inr (ScatteredDouble.specializes_false_true x)
    · exact Or.inl specializes_rfl
  · intro K _ _ c ⟨p, hpK, hpc⟩
    have hpc' : p.coord = c := mem_singleton_iff.1 hpc
    by_cases ht : (⟨c, true⟩ : ScatteredDoubleInterval) ∈ K
    · refine ⟨⟨c, true⟩, ⟨ht, rfl⟩, fun ⟨y, by_⟩ ⟨_, hyc⟩ ↦ ?_⟩
      have hyc' : y = c := mem_singleton_iff.1 hyc
      subst hyc'
      cases by_
      · exact ScatteredDouble.specializes_false_true y
      · exact specializes_rfl
    · refine ⟨⟨c, false⟩, ⟨?_, rfl⟩, fun ⟨y, by_⟩ ⟨hyK, hyc⟩ ↦ ?_⟩
      · cases hb : p.upper with
        | false =>
          have hpEq : p = ⟨c, false⟩ := ScatteredDouble.ext hpc' hb
          exact hpEq ▸ hpK
        | true =>
          have hpEq : p = ⟨c, true⟩ := ScatteredDouble.ext hpc' hb
          exact (ht (hpEq ▸ hpK)).elim
      · have hyc' : y = c := mem_singleton_iff.1 hyc
        subst hyc'
        cases by_
        · exact specializes_rfl
        · exact (ht hyK).elim

theorem not_weaklyLocallyCompactSpace : ¬WeaklyLocallyCompactSpace ScatteredDoubleInterval := by
  intro h
  obtain ⟨K, hKc, hKnhds⟩ := h.exists_compact_mem_nhds ⟨0, true⟩
  obtain ⟨U, hUK, hUo, h0U⟩ := mem_nhds_iff.1 hKnhds
  obtain ⟨V, hVo, h0V, hVsub⟩ := hUo 0 h0U
  obtain ⟨ε, hεpos, hball⟩ := Metric.isOpen_iff.1 hVo 0 h0V
  -- `K` contains `V × {false}`, with infinitely many `t_n → r := min (ε/2) (1/2) > 0`.
  -- Upper points in `K` are finite (since `I × {true}` is closed discrete), so pick `r ∈ V \ F`!
  have hFfin : (K ∩ {p | p.upper = true}).Finite := by
    have hKcl : IsCompact (K ∩ {p | p.upper = true}) :=
      hKc.inter_right (by
        have h := ScatteredDouble.isClosed_upper (Y := I) Set.univ
        simpa only [mem_univ, and_true] using h)
    obtain ⟨t, ht⟩ := hKcl.elim_finite_subcover
      (fun p : ↥(K ∩ {p | p.upper = true}) ↦ ({p.val} ∪ {q | q.upper = false} : Set _))
      (fun _ y _ ↦ ⟨Set.univ, isOpen_univ, mem_univ y, fun z _ ↦ Or.inr rfl⟩)
      (fun p hp ↦ mem_iUnion.2 ⟨⟨p, hp⟩, Or.inl rfl⟩)
    classical
    refine (t.image Subtype.val).finite_toSet.subset fun p hp ↦ ?_
    obtain ⟨q, hqt, hpq⟩ := mem_iUnion₂.1 (ht hp)
    rcases hpq with rfl | hpf
    · exact Finset.mem_image_of_mem Subtype.val hqt
    · exact (Bool.false_ne_true (hpf.symm.trans hp.2)).elim
  -- Pick `r ∈ (0, min ε 1)` such that `(r, true) ∉ K`.
  have hex_r : ∃ r : I, (0 : ℝ) < (r : ℝ) ∧ (r : ℝ) < min ε 1 ∧
      (⟨r, true⟩ : ScatteredDoubleInterval) ∉ K := by
    have hinf : ({r : I | (0 : ℝ) < (r : ℝ) ∧ (r : ℝ) < min ε 1}).Infinite := by
      have hpos : 0 < min ε 1 := lt_min hεpos zero_lt_one
      refine Set.infinite_of_injective_forall_mem
        (f := fun n : ℕ ↦ (⟨min ε 1 / ((n : ℝ) + 2), by positivity,
          (div_le_self hpos.le (by linarith)).trans (min_le_right ε 1)⟩ : I))
        (fun a b hab ↦ ?_) (fun n ↦ ⟨by positivity, by
          exact div_lt_self hpos (by linarith)⟩)
      have hval := congrArg Subtype.val hab
      dsimp only at hval
      have ha : (0 : ℝ) < (a : ℝ) + 2 := by positivity
      have hb : (0 : ℝ) < (b : ℝ) + 2 := by positivity
      have : (a : ℝ) + 2 = (b : ℝ) + 2 := by
        have hmul := (div_eq_div_iff ha.ne' hb.ne').1 hval
        nlinarith
      exact_mod_cast (show (a : ℝ) = (b : ℝ) by linarith)
    have hfin' : ({r : I | (⟨r, true⟩ : ScatteredDoubleInterval) ∈ K}).Finite := by
      refine hFfin.preimage (f := fun r : I ↦ (⟨r, true⟩ : ScatteredDoubleInterval))
        (fun a _ b _ h ↦ congrArg ScatteredDouble.coord h) |>.subset ?_
      intro r hr
      exact ⟨hr, rfl⟩
    obtain ⟨r, hr1, hr2⟩ := (hinf.sdiff hfin').nonempty
    exact ⟨r, hr1.1, hr1.2, hr2⟩
  obtain ⟨r, hr0, hrlt, hrnotK⟩ := hex_r
  classical
  have hδ : ∃ δ : ℝ, 0 < δ ∧ Metric.ball r δ ⊆ V ∧
      ∀ p ∈ K, p.upper = true → δ ≤ dist p.coord r := by
    have hrV : r ∈ V := hball (by
      rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq,
        show ((0 : I) : ℝ) = 0 from rfl, sub_zero, abs_of_pos hr0]
      exact lt_of_lt_of_le hrlt (min_le_left _ _))
    obtain ⟨δ₁, hδ₁, hball₁⟩ := Metric.isOpen_iff.1 hVo r hrV
    let S := (hFfin.toFinset.image fun p : ScatteredDoubleInterval ↦ dist p.coord r)
    by_cases hSne : S.Nonempty
    · let dmin := S.min' hSne
      have hdpos : 0 < dmin := by
        obtain ⟨p, hp, hpeq⟩ := Finset.mem_image.1 (Finset.min'_mem S hSne)
        change 0 < S.min' hSne
        rw [← hpeq]
        refine dist_pos.2 fun hEq ↦ ?_
        have hpK := (hFfin.mem_toFinset.1 hp)
        have hpu : p.upper = true := hpK.2
        have hpEq : p = ⟨r, true⟩ := ScatteredDouble.ext hEq hpu
        exact hrnotK (hpEq ▸ hpK.1)
      refine ⟨min δ₁ dmin, lt_min hδ₁ hdpos,
        (Metric.ball_subset_ball (min_le_left _ _)).trans hball₁,
        fun p hpK hpu ↦ (min_le_right _ _).trans (Finset.min'_le S _
          (Finset.mem_image_of_mem _ (hFfin.mem_toFinset.2 ⟨hpK, hpu⟩)))⟩
    · refine ⟨δ₁, hδ₁, hball₁, fun p hpK hpu ↦ ?_⟩
      exact (hSne ⟨dist p.coord r,
        Finset.mem_image_of_mem _ (hFfin.mem_toFinset.2 ⟨hpK, hpu⟩)⟩).elim
  obtain ⟨δ, hδpos, hballδ, hdist⟩ := hδ
  let W₀ : Set ScatteredDoubleInterval :=
    {p | p.upper = true ∧ δ ≤ dist p.coord r} ∪
      {q | q.upper = false ∧ δ / 2 < dist q.coord r}
  have hW₀o : IsOpen W₀ := by
    intro y hy
    rcases hy with ⟨-, hdy⟩ | ⟨hf, -⟩
    · refine ⟨{s : I | δ / 2 < dist s r},
        isOpen_lt continuous_const (continuous_id.dist continuous_const),
        by dsimp only [mem_ofPred_eq]; linarith, fun z hz ↦ Or.inr ⟨rfl, hz⟩⟩
    · exact (Bool.false_ne_true hf.symm).elim
  let cov : Option I → Set ScatteredDoubleInterval
    | Option.none => W₀
    | Option.some s => {⟨s, false⟩}
  have hcov_o : ∀ i, IsOpen (cov i) := fun i ↦ by
    cases i with
    | none => exact hW₀o
    | some s =>
      intro y hy
      have hy' : (⟨y, true⟩ : ScatteredDoubleInterval) = ⟨s, false⟩ := mem_singleton_iff.1 hy
      exact (Bool.false_ne_true (congrArg ScatteredDouble.upper hy').symm).elim
  obtain ⟨t, ht⟩ := hKc.elim_finite_subcover cov hcov_o (fun p hpK ↦ by
    cases hb : p.upper with
    | false =>
      exact mem_iUnion.2 ⟨Option.some p.coord, mem_singleton_iff.2 (ScatteredDouble.ext rfl hb)⟩
    | true =>
      exact mem_iUnion.2 ⟨Option.none, Or.inl ⟨hb, hdist p hpK hb⟩⟩)
  -- `Metric.ball r (δ / 2)` is infinite, and every `s` in it has `⟨s, false⟩ ∈ K \ W₀`.
  have hinf_ball : (Metric.ball r (δ / 2)).Infinite := by
    let δ' := min (δ / 2) (r : ℝ)
    have hδ'pos : 0 < δ' := lt_min (by positivity) hr0
    refine Set.infinite_of_injective_forall_mem
      (f := fun n : ℕ ↦ (⟨(r : ℝ) - δ' / ((n : ℝ) + 2), by
        have : δ' / ((n : ℝ) + 2) ≤ δ' := div_le_self hδ'pos.le (by linarith)
        have : δ' ≤ (r : ℝ) := min_le_right _ _
        linarith, by
        have : 0 < δ' / ((n : ℝ) + 2) := by positivity
        linarith [r.property.2]⟩ : I))
      (fun a b hab ↦ ?_) (fun n ↦ ?_)
    · have hval := congrArg Subtype.val hab
      dsimp only at hval
      have ha : (0 : ℝ) < (a : ℝ) + 2 := by positivity
      have hb : (0 : ℝ) < (b : ℝ) + 2 := by positivity
      have heq : δ' / ((a : ℝ) + 2) = δ' / ((b : ℝ) + 2) := by linarith
      have : (a : ℝ) + 2 = (b : ℝ) + 2 := by
        have hmul := (div_eq_div_iff ha.ne' hb.ne').1 heq
        nlinarith
      exact_mod_cast (show (a : ℝ) = (b : ℝ) by linarith)
    · rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
      dsimp only
      have h1 : 0 < δ' / ((n : ℝ) + 2) := by positivity
      have h2 : δ' / ((n : ℝ) + 2) < δ' := div_lt_self hδ'pos (by linarith)
      rw [show (r : ℝ) - δ' / ((n : ℝ) + 2) - (r : ℝ) = -(δ' / ((n : ℝ) + 2)) by ring,
        abs_neg, abs_of_pos h1]
      exact lt_of_lt_of_le h2 (min_le_left _ _)
  let Ffin : Finset I := t.image fun i ↦ i.getD 0
  have hsub_t : Metric.ball r (δ / 2) ⊆ (Ffin : Set I) := fun s hs ↦ by
    have hsV : s ∈ V := hballδ (Metric.ball_subset_ball (by linarith) hs)
    have hsK : (⟨s, false⟩ : ScatteredDoubleInterval) ∈ K := hUK (hVsub s hsV)
    obtain ⟨i, hit, hsi⟩ := mem_iUnion₂.1 (ht hsK)
    cases i with
    | none =>
      rcases hsi with ⟨hf, -⟩ | ⟨-, hgt⟩
      · exact (Bool.false_ne_true hf).elim
      · exact ((Metric.mem_ball.1 hs).not_ge hgt.le).elim
    | some s' =>
      have hss' : s = s' := congrArg ScatteredDouble.coord (mem_singleton_iff.1 hsi)
      subst hss'
      exact Finset.mem_coe.2 (Finset.mem_image.2 ⟨Option.some s, hit, rfl⟩)
  exact hinf_ball (Ffin.finite_toSet.subset hsub_t)

theorem not_locallyRelativelyCompactSpace :
    ¬LocallyRelativelyCompactSpace ScatteredDoubleInterval := fun h ↦ by
  have : WeaklyLocallyCompactSpace ScatteredDoubleInterval := ⟨fun x ↦ by
    obtain ⟨U, hUo, hxU, hK⟩ := h.exists_isOpen_isCompact_closure x
    exact ⟨closure U, hK, mem_of_superset (hUo.mem_nhds hxU) subset_closure⟩⟩
  exact not_weaklyLocallyCompactSpace this

theorem not_semiregularSpace : ¬SemiregularSpace ScatteredDoubleInterval := by
  intro h
  let U₀ : Set ScatteredDoubleInterval := {⟨0, true⟩} ∪ {q | q.upper = false}
  have hU₀o : IsOpen U₀ := fun y _ ↦ ⟨Set.univ, isOpen_univ, mem_univ y, fun z _ ↦ Or.inr rfl⟩
  obtain ⟨W, hWreg, h0W, hWsub⟩ := h.isTopologicalBasis.isOpen_iff.1 hU₀o ⟨0, true⟩ (Or.inl rfl)
  have hWo : IsOpen W := h.isTopologicalBasis.isOpen hWreg
  obtain ⟨V, hVo, h0V, hVsub⟩ := hWo 0 h0W
  obtain ⟨ε, hεpos, hball⟩ := Metric.isOpen_iff.1 hVo 0 h0V
  let s : I := ⟨min (ε / 2) 1, by positivity, min_le_right _ _⟩
  have hs0 : s ≠ 0 := fun hEq ↦ by
    have : (0 : ℝ) < min (ε / 2) 1 := lt_min (by positivity) zero_lt_one
    have hval := congrArg Subtype.val hEq
    dsimp only [Icc.coe_zero, s] at hval
    linarith
  have hsV : s ∈ V := hball (by
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq,
      show ((0 : I) : ℝ) = 0 from rfl, sub_zero, abs_of_nonneg (by positivity)]
    exact lt_of_le_of_lt (min_le_left _ _) (by linarith))
  -- `{⟨s, true⟩} ∪ (V × {false})` is an open nhd of `⟨s, true⟩` contained in `closure W`!
  have hs_int : (⟨s, true⟩ : ScatteredDoubleInterval) ∈ interior (closure W) := by
    let O : Set ScatteredDoubleInterval := {⟨s, true⟩} ∪ {q | q.upper = false ∧ q.coord ∈ V}
    have hOo : IsOpen O := fun y hy ↦ by
      rcases hy with hy | ⟨hf, -⟩
      · have hsy : s = y := (congrArg ScatteredDouble.coord hy).symm
        exact ⟨V, hVo, hsy ▸ hsV, fun z hz ↦ Or.inr ⟨rfl, hz⟩⟩
      · exact (Bool.false_ne_true hf.symm).elim
    have hOsub : O ⊆ closure W := by
      rintro q (rfl | ⟨hqf, hqV⟩)
      · exact (ScatteredDouble.specializes_false_true s).mem_closed isClosed_closure
          (subset_closure (hVsub s hsV))
      · have hqeq : q = ⟨q.coord, false⟩ := ScatteredDouble.ext rfl hqf
        exact subset_closure (hqeq ▸ hVsub q.coord hqV)
    exact (interior_maximal hOsub hOo) (Or.inl rfl)
  have hsW : (⟨s, true⟩ : ScatteredDoubleInterval) ∈ W := by
    have : interior (closure W) = W := hWreg
    rwa [← this]
  rcases hWsub hsW with h1 | h2
  · exact hs0 (congrArg ScatteredDouble.coord h1)
  · exact Bool.false_ne_true h2.symm

theorem not_sigmaLocallyFiniteBase : ¬SigmaLocallyFiniteBase ScatteredDoubleInterval := by
  intro h
  obtain ⟨B, hBb, hBlf⟩ := h.exists_basis
  have hex : ∀ t : I, ∃ n : ℕ, ∃ b ∈ B n, (⟨t, true⟩ : ScatteredDoubleInterval) ∈ b ∧
      b ⊆ {⟨t, true⟩} ∪ {q | q.upper = false} := by
    intro t
    have hUo : IsOpen ({⟨t, true⟩} ∪ {q : ScatteredDoubleInterval | q.upper = false}) :=
      fun y _ ↦ ⟨Set.univ, isOpen_univ, mem_univ y, fun z _ ↦ Or.inr rfl⟩
    obtain ⟨b, hb, htb, hbsub⟩ := hBb.isOpen_iff.1 hUo ⟨t, true⟩ (Or.inl rfl)
    obtain ⟨n, hbn⟩ := mem_iUnion.1 hb
    exact ⟨n, b, hbn, htb, hbsub⟩
  choose n b hbn htb hbsub using hex
  have hrat : ∀ t : I, ∃ p q : ℚ, (p : ℝ) < (t : ℝ) ∧ (t : ℝ) < (q : ℝ) ∧
      ∀ s : I, (p : ℝ) < (s : ℝ) → (s : ℝ) < (q : ℝ) →
        (⟨s, false⟩ : ScatteredDoubleInterval) ∈ b t := by
    intro t
    have hbo : IsOpen (b t) := hBb.isOpen (mem_iUnion.2 ⟨n t, hbn t⟩)
    obtain ⟨V, hVo, htV, hVsub⟩ := hbo t (htb t)
    obtain ⟨ε, hεpos, hball⟩ := Metric.isOpen_iff.1 hVo t htV
    obtain ⟨p, hp1, hp2⟩ := exists_rat_btwn (show (t : ℝ) - ε < (t : ℝ) by linarith)
    obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn (show (t : ℝ) < (t : ℝ) + ε by linarith)
    refine ⟨p, q, hp2, hq1, fun s hs1 hs2 ↦ hVsub s (hball ?_)⟩
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_lt]
    exact ⟨by linarith, by linarith⟩
  choose p q hp hq hsub using hrat
  -- Pigeonhole: `I` is uncountable, `ℕ × ℚ × ℚ` is countable, so some fibre is infinite!
  let tag : I → ℕ × ℚ × ℚ := fun t ↦ (n t, p t, q t)
  have hex_inf : ∃ k : ℕ × ℚ × ℚ, (tag ⁻¹' {k}).Infinite := by
    by_contra hall
    push Not at hall
    have hIc : (Set.univ : Set I).Countable := by
      have : (Set.univ : Set I) = ⋃ k : ℕ × ℚ × ℚ, tag ⁻¹' {k} := by ext t; simp only [mem_univ,
          mem_iUnion, mem_preimage, mem_singleton_iff, exists_eq']
      rw [this]
      exact countable_iUnion fun k ↦ (hall k).countable
    have : Countable I := countable_univ_iff.1 hIc
    have hI : #I = 𝔠 := by
      refine le_antisymm ((Cardinal.mk_subtype_le _).trans_eq Cardinal.mk_real) ?_
      rw [← Cardinal.mk_Ioo_real zero_lt_one]
      exact Cardinal.mk_le_of_injective (f := fun t : Ioo (0 : ℝ) 1 ↦
        (⟨t.val, t.property.1.le, t.property.2.le⟩ : I))
        (fun _ _ h ↦ Subtype.ext (congrArg (fun x : I ↦ (x : ℝ)) h))
    exact Cardinal.aleph0_lt_continuum.not_ge (hI ▸ Cardinal.mk_le_aleph0)
  obtain ⟨⟨n₀, p₀, q₀⟩, hinf⟩ := hex_inf
  obtain ⟨t₀, ht₀⟩ := hinf.nonempty
  have ht₀eq : n t₀ = n₀ ∧ p t₀ = p₀ ∧ q t₀ = q₀ := by
    have h1 := Prod.mk.inj ht₀
    exact ⟨h1.1, (Prod.mk.inj h1.2).1, (Prod.mk.inj h1.2).2⟩
  -- Every `t ∈ tag ⁻¹' {(n₀, p₀, q₀)}` has `⟨t₀, false⟩ ∈ b t`, and `t ↦ b t` is injective!
  obtain ⟨W, hWnhds, hWfin⟩ := hBlf n₀ ⟨t₀, false⟩
  have ht₀W : (⟨t₀, false⟩ : ScatteredDoubleInterval) ∈ W := mem_of_mem_nhds hWnhds
  let S : Set I := tag ⁻¹' {(n₀, p₀, q₀)}
  have hinj : InjOn b S := by
    intro t₁ ht₁ t₂ ht₂ hEq
    have hmem : (⟨t₁, true⟩ : ScatteredDoubleInterval) ∈ b t₂ := hEq ▸ htb t₁
    rcases hbsub t₂ hmem with h1 | h2
    · exact congrArg ScatteredDouble.coord h1
    · exact (Bool.false_ne_true h2.symm).elim
  have himg : b '' S ⊆ {U : Set ScatteredDoubleInterval | U ∈ B n₀ ∧ (W ∩ U).Nonempty} := by
    rintro _ ⟨t, ht, rfl⟩
    have hteq : n t = n₀ ∧ p t = p₀ ∧ q t = q₀ := by
      have h1 := Prod.mk.inj ht
      exact ⟨h1.1, (Prod.mk.inj h1.2).1, (Prod.mk.inj h1.2).2⟩
    refine ⟨hteq.1 ▸ hbn t, ⟨t₀, false⟩, ht₀W, ?_⟩
    exact hsub t t₀ (hteq.2.1 ▸ ht₀eq.2.1 ▸ hp t₀) (hteq.2.2 ▸ ht₀eq.2.2 ▸ hq t₀)
  have hfin_set : {U : Set ScatteredDoubleInterval | U ∈ B n₀ ∧ (W ∩ U).Nonempty}.Finite := by
    have h1 := hWfin.image (Subtype.val : B n₀ → Set ScatteredDoubleInterval)
    refine h1.subset fun U ⟨hUB, hUW⟩ ↦ ⟨⟨U, hUB⟩, ?_, rfl⟩
    obtain ⟨w, hwW, hwU⟩ := hUW
    exact ⟨w, hwU, hwW⟩
  exact (hinf.image hinj) (hfin_set.subset himg)

theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet ScatteredDoubleInterval := by
  let F : I → Set ScatteredDoubleInterval := fun t ↦ {⟨t, false⟩, ⟨t, true⟩}
  have hunc : ¬Countable I := fun _ ↦ by
    have hI : #I = 𝔠 := by
      refine le_antisymm ((Cardinal.mk_subtype_le _).trans_eq Cardinal.mk_real) ?_
      rw [← Cardinal.mk_Ioo_real zero_lt_one]
      exact Cardinal.mk_le_of_injective (f := fun t : Ioo (0 : ℝ) 1 ↦
        (⟨t.val, t.property.1.le, t.property.2.le⟩ : I))
        (fun _ _ h ↦ Subtype.ext (congrArg (fun x : I ↦ (x : ℝ)) h))
    exact Cardinal.aleph0_lt_continuum.not_ge (hI ▸ Cardinal.mk_le_aleph0)
  refine not_hasCountableDispersionSet_of_uncountable_disjoint_preconnected hunc F ?_ ?_ ?_
  · intro t₁ t₂ hne
    change Disjoint _ _
    rw [Set.disjoint_left]
    rintro p (rfl | rfl) (h | h) <;> exact hne (congrArg ScatteredDouble.coord h)
  · intro t
    exact OpenNatAndRayHelpers.isPreconnected_pair_of_specializes
      (ScatteredDouble.specializes_false_true t)
  · intro t
    exact ⟨⟨t, false⟩, Or.inl rfl, ⟨t, true⟩, Or.inr rfl, fun h ↦
      Bool.false_ne_true (congrArg ScatteredDouble.upper h)⟩

end ScatteredDoubleIntervalClosures

namespace ScatteredOmegaOneNatTailClosures

/-- Helper: `base ⟨t, α⟩ ⤳ base ⟨t, β⟩` whenever `α ≤ β`. -/
private theorem specializes_base_le (t : I) {α β : OmegaOne} (h : α ≤ β) :
    ScatteredOmegaOneNatTail.base ⟨t, α⟩ ⤳ ScatteredOmegaOneNatTail.base ⟨t, β⟩ := by
  rw [specializes_iff_forall_open]
  intro U hUo hβU
  rcases eq_or_lt_of_le h with rfl | hlt
  · exact hβU
  · exact hUo.1.1 t β α hβU hlt

/-- Helper: `base ⟨0, α⟩ ⤳ tail n` for all `α` and `n`. -/
private theorem specializes_base_tail (α : OmegaOne) (n : ℕ) :
    ScatteredOmegaOneNatTail.base ⟨0, α⟩ ⤳ ScatteredOmegaOneNatTail.tail n := by
  rw [specializes_iff_forall_open]
  intro U hUo hnU
  obtain ⟨V, -, h0V, hsub⟩ := hUo.2.2 n hnU
  exact hsub 0 h0V α

/-- Helper: `tail m ⤳ tail n` whenever `m ≤ n`. -/
private theorem specializes_tail_le {m n : ℕ} (h : m ≤ n) :
    ScatteredOmegaOneNatTail.tail m ⤳ ScatteredOmegaOneNatTail.tail n := by
  rw [specializes_iff_forall_open]
  intro U hUo hnU
  exact hUo.2.1 m n h hnU

private theorem mk_I : #I = 𝔠 := by
  refine le_antisymm ((Cardinal.mk_subtype_le _).trans_eq Cardinal.mk_real) ?_
  rw [← Cardinal.mk_Ioo_real zero_lt_one]
  exact Cardinal.mk_le_of_injective (f := fun t : Ioo (0 : ℝ) 1 ↦
    (⟨t.val, t.property.1.le, t.property.2.le⟩ : I))
    (fun _ _ h ↦ Subtype.ext (congrArg (fun x : I ↦ (x : ℝ)) h))

private theorem not_countable_I : ¬Countable I := fun _ ↦
  Cardinal.aleph0_lt_continuum.not_ge (mk_I ▸ Cardinal.mk_le_aleph0)

theorem mk_eq_continuum : #ScatteredOmegaOneNatTail = 𝔠 := by
  have e : ScatteredOmegaOneNatTail ≃ (I × OmegaOne) ⊕ ℕ :=
    { toFun := fun | .base p => Sum.inl (p.coord, p.level) | .tail n => Sum.inr n
      invFun := fun | Sum.inl (t, α) => .base ⟨t, α⟩ | Sum.inr n => .tail n
      left_inv := fun | .base _ => rfl | .tail _ => rfl
      right_inv := fun | Sum.inl _ => rfl | Sum.inr _ => rfl }
  rw [Cardinal.mk_congr e, Cardinal.mk_sum, Cardinal.lift_id, Cardinal.lift_id,
    Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, mk_I, Cardinal.mk_nat]
  have hω₁ : #OmegaOne ≤ 𝔠 := by
    have hlt : #OmegaOne = Cardinal.aleph 1 := by
      change Cardinal.mk (Ordinal.omega 1 : Ordinal.{0}).ToType = Cardinal.aleph 1
      rw [Cardinal.mk_toType, Ordinal.card_omega]
    rw [hlt, ← Cardinal.succ_aleph0]
    exact Order.succ_le_of_lt Cardinal.aleph0_lt_continuum
  have hne : #OmegaOne ≠ 0 := Cardinal.mk_ne_zero _
  rw [Cardinal.mul_eq_left Cardinal.aleph0_lt_continuum.le hω₁ hne]
  exact Cardinal.add_eq_left Cardinal.aleph0_lt_continuum.le Cardinal.aleph0_lt_continuum.le

theorem firstCountableTopology : FirstCountableTopology ScatteredOmegaOneNatTail := by
  refine ⟨fun x ↦ ?_⟩
  cases x with
  | base p =>
    rcases p with ⟨t, α⟩
    by_cases hbot : α = ⊥
    · subst hbot
      have hopen : IsOpen ({ScatteredOmegaOneNatTail.base ⟨t, ⊥⟩} :
          Set ScatteredOmegaOneNatTail) := by
        refine ⟨?_, (fun _ _ _ h ↦ (by cases h)), (fun _ h ↦ (by cases h))⟩
        refine ⟨fun s β γ hs hγβ ↦ ?_, fun s β hs hβ ↦ ?_⟩
        · have hβbot : β = ⊥ := congrArg ScatteredOmegaOneInterval.level
            (ScatteredOmegaOneNatTail.base_injective (mem_singleton_iff.1 hs))
          exact (not_lt_bot (hβbot ▸ hγβ)).elim
        · have hβbot : β = ⊥ := congrArg ScatteredOmegaOneInterval.level
            (ScatteredOmegaOneNatTail.base_injective (mem_singleton_iff.1 hs))
          exact (lt_irrefl ⊥ (hβbot ▸ hβ)).elim
      have hB : (𝓝 (ScatteredOmegaOneNatTail.base ⟨t, ⊥⟩)).HasBasis (fun _ : Unit ↦ True)
          (fun _ ↦ {ScatteredOmegaOneNatTail.base ⟨t, ⊥⟩}) := by
        rw [Filter.hasBasis_iff]
        intro U
        exact ⟨fun hU ↦ ⟨(), trivial, singleton_subset_iff.2 (mem_of_mem_nhds hU)⟩,
          fun ⟨_, _, hsub⟩ ↦ mem_of_superset (hopen.mem_nhds rfl) hsub⟩
      exact hB.isCountablyGenerated
    · have hpos : (⊥ : OmegaOne) < α := bot_lt_iff_ne_bot.2 hbot
      let B (n : ℕ) : Set ScatteredOmegaOneNatTail :=
        {ScatteredOmegaOneNatTail.base ⟨t, α⟩} ∪
          {z | ∃ s β, z = ScatteredOmegaOneNatTail.base ⟨s, β⟩ ∧ β < α ∧
            s ∈ Metric.ball t (1 / ((n : ℝ) + 1))}
      have hBo : ∀ n, IsOpen (B n) := fun n ↦ by
        refine ⟨⟨fun s β γ hs hγβ ↦ ?_, fun s β hs hβ ↦ ?_⟩,
          fun _ _ _ h ↦ (by rcases h with h | ⟨_, _, h, -⟩ <;> cases h),
          fun _ h ↦ (by rcases h with h | ⟨_, _, h, -⟩ <;> cases h)⟩
        · rcases hs with hs | ⟨s', β', heq, hβ'α, hs'b⟩
          · have hp := ScatteredOmegaOneNatTail.base_injective (mem_singleton_iff.1 hs)
            have ht' : s = t := congrArg ScatteredOmegaOneInterval.coord hp
            have hα' : β = α := congrArg ScatteredOmegaOneInterval.level hp
            exact Or.inr ⟨s, γ, rfl, hα' ▸ hγβ, ht' ▸ Metric.mem_ball_self (by positivity)⟩
          · have hp := ScatteredOmegaOneNatTail.base_injective heq
            have hs' : s = s' := congrArg ScatteredOmegaOneInterval.coord hp
            have hβ' : β = β' := congrArg ScatteredOmegaOneInterval.level hp
            exact Or.inr ⟨s, γ, rfl, hγβ.trans (hβ' ▸ hβ'α), hs' ▸ hs'b⟩
        · rcases hs with hs | ⟨s', β', heq, hβ'α, hs'b⟩
          · have hp := ScatteredOmegaOneNatTail.base_injective (mem_singleton_iff.1 hs)
            have ht' : s = t := congrArg ScatteredOmegaOneInterval.coord hp
            have hα' : β = α := congrArg ScatteredOmegaOneInterval.level hp
            refine ⟨Metric.ball t (1 / ((n : ℝ) + 1)), Metric.isOpen_ball,
              ht' ▸ Metric.mem_ball_self (by positivity), fun u hu γ hγβ ↦
              Or.inr ⟨u, γ, rfl, hα' ▸ hγβ, hu⟩⟩
          · have hp := ScatteredOmegaOneNatTail.base_injective heq
            have hs' : s = s' := congrArg ScatteredOmegaOneInterval.coord hp
            have hβ' : β = β' := congrArg ScatteredOmegaOneInterval.level hp
            refine ⟨Metric.ball t (1 / ((n : ℝ) + 1)), Metric.isOpen_ball, hs' ▸ hs'b,
              fun u hu γ hγβ ↦ Or.inr ⟨u, γ, rfl, hγβ.trans (hβ' ▸ hβ'α), hu⟩⟩
      have hB : (𝓝 (ScatteredOmegaOneNatTail.base ⟨t, α⟩)).HasBasis (fun _ : ℕ ↦ True) B := by
        rw [Filter.hasBasis_iff]
        intro U
        constructor
        · intro hU
          obtain ⟨W, hWU, hWo, hpW⟩ := mem_nhds_iff.1 hU
          obtain ⟨V, hVo, htV, hVsub⟩ := hWo.1.2 t α hpW hpos
          obtain ⟨ε, hεpos, hball⟩ := Metric.isOpen_iff.1 hVo t htV
          obtain ⟨n, hn⟩ := exists_nat_one_div_lt hεpos
          refine ⟨n, trivial, fun z hz ↦ hWU ?_⟩
          rcases hz with rfl | ⟨s, β, rfl, hβα, hsb⟩
          · exact hpW
          · exact hVsub s (hball (Metric.ball_subset_ball hn.le hsb)) β hβα
        · rintro ⟨n, -, hsub⟩
          exact mem_of_superset ((hBo n).mem_nhds (Or.inl rfl)) hsub
      exact hB.isCountablyGenerated
  | tail n =>
    let B (k : ℕ) : Set ScatteredOmegaOneNatTail :=
      {z | (∃ m ≤ n, z = ScatteredOmegaOneNatTail.tail m) ∨
        (∃ s α, z = ScatteredOmegaOneNatTail.base ⟨s, α⟩ ∧
          s ∈ Metric.ball (0 : I) (1 / ((k : ℝ) + 1)))}
    have hBo : ∀ k, IsOpen (B k) := fun k ↦ by
      refine ⟨⟨fun s β γ hs _ ↦ ?_, fun s β hs _ ↦ ?_⟩, fun m j hmj hj ↦ ?_, fun m hm ↦ ?_⟩
      · rcases hs with ⟨_, _, h⟩ | ⟨s', α', heq, hsb⟩
        · cases h
        · have hs' : s = s' := congrArg ScatteredOmegaOneInterval.coord
            (ScatteredOmegaOneNatTail.base_injective heq)
          exact Or.inr ⟨s, γ, rfl, hs' ▸ hsb⟩
      · rcases hs with ⟨_, _, h⟩ | ⟨s', α', heq, hsb⟩
        · cases h
        · have hs' : s = s' := congrArg ScatteredOmegaOneInterval.coord
            (ScatteredOmegaOneNatTail.base_injective heq)
          exact ⟨Metric.ball 0 (1 / ((k : ℝ) + 1)), Metric.isOpen_ball, hs' ▸ hsb,
            fun u hu γ _ ↦ Or.inr ⟨u, γ, rfl, hu⟩⟩
      · rcases hj with ⟨r, hrn, heq⟩ | ⟨_, _, h, -⟩
        · exact Or.inl ⟨m, hmj.trans ((ScatteredOmegaOneNatTail.tail_injective heq) ▸ hrn), rfl⟩
        · cases h
      · exact ⟨Metric.ball 0 (1 / ((k : ℝ) + 1)), Metric.isOpen_ball,
          Metric.mem_ball_self (by positivity), fun u hu α ↦ Or.inr ⟨u, α, rfl, hu⟩⟩
    have hB : (𝓝 (ScatteredOmegaOneNatTail.tail n)).HasBasis (fun _ : ℕ ↦ True) B := by
      rw [Filter.hasBasis_iff]
      intro U
      constructor
      · intro hU
        obtain ⟨W, hWU, hWo, hnW⟩ := mem_nhds_iff.1 hU
        obtain ⟨V, hVo, h0V, hVsub⟩ := hWo.2.2 n hnW
        obtain ⟨ε, hεpos, hball⟩ := Metric.isOpen_iff.1 hVo 0 h0V
        obtain ⟨k, hk⟩ := exists_nat_one_div_lt hεpos
        refine ⟨k, trivial, fun z hz ↦ hWU ?_⟩
        rcases hz with ⟨m, hmn, rfl⟩ | ⟨s, α, rfl, hsb⟩
        · exact hWo.2.1 m n hmn hnW
        · exact hVsub s (hball (Metric.ball_subset_ball hk.le hsb)) α
      · rintro ⟨k, -, hsub⟩
        exact mem_of_superset ((hBo k).mem_nhds (Or.inl ⟨n, le_rfl, rfl⟩)) hsub
    exact hB.isCountablyGenerated

theorem not_ccc :
    ¬(∀ S : Set (Set ScatteredOmegaOneNatTail),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  intro hccc
  let S : Set (Set ScatteredOmegaOneNatTail) :=
    range fun t : I ↦ ({ScatteredOmegaOneNatTail.base ⟨t, ⊥⟩} : Set _)
  have hSc : S.Countable := hccc S (by
    rintro _ ⟨t, rfl⟩
    refine ⟨⟨⟨fun s β γ hs hγβ ↦ ?_, fun s β hs hβ ↦ ?_⟩,
      fun _ _ _ h ↦ (by cases h), fun _ h ↦ (by cases h)⟩, singleton_nonempty _⟩
    · have hβbot : β = ⊥ := congrArg ScatteredOmegaOneInterval.level
        (ScatteredOmegaOneNatTail.base_injective (mem_singleton_iff.1 hs))
      exact (not_lt_bot (hβbot ▸ hγβ)).elim
    · have hβbot : β = ⊥ := congrArg ScatteredOmegaOneInterval.level
        (ScatteredOmegaOneNatTail.base_injective (mem_singleton_iff.1 hs))
      exact (lt_irrefl ⊥ (hβbot ▸ hβ)).elim) (by
    rintro _ ⟨t₁, rfl⟩ _ ⟨t₂, rfl⟩ hne
    change Disjoint _ _
    rw [Set.disjoint_left]
    rintro p hp1 hp2
    have h12 : (⟨t₁, ⊥⟩ : ScatteredOmegaOneInterval) = ⟨t₂, ⊥⟩ :=
      ScatteredOmegaOneNatTail.base_injective
        ((mem_singleton_iff.1 hp1).symm.trans (mem_singleton_iff.1 hp2))
    have ht12 : t₁ = t₂ := congrArg ScatteredOmegaOneInterval.coord h12
    exact hne (ht12 ▸ rfl))
  have : Countable S := hSc.to_subtype
  exact not_countable_I (Function.Injective.countable
    (f := fun t : I ↦ (⟨{ScatteredOmegaOneNatTail.base ⟨t, ⊥⟩}, ⟨t, rfl⟩⟩ : S))
    (fun a b h ↦ congrArg ScatteredOmegaOneInterval.coord
      (ScatteredOmegaOneNatTail.base_injective (singleton_injective (congrArg Subtype.val h)))))

theorem not_lindelofSpace : ¬LindelofSpace ScatteredOmegaOneNatTail := by
  intro hL
  let cov : OmegaOne ⊕ ℕ → Set ScatteredOmegaOneNatTail
    | Sum.inl α => {z | ∃ t β, z = ScatteredOmegaOneNatTail.base ⟨t, β⟩ ∧ β < α}
    | Sum.inr n => {z | (∃ k ≤ n, z = ScatteredOmegaOneNatTail.tail k) ∨
        (∃ t β, z = ScatteredOmegaOneNatTail.base ⟨t, β⟩ ∧ (t : ℝ) < 1 / 2)}
  have hco : ∀ i, IsOpen (cov i) := fun i ↦ by
    cases i with
    | inl α =>
      refine ⟨⟨fun s β γ ⟨t', β', heq, hβ'α⟩ hγβ ↦ ?_,
        fun s β ⟨t', β', heq, hβ'α⟩ _ ↦ ?_⟩,
        fun _ _ _ ⟨_, _, h, _⟩ ↦ (by cases h), fun _ ⟨_, _, h, _⟩ ↦ (by cases h)⟩
      · have hβ' : β = β' := congrArg ScatteredOmegaOneInterval.level
          (ScatteredOmegaOneNatTail.base_injective heq)
        exact ⟨s, γ, rfl, hγβ.trans (hβ' ▸ hβ'α)⟩
      · have hβ' : β = β' := congrArg ScatteredOmegaOneInterval.level
          (ScatteredOmegaOneNatTail.base_injective heq)
        exact ⟨Set.univ, isOpen_univ, mem_univ _,
          fun u _ γ hγβ ↦ ⟨u, γ, rfl, hγβ.trans (hβ' ▸ hβ'α)⟩⟩
    | inr n =>
      refine ⟨⟨fun s β γ hs _ ↦ ?_, fun s β hs _ ↦ ?_⟩, fun m k hmk hk ↦ ?_, fun m _ ↦ ?_⟩
      · rcases hs with ⟨_, _, h⟩ | ⟨t', β', heq, ht'⟩
        · cases h
        · have hs' : s = t' := congrArg ScatteredOmegaOneInterval.coord
            (ScatteredOmegaOneNatTail.base_injective heq)
          exact Or.inr ⟨s, γ, rfl, hs' ▸ ht'⟩
      · rcases hs with ⟨_, _, h⟩ | ⟨t', β', heq, ht'⟩
        · cases h
        · have hs' : s = t' := congrArg ScatteredOmegaOneInterval.coord
            (ScatteredOmegaOneNatTail.base_injective heq)
          exact ⟨{u : I | (u : ℝ) < 1 / 2}, isOpen_lt continuous_subtypeVal continuous_const,
            hs' ▸ ht', fun u hu γ _ ↦ Or.inr ⟨u, γ, rfl, hu⟩⟩
      · rcases hk with ⟨j, hjn, heq⟩ | ⟨_, _, h, -⟩
        · exact Or.inl ⟨m, hmk.trans ((ScatteredOmegaOneNatTail.tail_injective heq) ▸ hjn), rfl⟩
        · cases h
      · exact ⟨{u : I | (u : ℝ) < 1 / 2}, isOpen_lt continuous_subtypeVal continuous_const,
          by norm_num, fun u hu α ↦ Or.inr ⟨u, α, rfl, hu⟩⟩
  have hcov : (Set.univ : Set ScatteredOmegaOneNatTail) ⊆ ⋃ i, cov i := fun z _ ↦ by
    cases z with
    | base p => exact mem_iUnion.2 ⟨Sum.inl (Order.succ p.level), p.coord, p.level, rfl,
        Order.lt_succ p.level⟩
    | tail n => exact mem_iUnion.2 ⟨Sum.inr n, Or.inl ⟨n, le_rfl, rfl⟩⟩
  obtain ⟨S, hSc, hScov⟩ :=
    (isLindelof_univ (X := ScatteredOmegaOneNatTail)).elim_countable_subcover cov hco hcov
  have hαc : (Sum.inl ⁻¹' S : Set OmegaOne).Countable := hSc.preimage Sum.inl_injective
  obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable hαc
  obtain ⟨i, hiS, hi⟩ := mem_iUnion₂.1 (hScov (mem_univ (ScatteredOmegaOneNatTail.base ⟨1, γ⟩)))
  cases i with
  | inl α =>
    obtain ⟨_, β, heq, hβα⟩ := hi
    have hγβ : γ = β := congrArg ScatteredOmegaOneInterval.level
      (ScatteredOmegaOneNatTail.base_injective heq)
    have hαγ : α ≤ γ := hγ hiS
    exact (hγβ ▸ hβα).not_ge hαγ
  | inr n =>
    rcases hi with ⟨_, _, h⟩ | ⟨t, _, heq, ht⟩
    · cases h
    · have ht1 : (1 : I) = t := congrArg ScatteredOmegaOneInterval.coord
        (ScatteredOmegaOneNatTail.base_injective heq)
      have h1 : ((1 : I) : ℝ) < 1 / 2 := ht1 ▸ ht
      norm_num at h1

theorem limitPointCompact :
    ∀ s : Set ScatteredOmegaOneNatTail, s.Infinite → ∃ x, AccPt x (𝓟 s) := by
  intro s hs
  by_cases htail : ∃ n : ℕ, ScatteredOmegaOneNatTail.tail n ∈ s
  · obtain ⟨n, hn⟩ := htail
    refine ⟨ScatteredOmegaOneNatTail.tail (n + 1), accPt_iff_nhds.2 fun U hU ↦ ?_⟩
    obtain ⟨W, hWU, hWo, h1W⟩ := mem_nhds_iff.1 hU
    exact ⟨ScatteredOmegaOneNatTail.tail n,
      ⟨hWU (hWo.2.1 n (n + 1) (Nat.le_succ n) h1W), hn⟩,
      fun h ↦ by have := ScatteredOmegaOneNatTail.tail_injective h; omega⟩
  · push Not at htail
    have hpre_inf : (ScatteredOmegaOneNatTail.base ⁻¹' s).Infinite := by
      have himg : ScatteredOmegaOneNatTail.base '' (ScatteredOmegaOneNatTail.base ⁻¹' s) = s := by
        ext z
        cases z with
        | base p => exact ⟨fun ⟨_, h, heq⟩ ↦ ScatteredOmegaOneNatTail.base_injective heq ▸ h,
            fun h ↦ ⟨p, h, rfl⟩⟩
        | tail n => exact ⟨fun ⟨_, _, h⟩ ↦ (by cases h), fun h ↦ (htail n h).elim⟩
      intro hfin
      exact hs (himg ▸ hfin.image _)
    let e := Set.Infinite.natEmbedding _ hpre_inf
    let u : ℕ → ScatteredOmegaOneInterval := fun n ↦ (e n).val
    have hu_inj : Injective u := Subtype.val_injective.comp e.injective
    have hu_mem : ∀ n, u n ∈ ScatteredOmegaOneNatTail.base ⁻¹' s := fun n ↦ (e n).property
    have := ScatteredOmegaOneInterval.countablyCompactSpace
    obtain ⟨p, _, hp⟩ := (CountablyCompactSpace.isCountablyCompact_univ
      (E := ScatteredOmegaOneInterval)).seq_clusterPt u (Eventually.of_forall fun _ ↦ mem_univ _)
    refine ⟨ScatteredOmegaOneNatTail.base p, accPt_iff_nhds.2 fun U hU ↦ ?_⟩
    have hfreq : ∃ᶠ n in atTop, u n ∈ ScatteredOmegaOneNatTail.base ⁻¹' U :=
      mapClusterPt_iff_frequently.1 hp _
        (ScatteredOmegaOneNatTail.continuous_base.continuousAt.preimage_mem_nhds hU)
    have hex : ∃ n, u n ∈ ScatteredOmegaOneNatTail.base ⁻¹' U ∧ u n ≠ p := by
      by_contra hall
      push Not at hall
      obtain ⟨n₁, hn₁⟩ := (Filter.frequently_atTop.1 hfreq) 0
      obtain ⟨n₂, hn₂ge, hn₂⟩ := (Filter.frequently_atTop.1 hfreq) (n₁ + 1)
      have hEq : u n₁ = u n₂ := (hall n₁ hn₁.2).trans (hall n₂ hn₂).symm
      have := hu_inj hEq
      omega
    obtain ⟨n, hnU, hnp⟩ := hex
    exact ⟨ScatteredOmegaOneNatTail.base (u n), ⟨hnU, hu_mem n⟩,
      fun h ↦ hnp (ScatteredOmegaOneNatTail.base_injective h)⟩

theorem pseudocompactSpace : PseudocompactSpace ScatteredOmegaOneNatTail := by
  refine ⟨fun f ↦ ?_⟩
  let g : I → ℝ := fun t ↦ f (ScatteredOmegaOneNatTail.base ⟨t, ⊥⟩)
  have hfeq_base : ∀ p : ScatteredOmegaOneInterval,
      f (ScatteredOmegaOneNatTail.base p) = g p.coord :=
    fun p ↦ ((specializes_base_le p.coord bot_le).map f.continuous).eq.symm
  have hfeq_tail : ∀ n : ℕ, f (ScatteredOmegaOneNatTail.tail n) = g 0 := fun n ↦
    ((specializes_base_tail ⊥ n).map f.continuous).eq.symm
  have hgc : Continuous g := by
    rw [continuous_iff_continuousAt]
    intro t
    rw [Metric.continuousAt_iff]
    intro ε hε
    have hopen : IsOpen (f ⁻¹' Metric.ball (g t) ε) :=
      Metric.isOpen_ball.preimage f.continuous
    have htmem : ScatteredOmegaOneNatTail.base ⟨t, Order.succ ⊥⟩ ∈ f ⁻¹' Metric.ball (g t) ε := by
      change f (ScatteredOmegaOneNatTail.base ⟨t, Order.succ ⊥⟩) ∈ Metric.ball (g t) ε
      rw [hfeq_base]
      exact Metric.mem_ball_self hε
    obtain ⟨V, hVo, htV, hVsub⟩ := hopen.1.2 t (Order.succ ⊥) htmem (Order.lt_succ ⊥)
    obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.1 hVo t htV
    exact ⟨δ, hδ, fun s hs ↦ hVsub s (hball hs) ⊥ (Order.lt_succ ⊥)⟩
  have hcomp : IsCompact (range g) := isCompact_univ.image hgc |> fun h ↦ by rwa [image_univ] at h
  have hrange : range f = range g := by
    ext r
    constructor
    · rintro ⟨z, rfl⟩
      cases z with
      | base p => exact ⟨p.coord, (hfeq_base p).symm⟩
      | tail n => exact ⟨0, (hfeq_tail n).symm⟩
    · rintro ⟨t, rfl⟩
      exact ⟨ScatteredOmegaOneNatTail.base ⟨t, ⊥⟩, rfl⟩
  rw [hrange]
  exact ⟨hcomp.bddAbove, hcomp.bddBelow⟩

theorem not_anticompactSpace : ¬AnticompactSpace ScatteredOmegaOneNatTail := by
  intro h
  let pts (n : ℕ) : I := ⟨1 / ((n : ℝ) + 2), by positivity, by
    have : (1 : ℝ) ≤ (n : ℝ) + 2 := by linarith
    exact div_le_one_of_le₀ this (by positivity)⟩
  let K : Set ScatteredOmegaOneNatTail :=
    insert (ScatteredOmegaOneNatTail.base ⟨0, Order.succ ⊥⟩)
      (range fun n : ℕ ↦ ScatteredOmegaOneNatTail.base ⟨pts n, ⊥⟩)
  have hKc : IsCompact K := by
    refine isCompact_iff_finite_subcover.2 fun {ι} U hUo hcov ↦ ?_
    obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 (hcov (Or.inl rfl))
    obtain ⟨V, hVo, h0V, hVsub⟩ := (hUo i₀).1.2 0 (Order.succ ⊥) hi₀ (Order.lt_succ ⊥)
    obtain ⟨ε, hεpos, hball⟩ := Metric.isOpen_iff.1 hVo 0 h0V
    obtain ⟨N, hN⟩ := exists_nat_one_div_lt hεpos
    have hcovn : ∀ n : ℕ, ∃ i : ι, ScatteredOmegaOneNatTail.base ⟨pts n, ⊥⟩ ∈ U i := fun n ↦
      mem_iUnion.1 (hcov (Or.inr ⟨n, rfl⟩))
    choose f hf using hcovn
    classical
    refine ⟨insert i₀ ((Finset.range N).image f), fun p hp ↦ ?_⟩
    rcases hp with rfl | ⟨n, rfl⟩
    · exact mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self _ _, hi₀⟩
    · by_cases hn : n < N
      · exact mem_iUnion₂.2 ⟨f n, Finset.mem_insert_of_mem (Finset.mem_image_of_mem f
          (Finset.mem_range.2 hn)), hf n⟩
      · refine mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self _ _,
          hVsub (pts n) (hball ?_) ⊥ (Order.lt_succ ⊥)⟩
        rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq,
          show ((0 : I) : ℝ) = 0 from rfl, sub_zero, abs_of_pos (by positivity)]
        dsimp only [pts]
        have hle : (N : ℝ) + 1 ≤ (n : ℝ) + 2 := by
          have : (N : ℝ) ≤ (n : ℝ) := Nat.cast_le.2 (not_lt.1 hn)
          linarith
        exact lt_of_le_of_lt (one_div_le_one_div_of_le (by positivity) hle) hN
  have hfin := h.finite_of_isCompact K hKc
  have hinf : (range fun n : ℕ ↦ ScatteredOmegaOneNatTail.base ⟨pts n, ⊥⟩).Infinite :=
    Set.infinite_range_of_injective fun a b hab ↦ by
      have hval := congrArg (fun p : ScatteredOmegaOneInterval ↦ (p.coord : ℝ))
        (ScatteredOmegaOneNatTail.base_injective hab)
      dsimp only [pts] at hval
      have ha : (0 : ℝ) < (a : ℝ) + 2 := by positivity
      have hb : (0 : ℝ) < (b : ℝ) + 2 := by positivity
      have : (a : ℝ) + 2 = (b : ℝ) + 2 := by
        have := (div_eq_div_iff ha.ne' hb.ne').1 hval
        linarith
      exact_mod_cast (show (a : ℝ) = (b : ℝ) by linarith)
  exact hinf (hfin.subset (subset_insert _ _))

theorem coherentSpace : CoherentSpace ScatteredOmegaOneNatTail := by
  refine ScatteredHelpers.coherentSpace_of_proj_unitInterval ScatteredOmegaOneNatTail.proj
    ScatteredOmegaOneNatTail.continuous_proj ?_ ?_
  · intro x y hxy
    cases x with
    | base p =>
      cases y with
      | base q =>
        rcases p with ⟨tp, αp⟩
        rcases q with ⟨tq, αq⟩
        have hcoord : tp = tq := hxy
        subst hcoord
        rcases le_total αp αq with h | h
        · exact Or.inl (specializes_base_le tp h)
        · exact Or.inr (specializes_base_le tp h)
      | tail n =>
        have hp0 : p.coord = 0 := hxy
        exact Or.inl (by
          have : p = ⟨0, p.level⟩ := ScatteredOmegaOneInterval.ext hp0 rfl
          rw [this]; exact specializes_base_tail p.level n)
    | tail m =>
      cases y with
      | base q =>
        have hq0 : q.coord = 0 := hxy.symm
        exact Or.inr (by
          have : q = ⟨0, q.level⟩ := ScatteredOmegaOneInterval.ext hq0 rfl
          rw [this]; exact specializes_base_tail q.level m)
      | tail n =>
        rcases le_total m n with h | h
        · exact Or.inl (specializes_tail_le h)
        · exact Or.inr (specializes_tail_le h)
  · intro K hKc _ c hne
    by_cases htail : c = 0 ∧ ∃ n : ℕ, ScatteredOmegaOneNatTail.tail n ∈ K
    · rcases htail with ⟨rfl, n₀, hn₀⟩
      obtain ⟨t, ht⟩ := hKc.elim_finite_subcover
        (fun n : ℕ ↦ range ScatteredOmegaOneNatTail.base ∪
          {x | ∃ k ≤ n, x = ScatteredOmegaOneNatTail.tail k})
        ScatteredOmegaOneNatTail.isOpen_base_union_tail_le
        (fun z _ ↦ by
          cases z with
          | base p => exact mem_iUnion.2 ⟨0, Or.inl ⟨p, rfl⟩⟩
          | tail n => exact mem_iUnion.2 ⟨n, Or.inr ⟨n, le_rfl, rfl⟩⟩)
      have hbdd : BddAbove (ScatteredOmegaOneNatTail.tail ⁻¹' K) := by
        refine ⟨t.sup id, fun n hn ↦ ?_⟩
        obtain ⟨i, hit, hi⟩ := mem_iUnion₂.1 (ht hn)
        rcases hi with ⟨_, h⟩ | ⟨k, hki, heq⟩
        · cases h
        · have hnk : n = k := ScatteredOmegaOneNatTail.tail_injective heq
          exact (hnk ▸ hki).trans (Finset.le_sup (f := id) hit)
      let m := sSup (ScatteredOmegaOneNatTail.tail ⁻¹' K)
      have hmK : ScatteredOmegaOneNatTail.tail m ∈ K := Nat.sSup_mem ⟨n₀, hn₀⟩ hbdd
      refine ⟨ScatteredOmegaOneNatTail.tail m, ⟨hmK, rfl⟩, fun y ⟨hyK, hy0⟩ ↦ ?_⟩
      cases y with
      | base p =>
        have hp0 : p.coord = 0 := mem_singleton_iff.1 hy0
        have hp : p = ⟨0, p.level⟩ := ScatteredOmegaOneInterval.ext hp0 rfl
        rw [hp]; exact specializes_base_tail p.level m
      | tail k => exact specializes_tail_le (le_csSup hbdd hyK)
    · have hno_tail : ∀ n : ℕ, ScatteredOmegaOneNatTail.tail n ∈ K →
          ScatteredOmegaOneNatTail.proj (ScatteredOmegaOneNatTail.tail n) ≠ c := by
        intro n hnK h0c
        exact htail ⟨h0c.symm, n, hnK⟩
      let A : Set OmegaOne := {α | ScatteredOmegaOneNatTail.base ⟨c, α⟩ ∈ K}
      have hAne : A.Nonempty := by
        obtain ⟨y, hyK, hyc⟩ := hne
        cases y with
        | base p =>
          have hpc : p.coord = c := mem_singleton_iff.1 hyc
          have hpEq : p = ⟨c, p.level⟩ := ScatteredOmegaOneInterval.ext hpc rfl
          exact ⟨p.level, hpEq ▸ hyK⟩
        | tail n => exact (hno_tail n hyK (mem_singleton_iff.1 hyc)).elim
      by_contra hno_max
      have hno_top : ∀ α ∈ A, ∃ β ∈ A, α < β := by
        intro α hαA
        by_contra hall
        push Not at hall
        apply hno_max
        refine ⟨ScatteredOmegaOneNatTail.base ⟨c, α⟩, ⟨hαA, rfl⟩, fun y ⟨hyK, hyc⟩ ↦ ?_⟩
        cases y with
        | base p =>
          have hpc : p.coord = c := mem_singleton_iff.1 hyc
          have hp : p = ⟨c, p.level⟩ := ScatteredOmegaOneInterval.ext hpc rfl
          have hpA : p.level ∈ A := hp ▸ hyK
          rw [hp]; exact specializes_base_le c (hall p.level hpA)
        | tail n => exact (hno_tail n hyK (mem_singleton_iff.1 hyc)).elim
      let cov : Option A → Set ScatteredOmegaOneNatTail
        | Option.none => ScatteredOmegaOneNatTail.proj ⁻¹' ({c} : Set I)ᶜ
        | Option.some α => {z | ∃ t β, z = ScatteredOmegaOneNatTail.base ⟨t, β⟩ ∧ β < α.val}
      have hco : ∀ i : Option A, IsOpen (cov i) := by
        rintro (_ | α)
        · exact isClosed_singleton.isOpen_compl.preimage
            ScatteredOmegaOneNatTail.continuous_proj
        · refine ⟨⟨fun s β γ ⟨_, β', heq, hβ'α⟩ hγβ ↦ ?_,
            fun s β ⟨_, β', heq, hβ'α⟩ _ ↦ ?_⟩,
            fun _ _ _ ⟨_, _, h, _⟩ ↦ (by cases h), fun _ ⟨_, _, h, _⟩ ↦ (by cases h)⟩
          · have hβ' : β = β' := congrArg ScatteredOmegaOneInterval.level
              (ScatteredOmegaOneNatTail.base_injective heq)
            exact ⟨s, γ, rfl, hγβ.trans (hβ' ▸ hβ'α)⟩
          · have hβ' : β = β' := congrArg ScatteredOmegaOneInterval.level
              (ScatteredOmegaOneNatTail.base_injective heq)
            exact ⟨Set.univ, isOpen_univ, mem_univ _,
              fun u _ γ hγβ ↦ ⟨u, γ, rfl, hγβ.trans (hβ' ▸ hβ'α)⟩⟩
      obtain ⟨t, ht⟩ := hKc.elim_finite_subcover cov hco (fun z hzK ↦ by
        by_cases hzc : ScatteredOmegaOneNatTail.proj z = c
        · cases z with
          | base p =>
            have hpc : p.coord = c := hzc
            have hp : p = ⟨c, p.level⟩ := ScatteredOmegaOneInterval.ext hpc rfl
            have hpA : p.level ∈ A := hp ▸ hzK
            obtain ⟨β, hβA, hpβ⟩ := hno_top p.level hpA
            exact mem_iUnion.2 ⟨Option.some ⟨β, hβA⟩, p.coord, p.level, rfl, hpβ⟩
          | tail n => exact (hno_tail n hzK hzc).elim
        · exact mem_iUnion.2 ⟨Option.none, hzc⟩)
      classical
      let S : Finset OmegaOne := t.biUnion fun i ↦ match i with
        | Option.none => ∅
        | Option.some α => {α.val}
      obtain ⟨α₀, hα₀A⟩ := hAne
      by_cases hSne : S.Nonempty
      · let m := S.max' hSne
        have hmA : m ∈ A := by
          obtain ⟨i, _, hi⟩ := Finset.mem_biUnion.1 (Finset.max'_mem S hSne)
          cases i with
          | none => simp only [Finset.notMem_empty] at hi
          | some α =>
            have hmEq : S.max' hSne = α.val := Finset.mem_singleton.1 hi
            change S.max' hSne ∈ A
            rw [hmEq]
            exact α.property
        obtain ⟨i, hit, hi⟩ := mem_iUnion₂.1 (ht hmA)
        cases i with
        | none => exact hi rfl
        | some α =>
          obtain ⟨_, β, heq, hβα⟩ := hi
          have hmβ : m = β := congrArg ScatteredOmegaOneInterval.level
            (ScatteredOmegaOneNatTail.base_injective heq)
          have hαm : α.val ≤ m := Finset.le_max' S α.val
            (Finset.mem_biUnion.2 ⟨Option.some α, hit, Finset.mem_singleton_self _⟩)
          exact (hmβ ▸ hβα).not_ge hαm
      · obtain ⟨i, hit, hi⟩ := mem_iUnion₂.1 (ht hα₀A)
        cases i with
        | none => exact hi rfl
        | some α =>
          exact hSne ⟨α.val, Finset.mem_biUnion.2 ⟨Option.some α, hit, Finset.mem_singleton_self _⟩⟩

theorem not_weaklyLocallyCompactSpace : ¬WeaklyLocallyCompactSpace ScatteredOmegaOneNatTail := by
  intro h
  obtain ⟨K, hKc, hKnhds⟩ := h.exists_compact_mem_nhds (ScatteredOmegaOneNatTail.tail 0)
  obtain ⟨U, hUK, hUo, h0U⟩ := mem_nhds_iff.1 hKnhds
  obtain ⟨V, hVo, h0V, hVsub⟩ := hUo.2.2 0 h0U
  obtain ⟨ε, hεpos, hball⟩ := Metric.isOpen_iff.1 hVo 0 h0V
  let t : I := ⟨min (ε / 2) 1, by positivity, min_le_right _ _⟩
  have htpos : (0 : ℝ) < (t : ℝ) := lt_min (by positivity) zero_lt_one
  have htV : t ∈ V := hball (by
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq,
      show ((0 : I) : ℝ) = 0 from rfl, sub_zero, abs_of_pos htpos]
    exact lt_of_le_of_lt (min_le_left _ _) (by linarith))
  let cov : OmegaOne ⊕ ℕ → Set ScatteredOmegaOneNatTail
    | Sum.inl α => {z | ∃ s β, z = ScatteredOmegaOneNatTail.base ⟨s, β⟩ ∧ β < α}
    | Sum.inr n => {z | (∃ k ≤ n, z = ScatteredOmegaOneNatTail.tail k) ∨
        (∃ s β, z = ScatteredOmegaOneNatTail.base ⟨s, β⟩ ∧ (s : ℝ) < (t : ℝ))}
  have hco : ∀ i, IsOpen (cov i) := fun i ↦ by
    cases i with
    | inl α =>
      refine ⟨⟨fun s β γ ⟨_, β', heq, hβ'α⟩ hγβ ↦ ?_,
        fun s β ⟨_, β', heq, hβ'α⟩ _ ↦ ?_⟩,
        fun _ _ _ ⟨_, _, h, _⟩ ↦ (by cases h), fun _ ⟨_, _, h, _⟩ ↦ (by cases h)⟩
      · have hβ' : β = β' := congrArg ScatteredOmegaOneInterval.level
          (ScatteredOmegaOneNatTail.base_injective heq)
        exact ⟨s, γ, rfl, hγβ.trans (hβ' ▸ hβ'α)⟩
      · have hβ' : β = β' := congrArg ScatteredOmegaOneInterval.level
          (ScatteredOmegaOneNatTail.base_injective heq)
        exact ⟨Set.univ, isOpen_univ, mem_univ _,
          fun u _ γ hγβ ↦ ⟨u, γ, rfl, hγβ.trans (hβ' ▸ hβ'α)⟩⟩
    | inr n =>
      refine ⟨⟨fun s β γ hs _ ↦ ?_, fun s β hs _ ↦ ?_⟩, fun m k hmk hk ↦ ?_, fun m _ ↦ ?_⟩
      · rcases hs with ⟨_, _, h⟩ | ⟨s', _, heq, hs'⟩
        · cases h
        · have heq' : s = s' := congrArg ScatteredOmegaOneInterval.coord
            (ScatteredOmegaOneNatTail.base_injective heq)
          exact Or.inr ⟨s, γ, rfl, heq' ▸ hs'⟩
      · rcases hs with ⟨_, _, h⟩ | ⟨s', _, heq, hs'⟩
        · cases h
        · have heq' : s = s' := congrArg ScatteredOmegaOneInterval.coord
            (ScatteredOmegaOneNatTail.base_injective heq)
          exact ⟨{u : I | (u : ℝ) < (t : ℝ)}, isOpen_lt continuous_subtypeVal continuous_const,
            heq' ▸ hs', fun u hu γ _ ↦ Or.inr ⟨u, γ, rfl, hu⟩⟩
      · rcases hk with ⟨j, hjn, heq⟩ | ⟨_, _, h, -⟩
        · exact Or.inl ⟨m, hmk.trans ((ScatteredOmegaOneNatTail.tail_injective heq) ▸ hjn), rfl⟩
        · cases h
      · exact ⟨{u : I | (u : ℝ) < (t : ℝ)}, isOpen_lt continuous_subtypeVal continuous_const,
          htpos, fun u hu α ↦ Or.inr ⟨u, α, rfl, hu⟩⟩
  obtain ⟨F, hF⟩ := hKc.elim_finite_subcover cov hco (fun z _ ↦ by
    cases z with
    | base p => exact mem_iUnion.2 ⟨Sum.inl (Order.succ p.level), p.coord, p.level, rfl,
        Order.lt_succ p.level⟩
    | tail n => exact mem_iUnion.2 ⟨Sum.inr n, Or.inl ⟨n, le_rfl, rfl⟩⟩)
  classical
  let Afin : Finset OmegaOne := F.biUnion fun i ↦ match i with
    | Sum.inl α => {α}
    | Sum.inr _ => ∅
  let γ : OmegaOne := if hne : Afin.Nonempty then Afin.max' hne else ⊥
  have hmem : ScatteredOmegaOneNatTail.base ⟨t, γ⟩ ∈ K := hUK (hVsub t htV γ)
  obtain ⟨i, hiF, hi⟩ := mem_iUnion₂.1 (hF hmem)
  cases i with
  | inl α =>
    obtain ⟨_, β, heq, hβα⟩ := hi
    have hγβ : γ = β := congrArg ScatteredOmegaOneInterval.level
      (ScatteredOmegaOneNatTail.base_injective heq)
    have hαA : α ∈ Afin := Finset.mem_biUnion.2 ⟨Sum.inl α, hiF, Finset.mem_singleton_self α⟩
    have hαγ : α ≤ γ := by
      have hne : Afin.Nonempty := ⟨α, hαA⟩
      simp only [γ, hne, ↓reduceDIte]
      exact Finset.le_max' Afin α hαA
    exact (hγβ ▸ hβα).not_ge hαγ
  | inr n =>
    rcases hi with ⟨_, _, h⟩ | ⟨s, _, heq, hs⟩
    · cases h
    · have hts : t = s := congrArg ScatteredOmegaOneInterval.coord
        (ScatteredOmegaOneNatTail.base_injective heq)
      exact (lt_irrefl (t : ℝ)) (hts ▸ hs)

theorem not_locallyRelativelyCompactSpace :
    ¬LocallyRelativelyCompactSpace ScatteredOmegaOneNatTail := fun h ↦ by
  have : WeaklyLocallyCompactSpace ScatteredOmegaOneNatTail := ⟨fun x ↦ by
    obtain ⟨U, hUo, hxU, hK⟩ := h.exists_isOpen_isCompact_closure x
    exact ⟨closure U, hK, mem_of_superset (hUo.mem_nhds hxU) subset_closure⟩⟩
  exact not_weaklyLocallyCompactSpace this

theorem not_semiregularSpace : ¬SemiregularSpace ScatteredOmegaOneNatTail := by
  intro h
  let U₀ : Set ScatteredOmegaOneNatTail :=
    {ScatteredOmegaOneNatTail.base ⟨0, Order.succ ⊥⟩} ∪
      {z | ∃ s : I, z = ScatteredOmegaOneNatTail.base ⟨s, ⊥⟩}
  have hU₀o : IsOpen U₀ := by
    refine ⟨⟨fun s β γ hs hγβ ↦ ?_, fun s β hs _ ↦ ?_⟩,
      fun _ _ _ h ↦ (by rcases h with h | ⟨_, h⟩ <;> cases h),
      fun _ h ↦ (by rcases h with h | ⟨_, h⟩ <;> cases h)⟩
    · rcases hs with hs | ⟨s', heq⟩
      · have hβ : β = Order.succ ⊥ := congrArg ScatteredOmegaOneInterval.level
          (ScatteredOmegaOneNatTail.base_injective (mem_singleton_iff.1 hs))
        have hγ : γ = ⊥ := le_bot_iff.1 (Order.lt_succ_iff.1 (hβ ▸ hγβ))
        exact Or.inr ⟨s, hγ ▸ rfl⟩
      · have hβ : β = ⊥ := congrArg ScatteredOmegaOneInterval.level
          (ScatteredOmegaOneNatTail.base_injective heq)
        exact (not_lt_bot (hβ ▸ hγβ)).elim
    · rcases hs with hs | ⟨s', heq⟩
      · have hβ : β = Order.succ ⊥ := congrArg ScatteredOmegaOneInterval.level
          (ScatteredOmegaOneNatTail.base_injective (mem_singleton_iff.1 hs))
        refine ⟨Set.univ, isOpen_univ, mem_univ _, fun u _ γ hγβ ↦ ?_⟩
        have hγ : γ = ⊥ := le_bot_iff.1 (Order.lt_succ_iff.1 (hβ ▸ hγβ))
        exact Or.inr ⟨u, hγ ▸ rfl⟩
      · have hβ : β = ⊥ := congrArg ScatteredOmegaOneInterval.level
          (ScatteredOmegaOneNatTail.base_injective heq)
        refine ⟨Set.univ, isOpen_univ, mem_univ _, fun _ _ γ hγβ ↦
          (not_lt_bot (hβ ▸ hγβ)).elim⟩
  obtain ⟨W, hWreg, h0W, hWsub⟩ := h.isTopologicalBasis.isOpen_iff.1 hU₀o _ (Or.inl rfl)
  have hWo : IsOpen W := h.isTopologicalBasis.isOpen hWreg
  obtain ⟨V, hVo, h0V, hVsub⟩ := hWo.1.2 0 (Order.succ ⊥) h0W (Order.lt_succ ⊥)
  obtain ⟨ε, hεpos, hball⟩ := Metric.isOpen_iff.1 hVo 0 h0V
  let s : I := ⟨min (ε / 2) 1, by positivity, min_le_right _ _⟩
  have hspos : (0 : ℝ) < (s : ℝ) := lt_min (by positivity) zero_lt_one
  have hs0 : s ≠ 0 := fun hEq ↦ by
    have : (s : ℝ) = 0 := congrArg Subtype.val hEq
    linarith
  have hsV : s ∈ V := hball (by
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq,
      show ((0 : I) : ℝ) = 0 from rfl, sub_zero, abs_of_pos hspos]
    exact lt_of_le_of_lt (min_le_left _ _) (by linarith))
  have hs_int : ScatteredOmegaOneNatTail.base ⟨s, Order.succ ⊥⟩ ∈ interior (closure W) := by
    let O : Set ScatteredOmegaOneNatTail :=
      {ScatteredOmegaOneNatTail.base ⟨s, Order.succ ⊥⟩} ∪
        {z | ∃ u ∈ V, z = ScatteredOmegaOneNatTail.base ⟨u, ⊥⟩}
    have hOo : IsOpen O := by
      refine ⟨⟨fun u β γ hu hγβ ↦ ?_, fun u β hu _ ↦ ?_⟩,
        fun _ _ _ h ↦ (by rcases h with h | ⟨_, _, h⟩ <;> cases h),
        fun _ h ↦ (by rcases h with h | ⟨_, _, h⟩ <;> cases h)⟩
      · rcases hu with hu | ⟨u', hu', heq⟩
        · have hp := ScatteredOmegaOneNatTail.base_injective (mem_singleton_iff.1 hu)
          have hu' : u = s := congrArg ScatteredOmegaOneInterval.coord hp
          have hβ : β = Order.succ ⊥ := congrArg ScatteredOmegaOneInterval.level hp
          have hγ : γ = ⊥ := le_bot_iff.1 (Order.lt_succ_iff.1 (hβ ▸ hγβ))
          exact Or.inr ⟨u, hu' ▸ hsV, hγ ▸ rfl⟩
        · have hβ : β = ⊥ := congrArg ScatteredOmegaOneInterval.level
            (ScatteredOmegaOneNatTail.base_injective heq)
          exact (not_lt_bot (hβ ▸ hγβ)).elim
      · rcases hu with hu | ⟨u', hu', heq⟩
        · have hp := ScatteredOmegaOneNatTail.base_injective (mem_singleton_iff.1 hu)
          have hu' : u = s := congrArg ScatteredOmegaOneInterval.coord hp
          have hβ : β = Order.succ ⊥ := congrArg ScatteredOmegaOneInterval.level hp
          refine ⟨V, hVo, hu' ▸ hsV, fun v hv γ hγβ ↦ ?_⟩
          have hγ : γ = ⊥ := le_bot_iff.1 (Order.lt_succ_iff.1 (hβ ▸ hγβ))
          exact Or.inr ⟨v, hv, hγ ▸ rfl⟩
        · have hβ : β = ⊥ := congrArg ScatteredOmegaOneInterval.level
            (ScatteredOmegaOneNatTail.base_injective heq)
          exact ⟨Set.univ, isOpen_univ, mem_univ _, fun _ _ γ hγβ ↦ (not_lt_bot (hβ ▸ hγβ)).elim⟩
    have hOsub : O ⊆ closure W := by
      rintro z (rfl | ⟨u, huV, rfl⟩)
      · exact (specializes_base_le s (Order.lt_succ ⊥).le).mem_closed isClosed_closure
          (subset_closure (hVsub s hsV ⊥ (Order.lt_succ ⊥)))
      · exact subset_closure (hVsub u huV ⊥ (Order.lt_succ ⊥))
    exact (interior_maximal hOsub hOo) (Or.inl rfl)
  have hsW : ScatteredOmegaOneNatTail.base ⟨s, Order.succ ⊥⟩ ∈ W := by
    have : interior (closure W) = W := hWreg
    rwa [← this]
  rcases hWsub hsW with h1 | ⟨u, hu⟩
  · exact hs0 (congrArg ScatteredOmegaOneInterval.coord
      (ScatteredOmegaOneNatTail.base_injective h1))
  · exact (Order.lt_succ (⊥ : OmegaOne)).ne' (congrArg ScatteredOmegaOneInterval.level
      (ScatteredOmegaOneNatTail.base_injective hu))

theorem not_sigmaLocallyFiniteBase : ¬SigmaLocallyFiniteBase ScatteredOmegaOneNatTail := by
  intro h
  obtain ⟨B, hBb, hBlf⟩ := h.exists_basis
  have hex : ∀ t : I, ∃ n : ℕ, ∃ b ∈ B n,
      ScatteredOmegaOneNatTail.base ⟨t, Order.succ ⊥⟩ ∈ b ∧
      b ⊆ {ScatteredOmegaOneNatTail.base ⟨t, Order.succ ⊥⟩} ∪
        {z | ∃ s : I, z = ScatteredOmegaOneNatTail.base ⟨s, ⊥⟩} := by
    intro t
    have hUo : IsOpen ({ScatteredOmegaOneNatTail.base ⟨t, Order.succ ⊥⟩} ∪
        {z | ∃ s : I, z = ScatteredOmegaOneNatTail.base ⟨s, ⊥⟩}) := by
      refine ⟨⟨fun s β γ hs hγβ ↦ ?_, fun s β hs _ ↦ ?_⟩,
        fun _ _ _ h ↦ (by rcases h with h | ⟨_, h⟩ <;> cases h),
        fun _ h ↦ (by rcases h with h | ⟨_, h⟩ <;> cases h)⟩
      · rcases hs with hs | ⟨_, heq⟩
        · have hβ : β = Order.succ ⊥ := congrArg ScatteredOmegaOneInterval.level
            (ScatteredOmegaOneNatTail.base_injective (mem_singleton_iff.1 hs))
          have hγ : γ = ⊥ := le_bot_iff.1 (Order.lt_succ_iff.1 (hβ ▸ hγβ))
          exact Or.inr ⟨s, hγ ▸ rfl⟩
        · have hβ : β = ⊥ := congrArg ScatteredOmegaOneInterval.level
            (ScatteredOmegaOneNatTail.base_injective heq)
          exact (not_lt_bot (hβ ▸ hγβ)).elim
      · rcases hs with hs | ⟨_, heq⟩
        · have hβ : β = Order.succ ⊥ := congrArg ScatteredOmegaOneInterval.level
            (ScatteredOmegaOneNatTail.base_injective (mem_singleton_iff.1 hs))
          refine ⟨Set.univ, isOpen_univ, mem_univ _, fun u _ γ hγβ ↦ ?_⟩
          have hγ : γ = ⊥ := le_bot_iff.1 (Order.lt_succ_iff.1 (hβ ▸ hγβ))
          exact Or.inr ⟨u, hγ ▸ rfl⟩
        · have hβ : β = ⊥ := congrArg ScatteredOmegaOneInterval.level
            (ScatteredOmegaOneNatTail.base_injective heq)
          exact ⟨Set.univ, isOpen_univ, mem_univ _, fun _ _ γ hγβ ↦ (not_lt_bot (hβ ▸ hγβ)).elim⟩
    obtain ⟨b, hb, htb, hbsub⟩ := hBb.isOpen_iff.1 hUo _ (Or.inl rfl)
    obtain ⟨n, hbn⟩ := mem_iUnion.1 hb
    exact ⟨n, b, hbn, htb, hbsub⟩
  choose n b hbn htb hbsub using hex
  have hrat : ∀ t : I, ∃ p q : ℚ, (p : ℝ) < (t : ℝ) ∧ (t : ℝ) < (q : ℝ) ∧
      ∀ s : I, (p : ℝ) < (s : ℝ) → (s : ℝ) < (q : ℝ) →
        ScatteredOmegaOneNatTail.base ⟨s, ⊥⟩ ∈ b t := by
    intro t
    have hbo : IsOpen (b t) := hBb.isOpen (mem_iUnion.2 ⟨n t, hbn t⟩)
    obtain ⟨V, hVo, htV, hVsub⟩ := hbo.1.2 t (Order.succ ⊥) (htb t) (Order.lt_succ ⊥)
    obtain ⟨ε, hεpos, hball⟩ := Metric.isOpen_iff.1 hVo t htV
    obtain ⟨p, hp1, hp2⟩ := exists_rat_btwn (show (t : ℝ) - ε < (t : ℝ) by linarith)
    obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn (show (t : ℝ) < (t : ℝ) + ε by linarith)
    refine ⟨p, q, hp2, hq1, fun s hs1 hs2 ↦ hVsub s (hball ?_) ⊥ (Order.lt_succ ⊥)⟩
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_lt]
    exact ⟨by linarith, by linarith⟩
  choose p q hp hq hsub using hrat
  let tag : I → ℕ × ℚ × ℚ := fun t ↦ (n t, p t, q t)
  have hex_inf : ∃ k : ℕ × ℚ × ℚ, (tag ⁻¹' {k}).Infinite := by
    by_contra hall
    push Not at hall
    have hIc : (Set.univ : Set I).Countable := by
      have : (Set.univ : Set I) = ⋃ k : ℕ × ℚ × ℚ, tag ⁻¹' {k} := by ext t; simp only [mem_univ,
          mem_iUnion, mem_preimage, mem_singleton_iff, exists_eq']
      rw [this]
      exact countable_iUnion fun k ↦ (hall k).countable
    exact not_countable_I (countable_univ_iff.1 hIc)
  obtain ⟨⟨n₀, p₀, q₀⟩, hinf⟩ := hex_inf
  obtain ⟨t₀, ht₀⟩ := hinf.nonempty
  have ht₀eq : n t₀ = n₀ ∧ p t₀ = p₀ ∧ q t₀ = q₀ := by
    have h1 := Prod.mk.inj ht₀
    exact ⟨h1.1, (Prod.mk.inj h1.2).1, (Prod.mk.inj h1.2).2⟩
  obtain ⟨W, hWnhds, hWfin⟩ := hBlf n₀ (ScatteredOmegaOneNatTail.base ⟨t₀, ⊥⟩)
  have ht₀W : ScatteredOmegaOneNatTail.base ⟨t₀, ⊥⟩ ∈ W := mem_of_mem_nhds hWnhds
  let S : Set I := tag ⁻¹' {(n₀, p₀, q₀)}
  have hinj : InjOn b S := by
    intro t₁ _ t₂ _ hEq
    have hmem : ScatteredOmegaOneNatTail.base ⟨t₁, Order.succ ⊥⟩ ∈ b t₂ := hEq ▸ htb t₁
    rcases hbsub t₂ hmem with h1 | ⟨_, h2⟩
    · exact congrArg ScatteredOmegaOneInterval.coord (ScatteredOmegaOneNatTail.base_injective h1)
    · exact ((Order.lt_succ (⊥ : OmegaOne)).ne' (congrArg ScatteredOmegaOneInterval.level
        (ScatteredOmegaOneNatTail.base_injective h2))).elim
  have himg : b '' S ⊆ {U : Set ScatteredOmegaOneNatTail | U ∈ B n₀ ∧ (W ∩ U).Nonempty} := by
    rintro _ ⟨t, ht, rfl⟩
    have hteq : n t = n₀ ∧ p t = p₀ ∧ q t = q₀ := by
      have h1 := Prod.mk.inj ht
      exact ⟨h1.1, (Prod.mk.inj h1.2).1, (Prod.mk.inj h1.2).2⟩
    refine ⟨hteq.1 ▸ hbn t, ScatteredOmegaOneNatTail.base ⟨t₀, ⊥⟩, ht₀W, ?_⟩
    exact hsub t t₀ (hteq.2.1 ▸ ht₀eq.2.1 ▸ hp t₀) (hteq.2.2 ▸ ht₀eq.2.2 ▸ hq t₀)
  have hfin_set : {U : Set ScatteredOmegaOneNatTail | U ∈ B n₀ ∧ (W ∩ U).Nonempty}.Finite := by
    have h1 := hWfin.image (Subtype.val : B n₀ → Set ScatteredOmegaOneNatTail)
    refine h1.subset fun U ⟨hUB, hUW⟩ ↦ ⟨⟨U, hUB⟩, ?_, rfl⟩
    obtain ⟨w, hwW, hwU⟩ := hUW
    exact ⟨w, hwU, hwW⟩
  exact (hinf.image hinj) (hfin_set.subset himg)

theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet ScatteredOmegaOneNatTail := by
  let F : I → Set ScatteredOmegaOneNatTail := fun t ↦
    {ScatteredOmegaOneNatTail.base ⟨t, ⊥⟩, ScatteredOmegaOneNatTail.base ⟨t, Order.succ ⊥⟩}
  refine not_hasCountableDispersionSet_of_uncountable_disjoint_preconnected not_countable_I F
    ?_ ?_ ?_
  · intro t₁ t₂ hne
    change Disjoint _ _
    rw [Set.disjoint_left]
    rintro p (rfl | rfl) (h | h) <;>
      exact hne (congrArg ScatteredOmegaOneInterval.coord
        (ScatteredOmegaOneNatTail.base_injective h))
  · intro t
    exact OpenNatAndRayHelpers.isPreconnected_pair_of_specializes
      (specializes_base_le t (Order.lt_succ ⊥).le)
  · intro t
    exact ⟨ScatteredOmegaOneNatTail.base ⟨t, ⊥⟩, Or.inl rfl,
      ScatteredOmegaOneNatTail.base ⟨t, Order.succ ⊥⟩, Or.inr rfl, fun h ↦
      (Order.lt_succ (⊥ : OmegaOne)).ne (congrArg ScatteredOmegaOneInterval.level
        (ScatteredOmegaOneNatTail.base_injective h))⟩

end ScatteredOmegaOneNatTailClosures

namespace KhalimskySequenceIntervalClosures

/-- The constant convergent sequence at `t ∈ [0, 1]`. -/
private def constSeq (t : I) : ConvergentUnitSeq :=
  ⟨fun _ ↦ t, t, tendsto_const_nhds⟩

/-- A sequence with `seq 0 = 0` and `seq (n + 1) = t`, converging to `t`. -/
private def zeroThenConst (t : I) : ConvergentUnitSeq :=
  ⟨fun n ↦ match n with | 0 => 0 | _ + 1 => t, t, by
    rw [tendsto_atTop_nhds]
    intro U hUt hUo
    exact ⟨1, fun n hn ↦ by cases n with | zero => omega | succ m => exact hUt⟩⟩

private theorem mk_I : #I = 𝔠 := by
  refine le_antisymm ((Cardinal.mk_subtype_le _).trans_eq Cardinal.mk_real) ?_
  rw [← Cardinal.mk_Ioo_real zero_lt_one]
  exact Cardinal.mk_le_of_injective (f := fun t : Ioo (0 : ℝ) 1 ↦
    (⟨t.val, t.property.1.le, t.property.2.le⟩ : I))
    (fun _ _ h ↦ Subtype.ext (congrArg (fun x : I ↦ (x : ℝ)) h))

private theorem not_countable_I : ¬Countable I := fun _ ↦
  Cardinal.aleph0_lt_continuum.not_ge (mk_I ▸ Cardinal.mk_le_aleph0)

private theorem specializes_line_even_odd (τ : ConvergentUnitSeq) (i : Option ℕ) (k : ℤ) :
    KhalimskySequenceInterval.line τ i (2 * k) ⤳
      KhalimskySequenceInterval.line τ i (2 * k + 1) := by
  rw [specializes_iff_forall_open]
  intro U hUo hU
  exact (hUo.1 τ i k hU).1

private theorem specializes_line_even_odd_right (τ : ConvergentUnitSeq) (i : Option ℕ) (k : ℤ) :
    KhalimskySequenceInterval.line τ i (2 * k + 2) ⤳
      KhalimskySequenceInterval.line τ i (2 * k + 1) := by
  rw [specializes_iff_forall_open]
  intro U hUo hU
  exact (hUo.1 τ i k hU).2

theorem mk_eq_continuum : #KhalimskySequenceInterval = 𝔠 := by
  refine le_antisymm ?_ ?_
  · have hSeq : #ConvergentUnitSeq ≤ 𝔠 := by
      have hinj : Injective (fun τ : ConvergentUnitSeq ↦ τ.seq) := by
        intro τ₁ τ₂ h
        cases τ₁ with
        | mk s₁ l₁ t₁ =>
          cases τ₂ with
          | mk s₂ l₂ t₂ =>
            dsimp only at h
            subst h
            have hl : l₁ = l₂ := tendsto_nhds_unique t₁ t₂
            subst hl
            rfl
      calc #ConvergentUnitSeq ≤ #(ℕ → I) := Cardinal.mk_le_of_injective hinj
        _ = 𝔠 ^ ℵ₀ := by
          rw [Cardinal.mk_pi, Cardinal.prod_const, Cardinal.lift_id, mk_I, Cardinal.mk_nat,
            Cardinal.lift_id]
        _ = 𝔠 := by
          rw [← Cardinal.two_power_aleph0, ← Cardinal.power_mul,
            Cardinal.mul_eq_self le_rfl]
    let f : KhalimskySequenceInterval →
        I ⊕ (ConvergentUnitSeq × Option ℕ) ⊕ (ConvergentUnitSeq × Option ℕ × ℤ)
      | .top t => Sum.inl t
      | .seq τ i => Sum.inr (Sum.inl (τ, i))
      | .line τ i k => Sum.inr (Sum.inr (τ, i, k))
    have hinj : Injective f := by
      rintro (t₁ | ⟨τ₁, i₁⟩ | ⟨τ₁, i₁, k₁⟩) (t₂ | ⟨τ₂, i₂⟩ | ⟨τ₂, i₂, k₂⟩) h <;>
        dsimp [f] at h
      · exact congrArg KhalimskySequenceInterval.top (Sum.inl.inj h)
      · cases h
      · cases h
      · cases h
      · have h1 := Sum.inl.inj (Sum.inr.inj h)
        have h2 := Prod.mk.inj h1
        rw [h2.1, h2.2]
      · cases h
      · cases h
      · cases h
      · have h1 := Sum.inr.inj (Sum.inr.inj h)
        have h2 := Prod.mk.inj h1
        have h3 := Prod.mk.inj h2.2
        rw [h2.1, h3.1, h3.2]
    have hopt : #(Option ℕ) = ℵ₀ := by
      rw [Cardinal.mk_option, Cardinal.mk_nat]
      exact Cardinal.add_eq_left le_rfl Cardinal.one_lt_aleph0.le
    have hint : #ℤ = ℵ₀ := Cardinal.mk_int
    have h1 : #(ConvergentUnitSeq × Option ℕ) ≤ 𝔠 := by
      rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, hopt]
      exact (mul_le_mul' hSeq Cardinal.aleph0_lt_continuum.le).trans_eq
        (Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le)
    have h2 : #(ConvergentUnitSeq × Option ℕ × ℤ) ≤ 𝔠 := by
      rw [Cardinal.mk_prod, Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id,
        Cardinal.lift_id, Cardinal.lift_id, hopt, hint, Cardinal.mul_eq_self le_rfl]
      exact (mul_le_mul' hSeq Cardinal.aleph0_lt_continuum.le).trans_eq
        (Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le)
    refine (Cardinal.mk_le_of_injective hinj).trans ?_
    rw [Cardinal.mk_sum, Cardinal.mk_sum, Cardinal.lift_id, Cardinal.lift_id,
      Cardinal.lift_id, Cardinal.lift_id, mk_I]
    have h12 : #(ConvergentUnitSeq × Option ℕ) + #(ConvergentUnitSeq × Option ℕ × ℤ) ≤ 𝔠 :=
      (add_le_add h1 h2).trans_eq (Cardinal.add_eq_self Cardinal.aleph0_lt_continuum.le)
    exact (add_le_add le_rfl h12).trans_eq (Cardinal.add_eq_self Cardinal.aleph0_lt_continuum.le)
  · rw [← mk_I]
    exact Cardinal.mk_le_of_injective (f := KhalimskySequenceInterval.top)
      (fun _ _ h ↦ by injection h)

theorem not_ccc :
    ¬(∀ S : Set (Set KhalimskySequenceInterval),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  intro hccc
  let pt (t : I) : KhalimskySequenceInterval :=
    KhalimskySequenceInterval.line (constSeq t) Option.none 0
  have hopen : ∀ t : I, IsOpen ({pt t} : Set KhalimskySequenceInterval) := fun t ↦ by
    refine ⟨fun τ i k hk ↦ ?_, fun _ h ↦ (by cases h), fun _ _ h ↦ (by cases h),
      fun _ h ↦ (by cases h)⟩
    have hk' := mem_singleton_iff.1 hk
    injection hk' with _ _ h0
    omega
  let S : Set (Set KhalimskySequenceInterval) := range fun t : I ↦ ({pt t} : Set _)
  have hSc : S.Countable := hccc S (by
    rintro _ ⟨t, rfl⟩; exact ⟨hopen t, singleton_nonempty _⟩) (by
    rintro _ ⟨t₁, rfl⟩ _ ⟨t₂, rfl⟩ hne
    change Disjoint _ _
    rw [Set.disjoint_left]
    rintro p hp1 hp2
    have h12 : pt t₁ = pt t₂ := (mem_singleton_iff.1 hp1).symm.trans (mem_singleton_iff.1 hp2)
    have hτ : constSeq t₁ = constSeq t₂ := by injection h12
    have ht : t₁ = t₂ := congrArg ConvergentUnitSeq.lim hτ
    exact hne (ht ▸ rfl))
  have : Countable S := hSc.to_subtype
  exact not_countable_I (Function.Injective.countable
    (f := fun t : I ↦ (⟨{pt t}, ⟨t, rfl⟩⟩ : S)) (fun a b h ↦ by
      have h1 : pt a = pt b := singleton_injective (congrArg Subtype.val h)
      have hτ : constSeq a = constSeq b := by injection h1
      exact congrArg ConvergentUnitSeq.lim hτ))

theorem not_lindelofSpace : ¬LindelofSpace KhalimskySequenceInterval := by
  intro hL
  let cov : Option I → Set KhalimskySequenceInterval
    | Option.none => {x | (∃ τ i, x = KhalimskySequenceInterval.seq τ i) ∨
        (∃ τ i k, x = KhalimskySequenceInterval.line τ i k)}
    | Option.some t => {KhalimskySequenceInterval.top t} ∪
        {x | ∃ τ i k, x = KhalimskySequenceInterval.line τ i k}
  have hco : ∀ i, IsOpen (cov i) := fun i ↦ by
    cases i with
    | none =>
      refine ⟨fun τ i k _ ↦ ⟨Or.inr ⟨τ, i, 2 * k, rfl⟩, Or.inr ⟨τ, i, 2 * k + 2, rfl⟩⟩,
        fun _ h ↦ (by rcases h with ⟨_, _, h⟩ | ⟨_, _, _, h⟩ <;> cases h),
        fun τ i _ ↦ ⟨0, fun k _ ↦ Or.inr ⟨τ, i, k, rfl⟩⟩,
        fun τ _ ↦ ⟨0, fun n _ ↦ Or.inl ⟨τ, Option.some n, rfl⟩⟩⟩
    | some t =>
      refine ⟨fun τ i k _ ↦ ⟨Or.inr ⟨τ, i, 2 * k, rfl⟩, Or.inr ⟨τ, i, 2 * k + 2, rfl⟩⟩,
        fun _ _ τ i _ ↦ ⟨0, fun k _ ↦ Or.inr ⟨τ, i, k, rfl⟩⟩,
        fun _ _ h ↦ (by rcases h with h | ⟨_, _, _, h⟩ <;> cases h),
        fun _ h ↦ (by rcases h with h | ⟨_, _, _, h⟩ <;> cases h)⟩
  have hcov : (Set.univ : Set KhalimskySequenceInterval) ⊆ ⋃ i, cov i := fun x _ ↦ by
    cases x with
    | top t => exact mem_iUnion.2 ⟨Option.some t, Or.inl rfl⟩
    | seq τ i => exact mem_iUnion.2 ⟨Option.none, Or.inl ⟨τ, i, rfl⟩⟩
    | line τ i k => exact mem_iUnion.2 ⟨Option.none, Or.inr ⟨τ, i, k, rfl⟩⟩
  obtain ⟨S, hSc, hScov⟩ :=
    (isLindelof_univ (X := KhalimskySequenceInterval)).elim_countable_subcover cov hco hcov
  have hIc : (Set.univ : Set I).Countable := by
    refine (hSc.preimage (Option.some_injective I)).mono fun t _ ↦ ?_
    obtain ⟨i, hiS, hit⟩ := mem_iUnion₂.1 (hScov (mem_univ (KhalimskySequenceInterval.top t)))
    cases i with
    | none => rcases hit with ⟨_, _, h⟩ | ⟨_, _, _, h⟩ <;> cases h
    | some s =>
      rcases hit with h | ⟨_, _, _, h⟩
      · have hts : t = s := by injection h
        exact hts ▸ hiS
      · cases h
  exact not_countable_I (countable_univ_iff.1 hIc)

theorem not_limitPointCompact :
    ¬(∀ s : Set KhalimskySequenceInterval, s.Infinite → ∃ x, AccPt x (𝓟 s)) := by
  intro h
  let pts (n : ℕ) : I := ⟨1 / ((n : ℝ) + 2), by positivity, by
    have : (1 : ℝ) ≤ (n : ℝ) + 2 := by linarith
    exact div_le_one_of_le₀ this (by positivity)⟩
  let s : Set KhalimskySequenceInterval := range fun n : ℕ ↦ KhalimskySequenceInterval.top (pts n)
  have hsinf : s.Infinite := Set.infinite_range_of_injective fun a b hab ↦ by
    have hpt : pts a = pts b := by injection hab
    have hval := congrArg Subtype.val hpt
    dsimp only [pts] at hval
    have ha : (0 : ℝ) < (a : ℝ) + 2 := by positivity
    have hb : (0 : ℝ) < (b : ℝ) + 2 := by positivity
    have : (a : ℝ) + 2 = (b : ℝ) + 2 := by
      have := (div_eq_div_iff ha.ne' hb.ne').1 hval
      linarith
    exact_mod_cast (show (a : ℝ) = (b : ℝ) by linarith)
  obtain ⟨x, hx⟩ := h s hsinf
  cases x with
  | top t =>
    let W : Set KhalimskySequenceInterval :=
      {KhalimskySequenceInterval.top t} ∪ {z | ∃ τ i k, z = KhalimskySequenceInterval.line τ i k}
    have hWo : IsOpen W :=
      ⟨fun τ i k _ ↦ ⟨Or.inr ⟨τ, i, 2 * k, rfl⟩, Or.inr ⟨τ, i, 2 * k + 2, rfl⟩⟩,
        fun _ _ τ i _ ↦ ⟨0, fun k _ ↦ Or.inr ⟨τ, i, k, rfl⟩⟩,
        fun _ _ h ↦ (by rcases h with h | ⟨_, _, _, h⟩ <;> cases h),
        fun _ h ↦ (by rcases h with h | ⟨_, _, _, h⟩ <;> cases h)⟩
    obtain ⟨y, ⟨hyW, ⟨n, rfl⟩⟩, hyne⟩ := accPt_iff_nhds.1 hx W (hWo.mem_nhds (Or.inl rfl))
    rcases hyW with h | ⟨_, _, _, h⟩
    · exact hyne h
    · cases h
  | seq τ i =>
    let W : Set KhalimskySequenceInterval :=
      {z | (∃ τ' i', z = KhalimskySequenceInterval.seq τ' i') ∨
        (∃ τ' i' k, z = KhalimskySequenceInterval.line τ' i' k)}
    have hWo : IsOpen W :=
      ⟨fun τ' i' k _ ↦ ⟨Or.inr ⟨τ', i', 2 * k, rfl⟩, Or.inr ⟨τ', i', 2 * k + 2, rfl⟩⟩,
        fun _ h ↦ (by rcases h with ⟨_, _, h⟩ | ⟨_, _, _, h⟩ <;> cases h),
        fun τ' i' _ ↦ ⟨0, fun k _ ↦ Or.inr ⟨τ', i', k, rfl⟩⟩,
        fun τ' _ ↦ ⟨0, fun n _ ↦ Or.inl ⟨τ', Option.some n, rfl⟩⟩⟩
    obtain ⟨y, ⟨hyW, ⟨n, rfl⟩⟩, _⟩ := accPt_iff_nhds.1 hx W (hWo.mem_nhds (Or.inl ⟨τ, i, rfl⟩))
    rcases hyW with ⟨_, _, h⟩ | ⟨_, _, _, h⟩ <;> cases h
  | line τ i k =>
    let W : Set KhalimskySequenceInterval :=
      {z | ∃ τ' i' m, z = KhalimskySequenceInterval.line τ' i' m}
    have hWo : IsOpen W :=
      ⟨fun τ' i' m _ ↦ ⟨⟨τ', i', 2 * m, rfl⟩, ⟨τ', i', 2 * m + 2, rfl⟩⟩,
        fun _ ⟨_, _, _, h⟩ ↦ (by cases h),
        fun _ _ ⟨_, _, _, h⟩ ↦ (by cases h),
        fun _ ⟨_, _, _, h⟩ ↦ (by cases h)⟩
    obtain ⟨y, ⟨⟨_, _, _, h⟩, ⟨n, rfl⟩⟩, _⟩ :=
      accPt_iff_nhds.1 hx W (hWo.mem_nhds ⟨τ, i, k, rfl⟩)
    cases h

theorem pseudocompactSpace : PseudocompactSpace KhalimskySequenceInterval := by
  refine ⟨fun f ↦ ?_⟩
  have hline_const : ∀ τ i (k : ℤ),
      f (KhalimskySequenceInterval.line τ i k) = f (KhalimskySequenceInterval.line τ i 0) := by
    intro τ i k
    have hstep : ∀ m : ℤ,
        f (KhalimskySequenceInterval.line τ i (m + 1)) =
          f (KhalimskySequenceInterval.line τ i m) := fun m ↦ by
      rcases Int.even_or_odd m with ⟨r, rfl⟩ | ⟨r, rfl⟩
      · rw [← two_mul]
        exact ((specializes_line_even_odd τ i r).map f.continuous).eq.symm
      · have h1 : 2 * r + 1 + 1 = 2 * r + 2 := by ring
        rw [h1]
        exact ((specializes_line_even_odd_right τ i r).map f.continuous).eq
    induction k using Int.induction_on with
    | zero => rfl
    | succ n ih => exact (hstep n).trans ih
    | pred n ih =>
      have h1 := hstep (-(n : ℤ) - 1)
      rw [show -(n : ℤ) - 1 + 1 = -(n : ℤ) by ring] at h1
      exact h1.symm.trans ih
  have htop_eq : ∀ τ i,
      f (KhalimskySequenceInterval.top (τ.eval i)) = f (KhalimskySequenceInterval.line τ i 0) := by
    intro τ i
    have htend : Tendsto (fun n : ℕ ↦ KhalimskySequenceInterval.line τ i (n : ℤ)) atTop
        (𝓝 (KhalimskySequenceInterval.top (τ.eval i))) := by
      rw [tendsto_atTop_nhds]
      intro U hUt hUo
      obtain ⟨K, hK⟩ := hUo.2.1 (τ.eval i) hUt τ i rfl
      exact ⟨2 * K, fun n hn ↦ hK n (by exact_mod_cast hn)⟩
    have hftend : Tendsto (fun n : ℕ ↦ f (KhalimskySequenceInterval.line τ i (n : ℤ))) atTop
        (𝓝 (f (KhalimskySequenceInterval.top (τ.eval i)))) :=
      (f.continuous.tendsto _).comp htend
    have hconst : (fun n : ℕ ↦ f (KhalimskySequenceInterval.line τ i (n : ℤ))) =
        fun _ ↦ f (KhalimskySequenceInterval.line τ i 0) := funext fun n ↦ hline_const τ i n
    rw [hconst] at hftend
    exact tendsto_nhds_unique hftend tendsto_const_nhds
  have hseq_eq : ∀ τ i,
      f (KhalimskySequenceInterval.seq τ i) = f (KhalimskySequenceInterval.line τ i 0) := by
    intro τ i
    have htend : Tendsto (fun n : ℕ ↦ KhalimskySequenceInterval.line τ i (-(n : ℤ))) atTop
        (𝓝 (KhalimskySequenceInterval.seq τ i)) := by
      rw [tendsto_atTop_nhds]
      intro U hUs hUo
      obtain ⟨K, hK⟩ := hUo.2.2.1 τ i hUs
      exact ⟨2 * K, fun n hn ↦ hK (-(n : ℤ)) (by omega)⟩
    have hftend : Tendsto (fun n : ℕ ↦ f (KhalimskySequenceInterval.line τ i (-(n : ℤ)))) atTop
        (𝓝 (f (KhalimskySequenceInterval.seq τ i))) :=
      (f.continuous.tendsto _).comp htend
    have hconst : (fun n : ℕ ↦ f (KhalimskySequenceInterval.line τ i (-(n : ℤ)))) =
        fun _ ↦ f (KhalimskySequenceInterval.line τ i 0) := funext fun n ↦ hline_const τ i (-n)
    rw [hconst] at hftend
    exact tendsto_nhds_unique hftend tendsto_const_nhds
  let g : I → ℝ := fun t ↦ f (KhalimskySequenceInterval.top t)
  have hfeq : ∀ x : KhalimskySequenceInterval, f x = g (KhalimskySequenceInterval.proj x) := by
    intro x
    cases x with
    | top t => rfl
    | seq τ i => exact (hseq_eq τ i).trans (htop_eq τ i).symm
    | line τ i k => exact (hline_const τ i k).trans (htop_eq τ i).symm
  have hgseq : SeqContinuous g := by
    intro u t hut
    let τ : ConvergentUnitSeq := ⟨u, t, hut⟩
    have htend : Tendsto (fun n : ℕ ↦ KhalimskySequenceInterval.seq τ (Option.some n)) atTop
        (𝓝 (KhalimskySequenceInterval.seq τ Option.none)) := by
      rw [tendsto_atTop_nhds]
      intro U hU hUo
      exact hUo.2.2.2 τ hU
    have hftend : Tendsto (fun n : ℕ ↦ f (KhalimskySequenceInterval.seq τ (Option.some n))) atTop
        (𝓝 (f (KhalimskySequenceInterval.seq τ Option.none))) :=
      (f.continuous.tendsto _).comp htend
    have h1 : (fun n : ℕ ↦ f (KhalimskySequenceInterval.seq τ (Option.some n))) = g ∘ u :=
      funext fun n ↦ hfeq _
    rw [h1, hfeq] at hftend
    exact hftend
  have hgc : Continuous g := hgseq.continuous
  have hcomp : IsCompact (range g) := isCompact_univ.image hgc |> fun h ↦ by rwa [image_univ] at h
  have hrange : range f = range g := by
    ext r
    constructor
    · rintro ⟨x, rfl⟩; exact ⟨KhalimskySequenceInterval.proj x, (hfeq x).symm⟩
    · rintro ⟨t, rfl⟩; exact ⟨KhalimskySequenceInterval.top t, rfl⟩
  rw [hrange]
  exact ⟨hcomp.bddAbove, hcomp.bddBelow⟩

theorem not_anticompactSpace : ¬AnticompactSpace KhalimskySequenceInterval := by
  intro h
  let τ₀ := constSeq 0
  let K : Set KhalimskySequenceInterval :=
    insert (KhalimskySequenceInterval.seq τ₀ (Option.some 0))
      (range fun n : ℕ ↦ KhalimskySequenceInterval.line τ₀ (Option.some 0) (-(n : ℤ)))
  have hKc : IsCompact K := by
    refine isCompact_iff_finite_subcover.2 fun {ι} U hUo hcov ↦ ?_
    obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 (hcov (Or.inl rfl))
    obtain ⟨M, hM⟩ := (hUo i₀).2.2.1 τ₀ (Option.some 0) hi₀
    have hcovn : ∀ n : ℕ, ∃ i : ι,
        KhalimskySequenceInterval.line τ₀ (Option.some 0) (-(n : ℤ)) ∈ U i := fun n ↦
      mem_iUnion.1 (hcov (Or.inr ⟨n, rfl⟩))
    choose f hf using hcovn
    classical
    refine ⟨insert i₀ ((Finset.range (2 * M)).image f), fun x hx ↦ ?_⟩
    rcases hx with rfl | ⟨n, rfl⟩
    · exact mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self _ _, hi₀⟩
    · by_cases hn : n < 2 * M
      · exact mem_iUnion₂.2 ⟨f n, Finset.mem_insert_of_mem (Finset.mem_image_of_mem f
          (Finset.mem_range.2 hn)), hf n⟩
      · exact mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self _ _, hM (-(n : ℤ)) (by omega)⟩
  have hfin := h.finite_of_isCompact K hKc
  have hinf : (range fun n : ℕ ↦
      KhalimskySequenceInterval.line τ₀ (Option.some 0) (-(n : ℤ))).Infinite :=
    Set.infinite_range_of_injective fun a b hab ↦ by
      injection hab with _ _ hk
      omega
  exact hinf (hfin.subset (subset_insert _ _))

theorem sequentialSpace : SequentialSpace KhalimskySequenceInterval := by
  refine ⟨fun s hs ↦ isOpen_compl_iff.1 ?_⟩
  refine ⟨fun τ i k hk ↦ ?_, fun t ht τ i heval ↦ ?_, fun τ i hi ↦ ?_, fun τ hτ ↦ ?_⟩
  · refine ⟨fun hmem ↦ hk (hs (fun _ ↦ hmem) ?_), fun hmem ↦ hk (hs (fun _ ↦ hmem) ?_)⟩
    · exact tendsto_const_nhds.mono_right (specializes_line_even_odd τ i k)
    · exact tendsto_const_nhds.mono_right (specializes_line_even_odd_right τ i k)
  · by_contra hnot
    push Not at hnot
    choose k hkge hks using hnot
    apply ht
    refine hs (fun n ↦ not_not.1 (hks n)) ?_
    rw [tendsto_atTop_nhds]
    intro U hUt hUo
    obtain ⟨M, hM⟩ := hUo.2.1 t hUt τ i heval
    exact ⟨M, fun n hn ↦ hM (k n) (by have := hkge n; omega)⟩
  · by_contra hnot
    push Not at hnot
    choose k hkle hks using hnot
    apply hi
    refine hs (fun n ↦ not_not.1 (hks n)) ?_
    rw [tendsto_atTop_nhds]
    intro U hUs hUo
    obtain ⟨M, hM⟩ := hUo.2.2.1 τ i hUs
    exact ⟨M, fun n hn ↦ hM (k n) (by have := hkle n; omega)⟩
  · by_contra hnot
    push Not at hnot
    choose m hmge hms using hnot
    apply hτ
    refine hs (fun n ↦ not_not.1 (hms n)) ?_
    rw [tendsto_atTop_nhds]
    intro U hU hUo
    obtain ⟨N, hN⟩ := hUo.2.2.2 τ hU
    exact ⟨N, fun n hn ↦ hN (m n) (hn.trans (hmge n))⟩

theorem not_frechetUrysohnSpace : ¬FrechetUrysohnSpace KhalimskySequenceInterval := by
  intro h
  let τ₀ := constSeq 0
  let A : Set KhalimskySequenceInterval :=
    {x | ∃ n k : ℕ, x = KhalimskySequenceInterval.line τ₀ (Option.some n) (-(2 * (k : ℤ)))}
  have hcl : KhalimskySequenceInterval.seq τ₀ Option.none ∈ closure A := by
    rw [mem_closure_iff]
    intro U hUo h0U
    obtain ⟨N, hN⟩ := hUo.2.2.2 τ₀ h0U
    obtain ⟨K, hK⟩ := hUo.2.2.1 τ₀ (Option.some N) (hN N le_rfl)
    exact ⟨KhalimskySequenceInterval.line τ₀ (Option.some N) (-(2 * (K : ℤ))),
      hK _ le_rfl, N, K, rfl⟩
  obtain ⟨u, huA, hutend⟩ := (@seqClosure_eq_closure _ _ h A) ▸ hcl
  choose n k hu_eq using huA
  classical
  by_cases hfin : (range n).Finite
  · let N := hfin.toFinset.sup id + 1
    let U : Set KhalimskySequenceInterval :=
      {KhalimskySequenceInterval.seq τ₀ Option.none} ∪
        {x | ∃ m ≥ N, x = KhalimskySequenceInterval.seq τ₀ (Option.some m)} ∪
        {x | ∃ z : ℤ, x = KhalimskySequenceInterval.line τ₀ Option.none z} ∪
        {x | ∃ m ≥ N, ∃ z : ℤ, x = KhalimskySequenceInterval.line τ₀ (Option.some m) z}
    have hUo : IsOpen U := by
      refine ⟨fun τ i z hz ↦ ?_, fun _ h ↦ ?_, fun τ i hi ↦ ?_, fun τ hτ ↦ ?_⟩
      · rcases hz with ((h | ⟨_, _, h⟩) | ⟨_, h⟩) | ⟨m, hmN, _, h⟩
        · cases h
        · cases h
        · injection h with hτ hi' _
          subst hτ; subst hi'
          exact ⟨Or.inl (Or.inr ⟨2 * z, rfl⟩), Or.inl (Or.inr ⟨2 * z + 2, rfl⟩)⟩
        · injection h with hτ hi' _
          subst hτ; subst hi'
          exact ⟨Or.inr ⟨m, hmN, 2 * z, rfl⟩, Or.inr ⟨m, hmN, 2 * z + 2, rfl⟩⟩
      · rcases h with ((h | ⟨_, _, h⟩) | ⟨_, h⟩) | ⟨_, _, _, h⟩ <;> cases h
      · rcases hi with ((h | ⟨m, hmN, h⟩) | ⟨_, h⟩) | ⟨_, _, _, h⟩
        · injection h with hτ hi'
          subst hτ; subst hi'
          exact ⟨0, fun z _ ↦ Or.inl (Or.inr ⟨z, rfl⟩)⟩
        · injection h with hτ hi'
          subst hτ; subst hi'
          exact ⟨0, fun z _ ↦ Or.inr ⟨m, hmN, z, rfl⟩⟩
        · cases h
        · cases h
      · rcases hτ with ((h | ⟨_, _, h⟩) | ⟨_, h⟩) | ⟨_, _, _, h⟩
        · injection h with hτ
          subst hτ
          exact ⟨N, fun m hmN ↦ Or.inl (Or.inl (Or.inr ⟨m, hmN, rfl⟩))⟩
        · injection h with _ h'
          cases h'
        · cases h
        · cases h
    obtain ⟨J, hJ⟩ := (tendsto_atTop_nhds.1 hutend) U (Or.inl (Or.inl (Or.inl rfl))) hUo
    have hmem := hJ J le_rfl
    rw [hu_eq J] at hmem
    rcases hmem with ((h | ⟨_, _, h⟩) | ⟨_, h⟩) | ⟨m, hmN, _, h⟩
    · cases h
    · cases h
    · injection h with _ h'; cases h'
    · injection h with _ h' _
      have hnm : n J = m := Option.some.inj h'
      have hle : n J ≤ hfin.toFinset.sup id :=
        Finset.le_sup (f := id) (hfin.mem_toFinset.2 ⟨J, rfl⟩)
      omega
  · -- `range n` is infinite: for each `m ∈ range n`, pick the first `j` with `n j = m`
    -- and exclude `u j` by setting the left tail at `m` strictly below `-2 * k j`.
    let K (m : ℕ) : ℕ := if hm : ∃ j, n j = m then k (Nat.find hm) + 1 else 0
    let U : Set KhalimskySequenceInterval :=
      {x | (∃ i, x = KhalimskySequenceInterval.seq τ₀ i) ∨
        (∃ z : ℤ, x = KhalimskySequenceInterval.line τ₀ Option.none z) ∨
        (∃ m : ℕ, ∃ z : ℤ, x = KhalimskySequenceInterval.line τ₀ (Option.some m) z ∧
          z ≤ -(2 * (K m : ℤ)))}
    have hUo : IsOpen U := by
      refine ⟨fun τ i z hz ↦ ?_, fun _ h ↦ ?_, fun τ i hi ↦ ?_, fun τ hτ ↦ ?_⟩
      · rcases hz with ⟨_, h⟩ | ⟨_, h⟩ | ⟨m, z', h, hz'⟩
        · cases h
        · injection h with hτ hi' _
          subst hτ; subst hi'
          exact ⟨Or.inr (Or.inl ⟨2 * z, rfl⟩), Or.inr (Or.inl ⟨2 * z + 2, rfl⟩)⟩
        · injection h with hτ hi' hz''
          subst hτ; subst hi'
          exact ⟨Or.inr (Or.inr ⟨m, 2 * z, rfl, by omega⟩),
            Or.inr (Or.inr ⟨m, 2 * z + 2, rfl, by omega⟩)⟩
      · rcases h with ⟨_, h⟩ | ⟨_, h⟩ | ⟨_, _, h, -⟩ <;> cases h
      · rcases hi with ⟨i', h⟩ | ⟨_, h⟩ | ⟨_, _, h, -⟩
        · injection h with hτ hi'
          subst hτ; subst hi'
          cases i with
          | none => exact ⟨0, fun z _ ↦ Or.inr (Or.inl ⟨z, rfl⟩)⟩
          | some m => exact ⟨K m, fun z hz ↦ Or.inr (Or.inr ⟨m, z, rfl, hz⟩)⟩
        · cases h
        · cases h
      · rcases hτ with ⟨_, h⟩ | ⟨_, h⟩ | ⟨_, _, h, -⟩
        · injection h with hτ _
          subst hτ
          exact ⟨0, fun m _ ↦ Or.inl ⟨Option.some m, rfl⟩⟩
        · cases h
        · cases h
    obtain ⟨J, hJ⟩ := (tendsto_atTop_nhds.1 hutend) U (Or.inl ⟨Option.none, rfl⟩) hUo
    have hex_m : ∃ m ∈ range n, m ∉ (Finset.range J).image n := by
      by_contra hall
      push Not at hall
      exact hfin (((Finset.range J).image n).finite_toSet.subset hall)
    obtain ⟨m, hm_range, hm_not⟩ := hex_m
    let j₀ := Nat.find hm_range
    have hj₀_eq : n j₀ = m := Nat.find_spec hm_range
    have hj₀_ge : J ≤ j₀ := by
      by_contra hlt
      exact hm_not (Finset.mem_image.2 ⟨j₀, Finset.mem_range.2 (not_le.1 hlt), hj₀_eq⟩)
    have hmem := hJ j₀ hj₀_ge
    rw [hu_eq j₀] at hmem
    rcases hmem with ⟨_, h⟩ | ⟨_, h⟩ | ⟨m', z', h, hz'⟩
    · cases h
    · injection h with _ h' _; cases h'
    · injection h with _ h' hz''
      have hm' : m' = m := (Option.some.inj h').symm.trans hj₀_eq
      subst m'
      have hKm : K m = k j₀ + 1 := by
        dsimp only [K]
        split_ifs with hm
        · rfl
        · exact (hm hm_range).elim
      omega

/-- Every compact set in `KhalimskySequenceInterval` meets only finitely many lines `L(τ, i)`. -/
private theorem finite_lines_of_isCompact {K : Set KhalimskySequenceInterval} (hK : IsCompact K) :
    ({p : ConvergentUnitSeq × Option ℕ |
      ∃ z : ℤ, KhalimskySequenceInterval.line p.1 p.2 z ∈ K}).Finite := by
  classical
  let M : Set (ConvergentUnitSeq × Option ℕ) :=
    {p | ∃ z : ℤ, KhalimskySequenceInterval.line p.1 p.2 z ∈ K}
  let witness (p : ConvergentUnitSeq × Option ℕ) : ℤ :=
    if h : p ∈ M then Classical.choose h else 0
  let Kpos (p : ConvergentUnitSeq × Option ℕ) : ℕ := Int.natAbs (witness p) + 1
  let Kneg (p : ConvergentUnitSeq × Option ℕ) : ℕ := Int.natAbs (witness p) + 1
  let cov : I ⊕ ConvergentUnitSeq ⊕ (ConvergentUnitSeq × Option ℕ × ℤ) →
      Set KhalimskySequenceInterval
    | Sum.inl t => {KhalimskySequenceInterval.top t} ∪
        {x | ∃ τ i z, x = KhalimskySequenceInterval.line τ i z ∧ τ.eval i = t ∧
          2 * (Kpos (τ, i) : ℤ) ≤ z}
    | Sum.inr (Sum.inl τ) =>
        {x | (∃ i, x = KhalimskySequenceInterval.seq τ i) ∨
          (∃ i z, x = KhalimskySequenceInterval.line τ i z ∧ z ≤ -(2 * (Kneg (τ, i) : ℤ)))}
    | Sum.inr (Sum.inr (τ, i, k)) =>
        {KhalimskySequenceInterval.line τ i (2 * k),
         KhalimskySequenceInterval.line τ i (2 * k + 1),
         KhalimskySequenceInterval.line τ i (2 * k + 2)}
  have hco : ∀ idx, IsOpen (cov idx) := fun idx ↦ by
    rcases idx with t | τ | ⟨τ, i, k⟩
    · refine ⟨fun τ i z hz ↦ ?_, fun t' ht' τ i heval ↦ ?_,
        fun _ _ h ↦ (by rcases h with h | ⟨_, _, _, h, -⟩ <;> cases h),
        fun _ h ↦ (by rcases h with h | ⟨_, _, _, h, -⟩ <;> cases h)⟩
      · rcases hz with h | ⟨τ', i', z', h, heval, hge⟩
        · cases h
        · injection h with hτ hi hz'
          subst hτ; subst hi
          exact ⟨Or.inr ⟨τ, i, 2 * z, rfl, heval, by omega⟩,
            Or.inr ⟨τ, i, 2 * z + 2, rfl, heval, by omega⟩⟩
      · rcases ht' with h | ⟨_, _, _, h, -⟩
        · have ht'' : t' = t := by injection h
          subst ht''
          exact ⟨Kpos (τ, i), fun z hz ↦ Or.inr ⟨τ, i, z, rfl, heval, hz⟩⟩
        · cases h
    · refine ⟨fun τ' i z hz ↦ ?_, fun _ h ↦ (by rcases h with ⟨_, h⟩ | ⟨_, _, h, -⟩ <;> cases h),
        fun τ' i hi ↦ ?_, fun τ' hτ' ↦ ?_⟩
      · rcases hz with ⟨_, h⟩ | ⟨i', z', h, hle⟩
        · cases h
        · injection h with hτ hi hz'
          subst hτ; subst hi
          exact ⟨Or.inr ⟨i, 2 * z, rfl, by omega⟩, Or.inr ⟨i, 2 * z + 2, rfl, by omega⟩⟩
      · rcases hi with ⟨i', h⟩ | ⟨_, _, h, -⟩
        · injection h with hτ _
          subst hτ
          exact ⟨Kneg (τ', i), fun z hz ↦ Or.inr ⟨i, z, rfl, hz⟩⟩
        · cases h
      · rcases hτ' with ⟨_, h⟩ | ⟨_, _, h, -⟩
        · injection h with hτ _
          subst hτ
          exact ⟨0, fun n _ ↦ Or.inl ⟨Option.some n, rfl⟩⟩
        · cases h
    · refine ⟨fun τ' i' m hm ↦ ?_,
        fun _ h ↦ (by rcases h with h | h | h <;> cases h),
        fun _ _ h ↦ (by rcases h with h | h | h <;> cases h),
        fun _ h ↦ (by rcases h with h | h | h <;> cases h)⟩
      rcases hm with h | h | h
      · injection h with _ _ h'; omega
      · injection h with hτ hi hm'
        subst hτ; subst hi
        have hmk : m = k := by omega
        subst hmk
        exact ⟨Or.inl rfl, Or.inr (Or.inr rfl)⟩
      · injection h with _ _ h'; omega
  obtain ⟨F, hF⟩ := hK.elim_finite_subcover cov hco (fun x _ ↦ by
    cases x with
    | top t => exact mem_iUnion.2 ⟨Sum.inl t, Or.inl rfl⟩
    | seq τ i => exact mem_iUnion.2 ⟨Sum.inr (Sum.inl τ), Or.inl ⟨i, rfl⟩⟩
    | line τ i z =>
      rcases Int.even_or_odd z with ⟨k, rfl⟩ | ⟨k, rfl⟩
      · exact mem_iUnion.2 ⟨Sum.inr (Sum.inr (τ, i, k)), Or.inl (by rw [two_mul])⟩
      · exact mem_iUnion.2 ⟨Sum.inr (Sum.inr (τ, i, k)), Or.inr (Or.inl rfl)⟩)
  let Fpairs : Finset (ConvergentUnitSeq × Option ℕ) := F.biUnion fun idx ↦ match idx with
    | Sum.inl _ => ∅
    | Sum.inr (Sum.inl _) => ∅
    | Sum.inr (Sum.inr (τ, i, _)) => {(τ, i)}
  refine Fpairs.finite_toSet.subset fun p hp ↦ ?_
  have hwK : KhalimskySequenceInterval.line p.1 p.2 (witness p) ∈ K := by
    have hpM : p ∈ M := hp
    simp only [witness, hpM, ↓reduceDIte]
    exact Classical.choose_spec hpM
  obtain ⟨idx, hidxF, hmem⟩ := mem_iUnion₂.1 (hF hwK)
  rcases idx with t | τ | ⟨τ, i, k⟩
  · rcases hmem with h | ⟨τ', i', z', h, _, hge⟩
    · cases h
    · injection h with hτ hi hz
      have hp' : (τ', i') = p := Prod.ext hτ.symm hi.symm
      subst hp'
      have : (witness (τ', i')) < 2 * (Kpos (τ', i') : ℤ) := by
        dsimp only [Int.natCast_add, Int.cast_ofNat_Int, Kpos]; omega
      omega
  · rcases hmem with ⟨_, h⟩ | ⟨i', z', h, hle⟩
    · cases h
    · injection h with hτ hi hz
      have hp' : (τ, i') = p := Prod.ext hτ.symm hi.symm
      subst hp'
      have : -(2 * (Kneg (τ, i') : ℤ)) < witness (τ, i') := by
        dsimp only [Int.natCast_add, Int.cast_ofNat_Int, Kneg]; omega
      omega
  · have hp_eq : p = (τ, i) := by
      rcases hmem with h | h | h <;> (injection h with hτ hi _; exact Prod.ext hτ hi)
    rw [hp_eq]
    exact Finset.mem_coe.2 (Finset.mem_biUnion.2 ⟨Sum.inr (Sum.inr (τ, i, k)), hidxF,
      Finset.mem_singleton_self _⟩)

/-- If `K` is compact and `top (τ.eval i) ∉ K`, then `K` is bounded above on the line `L(τ, i)`. -/
private theorem line_bddAbove_of_isCompact {K : Set KhalimskySequenceInterval} (hK : IsCompact K)
    (τ : ConvergentUnitSeq) (i : Option ℕ) (hno : KhalimskySequenceInterval.top (τ.eval i) ∉ K) :
    ∃ M : ℤ, ∀ z : ℤ, KhalimskySequenceInterval.line τ i z ∈ K → z ≤ M := by
  classical
  let cov : Option ℕ → Set KhalimskySequenceInterval
    | Option.none => {x | (∃ t, t ≠ τ.eval i ∧ x = KhalimskySequenceInterval.top t) ∨
        (∃ τ' i', x = KhalimskySequenceInterval.seq τ' i') ∨
        (∃ τ' i' z, (τ', i') ≠ (τ, i) ∧ x = KhalimskySequenceInterval.line τ' i' z) ∨
        (∃ z : ℤ, x = KhalimskySequenceInterval.line τ i z ∧ z ≤ 0)}
    | Option.some m => {x | ∃ z : ℤ, x = KhalimskySequenceInterval.line τ i z ∧ z ≤ 2 * (m : ℤ)}
  have hco : ∀ idx, IsOpen (cov idx) := fun idx ↦ by
    cases idx with
    | none =>
      refine ⟨fun τ' i' k hk ↦ ?_, fun t ht τ' i' heval ↦ ?_,
        fun τ' i' _ ↦ ?_, fun τ' _ ↦ ⟨0, fun n _ ↦ Or.inr (Or.inl ⟨τ', Option.some n, rfl⟩)⟩⟩
      · rcases hk with ⟨_, _, h⟩ | ⟨_, _, h⟩ | ⟨_, _, _, hne, h⟩ | ⟨z, h, hz⟩
        · cases h
        · cases h
        · injection h with hτ hi _
          subst hτ; subst hi
          exact ⟨Or.inr (Or.inr (Or.inl ⟨τ', i', 2 * k, hne, rfl⟩)),
            Or.inr (Or.inr (Or.inl ⟨τ', i', 2 * k + 2, hne, rfl⟩))⟩
        · injection h with hτ hi hz'
          subst hτ; subst hi
          exact ⟨Or.inr (Or.inr (Or.inr ⟨2 * k, rfl, by omega⟩)),
            Or.inr (Or.inr (Or.inr ⟨2 * k + 2, rfl, by omega⟩))⟩
      · rcases ht with ⟨t', hne, h⟩ | ⟨_, _, h⟩ | ⟨_, _, _, _, h⟩ | ⟨_, h, _⟩
        · have htt' : t = t' := by injection h
          have hpne : (τ', i') ≠ (τ, i) := fun hp ↦ by
            have h1 := Prod.mk.inj hp
            exact hne (htt' ▸ heval.symm.trans (by rw [h1.1, h1.2]))
          exact ⟨0, fun z _ ↦ Or.inr (Or.inr (Or.inl ⟨τ', i', z, hpne, rfl⟩))⟩
        · cases h
        · cases h
        · cases h
      · by_cases hp : (τ', i') = (τ, i)
        · have h1 := Prod.mk.inj hp
          rcases h1 with ⟨rfl, rfl⟩
          exact ⟨0, fun z hz ↦ Or.inr (Or.inr (Or.inr ⟨z, rfl, by omega⟩))⟩
        · exact ⟨0, fun z _ ↦ Or.inr (Or.inr (Or.inl ⟨τ', i', z, hp, rfl⟩))⟩
    | some m =>
      refine ⟨fun τ' i' k ⟨z, h, hz⟩ ↦ ?_,
        fun _ ⟨_, h, _⟩ ↦ (by cases h),
        fun _ _ ⟨_, h, _⟩ ↦ (by cases h),
        fun _ ⟨_, h, _⟩ ↦ (by cases h)⟩
      injection h with hτ hi hz'
      subst hτ; subst hi
      exact ⟨⟨2 * k, rfl, by omega⟩, ⟨2 * k + 2, rfl, by omega⟩⟩
  obtain ⟨F, hF⟩ := hK.elim_finite_subcover cov hco (fun x hxK ↦ by
    cases x with
    | top t =>
      by_cases ht : t = τ.eval i
      · exact (hno (ht ▸ hxK)).elim
      · exact mem_iUnion.2 ⟨Option.none, Or.inl ⟨t, ht, rfl⟩⟩
    | seq τ' i' => exact mem_iUnion.2 ⟨Option.none, Or.inr (Or.inl ⟨τ', i', rfl⟩)⟩
    | line τ' i' z =>
      by_cases hp : (τ', i') = (τ, i)
      · have h1 := Prod.mk.inj hp
        rcases h1 with ⟨rfl, rfl⟩
        exact mem_iUnion.2 ⟨Option.some (Int.natAbs z), z, rfl, by omega⟩
      · exact mem_iUnion.2 ⟨Option.none, Or.inr (Or.inr (Or.inl ⟨τ', i', z, hp, rfl⟩))⟩)
  let M : ℕ := F.sup fun idx ↦ idx.getD 0
  refine ⟨2 * (M : ℤ), fun z hzK ↦ ?_⟩
  obtain ⟨idx, hidxF, hmem⟩ := mem_iUnion₂.1 (hF hzK)
  cases idx with
  | none =>
    rcases hmem with ⟨_, _, h⟩ | ⟨_, _, h⟩ | ⟨_, _, _, hne, h⟩ | ⟨z', h, hz'⟩
    · cases h
    · cases h
    · injection h with hτ hi _
      exact (hne (Prod.ext hτ.symm hi.symm)).elim
    · injection h with _ _ hz''; omega
  | some m =>
    obtain ⟨z', h, hz'⟩ := hmem
    injection h with _ _ hz''
    have hm : m ≤ M := Finset.le_sup (f := fun idx : Option ℕ ↦ idx.getD 0) hidxF
    omega

/-- If `K` is compact and `seq τ i ∉ K`, then `K` is bounded below on the line `L(τ, i)`. -/
private theorem line_bddBelow_of_isCompact {K : Set KhalimskySequenceInterval} (hK : IsCompact K)
    (τ : ConvergentUnitSeq) (i : Option ℕ) (hno : KhalimskySequenceInterval.seq τ i ∉ K) :
    ∃ M : ℤ, ∀ z : ℤ, KhalimskySequenceInterval.line τ i z ∈ K → M ≤ z := by
  classical
  let cov : Option ℕ → Set KhalimskySequenceInterval
    | Option.none => {x | (∃ t, x = KhalimskySequenceInterval.top t) ∨
        (∃ τ' i', (τ', i') ≠ (τ, i) ∧ x = KhalimskySequenceInterval.seq τ' i') ∨
        (∃ τ' i' z, (τ', i') ≠ (τ, i) ∧ x = KhalimskySequenceInterval.line τ' i' z) ∨
        (∃ z : ℤ, x = KhalimskySequenceInterval.line τ i z ∧ 0 ≤ z)}
    | Option.some m => {x | ∃ z : ℤ, x = KhalimskySequenceInterval.line τ i z ∧ -(2 * (m : ℤ)) ≤ z}
  have hco : ∀ idx, IsOpen (cov idx) := fun idx ↦ by
    cases idx with
    | none =>
      refine ⟨fun τ' i' k hk ↦ ?_, fun t _ τ' i' _ ↦ ?_,
        fun τ' i' hi' ↦ ?_, fun τ' hτ' ↦ ?_⟩
      · rcases hk with ⟨_, h⟩ | ⟨_, _, _, h⟩ | ⟨_, _, _, hne, h⟩ | ⟨z, h, hz⟩
        · cases h
        · cases h
        · injection h with hτ hi _
          subst hτ; subst hi
          exact ⟨Or.inr (Or.inr (Or.inl ⟨τ', i', 2 * k, hne, rfl⟩)),
            Or.inr (Or.inr (Or.inl ⟨τ', i', 2 * k + 2, hne, rfl⟩))⟩
        · injection h with hτ hi hz'
          subst hτ; subst hi
          exact ⟨Or.inr (Or.inr (Or.inr ⟨2 * k, rfl, by omega⟩)),
            Or.inr (Or.inr (Or.inr ⟨2 * k + 2, rfl, by omega⟩))⟩
      · by_cases hp : (τ', i') = (τ, i)
        · have h1 := Prod.mk.inj hp
          rcases h1 with ⟨rfl, rfl⟩
          exact ⟨0, fun z hz ↦ Or.inr (Or.inr (Or.inr ⟨z, rfl, by omega⟩))⟩
        · exact ⟨0, fun z _ ↦ Or.inr (Or.inr (Or.inl ⟨τ', i', z, hp, rfl⟩))⟩
      · rcases hi' with ⟨_, h⟩ | ⟨_, _, hne, h⟩ | ⟨_, _, _, _, h⟩ | ⟨_, h, _⟩
        · cases h
        · injection h with hτ hi
          subst hτ; subst hi
          exact ⟨0, fun z _ ↦ Or.inr (Or.inr (Or.inl ⟨τ', i', z, hne, rfl⟩))⟩
        · cases h
        · cases h
      · rcases hτ' with ⟨_, h⟩ | ⟨_, _, _, h⟩ | ⟨_, _, _, _, h⟩ | ⟨_, h, _⟩
        · cases h
        · injection h with hτ _
          subst hτ
          cases i with
          | none =>
            exact ⟨0, fun n _ ↦ Or.inr (Or.inl ⟨τ', Option.some n,
              fun hp ↦ (by cases (Prod.mk.inj hp).2), rfl⟩)⟩
          | some n₀ =>
            exact ⟨n₀ + 1, fun n hn ↦ Or.inr (Or.inl ⟨τ', Option.some n,
              fun hp ↦ (by have := Option.some.inj (Prod.mk.inj hp).2; omega), rfl⟩)⟩
        · cases h
        · cases h
    | some m =>
      refine ⟨fun τ' i' k ⟨z, h, hz⟩ ↦ ?_,
        fun _ ⟨_, h, _⟩ ↦ (by cases h),
        fun _ _ ⟨_, h, _⟩ ↦ (by cases h),
        fun _ ⟨_, h, _⟩ ↦ (by cases h)⟩
      injection h with hτ hi hz'
      subst hτ; subst hi
      exact ⟨⟨2 * k, rfl, by omega⟩, ⟨2 * k + 2, rfl, by omega⟩⟩
  obtain ⟨F, hF⟩ := hK.elim_finite_subcover cov hco (fun x hxK ↦ by
    cases x with
    | top t => exact mem_iUnion.2 ⟨Option.none, Or.inl ⟨t, rfl⟩⟩
    | seq τ' i' =>
      by_cases hp : (τ', i') = (τ, i)
      · have h1 := Prod.mk.inj hp
        rcases h1 with ⟨rfl, rfl⟩
        exact (hno hxK).elim
      · exact mem_iUnion.2 ⟨Option.none, Or.inr (Or.inl ⟨τ', i', hp, rfl⟩)⟩
    | line τ' i' z =>
      by_cases hp : (τ', i') = (τ, i)
      · have h1 := Prod.mk.inj hp
        rcases h1 with ⟨rfl, rfl⟩
        exact mem_iUnion.2 ⟨Option.some (Int.natAbs z), z, rfl, by omega⟩
      · exact mem_iUnion.2 ⟨Option.none, Or.inr (Or.inr (Or.inl ⟨τ', i', z, hp, rfl⟩))⟩)
  let M : ℕ := F.sup fun idx ↦ idx.getD 0
  refine ⟨-(2 * (M : ℤ)), fun z hzK ↦ ?_⟩
  obtain ⟨idx, hidxF, hmem⟩ := mem_iUnion₂.1 (hF hzK)
  cases idx with
  | none =>
    rcases hmem with ⟨_, h⟩ | ⟨_, _, _, h⟩ | ⟨_, _, _, hne, h⟩ | ⟨z', h, hz'⟩
    · cases h
    · cases h
    · injection h with hτ hi _
      exact (hne (Prod.ext hτ.symm hi.symm)).elim
    · injection h with _ _ hz''; omega
  | some m =>
    obtain ⟨z', h, hz'⟩ := hmem
    injection h with _ _ hz''
    have hm : m ≤ M := Finset.le_sup (f := fun idx : Option ℕ ↦ idx.getD 0) hidxF
    omega

/-- In `KhalimskySequenceInterval`, `{t | top t ∈ K}` is finite for every compact `K`. -/
private theorem finite_top_of_isCompact {K : Set KhalimskySequenceInterval} (hK : IsCompact K) :
    {t : I | KhalimskySequenceInterval.top t ∈ K}.Finite := by
  classical
  let cov : Option I → Set KhalimskySequenceInterval
    | Option.none => {x | (∃ τ i, x = KhalimskySequenceInterval.seq τ i) ∨
        (∃ τ i k, x = KhalimskySequenceInterval.line τ i k)}
    | Option.some t => {KhalimskySequenceInterval.top t} ∪
        {x | ∃ τ i k, x = KhalimskySequenceInterval.line τ i k}
  have hco : ∀ idx, IsOpen (cov idx) := fun idx ↦ by
    cases idx with
    | none =>
      exact ⟨fun τ i k _ ↦ ⟨Or.inr ⟨τ, i, 2 * k, rfl⟩, Or.inr ⟨τ, i, 2 * k + 2, rfl⟩⟩,
        fun _ h ↦ (by rcases h with ⟨_, _, h⟩ | ⟨_, _, _, h⟩ <;> cases h),
        fun τ i _ ↦ ⟨0, fun k _ ↦ Or.inr ⟨τ, i, k, rfl⟩⟩,
        fun τ _ ↦ ⟨0, fun n _ ↦ Or.inl ⟨τ, Option.some n, rfl⟩⟩⟩
    | some t =>
      exact ⟨fun τ i k _ ↦ ⟨Or.inr ⟨τ, i, 2 * k, rfl⟩, Or.inr ⟨τ, i, 2 * k + 2, rfl⟩⟩,
        fun _ _ τ i _ ↦ ⟨0, fun k _ ↦ Or.inr ⟨τ, i, k, rfl⟩⟩,
        fun _ _ h ↦ (by rcases h with h | ⟨_, _, _, h⟩ <;> cases h),
        fun _ h ↦ (by rcases h with h | ⟨_, _, _, h⟩ <;> cases h)⟩
  obtain ⟨F, hF⟩ := hK.elim_finite_subcover cov hco (fun x _ ↦ by
    cases x with
    | top t => exact mem_iUnion.2 ⟨Option.some t, Or.inl rfl⟩
    | seq τ i => exact mem_iUnion.2 ⟨Option.none, Or.inl ⟨τ, i, rfl⟩⟩
    | line τ i k => exact mem_iUnion.2 ⟨Option.none, Or.inr ⟨τ, i, k, rfl⟩⟩)
  refine (F.image fun i ↦ i.getD 0).finite_toSet.subset fun t ht ↦ ?_
  obtain ⟨idx, hidxF, hmem⟩ := mem_iUnion₂.1 (hF ht)
  cases idx with
  | none => rcases hmem with ⟨_, _, h⟩ | ⟨_, _, _, h⟩ <;> cases h
  | some s =>
    rcases hmem with h | ⟨_, _, _, h⟩
    · have hts : t = s := by injection h
      exact Finset.mem_coe.2 (Finset.mem_image.2 ⟨Option.some s, hidxF, hts.symm⟩)
    · cases h

/-- In `KhalimskySequenceInterval`, `{τ | ∃ i, seq τ i ∈ K}` is finite for every compact `K`. -/
private theorem finite_seq_of_isCompact {K : Set KhalimskySequenceInterval} (hK : IsCompact K) :
    {τ : ConvergentUnitSeq | ∃ i, KhalimskySequenceInterval.seq τ i ∈ K}.Finite := by
  classical
  let cov : Option ConvergentUnitSeq → Set KhalimskySequenceInterval
    | Option.none => {x | (∃ t, x = KhalimskySequenceInterval.top t) ∨
        (∃ τ i k, x = KhalimskySequenceInterval.line τ i k)}
    | Option.some τ => {x | (∃ i, x = KhalimskySequenceInterval.seq τ i) ∨
        (∃ i k, x = KhalimskySequenceInterval.line τ i k)}
  have hco : ∀ idx, IsOpen (cov idx) := fun idx ↦ by
    cases idx with
    | none =>
      exact ⟨fun τ i k _ ↦ ⟨Or.inr ⟨τ, i, 2 * k, rfl⟩, Or.inr ⟨τ, i, 2 * k + 2, rfl⟩⟩,
        fun _ _ τ i _ ↦ ⟨0, fun k _ ↦ Or.inr ⟨τ, i, k, rfl⟩⟩,
        fun _ _ h ↦ (by rcases h with ⟨_, h⟩ | ⟨_, _, _, h⟩ <;> cases h),
        fun _ h ↦ (by rcases h with ⟨_, h⟩ | ⟨_, _, _, h⟩ <;> cases h)⟩
    | some τ =>
      exact ⟨fun τ' i k hk ↦ (by
          rcases hk with ⟨_, h⟩ | ⟨_, _, h⟩
          · cases h
          · injection h with hτ _ _; subst hτ
            exact ⟨Or.inr ⟨i, 2 * k, rfl⟩, Or.inr ⟨i, 2 * k + 2, rfl⟩⟩),
        fun _ h ↦ (by rcases h with ⟨_, h⟩ | ⟨_, _, h⟩ <;> cases h),
        fun τ' i hi ↦ (by
          rcases hi with ⟨_, h⟩ | ⟨_, _, h⟩
          · injection h with hτ _; subst hτ
            exact ⟨0, fun k _ ↦ Or.inr ⟨i, k, rfl⟩⟩
          · cases h),
        fun τ' hτ' ↦ (by
          rcases hτ' with ⟨_, h⟩ | ⟨_, _, h⟩
          · injection h with hτ _; subst hτ
            exact ⟨0, fun n _ ↦ Or.inl ⟨Option.some n, rfl⟩⟩
          · cases h)⟩
  obtain ⟨F, hF⟩ := hK.elim_finite_subcover cov hco (fun x _ ↦ by
    cases x with
    | top t => exact mem_iUnion.2 ⟨Option.none, Or.inl ⟨t, rfl⟩⟩
    | seq τ i => exact mem_iUnion.2 ⟨Option.some τ, Or.inl ⟨i, rfl⟩⟩
    | line τ i k => exact mem_iUnion.2 ⟨Option.none, Or.inr ⟨τ, i, k, rfl⟩⟩)
  refine (F.image fun i ↦ i.getD (constSeq 0)).finite_toSet.subset fun τ ⟨i, hi⟩ ↦ ?_
  obtain ⟨idx, hidxF, hmem⟩ := mem_iUnion₂.1 (hF hi)
  cases idx with
  | none => rcases hmem with ⟨_, h⟩ | ⟨_, _, _, h⟩ <;> cases h
  | some τ' =>
    rcases hmem with ⟨_, h⟩ | ⟨_, _, h⟩
    · have hτ : τ = τ' := by injection h
      exact Finset.mem_coe.2 (Finset.mem_image.2 ⟨Option.some τ', hidxF, hτ.symm⟩)
    · cases h

/-- If `K` is compact and `seq τ none ∉ K`, then `{n | seq τ (some n) ∈ K}` is finite. -/
private theorem finite_seqSome_of_isCompact {K : Set KhalimskySequenceInterval} (hK : IsCompact K)
    (τ : ConvergentUnitSeq) (hno : KhalimskySequenceInterval.seq τ Option.none ∉ K) :
    {n : ℕ | KhalimskySequenceInterval.seq τ (Option.some n) ∈ K}.Finite := by
  classical
  let cov : Option ℕ → Set KhalimskySequenceInterval
    | Option.none => {x | (∃ t, x = KhalimskySequenceInterval.top t) ∨
        (∃ τ' i, τ' ≠ τ ∧ x = KhalimskySequenceInterval.seq τ' i) ∨
        (∃ τ' i k, x = KhalimskySequenceInterval.line τ' i k)}
    | Option.some n => {KhalimskySequenceInterval.seq τ (Option.some n)} ∪
        {x | ∃ τ' i k, x = KhalimskySequenceInterval.line τ' i k}
  have hco : ∀ idx, IsOpen (cov idx) := fun idx ↦ by
    cases idx with
    | none =>
      refine ⟨fun τ' i k _ ↦ ⟨Or.inr (Or.inr ⟨τ', i, 2 * k, rfl⟩),
          Or.inr (Or.inr ⟨τ', i, 2 * k + 2, rfl⟩)⟩,
        fun _ _ τ' i _ ↦ ⟨0, fun k _ ↦ Or.inr (Or.inr ⟨τ', i, k, rfl⟩)⟩,
        fun τ' i _ ↦ ⟨0, fun k _ ↦ Or.inr (Or.inr ⟨τ', i, k, rfl⟩)⟩,
        fun τ' hτ' ↦ ?_⟩
      rcases hτ' with ⟨_, h⟩ | ⟨τ'', _, hne, h⟩ | ⟨_, _, _, h⟩
      · cases h
      · injection h with hτ _; subst hτ
        exact ⟨0, fun n _ ↦ Or.inr (Or.inl ⟨τ', Option.some n, hne, rfl⟩)⟩
      · cases h
    | some n =>
      exact ⟨fun τ' i k _ ↦ ⟨Or.inr ⟨τ', i, 2 * k, rfl⟩, Or.inr ⟨τ', i, 2 * k + 2, rfl⟩⟩,
        fun _ h ↦ (by rcases h with h | ⟨_, _, _, h⟩ <;> cases h),
        fun τ' i _ ↦ ⟨0, fun k _ ↦ Or.inr ⟨τ', i, k, rfl⟩⟩,
        fun _ h ↦ (by rcases h with h | ⟨_, _, _, h⟩ <;> cases h)⟩
  obtain ⟨F, hF⟩ := hK.elim_finite_subcover cov hco (fun x hxK ↦ by
    cases x with
    | top t => exact mem_iUnion.2 ⟨Option.none, Or.inl ⟨t, rfl⟩⟩
    | line τ' i k => exact mem_iUnion.2 ⟨Option.none, Or.inr (Or.inr ⟨τ', i, k, rfl⟩)⟩
    | seq τ' i =>
      by_cases hτ : τ' = τ
      · subst hτ
        cases i with
        | none => exact (hno hxK).elim
        | some n => exact mem_iUnion.2 ⟨Option.some n, Or.inl rfl⟩
      · exact mem_iUnion.2 ⟨Option.none, Or.inr (Or.inl ⟨τ', i, hτ, rfl⟩)⟩)
  refine (F.image fun i ↦ i.getD 0).finite_toSet.subset fun n hn ↦ ?_
  obtain ⟨idx, hidxF, hmem⟩ := mem_iUnion₂.1 (hF hn)
  cases idx with
  | none =>
    rcases hmem with ⟨_, h⟩ | ⟨_, _, hne, h⟩ | ⟨_, _, _, h⟩
    · cases h
    · injection h with hτ _; exact (hne hτ.symm).elim
    · cases h
  | some m =>
    rcases hmem with h | ⟨_, _, _, h⟩
    · injection h with _ h'
      have hnm : n = m := Option.some.inj h'
      exact Finset.mem_coe.2 (Finset.mem_image.2 ⟨Option.some m, hidxF, hnm.symm⟩)
    · cases h

theorem coherentSpace : CoherentSpace KhalimskySequenceInterval := by
  classical
  refine ⟨fun K₁ K₂ hK₁ _ hK₂ _ ↦ ?_⟩
  refine isCompact_iff_finite_subcover.2 fun {ι} U hUo hcov ↦ ?_
  let K := K₁ ∩ K₂
  have hpick : ∀ x ∈ K, ∃ i : ι, x ∈ U i := fun x hx ↦ mem_iUnion.1 (hcov hx)
  -- Step 1: cover the finitely many `top` points in `K`.
  have htop_fin : {t : I | KhalimskySequenceInterval.top t ∈ K}.Finite :=
    (finite_top_of_isCompact hK₁).subset fun t ht ↦ ht.1
  have htop_cov : ∃ F₁ : Finset ι, ∀ t : I, KhalimskySequenceInterval.top t ∈ K →
      KhalimskySequenceInterval.top t ∈ ⋃ i ∈ F₁, U i := by
    refine ⟨htop_fin.toFinset.attach.image fun t ↦
      Classical.choose (hpick _ (htop_fin.mem_toFinset.1 t.property)), fun t ht ↦ ?_⟩
    let j := Classical.choose (hpick _ ht)
    exact mem_iUnion₂.2 ⟨j, Finset.mem_image.2
      ⟨⟨t, htop_fin.mem_toFinset.2 ht⟩, Finset.mem_attach _ _, rfl⟩,
      Classical.choose_spec (hpick _ ht)⟩
  obtain ⟨F₁, hF₁⟩ := htop_cov
  -- Step 2: cover all `seq τ i ∈ K` with a finite `F₂`.
  have hseq_fin : {τ : ConvergentUnitSeq | ∃ i, KhalimskySequenceInterval.seq τ i ∈ K}.Finite :=
    (finite_seq_of_isCompact hK₁).subset fun τ ⟨i, hi⟩ ↦ ⟨i, hi.1⟩
  have hseq_one : ∀ τ : ConvergentUnitSeq, ∃ Fτ : Finset ι,
      ∀ i : Option ℕ, KhalimskySequenceInterval.seq τ i ∈ K →
        KhalimskySequenceInterval.seq τ i ∈ ⋃ j ∈ Fτ, U j := by
    intro τ
    by_cases hnone : KhalimskySequenceInterval.seq τ Option.none ∈ K
    · obtain ⟨j₀, hj₀⟩ := hpick _ hnone
      obtain ⟨N, hN⟩ := (hUo j₀).2.2.2 τ hj₀
      let rem : Finset ℕ := (Finset.range N).filter fun n ↦
        KhalimskySequenceInterval.seq τ (Option.some n) ∈ K
      refine ⟨insert j₀ (rem.attach.image fun n ↦
        Classical.choose (hpick _ (Finset.mem_filter.1
          (show n.val ∈ (Finset.range N).filter _ from n.property)).2)), fun i hi ↦ ?_⟩
      cases i with
      | none => exact mem_iUnion₂.2 ⟨j₀, Finset.mem_insert_self _ _, hj₀⟩
      | some n =>
        by_cases hn : n < N
        · have hnrem : n ∈ rem := Finset.mem_filter.2 ⟨Finset.mem_range.2 hn, hi⟩
          exact mem_iUnion₂.2 ⟨Classical.choose (hpick _ hi),
            Finset.mem_insert_of_mem (Finset.mem_image.2
              ⟨⟨n, hnrem⟩, Finset.mem_attach _ _, rfl⟩),
            Classical.choose_spec (hpick _ hi)⟩
        · exact mem_iUnion₂.2 ⟨j₀, Finset.mem_insert_self _ _, hN n (not_lt.1 hn)⟩
    · have hfin : {n : ℕ | KhalimskySequenceInterval.seq τ (Option.some n) ∈ K}.Finite := by
        by_cases h1 : KhalimskySequenceInterval.seq τ Option.none ∈ K₁
        · have h2 : KhalimskySequenceInterval.seq τ Option.none ∉ K₂ := fun h2 ↦ hnone ⟨h1, h2⟩
          exact (finite_seqSome_of_isCompact hK₂ τ h2).subset fun n hn ↦ hn.2
        · exact (finite_seqSome_of_isCompact hK₁ τ h1).subset fun n hn ↦ hn.1
      refine ⟨hfin.toFinset.attach.image fun n ↦
        Classical.choose (hpick _ (hfin.mem_toFinset.1 n.property)), fun i hi ↦ ?_⟩
      cases i with
      | none => exact (hnone hi).elim
      | some n =>
        exact mem_iUnion₂.2 ⟨Classical.choose (hpick _ hi),
          Finset.mem_image.2 ⟨⟨n, hfin.mem_toFinset.2 hi⟩, Finset.mem_attach _ _, rfl⟩,
          Classical.choose_spec (hpick _ hi)⟩
  choose Fτ hFτ using hseq_one
  let F₂ : Finset ι := hseq_fin.toFinset.biUnion Fτ
  -- Step 3: `K` meets only finitely many lines `L(τ, i)`, and on each line `F₁ ∪ F₂` already
  -- covers any unbounded tail!
  have hlines_fin : {p : ConvergentUnitSeq × Option ℕ |
      ∃ z : ℤ, KhalimskySequenceInterval.line p.1 p.2 z ∈ K}.Finite :=
    (finite_lines_of_isCompact hK₁).subset fun p ⟨z, hz⟩ ↦ ⟨z, hz.1⟩
  have hline_cov : ∀ p : ConvergentUnitSeq × Option ℕ, ∃ Fp : Finset ι,
      ∀ z : ℤ, KhalimskySequenceInterval.line p.1 p.2 z ∈ K →
        KhalimskySequenceInterval.line p.1 p.2 z ∈ ⋃ j ∈ F₁ ∪ F₂ ∪ Fp, U j := by
    rintro ⟨τ, i⟩
    have hhi : ∃ Mhi : ℤ, ∀ z : ℤ, KhalimskySequenceInterval.line τ i z ∈ K → Mhi < z →
        KhalimskySequenceInterval.line τ i z ∈ ⋃ j ∈ F₁, U j := by
      by_cases htop : KhalimskySequenceInterval.top (τ.eval i) ∈ K
      · obtain ⟨j, hjF₁, hj⟩ := mem_iUnion₂.1 (hF₁ (τ.eval i) htop)
        obtain ⟨M, hM⟩ := (hUo j).2.1 (τ.eval i) hj τ i rfl
        exact ⟨2 * (M : ℤ), fun z _ hgt ↦ mem_iUnion₂.2 ⟨j, hjF₁, hM z hgt.le⟩⟩
      · have hbdd : ∃ M : ℤ, ∀ z : ℤ, KhalimskySequenceInterval.line τ i z ∈ K → z ≤ M := by
          by_cases h1 : KhalimskySequenceInterval.top (τ.eval i) ∈ K₁
          · have h2 : KhalimskySequenceInterval.top (τ.eval i) ∉ K₂ := fun h2 ↦ htop ⟨h1, h2⟩
            obtain ⟨M, hM⟩ := line_bddAbove_of_isCompact hK₂ τ i h2
            exact ⟨M, fun z hz ↦ hM z hz.2⟩
          · obtain ⟨M, hM⟩ := line_bddAbove_of_isCompact hK₁ τ i h1
            exact ⟨M, fun z hz ↦ hM z hz.1⟩
        obtain ⟨M, hM⟩ := hbdd
        exact ⟨M, fun z hz hgt ↦ (hgt.not_ge (hM z hz)).elim⟩
    have hlo : ∃ Mlo : ℤ, ∀ z : ℤ, KhalimskySequenceInterval.line τ i z ∈ K → z < Mlo →
        KhalimskySequenceInterval.line τ i z ∈ ⋃ j ∈ F₂, U j := by
      by_cases hseq : KhalimskySequenceInterval.seq τ i ∈ K
      · have hτin : τ ∈ hseq_fin.toFinset := hseq_fin.mem_toFinset.2 ⟨i, hseq⟩
        obtain ⟨j, hjFτ, hj⟩ := mem_iUnion₂.1 (hFτ τ i hseq)
        obtain ⟨M, hM⟩ := (hUo j).2.2.1 τ i hj
        exact ⟨-(2 * (M : ℤ)), fun z _ hlt ↦ mem_iUnion₂.2
          ⟨j, Finset.mem_biUnion.2 ⟨τ, hτin, hjFτ⟩, hM z hlt.le⟩⟩
      · have hbdd : ∃ M : ℤ, ∀ z : ℤ, KhalimskySequenceInterval.line τ i z ∈ K → M ≤ z := by
          by_cases h1 : KhalimskySequenceInterval.seq τ i ∈ K₁
          · have h2 : KhalimskySequenceInterval.seq τ i ∉ K₂ := fun h2 ↦ hseq ⟨h1, h2⟩
            obtain ⟨M, hM⟩ := line_bddBelow_of_isCompact hK₂ τ i h2
            exact ⟨M, fun z hz ↦ hM z hz.2⟩
          · obtain ⟨M, hM⟩ := line_bddBelow_of_isCompact hK₁ τ i h1
            exact ⟨M, fun z hz ↦ hM z hz.1⟩
        obtain ⟨M, hM⟩ := hbdd
        exact ⟨M, fun z hz hlt ↦ (hlt.not_ge (hM z hz)).elim⟩
    obtain ⟨Mhi, hMhi⟩ := hhi
    obtain ⟨Mlo, hMlo⟩ := hlo
    let mid : Finset ℤ := (Finset.Icc Mlo Mhi).filter fun z ↦
      KhalimskySequenceInterval.line τ i z ∈ K
    refine ⟨mid.attach.image fun z ↦
      Classical.choose (hpick _ (Finset.mem_filter.1
        (show z.val ∈ (Finset.Icc Mlo Mhi).filter _ from z.property)).2), fun z hz ↦ ?_⟩
    by_cases hgt : Mhi < z
    · obtain ⟨j, hjF₁, hj⟩ := mem_iUnion₂.1 (hMhi z hz hgt)
      exact mem_iUnion₂.2 ⟨j, Finset.mem_union_left _ (Finset.mem_union_left _ hjF₁), hj⟩
    · by_cases hlt : z < Mlo
      · obtain ⟨j, hjF₂, hj⟩ := mem_iUnion₂.1 (hMlo z hz hlt)
        exact mem_iUnion₂.2 ⟨j, Finset.mem_union_left _ (Finset.mem_union_right _ hjF₂), hj⟩
      · have hzmid : z ∈ mid :=
          Finset.mem_filter.2 ⟨Finset.mem_Icc.2 ⟨not_lt.1 hlt, not_lt.1 hgt⟩, hz⟩
        exact mem_iUnion₂.2 ⟨Classical.choose (hpick _ hz),
          Finset.mem_union_right _ (Finset.mem_image.2
            ⟨⟨z, hzmid⟩, Finset.mem_attach _ _, rfl⟩),
          Classical.choose_spec (hpick _ hz)⟩
  choose Fp hFp using hline_cov
  refine ⟨F₁ ∪ F₂ ∪ hlines_fin.toFinset.biUnion Fp, fun x hx ↦ ?_⟩
  cases x with
  | top t =>
    obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.1 (hF₁ t hx)
    exact mem_iUnion₂.2 ⟨j, Finset.mem_union_left _ (Finset.mem_union_left _ hj), hxj⟩
  | seq τ i =>
    obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.1 (hFτ τ i hx)
    exact mem_iUnion₂.2 ⟨j, Finset.mem_union_left _
      (Finset.mem_union_right _ (Finset.mem_biUnion.2 ⟨τ, hseq_fin.mem_toFinset.2 ⟨i, hx⟩, hj⟩)),
      hxj⟩
  | line τ i z =>
    obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.1 (hFp (τ, i) z hx)
    rcases Finset.mem_union.1 hj with h12 | hp
    · exact mem_iUnion₂.2 ⟨j, Finset.mem_union_left _ h12, hxj⟩
    · exact mem_iUnion₂.2 ⟨j, Finset.mem_union_right _
        (Finset.mem_biUnion.2 ⟨(τ, i), hlines_fin.mem_toFinset.2 ⟨z, hx⟩, hp⟩), hxj⟩

theorem not_weaklyLocallyCompactSpace : ¬WeaklyLocallyCompactSpace KhalimskySequenceInterval := by
  intro h
  obtain ⟨K, hKc, hKnhds⟩ := h.exists_compact_mem_nhds (KhalimskySequenceInterval.top 0)
  obtain ⟨U, hUK, hUo, h0U⟩ := mem_nhds_iff.1 hKnhds
  have hfin := finite_lines_of_isCompact hKc
  have hsub : (fun t : I ↦ (zeroThenConst t, Option.some 0)) '' Set.univ ⊆
      {p : ConvergentUnitSeq × Option ℕ |
        ∃ z : ℤ, KhalimskySequenceInterval.line p.1 p.2 z ∈ K} := by
    rintro _ ⟨t, -, rfl⟩
    obtain ⟨M, hM⟩ := hUo.2.1 0 h0U (zeroThenConst t) (Option.some 0) rfl
    exact ⟨2 * (M : ℤ), hUK (hM _ le_rfl)⟩
  have hinf : ((fun t : I ↦ (zeroThenConst t, Option.some 0)) '' Set.univ).Infinite := by
    rw [image_univ]
    refine Set.infinite_range_of_injective (fun a b hEq ↦ ?_)
    have hτ : zeroThenConst a = zeroThenConst b := (Prod.mk.inj hEq).1
    exact congrArg ConvergentUnitSeq.lim hτ
  exact hinf (hfin.subset hsub)

theorem not_locallyRelativelyCompactSpace :
    ¬LocallyRelativelyCompactSpace KhalimskySequenceInterval := fun h ↦ by
  have : WeaklyLocallyCompactSpace KhalimskySequenceInterval := ⟨fun x ↦ by
    obtain ⟨U, hUo, hxU, hK⟩ := h.exists_isOpen_isCompact_closure x
    exact ⟨closure U, hK, mem_of_superset (hUo.mem_nhds hxU) subset_closure⟩⟩
  exact not_weaklyLocallyCompactSpace this

theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet KhalimskySequenceInterval := by
  let F : I → Set KhalimskySequenceInterval := fun t ↦
    {KhalimskySequenceInterval.line (constSeq t) Option.none 0,
     KhalimskySequenceInterval.line (constSeq t) Option.none 1}
  refine not_hasCountableDispersionSet_of_uncountable_disjoint_preconnected not_countable_I F
    ?_ ?_ ?_
  · intro t₁ t₂ hne
    change Disjoint _ _
    rw [Set.disjoint_left]
    rintro p (rfl | rfl) (h | h) <;>
      (injection h with hτ _ _; exact hne (congrArg ConvergentUnitSeq.lim hτ))
  · intro t
    exact OpenNatAndRayHelpers.isPreconnected_pair_of_specializes
      (specializes_line_even_odd (constSeq t) Option.none 0)
  · intro t
    exact ⟨KhalimskySequenceInterval.line (constSeq t) Option.none 0, Or.inl rfl,
      KhalimskySequenceInterval.line (constSeq t) Option.none 1, Or.inr rfl, fun h ↦ by
        injection h with _ _ hk; omega⟩

/-- Helper: in `KhalimskySequenceInterval`, `{line τ i (2k)}` is regular open. -/
private theorem isRegularOpen_line_even (τ : ConvergentUnitSeq) (i : Option ℕ) (k : ℤ) :
    interior (closure ({KhalimskySequenceInterval.line τ i (2 * k)} :
      Set KhalimskySequenceInterval)) = {KhalimskySequenceInterval.line τ i (2 * k)} := by
  have hBo : IsOpen ({KhalimskySequenceInterval.line τ i (2 * k)} :
      Set KhalimskySequenceInterval) := by
    refine ⟨fun _ _ m hm ↦ ?_, fun _ h ↦ (by cases h), fun _ _ h ↦ (by cases h),
      fun _ h ↦ (by cases h)⟩
    injection (mem_singleton_iff.1 hm) with _ _ hm'
    omega
  refine subset_antisymm ?_ (interior_maximal subset_closure hBo)
  intro x hx
  have hcl_sub : closure ({KhalimskySequenceInterval.line τ i (2 * k)} :
      Set KhalimskySequenceInterval) ⊆
      {KhalimskySequenceInterval.line τ i (2 * k - 1),
       KhalimskySequenceInterval.line τ i (2 * k),
       KhalimskySequenceInterval.line τ i (2 * k + 1)} := by
    intro y hy
    by_contra hnot
    simp only [mem_insert_iff, mem_singleton_iff, not_or] at hnot
    rcases hnot with ⟨h1, h2, h3⟩
    cases y with
    | top t =>
      let W : Set KhalimskySequenceInterval := {KhalimskySequenceInterval.top t} ∪
        {z | ∃ τ' i' m, z = KhalimskySequenceInterval.line τ' i' m ∧ τ'.eval i' = t ∧
          2 * (Int.natAbs (2 * k) + 1 : ℤ) ≤ m}
      have hWo : IsOpen W := by
        refine ⟨fun τ' i' m hm ↦ ?_, fun t' ht' τ' i' heval ↦ ?_,
          fun _ _ h ↦ (by rcases h with h | ⟨_, _, _, h, -⟩ <;> cases h),
          fun _ h ↦ (by rcases h with h | ⟨_, _, _, h, -⟩ <;> cases h)⟩
        · rcases hm with h | ⟨_, _, _, h, heval, hge⟩
          · cases h
          · injection h with hτ hi hm'
            subst hτ; subst hi
            exact ⟨Or.inr ⟨τ', i', 2 * m, rfl, heval, by omega⟩,
              Or.inr ⟨τ', i', 2 * m + 2, rfl, heval, by omega⟩⟩
        · rcases ht' with h | ⟨_, _, _, h, -⟩
          · have : t' = t := by injection h
            subst this
            exact ⟨Int.natAbs (2 * k) + 1, fun m hm ↦ Or.inr ⟨τ', i', m, rfl, heval, hm⟩⟩
          · cases h
      obtain ⟨_, hw, rfl⟩ := mem_closure_iff.1 hy W hWo (Or.inl rfl)
      rcases hw with h | ⟨_, _, _, h, _, hge⟩
      · cases h
      · injection h with _ _ hm; omega
    | seq τ' i' =>
      let W : Set KhalimskySequenceInterval :=
        {z | (∃ i'', z = KhalimskySequenceInterval.seq τ' i'') ∨
          (∃ i'' m, z = KhalimskySequenceInterval.line τ' i'' m ∧
            m ≤ -(2 * (Int.natAbs (2 * k) + 1 : ℤ)))}
      have hWo : IsOpen W := by
        refine ⟨fun τ'' i'' m hm ↦ ?_,
          fun _ h ↦ (by rcases h with ⟨_, h⟩ | ⟨_, _, h, -⟩ <;> cases h),
          fun τ'' i'' hi'' ↦ ?_, fun τ'' hτ'' ↦ ?_⟩
        · rcases hm with ⟨_, h⟩ | ⟨_, _, h, hle⟩
          · cases h
          · injection h with hτ hi hm'
            subst hτ; subst hi
            exact ⟨Or.inr ⟨i'', 2 * m, rfl, by omega⟩, Or.inr ⟨i'', 2 * m + 2, rfl, by omega⟩⟩
        · rcases hi'' with ⟨_, h⟩ | ⟨_, _, h, -⟩
          · injection h with hτ _; subst hτ
            exact ⟨Int.natAbs (2 * k) + 1, fun m hm ↦ Or.inr ⟨i'', m, rfl, hm⟩⟩
          · cases h
        · rcases hτ'' with ⟨_, h⟩ | ⟨_, _, h, -⟩
          · injection h with hτ _; subst hτ
            exact ⟨0, fun n _ ↦ Or.inl ⟨Option.some n, rfl⟩⟩
          · cases h
      obtain ⟨_, hw, rfl⟩ := mem_closure_iff.1 hy W hWo (Or.inl ⟨i', rfl⟩)
      rcases hw with ⟨_, h⟩ | ⟨_, _, h, hle⟩
      · cases h
      · injection h with _ _ hm; omega
    | line τ' i' z =>
      rcases Int.even_or_odd z with ⟨m, rfl⟩ | ⟨m, rfl⟩
      · have hWo : IsOpen ({KhalimskySequenceInterval.line τ' i' (2 * m)} :
            Set KhalimskySequenceInterval) := by
          refine ⟨fun _ _ r hr ↦ ?_, fun _ h ↦ (by cases h), fun _ _ h ↦ (by cases h),
            fun _ h ↦ (by cases h)⟩
          injection (mem_singleton_iff.1 hr) with _ _ hr'; omega
        obtain ⟨_, hw, rfl⟩ := mem_closure_iff.1 hy _ hWo (by rw [two_mul]; rfl)
        exact h2 (by rw [← two_mul]; exact (mem_singleton_iff.1 hw).symm)
      · let W : Set KhalimskySequenceInterval :=
          {KhalimskySequenceInterval.line τ' i' (2 * m),
           KhalimskySequenceInterval.line τ' i' (2 * m + 1),
           KhalimskySequenceInterval.line τ' i' (2 * m + 2)}
        have hWo : IsOpen W := by
          refine ⟨fun τ'' i'' r hr ↦ ?_,
            fun _ h ↦ (by rcases h with h | h | h <;> cases h),
            fun _ _ h ↦ (by rcases h with h | h | h <;> cases h),
            fun _ h ↦ (by rcases h with h | h | h <;> cases h)⟩
          rcases hr with h | h | h
          · injection h with _ _ h'; omega
          · injection h with hτ hi hr'
            subst hτ; subst hi
            have : r = m := by omega
            subst this
            exact ⟨Or.inl rfl, Or.inr (Or.inr rfl)⟩
          · injection h with _ _ h'; omega
        obtain ⟨_, hw, rfl⟩ := mem_closure_iff.1 hy W hWo (Or.inr (Or.inl rfl))
        rcases hw with h | h | h
        · injection h with hτ hi hm
          subst hτ; subst hi
          exact h3 (by congr 1; omega)
        · injection h with _ _ hm; omega
        · injection h with hτ hi hm
          subst hτ; subst hi
          exact h1 (by congr 1; omega)
  have hxcl : x ∈ closure ({KhalimskySequenceInterval.line τ i (2 * k)} :
      Set KhalimskySequenceInterval) := interior_subset hx
  have hio : IsOpen (interior (closure ({KhalimskySequenceInterval.line τ i (2 * k)} :
      Set KhalimskySequenceInterval))) := isOpen_interior
  rcases hcl_sub hxcl with rfl | rfl | rfl
  · have hmem := (hio.1 τ i (k - 1) (by
      simpa only [show 2 * (k - 1) + 1 = 2 * k - 1 by ring] using hx)).1
    rcases hcl_sub (interior_subset hmem) with h | h | h <;> (injection h with _ _ hk; omega)
  · exact mem_singleton _
  · have hmem := (hio.1 τ i k hx).2
    rcases hcl_sub (interior_subset hmem) with h | h | h <;> (injection h with _ _ hk; omega)

/-- Each open triple `{2k, 2k+1, 2k+2}` on a Khalimsky line is open. -/
private theorem isOpen_line_odd_triple (τ : ConvergentUnitSeq) (i : Option ℕ) (k : ℤ) :
    IsOpen ({KhalimskySequenceInterval.line τ i (2 * k),
      KhalimskySequenceInterval.line τ i (2 * k + 1),
      KhalimskySequenceInterval.line τ i (2 * k + 2)} : Set KhalimskySequenceInterval) := by
  refine ⟨fun τ' i' m hm ↦ ?_,
    fun _ h ↦ (by rcases h with h | h | h <;> cases h),
    fun _ _ h ↦ (by rcases h with h | h | h <;> cases h),
    fun _ h ↦ (by rcases h with h | h | h <;> cases h)⟩
  rcases hm with h | h | h
  · injection h with _ _ h'; omega
  · injection h with hτ hi hm'
    subst hτ; subst hi
    have hmk : m = k := by omega
    subst hmk
    exact ⟨Or.inl rfl, Or.inr (Or.inr rfl)⟩
  · injection h with _ _ h'; omega

/-- Each open triple `{2k, 2k+1, 2k+2}` on a Khalimsky line is regular open. -/
private theorem isRegularOpen_line_odd (τ : ConvergentUnitSeq) (i : Option ℕ) (k : ℤ) :
    interior (closure ({KhalimskySequenceInterval.line τ i (2 * k),
      KhalimskySequenceInterval.line τ i (2 * k + 1),
      KhalimskySequenceInterval.line τ i (2 * k + 2)} : Set KhalimskySequenceInterval)) =
    {KhalimskySequenceInterval.line τ i (2 * k),
     KhalimskySequenceInterval.line τ i (2 * k + 1),
     KhalimskySequenceInterval.line τ i (2 * k + 2)} := by
  let B : Set KhalimskySequenceInterval :=
    {KhalimskySequenceInterval.line τ i (2 * k),
     KhalimskySequenceInterval.line τ i (2 * k + 1),
     KhalimskySequenceInterval.line τ i (2 * k + 2)}
  have hBo : IsOpen B := by
    refine ⟨fun τ' i' m hm ↦ ?_,
      fun _ h ↦ (by rcases h with h | h | h <;> cases h),
      fun _ _ h ↦ (by rcases h with h | h | h <;> cases h),
      fun _ h ↦ (by rcases h with h | h | h <;> cases h)⟩
    rcases hm with h | h | h
    · injection h with _ _ h'; omega
    · injection h with hτ hi hm'
      subst hτ; subst hi
      have : m = k := by omega
      subst this
      exact ⟨Or.inl rfl, Or.inr (Or.inr rfl)⟩
    · injection h with _ _ h'; omega
  refine subset_antisymm ?_ (interior_maximal subset_closure hBo)
  -- `closure B ⊆ {2k-1, 2k, 2k+1, 2k+2, 2k+3}` on `L(τ, i)`.
  have hcl_sub : closure B ⊆
      {x | ∃ z : ℤ, x = KhalimskySequenceInterval.line τ i z ∧
        2 * k - 1 ≤ z ∧ z ≤ 2 * k + 3} := by
    intro y hy
    by_contra hnot
    cases y with
    | top t =>
      let W : Set KhalimskySequenceInterval := {KhalimskySequenceInterval.top t} ∪
        {z | ∃ τ' i' m, z = KhalimskySequenceInterval.line τ' i' m ∧ τ'.eval i' = t ∧
          2 * (Int.natAbs (2 * k + 2) + 1 : ℤ) ≤ m}
      have hWo : IsOpen W := by
        refine ⟨fun τ' i' m hm ↦ ?_, fun t' ht' τ' i' heval ↦ ?_,
          fun _ _ h ↦ (by rcases h with h | ⟨_, _, _, h, -⟩ <;> cases h),
          fun _ h ↦ (by rcases h with h | ⟨_, _, _, h, -⟩ <;> cases h)⟩
        · rcases hm with h | ⟨_, _, _, h, heval, hge⟩
          · cases h
          · injection h with hτ hi hm'
            subst hτ; subst hi
            exact ⟨Or.inr ⟨τ', i', 2 * m, rfl, heval, by omega⟩,
              Or.inr ⟨τ', i', 2 * m + 2, rfl, heval, by omega⟩⟩
        · rcases ht' with h | ⟨_, _, _, h, -⟩
          · have : t' = t := by injection h
            subst this
            exact ⟨Int.natAbs (2 * k + 2) + 1, fun m hm ↦ Or.inr ⟨τ', i', m, rfl, heval, hm⟩⟩
          · cases h
      obtain ⟨_, hw, hB⟩ := mem_closure_iff.1 hy W hWo (Or.inl rfl)
      have habs : 2 * k + 2 ≤ (Int.natAbs (2 * k + 2) : ℤ) := Int.le_natAbs
      rcases hw with h | ⟨_, _, _, h, _, hge⟩
      · rcases hB with rfl | rfl | rfl <;> cases h
      · rcases hB with rfl | rfl | rfl <;> (injection h with _ _ hm; omega)
    | seq τ' i' =>
      let W : Set KhalimskySequenceInterval :=
        {z | (∃ i'', z = KhalimskySequenceInterval.seq τ' i'') ∨
          (∃ i'' m, z = KhalimskySequenceInterval.line τ' i'' m ∧
            m ≤ -(2 * (Int.natAbs (2 * k) + 1 : ℤ)))}
      have hWo : IsOpen W := by
        refine ⟨fun τ'' i'' m hm ↦ ?_,
        fun _ h ↦ (by rcases h with ⟨_, h⟩ | ⟨_, _, h, -⟩ <;> cases h),
          fun τ'' i'' hi'' ↦ ?_, fun τ'' hτ'' ↦ ?_⟩
        · rcases hm with ⟨_, h⟩ | ⟨_, _, h, hle⟩
          · cases h
          · injection h with hτ hi hm'
            subst hτ; subst hi
            exact ⟨Or.inr ⟨i'', 2 * m, rfl, by omega⟩, Or.inr ⟨i'', 2 * m + 2, rfl, by omega⟩⟩
        · rcases hi'' with ⟨_, h⟩ | ⟨_, _, h, -⟩
          · injection h with hτ _; subst hτ
            exact ⟨Int.natAbs (2 * k) + 1, fun m hm ↦ Or.inr ⟨i'', m, rfl, hm⟩⟩
          · cases h
        · rcases hτ'' with ⟨_, h⟩ | ⟨_, _, h, -⟩
          · injection h with hτ _; subst hτ
            exact ⟨0, fun n _ ↦ Or.inl ⟨Option.some n, rfl⟩⟩
          · cases h
      obtain ⟨_, hw, hB⟩ := mem_closure_iff.1 hy W hWo (Or.inl ⟨i', rfl⟩)
      have habs : -(Int.natAbs (2 * k) : ℤ) ≤ 2 * k := by
        have h1 : -(2 * k) ≤ (Int.natAbs (-(2 * k)) : ℤ) := Int.le_natAbs
        rw [Int.natAbs_neg] at h1
        omega
      rcases hw with ⟨_, h⟩ | ⟨_, _, h, hle⟩
      · rcases hB with rfl | rfl | rfl <;> cases h
      · rcases hB with rfl | rfl | rfl <;> (injection h with _ _ hm; omega)
    | line τ' i' z =>
      rcases Int.even_or_odd z with ⟨m, rfl⟩ | ⟨m, rfl⟩
      · have hWo : IsOpen ({KhalimskySequenceInterval.line τ' i' (2 * m)} :
            Set KhalimskySequenceInterval) := by
          refine ⟨fun _ _ r hr ↦ ?_, fun _ h ↦ (by cases h), fun _ _ h ↦ (by cases h),
            fun _ h ↦ (by cases h)⟩
          injection (mem_singleton_iff.1 hr) with _ _ hr'; omega
        obtain ⟨_, hw, hB⟩ := mem_closure_iff.1 hy _ hWo (by rw [two_mul]; rfl)
        rcases hB with rfl | rfl | rfl <;>
          (injection (mem_singleton_iff.1 hw) with hτ hi hm; subst hτ; subst hi;
            exact hnot ⟨2 * m, by rw [two_mul], by omega, by omega⟩)
      · let W : Set KhalimskySequenceInterval :=
          {KhalimskySequenceInterval.line τ' i' (2 * m),
           KhalimskySequenceInterval.line τ' i' (2 * m + 1),
           KhalimskySequenceInterval.line τ' i' (2 * m + 2)}
        have hWo : IsOpen W := by
          refine ⟨fun τ'' i'' r hr ↦ ?_,
            fun _ h ↦ (by rcases h with h | h | h <;> cases h),
            fun _ _ h ↦ (by rcases h with h | h | h <;> cases h),
            fun _ h ↦ (by rcases h with h | h | h <;> cases h)⟩
          rcases hr with h | h | h
          · injection h with _ _ h'; omega
          · injection h with hτ hi hr'
            subst hτ; subst hi
            have : r = m := by omega
            subst this
            exact ⟨Or.inl rfl, Or.inr (Or.inr rfl)⟩
          · injection h with _ _ h'; omega
        obtain ⟨_, hw, hB⟩ := mem_closure_iff.1 hy W hWo (Or.inr (Or.inl rfl))
        rcases hB with rfl | rfl | rfl <;>
          (rcases hw with h | h | h <;>
            (injection h with hτ hi hm; subst hτ; subst hi;
              exact hnot ⟨2 * m + 1, rfl, by omega, by omega⟩))
  intro x hx
  have hio : IsOpen (interior (closure B)) := isOpen_interior
  obtain ⟨z, rfl, hz1, hz2⟩ := hcl_sub (interior_subset hx)
  by_cases h1 : z = 2 * k - 1
  · subst h1
    have hmem := (hio.1 τ i (k - 1) (by
      simpa only [show 2 * (k - 1) + 1 = 2 * k - 1 by ring] using hx)).1
    obtain ⟨z', h, hz1', _⟩ := hcl_sub (interior_subset hmem)
    injection h with _ _ hz''; omega
  · by_cases h2 : z = 2 * k + 3
    · subst h2
      have hmem := (hio.1 τ i (k + 1) (by
        simpa only [show 2 * (k + 1) + 1 = 2 * k + 3 by ring] using hx)).2
      obtain ⟨z', h, _, hz2'⟩ := hcl_sub (interior_subset hmem)
      injection h with _ _ hz''; omega
    · have : z = 2 * k ∨ z = 2 * k + 1 ∨ z = 2 * k + 2 := by omega
      rcases this with rfl | rfl | rfl
      · exact Or.inl rfl
      · exact Or.inr (Or.inl rfl)
      · exact Or.inr (Or.inr rfl)

/-- Regular-open neighbourhood basis at `top t`. -/
private theorem semiregular_top (t : I) {U : Set KhalimskySequenceInterval}
    (hxU : KhalimskySequenceInterval.top t ∈ U) (hUo : IsOpen U) :
    ∃ B : Set KhalimskySequenceInterval,
      interior (closure B) = B ∧ KhalimskySequenceInterval.top t ∈ B ∧ B ⊆ U := by
  classical
  have hexK : ∀ p : ConvergentUnitSeq × Option ℕ, p.1.eval p.2 = t →
      ∃ M : ℕ, ∀ z : ℤ, 2 * (M : ℤ) ≤ z → KhalimskySequenceInterval.line p.1 p.2 z ∈ U :=
    fun p hp ↦ hUo.2.1 t hxU p.1 p.2 hp
  let K (p : ConvergentUnitSeq × Option ℕ) : ℕ :=
    if hp : p.1.eval p.2 = t then Classical.choose (hexK p hp) else 0
  let B : Set KhalimskySequenceInterval :=
    {KhalimskySequenceInterval.top t} ∪
      {y | ∃ τ i z, y = KhalimskySequenceInterval.line τ i z ∧ τ.eval i = t ∧
        2 * (K (τ, i) : ℤ) ≤ z}
  have hBo : IsOpen B := by
    refine ⟨fun τ i m hm ↦ ?_, fun t' ht' τ i heval ↦ ?_,
      fun _ _ h ↦ (by rcases h with h | ⟨_, _, _, h, -⟩ <;> cases h),
      fun _ h ↦ (by rcases h with h | ⟨_, _, _, h, -⟩ <;> cases h)⟩
    · rcases hm with h | ⟨_, _, _, h, heval, hge⟩
      · cases h
      · injection h with hτ hi hm'
        subst hτ; subst hi
        exact ⟨Or.inr ⟨τ, i, 2 * m, rfl, heval, by omega⟩,
          Or.inr ⟨τ, i, 2 * m + 2, rfl, heval, by omega⟩⟩
    · rcases ht' with h | ⟨_, _, _, h, -⟩
      · have : t' = t := by injection h
        subst this
        exact ⟨K (τ, i), fun z hz ↦ Or.inr ⟨τ, i, z, rfl, heval, hz⟩⟩
      · cases h
  have hBsub : B ⊆ U := by
    rintro y (rfl | ⟨τ, i, z, rfl, heval, hge⟩)
    · exact hxU
    · have hspec := Classical.choose_spec (hexK (τ, i) heval)
      have hKeq : K (τ, i) = Classical.choose (hexK (τ, i) heval) := by
        simp only [K, heval, ↓reduceDIte]
      exact hspec z (hKeq ▸ hge)
  refine ⟨B, subset_antisymm ?_ (interior_maximal subset_closure hBo), Or.inl rfl, hBsub⟩
  -- `closure B` adds only `line τ i (2 * K (τ, i) - 1)` for `τ.eval i = t`.
  have hcl_sub : closure B ⊆ B ∪ {y | ∃ τ i, τ.eval i = t ∧
      y = KhalimskySequenceInterval.line τ i (2 * (K (τ, i) : ℤ) - 1)} := by
    intro y hy
    by_contra hnot
    simp only [mem_union, not_or] at hnot
    cases y with
    | top t' =>
      have htne : t' ≠ t := fun heq ↦ hnot.1 (Or.inl (heq ▸ rfl))
      let W : Set KhalimskySequenceInterval := {KhalimskySequenceInterval.top t'} ∪
        {z | ∃ τ i m, z = KhalimskySequenceInterval.line τ i m ∧ τ.eval i = t'}
      have hWo : IsOpen W := by
        refine ⟨fun τ i m hm ↦ ?_, fun t'' ht'' τ i heval ↦ ?_,
          fun _ _ h ↦ (by rcases h with h | ⟨_, _, _, h, -⟩ <;> cases h),
          fun _ h ↦ (by rcases h with h | ⟨_, _, _, h, -⟩ <;> cases h)⟩
        · rcases hm with h | ⟨_, _, _, h, heval⟩
          · cases h
          · injection h with hτ hi _; subst hτ; subst hi
            exact ⟨Or.inr ⟨τ, i, 2 * m, rfl, heval⟩, Or.inr ⟨τ, i, 2 * m + 2, rfl, heval⟩⟩
        · rcases ht'' with h | ⟨_, _, _, h, -⟩
          · have htEq : t'' = t' := by injection h
            subst htEq
            exact ⟨0, fun m _ ↦ Or.inr ⟨τ, i, m, rfl, heval⟩⟩
          · cases h
      obtain ⟨_, hw, hB⟩ := mem_closure_iff.1 hy W hWo (Or.inl rfl)
      rcases hB with rfl | ⟨τ, i, z, rfl, heval, _⟩
      · rcases hw with h | ⟨_, _, _, h, -⟩
        · have htEq : t = t' := by injection h
          exact htne htEq.symm
        · cases h
      · rcases hw with h | ⟨_, _, _, h, heval'⟩
        · cases h
        · injection h with hτ hi _; subst hτ; subst hi
          exact htne (heval'.symm.trans heval)
    | seq τ' i' =>
      let W : Set KhalimskySequenceInterval :=
        {z | (∃ i'', z = KhalimskySequenceInterval.seq τ' i'') ∨
          (∃ i'' m, z = KhalimskySequenceInterval.line τ' i'' m ∧ m ≤ -2)}
      have hWo : IsOpen W := by
        refine ⟨fun τ'' i'' m hm ↦ ?_,
        fun _ h ↦ (by rcases h with ⟨_, h⟩ | ⟨_, _, h, -⟩ <;> cases h),
          fun τ'' i'' hi'' ↦ ?_, fun τ'' hτ'' ↦ ?_⟩
        · rcases hm with ⟨_, h⟩ | ⟨_, _, h, hle⟩
          · cases h
          · injection h with hτ hi hm'; subst hτ; subst hi
            exact ⟨Or.inr ⟨i'', 2 * m, rfl, by omega⟩, Or.inr ⟨i'', 2 * m + 2, rfl, by omega⟩⟩
        · rcases hi'' with ⟨_, h⟩ | ⟨_, _, h, -⟩
          · injection h with hτ _; subst hτ
            exact ⟨1, fun m hm ↦ Or.inr ⟨i'', m, rfl, by omega⟩⟩
          · cases h
        · rcases hτ'' with ⟨_, h⟩ | ⟨_, _, h, -⟩
          · injection h with hτ _; subst hτ
            exact ⟨0, fun n _ ↦ Or.inl ⟨Option.some n, rfl⟩⟩
          · cases h
      obtain ⟨_, hw, hB⟩ := mem_closure_iff.1 hy W hWo (Or.inl ⟨i', rfl⟩)
      rcases hB with rfl | ⟨τ, i, z, rfl, _, hge⟩
      · rcases hw with ⟨_, h⟩ | ⟨_, _, h, -⟩ <;> cases h
      · rcases hw with ⟨_, h⟩ | ⟨_, _, h, hle⟩
        · cases h
        · injection h with _ _ hm; omega
    | line τ' i' z =>
      rcases Int.even_or_odd z with ⟨m, rfl⟩ | ⟨m, rfl⟩
      · have hWo : IsOpen ({KhalimskySequenceInterval.line τ' i' (2 * m)} :
            Set KhalimskySequenceInterval) := by
          refine ⟨fun _ _ r hr ↦ ?_, fun _ h ↦ (by cases h), fun _ _ h ↦ (by cases h),
            fun _ h ↦ (by cases h)⟩
          injection (mem_singleton_iff.1 hr) with _ _ hr'; omega
        obtain ⟨_, hw, hB⟩ := mem_closure_iff.1 hy _ hWo (by rw [two_mul]; rfl)
        exact hnot.1 (by rw [← two_mul]; exact (mem_singleton_iff.1 hw) ▸ hB)
      · let W : Set KhalimskySequenceInterval :=
          {KhalimskySequenceInterval.line τ' i' (2 * m),
           KhalimskySequenceInterval.line τ' i' (2 * m + 1),
           KhalimskySequenceInterval.line τ' i' (2 * m + 2)}
        have hWo : IsOpen W := by
          refine ⟨fun τ'' i'' r hr ↦ ?_,
            fun _ h ↦ (by rcases h with h | h | h <;> cases h),
            fun _ _ h ↦ (by rcases h with h | h | h <;> cases h),
            fun _ h ↦ (by rcases h with h | h | h <;> cases h)⟩
          rcases hr with h | h | h
          · injection h with _ _ h'; omega
          · injection h with hτ hi hr'; subst hτ; subst hi
            have hrm : r = m := by omega
            subst hrm
            exact ⟨Or.inl rfl, Or.inr (Or.inr rfl)⟩
          · injection h with _ _ h'; omega
        obtain ⟨_, hw, hB⟩ := mem_closure_iff.1 hy W hWo (Or.inr (Or.inl rfl))
        rcases hB with rfl | ⟨τ, i, z', rfl, heval, hge⟩
        · rcases hw with h | h | h <;> cases h
        · rcases hw with h | h | h <;> (injection h with hτ hi hm; subst hτ; subst hi)
          · exact hnot.1 (Or.inr ⟨τ, i, 2 * m + 1, rfl, heval, by omega⟩)
          · exact hnot.1 (Or.inr ⟨τ, i, 2 * m + 1, rfl, heval, by omega⟩)
          · by_cases hlt : 2 * m + 1 = 2 * (K (τ, i) : ℤ) - 1
            · exact hnot.2 ⟨τ, i, heval, hlt ▸ rfl⟩
            · exact hnot.1 (Or.inr ⟨τ, i, 2 * m + 1, rfl, heval, by omega⟩)
  intro y hy
  have hio : IsOpen (interior (closure B)) := isOpen_interior
  rcases hcl_sub (interior_subset hy) with hyB | ⟨τ, i, heval, rfl⟩
  · exact hyB
  · have hmem := (hio.1 τ i ((K (τ, i) : ℤ) - 1) (by
      simpa only [show 2 * ((K (τ, i) : ℤ) - 1) + 1 = 2 * (K (τ, i) : ℤ) - 1 by ring] using hy)).1
    rcases hcl_sub (interior_subset hmem) with (h | ⟨_, _, _, h, _, hge⟩) | ⟨_, _, _, h⟩
    · cases h
    · injection h with hτ hi hm; subst hτ; subst hi; omega
    · injection h with hτ hi hm; subst hτ; subst hi; omega

/-- Regular-open neighbourhood basis at `seq τ₀ (some n₀)`. -/
private theorem semiregular_seq_some (τ₀ : ConvergentUnitSeq) (n₀ : ℕ)
    {U : Set KhalimskySequenceInterval}
    (hxU : KhalimskySequenceInterval.seq τ₀ (Option.some n₀) ∈ U) (hUo : IsOpen U) :
    ∃ B : Set KhalimskySequenceInterval,
      interior (closure B) = B ∧
      KhalimskySequenceInterval.seq τ₀ (Option.some n₀) ∈ B ∧ B ⊆ U := by
  obtain ⟨K₀, hK₀⟩ := hUo.2.2.1 τ₀ (Option.some n₀) hxU
  let B : Set KhalimskySequenceInterval :=
    {KhalimskySequenceInterval.seq τ₀ (Option.some n₀)} ∪
      {y | ∃ z : ℤ, y = KhalimskySequenceInterval.line τ₀ (Option.some n₀) z ∧
        z ≤ -(2 * (K₀ : ℤ))}
  have hBo : IsOpen B := by
    refine ⟨fun τ i m hm ↦ ?_, fun _ h ↦ (by rcases h with h | ⟨_, h, -⟩ <;> cases h),
      fun τ i hi ↦ ?_, fun _ h ↦ ?_⟩
    · rcases hm with h | ⟨z, h, hle⟩
      · cases h
      · injection h with hτ hi hm'; subst hτ; subst hi
        exact ⟨Or.inr ⟨2 * m, rfl, by omega⟩, Or.inr ⟨2 * m + 2, rfl, by omega⟩⟩
    · rcases hi with h | ⟨_, h, -⟩
      · injection h with hτ hi; subst hτ; subst hi
        exact ⟨K₀, fun z hz ↦ Or.inr ⟨z, rfl, hz⟩⟩
      · cases h
    · rcases h with h | ⟨_, h, -⟩
      · injection h with _ h'; cases h'
      · cases h
  have hBsub : B ⊆ U := by
    rintro y (rfl | ⟨z, rfl, hle⟩)
    · exact hxU
    · exact hK₀ z hle
  refine ⟨B, subset_antisymm ?_ (interior_maximal subset_closure hBo), Or.inl rfl, hBsub⟩
  have hcl_sub : closure B ⊆ B ∪ {KhalimskySequenceInterval.seq τ₀ Option.none,
      KhalimskySequenceInterval.line τ₀ (Option.some n₀) (-(2 * (K₀ : ℤ)) + 1)} := by
    intro y hy
    by_contra hnot
    simp only [mem_union, mem_insert_iff, mem_singleton_iff, not_or] at hnot
    cases y with
    | top t =>
      let W : Set KhalimskySequenceInterval := {KhalimskySequenceInterval.top t} ∪
        {z | ∃ τ i m, z = KhalimskySequenceInterval.line τ i m ∧ 2 ≤ m}
      have hWo : IsOpen W :=
        ⟨fun τ i m hm ↦ by
            rcases hm with h | ⟨_, _, _, h, hge⟩
            · cases h
            · injection h with hτ hi hm'; subst hτ; subst hi
              exact ⟨Or.inr ⟨τ, i, 2 * m, rfl, by omega⟩,
                Or.inr ⟨τ, i, 2 * m + 2, rfl, by omega⟩⟩,
          fun _ _ τ i _ ↦ ⟨1, fun m hm ↦ Or.inr ⟨τ, i, m, rfl, by omega⟩⟩,
          fun _ _ h ↦ (by rcases h with h | ⟨_, _, _, h, -⟩ <;> cases h),
          fun _ h ↦ (by rcases h with h | ⟨_, _, _, h, -⟩ <;> cases h)⟩
      obtain ⟨_, hw, hB⟩ := mem_closure_iff.1 hy W hWo (Or.inl rfl)
      rcases hB with rfl | ⟨z, rfl, hle⟩
      · rcases hw with h | ⟨_, _, _, h, -⟩ <;> cases h
      · rcases hw with h | ⟨_, _, _, h, hge⟩
        · cases h
        · injection h with _ _ hm; omega
    | seq τ' i' =>
      by_cases hτ : τ' = τ₀
      · subst τ'
        cases i' with
        | none => exact hnot.2.1 rfl
        | some m =>
          have hmn : m ≠ n₀ := fun heq ↦ hnot.1 (Or.inl (heq ▸ rfl))
          let W : Set KhalimskySequenceInterval :=
            {KhalimskySequenceInterval.seq τ₀ (Option.some m)} ∪
              {z | ∃ k : ℤ, z = KhalimskySequenceInterval.line τ₀ (Option.some m) k}
          have hWo : IsOpen W :=
            ⟨fun τ i k hk ↦ (by
                rcases hk with h | ⟨_, h⟩
                · cases h
                · injection h with hτ hi _; subst hτ; subst hi
                  exact ⟨Or.inr ⟨2 * k, rfl⟩, Or.inr ⟨2 * k + 2, rfl⟩⟩),
              fun _ h ↦ (by rcases h with h | ⟨_, h⟩ <;> cases h),
              fun τ i hi ↦ (by
                rcases hi with h | ⟨_, h⟩
                · injection h with hτ hi; subst hτ; subst hi
                  exact ⟨0, fun k _ ↦ Or.inr ⟨k, rfl⟩⟩
                · cases h),
              fun _ h ↦ (by
                rcases h with h | ⟨_, h⟩
                · injection h with _ h'; cases h'
                · cases h)⟩
          obtain ⟨_, hw, hB⟩ := mem_closure_iff.1 hy W hWo (Or.inl rfl)
          rcases hB with rfl | ⟨z, rfl, _⟩
          · rcases hw with h | ⟨_, h⟩
            · injection h with _ h'; exact hmn (Option.some.inj h').symm
            · cases h
          · rcases hw with h | ⟨_, h⟩
            · cases h
            · injection h with _ h' _; exact hmn (Option.some.inj h').symm
      · let W : Set KhalimskySequenceInterval :=
          {z | (∃ i'', z = KhalimskySequenceInterval.seq τ' i'') ∨
            (∃ i'' k, z = KhalimskySequenceInterval.line τ' i'' k)}
        have hWo : IsOpen W :=
          ⟨fun τ i k hk ↦ (by
              rcases hk with ⟨_, h⟩ | ⟨_, _, h⟩
              · cases h
              · injection h with hτ _ _; subst hτ
                exact ⟨Or.inr ⟨i, 2 * k, rfl⟩, Or.inr ⟨i, 2 * k + 2, rfl⟩⟩),
            fun _ h ↦ (by rcases h with ⟨_, h⟩ | ⟨_, _, h⟩ <;> cases h),
            fun τ i hi ↦ (by
              rcases hi with ⟨_, h⟩ | ⟨_, _, h⟩
              · injection h with hτ _; subst hτ
                exact ⟨0, fun k _ ↦ Or.inr ⟨i, k, rfl⟩⟩
              · cases h),
            fun τ hτ' ↦ (by
              rcases hτ' with ⟨_, h⟩ | ⟨_, _, h⟩
              · injection h with hτ _; subst hτ
                exact ⟨0, fun n _ ↦ Or.inl ⟨Option.some n, rfl⟩⟩
              · cases h)⟩
        obtain ⟨_, hw, hB⟩ := mem_closure_iff.1 hy W hWo (Or.inl ⟨i', rfl⟩)
        rcases hB with rfl | ⟨z, rfl, _⟩
        · rcases hw with ⟨_, h⟩ | ⟨_, _, h⟩
          · injection h with hτ' _; exact hτ hτ'.symm
          · cases h
        · rcases hw with ⟨_, h⟩ | ⟨_, _, h⟩
          · cases h
          · injection h with hτ' _ _; exact hτ hτ'.symm
    | line τ' i' z =>
      rcases Int.even_or_odd z with ⟨m, rfl⟩ | ⟨m, rfl⟩
      · have hWo : IsOpen ({KhalimskySequenceInterval.line τ' i' (2 * m)} :
            Set KhalimskySequenceInterval) := by
          refine ⟨fun _ _ r hr ↦ ?_, fun _ h ↦ (by cases h), fun _ _ h ↦ (by cases h),
            fun _ h ↦ (by cases h)⟩
          injection (mem_singleton_iff.1 hr) with _ _ hr'; omega
        obtain ⟨_, hw, hB⟩ := mem_closure_iff.1 hy _ hWo (by rw [two_mul]; rfl)
        exact hnot.1 (by rw [← two_mul]; exact (mem_singleton_iff.1 hw) ▸ hB)
      · let W : Set KhalimskySequenceInterval :=
          {KhalimskySequenceInterval.line τ' i' (2 * m),
           KhalimskySequenceInterval.line τ' i' (2 * m + 1),
           KhalimskySequenceInterval.line τ' i' (2 * m + 2)}
        have hWo : IsOpen W := by
          refine ⟨fun τ'' i'' r hr ↦ ?_,
            fun _ h ↦ (by rcases h with h | h | h <;> cases h),
            fun _ _ h ↦ (by rcases h with h | h | h <;> cases h),
            fun _ h ↦ (by rcases h with h | h | h <;> cases h)⟩
          rcases hr with h | h | h
          · injection h with _ _ h'; omega
          · injection h with hτ hi hr'; subst hτ; subst hi
            have hrm : r = m := by omega
            subst hrm
            exact ⟨Or.inl rfl, Or.inr (Or.inr rfl)⟩
          · injection h with _ _ h'; omega
        obtain ⟨_, hw, hB⟩ := mem_closure_iff.1 hy W hWo (Or.inr (Or.inl rfl))
        rcases hB with rfl | ⟨z', rfl, hle⟩
        · rcases hw with h | h | h <;> cases h
        · rcases hw with h | h | h <;> (injection h with hτ hi hm; subst hτ; subst hi)
          · by_cases heq : 2 * m + 1 = -(2 * (K₀ : ℤ)) + 1
            · exact hnot.2.2 (heq ▸ rfl)
            · exact hnot.1 (Or.inr ⟨2 * m + 1, rfl, by omega⟩)
          · exact hnot.1 (Or.inr ⟨2 * m + 1, rfl, by omega⟩)
          · exact hnot.1 (Or.inr ⟨2 * m + 1, rfl, by omega⟩)
  intro y hy
  have hio : IsOpen (interior (closure B)) := isOpen_interior
  rcases hcl_sub (interior_subset hy) with hyB | (rfl | rfl)
  · exact hyB
  · obtain ⟨N, hN⟩ := hio.2.2.2 τ₀ hy
    have hmem := hN (max N (n₀ + 1)) (le_max_left _ _)
    rcases hcl_sub (interior_subset hmem) with (h | ⟨_, h, -⟩) | (h | h)
    · injection h with _ h'
      have := Option.some.inj h'
      have := le_max_right N (n₀ + 1)
      omega
    · cases h
    · injection h with _ h'; cases h'
    · cases h
  · have hmem := (hio.1 τ₀ (Option.some n₀) (-(K₀ : ℤ)) (by
      simpa only [mul_neg] using hy)).2
    rcases hcl_sub (interior_subset hmem) with (h | ⟨_, h, hle⟩) | (h | h)
    · cases h
    · injection h with _ _ hm; omega
    · cases h
    · injection h with _ _ hm; omega

/-- Regular-open neighbourhood basis at `seq τ₀ none`. -/
private theorem semiregular_seq_none (τ₀ : ConvergentUnitSeq)
    {U : Set KhalimskySequenceInterval}
    (hxU : KhalimskySequenceInterval.seq τ₀ Option.none ∈ U) (hUo : IsOpen U) :
    ∃ B : Set KhalimskySequenceInterval,
      interior (closure B) = B ∧
      KhalimskySequenceInterval.seq τ₀ Option.none ∈ B ∧ B ⊆ U := by
  classical
  obtain ⟨N₀, hN₀⟩ := hUo.2.2.2 τ₀ hxU
  obtain ⟨Knone, hKnone⟩ := hUo.2.2.1 τ₀ Option.none hxU
  have hexK : ∀ n : ℕ, N₀ ≤ n →
      ∃ M : ℕ, ∀ z : ℤ, z ≤ -(2 * (M : ℤ)) →
        KhalimskySequenceInterval.line τ₀ (Option.some n) z ∈ U :=
    fun n hn ↦ hUo.2.2.1 τ₀ (Option.some n) (hN₀ n hn)
  let K : Option ℕ → ℕ
    | Option.none => Knone
    | Option.some n => if hn : N₀ ≤ n then Classical.choose (hexK n hn) else 0
  let B : Set KhalimskySequenceInterval :=
    {KhalimskySequenceInterval.seq τ₀ Option.none} ∪
      {y | ∃ n ≥ N₀, y = KhalimskySequenceInterval.seq τ₀ (Option.some n)} ∪
      {y | ∃ z : ℤ, y = KhalimskySequenceInterval.line τ₀ Option.none z ∧
        z ≤ -(2 * (K Option.none : ℤ))} ∪
      {y | ∃ n ≥ N₀, ∃ z : ℤ, y = KhalimskySequenceInterval.line τ₀ (Option.some n) z ∧
        z ≤ -(2 * (K (Option.some n) : ℤ))}
  have hBo : IsOpen B := by
    refine ⟨fun τ i m hm ↦ ?_,
      fun _ h ↦ (by rcases h with ((h | ⟨_, _, h⟩) | ⟨_, h, -⟩) | ⟨_, _, _, h, -⟩ <;> cases h),
      fun τ i hi ↦ ?_, fun τ hτ ↦ ?_⟩
    · rcases hm with ((h | ⟨_, _, h⟩) | ⟨_, h, hle⟩) | ⟨n, hn, _, h, hle⟩
      · cases h
      · cases h
      · injection h with hτ hi hm'; subst hτ; subst hi
        exact ⟨Or.inl (Or.inr ⟨2 * m, rfl, by omega⟩),
          Or.inl (Or.inr ⟨2 * m + 2, rfl, by omega⟩)⟩
      · injection h with hτ hi hm'; subst hτ; subst hi
        exact ⟨Or.inr ⟨n, hn, 2 * m, rfl, by omega⟩,
          Or.inr ⟨n, hn, 2 * m + 2, rfl, by omega⟩⟩
    · rcases hi with ((h | ⟨n, hn, h⟩) | ⟨_, h, -⟩) | ⟨_, _, _, h, -⟩
      · injection h with hτ hi; subst hτ; subst hi
        exact ⟨K Option.none, fun z hz ↦ Or.inl (Or.inr ⟨z, rfl, hz⟩)⟩
      · injection h with hτ hi; subst hτ; subst hi
        exact ⟨K (Option.some n), fun z hz ↦ Or.inr ⟨n, hn, z, rfl, hz⟩⟩
      · cases h
      · cases h
    · rcases hτ with ((h | ⟨_, _, h⟩) | ⟨_, h, -⟩) | ⟨_, _, _, h, -⟩
      · injection h with hτ _; subst hτ
        exact ⟨N₀, fun n hn ↦ Or.inl (Or.inl (Or.inr ⟨n, hn, rfl⟩))⟩
      · injection h with _ h'; cases h'
      · cases h
      · cases h
  have hBsub : B ⊆ U := by
    rintro y (((rfl | ⟨n, hn, rfl⟩) | ⟨z, rfl, hle⟩) | ⟨n, hn, z, rfl, hle⟩)
    · exact hxU
    · exact hN₀ n hn
    · exact hKnone z hle
    · have hspec := Classical.choose_spec (hexK n hn)
      have hKeq : K (Option.some n) = Classical.choose (hexK n hn) := by
        simp only [K, hn, ↓reduceDIte]
      exact hspec z (hKeq ▸ hle)
  refine ⟨B, subset_antisymm ?_ (interior_maximal subset_closure hBo),
    Or.inl (Or.inl (Or.inl rfl)), hBsub⟩
  have hcl_sub : closure B ⊆ B ∪ {y | ∃ i : Option ℕ,
      y = KhalimskySequenceInterval.line τ₀ i (-(2 * (K i : ℤ)) + 1)} := by
    intro y hy
    by_contra hnot
    simp only [mem_union, not_or] at hnot
    cases y with
    | top t =>
      let W : Set KhalimskySequenceInterval := {KhalimskySequenceInterval.top t} ∪
        {z | ∃ τ i m, z = KhalimskySequenceInterval.line τ i m ∧ 2 ≤ m}
      have hWo : IsOpen W :=
        ⟨fun τ i m hm ↦ by
            rcases hm with h | ⟨_, _, _, h, hge⟩
            · cases h
            · injection h with hτ hi hm'; subst hτ; subst hi
              exact ⟨Or.inr ⟨τ, i, 2 * m, rfl, by omega⟩,
                Or.inr ⟨τ, i, 2 * m + 2, rfl, by omega⟩⟩,
          fun _ _ τ i _ ↦ ⟨1, fun m hm ↦ Or.inr ⟨τ, i, m, rfl, by omega⟩⟩,
          fun _ _ h ↦ (by rcases h with h | ⟨_, _, _, h, -⟩ <;> cases h),
          fun _ h ↦ (by rcases h with h | ⟨_, _, _, h, -⟩ <;> cases h)⟩
      obtain ⟨_, hw, hB⟩ := mem_closure_iff.1 hy W hWo (Or.inl rfl)
      rcases hB with ((rfl | ⟨_, _, rfl⟩) | ⟨_, rfl, hle⟩) | ⟨_, _, _, rfl, hle⟩
      · rcases hw with h | ⟨_, _, _, h, -⟩ <;> cases h
      · rcases hw with h | ⟨_, _, _, h, -⟩ <;> cases h
      · rcases hw with h | ⟨_, _, _, h, hge⟩
        · cases h
        · injection h with _ _ hm; omega
      · rcases hw with h | ⟨_, _, _, h, hge⟩
        · cases h
        · injection h with _ _ hm; omega
    | seq τ' i' =>
      by_cases hτ : τ' = τ₀
      · subst τ'
        cases i' with
        | none => exact hnot.1 (Or.inl (Or.inl (Or.inl rfl)))
        | some m =>
          have hlt : m < N₀ := not_le.1 fun hge ↦
            hnot.1 (Or.inl (Or.inl (Or.inr ⟨m, hge, rfl⟩)))
          let W : Set KhalimskySequenceInterval :=
            {KhalimskySequenceInterval.seq τ₀ (Option.some m)} ∪
              {z | ∃ k : ℤ, z = KhalimskySequenceInterval.line τ₀ (Option.some m) k}
          have hWo : IsOpen W :=
            ⟨fun τ i k hk ↦ (by
                rcases hk with h | ⟨_, h⟩
                · cases h
                · injection h with hτ hi _; subst hτ; subst hi
                  exact ⟨Or.inr ⟨2 * k, rfl⟩, Or.inr ⟨2 * k + 2, rfl⟩⟩),
              fun _ h ↦ (by rcases h with h | ⟨_, h⟩ <;> cases h),
              fun τ i hi ↦ (by
                rcases hi with h | ⟨_, h⟩
                · injection h with hτ hi; subst hτ; subst hi
                  exact ⟨0, fun k _ ↦ Or.inr ⟨k, rfl⟩⟩
                · cases h),
              fun _ h ↦ (by
                rcases h with h | ⟨_, h⟩
                · injection h with _ h'; cases h'
                · cases h)⟩
          obtain ⟨_, hw, hB⟩ := mem_closure_iff.1 hy W hWo (Or.inl rfl)
          rcases hB with ((rfl | ⟨n, hn, rfl⟩) | ⟨_, rfl, _⟩) | ⟨n, hn, _, rfl, _⟩
          · rcases hw with h | ⟨_, h⟩
            · injection h with _ h'; cases h'
            · cases h
          · rcases hw with h | ⟨_, h⟩
            · injection h with _ h'; have := Option.some.inj h'; omega
            · cases h
          · rcases hw with h | ⟨_, h⟩
            · cases h
            · injection h with _ h' _; cases h'
          · rcases hw with h | ⟨_, h⟩
            · cases h
            · injection h with _ h' _; have := Option.some.inj h'; omega
      · let W : Set KhalimskySequenceInterval :=
          {z | (∃ i'', z = KhalimskySequenceInterval.seq τ' i'') ∨
            (∃ i'' k, z = KhalimskySequenceInterval.line τ' i'' k)}
        have hWo : IsOpen W :=
          ⟨fun τ i k hk ↦ (by
              rcases hk with ⟨_, h⟩ | ⟨_, _, h⟩
              · cases h
              · injection h with hτ _ _; subst hτ
                exact ⟨Or.inr ⟨i, 2 * k, rfl⟩, Or.inr ⟨i, 2 * k + 2, rfl⟩⟩),
            fun _ h ↦ (by rcases h with ⟨_, h⟩ | ⟨_, _, h⟩ <;> cases h),
            fun τ i hi ↦ (by
              rcases hi with ⟨_, h⟩ | ⟨_, _, h⟩
              · injection h with hτ _; subst hτ
                exact ⟨0, fun k _ ↦ Or.inr ⟨i, k, rfl⟩⟩
              · cases h),
            fun τ hτ' ↦ (by
              rcases hτ' with ⟨_, h⟩ | ⟨_, _, h⟩
              · injection h with hτ _; subst hτ
                exact ⟨0, fun n _ ↦ Or.inl ⟨Option.some n, rfl⟩⟩
              · cases h)⟩
        obtain ⟨_, hw, hB⟩ := mem_closure_iff.1 hy W hWo (Or.inl ⟨i', rfl⟩)
        rcases hB with ((rfl | ⟨_, _, rfl⟩) | ⟨_, rfl, _⟩) | ⟨_, _, _, rfl, _⟩ <;>
          (rcases hw with ⟨_, h⟩ | ⟨_, _, h⟩
           · first | (injection h with hτ' _; exact hτ hτ'.symm) | cases h
           · first | (injection h with hτ' _ _; exact hτ hτ'.symm) | cases h)
    | line τ' i' z =>
      rcases Int.even_or_odd z with ⟨m, rfl⟩ | ⟨m, rfl⟩
      · have hWo : IsOpen ({KhalimskySequenceInterval.line τ' i' (2 * m)} :
            Set KhalimskySequenceInterval) := by
          refine ⟨fun _ _ r hr ↦ ?_, fun _ h ↦ (by cases h), fun _ _ h ↦ (by cases h),
            fun _ h ↦ (by cases h)⟩
          injection (mem_singleton_iff.1 hr) with _ _ hr'; omega
        obtain ⟨_, hw, hB⟩ := mem_closure_iff.1 hy _ hWo (by rw [two_mul]; rfl)
        exact hnot.1 (by rw [← two_mul]; exact (mem_singleton_iff.1 hw) ▸ hB)
      · have hWo := isOpen_line_odd_triple τ' i' m
        obtain ⟨_, hw, hB⟩ := mem_closure_iff.1 hy _ hWo (Or.inr (Or.inl rfl))
        rcases hB with ((rfl | ⟨_, _, rfl⟩) | ⟨z', rfl, hle⟩) | ⟨n, hn, z', rfl, hle⟩
        · rcases hw with h | h | h <;> cases h
        · rcases hw with h | h | h <;> cases h
        · rcases hw with h | h | h <;> (injection h with hτ hi hm; subst hτ; subst hi)
          · by_cases heq : 2 * m + 1 = -(2 * (K Option.none : ℤ)) + 1
            · exact hnot.2 ⟨Option.none, heq ▸ rfl⟩
            · exact hnot.1 (Or.inl (Or.inr ⟨2 * m + 1, rfl, by omega⟩))
          · exact hnot.1 (Or.inl (Or.inr ⟨2 * m + 1, rfl, by omega⟩))
          · exact hnot.1 (Or.inl (Or.inr ⟨2 * m + 1, rfl, by omega⟩))
        · rcases hw with h | h | h <;> (injection h with hτ hi hm; subst hτ; subst hi)
          · by_cases heq : 2 * m + 1 = -(2 * (K (Option.some n) : ℤ)) + 1
            · exact hnot.2 ⟨Option.some n, heq ▸ rfl⟩
            · exact hnot.1 (Or.inr ⟨n, hn, 2 * m + 1, rfl, by omega⟩)
          · exact hnot.1 (Or.inr ⟨n, hn, 2 * m + 1, rfl, by omega⟩)
          · exact hnot.1 (Or.inr ⟨n, hn, 2 * m + 1, rfl, by omega⟩)
  intro y hy
  have hio : IsOpen (interior (closure B)) := isOpen_interior
  rcases hcl_sub (interior_subset hy) with hyB | ⟨i, rfl⟩
  · exact hyB
  · have hmem := (hio.1 τ₀ i (-(K i : ℤ)) (by
      simpa only [mul_neg] using hy)).2
    rcases hcl_sub (interior_subset hmem) with
        (((h | ⟨_, _, h⟩) | ⟨_, h, hle⟩) | ⟨_, _, _, h, hle⟩) | ⟨i', h⟩
    · cases h
    · cases h
    · injection h with _ hi hm; subst hi; omega
    · injection h with _ hi hm; subst hi; omega
    · injection h with _ hi hm; subst hi; omega

theorem semiregularSpace : SemiregularSpace KhalimskySequenceInterval := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ by
    have : interior (closure s) = s := hs
    rw [← this]; exact isOpen_interior) fun x U hxU hUo ↦ ?_⟩
  cases x with
  | line τ i z =>
    rcases Int.even_or_odd z with ⟨k, rfl⟩ | ⟨k, rfl⟩
    · refine ⟨{KhalimskySequenceInterval.line τ i (2 * k)}, isRegularOpen_line_even τ i k,
        by rw [two_mul]; rfl, singleton_subset_iff.2 (by rwa [← two_mul] at hxU)⟩
    · refine ⟨{KhalimskySequenceInterval.line τ i (2 * k),
        KhalimskySequenceInterval.line τ i (2 * k + 1),
        KhalimskySequenceInterval.line τ i (2 * k + 2)},
        isRegularOpen_line_odd τ i k, Or.inr (Or.inl rfl), ?_⟩
      rintro y (rfl | rfl | rfl)
      · exact (hUo.1 τ i k hxU).1
      · exact hxU
      · exact (hUo.1 τ i k hxU).2
  | top t => exact semiregular_top t hxU hUo
  | seq τ₀ i₀ =>
    cases i₀ with
    | some n₀ => exact semiregular_seq_some τ₀ n₀ hxU hUo
    | none => exact semiregular_seq_none τ₀ hxU hUo

end KhalimskySequenceIntervalClosures

/-! ## Section 6: `SolomonVariant.Space` and `SolomonVariantDouble.Space` -/

namespace SolomonVariantClosures

open TopologyByExample.SolomonSystem.Space

/-- `SolomonScattered` is first-countable. -/
private theorem solomonScattered_firstCountable : FirstCountableTopology SolomonScattered := by
  refine ⟨fun x ↦ ?_⟩
  cases x with
  | isolated i =>
    have hB : (𝓝 (isolated (d := Solomon.system) i)).HasBasis (fun _ : Unit ↦ True)
        (fun _ ↦ {isolated i}) := by
      rw [Filter.hasBasis_iff]
      intro U
      exact ⟨fun hU ↦ ⟨(), trivial, singleton_subset_iff.2 (mem_of_mem_nhds hU)⟩,
        fun ⟨_, _, hsub⟩ ↦ mem_of_superset ((isOpen_singleton_isolated i).mem_nhds rfl) hsub⟩
    exact hB.isCountablyGenerated
  | middle a =>
    -- `support a` is countable (it is a union of two countable sequences), so its finite subsets
    -- are countable!
    have hsup_c : (Solomon.system.support a).Countable := by
      have hleft : (a.2.val : Set ℝ).Countable := by
        obtain ⟨u, _, _, _, hu⟩ := Solomon.family_leftSequence a.2.property
        rw [← hu]
        exact countable_range u
      have hreal : (Solomon.realSupport a.1 a.2).Countable :=
        hleft.union (hleft.image (Solomon.reflect (a.1 : ℝ)))
      have hinj : Injective (fun x : SolomonInterval ↦ (x : ℝ)) := Subtype.val_injective
      exact hreal.preimage hinj
    have : Countable (Solomon.system.support a) := hsup_c.to_subtype
    let toF : Finset (Solomon.system.support a) → Finset SolomonInterval :=
      fun s ↦ s.map ⟨Subtype.val, Subtype.val_injective⟩
    have hB : (𝓝 (middle (d := Solomon.system) a)).HasBasis
        (fun _ : Finset (Solomon.system.support a) ↦ True)
        (fun F ↦ basic (d := Solomon.system) a (toF F)) := by
      rw [Filter.hasBasis_iff]
      intro U
      constructor
      · intro hU
        obtain ⟨W, hWU, hWo, haW⟩ := mem_nhds_iff.1 hU
        have hFfin : ({x ∈ Solomon.system.support a | isolated x ∉ W}).Finite := hWo.1 a haW
        have hpre_fin : ({x : Solomon.system.support a | isolated x.val ∉ W}).Finite :=
          hFfin.preimage Subtype.val_injective.injOn |>.subset fun x hx ↦ ⟨x.property, hx⟩
        refine ⟨hpre_fin.toFinset, trivial, fun z hz ↦ hWU ?_⟩
        rcases hz with rfl | ⟨x, ⟨hxsup, hxF⟩, rfl⟩
        · exact haW
        · by_contra hnot
          apply hxF
          exact Finset.mem_coe.2 (Finset.mem_map.2
            ⟨⟨x, hxsup⟩, hpre_fin.mem_toFinset.2 hnot, rfl⟩)
      · rintro ⟨F, -, hsub⟩
        exact mem_of_superset ((isOpen_basic a (toF F)).mem_nhds (mem_basic a (toF F))) hsub
    exact hB.isCountablyGenerated
  | apex =>
    let B (n : ℕ) : Set SolomonScattered :=
      height (d := Solomon.system) ⁻¹' Ioi (1 - 1 / ((n : ℝ) + 2))
    have hB : (𝓝 (apex (d := Solomon.system))).HasBasis (fun _ : ℕ ↦ True) B := by
      rw [Filter.hasBasis_iff]
      intro U
      constructor
      · intro hU
        obtain ⟨W, hWU, hWo, haW⟩ := mem_nhds_iff.1 hU
        obtain ⟨t, ht1, htsub⟩ := hWo.2 haW
        obtain ⟨n, hn⟩ := exists_nat_one_div_lt (show (0 : ℝ) < 1 - t by linarith)
        refine ⟨n, trivial, fun z hz ↦ hWU (htsub z ?_)⟩
        have h1 : 1 / ((n : ℝ) + 2) < 1 / ((n : ℝ) + 1) :=
          one_div_lt_one_div_of_lt (by positivity) (by linarith)
        change 1 - 1 / ((n : ℝ) + 2) < height z at hz
        linarith
      · rintro ⟨n, -, hsub⟩
        have hopen : IsOpen (B n) := isOpen_Ioi.preimage continuous_height
        have hmem : (apex (d := Solomon.system)) ∈ B n := by
          change 1 - 1 / ((n : ℝ) + 2) < 1
          have : (0 : ℝ) < 1 / ((n : ℝ) + 2) := by positivity
          linarith
        exact mem_of_superset (hopen.mem_nhds hmem) hsub
    exact hB.isCountablyGenerated

theorem firstCountableTopology : FirstCountableTopology SolomonVariant.Space := by
  have : FirstCountableTopology SolomonScattered := solomonScattered_firstCountable
  have : FirstCountableTopology (OnePoint ℕ) := by
    refine ⟨fun x ↦ ?_⟩
    induction x using OnePoint.rec with
    | coe n =>
      have hopen : IsOpen ({(n : OnePoint ℕ)} : Set (OnePoint ℕ)) :=
        OnePoint.isOpen_iff_of_notMem (by simp) |>.2 (isOpen_discrete _)
      have hB : (𝓝 (n : OnePoint ℕ)).HasBasis (fun _ : Unit ↦ True)
          (fun _ ↦ {(n : OnePoint ℕ)}) := by
        rw [Filter.hasBasis_iff]
        intro U
        exact ⟨fun hU ↦ ⟨(), trivial, singleton_subset_iff.2 (mem_of_mem_nhds hU)⟩,
          fun ⟨_, _, hsub⟩ ↦ mem_of_superset (hopen.mem_nhds rfl) hsub⟩
      exact hB.isCountablyGenerated
    | infty =>
      let B (N : ℕ) : Set (OnePoint ℕ) :=
        insert ∞ (((↑) : ℕ → OnePoint ℕ) '' {k : ℕ | N ≤ k})
      have hBo : ∀ N, IsOpen (B N) := fun N ↦ by
        rw [OnePoint.isOpen_iff_of_mem (Or.inl rfl)]
        refine ⟨isClosed_discrete _, ?_⟩
        have hcompl : (((↑) : ℕ → OnePoint ℕ) ⁻¹' B N)ᶜ = {k : ℕ | k < N} := by
          ext k; simp only [mem_compl_iff, mem_preimage, mem_insert_iff, coe_ne_infty, mem_image,
              mem_ofPred_eq, some_eq_iff, exists_eq_right, false_or, not_le, B]
        rw [hcompl]
        exact (finite_Iio N).isCompact
      have hB : (𝓝 (∞ : OnePoint ℕ)).HasBasis (fun _ : ℕ ↦ True) B := by
        rw [Filter.hasBasis_iff]
        intro U
        constructor
        · intro hU
          obtain ⟨W, hWU, hWo, hinfW⟩ := mem_nhds_iff.1 hU
          have hfin : (((↑) : ℕ → OnePoint ℕ) ⁻¹' W)ᶜ.Finite :=
            ((OnePoint.isOpen_iff_of_mem hinfW).1 hWo).2.finite_of_discrete
          refine ⟨hfin.toFinset.sup id + 1, trivial, fun z hz ↦ hWU ?_⟩
          rcases hz with rfl | ⟨k, hkN, rfl⟩
          · exact hinfW
          · by_contra hnot
            have hle : k ≤ hfin.toFinset.sup id :=
              Finset.le_sup (f := id) (hfin.mem_toFinset.2 hnot)
            change hfin.toFinset.sup id + 1 ≤ k at hkN
            omega
        · rintro ⟨N, -, hsub⟩
          exact mem_of_superset ((hBo N).mem_nhds (Or.inl rfl)) hsub
      exact hB.isCountablyGenerated
  exact (Topology.IsInducing.mk rfl :
    Topology.IsInducing (Subtype.val :
      SolomonVariant.Space → SolomonScattered × OnePoint ℕ)).firstCountableTopology

theorem mk_eq_continuum : #SolomonVariant.Space = 𝔠 := by
  refine le_antisymm ?_ ?_
  · have hMiddle : #Solomon.Middle ≤ 𝔠 := by
      have hfam : ∀ r : SolomonInterval, #(Solomon.family r) ≤ 𝔠 := fun r ↦ by
        let g : Solomon.family r → (ℕ → ℝ) := fun s ↦
          Classical.choose (Solomon.family_leftSequence s.property)
        have hinj : Injective g := fun a b h ↦ by
          have ha := (Classical.choose_spec (Solomon.family_leftSequence a.property)).2.2.2
          have hb := (Classical.choose_spec (Solomon.family_leftSequence b.property)).2.2.2
          exact Subtype.ext (ha.symm.trans ((congrArg range h).trans hb))
        calc #(Solomon.family r) ≤ #(ℕ → ℝ) := Cardinal.mk_le_of_injective hinj
          _ = 𝔠 ^ ℵ₀ := by
            rw [Cardinal.mk_pi, Cardinal.prod_const, Cardinal.lift_id, Cardinal.mk_real,
              Cardinal.mk_nat, Cardinal.lift_id]
          _ = 𝔠 := by
            rw [← Cardinal.two_power_aleph0, ← Cardinal.power_mul, Cardinal.mul_eq_self le_rfl]
      have hsum : #Solomon.Middle = Cardinal.sum fun r : SolomonInterval ↦ #(Solomon.family r) :=
        Cardinal.mk_sigma _
      rw [hsum]
      calc (Cardinal.sum fun r : SolomonInterval ↦ #(Solomon.family r))
          ≤ Cardinal.sum (fun _ : SolomonInterval ↦ 𝔠) :=
            Cardinal.sum_le_sum (fun r ↦ #(Solomon.family r)) (fun _ ↦ 𝔠) hfam
        _ = #SolomonInterval * 𝔠 := by
          rw [Cardinal.sum_const, Cardinal.lift_id, Cardinal.lift_id]
        _ = 𝔠 := by
          rw [Cardinal.mk_Ioo_real zero_lt_one,
            Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le]
    have hSol : #SolomonScattered ≤ 𝔠 := by
      let f : SolomonScattered → Option (SolomonInterval ⊕ Solomon.Middle)
        | .apex => Option.none
        | .isolated x => Option.some (Sum.inl x)
        | .middle a => Option.some (Sum.inr a)
      have hinj : Injective f := by
        rintro (x₁ | a₁ | ⟨⟩) (x₂ | a₂ | ⟨⟩) h <;> dsimp [f] at h
        · exact congrArg isolated (Sum.inl.inj (Option.some.inj h))
        · cases h
        · cases h
        · cases h
        · exact congrArg middle (Sum.inr.inj (Option.some.inj h))
        · cases h
        · cases h
        · cases h
        · rfl
      refine (Cardinal.mk_le_of_injective hinj).trans ?_
      rw [Cardinal.mk_option, Cardinal.mk_sum, Cardinal.lift_id, Cardinal.lift_id,
        Cardinal.mk_Ioo_real zero_lt_one]
      have h1 : 𝔠 + #Solomon.Middle ≤ 𝔠 :=
        (add_le_add le_rfl hMiddle).trans_eq (Cardinal.add_eq_self Cardinal.aleph0_lt_continuum.le)
      exact (add_le_add h1
        (Cardinal.one_lt_aleph0.le.trans Cardinal.aleph0_lt_continuum.le)).trans_eq
        (Cardinal.add_eq_self Cardinal.aleph0_lt_continuum.le)
    have hOnePt : #(OnePoint ℕ) = ℵ₀ := by
      change #(Option ℕ) = ℵ₀
      rw [Cardinal.mk_option, Cardinal.mk_nat]
      exact Cardinal.add_eq_left le_rfl Cardinal.one_lt_aleph0.le
    calc #SolomonVariant.Space ≤ #(SolomonScattered × OnePoint ℕ) := Cardinal.mk_subtype_le _
      _ = #SolomonScattered * #(OnePoint ℕ) := by
        rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id]
      _ ≤ 𝔠 * 𝔠 := mul_le_mul' hSol (hOnePt.le.trans Cardinal.aleph0_lt_continuum.le)
      _ = 𝔠 := Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le
  · rw [← Cardinal.mk_Ioo_real zero_lt_one]
    exact Cardinal.mk_le_of_injective
      (f := fun x : SolomonInterval ↦ IsolatedLevels.sample SolomonVariant.reservoir (isolated x) 0)
      (fun a b h ↦ by
        have h1 := congrArg (IsolatedLevels.proj SolomonVariant.reservoir) h
        simp only [IsolatedLevels.proj_sample] at h1
        exact isolated.inj h1)

theorem not_ccc :
    ¬(∀ S : Set (Set SolomonVariant.Space),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  intro hccc
  let pt (x : SolomonInterval) : SolomonVariant.Space :=
    ⟨(isolated x, (0 : ℕ)), by simp [SolomonVariant.reservoir]⟩
  have hopen : ∀ x : SolomonInterval, IsOpen ({pt x} : Set SolomonVariant.Space) := fun x ↦ by
    have hU : IsOpen (({isolated (d := Solomon.system) x} : Set SolomonScattered) ×ˢ
        ({((0 : ℕ) : OnePoint ℕ)} : Set (OnePoint ℕ))) :=
      (isOpen_singleton_isolated x).prod
        ((OnePoint.isOpen_iff_of_notMem (by simp)).2 (isOpen_discrete _))
    have hpre : Subtype.val ⁻¹' (({isolated (d := Solomon.system) x} : Set SolomonScattered) ×ˢ
        ({((0 : ℕ) : OnePoint ℕ)} : Set (OnePoint ℕ))) = {pt x} := by
      ext z
      simp only [mem_preimage, mem_prod, mem_singleton_iff]
      constructor
      · rintro ⟨h1, h2⟩; exact Subtype.ext (Prod.ext h1 h2)
      · rintro rfl; exact ⟨rfl, rfl⟩
    rw [← hpre]
    exact hU.preimage continuous_subtypeVal
  let S : Set (Set SolomonVariant.Space) := range fun x : SolomonInterval ↦ ({pt x} : Set _)
  have hSc : S.Countable := hccc S (by
    rintro _ ⟨x, rfl⟩; exact ⟨hopen x, singleton_nonempty _⟩) (by
    rintro _ ⟨x₁, rfl⟩ _ ⟨x₂, rfl⟩ hne
    change Disjoint _ _
    rw [Set.disjoint_left]
    rintro p hp1 hp2
    have h12 : pt x₁ = pt x₂ := (mem_singleton_iff.1 hp1).symm.trans (mem_singleton_iff.1 hp2)
    have hx : x₁ = x₂ := isolated.inj (congrArg (fun z : SolomonVariant.Space ↦ z.val.1) h12)
    exact hne (hx ▸ rfl))
  have : Countable S := hSc.to_subtype
  have hIc : Countable SolomonInterval := Function.Injective.countable
    (f := fun x : SolomonInterval ↦ (⟨{pt x}, ⟨x, rfl⟩⟩ : S)) (fun a b h ↦ by
      have h1 : pt a = pt b := singleton_injective (congrArg Subtype.val h)
      exact isolated.inj (congrArg (fun z : SolomonVariant.Space ↦ z.val.1) h1))
  exact Cardinal.aleph0_lt_continuum.not_ge
    ((Cardinal.mk_Ioo_real zero_lt_one) ▸ Cardinal.mk_le_aleph0)

theorem not_normalSpace : ¬NormalSpace SolomonVariant.Space := by
  intro h
  let _ := h
  let F₁ : Set SolomonVariant.Space :=
    IsolatedLevels.proj SolomonVariant.reservoir ⁻¹' Solomon.fibres (range ((↑) : ℚ → ℝ))
  let F₂ : Set SolomonVariant.Space :=
    IsolatedLevels.proj SolomonVariant.reservoir ⁻¹' Solomon.fibres {x | Irrational x}
  have hF₁ : IsClosed F₁ :=
    (Solomon.isClosed_fibres _).preimage (IsolatedLevels.continuous_proj _)
  have hF₂ : IsClosed F₂ :=
    (Solomon.isClosed_fibres _).preimage (IsolatedLevels.continuous_proj _)
  have hdis : Disjoint F₁ F₂ := by
    rw [Set.disjoint_left]
    rintro z ⟨a, ha, hza⟩ ⟨b, hb, hzb⟩
    have hab : b = a := middle.inj (hzb.trans hza.symm)
    subst hab
    exact hb.2 ha.2
  obtain ⟨U, V, hUo, hVo, hF₁U, hF₂V, hUV⟩ := normal_separation hF₁ hF₂ hdis
  let U' := IsolatedLevels.trace SolomonVariant.reservoir U
  let V' := IsolatedLevels.trace SolomonVariant.reservoir V
  have hU'o : IsOpen U' :=
    IsolatedLevels.isOpen_trace _ (fun _ ↦ SolomonVariant.isOpen_singleton_of_mem) hUo
  have hV'o : IsOpen V' :=
    IsolatedLevels.isOpen_trace _ (fun _ ↦ SolomonVariant.isOpen_singleton_of_mem) hVo
  have hRU : Solomon.fibres (range ((↑) : ℚ → ℝ)) ⊆ U' := by
    rw [← IsolatedLevels.trace_preimage SolomonVariant.reservoir (Solomon.fibres _)]
    exact IsolatedLevels.trace_mono _ hF₁U
  have hIV : Solomon.fibres {x | Irrational x} ⊆ V' := by
    rw [← IsolatedLevels.trace_preimage SolomonVariant.reservoir (Solomon.fibres _)]
    exact IsolatedLevels.trace_mono _ hF₂V
  have hUd := Solomon.dense_window_preimage_interior Rat.denseRange_cast hU'o hRU
  have hVd := Solomon.dense_window_preimage_interior dense_irrational hV'o hIV
  obtain ⟨x, hxU, hxV⟩ := (hUd.inter_of_isOpen_left hVd isOpen_interior).nonempty
  have hmemU' : Solomon.windowIsolated x ∈ U' :=
    (interior_subset (s := Solomon.windowIsolated ⁻¹' U') hxU)
  have hmemV' : Solomon.windowIsolated x ∈ V' :=
    (interior_subset (s := Solomon.windowIsolated ⁻¹' V') hxV)
  obtain ⟨n, hnU, hnV⟩ :=
    (Ultrafilter.nonempty_of_mem (Filter.inter_mem hmemU' hmemV'))
  exact hUV.le_bot ⟨hnU, hnV⟩

theorem not_limitPointCompact :
    ¬(∀ s : Set SolomonVariant.Space, s.Infinite → ∃ x, AccPt x (𝓟 s)) := by
  intro h
  let pts (k : ℕ) : SolomonInterval := ⟨1 / ((k : ℝ) + 2), by positivity, by
    rw [div_lt_one (by positivity)]; linarith⟩
  let s : Set SolomonVariant.Space :=
    range fun k : ℕ ↦ (⟨(isolated (pts k), (0 : ℕ)), by simp [SolomonVariant.reservoir]⟩ :
      SolomonVariant.Space)
  have hsinf : s.Infinite := Set.infinite_range_of_injective fun a b hab ↦ by
    have h1 := isolated.inj (congrArg (fun z : SolomonVariant.Space ↦ z.val.1) hab)
    have hval := congrArg Subtype.val h1
    dsimp only [pts] at hval
    have ha : (0 : ℝ) < (a : ℝ) + 2 := by positivity
    have hb : (0 : ℝ) < (b : ℝ) + 2 := by positivity
    have : (a : ℝ) + 2 = (b : ℝ) + 2 := by
      have := (div_eq_div_iff ha.ne' hb.ne').1 hval; linarith
    exact_mod_cast (show (a : ℝ) = (b : ℝ) by linarith)
  obtain ⟨z, hz⟩ := h s hsinf
  -- Level `0` is clopen and discrete, so `z` can't be on level `≠ 0` and can't be an accPt on `0`!
  by_cases h0 : IsolatedLevels.level SolomonVariant.reservoir z = (0 : ℕ)
  · have hU : IsOpen (({z.val.1} : Set SolomonScattered) ×ˢ
        ({((0 : ℕ) : OnePoint ℕ)} : Set (OnePoint ℕ))) := by
      have hres : z.val.1 ∈ SolomonVariant.reservoir := by
        by_contra hnot
        have hinf := z.property.2 hnot
        exact OnePoint.coe_ne_infty 0 (h0.symm.trans hinf)
      exact (SolomonVariant.isOpen_singleton_of_mem hres).prod
        ((OnePoint.isOpen_iff_of_notMem (by simp)).2 (isOpen_discrete _))
    let W : Set SolomonVariant.Space :=
      Subtype.val ⁻¹' (({z.val.1} : Set SolomonScattered) ×ˢ
        ({((0 : ℕ) : OnePoint ℕ)} : Set (OnePoint ℕ)))
    have hWo : IsOpen W := hU.preimage continuous_subtypeVal
    obtain ⟨y, ⟨⟨hy1, hy2⟩, _⟩, hyne⟩ :=
      accPt_iff_nhds.1 hz W (hWo.mem_nhds ⟨rfl, h0⟩)
    exact hyne (Subtype.ext (Prod.ext hy1 (hy2.trans h0.symm)))
  · let W : Set SolomonVariant.Space :=
      IsolatedLevels.level SolomonVariant.reservoir ⁻¹' ({((0 : ℕ) : OnePoint ℕ)}ᶜ)
    have hWo : IsOpen W :=
      isClosed_singleton.isOpen_compl.preimage (IsolatedLevels.continuous_level _)
    obtain ⟨y, ⟨hyW, ⟨k, rfl⟩⟩, _⟩ := accPt_iff_nhds.1 hz W (hWo.mem_nhds h0)
    exact hyW rfl

theorem not_pseudocompactSpace : ¬PseudocompactSpace SolomonVariant.Space := by
  classical
  intro h
  -- `level⁻¹({0})` is clopen and discrete, so send `(isolated x, 0) ↦ 1 / x` and `0` elsewhere!
  let fFun : SolomonVariant.Space → ℝ := fun z ↦
    if IsolatedLevels.level SolomonVariant.reservoir z = (0 : ℕ) then
      1 / SolomonVariant.coord z
    else 0
  have hf_cont : Continuous fFun := by
    rw [continuous_iff_continuousAt]
    intro z
    by_cases h0 : IsolatedLevels.level SolomonVariant.reservoir z = (0 : ℕ)
    · have hres : z.val.1 ∈ SolomonVariant.reservoir := by
        by_contra hnot
        exact OnePoint.coe_ne_infty 0 (h0.symm.trans (z.property.2 hnot))
      have hopen : IsOpen ({z} : Set SolomonVariant.Space) := by
        have hU : IsOpen (({z.val.1} : Set SolomonScattered) ×ˢ
            ({((0 : ℕ) : OnePoint ℕ)} : Set (OnePoint ℕ))) :=
          (SolomonVariant.isOpen_singleton_of_mem hres).prod
            ((OnePoint.isOpen_iff_of_notMem (by simp)).2 (isOpen_discrete _))
        have hpre : Subtype.val ⁻¹' (({z.val.1} : Set SolomonScattered) ×ˢ
            ({((0 : ℕ) : OnePoint ℕ)} : Set (OnePoint ℕ))) = {z} := by
          ext w
          simp only [mem_preimage, mem_prod, mem_singleton_iff]
          exact ⟨fun ⟨h1, h2⟩ ↦ Subtype.ext (Prod.ext h1 (h2.trans h0.symm)),
            by rintro rfl; exact ⟨rfl, h0⟩⟩
        rw [← hpre]
        exact hU.preimage continuous_subtypeVal
      rw [ContinuousAt, tendsto_nhds]
      intro U hUo hUz
      exact mem_of_superset (hopen.mem_nhds rfl) (fun w hw ↦ (mem_singleton_iff.1 hw).symm ▸ hUz)
    · have hW : IsOpen (IsolatedLevels.level SolomonVariant.reservoir ⁻¹'
          ({((0 : ℕ) : OnePoint ℕ)}ᶜ)) :=
        isClosed_singleton.isOpen_compl.preimage (IsolatedLevels.continuous_level _)
      rw [ContinuousAt, tendsto_nhds]
      intro U hUo hUz
      refine mem_of_superset (hW.mem_nhds h0) fun w hw ↦ ?_
      have hfw : fFun w = 0 := ite_eq_right_iff.2 fun hc ↦ (hw hc).elim
      have hfz : fFun z = 0 := ite_eq_right_iff.2 fun hc ↦ (h0 hc).elim
      rw [hfz] at hUz
      change fFun w ∈ U
      rw [hfw]
      exact hUz
  obtain ⟨⟨M, hM⟩, _⟩ := h.bddAbove_and_bddBelow_range ⟨fFun, hf_cont⟩
  obtain ⟨k, hk⟩ := exists_nat_gt M
  let x : SolomonInterval := ⟨1 / ((k : ℝ) + 2), by positivity, by
    rw [div_lt_one (by positivity)]; linarith⟩
  let z : SolomonVariant.Space :=
    ⟨(isolated x, (0 : ℕ)), by simp [SolomonVariant.reservoir]⟩
  have hfz : fFun z = (k : ℝ) + 2 := by
    have h0 : IsolatedLevels.level SolomonVariant.reservoir z = (0 : ℕ) := rfl
    dsimp only [fFun]
    rw [ite_eq_left_iff.2 fun hc ↦ (hc h0).elim]
    change 1 / (1 / ((k : ℝ) + 2)) = (k : ℝ) + 2
    field_simp
  have hle : fFun z ≤ M := hM ⟨z, rfl⟩
  linarith

/-- Helper: `k ↦ (isolated (1 - 1 / (k + 2)), k)` is an injective sequence converging to `tip`. -/
private theorem exists_nontrivial_seq_tendsto_tip :
    ∃ u : ℕ → SolomonVariant.Space, Injective u ∧ Tendsto u atTop (𝓝 SolomonVariant.tip) := by
  let x (k : ℕ) : SolomonInterval := ⟨1 - 1 / ((k : ℝ) + 2), by
    have : 1 / ((k : ℝ) + 2) < 1 := by rw [div_lt_one (by positivity)]; linarith
    linarith, by
    have : (0 : ℝ) < 1 / ((k : ℝ) + 2) := by positivity
    linarith⟩
  let u (k : ℕ) : SolomonVariant.Space :=
    ⟨(isolated (x k), (k : ℕ)), by simp [SolomonVariant.reservoir]⟩
  refine ⟨u, fun a b hab ↦ ?_, ?_⟩
  · have h2 := congrArg (fun z : SolomonVariant.Space ↦ z.val.2) hab
    exact OnePoint.coe_injective h2
  · rw [tendsto_subtype_rng]
    have htip : SolomonVariant.tip.val = (apex (d := Solomon.system), (∞ : OnePoint ℕ)) := by
      have hnm : (apex (d := Solomon.system)) ∉ SolomonVariant.reservoir := by
        rintro ⟨_, h⟩; cases h
      simp only [SolomonVariant.tip, IsolatedLevels.sample, hnm, ↓reduceDIte]
    rw [htip, nhds_prod_eq, tendsto_prod_iff']
    refine ⟨?_, ?_⟩
    · rw [tendsto_atTop_nhds]
      intro U haU hUo
      obtain ⟨t, ht1, htsub⟩ := hUo.2 haU
      obtain ⟨N, hN⟩ := exists_nat_one_div_lt (show (0 : ℝ) < 1 - t by linarith)
      refine ⟨N, fun k hk ↦ htsub _ ?_⟩
      change t < 1 - 1 / ((k : ℝ) + 2)
      have hle : (N : ℝ) + 1 ≤ (k : ℝ) + 2 := by
        have : (N : ℝ) ≤ (k : ℝ) := Nat.cast_le.2 hk
        linarith
      have h1 : 1 / ((k : ℝ) + 2) ≤ 1 / ((N : ℝ) + 1) :=
        one_div_le_one_div_of_le (by positivity) hle
      linarith
    · rw [tendsto_atTop_nhds]
      intro U hinfU hUo
      have hfin : (((↑) : ℕ → OnePoint ℕ) ⁻¹' U)ᶜ.Finite :=
        ((OnePoint.isOpen_iff_of_mem hinfU).1 hUo).2.finite_of_discrete
      refine ⟨hfin.toFinset.sup id + 1, fun k hk ↦ ?_⟩
      by_contra hnot
      have hle : k ≤ hfin.toFinset.sup id := Finset.le_sup (f := id) (hfin.mem_toFinset.2 hnot)
      omega

theorem not_anticompactSpace : ¬AnticompactSpace SolomonVariant.Space := by
  intro h
  obtain ⟨u, hu_inj, hu_tend⟩ := exists_nontrivial_seq_tendsto_tip
  have hKc : IsCompact (insert SolomonVariant.tip (range u)) :=
    hu_tend.isCompact_insert_range
  exact (Set.infinite_range_of_injective hu_inj)
    ((h.finite_of_isCompact _ hKc).subset (subset_insert _ _))

theorem not_sequentiallyDiscreteSpace : ¬SequentiallyDiscreteSpace SolomonVariant.Space := by
  intro h
  obtain ⟨u, hu_inj, hu_tend⟩ := exists_nontrivial_seq_tendsto_tip
  obtain ⟨N, hN⟩ :=
    Filter.eventually_atTop.1 (h.eventually_eq_of_tendsto u SolomonVariant.tip hu_tend)
  have hEq : u N = u (N + 1) := (hN N le_rfl).trans (hN (N + 1) (Nat.le_succ N)).symm
  have := hu_inj hEq
  omega

theorem not_countablyParacompactSpace : ¬CountablyParacompactSpace SolomonVariant.Space := by
  intro h
  -- Use decreasing closed sets `F n = proj⁻¹(Solomon.fibres (Solomon.rationalLevels n))`.
  let F (n : ℕ) : Set SolomonVariant.Space :=
    IsolatedLevels.proj SolomonVariant.reservoir ⁻¹' Solomon.fibres (Solomon.rationalLevels n)
  have hFcl : ∀ n, IsClosed (F n) := fun n ↦
    (Solomon.isClosed_fibres _).preimage (IsolatedLevels.continuous_proj _)
  have hFanti : Antitone F := fun m n hmn ↦
    preimage_mono (Solomon.antitone_rationalFibres hmn)
  have hFinter : ⋂ n, F n = ∅ := by
    rw [← preimage_iInter, Solomon.iInter_rationalFibres, preimage_empty]
  -- `{ (F n)ᶜ | n : ℕ }` is a countable open cover; take a locally finite open refinement `W`.
  let U : Set (Set SolomonVariant.Space) := range fun n : ℕ ↦ (F n)ᶜ
  have hUc : U.Countable := countable_range _
  have hUo : ∀ u ∈ U, IsOpen u := by rintro _ ⟨n, rfl⟩; exact (hFcl n).isOpen_compl
  have hUcov : ⋃₀ U = Set.univ := by
    rw [sUnion_range, ← compl_iInter, hFinter, compl_empty]
  obtain ⟨W, hWo, hWcov, hWlf, hWref⟩ := h.locallyFinite_refinement U hUc hUo hUcov
  have hidx_ex : ∀ w : W, ∃ n : ℕ, (w : Set SolomonVariant.Space) ⊆ (F n)ᶜ := fun w ↦ by
    obtain ⟨u, ⟨n, rfl⟩, hsub⟩ := hWref w.val w.property
    exact ⟨n, hsub⟩
  choose idx hidx using hidx_ex
  let G (n : ℕ) : Set SolomonVariant.Space := ⋃ (w : W) (_ : n < idx w), (w : Set _)
  have hGo : ∀ n, IsOpen (G n) := fun n ↦
    isOpen_iUnion fun w ↦ isOpen_iUnion fun _ ↦ hWo w.val w.property
  have hFG : ∀ n, F n ⊆ G n := fun n z hz ↦ by
    obtain ⟨w, hwW, hzw⟩ := mem_sUnion.1 (hWcov.symm ▸ mem_univ z)
    have hgt : n < idx ⟨w, hwW⟩ := by
      by_contra hle
      exact hidx ⟨w, hwW⟩ hzw (hFanti (not_lt.1 hle) hz)
    exact mem_iUnion₂.2 ⟨⟨w, hwW⟩, hgt, hzw⟩
  have hGinter : ⋂ n, closure (G n) = ∅ := by
    rw [eq_empty_iff_forall_notMem]
    intro z hz
    obtain ⟨O, hO_nhds, hOfin⟩ := hWlf z
    obtain ⟨V, hVO, hVo, hzV⟩ := mem_nhds_iff.1 hO_nhds
    let N := hOfin.toFinset.sup idx + 1
    have hzcl : z ∈ closure (G N) := mem_iInter.1 hz N
    obtain ⟨y, hyV, hyG⟩ := mem_closure_iff.1 hzcl V hVo hzV
    obtain ⟨w, hwN, hyw⟩ := mem_iUnion₂.1 hyG
    have hw_mem : w ∈ hOfin.toFinset := hOfin.mem_toFinset.2 ⟨y, hyw, hVO hyV⟩
    have hle : idx w ≤ hOfin.toFinset.sup idx := Finset.le_sup (f := idx) hw_mem
    dsimp only [N] at hwN
    omega
  -- Now trace `G n` down to `SolomonScattered`: `T n = trace (G n)` is open containing
  -- `Solomon.fibres (Solomon.rationalLevels n)`, so `interior (windowIsolated ⁻¹' T n)` is dense
  -- open in `Solomon.Window`!
  let T (n : ℕ) : Set SolomonScattered := IsolatedLevels.trace SolomonVariant.reservoir (G n)
  have hTo : ∀ n, IsOpen (T n) := fun n ↦
    IsolatedLevels.isOpen_trace _ (fun _ ↦ SolomonVariant.isOpen_singleton_of_mem) (hGo n)
  have hdense : ∀ n, Dense (interior (Solomon.windowIsolated ⁻¹' T n)) := fun n ↦ by
    refine Solomon.dense_window_preimage_interior (Solomon.dense_rationalLevels n) (hTo n) ?_
    rw [← IsolatedLevels.trace_preimage SolomonVariant.reservoir
      (Solomon.fibres (Solomon.rationalLevels n))]
    exact IsolatedLevels.trace_mono _ (hFG n)
  have : BaireSpace Solomon.Window := isOpen_Ioo.baireSpace
  obtain ⟨x₀, hx₀⟩ :=
    (dense_iInter_of_isOpen (fun _ ↦ isOpen_interior) hdense).nonempty
  -- Pick any middle point `a ∈ family (windowPoint x₀)`: `(middle ⟨windowPoint x₀, a⟩, ∞)` lies
  -- in `closure (G n)` for every `n`, contradicting `hGinter`!
  have hex_left : ∃ s, Solomon.LeftSequence (Solomon.windowPoint x₀) s := by
    obtain ⟨s, hs, _⟩ := Solomon.exists_leftSequence_subset (r := Solomon.windowPoint x₀)
      (B := Set.univ) (fun a ha ↦ ⟨(a + (Solomon.windowPoint x₀ : ℝ)) / 2, trivial,
        by linarith, by linarith⟩)
    exact ⟨s, hs⟩
  obtain ⟨s₀, hs₀⟩ := hex_left
  obtain ⟨t₀, ht₀fam, _⟩ := Solomon.family_meets hs₀
  let m₀ : Solomon.Middle := ⟨Solomon.windowPoint x₀, ⟨t₀, ht₀fam⟩⟩
  let z₀ : SolomonVariant.Space :=
    IsolatedLevels.sample SolomonVariant.reservoir (middle m₀) 0
  have hz₀_cl : ∀ n, z₀ ∈ closure (G n) := fun n ↦ by
    rw [mem_closure_iff]
    intro U hUo hz₀U
    obtain ⟨W, hWo, hWU⟩ := isOpen_induced_iff.1 hUo
    have hz₀W : ((middle m₀ : SolomonScattered), (∞ : OnePoint ℕ)) ∈ W := by
      have hnm : (middle (d := Solomon.system) m₀) ∉ SolomonVariant.reservoir := by
        rintro ⟨_, h⟩; cases h
      have hval : z₀.val = (middle m₀, ∞) := by simp only [IsolatedLevels.sample, hnm, ↓reduceDIte,
          z₀]
      rw [← hWU] at hz₀U
      exact hval ▸ hz₀U
    obtain ⟨U₁, U₂, hU₁o, hU₂o, hmU₁, hinfU₂, hprod⟩ := isOpen_prod_iff.1 hWo _ _ hz₀W
    -- `x₀ ∈ interior (windowIsolated ⁻¹' T n)` gives an open interval around `x₀` in `T n`.
    have hx₀n : x₀ ∈ interior (Solomon.windowIsolated ⁻¹' T n) := mem_iInter.1 hx₀ n
    obtain ⟨ε, hεpos, hball⟩ := Metric.isOpen_iff.1 isOpen_interior x₀ hx₀n
    -- `t₀` is a `LeftSequence (windowPoint x₀)`, so it has infinitely many elements in
    -- `(x₀ - ε, x₀) ∩ Window`, hence one NOT in the finite set `support m₀ \ (isolated ⁻¹' U₁)`!
    obtain ⟨u, hu_mono, hu_mem, hu_tend, hu_range⟩ := Solomon.family_leftSequence ht₀fam
    have hfin_bad : ({y ∈ Solomon.system.support m₀ | isolated y ∉ U₁}).Finite := hU₁o.1 m₀ hmU₁
    have hwin_open : IsOpen (Ioo ((x₀ : ℝ) - ε) (x₀ : ℝ) ∩ Ioo (1 / 4 : ℝ) (1 / 2)) :=
      isOpen_Ioo.inter isOpen_Ioo
    have hev : ∀ᶠ k in atTop, u k ∈ Ioo ((x₀ : ℝ) - ε) (x₀ : ℝ) ∩ Ioo (1 / 4 : ℝ) (1 / 2) := by
      have h1 : ∀ᶠ k in atTop, (x₀ : ℝ) - ε < u k :=
        hu_tend (Ioi_mem_nhds (show (x₀ : ℝ) - ε < (Solomon.windowPoint x₀ : ℝ) by
          change (x₀ : ℝ) - ε < (x₀ : ℝ); linarith))
      have h2 : ∀ᶠ k in atTop, u k ∈ Ioo (1 / 4 : ℝ) (1 / 2) :=
        hu_tend (isOpen_Ioo.mem_nhds x₀.property)
      filter_upwards [h1, h2] with k hk1 hk2
      exact ⟨⟨hk1, (hu_mem k).2⟩, hk2⟩
    obtain ⟨K₁, hK₁⟩ := Filter.eventually_atTop.1 hev
    have hinf_good : ({k : ℕ | K₁ ≤ k}).Infinite := Set.Ici_infinite K₁
    have hfin_u : (u ⁻¹' ((fun y : SolomonInterval ↦ (y : ℝ)) ''
        {y ∈ Solomon.system.support m₀ | isolated y ∉ U₁})).Finite :=
      (hfin_bad.image _).preimage hu_mono.injective.injOn
    obtain ⟨k, hkK₁, hk_not⟩ := (hinf_good.sdiff hfin_u).nonempty
    obtain ⟨⟨hk_lo, hk_hi⟩, hk_win⟩ := hK₁ k hkK₁
    let xk : Solomon.Window := ⟨u k, hk_win⟩
    have hxk_in : xk ∈ interior (Solomon.windowIsolated ⁻¹' T n) := hball (by
      rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_lt]
      exact ⟨by dsimp only [xk]; linarith, by dsimp only [xk]; linarith⟩)
    have hxk_T : Solomon.windowIsolated xk ∈ T n :=
      interior_subset (s := Solomon.windowIsolated ⁻¹' T n) hxk_in
    have hxk_U₁ : isolated (Solomon.windowPoint xk) ∈ U₁ := by
      by_contra hnot
      apply hk_not
      refine ⟨Solomon.windowPoint xk, ⟨?_, hnot⟩, rfl⟩
      exact Or.inl (by change u k ∈ t₀; rw [← hu_range]; exact ⟨k, rfl⟩)
    have hU₂_cofin : {j : ℕ | (j : OnePoint ℕ) ∈ U₂} ∈ Ultrafilter.of (cofinite : Filter ℕ) := by
      have hvlim : Tendsto ((↑) : ℕ → OnePoint ℕ) cofinite (𝓝 ∞) := by
        simpa only [coclosedCompact_eq_cocompact, cocompact_eq_cofinite] using
          (OnePoint.tendsto_coe_infty (X := ℕ))
      exact (Ultrafilter.of_le (cofinite : Filter ℕ)) (hvlim (hU₂o.mem_nhds hinfU₂))
    obtain ⟨j, hjG, hjU₂⟩ := Ultrafilter.nonempty_of_mem (Filter.inter_mem hxk_T hU₂_cofin)
    have hsample_eq : IsolatedLevels.sample SolomonVariant.reservoir
        (Solomon.windowIsolated xk) j =
        ⟨(isolated (Solomon.windowPoint xk), (j : ℕ)), by simp [SolomonVariant.reservoir]⟩ := by
      have hmem : Solomon.windowIsolated xk ∈ SolomonVariant.reservoir := ⟨_, rfl⟩
      simp only [IsolatedLevels.sample, hmem, ↓reduceDIte]
      rfl
    refine ⟨IsolatedLevels.sample SolomonVariant.reservoir (Solomon.windowIsolated xk) j, ?_, hjG⟩
    rw [← hWU, hsample_eq]
    exact hprod ⟨hxk_U₁, hjU₂⟩
  exact (eq_empty_iff_forall_notMem.1 hGinter z₀) (mem_iInter.2 hz₀_cl)

/-- Helper: given a sequence of `Solomon.family (1/2)` sets, construct a rational left sequence
converging to `1/2` that is eventually disjoint from each `f k`. -/
private theorem exists_rat_leftSequence_avoiding
    (r : SolomonInterval) (hr : (r : ℝ) = 1 / 2)
    (f : ℕ → Set ℝ) (hf_fam : ∀ k, ∃ s : Solomon.family r, f k = s.val) :
    ∃ q : ℕ → ℚ,
      (∀ n : ℕ, (1 / 2 : ℝ) - 1 / ((n : ℝ) + 3) < (q n : ℝ) ∧
        (q n : ℝ) < (1 / 2 : ℝ) - 1 / ((n : ℝ) + 4)) ∧
      (∀ n k, k ≤ n → (q n : ℝ) ∉ f k) ∧
      Solomon.LeftSequence r (range fun n : ℕ ↦ (q n : ℝ)) := by
  classical
  have hex_q : ∀ n : ℕ, ∃ q : ℚ,
      (1 / 2 : ℝ) - 1 / ((n : ℝ) + 3) < (q : ℝ) ∧
      (q : ℝ) < (1 / 2 : ℝ) - 1 / ((n : ℝ) + 4) ∧
      ∀ k ≤ n, (q : ℝ) ∉ f k := by
    intro n
    have hfin : (⋃ k ∈ Finset.range (n + 1),
        {x ∈ f k | x < (1 / 2 : ℝ) - 1 / ((n : ℝ) + 4)}).Finite := by
      refine (Finset.range (n + 1)).finite_toSet.biUnion fun k _ ↦ ?_
      obtain ⟨s, hs⟩ := hf_fam k
      rw [hs]
      obtain ⟨u, _, _, hu_tend, hu_range⟩ := Solomon.family_leftSequence s.property
      have hev : ∀ᶠ m in atTop, (1 / 2 : ℝ) - 1 / ((n : ℝ) + 4) < u m :=
        hu_tend (Ioi_mem_nhds (by
          rw [hr]
          have : (0 : ℝ) < 1 / ((n : ℝ) + 4) := by positivity
          linarith))
      obtain ⟨M, hM⟩ := Filter.eventually_atTop.1 hev
      refine ((Finset.range M).image u).finite_toSet.subset fun x ⟨hx1, hx2⟩ ↦ ?_
      rw [← hu_range] at hx1
      obtain ⟨m, rfl⟩ := hx1
      refine Finset.mem_coe.2 (Finset.mem_image.2 ⟨m, Finset.mem_range.2 ?_, rfl⟩)
      by_contra hge
      exact (hM m (not_lt.1 hge)).not_ge hx2.le
    have hinf_rat : ({q : ℚ | (1 / 2 : ℝ) - 1 / ((n : ℝ) + 3) < (q : ℝ) ∧
        (q : ℝ) < (1 / 2 : ℝ) - 1 / ((n : ℝ) + 4)}).Infinite := by
      let a : ℝ := (1 / 2 : ℝ) - 1 / ((n : ℝ) + 3)
      let b : ℝ := (1 / 2 : ℝ) - 1 / ((n : ℝ) + 4)
      have hab : a < b := by
        dsimp only [a, b]
        have h1 : 1 / ((n : ℝ) + 4) < 1 / ((n : ℝ) + 3) :=
          one_div_lt_one_div_of_lt (by positivity) (by linarith)
        linarith
      intro hfin_r
      have hfin_r' : (((↑) : ℚ → ℝ) '' {q : ℚ | a < (q : ℝ) ∧ (q : ℝ) < b}).Finite :=
        hfin_r.image _
      by_cases hne : (((↑) : ℚ → ℝ) '' {q : ℚ | a < (q : ℝ) ∧ (q : ℝ) < b}).Nonempty
      · let c := hfin_r'.toFinset.max' (by simpa using hne)
        have hcb : c < b := by
          obtain ⟨q, hq, hqc⟩ := hfin_r'.mem_toFinset.1 (Finset.max'_mem _ _)
          dsimp only [c]
          rw [← hqc]
          exact hq.2
        obtain ⟨q', hq'1, hq'2⟩ := exists_rat_btwn hcb
        have hq'a : a < (q' : ℝ) := by
          obtain ⟨q₀, hq₀, hq₀c⟩ := hfin_r'.mem_toFinset.1 (Finset.max'_mem _ _)
          exact hq₀.1.trans (hq₀c.symm ▸ hq'1)
        have hle : (q' : ℝ) ≤ c :=
          Finset.le_max' _ _ (hfin_r'.mem_toFinset.2 ⟨q', ⟨hq'a, hq'2⟩, rfl⟩)
        linarith
      · obtain ⟨q', hq'1, hq'2⟩ := exists_rat_btwn hab
        exact hne ⟨q', q', ⟨hq'1, hq'2⟩, rfl⟩
    have hfin_q : (((↑) : ℚ → ℝ) ⁻¹' (⋃ k ∈ Finset.range (n + 1),
        {x ∈ f k | x < (1 / 2 : ℝ) - 1 / ((n : ℝ) + 4)})).Finite :=
      hfin.preimage Rat.cast_injective.injOn
    obtain ⟨q, ⟨hq1, hq2⟩, hqnot⟩ := (hinf_rat.sdiff hfin_q).nonempty
    refine ⟨q, hq1, hq2, fun k hkn hqfk ↦ hqnot (mem_iUnion₂.2
      ⟨k, Finset.mem_coe.2 (Finset.mem_range.2 (Nat.lt_succ_of_le hkn)), hqfk, hq2⟩)⟩
  choose q hq1 hq2 hqnot using hex_q
  refine ⟨q, fun n ↦ ⟨hq1 n, hq2 n⟩, hqnot, ?_⟩
  refine ⟨fun n ↦ (q n : ℝ), strictMono_nat_of_lt_succ fun n ↦ ?_, fun n ↦ ?_, ?_, rfl⟩
  · have h1 := hq2 n
    have h2 := hq1 (n + 1)
    have hcast : ((n + 1 : ℕ) : ℝ) + 3 = (n : ℝ) + 4 := by push_cast; ring
    rw [hcast] at h2
    linarith
  · have h1 := hq1 n
    have h2 := hq2 n
    have hmin : (r : ℝ) - min (r : ℝ) (1 - (r : ℝ)) = 0 := by rw [hr]; norm_num
    rw [hmin]
    have hpos : (0 : ℝ) < (1 / 2 : ℝ) - 1 / ((n : ℝ) + 3) := by
      have : 1 / ((n : ℝ) + 3) ≤ 1 / 3 :=
        one_div_le_one_div_of_le (by norm_num) (by linarith)
      linarith
    have hpos2 : (0 : ℝ) < 1 / ((n : ℝ) + 4) := by positivity
    exact ⟨by linarith, by rw [hr]; linarith⟩
  · rw [Metric.tendsto_atTop]
    intro ε hε
    obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
    refine ⟨N, fun n hn ↦ ?_⟩
    rw [Real.dist_eq, abs_lt]
    have h1 := hq1 n
    have h2 := hq2 n
    have hle : (N : ℝ) + 1 ≤ (n : ℝ) + 3 := by
      have : (N : ℝ) ≤ (n : ℝ) := Nat.cast_le.2 hn; linarith
    have h3 : 1 / ((n : ℝ) + 3) ≤ 1 / ((N : ℝ) + 1) :=
      one_div_le_one_div_of_le (by positivity) hle
    have h4 : (0 : ℝ) < 1 / ((n : ℝ) + 4) := by positivity
    rw [hr]
    exact ⟨by linarith, by linarith⟩

theorem not_metacompactSpace : ¬MetacompactSpace SolomonVariant.Space := by
  intro h
  classical
  -- Open cover: `U_a = proj⁻¹(basic a ∅)` for `a : Middle`, `U_apex = coord⁻¹(3/4, ∞)`,
  -- and open singletons `{z}` for isolated points.
  let cov : Solomon.Middle ⊕ Unit ⊕ (SolomonInterval × ℕ) → Set SolomonVariant.Space
    | Sum.inl a => IsolatedLevels.proj SolomonVariant.reservoir ⁻¹' basic (d := Solomon.system) a ∅
    | Sum.inr (Sum.inl ()) => SolomonVariant.coord ⁻¹' Ioi (3 / 4 : ℝ)
    | Sum.inr (Sum.inr (x, n)) =>
        {⟨(isolated x, (n : ℕ)), by simp [SolomonVariant.reservoir]⟩}
  have hco : ∀ i, IsOpen (cov i) := fun i ↦ by
    rcases i with a | ⟨⟩ | ⟨x, n⟩
    · exact (isOpen_basic (d := Solomon.system) a ∅).preimage (IsolatedLevels.continuous_proj _)
    · exact isOpen_Ioi.preimage SolomonVariant.continuous_coord
    · have hU : IsOpen (({isolated (d := Solomon.system) x} : Set SolomonScattered) ×ˢ
          ({((n : ℕ) : OnePoint ℕ)} : Set (OnePoint ℕ))) :=
        (isOpen_singleton_isolated x).prod
          ((OnePoint.isOpen_iff_of_notMem (by simp)).2 (isOpen_discrete _))
      have hpre : Subtype.val ⁻¹' (({isolated (d := Solomon.system) x} : Set SolomonScattered) ×ˢ
          ({((n : ℕ) : OnePoint ℕ)} : Set (OnePoint ℕ))) =
          ({⟨(isolated x, (n : ℕ)), by simp [SolomonVariant.reservoir]⟩} :
            Set SolomonVariant.Space) := by
        ext z
        simp only [mem_preimage, mem_prod, mem_singleton_iff]
        exact ⟨fun ⟨h1, h2⟩ ↦ Subtype.ext (Prod.ext h1 h2), fun hz ↦ hz ▸ ⟨rfl, rfl⟩⟩
      dsimp only [cov]
      rw [← hpre]
      exact hU.preimage continuous_subtypeVal
  have hcov : (⋃ i, cov i) = Set.univ := by
    refine eq_univ_of_forall fun z ↦ ?_
    rcases z with ⟨⟨x, l⟩, hl⟩
    cases x with
    | isolated y =>
      have hne : l ≠ ∞ := fun hinf ↦ hl.1 hinf ⟨y, rfl⟩
      induction l using OnePoint.rec with
      | infty => exact (hne rfl).elim
      | coe n => exact mem_iUnion.2 ⟨Sum.inr (Sum.inr (y, n)), rfl⟩
    | middle a => exact mem_iUnion.2 ⟨Sum.inl a, mem_basic a ∅⟩
    | apex =>
      refine mem_iUnion.2 ⟨Sum.inr (Sum.inl ()), ?_⟩
      change (3 / 4 : ℝ) < height (apex (d := Solomon.system))
      simp only [height]; norm_num
  obtain ⟨V, hVo, hVcov, hVpf, hVref⟩ := h.pointFinite_refinement (range cov)
    (by rintro _ ⟨i, rfl⟩; exact hco i) (by rw [sUnion_range, hcov])
  -- Fix level `r = 1/2`.
  let r : SolomonInterval := ⟨1 / 2, by norm_num⟩
  have hpick : ∀ s : Solomon.family r, ∃ v : V,
      IsolatedLevels.sample SolomonVariant.reservoir
        (middle (d := Solomon.system) ⟨r, s⟩) 0 ∈ (v : Set _) := fun s ↦ by
    obtain ⟨v, hvV, hvmem⟩ := mem_sUnion.1 (hVcov.symm ▸ mem_univ _)
    exact ⟨⟨v, hvV⟩, hvmem⟩
  choose iv hiv using hpick
  -- `iv s` must be contained in `cov (Sum.inl ⟨r, s⟩)`, so `iv` is injective!
  have hiv_sub : ∀ s : Solomon.family r, (iv s : Set _) ⊆ cov (Sum.inl ⟨r, s⟩) := fun s ↦ by
    obtain ⟨_, ⟨idx, rfl⟩, hsub⟩ := hVref (iv s).val (iv s).property
    have hmem := hsub (hiv s)
    have hnm : (middle (d := Solomon.system) ⟨r, s⟩) ∉ SolomonVariant.reservoir := by
      rintro ⟨_, h⟩; cases h
    rcases idx with a | ⟨⟩ | ⟨x, n⟩
    · have h1 : middle (d := Solomon.system) ⟨r, s⟩ ∈ basic a ∅ := by
        simpa only [mem_preimage, IsolatedLevels.proj_sample, cov] using hmem
      rcases h1 with h1 | ⟨_, _, h1⟩
      · have hEq : (⟨r, s⟩ : Solomon.Middle) = a := middle.inj h1
        exact hEq ▸ hsub
      · cases h1
    · have h1 : (3 / 4 : ℝ) < (r : ℝ) := by
        change (3 / 4 : ℝ) < height (IsolatedLevels.proj SolomonVariant.reservoir
          (IsolatedLevels.sample SolomonVariant.reservoir
            (middle (d := Solomon.system) ⟨r, s⟩) 0)) at hmem
        rw [IsolatedLevels.proj_sample] at hmem
        exact hmem
      dsimp only [r] at h1; norm_num at h1
    · have h1 := congrArg (fun z : SolomonVariant.Space ↦ z.val.1) (mem_singleton_iff.1 hmem)
      simp only [IsolatedLevels.sample, hnm, ↓reduceDIte] at h1
      cases h1
  have hiv_inj : Injective iv := fun s₁ s₂ hEq ↦ by
    have hmem : IsolatedLevels.sample SolomonVariant.reservoir
        (middle (d := Solomon.system) ⟨r, s₁⟩) 0 ∈ cov (Sum.inl ⟨r, s₂⟩) :=
      hiv_sub s₂ (hEq ▸ hiv s₁)
    have h1 : middle (d := Solomon.system) ⟨r, s₁⟩ ∈ basic (d := Solomon.system) ⟨r, s₂⟩ ∅ := by
      simpa only [mem_preimage, IsolatedLevels.proj_sample, cov] using hmem
    rcases h1 with h1 | ⟨_, _, h1⟩
    · have h2 := middle.inj h1
      exact (Sigma.mk.inj_iff.1 h2).2 |> eq_of_heq
    · cases h1
  -- For each `q ∈ ℚ ∩ (0, 1/2)` and `n : ℕ`, only finitely many `s` have `(q, n) ∈ iv s`.
  let Q : Set ℚ := {q : ℚ | (0 : ℝ) < (q : ℝ) ∧ (q : ℝ) < 1 / 2}
  let qPt (q : Q) (n : ℕ) : SolomonVariant.Space :=
    ⟨(isolated ⟨(q.val : ℝ), q.property.1, q.property.2.trans (by norm_num)⟩, (n : ℕ)),
      by simp [SolomonVariant.reservoir]⟩
  let hit (q : Q) (n : ℕ) : Set (Solomon.family r) := {s | qPt q n ∈ (iv s : Set _)}
  have hhit_fin : ∀ q n, (hit q n).Finite := fun q n ↦
    (hVpf (qPt q n)).preimage hiv_inj.injOn
  let AQ : Set (Solomon.family r) := ⋃ p : Q × ℕ, hit p.1 p.2
  have hAQ_c : AQ.Countable := countable_iUnion fun p ↦ (hhit_fin p.1 p.2).countable
  -- Every `s : family r` whose `s.val` meets `Q` infinitely often lies in `AQ`!
  have hmem_AQ : ∀ s : Solomon.family r,
      ({q : Q | (q.val : ℝ) ∈ s.val}).Infinite → s ∈ AQ := by
    intro s hinf
    obtain ⟨W, hWo, hWV⟩ := isOpen_induced_iff.1 (hVo (iv s).val (iv s).property)
    have hnm : (middle (d := Solomon.system) ⟨r, s⟩) ∉ SolomonVariant.reservoir := by
      rintro ⟨_, h⟩; cases h
    have hsW : ((middle (d := Solomon.system) ⟨r, s⟩ : SolomonScattered),
        (∞ : OnePoint ℕ)) ∈ W := by
      have hval : (IsolatedLevels.sample SolomonVariant.reservoir
          (middle (d := Solomon.system) ⟨r, s⟩) 0).val =
          (middle (d := Solomon.system) ⟨r, s⟩, ∞) := by
        simp only [IsolatedLevels.sample, hnm, ↓reduceDIte]
      have hmem := hiv s
      rw [← hWV] at hmem
      exact hval ▸ hmem
    obtain ⟨U₁, U₂, hU₁o, hU₂o, hmU₁, hinfU₂, hprod⟩ := isOpen_prod_iff.1 hWo _ _ hsW
    have hfin_bad : ({x ∈ Solomon.system.support ⟨r, s⟩ | isolated x ∉ U₁}).Finite :=
      hU₁o.1 ⟨r, s⟩ hmU₁
    have hfin_q : ({q : Q | ∃ x ∈ {x ∈ Solomon.system.support ⟨r, s⟩ | isolated x ∉ U₁},
        (x : ℝ) = (q.val : ℝ)}).Finite := by
      refine (hfin_bad.image (fun x : SolomonInterval ↦ (x : ℝ))).preimage
        (f := fun q : Q ↦ (q.val : ℝ)) (fun a _ b _ h ↦ Subtype.ext (Rat.cast_injective h))
        |>.subset fun q ⟨x, hx, hxq⟩ ↦ ⟨x, hx, hxq⟩
    obtain ⟨q, hqs, hqgood⟩ := (hinf.sdiff hfin_q).nonempty
    have hqU₁ : isolated ⟨(q.val : ℝ), q.property.1, q.property.2.trans (by norm_num)⟩ ∈ U₁ := by
      by_contra hnot
      exact hqgood ⟨⟨(q.val : ℝ), q.property.1, q.property.2.trans (by norm_num)⟩,
        ⟨Or.inl hqs, hnot⟩, rfl⟩
    have hU₂fin : (((↑) : ℕ → OnePoint ℕ) ⁻¹' U₂)ᶜ.Finite :=
      ((OnePoint.isOpen_iff_of_mem hinfU₂).1 hU₂o).2.finite_of_discrete
    let n₀ := hU₂fin.toFinset.sup id + 1
    have hn₀ : (n₀ : OnePoint ℕ) ∈ U₂ := by
      by_contra hnot
      have hle : n₀ ≤ hU₂fin.toFinset.sup id :=
        Finset.le_sup (f := id) (hU₂fin.mem_toFinset.2 hnot)
      omega
    exact mem_iUnion.2 ⟨(q, n₀), by
      change qPt q n₀ ∈ (iv s : Set _)
      rw [← hWV]
      exact hprod ⟨hqU₁, hn₀⟩⟩
  -- Enumerate `AQ` (if nonempty) and pick rationals `q_n ∈ (1/2 - 1/(n+3), 1/2 - 1/(n+4))`
  -- avoiding the first `n` elements of `AQ`!
  have hex_enum : ∃ f : ℕ → Set ℝ, (∀ k, ∃ s : Solomon.family r, f k = s.val) ∧
      ∀ s ∈ AQ, ∃ k, f k = s.val := by
    by_cases hne : AQ.Nonempty
    · obtain ⟨g, hg⟩ := hAQ_c.exists_eq_range hne
      exact ⟨fun k ↦ (g k).val, fun k ↦ ⟨g k, rfl⟩, fun s hs ↦ by
        obtain ⟨k, hk⟩ := hg ▸ hs
        exact ⟨k, hk ▸ rfl⟩⟩
    · rw [not_nonempty_iff_eq_empty] at hne
      obtain ⟨s₀, hs₀, _⟩ := Solomon.exists_leftSequence_subset (r := r) (B := Set.univ)
        (fun a ha ↦ ⟨(a + (r : ℝ)) / 2, trivial, by dsimp only [r] at ha ⊢; linarith,
          by dsimp only [r] at ha ⊢; linarith⟩)
      obtain ⟨t₀, ht₀, _⟩ := Solomon.family_meets hs₀
      exact ⟨fun _ ↦ t₀, fun _ ↦ ⟨⟨t₀, ht₀⟩, rfl⟩, fun s hs ↦ (hne ▸ hs).elim⟩
  obtain ⟨f, hf_fam, hf_cov⟩ := hex_enum
  obtain ⟨q, hqb, hqnot, hLeft⟩ := exists_rat_leftSequence_avoiding r rfl f hf_fam
  obtain ⟨t, htfam, htinf⟩ := Solomon.family_meets hLeft
  have hsAQ : (⟨t, htfam⟩ : Solomon.family r) ∈ AQ := by
    refine hmem_AQ ⟨t, htfam⟩ ?_
    have hsub : ((fun q' : Q ↦ (q'.val : ℝ)) '' {q' : Q | (q'.val : ℝ) ∈ t}) ⊇
        t ∩ range fun n : ℕ ↦ (q n : ℝ) := by
      rintro x ⟨hxt, ⟨n, rfl⟩⟩
      have h1 := (hqb n).1
      have h2 := (hqb n).2
      have hpos : (0 : ℝ) < (1 / 2 : ℝ) - 1 / ((n : ℝ) + 3) := by
        have : 1 / ((n : ℝ) + 3) ≤ 1 / 3 :=
          one_div_le_one_div_of_le (by norm_num) (by linarith)
        linarith
      have hpos2 : (0 : ℝ) < 1 / ((n : ℝ) + 4) := by positivity
      exact ⟨⟨q n, by linarith, by linarith⟩, hxt, rfl⟩
    intro hfin
    exact htinf ((hfin.image _).subset hsub)
  obtain ⟨k₀, hk₀⟩ := hf_cov ⟨t, htfam⟩ hsAQ
  -- For all `n ≥ k₀`, `(q n : ℝ) ∉ f k₀ = t`, so `t ∩ range q` is finite!
  have hfin_inter : (t ∩ range fun n : ℕ ↦ (q n : ℝ)).Finite := by
    refine ((Finset.range k₀).image fun n ↦ (q n : ℝ)).finite_toSet.subset ?_
    rintro _ ⟨hxt, ⟨n, rfl⟩⟩
    refine Finset.mem_coe.2 (Finset.mem_image.2 ⟨n, Finset.mem_range.2 ?_, rfl⟩)
    by_contra hge
    exact hqnot n k₀ (not_lt.1 hge) (hk₀ ▸ hxt)
  exact htinf hfin_inter

end SolomonVariantClosures

namespace SolomonVariantDoubleClosures

open TopologyByExample.SolomonSystem.Space

theorem firstCountableTopology : FirstCountableTopology SolomonVariantDouble.Space := by
  have : FirstCountableTopology SolomonVariant.Space :=
    SolomonVariantClosures.firstCountableTopology
  exact (Topology.IsInducing.mk rfl :
    Topology.IsInducing (Subtype.val :
      SolomonVariantDouble.Space → SolomonVariant.Space × ℝ)).firstCountableTopology

theorem mk_eq_continuum : #SolomonVariantDouble.Space = 𝔠 := by
  refine le_antisymm ?_ ?_
  · calc #SolomonVariantDouble.Space
        ≤ #(SolomonVariant.Space × ℝ) := Cardinal.mk_subtype_le _
      _ = #SolomonVariant.Space * #ℝ := by
        rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id]
      _ = 𝔠 := by
        rw [SolomonVariantClosures.mk_eq_continuum, Cardinal.mk_real,
          Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le]
  · rw [← SolomonVariantClosures.mk_eq_continuum]
    exact Cardinal.mk_le_of_injective
      (DoubleGraph.isClosedEmbedding_lower SolomonVariantDouble.displacement).injective

theorem not_ccc :
    ¬(∀ S : Set (Set SolomonVariantDouble.Space),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  intro hccc
  -- For `x ∈ (0, 1/2)`, `displacement (isolated x, 0) = 0`, so `lower (isolated x, 0)` is an
  -- open singleton in `SolomonVariantDouble.Space`!
  let pt (x : Ioo (0 : ℝ) (1 / 2)) : SolomonVariantDouble.Space :=
    DoubleGraph.lower SolomonVariantDouble.displacement
      ⟨(isolated ⟨x.val, x.property.1, x.property.2.trans (by norm_num)⟩, (0 : ℕ)),
        by simp [SolomonVariant.reservoir]⟩
  have hopen : ∀ x : Ioo (0 : ℝ) (1 / 2), IsOpen ({pt x} : Set SolomonVariantDouble.Space) := by
    intro x
    let xi : SolomonInterval := ⟨x.val, x.property.1, x.property.2.trans (by norm_num)⟩
    let z : SolomonVariant.Space :=
      ⟨(isolated xi, (0 : ℕ)), by simp [SolomonVariant.reservoir]⟩
    have hzo : IsOpen ({z} : Set SolomonVariant.Space) := by
      have hU : IsOpen (({isolated (d := Solomon.system) xi} : Set SolomonScattered) ×ˢ
          ({((0 : ℕ) : OnePoint ℕ)} : Set (OnePoint ℕ))) :=
        (isOpen_singleton_isolated _).prod
          ((OnePoint.isOpen_iff_of_notMem (by simp)).2 (isOpen_discrete _))
      have hpre : Subtype.val ⁻¹' (({isolated (d := Solomon.system) xi} : Set SolomonScattered) ×ˢ
          ({((0 : ℕ) : OnePoint ℕ)} : Set (OnePoint ℕ))) = {z} := by
        ext w
        simp only [mem_preimage, mem_prod, mem_singleton_iff]
        exact ⟨fun ⟨h1, h2⟩ ↦ Subtype.ext (Prod.ext h1 h2), fun hw ↦ hw ▸ ⟨rfl, rfl⟩⟩
      rw [← hpre]
      exact hU.preimage continuous_subtypeVal
    have hpre : DoubleGraph.proj SolomonVariantDouble.displacement ⁻¹' {z} = {pt x} := by
      ext w
      constructor
      · intro hw
        have h1 : w.val.1 = z := hw
        have hdisp : SolomonVariantDouble.displacement z = 0 := by
          change max (SolomonVariant.coord z - 1 / 2) 0 = 0
          have hc : SolomonVariant.coord z = x.val := rfl
          rw [hc]
          exact max_eq_right (by linarith [x.property.2])
        have h2 : w.val.2 = 0 := by
          rcases w.property with h | h
          · exact h
          · rwa [h1, hdisp] at h
        exact Subtype.ext (Prod.ext h1 h2)
      · rintro rfl; rfl
    rw [← hpre]
    exact hzo.preimage (DoubleGraph.continuous_proj _)
  let S : Set (Set SolomonVariantDouble.Space) :=
    range fun x : Ioo (0 : ℝ) (1 / 2) ↦ ({pt x} : Set _)
  have hSc : S.Countable := hccc S (by
    rintro _ ⟨x, rfl⟩; exact ⟨hopen x, singleton_nonempty _⟩) (by
    rintro _ ⟨x₁, rfl⟩ _ ⟨x₂, rfl⟩ hne
    change Disjoint _ _
    rw [Set.disjoint_left]
    rintro p hp1 hp2
    have h12 : pt x₁ = pt x₂ := (mem_singleton_iff.1 hp1).symm.trans (mem_singleton_iff.1 hp2)
    have hx : x₁ = x₂ := Subtype.ext (congrArg (fun p : SolomonInterval ↦ (p : ℝ)) (isolated.inj
      (congrArg (fun z : SolomonVariant.Space ↦ z.val.1)
        ((DoubleGraph.isClosedEmbedding_lower _).injective h12))))
    exact hne (hx ▸ rfl))
  have : Countable S := hSc.to_subtype
  have hIc : Countable (Ioo (0 : ℝ) (1 / 2)) := Function.Injective.countable
    (f := fun x : Ioo (0 : ℝ) (1 / 2) ↦ (⟨{pt x}, ⟨x, rfl⟩⟩ : S)) (fun a b h ↦ by
      have h1 : pt a = pt b := singleton_injective (congrArg Subtype.val h)
      exact Subtype.ext (congrArg (fun p : SolomonInterval ↦ (p : ℝ)) (isolated.inj
        (congrArg (fun z : SolomonVariant.Space ↦ z.val.1)
          ((DoubleGraph.isClosedEmbedding_lower _).injective h1)))))
  exact Cardinal.aleph0_lt_continuum.not_ge
    ((Cardinal.mk_Ioo_real (show (0 : ℝ) < 1 / 2 by norm_num)) ▸ Cardinal.mk_le_aleph0)

theorem not_normalSpace : ¬NormalSpace SolomonVariantDouble.Space := by
  intro h
  have := h
  apply SolomonVariantClosures.not_normalSpace
  have hemb := DoubleGraph.isClosedEmbedding_lower SolomonVariantDouble.displacement
  refine ⟨fun s t hs ht hdisj ↦ ?_⟩
  obtain ⟨U, V, hUo, hVo, hsU, htV, hUV⟩ := normal_separation
    (hemb.isClosedMap s hs) (hemb.isClosedMap t ht)
    (Set.disjoint_image_of_injective hemb.injective hdisj)
  exact ⟨DoubleGraph.lower _ ⁻¹' U, DoubleGraph.lower _ ⁻¹' V,
    hUo.preimage hemb.continuous, hVo.preimage hemb.continuous,
    image_subset_iff.1 hsU, image_subset_iff.1 htV, hUV.preimage _⟩

theorem not_limitPointCompact :
    ¬(∀ s : Set SolomonVariantDouble.Space, s.Infinite → ∃ x, AccPt x (𝓟 s)) := by
  intro h
  apply SolomonVariantClosures.not_limitPointCompact
  intro s hs
  have hemb := DoubleGraph.isClosedEmbedding_lower SolomonVariantDouble.displacement
  obtain ⟨y, hy⟩ := h (DoubleGraph.lower _ '' s) (hs.image hemb.injective.injOn)
  have hy_range : y ∈ range (DoubleGraph.lower SolomonVariantDouble.displacement) := by
    have hcl : y ∈ closure (DoubleGraph.lower _ '' s) := by
      rw [mem_closure_iff]
      intro U hUo hyU
      obtain ⟨z, ⟨hzU, hzs⟩, _⟩ := accPt_iff_nhds.1 hy U (hUo.mem_nhds hyU)
      exact ⟨z, hzU, hzs⟩
    exact (hemb.isClosed_range.closure_subset_iff.2 (image_subset_range _ _)) hcl
  obtain ⟨x, rfl⟩ := hy_range
  refine ⟨x, accPt_iff_nhds.2 fun U hU ↦ ?_⟩
  obtain ⟨W, hWU, hWo, hxW⟩ := mem_nhds_iff.1 hU
  obtain ⟨V, hVo, hVW⟩ := hemb.isEmbedding.isInducing.isOpen_iff.1 hWo
  have hxV : DoubleGraph.lower SolomonVariantDouble.displacement x ∈ V := by
    rw [← hVW] at hxW; exact hxW
  obtain ⟨z, ⟨hzV, ⟨x', hx's, rfl⟩⟩, hzne⟩ := accPt_iff_nhds.1 hy V (hVo.mem_nhds hxV)
  exact ⟨x', ⟨hWU (by rw [← hVW]; exact hzV), hx's⟩, fun hEq ↦ hzne (hEq ▸ rfl)⟩

theorem not_pseudocompactSpace : ¬PseudocompactSpace SolomonVariantDouble.Space := by
  intro h
  apply SolomonVariantClosures.not_pseudocompactSpace
  refine ⟨fun f ↦ ?_⟩
  have hbd := h.bddAbove_and_bddBelow_range
    (f.comp ⟨DoubleGraph.proj SolomonVariantDouble.displacement, DoubleGraph.continuous_proj _⟩)
  have heq : range (f.comp ⟨DoubleGraph.proj SolomonVariantDouble.displacement,
      DoubleGraph.continuous_proj _⟩) = range f := by
    ext r
    constructor
    · rintro ⟨z, rfl⟩; exact ⟨DoubleGraph.proj _ z, rfl⟩
    · rintro ⟨x, rfl⟩; exact ⟨DoubleGraph.lower _ x, rfl⟩
  rwa [heq] at hbd

theorem not_anticompactSpace : ¬AnticompactSpace SolomonVariantDouble.Space := by
  intro h
  apply SolomonVariantClosures.not_anticompactSpace
  refine ⟨fun K hKc ↦ ?_⟩
  have hemb := DoubleGraph.isClosedEmbedding_lower SolomonVariantDouble.displacement
  have hfin := h.finite_of_isCompact (DoubleGraph.lower _ '' K) (hKc.image hemb.continuous)
  exact hfin.of_finite_image hemb.injective.injOn

theorem not_sequentiallyDiscreteSpace : ¬SequentiallyDiscreteSpace SolomonVariantDouble.Space := by
  intro h
  apply SolomonVariantClosures.not_sequentiallyDiscreteSpace
  refine ⟨fun u x hut ↦ ?_⟩
  have hemb := DoubleGraph.isClosedEmbedding_lower SolomonVariantDouble.displacement
  have hev := h.eventually_eq_of_tendsto (DoubleGraph.lower _ ∘ u)
    (DoubleGraph.lower _ x) ((hemb.continuous.tendsto x).comp hut)
  exact hev.mono fun n hn ↦ hemb.injective hn

theorem not_countablyParacompactSpace : ¬CountablyParacompactSpace SolomonVariantDouble.Space := by
  intro h
  apply SolomonVariantClosures.not_countablyParacompactSpace
  have hemb := DoubleGraph.isClosedEmbedding_lower SolomonVariantDouble.displacement
  refine ⟨fun U hUc hUo hUcov ↦ ?_⟩
  have hex : ∀ u : U, ∃ V : Set SolomonVariantDouble.Space, IsOpen V ∧
      DoubleGraph.lower SolomonVariantDouble.displacement ⁻¹' V = u.val :=
    fun u ↦ hemb.isEmbedding.isInducing.isOpen_iff.1 (hUo u.val u.property)
  choose V hVo hVpre using hex
  let W : Set (Set SolomonVariantDouble.Space) :=
    insert (range (DoubleGraph.lower SolomonVariantDouble.displacement))ᶜ (range V)
  have hWc : W.Countable := by
    have : Countable U := hUc.to_subtype
    exact (countable_range V).insert _
  have hWo : ∀ w ∈ W, IsOpen w := by
    rintro w (rfl | ⟨u, rfl⟩)
    · exact hemb.isClosed_range.isOpen_compl
    · exact hVo u
  have hWcov : ⋃₀ W = Set.univ := by
    refine eq_univ_of_forall fun z ↦ ?_
    by_cases hz : z ∈ range (DoubleGraph.lower SolomonVariantDouble.displacement)
    · obtain ⟨x, rfl⟩ := hz
      obtain ⟨u, huU, hxu⟩ := mem_sUnion.1 (hUcov.symm ▸ mem_univ x)
      exact mem_sUnion.2 ⟨V ⟨u, huU⟩, Or.inr ⟨⟨u, huU⟩, rfl⟩, by
        change x ∈ DoubleGraph.lower _ ⁻¹' V ⟨u, huU⟩
        rw [hVpre ⟨u, huU⟩]
        exact hxu⟩
    · exact mem_sUnion.2 ⟨_, Or.inl rfl, hz⟩
  obtain ⟨R, hRo, hRcov, hRlf, hRref⟩ := h.locallyFinite_refinement W hWc hWo hWcov
  let R' : Set (Set SolomonVariant.Space) :=
    {t | ∃ r ∈ R, t = DoubleGraph.lower _ ⁻¹' r ∧ t.Nonempty}
  refine ⟨R', ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨r, hrR, rfl, -⟩; exact (hRo r hrR).preimage hemb.continuous
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨r, hrR, hxr⟩ := mem_sUnion.1 (hRcov.symm ▸ mem_univ (DoubleGraph.lower _ x))
    exact mem_sUnion.2 ⟨DoubleGraph.lower _ ⁻¹' r, ⟨r, hrR, rfl, ⟨x, hxr⟩⟩, hxr⟩
  · intro x
    obtain ⟨O, hOnhds, hOfin⟩ := hRlf (DoubleGraph.lower _ x)
    refine ⟨DoubleGraph.lower _ ⁻¹' O, hemb.continuous.continuousAt.preimage_mem_nhds hOnhds, ?_⟩
    let pick : R' → R := fun t ↦ ⟨Classical.choose t.property, (Classical.choose_spec t.property).1⟩
    have hpick_inj : Injective pick := fun a b hEq ↦ by
      have ha := (Classical.choose_spec a.property).2.1
      have hb := (Classical.choose_spec b.property).2.1
      have hr : Classical.choose a.property = Classical.choose b.property :=
        congrArg Subtype.val hEq
      exact Subtype.ext (ha.trans ((congrArg (DoubleGraph.lower _ ⁻¹' ·) hr).trans hb.symm))
    refine (hOfin.preimage hpick_inj.injOn).subset fun t ⟨y, hyt, hyO⟩ ↦ ?_
    have hspec := (Classical.choose_spec t.property).2.1
    refine ⟨DoubleGraph.lower _ y, ?_, hyO⟩
    change y ∈ t.val at hyt
    rw [hspec] at hyt
    exact hyt
  · rintro _ ⟨r, hrR, rfl, ⟨x, hxr⟩⟩
    obtain ⟨w, hwW, hrw⟩ := hRref r hrR
    rcases hwW with rfl | ⟨u, rfl⟩
    · exact (hrw hxr ⟨x, rfl⟩).elim
    · exact ⟨u.val, u.property, fun y hy ↦ by rw [← hVpre u]; exact hrw hy⟩

theorem not_metacompactSpace : ¬MetacompactSpace SolomonVariantDouble.Space := by
  intro h
  apply SolomonVariantClosures.not_metacompactSpace
  have hemb := DoubleGraph.isClosedEmbedding_lower SolomonVariantDouble.displacement
  refine ⟨fun U hUo hUcov ↦ ?_⟩
  have hex : ∀ u : U, ∃ V : Set SolomonVariantDouble.Space, IsOpen V ∧
      DoubleGraph.lower SolomonVariantDouble.displacement ⁻¹' V = u.val :=
    fun u ↦ hemb.isEmbedding.isInducing.isOpen_iff.1 (hUo u.val u.property)
  choose V hVo hVpre using hex
  let W : Set (Set SolomonVariantDouble.Space) :=
    insert (range (DoubleGraph.lower SolomonVariantDouble.displacement))ᶜ (range V)
  have hWo : ∀ w ∈ W, IsOpen w := by
    rintro w (rfl | ⟨u, rfl⟩)
    · exact hemb.isClosed_range.isOpen_compl
    · exact hVo u
  have hWcov : ⋃₀ W = Set.univ := by
    refine eq_univ_of_forall fun z ↦ ?_
    by_cases hz : z ∈ range (DoubleGraph.lower SolomonVariantDouble.displacement)
    · obtain ⟨x, rfl⟩ := hz
      obtain ⟨u, huU, hxu⟩ := mem_sUnion.1 (hUcov.symm ▸ mem_univ x)
      exact mem_sUnion.2 ⟨V ⟨u, huU⟩, Or.inr ⟨⟨u, huU⟩, rfl⟩, by
        change x ∈ DoubleGraph.lower _ ⁻¹' V ⟨u, huU⟩
        rw [hVpre ⟨u, huU⟩]
        exact hxu⟩
    · exact mem_sUnion.2 ⟨_, Or.inl rfl, hz⟩
  obtain ⟨R, hRo, hRcov, hRpf, hRref⟩ := h.pointFinite_refinement W hWo hWcov
  let R' : Set (Set SolomonVariant.Space) :=
    {t | ∃ r ∈ R, t = DoubleGraph.lower _ ⁻¹' r ∧ t.Nonempty}
  refine ⟨R', ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨r, hrR, rfl, -⟩; exact (hRo r hrR).preimage hemb.continuous
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨r, hrR, hxr⟩ := mem_sUnion.1 (hRcov.symm ▸ mem_univ (DoubleGraph.lower _ x))
    exact mem_sUnion.2 ⟨DoubleGraph.lower _ ⁻¹' r, ⟨r, hrR, rfl, ⟨x, hxr⟩⟩, hxr⟩
  · intro x
    let pick : R' → R := fun t ↦ ⟨Classical.choose t.property, (Classical.choose_spec t.property).1⟩
    have hpick_inj : Injective pick := fun a b hEq ↦ by
      have ha := (Classical.choose_spec a.property).2.1
      have hb := (Classical.choose_spec b.property).2.1
      have hr : Classical.choose a.property = Classical.choose b.property :=
        congrArg Subtype.val hEq
      exact Subtype.ext (ha.trans ((congrArg (DoubleGraph.lower _ ⁻¹' ·) hr).trans hb.symm))
    refine ((hRpf (DoubleGraph.lower _ x)).preimage hpick_inj.injOn).subset fun t hxt ↦ ?_
    have hspec := (Classical.choose_spec t.property).2.1
    change DoubleGraph.lower _ x ∈ (pick t).val
    change x ∈ t.val at hxt
    rw [hspec] at hxt
    exact hxt
  · rintro _ ⟨r, hrR, rfl, ⟨x, hxr⟩⟩
    obtain ⟨w, hwW, hrw⟩ := hRref r hrR
    rcases hwW with rfl | ⟨u, rfl⟩
    · exact (hrw hxr ⟨x, rfl⟩).elim
    · exact ⟨u.val, u.property, fun y hy ↦ by rw [← hVpre u]; exact hrw hy⟩

end SolomonVariantDoubleClosures


end TopologyByExample.MediumCluster5MainClosures
