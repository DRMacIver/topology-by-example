import Engelking.Glossary.Ch2
import Engelking.Ch2.S2_1.I2_1_8
open Set Topology
namespace Engelking

universe u

/-- Engelking 2.1.D.extension-characterizes-normality: among `T₁`-spaces, normality is equivalent
to the extension property for `I`-valued functions: every continuous function from a closed
subspace `M` to `I` is continuously extendable over the whole space. -/
theorem isNormalSpace_iff_extension_of_t1Space {X : Type u} [TopologicalSpace X] [T1Space X] :
    IsNormalSpace X ↔
      ∀ M : Set X, IsClosed M → ∀ f : M → unitInterval, Continuous f →
        IsContinuouslyExtendable M f := by
  constructor
  · -- A normal space has the extension property for `I`-valued maps (Tietze, item 2.1.8).
    intro hX M hM f hf
    exact isContinuouslyExtendable_unitInterval_of_isClosed hX hM f hf
  · intro h
    rw [isNormalSpace_iff]
    refine ⟨inferInstance, ⟨fun A B hA hB hAB => ?_⟩⟩
    classical
    -- The map equal to `0` on `A` and `1` on `B`, built as an indicator-type function.
    obtain ⟨φ, hφA, hφB⟩ : ∃ φ : X → unitInterval,
        EqOn φ (fun _ => 0) A ∧ EqOn φ (fun _ => 1) B := by
      refine ⟨fun x => if x ∈ B then 1 else 0, fun x hx => ?_, fun x hx => ?_⟩
      · simp [Set.disjoint_left.1 hAB hx]
      · simp [hx]
    have hcontA : ContinuousOn φ A := (continuousOn_const).congr hφA
    have hcontB : ContinuousOn φ B := (continuousOn_const).congr hφB
    have hcont : ContinuousOn φ (A ∪ B) := ContinuousOn.union_of_isClosed hcontA hcontB hA hB
    obtain ⟨F, hF, hFdom⟩ := h (A ∪ B) (hA.union hB) ((A ∪ B).domRestrict φ)
      (continuousOn_iff_continuous_domRestrict.1 hcont)
    have hval : ∀ x (hx : x ∈ A ∪ B), F x = φ x := fun x hx => congrFun hFdom ⟨x, hx⟩
    have hFv : Continuous fun x => ((F x : unitInterval) : ℝ) :=
      continuous_subtype_val.comp hF
    refine ⟨{x | ((F x : unitInterval) : ℝ) < 1 / 2}, {x | (1 / 2 : ℝ) < ((F x : unitInterval) : ℝ)},
      isOpen_lt hFv continuous_const, isOpen_lt continuous_const hFv, ?_, ?_, ?_⟩
    · intro a ha
      have e : F a = 0 := by
        rw [hval a (Or.inl ha)]
        exact hφA ha
      show ((F a : unitInterval) : ℝ) < 1 / 2
      rw [e]
      norm_num
    · intro b hb
      have e : F b = 1 := by
        rw [hval b (Or.inr hb)]
        exact hφB hb
      show (1 / 2 : ℝ) < ((F b : unitInterval) : ℝ)
      rw [e]
      norm_num
    · rw [Set.disjoint_left]
      intro x hU hV
      have hU' : ((F x : unitInterval) : ℝ) < 1 / 2 := hU
      have hV' : (1 / 2 : ℝ) < ((F x : unitInterval) : ℝ) := hV
      linarith

end Engelking
