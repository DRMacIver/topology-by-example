import Engelking.Glossary.Ch6
open Set Topology
namespace Engelking

universe u

/-- Engelking 6.2.26. A Hausdorff space is extremally disconnected if and only if the closures of
any two disjoint open sets are disjoint. -/
theorem isExtremallyDisconnected_iff_closure_inter_closure_eq_empty {X : Type u} [TopologicalSpace X]
    (hX : T2Space X) :
    IsExtremallyDisconnected X ↔
      ∀ U V : Set X, IsOpen U → IsOpen V → U ∩ V = ∅ → closure U ∩ closure V = ∅ := by
  constructor
  · -- Forward: closures of open sets are open, so the disjoint open set `V` misses `closure U`,
    -- and then `closure U` (open) misses `closure V`.
    rintro ⟨_, hED⟩ U V hU hV hUV
    have hdisj : Disjoint U V := Set.disjoint_iff_inter_eq_empty.2 hUV
    have hcl : IsOpen (closure U) := hED.open_closure U hU
    have h1 : Disjoint (closure U) V := hdisj.closure_left hV
    have h2 : Disjoint (closure U) (closure V) := h1.closure_right hcl
    exact Set.disjoint_iff_inter_eq_empty.1 h2
  · intro h
    refine ⟨hX, ?_⟩
    -- Backward: for open `U`, apply the hypothesis to `U` and the open set `(closure U)ᶜ`.
    -- This gives `closure U ⊆ (closure V)ᶜ`, and conversely `(closure V)ᶜ ⊆ closure U`,
    -- so `closure U` equals the open set `(closure V)ᶜ`.
    refine { open_closure := ?_ }
    intro U hU
    set V : Set X := (closure U)ᶜ with hVdef
    have hV : IsOpen V := isClosed_closure.isOpen_compl
    have hUV : U ∩ V = ∅ := by
      ext x
      simp only [mem_inter_iff, hVdef, mem_compl_iff, mem_empty_iff_false, iff_false, not_and]
      intro hxU hxc
      exact hxc (subset_closure hxU)
    have hint := h U V hU hV hUV
    have heq : closure U = (closure V)ᶜ := by
      apply Set.Subset.antisymm
      · intro x hx hcl
        have hdisj : Disjoint (closure U) (closure V) := Set.disjoint_iff_inter_eq_empty.2 hint
        exact Set.disjoint_left.1 hdisj hx hcl
      · intro x hx
        by_contra hn
        have hxV : x ∈ V := hn
        exact hx (subset_closure hxV)
    rw [heq]
    exact isClosed_closure.isOpen_compl

end Engelking
