import Engelking.Glossary.Ch4
open Set Topology
namespace Engelking

universe u

/-- Helper: the points `x` that have an open neighbourhood `U` with `δ(f(A ∩ U)) < 1/(n+1)`. -/
private def oscillationLtSet {X : Type u} [TopologicalSpace X] {Y : Type u} (σ : Y → Y → ℝ) (A : Set X)
    (f : A → Y) (n : ℕ) : Set X :=
  {x : X | ∃ U : Set X, IsOpen U ∧ x ∈ U ∧
    diam σ (f '' {a : A | (a : X) ∈ U}) < ENNReal.ofReal (1 / ((n : ℝ) + 1))}

/-- Helper: each `oscillationLtSet` is open, being a union of the open neighbourhoods that witness it. -/
private theorem isOpen_oscillationLtSet {X : Type u} [TopologicalSpace X] {Y : Type u}
    (σ : Y → Y → ℝ) (A : Set X) (f : A → Y) (n : ℕ) : IsOpen (oscillationLtSet σ A f n) := by
  rw [isOpen_iff_forall_mem_open]
  rintro x ⟨U, hUo, hxU, hd⟩
  exact ⟨U, fun y hy => ⟨U, hUo, hy, hd⟩, hUo, hxU⟩

/-- Helper: the zero-oscillation set is the intersection over `n` of the sets `oscillationLtSet`. -/
private theorem oscillationZeroSet_eq_iInter {X : Type u} [TopologicalSpace X] {Y : Type u}
    (σ : Y → Y → ℝ) (A : Set X) (f : A → Y) :
    oscillationZeroSet σ A f = ⋂ n : ℕ, oscillationLtSet σ A f n := by
  ext x
  simp only [oscillationZeroSet, OscillationZeroAt, mem_ofPred_eq, mem_iInter, oscillationLtSet]
  constructor
  · intro h n
    exact h _ (by positivity)
  · intro h ε hε
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
    obtain ⟨U, hUo, hxU, hd⟩ := h n
    exact ⟨U, hUo, hxU, lt_trans hd ((ENNReal.ofReal_lt_ofReal_iff hε).2 hn)⟩

/-- Engelking 4.3.D.oscillation-zero-Gdelta. Let `f : A → Y` be a continuous map on a dense subset `A` of a
topological space `X`, where `Y` carries a metric `σ` inducing its topology. The set of points of `X` at which
the oscillation of `f` is zero is a `G_δ`-set. -/
theorem isGδ_oscillationZeroSet {X : Type u} [TopologicalSpace X] {Y : Type u} [TopologicalSpace Y]
    (σ : Y → Y → ℝ) (hσ : IsMetricOn σ) (A : Set X) (hA : Dense A) (f : A → Y) (hf : Continuous f) :
    IsGδ (oscillationZeroSet σ A f) := by
  have _h : IsMetricOn σ ∧ Dense A ∧ Continuous f := ⟨hσ, hA, hf⟩
  rw [oscillationZeroSet_eq_iInter]
  exact IsGδ.iInter_of_isOpen fun n => isOpen_oscillationLtSet σ A f n

/-- Engelking 4.3.D.oscillation-zero-Gdelta. Under the same hypotheses as the `G_δ` statement, the set of
points of `X` at which the oscillation of `f` is zero contains the dense set `A`. -/
theorem subset_oscillationZeroSet {X : Type u} [TopologicalSpace X] {Y : Type u} [TopologicalSpace Y]
    (σ : Y → Y → ℝ) (hσ : IsMetricOn σ) (A : Set X) (hA : Dense A) (f : A → Y) (hf : Continuous f) :
    A ⊆ oscillationZeroSet σ A f := by
  have _h : Dense A := hA
  intro x hx
  obtain ⟨p, rfl⟩ : ∃ p : A, (p : X) = x := ⟨⟨x, hx⟩, rfl⟩
  show OscillationZeroAt σ A f p
  intro ε hε
  -- The ball of radius `ε/4` about `f p` is open in `Y`, so its preimage is relatively open in `A`.
  have hBo : IsOpen {y : Y | σ (f p) y < ε / 4} := by
    rw [← hσ.2, isOpen_metricTopology_iff]
    intro y hy
    have hy' : σ (f p) y < ε / 4 := hy
    refine ⟨ε / 4 - σ (f p) y, by linarith, fun z hz => ?_⟩
    have h1 := hσ.1.1.2.2.2 (f p) y z
    show σ (f p) z < ε / 4
    linarith
  obtain ⟨V, hVo, hVpre⟩ := isOpen_induced_iff.1 (hf.isOpen_preimage _ hBo)
  refine ⟨V, hVo, ?_, ?_⟩
  · have hp : p ∈ f ⁻¹' {y : Y | σ (f p) y < ε / 4} := by
      show σ (f p) (f p) < ε / 4
      rw [hσ.1.1.1]
      linarith
    rw [← hVpre] at hp
    exact hp
  · refine lt_of_le_of_lt ?_ ((ENNReal.ofReal_lt_ofReal_iff hε).2 (by linarith : ε / 2 < ε))
    unfold diam
    refine iSup₂_le ?_
    rintro _ ⟨b, hb, rfl⟩
    refine iSup₂_le ?_
    rintro _ ⟨c, hc, rfl⟩
    apply ENNReal.ofReal_le_ofReal
    have hbB : b ∈ f ⁻¹' {y : Y | σ (f p) y < ε / 4} := by
      rw [← hVpre]
      exact hb
    have hcB : c ∈ f ⁻¹' {y : Y | σ (f p) y < ε / 4} := by
      rw [← hVpre]
      exact hc
    have hb' : σ (f p) (f b) < ε / 4 := hbB
    have hc' : σ (f p) (f c) < ε / 4 := hcB
    have h1 := hσ.1.1.2.2.2 (f b) (f p) (f c)
    have h2 := hσ.1.1.2.2.1 (f b) (f p)
    linarith

end Engelking
