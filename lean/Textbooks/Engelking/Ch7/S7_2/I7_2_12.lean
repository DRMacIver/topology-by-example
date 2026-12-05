import Engelking.Glossary.Ch7
import Engelking.Ch2.S2_1.I2_1_13
open Set Topology
namespace Engelking

universe u

/-- One half of the argument: if `f` is a continuous function with zero set `L`, and `U`, `V` are
disjoint open sets with complement `Lᶜ = U ∪ V`, then `U` is functionally open. The function used
is `f` on `U ∪ L` and `0` on `V ∪ L`; it is continuous by pasting along the two closed sets
`Uᶜ` and `Vᶜ`, which cover the space because `U ∩ V = ∅`. -/
private theorem isFunctionallyOpen_aux {X : Type u} [TopologicalSpace X] {L U V : Set X}
    {f : X → unitInterval} (hf : Continuous f) (hfL : L = f ⁻¹' {0}) (hU : IsOpen U) (hV : IsOpen V)
    (hUV : U ∩ V = ∅) (hLc : Lᶜ = U ∪ V) : IsFunctionallyOpen U := by
  classical
  let g : X → unitInterval := fun x => if x ∈ Uᶜ then 0 else f x
  -- `g` is `0` on the closed set `Uᶜ`.
  have hg1 : ContinuousOn g Uᶜ := by
    have hc : ContinuousOn (fun _ : X => (0 : unitInterval)) Uᶜ := continuousOn_const
    refine hc.congr ?_
    intro x hx
    simp only [g, hx, ↓reduceIte]
  -- `g` agrees with `f` on the closed set `Vᶜ`.
  have hg2 : ContinuousOn g Vᶜ := by
    refine hf.continuousOn.congr ?_
    intro x hx
    by_cases hxU : x ∈ U
    · have hxU' : x ∉ Uᶜ := fun h => h hxU
      simp only [g, hxU', ↓reduceIte]
    · have hxU' : x ∈ Uᶜ := hxU
      have hxL : x ∈ L := by
        by_contra hxL
        have : x ∈ Lᶜ := hxL
        rw [hLc] at this
        rcases this with h | h
        · exact hxU h
        · exact hx h
      have hfx : f x = 0 := by
        rw [hfL] at hxL
        exact hxL
      simp only [g, hxU', hfx, ↓reduceIte]
  have hcov : Uᶜ ∪ Vᶜ = univ := by
    rw [← compl_inter, hUV, compl_empty]
  have hcont : Continuous g := by
    rw [← continuousOn_univ, ← hcov]
    exact hg1.union_of_isClosed hg2 hU.isClosed_compl hV.isClosed_compl
  refine ⟨g, hcont, ?_⟩
  ext x
  simp only [mem_preimage, mem_singleton_iff]
  constructor
  · intro hx
    simp only [g, hx, ↓reduceIte]
  · intro hx
    by_contra hxU
    have hgx : f x = 0 := by
      simp only [g, hxU, ↓reduceIte] at hx
      exact hx
    have hxL : x ∈ L := by
      rw [hfL, mem_preimage, mem_singleton_iff]
      exact hgx
    have hxU2 : x ∈ U := by simpa using hxU
    have : x ∈ Lᶜ := by
      rw [hLc]
      exact Or.inl hxU2
    exact this hxL

/-- Engelking 7.2.12. If a partition `L` between subsets `A` and `B` of a topological space `X` is functionally
closed, then the open sets `U` and `V` witnessing the partition (equation (9)) are functionally open. -/
theorem isFunctionallyOpen_of_functionallyClosed_partition {X : Type u} [TopologicalSpace X]
    {A B L : Set X} (hL : IsFunctionallyClosed L) (hpart : IsPartition L A B) :
    ∀ U V : Set X, IsOpen U → IsOpen V → A ⊆ U → B ⊆ V → U ∩ V = ∅ → Lᶜ = U ∪ V →
      IsFunctionallyOpen U ∧ IsFunctionallyOpen V := by
  intro U V hU hV _hAU _hBV hUV hLc
  have _hpart_unused := hpart
  obtain ⟨f, hf, hfL⟩ := hL
  -- The argument is symmetric in `U` and `V`.
  refine ⟨isFunctionallyOpen_aux hf hfL hU hV hUV hLc,
    isFunctionallyOpen_aux hf hfL hV hU ?_ ?_⟩
  · rw [inter_comm]
    exact hUV
  · rw [union_comm]
    exact hLc

end Engelking
