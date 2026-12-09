/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TreeLike.TreeCover

/-!
# Tree refinements give tree covers

This is the converse of `hasTreeRefinements_of_treeCovers`. A refinement indexed by `Fin m` with no
triple intersections, a connected nerve and exactly `m - 1` meeting pairs is a tree cover for the
graph on `Fin m` in which distinct indices are adjacent when their members meet: that graph is
connected and has `m - 1` edges on `m` vertices, so it is a tree
(`hasTreeCovers_of_hasTreeRefinements`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.TreeLike

variable {X : Type*}

/-- The nerve graph of a family of sets: distinct indices are adjacent when their sets meet. -/
def nerveGraph {ι : Type*} (U : ι → Set X) : SimpleGraph ι where
  Adj a b := a ≠ b ∧ (U a ∩ U b).Nonempty
  symm := ⟨fun a b h ↦ ⟨h.1.symm, by rw [inter_comm]; exact h.2⟩⟩
  loopless := ⟨fun a h ↦ h.1 rfl⟩

/-- A chain of consecutively meeting sets joins its endpoints in the nerve graph. -/
theorem reachable_of_chain {ι : Type*} (U : ι → Set X) {l : ℕ} (p : Fin (l + 1) → ι)
    (hp : ∀ r : Fin l, (U (p r.castSucc) ∩ U (p r.succ)).Nonempty) :
    ∀ i (hi : i < l + 1), (nerveGraph U).Reachable (p ⟨0, Nat.zero_lt_succ l⟩) (p ⟨i, hi⟩) := by
  intro i
  induction i with
  | zero => intro _; rfl
  | succ i ih =>
    intro hi
    refine (ih (by omega)).trans ?_
    have h := hp ⟨i, by omega⟩
    simp only [Fin.castSucc_mk, Fin.succ_mk] at h
    by_cases he : p ⟨i, by omega⟩ = p ⟨i + 1, hi⟩
    · rw [he]
    · exact SimpleGraph.Adj.reachable ⟨he, h⟩

/-- A space with tree refinements (indexed by `Fin m`) has tree covers. -/
theorem hasTreeCovers_of_hasTreeRefinements [TopologicalSpace X] (h : HasTreeRefinements X) :
    HasTreeCovers X := by
  classical
  intro k W hWo hWc
  obtain ⟨m, U, hm, hU, hcov, htri, hchain, hcard⟩ := h k W hWo hWc
  refine ⟨Fin m, inferInstance, nerveGraph U, U, ⟨?_, fun j ↦ (hU j).1, fun j ↦ (hU j).2.1,
    hcov, fun i j hij ↦ ⟨fun h ↦ h.2, fun h ↦ ⟨hij, h⟩⟩, htri⟩, fun j ↦ (hU j).2.2⟩
  rw [SimpleGraph.isTree_iff_connected_and_card]
  refine ⟨?_, ?_⟩
  · have : Nonempty (Fin m) := ⟨⟨0, hm⟩⟩
    refine SimpleGraph.Connected.mk fun a b ↦ ?_
    obtain ⟨l, p, hp0, hpl, hp⟩ := hchain a b
    rw [← hp0, ← hpl]
    exact reachable_of_chain U p hp l (Nat.lt_succ_self l)
  · have key : {e : Fin m × Fin m | e.1 < e.2 ∧ (U e.1 ∩ U e.2).Nonempty}.ncard =
        (nerveGraph U).edgeSet.ncard := by
      refine Set.ncard_congr (fun e _ ↦ s(e.1, e.2)) ?_ ?_ ?_
      · rintro ⟨a, b⟩ ⟨hab, hn⟩
        exact ⟨hab.ne, hn⟩
      · rintro ⟨a, b⟩ ⟨c, d⟩ ⟨hab, -⟩ ⟨hcd, -⟩ hs
        rcases Sym2.eq_iff.mp hs with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
        · rfl
        · exact absurd (hab.trans hcd) (lt_irrefl _)
      · intro s hs
        induction s using Sym2.ind with
        | _ a b =>
          have hadj : (nerveGraph U).Adj a b := hs
          rcases lt_or_gt_of_ne hadj.1 with hab | hba
          · exact ⟨(a, b), ⟨hab, hadj.2⟩, rfl⟩
          · exact ⟨(b, a), ⟨hba, hadj.symm.2⟩, Sym2.eq_swap⟩
    rw [Nat.card_coe_set_eq, ← key, hcard, Nat.card_eq_fintype_card, Fintype.card_fin]
    omega

end TopologyByExample.TreeLike
