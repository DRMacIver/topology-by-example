import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_5.I3_5_9
import Engelking.Ch3.S3_5.I3_5_3
open Set Topology
namespace Engelking

universe u

/-! Helpers. The cube-embedding argument of 3.5.3 and 3.5.9 is needed to know that `C(X)` is
nonempty: a class of `C(X)` must come from a compactification embeddable in a Tychonoff cube.
The copies below are the same arguments as the private lemmas in `I3_5_9`. -/

private theorem top_embeds_cube_of_card (Y : Type u) [TopologicalSpace Y] [CompactSpace Y] [T2Space Y]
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

private theorem top_embeds_cube_of_finite (Y : Type u) [TopologicalSpace Y] [CompactSpace Y] [T2Space Y]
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

private theorem top_inTychonoffCube_of_compactification (X : Type u) [TopologicalSpace X]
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
    exact top_embeds_cube_of_finite K.Y _ hpos
  · have hκ : Cardinal.aleph0 ≤ (2 : Cardinal.{u}) ^ density X := hd.trans (Cardinal.cantor _).le
    apply top_embeds_cube_of_card K.Y _ hκ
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

/-- The Stone–Čech compactification of a Tychonoff space, as a glossary `Compactification`. -/
private def top_stoneCechCompactification (X : Type u) [TopologicalSpace X] (hX : IsTychonoff X) :
    Compactification X :=
  haveI : T35Space X := (isTychonoff_iff_t35Space (X := X)).1 hX
  { Y := StoneCech X
    c := stoneCechUnit
    isEmbedding := ⟨isInducing_stoneCechUnit, injective_stoneCechUnit_of_t35Space⟩
    dense := denseRange_stoneCechUnit }

/-- Engelking 3.5.10. For a Tychonoff space `X`, the preorder of classes of compactifications `C(X)`
has a largest element (an element that is `≥` every other element). -/
theorem exists_isTop_compactificationClass {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) :
    ∃ K : CompactificationClass X, IsTop K := by
  classical
  let K0 := top_stoneCechCompactification X hX
  have hK0 : InTychonoffCube K0 := top_inTychonoffCube_of_compactification X K0
  obtain ⟨L, hL⟩ := compactificationClass_exists_isLUB_of_nonempty X Set.univ
    ⟨classOf K0 hK0, Set.mem_univ _⟩
  exact ⟨L, fun b => hL.1 (Set.mem_univ b)⟩

end Engelking
