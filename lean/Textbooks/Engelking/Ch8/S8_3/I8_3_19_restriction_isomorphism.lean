import Engelking.Glossary.Ch8
import Engelking.Ch8.S8_3.I8_3_19
open Set Topology
namespace Engelking

universe u

/-- LOCAL DEF (auxiliary for 8.3.19). The diagonal map `x ↦ (f x)_{f ∈ C(X)}` of the family `C(X)` of
continuous real-valued functions, taken as a point of the Cartesian product `∏_{f ∈ C(X)} ℝ`. -/
def diagContMap (X : Type u) [TopologicalSpace X] : X → (∀ _ : ↥(contRealFuns X), ℝ) :=
  fun x f => f.1 x

/-- A set which is `-V = V` and contains the diagonal is an entourage of the diagonal (auxiliary). -/
private theorem ri_isDiag_of_symm {T : Type*} {E : Set (T × T)} (h0 : ∀ a, (a, a) ∈ E)
    (hs : ∀ a b, (a, b) ∈ E → (b, a) ∈ E) : IsDiagEntourage E := by
  refine ⟨fun p hp => ?_, ?_⟩
  · obtain ⟨a, b⟩ := p
    have hab : a = b := hp
    subst hab
    exact h0 a
  · exact Set.ext fun p => ⟨hs p.2 p.1, hs p.1 p.2⟩

/-- The entourages `{(x,y) : ρ(x,y) < 1/2^i}` of a symmetric pseudometric are entourages of the diagonal. -/
private theorem ri_pe_isDiag {X : Type u} (ρ : X → X → ℝ) (hs : ∀ x y, ρ x y = ρ y x)
    (h0 : ∀ x, ρ x x = 0) (i : ℕ) : IsDiagEntourage (pseudoEntourage ρ i) := by
  refine ri_isDiag_of_symm (fun a => ?_) (fun a b h => ?_)
  · show ρ a a < 1 / (2 : ℝ) ^ i
    rw [h0]
    positivity
  · show ρ b a < 1 / (2 : ℝ) ^ i
    rw [hs]
    exact h

private theorem ri_fn_symm {X : Type u} {k : ℕ} (fs : Fin k → X → ℝ) (x y : X) :
    fnPseudometric fs x y = fnPseudometric fs y x := by
  simp only [fnPseudometric, abs_sub_comm]

private theorem ri_fn_self {X : Type u} {k : ℕ} (fs : Fin k → X → ℝ) (x : X) :
    fnPseudometric fs x x = 0 := by
  simp [fnPseudometric]

private theorem ri_le_fn {X : Type u} {k : ℕ} (fs : Fin k → X → ℝ) (x x' : X) (i : Fin k) :
    |fs i x - fs i x'| ≤ fnPseudometric fs x x' :=
  le_ciSup (Set.finite_range (fun i => |fs i x - fs i x'|)).bddAbove i

/-- The basic entourages of `𝒞(X)` built from finitely many functions are in `uniformityC X`. -/
private theorem ri_mem_uniformityC {X : Type u} [TopologicalSpace X] {k : ℕ} (fs : Fin k → X → ℝ)
    (hfs : ∀ i, fs i ∈ contRealFuns X) (N : ℕ) (hN : 1 ≤ N) :
    pseudoEntourage (fnPseudometric fs) N ∈ uniformityC X :=
  ⟨ri_pe_isDiag _ (ri_fn_symm fs) (ri_fn_self fs) N, fnPseudometric fs, ⟨_, fs, hfs, rfl⟩, N, hN,
    ri_pe_isDiag _ (ri_fn_symm fs) (ri_fn_self fs) N, subset_rfl⟩

/-- Any finite family of elements of `C(X)` is enumerated by a finite sequence of functions. -/
private theorem ri_enum_finset {X : Type u} [TopologicalSpace X]
    (F : Finset ↥(contRealFuns X)) :
    ∃ (k : ℕ) (fs : Fin k → X → ℝ), (∀ i, fs i ∈ contRealFuns X) ∧ ∀ s ∈ F, ∃ i, fs i = s.1 :=
  ⟨Fintype.card ↥F, fun i => ((Fintype.equivFin ↥F).symm i).1.1,
    fun i => ((Fintype.equivFin ↥F).symm i).1.2,
    fun s hs => ⟨Fintype.equivFin ↥F ⟨s, hs⟩, by simp⟩⟩

/-- Every member of the product uniformity contains a cylinder over a finite set of coordinates with
a uniform bound, which yields the forward uniform continuity of `F`. -/
private theorem ri_cyl_bound {X : Type u} [TopologicalSpace X]
    (V0 : Set ((∀ _ : ↥(contRealFuns X), ℝ) × (∀ _ : ↥(contRealFuns X), ℝ)))
    (hV0 : V0 ∈ productUniformity (Z := fun _ : ↥(contRealFuns X) => ℝ)
      (fun _ => metricUniformity (fun a b : ℝ => dist a b))) :
    ∃ (F : Finset ↥(contRealFuns X)) (N : ℕ), 1 ≤ N ∧
      ∀ x x' : X, (∀ s ∈ F, |s.1 x - s.1 x'| < 1 / (2 : ℝ) ^ N) →
        (diagContMap X x, diagContMap X x') ∈ V0 := by
  obtain ⟨_, B, hB, hBV⟩ := hV0
  obtain ⟨F, W, hW, rfl⟩ := hB
  have key : ∀ s, ∃ i : ℕ, 1 ≤ i ∧ pseudoEntourage (fun a b : ℝ => dist a b) i ⊆ W s := by
    intro s
    obtain ⟨_, ρ, hρ, i, hi, _, hsub⟩ := hW s
    rw [Set.mem_singleton_iff] at hρ
    subst hρ
    exact ⟨i, hi, hsub⟩
  choose m _ hmsub using key
  refine ⟨F, F.sup m + 1, by omega, fun x x' hx => hBV ?_⟩
  intro s hs
  refine hmsub s ?_
  show dist (s.1 x) (s.1 x') < 1 / (2 : ℝ) ^ (m s)
  have h1 := hx s hs
  have h2 : m s ≤ F.sup m := Finset.le_sup hs
  have h3 : 1 / (2 : ℝ) ^ (F.sup m + 1) ≤ 1 / (2 : ℝ) ^ (m s) :=
    one_div_le_one_div_of_le (by positivity) (pow_le_pow_right₀ (by norm_num) (by omega))
  rw [Real.dist_eq]
  exact lt_of_lt_of_le h1 h3

/-- Forward direction: `F` is uniformly continuous from `(X, 𝒞)` to the subspace. -/
private theorem ri_fwd {X : Type u} [TopologicalSpace X] :
    IsUniformlyContinuous (uniformityC X)
      (subspaceUniformity
        (productUniformity (Z := fun _ : ↥(contRealFuns X) => ℝ)
          (fun _ => metricUniformity (fun a b : ℝ => dist a b)))
        (Set.range (diagContMap X)))
      (Set.rangeFactorization (diagContMap X)) := by
  intro W hW
  obtain ⟨V0, hV0, rfl⟩ := hW
  obtain ⟨F, N, hN, hF⟩ := ri_cyl_bound V0 hV0
  obtain ⟨k, fs, hfs, hcov⟩ := ri_enum_finset F
  refine ⟨pseudoEntourage (fnPseudometric fs) N, ri_mem_uniformityC fs hfs N hN, fun x x' hxx => ?_⟩
  show (diagContMap X x, diagContMap X x') ∈ V0
  have hxx' : fnPseudometric fs x x' < 1 / (2 : ℝ) ^ N := hxx
  apply hF x x'
  intro s hs
  obtain ⟨i, hi⟩ := hcov s hs
  rw [← hi]
  exact lt_of_le_of_lt (ri_le_fn fs x x' i) hxx'

/-- Backward direction: the inverse of `F` is uniformly continuous from the subspace to `(X, 𝒞)`. -/
private theorem ri_bwd {X : Type u} [TopologicalSpace X] :
    IsUniformlyContinuous
      (subspaceUniformity
        (productUniformity (Z := fun _ : ↥(contRealFuns X) => ℝ)
          (fun _ => metricUniformity (fun a b : ℝ => dist a b)))
        (Set.range (diagContMap X)))
      (uniformityC X)
      (Set.rangeSplitting (diagContMap X)) := by
  classical
  intro W hW
  obtain ⟨_, ρ, hρ, j, hj, _, hsub⟩ := hW
  obtain ⟨k, fs, hfs, rfl⟩ := hρ
  obtain ⟨F, hFmem⟩ : ∃ F : Finset ↥(contRealFuns X), ∀ i, (⟨fs i, hfs i⟩ : ↥(contRealFuns X)) ∈ F :=
    ⟨Finset.univ.image (fun i => (⟨fs i, hfs i⟩ : ↥(contRealFuns X))),
      fun i => Finset.mem_image_of_mem _ (Finset.mem_univ i)⟩
  obtain ⟨V0, hV0def⟩ : ∃ V0 : Set ((∀ _ : ↥(contRealFuns X), ℝ) × (∀ _ : ↥(contRealFuns X), ℝ)),
      ∀ p, p ∈ V0 ↔ ∀ s ∈ F, (p.1 s, p.2 s) ∈ pseudoEntourage (fun a b : ℝ => dist a b) (j + 1) :=
    ⟨{p | ∀ s ∈ F, (p.1 s, p.2 s) ∈ pseudoEntourage (fun a b : ℝ => dist a b) (j + 1)},
      fun p => Iff.rfl⟩
  have hmet : pseudoEntourage (fun a b : ℝ => dist a b) (j + 1) ∈
      metricUniformity (fun a b : ℝ => dist a b) :=
    ⟨ri_pe_isDiag _ (fun x y => dist_comm x y) (fun x => dist_self x) (j + 1),
      fun a b : ℝ => dist a b, Set.mem_singleton _, j + 1, by omega,
      ri_pe_isDiag _ (fun x y => dist_comm x y) (fun x => dist_self x) (j + 1), subset_rfl⟩
  have hV0 : V0 ∈ productUniformity (Z := fun _ : ↥(contRealFuns X) => ℝ)
      (fun _ => metricUniformity (fun a b : ℝ => dist a b)) := by
    have hdiag : IsDiagEntourage V0 := by
      refine ri_isDiag_of_symm (fun a => (hV0def _).2 fun s _ => ?_) (fun a b h => (hV0def _).2 fun s hs => ?_)
      · show dist (a s) (a s) < 1 / (2 : ℝ) ^ (j + 1)
        rw [dist_self]
        positivity
      · have := (hV0def _).1 h s hs
        show dist (b s) (a s) < 1 / (2 : ℝ) ^ (j + 1)
        rw [dist_comm]
        exact this
    have hset : V0 = {p : (∀ _ : ↥(contRealFuns X), ℝ) × (∀ _ : ↥(contRealFuns X), ℝ) |
        ∀ s ∈ F, (p.1 s, p.2 s) ∈ pseudoEntourage (fun a b : ℝ => dist a b) (j + 1)} :=
      Set.ext fun p => hV0def p
    exact ⟨hdiag, V0, ⟨F, fun _ => pseudoEntourage (fun a b : ℝ => dist a b) (j + 1),
      fun _ => hmet, hset⟩, subset_rfl⟩
  refine ⟨subspacePre (Set.range (diagContMap X)) V0, ⟨V0, hV0, rfl⟩, fun y y' hyy => ?_⟩
  have h1 : (y.1, y'.1) ∈ V0 := hyy
  have hyy' : ∀ s ∈ F, dist (y.1 s) (y'.1 s) < 1 / (2 : ℝ) ^ (j + 1) := fun s hs =>
    (hV0def _).1 h1 s hs
  set x := Set.rangeSplitting (diagContMap X) y with hxdef
  set x' := Set.rangeSplitting (diagContMap X) y' with hx'def
  have hx : diagContMap X x = y.1 := Set.apply_rangeSplitting (diagContMap X) y
  have hx' : diagContMap X x' = y'.1 := Set.apply_rangeSplitting (diagContMap X) y'
  have hfx : ∀ i, |fs i x - fs i x'| ≤ 1 / (2 : ℝ) ^ (j + 1) := by
    intro i
    have hi := hyy' ⟨fs i, hfs i⟩ (hFmem i)
    rw [← hx, ← hx', Real.dist_eq] at hi
    exact le_of_lt hi
  have hbound : fnPseudometric fs x x' ≤ 1 / (2 : ℝ) ^ (j + 1) :=
    Real.iSup_le hfx (by positivity)
  have hlt : 1 / (2 : ℝ) ^ (j + 1) < 1 / (2 : ℝ) ^ j :=
    one_div_lt_one_div_of_lt (by positivity) (pow_lt_pow_right₀ (by norm_num) (by omega))
  exact hsub (show (x, x') ∈ pseudoEntourage (fnPseudometric fs) j from
    lt_of_le_of_lt hbound hlt)

/-- Engelking 8.3.19.restriction-isomorphism. For a Tychonoff space `X`, the restriction `F` of the diagonal
map of `C(X)` to `X` is a uniform isomorphism of `(X, 𝒞)` onto a subspace of the Cartesian product of copies
of `ℝ`, each carrying the uniformity of its natural metric. -/
theorem diagContMap_isUniformIsomorphism_subspace (X : Type u) [TopologicalSpace X] (hX : IsTychonoff X) :
    IsUniformIsomorphism (uniformityC X)
      (subspaceUniformity
        (productUniformity (Z := fun _ : ↥(contRealFuns X) => ℝ)
          (fun _ => metricUniformity (fun a b : ℝ => dist a b)))
        (Set.range (diagContMap X)))
      (Set.rangeFactorization (diagContMap X)) := by
  have hinj : Function.Injective (diagContMap X) := by
    intro x x' h
    by_contra hne
    obtain ⟨hT1, hsep⟩ := hX
    have : T1Space X := hT1
    obtain ⟨φ, hφc, hφx, hφx'⟩ := hsep x {x'} isClosed_singleton
      (fun h' => hne (Set.mem_singleton_iff.1 h'))
    have hcont : Continuous (fun y => ((φ y : unitInterval) : ℝ)) :=
      continuous_subtype_val.comp hφc
    have h1 : ((φ x : unitInterval) : ℝ) = ((φ x' : unitInterval) : ℝ) :=
      congrFun h ⟨fun y => ((φ y : unitInterval) : ℝ), hcont⟩
    simp [hφx, hφx' x' (Set.mem_singleton x')] at h1
  unfold IsUniformIsomorphism
  exact ⟨Set.rangeSplitting (diagContMap X), fun x => hinj (Set.apply_rangeSplitting _ _),
    fun y => Subtype.ext (Set.apply_rangeSplitting (diagContMap X) y), ri_fwd, ri_bwd⟩

end Engelking
