import Engelking.Glossary.Ch3
import Engelking.Ch2.S2_3.I2_3_20
import Engelking.Ch3.S3_5.I3_5_3
import Engelking.Ch3.S3_6.I3_6_4
open Set Topology
namespace Engelking

universe u

-- LOCAL DEF: the diagonal map of 3.6.20 (not a glossary construction)
/-- Engelking 3.6.20 (construction, LOCAL DEF). The diagonal map `F : D(𝔪) → ∏_{f ∈ 𝔉} D` of the family `𝔉` of all
maps `D(𝔪) → D`, where `D = {0,1}` is the two-point discrete space (`Bool`). Each coordinate is indexed by a map `f`
and takes the value `f(x)`. This is the book's diagonal `Δ_{f∈𝔉} f` (2.3.D.diagonal-of-mappings, `diagonalMap`). -/
def exampleDiagonal (m : Cardinal.{u}) : DiscreteSpace m → ∀ _f : (DiscreteSpace m → Bool), Bool :=
  diagonalMap (Y := fun _ : (DiscreteSpace m → Bool) => Bool) (fun f => f)

-- LOCAL DEF: the map F of 3.6.20 with codomain its closure (not a glossary construction)
/-- Engelking 3.6.20 (construction, LOCAL DEF). The map `F` of 3.6.20 regarded as a map into its closure
`closure (F(D(𝔪)))`, with the subspace topology. This is the candidate compactification of `D(𝔪)`. -/
def exampleDiagonalEmbedding (m : Cardinal.{u}) :
    DiscreteSpace m → closure (Set.range (exampleDiagonal m)) :=
  fun x => ⟨exampleDiagonal m x, subset_closure (Set.mem_range_self x)⟩

/-- Engelking 3.6.20 (claim a). For an infinite cardinal `𝔪`, the diagonal map `F` of all maps `D(𝔪) → D` is a
homeomorphic embedding (`IsEmbedding`) of `D(𝔪)` into the product `D^{2^𝔪}`. -/
theorem exampleDiagonal_isEmbedding (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) :
    IsEmbedding (exampleDiagonal m) := by
  classical
  have _ := hm
  -- the family of all maps separates points and closed sets, so the diagonal is an embedding
  have hsep : FamilySeparatesPoints (Y := fun _ : (DiscreteSpace m → Bool) => Bool)
      (fun s : DiscreteSpace m → Bool => fun z : DiscreteSpace m => s z) := by
    intro x y hxy
    exact ⟨fun z => decide (z = x), by simp [Ne.symm hxy]⟩
  have hsepc : FamilySeparatesPointsAndClosedSets (Y := fun _ : (DiscreteSpace m → Bool) => Bool)
      (fun s : DiscreteSpace m → Bool => fun z : DiscreteSpace m => s z) := by
    intro x F hF hxF
    refine ⟨fun z => decide (z = x), fun hmem => ?_⟩
    have hsub : (fun z => decide (z = x)) '' F ⊆ {false} := by
      rintro _ ⟨z, hz, rfl⟩
      have hzx : z ≠ x := fun h => hxF (h ▸ hz)
      simp [hzx]
    have hcl := closure_minimal hsub (isClosed_discrete _)
    have h2 := hcl hmem
    simp at h2
  exact isEmbedding_diagonalMap_of_familySeparatesPointsAndClosedSets
    (fun s : DiscreteSpace m → Bool => fun z : DiscreteSpace m => s z)
    (fun _ => continuous_of_discreteTopology) hsep hsepc

/-- Engelking 3.6.20 (claim b). The family `𝔉` of all maps `D(𝔪) → D` has cardinality `2^𝔪`. -/
theorem mk_exampleDiagonal_index (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) :
    Cardinal.mk (DiscreteSpace m → Bool) = (2 : Cardinal.{u}) ^ m := by
  have _ := hm
  rw [Cardinal.mk_arrow, Cardinal.mk_bool, mk_discreteSpace]
  simp

/-- Engelking 3.6.20 (claim c). The closure of `F(D(𝔪))` in the product `D^{2^𝔪}` is a compact Hausdorff space,
so it is a compactification of `D(𝔪)` via `F`. -/
theorem isCompactSpace_closure_range_exampleDiagonal (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) :
    Engelking.IsCompactSpace (closure (Set.range (exampleDiagonal m))) := by
  have _ := hm
  exact isCompactSpace_iff.2 ⟨inferInstance, isCompact_iff_compactSpace.1 isClosed_closure.isCompact⟩

/-- Engelking 3.6.20 (claim d). The map `D(𝔪) → closure (F(D(𝔪)))` is a homeomorphic embedding, so
`closure (F(D(𝔪)))` is a compactification of `D(𝔪)`: the embedding is dense in its closure. -/
theorem isEmbedding_exampleDiagonalEmbedding (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) :
    IsEmbedding (exampleDiagonalEmbedding m) :=
  (exampleDiagonal_isEmbedding m hm).codRestrict _ (fun x => subset_closure (Set.mem_range_self x))

/-- Engelking 3.6.20 (claim d, density). The image of `D(𝔪)` under the embedding into `closure (F(D(𝔪)))` is dense. -/
theorem denseRange_exampleDiagonalEmbedding (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) :
    DenseRange (exampleDiagonalEmbedding m) := by
  have _ := hm
  intro y
  rw [closure_subtype]
  have himg : Subtype.val '' Set.range (exampleDiagonalEmbedding m) = Set.range (exampleDiagonal m) := by
    ext w
    constructor
    · rintro ⟨_, ⟨x, rfl⟩, rfl⟩
      exact ⟨x, rfl⟩
    · rintro ⟨x, rfl⟩
      exact ⟨_, ⟨x, rfl⟩, rfl⟩
  rw [himg]
  exact y.2

/-- Engelking 3.6.20 (proof step). For disjoint closed sets `A`, `B` of `D(𝔪)`, the closures of the images of `A` and `B`
under the embedding in the compactification `closure (F(D(𝔪)))` are disjoint. (The book proves this with the function
that is `0` on `A` and `1` off `A`; the closures are taken in the subspace `closure (F(D(𝔪)))`.) -/
theorem disjoint_closure_image_exampleDiagonal (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m)
    (A B : Set (DiscreteSpace m)) (hA : IsClosed A) (hB : IsClosed B) (hAB : Disjoint A B) :
    Disjoint (closure (exampleDiagonalEmbedding m '' A)) (closure (exampleDiagonalEmbedding m '' B)) := by
  classical
  have _ := hm
  have _ := hA
  have _ := hB
  -- the book's function f: 0 on A, 1 off A (continuous, since the domain is discrete)
  let f : DiscreteSpace m → Bool := fun x => if x ∈ A then false else true
  have hf : Continuous f := continuous_of_discreteTopology
  -- the coordinate at f on the closure, and its two closed level sets
  let ev : closure (Set.range (exampleDiagonal m)) → Bool :=
    fun y => (y.1 : ∀ _g : (DiscreteSpace m → Bool), Bool) f
  have hev : Continuous ev := (continuous_apply f).comp continuous_subtype_val
  have hC0 : IsClosed (ev ⁻¹' {false}) := (isClosed_discrete _).preimage hev
  have hC1 : IsClosed (ev ⁻¹' {true}) := (isClosed_discrete _).preimage hev
  have hA0 : closure (exampleDiagonalEmbedding m '' A) ⊆ ev ⁻¹' {false} := by
    refine closure_minimal ?_ hC0
    rintro _ ⟨a, ha, rfl⟩
    show f a ∈ ({false} : Set Bool)
    simp [f, ha]
  have hB1 : closure (exampleDiagonalEmbedding m '' B) ⊆ ev ⁻¹' {true} := by
    refine closure_minimal ?_ hC1
    rintro _ ⟨b, hb, rfl⟩
    have hbA : b ∉ A := fun hbA => Set.disjoint_left.1 hAB hbA hb
    show f b ∈ ({true} : Set Bool)
    simp [f, hbA]
  refine Set.disjoint_left.2 fun y hy1 hy2 => ?_
  have h1 : ev y = false := hA0 hy1
  have h2 : ev y = true := hB1 hy2
  exact Bool.false_ne_true (h1.symm.trans h2)

-- A private copy of the compactification-in-cube argument of 3.5.10 (the source copy is private to its file).
private theorem cube_embeds_of_card (Y : Type u) [TopologicalSpace Y] [CompactSpace Y] [T2Space Y]
    (κ : Cardinal.{u}) (hκ : Cardinal.aleph0 ≤ κ) (hC : Cardinal.mk C(Y, unitInterval) ≤ κ) :
    ∃ e : Y → TychonoffCube κ, IsEmbedding e := by
  classical
  have hS : Cardinal.mk (C(Y, unitInterval) ⊕ κ.out) = κ := by
    simp only [Cardinal.mk_sum, Cardinal.mk_out, Cardinal.lift_id]
    exact Cardinal.add_eq_right hκ hC
  obtain ⟨h⟩ := tychonoffCube_homeomorph hS
  let F : Y → (C(Y, unitInterval) ⊕ κ.out → unitInterval) :=
    fun y s => Sum.elim (fun f : C(Y, unitInterval) => f y) (fun _ => (0 : unitInterval)) s
  have hF : Continuous F := by
    refine continuous_pi fun s => ?_
    rcases s with f | r
    · exact f.continuous
    · exact continuous_const
  have hinj : Function.Injective F := by
    intro y y' hyy
    by_contra hne
    have hd : Disjoint ({y} : Set Y) {y'} := by
      rw [Set.disjoint_singleton]; exact hne
    obtain ⟨g, hg0, hg1, hgI⟩ := exists_continuous_zero_one_of_isClosed
      (isClosed_singleton) (isClosed_singleton) hd
    let f : C(Y, unitInterval) :=
      ⟨fun z => Set.projIcc (0:ℝ) 1 zero_le_one (g z), continuous_projIcc.comp g.continuous⟩
    have h1 := congrFun hyy (Sum.inl f)
    have h2 : f y = f y' := h1
    have h3 : g y = 0 := hg0 rfl
    have h4 : g y' = 1 := hg1 rfl
    have h5 := congrArg Subtype.val h2
    simp only [f, ContinuousMap.coe_mk, h3, h4, Set.projIcc_left, Set.projIcc_right] at h5
    norm_num at h5
  have hemb : IsEmbedding (fun y => h.symm (F y)) :=
    h.symm.isEmbedding.comp (Continuous.isClosedEmbedding (hF) hinj).isEmbedding
  exact ⟨fun y => h.symm (F y), hemb⟩

private theorem cube_embeds_of_finite (Y : Type u) [TopologicalSpace Y] [CompactSpace Y] [T2Space Y]
    [Finite Y] (κ : Cardinal.{u}) (hκ : κ ≠ 0) : ∃ e : Y → TychonoffCube κ, IsEmbedding e := by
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

private theorem compactification_inTychonoffCube (X : Type u) [TopologicalSpace X]
    (K : Compactification X) : InTychonoffCube K := by
  classical
  unfold InTychonoffCube
  have h2 : (2 : Cardinal.{u}) < Cardinal.aleph0 := Cardinal.lt_aleph0.2 ⟨2, by norm_num⟩
  have hpos : (2 : Cardinal.{u}) ^ density X ≠ 0 :=
    (Cardinal.power_pos _ (by norm_num : (0 : Cardinal.{u}) < 2)).ne'
  rcases lt_or_ge (density X) Cardinal.aleph0 with hd | hd
  · have hd2 : (2 : Cardinal.{u}) ^ density X < Cardinal.aleph0 := Cardinal.power_lt_aleph0 h2 hd
    have hfin : Cardinal.mk K.Y < Cardinal.aleph0 :=
      lt_of_le_of_lt (compactification_mk_le_exp_exp_density X K) (Cardinal.power_lt_aleph0 h2 hd2)
    have : Finite K.Y := Cardinal.lt_aleph0_iff_finite.1 hfin
    exact cube_embeds_of_finite K.Y _ hpos
  · have hκ : Cardinal.aleph0 ≤ (2 : Cardinal.{u}) ^ density X := hd.trans (Cardinal.cantor _).le
    apply cube_embeds_of_card K.Y _ hκ
    obtain ⟨A, hAd, hAc⟩ := exists_dense_mk_eq_density (X := X)
    have hD : Dense (K.c '' A) := DenseRange.dense_image K.dense K.isEmbedding.continuous hAd
    have hinj : Function.Injective (fun f : C(K.Y, unitInterval) => fun a : A => f (K.c a)) := by
      intro f g hfg
      have hEq : ∀ y ∈ K.c '' A, f y = g y := by
        rintro _ ⟨a, ha, rfl⟩
        exact congrFun hfg ⟨a, ha⟩
      have := Continuous.ext_on hD f.continuous g.continuous hEq
      exact ContinuousMap.ext (fun y => congrFun this y)
    have hI : Cardinal.lift.{u} (Cardinal.mk unitInterval) ≤ (2 : Cardinal.{u}) ^ density X := by
      have h1 : Cardinal.mk unitInterval ≤ Cardinal.continuum := by
        rw [← Cardinal.mk_real]
        exact Cardinal.mk_subtype_le _
      have h3 : Cardinal.lift.{u} (Cardinal.mk unitInterval) ≤ Cardinal.lift.{u} Cardinal.continuum :=
        Cardinal.lift_le.2 h1
      rw [Cardinal.lift_continuum] at h3
      exact h3.trans (Cardinal.power_le_power_left two_ne_zero hd)
    have hcard : Cardinal.mk C(K.Y, unitInterval) ≤ (2 : Cardinal.{u}) ^ density X := by
      calc Cardinal.mk C(K.Y, unitInterval) ≤ Cardinal.mk (A → unitInterval) :=
            Cardinal.mk_le_of_injective hinj
        _ = Cardinal.lift.{u} (Cardinal.mk unitInterval) ^ Cardinal.lift.{0} (Cardinal.mk A) :=
            Cardinal.mk_arrow _ _
        _ ≤ ((2 : Cardinal.{u}) ^ density X) ^ Cardinal.lift.{0} (Cardinal.mk A) :=
            Cardinal.power_le_power_right hI
        _ = ((2 : Cardinal.{u}) ^ density X) ^ density X := by rw [hAc]; simp
        _ = (2 : Cardinal.{u}) ^ (density X * density X) := by rw [Cardinal.power_mul]
        _ = (2 : Cardinal.{u}) ^ density X := by rw [Cardinal.mul_eq_self hd]
    exact hcard

/-- Engelking 3.6.20 (helper). The Čech–Stone compactification `βX` is the top class of `C(X)`: every compactification
of `X` in the Tychonoff cube maps onto it, by the universal property of `StoneCech`. -/
private theorem isTop_betaCompactification (X : Type u) [TopologicalSpace X] (hX : IsTychonoff X)
    (hB : InTychonoffCube (betaCompactification X hX)) :
    IsTop (classOf (betaCompactification X hX) hB) := by
  intro b
  refine Quotient.inductionOn b (fun K => ?_)
  refine (classOf_le_classOf_iff K.2 hB).2 ?_
  have hg : Continuous K.1.c := K.1.isEmbedding.continuous
  refine ⟨stoneCechExtend hg, continuous_stoneCechExtend hg, fun x => ?_⟩
  exact congrFun (stoneCechExtend_extends hg) x

/-- Engelking 3.6.20 (helper). The compactification `closure (F(D(𝔪)))` as a glossary `Compactification`. -/
private def closureCompactification (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) :
    Compactification (DiscreteSpace m) :=
  haveI : CompactSpace (closure (Set.range (exampleDiagonal m))) :=
    (isCompactSpace_closure_range_exampleDiagonal m hm).2
  { Y := closure (Set.range (exampleDiagonal m))
    c := exampleDiagonalEmbedding m
    isEmbedding := isEmbedding_exampleDiagonalEmbedding m hm
    dense := denseRange_exampleDiagonalEmbedding m hm }

/-- Engelking 3.6.20 (conclusion). Given the Tychonoff hypothesis on `D(𝔪)` (needed to name `βD(𝔪)`, as in the sibling
items of 3.6.14), the compactification `closure (F(D(𝔪)))` of `D(𝔪)` is equivalent to the Čech–Stone compactification
`βD(𝔪)` (`betaCompactification`, 3.6.D.Cech-Stone). That is, there is a homeomorphism commuting with the embeddings. -/
theorem exists_homeomorph_closure_exampleDiagonal_betaCompactification (m : Cardinal.{u})
    (hm : Cardinal.aleph0 ≤ m) (hD : IsTychonoff (DiscreteSpace m)) :
    ∃ f : closure (Set.range (exampleDiagonal m)) ≃ₜ (betaCompactification (DiscreteSpace m) hD).Y,
      ∀ x : DiscreteSpace m, f (exampleDiagonalEmbedding m x) = (betaCompactification (DiscreteSpace m) hD).c x := by
  have hB : InTychonoffCube (betaCompactification (DiscreteSpace m) hD) :=
    compactification_inTychonoffCube _ _
  obtain ⟨h, hh⟩ := compactificationEquiv_beta_of_disjoint_closures hD (closureCompactification m hm)
    (fun A B hA hB' hAB => disjoint_closure_image_exampleDiagonal m hm A B hA hB' hAB)
    (betaCompactification (DiscreteSpace m) hD) hB (isTop_betaCompactification _ hD hB)
  exact ⟨h, hh⟩

end Engelking
