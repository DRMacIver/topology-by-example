import Engelking.Glossary.Ch7
import Engelking.Ch7.S7_1.I7_1_1
open Set Topology
namespace Engelking

universe u

/-- Helper: `Ind Y` is never below `-1`. -/
private theorem ind_closed_ge_neg_one (Y : Type u) [TopologicalSpace Y] :
    ((-1 : ℤ) : WithTop ℤ) ≤ Ind Y := by
  unfold Ind levelValue
  split_ifs with h
  · exact WithTop.coe_le_coe.2 (by omega)
  · exact le_top

/-- Helper: the codomain restriction of a closed embedding into a set containing its range is again a
closed embedding. -/
private theorem ind_closed_isClosedEmbedding_codRestrict {Y X : Type u} [TopologicalSpace Y]
    [TopologicalSpace X] {f : Y → X} (hf : IsClosedEmbedding f) (T : Set X) (hT : ∀ y, f y ∈ T) :
    IsClosedEmbedding (Set.codRestrict f T hT) := by
  refine ⟨?_, ?_⟩
  · exact (IsEmbedding.subtypeVal).of_comp_iff.1 hf.isEmbedding
  · have hrange : Set.range (Set.codRestrict f T hT) = Subtype.val ⁻¹' Set.range f := by
      ext y
      constructor
      · rintro ⟨z, rfl⟩
        exact ⟨z, rfl⟩
      · rintro ⟨z, hz⟩
        exact ⟨z, Subtype.ext hz⟩
    rw [hrange]
    exact hf.isClosed_range.preimage continuous_subtype_val

/-- Level form of 7.1.3, proved by induction on the level `k`. Unlike 7.1.1 the argument needs no
normality: a closed set `A` of `Y` is sent to a closed set of `X`, the open set `U` given by the
hypothesis on `X` pulls back to an open set of `Y`, and its frontier maps into the frontier of `U`
as a closed embedding. -/
private theorem indLargeLEShift_of_closedEmbedding (k : ℕ) :
    ∀ (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] (f : Y → X),
      IsClosedEmbedding f → IndLargeLEShift k X → IndLargeLEShift k Y := by
  induction k with
  | zero =>
    intro X Y _ _ f _ h
    have : IsEmpty X := h
    show IsEmpty Y
    exact ⟨fun y => this.false (f y)⟩
  | succ k ih =>
    intro X Y _ _ f hf h A V hA hV hAV
    obtain ⟨O, hO, hOV⟩ := hf.isEmbedding.isInducing.isOpen_iff.1 hV
    have hfA : f '' A ⊆ O := by
      rintro _ ⟨a, ha, rfl⟩
      have : a ∈ f ⁻¹' O := by
        rw [hOV]
        exact hAV ha
      exact this
    have hfAc : IsClosed (f '' A) := hf.isClosedMap A hA
    obtain ⟨U, hU, hAU, hUO, hk⟩ := h (f '' A) O hfAc hO hfA
    have hU' : IsOpen (f ⁻¹' U) := hU.preimage hf.continuous
    refine ⟨f ⁻¹' U, hU', ?_, ?_, ?_⟩
    · intro a ha
      exact hAU ⟨a, ha, rfl⟩
    · intro y hy
      have : y ∈ f ⁻¹' O := hUO hy
      rw [hOV] at this
      exact this
    · have hmaps : ∀ y ∈ frontier (f ⁻¹' U), f y ∈ frontier U := by
        intro y hy
        rw [hU'.frontier_eq] at hy
        rw [hU.frontier_eq]
        exact ⟨map_mem_closure hf.continuous hy.1 (fun z hz => hz), hy.2⟩
      have hcl : IsClosedEmbedding (f ∘ (Subtype.val : frontier (f ⁻¹' U) → Y)) :=
        hf.comp (IsClosed.isClosedEmbedding_subtypeVal (isClosed_frontier : IsClosed (frontier (f ⁻¹' U))))
      have hg := ind_closed_isClosedEmbedding_codRestrict hcl (frontier U)
        (fun y => hmaps y.1 y.2)
      exact ih _ _ _ hg hk

/-- Engelking 7.1.3. If `M` is a closed subspace of a normal space `X`, then the Brouwer-Čech
dimension of `M` is at most that of `X`. -/
theorem Ind_closed_subspace_le {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X)
    (M : Set X) (hM : IsClosed M) :
    Ind ↥M ≤ Ind X := by
  -- The argument does not use normality; `Ind` is only defined for normal spaces in the book.
  have _hn : IsNormalSpace X := hX
  rcases eq_or_ne (Ind X) ⊤ with htop | hne
  · rw [htop]
    exact le_top
  obtain ⟨m, hm⟩ := WithTop.ne_top_iff_exists.1 hne
  have hm1 : -1 ≤ m := WithTop.coe_le_coe.1 (hm ▸ ind_closed_ge_neg_one X)
  rcases eq_or_lt_of_le hm1 with hm' | hm'
  · subst hm'
    have hE : IsEmpty X := (Ind_eq_neg_one_iff X).1 hm.symm
    have hEM : IsEmpty ↥M := ⟨fun x => isEmptyElim x.1⟩
    exact le_of_eq (((Ind_eq_neg_one_iff ↥M).2 hEM).trans hm)
  · obtain ⟨n, rfl⟩ := Int.eq_ofNat_of_zero_le (by omega : 0 ≤ m)
    have hle : Ind X ≤ ((n : ℤ) : WithTop ℤ) := hm.symm.le
    have h2 : IndLargeLEShift (n + 1) X := (Ind_le_iff X n).1 hle
    have h3 : IndLargeLEShift (n + 1) ↥M :=
      indLargeLEShift_of_closedEmbedding (n + 1) X ↥M Subtype.val
        (IsClosed.isClosedEmbedding_subtypeVal hM) h2
    exact ((Ind_le_iff ↥M n).2 h3).trans hm.le

end Engelking
