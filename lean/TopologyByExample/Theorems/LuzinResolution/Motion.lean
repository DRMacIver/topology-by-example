/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Observation
public import TopologyByExample.Theorems.LuzinResolution.Continuity

/-!
# Approximating products by positive-height slabs

Each neighbourhood of the diagonal needs only finitely many
exceptional coordinates. The push on the corresponding product
of slabs gives a continuous approximation to the identity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

namespace Products

open scoped unitInterval

variable {ι : Type*} {E : ι → Set ℝ}

variable {S : ∀ i, Set (E i)}

/-- Apply the coordinate corrections simultaneously. -/
noncomputable def push (A : ∀ i, Correction (S i)) (s : I) (p : Family E) : Family E :=
  fun i ↦ (A i).push s (p i)

variable (A : ∀ i, Correction (S i))

/-- The initial map is the identity. -/
@[simp] theorem push_zero (p : Family E) : push A 0 p = p :=
  funext fun i ↦ (A i).push_zero _

/-- At positive times the motion is a continuous map on the product. -/
theorem continuous_push {s : I} (hs : 0 < (s : ℝ)) : Continuous (push A s) := by
  refine continuous_pi fun i ↦ continuous_iff_continuousAt.mpr fun p ↦ ?_
  exact ((A i).positive_cont (s, p i) hs).comp
    (f := fun q : Family E ↦ (s, q i))
    (continuous_const.prodMk (continuous_apply i)).continuousAt

/-- The projected motion, including time zero, is continuous. -/
theorem continuous_observed_push :
    Continuous fun a : I × Family E ↦ observe S (push A a.1 a.2) := by
  have h (i : ι) : Continuous fun a : I × Family E ↦ (a.1, a.2 i) :=
    continuous_fst.prodMk ((continuous_apply i).comp continuous_snd)
  exact (continuous_pi fun i ↦
    (continuous_iff_continuousAt.mpr (A i).base_cont).comp (h i)).prodMk
      (continuous_pi fun i ↦ continuous_pi fun x ↦ ((A i).selected_cont x.property).comp (h i))

/-- Any neighbourhood of the diagonal accepts a continuous
approximation to the identity with values at a common positive height
or above in every factor. -/
theorem approximate {R : Set (Family E × Family E)} (hr : IsOpen R) (hd : ∀ p, (p, p) ∈ R) :
    ∃ (r : ℝ) (f : C(Family E, Family E)), r ∈ Ioo (0 : ℝ) 1 ∧
      (∀ p i, r ≤ v (f p i)) ∧ (∀ p, (∀ i, r ≤ v (p i)) → f p = p) ∧ ∀ p, (p, f p) ∈ R := by
  obtain ⟨T, ht, he⟩ := finite_separation hr.isClosed_compl.isCompact
    (fun p h ↦ h (hd p))
  let B (i) := Classical.choice (correction (ht i).countable)
  let K := {a : I × Family E × Family E |
    a.2 ∉ R ∧ observe T (push B a.1 a.2.1) = observe T a.2.2}
  have hk : IsClosed K := (hr.isClosed_compl.preimage continuous_snd).inter
    (isClosed_eq ((continuous_observed_push B).comp
      (continuous_fst.prodMk (continuous_fst.comp continuous_snd)))
      ((continuous_observe T).comp (continuous_snd.comp continuous_snd)))
  have hn : ¬Ioo (0 : I) 1 ⊆ Prod.fst '' K := by
    intro h
    have hcl := closure_minimal h (hk.isCompact.image continuous_fst).isClosed
    rw [closure_Ioo zero_ne_one] at hcl
    obtain ⟨⟨s, p, q⟩, ⟨hp, hq⟩, h0⟩ := hcl (left_mem_Icc.mpr zero_le_one)
    change s = 0 at h0
    subst s
    exact he p q hp (by simpa using hq)
  obtain ⟨s, hs, hs'⟩ := not_subset.mp hn
  have hs0 : 0 < (s : ℝ) := hs.1
  have hs1 : (s : ℝ) < 1 := hs.2
  have hsq : (s : ℝ) ^ 2 < 1 := by
    rw [sq]
    exact (mul_le_of_le_one_right hs0.le hs1.le).trans_lt hs1
  refine ⟨(s : ℝ) ^ 2, ⟨push B s, continuous_push B hs0⟩, ⟨sq_pos_of_pos hs0, hsq⟩,
    fun p i ↦ (B i).raised _ _, fun p hp ↦ funext fun i ↦ (B i).fixed _ _ (hp i), ?_⟩
  intro p
  by_contra h
  exact hs' ⟨(s, p, push B s p), ⟨h, rfl⟩, rfl⟩

end Products

end TopologyByExample.LuzinResolution
