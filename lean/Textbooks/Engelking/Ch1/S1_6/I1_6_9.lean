import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 1.6.9. A point lies in the closure of a set `A` exactly when some filter-base
of subsets of `X` contained in `A` converges to that point. -/
theorem mem_closure_iff_exists_isEFilterBase_subset_isBaseLimit {A : Set X} {x : X} :
    x ∈ closure A ↔
      ∃ G : Set (Set X), IsEFilterBase G ∧ (∀ B ∈ G, B ⊆ A) ∧ IsBaseLimit G x := by
  constructor
  · -- Forward: the traces `U ∩ A` of the neighbourhoods `U` of `x` form the filter-base.
    intro hx
    refine ⟨{B | ∃ U, IsNbhd x U ∧ B = U ∩ A}, ?_, ?_, ?_⟩
    · refine ⟨fun B _ => mem_univ _, ⟨A, univ, ⟨isOpen_univ, mem_univ x⟩, (univ_inter A).symm⟩, ?_, ?_⟩
      · rintro ⟨U, ⟨hUo, hxU⟩, hE⟩
        obtain ⟨y, hy⟩ := mem_closure_iff.1 hx U hUo hxU
        rw [← hE] at hy
        exact hy
      · rintro B₁ ⟨U₁, ⟨hU₁o, hxU₁⟩, rfl⟩ B₂ ⟨U₂, ⟨hU₂o, hxU₂⟩, rfl⟩
        refine ⟨(U₁ ∩ U₂) ∩ A, ⟨U₁ ∩ U₂, ⟨hU₁o.inter hU₂o, hxU₁, hxU₂⟩, rfl⟩, ?_⟩
        rintro y ⟨⟨h1, h2⟩, h3⟩
        exact ⟨⟨h1, h3⟩, ⟨h2, h3⟩⟩
    · rintro B ⟨U, -, rfl⟩
      exact inter_subset_right
    · refine isBaseLimit_iff.2 fun U hU => ⟨U ∩ A, ⟨U, hU, rfl⟩, inter_subset_left⟩
  · -- Backward: a base of subsets of `A` converging to `x` meets every neighbourhood of `x`.
    rintro ⟨G, hG, hsub, hlim⟩
    have hG' : IsFilterBaseIn univ G := hG
    rw [mem_closure_iff]
    intro U hUo hxU
    obtain ⟨B, hBG, hBU⟩ := isBaseLimit_iff.1 hlim U ⟨hUo, hxU⟩
    have hne : B.Nonempty := by
      rw [← Set.ne_empty_iff_nonempty]
      rintro rfl
      exact hG'.empty_notMem hBG
    obtain ⟨y, hyB⟩ := hne
    exact ⟨y, hBU hyB, hsub B hBG hyB⟩

end Engelking
