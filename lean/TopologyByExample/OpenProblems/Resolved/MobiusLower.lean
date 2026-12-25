/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.MobiusCount

/-!
# The two-dimensional orbit space

The sequences of signs act on the set `X` of all points of the iterated function system. A quotient
space of `X` whose fibres are the orbits does not have covering dimension at most one: a cover of
order two would give a colouring that contradicts the count of the changes of colour along the
boundary of the square.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function Filter Topology Uniformity

namespace TopologyByExample.OpenProblems.Resolved.Mobius

theorem sg_mul (e e' : Bool) : sg e * sg e' = sg (e == e') := by cases e <;> cases e' <;> simp [sg]

theorem act_act (h h' : ℕ → Bool) (z : Z) : act h (act h' z) = act (fun n ↦ h n == h' n) z := by
  refine Prod.ext rfl (funext fun n ↦ ?_)
  change sg (h n) • sg (h' n) • z.2 n = sg (h n == h' n) • z.2 n
  rw [smul_smul, sg_mul]

theorem act_pt (h : ℕ → Bool) (k : ℕ → Letter) :
    act h (pt k) = pt fun n ↦ ((k n).1, h n == (k n).2) := by
  refine Prod.ext rfl (funext fun n ↦ ?_)
  change sg (h n) • sg (k n).2 • U (k n).1 _ = sg (h n == (k n).2) • U (k n).1 _
  rw [smul_smul, sg_mul]
  rfl

theorem act_mem (h : ℕ → Bool) {z : Z} (hz : z ∈ X) : act h z ∈ X := by
  obtain ⟨k, rfl⟩ := hz
  exact ⟨_, (act_pt h k).symm⟩

theorem opl_mem (σ : List Letter) {z : Z} (hz : z ∈ X) : opl σ z ∈ X := by
  induction σ with
  | nil => exact hz
  | cons x σ ih =>
    obtain ⟨k, hk⟩ := ih
    refine ⟨cons x k, ?_⟩
    rw [pt_eq]
    exact congrArg (op x) hk

/-- Every point of the boundary of the square is on the lower side of a chart. -/
theorem exists_lower (q : Q) (hq : ‖q.val‖ = 1) :
    ∃ (a : Fin 16) (q' : Q), ‖q'.val‖ = 1 ∧ q = Φ a q' ∧ U a q' = (1, 0) := by
  obtain ⟨s, h0, h1, h2⟩ := exists_b hq
  obtain ⟨a, t, ht0, ht1, h3⟩ : ∃ (a : Fin 16) (t : ℝ), 0 ≤ t ∧ t ≤ 1 ∧
      s = ((a : ℕ) + t) / 16 := by
    rcases h1.eq_or_lt with rfl | h1
    · exact ⟨15, 1, by norm_num, by norm_num, by
        have h : (((15 : Fin 16) : ℕ) : ℝ) = 15 := rfl
        rw [h]
        norm_num⟩
    · have h4 := Nat.floor_le (show 0 ≤ 16 * s by linarith)
      have h5 := Nat.lt_floor_add_one (16 * s)
      refine ⟨⟨⌊16 * s⌋₊, (Nat.floor_lt (by linarith)).2 (by push_cast; linarith)⟩,
        16 * s - ⌊16 * s⌋₊, by linarith, by linarith, ?_⟩
      dsimp only
      ring
  have h4 := op_bottom a ht0 ht1
  refine ⟨a, bQ ((((0 : Fin 4) : ℕ) + t) / 4), norm_b _, ?_, ?_⟩
  · refine Eq.trans (Subtype.ext ?_) (congrArg Prod.fst h4).symm
    rw [← h2, h3]
    rfl
  · have h5 := congrFun (congrArg Prod.snd h4) 0
    change sg true • U a _ = (1, 0) at h5
    rwa [sg_true, one_smul] at h5

/-- The boundary of the square is a subset of `X`. -/
theorem boundary_mem (q : Q) (hq : ‖q.val‖ = 1) : ((q, one) : Z) ∈ X := by
  let B : Type := {q : Q // ‖q.val‖ = 1}
  have h1 (q : B) : ∃ (a : Fin 16) (q' : B), q.val = Φ a q'.val ∧ U a q'.val = (1, 0) := by
    obtain ⟨a, q', h, h1, h2⟩ := exists_lower q.val q.property
    exact ⟨a, ⟨q', h⟩, h1, h2⟩
  choose a f h2 h3 using h1
  let r (n : ℕ) : B := f^[n] ⟨q, hq⟩
  have h4 (m : ℕ) : L (tl m fun n ↦ a (r n)) = (r m).val := by
    refine (L_unique (q := fun n ↦ (r (n + m)).val) fun n ↦ ?_).trans (by rw [zero_add])
    change (r (n + m)).val = Φ (a (r (n + m))) (r (n + 1 + m)).val
    rw [show r (n + 1 + m) = f (r (n + m)) by
      rw [show n + 1 + m = n + m + 1 by ring]
      exact iterate_succ_apply' f _ _]
    exact h2 _
  refine ⟨fun n ↦ (a (r n), true), Prod.ext (h4 0) (funext fun n ↦ ?_)⟩
  change sg true • U (a (r n)) (L (tl (n + 1) fun n ↦ a (r n))) = (1, 0)
  rw [h4, sg_true, one_smul, show r (n + 1) = f (r n) from iterate_succ_apply' f _ _]
  exact h3 _

/-- An invariant open cover gives an invariant colouring. -/
theorem exists_colour (O : Fin 3 → Set Z) (hO : ∀ i, IsOpen (O i)) (hc : X ⊆ ⋃ i, O i)
    (hi : ∀ i h x, x ∈ X → act h x ∈ O i → x ∈ O i) :
    ∃ κ : Z → Fin 3, ∃ D ∈ 𝓤 Z, (∀ h z, κ (act h z) = κ z) ∧
      ∀ z x, x ∈ X → (∀ h, (act h z, act h x) ∈ D) → x ∈ O (κ z) := by
  classical
  obtain ⟨E, hE, hEO⟩ := lebesgue_number_lemma isCompact_X hO hc
  obtain ⟨D, hD, hDs, hDE⟩ := comp_symm_mem_uniformity_sets hE
  let P (i : Fin 3) (z : Z) : Prop := ∃ h, ∀ x ∈ X, (act h z, x) ∈ D → x ∈ O i
  have hP (i : Fin 3) (h : ℕ → Bool) (z : Z) : P i (act h z) ↔ P i z := by
    constructor
    · rintro ⟨h', H⟩
      exact ⟨fun n ↦ h' n == h n, fun x hx hxD ↦ H x hx (by rwa [act_act])⟩
    · rintro ⟨h', H⟩
      refine ⟨fun n ↦ h' n == h n, fun x hx hxD ↦ H x hx ?_⟩
      rw [act_act] at hxD
      convert hxD using 3
      funext n
      cases h' n <;> cases h n <;> rfl
  let κ (z : Z) : Fin 3 := if P 0 z then 0 else if P 1 z then 1 else 2
  refine ⟨κ, D, hD, fun h z ↦ ?_, fun z x hx hzx ↦ ?_⟩
  · change (if P 0 (act h z) then (0 : Fin 3) else if P 1 (act h z) then 1 else 2) = _
    simp only [hP]
    rfl
  · have h1 : ∃ i, P i z := by
      obtain ⟨i, h1⟩ := hEO x hx
      refine ⟨i, fun _ ↦ true, fun y hy hyD ↦ h1 (hDE ?_)⟩
      have h2 := hzx fun _ ↦ true
      rw [act_true, act_true] at h2
      rw [act_true] at hyD
      exact SetRel.prodMk_mem_comp (hDs.symm _ _ hyD) h2
    have h2 : P (κ z) z := by
      by_cases h3 : P 0 z
      · rwa [show κ z = 0 from ite_eq_left h3]
      · by_cases h4 : P 1 z
        · rwa [show κ z = 1 from (ite_eq_right h3).trans (ite_eq_left h4)]
        · rw [show κ z = 2 from (ite_eq_right h3).trans (ite_eq_right h4)]
          obtain ⟨i, h1⟩ := h1
          fin_cases i
          · exact absurd h1 h3
          · exact absurd h1 h4
          · exact h1
    obtain ⟨h, H⟩ := h2
    exact hi _ h x hx (H _ (act_mem h hx) (hzx h))

/-- The condition on the points that can have a given colour. -/
def allowed (i : Fin 3) (q : ℝ × ℝ) : Prop :=
  (i = 0 → q.1 < 1 / 4) ∧ (i = 1 → -1 / 4 < q.1 ∧ q.2 < 1 / 4) ∧ (i = 2 → -1 / 4 < q.2)

theorem exists_allowed (q : ℝ × ℝ) : ∃ i, allowed i q := by
  by_cases h1 : q.1 < 1 / 4
  · exact ⟨0, fun _ ↦ h1, by simp, by simp⟩
  · by_cases h2 : -1 / 4 < q.2
    · exact ⟨2, by simp, by simp, fun _ ↦ h2⟩
    · exact ⟨1, by simp, fun _ ↦ ⟨by linarith, by linarith⟩, by simp⟩

theorem isOpen_allowed (i : Fin 3) : IsOpen {q | allowed i q} := by
  have h0 : IsOpen {q : ℝ × ℝ | q.1 < 1 / 4} := isOpen_lt (by fun_prop) (by fun_prop)
  have h1 : IsOpen {q : ℝ × ℝ | -1 / 4 < q.1 ∧ q.2 < 1 / 4} :=
    (isOpen_lt continuous_const continuous_fst).inter (isOpen_lt continuous_snd continuous_const)
  have h2 : IsOpen {q : ℝ × ℝ | -1 / 4 < q.2} := isOpen_lt (by fun_prop) (by fun_prop)
  fin_cases i
  · convert h0 using 2
    ext
    simp [allowed]
  · convert h1 using 2
    ext
    simp [allowed]
  · convert h2 using 2
    ext
    simp [allowed]

/-- No invariant open cover of `X` by three sets with empty intersection respects the sides of the
square. -/
theorem no_cover (O : Fin 3 → Set Z) (hO : ∀ i, IsOpen (O i)) (hc : X ⊆ ⋃ i, O i)
    (hi : ∀ i h x, x ∈ X → act h x ∈ O i → x ∈ O i) (h3 : ∀ x ∈ X, ∃ i, x ∉ O i)
    (ha : ∀ i, ∀ x ∈ X, x ∈ O i → allowed i x.1.val) : False := by
  obtain ⟨κ, D, hD, hκ, hκO⟩ := exists_colour O hO hc hi
  obtain ⟨J, hJ⟩ := exists_small hD
  have h1 := count_root hκ (J := J) fun σ hσ ↦ by
    have hx : opl σ (pt fun _ ↦ (0, true)) ∈ X := opl_mem σ ⟨_, rfl⟩
    obtain ⟨c, hc⟩ := h3 _ hx
    exact ⟨c, fun z h ↦ hc (h ▸ hκO _ _ hx fun h' ↦ hJ σ hσ.ge h' _ _)⟩
  have h2 (s : ℝ) : allowed (κ (bd [] s)) (b s) := by
    have hx : bd [] s ∈ X := boundary_mem _ (norm_b s)
    exact ha _ _ hx (hκO _ _ hx fun h ↦ refl_mem_uniformity hD)
  have hN : 4 ^ J ≠ 0 := by positivity
  have e1 : (((1 : Fin 4) : ℕ) : ℝ) = 1 := by simp
  have e2 : (((2 : Fin 4) : ℕ) : ℝ) = 2 := rfl
  have e3 : (((3 : Fin 4) : ℕ) : ℝ) = 3 := rfl
  have b0 (t : ℝ) (h0 : 0 ≤ t) (h1 : t ≤ 1) :
      b ((((0 : Fin 4) : ℕ) + t) / (4 : ℕ)) = (2 * t - 1, -1) := by
    rw [b_one (by simp; linarith) (by simp; linarith)]
    refine Prod.ext ?_ rfl
    simp
    ring
  have b1 (t : ℝ) (h0 : 0 ≤ t) (h1 : t ≤ 1) :
      (b ((((1 : Fin 4) : ℕ) + t) / (4 : ℕ))).1 = 1 := by
    rw [e1, b_two (by push_cast; linarith) (by push_cast; linarith)]
  have b2 (t : ℝ) (h0 : 0 ≤ t) (h1 : t ≤ 1) :
      (b ((((2 : Fin 4) : ℕ) + t) / (4 : ℕ))).2 = 1 := by
    rw [e2, b_three (by push_cast; linarith) (by push_cast; linarith)]
  have b3 (t : ℝ) (h0 : 0 ≤ t) (h1 : t ≤ 1) :
      (b ((((3 : Fin 4) : ℕ) + t) / (4 : ℕ))).1 = -1 := by
    rw [e3, b_four (by push_cast; linarith) (by push_cast; linarith)]
  let side (i : Fin 4) (t : ℝ) : Fin 3 := κ (bd [] (((i : ℕ) + t) / (4 : ℕ)))
  have z1 : count (side 1) (4 ^ J) = 0 := count_eq_zero (d := 0) _ (by decide) fun t h0 h1 h ↦ by
    have h4 := (h2 _).1 h
    rw [b1 t h0 h1] at h4
    norm_num at h4
  have z2 : count (side 2) (4 ^ J) = 0 := count_eq_zero (d := 1) _ (by decide) fun t h0 h1 h ↦ by
    have h4 := ((h2 _).2.1 h).2
    rw [b2 t h0 h1] at h4
    norm_num at h4
  have z3 : count (side 3) (4 ^ J) = 0 := count_eq_zero (d := 1) _ (by decide) fun t h0 h1 h ↦ by
    have h4 := ((h2 _).2.1 h).1
    rw [b3 t h0 h1] at h4
    norm_num at h4
  have z0 : count (side 0) (4 ^ J) = ind (side 0 1) - ind (side 0 0) :=
    count_eq_ind hN fun t h0 h1 h ↦ by
      have h4 := (h2 _).2.2 h
      rw [b0 t h0 h1] at h4
      norm_num at h4
  rw [count_split _ (by norm_num) hN, Fin.sum_univ_four] at h1
  change count (side 0) _ + count (side 1) _ + count (side 2) _ + count (side 3) _ = 0 at h1
  rw [z0, z1, z2, z3] at h1
  have c1 : side 0 1 = 1 := by
    change κ (bd [] ((((0 : Fin 4) : ℕ) + 1) / (4 : ℕ))) = 1
    have h4 := h2 ((((0 : Fin 4) : ℕ) + 1) / (4 : ℕ))
    rw [b0 1 zero_le_one le_rfl] at h4
    generalize κ (bd [] ((((0 : Fin 4) : ℕ) + 1) / (4 : ℕ))) = c at h4
    obtain ⟨h5, -, h6⟩ := h4
    fin_cases c
    · norm_num at h5
    · rfl
    · norm_num at h6
  have c0 : side 0 0 = 0 := by
    change κ (bd [] ((((0 : Fin 4) : ℕ) + 0) / (4 : ℕ))) = 0
    have h4 := h2 ((((0 : Fin 4) : ℕ) + 0) / (4 : ℕ))
    rw [b0 0 le_rfl zero_le_one] at h4
    generalize κ (bd [] ((((0 : Fin 4) : ℕ) + 0) / (4 : ℕ))) = c at h4
    obtain ⟨-, h5, h6⟩ := h4
    fin_cases c
    · rfl
    · norm_num at h5
    · norm_num at h6
  rw [c0, c1] at h1
  revert h1
  decide

/-- The space of orbits does not have covering dimension at most one. -/
theorem not_coveringDimLe {Y : Type} [TopologicalSpace Y] {e : X → Y} (he : IsQuotientMap e)
    (hi : ∀ h (x : X), e ⟨act h x, act_mem h x.property⟩ = e x)
    (hf : ∀ x y : X, e x = e y → x.val.1 = y.val.1) : ¬ CoveringDimLe 1 Y := by
  intro hd
  let A (i : Fin 3) : Set Y := e '' {x | allowed i x.val.1.val}
  have hA (i : Fin 3) : e ⁻¹' A i = {x | allowed i x.val.1.val} := by
    refine Subset.antisymm ?_ (subset_preimage_image _ _)
    rintro x ⟨y, hy, hxy⟩
    change allowed i x.val.1.val
    rw [← hf _ _ hxy]
    exact hy
  have hAo (i : Fin 3) : IsOpen (A i) := by
    rw [← he.isOpen_preimage, hA]
    exact (isOpen_allowed i).preimage (by fun_prop)
  obtain ⟨m, P, hP, hPc, hPo⟩ := hd 3 A hAo (eq_univ_of_forall fun y ↦ by
    obtain ⟨x, rfl⟩ := he.surjective y
    obtain ⟨i, hi⟩ := exists_allowed x.val.1.val
    exact mem_iUnion.2 ⟨i, x, hi, rfl⟩)
  choose hPo' f hf' using hP
  let W (i : Fin 3) : Set Y := ⋃ j, ⋃ _ : f j = i, P j
  have hW (i : Fin 3) : IsOpen (W i) := isOpen_iUnion fun j ↦ isOpen_iUnion fun _ ↦ hPo' j
  have hO (i : Fin 3) : ∃ O : Set Z, IsOpen O ∧ Subtype.val ⁻¹' O = e ⁻¹' W i :=
    isOpen_induced_iff.1 ((hW i).preimage he.continuous)
  choose O hO hOW using hO
  have hOW' (i : Fin 3) (x : Z) (hx : x ∈ X) : x ∈ O i ↔ e ⟨x, hx⟩ ∈ W i :=
    Set.ext_iff.1 (hOW i) ⟨x, hx⟩
  refine no_cover O hO (fun x hx ↦ ?_) (fun i h x hx hxO ↦ ?_) (fun x hx ↦ ?_) fun i x hx hxO ↦ ?_
  · obtain ⟨j, hj⟩ := mem_iUnion.1 (hPc ▸ mem_univ (e ⟨x, hx⟩))
    exact mem_iUnion.2 ⟨f j, (hOW' _ x hx).2 (mem_iUnion₂.2 ⟨j, rfl, hj⟩)⟩
  · rw [hOW' _ _ (act_mem h hx)] at hxO
    rw [hOW' _ x hx]
    exact hi h ⟨x, hx⟩ ▸ hxO
  · by_contra! h
    have h1 (i : Fin 3) : ∃ j, f j = i ∧ e ⟨x, hx⟩ ∈ P j := by
      simpa [W] using (hOW' i x hx).1 (h i)
    choose j hj hjP using h1
    have h2 : Injective j := fun i i' h ↦ by rw [← hj i, ← hj i', h]
    have h3 : (range j).ncard ≤ 1 + 1 :=
      (ncard_le_ncard (range_subset_iff.2 fun i ↦ hjP i) (toFinite _)).trans (hPo _)
    rw [← image_univ, ncard_image_of_injective _ h2, ncard_univ, Nat.card_fin] at h3
    lia
  · obtain ⟨j, rfl, hj⟩ := mem_iUnion₂.1 ((hOW' i x hx).1 hxO)
    have h1 : (⟨x, hx⟩ : X) ∈ e ⁻¹' A (f j) := hf' j hj
    rwa [hA] at h1

end TopologyByExample.OpenProblems.Resolved.Mobius
