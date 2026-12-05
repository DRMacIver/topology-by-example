import Engelking.Glossary.Ch5
import Engelking.Ch5.S5_4.I5_4_3
import Engelking.Ch5.S5_4.I5_4_5
open Set Topology
namespace Engelking

universe u

/-! The proof runs the cycle (i) ⇒ (ii) ⇒ (iii) ⇒ (i) of the book, with the three conditions abbreviated
as `P`, `Q`, `R` in the comments below. -/

/-- Helper: the members of `𝓑` that are contained in some member of the indexed family `A`. -/
private def coarsen547 {X : Type u} [TopologicalSpace X] (𝓑 : Set (Set X)) {S : Type u} (A : S → Set X) :
    Set (Set X) :=
  {M | M ∈ 𝓑 ∧ ∃ s, M ⊆ A s}

private theorem mem_coarsen547 {X : Type u} [TopologicalSpace X] {𝓑 : Set (Set X)} {S : Type u}
    {A : S → Set X} {M : Set X} : M ∈ coarsen547 𝓑 A ↔ M ∈ 𝓑 ∧ ∃ s, M ⊆ A s :=
  Iff.rfl

/-- Helper: a point-finite indexed family has a point-finite range. -/
private theorem pointFiniteSet_range547 {X : Type u} {S : Type u} {B : S → Set X} (h : PointFinite B) :
    PointFiniteSet (Set.range B) := by
  intro x
  refine ((h x).image B).subset ?_
  rintro A ⟨⟨t, rfl⟩, hxA⟩
  exact ⟨t, hxA, rfl⟩

/-- Helper: an open cover in the unindexed sense gives an open cover of the indexed family of its members. -/
private theorem isOpenCover_coe547 {X : Type u} [TopologicalSpace X] {𝓐 : Set (Set X)}
    (h : IsOpenCoverSet 𝓐) : IsOpenCover (fun s : 𝓐 => (s : Set X)) := by
  refine ⟨?_, fun s => h.2 s.1 s.2⟩
  show (⋃ s : 𝓐, (s : Set X)) = univ
  apply eq_univ_of_forall
  intro x
  have hx : x ∈ ⋃₀ 𝓐 := by
    have h' : ⋃₀ 𝓐 = univ := h.1
    rw [h']
    exact mem_univ x
  obtain ⟨A, hA, hxA⟩ := hx
  exact mem_iUnion.2 ⟨⟨A, hA⟩, hxA⟩

/-- Helper: if `x` and `y` are distinct points of `A` with `x ∈ U` and `y ∉ U`, then `A` is not an open singleton. -/
private theorem not_singleton547 {X : Type u} [TopologicalSpace X] {x y : X} {U : Set X} (hxU : x ∈ U) {A : Set X} (hxA : x ∈ A)
    (hyA : y ∈ A) (hyU : y ∉ U) : A ∉ openSingletons X := by
  intro h
  obtain ⟨-, z, hz⟩ := mem_openSingletons_iff.1 h
  rw [hz, mem_singleton_iff] at hxA hyA
  have hxy : x = y := hxA.trans hyA.symm
  exact hyU (by rw [← hxy]; exact hxU)

/-! ### Sequence of Engelking 5.4.5: membership and disjointness -/

/-- Helper: a member of the `(n+1)`-st term of the sequence of 5.4.5 is either a member of `𝓑` that lies in no
earlier term, or an open singleton. -/
private theorem mem_succ_seq547 {X : Type u} [TopologicalSpace X] {𝓑 : Set (Set X)} {Bs : ℕ → Set (Set X)}
    (hBs : IsSeqOf545 𝓑 Bs) (n : ℕ) {A : Set X} (hA : A ∈ Bs (n + 1)) :
    (A ∈ 𝓑 ∧ ∀ k ≤ n, A ∉ Bs k) ∨ A ∈ openSingletons X := by
  rw [hBs.2 n] at hA
  rcases maximalMembers_subset _ hA with ⟨hA1, hA2⟩ | hA3
  · exact Or.inl ⟨hA1, fun k hk hkA => hA2 (mem_iUnion₂.2 ⟨k, hk, hkA⟩)⟩
  · exact Or.inr hA3

/-- Helper: distinct terms of the sequence of 5.4.5 share only open singletons. -/
private theorem mem_singleton_of_two_terms547 {X : Type u} [TopologicalSpace X] {𝓑 : Set (Set X)}
    {Bs : ℕ → Set (Set X)} (hBs : IsSeqOf545 𝓑 Bs) {i j : ℕ} (hij : i ≠ j) {A : Set X} (hi : A ∈ Bs i)
    (hj : A ∈ Bs j) : A ∈ openSingletons X := by
  rcases Nat.lt_or_gt_of_ne hij with h | h
  · obtain ⟨n, rfl⟩ : ∃ n, j = n + 1 := ⟨j - 1, by omega⟩
    rcases mem_succ_seq547 hBs n hj with ⟨_, hnot⟩ | h3
    · exact absurd hi (hnot i (by omega))
    · exact h3
  · obtain ⟨n, rfl⟩ : ∃ n, i = n + 1 := ⟨i - 1, by omega⟩
    rcases mem_succ_seq547 hBs n hi with ⟨_, hnot⟩ | h3
    · exact absurd hj (hnot j (by omega))
    · exact h3

/-- Engelking 5.4.5 (use): a point-regular base of a Hausdorff space gives a development by the sequence of
5.4.5. The star of a point with respect to the `i`-th term shrinks, because a member of the `i`-th term that
contains `x` and a point outside `U` is one of finitely many members, and it can lie in at most one term. -/
private theorem isDevelopment_of_pointRegularBase547 {X : Type u} [TopologicalSpace X] [T2Space X]
    {𝓑 : Set (Set X)} (h𝓑 : IsPointRegularBase 𝓑) {Bs : ℕ → Set (Set X)} (hBs : IsSeqOf545 𝓑 Bs) :
    IsDevelopment Bs := by
  refine ⟨fun i => isOpenCoverSet_of_isSeqOf545_of_isPointRegularBase h𝓑 hBs i, fun x U hU => ?_⟩
  have hsub : ∀ A ∈ {A ∈ 𝓑 | x ∈ A ∧ (A ∩ Uᶜ).Nonempty}, {i | A ∈ Bs i}.Subsingleton := by
    intro A hA i hi j hj
    by_contra hij
    obtain ⟨-, hxA, y, hyA, hyU⟩ := hA
    exact not_singleton547 hU.2 hxA hyA hyU (mem_singleton_of_two_terms547 hBs hij hi hj)
  have hI : {i | ∃ A ∈ {A ∈ 𝓑 | x ∈ A ∧ (A ∩ Uᶜ).Nonempty}, A ∈ Bs i}.Finite := by
    have heq : {i | ∃ A ∈ {A ∈ 𝓑 | x ∈ A ∧ (A ∩ Uᶜ).Nonempty}, A ∈ Bs i} =
        ⋃ A ∈ {A ∈ 𝓑 | x ∈ A ∧ (A ∩ Uᶜ).Nonempty}, {i | A ∈ Bs i} := by
      ext i
      constructor
      · rintro ⟨A, hA, hi⟩
        exact mem_iUnion₂.2 ⟨A, hA, hi⟩
      · intro h
        obtain ⟨A, hA, hi⟩ := mem_iUnion₂.1 h
        exact ⟨A, hA, hi⟩
    rw [heq]
    exact (h𝓑.2 x U hU).biUnion (fun A hA => (hsub A hA).finite)
  obtain ⟨b, hb⟩ := hI.bddAbove
  refine ⟨b + 1, fun y hy => ?_⟩
  obtain ⟨A, hAi, hxA, hyA⟩ := mem_starOfPointSet_iff.1 hy
  by_contra hyU
  rcases mem_succ_seq547 hBs b hAi with ⟨hA𝓑, -⟩ | hA𝓘
  · have hmem : b + 1 ∈ {i | ∃ A ∈ {A ∈ 𝓑 | x ∈ A ∧ (A ∩ Uᶜ).Nonempty}, A ∈ Bs i} :=
      ⟨A, ⟨hA𝓑, hxA, y, hyA, hyU⟩, hAi⟩
    have := hb hmem
    omega
  · exact not_singleton547 hU.2 hxA hyA hyU hA𝓘

/-- Engelking 5.4.3 (use): a point-regular base of a Hausdorff space gives a weakly paracompact space. For an
open cover, the members of the base contained in members of the cover form a point-regular base; its maximal
members are a point-finite open refinement. -/
private theorem weaklyParacompact_of_pointRegularBase547 {X : Type u} [TopologicalSpace X] [T2Space X]
    {𝓑 : Set (Set X)} (h𝓑 : IsPointRegularBase 𝓑) : IsWeaklyParacompact X := by
  refine ⟨inferInstance, fun S A hA => ?_⟩
  have hcov : (⋃ s, A s) = univ := hA.1
  have hB0 : IsPointRegularBase (coarsen547 𝓑 A) := by
    refine ⟨?_, ?_⟩
    · refine isBase_iff_forall_isNbhd.2 ⟨fun M hM => ?_, fun x V hV => ?_⟩
      · exact (isBase_iff_forall_isNbhd.1 h𝓑.1).1 M (mem_coarsen547.1 hM).1
      · have hxcov : x ∈ ⋃ s, A s := by
          rw [hcov]
          exact mem_univ x
        obtain ⟨s, hxs⟩ := mem_iUnion.1 hxcov
        obtain ⟨M, hM𝓑, hxM, hMsub⟩ :=
          (isBase_iff_forall_isNbhd.1 h𝓑.1).2 x (V ∩ A s) ⟨hV.1.inter (hA.2 s), hV.2, hxs⟩
        exact ⟨M, mem_coarsen547.2 ⟨hM𝓑, s, hMsub.trans inter_subset_right⟩, hxM,
          hMsub.trans inter_subset_left⟩
    · intro x U hU
      exact (h𝓑.2 x U hU).subset (fun M hM => ⟨(mem_coarsen547.1 hM.1).1, hM.2⟩)
  have hcov0 := IsPointRegularBase.sUnion_maximalMembers_eq_univ hB0
  have hpf0 := IsPointRegularBase.maximalMembers_pointFinite hB0
  refine ⟨↥(maximalMembers (coarsen547 𝓑 A)), Subtype.val, ⟨?_, ?_⟩, ?_, ?_⟩
  · show (⋃ t : ↥(maximalMembers (coarsen547 𝓑 A)), (t : Set X)) = univ
    apply eq_univ_of_forall
    intro x
    have hx : x ∈ ⋃₀ maximalMembers (coarsen547 𝓑 A) := by
      rw [hcov0]
      exact mem_univ x
    obtain ⟨M, hM, hxM⟩ := hx
    exact mem_iUnion.2 ⟨⟨M, hM⟩, hxM⟩
  · intro t
    exact (isBase_iff_forall_isNbhd.1 h𝓑.1).1 _ (mem_coarsen547.1 (maximalMembers_subset _ t.2)).1
  · intro t
    exact (mem_coarsen547.1 (maximalMembers_subset _ t.2)).2
  · intro x
    exact (Set.Finite.preimage Subtype.val_injective.injOn (hpf0 x)).subset (fun t ht => ⟨t.2, ht⟩)

/-! ### Nested refinements of a development (for (iii) ⇒ (i)) -/

/-- Helper: the nested families `N 0 = W 0` and `N (j+1) = {A ∩ C : A ∈ N j, C ∈ W (j+1)}`. -/
private def nestFam547 {X : Type u} (W : ℕ → Set (Set X)) : ℕ → Set (Set X)
  | 0 => W 0
  | j + 1 => image2 (fun A C => A ∩ C) (nestFam547 W j) (W (j + 1))

private theorem mem_nestFam547_succ {X : Type u} {W : ℕ → Set (Set X)} {j : ℕ} {T : Set X} :
    T ∈ nestFam547 W (j + 1) ↔ ∃ A ∈ nestFam547 W j, ∃ C ∈ W (j + 1), A ∩ C = T :=
  Iff.rfl

private theorem nestFam547_isOpen {X : Type u} [TopologicalSpace X] {W : ℕ → Set (Set X)}
    (hW : ∀ i, IsOpenCoverSet (W i)) (j : ℕ) : ∀ T ∈ nestFam547 W j, IsOpen T := by
  induction j with
  | zero => exact fun T hT => (hW 0).2 T hT
  | succ j ih =>
    intro T hT
    obtain ⟨A, hA, C, hC, rfl⟩ := mem_nestFam547_succ.1 hT
    exact (ih A hA).inter ((hW (j + 1)).2 C hC)

private theorem nestFam547_exists {X : Type u} [TopologicalSpace X] {W : ℕ → Set (Set X)} (hW : ∀ i, IsOpenCoverSet (W i))
    (j : ℕ) (x : X) : ∃ T ∈ nestFam547 W j, x ∈ T := by
  induction j with
  | zero => exact (isCoverSet_iff_forall_exists.1 (hW 0).1) x
  | succ j ih =>
    obtain ⟨T, hT, hxT⟩ := ih
    obtain ⟨C, hC, hxC⟩ := (isCoverSet_iff_forall_exists.1 (hW (j + 1)).1) x
    exact ⟨T ∩ C, mem_nestFam547_succ.2 ⟨T, hT, C, hC, rfl⟩, hxT, hxC⟩

private theorem nestFam547_subset_mem {X : Type u} {W : ℕ → Set (Set X)} (j : ℕ) :
    ∀ T ∈ nestFam547 W j, ∃ C ∈ W j, T ⊆ C := by
  induction j with
  | zero => intro T hT; exact ⟨T, hT, subset_rfl⟩
  | succ j _ =>
    intro T hT
    obtain ⟨A, _, C, hC, rfl⟩ := mem_nestFam547_succ.1 hT
    exact ⟨C, hC, inter_subset_right⟩

private theorem nestFam547_le {X : Type u} {W : ℕ → Set (Set X)} {i j : ℕ} (hij : i ≤ j) :
    ∀ T ∈ nestFam547 W j, ∃ A ∈ nestFam547 W i, T ⊆ A := by
  induction j, hij using Nat.le_induction with
  | base => intro T hT; exact ⟨T, hT, subset_rfl⟩
  | succ j _ ih =>
    intro T hT
    obtain ⟨A, hA, C, _, rfl⟩ := mem_nestFam547_succ.1 hT
    obtain ⟨A', hA', hsub⟩ := ih A hA
    exact ⟨A', hA', inter_subset_left.trans hsub⟩

private theorem nestFam547_finite {X : Type u} {W : ℕ → Set (Set X)} (hpf : ∀ i, PointFiniteSet (W i))
    (j : ℕ) (x : X) : {T ∈ nestFam547 W j | x ∈ T}.Finite := by
  induction j with
  | zero => exact hpf 0 x
  | succ j ih =>
    refine (ih.image2 (fun A C => A ∩ C) (hpf (j + 1) x)).subset ?_
    rintro T ⟨hT, hxT⟩
    obtain ⟨A, hA, C, hC, rfl⟩ := mem_nestFam547_succ.1 hT
    exact mem_image2.2 ⟨A, ⟨hA, hxT.1⟩, C, ⟨hC, hxT.2⟩, rfl⟩

/-- Engelking 5.4.D (iii) ⇒ (i) construction: from a development by point-finite covers, the union of the nested
families is a point-regular base. -/
private theorem pointRegularBase_of_pointFinite_development547 {X : Type u} [TopologicalSpace X]
    {W : ℕ → Set (Set X)} (hW : IsDevelopment W) (hpf : ∀ i, PointFiniteSet (W i)) :
    ∃ 𝓑 : Set (Set X), IsPointRegularBase 𝓑 := by
  obtain ⟨hopen, hstar⟩ := hW
  refine ⟨⋃ j, nestFam547 W j, ?_⟩
  have hcontain : ∀ i x y, y ∈ starOfPointSet (nestFam547 W i) x → y ∈ starOfPointSet (W i) x := by
    intro i x y hy
    obtain ⟨A, hA, hxA, hyA⟩ := mem_starOfPointSet_iff.1 hy
    obtain ⟨C, hC, hAC⟩ := nestFam547_subset_mem i A hA
    exact mem_starOfPointSet_iff.2 ⟨C, hC, hAC hxA, hAC hyA⟩
  have hbase : ∀ i x V, starOfPointSet (W i) x ⊆ V → ∀ T ∈ nestFam547 W i, x ∈ T → T ⊆ V := by
    intro i x V hV T hT hxT y hy
    exact hV (hcontain i x y (mem_starOfPointSet_iff.2 ⟨T, hT, hxT, hy⟩))
  refine ⟨isBase_iff_forall_isNbhd.2 ⟨?_, ?_⟩, ?_⟩
  · intro T hT
    obtain ⟨j, hj⟩ := mem_iUnion.1 hT
    exact nestFam547_isOpen hopen j T hj
  · intro x V hV
    obtain ⟨i, hi⟩ := hstar x V hV
    obtain ⟨T, hT, hxT⟩ := nestFam547_exists hopen i x
    exact ⟨T, mem_iUnion.2 ⟨i, hT⟩, hxT, hbase i x V hi T hT hxT⟩
  · intro x U hU
    obtain ⟨i, hi⟩ := hstar x U hU
    refine (Set.Finite.biUnion (Set.finite_lt_nat i) (fun j _ => nestFam547_finite hpf j x)).subset ?_
    rintro T ⟨hTmem, hxT, y, hyT, hyU⟩
    obtain ⟨j, hj⟩ := mem_iUnion.1 hTmem
    have hji : j < i := by
      by_contra hij
      obtain ⟨A, hA, hTA⟩ := nestFam547_le (not_lt.1 hij) T hj
      exact hyU (hbase i x U hi A hA (hTA hxT) (hTA hyT))
    exact mem_iUnion₂.2 ⟨j, hji, hj, hxT⟩

/-- Engelking 5.4.D (ii) ⇒ (iii): a development whose covers can be refined, by weak paracompactness, to
point-finite open covers at each level gives a development by point-finite covers. -/
private theorem pointFinite_development_of_weakly547 {X : Type u} [TopologicalSpace X]
    (hX : IsWeaklyParacompact X) {W : ℕ → Set (Set X)} (hW : IsDevelopment W) :
    ∃ W' : ℕ → Set (Set X), IsDevelopment W' ∧ ∀ i, PointFiniteSet (W' i) := by
  obtain ⟨hopen, hstar⟩ := hW
  choose T B hBo hBr hBp using
    fun i => hX.2 (↥(W i)) (fun s : ↥(W i) => (s : Set X)) (isOpenCover_coe547 (hopen i))
  have hopen' : ∀ i, IsOpenCoverSet (Set.range (B i)) := by
    intro i
    have hc : ⋃ t, B i t = univ := (hBo i).1
    refine ⟨isCoverSet_iff_forall_exists.2 (fun x => ?_), ?_⟩
    · have hx : x ∈ ⋃ t, B i t := by
        rw [hc]
        exact mem_univ x
      obtain ⟨t, ht⟩ := mem_iUnion.1 hx
      exact ⟨B i t, ⟨t, rfl⟩, ht⟩
    · rintro _ ⟨t, rfl⟩
      exact (hBo i).2 t
  refine ⟨fun i => Set.range (B i), ⟨hopen', ?_⟩, fun i => pointFiniteSet_range547 (hBp i)⟩
  intro x U hU
  obtain ⟨i, hi⟩ := hstar x U hU
  refine ⟨i, fun y hy => ?_⟩
  obtain ⟨A, ⟨t, rfl⟩, hxA, hyA⟩ := mem_starOfPointSet_iff.1 hy
  obtain ⟨s, hs⟩ := hBr i t
  have hsub : B i t ⊆ (s : Set X) := hs
  exact hi (mem_starOfPointSet_iff.2 ⟨s.1, s.2, hsub hxA, hsub hyA⟩)

/-- Engelking 5.4.7. For a Hausdorff space, the following are equivalent: (i) it has a point-regular base;
(ii) it is weakly paracompact and has a development; (iii) it has a development whose covers are all
point-finite. -/
theorem hausdorff_tfae_pointRegularBase_weaklyParacompact_development (X : Type u) [TopologicalSpace X]
    [T2Space X] :
    ((∃ 𝓑 : Set (Set X), IsPointRegularBase 𝓑) ↔
        (IsWeaklyParacompact X ∧ ∃ W : ℕ → Set (Set X), IsDevelopment W)) ∧
      ((IsWeaklyParacompact X ∧ ∃ W : ℕ → Set (Set X), IsDevelopment W) ↔
        ∃ W : ℕ → Set (Set X), IsDevelopment W ∧ ∀ i, PointFiniteSet (W i)) := by
  have hPQ : (∃ 𝓑 : Set (Set X), IsPointRegularBase 𝓑) →
      IsWeaklyParacompact X ∧ ∃ W : ℕ → Set (Set X), IsDevelopment W := by
    rintro ⟨𝓑, h𝓑⟩
    obtain ⟨Bs, hBs⟩ := exists_isSeqOf545 𝓑
    exact ⟨weaklyParacompact_of_pointRegularBase547 h𝓑, Bs, isDevelopment_of_pointRegularBase547 h𝓑 hBs⟩
  have hQR : (IsWeaklyParacompact X ∧ ∃ W : ℕ → Set (Set X), IsDevelopment W) →
      ∃ W : ℕ → Set (Set X), IsDevelopment W ∧ ∀ i, PointFiniteSet (W i) := by
    rintro ⟨hX, W, hW⟩
    exact pointFinite_development_of_weakly547 hX hW
  have hRP : (∃ W : ℕ → Set (Set X), IsDevelopment W ∧ ∀ i, PointFiniteSet (W i)) →
      ∃ 𝓑 : Set (Set X), IsPointRegularBase 𝓑 := by
    rintro ⟨W, hW, hpf⟩
    exact pointRegularBase_of_pointFinite_development547 hW hpf
  exact ⟨⟨hPQ, fun hq => hRP (hQR hq)⟩, ⟨hQR, fun hr => hPQ (hRP hr)⟩⟩

end Engelking
