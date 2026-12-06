import Engelking.Glossary.Ch5
import Engelking.Ch2.S2_4.I2_4_12
import Engelking.Ch3.S3_10.I3_10_14
import Engelking.Ch3.S3_1.I3_1_27_a
import Engelking.Ch5.S5_1.I5_1_21
import Engelking.Ch5.S5_1.I5_1_38
open Set Topology
namespace Engelking

/-! Helpers. `W₀` is dense in `W`: every nonempty open set of `W` contains a point of `W₀`.
The argument is copied from the book's density remark for `W₀ ⊆ W` (3.1.27). -/

private lemma i5140_lt_iff {x y : OrdinalW} : x < y ↔ x.1 < y.1 := Iff.rfl

private lemma i5140_le_iff {x y : OrdinalW} : x ≤ y ↔ x.1 ≤ y.1 := Iff.rfl

/-- If `c ≠ 0` lies in an open set `O`, then some `y < c` satisfies `(y, c] ⊆ O`. -/
private lemma i5140_exists_Ioc_subset {c : OrdinalW} (hc : c ≠ ordinalWZero) {O : Set OrdinalW}
    (hO : IsOpen O) (hcO : c ∈ O) :
    ∃ y : OrdinalW, y < c ∧ {z : OrdinalW | y < z ∧ z ≤ c} ⊆ O := by
  obtain ⟨V, hVB, hcV, hVO⟩ :=
    (isBase_iff_forall_isNbhd.1 ordinalWBase_isBase).2 c O (show IsOpen O ∧ c ∈ O from ⟨hO, hcO⟩)
  rcases hVB with ⟨y, x, hyx, hV⟩ | hV
  · rw [hV] at hcV hVO
    obtain ⟨hyc, hcx⟩ := hcV
    exact ⟨y, hyc, fun z hz => hVO ⟨hz.1, hz.2.trans hcx⟩⟩
  · rw [Set.mem_singleton_iff] at hV
    rw [hV, Set.mem_singleton_iff] at hcV
    exact absurd hcV hc

private lemma i5140_ow0_dense : Dense (ordinalW0 : Set OrdinalW) := by
  rw [dense_iff_inter_open]
  rintro U hU ⟨c, hcU⟩
  by_cases h : c.1 = Ordinal.omega 1
  · have hc0 : c ≠ ordinalWZero := by
      intro h0
      have h1 := congrArg Subtype.val h0
      exact (Ordinal.omega_pos 1).ne' (h.symm.trans h1)
    obtain ⟨y, hyc, hsub⟩ := i5140_exists_Ioc_subset hc0 hU hcU
    have hyω : y.1 < Ordinal.omega 1 := by
      have := i5140_lt_iff.1 hyc
      rwa [h] at this
    have hzlt : Order.succ y.1 < Ordinal.omega 1 := (Cardinal.isSuccLimit_omega 1).succ_lt hyω
    refine ⟨⟨Order.succ y.1, Set.mem_Iic.2 hzlt.le⟩, hsub ⟨?_, ?_⟩, ne_of_lt hzlt⟩
    · exact i5140_lt_iff.2 (Order.lt_succ _)
    · refine i5140_le_iff.2 ?_
      show Order.succ y.1 ≤ c.1
      rw [h]
      exact hzlt.le
  · exact ⟨c, hcU, h⟩

/-- The compactification `W` of `W₀`, given by the inclusion. -/
private noncomputable def i5140_compactification : Compactification ↥ordinalW0 where
  Y := OrdinalW
  c := Subtype.val
  isEmbedding := Topology.IsEmbedding.subtypeVal
  t2 := (Engelking.isCompactSpace_iff.1 ordinalW_isCompactSpace).1
  compact := (Engelking.isCompactSpace_iff.1 ordinalW_isCompactSpace).2
  dense := by
    rw [DenseRange, Subtype.range_val]
    exact i5140_ow0_dense

/-- `W₀` is Tychonoff, since it is normal and `T₁`. -/
private lemma i5140_ow0_isTychonoff : IsTychonoff ↥ordinalW0 := by
  have _h4 : T4Space ↥ordinalW0 := isNormalSpace_iff_t4Space.1 ordinalW0_isNormal
  exact isTychonoff_iff.2 ⟨inferInstance, inferInstance⟩

/-- Engelking 5.1.40. The ordinal space `W` is a compactification of `W₀`: `W` is compact and
`W₀` is a dense subspace of it. -/
theorem ordinalW_isCompactSpace_and_ordinalW0_dense :
    IsCompactSpace OrdinalW ∧ Dense (ordinalW0 : Set OrdinalW) :=
  ⟨ordinalW_isCompactSpace, i5140_ow0_dense⟩

/-- Engelking 5.1.40. The product `W₀ × W` is countably compact (the book cites Corollary 3.10.14). -/
theorem ordinalW0_prod_ordinalW_isCountablyCompactSpace :
    IsCountablyCompactSpace (↥ordinalW0 × OrdinalW) :=
  isCountablyCompactSpace_prod_of_isCountablyCompactSpace_isCompactSpace
    ordinalW0_isCountablyCompact ordinalW_isCompactSpace

/-- Engelking 5.1.40. The product `W₀ × W` is not normal. -/
theorem ordinalW0_prod_ordinalW_not_isNormalSpace :
    ¬ IsNormalSpace (↥ordinalW0 × OrdinalW) := by
  intro hN
  have htfae := tfae_isParacompact_isNormalSpace_prod_compactification i5140_ow0_isTychonoff
  have h14 : IsParacompact ↥ordinalW0 ↔
      ∃ K : Compactification ↥ordinalW0, IsNormalSpace (↥ordinalW0 × K.Y) := htfae.out 1 4
  exact ordinalW0_not_isParacompact (h14.2 ⟨i5140_compactification, hN⟩)

/-! Helpers for the quotient `X/A` (identifying a set `A` to a point) and for the sequential
compactness of `W₀ × W`. The space `W₀ × W` is sequentially compact: every sequence has a monotone
subsequence in each coordinate, and a nondecreasing sequence converges to its supremum. -/

open Filter

private lemma i5140_isQuot {X : Type*} [TopologicalSpace X] (A : Set X) :
    Topology.IsQuotientMap (Quotient.mk (collapseSetoid A)) :=
  isQuotientMap_quotient_mk'

private lemma i5140_quot_cont {X : Type*} [TopologicalSpace X] (A : Set X) :
    Continuous (Quotient.mk (collapseSetoid A)) :=
  continuous_quotient_mk'

private lemma i5140_mk_eq_iff {X : Type*} {A : Set X} {x y : X} :
    Quotient.mk (collapseSetoid A) x = Quotient.mk (collapseSetoid A) y ↔
      x = y ∨ (x ∈ A ∧ y ∈ A) :=
  ⟨fun h => collapseSetoid_rel.1 (Quotient.exact h),
    fun h => Quotient.sound (collapseSetoid_rel.2 h)⟩

private lemma i5140_isOpen_image {X : Type*} [TopologicalSpace X] {A U : Set X} (hU : IsOpen U)
    (h : A ⊆ U ∨ Disjoint U A) : IsOpen (Quotient.mk (collapseSetoid A) '' U) := by
  refine (i5140_isQuot A).isOpen_preimage.1 ?_
  have hpre : Quotient.mk (collapseSetoid A) ⁻¹' (Quotient.mk (collapseSetoid A) '' U) = U := by
    ext z
    constructor
    · rintro ⟨u, hu, huz⟩
      rcases i5140_mk_eq_iff.1 huz with rfl | ⟨huA, hzA⟩
      · exact hu
      · rcases h with hAU | hdis
        · exact hAU hzA
        · exact absurd huA (Set.disjoint_left.1 hdis hu)
    · intro hz
      exact ⟨z, hz, rfl⟩
  rw [hpre]
  exact hU

private lemma i5140_disjoint_image {X : Type*} {A U V : Set X} (hUV : Disjoint U V)
    (h : ∀ u ∈ U, ∀ v ∈ V, u ∈ A → v ∈ A → False) :
    Disjoint (Quotient.mk (collapseSetoid A) '' U) (Quotient.mk (collapseSetoid A) '' V) := by
  rw [Set.disjoint_left]
  rintro _ ⟨u, hu, rfl⟩ ⟨v, hv, huv⟩
  rcases i5140_mk_eq_iff.1 huv with rfl | ⟨hvA, huA⟩
  · exact Set.disjoint_left.1 hUV hu hv
  · exact h u hu v hv huA hvA

private lemma i5140_sep_point {X : Type*} [TopologicalSpace X] [RegularSpace X] {F : Set X}
    {a : X} (hF : IsClosed F) (ha : a ∉ F) :
    ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ a ∈ U ∧ F ⊆ V ∧ Disjoint U V := by
  obtain ⟨s, hs, t, ht, hdisj⟩ := Filter.disjoint_iff.1 (RegularSpace.regular hF ha)
  obtain ⟨U0, hU0t, hU0o, ha0⟩ := mem_nhds_iff.1 ht
  exact ⟨U0, interior s, hU0o, isOpen_interior, ha0, subset_interior_iff_mem_nhdsSet.2 hs,
    Disjoint.mono hU0t interior_subset hdisj.symm⟩

private lemma i5140_key {X : Type*} [TopologicalSpace X] [T3Space X] {A : Set X}
    (hA : IsClosed A) {y : X} (hy : y ∉ A) :
    ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ A ⊆ U ∧ y ∈ V ∧ Disjoint U V := by
  obtain ⟨W1, W2, hW1, hW2, hyW1, hAW2, hdis⟩ := i5140_sep_point hA hy
  exact ⟨W2, W1, hW2, hW1, hAW2, hyW1, hdis.symm⟩

private lemma i5140_t2_mixed {X : Type*} [TopologicalSpace X] [T3Space X] {A : Set X}
    (hA : IsClosed A) {x y : X} (hx : x ∈ A) (hy : y ∉ A) :
    ∃ u v : Set (collapseSpace A), IsOpen u ∧ IsOpen v ∧
      Quotient.mk (collapseSetoid A) x ∈ u ∧ Quotient.mk (collapseSetoid A) y ∈ v ∧
        Disjoint u v := by
  obtain ⟨U, V, hU, hV, hAU, hyV, hUV⟩ := i5140_key hA hy
  have hVA : Disjoint V A := Disjoint.mono_right hAU hUV.symm
  exact ⟨Quotient.mk (collapseSetoid A) '' U, Quotient.mk (collapseSetoid A) '' V,
    i5140_isOpen_image hU (Or.inl hAU), i5140_isOpen_image hV (Or.inr hVA),
    Set.mem_image_of_mem _ (hAU hx), Set.mem_image_of_mem _ hyV,
    i5140_disjoint_image hUV (fun u _ v hv _ hvA => Set.disjoint_left.1 hVA hv hvA)⟩

private lemma i5140_collapse_t2 {X : Type*} [TopologicalSpace X] [T3Space X] {A : Set X}
    (hA : IsClosed A) : T2Space (collapseSpace A) := by
  constructor
  rintro p p' hne
  obtain ⟨x, rfl⟩ := Quotient.exists_rep p
  obtain ⟨y, rfl⟩ := Quotient.exists_rep p'
  have hxy : x ≠ y := by
    rintro rfl
    exact hne rfl
  by_cases hx : x ∈ A <;> by_cases hy : y ∈ A
  · exact absurd (i5140_mk_eq_iff.2 (Or.inr ⟨hx, hy⟩)) hne
  · exact i5140_t2_mixed hA hx hy
  · obtain ⟨u, v, hu, hv, hyu, hxv, hd⟩ := i5140_t2_mixed hA hy hx
    exact ⟨v, u, hv, hu, hxv, hyu, hd.symm⟩
  · obtain ⟨U, V, hU, hV, hxU, hyV, hUV⟩ := T2Space.t2 hxy
    refine ⟨Quotient.mk (collapseSetoid A) '' (U ∩ Aᶜ), Quotient.mk (collapseSetoid A) '' (V ∩ Aᶜ),
      i5140_isOpen_image (hU.inter hA.isOpen_compl)
        (Or.inr (Set.disjoint_left.2 fun z hz hzA => hz.2 hzA)),
      i5140_isOpen_image (hV.inter hA.isOpen_compl)
        (Or.inr (Set.disjoint_left.2 fun z hz hzA => hz.2 hzA)),
      Set.mem_image_of_mem _ ⟨hxU, hx⟩, Set.mem_image_of_mem _ ⟨hyV, hy⟩,
      i5140_disjoint_image (hUV.mono Set.inter_subset_left Set.inter_subset_left)
        (fun u hu _ _ huA _ => hu.2 huA)⟩

private lemma i5140_T3_prod : T3Space (↥ordinalW0 × OrdinalW) := by
  have : T4Space ↥ordinalW0 := isNormalSpace_iff_t4Space.1 ordinalW0_isNormal
  have : CompactSpace OrdinalW := (Engelking.isCompactSpace_iff.1 ordinalW_isCompactSpace).2
  have : T2Space OrdinalW := (Engelking.isCompactSpace_iff.1 ordinalW_isCompactSpace).1
  infer_instance

private lemma i5140_exists_nonsep_pair :
    ∃ A B : Set (↥ordinalW0 × OrdinalW), IsClosed A ∧ IsClosed B ∧ A ∩ B = ∅ ∧
      ¬ ∃ U V : Set (↥ordinalW0 × OrdinalW),
        IsOpen U ∧ IsOpen V ∧ A ⊆ U ∧ B ⊆ V ∧ U ∩ V = ∅ := by
  have := i5140_T3_prod
  by_contra hcon
  apply ordinalW0_prod_ordinalW_not_isNormalSpace
  unfold IsNormalSpace
  refine ⟨inferInstance, fun A B hA hB hAB => ?_⟩
  by_contra hno
  exact hcon ⟨A, B, hA, hB, hAB, hno⟩

/-- Monotone (in the ordinal order) subsequences exist for every sequence in `W`. -/
private lemma i5140_exists_mono_subseq (f : ℕ → OrdinalW) :
    ∃ g : ℕ → ℕ, StrictMono g ∧ Monotone (fun n => f (g n)) := by
  obtain ⟨g, hg⟩ := exists_increasing_or_nonincreasing_subseq
    (fun a b : Ordinal => a ≤ b) (fun n => (f n).1)
  refine ⟨g, g.strictMono, ?_⟩
  rcases hg with hinc | hdec
  · intro m n hmn
    rcases hmn.eq_or_lt with h | h
    · subst h
      exact le_rfl
    · exact i5140_le_iff.2 (hinc m n h)
  · exfalso
    refine not_strictAnti_of_wellFoundedLT (fun n => (f (g n)).1) ?_
    intro m n hmn
    exact not_le.1 (hdec m n hmn)

private lemma i5140_bdd_range (f : ℕ → OrdinalW) : BddAbove (Set.range fun n => (f n).1) :=
  ⟨Ordinal.omega 1, by
    rintro _ ⟨n, rfl⟩
    exact Set.mem_Iic.1 (f n).2⟩

/-- The supremum of a sequence in `W`. -/
private noncomputable def i5140_sup (f : ℕ → OrdinalW) : OrdinalW :=
  ⟨⨆ n, (f n).1, Set.mem_Iic.2 (ciSup_le fun n => Set.mem_Iic.1 (f n).2)⟩

/-- A nondecreasing sequence in `W` converges to its supremum. -/
private lemma i5140_mono_tendsto {f : ℕ → OrdinalW} (hf : Monotone f) :
    Tendsto f atTop (𝓝 (i5140_sup f)) := by
  have hle : ∀ n, f n ≤ i5140_sup f := fun n => i5140_le_iff.2 (le_ciSup (i5140_bdd_range f) n)
  rw [tendsto_nhds]
  intro s hs hσ
  obtain ⟨V, hVB, hσV, hVs⟩ :=
    (isBase_iff_forall_isNbhd.1 ordinalWBase_isBase).2 (i5140_sup f) s ⟨hs, hσ⟩
  rcases hVB with ⟨y, x, _, hV⟩ | hV
  · subst hV
    obtain ⟨hyσ, hσx⟩ := hσV
    have hyσ' : y.1 < ⨆ n, (f n).1 := i5140_lt_iff.1 hyσ
    obtain ⟨N, hN⟩ := exists_lt_of_lt_ciSup hyσ'
    refine Filter.eventually_atTop.2 ⟨N, fun n hn => hVs ⟨?_, ?_⟩⟩
    · exact i5140_lt_iff.2 (lt_of_lt_of_le hN (i5140_le_iff.1 (hf hn)))
    · exact (hle n).trans hσx
  · subst hV
    have hσ0 : i5140_sup f = ordinalWZero := hσV
    refine Filter.Eventually.of_forall fun n => hVs ?_
    have h1 : f n ≤ ordinalWZero := hσ0 ▸ hle n
    exact Set.mem_singleton_iff.2 (le_antisymm h1 (i5140_le_iff.2 zero_le))

private lemma i5140_W_subseq (f : ℕ → OrdinalW) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ ∃ σ : OrdinalW, Tendsto (fun n => f (φ n)) atTop (𝓝 σ) := by
  obtain ⟨g, hg, hmono⟩ := i5140_exists_mono_subseq f
  exact ⟨g, hg, _, i5140_mono_tendsto hmono⟩

private lemma i5140_W0_subseq (x : ℕ → ↥ordinalW0) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ ∃ a : ↥ordinalW0, Tendsto (fun n => x (φ n)) atTop (𝓝 a) := by
  obtain ⟨g, hg, hmono⟩ := i5140_exists_mono_subseq (fun n => ((x n : ↥ordinalW0) : OrdinalW))
  have hlt : (⨆ n, ((x (g n) : ↥ordinalW0) : OrdinalW).1) < Ordinal.omega 1 :=
    Ordinal.iSup_lt_omega_one (f := fun n => ((x (g n) : ↥ordinalW0) : OrdinalW).1)
      fun n => lt_of_le_of_ne (Set.mem_Iic.1 ((x (g n) : ↥ordinalW0) : OrdinalW).2) (x (g n)).2
  refine ⟨g, hg, ⟨i5140_sup (fun n => ((x (g n) : ↥ordinalW0) : OrdinalW)), ne_of_lt hlt⟩, ?_⟩
  exact tendsto_subtype_rng.2 (i5140_mono_tendsto hmono)

private lemma i5140_seqCompact_prod : SeqCompactSpace (↥ordinalW0 × OrdinalW) := by
  refine isSeqCompact_univ_iff.1 ?_
  intro x _
  obtain ⟨φ1, hφ1, a, ha⟩ := i5140_W0_subseq (fun n => (x n).1)
  obtain ⟨φ2, hφ2, b, hb⟩ := i5140_W_subseq (fun n => (x (φ1 n)).2)
  refine ⟨(a, b), Set.mem_univ _, φ1 ∘ φ2, hφ1.comp hφ2, ?_⟩
  exact (ha.comp hφ2.tendsto_atTop).prodMk_nhds hb

/-- Engelking 5.1.40. In `W₀ × W` there are disjoint closed sets `A` and `B` that cannot be separated
by disjoint open sets. Moreover, the quotient of `W₀ × W` obtained by collapsing `A` to a point is
countably compact, sequentially compact and not regular. The quotient statements are the book's
claims about this same `A`, and the countable compactness and sequential compactness are stated
with the glossary's conventions (which include `T₂`). -/
theorem exists_closed_pair_collapse_compact_not_regular :
    ∃ A B : Set (↥ordinalW0 × OrdinalW),
      IsClosed A ∧ IsClosed B ∧ A ∩ B = ∅ ∧
      (¬ ∃ U V : Set (↥ordinalW0 × OrdinalW),
        IsOpen U ∧ IsOpen V ∧ A ⊆ U ∧ B ⊆ V ∧ U ∩ V = ∅) ∧
      IsCountablyCompactSpace (collapseSpace A) ∧
      IsSequentiallyCompactSpace (collapseSpace A) ∧
      ¬ IsRegularSpace (collapseSpace A) := by
  have hT3 : T3Space (↥ordinalW0 × OrdinalW) := i5140_T3_prod
  obtain ⟨A, B, hA, hB, hAB, hsep⟩ := i5140_exists_nonsep_pair
  have hdisj : Disjoint A B := Set.disjoint_iff_inter_eq_empty.2 hAB
  refine ⟨A, B, hA, hB, hAB, hsep, ?_, ?_, ?_⟩
  · have hX : CountablyCompactSpace (↥ordinalW0 × OrdinalW) :=
      (Engelking.isCountablyCompactSpace_iff.1 ordinalW0_prod_ordinalW_isCountablyCompactSpace).2
    have h : IsCountablyCompact
        (Quotient.mk (collapseSetoid A) '' (Set.univ : Set (↥ordinalW0 × OrdinalW))) :=
      (isCountablyCompact_univ_iff.2 hX).image (i5140_quot_cont A)
    rw [Set.image_univ, Set.range_eq_univ.2 Quotient.mk_surjective] at h
    exact Engelking.isCountablyCompactSpace_iff.2
      ⟨i5140_collapse_t2 hA, isCountablyCompact_univ_iff.1 h⟩
  · have hS : SeqCompactSpace (↥ordinalW0 × OrdinalW) := i5140_seqCompact_prod
    have h : IsSeqCompact
        (Quotient.mk (collapseSetoid A) '' (Set.univ : Set (↥ordinalW0 × OrdinalW))) :=
      (isSeqCompact_univ_iff.2 hS).image (i5140_quot_cont A).seqContinuous
    rw [Set.image_univ, Set.range_eq_univ.2 Quotient.mk_surjective] at h
    exact Engelking.isSequentiallyCompactSpace_iff.2
      ⟨i5140_collapse_t2 hA, isSeqCompact_univ_iff.1 h⟩
  · intro hreg
    obtain ⟨a0, ha0⟩ : A.Nonempty := by
      rw [← Set.ne_empty_iff_nonempty]
      rintro rfl
      exact hsep ⟨∅, Set.univ, isOpen_empty, isOpen_univ, subset_rfl, Set.subset_univ _,
        by simp⟩
    have hqB : IsClosed (Quotient.mk (collapseSetoid A) '' B) := by
      refine (i5140_isQuot A).isClosed_preimage.1 ?_
      have hpre : Quotient.mk (collapseSetoid A) ⁻¹' (Quotient.mk (collapseSetoid A) '' B) = B := by
        ext z
        constructor
        · rintro ⟨b, hb, hbz⟩
          rcases i5140_mk_eq_iff.1 hbz with rfl | ⟨hbA, _⟩
          · exact hb
          · exact absurd hb (Set.disjoint_left.1 hdisj hbA)
        · intro hz
          exact ⟨z, hz, rfl⟩
      rw [hpre]
      exact hB
    have hnot : Quotient.mk (collapseSetoid A) a0 ∉ Quotient.mk (collapseSetoid A) '' B := by
      rintro ⟨b, hb, hba⟩
      rcases i5140_mk_eq_iff.1 hba with rfl | ⟨hbA, _⟩
      · exact Set.disjoint_left.1 hdisj ha0 hb
      · exact Set.disjoint_left.1 hdisj hbA hb
    obtain ⟨U1, U2, hU1, hU2, hmem1, hsub2, hdisj12⟩ := hreg.2 _ _ hqB hnot
    refine hsep ⟨Quotient.mk (collapseSetoid A) ⁻¹' U1, Quotient.mk (collapseSetoid A) ⁻¹' U2,
      hU1.preimage (i5140_quot_cont A), hU2.preimage (i5140_quot_cont A), ?_, ?_, ?_⟩
    · intro a ha
      show Quotient.mk (collapseSetoid A) a ∈ U1
      rw [i5140_mk_eq_iff.2 (Or.inr ⟨ha, ha0⟩)]
      exact hmem1
    · intro b hb
      exact hsub2 (Set.mem_image_of_mem _ hb)
    · rw [← Set.preimage_inter, hdisj12, Set.preimage_empty]

/-- Engelking 5.1.40. The projection `W₀ × W → W₀` is an open perfect mapping, the base `W₀` is normal,
and the domain `W₀ × W` is not normal. So normality is not an inverse invariant of open perfect
mappings. The normality of `W₀` is taken as known in the book and is needed for this remark. -/
theorem fst_isOpenMapping_and_isPerfectMapping_ordinalW0_prod_normality_not_inverse :
    IsOpenMapping (Prod.fst : ↥ordinalW0 × OrdinalW → ↥ordinalW0) ∧
    IsPerfectMapping (Prod.fst : ↥ordinalW0 × OrdinalW → ↥ordinalW0) ∧
    IsNormalSpace ↥ordinalW0 ∧ ¬ IsNormalSpace (↥ordinalW0 × OrdinalW) := by
  have hcpt : CompactSpace OrdinalW := (Engelking.isCompactSpace_iff.1 ordinalW_isCompactSpace).2
  have hT2 : T2Space OrdinalW := (Engelking.isCompactSpace_iff.1 ordinalW_isCompactSpace).1
  refine ⟨isOpenMapping_iff.2 ⟨continuous_fst, isOpenMap_fst⟩, ?_, ordinalW0_isNormal,
    ordinalW0_prod_ordinalW_not_isNormalSpace⟩
  refine isPerfectMapping_iff.2 ⟨inferInstance, isClosedMapping_iff.2 ⟨continuous_fst,
    isClosedMap_fst_of_compactSpace⟩, fun y => ?_⟩
  have hfib : (Prod.fst ⁻¹' {y} : Set (↥ordinalW0 × OrdinalW)) = {y} ×ˢ (univ : Set OrdinalW) := by
    ext p
    simp
  rw [hfib]
  exact isCompact_singleton.prod isCompact_univ

end Engelking
