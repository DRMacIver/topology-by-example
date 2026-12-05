import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_1.I3_1_27_b
import Engelking.Ch3.S3_10.I3_10_16
import Engelking.Ch3.S3_10.I3_10_17
import Engelking.Ch3.S3_10.I3_10_18
import Engelking.Ch3.S3_10.I3_10_19
import Engelking.Ch3.S3_10.I3_10_29
import Engelking.Ch3.S3_11.I3_11_1

open Set Topology

namespace Engelking

universe u

/-! Local constructions for the Čech–Stone examples of 3.10.19 and 3.10.29, which the glossary
does not define (see `docs/glossary/3.10.md`). -/

-- LOCAL DEF: the copy of `ℕ` inside `βℝ` (the image of `n ↦ n` under the unit map `ℝ ↦ βℝ`).
/-- Engelking 3.10.29 (local construction): the discrete subspace `ℕ` of `βℝ`, as the image of `ℕ ⊂ ℝ`
under the Čech–Stone unit map. -/
def natInStoneCechReal : Set (StoneCech ℝ) :=
  range fun n : ℕ => stoneCechUnit (n : ℝ)

-- LOCAL DEF: the space `βℝ ∖ (βℕ ∖ ℕ)`, where `βℕ` is the closure of `ℕ` in `βℝ` (Corollary 3.6.8).
/-- Engelking 3.10.29 (local construction): the subspace `X = βℝ ∖ (βℕ ∖ ℕ)` of the Čech–Stone
compactification `βℝ`, with `βℕ` realised as the closure of `ℕ` in `βℝ`. -/
def example31029Set : Set (StoneCech ℝ) :=
  (closure natInStoneCechReal \ natInStoneCechReal)ᶜ

/-- A pseudocompact space is not realcompact unless it is compact (Engelking 3.11.1): if `X` were
realcompact, a pseudocompact `X` would be compact. -/
private theorem not_isRealcompactSpace_of_pseudocompact {X : Type u} [TopologicalSpace X]
    (hps : IsPseudocompactSpace X) (hnc : ¬ IsCompactSpace X) : ¬ IsRealcompactSpace X :=
  fun hR => hnc (isCompactSpace_iff_isPseudocompactSpace_and_isRealcompactSpace.2 ⟨hps, hR⟩)

/-- A countably compact Tychonoff space is pseudocompact: a continuous real function `f` gives an
increasing countable open cover `{|f| < n}`, and a finite subcover bounds `|f|`. -/
private theorem isPseudocompactSpace_of_countablyCompact {X : Type u} [TopologicalSpace X]
    (hT : IsTychonoff X) (hcc : IsCountablyCompactSpace X) : IsPseudocompactSpace X := by
  refine ⟨hT, fun f hf => ?_⟩
  let U : ℕ → Set X := fun n => {x | |f x| < (n : ℝ)}
  have hUo : ∀ n, IsOpen (U n) := fun n => isOpen_lt hf.abs continuous_const
  have hcov : ⋃₀ (Set.range U) = univ := by
    refine eq_univ_of_forall fun x => ?_
    obtain ⟨n, hn⟩ := exists_nat_gt |f x|
    exact mem_sUnion.2 ⟨U n, ⟨n, rfl⟩, show |f x| < (n : ℝ) from hn⟩
  obtain ⟨𝒱, h𝒱sub, h𝒱fin, h𝒱cov⟩ :=
    hcc.2 (Set.range U) (Set.countable_range U) (by rintro _ ⟨n, rfl⟩; exact hUo n) hcov
  have hidx : ∀ V ∈ 𝒱, ∃ n : ℕ, U n = V := fun V hV => h𝒱sub hV
  choose! g hg using hidx
  obtain ⟨N, hN⟩ := (h𝒱fin.image g).bddAbove
  have hbound : ∀ x, |f x| < (N : ℝ) := by
    intro x
    have hx : x ∈ ⋃₀ 𝒱 := by rw [h𝒱cov]; exact mem_univ x
    obtain ⟨V, hV, hxV⟩ := hx
    have h1 : g V ≤ N := hN (mem_image_of_mem g hV)
    have h2 : |f x| < ((g V : ℕ) : ℝ) := by
      have : x ∈ U (g V) := by rw [hg V hV]; exact hxV
      exact this
    exact lt_of_lt_of_le h2 (Nat.cast_le.2 h1)
  refine isBoundedFunction_iff.2 ⟨⟨(N : ℝ), ?_⟩, ⟨-(N : ℝ), ?_⟩⟩
  · rintro _ ⟨x, rfl⟩
    exact (abs_lt.1 (hbound x)).2.le
  · rintro _ ⟨x, rfl⟩
    exact (abs_lt.1 (hbound x)).1.le

/-- A countably compact Tychonoff space which is not compact is not realcompact. -/
private theorem not_isRealcompactSpace_of_countablyCompact {X : Type u} [TopologicalSpace X]
    (hT : IsTychonoff X) (hcc : IsCountablyCompactSpace X) (hnc : ¬ IsCompactSpace X) :
    ¬ IsRealcompactSpace X :=
  not_isRealcompactSpace_of_pseudocompact (isPseudocompactSpace_of_countablyCompact hT hcc) hnc

/-- The Čech–Stone compactification `βℕ` has a point outside the image of `ℕ`: otherwise the
unit map would be onto, so `ℕ` would be compact, which it is not. -/
private theorem exists_not_mem_range_stoneCechUnit_nat :
    ∃ x : StoneCech ℕ, x ∉ range (stoneCechUnit : ℕ → StoneCech ℕ) := by
  by_contra h
  have hrange : range (stoneCechUnit : ℕ → StoneCech ℕ) = univ :=
    eq_univ_of_forall fun y => by
      by_contra hy
      exact h ⟨y, hy⟩
  have hc : IsCompact (univ : Set ℕ) := by
    rw [isEmbedding_stoneCechUnit.isCompact_iff, image_univ, hrange]
    exact isCompact_univ
  exact noncompact_univ ℕ hc

/-- Engelking 3.11.2. The space `W₀` of countable ordinals of Example 3.10.16 is not realcompact. -/
theorem not_isRealcompactSpace_ordinalW0 : ¬ IsRealcompactSpace ↥ordinalW0 := by
  have hT : IsTychonoff ↥ordinalW0 := by
    have hN : T4Space ↥ordinalW0 := isNormalSpace_iff_t4Space.1 ordinalW0_isNormalSpace
    exact isTychonoff_iff_t35Space.2 inferInstance
  exact not_isRealcompactSpace_of_countablyCompact hT isCountablyCompactSpace_ordinalW0
    not_isCompactSpace_ordinalW0

/-- Engelking 3.11.2. The space of Example 3.10.17, a dense subspace of the cube `I^ℝ` with countable
support, is not realcompact. -/
theorem not_isRealcompactSpace_example31017Space : ¬ IsRealcompactSpace Example31017Space :=
  not_isRealcompactSpace_of_countablyCompact (isTychonoff_iff_t35Space.2 inferInstance)
    example31017Space_isCountablyCompactSpace example31017Space_not_isCompactSpace

/-- Engelking 3.11.2. For every point `x` of `βℕ` outside `ℕ`, the space `βℕ ∖ {x}` of Example 3.10.18
is not realcompact. -/
theorem not_isRealcompactSpace_stoneCech_compl_point (x : StoneCech ℕ)
    (hx : x ∉ range (stoneCechUnit : ℕ → StoneCech ℕ)) :
    ¬ IsRealcompactSpace ↥({x}ᶜ : Set (StoneCech ℕ)) := by
  have hrem : x ∈ betaNat_local.remainder := hx
  exact fun h => not_isRealcompactSpace_of_countablyCompact (isTychonoff_iff_t35Space.2 inferInstance)
    (isCountablyCompactSpace_compl_singleton_betaNat x hrem)
    (not_isCompactSpace_compl_singleton_betaNat x hrem) h

/-- The points `n ↦ stoneCechUnit n` of `βℕ` are isolated. The proof uses the continuous extension of the
indicator function of `{n}`, as in Engelking 3.10.19. -/
private theorem isOpen_singleton_stoneCechUnit_nat_local (n : ℕ) :
    IsOpen ({stoneCechUnit n} : Set (StoneCech ℕ)) := by
  classical
  let g : ℕ → Bool := fun m => decide (m = n)
  have hg : Continuous g := continuous_of_discreteTopology
  let G : StoneCech ℕ → Bool := stoneCechExtend hg
  have hG : Continuous G := continuous_stoneCechExtend hg
  have hGc : ∀ m, G (stoneCechUnit m) = decide (m = n) :=
    fun m => stoneCechExtend_stoneCechUnit hg m
  let D : Set (StoneCech ℕ) := stoneCechUnit '' {m | m ≠ n}
  have hV : IsOpen (G ⁻¹' {true}) := hG.isOpen_preimage _ (isOpen_discrete _)
  have hVD : Disjoint (G ⁻¹' {true}) D := by
    refine Set.disjoint_left.2 fun p hp hq => ?_
    obtain ⟨m, hm, rfl⟩ := hq
    have h1 : G (stoneCechUnit m) = true := hp
    rw [hGc] at h1
    exact hm (of_decide_eq_true h1)
  have hcl : Disjoint (G ⁻¹' {true}) (closure D) := hVD.closure_right hV
  have hcover : (univ : Set (StoneCech ℕ)) ⊆ {stoneCechUnit n} ∪ closure D := by
    have hdense : closure (range (stoneCechUnit : ℕ → StoneCech ℕ)) = Set.univ :=
      denseRange_stoneCechUnit.closure_range
    rw [← hdense]
    refine closure_minimal ?_ (isClosed_singleton.union isClosed_closure)
    rintro _ ⟨m, rfl⟩
    by_cases hm : m = n
    · exact Or.inl (by rw [hm]; exact Set.mem_singleton _)
    · exact Or.inr (subset_closure (show stoneCechUnit m ∈ D from ⟨m, hm, rfl⟩))
  have heq : ({stoneCechUnit n} : Set (StoneCech ℕ)) = (closure D)ᶜ := by
    ext x
    constructor
    · rintro rfl hx
      have hxV : stoneCechUnit n ∈ G ⁻¹' {true} := by
        show G (stoneCechUnit n) ∈ ({true} : Set Bool)
        simp [hGc]
      exact Set.disjoint_left.1 hcl hxV hx
    · intro hx
      rcases hcover (mem_univ x) with h | h
      · exact h
      · exact absurd h hx
  rw [heq]
  exact isClosed_closure.isOpen_compl

/-- A countably compact subspace `S` of a Hausdorff space: every infinite subset of `S` has an
accumulation point in `S`. -/
private theorem exists_accPt_of_isCountablyCompactSpace_local {Z : Type} [TopologicalSpace Z]
    [T2Space Z] {S B : Set Z} (hS : IsCountablyCompactSpace ↥S) (hBS : B ⊆ S) (hBi : B.Infinite) :
    ∃ a ∈ S, AccPt a (Filter.principal B) :=
  isCountablyCompact_iff_infinite_subset_has_accPt.1
    (isCountablyCompact_iff_isCountablyCompact_univ.2 (isCountablyCompactSpace_iff.1 hS).2.isCountablyCompact_univ)
    B hBS hBi

/-- If `X ∩ Y = range c` with `c` an injective dense sequence of isolated points, `X ∪ Y` covering,
and `Y` countably compact, then `X` is not compact: a compact `X` is closed, hence all of the space,
so `Y = range c` is an infinite discrete set and cannot be countably compact. -/
private theorem not_isCompactSpace_of_pair_local {Z : Type} [TopologicalSpace Z] [T2Space Z]
    (c : ℕ → Z) (hd : DenseRange c) (hiso : ∀ n, IsOpen ({c n} : Set Z))
    (hinj : Function.Injective c) {X Y : Set Z} (hi : X ∩ Y = range c)
    (hY : IsCountablyCompactSpace ↥Y) : ¬ IsCompactSpace ↥X := by
  intro hX
  have hXc : IsClosed X := (isCompact_iff_compactSpace.2 hX.2).isClosed
  have hsub : range c ⊆ X := fun y hy => by
    have h : y ∈ X ∩ Y := by rw [hi]; exact hy
    exact h.1
  have hXu : (univ : Set Z) ⊆ X := by
    rw [← hd.closure_range]
    exact closure_minimal hsub hXc
  have hYsub : Y ⊆ range c := fun y hy => by
    have h : y ∈ X ∩ Y := ⟨hXu (mem_univ y), hy⟩
    rw [← hi]
    exact h
  have hrY : range c ⊆ Y := fun y hy => by
    have h : y ∈ X ∩ Y := by rw [hi]; exact hy
    exact h.2
  obtain ⟨a, haY, ha⟩ :=
    exists_accPt_of_isCountablyCompactSpace_local hY hrY (Set.infinite_range_of_injective hinj)
  obtain ⟨n, rfl⟩ := hYsub haY
  rw [accPt_iff_nhds] at ha
  obtain ⟨y, ⟨hy1, hy2⟩, hy3⟩ := ha {c n} ((hiso n).mem_nhds (Set.mem_singleton _))
  exact hy3 (Set.mem_singleton_iff.1 hy1)

/-- Engelking 3.11.2, for Example 3.10.19. The pair `X`, `Y` of countably compact Tychonoff subspaces of `βℕ`
(with `X ∪ Y = βℕ`, `X ∩ Y = ℕ`, and `X × Y` not countably compact) has both members not realcompact.
The statement asserts that such a pair exists and that its two members are not realcompact. The book's
transfinite construction of the pair is not formalized (see the existence statement in `I3_10_19`). -/
theorem exists_example31019_pair_not_isRealcompactSpace (hN : IsTychonoff ℕ) :
    ∃ X Y : Set (betaCompactification ℕ hN).Y,
      X ∪ Y = univ ∧
      X ∩ Y = range (betaCompactification ℕ hN).c ∧
      (IsTychonoff ↥X ∧ IsCountablyCompactSpace ↥X) ∧
      (IsTychonoff ↥Y ∧ IsCountablyCompactSpace ↥Y) ∧
      ¬ IsCountablyCompactSpace (↥X × ↥Y) ∧
      ¬ IsRealcompactSpace ↥X ∧ ¬ IsRealcompactSpace ↥Y := by
  obtain ⟨X, Y, hu, hi, hXT, hYT, hnp⟩ :=
    exists_countablyCompact_tychonoff_pair_prod_not_countablyCompact hN
  have hT2 : T2Space (betaCompactification ℕ hN).Y := (betaCompactification ℕ hN).t2
  have hiso : ∀ n, IsOpen ({(betaCompactification ℕ hN).c n} : Set (betaCompactification ℕ hN).Y) :=
    fun n => isOpen_singleton_stoneCechUnit_nat_local n
  have hd : DenseRange (betaCompactification ℕ hN).c := (betaCompactification ℕ hN).dense
  have hinj : Function.Injective (betaCompactification ℕ hN).c :=
    (betaCompactification ℕ hN).isEmbedding.injective
  refine ⟨X, Y, hu, hi, hXT, hYT, hnp,
    not_isRealcompactSpace_of_countablyCompact hXT.1 hXT.2
      (not_isCompactSpace_of_pair_local _ hd hiso hinj hi hYT.2),
    not_isRealcompactSpace_of_countablyCompact hYT.1 hYT.2
      (not_isCompactSpace_of_pair_local _ hd hiso hinj (by rw [Set.inter_comm]; exact hi) hXT.2)⟩

/-- Engelking 3.11.2. The space `βℝ ∖ (βℕ ∖ ℕ)` of Example 3.10.29 is not realcompact. -/
theorem not_isRealcompactSpace_example31029 : ¬ IsRealcompactSpace ↥example31029Set := by
  have hR : IsTychonoff ℝ := isTychonoff_iff.2 ⟨inferInstance, inferInstance⟩
  have hps : IsPseudocompactSpace ↥example31029Set := isPseudocompactSpace_example3_10_29 hR
  have hnc : ¬ IsCompactSpace ↥example31029Set := by
    rintro ⟨_, hc⟩
    have : CompactSpace (Example3_10_29Space hR) := hc
    -- the copy of `ℕ` is a closed discrete infinite subset of a compact space: impossible
    have hcpt : CompactSpace ↥{x : Example3_10_29Space hR |
        (x : (betaCompactification ℝ hR).Y) ∈ natImageInBetaReal_local_3_10_29 hR} :=
      isCompact_iff_compactSpace.1 (isClosed_natImage_in_example3_10_29 hR).isCompact
    have hdisc := discreteTopology_natImage_in_example3_10_29 hR
    have hfin : Finite ↥{x : Example3_10_29Space hR |
        (x : (betaCompactification ℝ hR).Y) ∈ natImageInBetaReal_local_3_10_29 hR} :=
      finite_of_compact_of_discrete
    have hlt := Cardinal.lt_aleph0_of_finite
      ↥{x : Example3_10_29Space hR |
        (x : (betaCompactification ℝ hR).Y) ∈ natImageInBetaReal_local_3_10_29 hR}
    rw [card_natImage_in_example3_10_29 hR] at hlt
    exact lt_irrefl _ hlt
  exact not_isRealcompactSpace_of_pseudocompact hps hnc

/-- Engelking 3.11.2. There exist locally compact spaces which are not realcompact. The witness is required
to be Tychonoff, so that non-realcompactness is a genuine failure of the extension property and not just
the failure of Tychonoff. -/
theorem exists_isLocallyCompactSpace_isTychonoff_not_isRealcompactSpace :
    ∃ (X : Type) (_ : TopologicalSpace X), IsLocallyCompactSpace X ∧ IsTychonoff X ∧ ¬ IsRealcompactSpace X := by
  obtain ⟨x, hx⟩ := exists_not_mem_range_stoneCechUnit_nat
  refine ⟨↥({x}ᶜ : Set (StoneCech ℕ)), inferInstance, ?_, ?_, ?_⟩
  · exact isLocallyCompactSpace_iff_locallyCompactSpace.2 (IsOpen.locallyCompactSpace isOpen_compl_singleton)
  · exact isTychonoff_iff_t35Space.2 inferInstance
  · exact not_isRealcompactSpace_stoneCech_compl_point x hx

end Engelking
