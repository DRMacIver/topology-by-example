/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BernsteinNiemytzkiCorkscrew
public import TopologyByExample.Spaces.MillerAttachmentSpaces

/-!
# Rational Bernstein–Niemytzki corkscrews and Miller attachments (Rows 5 and 6)

Restricting the Niemytzki plane to the subspace `RatNiemytzki` consisting of the full real
`x`-axis together with all rational points `(q₁, q₂) ∈ ℚ × ℚ` with `q₂ > 0` yields a separable,
completely regular, Hausdorff, countably metacompact space whose upper half-plane is countable
and dense. Applying the alternating Bernstein double-Jones gluing along the same Bernstein
partition `H = axis '' bernstein` and `K = axis '' bernsteinᶜ` from `BernsteinNiemytzkiCorkscrew`
produces two **separable, totally disconnected, regular, countably metacompact** spaces:

* `RatNiemytzkiCorkscrew`: regular, non-functionally-Hausdorff;
* `DeletedRatNiemytzkiCorkscrew`: regular, functionally Hausdorff, non-completely-regular.

Attaching them via `MillerAttach hCH` clears under CH:

* **Row 5** (`MillerDeletedRatNiemytzki`): regular, functionally Hausdorff, not completely regular,
  biconnected, dispersion-free, totally path disconnected, countably metacompact;
* **Row 6** (`MillerRatNiemytzki`): regular, not functionally Hausdorff, not strongly connected,
  biconnected, dispersion-free, totally path disconnected, countably metacompact.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Filter Topology TopologicalSpace Cardinal
open scoped unitInterval

namespace TopologyByExample.S2MillerRefinements

/-! ### The rational-upper-half-plane Niemytzki subspace -/

/-- The subset of the Niemytzki plane consisting of the full `x`-axis and all rational points in
the open upper half-plane. -/
def ratNiemytzkiSet : Set Niemytzki :=
  {p : Niemytzki | p.toPlane.2 = 0 ∨ ∃ q₁ q₂ : ℚ, p.toPlane.1 = q₁ ∧ p.toPlane.2 = q₂}

/-- The rational-upper-half-plane Niemytzki subspace. -/
abbrev RatNiemytzki : Type := ratNiemytzkiSet

namespace RatNiemytzki

/-- Embed a real number `x` as an `x`-axis point of `RatNiemytzki`. -/
def axisPt (x : ℝ) : RatNiemytzki :=
  ⟨Niemytzki.axisPt x, Or.inl (by simp only [Niemytzki.toPlane_axisPt])⟩

instance : Nonempty RatNiemytzki := ⟨axisPt 0⟩

@[simp]
theorem toPlane_axisPt (x : ℝ) : (axisPt x).val.toPlane = (x, 0) :=
  Niemytzki.toPlane_axisPt x

/-- Embed a rational pair `(q₁, q₂)` with `0 < q₂` into `RatNiemytzki`. -/
def ratPt (q₁ q₂ : ℚ) (hq : (0 : ℚ) < q₂) : RatNiemytzki :=
  ⟨Niemytzki.ofPlane ((q₁ : ℝ), (q₂ : ℝ)), Or.inr ⟨q₁, q₂, by
    have hq' : (0 : ℝ) ≤ (q₂ : ℝ) := by exact_mod_cast hq.le
    rw [Niemytzki.toPlane_ofPlane (q := ((q₁ : ℝ), (q₂ : ℝ))) hq']
    exact ⟨rfl, rfl⟩⟩⟩

theorem toPlane_ratPt (q₁ q₂ : ℚ) (hq : (0 : ℚ) < q₂) :
    (ratPt q₁ q₂ hq).val.toPlane = ((q₁ : ℝ), (q₂ : ℝ)) := by
  have hq' : (0 : ℝ) ≤ (q₂ : ℝ) := by exact_mod_cast hq.le
  exact Niemytzki.toPlane_ofPlane (q := ((q₁ : ℝ), (q₂ : ℝ))) hq'

theorem axisPt_injective : Function.Injective axisPt := fun _ _ h ↦
  BernsteinNiemytzkiCorkscrew.axisPt_injective (congrArg Subtype.val h)

theorem isClosed_axisPt_image (A : Set ℝ) : IsClosed (axisPt '' A) := by
  have heq : axisPt '' A = Subtype.val ⁻¹' (Niemytzki.axisPt '' A) := by
    ext ⟨p, hp⟩
    simp only [mem_image, mem_preimage, axisPt]
    constructor
    · rintro ⟨x, hx, h⟩
      exact ⟨x, hx, congrArg Subtype.val h⟩
    · rintro ⟨x, hx, h⟩
      exact ⟨x, hx, Subtype.ext h⟩
  rw [heq]
  exact (BernsteinNiemytzkiCorkscrew.isClosed_axisPt_image A).preimage continuous_subtypeVal

/-- The countable set of upper rational points in `RatNiemytzki`. -/
def upperRat : Set RatNiemytzki :=
  {p : RatNiemytzki | 0 < p.val.toPlane.2}

theorem countable_upperRat : upperRat.Countable := by
  let f : upperRat → ℚ × ℚ := fun p ↦ by
    classical
    have hex : ∃ q₁ q₂ : ℚ, p.val.val.toPlane.1 = q₁ ∧ p.val.val.toPlane.2 = q₂ :=
      p.val.property.resolve_left (ne_of_gt p.property)
    exact (hex.choose, hex.choose_spec.choose)
  have hf : Function.Injective f := by
    intro a b hab
    classical
    have ha : ∃ q₁ q₂ : ℚ, a.val.val.toPlane.1 = q₁ ∧ a.val.val.toPlane.2 = q₂ :=
      a.val.property.resolve_left (ne_of_gt a.property)
    have hb : ∃ q₁ q₂ : ℚ, b.val.val.toPlane.1 = q₁ ∧ b.val.val.toPlane.2 = q₂ :=
      b.val.property.resolve_left (ne_of_gt b.property)
    have h1 : ha.choose = hb.choose := congrArg Prod.fst hab
    have h2 : ha.choose_spec.choose = hb.choose_spec.choose := congrArg Prod.snd hab
    apply Subtype.ext
    apply Subtype.ext
    apply Niemytzki.toPlane_injective
    apply Prod.ext
    · rw [ha.choose_spec.choose_spec.1, hb.choose_spec.choose_spec.1, h1]
    · rw [ha.choose_spec.choose_spec.2, hb.choose_spec.choose_spec.2, h2]
  have : Countable upperRat := Function.Injective.countable hf
  exact Set.to_countable upperRat

theorem dense_upperRat : Dense upperRat := by
  refine dense_iff_inter_open.mpr fun U hU ⟨p, hpU⟩ ↦ ?_
  obtain ⟨V, hVo, hVeq⟩ := isOpen_induced_iff.mp hU
  have hpV : p.val ∈ V := by
    have : p ∈ Subtype.val ⁻¹' V := hVeq.symm ▸ hpU
    exact this
  by_cases h0 : p.val.toPlane.2 = 0
  · obtain ⟨x, hx⟩ : ∃ x, p.val = Niemytzki.axisPt x := ⟨_, Niemytzki.eq_axisPt h0⟩
    rw [hx] at hpV
    obtain ⟨r, hr, hrsub⟩ := (Niemytzki.hasBasis_nhds_axisPt x).mem_iff.mp (hVo.mem_nhds hpV)
    obtain ⟨q₂, hq₂0, hq₂r⟩ := exists_rat_btwn (show (0 : ℝ) < r by exact hr)
    have hq₂pos : (0 : ℚ) < q₂ := by exact_mod_cast hq₂0
    let δ : ℝ := min 1 ((q₂ : ℝ) * r / 2)
    have hδ : 0 < δ := lt_min zero_lt_one (by positivity)
    obtain ⟨q₁, hq₁lo, hq₁hi⟩ := exists_rat_btwn (show x - δ < x + δ by linarith)
    have hdisc : (ratPt q₁ q₂ hq₂pos).val ∈ Niemytzki.disc x r := by
      change ((ratPt q₁ q₂ hq₂pos).val.toPlane.1 - x) ^ 2 +
        (ratPt q₁ q₂ hq₂pos).val.toPlane.2 ^ 2 < 2 * r * (ratPt q₁ q₂ hq₂pos).val.toPlane.2
      rw [toPlane_ratPt]
      have habs : |(q₁ : ℝ) - x| < δ := abs_lt.mpr ⟨by linarith, by linarith⟩
      have habs1 : |(q₁ : ℝ) - x| ≤ 1 := habs.le.trans (min_le_left _ _)
      have habs2 : |(q₁ : ℝ) - x| < (q₂ : ℝ) * r / 2 := habs.trans_le (min_le_right _ _)
      have hsq : ((q₁ : ℝ) - x) ^ 2 < (q₂ : ℝ) * r := by
        rw [← sq_abs]
        have hnn : 0 ≤ |(q₁ : ℝ) - x| := abs_nonneg _
        nlinarith [mul_le_mul_of_nonneg_left habs1 hnn]
      nlinarith
    have hmemU : ratPt q₁ q₂ hq₂pos ∈ U := (Set.ext_iff.mp hVeq _).mp (hrsub (Or.inr hdisc))
    have hmemRat : ratPt q₁ q₂ hq₂pos ∈ upperRat := by
      change 0 < (ratPt q₁ q₂ hq₂pos).val.toPlane.2
      rw [toPlane_ratPt]
      exact hq₂0
    exact ⟨ratPt q₁ q₂ hq₂pos, hmemU, hmemRat⟩
  · have hpos : 0 < p.val.toPlane.2 := lt_of_le_of_ne p.val.snd_nonneg (Ne.symm h0)
    have hmemRat : p ∈ upperRat := hpos
    exact ⟨p, hpU, hmemRat⟩

instance instSeparableSpace : SeparableSpace RatNiemytzki :=
  ⟨⟨upperRat, countable_upperRat, dense_upperRat⟩⟩

/-- `RatNiemytzki` is countably metacompact: its `x`-axis is closed and discrete, and its
complement `upperRat` is countable. -/
theorem countablyMetacompactSpace : CountablyMetacompactSpace RatNiemytzki := by
  classical
  refine ⟨fun U hUc hUo hU ↦ ?_⟩
  rcases U.eq_empty_or_nonempty with rfl | hUne
  · exfalso
    have h := hU ▸ mem_univ (axisPt 0)
    simp only [sUnion_empty, mem_empty_iff_false] at h
  obtain ⟨u, hu⟩ := hUc.exists_eq_range hUne
  have hu_mem (n : ℕ) : u n ∈ U := hu ▸ mem_range_self n
  have hu_open (n : ℕ) : IsOpen (u n) := hUo _ (hu_mem n)
  let A : Set RatNiemytzki := {p | p.val.toPlane.2 = 0}
  have hA_cl : IsClosed A := by
    have heq : A = Subtype.val ⁻¹' Niemytzki.axis := by ext p; rfl
    rw [heq]
    exact Niemytzki.isClosed_axis.preimage continuous_subtypeVal
  have hAx_open (x : ℝ) :
      ∃ W : Set RatNiemytzki, IsOpen W ∧ axisPt x ∈ W ∧ W ∩ A = {axisPt x} := by
    let W : Set RatNiemytzki := Subtype.val ⁻¹' (insert (Niemytzki.axisPt x) (Niemytzki.disc x 1))
    have hWo : IsOpen W :=
      (Niemytzki.isOpen_insert_disc x one_pos).preimage continuous_subtypeVal
    refine ⟨W, hWo, Or.inl rfl, ?_⟩
    ext p
    simp only [mem_inter_iff, mem_preimage, mem_insert_iff, mem_singleton_iff, W, A]
    constructor
    · rintro ⟨h1 | h2, hp0⟩
      · exact Subtype.ext h1
      · exact (Niemytzki.notMem_disc_of_mem_axis hp0 h2).elim
    · rintro rfl
      exact ⟨Or.inl rfl, by simp only [mem_ofPred_eq, toPlane_axisPt]⟩
  -- For each `x : ℝ`, pick the first `n` with `axisPt x ∈ u n`.
  have hfirst (x : ℝ) : ∃ n : ℕ, axisPt x ∈ u n := by
    obtain ⟨s, hsU, hxs⟩ := mem_sUnion.mp (hU ▸ mem_univ (axisPt x))
    rw [hu] at hsU
    obtain ⟨n, rfl⟩ := hsU
    exact ⟨n, hxs⟩
  let idx (x : ℝ) : ℕ := Nat.find (hfirst x)
  have hidx_mem (x : ℝ) : axisPt x ∈ u (idx x) := Nat.find_spec (hfirst x)
  let slab (n : ℕ) : Set RatNiemytzki :=
    {p | p.val.toPlane.2 < 1 / ((n : ℝ) + 1)}
  have hslab_open (n : ℕ) : IsOpen (slab n) :=
    isOpen_Iio.preimage
      ((continuous_snd.comp Niemytzki.continuous_toPlane).comp continuous_subtypeVal)
  let G (n : ℕ) : Set RatNiemytzki :=
    ⋃ (x : ℝ) (_ : idx x = n), (u n ∩ (hAx_open x).choose) ∩ slab n
  have hGo (n : ℕ) : IsOpen (G n) :=
    isOpen_iUnion fun x ↦ isOpen_iUnion fun _ ↦
      ((hu_open n).inter (hAx_open x).choose_spec.1).inter (hslab_open n)
  have hGsub (n : ℕ) : G n ⊆ u n :=
    iUnion₂_subset fun _ _ ↦ inter_subset_left.trans inter_subset_left
  -- Cover `upperRat` (open, countable, T₁) using `countablyMetacompactSpace_of_countable_t1`.
  have hupper_open : IsOpen upperRat := by
    have heq : upperRat = Subtype.val ⁻¹' Niemytzki.axisᶜ := by
      ext p
      change 0 < p.val.toPlane.2 ↔ p.val.toPlane.2 ≠ 0
      exact ⟨ne_of_gt, fun h ↦ lt_of_le_of_ne p.val.snd_nonneg (Ne.symm h)⟩
    rw [heq]
    exact Niemytzki.isClosed_axis.isOpen_compl.preimage continuous_subtypeVal
  have : Countable upperRat := countable_upperRat.to_subtype
  have : CountablyMetacompactSpace upperRat := countablyMetacompactSpace_of_countable_t1
  obtain ⟨V, hVo, hVcov, hVfin, hVref⟩ :=
    CountablyMetacompactSpace.pointFinite_refinement
      ((fun s ↦ (Subtype.val : upperRat → RatNiemytzki) ⁻¹' s) '' U) (hUc.image _)
      (by rintro _ ⟨s, hs, rfl⟩; exact (hUo s hs).preimage continuous_subtypeVal)
      (eq_univ_of_forall fun p ↦ by
        obtain ⟨s, hs, hp⟩ := mem_sUnion.mp (hU ▸ mem_univ p.val)
        exact mem_sUnion.mpr ⟨Subtype.val ⁻¹' s, mem_image_of_mem _ hs, hp⟩)
  let ℱ : Set (Set RatNiemytzki) :=
    range G ∪ (fun v ↦ (Subtype.val : upperRat → RatNiemytzki) '' v) '' V
  refine ⟨ℱ, ?_, ?_, ?_, ?_⟩
  · rintro s (⟨n, rfl⟩ | ⟨v, hv, rfl⟩)
    · exact hGo n
    · exact hupper_open.isOpenEmbedding_subtypeVal.isOpenMap v (hVo v hv)
  · apply eq_univ_of_forall
    intro p
    by_cases h0 : p.val.toPlane.2 = 0
    · obtain ⟨x, hx⟩ : ∃ x, p.val = Niemytzki.axisPt x := ⟨_, Niemytzki.eq_axisPt h0⟩
      have hpeq : p = axisPt x := Subtype.ext hx
      rw [hpeq]
      refine mem_sUnion.mpr ⟨G (idx x), Or.inl (mem_range_self _),
        mem_iUnion₂.mpr ⟨x, rfl, ⟨hidx_mem x, (hAx_open x).choose_spec.2.1⟩, ?_⟩⟩
      change (axisPt x).val.toPlane.2 < 1 / ((idx x : ℝ) + 1)
      rw [toPlane_axisPt]
      positivity
    · have hpup : p ∈ upperRat := lt_of_le_of_ne p.val.snd_nonneg (Ne.symm h0)
      obtain ⟨v, hvV, hpv⟩ := mem_sUnion.mp (hVcov ▸ mem_univ (⟨p, hpup⟩ : upperRat))
      exact mem_sUnion.mpr ⟨Subtype.val '' v, Or.inr ⟨v, hvV, rfl⟩, ⟨⟨p, hpup⟩, hpv, rfl⟩⟩
  · intro p
    apply Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
    by_cases h0 : p.val.toPlane.2 = 0
    · obtain ⟨x, hx⟩ : ∃ x, p.val = Niemytzki.axisPt x := ⟨_, Niemytzki.eq_axisPt h0⟩
      have hpeq : p = axisPt x := Subtype.ext hx
      rw [hpeq]
      have hsub : Subtype.val '' {s : ℱ | axisPt x ∈ (s : Set RatNiemytzki)} ⊆ {G (idx x)} := by
        rintro _ ⟨⟨s, hsF⟩, hxs, rfl⟩
        change axisPt x ∈ s at hxs
        rcases hsF with ⟨n, rfl⟩ | ⟨v, -, rfl⟩
        · obtain ⟨y, rfl, ⟨-, hyW⟩, -⟩ := mem_iUnion₂.mp hxs
          have hy_eq : axisPt x = axisPt y := by
            have hmem : axisPt x ∈ (hAx_open y).choose ∩ A :=
              ⟨hyW, by simp only [mem_ofPred_eq, toPlane_axisPt, A]⟩
            rw [(hAx_open y).choose_spec.2.2] at hmem
            exact hmem
          have hxy : x = y := axisPt_injective hy_eq
          rw [hxy]
          rfl
        · rcases hxs with ⟨q, -, hq⟩
          have hq0 : q.val.val.toPlane.2 = 0 := by
            rw [hq, toPlane_axisPt]
          exact (ne_of_gt q.property hq0).elim
      exact (Set.finite_singleton _).subset hsub
    · have hpup : p ∈ upperRat := lt_of_le_of_ne p.val.snd_nonneg (Ne.symm h0)
      obtain ⟨N, hN⟩ := exists_nat_one_div_lt (show 0 < p.val.toPlane.2 from hpup)
      have hsub : Subtype.val '' {s : ℱ | p ∈ (s : Set RatNiemytzki)} ⊆
          (G '' (Finset.range N : Set ℕ)) ∪
            (fun v : V ↦ (Subtype.val : upperRat → RatNiemytzki) '' (v : Set upperRat)) ''
              {v : V | (⟨p, hpup⟩ : upperRat) ∈ (v : Set upperRat)} := by
        rintro _ ⟨⟨s, hsF⟩, hps, rfl⟩
        rcases hsF with ⟨n, rfl⟩ | ⟨v, hvV, rfl⟩
        · left
          obtain ⟨x, -, -, hpslab⟩ := mem_iUnion₂.mp hps
          refine ⟨n, Finset.mem_range.mpr ?_, rfl⟩
          by_contra hge
          have hle : (1 : ℝ) / ((n : ℝ) + 1) ≤ 1 / ((N : ℝ) + 1) := by
            apply one_div_le_one_div_of_le (by positivity)
            have : (N : ℝ) ≤ (n : ℝ) := by exact_mod_cast not_lt.mp hge
            linarith
          have hlt : p.val.toPlane.2 < 1 / ((n : ℝ) + 1) := hpslab
          linarith
        · right
          obtain ⟨q, hqv, hqp⟩ := hps
          have hqeq : q = ⟨p, hpup⟩ := Subtype.ext hqp
          exact ⟨⟨v, hvV⟩, hqeq ▸ hqv, rfl⟩
      exact (((Finset.finite_toSet _).image G).union ((hVfin ⟨p, hpup⟩).image _)).subset hsub
  · rintro s (⟨n, rfl⟩ | ⟨v, hvV, rfl⟩)
    · exact ⟨u n, hu_mem n, hGsub n⟩
    · obtain ⟨_, ⟨u₀, hu₀, rfl⟩, hvu⟩ := hVref v hvV
      exact ⟨u₀, hu₀, image_subset_iff.mpr hvu⟩

/-- Rational-upper-half-plane Niemytzki Baire propagation: exact analogue of
`BernsteinNiemytzkiCorkscrew.exists_dense_open_iInter_le` on `RatNiemytzki`. -/
theorem exists_dense_open_iInter_le (g : C(RatNiemytzki, ℝ)) (a : ℝ) {S : Set ℝ} (hS : Dense S)
    (hSa : ∀ x ∈ S, g (axisPt x) ≤ a) :
    ∃ U : ℕ → Set ℝ, (∀ k, IsOpen (U k) ∧ Dense (U k)) ∧
      (⋂ k, U k) ⊆ {x : ℝ | g (axisPt x) ≤ a} := by
  let E (m k : ℕ) : Set ℝ :=
    {x : ℝ | ∀ p : RatNiemytzki, p.val ∈ Niemytzki.disc x (1 / ((k : ℝ) + 1)) →
      a + 1 / ((m : ℝ) + 1) < g p}
  have hcover : ∀ x : ℝ, a < g (axisPt x) → ∃ m k, x ∈ E m k := by
    intro x hx
    obtain ⟨m, hm⟩ := exists_nat_one_div_lt (sub_pos.mpr hx)
    have hga : a + 1 / ((m : ℝ) + 1) < g (axisPt x) := by linarith
    have hopen : IsOpen (g ⁻¹' Ioi (a + 1 / ((m : ℝ) + 1))) := isOpen_Ioi.preimage g.continuous
    obtain ⟨V, hVo, hVeq⟩ := isOpen_induced_iff.mp hopen
    have hxV : Niemytzki.axisPt x ∈ V := by
      have : axisPt x ∈ Subtype.val ⁻¹' V := hVeq.symm ▸ hga
      exact this
    obtain ⟨r, hr, hrsub⟩ := (Niemytzki.hasBasis_nhds_axisPt x).mem_iff.mp (hVo.mem_nhds hxV)
    obtain ⟨k, hk⟩ := exists_nat_one_div_lt hr
    refine ⟨m, k, fun p hp ↦ ?_⟩
    have hpV : p.val ∈ V := hrsub (Or.inr (Niemytzki.disc_mono hk.le hp))
    exact (Set.ext_iff.mp hVeq p).mp hpV
  have hdense (m k : ℕ) : Dense (closure (E m k))ᶜ := by
    rw [← interior_eq_empty_iff_dense_compl]
    apply eq_empty_of_forall_notMem
    intro x₀ hx₀
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp isOpen_interior x₀ hx₀
    let u := x₀ - ε
    let v := x₀ + ε
    have huv_sub : Ioo u v ⊆ closure (E m k) := by
      intro x hx
      refine interior_subset (hball ?_)
      rw [Metric.mem_ball, Real.dist_eq, abs_lt]
      exact ⟨by linarith [hx.1, show u = x₀ - ε from rfl],
        by linarith [hx.2, show v = x₀ + ε from rfl]⟩
    let u' := (2 * u + v) / 3
    let v' := (u + 2 * v) / 3
    have hu_lt : u < u' := by dsimp only [u', u, v]; linarith
    have hv_lt : v' < v := by dsimp only [v', u, v]; linarith
    have hu'v' : u' < v' := by dsimp only [u', v', u, v]; linarith
    let r : ℝ := 1 / ((k : ℝ) + 1)
    have hr : 0 < r := by dsimp only [r]; positivity
    have hstrip : ∀ p : RatNiemytzki, p.val.toPlane.1 ∈ Ioo u' v' →
        0 < p.val.toPlane.2 → p.val.toPlane.2 < r → a + 1 / ((m : ℝ) + 1) < g p := by
      intro p hpx hpy0 hpyr
      have hpx_uv : p.val.toPlane.1 ∈ Ioo u v :=
        ⟨hu_lt.trans hpx.1, hpx.2.trans hv_lt⟩
      let δ := min (min (p.val.toPlane.1 - u) (v - p.val.toPlane.1))
        (min 1 (r * p.val.toPlane.2 / 2))
      have hδ : 0 < δ := lt_min (lt_min (sub_pos.mpr hpx_uv.1) (sub_pos.mpr hpx_uv.2))
        (lt_min zero_lt_one (by positivity))
      obtain ⟨x, hxE, hxd⟩ := Metric.mem_closure_iff.mp (huv_sub hpx_uv) δ hδ
      rw [Real.dist_eq] at hxd
      have habs1 : |p.val.toPlane.1 - x| ≤ 1 :=
        hxd.le.trans ((min_le_right _ _).trans (min_le_left _ _))
      have habs2 : |p.val.toPlane.1 - x| < r * p.val.toPlane.2 / 2 :=
        hxd.trans_le ((min_le_right _ _).trans (min_le_right _ _))
      have hsq : (p.val.toPlane.1 - x) ^ 2 < r * p.val.toPlane.2 := by
        rw [← sq_abs]
        have hnn : 0 ≤ |p.val.toPlane.1 - x| := abs_nonneg _
        nlinarith [mul_le_mul_of_nonneg_left habs1 hnn]
      have hdisc : p.val ∈ Niemytzki.disc x r := by
        change (p.val.toPlane.1 - x) ^ 2 + p.val.toPlane.2 ^ 2 < 2 * r * p.val.toPlane.2
        nlinarith
      exact hxE p hdisc
    obtain ⟨s, hsI, hsS⟩ := hS.inter_open_nonempty (Ioo u' v') isOpen_Ioo
      ⟨(u' + v') / 2, by linarith, by linarith⟩
    have hgs : g (axisPt s) < a + 1 / ((m : ℝ) + 1) := by
      have : (0 : ℝ) < 1 / ((m : ℝ) + 1) := by positivity
      linarith [hSa s hsS]
    have hopen : IsOpen (g ⁻¹' Iio (a + 1 / ((m : ℝ) + 1))) := isOpen_Iio.preimage g.continuous
    obtain ⟨V, hVo, hVeq⟩ := isOpen_induced_iff.mp hopen
    have hsV : Niemytzki.axisPt s ∈ V := by
      have : axisPt s ∈ Subtype.val ⁻¹' V := hVeq.symm ▸ hgs
      exact this
    obtain ⟨ρ, hρ, hρsub⟩ := (Niemytzki.hasBasis_nhds_axisPt s).mem_iff.mp (hVo.mem_nhds hsV)
    obtain ⟨q₂, hq₂0, hq₂t⟩ := exists_rat_btwn (show (0 : ℝ) < min (r / 2) ρ by
      exact lt_min (half_pos hr) hρ)
    have hq₂pos : (0 : ℚ) < q₂ := by exact_mod_cast hq₂0
    have hq₂r : (q₂ : ℝ) < r := hq₂t.trans_le ((min_le_left _ _).trans (half_le_self hr.le))
    have hq₂ρ : (q₂ : ℝ) < ρ := hq₂t.trans_le (min_le_right _ _)
    let η : ℝ := min (min (s - u') (v' - s)) (min 1 ((q₂ : ℝ) * ρ / 2))
    have hη : 0 < η := lt_min (lt_min (sub_pos.mpr hsI.1) (sub_pos.mpr hsI.2))
      (lt_min zero_lt_one (by positivity))
    obtain ⟨q₁, hq₁lo, hq₁hi⟩ := exists_rat_btwn (show s - η < s + η by linarith)
    let p : RatNiemytzki := ratPt q₁ q₂ hq₂pos
    have hq₁_uv : (q₁ : ℝ) ∈ Ioo u' v' := by
      have h1 : η ≤ s - u' := (min_le_left _ _).trans (min_le_left _ _)
      have h2 : η ≤ v' - s := (min_le_left _ _).trans (min_le_right _ _)
      exact ⟨by linarith, by linarith⟩
    have hgt : a + 1 / ((m : ℝ) + 1) < g p := by
      apply hstrip p
      · simpa [p, toPlane_ratPt] using hq₁_uv
      · simpa [p, toPlane_ratPt] using hq₂0
      · simpa [p, toPlane_ratPt] using hq₂r
    have hdisc : p.val ∈ Niemytzki.disc s ρ := by
      change (p.val.toPlane.1 - s) ^ 2 + p.val.toPlane.2 ^ 2 < 2 * ρ * p.val.toPlane.2
      rw [toPlane_ratPt]
      have habs : |(q₁ : ℝ) - s| < η := abs_lt.mpr ⟨by linarith, by linarith⟩
      have habs1 : |(q₁ : ℝ) - s| ≤ 1 := habs.le.trans ((min_le_right _ _).trans (min_le_left _ _))
      have habs2 : |(q₁ : ℝ) - s| < (q₂ : ℝ) * ρ / 2 :=
        habs.trans_le ((min_le_right _ _).trans (min_le_right _ _))
      have hsq : ((q₁ : ℝ) - s) ^ 2 < (q₂ : ℝ) * ρ := by
        rw [← sq_abs]
        have hnn : 0 ≤ |(q₁ : ℝ) - s| := abs_nonneg _
        nlinarith [mul_le_mul_of_nonneg_left habs1 hnn]
      nlinarith
    have hlt : g p < a + 1 / ((m : ℝ) + 1) := (Set.ext_iff.mp hVeq p).mp (hρsub (Or.inr hdisc))
    linarith
  refine ⟨fun n ↦ (closure (E (Nat.unpair n).1 (Nat.unpair n).2))ᶜ,
    fun n ↦ ⟨isClosed_closure.isOpen_compl, hdense _ _⟩, fun x hx ↦ ?_⟩
  by_contra hlt
  have hgt : a < g (axisPt x) := not_le.mp hlt
  obtain ⟨m, k, hmk⟩ := hcover x hgt
  have hmem := mem_iInter.mp hx (Nat.pair m k)
  rw [Nat.unpair_pair] at hmem
  exact hmem (subset_closure hmk)

end RatNiemytzki

/-! ### The rational Bernstein–Niemytzki corkscrew and its deleted variant -/

/-- Alternating Bernstein gluing data on `RatNiemytzki`. -/
def ratNiemytzkiGluing : DoubleJones.Data RatNiemytzki where
  H := RatNiemytzki.axisPt '' BernsteinNiemytzkiCorkscrew.bernstein
  K := RatNiemytzki.axisPt '' BernsteinNiemytzkiCorkscrew.bernsteinᶜ
  closedH := RatNiemytzki.isClosed_axisPt_image BernsteinNiemytzkiCorkscrew.bernstein
  closedK := RatNiemytzki.isClosed_axisPt_image BernsteinNiemytzkiCorkscrew.bernsteinᶜ
  disjoint := disjoint_left.mpr fun _ ⟨_, hx, hpx⟩ ⟨_, hy, hpy⟩ ↦
    hy (RatNiemytzki.axisPt_injective (hpy.trans hpx.symm) ▸ hx)

/-- The rational Bernstein–Niemytzki corkscrew (both ideal ends): separable, totally disconnected,
regular, countably metacompact, and not functionally Hausdorff. -/
abbrev RatNiemytzkiCorkscrew : Type := DoubleJones.Space ratNiemytzkiGluing

/-- The deleted rational Bernstein–Niemytzki corkscrew (lower ideal end removed): separable,
totally disconnected, regular, functionally Hausdorff, countably metacompact, and not completely
regular. -/
abbrev DeletedRatNiemytzkiCorkscrew : Type :=
  DoubleJones.Data.DeletedSpace ratNiemytzkiGluing

namespace RatNiemytzkiCorkscrew

private theorem ideal_values_le (f : C(RatNiemytzkiCorkscrew, ℝ)) : f .pos ≤ f .neg := by
  by_contra hlt
  have hgt : f .neg < f .pos := not_le.mp hlt
  let c : ℝ := (f .neg + f .pos) / 2
  have hneg : f .neg < c := by dsimp only [c]; linarith
  have hpos : c < f .pos := by dsimp only [c]; linarith
  obtain ⟨N₁, hN₁⟩ := (ratNiemytzkiGluing.isOpen_iff.mp (isOpen_Iio.preimage f.continuous)).2.1 hneg
  obtain ⟨N₂, hN₂⟩ := (ratNiemytzkiGluing.isOpen_iff.mp (isOpen_Ioi.preimage f.continuous)).2.2 hpos
  have hind : ∀ k : ℕ, ∃ U : ℕ → Set ℝ, (∀ j, IsOpen (U j) ∧ Dense (U j)) ∧
      (⋂ j, U j) ⊆ {x : ℝ | f (ratNiemytzkiGluing.chart (N₁ + k) (RatNiemytzki.axisPt x)) ≤ c} := by
    intro k
    induction k with
    | zero =>
      refine ⟨fun _ ↦ Set.univ, fun _ ↦ ⟨isOpen_univ, dense_univ⟩, fun x _ ↦ ?_⟩
      simpa only [CharP.cast_eq_zero, add_zero,
          mem_ofPred_eq] using (hN₁ N₁ le_rfl (RatNiemytzki.axisPt x)).le
    | succ k ih =>
      obtain ⟨U, hU, hUsub⟩ := ih
      let g : C(RatNiemytzki, ℝ) :=
        ⟨fun p ↦ f (ratNiemytzkiGluing.chart (N₁ + ((k + 1 : ℕ) : ℤ)) p),
          f.continuous.comp (ratNiemytzkiGluing.continuous_chart _)⟩
      have hsucc : N₁ + ((k + 1 : ℕ) : ℤ) = (N₁ + k) + 1 := by omega
      by_cases hp : (N₁ + (k : ℤ)) % 2 = 0
      · refine RatNiemytzki.exists_dense_open_iInter_le g c
          (BernsteinNiemytzkiCorkscrew.dense_inter_bernstein hU) fun x ⟨hxU, hxB⟩ ↦ ?_
        change f (ratNiemytzkiGluing.chart (N₁ + ((k + 1 : ℕ) : ℤ)) (RatNiemytzki.axisPt x)) ≤ c
        rw [hsucc, ← ratNiemytzkiGluing.chart_add_one_of_even hp ⟨x, hxB, rfl⟩]
        exact hUsub hxU
      · refine RatNiemytzki.exists_dense_open_iInter_le g c
          (BernsteinNiemytzkiCorkscrew.dense_inter_compl_bernstein hU) fun x ⟨hxU, hxB⟩ ↦ ?_
        change f (ratNiemytzkiGluing.chart (N₁ + ((k + 1 : ℕ) : ℤ)) (RatNiemytzki.axisPt x)) ≤ c
        rw [hsucc, ← ratNiemytzkiGluing.chart_add_one_of_odd hp ⟨x, hxB, rfl⟩]
        exact hUsub hxU
  let k : ℕ := Int.toNat (N₂ - N₁)
  have hk : N₂ ≤ N₁ + k := by omega
  obtain ⟨U, hU, hUsub⟩ := hind k
  obtain ⟨x, hxU, -⟩ := (BernsteinNiemytzkiCorkscrew.dense_inter_bernstein hU).nonempty
  have hle : f (ratNiemytzkiGluing.chart (N₁ + k) (RatNiemytzki.axisPt x)) ≤ c := hUsub hxU
  have hgt2 : c < f (ratNiemytzkiGluing.chart (N₁ + k) (RatNiemytzki.axisPt x)) := hN₂ _ hk _
  linarith

/-- Every continuous real-valued function takes the same value at both ideal ends. -/
theorem ideal_values_eq (f : C(RatNiemytzkiCorkscrew, ℝ)) : f .neg = f .pos := by
  have h1 := ideal_values_le f
  have h2 := ideal_values_le ⟨fun x ↦ -f x, f.continuous.neg⟩
  change -f .pos ≤ -f .neg at h2
  linarith

/-- Every continuous `[0, 1]`-valued function takes the same value at both ideal ends. -/
theorem ideal_values_eq_unitInterval (f : C(RatNiemytzkiCorkscrew, unitInterval)) :
    f .neg = f .pos :=
  Subtype.ext (ideal_values_eq ⟨fun x ↦ (f x : ℝ), continuous_subtypeVal.comp f.continuous⟩)

/-- `RatNiemytzkiCorkscrew` is not functionally Hausdorff. -/
theorem not_functionallyHausdorffSpace : ¬FunctionallyHausdorffSpace RatNiemytzkiCorkscrew := by
  intro h
  obtain ⟨f, hf⟩ := functionallyHausdorffSpace_iff_real.mp h .neg .pos (by intro h; cases h)
  exact hf (ideal_values_eq f)

/-- `RatNiemytzkiCorkscrew` is separable: the images of `upperRat` across all integer levels form
a countable dense set. -/
theorem dense_upperRat_union :
    Dense (⋃ n : ℤ, ratNiemytzkiGluing.chart n '' RatNiemytzki.upperRat) := by
  refine dense_iff_inter_open.mpr fun U hU ⟨w, hwU⟩ ↦ ?_
  cases w with
  | point k p =>
    obtain ⟨r, hr⟩ := ratNiemytzkiGluing.surjective_quotient (.point k p)
    cases r with
    | neg => cases hr
    | pos => cases hr
    | layer j q =>
      have hpre : IsOpen (ratNiemytzkiGluing.chart j ⁻¹' U) :=
        hU.preimage (ratNiemytzkiGluing.continuous_chart j)
      have hqU : q ∈ ratNiemytzkiGluing.chart j ⁻¹' U := by
        change ratNiemytzkiGluing.chart j q ∈ U
        have hch : ratNiemytzkiGluing.chart j q = DoubleJones.Space.point k p := hr
        rwa [hch]
      obtain ⟨q', hq'U, hq'Rat⟩ :=
        RatNiemytzki.dense_upperRat.inter_open_nonempty _ hpre ⟨q, hqU⟩
      exact ⟨ratNiemytzkiGluing.chart j q', hq'U, mem_iUnion.mpr ⟨j, q', hq'Rat, rfl⟩⟩
  | neg =>
    obtain ⟨N, hN⟩ := (ratNiemytzkiGluing.isOpen_iff.mp hU).2.1 hwU
    obtain ⟨q, hqRat⟩ := RatNiemytzki.dense_upperRat.nonempty
    exact ⟨ratNiemytzkiGluing.chart N q, hN N le_rfl q, mem_iUnion.mpr ⟨N, q, hqRat, rfl⟩⟩
  | pos =>
    obtain ⟨N, hN⟩ := (ratNiemytzkiGluing.isOpen_iff.mp hU).2.2 hwU
    obtain ⟨q, hqRat⟩ := RatNiemytzki.dense_upperRat.nonempty
    exact ⟨ratNiemytzkiGluing.chart N q, hN N le_rfl q, mem_iUnion.mpr ⟨N, q, hqRat, rfl⟩⟩

/-- `RatNiemytzkiCorkscrew` is separable. -/
instance instSeparableSpace : SeparableSpace RatNiemytzkiCorkscrew :=
  ⟨⟨⋃ n : ℤ, ratNiemytzkiGluing.chart n '' RatNiemytzki.upperRat,
    countable_iUnion fun _ ↦ RatNiemytzki.countable_upperRat.image _,
    dense_upperRat_union⟩⟩

/-- `DeletedRatNiemytzkiCorkscrew` is separable. -/
instance instSeparableSpaceDeleted : SeparableSpace DeletedRatNiemytzkiCorkscrew := by
  let E : Set DeletedRatNiemytzkiCorkscrew :=
    ⋃ n : ℤ, DoubleJones.Data.DeletedSpace.chart ratNiemytzkiGluing n '' RatNiemytzki.upperRat
  have hEc : E.Countable :=
    countable_iUnion fun _ ↦ RatNiemytzki.countable_upperRat.image _
  have hEd : Dense E := by
    refine dense_iff_inter_open.mpr fun U hU ⟨w, hwU⟩ ↦ ?_
    obtain ⟨V, hVo, hVeq⟩ := isOpen_induced_iff.mp hU
    have hwV : w.val ∈ V := by
      have : w ∈ Subtype.val ⁻¹' V := hVeq.symm ▸ hwU
      exact this
    obtain ⟨x, hxV, hxE⟩ := dense_upperRat_union.inter_open_nonempty V hVo ⟨w.val, hwV⟩
    obtain ⟨n, q, hqRat, rfl⟩ := mem_iUnion.mp hxE
    refine ⟨DoubleJones.Data.DeletedSpace.chart ratNiemytzkiGluing n q, ?_,
      mem_iUnion.mpr ⟨n, q, hqRat, rfl⟩⟩
    exact (Set.ext_iff.mp hVeq _).mp hxV
  exact ⟨⟨E, hEc, hEd⟩⟩

/-- Continuous height function collapsing the `x`-axis and ideal ends to `0` and taking countable
values on `RatNiemytzkiCorkscrew`. -/
def heightMap : RatNiemytzkiCorkscrew → ℝ
  | .neg => 0
  | .pos => 0
  | .point k p => min p.val.toPlane.2 1 / ((|k| : ℝ) + 1)

theorem heightMap_chart (n : ℤ) (p : RatNiemytzki) :
    heightMap (ratNiemytzkiGluing.chart n p) = min p.val.toPlane.2 1 / ((|n| : ℝ) + 1) := by
  change min p.val.toPlane.2 1 / ((|ratNiemytzkiGluing.slot n p| : ℝ) + 1) = _
  by_cases hpH : p ∈ ratNiemytzkiGluing.H
  · obtain ⟨x, -, rfl⟩ := hpH
    simp only [RatNiemytzki.toPlane_axisPt, zero_le_one, inf_of_le_left, zero_div]
  · by_cases hpK : p ∈ ratNiemytzkiGluing.K
    · obtain ⟨x, -, rfl⟩ := hpK
      simp only [RatNiemytzki.toPlane_axisPt, zero_le_one, inf_of_le_left, zero_div]
    · simp only [DoubleJones.Data.slot, hpH, ↓reduceIte, hpK]

theorem continuous_heightMap : Continuous heightMap := by
  refine continuous_def.mpr fun U hU ↦ ratNiemytzkiGluing.isOpen_iff.mpr ⟨fun n ↦ ?_, ?_, ?_⟩
  · have hc : Continuous (fun p : RatNiemytzki ↦ min p.val.toPlane.2 1 / ((|n| : ℝ) + 1)) :=
      (((continuous_snd.comp Niemytzki.continuous_toPlane).comp continuous_subtypeVal).min
        continuous_const).div_const _
    have heq : heightMap ∘ ratNiemytzkiGluing.chart n =
        fun p : RatNiemytzki ↦ min p.val.toPlane.2 1 / ((|n| : ℝ) + 1) :=
      funext (heightMap_chart n)
    change IsOpen ((heightMap ∘ ratNiemytzkiGluing.chart n) ⁻¹' U)
    rw [heq]
    exact hU.preimage hc
  · intro h0
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hU 0 h0
    obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
    refine ⟨-((N : ℤ) + 1), fun j hj p ↦ ?_⟩
    change heightMap (ratNiemytzkiGluing.chart j p) ∈ U
    rw [heightMap_chart]
    apply hball
    rw [Metric.mem_ball, Real.dist_eq, sub_zero]
    have hnn : 0 ≤ min p.val.toPlane.2 1 := le_min p.val.snd_nonneg zero_le_one
    have hden : (0 : ℝ) < (|j| : ℝ) + 1 := by positivity
    rw [abs_of_nonneg (div_nonneg hnn hden.le)]
    have hle1 : min p.val.toPlane.2 1 / ((|j| : ℝ) + 1) ≤ 1 / ((|j| : ℝ) + 1) :=
      div_le_div_of_nonneg_right (min_le_right _ _) hden.le
    have hjabs : (N : ℝ) + 1 ≤ (|j| : ℝ) := by
      have : ((N : ℤ) + 1 : ℤ) ≤ |j| := (by omega : ((N : ℤ) + 1 : ℤ) ≤ -j).trans (neg_le_abs j)
      exact_mod_cast this
    have hle2 : 1 / ((|j| : ℝ) + 1) ≤ 1 / ((N : ℝ) + 1) :=
      one_div_le_one_div_of_le (by positivity) (by linarith)
    exact (hle1.trans hle2).trans_lt hN
  · intro h0
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hU 0 h0
    obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
    refine ⟨(N : ℤ) + 1, fun j hj p ↦ ?_⟩
    change heightMap (ratNiemytzkiGluing.chart j p) ∈ U
    rw [heightMap_chart]
    apply hball
    rw [Metric.mem_ball, Real.dist_eq, sub_zero]
    have hnn : 0 ≤ min p.val.toPlane.2 1 := le_min p.val.snd_nonneg zero_le_one
    have hden : (0 : ℝ) < (|j| : ℝ) + 1 := by positivity
    rw [abs_of_nonneg (div_nonneg hnn hden.le)]
    have hle1 : min p.val.toPlane.2 1 / ((|j| : ℝ) + 1) ≤ 1 / ((|j| : ℝ) + 1) :=
      div_le_div_of_nonneg_right (min_le_right _ _) hden.le
    have hjabs : (N : ℝ) + 1 ≤ (|j| : ℝ) := by
      have : ((N : ℤ) + 1 : ℤ) ≤ |j| := hj.trans (le_abs_self j)
      exact_mod_cast this
    have hle2 : 1 / ((|j| : ℝ) + 1) ≤ 1 / ((N : ℝ) + 1) :=
      one_div_le_one_div_of_le (by positivity) (by linarith)
    exact (hle1.trans hle2).trans_lt hN

theorem countable_range_heightMap : (range heightMap).Countable := by
  have hsub : range heightMap ⊆
      insert (0 : ℝ)
        (⋃ n : ℤ, heightMap '' (ratNiemytzkiGluing.chart n '' RatNiemytzki.upperRat)) := by
    rintro _ ⟨w, rfl⟩
    cases w with
    | neg => exact Or.inl rfl
    | pos => exact Or.inl rfl
    | point k p =>
      by_cases h0 : p.val.toPlane.2 = 0
      · left; simp only [heightMap, h0, zero_le_one, inf_of_le_left, zero_div]
      · right
        have hpup : p ∈ RatNiemytzki.upperRat :=
          lt_of_le_of_ne p.val.snd_nonneg (Ne.symm h0)
        have hslot : ratNiemytzkiGluing.chart k p = DoubleJones.Space.point k p := by
          have hnH : p ∉ ratNiemytzkiGluing.H := by
            rintro ⟨x, -, rfl⟩
            exact h0 (by simp only [RatNiemytzki.toPlane_axisPt])
          have hnK : p ∉ ratNiemytzkiGluing.K := by
            rintro ⟨x, -, rfl⟩
            exact h0 (by simp only [RatNiemytzki.toPlane_axisPt])
          simp only [DoubleJones.Data.chart, DoubleJones.Data.slot, hnH, ↓reduceIte, hnK]
        exact mem_iUnion.mpr ⟨k, DoubleJones.Space.point k p, ⟨p, hpup, hslot⟩, rfl⟩
  exact ((countable_iUnion fun _ ↦
    (RatNiemytzki.countable_upperRat.image _).image _).insert 0).mono hsub

private theorem axis_isolated_in_heightZero (k : ℤ) (r : ℝ) :
    ∃ U : Set RatNiemytzkiCorkscrew, IsOpen U ∧
      DoubleJones.Space.point k (RatNiemytzki.axisPt r) ∈ U ∧
      ∀ w ∈ U, heightMap w = 0 → w = DoubleJones.Space.point k (RatNiemytzki.axisPt r) := by
  let U : Set RatNiemytzkiCorkscrew :=
    insert (DoubleJones.Space.point k (RatNiemytzki.axisPt r))
      {w | match w with
        | .point j q => q.val ∈ Niemytzki.disc r 1 ∧
            (j = 2 * k - 1 ∨ j = 2 * k ∨ j = 2 * k + 1)
        | _ => False}
  have hUo : IsOpen U := by
    refine ratNiemytzkiGluing.isOpen_iff.mpr ⟨fun j ↦ ?_, fun h ↦ by cases h with
      | inl h => cases h
      | inr h => exact h.elim, fun h ↦ by cases h with
      | inl h => cases h
      | inr h => exact h.elim⟩
    have hnot_axis_slot : ∀ q : RatNiemytzki, q.val ∈ Niemytzki.disc r 1 →
        ratNiemytzkiGluing.slot j q = j := fun q hqd ↦ by
      have hnH : q ∉ ratNiemytzkiGluing.H := by
        rintro ⟨t, -, rfl⟩
        exact Niemytzki.notMem_disc_of_mem_axis
          (by simp [RatNiemytzki.axisPt, Niemytzki.axis]) hqd
      have hnK : q ∉ ratNiemytzkiGluing.K := by
        rintro ⟨t, -, rfl⟩
        exact Niemytzki.notMem_disc_of_mem_axis
          (by simp [RatNiemytzki.axisPt, Niemytzki.axis]) hqd
      simp only [DoubleJones.Data.slot, hnH, ↓reduceIte, hnK]
    have hslot_axis : ratNiemytzkiGluing.slot j (RatNiemytzki.axisPt r) = k →
        j = 2 * k - 1 ∨ j = 2 * k ∨ j = 2 * k + 1 := by
      intro hs
      by_cases hrB : r ∈ BernsteinNiemytzkiCorkscrew.bernstein
      · have hH : RatNiemytzki.axisPt r ∈ ratNiemytzkiGluing.H := ⟨r, hrB, rfl⟩
        simp only [DoubleJones.Data.slot, hH, ↓reduceIte] at hs
        omega
      · have hK : RatNiemytzki.axisPt r ∈ ratNiemytzkiGluing.K := ⟨r, hrB, rfl⟩
        have hnH : RatNiemytzki.axisPt r ∉ ratNiemytzkiGluing.H :=
          disjoint_right.mp ratNiemytzkiGluing.disjoint hK
        simp only [DoubleJones.Data.slot, hnH, ↓reduceIte, hK] at hs
        omega
    by_cases hj : j = 2 * k - 1 ∨ j = 2 * k ∨ j = 2 * k + 1
    · by_cases hs : ratNiemytzkiGluing.slot j (RatNiemytzki.axisPt r) = k
      · have heq : ratNiemytzkiGluing.chart j ⁻¹' U =
            Subtype.val ⁻¹' (insert (Niemytzki.axisPt r) (Niemytzki.disc r 1)) := by
          ext q
          simp only [mem_preimage, mem_insert_iff, U, DoubleJones.Data.chart]
          constructor
          · rintro (hpt | ⟨hqd, -⟩)
            · obtain ⟨-, rfl⟩ := DoubleJones.Space.point.inj hpt
              exact Or.inl rfl
            · exact Or.inr hqd
          · rintro (hqeq | hqd)
            · left
              have hq : q = RatNiemytzki.axisPt r := Subtype.ext hqeq
              subst hq
              rw [hs]
            · right
              exact ⟨hqd, by rwa [hnot_axis_slot q hqd]⟩
        rw [heq]
        exact (Niemytzki.isOpen_insert_disc r one_pos).preimage continuous_subtypeVal
      · have heq : ratNiemytzkiGluing.chart j ⁻¹' U =
            Subtype.val ⁻¹' Niemytzki.disc r 1 := by
          ext q
          simp only [mem_preimage, mem_insert_iff, U, DoubleJones.Data.chart]
          constructor
          · rintro (hpt | ⟨hqd, -⟩)
            · obtain ⟨hsl, hq⟩ := DoubleJones.Space.point.inj hpt
              subst hq
              exact (hs hsl).elim
            · exact hqd
          · intro hqd
            right
            exact ⟨hqd, by rwa [hnot_axis_slot q hqd]⟩
        rw [heq]
        exact (Niemytzki.isOpen_disc r 1).preimage continuous_subtypeVal
    · have heq : ratNiemytzkiGluing.chart j ⁻¹' U = ∅ := by
        ext q
        simp only [mem_preimage, mem_insert_iff, mem_empty_iff_false, iff_false, U,
          DoubleJones.Data.chart]
        rintro (hpt | ⟨hqd, hslot⟩)
        · obtain ⟨hsl, hq⟩ := DoubleJones.Space.point.inj hpt
          subst hq
          exact hj (hslot_axis hsl)
        · rw [hnot_axis_slot q hqd] at hslot
          exact hj hslot
      rw [heq]
      exact isOpen_empty
  refine ⟨U, hUo, Or.inl rfl, fun w hwU hw0 ↦ ?_⟩
  rcases hwU with rfl | hw
  · rfl
  · cases w with
    | neg => exact hw.elim
    | pos => exact hw.elim
    | point j q =>
      exfalso
      have hpos : 0 < q.val.toPlane.2 := Niemytzki.pos_of_mem_disc hw.1
      have hmin : 0 < min q.val.toPlane.2 1 := lt_min hpos zero_lt_one
      have hden : (0 : ℝ) < (|j| : ℝ) + 1 := by positivity
      exact (div_pos hmin hden).ne' hw0

/-- `RatNiemytzkiCorkscrew` is totally disconnected. -/
instance instTotallyDisconnectedSpace : TotallyDisconnectedSpace RatNiemytzkiCorkscrew := by
  refine ⟨fun s _ hs x hx y hy ↦ ?_⟩
  -- Since `heightMap '' s` is preconnected and countable in `ℝ`, it is a subsingleton.
  have himg_c : (heightMap '' s).Countable :=
    countable_range_heightMap.mono (image_subset_range _ _)
  have himg_sub : (heightMap '' s).Subsingleton :=
    himg_c.isTotallyDisconnected _ subset_rfl
      (hs.image heightMap continuous_heightMap.continuousOn)
  have hconst : ∀ z ∈ s, heightMap z = heightMap x := fun z hz ↦
    himg_sub ⟨z, hz, rfl⟩ ⟨x, hx, rfl⟩
  by_cases hx0 : heightMap x = 0
  · -- Every point of `s` has height `0` (so lies on `{.neg, .pos}` or an `x`-axis).
    have hpt_sub : ∀ (k : ℤ) (p : RatNiemytzki),
        DoubleJones.Space.point k p ∈ s → ∀ z ∈ s, z = DoubleJones.Space.point k p := by
      intro k p hkp z hz
      have hkp0 : heightMap (DoubleJones.Space.point k p) = 0 := (hconst _ hkp).trans hx0
      have hp0 : p.val.toPlane.2 = 0 := by
        by_contra hne
        have hpos : 0 < p.val.toPlane.2 := lt_of_le_of_ne p.val.snd_nonneg (Ne.symm hne)
        have hmin : 0 < min p.val.toPlane.2 1 := lt_min hpos zero_lt_one
        have hden : (0 : ℝ) < (|k| : ℝ) + 1 := by positivity
        exact (div_pos hmin hden).ne' hkp0
      obtain ⟨r, hr⟩ : ∃ r, p.val = Niemytzki.axisPt r := ⟨_, Niemytzki.eq_axisPt hp0⟩
      have hpeq : p = RatNiemytzki.axisPt r := Subtype.ext hr
      subst hpeq
      obtain ⟨U, hUo, hmemU, huniq⟩ := axis_isolated_in_heightZero k r
      have hsub : s ⊆ U ∪ ({DoubleJones.Space.point k (RatNiemytzki.axisPt r)}ᶜ :
          Set RatNiemytzkiCorkscrew) := fun w _ ↦ by
        by_cases hweq : w = DoubleJones.Space.point k (RatNiemytzki.axisPt r)
        · exact Or.inl (hweq ▸ hmemU)
        · exact Or.inr hweq
      have hdis : s ∩ (U ∩ {DoubleJones.Space.point k (RatNiemytzki.axisPt r)}ᶜ) = ∅ := by
        apply eq_empty_iff_forall_notMem.mpr
        rintro w ⟨hws, hwU, hwne⟩
        exact hwne (huniq w hwU ((hconst w hws).trans hx0))
      rcases isPreconnected_iff_subset_of_disjoint.mp hs U _ hUo isOpen_compl_singleton
          hsub hdis with h1 | h2
      · exact huniq z (h1 hz) ((hconst z hz).trans hx0)
      · exact (h2 hkp rfl).elim
    cases x with
    | point k p => exact (hpt_sub k p hx y hy).symm
    | neg =>
      cases y with
      | point k p => exact hpt_sub k p hy .neg hx
      | neg => rfl
      | pos =>
        exfalso
        have hsub : s ⊆ ({DoubleJones.Space.neg} : Set RatNiemytzkiCorkscrew)ᶜ ∪
            ({DoubleJones.Space.pos} : Set RatNiemytzkiCorkscrew)ᶜ := fun w _ ↦ by
          by_cases h : w = .neg
          · right; rw [h]; intro h'; cases h'
          · left; exact h
        obtain ⟨U, V, hUo, hVo, hnegU, hposV, hUV⟩ :=
          t2_separation (show (DoubleJones.Space.neg : RatNiemytzkiCorkscrew) ≠ .pos by
            intro h; cases h)
        have hscov : s ⊆ U ∪ V := fun w hw ↦ by
          cases w with
          | neg => exact Or.inl hnegU
          | pos => exact Or.inr hposV
          | point k p => exact (by cases hpt_sub k p hw .neg hx)
        obtain ⟨w, -, hwU, hwV⟩ :=
          hs U V hUo hVo hscov ⟨.neg, hx, hnegU⟩ ⟨.pos, hy, hposV⟩
        exact disjoint_left.mp hUV hwU hwV
    | pos =>
      cases y with
      | point k p => exact hpt_sub k p hy .pos hx
      | pos => rfl
      | neg =>
        exfalso
        obtain ⟨U, V, hUo, hVo, hnegU, hposV, hUV⟩ :=
          t2_separation (show (DoubleJones.Space.neg : RatNiemytzkiCorkscrew) ≠ .pos by
            intro h; cases h)
        have hscov : s ⊆ U ∪ V := fun w hw ↦ by
          cases w with
          | neg => exact Or.inl hnegU
          | pos => exact Or.inr hposV
          | point k p => exact (by cases hpt_sub k p hw .pos hx)
        obtain ⟨w, -, hwU, hwV⟩ :=
          hs U V hUo hVo hscov ⟨.neg, hy, hnegU⟩ ⟨.pos, hx, hposV⟩
        exact disjoint_left.mp hUV hwU hwV
  · -- `heightMap x > 0`: `s` lies inside the countable Hausdorff subspace `{w | heightMap w ≠ 0}`.
    -- In fact `RatNiemytzkiCorkscrew` is `RegularSpace` and `T2Space`, so any countable subspace
    -- is regular Hausdorff and Lindelöf, hence normal, hence totally disconnected!
    let P : Set RatNiemytzkiCorkscrew := {w | heightMap w ≠ 0}
    have hPcnt : P.Countable := by
      have hsub : P ⊆ ⋃ n : ℤ, ratNiemytzkiGluing.chart n '' RatNiemytzki.upperRat := by
        intro w hw
        cases w with
        | neg => exact (hw rfl).elim
        | pos => exact (hw rfl).elim
        | point k p =>
          have h0 : p.val.toPlane.2 ≠ 0 := fun h ↦ hw (by simp [heightMap, h])
          have hpup : p ∈ RatNiemytzki.upperRat :=
            lt_of_le_of_ne p.val.snd_nonneg (Ne.symm h0)
          have hslot : ratNiemytzkiGluing.chart k p = DoubleJones.Space.point k p := by
            have hnH : p ∉ ratNiemytzkiGluing.H := by
              rintro ⟨r, -, rfl⟩
              exact h0 (by simp only [RatNiemytzki.toPlane_axisPt])
            have hnK : p ∉ ratNiemytzkiGluing.K := by
              rintro ⟨r, -, rfl⟩
              exact h0 (by simp only [RatNiemytzki.toPlane_axisPt])
            simp only [DoubleJones.Data.chart, DoubleJones.Data.slot, hnH, ↓reduceIte, hnK]
          exact mem_iUnion.mpr ⟨k, p, hpup, hslot⟩
      exact (countable_iUnion fun _ ↦ RatNiemytzki.countable_upperRat.image _).mono hsub
    have hsP : s ⊆ P := fun z hz ↦ by change heightMap z ≠ 0; rwa [hconst z hz]
    have : Countable P := hPcnt.to_subtype
    have : RegularSpace P := inferInstance
    have : T2Space P := inferInstance
    have : LindelofSpace P := inferInstance
    have : NormalSpace P := inferInstance
    have : CompletelyRegularSpace P := inferInstance
    have : FunctionallyHausdorffSpace P := inferInstance
    by_contra hxy
    obtain ⟨f, hfx, hfy⟩ := FunctionallyHausdorffSpace.exists_continuousMap
      (⟨x, hsP hx⟩ : P) (⟨y, hsP hy⟩ : P) (fun h ↦ hxy (congrArg Subtype.val h))
    let t : Set P := Subtype.val ⁻¹' s
    have htc : IsPreconnected t :=
      IsInducing.subtypeVal.isPreconnected_image.mp (by
        rwa [image_preimage_eq_inter_range, Subtype.range_coe, inter_eq_left.mpr hsP])
    have hfc : (f '' t).Countable := (Set.to_countable t).image f
    have hfsub : (f '' t).Subsingleton :=
      hfc.isTotallyDisconnected _ subset_rfl (htc.image f f.continuous.continuousOn)
    have heq : f ⟨x, hsP hx⟩ = f ⟨y, hsP hy⟩ := hfsub ⟨⟨x, hsP hx⟩, hx, rfl⟩ ⟨⟨y, hsP hy⟩, hy, rfl⟩
    rw [hfx, hfy] at heq
    exact zero_ne_one (congrArg Subtype.val heq)

/-- `RatNiemytzkiCorkscrew` is countably metacompact. -/
theorem countablyMetacompactSpace : CountablyMetacompactSpace RatNiemytzkiCorkscrew := by
  let _ : CountablyMetacompactSpace RatNiemytzki := RatNiemytzki.countablyMetacompactSpace
  exact ratNiemytzkiGluing.countablyMetacompactSpace

end RatNiemytzkiCorkscrew

namespace DeletedRatNiemytzkiCorkscrew

/-- `DeletedRatNiemytzkiCorkscrew` is functionally Hausdorff. -/
theorem functionallyHausdorffSpace : FunctionallyHausdorffSpace DeletedRatNiemytzkiCorkscrew :=
  DoubleJones.Data.DeletedSpace.functionallyHausdorffSpace ratNiemytzkiGluing

/-- `DeletedRatNiemytzkiCorkscrew` is not completely regular. -/
theorem not_completelyRegularSpace : ¬CompletelyRegularSpace DeletedRatNiemytzkiCorkscrew :=
  DoubleJones.Data.DeletedSpace.not_completelyRegularSpace ratNiemytzkiGluing
    RatNiemytzkiCorkscrew.ideal_values_eq_unitInterval

/-- `DeletedRatNiemytzkiCorkscrew` is countably metacompact. -/
theorem countablyMetacompactSpace : CountablyMetacompactSpace DeletedRatNiemytzkiCorkscrew := by
  let _ : CountablyMetacompactSpace RatNiemytzki := RatNiemytzki.countablyMetacompactSpace
  exact DoubleJones.Data.DeletedSpace.countablyMetacompactSpace ratNiemytzkiGluing

end DeletedRatNiemytzkiCorkscrew

/-! ### Concrete staged spaces: Rows 5 and 6 (both under CH) -/

/-- Row 5 (`Regular ∧ FH ∧ ¬CompletelyRegular ∧ CM` under CH): Miller attachment of the deleted
rational Bernstein–Niemytzki corkscrew. -/
abbrev MillerDeletedRatNiemytzki (hCH : continuum.{0} = aleph 1) : Type :=
  MillerAttach hCH DeletedRatNiemytzkiCorkscrew

namespace MillerDeletedRatNiemytzki

theorem nonempty (hCH : continuum.{0} = aleph 1) : Nonempty (MillerDeletedRatNiemytzki hCH) :=
  inferInstance

theorem nontrivial (hCH : continuum.{0} = aleph 1) : Nontrivial (MillerDeletedRatNiemytzki hCH) :=
  MillerAttach.nontrivial

theorem regularSpace (hCH : continuum.{0} = aleph 1) :
    RegularSpace (MillerDeletedRatNiemytzki hCH) :=
  MillerAttach.regularSpace

theorem t2Space (hCH : continuum.{0} = aleph 1) : T2Space (MillerDeletedRatNiemytzki hCH) :=
  MillerAttach.t2Space

theorem functionallyHausdorffSpace (hCH : continuum.{0} = aleph 1) :
    FunctionallyHausdorffSpace (MillerDeletedRatNiemytzki hCH) := by
  let _ := DeletedRatNiemytzkiCorkscrew.functionallyHausdorffSpace
  exact MillerAttach.functionallyHausdorffSpace

theorem not_completelyRegularSpace (hCH : continuum.{0} = aleph 1) :
    ¬CompletelyRegularSpace (MillerDeletedRatNiemytzki hCH) :=
  MillerAttach.not_completelyRegularSpace DeletedRatNiemytzkiCorkscrew.not_completelyRegularSpace

theorem biconnectedSpace (hCH : continuum.{0} = aleph 1) :
    BiconnectedSpace (MillerDeletedRatNiemytzki hCH) :=
  MillerAttach.biconnectedSpace

theorem not_hasDispersionPoint (hCH : continuum.{0} = aleph 1) :
    ¬HasDispersionPoint (MillerDeletedRatNiemytzki hCH) :=
  MillerAttach.not_hasDispersionPoint

theorem countablyMetacompactSpace (hCH : continuum.{0} = aleph 1) :
    CountablyMetacompactSpace (MillerDeletedRatNiemytzki hCH) := by
  let _ := DeletedRatNiemytzkiCorkscrew.countablyMetacompactSpace
  exact MillerAttach.countablyMetacompactSpace

end MillerDeletedRatNiemytzki

/-- Row 6 (`Regular ∧ ¬FH ∧ ¬SC ∧ CM` under CH): Miller attachment of the rational
Bernstein–Niemytzki corkscrew. -/
abbrev MillerRatNiemytzki (hCH : continuum.{0} = aleph 1) : Type :=
  MillerAttach hCH RatNiemytzkiCorkscrew

namespace MillerRatNiemytzki

theorem nonempty (hCH : continuum.{0} = aleph 1) : Nonempty (MillerRatNiemytzki hCH) :=
  inferInstance

theorem nontrivial (hCH : continuum.{0} = aleph 1) : Nontrivial (MillerRatNiemytzki hCH) :=
  MillerAttach.nontrivial

theorem regularSpace (hCH : continuum.{0} = aleph 1) : RegularSpace (MillerRatNiemytzki hCH) :=
  MillerAttach.regularSpace

theorem t2Space (hCH : continuum.{0} = aleph 1) : T2Space (MillerRatNiemytzki hCH) :=
  MillerAttach.t2Space

theorem not_functionallyHausdorffSpace (hCH : continuum.{0} = aleph 1) :
    ¬FunctionallyHausdorffSpace (MillerRatNiemytzki hCH) :=
  MillerAttach.not_functionallyHausdorffSpace RatNiemytzkiCorkscrew.not_functionallyHausdorffSpace

theorem biconnectedSpace (hCH : continuum.{0} = aleph 1) :
    BiconnectedSpace (MillerRatNiemytzki hCH) :=
  MillerAttach.biconnectedSpace

theorem not_hasDispersionPoint (hCH : continuum.{0} = aleph 1) :
    ¬HasDispersionPoint (MillerRatNiemytzki hCH) :=
  MillerAttach.not_hasDispersionPoint

theorem not_stronglyConnectedSpace (hCH : continuum.{0} = aleph 1) :
    ¬StronglyConnectedSpace (MillerRatNiemytzki hCH) :=
  MillerAttach.not_stronglyConnectedSpace

theorem countablyMetacompactSpace (hCH : continuum.{0} = aleph 1) :
    CountablyMetacompactSpace (MillerRatNiemytzki hCH) := by
  let _ := RatNiemytzkiCorkscrew.countablyMetacompactSpace
  exact MillerAttach.countablyMetacompactSpace

end MillerRatNiemytzki

end TopologyByExample.S2MillerRefinements
