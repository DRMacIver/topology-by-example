import Engelking.Glossary.Ch8
open Set Topology
namespace Engelking

universe u

/-- Auxiliary: the image of `W ⊆ M × M` in `X × X` under the inclusion `M ↪ X`. -/
private def inclImage {X : Type u} (M : Set X) (W : Set (M × M)) : Set (X × X) :=
  Prod.map (Subtype.val : M → X) (Subtype.val : M → X) '' W

/-- Auxiliary: pulling the image of `W` back to `M × M` gives `W` back. -/
private lemma subspacePre_inclImage {X : Type u} (M : Set X) (W : Set (M × M)) :
    subspacePre M (inclImage M W) = W := by
  ext p
  constructor
  · rintro ⟨r, hr, hrp⟩
    have hrp' : r = p :=
      Prod.ext (Subtype.ext (congrArg Prod.fst hrp)) (Subtype.ext (congrArg Prod.snd hrp))
    rw [← hrp']
    exact hr
  · intro hp
    exact ⟨p, hp, rfl⟩

/-- Engelking 8.2.D.subspace-uniformity. For a uniformity `𝒰` on `X` and a subset `M ⊆ X`, the family
`𝒰_M = {(M × M) ∩ V : V ∈ 𝒰}` satisfies the uniformity axioms (U1)-(U4) on `M`, so `(M, 𝒰_M)` is a
uniform space. -/
theorem subspace_family_isUniformity {X : Type u} (U : Set (Set (X × X)))
    (hU : IsUniformity U) (M : Set X) :
    IsUniformity (subspaceUniformity U M) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- nonemptiness: take the preimage of any member of `𝒰`
    obtain ⟨V, hV⟩ := hU.nonempty
    exact ⟨subspacePre M V, V, hV, rfl⟩
  · -- every member is an entourage of the diagonal of `M`
    rintro _ ⟨V, hV, rfl⟩
    constructor
    · intro p hp
      have h : p.1 = p.2 := hp
      show ((p.1 : X), (p.2 : X)) ∈ V
      rw [h]
      exact (hU.diag V hV).1 (show ((p.2 : X), (p.2 : X)) ∈ (SetRel.id : Set (X × X)) from rfl)
    · ext p
      exact isDiag_mem_swap_iff (hU.diag V hV) (p.1 : X) (p.2 : X)
  · -- (U1) upward closure inside the diagonal entourages of `M`
    rintro _ ⟨V, hV, rfl⟩ W hW hsub
    set I : Set (X × X) := inclImage M W with hI_def
    have hI : ∀ a b : X, (b, a) ∈ I → (a, b) ∈ I := by
      rintro a b ⟨r, hr, hrp⟩
      exact ⟨r.swap, (isDiag_mem_swap_iff hW r.1 r.2).2 hr,
        Prod.ext (congrArg Prod.snd hrp) (congrArg Prod.fst hrp)⟩
    have hsymm : ∀ a b : X, (b, a) ∈ V ∪ I ↔ (a, b) ∈ V ∪ I := fun a b =>
      or_congr (isDiag_mem_swap_iff (hU.diag V hV) a b) ⟨hI a b, hI b a⟩
    have hVd : IsDiagEntourage (V ∪ I) := by
      constructor
      · intro p hp
        exact Or.inl ((hU.diag V hV).1 hp)
      · ext p
        exact hsymm p.1 p.2
    refine ⟨V ∪ I, hU.up V hV (V ∪ I) hVd subset_union_left, ?_⟩
    have hpre : subspacePre M (V ∪ I) = subspacePre M V ∪ subspacePre M I :=
      Set.preimage_union
    rw [hpre, hI_def, subspacePre_inclImage]
    exact Set.union_eq_right.2 hsub
  · -- (U2) closure under finite intersections
    rintro _ ⟨V₁, h₁, rfl⟩ _ ⟨V₂, h₂, rfl⟩
    exact ⟨V₁ ∩ V₂, hU.inter V₁ h₁ V₂ h₂, Set.preimage_inter⟩
  · -- (U3) every member contains the double composite of a smaller member
    rintro _ ⟨V, hV, rfl⟩
    obtain ⟨W₀, hW₀, hWV⟩ := hU.comp V hV
    refine ⟨subspacePre M W₀, ⟨W₀, hW₀, rfl⟩, ?_⟩
    rintro ⟨a, c⟩ ⟨b, hab, hbc⟩
    exact hWV ⟨(b : X), hab, hbc⟩
  · -- (U4) the intersection of the family is the diagonal of `M`
    apply Set.Subset.antisymm
    · intro p hp
      have hall : ((p.1 : X), (p.2 : X)) ∈ ⋂₀ U := by
        rw [Set.mem_sInter]
        intro V hV
        exact Set.mem_sInter.1 hp (subspacePre M V) ⟨V, hV, rfl⟩
      rw [hU.sInter_eq] at hall
      exact Subtype.ext hall
    · rintro ⟨a, b⟩ hab
      have hab' : a = b := hab
      rw [Set.mem_sInter]
      rintro _ ⟨V, hV, rfl⟩
      exact (hU.diag V hV).1 (show ((a : X), (b : X)) ∈ (SetRel.id : Set (X × X)) from
        congrArg Subtype.val hab')

end Engelking
