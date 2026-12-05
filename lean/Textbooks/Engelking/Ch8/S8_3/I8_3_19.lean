import Engelking.Glossary.Ch8
import Engelking.Ch3.S3_11.I3_11_3
import Engelking.Ch4.S4_3.I4_3_7
import Engelking.Ch8.S8_1.I8_1_19
import Engelking.Ch8.S8_1.I8_1_D_metric_topologies
import Engelking.Ch8.S8_2.I8_2_1
import Engelking.Ch8.S8_2.I8_2_D_product_topology
import Engelking.Ch8.S8_2.I8_2_D_subspace_topology
import Engelking.Ch8.S8_3.I8_3_5
import Engelking.Ch8.S8_3.I8_3_6
import Engelking.Ch8.S8_3.I8_3_9
import Engelking.Ch8.S8_3.I8_3_11
open Set Topology
namespace Engelking

universe u

/-! ### The real line (as `ULift ℝ`, so that the factors live in the universe of `X`) and its uniformity -/

/-- Auxiliary: `dist` is a metric on any metric space. -/
private theorem i8319_isMetric_dist {Y : Type u} [MetricSpace Y] : IsMetric (dist : Y → Y → ℝ) :=
  ⟨⟨fun x => dist_self x, fun _ _ => dist_nonneg, fun x y => dist_comm x y,
    fun x y z => dist_triangle x y z⟩, fun _ _ h => dist_eq_zero.1 h⟩

/-- Auxiliary: `{ρ < 1/2^i}` is an entourage of the diagonal when `ρ` is a metric. -/
private theorem i8319_isDiag_pe {X : Type u} {ρ : X → X → ℝ} (hρ : IsMetric ρ) (i : ℕ) :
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

/-- Auxiliary: a diagonal entourage containing `{ρ < 1/2^i}` with `i ≥ 1` lies in `metricUniformity ρ`. -/
private theorem i8319_mem_of_sub {X : Type u} {ρ : X → X → ℝ} (hρ : IsMetric ρ)
    {V : Set (X × X)} (hV : IsDiagEntourage V) {i : ℕ} (hi : 1 ≤ i)
    (hsub : pseudoEntourage ρ i ⊆ V) : V ∈ metricUniformity ρ :=
  ⟨hV, ρ, Set.mem_singleton ρ, i, hi, i8319_isDiag_pe hρ i, hsub⟩

/-- Auxiliary: `{ρ < 1/2^i}` belongs to the metric uniformity for `i ≥ 1`. -/
private theorem i8319_pe_mem {X : Type u} {ρ : X → X → ℝ} (hρ : IsMetric ρ)
    {i : ℕ} (hi : 1 ≤ i) : pseudoEntourage ρ i ∈ metricUniformity ρ :=
  i8319_mem_of_sub hρ (i8319_isDiag_pe hρ i) hi subset_rfl

/-- Auxiliary: members of the metric uniformity contain some `{ρ < 1/2^i}` with `i ≥ 1`. -/
private theorem i8319_exists_sub {X : Type u} {ρ : X → X → ℝ} {V : Set (X × X)}
    (hV : V ∈ metricUniformity ρ) : ∃ i : ℕ, 1 ≤ i ∧ pseudoEntourage ρ i ⊆ V := by
  obtain ⟨_, ρ', hρ', i, hi, _, hsub⟩ := hV
  rw [Set.mem_singleton_iff.1 hρ'] at hsub
  exact ⟨i, hi, hsub⟩

/-- Auxiliary: members of the metric uniformity are diagonal entourages. -/
private theorem i8319_isDiag_of_mem {X : Type u} {ρ : X → X → ℝ} {V : Set (X × X)}
    (hV : V ∈ metricUniformity ρ) : IsDiagEntourage V := by
  obtain ⟨hd, _⟩ := hV
  exact hd

/-- Auxiliary: the sets `{ρ < 1/2^j}` decrease as `j` grows. -/
private theorem i8319_pe_anti {X : Type u} (ρ : X → X → ℝ) {i j : ℕ} (hij : i ≤ j) :
    pseudoEntourage ρ j ⊆ pseudoEntourage ρ i := by
  intro p hp
  have hp' : ρ p.1 p.2 < 1 / (2 : ℝ) ^ j := hp
  have hle : 1 / (2 : ℝ) ^ j ≤ 1 / (2 : ℝ) ^ i :=
    one_div_le_one_div_of_le (by positivity) (pow_le_pow_right₀ (by norm_num) hij)
  exact lt_of_lt_of_le hp' hle

/-- Auxiliary: for a metric `ρ`, `metricUniformity ρ` is a uniformity. -/
private theorem i8319_isUniformity_metric {X : Type u} {ρ : X → X → ℝ} (hρ : IsMetric ρ) :
    IsUniformity (metricUniformity ρ) where
  nonempty := ⟨pseudoEntourage ρ 1, i8319_pe_mem hρ le_rfl⟩
  diag := fun V hV => i8319_isDiag_of_mem hV
  up := fun V hV W hW hVW => by
    obtain ⟨i, hi, hsub⟩ := i8319_exists_sub hV
    exact i8319_mem_of_sub hρ hW hi (hsub.trans hVW)
  inter := fun V₁ h₁ V₂ h₂ => by
    obtain ⟨i₁, hi₁, hs₁⟩ := i8319_exists_sub h₁
    obtain ⟨i₂, _, hs₂⟩ := i8319_exists_sub h₂
    exact i8319_mem_of_sub hρ
      ((i8319_isDiag_of_mem h₁).inter (i8319_isDiag_of_mem h₂))
      (le_trans hi₁ (le_max_left _ _))
      (subset_inter ((i8319_pe_anti ρ (le_max_left i₁ i₂)).trans hs₁)
        ((i8319_pe_anti ρ (le_max_right i₁ i₂)).trans hs₂))
  comp := fun V hV => by
    obtain ⟨i, hi, hsub⟩ := i8319_exists_sub hV
    refine ⟨pseudoEntourage ρ (i + 1), i8319_pe_mem hρ (by omega), ?_⟩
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
        Set.mem_sInter.1 hp _ (i8319_pe_mem hρ (by omega : 1 ≤ n + 1))
      have h2 : ρ p.1 p.2 < 1 / (2 : ℝ) ^ (n + 1) := hp2
      have key : 1 / (2 : ℝ) ^ (n + 1) ≤ 1 / (2 : ℝ) ^ n :=
        one_div_le_one_div_of_le (by positivity) (pow_le_pow_right₀ (by norm_num) (by omega))
      linarith
    · intro p hp
      refine Set.mem_sInter.2 fun V hV => ?_
      have hd := i8319_isDiag_of_mem hV
      exact hd.1 hp

/-- Auxiliary: the real line `ULift ℝ` with its metric uniformity is a uniformity. -/
private theorem i8319_isUniformity_L :
    IsUniformity (metricUniformity (dist : ULift.{u} ℝ → ULift.{u} ℝ → ℝ)) :=
  i8319_isUniformity_metric i8319_isMetric_dist

/-- Auxiliary: the metric uniformity of `ULift ℝ` is complete. -/
private theorem i8319_complete_L :
    IsCompleteUniform (metricUniformity (dist : ULift.{u} ℝ → ULift.{u} ℝ → ℝ)) :=
  (isCompleteUniform_iff_isCompleteMetric_of_metricUniformity
    (metricUniformity (dist : ULift.{u} ℝ → ULift.{u} ℝ → ℝ)) dist i8319_isMetric_dist rfl).2
    (isCompleteMetric_dist_iff.2 inferInstance)

/-- Auxiliary: the topology induced by the metric uniformity of `ULift ℝ` is its usual topology. -/
private theorem i8319_indL :
    InducedBy (metricUniformity (dist : ULift.{u} ℝ → ULift.{u} ℝ → ℝ))
      (inferInstance : TopologicalSpace (ULift.{u} ℝ)) := by
  have h := inducedBy_metricUniformity_metricTopology (dist : ULift.{u} ℝ → ULift.{u} ℝ → ℝ)
    i8319_isMetric_dist
  rwa [metricTopology_dist] at h

/-- Auxiliary: `1/2^(i+1) < 1/2^i`. -/
private theorem i8319_half_lt (i : ℕ) : 1 / (2 : ℝ) ^ (i + 1) < 1 / (2 : ℝ) ^ i :=
  one_div_lt_one_div_of_lt (by positivity) (pow_lt_pow_right₀ (by norm_num) (by omega))

/-! ### The diagonal map `F : X → ∏_{f ∈ C(X)} ℝ` and the product uniformity -/

/-- Auxiliary: the Cartesian product `∏_{f ∈ C(X)} 𝒰_ℝ` of copies of the real line. -/
private noncomputable def i8319_prodUnif (X : Type u) [TopologicalSpace X] :
    Set (Set ((↥(contRealFuns X) → ULift.{u} ℝ) × (↥(contRealFuns X) → ULift.{u} ℝ))) :=
  productUniformity (Z := fun _ : ↥(contRealFuns X) => ULift.{u} ℝ)
    (fun _ => metricUniformity (dist : ULift.{u} ℝ → ULift.{u} ℝ → ℝ))

/-- Auxiliary: the diagonal map `x ↦ (f x)_{f ∈ C(X)}`. -/
private def i8319_F (X : Type u) [TopologicalSpace X] : X → (↥(contRealFuns X) → ULift.{u} ℝ) :=
  fun x f => ULift.up (f.1 x)

/-- Auxiliary: the product uniformity is a uniformity. -/
private theorem i8319_isUniformity_prod (X : Type u) [TopologicalSpace X] :
    IsUniformity (i8319_prodUnif X) :=
  isUniformity_productUniformity (fun _ => i8319_isUniformity_L)

/-- Auxiliary: the product uniformity is complete. -/
private theorem i8319_complete_prod (X : Type u) [TopologicalSpace X] :
    IsCompleteUniform (i8319_prodUnif X) :=
  (isCompleteUniform_productUniformity_iff
    (fun _ : ↥(contRealFuns X) => metricUniformity (dist : ULift.{u} ℝ → ULift.{u} ℝ → ℝ))
    (fun _ => i8319_isUniformity_L) (fun _ => inferInstance)).2 (fun _ => i8319_complete_L)

/-- Auxiliary: the topology induced by the product uniformity (not registered as an instance). -/
private noncomputable abbrev i8319_TP (X : Type u) [TopologicalSpace X] :
    TopologicalSpace (↥(contRealFuns X) → ULift.{u} ℝ) :=
  topOfUniformity (i8319_prodUnif X) (i8319_isUniformity_prod X)

/-- Auxiliary: the topology induced by the product uniformity is the product topology. -/
private theorem i8319_topProd_eq (X : Type u) [TopologicalSpace X] :
    topOfUniformity (i8319_prodUnif X) (i8319_isUniformity_prod X) =
      (inferInstance : TopologicalSpace (↥(contRealFuns X) → ULift.{u} ℝ)) := by
  have hind : InducedBy (i8319_prodUnif X)
      (inferInstance : TopologicalSpace (↥(contRealFuns X) → ULift.{u} ℝ)) :=
    inducedBy_productUniformity_tychonoff (fun _ => i8319_isUniformity_L) (fun _ => i8319_indL)
  refine TopologicalSpace.ext (funext fun G => propext ?_)
  exact (inducedBy_topOfUniformity (i8319_isUniformity_prod X) G).trans (hind G).symm

/-- Auxiliary: `{|f x - f y| < 1/2^i}` is a diagonal entourage. -/
private theorem i8319_isDiag_abs {X : Type u} (f : X → ℝ) (i : ℕ) :
    IsDiagEntourage {p : X × X | |f p.1 - f p.2| < 1 / (2 : ℝ) ^ i} := by
  refine ⟨fun p hp => ?_, ?_⟩
  · have hp' : p.1 = p.2 := hp
    show |f p.1 - f p.2| < 1 / (2 : ℝ) ^ i
    rw [hp', sub_self, abs_zero]
    positivity
  · ext p
    show |f p.2 - f p.1| < _ ↔ |f p.1 - f p.2| < _
    rw [abs_sub_comm]

/-- Auxiliary: a continuous `f` gives a uniformly continuous map `x ↦ ULift.up (f x)` into `ULift ℝ`. -/
private theorem i8319_uc_coord {X : Type u} [TopologicalSpace X] (f : X → ℝ) (hf : Continuous f) :
    IsUniformlyContinuous (uniformityC X) (metricUniformity (dist : ULift.{u} ℝ → ULift.{u} ℝ → ℝ))
      (fun x => ULift.up (f x)) := by
  intro W hW
  obtain ⟨i, hi, hsub⟩ := i8319_exists_sub hW
  have hfn : ∀ x y : X, fnPseudometric ![f] x y = |f x - f y| := by
    intro x y
    unfold fnPseudometric
    rw [ciSup_unique]
    simp
  have hpe : pseudoEntourage (fnPseudometric ![f]) i
      = {p : X × X | |f p.1 - f p.2| < 1 / (2 : ℝ) ^ i} := by
    ext p
    show fnPseudometric ![f] p.1 p.2 < _ ↔ _
    rw [hfn]
    rfl
  refine ⟨{p : X × X | |f p.1 - f p.2| < 1 / (2 : ℝ) ^ i}, ?_, ?_⟩
  · refine ⟨i8319_isDiag_abs f i, fnPseudometric ![f], ?_, i, hi, ?_, le_of_eq hpe⟩
    · refine ⟨1, ![f], fun j => ?_, rfl⟩
      rw [Subsingleton.elim j 0]
      exact hf
    · exact hpe ▸ i8319_isDiag_abs f i
  · intro x x' hx
    apply hsub
    show dist (f x) (f x') < 1 / (2 : ℝ) ^ i
    rw [Real.dist_eq]
    exact hx

/-- Auxiliary: `F` is uniformly continuous from `𝒞` to the product uniformity. -/
private theorem i8319_uc_F {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X) :
    IsUniformlyContinuous (uniformityC X) (i8319_prodUnif X) (i8319_F X) := by
  have key := (isUniformlyContinuous_pi_iff_forall_coordinates (uniformityC X)
    (isUniformity_uniformityC hX)
    (fun _ : ↥(contRealFuns X) => metricUniformity (dist : ULift.{u} ℝ → ULift.{u} ℝ → ℝ))
    (fun _ => i8319_isUniformity_L) (i8319_F X)).2 (fun s => i8319_uc_coord s.1 s.2)
  exact key

/-- Auxiliary: the uniform embedding property of `F`: entourages of `𝒞` are pulled back from
the product uniformity. -/
private theorem i8319_emb_F {X : Type u} [TopologicalSpace X] {V' : Set (X × X)}
    (hV' : V' ∈ uniformityC X) :
    ∃ Vp ∈ i8319_prodUnif X, ∀ x x' : X, (i8319_F X x, i8319_F X x') ∈ Vp → (x, x') ∈ V' := by
  classical
  obtain ⟨_, ρ, hρ, i, hi, _, hsub⟩ := hV'
  obtain ⟨k, fs, hfs, rfl⟩ := hρ
  let J : Finset ↥(contRealFuns X) :=
    Finset.univ.image (fun j : Fin k => (⟨fs j, hfs j⟩ : ↥(contRealFuns X)))
  let Vp : Set ((↥(contRealFuns X) → ULift.{u} ℝ) × (↥(contRealFuns X) → ULift.{u} ℝ)) :=
    {p | ∀ s ∈ J, (p.1 s, p.2 s) ∈ pseudoEntourage (dist : ULift.{u} ℝ → ULift.{u} ℝ → ℝ) (i + 1)}
  refine ⟨Vp, ?_, ?_⟩
  · refine ⟨?_, Vp, ⟨J, fun _ => pseudoEntourage (dist : ULift.{u} ℝ → ULift.{u} ℝ → ℝ) (i + 1),
      fun _ => i8319_pe_mem i8319_isMetric_dist (by omega), rfl⟩, subset_rfl⟩
    refine ⟨fun p hp s _ => ?_, ?_⟩
    · have hp' : p.1 = p.2 := hp
      show dist (p.1 s) (p.2 s) < 1 / (2 : ℝ) ^ (i + 1)
      rw [hp', dist_self]
      positivity
    · ext p
      refine ⟨fun h s hs => ?_, fun h s hs => ?_⟩
      · have h' : dist (p.2 s) (p.1 s) < 1 / (2 : ℝ) ^ (i + 1) := h s hs
        show dist (p.1 s) (p.2 s) < _
        rw [dist_comm]
        exact h'
      · have h' : dist (p.1 s) (p.2 s) < 1 / (2 : ℝ) ^ (i + 1) := h s hs
        show dist (p.2 s) (p.1 s) < _
        rw [dist_comm]
        exact h'
  · intro x x' hxx
    have hxx' : ∀ s ∈ J, (i8319_F X x s, i8319_F X x' s)
        ∈ pseudoEntourage (dist : ULift.{u} ℝ → ULift.{u} ℝ → ℝ) (i + 1) := hxx
    have hle : fnPseudometric fs x x' ≤ 1 / (2 : ℝ) ^ (i + 1) := by
      unfold fnPseudometric
      apply Real.iSup_le
      · intro j
        have hj := hxx' ⟨fs j, hfs j⟩ (Finset.mem_image.2 ⟨j, Finset.mem_univ _, rfl⟩)
        have hj' : dist (fs j x) (fs j x') < 1 / (2 : ℝ) ^ (i + 1) := hj
        rw [Real.dist_eq] at hj'
        exact hj'.le
      · positivity
    apply hsub
    show fnPseudometric fs x x' < 1 / (2 : ℝ) ^ i
    exact lt_of_le_of_lt hle (i8319_half_lt i)

/-- Auxiliary: the diagonal map `F` is injective, by complete regularity (Tychonoff) of `X`. -/
private theorem i8319_inj {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X) :
    Function.Injective (i8319_F X) := by
  intro x y hxy
  by_contra hne
  have := hX.1
  obtain ⟨φ, hφ, h0, h1⟩ :=
    hX.2 y {x} isClosed_singleton (fun h => hne (Set.mem_singleton_iff.1 h).symm)
  have hx1 : φ x = 1 := h1 x (Set.mem_singleton x)
  have h := congrFun hxy ⟨fun z => (φ z : ℝ), continuous_subtype_val.comp hφ⟩
  have h' : (φ x : ℝ) = (φ y : ℝ) := congrArg ULift.down h
  rw [hx1, h0] at h'
  norm_num at h'

/-- Auxiliary: balls of a uniformity are neighbourhoods of their centres. -/
private theorem i8319_ball_nhds {X : Type u} {U : Set (Set (X × X))} (hU : IsUniformity U) (x : X)
    {V : Set (X × X)} (hV : V ∈ U) : ballOf x V ∈ @nhds X (topOfUniformity U hU) x := by
  have hinv : (SetRel.inv V : Set (X × X)) = V := (hU.diag V hV).2
  have hV' : SetRel.inv V ∈ @uniformity X hU.uniformSpace := by
    rw [hinv, hU.uniformity_eq]
    exact (hU.mem_filter_iff).2 ⟨V, hV, subset_rfl⟩
  exact @SetRel.ball_mem_nhds X hU.uniformSpace x (SetRel.inv V) hV'

/-- Auxiliary: a map which is uniformly continuous, injective, and whose entourage pull-backs
generate the uniformity of the source is a topological embedding. -/
private theorem i8319_isEmbedding {X Y : Type u} {U : Set (Set (X × X))} {V : Set (Set (Y × Y))}
    (hU : IsUniformity U) (hV : IsUniformity V) {f : X → Y}
    (hf : IsUniformlyContinuous U V f) (hinj : Function.Injective f)
    (hEmb : ∀ V' ∈ U, ∃ W ∈ V, ∀ x x' : X, (f x, f x') ∈ W → (x, x') ∈ V') :
    @IsEmbedding X Y (topOfUniformity U hU) (topOfUniformity V hV) f := by
  have hUC : @UniformContinuous X Y hU.uniformSpace hV.uniformSpace f :=
    (isUniformlyContinuous_iff hU hV).1 hf
  have hle : Filter.comap (Prod.map f f) (@uniformity Y hV.uniformSpace)
      ≤ @uniformity X hU.uniformSpace := by
    intro s hs
    rw [hU.uniformity_eq] at hs
    obtain ⟨V', hV', hV's⟩ := (hU.mem_filter_iff).1 hs
    obtain ⟨W, hW, hWV⟩ := hEmb V' hV'
    rw [Filter.mem_comap]
    exact ⟨W, mem_uniformity_of_mem hV hW, fun p hp => hV's (hWV p.1 p.2 hp)⟩
  have huni : @IsUniformInducing X Y hU.uniformSpace hV.uniformSpace f :=
    (@isUniformInducing_iff' X Y hU.uniformSpace hV.uniformSpace f).2 ⟨hUC, hle⟩
  have hind : @IsInducing X Y (topOfUniformity U hU) (topOfUniformity V hV) f :=
    @IsUniformInducing.isInducing X Y hU.uniformSpace hV.uniformSpace f huni
  exact @IsEmbedding.mk X Y (topOfUniformity U hU) (topOfUniformity V hV) f hind hinj

/-! ### Engelking 8.3.19 -/

/-- Engelking 8.3.19. Let `X` be a Tychonoff space and `𝒞` its uniformity of continuous functions (Example 8.1.19).
If `(X̃, 𝒞̃)` is the completion of `(X, 𝒞)` (Theorem 8.3.12), then `X̃` is the Hewitt realcompactification of `X`.
Concretely, `X̃` is realcompact, there is a dense embedding `c` of `X` into `X̃`, and every continuous real function
on `X` extends continuously over `X̃` through `c`. The completion is taken as any `(Y, V)` with `IsUniformCompletion`;
its topology is the one induced by `V`. -/
theorem completion_uniformityC_isHewittRealcompactification {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X)
    {Y : Type u} {V : Set (Set (Y × Y))} (h : IsUniformCompletion (uniformityC X) V) :
    @IsRealcompactSpace Y (topOfUniformity V h.2.1) ∧
      ∃ c : X → Y, @IsEmbedding X Y _ (topOfUniformity V h.2.1) c ∧
        @closure Y (topOfUniformity V h.2.1) (range c) = univ ∧
        ∀ f : X → ℝ, Continuous f → ∃ g : Y → ℝ, @Continuous Y ℝ (topOfUniformity V h.2.1) _ g ∧ g ∘ c = f := by
  classical
  have hUC : IsUniformity (uniformityC X) := isUniformity_uniformityC hX
  have hVu : IsUniformity V := h.2.1
  have hYc : IsCompleteUniform V := h.2.2.1
  obtain ⟨A, hAd, φ, hφ⟩ := h.2.2.2
  obtain ⟨g, hgl, hgr, hφu, hgu⟩ := hφ
  -- the closure `Zs` of the diagonal image in the product uniformity
  let Zs : Set (↥(contRealFuns X) → ULift.{u} ℝ) := @closure _ (i8319_TP X) (Set.range (i8319_F X))
  have hZc : @IsClosed _ (i8319_TP X) Zs := @isClosed_closure _ (i8319_TP X) _
  have hZU : IsUniformClosed (i8319_prodUnif X) Zs :=
    (isUniformClosed_iff_isClosed (i8319_isUniformity_prod X)).2 hZc
  have hWu : IsUniformity (subspaceUniformity (i8319_prodUnif X) Zs) :=
    isUniformity_subspaceUniformity (i8319_isUniformity_prod X) Zs
  have hWc : IsCompleteUniform (subspaceUniformity (i8319_prodUnif X) Zs) :=
    isCompleteUniform_subspaceUniformity_of_isUniformClosed (i8319_isUniformity_prod X)
      (i8319_complete_prod X) Zs hZU
  -- the set `B` of points of `Zs` that come from `X`
  let B : Set ↥Zs := {z | ∃ x, i8319_F X x = z.1}
  let Rmap : X → ↥B := fun x =>
    ⟨⟨i8319_F X x, @subset_closure _ (i8319_TP X) (Set.range (i8319_F X)) _ (Set.mem_range_self x)⟩, x, rfl⟩
  let Rinv : ↥B → X := fun b => Classical.choose (b.2 : ∃ x, i8319_F X x = b.1.1)
  have hRinv : ∀ b : ↥B, i8319_F X (Rinv b) = b.1.1 :=
    fun b => Classical.choose_spec (b.2 : ∃ x, i8319_F X x = b.1.1)
  have hBd : IsUniformDense (subspaceUniformity (i8319_prodUnif X) Zs) B := by
    intro z Wv hWv
    obtain ⟨Vp, hVp, rfl⟩ := hWv
    have hball := i8319_ball_nhds (i8319_isUniformity_prod X) z.1 hVp
    obtain ⟨y, hy1, hy2⟩ := (@mem_closure_iff_nhds _ (i8319_TP X) _ _).1 z.2 _ hball
    obtain ⟨x, rfl⟩ := hy2
    refine ⟨⟨i8319_F X x, @subset_closure _ (i8319_TP X) (Set.range (i8319_F X)) _ (Set.mem_range_self x)⟩,
      ?_, ⟨x, rfl⟩⟩
    exact mem_ballOf.2 (mem_ballOf.1 hy1)
  have hRU : IsUniformlyContinuous (uniformityC X)
      (subspaceUniformity (subspaceUniformity (i8319_prodUnif X) Zs) B) Rmap := by
    intro Wb hWb
    obtain ⟨Wz, hWz, rfl⟩ := hWb
    obtain ⟨Vp, hVp, rfl⟩ := hWz
    obtain ⟨W', hW', hW's⟩ := i8319_uc_F hX Vp hVp
    exact ⟨W', hW', fun x x' hx => hW's x x' hx⟩
  have hRinvU : IsUniformlyContinuous
      (subspaceUniformity (subspaceUniformity (i8319_prodUnif X) Zs) B) (uniformityC X) Rinv := by
    intro Vc hVc
    obtain ⟨Vp, hVp, hVps⟩ := i8319_emb_F hVc
    refine ⟨subspacePre B (subspacePre Zs Vp), ⟨subspacePre Zs Vp, ⟨Vp, hVp, rfl⟩, rfl⟩, ?_⟩
    intro b b' hbb
    apply hVps
    rw [hRinv b, hRinv b']
    exact hbb
  have hRl : ∀ x, Rinv (Rmap x) = x := fun x =>
    i8319_inj hX (show i8319_F X (Rinv (Rmap x)) = i8319_F X x from hRinv (Rmap x))
  have hRr : ∀ b, Rmap (Rinv b) = b := fun b => Subtype.ext (Subtype.ext (hRinv b))
  have hR : IsUniformIsomorphism (uniformityC X)
      (subspaceUniformity (subspaceUniformity (i8319_prodUnif X) Zs) B) Rmap :=
    ⟨Rinv, hRl, hRr, hRU, hRinvU⟩
  have hf : IsUniformIsomorphism (subspaceUniformity V A)
      (subspaceUniformity (subspaceUniformity (i8319_prodUnif X) Zs) B) (fun a => Rmap (g a)) := by
    refine ⟨fun b => φ (Rinv b), ?_, ?_, ?_, ?_⟩
    · intro a
      show φ (Rinv (Rmap (g a))) = a
      rw [hRl]
      exact hgr a
    · intro b
      show Rmap (g (φ (Rinv b))) = b
      rw [hgl]
      exact hRr b
    · exact IsUniformlyContinuous.comp hgu hRU
    · exact IsUniformlyContinuous.comp hRinvU hφu
  -- extend the uniform isomorphism to the completions (Engelking 8.3.11)
  obtain ⟨G, hGiso, hG⟩ :=
    exists_uniformIsomorphism_extension_of_dense_complete V (subspaceUniformity (i8319_prodUnif X) Zs)
      hVu hWu hYc hWc A B hAd hBd (fun a => Rmap (g a)) hf
  obtain ⟨Gi, hGl, hGr, hGu, hGiu⟩ := hGiso
  -- the embedding `e : Y → ∏ ℝ` with closed range `Zs`
  let eP : Y → (↥(contRealFuns X) → ULift.{u} ℝ) := fun y => (G y).1
  have hPi : i8319_TP X = (Pi.topologicalSpace : TopologicalSpace (↥(contRealFuns X) → ULift.{u} ℝ)) :=
    i8319_topProd_eq X
  have hfe : IsUniformlyContinuous V (i8319_prodUnif X) eP :=
    IsUniformlyContinuous.comp hGu (isUniformlyContinuous_subspaceVal Zs)
  have hinjE : Function.Injective eP := by
    intro y y' hyy
    have h1 : G y = G y' := Subtype.ext hyy
    calc y = Gi (G y) := (hGl y).symm
      _ = Gi (G y') := by rw [h1]
      _ = y' := hGl y'
  have hembE : ∀ V' ∈ V, ∃ W' ∈ i8319_prodUnif X, ∀ y y' : Y, (eP y, eP y') ∈ W' → (y, y') ∈ V' := by
    intro V' hV'
    obtain ⟨Wn, hWn, hWnp⟩ := hGiu V' hV'
    obtain ⟨Wp, hWp, hWpeq⟩ := hWn
    refine ⟨Wp, hWp, fun y y' hyy => ?_⟩
    have hmem : (G y, G y') ∈ Wn := by
      rw [← hWpeq]
      exact hyy
    have h2 := hWnp (G y) (G y') hmem
    rwa [hGl y, hGl y'] at h2
  have hEP := i8319_isEmbedding hVu (i8319_isUniformity_prod X) hfe hinjE hembE
  have hEPi : @IsEmbedding Y (↥(contRealFuns X) → ULift.{u} ℝ) (topOfUniformity V hVu)
      Pi.topologicalSpace eP := by
    have h := hEP
    rw [i8319_topProd_eq X] at h
    exact h
  -- the range of `eP` is `Zs`
  have hrange : Set.range eP = Zs := by
    ext p
    constructor
    · rintro ⟨y, rfl⟩
      exact (G y).2
    · intro hp
      refine ⟨Gi ⟨p, hp⟩, ?_⟩
      show (G (Gi ⟨p, hp⟩)).1 = p
      rw [hGr ⟨p, hp⟩]
  have hZcPi : @IsClosed _ Pi.topologicalSpace Zs := by
    rw [← hPi]
    exact hZc
  -- the realcompactness of `Y` (Engelking 3.11.3)
  let Q1 : @Homeomorph (↥(contRealFuns X) → ULift.{u} ℝ) (↥(contRealFuns X) → ℝ)
      Pi.topologicalSpace Pi.topologicalSpace :=
    Homeomorph.piCongrRight (fun _ => Homeomorph.ulift)
  let Q2 : (↥(contRealFuns X) → ℝ) ≃ₜ RealPower (Cardinal.mk ↥(contRealFuns X)) :=
    Homeomorph.piCongrLeft (Y := fun _ : (Cardinal.mk ↥(contRealFuns X)).out => ℝ)
      (Cardinal.outMkEquiv (α := ↥(contRealFuns X))).symm
  let Qt := Q1.trans Q2
  have hclosed : IsClosed (Set.range (fun y => Qt (eP y))) := by
    have hcomp : Set.range (fun y => Qt (eP y)) = Qt '' Zs := by
      rw [← hrange]
      exact Set.range_comp Qt eP
    rw [hcomp]
    exact Qt.isClosed_image.2 hZcPi
  have hQE : @IsEmbedding Y (RealPower (Cardinal.mk ↥(contRealFuns X))) (topOfUniformity V hVu)
      _ (Qt ∘ eP) :=
    @IsEmbedding.comp Y (↥(contRealFuns X) → ULift.{u} ℝ) (RealPower (Cardinal.mk ↥(contRealFuns X)))
      eP Qt (topOfUniformity V hVu) Pi.topologicalSpace _ Qt.isEmbedding hEPi
  have hrc : @IsRealcompactSpace Y (topOfUniformity V hVu) :=
    (@isRealcompactSpace_iff_exists_isEmbedding_isClosed_range_realPower Y (topOfUniformity V hVu)).2
      ⟨Cardinal.mk ↥(contRealFuns X), Qt ∘ eP, hQE, hclosed⟩
  -- the dense embedding `c` of `X` into `Y`
  let c : X → Y := fun x => ((φ x : ↥A) : Y)
  have hcU : IsUniformlyContinuous (uniformityC X) V c :=
    IsUniformlyContinuous.comp hφu (isUniformlyContinuous_subspaceVal A)
  have hcinj : Function.Injective c := by
    intro x x' hxx
    have h1 : φ x = φ x' := Subtype.ext hxx
    calc x = g (φ x) := (hgl x).symm
      _ = g (φ x') := by rw [h1]
      _ = x' := hgl x'
  have hcEmb : ∀ V' ∈ uniformityC X, ∃ W ∈ V, ∀ x x' : X, (c x, c x') ∈ W → (x, x') ∈ V' := by
    intro V' hV'
    obtain ⟨Wt, hWt, hWt'⟩ := hgu V' hV'
    obtain ⟨Wv, hWv, hWvt⟩ := hWt
    refine ⟨Wv, hWv, fun x x' hxx => ?_⟩
    have hmem : (φ x, φ x') ∈ Wt := by
      rw [← hWvt]
      exact hxx
    have h2 := hWt' (φ x) (φ x') hmem
    rwa [hgl x, hgl x'] at h2
  have hcE := i8319_isEmbedding hUC hVu hcU hcinj hcEmb
  have hXT : topOfUniformity (uniformityC X) hUC = (inferInstance : TopologicalSpace X) :=
    TopologicalSpace.ext (funext fun G => propext
      ((inducedBy_topOfUniformity hUC G).trans (inducedBy_uniformityC hX G).symm))
  rw [hXT] at hcE
  have hdenseC : @closure Y (topOfUniformity V hVu) (Set.range c) = univ := by
    have hAsub : A ⊆ Set.range c := fun a ha => ⟨g ⟨a, ha⟩, by
      show (φ (g ⟨a, ha⟩)).1 = a
      rw [hgr ⟨a, ha⟩]⟩
    have hdense : @Dense Y (topOfUniformity V hVu) A := (isUniformDense_iff_dense hVu).1 hAd
    apply Set.eq_univ_of_univ_subset
    rw [← @Dense.closure_eq Y (topOfUniformity V hVu) A hdense]
    exact @closure_mono Y (topOfUniformity V hVu) A (Set.range c) hAsub
  -- extension of real functions
  have hext : ∀ f : X → ℝ, Continuous f →
      ∃ k : Y → ℝ, @Continuous Y ℝ (topOfUniformity V hVu) _ k ∧ k ∘ c = f := by
    intro f hfc
    refine ⟨fun y => (eP y ⟨f, hfc⟩).down, ?_, ?_⟩
    · have hcY : @Continuous Y (↥(contRealFuns X) → ULift.{u} ℝ) (topOfUniformity V hVu)
          Pi.topologicalSpace eP :=
        @IsEmbedding.continuous Y (↥(contRealFuns X) → ULift.{u} ℝ) eP (topOfUniformity V hVu)
          Pi.topologicalSpace hEPi
      have hev : Continuous (fun p : ↥(contRealFuns X) → ULift.{u} ℝ => p ⟨f, hfc⟩) :=
        continuous_apply _
      have hdn : Continuous (fun p : ULift.{u} ℝ => p.down) := Homeomorph.ulift.continuous
      have h4 := @Continuous.comp Y (↥(contRealFuns X) → ULift.{u} ℝ) (ULift.{u} ℝ)
        (topOfUniformity V hVu) Pi.topologicalSpace _ _ _ hev hcY
      exact @Continuous.comp Y (ULift.{u} ℝ) ℝ (topOfUniformity V hVu) _ _ _ _ hdn h4
    · funext x
      have h2 : (G (c x)).1 = i8319_F X (g (φ x)) := congrArg Subtype.val (hG (φ x))
      rw [hgl x] at h2
      have h3 : eP (c x) = i8319_F X x := h2
      show (eP (c x) ⟨f, hfc⟩).down = f x
      rw [h3]
      rfl
  exact ⟨hrc, c, hcE, hdenseC, hext⟩

end Engelking
