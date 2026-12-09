/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module


public import TopologyByExample.OpenProblems.Solutions.TbeOp4041.WedgeCover

/-!
# Tree-likeness of the finite wedge

Refine the pullbacks of a cover simultaneously on the three copies. Choose
the member at the base point so it refines the same set on all three copies.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section
noncomputable section
open Set Function Topology TopologyByExample.TreeLike
namespace TopologyByExample.OpenProblems.Solutions.TbeOp4041.Wedge

/-- Three copies of a continuum with tree covers, joined at a point, have tree covers. -/
theorem hasTreeCovers {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [ConnectedSpace X] [Nontrivial X] (p : X) (hX : HasTreeCovers X) :
    HasTreeCovers (Space p) := by
  classical
  intro k W hWo hW
  have covered := Set.iUnion_eq_univ_iff.mp hW
  obtain ⟨k₀, hk₀⟩ := covered (none : Nodes p)
  let J := Fin 3 → Fin k
  let F (s : J) : Set X := (⋂ i, branch p i ⁻¹' W (s i)) ∩
    (if (∀ i, s i = k₀) then univ else {p}ᶜ)
  have hFo (s : J) : IsOpen (F s) := by
    apply IsOpen.inter (isOpen_iInter_of_finite fun i => (hWo (s i)).preimage (continuous_put p i))
    split <;> simp
  have hF (x : X) : ∃ s, x ∈ F s := by
    by_cases hx : x = p
    · subst x
      refine ⟨fun _ => k₀, Set.mem_iInter.mpr (fun i => ?_), by simp⟩
      simpa only [Set.mem_preimage, branch, put_root] using hk₀
    · choose s hs using (fun i : Fin 3 => covered (branch p i x))
      exact ⟨s, Set.mem_iInter.mpr hs, by split <;> simp [hx]⟩
  let e := Fintype.equivFin J
  obtain ⟨V, _, G, U, hU, hsub⟩ := hX _ (fun i => F (e.symm i)) (fun i => hFo _)
    (Set.iUnion_eq_univ_iff.mpr fun x => by
      obtain ⟨s, hs⟩ := hF x
      exact ⟨e s, by simpa using hs⟩)
  choose f hf using hsub
  let s (a : V) := e.symm (f a)
  have hs (a : V) : U a ⊆ F (s a) := hf a
  obtain ⟨r, hr⟩ := Set.iUnion_eq_univ_iff.mp hU.iUnion_eq p
  have hc (i : Fin 3) : s r i = k₀ := by
    have hh := (hs r hr).2
    split at hh
    · exact ‹∀ i, s r i = k₀› i
    · exact (hh rfl).elim
  let U' := clean p r U
  have hp (a : V) : p ∈ U' a ↔ a = r := by
    change (_ ∧ (a = r ∨ p ≠ p)) ↔ a = r
    exact ⟨fun ha => ha.2.resolve_right (not_not_intro rfl), fun ha => ⟨ha ▸ hr, Or.inl ha⟩⟩
  let _ := Fintype.ofFinite (Nodes r)
  refine ⟨Nodes r, inferInstance, graph G r, member p r U',
    member_treeCover (clean_treeCover hU hr) hp, ?_⟩
  intro v
  obtain ⟨i, a, rfl⟩ := exists_put v
  by_cases ha : a = r
  · subst a
    refine ⟨k₀, ?_⟩
    rintro z ⟨j, b, x, hb, hx, rfl⟩
    have hbr := (put_eq.mp hb).1
    subst b
    have hy := Set.mem_iInter.mp (hs r hx.1).1 j
    exact hc j ▸ hy
  · refine ⟨s a i, ?_⟩
    rintro z ⟨j, b, x, hb, hx, rfl⟩
    obtain ⟨rfl, hij | hbr⟩ := put_eq.mp hb
    · subst i
      exact Set.mem_iInter.mp (hs b hx.1).1 j
    · exact (ha hbr).elim

end TopologyByExample.OpenProblems.Solutions.TbeOp4041.Wedge
