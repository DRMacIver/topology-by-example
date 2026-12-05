import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_6.I3_6_4
import Engelking.Ch3.S3_6.I3_6_8
open Set Topology Filter
namespace Engelking

-- LOCAL DEF
/-- Engelking 3.10.29 (local definition, LOCAL DEF). The image of the natural numbers inside `βℝ`: the points
`c n` of the Čech–Stone compactification of `ℝ` for `n : ℕ`, where `c` is the embedding of `ℝ` and `n` is cast to `ℝ`. -/
noncomputable def natImageInBetaReal_local_3_10_29 (hR : IsTychonoff ℝ) :
    Set (betaCompactification ℝ hR).Y :=
  range (fun n : ℕ => (betaCompactification ℝ hR).c (n : ℝ))

-- LOCAL DEF
/-- Engelking 3.10.29 (local definition, LOCAL DEF). The remainder `βℕ ∖ ℕ`, viewed inside `βℝ` as the closure of
the image of `ℕ` minus that image. -/
noncomputable def natRemainderInBetaReal_local_3_10_29 (hR : IsTychonoff ℝ) :
    Set (betaCompactification ℝ hR).Y :=
  closure (natImageInBetaReal_local_3_10_29 hR) \ natImageInBetaReal_local_3_10_29 hR

-- LOCAL DEF
/-- Engelking 3.10.29 (local definition, LOCAL DEF). The space `X = βℝ ∖ (βℕ ∖ ℕ)`, with the subspace topology
from `βℝ`. -/
abbrev Example3_10_29Space (hR : IsTychonoff ℝ) : Type :=
  ↥(natRemainderInBetaReal_local_3_10_29 hR)ᶜ

/-! ## Private helpers

Here `βℝ` is Mathlib's `StoneCech ℝ` with unit map `stoneCechUnit`, and `βℕ` is `StoneCech ℕ`. The book's
results 3.6.4 and 3.6.8 are not needed: the disjointness of closures of disjoint closed sets of `ℝ` in `βℝ`
is proved directly by Urysohn's lemma and the universal property of `βℝ`. -/

/-- The set of natural numbers, as a subset of `ℝ`. -/
private def natSet : Set ℝ := range (fun n : ℕ => (n : ℝ))

private theorem natCast_mem_natSet (n : ℕ) : (n : ℝ) ∈ natSet := Set.mem_range_self n

private theorem natSet_closed : IsClosed natSet := by
  unfold natSet
  exact Nat.isClosedEmbedding_coe_real.isClosed_range

private theorem natSet_countable : natSet.Countable := by
  unfold natSet
  exact Set.countable_range _

/-- Urysohn's lemma in the form with values in the unit interval. -/
private theorem urysohn_unitInterval {Z : Type*} [TopologicalSpace Z] [NormalSpace Z]
    {s t : Set Z} (hs : IsClosed s) (ht : IsClosed t) (hd : Disjoint s t) :
    ∃ φ : Z → unitInterval, Continuous φ ∧ (∀ z ∈ s, φ z = 0) ∧ (∀ z ∈ t, φ z = 1) := by
  obtain ⟨f, h0, h1, hI⟩ := exists_continuous_zero_one_of_isClosed hs ht hd
  exact ⟨fun z => ⟨f z, hI z⟩, f.continuous.subtype_mk _, fun z hz => Subtype.ext (h0 hz),
    fun z hz => Subtype.ext (h1 hz)⟩

/-- Disjoint closed sets of `ℝ` have disjoint closures in `βℝ`. -/
private theorem disjoint_closure_stoneCech {s t : Set ℝ} (hs : IsClosed s) (ht : IsClosed t)
    (hd : Disjoint s t) :
    Disjoint (closure (stoneCechUnit '' s)) (closure (stoneCechUnit '' t)) := by
  obtain ⟨φ, hφc, hφ0, hφ1⟩ := urysohn_unitInterval hs ht hd
  have hΦc : Continuous (stoneCechExtend hφc) := continuous_stoneCechExtend hφc
  have hΦu : ∀ r : ℝ, stoneCechExtend hφc (stoneCechUnit r) = φ r :=
    fun r => stoneCechExtend_stoneCechUnit hφc r
  have hcl0 : closure (stoneCechUnit '' s) ⊆ stoneCechExtend hφc ⁻¹' {0} := by
    refine closure_minimal ?_ (isClosed_singleton.preimage hΦc)
    rintro _ ⟨r, hr, rfl⟩
    show stoneCechExtend hφc (stoneCechUnit r) ∈ ({0} : Set unitInterval)
    rw [hΦu r, Set.mem_singleton_iff]
    exact hφ0 r hr
  have hcl1 : closure (stoneCechUnit '' t) ⊆ stoneCechExtend hφc ⁻¹' {1} := by
    refine closure_minimal ?_ (isClosed_singleton.preimage hΦc)
    rintro _ ⟨r, hr, rfl⟩
    show stoneCechExtend hφc (stoneCechUnit r) ∈ ({1} : Set unitInterval)
    rw [hΦu r, Set.mem_singleton_iff]
    exact hφ1 r hr
  refine Set.disjoint_left.2 fun p hp hq => ?_
  have h0 : stoneCechExtend hφc p = 0 := hcl0 hp
  have h1 : stoneCechExtend hφc p = 1 := hcl1 hq
  exact zero_ne_one (h0.symm.trans h1)

/-- The Čech–Stone unit map of `ℝ` is injective (Mathlib). -/
private theorem cR_injective : Function.Injective (stoneCechUnit : ℝ → StoneCech ℝ) :=
  injective_stoneCechUnit_of_t35Space

/-- The image of `ℕ` in `βℝ` is `c '' natSet`. -/
private theorem range_eq_image :
    range (fun n : ℕ => (stoneCechUnit (n : ℝ) : StoneCech ℝ)) = stoneCechUnit '' natSet := by
  unfold natSet
  exact Set.range_comp stoneCechUnit (fun n : ℕ => (n : ℝ))

private theorem natImage_eq (hR : IsTychonoff ℝ) :
    natImageInBetaReal_local_3_10_29 hR = stoneCechUnit '' natSet :=
  range_eq_image

private theorem remainder_eq (hR : IsTychonoff ℝ) :
    natRemainderInBetaReal_local_3_10_29 hR =
      closure (stoneCechUnit '' natSet) \ (stoneCechUnit '' natSet) := by
  unfold natRemainderInBetaReal_local_3_10_29
  rw [natImage_eq]
  rfl

/-- The points `c t` for `t : ℝ` lie outside the remainder `R`. -/
private theorem cR_mem_compl (R : Set (StoneCech ℝ))
    (hR : R = closure (stoneCechUnit '' natSet) \ (stoneCechUnit '' natSet)) (t : ℝ) :
    stoneCechUnit t ∈ Rᶜ := by
  intro hmem
  rw [hR] at hmem
  obtain ⟨hcl, hnot⟩ := hmem
  by_cases ht : t ∈ natSet
  · exact hnot ⟨t, ht, rfl⟩
  · have hd := disjoint_closure_stoneCech (s := {t}) isClosed_singleton natSet_closed
      (Set.disjoint_singleton_left.2 ht)
    exact Set.disjoint_left.1 hd (subset_closure (Set.mem_image_of_mem _ (Set.mem_singleton t))) hcl

/-- The copy of `ℕ` is closed in `βℝ ∖ R`. -/
private theorem closed_M (R : Set (StoneCech ℝ))
    (hR : R = closure (stoneCechUnit '' natSet) \ (stoneCechUnit '' natSet)) :
    IsClosed {x : ↥Rᶜ | (x : StoneCech ℝ) ∈ stoneCechUnit '' natSet} := by
  subst hR
  have hset : {x : ↥(closure (stoneCechUnit '' natSet) \ (stoneCechUnit '' natSet))ᶜ |
      (x : StoneCech ℝ) ∈ stoneCechUnit '' natSet} =
      Subtype.val ⁻¹' closure (stoneCechUnit '' natSet) := by
    ext x
    constructor
    · intro hx
      exact subset_closure hx
    · intro hx
      by_contra hn
      exact x.2 ⟨hx, hn⟩
  rw [hset]
  exact isClosed_closure.preimage continuous_subtype_val

private theorem nat_eq_of_mem_ball (m n : ℕ) (h : (m : ℝ) ∈ Metric.ball (n : ℝ) (1 / 2)) : m = n := by
  rw [Metric.mem_ball, Real.dist_eq] at h
  rcases lt_trichotomy m n with hlt | heq | hgt
  · have hle : (m : ℝ) + 1 ≤ n := by exact_mod_cast hlt
    have := (abs_sub_lt_iff.1 h).2
    linarith
  · exact heq
  · have hle : (n : ℝ) + 1 ≤ m := by exact_mod_cast hgt
    have := (abs_sub_lt_iff.1 h).1
    linarith

/-- The copy of `ℕ` is discrete as a subspace of `βℝ ∖ R`. -/
private theorem discrete_M (R : Set (StoneCech ℝ))
    (hR : R = closure (stoneCechUnit '' natSet) \ (stoneCechUnit '' natSet)) :
    DiscreteTopology ↥{x : ↥Rᶜ | (x : StoneCech ℝ) ∈ stoneCechUnit '' natSet} := by
  subst hR
  rw [discreteTopology_iff_isOpen_singleton]
  rintro ⟨x, hx⟩
  obtain ⟨s0, hs0, hcs0⟩ := hx
  obtain ⟨n0, rfl⟩ := hs0
  have hopen : IsOpen (Metric.ball ((n0 : ℕ) : ℝ) (1 / 2)) := Metric.isOpen_ball
  obtain ⟨W, hWo, hWV⟩ :=
    (isInducing_stoneCechUnit : Topology.IsInducing (stoneCechUnit : ℝ → StoneCech ℝ)).isOpen_iff.1 hopen
  have hcW : stoneCechUnit ((n0 : ℕ) : ℝ) ∈ W := by
    have : ((n0 : ℕ) : ℝ) ∈ stoneCechUnit ⁻¹' W := by
      rw [hWV]
      exact Metric.mem_ball_self (by norm_num)
    exact this
  rw [isOpen_induced_iff]
  refine ⟨Subtype.val ⁻¹' W, hWo.preimage continuous_subtype_val, ?_⟩
  ext ⟨y, hy⟩
  constructor
  · intro hyW
    obtain ⟨s, hs, hsy⟩ := hy
    obtain ⟨m, rfl⟩ := hs
    have hmW : ((m : ℕ) : ℝ) ∈ stoneCechUnit ⁻¹' W := by
      show stoneCechUnit ((m : ℕ) : ℝ) ∈ W
      rw [hsy]
      exact hyW
    rw [hWV] at hmW
    have hmn : m = n0 := nat_eq_of_mem_ball m n0 hmW
    rw [hmn] at hsy
    exact Subtype.ext (Subtype.ext (hsy.symm.trans hcs0))
  · intro h
    have hyx : y = x := congrArg Subtype.val h
    show (y : StoneCech ℝ) ∈ W
    rw [hyx, ← hcs0]
    exact hcW

/-- The copy of `ℕ` has cardinality `ℵ₀`. -/
private theorem card_M (R : Set (StoneCech ℝ))
    (hR : R = closure (stoneCechUnit '' natSet) \ (stoneCechUnit '' natSet)) :
    Cardinal.mk ↥{x : ↥Rᶜ | (x : StoneCech ℝ) ∈ stoneCechUnit '' natSet} = Cardinal.aleph0 := by
  have hmem : ∀ n : ℕ, stoneCechUnit (n : ℝ) ∈ Rᶜ := fun n => cR_mem_compl R hR (n : ℝ)
  let F : ℕ → ↥{x : ↥Rᶜ | (x : StoneCech ℝ) ∈ stoneCechUnit '' natSet} :=
    fun n => ⟨⟨stoneCechUnit (n : ℝ), hmem n⟩, Set.mem_image_of_mem _ (natCast_mem_natSet n)⟩
  have hinj : Function.Injective F := by
    intro n m h
    have h' : stoneCechUnit (n : ℝ) = stoneCechUnit (m : ℝ) :=
      congrArg (fun z => (z.1.1 : StoneCech ℝ)) h
    exact Nat.cast_injective (cR_injective h')
  have hsurj : Function.Surjective F := by
    rintro ⟨⟨z, hzR⟩, hz⟩
    obtain ⟨s, hs, hsz⟩ := hz
    obtain ⟨n, rfl⟩ := hs
    exact ⟨n, Subtype.ext (Subtype.ext hsz)⟩
  calc Cardinal.mk ↥{x : ↥Rᶜ | (x : StoneCech ℝ) ∈ stoneCechUnit '' natSet}
      = Cardinal.mk ℕ := (Cardinal.mk_congr (Equiv.ofBijective F ⟨hinj, hsurj⟩)).symm
    _ = Cardinal.aleph0 := Cardinal.mk_nat

/-- Pseudocompactness of `βℝ ∖ R`, where `R = βℕ ∖ ℕ`: the argument of the book, with the sequence chosen by
hand and the accumulation point supplied by compactness of `βℝ`. -/
private theorem pseudo_core (R : Set (StoneCech ℝ))
    (hR : R = closure (stoneCechUnit '' natSet) \ (stoneCechUnit '' natSet))
    (f : ↥Rᶜ → ℝ) (hf : Continuous f) : IsBoundedFunction f := by
  by_contra hunb
  have hXmem : ∀ t : ℝ, stoneCechUnit t ∈ Rᶜ := fun t => cR_mem_compl R hR t
  -- For each `i`, some point of `ℝ ∖ ℕ` has `|f| > i`.
  have hstep : ∀ i : ℕ, ∃ s : ℝ, s ∉ natSet ∧ (i : ℝ) < |f ⟨stoneCechUnit s, hXmem s⟩| := by
    intro i
    have hex : ∃ y : ↥Rᶜ, (i : ℝ) < |f y| := by
      by_contra h
      apply hunb
      refine ⟨-(i : ℝ), i, ?_⟩
      rintro _ ⟨y, rfl⟩
      have hy : |f y| ≤ i := not_lt.1 (fun hlt => h ⟨y, hlt⟩)
      exact ⟨(abs_le.1 hy).1, (abs_le.1 hy).2⟩
    obtain ⟨y, hy⟩ := hex
    have hUo : IsOpen {z : ↥Rᶜ | (i : ℝ) < |f z|} :=
      isOpen_lt continuous_const (continuous_abs.comp hf)
    obtain ⟨W, hWo, hW⟩ := isOpen_induced_iff.1 hUo
    have hyW : (y : StoneCech ℝ) ∈ W := by
      have : y ∈ Subtype.val ⁻¹' W := by
        rw [hW]
        exact hy
      exact this
    obtain ⟨s0, hs0⟩ := denseRange_stoneCechUnit.exists_mem_open hWo ⟨_, hyW⟩
    obtain ⟨s, hsV, hsN⟩ := (natSet_countable.dense_compl ℝ).inter_open_nonempty
      (stoneCechUnit ⁻¹' W) (hWo.preimage continuous_stoneCechUnit) ⟨s0, hs0⟩
    refine ⟨s, hsN, ?_⟩
    have hz : (⟨stoneCechUnit s, hXmem s⟩ : ↥Rᶜ) ∈ Subtype.val ⁻¹' W := hsV
    rw [hW] at hz
    exact hz
  choose τ hτN hτf using hstep
  -- Points of `A = {c (τ i)}` have no accumulation point in `X`.
  have hL1 : ∀ z : ↥Rᶜ, ¬ AccPt (z : StoneCech ℝ) (𝓟 (stoneCechUnit '' range τ)) := by
    intro z hacc
    obtain ⟨W, hWo, hzW, hWb⟩ : ∃ W : Set (StoneCech ℝ), IsOpen W ∧ (z : StoneCech ℝ) ∈ W ∧
        ∀ w : ↥Rᶜ, (w : StoneCech ℝ) ∈ W → |f w| < |f z| + 1 := by
      have hball : Metric.ball (f z) 1 ∈ 𝓝 (f z) := Metric.ball_mem_nhds _ one_pos
      have hpre : f ⁻¹' Metric.ball (f z) 1 ∈ 𝓝 z :=
        (hf.continuousAt : ContinuousAt f z).preimage_mem_nhds hball
      obtain ⟨V, hVsub, hVo, hzV⟩ := mem_nhds_iff.1 hpre
      obtain ⟨W, hWo, hW⟩ := isOpen_induced_iff.1 hVo
      refine ⟨W, hWo, ?_, ?_⟩
      · have : z ∈ Subtype.val ⁻¹' W := by
          rw [hW]
          exact hzV
        exact this
      · intro w hw
        have hwV : w ∈ V := by
          have : w ∈ Subtype.val ⁻¹' W := hw
          rw [hW] at this
          exact this
        have hdist := hVsub hwV
        rw [Set.mem_preimage, Metric.mem_ball, Real.dist_eq] at hdist
        have htri := abs_sub_abs_le_abs_sub (f w) (f z)
        linarith
    set N0 : ℕ := ⌈|f z| + 1⌉₊ with hN0
    set G : Set (StoneCech ℝ) :=
      ((fun i : ℕ => stoneCechUnit (τ i)) '' Set.Iio N0) \ {(z : StoneCech ℝ)} with hG
    have hGfin : G.Finite := ((Set.finite_Iio N0).image _).subset Set.sdiff_subset
    have hWG : IsOpen (W ∩ Gᶜ) := hWo.inter hGfin.isClosed.isOpen_compl
    have hzWG : (z : StoneCech ℝ) ∈ W ∩ Gᶜ := ⟨hzW, fun hz => hz.2 (Set.mem_singleton _)⟩
    obtain ⟨y, ⟨hyU, hyA⟩, hyne⟩ := (accPt_iff_nhds.1 hacc) (W ∩ Gᶜ) (hWG.mem_nhds hzWG)
    obtain ⟨t, ⟨i, rfl⟩, rfl⟩ := hyA
    have hiN : (i : ℝ) < |f z| + 1 := by
      have h1 := hτf i
      have h2 := hWb ⟨stoneCechUnit (τ i), hXmem (τ i)⟩ hyU.1
      linarith
    have hiN' : i < N0 := Nat.lt_ceil.2 hiN
    have himg : stoneCechUnit (τ i) ∈ (fun i : ℕ => stoneCechUnit (τ i)) '' Set.Iio N0 :=
      Set.mem_image_of_mem _ (Set.mem_Iio.2 hiN')
    exact hyU.2 ⟨himg, fun h => hyne (Set.mem_singleton_iff.1 h)⟩
  -- The set `T = range τ` is closed in `ℝ`.
  have hTclosed : IsClosed (range τ) := by
    apply isClosed_of_closure_subset
    intro t ht
    have hcl : stoneCechUnit t ∈ closure (stoneCechUnit '' range τ) :=
      map_mem_closure continuous_stoneCechUnit ht (Set.mapsTo_image _ _)
    have hmemA : stoneCechUnit t ∈ stoneCechUnit '' range τ := by
      by_contra hnot
      have hder : stoneCechUnit t ∈ derivedSet (stoneCechUnit '' range τ) := by
        rw [closure_eq_self_union_derivedSet] at hcl
        rcases hcl with h | h
        · exact absurd h hnot
        · exact h
      exact hL1 ⟨stoneCechUnit t, hXmem t⟩ (mem_derivedSet.1 hder)
    obtain ⟨s, hs, hst⟩ := hmemA
    have hst' : s = t := cR_injective hst
    rw [← hst']
    exact hs
  have hTN : Disjoint (range τ) natSet := by
    refine Set.disjoint_left.2 ?_
    rintro _ ⟨i, rfl⟩ hn
    exact hτN i hn
  have hdis : Disjoint (closure (stoneCechUnit '' range τ)) (closure (stoneCechUnit '' natSet)) :=
    disjoint_closure_stoneCech hTclosed natSet_closed hTN
  have hRsub : R ⊆ closure (stoneCechUnit '' natSet) := by
    rw [hR]
    exact Set.sdiff_subset
  have hdisR : Disjoint (closure (stoneCechUnit '' range τ)) R :=
    Set.disjoint_left.2 fun p hpA hpR => Set.disjoint_left.1 hdis hpA (hRsub hpR)
  -- The set `A` is infinite.
  have hAinf : (stoneCechUnit '' range τ).Infinite := by
    intro hfin
    have hpre : (Subtype.val ⁻¹' (stoneCechUnit '' range τ) : Set ↥Rᶜ).Finite :=
      Set.Finite.preimage (Subtype.val_injective.injOn) hfin
    obtain ⟨M, hM⟩ := (hpre.image (fun z : ↥Rᶜ => |f z|)).bddAbove
    obtain ⟨n, hn⟩ := exists_nat_gt M
    have hmem : (⟨stoneCechUnit (τ n), hXmem (τ n)⟩ : ↥Rᶜ) ∈
        Subtype.val ⁻¹' (stoneCechUnit '' range τ) :=
      Set.mem_image_of_mem _ (Set.mem_range_self n)
    have hle := hM (Set.mem_image_of_mem (fun z : ↥Rᶜ => |f z|) hmem)
    linarith [hτf n]
  -- Compactness of `βℝ` gives an accumulation point of `A`, which must lie in `R`: a contradiction.
  obtain ⟨p, -, hp⟩ :=
    Set.Infinite.exists_accPt_of_subset_isCompact hAinf isCompact_univ (Set.subset_univ _)
  have hpcl : p ∈ closure (stoneCechUnit '' range τ) := by
    rw [closure_eq_self_union_derivedSet]
    exact Or.inr (mem_derivedSet.2 hp)
  have hpR : p ∉ R := fun h => Set.disjoint_left.1 hdisR hpcl h
  exact hL1 ⟨p, hpR⟩ hp

/-- The embedding `βℕ → βℝ` extending `n ↦ c n`. -/
private noncomputable def natToBetaReal : StoneCech ℕ → StoneCech ℝ :=
  stoneCechExtend (show Continuous (fun n : ℕ => stoneCechUnit (n : ℝ)) from
    continuous_stoneCechUnit.comp continuous_of_discreteTopology)

private theorem natToBetaReal_stoneCechUnit (n : ℕ) :
    natToBetaReal (stoneCechUnit n) = stoneCechUnit (n : ℝ) :=
  stoneCechExtend_stoneCechUnit _ n

/-- The extension `natToBetaReal` is injective. -/
private theorem natToBetaReal_injective : Function.Injective natToBetaReal := by
  intro p q hpq
  by_contra hne
  obtain ⟨φ, hφc, hφp, hφq⟩ := urysohn_unitInterval (isClosed_singleton (x := p))
    (isClosed_singleton (x := q)) (Set.disjoint_singleton.2 hne)
  have hfc : Continuous (fun n : ℕ => ((φ (stoneCechUnit n) : unitInterval) : ℝ)) :=
    continuous_subtype_val.comp (hφc.comp continuous_stoneCechUnit)
  obtain ⟨g, hg⟩ := ContinuousMap.exists_extension Nat.isClosedEmbedding_coe_real ⟨_, hfc⟩
  have hgn : ∀ n : ℕ, g (n : ℝ) = ((φ (stoneCechUnit n) : unitInterval) : ℝ) :=
    fun n => DFunLike.congr_fun hg n
  let ψ : ℝ → unitInterval := fun r => Set.projIcc (0 : ℝ) 1 zero_le_one (g r)
  have hψc : Continuous ψ := continuous_projIcc.comp g.continuous
  have hψn : ∀ n : ℕ, ψ (n : ℝ) = φ (stoneCechUnit n) := by
    intro n
    have hmemn : g (n : ℝ) ∈ Set.Icc (0 : ℝ) 1 := by
      rw [hgn n]
      exact (φ (stoneCechUnit n)).2
    apply Subtype.ext
    show (Set.projIcc (0 : ℝ) 1 zero_le_one (g n) : ℝ) = _
    rw [Set.projIcc_of_mem zero_le_one hmemn]
    exact hgn n
  have hcomm : stoneCechExtend hψc ∘ natToBetaReal = φ := by
    refine stoneCech_hom_ext ((continuous_stoneCechExtend hψc).comp (continuous_stoneCechExtend _))
      hφc ?_
    funext n
    show stoneCechExtend hψc (natToBetaReal (stoneCechUnit n)) = φ (stoneCechUnit n)
    rw [natToBetaReal_stoneCechUnit, stoneCechExtend_stoneCechUnit, hψn]
  have e1 : stoneCechExtend hψc (natToBetaReal p) = φ p := congrFun hcomm p
  have e2 : stoneCechExtend hψc (natToBetaReal q) = φ q := congrFun hcomm q
  have h0 : φ p = 0 := hφp p (Set.mem_singleton p)
  have h1 : φ q = 1 := hφq q (Set.mem_singleton q)
  exact zero_ne_one (h0.symm.trans (e1.symm.trans
    ((congrArg (stoneCechExtend hψc) hpq).trans (e2.trans h1))))

/-- Engelking 3.10.29 (subspace claim, by Corollary 3.6.8). The Čech–Stone compactification `βℕ` is a subspace of
`βℝ`: there is an embedding of `βℕ` into `βℝ` which restricts to the inclusion of `ℕ` into `ℝ`. -/
theorem betaNat_embeds_in_betaReal_3_10_29 (hN : IsTychonoff ℕ) (hR : IsTychonoff ℝ) :
    ∃ e : (betaCompactification ℕ hN).Y → (betaCompactification ℝ hR).Y,
      IsEmbedding e ∧
      ∀ n : ℕ, e ((betaCompactification ℕ hN).c n) = (betaCompactification ℝ hR).c (n : ℝ) := by
  refine ⟨natToBetaReal, ?_, fun n => natToBetaReal_stoneCechUnit n⟩
  exact ((continuous_stoneCechExtend _).isClosedEmbedding natToBetaReal_injective).isEmbedding

/-- Engelking 3.10.29. In `X = βℝ ∖ (βℕ ∖ ℕ)`, the copy of `ℕ` (the points coming from `ℕ` inside `βℝ`) is a
closed subset. -/
theorem isClosed_natImage_in_example3_10_29 (hR : IsTychonoff ℝ) :
    IsClosed {x : Example3_10_29Space hR |
      (x : (betaCompactification ℝ hR).Y) ∈ natImageInBetaReal_local_3_10_29 hR} := by
  rw [natImage_eq hR]
  exact closed_M _ (remainder_eq hR)

/-- Engelking 3.10.29. In `X = βℝ ∖ (βℕ ∖ ℕ)`, the copy of `ℕ` is a discrete subspace. -/
theorem discreteTopology_natImage_in_example3_10_29 (hR : IsTychonoff ℝ) :
    DiscreteTopology ↥{x : Example3_10_29Space hR |
      (x : (betaCompactification ℝ hR).Y) ∈ natImageInBetaReal_local_3_10_29 hR} := by
  rw [natImage_eq hR]
  exact discrete_M _ (remainder_eq hR)

/-- Engelking 3.10.29. In `X = βℝ ∖ (βℕ ∖ ℕ)`, the copy of `ℕ` has cardinality `ℵ₀`, so the discrete
space it carries is the countably infinite discrete space `D(ℵ₀)`. -/
theorem card_natImage_in_example3_10_29 (hR : IsTychonoff ℝ) :
    Cardinal.mk ↥{x : Example3_10_29Space hR |
      (x : (betaCompactification ℝ hR).Y) ∈ natImageInBetaReal_local_3_10_29 hR} = Cardinal.aleph0 := by
  rw [natImage_eq hR]
  exact card_M _ (remainder_eq hR)

/-- Engelking 3.10.29. The space `X = βℝ ∖ (βℕ ∖ ℕ)` is pseudocompact. -/
theorem isPseudocompactSpace_example3_10_29 (hR : IsTychonoff ℝ) :
    IsPseudocompactSpace (Example3_10_29Space hR) := by
  refine ⟨?_, fun f hf => pseudo_core _ (remainder_eq hR) f hf⟩
  exact isTychonoff_iff_t35Space.2 inferInstance

end Engelking
