import Engelking.Glossary.Ch3
import Engelking.Ch1.S1_5.I1_5_3
import Engelking.Ch1.S1_5.I1_5_7
open Set Topology
namespace Engelking

universe u

/-- The density of the compact space of a compactification is at most the density of the space:
the image of a dense subset of `X` is dense in `cX`, since `c` is continuous with dense range. -/
private theorem density_compactification_le (X : Type u) [TopologicalSpace X] (K : Compactification X) :
    density K.Y ≤ density X := by
  obtain ⟨A, hAd, hAc⟩ := exists_dense_mk_eq_density (X := X)
  have hdense : Dense (K.c '' A) :=
    DenseRange.dense_image K.dense K.isEmbedding.continuous hAd
  calc density K.Y ≤ Cardinal.mk (K.c '' A) := density_le_mk hdense
    _ ≤ Cardinal.mk A := Cardinal.mk_image_le
    _ = density X := hAc

/-- Engelking 3.5.3. The underlying set of every compactification `K` of a space `X` has cardinality at most
`2 ^ 2 ^ d(X)`, where `d(X)` is the density of `X`. -/
theorem compactification_mk_le_exp_exp_density (X : Type u) [TopologicalSpace X] (K : Compactification X) :
    Cardinal.mk K.Y ≤ (2 : Cardinal.{u}) ^ ((2 : Cardinal.{u}) ^ density X) := by
  have hd : (2 : Cardinal.{u}) ^ density K.Y ≤ (2 : Cardinal.{u}) ^ density X :=
    Cardinal.power_le_power_left two_ne_zero (density_compactification_le X K)
  exact (card_le_two_pow_two_pow_density_of_t2Space K.Y).trans
    (Cardinal.power_le_power_left two_ne_zero hd)

/-- Engelking 3.5.3. The weight of every compactification `K` of a space `X` is at most `2 ^ d(X)`, where
`d(X)` is the density of `X`. -/
theorem compactification_weight_le_exp_density (X : Type u) [TopologicalSpace X] (K : Compactification X) :
    weight K.Y ≤ (2 : Cardinal.{u}) ^ density X := by
  have hreg : IsRegularSpace K.Y := isRegularSpace_iff_t3Space.2 inferInstance
  exact (weight_le_two_pow_density_of_isRegularSpace K.Y hreg).trans
    (Cardinal.power_le_power_left two_ne_zero (density_compactification_le X K))

end Engelking
