import Engelking.Glossary.Ch3
import Engelking.Ch2.S2_6.I2_6_D_uniform_base
open Set Topology
namespace Engelking

universe u

/-- If `g` maps the compact set `K` into the open set `V`, then a small uniform ball around `g`
consists of maps that still map `K` into `V`. The radius comes from compactness: the image
`g '' K` has a thickening inside `V`. -/
private lemma isOpen_mapsTo_uniform {X : Type u} [TopologicalSpace X] {K : Set X}
    (hK : IsCompact K) {V : Set ℝ} (hV : IsOpen V) :
    IsOpen[uniformTopology X] {g : C(X, ℝ) | ∀ x ∈ K, g x ∈ V} := by
  rw [@isOpen_iff_forall_mem_open _ (uniformTopology X)]
  intro g hg
  have hgV : g '' K ⊆ V := by
    rintro _ ⟨x, hx, rfl⟩
    exact hg x hx
  obtain ⟨δ, hδ, hthick⟩ := (hK.image g.continuous).exists_thickening_subset_open hV hgV
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hδ
  set i : ℕ+ := n.succPNat with hi_def
  have hi : 1 / ((i : ℕ) : ℝ) < δ := by simpa [hi_def] using hn
  have hball := (uniformBall_isBaseAt g).1 _ ⟨i, rfl⟩
  refine ⟨uniformBall g i, ?_, hball.1, hball.2⟩
  intro f hf x hx
  obtain ⟨a, ha, hfa⟩ := hf
  apply hthick
  rw [Metric.mem_thickening_iff]
  refine ⟨g x, mem_image_of_mem g hx, ?_⟩
  rw [Real.dist_eq, abs_sub_comm]
  exact lt_trans (hfa x) (lt_trans ha hi)

/-- Engelking 3.4.D.coarser-than-uniform. On the space `ℝ^X` of continuous real-valued maps, the
compact-open topology is coarser than the topology of uniform convergence: every set open in the
compact-open topology is open in the uniform topology. Stated with `Engelking.Finer`, where
`Finer O₁ O₂` means that `O₁` has at least the open sets of `O₂`. -/
theorem finer_uniformTopology_compactOpen (X : Type u) [TopologicalSpace X] :
    Finer (uniformTopology X) (ContinuousMap.compactOpen (X := X) (Y := ℝ)) := by
  intro U hU
  have hc : @Continuous C(X, ℝ) C(X, ℝ) (uniformTopology X) ContinuousMap.compactOpen id := by
    rw [ContinuousMap.compactOpen_eq, continuous_generateFrom_iff]
    rintro _ ⟨K, hK, V, hV, rfl⟩
    exact isOpen_mapsTo_uniform hK hV
  exact continuous_def.1 hc U hU

end Engelking
