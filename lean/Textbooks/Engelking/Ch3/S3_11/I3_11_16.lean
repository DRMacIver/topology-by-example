import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_11.I3_11_3
import Engelking.Ch2.S2_3.I2_3_20
open Set Topology
namespace Engelking

universe u

/-- Private helper: for a Tychonoff space, a point outside a closed set has a continuous real function
vanishing at the point and equal to `1` on the set. -/
private theorem i31116_exists_continuous_real {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) {F : Set X} (hF : IsClosed F) {x : X} (hxF : x ∉ F) :
    ∃ g : X → ℝ, Continuous g ∧ g x = 0 ∧ ∀ y ∈ F, g y = 1 := by
  obtain ⟨φ, hφ, h0, h1⟩ := hX.2 x F hF hxF
  refine ⟨fun z => (φ z : ℝ), continuous_subtype_val.comp hφ, ?_, fun y hy => ?_⟩
  · simp [h0]
  · simp [h1 y hy]

/-- Private helper: the family of all continuous real functions separates points of a Tychonoff space. -/
private theorem i31116_familySeparatesPoints {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) {ι : Type u} (e : ι ≃ {g : X → ℝ // Continuous g}) :
    FamilySeparatesPoints (fun s : ι => fun x : X => (e s).1 x) := by
  have : T1Space X := hX.1
  intro x y hxy
  obtain ⟨g, hg, hg0, hg1⟩ :=
    i31116_exists_continuous_real hX (isClosed_singleton) (show x ∉ ({y} : Set X) from hxy)
  have hs : (e (e.symm ⟨g, hg⟩)).1 = g := congrArg Subtype.val (e.apply_symm_apply ⟨g, hg⟩)
  refine ⟨e.symm ⟨g, hg⟩, ?_⟩
  simp only [hs]
  rw [hg0, hg1 y (Set.mem_singleton y)]
  norm_num

/-- Private helper: the same family separates points and closed sets of a Tychonoff space. -/
private theorem i31116_familySeparatesPointsAndClosedSets {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) {ι : Type u} (e : ι ≃ {g : X → ℝ // Continuous g}) :
    FamilySeparatesPointsAndClosedSets (fun s : ι => fun x : X => (e s).1 x) := by
  intro x F hF hxF
  obtain ⟨g, hg, hg0, hg1⟩ := i31116_exists_continuous_real hX hF hxF
  have hs : (e (e.symm ⟨g, hg⟩)).1 = g := congrArg Subtype.val (e.apply_symm_apply ⟨g, hg⟩)
  refine ⟨e.symm ⟨g, hg⟩, ?_⟩
  simp only [hs]
  have hcl : closure (g '' F) ⊆ {1} :=
    closure_minimal (by rintro _ ⟨y, hy, rfl⟩; simp [hg1 y hy]) isClosed_singleton
  intro hmem
  have h1 := hcl hmem
  rw [Set.mem_singleton_iff, hg0] at h1
  norm_num at h1

/-- Private helper: the diagonal of all continuous real functions is an embedding of a Tychonoff space
into a power of `ℝ`. -/
private theorem i31116_isEmbedding_diagonal {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) {ι : Type u} (e : ι ≃ {g : X → ℝ // Continuous g}) :
    IsEmbedding (diagonalMap (fun s : ι => fun x : X => (e s).1 x)) :=
  isEmbedding_diagonalMap_of_familySeparatesPointsAndClosedSets _ (fun s => (e s).2)
    (i31116_familySeparatesPoints hX e) (i31116_familySeparatesPointsAndClosedSets hX e)

/-- Private helper: a Tychonoff space admits an embedding into a power of `ℝ` such that every continuous
real function on the space is a coordinate of the embedding. -/
private theorem i31116_exists_embedding {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X) :
    ∃ (m : Cardinal.{u}) (f : X → RealPower m), IsEmbedding f ∧
      ∀ g : X → ℝ, Continuous g → ∃ s : m.out, ∀ x, f x s = g x := by
  refine ⟨Cardinal.mk {g : X → ℝ // Continuous g}, _,
    i31116_isEmbedding_diagonal hX (Cardinal.outMkEquiv (α := {g : X → ℝ // Continuous g})), ?_⟩
  intro g hg
  refine ⟨Cardinal.outMkEquiv.symm ⟨g, hg⟩, fun x => ?_⟩
  simp [diagonalMap]

/-- Private helper: a Tychonoff space is `T₂`. -/
private theorem i31116_t2 {Z : Type u} [TopologicalSpace Z] (hZ : IsTychonoff Z) : T2Space Z := by
  obtain ⟨h1, h2⟩ := isTychonoff_iff.mp hZ
  have : T1Space Z := h1
  have : CompletelyRegularSpace Z := h2
  exact inferInstance

/-- Engelking 3.11.16. For a Tychonoff space `X` there is a Hewitt realcompactification, i.e. a realcompact
space containing `X` as a dense embedded copy with the extension property for real-valued functions. -/
theorem nonempty_hewittRealcompactification {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X) :
    Nonempty (HewittRealcompactification X) := by
  obtain ⟨m, f, hf, hC⟩ := i31116_exists_embedding hX
  -- the realcompactification is the closure of the image of `X` in the power `ℝ^m`
  have hrc : IsRealcompactSpace ↥(closure (Set.range f)) :=
    isRealcompactSpace_iff_exists_isEmbedding_isClosed_range_realPower.mpr
      ⟨m, Subtype.val, IsEmbedding.subtypeVal, by rw [Subtype.range_coe]; exact isClosed_closure⟩
  let c : X → ↥(closure (Set.range f)) := fun x => ⟨f x, subset_closure (Set.mem_range_self x)⟩
  have hc : IsEmbedding c := IsEmbedding.subtypeVal.of_comp_iff.mp hf
  have himg : (Subtype.val '' Set.range c) = Set.range f := by
    ext z
    constructor
    · rintro ⟨_, ⟨x, rfl⟩, rfl⟩
      exact ⟨x, rfl⟩
    · rintro ⟨x, rfl⟩
      exact ⟨c x, ⟨x, rfl⟩, rfl⟩
  have hdense : closure (Set.range c) = Set.univ := by
    refine Set.eq_univ_of_forall fun y => ?_
    rw [closure_subtype, himg]
    exact y.2
  have hext : ∀ g : X → ℝ, Continuous g →
      ∃ G : ↥(closure (Set.range f)) → ℝ, Continuous G ∧ G ∘ c = g := by
    intro g hg
    obtain ⟨s, hs⟩ := hC g hg
    exact ⟨fun y => y.1 s, (continuous_apply s).comp continuous_subtype_val, funext fun x => hs x⟩
  exact ⟨{
    Y := ↥(closure (Set.range f))
    realcompact := hrc
    c := c
    isEmbedding := hc
    dense := hdense
    extendsReal := hext }⟩

/-- Engelking 3.11.16, property (iii): for a Hewitt realcompactification `H` of `X`, every continuous map
from `X` into a realcompact space `Y` extends continuously over `H.Y` through the embedding `H.c`. -/
theorem hewittRealcompactification_extends_maps {X : Type u} [TopologicalSpace X]
    (H : HewittRealcompactification X) :
    ∀ (Y : Type u) [TopologicalSpace Y], IsRealcompactSpace Y →
      ∀ f : X → Y, Continuous f → ∃ g : H.Y → Y, Continuous g ∧ g ∘ H.c = f := by
  intro Y _ hY f hf
  -- realcompact `Y` is a closed subspace of a power of `ℝ`
  obtain ⟨m, e, he, hclosed⟩ :=
    isRealcompactSpace_iff_exists_isEmbedding_isClosed_range_realPower.mp hY
  have hcont : ∀ s : m.out, Continuous (fun x => e (f x) s) :=
    fun s => (continuous_apply s).comp (he.continuous.comp hf)
  -- extend each coordinate of `e ∘ f` over `H.Y` and glue
  choose g hg hgc using fun s : m.out => H.extendsReal (fun x => e (f x) s) (hcont s)
  have hG : Continuous (fun y : H.Y => fun s : m.out => g s y) := continuous_pi hg
  have hGc : ∀ x, (fun s : m.out => g s (H.c x)) = e (f x) :=
    fun x => funext fun s => congrFun (hgc s) x
  -- the glued map takes values in the closed set `range e`, since `H.c(X)` is dense
  have hGrange : ∀ y : H.Y, (fun s : m.out => g s y) ∈ Set.range e := by
    have hcl : closure (Set.range H.c) ⊆
        (fun y : H.Y => fun s : m.out => g s y) ⁻¹' Set.range e :=
      closure_minimal
        (by rintro _ ⟨x, rfl⟩; exact Set.mem_range.mpr ⟨f x, (hGc x).symm⟩)
        (hclosed.preimage hG)
    intro y
    have hy : y ∈ closure (Set.range H.c) := by
      rw [H.dense]
      exact Set.mem_univ y
    exact hcl hy
  have hφ : ∀ x, he.toHomeomorph.symm ⟨(fun s : m.out => g s (H.c x)), hGrange (H.c x)⟩ = f x := by
    intro x
    have heq : (⟨(fun s : m.out => g s (H.c x)), hGrange (H.c x)⟩ : Set.range e) =
        ⟨e (f x), Set.mem_range_self (f x)⟩ := Subtype.ext (hGc x)
    rw [heq]
    exact he.toHomeomorph_symm_apply (f x)
  refine ⟨fun y => he.toHomeomorph.symm ⟨fun s : m.out => g s y, hGrange y⟩, ?_, ?_⟩
  · exact he.toHomeomorph.symm.continuous.comp (hG.subtype_mk hGrange)
  · funext x
    exact hφ x

/-- Engelking 3.11.16, uniqueness: for a Tychonoff space `X`, any two Hewitt realcompactifications are
homeomorphic by a homeomorphism that respects the two embeddings (`h ∘ H₁.c = H₂.c`). The homeomorphism
is required to commute with the embeddings because conditions (i) and (ii) refer to the embedding. -/
theorem hewittRealcompactification_homeomorph {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X)
    (H₁ H₂ : HewittRealcompactification X) :
    ∃ h : H₁.Y ≃ₜ H₂.Y, ⇑h ∘ H₁.c = H₂.c := by
  -- the Tychonoff hypothesis is not used below: the realcompactifications carry the needed separation
  have _ : IsTychonoff X := hX
  -- each realcompactification maps into the other, extending the embedding
  obtain ⟨h, hh, hhc⟩ :=
    hewittRealcompactification_extends_maps H₁ H₂.Y H₂.realcompact H₂.c H₂.isEmbedding.continuous
  obtain ⟨k, hk, hkc⟩ :=
    hewittRealcompactification_extends_maps H₂ H₁.Y H₁.realcompact H₁.c H₁.isEmbedding.continuous
  have : T2Space H₁.Y := i31116_t2 H₁.realcompact.isTychonoff
  have : T2Space H₂.Y := i31116_t2 H₂.realcompact.isTychonoff
  -- the composites are identities, since they fix the dense images of the embeddings
  have e1 : (fun y => k (h y)) = id :=
    Continuous.ext_on (dense_iff_closure_eq.mpr H₁.dense) (hk.comp hh) continuous_id
      (by
        rintro _ ⟨x, rfl⟩
        show k (h (H₁.c x)) = H₁.c x
        rw [show h (H₁.c x) = H₂.c x from congrFun hhc x,
          show k (H₂.c x) = H₁.c x from congrFun hkc x])
  have e2 : (fun y => h (k y)) = id :=
    Continuous.ext_on (dense_iff_closure_eq.mpr H₂.dense) (hh.comp hk) continuous_id
      (by
        rintro _ ⟨x, rfl⟩
        show h (k (H₂.c x)) = H₂.c x
        rw [show k (H₂.c x) = H₁.c x from congrFun hkc x,
          show h (H₁.c x) = H₂.c x from congrFun hhc x])
  refine ⟨{
    toFun := h
    invFun := k
    left_inv := fun y => congrFun e1 y
    right_inv := fun y => congrFun e2 y
    continuous_toFun := hh
    continuous_invFun := hk }, ?_⟩
  exact hhc

end Engelking
