import Engelking.Glossary.Ch5
open Set Topology
namespace Engelking

universe u

/-- Engelking 5.1.10. A σ-locally finite open cover can be refined by a locally finite cover: the refinement
covers the space, and each of its members lies inside a member of the original cover. -/
theorem exists_locallyFinite_refinement_of_isOpenCover_isSigmaLocallyFiniteFamily
    {X : Type u} [TopologicalSpace X] {S : Type u} {V : S → Set X}
    (hV : IsOpenCover V) (hσ : IsSigmaLocallyFiniteFamily V) :
    ∃ (T : Type u) (B : T → Set X), IsCover B ∧ LocallyFiniteFamily B ∧ IsRefinement B V := by
  obtain ⟨C, hC, hcov⟩ := hσ
  -- Each index `s` gets a level `L s` with `s ∈ C (L s)`.
  choose L hL using hcov
  -- The refinement: `B s` is `V s` minus the members `V t` whose level is strictly smaller than `L s`.
  refine ⟨S, fun s => {y | y ∈ V s ∧ ∀ t, L t < L s → y ∉ V t}, ?_, ?_, ?_⟩
  · -- Covering: among the sets containing `x`, take one of least level.
    refine eq_univ_of_forall fun x => ?_
    have hex : ∃ s, x ∈ V s := by
      have hx : x ∈ ⋃ s, V s := by rw [hV.1]; exact mem_univ x
      exact mem_iUnion.1 hx
    have hne : {n | ∃ s, x ∈ V s ∧ L s = n}.Nonempty := by
      obtain ⟨s, hs⟩ := hex
      exact ⟨L s, s, hs, rfl⟩
    obtain ⟨t0, ht0, hk⟩ := Nat.sInf_mem hne
    refine mem_iUnion.2 ⟨t0, ht0, fun t hlt hxt => ?_⟩
    have hle : sInf {n | ∃ s, x ∈ V s ∧ L s = n} ≤ L t := Nat.sInf_le ⟨t, hxt, rfl⟩
    omega
  · -- Local finiteness.
    intro x
    have hex : ∃ t0, x ∈ V t0 := by
      have hx : x ∈ ⋃ s, V s := by rw [hV.1]; exact mem_univ x
      exact mem_iUnion.1 hx
    obtain ⟨t0, ht0⟩ := hex
    -- Neighbourhoods of `x` meeting finitely many members of each level family.
    have hU : ∀ i : ℕ, ∃ U : Set X, IsNbhd x U ∧ {s : C i | (U ∩ V s).Nonempty}.Finite :=
      fun i => hC i x
    choose U hUx hUfin using hU
    refine ⟨V t0 ∩ ⋂ i ∈ {i : ℕ | i ≤ L t0}, U i, ⟨?_, ?_⟩, ?_⟩
    · exact (hV.2 t0).inter ((Set.finite_le_nat (L t0)).isOpen_biInter fun i _ => (hUx i).1)
    · exact ⟨ht0, mem_iInter₂.2 fun i _ => (hUx i).2⟩
    · refine Set.Finite.subset
        ((Set.finite_le_nat (L t0)).biUnion fun i _ =>
          ((hUfin i).image (fun s : C i => (s : S)))) ?_
      rintro s ⟨y, ⟨hyt0, hyU⟩, hyV, hyt⟩
      -- If the level of `s` were above `L t0`, then `y` would lie outside `V t0`.
      have hks : L s ≤ L t0 := by
        by_contra h
        exact hyt t0 (not_le.1 h) hyt0
      refine mem_iUnion₂.2 ⟨L s, hks, ⟨⟨s, hL s⟩, ⟨y, mem_iInter₂.1 hyU (L s) hks, hyV⟩, rfl⟩⟩

  · -- Refinement.
    intro t
    exact ⟨t, fun _ hy => hy.1⟩

end Engelking
