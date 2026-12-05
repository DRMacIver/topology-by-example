import Engelking.Glossary.Ch8
import Engelking.Ch8.S8_1.I8_1_18
open Set Topology
namespace Engelking

universe u

/-! Helpers for formula (9). A term `|f_i(x) - f_i(y)|` is at most `ρ_{f₁,…,f_k}(x,y)`, and the
maximum is a finite supremum, so all the bounds below reduce to these two facts. -/

private lemma abs_le_fnPseudometric {X : Type u} {k : ℕ} (fs : Fin k → X → ℝ) (i : Fin k) (x y : X) :
    |fs i x - fs i y| ≤ fnPseudometric fs x y :=
  le_ciSup (f := fun j => |fs j x - fs j y|) (Set.finite_range _).bddAbove i

private lemma fnPseudometric_nonneg {X : Type u} {k : ℕ} (fs : Fin k → X → ℝ) (x y : X) :
    0 ≤ fnPseudometric fs x y := by
  show 0 ≤ ⨆ i, |fs i x - fs i y|
  exact Real.iSup_nonneg fun i => abs_nonneg _

private lemma fnPseudometric_le {X : Type u} {k : ℕ} {fs : Fin k → X → ℝ} {x y : X} {a : ℝ}
    (ha : 0 ≤ a) (h : ∀ i, |fs i x - fs i y| ≤ a) : fnPseudometric fs x y ≤ a := by
  show ⨆ i, |fs i x - fs i y| ≤ a
  exact Real.iSup_le h ha

/-- For a single function, formula (9) is just the absolute difference. -/
private lemma fnPseudometric_singleton {X : Type u} (g : X → ℝ) (x y : X) :
    fnPseudometric ![g] x y = |g x - g y| := by
  apply le_antisymm
  · refine fnPseudometric_le (abs_nonneg _) fun i => ?_
    rw [Subsingleton.elim i 0]
    simp
  · simpa using abs_le_fnPseudometric ![g] 0 x y

/-- Formula (9) defines a pseudometric (no hypothesis on the `fs i` is needed). -/
private lemma isPseudometric_fnPseudometric {X : Type u} {k : ℕ} (fs : Fin k → X → ℝ) :
    IsPseudometric (fnPseudometric fs) := by
  refine ⟨fun x => ?_, fun x y => fnPseudometric_nonneg fs x y, fun x y => ?_, fun x y z => ?_⟩
  · exact le_antisymm (fnPseudometric_le le_rfl fun i => by simp) (fnPseudometric_nonneg fs x x)
  · apply le_antisymm
    · exact fnPseudometric_le (fnPseudometric_nonneg fs y x) fun i => by
        rw [abs_sub_comm]; exact abs_le_fnPseudometric fs i y x
    · exact fnPseudometric_le (fnPseudometric_nonneg fs x y) fun i => by
        rw [abs_sub_comm]; exact abs_le_fnPseudometric fs i x y
  · refine fnPseudometric_le (add_nonneg (fnPseudometric_nonneg fs x y)
      (fnPseudometric_nonneg fs y z)) fun i => ?_
    exact (abs_sub_le (fs i x) (fs i y) (fs i z)).trans
      (add_le_add (abs_le_fnPseudometric fs i x y) (abs_le_fnPseudometric fs i y z))

private lemma isPseudometric_of_mem_fnPseudometricFamily {X : Type u} {F : Set (X → ℝ)} :
    ∀ ρ ∈ fnPseudometricFamily F, IsPseudometric ρ := by
  rintro _ ⟨k, fs, -, rfl⟩
  exact isPseudometric_fnPseudometric fs

/-- (UP1) for the families of formula (9): the maximum of two members is again a member, by
concatenating the two finite lists of functions. -/
private lemma up1_fnPseudometricFamily {X : Type u} (F : Set (X → ℝ)) :
    ∀ ρ₁ ∈ fnPseudometricFamily F, ∀ ρ₂ ∈ fnPseudometricFamily F,
      (fun x y => max (ρ₁ x y) (ρ₂ x y)) ∈ fnPseudometricFamily F := by
  rintro _ ⟨k, fs, hfs, rfl⟩ _ ⟨l, gs, hgs, rfl⟩
  refine ⟨k + l, Fin.append fs gs, fun i => ?_, ?_⟩
  · induction i using Fin.addCases with
    | left j => rw [Fin.append_left]; exact hfs j
    | right j => rw [Fin.append_right]; exact hgs j
  · funext x y
    show max (fnPseudometric fs x y) (fnPseudometric gs x y) =
      fnPseudometric (Fin.append fs gs) x y
    apply le_antisymm
    · refine max_le ?_ ?_
      · refine fnPseudometric_le (fnPseudometric_nonneg _ _ _) fun j => ?_
        have h := abs_le_fnPseudometric (Fin.append fs gs) (Fin.castAdd l j) x y
        rwa [Fin.append_left] at h
      · refine fnPseudometric_le (fnPseudometric_nonneg _ _ _) fun j => ?_
        have h := abs_le_fnPseudometric (Fin.append fs gs) (Fin.natAdd k j) x y
        rwa [Fin.append_right] at h
    · refine fnPseudometric_le ((fnPseudometric_nonneg _ _ _).trans (le_max_left _ _)) fun i => ?_
      induction i using Fin.addCases with
      | left j =>
        rw [Fin.append_left]
        exact (abs_le_fnPseudometric fs j x y).trans (le_max_left _ _)
      | right j =>
        rw [Fin.append_right]
        exact (abs_le_fnPseudometric gs j x y).trans (le_max_right _ _)

/-- (UP2) for the families of formula (9), given that `F` separates points. -/
private lemma up2_fnPseudometricFamily {X : Type u} {F : Set (X → ℝ)}
    (hF : ∀ x y : X, x ≠ y → ∃ f ∈ F, f x ≠ f y) :
    ∀ x y : X, x ≠ y → ∃ ρ ∈ fnPseudometricFamily F, 0 < ρ x y := by
  intro x y hxy
  obtain ⟨f, hf, hne⟩ := hF x y hxy
  refine ⟨fnPseudometric ![f], ⟨1, ![f], fun i => ?_, rfl⟩, ?_⟩
  · rw [Subsingleton.elim i 0]
    exact hf
  · rw [fnPseudometric_singleton]
    exact abs_pos.2 (sub_ne_zero.2 hne)

/-- Constant zero functions lie in both `C(X)` and `C*(X)`, so the families are nonempty. -/
private lemma fnPseudometricFamily_nonempty {X : Type u} {F : Set (X → ℝ)}
    (h0 : (fun _ : X => (0 : ℝ)) ∈ F) : (fnPseudometricFamily F).Nonempty :=
  ⟨fnPseudometric ![fun _ : X => (0 : ℝ)], ⟨1, ![fun _ : X => (0 : ℝ)],
    fun i => by rw [Subsingleton.elim i 0]; exact h0, rfl⟩⟩

private lemma zero_mem_contRealFuns {X : Type u} [TopologicalSpace X] :
    (fun _ : X => (0 : ℝ)) ∈ contRealFuns X :=
  continuous_const

private lemma zero_mem_contBoundedRealFuns {X : Type u} [TopologicalSpace X] :
    (fun _ : X => (0 : ℝ)) ∈ contBoundedRealFuns X :=
  ⟨continuous_const, 0, 0, by rintro _ ⟨z, rfl⟩; exact ⟨le_rfl, le_rfl⟩⟩

/-- Tychonoff: a point is separated from a closed set `A ∌ x` by a bounded continuous function with
value `0` at `x` and value `1` on `A`. -/
private lemma exists_cbrf_of_sep {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X) (x : X)
    {A : Set X} (hAc : IsClosed A) (hxA : x ∉ A) :
    ∃ f ∈ contBoundedRealFuns X, f x = 0 ∧ ∀ a ∈ A, f a = 1 := by
  obtain ⟨f, hfc, hfx, hfA⟩ := hX.2 x A hAc hxA
  refine ⟨fun z => (f z : ℝ), ⟨continuous_subtype_val.comp hfc, 0, 1, ?_⟩, ?_, fun a ha => ?_⟩
  · rintro _ ⟨z, rfl⟩
    exact (f z).2
  · simp [hfx]
  · simp [hfA a ha]

/-- Tychonoff: distinct points are separated by a bounded continuous function. -/
private lemma tychonoff_sep {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X) :
    ∀ x y : X, x ≠ y → ∃ f ∈ contBoundedRealFuns X, f x ≠ f y := by
  intro x y hxy
  have hcl : IsClosed ({y} : Set X) := by
    have : T1Space X := hX.1
    exact isClosed_singleton
  obtain ⟨f, hf, hfx, hfA⟩ :=
    exists_cbrf_of_sep hX x hcl (fun h => hxy (mem_singleton_iff.1 h))
  exact ⟨f, hf, by rw [hfx, hfA y rfl]; norm_num⟩

private lemma tychonoff_sep_real {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X) :
    ∀ x y : X, x ≠ y → ∃ f ∈ contRealFuns X, f x ≠ f y := by
  intro x y hxy
  obtain ⟨f, hf, h⟩ := tychonoff_sep hX x y hxy
  exact ⟨f, hf.1, h⟩

/-- Each member of the family of formula (9) built from continuous functions is continuous on
`X × X`: a finite supremum of continuous functions. -/
private lemma continuous_fnPseudometric_prod {X : Type u} [TopologicalSpace X] {k : ℕ}
    {fs : Fin k → X → ℝ} (hfs : ∀ i, Continuous (fs i)) :
    Continuous (fun p : X × X => fnPseudometric fs p.1 p.2) := by
  rcases Nat.eq_zero_or_pos k with rfl | hk
  · have h : (fun p : X × X => fnPseudometric fs p.1 p.2) = fun _ => 0 := by
      funext p
      show (⨆ i : Fin 0, |fs i p.1 - fs i p.2|) = 0
      exact Real.iSup_of_isEmpty _
    rw [h]
    exact continuous_const
  · have : Nonempty (Fin k) := ⟨⟨0, hk⟩⟩
    have hc : ∀ i : Fin k, Continuous (fun p : X × X => |fs i p.1 - fs i p.2|) := fun i =>
      continuous_abs.comp (((hfs i).comp continuous_fst).sub ((hfs i).comp continuous_snd))
    have h : (fun p : X × X => fnPseudometric fs p.1 p.2) =
        fun p => Finset.univ.sup' Finset.univ_nonempty (fun i => |fs i p.1 - fs i p.2|) := by
      funext p
      exact (Finset.sup'_univ_eq_ciSup (fun i => |fs i p.1 - fs i p.2|)).symm
    rw [h]
    apply Continuous.finset_sup'_apply Finset.univ_nonempty
    intro i _
    exact hc i

/-- Engelking 8.1.19. For a Tychonoff space `X` and any finite sequence `f₁, …, f_k` of continuous
real-valued functions, the function `ρ_{f₁,…,f_k}` of formula (9) is a pseudometric on `X`. -/
theorem isPseudometric_fnPseudometric_of_contRealFuns {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) {k : ℕ} (fs : Fin k → X → ℝ) (hfs : ∀ i, fs i ∈ contRealFuns X) :
    IsPseudometric (fnPseudometric fs) := by
  have _hX := hX
  have _hfs := hfs
  exact isPseudometric_fnPseudometric fs

/-- Engelking 8.1.19. The family `𝒫` of pseudometrics `ρ_{f₁,…,f_k}` with `f_i ∈ C(X)` on a Tychonoff
space has properties (UP1) and (UP2). -/
theorem isUniformPseudometricFamily_contRealFuns {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) :
    IsUniformPseudometricFamily (fnPseudometricFamily (contRealFuns X)) :=
  ⟨up1_fnPseudometricFamily _, up2_fnPseudometricFamily (tychonoff_sep_real hX)⟩

/-- Engelking 8.1.19. The family `𝒫*` of pseudometrics `ρ_{f₁,…,f_k}` with `f_i ∈ C*(X)` on a Tychonoff
space has properties (UP1) and (UP2). -/
theorem isUniformPseudometricFamily_contBoundedRealFuns {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) :
    IsUniformPseudometricFamily (fnPseudometricFamily (contBoundedRealFuns X)) :=
  ⟨up1_fnPseudometricFamily _, up2_fnPseudometricFamily (tychonoff_sep hX)⟩

/-- Engelking 8.1.19. The family `𝒫*` is a subfamily of `𝒫`. -/
theorem fnPseudometricFamily_contBoundedRealFuns_subset {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) :
    fnPseudometricFamily (contBoundedRealFuns X) ⊆ fnPseudometricFamily (contRealFuns X) := by
  have _hX := hX
  rintro ρ ⟨k, fs, hfs, rfl⟩
  exact ⟨k, fs, fun i => (hfs i).1, rfl⟩

/-- Engelking 8.1.19. Every pseudometric in `𝒫` is a continuous function from `X × X` to the reals. -/
theorem continuous_of_mem_fnPseudometricFamily_contRealFuns {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) {ρ : X → X → ℝ} (hρ : ρ ∈ fnPseudometricFamily (contRealFuns X)) :
    Continuous (fun p : X × X => ρ p.1 p.2) := by
  have _hX := hX
  obtain ⟨k, fs, hfs, rfl⟩ := hρ
  exact continuous_fnPseudometric_prod (fun i => hfs i)

/-- Engelking 8.1.19. For a Tychonoff space `X`, a point `x` and a nonempty closed set `A` with `x ∉ A`,
there is a bounded continuous real function `f` with `f(x) = 0` and `f(A) ⊆ {1}`. -/
theorem exists_contBoundedRealFun_of_not_mem_closed {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) (x : X) {A : Set X} (hA : A.Nonempty) (hAc : IsClosed A) (hxA : x ∉ A) :
    ∃ f ∈ contBoundedRealFuns X, f x = 0 ∧ ∀ a ∈ A, f a = 1 := by
  have _hA := hA
  exact exists_cbrf_of_sep hX x hAc hxA

/-- Engelking 8.1.19. For a bounded continuous `f` with `f(x) = 0` and `f(A) ⊆ {1}` on a nonempty set `A`,
the infimum of the values of `ρ_f(x, a)` over `a ∈ A` equals `1`. -/
theorem sInf_fnPseudometric_image_eq_one {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) (x : X) {A : Set X} (hA : A.Nonempty) {f : X → ℝ}
    (hf : f ∈ contBoundedRealFuns X) (hfx : f x = 0) (hfA : ∀ a ∈ A, f a = 1) :
    sInf ((fun a => fnPseudometric ![f] x a) '' A) = 1 := by
  have _hX := hX
  have _hf := hf
  obtain ⟨a₀, ha₀⟩ := hA
  have hval : ∀ a ∈ A, fnPseudometric ![f] x a = 1 := by
    intro a ha
    rw [fnPseudometric_singleton, hfx, hfA a ha]
    norm_num
  have himg : (fun a => fnPseudometric ![f] x a) '' A = {1} :=
    Set.eq_singleton_iff_unique_mem.2
      ⟨⟨a₀, ha₀, hval a₀ ha₀⟩, by rintro _ ⟨a, ha, rfl⟩; exact hval a ha⟩
  rw [himg, csInf_singleton]

/-- Engelking 8.1.19. The uniformity `𝒞` generated by `𝒫` is a uniformity on the Tychonoff space `X`. -/
theorem isUniformity_uniformityC {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X) :
    IsUniformity (uniformityC X) :=
  isUniformity_uniformityOfPseudometrics (fnPseudometricFamily (contRealFuns X))
    (isUniformPseudometricFamily_contRealFuns hX) isPseudometric_of_mem_fnPseudometricFamily
    (fnPseudometricFamily_nonempty zero_mem_contRealFuns)

/-- Engelking 8.1.19. The uniformity `𝒞*` generated by `𝒫*` is a uniformity on the Tychonoff space `X`. -/
theorem isUniformity_uniformityCStar {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X) :
    IsUniformity (uniformityCStar X) :=
  isUniformity_uniformityOfPseudometrics (fnPseudometricFamily (contBoundedRealFuns X))
    (isUniformPseudometricFamily_contBoundedRealFuns hX) isPseudometric_of_mem_fnPseudometricFamily
    (fnPseudometricFamily_nonempty zero_mem_contBoundedRealFuns)

/-- Engelking 8.1.19. The topology induced by the uniformity `𝒞` is the original topology of the
Tychonoff space `X`. -/
theorem inducedBy_uniformityC {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X) :
    InducedBy (uniformityC X) inferInstance := by
  have hsep : ∀ (x : X) (A : Set X), A.Nonempty → IsClosed A → x ∉ A →
      ∃ ρ ∈ fnPseudometricFamily (contRealFuns X), 0 < sInf ((fun a => ρ x a) '' A) := by
    intro x A hA hAc hxA
    obtain ⟨f, hf, hfx, hfA⟩ := exists_cbrf_of_sep hX x hAc hxA
    refine ⟨fnPseudometric ![f], ⟨1, ![f], fun i => ?_, rfl⟩, ?_⟩
    · rw [Subsingleton.elim i 0]
      exact hf.1
    · rw [sInf_fnPseudometric_image_eq_one hX x hA hf hfx hfA]
      norm_num
  exact (isUniformityOnSpace_uniformityOfPseudometrics (fnPseudometricFamily (contRealFuns X))
    (isUniformPseudometricFamily_contRealFuns hX) isPseudometric_of_mem_fnPseudometricFamily
    (fnPseudometricFamily_nonempty zero_mem_contRealFuns)
    (fun ρ hρ => continuous_of_mem_fnPseudometricFamily_contRealFuns hX hρ) hsep).2

/-- Engelking 8.1.19. The topology induced by the uniformity `𝒞*` is the original topology of the
Tychonoff space `X`. -/
theorem inducedBy_uniformityCStar {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X) :
    InducedBy (uniformityCStar X) inferInstance := by
  have hsep : ∀ (x : X) (A : Set X), A.Nonempty → IsClosed A → x ∉ A →
      ∃ ρ ∈ fnPseudometricFamily (contBoundedRealFuns X),
        0 < sInf ((fun a => ρ x a) '' A) := by
    intro x A hA hAc hxA
    obtain ⟨f, hf, hfx, hfA⟩ := exists_cbrf_of_sep hX x hAc hxA
    refine ⟨fnPseudometric ![f], ⟨1, ![f], fun i => ?_, rfl⟩, ?_⟩
    · rw [Subsingleton.elim i 0]
      exact hf
    · rw [sInf_fnPseudometric_image_eq_one hX x hA hf hfx hfA]
      norm_num
  exact (isUniformityOnSpace_uniformityOfPseudometrics (fnPseudometricFamily (contBoundedRealFuns X))
    (isUniformPseudometricFamily_contBoundedRealFuns hX) isPseudometric_of_mem_fnPseudometricFamily
    (fnPseudometricFamily_nonempty zero_mem_contBoundedRealFuns)
    (fun ρ hρ => continuous_of_mem_fnPseudometricFamily_contRealFuns hX
      (fnPseudometricFamily_contBoundedRealFuns_subset hX hρ)) hsep).2

end Engelking
