import Engelking.Glossary.Ch5
open Set Topology
namespace Engelking

universe u

-- Local finiteness of the closures of a family: if each `W i` lies in some `H x`, then only finitely
-- many `F s` meet `closure (W i)`, since `closure (W i) ⊆ closure (H x)`.
private lemma finite_closure_meet {X : Type u} [TopologicalSpace X] {S ι : Type*} (F : S → Set X)
    (H : X → Set X) (hHF : ∀ x, {s | (closure (H x) ∩ F s).Nonempty}.Finite)
    (W : ι → Set X) (hWH : IsRefinement W H) (i : ι) :
    {s | (closure (W i) ∩ F s).Nonempty}.Finite := by
  obtain ⟨x, hx⟩ := hWH i
  exact (hHF x).subset fun s ⟨y, hy1, hy2⟩ => ⟨y, closure_mono hx hy1, hy2⟩

-- LOCAL DEF: the sets `V_s` of the construction in the proof of 5.1.18. Given sets `F s` and an
-- indexed family `W` of open sets, `V_s` is the complement of the union of the members `W i` whose
-- closure does not meet `F s`.
/-- Engelking 5.1.19. The sets `V_s` of the construction in the proof of 5.1.18: the complement of
the union of the closures of those members `W i` of `W` whose closure misses `F s` (`V_s = X ∖ ⋃{W̄ : W̄ ∩ F_s = ∅}`). -/
def constructionSet {X : Type u} [TopologicalSpace X] {S ι : Type*} (F : S → Set X) (W : ι → Set X)
    (s : S) : Set X :=
  (⋃ (i : ι) (_ : closure (W i) ∩ F s = ∅), closure (W i))ᶜ

/-- Engelking 5.1.19. In the construction of 5.1.18, applied to a locally finite family of closed
sets in a paracompact space, the resulting family `{V_s}` is locally finite. Here the neighbourhoods
`H x` each meet the closure of only finitely many `F s`, and `W` is a locally finite open refinement
of `{H x}`. -/
theorem locallyFiniteFamily_constructionSet
    {X : Type u} [TopologicalSpace X] {S ι : Type*} (hX : IsParacompact X)
    (F : S → Set X) (hF : ∀ s, IsClosed (F s)) (hFl : LocallyFiniteFamily F)
    (H : X → Set X) (hH : ∀ x, IsNbhd x (H x))
    (hHF : ∀ x, {s | (closure (H x) ∩ F s).Nonempty}.Finite)
    (W : ι → Set X) (hW : IsOpenCover W) (hWl : LocallyFiniteFamily W)
    (hWH : IsRefinement W H) :
    LocallyFiniteFamily (constructionSet F W) := by
  have _ := hX
  have _ := hF
  have _ := hFl
  have _ := hH
  intro x
  obtain ⟨O, hO, hOfin⟩ := hWl x
  refine ⟨O, hO, (hOfin.biUnion fun i _ => finite_closure_meet F H hHF W hWH i).subset ?_⟩
  rintro s ⟨y, hyO, hyV⟩
  have hcov : (⋃ i, W i) = univ := hW.1
  obtain ⟨j, hj⟩ := mem_iUnion.1 (show y ∈ ⋃ i, W i by rw [hcov]; exact mem_univ y)
  have hne : (closure (W j) ∩ F s).Nonempty := by
    by_contra hem
    have hem' : closure (W j) ∩ F s = ∅ := Set.not_nonempty_iff_eq_empty.1 hem
    unfold constructionSet at hyV
    exact (mem_compl_iff _ _).1 hyV (mem_iUnion.2 ⟨j, mem_iUnion.2 ⟨hem', subset_closure hj⟩⟩)
  exact mem_iUnion₂.2 ⟨j, ⟨y, hyO, hj⟩, hne⟩

-- NOTE: the book's text says the sets `V_s` are open. For the sets built literally as in 5.1.18
-- they are complements of open unions and so are closed in general; see the translator notes.
/-- Engelking 5.1.19. In the construction of 5.1.18, applied to a locally finite family of closed
sets in a paracompact space, each set `V_s` of the resulting family is open. -/
theorem isOpen_constructionSet
    {X : Type u} [TopologicalSpace X] {S ι : Type*} (hX : IsParacompact X)
    (F : S → Set X) (hF : ∀ s, IsClosed (F s)) (hFl : LocallyFiniteFamily F)
    (H : X → Set X) (hH : ∀ x, IsNbhd x (H x))
    (hHF : ∀ x, {s | (closure (H x) ∩ F s).Nonempty}.Finite)
    (W : ι → Set X) (hW : IsOpenCover W) (hWl : LocallyFiniteFamily W)
    (hWH : IsRefinement W H) (s : S) :
    IsOpen (constructionSet F W s) := by
  have _ := hX
  have _ := hF
  have _ := hFl
  have _ := hH
  have _ := hHF
  have _ := hW
  have _ := hWH
  have hloc : LocallyFinite (fun i => ⋃ (_ : closure (W i) ∩ F s = ∅), closure (W i)) :=
    (locallyFiniteFamily_iff.1 hWl).closure.subset fun i => iUnion_subset fun _ => subset_refl _
  have hgc : ∀ i, IsClosed (⋃ (_ : closure (W i) ∩ F s = ∅), closure (W i)) := by
    intro i
    by_cases h : closure (W i) ∩ F s = ∅
    · simp [h, isClosed_closure]
    · simp [h]
  have hcl : IsClosed (⋃ i, ⋃ (_ : closure (W i) ∩ F s = ∅), closure (W i)) :=
    hloc.isClosed_iUnion hgc
  unfold constructionSet
  exact isOpen_compl_iff.2 hcl

/-- Engelking 5.1.19. In the construction of 5.1.18, applied to a locally finite family of closed
sets in a paracompact space, each closed set `F s` lies in the corresponding set `V s`. -/
theorem subset_constructionSet
    {X : Type u} [TopologicalSpace X] {S ι : Type*} (hX : IsParacompact X)
    (F : S → Set X) (hF : ∀ s, IsClosed (F s)) (hFl : LocallyFiniteFamily F)
    (H : X → Set X) (hH : ∀ x, IsNbhd x (H x))
    (hHF : ∀ x, {s | (closure (H x) ∩ F s).Nonempty}.Finite)
    (W : ι → Set X) (hW : IsOpenCover W) (hWl : LocallyFiniteFamily W)
    (hWH : IsRefinement W H) (s : S) :
    F s ⊆ constructionSet F W s := by
  have _ := hX
  have _ := hF
  have _ := hFl
  have _ := hH
  have _ := hHF
  have _ := hW
  have _ := hWl
  have _ := hWH
  intro y hy
  unfold constructionSet
  intro hmem
  obtain ⟨i, hi⟩ := mem_iUnion.1 hmem
  obtain ⟨hP, hyc⟩ := mem_iUnion.1 hi
  have hyin : y ∈ closure (W i) ∩ F s := ⟨hyc, hy⟩
  rw [hP] at hyin
  simp at hyin

end Engelking
