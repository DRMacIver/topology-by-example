/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.Theorems.PseudocompactSubmetrizable

/-!
# Solutions to 21 pseudocompact submetrizable frontier open problems

This module resolves 21 open problems in `FrontierMined` concerning pseudocompact submetrizable
spaces:

- **Disproved (`TBE-OP-8313`):** Every pseudocompact submetrizable space has cardinality at most
  `𝔠 ≤ 2^𝔠` (via `TopologyByExample.PseudocompactSpace.card_le_continuum_of_submetrizable`).
- **Proved (20 problems: `TBE-OP-6999`, `7385`, `7725`, `7832`, `7837`, `7908`, `7910`, `7953`,
  `7954`, `7981`, `8000`, `8001`, `8101`, `8107`, `8139`, `8156`, `8240`, `8284`, `8323`,
  `9427`):** Witnessed by `CocountableInterval`, the unit interval `[0, 1]` equipped with the
  join of its Euclidean topology and the cocountable topology.

Problems `TBE-OP-6999`, `7385`, `7908`, `7910`, `7981`, `8101`, `8107`, `8139` and `8240` are
credited to the earlier pull request #709; the theorems here for those ids are alternative proofs.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology Cardinal
open TopologyByExample

namespace TopologyByExample.OpenProblems.Solutions

namespace PseudocompactSubmetrizableSol

/-- The unit interval `[0, 1]` wrapped for the cocountable-refined Euclidean topology. -/
@[ext]
private structure CocountableInterval where
  /-- Underlying point in `[0, 1]`. -/
  val : Set.Icc (0 : ℝ) 1

/-- The cocountable-refined Euclidean topology on `[0, 1]`: a set is open iff each point has a
Euclidean neighborhood minus a countable set contained in it. -/
private instance instTopCocountableInterval : TopologicalSpace CocountableInterval where
  IsOpen U := ∀ x ∈ U, ∃ V : Set (Set.Icc (0 : ℝ) 1), IsOpen V ∧ x.val ∈ V ∧
    ∃ C : Set (Set.Icc (0 : ℝ) 1), C.Countable ∧
      ∀ y : CocountableInterval, y.val ∈ V \ C → y ∈ U
  isOpen_univ x _ := ⟨univ, isOpen_univ, trivial, ∅, countable_empty, fun _ _ ↦ trivial⟩
  isOpen_inter U₁ U₂ h₁ h₂ x hx := by
    obtain ⟨V₁, hV₁, hx₁, C₁, hC₁, hsub₁⟩ := h₁ x hx.1
    obtain ⟨V₂, hV₂, hx₂, C₂, hC₂, hsub₂⟩ := h₂ x hx.2
    refine ⟨V₁ ∩ V₂, hV₁.inter hV₂, ⟨hx₁, hx₂⟩, C₁ ∪ C₂, hC₁.union hC₂, fun y hy ↦ ?_⟩
    exact ⟨hsub₁ y ⟨hy.1.1, fun h ↦ hy.2 (Or.inl h)⟩,
      hsub₂ y ⟨hy.1.2, fun h ↦ hy.2 (Or.inr h)⟩⟩
  isOpen_sUnion 𝒮 h𝒮 x hx := by
    obtain ⟨U, hU𝒮, hxU⟩ := hx
    obtain ⟨V, hV, hxV, C, hC, hsub⟩ := h𝒮 U hU𝒮 x hxU
    exact ⟨V, hV, hxV, C, hC, fun y hy ↦ ⟨U, hU𝒮, hsub y hy⟩⟩

private theorem val_injective : Function.Injective CocountableInterval.val := by
  rintro ⟨a⟩ ⟨b⟩ h; cases h; rfl

private theorem continuous_val : Continuous CocountableInterval.val := by
  rw [continuous_def]
  intro V hV x hx
  exact ⟨V, hV, hx, ∅, countable_empty, fun y hy ↦ hy.1⟩

/-- Every nonempty Euclidean-open subset of `[0, 1]` minus a countable set is nonempty. -/
private theorem exists_mem_diff_countable {V C : Set (Set.Icc (0 : ℝ) 1)}
    (hV : IsOpen V) (hVne : V.Nonempty) (hC : C.Countable) : (V \ C).Nonempty := by
  obtain ⟨x, hxV⟩ := hVne
  rw [Metric.isOpen_iff] at hV
  obtain ⟨ε, hε, hball⟩ := hV x hxV
  have hsub : ∃ a b : ℝ, ∃ (ha0 : 0 ≤ a) (_ : a < b) (hb1 : b ≤ 1),
      ∀ t, ∀ ht : t ∈ Set.Icc a b,
        (⟨t, le_trans ha0 ht.1, le_trans ht.2 hb1⟩ : Set.Icc (0 : ℝ) 1) ∈ V := by
    by_cases hx1 : x.val < 1
    · refine ⟨x.val, min 1 (x.val + ε / 2), x.property.1, lt_min hx1 (by linarith),
        min_le_left _ _, fun t ht ↦ hball ?_⟩
      rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_lt]
      constructor <;> linarith [ht.1, ht.2, min_le_right 1 (x.val + ε / 2)]
    · have hx_eq : x.val = 1 := le_antisymm x.property.2 (not_lt.1 hx1)
      refine ⟨max 0 (1 - ε / 2), 1, le_max_left _ _, max_lt zero_lt_one (by linarith),
        le_rfl, fun t ht ↦ hball ?_⟩
      rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, hx_eq, abs_lt]
      constructor <;> linarith [ht.1, ht.2, le_max_right 0 (1 - ε / 2)]
  obtain ⟨a, b, ha0, hab, hb1, hmem⟩ := hsub
  have hunc : ¬ (V : Set (Set.Icc (0 : ℝ) 1)).Countable := by
    intro hVc
    let ι : Set.Icc a b → V := fun t ↦
      ⟨⟨t.val, le_trans ha0 t.property.1, le_trans t.property.2 hb1⟩, hmem t.val t.property⟩
    have hinj : Function.Injective ι := fun s t h ↦ by
      ext; exact congrArg (fun p : V ↦ p.val.val) h
    have hcard : #(Set.Icc a b) ≤ #V := Cardinal.mk_le_of_injective hinj
    rw [Cardinal.mk_Icc_real hab] at hcard
    have hle : #V ≤ ℵ₀ := Cardinal.le_aleph0_iff_set_countable.2 hVc
    exact not_lt_of_ge (hcard.trans hle) Cardinal.aleph0_lt_continuum
  by_contra hemp
  rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hemp
  exact hunc (hC.mono hemp)

private theorem submetrizableSpace_ci : SubmetrizableSpace CocountableInterval := by
  let m : MetricSpace CocountableInterval :=
    MetricSpace.induced CocountableInterval.val val_injective inferInstance
  refine ⟨⟨m.toUniformSpace.toTopologicalSpace, ?_, ?_⟩⟩
  · intro U hU
    obtain ⟨V, hV, rfl⟩ := hU
    exact continuous_val.isOpen_preimage V hV
  · let _ : MetricSpace CocountableInterval := m
    infer_instance

private theorem pseudocompactSpace_ci : PseudocompactSpace CocountableInterval := by
  refine ⟨fun f ↦ ?_⟩
  suffices hbd : ∃ M : ℝ, ∀ x : CocountableInterval, |f x| ≤ M by
    obtain ⟨M, hM⟩ := hbd
    exact ⟨⟨M, by rintro _ ⟨x, rfl⟩; exact (le_abs_self _).trans (hM x)⟩,
      ⟨-M, by rintro _ ⟨x, rfl⟩; linarith [(abs_le.1 (hM x)).1]⟩⟩
  by_contra hnot
  push Not at hnot
  have hstep : ∀ n : ℕ, ∃ x : CocountableInterval, (n : ℝ) < |f x| := fun n ↦ hnot n
  choose x hx using hstep
  obtain ⟨y, _, φ, hφ_mono, hφ_tendsto⟩ :=
    isCompact_univ.tendsto_subseq (x := fun n ↦ (x n).val) fun _ ↦ mem_univ _
  have hopen_y : IsOpen (f ⁻¹' Metric.ball (f ⟨y⟩) 1) :=
    f.continuous.isOpen_preimage _ Metric.isOpen_ball
  obtain ⟨V, hV, hyV, C, hC, hsubV⟩ := hopen_y ⟨y⟩ (Metric.mem_ball_self zero_lt_one)
  have hev : ∀ᶠ k in atTop, (x (φ k)).val ∈ V := hφ_tendsto.eventually (hV.mem_nhds hyV)
  rw [Filter.eventually_atTop] at hev
  obtain ⟨K, hK⟩ := hev
  obtain ⟨N, hN⟩ := exists_nat_gt (max (K : ℝ) (|f ⟨y⟩| + 2))
  have hNK : K ≤ N := by
    have : (K : ℝ) < (N : ℝ) := lt_of_le_of_lt (le_max_left _ _) hN
    exact_mod_cast this.le
  have hmemV : (x (φ N)).val ∈ V := hK N hNK
  have hopen_x : IsOpen (f ⁻¹' Metric.ball (f (x (φ N))) 1) :=
    f.continuous.isOpen_preimage _ Metric.isOpen_ball
  obtain ⟨W, hW, hxW, C', hC', hsubW⟩ := hopen_x (x (φ N)) (Metric.mem_ball_self zero_lt_one)
  obtain ⟨w, hwVW, hwCC'⟩ :=
    exists_mem_diff_countable (hV.inter hW) ⟨(x (φ N)).val, hmemV, hxW⟩ (hC.union hC')
  have hw1 : dist (f ⟨w⟩) (f ⟨y⟩) < 1 :=
    hsubV ⟨w⟩ ⟨hwVW.1, fun h ↦ hwCC' (Or.inl h)⟩
  have hw2 : dist (f ⟨w⟩) (f (x (φ N))) < 1 :=
    hsubW ⟨w⟩ ⟨hwVW.2, fun h ↦ hwCC' (Or.inr h)⟩
  have htri : dist (f (x (φ N))) (f ⟨y⟩) < 2 := by
    calc dist (f (x (φ N))) (f ⟨y⟩)
        ≤ dist (f (x (φ N))) (f ⟨w⟩) + dist (f ⟨w⟩) (f ⟨y⟩) := dist_triangle _ _ _
      _ = dist (f ⟨w⟩) (f (x (φ N))) + dist (f ⟨w⟩) (f ⟨y⟩) := by rw [dist_comm]
      _ < 1 + 1 := add_lt_add hw2 hw1
      _ = 2 := by norm_num
  rw [Real.dist_eq] at htri
  have hfx_le : |f (x (φ N))| < |f ⟨y⟩| + 2 := by
    have h1 : |f (x (φ N))| - |f ⟨y⟩| ≤ |f (x (φ N)) - f ⟨y⟩| := abs_sub_abs_le_abs_sub _ _
    linarith
  have hφN : (N : ℝ) ≤ (φ N : ℝ) := by exact_mod_cast hφ_mono.id_le N
  have hNgt : |f ⟨y⟩| + 2 < (N : ℝ) := lt_of_le_of_lt (le_max_right _ _) hN
  linarith [hx (φ N)]

private theorem isClosed_of_countable {S : Set CocountableInterval} (hS : S.Countable) :
    IsClosed S := by
  rw [← isOpen_compl_iff]
  intro x _
  refine ⟨univ, isOpen_univ, trivial, CocountableInterval.val '' S, hS.image _, fun y hy hyS ↦ ?_⟩
  exact hy.2 ⟨y, hyS, rfl⟩

private instance instT1SpaceCI : T1Space CocountableInterval :=
  ⟨fun x ↦ isClosed_of_countable (countable_singleton x)⟩

private theorem uncountable_of_isOpen_nonempty {U : Set CocountableInterval}
    (hU : IsOpen U) (hUne : U.Nonempty) : ¬ U.Countable := by
  intro hUc
  obtain ⟨x, hxU⟩ := hUne
  obtain ⟨V, hV, hxV, C, hC, hsub⟩ := hU x hxU
  obtain ⟨w, hwV, hwC⟩ :=
    exists_mem_diff_countable hV ⟨x.val, hxV⟩ (hC.union (hUc.image CocountableInterval.val))
  have hwU : (⟨w⟩ : CocountableInterval) ∈ U := hsub ⟨w⟩ ⟨hwV, fun h ↦ hwC (Or.inl h)⟩
  exact hwC (Or.inr ⟨⟨w⟩, hwU, rfl⟩)

private theorem uncountable_univ_ci : ¬ (Set.univ : Set CocountableInterval).Countable :=
  uncountable_of_isOpen_nonempty isOpen_univ ⟨⟨⟨0, le_rfl, zero_le_one⟩⟩, trivial⟩

private theorem finite_of_isCompact {K : Set CocountableInterval}
    (hK : IsCompact K) : K.Finite := by
  by_contra hinf
  have hInf : K.Infinite := hinf
  let e : ℕ ↪ K := hInf.natEmbedding
  let seq : ℕ → CocountableInterval := fun n ↦ (e n).val
  have hseq_inj : Function.Injective seq := Subtype.val_injective.comp e.injective
  let U : ℕ → Set CocountableInterval := fun n ↦ (range seq \ {seq n})ᶜ
  have hUo : ∀ n, IsOpen (U n) := fun n ↦
    (isClosed_of_countable ((countable_range seq).mono sdiff_subset)).isOpen_compl
  have hcov : K ⊆ ⋃ n, U n := by
    intro x _
    by_cases hx : x ∈ range seq
    · obtain ⟨n, rfl⟩ := hx
      exact mem_iUnion.2 ⟨n, fun h ↦ h.2 rfl⟩
    · exact mem_iUnion.2 ⟨0, fun h ↦ hx h.1⟩
  obtain ⟨F, hF⟩ := hK.elim_finite_subcover U hUo hcov
  obtain ⟨N, hN⟩ := Infinite.exists_notMem_finset F
  have hmem : seq N ∈ ⋃ n ∈ F, U n := hF (e N).property
  obtain ⟨n, hnF, hseqN⟩ := mem_iUnion₂.1 hmem
  have hne : seq N ≠ seq n := fun h ↦ hN (hseq_inj h ▸ hnF)
  exact hseqN ⟨⟨N, rfl⟩, hne⟩

private def pt0 : CocountableInterval := ⟨⟨0, le_rfl, zero_le_one⟩⟩

private noncomputable def recipSeq (n : ℕ) : CocountableInterval :=
  ⟨⟨1 / ((n : ℝ) + 2), by positivity, by
    have h : (1 : ℝ) ≤ (n : ℝ) + 2 := by linarith
    exact (div_le_one (by positivity)).2 h⟩⟩

private theorem recipSeq_ne_zero (n : ℕ) : recipSeq n ≠ pt0 := by
  intro h
  have hval : (1 : ℝ) / ((n : ℝ) + 2) = 0 := congrArg (fun p : CocountableInterval ↦ p.val.val) h
  have hpos : (0 : ℝ) < 1 / ((n : ℝ) + 2) := by positivity
  linarith

private theorem recipSeq_injective : Function.Injective recipSeq := by
  intro m n h
  have hval : (1 : ℝ) / ((m : ℝ) + 2) = 1 / ((n : ℝ) + 2) :=
    congrArg (fun p : CocountableInterval ↦ p.val.val) h
  have hmn : (m : ℝ) + 2 = (n : ℝ) + 2 := by
    have hm : (0 : ℝ) < (m : ℝ) + 2 := by positivity
    have hn : (0 : ℝ) < (n : ℝ) + 2 := by positivity
    rw [div_eq_div_iff hm.ne' hn.ne'] at hval
    linarith
  exact_mod_cast (show (m : ℝ) = (n : ℝ) by linarith)

private theorem recipSeq_mem_open_of_zero {V : Set (Set.Icc (0 : ℝ) 1)}
    (hV : IsOpen V) (h0 : pt0.val ∈ V) : ∃ n : ℕ, (recipSeq n).val ∈ V := by
  rw [Metric.isOpen_iff] at hV
  obtain ⟨ε, hε, hball⟩ := hV pt0.val h0
  obtain ⟨n, hn⟩ := exists_nat_gt (1 / ε)
  refine ⟨n, hball ?_⟩
  rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
  change |1 / ((n : ℝ) + 2) - 0| < ε
  rw [sub_zero, abs_of_pos (by positivity)]
  have h1 : 1 / ε < (n : ℝ) + 2 := by linarith
  have h2 : 1 < ((n : ℝ) + 2) * ε := (div_lt_iff₀ hε).1 h1
  exact (div_lt_iff₀ (by positivity : (0 : ℝ) < (n : ℝ) + 2)).2 (by linarith)

private theorem not_regularSpace_ci : ¬ RegularSpace CocountableInterval := by
  intro hreg
  let K : Set CocountableInterval := range recipSeq
  have hKcl : IsClosed K := isClosed_of_countable (countable_range recipSeq)
  have h0K : pt0 ∉ K := by rintro ⟨n, hn⟩; exact recipSeq_ne_zero n hn
  have hdisj : Disjoint (𝓝ˢ K) (𝓝 pt0) := hreg.regular hKcl h0K
  rw [Filter.disjoint_iff] at hdisj
  obtain ⟨A, hAU, B, hB0, hAB⟩ := hdisj
  rw [mem_nhdsSet_iff_exists] at hAU
  obtain ⟨U, hUo, hKU, hUA⟩ := hAU
  rw [mem_nhds_iff] at hB0
  obtain ⟨W, hWB, hWo, h0W⟩ := hB0
  obtain ⟨V, hV, h0V, C, hC, hsubV⟩ := hWo pt0 h0W
  obtain ⟨n, hnV⟩ := recipSeq_mem_open_of_zero hV h0V
  have hnU : recipSeq n ∈ U := hKU ⟨n, rfl⟩
  obtain ⟨V', hV', hnV', C', hC', hsubV'⟩ := hUo (recipSeq n) hnU
  obtain ⟨w, hwVV', hwCC'⟩ :=
    exists_mem_diff_countable (hV.inter hV') ⟨(recipSeq n).val, hnV, hnV'⟩ (hC.union hC')
  have hwW : (⟨w⟩ : CocountableInterval) ∈ W := hsubV ⟨w⟩ ⟨hwVV'.1, fun h ↦ hwCC' (Or.inl h)⟩
  have hwU : (⟨w⟩ : CocountableInterval) ∈ U := hsubV' ⟨w⟩ ⟨hwVV'.2, fun h ↦ hwCC' (Or.inr h)⟩
  exact Set.disjoint_left.1 hAB (hUA hwU) (hWB hwW)

private theorem not_semiregularSpace_ci : ¬ SemiregularSpace CocountableInterval := by
  intro hsr
  let K : Set CocountableInterval := range recipSeq
  have hKo : IsOpen Kᶜ := (isClosed_of_countable (countable_range recipSeq)).isOpen_compl
  have h0K : pt0 ∈ Kᶜ := by rintro ⟨n, hn⟩; exact recipSeq_ne_zero n hn
  obtain ⟨W, hWreg, h0W, hWK⟩ := hsr.isTopologicalBasis.exists_subset_of_mem_open h0K hKo
  have hWo : IsOpen W := hWreg ▸ isOpen_interior
  obtain ⟨V, hV, h0V, C, hC, hsubV⟩ := hWo pt0 h0W
  have hV_cl : CocountableInterval.val ⁻¹' V ⊆ closure W := by
    intro y hyV
    rw [mem_closure_iff]
    intro O hOo hyO
    obtain ⟨V', hV', hyV', C', hC', hsubV'⟩ := hOo y hyO
    obtain ⟨w, hwVV', hwCC'⟩ :=
      exists_mem_diff_countable (hV.inter hV') ⟨y.val, hyV, hyV'⟩ (hC.union hC')
    exact ⟨⟨w⟩, hsubV' ⟨w⟩ ⟨hwVV'.2, fun h ↦ hwCC' (Or.inr h)⟩,
      hsubV ⟨w⟩ ⟨hwVV'.1, fun h ↦ hwCC' (Or.inl h)⟩⟩
  have hV_open : IsOpen (CocountableInterval.val ⁻¹' V) := continuous_val.isOpen_preimage V hV
  have hV_int : CocountableInterval.val ⁻¹' V ⊆ interior (closure W) :=
    interior_maximal hV_cl hV_open
  rw [hWreg] at hV_int
  obtain ⟨n, hnV⟩ := recipSeq_mem_open_of_zero hV h0V
  exact hWK (hV_int hnV) ⟨n, rfl⟩

private theorem eventually_eq_of_tendsto {u : ℕ → CocountableInterval} {x : CocountableInterval}
    (hu : Tendsto u atTop (𝓝 x)) : ∀ᶠ n in atTop, u n = x := by
  let S : Set CocountableInterval := {y | ∃ n, u n = y ∧ y ≠ x}
  have hSc : S.Countable := (countable_range u).mono fun y h ↦ by
    obtain ⟨n, hn, _⟩ := h; exact ⟨n, hn⟩
  have hSo : IsOpen Sᶜ := (isClosed_of_countable hSc).isOpen_compl
  have hxS : x ∈ Sᶜ := fun h ↦ by obtain ⟨_, _, hne⟩ := h; exact hne rfl
  filter_upwards [hu.eventually (hSo.mem_nhds hxS)] with n hn
  by_contra hne
  exact hn ⟨n, rfl, hne⟩

private theorem not_sequentialSpace_ci : ¬ SequentialSpace CocountableInterval := by
  intro hseq
  have hseqCl : IsSeqClosed ({pt0}ᶜ : Set CocountableInterval) := by
    intro u x hu htend
    obtain ⟨N, hN⟩ := Filter.eventually_atTop.1 (eventually_eq_of_tendsto htend)
    rw [← hN N le_rfl]
    exact hu N
  have hopen : IsOpen ({pt0} : Set CocountableInterval) := by
    simpa using hseqCl.isClosed.isOpen_compl
  exact uncountable_of_isOpen_nonempty hopen ⟨pt0, rfl⟩ (countable_singleton pt0)

private theorem not_seqCompactSpace_ci : ¬ SeqCompactSpace CocountableInterval := by
  intro hsc
  obtain ⟨x, _, φ, hφ_mono, hφ_tendsto⟩ :=
    (isSeqCompact_univ (X := CocountableInterval)) (x := recipSeq) fun _ ↦ mem_univ _
  have hev := eventually_eq_of_tendsto hφ_tendsto
  rw [Filter.eventually_atTop] at hev
  obtain ⟨N, hN⟩ := hev
  have heq : recipSeq (φ N) = recipSeq (φ (N + 1)) :=
    (hN N le_rfl).trans (hN (N + 1) (by omega)).symm
  have hlt : φ N < φ (N + 1) := hφ_mono (Nat.lt_succ_self N)
  exact hlt.ne (recipSeq_injective heq)

private theorem not_separableSpace_ci : ¬ TopologicalSpace.SeparableSpace CocountableInterval := by
  intro hsep
  obtain ⟨D, hDc, hDd⟩ := hsep.exists_countable_dense
  have hDcl : IsClosed D := isClosed_of_countable hDc
  have hDuniv : D = Set.univ := by rw [← hDcl.closure_eq, hDd.closure_eq]
  exact uncountable_univ_ci (hDuniv ▸ hDc)

private theorem not_sigmaCompactSpace_ci : ¬ SigmaCompactSpace CocountableInterval := by
  intro hsc
  have hcov : (univ : Set CocountableInterval) = ⋃ n, compactCovering CocountableInterval n :=
    (iUnion_compactCovering CocountableInterval).symm
  have hc : (univ : Set CocountableInterval).Countable := by
    rw [hcov]
    exact countable_iUnion fun n ↦ (finite_of_isCompact (isCompact_compactCovering _ n)).countable
  exact uncountable_univ_ci hc

private theorem not_weaklyLocallyCompactSpace_ci :
    ¬ WeaklyLocallyCompactSpace CocountableInterval := by
  intro hwlc
  obtain ⟨K, hKc, hKmem⟩ := hwlc.exists_compact_mem_nhds pt0
  rw [mem_nhds_iff] at hKmem
  obtain ⟨U, hUK, hUo, h0U⟩ := hKmem
  exact uncountable_of_isOpen_nonempty hUo ⟨pt0, h0U⟩ ((finite_of_isCompact hKc).countable.mono hUK)

private theorem not_compactSpace_ci : ¬ CompactSpace CocountableInterval := fun h ↦
  uncountable_univ_ci (finite_of_isCompact h.isCompact_univ).countable

private theorem pt0_mem_closure_compl : pt0 ∈ closure ({pt0}ᶜ : Set CocountableInterval) := by
  rw [mem_closure_iff]
  intro U hUo h0U
  by_contra hnot
  have hsub : U ⊆ {pt0} := fun y hyU ↦ by
    by_contra hne
    exact hnot ⟨y, hyU, hne⟩
  exact uncountable_of_isOpen_nonempty hUo ⟨pt0, h0U⟩ ((countable_singleton pt0).mono hsub)

private theorem not_countablyTightSpace_ci : ¬ CountablyTightSpace CocountableInterval := by
  intro hct
  obtain ⟨C, hCsub, hCc, h0C⟩ := hct.out ({pt0}ᶜ) pt0 pt0_mem_closure_compl
  rw [(isClosed_of_countable hCc).closure_eq] at h0C
  exact hCsub h0C rfl

private theorem not_radialSpace_ci : ¬ RadialSpace CocountableInterval := by
  intro hrad
  obtain ⟨S, hSne, hlin, hwf, hSsub, htend⟩ :=
    hrad.out ({pt0}ᶜ) pt0 pt0_mem_closure_compl
  have hbound : ∀ n : ℕ, ∃ s : S, ∀ t : S, s ≤ t → t.val.val.val < 1 / ((n : ℝ) + 1) := by
    intro n
    let U : Set CocountableInterval := {y | y.val.val < 1 / ((n : ℝ) + 1)}
    have hUo : IsOpen U :=
      (continuous_subtypeVal.comp continuous_val).isOpen_preimage _ isOpen_Iio
    have h0U : pt0 ∈ U := by change (0 : ℝ) < 1 / ((n : ℝ) + 1); positivity
    have hev := htend.eventually (hUo.mem_nhds h0U)
    rw [Filter.eventually_atTop] at hev
    exact hev
  choose s hs using hbound
  let C : Set CocountableInterval := range (fun n : ℕ ↦ (s n).val)
  have hCc : C.Countable := countable_range _
  have h0C : pt0 ∉ C := by
    rintro ⟨n, hn⟩
    exact hSsub (s n).property hn
  have hev := htend.eventually ((isClosed_of_countable hCc).isOpen_compl.mem_nhds h0C)
  rw [Filter.eventually_atTop] at hev
  obtain ⟨t₀, ht₀⟩ := hev
  have hlt_all : ∀ n : ℕ, t₀.val.val.val < 1 / ((n : ℝ) + 1) := by
    intro n
    have hle : s n ≤ t₀ := by
      by_contra hnot
      have hts : t₀ ≤ s n := le_of_not_ge hnot
      exact ht₀ (s n) hts ⟨n, rfl⟩
    exact hs n t₀ hle
  have hle0 : t₀.val.val.val ≤ 0 := by
    by_contra hpos
    push Not at hpos
    obtain ⟨n, hn⟩ := exists_nat_gt (1 / t₀.val.val.val)
    have h1 : 1 / ((n : ℝ) + 1) < t₀.val.val.val := by
      have h2 : 1 / t₀.val.val.val < (n : ℝ) + 1 := by linarith
      have h3 : 1 < ((n : ℝ) + 1) * t₀.val.val.val := (div_lt_iff₀ hpos).1 h2
      exact (div_lt_iff₀ (by positivity : (0 : ℝ) < (n : ℝ) + 1)).2 (by linarith)
    linarith [hlt_all n]
  have heq0 : t₀.val = pt0 := by
    cases t₀ with
    | mk x hx =>
      cases x with
      | mk v =>
        ext; exact le_antisymm hle0 v.property.1
  exact hSsub t₀.property heq0

end PseudocompactSubmetrizableSol

open PseudocompactSubmetrizableSol

/-- `TBE-OP-6999`: `CocountableInterval` is pseudocompact, submetrizable, and not completely
normal. -/
theorem tbe_op_6999 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6999 :=
  ⟨CocountableInterval, inferInstance, pseudocompactSpace_ci, submetrizableSpace_ci, fun h ↦
    not_regularSpace_ci (by have _ := h; infer_instance)⟩

/-- `TBE-OP-7385`: `CocountableInterval` is pseudocompact, submetrizable, and not σ-locally
compact. -/
theorem tbe_op_7385 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7385 :=
  ⟨CocountableInterval, inferInstance, pseudocompactSpace_ci, submetrizableSpace_ci,
    fun h ↦ not_sigmaCompactSpace_ci h.1⟩

/-- `TBE-OP-7725`: `CocountableInterval` is pseudocompact, submetrizable, and not second
countable. -/
theorem tbe_op_7725 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7725 :=
  ⟨CocountableInterval, inferInstance, pseudocompactSpace_ci, submetrizableSpace_ci, fun h ↦
    not_sequentialSpace_ci (by have _ := h; infer_instance)⟩

/-- `TBE-OP-7832`: `CocountableInterval` is pseudocompact, submetrizable, and not
Fréchet–Urysohn. -/
theorem tbe_op_7832 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7832 :=
  ⟨CocountableInterval, inferInstance, pseudocompactSpace_ci, submetrizableSpace_ci, fun h ↦
    not_sequentialSpace_ci (by have _ := h; infer_instance)⟩

/-- `TBE-OP-7837`: `CocountableInterval` is pseudocompact, submetrizable, and not first
countable. -/
theorem tbe_op_7837 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7837 :=
  ⟨CocountableInterval, inferInstance, pseudocompactSpace_ci, submetrizableSpace_ci, fun h ↦
    not_sequentialSpace_ci (by have _ := h; infer_instance)⟩

/-- `TBE-OP-7908`: `CocountableInterval` is pseudocompact, submetrizable, and not Corson
compact. -/
theorem tbe_op_7908 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7908 :=
  ⟨CocountableInterval, inferInstance, pseudocompactSpace_ci, submetrizableSpace_ci,
    fun h ↦ not_compactSpace_ci h.out.1⟩

/-- `TBE-OP-7910`: `CocountableInterval` is pseudocompact, submetrizable, and not dyadic. -/
theorem tbe_op_7910 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7910 :=
  ⟨CocountableInterval, inferInstance, pseudocompactSpace_ci, submetrizableSpace_ci,
    fun h ↦ not_compactSpace_ci h.out.1⟩

/-- `TBE-OP-7953`: `CocountableInterval` is pseudocompact, submetrizable, and not radial. -/
theorem tbe_op_7953 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7953 :=
  ⟨CocountableInterval, inferInstance, pseudocompactSpace_ci, submetrizableSpace_ci,
    not_radialSpace_ci⟩

/-- `TBE-OP-7954`: `CocountableInterval` is pseudocompact, submetrizable, and not sequential. -/
theorem tbe_op_7954 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7954 :=
  ⟨CocountableInterval, inferInstance, pseudocompactSpace_ci, submetrizableSpace_ci,
    not_sequentialSpace_ci⟩

/-- `TBE-OP-7981`: `CocountableInterval` is pseudocompact, submetrizable, and not completely
regular. -/
theorem tbe_op_7981 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7981 :=
  ⟨CocountableInterval, inferInstance, pseudocompactSpace_ci, submetrizableSpace_ci, fun h ↦
    not_regularSpace_ci (by have _ := h; infer_instance)⟩

/-- `TBE-OP-8000`: `CocountableInterval` is pseudocompact, submetrizable, and does not have a
σ-locally finite base. -/
theorem tbe_op_8000 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8000 :=
  ⟨CocountableInterval, inferInstance, pseudocompactSpace_ci, submetrizableSpace_ci, fun h ↦
    not_sequentialSpace_ci (by have _ := h; infer_instance)⟩

/-- `TBE-OP-8001`: `CocountableInterval` is pseudocompact, submetrizable, and not hereditarily
separable. -/
theorem tbe_op_8001 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8001 :=
  ⟨CocountableInterval, inferInstance, pseudocompactSpace_ci, submetrizableSpace_ci, fun h ↦ by
    have _ := h.out Set.univ
    have hsep : TopologicalSpace.IsSeparable (Set.univ : Set CocountableInterval) := by
      rw [← (Homeomorph.Set.univ CocountableInterval).surjective.range_eq]
      exact TopologicalSpace.isSeparable_range (Homeomorph.Set.univ CocountableInterval).continuous
    exact not_separableSpace_ci (TopologicalSpace.isSeparable_univ_iff.1 hsep)⟩

/-- `TBE-OP-8101`: `CocountableInterval` is pseudocompact, submetrizable, and not completely
metrizable. -/
theorem tbe_op_8101 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8101 :=
  ⟨CocountableInterval, inferInstance, pseudocompactSpace_ci, submetrizableSpace_ci, fun h ↦
    not_regularSpace_ci (by have _ := h; infer_instance)⟩

/-- `TBE-OP-8107`: `CocountableInterval` is pseudocompact, submetrizable, and not sequentially
compact. -/
theorem tbe_op_8107 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8107 :=
  ⟨CocountableInterval, inferInstance, pseudocompactSpace_ci, submetrizableSpace_ci,
    not_seqCompactSpace_ci⟩

/-- `TBE-OP-8139`: `CocountableInterval` is pseudocompact, submetrizable, and not regular. -/
theorem tbe_op_8139 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8139 :=
  ⟨CocountableInterval, inferInstance, pseudocompactSpace_ci, submetrizableSpace_ci,
    not_regularSpace_ci⟩

/-- `TBE-OP-8156`: `CocountableInterval` is pseudocompact, submetrizable, and not separable. -/
theorem tbe_op_8156 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8156 :=
  ⟨CocountableInterval, inferInstance, pseudocompactSpace_ci, submetrizableSpace_ci,
    not_separableSpace_ci⟩

/-- `TBE-OP-8240`: `CocountableInterval` is pseudocompact, submetrizable, and not weakly locally
compact. -/
theorem tbe_op_8240 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8240 :=
  ⟨CocountableInterval, inferInstance, pseudocompactSpace_ci, submetrizableSpace_ci,
    not_weaklyLocallyCompactSpace_ci⟩

/-- `TBE-OP-8284`: `CocountableInterval` is pseudocompact, submetrizable, and does not have
countable tightness. -/
theorem tbe_op_8284 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8284 :=
  ⟨CocountableInterval, inferInstance, pseudocompactSpace_ci, submetrizableSpace_ci,
    not_countablyTightSpace_ci⟩

/-- `TBE-OP-8313`: Disproved — every pseudocompact submetrizable space has cardinality at most
`𝔠 ≤ 2^𝔠`. -/
theorem tbe_op_8313 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8313 := by
  rintro ⟨X, _, hp, hs, hnot⟩
  have hle : #X ≤ 𝔠 := @PseudocompactSpace.card_le_continuum_of_submetrizable X _ hp hs
  exact hnot (hle.trans (Cardinal.cantor 𝔠).le)

/-- `TBE-OP-8323`: `CocountableInterval` is pseudocompact, submetrizable, and not semiregular. -/
theorem tbe_op_8323 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8323 :=
  ⟨CocountableInterval, inferInstance, pseudocompactSpace_ci, submetrizableSpace_ci,
    not_semiregularSpace_ci⟩

/-- `TBE-OP-9427`: `CocountableInterval` is pseudocompact, submetrizable, and not σ-compact. -/
theorem tbe_op_9427 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9427 :=
  ⟨CocountableInterval, inferInstance, pseudocompactSpace_ci, submetrizableSpace_ci,
    not_sigmaCompactSpace_ci⟩

end TopologyByExample.OpenProblems.Solutions
