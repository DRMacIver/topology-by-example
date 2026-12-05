import Engelking.Glossary.Ch3
import Engelking.Ch1.S1_5.I1_5_4
import Engelking.Ch2.S2_3.I2_3_20

open Set Topology

namespace Engelking

universe u

/-- Private helper: a Tychonoff space gives, for a point outside a closed set, a continuous real
function taking the value `0` at the point and `1` on the set. -/
private theorem i3113_exists_continuous_real {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) {F : Set X} (hF : IsClosed F) {x : X} (hxF : x ∉ F) :
    ∃ g : X → ℝ, Continuous g ∧ g x = 0 ∧ ∀ y ∈ F, g y = 1 := by
  obtain ⟨φ, hφ, h0, h1⟩ := hX.2 x F hF hxF
  refine ⟨fun z => (φ z : ℝ), continuous_subtype_val.comp hφ, ?_, fun y hy => ?_⟩
  · simp [h0]
  · simp [h1 y hy]

/-- Private helper: the family of all continuous real functions, indexed by `ι`, separates points
when `X` is Tychonoff. -/
private theorem i3113_familySeparatesPoints {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) {ι : Type u} (e : ι ≃ {g : X → ℝ // Continuous g}) :
    FamilySeparatesPoints (fun s : ι => fun x : X => (e s).1 x) := by
  have : T1Space X := hX.1
  intro x y hxy
  obtain ⟨g, hg, hg0, hg1⟩ :=
    i3113_exists_continuous_real hX (isClosed_singleton) (show x ∉ ({y} : Set X) from hxy)
  have hs : (e (e.symm ⟨g, hg⟩)).1 = g := congrArg Subtype.val (e.apply_symm_apply ⟨g, hg⟩)
  refine ⟨e.symm ⟨g, hg⟩, ?_⟩
  simp only [hs]
  rw [hg0, hg1 y (Set.mem_singleton y)]
  norm_num

/-- Private helper: the same family separates points and closed sets when `X` is Tychonoff. -/
private theorem i3113_familySeparatesPointsAndClosedSets {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) {ι : Type u} (e : ι ≃ {g : X → ℝ // Continuous g}) :
    FamilySeparatesPointsAndClosedSets (fun s : ι => fun x : X => (e s).1 x) := by
  intro x F hF hxF
  obtain ⟨g, hg, hg0, hg1⟩ := i3113_exists_continuous_real hX hF hxF
  have hs : (e (e.symm ⟨g, hg⟩)).1 = g := congrArg Subtype.val (e.apply_symm_apply ⟨g, hg⟩)
  refine ⟨e.symm ⟨g, hg⟩, ?_⟩
  simp only [hs]
  have hcl : closure (g '' F) ⊆ {1} :=
    closure_minimal (by rintro _ ⟨y, hy, rfl⟩; simp [hg1 y hy]) isClosed_singleton
  intro hmem
  have h1 := hcl hmem
  rw [Set.mem_singleton_iff, hg0] at h1
  norm_num at h1

/-- Private helper: the diagonal of all continuous real functions on a Tychonoff space is a
homeomorphic embedding into the power `ℝ^{𝔪}`, with `𝔪` the cardinality of the family. -/
private theorem i3113_isEmbedding_diagonal {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) {ι : Type u} (e : ι ≃ {g : X → ℝ // Continuous g}) :
    IsEmbedding (diagonalMap (fun s : ι => fun x : X => (e s).1 x)) :=
  isEmbedding_diagonalMap_of_familySeparatesPointsAndClosedSets _ (fun s => (e s).2)
    (i3113_familySeparatesPoints hX e) (i3113_familySeparatesPointsAndClosedSets hX e)

/-- Private helper (the converse direction of the book's argument, with the Tychonoff space
`Y` playing the role of `X̃`): if every continuous real function on `X` is a coordinate of the
embedding `f`, and the range of `f` is not closed, then `X` is not realcompact. -/
private theorem i3113_isClosed_range_of_no_rc {X : Type u} [TopologicalSpace X]
    (hNo : ¬ ∃ (Y : Type u) (τ : TopologicalSpace Y) (r : X → Y),
      @IsTychonoff Y τ ∧ @IsRC1 X Y _ τ r ∧ @IsRC2 X Y _ τ r)
    {m : Cardinal.{u}} {f : X → RealPower m} (hf : IsEmbedding f)
    (hC : ∀ g : X → ℝ, Continuous g → ∃ s : m.out, ∀ x, f x s = g x) :
    IsClosed (Set.range f) := by
  by_contra hK
  -- the subspace `cl f(X)` of the power, and the map `r : X → cl f(X)` induced by `f`
  obtain ⟨r, hr⟩ : ∃ r : X → closure (Set.range f),
      ∀ x, (r x : RealPower m) = f x :=
    ⟨fun x => ⟨f x, subset_closure (Set.mem_range_self x)⟩, fun x => rfl⟩
  have hcomp : Subtype.val ∘ r = f := funext hr
  have hemb_r : IsEmbedding r :=
    Topology.IsEmbedding.subtypeVal.of_comp_iff.mp (by rw [hcomp]; exact hf)
  have hcl : closure (Set.range r) = Set.univ := by
    refine Set.eq_univ_of_forall fun y => ?_
    rw [closure_subtype]
    have himg : ((↑) : closure (Set.range f) → RealPower m) '' Set.range r = Set.range f := by
      ext z
      constructor
      · rintro ⟨_, ⟨x, rfl⟩, rfl⟩
        exact ⟨x, (hr x).symm⟩
      · rintro ⟨x, rfl⟩
        exact ⟨r x, Set.mem_range_self x, hr x⟩
    rw [himg]
    exact y.2
  have hnot : ¬ closure (Set.range f) ⊆ Set.range f := fun h =>
    hK (closure_subset_iff_isClosed.mp h)
  obtain ⟨y, hyc, hyn⟩ := Set.not_subset.mp hnot
  have hne : Set.range r ≠ closure (Set.range r) := by
    rw [hcl]
    intro heq
    have hmem : (⟨y, hyc⟩ : closure (Set.range f)) ∈ Set.range r := by
      rw [heq]
      exact Set.mem_univ _
    obtain ⟨x, hx⟩ := hmem
    exact hyn ⟨x, (hr x).symm.trans (congrArg Subtype.val hx)⟩
  refine hNo ⟨closure (Set.range f), inferInstance, r, ?_, ?_, ?_⟩
  · exact isTychonoff_iff.mpr ⟨inferInstance, inferInstance⟩
  · unfold IsRC1
    exact ⟨hemb_r, hne, hcl⟩
  · unfold IsRC2
    intro h hh
    obtain ⟨s, hs⟩ := hC h hh
    refine ⟨fun y => y.1 s, (continuous_apply s).comp continuous_subtype_val, ?_⟩
    funext x
    show (r x).1 s = h x
    rw [hr x]
    exact hs x

/-- Private helper: a realcompact space has a closed embedding into a power of `ℝ`. -/
private theorem i3113_exists_isEmbedding_isClosed_of_realcompact {X : Type u}
    [TopologicalSpace X] (hR : IsRealcompactSpace X) :
    ∃ (m : Cardinal.{u}) (f : X → RealPower m), IsEmbedding f ∧ IsClosed (Set.range f) := by
  obtain ⟨hX, hNo⟩ := hR
  have hemb := i3113_isEmbedding_diagonal hX
    (Cardinal.outMkEquiv (α := {g : X → ℝ // Continuous g}))
  refine ⟨Cardinal.mk {g : X → ℝ // Continuous g}, _, hemb, ?_⟩
  refine i3113_isClosed_range_of_no_rc hNo hemb ?_
  intro g hg
  refine ⟨Cardinal.outMkEquiv.symm ⟨g, hg⟩, fun x => ?_⟩
  simp [diagonalMap]

/-- Private helper: a space admitting a closed embedding into a power of `ℝ` is realcompact. -/
private theorem i3113_isRealcompactSpace_of_embedding {X : Type u} [TopologicalSpace X]
    {m : Cardinal.{u}} {f : X → RealPower m} (hf : IsEmbedding f)
    (hclosed : IsClosed (Set.range f)) : IsRealcompactSpace X := by
  refine ⟨isTychonoff_iff.mpr ⟨hf.t1Space, hf.isInducing.completelyRegularSpace⟩, ?_⟩
  rintro ⟨Y, τ, r, hY, hRC1, hRC2⟩
  have hYT := isTychonoff_iff.mp hY
  have : T1Space Y := hYT.1
  have : CompletelyRegularSpace Y := hYT.2
  have : T2Space Y := inferInstance
  have hrc : Continuous r := hRC1.1.continuous
  -- extend each coordinate of `f` over `Y`
  have hcont : ∀ s : m.out, Continuous (fun x => f x s) :=
    fun s => (continuous_apply s).comp hf.continuous
  choose g hg hgr using fun s : m.out => (show @IsRC2 X Y _ τ r from hRC2) (fun x => f x s) (hcont s)
  obtain ⟨G, hGc, hGr⟩ : ∃ G : Y → RealPower m, Continuous G ∧ ∀ x, G (r x) = f x :=
    ⟨fun y s => g s y, continuous_pi hg, fun x => funext fun s => congrFun (hgr s) x⟩
  -- `G` maps `Y` into the closed set `f(X)`
  have hGrange : ∀ y, G y ∈ Set.range f := by
    intro y
    have hy : y ∈ closure (Set.range r) := by
      rw [hRC1.2.2]
      exact Set.mem_univ y
    have hsub : G '' closure (Set.range r) ⊆ closure (G '' Set.range r) :=
      image_closure_subset_closure_image hGc
    have hy' := hsub (Set.mem_image_of_mem G hy)
    have him : G '' Set.range r = Set.range f := by
      ext z
      constructor
      · rintro ⟨_, ⟨x, rfl⟩, rfl⟩
        exact ⟨x, (hGr x).symm⟩
      · rintro ⟨x, rfl⟩
        exact ⟨r x, Set.mem_range_self x, hGr x⟩
    rw [him, hclosed.closure_eq] at hy'
    exact hy'
  -- the inverse of `f` gives a continuous retraction `φ : Y → X` with `φ ∘ r = id`
  have hφr : ∀ x, hf.toHomeomorph.symm ⟨G (r x), hGrange (r x)⟩ = x := fun x => by
    have heq : (⟨G (r x), hGrange (r x)⟩ : Set.range f) = ⟨f x, Set.mem_range_self x⟩ :=
      Subtype.ext (hGr x)
    rw [heq]
    exact hf.toHomeomorph_symm_apply x
  obtain ⟨φ, hφc, hφ⟩ : ∃ φ : Y → X, Continuous φ ∧ ∀ x, φ (r x) = x :=
    ⟨fun y => hf.toHomeomorph.symm ⟨G y, hGrange y⟩,
      hf.toHomeomorph.symm.continuous.comp (hGc.subtype_mk hGrange), hφr⟩
  -- `r ∘ φ` and the identity agree on the dense set `r(X)`, hence everywhere
  have hEq := isClosed_eq_set_of_continuous_of_t2Space
    (f := fun y => r (φ y)) (g := id) (hrc.comp hφc) continuous_id
  have hall : ∀ y, r (φ y) = y := by
    have hsub : closure (Set.range r) ⊆ {x | (fun y => r (φ y)) x = id x} :=
      closure_minimal (by rintro _ ⟨x, rfl⟩; simp [hφ x]) hEq
    rw [hRC1.2.2] at hsub
    intro y
    exact hsub (Set.mem_univ y)
  have hrange : Set.range r = Set.univ := Set.eq_univ_of_forall fun y => ⟨φ y, hall y⟩
  exact hRC1.2.1 (hrange.trans hRC1.2.2.symm)

/-- Engelking 3.11.3. A topological space is realcompact exactly when it is homeomorphic to a
closed subspace of a power `ℝ^m` of the real line, for some cardinal `m`. Homeomorphic to a closed
subspace means: there is an embedding into `RealPower m` whose range is closed. -/
theorem isRealcompactSpace_iff_exists_isEmbedding_isClosed_range_realPower
    {X : Type u} [TopologicalSpace X] :
    IsRealcompactSpace X ↔
      ∃ (m : Cardinal.{u}) (f : X → RealPower m), IsEmbedding f ∧ IsClosed (Set.range f) := by
  constructor
  · exact i3113_exists_isEmbedding_isClosed_of_realcompact
  · rintro ⟨m, f, hf, hclosed⟩
    exact i3113_isRealcompactSpace_of_embedding hf hclosed

end Engelking
