import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_11.I3_11_10

open Set Topology

namespace Engelking

universe u

/-! Private helpers. Throughout, `K` is a compactification of `X` (for us `βX`). -/

/-- Clamp a real number into the unit interval. -/
private def clampI (r : ℝ) : unitInterval :=
  ⟨max 0 (min r 1), ⟨le_max_left _ _, max_le zero_le_one (min_le_right _ _)⟩⟩

private theorem continuous_clampI : Continuous clampI := by
  unfold clampI
  exact Continuous.subtype_mk (continuous_const.max (continuous_id.min continuous_const)) _

private theorem clampI_eq_zero_iff (r : ℝ) : clampI r = 0 ↔ r ≤ 0 := by
  constructor
  · intro h
    have h' : max 0 (min r 1) = 0 := congrArg Subtype.val h
    have h2 : min r 1 ≤ 0 := h' ▸ le_max_right 0 (min r 1)
    rcases min_le_iff.1 h2 with h3 | h3
    · exact h3
    · norm_num at h3
  · intro h
    apply Subtype.ext
    exact max_eq_left (le_trans (min_le_left _ _) h)

/-- The truncated sum `min (f + g) 1` of two unit-interval valued maps. -/
private def sumI {Y : Type*} (f g : Y → unitInterval) (y : Y) : unitInterval :=
  ⟨min ((f y : ℝ) + (g y : ℝ)) 1,
    ⟨le_min (add_nonneg (unitInterval.nonneg (f y)) (unitInterval.nonneg (g y))) zero_le_one,
      min_le_right _ _⟩⟩

private theorem continuous_sumI {Y : Type*} [TopologicalSpace Y] {f g : Y → unitInterval}
    (hf : Continuous f) (hg : Continuous g) : Continuous (sumI f g) := by
  unfold sumI
  exact Continuous.subtype_mk
    (((continuous_subtype_val.comp hf).add (continuous_subtype_val.comp hg)).min continuous_const) _

private theorem min_sum_eq_zero_iff (a b : ℝ) (ha : 0 ≤ a) (hb : 0 ≤ b) :
    min (a + b) 1 = 0 ↔ a = 0 ∧ b = 0 := by
  constructor
  · intro h
    rcases le_total (a + b) 1 with h1 | h1
    · rw [min_eq_left h1] at h
      constructor <;> linarith
    · rw [min_eq_right h1] at h
      norm_num at h
  · rintro ⟨rfl, rfl⟩
    norm_num

private theorem sumI_eq_zero_iff {Y : Type*} (f g : Y → unitInterval) (y : Y) :
    sumI f g y = 0 ↔ f y = 0 ∧ g y = 0 := by
  have ha := unitInterval.nonneg (f y)
  have hb := unitInterval.nonneg (g y)
  constructor
  · intro h
    have h' : min ((f y : ℝ) + (g y : ℝ)) 1 = 0 := congrArg Subtype.val h
    obtain ⟨h1, h2⟩ := (min_sum_eq_zero_iff _ _ ha hb).1 h'
    exact ⟨Subtype.ext h1, Subtype.ext h2⟩
  · rintro ⟨h1, h2⟩
    have h1' : (f y : ℝ) = 0 := congrArg Subtype.val h1
    have h2' : (g y : ℝ) = 0 := congrArg Subtype.val h2
    exact Subtype.ext ((min_sum_eq_zero_iff _ _ ha hb).2 ⟨h1', h2'⟩)

private theorem isClosed_of_fc {X : Type u} [TopologicalSpace X] {A : Set X}
    (hA : IsFunctionallyClosed A) : IsClosed A := by
  obtain ⟨f, hf, rfl⟩ := hA
  exact isClosed_singleton.preimage hf

private theorem fc_inter {X : Type u} [TopologicalSpace X] {A B : Set X}
    (hA : IsFunctionallyClosed A) (hB : IsFunctionallyClosed B) :
    IsFunctionallyClosed (A ∩ B) := by
  obtain ⟨f, hf, rfl⟩ := hA
  obtain ⟨g, hg, rfl⟩ := hB
  refine ⟨sumI f g, continuous_sumI hf hg, ?_⟩
  ext x
  simp only [mem_inter_iff, mem_preimage, mem_singleton_iff]
  exact (sumI_eq_zero_iff f g x).symm

/-- A zero set of a continuous unit-interval valued map composed with a continuous map is functionally closed. -/
private theorem isFC_zero {X : Type u} [TopologicalSpace X] {Y : Type*} [TopologicalSpace Y]
    (c : X → Y) (hc : Continuous c) (h : Y → unitInterval) (hh : Continuous h) :
    IsFunctionallyClosed {x : X | h (c x) = 0} :=
  ⟨fun x => h (c x), hh.comp hc, rfl⟩

private theorem isFC_clamp {X : Type u} [TopologicalSpace X] (g : X → ℝ) (hg : Continuous g) :
    IsFunctionallyClosed {x : X | clampI (g x) = 0} :=
  ⟨fun x => clampI (g x), continuous_clampI.comp hg, rfl⟩

/-- If `c p` lies in the closure of `c '' Z` for a closed `Z`, then `p ∈ Z`. -/
private theorem mem_of_closure_image {X : Type u} [TopologicalSpace X] (K : Compactification X)
    {Z : Set X} (hZ : IsClosed Z) {p : X} (hp : K.c p ∈ closure (K.c '' Z)) : p ∈ Z := by
  have h := K.isEmbedding.closure_eq_preimage_closure_image Z
  rw [hZ.closure_eq] at h
  exact (Set.ext_iff.1 h p).2 hp

/-- The sum of two summable weighted terms is controlled: `(1/2)^n * a n` is summable for `a n ∈ [0,1]`. -/
private theorem summable_weighted (a : ℕ → ℝ) (ha : ∀ n, 0 ≤ a n ∧ a n ≤ 1) :
    Summable (fun n : ℕ => (1 / 2 : ℝ) ^ n * a n) :=
  Summable.of_nonneg_of_le (fun n => mul_nonneg (by positivity) (ha n).1)
    (fun n => mul_le_of_le_one_right (by positivity) (ha n).2) summable_geometric_two

/-- Maximality step: if a functionally closed `A` meets every member of an ultrafilter `𝓕` in `𝒟₀(X)`,
then `A ∈ 𝓕`. -/
private theorem mem_of_meets {X : Type u} [TopologicalSpace X] {𝓕 : Set (Set X)}
    (hU : IsUltrafilterIn (functionallyClosedFamily X) 𝓕) {A : Set X} (hA : IsFunctionallyClosed A)
    (hmeet : ∀ Z ∈ 𝓕, (Z ∩ A).Nonempty) : A ∈ 𝓕 := by
  obtain ⟨Z0, hZ0⟩ := hU.1.nonempty
  set F' : Set (Set X) := {B | B ∈ functionallyClosedFamily X ∧ ∃ Z ∈ 𝓕, Z ∩ A ⊆ B} with hF'
  have hF'f : IsFilterIn (functionallyClosedFamily X) F' :=
    { subset := fun B hB => by
        obtain ⟨hB1, -⟩ := hB
        exact hB1
      nonempty := ⟨A, hA, Z0, hZ0, inter_subset_right⟩
      empty_notMem := by
        rintro ⟨-, Z, hZ, hsub⟩
        obtain ⟨p, hpZ, hpA⟩ := hmeet Z hZ
        exact hsub ⟨hpZ, hpA⟩
      inter_mem := by
        rintro B1 ⟨hB1, Z1, hZ1, h1⟩ B2 ⟨hB2, Z2, hZ2, h2⟩
        refine ⟨fc_inter hB1 hB2, Z1 ∩ Z2, hU.1.inter_mem Z1 hZ1 Z2 hZ2, ?_⟩
        rintro x ⟨⟨hx1, hx2⟩, hxA⟩
        exact ⟨h1 ⟨hx1, hxA⟩, h2 ⟨hx2, hxA⟩⟩
      superset_mem := by
        rintro B ⟨hB, Z, hZ, hsub⟩ B1 hB1 hBB1
        exact ⟨hB1, Z, hZ, hsub.trans hBB1⟩ }
  have hsub : 𝓕 ⊆ F' := fun A' hA' => ⟨hU.1.subset hA', A', hA', inter_subset_left⟩
  have hEq := hU.2 F' hF'f hsub
  have hmem : A ∈ F' := ⟨hA, Z0, hZ0, inter_subset_right⟩
  rw [hEq] at hmem
  exact hmem

/-! ## The theorem -/

/-- Engelking 3.11.11. For a Tychonoff space `X`, realcompactness is equivalent to the following
condition: every ultrafilter in the family `𝒟₀(X)` of functionally closed sets that has the countable
intersection property has nonempty intersection. -/
theorem isRealcompactSpace_iff_forall_ultrafilter_functionallyClosed_countableInter_nonempty
    (X : Type u) [TopologicalSpace X] (hX : IsTychonoff X) :
    IsRealcompactSpace X ↔
      ∀ 𝓕 : Set (Set X), IsUltrafilterIn (functionallyClosedFamily X) 𝓕 →
        HasCountableIntersectionPropertySet 𝓕 → (⋂₀ 𝓕).Nonempty := by
  set K : Compactification X := betaCompactification X hX with hK
  constructor
  · -- realcompact implies the condition
    intro hreal 𝓕 hU hCIP
    have hcip : ∀ S₀ : Set 𝓕, S₀.Countable → (⋂ s ∈ S₀, (s : Set X)).Nonempty := hCIP.2
    by_contra hne
    -- a point of `βX` in the closure of every member of `𝓕`
    have hfin : ∀ u : Finset 𝓕,
        (univ ∩ ⋂ i ∈ u, closure (K.c '' (i : Set X))).Nonempty := by
      intro u
      obtain ⟨p, hp⟩ := hcip (u : Set 𝓕) (Finset.countable_toSet u)
      refine ⟨K.c p, mem_univ _, ?_⟩
      simp only [mem_iInter]
      intro i hi
      exact subset_closure (mem_image_of_mem _ (mem_iInter₂.1 hp i (Finset.mem_coe.2 hi)))
    obtain ⟨x0, -, hx0⟩ := isCompact_univ.inter_iInter_nonempty
      (fun Z : 𝓕 => closure (K.c '' (Z : Set X))) (fun Z => isClosed_closure) hfin
    have hx0' : ∀ Z : 𝓕, x0 ∈ closure (K.c '' (Z : Set X)) := fun Z => mem_iInter.1 hx0 Z
    by_cases hin : x0 ∈ range K.c
    · obtain ⟨p, rfl⟩ := hin
      refine hne ⟨p, Set.mem_sInter.2 fun Z hZ => ?_⟩
      exact mem_of_closure_image K (isClosed_of_fc (hU.1.subset hZ)) (hx0' ⟨Z, hZ⟩)
    · -- the book's function `h` on `βX` vanishing at `x0`, positive on `X`
      obtain ⟨h, hh, hh0, hpos⟩ :=
        (isRealcompactSpace_iff_forall_beta_remainder_exists_zero X hX).1 hreal x0 hin
      obtain ⟨Zn, hZn⟩ : ∃ Zn : ℕ → Set X, ∀ n : ℕ, Zn n =
          {x : X | clampI ((h (K.c x) : ℝ) - 1 / ((n : ℝ) + 1)) = 0} :=
        ⟨fun n => {x : X | clampI ((h (K.c x) : ℝ) - 1 / ((n : ℝ) + 1)) = 0}, fun n => rfl⟩
      have hZn_fc : ∀ n : ℕ, IsFunctionallyClosed (Zn n) := by
        intro n
        rw [hZn n]
        exact isFC_clamp _ ((continuous_subtype_val.comp (hh.comp K.isEmbedding.continuous)).sub
          continuous_const)
      have hZn_meet : ∀ n : ℕ, ∀ Z ∈ 𝓕, (Z ∩ Zn n).Nonempty := by
        intro n Z hZ
        have hUo : IsOpen {y : K.Y | (h y : ℝ) < 1 / ((n : ℝ) + 1)} :=
          isOpen_lt (continuous_subtype_val.comp hh) continuous_const
        have hx0U : x0 ∈ {y : K.Y | (h y : ℝ) < 1 / ((n : ℝ) + 1)} := by
          show (h x0 : ℝ) < 1 / ((n : ℝ) + 1)
          have h0' : (h x0 : ℝ) = 0 := congrArg Subtype.val hh0
          rw [h0']
          positivity
        obtain ⟨y, hyU, x, hxZ, rfl⟩ := mem_closure_iff.1 (hx0' ⟨Z, hZ⟩) _ hUo hx0U
        refine ⟨x, hxZ, ?_⟩
        rw [hZn n]
        show clampI _ = 0
        rw [clampI_eq_zero_iff]
        have hyU' : (h (K.c x) : ℝ) < 1 / ((n : ℝ) + 1) := hyU
        linarith
      have hZn_mem : ∀ n : ℕ, Zn n ∈ 𝓕 := fun n =>
        mem_of_meets hU (hZn_fc n) (hZn_meet n)
      -- countable intersection property gives a point of `X` in all `Zn n`
      obtain ⟨p, hp⟩ := hcip (Set.range fun n : ℕ => (⟨Zn n, hZn_mem n⟩ : 𝓕))
        (Set.countable_range _)
      have hpZ : ∀ n : ℕ, (h (K.c p) : ℝ) ≤ 1 / ((n : ℝ) + 1) := by
        intro n
        have hpn : p ∈ Zn n := mem_iInter₂.1 hp _ (Set.mem_range_self n)
        rw [hZn n] at hpn
        have h2 := (clampI_eq_zero_iff _).1 hpn
        linarith
      have hpos' : (0 : ℝ) < (h (K.c p) : ℝ) := Subtype.coe_lt_coe.2 (hpos p)
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt hpos'
      linarith [hpZ n]
  · -- the condition implies realcompactness
    intro hyp
    refine (isRealcompactSpace_iff_forall_beta_remainder_exists_zero X hX).2 ?_
    intro x0 hx0
    by_contra hno
    -- every `h` on `βX` vanishing at `x0` has a zero in `X`
    have hzero : ∀ h : K.Y → unitInterval, Continuous h → h x0 = 0 →
        ∃ x : X, h (K.c x) = 0 := by
      intro h hc h0
      by_contra hne
      have hne' : ∀ x : X, h (K.c x) ≠ 0 := fun x hx => hne ⟨x, hx⟩
      exact hno ⟨h, hc, h0, fun x => by
        have hle' : (0 : unitInterval) ≤ h (K.c x) := Subtype.coe_le_coe.1 (unitInterval.nonneg _)
        exact lt_of_le_of_ne hle' (Ne.symm (hne' x))⟩
    obtain ⟨𝓕, h𝓕⟩ : ∃ 𝓕 : Set (Set X), 𝓕 = {A : Set X | ∃ h : K.Y → unitInterval,
        Continuous h ∧ h x0 = 0 ∧ A = {x : X | h (K.c x) = 0}} := ⟨_, rfl⟩
    have hmem : ∀ A : Set X, A ∈ 𝓕 ↔ ∃ h : K.Y → unitInterval,
        Continuous h ∧ h x0 = 0 ∧ A = {x : X | h (K.c x) = 0} := by
      intro A
      subst h𝓕
      exact Iff.rfl
    -- the `dmem` step: a functionally closed set meeting all zero sets through `x0` lies in `𝓕`
    have hdmem : ∀ A : Set X, IsFunctionallyClosed A →
        (∀ h : K.Y → unitInterval, Continuous h → h x0 = 0 →
          (A ∩ {x : X | h (K.c x) = 0}).Nonempty) → A ∈ 𝓕 := by
      intro A hA hmeet
      obtain ⟨g, hg, rfl⟩ := hA
      set G : K.Y → unitInterval := stoneCechExtend hg with hGdef
      have hGc : Continuous G := continuous_stoneCechExtend hg
      have hGx : ∀ x : X, G (K.c x) = g x := fun x => congrFun (stoneCechExtend_extends hg) x
      have hG0 : G x0 = 0 := by
        by_contra hne0
        have hne' : (G x0 : ℝ) ≠ 0 := fun e => hne0 (Subtype.ext e)
        have hnn : (0 : ℝ) ≤ (G x0 : ℝ) := unitInterval.nonneg _
        have hpos0 : (0 : ℝ) < (G x0 : ℝ) := lt_of_le_of_ne hnn (Ne.symm hne')
        have hfc : Continuous (fun y : K.Y => clampI (1 - 2 * (G y : ℝ) / (G x0 : ℝ))) :=
          continuous_clampI.comp (continuous_const.sub
            ((continuous_const.mul (continuous_subtype_val.comp hGc)).div_const _))
        have hf0 : clampI (1 - 2 * (G x0 : ℝ) / (G x0 : ℝ)) = 0 := by
          rw [clampI_eq_zero_iff]
          have h2 : 2 * (G x0 : ℝ) / (G x0 : ℝ) = 2 := by field_simp
          linarith
        obtain ⟨x, hxA, hxf⟩ := hmeet _ hfc hf0
        have hgx : g x = 0 := hxA
        have hfx : (clampI (1 - 2 * (G (K.c x) : ℝ) / (G x0 : ℝ))) = 0 := hxf
        have h2 := (clampI_eq_zero_iff _).1 hfx
        have h0x : (G (K.c x) : ℝ) = 0 := by
          rw [hGx x, hgx]
          simp
        rw [h0x, mul_zero, zero_div] at h2
        linarith
      exact (hmem _).2 ⟨G, hGc, hG0, by ext x; simp [hGx x]⟩
    have hfilt : IsFilterIn (functionallyClosedFamily X) 𝓕 := by
      refine ⟨?_, ?_, ?_, ?_, ?_⟩
      · intro A hA
        obtain ⟨h, hc, h0, rfl⟩ := (hmem A).1 hA
        exact isFC_zero _ K.isEmbedding.continuous h hc
      · exact ⟨{x : X | (fun _ : K.Y => (0 : unitInterval)) (K.c x) = 0},
          (hmem _).2 ⟨fun _ => 0, continuous_const, rfl, rfl⟩⟩
      · intro hE
        obtain ⟨h, hc, h0, hEq⟩ := (hmem ∅).1 hE
        obtain ⟨x, hx⟩ := hzero h hc h0
        have hx' : x ∈ ({x : X | h (K.c x) = 0} : Set X) := hx
        rw [← hEq] at hx'
        exact hx'
      · intro A1 hA1 A2 hA2
        obtain ⟨h1, c1, z1, rfl⟩ := (hmem A1).1 hA1
        obtain ⟨h2, c2, z2, rfl⟩ := (hmem A2).1 hA2
        refine (hmem _).2 ⟨sumI h1 h2, continuous_sumI c1 c2, ?_, ?_⟩
        · exact (sumI_eq_zero_iff h1 h2 x0).2 ⟨z1, z2⟩
        · ext x
          simp only [mem_inter_iff, Set.mem_ofPred_eq, sumI_eq_zero_iff]
      · intro A hA A1 hA1 hsub
        obtain ⟨h, hc, h0, rfl⟩ := (hmem A).1 hA
        refine hdmem A1 hA1 ?_
        intro f hf f0
        obtain ⟨x, hx⟩ := hzero (sumI h f) (continuous_sumI hc hf)
          ((sumI_eq_zero_iff h f x0).2 ⟨h0, f0⟩)
        obtain ⟨hx1, hx2⟩ := (sumI_eq_zero_iff h f _).1 hx
        exact ⟨x, hsub hx1, hx2⟩
    have hmax : ∀ F' : Set (Set X), IsFilterIn (functionallyClosedFamily X) F' → 𝓕 ⊆ F' →
        F' = 𝓕 := by
      intro F' hF' hsub
      refine Set.Subset.antisymm ?_ hsub
      intro B hB
      have hBD : IsFunctionallyClosed B := hF'.subset hB
      apply hdmem B hBD
      intro h hc h0
      have hI : B ∩ {x : X | h (K.c x) = 0} ∈ F' :=
        hF'.inter_mem B hB _ (hsub ((hmem _).2 ⟨h, hc, h0, rfl⟩))
      by_contra hE
      rw [Set.not_nonempty_iff_eq_empty] at hE
      exact hF'.empty_notMem (hE ▸ hI)
    have hU : IsUltrafilterIn (functionallyClosedFamily X) 𝓕 := ⟨hfilt, hmax⟩
    have hne𝓕 : 𝓕.Nonempty :=
      ⟨{x : X | (fun _ : K.Y => (0 : unitInterval)) (K.c x) = 0},
        (hmem _).2 ⟨fun _ => 0, continuous_const, rfl, rfl⟩⟩
    have hCIP : HasCountableIntersectionPropertySet 𝓕 := by
      refine ⟨hne𝓕.to_subtype, ?_⟩
      intro S₀ hS₀
      by_cases hemp : S₀.Nonempty
      · obtain ⟨f, hf⟩ := hS₀.exists_eq_range hemp
        have hch : ∀ n : ℕ, ∃ h : K.Y → unitInterval, Continuous h ∧ h x0 = 0 ∧
            ((f n : 𝓕) : Set X) = {x : X | h (K.c x) = 0} := fun n => (hmem _).1 (f n).2
        choose hn hcont hn0 hnE using hch
        have hsum : ∀ y : K.Y, Summable (fun n : ℕ => (1 / 2 : ℝ) ^ n *
            ((hn n y : unitInterval) : ℝ)) := fun y =>
          summable_weighted _ (fun n => ⟨unitInterval.nonneg _, (hn n y).2.2⟩)
        obtain ⟨H, hH⟩ : ∃ H : K.Y → unitInterval, ∀ y, H y = clampI
            (∑' n : ℕ, (1 / 2 : ℝ) ^ n * ((hn n y : unitInterval) : ℝ)) :=
          ⟨fun y => clampI (∑' n : ℕ, (1 / 2 : ℝ) ^ n * ((hn n y : unitInterval) : ℝ)),
            fun y => rfl⟩
        have hHc : Continuous H := by
          have hfun : H = fun y => clampI
              (∑' n : ℕ, (1 / 2 : ℝ) ^ n * ((hn n y : unitInterval) : ℝ)) := funext hH
          rw [hfun]
          refine continuous_clampI.comp (continuous_tsum
            (fun n => continuous_const.mul (continuous_subtype_val.comp (hcont n)))
            summable_geometric_two ?_)
          intro n y
          show ‖(1 / 2 : ℝ) ^ n * ((hn n y : unitInterval) : ℝ)‖ ≤ (1 / 2 : ℝ) ^ n
          rw [Real.norm_of_nonneg (mul_nonneg (by positivity) (unitInterval.nonneg _))]
          exact mul_le_of_le_one_right (by positivity) (hn n y).2.2
        have hH0 : H x0 = 0 := by
          rw [hH, clampI_eq_zero_iff]
          have hz : ∀ n : ℕ, (1 / 2 : ℝ) ^ n * ((hn n x0 : unitInterval) : ℝ) = 0 := fun n => by
            rw [hn0 n]
            simp
          simp only [hz, tsum_zero, le_refl]
        obtain ⟨x, hx⟩ := hzero H hHc hH0
        rw [hf]
        refine ⟨x, ?_⟩
        rw [mem_iInter₂]
        rintro s ⟨n, rfl⟩
        show x ∈ ((f n : 𝓕) : Set X)
        rw [hnE n]
        have hx2 : clampI (∑' m : ℕ, (1 / 2 : ℝ) ^ m * ((hn m (K.c x) : unitInterval) : ℝ)) = 0 := by
          rw [← hH]
          exact hx
        have hS := (clampI_eq_zero_iff _).1 hx2
        have hterm : (1 / 2 : ℝ) ^ n * ((hn n (K.c x) : unitInterval) : ℝ) ≤
            ∑' m : ℕ, (1 / 2 : ℝ) ^ m * ((hn m (K.c x) : unitInterval) : ℝ) :=
          le_hasSum (hsum (K.c x)).hasSum n
            (fun j _ => mul_nonneg (by positivity) (unitInterval.nonneg _))
        have hz : (1 / 2 : ℝ) ^ n * ((hn n (K.c x) : unitInterval) : ℝ) = 0 :=
          le_antisymm (le_trans hterm hS)
            (mul_nonneg (by positivity) (unitInterval.nonneg _))
        have hv : ((hn n (K.c x) : unitInterval) : ℝ) = 0 :=
          (mul_eq_zero.1 hz).resolve_left (by positivity)
        show hn n (K.c x) = 0
        exact Subtype.ext hv
      · rw [Set.not_nonempty_iff_eq_empty] at hemp
        rw [hemp]
        obtain ⟨x, -⟩ := hzero (fun _ => 0) continuous_const rfl
        exact ⟨x, by simp⟩
    obtain ⟨p, hp⟩ := hyp 𝓕 hU hCIP
    have hne2 : x0 ≠ K.c p := fun e => hx0 ⟨p, e.symm⟩
    obtain ⟨φ, hφ0, hφ1, hφI⟩ := exists_continuous_zero_one_of_isClosed
      (isClosed_singleton (x := x0)) (isClosed_singleton (x := K.c p))
      (Set.disjoint_singleton.2 hne2)
    have hφIc : Continuous (fun y : K.Y => (⟨φ y, hφI y⟩ : unitInterval)) :=
      Continuous.subtype_mk φ.continuous _
    have hmemZ := (hmem _).2 ⟨fun y => ⟨φ y, hφI y⟩, hφIc,
      Subtype.ext (hφ0 (mem_singleton x0)), rfl⟩
    have hpmem := Set.mem_sInter.1 hp _ hmemZ
    have hpZ' : (fun y : K.Y => (⟨φ y, hφI y⟩ : unitInterval)) (K.c p) = 0 := hpmem
    have hφp : φ (K.c p) = 0 := congrArg Subtype.val hpZ'
    have h1 : φ (K.c p) = 1 := hφ1 (mem_singleton _)
    rw [hφp] at h1
    norm_num at h1

end Engelking
