/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BernsteinActionDensityChoices
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# A dense set with distinct values at one coordinate

Vary that coordinate of each point in a countable dense set. This prevents matching the
resulting dense set with another containing a repeated coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BernsteinAction

variable {I : Type} {X : I → Type} [∀ i, TopologicalSpace (X i)]
  [SeparableSpace (∀ i, X i)]

theorem dense_transversal (X : I → Type) [∀ i, TopologicalSpace (X i)]
    [SeparableSpace (∀ i, X i)] [Nonempty (∀ i, X i)] (i : I)
    [T1Space (X i)] [FirstCountableTopology (X i)] [PerfectSpace (X i)] :
    ∃ E : Set (∀ i, X i), E.Countable ∧ Dense E ∧ InjOn (fun x ↦ x i) E := by
  classical
  obtain ⟨D, hc, hd⟩ := exists_countable_dense (∀ i, X i)
  obtain ⟨f, hf⟩ := (hc.prod (countable_univ : (univ : Set ℕ).Countable)).exists_eq_range
    (hd.nonempty.prod univ_nonempty)
  choose B hb using fun x : X i ↦ (𝓝 x).exists_antitone_basis
  obtain ⟨z, hz, hm⟩ := distinct_choices fun n ↦ (hb ((f n).1 i)).mem (f n).2
  let e := fun n ↦ update (f n).1 i (z n)
  refine ⟨range e, countable_range _, dense_iff_inter_open.mpr ?_, ?_⟩
  · intro U hu hn
    obtain ⟨x, hx, hd⟩ := hd.inter_open_nonempty _ hu hn
    let a := fun y : X i ↦ update x i y
    have ha : Continuous a := continuous_const.update i continuous_id
    have hx' : x i ∈ a ⁻¹' U := by simpa only [mem_preimage, a, update_eq_self]
    obtain ⟨k, hk⟩ := (hb _).mem_iff.mp ((hu.preimage ha).mem_nhds hx')
    obtain ⟨n, he⟩ := (show (x, k) ∈ range f from hf ▸ ⟨hd, mem_univ _⟩)
    refine ⟨e n, ?_, mem_range_self n⟩
    have h := hm n
    rw [he] at h
    unfold e
    rw [he]
    exact hk h
  · rintro _ ⟨m, rfl⟩ _ ⟨n, rfl⟩ h
    simp only [e, update_self] at h
    exact congrArg e (hz h)

variable [∀ i, T2Space (X i)]

theorem Cross.not_cdh_at [Nonempty (∀ i, X i)] (hc : Cross X)
    (i j : I) (hne : i ≠ j) [FirstCountableTopology (X i)] [PerfectSpace (X i)]
    [Nontrivial (X j)] : ¬CountableDenseHomogeneousSpace (∀ i, X i) := by
  classical
  intro h
  obtain ⟨E, hE, hd, hi⟩ := dense_transversal X i
  obtain ⟨x, hx⟩ := hd.nonempty
  obtain ⟨z, hz⟩ := exists_ne (x j)
  let y := update x j z
  have he : y i = x i := update_of_ne hne _ _
  obtain ⟨g, hg⟩ := h.out (insert y E) E (hE.insert _) (hd.mono (subset_insert _ _)) hE hd
  have hx' : g x ∈ E := hg ▸ mem_image_of_mem g (show x ∈ insert y E from mem_insert_of_mem _ hx)
  have hy : g y ∈ E := hg ▸ mem_image_of_mem g (mem_insert _ _)
  have e : y = x := g.injective (hi hy hx' (hc.depends g.continuous he))
  exact hz ((update_self j z x).symm.trans (congrFun e j))

theorem Cross.not_cdh [Nontrivial I] [∀ i, Nontrivial (X i)]
    [∀ i, FirstCountableTopology (X i)] [∀ i, PerfectSpace (X i)] (hc : Cross X) :
    ¬CountableDenseHomogeneousSpace (∀ i, X i) := by
  obtain ⟨i, j, hne⟩ := exists_pair_ne I
  exact hc.not_cdh_at i j hne

end TopologyByExample.BernsteinAction
