import Engelking.Glossary.Ch5
open Set Topology
namespace Engelking

universe u

/-- Engelking 5.4.D.development-characterization. For a sequence of open covers `W 0, W 1, …` of `X`, being a
development is equivalent to the following pointwise condition: for every point `x`, every sequence `V i` of sets
with `x ∈ V i ∈ W i` for all `i` has the range `{V i}` as a base at `x`. -/
theorem isDevelopment_iff_range_isBaseAt {X : Type u} [TopologicalSpace X] (W : ℕ → Set (Set X))
    (hW : ∀ i, IsOpenCoverSet (W i)) :
    IsDevelopment W ↔
      ∀ (x : X) (V : ℕ → Set X), (∀ i, x ∈ V i ∧ V i ∈ W i) → IsBaseAt x (Set.range V) := by
  constructor
  · -- Forward: a development makes every such sequence a base at `x`.
    intro hD x V hV
    unfold IsDevelopment at hD
    obtain ⟨_, hD⟩ := hD
    unfold IsBaseAt
    refine ⟨?_, ?_⟩
    · -- each `V i` is an open set containing `x`
      rintro _ ⟨i, rfl⟩
      show IsOpen (V i) ∧ x ∈ V i
      exact ⟨(hW i).2 _ (hV i).2, (hV i).1⟩
    · -- any neighbourhood `U` of `x` contains some `V i`, since `V i ⊆ St(x, W i) ⊆ U`
      intro U hU
      obtain ⟨i, hi⟩ := hD x U hU
      refine ⟨V i, ⟨i, rfl⟩, (hV i).1, fun y hy => hi ?_⟩
      exact mem_starOfPointSet_iff.2 ⟨V i, (hV i).2, (hV i).1, hy⟩
  · -- Backward: suppose some neighbourhood `U` of `x` contains no star `St(x, W i)`.
    intro h
    unfold IsDevelopment
    refine ⟨hW, fun x U hU => ?_⟩
    by_contra hcon
    have hcon' : ∀ i, ¬ starOfPointSet (W i) x ⊆ U := fun i hi => hcon ⟨i, hi⟩
    -- pick, for each `i`, a member `A i ∈ W i` through `x` that meets `X \ U`
    have hex : ∀ i, ∃ A : Set X, A ∈ W i ∧ x ∈ A ∧ ∃ y, y ∈ A ∧ y ∉ U := by
      intro i
      obtain ⟨y, hy, hyU⟩ := Set.not_subset.1 (hcon' i)
      obtain ⟨A, hA, hxA, hyA⟩ := mem_starOfPointSet_iff.1 hy
      exact ⟨A, hA, hxA, y, hyA, hyU⟩
    choose A hAW hxA y hyA hyU using hex
    -- then `(A i)` is a base at `x`, so some `A j` lies in `U`, contradicting `y j ∉ U`
    have hB := h x A (fun i => ⟨hxA i, hAW i⟩)
    obtain ⟨_, ⟨j, rfl⟩, _, hjU⟩ := hB.2 U hU
    exact hyU j (hjU (hyA j))

end Engelking
