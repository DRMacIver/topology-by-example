/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.Spaces.ScatteredOmegaOneInterval

/-!
# TBE-OP-5195: not regular, normal, connected, not path connected, countably compact, not WLC

We prove the row using `ScatteredOmegaOneInterval`. It is already known to be normal, connected,
scattered (hence neither regular nor path connected, as it is nontrivial and connected), and
countably compact. We show by transfinite induction on the ordinal level bound that every compact
subset is countable, whereas every neighbourhood of `(0, 1)` contains an uncountable subset of
level `0`, so the space is not weakly locally compact. A short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5195

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.FrontierMined

private theorem isOpen_level_lt (α : OmegaOne) :
    IsOpen {p : ScatteredOmegaOneInterval | p.level < α} := by
  rw [ScatteredOmegaOneInterval.isOpen_iff]
  exact ⟨fun _ _ _ h hβα ↦ hβα.trans h,
    fun _ _ h _ ↦ ⟨Set.univ, isOpen_univ, trivial, fun _ _ _ hβα ↦ hβα.trans h⟩⟩

private theorem isOpen_topSlice_union (T : Set ScatteredOmegaOneInterval) (β : OmegaOne)
    (hT : ∀ p ∈ T, p.level = β) (W : Set unitInterval) (hW : IsOpen W)
    (hTW : ∀ p ∈ T, p.coord ∈ W) :
    IsOpen (T ∪ {p : ScatteredOmegaOneInterval | p.coord ∈ W ∧ p.level < β}) := by
  rw [ScatteredOmegaOneInterval.isOpen_iff]
  refine ⟨fun t α γ hp hγα ↦ ?_, fun t α hp _ ↦ ?_⟩
  · rcases hp with hp | ⟨htW, hαβ⟩
    · exact Or.inr ⟨hTW ⟨t, α⟩ hp, hT ⟨t, α⟩ hp ▸ hγα⟩
    · exact Or.inr ⟨htW, hγα.trans hαβ⟩
  · rcases hp with hp | ⟨htW, hαβ⟩
    · exact ⟨W, hW, hTW ⟨t, α⟩ hp, fun s hs γ hγα ↦ Or.inr ⟨hs, hT ⟨t, α⟩ hp ▸ hγα⟩⟩
    · exact ⟨W, hW, htW, fun s hs γ hγα ↦ Or.inr ⟨hs, hγα.trans hαβ⟩⟩

private theorem countable_of_isCompact_lt :
    ∀ α : OmegaOne, ∀ K : Set ScatteredOmegaOneInterval,
      IsCompact K → (∀ p ∈ K, p.level < α) → K.Countable := by
  intro α
  induction α using WellFoundedLT.induction with
  | ind α ih =>
    intro K hK hlt
    by_cases hsucc : ∃ β : OmegaOne, α = Order.succ β
    · rcases hsucc with ⟨β, rfl⟩
      have hle : ∀ p ∈ K, p.level ≤ β := fun p hp ↦ Order.lt_succ_iff.1 (hlt p hp)
      let T : Set ScatteredOmegaOneInterval := {p ∈ K | p.level = β}
      have hTfin : T.Finite := by
        let cov : Option T → Set ScatteredOmegaOneInterval
          | none => {p | p.level < β}
          | some q => {q.val} ∪ {p | p.level < β}
        have hcovOpen : ∀ i, IsOpen (cov i) := by
          rintro (_ | ⟨⟨t, γ⟩, hq⟩)
          · exact isOpen_level_lt β
          · have hγβ : γ = β := hq.2
            subst hγβ
            simpa [cov] using ScatteredOmegaOneInterval.isOpen_singleton_union_lt t γ
        have hKsub : K ⊆ ⋃ i, cov i := fun p hp ↦ by
          rcases lt_or_eq_of_le (hle p hp) with h | h
          · exact Set.mem_iUnion.2 ⟨none, h⟩
          · exact Set.mem_iUnion.2 ⟨some ⟨p, hp, h⟩, Or.inl rfl⟩
        obtain ⟨F, hF⟩ := hK.elim_finite_subcover cov hcovOpen hKsub
        have hTsub : T ⊆ (fun i : Option T ↦ Option.elim' (⟨0, ⊥⟩ : ScatteredOmegaOneInterval)
            Subtype.val i) '' (F : Set (Option T)) := by
          intro p hp
          obtain ⟨i, hiF, hpi⟩ := Set.mem_iUnion₂.1 (hF hp.1)
          rcases i with _ | ⟨q, hq⟩
          · have hlt' : p.level < β := hpi
            exact (lt_irrefl β (hp.2 ▸ hlt')).elim
          · rcases hpi with rfl | hpi
            · exact ⟨some ⟨p, hp⟩, hiF, rfl⟩
            · have hlt' : p.level < β := hpi
              exact (lt_irrefl β (hp.2 ▸ hlt')).elim
        exact (F.finite_toSet.image _).subset hTsub
      let coords : Set unitInterval := (fun p : ScatteredOmegaOneInterval ↦ p.coord) '' T
      have hcoordsFin : coords.Finite := hTfin.image _
      let W (n : ℕ) : Set unitInterval := ⋃ t ∈ coords, Metric.ball t (1 / ((n : ℝ) + 1))
      let U (n : ℕ) : Set ScatteredOmegaOneInterval :=
        T ∪ {p | p.coord ∈ W n ∧ p.level < β}
      have hUopen (n : ℕ) : IsOpen (U n) :=
        isOpen_topSlice_union T β (fun _ hp ↦ hp.2) (W n)
          (isOpen_biUnion fun _ _ ↦ Metric.isOpen_ball)
          fun p hp ↦ Set.mem_iUnion₂.2 ⟨p.coord, ⟨p, hp, rfl⟩,
            Metric.mem_ball_self (by positivity)⟩
      have hKdiffCnt (n : ℕ) : (K \ U n).Countable := by
        refine ih β (Order.lt_succ β) (K \ U n) (hK.diff (hUopen n)) fun p hp ↦ ?_
        rcases lt_or_eq_of_le (hle p hp.1) with h | h
        · exact h
        · exact (hp.2 (Or.inl ⟨hp.1, h⟩)).elim
      let B : Set ScatteredOmegaOneInterval :=
        {p | p.coord ∈ coords ∧ p.level ≤ β}
      have hBcnt : B.Countable := by
        have hIic : (Set.Iic β).Countable := by
          have hlt' : (Set.Iio (Order.succ β)).Countable := OmegaOne.countable_Iio _
          exact hlt'.mono fun γ (hγ : γ ≤ β) ↦ (Order.lt_succ_iff.2 hγ : γ < Order.succ β)
        have hprod : (coords ×ˢ Set.Iic β).Countable := hcoordsFin.countable.prod hIic
        have hBsub : B ⊆ (fun q : unitInterval × OmegaOne ↦
            (⟨q.1, q.2⟩ : ScatteredOmegaOneInterval)) '' (coords ×ˢ Set.Iic β) :=
          fun p hp ↦ ⟨(p.coord, p.level), hp, rfl⟩
        exact (hprod.image _).mono hBsub
      have hKsub : K ⊆ (⋃ n : ℕ, K \ U n) ∪ B := by
        intro p hp
        by_cases hmem : ∀ n : ℕ, p ∈ U n
        · right
          refine ⟨?_, hle p hp⟩
          by_cases hpT : p ∈ T
          · exact ⟨p, hpT, rfl⟩
          · have hclose : p.coord ∈ closure coords := by
              rw [Metric.mem_closure_iff]
              intro ε hε
              obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
              rcases hmem n with hT' | ⟨hWn, _⟩
              · exact (hpT hT').elim
              · obtain ⟨t, ht, hdt⟩ := Set.mem_iUnion₂.1 hWn
                exact ⟨t, ht, lt_trans hdt hn⟩
            rwa [hcoordsFin.isClosed.closure_eq] at hclose
        · push Not at hmem
          obtain ⟨n, hn⟩ := hmem
          exact Or.inl (Set.mem_iUnion.2 ⟨n, hp, hn⟩)
      exact ((Set.countable_iUnion hKdiffCnt).union hBcnt).mono hKsub
    · have hKsub : K ⊆ ⋃ β : {β : OmegaOne // β < α},
          {p : ScatteredOmegaOneInterval | p.level < β.val} := by
        intro p hp
        have hltp : p.level < α := hlt p hp
        have hsuccLt : Order.succ p.level < α := by
          rcases lt_or_eq_of_le (Order.succ_le_of_lt hltp) with h | h
          · exact h
          · exact (hsucc ⟨p.level, h.symm⟩).elim
        exact Set.mem_iUnion.2 ⟨⟨Order.succ p.level, hsuccLt⟩, Order.lt_succ p.level⟩
      obtain ⟨F, hF⟩ := hK.elim_finite_subcover
        (fun β : {β : OmegaOne // β < α} ↦ {p : ScatteredOmegaOneInterval | p.level < β.val})
        (fun β ↦ isOpen_level_lt β.val) hKsub
      rcases F.eq_empty_or_nonempty with rfl | hFne
      · have hKemp : K = ∅ := Set.eq_empty_of_subset_empty (by simpa using hF)
        exact hKemp ▸ Set.countable_empty
      · let m := F.sup' hFne Subtype.val
        have hmLt : m < α := by
          rw [Finset.sup'_lt_iff]
          exact fun β _ ↦ β.property
        refine ih m hmLt K hK fun p hp ↦ ?_
        obtain ⟨β, hβF, hpβ⟩ := Set.mem_iUnion₂.1 (hF hp)
        exact lt_of_lt_of_le hpβ (Finset.le_sup' Subtype.val hβF)

private theorem continuous_coord :
    Continuous (fun p : ScatteredOmegaOneInterval ↦ p.coord) := by
  rw [continuous_def]
  intro V hV
  rw [ScatteredOmegaOneInterval.isOpen_iff]
  exact ⟨fun _ _ _ hp _ ↦ hp, fun t _ hp _ ↦ ⟨V, hV, hp, fun _ hs _ _ ↦ hs⟩⟩

private theorem countable_of_isCompact {K : Set ScatteredOmegaOneInterval} (hK : IsCompact K) :
    K.Countable := by
  obtain ⟨F, hF⟩ := hK.elim_finite_subcover
    (fun α : OmegaOne ↦ {p : ScatteredOmegaOneInterval | p.level < α})
    isOpen_level_lt (fun p _ ↦ Set.mem_iUnion.2 ⟨Order.succ p.level, Order.lt_succ p.level⟩)
  let α₀ : OmegaOne := F.sup id
  refine countable_of_isCompact_lt (Order.succ α₀) K hK fun p hp ↦ ?_
  obtain ⟨α, hαF, hpα⟩ := Set.mem_iUnion₂.1 (hF hp)
  exact lt_of_lt_of_le hpα ((Finset.le_sup (f := id) hαF).trans (Order.le_succ α₀))

private theorem not_weaklyLocallyCompactSpace :
    ¬WeaklyLocallyCompactSpace ScatteredOmegaOneInterval := by
  intro h
  obtain ⟨K, hK, hKnhd⟩ := h.exists_compact_mem_nhds ⟨0, Order.succ ⊥⟩
  obtain ⟨U, hUK, hUopen, hmem⟩ := mem_nhds_iff.1 hKnhd
  obtain ⟨V, hVopen, h0V, hVsub⟩ := (ScatteredOmegaOneInterval.isOpen_iff.1 hUopen).2
    0 (Order.succ ⊥) hmem (Order.lt_succ ⊥)
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hVopen 0 h0V
  have hKcnt : K.Countable := countable_of_isCompact hK
  let δ : ℝ := min (ε / 2) (1 / 2)
  have hδ : 0 < δ := lt_min (half_pos hε) (by norm_num)
  let f : Set.Icc (0 : ℝ) δ → ScatteredOmegaOneInterval := fun x ↦
    ⟨⟨x.val, x.property.1, (x.property.2.trans (min_le_right _ _)).trans (by norm_num)⟩, ⊥⟩
  have hf_inj : Function.Injective f := fun a b hab ↦
    Subtype.ext (congrArg (fun p : ScatteredOmegaOneInterval ↦ (p.coord : ℝ)) hab)
  have hf_mem : ∀ x, f x ∈ K := fun x ↦ by
    apply hUK
    refine hVsub (f x).coord (hball ?_) ⊥ (Order.lt_succ ⊥)
    change dist (x.val : ℝ) 0 < ε
    rw [Real.dist_eq, sub_zero, abs_of_nonneg x.property.1]
    exact lt_of_le_of_lt (x.property.2.trans (min_le_left _ _)) (half_lt_self hε)
  have hIccCnt : (Set.Icc (0 : ℝ) δ).Countable := by
    have : Countable K := hKcnt.to_subtype
    have : Countable (Set.Icc (0 : ℝ) δ) :=
      Function.Injective.countable (f := fun x ↦ (⟨f x, hf_mem x⟩ : K))
        fun a b hab ↦ hf_inj (congrArg Subtype.val hab)
    exact Set.countable_coe_iff.1 this
  have hle : Cardinal.mk (Set.Icc (0 : ℝ) δ) ≤ Cardinal.aleph0 :=
    Cardinal.mk_le_aleph0_iff.2 hIccCnt.to_subtype
  rw [Cardinal.mk_Icc_real hδ] at hle
  exact not_lt_of_ge hle Cardinal.aleph0_lt_continuum

private theorem not_pathPreconnectedSpace :
    ¬PathPreconnectedSpace ScatteredOmegaOneInterval := fun h ↦ by
  obtain ⟨γ⟩ := h.joined (⟨0, ⊥⟩ : ScatteredOmegaOneInterval) ⟨1, ⊥⟩
  have hcomp : IsCompact (Set.range γ) := isCompact_range γ.continuous
  have hcnt : (Set.range (fun t : unitInterval ↦ ((γ t).coord : ℝ))).Countable := by
    have h1 : (Set.range γ).Countable := countable_of_isCompact hcomp
    exact (h1.image fun p : ScatteredOmegaOneInterval ↦ (p.coord : ℝ)).mono
      (by rintro _ ⟨t, rfl⟩; exact ⟨γ t, ⟨t, rfl⟩, rfl⟩)
  have hconn : IsPreconnected (Set.range (fun t : unitInterval ↦ ((γ t).coord : ℝ))) :=
    isPreconnected_range (continuous_subtypeVal.comp (continuous_coord.comp γ.continuous))
  have hsub : Set.Icc (0 : ℝ) 1 ⊆ Set.range (fun t : unitInterval ↦ ((γ t).coord : ℝ)) := by
    have h0 : (0 : ℝ) ∈ Set.range (fun t : unitInterval ↦ ((γ t).coord : ℝ)) :=
      ⟨0, by simp [γ.source]⟩
    have h1 : (1 : ℝ) ∈ Set.range (fun t : unitInterval ↦ ((γ t).coord : ℝ)) :=
      ⟨1, by simp [γ.target]⟩
    exact hconn.Icc_subset h0 h1
  have hle : Cardinal.mk (Set.Icc (0 : ℝ) 1) ≤ Cardinal.aleph0 :=
    Cardinal.mk_le_aleph0_iff.2 (hcnt.mono hsub).to_subtype
  rw [Cardinal.mk_Icc_real zero_lt_one] at hle
  exact not_lt_of_ge hle Cardinal.aleph0_lt_continuum

private theorem not_regularSpace : ¬RegularSpace ScatteredOmegaOneInterval := fun _ ↦ by
  have hopen : IsOpen ({⟨0, ⊥⟩} : Set ScatteredOmegaOneInterval) := by
    simpa using ScatteredOmegaOneInterval.isOpen_singleton_union_lt 0 ⊥
  obtain ⟨F, ⟨hFnhd, hFcl⟩, hFsub⟩ :=
    (closed_nhds_basis (⟨0, ⊥⟩ : ScatteredOmegaOneInterval)).mem_iff.1 (hopen.mem_nhds rfl)
  have hFnot : (⟨0, Order.succ ⊥⟩ : ScatteredOmegaOneInterval) ∉ F := fun h ↦ by
    have := congrArg (fun p : ScatteredOmegaOneInterval ↦ p.level) (hFsub h)
    exact (Order.lt_succ ⊥).ne' this
  have hmem : (⟨0, ⊥⟩ : ScatteredOmegaOneInterval) ∈ Fᶜ :=
    (ScatteredOmegaOneInterval.isOpen_iff.1 hFcl.isOpen_compl).1 0 (Order.succ ⊥) ⊥ hFnot
      (Order.lt_succ ⊥)
  exact hmem (mem_of_mem_nhds hFnhd)

/-- TBE-OP-5195 holds: `ScatteredOmegaOneInterval` witnesses the row. -/
theorem proved :
    OtherPropertiesRowMUA6x058NotRegularAndNormalAndConnectedAndNotPathConnecHFB69D6 :=
  ⟨ScatteredOmegaOneInterval, inferInstance,
    ScatteredOmegaOneInterval.preconnectedSpace,
    ScatteredOmegaOneInterval.countablyCompactSpace,
    ScatteredOmegaOneInterval.normalSpace,
    not_pathPreconnectedSpace,
    not_regularSpace,
    not_weaklyLocallyCompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5195
