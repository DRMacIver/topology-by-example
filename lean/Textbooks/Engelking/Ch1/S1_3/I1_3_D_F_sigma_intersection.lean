import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

universe u

/-- Engelking 1.3.D.F-sigma-intersection. The intersection of two `F_σ`-sets is again an
`F_σ`-set. -/
theorem isFsigma_inter {X : Type u} [TopologicalSpace X] {A B : Set X}
    (hA : IsFsigma A) (hB : IsFsigma B) : IsFsigma (A ∩ B) := by
  -- Write `A = ⋃ E i` and `B = ⋃ F j` with closed pieces. Then `A ∩ B` is the union over all
  -- pairs `(i, j)` of the closed sets `E i ∩ F j`; pairs are coded by `ℕ` via `Nat.unpair`.
  obtain ⟨E, hE, rfl⟩ := hA
  obtain ⟨F, hF, rfl⟩ := hB
  refine ⟨fun n => E n.unpair.1 ∩ F n.unpair.2, fun n => (hE _).inter (hF _), ?_⟩
  ext x
  simp only [mem_iUnion, mem_inter_iff]
  constructor
  · rintro ⟨⟨i, hi⟩, ⟨j, hj⟩⟩
    exact ⟨Nat.pair i j, by simpa using hi, by simpa using hj⟩
  · rintro ⟨n, h1, h2⟩
    exact ⟨⟨_, h1⟩, ⟨_, h2⟩⟩

end Engelking
