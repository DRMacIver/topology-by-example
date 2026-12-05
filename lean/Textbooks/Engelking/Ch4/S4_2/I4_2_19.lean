import Engelking.Glossary.Ch4
import Engelking.Ch1.S1_4.I1_4_7
open Set Topology
namespace Engelking

universe u

/-- Private helper: for a metric `ρ` inducing the topology of `Y`, the sets `{z | ρ c z < s}` are open. -/
private theorem isOpen_ballMetric {Y : Type u} [TopologicalSpace Y] {ρ : Y → Y → ℝ} (hρ : IsMetricOn ρ)
    (c : Y) (s : ℝ) : IsOpen {z | ρ c z < s} := by
  have h : @IsOpen Y (metricTopology ρ) {z | ρ c z < s} := by
    rw [isOpen_metricTopology_iff]
    intro z hz
    have hz' : ρ c z < s := hz
    refine ⟨s - ρ c z, by linarith, fun y hy => ?_⟩
    have htri := hρ.1.1.2.2.2 c z y
    show ρ c y < s
    linarith
  rwa [hρ.2] at h

/-- Private helper: a bound on the distances in a set `A` gives a bound on its diameter. -/
private theorem diam_le_ofReal_of_forall {Y : Type u} {ρ : Y → Y → ℝ} {A : Set Y} {M : ℝ}
    (h : ∀ a ∈ A, ∀ b ∈ A, ρ a b ≤ M) : diam ρ A ≤ ENNReal.ofReal M :=
  iSup₂_le fun a ha => iSup₂_le fun b hb => ENNReal.ofReal_le_ofReal (h a ha b hb)

/-- Private helper: a bounded set has a real bound on the distances between its points. -/
private theorem exists_bound_of_isBoundedSet {Y : Type u} {ρ : Y → Y → ℝ} {A : Set Y}
    (h : IsBoundedSet ρ A) : ∃ M : ℝ, ∀ a ∈ A, ∀ b ∈ A, ρ a b ≤ M := by
  refine ⟨(diam ρ A).toReal, fun a ha b hb => ?_⟩
  have hle : ENNReal.ofReal (ρ a b) ≤ diam ρ A :=
    le_iSup₂_of_le a ha (le_iSup₂_of_le b hb le_rfl)
  exact (ENNReal.ofReal_le_iff_le_toReal (ne_top_of_lt h)).1 hle

/-- Engelking 4.2.19. If a sequence of continuous mappings of a topological space `X` into a metric
space `(Y, ρ)` converges uniformly to a mapping `f`, then `f` is continuous. -/
theorem continuous_of_uniformlyConvergesWrt {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    {ρ : Y → Y → ℝ} (hρ : IsMetricOn ρ) {fi : ℕ → X → Y} (hfi : ∀ i, Continuous (fi i))
    {f : X → Y} (hunif : UniformlyConvergesWrt ρ fi f) :
    Continuous f := by
  rw [continuous_def]
  intro U hU
  have hU' : @IsOpen Y (metricTopology ρ) U := by
    rw [hρ.2]
    exact hU
  rw [isOpen_iff_forall_mem_open]
  intro x hx
  have hx' : f x ∈ U := hx
  obtain ⟨r, hr, hball⟩ := (isOpen_metricTopology_iff.1 hU') (f x) hx'
  obtain ⟨k, hk⟩ := hunif (r / 3) (div_pos hr (by norm_num))
  refine ⟨(fi k) ⁻¹' {z | ρ (fi k x) z < r / 3}, ?_, ?_, ?_⟩
  · intro x' hx''
    have h1 : ρ (fi k x) (fi k x') < r / 3 := hx''
    have h2 := hk k le_rfl x
    have h3 := hk k le_rfl x'
    have htri1 := hρ.1.1.2.2.2 (f x) (fi k x) (f x')
    have htri2 := hρ.1.1.2.2.2 (fi k x) (fi k x') (f x')
    have hsymm := hρ.1.1.2.2.1 (fi k x') (f x')
    exact hball (f x') (by linarith)
  · exact (hfi k).isOpen_preimage _ (isOpen_ballMetric hρ (fi k x) (r / 3))
  · show ρ (fi k x) (fi k x) < r / 3
    rw [hρ.1.1.1 (fi k x)]
    exact div_pos hr (by norm_num)

/-- Engelking 4.2.19. If a sequence of continuous mappings of a topological space `X` into a metric
space `(Y, ρ)` converges uniformly to a mapping `f`, and every mapping of the sequence is bounded, then
`f` is bounded. -/
theorem isBoundedMapping_of_uniformlyConvergesWrt {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    {ρ : Y → Y → ℝ} (hρ : IsMetricOn ρ) {fi : ℕ → X → Y} (hfi : ∀ i, Continuous (fi i))
    {f : X → Y} (hunif : UniformlyConvergesWrt ρ fi f) (hbdd : ∀ i, IsBoundedMapping ρ (fi i)) :
    IsBoundedMapping ρ f := by
  -- The continuity hypotheses are not needed for boundedness; this line only marks `hfi` as used.
  have _ := hfi
  obtain ⟨k, hk⟩ := hunif 1 one_pos
  obtain ⟨D, hD⟩ := exists_bound_of_isBoundedSet (hbdd k)
  unfold IsBoundedMapping
  refine lt_of_le_of_lt (diam_le_ofReal_of_forall (M := D + 2) ?_) ENNReal.ofReal_lt_top
  rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩
  have htri1 := hρ.1.1.2.2.2 (f x) (fi k x) (f y)
  have htri2 := hρ.1.1.2.2.2 (fi k x) (fi k y) (f y)
  have hsymm := hρ.1.1.2.2.1 (fi k y) (f y)
  have h1 := hk k le_rfl x
  have h2 := hk k le_rfl y
  have hD' := hD (fi k x) ⟨x, rfl⟩ (fi k y) ⟨y, rfl⟩
  linarith

end Engelking
