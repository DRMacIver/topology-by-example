import Engelking.Glossary.Ch3
import Engelking.Ch2.S2_3.I2_3_23
import Engelking.Ch3.S3_1.I3_1_3
import Engelking.Ch3.S3_1.I3_1_20
import Engelking.Ch3.S3_5.I3_5_3
import Engelking.Ch3.S3_5.I3_5_4
import Engelking.Ch3.S3_5.I3_5_8
open Set Topology
namespace Engelking

universe u

/-- A locally compact Hausdorff space is Tychonoff: Urysohn's lemma for locally compact regular spaces
separates a point from a closed set. -/
private theorem isTychonoff_of_t2_locallyCompact (Z : Type u) [TopologicalSpace Z] [T2Space Z]
    [LocallyCompactSpace Z] : IsTychonoff Z := by
  unfold IsTychonoff
  refine ⟨inferInstance, fun x F hF hx => ?_⟩
  obtain ⟨f, hf0, hf1, hfI⟩ := exists_continuous_zero_one_of_isCompact
    (isCompact_singleton (x := x)) hF (Set.disjoint_singleton_left.2 hx)
  refine ⟨fun y => ⟨f y, hfI y⟩, Continuous.subtype_mk f.continuous _, ?_, ?_⟩
  · exact Subtype.ext (by simpa using hf0 (Set.mem_singleton x))
  · intro y hy
    exact Subtype.ext (by simpa using hf1 hy)

/-- A noncompact space is infinite (finite spaces are compact). -/
private theorem infinite_of_noncompact (X : Type u) [TopologicalSpace X] [NoncompactSpace X] :
    Infinite X := by
  by_contra h
  rw [not_infinite_iff_finite] at h
  exact noncompact_univ X (Set.toFinite _).isCompact

/-- An infinite `T₁` space has weight at least `ℵ₀`: a finite base would force every singleton to be
open, hence the space to be finite. -/
private theorem aleph0_le_weight_of_infinite_t1 (Z : Type u) [TopologicalSpace Z] [T1Space Z]
    [Infinite Z] : Cardinal.aleph0 ≤ weight Z := by
  by_contra hlt
  replace hlt := not_le.1 hlt
  obtain ⟨B, hB, hcard⟩ := exists_isBase_mk_eq_weight (X := Z)
  rw [← hcard] at hlt
  have hfin : B.Finite := Cardinal.lt_aleph0_iff_set_finite.1 hlt
  have : Finite B := hfin.to_subtype
  have hTB := isBase_iff_isTopologicalBasis.1 hB
  have hsing : ∀ z : Z, ({z} : Set Z) ∈ B := by
    intro z
    have hSfin : {V ∈ B | z ∈ V}.Finite := hfin.subset (fun V hV => hV.1)
    have heq : (⋂₀ {V ∈ B | z ∈ V}) = {z} := by
      apply Subset.antisymm
      · intro y hy
        by_contra hyz
        have hzy : z ∈ ({y}ᶜ : Set Z) :=
          fun h => hyz (Set.mem_singleton_iff.2 (Set.mem_singleton_iff.1 h).symm)
        obtain ⟨W, hW, hzW, hWsub⟩ :=
          hTB.exists_subset_of_mem_open hzy isClosed_singleton.isOpen_compl
        exact hWsub (Set.mem_sInter.1 hy W ⟨hW, hzW⟩) (Set.mem_singleton y)
      · intro y hy
        rw [Set.mem_singleton_iff] at hy
        subst hy
        exact Set.mem_sInter.2 (fun V hV => hV.2)
    have hopenS : IsOpen ({z} : Set Z) := by
      rw [← heq]
      exact hSfin.isOpen_sInter (fun V hV => hB.1 V hV.1)
    obtain ⟨W, hW, hzW, hWsub⟩ := hTB.exists_subset_of_mem_open (Set.mem_singleton z) hopenS
    have : W = {z} := Subset.antisymm hWsub (Set.singleton_subset_iff.2 hzW)
    exact this ▸ hW
  have hinj : Function.Injective (fun z : Z => (⟨{z}, hsing z⟩ : B)) := by
    intro a b h
    exact Set.singleton_eq_singleton_iff.1 (congrArg Subtype.val h)
  have : Finite Z := Finite.of_injective _ hinj
  exact not_finite Z

/-- Weight does not increase along embeddings (the same argument as for the open subspace inclusion
in 3.1.22: preimages of a base form a base of the domain). -/
private theorem weight_le_of_isEmbedding_priv {Z Y : Type u} [TopologicalSpace Z] [TopologicalSpace Y]
    {f : Z → Y} (hf : Topology.IsEmbedding f) : weight Z ≤ weight Y := by
  obtain ⟨B, hB, hcard⟩ := exists_isBase_mk_eq_weight (X := Y)
  have hB' : IsBase ((fun U : Set Y => f ⁻¹' U) '' B) := by
    refine ⟨?_, ?_⟩
    · rintro _ ⟨U, hU, rfl⟩
      exact (hB.1 U hU).preimage hf.continuous
    · intro V hV hne
      obtain ⟨W, hW, rfl⟩ := (hf.isInducing.isOpen_iff).1 hV
      have hWne : W.Nonempty := by
        obtain ⟨x, hx⟩ := hne
        exact ⟨f x, hx⟩
      obtain ⟨A, hAB, hA⟩ := hB.2 W hW hWne
      refine ⟨(fun U : Set Y => f ⁻¹' U) '' A, ?_, ?_⟩
      · rintro _ ⟨U, hU, rfl⟩
        exact ⟨U, hAB hU, rfl⟩
      · rw [hA]
        ext x
        simp
  calc weight Z ≤ Cardinal.mk ((fun U : Set Y => f ⁻¹' U) '' B) := weight_le_mk hB'
    _ ≤ Cardinal.mk B := Cardinal.mk_image_le
    _ = weight Y := hcard

/-- Embeddings into Tychonoff cubes of smaller index compose with a coordinate inclusion of cubes:
`I^κ` embeds in `I^m` for `κ ≤ m`, by extending coordinates by `0`, with a continuous left inverse. -/
private theorem isEmbeddable_tychonoffCube_mono {Z : Type u} [TopologicalSpace Z]
    {κ m : Cardinal.{u}} (hκm : κ ≤ m) (g : Z → TychonoffCube κ)
    (hg : Topology.IsEmbedding g) : ∃ f : Z → TychonoffCube m, Topology.IsEmbedding f := by
  have hle : Cardinal.mk κ.out ≤ Cardinal.mk m.out := by
    rw [Cardinal.mk_out, Cardinal.mk_out]
    exact hκm
  obtain ⟨e⟩ := (Cardinal.le_def _ _).1 hle
  let ι : (κ.out → unitInterval) → (m.out → unitInterval) :=
    fun z => Function.extend e z (fun _ => 0)
  let π : (m.out → unitInterval) → (κ.out → unitInterval) := fun w s => w (e s)
  have hιe : ∀ z s, ι z (e s) = z s := fun z s => e.injective.extend_apply z (fun _ => 0) s
  have hιc : Continuous ι := by
    apply continuous_pi
    intro t
    by_cases ht : ∃ s, e s = t
    · obtain ⟨s, rfl⟩ := ht
      exact (continuous_apply s).congr (fun z => (hιe z s).symm)
    · exact continuous_const.congr
        (fun z => (Function.extend_apply' _ _ t (fun ⟨s, hs⟩ => ht ⟨s, hs⟩)).symm)
  have hπc : Continuous π := continuous_pi fun s => continuous_apply (e s)
  have hleft : Function.LeftInverse π ι := fun z => funext fun s => hιe z s
  have hemb : Topology.IsEmbedding ι := hleft.isEmbedding hπc hιc
  exact ⟨fun z => ι (g z), hemb.comp hg⟩

/-- The weight of the one-point compactification is at most the weight of `X`, for a noncompact
locally compact Hausdorff space `X`: the basic open sets of `X`, together with the sets
`{OnePoint.infty} ∪ (X \ cl(F))` for finite unions `F` of basic sets with compact closures, form a base. -/
private theorem weight_onePoint_le (X : Type u) [TopologicalSpace X] [T2Space X]
    [LocallyCompactSpace X] [NoncompactSpace X] : weight (OnePoint X) ≤ weight X := by
  have : Infinite X := infinite_of_noncompact X
  have hκ : Cardinal.aleph0 ≤ weight X := aleph0_le_weight_of_infinite_t1 X
  obtain ⟨B, hB, hcard⟩ := exists_isBase_mk_eq_weight (X := X)
  have hTB := isBase_iff_isTopologicalBasis.1 hB
  -- every point has a basic neighbourhood with compact closure
  have hloc : ∀ x : X, ∃ V ∈ B, x ∈ V ∧ IsCompact (closure V) := by
    intro x
    obtain ⟨V0, hV0o, hKV0, -, hV0c⟩ :=
      exists_open_between_and_isCompact_closure (K := ({x} : Set X)) (U := univ)
        isCompact_singleton isOpen_univ (Set.singleton_subset_iff.2 (mem_univ x))
    obtain ⟨V, hVB, hxV, hVV0⟩ :=
      hTB.exists_subset_of_mem_open (hKV0 (Set.mem_singleton x)) hV0o
    exact ⟨V, hVB, hxV, hV0c.of_isClosed_subset isClosed_closure (closure_mono hVV0)⟩
  choose Vf hVfB hxVf hVfc using hloc
  -- index type: basic sets with compact closure
  let ι := {V : Set X // V ∈ B ∧ IsCompact (closure V)}
  let W : Finset ι → Set (OnePoint X) := fun S =>
    insert OnePoint.infty (((↑) : X → OnePoint X) '' (closure (⋃ i ∈ S, i.1))ᶜ)
  let F : {V : Set X // V ∈ B} ⊕ Finset ι → Set (OnePoint X) :=
    Sum.elim (fun V => ((↑) : X → OnePoint X) '' V.1) W
  have hWopen : ∀ S : Finset ι, IsOpen (W S) := by
    intro S
    have hpre : ((↑) : X → OnePoint X) ⁻¹' (W S) = (closure (⋃ i ∈ S, i.1))ᶜ := by
      ext x
      simp [W]
    have hcpt : IsCompact (closure (⋃ i ∈ S, i.1)) := by
      have h1 : IsCompact (⋃ i ∈ S, closure i.1) :=
        Finset.isCompact_biUnion S (fun i _ => i.2.2)
      have h2 : closure (⋃ i ∈ S, i.1) = ⋃ i ∈ S, closure i.1 :=
        Finset.closure_biUnion S (fun i : ι => i.1)
      rw [h2]
      exact h1
    refine (OnePoint.isOpen_iff_of_mem' (mem_insert _ _)).2 ⟨?_, ?_⟩
    · rw [hpre, compl_compl]
      exact hcpt
    · rw [hpre]
      exact isClosed_closure.isOpen_compl
  have hFopen : ∀ j, IsOpen (F j) := by
    rintro (V | S)
    · exact (OnePoint.isOpen_image_coe).2 (hB.1 V.1 V.2)
    · exact hWopen S
  have hBase : IsBase (Set.range F) := by
    apply isBase_iff_isTopologicalBasis.2
    apply TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds
    · rintro _ ⟨j, rfl⟩
      exact hFopen j
    · intro p U hpU hU
      by_cases hp : p = OnePoint.infty
      · subst hp
        obtain ⟨hcomp, -⟩ := (OnePoint.isOpen_iff_of_mem' hpU).1 hU
        have hcov : (((↑) : X → OnePoint X) ⁻¹' U)ᶜ ⊆ ⋃ i : ι, i.1 := fun x hx =>
          Set.mem_iUnion.2 ⟨⟨Vf x, hVfB x, hVfc x⟩, hxVf x⟩
        obtain ⟨t, ht⟩ := hcomp.elim_finite_subcover (fun i : ι => i.1)
          (fun i => hB.1 i.1 i.2.1) hcov
        refine ⟨F (Sum.inr t), ⟨Sum.inr t, rfl⟩, Set.mem_insert _ _, ?_⟩
        intro q hq
        rcases hq with rfl | ⟨y, hy, rfl⟩
        · exact hpU
        · by_contra hyU
          exact hy (subset_closure (ht hyU))
      · obtain ⟨x, rfl⟩ := OnePoint.ne_infty_iff_exists.1 hp
        have hopen' : IsOpen (((↑) : X → OnePoint X) ⁻¹' U) :=
          hU.preimage OnePoint.continuous_coe
        obtain ⟨V, hVB, hxV, hVsub⟩ := hTB.exists_subset_of_mem_open hpU hopen'
        refine ⟨F (Sum.inl ⟨V, hVB⟩), ⟨Sum.inl ⟨V, hVB⟩, rfl⟩, ⟨x, hxV, rfl⟩, ?_⟩
        exact Set.image_subset_iff.2 hVsub
  -- cardinal bound
  have hιle : Cardinal.mk ι ≤ weight X := by
    calc Cardinal.mk ι
        ≤ Cardinal.mk {V : Set X // V ∈ B} :=
          Cardinal.mk_le_of_injective (f := fun i : ι => (⟨i.1, i.2.1⟩ : {V : Set X // V ∈ B}))
            (fun a b h => by
              have := congrArg Subtype.val h
              exact Subtype.ext this)
      _ = weight X := hcard
  have hfinset : Cardinal.mk (Finset ι) ≤ weight X := by
    rcases finite_or_infinite ι with hfin | hinf
    · calc Cardinal.mk (Finset ι) ≤ Cardinal.aleph0 := Cardinal.mk_le_aleph0
        _ ≤ weight X := hκ
    · have := hinf
      rw [Cardinal.mk_finset_of_infinite ι]
      exact hιle
  have hcardF : Cardinal.mk (Set.range F) ≤ weight X := by
    calc Cardinal.mk (Set.range F)
        ≤ Cardinal.mk ({V : Set X // V ∈ B} ⊕ Finset ι) := Cardinal.mk_range_le
      _ ≤ weight X := by
        rw [Cardinal.mk_sum]
        simp only [Cardinal.lift_id]
        exact Cardinal.add_le_of_le hκ (le_of_eq hcard) hfinset
  calc weight (OnePoint X) ≤ Cardinal.mk (Set.range F) := weight_le_mk hBase
    _ ≤ weight X := hcardF

/-- The Alexandroff compactification of a noncompact locally compact Hausdorff space is a subspace of
the Tychonoff cube of weight `2 ^ d(X)`: it is compact Tychonoff of weight at most `2 ^ d(X)`. -/
private theorem alexandroff_inTychonoffCube (X : Type u) [TopologicalSpace X] [T2Space X]
    [LocallyCompactSpace X] [NoncompactSpace X] : InTychonoffCube (alexandroff X) := by
  have : Infinite X := infinite_of_noncompact X
  have hcard : weight (OnePoint X) ≤ (2 : Cardinal.{u}) ^ density X :=
    compactification_weight_le_exp_density X (alexandroff X)
  have hT : IsTychonoff (OnePoint X) := isTychonoff_of_t2_locallyCompact _
  have hκ : Cardinal.aleph0 ≤ weight (OnePoint X) := aleph0_le_weight_of_infinite_t1 _
  have hY : IsTychonoffOfWeight (weight (OnePoint X)) (OnePoint X) := by
    unfold IsTychonoffOfWeight
    exact ⟨hT, rfl⟩
  obtain ⟨g, hg⟩ := isEmbeddableIn_tychonoffCube (weight (OnePoint X)) hκ (OnePoint X) hY
  obtain ⟨f, hf⟩ := isEmbeddable_tychonoffCube_mono hcard g hg
  exact ⟨f, hf⟩

/-- For every compactification `K` of a noncompact locally compact Hausdorff space `X`, the map
`f : K → ωX` with `f ∘ c = ω` (sending `c(X)` back to `X` and the rest of `K` to `OnePoint.infty`) is continuous:
it is the inverse of the embedding on the open set `c(X)`, and preimages of neighbourhoods of `OnePoint.infty`
are complements of images of compact sets. -/
private theorem alexandroff_le_of_compactification (X : Type u) [TopologicalSpace X] [T2Space X]
    [LocallyCompactSpace X] [NoncompactSpace X] (K : Compactification X) :
    CompactificationLE (alexandroff X) K := by
  have hX : IsTychonoff X := isTychonoff_of_t2_locallyCompact X
  have hloc : IsLocallyCompactSpace X :=
    isLocallyCompactSpace_iff_locallyCompactSpace.2 inferInstance
  have hclosed : IsClosed K.remainder := isClosed_remainder_of_isLocallyCompactSpace hX hloc K
  have hopen : IsOpen (Set.range K.c) := isClosed_compl_iff.1 hclosed
  let f : K.Y → OnePoint X :=
    Function.extend K.c (fun x : X => (x : OnePoint X)) (fun _ => OnePoint.infty)
  have hf : ∀ x, f (K.c x) = (x : OnePoint X) := fun x =>
    K.isEmbedding.injective.extend_apply _ _ x
  have hf' : ∀ y, y ∉ Set.range K.c → f y = OnePoint.infty := fun y hy =>
    Function.extend_apply' _ _ y (fun ⟨x, hx⟩ => hy ⟨x, hx⟩)
  have hcont : Continuous f := by
    refine continuous_def.2 fun U hU => ?_
    by_cases hm : OnePoint.infty ∈ U
    · obtain ⟨hcomp, -⟩ := (OnePoint.isOpen_iff_of_mem' hm).1 hU
      have hpre : f ⁻¹' U = (K.c '' ((((↑) : X → OnePoint X) ⁻¹' U)ᶜ))ᶜ := by
        ext y
        by_cases hy : y ∈ Set.range K.c
        · obtain ⟨x, rfl⟩ := hy
          show f (K.c x) ∈ U ↔ K.c x ∉ K.c '' _
          rw [hf x, K.isEmbedding.injective.mem_set_image]
          exact not_not.symm
        · have hnot : y ∉ K.c '' ((((↑) : X → OnePoint X) ⁻¹' U)ᶜ) := fun h => by
            obtain ⟨x, -, rfl⟩ := h
            exact hy ⟨x, rfl⟩
          have hfy : f y ∈ U := by
            rw [hf' y hy]
            exact hm
          exact ⟨fun _ => hnot, fun _ => hfy⟩
      rw [hpre]
      exact (hcomp.image K.isEmbedding.continuous).isClosed.isOpen_compl
    · rw [OnePoint.isOpen_iff_of_notMem hm] at hU
      obtain ⟨W, hW, hWS⟩ := K.isEmbedding.isInducing.isOpen_iff.1 hU
      have hpre : f ⁻¹' U = K.c '' ((((↑) : X → OnePoint X) ⁻¹' U)) := by
        ext y
        by_cases hy : y ∈ Set.range K.c
        · obtain ⟨x, rfl⟩ := hy
          show f (K.c x) ∈ U ↔ K.c x ∈ K.c '' _
          rw [hf x, K.isEmbedding.injective.mem_set_image]
          exact Iff.rfl
        · have hnot : y ∉ K.c '' ((((↑) : X → OnePoint X) ⁻¹' U)) := fun h => by
            obtain ⟨x, -, rfl⟩ := h
            exact hy ⟨x, rfl⟩
          have hfy : f y ∉ U := by
            rw [hf' y hy]
            exact hm
          exact ⟨fun h => absurd h hfy, fun h => absurd h hnot⟩
      rw [hpre, ← hWS, Set.image_preimage_eq_inter_range]
      exact hW.inter hopen
  exact ⟨f, hcont, fun x => hf x⟩

/-- Engelking 3.5.11. The Alexandroff compactification `ωX` of a non-compact locally compact (Hausdorff) space
has a remainder consisting of a single point. The Hausdorff hypothesis is the one built into the glossary
construction `Engelking.alexandroff`. -/
theorem alexandroff_remainder_exists_singleton (X : Type u) [TopologicalSpace X] [T2Space X]
    [LocallyCompactSpace X] [NoncompactSpace X] :
    ∃ p : (alexandroff X).Y, (alexandroff X).remainder = {p} :=
  ⟨OnePoint.infty, remainder_alexandroff X⟩

/-- Engelking 3.5.11. The Alexandroff compactification `ωX` belongs to the family `C(X)` (its space embeds in the
Tychonoff cube), and its class is the smallest element of `C(X)` for the order `≤`: every compactification `cX`
of `X` in `C(X)` satisfies `ωX ≤ cX`. Membership is part of the claim, so it is stated as an existential
rather than assumed as a hypothesis. -/
theorem alexandroff_isBot_classOf (X : Type u) [TopologicalSpace X] [T2Space X]
    [LocallyCompactSpace X] [NoncompactSpace X] :
    ∃ h : InTychonoffCube (alexandroff X), IsBot (classOf (alexandroff X) h) := by
  have hK : InTychonoffCube (alexandroff X) := alexandroff_inTychonoffCube X
  refine ⟨hK, ?_⟩
  unfold IsBot
  intro b
  refine Quotient.inductionOn (motive := fun b => classOf (alexandroff X) hK ≤ b) b (fun K' => ?_)
  obtain ⟨K, hKc⟩ := K'
  exact (classOf_le_classOf_iff hK hKc).2 (alexandroff_le_of_compactification X K)

/-- Engelking 3.5.11. The weight of the Alexandroff compactification `ωX` equals the weight of `X`. -/
theorem weight_alexandroff_eq (X : Type u) [TopologicalSpace X] [T2Space X]
    [LocallyCompactSpace X] [NoncompactSpace X] :
    weight (alexandroff X).Y = weight X := by
  refine le_antisymm (weight_onePoint_le X) ?_
  exact weight_le_of_isEmbedding_priv OnePoint.isOpenEmbedding_coe.isEmbedding

end Engelking
