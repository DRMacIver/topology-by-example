import Engelking.Glossary.Ch2
import Engelking.Ch2.S2_1.I2_1_8
import Engelking.Ch2.S2_1.I2_1_9

open Set Topology

namespace Engelking

universe u

/-- Engelking 2.1.10. A separable normal space has no closed discrete subspace whose
cardinality is the continuum. The subspace is a set `A` that is closed in `X` and whose
subspace topology is discrete. -/
theorem not_exists_isClosed_discrete_card_eq_continuum {X : Type u} [TopologicalSpace X]
    (hX : Engelking.Separable X) (hN : Engelking.IsNormalSpace X) :
    ¬ ∃ A : Set X, IsClosed A ∧ DiscreteTopology A ∧ Cardinal.mk A = Cardinal.continuum := by
  classical
  rintro ⟨A, hAc, hAd, hcard⟩
  -- A countable dense set `C` of `X`.
  have : TopologicalSpace.SeparableSpace X := separable_iff.1 hX
  obtain ⟨C, hCc, hCd⟩ := TopologicalSpace.exists_countable_dense X
  have hCle : Cardinal.mk C ≤ Cardinal.aleph0 := Cardinal.mk_le_aleph0_iff.2 hCc.to_subtype
  -- Every real function on the closed set `A` is continuous (`A` is discrete) and so extends
  -- over `X` (2.1.8). Fix a choice of extensions `E f`.
  have hext : ∀ f : A → ℝ, ∃ F : X → ℝ, Continuous F ∧ A.domRestrict F = f := fun f =>
    isContinuouslyExtendable_real_of_isClosed hN hAc f continuous_of_discreteTopology
  choose E hEc hEA using hext
  -- Restricting an extension to `C` is injective: by 2.1.9 two extensions agreeing on the
  -- dense set `C` coincide, and then they agree on `A`.
  have hinj : Function.Injective (fun f : A → ℝ => C.domRestrict (E f)) := by
    intro f g hfg
    have hEq : E f = E g :=
      eq_of_continuous_extensions_of_dense_of_t2 hCd ((hEc f).comp continuous_subtype_val)
        ⟨E f, hEc f, rfl⟩ (E f) (E g) (hEc f) (hEc g) rfl hfg.symm
    funext a
    have h1 : E f a = f a := congrFun (hEA f) a
    have h2 : E g a = g a := congrFun (hEA g) a
    rw [← h1, ← h2, hEq]
  -- Counting: the functions on `C` are at most `𝔠 ^ ℵ₀ = 𝔠` many.
  have hle : Cardinal.mk (A → ℝ) ≤ Cardinal.mk (C → ℝ) := Cardinal.mk_le_of_injective hinj
  have hC : Cardinal.mk (C → ℝ) ≤ Cardinal.continuum := by
    rw [Cardinal.mk_arrow C ℝ, Cardinal.mk_real, Cardinal.lift_continuum, Cardinal.lift_uzero]
    calc Cardinal.continuum ^ Cardinal.mk C
        ≤ Cardinal.continuum ^ Cardinal.aleph0 :=
          Cardinal.power_le_power_left Cardinal.continuum_ne_zero hCle
      _ = Cardinal.continuum := Cardinal.continuum_power_aleph0
  -- Counting: there are at least `2 ^ 𝔠` real functions on `A`.
  have hlow : (2 : Cardinal) ^ Cardinal.continuum ≤ Cardinal.mk (A → ℝ) := by
    rw [Cardinal.mk_arrow A ℝ, Cardinal.mk_real, Cardinal.lift_continuum, Cardinal.lift_uzero,
      hcard]
    exact Cardinal.power_le_power_right (by exact_mod_cast (Cardinal.nat_lt_continuum 2).le)
  exact lt_irrefl _ (lt_of_lt_of_le (Cardinal.cantor Cardinal.continuum) (hlow.trans (hle.trans hC)))

end Engelking
