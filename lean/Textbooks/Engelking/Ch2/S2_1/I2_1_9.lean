import Engelking.Glossary.Ch2
import Engelking.Ch1.S1_5.I1_5_4
open Set Topology
namespace Engelking

universe u v

/-- Engelking 2.1.9. If a continuous map `f` on a dense subset `M` of `X` into a Hausdorff
space `Y` is continuously extendable over `X`, then any two continuous extensions of `f`
to `X` coincide. -/
theorem eq_of_continuous_extensions_of_dense_of_t2
    {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] [T2Space Y]
    {M : Set X} (hM : Dense M) {f : M → Y} (hf : Continuous f)
    (hext : IsContinuouslyExtendable M f)
    (F₁ F₂ : X → Y) (hF₁ : Continuous F₁) (hF₂ : Continuous F₂)
    (h₁ : M.domRestrict F₁ = f) (h₂ : M.domRestrict F₂ = f) :
    F₁ = F₂ := by
  -- Continuity of `f` and its extendability are not needed for the argument.
  have _hfUsed := hf
  have _hextUsed := hext
  -- Both extensions agree with `f` on `M`, hence on all of `M`.
  have hEq : EqOn F₁ F₂ M := by
    intro x hx
    have a : F₁ x = f ⟨x, hx⟩ := congrFun h₁ ⟨x, hx⟩
    have b : F₂ x = f ⟨x, hx⟩ := congrFun h₂ ⟨x, hx⟩
    rw [a, b]
  -- The agreement set is closed (Hausdorff target) and contains a dense set, so it is everything.
  exact hF₁.ext_on hM hF₂ hEq

end Engelking
