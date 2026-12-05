import Engelking.Glossary.Ch1
import Engelking.Ch1.S1_2.I1_2_4
open Set Topology
namespace Engelking

/-! Outline. `L₁` is relatively discrete, so every subset of `L₁` is closed. The set `C` of
points of `L₂` with rational coordinates is countable and dense. If the plane were normal, each
`A ⊆ L₁` would get open sets `U_A ⊇ A` and `V_A ⊇ L₁ \ A` with `U_A ∩ V_A = ∅`, and `A ↦ C ∩ U_A`
would be injective on subsets of `L₁`. That gives an injection of the subsets of `ℝ` into the
subsets of the countable set `C`, which is impossible by cardinal arithmetic. -/

/-- The points of `L₂` (second coordinate positive) whose two coordinates are rational. -/
def niemytzkiRatPts : Set NiemytzkiPlane :=
  {z | 0 < z.1.2 ∧ (∃ q : ℚ, (q : ℝ) = z.1.1) ∧ ∃ r : ℚ, (r : ℝ) = z.1.2}

/-- An open subset of `ℝ × ℝ` containing a point with positive second coordinate contains a
point with rational coordinates and positive second coordinate. -/
theorem niemytzki_rat_in_open {O : Set (ℝ × ℝ)} (hO : IsOpen O) {p : ℝ × ℝ} (hp : p ∈ O)
    (hp2 : 0 < p.2) :
    ∃ q : ℚ × ℚ, (((q.1 : ℚ) : ℝ), ((q.2 : ℚ) : ℝ)) ∈ O ∧ (0 : ℝ) < ((q.2 : ℚ) : ℝ) := by
  have hdense : Dense (Set.range fun q : ℚ × ℚ => (((q.1 : ℚ) : ℝ), ((q.2 : ℚ) : ℝ))) :=
    Rat.denseRange_cast.prodMap Rat.denseRange_cast
  have hO' : IsOpen (O ∩ {w : ℝ × ℝ | 0 < w.2}) :=
    hO.inter (isOpen_lt continuous_const continuous_snd)
  obtain ⟨w, ⟨q, rfl⟩, hw⟩ := hdense.exists_mem_open hO' ⟨p, hp, hp2⟩
  exact ⟨q, hw.1, hw.2⟩

/-- A rational pair with positive second coordinate gives a point of `C`. -/
theorem niemytzki_mk_rat_mem {q : ℚ × ℚ} (h : (0 : ℝ) < ((q.2 : ℚ) : ℝ)) :
    (Subtype.mk (((q.1 : ℚ) : ℝ), ((q.2 : ℚ) : ℝ)) h.le : NiemytzkiPlane) ∈ niemytzkiRatPts :=
  ⟨h, ⟨q.1, rfl⟩, ⟨q.2, rfl⟩⟩

/-- Each point `x` of `L₁` has an open neighbourhood whose only point of `L₁` is `x`. -/
theorem niemytzki_open_nbhd_line {x : NiemytzkiPlane} (hx : x.1.2 = 0) :
    ∃ W : Set NiemytzkiPlane, IsOpen W ∧ x ∈ W ∧ ∀ y ∈ W, y.1.2 = 0 → y = x := by
  have hW : tangentDisc x.1.1 (1 / ((1 : ℕ) : ℝ)) ∪ {x} ∈ niemytzkiNbhd x :=
    Or.inl ⟨hx, 1, one_pos, rfl⟩
  refine ⟨tangentDisc x.1.1 (1 / ((1 : ℕ) : ℝ)) ∪ {x},
    ((niemytzkiNbhd_nbhdSystemAxioms.isNbhdSystem x).1 _ hW).1,
    Set.mem_union_right _ (mem_singleton x), ?_⟩
  rintro y (hy | hy) hy0
  · exfalso
    have hy' : (y.1.1 - x.1.1) ^ 2 + (y.1.2 - 1 / ((1 : ℕ) : ℝ)) ^ 2 < (1 / ((1 : ℕ) : ℝ)) ^ 2 :=
      hy
    rw [hy0] at hy'
    nlinarith [sq_nonneg (y.1.1 - x.1.1)]
  · exact hy

/-- Every subset of `L₁` is a closed subset of the Niemytzki plane. -/
theorem niemytzki_isClosed_of_subset_line {A : Set NiemytzkiPlane} (hA : A ⊆ niemytzkiL1) :
    IsClosed A := by
  rw [← closure_eq_iff_isClosed]
  apply Subset.antisymm _ subset_closure
  intro x hx
  have hL : x.1.2 = 0 := isClosed_niemytzkiLine.closure_subset_iff.2 hA hx
  obtain ⟨W, hWo, hxW, hWline⟩ := niemytzki_open_nbhd_line hL
  by_contra hxA
  obtain ⟨y, hyW, hyA⟩ := mem_closure_iff.1 hx W hWo hxW
  have hy0 : y.1.2 = 0 := hA hyA
  have hyx : y = x := hWline y hyW hy0
  subst hyx
  exact hxA hyA

/-- The set `C` of points of `L₂` with rational coordinates is dense in the Niemytzki plane. -/
theorem niemytzkiRatPts_dense : Dense niemytzkiRatPts := by
  rw [dense_iff_inter_open]
  intro U hU hne
  obtain ⟨z, hzU⟩ := hne
  obtain ⟨V, hV, hzV, hVU⟩ := (niemytzkiNbhd_nbhdSystemAxioms.isNbhdSystem z).2 U ⟨hU, hzU⟩
  have hV' : (z.1.2 = 0 ∧ ∃ i : ℕ, 0 < i ∧ V = tangentDisc z.1.1 (1 / (i : ℝ)) ∪ {z}) ∨
      (0 < z.1.2 ∧ ∃ i : ℕ, 0 < i ∧ V = centredDisc z (1 / (i : ℝ))) := hV
  have hmem : ∃ c ∈ niemytzkiRatPts, c ∈ V := by
    rcases hV' with ⟨_, i, hi, rfl⟩ | ⟨hz0, i, hi, rfl⟩
    · -- `z ∈ L₁`: use the tangent disc at `z` with radius `r = 1/i`.
      have hr : (0 : ℝ) < 1 / (i : ℝ) := one_div_pos.2 (by exact_mod_cast hi)
      obtain ⟨c, hc1, hc2⟩ := niemytzki_rat_in_open
        (O := {w : ℝ × ℝ | (w.1 - z.1.1) ^ 2 + (w.2 - 1 / (i : ℝ)) ^ 2 < (1 / (i : ℝ)) ^ 2})
        (isOpen_lt (by fun_prop) continuous_const)
        (p := (z.1.1, 1 / (i : ℝ)))
        (show (z.1.1 - z.1.1) ^ 2 + (1 / (i : ℝ) - 1 / (i : ℝ)) ^ 2 < (1 / (i : ℝ)) ^ 2 by
          nlinarith [pow_pos hr 2])
        hr
      exact ⟨_, niemytzki_mk_rat_mem hc2,
        Set.mem_union_left _ (show _ ∈ tangentDisc z.1.1 (1 / (i : ℝ)) from hc1)⟩
    · -- `z ∈ L₂`: use a centred disc at `z`.
      have hr : (0 : ℝ) < 1 / (i : ℝ) := one_div_pos.2 (by exact_mod_cast hi)
      obtain ⟨c, hc1, hc2⟩ := niemytzki_rat_in_open
        (O := {w : ℝ × ℝ | (w.1 - z.1.1) ^ 2 + (w.2 - z.1.2) ^ 2 < (1 / (i : ℝ)) ^ 2})
        (isOpen_lt (by fun_prop) continuous_const)
        (p := z.1)
        (show (z.1.1 - z.1.1) ^ 2 + (z.1.2 - z.1.2) ^ 2 < (1 / (i : ℝ)) ^ 2 by
          nlinarith [pow_pos hr 2])
        hz0
      exact ⟨_, niemytzki_mk_rat_mem hc2, (show _ ∈ centredDisc z (1 / (i : ℝ)) from hc1)⟩
  obtain ⟨c, hcC, hcV⟩ := hmem
  exact ⟨c, hVU hcV, hcC⟩

/-- The set `C` is countable. -/
theorem niemytzkiRatPts_countable : niemytzkiRatPts.Countable := by
  have hR : (Set.range fun q : ℚ × ℚ => (((q.1 : ℚ) : ℝ), ((q.2 : ℚ) : ℝ))).Countable :=
    Set.countable_range _
  have hinj : Function.Injective (fun z : NiemytzkiPlane => z.1) := fun a b h => Subtype.ext h
  have hpre := hR.preimage hinj
  refine Set.Countable.mono ?_ hpre
  rintro z ⟨_, ⟨q1, hq1⟩, ⟨q2, hq2⟩⟩
  exact ⟨(q1, q2), Prod.ext hq1 hq2⟩

/-- Engelking 1.5.10. The Niemytzki plane `L` is not a normal space. -/
theorem not_isNormalSpace_niemytzkiPlane : ¬ IsNormalSpace NiemytzkiPlane := by
  intro hN
  obtain ⟨-, hsep⟩ := hN
  -- Normality applied to `A` and `L₁ \ A`, for every `A ⊆ L₁`.
  have hsplit : ∀ A : Set NiemytzkiPlane, A ⊆ niemytzkiL1 →
      ∃ U V : Set NiemytzkiPlane, IsOpen U ∧ IsOpen V ∧ A ⊆ U ∧ niemytzkiL1 \ A ⊆ V ∧
        U ∩ V = ∅ := by
    intro A hA
    have hcA : IsClosed A := niemytzki_isClosed_of_subset_line hA
    have hcB : IsClosed (niemytzkiL1 \ A) :=
      niemytzki_isClosed_of_subset_line (sdiff_subset)
    have hd : A ∩ (niemytzkiL1 \ A) = ∅ := by simp
    obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ := hsep A (niemytzkiL1 \ A) hcA hcB hd
    exact ⟨U, V, hU, hV, hAU, hBV, hUV⟩
  choose! U V hUo hVo hAU hBV hUV using hsplit
  set C := niemytzkiRatPts with hCdef
  -- Points of `L₁` of the form `(r, 0)`, indexed by `ℝ`.
  obtain ⟨e, he_inj, he⟩ : ∃ e : ℝ → NiemytzkiPlane, Function.Injective e ∧
      ∀ r, (e r).1.2 = 0 :=
    ⟨fun r => Subtype.mk (r, 0) le_rfl, fun a b h => by
      have h1 := congrArg (fun p : NiemytzkiPlane => p.1.1) h
      simpa using h1, fun r => rfl⟩
  have heL : ∀ S : Set ℝ, e '' S ⊆ niemytzkiL1 := by
    rintro S _ ⟨r, -, rfl⟩
    exact he r
  -- Key separation fact: a point of `A \ B` yields a point of `C` in `U_A \ U_B`.
  have one : ∀ A B : Set NiemytzkiPlane, A ⊆ niemytzkiL1 → B ⊆ niemytzkiL1 →
      ∀ x ∈ A, x ∉ B → ∃ c ∈ C, c ∈ U A ∧ c ∉ U B := by
    intro A B hA hB x hxA hxB
    have hxUA : x ∈ U A := hAU A hA hxA
    have hxVB : x ∈ V B := hBV B hB ⟨hA hxA, hxB⟩
    obtain ⟨c, hcC, hcW⟩ :=
      niemytzkiRatPts_dense.exists_mem_open ((hUo A hA).inter (hVo B hB)) ⟨x, hxUA, hxVB⟩
    refine ⟨c, hcC, hcW.1, fun hcUB => ?_⟩
    have hc : c ∈ U B ∩ V B := ⟨hcUB, hcW.2⟩
    rw [hUV B hB] at hc
    simp at hc
  -- Injectivity of `A ↦ C ∩ U_A` on subsets of `L₁`.
  have hkey : ∀ A B : Set NiemytzkiPlane, A ⊆ niemytzkiL1 → B ⊆ niemytzkiL1 →
      (∀ c ∈ C, (c ∈ U A ↔ c ∈ U B)) → A = B := by
    intro A B hA hB hEq
    apply Set.ext
    intro x
    constructor
    · intro hxA
      by_contra hxB
      obtain ⟨c, hcC, hc1, hc2⟩ := one A B hA hB x hxA hxB
      exact hc2 ((hEq c hcC).1 hc1)
    · intro hxB
      by_contra hxA
      obtain ⟨c, hcC, hc1, hc2⟩ := one B A hB hA x hxB hxA
      exact hc2 ((hEq c hcC).2 hc1)
  -- The injection `Set ℝ → Set C`.
  let G : Set ℝ → Set ↥C := fun S => Subtype.val ⁻¹' U (e '' S)
  have hG : Function.Injective G := by
    intro S T hST
    have hEq : ∀ c ∈ C, (c ∈ U (e '' S) ↔ c ∈ U (e '' T)) := by
      intro c hc
      exact Set.ext_iff.1 hST ⟨c, hc⟩
    have hImg : e '' S = e '' T :=
      hkey (e '' S) (e '' T) (heL S) (heL T) hEq
    exact Set.image_injective.2 he_inj hImg
  -- Cardinal arithmetic gives the contradiction.
  have : Countable ↥C := niemytzkiRatPts_countable.to_subtype
  have hcard : Cardinal.mk (Set ℝ) ≤ Cardinal.mk (Set ↥C) := Cardinal.mk_le_of_injective hG
  have hCc : Cardinal.mk ↥C ≤ Cardinal.aleph0 := Cardinal.mk_le_aleph0
  rw [Cardinal.mk_set, Cardinal.mk_set, Cardinal.mk_real] at hcard
  have h2 : (2 : Cardinal) ^ Cardinal.mk ↥C ≤ 2 ^ Cardinal.aleph0 :=
    Cardinal.power_le_power_left two_ne_zero hCc
  have h3 := hcard.trans h2
  rw [Cardinal.two_power_aleph0] at h3
  exact absurd h3 (not_le.2 (Cardinal.cantor _))

end Engelking
