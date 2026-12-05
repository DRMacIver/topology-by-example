import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_3.I3_3_24
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.8.D.lindelof-not-k-space (helper, LOCAL DEF): the natural numbers with their
discrete topology are a Tychonoff space, so the Čech–Stone compactification of `ℕ` is available. -/
theorem isTychonoff_nat : IsTychonoff ℕ :=
  isTychonoff_iff.2 ⟨inferInstance, inferInstance⟩

/-- Local shorthand for the Čech–Stone compactification of `ℕ`. -/
local notation "KN" => betaCompactification ℕ isTychonoff_nat

open scoped Classical in
/-- Every subset of `ℕ` is the pullback of a continuous `Bool`-valued function on `βℕ` through
the embedding `c`. -/
private theorem bool_extension (D : Set ℕ) :
    ∃ g : (KN).Y → Bool, Continuous g ∧ ∀ m : ℕ, g ((KN).c m) = decide (m ∈ D) := by
  have hf : Continuous (fun m : ℕ => decide (m ∈ D)) := continuous_of_discreteTopology
  exact ⟨stoneCechExtend hf, continuous_stoneCechExtend hf,
    fun m => congrFun (stoneCechExtend_extends hf) m⟩

/-- A point `c n` of `ℕ` is isolated in `βℕ`, so it is never an accumulation point. -/
private theorem not_accPt_c (n : ℕ) (D : Set ℕ) : ¬ AccPt ((KN).c n) (Filter.principal ((KN).c '' D)) := by
  intro hacc
  obtain ⟨g, hg, hgc⟩ := bool_extension ({n} : Set ℕ)
  have hU : g ⁻¹' {true} ∈ 𝓝 ((KN).c n) :=
    (hg.isOpen_preimage _ (isOpen_discrete _)).mem_nhds (by simp [hgc])
  obtain ⟨z, ⟨hzU, m, hm, rfl⟩, hz⟩ := accPt_iff_nhds.1 hacc _ hU
  have hgm : g ((KN).c m) = true := hzU
  rw [hgc] at hgm
  have hmn : m = n := by simpa using hgm
  exact hz (by rw [hmn])

/-- If `x` is a point of `βℕ` and `K` a compact set in `ℕ ∪ {x}` (inside `βℕ`), then every
infinite `D ⊆ ℕ` with `c '' D ⊆ K` has `x` in the closure of `c '' D`. -/
private theorem mem_closure_of_infinite (x : (KN).Y) (K : Set (KN).Y) (hK : IsCompact K)
    (hKsub : K ⊆ Set.range (KN).c ∪ {x}) (D : Set ℕ) (hD : D.Infinite)
    (hDK : (KN).c '' D ⊆ K) : x ∈ closure ((KN).c '' D) := by
  have hinf : ((KN).c '' D).Infinite :=
    Set.Infinite.image (KN).isEmbedding.injective.injOn hD
  obtain ⟨y, hyK, hy⟩ := hinf.exists_accPt_of_subset_isCompact hK hDK
  rcases hKsub hyK with ⟨n, rfl⟩ | hyx
  · exact absurd hy (not_accPt_c n D)
  · rw [Set.mem_singleton_iff.1 hyx] at hy
    exact mem_closure_iff_nhds.2 fun U hU => by
      obtain ⟨z, hz, _⟩ := accPt_iff_nhds.1 hy U hU
      exact ⟨z, hz⟩

/-- Two disjoint subsets of `ℕ` have disjoint closures in `βℕ`. -/
private theorem not_mem_closure_of_disjoint (x : (KN).Y) (D E : Set ℕ) (hDE : Disjoint D E)
    (hD : x ∈ closure ((KN).c '' D)) (hE : x ∈ closure ((KN).c '' E)) : False := by
  obtain ⟨g, hg, hgc⟩ := bool_extension D
  have ht1 : MapsTo g ((KN).c '' D) {true} := by
    rintro _ ⟨m, hm, rfl⟩
    simp [hgc, hm]
  have ht2 : MapsTo g ((KN).c '' E) {false} := by
    rintro _ ⟨m, hm, rfl⟩
    have hmD : m ∉ D := fun h => Set.disjoint_left.1 hDE h hm
    simp [hgc, hmD]
  have h1 := map_mem_closure hg hD ht1
  have h2 := map_mem_closure hg hE ht2
  rw [(Set.finite_singleton (true : Bool)).isClosed.closure_eq] at h1
  rw [(Set.finite_singleton (false : Bool)).isClosed.closure_eq] at h2
  simp only [Set.mem_singleton_iff] at h1 h2
  rw [h1] at h2
  exact absurd h2 (by decide)

/-- The compact subsets of `ℕ ∪ {x}` meet `ℕ` in finite sets. -/
private theorem finite_preimage_of_compact (x : (KN).Y) (K : Set (KN).Y) (hK : IsCompact K)
    (hKsub : K ⊆ Set.range (KN).c ∪ {x}) : {m : ℕ | (KN).c m ∈ K}.Finite := by
  by_contra hinf
  have hC : {m : ℕ | (KN).c m ∈ K}.Infinite := hinf
  obtain ⟨e⟩ : Nonempty (ℕ ↪ {m : ℕ | (KN).c m ∈ K}) := ⟨hC.natEmbedding _⟩
  have hinj : ∀ a b : ℕ, (e a : ℕ) = e b → a = b := fun a b h => e.injective (Subtype.ext h)
  have hD : (Set.range (fun j : ℕ => (e (2 * j) : ℕ))).Infinite :=
    Set.infinite_range_of_injective (fun a b h => by
      have h' := hinj _ _ h
      omega)
  have hE : (Set.range (fun j : ℕ => (e (2 * j + 1) : ℕ))).Infinite :=
    Set.infinite_range_of_injective (fun a b h => by
      have h' := hinj _ _ h
      omega)
  have hDE : Disjoint (Set.range (fun j : ℕ => (e (2 * j) : ℕ)))
      (Set.range (fun j : ℕ => (e (2 * j + 1) : ℕ))) := by
    rw [Set.disjoint_left]
    rintro _ ⟨i, rfl⟩ ⟨j, hj⟩
    have h' := hinj _ _ hj
    omega
  have hsub1 : (KN).c '' Set.range (fun j : ℕ => (e (2 * j) : ℕ)) ⊆ K := by
    rintro _ ⟨_, ⟨i, rfl⟩, rfl⟩
    exact (e (2 * i)).2
  have hsub2 : (KN).c '' Set.range (fun j : ℕ => (e (2 * j + 1) : ℕ)) ⊆ K := by
    rintro _ ⟨_, ⟨i, rfl⟩, rfl⟩
    exact (e (2 * i + 1)).2
  exact not_mem_closure_of_disjoint x _ _ hDE
    (mem_closure_of_infinite x K hK hKsub _ hD hsub1)
    (mem_closure_of_infinite x K hK hKsub _ hE hsub2)

/-- The subspace `ℕ ∪ {x}` of `βℕ` meets every compact set in finitely many points of `ℕ`. -/
private theorem finite_A0 (x : (KN).Y) (K : Set ↥(Set.range (KN).c ∪ {x})) (hK : IsCompact K) :
    (Subtype.val ⁻¹' Set.range (KN).c ∩ K).Finite := by
  have hKc : IsCompact (Subtype.val '' K) := hK.image continuous_subtype_val
  have hfin := finite_preimage_of_compact x (Subtype.val '' K) hKc
    (by rintro _ ⟨w, _, rfl⟩; exact w.2)
  refine Set.Finite.of_finite_image (f := Subtype.val) ?_ Subtype.val_injective.injOn
  refine (hfin.image (KN).c).subset ?_
  rintro _ ⟨w, ⟨hw1, hw2⟩, rfl⟩
  obtain ⟨m, hm⟩ := hw1
  refine ⟨m, ?_, hm⟩
  show (KN).c m ∈ Subtype.val '' K
  rw [hm]
  exact ⟨w, hw2, rfl⟩

/-- The set of points of `ℕ` inside `ℕ ∪ {x}` is not closed there, since `x` is in its closure. -/
private theorem not_isClosed_A0 (x : (KN).Y) (hx : x ∉ Set.range (KN).c) :
    ¬ IsClosed (Subtype.val ⁻¹' Set.range (KN).c : Set ↥(Set.range (KN).c ∪ {x})) := by
  intro hcl
  have hxS : x ∈ Set.range (KN).c ∪ {x} := Or.inr rfl
  have hmem : (⟨x, hxS⟩ : ↥(Set.range (KN).c ∪ {x})) ∈
      closure (Subtype.val ⁻¹' Set.range (KN).c : Set ↥(Set.range (KN).c ∪ {x})) := by
    rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image, Subtype.image_preimage_coe,
      Set.inter_eq_right.2 Set.subset_union_left, (KN).dense.closure_range]
    exact Set.mem_univ _
  rw [hcl.closure_eq] at hmem
  exact hx hmem

/-- A general criterion: a Hausdorff space `W` with a non-closed set `A` meeting compact sets in
finite sets is not a `k`-space. -/
private theorem not_isKSpace_of_compact_finite {W : Type u} [TopologicalSpace W] [T2Space W]
    (A : Set W) (hA : ¬ IsClosed A) (hfin : ∀ K : Set W, IsCompact K → (A ∩ K).Finite) :
    ¬ IsKSpace W := by
  intro hk
  obtain ⟨_, Y, _, f, hloc, hf⟩ := hk
  obtain ⟨hfc, hfq⟩ := isQuotientMapping_iff.1 hf
  have hA' : ¬ IsClosed (f ⁻¹' A) := fun h => hA (hfq.isClosed_preimage.1 h)
  obtain ⟨y, hy1, hy2⟩ : ∃ y, y ∈ closure (f ⁻¹' A) ∧ y ∉ f ⁻¹' A := by
    by_contra h
    exact hA' (isClosed_of_closure_subset fun y hy => by_contra fun hy' => h ⟨y, hy, hy'⟩)
  obtain ⟨K, hK, hKn⟩ : ∃ K : Set Y, IsCompact K ∧ K ∈ 𝓝 y := by
    obtain ⟨U, hUn, hUc⟩ := hloc y
    exact ⟨closure U, isCompact_iff_compactSpace.2 (isCompactSpace_iff.1 hUc).2,
      Filter.mem_of_superset (hUn.mem_nhds) subset_closure⟩
  have hsub : f ⁻¹' A ∩ K ⊆ f ⁻¹' (A ∩ f '' K) := fun z hz =>
    ⟨hz.1, Set.mem_image_of_mem f hz.2⟩
  have hT : (A ∩ f '' K).Finite := hfin _ (hK.image hfc)
  have hTc : IsClosed (f ⁻¹' (A ∩ f '' K)) := hT.isClosed.preimage hfc
  have hy3 : y ∈ closure (f ⁻¹' A ∩ K) := by
    rw [mem_closure_iff_nhds]
    intro t ht
    obtain ⟨z, hz1, hz2⟩ := mem_closure_iff_nhds.1 hy1 (t ∩ K) (Filter.inter_mem ht hKn)
    exact ⟨z, hz1.1, hz2, hz1.2⟩
  have hyT : f y ∈ A ∩ f '' K := closure_minimal hsub hTc hy3
  exact hy2 hyT.1

/-- The subspace `ℕ ∪ {x}` of `βℕ` is countable, hence Lindelöf (ℕ ∪ {x} is regular). -/
private theorem countable_range_union (x : (KN).Y) : (Set.range (KN).c ∪ {x}).Countable :=
  (Set.countable_range _).union (Set.countable_singleton x)

private theorem isLindelofSpace_S (x : (KN).Y) :
    IsLindelofSpace ↥(Set.range (KN).c ∪ {x}) := by
  have : Countable ↥(Set.range (KN).c ∪ {x}) := (countable_range_union x).to_subtype
  exact isLindelofSpace_iff_mathlib.2
    ⟨inferInstance, isLindelof_univ_iff.1 Set.countable_univ.isLindelof⟩

private theorem isLindelofSpace_ULift_S (x : (KN).Y) :
    IsLindelofSpace (ULift.{u} ↥(Set.range (KN).c ∪ {x})) := by
  have : Countable ↥(Set.range (KN).c ∪ {x}) := (countable_range_union x).to_subtype
  exact isLindelofSpace_iff_mathlib.2
    ⟨inferInstance, isLindelof_univ_iff.1 Set.countable_univ.isLindelof⟩

private theorem not_isKSpace_S (x : (KN).Y) (hx : x ∉ Set.range (KN).c) :
    ¬ IsKSpace ↥(Set.range (KN).c ∪ {x}) :=
  not_isKSpace_of_compact_finite _ (not_isClosed_A0 x hx) (fun K hK => finite_A0 x K hK)

private theorem not_isKSpace_ULift_S (x : (KN).Y) (hx : x ∉ Set.range (KN).c) :
    ¬ IsKSpace (ULift.{u} ↥(Set.range (KN).c ∪ {x})) := by
  let h : ULift.{u} ↥(Set.range (KN).c ∪ {x}) ≃ₜ ↥(Set.range (KN).c ∪ {x}) := Homeomorph.ulift
  apply not_isKSpace_of_compact_finite (h ⁻¹' (Subtype.val ⁻¹' Set.range (KN).c))
  · intro hcl
    exact not_isClosed_A0 x hx (h.isClosed_preimage.1 hcl)
  · intro K hK
    have hfin := finite_A0 x (h '' K) (hK.image h.continuous)
    refine Set.Finite.subset (Set.Finite.preimage h.injective.injOn hfin) ?_
    rintro w ⟨hw1, hw2⟩
    exact ⟨hw1, ⟨w, hw2, rfl⟩⟩

/-- Engelking 3.8.D.lindelof-not-k-space: there exist Lindelöf spaces which are not `k`-spaces.
The book obtains these from a countable regular space that is not a `k`-space (3.3.24), since
every countable regular space is Lindelöf. -/
theorem exists_isLindelofSpace_not_isKSpace :
    ∃ (X : Type u) (_ : TopologicalSpace X), IsLindelofSpace X ∧ ¬ IsKSpace X := by
  have hex : ∃ x : (KN).Y, x ∉ Set.range (KN).c := by
    by_contra h
    have hcu : IsCompact (Set.univ : Set ℕ) := by
      rw [IsInducing.isCompact_iff (KN).isEmbedding.isInducing, Set.image_univ,
        Set.eq_univ_of_forall fun y => by_contra fun hy => h ⟨y, hy⟩]
      exact isCompact_univ
    exact Set.infinite_univ (isCompact_iff_finite.1 hcu)
  obtain ⟨x, hx⟩ := hex
  exact ⟨ULift.{u} ↥(Set.range (KN).c ∪ {x}), inferInstance,
    isLindelofSpace_ULift_S x, not_isKSpace_ULift_S x hx⟩

/-- Engelking 3.8.D.lindelof-not-k-space: the subspace `ℕ ∪ {x}` of `βℕ`, for any point `x` of
`βℕ \ ℕ`, is a Lindelöf space. Here `ℕ` is identified with its image under the embedding
`ℕ → βℕ`. -/
theorem isLindelofSpace_range_union_singleton
    (x : (betaCompactification ℕ isTychonoff_nat).Y)
    (hx : x ∉ Set.range (betaCompactification ℕ isTychonoff_nat).c) :
    IsLindelofSpace ↥(Set.range (betaCompactification ℕ isTychonoff_nat).c ∪ {x}) := by
  exact (fun _ => isLindelofSpace_S x) hx

/-- Engelking 3.8.D.lindelof-not-k-space: the subspace `ℕ ∪ {x}` of `βℕ`, for any point `x` of
`βℕ \ ℕ`, is not a `k`-space. -/
theorem not_isKSpace_range_union_singleton
    (x : (betaCompactification ℕ isTychonoff_nat).Y)
    (hx : x ∉ Set.range (betaCompactification ℕ isTychonoff_nat).c) :
    ¬ IsKSpace ↥(Set.range (betaCompactification ℕ isTychonoff_nat).c ∪ {x}) := by
  exact not_isKSpace_S x hx

end Engelking
