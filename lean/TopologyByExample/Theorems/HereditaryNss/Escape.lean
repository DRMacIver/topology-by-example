/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HereditaryNss.Crossing
public import TopologyByExample.Theorems.HereditaryNss.Box
public import TopologyByExample.Theorems.HereditaryNss.Component
public import TopologyByExample.Theorems.HereditaryNss.Power

/-!
# A connected abelian subgroup escaping a compact kernel

Stop positive powers at first exit from a compact neighbourhood testing
the quotient. Near-identity generators outside the kernel have to exit.
If the limit lay inside the kernel, every last power would have room for
one further step.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.HereditaryNss

open Set Topology Filter Function

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

omit [TopologicalSpace G] [IsTopologicalGroup G] in
/-- Closure under one more step means there is no first exit. -/
theorem all_powers {V : Set G} {g : G} (h₁ : 1 ∈ V)
    (h : ∀ y ∈ segment V g, y * g ∈ V) : ∀ n : ℕ, g ^ n ∈ V := by
  intro n
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    cases n with
    | zero => simpa
    | succ n =>
      rw [pow_succ]
      exact h _ ⟨n, fun m hm ↦ ih m (Nat.lt_succ_of_le hm), rfl⟩

/-- Every proper compact normal subgroup with NSS quotient misses some
element of a closed connected abelian subgroup. -/
theorem escape [T2Space G] [ConnectedSpace G] [LocallyCompactSpace G]
    (K : Subgroup G) [K.Normal] (hk : IsCompact (K : Set G))
    (hs : Small (G ⧸ K)) (hn : K ≠ ⊤) :
    ∃ A : Subgroup G, IsClosed (A : Set G) ∧ ConnectedSpace A ∧ IsMulCommutative A ∧
      ∃ x ∈ A, x ∉ K := by
  obtain ⟨V, hv, hK, hp⟩ := compact_test K hk hs
  have h₁ := interior_subset (hK K.one_mem)
  obtain ⟨b, -, hb⟩ := exists_mem_notMem_of_lt (lt_top_iff_ne_top.mpr hn)
  have : (𝓝[(K : Set G)ᶜ] 1).NeBot :=
    mem_closure_iff_nhdsWithin_neBot.mp (dense_outside K hb 1)
  obtain ⟨F, hf⟩ := Ultrafilter.exists_le (𝓝[(K : Set G)ᶜ] 1)
  have hfl : F.toFilter ≤ 𝓝 1 := hf.trans nhdsWithin_le_nhds
  have hfo : ∀ᶠ g in F, g ∉ K := hf self_mem_nhdsWithin
  have hx : ¬ setLimit F (segment V) ⊆ K := by
    intro h
    obtain ⟨U, hu, hU, hm⟩ := step_room hk isOpen_interior hK
    have hi := eventually_inside hv (F := F) (D := segment V)
      (Eventually.of_forall segment_sub) hu (h.trans hU)
    obtain ⟨g, ⟨hg, hh⟩, he⟩ := ((hi.and (hm.filter_mono hfl)).and hfo).exists
    exact he (hp g (all_powers h₁ fun _ hy ↦ interior_subset (hh _ (hg hy))))
  obtain ⟨A, ha, hc, hm, hA⟩ := closed_abelian_hull (one_limit h₁)
    (connected_limit hv h₁ hfl) commute_limit
  obtain ⟨x, hx, he⟩ := Set.not_subset.mp hx
  exact ⟨A, ha, hc, hm, x, hA hx, he⟩

end TopologyByExample.HereditaryNss
