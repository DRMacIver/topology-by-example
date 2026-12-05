import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

universe u

variable {X : Type u}

/-- Engelking 1.1.8. The sets avoiding a fixed point `x₀`, together with the sets with finite
complement, form the open sets of a topology on `X`. -/
theorem cofiniteAtPoint_exists_topology (x₀ : X) [Infinite X] :
    ∃ t : TopologicalSpace X, ∀ U : Set X, IsOpen[t] U ↔ x₀ ∉ U ∨ Uᶜ.Finite := by
  exact ⟨cofiniteAtPoint x₀, fun U => isOpen_cofiniteAtPoint_iff x₀ U⟩

/-! Auxiliary facts about `cofiniteAtPoint x₀`. -/

/-- A singleton `{x}` with `x ≠ x₀` is open. -/
private theorem cof_isOpen_singleton {x₀ x : X} (hx : x ≠ x₀) :
    IsOpen[cofiniteAtPoint x₀] ({x} : Set X) :=
  (isOpen_cofiniteAtPoint_iff x₀ _).2 (Or.inl fun h => hx (mem_singleton_iff.1 h).symm)

/-- The complement of any singleton is open (it has finite complement). -/
private theorem cof_isOpen_compl_singleton (x₀ x : X) :
    IsOpen[cofiniteAtPoint x₀] ({x}ᶜ : Set X) :=
  (isOpen_cofiniteAtPoint_iff x₀ _).2 (Or.inr (by rw [compl_compl]; exact finite_singleton x))

/-- Every singleton is closed. -/
private theorem cof_isClosed_singleton (x₀ x : X) :
    IsClosed[cofiniteAtPoint x₀] ({x} : Set X) :=
  (@isOpen_compl_iff X {x} (cofiniteAtPoint x₀)).1 (cof_isOpen_compl_singleton x₀ x)

/-- The singletons `{x}`, `x ≠ x₀`, form a family of the same cardinality as `X`. -/
private theorem cof_mk_singletons_ne (x₀ : X) [Infinite X] :
    Cardinal.mk {U : Set X | ∃ x, x ≠ x₀ ∧ U = {x}} = Cardinal.mk X := by
  have hset : {U : Set X | ∃ x, x ≠ x₀ ∧ U = {x}} =
      Set.range (fun x : {x : X // x ≠ x₀} => ({x.1} : Set X)) := by
    ext U
    constructor
    · rintro ⟨x, hx, rfl⟩
      exact ⟨⟨x, hx⟩, rfl⟩
    · rintro ⟨⟨x, hx⟩, rfl⟩
      exact ⟨x, hx, rfl⟩
  have hinj : Function.Injective (fun x : {x : X // x ≠ x₀} => ({x.1} : Set X)) := by
    intro a b h
    exact Subtype.ext (Set.singleton_injective h)
  rw [hset]
  refine (Cardinal.mk_congr (Equiv.ofInjective _ hinj)).symm.trans ?_
  have h1 : Cardinal.mk {x : X // x ≠ x₀} = Cardinal.mk (({x₀}ᶜ : Set X)) := rfl
  rw [h1, Cardinal.mk_compl_of_infinite {x₀}
    (by rw [Cardinal.mk_singleton]; exact Cardinal.one_lt_aleph0.trans_le (Cardinal.aleph0_le_mk X))]

/-- If `B` is a base for `cofiniteAtPoint x₀`, then `{x}` belongs to `B` for every `x ≠ x₀`. -/
private theorem cof_singleton_mem_of_isBase {x₀ x : X} {B : Set (Set X)}
    (hB : @IsBase X (cofiniteAtPoint x₀) B) (hx : x ≠ x₀) : ({x} : Set X) ∈ B := by
  unfold IsBase at hB
  obtain ⟨A, hAB, hA⟩ := hB.2 {x} (cof_isOpen_singleton hx) (singleton_nonempty x)
  have hxA : x ∈ ⋃₀ A := by
    rw [← hA]
    exact mem_singleton x
  obtain ⟨U, hUA, hxU⟩ := hxA
  have hsub : U ⊆ {x} := (subset_sUnion_of_mem hUA).trans hA.symm.subset
  have hUeq : U = {x} := Subset.antisymm hsub (singleton_subset_iff.2 hxU)
  rw [← hUeq]
  exact hAB hUA

/-- Engelking 1.1.8. Every singleton `{x}` with `x ≠ x₀` is open and closed in the topology
`cofiniteAtPoint x₀`. -/
theorem cofiniteAtPoint_isClopen_singleton (x₀ : X) [Infinite X] {x : X} (hx : x ≠ x₀) :
    @IsClopen X (cofiniteAtPoint x₀) {x} := by
  unfold IsClopen
  exact ⟨cof_isClosed_singleton x₀ x, cof_isOpen_singleton hx⟩

/-- Engelking 1.1.8. The singleton `{x₀}` is closed in the topology `cofiniteAtPoint x₀`. -/
theorem cofiniteAtPoint_isClosed_singleton_basepoint (x₀ : X) [Infinite X] :
    @IsClosed X (cofiniteAtPoint x₀) {x₀} :=
  cof_isClosed_singleton x₀ x₀

/-- Engelking 1.1.8. The singleton `{x₀}` is not open in the topology `cofiniteAtPoint x₀`. -/
theorem cofiniteAtPoint_not_isOpen_singleton_basepoint (x₀ : X) [Infinite X] :
    ¬ IsOpen[cofiniteAtPoint x₀] {x₀} := by
  intro h
  rcases (isOpen_cofiniteAtPoint_iff x₀ _).1 h with h' | h'
  · exact h' (mem_singleton x₀)
  · have hu : (univ : Set X).Finite := by
      have := h'.union (finite_singleton x₀)
      rwa [compl_union_self] at this
    have : Finite X := Set.finite_univ_iff.1 hu
    exact not_finite X

/-- Engelking 1.1.8. The one-point sets `{x}` with `x ≠ x₀` together with the sets `X \ F`,
`F` finite, form a base of the topology `cofiniteAtPoint x₀`. -/
theorem cofiniteAtPoint_isBase (x₀ : X) [Infinite X] (B : Set (Set X))
    (hB : B = {U | ∃ x, x ≠ x₀ ∧ U = {x}} ∪ {U | ∃ F : Set X, F.Finite ∧ U = Fᶜ}) :
    @IsBase X (cofiniteAtPoint x₀) B := by
  subst hB
  unfold IsBase
  refine ⟨?_, ?_⟩
  · rintro U (⟨x, hx, rfl⟩ | ⟨F, hF, rfl⟩)
    · exact cof_isOpen_singleton hx
    · exact (isOpen_cofiniteAtPoint_iff x₀ _).2 (Or.inr (by rw [compl_compl]; exact hF))
  · intro V hV _
    rcases (isOpen_cofiniteAtPoint_iff x₀ V).1 hV with h | h
    · refine ⟨{U | ∃ x ∈ V, U = {x}}, ?_, ?_⟩
      · rintro U ⟨x, hxV, rfl⟩
        exact Or.inl ⟨x, fun hx => h (by rw [← hx]; exact hxV), rfl⟩
      · ext y
        constructor
        · intro hy
          exact ⟨{y}, ⟨y, hy, rfl⟩, mem_singleton y⟩
        · rintro ⟨U, ⟨x, hxV, rfl⟩, hy⟩
          rw [mem_singleton_iff.1 hy]
          exact hxV
    · refine ⟨{V}, ?_, ?_⟩
      · rintro U hU
        rw [mem_singleton_iff.1 hU]
        exact Or.inr ⟨Vᶜ, h, (compl_compl V).symm⟩
      · exact (sUnion_singleton V).symm

/-- Engelking 1.1.8. The base described above has cardinality equal to that of `X`. -/
theorem cofiniteAtPoint_base_mk_eq (x₀ : X) [Infinite X] (B : Set (Set X))
    (hB : B = {U | ∃ x, x ≠ x₀ ∧ U = {x}} ∪ {U | ∃ F : Set X, F.Finite ∧ U = Fᶜ}) :
    Cardinal.mk B = Cardinal.mk X := by
  apply le_antisymm
  · -- Every member of the base is of the form `{x}` or `(↑F)ᶜ`, so it lies in the range of
    -- a map out of `X ⊕ Finset X`.
    let f : X ⊕ Finset X → Set X := fun s =>
      s.elim (fun x : X => ({x} : Set X)) (fun F : Finset X => (↑F : Set X)ᶜ)
    have hsub : B ⊆ Set.range f := by
      rw [hB]
      rintro U (⟨x, hx, rfl⟩ | ⟨F, hF, rfl⟩)
      · exact ⟨Sum.inl x, rfl⟩
      · exact ⟨Sum.inr hF.toFinset, by simp [f]⟩
    calc Cardinal.mk B ≤ Cardinal.mk (Set.range f) := Cardinal.mk_le_mk_of_subset hsub
      _ ≤ Cardinal.mk (X ⊕ Finset X) := Cardinal.mk_range_le
      _ = Cardinal.mk X + Cardinal.mk (Finset X) := by
          simp only [Cardinal.mk_sum, Cardinal.lift_id]
      _ = Cardinal.mk X := by
          rw [Cardinal.mk_finset_of_infinite X, Cardinal.add_eq_self (Cardinal.aleph0_le_mk X)]
  · refine (cof_mk_singletons_ne x₀).symm.le.trans (Cardinal.mk_le_mk_of_subset ?_)
    rw [hB]
    exact Set.subset_union_left

/-- Engelking 1.1.8. Every base of the topology `cofiniteAtPoint x₀` has cardinality at least
that of `X`, so the base above is of minimal cardinality. -/
theorem cofiniteAtPoint_base_mk_ge (x₀ : X) [Infinite X] (B : Set (Set X))
    (hB : @IsBase X (cofiniteAtPoint x₀) B) :
    Cardinal.mk X ≤ Cardinal.mk B := by
  have hS : {U : Set X | ∃ x, x ≠ x₀ ∧ U = {x}} ⊆ B := by
    rintro U ⟨x, hx, rfl⟩
    exact cof_singleton_mem_of_isBase hB hx
  calc Cardinal.mk X = Cardinal.mk {U : Set X | ∃ x, x ≠ x₀ ∧ U = {x}} :=
        (cof_mk_singletons_ne x₀).symm
    _ ≤ Cardinal.mk B := Cardinal.mk_le_mk_of_subset hS

/-- Engelking 1.1.8. The weight of the topology `cofiniteAtPoint x₀` equals the cardinality of `X`. -/
theorem cofiniteAtPoint_weight (x₀ : X) [Infinite X] :
    @weight X (cofiniteAtPoint x₀) = Cardinal.mk X := by
  have hbase := cofiniteAtPoint_isBase x₀ _ rfl
  refine le_antisymm ?_ ?_
  · exact (@weight_le_mk X (cofiniteAtPoint x₀) _ hbase).trans
      (cofiniteAtPoint_base_mk_eq x₀ _ rfl).le
  · unfold weight
    refine le_csInf ⟨_, _, hbase, rfl⟩ ?_
    rintro κ ⟨B', hB', rfl⟩
    exact cofiniteAtPoint_base_mk_ge x₀ B' hB'

/-- Engelking 1.1.8. The one-point sets `{x}` with `x ≠ x₀` together with all sets `X \ {x}`
form a subbase of the topology `cofiniteAtPoint x₀`. -/
theorem cofiniteAtPoint_isSubbase (x₀ : X) [Infinite X] (P : Set (Set X))
    (hP : P = {U | ∃ x, x ≠ x₀ ∧ U = {x}} ∪ {U | ∃ x : X, U = {x}ᶜ}) :
    @IsSubbase X (cofiniteAtPoint x₀) P := by
  have hmem1 : ∀ x : X, x ≠ x₀ → ({x} : Set X) ∈ P := fun x hx => by
    rw [hP]
    exact Or.inl ⟨x, hx, rfl⟩
  have hmem2 : ∀ x : X, ({x}ᶜ : Set X) ∈ P := fun x => by
    rw [hP]
    exact Or.inr ⟨x, rfl⟩
  have hopen : ∀ U ∈ P, IsOpen[cofiniteAtPoint x₀] U := by
    intro U hU
    rw [hP] at hU
    rcases hU with ⟨x, hx, rfl⟩ | ⟨x, rfl⟩
    · exact cof_isOpen_singleton hx
    · exact cof_isOpen_compl_singleton x₀ x
  refine (@isSubbase_iff X (cofiniteAtPoint x₀) _).2 ⟨hopen, ?_, ?_⟩
  · apply le_antisymm (le_generateFrom hopen)
    intro U hU
    rcases (isOpen_cofiniteAtPoint_iff x₀ U).1 hU with h | h
    · -- `U` is the union of the singletons `{x}`, `x ∈ U`; each such `{x}` lies in `P`.
      have hU' : U = ⋃₀ {V : Set X | ∃ x ∈ U, V = {x}} := by
        ext y
        constructor
        · intro hy
          exact ⟨{y}, ⟨y, hy, rfl⟩, mem_singleton y⟩
        · rintro ⟨V, ⟨x, hx, rfl⟩, hy⟩
          rw [mem_singleton_iff.1 hy]
          exact hx
      rw [hU']
      refine @isOpen_sUnion X (TopologicalSpace.generateFrom P) _ ?_
      rintro V ⟨x, hxU, rfl⟩
      exact TopologicalSpace.isOpen_generateFrom_of_mem (hmem1 x fun e => h (by rw [← e]; exact hxU))
    · -- `U` is the intersection of the sets `X \ {x}`, `x ∈ Uᶜ`, a finite family.
      have hU' : U = ⋂₀ ((fun x : X => ({x}ᶜ : Set X)) '' Uᶜ) := by
        ext y
        constructor
        · intro hy
          rintro S ⟨x, hx, rfl⟩ hyx
          rw [mem_singleton_iff.1 hyx] at hy
          exact hx hy
        · intro hy
          by_contra hyU
          exact (hy {y}ᶜ ⟨y, hyU, rfl⟩) (mem_singleton y)
      rw [hU']
      refine @Set.Finite.isOpen_sInter X (TopologicalSpace.generateFrom P) _ (h.image _) ?_
      rintro S ⟨x, -, rfl⟩
      exact TopologicalSpace.isOpen_generateFrom_of_mem (hmem2 x)
  · refine eq_univ_of_forall fun x => ?_
    by_cases hx : x = x₀
    · obtain ⟨y, hy⟩ := exists_ne x₀
      refine ⟨{y}ᶜ, hmem2 y, ?_⟩
      rw [hx]
      intro h
      exact hy (mem_singleton_iff.1 h).symm
    · exact ⟨{x}, hmem1 x hx, mem_singleton x⟩

/-- Engelking 1.1.8. Closure of a finite set in the topology `cofiniteAtPoint x₀` is the set itself. -/
theorem cofiniteAtPoint_closure_of_finite (x₀ : X) [Infinite X] {A : Set X} (hA : A.Finite) :
    @closure X (cofiniteAtPoint x₀) A = A := by
  have hcl : @IsClosed X (cofiniteAtPoint x₀) A :=
    (@isOpen_compl_iff X A (cofiniteAtPoint x₀)).1
      ((isOpen_cofiniteAtPoint_iff x₀ _).2 (Or.inr (by rw [compl_compl]; exact hA)))
  exact @IsClosed.closure_eq X (cofiniteAtPoint x₀) A hcl

/-- Engelking 1.1.8. Closure of an infinite set in the topology `cofiniteAtPoint x₀` is the set
together with `x₀`. -/
theorem cofiniteAtPoint_closure_of_infinite (x₀ : X) [Infinite X] {A : Set X} (hA : A.Infinite) :
    @closure X (cofiniteAtPoint x₀) A = A ∪ {x₀} := by
  apply Set.Subset.antisymm
  · have hcl : @IsClosed X (cofiniteAtPoint x₀) (A ∪ {x₀}) := by
      refine (@isOpen_compl_iff X (A ∪ {x₀}) (cofiniteAtPoint x₀)).1
        ((isOpen_cofiniteAtPoint_iff x₀ _).2 (Or.inl ?_))
      intro h
      exact h (Set.mem_union_right _ (mem_singleton x₀))
    exact @closure_minimal X (cofiniteAtPoint x₀) A (A ∪ {x₀}) subset_union_left hcl
  · have hx0 : x₀ ∈ @closure X (cofiniteAtPoint x₀) A := by
      refine (@mem_closure_iff X (cofiniteAtPoint x₀) x₀ A).2 ?_
      intro o ho hx
      rcases (isOpen_cofiniteAtPoint_iff x₀ o).1 ho with h | h
      · exact absurd hx h
      · by_contra hne
        exact hA (h.subset fun a ha hao => hne ⟨a, hao, ha⟩)
    exact Set.union_subset (@subset_closure X (cofiniteAtPoint x₀) A)
      (singleton_subset_iff.2 hx0)

/-- Engelking 1.1.8. Interior of a set with finite complement, in the topology
`cofiniteAtPoint x₀`, is the set itself. -/
theorem cofiniteAtPoint_interior_of_compl_finite (x₀ : X) [Infinite X] {A : Set X}
    (hA : Aᶜ.Finite) :
    @interior X (cofiniteAtPoint x₀) A = A := by
  have hopen : IsOpen[cofiniteAtPoint x₀] A := (isOpen_cofiniteAtPoint_iff x₀ A).2 (Or.inr hA)
  exact @IsOpen.interior_eq X (cofiniteAtPoint x₀) A hopen

/-- Engelking 1.1.8. Interior of a set with infinite complement, in the topology
`cofiniteAtPoint x₀`, is the set with `x₀` removed. -/
theorem cofiniteAtPoint_interior_of_compl_infinite (x₀ : X) [Infinite X] {A : Set X}
    (hA : Aᶜ.Infinite) :
    @interior X (cofiniteAtPoint x₀) A = A \ {x₀} := by
  have hW : IsOpen[cofiniteAtPoint x₀] (A \ {x₀}) :=
    (isOpen_cofiniteAtPoint_iff x₀ _).2 (Or.inl fun h => h.2 (mem_singleton x₀))
  apply Set.Subset.antisymm
  · intro x hx
    refine ⟨(@interior_subset X (cofiniteAtPoint x₀) A) hx, fun hxx => ?_⟩
    have hx0 : x₀ ∈ @interior X (cofiniteAtPoint x₀) A := (mem_singleton_iff.1 hxx) ▸ hx
    have hI : IsOpen[cofiniteAtPoint x₀] (@interior X (cofiniteAtPoint x₀) A) :=
      @isOpen_interior X (cofiniteAtPoint x₀) A
    rcases (isOpen_cofiniteAtPoint_iff x₀ _).1 hI with h1 | h2
    · exact h1 hx0
    · exact hA (h2.subset (compl_subset_compl.2 (@interior_subset X (cofiniteAtPoint x₀) A)))
  · exact @interior_maximal X (cofiniteAtPoint x₀) A (A \ {x₀}) Set.sdiff_subset hW

/-- Engelking 1.1.8. In the topology `cofiniteAtPoint x₀`, any two infinite closed sets meet. -/
theorem cofiniteAtPoint_inter_nonempty_of_infinite_closed (x₀ : X) [Infinite X] {F G : Set X}
    (hF : @IsClosed X (cofiniteAtPoint x₀) F) (hG : @IsClosed X (cofiniteAtPoint x₀) G)
    (hFi : F.Infinite) (hGi : G.Infinite) :
    (F ∩ G).Nonempty := by
  have hx₀F : x₀ ∈ F := by
    have h2 : x₀ ∈ @closure X (cofiniteAtPoint x₀) F := by
      rw [cofiniteAtPoint_closure_of_infinite x₀ hFi]
      exact Set.mem_union_right _ (mem_singleton x₀)
    rwa [@IsClosed.closure_eq X (cofiniteAtPoint x₀) F hF] at h2
  have hx₀G : x₀ ∈ G := by
    have h2 : x₀ ∈ @closure X (cofiniteAtPoint x₀) G := by
      rw [cofiniteAtPoint_closure_of_infinite x₀ hGi]
      exact Set.mem_union_right _ (mem_singleton x₀)
    rwa [@IsClosed.closure_eq X (cofiniteAtPoint x₀) G hG] at h2
  exact ⟨x₀, hx₀F, hx₀G⟩

end Engelking
