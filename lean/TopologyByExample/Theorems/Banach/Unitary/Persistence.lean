/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Unitary.Decay

/-!
# Vanishing of coefficients survives adjoining one letter

A large coefficient gives finitely many possibilities for the prefix
before the first occurrence of the new letter, and then finitely many
for the rest by induction. The strict contraction bounds the number
of such occurrences.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function Filter
open scoped ComplexConjugate InnerProductSpace

namespace TopologyByExample.Banach.FreeStage

open FreeGroup hiding map_inv map_mul map_one

universe u v w z

open TopologyByExample.Banach.Unitary

variable {E : Type u} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
variable {G : Type*} [Group G] [MetricSpace G]
variable {n k : ℕ} {π : Γ →* E ≃ₗᵢ[ℂ] E} {v : E} {τ : Γ →* G}

variable (t : Test n π v τ k)

/-- Words with few occurrences of the new generator and a large coefficient. -/
def large (t : Test n π v τ k) (ε : ℝ) (m : ℕ) (x : E) : Set Γ :=
  {w | ∃ l : List Letter, mk l = w ∧ IsReduced l ∧ Below (n + 1) l ∧ count n l < m ∧
    ε ≤ ‖⟪x, t.system.along l v⟫_ℂ‖}

theorem large_finite (h : Vanishes (level n) π v) (hv : ‖v‖ = 1) {ε : ℝ} (he : 0 < ε)
    (m : ℕ) {x : E} (hx : x ∈ orbitSpan (level n) π v) :
    (large t ε m x).Finite := by
  induction m generalizing x with
  | zero =>
    simp [large]
  | succ m ih =>
    let R (g : Γ) := ⋃ b : Bool, (fun w ↦ g⁻¹ * (mk [(n, b)] * w)) '' large t ε m (peeled t x g)
    have hR (g : Γ) : (R g).Finite :=
      finite_iUnion fun _ ↦ (ih (t.T.mem _)).image _
    have hp := t.T.finite_large h hx he
    have ho := away_finite (h.orbit_left hx) he
    apply (ho.union (hp.biUnion (t := R) (fun g _ ↦ hR g))).subset
    rintro _ ⟨l, rfl, hl, hb, hc, ha⟩
    rcases split_new hb with hu | ⟨u, b, r, rfl, hu, hr⟩
    · rw [t.along_old hu] at ha
      exact Or.inl ⟨(mk_mem_iff hl).mpr hu, ha⟩
    right
    obtain ⟨hlu, hlr⟩ := reduced_parts hl
    rw [inner_step t x hu b r] at ha
    refine mem_iUnion₂.mpr ⟨(mk u)⁻¹,
      ⟨(level n).inv_mem ((mk_mem_iff hlu).mpr hu),
        ha.trans (norm_coefficient t hv _ _)⟩, ?_⟩
    refine mem_iUnion.mpr ⟨b, mk r, ⟨r, rfl, hlr, ?_, by omega, ha⟩, ?_⟩
    · intro a h
      exact hb a (List.mem_append_right _ (List.mem_cons_of_mem _ h))
    · simp only [inv_inv, mul_mk, List.singleton_append]

/-- The new cyclic coefficient still tends to zero on this finite stage. -/
theorem Test.vanishes (h : Vanishes (level n) π v) (hv : ‖v‖ = 1) :
    Vanishes (level (n + 1)) t.system.dilation (t.system.root v) := by
  apply tendsto_away_of_finite
  intro ε he
  have ht := tendsto_pow_atTop_nhds_zero_of_lt_one (factor_nonneg k) (factor_lt k)
  obtain ⟨m, hm⟩ := eventually_atTop.1 (ht.eventually (gt_mem_nhds he))
  apply (large_finite t h hv he m self_mem_orbitSpan).subset
  rintro w ⟨hw, ha⟩
  rw [FreeContractions.inner_dilation, FreeContractions.reduced] at ha
  refine ⟨w.toWord, mk_toWord, isReduced_toWord, hw, ?_, ha⟩
  by_contra! hle
  apply (hm _ hle).not_ge
  apply ha.trans
  apply (norm_inner_le_norm _ _).trans
  rw [hv, one_mul]
  simpa only [hv, mul_one] using t.decay w.toWord v

end TopologyByExample.Banach.FreeStage
