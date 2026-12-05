import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_7.I3_7_22
open Set Topology
namespace Engelking

universe u

/-- If a realcompact piece `A` sits in `Z` through an embedding `i` that admits continuous extensions of
real functions, and `r : Z → Y` is an RC-extension of `Z`, then the image of `A` under `r ∘ i` is closed.
Otherwise the closure of `r(i(A))` would be an RC-extension of `A`. -/
private theorem isClosed_range_comp_of_realcompact_piece {Z A : Type u} [TopologicalSpace Z]
    [TopologicalSpace A] (i : A → Z) (hi : IsEmbedding i) (hA : IsRealcompactSpace A)
    (hext : ∀ f : A → ℝ, Continuous f → ∃ F : Z → ℝ, Continuous F ∧ ∀ a, F (i a) = f a)
    {Y : Type u} [TopologicalSpace Y] (r : Z → Y) (hY : IsTychonoff Y)
    (hr1 : IsRC1 r) (hr2 : IsRC2 r) : IsClosed (range (r ∘ i)) := by
  obtain ⟨hT1, hCR⟩ := isTychonoff_iff.1 hY
  obtain ⟨hemb, hne, _⟩ := hr1
  obtain ⟨_, hnot⟩ := hA
  by_contra hnc
  apply hnot
  refine ⟨↥(closure (range (r ∘ i))), inferInstance,
    (fun a => ⟨r (i a), subset_closure ⟨a, rfl⟩⟩), ?_, ?_, ?_⟩
  · exact isTychonoff_iff.2 ⟨inferInstance, inferInstance⟩
  · have hsub : range (r ∘ i) ⊆ Subtype.val '' range (fun a => (⟨r (i a), subset_closure ⟨a, rfl⟩⟩ :
        ↥(closure (range (r ∘ i))))) := by
      rintro _ ⟨a, rfl⟩
      exact ⟨⟨r (i a), subset_closure ⟨a, rfl⟩⟩, ⟨a, rfl⟩, rfl⟩
    have hdense : Dense (range (fun a => (⟨r (i a), subset_closure ⟨a, rfl⟩⟩ :
        ↥(closure (range (r ∘ i)))))) :=
      Subtype.dense_iff.2 (closure_mono hsub)
    refine ⟨(hemb.comp hi).codRestrict _ _, ?_, hdense.closure_eq⟩
    intro heq
    rw [hdense.closure_eq] at heq
    apply hnc
    have hsub2 : closure (range (r ∘ i)) ⊆ range (r ∘ i) := by
      intro c hc
      have hmem : (⟨c, hc⟩ : ↥(closure (range (r ∘ i)))) ∈
          range (fun a => (⟨r (i a), subset_closure ⟨a, rfl⟩⟩ :
            ↥(closure (range (r ∘ i))))) := by
        rw [heq]
        exact mem_univ _
      obtain ⟨a, ha⟩ := hmem
      exact ⟨a, congrArg Subtype.val ha⟩
    exact closure_subset_iff_isClosed.1 hsub2
  · intro f hf
    obtain ⟨F, hF, hFf⟩ := hext f hf
    obtain ⟨g, hg, hgr⟩ := hr2 F hF
    refine ⟨fun c => g c.val, hg.comp continuous_subtype_val, ?_⟩
    funext a
    exact (congrFun hgr (i a)).trans (hFf a)

/-- A disjoint sum of two realcompact spaces is realcompact. -/
private theorem isRealcompactSpace_sum {A B : Type u} [TopologicalSpace A] [TopologicalSpace B]
    (hA : IsRealcompactSpace A) (hB : IsRealcompactSpace B) : IsRealcompactSpace (A ⊕ B) := by
  have hA2 : T2Space A := by
    have h35 := (isTychonoff_iff_t35Space).mp (IsRealcompactSpace.isTychonoff hA)
    infer_instance
  have hB2 : T2Space B := by
    have h35 := (isTychonoff_iff_t35Space).mp (IsRealcompactSpace.isTychonoff hB)
    infer_instance
  refine ⟨⟨inferInstance, ?_⟩, ?_⟩
  · intro x F hF hx
    rcases x with a | b
    · obtain ⟨f, hf, hf0, hf1⟩ :=
        (IsRealcompactSpace.isTychonoff hA).2 a (Sum.inl ⁻¹' F) (hF.preimage continuous_inl) hx
      refine ⟨Sum.elim f (fun _ => 1), hf.sumElim continuous_const, hf0, ?_⟩
      intro p hp
      rcases p with y | y
      · exact hf1 y hp
      · rfl
    · obtain ⟨f, hf, hf0, hf1⟩ :=
        (IsRealcompactSpace.isTychonoff hB).2 b (Sum.inr ⁻¹' F) (hF.preimage continuous_inr) hx
      refine ⟨Sum.elim (fun _ => 1) f, continuous_const.sumElim hf, hf0, ?_⟩
      intro p hp
      rcases p with y | y
      · rfl
      · exact hf1 y hp
  · rintro ⟨Y, τ, r, hY, hr1, hr2⟩
    let _ : TopologicalSpace Y := τ
    have hextA : ∀ f : A → ℝ, Continuous f → ∃ F : A ⊕ B → ℝ, Continuous F ∧ ∀ a, F (Sum.inl a) = f a :=
      fun f hf => ⟨Sum.elim f (fun _ => 0), hf.sumElim continuous_const, fun a => rfl⟩
    have hextB : ∀ f : B → ℝ, Continuous f → ∃ F : A ⊕ B → ℝ, Continuous F ∧ ∀ b, F (Sum.inr b) = f b :=
      fun f hf => ⟨Sum.elim (fun _ => 0) f, continuous_const.sumElim hf, fun b => rfl⟩
    have hL := isClosed_range_comp_of_realcompact_piece Sum.inl Topology.IsEmbedding.inl hA hextA
      r hY hr1 hr2
    have hR := isClosed_range_comp_of_realcompact_piece Sum.inr Topology.IsEmbedding.inr hB hextB
      r hY hr1 hr2
    have hU : range r = range (r ∘ Sum.inl) ∪ range (r ∘ Sum.inr) := by
      ext y
      constructor
      · rintro ⟨p, rfl⟩
        rcases p with a | b
        · exact Or.inl ⟨a, rfl⟩
        · exact Or.inr ⟨b, rfl⟩
      · rintro (⟨a, rfl⟩ | ⟨b, rfl⟩)
        · exact ⟨Sum.inl a, rfl⟩
        · exact ⟨Sum.inr b, rfl⟩
    have hcl : IsClosed (range r) := by
      rw [hU]
      exact hL.union hR
    obtain ⟨_, hne, _⟩ := hr1
    exact hne hcl.closure_eq.symm

/-- The fold map from the disjoint sum of two closed Hausdorff subspaces covering `X` is perfect. -/
private theorem isPerfectMapping_fold {X : Type u} [TopologicalSpace X] (A B : Set X)
    (hAc : IsClosed A) (hBc : IsClosed B) [T2Space ↥A] [T2Space ↥B] :
    IsPerfectMapping (Sum.elim (fun a : ↥A => (a : X)) (fun b : ↥B => (b : X))) := by
  unfold IsPerfectMapping
  refine ⟨inferInstance, ?_, ?_⟩
  · unfold IsClosedMapping
    refine ⟨Continuous.sumElim continuous_subtype_val continuous_subtype_val, ?_⟩
    intro S hS
    have hEq : Sum.elim (fun a : ↥A => (a : X)) (fun b : ↥B => (b : X)) '' S
        = Subtype.val '' (Sum.inl ⁻¹' S) ∪ Subtype.val '' (Sum.inr ⁻¹' S) := by
      ext x
      constructor
      · rintro ⟨p, hp, rfl⟩
        rcases p with a | b
        · exact Or.inl ⟨a, hp, rfl⟩
        · exact Or.inr ⟨b, hp, rfl⟩
      · rintro (⟨a, ha, rfl⟩ | ⟨b, hb, rfl⟩)
        · exact ⟨Sum.inl a, ha, rfl⟩
        · exact ⟨Sum.inr b, hb, rfl⟩
    rw [hEq]
    exact (hAc.isClosedEmbedding_subtypeVal.isClosedMap _ (hS.preimage continuous_inl)).union
      (hBc.isClosedEmbedding_subtypeVal.isClosedMap _ (hS.preimage continuous_inr))
  · intro x
    have he : (Sum.elim (fun a : ↥A => (a : X)) (fun b : ↥B => (b : X))) ⁻¹' {x}
        = Sum.inl '' (Subtype.val ⁻¹' {x} : Set ↥A) ∪ Sum.inr '' (Subtype.val ⁻¹' {x} : Set ↥B) := by
      ext p
      rcases p with a | b <;> simp
    have hs1 : (Subtype.val ⁻¹' {x} : Set ↥A).Subsingleton := by
      intro a ha b hb
      have ha' : (a : X) = x := ha
      have hb' : (b : X) = x := hb
      exact Subtype.ext (ha'.trans hb'.symm)
    have hs2 : (Subtype.val ⁻¹' {x} : Set ↥B).Subsingleton := by
      intro a ha b hb
      have ha' : (a : X) = x := ha
      have hb' : (b : X) = x := hb
      exact Subtype.ext (ha'.trans hb'.symm)
    rw [he]
    exact (hs1.isCompact.image continuous_inl).union (hs2.isCompact.image continuous_inr)

/-- Engelking 3.11.D.union-of-two-closed (the last result of 3.11.D, on perfect mappings). The book says
that the existence fact above yields the non-invariance of realcompactness under perfect mappings. This
states that implication in full: from the existence fact, some realcompact space is mapped by a perfect
mapping onto a Tychonoff space that is not realcompact. The intended witness is the disjoint sum of the two
closed realcompact pieces with the fold map onto the whole space. -/
theorem perfect_non_invariance_of_union_two_closed
    (hex : ∃ (X : Type u) (_ : TopologicalSpace X) (A B : Set X),
      IsTychonoff X ∧ ¬ IsRealcompactSpace X ∧
        IsClosed A ∧ IsClosed B ∧ A ∪ B = univ ∧
        IsRealcompactSpace ↥A ∧ IsRealcompactSpace ↥B) :
    ∃ (X : Type u) (_ : TopologicalSpace X) (Y : Type u) (_ : TopologicalSpace Y)
      (f : X → Y),
      IsRealcompactSpace X ∧ IsTychonoff Y ∧ ¬ IsRealcompactSpace Y ∧
        Function.Surjective f ∧ IsPerfectMapping f := by
  obtain ⟨X, hT, A, B, hX, hnrc, hAc, hBc, hcov, hA, hB⟩ := hex
  have hA2 : T2Space ↥A := by
    have h35 := (isTychonoff_iff_t35Space).mp (IsRealcompactSpace.isTychonoff hA)
    infer_instance
  have hB2 : T2Space ↥B := by
    have h35 := (isTychonoff_iff_t35Space).mp (IsRealcompactSpace.isTychonoff hB)
    infer_instance
  refine ⟨↥A ⊕ ↥B, inferInstance, X, hT,
    Sum.elim (fun a : ↥A => (a : X)) (fun b : ↥B => (b : X)),
    isRealcompactSpace_sum hA hB, hX, hnrc, ?_, isPerfectMapping_fold A B hAc hBc⟩
  intro x
  have hx : x ∈ A ∪ B := by
    rw [hcov]
    exact mem_univ x
  rcases hx with h | h
  · exact ⟨Sum.inl ⟨x, h⟩, rfl⟩
  · exact ⟨Sum.inr ⟨x, h⟩, rfl⟩

/-- Engelking 3.11.D.union-of-two-closed (cited, not proved here; the book refers to Theorem 3.7.22 for its use).
There is a Tychonoff space which is not realcompact but is the union of two closed realcompact subspaces.
(Corrected, D4: the item is cited without proof, so it is a `Cited` proposition, the hypothesis of
`perfect_non_invariance_of_union_two_closed`.) -/
def Cited.exists_tychonoff_not_realcompact_union_two_closed_realcompact : Prop :=
  ∃ (X : Type u) (_ : TopologicalSpace X) (A B : Set X),
    IsTychonoff X ∧ ¬ IsRealcompactSpace X ∧
      IsClosed A ∧ IsClosed B ∧ A ∪ B = univ ∧
      IsRealcompactSpace ↥A ∧ IsRealcompactSpace ↥B

end Engelking

