import Engelking.Glossary.Ch3
import Engelking.Ch2.S2_3.I2_3_23
import Engelking.Ch3.S3_2.I3_2_5
import Engelking.Ch3.S3_5.I3_5_3
open Set Topology
namespace Engelking

universe u

/-- A finite compact Hausdorff space embeds in every nonzero Tychonoff cube: it is discrete, and a
point is sent to a constant family of values chosen by an injection into the unit interval. -/
private theorem embeds_cube_of_finite_subspace (Y : Type u) [TopologicalSpace Y] [T2Space Y] [Finite Y]
    (κ : Cardinal.{u}) (hκ : κ ≠ 0) : ∃ e : Y → TychonoffCube κ, IsEmbedding e := by
  have : DiscreteTopology Y := Finite.instDiscreteTopology
  have : Infinite unitInterval := Set.Icc.infinite (zero_lt_one : (0:ℝ) < 1)
  have hne : Nonempty κ.out := by
    rw [← Cardinal.mk_ne_zero_iff, Cardinal.mk_out]; exact hκ
  obtain ⟨φ⟩ : Nonempty (Y ↪ unitInterval) :=
    ⟨(Finite.equivFin Y).toEmbedding.trans (Fin.valEmbedding.trans (Infinite.natEmbedding unitInterval))⟩
  let F : Y → TychonoffCube κ := fun y _ => φ y
  have hF : Continuous F := continuous_pi fun _ => continuous_of_discreteTopology
  have hinj : Function.Injective F := by
    intro y y' hyy
    have := congrFun hyy hne.some
    exact φ.injective this
  exact ⟨F, (Continuous.isClosedEmbedding hF hinj).isEmbedding⟩

/-- An infinite `T₁` space has weight at least `ℵ₀`: a finite base would force every singleton to be
open, hence the space to be finite. -/
private theorem aleph0_le_weight_of_infinite_t1_subspace (Z : Type u) [TopologicalSpace Z] [T1Space Z]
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

/-- Embeddings into a Tychonoff cube of smaller index compose with a coordinate inclusion of cubes:
`I^κ` embeds in `I^m` for `κ ≤ m`, by extending coordinates by `0`, with a continuous left inverse. -/
private theorem isEmbeddable_tychonoffCube_mono_subspace {Z : Type u} [TopologicalSpace Z]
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

/-- Every compactification `K` of `X` lies in the Tychonoff cube `I^{2^{d(X)}}` itself. A finite
`cX` embeds directly. Otherwise `cX` is a Tychonoff space of weight `w ≥ ℵ₀`, with `w ≤ 2^{d(X)}` by
Engelking 3.5.3; it embeds in `I^w` (Engelking 2.3.23), and `I^w` embeds in `I^{2^{d(X)}}`. -/
private theorem inTychonoffCube_of_compactification_subspace (X : Type u) [TopologicalSpace X]
    (K : Compactification X) : InTychonoffCube K := by
  classical
  unfold InTychonoffCube
  have hpos : (2 : Cardinal.{u}) ^ density X ≠ 0 :=
    (Cardinal.power_pos _ (by norm_num : (0 : Cardinal.{u}) < 2)).ne'
  by_cases hfin : Finite K.Y
  · exact embeds_cube_of_finite_subspace K.Y _ hpos
  · have hinf : Infinite K.Y := not_finite_iff_infinite.1 hfin
    have hT : IsTychonoff K.Y := isTychonoff_iff.mpr ⟨inferInstance, inferInstance⟩
    have hκ : Cardinal.aleph0 ≤ weight K.Y := aleph0_le_weight_of_infinite_t1_subspace K.Y
    have hY : IsTychonoffOfWeight (weight K.Y) K.Y := by
      unfold IsTychonoffOfWeight
      exact ⟨hT, rfl⟩
    obtain ⟨g, hg⟩ := isEmbeddableIn_tychonoffCube (weight K.Y) hκ K.Y hY
    exact isEmbeddable_tychonoffCube_mono_subspace (compactification_weight_le_exp_density X K) g hg

/-- Engelking 3.5.D.subspace-cube. Up to equivalence, every compactification of a space `X` is a
subspace of the Tychonoff cube `I^{exp d(X)}`: for every compactification `K` of `X` there is an
equivalent compactification `K'` whose compact space embeds in `TychonoffCube (2 ^ density X)`.
The book cites this from its Theorems 3.5.3 and 3.2.5 without proof. -/
theorem exists_equiv_inTychonoffCube (X : Type u) [TopologicalSpace X]
    (K : Compactification X) :
    ∃ K' : Compactification X, CompactificationEquiv K K' ∧ InTychonoffCube K' :=
  ⟨K, CompactificationEquiv.refl K, inTychonoffCube_of_compactification_subspace X K⟩

end Engelking
