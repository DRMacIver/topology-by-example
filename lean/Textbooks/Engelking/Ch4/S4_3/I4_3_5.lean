import Engelking.Glossary.Ch4
import Engelking.Ch4.S4_2.I4_2_10
import Engelking.Ch4.S4_3.I4_3_2
import Engelking.Ch4.S4_3.I4_3_4
open Set Topology
namespace Engelking

universe u

/-- Helper: pulling back the metric `P` along an embedding `F` into a space carrying the metric
topology of `P` gives a metric on the domain of `F` that induces the domain's topology. -/
private theorem isMetricOn_comp_of_isEmbedding {X : Type u} [TopologicalSpace X] {Z : Type}
    [TopologicalSpace Z] {P : Z → Z → ℝ} (hP : IsMetricOn P) {F : X → Z} (hF : IsEmbedding F) :
    IsMetricOn (fun x y : X => P (F x) (F y)) := by
  have hPm : IsMetric P := hP.1
  refine ⟨⟨⟨fun x => hPm.1.1 (F x), fun x y => hPm.1.2.1 (F x) (F y),
    fun x y => hPm.1.2.2.1 (F x) (F y), fun x y z => hPm.1.2.2.2 (F x) (F y) (F z)⟩,
    fun x y h => hF.injective (hPm.2 _ _ h)⟩, ?_⟩
  ext U
  constructor
  · -- A pulled-back-open set is open: around each of its points, the preimage of a `P`-ball
    -- is open in `X`, because `F` is continuous and `P`-balls are open.
    intro hU
    refine isOpen_iff_forall_mem_open.2 fun x hx => ?_
    obtain ⟨r, hr, hball⟩ := isOpen_metricTopology_iff.1 hU x hx
    have hV : @IsOpen Z (metricTopology P) {z | P (F x) z < r} := by
      rw [isOpen_metricTopology_iff]
      intro z hz
      have hz' : P (F x) z < r := hz
      refine ⟨r - P (F x) z, sub_pos.2 hz', fun w hw => ?_⟩
      show P (F x) w < r
      have htri := hPm.1.2.2.2 (F x) z w
      linarith
    rw [hP.2] at hV
    refine ⟨{y | P (F x) (F y) < r}, fun y hy => hball y hy, hV.preimage hF.continuous, ?_⟩
    show P (F x) (F x) < r
    rw [hPm.1.1]
    exact hr
  · -- Conversely an open set is a preimage of an open set of `Z`, which contains `P`-balls.
    intro hU
    obtain ⟨V, hV, hUV⟩ := hF.isInducing.isOpen_iff.1 hU
    refine isOpen_metricTopology_iff.2 fun x hx => ?_
    have hxV : F x ∈ V := by
      rw [← hUV] at hx
      exact hx
    have hVm : @IsOpen Z (metricTopology P) V := by
      rw [hP.2]
      exact hV
    obtain ⟨r, hr, hball⟩ := isOpen_metricTopology_iff.1 hVm (F x) hxV
    refine ⟨r, hr, fun y hy => ?_⟩
    rw [← hUV]
    exact hball (F y) hy

/-- Helper: a metric pulled back along a map `F` from a totally bounded metric is totally bounded.
A finite `ε`-net inside the image is transported back to the domain. -/
private theorem isTotallyBoundedMetric_comp {X : Type u}
    {P : HilbertCube → HilbertCube → ℝ} (hPm : IsMetric P) (hPtb : IsTotallyBoundedMetric P)
    {F : X → HilbertCube} :
    IsTotallyBoundedMetric (fun x y : X => P (F x) (F y)) := by
  intro ε hε
  -- the image of `X` is totally bounded in the restricted metric (4.3.2)
  obtain ⟨A, hAf, hA⟩ :=
    isTotallyBoundedMetric_subset_of_isTotallyBoundedMetric P hPm hPtb (Set.range F) ε hε
  choose g hg using fun a : Set.range F => Set.mem_range.1 a.2
  refine ⟨g '' A, hAf.image g, fun x => ?_⟩
  obtain ⟨a, haA, hxa⟩ := hA ⟨F x, Set.mem_range_self x⟩
  refine ⟨g a, ⟨a, haA, rfl⟩, ?_⟩
  show P (F x) (F (g a)) < ε
  rw [hg a]
  exact hxa

/-- Engelking 4.3.5. For a metrizable space, being metrizable by a totally bounded metric is
equivalent to being separable. -/
theorem isMetrizableByTotallyBounded_iff_separable {X : Type u} [TopologicalSpace X]
    (hX : IsMetrizable X) :
    IsMetrizableByTotallyBounded X ↔ Separable X := by
  constructor
  · -- A totally bounded metric makes the space separable: the finite `1/i`-nets together form
    -- a countable dense set. Mathlib's `TotallyBounded.isSeparable` does this step.
    intro hTB
    obtain ⟨m, hm, hb⟩ := isMetrizableByTotallyBounded_iff.1 hTB
    have hs := (@TopologicalSpace.isSeparable_univ_iff X m.toUniformSpace.toTopologicalSpace).1
      hb.isSeparable
    rw [hm] at hs
    exact Engelking.separable_iff.2 hs
  · -- Separable metrizable spaces: embed into the Hilbert cube (universal for separable
    -- metrizable spaces), then pull back the totally bounded metric of the cube (4.3.4).
    intro hS
    obtain ⟨ρ0, hρ0⟩ := hX
    let mX : MetricSpace X := hρ0.1.toMetricSpace
    have hmτ : mX.toUniformSpace.toTopologicalSpace = ‹TopologicalSpace X› :=
      (IsMetric.toMetricSpace_topology hρ0.1).trans hρ0.2
    have hsepX : @TopologicalSpace.SeparableSpace X mX.toUniformSpace.toTopologicalSpace := by
      rw [hmτ]
      exact Engelking.separable_iff.1 hS
    obtain ⟨F, hF⟩ := @Metric.PiNatEmbed.exists_embedding_to_hilbert_cube X mX hsepX
    have hFe : @IsEmbedding X HilbertCube ‹TopologicalSpace X› _ F := by
      rw [← hmτ]
      exact hF
    obtain ⟨hPon, hPtb⟩ := isMetricOn_and_isTotallyBoundedMetric_productMetric_hilbertCube
    exact ⟨_, isMetricOn_comp_of_isEmbedding hPon hFe,
      isTotallyBoundedMetric_comp hPon.1 hPtb⟩

end Engelking
