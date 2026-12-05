import Engelking.Glossary.Ch5
open Set Topology
namespace Engelking

universe u

/-- Engelking 5.3.5. In a weakly paracompact space, every open cover can be shrunk, index by index,
to a point-finite open cover: for an open cover `U` indexed by `S`, there is a point-finite open cover
`V` indexed by the same `S` with each `V s` contained in `U s`. -/
theorem exists_pointFinite_openCover_subset_of_isWeaklyParacompact {X : Type u} [TopologicalSpace X]
    (hX : IsWeaklyParacompact X) {S : Type*} (U : S → Set X) (hU : IsOpenCover U) :
    ∃ V : S → Set X, IsOpenCover V ∧ PointFinite V ∧ ∀ s, V s ⊆ U s := by
  -- The glossary's weak paracompactness indexes covers by `Type u`, so first re-index `U` by the
  -- points of `X`: pick for each `x` an index `τ x` with `x ∈ U (τ x)`. Take a point-finite open
  -- refinement `B`, assign to each `B t` an index `σ t` with `B t ⊆ U (σ t)`, and let `V s` be the
  -- union of the members assigned to `s`.
  obtain ⟨-, hW⟩ := hX
  have hcov : ∀ x : X, ∃ s, x ∈ U s := fun x => by
    have hc := hU.1
    unfold IsCover at hc
    have hx : x ∈ ⋃ s, U s := by rw [hc]; exact Set.mem_univ x
    exact Set.mem_iUnion.1 hx
  choose τ hτ using hcov
  have hWc : IsOpenCover (fun x : X => U (τ x)) :=
    ⟨Set.eq_univ_of_forall fun x => Set.mem_iUnion.2 ⟨x, hτ x⟩, fun x => hU.2 (τ x)⟩
  obtain ⟨T, B, hBc, hR, hpf⟩ := hW X (fun x : X => U (τ x)) hWc
  have hR' : ∀ t, ∃ s, B t ⊆ U s := fun t => by
    obtain ⟨x, hx⟩ := hR t
    exact ⟨τ x, hx⟩
  choose σ hσ using hR'
  refine ⟨fun s => ⋃ t ∈ {t | σ t = s}, B t, ⟨?_, ?_⟩, ?_, ?_⟩
  · -- covering
    refine Set.eq_univ_of_forall fun x => ?_
    have h1 : x ∈ ⋃ t, B t := by
      have hc := hBc.1
      unfold IsCover at hc
      rw [hc]
      exact Set.mem_univ x
    obtain ⟨t, ht⟩ := Set.mem_iUnion.1 h1
    exact Set.mem_iUnion.2 ⟨σ t, Set.mem_iUnion₂.2 ⟨t, rfl, ht⟩⟩
  · -- openness
    intro s
    exact isOpen_biUnion fun t _ => hBc.2 t
  · -- point-finiteness
    intro x
    refine ((hpf x).image σ).subset fun s hs => ?_
    obtain ⟨t, ht1, ht2⟩ := Set.mem_iUnion₂.1 hs
    exact ⟨t, ht2, ht1⟩
  · -- shrinking
    intro s x hx
    obtain ⟨t, ht1, ht2⟩ := Set.mem_iUnion₂.1 hx
    have hs : σ t = s := ht1
    exact hs ▸ hσ t ht2

end Engelking
