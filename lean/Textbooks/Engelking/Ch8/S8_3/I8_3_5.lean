import Engelking.Glossary.Ch8
import Engelking.Ch4.S4_3.I4_3_10
import Engelking.Ch8.S8_1.I8_1_D_metric_topologies
open Set Topology
namespace Engelking

universe u

/-- Auxiliary: the entourage `{(x,y) : ρ(x,y) < 1/2^i}` with `i ≥ 1` belongs to the uniformity of the metric `ρ`. -/
private theorem pseudoEntourage_mem_metricUniformity {X : Type u} {ρ : X → X → ℝ} (hρ : IsMetric ρ)
    (i : ℕ) (hi : 1 ≤ i) : pseudoEntourage ρ i ∈ metricUniformity ρ := by
  obtain ⟨⟨h0, _, hsymm, _⟩, _⟩ := hρ
  have hdiag : IsDiagEntourage (pseudoEntourage ρ i) := by
    refine ⟨fun p hp => ?_, ?_⟩
    · have hp' : p.1 = p.2 := hp
      show ρ p.1 p.2 < 1 / (2 : ℝ) ^ i
      rw [hp', h0]
      positivity
    · ext p
      show ρ p.2 p.1 < _ ↔ ρ p.1 p.2 < _
      rw [hsymm p.2 p.1]
  exact ⟨hdiag, ρ, Set.mem_singleton ρ, i, hi, hdiag, subset_rfl⟩

/-- Auxiliary: if the diameter of `A` is below `ofReal r` (with `r > 0`), then `ρ x y < r` for `x, y ∈ A`. -/
private theorem pointwise_of_diam_lt {X : Type u} (ρ : X → X → ℝ) (A : Set X) {r : ℝ} (hr : 0 < r)
    (h : diam ρ A < ENNReal.ofReal r) {x y : X} (hx : x ∈ A) (hy : y ∈ A) : ρ x y < r := by
  have h1 : ENNReal.ofReal (ρ x y) ≤ diam ρ A :=
    (le_iSup₂ (f := fun b (_ : b ∈ A) => ENNReal.ofReal (ρ x b)) y hy).trans
      (le_iSup₂ (f := fun a (_ : a ∈ A) => ⨆ b ∈ A, ENNReal.ofReal (ρ a b)) x hx)
  exact (ENNReal.ofReal_lt_ofReal_iff hr).1 (lt_of_le_of_lt h1 h)

/-- Auxiliary: a pointwise bound `ρ x y ≤ r` on `A` gives the diameter bound `diam ρ A ≤ ofReal r`. -/
private theorem diam_le_of_pointwise {X : Type u} (ρ : X → X → ℝ) (A : Set X) {r : ℝ}
    (h : ∀ x ∈ A, ∀ y ∈ A, ρ x y ≤ r) : diam ρ A ≤ ENNReal.ofReal r :=
  iSup₂_le fun x hx => iSup₂_le fun y hy => ENNReal.ofReal_le_ofReal (h x hx y hy)

/-- Engelking 8.3.5. If the uniformity `𝒰` on `X` is the uniformity induced by a metric `ρ`, then the
uniform space `(X, 𝒰)` is complete if and only if the metric space `(X, ρ)` is complete. -/
theorem isCompleteUniform_iff_isCompleteMetric_of_metricUniformity {X : Type u}
    (U : Set (Set (X × X))) (ρ : X → X → ℝ) (hρ : IsMetric ρ) (hUρ : metricUniformity ρ = U) :
    IsCompleteUniform U ↔ IsCompleteMetric ρ := by
  subst hUρ
  -- Closed sets of the uniformity are exactly the closed sets of the metric topology.
  have hclosed : ∀ F : Set X,
      IsUniformClosed (metricUniformity ρ) F ↔ @IsClosed X (metricTopology ρ) F := by
    intro F
    rw [← @isOpen_compl_iff X F (metricTopology ρ)]
    exact (inducedBy_metricUniformity_metricTopology ρ hρ Fᶜ).symm
  rw [isCompleteMetric_iff_nonempty_iInter_of_fip_of_small_diam.{u, u} ρ hρ]
  constructor
  · classical
    intro hcU S F hclF hfip hsmall
    have hmem : ∀ A ∈ Set.range F, IsUniformClosed (metricUniformity ρ) A := by
      rintro A ⟨s, rfl⟩
      exact (hclosed (F s)).2 (hclF s)
    have hfip' : FiniteIntersectionPropertySet (Set.range F) := by
      obtain ⟨⟨s₀⟩, hT⟩ := hfip
      refine ⟨⟨⟨F s₀, s₀, rfl⟩⟩, fun T hT' => ?_⟩
      let g : Set.range F → S := fun A => Classical.choose A.2
      have hg : ∀ A : Set.range F, F (g A) = A.1 := fun A => Classical.choose_spec A.2
      obtain ⟨x, hx⟩ := hT (T.image g) (hT'.image g)
      refine ⟨x, Set.mem_iInter₂.2 fun A hA => ?_⟩
      have hxA := Set.mem_iInter₂.1 hx (g A) (Finset.mem_image_of_mem g hA)
      show x ∈ A.1
      rw [← hg A]
      exact hxA
    have hsm : ContainsArbitrarilySmallSets (metricUniformity ρ) (Set.range F) := by
      intro V hV
      obtain ⟨_, ρ', hρ', i, hi, _, hsub⟩ := hV
      rw [Set.mem_singleton_iff.1 hρ'] at hsub
      obtain ⟨s, hs⟩ := hsmall (1 / (2 : ℝ) ^ i) (by positivity)
      refine ⟨F s, ⟨s, rfl⟩, fun p hp => hsub ?_⟩
      exact show ρ p.1 p.2 < 1 / (2 : ℝ) ^ i from
        pointwise_of_diam_lt ρ (F s) (by positivity) hs (Set.mem_prod.1 hp).1 (Set.mem_prod.1 hp).2
    obtain ⟨x, hx⟩ := hcU (Set.range F) hmem hfip' hsm
    rw [Set.sInter_range] at hx
    exact ⟨x, hx⟩
  · intro hcM 𝓕 h𝓕cl hfip hsm
    have hsmall : ∀ ε : ℝ, 0 < ε → ∃ s : 𝓕, diam ρ (s.1) < ENNReal.ofReal ε := by
      intro ε hε
      obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one hε (by norm_num : (1 / 2 : ℝ) < 1)
      rw [one_div_pow] at hn
      have key : 1 / (2 : ℝ) ^ (n + 1) ≤ 1 / (2 : ℝ) ^ n :=
        one_div_le_one_div_of_le (by positivity) (pow_le_pow_right₀ (by norm_num) (by omega))
      obtain ⟨G, hG, hGV⟩ :=
        hsm (pseudoEntourage ρ (n + 1)) (pseudoEntourage_mem_metricUniformity hρ (n + 1) (by omega))
      refine ⟨⟨G, hG⟩, ?_⟩
      have hdiam : diam ρ G ≤ ENNReal.ofReal (1 / (2 : ℝ) ^ (n + 1)) :=
        diam_le_of_pointwise ρ G fun x hx y hy =>
          (show ρ x y < 1 / (2 : ℝ) ^ (n + 1) from hGV (Set.mk_mem_prod hx hy)).le
      exact lt_of_le_of_lt hdiam ((ENNReal.ofReal_lt_ofReal_iff hε).2 (by linarith))
    obtain ⟨x, hx⟩ := hcM 𝓕 (fun s => s.1) (fun s => (hclosed s.1).1 (h𝓕cl s.1 s.2)) hfip hsmall
    exact ⟨x, fun A hA => Set.mem_iInter.1 hx ⟨A, hA⟩⟩

end Engelking
