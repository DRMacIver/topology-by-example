import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_5.I3_5_3
open Set Topology
namespace Engelking
universe u

private theorem embeds_cube_of_card (Y : Type u) [TopologicalSpace Y] [CompactSpace Y] [T2Space Y]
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

private theorem embeds_cube_of_finite (Y : Type u) [TopologicalSpace Y] [CompactSpace Y] [T2Space Y]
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

private theorem inTychonoffCube_of_compactification (X : Type u) [TopologicalSpace X]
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
    exact embeds_cube_of_finite K.Y _ hpos
  · have hκ : Cardinal.aleph0 ≤ (2 : Cardinal.{u}) ^ density X := hd.trans (Cardinal.cantor _).le
    apply embeds_cube_of_card K.Y _ hκ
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


/-! Main construction. The least upper bound of `C₀` is the closure of the diagonal map of all the
representatives of the classes in `C₀`, taken in one product indexed by a set of size living in `Type u`. -/

/-- The cube in which all the compactifications of `X` embed (up to equivalence). -/
private abbrev Tc (X : Type u) [TopologicalSpace X] : Type u :=
  TychonoffCube ((2 : Cardinal.{u}) ^ density X)

/-- Index set: the maps `f : X → Tc X` which are the composite `e ∘ c` of a cube embedding `e` of a
compactification `K` whose class lies in `C₀`. It lives in `Type u`. -/
private def Idx (X : Type u) [TopologicalSpace X] (C₀ : Set (CompactificationClass X)) : Type u :=
  {f : X → Tc X // ∃ (K : Compactification X) (hK : InTychonoffCube K) (e : K.Y → Tc X),
    classOf K hK ∈ C₀ ∧ IsEmbedding e ∧ ∀ x, e (K.c x) = f x}

private def diagMap (X : Type u) [TopologicalSpace X] (C₀ : Set (CompactificationClass X)) :
    X → (Idx X C₀ → Tc X) :=
  fun x p => p.1 x

private theorem idx_continuous {X : Type u} [TopologicalSpace X] {C₀ : Set (CompactificationClass X)}
    (p : Idx X C₀) : Continuous p.1 := by
  obtain ⟨K, _, e, _, he, hfe⟩ := p.2
  have : p.1 = fun x => e (K.c x) := funext fun x => (hfe x).symm
  rw [this]
  exact he.continuous.comp K.isEmbedding.continuous

private instance compactSpace_closure_private {Z : Type u} [TopologicalSpace Z] [CompactSpace Z]
    (S : Set Z) : CompactSpace (closure S) :=
  isCompact_iff_compactSpace.1 isClosed_closure.isCompact

/-- The compactification given by the closure of the diagonal in the product over `Idx`. -/
private def limComp (X : Type u) [TopologicalSpace X] (C₀ : Set (CompactificationClass X))
    (p0 : Idx X C₀) : Compactification X where
  Y := closure (Set.range (diagMap X C₀))
  c := fun x => ⟨diagMap X C₀ x, subset_closure ⟨x, rfl⟩⟩
  isEmbedding := by
    have hcont : Continuous (fun x => (⟨diagMap X C₀ x, subset_closure ⟨x, rfl⟩⟩ :
        closure (Set.range (diagMap X C₀)))) :=
      Continuous.subtype_mk (continuous_pi fun p => idx_continuous p) _
    have hg : Continuous (fun l : closure (Set.range (diagMap X C₀)) => l.1 p0) :=
      (continuous_apply p0).comp continuous_subtype_val
    refine IsEmbedding.of_comp hcont hg ?_
    have hp0 : IsEmbedding p0.1 := by
      obtain ⟨K, _, e, _, he, hfe⟩ := p0.2
      have : p0.1 = fun x => e (K.c x) := funext fun x => (hfe x).symm
      rw [this]
      exact he.comp K.isEmbedding
    exact hp0
  dense := by
    intro y
    have himg : (Subtype.val) '' Set.range
        (fun x => (⟨diagMap X C₀ x, subset_closure ⟨x, rfl⟩⟩ :
          closure (Set.range (diagMap X C₀)))) = Set.range (diagMap X C₀) := by
      ext z
      constructor
      · rintro ⟨_, ⟨x, rfl⟩, rfl⟩
        exact ⟨x, rfl⟩
      · rintro ⟨x, rfl⟩
        exact ⟨_, ⟨x, rfl⟩, rfl⟩
    rw [closure_subtype, himg]
    exact y.2

private theorem exists_classOf_eq {X : Type u} [TopologicalSpace X] (q : CompactificationClass X) :
    ∃ (K : Compactification X) (hK : InTychonoffCube K), classOf K hK = q := by
  obtain ⟨⟨K, hK⟩, rfl⟩ := Quotient.exists_rep q
  exact ⟨K, hK, rfl⟩

/-- Engelking 3.5.9. Every nonempty subfamily of the family `C(X)` of compactification classes has a least upper
bound in `C(X)` for the order `≤`. -/
theorem compactificationClass_exists_isLUB_of_nonempty (X : Type u) [TopologicalSpace X]
    (C₀ : Set (CompactificationClass X)) (hC₀ : C₀.Nonempty) :
    ∃ L : CompactificationClass X, IsLUB C₀ L := by
  classical
  obtain ⟨q₀, hq₀⟩ := hC₀
  obtain ⟨K₀, hK₀, rfl⟩ := exists_classOf_eq q₀
  have he₀ := hK₀.choose_spec
  let p0 : Idx X C₀ := ⟨fun x => hK₀.choose (K₀.c x), K₀, hK₀, hK₀.choose, hq₀, he₀,
    fun x => rfl⟩
  have hL : InTychonoffCube (limComp X C₀ p0) := inTychonoffCube_of_compactification X _
  refine ⟨classOf (limComp X C₀ p0) hL, ?_, ?_⟩
  · intro q hq
    obtain ⟨K, hK, rfl⟩ := exists_classOf_eq q
    refine (classOf_le_classOf_iff hK hL).2 ?_
    have he := hK.choose_spec
    let e := hK.choose
    let p : Idx X C₀ := ⟨fun x => e (K.c x), K, hK, e, hq, he, fun x => rfl⟩
    have hclosed : IsClosed (Set.range e) := (isCompact_range he.continuous).isClosed
    have hF : closure (Set.range (diagMap X C₀)) ⊆ (fun y : Idx X C₀ → Tc X => y p) ⁻¹' Set.range e :=
      closure_minimal (by
        rintro _ ⟨x, rfl⟩
        exact ⟨K.c x, rfl⟩) (hclosed.preimage (continuous_apply p))
    have hmem : ∀ l : closure (Set.range (diagMap X C₀)), l.1 p ∈ Set.range e :=
      fun l => hF l.2
    refine ⟨fun l => he.toHomeomorph.symm ⟨l.1 p, hmem l⟩, ?_, ?_⟩
    · exact he.toHomeomorph.symm.continuous.comp
        (Continuous.subtype_mk ((continuous_apply p).comp continuous_subtype_val) _)
    · intro x
      exact IsEmbedding.toHomeomorph_symm_apply he (K.c x)
  · intro M hM
    obtain ⟨Mrep, hMrep, rfl⟩ := exists_classOf_eq M
    refine (classOf_le_classOf_iff hL hMrep).2 ?_
    have hρ : ∀ p : Idx X C₀, ∃ ρ : Mrep.Y → Tc X, Continuous ρ ∧ ∀ x, ρ (Mrep.c x) = p.1 x := by
      intro p
      obtain ⟨K, hK, e, hq, he, hfe⟩ := p.2
      obtain ⟨f, hf, hfc⟩ := (classOf_le_classOf_iff hK hMrep).1 (hM hq)
      refine ⟨fun m => e (f m), he.continuous.comp hf, fun x => ?_⟩
      show e (f (Mrep.c x)) = p.1 x
      rw [hfc x]
      exact hfe x
    choose ρ hρc hρeq using hρ
    have hΦ : Continuous (fun m : Mrep.Y => fun p : Idx X C₀ => ρ p m) :=
      continuous_pi fun p => hρc p
    have hsub : Set.range Mrep.c ⊆
        (fun m : Mrep.Y => fun p : Idx X C₀ => ρ p m) ⁻¹'
          closure (Set.range (diagMap X C₀)) := by
      rintro _ ⟨x, rfl⟩
      have : (fun p : Idx X C₀ => ρ p (Mrep.c x)) = diagMap X C₀ x :=
        funext fun p => hρeq p x
      show (fun p : Idx X C₀ => ρ p (Mrep.c x)) ∈ closure (Set.range (diagMap X C₀))
      rw [this]
      exact subset_closure ⟨x, rfl⟩
    have hcl : closure (Set.range Mrep.c) ⊆
        (fun m : Mrep.Y => fun p : Idx X C₀ => ρ p m) ⁻¹'
          closure (Set.range (diagMap X C₀)) :=
      closure_minimal hsub (isClosed_closure.preimage hΦ)
    have hall : ∀ m : Mrep.Y, m ∈ closure (Set.range Mrep.c) := fun m => by
      rw [Mrep.dense.closure_range]
      exact Set.mem_univ m
    refine ⟨fun m => ⟨fun p : Idx X C₀ => ρ p m, hcl (hall m)⟩, Continuous.subtype_mk hΦ _, ?_⟩
    intro x
    exact Subtype.ext (funext fun p => hρeq p x)

end Engelking
