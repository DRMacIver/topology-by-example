import Engelking.Glossary.Ch2

open Set Topology Filter

namespace Engelking

-- LOCAL DEF: the wrapping map `f : ℝ → S¹`, `f x = (cos 2πx, sin 2πx)`. It is defined in this
-- example only, so it is not in the glossary.
/-- Engelking 2.4.11 (local): the map wrapping the real line around the circle,
`x ↦ (cos 2πx, sin 2πx)`. -/
noncomputable def wrapMap (x : ℝ) : Circle :=
  ⟨![Real.cos (2 * Real.pi * x), Real.sin (2 * Real.pi * x)], by
    simp [unitSphere, Fin.sum_univ_two, Real.cos_sq_add_sin_sq]⟩

-- LOCAL DEF: the restriction `g = f | I` of the wrapping map to the unit interval `I`.
/-- Engelking 2.4.11 (local): the restriction of `wrapMap` to the unit interval `I`. -/
noncomputable def wrapMapI : unitInterval → Circle :=
  wrapMap ∘ Subtype.val

/-! ### Auxiliary facts about `wrapMap` -/

theorem continuous_wrapMap : Continuous wrapMap := by
  unfold wrapMap
  refine Continuous.subtype_mk (continuous_pi fun i => ?_) _
  fin_cases i <;> simp <;> fun_prop

theorem continuous_wrapMapI : Continuous wrapMapI :=
  continuous_wrapMap.comp continuous_subtype_val

theorem wrapMap_eq_iff_trig (x y : ℝ) :
    wrapMap x = wrapMap y ↔
      Real.cos (2 * Real.pi * x) = Real.cos (2 * Real.pi * y) ∧
      Real.sin (2 * Real.pi * x) = Real.sin (2 * Real.pi * y) := by
  constructor
  · intro h
    have h' := congrArg (fun p : Circle => (p.1 : Fin (1 + 1) → ℝ)) h
    exact ⟨congrFun h' 0, congrFun h' 1⟩
  · rintro ⟨h0, h1⟩
    apply Subtype.ext
    funext i
    fin_cases i
    · exact h0
    · exact h1

/-- Engelking 2.4.11. Two real numbers are identified by `E(f)` exactly when their difference is
an integer. -/
theorem wrapMap_ker_iff (x y : ℝ) :
    (Setoid.ker wrapMap).r x y ↔ ∃ n : ℤ, x - y = n := by
  change wrapMap x = wrapMap y ↔ _
  rw [wrapMap_eq_iff_trig]
  constructor
  · rintro ⟨h0, h1⟩
    -- cos(a - b) = cos a cos b + sin a sin b = 1, so a - b is an integer multiple of 2π
    have hc : Real.cos (2 * Real.pi * x - 2 * Real.pi * y) = 1 := by
      rw [Real.cos_sub, h0, h1]
      have := Real.sin_sq_add_cos_sq (2 * Real.pi * y)
      nlinarith
    obtain ⟨n, hn⟩ := (Real.cos_eq_one_iff _).1 hc
    refine ⟨n, ?_⟩
    have hprod : (2 * Real.pi) * (x - y - n) = 0 := by linear_combination -hn
    rcases mul_eq_zero.1 hprod with h | h
    · exact absurd h (by positivity)
    · linarith
  · rintro ⟨n, hn⟩
    have hxy : 2 * Real.pi * x = 2 * Real.pi * y + n * (2 * Real.pi) := by
      linear_combination (2 * Real.pi) * hn
    constructor
    · rw [hxy, Real.cos_add_int_mul_two_pi]
    · rw [hxy, Real.sin_add_int_mul_two_pi]

theorem wrapMap_eq_of_int (x y : ℝ) (n : ℤ) (h : x - y = n) : wrapMap x = wrapMap y :=
  (wrapMap_ker_iff x y).2 ⟨n, h⟩

theorem wrapMap_surj_of_angle (θ : ℝ) (c : Circle) (h0 : Real.cos θ = c.1 0)
    (h1 : Real.sin θ = c.1 1) : wrapMap (θ / (2 * Real.pi)) = c := by
  have hpi : (2 * Real.pi) ≠ 0 := by positivity
  have hθ : 2 * Real.pi * (θ / (2 * Real.pi)) = θ := by
    field_simp
  apply Subtype.ext
  funext i
  fin_cases i
  · show Real.cos (2 * Real.pi * (θ / (2 * Real.pi))) = c.1 0
    rw [hθ]
    exact h0
  · show Real.sin (2 * Real.pi * (θ / (2 * Real.pi))) = c.1 1
    rw [hθ]
    exact h1

theorem wrapMap_surj (c : Circle) : ∃ t : ℝ, wrapMap t = c := by
  have hc : c.1 0 ^ 2 + c.1 1 ^ 2 = 1 := by
    have h := c.2
    simpa [unitSphere, Fin.sum_univ_two] using h
  have hc0 : -1 ≤ c.1 0 := by nlinarith [sq_nonneg (c.1 1), sq_nonneg (c.1 0 + 1)]
  have hc1 : c.1 0 ≤ 1 := by nlinarith [sq_nonneg (c.1 1), sq_nonneg (c.1 0 - 1)]
  have hcos : Real.cos (Real.arccos (c.1 0)) = c.1 0 := Real.cos_arccos hc0 hc1
  have hsin : Real.sin (Real.arccos (c.1 0)) = |c.1 1| := by
    rw [Real.sin_arccos, show 1 - c.1 0 ^ 2 = c.1 1 ^ 2 by linarith, Real.sqrt_sq_eq_abs]
  rcases le_total 0 (c.1 1) with hpos | hneg
  · exact ⟨_, wrapMap_surj_of_angle _ c hcos (by rw [hsin, abs_of_nonneg hpos])⟩
  · refine ⟨_, wrapMap_surj_of_angle (-Real.arccos (c.1 0)) c ?_ ?_⟩
    · rw [Real.cos_neg, hcos]
    · rw [Real.sin_neg, hsin, abs_of_nonpos hneg]
      ring

theorem wrapMap_surj' : Function.Surjective wrapMap := fun c => wrapMap_surj c

theorem wrapMap_bijOn_Ioc_length_one_aux (x : ℝ) :
    Set.BijOn wrapMap (Ioc x (x + 1)) univ := by
  refine ⟨fun _ _ => mem_univ _, ?_, ?_⟩
  · intro s hs t ht h
    obtain ⟨n, hn⟩ := (wrapMap_ker_iff s t).1 h
    have h1 : (n : ℝ) < 1 := by linarith [hs.1, hs.2, ht.1, ht.2]
    have h2 : (-1 : ℝ) < n := by linarith [hs.1, hs.2, ht.1, ht.2]
    have h1' : n < 1 := by exact_mod_cast h1
    have h2' : -1 < n := by exact_mod_cast h2
    have hn0 : n = 0 := by omega
    subst hn0
    push_cast at hn
    linarith
  · intro c _
    obtain ⟨t0, ht0⟩ := wrapMap_surj c
    refine ⟨t0 + ((⌊x - t0⌋ + 1 : ℤ) : ℝ), ⟨?_, ?_⟩, ?_⟩
    · push_cast
      linarith [Int.lt_floor_add_one (x - t0)]
    · push_cast
      linarith [Int.floor_le (x - t0)]
    · exact (wrapMap_eq_of_int _ _ (⌊x - t0⌋ + 1) (by ring)).trans ht0

/-! ### Quotient and homeomorphism facts -/

theorem kerLift_bijective_of_surj {X Y : Type*} [TopologicalSpace X] (f : X → Y)
    (hs : Function.Surjective f) : Function.Bijective (Setoid.kerLift f) := by
  refine ⟨fun p q => ?_, fun c => ?_⟩
  · refine Quotient.inductionOn₂ p q ?_
    intro a b h
    exact Quotient.sound h
  · obtain ⟨t, ht⟩ := hs c
    exact ⟨Quotient.mk _ t, ht⟩

theorem kerLift_continuous_of {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) (hf : Continuous f) : Continuous (Setoid.kerLift f) :=
  hf.quotient_lift (fun _ _ h => h)

theorem homeomorphic_quotient_ker_of_surj {X Y : Type*} [TopologicalSpace X] [CompactSpace X]
    [TopologicalSpace Y] [T2Space Y] (f : X → Y) (hf : Continuous f)
    (hs : Function.Surjective f) : Homeomorphic (Quotient (Setoid.ker f)) Y :=
  homeomorphic_iff_nonempty.2 ⟨Continuous.homeoOfEquivCompactToT2
    (f := Equiv.ofBijective _ (kerLift_bijective_of_surj f hs)) (kerLift_continuous_of f hf)⟩

theorem wrapMap_image_Icc : wrapMap '' Icc (0 : ℝ) 1 = univ := by
  refine eq_univ_of_forall fun c => ?_
  obtain ⟨s, hs, hsc⟩ := (wrapMap_bijOn_Ioc_length_one_aux 0).surjOn (mem_univ c)
  exact ⟨s, ⟨hs.1.le, by linarith [hs.2]⟩, hsc⟩

instance compactSpace_quotient_wrapMap : CompactSpace (Quotient (Setoid.ker wrapMap)) := by
  have hset : Quotient.mk (Setoid.ker wrapMap) '' Icc (0 : ℝ) 1 = univ := by
    refine eq_univ_of_forall fun q => ?_
    obtain ⟨x, rfl⟩ := Quotient.mk_surjective q
    have hx : wrapMap x ∈ wrapMap '' Icc (0 : ℝ) 1 := by
      rw [wrapMap_image_Icc]
      exact mem_univ _
    obtain ⟨x', hx', hxx'⟩ := hx
    exact ⟨x', hx', Quotient.sound hxx'⟩
  exact ⟨by rw [← hset]; exact isCompact_Icc.image (continuous_quotient_mk' (s := Setoid.ker wrapMap))⟩

/-- The homeomorphism `ℝ/E(wrapMap) ≃ S¹` induced by `wrapMap`. -/
noncomputable def wrapHomeo : Quotient (Setoid.ker wrapMap) ≃ₜ Circle :=
  Continuous.homeoOfEquivCompactToT2
    (f := Equiv.ofBijective _ (kerLift_bijective_of_surj wrapMap wrapMap_surj'))
    (kerLift_continuous_of wrapMap continuous_wrapMap)

/-! ### Statements of 2.4.11 -/

/-- Engelking 2.4.11. For every real `x`, the map `wrapMap` is one-to-one from the half-open
interval `(x, x + 1]` onto the whole circle. -/
theorem wrapMap_bijOn_Ioc_length_one (x : ℝ) :
    Set.BijOn wrapMap (Ioc x (x + 1)) univ :=
  wrapMap_bijOn_Ioc_length_one_aux x

/-- Engelking 2.4.11. The map `wrapMap` is an open mapping. -/
theorem wrapMap_isOpenMapping : IsOpenMapping wrapMap := by
  refine ⟨continuous_wrapMap, fun U hU => ?_⟩
  have hq : IsOpen (Quotient.mk (Setoid.ker wrapMap) '' U) := by
    rw [isOpen_quotient_iff]
    have hpre : Quotient.mk (Setoid.ker wrapMap) ⁻¹' (Quotient.mk (Setoid.ker wrapMap) '' U) =
        ⋃ n : ℤ, (fun x : ℝ => x - (n : ℝ)) ⁻¹' U := by
      ext x
      simp only [mem_preimage, mem_image, mem_iUnion]
      constructor
      · rintro ⟨u, hu, hux⟩
        obtain ⟨n, hn⟩ := (wrapMap_ker_iff u x).1 (Quotient.exact hux)
        exact ⟨-n, by push_cast; convert hu using 1; linarith⟩
      · rintro ⟨n, hn⟩
        exact ⟨x - n, hn, Quotient.sound ((wrapMap_ker_iff (x - n) x).2 ⟨-n, by push_cast; ring⟩)⟩
    rw [hpre]
    exact isOpen_iUnion fun n => hU.preimage (continuous_sub_right _)
  have himg : wrapMap '' U = wrapHomeo '' (Quotient.mk (Setoid.ker wrapMap) '' U) := by
    rw [Set.image_image]
    exact Set.image_congr fun x _ => rfl
  rw [himg]
  exact wrapHomeo.isOpenMap _ hq

/-- Engelking 2.4.11. The map `wrapMap` is a quotient mapping (it is open, hence quotient). -/
theorem wrapMap_isQuotientMapping : IsQuotientMapping wrapMap :=
  have hom : IsOpenMap wrapMap := fun U hU => wrapMap_isOpenMapping.2 U hU
  isQuotientMapping_iff.2 ⟨continuous_wrapMap, IsOpenMap.isQuotientMap hom continuous_wrapMap wrapMap_surj'⟩

/-- Engelking 2.4.11. For `x < y` with `y - x < 1`, the image of the open interval `(x, y)` under
`wrapMap` is an open subset of the circle. -/
theorem wrapMap_image_Ioo_isOpen (x y : ℝ) (hxy : x < y) (hlen : y - x < 1) :
    IsOpen (wrapMap '' Ioo x y) := by
  have _h1 := hxy
  have _h2 := hlen
  exact wrapMap_isOpenMapping.2 _ isOpen_Ioo

/-- Engelking 2.4.11. For `x < y` with `y - x < 1`, the image of the open interval `(x, y)` under
`wrapMap` is connected, so it is an open arc. -/
theorem wrapMap_image_Ioo_isConnected (x y : ℝ) (hxy : x < y) (hlen : y - x < 1) :
    IsConnected (wrapMap '' Ioo x y) := by
  have _h := hlen
  exact (isConnected_Ioo hxy).image _ continuous_wrapMap.continuousOn

/-- Engelking 2.4.11. For `x < y` with `y - x < 1`, the image of the open interval `(x, y)` under
`wrapMap` is a proper subset of the circle, so it is a proper open arc. -/
theorem wrapMap_image_Ioo_ne_univ (x y : ℝ) (hxy : x < y) (hlen : y - x < 1) :
    wrapMap '' Ioo x y ≠ univ := by
  have _h := hxy
  intro h
  have hmem : wrapMap ((x + y) / 2 + 1 / 2) ∈ wrapMap '' Ioo x y := by
    rw [h]
    exact mem_univ _
  obtain ⟨s, ⟨hs1, hs2⟩, hs⟩ := hmem
  obtain ⟨n, hn⟩ := (wrapMap_ker_iff s ((x + y) / 2 + 1 / 2)).1 hs
  have h1 : (n : ℝ) < 0 := by linarith
  have h2 : (-1 : ℝ) < n := by linarith
  have h1' : n < 0 := by exact_mod_cast h1
  have h2' : -1 < n := by exact_mod_cast h2
  omega

/-- Engelking 2.4.11. The map `wrapMap` is not a closed mapping. -/
theorem wrapMap_not_isClosedMapping : ¬ IsClosedMapping wrapMap := by
  intro h
  -- A = {x | x² - 1/2 ∈ ℤ} is closed; it contains √(n² + 1/2), whose images accumulate at
  -- wrapMap 0, but wrapMap 0 is not in the image since no point of A is an integer.
  set A : Set ℝ := (fun x : ℝ => x ^ 2 - 1 / 2) ⁻¹' Set.range (Int.cast : ℤ → ℝ) with hA
  have hAc : IsClosed A :=
    Int.isClosedEmbedding_coe_real.isClosed_range.preimage (by fun_prop)
  have hcl : IsClosed (wrapMap '' A) := h.2 A hAc
  have hT : Tendsto (fun n : ℕ => Real.sqrt ((n : ℝ) ^ 2 + 1 / 2) - n) atTop (𝓝 0) := by
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds
      tendsto_one_div_atTop_nhds_zero_nat ?_ ?_
    · refine Eventually.of_forall fun n => ?_
      have hn : (n : ℝ) ≤ Real.sqrt ((n : ℝ) ^ 2 + 1 / 2) := by
        calc (n : ℝ) = Real.sqrt ((n : ℝ) ^ 2) := (Real.sqrt_sq (Nat.cast_nonneg n)).symm
          _ ≤ Real.sqrt ((n : ℝ) ^ 2 + 1 / 2) := Real.sqrt_le_sqrt (by linarith)
      show (0 : ℝ) ≤ Real.sqrt ((n : ℝ) ^ 2 + 1 / 2) - n
      linarith
    · refine eventually_atTop.2 ⟨1, fun n hn => ?_⟩
      have hn1 : (1 : ℝ) ≤ n := by exact_mod_cast hn
      have hn0 : (n : ℝ) ≠ 0 := by positivity
      have hinv : (n : ℝ) * (1 / n) = 1 := mul_one_div_cancel hn0
      have hsq : (n : ℝ) ^ 2 + 1 / 2 ≤ ((n : ℝ) + 1 / n) ^ 2 := by
        nlinarith [sq_nonneg (1 / (n : ℝ))]
      have hup : Real.sqrt ((n : ℝ) ^ 2 + 1 / 2) ≤ (n : ℝ) + 1 / n := by
        calc Real.sqrt ((n : ℝ) ^ 2 + 1 / 2) ≤ Real.sqrt (((n : ℝ) + 1 / n) ^ 2) :=
              Real.sqrt_le_sqrt hsq
          _ = (n : ℝ) + 1 / n := Real.sqrt_sq (by positivity)
      show Real.sqrt ((n : ℝ) ^ 2 + 1 / 2) - n ≤ 1 / n
      linarith
  have hw : Tendsto (fun n : ℕ => wrapMap (Real.sqrt ((n : ℝ) ^ 2 + 1 / 2))) atTop
      (𝓝 (wrapMap 0)) := by
    have h1 : Tendsto (fun n : ℕ => wrapMap (Real.sqrt ((n : ℝ) ^ 2 + 1 / 2) - n)) atTop
        (𝓝 (wrapMap 0)) :=
      (continuous_wrapMap.tendsto 0).comp hT
    refine h1.congr (fun n => ?_)
    exact wrapMap_eq_of_int _ _ (-(n : ℤ)) (by push_cast; ring)
  have hmem : wrapMap 0 ∈ closure (wrapMap '' A) := by
    refine mem_closure_of_tendsto hw (Eventually.of_forall fun n => ⟨Real.sqrt ((n : ℝ) ^ 2 + 1 / 2),
      ?_, rfl⟩)
    show (Real.sqrt ((n : ℝ) ^ 2 + 1 / 2)) ^ 2 - 1 / 2 ∈ Set.range (Int.cast : ℤ → ℝ)
    exact ⟨(n : ℤ) ^ 2, by rw [Real.sq_sqrt (by positivity)]; push_cast; ring⟩
  rw [hcl.closure_eq] at hmem
  obtain ⟨x, hx, hxe⟩ := hmem
  obtain ⟨k, hk⟩ := (wrapMap_ker_iff x 0).1 hxe
  obtain ⟨m, hm⟩ := (hx : x ^ 2 - 1 / 2 ∈ Set.range (Int.cast : ℤ → ℝ))
  have hxk : x = k := by linarith
  rw [hxk] at hm
  have key : (2 : ℤ) * (k ^ 2 - m) = 1 := by
    have : (2 : ℝ) * ((k : ℝ) ^ 2 - (m : ℝ)) = 1 := by linarith
    exact_mod_cast this
  have hdvd : (2 : ℤ) ∣ 1 := ⟨k ^ 2 - m, key.symm⟩
  norm_num at hdvd

/-- Engelking 2.4.11. The quotient of the real line by the relation `E(wrapMap)` is homeomorphic
to the circle. -/
theorem quotient_ker_wrapMap_homeomorphic_circle :
    Homeomorphic (Quotient (Setoid.ker wrapMap)) Circle :=
  homeomorphic_iff_nonempty.2 ⟨wrapHomeo⟩

/-- Engelking 2.4.11. The restriction `wrapMapI` of the wrapping map to the unit interval is a
closed mapping. -/
theorem wrapMapI_isClosedMapping : IsClosedMapping wrapMapI :=
  ⟨continuous_wrapMapI, fun A hA => continuous_wrapMapI.isClosedMap A hA⟩

/-- Engelking 2.4.11. The restriction `wrapMapI` of the wrapping map to the unit interval is not
an open mapping. -/
theorem wrapMapI_not_isOpenMapping : ¬ IsOpenMapping wrapMapI := by
  intro h
  have hAo : IsOpen {x : unitInterval | (x : ℝ) < 1 / 2} :=
    isOpen_lt continuous_subtype_val continuous_const
  have hU : IsOpen (wrapMap ⁻¹' (wrapMapI '' {x : unitInterval | (x : ℝ) < 1 / 2})) :=
    (h.2 _ hAo).preimage continuous_wrapMap
  have h0 : (0 : ℝ) ∈ wrapMap ⁻¹' (wrapMapI '' {x : unitInterval | (x : ℝ) < 1 / 2}) := by
    refine ⟨(0 : unitInterval), ?_, rfl⟩
    show ((0 : unitInterval) : ℝ) < 1 / 2
    norm_num
  obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.1 hU 0 h0
  have hm : 0 < min δ 1 := lt_min hδ one_pos
  have hmδ : min δ 1 ≤ δ := min_le_left _ _
  have hm1 : min δ 1 ≤ 1 := min_le_right _ _
  have ht : (-(min δ 1) / 2) ∈ Metric.ball (0 : ℝ) δ := by
    rw [Metric.mem_ball, Real.dist_eq, sub_zero, abs_lt]
    constructor <;> linarith
  obtain ⟨x, hx, hxt⟩ := hball ht
  obtain ⟨n, hn⟩ := (wrapMap_ker_iff (x : ℝ) (-(min δ 1) / 2)).1 hxt
  have hx0 : (0 : ℝ) ≤ x := x.2.1
  have hx1 : (x : ℝ) < 1 / 2 := hx
  have h1 : (0 : ℝ) < n := by linarith
  have h2 : (n : ℝ) < 1 := by linarith
  have h1' : (0 : ℤ) < n := by exact_mod_cast h1
  have h2' : n < 1 := by exact_mod_cast h2
  omega

theorem wrapMapI_surj : Function.Surjective wrapMapI := by
  intro c
  have hc : c ∈ wrapMap '' Icc (0 : ℝ) 1 := by
    rw [wrapMap_image_Icc]
    exact mem_univ _
  obtain ⟨t, ht, hct⟩ := hc
  exact ⟨⟨t, ht⟩, hct⟩

/-- Engelking 2.4.11. The restriction `wrapMapI` of the wrapping map to the unit interval is a
quotient mapping. -/
theorem wrapMapI_isQuotientMapping : IsQuotientMapping wrapMapI := by
  refine isQuotientMapping_iff.2 ⟨continuous_wrapMapI, ?_⟩
  exact continuous_wrapMapI.isClosedMap.isQuotientMap continuous_wrapMapI wrapMapI_surj

/-- Engelking 2.4.11. Two points of the unit interval are identified by `wrapMapI` exactly when
they are equal or they are the two endpoints `0` and `1`. -/
theorem wrapMapI_eq_iff (x y : unitInterval) :
    wrapMapI x = wrapMapI y ↔ x = y ∨ (x = 0 ∧ y = 1) ∨ (x = 1 ∧ y = 0) := by
  constructor
  · intro h
    obtain ⟨n, hn⟩ := (wrapMap_ker_iff (x : ℝ) (y : ℝ)).1 h
    have hx0 : (0 : ℝ) ≤ x := x.2.1
    have hx1 : (x : ℝ) ≤ 1 := x.2.2
    have hy0 : (0 : ℝ) ≤ y := y.2.1
    have hy1 : (y : ℝ) ≤ 1 := y.2.2
    have hnle : (n : ℝ) ≤ 1 := by linarith
    have hnge : (-1 : ℝ) ≤ n := by linarith
    have hnle' : n ≤ 1 := by exact_mod_cast hnle
    have hnge' : -1 ≤ n := by exact_mod_cast hnge
    interval_cases n
    · push_cast at hn
      have hx : (x : ℝ) = 0 := by linarith
      have hy : (y : ℝ) = 1 := by linarith
      right; left
      exact ⟨Subtype.ext (by rw [hx]; rfl), Subtype.ext (by rw [hy]; rfl)⟩
    · push_cast at hn
      left
      exact Subtype.ext (by linarith)
    · push_cast at hn
      have hx : (x : ℝ) = 1 := by linarith
      have hy : (y : ℝ) = 0 := by linarith
      right; right
      exact ⟨Subtype.ext (by rw [hx]; rfl), Subtype.ext (by rw [hy]; rfl)⟩
  · rintro (rfl | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩)
    · rfl
    · exact wrapMap_eq_of_int _ _ (-1) (by norm_num)
    · exact wrapMap_eq_of_int _ _ 1 (by norm_num)

/-- Engelking 2.4.11. The quotient of the unit interval by the relation `E(wrapMapI)` is
homeomorphic to the circle. -/
theorem quotient_ker_wrapMapI_homeomorphic_circle :
    Homeomorphic (Quotient (Setoid.ker wrapMapI)) Circle :=
  homeomorphic_quotient_ker_of_surj wrapMapI continuous_wrapMapI wrapMapI_surj

/-- Engelking 2.4.11. The Cartesian product `wrapMapI × wrapMapI` from `I²` onto the torus is a
quotient mapping. -/
theorem wrapMapI_prod_isQuotientMapping :
    IsQuotientMapping (Prod.map wrapMapI wrapMapI) := by
  have hc : Continuous (Prod.map wrapMapI wrapMapI) :=
    continuous_wrapMapI.prodMap continuous_wrapMapI
  have hs : Function.Surjective (Prod.map wrapMapI wrapMapI) :=
    wrapMapI_surj.prodMap wrapMapI_surj
  exact isQuotientMapping_iff.2 ⟨hc, hc.isClosedMap.isQuotientMap hc hs⟩

end Engelking
