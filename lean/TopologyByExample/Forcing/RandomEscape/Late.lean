/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomEscape.Requirements
import TopologyByExample.Forcing.RandomEscape.Covers

/-!
# Passing a successor stage with prescribed initial bits

At most one input uses the new stage. Apply the earlier-stage hypothesis
beyond that input to the invariant relation of all finite covers. The
common extension can then inherit every required bit from the earlier stage.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomEscape

variable {M : CTM.{u}} {b : Book M} {d : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}}
  {β I U : ZFSet.{u}}

private theorem avoid_stage (hd : Separated d) (β : ZFSet.{u}) {N : ZFSet.{u}}
    (hN : N ∈ ZFSet.omega) :
    ∃ L ∈ ZFSet.omega, N ⊆ L ∧ ∀ m ∈ ZFSet.omega, L ⊆ m → ∀ i ∈ ZFSet.omega, d m i ≠ β := by
  by_cases h : ∃ n ∈ ZFSet.omega, ∃ j ∈ ZFSet.omega, d n j = β
  · obtain ⟨n, hn, j, hj, he⟩ := h
    obtain ⟨a, rfl⟩ := mem_omega_iff.mp hN
    obtain ⟨t, rfl⟩ := mem_omega_iff.mp hn
    refine ⟨_, zfNat_mem_omega (max a (t + 1)), zfNat_subset_iff.mpr (le_max_left _ _), ?_⟩
    intro m hm hLm i hi he'
    have htm := hLm (zfNat_mem_iff.mpr (le_max_right a (t + 1)))
    exact ZFSet.mem_irrefl m ((hd m hm _ hn i hi j hj (he'.trans he.symm)).symm ▸ htm)
  exact ⟨N, hN, fun _ hx ↦ hx, fun m hm _ i hi he ↦ h ⟨m, hm, i, hi, he⟩⟩

/-- Lift the zero requirements to a successor stage by passing the possible
input using its last coordinate. -/
theorem hits_next (hβ : β ∈ aleph2In M.carrier) (hd : Separated d)
    (ih : ∀ V ∈ M.carrier, Predense M.carrier b.order β V → Invariant b d β V →
      Hits M.carrier b.order β V (Zeros b I d β))
    (hu : U ∈ M.carrier) (hp : Predense M.carrier b.order (insert β β) U)
    (hinv : Invariant b d (insert β β) U) :
    Hits M.carrier b.order (insert β β) U (Zeros b I d (insert β β)) := by
  let C (m K w : ZFSet.{u}) := Zeros b I d β m K w ∧ ∀ i ∈ ZFSet.omega, d m i ≠ β
  refine hits_succ M (C := C) b.book_mem b.func b.e_mem b.stage hβ hu ?_ ?_
  · rintro m _ K hK k hk w _ q _ hqw ⟨hz, hlate⟩ i hi hdi
    have hiK : i ∈ K := by
      rcases ZFSet.mem_insert_iff.mp hi with rfl | h
      · exact hk
      exact (isOrdinal_omega.mem hK).isTransitive _ hk h
    have hiω := isOrdinal_omega.isTransitive _ hK hiK
    have hiβ := (ZFSet.mem_insert_iff.mp hdi).resolve_left (hlate i hiω)
    have hwt := hz i (ZFSet.mem_insert_of_mem _ hiK) hiβ
    exact (fsIterLe_preorder_and_restrict (M := M.carrier) (book := b.book) _
      (ZFSet.mem_insert _ _)).2.1 _ _ _ hqw hwt
  intro s hs
  obtain ⟨V, hV, hpV, hiff⟩ := exists_succ_projection b hβ hu hp hs
  have hIV : Invariant b d β V := by
    intro n hn i hi hdi c hcb hcn m hm k hk p hpm q hl hmem
    have hq := hl.stage (ZFSet.mem_insert_of_mem _ hβ) hpm
    have hcov := (hiff m hm k hk p hpm).mp hmem
    have hr := hinv n hn i hi (ZFSet.mem_insert_of_mem _ hdi) c hcb hcn m hm
    apply (hiff m hm k hk q hq).mpr
    subst b
    exact c.succ_covers hβ (hcn.symm ▸ hdi) hl hr hk hcov
  refine ⟨V, fun m hm k hk w hw ↦ (hiff m hm k hk w hw).mp, ?_⟩
  intro p hpm N hN
  obtain ⟨L, hL, hNL, hlate⟩ := avoid_stage hd β hN
  obtain ⟨m, hm, hLm, k, hk, r, hr, hmem, q, hq, hqp, hqr, hz⟩ :=
    ih V hV hpV hIV p hpm L hL
  exact ⟨m, hm, fun _ hx ↦ hLm (hNL hx), k, hk, r, hr, hmem, q, hq, hqp, hqr, hz,
    hlate m hm hLm⟩

end TopologyByExample.Forcing.RandomEscape
