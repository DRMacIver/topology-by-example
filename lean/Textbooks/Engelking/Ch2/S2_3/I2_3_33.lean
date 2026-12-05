import Engelking.Glossary.Ch2

open Set Topology

namespace Engelking

/-- Engelking 2.3.33. The identity map `id_ℝ` is an open mapping of `ℝ` into itself. This is the
hypothesis on the factors in the example. -/
theorem isOpenMapping_id_real : IsOpenMapping (id : ℝ → ℝ) :=
  ⟨continuous_id, fun A hA => by rw [Set.image_id]; exact hA⟩

/-- Engelking 2.3.33. The diagonal `f = id_ℝ Δ id_ℝ : ℝ → ℝ²` of the identity maps has range
that is not open in the plane `ℝ² = Fin 2 → ℝ`. -/
theorem not_isOpen_range_diagonalMap_id_real :
    ¬ IsOpen (Set.range (diagonalMap (S := Fin 2) (Y := fun _ : Fin 2 => ℝ) fun _ => id)) := by
  intro h
  -- Pull the range back along the line `t ↦ (t, 0)`: the preimage is `{0}`, which is not open.
  have hc : Continuous (fun t : ℝ => (![t, 0] : Fin 2 → ℝ)) := by
    refine continuous_pi fun i => ?_
    fin_cases i
    · exact continuous_id
    · exact continuous_const
  have hpre : (fun t : ℝ => (![t, 0] : Fin 2 → ℝ)) ⁻¹'
      Set.range (diagonalMap (S := Fin 2) (Y := fun _ : Fin 2 => ℝ) fun _ => id) = {0} := by
    ext t
    simp only [mem_preimage, mem_range, mem_singleton_iff]
    constructor
    · rintro ⟨x, hx⟩
      have h0 := congrFun hx 0
      have h1 := congrFun hx 1
      change x = t at h0
      change x = (0 : ℝ) at h1
      linarith
    · rintro rfl
      exact ⟨0, by funext i; fin_cases i <;> rfl⟩
  have hopen := h.preimage hc
  rw [hpre] at hopen
  exact not_isOpen_singleton (0 : ℝ) hopen

/-- Engelking 2.3.33. The diagonal of two open mappings need not be an open mapping: for the
diagonal `id_ℝ Δ id_ℝ : ℝ → ℝ²` of identity maps, the diagonal map is not open. -/
theorem not_isOpenMapping_diagonalMap_id_real :
    ¬ IsOpenMapping (diagonalMap (S := Fin 2) (Y := fun _ : Fin 2 => ℝ) fun _ => id) := by
  intro h
  apply not_isOpen_range_diagonalMap_id_real
  rw [← Set.image_univ]
  exact h.2 univ isOpen_univ

/-- Engelking 2.3.33. The restriction of the diagonal `id_ℝ Δ id_ℝ` to `ℝ`, viewed as a map onto
its image, is a homeomorphism. -/
theorem diagonalMap_id_real_corestriction_isHomeomorph :
    ∃ h : ℝ ≃ₜ Set.range (diagonalMap (S := Fin 2) (Y := fun _ : Fin 2 => ℝ) fun _ => id),
      ⇑h = Set.rangeFactorization (diagonalMap (S := Fin 2) (Y := fun _ : Fin 2 => ℝ) fun _ => id) := by
  have hemb : Topology.IsEmbedding
      (diagonalMap (S := Fin 2) (Y := fun _ : Fin 2 => ℝ) fun _ => id) := by
    refine Function.LeftInverse.isEmbedding (f := fun p : Fin 2 → ℝ => p 0) ?_ ?_ ?_
    · intro x
      rfl
    · exact continuous_apply 0
    · exact continuous_pi fun _ => continuous_id
  exact ⟨hemb.toHomeomorph, rfl⟩

/-- Engelking 2.3.33. The restriction of the diagonal `id_ℝ Δ id_ℝ` to `ℝ`, viewed as a map onto
its image, is an open mapping in Engelking's sense (continuous and open). -/
theorem diagonalMap_id_real_corestriction_isOpenMapping :
    IsOpenMapping (Set.rangeFactorization
      (diagonalMap (S := Fin 2) (Y := fun _ : Fin 2 => ℝ) fun _ => id)) := by
  obtain ⟨h, hh⟩ := diagonalMap_id_real_corestriction_isHomeomorph
  rw [← hh]
  exact ⟨h.continuous, h.isOpenMap⟩

/-! Helpers for the last item. `tentI` is a tent map and `zigI` a three-piece zigzag of `I` onto
itself; each piece of either map is a bijection onto `I` with slope `±2` or `±3`. -/

private lemma abs_sub_le_helper {a b k : ℝ} (hk : 0 ≤ k) (h : a = k * b ∨ a = -(k * b)) :
    |a| ≤ k * |b| := by
  rcases h with h | h <;> rw [h] <;> simp [abs_mul, abs_of_nonneg hk]

/-- The tent map: `t ↦ 2t` on `[0, 1/2]` and `t ↦ 2 - 2t` on `[1/2, 1]`. -/
private noncomputable def tentI (t : unitInterval) : unitInterval :=
  ⟨if (t : ℝ) ≤ 1 / 2 then 2 * (t : ℝ) else 2 - 2 * (t : ℝ), by
    have h0 : (0 : ℝ) ≤ t := t.2.1
    have h1 : (t : ℝ) ≤ 1 := t.2.2
    rw [Set.mem_Icc]
    split_ifs <;> constructor <;> linarith⟩

private theorem tentI_of_le (t : unitInterval) (h : (t : ℝ) ≤ 1 / 2) :
    ((tentI t : unitInterval) : ℝ) = 2 * (t : ℝ) := by
  show (if (t : ℝ) ≤ 1 / 2 then 2 * (t : ℝ) else 2 - 2 * (t : ℝ)) = 2 * (t : ℝ)
  simp only [h, ↓reduceIte]

private theorem tentI_of_gt (t : unitInterval) (h : 1 / 2 < (t : ℝ)) :
    ((tentI t : unitInterval) : ℝ) = 2 - 2 * (t : ℝ) := by
  show (if (t : ℝ) ≤ 1 / 2 then 2 * (t : ℝ) else 2 - 2 * (t : ℝ)) = 2 - 2 * (t : ℝ)
  have h' : ¬ (t : ℝ) ≤ 1 / 2 := not_le.mpr h
  simp only [h', ↓reduceIte]

/-- The zigzag: `t ↦ 3t` on `[0, 1/3]`, `t ↦ 2 - 3t` on `[1/3, 2/3]`, `t ↦ 3t - 2` on `[2/3, 1]`. -/
private noncomputable def zigI (t : unitInterval) : unitInterval :=
  ⟨if (t : ℝ) ≤ 1 / 3 then 3 * (t : ℝ) else if (t : ℝ) ≤ 2 / 3 then 2 - 3 * (t : ℝ)
    else 3 * (t : ℝ) - 2, by
    have h0 : (0 : ℝ) ≤ t := t.2.1
    have h1 : (t : ℝ) ≤ 1 := t.2.2
    rw [Set.mem_Icc]
    split_ifs <;> constructor <;> linarith⟩

private theorem zigI_of_le (t : unitInterval) (h : (t : ℝ) ≤ 1 / 3) :
    ((zigI t : unitInterval) : ℝ) = 3 * (t : ℝ) := by
  show (if (t : ℝ) ≤ 1 / 3 then 3 * (t : ℝ) else if (t : ℝ) ≤ 2 / 3 then 2 - 3 * (t : ℝ)
    else 3 * (t : ℝ) - 2) = 3 * (t : ℝ)
  simp only [h, ↓reduceIte]

private theorem zigI_of_mid (t : unitInterval) (h1 : 1 / 3 < (t : ℝ)) (h2 : (t : ℝ) ≤ 2 / 3) :
    ((zigI t : unitInterval) : ℝ) = 2 - 3 * (t : ℝ) := by
  show (if (t : ℝ) ≤ 1 / 3 then 3 * (t : ℝ) else if (t : ℝ) ≤ 2 / 3 then 2 - 3 * (t : ℝ)
    else 3 * (t : ℝ) - 2) = 2 - 3 * (t : ℝ)
  have h1' : ¬ (t : ℝ) ≤ 1 / 3 := not_le.mpr h1
  simp only [h1', h2, ↓reduceIte]

private theorem zigI_of_gt (t : unitInterval) (h : 2 / 3 < (t : ℝ)) :
    ((zigI t : unitInterval) : ℝ) = 3 * (t : ℝ) - 2 := by
  show (if (t : ℝ) ≤ 1 / 3 then 3 * (t : ℝ) else if (t : ℝ) ≤ 2 / 3 then 2 - 3 * (t : ℝ)
    else 3 * (t : ℝ) - 2) = 3 * (t : ℝ) - 2
  have h1' : ¬ (t : ℝ) ≤ 1 / 3 := by
    have : (1 : ℝ) / 3 < 2 / 3 := by norm_num
    intro hc; linarith
  have h2' : ¬ (t : ℝ) ≤ 2 / 3 := not_le.mpr h
  simp only [h1', h2', ↓reduceIte]

private theorem continuous_tentI : Continuous tentI := by
  unfold tentI
  refine Continuous.subtype_mk ?_ _
  exact Continuous.if_le (by fun_prop) (by fun_prop) (by fun_prop) (by fun_prop)
    (fun t (ht : (t : ℝ) = 1 / 2) => by
      show 2 * (t : ℝ) = 2 - 2 * (t : ℝ)
      linarith)

private theorem continuous_zigI : Continuous zigI := by
  unfold zigI
  refine Continuous.subtype_mk ?_ _
  refine Continuous.if_le (by fun_prop) ?_ (by fun_prop) (by fun_prop)
    (fun t (ht : (t : ℝ) = 1 / 3) => ?_)
  · refine Continuous.if_le (by fun_prop) (by fun_prop) (by fun_prop) (by fun_prop)
      (fun t (ht : (t : ℝ) = 2 / 3) => ?_)
    show 2 - 3 * (t : ℝ) = 3 * (t : ℝ) - 2
    linarith
  · show 3 * (t : ℝ) = if (t : ℝ) ≤ 2 / 3 then 2 - 3 * (t : ℝ) else 3 * (t : ℝ) - 2
    have h2 : (t : ℝ) ≤ 2 / 3 := by linarith
    simp only [h2, ↓reduceIte]
    linarith

/-- Openness criterion: if preimages of nearby points can be chosen with Lipschitz control, then
the map is open. -/
private theorem isOpenMapping_of_lift (f : unitInterval → unitInterval) (k : ℝ) (hk : 0 < k)
    (hcont : Continuous f)
    (hlift : ∀ x z : unitInterval, ∃ u : unitInterval, f u = z ∧ dist u x ≤ k * dist z (f x)) :
    IsOpenMapping f := by
  refine ⟨hcont, fun A hA => ?_⟩
  rw [Metric.isOpen_iff]
  rintro _ ⟨x, hx, rfl⟩
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hA x hx
  refine ⟨ε / k, div_pos hε hk, fun z hz => ?_⟩
  obtain ⟨u, hu, hdist⟩ := hlift x z
  have hz' : dist z (f x) < ε / k := Metric.mem_ball.mp hz
  have hlt : k * dist z (f x) < ε := by
    have := mul_lt_mul_of_pos_left hz' hk
    rwa [mul_div_cancel₀ ε hk.ne'] at this
  have hux : u ∈ A := hball (Metric.mem_ball.mpr (lt_of_le_of_lt hdist hlt))
  exact ⟨u, hux, hu⟩

private theorem tentI_lift (x z : unitInterval) :
    ∃ u : unitInterval, tentI u = z ∧ dist u x ≤ (1 / 2) * dist z (tentI x) := by
  have hx0 : (0 : ℝ) ≤ x := x.2.1
  have hx1 : (x : ℝ) ≤ 1 := x.2.2
  have hz0 : (0 : ℝ) ≤ z := z.2.1
  have hz1 : (z : ℝ) ≤ 1 := z.2.2
  rcases le_or_gt (x : ℝ) (1 / 2) with hx | hx
  · have hm : (z : ℝ) / 2 ∈ Set.Icc (0 : ℝ) 1 := ⟨by linarith, by linarith⟩
    refine ⟨⟨(z : ℝ) / 2, hm⟩, Subtype.ext ?_, ?_⟩
    · rw [tentI_of_le ⟨(z : ℝ) / 2, hm⟩ (by show (z : ℝ) / 2 ≤ 1 / 2; linarith)]
      show 2 * ((z : ℝ) / 2) = z
      ring
    · rw [Subtype.dist_eq, Subtype.dist_eq, Real.dist_eq, Real.dist_eq, tentI_of_le x hx]
      refine abs_sub_le_helper (k := 1 / 2) (by norm_num) (Or.inl ?_)
      show (z : ℝ) / 2 - x = 1 / 2 * ((z : ℝ) - 2 * x)
      ring
  · have hm : 1 - (z : ℝ) / 2 ∈ Set.Icc (0 : ℝ) 1 := ⟨by linarith, by linarith⟩
    refine ⟨⟨1 - (z : ℝ) / 2, hm⟩, ?_, ?_⟩
    · apply Subtype.ext
      by_cases hc : 1 - (z : ℝ) / 2 ≤ 1 / 2
      · rw [tentI_of_le ⟨1 - (z : ℝ) / 2, hm⟩ hc]
        show 2 * (1 - (z : ℝ) / 2) = z
        linarith
      · rw [tentI_of_gt ⟨1 - (z : ℝ) / 2, hm⟩ (not_le.mp hc)]
        show 2 - 2 * (1 - (z : ℝ) / 2) = z
        ring
    · rw [Subtype.dist_eq, Subtype.dist_eq, Real.dist_eq, Real.dist_eq, tentI_of_gt x hx]
      refine abs_sub_le_helper (k := 1 / 2) (by norm_num) (Or.inr ?_)
      show 1 - (z : ℝ) / 2 - x = -(1 / 2 * ((z : ℝ) - (2 - 2 * x)))
      ring

private theorem zigI_lift (x z : unitInterval) :
    ∃ u : unitInterval, zigI u = z ∧ dist u x ≤ (1 / 3) * dist z (zigI x) := by
  have hx0 : (0 : ℝ) ≤ x := x.2.1
  have hx1 : (x : ℝ) ≤ 1 := x.2.2
  have hz0 : (0 : ℝ) ≤ z := z.2.1
  have hz1 : (z : ℝ) ≤ 1 := z.2.2
  rcases le_or_gt (x : ℝ) (1 / 3) with hx | hx
  · have hm : (z : ℝ) / 3 ∈ Set.Icc (0 : ℝ) 1 := ⟨by linarith, by linarith⟩
    refine ⟨⟨(z : ℝ) / 3, hm⟩, Subtype.ext ?_, ?_⟩
    · rw [zigI_of_le ⟨(z : ℝ) / 3, hm⟩ (by show (z : ℝ) / 3 ≤ 1 / 3; linarith)]
      show 3 * ((z : ℝ) / 3) = z
      ring
    · rw [Subtype.dist_eq, Subtype.dist_eq, Real.dist_eq, Real.dist_eq, zigI_of_le x hx]
      refine abs_sub_le_helper (k := 1 / 3) (by norm_num) (Or.inl ?_)
      show (z : ℝ) / 3 - x = 1 / 3 * ((z : ℝ) - 3 * x)
      ring
  · rcases le_or_gt (x : ℝ) (2 / 3) with hx2 | hx2
    · have hm : (2 - (z : ℝ)) / 3 ∈ Set.Icc (0 : ℝ) 1 := ⟨by linarith, by linarith⟩
      refine ⟨⟨(2 - (z : ℝ)) / 3, hm⟩, Subtype.ext ?_, ?_⟩
      · by_cases hc : (2 - (z : ℝ)) / 3 ≤ 1 / 3
        · rw [zigI_of_le ⟨(2 - (z : ℝ)) / 3, hm⟩ hc]
          show 3 * ((2 - (z : ℝ)) / 3) = z
          linarith
        · rw [zigI_of_mid ⟨(2 - (z : ℝ)) / 3, hm⟩ (not_le.mp hc)
            (by show (2 - (z : ℝ)) / 3 ≤ 2 / 3; linarith)]
          show 2 - 3 * ((2 - (z : ℝ)) / 3) = z
          ring
      · rw [Subtype.dist_eq, Subtype.dist_eq, Real.dist_eq, Real.dist_eq,
          zigI_of_mid x hx hx2]
        refine abs_sub_le_helper (k := 1 / 3) (by norm_num) (Or.inr ?_)
        show (2 - (z : ℝ)) / 3 - x = -(1 / 3 * ((z : ℝ) - (2 - 3 * x)))
        ring
    · have hm : ((z : ℝ) + 2) / 3 ∈ Set.Icc (0 : ℝ) 1 := ⟨by linarith, by linarith⟩
      refine ⟨⟨((z : ℝ) + 2) / 3, hm⟩, Subtype.ext ?_, ?_⟩
      · by_cases hc : ((z : ℝ) + 2) / 3 ≤ 2 / 3
        · rw [zigI_of_mid ⟨((z : ℝ) + 2) / 3, hm⟩
            (by show 1 / 3 < ((z : ℝ) + 2) / 3; linarith) hc]
          show 2 - 3 * (((z : ℝ) + 2) / 3) = z
          linarith
        · rw [zigI_of_gt ⟨((z : ℝ) + 2) / 3, hm⟩ (not_le.mp hc)]
          show 3 * (((z : ℝ) + 2) / 3) - 2 = z
          ring
      · rw [Subtype.dist_eq, Subtype.dist_eq, Real.dist_eq, Real.dist_eq, zigI_of_gt x hx2]
        refine abs_sub_le_helper (k := 1 / 3) (by norm_num) (Or.inl ?_)
        show ((z : ℝ) + 2) / 3 - x = 1 / 3 * ((z : ℝ) - (3 * x - 2))
        ring

private theorem isOpenMapping_tentI : IsOpenMapping tentI :=
  isOpenMapping_of_lift tentI (1 / 2) (by norm_num) continuous_tentI tentI_lift

private theorem isOpenMapping_zigI : IsOpenMapping zigI :=
  isOpenMapping_of_lift zigI (1 / 3) (by norm_num) continuous_zigI zigI_lift

/-- Engelking 2.3.33. There exist two open mappings `f₁, f₂` of the unit interval `I` into itself
such that the restriction to `I` of their diagonal `f₁ Δ f₂` is not an open mapping onto its
image (in Engelking's sense, so the negation includes failure of continuity). -/
theorem exists_open_mappings_diagonal_corestriction_not_isOpenMapping :
    ∃ f₁ f₂ : unitInterval → unitInterval,
      IsOpenMapping f₁ ∧ IsOpenMapping f₂ ∧
        ¬ IsOpenMapping (Set.rangeFactorization
          (diagonalMap (S := Fin 2) (Y := fun _ : Fin 2 => unitInterval) ![f₁, f₂])) := by
  -- Take `f₁` the tent map and `f₂` the zigzag. Then `g = f₁ Δ f₂` identifies `1/6` and `5/6`.
  -- The set `U = [0, 1/2)` is open, and near `5/6` the image `g(U)` misses points of `g(I)`,
  -- so `g(U)` is not open in `g(I)`.
  refine ⟨tentI, zigI, isOpenMapping_tentI, isOpenMapping_zigI, ?_⟩
  intro hopen
  have hsame : ∀ a b : unitInterval,
      Set.rangeFactorization (diagonalMap (S := Fin 2) (Y := fun _ : Fin 2 => unitInterval)
        ![tentI, zigI]) a =
      Set.rangeFactorization (diagonalMap (S := Fin 2) (Y := fun _ : Fin 2 => unitInterval)
        ![tentI, zigI]) b → tentI a = tentI b ∧ zigI a = zigI b := by
    intro a b hab
    have h2 := congrArg Subtype.val hab
    exact ⟨congrFun h2 0, congrFun h2 1⟩
  set h := Set.rangeFactorization (diagonalMap (S := Fin 2) (Y := fun _ : Fin 2 => unitInterval)
    ![tentI, zigI]) with hh
  obtain ⟨p16, hp16⟩ : ∃ p : unitInterval, (p : ℝ) = 1 / 6 :=
    ⟨⟨1 / 6, ⟨by norm_num, by norm_num⟩⟩, rfl⟩
  obtain ⟨p56, hp56⟩ : ∃ p : unitInterval, (p : ℝ) = 5 / 6 :=
    ⟨⟨5 / 6, ⟨by norm_num, by norm_num⟩⟩, rfl⟩
  have htent : tentI p16 = tentI p56 := by
    apply Subtype.ext
    rw [tentI_of_le p16 (by rw [hp16]; norm_num), tentI_of_gt p56 (by rw [hp56]; norm_num),
      hp16, hp56]
    norm_num
  have hzig : zigI p16 = zigI p56 := by
    apply Subtype.ext
    rw [zigI_of_le p16 (by rw [hp16]; norm_num), zigI_of_gt p56 (by rw [hp56]; norm_num),
      hp16, hp56]
    norm_num
  have hval : h p16 = h p56 := by
    apply Subtype.ext
    funext i
    fin_cases i
    · exact htent
    · exact hzig
  have hU : IsOpen {t : unitInterval | (t : ℝ) < 1 / 2} :=
    isOpen_lt continuous_subtype_val continuous_const
  have hS : IsOpen (h ⁻¹' (h '' {t : unitInterval | (t : ℝ) < 1 / 2})) :=
    (hopen.2 _ hU).preimage hopen.1
  have hmem : p56 ∈ h ⁻¹' (h '' {t : unitInterval | (t : ℝ) < 1 / 2}) := by
    refine ⟨p16, ?_, hval⟩
    show (p16 : ℝ) < 1 / 2
    rw [hp16]
    norm_num
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hS p56 hmem
  set η : ℝ := min (ε / 2) (1 / 12) with hη_def
  have hη : 0 < η := lt_min (half_pos hε) (by norm_num)
  have hηε : η ≤ ε / 2 := min_le_left _ _
  have hη12 : η ≤ 1 / 12 := min_le_right _ _
  obtain ⟨p, hp⟩ : ∃ p : unitInterval, (p : ℝ) = 5 / 6 + η :=
    ⟨⟨5 / 6 + η, ⟨by linarith, by linarith⟩⟩, rfl⟩
  have hpball : p ∈ Metric.ball p56 ε := by
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, hp, hp56]
    rw [show 5 / 6 + η - 5 / 6 = η by ring, abs_of_pos hη]
    linarith
  obtain ⟨u, hu, hup⟩ := hball hpball
  have hu' : (u : ℝ) < 1 / 2 := hu
  obtain ⟨hte, hze⟩ := hsame u p hup
  have hte' : (tentI u : ℝ) = (tentI p : ℝ) := congrArg Subtype.val hte
  have hze' : (zigI u : ℝ) = (zigI p : ℝ) := congrArg Subtype.val hze
  have e1 : ((tentI u : unitInterval) : ℝ) = 2 * (u : ℝ) := tentI_of_le u hu'.le
  have e2 : ((tentI p : unitInterval) : ℝ) = 2 - 2 * (p : ℝ) :=
    tentI_of_gt p (by rw [hp]; linarith)
  have hu_le : (u : ℝ) ≤ 1 / 3 := by
    rw [hp] at e2
    linarith
  have e3 : ((zigI u : unitInterval) : ℝ) = 3 * (u : ℝ) := zigI_of_le u hu_le
  have e4 : ((zigI p : unitInterval) : ℝ) = 3 * (p : ℝ) - 2 :=
    zigI_of_gt p (by rw [hp]; linarith)
  rw [hp] at e2 e4
  linarith

end Engelking
