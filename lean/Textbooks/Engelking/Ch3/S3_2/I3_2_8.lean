import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_1.I3_1_8

open Set Topology

namespace Engelking

/-- Engelking 3.2.8. A subspace of Euclidean `n`-space is compact exactly when it is closed and
bounded. Here "compact" is the subspace notion (Mathlib's `IsCompact`), and "bounded" is
`IsBoundedRn` from the glossary. -/
theorem isCompact_iff_isClosed_and_isBoundedRn {n : ℕ} (A : Set (Fin n → ℝ)) :
    IsCompact A ↔ IsClosed A ∧ IsBoundedRn A := by
  constructor
  · intro hA
    refine ⟨isClosed_of_isCompact_of_t2Space hA, ?_⟩
    -- The open "cubes" `K_i^n` with `K_i = (-i, i)` cover `ℝ^n`, increase with `i`, and
    -- compactness gives a single one containing `A`.
    let K : ℕ → Set (Fin n → ℝ) := fun i => Set.pi univ (fun _ : Fin n => Ioo (-(i : ℝ)) (i : ℝ))
    have hKo : ∀ i, IsOpen (K i) := fun i => isOpen_set_pi finite_univ (fun _ _ => isOpen_Ioo)
    have hKmono : Monotone K := fun i j hij =>
      Set.pi_mono fun _ _ => Ioo_subset_Ioo (neg_le_neg (Nat.cast_le.2 hij)) (Nat.cast_le.2 hij)
    have hcover : A ⊆ ⋃ i, K i := by
      intro x _
      obtain ⟨i, hi⟩ := exists_nat_gt ‖x‖
      refine Set.mem_iUnion.2 ⟨i, Set.mem_pi.2 fun k _ => ?_⟩
      have h1 : ‖x k‖ ≤ ‖x‖ := norm_le_pi_norm x k
      rw [Real.norm_eq_abs] at h1
      exact abs_lt.1 (h1.trans_lt hi)
    obtain ⟨i, hi⟩ := hA.elim_directed_cover K hKo hcover hKmono.directed_le
    refine ⟨-(i : ℝ), i, fun x hx => Set.mem_pi.2 fun k _ => ?_⟩
    exact Ioo_subset_Icc_self (Set.mem_pi.1 (hi hx) k (Set.mem_univ k))
  · rintro ⟨hC, a, b, hab⟩
    -- A closed subset of the compact cube `[a,b]^n` (Tychonoff) is compact.
    exact (isCompact_univ_pi fun _ => isCompact_Icc).of_isClosed_subset hC hab

end Engelking
