/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Canonical

/-!
# The bijection of generic filters for a dense embedding

We use the reduction-based complete embeddings in the forcing library.
The old generic is recovered by pullback. Membership in the new generic
is witnessed by a single condition in the old one.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {P Q : ForcingPoset M}
  {G H : Set ZFSet.{u}}

/-- Within a fixed forcing a generic filter is maximal among filters. -/
theorem IsGeneric.eq_of_subset_filter (hG : IsGeneric P G) (hH : IsFilter P H) (h : G ⊆ H) :
    G = H := by
  apply Set.Subset.antisymm h
  intro p hp
  have hpP := hH.subset hp
  have hd : Definable1 M (fun q => P.Le q p ∨ P.Incompat q p) :=
    (((P.delta0_le 1 0).or (P.delta0_incompat 1 0)).spec
      (TransitiveModel.trans P.P_mem hpP)).toDefinable
  have hdense : ∀ q ∈ P.P, P.Le q P.one →
      ∃ r ∈ P.P, P.Le r q ∧ (P.Le r p ∨ P.Incompat r p) := by
    intro q hq _
    by_cases hc : P.Compat q p
    · obtain ⟨r, hr, hrq, hrp⟩ := hc
      exact ⟨r, hr, hrq, Or.inl hrp⟩
    exact ⟨q, hq, .refl hq, Or.inr hc⟩
  obtain ⟨r, hr, hrp | hn, _⟩ := hG.meets_definable_denseBelow hG.one_mem hd hdense
  · exact hG.upward hr hpP hrp
  · exact (hn (hH.compat (h hr) hp)).elim

namespace CompleteEmbedding

variable (i : CompleteEmbedding P Q)

/-- The upward closure of the image of a set of conditions. -/
def push (G : Set ZFSet.{u}) : Set ZFSet.{u} :=
  {q | ∃ p ∈ G, Q.Le (apply i.fn p) q}

theorem push_filter (hG : IsFilter P G) : IsFilter Q (i.push G) where
  subset := fun _ ⟨_, _, h⟩ => h.mem_right
  one_mem := ⟨_, hG.one_mem, ForcingPoset.le_one' (i.apply_mem_P P.one_mem_P)⟩
  upward := by
    rintro _ _ ⟨p, hp, hpq⟩ _ hq
    exact ⟨p, hp, hpq.trans hq⟩
  directed := by
    rintro _ _ ⟨p, hp, h₁⟩ ⟨q, hq, h₂⟩
    obtain ⟨r, hr, hrp, hrq⟩ := hG.directed hp hq
    exact ⟨_, ⟨r, hr, .refl (i.apply_mem_P (hG.subset hr))⟩,
      (i.mono _ hrp.mem_left _ hrp.mem_right hrp).trans h₁,
      (i.mono _ hrq.mem_left _ hrq.mem_right hrq).trans h₂⟩

theorem graph_pair {p} (hp : p ∈ P.P) : ZFSet.pair p (apply i.fn p) ∈ i.fn :=
  pair_apply_mem (isFunction_of_isFunc i.isFunc) ((dom_eq_of_isFunc i.isFunc).symm ▸ hp)

theorem compat_of_apply {p q} (hp : p ∈ P.P) (hq : q ∈ P.P)
    (h : Q.Compat (apply i.fn p) (apply i.fn q)) : P.Compat p q :=
  Classical.byContradiction fun hn => i.incompat p hp q hq hn h

namespace Dense

variable {i} (hi : i.Dense)
include hi

theorem push_isGeneric (hG : IsGeneric P G) : IsGeneric Q (i.push G) := by
  refine { i.push_filter hG.toIsFilter with meets_dense := ?_ }
  intro D hD hden
  let F (p : ZFSet.{u}) := ∃ q ∈ Q.P, ZFSet.pair p q ∈ i.fn ∧ ∃ d ∈ D, Q.Le q d
  have hdef : Definable1 M F :=
    (Delta0Pred.bex_const TransitiveModel.trans Q.P_mem
      ((Delta0Pred.pair_mem_const TransitiveModel.trans TransitiveModel.nonempty i.fn_mem 1 0).and
        (Delta0Pred.bex_const TransitiveModel.trans hD (Q.delta0_le 1 0)))).toDefinable
  have hdense : ∀ p ∈ P.P, P.Le p P.one → ∃ s ∈ P.P, P.Le s p ∧ F s := by
    intro p hp _
    obtain ⟨d, hd, hdp⟩ := hden _ (i.apply_mem_P hp)
    obtain ⟨r, hr, hrd⟩ := hi _ hdp.mem_left
    obtain ⟨s, hs, hsr, hsp⟩ := i.compat_of_apply hr hp
      (ForcingPoset.Compat.of_le (hrd.trans hdp))
    exact ⟨s, hs, hsp, _, i.apply_mem_P hs, i.graph_pair hs, d, hd,
      (i.mono s hs r hr hsr).trans hrd⟩
  obtain ⟨p, hp, ⟨q, _, hpq, d, hd, hqd⟩, _⟩ :=
    hG.meets_definable_denseBelow hG.one_mem hdef hdense
  exact ⟨d, ⟨p, hp, by rwa [apply_eq_of_mem (isFunction_of_isFunc i.isFunc) hpq]⟩, hd⟩

theorem push_preimage (hH : IsGeneric Q H) : i.push (i.preimage H) = H := by
  apply (hi.push_isGeneric (i.preimage_isGeneric hH)).eq_of_subset_filter hH.toIsFilter
  rintro q ⟨_, ⟨_, hp⟩, hq⟩
  exact hH.upward hp hq.mem_right hq

theorem preimage_push (hG : IsGeneric P G) : i.preimage (i.push G) = G := by
  symm
  apply hG.eq_of_subset_filter (i.preimage_isGeneric (hi.push_isGeneric hG)).toIsFilter
  intro p hp
  exact ⟨hG.subset hp, p, hp, .refl (i.apply_mem_P (hG.subset hp))⟩

end Dense

end CompleteEmbedding

end TopologyByExample.Forcing
