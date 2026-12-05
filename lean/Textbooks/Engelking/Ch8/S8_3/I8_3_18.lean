import Engelking.Glossary.Ch8
import Engelking.Ch8.S8_1.I8_1_19
import Engelking.Ch8.S8_3.I8_3_4
import Engelking.Ch8.S8_3.I8_3_10
import Engelking.Ch8.S8_3.I8_3_16
open Set Topology
namespace Engelking

universe u

/-- Auxiliary: a topology induced by a uniformity is the topology of that uniformity (determined by its open sets). -/
private theorem topology_eq_of_inducedBy_aux {X : Type u} {U : Set (Set (X × X))} (hU : IsUniformity U)
    {T : TopologicalSpace X} (hT : InducedBy U T) : T = topOfUniformity U hU :=
  TopologicalSpace.ext_iff.2 fun G => (hT G).trans (isOpen_topOfUniformity_iff hU).symm

/-- Auxiliary: a bounded continuous real function is uniformly continuous for the uniformity `𝒞*`, since
`|g(x) - g(y)|` is one of the pseudometrics `ρ_{f}` with `f ∈ C*(X)`. -/
private theorem uniformContinuous_of_bounded_aux {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X)
    (g : X → ℝ) (hg : Continuous g) (hb : IsBoundedFunction g) :
    @UniformContinuous X ℝ (isUniformity_uniformityCStar hX).uniformSpace _ g := by
  have hU := isUniformity_uniformityCStar hX
  refine (@uniformContinuous_def X ℝ (isUniformity_uniformityCStar hX).uniformSpace _ g).2 ?_
  intro r hr
  obtain ⟨ε, hε, hεr⟩ := Metric.mem_uniformity_dist.1 hr
  obtain ⟨n, hn⟩ := pow_unbounded_of_one_lt (1 / ε) (one_lt_two : (1 : ℝ) < 2)
  set ρ : X → X → ℝ := fnPseudometric (fun _ : Fin 1 => g) with hρdef
  have hρ : ∀ a b, ρ a b = |g a - g b| := fun a b => by simp [hρdef, fnPseudometric]
  have hsmall : 1 / (2 : ℝ) ^ (n + 1) < ε := by
    have hpos : (0 : ℝ) < 2 ^ (n + 1) := by positivity
    rw [div_lt_iff₀ hpos]
    rw [div_lt_iff₀ hε] at hn
    rw [pow_succ]
    nlinarith
  have hdiag : IsDiagEntourage (pseudoEntourage ρ (n + 1)) := by
    refine ⟨?_, ?_⟩
    · rintro ⟨x, y⟩ hp
      simp only [SetRel.id, Set.mem_ofPred_eq] at hp
      subst hp
      show ρ x x < 1 / (2 : ℝ) ^ (n + 1)
      rw [hρ, sub_self, abs_zero]
      positivity
    · ext ⟨a, b⟩
      simp [SetRel.inv, pseudoEntourage, hρ, abs_sub_comm]
  have hρmem : ρ ∈ fnPseudometricFamily (contBoundedRealFuns X) :=
    show ∃ k : ℕ, ∃ fs : Fin k → X → ℝ, (∀ i, fs i ∈ contBoundedRealFuns X) ∧ ρ = fnPseudometric fs from
      ⟨1, fun _ => g, fun _ => (And.intro hg hb : Continuous g ∧ IsBoundedFunction g), rfl⟩
  have hWU : pseudoEntourage ρ (n + 1) ∈ uniformityCStar X :=
    (show IsDiagEntourage (pseudoEntourage ρ (n + 1)) ∧
        ∃ σ ∈ fnPseudometricFamily (contBoundedRealFuns X), ∃ i : ℕ, 1 ≤ i ∧
          IsDiagEntourage (pseudoEntourage σ i) ∧ pseudoEntourage σ i ⊆ pseudoEntourage ρ (n + 1) from
      ⟨hdiag, ρ, hρmem, n + 1, by omega, hdiag, subset_rfl⟩)
  refine (hU.mem_filter_iff).2 ⟨_, hWU, ?_⟩
  rintro ⟨x, y⟩ hp
  have hp' : ρ x y < 1 / (2 : ℝ) ^ (n + 1) := hp
  rw [hρ] at hp'
  show (g x, g y) ∈ r
  apply hεr
  rw [Real.dist_eq]
  linarith

/-- Auxiliary: every bounded continuous real function on `X` extends continuously to the completion `Y`. -/
private theorem exists_extension_bounded_aux {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X)
    {Y : Type u} {V : Set (Set (Y × Y))} (hV : IsUniformity V) (A : Set Y) (hA : IsUniformDense V A)
    (f : X → A) (hf : IsUniformIsomorphism (uniformityCStar X) (subspaceUniformity V A) f)
    (g : X → ℝ) (hg : Continuous g) (hb : IsBoundedFunction g) :
    ∃ H : Y → ℝ, @Continuous Y ℝ (topOfUniformity V hV) _ H ∧ ∀ x, H (f x : Y) = g x := by
  have hf' := hf
  obtain ⟨g0, hgl, hgr, -, hg0⟩ := hf'
  let : UniformSpace Y := hV.uniformSpace
  let : UniformSpace X := (isUniformity_uniformityCStar hX).uniformSpace
  let : UniformSpace A := @instUniformSpaceSubtype Y (fun y => y ∈ A) hV.uniformSpace
  have hUA := isUniformity_subspaceUniformity hV A
  have hUAeq : hUA.uniformSpace = @instUniformSpaceSubtype Y (fun y => y ∈ A) hV.uniformSpace :=
    UniformSpace.ext (hUA.uniformity_eq.trans (uniformity_subspaceUniformity_eq hV A).symm)
  have hg0U : @UniformContinuous A X (@instUniformSpaceSubtype Y (fun y => y ∈ A) hV.uniformSpace)
      (isUniformity_uniformityCStar hX).uniformSpace g0 := by
    rw [← hUAeq]
    exact (isUniformlyContinuous_iff hUA (isUniformity_uniformityCStar hX)).1 hg0
  have hgU := uniformContinuous_of_bounded_aux hX g hg hb
  have hφ := hgU.comp hg0U
  have hdA : Dense A := (isUniformDense_iff_dense hV).1 hA
  refine ⟨hdA.extend (g ∘ g0), (hdA.uniformContinuous_extend hφ).continuous, fun x => ?_⟩
  rw [hdA.extend_of_ind hφ (f x)]
  exact congrArg g (hgl x)

/-- Auxiliary: for a completion `f : (X, 𝒞*) → (A, 𝒱_A)` (with `A` dense), the map `x ↦ f x` is a continuous embedding
of the topology of `X` into the topology of `Y`, with dense range. -/
private theorem completion_map_aux {X : Type u} {Y : Type u} {U : Set (Set (X × X))}
    {V : Set (Set (Y × Y))} (hU : IsUniformity U) (hV : IsUniformity V)
    {T : TopologicalSpace X} (hT : InducedBy U T)
    {T' : TopologicalSpace Y} (hT' : InducedBy V T') (A : Set Y) (hA : IsUniformDense V A)
    (f : X → A) (hf : IsUniformIsomorphism U (subspaceUniformity V A) f) :
    @Continuous X Y T T' (fun x => (f x : Y)) ∧ @IsEmbedding X Y T T' (fun x => (f x : Y)) ∧
      @Dense Y T' (Set.range (fun x => (f x : Y))) := by
  obtain rfl : T = topOfUniformity U hU := topology_eq_of_inducedBy_aux hU hT
  obtain rfl : T' = topOfUniformity V hV := topology_eq_of_inducedBy_aux hV hT'
  have hf' := hf
  obtain ⟨g0, hgl, hgr, hf1, hg0⟩ := hf'
  let : UniformSpace X := hU.uniformSpace
  let : UniformSpace A := @instUniformSpaceSubtype Y (fun y => y ∈ A) hV.uniformSpace
  have hUA := isUniformity_subspaceUniformity hV A
  have hUAeq : hUA.uniformSpace = @instUniformSpaceSubtype Y (fun y => y ∈ A) hV.uniformSpace :=
    UniformSpace.ext (hUA.uniformity_eq.trans (uniformity_subspaceUniformity_eq hV A).symm)
  have hcont : @Continuous X Y (topOfUniformity U hU) (topOfUniformity V hV) (fun x => (f x : Y)) :=
    (hf1.comp (isUniformlyContinuous_subspaceVal A)).continuous
      (inducedBy_topOfUniformity hU) (inducedBy_topOfUniformity hV)
  have hg0U : @UniformContinuous A X (@instUniformSpaceSubtype Y (fun y => y ∈ A) hV.uniformSpace)
      hU.uniformSpace g0 := by
    rw [← hUAeq]
    exact (isUniformlyContinuous_iff hUA hU).1 hg0
  let : TopologicalSpace Y := topOfUniformity V hV
  let : TopologicalSpace X := topOfUniformity U hU
  have hg0c : @Continuous A X inferInstance (topOfUniformity U hU) g0 := hg0U.continuous
  have hfc : @Continuous X A (topOfUniformity U hU) inferInstance f :=
    continuous_induced_rng.2 hcont
  have hemb : @IsEmbedding X A (topOfUniformity U hU) inferInstance f :=
    Function.LeftInverse.isEmbedding hgl hg0c hfc
  refine ⟨hcont, IsEmbedding.subtypeVal.comp hemb, ?_⟩
  have hrange : Set.range (fun x => (f x : Y)) = A := by
    ext y
    constructor
    · rintro ⟨x, rfl⟩
      exact (f x).2
    · intro hy
      refine ⟨g0 ⟨y, hy⟩, ?_⟩
      exact congrArg Subtype.val (hgr ⟨y, hy⟩)
  rw [hrange]
  exact (isUniformDense_iff_dense hV).1 hA

/-- Engelking 8.3.18 (via 8.3.4). For a Tychonoff space `X`, the uniformity `𝒞*` on `X` is totally bounded. -/
theorem isTotallyBoundedUniform_uniformityCStar' {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X) :
    IsTotallyBoundedUniform (uniformityCStar X) :=
  isTotallyBoundedUniform_uniformityCStar hX

/-- Engelking 8.3.18. For a Tychonoff space `X`, the completion of `(X, 𝒞*)` is a compact uniform space. -/
theorem isCompactUniform_completion_uniformityCStar {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X)
    {Y : Type u} (V : Set (Set (Y × Y))) (hc : IsUniformCompletion (uniformityCStar X) V) :
    IsCompactUniform V := by
  have hU := isUniformity_uniformityCStar hX
  have hV := hc.2.1
  let : UniformSpace X := hU.uniformSpace
  let : UniformSpace Y := hV.uniformSpace
  obtain ⟨A, hAd, f, hf⟩ := hc.2.2.2
  obtain ⟨-, -, hdens⟩ := completion_map_aux hU hV (inducedBy_uniformityCStar hX)
    (inducedBy_topOfUniformity hV) A hAd f hf
  have hcU : IsUniformlyContinuous (uniformityCStar X) V (fun x => (f x : Y)) := by
    have hf' := hf
    obtain ⟨-, -, -, hf1, -⟩ := hf'
    exact hf1.comp (isUniformlyContinuous_subspaceVal A)
  have hcUC := (isUniformlyContinuous_iff hU hV).1 hcU
  have htbX := (isTotallyBoundedUniform_iff hU).1 (isTotallyBoundedUniform_uniformityCStar' hX)
  have htbc := htbX.image hcUC
  have hdens' : Dense (Set.range (fun x => (f x : Y))) := hdens
  have htbY : TotallyBounded (univ : Set Y) := by
    have h := htbc.closure
    rw [Set.image_univ, hdens'.closure_eq] at h
    exact h
  rw [isCompactUniform_iff_isTotallyBoundedUniform_and_isCompleteUniform V hV]
  exact ⟨(isTotallyBoundedUniform_iff hV).2 htbY, hc.2.2.1⟩

/-- Engelking 8.3.18. For a Tychonoff space `X`, the completion `X̃` of `(X, 𝒞*)`, with the topology induced
by its uniformity, is a compact Hausdorff space in which (an image of) `X` is embedded as a dense subspace. -/
theorem completion_uniformityCStar_isCompactification {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X)
    {Y : Type u} (V : Set (Set (Y × Y))) (T : TopologicalSpace Y)
    (hc : IsUniformCompletion (uniformityCStar X) V) (hT : InducedBy V T) :
    @CompactSpace Y T ∧ @T2Space Y T ∧
      ∃ c : X → Y, @IsEmbedding X Y _ T c ∧ @Dense Y T (Set.range c) := by
  have hU := isUniformity_uniformityCStar hX
  have hV := hc.2.1
  obtain rfl : T = topOfUniformity V hV := topology_eq_of_inducedBy_aux hV hT
  obtain ⟨A, hAd, f, hf⟩ := hc.2.2.2
  obtain ⟨-, hemb, hdens⟩ := completion_map_aux hU hV (inducedBy_uniformityCStar hX)
    (inducedBy_topOfUniformity hV) A hAd f hf
  have hcpt : @CompactSpace Y (topOfUniformity V hV) :=
    (isCompactUniform_iff_compactSpace hV).1 (isCompactUniform_completion_uniformityCStar hX V hc)
  have ht2 : @T2Space Y (topOfUniformity V hV) := by
    let : UniformSpace Y := hV.uniformSpace
    have : T0Space Y := @T1Space.t0Space Y _ (topOfUniformity_t1 V hV)
    exact inferInstance
  exact ⟨hcpt, ht2, fun x => (f x : Y), hemb, hdens⟩

/-- Engelking 8.3.18. For a Tychonoff space `X`, the completion `X̃` of `(X, 𝒞*)` is the Čech–Stone
compactification `βX`: there is a dense subset `A` of `X̃` and a uniform isomorphism `f` of `(X, 𝒞*)` onto
`(A, 𝒱_A)`, and a homeomorphism `h` of `X̃` onto `βX` which, composed with `f`, gives the canonical embedding
of `X` into `βX`. -/
theorem completion_uniformityCStar_isCechStone {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X)
    {Y : Type u} (V : Set (Set (Y × Y))) (T : TopologicalSpace Y)
    (hc : IsUniformCompletion (uniformityCStar X) V) (hT : InducedBy V T) :
    ∃ A : Set Y, IsUniformDense V A ∧
      ∃ f : X → A, IsUniformIsomorphism (uniformityCStar X) (subspaceUniformity V A) f ∧
        ∃ h : @Homeomorph Y (betaCompactification X hX).Y T (betaCompactification X hX).top,
          ∀ x : X, h (f x).1 = (betaCompactification X hX).c x := by
  have hU := isUniformity_uniformityCStar hX
  have hV := hc.2.1
  obtain rfl : T = topOfUniformity V hV := topology_eq_of_inducedBy_aux hV hT
  obtain ⟨A, hAd, f, hf⟩ := hc.2.2.2
  obtain ⟨hFc, -, hdens⟩ := completion_map_aux hU hV (inducedBy_uniformityCStar hX)
    (inducedBy_topOfUniformity hV) A hAd f hf
  have hcpt : @CompactSpace Y (topOfUniformity V hV) :=
    (isCompactUniform_iff_compactSpace hV).1 (isCompactUniform_completion_uniformityCStar hX V hc)
  have ht2 : @T2Space Y (topOfUniformity V hV) := by
    let : UniformSpace Y := hV.uniformSpace
    have : T0Space Y := @T1Space.t0Space Y _ (topOfUniformity_t1 V hV)
    exact inferInstance
  let : TopologicalSpace Y := topOfUniformity V hV
  have : T2Space Y := ht2
  have : CompactSpace Y := hcpt
  obtain ⟨ψ, hψ, hψu⟩ : ∃ ψ : StoneCech X → Y, Continuous ψ ∧
      ψ ∘ stoneCechUnit = (fun x => (f x : Y)) :=
    ⟨stoneCechExtend hFc, continuous_stoneCechExtend hFc, stoneCechExtend_extends hFc⟩
  -- `ψ` is injective: separate two points of `βX` by a continuous function and use the extension of
  -- bounded functions to `X̃`.
  have hinj : Function.Injective ψ := by
    intro p q hpq
    by_contra hne
    obtain ⟨F, hF0, hF1, hFI⟩ := exists_continuous_zero_one_of_isClosed
      (isClosed_singleton (x := p)) (isClosed_singleton (x := q)) (Set.disjoint_singleton.2 hne)
    have hgc : Continuous (fun x => F (stoneCechUnit x)) := F.continuous.comp continuous_stoneCechUnit
    have hgb : IsBoundedFunction (fun x => F (stoneCechUnit x)) := by
      unfold IsBoundedFunction IsBoundedReal
      exact ⟨0, 1, by rintro _ ⟨x, rfl⟩; exact hFI _⟩
    obtain ⟨H, hH, hHg⟩ := exists_extension_bounded_aux hX hV A hAd f hf
      (fun x => F (stoneCechUnit x)) hgc hgb
    have heq : H ∘ ψ = fun y => F y := by
      refine Continuous.ext_on (s := Set.range (stoneCechUnit : X → StoneCech X))
        denseRange_stoneCechUnit (hH.comp hψ) F.continuous ?_
      rintro _ ⟨x, rfl⟩
      show H (ψ (stoneCechUnit x)) = F (stoneCechUnit x)
      rw [show ψ (stoneCechUnit x) = (f x : Y) from congrFun hψu x]
      exact hHg x
    have hp : H (ψ p) = F p := congrFun heq p
    have hq : H (ψ q) = F q := congrFun heq q
    rw [hpq] at hp
    have h0 : F p = 0 := hF0 rfl
    have h1 : F q = 1 := hF1 rfl
    linarith
  -- `ψ` is surjective: its range is compact, hence closed, and contains the dense set `f(X)`.
  have hsurj : Function.Surjective ψ := by
    have hsub : Set.range (fun x => (f x : Y)) ⊆ Set.range ψ := by
      rintro _ ⟨x, rfl⟩
      exact ⟨stoneCechUnit x, congrFun hψu x⟩
    have hdR : Dense (Set.range ψ) := hdens.mono hsub
    have hclosed : IsClosed (Set.range ψ) := (isCompact_range hψ).isClosed
    have huniv : Set.range ψ = univ := by
      have := hclosed.closure_eq
      rw [hdR.closure_eq] at this
      exact this.symm
    intro y
    have : y ∈ Set.range ψ := by rw [huniv]; trivial
    exact this
  have hbij : Function.Bijective ψ := ⟨hinj, hsurj⟩
  let e : StoneCech X ≃ₜ Y :=
    Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective ψ hbij) hψ
  refine ⟨A, hAd, f, hf, e.symm, fun x => ?_⟩
  show e.symm (f x : Y) = stoneCechUnit x
  exact (e.symm_apply_eq).2 (congrFun hψu x).symm

end Engelking
