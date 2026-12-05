import Engelking.Glossary.Ch5
import Engelking.Ch1.S1_5.I1_5_18
import Engelking.Ch5.S5_1.I5_1_12
import Engelking.Ch5.S5_1.I5_1_13
import Engelking.Ch5.S5_1.I5_1_14
import Engelking.Ch5.S5_1.I5_1_15
open Set Topology
namespace Engelking

universe u

/-- Auxiliary: a set-family cover `𝒱` gives an indexed cover by its members. -/
private theorem isCover_subtype_of_isCoverSet {X : Type u} [TopologicalSpace X] {𝒱 : Set (Set X)}
    (h : IsCoverSet 𝒱) : IsCover (fun V : 𝒱 => (V : Set X)) := by
  show ⋃ V : 𝒱, (V : Set X) = univ
  rw [← sUnion_eq_iUnion]
  exact h

/-- Auxiliary: an open unindexed cover gives an open indexed cover by its members. -/
private theorem isOpenCover_subtype_of_isOpenCoverSet {X : Type u} [TopologicalSpace X]
    {𝒱 : Set (Set X)} (h : IsOpenCoverSet 𝒱) : IsOpenCover (fun V : 𝒱 => (V : Set X)) :=
  ⟨isCover_subtype_of_isCoverSet h.1, fun V => h.2 V.1 V.2⟩

/-- Auxiliary: unindexed barycentric refinement `𝒲 ≺ 𝒱`: the star of each point in `𝒲` lies in a
member of `𝒱`. -/
private def IsBarySet {X : Type u} [TopologicalSpace X] (𝒲 𝒱 : Set (Set X)) : Prop :=
  ∀ x : X, ∃ V ∈ 𝒱, starOfPoint (fun W : 𝒲 => (W : Set X)) x ⊆ V

/-- Auxiliary: two barycentric refinements compose to a star refinement (Lemma 5.1.15, unindexed). -/
private theorem isStarRefinementSet_of_isBarySet {X : Type u} [TopologicalSpace X] [Nonempty X]
    {𝒜 ℬ 𝒞 : Set (Set X)} (hA : IsCoverSet 𝒜) (hB : IsCoverSet ℬ) (hC : IsCoverSet 𝒞)
    (hAB : IsBarySet 𝒜 ℬ) (hBC : IsBarySet ℬ 𝒞) : IsStarRefinementSet 𝒜 𝒞 := by
  unfold IsBarySet at hAB hBC
  have hAB' : IsBarycentricRefinement (fun W : 𝒜 => (W : Set X)) (fun V : ℬ => (V : Set X)) := by
    unfold IsBarycentricRefinement
    intro x
    obtain ⟨V, hV, h⟩ := hAB x
    exact ⟨⟨V, hV⟩, h⟩
  have hBC' : IsBarycentricRefinement (fun V : ℬ => (V : Set X)) (fun W : 𝒞 => (W : Set X)) := by
    unfold IsBarycentricRefinement
    intro x
    obtain ⟨V, hV, h⟩ := hBC x
    exact ⟨⟨V, hV⟩, h⟩
  exact isStarRefinement_of_barycentric_barycentric (isCover_subtype_of_isCoverSet hA)
    (isCover_subtype_of_isCoverSet hB) (isCover_subtype_of_isCoverSet hC) hAB' hBC'

/-- Auxiliary: if every open cover (satisfying `Q`) has an open barycentric refinement (satisfying `Q`),
then every open cover satisfying `Q` is a normal cover. The sequence is built by applying the
refinement twice at each step; Lemma 5.1.15 makes consecutive terms star refinements. -/
private theorem isNormalCover_of_isBarySet {X : Type u} [TopologicalSpace X] (Q : Set (Set X) → Prop)
    (hQ : ∀ 𝒱 : Set (Set X), Q 𝒱 → IsOpenCoverSet 𝒱 →
      ∃ 𝒲 : Set (Set X), Q 𝒲 ∧ IsOpenCoverSet 𝒲 ∧ IsBarySet 𝒲 𝒱)
    (𝒰 : Set (Set X)) (hQ𝒰 : Q 𝒰) (hU : IsOpenCoverSet 𝒰) : IsNormalCover 𝒰 := by
  rcases isEmpty_or_nonempty X with hE | hN
  · refine ⟨fun _ => 𝒰, rfl, fun _ => ⟨hU, ?_⟩⟩
    unfold IsStarRefinementSet IsStarRefinement
    intro t
    exact ⟨t, fun y _ => isEmptyElim y⟩
  · have key : ∀ 𝒱 : Set (Set X), ∃ 𝒲 : Set (Set X),
        Q 𝒱 → IsOpenCoverSet 𝒱 → Q 𝒲 ∧ IsOpenCoverSet 𝒲 ∧ IsBarySet 𝒲 𝒱 := by
      intro 𝒱
      by_cases h : Q 𝒱 ∧ IsOpenCoverSet 𝒱
      · obtain ⟨𝒲, h1, h2, h3⟩ := hQ 𝒱 h.1 h.2
        exact ⟨𝒲, fun _ _ => ⟨h1, h2, h3⟩⟩
      · exact ⟨∅, fun h1 h2 => absurd ⟨h1, h2⟩ h⟩
    choose f hf using key
    let W : ℕ → Set (Set X) := fun n => Nat.rec (motive := fun _ => Set (Set X)) 𝒰
      (fun _ V => f (f V)) n
    have inv : ∀ i : ℕ, Q (W i) ∧ IsOpenCoverSet (W i) := by
      intro i
      induction i with
      | zero => exact ⟨hQ𝒰, hU⟩
      | succ n ih =>
        obtain ⟨h1, h2, -⟩ := hf (W n) ih.1 ih.2
        obtain ⟨h3, h4, -⟩ := hf (f (W n)) h1 h2
        exact ⟨h3, h4⟩
    refine ⟨W, rfl, fun i => ⟨(inv i).2, ?_⟩⟩
    obtain ⟨hQi, hUi⟩ := inv i
    obtain ⟨h1, h2, h3⟩ := hf (W i) hQi hUi
    obtain ⟨-, h5, h6⟩ := hf (f (W i)) h1 h2
    exact isStarRefinementSet_of_isBarySet h5.1 h2.1 hUi.1 h6 h3

/-- Auxiliary: in a paracompact space every open cover has an open barycentric refinement
(Theorem 5.1.12, the barycentric clause, transferred to unindexed covers). -/
private theorem isBarySet_of_isParacompact {X : Type u} [TopologicalSpace X] [T1Space X]
    (h : IsParacompact X) (𝒱 : Set (Set X)) (hV : IsOpenCoverSet 𝒱) :
    ∃ 𝒲 : Set (Set X), IsOpenCoverSet 𝒲 ∧ IsBarySet 𝒲 𝒱 := by
  have hbar : IsParacompact X → ∀ (S : Type u) (A : S → Set X), IsOpenCover A →
      ∃ (T : Type u) (B : T → Set X), IsOpenCover B ∧ IsBarycentricRefinement B A :=
    (tfae_isParacompact_barycentric_starRefinement_regular_sigmaDiscrete X).out 1 2 |>.1
  obtain ⟨T, B, hB, hBar⟩ := hbar h (↥𝒱) (fun V : 𝒱 => (V : Set X))
    (isOpenCover_subtype_of_isOpenCoverSet hV)
  unfold IsBarycentricRefinement at hBar
  refine ⟨Set.range B, ⟨?_, ?_⟩, ?_⟩
  · show ⋃₀ Set.range B = univ
    rw [sUnion_range]
    exact hB.1
  · rintro _ ⟨t, rfl⟩
    exact hB.2 t
  · intro x
    obtain ⟨s, hs⟩ := hBar x
    refine ⟨s.1, s.2, fun y hy => ?_⟩
    obtain ⟨⟨W, hW⟩, hxW, hyW⟩ := mem_starOfPoint_iff.1 hy
    obtain ⟨t, rfl⟩ := hW
    exact hs (mem_starOfPoint_iff.2 ⟨t, hxW, hyW⟩)

/-- Auxiliary: if every open cover is normal, then every open cover has an open star refinement
(take the second term of the normal sequence), so `X` is paracompact by Theorem 5.1.12. -/
private theorem isParacompact_of_forall_isNormalCover {X : Type u} [TopologicalSpace X] [T1Space X]
    (h : ∀ 𝒰 : Set (Set X), IsOpenCoverSet 𝒰 → IsNormalCover 𝒰) : IsParacompact X := by
  have hstar : ∀ (S : Type u) (A : S → Set X), IsOpenCover A →
      ∃ (T : Type u) (B : T → Set X), IsOpenCover B ∧ IsStarRefinement B A := by
    intro S A hA
    have hcov : IsCoverSet (Set.range A) := by
      show ⋃₀ Set.range A = univ
      rw [sUnion_range]
      exact hA.1
    have hopen : IsOpenCoverSet (Set.range A) :=
      ⟨hcov, by rintro _ ⟨s, rfl⟩; exact hA.2 s⟩
    obtain ⟨W, hW0, hW⟩ := h (Set.range A) hopen
    have h1 : IsStarRefinementSet (W 1) (W 0) := (hW 0).2
    have hW1 : IsOpenCoverSet (W 1) := (hW 1).1
    refine ⟨↥(W 1), fun V : W 1 => (V : Set X), isOpenCover_subtype_of_isOpenCoverSet hW1, ?_⟩
    unfold IsStarRefinementSet IsStarRefinement at h1
    unfold IsStarRefinement
    intro t
    obtain ⟨⟨U, hUW⟩, hsub⟩ := h1 t
    have hUr : U ∈ Set.range A := by
      rw [← hW0]
      exact hUW
    obtain ⟨s, hs⟩ := hUr
    exact ⟨s, fun y hy => by rw [hs]; exact hsub hy⟩
  have hstarIff : IsParacompact X ↔ ∀ (S : Type u) (A : S → Set X), IsOpenCover A →
      ∃ (T : Type u) (B : T → Set X), IsOpenCover B ∧ IsStarRefinement B A :=
    (tfae_isParacompact_barycentric_starRefinement_regular_sigmaDiscrete X).out 1 3
  exact hstarIff.2 hstar

/-- Engelking 5.1.D.normal-cover-characterizations. In the class of `T₁`-spaces, a space is paracompact
exactly when every open cover of it is a normal cover. -/
theorem isParacompact_iff_forall_isOpenCoverSet_isNormalCover {X : Type u} [TopologicalSpace X]
    [T1Space X] :
    IsParacompact X ↔ ∀ 𝒰 : Set (Set X), IsOpenCoverSet 𝒰 → IsNormalCover 𝒰 := by
  constructor
  · intro h 𝒰 hU
    exact isNormalCover_of_isBarySet (fun _ => True)
      (fun 𝒱 _ hV => by
        obtain ⟨𝒲, h1, h2⟩ := isBarySet_of_isParacompact h 𝒱 hV
        exact ⟨𝒲, trivial, h1, h2⟩) 𝒰 trivial hU
  · exact isParacompact_of_forall_isNormalCover

/-- Auxiliary: the index set of the members of a family containing a point. -/
private abbrev idxOf {X : Type u} {S : Type u} (F : S → Set X) (x : X) : Set S := {s | x ∈ F s}

/-- Auxiliary: for a set `A` of indices, the points of `⋂_{s∈A} U_s` lying in no `F_s` with `s ∉ A`. -/
private abbrev pieceOf {X : Type u} [TopologicalSpace X] {S : Type u} (U F : S → Set X)
    (A : Set S) : Set X :=
  (⋂ s ∈ A, U s) ∩ (⋃ s : (Aᶜ : Set S), F s.1)ᶜ

private theorem mem_pieceOf_idxOf {X : Type u} [TopologicalSpace X] {S : Type u} {U F : S → Set X}
    (hFU : ∀ s, F s ⊆ U s) (x : X) : x ∈ pieceOf U F (idxOf F x) := by
  refine ⟨mem_iInter₂.2 fun s hs => hFU s hs, ?_⟩
  intro hx
  obtain ⟨⟨s, hs⟩, hxs⟩ := mem_iUnion.1 hx
  exact hs hxs

private theorem pieceOf_subset {X : Type u} [TopologicalSpace X] {S : Type u} {U F : S → Set X}
    {A : Set S} {s : S} (hs : s ∈ A) : pieceOf U F A ⊆ U s :=
  fun _ hx => mem_iInter₂.1 hx.1 s hs

private theorem isOpen_pieceOf {X : Type u} [TopologicalSpace X] {S : Type u} {U F : S → Set X}
    (hUo : ∀ s, IsOpen (U s)) (hFc : ∀ s, IsClosed (F s)) (hFlf : LocallyFinite F)
    {A : Set S} (hA : A.Finite) : IsOpen (pieceOf U F A) := by
  refine IsOpen.inter (hA.isOpen_biInter fun s _ => hUo s) ?_
  refine isOpen_compl_iff.2 ?_
  exact (hFlf.comp_injective Subtype.val_injective).isClosed_iUnion fun i => hFc i.1

private theorem finite_idxOf {X : Type u} [TopologicalSpace X] {S : Type u} {F : S → Set X}
    (hFlf : LocallyFinite F) (x : X) : (idxOf F x).Finite := by
  obtain ⟨M, hM, hfin⟩ := hFlf x
  exact hfin.subset fun s hs => ⟨x, hs, mem_of_mem_nhds hM⟩

/-- Auxiliary: from a locally finite open family `U` and a locally finite closed refinement `F` covering
`X`, the sets `pieceOf U F (idxOf F x)` (indexed by points `x`) form a locally finite open
barycentric refinement of `U`. This is the book's construction (2), with the locally finite family
of sets taken as an unindexed family. -/
private theorem exists_indexed_locallyFinite_bary {X : Type u} [TopologicalSpace X] {S : Type u}
    (U F : S → Set X) (hUo : ∀ s, IsOpen (U s)) (hUlf : LocallyFinite U)
    (hFcov : ⋃ s, F s = univ) (hFc : ∀ s, IsClosed (F s)) (hFlf : LocallyFinite F)
    (hFU : ∀ s, F s ⊆ U s) :
    ∃ 𝒲 : Set (Set X), LocallyFiniteSet 𝒲 ∧ IsOpenCoverSet 𝒲 ∧
      ∀ x : X, ∃ s : S, starOfPoint (fun W : 𝒲 => (W : Set X)) x ⊆ U s := by
  refine ⟨Set.range (fun x : X => pieceOf U F (idxOf F x)), ?_, ?_, ?_⟩
  · unfold LocallyFiniteSet
    refine locallyFiniteFamily_iff.2 ?_
    intro p
    obtain ⟨N, hN, hfinU⟩ := hUlf p
    refine ⟨N, hN, ?_⟩
    have hM : ((fun A : Set S => pieceOf U F A) '' (𝒫 {s | (U s ∩ N).Nonempty})).Finite :=
      hfinU.powerset.image _
    refine (hM.preimage Subtype.val_injective.injOn).subset ?_
    rintro ⟨W, hW⟩ ⟨y, hyW, hyN⟩
    obtain ⟨x, rfl⟩ := hW
    refine ⟨idxOf F x, (mem_powerset_iff _ _).2 ?_, rfl⟩
    intro s hs
    exact ⟨y, pieceOf_subset hs hyW, hyN⟩
  · refine ⟨?_, ?_⟩
    · show ⋃₀ Set.range (fun x : X => pieceOf U F (idxOf F x)) = univ
      refine eq_univ_of_forall fun x => mem_sUnion.2 ⟨_, ⟨x, rfl⟩, mem_pieceOf_idxOf hFU x⟩
    · rintro _ ⟨x, rfl⟩
      exact isOpen_pieceOf hUo hFc hFlf (finite_idxOf hFlf x)
  · intro x0
    have hx0 : x0 ∈ ⋃ s, F s := by
      rw [hFcov]
      exact mem_univ x0
    obtain ⟨s0, hs0⟩ := mem_iUnion.1 hx0
    refine ⟨s0, fun y hy => ?_⟩
    obtain ⟨⟨W, hW⟩, hx0W, hyW⟩ := mem_starOfPoint_iff.1 hy
    obtain ⟨x, rfl⟩ := hW
    have hA : s0 ∈ idxOf F x := by
      by_contra hn
      exact hx0W.2 (mem_iUnion.2 ⟨⟨s0, hn⟩, hs0⟩)
    exact pieceOf_subset hA hyW

/-- Auxiliary: for a normal space and a locally finite open cover `𝒰`, there is a locally finite open
barycentric refinement of `𝒰` (Lemma 5.1.13 with a closed locally finite refinement obtained by
shrinking, and the construction of Remark 5.1.14 done with set-indexed pieces). -/
private theorem exists_isBarySet_locallyFinite_of_isNormalSpace {X : Type u} [TopologicalSpace X]
    (hX : IsNormalSpace X) (𝒰 : Set (Set X)) (hU : IsOpenCoverSet 𝒰)
    (hlf : LocallyFiniteSet 𝒰) :
    ∃ 𝒲 : Set (Set X), LocallyFiniteSet 𝒲 ∧ IsOpenCoverSet 𝒲 ∧ IsBarySet 𝒲 𝒰 := by
  have hUlf : LocallyFinite (fun V : 𝒰 => (V : Set X)) := locallyFiniteFamily_iff.1 hlf
  have hUo : ∀ V : 𝒰, IsOpen (V : Set X) := fun V => hU.2 V.1 V.2
  obtain ⟨Vs, hVcov, hVcl⟩ := exists_isOpenCover_closure_subset_of_pointFinite hX
    (fun V : 𝒰 => (V : Set X)) (isOpenCover_subtype_of_isOpenCoverSet hU)
    (fun x => hUlf.point_finite x)
  have hVlf : LocallyFinite Vs := hUlf.subset fun s => subset_closure.trans (hVcl s)
  have hcov : ⋃ s, closure (Vs s) = univ := by
    apply eq_univ_of_univ_subset
    rw [← hVcov.1]
    exact iUnion_mono fun s => subset_closure
  obtain ⟨𝒲, h1, h2, h3⟩ := exists_indexed_locallyFinite_bary (fun V : 𝒰 => (V : Set X))
    (fun s => closure (Vs s)) hUo hUlf hcov (fun s => isClosed_closure) hVlf.closure hVcl
  refine ⟨𝒲, h1, h2, fun x => ?_⟩
  obtain ⟨s, hs⟩ := h3 x
  exact ⟨s.1, s.2, hs⟩

/-- Engelking 5.1.D.normal-cover-characterizations. Every locally finite open cover of a normal space
is a normal cover. -/
theorem isNormalCover_of_isNormalSpace_of_isOpenCoverSet_of_locallyFiniteSet
    {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X) (𝒰 : Set (Set X))
    (hU : IsOpenCoverSet 𝒰) (hlf : LocallyFiniteSet 𝒰) :
    IsNormalCover 𝒰 :=
  isNormalCover_of_isBarySet (fun 𝒱 => LocallyFiniteSet 𝒱)
    (fun 𝒱 hl hV => by
      obtain ⟨𝒲, h1, h2, h3⟩ := exists_isBarySet_locallyFinite_of_isNormalSpace hX 𝒱 hV hl
      exact ⟨𝒲, h1, h2, h3⟩)
    𝒰 hlf hU

/-- Engelking 5.1.D.normal-cover-characterizations (cited: Exercise 5.1.A(a)). In the class of
`T₁`-spaces, a space is normal exactly when every locally finite open cover of it is a normal cover. -/
def Cited.isNormalSpace_iff_forall_locallyFiniteSet_isNormalCover : Prop :=
  ∀ (X : Type u) [TopologicalSpace X], T1Space X →
    (IsNormalSpace X ↔
      ∀ 𝒰 : Set (Set X), IsOpenCoverSet 𝒰 → LocallyFiniteSet 𝒰 → IsNormalCover 𝒰)

end Engelking
