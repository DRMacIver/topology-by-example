import Engelking.Glossary.Ch8
import Engelking.Ch4.S4_3.I4_3_2
open Set Topology
namespace Engelking

universe u

/-- Helper (Engelking 8.3.2): if `(X, 𝒰)` is totally bounded and `V ∈ 𝒰`, there is a finite `B ⊆ M` such that
every point of `M` is `V`-close to a point of `B`. A `W ∈ 𝒰` with `W ∘ W ⊆ V` is used, and each point of a
finite `W`-dense set of `X` that is `W`-close to `M` is replaced by a point of `M` that is `W`-close to it. -/
private theorem exists_finite_subset_of_totallyBounded {X : Type u} {U : Set (Set (X × X))} (hU : IsUniformity U)
    (hTB : IsTotallyBoundedUniform U) {M : Set X} {V : Set (X × X)} (hV : V ∈ U) :
    ∃ B : Set X, B.Finite ∧ B ⊆ M ∧ ∀ x ∈ M, ∃ b ∈ B, (x, b) ∈ V := by
  obtain ⟨W, hW, hWV⟩ := hU.comp V hV
  have hWd : IsDiagEntourage W := hU.diag W hW
  obtain ⟨A, hAf, hA⟩ := hTB W hW
  have hch : ∀ a : X, ∃ m : X, (∃ m' ∈ M, (m', a) ∈ W) → (m ∈ M ∧ (m, a) ∈ W) := by
    intro a
    by_cases h : ∃ m' ∈ M, (m', a) ∈ W
    · obtain ⟨m', hm', ha⟩ := h
      exact ⟨m', fun _ => ⟨hm', ha⟩⟩
    · exact ⟨a, fun h' => absurd h' h⟩
  choose g hg using hch
  refine ⟨g '' (A ∩ {a | ∃ m' ∈ M, (m', a) ∈ W}), (hAf.subset Set.inter_subset_left).image g, ?_, ?_⟩
  · rintro _ ⟨a, ha, rfl⟩
    exact (hg a ha.2).1
  · intro x hxM
    obtain ⟨a, haA, hxa⟩ := hA x
    have hmem : ∃ m' ∈ M, (m', a) ∈ W := ⟨x, hxM, hxa⟩
    refine ⟨g a, ⟨a, ⟨haA, hmem⟩, rfl⟩, ?_⟩
    have h1 : (a, g a) ∈ W := (isDiag_mem_swap_iff hWd a (g a)).1 (hg a hmem).2
    exact hWV (show (x, g a) ∈ SetRel.comp W W from ⟨a, hxa, h1⟩)

/-- Helper (Engelking 8.3.2): a point `x` of the closure of `M` in the topology induced by `𝒰` is `V`-close
to a point of `M`, for every `V ∈ 𝒰`. The ball `B(x, V)` is a neighbourhood of `x`. -/
private theorem exists_mem_of_mem_closure_uniform {X : Type u} {U : Set (Set (X × X))} (hU : IsUniformity U)
    {M : Set X} {x : X} (hx : x ∈ @closure X (topOfUniformity U hU) M) {V : Set (X × X)} (hV : V ∈ U) :
    ∃ m ∈ M, (x, m) ∈ V := by
  let : TopologicalSpace X := topOfUniformity U hU
  have hnhds : ballOf x V ∈ 𝓝 x := by
    have hinv : (SetRel.inv V : Set (X × X)) = V := (hU.diag V hV).2
    have hV' : SetRel.inv V ∈ @uniformity X hU.uniformSpace := by
      rw [hinv, hU.uniformity_eq]
      exact (hU.mem_filter_iff).2 ⟨V, hV, subset_rfl⟩
    exact @SetRel.ball_mem_nhds X hU.uniformSpace x (SetRel.inv V) hV'
  obtain ⟨m, hm, hmM⟩ := mem_closure_iff_nhds.1 hx (ballOf x V) hnhds
  exact ⟨m, hmM, mem_ballOf.1 hm⟩

/-- Engelking 8.3.2, first part. If a uniform space `(X, 𝒰)` is totally bounded, then every subspace
`(M, 𝒰_M)` is totally bounded. -/
theorem isTotallyBoundedUniform_subspaceUniformity {X : Type u} (U : Set (Set (X × X)))
    (hU : IsUniformity U) (hTB : IsTotallyBoundedUniform U) (M : Set X) :
    IsTotallyBoundedUniform (subspaceUniformity U M) := by
  intro V' hV'
  obtain ⟨V, hV, rfl⟩ := hV'
  obtain ⟨B, hBf, hBM, hB⟩ := exists_finite_subset_of_totallyBounded hU hTB hV
  refine ⟨Subtype.val ⁻¹' B, Set.Finite.preimage Subtype.val_injective.injOn hBf, ?_⟩
  intro y
  obtain ⟨b, hbB, hyb⟩ := hB y.1 y.2
  exact ⟨⟨b, hBM hbB⟩, hbB, hyb⟩

/-- Engelking 8.3.2, second part. If a uniform space `(X, 𝒰)` is totally bounded, then the subspace
`(M̄, 𝒰_M̄)` on the closure `M̄` of a set `M`, taken in the topology induced by `𝒰`, is totally bounded. -/
theorem isTotallyBoundedUniform_subspaceUniformity_closure {X : Type u} (U : Set (Set (X × X)))
    (hU : IsUniformity U) (hTB : IsTotallyBoundedUniform U) (M : Set X) :
    IsTotallyBoundedUniform (subspaceUniformity U (@closure X (topOfUniformity U hU) M)) := by
  intro V' hV'
  obtain ⟨V, hV, rfl⟩ := hV'
  obtain ⟨W, hW, hWV⟩ := hU.comp V hV
  obtain ⟨B, hBf, hBM, hB⟩ := exists_finite_subset_of_totallyBounded hU hTB hW
  refine ⟨Subtype.val ⁻¹' B, Set.Finite.preimage Subtype.val_injective.injOn hBf, ?_⟩
  intro y
  obtain ⟨m, hmM, hym⟩ := exists_mem_of_mem_closure_uniform hU y.2 hW
  obtain ⟨b, hbB, hmb⟩ := hB m hmM
  refine ⟨⟨b, ?_⟩, hbB, ?_⟩
  · exact @subset_closure X (topOfUniformity U hU) M b (hBM hbB)
  · exact hWV (show (y.1, b) ∈ SetRel.comp W W from ⟨m, hym, hmb⟩)

end Engelking
