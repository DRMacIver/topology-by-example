import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_1.I3_1_27_b
import Engelking.Ch3.S3_10.I3_10_16
import Engelking.Ch3.S3_11.I3_11_1
import Engelking.Ch3.S3_11.I3_11_3
import Engelking.Ch3.S3_11.I3_11_13

open Set Topology

namespace Engelking

universe u

/-- Engelking 3.11.D.not-invariant-continuous. The space `W₀` of all countable ordinals is a
continuous image of the discrete space `D(𝔠)` of cardinality the continuum. The space `W₀` lives in
the universe of `OrdinalW` (Type 1), so the discrete space is taken in that universe as well. -/
theorem exists_continuous_surjection_discreteSpace_continuum_onto_ordinalW0 :
    ∃ f : DiscreteSpace (Cardinal.continuum.{1}) → ↥ordinalW0,
      Continuous f ∧ Function.Surjective f := by
  -- `W₀` injects into the ordinals below `ω₁`, which have cardinality `ℵ₁ ≤ 𝔠`; a discrete
  -- domain makes every map continuous, so an inverse of an injection gives the surjection.
  have h0 : (ordinalWZero : OrdinalW).1 ≠ Ordinal.omega 1 := (Ordinal.omega_pos 1).ne
  have hsub : ∀ x : ↥ordinalW0, x.1.1 < Ordinal.omega 1 := fun x =>
    lt_of_le_of_ne (Set.mem_Iic.1 x.1.2) x.2
  let g : ↥ordinalW0 → ↥(Set.Iio (Ordinal.omega 1)) := fun x => ⟨x.1.1, hsub x⟩
  have hg : Function.Injective g := by
    intro a b h
    have := congrArg Subtype.val h
    exact Subtype.ext (Subtype.ext this)
  have hcard : Cardinal.mk ↥(Set.Iio (Ordinal.omega 1)) ≤ Cardinal.continuum.{1} := by
    rw [Ordinal.cardinalMk_Iio, ← Cardinal.ord_aleph, Cardinal.card_ord, Cardinal.lift_aleph,
      Ordinal.lift_one]
    exact Cardinal.aleph_one_le_continuum
  have hle : Cardinal.mk ↥ordinalW0 ≤ Cardinal.mk (DiscreteSpace (Cardinal.continuum.{1})) := by
    rw [mk_discreteSpace]
    exact (Cardinal.mk_le_of_injective hg).trans hcard
  obtain ⟨e⟩ := (Cardinal.le_def _ _).1 hle
  have hne : Nonempty ↥ordinalW0 := ⟨⟨ordinalWZero, h0⟩⟩
  exact ⟨Function.invFun e, continuous_of_discreteTopology, Function.invFun_surjective e.injective⟩

/-- Private helper: the cardinal of `W₀` is at most the continuum (of universe `1`). -/
private theorem mk_ordinalW0_le_continuum' : Cardinal.mk ↥ordinalW0 ≤ Cardinal.continuum.{1} := by
  have hsub : ∀ x : ↥ordinalW0, x.1.1 < Ordinal.omega 1 := fun x =>
    lt_of_le_of_ne (Set.mem_Iic.1 x.1.2) x.2
  let g : ↥ordinalW0 → ↥(Set.Iio (Ordinal.omega 1)) := fun x => ⟨x.1.1, hsub x⟩
  have hg : Function.Injective g := by
    intro a b h
    have := congrArg Subtype.val h
    exact Subtype.ext (Subtype.ext this)
  have hcard : Cardinal.mk ↥(Set.Iio (Ordinal.omega 1)) ≤ Cardinal.continuum.{1} := by
    rw [Ordinal.cardinalMk_Iio, ← Cardinal.ord_aleph, Cardinal.card_ord, Cardinal.lift_aleph,
      Ordinal.lift_one]
    exact Cardinal.aleph_one_le_continuum
  exact (Cardinal.mk_le_of_injective hg).trans hcard

/-- Private helper: a homeomorphic image of a Tychonoff space is Tychonoff. -/
private theorem isTychonoff_of_homeomorph {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (H : X ≃ₜ Y) (hY : IsTychonoff Y) : IsTychonoff X := by
  unfold IsTychonoff at hY ⊢
  obtain ⟨hT1, hcr⟩ := hY
  have := hT1
  refine ⟨H.isEmbedding.t1Space, fun x F hF hxF => ?_⟩
  have hnot : H x ∉ H '' F := by
    rintro ⟨y, hy, hyx⟩
    exact hxF (H.injective hyx ▸ hy)
  obtain ⟨φ, hφ, h0, h1⟩ := hcr (H x) (H '' F) (H.isClosedMap F hF) hnot
  refine ⟨φ ∘ H, hφ.comp H.continuous, by simp [h0], fun y hy => ?_⟩
  simp [h1 (H y) (Set.mem_image_of_mem H hy)]

/-- Private helper: a homeomorphic image of a countably compact space is countably compact. -/
private theorem isCountablyCompactSpace_of_homeomorph {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] (H : X ≃ₜ Y) (hY : IsCountablyCompactSpace Y) :
    IsCountablyCompactSpace X := by
  obtain ⟨hT2, hcc⟩ := isCountablyCompactSpace_iff.1 hY
  have := hT2
  refine isCountablyCompactSpace_iff.2 ⟨H.isEmbedding.t2Space, ?_⟩
  rw [← isCountablyCompact_univ_iff] at hcc ⊢
  rw [H.isEmbedding.isCountablyCompact_iff, Set.image_univ, H.surjective.range_eq]
  exact hcc

/-- Private helper: a homeomorphic image of a non-compact space is non-compact. -/
private theorem not_isCompactSpace_of_homeomorph {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] (H : X ≃ₜ Y) (hY : ¬ IsCompactSpace Y) : ¬ IsCompactSpace X := by
  rintro ⟨hT2, hc⟩
  refine hY ⟨H.symm.isEmbedding.t2Space, ?_⟩
  have := hc
  exact H.compactSpace

/-- Private helper: a continuous real function on a countably compact Tychonoff space is bounded. -/
private theorem isPseudocompactSpace_of_countablyCompact' {X : Type u} [TopologicalSpace X]
    (hT : IsTychonoff X) (hcc : IsCountablyCompactSpace X) : IsPseudocompactSpace X := by
  refine ⟨hT, fun f hf => ?_⟩
  let U : ℕ → Set X := fun n => {x | |f x| < (n : ℝ)}
  have hUo : ∀ n, IsOpen (U n) := fun n => isOpen_lt hf.abs continuous_const
  have hcov : ⋃₀ (Set.range U) = univ := by
    refine eq_univ_of_forall fun x => ?_
    obtain ⟨n, hn⟩ := exists_nat_gt |f x|
    exact mem_sUnion.2 ⟨U n, ⟨n, rfl⟩, show |f x| < (n : ℝ) from hn⟩
  obtain ⟨𝒱, h𝒱sub, h𝒱fin, h𝒱cov⟩ :=
    hcc.2 (Set.range U) (Set.countable_range U) (by rintro _ ⟨n, rfl⟩; exact hUo n) hcov
  have hidx : ∀ V ∈ 𝒱, ∃ n : ℕ, U n = V := fun V hV => h𝒱sub hV
  choose! g hg using hidx
  obtain ⟨N, hN⟩ := (h𝒱fin.image g).bddAbove
  have hbound : ∀ x, |f x| < (N : ℝ) := by
    intro x
    have hx : x ∈ ⋃₀ 𝒱 := by rw [h𝒱cov]; exact mem_univ x
    obtain ⟨V, hV, hxV⟩ := hx
    have h1 : g V ≤ N := hN (mem_image_of_mem g hV)
    have h2 : |f x| < ((g V : ℕ) : ℝ) := by
      have : x ∈ U (g V) := by rw [hg V hV]; exact hxV
      exact this
    exact lt_of_lt_of_le h2 (Nat.cast_le.2 h1)
  refine isBoundedFunction_iff.2 ⟨⟨(N : ℝ), ?_⟩, ⟨-(N : ℝ), ?_⟩⟩
  · rintro _ ⟨x, rfl⟩
    exact (abs_lt.1 (hbound x)).2.le
  · rintro _ ⟨x, rfl⟩
    exact (abs_lt.1 (hbound x)).1.le

/-- Private helper: a countably compact Tychonoff space which is not compact is not realcompact. -/
private theorem not_isRealcompactSpace_of_countablyCompact' {X : Type u} [TopologicalSpace X]
    (hT : IsTychonoff X) (hcc : IsCountablyCompactSpace X) (hnc : ¬ IsCompactSpace X) :
    ¬ IsRealcompactSpace X := fun hR =>
  hnc (isCompactSpace_iff_isPseudocompactSpace_and_isRealcompactSpace.2
    ⟨isPseudocompactSpace_of_countablyCompact' hT hcc, hR⟩)

/-- Private helper: the universe lift `ULift X` of a realcompact space `X` (in universe `0`) is
realcompact in an arbitrary universe. It is a closed embedding into a power of `ℝ`, reindexed by
the universe-`u` lift of the index set. -/
private theorem isRealcompactSpace_ulift_of_type0 {X : Type} [TopologicalSpace X]
    (hX : IsRealcompactSpace X) : IsRealcompactSpace (ULift.{u} X) := by
  obtain ⟨m, f, hf, hfc⟩ :=
    (isRealcompactSpace_iff_exists_isEmbedding_isClosed_range_realPower).mp hX
  let Φ : (m.out → ℝ) ≃ₜ (ULift.{u} m.out → ℝ) :=
    (Homeomorph.piCongrLeft (Y := fun _ : m.out => ℝ) Equiv.ulift).symm
  let Ψ : (ULift.{u} m.out → ℝ) ≃ₜ RealPower (Cardinal.mk (ULift.{u} m.out)) :=
    Homeomorph.piCongrLeft (Y := fun _ : (Cardinal.mk (ULift.{u} m.out)).out => ℝ)
      (Cardinal.outMkEquiv (α := ULift.{u} m.out)).symm
  have hfcl : IsClosedEmbedding f := ⟨hf, hfc⟩
  have hF : IsClosedEmbedding (fun x : ULift.{u} X => Ψ (Φ (f x.down))) :=
    Ψ.isClosedEmbedding.comp
      (Φ.isClosedEmbedding.comp (hfcl.comp Homeomorph.ulift.isClosedEmbedding))
  exact (isRealcompactSpace_iff_exists_isEmbedding_isClosed_range_realPower).mpr
    ⟨Cardinal.mk (ULift.{u} m.out), _, hF.isEmbedding, hF.isClosed_range⟩

/-- Private helper: there is a Tychonoff space `Z` of universe `0`, homeomorphic to `W₀`, of
cardinality at most the continuum `𝔠` (of universe `0`). -/
private theorem exists_type0_model :
    ∃ (Z : Type) (_ : TopologicalSpace Z), Nonempty (↥ordinalW0 ≃ₜ Z) ∧
      Cardinal.mk Z ≤ Cardinal.continuum.{0} := by
  have hle : Cardinal.mk ↥ordinalW0 ≤ Cardinal.lift.{1} Cardinal.continuum.{0} := by
    rw [Cardinal.lift_continuum]
    exact mk_ordinalW0_le_continuum'
  obtain ⟨a, hac, ha⟩ := Cardinal.le_lift_iff.1 hle
  have heq : Cardinal.lift.{0} (Cardinal.mk ↥ordinalW0) = Cardinal.lift.{1} (Cardinal.mk a.out) := by
    rw [Cardinal.lift_uzero, Cardinal.mk_out, ha]
  obtain ⟨e⟩ := Cardinal.lift_mk_eq'.1 heq
  let _inst : TopologicalSpace a.out := TopologicalSpace.induced e.symm inferInstance
  refine ⟨a.out, inferInstance,
    ⟨{ toEquiv := e
       continuous_toFun := continuous_induced_rng.2
         (continuous_id.congr fun x => (e.symm_apply_apply x).symm)
       continuous_invFun := continuous_induced_dom }⟩, ?_⟩
  rw [Cardinal.mk_out]
  exact hac

theorem exists_realcompact_continuous_surjection_onto_non_realcompact :
    ∃ (X : Type u) (_ : TopologicalSpace X) (Y : Type u) (_ : TopologicalSpace Y)
      (f : X → Y),
      IsRealcompactSpace X ∧ IsTychonoff Y ∧ ¬ IsRealcompactSpace Y ∧
        Continuous f ∧ Function.Surjective f := by
  obtain ⟨Z, hZ, ⟨h⟩, hcard⟩ := exists_type0_model
  have h0 : (ordinalWZero : OrdinalW).1 ≠ Ordinal.omega 1 := (Ordinal.omega_pos 1).ne
  have hZne : Nonempty Z := ⟨h ⟨ordinalWZero, h0⟩⟩
  have hle2 : Cardinal.mk Z ≤ Cardinal.mk (DiscreteSpace (Cardinal.continuum.{0})) := by
    rw [mk_discreteSpace]
    exact hcard
  obtain ⟨e⟩ := (Cardinal.le_def _ _).1 hle2
  let g : DiscreteSpace (Cardinal.continuum.{0}) → Z := Function.invFun e
  have hgs : Function.Surjective g := Function.invFun_surjective e.injective
  have hgc : Continuous g := continuous_of_discreteTopology
  have hfc : Continuous (fun x : ULift.{u} (DiscreteSpace (Cardinal.continuum.{0})) =>
      (ULift.up (g x.down) : ULift.{u} Z)) :=
    continuous_uliftUp.comp (hgc.comp continuous_uliftDown)
  let H : ↥ordinalW0 ≃ₜ ULift.{u} Z := h.trans Homeomorph.ulift.symm
  have hN : T4Space ↥ordinalW0 := isNormalSpace_iff_t4Space.1 ordinalW0_isNormalSpace
  have hTw : IsTychonoff ↥ordinalW0 := isTychonoff_iff_t35Space.2 inferInstance
  have hT : IsTychonoff (ULift.{u} Z) := isTychonoff_of_homeomorph H.symm hTw
  have hcc : IsCountablyCompactSpace (ULift.{u} Z) :=
    isCountablyCompactSpace_of_homeomorph H.symm isCountablyCompactSpace_ordinalW0
  have hnc : ¬ IsCompactSpace (ULift.{u} Z) :=
    not_isCompactSpace_of_homeomorph H.symm not_isCompactSpace_ordinalW0
  have hnrc : ¬ IsRealcompactSpace (ULift.{u} Z) :=
    not_isRealcompactSpace_of_countablyCompact' hT hcc hnc
  refine ⟨ULift.{u} (DiscreteSpace (Cardinal.continuum.{0})), inferInstance, ULift.{u} Z,
    inferInstance, fun x => ULift.up (g x.down),
    isRealcompactSpace_ulift_of_type0 isRealcompactSpace_discreteSpace_continuum, hT, hnrc,
    hfc, ?_⟩
  intro y
  obtain ⟨d, hd⟩ := hgs y.down
  exact ⟨ULift.up d, by apply ULift.ext; simpa using hd⟩

end Engelking
