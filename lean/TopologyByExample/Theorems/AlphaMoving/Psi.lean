/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaMoving.Isolated
public import TopologyByExample.Theorems.AlphaMoving.Repetitions
public import TopologyByExample.Theorems.AlphaQuotients.StrongTips
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Spaces.PsiPartitions

/-!
# Pseudonormality is moving tail selection on a compactified Ψ-space

For lists of tips a tail of the trace, together with its tip, is a
whole neighbourhood. The two moving properties therefore coincide.
They are equivalent to pseudonormality after removing infinity.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology OnePoint

namespace TopologyByExample.PsiPartitions.Data

open Alpha PsiSpace

variable {I : Type} (A : Data I)

/-- Arbitrarily many tips form a converging set at infinity. -/
theorem converges_tips : Converges (∞ : A.compactum) (range A.compactTip) := by
  refine (Psi.converges A.almostDisjoint _).mpr fun a _ ↦ finite_empty.subset ?_
  rintro n ⟨⟨i, hi⟩, -⟩
  cases coe_injective hi

/-- Distinct tips form a sequence converging to infinity. -/
theorem tendsto_tips {e : ℕ → I} (he : Injective e) :
    Tendsto (A.compactTip ∘ e) atTop (𝓝 ∞) := by
  intro U hu
  rw [← Nat.cofinite_eq_atTop]
  exact mem_cofinite.mpr (((A.converges_tips U hu).preimage
    (A.compactTip_injective.comp he).injOn).subset fun n hn ↦ ⟨mem_range_self _, hn⟩)

/-- A pseudonormal puncture allows whole tip neighbourhoods to be chosen. -/
theorem shrinksTo_tips (hp : PseudonormalSpace A.Space) {e : ℕ → I} (he : Injective e) :
    ShrinksTo ∞ (A.compactTip ∘ e) := by
  obtain ⟨g, -, hg⟩ := A.pseudonormal_iff_uniform_tails.mp hp e he
  let a (n) : range A.trace := ⟨A.trace (e n), mem_range_self _⟩
  let V (n) := basic (a n) (Finset.range (g n + 1))
  refine ⟨fun n ↦ (↑) '' V n, fun n ↦ ?_, fun U hu ↦ ?_⟩
  · exact (isOpen_image_coe.mpr (isOpen_basic _ _)).mem_nhds
      (mem_image_of_mem _ (mem_basic _ _))
  filter_upwards [(A.tendsto_tips he).eventually hu, hg U hu] with n hn ht
  rintro _ ⟨z, hz, rfl⟩
  cases z with
  | point b =>
    have hb := inr_mem_basic_iff.mp hz
    subst b
    exact hn
  | nat k =>
    obtain ⟨hm, he⟩ := inl_mem_basic_iff.mp hz
    exact ht k hm (lt_of_not_ge fun h ↦ he (Finset.mem_range.mpr (Nat.lt_succ_of_le h)))

/-- At infinity the nonisolated moving limits can only be tips. -/
theorem movingOpen_of_pseudonormal (hp : PseudonormalSpace A.Space) :
    MovingOpen (∞ : A.compactum) := by
  have := A.t2Space
  refine MovingOpen.of_injective fun z hi hn ht ↦
    ShrinksTo.of_nonisolated ht fun r hr ho ↦ ?_
  have he (n) : ∃ i, z (r n) = A.compactTip i := by
    rcases A.cases_compactum (z (r n)) with h | h | ⟨k, hk⟩
    · exact (hn _ h).elim
    · exact h
    have hu := isOpen_image_coe.mpr (isOpen_singleton_nat (𝒜 := range A.trace) k)
    rw [image_singleton] at hu
    exact (ho n (hk.symm ▸ hu)).elim
  choose e he using he
  rw [show z ∘ r = A.compactTip ∘ e from funext he]
  exact A.shrinksTo_tips hp fun i j h ↦ hr.injective (hi
    ((he i).trans ((congrArg A.compactTip h).trans (he j).symm)))

/-- Even if the neighbourhoods may be replaced by tails chosen separately
for each array, one can still separate a countable set of tips. -/
theorem pseudonormal_of_movingTails (h : MovingTails (∞ : A.compactum)) :
    PseudonormalSpace A.Space := by
  classical
  refine A.pseudonormal_iff_uniform_tails.mpr fun e he ↦ ?_
  let s (i k) : A.compactum :=
    if k ∈ A.trace (e i) then ↑(A.pt k) else A.compactTip (e i)
  have ht (i) : Tendsto (s i) atTop (𝓝 (A.compactTip (e i))) := by
    refine tendsto_nhds.mpr fun U hu hm ↦ ?_
    obtain ⟨N, hn⟩ := (A.isOpen_iff.mp (hu.preimage continuous_coe) (e i) hm).bddAbove
    filter_upwards [eventually_gt_atTop N] with k hk
    change s i k ∈ U
    unfold s
    split
    next he => exact by_contra fun h ↦ hk.not_ge (hn ⟨he, h⟩)
    exact hm
  obtain ⟨g, hg⟩ := h (fun _ ↦ coe_ne_infty _) (A.tendsto_tips he) ht
  refine ⟨fun i ↦ max i (g i), fun _ ↦ le_max_left _ _, fun U hu ↦ ?_⟩
  filter_upwards [hg U hu] with n hn k hk hl
  have hm := hn trivial k ((le_max_right _ _).trans hl.le)
  rwa [show s n k = ↑(A.pt k) from ite_eq_left hk] at hm

/-- Here the uniform tail and neighbourhood versions both describe
pseudonormality of the puncture. -/
theorem pseudonormal_moving :
    [PseudonormalSpace A.Space, MovingOpen (∞ : A.compactum),
      MovingTails (∞ : A.compactum)].TFAE := by
  tfae_have 1 → 2 := A.movingOpen_of_pseudonormal
  tfae_have 2 → 3 := fun h ↦ h.tails
  tfae_have 3 → 1 := A.pseudonormal_of_movingTails
  tfae_finish

end TopologyByExample.PsiPartitions.Data
