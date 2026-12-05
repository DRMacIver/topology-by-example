import Engelking.Glossary.Ch6
import Engelking.Ch2.S2_2.I2_2_8
import Engelking.Ch6.S6_1.I6_1_3
open Set Topology
namespace Engelking

universe u

/-- Engelking 6.1.5. A discrete space with at least two points is not connected. -/
theorem not_preconnectedSpace_of_discrete {X : Type u} [TopologicalSpace X] [DiscreteTopology X]
    (hX : ∃ x y : X, x ≠ y) : ¬ PreconnectedSpace X := by
  intro hp
  obtain ⟨x, y, hxy⟩ := hX
  -- the identity map into the discrete space `X` is continuous, hence constant on a connected space
  have hc := (continuous_id (X := X)).isConst_of_preconnectedSpace
  exact hxy (hc x y)

/-- A small open-set criterion for the Sorgenfrey line: a set is open as soon as each of its points
has a half-open neighbourhood `[x, q)` (`q` rational) inside it. Points are read as reals. -/
private theorem isOpen_sorgenfreyLine_of_local (U : Set SorgenfreyLine)
    (h : ∀ x : ℝ, x ∈ U → ∃ q : ℚ, x < (q : ℝ) ∧ Set.Ico x (q : ℝ) ⊆ U) : IsOpen U := by
  refine (isOpen_sorgenfreyLine_iff U).2 ⟨{V | V ∈ sorgenfreyBase ∧ V ⊆ U}, fun V hV => hV.1,
    Set.Subset.antisymm ?_ ?_⟩
  · intro x hx
    obtain ⟨q, hxq, hsub⟩ := h x hx
    exact ⟨Set.Ico x (q : ℝ), ⟨⟨x, q, hxq, rfl⟩, hsub⟩, ⟨le_rfl, hxq⟩⟩
  · rintro _ ⟨V, hV, hxV⟩
    exact hV.2 hxV

/-- Engelking 6.1.5. The Sorgenfrey line is not connected. -/
theorem not_preconnectedSpace_sorgenfreyLine : ¬ PreconnectedSpace SorgenfreyLine := by
  intro hp
  -- the half-line `[0, ∞)` is clopen in the Sorgenfrey line
  let S : Set SorgenfreyLine := {x : ℝ | 0 ≤ x}
  have hcl : IsClosed S := by
    rw [← isOpen_compl_iff]
    apply isOpen_sorgenfreyLine_of_local
    intro x hx
    have hx' : ¬ (0 : ℝ) ≤ x := hx
    refine ⟨0, by simpa using not_le.1 hx', fun y hy => ?_⟩
    have hy0 : y < 0 := by simpa using hy.2
    show ¬ (0 : ℝ) ≤ y
    exact not_le.2 hy0
  have hop : IsOpen S := by
    apply isOpen_sorgenfreyLine_of_local
    intro x hx
    have hx' : (0 : ℝ) ≤ x := hx
    obtain ⟨q, hq⟩ := exists_rat_gt x
    exact ⟨q, hq, fun y hy => le_trans hx' hy.1⟩
  rcases preconnectedSpace_iff_clopen.1 hp S ⟨hcl, hop⟩ with h | h
  · have hm : (0 : ℝ) ∈ S := le_refl (0 : ℝ)
    rw [h] at hm
    exact hm
  · have hm : (-1 : ℝ) ∈ S := by rw [h]; exact Set.mem_univ _
    have hm' : (0 : ℝ) ≤ -1 := hm
    norm_num at hm'

/-- Engelking 6.1.5. The real line is connected. -/
theorem preconnectedSpace_real : PreconnectedSpace ℝ := inferInstance

/-- Engelking 6.1.5. Every open interval of the real line, with its natural topology, is connected. -/
theorem preconnectedSpace_Ioo_real (a b : ℝ) : PreconnectedSpace ↥(Set.Ioo a b) :=
  isPreconnected_iff_preconnectedSpace.1 isPreconnected_Ioo

/-- Engelking 6.1.5. Every closed interval of the real line, with its natural topology, is connected. -/
theorem preconnectedSpace_Icc_real (a b : ℝ) : PreconnectedSpace ↥(Set.Icc a b) :=
  isPreconnected_iff_preconnectedSpace.1 isPreconnected_Icc

/-- Engelking 6.1.5. Every half-open interval `[a, b)` of the real line is connected. -/
theorem preconnectedSpace_Ico_real (a b : ℝ) : PreconnectedSpace ↥(Set.Ico a b) :=
  isPreconnected_iff_preconnectedSpace.1 isPreconnected_Ico

/-- Engelking 6.1.5. Every half-open interval `(a, b]` of the real line is connected. -/
theorem preconnectedSpace_Ioc_real (a b : ℝ) : PreconnectedSpace ↥(Set.Ioc a b) :=
  isPreconnected_iff_preconnectedSpace.1 isPreconnected_Ioc

/-- Engelking 6.1.5. Every unbounded interval `(a, ∞)` of the real line is connected. -/
theorem preconnectedSpace_Ioi_real (a : ℝ) : PreconnectedSpace ↥(Set.Ioi a) :=
  isPreconnected_iff_preconnectedSpace.1 isPreconnected_Ioi

/-- Engelking 6.1.5. Every unbounded interval `[a, ∞)` of the real line is connected. -/
theorem preconnectedSpace_Ici_real (a : ℝ) : PreconnectedSpace ↥(Set.Ici a) :=
  isPreconnected_iff_preconnectedSpace.1 isPreconnected_Ici

/-- Engelking 6.1.5. Every unbounded interval `(-∞, b)` of the real line is connected. -/
theorem preconnectedSpace_Iio_real (b : ℝ) : PreconnectedSpace ↥(Set.Iio b) :=
  isPreconnected_iff_preconnectedSpace.1 isPreconnected_Iio

/-- Engelking 6.1.5. Every unbounded interval `(-∞, b]` of the real line is connected. -/
theorem preconnectedSpace_Iic_real (b : ℝ) : PreconnectedSpace ↥(Set.Iic b) :=
  isPreconnected_iff_preconnectedSpace.1 isPreconnected_Iic

/-- Engelking 6.1.5. The empty space is connected. -/
theorem preconnectedSpace_of_isEmpty {X : Type u} [TopologicalSpace X] [IsEmpty X] :
    PreconnectedSpace X :=
  ⟨Set.Subsingleton.isPreconnected (by intro a _ _ _; exact isEmptyElim a)⟩

/-- Engelking 6.1.5. A one-point space is connected. -/
theorem preconnectedSpace_of_unique {X : Type u} [TopologicalSpace X] [Unique X] :
    PreconnectedSpace X :=
  ⟨Set.Subsingleton.isPreconnected (by intro a _ b _; exact Subsingleton.elim a b)⟩

/-- The two points of `AlexandroffF` are distinct. -/
private theorem alexOne_ne_alexZero : alexOne ≠ alexZero := fun h => Bool.noConfusion h

/-- Engelking 6.1.5. The two-point space `F = {0, 1}` with open sets `∅`, `{0}` and the whole space
is connected. -/
theorem preconnectedSpace_alexandroffF : PreconnectedSpace AlexandroffF := by
  rw [preconnectedSpace_iff_clopen]
  intro s ⟨hcl, hop⟩
  rcases isOpen_alexandroffF_iff.1 hop with h | h | h
  · exact Or.inl h
  · exfalso
    subst h
    -- the complement `{1}` of `{0}` would have to be open, but it is none of `∅`, `{0}`, `F`
    have hc := isOpen_alexandroffF_iff.1 hcl.isOpen_compl
    have h1 : alexOne ∈ ({alexZero}ᶜ : Set AlexandroffF) := alexOne_ne_alexZero
    have h2 : alexZero ∉ ({alexZero}ᶜ : Set AlexandroffF) := by simp
    rcases hc with h' | h' | h'
    · rw [h'] at h1
      simp at h1
    · rw [h'] at h1
      exact alexOne_ne_alexZero h1
    · rw [h'] at h2
      exact h2 (Set.mem_univ _)
  · exact Or.inr h

end Engelking
