import Engelking.Glossary.Ch6
import Engelking.Ch1.S1_3.I1_3_6
import Engelking.Ch3.S3_6.I3_6_5
import Engelking.Ch6.S6_2.I6_2_4
import Engelking.Ch6.S6_2.I6_2_11
open Set Topology
namespace Engelking

universe u

/-- A non-empty Stone–Čech compactification forces the underlying space to be non-empty. -/
private lemma nonempty_of_nonempty_stoneCech {X : Type u} [TopologicalSpace X]
    (h : Nonempty (StoneCech X)) : Nonempty X := by
  have := h
  exact denseRange_stoneCechUnit.nonempty

/-- The Stone–Čech compactification is a compact Hausdorff space, hence Tychonoff. -/
private lemma isTychonoff_stoneCech (X : Type u) [TopologicalSpace X] :
    IsTychonoff (StoneCech X) :=
  isTychonoff_iff_t35Space.2 inferInstance

/-- Engelking 6.2.12. For a Tychonoff space `X`, the Čech–Stone compactification `βX` is strongly
zero-dimensional if and only if `X` is strongly zero-dimensional. -/
theorem isStronglyZeroDimensional_stoneCech_iff {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) :
    IsStronglyZeroDimensional (StoneCech X) ↔ IsStronglyZeroDimensional X := by
  constructor
  · intro hY
    have hXne : Nonempty X := nonempty_of_nonempty_stoneCech hY.1
    refine (isStronglyZeroDimensional_iff_clopen_between hXne hX).2 ?_
    intro A B hAB
    obtain ⟨f, hfc, hf0, hf1⟩ := hAB
    -- Extend `f` over `βX`, and separate `c '' A` from `c '' B` there.
    have hFA : CompletelySeparated (stoneCechUnit '' A) (stoneCechUnit '' B) := by
      refine ⟨stoneCechExtend hfc, continuous_stoneCechExtend hfc, ?_, ?_⟩
      · rintro _ ⟨a, ha, rfl⟩
        exact (stoneCechExtend_stoneCechUnit hfc a).trans (hf0 a ha)
      · rintro _ ⟨b, hb, rfl⟩
        exact (stoneCechExtend_stoneCechUnit hfc b).trans (hf1 b hb)
    obtain ⟨K, hK, hAK, hKB⟩ :=
      (isStronglyZeroDimensional_iff_clopen_between hY.1 (isTychonoff_stoneCech X)).1 hY _ _ hFA
    refine ⟨stoneCechUnit ⁻¹' K, hK.preimage continuous_stoneCechUnit, ?_, ?_⟩
    · intro a ha
      exact hAK ⟨a, ha, rfl⟩
    · intro a ha haB
      exact hKB ha (mem_image_of_mem _ haB)
  · intro hX'
    have hXne : Nonempty X := hX'.1
    have hXsep := (isStronglyZeroDimensional_iff_clopen_between hXne hX).1 hX'
    have : CompletelyRegularSpace X := (isTychonoff_iff.1 hX).2
    refine (isStronglyZeroDimensional_iff_clopen_between (hXne.map stoneCechUnit)
      (isTychonoff_stoneCech X)).2 ?_
    intro A B hAB
    obtain ⟨f, hfc, hf0, hf1⟩ := hAB
    have hfr : Continuous (fun y : StoneCech X => (f y : ℝ)) := continuous_subtype_val.comp hfc
    have hgr : Continuous (fun x : X => (f (stoneCechUnit x) : ℝ)) := hfr.comp continuous_stoneCechUnit
    -- The sets `A₁`, `B₁` of points of `X` mapped near `A` and `B`.
    set A1 : Set X := {x | (f (stoneCechUnit x) : ℝ) < 1 / 3} with hA1def
    set B1 : Set X := {x | 2 / 3 < (f (stoneCechUnit x) : ℝ)} with hB1def
    have hsepX : CompletelySeparated A1 B1 := by
      refine ⟨fun x => ⟨max 0 (min 1 (3 * (f (stoneCechUnit x) : ℝ) - 1)),
        le_max_left _ _, max_le zero_le_one (min_le_left _ _)⟩, ?_, ?_, ?_⟩
      · exact Continuous.subtype_mk (by fun_prop) _
      · intro x hx
        have hx' : (f (stoneCechUnit x) : ℝ) < 1 / 3 := hx
        apply Subtype.ext
        show max 0 (min 1 (3 * (f (stoneCechUnit x) : ℝ) - 1)) = 0
        have h2 : min 1 (3 * (f (stoneCechUnit x) : ℝ) - 1) ≤ 0 :=
          min_le_of_right_le (by linarith)
        rw [max_eq_left h2]
      · intro x hx
        have hx' : 2 / 3 < (f (stoneCechUnit x) : ℝ) := hx
        apply Subtype.ext
        show max 0 (min 1 (3 * (f (stoneCechUnit x) : ℝ) - 1)) = 1
        have h3 : (1 : ℝ) ≤ 3 * (f (stoneCechUnit x) : ℝ) - 1 := by linarith
        rw [min_eq_left h3, max_eq_right (zero_le_one : (0 : ℝ) ≤ 1)]
    obtain ⟨U, hU, hAU, hUB⟩ := hXsep A1 B1 hsepX
    have hVc : IsClopen (closure (stoneCechUnit '' U)) := by
      have h := isClopen_closure_image_betaCompactification_of_isClopen hX U hU
      rw [betaCompactification_c] at h
      exact h
    -- Points of `X` in the closure of `U` lie in `U`.
    have hcl : ∀ x : X, stoneCechUnit x ∈ closure (stoneCechUnit '' U) → x ∈ U := by
      intro x hx
      have h := isInducing_stoneCechUnit.closure_eq_preimage_closure_image U
      have hxc : x ∈ closure U := by rw [h]; exact hx
      rwa [hU.isClosed.closure_eq] at hxc
    have hdense : Dense (Set.range (stoneCechUnit : X → StoneCech X)) :=
      denseRange_stoneCechUnit
    -- `A ⊆ closure (c '' U)`.
    have hAV : A ⊆ closure (stoneCechUnit '' U) := by
      intro a ha
      have hO : IsOpen {y : StoneCech X | (f y : ℝ) < 1 / 3} := isOpen_lt hfr continuous_const
      have h1 := hdense.open_subset_closure_inter hO (show a ∈ {y : StoneCech X | (f y : ℝ) < 1 / 3} by
        show (f a : ℝ) < 1 / 3
        rw [hf0 a ha]
        norm_num)
      refine closure_mono ?_ h1
      rintro y ⟨hy, x, rfl⟩
      exact mem_image_of_mem _ (hAU hy)
    -- `B ⊆ closure (c '' B₁)`, and `closure (c '' B₁)` misses `closure (c '' U)`.
    have hBsub : B ⊆ closure (stoneCechUnit '' B1) := by
      intro b hb
      have hO : IsOpen {y : StoneCech X | 2 / 3 < (f y : ℝ)} := isOpen_lt continuous_const hfr
      have h1 := hdense.open_subset_closure_inter hO (show b ∈ {y : StoneCech X | 2 / 3 < (f y : ℝ)} by
        show 2 / 3 < (f b : ℝ)
        rw [hf1 b hb]
        norm_num)
      refine closure_mono ?_ h1
      rintro y ⟨hy, x, rfl⟩
      exact mem_image_of_mem _ (show x ∈ B1 from hy)
    have hVB : closure (stoneCechUnit '' B1) ⊆ (closure (stoneCechUnit '' U))ᶜ := by
      apply closure_minimal
      · rintro _ ⟨x, hx, rfl⟩ hmem
        exact hUB (hcl x hmem) hx
      · exact isClosed_compl_iff.2 hVc.isOpen
    refine ⟨closure (stoneCechUnit '' U), hVc, hAV, ?_⟩
    intro b hbV hbB
    exact hVB (hBsub hbB) hbV

end Engelking
