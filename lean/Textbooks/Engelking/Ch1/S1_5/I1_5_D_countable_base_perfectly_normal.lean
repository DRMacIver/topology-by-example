import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

universe u

/-- Engelking 1.5.D.countable-base-perfectly-normal.
Every open set of a normal space with a countable base is the union of the closures of those base
members whose closures lie inside it. -/
theorem isOpen_eq_iUnion_closure_of_countable_base {X : Type u} [TopologicalSpace X]
    (hX : IsNormalSpace X) (B : Set (Set X)) (hB : IsBase B) (_hBc : B.Countable)
    (U : Set X) (hU : IsOpen U) :
    U = ⋃ V ∈ {V ∈ B | closure V ⊆ U}, closure V := by
  unfold IsNormalSpace at hX
  obtain ⟨hT1, hsep⟩ := hX
  apply Set.Subset.antisymm
  · intro x hx
    -- separate the point `x` from the closed set `Uᶜ` by disjoint open sets
    have hA : IsClosed ({x} : Set X) := by
      have := hT1
      exact isClosed_singleton
    have hdisj : ({x} : Set X) ∩ Uᶜ = ∅ := by
      ext y
      constructor
      · rintro ⟨hy1, hy2⟩
        rw [mem_singleton_iff.1 hy1] at hy2
        exact hy2 hx
      · intro h; exact h.elim
    obtain ⟨U1, U2, h1, h2, hxU1, hcU2, hd⟩ := hsep {x} Uᶜ hA hU.isClosed_compl hdisj
    -- the closure of `U1` misses `U2`, hence lies inside `U`
    have hsub : closure U1 ⊆ U2ᶜ := by
      apply closure_minimal _ h2.isClosed_compl
      intro y hy hy2
      have hmem : y ∈ U1 ∩ U2 := ⟨hy, hy2⟩
      rw [hd] at hmem
      exact hmem
    have hcl : closure U1 ⊆ U := by
      intro y hy
      by_contra hyU
      exact hsub hy (hcU2 hyU)
    -- a basic set around `x` inside `U1`
    obtain ⟨V, hVB, hxV, hVU1⟩ := (isBase_iff_forall_isNbhd.1 hB).2 x U1 ⟨h1, hxU1 (mem_singleton x)⟩
    have hVU : closure V ⊆ U := (closure_mono hVU1).trans hcl
    exact mem_iUnion₂.2 ⟨V, ⟨hVB, hVU⟩, subset_closure hxV⟩
  · exact iUnion₂_subset fun V hV => hV.2

/-- Engelking 1.5.D.countable-base-perfectly-normal.
In a normal space with a countable base, every open set is a countable union of closed sets
(an F_sigma set). -/
theorem exists_countable_closed_sUnion_of_isOpen_of_countable_base {X : Type u}
    [TopologicalSpace X]
    (hX : IsNormalSpace X) (B : Set (Set X)) (hB : IsBase B) (hBc : B.Countable)
    (U : Set X) (hU : IsOpen U) :
    ∃ S : Set (Set X), S.Countable ∧ (∀ F ∈ S, IsClosed F) ∧ ⋃₀ S = U := by
  refine ⟨(fun V => closure V) '' {V ∈ B | closure V ⊆ U}, ?_, ?_, ?_⟩
  · exact (hBc.mono (sep_subset _ _)).image _
  · rintro F ⟨V, _, rfl⟩
    exact isClosed_closure
  · rw [sUnion_image]
    exact (isOpen_eq_iUnion_closure_of_countable_base hX B hB hBc U hU).symm

/-- Engelking 1.5.D.countable-base-perfectly-normal.
A normal space with a countable base is perfectly normal. -/
theorem isPerfectlyNormal_of_isNormalSpace_of_countable_base {X : Type u}
    [TopologicalSpace X]
    (hX : IsNormalSpace X) (B : Set (Set X)) (hB : IsBase B) (hBc : B.Countable) :
    IsPerfectlyNormal X := by
  unfold IsPerfectlyNormal
  refine ⟨hX, fun F hF => ?_⟩
  obtain ⟨S, hSc, hSclosed, hSU⟩ :=
    exists_countable_closed_sUnion_of_isOpen_of_countable_base hX B hB hBc Fᶜ hF.isOpen_compl
  refine ⟨compl '' S, ?_, hSc.image _, ?_⟩
  · rintro t ⟨C, hC, rfl⟩
    exact (hSclosed C hC).isOpen_compl
  · ext x
    rw [mem_sInter]
    constructor
    · intro hxF t ht
      obtain ⟨C, hC, rfl⟩ := ht
      intro hxC
      have hxS : x ∈ ⋃₀ S := ⟨C, hC, hxC⟩
      rw [hSU] at hxS
      exact hxS hxF
    · intro h
      by_contra hxF
      have hxS : x ∈ ⋃₀ S := by
        rw [hSU]
        exact hxF
      obtain ⟨C, hC, hxC⟩ := hxS
      exact h Cᶜ ⟨C, hC, rfl⟩ hxC

end Engelking
