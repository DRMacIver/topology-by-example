import Engelking.Glossary.Ch8
import Engelking.Ch4.S4_3.I4_3_14
import Engelking.Ch8.S8_3.I8_3_5
open Set Topology
namespace Engelking

universe u

/-- Auxiliary: for a metric `ρ`, the set `{(x,y) : ρ(x,y) < 1/2^i}` is an entourage of the diagonal. -/
private theorem isDiagEntourage_pseudo_aux {X : Type u} {ρ : X → X → ℝ} (hρ : IsMetric ρ) (i : ℕ) :
    IsDiagEntourage (pseudoEntourage ρ i) := by
  obtain ⟨⟨h0, _, hsymm, _⟩, _⟩ := hρ
  refine ⟨fun p hp => ?_, ?_⟩
  · have hp' : p.1 = p.2 := hp
    show ρ p.1 p.2 < 1 / (2 : ℝ) ^ i
    rw [hp', h0]
    positivity
  · ext p
    show ρ p.2 p.1 < _ ↔ ρ p.1 p.2 < _
    rw [hsymm p.2 p.1]

/-- Auxiliary: a diagonal entourage `V` containing `{ρ < 1/2^i}` with `i ≥ 1` lies in `metricUniformity ρ`. -/
private theorem mem_metricUniformity_of_sub {X : Type u} {ρ : X → X → ℝ} (hρ : IsMetric ρ)
    {V : Set (X × X)} (hV : IsDiagEntourage V) {i : ℕ} (hi : 1 ≤ i)
    (hsub : pseudoEntourage ρ i ⊆ V) : V ∈ metricUniformity ρ :=
  ⟨hV, ρ, Set.mem_singleton ρ, i, hi, isDiagEntourage_pseudo_aux hρ i, hsub⟩

/-- Auxiliary: `{ρ < 1/2^i}` belongs to the metric uniformity for `i ≥ 1`. -/
private theorem pseudoEntourage_mem_aux {X : Type u} {ρ : X → X → ℝ} (hρ : IsMetric ρ)
    {i : ℕ} (hi : 1 ≤ i) : pseudoEntourage ρ i ∈ metricUniformity ρ :=
  mem_metricUniformity_of_sub hρ (isDiagEntourage_pseudo_aux hρ i) hi subset_rfl

/-- Auxiliary: members of the metric uniformity contain some `{ρ < 1/2^i}` with `i ≥ 1`. -/
private theorem exists_sub_of_mem_metricUniformity {X : Type u} {ρ : X → X → ℝ} {V : Set (X × X)}
    (hV : V ∈ metricUniformity ρ) : ∃ i : ℕ, 1 ≤ i ∧ pseudoEntourage ρ i ⊆ V := by
  obtain ⟨_, ρ', hρ', i, hi, _, hsub⟩ := hV
  rw [Set.mem_singleton_iff.1 hρ'] at hsub
  exact ⟨i, hi, hsub⟩

/-- Auxiliary: members of the metric uniformity are entourages of the diagonal. -/
private theorem isDiag_of_mem_metricUniformity {X : Type u} {ρ : X → X → ℝ} {V : Set (X × X)}
    (hV : V ∈ metricUniformity ρ) : IsDiagEntourage V := by
  obtain ⟨hd, _⟩ := hV
  exact hd

/-- Auxiliary: the sets `{ρ < 1/2^j}` decrease as `j` grows. -/
private theorem pseudoEntourage_anti {X : Type u} (ρ : X → X → ℝ) {i j : ℕ} (hij : i ≤ j) :
    pseudoEntourage ρ j ⊆ pseudoEntourage ρ i := by
  intro p hp
  have hp' : ρ p.1 p.2 < 1 / (2 : ℝ) ^ j := hp
  have hle : 1 / (2 : ℝ) ^ j ≤ 1 / (2 : ℝ) ^ i :=
    one_div_le_one_div_of_le (by positivity) (pow_le_pow_right₀ (by norm_num) hij)
  exact lt_of_lt_of_le hp' hle

/-- Auxiliary: for a metric `ρ`, `metricUniformity ρ` is a uniformity. -/
private theorem isUniformity_metricUniformity_aux {X : Type u} {ρ : X → X → ℝ} (hρ : IsMetric ρ) :
    IsUniformity (metricUniformity ρ) where
  nonempty := ⟨pseudoEntourage ρ 1, pseudoEntourage_mem_aux hρ le_rfl⟩
  diag := fun V hV => isDiag_of_mem_metricUniformity hV
  up := fun V hV W hW hVW => by
    obtain ⟨i, hi, hsub⟩ := exists_sub_of_mem_metricUniformity hV
    exact mem_metricUniformity_of_sub hρ hW hi (hsub.trans hVW)
  inter := fun V₁ h₁ V₂ h₂ => by
    obtain ⟨i₁, hi₁, hs₁⟩ := exists_sub_of_mem_metricUniformity h₁
    obtain ⟨i₂, _, hs₂⟩ := exists_sub_of_mem_metricUniformity h₂
    exact mem_metricUniformity_of_sub hρ
      ((isDiag_of_mem_metricUniformity h₁).inter (isDiag_of_mem_metricUniformity h₂))
      (le_trans hi₁ (le_max_left _ _))
      (subset_inter ((pseudoEntourage_anti ρ (le_max_left i₁ i₂)).trans hs₁)
        ((pseudoEntourage_anti ρ (le_max_right i₁ i₂)).trans hs₂))
  comp := fun V hV => by
    obtain ⟨i, hi, hsub⟩ := exists_sub_of_mem_metricUniformity hV
    refine ⟨pseudoEntourage ρ (i + 1), pseudoEntourage_mem_aux hρ (by omega), ?_⟩
    intro p hp
    obtain ⟨y, h1, h2⟩ := hp
    have h1' : ρ p.1 y < 1 / (2 : ℝ) ^ (i + 1) := h1
    have h2' : ρ y p.2 < 1 / (2 : ℝ) ^ (i + 1) := h2
    have htri := hρ.1.2.2.2 p.1 y p.2
    have e : 1 / (2 : ℝ) ^ i = 1 / (2 : ℝ) ^ (i + 1) + 1 / (2 : ℝ) ^ (i + 1) := by
      rw [pow_succ]; ring
    exact hsub (show ρ p.1 p.2 < 1 / (2 : ℝ) ^ i by rw [e]; linarith)
  sInter_eq := by
    apply Set.Subset.antisymm
    · intro p hp
      by_contra hne
      have hne' : p.1 ≠ p.2 := fun h => hne (show p ∈ SetRel.id from h)
      have hpos : 0 < ρ p.1 p.2 :=
        lt_of_le_of_ne (hρ.1.2.1 p.1 p.2) (fun h => hne' (hρ.2 p.1 p.2 h.symm))
      obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one hpos (by norm_num : (1 / 2 : ℝ) < 1)
      rw [one_div_pow] at hn
      have hp2 : p ∈ pseudoEntourage ρ (n + 1) :=
        Set.mem_sInter.1 hp _ (pseudoEntourage_mem_aux hρ (by omega : 1 ≤ n + 1))
      have h2 : ρ p.1 p.2 < 1 / (2 : ℝ) ^ (n + 1) := hp2
      have key : 1 / (2 : ℝ) ^ (n + 1) ≤ 1 / (2 : ℝ) ^ n :=
        one_div_le_one_div_of_le (by positivity) (pow_le_pow_right₀ (by norm_num) (by omega))
      linarith
    · intro p hp
      refine Set.mem_sInter.2 fun V hV => ?_
      have hd := isDiag_of_mem_metricUniformity hV
      exact hd.1 hp

/-- Auxiliary: the chosen preimage of a point of the range of `f`. -/
private noncomputable def chooseRep {X Y : Type*} (f : X → Y) (m : Set.range f) : X :=
  Classical.choose (Set.mem_range.1 m.2)

/-- Auxiliary: the chosen preimage maps to the point. -/
private theorem chooseRep_spec {X Y : Type*} (f : X → Y) (m : Set.range f) :
    f (chooseRep f m) = m.1 :=
  Classical.choose_spec (Set.mem_range.1 m.2)

/-- Engelking 8.3.7. Every metrizable uniform space is uniformly isomorphic to a subspace of some
complete metrizable uniform space. The completed space is taken in the same universe as the given one. -/
theorem exists_complete_metrizable_uniform_superspace {X : Type u}
    (U : Set (Set (X × X))) (hU : IsUniformity U) (hmet : IsMetrizableUniformity U) :
    ∃ (Y : Type u) (V : Set (Set (Y × Y))), IsUniformity V ∧ IsMetrizableUniformity V ∧
      IsCompleteUniform V ∧ ∃ M : Set Y, UniformlyIsomorphic U (subspaceUniformity V M) := by
  have _hU := hU
  obtain ⟨ρ, hρ, rfl⟩ := hmet
  obtain ⟨Z, σ, hσ, hcomplete, f, hf⟩ := exists_complete_metric_isometric_embedding ρ hρ
  refine ⟨Z, metricUniformity σ, isUniformity_metricUniformity_aux hσ, ⟨σ, hσ, rfl⟩,
    (isCompleteUniform_iff_isCompleteMetric_of_metricUniformity (metricUniformity σ) σ hσ rfl).2
      hcomplete, Set.range f, ?_⟩
  have hinj : Function.Injective f := by
    intro x y h
    apply hρ.2 x y
    rw [← hf x y, h, hσ.1.1]
  unfold UniformlyIsomorphic IsUniformIsomorphism
  refine ⟨fun x => ⟨f x, Set.mem_range_self x⟩, fun m => chooseRep f m, ?_, ?_, ?_, ?_⟩
  · intro x
    exact hinj (show f (chooseRep f ⟨f x, Set.mem_range_self x⟩) = f x from
      chooseRep_spec f ⟨f x, Set.mem_range_self x⟩)
  · intro m
    exact Subtype.ext (chooseRep_spec f m)
  · intro W hW
    obtain ⟨V₀, hV₀, rfl⟩ := hW
    obtain ⟨i, hi, hsub⟩ := exists_sub_of_mem_metricUniformity hV₀
    refine ⟨pseudoEntourage ρ i, pseudoEntourage_mem_aux hρ hi, fun x x' hx => ?_⟩
    have hx' : σ (f x) (f x') < 1 / (2 : ℝ) ^ i := by
      rw [hf x x']
      exact hx
    exact hsub (show (f x, f x') ∈ pseudoEntourage σ i from hx')
  · intro W hW
    obtain ⟨i, hi, hsub⟩ := exists_sub_of_mem_metricUniformity hW
    refine ⟨subspacePre (Set.range f) (pseudoEntourage σ i),
      ⟨pseudoEntourage σ i, pseudoEntourage_mem_aux hσ hi, rfl⟩, fun m m' hm => ?_⟩
    have hm' : σ m.1 m'.1 < 1 / (2 : ℝ) ^ i := hm
    have key : ρ (chooseRep f m) (chooseRep f m') < 1 / (2 : ℝ) ^ i := by
      rw [← hf, chooseRep_spec f m, chooseRep_spec f m']
      exact hm'
    exact hsub (show (chooseRep f m, chooseRep f m') ∈ pseudoEntourage ρ i from key)

end Engelking
