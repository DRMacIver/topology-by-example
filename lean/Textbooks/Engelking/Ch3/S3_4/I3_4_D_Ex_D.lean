import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_4.I3_4_5
import Engelking.Ch2.S2_3.I2_3_E
open Set Topology
namespace Engelking

open scoped Classical

/-! ### A closed discrete family of bump functions in `C(I, I)`

The idea: `ℕ^{ℵ₁}` (a non-normal space, by Ch2 2.3.E) sits as a closed subspace of
`C(I, I^I)`. Each coordinate of `I^I` carries a bump function from a closed discrete family
`{β_n}` in `C(I, I)`, and the index set of coordinates is `ℵ₁`-sized inside `I`. -/

/-- The peak points `1/(n+1)` of the bump functions. -/
private noncomputable def stonePeak (n : ℕ) : unitInterval :=
  ⟨1 / ((n : ℝ) + 1), div_nonneg zero_le_one (by positivity),
    (div_le_one (by positivity)).2 (by linarith [(n.cast_nonneg : (0 : ℝ) ≤ n)])⟩

/-- The radius of the support of the `n`-th bump. -/
private noncomputable def stoneRadius (n : ℕ) : ℝ := 1 / (2 * ((n : ℝ) + 1) ^ 2)

private lemma stoneRadius_pos (n : ℕ) : 0 < stoneRadius n := by
  unfold stoneRadius; positivity

/-- Distinct peaks are at distance at least the radius of either bump. -/
private lemma stoneRadius_le {n m : ℕ} (h : n ≠ m) :
    stoneRadius n ≤ |(stonePeak m : ℝ) - (stonePeak n : ℝ)| := by
  show stoneRadius n ≤ |1 / ((m : ℝ) + 1) - 1 / ((n : ℝ) + 1)|
  rcases lt_or_gt_of_ne h with hlt | hlt
  · have h2 : (n : ℝ) + 2 ≤ (m : ℝ) + 1 := by
      have : n + 2 ≤ m + 1 := by omega
      exact_mod_cast this
    have hA : 1 / ((m : ℝ) + 1) ≤ 1 / ((n : ℝ) + 2) :=
      one_div_le_one_div_of_le (by positivity) h2
    have hB : 1 / ((n : ℝ) + 2) ≤ 1 / ((n : ℝ) + 1) :=
      one_div_le_one_div_of_le (by positivity) (by linarith)
    have key : stoneRadius n ≤ 1 / ((n : ℝ) + 1) - 1 / ((n : ℝ) + 2) := by
      unfold stoneRadius
      rw [div_sub_div _ _ (by positivity) (by positivity),
        div_le_div_iff₀ (by positivity) (by positivity)]
      nlinarith
    rw [abs_sub_comm, abs_of_nonneg (by linarith)]
    linarith
  · have h1 : (m : ℝ) + 1 ≤ (n : ℝ) := by
      have : m + 1 ≤ n := hlt
      exact_mod_cast this
    have hn : (0 : ℝ) < n := by linarith [(m.cast_nonneg : (0 : ℝ) ≤ m)]
    have hA : 1 / (n : ℝ) ≤ 1 / ((m : ℝ) + 1) :=
      one_div_le_one_div_of_le (by positivity) h1
    have key : stoneRadius n ≤ 1 / (n : ℝ) - 1 / ((n : ℝ) + 1) := by
      unfold stoneRadius
      rw [div_sub_div _ _ hn.ne' (by positivity), div_le_div_iff₀ (by positivity) (by positivity)]
      nlinarith
    have hnn : 0 ≤ 1 / ((m : ℝ) + 1) - 1 / ((n : ℝ) + 1) := by
      have : 1 / ((n : ℝ) + 1) ≤ 1 / ((m : ℝ) + 1) :=
        one_div_le_one_div_of_le (by positivity) (by linarith)
      linarith
    rw [abs_of_nonneg hnn]
    linarith


private lemma stoneVal_mem (n : ℕ) (t : unitInterval) :
    max 0 (1 - |(t : ℝ) - (stonePeak n : ℝ)| / stoneRadius n) ∈ Set.Icc (0 : ℝ) 1 :=
  ⟨le_max_left _ _, max_le zero_le_one (by
    have := div_nonneg (abs_nonneg ((t : ℝ) - (stonePeak n : ℝ))) (stoneRadius_pos n).le
    linarith)⟩

/-- The `n`-th bump: a tent of height `1` at `stonePeak n`, vanishing outside radius
`stoneRadius n`. -/
private noncomputable def stoneBump (n : ℕ) : C(unitInterval, unitInterval) where
  toFun t := ⟨max 0 (1 - |(t : ℝ) - (stonePeak n : ℝ)| / stoneRadius n), stoneVal_mem n t⟩
  continuous_toFun := Continuous.subtype_mk (by fun_prop) _

private lemma stoneBump_apply_val (n : ℕ) (t : unitInterval) :
    ((stoneBump n t : unitInterval) : ℝ) =
      max 0 (1 - |(t : ℝ) - (stonePeak n : ℝ)| / stoneRadius n) := rfl

private lemma stoneBump_peak (n m : ℕ) :
    stoneBump n (stonePeak m) = if n = m then 1 else 0 := by
  by_cases h : n = m
  · subst h
    simp only [↓reduceIte]
    apply Subtype.ext
    rw [stoneBump_apply_val]
    simp
  · simp only [h, ↓reduceIte]
    apply Subtype.ext
    rw [stoneBump_apply_val]
    have h1 := stoneRadius_le h
    have h2 : 1 ≤ |(stonePeak m : ℝ) - (stonePeak n : ℝ)| / stoneRadius n := by
      rw [le_div_iff₀ (stoneRadius_pos n)]
      linarith
    rw [max_eq_left (by linarith)]
    simp

private lemma stoneBump_injective : Function.Injective stoneBump := by
  intro n m hnm
  by_contra h
  have h1 := congrArg (fun f : C(unitInterval, unitInterval) => f (stonePeak n)) hnm
  simp [stoneBump_peak, Ne.symm h] at h1

private lemma stoneBump_dist {n m : ℕ} (h : n ≠ m) : 1 ≤ dist (stoneBump n) (stoneBump m) := by
  have h1 := ContinuousMap.dist_apply_le_dist (f := stoneBump n) (g := stoneBump m) (stonePeak n)
  have e1 : stoneBump n (stonePeak n) = 1 := by rw [stoneBump_peak]; simp
  have e2 : stoneBump m (stonePeak n) = 0 := by rw [stoneBump_peak]; simp [Ne.symm h]
  rw [e1, e2] at h1
  have h2 : dist (1 : unitInterval) 0 = 1 := by simp [Subtype.dist_eq]
  linarith

/-- The family of bumps is closed and discrete in `C(I, I)`. -/
private lemma stone_closed : IsClosed (Set.range stoneBump) := by
  refine Metric.isClosed_of_pairwise_le_dist one_pos ?_
  rintro _ ⟨n, rfl⟩ _ ⟨m, rfl⟩ hne
  exact stoneBump_dist (fun h => hne (by rw [h]))

/-- The slice of `f : I → I^I` at the coordinate `s`, as an element of `C(I, I)`. -/
private noncomputable def stoneSlice (s : unitInterval) :
    C(unitInterval, unitInterval → unitInterval) → C(unitInterval, unitInterval) :=
  fun f => (ContinuousMap.eval (X := fun _ : unitInterval => unitInterval) s).comp f

private lemma continuous_stoneSlice (s : unitInterval) : Continuous (stoneSlice s) :=
  ContinuousMap.continuous_postcomp _

/-- Allowed slices at the coordinate `s`: the whole family for coordinates in the image of `ι`,
and the zero bump elsewhere. -/
private noncomputable def stoneDset {S : Type} (ι : S ↪ unitInterval) (s : unitInterval) :
    Set C(unitInterval, unitInterval) :=
  if s ∈ Set.range ι then Set.range stoneBump else {stoneBump 0}

private lemma isClosed_stoneDset {S : Type} (ι : S ↪ unitInterval) (s : unitInterval) :
    IsClosed (stoneDset ι s) := by
  unfold stoneDset
  split_ifs
  · exact stone_closed
  · exact isClosed_singleton

/-- The closed subspace of maps all of whose slices are allowed. -/
private def stoneR {S : Type} (ι : S ↪ unitInterval) :
    Set C(unitInterval, unitInterval → unitInterval) :=
  ⋂ s : unitInterval, {f | stoneSlice s f ∈ stoneDset ι s}

private lemma isClosed_stoneR {S : Type} (ι : S ↪ unitInterval) : IsClosed (stoneR ι) :=
  isClosed_iInter fun s => (isClosed_stoneDset ι s).preimage (continuous_stoneSlice s)

/-- Extend `g : S → ℕ` to all of `I` (by `0` off the image of `ι`). -/
private noncomputable def stoneExt {S : Type} (ι : S ↪ unitInterval) (g : S → ℕ)
    (s : unitInterval) : ℕ :=
  if h : s ∈ Set.range ι then g (Classical.choose h) else 0

private lemma stoneExt_apply {S : Type} (ι : S ↪ unitInterval) (g : S → ℕ) (a : S) :
    stoneExt ι g (ι a) = g a := by
  have h : ι a ∈ Set.range ι := ⟨a, rfl⟩
  unfold stoneExt
  simp only [h, ↓reduceDIte]
  congr 1
  exact ι.injective (Classical.choose_spec h)

private lemma stoneExt_nonrange {S : Type} (ι : S ↪ unitInterval) (g : S → ℕ) (s : unitInterval)
    (h : s ∉ Set.range ι) : stoneExt ι g s = 0 := by
  unfold stoneExt
  simp only [h, ↓reduceDIte]

private lemma continuous_stoneExt {S : Type} (ι : S ↪ unitInterval) (s : unitInterval) :
    Continuous fun g : S → ℕ => stoneExt ι g s := by
  by_cases h : s ∈ Set.range ι
  · have : (fun g : S → ℕ => stoneExt ι g s) = fun g => g (Classical.choose h) := by
      funext g
      simp only [stoneExt, h, ↓reduceDIte]
    rw [this]
    exact continuous_apply _
  · have : (fun g : S → ℕ => stoneExt ι g s) = fun _ => 0 := by
      funext g
      simp only [stoneExt, h, ↓reduceDIte]
    rw [this]
    exact continuous_const

/-- The embedding `g ↦ (t ↦ (s ↦ β_{g̃(s)}(t)))` of `ℕ^S` into `C(I, I^I)`. -/
private noncomputable def stoneE {S : Type} (ι : S ↪ unitInterval) (g : S → ℕ) :
    C(unitInterval, unitInterval → unitInterval) :=
  ContinuousMap.pi fun s : unitInterval => stoneBump (stoneExt ι g s)

private lemma stoneE_apply {S : Type} (ι : S ↪ unitInterval) (g : S → ℕ) (t s : unitInterval) :
    stoneE ι g t s = stoneBump (stoneExt ι g s) t := rfl

private lemma stoneSlice_E {S : Type} (ι : S ↪ unitInterval) (g : S → ℕ) (s : unitInterval) :
    stoneSlice s (stoneE ι g) = stoneBump (stoneExt ι g s) :=
  ContinuousMap.ext fun _ => rfl

private lemma continuous_cmPi :
    Continuous (fun F : unitInterval → C(unitInterval, unitInterval) => ContinuousMap.pi F) := by
  apply ContinuousMap.continuous_of_continuous_uncurry
  apply continuous_pi
  intro s
  exact continuous_eval.comp (((continuous_apply s).comp continuous_fst).prodMk continuous_snd)

private lemma continuous_stoneE {S : Type} (ι : S ↪ unitInterval) : Continuous (stoneE ι) := by
  have hΦ : Continuous fun g : S → ℕ => (fun s : unitInterval => stoneBump (stoneExt ι g s)) := by
    apply continuous_pi
    intro s
    exact (continuous_of_discreteTopology (f := stoneBump)).comp (continuous_stoneExt ι s)
  exact continuous_cmPi.comp hΦ

private lemma stoneE_mem {S : Type} (ι : S ↪ unitInterval) (g : S → ℕ) :
    stoneE ι g ∈ stoneR ι := by
  refine Set.mem_iInter.2 fun s => ?_
  show stoneSlice s (stoneE ι g) ∈ stoneDset ι s
  rw [stoneSlice_E]
  unfold stoneDset
  split_ifs with h
  · exact ⟨_, rfl⟩
  · rw [stoneExt_nonrange ι g s h, Set.mem_singleton_iff]

private lemma exists_stoneIdx {S : Type} (ι : S ↪ unitInterval)
    (f : C(unitInterval, unitInterval → unitInterval)) (hf : f ∈ stoneR ι) (a : S) :
    ∃ n, stoneSlice (ι a) f = stoneBump n := by
  have h : stoneSlice (ι a) f ∈ stoneDset ι (ι a) := Set.mem_iInter.1 hf (ι a)
  have hmem : ι a ∈ Set.range ι := ⟨a, rfl⟩
  unfold stoneDset at h
  simp only [hmem, ↓reduceIte] at h
  obtain ⟨n, hn⟩ := h
  exact ⟨n, hn.symm⟩

private lemma stoneSlice_nonrange {S : Type} (ι : S ↪ unitInterval)
    (f : C(unitInterval, unitInterval → unitInterval)) (hf : f ∈ stoneR ι) (s : unitInterval)
    (hs : s ∉ Set.range ι) : stoneSlice s f = stoneBump 0 := by
  have h : stoneSlice s f ∈ stoneDset ι s := Set.mem_iInter.1 hf s
  unfold stoneDset at h
  simp only [hs, ↓reduceIte, Set.mem_singleton_iff] at h
  exact h

/-- The index of the bump describing the `a`-th coordinate of a point of `stoneR`. -/
private noncomputable def stoneRho {S : Type} (ι : S ↪ unitInterval) (f : stoneR ι) (a : S) : ℕ :=
  Classical.choose (exists_stoneIdx ι f.1 f.2 a)

private lemma stoneRho_spec {S : Type} (ι : S ↪ unitInterval) (f : stoneR ι) (a : S) :
    stoneSlice (ι a) f.1 = stoneBump (stoneRho ι f a) :=
  Classical.choose_spec (exists_stoneIdx ι f.1 f.2 a)

private lemma stoneE_rho {S : Type} (ι : S ↪ unitInterval) (f : stoneR ι) :
    stoneE ι (stoneRho ι f) = f.1 := by
  refine ContinuousMap.ext fun t => funext fun s => ?_
  by_cases hs : s ∈ Set.range ι
  · obtain ⟨a, rfl⟩ := hs
    rw [stoneE_apply, stoneExt_apply]
    show stoneBump (stoneRho ι f a) t = stoneSlice (ι a) f.1 t
    rw [stoneRho_spec]
  · rw [stoneE_apply, stoneExt_nonrange ι _ s hs]
    show stoneBump 0 t = stoneSlice s f.1 t
    rw [stoneSlice_nonrange ι f.1 f.2 s hs]

private lemma stoneRho_E {S : Type} (ι : S ↪ unitInterval) (g : S → ℕ) :
    stoneRho ι ⟨stoneE ι g, stoneE_mem ι g⟩ = g := by
  funext a
  have h := stoneRho_spec ι ⟨stoneE ι g, stoneE_mem ι g⟩ a
  rw [stoneSlice_E, stoneExt_apply] at h
  exact (stoneBump_injective h).symm

private lemma continuous_stoneRho {S : Type} (ι : S ↪ unitInterval) :
    Continuous (stoneRho ι) := by
  apply continuous_pi
  intro a
  rw [continuous_discrete_rng]
  intro n
  have hset : (fun f : stoneR ι => stoneRho ι f a) ⁻¹' {n} =
      {f : stoneR ι | (1 / 2 : ℝ) < ((stoneSlice (ι a) f.1 (stonePeak n) : unitInterval) : ℝ)} := by
    ext f
    show stoneRho ι f a = n ↔ (1 / 2 : ℝ) < ((stoneSlice (ι a) f.1 (stonePeak n) : unitInterval) : ℝ)
    constructor
    · intro hf
      rw [stoneRho_spec ι f a, hf, stoneBump_peak]
      norm_num
    · intro hgt
      rw [stoneRho_spec ι f a, stoneBump_peak] at hgt
      by_contra hne
      simp only [hne, ↓reduceIte] at hgt
      norm_num at hgt
  rw [hset]
  exact isOpen_lt continuous_const
    (continuous_subtype_val.comp
      ((continuous_eval_const (stonePeak n)).comp
        ((continuous_stoneSlice (ι a)).comp continuous_subtype_val)))

/-- The bijection between `ℕ^S` and the closed subspace `stoneR ι`. -/
private noncomputable def stoneEquiv {S : Type} (ι : S ↪ unitInterval) :
    (S → ℕ) ≃ stoneR ι where
  toFun g := ⟨stoneE ι g, stoneE_mem ι g⟩
  invFun f := stoneRho ι f
  left_inv g := stoneRho_E ι g
  right_inv f := Subtype.ext (stoneE_rho ι f)

private noncomputable def stoneHomeo {S : Type} (ι : S ↪ unitInterval) :
    (S → ℕ) ≃ₜ stoneR ι where
  toEquiv := stoneEquiv ι
  continuous_toFun := (continuous_stoneE ι).subtype_mk (stoneE_mem ι)
  continuous_invFun := continuous_stoneRho ι

private lemma isClosedEmbedding_stoneE {S : Type} (ι : S ↪ unitInterval) :
    IsClosedEmbedding (stoneE ι) :=
  (isClosed_stoneR ι).isClosedEmbedding_subtypeVal.comp (stoneHomeo ι).isClosedEmbedding

/-- Engelking 3.4.D.Ex-D (A. H. Stone). The space of all continuous maps from the interval `I`
into the Tychonoff cube `I → I` (with `I = unitInterval`), with the compact-open topology (the
default topology on `C(I, I^I)`), is not normal. The book's hint routes through an embedding of
`D(ℵ₀)` into the cube; that embedding cannot exist (the cube is compact), so it is not included. -/
theorem not_isNormalSpace_C_unitInterval_cube :
    ¬ IsNormalSpace C(unitInterval, unitInterval → unitInterval) := by
  intro hN
  have hcard : Cardinal.mk (Cardinal.aleph 1).out ≤ Cardinal.mk unitInterval := by
    rw [Cardinal.mk_out]
    have hI : Cardinal.mk unitInterval = Cardinal.continuum := Cardinal.mk_Icc_real zero_lt_one
    rw [hI]
    exact Cardinal.aleph_one_le_continuum
  obtain ⟨ι⟩ := (Cardinal.le_def _ _).1 hcard
  have : NormalSpace C(unitInterval, unitInterval → unitInterval) := (isNormalSpace_iff.1 hN).2
  have hcl : IsClosedEmbedding (stoneE ι) := isClosedEmbedding_stoneE ι
  have : NormalSpace (Power ℕ (Cardinal.aleph 1)) := hcl.normalSpace
  exact not_isNormalSpace_power_nat_aleph_one (isNormalSpace_iff.2 ⟨inferInstance, inferInstance⟩)

end Engelking
