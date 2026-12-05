import Engelking.Glossary.Ch1

open Set Topology

namespace Engelking

universe u

/-! Real-valued continuous functions. -/

/-- Engelking 1.4.D.arithmetic-of-continuous-functions. The pointwise sum of two continuous
real-valued functions is continuous. -/
theorem continuous_add_real {X : Type u} [TopologicalSpace X]
    (f g : X → ℝ) (hf : Continuous f) (hg : Continuous g) :
    Continuous (fun x => f x + g x) := by
  exact hf.add hg

/-- Engelking 1.4.D.arithmetic-of-continuous-functions. The pointwise difference of two continuous
real-valued functions is continuous. -/
theorem continuous_sub_real {X : Type u} [TopologicalSpace X]
    (f g : X → ℝ) (hf : Continuous f) (hg : Continuous g) :
    Continuous (fun x => f x - g x) := by
  exact hf.sub hg

/-- Engelking 1.4.D.arithmetic-of-continuous-functions. The pointwise product of two continuous
real-valued functions is continuous. -/
theorem continuous_mul_real {X : Type u} [TopologicalSpace X]
    (f g : X → ℝ) (hf : Continuous f) (hg : Continuous g) :
    Continuous (fun x => f x * g x) := by
  exact hf.mul hg

/-- Engelking 1.4.D.arithmetic-of-continuous-functions. The pointwise minimum of two continuous
real-valued functions is continuous. -/
theorem continuous_min_real {X : Type u} [TopologicalSpace X]
    (f g : X → ℝ) (hf : Continuous f) (hg : Continuous g) :
    Continuous (fun x => min (f x) (g x)) := by
  exact hf.min hg

/-- Engelking 1.4.D.arithmetic-of-continuous-functions. The pointwise maximum of two continuous
real-valued functions is continuous. -/
theorem continuous_max_real {X : Type u} [TopologicalSpace X]
    (f g : X → ℝ) (hf : Continuous f) (hg : Continuous g) :
    Continuous (fun x => max (f x) (g x)) := by
  exact hf.max hg

/-- Engelking 1.4.D.arithmetic-of-continuous-functions. For a real number `t` and a continuous
real-valued function `f`, the function `x ↦ t * f x` is continuous. -/
theorem continuous_const_mul_real {X : Type u} [TopologicalSpace X]
    (t : ℝ) (f : X → ℝ) (hf : Continuous f) :
    Continuous (fun x => t * f x) := by
  exact hf.const_mul t

/-- Engelking 1.4.D.arithmetic-of-continuous-functions. If a continuous real-valued function
vanishes at no point, then its pointwise reciprocal is continuous. -/
theorem continuous_inv_real_of_ne_zero {X : Type u} [TopologicalSpace X]
    (f : X → ℝ) (hf : Continuous f) (hne : ∀ x, f x ≠ 0) :
    Continuous (fun x => 1 / f x) := by
  simp only [one_div]
  exact hf.inv₀ hne

/-! Functions into the unit interval `I`. The operations that are always performable in `I`
(minimum, maximum, product) are stated without side hypotheses; for the others the result is
required to lie in `I` (the "provided the operations are performable" clause). -/

/-- Engelking 1.4.D.arithmetic-of-continuous-functions, for functions into `I`. The pointwise
minimum of two continuous `I`-valued functions is continuous as an `I`-valued function. -/
theorem continuous_min_unitInterval {X : Type u} [TopologicalSpace X]
    (f g : X → unitInterval) (hf : Continuous f) (hg : Continuous g) :
    Continuous (fun x => (⟨min (f x : ℝ) (g x : ℝ), by
      constructor
      · exact le_min (f x).2.1 (g x).2.1
      · exact (min_le_left _ _).trans (f x).2.2⟩ : unitInterval)) := by
  exact Continuous.subtype_mk ((continuous_subtype_val.comp hf).min (continuous_subtype_val.comp hg)) _

/-- Engelking 1.4.D.arithmetic-of-continuous-functions, for functions into `I`. The pointwise
maximum of two continuous `I`-valued functions is continuous as an `I`-valued function. -/
theorem continuous_max_unitInterval {X : Type u} [TopologicalSpace X]
    (f g : X → unitInterval) (hf : Continuous f) (hg : Continuous g) :
    Continuous (fun x => (⟨max (f x : ℝ) (g x : ℝ), by
      constructor
      · exact (le_max_left _ _).trans' (f x).2.1
      · exact max_le (f x).2.2 (g x).2.2⟩ : unitInterval)) := by
  exact Continuous.subtype_mk ((continuous_subtype_val.comp hf).max (continuous_subtype_val.comp hg)) _

/-- Engelking 1.4.D.arithmetic-of-continuous-functions, for functions into `I`. The pointwise
product of two continuous `I`-valued functions is continuous as an `I`-valued function. -/
theorem continuous_mul_unitInterval {X : Type u} [TopologicalSpace X]
    (f g : X → unitInterval) (hf : Continuous f) (hg : Continuous g) :
    Continuous (fun x => (⟨(f x : ℝ) * (g x : ℝ), by
      constructor
      · exact mul_nonneg (f x).2.1 (g x).2.1
      · nlinarith [(f x).2.1, (f x).2.2, (g x).2.1, (g x).2.2]⟩ : unitInterval)) := by
  exact Continuous.subtype_mk ((continuous_subtype_val.comp hf).mul (continuous_subtype_val.comp hg)) _

/-- Engelking 1.4.D.arithmetic-of-continuous-functions, for functions into `I`. If the pointwise
sum of two continuous `I`-valued functions lies in `I`, the sum is continuous as an `I`-valued
function. -/
theorem continuous_add_unitInterval {X : Type u} [TopologicalSpace X]
    (f g : X → unitInterval) (hf : Continuous f) (hg : Continuous g)
    (hperf : ∀ x, (f x : ℝ) + (g x : ℝ) ∈ unitInterval) :
    Continuous (fun x => (⟨(f x : ℝ) + (g x : ℝ), hperf x⟩ : unitInterval)) := by
  exact Continuous.subtype_mk ((continuous_subtype_val.comp hf).add (continuous_subtype_val.comp hg)) _

/-- Engelking 1.4.D.arithmetic-of-continuous-functions, for functions into `I`. If the pointwise
difference of two continuous `I`-valued functions lies in `I`, the difference is continuous as an
`I`-valued function. -/
theorem continuous_sub_unitInterval {X : Type u} [TopologicalSpace X]
    (f g : X → unitInterval) (hf : Continuous f) (hg : Continuous g)
    (hperf : ∀ x, (f x : ℝ) - (g x : ℝ) ∈ unitInterval) :
    Continuous (fun x => (⟨(f x : ℝ) - (g x : ℝ), hperf x⟩ : unitInterval)) := by
  exact Continuous.subtype_mk ((continuous_subtype_val.comp hf).sub (continuous_subtype_val.comp hg)) _

/-- Engelking 1.4.D.arithmetic-of-continuous-functions, for functions into `I`. For a real number
`t` such that `t * f x ∈ I` for all `x`, the function `x ↦ t * f x` is continuous as an
`I`-valued function. -/
theorem continuous_const_mul_unitInterval {X : Type u} [TopologicalSpace X]
    (t : ℝ) (f : X → unitInterval) (hf : Continuous f)
    (hperf : ∀ x, t * (f x : ℝ) ∈ unitInterval) :
    Continuous (fun x => (⟨t * (f x : ℝ), hperf x⟩ : unitInterval)) := by
  exact Continuous.subtype_mk ((continuous_subtype_val.comp hf).const_mul t) _

/-- Engelking 1.4.D.arithmetic-of-continuous-functions, for functions into `I`. If an
`I`-valued continuous function vanishes at no point and its pointwise reciprocal lies in `I`, the
reciprocal is continuous as an `I`-valued function. -/
theorem continuous_inv_unitInterval {X : Type u} [TopologicalSpace X]
    (f : X → unitInterval) (hf : Continuous f) (hne : ∀ x, (f x : ℝ) ≠ 0)
    (hperf : ∀ x, 1 / (f x : ℝ) ∈ unitInterval) :
    Continuous (fun x => (⟨1 / (f x : ℝ), hperf x⟩ : unitInterval)) := by
  exact Continuous.subtype_mk (Continuous.div continuous_const (continuous_subtype_val.comp hf) hne) _

end Engelking
