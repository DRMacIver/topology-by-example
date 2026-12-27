/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.Core
import TopologyByExample.Theorems.TinyBundle004

/-!
# The countable chain condition for translation-invariant topologies

A finite-support form of the Δ-system lemma and the resulting criterion for a translation-invariant
topology on an abelian group to have countable cellularity.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Function Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.ZeroNhds

/-- Among uncountably many functions into a countable set, considered on finite sets of
coordinates and carrying a tag from a countable set, two different ones have the same tag and agree
on the common coordinates. -/
theorem exists_compatible {α X V T : Type} [Countable V] [Countable T] {S : Set α}
    (hS : ¬ S.Countable) (F : α → Finset X) (g : α → X → V) (c : α → T) :
    ∃ a ∈ S, ∃ b ∈ S, a ≠ b ∧ c a = c b ∧ ∀ x ∈ F a, x ∈ F b → g a x = g b x := by
  classical
  have hS' : ℵ₁ ≤ #S := by
    rw [← Cardinal.succ_aleph0, Order.succ_le_iff]
    rwa [← Cardinal.le_aleph0_iff_set_countable, not_le] at hS
  obtain ⟨M, hMS, hM, R, hR, hd⟩ :=
    Morita.exists_deltaSystem Cardinal.isRegular_aleph_one Cardinal.aleph0_lt_aleph_one hS' F
  have hMc : ¬ Countable M := by
    intro h
    exact absurd (hM.trans (Cardinal.mk_le_aleph0_iff.2 h))
      (not_le.2 Cardinal.aleph0_lt_aleph_one)
  have hinj : ¬ Injective fun a : M ↦ ((fun r : R ↦ g a r), c a) := fun h ↦ hMc h.countable
  simp only [Injective, not_forall] at hinj
  obtain ⟨a, b, he, hab⟩ := hinj
  rw [Prod.mk.injEq] at he
  refine ⟨a, hMS a.property, b, hMS b.property, fun h ↦ hab (Subtype.ext h), he.2,
    fun x hx hy ↦ ?_⟩
  by_cases hxR : x ∈ R
  · exact congrFun he.1 ⟨x, hxR⟩
  · exact absurd (Finset.mem_sdiff.2 ⟨hy, hxR⟩) (Finset.disjoint_left.1
      (hd a.property b.property fun h ↦ hab (Subtype.ext h)) (Finset.mem_sdiff.2 ⟨hx, hxR⟩))

/-- If among uncountably many translated basic sets two always meet, the topology has countable
cellularity. -/
theorem System.topCellularity_le {A ι : Type} [AddCommGroup A] (S : System A ι)
    (h : ∀ (M : Set (Set A)) (a : Set A → A) (i : Set A → ι), ¬ M.Countable →
      ∃ V ∈ M, ∃ W ∈ M, V ≠ W ∧ ∃ x, x - a V ∈ S.U (i V) ∧ x - a W ∈ S.U (i W)) :
    @topCellularity A S.top ≤ ℵ₀ := by
  classical
  let := S.top
  refine csSup_le' ?_
  rintro κ ⟨M, hM, hd, rfl⟩
  rw [Cardinal.le_aleph0_iff_set_countable]
  by_contra hc
  have hp (V : Set A) : ∃ p : A × ι, V ∈ M → {x | x - p.1 ∈ S.U p.2} ⊆ V := by
    by_cases hV : V ∈ M
    · obtain ⟨ho, a, ha⟩ := hM V hV
      obtain ⟨i, hi⟩ := ho a ha
      refine ⟨(a, i), fun _ x hx ↦ ?_⟩
      have := hi _ hx
      rwa [show a + (x - a) = x by abel] at this
    · exact ⟨(0, S.ne.some), fun h ↦ absurd h hV⟩
  choose p hp using hp
  obtain ⟨V, hV, W, hW, hne, x, h1, h2⟩ := h M (fun V ↦ (p V).1) (fun V ↦ (p V).2) hc
  exact disjoint_left.1 (hd hV hW hne) (hp V hV h1) (hp W hW h2)

end TopologyByExample.OpenProblems.Resolved.ZeroNhds
