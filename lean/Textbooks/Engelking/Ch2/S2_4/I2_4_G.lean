import Engelking.Glossary.Ch2
import Engelking.Ch2.S2_4.I2_4_20
import Engelking.Ch1.S1_6.I1_6_19

open Set Topology

namespace Engelking

universe u v

/-! Exercise 2.4.G: sequential and Fréchet spaces under quotient mappings. -/

-- LOCAL DEF
/-- Engelking 2.4.G. The space `{0, 1, 1/2, 1/3, …}` carrying the topology of a subspace of `ℝ`. -/
abbrev ConvergentSeqPts : Type := ↥(Set.range fun n : ℕ => (1 : ℝ) / (n : ℝ))

-- LOCAL DEF
/-- Engelking 2.4.G. The index `i` of a point `1/i` of `{0, 1, 1/2, …}` (and `0` for the point `0`),
computed as `⌊1/t⌋₊`; in Lean `1/0 = 0`, so the point `0` gets index `0`. -/
noncomputable def seqIndex (t : ℝ) : ℕ := ⌊1 / t⌋₊

-- LOCAL DEF
/-- Engelking 2.4.G. The family `𝒞` of sequences `x₀, x₁, …` in `X` with `x₀ ∈ lim xᵢ`. -/
def SeqCode (X : Type u) [TopologicalSpace X] : Type u :=
  {s : ℕ → X // s 0 ∈ seqLim s}

-- LOCAL DEF
/-- Engelking 2.4.G. The mapping `f_c : X_c → X` for `c = {xᵢ}`, where `X_c = {c} × {0,1,1/2,…}`
sends `(c, 0)` to `x₀` and `(c, 1/i)` to `xᵢ`. -/
noncomputable def fibreMap {X : Type u} [TopologicalSpace X] (c : SeqCode X) :
    Unit × ConvergentSeqPts → X :=
  fun p => c.1 (seqIndex p.2.1)

-- LOCAL DEF
/-- Engelking 2.4.G. The combined mapping `f_X : ⊕_{c∈𝒞} X_c → X`, defined by the mappings `f_c`. -/
noncomputable def sumMap (X : Type u) [TopologicalSpace X] :
    (Σ _ : SeqCode X, Unit × ConvergentSeqPts) → X :=
  fun p => fibreMap p.1 p.2

-- Fréchet spaces are sequential (bridge to Mathlib).
private theorem frechet_isSequential {Z : Type*} [TopologicalSpace Z] (h : IsFrechetSpace Z) :
    IsSequentialSpace Z := by
  have : FrechetUrysohnSpace Z := isFrechetSpace_iff.1 h
  exact isSequentialSpace_iff.2 inferInstance

-- Subspaces of Fréchet spaces are Fréchet.
private theorem frechet_subspace {Z : Type*} [TopologicalSpace Z] (h : IsFrechetSpace Z)
    (M : Set Z) : IsFrechetSpace ↥M := by
  have : FrechetUrysohnSpace Z := isFrechetSpace_iff.1 h
  exact isFrechetSpace_iff.2 inferInstance

-- A space all of whose subspaces are sequential is Fréchet.
private theorem frechet_of_hereditarily_sequential {Z : Type*} [TopologicalSpace Z]
    (h : ∀ M : Set Z, IsSequentialSpace ↥M) : IsFrechetSpace Z := by
  unfold IsFrechetSpace
  intro A x hx
  by_cases hxA : x ∈ A
  · exact ⟨fun _ => x, fun _ => hxA, mem_seqLim_iff.2 tendsto_const_nhds⟩
  · set M : Set Z := insert x A with hMdef
    have : SequentialSpace ↥M := isSequentialSpace_iff.1 (h M)
    set S : Set ↥M := {p | p.1 ∈ A} with hSdef
    have hS : ¬ IsClosed S := by
      intro hc
      have hmem : (⟨x, Set.mem_insert x A⟩ : ↥M) ∈ closure S := by
        rw [closure_subtype]
        have himg : Subtype.val '' S = A := by
          ext y
          constructor
          · rintro ⟨p, hp, rfl⟩
            exact hp
          · intro hy
            exact ⟨⟨y, Set.mem_insert_of_mem x hy⟩, hy, rfl⟩
        rw [himg]
        exact hx
      rw [hc.closure_eq] at hmem
      exact hxA hmem
    have hnsc : ¬ IsSeqClosed S := fun h' => hS (isSeqClosed_iff_isClosed.1 h')
    simp only [IsSeqClosed, not_forall] at hnsc
    obtain ⟨s, p, hs, hp, hpS⟩ := hnsc
    have hpx : p.1 = x := by
      rcases Set.mem_insert_iff.1 p.2 with h1 | h1
      · exact h1
      · exact absurd h1 hpS
    refine ⟨fun n => (s n).1, fun n => hs n, mem_seqLim_iff.2 ?_⟩
    have := (continuous_subtype_val.tendsto p).comp hp
    rw [hpx] at this
    exact this

open Filter

/-! Helpers for the combined mapping `sumMap X`. -/

-- The index of `1/m` in `{0, 1, 1/2, …}` is `m`.
private theorem seqIndex_recip (m : ℕ) : seqIndex (1 / (m : ℝ)) = m := by
  simp [seqIndex]

private theorem seqIndex_zero : seqIndex 0 = 0 := by
  simp [seqIndex]

-- Distinct points `1/m`, `1/n` (with `n ≥ 1`) are at least `1/(n(n+1))` apart.
private theorem recip_sep (n : ℕ) (hn : 0 < n) (m : ℕ) (hm : m ≠ n) :
    1 / ((n : ℝ) * ((n : ℝ) + 1)) ≤ |1 / (m : ℝ) - 1 / (n : ℝ)| := by
  have hnR : (0 : ℝ) < n := by exact_mod_cast hn
  have hkey : 1 / ((n : ℝ) * ((n : ℝ) + 1)) = 1 / (n : ℝ) - 1 / ((n : ℝ) + 1) := by
    field_simp
    ring
  rcases Nat.eq_zero_or_pos m with h0 | hmpos
  · subst h0
    simp only [Nat.cast_zero, div_zero, zero_sub, abs_neg]
    rw [abs_of_pos (by positivity)]
    apply one_div_le_one_div_of_le (by positivity)
    nlinarith
  · have hmR : (0 : ℝ) < m := by exact_mod_cast hmpos
    rcases lt_or_gt_of_ne hm with hlt | hgt
    · have hlt' : (m : ℝ) + 1 ≤ n := by exact_mod_cast hlt
      have hdiff : 1 / (m : ℝ) - 1 / (n : ℝ) = ((n : ℝ) - m) / ((m : ℝ) * n) := by
        field_simp
      rw [hdiff, abs_of_nonneg (div_nonneg (by linarith) (by positivity))]
      rw [div_le_div_iff₀ (by positivity) (by positivity)]
      have h1 : (1 : ℝ) ≤ n - m := by linarith
      nlinarith [mul_le_mul_of_nonneg_right h1 (by positivity : (0 : ℝ) ≤ n * (n + 1)),
        mul_le_mul_of_nonneg_left (show (m : ℝ) ≤ n + 1 by linarith) hnR.le]
    · have hgt' : (n : ℝ) + 1 ≤ m := by exact_mod_cast hgt
      have h1 : 1 / (m : ℝ) ≤ 1 / ((n : ℝ) + 1) :=
        one_div_le_one_div_of_le (by positivity) hgt'
      have h2 : 1 / (m : ℝ) - 1 / (n : ℝ) ≤ 0 := by
        have : 1 / (m : ℝ) ≤ 1 / (n : ℝ) := one_div_le_one_div_of_le hnR (by linarith)
        linarith
      rw [abs_of_nonpos h2, hkey]
      linarith

-- The sequence `1/1, 1/2, …` in `ConvergentSeqPts` and the point `0`.
private noncomputable def ptSeq (k : ℕ) : ConvergentSeqPts := ⟨1 / ((k + 1 : ℕ) : ℝ), ⟨k + 1, rfl⟩⟩

private def zeroSeq : ConvergentSeqPts := ⟨0, ⟨0, by simp⟩⟩

private theorem tendsto_ptSeq : Tendsto ptSeq atTop (𝓝 zeroSeq) := by
  refine tendsto_subtype_rng.2 ?_
  show Tendsto (fun k : ℕ => 1 / ((k + 1 : ℕ) : ℝ)) atTop (𝓝 0)
  simp only [Nat.cast_add, Nat.cast_one]
  exact tendsto_one_div_add_atTop_nhds_zero_nat

-- Continuity of `t ↦ c (seqIndex t)` on `ConvergentSeqPts`, for a convergent sequence `c`.
private theorem continuous_seqIndex_comp {X : Type u} [TopologicalSpace X] (c : ℕ → X)
    (hc : Tendsto c atTop (𝓝 (c 0))) :
    Continuous (fun t : ConvergentSeqPts => c (seqIndex t.1)) := by
  rw [continuous_iff_continuousAt]
  intro t
  obtain ⟨m, hm⟩ := t.2
  dsimp only at hm
  rcases Nat.eq_zero_or_pos m with h0 | hmpos
  · -- the point `0`
    subst h0
    have ht0 : t.1 = 0 := by rw [← hm]; simp
    have hgt : (fun t : ConvergentSeqPts => c (seqIndex t.1)) t = c 0 := by
      simp only [ht0, seqIndex_zero]
    unfold ContinuousAt
    rw [hgt]
    intro V hV
    rw [Filter.mem_map]
    obtain ⟨N, hN⟩ := eventually_atTop.1 (hc.eventually_mem hV)
    have hsmall : ∀ᶠ t' in 𝓝 t, t'.1 < 1 / ((N : ℝ) + 1) :=
      (continuous_subtype_val.tendsto t).eventually
        (gt_mem_nhds (by rw [ht0]; positivity))
    filter_upwards [hsmall] with t' ht'
    obtain ⟨k, hk⟩ := t'.2
    dsimp only at hk
    rcases Nat.eq_zero_or_pos k with hk0 | hkpos
    · subst hk0
      have : t'.1 = 0 := by rw [← hk]; simp
      simp only [Set.mem_preimage, this, seqIndex_zero]
      exact mem_of_mem_nhds hV
    · rw [← hk] at ht'
      have hkR : (0 : ℝ) < k := by exact_mod_cast hkpos
      have hlt := (one_div_lt_one_div hkR (by positivity)).1 ht'
      have hNk : N ≤ k := by
        have : (N : ℝ) ≤ k := by linarith
        exact_mod_cast this
      simp only [Set.mem_preimage]
      rw [← hk, seqIndex_recip]
      exact hN k hNk
  · -- an isolated point `1/m`
    have hfilter : ∀ᶠ t' in 𝓝 t, t' = t := by
      rw [Metric.eventually_nhds_iff]
      refine ⟨1 / ((m : ℝ) * ((m : ℝ) + 1)), by positivity, fun y hy => ?_⟩
      rw [Subtype.dist_eq, Real.dist_eq] at hy
      obtain ⟨k, hk⟩ := y.2
      dsimp only at hk
      rw [← hk, ← hm] at hy
      have hkm : k = m := by
        by_contra hne
        exact absurd hy (not_lt.2 (recip_sep m hmpos k hne))
      apply Subtype.ext
      rw [← hk, ← hm, hkm]
    unfold ContinuousAt
    have hev : (fun _ : ConvergentSeqPts => c (seqIndex t.1)) =ᶠ[𝓝 t]
        (fun t' : ConvergentSeqPts => c (seqIndex t'.1)) :=
      hfilter.mono fun y hy => by rw [hy]
    exact tendsto_const_nhds.congr' hev

private theorem continuous_fibreMap {X : Type u} [TopologicalSpace X] (c : SeqCode X) :
    Continuous (fibreMap c) :=
  (continuous_seqIndex_comp c.1 (mem_seqLim_iff.1 c.2)).comp continuous_snd

private theorem continuous_sumMap (X : Type u) [TopologicalSpace X] :
    Continuous (sumMap X) :=
  continuous_sigma fun c => continuous_fibreMap c

-- A quotient-type criterion: a continuous surjection whose closed preimages are closed.
private theorem isQuotientMap_of_closed {Z W : Type*} [TopologicalSpace Z] [TopologicalSpace W]
    {g : Z → W} (hc : Continuous g) (hs : Function.Surjective g)
    (h : ∀ A : Set W, IsClosed (g ⁻¹' A) → IsClosed A) : IsQuotientMap g :=
  isQuotientMap_iff_isClosed.2 ⟨hs, fun s => ⟨fun hs' => hs'.preimage hc, h s⟩⟩

-- Shifting a sequence, with a prescribed value `p` at index `0`.
private def shiftSeq {X : Type u} (p : X) (s : ℕ → X) : ℕ → X :=
  fun k => if k = 0 then p else s (k - 1)

private theorem shiftSeq_zero {X : Type u} (p : X) (s : ℕ → X) : shiftSeq p s 0 = p := by
  simp [shiftSeq]

private theorem shiftSeq_succ {X : Type u} (p : X) (s : ℕ → X) (k : ℕ) :
    shiftSeq p s (k + 1) = s k := by
  simp [shiftSeq]

private theorem tendsto_shiftSeq {X : Type u} [TopologicalSpace X] {p : X} {s : ℕ → X}
    (h : Tendsto s atTop (𝓝 p)) : Tendsto (shiftSeq p s) atTop (𝓝 p) := by
  refine (h.comp (tendsto_sub_atTop_nat 1)).congr' ?_
  filter_upwards [eventually_ge_atTop 1] with k hk
  show s (k - 1) = shiftSeq p s k
  unfold shiftSeq
  simp [show k ≠ 0 by omega]

-- The sequence `c` with `c 0 = p`, `c (k+1) = s k` lies in the family `SeqCode X`.
private def codeOf {X : Type u} [TopologicalSpace X] (p : X) (s : ℕ → X)
    (h : Tendsto s atTop (𝓝 p)) : SeqCode X :=
  ⟨shiftSeq p s, by
    rw [shiftSeq_zero]
    exact mem_seqLim_iff.2 (tendsto_shiftSeq h)⟩

private theorem sumMap_point {X : Type u} [TopologicalSpace X] (c : SeqCode X) (k : ℕ) :
    sumMap X ⟨c, ((), ptSeq k)⟩ = c.1 (k + 1) := by
  show c.1 (seqIndex (ptSeq k).1) = c.1 (k + 1)
  have h : seqIndex (ptSeq k).1 = k + 1 := seqIndex_recip (k + 1)
  rw [h]

private theorem sumMap_zero {X : Type u} [TopologicalSpace X] (c : SeqCode X) :
    sumMap X ⟨c, ((), zeroSeq)⟩ = c.1 0 := by
  show c.1 (seqIndex (zeroSeq).1) = c.1 0
  have h : seqIndex (zeroSeq).1 = 0 := seqIndex_zero
  rw [h]

private theorem sum_point_tendsto {X : Type u} [TopologicalSpace X] (c : SeqCode X) :
    Tendsto (fun k => (⟨c, ((), ptSeq k)⟩ : Σ _ : SeqCode X, Unit × ConvergentSeqPts)) atTop
      (𝓝 ⟨c, ((), zeroSeq)⟩) :=
  (continuous_sigmaMk.tendsto _).comp (tendsto_const_nhds.prodMk_nhds tendsto_ptSeq)

private theorem sumMap_surjective (X : Type u) [TopologicalSpace X] :
    Function.Surjective (sumMap X) := by
  intro x
  let c : SeqCode X := ⟨fun _ => x, mem_seqLim_iff.2 tendsto_const_nhds⟩
  exact ⟨⟨c, ((), zeroSeq)⟩, (sumMap_zero c).trans rfl⟩

private instance instFirstCountableSum (X : Type u) [TopologicalSpace X] :
    FirstCountableTopology (Σ _ : SeqCode X, Unit × ConvergentSeqPts) :=
  ⟨fun x => by
    rw [Sigma.nhds_eq]
    exact Filter.map.isCountablyGenerated _ _⟩

private theorem firstCountableTopology_isSequential {Z : Type*} [TopologicalSpace Z]
    [FirstCountableTopology Z] : IsSequentialSpace Z :=
  isSequentialSpace_iff.2 inferInstance

-- Closed-set test for `sumMap` (the core of Engelking 2.4.G(b), for a sequential `X`).
private theorem isClosed_of_sumMap_preimage_closed {X : Type u} [TopologicalSpace X]
    [SequentialSpace X] (A : Set X) (hA : IsClosed (sumMap X ⁻¹' A)) : IsClosed A := by
  refine IsSeqClosed.isClosed ?_
  intro s p hs hp
  let c : SeqCode X := codeOf p s hp
  have hmem : ∀ k, (⟨c, ((), ptSeq k)⟩ : Σ _ : SeqCode X, Unit × ConvergentSeqPts) ∈
      sumMap X ⁻¹' A := by
    intro k
    show sumMap X ⟨c, ((), ptSeq k)⟩ ∈ A
    rw [sumMap_point]
    show shiftSeq p s (k + 1) ∈ A
    rw [shiftSeq_succ]
    exact hs k
  have h0 := hA.mem_of_tendsto (sum_point_tendsto c) (Filter.Eventually.of_forall hmem)
  have hz : sumMap X ⟨c, ((), zeroSeq)⟩ = p := by
    rw [sumMap_zero]
    exact shiftSeq_zero p s
  have h0' : sumMap X ⟨c, ((), zeroSeq)⟩ ∈ A := h0
  rwa [hz] at h0'

private theorem isQuotientMapping_sumMap_aux (X : Type u) [TopologicalSpace X]
    [SequentialSpace X] : IsQuotientMapping (sumMap X) :=
  isQuotientMapping_iff.2 ⟨continuous_sumMap X, isQuotientMap_of_closed (continuous_sumMap X)
    (sumMap_surjective X) fun A hA => isClosed_of_sumMap_preimage_closed A hA⟩

private theorem restrict_surjective {X : Type u} [TopologicalSpace X] (M : Set X) :
    Function.Surjective (M.restrictPreimage (sumMap X)) := by
  intro m
  obtain ⟨y, hy⟩ := sumMap_surjective X m.1
  refine ⟨⟨y, ?_⟩, Subtype.ext hy⟩
  rw [Set.mem_preimage, hy]
  exact m.2

-- The restriction of `sumMap` to the preimage of a sequential subspace `M` is closed-reflecting.
private theorem restrict_isClosed {X : Type u} [TopologicalSpace X] (M : Set X)
    [SequentialSpace ↥M] (A : Set ↥M)
    (hA : IsClosed (M.restrictPreimage (sumMap X) ⁻¹' A)) : IsClosed A := by
  refine IsSeqClosed.isClosed ?_
  intro s p hs hp
  have hp' : Tendsto (fun k => (s k).1) atTop (𝓝 p.1) :=
    (continuous_subtype_val.tendsto p).comp hp
  let c : SeqCode X := codeOf p.1 (fun k => (s k).1) hp'
  have hD : ∀ k, sumMap X ⟨c, ((), ptSeq k)⟩ ∈ M := by
    intro k
    rw [sumMap_point]
    show shiftSeq p.1 (fun k => (s k).1) (k + 1) ∈ M
    rw [shiftSeq_succ]
    exact (s k).2
  have hD0 : sumMap X ⟨c, ((), zeroSeq)⟩ ∈ M := by
    rw [sumMap_zero]
    show shiftSeq p.1 (fun k => (s k).1) 0 ∈ M
    rw [shiftSeq_zero]
    exact p.2
  let D : ℕ → ↥(sumMap X ⁻¹' M) := fun k => ⟨⟨c, ((), ptSeq k)⟩, hD k⟩
  let D0 : ↥(sumMap X ⁻¹' M) := ⟨⟨c, ((), zeroSeq)⟩, hD0⟩
  have hlim : Tendsto D atTop (𝓝 D0) := tendsto_subtype_rng.2 (sum_point_tendsto c)
  have hmemA : M.restrictPreimage (sumMap X) D0 ∈ A := by
    refine hA.mem_of_tendsto hlim (Filter.Eventually.of_forall fun k => ?_)
    show M.restrictPreimage (sumMap X) (D k) ∈ A
    have hDk : M.restrictPreimage (sumMap X) (D k) = s k := by
      apply Subtype.ext
      show sumMap X ⟨c, ((), ptSeq k)⟩ = (s k).1
      rw [sumMap_point]
      show shiftSeq p.1 (fun k => (s k).1) (k + 1) = (s k).1
      rw [shiftSeq_succ]
    rw [hDk]
    exact hs k
  have hgD0 : M.restrictPreimage (sumMap X) D0 = p := by
    apply Subtype.ext
    show sumMap X ⟨c, ((), zeroSeq)⟩ = p.1
    rw [sumMap_zero]
    exact shiftSeq_zero p.1 (fun k => (s k).1)
  rwa [hgD0] at hmemA

private theorem isQuotientMapping_restrict_of_sequential {X : Type u} [TopologicalSpace X]
    (M : Set X) (hM : IsSequentialSpace ↥M) :
    IsQuotientMapping (M.restrictPreimage (sumMap X)) := by
  have : SequentialSpace ↥M := isSequentialSpace_iff.1 hM
  have hc : Continuous (M.restrictPreimage (sumMap X)) := (continuous_sumMap X).restrictPreimage
  exact isQuotientMapping_iff.2 ⟨hc, isQuotientMap_of_closed hc (restrict_surjective M)
    fun A hA => restrict_isClosed M A hA⟩


/-- Engelking 2.4.G (a). The image of a sequential space under a quotient mapping is sequential. -/
theorem isSequentialSpace_of_isQuotientMapping {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}
    (hX : IsSequentialSpace X) (hf : IsQuotientMapping f) : IsSequentialSpace Y := by
  have : SequentialSpace X := isSequentialSpace_iff.1 hX
  exact isSequentialSpace_iff.2 (isQuotientMapping_iff.1 hf).2.sequentialSpace

-- The co-countable extension of a discrete set: a set containing `none` is open iff its
-- complement in the remaining points is countable.
private abbrev cocExt (α : Type u) : TopologicalSpace (Option α) where
  IsOpen U := none ∈ U → {x : α | some x ∉ U}.Countable
  isOpen_univ := fun _ => by simp
  isOpen_inter := by
    intro s t hs ht hn
    have hsub : {x : α | some x ∉ s ∩ t} ⊆ {x : α | some x ∉ s} ∪ {x : α | some x ∉ t} := by
      intro x hx
      by_contra hc
      simp only [Set.mem_union, Set.mem_ofPred_eq, not_or, not_not] at hc
      exact hx ⟨hc.1, hc.2⟩
    exact ((hs hn.1).union (ht hn.2)).mono hsub
  isOpen_sUnion := by
    intro S hS hn
    obtain ⟨U, hU, hnU⟩ := Set.mem_sUnion.1 hn
    have hsub : {x : α | some x ∉ ⋃₀ S} ⊆ {x : α | some x ∉ U} :=
      fun x hx hxU => hx (Set.mem_sUnion_of_mem hxU hU)
    exact (hS U hU hnU).mono hsub

private theorem not_countable_ulift :
    ¬ (Set.univ : Set (ULift.{u} ℝ)).Countable := by
  intro h
  apply Cardinal.not_countable_real
  rw [Set.countable_univ_iff] at h ⊢
  exact Countable.of_equiv _ Equiv.ulift

private theorem discrete_bot (Z : Type*) : @DiscreteTopology Z ⊥ :=
  @DiscreteTopology.mk Z ⊥ rfl

private theorem seq_of_discrete {Z : Type*} [TopologicalSpace Z] [DiscreteTopology Z] :
    IsSequentialSpace Z :=
  isSequentialSpace_iff.2 ⟨fun s _ => isClosed_discrete s⟩

/-- Engelking 2.4.G (a), remark. The image of a sequential space under a continuous mapping need
not be sequential: there is a continuous surjection from a sequential space onto a non-sequential
space. -/
theorem exists_continuous_surjection_not_sequential :
    ∃ (X : Type u) (Y : Type u) (_ : TopologicalSpace X) (_ : TopologicalSpace Y)
      (f : X → Y), IsSequentialSpace X ∧ Continuous f ∧ Function.Surjective f ∧
        ¬ IsSequentialSpace Y := by
  refine ⟨Option (ULift.{u} ℝ), Option (ULift.{u} ℝ), ⊥, cocExt (ULift.{u} ℝ), id, ?_, ?_, ?_, ?_⟩
  · exact @seq_of_discrete (Option (ULift.{u} ℝ)) ⊥ (discrete_bot _)
  · refine continuous_def.2 fun U _ => ?_
    exact @isOpen_discrete (Option (ULift.{u} ℝ)) ⊥ (discrete_bot _) _
  · exact Function.surjective_id
  · let _ : TopologicalSpace (Option (ULift.{u} ℝ)) := cocExt (ULift.{u} ℝ)
    intro h
    have hS : SequentialSpace (Option (ULift.{u} ℝ)) := isSequentialSpace_iff.1 h
    -- the set of all non-`none` points is sequentially closed
    have hA : IsSeqClosed {x : Option (ULift.{u} ℝ) | x ≠ none} := by
      intro x p hx hp
      by_contra hpA
      have hpn : p = none := by
        by_contra hne
        exact hpA hne
      subst hpn
      let U : Set (Option (ULift.{u} ℝ)) := {y | ∀ n, y ≠ x n}
      have hUo : IsOpen[cocExt (ULift.{u} ℝ)] U := by
        intro hnoneU
        have hsing : ∀ n : ℕ, {a : ULift.{u} ℝ | some a = x n}.Subsingleton := by
          intro n a ha b hb
          simp only [Set.mem_ofPred_eq] at ha hb
          exact Option.some_injective _ (ha.trans hb.symm)
        have hsub : {a : ULift.{u} ℝ | some a ∉ U} ⊆
            ⋃ n : ℕ, {a : ULift.{u} ℝ | some a = x n} := by
          intro a ha
          simp only [U, Set.mem_ofPred_eq, not_forall, not_not] at ha
          obtain ⟨n, hn⟩ := ha
          exact Set.mem_iUnion.2 ⟨n, hn⟩
        exact Set.Countable.mono hsub
          (Set.countable_iUnion fun n => (hsing n).finite.countable)
      obtain ⟨n, hn⟩ := (hp.eventually (hUo.mem_nhds (fun m heq => hx m heq.symm))).exists
      exact hn n rfl
    have hcl := hS.isClosed_of_seq _ hA
    have hn : (none : Option (ULift.{u} ℝ)) ∈ {x : Option (ULift.{u} ℝ) | x ≠ none}ᶜ :=
      fun h' => h' rfl
    have hcount := hcl.isOpen_compl hn
    exact not_countable_ulift (hcount.mono fun x _ => fun hx => hx (Option.some_ne_none x))

/-- Engelking 2.4.G (a). The image of a Fréchet space under a hereditarily quotient mapping is a
Fréchet space. -/
theorem isFrechetSpace_of_isHereditarilyQuotient {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}
    (hX : IsFrechetSpace X) (hf : IsHereditarilyQuotient f) : IsFrechetSpace Y := by
  obtain ⟨_, _, hq⟩ := hf
  apply frechet_of_hereditarily_sequential
  intro B
  exact isSequentialSpace_of_isQuotientMapping (frechet_isSequential (frechet_subspace hX _))
    (hq B)

/-- Engelking 2.4.G (a), remark. The image of a Fréchet space under a quotient mapping need not be
a Fréchet space. -/
theorem exists_isQuotientMapping_not_frechet :
    ∃ (X : Type u) (Y : Type u) (_ : TopologicalSpace X) (_ : TopologicalSpace Y)
      (f : X → Y), IsFrechetSpace X ∧ IsQuotientMapping f ∧ ¬ IsFrechetSpace Y := by
  -- A universe-`u` copy of the sequential, non-Fréchet space of Example 1.6.19.
  let hu : ULift.{u} Example1619Space ≃ₜ Example1619Space := Homeomorph.ulift
  have hseq : IsSequentialSpace (ULift.{u} Example1619Space) :=
    isSequentialSpace_of_isQuotientMapping isSequentialSpace_example1619
      (isQuotientMapping_iff.2 ⟨hu.symm.continuous, hu.symm.isQuotientMap⟩)
  have hnf : ¬ IsFrechetSpace (ULift.{u} Example1619Space) := by
    intro h
    apply not_isFrechetSpace_example1619
    have : FrechetUrysohnSpace (ULift.{u} Example1619Space) := isFrechetSpace_iff.1 h
    exact isFrechetSpace_iff.2 (Topology.IsInducing.frechetUrysohnSpace hu.symm.isInducing)
  exact ⟨Σ _ : SeqCode (ULift.{u} Example1619Space), Unit × ConvergentSeqPts,
    ULift.{u} Example1619Space, inferInstance, inferInstance,
    sumMap (ULift.{u} Example1619Space), isFrechetSpace_iff.2 inferInstance,
    (by have := isSequentialSpace_iff.1 hseq; exact isQuotientMapping_sumMap_aux _), hnf⟩

/-- Engelking 2.4.G (b). For a sequential space `X`, the combined mapping `f_X` of the sum of the
spaces `X_c` onto `X` is a quotient mapping. -/
theorem isQuotientMapping_sumMap {X : Type u} [TopologicalSpace X] (hX : IsSequentialSpace X) :
    IsQuotientMapping (sumMap X) := by
  have := isSequentialSpace_iff.1 hX
  exact isQuotientMapping_sumMap_aux X

/-- Engelking 2.4.G (b). Sequential spaces are exactly the images of first-countable spaces under
quotient mappings. -/
theorem isSequentialSpace_iff_exists_firstCountable_isQuotientMapping {X : Type u}
    [TopologicalSpace X] :
    IsSequentialSpace X ↔
      ∃ (Y : Type u) (_ : TopologicalSpace Y) (f : Y → X),
        FirstCountable Y ∧ IsQuotientMapping f := by
  constructor
  · intro hX
    exact ⟨Σ _ : SeqCode X, Unit × ConvergentSeqPts, inferInstance, sumMap X,
      firstCountable_iff.2 inferInstance, isQuotientMapping_sumMap hX⟩
  · rintro ⟨Y, inst, f, hY, hf⟩
    have := firstCountable_iff.1 hY
    exact isSequentialSpace_of_isQuotientMapping firstCountableTopology_isSequential hf

/-- Engelking 2.4.G (b). For a subspace `M` of a sequential space `X`, `M` is sequential if and only
if the restriction of `f_X` to `f_X⁻¹(M) → M` is a quotient mapping. -/
theorem isSequentialSpace_subspace_iff_isQuotientMapping_restrictPreimage {X : Type u}
    [TopologicalSpace X] (hX : IsSequentialSpace X) (M : Set X) :
    IsSequentialSpace M ↔ IsQuotientMapping (M.restrictPreimage (sumMap X)) := by
  have _ := hX
  constructor
  · intro hM
    exact isQuotientMapping_restrict_of_sequential M hM
  · intro hq
    exact isSequentialSpace_of_isQuotientMapping
      (firstCountableTopology_isSequential (Z := ↥(sumMap X ⁻¹' M))) hq

/-- Engelking 2.4.G (b). A space is hereditarily sequential if and only if it is a Fréchet space. -/
theorem isHereditarily_isSequentialSpace_iff_isFrechetSpace {X : Type u} [TopologicalSpace X] :
    IsHereditarily IsSequentialSpace X ↔ IsFrechetSpace X := by
  constructor
  · intro h
    exact frechet_of_hereditarily_sequential h
  · intro h M
    exact frechet_isSequential (frechet_subspace h M)

/-- Engelking 2.4.G (b). Fréchet spaces are exactly the images of first-countable spaces under
hereditarily quotient mappings. -/
theorem isFrechetSpace_iff_exists_firstCountable_isHereditarilyQuotient {X : Type u}
    [TopologicalSpace X] :
    IsFrechetSpace X ↔
      ∃ (Y : Type u) (_ : TopologicalSpace Y) (f : Y → X),
        FirstCountable Y ∧ IsHereditarilyQuotient f := by
  constructor
  · intro hX
    have hH : ∀ B : Set X, IsSequentialSpace ↥B :=
      isHereditarily_isSequentialSpace_iff_isFrechetSpace.2 hX
    refine ⟨Σ _ : SeqCode X, Unit × ConvergentSeqPts, inferInstance, sumMap X,
      firstCountable_iff.2 inferInstance, ?_⟩
    exact isHereditarilyQuotient_iff.2 ⟨continuous_sumMap X, sumMap_surjective X, fun B =>
      (isQuotientMapping_iff.1 (isQuotientMapping_restrict_of_sequential B (hH B))).2⟩
  · rintro ⟨Y, inst, f, hY, hf⟩
    have := firstCountable_iff.1 hY
    obtain ⟨_, _, hq⟩ := hf
    apply frechet_of_hereditarily_sequential
    intro M
    exact isSequentialSpace_of_isQuotientMapping
      (firstCountableTopology_isSequential (Z := ↥(f ⁻¹' M))) (hq M)

/-! Part (c). Notation: `E := Example1417Space`, `f := example1417Map`, `N := posIntegers`. -/

private lemma c_nonint (i j : ℕ) (hj : 2 ≤ j) : ((i : ℝ) + 1 / (j : ℝ)) ∉ posIntegers := by
  rintro ⟨n, _hn, hx⟩
  have hjR : (0 : ℝ) < (j : ℝ) := by
    have : (2 : ℝ) ≤ j := by exact_mod_cast hj
    linarith
  have hjpos : (0 : ℝ) < 1 / (j : ℝ) := one_div_pos.mpr hjR
  have hjlt : 1 / (j : ℝ) < 1 := by
    rw [div_lt_one hjR]
    have : (2 : ℝ) ≤ j := by exact_mod_cast hj
    linarith
  have h0 : (0 : ℝ) < (((n : ℤ) - (i : ℤ) : ℤ) : ℝ) := by
    push_cast
    linarith
  have h1 : (((n : ℤ) - (i : ℤ) : ℤ) : ℝ) < 1 := by
    push_cast
    linarith
  have h0' : (0 : ℤ) < (n : ℤ) - (i : ℤ) := by exact_mod_cast h0
  have h1' : (n : ℤ) - (i : ℤ) < 1 := by exact_mod_cast h1
  omega

private lemma c_one_mem : (1 : ℝ) ∈ posIntegers := ⟨1, Nat.one_pos, by norm_num⟩

private lemma c_cont : Continuous example1417Map := continuous_coinduced_rng

private lemma c_f_eq (x y : ℝ) :
    example1417Map x = example1417Map y ↔ (x = y ∨ (x ∈ posIntegers ∧ y ∈ posIntegers)) := by
  by_cases hx : x ∈ posIntegers <;> by_cases hy : y ∈ posIntegers
  · rw [example1417Map_of_mem hx, example1417Map_of_mem hy]
    exact ⟨fun _ => Or.inr ⟨hx, hy⟩, fun _ => rfl⟩
  · rw [example1417Map_of_mem hx, example1417Map_of_not_mem hy]
    constructor
    · intro h
      cases h
    · rintro (h | ⟨-, h⟩)
      · exact absurd (h ▸ hx) hy
      · exact absurd h hy
  · rw [example1417Map_of_not_mem hx, example1417Map_of_mem hy]
    constructor
    · intro h
      cases h
    · rintro (h | ⟨h, -⟩)
      · exact absurd (h ▸ hy) hx
      · exact absurd h hx
  · rw [example1417Map_of_not_mem hx, example1417Map_of_not_mem hy]
    constructor
    · intro h
      exact Or.inl (congrArg Subtype.val (Option.some.inj h))
    · rintro (h | ⟨h, -⟩)
      · subst h
        rfl
      · exact absurd h hx

private lemma c_f_surj (y : Example1417Space) : ∃ c : ℝ, example1417Map c = y := by
  rcases y with _ | ⟨b, hb⟩
  · exact ⟨1, example1417Map_of_mem c_one_mem⟩
  · exact ⟨b, example1417Map_of_not_mem hb⟩

private lemma c_mem_of_img (U : Set ℝ) (hN : posIntegers ⊆ U) {x : ℝ}
    (hx : example1417Map x ∈ example1417Map '' U) : x ∈ U := by
  obtain ⟨u, hu, hux⟩ := hx
  rcases (c_f_eq u x).1 hux with h | ⟨-, h2⟩
  · rw [h] at hu
    exact hu
  · exact hN h2

private lemma c_mem_of_img' (U : Set ℝ) (hD : ∀ x ∈ U, x ∉ posIntegers) {x : ℝ}
    (hx : example1417Map x ∈ example1417Map '' U) : x ∈ U := by
  obtain ⟨u, hu, hux⟩ := hx
  rcases (c_f_eq u x).1 hux with h | ⟨h1, -⟩
  · rw [h] at hu
    exact hu
  · exact absurd h1 (hD u hu)

private lemma c_open_sub (U : Set ℝ) (hU : IsOpen U) (hN : posIntegers ⊆ U) :
    IsOpen (example1417Map '' U) := by
  apply isOpen_coinduced.2
  have hpre : example1417Map ⁻¹' (example1417Map '' U) = U := by
    ext x
    constructor
    · intro hx
      exact c_mem_of_img U hN hx
    · intro hx
      exact ⟨x, hx, rfl⟩
  rw [hpre]
  exact hU

private lemma c_open_disj (U : Set ℝ) (hU : IsOpen U) (hD : ∀ x ∈ U, x ∉ posIntegers) :
    IsOpen (example1417Map '' U) := by
  apply isOpen_coinduced.2
  have hpre : example1417Map ⁻¹' (example1417Map '' U) = U := by
    ext x
    constructor
    · intro hx
      exact c_mem_of_img' U hD hx
    · intro hx
      exact ⟨x, hx, rfl⟩
  rw [hpre]
  exact hU

private lemma c_eventually_const (k : ℕ → ℕ) (c : ℝ)
    (h : Tendsto (fun n => (k n : ℝ)) atTop (𝓝 c)) :
    ∃ K : ℕ, ∀ᶠ n in atTop, k n = K := by
  have hball : ∀ᶠ n in atTop, dist ((k n : ℝ)) c < 1 / 2 :=
    h.eventually (Metric.ball_mem_nhds c (show (0 : ℝ) < 1 / 2 by norm_num))
  obtain ⟨N0, hN0⟩ := Filter.eventually_atTop.1 hball
  refine ⟨k N0, Filter.eventually_atTop.2 ⟨N0, fun n hn => ?_⟩⟩
  have h1 := hN0 n hn
  have h2 := hN0 N0 le_rfl
  rw [Real.dist_eq] at h1 h2
  have h3 : |(k n : ℝ) - (k N0 : ℝ)| < 1 := by
    have := abs_sub_le (k n : ℝ) c (k N0 : ℝ)
    rw [abs_sub_comm c] at this
    linarith
  have h4 := abs_sub_lt_iff.1 h3
  have h5 : (k n : ℝ) < (k N0 : ℝ) + 1 := by linarith [h4.1]
  have h6 : (k N0 : ℝ) < (k n : ℝ) + 1 := by linarith [h4.2]
  have h7 : k n < k N0 + 1 := by exact_mod_cast h5
  have h8 : k N0 < k n + 1 := by exact_mod_cast h6
  omega

private lemma c_frechet_Y : IsFrechetSpace Example1417Space := by
  unfold IsFrechetSpace
  intro A x hx
  have key : ∃ c : ℝ, example1417Map c = x ∧ c ∈ closure (example1417Map ⁻¹' A) := by
    rcases x with _ | ⟨b, hb⟩
    · by_contra hno
      have hcl : ∀ m : ℝ, m ∈ posIntegers → m ∉ closure (example1417Map ⁻¹' A) :=
        fun m hm hmc => hno ⟨m, example1417Map_of_mem hm, hmc⟩
      have hr : ∀ m : ℝ, ∃ r > 0, m ∈ posIntegers →
          Metric.ball m r ∩ (example1417Map ⁻¹' A) = ∅ := by
        intro m
        by_cases hm : m ∈ posIntegers
        · obtain ⟨r, hr0, hball⟩ :=
            Metric.isOpen_iff.1 isClosed_closure.isOpen_compl m (hcl m hm)
          refine ⟨r, hr0, fun _ => ?_⟩
          refine Set.eq_empty_iff_forall_notMem.2 fun y hy => ?_
          exact hball hy.1 (subset_closure hy.2)
        · exact ⟨1, one_pos, fun h => absurd h hm⟩
      choose r hr0 hrA using hr
      set U : Set ℝ := ⋃ m ∈ posIntegers, Metric.ball m (r m) with hUdef
      have hUo : IsOpen U := isOpen_biUnion fun m _ => Metric.isOpen_ball
      have hNU : posIntegers ⊆ U := fun m hm =>
        Set.mem_biUnion hm (Metric.mem_ball_self (hr0 m))
      have hUA : U ∩ (example1417Map ⁻¹' A) = ∅ := by
        refine Set.eq_empty_iff_forall_notMem.2 fun y hy => ?_
        obtain ⟨hyU, hyA⟩ := hy
        obtain ⟨m, hm, hym⟩ := Set.mem_iUnion₂.1 hyU
        have hmem : y ∈ Metric.ball m (r m) ∩ (example1417Map ⁻¹' A) := ⟨hym, hyA⟩
        rw [hrA m hm] at hmem
        exact hmem
      have hG := c_open_sub U hUo hNU
      have hnoneG : (none : Example1417Space) ∈ example1417Map '' U :=
        ⟨1, hNU c_one_mem, example1417Map_of_mem c_one_mem⟩
      obtain ⟨y, ⟨u, hu, rfl⟩, hyA⟩ := mem_closure_iff.1 hx _ hG hnoneG
      have hmem : u ∈ U ∩ (example1417Map ⁻¹' A) := ⟨hu, hyA⟩
      rw [hUA] at hmem
      exact hmem
    · refine ⟨b, example1417Map_of_not_mem hb, ?_⟩
      by_contra hbc
      have hWo : IsOpen ((closure (example1417Map ⁻¹' A))ᶜ ∩ (posIntegers)ᶜ) :=
        isClosed_closure.isOpen_compl.inter isClosed_posIntegers.isOpen_compl
      have hG := c_open_disj _ hWo (fun z hz => hz.2)
      have hmemG : (some ⟨b, hb⟩ : Example1417Space) ∈
          example1417Map '' ((closure (example1417Map ⁻¹' A))ᶜ ∩ (posIntegers)ᶜ) :=
        ⟨b, ⟨hbc, hb⟩, example1417Map_of_not_mem hb⟩
      obtain ⟨y, ⟨u, hu, rfl⟩, hyA⟩ := mem_closure_iff.1 hx _ hG hmemG
      exact hu.1 (subset_closure (show u ∈ example1417Map ⁻¹' A from hyA))
  obtain ⟨c, hc, hcl⟩ := key
  obtain ⟨t, ht, htl⟩ := mem_closure_iff_seq_limit.1 hcl
  refine ⟨fun n => example1417Map (t n), fun n => ht n, ?_⟩
  rw [mem_seqLim_iff, ← hc]
  exact (c_cont.tendsto c).comp htl

private lemma c_t1_Y : T1Space Example1417Space := by
  refine ⟨fun y => ?_⟩
  obtain ⟨c, rfl⟩ := c_f_surj y
  have h := example1417Map_isClosedMapping.2 _ (isClosed_singleton (x := c))
  rwa [Set.image_singleton] at h

private lemma c_normal_Y : IsNormalSpace Example1417Space := by
  unfold IsNormalSpace
  refine ⟨c_t1_Y, fun A B hA hB hAB => ?_⟩
  have hA' : IsClosed (example1417Map ⁻¹' A) := (isClosed_example1417_iff A).1 hA
  have hB' : IsClosed (example1417Map ⁻¹' B) := (isClosed_example1417_iff B).1 hB
  have hd : Disjoint (example1417Map ⁻¹' A) (example1417Map ⁻¹' B) :=
    Disjoint.preimage _ (Set.disjoint_iff_inter_eq_empty.2 hAB)
  obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ := NormalSpace.normal _ _ hA' hB' hd
  have hOA : IsOpen ((example1417Map '' Uᶜ)ᶜ) :=
    (example1417Map_isClosedMapping.2 _ hU.isClosed_compl).isOpen_compl
  have hOB : IsOpen ((example1417Map '' Vᶜ)ᶜ) :=
    (example1417Map_isClosedMapping.2 _ hV.isClosed_compl).isOpen_compl
  refine ⟨(example1417Map '' Uᶜ)ᶜ, (example1417Map '' Vᶜ)ᶜ, hOA, hOB, ?_, ?_, ?_⟩
  · intro a ha hmem
    obtain ⟨c, hcU, hca⟩ := hmem
    have hcA : c ∈ example1417Map ⁻¹' A := by
      show example1417Map c ∈ A
      rw [hca]
      exact ha
    exact hcU (hAU hcA)
  · intro a ha hmem
    obtain ⟨c, hcV, hca⟩ := hmem
    have hcB : c ∈ example1417Map ⁻¹' B := by
      show example1417Map c ∈ B
      rw [hca]
      exact ha
    exact hcV (hBV hcB)
  · refine Set.eq_empty_iff_forall_notMem.2 fun y hy => ?_
    obtain ⟨hyA, hyB⟩ := hy
    obtain ⟨c, rfl⟩ := c_f_surj y
    have hcU : c ∈ U := by
      by_contra h
      exact hyA ⟨c, h, rfl⟩
    have hcV : c ∈ V := by
      by_contra h
      exact hyB ⟨c, h, rfl⟩
    exact Set.disjoint_left.1 hUV hcU hcV

/-- Part (c) sequential argument: the set `S = f(F)` is sequentially closed in `X × E`. -/
private lemma c_seq_closed (s : ℕ → Ex2420X1 × Example1417Space)
    (hs : ∀ n, s n ∈ ex2420Map '' ex2420F) (w : Ex2420X1 × Example1417Space)
    (hw : Tendsto s atTop (𝓝 w)) : w ∈ ex2420Map '' ex2420F := by
  obtain ⟨α, β⟩ := w
  have hrep : ∀ n, ∃ i j : ℕ, 2 ≤ i ∧ 2 ≤ j ∧ (((s n).1 : Ex2420X1) : ℝ) =
      1 / (i : ℝ) + Real.pi / (j : ℝ) ∧
      (s n).2 = example1417Map ((i : ℝ) + 1 / (j : ℝ)) := by
    intro n
    obtain ⟨q, ⟨i, j, hi, hj, hq1, hq2⟩, hq⟩ := hs n
    refine ⟨i, j, hi, hj, ?_, ?_⟩
    · rw [← hq]
      exact hq1
    · rw [← hq]
      show example1417Map q.2 = _
      rw [hq2]
  choose I J hI hJ hA hB using hrep
  have hI2 : ∀ n, (2 : ℝ) ≤ I n := fun n => by exact_mod_cast hI n
  have hJ2 : ∀ n, (2 : ℝ) ≤ J n := fun n => by exact_mod_cast hJ n
  have hepos : ∀ n, 0 < 1 / (J n : ℝ) := fun n => by
    have := hJ2 n
    positivity
  have hehalf : ∀ n, 1 / (J n : ℝ) ≤ 1 / 2 := fun n =>
    one_div_le_one_div_of_le (by norm_num) (hJ2 n)
  have hsA : Tendsto (fun n => 1 / (I n : ℝ) + Real.pi / (J n : ℝ)) atTop (𝓝 (α : ℝ)) := by
    have h1 : Tendsto (fun n => (s n).1) atTop (𝓝 α) := (continuous_fst.tendsto _).comp hw
    have h1r : Tendsto (fun n => ((s n).1 : ℝ)) atTop (𝓝 (α : ℝ)) :=
      (continuous_subtype_val.tendsto _).comp h1
    exact h1r.congr hA
  have hsB : Tendsto (fun n => example1417Map ((I n : ℝ) + 1 / (J n : ℝ))) atTop (𝓝 β) := by
    have h2 : Tendsto (fun n => (s n).2) atTop (𝓝 β) := (continuous_snd.tendsto _).comp hw
    exact h2.congr hB
  rcases β with _ | ⟨b, hb⟩
  · -- the point `(α, f(1))`-type limit: the `none` coordinate
    exfalso
    have hev : ∀ η : ℝ, 0 < η → η ≤ 1 / 2 → ∀ᶠ n in atTop, 1 / (J n : ℝ) < η := by
      intro η hη0 hη1
      have hUo : IsOpen (⋃ m : ℕ, Metric.ball (m : ℝ) η) :=
        isOpen_iUnion fun m => Metric.isOpen_ball
      have hNU : posIntegers ⊆ ⋃ m : ℕ, Metric.ball (m : ℝ) η := by
        rintro z ⟨m, hm, rfl⟩
        exact Set.mem_iUnion.2 ⟨m, Metric.mem_ball_self hη0⟩
      have hG := c_open_sub _ hUo hNU
      have hnone : (none : Example1417Space) ∈
          example1417Map '' (⋃ m : ℕ, Metric.ball (m : ℝ) η) :=
        ⟨1, hNU c_one_mem, example1417Map_of_mem c_one_mem⟩
      refine (hsB.eventually (hG.mem_nhds hnone)).mono fun n hn => ?_
      have htU := c_mem_of_img _ hNU hn
      obtain ⟨m, hm⟩ := Set.mem_iUnion.1 htU
      rw [Metric.mem_ball, Real.dist_eq] at hm
      obtain ⟨hm1, hm2⟩ := abs_lt.1 hm
      have hmI : m = I n := by
        by_contra hne
        rcases Nat.lt_or_gt_of_ne hne with h | h
        · have h' : ((m + 1 : ℕ) : ℝ) ≤ (I n : ℝ) := Nat.cast_le.2 h
          push_cast at h'
          linarith [hepos n]
        · have h' : ((I n + 1 : ℕ) : ℝ) ≤ (m : ℝ) := Nat.cast_le.2 h
          push_cast at h'
          linarith [hehalf n]
      subst hmI
      linarith [hepos n]
    have hE0 : Tendsto (fun n => 1 / (J n : ℝ)) atTop (𝓝 0) := by
      rw [Metric.tendsto_nhds]
      intro ε hε
      refine (hev (min ε (1 / 2)) (lt_min hε (by norm_num)) (min_le_right _ _)).mono
        fun n hn => ?_
      rw [Real.dist_eq, sub_zero, abs_of_pos (hepos n)]
      exact lt_of_lt_of_le hn (min_le_left _ _)
    have hπ0 : Tendsto (fun n => Real.pi / (J n : ℝ)) atTop (𝓝 0) := by
      have := hE0.const_mul Real.pi
      rw [mul_zero] at this
      exact this.congr (fun n => mul_one_div _ _)
    have hI0 : Tendsto (fun n => 1 / (I n : ℝ)) atTop (𝓝 (α : ℝ)) := by
      have := hsA.sub hπ0
      rw [sub_zero] at this
      exact this.congr (fun n => add_sub_cancel_right _ _)
    by_cases hα : (α : ℝ) = 0
    · rw [hα] at hI0
      have hbig : ∀ K : ℕ, ∀ᶠ n in atTop, (K : ℝ) < I n := by
        intro K
        have hpos : (0 : ℝ) < 1 / ((K : ℝ) + 1) := by positivity
        have hK : (0 : ℝ) < (K : ℝ) + 1 := by positivity
        refine (hI0.eventually (Iio_mem_nhds hpos)).mono fun n hn => ?_
        have h1 := (one_div_lt_one_div (by linarith [hI2 n] : (0 : ℝ) < I n) hK).1 hn
        linarith
      have hlf : LocallyFinite
          (fun n => ({(I n : ℝ) + 1 / (J n : ℝ)} : Set ℝ)) := by
        intro x
        refine ⟨Metric.ball x 1, Metric.ball_mem_nhds x one_pos, ?_⟩
        obtain ⟨N0, hN0⟩ := Filter.eventually_atTop.1 (hbig ⌈x + 1⌉₊)
        apply (Set.finite_lt_nat N0).subset
        intro n hn
        obtain ⟨z, hz⟩ := hn
        have hz1 : z ∈ ({(I n : ℝ) + 1 / (J n : ℝ)} : Set ℝ) := hz.1
        have hz2 : z ∈ Metric.ball x 1 := hz.2
        rw [Set.mem_singleton_iff] at hz1
        subst hz1
        rw [Metric.mem_ball, Real.dist_eq] at hz2
        have h1 := (abs_lt.1 hz2).2
        show n < N0
        by_contra hcon
        rw [not_lt] at hcon
        have hbigK := hN0 n hcon
        have hceil : x + 1 ≤ (⌈x + 1⌉₊ : ℝ) := Nat.le_ceil _
        linarith [hepos n]
      have hcl : IsClosed (Set.range (fun n => (I n : ℝ) + 1 / (J n : ℝ))) := by
        rw [← Set.iUnion_singleton_eq_range]
        exact LocallyFinite.isClosed_iUnion hlf (fun n => isClosed_singleton)
      have hNU : posIntegers ⊆ (Set.range (fun n => (I n : ℝ) + 1 / (J n : ℝ)))ᶜ := by
        rintro z hz ⟨n, hn⟩
        have hz' : (I n : ℝ) + 1 / (J n : ℝ) ∈ posIntegers := by
          rw [show (I n : ℝ) + 1 / (J n : ℝ) = z from hn]
          exact hz
        exact c_nonint (I n) (J n) (hJ n) hz'
      have hG := c_open_sub _ hcl.isOpen_compl hNU
      have hnone : (none : Example1417Space) ∈
          example1417Map '' (Set.range (fun n => (I n : ℝ) + 1 / (J n : ℝ)))ᶜ :=
        ⟨1, hNU c_one_mem, example1417Map_of_mem c_one_mem⟩
      obtain ⟨n, hn⟩ := (hsB.eventually (hG.mem_nhds hnone)).exists
      have htU := c_mem_of_img _ hNU hn
      exact htU ⟨n, rfl⟩
    · have hinv : Tendsto (fun n => (I n : ℝ)) atTop (𝓝 ((α : ℝ))⁻¹) := by
        have := hI0.inv₀ hα
        exact this.congr (fun n => by rw [one_div, inv_inv])
      obtain ⟨M, hM⟩ := c_eventually_const (fun n => I n) _ hinv
      have hc : Tendsto (fun n => 1 / (I n : ℝ)) atTop (𝓝 (1 / (M : ℝ))) :=
        tendsto_const_nhds.congr' (hM.mono fun n hn => by
          show (1 / (M : ℝ)) = 1 / (I n : ℝ)
          rw [hn])
      have hαM : (α : ℝ) = 1 / (M : ℝ) := tendsto_nhds_unique hI0 hc
      obtain ⟨n0, hn0⟩ := hM.exists
      have hM2 : (2 : ℝ) ≤ M := by
        rw [← hn0]
        exact hI2 n0
      have hM2' : 2 ≤ M := by exact_mod_cast hM2
      have hmemα : ∀ n : ℕ, 2 ≤ n → (α : ℝ) ≠ 1 / (n : ℝ) := α.2
      exact hmemα M hM2' hαM
  · -- the point `some b` with `b ∉ N`
    have hB1 : Tendsto (fun n => (I n : ℝ) + 1 / (J n : ℝ)) atTop (𝓝 b) := by
      obtain ⟨ρ, hρ, hρball⟩ := Metric.isOpen_iff.1 isClosed_posIntegers.isOpen_compl b hb
      rw [Metric.tendsto_nhds]
      intro ε hε
      have hδ : 0 < min ε ρ := lt_min hε hρ
      have hWN : ∀ x ∈ Metric.ball b (min ε ρ), x ∉ posIntegers := fun x hx hxN =>
        hρball (Metric.ball_subset_ball (min_le_right _ _) hx) hxN
      have hG := c_open_disj _ Metric.isOpen_ball hWN
      have hbG : (some ⟨b, hb⟩ : Example1417Space) ∈
          example1417Map '' Metric.ball b (min ε ρ) :=
        ⟨b, Metric.mem_ball_self hδ, example1417Map_of_not_mem hb⟩
      refine (hsB.eventually (hG.mem_nhds hbG)).mono fun n hn => ?_
      have hmem := c_mem_of_img' _ hWN hn
      exact lt_of_lt_of_le (Metric.mem_ball.1 hmem) (min_le_left _ _)
    have hb2 : (2 : ℝ) ≤ b :=
      ge_of_tendsto hB1 (Filter.Eventually.of_forall fun n => by linarith [hI2 n, hepos n])
    have hbN : ∀ m : ℕ, (m : ℝ) ≠ b := fun m hm => by
      apply hb
      refine ⟨m, ?_, hm.symm⟩
      have h2 : (2 : ℝ) ≤ m := by
        rw [hm]
        exact hb2
      have h3 : 2 ≤ m := by exact_mod_cast h2
      omega
    obtain ⟨m, hmle, hmlt⟩ : ∃ m : ℕ, (m : ℝ) < b ∧ b < (m : ℝ) + 1 := by
      refine ⟨⌊b⌋₊, ?_, Nat.lt_floor_add_one b⟩
      have h1 : ((⌊b⌋₊ : ℕ) : ℝ) ≤ b := Nat.floor_le (by linarith)
      exact lt_of_le_of_ne h1 (hbN _)
    have hδ1 := min_le_left (b - m) ((m : ℝ) + 1 - b)
    have hδ2 := min_le_right (b - m) ((m : ℝ) + 1 - b)
    have hδpos : 0 < min (b - m) ((m : ℝ) + 1 - b) := lt_min (by linarith) (by linarith)
    have hB3 : ∀ᶠ n in atTop, I n = m := by
      refine (hB1.eventually (Metric.ball_mem_nhds b hδpos)).mono fun n hn => ?_
      rw [Real.dist_eq] at hn
      obtain ⟨hn1, hn2⟩ := abs_lt.1 hn
      have hA1 : (I n : ℝ) < (m : ℝ) + 1 := by linarith [hepos n]
      have hA2 : (m : ℝ) < (I n : ℝ) + 1 := by linarith [hehalf n]
      have hA1' : I n < m + 1 := by exact_mod_cast hA1
      have hA2' : m < I n + 1 := by exact_mod_cast hA2
      omega
    have hB4 : Tendsto (fun n => 1 / (J n : ℝ)) atTop (𝓝 (b - m)) := by
      refine Tendsto.congr' ?_ (hB1.sub_const (m : ℝ))
      exact hB3.mono fun n hn => by
        show (I n : ℝ) + 1 / (J n : ℝ) - m = 1 / (J n : ℝ)
        rw [hn]
        ring
    have hbm : 0 < b - m := by linarith
    have hJinv : Tendsto (fun n => (J n : ℝ)) atTop (𝓝 ((b - m)⁻¹)) := by
      have := hB4.inv₀ hbm.ne'
      exact this.congr (fun n => by rw [one_div, inv_inv])
    obtain ⟨Jst, hJst⟩ := c_eventually_const J _ hJinv
    obtain ⟨n1, hn1⟩ := hJst.exists
    have hJst2 : 2 ≤ Jst := by
      rw [← hn1]
      exact hJ n1
    have hbJ : b - (m : ℝ) = 1 / (Jst : ℝ) := by
      have hc : Tendsto (fun n => 1 / (J n : ℝ)) atTop (𝓝 (1 / (Jst : ℝ))) :=
        tendsto_const_nhds.congr' (hJst.mono fun n hn => by
          show (1 / (Jst : ℝ)) = 1 / (J n : ℝ)
          rw [hn])
      exact tendsto_nhds_unique hB4 hc
    obtain ⟨n2, hn2⟩ := hB3.exists
    have hm2 : 2 ≤ m := by
      rw [← hn2]
      exact hI n2
    have hαval : (α : ℝ) = 1 / (m : ℝ) + Real.pi / (Jst : ℝ) := by
      have hc : Tendsto (fun n => 1 / (I n : ℝ) + Real.pi / (J n : ℝ)) atTop
          (𝓝 (1 / (m : ℝ) + Real.pi / (Jst : ℝ))) :=
        tendsto_const_nhds.congr' ((hB3.and hJst).mono fun n hn => by
          show (1 / (m : ℝ) + Real.pi / (Jst : ℝ)) = 1 / (I n : ℝ) + Real.pi / (J n : ℝ)
          rw [hn.1, hn.2])
      exact tendsto_nhds_unique hsA hc
    have hmem : ((α, b) : Ex2420X1 × ℝ) ∈ ex2420F :=
      ⟨m, Jst, hm2, hJst2, hαval, by
        show b = (m : ℝ) + 1 / (Jst : ℝ)
        linarith⟩
    refine ⟨(α, b), hmem, ?_⟩
    show (α, example1417Map b) = (α, some ⟨b, hb⟩)
    exact Prod.ext rfl (example1417Map_of_not_mem hb)

private lemma c_not_seq : ¬ IsSequentialSpace (Ex2420X1 × Example1417Space) := by
  intro h
  have hcl := (h (ex2420Map '' ex2420F)).2
    (fun s hs x hx => c_seq_closed s hs x (mem_seqLim_iff.1 hx))
  exact not_isClosed_image_ex2420F hcl

/-- Engelking 2.4.G (c). The Cartesian product of a normal second-countable space and a normal
Fréchet space need not be sequential. -/
theorem exists_prod_not_sequential_of_normal_secondCountable_frechet :
    ∃ (X : Type u) (Y : Type u) (_ : TopologicalSpace X) (_ : TopologicalSpace Y),
      IsNormalSpace X ∧ SecondCountable X ∧ IsNormalSpace Y ∧ IsFrechetSpace Y ∧
        ¬ IsSequentialSpace (X × Y) := by
  have hh : ULift.{u} Ex2420X1 × ULift.{u} Example1417Space ≃ₜ Ex2420X1 × Example1417Space :=
    Homeomorph.prodCongr Homeomorph.ulift Homeomorph.ulift
  refine ⟨ULift.{u} Ex2420X1, ULift.{u} Example1417Space, inferInstance, inferInstance,
    ?_, ?_, ?_, ?_, ?_⟩
  · exact isNormalSpace_iff_t4Space.2 inferInstance
  · exact secondCountable_iff.2 (Topology.IsInducing.secondCountableTopology
      Homeomorph.ulift.isInducing)
  · exact isNormalSpace_iff_t4Space.2
      (haveI := isNormalSpace_iff_t4Space.1 c_normal_Y; inferInstance)
  · exact isFrechetSpace_iff.2
      (haveI := isFrechetSpace_iff.1 c_frechet_Y
       Topology.IsInducing.frechetUrysohnSpace Homeomorph.ulift.isInducing)
  · intro hseq
    apply c_not_seq
    exact isSequentialSpace_of_isQuotientMapping hseq
      (isQuotientMapping_iff.2 ⟨hh.continuous, hh.isQuotientMap⟩)

end Engelking
