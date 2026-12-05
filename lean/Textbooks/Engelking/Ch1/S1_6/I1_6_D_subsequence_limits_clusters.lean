import Engelking.Glossary.Ch1
import Engelking.Ch1.S1_6.I1_6_1
import Engelking.Ch1.S1_6.I1_6_D_subsequence_is_finer
open Set Topology
namespace Engelking

universe u

/-- Engelking 1.6.D.subsequence-limits-clusters. If `x` is a limit of the sequence `s`, then `x`
is also a limit of every subsequence `s ∘ k` (with `k` strictly increasing). -/
theorem isSeqLimit_comp_of_strictMono {X : Type u} [TopologicalSpace X] {s : ℕ → X} {x : X}
    {k : ℕ → ℕ} (hk : StrictMono k) (h : IsSeqLimit s x) : IsSeqLimit (s ∘ k) x := by
  -- The subsequence net is finer than the sequence net, and limits pass to finer nets (1.6.1).
  exact Net.isLimit_of_isFiner_of_isLimit (isFiner_ofSeq_comp_of_strictMono s k hk) h

/-- Engelking 1.6.D.subsequence-limits-clusters. Every cluster point of a subsequence `s ∘ k`
(with `k` strictly increasing) is a cluster point of the sequence `s`. -/
theorem isSeqCluster_of_comp_strictMono {X : Type u} [TopologicalSpace X] {s : ℕ → X} {x : X}
    {k : ℕ → ℕ} (hk : StrictMono k) (h : IsSeqCluster (s ∘ k) x) : IsSeqCluster s x := by
  -- Cluster points of a finer net are cluster points of the coarser net (1.6.1).
  exact Net.isCluster_of_isFiner_of_isCluster (isFiner_ofSeq_comp_of_strictMono s k hk) h

end Engelking
