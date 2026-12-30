/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Independence.TransversalLimit
public import TopologyByExample.Theorems.Independence.Copies
import all TopologyByExample.Theorems.Independence.Neighbours

/-!
# A Čech-complete space which is not Dieudonné complete

The tags over a single vertex give a closed discrete sequence. Any open
expansion of that sequence contains a convergent selection, obtained
by adjoining one fixed compatible coordinate to all the tags.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Independence

open Cardinal hiding univ

open CorsonCcc

namespace Punctured

variable {E : Type} [DecidableEq E] [Uncountable E] {C : Set (Finset E)}
    (h : IsCccComplex C)

include h in
/-- Every choice of neighbourhoods of the terms admits a convergent selection,
although the original sequence has no limit. -/
theorem escaping_sequence :
    ∃ x : ℕ → Space (copies C), (¬ ∃ p, Tendsto x atTop (𝓝 p)) ∧
      ∀ U : ℕ → Set (Space (copies C)), (∀ n, U n ∈ 𝓝 (x n)) →
        ∃ (y : ℕ → Space (copies C)) (p : Space (copies C)),
          (∀ n, y n ∈ U n) ∧ Tendsto y atTop (𝓝 p) := by
  obtain ⟨a, ha⟩ := many_neighbours h
  let v := vertex (copies_complex h)
  refine ⟨fun n ↦ v (a, n), ?_, fun U hu ↦ ?_⟩
  · rintro ⟨p, hp⟩
    obtain ⟨⟨i, m⟩, hi⟩ := p.property
    have hmem := hp.eventually ((clopen_hit (C := copies C) (i, m)).isOpen.mem_nhds hi)
    obtain ⟨n, hn, hmn⟩ := (hmem.and (eventually_gt_atTop m)).exists
    exact hmn.ne (congrArg Prod.snd ((bits_vertex _ _ _).mp hn))
  obtain ⟨b, _, hb, hs⟩ := neighbours h ha id (fun n ↦ interior (U n))
    (fun _ ↦ isOpen_interior) fun n ↦ mem_interior_iff_mem_nhds.mpr (hu n)
  choose y hy using pair_point h hb
  refine ⟨y, v (b, 0), fun n ↦ interior_subset (hs n _ (hy n)), ?_⟩
  refine (nhds_basis_opens _).tendsto_right_iff.mpr ?_
  rintro V ⟨hx, hv⟩
  obtain ⟨I, hi⟩ := cylinder hv hx
  obtain ⟨N, hn⟩ := Finset.exists_nat_subset_range (I.image Prod.snd)
  filter_upwards [eventually_ge_atTop N] with n hN
  refine hi _ fun i him ↦ Bool.eq_iff_iff.mpr ?_
  rw [hy, show v = vertex (copies_complex h) from rfl, bits_vertex]
  apply or_iff_right
  rintro rfl
  exact hN.not_gt (Finset.mem_range.mp (hn (Finset.mem_image_of_mem Prod.snd him)))

include h in
/-- There is no complete uniformity inducing this topology. -/
theorem not_dieudonne : ¬ DieudonneCompleteSpace (Space (copies C)) := by
  intro hd
  obtain ⟨x, hn, hs⟩ := escaping_sequence h
  exact hn (converges_iff_selections.mpr hs)

include h in
/-- The divergent sequence with convergent selections, together with the resulting
failure of Dieudonné completeness. -/
theorem tagged_not_dieudonne :
    (∃ x : ℕ → Space (copies C), (¬ ∃ p, Tendsto x atTop (𝓝 p)) ∧
      ∀ U : ℕ → Set (Space (copies C)), (∀ n, U n ∈ 𝓝 (x n)) →
        ∃ (y : ℕ → Space (copies C)) (p : Space (copies C)),
          (∀ n, y n ∈ U n) ∧ Tendsto y atTop (𝓝 p)) ∧
      ¬ DieudonneCompleteSpace (Space (copies C)) :=
  ⟨escaping_sequence h, not_dieudonne h⟩

end Punctured

end TopologyByExample.Independence
