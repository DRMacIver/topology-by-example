import Engelking.Glossary.Ch1
import Engelking.Ch1.S1_6.I1_6_3
open Set Topology
namespace Engelking

universe u v

/-- Engelking 1.6.4. A set is closed exactly when, for every net whose values all lie in the
set, every limit of that net also lies in the set. -/
theorem isClosed_iff_forall_net_limit_mem {X : Type u} [TopologicalSpace X] {A : Set X} :
    IsClosed A ↔
      ∀ S : Net.{u, max u v} X, (∀ σ : S.Idx, S.pt σ ∈ A) → ∀ x : X, S.IsLimit x → x ∈ A := by
  constructor
  · -- A closed set contains the limits of its nets: a limit outside `A` would be trapped in the
    -- open set `Aᶜ`, which the net eventually enters, contradicting that every value lies in `A`.
    intro hA S hS x hx
    by_contra hxA
    obtain ⟨σ₀, hσ₀⟩ := hx Aᶜ ⟨hA.isOpen_compl, hxA⟩
    exact (hσ₀ σ₀ le_rfl) (hS σ₀)
  · -- Converse: it suffices to show `closure A ⊆ A`. For `x` in the closure, index a net by the
    -- neighbourhoods of `x` (smaller neighbourhoods come later) and pick a point of `A` in each.
    -- That net converges to `x`, so `x ∈ A` by hypothesis.
    intro h
    apply isClosed_of_closure_subset
    intro x hx
    have hpt : ∀ σ : NbhdIdx.{u, v} X x, ∃ y, y ∈ σ.nb.1 ∧ y ∈ A := by
      intro σ
      obtain ⟨hopen, hxo⟩ := σ.nb.2
      obtain ⟨y, hyo, hyA⟩ := mem_closure_iff.1 hx σ.nb.1 hopen hxo
      exact ⟨y, hyo, hyA⟩
    choose f hfU hfA using hpt
    refine h (Net.mk (NbhdIdx.{u, v} X x) f) hfA x ?_
    intro U hU
    refine ⟨NbhdIdx.up ⟨U, hU⟩, fun σ hσ => ?_⟩
    exact nbhd_le_iff.1 hσ (hfU σ)

end Engelking
