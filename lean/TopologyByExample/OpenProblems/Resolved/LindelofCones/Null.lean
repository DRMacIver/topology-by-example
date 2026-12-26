/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.MeasureTheory.Constructions.UnitInterval
public import TopologyByExample.OpenProblems.Resolved.LindelofCones.Slalom
import Mathlib.Probability.Kernel.Representation
import Mathlib.Data.List.GetD
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The slalom property and the null ideal

If the ideal of null sets of reals has a cofinal family of size `ℵ₁`, that is, if `cof(𝒩) = ℵ₁`,
then the slalom property holds. This is one half of a theorem of Bartoszyński.

Let `x (n, i)` be independent events with probability `2⁻ⁿ`. For each function `f`, almost surely
only finitely many events `x (n, f n)` occur. Hence the exceptional set is contained in a member of
the cofinal family. In the complement of this member there is a nonempty closed set `C`, for a
finer Polish topology, such that all its nonempty open parts have positive measure and all events
are clopen. By the Baire category theorem there are `m` and a basic open set `V` such that
`x (n, f n)` does not occur on `V ∩ C` for `n ≥ m`. By independence only few events `x (n, i)` can
be disjoint from `V ∩ C`. These events define a slalom.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology MeasureTheory Filter
open scoped ENNReal unitInterval

namespace TopologyByExample.ConeSpaces

/-- The ideal of null sets of reals has a cofinal family of size at most `ℵ₁`. -/
def NullCofinalityAlephOne : Prop :=
  ∃ N : OmegaOne → Set ℝ, (∀ a, volume (N a) = 0) ∧ ∀ H, volume H = 0 → ∃ a, H ⊆ N a

/-- Slaloms indexed by pairs, and with any given bound on the numbers of members, give the slalom
property. -/
theorem slalomProperty_of_width (g : ℕ → ℕ) (S : OmegaOne × ℕ → ℕ → Finset ℕ)
    (hS : ∀ a n, (S a n).card ≤ g n) (h : ∀ f : ℕ → ℕ, ∃ a, ∀ᶠ n in atTop, f n ∈ S a n) :
    SlalomProperty := by
  classical
  obtain ⟨φ⟩ : Nonempty (OmegaOne ≃ OmegaOne × ℕ) := by
    refine Cardinal.eq.1 ?_
    rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, mk_omegaOne, Cardinal.mk_nat,
      Cardinal.mul_aleph0_eq (Cardinal.aleph0_le_aleph 1)]
  -- `b k` is the start of a block where the slaloms may have `g k` members
  let b : ℕ → ℕ := fun k ↦ ∑ i ∈ Finset.range (k + 1), (g i + 1)
  have hbs (k : ℕ) : b k < b (k + 1) := by
    simp only [b, Finset.sum_range_succ _ (k + 1)]
    omega
  have hb : StrictMono b := strictMono_nat_of_lt_succ hbs
  have hgb (k : ℕ) : g k ≤ b k := by
    simp only [b, Finset.sum_range_succ]
    omega
  let q : ℕ → ℕ := fun n ↦ Nat.findGreatest (fun k ↦ b k ≤ n) n
  let val : ℕ → ℕ → ℕ := fun n c ↦ ((Encodable.decode (α := List ℕ) c).getD []).getD n 0
  refine ⟨fun a n ↦ if b (q n) ≤ n then (S (φ a) (q n)).image (val n) else ∅,
    fun a n ↦ ?_, fun f ↦ ?_⟩
  · beta_reduce
    split_ifs with hn
    · exact Finset.card_image_le.trans ((hS _ _).trans ((hgb _).trans (hn.trans n.le_succ)))
    · exact Nat.zero_le _
  · obtain ⟨a, ha⟩ := h fun k ↦ Encodable.encode ((List.range (b (k + 1))).map f)
    obtain ⟨k, hk⟩ := eventually_atTop.1 ha
    refine ⟨φ.symm a, eventually_atTop.2 ⟨b k, fun n hn ↦ ?_⟩⟩
    have hq : b (q n) ≤ n := Nat.findGreatest_spec (P := fun k ↦ b k ≤ n)
      ((hb.id_le k).trans hn) hn
    have hkq : k ≤ q n := Nat.le_findGreatest ((hb.id_le k).trans hn) hn
    have hlt : n < b (q n + 1) := by
      by_contra! hle
      exact (Nat.le_findGreatest (P := fun k ↦ b k ≤ n) ((hb.id_le _).trans hle) hle).not_gt
        (Nat.lt_succ_self _)
    simp only [hq, ite_true, Equiv.apply_symm_apply]
    refine Finset.mem_image.2 ⟨_, hk _ hkq, ?_⟩
    simp only [val, Encodable.encodek, Option.getD_some]
    rw [List.getD_eq_getElem _ _ (by simpa only [List.length_map, List.length_range] using hlt),
      List.getElem_map, List.getElem_range]

/-- The measure on the two-point space with mass `2⁻ⁿ` at `true`. -/
noncomputable def rare (n : ℕ) : Measure Bool :=
  (2⁻¹ ^ n : ℝ≥0∞) • Measure.dirac true + (1 - 2⁻¹ ^ n : ℝ≥0∞) • Measure.dirac false

theorem half_pow_le_one (n : ℕ) : (2⁻¹ ^ n : ℝ≥0∞) ≤ 1 :=
  pow_le_one₀ zero_le (ENNReal.inv_le_one.2 one_le_two)

theorem rare_true (n : ℕ) : rare n {true} = 2⁻¹ ^ n := by
  simp [rare]

theorem rare_false (n : ℕ) : rare n {false} = 1 - 2⁻¹ ^ n := by
  simp [rare]

instance (n : ℕ) : IsProbabilityMeasure (rare n) where
  measure_univ := by simp [rare, add_tsub_cancel_of_le (half_pow_le_one n)]

/-- Independent events indexed by pairs, where the event `(n, i)` has probability `2⁻ⁿ`. -/
noncomputable def events : Measure (ℕ × ℕ → Bool) := Measure.infinitePi fun p ↦ rare p.1

instance : IsProbabilityMeasure events :=
  inferInstanceAs (IsProbabilityMeasure (Measure.infinitePi _))

/-- Almost surely only finitely many events `(n, f n)` occur. -/
theorem events_limsup (f : ℕ → ℕ) : events {x | ∃ᶠ n in atTop, x (n, f n) = true} = 0 := by
  refine measure_setOfPred_frequently_eq_zero
    (p := fun n (x : ℕ × ℕ → Bool) ↦ x (n, f n) = true) ?_
  have h (n : ℕ) : events {x | x (n, f n) = true} = 2⁻¹ ^ n := by
    have h1 := Measure.infinitePi_pi (μ := fun p : ℕ × ℕ ↦ rare p.1) (s := {(n, f n)})
      (t := fun _ ↦ {true}) fun _ _ ↦ measurableSet_singleton _
    rw [Finset.prod_singleton, rare_true, Finset.coe_singleton, singleton_pi] at h1
    exact h1
  simp only [h]
  rw [ENNReal.tsum_geometric, ENNReal.one_sub_inv_two, inv_inv]
  exact ENNReal.ofNat_ne_top

theorem events_forall_false (n : ℕ) (F : Finset ℕ) :
    events {x | ∀ i ∈ F, x (n, i) = false} = (1 - 2⁻¹ ^ n) ^ F.card := by
  classical
  have h1 := Measure.infinitePi_pi (μ := fun p : ℕ × ℕ ↦ rare p.1)
    (s := F.image fun i ↦ (n, i)) (t := fun _ ↦ {false}) fun _ _ ↦ measurableSet_singleton _
  rw [Finset.prod_image fun i _ j _ h ↦ (Prod.mk.inj h).2] at h1
  simp only [rare_false, Finset.prod_const] at h1
  rw [← h1]
  congr 1
  ext x
  simp only [mem_ofPred_eq, Set.mem_pi, Finset.mem_coe, Finset.mem_image, mem_singleton_iff,
    forall_exists_index, and_imp, forall_apply_eq_imp_iff₂]

/-- The probability that `4ⁿ` given events `(n, i)` do not occur tends to `0`. -/
theorem eventually_pow_lt {ε : ℝ≥0∞} (hε : ε ≠ 0) :
    ∀ᶠ n : ℕ in atTop, (1 - 2⁻¹ ^ n : ℝ≥0∞) ^ 4 ^ n < ε := by
  have h1 (n : ℕ) : (1 - 2⁻¹ ^ n : ℝ≥0∞) ^ 4 ^ n ≤ ENNReal.ofReal ((1 / 2) ^ n) := by
    have hd0 : (0 : ℝ) < (1 / 2) ^ n := by positivity
    have hd1 : ((1 : ℝ) / 2) ^ n ≤ 1 := pow_le_one₀ (by norm_num) (by norm_num)
    have he : (1 - 2⁻¹ ^ n : ℝ≥0∞) = ENNReal.ofReal (1 - (1 / 2) ^ n) := by
      rw [ENNReal.ofReal_sub _ hd0.le, ENNReal.ofReal_one, ENNReal.ofReal_pow (by norm_num),
        one_div, ENNReal.ofReal_inv_of_pos two_pos, ENNReal.ofReal_ofNat]
    rw [he, ← ENNReal.ofReal_pow (by linarith)]
    refine ENNReal.ofReal_le_ofReal ?_
    set d : ℝ := (1 / 2) ^ n
    have hc : ((4 ^ n : ℕ) : ℝ) * d = 2 ^ n := by
      push_cast
      rw [← mul_pow]
      norm_num
    have hd : (2 : ℝ) ^ n * d = 1 := by
      rw [← mul_pow]
      norm_num
    have hB := one_add_mul_le_pow (by linarith : (-2 : ℝ) ≤ d) (4 ^ n)
    rw [hc] at hB
    have hprod : (1 - d) ^ 4 ^ n * (1 + d) ^ 4 ^ n ≤ 1 := by
      rw [← mul_pow]
      exact pow_le_one₀ (by nlinarith) (by nlinarith)
    have h0 : 0 ≤ (1 - d) ^ 4 ^ n := pow_nonneg (by linarith) _
    have h2 : (1 - d) ^ 4 ^ n * 2 ^ n ≤ 1 := by nlinarith
    nlinarith
  have h2 : Tendsto (fun n : ℕ ↦ ENNReal.ofReal ((1 / 2) ^ n)) atTop (𝓝 0) := by
    have := ENNReal.tendsto_ofReal (tendsto_pow_atTop_nhds_zero_of_lt_one
      (r := (1 / 2 : ℝ)) (by norm_num) (by norm_num))
    rwa [ENNReal.ofReal_zero] at this
  exact (h2.eventually_lt_const (pos_iff_ne_zero.2 hε)).mono fun n hn ↦ (h1 n).trans_lt hn

/-- Open sets for a finer Polish topology are Borel. -/
theorem measurableSet_of_finer {X : Type*} {t : TopologicalSpace X} [PolishSpace X]
    [MeasurableSpace X] [hX : BorelSpace X] {t' : TopologicalSpace X} (hP : @PolishSpace X t')
    (h : t' ≤ t) {O : Set X} (hO : IsOpen[t'] O) : MeasurableSet O := by
  have he := borel_eq_borel_of_le hP (t' := t) inferInstance h
  rw [hX.measurable_eq, ← he]
  exact MeasurableSpace.measurableSet_generateFrom hO

/-- For each null set `N` there are countably many slaloms which capture `f` whenever `N` contains
the preimage of the set where infinitely many events `(n, f n)` occur. -/
theorem exists_slaloms {T : I → ℕ × ℕ → Bool} (hT : Measurable T)
    (hTe : (volume : Measure I).map T = events) {N : Set I} (hN : volume N = 0) :
    ∃ S : ℕ → ℕ → Finset ℕ, (∀ a n, (S a n).card ≤ 4 ^ n) ∧ ∀ f : ℕ → ℕ,
      T ⁻¹' {x | ∃ᶠ n in atTop, x (n, f n) = true} ⊆ N → ∃ a, ∀ᶠ n in atTop, f n ∈ S a n := by
  classical
  let Z : Set I := (toMeasurable volume N)ᶜ
  have hZm : MeasurableSet Z := (measurableSet_toMeasurable _ _).compl
  have hZN : ∀ t ∈ Z, t ∉ N := fun t ht htN ↦ ht (subset_toMeasurable _ _ htN)
  let G : I → (ℕ × ℕ → Bool) × Bool := fun t ↦ (T t, decide (t ∈ Z))
  have hG : Measurable G := hT.prodMk (measurable_to_bool (by
    convert hZm
    ext t
    simp only [mem_preimage, mem_singleton_iff, decide_eq_true_eq]))
  obtain ⟨t', ht', hGc, hP⟩ := hG.exists_continuous
  have hborel {O : Set I} (hO : IsOpen[t'] O) : MeasurableSet O := measurableSet_of_finer hP ht' hO
  let _ : TopologicalSpace I := t'
  have : PolishSpace I := hP
  have hTc : Continuous T := hGc.fst
  have hZc : IsClosed Z := by
    have h : Z = (fun t ↦ (G t).2) ⁻¹' {true} := by
      ext t
      simp only [G, mem_preimage, mem_singleton_iff, decide_eq_true_eq]
    rw [h]
    exact (isClosed_discrete _).preimage hGc.snd
  let B := TopologicalSpace.countableBasis I
  have hB : TopologicalSpace.IsTopologicalBasis B := TopologicalSpace.isBasis_countableBasis I
  have hBc : B.Countable := TopologicalSpace.countable_countableBasis I
  let W : Set I := ⋃₀ {V ∈ B | volume (V ∩ Z) = 0}
  have hWo : IsOpen W := isOpen_sUnion fun V hV ↦ hB.isOpen hV.1
  have hWZ : volume (W ∩ Z) = 0 := by
    have h : W ∩ Z = ⋃ V ∈ {V ∈ B | volume (V ∩ Z) = 0}, V ∩ Z := by
      simp only [W, sUnion_eq_biUnion, iUnion₂_inter]
    rw [h]
    exact (measure_biUnion_null_iff (hBc.mono (sep_subset _ _))).2 fun V hV ↦ hV.2
  let C : Set I := Z \ W
  have hCc : IsClosed C := hZc.sdiff hWo
  have hZ1 : volume Z = 1 := by
    rw [measure_compl (measurableSet_toMeasurable _ _) (measure_ne_top _ _), measure_univ,
      measure_toMeasurable, hN, tsub_zero]
  have hCne : C.Nonempty := by
    by_contra hne
    have h0 := not_nonempty_iff_eq_empty.1 hne
    have h : volume Z ≤ volume (W ∩ Z) :=
      measure_mono fun t ht ↦ ⟨by_contra fun hW ↦ (h0 ▸ ⟨ht, hW⟩ : t ∈ (∅ : Set I)), ht⟩
    rw [hZ1, hWZ] at h
    exact one_ne_zero (nonpos_iff_eq_zero.1 h)
  have hpos : ∀ V ∈ B, (V ∩ C).Nonempty → volume (V ∩ C) ≠ 0 := by
    rintro V hV ⟨t, htV, htC⟩ h0
    refine htC.2 ⟨V, ⟨hV, ?_⟩, htV⟩
    refine measure_mono_null (t := V ∩ C ∪ W ∩ Z) (fun s hs ↦ ?_) (measure_union_null h0 hWZ)
    by_cases hsW : s ∈ W
    · exact Or.inr ⟨hsW, hs.2⟩
    · exact Or.inl ⟨hs.1, hs.2, hsW⟩
  -- the numbers of the events of level `n` disjoint from `V ∩ C`
  let R (V : Set I) (n : ℕ) : Set ℕ := {i | ∀ t ∈ V ∩ C, T t (n, i) = false}
  have hR : ∀ V ∈ B, (V ∩ C).Nonempty → ∀ᶠ n in atTop, (R V n).Finite ∧
      (R V n).ncard ≤ 4 ^ n := by
    intro V hV hne
    refine (eventually_pow_lt (hpos V hV hne)).mono fun n hn ↦ ?_
    have hF (F : Finset ℕ) (hF : ↑F ⊆ R V n) : F.card ≠ 4 ^ n := by
      intro hc
      refine hn.not_ge ?_
      rw [← hc, ← events_forall_false, ← hTe, Measure.map_apply hT]
      · exact measure_mono fun t ht i hi ↦ hF hi t ht
      · have h : {x : ℕ × ℕ → Bool | ∀ i ∈ F, x (n, i) = false} =
            ⋂ i ∈ F, {x | x (n, i) = false} := by
          ext x
          simp only [mem_ofPred_eq, mem_iInter]
        rw [h]
        exact F.measurableSet_biInter fun i _ ↦
          measurableSet_eq_fun (measurable_pi_apply (n, i)) measurable_const
    have hfin : (R V n).Finite := by
      by_contra hinf
      obtain ⟨F, hFs, hFc⟩ := Set.Infinite.exists_subset_card_eq hinf (4 ^ n)
      exact hF F hFs hFc
    refine ⟨hfin, ?_⟩
    by_contra! hlt
    rw [ncard_eq_toFinset_card _ hfin] at hlt
    obtain ⟨F, hFs, hFc⟩ := Finset.exists_subset_card_eq hlt.le
    exact hF F (fun i hi ↦ hfin.mem_toFinset.1 (hFs hi)) hFc
  obtain ⟨V₀, hV₀, -⟩ := hB.exists_subset_of_mem_open (mem_univ hCne.some) isOpen_univ
  obtain ⟨c, hc⟩ := hBc.exists_eq_range ⟨V₀, hV₀⟩
  refine ⟨fun a n ↦ if h : (R (c a) n).Finite ∧ (R (c a) n).ncard ≤ 4 ^ n then h.1.toFinset else ∅,
    fun a n ↦ ?_, fun f hf ↦ ?_⟩
  · beta_reduce
    split_ifs with h
    · rw [← ncard_eq_toFinset_card _ h.1]
      exact h.2
    · exact Nat.zero_le _
  · have : Nonempty C := hCne.to_subtype
    have : PolishSpace C := hCc.polishSpace
    have hcl (m : ℕ) : IsClosed {t : C | ∀ n ≥ m, T t (n, f n) = false} := by
      have h : {t : C | ∀ n ≥ m, T t (n, f n) = false} =
          ⋂ n, ⋂ _ : n ≥ m, (fun t : C ↦ T t (n, f n)) ⁻¹' {false} := by
        ext t
        simp only [mem_ofPred_eq, mem_iInter, mem_preimage, mem_singleton_iff]
      rw [h]
      exact isClosed_iInter fun n ↦ isClosed_iInter fun _ ↦ (isClosed_discrete _).preimage
        ((continuous_apply (n, f n)).comp (hTc.comp continuous_subtypeVal))
    obtain ⟨m, t, ht⟩ := nonempty_interior_of_iUnion_of_closed hcl (by
      refine eq_univ_of_forall fun t ↦ mem_iUnion.2 ?_
      have h : ¬ ∃ᶠ n in atTop, T t (n, f n) = true := fun h ↦ hZN t t.property.1 (hf h)
      simp only [not_frequently, Bool.not_eq_true] at h
      exact eventually_atTop.1 h)
    obtain ⟨O, hO, hOe⟩ := isOpen_induced_iff.1 (isOpen_interior (s :=
      {t : C | ∀ n ≥ m, T t (n, f n) = false}))
    have htO : t.val ∈ O := hOe.superset ht
    obtain ⟨V, hV, htV, hVO⟩ := hB.exists_subset_of_mem_open htO hO
    obtain ⟨a, rfl⟩ := hc.subset hV
    refine ⟨a, ((hR _ hV ⟨t, htV, t.property⟩).and (eventually_ge_atTop m)).mono fun n hn ↦ ?_⟩
    simp only [hn.1, and_self, dite_true]
    refine hn.1.1.mem_toFinset.2 fun s hs ↦ ?_
    exact interior_subset (hOe.subset (show (⟨s, hs.2⟩ : C) ∈ Subtype.val ⁻¹' O from hVO hs.1))
      n hn.2

/-- If `cof(𝒩) = ℵ₁`, then the slalom property holds. -/
theorem NullCofinalityAlephOne.slalomProperty (h : NullCofinalityAlephOne) : SlalomProperty := by
  obtain ⟨N, hN, hNc⟩ := h
  obtain ⟨T, hT, hTe⟩ := events.exists_measurable_map_eq
  have hN' (a : OmegaOne) : volume (((↑) : I → ℝ) ⁻¹' N a) = 0 := by
    rw [Measure.Subtype.volume_def, comap_subtypeVal_apply measurableSet_Icc]
    exact measure_mono_null (image_preimage_subset _ _) (hN a)
  choose S hS hSf using fun a ↦ exists_slaloms hT hTe (hN' a)
  refine slalomProperty_of_width (fun n ↦ 4 ^ n) (fun p ↦ S p.1 p.2) (fun p ↦ hS p.1 p.2)
    fun f ↦ ?_
  have h0 : volume (T ⁻¹' {x | ∃ᶠ n in atTop, x (n, f n) = true}) = 0 := by
    refine Measure.preimage_null_of_map_null hT.aemeasurable ?_
    rw [hTe]
    exact events_limsup f
  obtain ⟨a, ha⟩ := hNc (((↑) : I → ℝ) '' (T ⁻¹' {x | ∃ᶠ n in atTop, x (n, f n) = true})) (by
    rw [← comap_subtypeVal_apply measurableSet_Icc]
    exact h0)
  obtain ⟨i, hi⟩ := hSf a f (image_subset_iff.1 ha)
  exact ⟨(a, i), hi⟩

/-- If `cof(𝒩) = ℵ₁`, then there are Lindelöf cones with finite selections. -/
theorem NullCofinalityAlephOne.strongLindelofCones (h : NullCofinalityAlephOne) :
    StrongLindelofCones :=
  h.slalomProperty.strongLindelofCones

/-- If `cof(𝒩) = ℵ₁` and there is an uncountable `Q`-set, then there is a completely normal Corson
compactum which is not hereditarily paracompact. -/
theorem NullCofinalityAlephOne.exists_corsonCompactum (h : NullCofinalityAlephOne)
    (hQ : ∃ Q : Set (ℕ → Bool), ¬ Q.Countable ∧ IsQSubset Q) :
    OpenProblems.FrontierMined.ChFrontier24NotHparAndT5AndCorson :=
  h.slalomProperty.exists_corsonCompactum hQ

assert_standard_axioms NullCofinalityAlephOne.exists_corsonCompactum

end TopologyByExample.ConeSpaces
