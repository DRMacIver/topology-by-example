/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PrueferRays

/-!
# Separating families of boundary lines by tapered neighbourhoods

At each centre the local chart gives an open set around the entire line
of directions. Strict height and width bounds allow simultaneous separation
whenever the two sets of centres are relatively Gδ.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Pruefer

open Set Topology TopologicalSpace

variable {A : Set ℝ}

/-- A neighbourhood of the whole boundary line over a. At positive
height y it lies within horizontal distance √y / 2 of a. -/
def taper (a : A) (r : ℝ) : Set (Space A) :=
  patch a '' {p : Half | (p.2 : ℝ) < r ^ 2 ∧ (2 * p.1) ^ 2 * p.2.val < 1}

/-- The two inequalities are strict in the chart. -/
theorem isOpen_taper (a : A) (r : ℝ) : IsOpen (taper a r) := by
  apply (isOpenEmbedding_patch a).isOpenMap
  exact (isOpen_lt (continuous_subtypeVal.comp continuous_snd) continuous_const).inter
    (isOpen_lt (((continuous_const.mul continuous_fst).pow 2).mul
      (continuous_subtypeVal.comp continuous_snd)) continuous_const)

/-- Every direction lies in the tapered neighbourhood at its own centre. -/
theorem edge_mem_taper (a : A) (u : ℝ) {r : ℝ} (hr : 0 < r) :
    edge a u ∈ taper a r :=
  ⟨(u, ⟨0, le_rfl⟩), ⟨pow_pos hr _, by simp⟩, patch_zero a u⟩

private theorem width {x a y r : ℝ} (hy : 0 < y) (hr : 0 < r) (h : y < r ^ 2)
    (hs : (2 * (x - a / y)) ^ 2 * y < 1) : |x * y - a| < r / 2 := by
  have he : x * y - a = (x - a / y) * y := by field_simp
  rw [he]
  by_contra! hn
  nlinarith [mul_lt_mul_of_pos_right hs hy, sq_abs ((x - a / y) * y)]

/-- If two tapered neighbourhoods meet, their centres are closer than the
radius of the first. By symmetry this also holds for the second. -/
theorem dist_lt_of_taper {a b : A} {r t : ℝ} (hr : 0 < r) {p : Space A}
    (ha : p ∈ taper a r) (hb : p ∈ taper b t) : dist a b < r := by
  rcases cases_space p with ⟨x, rfl⟩ | ⟨c, u, rfl⟩
  · rw [taper, ← patch_coords a, (isOpenEmbedding_patch a).injective.mem_set_image] at ha
    rw [taper, ← patch_coords b, (isOpenEmbedding_patch b).injective.mem_set_image] at hb
    have hy : 0 < x.2.val := x.2.property
    have h₁ : |x.1 * x.2.val - a.val| < r / 2 := width hy hr ha.1 ha.2
    have h₂ : |x.1 * x.2.val - b.val| < r / 2 := width hy hr ha.1 hb.2
    rw [Subtype.dist_eq]
    rw [← Real.dist_eq] at h₁ h₂
    linarith [dist_triangle_left a.val b.val (x.1 * x.2.val)]
  obtain ⟨_, _, he⟩ := ha
  obtain ⟨_, _, hf⟩ := hb
  rw [(patch_eq_edge he).1, (patch_eq_edge hf).1, dist_self]
  exact hr

private def wing (S : Set A) (U V : ℕ → Set A) : Set (Space A) :=
  {p | ∃ a ∈ S, ∃ n, a ∉ V n ∧ ∃ r > (0 : ℝ),
    (∀ b, dist a b < r → ∀ i ≤ n, b ∈ U i) ∧ p ∈ taper a r}

private theorem isOpen_wing (S : Set A) (U V : ℕ → Set A) : IsOpen (wing S U V) := by
  apply isOpen_iff_mem_nhds.mpr
  rintro p ⟨a, ha, n, hn, r, hr, h, hp⟩
  exact Filter.mem_of_superset ((isOpen_taper a r).mem_nhds hp)
    fun q hq ↦ ⟨a, ha, n, hn, r, hr, h, hq⟩

private theorem subset_wing {S : Set A} {U V : ℕ → Set A}
    (hu : ∀ n, IsOpen (U n)) (he : S = ⋂ n, U n) (hf : Sᶜ = ⋂ n, V n) :
    portion S univ ⊆ wing S U V := by
  rintro p ⟨a, ha, s, _, rfl⟩
  have hn : a ∉ ⋂ n, V n := by rwa [← hf, notMem_compl_iff]
  obtain ⟨n, hn⟩ := not_forall.mp (mt mem_iInter.mpr hn)
  have ho : IsOpen (⋂ i ∈ Iic n, U i) := (finite_Iic n).isOpen_biInter fun i _ ↦ hu i
  have hx : a ∈ ⋂ i ∈ Iic n, U i :=
    mem_iInter₂.mpr fun i _ ↦ mem_iInter.mp (he ▸ ha) i
  obtain ⟨r, hr, hb⟩ := Metric.isOpen_iff.mp ho _ hx
  refine ⟨a, ha, n, hn, r, hr, fun b h ↦ ?_, edge_mem_taper a s hr⟩
  exact mem_iInter₂.mp (hb (Metric.mem_ball.mpr (by rwa [dist_comm])))

/-- Complementary relative Gδ sets give disjoint open neighbourhoods of
the corresponding unions of entire boundary lines. -/
theorem separated_fibres {S : Set A} (hs : IsGδ S) (ht : IsGδ Sᶜ) :
    SeparatedNhds (portion S univ) (portion Sᶜ univ) := by
  obtain ⟨U, hu, he⟩ := hs.eq_iInter_nat
  obtain ⟨V, hv, hf⟩ := ht.eq_iInter_nat
  refine ⟨wing S U V, wing Sᶜ V U, isOpen_wing _ _ _, isOpen_wing _ _ _,
    subset_wing hu he hf, subset_wing hv hf (by rwa [compl_compl]), disjoint_left.mpr ?_⟩
  rintro p ⟨a, _, n, hn, r, hr, hu, hpa⟩ ⟨b, _, m, hm, t, ht, hv, hpb⟩
  rcases le_total n m with h | h
  · exact hn (hv a (dist_lt_of_taper ht hpb hpa) n h)
  exact hm (hu b (dist_lt_of_taper hr hpa hpb) m h)

end TopologyByExample.Pruefer
