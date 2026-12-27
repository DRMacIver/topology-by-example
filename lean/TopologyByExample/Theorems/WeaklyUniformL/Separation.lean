/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeaklyUniformL.Basis

/-!
# Clopen columns and nonseparability

Below a column's height, all its points have only finitely many possible
incidences at any fixed level. Above it the growing tests exclude the
column whenever it is absent.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.WeaklyUniformL

open Set
open SpecialAronszajn DiamondMetaLindelof

namespace Rules

open TopologicalSpace Topology

variable (u : Rules) {b : Stage} {p : Label}

theorem skip_finite (b : Stage) {s : Set Label} (hs : s.Finite) : ∃ n, (b, n) ∉ s := by
  by_contra! h
  exact (Set.infinite_univ (α := ℕ))
    ((hs.image Prod.snd).subset fun n _ ↦ ⟨(b, n), h n, rfl⟩)

theorem outside (h : b ∉ u.U p) : ∃ n, u.U (b, n) ⊆ (u.U p)ᶜ := by
  rcases lt_trichotomy b p.1 with hl | he | hl
  · obtain ⟨n, hn⟩ := skip_finite b ((u.finite_level hl).union (u.few p.1 b))
    refine ⟨n, fun x hx hp ↦ hn ?_⟩
    rcases (u.row_valid x).permitted p hp (b, n) hx hl with hy | hy
    · exact Or.inl ⟨hy, rfl⟩
    exact Or.inr ⟨hy, rfl⟩
  · exact (h (u.own b he.symm)).elim
  refine ⟨u.index b p, fun x hx hp ↦ h ?_⟩
  exact ((u.row_valid x).agree (b, u.index b p) hx p ⟨hl, le_rfl⟩).mp hp

theorem closed_U (p : Label) : @IsClosed Stage u.space (u.U p) := by
  let _ := u.space
  rw [← isOpen_compl_iff, u.basis.isOpen_iff]
  intro b hb
  obtain ⟨n, hn⟩ := u.outside hb
  exact ⟨_, mem_range_self (b, n), u.mem_U b n, hn⟩

theorem regular : @RegularSpace Stage u.space := by
  let _ := u.space
  apply RegularSpace.of_exists_mem_nhds_isClosed_subset
  intro b s hs
  obtain ⟨n, hn⟩ := u.local_base hs
  exact ⟨_, (u.open_U (b, n)).mem_nhds (u.mem_U b n), u.closed_U _, hn⟩

theorem t1 : @T1Space Stage u.space := by
  let _ := u.space
  apply t1Space_iff_exists_open.mpr
  intro a b h
  obtain ⟨n, hn⟩ := skip_finite a (u.pair h)
  exact ⟨_, u.open_U (a, n), u.mem_U a n, fun hb ↦ hn ⟨u.mem_U a n, hb⟩⟩

theorem nonseparable : ¬@SeparableSpace Stage u.space := by
  let _ := u.space
  intro h
  obtain ⟨D, hc, hd⟩ := exists_countable_dense Stage
  obtain ⟨b, hb⟩ := DiamondCovers.bounded hc
  obtain ⟨i, hi', hi⟩ := hd.inter_open_nonempty _ (u.open_U (b, 0)) ⟨b, u.mem_U b 0⟩
  exact (show i < b from hb hi).not_ge (u.row_bound i hi')

end Rules

end TopologyByExample.WeaklyUniformL
