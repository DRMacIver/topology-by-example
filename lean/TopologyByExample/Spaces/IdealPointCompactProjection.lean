/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointHit
public import TopologyByExample.Spaces.IdealPointTransversal

/-!
# A second countable projection with few compact hits

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function Order

namespace TopologyByExample.IdealPoint

namespace Ranked.Tree

open RankedSupports Copies

namespace Panel

variable (P : Panel)

/-- The child set of each entry of the panel as an element of the ideal. -/
def bits (a : OmegaOne) (n : ℕ) : family.bits :=
  ⟨fun d ↦ code (P.x a n).val d.val, (P.x a n).val, (P.x a n).property,
    fun _ hd ↦ (code_true _ _).mp hd⟩

theorem active (a n d) : (P.bits a n).val d = true ↔ d.val ∈ supp (P.x a n).val :=
  code_true _ _

/-- A countable test for occurrences of finite descents. -/
def trace (n : ℕ) (x : family.bits) : Finset (ℕ × ℕ) → Bool :=
  fun T ↦ x.val (P.G.finite_node n T).choose

theorem continuous_trace (n : ℕ) : Continuous (P.trace n) :=
  continuous_pi fun _ ↦ (continuous_apply _).comp continuous_subtypeVal

/-- The projection of no point in the ideal has an infinite branch. -/
theorem miss (x : family.bits) (n : ℕ) (f : ℕ → ℕ) :
    ∃ i, P.trace n x (digits f i) ≠ true := by
  obtain ⟨a, ha, hs⟩ := x.property
  obtain ⟨i, hi⟩ := P.G.missing n f ⟨a, ha⟩
  exact ⟨i, fun h ↦ hi (hs _ h)⟩

/-- Every compact subset of the projection sees only countably many
ordinals, including multiplicities of the projected points. -/
theorem compact_hits (n : ℕ) {K : Set (Finset (ℕ × ℕ) → Bool)}
    (hk : IsCompact K) (hs : K ⊆ range (P.trace n)) :
    {a | P.trace n (P.bits a n) ∈ K}.Countable := by
  by_contra hn
  obtain ⟨f, _, a, _, ha⟩ := branch_injective hn (fun _ _ ↦ 0)
  let y (k : ℕ) := P.trace n (P.bits (a k) n)
  obtain ⟨z, hz, u, hu, ht⟩ := hk.tendsto_subseq (x := y) (fun k ↦ (ha k).1)
  obtain ⟨x, rfl⟩ := hs hz
  obtain ⟨i, hi⟩ := P.miss x n f
  apply hi
  have he : ∀ᶠ k in atTop, y (u k) (digits f i) = true := by
    filter_upwards [eventually_ge_atTop i] with k hk'
    apply (P.active _ _ (P.G.node n f i)).mpr
    rw [P.children]
    exact Or.inr ⟨f, i, fun j hj ↦ (ha (u k)).2.1 j
      (hj.trans_le (hk'.trans (hu.id_le k))), rfl⟩
  exact tendsto_nhds_unique (tendsto_pi_nhds.mp ht _)
    (tendsto_const_nhds.congr' (he.mono fun _ h ↦ h.symm))

end Panel

end Ranked.Tree

end TopologyByExample.IdealPoint
