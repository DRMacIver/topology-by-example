import Engelking.Glossary.Ch3
import Engelking.Ch2.S2_3.I2_3_6
import Engelking.Ch3.S3_1.I3_1_13
open Set Topology
namespace Engelking

/-- The map sending a point `x` of the Cantor set to `∑ x_n (1/3)^n`. This is the book's tryadic
embedding up to the scaling by `2`: the book's digits `2x_i/3^i` are replaced by `x_i/3^i`,
which leaves the image homeomorphic. It is Mathlib's `cantorFunction` with `c = 1/3`. -/
private noncomputable def seqReal (x : CantorSet) : ℝ :=
  Cardinal.cantorFunction (1 / 3 : ℝ) (fun n => (x n : Bool))

/-- The two-point discrete space is finite, hence compact. -/
private lemma compactSpace_twoPoint : CompactSpace TwoPoint := by
  have : Finite TwoPoint := inferInstanceAs (Finite Bool)
  exact Finite.compactSpace

/-- The `n`-th term of the series defining `seqReal` is bounded by `(1/3)^n`. -/
private lemma norm_term_le (f : ℕ → Bool) (n : ℕ) :
    ‖Cardinal.cantorFunctionAux (1 / 3 : ℝ) f n‖ ≤ (1 / 3 : ℝ) ^ n := by
  have h0 : (0 : ℝ) ≤ (1 / 3 : ℝ) ^ n := by positivity
  unfold Cardinal.cantorFunctionAux
  cases hf : f n <;> simp

/-- The `n`-th term of the series depends continuously on the point of the Cantor set. -/
private lemma continuous_term (n : ℕ) :
    Continuous fun x : CantorSet => Cardinal.cantorFunctionAux (1 / 3 : ℝ) (fun k => (x k : Bool)) n := by
  have h : (fun x : CantorSet => Cardinal.cantorFunctionAux (1 / 3 : ℝ) (fun k => (x k : Bool)) n)
      = (fun b : TwoPoint => Cardinal.cantorFunctionAux (1 / 3 : ℝ) (fun _ => (b : Bool)) n)
          ∘ (fun x : CantorSet => x n) := by
    funext x
    simp [Function.comp, Cardinal.cantorFunctionAux]
  rw [h]
  exact (continuous_of_discreteTopology).comp (continuous_apply n)

/-- The map `seqReal` is continuous. -/
private lemma continuous_seqReal : Continuous seqReal := by
  have hsum : Summable (fun n : ℕ => (1 / 3 : ℝ) ^ n) :=
    summable_geometric_of_lt_one (by norm_num) (by norm_num)
  exact continuous_tsum (fun n => continuous_term n) hsum
    (fun n x => norm_term_le (fun k => (x k : Bool)) n)

/-- The map `seqReal` is injective, by injectivity of Mathlib's `cantorFunction` for `c = 1/3`. -/
private lemma injective_seqReal : Function.Injective seqReal := by
  intro x y h
  have h' := Cardinal.cantorFunction_injective (c := (1 / 3 : ℝ)) (by norm_num) (by norm_num) h
  exact funext fun n => congrFun h' n

/-- Engelking 3.1.28. The Cantor set `CantorSet` (`D^{ℵ₀}`) is homeomorphic to some subspace
of the real line `ℝ`. -/
theorem cantorSet_homeomorph_subspace_real :
    ∃ S : Set ℝ, Nonempty (CantorSet ≃ₜ S) := by
  have := compactSpace_twoPoint
  exact ⟨Set.range seqReal,
    ⟨(continuous_seqReal.isClosedEmbedding injective_seqReal).isEmbedding.toHomeomorph⟩⟩

/-- Engelking 3.1.28 (remark in the proof). The Cantor set `CantorSet` (`D^{ℵ₀}`) is a compact
space in the glossary's sense, that is, Hausdorff and quasi-compact. -/
theorem cantorSet_isCompactSpace : Engelking.IsCompactSpace CantorSet := by
  have := compactSpace_twoPoint
  exact Engelking.isCompactSpace_iff.mpr ⟨inferInstance, inferInstance⟩

end Engelking
