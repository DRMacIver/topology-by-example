import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

universe u

/-- Engelking 1.5.15. A `T₁`-space in which, for every closed `F` and open `W ⊇ F`, there is a
sequence of open sets with union containing `F` and each closure inside `W`, is normal. -/
theorem isNormalSpace_of_forall_exists_seq_closure_subset {X : Type u} [TopologicalSpace X]
    (hX : T1Space X)
    (h : ∀ (F W : Set X), IsClosed F → IsOpen W → F ⊆ W →
      ∃ W' : ℕ → Set X, (∀ n, IsOpen (W' n)) ∧ F ⊆ ⋃ n, W' n ∧ ∀ n, closure (W' n) ⊆ W) :
    IsNormalSpace X := by
  -- Reduce to the separation form of normality (the `T₁` part is `hX`).
  refine isNormalSpace_iff.2 ⟨hX, ⟨fun A B hA hB hd => ?_⟩⟩
  -- Sequences for `A` inside `Bᶜ`, and for `B` inside `Aᶜ`.
  have hAB : A ⊆ Bᶜ := fun a ha hb => Set.disjoint_left.1 hd ha hb
  have hBA : B ⊆ Aᶜ := fun b hb ha => Set.disjoint_left.1 hd ha hb
  obtain ⟨W, hWo, hAW, hWc⟩ := h A Bᶜ hA hB.isOpen_compl hAB
  obtain ⟨V, hVo, hBV, hVc⟩ := h B Aᶜ hB hA.isOpen_compl hBA
  -- The sets `G i` and `H i` of the book, with `j ≤ i` ranging over `Set.Iic i`.
  refine ⟨⋃ n, (W n \ ⋃ j ∈ Set.Iic n, closure (V j)),
    ⋃ n, (V n \ ⋃ j ∈ Set.Iic n, closure (W j)), ?_, ?_, ?_, ?_, ?_⟩
  · -- `G i` is open: an open set minus a finite union of closed sets.
    exact isOpen_iUnion fun n =>
      (hWo n).sdiff ((Set.finite_Iic n).isClosed_biUnion fun j _ => isClosed_closure)
  · -- `H i` is open, by the same argument.
    exact isOpen_iUnion fun n =>
      (hVo n).sdiff ((Set.finite_Iic n).isClosed_biUnion fun j _ => isClosed_closure)
  · -- `A ⊆ ⋃ G i`: points of `A` avoid every `closure (V j)`, since those lie in `Aᶜ`.
    intro a ha
    obtain ⟨i, hi⟩ := Set.mem_iUnion.1 (hAW ha)
    refine Set.mem_iUnion.2 ⟨i, hi, fun hmem => ?_⟩
    obtain ⟨j, _, hj⟩ := Set.mem_iUnion₂.1 hmem
    exact hVc j hj ha
  · -- `B ⊆ ⋃ H i`, symmetrically.
    intro b hb
    obtain ⟨i, hi⟩ := Set.mem_iUnion.1 (hBV hb)
    refine Set.mem_iUnion.2 ⟨i, hi, fun hmem => ?_⟩
    obtain ⟨j, _, hj⟩ := Set.mem_iUnion₂.1 hmem
    exact hWc j hj hb
  · -- `⋃ G i` and `⋃ H j` are disjoint: compare the indices.
    refine Set.disjoint_left.2 fun x hxG hxH => ?_
    obtain ⟨i, hi⟩ := Set.mem_iUnion.1 hxG
    obtain ⟨j, hj⟩ := Set.mem_iUnion.1 hxH
    rcases le_total j i with hle | hle
    · -- `j ≤ i`: `x ∈ V j ⊆ closure (V j)`, which `G i` avoids.
      exact hi.2 (Set.mem_iUnion₂.2 ⟨j, Set.mem_Iic.2 hle, subset_closure hj.1⟩)
    · -- `i ≤ j`: `x ∈ W i ⊆ closure (W i)`, which `H j` avoids.
      exact hj.2 (Set.mem_iUnion₂.2 ⟨i, Set.mem_Iic.2 hle, subset_closure hi.1⟩)

end Engelking
