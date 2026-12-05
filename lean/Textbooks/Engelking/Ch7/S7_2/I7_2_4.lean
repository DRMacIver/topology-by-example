import Engelking.Glossary.Ch7
import Engelking.Ch7.S7_1.I7_1_6
import Engelking.Ch7.S7_1.I7_1_8
import Engelking.Ch7.S7_2.I7_2_2
open Set Topology
namespace Engelking

universe u

/-! ### Helpers -/

/-- A functionally open set is open. -/
private theorem isOpen_of_isFunctionallyOpen_7_2_4 {Y : Type u} [TopologicalSpace Y] {A : Set Y}
    (h : IsFunctionallyOpen A) : IsOpen A := by
  obtain ⟨g, hg, rfl⟩ := isFunctionallyOpen_iff_exists_real.1 h
  exact isOpen_compl_singleton.preimage hg

/-- Regrouping: if `σ` sends indices to `I`, the unions over fibres of `σ` have order at most that
of the original family. -/
private theorem orderLE_fiber_7_2_4 {X : Type u} [TopologicalSpace X] {I T : Type u} (σ : T → I)
    (V : T → Set X) (n : ℤ) (hV : OrderLE V n) :
    OrderLE (fun i => ⋃ t, ⋃ (_ : σ t = i), V t) n := by
  classical
  intro J hJ
  refine Set.eq_empty_iff_forall_notMem.2 fun x hx => ?_
  rcases J.eq_empty_or_nonempty with hJe | ⟨i0, hi0⟩
  · -- the empty index set: the order hypothesis on `∅` forces the intersection to be empty
    subst hJe
    have h0 := hV ∅ (by simpa using hJ)
    have hx' : x ∈ ⋂ s ∈ (∅ : Finset T), V s := Set.mem_iInter₂.2 fun s hs => absurd hs (Finset.notMem_empty s)
    rw [h0] at hx'
    exact Set.notMem_empty x hx'
  have hex : ∀ i ∈ J, ∃ t, σ t = i ∧ x ∈ V t := by
    intro i hi
    obtain ⟨t, ht⟩ := Set.mem_iUnion.1 (Set.mem_iInter₂.1 hx i hi)
    obtain ⟨hσ, hxt⟩ := Set.mem_iUnion.1 ht
    exact ⟨t, hσ, hxt⟩
  obtain ⟨t0, -, -⟩ := hex i0 hi0
  have : Nonempty T := ⟨t0⟩
  choose! g hgσ hgV using hex
  have hinj : Set.InjOn g J := fun i hi j hj hij => by
    rw [← hgσ i hi, ← hgσ j hj, hij]
  have hcard : (J.image g).card = J.card := Finset.card_image_of_injOn hinj
  have hmem : x ∈ ⋂ t ∈ J.image g, V t := Set.mem_iInter₂.2 fun t ht => by
    obtain ⟨i, hi, rfl⟩ := Finset.mem_image.1 ht
    exact hgV i hi
  have hcard' : n + 2 ≤ ((J.image g).card : ℤ) := by rw [hcard]; exact hJ
  rw [hV (J.image g) hcard'] at hmem
  exact Set.notMem_empty x hmem

/-- A family indexed by a finite type is locally finite. -/
private theorem locallyFinite_of_finite_7_2_4 {X : Type u} [TopologicalSpace X] {ι : Type u}
    [Finite ι] (U : ι → Set X) : LocallyFiniteFamily U :=
  fun x => ⟨univ, ⟨isOpen_univ, mem_univ x⟩, Set.toFinite _⟩

/-- The regrouping step of 7.2.4 (iii) to (i): from open refinements of order at most `n` of locally
finite open covers, we get a functionally open refinement of order at most `n` of a finite functionally
open cover, by regrouping, shrinking and applying Urysohn's lemma (as in the argument of 7.1.6). -/
private theorem exists_functionallyOpen_refinement_7_2_4 {X : Type u} [TopologicalSpace X]
    (hX : IsNormalSpace X) (n : ℕ)
    (h : ∀ (S : Type u) (U : S → Set X), LocallyFiniteFamily U → IsOpenCover U →
        ∃ (T : Type u) (V : T → Set X), IsOpenCover V ∧ IsRefinement V U ∧ OrderLE V (n : ℤ))
    {ι : Type u} [Finite ι] (U : ι → Set X) (hU : IsFunctionallyOpenCover U) :
    ∃ G : ι → Set X, IsFunctionallyOpenCover G ∧ IsRefinement G U ∧ OrderLE G (n : ℤ) := by
  have : NormalSpace X := (isNormalSpace_iff.1 hX).2
  obtain ⟨hUcov, hUfo⟩ := hU
  have hUo : IsOpenCover U := ⟨hUcov, fun s => isOpen_of_isFunctionallyOpen_7_2_4 (hUfo s)⟩
  obtain ⟨T, V, hVo, hVref, hVord⟩ := h ι U (locallyFinite_of_finite_7_2_4 U) hUo
  have hVcov : ⋃ t, V t = univ := hVo.1
  choose σ hσ using hVref
  -- regroup the refinement by the index of a member of `U` containing it
  have hWo : ∀ i, IsOpen (⋃ t, ⋃ (_ : σ t = i), V t) := fun i =>
    isOpen_iUnion fun t => isOpen_iUnion fun _ => hVo.2 t
  have hWcov : ⋃ i, (⋃ t, ⋃ (_ : σ t = i), V t) = univ := by
    refine Set.eq_univ_of_forall fun x => ?_
    have hx : x ∈ ⋃ t, V t := by rw [hVcov]; exact mem_univ x
    obtain ⟨t, ht⟩ := Set.mem_iUnion.1 hx
    exact Set.mem_iUnion.2 ⟨σ t, Set.mem_iUnion.2 ⟨t, Set.mem_iUnion.2 ⟨rfl, ht⟩⟩⟩
  have hWU : ∀ i, (⋃ t, ⋃ (_ : σ t = i), V t) ⊆ U i := by
    intro i x hx
    obtain ⟨t, ht⟩ := Set.mem_iUnion.1 hx
    obtain ⟨hσt, hxt⟩ := Set.mem_iUnion.1 ht
    subst hσt
    exact hσ t hxt
  have hWord := orderLE_fiber_7_2_4 σ V (n : ℤ) hVord
  -- an open shrinking of the regrouped family, with closures inside the members
  have hfinW : ∀ x ∈ (univ : Set X), {i | x ∈ ⋃ t, ⋃ (_ : σ t = i), V t}.Finite :=
    fun x _ => Set.toFinite _
  obtain ⟨v, hvcov, -, hvW⟩ := exists_subset_iUnion_closure_subset isClosed_univ hWo hfinW
    (Set.univ_subset_iff.2 hWcov)
  -- Urysohn functions
  have hfun : ∀ i, ∃ f : C(X, ℝ), EqOn f 0 (⋃ t, ⋃ (_ : σ t = i), V t)ᶜ ∧
      EqOn f 1 (closure (v i)) ∧ ∀ x, f x ∈ Set.Icc (0 : ℝ) 1 := fun i =>
    exists_continuous_zero_one_of_isClosed (hWo i).isClosed_compl isClosed_closure
      (Set.disjoint_left.2 fun x hx hx' => hx (hvW i hx'))
  choose f hf0 hf1 _ using hfun
  obtain ⟨G, hG⟩ : ∃ G : ι → Set X, ∀ i, G i = (f i : X → ℝ) ⁻¹' ({0}ᶜ : Set ℝ) :=
    ⟨_, fun _ => rfl⟩
  have hGfo : ∀ i, IsFunctionallyOpen (G i) := fun i =>
    isFunctionallyOpen_iff_exists_real.2 ⟨f i, (f i).continuous, hG i⟩
  have hGW : ∀ i, G i ⊆ ⋃ t, ⋃ (_ : σ t = i), V t := by
    intro i x hx
    rw [hG i] at hx
    by_contra hxW
    simp only [Set.mem_preimage, Set.mem_compl_iff, Set.mem_singleton_iff] at hx
    exact hx (hf0 i hxW)
  have hGcov : ⋃ i, G i = univ := by
    refine Set.eq_univ_of_forall fun x => ?_
    obtain ⟨i, hi⟩ := Set.mem_iUnion.1 (hvcov (mem_univ x))
    refine Set.mem_iUnion.2 ⟨i, ?_⟩
    rw [hG i]
    simp only [Set.mem_preimage, Set.mem_compl_iff, Set.mem_singleton_iff]
    rw [hf1 i (subset_closure hi)]
    norm_num
  refine ⟨G, ⟨hGcov, hGfo⟩, fun i => ⟨i, (hGW i).trans (hWU i)⟩, ?_⟩
  intro J hJ
  exact Set.eq_empty_of_subset_empty (((Set.iInter₂_mono fun i _ => hGW i)).trans (hWord J hJ).le)

/-- Engelking 7.2.4 (iii) to (i), in the form used by the glossary: every finite functionally open cover
has a finite functionally open refinement of order at most `n`. -/
private theorem dimLE_of_openRefinement_7_2_4 {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X)
    (n : ℕ)
    (h : ∀ (S : Type u) (U : S → Set X), LocallyFiniteFamily U → IsOpenCover U →
        ∃ (T : Type u) (V : T → Set X), IsOpenCover V ∧ IsRefinement V U ∧ OrderLE V (n : ℤ))
    (k : ℕ) (U : Fin k → Set X) (hU : IsFunctionallyOpenCover U) :
    ∃ (m : ℕ) (V : Fin m → Set X), IsFunctionallyOpenCover V ∧ IsRefinement V U ∧
      OrderLE V (n : ℤ) := by
  have hUcov : ⋃ i : ULift.{u} (Fin k), U i.down = univ := by
    refine Set.eq_univ_of_forall fun x => ?_
    obtain ⟨j, hj⟩ := Set.mem_iUnion.1 (show x ∈ ⋃ j, U j by rw [hU.1]; exact mem_univ x)
    exact Set.mem_iUnion.2 ⟨ULift.up j, by simpa using hj⟩
  obtain ⟨G, hGfo, hGref, hGord⟩ := exists_functionallyOpen_refinement_7_2_4 hX n h
    (ι := ULift.{u} (Fin k)) (fun i => U i.down) ⟨hUcov, fun i => hU.2 i.down⟩
  refine ⟨k, fun j => G (ULift.up j), ⟨?_, fun j => hGfo.2 (ULift.up j)⟩, ?_, ?_⟩
  · refine Set.eq_univ_of_forall fun x => ?_
    obtain ⟨i, hi⟩ := Set.mem_iUnion.1 (show x ∈ ⋃ i, G i by rw [hGfo.1]; exact mem_univ x)
    exact Set.mem_iUnion.2 ⟨i.down, by simpa using hi⟩
  · intro j
    obtain ⟨s, hs⟩ := hGref (ULift.up j)
    exact ⟨s.down, hs⟩
  · intro J hJ
    have hJ' : n + 2 ≤ ((J.map Equiv.ulift.symm.toEmbedding).card : ℤ) := by
      rw [Finset.card_map]; exact hJ
    refine Set.eq_empty_iff_forall_notMem.2 fun x hx => ?_
    have hmem : x ∈ ⋂ i ∈ J.map Equiv.ulift.symm.toEmbedding, G i :=
      Set.mem_iInter₂.2 fun i hi => by
        obtain ⟨j, hj, rfl⟩ := Finset.mem_map.1 hi
        exact Set.mem_iInter₂.1 hx j hj
    rw [hGord _ hJ'] at hmem
    exact Set.notMem_empty x hmem

/-! ### The main statement -/

/-- Engelking 7.2.4 (Dowker's characterization of covering dimension for normal spaces). For a normal space `X`
and a natural number `n`, the following three conditions are equivalent: (i) `dim X ≤ n`; (ii) every locally finite
open cover of `X` has an open shrinking of order at most `n`; (iii) every locally finite open cover of `X` has an
open refinement of order at most `n`. Covers are indexed by `S : Type u`, and the refinement is indexed by some
`T : Type u`, as in the glossary conventions (decision D1). -/
theorem dowker_tfae {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X) (n : ℕ) :
    [ dim X ≤ ((n : ℤ) : WithTop ℤ),
      ∀ (S : Type u) (U : S → Set X), LocallyFiniteFamily U → IsOpenCover U →
        ∃ V : S → Set X, IsOpenShrinking U V ∧ OrderLE V (n : ℤ),
      ∀ (S : Type u) (U : S → Set X), LocallyFiniteFamily U → IsOpenCover U →
        ∃ (T : Type u) (V : T → Set X), IsOpenCover V ∧ IsRefinement V U ∧ OrderLE V (n : ℤ) ].TFAE := by
  tfae_have 1 → 2 := by
    intro h S U hlf hU
    have : NormalSpace X := (isNormalSpace_iff.1 hX).2
    -- the sets `F_T` for nonempty finite `T ⊆ S`
    obtain ⟨F, hF⟩ : ∃ F : {T : Finset S // T.Nonempty} → Set X, ∀ T, F T =
        (⋂ s ∈ (T.1 : Set S), closure (U s)) ∩ ⋂ s ∈ (T.1 : Set S)ᶜ, (U s)ᶜ :=
      ⟨_, fun _ => rfl⟩
    have hmemF : ∀ T x, x ∈ F T ↔ (∀ s ∈ T.1, x ∈ closure (U s)) ∧ ∀ s, s ∉ T.1 → x ∉ U s := by
      intro T x
      rw [hF]
      simp only [Set.mem_inter_iff, Set.mem_iInter₂, Set.mem_compl_iff, Finset.mem_coe]
    have hFc : ∀ T, IsClosed (F T) := fun T => by
      rw [hF]
      exact (isClosed_biInter fun s _ => isClosed_closure).inter
        (isClosed_biInter fun s _ => (hU.2 s).isClosed_compl)
    have hFcov : ⋃ T, F T = univ := by
      refine Set.eq_univ_of_forall fun x => ?_
      obtain ⟨N, hN, hfinN⟩ := hlf x
      have hxfin : {s | x ∈ U s}.Finite := hfinN.subset fun s hs => ⟨x, hN.2, hs⟩
      obtain ⟨s0, hs0⟩ := Set.mem_iUnion.1 (show x ∈ ⋃ s, U s by rw [hU.1]; exact mem_univ x)
      have hne : hxfin.toFinset.Nonempty := ⟨s0, hxfin.mem_toFinset.2 hs0⟩
      refine Set.mem_iUnion.2 ⟨⟨hxfin.toFinset, hne⟩, ?_⟩
      rw [hmemF]
      exact ⟨fun s hs => subset_closure (hxfin.mem_toFinset.1 hs),
        fun s hs hxs => hs (hxfin.mem_toFinset.2 hxs)⟩
    have hFlf : LocallyFiniteFamily F := by
      intro x
      obtain ⟨N, hN, hfinN⟩ := hlf x
      refine ⟨N, hN, ?_⟩
      have hfinA : {A : Finset S | (A : Set S) ⊆ {s | (N ∩ U s).Nonempty}}.Finite := by
        refine (Finset.finite_toSet hfinN.toFinset.powerset).subset fun A hA => ?_
        rw [Finset.mem_coe, Finset.mem_powerset]
        intro s hs
        exact hfinN.mem_toFinset.2 (hA (Finset.mem_coe.2 hs))
      refine (hfinA.preimage (f := Subtype.val) (fun a _ b _ hab => Subtype.ext hab)).subset ?_
      rintro T ⟨y, hyN, hyF⟩
      show (T.1 : Set S) ⊆ {s | (N ∩ U s).Nonempty}
      intro s hs
      obtain ⟨z, hzN, hzU⟩ :=
        mem_closure_iff.1 (((hmemF T y).1 hyF).1 s (Finset.mem_coe.1 hs)) N hN.1 hyN
      exact ⟨z, hzN, hzU⟩
    have hmeet : ∀ T, {s | (F T ∩ U s).Nonempty}.Finite := by
      intro T
      refine (Finset.finite_toSet T.1).subset ?_
      rintro s ⟨y, hyF, hyU⟩
      exact by_contra fun hs => ((hmemF T y).1 hyF).2 s (fun h' => hs (Finset.mem_coe.2 h')) hyU
    have hdim : ∀ T, dim ↥(F T) ≤ ((n : ℤ) : WithTop ℤ) := fun T =>
      (dim_closedSubspace_le_dim_of_isNormalSpace hX (F T) (hFc T)).trans h
    exact exists_isOpenShrinking_orderLE_of_locallyFinite_closed_cover hX U hU F ⟨hFcov, hFc⟩ hFlf n
      hdim hmeet
  tfae_have 2 → 3 := by
    intro h S U hlf hU
    obtain ⟨V, hV, hord⟩ := h S U hlf hU
    exact ⟨S, V, hV.isOpenCover, fun t => ⟨t, hV.1.2 t⟩, hord⟩
  tfae_have 3 → 1 := by
    intro h
    exact (dim_le_iff X n).2 fun k U hU => dimLE_of_openRefinement_7_2_4 hX n h k U hU
  tfae_finish

end Engelking
