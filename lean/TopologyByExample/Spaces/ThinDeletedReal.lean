/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.SparseTwin050

/-!
# The real line with thin sets removable

Call a set `C ⊆ ℝ` *thin* if `C` and its closure are countable. We refine the topology of `ℝ` by
taking as a basis the sets `U \ C` with `U` open and `C` thin. In the resulting space:

* no injective sequence converges: it would converge in `ℝ`, and the set of its values other than
  the limit is thin, so its complement is a neighbourhood of the limit;
* compact sets are finite: an infinite compact set has an accumulation point `x` in `ℝ`, and a
  sequence of its points converging to `x` gives an infinite thin set `S`, which is closed and
  discrete in the new topology, while lying inside the compact set;
* hence the space, being uncountable, is not σ-compact;
* every subspace `A` is separable: for each rational interval `I`, take all of `A ∩ I` if it is
  countable and otherwise a countable subset dense in `A ∩ I` for the usual topology; a basic set
  `U \ C` meeting `A` cannot miss the union, since an uncountable `A ∩ I` is not covered by the
  countable closure of the thin set `C`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.ThinDeletedReal

/-- The underlying set of the space: the real numbers. -/
def Space : Type := ℝ

/-- The identification of the space with `ℝ`. -/
def toReal : Space ≃ ℝ := Equiv.refl ℝ

/-- A set of reals is thin if it and its closure are countable. -/
def Thin (C : Set ℝ) : Prop := C.Countable ∧ (closure C).Countable

/-- Subsets of thin sets are thin. -/
theorem Thin.mono {C D : Set ℝ} (hC : Thin C) (h : D ⊆ C) : Thin D :=
  ⟨hC.1.mono h, hC.2.mono (closure_mono h)⟩

/-- Unions of two thin sets are thin. -/
theorem Thin.union {C D : Set ℝ} (hC : Thin C) (hD : Thin D) : Thin (C ∪ D) :=
  ⟨hC.1.union hD.1, by rw [closure_union]; exact hC.2.union hD.2⟩

/-- The empty set is thin. -/
theorem thin_empty : Thin ∅ := ⟨countable_empty, by simp⟩

/-- The values of a convergent sequence form a thin set. -/
theorem thin_of_tendsto {u : ℕ → ℝ} {x : ℝ} (hu : Tendsto u atTop (𝓝 x)) {S : Set ℝ}
    (hS : S ⊆ range u) : Thin S :=
  ⟨(countable_range u).mono hS, ((countable_range u).insert x).mono
    ((closure_mono hS).trans
      (hu.isCompact_insert_range.isClosed.closure_subset_iff.2 (subset_insert _ _)))⟩

/-- The basic open sets `U \ C`, `U` open and `C` thin. -/
def basis : Set (Set Space) :=
  {V | ∃ U C : Set ℝ, IsOpen U ∧ Thin C ∧ V = toReal ⁻¹' (U \ C)}

/-- The topology of the space. -/
instance : TopologicalSpace Space := generateFrom basis

/-- The basic sets form a basis. -/
theorem isTopologicalBasis : IsTopologicalBasis basis where
  exists_subset_inter := by
    rintro _ ⟨U, C, hU, hC, rfl⟩ _ ⟨U', C', hU', hC', rfl⟩ x hx
    refine ⟨toReal ⁻¹' ((U ∩ U') \ (C ∪ C')), ⟨_, _, hU.inter hU', hC.union hC', rfl⟩, ?_, ?_⟩
    · simp only [mem_inter_iff, mem_preimage, Set.mem_sdiff, mem_union] at hx ⊢; tauto
    · intro y hy; simp only [mem_inter_iff, mem_preimage, Set.mem_sdiff, mem_union] at hy ⊢; tauto
  sUnion_eq := eq_univ_of_forall fun _ ↦
    ⟨univ, ⟨univ, ∅, isOpen_univ, thin_empty, by simp⟩, mem_univ _⟩
  eq_generateFrom := rfl

/-- Basic sets are open. -/
theorem isOpen_basic {U C : Set ℝ} (hU : IsOpen U) (hC : Thin C) :
    IsOpen (toReal ⁻¹' (U \ C)) :=
  isOpen_generateFrom_of_mem ⟨U, C, hU, hC, rfl⟩

/-- The identification with `ℝ` is continuous. -/
theorem continuous_toReal : Continuous toReal :=
  continuous_def.2 fun U hU ↦ by simpa using isOpen_basic hU thin_empty

/-- A thin set is closed in the space. -/
theorem isClosed_thin {S : Set ℝ} (hS : Thin S) : IsClosed (toReal ⁻¹' S) := by
  rw [← isOpen_compl_iff]
  convert isOpen_basic isOpen_univ hS using 1
  ext; simp

/-- No injective sequence converges. -/
theorem not_hasNontrivialConvergentSequence :
    ¬ TopologyByExample.HasNontrivialConvergentSequence Space := by
  rintro ⟨f, y, hinj, hf⟩
  have hr : Tendsto (toReal ∘ f) atTop (𝓝 (toReal y)) := (continuous_toReal.tendsto y).comp hf
  set S : Set ℝ := range (toReal ∘ f) \ {toReal y} with hSdef
  have hopen : IsOpen (toReal ⁻¹' (univ \ S)) :=
    isOpen_basic isOpen_univ (thin_of_tendsto hr sdiff_subset)
  have hy : y ∈ toReal ⁻¹' (univ \ S) := by simp [S]
  obtain ⟨N, hN⟩ := eventually_atTop.1 (hf (hopen.mem_nhds hy))
  have key : ∀ n, N ≤ n → f n = y := fun n hn ↦ by
    by_contra h
    exact (hN n hn).2 ⟨⟨n, rfl⟩, fun h' ↦ h (toReal.injective h')⟩
  exact absurd (hinj ((key N le_rfl).trans (key (N + 1) (by omega)).symm)) (by omega)

/-- Compact subsets of the space are finite. -/
theorem finite_of_isCompact {K : Set Space} (hK : IsCompact K) : K.Finite := by
  by_contra hinf
  set s : Set ℝ := toReal '' K
  have hs : s.Infinite := (Set.infinite_coe_iff.1 (Set.infinite_coe_iff.2 hinf)).image
    toReal.injective.injOn
  obtain ⟨x, -, hx⟩ := hs.exists_accPt_of_subset_isCompact (hK.image continuous_toReal) subset_rfl
  have : (𝓝[≠] x ⊓ 𝓟 s).NeBot := hx
  obtain ⟨u, hu⟩ := exists_seq_tendsto (𝓝[≠] x ⊓ 𝓟 s)
  set S : Set ℝ := {r | r ∈ s ∧ r ≠ x ∧ r ∈ range u}
  have hux : Tendsto u atTop (𝓝 x) := hu.mono_right (inf_le_left.trans nhdsWithin_le_nhds)
  have hev : ∀ᶠ n in atTop, u n ∈ S := by
    have h1 : ∀ᶠ n in atTop, u n ∈ s := hu.mono_right inf_le_right (mem_principal_self s)
    have h2 : ∀ᶠ n in atTop, u n ∈ ({x}ᶜ : Set ℝ) :=
      hu.mono_right inf_le_left self_mem_nhdsWithin
    filter_upwards [h1, h2] with n h1 h2 using ⟨h1, h2, n, rfl⟩
  have hSthin : Thin S := thin_of_tendsto hux fun r hr ↦ hr.2.2
  have hSinf : S.Infinite := by
    intro hfin
    have : ∀ᶠ n in atTop, u n ∉ S :=
      hux (hfin.isClosed.isOpen_compl.mem_nhds fun h ↦ h.2.1 rfl)
    obtain ⟨n, h1, h2⟩ := (hev.and this).exists
    exact h2 h1
  have hT : IsCompact (K ∩ toReal ⁻¹' S) := hK.inter_right (isClosed_thin hSthin)
  let W : S → Set Space := fun r ↦ toReal ⁻¹' (univ \ (S \ {r.val}))
  have hWo : ∀ r, IsOpen (W r) := fun r ↦ isOpen_basic isOpen_univ (hSthin.mono sdiff_subset)
  have hcov : K ∩ toReal ⁻¹' S ⊆ ⋃ r, W r := fun p hp ↦
    mem_iUnion.2 ⟨⟨toReal p, hp.2⟩, by simp [W]⟩
  obtain ⟨F, hF⟩ := hT.elim_finite_subcover W hWo hcov
  apply hSinf
  refine ((F.finite_toSet.image fun r : S ↦ r.val)).subset ?_
  intro r hr
  obtain ⟨p, hpK, rfl⟩ := hr.1
  have := hF ⟨hpK, hr⟩
  simp only [mem_iUnion, W, mem_preimage, Set.mem_sdiff, mem_univ, mem_singleton_iff, true_and,
    not_and, not_not, exists_prop] at this
  obtain ⟨i, hiF, hi⟩ := this
  exact ⟨i, hiF, (hi hr).symm⟩

/-- The space is not σ-compact. -/
theorem not_sigmaCompactSpace : ¬ SigmaCompactSpace Space := by
  intro _
  have h : (univ : Set Space).Countable := by
    rw [← iUnion_compactCovering]
    exact countable_iUnion fun n ↦
      (finite_of_isCompact (isCompact_compactCovering Space n)).countable
  apply Cardinal.not_countable_real
  have := h.image toReal
  rwa [image_univ, toReal.surjective.range_eq] at this

/-- Every subspace of the space is separable. -/
theorem hereditarilySeparable : TopologyByExample.HereditarilySeparableSpace Space := by
  refine ⟨fun S ↦ ?_⟩
  set s : Set ℝ := toReal '' S
  let I : ℚ × ℚ → Set ℝ := fun q ↦ Ioo (q.1 : ℝ) q.2
  have hsep : ∀ q, ∃ T ⊆ s ∩ I q, T.Countable ∧ s ∩ I q ⊆ closure T ∧
      ((s ∩ I q).Countable → T = s ∩ I q) := by
    intro q
    by_cases hc : (s ∩ I q).Countable
    · exact ⟨_, subset_rfl, hc, subset_closure, fun _ ↦ rfl⟩
    · obtain ⟨T, hTs, hTc, hT⟩ :=
        (IsSeparable.of_separableSpace (s ∩ I q)).exists_countable_dense_subset
      exact ⟨T, hTs, hTc, hT, fun h ↦ absurd h hc⟩
  choose T hTs hTc hTcl hTeq using hsep
  set D0 : Set Space := toReal ⁻¹' (⋃ q, T q)
  have hD0S : D0 ⊆ S := by
    intro y hy
    obtain ⟨q, hq⟩ := mem_iUnion.1 hy
    obtain ⟨z, hz, hzy⟩ := ((hTs q) hq).1
    rwa [← toReal.injective hzy]
  have hD0c : D0.Countable := (countable_iUnion hTc).preimage toReal.injective
  have hdense : S ⊆ closure D0 := by
    intro y hy
    rw [isTopologicalBasis.mem_closure_iff]
    rintro _ ⟨U, C, hU, hC, rfl⟩ hyV
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hU _ hyV.1
    obtain ⟨a, ha1, ha2⟩ := exists_rat_btwn (show toReal y - ε < toReal y by linarith)
    obtain ⟨b, hb1, hb2⟩ := exists_rat_btwn (show toReal y < toReal y + ε by linarith)
    have hIU : I (a, b) ⊆ U := fun r hr ↦ hball (by
      rw [Real.ball_eq_Ioo]; exact ⟨by linarith [hr.1], by linarith [hr.2]⟩)
    have hyI : toReal y ∈ s ∩ I (a, b) := ⟨⟨y, hy, rfl⟩, ha2, hb1⟩
    by_cases hc : (s ∩ I (a, b)).Countable
    · refine ⟨y, hyV, ?_⟩
      exact mem_iUnion.2 ⟨(a, b), (hTeq (a, b) hc).symm ▸ hyI⟩
    · by_contra hne
      apply hc
      refine hC.2.mono ((hTcl (a, b)).trans (closure_mono ?_))
      intro r hr
      by_contra hrC
      apply hne
      refine ⟨toReal.symm r, ⟨?_, ?_⟩, ?_⟩
      · simpa using hIU (hTs (a, b) hr).2
      · simpa using hrC
      · change toReal (toReal.symm r) ∈ ⋃ q, T q
        rw [Equiv.apply_symm_apply]
        exact mem_iUnion.2 ⟨(a, b), hr⟩
  refine ⟨⟨Subtype.val ⁻¹' D0, hD0c.preimage Subtype.val_injective, ?_⟩⟩
  rw [dense_iff_closure_eq, IsInducing.subtypeVal.closure_eq_preimage_closure_image,
    image_preimage_eq_inter_range, Subtype.range_coe, inter_eq_left.2 hD0S]
  exact eq_univ_of_forall fun p ↦ hdense p.property

end TopologyByExample.ThinDeletedReal
