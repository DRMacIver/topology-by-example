import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

universe u

/-- Engelking 1.6.D.subsequence-is-finer. For a strictly increasing index map `k`, the
subsequence `s ∘ k`, viewed as a net, is finer than the sequence `s` viewed as a net. -/
theorem isFiner_ofSeq_comp_of_strictMono {X : Type u} (s : ℕ → X) (k : ℕ → ℕ)
    (hk : StrictMono k) : (Net.ofSeq (s ∘ k)).IsFiner (Net.ofSeq s) := by
  -- The index map is `φ = k`. Since `k` is strictly increasing, `n ≤ k n` for all `n`,
  -- so `σ₀' = σ₀` works for (FN1). (FN2) holds by definition of `s ∘ k`.
  refine ⟨k, fun σ₀ => ⟨σ₀, fun σ' h => le_trans h (hk.id_le σ')⟩, fun σ' => rfl⟩

end Engelking
