/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Topology.Metrizable.Urysohn
public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.Spaces.RSWPol
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesCore

/-!
# Solution to TBE-OP-5392

We prove
`FrontierMined.PolishSpacesRowMUA3x039LocallyConnectedAndNotCountableDimensionalAndWeaklH2D1F34`:
there exists a locally connected, weakly infinite-dimensional Polish space that is not
countable-dimensional.

## Construction

Let `f : (ℕ → Bool) → PolCompactum` be a continuous surjection from the Cantor space onto Pol's
weakly infinite-dimensional non-countable-dimensional compactum (by the Hausdorff–Alexandroff
theorem `exists_nat_bool_continuous_surjective_of_compact`). On `(ℕ → Bool) × unitInterval`,
consider the closed equivalence relation identifying `(c₁, t₁)` and `(c₂, t₂)` iff `t₁ = t₂` and:
- at `t₁ = 0`: `f c₁ = f c₂`,
- at `t₁ > 0`: `c₁ n = c₂ n` for all `n` with `(t₁ : ℝ) < (1 / 2) ^ n`.

The quotient `TreePol` is a compact metrizable (hence Polish) locally connected space (a Cantor
tree attached to `PolCompactum`). It contains a closed copy of `PolCompactum`, so it is not
countable-dimensional. For weak infinite-dimensionality, even-indexed partitions eliminate the
closed copy of `PolCompactum`, leaving a compact subset of a finite union of closed intervals
`T_N`, which is countable-dimensional and eliminated by the odd-indexed partitions.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5392

open Set Topology TopologicalSpace unitInterval PolishSpaces

noncomputable section

/-! ### Part 1: Cantor surjection onto `PolCompactum` and the tree quotient -/

/-- The Cantor space `ℕ → Bool`. -/
private abbrev Cantor : Type := ℕ → Bool

private lemma polCompactum_nonempty : Nonempty PolCompactum := by
  rcases polCompactum_hasIsolatedPoint with ⟨x, _⟩
  exact ⟨x⟩

private lemma exists_cantor_surj_pol :
    ∃ f : Cantor → PolCompactum, Continuous f ∧ Function.Surjective f := by
  have _ : CompactSpace PolCompactum := polCompactum_compact
  have _ : Nonempty PolCompactum := polCompactum_nonempty
  let _ : MetricSpace PolCompactum := metrizableSpaceMetric PolCompactum
  exact exists_nat_bool_continuous_surjective_of_compact PolCompactum

/-- A fixed continuous surjection from `Cantor` onto `PolCompactum`. -/
private def surjPol : Cantor → PolCompactum := exists_cantor_surj_pol.choose

private lemma continuous_surjPol : Continuous surjPol := exists_cantor_surj_pol.choose_spec.1

private lemma surjective_surjPol : Function.Surjective surjPol :=
  exists_cantor_surj_pol.choose_spec.2

/-- Equivalence relation on `Cantor × I` building a Cantor tree over `PolCompactum`. -/
private def treeRel (p q : Cantor × I) : Prop :=
  p.2 = q.2 ∧
    if p.2 = 0 then surjPol p.1 = surjPol q.1
    else ∀ n : ℕ, (p.2 : ℝ) < (1 / 2 : ℝ) ^ n → p.1 n = q.1 n

private lemma treeRel_refl (p : Cantor × I) : treeRel p p := by
  refine ⟨rfl, ?_⟩
  split_ifs
  · rfl
  · intro _ _; rfl

private lemma treeRel_symm {p q : Cantor × I} (h : treeRel p q) : treeRel q p := by
  rcases h with ⟨ht, hbody⟩
  refine ⟨ht.symm, ?_⟩
  rw [← ht]
  split_ifs with h0
  · simp only [h0, ↓reduceIte] at hbody; exact hbody.symm
  · simp only [h0, ↓reduceIte] at hbody; exact fun n hn ↦ (hbody n hn).symm

private lemma treeRel_trans {p q r : Cantor × I} (hpq : treeRel p q) (hqr : treeRel q r) :
    treeRel p r := by
  rcases hpq with ⟨ht1, hb1⟩
  rcases hqr with ⟨ht2, hb2⟩
  refine ⟨ht1.trans ht2, ?_⟩
  rw [← ht1] at hb2
  split_ifs with h0
  · simp only [h0, ↓reduceIte] at hb1 hb2; exact hb1.trans hb2
  · simp only [h0, ↓reduceIte] at hb1 hb2; exact fun n hn ↦ (hb1 n hn).trans (hb2 n hn)

private def treeSetoid : Setoid (Cantor × I) where
  r := treeRel
  iseqv := ⟨treeRel_refl, treeRel_symm, treeRel_trans⟩

/-- The locally connected Cantor-tree compactification over `PolCompactum`. -/
private def TreePol : Type := Quotient treeSetoid

private instance : TopologicalSpace TreePol := instTopologicalSpaceQuotient

/-- Quotient projection `Cantor × I → TreePol`. -/
private def qMap : Cantor × I → TreePol := Quotient.mk treeSetoid

private lemma continuous_qMap : Continuous qMap := continuous_quotient_mk'

private lemma surjective_qMap : Function.Surjective qMap := Quotient.mk_surjective

private lemma isQuotientMap_qMap : IsQuotientMap qMap := isQuotientMap_quotient_mk'

private lemma qMap_eq_iff (p q : Cantor × I) : qMap p = qMap q ↔ treeRel p q :=
  Quotient.eq (r := treeSetoid)

/-! ### Part 2: Closedness of `treeRel` and Polishness of `TreePol` -/

private lemma isClosed_treeRel :
    IsClosed {z : (Cantor × I) × (Cantor × I) | treeRel z.1 z.2} := by
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  rintro ⟨⟨c₁, t₁⟩, ⟨c₂, t₂⟩⟩ hnot
  simp only [mem_compl_iff, mem_ofPred_eq, treeRel] at hnot
  by_cases ht : t₁ = t₂
  · subst ht
    by_cases h0 : t₁ = 0
    · subst h0
      have hne : surjPol c₁ ≠ surjPol c₂ := fun h ↦ hnot ⟨rfl, by simp [h]⟩
      have hcne : c₁ ≠ c₂ := fun h ↦ hne (congrArg surjPol h)
      obtain ⟨N, hN⟩ : ∃ N : ℕ, c₁ N ≠ c₂ N := Function.ne_iff.1 hcne
      let U : Set ((Cantor × I) × (Cantor × I)) :=
        {z | z.1.1 N = c₁ N ∧ z.2.1 N = c₂ N ∧ (z.1.2 : ℝ) < (1 / 2 : ℝ) ^ N ∧
          (z.2.2 : ℝ) < (1 / 2 : ℝ) ^ N ∧ surjPol z.1.1 ≠ surjPol z.2.1}
      have hUo : IsOpen U := by
        have h1 : IsOpen {z : (Cantor × I) × (Cantor × I) | z.1.1 N = c₁ N} := by
          change IsOpen ((fun z : (Cantor × I) × (Cantor × I) ↦ z.1.1 N) ⁻¹' {c₁ N})
          exact (isOpen_discrete _).preimage
            ((continuous_apply N).comp (continuous_fst.comp continuous_fst))
        have h2 : IsOpen {z : (Cantor × I) × (Cantor × I) | z.2.1 N = c₂ N} := by
          change IsOpen ((fun z : (Cantor × I) × (Cantor × I) ↦ z.2.1 N) ⁻¹' {c₂ N})
          exact (isOpen_discrete _).preimage
            ((continuous_apply N).comp (continuous_fst.comp continuous_snd))
        have h3 : IsOpen {z : (Cantor × I) × (Cantor × I) | (z.1.2 : ℝ) < (1 / 2 : ℝ) ^ N} :=
          isOpen_lt (continuous_subtypeVal.comp (continuous_snd.comp continuous_fst))
            continuous_const
        have h4 : IsOpen {z : (Cantor × I) × (Cantor × I) | (z.2.2 : ℝ) < (1 / 2 : ℝ) ^ N} :=
          isOpen_lt (continuous_subtypeVal.comp (continuous_snd.comp continuous_snd))
            continuous_const
        have h5 : IsOpen {z : (Cantor × I) × (Cantor × I) | surjPol z.1.1 ≠ surjPol z.2.1} :=
          isOpen_ne_fun (continuous_surjPol.comp (continuous_fst.comp continuous_fst))
            (continuous_surjPol.comp (continuous_fst.comp continuous_snd))
        exact h1.inter (h2.inter (h3.inter (h4.inter h5)))
      have hmem : ((c₁, (0 : I)), (c₂, (0 : I))) ∈ U :=
        ⟨rfl, rfl, by positivity, by positivity, hne⟩
      refine Filter.mem_of_superset (hUo.mem_nhds hmem) ?_
      rintro ⟨⟨a, s⟩, ⟨b, u⟩⟩ ⟨haN, hbN, hsN, _, hfab⟩ hrel
      rcases hrel with ⟨hsu, hbody⟩
      by_cases hs0 : s = 0
      · simp only [hs0, ↓reduceIte] at hbody; exact hfab hbody
      · simp only [hs0, ↓reduceIte] at hbody; exact hN (haN.symm.trans ((hbody N hsN).trans hbN))
    · have hex : ∃ N : ℕ, (t₁ : ℝ) < (1 / 2 : ℝ) ^ N ∧ c₁ N ≠ c₂ N := by
        by_contra hall
        push Not at hall
        exact hnot ⟨rfl, by simp only [h0, ↓reduceIte]; exact hall⟩
      obtain ⟨N, htN, hN⟩ := hex
      have ht_pos : (0 : ℝ) < t₁ :=
        lt_of_le_of_ne t₁.property.1 (Ne.symm (Subtype.coe_ne_coe.2 h0))
      let U : Set ((Cantor × I) × (Cantor × I)) :=
        {z | z.1.1 N = c₁ N ∧ z.2.1 N = c₂ N ∧ (z.1.2 : ℝ) < (1 / 2 : ℝ) ^ N ∧
          (0 : ℝ) < z.1.2}
      have hUo : IsOpen U := by
        have h1 : IsOpen {z : (Cantor × I) × (Cantor × I) | z.1.1 N = c₁ N} := by
          change IsOpen ((fun z : (Cantor × I) × (Cantor × I) ↦ z.1.1 N) ⁻¹' {c₁ N})
          exact (isOpen_discrete _).preimage
            ((continuous_apply N).comp (continuous_fst.comp continuous_fst))
        have h2 : IsOpen {z : (Cantor × I) × (Cantor × I) | z.2.1 N = c₂ N} := by
          change IsOpen ((fun z : (Cantor × I) × (Cantor × I) ↦ z.2.1 N) ⁻¹' {c₂ N})
          exact (isOpen_discrete _).preimage
            ((continuous_apply N).comp (continuous_fst.comp continuous_snd))
        have h3 : IsOpen {z : (Cantor × I) × (Cantor × I) | (z.1.2 : ℝ) < (1 / 2 : ℝ) ^ N} :=
          isOpen_lt (continuous_subtypeVal.comp (continuous_snd.comp continuous_fst))
            continuous_const
        have h4 : IsOpen {z : (Cantor × I) × (Cantor × I) | (0 : ℝ) < z.1.2} :=
          isOpen_lt continuous_const
            (continuous_subtypeVal.comp (continuous_snd.comp continuous_fst))
        exact h1.inter (h2.inter (h3.inter h4))
      refine Filter.mem_of_superset (hUo.mem_nhds ⟨rfl, rfl, htN, ht_pos⟩) ?_
      rintro ⟨⟨a, s⟩, ⟨b, u⟩⟩ ⟨haN, hbN, hsN, hspos⟩ hrel
      rcases hrel with ⟨hsu, hbody⟩
      have hs0 : s ≠ 0 := fun h ↦ by rw [h] at hspos; exact lt_irrefl 0 hspos
      simp only [hs0, ↓reduceIte] at hbody
      exact hN (haN.symm.trans ((hbody N hsN).trans hbN))
  · let U : Set ((Cantor × I) × (Cantor × I)) := {z | z.1.2 ≠ z.2.2}
    have hUo : IsOpen U :=
      isOpen_ne_fun (continuous_snd.comp continuous_fst) (continuous_snd.comp continuous_snd)
    refine Filter.mem_of_superset (hUo.mem_nhds ht) ?_
    rintro ⟨⟨a, s⟩, ⟨b, u⟩⟩ hne hrel
    exact hne hrel.1

private lemma isClosedMap_qMap : IsClosedMap qMap := by
  intro K hKc
  rw [← isQuotientMap_qMap.isClosed_preimage]
  have heq : qMap ⁻¹' (qMap '' K) =
      Prod.snd '' ({z : (Cantor × I) × (Cantor × I) | treeRel z.1 z.2} ∩ (K ×ˢ univ)) := by
    ext x
    constructor
    · rintro ⟨y, hyK, hyx⟩
      exact ⟨(y, x), ⟨(qMap_eq_iff y x).1 hyx, ⟨hyK, trivial⟩⟩, rfl⟩
    · rintro ⟨⟨y, x'⟩, ⟨hyx, ⟨hyK, _⟩⟩, rfl⟩
      exact ⟨y, hyK, (qMap_eq_iff y x').2 hyx⟩
  rw [heq]
  have hcl : IsClosed ({z : (Cantor × I) × (Cantor × I) | treeRel z.1 z.2} ∩ (K ×ˢ univ)) :=
    isClosed_treeRel.inter (hKc.prod isClosed_univ)
  exact (hcl.isCompact.image continuous_snd).isClosed

private instance : CompactSpace TreePol := Quotient.compactSpace

private lemma isClosed_qMap_fiber (x : TreePol) : IsClosed (qMap ⁻¹' {x}) := by
  obtain ⟨p, rfl⟩ := surjective_qMap x
  have heq : qMap ⁻¹' {qMap p} =
      Prod.snd '' ({z : (Cantor × I) × (Cantor × I) | treeRel z.1 z.2} ∩ ({p} ×ˢ univ)) := by
    ext w
    constructor
    · intro h
      exact ⟨(p, w), ⟨(qMap_eq_iff p w).1 h.symm, ⟨rfl, trivial⟩⟩, rfl⟩
    · rintro ⟨⟨a, w'⟩, ⟨haw, ⟨rfl, _⟩⟩, rfl⟩
      exact ((qMap_eq_iff a w').2 haw).symm
  rw [heq]
  exact ((isClosed_treeRel.inter (isClosed_singleton.prod isClosed_univ)).isCompact.image
    continuous_snd).isClosed

private instance : T2Space TreePol := by
  refine ⟨fun x y hxy ↦ ?_⟩
  have hFx_cl : IsClosed (qMap ⁻¹' {x}) := isClosed_qMap_fiber x
  have hFy_cl : IsClosed (qMap ⁻¹' {y}) := isClosed_qMap_fiber y
  have hdisj : Disjoint (qMap ⁻¹' {x}) (qMap ⁻¹' {y}) :=
    (disjoint_singleton.2 hxy).preimage qMap
  obtain ⟨U, V, hUo, hVo, hFxU, hFyV, hUV⟩ := normal_separation hFx_cl hFy_cl hdisj
  let U' : Set TreePol := (qMap '' Uᶜ)ᶜ
  let V' : Set TreePol := (qMap '' Vᶜ)ᶜ
  have hU'o : IsOpen U' := (isClosedMap_qMap _ hUo.isClosed_compl).isOpen_compl
  have hV'o : IsOpen V' := (isClosedMap_qMap _ hVo.isClosed_compl).isOpen_compl
  have hxU' : x ∈ U' := by
    rintro ⟨p, hpUc, rfl⟩
    exact hpUc (hFxU rfl)
  have hyV' : y ∈ V' := by
    rintro ⟨p, hpVc, rfl⟩
    exact hpVc (hFyV rfl)
  refine ⟨U', V', hU'o, hV'o, hxU', hyV', Set.disjoint_left.2 fun z hzU' hzV' ↦ ?_⟩
  obtain ⟨p, rfl⟩ := surjective_qMap z
  have hpU : p ∈ U := by_contra fun hpUc ↦ hzU' ⟨p, hpUc, rfl⟩
  have hpV : p ∈ V := by_contra fun hpVc ↦ hzV' ⟨p, hpVc, rfl⟩
  exact Set.disjoint_left.1 hUV hpU hpV

private instance : SecondCountableTopology TreePol := by
  obtain ⟨B, hBc, -, hBbas⟩ := TopologicalSpace.exists_countable_basis (Cantor × I)
  have _ : Countable B := hBc.to_subtype
  let W : Finset B → Set TreePol := fun s ↦ (qMap '' (⋃ u ∈ s, u.val)ᶜ)ᶜ
  refine ⟨⟨range W, countable_range W,
    (isTopologicalBasis_of_isOpen_of_nhds ?_ ?_).eq_generateFrom⟩⟩
  · rintro _ ⟨s, rfl⟩
    have hUo : IsOpen (⋃ u ∈ s, u.val) :=
      isOpen_biUnion fun u _ ↦ hBbas.isOpen u.property
    exact (isClosedMap_qMap _ hUo.isClosed_compl).isOpen_compl
  · intro y O hyO hOo
    have hFcmp : IsCompact (qMap ⁻¹' {y}) := (isClosed_singleton.preimage continuous_qMap).isCompact
    have hpre_o : IsOpen (qMap ⁻¹' O) := hOo.preimage continuous_qMap
    let S : Set B := {u : B | u.val ⊆ qMap ⁻¹' O}
    have hcov : qMap ⁻¹' {y} ⊆ ⋃ u ∈ S, u.val := by
      intro p hp
      have hpO : p ∈ qMap ⁻¹' O := by
        have hpy : qMap p = y := hp
        simp [hpy, hyO]
      obtain ⟨U, hUB, hpU, hUO⟩ := hBbas.exists_subset_of_mem_open hpO hpre_o
      exact mem_iUnion₂.2 ⟨⟨U, hUB⟩, hUO, hpU⟩
    obtain ⟨t, htS, htfin, ht⟩ := hFcmp.elim_finite_subcover_image
      (fun u _ ↦ hBbas.isOpen u.property) hcov
    let s : Finset B := htfin.toFinset
    refine ⟨W s, mem_range_self s, ?_, ?_⟩
    · rintro ⟨p, hpnot, rfl⟩
      apply hpnot
      obtain ⟨u, hut, hpu⟩ := mem_iUnion₂.1 (ht rfl)
      exact mem_iUnion₂.2 ⟨u, htfin.mem_toFinset.2 hut, hpu⟩
    · intro z hzW
      obtain ⟨p, rfl⟩ := surjective_qMap z
      have hpU : p ∈ ⋃ u ∈ s, u.val := by_contra fun hnot ↦ hzW ⟨p, hnot, rfl⟩
      obtain ⟨u, hus, hpu⟩ := mem_iUnion₂.1 hpU
      exact htS (htfin.mem_toFinset.1 hus) hpu

private theorem treePol_metrizable : MetrizableSpace TreePol :=
  metrizableSpace_of_t3_secondCountable TreePol

private theorem treePol_completelyMetrizable : IsCompletelyMetrizableSpace TreePol := by
  have _ : MetrizableSpace TreePol := treePol_metrizable
  exact isCompletelyMetrizableSpace_of_metrizableSpace_of_weaklyLocallyCompactSpace

private theorem treePol_separable : SeparableSpace TreePol := inferInstance

/-! ### Part 3: Local connectedness of `TreePol` -/

/-- Cylinder in `Cantor` determined by a prefix of length `N`. -/
private def cyl (N : ℕ) (p : Fin N → Bool) : Set Cantor :=
  {a : Cantor | ∀ i : Fin N, a i.val = p i}

private lemma isOpen_cyl (N : ℕ) (p : Fin N → Bool) : IsOpen (cyl N p) := by
  have heq : cyl N p = ⋂ i : Fin N, (fun a : Cantor ↦ a i.val) ⁻¹' {p i} := by
    ext a; simp [cyl]
  rw [heq]
  exact isOpen_iInter_of_finite fun i ↦
    (isOpen_discrete _).preimage (continuous_apply i.val)

private lemma isClosed_cyl (N : ℕ) (p : Fin N → Bool) : IsClosed (cyl N p) := by
  have heq : cyl N p = ⋂ i : Fin N, (fun a : Cantor ↦ a i.val) ⁻¹' {p i} := by
    ext a; simp [cyl]
  rw [heq]
  exact isClosed_iInter fun i ↦
    (isClosed_discrete _).preimage (continuous_apply i.val)

private lemma mem_cyl_prefix (N : ℕ) (a : Cantor) : a ∈ cyl N (fun i : Fin N ↦ a i.val) :=
  fun _ ↦ rfl

private lemma locallyConnected_at_pos {c : Cantor} {t : I} (ht0 : t ≠ 0)
    {U : Set TreePol} (hUo : IsOpen U) (hyU : qMap (c, t) ∈ U) :
    ∃ V : Set TreePol, V ∈ 𝓝 (qMap (c, t)) ∧ V ⊆ U ∧ IsPreconnected V := by
  classical
  have ht_pos : (0 : ℝ) < t := lt_of_le_of_ne t.property.1 (Ne.symm (Subtype.coe_ne_coe.2 ht0))
  have hexN : ∃ n : ℕ, (1 / 2 : ℝ) ^ n ≤ t := by
    obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one ht_pos (by norm_num : (1 / 2 : ℝ) < 1)
    exact ⟨n, hn.le⟩
  let N₀ : ℕ := Nat.find hexN
  have hN₀_le : (1 / 2 : ℝ) ^ N₀ ≤ t := Nat.find_spec hexN
  have hlt_iff : ∀ n : ℕ, (t : ℝ) < (1 / 2 : ℝ) ^ n ↔ n < N₀ := fun n ↦ by
    constructor
    · intro hlt
      by_contra hge
      push Not at hge
      have hpow : (1 / 2 : ℝ) ^ n ≤ (1 / 2 : ℝ) ^ N₀ :=
        pow_le_pow_of_le_one (by positivity) (by norm_num) hge
      linarith
    · intro hlt
      exact lt_of_not_ge (Nat.find_min hexN hlt)
  let S : Set Cantor := cyl N₀ (fun i : Fin N₀ ↦ c i.val)
  have hSo : IsOpen S := isOpen_cyl N₀ _
  have hSc : IsCompact S := (isClosed_cyl N₀ _).isCompact
  have hSt_sub : S ×ˢ ({t} : Set I) ⊆ qMap ⁻¹' U := by
    rintro ⟨a, s⟩ ⟨haS, hs⟩
    dsimp only at hs
    rw [mem_singleton_iff] at hs
    subst s
    have hrel : treeRel (a, t) (c, t) := by
      refine ⟨rfl, ?_⟩
      simp only [ht0, ↓reduceIte]
      intro n hn
      exact haS ⟨n, (hlt_iff n).1 hn⟩
    have hqeq : qMap (a, t) = qMap (c, t) := (qMap_eq_iff _ _).2 hrel
    change qMap (a, t) ∈ U
    rw [hqeq]
    exact hyU
  have hpre_o : IsOpen (qMap ⁻¹' U) := hUo.preimage continuous_qMap
  have hex_tube : ∃ J : Set I, IsOpen J ∧ t ∈ J ∧ S ×ˢ J ⊆ qMap ⁻¹' U := by
    have hsub : S ×ˢ ({t} : Set I) ⊆ qMap ⁻¹' U := hSt_sub
    obtain ⟨A, B, hAo, hBo, hSA, htB, hABU⟩ :=
      generalized_tube_lemma hSc isCompact_singleton hpre_o hsub
    exact ⟨B, hBo, htB rfl, (Set.prod_mono hSA Subset.rfl).trans hABU⟩
  obtain ⟨J, hJo, htJ, hSJU⟩ := hex_tube
  obtain ⟨ε₁, hε₁, hballJ⟩ := Metric.isOpen_iff.1 hJo t htJ
  let gap : ℝ := if h : 0 < N₀ then (1 / 2 : ℝ) ^ (N₀ - 1) - (t : ℝ) else 1
  have hgap_pos : 0 < gap := by
    dsimp only [gap]
    split_ifs with h
    · have hlt : (t : ℝ) < (1 / 2 : ℝ) ^ (N₀ - 1) := (hlt_iff (N₀ - 1)).2 (by omega)
      linarith
    · norm_num
  set δ := min (min ε₁ (t : ℝ)) gap
  have hδ : 0 < δ := lt_min (lt_min hε₁ ht_pos) hgap_pos
  let K : Set I := {s : I | |(s : ℝ) - (t : ℝ)| < δ}
  have hKo : IsOpen K :=
    isOpen_lt ((continuous_subtypeVal.sub continuous_const).abs) continuous_const
  have htK : t ∈ K := by simp [K, hδ]
  have hKJ : K ⊆ J := fun s hs ↦ hballJ (by
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
    exact lt_of_lt_of_le hs ((min_le_left _ _).trans (min_le_left _ _)))
  have hKpos : ∀ s ∈ K, (0 : ℝ) < s := fun s hs ↦ by
    have h1 : |(s : ℝ) - (t : ℝ)| < t :=
      lt_of_lt_of_le hs ((min_le_left _ _).trans (min_le_right _ _))
    linarith [(abs_lt.1 h1).1]
  have hKlt : ∀ s ∈ K, ∀ n : ℕ, n < N₀ → (s : ℝ) < (1 / 2 : ℝ) ^ n := fun s hs n hn ↦ by
    have hNpos : 0 < N₀ := by omega
    have h1 : |(s : ℝ) - (t : ℝ)| < (1 / 2 : ℝ) ^ (N₀ - 1) - (t : ℝ) := by
      have hle : δ ≤ gap := min_le_right _ _
      simp only [gap, hNpos, ↓reduceDIte] at hle
      exact lt_of_lt_of_le hs hle
    have hs_lt : (s : ℝ) < (1 / 2 : ℝ) ^ (N₀ - 1) := by linarith [(abs_lt.1 h1).2]
    have hpow : (1 / 2 : ℝ) ^ (N₀ - 1) ≤ (1 / 2 : ℝ) ^ n :=
      pow_le_pow_of_le_one (by positivity) (by norm_num) (by omega)
    exact lt_of_lt_of_le hs_lt hpow
  let V : Set TreePol := qMap '' (S ×ˢ K)
  have hVpre : qMap ⁻¹' V = S ×ˢ K := by
    ext ⟨a, s⟩
    simp only [mem_preimage, mem_image, Prod.exists, mem_prod, V]
    constructor
    · rintro ⟨b, u, ⟨hbS, huK⟩, hq⟩
      have hrel := (qMap_eq_iff (b, u) (a, s)).1 hq
      rcases hrel with ⟨hsu, hbody⟩
      subst hsu
      have hu0 : u ≠ 0 := fun h ↦ by
        have := hKpos u huK; rw [h] at this; exact lt_irrefl 0 this
      simp only [hu0, ↓reduceIte] at hbody
      refine ⟨fun i ↦ ?_, huK⟩
      exact (hbody i.val (hKlt u huK i.val i.isLt)).symm.trans (hbS i)
    · intro h
      exact ⟨a, s, h, rfl⟩
  have hVo : IsOpen V := isQuotientMap_qMap.isOpen_preimage.1 (hVpre ▸ hSo.prod hKo)
  have hyV : qMap (c, t) ∈ V := ⟨(c, t), ⟨mem_cyl_prefix N₀ c, htK⟩, rfl⟩
  have hVU : V ⊆ U := by
    rintro _ ⟨⟨a, s⟩, ⟨haS, hsK⟩, rfl⟩
    exact hSJU ⟨haS, hKJ hsK⟩
  have hVconn : IsPreconnected V := by
    have hKconv : Convex ℝ ((Subtype.val : I → ℝ) '' K) := by
      intro x hx y hy u v hu hv huv
      obtain ⟨sx, hsx, rfl⟩ := hx
      obtain ⟨sy, hsy, rfl⟩ := hy
      have hval_in : u * (sx : ℝ) + v * (sy : ℝ) ∈ I :=
        (convex_Icc (0 : ℝ) 1) sx.property sy.property hu hv huv
      refine ⟨⟨_, hval_in⟩, ?_, rfl⟩
      change |u * (sx : ℝ) + v * (sy : ℝ) - (t : ℝ)| < δ
      have heq : u * (sx : ℝ) + v * (sy : ℝ) - (t : ℝ) =
          u * ((sx : ℝ) - (t : ℝ)) + v * ((sy : ℝ) - (t : ℝ)) := by
        calc u * (sx : ℝ) + v * (sy : ℝ) - (t : ℝ)
            = u * (sx : ℝ) + v * (sy : ℝ) - (u + v) * (t : ℝ) := by rw [huv, one_mul]
          _ = u * ((sx : ℝ) - (t : ℝ)) + v * ((sy : ℝ) - (t : ℝ)) := by ring
      rw [heq]
      have h1 : |u * ((sx : ℝ) - (t : ℝ)) + v * ((sy : ℝ) - (t : ℝ))| ≤
          u * |(sx : ℝ) - (t : ℝ)| + v * |(sy : ℝ) - (t : ℝ)| := by
        calc |u * ((sx : ℝ) - (t : ℝ)) + v * ((sy : ℝ) - (t : ℝ))|
            ≤ |u * ((sx : ℝ) - (t : ℝ))| + |v * ((sy : ℝ) - (t : ℝ))| := abs_add_le _ _
          _ = u * |(sx : ℝ) - (t : ℝ)| + v * |(sy : ℝ) - (t : ℝ)| := by
              rw [abs_mul, abs_mul, abs_of_nonneg hu, abs_of_nonneg hv]
      rcases eq_or_lt_of_le hu with rfl | hupos
      · have hv1 : v = 1 := by linarith
        subst hv1
        have hsy' : |(sy : ℝ) - (t : ℝ)| < δ := hsy
        simpa only [zero_mul, one_mul, zero_add] using hsy'
      · have hlt1 : u * |(sx : ℝ) - (t : ℝ)| < u * δ := mul_lt_mul_of_pos_left hsx hupos
        have hle2 : v * |(sy : ℝ) - (t : ℝ)| ≤ v * δ := mul_le_mul_of_nonneg_left hsy.le hv
        nlinarith
    have hKconn : IsPreconnected K :=
      Topology.IsInducing.subtypeVal.isPreconnected_image.1 hKconv.isPreconnected
    have hVeq : V = ⋃₀ ((fun a : Cantor ↦ qMap '' (({a} : Set Cantor) ×ˢ K)) '' S) := by
      ext z
      simp only [V, mem_image, mem_prod, Prod.exists, mem_sUnion, exists_exists_and_eq_and,
        mem_singleton_iff]
      constructor
      · rintro ⟨a, s, ⟨haS, hsK⟩, rfl⟩
        exact ⟨a, haS, a, s, ⟨rfl, hsK⟩, rfl⟩
      · rintro ⟨a, haS, a', s, ⟨rfl, hsK⟩, rfl⟩
        exact ⟨a', s, ⟨haS, hsK⟩, rfl⟩
    rw [hVeq]
    refine isPreconnected_sUnion (qMap (c, t)) _ ?_ ?_
    · rintro _ ⟨a, haS, rfl⟩
      have hrel : treeRel (a, t) (c, t) := by
        refine ⟨rfl, ?_⟩
        simp only [ht0, ↓reduceIte]
        intro n hn
        exact haS ⟨n, (hlt_iff n).1 hn⟩
      exact ⟨(a, t), ⟨rfl, htK⟩, (qMap_eq_iff _ _).2 hrel⟩
    · rintro _ ⟨a, _, rfl⟩
      exact (isPreconnected_singleton.prod hKconn).image qMap continuous_qMap.continuousOn
  exact ⟨V, hVo.mem_nhds hyV, hVU, hVconn⟩

private lemma locallyConnected_at_zero {c : Cantor}
    {U : Set TreePol} (hUo : IsOpen U) (hyU : qMap (c, 0) ∈ U) :
    ∃ V : Set TreePol, V ∈ 𝓝 (qMap (c, 0)) ∧ V ⊆ U ∧ IsPreconnected V := by
  classical
  let F : Set Cantor := {a : Cantor | surjPol a = surjPol c}
  have hFc : IsCompact F :=
    (isClosed_eq continuous_surjPol continuous_const).isCompact
  have hpre_o : IsOpen (qMap ⁻¹' U) := hUo.preimage continuous_qMap
  have hF_sub : ∀ a ∈ F, ∃ n : ℕ,
      cyl n (fun i : Fin n ↦ a i.val) ×ˢ Icc (0 : I) ⟨(1 / 2 : ℝ) ^ n, by positivity,
        pow_le_one₀ (by positivity) (by norm_num)⟩ ⊆ qMap ⁻¹' U := by
    intro a ha
    have haF : surjPol a = surjPol c := ha
    have haU : (a, (0 : I)) ∈ qMap ⁻¹' U := by
      change qMap (a, 0) ∈ U
      have hqeq : qMap (a, 0) = qMap (c, 0) :=
        (qMap_eq_iff _ _).2 ⟨rfl, by simp only [↓reduceIte, haF]⟩
      rwa [hqeq]
    obtain ⟨A, B, hAo, hBo, haA, h0B, hABU⟩ := isOpen_prod_iff.1 hpre_o a 0 haU
    have hA_nhds : A ∈ 𝓝 a := hAo.mem_nhds haA
    rw [nhds_pi] at hA_nhds
    obtain ⟨s, hsfin, tS, htS, hsubA⟩ := Filter.mem_pi.1 hA_nhds
    obtain ⟨ε, hε, hballB⟩ := Metric.isOpen_iff.1 hBo 0 h0B
    obtain ⟨n₁, hn₁⟩ := exists_pow_lt_of_lt_one hε (by norm_num : (1 / 2 : ℝ) < 1)
    let Nmax : ℕ := hsfin.toFinset.sup id + 1
    let n := max n₁ Nmax
    refine ⟨n, fun ⟨b, r⟩ ⟨hb, hr⟩ ↦ hABU ⟨hsubA ?_, hballB ?_⟩⟩
    · intro k hk
      have hkfin : k ∈ hsfin.toFinset := hsfin.mem_toFinset.2 hk
      have hkn : k < n := lt_of_lt_of_le (Nat.lt_succ_of_le (Finset.le_sup (f := id) hkfin))
        (le_max_right _ _)
      have hbk : b k = a k := hb ⟨k, hkn⟩
      dsimp only
      rw [hbk]
      exact mem_of_mem_nhds (htS k)
    · rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
      have h0 : ((0 : I) : ℝ) = 0 := rfl
      rw [h0, sub_zero, abs_of_nonneg r.property.1]
      have hrle : (r : ℝ) ≤ (1 / 2 : ℝ) ^ n := hr.2
      have hpow : (1 / 2 : ℝ) ^ n ≤ (1 / 2 : ℝ) ^ n₁ :=
        pow_le_pow_of_le_one (by positivity) (by norm_num) (le_max_left _ _)
      linarith
  let nOf : Cantor → ℕ := fun a ↦ if ha : a ∈ F then (hF_sub a ha).choose else 0
  have hnOf : ∀ a ∈ F, cyl (nOf a) (fun i : Fin (nOf a) ↦ a i.val) ×ˢ
      Icc (0 : I) ⟨(1 / 2 : ℝ) ^ (nOf a), by positivity,
        pow_le_one₀ (by positivity) (by norm_num)⟩ ⊆ qMap ⁻¹' U := by
    intro a ha
    rintro ⟨d, r⟩ ⟨hd, hr⟩
    refine (hF_sub a ha).choose_spec ⟨fun i ↦ ?_, hr.1, ?_⟩
    · exact hd ⟨i.val, by simpa only [nOf, ha, ↓reduceDIte] using i.isLt⟩
    · have hr2 : (r : ℝ) ≤ (1 / 2 : ℝ) ^ (nOf a) := hr.2
      change (r : ℝ) ≤ (1 / 2 : ℝ) ^ (hF_sub a ha).choose
      simpa only [nOf, ha, ↓reduceDIte] using hr2
  have hFcov : F ⊆ ⋃ a ∈ F, cyl (nOf a) (fun i ↦ a i.val) := fun a ha ↦
    mem_iUnion₂.2 ⟨a, ha, mem_cyl_prefix _ a⟩
  obtain ⟨T0, hT0F, hT0fin, hT0cov⟩ := hFc.elim_finite_subcover_image
    (fun a _ ↦ isOpen_cyl (nOf a) _) hFcov
  let T : Finset Cantor := hT0fin.toFinset
  have hTF : ∀ a ∈ T, a ∈ F := fun a ha ↦ hT0F (hT0fin.mem_toFinset.1 ha)
  have hTcov : F ⊆ ⋃ a ∈ T, cyl (nOf a) (fun i ↦ a i.val) := fun a ha ↦ by
    obtain ⟨b, hbT0, hab⟩ := mem_iUnion₂.1 (hT0cov ha)
    exact mem_iUnion₂.2 ⟨b, hT0fin.mem_toFinset.2 hbT0, hab⟩
  let N : ℕ := T.sup nOf
  have hN_ge : ∀ a ∈ T, nOf a ≤ N := fun a ha ↦ Finset.le_sup (f := nOf) ha
  let tN : I := ⟨(1 / 2 : ℝ) ^ N, by positivity, pow_le_one₀ (by positivity) (by norm_num)⟩
  let P : Finset (Fin N → Bool) := Finset.univ.filter fun p ↦ ∃ a ∈ F, a ∈ cyl N p
  have hP_sub : ∀ p ∈ P, cyl N p ×ˢ Icc (0 : I) tN ⊆ qMap ⁻¹' U := by
    intro p hp
    obtain ⟨a, haF, haCyl⟩ := (Finset.mem_filter.1 hp).2
    obtain ⟨b, hbT, hab⟩ := mem_iUnion₂.1 (hTcov haF)
    have hnb : nOf b ≤ N := hN_ge b hbT
    rintro ⟨d, r⟩ ⟨hd, hr⟩
    refine hnOf b (hTF b hbT) ⟨fun i ↦ ?_, hr.1, ?_⟩
    · have hiN : i.val < N := lt_of_lt_of_le i.isLt hnb
      exact (hd ⟨i.val, hiN⟩).trans ((haCyl ⟨i.val, hiN⟩).symm.trans (hab i))
    · have hrle : (r : ℝ) ≤ (1 / 2 : ℝ) ^ N := hr.2
      exact hrle.trans (pow_le_pow_of_le_one (by positivity) (by norm_num) hnb)
  let C_P : Set Cantor := ⋃ p ∈ P, cyl N p
  have hCP_open : IsOpen C_P := isOpen_biUnion fun p _ ↦ isOpen_cyl N p
  have hCP_closed : IsClosed C_P := P.finite_toSet.isClosed_biUnion fun p _ ↦ isClosed_cyl N p
  have hF_sub_CP : F ⊆ C_P := fun a haF ↦ by
    let p : Fin N → Bool := fun i ↦ a i.val
    have hpP : p ∈ P := Finset.mem_filter.2 ⟨Finset.mem_univ p, a, haF, mem_cyl_prefix N a⟩
    exact mem_iUnion₂.2 ⟨p, hpP, mem_cyl_prefix N a⟩
  let V : Set TreePol := qMap '' (C_P ×ˢ Icc (0 : I) tN)
  have hVU : V ⊆ U := by
    rintro _ ⟨⟨a, r⟩, ⟨ha, hr⟩, rfl⟩
    obtain ⟨p, hpP, hap⟩ := mem_iUnion₂.1 ha
    exact hP_sub p hpP ⟨hap, hr⟩
  have hVconn : IsPreconnected V := by
    have hVeq : V = ⋃₀ ((fun p : Fin N → Bool ↦ qMap '' (cyl N p ×ˢ Icc (0 : I) tN)) ''
        (P : Set (Fin N → Bool))) := by
      ext z
      simp only [V, C_P, mem_image, mem_prod, Prod.exists, mem_sUnion, exists_exists_and_eq_and,
        mem_iUnion, Finset.mem_coe]
      constructor
      · rintro ⟨a, r, ⟨⟨p, hpP, hap⟩, hr⟩, rfl⟩
        exact ⟨p, hpP, a, r, ⟨hap, hr⟩, rfl⟩
      · rintro ⟨p, hpP, a, r, ⟨hap, hr⟩, rfl⟩
        exact ⟨a, r, ⟨⟨p, hpP, hap⟩, hr⟩, rfl⟩
    rw [hVeq]
    refine isPreconnected_sUnion (qMap (c, 0)) _ ?_ ?_
    · rintro _ ⟨p, hpP, rfl⟩
      obtain ⟨a, haF, hap⟩ := (Finset.mem_filter.1 hpP).2
      have hfa : surjPol a = surjPol c := haF
      have hqeq : qMap (a, 0) = qMap (c, 0) :=
        (qMap_eq_iff _ _).2 ⟨rfl, by simp only [↓reduceIte, hfa]⟩
      exact ⟨(a, 0), ⟨hap, left_mem_Icc.2 bot_le⟩, hqeq⟩
    · rintro _ ⟨p, _, rfl⟩
      have hpiece : qMap '' (cyl N p ×ˢ Icc (0 : I) tN) =
          ⋃₀ ((fun a : Cantor ↦ qMap '' (({a} : Set Cantor) ×ˢ Icc (0 : I) tN)) '' cyl N p) := by
        ext z
        simp only [mem_image, mem_prod, Prod.exists, mem_sUnion, exists_exists_and_eq_and,
          mem_singleton_iff]
        constructor
        · rintro ⟨a, r, ⟨hap, hr⟩, rfl⟩
          exact ⟨a, hap, a, r, ⟨rfl, hr⟩, rfl⟩
        · rintro ⟨a, hap, a', r, ⟨rfl, hr⟩, rfl⟩
          exact ⟨a', r, ⟨hap, hr⟩, rfl⟩
      dsimp only
      rw [hpiece]
      let a₀ : Cantor := fun k ↦ if h : k < N then p ⟨k, h⟩ else false
      refine isPreconnected_sUnion (qMap (a₀, tN)) _ ?_ ?_
      · rintro _ ⟨a, hap, rfl⟩
        have htN0 : tN ≠ 0 := by
          intro h
          have : (tN : ℝ) = 0 := congrArg Subtype.val h
          exact ne_of_gt (by positivity : (0 : ℝ) < (1 / 2 : ℝ) ^ N) this
        have hrel : treeRel (a, tN) (a₀, tN) := by
          refine ⟨rfl, ?_⟩
          simp only [htN0, ↓reduceIte]
          intro n hn
          have hnN : n < N := by
            by_contra hge
            push Not at hge
            have hpow : (1 / 2 : ℝ) ^ n ≤ (1 / 2 : ℝ) ^ N :=
              pow_le_pow_of_le_one (by positivity) (by norm_num) hge
            exact not_lt_of_ge hpow hn
          simp only [a₀, hnN, ↓reduceDIte]
          exact hap ⟨n, hnN⟩
        exact ⟨(a, tN), ⟨rfl, right_mem_Icc.2 bot_le⟩, (qMap_eq_iff _ _).2 hrel⟩
      · rintro _ ⟨a, _, rfl⟩
        exact (isPreconnected_singleton.prod isPreconnected_Icc).image qMap
          continuous_qMap.continuousOn
  let O_K : Set PolCompactum := (surjPol '' C_Pᶜ)ᶜ
  have hOK_open : IsOpen O_K :=
    (hCP_open.isClosed_compl.isCompact.image continuous_surjPol).isClosed.isOpen_compl
  have hfc_OK : surjPol c ∈ O_K := by
    rintro ⟨a, haCPc, hfa⟩
    exact haCPc (hF_sub_CP hfa)
  have hOK_sub_CP : surjPol ⁻¹' O_K ⊆ C_P := fun a ha ↦ by
    by_contra haCPc
    exact ha ⟨a, haCPc, rfl⟩
  let Wpre : Set (Cantor × I) :=
    ((surjPol ⁻¹' O_K) ×ˢ Iio tN) ∪ (C_P ×ˢ Ioo (0 : I) tN)
  have hWpre_open : IsOpen Wpre :=
    ((hOK_open.preimage continuous_surjPol).prod isOpen_Iio).union (hCP_open.prod isOpen_Ioo)
  let W : Set TreePol := qMap '' Wpre
  have hWpre_eq : qMap ⁻¹' W = Wpre := by
    ext ⟨a, r⟩
    constructor
    · rintro ⟨⟨b, s⟩, hbs, hq⟩
      have hrel := (qMap_eq_iff (b, s) (a, r)).1 hq
      rcases hrel with ⟨hsu, hbody⟩
      subst hsu
      by_cases hs0 : s = 0
      · subst hs0
        simp only [↓reduceIte] at hbody
        rcases hbs with ⟨hbOK, hsIio⟩ | ⟨_, hsIoo⟩
        · exact Or.inl ⟨by change surjPol a ∈ O_K; rw [← hbody]; exact hbOK, hsIio⟩
        · exact (lt_irrefl (0 : I) hsIoo.1).elim
      · simp only [hs0, ↓reduceIte] at hbody
        have hs_lt : s < tN := hbs.elim (fun h ↦ h.2) (fun h ↦ h.2.2)
        have hbCP : b ∈ C_P := hbs.elim (fun h ↦ hOK_sub_CP h.1) (fun h ↦ h.1)
        obtain ⟨p, hpP, hbp⟩ := mem_iUnion₂.1 hbCP
        have haCP : a ∈ C_P := by
          refine mem_iUnion₂.2 ⟨p, hpP, fun i ↦ ?_⟩
          have hpow : (1 / 2 : ℝ) ^ N ≤ (1 / 2 : ℝ) ^ i.val :=
            pow_le_pow_of_le_one (by positivity) (by norm_num) i.isLt.le
          have hs_i : (s : ℝ) < (1 / 2 : ℝ) ^ i.val := lt_of_lt_of_le hs_lt hpow
          exact (hbody i.val hs_i).symm.trans (hbp i)
        have hs_pos : (0 : I) < s := lt_of_le_of_ne bot_le (Ne.symm hs0)
        exact Or.inr ⟨haCP, hs_pos, hs_lt⟩
    · intro h
      exact ⟨(a, r), h, rfl⟩
  have hWo : IsOpen W := isQuotientMap_qMap.isOpen_preimage.1 (hWpre_eq ▸ hWpre_open)
  have hyW : qMap (c, 0) ∈ W := by
    refine ⟨(c, 0), Or.inl ⟨hfc_OK, ?_⟩, rfl⟩
    change (0 : ℝ) < (1 / 2 : ℝ) ^ N
    positivity
  have hWV : W ⊆ V := by
    rintro _ ⟨⟨a, r⟩, h, rfl⟩
    rcases h with ⟨haOK, hr⟩ | ⟨haCP, hr⟩
    · exact ⟨(a, r), ⟨hOK_sub_CP haOK, bot_le, hr.le⟩, rfl⟩
    · exact ⟨(a, r), ⟨haCP, bot_le, hr.2.le⟩, rfl⟩
  exact ⟨V, Filter.mem_of_superset (hWo.mem_nhds hyW) hWV, hVU, hVconn⟩

private theorem treePol_locallyConnected : LocallyConnectedSpace TreePol := by
  rw [locallyConnectedSpace_iff_connected_subsets]
  intro y U hU
  obtain ⟨O, hOU, hOo, hyO⟩ := mem_nhds_iff.1 hU
  obtain ⟨⟨c, t⟩, rfl⟩ := surjective_qMap y
  by_cases ht0 : t = 0
  · subst ht0
    obtain ⟨V, hVnhds, hVO, hVconn⟩ := locallyConnected_at_zero hOo hyO
    exact ⟨V, hVnhds, hVconn, hVO.trans hOU⟩
  · obtain ⟨V, hVnhds, hVO, hVconn⟩ := locallyConnected_at_pos ht0 hOo hyO
    exact ⟨V, hVnhds, hVconn, hVO.trans hOU⟩

/-! ### Part 4: Closed embedding of `PolCompactum` and non-countable-dimensionality -/

/-- Canonical embedding of `PolCompactum` as the `t = 0` boundary of `TreePol`. -/
private def embPol (x : PolCompactum) : TreePol :=
  qMap ((surjective_surjPol x).choose, 0)

private lemma embPol_comp_surjPol (c : Cantor) : embPol (surjPol c) = qMap (c, 0) := by
  apply (qMap_eq_iff _ _).2
  refine ⟨rfl, ?_⟩
  simp only [↓reduceIte]
  exact (surjective_surjPol (surjPol c)).choose_spec

private lemma continuous_embPol : Continuous embPol := by
  have hq_surj : IsQuotientMap surjPol :=
    continuous_surjPol.isClosedMap.isQuotientMap continuous_surjPol surjective_surjPol
  rw [hq_surj.continuous_iff]
  have heq : embPol ∘ surjPol = fun c : Cantor ↦ qMap (c, 0) := funext embPol_comp_surjPol
  rw [heq]
  exact continuous_qMap.comp (continuous_id.prodMk continuous_const)

private lemma injective_embPol : Function.Injective embPol := by
  intro x y hxy
  have hrel := (qMap_eq_iff _ _).1 hxy
  have hbody := hrel.2
  simp only [↓reduceIte] at hbody
  rw [← (surjective_surjPol x).choose_spec, ← (surjective_surjPol y).choose_spec]
  exact hbody

private lemma isClosedEmbedding_embPol : IsClosedEmbedding embPol := by
  have _ : CompactSpace PolCompactum := polCompactum_compact
  exact continuous_embPol.isClosedEmbedding injective_embPol

private theorem treePol_not_countableDimensional : ¬CountableDimensionalSpace TreePol := fun _ ↦
  polCompactum_not_countableDimensional
    (countableDimensionalSpace_of_isEmbedding isClosedEmbedding_embPol.isEmbedding)

/-! ### Part 5: Weak infinite-dimensionality of `TreePol` -/

/-- Extending a partition on a closed subspace `K` of a completely normal space to the ambient
space while keeping its intersection with `K` inside the original partition. -/
private lemma exists_partitionBetween_extend_closed {X : Type*} [TopologicalSpace X]
    [CompletelyNormalSpace X] {K A B : Set X} (hKc : IsClosed K)
    (hAc : IsClosed A) (hBc : IsClosed B) (hAB : Disjoint A B)
    {P : Set K} (hP : IsPartitionBetween P (Subtype.val ⁻¹' A) (Subtype.val ⁻¹' B)) :
    ∃ L : Set X, IsPartitionBetween L A B ∧ L ∩ K ⊆ Subtype.val '' P := by
  obtain ⟨_, U', V', hU'o, hV'o, hU'V', hAU', hBV', hUV'⟩ := hP
  let U₁ : Set X := Subtype.val '' U'
  let V₁ : Set X := Subtype.val '' V'
  have hU₁V₁ : Disjoint U₁ V₁ := Set.disjoint_image_of_injective Subtype.val_injective hU'V'
  have hclU₁_V₁ : Disjoint (closure U₁) V₁ := by
    refine Set.disjoint_left.2 fun x hxcl hxV₁ ↦ ?_
    obtain ⟨z, hzV', rfl⟩ := hxV₁
    obtain ⟨W, hWo, hWpre⟩ := isOpen_induced_iff.1 hV'o
    have hzW : z.val ∈ W := by
      have : z ∈ Subtype.val ⁻¹' W := hWpre.symm ▸ hzV'
      exact this
    obtain ⟨y, hyW, hyU₁⟩ := mem_closure_iff.1 hxcl W hWo hzW
    obtain ⟨w, hwU', rfl⟩ := hyU₁
    have hwV' : w ∈ V' := hWpre ▸ hyW
    exact Set.disjoint_left.1 hU'V' hwU' hwV'
  have hclV₁_U₁ : Disjoint (closure V₁) U₁ := by
    refine Set.disjoint_left.2 fun x hxcl hxU₁ ↦ ?_
    obtain ⟨z, hzU', rfl⟩ := hxU₁
    obtain ⟨W, hWo, hWpre⟩ := isOpen_induced_iff.1 hU'o
    have hzW : z.val ∈ W := by
      have : z ∈ Subtype.val ⁻¹' W := hWpre.symm ▸ hzU'
      exact this
    obtain ⟨y, hyW, hyV₁⟩ := mem_closure_iff.1 hxcl W hWo hzW
    obtain ⟨w, hwV', rfl⟩ := hyV₁
    have hwU' : w ∈ U' := hWpre ▸ hyW
    exact Set.disjoint_left.1 hU'V' hwU' hwV'
  have hA_V₁ : Disjoint A V₁ := by
    refine Set.disjoint_left.2 fun x hxA hxV₁ ↦ ?_
    obtain ⟨z, hzV', rfl⟩ := hxV₁
    exact Set.disjoint_left.1 hU'V' (hAU' hxA) hzV'
  have hB_U₁ : Disjoint B U₁ := by
    refine Set.disjoint_left.2 fun x hxB hxU₁ ↦ ?_
    obtain ⟨z, hzU', rfl⟩ := hxU₁
    exact Set.disjoint_left.1 hU'V' hzU' (hBV' hxB)
  have hclU₁_B : Disjoint (closure U₁) B := by
    refine Set.disjoint_left.2 fun x hxcl hxB ↦ ?_
    have hxK : x ∈ K := closure_minimal (by rintro _ ⟨z, _, rfl⟩; exact z.property) hKc hxcl
    have hxV₁ : x ∈ V₁ := ⟨⟨x, hxK⟩, hBV' hxB, rfl⟩
    exact Set.disjoint_left.1 hclU₁_V₁ hxcl hxV₁
  have hclV₁_A : Disjoint (closure V₁) A := by
    refine Set.disjoint_left.2 fun x hxcl hxA ↦ ?_
    have hxK : x ∈ K := closure_minimal (by rintro _ ⟨z, _, rfl⟩; exact z.property) hKc hxcl
    have hxU₁ : x ∈ U₁ := ⟨⟨x, hxK⟩, hAU' hxA, rfl⟩
    exact Set.disjoint_left.1 hclV₁_U₁ hxcl hxU₁
  have hsep1 : Disjoint (closure (A ∪ U₁)) (B ∪ V₁) := by
    rw [closure_union, hAc.closure_eq]
    exact (hAB.union_right hA_V₁).union_left (hclU₁_B.union_right hclU₁_V₁)
  have hsep2 : Disjoint (A ∪ U₁) (closure (B ∪ V₁)) := by
    rw [closure_union, hBc.closure_eq]
    exact (hAB.union_right hclV₁_A.symm).union_left (hB_U₁.symm.union_right hclV₁_U₁.symm)
  obtain ⟨U, V, hUo, hVo, hAU, hBV, hUV⟩ :=
    separatedNhds_iff_disjoint.2 (completely_normal hsep1 hsep2)
  refine ⟨(U ∪ V)ᶜ, ⟨(hUo.union hVo).isClosed_compl, U, V, hUo, hVo, hUV,
    subset_union_left.trans hAU, subset_union_left.trans hBV, (compl_compl (U ∪ V)).symm⟩, ?_⟩
  rintro x ⟨hxL, hxK⟩
  have hnotUV : (⟨x, hxK⟩ : K) ∉ U' ∪ V' := by
    rintro (hU' | hV')
    · exact hxL (Or.inl (hAU (Or.inr ⟨⟨x, hxK⟩, hU', rfl⟩)))
    · exact hxL (Or.inr (hBV (Or.inr ⟨⟨x, hxK⟩, hV', rfl⟩)))
  rw [hUV', mem_compl_iff, not_not] at hnotUV
  exact ⟨⟨x, hxK⟩, hnotUV, rfl⟩

/-- The upper tree `T_N = q '' (Cantor × [(1/2)^N, 1])` is countable-dimensional. -/
private lemma countableDimensional_upperTree (N : ℕ) :
    CountableDimensionalSpace
      (qMap '' (univ ×ˢ Icc (⟨(1 / 2 : ℝ) ^ N, by positivity,
        pow_le_one₀ (by positivity) (by norm_num)⟩ : I) 1)) := by
  let tN : I := ⟨(1 / 2 : ℝ) ^ N, by positivity, pow_le_one₀ (by positivity) (by norm_num)⟩
  let T : Set TreePol := qMap '' (univ ×ˢ Icc tN 1)
  let cOf : (Fin N → Bool) → Cantor := fun p k ↦ if h : k < N then p ⟨k, h⟩ else false
  let seg : (Fin N → Bool) → Icc tN 1 → TreePol := fun p s ↦ qMap (cOf p, s.val)
  have hseg_emb : ∀ p : Fin N → Bool, IsEmbedding (seg p) := fun p ↦ by
    have hcont : Continuous (seg p) :=
      continuous_qMap.comp (continuous_const.prodMk continuous_subtypeVal)
    have hinj : Function.Injective (seg p) := fun s₁ s₂ h ↦ Subtype.ext ((qMap_eq_iff _ _).1 h).1
    exact (hcont.isClosedEmbedding hinj).isEmbedding
  have hseg_cd : ∀ p : Fin N → Bool, CountableDimensionalSpace (range (seg p)) := fun p ↦ by
    have _ : EmbeddableInRealLine (Icc tN 1) :=
      ⟨fun s ↦ (s.val : ℝ), Topology.IsEmbedding.subtypeVal.comp Topology.IsEmbedding.subtypeVal⟩
    have _ : CountableDimensionalSpace (Icc tN 1) := embeddableInRealLine_countableDimensional
    exact (Homeomorph.countableDimensionalSpace_iff (hseg_emb p).toHomeomorph).1 inferInstance
  choose Z hZcov hZzd using fun p : Fin N → Bool ↦ (hseg_cd p).out
  have hTcov : T = ⋃ p : Fin N → Bool, range (seg p) := by
    ext y
    simp only [T, mem_image, mem_prod, mem_univ, true_and, Prod.exists, mem_iUnion, mem_range]
    constructor
    · rintro ⟨a, s, hs, rfl⟩
      refine ⟨fun i ↦ a i.val, ⟨s, hs⟩, ?_⟩
      apply (qMap_eq_iff _ _).2
      have hs0 : s ≠ 0 := by
        intro h
        have hle : (1 / 2 : ℝ) ^ N ≤ (s : ℝ) := hs.1
        rw [h] at hle
        exact not_lt_of_ge hle (by positivity : (0 : ℝ) < (1 / 2 : ℝ) ^ N)
      refine ⟨rfl, ?_⟩
      simp only [hs0, ↓reduceIte]
      intro n hn
      have hnN : n < N := by
        by_contra hge
        push Not at hge
        have hpow : (1 / 2 : ℝ) ^ n ≤ (1 / 2 : ℝ) ^ N :=
          pow_le_pow_of_le_one (by positivity) (by norm_num) hge
        have hle : (1 / 2 : ℝ) ^ N ≤ (s : ℝ) := hs.1
        linarith
      simp [cOf, hnN]
    · rintro ⟨p, ⟨s, hs⟩, rfl⟩
      exact ⟨cOf p, s, hs, rfl⟩
  let eFin : (Fin N → Bool) ≃ Fin (Fintype.card (Fin N → Bool)) := Fintype.equivFin _
  let W : ℕ → Set T := fun m ↦
    if h : (Nat.unpair m).1 < Fintype.card (Fin N → Bool) then
      Subtype.val ⁻¹' (Subtype.val '' (Z (eFin.symm ⟨(Nat.unpair m).1, h⟩) (Nat.unpair m).2))
    else ∅
  refine ⟨W, eq_univ_of_forall fun ⟨y, hyT⟩ ↦ ?_, fun m ↦ ?_⟩
  · have hyU : y ∈ ⋃ p : Fin N → Bool, range (seg p) := hTcov ▸ hyT
    obtain ⟨p, hp⟩ := mem_iUnion.1 hyU
    have hpZ : (⟨y, hp⟩ : range (seg p)) ∈ ⋃ k, Z p k := (hZcov p) ▸ mem_univ _
    obtain ⟨k, hk⟩ := mem_iUnion.1 hpZ
    refine mem_iUnion.2 ⟨Nat.pair (eFin p).val k, ?_⟩
    dsimp only [W]
    simp only [Nat.unpair_pair, (eFin p).isLt, ↓reduceDIte]
    have hmem : ∀ q j, q = p → j = k → y ∈ Subtype.val '' Z q j := by
      rintro _ _ rfl rfl
      exact ⟨⟨y, hp⟩, hk, rfl⟩
    exact hmem _ _ (by simp [Nat.unpair_pair]) (by simp)
  · have hW : ∀ S : Set T, (∃ p k, S = Subtype.val ⁻¹' (Subtype.val '' Z p k)) ∨ S = ∅ →
        ZeroDimensionalSpace S := by
      rintro S (⟨p, k, rfl⟩ | rfl)
      · have _ : ZeroDimensionalSpace (Z p k) := hZzd p k
        have hsub : range (seg p) ⊆ T := hTcov ▸ subset_iUnion (fun p ↦ range (seg p)) p
        let toW : Z p k → {x : T // x ∈ Subtype.val ⁻¹' (Subtype.val '' Z p k)} := fun z ↦
          ⟨⟨z.val.val, hsub z.val.property⟩, ⟨z.val, z.property, rfl⟩⟩
        have htoW_ind : IsInducing toW := by
          have h1 : IsInducing ((Subtype.val : T → TreePol) ∘
              (Subtype.val : {x : T // x ∈ Subtype.val ⁻¹' (Subtype.val '' Z p k)} → T)) :=
            IsInducing.subtypeVal.comp IsInducing.subtypeVal
          rw [← h1.of_comp_iff]
          change IsInducing ((Subtype.val : range (seg p) → TreePol) ∘
            (Subtype.val : Z p k → range (seg p)))
          exact IsInducing.subtypeVal.comp IsInducing.subtypeVal
        have htoW_bij : Function.Bijective toW := by
          refine ⟨fun z₁ z₂ h ↦ Subtype.ext (Subtype.ext (congrArg (fun u ↦ u.val.val) h)), ?_⟩
          rintro ⟨⟨y, hyT⟩, ⟨⟨y', hy'⟩, hz, hy_eq⟩⟩
          dsimp only at hy_eq
          subst hy_eq
          exact ⟨⟨⟨y', hy'⟩, hz⟩, rfl⟩
        let emb : Z p k ≃ₜ {x : T // x ∈ Subtype.val ⁻¹' (Subtype.val '' Z p k)} :=
          (Equiv.ofBijective toW htoW_bij).toHomeomorphOfIsInducing htoW_ind
        exact (Homeomorph.zeroDimensionalSpace_iff emb).1 inferInstance
      · infer_instance
    refine hW (W m) ?_
    dsimp only [W]
    split_ifs with h
    · exact Or.inl ⟨eFin.symm ⟨(Nat.unpair m).1, h⟩, (Nat.unpair m).2, rfl⟩
    · exact Or.inr rfl

private theorem treePol_weaklyInfiniteDimensional : WeaklyInfiniteDimensionalSpace TreePol := by
  have _ : MetrizableSpace TreePol := treePol_metrizable
  let _ : MetricSpace TreePol := metrizableSpaceMetric TreePol
  refine ⟨fun A B hAB ↦ ?_⟩
  let K : Set TreePol := range embPol
  have hKc : IsClosed K := isClosedEmbedding_embPol.isClosed_range
  let eK : PolCompactum ≃ₜ K := isClosedEmbedding_embPol.toHomeomorph
  have _ : WeaklyInfiniteDimensionalSpace K :=
    (Homeomorph.weaklyInfiniteDimensionalSpace_iff eK).1 polCompactum_weaklyInfiniteDimensional
  obtain ⟨P, hPpart, hPempty⟩ := WeaklyInfiniteDimensionalSpace.out
    (fun k : ℕ ↦ (Subtype.val : K → TreePol) ⁻¹' A (2 * k))
    (fun k : ℕ ↦ (Subtype.val : K → TreePol) ⁻¹' B (2 * k))
    (fun k ↦ ⟨(hAB (2 * k)).1.preimage continuous_subtypeVal,
      (hAB (2 * k)).2.1.preimage continuous_subtypeVal, (hAB (2 * k)).2.2.preimage Subtype.val⟩)
  have hexEven : ∀ k : ℕ, ∃ L : Set TreePol,
      IsPartitionBetween L (A (2 * k)) (B (2 * k)) ∧ L ∩ K ⊆ Subtype.val '' P k := fun k ↦
    exists_partitionBetween_extend_closed hKc (hAB (2 * k)).1 (hAB (2 * k)).2.1 (hAB (2 * k)).2.2
      (hPpart k)
  choose Leven hLeven_part hLeven_K using hexEven
  let M : Set TreePol := ⋂ k : ℕ, Leven k
  have hMcl : IsClosed M := isClosed_iInter fun k ↦ (hLeven_part k).1
  have hM_disj_K : Disjoint M K := by
    refine Set.disjoint_left.2 fun x hxM hxK ↦ ?_
    have hxP : (⟨x, hxK⟩ : K) ∈ ⋂ k : ℕ, P k := mem_iInter.2 fun k ↦ by
      obtain ⟨z, hzPk, hzx⟩ := hLeven_K k ⟨mem_iInter.1 hxM k, hxK⟩
      have : z = ⟨x, hxK⟩ := Subtype.ext hzx
      exact this ▸ hzPk
    rw [hPempty] at hxP
    exact hxP
  have hexN : ∃ N : ℕ, M ⊆ qMap '' (univ ×ˢ Icc (⟨(1 / 2 : ℝ) ^ N, by positivity,
      pow_le_one₀ (by positivity) (by norm_num)⟩ : I) 1) := by
    by_cases hMne : M.Nonempty
    · have hpre_ne : (qMap ⁻¹' M).Nonempty := by
        obtain ⟨y, hyM⟩ := hMne
        obtain ⟨p, rfl⟩ := surjective_qMap y
        exact ⟨p, hyM⟩
      have hpre_cmp : IsCompact (qMap ⁻¹' M) := (hMcl.preimage continuous_qMap).isCompact
      obtain ⟨p₀, hp₀M, hp₀min⟩ := hpre_cmp.exists_isMinOn hpre_ne
        (continuous_subtypeVal.comp continuous_snd).continuousOn
      have hp₀_pos : (0 : ℝ) < p₀.2 := by
        have hp₀0 : p₀.2 ≠ 0 := fun h ↦ by
          have hmemK : qMap p₀ ∈ K := by
            refine ⟨surjPol p₀.1, ?_⟩
            rw [embPol_comp_surjPol]
            exact congrArg qMap (Prod.ext rfl h.symm)
          exact Set.disjoint_left.1 hM_disj_K hp₀M hmemK
        exact lt_of_le_of_ne p₀.2.property.1 (Ne.symm (Subtype.coe_ne_coe.2 hp₀0))
      obtain ⟨N, hN⟩ := exists_pow_lt_of_lt_one hp₀_pos (by norm_num : (1 / 2 : ℝ) < 1)
      refine ⟨N, fun y hyM ↦ ?_⟩
      obtain ⟨p, rfl⟩ := surjective_qMap y
      have hle : (p₀.2 : ℝ) ≤ (p.2 : ℝ) := hp₀min hyM
      exact ⟨p, ⟨trivial, le_trans hN.le hle, p.2.property.2⟩, rfl⟩
    · refine ⟨0, fun y hyM ↦ (hMne ⟨y, hyM⟩).elim⟩
  obtain ⟨N, hMN⟩ := hexN
  let T : Set TreePol := qMap '' (univ ×ˢ Icc (⟨(1 / 2 : ℝ) ^ N, by positivity,
    pow_le_one₀ (by positivity) (by norm_num)⟩ : I) 1)
  obtain ⟨Z, hZcov, hZzd⟩ := (countableDimensional_upperTree N).out
  have hexOdd : ∀ m : ℕ, ∃ L : Set TreePol,
      IsPartitionBetween L (A (2 * m + 1)) (B (2 * m + 1)) ∧ Disjoint L (Subtype.val '' Z m) := by
    intro m
    have hZemb : ZeroDimensionalSpace (Subtype.val '' Z m : Set TreePol) := by
      have _ : ZeroDimensionalSpace (Z m) := hZzd m
      let f : Z m → (Subtype.val '' Z m : Set TreePol) := fun z ↦
        ⟨z.val.val, ⟨z.val, z.property, rfl⟩⟩
      have hf_ind : IsInducing f := by
        have h1 : IsInducing (Subtype.val : (Subtype.val '' Z m : Set TreePol) → TreePol) :=
          IsInducing.subtypeVal
        rw [← h1.of_comp_iff]
        change IsInducing ((Subtype.val : T → TreePol) ∘ (Subtype.val : Z m → T))
        exact IsInducing.subtypeVal.comp IsInducing.subtypeVal
      have hf_bij : Function.Bijective f :=
        ⟨fun a b h ↦ Subtype.ext (Subtype.ext
            (congrArg (fun u : (Subtype.val '' Z m : Set TreePol) ↦ u.val) h)),
          fun ⟨_, ⟨z, hz, rfl⟩⟩ ↦ ⟨⟨z, hz⟩, rfl⟩⟩
      exact (Homeomorph.zeroDimensionalSpace_iff
        ((Equiv.ofBijective f hf_bij).toHomeomorphOfIsInducing hf_ind)).1 inferInstance
    exact exists_partitionBetween_disjoint_of_zeroDimensional hZemb
      (hAB (2 * m + 1)).1 (hAB (2 * m + 1)).2.1 (hAB (2 * m + 1)).2.2
  choose Lodd hLodd_part hLodd_disj using hexOdd
  let L : ℕ → Set TreePol := fun n ↦ if n % 2 = 0 then Leven (n / 2) else Lodd (n / 2)
  refine ⟨L, fun n ↦ ?_, eq_empty_iff_forall_notMem.2 fun x hx ↦ ?_⟩
  · dsimp only [L]
    split_ifs with h
    · have heq : 2 * (n / 2) = n := by omega
      simpa only [heq] using hLeven_part (n / 2)
    · have heq : 2 * (n / 2) + 1 = n := by omega
      simpa only [heq] using hLodd_part (n / 2)
  · have hxM : x ∈ M := mem_iInter.2 fun k ↦ by
      have hxk := mem_iInter.1 hx (2 * k)
      have hev : (2 * k) % 2 = 0 := by omega
      have hdiv : (2 * k) / 2 = k := by omega
      simpa only [L, hev, ↓reduceIte, hdiv] using hxk
    have hxT : x ∈ T := hMN hxM
    have hxZ : (⟨x, hxT⟩ : T) ∈ ⋃ m, Z m := hZcov ▸ mem_univ _
    obtain ⟨m, hm⟩ := mem_iUnion.1 hxZ
    have hxm := mem_iInter.1 hx (2 * m + 1)
    have hodd : (2 * m + 1) % 2 ≠ 0 := by omega
    have hdiv : (2 * m + 1) / 2 = m := by omega
    simp only [L, hodd, ↓reduceIte, hdiv] at hxm
    exact Set.disjoint_left.1 (hLodd_disj m) hxm ⟨⟨x, hxT⟩, hm, rfl⟩

open FrontierMined in
/-- There exists a locally connected, weakly infinite-dimensional Polish space that is not
countable-dimensional. -/
theorem solution :
    PolishSpacesRowMUA3x039LocallyConnectedAndNotCountableDimensionalAndWeaklH2D1F34 :=
  ⟨TreePol, inferInstance, treePol_completelyMetrizable, treePol_not_countableDimensional,
    treePol_locallyConnected, treePol_separable, treePol_weaklyInfiniteDimensional⟩

end

end TopologyByExample.OpenProblems.Solutions.TbeOp5392
