/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SequenceApex.Diagonal

/-!
# Coding maps defined on a closed neighbourhood

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.SequenceApex

open Cardinal hiding univ
open Space

private def record (a : ℕ → Space) (g : Space → Space) (n : ℕ) : Ambient × Ambient :=
  (j (a n), j (g (a n)))

private theorem record_near {a : ℕ → Space} {g : Space → Space}
    (ha : DenseRange a) {x : Space} {z : Ambient}
    (hp : Predicts (record a g) (seq x) z)
    {U : Set Space} (hu : U ∈ 𝓝 x) {V : Set Ambient} (hv : IsOpen V) (hz : z ∈ V) :
    ∃ y ∈ U, j (g y) ∈ V := by
  obtain ⟨P, hP, ho, hx⟩ := mem_nhds_iff.mp hu
  obtain ⟨O, hO, ht, hs⟩ := (trace.opens _).mp ho x hx
  obtain ⟨W, hW, ht', hs'⟩ := hp V hv hz
  obtain ⟨n, hn, hn'⟩ := ((ht true).and (ht' true)).exists
  obtain ⟨m, hm, hm'⟩ := (dense.comp ha trace.continuous).exists_mem_open
    (hO.inter hW) ⟨_, hn, hn'⟩
  exact ⟨a m, hP (hs hm), hs' m hm'⟩

private theorem safe_record {a : ℕ → Space} {f g : Space → Space} {A : Set Space}
    (ha : DenseRange a) (hc : IsClosed A) (hf : ∀ x ∈ A, ContinuousAt f x)
    (hg : EqOn g f A) (hg' : ∀ x ∉ A, g x = apex) : Safe (record a g) := by
  intro i z hz
  by_cases hx : node i ∈ A
  · have he : e z = j (f (node i)) := by
      by_contra he
      obtain ⟨V, W, hv, hw, hvz, hwx, hd⟩ := t2_separation he
      have hn : (j ∘ f) ⁻¹' W ∈ 𝓝 (node i) :=
        (trace.continuous.continuousAt.comp (hf _ hx)) (hw.mem_nhds hwx)
      obtain ⟨y, hy, hz', he'⟩ := record_near ha (x := node i) hz hn
        (hv.inter isOpen_compl_singleton) ⟨hvz, (e_ne z).symm⟩
      have hy' : y ∈ A := by
        by_contra hh
        exact he' (by rw [hg' y hh]; rfl)
      rw [hg hy'] at hz'
      exact disjoint_left.mp hd hz' hy
    cases hm : f (node i) with
    | apex =>
      rw [hm] at he
      exact (e_ne z he.symm).elim
    | node k =>
      rw [hm] at he
      exact ⟨k, e_open.injective he⟩
  obtain ⟨x, hx, hn⟩ := record_near ha (x := node i) hz (hc.isOpen_compl.mem_nhds hx)
    isOpen_compl_singleton (show e z ∈ ({endPoint}ᶜ : Set Ambient) from (e_ne z).symm)
  exact (hn (by rw [hg' x hx]; rfl)).elim

/-- The diagonal bound also applies in the interior of a closed set on
which the map is continuous at each point. -/
theorem small_on {A : Set Space} {f : Space → Space} (hc : IsClosed A)
    (hf : ∀ x ∈ A, ContinuousAt f x) :
    #(f '' {x ∈ interior A | f x ≠ x}) < 𝔠 := by
  classical
  have := separable
  let g (x : Space) := if x ∈ A then f x else apex
  have hg : EqOn g f A := fun _ h ↦ ite_eq_left h
  have hs := safe_record (denseRange_denseSeq Space) hc hf hg (fun _ h ↦ ite_eq_right h)
  refine hs.small fun x hx V hv hy ↦ ?_
  have hn : (j ∘ f) ⁻¹' V ∈ 𝓝 x :=
    (trace.continuous.continuousAt.comp (hf x (interior_subset hx))) (hv.mem_nhds hy)
  obtain ⟨P, hp, ho, hm⟩ := mem_nhds_iff.mp
    (inter_mem hn (mem_interior_iff_mem_nhds.mp hx))
  obtain ⟨O, hO, ht, hs'⟩ := (trace.opens _).mp ho x hm
  refine ⟨O, hO, ht, fun n h ↦ ?_⟩
  have hh := hp (hs' (show j (denseSeq Space n) ∈ O from h))
  change j (g (denseSeq Space n)) ∈ V
  rw [hg hh.2]
  exact hh.1

end TopologyByExample.SequenceApex
