import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

universe u

/-- Auxiliary: a `T₁`-space in which every neighbourhood `V` of `x` contains the closure of a
neighbourhood of `x` is regular. Take `U = U₁` from the nbhd and separate `x̄` off `F = V⁽ᶜ⁾`. -/
theorem isRegularSpace_of_closure_subset_aux {X : Type u} [TopologicalSpace X] (hX : T1Space X)
    (h : ∀ x : X, ∀ V : Set X, IsNbhd x V → ∃ U : Set X, IsNbhd x U ∧ closure U ⊆ V) :
    IsRegularSpace X := by
  refine ⟨hX, fun x F hF hx => ?_⟩
  -- `Fᶜ` is a neighbourhood of `x`; shrink it to `U` with `closure U ⊆ Fᶜ`.
  obtain ⟨U, hU, hcl⟩ := h x Fᶜ ⟨isOpen_compl_iff.2 hF, hx⟩
  refine ⟨U, (closure U)ᶜ, hU.1, isClosed_closure.isOpen_compl, hU.2, ?_, ?_⟩
  · -- `F` misses `closure U`.
    intro y hy hyc
    exact hcl hyc hy
  · -- `U` and the complement of its closure are disjoint.
    exact eq_empty_iff_forall_notMem.2 fun y hy => hy.2 (subset_closure hy.1)

/-- Auxiliary: regularity gives, for each neighbourhood `V` of `x`, a neighbourhood `U` of `x`
whose closure lies in `V`. -/
theorem exists_nbhd_closure_subset_of_isRegularSpace_aux {X : Type u} [TopologicalSpace X]
    (hX : IsRegularSpace X) (x : X) (V : Set X) (hV : IsNbhd x V) :
    ∃ U : Set X, IsNbhd x U ∧ closure U ⊆ V := by
  obtain ⟨_, h⟩ := hX
  -- Separate `x` from the closed set `Vᶜ`.
  obtain ⟨U₁, U₂, h1, h2, hx, hF, hd⟩ :=
    h x Vᶜ (isClosed_compl_iff.2 hV.1) (fun h' => h' hV.2)
  have hsub : closure U₁ ⊆ U₂ᶜ := by
    refine closure_minimal (fun y hy hy2 => ?_) (isClosed_compl_iff.2 h2)
    have hmem : y ∈ U₁ ∩ U₂ := ⟨hy, hy2⟩
    rw [hd] at hmem
    exact hmem
  refine ⟨U₁, ⟨h1, hx⟩, hsub.trans fun y hy => ?_⟩
  by_contra hyV
  exact hy (hF hyV)

/-- Engelking 1.5.5. For a `T₁`-space, regularity can be read off from a fixed subbase: `X` is
regular exactly when, for each point `x` and each neighbourhood `V` of `x` belonging to the subbase,
some neighbourhood `U` of `x` has closure inside `V`. -/
theorem isRegularSpace_iff_closure_subset_of_mem_isSubbase {X : Type u} [TopologicalSpace X]
    (hX : T1Space X) (P : Set (Set X)) (hP : IsSubbase P) :
    IsRegularSpace X ↔
      ∀ x : X, ∀ V ∈ P, IsNbhd x V → ∃ U : Set X, IsNbhd x U ∧ closure U ⊆ V := by
  constructor
  · intro hreg x V _ hV
    exact exists_nbhd_closure_subset_of_isRegularSpace_aux hreg x V hV
  · intro H
    -- Finite intersections of members of `P` containing `x` shrink to a closure-contained nbhd.
    have key : ∀ x : X, ∀ F : Finset (Set X), (↑F : Set (Set X)) ⊆ P →
        x ∈ ⋂₀ (↑F : Set (Set X)) →
        ∃ U : Set X, IsNbhd x U ∧ closure U ⊆ ⋂₀ (↑F : Set (Set X)) := by
      intro x F
      induction F using Finset.induction_on with
      | empty =>
        intro _ _
        exact ⟨univ, ⟨isOpen_univ, mem_univ _⟩, by simp⟩
      | insert V F hVF ih =>
        intro hsub hx
        rw [Finset.coe_insert] at hsub hx ⊢
        rw [sInter_insert] at hx ⊢
        have hVP : V ∈ P := hsub (mem_insert _ _)
        have hsub' : (↑F : Set (Set X)) ⊆ P := (subset_insert _ _).trans hsub
        obtain ⟨U₁, hU₁, hcl₁⟩ := H x V hVP ⟨hP.1 V hVP, hx.1⟩
        obtain ⟨U₂, hU₂, hcl₂⟩ := ih hsub' hx.2
        refine ⟨U₁ ∩ U₂, ⟨hU₁.1.inter hU₂.1, ⟨hU₁.2, hU₂.2⟩⟩, ?_⟩
        exact (closure_inter_subset_inter_closure _ _).trans (inter_subset_inter hcl₁ hcl₂)
    refine isRegularSpace_of_closure_subset_aux hX fun x V hV => ?_
    -- Every neighbourhood of `x` contains a finite intersection of members of `P` around `x`.
    obtain ⟨B, hB, hxB, hBV⟩ := ((isBase_iff_forall_isNbhd).1 hP.2).2 x V hV
    obtain ⟨G, -, hGP, rfl⟩ := hB
    obtain ⟨U, hU, hcl⟩ := key x G hGP hxB
    exact ⟨U, hU, hcl.trans hBV⟩

/-- Engelking 1.5.5 (in particular). For a `T₁`-space, regularity can be read off from all
neighbourhoods: `X` is regular exactly when every neighbourhood `V` of every point `x` contains
the closure of some neighbourhood `U` of `x`. -/
theorem isRegularSpace_iff_closure_subset_of_isNbhd {X : Type u} [TopologicalSpace X]
    (hX : T1Space X) :
    IsRegularSpace X ↔
      ∀ x : X, ∀ V : Set X, IsNbhd x V → ∃ U : Set X, IsNbhd x U ∧ closure U ⊆ V :=
  ⟨fun hreg x V hV => exists_nbhd_closure_subset_of_isRegularSpace_aux hreg x V hV,
    fun H => isRegularSpace_of_closure_subset_aux hX H⟩

end Engelking
