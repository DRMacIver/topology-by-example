/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.LieSum
public import Mathlib.Analysis.Normed.Module.FiniteDimension

/-!
# The vector space of one-parameter subgroups is finite-dimensional

The least speed of a one-parameter subgroup is a norm. On a small ball the distance of two
one-parameter subgroups is bounded by the length of the quotient of their values at `1`. As small
balls of the group are compact, the vector space of one-parameter subgroups is finite-dimensional.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function Filter Topology
open TopologyByExample.OpenProblems.Solutions.TbeOp0322

namespace TopologyByExample.OpenProblems.Resolved.LieGroups

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [T2Space G]
  {L : EscapeLength G} {D : Flat.Control L}

namespace Lie

omit [IsTopologicalGroup G] [T2Space G] in
theorem bdd (X : Lie D) : BddAbove (range fun s : ℝ ↦ L (X s) / |s|) := by
  obtain ⟨c, hc, h⟩ := OneParam.exists_speed D X
  refine ⟨c, ?_⟩
  rintro _ ⟨s, rfl⟩
  exact div_le_of_le_mul₀ (abs_nonneg s) hc.le (h s)

/-- The least speed of a one-parameter subgroup. -/
noncomputable def speed (X : Lie D) : ℝ := ⨆ s : ℝ, L (X s) / |s|

omit [IsTopologicalGroup G] [T2Space G] in
theorem speed_nonneg (X : Lie D) : 0 ≤ speed X :=
  Real.iSup_nonneg fun s ↦ div_nonneg (L.nonneg _) (abs_nonneg s)

omit [IsTopologicalGroup G] [T2Space G] in
theorem speed_length_le (X : Lie D) (s : ℝ) : L (X s) ≤ speed X * |s| := by
  by_cases hs : s = 0
  · rw [hs, OneParam.map_zero X, L.one, abs_zero, mul_zero]
  · exact (div_le_iff₀ (abs_pos.2 hs)).1 (le_ciSup X.bdd s)

omit [IsTopologicalGroup G] [T2Space G] in
theorem speed_le {X : Lie D} {c : ℝ} (hc : 0 ≤ c) (h : ∀ s, L (X s) ≤ c * |s|) : speed X ≤ c :=
  ciSup_le fun s ↦ div_le_of_le_mul₀ (abs_nonneg s) hc (h s)

omit [IsTopologicalGroup G] [T2Space G] in
theorem speed_le_of_seq {X : Lie D} {c : ℝ} (hc : 0 ≤ c)
    (h : ∀ᶠ n : ℕ in (hyperfilter ℕ : Filter ℕ), n * L (X (1 / n)) ≤ c) : speed X ≤ c := by
  refine speed_le hc (OneParam.length_mul_le X one_pos fun s hs _ ↦ ?_)
  refine le_of_tendsto ((L.continuous.tendsto _).comp (tendsto_param X hs.le)) ?_
  filter_upwards [h] with n hn
  refine (length_pow L.one L.mul _ _).trans ?_
  calc _ ≤ s * n * L (X (1 / n)) :=
        mul_le_mul_of_nonneg_right (Nat.floor_le (by positivity)) (L.nonneg _)
    _ = s * (n * L (X (1 / n))) := by ring
    _ ≤ s * c := by gcongr
    _ = c * s := mul_comm _ _

theorem tendsto_inv : Tendsto (fun n : ℕ ↦ (1 / n : ℝ)) (hyperfilter ℕ : Filter ℕ) (𝓝[>] 0) := by
  refine tendsto_nhdsWithin_iff.2 ⟨tendsto_const_div 1, ?_⟩
  filter_upwards [eventually_ge 1] with n hn
  have : (0 : ℝ) < n := by exact_mod_cast hn
  exact mem_Ioi.2 (by positivity)

omit [IsTopologicalGroup G] [T2Space G] in
theorem speed_le_of_near {X : Lie D} {c : ℝ} (hc : 0 ≤ c)
    (h : ∀ ε : ℝ, 0 < ε → ∀ᶠ s in 𝓝[>] (0 : ℝ), L (X s) ≤ (c + ε) * s) : speed X ≤ c := by
  refine le_of_forall_pos_le_add fun ε hε ↦ speed_le_of_seq (by positivity) ?_
  filter_upwards [tendsto_inv.eventually (h ε hε), eventually_ge 1] with n hn hn1
  have h1 : (0 : ℝ) < n := by exact_mod_cast hn1
  refine (mul_le_mul_of_nonneg_left hn h1.le).trans_eq ?_
  field_simp

theorem speed_add_le (X Y : Lie D) : speed (X + Y) ≤ speed X + speed Y := by
  refine speed_le_of_near (add_nonneg X.speed_nonneg Y.speed_nonneg) fun ε hε ↦ ?_
  filter_upwards [add_near X Y ε hε, eventually_pos] with s h hs
  have h1 := X.speed_length_le s
  have h2 := Y.speed_length_le s
  rw [abs_of_pos hs] at h1 h2
  have he : (X + Y) s = (X + Y) s * (X s * Y s)⁻¹ * (X s * Y s) := by group
  rw [he]
  have h3 := L.mul ((X + Y) s * (X s * Y s)⁻¹) (X s * Y s)
  have h4 := L.mul (X s) (Y s)
  linarith

/-- The norm as a norm on the additive group. -/
noncomputable def groupNorm (D : Flat.Control L) : AddGroupNorm (Lie D) where
  toFun X := speed X
  map_zero' := le_antisymm (speed_le le_rfl fun s ↦ by rw [zero_apply, L.one, zero_mul])
    (speed_nonneg _)
  add_le' := speed_add_le
  neg' X := by
    have h (X : Lie D) : speed (-X) ≤ speed X := speed_le X.speed_nonneg fun s ↦ by
      rw [neg_apply, L.inv]
      exact X.speed_length_le s
    exact le_antisymm (h X) (by simpa using h (-X))
  eq_zero_of_map_eq_zero' X h := OneParam.ext' fun s ↦ by
    by_contra hne
    have h1 := X.speed_length_le s
    rw [h, zero_mul] at h1
    exact (L.pos _ hne).not_ge h1

noncomputable instance : NormedAddCommGroup (Lie D) := (groupNorm D).toNormedAddCommGroup

theorem norm_eq (X : Lie D) : ‖X‖ = speed X := rfl

theorem length_le (X : Lie D) (s : ℝ) : L (X s) ≤ ‖X‖ * |s| := speed_length_le X s

theorem norm_le {X : Lie D} {c : ℝ} (hc : 0 ≤ c) (h : ∀ s, L (X s) ≤ c * |s|) : ‖X‖ ≤ c :=
  speed_le hc h

theorem norm_smul_le' (c : ℝ) (X : Lie D) : ‖c • X‖ ≤ ‖c‖ * ‖X‖ :=
  speed_le (mul_nonneg (norm_nonneg _) (norm_nonneg _)) fun s ↦ by
    rw [smul_apply]
    refine (X.length_le _).trans_eq ?_
    rw [abs_mul, Real.norm_eq_abs]
    ring

noncomputable instance : NormedSpace ℝ (Lie D) where
  norm_smul_le := norm_smul_le'

variable (D) in
/-- On a small ball the evaluation at `1` has a Lipschitz inverse. -/
theorem exists_lipschitz : ∃ δ B : ℝ, 0 < δ ∧ 0 < B ∧ ∀ X Y : Lie D, ‖X‖ ≤ δ → ‖Y‖ ≤ δ →
    ‖X - Y‖ ≤ B * L (X 1 * (Y 1)⁻¹) := by
  have hA := Control.growth_pos D
  have hK := D.kpos
  have hC := D.cpos
  have hr := D.rpos
  set A := Control.growth D
  let δ := min (D.r / 4) (1 / (4 * (A * D.K * D.C)))
  have hδ1 : δ ≤ D.r / 4 := min_le_left _ _
  have hδ2 : A * D.K * D.C * (2 * δ) ≤ 1 / 2 := by
    have h1 : δ ≤ 1 / (4 * (A * D.K * D.C)) := min_le_right _ _
    rw [le_div_iff₀ (by positivity)] at h1
    linarith
  have hδ : 0 < δ := by positivity
  refine ⟨δ, 2 * A, hδ, by positivity, fun X Y hX hY ↦ ?_⟩
  set η := L (X 1 * (Y 1)⁻¹)
  have hη : 0 ≤ η := L.nonneg _
  have key (n : ℕ) (hn : 1 ≤ n) : n * L (X (1 / n) * (Y (1 / n))⁻¹) ≤ 2 * A * η := by
    have hn' : (0 : ℝ) < n := by exact_mod_cast hn
    set v := X (1 / n) * (Y (1 / n))⁻¹ with hv
    have h1 (W : Lie D) (hW : ‖W‖ ≤ δ) : n * L (W (1 / n)) ≤ δ := by
      have h2 := W.length_le (1 / n)
      rw [abs_of_nonneg (by positivity)] at h2
      refine (mul_le_mul_of_nonneg_left h2 hn'.le).trans (le_trans (le_of_eq ?_) hW)
      field_simp
    have h2 : n * L v ≤ 2 * δ := by
      have h3 := L.mul (X (1 / n)) (Y (1 / n))⁻¹
      rw [L.inv] at h3
      have h4 := mul_le_mul_of_nonneg_left h3 hn'.le
      linarith [h1 X hX, h1 Y hY]
    have h3 := D.product_power v (Y (1 / n)) n (δ := 2 * δ) (by linarith) h2
      (by linarith [h1 Y hY])
    have h4 : v * Y (1 / n) = X (1 / n) := by rw [hv, inv_mul_cancel_right]
    rw [h4, OneParam.map_div X hn, OneParam.map_div Y hn] at h3
    have h5 : v ^ n = (X 1 * (v ^ n * Y 1)⁻¹)⁻¹ * (X 1 * (Y 1)⁻¹) := by group
    have h6 : L (v ^ n) ≤ n * (D.K * (D.C * (2 * δ) * L v)) + η := by
      rw [h5]
      refine (L.mul _ _).trans ?_
      rw [L.inv]
      linarith
    have h7 := Control.grow D (x := v) (n := n) (by linarith)
    have h8 := mul_le_mul_of_nonneg_left h6 hA.le
    have h9 : A * D.K * D.C * (2 * δ) * (n * L v) ≤ 1 / 2 * (n * L v) :=
      mul_le_mul_of_nonneg_right hδ2 (mul_nonneg hn'.le (L.nonneg _))
    linarith
  refine le_of_forall_pos_le_add fun ε hε ↦ speed_le_of_seq (by positivity) ?_
  have hnear : Near L (X - Y : Lie D) fun s ↦ X s * (Y s)⁻¹ := by
    rw [sub_eq_add_neg]
    exact (add_near X (-Y)).trans (Near.of_eq fun s _ ↦ by rw [neg_apply])
  filter_upwards [tendsto_inv.eventually (hnear ε hε), eventually_ge 1] with n h1 hn
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  have h2 := key n hn
  have he : (X - Y) (1 / n) = (X - Y) (1 / n) * (X (1 / n) * (Y (1 / n))⁻¹)⁻¹ *
      (X (1 / n) * (Y (1 / n))⁻¹) := by group
  rw [he]
  have h3 := mul_le_mul_of_nonneg_left ((L.mul _ (X (1 / n) * (Y (1 / n))⁻¹)).trans
    (add_le_add_left h1 _)) hn'.le
  refine h3.trans ?_
  have h4 : n * (ε * (1 / n) + L (X (1 / n) * (Y (1 / n))⁻¹)) =
      ε + n * L (X (1 / n) * (Y (1 / n))⁻¹) := by field_simp
  rw [h4]
  linarith

instance : FiniteDimensional ℝ (Lie D) := by
  by_contra hfin
  obtain ⟨R, f, hR, hf, hsep⟩ := exists_seq_norm_le_one_le_norm_sub (𝕜 := ℝ) hfin
  obtain ⟨δ, B, hδ, hB, hlip⟩ := exists_lipschitz D
  have hr := D.rpos
  have hR0 : 0 < R := by linarith
  set ρ := min δ D.r
  have hρ : 0 < ρ := lt_min hδ hr
  let g (n : ℕ) : Lie D := (ρ / R) • f n
  have hg (n : ℕ) : ‖g n‖ ≤ ρ := by
    rw [norm_smul, Real.norm_of_nonneg (by positivity)]
    calc ρ / R * ‖f n‖ ≤ ρ / R * R := by gcongr; exact hf n
      _ = ρ := by field_simp
  have hmem (n : ℕ) : g n 1 ∈ {x | L x ≤ D.r} := by
    have := (g n).length_le 1
    rw [abs_one, mul_one] at this
    exact this.trans ((hg n).trans (min_le_right _ _))
  obtain ⟨z, _, hz⟩ := D.compact.ultrafilter_le_nhds ((hyperfilter ℕ).map fun n ↦ g n 1)
    (le_principal_iff.2 (Ultrafilter.mem_map.2 (univ_mem' hmem)))
  set η := ρ / R / B
  have hη : 0 < η := by positivity
  have hlim : ∀ᶠ n in (hyperfilter ℕ : Filter ℕ), L (g n 1 * z⁻¹) < η / 2 := by
    have h1 : Tendsto (fun n ↦ g n 1) (hyperfilter ℕ : Filter ℕ) (𝓝 z) := hz
    have h2 := (L.continuous.tendsto _).comp (h1.mul_const z⁻¹)
    rw [mul_inv_cancel, L.one] at h2
    exact h2.eventually (gt_mem_nhds (half_pos hη))
  obtain ⟨n, hn⟩ := hlim.exists
  obtain ⟨m, hm, hmn⟩ := (hlim.and (eventually_ge (n + 1))).exists
  have h1 : L (g n 1 * (g m 1)⁻¹) < η := by
    have he : g n 1 * (g m 1)⁻¹ = g n 1 * z⁻¹ * (g m 1 * z⁻¹)⁻¹ := by group
    rw [he]
    refine (L.mul _ _).trans_lt ?_
    rw [L.inv]
    linarith
  have h2 := hlip (g n) (g m) ((hg n).trans (min_le_left _ _)) ((hg m).trans (min_le_left _ _))
  have h3 : ρ / R ≤ ‖g n - g m‖ := by
    have h4 : g n - g m = (ρ / R) • (f n - f m) := (smul_sub _ _ _).symm
    rw [h4, norm_smul, Real.norm_of_nonneg (by positivity)]
    exact le_mul_of_one_le_right (by positivity) (hsep (by lia : n ≠ m))
  have h5 : B * L (g n 1 * (g m 1)⁻¹) < B * η := mul_lt_mul_of_pos_left h1 hB
  have h6 : B * η = ρ / R := mul_div_cancel₀ _ hB.ne'
  linarith

end Lie

end TopologyByExample.OpenProblems.Resolved.LieGroups
