import Engelking.Glossary.Ch3
import Engelking.Ch2.S2_5.I2_5_3
import Engelking.Ch3.S3_6.I3_6_15
import Engelking.Ch3.S3_6.I3_6_20
import Engelking.Ch3.S3_10.I3_10_33
import Engelking.Ch3.S3_10.I3_10_35
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.10.38 (auxiliary). The discrete space `ℕ` is Tychonoff: it is `T₁`, and a point
can be separated from a closed set not containing it by the indicator of the point. Used to supply the
Tychonoff hypothesis of `betaCompactification` for `ℕ`. -/
theorem isTychonoff_nat : IsTychonoff ℕ :=
  ⟨inferInstance, fun x F _ hx =>
    ⟨fun y => if y = x then 0 else 1, continuous_of_discreteTopology, by simp,
      fun y hy => by simp [show y ≠ x from fun h => hx (h ▸ hy)]⟩⟩

/-! ### Helpers on `βℕ` (auxiliary, private) -/

/-- Transfer of sequential compactness along a continuous surjection. -/
private lemma seqCompact_of_surj {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [SeqCompactSpace X] (f : X → Y) (hf : Continuous f) (hs : Function.Surjective f) :
    SeqCompactSpace Y := by
  refine ⟨?_⟩
  have h := IsSeqCompact.range (f := f) hf.seqContinuous
  rwa [hs.range_eq] at h

/-- Transfer of sequential compactness along a homeomorphism. -/
private lemma seqCompact_transfer_homeo {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (h : X ≃ₜ Y) (hX : IsSequentiallyCompactSpace X) : IsSequentiallyCompactSpace Y := by
  obtain ⟨h2, h3⟩ := hX
  have := h3
  exact ⟨h.symm.isEmbedding.t2Space, seqCompact_of_surj h h.continuous h.surjective⟩

/-- A subspace-embedding of a sequentially compact space onto a closed set of its image gives a
sequentially compact domain (the closed-subspace argument of 3.10.33 applied through the embedding). -/
private lemma seqCompact_of_embedding_range {Y Z : Type*} [TopologicalSpace Y] [TopologicalSpace Z]
    [SeqCompactSpace Z] (e : Y → Z) (he : IsEmbedding e) (hr : IsClosed (Set.range e)) :
    SeqCompactSpace Y := by
  refine ⟨?_⟩
  intro x _
  obtain ⟨q, φ, hφ, hq⟩ := SeqCompactSpace.tendsto_subseq (fun n => e (x n))
  have hmem : q ∈ Set.range e :=
    hr.mem_of_tendsto hq (Filter.Eventually.of_forall fun n => ⟨x (φ n), rfl⟩)
  obtain ⟨p, rfl⟩ := hmem
  exact ⟨p, mem_univ _, φ, hφ, he.isInducing.tendsto_nhds_iff.2 hq⟩

/-- The disjointness of closures in `βℕ` of images of disjoint sets of `ℕ` (the indicator of one of
the sets extends continuously over `βℕ`). -/
private lemma disjoint_closure_image_aux (A B : Set ℕ) (hAB : Disjoint A B) :
    Disjoint (closure (stoneCechUnit '' A)) (closure (stoneCechUnit '' B)) := by
  let h : ℕ → unitInterval := A.indicator fun _ => 1
  have hh : Continuous h := continuous_of_discreteTopology
  let H := stoneCechExtend hh
  have hHc : Continuous H := continuous_stoneCechExtend hh
  have hHu : ∀ n, H (stoneCechUnit n) = h n := fun n => stoneCechExtend_stoneCechUnit hh n
  have hA : closure (stoneCechUnit '' A) ⊆ {z | H z = 1} := by
    apply closure_minimal _ (isClosed_eq hHc continuous_const)
    rintro _ ⟨n, hn, rfl⟩
    show H (stoneCechUnit n) = 1
    rw [hHu]
    exact Set.indicator_of_mem hn (fun _ => (1 : unitInterval))
  have hB : closure (stoneCechUnit '' B) ⊆ {z | H z = 0} := by
    apply closure_minimal _ (isClosed_eq hHc continuous_const)
    rintro _ ⟨n, hn, rfl⟩
    show H (stoneCechUnit n) = 0
    rw [hHu]
    exact Set.indicator_of_notMem (fun hnA => Set.disjoint_left.1 hAB hnA hn) (fun _ => (1 : unitInterval))
  rw [Set.disjoint_left]
  intro z h1 h2
  have e1 : H z = 1 := hA h1
  have e2 : H z = 0 := hB h2
  rw [e1] at e2
  exact one_ne_zero e2

/-- The two closures `cl(c[A])` and `cl(c[Aᶜ])` cover `βℕ`. -/
private lemma union_closure_image_compl (A : Set ℕ) :
    closure (stoneCechUnit '' A) ∪ closure (stoneCechUnit '' Aᶜ) = univ := by
  rw [← closure_union, ← Set.image_union, Set.union_compl_self, Set.image_univ]
  exact denseRange_stoneCechUnit.closure_range

/-- The closure of the image of a subset of `ℕ` in `βℕ` is open (hence clopen). -/
private lemma isOpen_closure_image (A : Set ℕ) : IsOpen (closure (stoneCechUnit '' A)) := by
  have hdisj := disjoint_closure_image_aux A Aᶜ disjoint_compl_right
  have hcompl : (closure (stoneCechUnit '' A))ᶜ = closure (stoneCechUnit '' Aᶜ) := by
    ext z
    have hz : z ∈ closure (stoneCechUnit '' A) ∪ closure (stoneCechUnit '' Aᶜ) := by
      rw [union_closure_image_compl]
      exact mem_univ z
    constructor
    · intro hz'
      exact hz.resolve_left hz'
    · intro hz' hz''
      exact Set.disjoint_left.1 hdisj hz'' hz'
  exact isClosed_compl_iff.1 (by rw [hcompl]; exact isClosed_closure)

/-- Two distinct points of `βℕ` are separated by the closure of the image of some `A ⊆ ℕ`. -/
private lemma exists_betaSep (p q : StoneCech ℕ) (hpq : p ≠ q) :
    ∃ A : Set ℕ, p ∈ closure (stoneCechUnit '' A) ∧ q ∉ closure (stoneCechUnit '' A) := by
  obtain ⟨g, hg0, hg1, -⟩ := exists_continuous_zero_one_of_isClosed (isClosed_singleton (x := p))
    (isClosed_singleton (x := q)) (Set.disjoint_singleton.2 hpq)
  have hgp : g p = 0 := hg0 (Set.mem_singleton p)
  have hgq : g q = 1 := hg1 (Set.mem_singleton q)
  have hU : IsOpen {z | g z < 1 / 2} := isOpen_lt g.continuous continuous_const
  have hpU : p ∈ {z | g z < 1 / 2} := by
    show g p < 1 / 2
    rw [hgp]
    norm_num
  refine ⟨{n : ℕ | g (stoneCechUnit n) < 1 / 2}, ?_, ?_⟩
  · refine closure_mono ?_ (Dense.open_subset_closure_inter denseRange_stoneCechUnit hU hpU)
    rintro _ ⟨hz, n, rfl⟩
    exact ⟨n, hz, rfl⟩
  · intro hq
    have hsub : stoneCechUnit '' {n : ℕ | g (stoneCechUnit n) < 1 / 2} ⊆ {z | g z ≤ 1 / 2} := by
      rintro _ ⟨n, hn, rfl⟩
      exact le_of_lt (show g (stoneCechUnit n) < 1 / 2 from hn)
    have h := closure_minimal hsub (isClosed_le g.continuous continuous_const) hq
    have h' : g q ≤ 1 / 2 := h
    rw [hgq] at h'
    norm_num at h'

/-- A Boolean value viewed as a point of the two-point space `D` (the same underlying type). -/
private def ofBool (b : Bool) : TwoPoint := b

private lemma ofBool_ne : ofBool true ≠ ofBool false := fun h => by cases h

open scoped Classical in
/-- The coordinate `p ↦ [p ∈ cl(c[E])]` with values in the two-point space. -/
private noncomputable def betaCoord (E : Set ℕ) (p : StoneCech ℕ) : TwoPoint :=
  ofBool (if p ∈ closure (stoneCechUnit '' E) then true else false)

private lemma betaCoord_eq_true (A : Set ℕ) (p : StoneCech ℕ) :
    betaCoord A p = ofBool true ↔ p ∈ closure (stoneCechUnit '' A) := by
  unfold betaCoord
  split_ifs with h
  · exact ⟨fun _ => h, fun _ => rfl⟩
  · exact ⟨fun H => absurd H.symm ofBool_ne, fun H => absurd H h⟩

private lemma betaCoord_eq_false (A : Set ℕ) (p : StoneCech ℕ) :
    betaCoord A p = ofBool false ↔ p ∉ closure (stoneCechUnit '' A) := by
  unfold betaCoord
  split_ifs with h
  · exact ⟨fun H => absurd H ofBool_ne, fun H => absurd h H⟩
  · exact ⟨fun _ => h, fun _ => rfl⟩

/-- Each coordinate `betaCoord A` is continuous, since `cl(c[A])` is clopen. -/
private lemma continuous_betaCoord (A : Set ℕ) : Continuous (betaCoord A) := by
  refine continuous_discrete_rng.2 fun b => ?_
  by_cases hb : b = ofBool true
  · have hpre : betaCoord A ⁻¹' {b} = closure (stoneCechUnit '' A) := by
      ext p
      rw [Set.mem_preimage, Set.mem_singleton_iff, hb]
      exact betaCoord_eq_true A p
    rw [hpre]
    exact isOpen_closure_image A
  · have hb' : b = ofBool false := by
      obtain h | h := Bool.eq_false_or_eq_true (b : Bool)
      · exact absurd (show b = ofBool true from h) hb
      · exact h
    have hpre : betaCoord A ⁻¹' {b} = (closure (stoneCechUnit '' A))ᶜ := by
      ext p
      rw [Set.mem_preimage, Set.mem_singleton_iff, hb']
      exact betaCoord_eq_false A p
    rw [hpre]
    exact isOpen_compl_iff.2 isClosed_closure

open scoped Classical in
/-- The embedding of `βℕ` into the Cantor cube, indexed by subsets of `ℕ` through a bijection. -/
private noncomputable def betaEmb (E : Cardinal.continuum.{0}.out ≃ Set ℕ) (p : StoneCech ℕ) :
    CantorCube (Cardinal.continuum.{0}) :=
  fun i => betaCoord (E i) p

private lemma betaEmb_isEmbedding (E : Cardinal.continuum.{0}.out ≃ Set ℕ) :
    IsEmbedding (betaEmb E) := by
  have hc : Continuous (betaEmb E) := continuous_pi fun i => continuous_betaCoord (E i)
  have hi : Function.Injective (betaEmb E) := by
    intro p q h
    by_contra hpq
    obtain ⟨A, hpA, hqA⟩ := exists_betaSep p q hpq
    obtain ⟨i, hi⟩ := E.surjective A
    have h' : betaCoord (E i) p = betaCoord (E i) q := congrFun h i
    rw [hi, (betaCoord_eq_true A p).2 hpA, (betaCoord_eq_false A q).2 hqA] at h'
    exact ofBool_ne h'
  exact (hc.isClosedEmbedding hi).isEmbedding

/-- Engelking 3.10.38, the claim that the Čech–Stone compactification `βℕ` is not sequentially compact
(this is the consequence of Corollary 3.6.15 that the item records). -/
theorem not_isSequentiallyCompactSpace_betaN :
    ¬ IsSequentiallyCompactSpace (betaCompactification ℕ isTychonoff_nat).Y := by
  rintro ⟨-, hsc⟩
  obtain ⟨a, φ, hφ, hlim⟩ :=
    SeqCompactSpace.tendsto_subseq (fun n : ℕ => (betaCompactification ℕ isTychonoff_nat).c n)
  have hinj : Function.Injective (fun i => (betaCompactification ℕ isTychonoff_nat).c (φ i)) :=
    (betaCompactification ℕ isTychonoff_nat).isEmbedding.injective.comp hφ.injective
  exact not_exists_injective_tendsto_stoneCech_nat
    ⟨fun i => (betaCompactification ℕ isTychonoff_nat).c (φ i), a, hinj, hlim⟩

/-- Engelking 3.10.38, direct argument: the sequence `1, 2, …` of points of `βℕ` (the images under the
embedding `c` of the natural numbers) has no convergent subsequence. Here the sequence is indexed from
`0` as `n ↦ c n`, and a subsequence is `i ↦ c (k i)` for a strictly increasing `k`. -/
theorem not_exists_tendsto_subsequence_betaN :
    ∀ k : ℕ → ℕ, StrictMono k →
      ¬ ∃ p : (betaCompactification ℕ isTychonoff_nat).Y,
        Filter.Tendsto (fun i => (betaCompactification ℕ isTychonoff_nat).c (k i)) Filter.atTop (𝓝 p) := by
  rintro k hk ⟨p, hp⟩
  have hdisj := disjoint_closure_image_aux (k '' {i | Even i}) (k '' {i | Odd i})
    (by
      rw [Set.disjoint_left]
      rintro n ⟨i, hi, rfl⟩ ⟨j, hj, hij⟩
      have : i = j := hk.injective hij.symm
      subst this
      exact (Nat.not_even_iff_odd.2 hj) hi)
  have h2 : StrictMono (fun i : ℕ => 2 * i) := fun a b h => by
    show 2 * a < 2 * b
    omega
  have h2' : StrictMono (fun i : ℕ => 2 * i + 1) := fun a b h => by
    show 2 * a + 1 < 2 * b + 1
    omega
  have hE : Filter.Tendsto (fun i : ℕ => (betaCompactification ℕ isTychonoff_nat).c (k (2 * i)))
      Filter.atTop (𝓝 p) := hp.comp h2.tendsto_atTop
  have hO : Filter.Tendsto (fun i : ℕ => (betaCompactification ℕ isTychonoff_nat).c (k (2 * i + 1)))
      Filter.atTop (𝓝 p) := hp.comp h2'.tendsto_atTop
  have hpE : p ∈ closure ((betaCompactification ℕ isTychonoff_nat).c '' (k '' {i | Even i})) :=
    mem_closure_of_tendsto hE
      (Filter.Eventually.of_forall fun i => ⟨k (2 * i), ⟨2 * i, even_two_mul i, rfl⟩, rfl⟩)
  have hpO : p ∈ closure ((betaCompactification ℕ isTychonoff_nat).c '' (k '' {i | Odd i})) :=
    mem_closure_of_tendsto hO
      (Filter.Eventually.of_forall fun i => ⟨k (2 * i + 1), ⟨2 * i + 1, odd_two_mul_add_one i, rfl⟩, rfl⟩)
  exact Set.disjoint_left.1 hdisj hpE hpO

/-- Engelking 3.10.38, the step used in the direct argument: for a strictly increasing `k`, the sets
`A = {k₁, k₃, k₅, …}` and `B = {k₂, k₄, k₆, …}` (positions taken from the index parity) have disjoint
closures in `βℕ`. -/
theorem disjoint_closures_even_odd_betaN :
    ∀ k : ℕ → ℕ, StrictMono k →
      Disjoint
        (closure ((betaCompactification ℕ isTychonoff_nat).c '' (k '' {i | Even i})))
        (closure ((betaCompactification ℕ isTychonoff_nat).c '' (k '' {i | Odd i}))) := by
  intro k hk
  refine disjoint_closure_image_aux _ _ ?_
  rw [Set.disjoint_left]
  rintro n ⟨i, hi, rfl⟩ ⟨j, hj, hij⟩
  have : i = j := hk.injective hij.symm
  subst this
  exact (Nat.not_even_iff_odd.2 hj) hi

/-- Engelking 3.10.38, Example 3.6.20 as used here: the Čech–Stone compactification `βℕ` admits a
topological embedding into the Cantor cube `D^𝔠`. -/
theorem exists_isEmbedding_betaN_cantorCube :
    ∃ e : (betaCompactification ℕ isTychonoff_nat).Y → CantorCube (Cardinal.continuum.{0}),
      IsEmbedding e := by
  obtain ⟨E⟩ : Nonempty (Cardinal.continuum.{0}.out ≃ Set ℕ) := Cardinal.eq.1 (by simp)
  exact ⟨betaEmb E, betaEmb_isEmbedding E⟩

/-- Engelking 3.10.38, the two-point discrete space `D` is sequentially compact (a finite Hausdorff
space in which every sequence has a constant subsequence). -/
theorem isSequentiallyCompactSpace_twoPoint : IsSequentiallyCompactSpace TwoPoint := by
  have : Finite TwoPoint := inferInstanceAs (Finite Bool)
  exact ⟨inferInstance, inferInstance⟩

/-- Engelking 3.10.38, the Cantor cube `D^𝔠` is not sequentially compact. This follows from the
embedding of `βℕ` into `D^𝔠` and Theorem 3.10.33 (closed subspaces of sequentially compact spaces). -/
theorem not_isSequentiallyCompactSpace_cantorCube :
    ¬ IsSequentiallyCompactSpace (CantorCube (Cardinal.continuum.{0})) := by
  rintro hcc
  obtain ⟨e, he⟩ := exists_isEmbedding_betaN_cantorCube
  have hcl : IsClosed (Set.range e) := (isCompact_range he.continuous).isClosed
  have : SeqCompactSpace (CantorCube (Cardinal.continuum.{0})) := hcc.2
  exact not_isSequentiallyCompactSpace_betaN ⟨he.t2Space, seqCompact_of_embedding_range e he hcl⟩

/-- Engelking 3.10.38, the countability assumption in Theorem 3.10.35 cannot be dropped: there is an
uncountable family of sequentially compact spaces whose Cartesian product is not sequentially compact. -/
theorem exists_uncountable_product_not_isSequentiallyCompactSpace :
    ∃ (I : Type) (_ : ¬ Countable I) (X : I → Type) (_ : ∀ i, TopologicalSpace (X i)),
      (∀ i, IsSequentiallyCompactSpace (X i)) ∧ ¬ IsSequentiallyCompactSpace (∀ i, X i) := by
  have hnc : ¬ Countable Cardinal.continuum.{0}.out := by
    intro hc
    have h1 := Cardinal.mk_le_aleph0_iff.2 hc
    rw [Cardinal.mk_out] at h1
    exact absurd h1 (not_le.2 Cardinal.aleph0_lt_continuum)
  exact ⟨Cardinal.continuum.{0}.out, hnc, fun _ => TwoPoint, fun _ => inferInstance,
    fun _ => isSequentiallyCompactSpace_twoPoint, not_isSequentiallyCompactSpace_cantorCube⟩

/-! ### Finite restriction systems (auxiliary, private) -/

open scoped Classical in
/-- The bonding map of the restriction system on finite sets: restrict a point of `∏_{s∈σ} D` to the
coordinates in `ρ`, with the value `false` on coordinates outside `σ` (only used when `ρ ≰ σ`). -/
private noncomputable def finBond {α : Type} (σ ρ : Finset α) (x : ↥σ → TwoPoint) : ↥ρ → TwoPoint :=
  fun s => if h : s.1 ∈ σ then x ⟨s.1, h⟩ else ofBool false

private lemma finBond_apply {α : Type} (σ ρ : Finset α) (x : ↥σ → TwoPoint) (s : ↥ρ) (hs : s.1 ∈ σ) :
    finBond σ ρ x s = x ⟨s.1, hs⟩ := by
  simp [finBond, hs]

open scoped Classical in
/-- The inverse system of finite restrictions of `D^α` (Engelking 2.5.3 in the form used here). -/
private noncomputable def finSystem (α : Type) :
    InverseSystem (Finset α) (fun σ : Finset α => ↥σ → TwoPoint) where
  bond := finBond
  continuous_bond σ ρ h := by
    refine continuous_pi fun s => ?_
    have hfun : (fun x : ↥σ → TwoPoint => finBond σ ρ x s) = fun x => x ⟨s.1, h s.2⟩ :=
      funext fun x => finBond_apply σ ρ x s (h s.2)
    rw [hfun]
    exact continuous_apply _
  bond_comp σ ρ τ hτρ hρσ := funext fun x => funext fun s => by
    rw [Function.comp_apply, finBond_apply ρ τ _ s (hτρ s.2),
      finBond_apply σ ρ x ⟨s.1, hτρ s.2⟩ (hρσ (hτρ s.2)), finBond_apply σ τ x s (hρσ (hτρ s.2))]
  bond_self σ := funext fun x => funext fun s => finBond_apply σ σ x s s.2
  directed σ ρ := ⟨σ ∪ ρ, Finset.subset_union_left, Finset.subset_union_right⟩

/-- The limit of the finite restriction system is homeomorphic to the product `D^α`, by evaluating a
thread at the singletons (Engelking 2.5.3). -/
private noncomputable def finLimitHomeo (α : Type) : (finSystem α).Limit ≃ₜ (α → TwoPoint) where
  toFun x := fun a => x.1 {a} ⟨a, Finset.mem_singleton_self a⟩
  invFun y := ⟨fun σ t => y t.1, fun σ ρ h => funext fun t =>
    finBond_apply σ ρ (fun t' => y t'.1) t (h t.2)⟩
  left_inv x := by
    apply Subtype.ext
    funext σ t
    have hsub : ({t.1} : Finset α) ≤ σ := Finset.singleton_subset_iff.2 t.2
    have h1 : (finSystem α).bond σ {t.1} (x.1 σ) ⟨t.1, Finset.mem_singleton_self _⟩ =
        x.1 {t.1} ⟨t.1, Finset.mem_singleton_self _⟩ :=
      congrFun (x.2 σ {t.1} hsub) _
    have h2 : finBond σ {t.1} (x.1 σ) ⟨t.1, Finset.mem_singleton_self _⟩ = x.1 σ ⟨t.1, t.2⟩ :=
      finBond_apply σ {t.1} (x.1 σ) _ t.2
    exact (h2.symm.trans h1).symm
  right_inv _ := rfl
  continuous_toFun :=
    continuous_pi fun a => (continuous_apply _).comp ((continuous_apply _).comp continuous_subtype_val)
  continuous_invFun :=
    Continuous.subtype_mk (continuous_pi fun σ => continuous_pi fun t => continuous_apply t.1) _

/-- Engelking 3.10.38, the limit of an inverse system of sequentially compact spaces need not be
sequentially compact. -/
theorem exists_inverseSystem_limit_not_isSequentiallyCompactSpace :
    ∃ (Idx : Type) (_ : Preorder Idx) (X : Idx → Type) (_ : ∀ σ, TopologicalSpace (X σ))
      (S : InverseSystem Idx X),
      (∀ σ, IsSequentiallyCompactSpace (X σ)) ∧ ¬ IsSequentiallyCompactSpace S.Limit := by
  have : Finite TwoPoint := inferInstanceAs (Finite Bool)
  refine ⟨Finset Cardinal.continuum.{0}.out, inferInstance, fun σ => ↥σ → TwoPoint,
    fun σ => inferInstance, finSystem Cardinal.continuum.{0}.out,
    fun σ => ⟨inferInstance, inferInstance⟩, ?_⟩
  intro h
  have hsc : SeqCompactSpace (finSystem Cardinal.continuum.{0}.out).Limit := h.2
  have hC : SeqCompactSpace (Cardinal.continuum.{0}.out → TwoPoint) :=
    seqCompact_of_surj (finLimitHomeo Cardinal.continuum.{0}.out)
      (finLimitHomeo Cardinal.continuum.{0}.out).continuous
      (finLimitHomeo Cardinal.continuum.{0}.out).surjective
  exact not_isSequentiallyCompactSpace_cantorCube ⟨inferInstance, hC⟩

/-- Engelking 3.10.38, the limit of an inverse sequence of sequentially compact spaces is sequentially
compact. This follows from Theorems 3.10.33 and 3.10.35. -/
theorem isSequentiallyCompactSpace_limit_of_inverseSequence {X : ℕ+ → Type u}
    [∀ i, TopologicalSpace (X i)] (S : InverseSequence X)
    (hX : ∀ i, IsSequentiallyCompactSpace (X i)) :
    IsSequentiallyCompactSpace S.Limit := by
  let e : ℕ ≃ ℕ+ := Equiv.pnatEquivNat.symm
  have hZ : IsSequentiallyCompactSpace (∀ n, X (e n)) :=
    isSequentiallyCompactSpace_pi_countable (fun n => hX (e n))
  have hP : IsSequentiallyCompactSpace (∀ j, X j) :=
    seqCompact_transfer_homeo (Homeomorph.piCongrLeft (Y := X) e) hZ
  have hM : IsClosed {x : ∀ j, X j | S.IsThread x} := by
    have hset : {x : ∀ j, X j | S.IsThread x} =
        ⋂ σ, ⋂ ρ, ⋂ (_ : ρ ≤ σ), {x : ∀ j, X j | S.bond σ ρ (x σ) = x ρ} := by
      ext x
      simp [InverseSystem.IsThread]
    rw [hset]
    refine isClosed_iInter fun σ => isClosed_iInter fun ρ => isClosed_iInter fun h => ?_
    have := (hX ρ).1
    exact isClosed_eq ((S.continuous_bond σ ρ h).comp (continuous_apply σ)) (continuous_apply ρ)
  exact isSequentiallyCompactSpace_of_isClosed hP _ hM

end Engelking
