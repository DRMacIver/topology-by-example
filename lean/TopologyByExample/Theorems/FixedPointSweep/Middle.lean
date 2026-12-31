/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.RemovePair
public import TopologyByExample.Theorems.FixedPointSweep.Regularize
public import TopologyByExample.Theorems.FixedPointSweep.InitialRoute
public import TopologyByExample.Theorems.FixedPointSweep.TilingGrid
import Mathlib.Data.Set.Card

/-!
# Ordering and removing all middle pairs

Process the pairs in decreasing order of the first dimension.
Between successive steps restore general position and separate
the times. The subdivision of the primal grid ensures that the
same source face never needs to be treated twice.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.FixedPointIndex.Sweep

variable {m : ℕ} {δ : ℝ} {P Q : Tiling m} {R S : Route m δ}
  {A B C D : Panel m} {x y : V m} {z w : E m}
variable {H : E m → E m} {L : Set (Panel m × Panel m)}

/-- Middle pairs at which the two primal faces have a contact. -/
def middle (P Q : Tiling m) (H : E m → E m) : Set (Panel m × Panel m) :=
  {d ∈ P.faces ×ˢ Q.faces | d.1.dim + d.2.dim = m + 1 ∧
    2 ≤ d.1.dim ∧ d.1.dim < m ∧ Grid.Contact H d.1.region d.2.region}

theorem middle_finite (P Q : Tiling m) (H : E m → E m) :
    (middle P Q H).Finite := (P.finite.prod Q.finite).sep _

theorem middle_unique (h : P.grid.Prepared Q.grid H) (hb : (A, B) ∈ middle P Q H)
    (hc : (A, C) ∈ middle P Q H) : B = C := by
  obtain ⟨⟨ha, hb⟩, hd, hl, hu, hp⟩ := hb
  obtain ⟨⟨_, hc⟩, he, _, _, hq⟩ := hc
  have e : B.dim = C.dim := Nat.add_left_cancel (hd.trans he.symm)
  have eq := h.unique (Tiling.patch ha) (Tiling.patch hb)
    (show C.region ∈ Q.grid.cell B.dim from e.symm ▸ Tiling.patch hc) hd hl hu hp hq
  exact Tiling.eq_of_le hb hc eq.subset e.ge

theorem remove_middle (h : P.grid.Prepared Q.grid H) (hm : 0 < m)
    (hδ : 0 < δ) {L : Set (Panel m × Panel m)} (hl : L.Finite) (hs : L ⊆ middle P Q H) :
    ∃ R : Route m δ, Avoid R P L := by
  rcases L.eq_empty_or_nonempty with he | hne
  · obtain ⟨R⟩ := Route.exists_route hm hδ
    exact ⟨R, fun d hd ↦ (notMem_empty d (he ▸ hd)).elim⟩
  obtain ⟨⟨A, B⟩, hab, hmin⟩ := exists_min_image L (fun d ↦ d.1.dim) hl hne
  let U := L \ {(A, B)}
  have hu : U.Finite := hl.sdiff
  obtain ⟨R, av⟩ := remove_middle h hm hδ hu (sdiff_subset.trans hs)
  obtain ⟨S, hr, hv⟩ := regular_avoid hm Q hu av
  have hd (d) (hd : d ∈ U) : d.1 ∈ P.faces ∧ A ≠ d.1 ∧ A.dim ≤ d.1.dim := by
    refine ⟨(hs hd.1).1.1, ?_, hmin _ hd.1⟩
    obtain ⟨C, D⟩ := d
    rintro (e : A = C)
    subst C
    exact hd.2 (Prod.ext rfl (middle_unique h (hs hd.1) (hs hab)))
  have hpair := hs hab
  obtain ⟨⟨ha, hb⟩, hsum, hlo, _, _⟩ := hpair
  have hlt : B.dim < m := by
    change A.dim + B.dim = m + 1 at hsum
    change 2 ≤ A.dim at hlo
    omega
  obtain ⟨T, ht⟩ := remove_pair hr ha hb hsum hlt hu hd hv
  rw [show insert (A, B) U = L by unfold U; rw [insert_sdiff_singleton, insert_eq_of_mem hab]] at ht
  exact ⟨T, ht⟩
termination_by L.ncard
decreasing_by exact ncard_sdiff_singleton_lt_of_mem hab hl

theorem position_middle (h : P.grid.Prepared Q.grid H) (hm : 0 < m) (hδ : 0 < δ) :
    ∃ R : Route m δ, Positioned R P Q ∧ Avoid R P (middle P Q H) := by
  have hf := middle_finite P Q H
  obtain ⟨_, hav⟩ := remove_middle h hm hδ hf (Subset.refl _)
  exact position_avoid hm Q hf hav

end TopologyByExample.FixedPointIndex.Sweep
