import Engelking.Glossary.Ch3

open Set Topology Filter

namespace Engelking

-- Small order facts about `W`: `0` is the least point, and the order on `W` is that of ordinals.

private theorem ordinalWZero_le' (x : OrdinalW) : ordinalWZero ≤ x := by
  change (0 : Ordinal) ≤ x.1
  exact zero_le

private theorem ordW_le_iff (x y : OrdinalW) : x ≤ y ↔ x.1 ≤ y.1 := Iff.rfl

private theorem ordW_lt_iff (x y : OrdinalW) : x < y ↔ x.1 < y.1 := Iff.rfl

-- A monotone sequence in `W` whose values stay below `c` and approach `c` from below converges to
-- `c`. We check this on the defining base: a segment `(a, b]` containing `c` has `a < c`, so some
-- term already lies above `a`, and then all later terms lie in `(a, c] ⊆ (a, b]`.

private theorem tendsto_of_sup (y : ℕ → OrdinalW) (hmono : Monotone y) (c : OrdinalW)
    (hle : ∀ n, y n ≤ c) (hsup : ∀ z, z < c → ∃ n, z < y n) :
    Tendsto y atTop (𝓝 c) := by
  refine TopologicalSpace.tendsto_nhds_generateFrom_iff.2 ?_
  rintro s (⟨a, b, _, rfl⟩ | rfl) hc
  · obtain ⟨hac, hcb⟩ := hc
    obtain ⟨n0, hn0⟩ := hsup a hac
    filter_upwards [eventually_ge_atTop n0] with n hn
    show a < y n ∧ y n ≤ b
    exact ⟨lt_of_lt_of_le hn0 (hmono hn), (hle n).trans hcb⟩
  · have hc0 : c = ordinalWZero := hc
    refine Eventually.of_forall fun n => ?_
    show y n ∈ ({ordinalWZero} : Set OrdinalW)
    rw [Set.mem_singleton_iff]
    have hn := hle n
    rw [hc0] at hn
    exact le_antisymm hn (ordinalWZero_le' _)

-- The key step: if `f` is continuous and `ε > 0`, then `f` is `ε`-constant on a final segment.
-- Otherwise we build an increasing sequence along which consecutive values stay `ε` apart; its
-- supremum `c` is a countable ordinal, the sequence converges to `c`, and continuity at `c` forces
-- consecutive values to become arbitrarily close, which is a contradiction.

private theorem eventually_close (f : ↥ordinalW0 → unitInterval) (hf : Continuous f) (ε : ℝ)
    (hε : 0 < ε) :
    ∃ x₀ : ↥ordinalW0, ∀ x : ↥ordinalW0, x₀ ≤ x →
      |((f x : unitInterval) : ℝ) - ((f x₀ : unitInterval) : ℝ)| < ε := by
  by_contra H
  push Not at H
  choose g hg1 hg2 using H
  have base : ↥ordinalW0 := ⟨ordinalWZero, (Ordinal.omega_pos 1).ne⟩
  obtain ⟨y, hy0, hyS⟩ : ∃ y : ℕ → ↥ordinalW0, y 0 = base ∧ ∀ n, y (n + 1) = g (y n) :=
    ⟨fun n => Nat.rec (motive := fun _ => ↥ordinalW0) base (fun _ p => g p) n, rfl, fun n => rfl⟩
  have hstep : ∀ n, y n ≤ y (n + 1) := fun n => by
    rw [hyS]
    exact hg1 (y n)
  have hdist : ∀ n, ε ≤ |((f (y (n + 1)) : unitInterval) : ℝ) - ((f (y n) : unitInterval) : ℝ)| :=
    fun n => by
      rw [hyS]
      exact hg2 (y n)
  have hmono : Monotone y := monotone_nat_of_le_succ hstep
  -- The supremum of the sequence, as a countable ordinal below `ω₁`.
  have hlt : ∀ n, (y n).1.1 < Ordinal.omega 1 := fun n =>
    lt_of_le_of_ne (Set.mem_Iic.1 (y n).1.2) (show (y n).1.1 ≠ Ordinal.omega 1 from (y n).2)
  obtain ⟨c, hc⟩ : ∃ c : Ordinal, c = ⨆ n, (y n).1.1 := ⟨_, rfl⟩
  have hclt : c < Ordinal.omega 1 := by
    rw [hc]
    exact Ordinal.iSup_lt_omega_one hlt
  obtain ⟨cW, hcWval⟩ : ∃ cW : OrdinalW, cW.1 = c :=
    ⟨⟨c, Set.mem_Iic.2 hclt.le⟩, rfl⟩
  have hcW : cW ∈ ordinalW0 := by
    show cW.1 ≠ Ordinal.omega 1
    rw [hcWval]
    exact hclt.ne
  let c0 : ↥ordinalW0 := ⟨cW, hcW⟩
  have hle : ∀ n, (y n : OrdinalW) ≤ cW := fun n => by
    rw [ordW_le_iff, hcWval, hc]
    exact Ordinal.le_iSup (fun n => (y n).1.1) n
  have hsup : ∀ z : OrdinalW, z < cW → ∃ n, z < (y n : OrdinalW) := by
    intro z hz
    by_contra h
    push Not at h
    have hcz : c ≤ z.1 := by
      rw [hc]
      exact ciSup_le' fun n => (ordW_le_iff _ _).1 (h n)
    rw [ordW_lt_iff, hcWval] at hz
    exact absurd hz (not_lt.2 hcz)
  -- The sequence converges to `c0` in `W₀`, so `f ∘ y` converges to `f c0`.
  have ht : Tendsto (fun n => (y n : OrdinalW)) atTop (𝓝 cW) :=
    tendsto_of_sup _ (fun a b hab => hmono hab) cW hle hsup
  have ht0 : Tendsto y atTop (𝓝 c0) := tendsto_subtype_rng.2 ht
  have hfc : Tendsto (fun n => ((f (y n) : unitInterval) : ℝ)) atTop
      (𝓝 ((f c0 : unitInterval) : ℝ)) :=
    ((continuous_subtype_val.comp hf).tendsto c0).comp ht0
  -- Hence consecutive values converge to each other, contradicting `ε ≤ |difference|`.
  have hd : Tendsto (fun n => ((f (y (n + 1)) : unitInterval) : ℝ) - ((f (y n) : unitInterval) : ℝ))
      atTop (𝓝 0) := by
    have h1 := hfc.comp (tendsto_add_atTop_nat 1)
    have h2 := h1.sub hfc
    rw [sub_self] at h2
    exact h2
  obtain ⟨n, hn⟩ := ((Metric.tendsto_nhds.1 hd) ε hε).exists
  simp only [Real.dist_eq, sub_zero] at hn
  exact absurd hn (not_lt.2 (hdist n))

/-- Engelking 3.1.27.d. Every continuous map from the space `W₀` (the subspace `ordinalW0` of the
ordinal space `W`) into the unit interval is eventually constant: there is a point `x₀ ∈ W₀`,
below the ordinal `ω₁`, from which on the map takes the constant value `f x₀`. -/
theorem ordinalW0_continuous_eventually_const
    (f : ↥ordinalW0 → unitInterval) (hf : Continuous f) :
    ∃ x₀ : ↥ordinalW0, (x₀.1.1 < Ordinal.omega 1) ∧ ∀ x : ↥ordinalW0, x₀ ≤ x → f x = f x₀ := by
  -- For each `n` there is a starting point beyond which values are within `1/(n+1)` of each other.
  have hN : ∀ n : ℕ, ∃ x₀ : ↥ordinalW0, ∀ x : ↥ordinalW0, x₀ ≤ x →
      |((f x : unitInterval) : ℝ) - ((f x₀ : unitInterval) : ℝ)| < 1 / ((n : ℝ) + 1) :=
    fun n => eventually_close f hf _ (by positivity)
  choose xs hxs using hN
  -- Take the supremum of these starting points: it is still a countable ordinal.
  obtain ⟨c, hc⟩ : ∃ c : Ordinal, c = ⨆ n, (xs n).1.1 := ⟨_, rfl⟩
  have hclt : c < Ordinal.omega 1 := by
    rw [hc]
    exact Ordinal.iSup_lt_omega_one fun n =>
      lt_of_le_of_ne (Set.mem_Iic.1 (xs n).1.2)
        (show (xs n).1.1 ≠ Ordinal.omega 1 from (xs n).2)
  obtain ⟨x₀, hx₀⟩ : ∃ x₀ : ↥ordinalW0, x₀.1.1 = c :=
    ⟨⟨⟨c, Set.mem_Iic.2 hclt.le⟩, hclt.ne⟩, rfl⟩
  have hle : ∀ n, xs n ≤ x₀ := fun n => by
    show (xs n).1 ≤ x₀.1
    rw [ordW_le_iff, hx₀, hc]
    exact Ordinal.le_iSup (fun n => (xs n).1.1) n
  refine ⟨x₀, by rw [hx₀]; exact hclt, fun x hx => ?_⟩
  by_contra hne
  have hpos : 0 < |((f x : unitInterval) : ℝ) - ((f x₀ : unitInterval) : ℝ)| := by
    apply abs_pos.2
    intro h
    exact hne (Subtype.ext (sub_eq_zero.1 h))
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (half_pos hpos)
  have h1 := hxs n x ((hle n).trans hx)
  have h2 := hxs n x₀ (hle n)
  have h3 := abs_sub_le ((f x : unitInterval) : ℝ) ((f (xs n) : unitInterval) : ℝ)
    ((f x₀ : unitInterval) : ℝ)
  rw [abs_sub_comm ((f (xs n) : unitInterval) : ℝ)] at h3
  linarith

end Engelking
