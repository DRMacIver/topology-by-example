/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalGroupEscape
public import Mathlib.Topology.UnitInterval
public import Mathlib.Topology.ContinuousMap.Basic
import Mathlib.Algebra.Order.Floor.Semiring
import Mathlib.Order.Filter.Finite

/-!
# Paths by rescaling powers

Stop a sequence of powers just before its first exit from a compact neighbourhood,
and rescale time to the unit interval. Taking an ultralimit gives a function on
the interval. The uniform bound on escape times gives continuity, and the endpoint
lies on the boundary of the neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology Filter
open scoped Pointwise

namespace TopologyByExample.LocalGroup

private noncomputable def tick (n : ℕ) (t : unitInterval) := ⌊n * (t : ℝ)⌋₊

private theorem tick_le (n : ℕ) (t : unitInterval) : tick n t ≤ n :=
  Nat.floor_le_of_le (mul_le_of_le_one_right (Nat.cast_nonneg _) t.property.2)

private theorem tick_sub {m n : ℕ} (hm : 0 < m) (hn : 2 * m ≤ n)
    {s t : unitInterval} (hst : s ≤ t) (hd : (t : ℝ) - s < 1 / (2 * m : ℝ)) :
    m * (tick n t - tick n s) ≤ n := by
  have hm' : (0 : ℝ) < m := Nat.cast_pos.mpr hm
  have hn' : (2 : ℝ) * m ≤ n := by exact_mod_cast hn
  have hnn : (0 : ℝ) ≤ n := Nat.cast_nonneg _
  have hle : tick n s ≤ tick n t := Nat.floor_mono (mul_le_mul_of_nonneg_left hst hnn)
  apply Nat.cast_le (α := ℝ) |>.mp
  rw [Nat.cast_mul, Nat.cast_sub hle]
  have hd' := (lt_div_iff₀ (by positivity : (0 : ℝ) < 2 * m)).mp hd
  have h₁ : (tick n t : ℝ) ≤ n * (t : ℝ) := Nat.floor_le (mul_nonneg hnn t.property.1)
  have h₂ : n * (s : ℝ) < (tick n s : ℝ) + 1 := Nat.lt_floor_add_one _
  linarith [mul_le_mul_of_nonneg_left hd'.le hnn, mul_le_mul_of_nonneg_left h₁ hm'.le,
    mul_le_mul_of_nonneg_left h₂.le hm'.le]

variable {G : Type*} [Group G]

private theorem two_point_pow (x : G) (r : ℕ) :
    ({1, x} : Set G) ^ r ⊆ {y | ∃ j ≤ r, x ^ j = y} := by
  induction r with
  | zero =>
    rw [pow_zero]
    exact singleton_subset_iff.mpr ⟨0, le_rfl, pow_zero _⟩
  | succ r ih =>
    rw [pow_succ]
    rintro _ ⟨y, hy, z, hz, rfl⟩
    obtain ⟨j, hj, rfl⟩ := ih hy
    rcases hz with rfl | (rfl : z = x)
    · exact ⟨j, hj.trans (Nat.le_succ _), (mul_one _).symm⟩
    exact ⟨j + 1, Nat.succ_le_succ hj, pow_succ _ _⟩

variable [TopologicalSpace G] [IsTopologicalGroup G] [T2Space G] [LocallyCompactSpace G]
    {ι : Type*}

private theorem continuous_limit_powers
    (ht : ∀ H : Subgroup G, IsCompact (H : Set G) → TotallyDisconnectedSpace H)
    (u : Ultrafilter ι) (x : ι → G) (hx : Tendsto x u (𝓝 1))
    (n : ι → ℕ) (hn : Tendsto n u atTop)
    {K : Set G} (hc : IsCompact K) (hp : ∀ᶠ i in u, ∀ j ≤ n i, x i ^ j ∈ K)
    (f : unitInterval → G) (hf : ∀ t, Tendsto (fun i ↦ x i ^ tick (n i) t) u (𝓝 (f t))) :
    Continuous f := by
  refine continuous_iff_continuousAt.mpr fun s ↦ ?_
  intro U hU
  have h₁ : (fun g ↦ f s * g) ⁻¹' U ∈ 𝓝 (1 : G) :=
    (continuous_const.mul continuous_id).continuousAt (by
      change U ∈ 𝓝 (f s * 1)
      rwa [mul_one])
  obtain ⟨W, hw, hwc, hws⟩ := exists_mem_nhds_isClosed_subset h₁
  obtain ⟨m, hm, V, hv, hbound⟩ := escape_bound ht hc (inter_mem hw (inv_mem_nhds_one G hw))
  have hrad : 0 < 1 / (2 * m : ℝ) := by positivity
  have hnear {a b : unitInterval} (hle : a ≤ b)
      (hd : (b : ℝ) - a < 1 / (2 * m : ℝ)) : (f a)⁻¹ * f b ∈ W ∩ W⁻¹ := by
    apply (hwc.inter hwc.inv).mem_of_tendsto ((hf a).inv.mul (hf b))
    filter_upwards [hx.eventually hv, hp, hn.eventually (eventually_ge_atTop (2 * m))]
      with i hi hpi hni
    have he : tick (n i) a ≤ tick (n i) b :=
      Nat.floor_mono (mul_le_mul_of_nonneg_left hle (Nat.cast_nonneg _))
    have hdiff : (x i ^ tick (n i) a)⁻¹ * x i ^ tick (n i) b =
        x i ^ (tick (n i) b - tick (n i) a) := by
      rw [inv_mul_eq_iff_eq_mul, pow_mul_pow_sub _ he]
    rw [hdiff]
    have hQ : ({1, x i} : Set G) ⊆ V :=
      insert_subset (mem_of_mem_nhds hv) (singleton_subset_iff.mpr hi)
    apply hbound _ (mem_insert _ _) hQ _ _ (pow_mem_pow (mem_insert_of_mem 1 rfl))
    intro y hy
    obtain ⟨j, hj, rfl⟩ := two_point_pow _ _ hy
    exact hpi j (hj.trans (tick_sub hm hni hle hd))
  apply Metric.mem_nhds_iff.mpr
  refine ⟨_, hrad, fun t ht' ↦ ?_⟩
  have hd : |(t : ℝ) - s| < 1 / (2 * m : ℝ) := by
    rw [← Real.dist_eq]
    exact ht'
  have hm : (f s)⁻¹ * f t ∈ W := by
    rcases le_total s t with h | h
    · exact (hnear h (abs_lt.mp hd).2).1
    have h' := (hnear h (by linarith [(abs_lt.mp hd).1])).2
    rwa [Set.mem_inv, mul_inv_rev, inv_inv] at h'
  have hh : f s * ((f s)⁻¹ * f t) ∈ U := hws hm
  rwa [mul_inv_cancel_left] at hh

/-- If compact subgroups are totally disconnected, rescaling powers of small elements
escaping a compact neighbourhood produces a nonconstant path from the identity. -/
public theorem exists_path_of_escaping
    (ht : ∀ H : Subgroup G, IsCompact (H : Set G) → TotallyDisconnectedSpace H)
    (hnt : ¬TotallyDisconnectedSpace G) :
    ∃ f : C(unitInterval, G), f 0 = 1 ∧ f 1 ≠ 1 := by
  classical
  obtain ⟨V, hv, he⟩ := exists_escaping_powers ht hnt
  obtain ⟨K, hc, h1, hk⟩ := exists_compact_subset isOpen_interior
    (mem_interior_iff_mem_nhds.mpr hv)
  have hE : ∃ᶠ x in 𝓝 (1 : G), ∃ j : ℕ, x ^ j ∉ K := by
    rw [frequently_iff_forall_eventually_exists_and]
    intro P hp
    obtain ⟨x, hx, j, hj⟩ := he {x | P x} hp
    exact ⟨x, ⟨j, fun h ↦ hj (interior_subset (hk h))⟩, hx⟩
  let L := 𝓝 (1 : G) ⊓ 𝓟 {x | ∃ j : ℕ, x ^ j ∉ K}
  have : L.NeBot := frequently_iff_neBot.mp hE
  let u := Ultrafilter.of L
  have hx : Tendsto (fun x : G ↦ x) u (𝓝 1) :=
    tendsto_id.mono_left ((Ultrafilter.of_le _).trans inf_le_left)
  let n (x : G) := if h : ∃ j : ℕ, x ^ j ∉ K then Nat.find h - 1 else 0
  have hn : ∀ᶠ x in u, x ^ (n x + 1) ∉ K ∧ ∀ j ≤ n x, x ^ j ∈ K := by
    have hh : ∀ᶠ x in u, ∃ j : ℕ, x ^ j ∉ K :=
      (Ultrafilter.of_le L) (mem_inf_of_right (mem_principal_self _))
    filter_upwards [hh] with x h
    have hpos : 0 < Nat.find h := Nat.pos_of_ne_zero fun heq ↦ Nat.find_spec h
      (by rw [heq, pow_zero]; exact interior_subset h1)
    unfold n
    rw [dite_eq_left h, Nat.sub_add_cancel hpos]
    exact ⟨Nat.find_spec h, fun j hj ↦ not_not.mp (Nat.find_min h (by omega))⟩
  have hn' : Tendsto n u atTop := by
    apply tendsto_atTop.mpr
    intro m
    have ha : ∀ᶠ x in u, ∀ j ∈ Finset.range (m + 1), x ^ j ∈ K := by
      apply (eventually_all_finset _).mpr
      intro j _
      apply (hx.pow j).eventually
      rw [one_pow]
      exact mem_interior_iff_mem_nhds.mp h1
    filter_upwards [ha, hn] with x h h'
    by_contra! hlt
    exact h'.1 (h _ (Finset.mem_range.mpr (by omega)))
  have hp := hn.mono fun _ h ↦ h.2
  choose f _ hf using fun t ↦ exists_limit u hc (fun x ↦ x ^ tick (n x) t)
    (hp.mono fun x h ↦ h _ (tick_le _ _))
  have hzero : f 0 = 1 := by
    refine tendsto_nhds_unique (hf 0) ?_
    have h : ((0 : unitInterval) : ℝ) = 0 := rfl
    simpa only [tick, h, mul_zero, Nat.floor_zero, pow_zero] using
      (tendsto_const_nhds (f := (u : Filter G)) (x := (1 : G)))
  refine ⟨⟨f, continuous_limit_powers ht u _ hx n hn' hc hp f hf⟩, hzero, ?_⟩
  have hlim : Tendsto (fun x ↦ x ^ (n x + 1)) u (𝓝 (f 1)) := by
    have h : ((1 : unitInterval) : ℝ) = 1 := rfl
    simpa only [tick, h, mul_one, Nat.floor_natCast, pow_succ] using
      (hf 1).mul hx
  have hout : f 1 ∈ (interior K)ᶜ := isOpen_interior.isClosed_compl.mem_of_tendsto hlim
    (hn.mono fun _ h h' ↦ h.1 (interior_subset h'))
  exact fun h ↦ hout ((show f 1 = 1 from h).symm ▸ h1)

end TopologyByExample.LocalGroup
