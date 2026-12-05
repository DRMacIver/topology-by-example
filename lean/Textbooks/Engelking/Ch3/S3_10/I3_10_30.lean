import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_10.I3_10_3

open Set Topology

namespace Engelking

universe u

/-- Engelking 3.10.30. Every sequentially compact space is countably compact. -/
theorem isCountablyCompactSpace_of_isSequentiallyCompactSpace {X : Type u} [TopologicalSpace X]
    (h : IsSequentiallyCompactSpace X) : IsCountablyCompactSpace X := by
  -- By 3.10.3, condition (i) is equivalent to (v): every countably infinite set has an accumulation point.
  have : T2Space X := h.1
  refine (tfae_isCountablyCompactSpace (X := X)).out 1 5 |>.2 ?_
  intro A _ hA
  -- Take a sequence of pairwise distinct points of `A`.
  let e : ℕ ↪ A := Set.Infinite.natEmbedding A hA
  let u : ℕ → X := fun n => (e n : X)
  have hu : ∀ n, u n ∈ A := fun n => (e n).2
  have hinj : Function.Injective u := fun m n hmn => e.injective (Subtype.ext hmn)
  -- A convergent subsequence converges to a point which is an accumulation point of `A`.
  obtain ⟨a, -, φ, hφ, hlim⟩ := h.2.isSeqCompact_univ (x := u) (fun n => mem_univ _)
  refine ⟨a, mem_derived_iff_forall_isNbhd.2 ?_⟩
  intro U hU
  by_contra hcon
  -- Otherwise every point of `U ∩ A` is `a`.
  have hall : ∀ y ∈ U ∩ A, y = a := fun y hy => by
    by_contra hne
    exact hcon ⟨y, hy, hne⟩
  obtain ⟨N, hN⟩ := Filter.eventually_atTop.1 (hlim hU.mem_nhds)
  have h1 : u (φ N) = a := hall _ ⟨hN N le_rfl, hu _⟩
  have h2 : u (φ (N + 1)) = a := hall _ ⟨hN (N + 1) (by omega), hu _⟩
  have := hinj (h1.trans h2.symm)
  exact absurd (hφ (Nat.lt_succ_self N)) (by rw [this]; exact lt_irrefl _)

end Engelking
