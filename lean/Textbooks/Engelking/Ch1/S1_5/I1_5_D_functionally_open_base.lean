import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

universe u

/-- Functionally open sets are open: the complement of such a set is the zero set of a continuous
map to `I`, hence closed. -/
theorem isOpen_of_isFunctionallyOpen {X : Type u} [TopologicalSpace X] {U : Set X}
    (hU : IsFunctionallyOpen U) : IsOpen U := by
  unfold IsFunctionallyOpen IsFunctionallyClosed at hU
  obtain ⟨g, hg, hUc⟩ := hU
  have h : IsClosed Uᶜ := by
    rw [hUc]
    exact isClosed_singleton.preimage hg
  simpa using h.isOpen_compl

/-- Engelking 1.5.D.functionally-open-base. For a `T₁`-space, being completely regular (Tychonoff)
is equivalent to the functionally open sets forming a base. -/
theorem isTychonoff_iff_isBase_isFunctionallyOpen {X : Type u} [TopologicalSpace X]
    (hX : T1Space X) :
    IsTychonoff X ↔ IsBase {U : Set X | IsFunctionallyOpen U} := by
  constructor
  · -- Given a point `x` in an open `V`, separate `x` from the closed set `Vᶜ` by `f`; then
    -- the complement of `{f = 1}` is a functionally open set between `x` and `V`.
    intro hT
    rw [isBase_iff_forall_isNbhd]
    refine ⟨fun U hU => isOpen_of_isFunctionallyOpen hU, fun x V hV => ?_⟩
    obtain ⟨f, hf, hf0, hf1⟩ := hT.2 x Vᶜ (isClosed_compl_iff.2 hV.1) (fun h => h hV.2)
    have hg : Continuous (fun y => unitInterval.symm (f y)) :=
      unitInterval.continuous_symm.comp hf
    refine ⟨(fun y => unitInterval.symm (f y)) ⁻¹' {0}ᶜ, ?_, ?_, ?_⟩
    · show IsFunctionallyClosed _
      exact ⟨fun y => unitInterval.symm (f y), hg, by rw [← Set.preimage_compl, compl_compl]⟩
    · show unitInterval.symm (f x) ≠ 0
      rw [hf0, unitInterval.symm_zero]
      exact one_ne_zero
    · intro y hy
      by_contra hyV
      apply hy
      show unitInterval.symm (f y) = 0
      rw [hf1 y hyV, unitInterval.symm_one]
  · intro hB
    refine ⟨hX, fun x F hF hxF => ?_⟩
    obtain ⟨U, hU, hxU, hUF⟩ :=
      (isBase_iff_forall_isNbhd.1 hB).2 x Fᶜ ⟨hF.isOpen_compl, hxF⟩
    have hU' : IsFunctionallyOpen U := hU
    unfold IsFunctionallyOpen IsFunctionallyClosed at hU'
    obtain ⟨h, hh, hUc⟩ := hU'
    -- `h` vanishes exactly on the complement of `U`
    have hx0 : h x ≠ 0 := by
      intro h0
      have : x ∈ Uᶜ := by
        rw [hUc]
        exact h0
      exact this hxU
    have hF0 : ∀ y ∈ F, h y = 0 := by
      intro y hy
      have : y ∈ Uᶜ := fun hyU => hUF hyU hy
      rw [hUc] at this
      exact this
    have hc : (0 : ℝ) < (h x : ℝ) :=
      lt_of_le_of_ne (h x).2.1 (fun h0 => hx0 (Subtype.ext (by simpa using h0.symm)))
    have key : ∀ y, 0 ≤ 1 - min ((h y : ℝ) / (h x : ℝ)) 1 ∧ 1 - min ((h y : ℝ) / (h x : ℝ)) 1 ≤ 1 :=
      fun y => ⟨by linarith [min_le_right ((h y : ℝ) / (h x : ℝ)) 1],
        by linarith [le_min (div_nonneg (h y).2.1 hc.le) zero_le_one]⟩
    have hc1 : Continuous fun y => (h y : ℝ) := continuous_subtype_val.comp hh
    have hc2 : Continuous fun y => 1 - min ((h y : ℝ) / (h x : ℝ)) 1 :=
      continuous_const.sub ((hc1.div_const _).min continuous_const)
    refine ⟨fun y => ⟨1 - min ((h y : ℝ) / (h x : ℝ)) 1, key y⟩,
      Continuous.subtype_mk hc2 _, ?_, ?_⟩
    · apply Subtype.ext
      show 1 - min ((h x : ℝ) / (h x : ℝ)) 1 = 0
      rw [div_self hc.ne', min_self, sub_self]
    · intro y hy
      apply Subtype.ext
      show 1 - min ((h y : ℝ) / (h x : ℝ)) 1 = 1
      simp [hF0 y hy]

end Engelking
