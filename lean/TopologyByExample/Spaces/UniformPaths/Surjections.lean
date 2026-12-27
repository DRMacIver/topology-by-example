/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UniformPaths.Markers

/-!
# Where a continuous surjection must send the spiral

Lift preimages of the parallel midpoints to the two compact parameter spaces.
At a limiting preimage the curve index cannot be isolated, since the marker is
locally constant on individual curves above phase one half. The only remaining
sources are the spiral, the limiting circle and the lens. Compact local connectedness
of parameter spaces for the last two rules out all but finitely many target indices.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Set Topology Function TopologicalSpace

namespace TopologyByExample.UniformPaths

open scoped OnePoint unitInterval

variable {A : Type*} [TopologicalSpace A]

/-- Images of limit points of parameters mapping to a parallel midpoint. -/
private def hits (g : A × I → X) (n : ℕ) :=
  g '' closure (g ⁻¹' range fun k : ℕ => centre n k)

private lemma hits_closed [CompactSpace A] {g : A × I → X} (hg : Continuous g) (n : ℕ) :
    IsClosed (hits g n) :=
  (isClosed_closure.isCompact.image hg).isClosed

private lemma mem_hits {g : A × I → X} {x : A × I} {n k : ℕ} (hx : g x = centre n k) :
    centre n k ∈ hits g n :=
  ⟨x, subset_closure ⟨k, hx.symm⟩, hx⟩

private lemma nonisolated_hit {g : A × I → X} (hg : Continuous g) {n : ℕ}
    (h : centre n ∞ ∈ hits g n) :
    ∃ i t, g (i, t) = centre n ∞ ∧ ¬IsOpen ({i} : Set A) := by
  obtain ⟨⟨i, t⟩, hc, he⟩ := h
  refine ⟨i, t, he, fun hi => ?_⟩
  let := interval_locallyConnected
  have hg' : Continuous fun u : I => g (i, u) := hg.comp (continuous_const.prodMk continuous_id)
  have ht : phase (g (i, t)) ≠ 0 := by rw [he]; exact middle_ne_zero
  have hm := mark_locally_constant hg' (x := t) ht
  have h₁ : ∀ᶠ y in 𝓝 (i, t), y.1 = i :=
    (hi.preimage continuous_fst).mem_nhds (x := (i, t)) rfl
  have h₂ : ∀ᶠ y in 𝓝 (i, t), mark (g (i, y.2)) = mark (g (i, t)) :=
    (continuous_snd.tendsto (i, t)).eventually hm
  apply mem_closure_iff_frequently.mp hc
  filter_upwards [h₁, h₂] with y hy hm'
  rintro ⟨k, hk⟩
  apply mark_distinguishes n k
  change centre n k = g y at hk
  rw [hk, ← he]
  rw [← hy] at hm' ⊢
  exact hm'

lemma tendsto_centre (n : ℕ) :
    Tendsto (fun k : ℕ => centre n k) atTop (𝓝 (centre n ∞)) := by
  have h : Continuous (centre n) :=
    continuous_turn.comp
      (show Continuous fun k : K => (((n : K), k), half) by fun_prop)
  exact (h.tendsto ∞).comp tendsto_index

variable {f : X → X}

/-- Every sufficiently late turn midpoint has a preimage on the spiral itself. -/
theorem maps_spiral (hf : Continuous f) (hs : Surjective f) :
    ∀ᶠ n : ℕ in atTop, centre n ∞ ∈ f '' spiral := by
  let := interval_locallyConnected
  let g : (K × K) × I → X := fun p => f (turn p.1.1 p.1.2 p.2)
  let j : Slot × I → X := fun p => f (spoke p.1 p.2)
  have hg : Continuous g := hf.comp continuous_turn
  have hj : Continuous j := hf.comp continuous_spoke
  have hl : Continuous (fun t => f (turn ∞ ∞ t)) := hf.comp (continuous_turn_at _ _)
  have hq : Continuous limitSlot :=
    (continuous_const.prodMk continuous_id).subtype_mk _
  have hd : Continuous (fun p : I × I => f (spoke (limitSlot p.1) p.2)) :=
    hj.comp ((hq.comp continuous_fst).prodMk continuous_snd)
  filter_upwards [eventually_miss hl, eventually_miss hd] with n hn hnd
  have h : centre n ∞ ∈ hits g n ∪ hits j n := by
    apply ((hits_closed hg n).union (hits_closed hj n)).mem_of_tendsto (tendsto_centre n)
    refine Eventually.of_forall fun k => ?_
    obtain ⟨x, hx⟩ := hs (centre n k)
    rcases cases_X x with ⟨i, a, t, rfl⟩ | ⟨p, t, rfl⟩
    · exact Or.inl (mem_hits (x := ((i, a), t)) hx)
    · exact Or.inr (mem_hits (x := (p, t)) hx)
  rcases h with h | h
  · obtain ⟨⟨i, k⟩, t, he, hi⟩ := nonisolated_hit hg h
    change f (turn i k t) = centre n ∞ at he
    rcases i with _ | i
    · exact (hn ⟨t, (congrArg f (turn_infty k t)).symm.trans he⟩).elim
    rcases k with _ | k
    · exact ⟨_, mem_iUnion.mpr ⟨i, ⟨t, rfl⟩⟩, he⟩
    · have h' := (isolated_index i).prod (isolated_index k)
      rw [singleton_prod_singleton] at h'
      exact (hi h').elim
  obtain ⟨p, t, he, hp⟩ := nonisolated_hit hj h
  by_cases e : p.val.1 = ∞
  · have e' : p = limitSlot p.val.2 := Subtype.ext (Prod.ext e rfl)
    exact (hnd ⟨(p.val.2, t), (congrArg (fun q => j (q, t)) e').symm.trans he⟩).elim
  obtain ⟨i, hi⟩ := OnePoint.ne_infty_iff_exists.mp e
  exact (hp (by rw [eq_finiteSlot hi.symm]; exact isolated_slot i)).elim

end TopologyByExample.UniformPaths
