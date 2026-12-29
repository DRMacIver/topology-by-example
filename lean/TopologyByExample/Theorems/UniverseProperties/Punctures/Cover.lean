/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UniverseProperties.Punctures.Patch

/-!
# A countable cover closes the separation argument

Given a countable open cover of each puncture, its successive remainders
form another test by compactness. Apply first countable separation again
and group the tips by the chosen cutoff. Within a group, the only possible
overlaps lie in a fixed finite part of the cover, so finitely many earlier
shrinkings suffice.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CoherentNormality.Punctures.Frame

open Set Filter Cardinal Topology

variable {X I : Type} [TopologicalSpace X] {D : Frame I X}

private def remainder (D : Frame I X) (i : I) (G : ℕ → Set X)
    (ho : ∀ n, IsOpen (G n)) (hs : D.Y i ⊆ ⋃ n, G n) : Test (D.tip i) where
  sets n := {x | x ∈ D.Y i ∧ ∀ m ≤ n, x ∉ G m}
  mono _ _ h _ hx := ⟨hx.1, fun m hm ↦ hx.2 m (hm.trans h)⟩
  away _ hx := hx.1.2 rfl
  small U hU := by
    have hc : IsCompact (D.B i \ interior U) := (D.compact i).diff isOpen_interior
    have he : D.B i \ interior U ⊆ D.Y i := by
      refine fun x hx ↦ ⟨hx.1, fun he ↦ hx.2 ?_⟩
      exact (show x = D.tip i from he).symm ▸ (mem_interior_iff_mem_nhds.mpr hU)
    obtain ⟨s, h⟩ := hc.elim_finite_subcover G ho (he.trans hs)
    refine ⟨s.sup id, fun x hx ↦ ?_⟩
    by_contra hn
    obtain ⟨m, hm, hx'⟩ := mem_iUnion₂.mp (h ⟨hx.1.1, fun h ↦ hn (interior_subset h)⟩)
    exact hx.2 m (Finset.le_sup (f := id) hm) hx'

/-- A protected countable open cover of all the punctures contradicts unavoidable
overlaps of the tests. -/
theorem Meets.not_covered [NormalSpace X] [T1Space X] (hm : D.Meets)
    (hF : FirstCountableCwh) : ¬D.Covered D.Y := by
  rintro ⟨G, ho, hp, hs⟩
  have hprot (n : ℕ) : D.Protected (G n) := hp n
  unfold Protected at hprot
  choose p U hu hd using hprot
  obtain ⟨q, hq⟩ := D.protected_of_tests hF
    (fun i ↦ remainder D i (fun n ↦ G n i) (fun n ↦ ho n i) (hs i))
  let W (i : I) := ⋂ m ∈ Iic (q i), U m i
  have hw (i : I) : W i ∈ 𝓝 (D.tip i) :=
    (biInter_mem (finite_Iic (q i))).mpr fun m _ ↦ hu m i
  let r (i : I) := (Finset.range (q i + 1)).sup fun m ↦ p m i
  obtain ⟨i, j, hij, he, x, hx, hwx, hxt⟩ := hm q (fun i ↦ max (q i) (r i)) W hw
  refine disjoint_left.mp (hq i j hij) ⟨hx, fun m hmi hmx ↦ ?_⟩
    ((D.test j).mono (le_max_left _ _) hxt)
  have hu' : x ∈ U m i := mem_iInter₂.mp hwx m hmi
  refine hd m i j hij x hx hu' hmx ((D.test j).mono ?_ hxt)
  apply le_max_of_le_right
  exact Finset.le_sup (f := fun k ↦ p k j)
    (Finset.mem_range.mpr (Nat.lt_succ_of_le (hmi.trans_eq he)))

end TopologyByExample.CoherentNormality.Punctures.Frame
