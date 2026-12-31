/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SpreadClosure.Moves
public import TopologyByExample.Spaces.SpreadClosure.DenseExtension

/-!
# Closing a small subspace under both kinds of witnesses

Each accumulation request is indexed by its sequence and label.
Each motion request is indexed by the image of a fixed dense
sequence. Thus at most continuum many points need to be retained
for each countable sequence in the developing subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SpreadClosure

open Cardinal hiding univ

namespace Moves

variable {K : Type} [TopologicalSpace K]

/-- The sequence whose presence requires retaining a witness. -/
def trigger (d : ℕ → K) : Task K → ℕ → K :=
  Sum.elim (fun a ↦ a.1) (fun g ↦ g.val ∘ d)

/-- Each sequence requires at most continuum many witnesses. -/
theorem fibre_small [T2Space K] {d : ℕ → K} (hd : DenseRange d) (s : ℕ → K) :
    #{a | trigger d a = s} ≤ 𝔠 := by
  let f : Task K → Mark ⊕ Unit := Sum.elim (Sum.inl ∘ Prod.snd) (fun _ ↦ Sum.inr ())
  have hi : Injective (fun a : {a | trigger d a = s} ↦ f a.val) := by
    rintro ⟨a,ha⟩ ⟨b,hb⟩ he
    have h := ha.trans hb.symm
    apply Subtype.ext
    rcases a with a | a <;> rcases b with b | b
    · exact congrArg Sum.inl (Prod.ext (Embedding.ext (congrFun h)) (Sum.inl.inj he))
    · cases he
    · cases he
    · exact congrArg Sum.inr (traces hd h)
  refine (mk_le_of_injective hi).trans ?_
  rw [mk_sum,lift_id,lift_id,card_mark,mk_unit]
  exact add_le_of_le aleph0_le_continuum le_rfl (one_le_aleph0.trans aleph0_le_continuum)

/-- Retain each requested point when its indexing sequence appears,
without introducing points outside the starting set and selected range. -/
theorem retain [T2Space K] {d : ℕ → K} (hd : DenseRange d) (e : Task K ↪ K)
    {S : Set K} (hs : #S ≤ 𝔠) :
    ∃ Y : Set K, S ⊆ Y ∧ Y ⊆ S ∪ range e ∧ #Y ≤ 𝔠 ∧
      ∀ a, (∀ n, trigger d a n ∈ Y) → e a ∈ Y := by
  let F (s : ℕ → K) := S ∪ e '' {a | trigger d a = s}
  have hm (s : ℕ → K) : #(F s) ≤ 𝔠 :=
    (mk_union_le _ _).trans (add_le_of_le aleph0_le_continuum hs
      (mk_image_le.trans (fibre_small hd s)))
  obtain ⟨H,hx,hc,h⟩ := CardinalFunctions.CountableSpread.exists_closed_under
    aleph0_le_continuum continuum_power_aleph0 F hm (d 0)
  refine ⟨H ∩ (S ∪ range e),fun x he ↦ ⟨h (fun _ ↦ d 0) (fun _ ↦ hx) (Or.inl he),
    Or.inl he⟩,inter_subset_right,(mk_le_mk_of_subset inter_subset_left).trans hc,?_⟩
  intro a ha
  exact ⟨h (trigger d a) (fun n ↦ (ha n).1) (Or.inr ⟨a,rfl,rfl⟩),Or.inr (mem_range_self _)⟩

/-- Every homeomorphism of the retained subspace would move one
of its points out of the subspace unless it were the identity. -/
theorem rigid [T2Space K] [CompactSpace K] [ExtremallyDisconnected K] {d : ℕ → K}
    (hd : DenseRange d) {e : Task K ↪ K} {S Y : Set K} (h₀ : range d ⊆ S)
    (hf : ∀ g : Motion K, g.val (e (Sum.inr g)) ∉ S ∪ range e)
    (hs : S ⊆ Y) (hy : Y ⊆ S ∪ range e)
    (h : ∀ a, (∀ n, trigger d a n ∈ Y) → e a ∈ Y) : RigidSpace Y := by
  constructor
  intro f
  obtain ⟨g,hg⟩ := extend_homeo (Dense.mono (h₀.trans hs) hd) f
  have he : g = Homeomorph.refl K := by
    by_contra hn
    let a : Motion K := ⟨g,hn⟩
    have hm (x : K) (hx : x ∈ Y) : g x ∈ Y := (hg ⟨x,hx⟩).symm ▸ (f ⟨x,hx⟩).property
    have hp := h (Sum.inr a) fun n ↦ hm (d n) (hs (h₀ (mem_range_self n)))
    exact hf a (hy (hm _ hp))
  subst g
  exact Homeomorph.ext fun x ↦ Subtype.ext (hg x).symm

end Moves

end TopologyByExample.SpreadClosure
