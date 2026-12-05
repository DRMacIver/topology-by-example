import Engelking.Glossary.Ch7
open Set Topology
namespace Engelking

universe u

/-- Helper: `Ind Y` is never below `-1`. -/
private lemma ind_normal_U_ge_neg_one (Y : Type u) [TopologicalSpace Y] :
    ((-1 : ℤ) : WithTop ℤ) ≤ Ind Y := by
  unfold Ind levelValue
  split_ifs with h
  · rw [WithTop.coe_le_coe]
    omega
  · exact le_top

/-- Helper: the level condition `IndLargeLEShift m` is the bound `Ind ≤ m - 1`. -/
private lemma ind_normal_U_le_sub_one_iff (m : ℕ) (Y : Type u) [TopologicalSpace Y] :
    Ind Y ≤ ((((m : ℤ) - 1 : ℤ)) : WithTop ℤ) ↔ IndLargeLEShift m Y := by
  cases m with
  | zero =>
    have h1 : (((0 : ℕ) : ℤ) - 1 : ℤ) = -1 := by norm_num
    rw [h1]
    constructor
    · intro h
      exact (Ind_eq_neg_one_iff Y).1 (le_antisymm h (ind_normal_U_ge_neg_one Y))
    · intro h
      exact ((Ind_eq_neg_one_iff Y).2 h).le
  | succ n =>
    have h1 : (((n + 1 : ℕ) : ℤ) - 1 : ℤ) = (n : ℤ) := by omega
    rw [h1]
    exact Ind_le_iff Y n

/-- Helper: the codomain restriction of a closed embedding into a set containing its range is again a
closed embedding. -/
private lemma ind_normal_U_isClosedEmbedding_codRestrict {Y X : Type u} [TopologicalSpace Y]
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

/-- Helper (closed subspaces, level form): for every level `k`, if `X` has `IndLargeLEShift k`
then so does every space admitting a closed embedding into `X`. Proved by induction on `k`, without
normality. This is the level form of 7.1.3, used here only for the frontiers of the sets `U`. -/
private lemma ind_normal_U_closedEmb (k : ℕ) : ∀ (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y]
    (f : Y → X), IsClosedEmbedding f → IndLargeLEShift k X → IndLargeLEShift k Y := by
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
      have hg := ind_normal_U_isClosedEmbedding_codRestrict hcl (frontier U)
        (fun y => hmaps y.1 y.2)
      exact ih _ _ _ hg hk

/-- Engelking 7.1.D.Ind-normal-U. For a normal space `X` and `n ≥ 0`, `Ind X ≤ n` holds exactly when every closed
set `A` inside an open set `V` has an open neighbourhood `U` whose closure lies in `V` and whose frontier has
`Ind ≤ n - 1`. The book notes that the closure condition can be assumed in (BČ2). -/
theorem Ind_le_iff_exists_closure_subset_frontier {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X)
    (n : ℕ) :
    Ind X ≤ ((n : ℤ) : WithTop ℤ) ↔
      ∀ A V : Set X, IsClosed A → IsOpen V → A ⊆ V →
        ∃ U : Set X, IsOpen U ∧ A ⊆ U ∧ closure U ⊆ V ∧
          Ind ↥(frontier U) ≤ ((((n : ℤ) - 1 : ℤ)) : WithTop ℤ) := by
  rw [Ind_le_iff]
  constructor
  · intro h A V hA hV hAV
    obtain ⟨U1, V1, hU1, hV1, hAU1, hVcV1, hUV1⟩ :=
      hX.2 A Vᶜ hA hV.isClosed_compl (Set.eq_empty_iff_forall_notMem.2 fun x hx => hx.2 (hAV hx.1))
    have hU1V1 : U1 ⊆ V1ᶜ := fun x hx hv => Set.eq_empty_iff_forall_notMem.1 hUV1 x ⟨hx, hv⟩
    have hcl : closure U1 ⊆ V1ᶜ := closure_minimal hU1V1 hV1.isClosed_compl
    have hV1V : V1ᶜ ⊆ V := fun x hx => by
      by_contra hxV
      exact hx (hVcV1 hxV)
    obtain ⟨U, hU, hAU, hUU1, hk⟩ := h A U1 hA hU1 hAU1
    exact ⟨U, hU, hAU, ((closure_mono hUU1).trans hcl).trans hV1V, (ind_normal_U_le_sub_one_iff n _).2 hk⟩
  · intro h A V hA hV hAV
    obtain ⟨U, hU, hAU, hcl, hk⟩ := h A V hA hV hAV
    exact ⟨U, hU, hAU, (subset_closure : U ⊆ closure U).trans hcl, (ind_normal_U_le_sub_one_iff n _).1 hk⟩

/-- Engelking 7.1.D.Ind-normal-U. For a normal space `X` and `n ≥ 0`, `Ind X ≤ n` holds exactly when every pair of
disjoint closed sets `A`, `B` is separated by a partition `L` with `Ind L ≤ n - 1`. -/
theorem Ind_le_iff_forall_disjoint_closed_exists_partition {X : Type u} [TopologicalSpace X]
    (hX : IsNormalSpace X) (n : ℕ) :
    Ind X ≤ ((n : ℤ) : WithTop ℤ) ↔
      ∀ A B : Set X, IsClosed A → IsClosed B → A ∩ B = ∅ →
        ∃ L : Set X, IsPartition L A B ∧ Ind ↥L ≤ ((((n : ℤ) - 1 : ℤ)) : WithTop ℤ) := by
  rw [Ind_le_iff]
  constructor
  · intro h A B hA hB hAB
    have hAV : A ⊆ Bᶜ := fun a ha hb => Set.eq_empty_iff_forall_notMem.1 hAB a ⟨ha, hb⟩
    obtain ⟨U, hU, hAU, hcl, hk⟩ :=
      (Ind_le_iff_exists_closure_subset_frontier hX n).1 (by rw [Ind_le_iff]; exact h) A Bᶜ hA hB.isOpen_compl hAV
    refine ⟨frontier U, ⟨isClosed_frontier, U, (closure U)ᶜ, hU, isClosed_closure.isOpen_compl, hAU, ?_, ?_, ?_⟩, hk⟩
    · exact fun b hb hcb => hcl hcb hb
    · exact Set.eq_empty_iff_forall_notMem.2 fun x hx => hx.2 (subset_closure hx.1)
    · rw [hU.frontier_eq]
      ext x
      simp only [mem_compl_iff, mem_union, mem_sdiff]
      tauto
  · intro H A V hA hV hAV
    have hd : A ∩ Vᶜ = ∅ := Set.eq_empty_iff_forall_notMem.2 fun x hx => hx.2 (hAV hx.1)
    obtain ⟨L, ⟨_, U0, V0, hU0, hV0, hAU0, hBV0, hUV0, hLcomp⟩, hLn⟩ :=
      H A Vᶜ hA hV.isClosed_compl hd
    have hUV : U0 ⊆ V := fun x hx => by
      by_contra hxV
      have hxV0 : x ∈ V0 := hBV0 hxV
      exact Set.eq_empty_iff_forall_notMem.1 hUV0 x ⟨hx, hxV0⟩
    have hFL : frontier U0 ⊆ L := by
      intro x hx
      rw [hU0.frontier_eq] at hx
      by_contra hxL
      have hxc : x ∈ Lᶜ := hxL
      rw [hLcomp] at hxc
      rcases hxc with hxU | hxV0
      · exact hx.2 hxU
      · obtain ⟨y, hyV0, hyU0⟩ := mem_closure_iff.1 hx.1 V0 hV0 hxV0
        exact Set.eq_empty_iff_forall_notMem.1 hUV0 y ⟨hyU0, hyV0⟩
    have hLn' : IndLargeLEShift n ↥L := (ind_normal_U_le_sub_one_iff n L).1 hLn
    have hemb : IsClosedEmbedding
        (Set.codRestrict (Subtype.val : frontier U0 → X) L (fun y => hFL y.2)) :=
      ind_normal_U_isClosedEmbedding_codRestrict
        (IsClosed.isClosedEmbedding_subtypeVal (isClosed_frontier : IsClosed (frontier U0))) L
        (fun y => hFL y.2)
    exact ⟨U0, hU0, hAU0, hUV, ind_normal_U_closedEmb n ↥L ↥(frontier U0) _ hemb hLn'⟩

end Engelking
