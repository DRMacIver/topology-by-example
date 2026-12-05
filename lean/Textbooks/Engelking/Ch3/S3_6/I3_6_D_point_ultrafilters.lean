import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

universe u

-- LOCAL DEF: the family `𝓕(x) = {A ∈ 𝒟(X) : x ∈ A}` of Engelking 3.6.D.point-ultrafilters. It is a construction
-- from this item only, so it is not in the glossary.
/-- Engelking 3.6.D.point-ultrafilters (local construction): for a point `x` of `X`, the family of closed sets
containing `x`. -/
def pointUltraFamily (X : Type u) [TopologicalSpace X] (x : X) : Set (Set X) :=
  {A | A ∈ closedFamily X ∧ x ∈ A}

/-- Engelking 3.6.D.point-ultrafilters: for a `T₁`-space `X` and a point `x`, the family of closed sets containing `x`
is an ultrafilter in `𝒟(X)`. -/
theorem pointUltraFamily_mem_ultrafilterFamily (X : Type u) [TopologicalSpace X] [T1Space X] (x : X) :
    pointUltraFamily X x ∈ ultrafilterFamily X := by
  show IsUltrafilterIn (closedFamily X) (pointUltraFamily X x)
  -- The closed sets through `x` form a filter in `𝒟(X)`.
  have hfilt : IsFilterIn (closedFamily X) (pointUltraFamily X x) :=
    { subset := fun _ hA => hA.1
      nonempty := ⟨univ, isClosed_univ, mem_univ x⟩
      empty_notMem := by
        rintro ⟨-, hx⟩
        exact hx
      inter_mem := by
        rintro A₁ ⟨h₁, hx₁⟩ A₂ ⟨h₂, hx₂⟩
        exact ⟨h₁.inter h₂, hx₁, hx₂⟩
      superset_mem := by
        rintro A ⟨-, hxA⟩ A₁ hA₁ hsub
        exact ⟨hA₁, hsub hxA⟩ }
  refine ⟨hfilt, fun G hG hsub => ?_⟩
  refine Set.Subset.antisymm ?_ hsub
  intro B hB
  refine ⟨hG.subset hB, ?_⟩
  by_contra hxB
  -- `{x}` is closed (T₁), so it lies in `G`; meeting it with `B` would give `∅ ∈ G`.
  have h1 : ({x} : Set X) ∈ G :=
    hsub (show ({x} : Set X) ∈ pointUltraFamily X x from ⟨isClosed_singleton, Set.mem_singleton x⟩)
  have h2 : B ∩ {x} ∈ G := hG.inter_mem B hB {x} h1
  have h3 : B ∩ {x} = ∅ := by
    ext y
    constructor
    · rintro ⟨hyB, hy⟩
      rw [Set.mem_singleton_iff] at hy
      rw [hy] at hyB
      exact absurd hyB hxB
    · intro hy
      simp at hy
  rw [h3] at h2
  exact hG.empty_notMem h2

/-- Engelking 3.6.D.point-ultrafilters: for a `T₁`-space `X` and a point `x`, the intersection of the closed sets
containing `x` is the one-point set `{x}`. -/
theorem sInter_pointUltraFamily (X : Type u) [TopologicalSpace X] [T1Space X] (x : X) :
    ⋂₀ pointUltraFamily X x = {x} := by
  apply Set.Subset.antisymm
  · intro y hy
    -- `{x}` is a closed set through `x`, so every `y` in the intersection equals `x`.
    exact Set.mem_sInter.mp hy {x} (show ({x} : Set X) ∈ pointUltraFamily X x from
      ⟨isClosed_singleton, Set.mem_singleton x⟩)
  · intro y hy
    rw [Set.mem_singleton_iff] at hy
    rw [hy]
    exact Set.mem_sInter.mpr fun A hA => by
      obtain ⟨-, hx⟩ := hA
      exact hx

/-- Engelking 3.6.D.point-ultrafilters: for a `T₁`-space `X` and an ultrafilter `F` in `𝒟(X)`, the intersection of `F`
is either empty or a one-point set. -/
theorem sInter_ultrafilter_empty_or_singleton (X : Type u) [TopologicalSpace X] [T1Space X]
    (F : Set (Set X)) (hF : F ∈ ultrafilterFamily X) :
    ⋂₀ F = ∅ ∨ ∃ x : X, ⋂₀ F = {x} := by
  by_cases hempty : ⋂₀ F = ∅
  · exact Or.inl hempty
  · right
    obtain ⟨y, hy⟩ := Set.nonempty_iff_ne_empty.mpr hempty
    refine ⟨y, ?_⟩
    obtain ⟨hFf, hmax⟩ := (hF : IsUltrafilterIn (closedFamily X) F)
    -- Every member of `F` is closed and contains `y`, so `F` is contained in the point family of `y`.
    have hsub : F ⊆ pointUltraFamily X y := fun A hA =>
      ⟨hFf.subset hA, Set.mem_sInter.mp hy A hA⟩
    have hP : IsUltrafilterIn (closedFamily X) (pointUltraFamily X y) :=
      pointUltraFamily_mem_ultrafilterFamily X y
    -- Maximality of `F` forces `F = 𝓕(y)`.
    have heq : pointUltraFamily X y = F := hmax _ hP.1 hsub
    rw [← heq]
    exact sInter_pointUltraFamily X y

end Engelking
