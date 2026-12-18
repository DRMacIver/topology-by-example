/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.SetTheory.Cardinal.Ordinal
public import Mathlib.SetTheory.Ordinal.Topology
public import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Topology.Order.Compact
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.SeparableCompression
public import TopologyByExample.Theorems.SmallClasses

/-!
# Classification theorems for small property sets

General ZFC implications closing the full canonical property tables of small ambient classes:
countable discrete ordinal spaces, one-point real vector space topologies, discrete symmetry,
ultrametrizability of zero-dimensional second-countable Hausdorff spaces, non-Toronto countable
non-discrete Hausdorff spaces, complete metrizability of countable Čech-complete spaces,
arc connectedness of large indiscrete spaces, and continuum cardinality lower bounds for
non-scattered compact Hausdorff and uncountable σ-compact metrizable spaces.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SmallPropertySets

universe u
variable {X : Type u} [TopologicalSpace X]

/-! ### Countable discrete, subsingleton, and discrete symmetry theorems -/

/-- Every countable discrete space is an ordinal space. -/
theorem ordinalTopologySpace_of_countable_discrete [Countable X] [DiscreteTopology X] :
    OrdinalTopologySpace X := by
  classical
  rcases isEmpty_or_nonempty X with hE | hNE
  · let e : X ≃ Fin 0 := Equiv.equivOfIsEmpty X (Fin 0)
    let : LinearOrder X := LinearOrder.lift' e e.injective
    refine ⟨‹LinearOrder X›, InvImage.wf e wellFounded_lt, ?_⟩
    exact ⟨Subsingleton.elim _ _⟩
  · rcases finite_or_infinite X with hFin | hInf
    · cases nonempty_fintype X
      let e : X ≃ Fin (Fintype.card X) := Fintype.equivFin X
      let : LinearOrder X := LinearOrder.lift' e e.injective
      have hstrict : StrictMono e := fun _ _ h ↦ h
      have hind : IsInducing e := ⟨by
        have hbot : TopologicalSpace.induced e
            (inferInstance : TopologicalSpace (Fin (Fintype.card X))) = ⊥ := by
          refine TopologicalSpace.ext_iff.mpr fun s ↦ ?_
          simp only [isOpen_induced_iff]
          exact ⟨fun _ ↦ trivial,
            fun _ ↦ ⟨e '' s, isOpen_discrete _, preimage_image_eq s e.injective⟩⟩
        exact DiscreteTopology.eq_bot.trans hbot.symm⟩
      have : OrderTopology X := ⟨by
        rw [hind.eq_induced]
        exact hstrict.induced_topology_eq_preorder
          (by rw [e.surjective.range_eq]; exact ordConnected_univ)⟩
      exact ⟨‹LinearOrder X›, InvImage.wf e wellFounded_lt, ‹OrderTopology X›⟩
    · have hcard : Cardinal.mk X = Cardinal.mk (ULift.{u} ℕ) := by
        rw [Cardinal.mk_uLift, Cardinal.mk_nat, Cardinal.lift_aleph0]
        exact le_antisymm Cardinal.mk_le_aleph0 (Cardinal.aleph0_le_mk_iff.mpr hInf)
      let e : X ≃ ℕ := (Nonempty.some (Cardinal.eq.mp hcard)).trans Equiv.ulift
      let : LinearOrder X := LinearOrder.lift' e e.injective
      have hstrict : StrictMono e := fun _ _ h ↦ h
      have hind : IsInducing e := ⟨by
        have hbot : TopologicalSpace.induced e (inferInstance : TopologicalSpace ℕ) = ⊥ := by
          refine TopologicalSpace.ext_iff.mpr fun s ↦ ?_
          simp only [isOpen_induced_iff]
          exact ⟨fun _ ↦ trivial,
            fun _ ↦ ⟨e '' s, isOpen_discrete _, preimage_image_eq s e.injective⟩⟩
        exact DiscreteTopology.eq_bot.trans hbot.symm⟩
      have : OrderTopology X := ⟨by
        rw [hind.eq_induced]
        exact hstrict.induced_topology_eq_preorder
          (by rw [e.surjective.range_eq]; exact ordConnected_univ)⟩
      exact ⟨‹LinearOrder X›, InvImage.wf e wellFounded_lt, ‹OrderTopology X›⟩

/-- No uncountable discrete space is an ordinal space: any well-order on an uncountable set
contains a point with infinitely many predecessors, whose least such point is a limit point in
the order topology and hence not isolated. -/
theorem not_ordinalTopologySpace_of_uncountable_discrete [DiscreteTopology X]
    (h : ¬Countable X) : ¬OrdinalTopologySpace X := by
  classical
  rintro ⟨o, hwf, hot⟩
  let S : Set X := {x | (Set.Iio x).Infinite}
  have hS : S.Nonempty := by
    by_contra hE
    rw [Set.not_nonempty_iff_eq_empty] at hE
    have hfin : ∀ x : X, (Set.Iio x).Finite := fun x ↦ by
      by_contra hinf
      have hx : x ∈ S := hinf
      rw [hE] at hx
      exact hx
    let f : X → ℕ := fun x ↦ (Set.Iio x).ncard
    have hf : Function.Injective f := by
      intro x y hxy
      rcases lt_trichotomy x y with hlt | rfl | hgt
      · have hss : Set.Iio x ⊂ Set.Iio y :=
          ⟨Set.Iio_subset_Iio hlt.le, fun hsub ↦ (lt_irrefl x) (hsub hlt)⟩
        exact absurd hxy (Nat.ne_of_lt (Set.ncard_lt_ncard hss (hfin y)))
      · rfl
      · have hss : Set.Iio y ⊂ Set.Iio x :=
          ⟨Set.Iio_subset_Iio hgt.le, fun hsub ↦ (lt_irrefl y) (hsub hgt)⟩
        exact absurd hxy (Nat.ne_of_gt (Set.ncard_lt_ncard hss (hfin x)))
    exact h hf.countable
  let m : X := hwf.min S hS
  have hmS : (Set.Iio m).Infinite := hwf.min_mem S hS
  have hm_min : ∀ a < m, (Set.Iio a).Finite := fun a ham ↦ by
    by_contra hinf
    exact hwf.not_lt_min S hinf ham
  have hno_pred : ∀ a < m, ∃ c, a < c ∧ c < m := by
    intro a ham
    by_contra hno
    push Not at hno
    have heq : Set.Iio m = insert a (Set.Iio a) := by
      ext x
      simp only [Set.mem_Iio, Set.mem_insert_iff]
      constructor
      · intro hxm
        have hxa : x ≤ a := le_of_not_gt fun hax ↦ (hno x hax).not_gt hxm
        rcases lt_or_eq_of_le hxa with hlt | rfl
        · exact Or.inr hlt
        · exact Or.inl rfl
      · rintro (rfl | hxa)
        · exact ham
        · exact hxa.trans ham
    exact hmS (heq ▸ (hm_min a ham).insert a)
  obtain ⟨a₀, ha₀⟩ := hmS.nonempty
  have hmem : ({m} : Set X) ∈ 𝓝 m := (isOpen_discrete _).mem_nhds rfl
  obtain ⟨a, ham, hsub⟩ := exists_Ioc_subset_of_mem_nhds hmem ⟨a₀, ha₀⟩
  obtain ⟨c, hac, hcm⟩ := hno_pred a ham
  have hc : c ∈ ({m} : Set X) := hsub ⟨hac, hcm.le⟩
  exact hcm.ne (Set.mem_singleton_iff.mp hc)

/-- Every one-point space carries the trivial zero-dimensional real vector space topology. -/
theorem realVectorTopologySpace_of_subsingleton_nonempty [Subsingleton X] (h : ¬IsEmpty X) :
    RealVectorTopologySpace X := by
  obtain ⟨x₀⟩ := not_isEmpty_iff.mp h
  let : AddCommGroup X :=
    { add := fun _ _ ↦ x₀
      zero := x₀
      neg := fun _ ↦ x₀
      nsmul := fun _ _ ↦ x₀
      zsmul := fun _ _ ↦ x₀
      add_assoc := fun _ _ _ ↦ Subsingleton.elim _ _
      zero_add := fun _ ↦ Subsingleton.elim _ _
      add_zero := fun _ ↦ Subsingleton.elim _ _
      neg_add_cancel := fun _ ↦ Subsingleton.elim _ _
      add_comm := fun _ _ ↦ Subsingleton.elim _ _ }
  let : Module ℝ X :=
    { smul := fun _ _ ↦ x₀
      one_smul := fun _ ↦ Subsingleton.elim _ _
      mul_smul := fun _ _ _ ↦ Subsingleton.elim _ _
      smul_zero := fun _ ↦ Subsingleton.elim _ _
      smul_add := fun _ _ _ ↦ Subsingleton.elim _ _
      add_smul := fun _ _ _ ↦ Subsingleton.elim _ _
      zero_smul := fun _ ↦ Subsingleton.elim _ _ }
  refine ⟨‹AddCommGroup X›, ‹Module ℝ X›, ?_, ?_⟩
  · exact { continuous_add := continuous_of_discreteTopology
            continuous_neg := continuous_of_discreteTopology }
  · exact ⟨continuous_const⟩

/-- A discrete space with fewer than three points has an abelian homeomorphism group. -/
@[nolint unusedArguments]
theorem abelianHomeomorphismGroup_of_discrete_lt_three [DiscreteTopology X]
    (h : ¬(3 ≤ Cardinal.mk X)) : AbelianHomeomorphismGroup X := by
  classical
  have hlt : Cardinal.mk X < 3 := lt_of_not_ge h
  have hfin : Finite X := Cardinal.lt_aleph0_iff_finite.mp (hlt.trans (by simp))
  cases nonempty_fintype X
  have hcard : Fintype.card X ≤ 2 := by
    have : (Fintype.card X : Cardinal.{u}) < 3 := by simpa using hlt
    exact Nat.lt_succ_iff.mp (by exact_mod_cast this)
  have h2 : ∀ a b c : X, a = b ∨ a = c ∨ b = c := by
    intro a b c
    by_contra hne
    push Not at hne
    have h3 : 3 ≤ Fintype.card X := by
      let s : Finset X := {a, b, c}
      have hs : s.card = 3 := by simp [s, hne.1, hne.2.1, hne.2.2]
      exact hs ▸ Finset.card_le_univ s
    omega
  refine ⟨fun f g ↦ ?_⟩
  ext x
  simp only [Homeomorph.trans_apply]
  rcases h2 x (f x) (g x) with hxf | hxg | hfg
  · have hfx : f x = x := hxf.symm
    rcases h2 x (g x) (f (g x)) with h1 | h2' | h3
    · have : g x = x := h1.symm
      simp [this, hfx]
    · have : f (g x) = f x := h2'.symm.trans hfx.symm
      have : g x = x := f.injective this
      simp [this, hfx]
    · rw [hfx, ← h3]
  · have hgx : g x = x := hxg.symm
    rcases h2 x (f x) (g (f x)) with h1 | h2' | h3
    · have : f x = x := h1.symm
      simp [this, hgx]
    · have : g (f x) = g x := h2'.symm.trans hgx.symm
      have : f x = x := g.injective this
      simp [this, hgx]
    · rw [hgx, ← h3]
  · by_cases hfx : f x = x
    · have hgx : g x = x := hfg.symm.trans hfx
      simp [hfx, hgx]
    · have hff : f (f x) = x := by
        rcases h2 x (f x) (f (f x)) with h1 | h2' | h3
        · exact (hfx h1.symm).elim
        · exact h2'.symm
        · exact (hfx (f.injective h3.symm)).elim
      have hgg : g (g x) = x := by
        rcases h2 x (g x) (g (g x)) with h1 | h2' | h3
        · exact (hfx (hfg.trans h1.symm)).elim
        · exact h2'.symm
        · exact (hfx (hfg.trans (g.injective h3.symm))).elim
      rw [hfg, hgg, ← hfg, hff]

/-- A discrete space with fewer than three points is uniquely homogeneous. -/
theorem uniquelyHomogeneous_of_discrete_lt_three [DiscreteTopology X]
    (h : ¬(3 ≤ Cardinal.mk X)) : UniquelyHomogeneousSpace X := by
  classical
  have hlt : Cardinal.mk X < 3 := lt_of_not_ge h
  have hfin : Finite X := Cardinal.lt_aleph0_iff_finite.mp (hlt.trans (by simp))
  cases nonempty_fintype X
  have hcard : Fintype.card X ≤ 2 := by
    have : (Fintype.card X : Cardinal.{u}) < 3 := by simpa using hlt
    exact Nat.lt_succ_iff.mp (by exact_mod_cast this)
  refine ⟨fun x y ↦ ?_⟩
  let e : X ≃ₜ X :=
    { toEquiv := Equiv.swap x y
      continuous_toFun := continuous_of_discreteTopology
      continuous_invFun := continuous_of_discreteTopology }
  have hex : e x = y := Equiv.swap_apply_left x y
  refine ⟨e, hex, fun f hf ↦ ?_⟩
  ext z
  by_cases hzx : z = x
  · subst hzx
    exact hf.trans hex.symm
  · have hfz : f z ≠ y := fun h' ↦ hzx (f.injective (h'.trans hf.symm))
    have hez : e z ≠ y := fun h' ↦ hzx (e.injective (h'.trans hex.symm))
    by_contra hne
    have h3 : 3 ≤ Fintype.card X := by
      let s : Finset X := {y, f z, e z}
      have hs : s.card = 3 := by simp [s, hfz.symm, hez.symm, hne]
      exact hs ▸ Finset.card_le_univ s
    omega

/-- Helper: extract three pairwise distinct points from `3 ≤ #X`. -/
private theorem exists_three_distinct {Y : Type u} (h : 3 ≤ Cardinal.mk Y) :
    ∃ a b c : Y, a ≠ b ∧ a ≠ c ∧ b ≠ c := by
  have hle : Cardinal.mk (ULift.{u} (Fin 3)) ≤ Cardinal.mk Y := by simpa using h
  obtain ⟨f⟩ := (Cardinal.le_def (ULift.{u} (Fin 3)) Y).mp hle
  refine ⟨f ⟨0⟩, f ⟨1⟩, f ⟨2⟩, ?_, ?_, ?_⟩
  · intro h'; exact absurd (congrArg ULift.down (f.injective h')) (by decide)
  · intro h'; exact absurd (congrArg ULift.down (f.injective h')) (by decide)
  · intro h'; exact absurd (congrArg ULift.down (f.injective h')) (by decide)

/-- Every discrete space with at least three points has a non-abelian homeomorphism group. -/
theorem not_abelianHomeomorphismGroup_of_discrete_ge_three [DiscreteTopology X]
    (h : 3 ≤ Cardinal.mk X) : ¬AbelianHomeomorphismGroup X := by
  classical
  intro hab
  obtain ⟨a, b, c, hab', hac', hbc'⟩ := exists_three_distinct h
  let f : X ≃ₜ X :=
    { toEquiv := Equiv.swap a b
      continuous_toFun := continuous_of_discreteTopology
      continuous_invFun := continuous_of_discreteTopology }
  let g : X ≃ₜ X :=
    { toEquiv := Equiv.swap b c
      continuous_toFun := continuous_of_discreteTopology
      continuous_invFun := continuous_of_discreteTopology }
  have hcomm := congrArg (fun k : X ≃ₜ X ↦ k a) (hab.out f g)
  change g (f a) = f (g a) at hcomm
  have hfa : f a = b := Equiv.swap_apply_left a b
  have hgb : g b = c := Equiv.swap_apply_left b c
  have hga : g a = a := Equiv.swap_apply_of_ne_of_ne hab' hac'
  rw [hfa, hgb, hga, hfa] at hcomm
  exact hbc'.symm hcomm

/-- No discrete space with at least three points is uniquely homogeneous. -/
theorem not_uniquelyHomogeneous_of_discrete_ge_three [DiscreteTopology X]
    (h : 3 ≤ Cardinal.mk X) : ¬UniquelyHomogeneousSpace X := by
  classical
  intro hu
  obtain ⟨a, b, c, hab', hac', hbc'⟩ := exists_three_distinct h
  let g : X ≃ₜ X :=
    { toEquiv := Equiv.swap b c
      continuous_toFun := continuous_of_discreteTopology
      continuous_invFun := continuous_of_discreteTopology }
  have hga : g a = a := Equiv.swap_apply_of_ne_of_ne hab' hac'
  obtain ⟨_, _, huniq⟩ := hu.out a a
  have heq : g = Homeomorph.refl X := (huniq g hga).trans (huniq (Homeomorph.refl X) rfl).symm
  have hgb := congrArg (fun f : X ≃ₜ X ↦ f b) heq
  change Equiv.swap b c b = b at hgb
  rw [Equiv.swap_apply_left] at hgb
  exact hbc'.symm hgb

/-- Every discrete space is ultraparacompact: the family of singletons is a disjoint open
refinement of every open cover. -/
theorem ultraparacompactSpace_of_discreteTopology [DiscreteTopology X] :
    UltraparacompactSpace X := by
  refine ⟨fun U _ hUcov ↦ ⟨fun _ ↦ range (fun x : X ↦ ({x} : Set X)), fun _ ↦ ?_, ?_⟩⟩
  · refine ⟨fun v hv ↦ ?_, ?_, fun v hv ↦ ?_⟩
    · rcases hv with ⟨x, rfl⟩
      exact isOpen_discrete _
    · ext x
      simp only [mem_sUnion, mem_range, mem_univ, iff_true]
      exact ⟨{x}, ⟨x, rfl⟩, mem_singleton x⟩
    · rcases hv with ⟨x, rfl⟩
      have hx : x ∈ ⋃₀ U := hUcov ▸ mem_univ x
      obtain ⟨u, hu, hxu⟩ := mem_sUnion.mp hx
      exact ⟨u, hu, singleton_subset_iff.mpr hxu⟩
  · intro x v₁ hv₁ v₂ hv₂
    rcases hv₁.1 with ⟨y₁, rfl⟩
    rcases hv₂.1 with ⟨y₂, rfl⟩
    have h1 : x = y₁ := mem_singleton_iff.mp hv₁.2
    have h2 : x = y₂ := mem_singleton_iff.mp hv₂.2
    rw [← h1, ← h2]

/-- Every discrete space of cardinality at least `𝔠` contains a closed discrete subset of size `𝔠`
(namely the whole space). -/
theorem closedDiscreteContinuum_of_discrete_not_lt_continuum [DiscreteTopology X]
    (h : ¬(Cardinal.mk X < Cardinal.continuum)) :
    ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := by
  refine ⟨univ, isClosed_univ, isDiscrete_iff_discreteTopology.mpr inferInstance, ?_⟩
  rw [Cardinal.mk_univ]
  exact le_of_not_gt h

/-- Every discrete space of cardinality at most `𝔠` admits a separable metrizable compression
(by injecting into `ℝ`). -/
theorem separableCompression_of_discrete_le_continuum {Y : Type u} [τ : TopologicalSpace Y]
    [DiscreteTopology Y] (h : Cardinal.mk Y ≤ Cardinal.continuum) : SeparableCompression Y := by
  have hle : Cardinal.mk Y ≤ Cardinal.mk (ULift.{u} ℝ) := by
    rw [Cardinal.mk_uLift, Cardinal.mk_real, Cardinal.lift_continuum]
    exact h
  obtain ⟨f0⟩ := (Cardinal.le_def Y (ULift.{u} ℝ)).mp hle
  let f : Y → ℝ := fun x ↦ (f0 x).down
  have hf : Function.Injective f := fun _ _ hxy ↦ f0.injective (ULift.ext hxy)
  have hbot : τ = ⊥ := DiscreteTopology.eq_bot
  let t : TopologicalSpace Y := TopologicalSpace.induced f inferInstance
  have hm : @MetrizableSpace Y t := by
    let : TopologicalSpace Y := t
    have he : IsEmbedding f := ⟨⟨rfl⟩, hf⟩
    exact he.metrizableSpace
  have hs : @SeparableSpace Y t := by
    let : TopologicalSpace Y := t
    have he : IsEmbedding f := ⟨⟨rfl⟩, hf⟩
    have : SecondCountableTopology Y := he.isInducing.secondCountableTopology
    exact inferInstance
  exact @SeparableCompression.mk Y τ ⟨t, le_of_eq_of_le hbot bot_le, hm, hs⟩

/-! ### Ultrametrizability, Toronto spaces, and Čech completeness -/

/-- Every zero-dimensional second-countable Hausdorff space embeds into `ℕ → Bool` and is
therefore ultrametrizable. -/
theorem ultrametrizableSpace_of_zeroDimensional_secondCountable_t2
    [ZeroDimensionalSpace X] [SecondCountableTopology X] [T2Space X] :
    UltrametrizableSpace X := by
  classical
  obtain ⟨b, hb_cnt, -, hb_basis⟩ := TopologicalSpace.exists_countable_basis X
  let P : Set (b × b) := {p | ∃ C : Set X, IsClopen C ∧ p.1.val ⊆ C ∧ C ⊆ p.2.val}
  have : Countable b := hb_cnt.to_subtype
  have : Countable P := inferInstance
  choose C hC_clop hC_left hC_right using fun p : P ↦ p.property
  let B : Set (Set X) := range C
  have hB_cnt : B.Countable := countable_range C
  have hB_clop : ∀ U ∈ B, IsClopen U := by
    rintro _ ⟨p, rfl⟩
    exact hC_clop p
  have hB_basis : IsTopologicalBasis B := by
    refine isTopologicalBasis_of_isOpen_of_nhds (fun U hU ↦ (hB_clop U hU).isOpen) ?_
    intro x W hxW hWo
    obtain ⟨V, hVb, hxV, hVW⟩ := hb_basis.mem_nhds_iff.mp (hWo.mem_nhds hxW)
    obtain ⟨K, ⟨hKclop, hxK⟩, hKV⟩ :=
      (zeroDimensionalSpace_iff_nhds_hasBasis_isClopen.mp inferInstance x).mem_iff.mp
        ((hb_basis.isOpen hVb).mem_nhds hxV)
    obtain ⟨U, hUb, hxU, hUK⟩ := hb_basis.mem_nhds_iff.mp (hKclop.isOpen.mem_nhds hxK)
    let p : P := ⟨(⟨U, hUb⟩, ⟨V, hVb⟩), ⟨K, hKclop, hUK, hKV⟩⟩
    exact ⟨C p, ⟨p, rfl⟩, hC_left p hxU, (hC_right p).trans hVW⟩
  rcases isEmpty_or_nonempty B with hBempty | hBne
  · have : IsEmpty X := ⟨fun x ↦ by
      obtain ⟨U, hUB, -, -⟩ := hB_basis.mem_nhds_iff.mp (univ_mem : univ ∈ 𝓝 x)
      exact hBempty.false ⟨U, hUB⟩⟩
    have : UltrametrizableSpace (ℕ → Bool) := ultrametrizable_nat_power
    exact UltrametrizableSpace.of_embedding (f := fun x : X ↦ (isEmptyElim x : ℕ → Bool))
      ⟨⟨Subsingleton.elim _ _⟩, fun x ↦ isEmptyElim x⟩
  · have : Countable B := hB_cnt.to_subtype
    obtain ⟨g, hg⟩ := exists_surjective_nat B
    let f : X → (ℕ → Bool) := fun x n ↦ decide (x ∈ (g n).val)
    have hf_cont : Continuous f := by
      refine continuous_pi fun n ↦ ?_
      have hcl : IsClopen (g n).val := hB_clop _ (g n).property
      refine continuous_discrete_rng.mpr fun bv ↦ ?_
      cases bv with
      | true =>
        have : (fun x : X ↦ decide (x ∈ (g n).val)) ⁻¹' {true} = (g n).val := by
          ext x; simp
        rw [this]
        exact hcl.isOpen
      | false =>
        have : (fun x : X ↦ decide (x ∈ (g n).val)) ⁻¹' {false} = ((g n).val)ᶜ := by
          ext x; simp
        rw [this]
        exact hcl.isClosed.isOpen_compl
    have hf_inj : Function.Injective f := by
      intro x y hxy
      by_contra hne
      obtain ⟨U, V, hUo, _, hxU, hyV, hUV⟩ := t2_separation hne
      obtain ⟨W, hWB, hxW, hWU⟩ := hB_basis.mem_nhds_iff.mp (hUo.mem_nhds hxU)
      obtain ⟨n, hn⟩ := hg ⟨W, hWB⟩
      have hfn := congrFun hxy n
      have hxn : x ∈ (g n).val := by rw [hn]; exact hxW
      have hyn : y ∉ (g n).val := by
        rw [hn]
        exact fun hyW ↦ disjoint_left.mp hUV (hWU hyW) hyV
      simp [f, hxn, hyn] at hfn
    have hf_ind : IsInducing f := by
      rw [isInducing_iff_nhds]
      intro x
      refine le_antisymm hf_cont.continuousAt.tendsto.le_comap ?_
      intro s hs
      obtain ⟨W, hWB, hxW, hWs⟩ := hB_basis.mem_nhds_iff.mp hs
      obtain ⟨n, hn⟩ := hg ⟨W, hWB⟩
      refine mem_comap.mpr ⟨(fun p : ℕ → Bool ↦ p n) ⁻¹' {true}, ?_, ?_⟩
      · have ho : IsOpen ((fun p : ℕ → Bool ↦ p n) ⁻¹' ({true} : Set Bool)) :=
          (isOpen_discrete _).preimage (continuous_apply n)
        exact ho.mem_nhds (by simp [f, hn, hxW])
      · intro y hy
        have hy' : decide (y ∈ (g n).val) = true := hy
        have : y ∈ (g n).val := of_decide_eq_true hy'
        rw [hn] at this
        exact hWs this
    have : UltrametrizableSpace (ℕ → Bool) := ultrametrizable_nat_power
    exact UltrametrizableSpace.of_embedding ⟨hf_ind, hf_inj⟩

/-- Every infinite Hausdorff space contains a countably infinite discrete subspace. -/
private theorem exists_nat_discrete_subspace [T2Space X] [Infinite X] :
    ∃ D : Set X, D.Infinite ∧ IsDiscrete D := by
  classical
  have split : ∀ U : Set X, IsOpen U → U.Infinite →
      ∃ (x : X) (V W : Set X), x ∈ V ∧ IsOpen V ∧ V ⊆ U ∧ IsOpen W ∧ W ⊆ U ∧
        W.Infinite ∧ Disjoint V W := by
    intro U hUo hUinf
    obtain ⟨a, ha⟩ := hUinf.nonempty
    obtain ⟨b, hbU, hba⟩ := (hUinf.sdiff (finite_singleton a)).nonempty
    obtain ⟨A, B, hAo, hBo, haA, hbB, hAB⟩ :=
      t2_separation (fun h ↦ hba (mem_singleton_iff.mpr h.symm))
    by_cases hU' : (U ∩ B).Infinite
    · exact ⟨a, U ∩ A, U ∩ B, ⟨ha, haA⟩, hUo.inter hAo, inter_subset_left,
        hUo.inter hBo, inter_subset_left, hU', hAB.mono inter_subset_right inter_subset_right⟩
    · have hU'' : (U \ closure (U ∩ B)).Infinite := by
        have hfin : (U ∩ B).Finite := not_infinite.mp hU'
        have hcl : closure (U ∩ B) = U ∩ B := hfin.isClosed.closure_eq
        rw [hcl]
        exact hUinf.sdiff hfin
      exact ⟨b, U ∩ B, U \ closure (U ∩ B), ⟨hbU, hbB⟩, hUo.inter hBo, inter_subset_left,
        hUo.sdiff isClosed_closure, sdiff_subset, hU'',
        disjoint_left.mpr fun z hz1 hz2 ↦ hz2.2 (subset_closure hz1)⟩
  let State := {U : Set X // IsOpen U ∧ U.Infinite}
  let step : State → X × Set X × State := fun s ↦
    let h := split s.val s.property.1 s.property.2
    (h.choose, h.choose_spec.choose,
      ⟨h.choose_spec.choose_spec.choose,
       h.choose_spec.choose_spec.choose_spec.2.2.2.1,
       h.choose_spec.choose_spec.choose_spec.2.2.2.2.2.1⟩)
  let seq : ℕ → State :=
    fun n ↦ Nat.rec ⟨univ, isOpen_univ, infinite_univ⟩ (fun _ s ↦ (step s).2.2) n
  let x : ℕ → X := fun n ↦ (step (seq n)).1
  let V : ℕ → Set X := fun n ↦ (step (seq n)).2.1
  have hstep_prop : ∀ n, x n ∈ V n ∧ IsOpen (V n) ∧ V n ⊆ (seq n).val ∧
      (seq (n + 1)).val ⊆ (seq n).val ∧ Disjoint (V n) (seq (n + 1)).val := by
    intro n
    dsimp only [x, V, seq, step]
    have h :=
      (split (seq n).val (seq n).property.1 (seq n).property.2).choose_spec.choose_spec.choose_spec
    exact ⟨h.1, h.2.1, h.2.2.1, h.2.2.2.2.1, h.2.2.2.2.2.2⟩
  have hseq_mono : ∀ {m n}, m ≤ n → (seq n).val ⊆ (seq m).val := by
    intro m n hmn
    induction hmn with
    | refl => exact Subset.rfl
    | @step k _ ih => exact (hstep_prop k).2.2.2.1.trans ih
  have hx_mem : ∀ n, x n ∈ (seq n).val := fun n ↦ (hstep_prop n).2.2.1 (hstep_prop n).1
  have hV_disj : ∀ {m n}, m ≠ n → x n ∉ V m := by
    intro m n hmn hmem
    rcases lt_or_gt_of_ne hmn with hlt | hgt
    · have hxn : x n ∈ (seq (m + 1)).val := hseq_mono (Nat.succ_le_of_lt hlt) (hx_mem n)
      exact disjoint_left.mp (hstep_prop m).2.2.2.2 hmem hxn
    · have hVm : V m ⊆ (seq (n + 1)).val :=
        (hstep_prop m).2.2.1.trans (hseq_mono (Nat.succ_le_of_lt hgt))
      exact disjoint_left.mp (hstep_prop n).2.2.2.2 (hstep_prop n).1 (hVm hmem)
  have hx_inj : Function.Injective x := by
    intro m n hmn
    by_contra hne
    exact hV_disj hne (hmn ▸ (hstep_prop m).1)
  refine ⟨range x, infinite_range_of_injective hx_inj, ?_⟩
  rw [isDiscrete_iff_discreteTopology, discreteTopology_iff_isOpen_singleton]
  rintro ⟨_, n, rfl⟩
  rw [isOpen_induced_iff]
  refine ⟨V n, (hstep_prop n).2.1, ?_⟩
  ext ⟨_, m, rfl⟩
  simp only [mem_preimage, mem_singleton_iff]
  constructor
  · intro hm
    apply Subtype.ext
    by_contra hne
    exact hV_disj (fun h ↦ hne (congrArg x h.symm)) hm
  · intro h
    have hx_eq : x m = x n := congrArg Subtype.val h
    rw [hx_eq]
    exact (hstep_prop n).1

/-- No countable non-discrete Hausdorff space is Toronto: it contains a countably infinite
discrete subspace of the same cardinality, which cannot be homeomorphic to it. -/
theorem not_torontoSpace_of_countable_t2_not_discrete [Countable X] [T2Space X]
    (h : ¬DiscreteTopology X) : ¬TorontoSpace X := by
  intro ht
  have : Infinite X := by
    by_contra hfin
    rw [not_infinite_iff_finite] at hfin
    exact h inferInstance
  obtain ⟨D, hDinf, hDdisc⟩ := exists_nat_discrete_subspace (X := X)
  have hcardX : Cardinal.mk X = Cardinal.aleph0 :=
    le_antisymm Cardinal.mk_le_aleph0 (Cardinal.aleph0_le_mk_iff.mpr inferInstance)
  have hcardD : Cardinal.mk D = Cardinal.aleph0 := by
    have : Countable D := inferInstance
    have : Infinite D := hDinf.to_subtype
    exact le_antisymm Cardinal.mk_le_aleph0 (Cardinal.aleph0_le_mk_iff.mpr inferInstance)
  obtain ⟨e⟩ := ht.out D (Cardinal.eq.mp (hcardX.trans hcardD.symm))
  have : DiscreteTopology D := isDiscrete_iff_discreteTopology.mp hDdisc
  have : DiscreteTopology X := e.isEmbedding.discreteTopology
  exact h ‹DiscreteTopology X›

/-- Every countable Čech-complete space is completely metrizable. -/
theorem completelyMetrizable_of_countable_cechComplete [Countable X] [h : CechCompleteSpace X] :
    IsCompletelyMetrizableSpace X := by
  classical
  have : T35Space X := h.t35
  have hgdelta : ∀ x : X, IsGδ ({x} : Set X) := fun x ↦ by
    have heq : ({x} : Set X) = ⋂ y : {y : X // y ≠ x}, ({y.val} : Set X)ᶜ := by
      ext z
      simp only [mem_singleton_iff, mem_iInter, mem_compl_iff, Subtype.forall]
      exact ⟨fun hzx y hy hzy ↦ hy (hzy.symm.trans hzx),
        fun hall ↦ by_contra fun hzx ↦ hall z hzx rfl⟩
    rw [heq]
    exact IsGδ.iInter_of_isOpen fun y ↦ isClosed_singleton.isOpen_compl
  have : FirstCountableTopology X := firstCountable_of_cech_of_gdelta hgdelta
  have : SecondCountableTopology X := by
    have hB_open : ∀ x : X, ∃ G : ℕ → Set X, (∀ n, IsOpen (G n) ∧ x ∈ G n) ∧
        (𝓝 x).HasBasis (fun _ ↦ True) G := by
      intro x
      obtain ⟨V, hV_bas, _⟩ := exists_antitone_basis (𝓝 x)
      choose G hGsub hGo hxG using fun n ↦ mem_nhds_iff.mp (hV_bas.mem_of_mem (trivial : True))
      refine ⟨G, fun n ↦ ⟨hGo n, hxG n⟩, ⟨fun s ↦ ?_⟩⟩
      constructor
      · intro hs
        obtain ⟨n, -, hn⟩ := hV_bas.mem_iff.mp hs
        exact ⟨n, trivial, (hGsub n).trans hn⟩
      · rintro ⟨n, -, hGn⟩
        exact mem_of_superset ((hGo n).mem_nhds (hxG n)) hGn
    choose G hG_open hG_bas using hB_open
    let base : Set (Set X) := ⋃ x : X, range (G x)
    refine ⟨⟨base, countable_iUnion fun x ↦ countable_range (G x), ?_⟩⟩
    refine le_antisymm ?_ ?_
    · rw [le_generateFrom_iff_subset_isOpen]
      rintro U hU
      obtain ⟨y, n, rfl⟩ := mem_iUnion.mp hU
      exact (hG_open y n).1
    · intro U hUo
      rw [@isOpen_iff_mem_nhds X (generateFrom base)]
      intro x hxU
      obtain ⟨n, -, hn⟩ := (hG_bas x).mem_iff.mp (hUo.mem_nhds hxU)
      have hGmem : G x n ∈ base := mem_iUnion.mpr ⟨x, n, rfl⟩
      have hGo' : @IsOpen X (generateFrom base) (G x n) := isOpen_generateFrom_of_mem hGmem
      exact @Filter.mem_of_superset X (@nhds X (generateFrom base) x) _ _
        (@IsOpen.mem_nhds X (generateFrom base) _ _ hGo' (hG_open x n).2) hn
  have : MetrizableSpace X := metrizableSpace_of_t3_secondCountable X
  let : MetricSpace X := TopologicalSpace.metrizableSpaceMetric X
  let e : X → UniformSpace.Completion X := ((↑) : X → UniformSpace.Completion X)
  have he : IsDenseEmbedding e :=
    ⟨UniformSpace.Completion.isDenseInducing_coe, UniformSpace.Completion.coe_injective X⟩
  have hg : IsGδ (range e) := CechCompleteSpace.isGδ_range he
  have : IsCompletelyMetrizableSpace (range e) := hg.isCompletelyMetrizableSpace
  let eqv : X ≃ range e := Equiv.ofInjective e he.injective
  have he_hom : X ≃ₜ range e :=
    { toEquiv := eqv
      continuous_toFun := he.continuous.subtype_mk fun x ↦ mem_range_self x
      continuous_invFun := by
        rw [he.isEmbedding.continuous_iff]
        have hcomp : e ∘ eqv.invFun = Subtype.val := by
          ext ⟨_, x, rfl⟩
          exact congrArg Subtype.val (eqv.apply_symm_apply ⟨e x, mem_range_self x⟩)
        rw [hcomp]
        exact continuous_subtypeVal }
  exact (Homeomorph.isCompletelyMetrizableSpace_iff he_hom).mpr inferInstance

/-! ### Indiscrete spaces of cardinality at least continuum -/

/-- Every indiscrete space of cardinality at least `𝔠` is arc connected (under the injective
continuous path definition). -/
theorem arcConnected_of_indiscrete_not_card_lt_continuum [IndiscreteTopology X]
    (h : ¬(Cardinal.mk X < Cardinal.continuum)) : ArcConnectedSpace X := by
  classical
  have hge : Cardinal.continuum ≤ Cardinal.mk X := le_of_not_gt h
  refine ⟨fun x y hxy ↦ ?_⟩
  have hI : Cardinal.mk (ULift.{u} unitInterval) = Cardinal.continuum := by
    rw [Cardinal.mk_uLift, Cardinal.mk_unitInterval, Cardinal.lift_continuum]
  have : Infinite X := by
    rw [← Cardinal.aleph0_le_mk_iff]
    exact Cardinal.aleph0_le_continuum.trans hge
  have hcard_compl : Cardinal.mk ({z : X | z ≠ x ∧ z ≠ y} : Set X) = Cardinal.mk X := by
    have hfin : ({x, y} : Set X).Finite := (finite_singleton x).union (finite_singleton y)
    have hlt_xy : Cardinal.mk ({x, y} : Set X) < Cardinal.mk X :=
      (Cardinal.lt_aleph0_iff_finite.mpr hfin.to_subtype).trans_le
        (Cardinal.aleph0_le_mk_iff.mpr inferInstance)
    have hdiff : ({z : X | z ≠ x ∧ z ≠ y} : Set X) = ({x, y} : Set X)ᶜ := by
      ext z; simp [not_or]
    rw [hdiff]
    exact Cardinal.mk_compl_of_infinite _ hlt_xy
  have hle : Cardinal.mk (ULift.{u} unitInterval) ≤
      Cardinal.mk ({z : X | z ≠ x ∧ z ≠ y} : Set X) := by
    rw [hI, hcard_compl]; exact hge
  obtain ⟨g0⟩ :=
    (Cardinal.le_def (ULift.{u} unitInterval) ({z : X | z ≠ x ∧ z ≠ y} : Set X)).mp hle
  let g : unitInterval → {z : X | z ≠ x ∧ z ≠ y} := fun t ↦ g0 ⟨t⟩
  have hg : Function.Injective g := fun _ _ hst ↦ congrArg ULift.down (g0.injective hst)
  let f : unitInterval → X := fun t ↦
    if t = 0 then x else if t = 1 then y else (g t).val
  have hf_cont : Continuous f := continuous_of_indiscreteTopology
  have hf_inj : Function.Injective f := by
    intro s t hst
    by_cases hs0 : s = 0 <;> by_cases ht0 : t = 0
    · exact hs0.trans ht0.symm
    · by_cases ht1 : t = 1
      · simp only [f, hs0, ht1, one_ne_zero, ↓reduceIte] at hst; exact (hxy hst).elim
      · simp only [f, hs0, ht0, ht1, ↓reduceIte] at hst; exact ((g t).property.1 hst.symm).elim
    · by_cases hs1 : s = 1
      · simp only [f, hs1, ht0, one_ne_zero, ↓reduceIte] at hst; exact (hxy hst.symm).elim
      · simp only [f, hs0, hs1, ht0, ↓reduceIte] at hst; exact ((g s).property.1 hst).elim
    · by_cases hs1 : s = 1 <;> by_cases ht1 : t = 1
      · exact hs1.trans ht1.symm
      · simp only [f, hs1, ht0, ht1, one_ne_zero, ↓reduceIte] at hst
        exact ((g t).property.2 hst.symm).elim
      · simp only [f, hs0, hs1, ht1, one_ne_zero, ↓reduceIte] at hst
        exact ((g s).property.2 hst).elim
      · simp only [f, hs0, hs1, ht0, ht1, ↓reduceIte] at hst
        exact hg (Subtype.ext hst)
  exact ⟨⟨⟨f, hf_cont⟩, by simp [f], by simp [f]⟩, hf_inj⟩

/-- Every indiscrete space of cardinality at least `𝔠` is locally arc connected. -/
theorem locallyArcConnected_of_indiscrete_not_card_lt_continuum [IndiscreteTopology X]
    (h : ¬(Cardinal.mk X < Cardinal.continuum)) : LocallyArcConnectedSpace X := by
  have : ArcConnectedSpace X := arcConnected_of_indiscrete_not_card_lt_continuum h
  refine ⟨fun x U hU hx ↦ ?_⟩
  have hUeq : U = univ := by
    rw [IndiscreteTopology.eq_top (α := X)] at hU
    rcases (isOpen_top_iff (U := U)).mp hU with rfl | rfl
    · exact hx.elim
    · rfl
  subst hUeq
  refine ⟨univ, isOpen_univ, mem_univ x, Subset.rfl, ?_⟩
  exact arcConnectedSpace_of_homeomorph (Homeomorph.Set.univ X).symm inferInstance

/-! ### Continuum cardinality lower bounds -/

/-- Every non-scattered compact Hausdorff space has cardinality at least `𝔠`. -/
theorem not_card_lt_continuum_of_compact_t2_not_scattered [CompactSpace X] [T2Space X]
    (h : ¬ScatteredSpace X) : ¬(Cardinal.mk X < Cardinal.continuum) := by
  classical
  have hS : ∃ S : Set X, S.Nonempty ∧ ∀ x ∈ S, AccPt x (𝓟 S) := by
    by_contra hno
    push Not at hno
    refine h ⟨fun s hs ↦ ?_⟩
    by_contra hne
    obtain ⟨x, hxS, hxnot⟩ := hno s (ne_empty_iff_nonempty.mp hne)
    exact hxnot (hs x hxS)
  obtain ⟨S, hSne, hSacc⟩ := hS
  let P : Set X := closure S
  have hPcl : IsClosed P := isClosed_closure
  have hPne : P.Nonempty := hSne.mono subset_closure
  have hP_two : ∀ U : Set X, IsOpen U → (U ∩ P).Nonempty →
      ∃ x y : X, x ∈ U ∩ P ∧ y ∈ U ∩ P ∧ x ≠ y := by
    intro U hUo ⟨p, hpU, hpP⟩
    obtain ⟨s, hsU, hsS⟩ := mem_closure_iff.mp hpP U hUo hpU
    obtain ⟨t, ⟨htU, htS⟩, hts⟩ := accPt_iff_nhds.mp (hSacc s hsS) U (hUo.mem_nhds hsU)
    exact ⟨s, t, ⟨hsU, subset_closure hsS⟩, ⟨htU, subset_closure htS⟩, hts.symm⟩
  have split : ∀ U : Set X, IsOpen U → (U ∩ P).Nonempty →
      ∃ V₀ V₁ : Set X, IsOpen V₀ ∧ (V₀ ∩ P).Nonempty ∧ closure V₀ ⊆ U ∧
        IsOpen V₁ ∧ (V₁ ∩ P).Nonempty ∧ closure V₁ ⊆ U ∧ Disjoint (closure V₀) (closure V₁) := by
    intro U hUo hUne
    obtain ⟨x, y, ⟨hxU, hxP⟩, ⟨hyU, hyP⟩, hxy⟩ := hP_two U hUo hUne
    obtain ⟨A, B, hAo, hBo, hxA, hyB, hAB⟩ := t2_separation hxy
    have hxUA : U ∩ A ∈ 𝓝 x := (hUo.inter hAo).mem_nhds ⟨hxU, hxA⟩
    have hyUB : U ∩ B ∈ 𝓝 y := (hUo.inter hBo).mem_nhds ⟨hyU, hyB⟩
    obtain ⟨C₀, ⟨hC₀n, hC₀cl⟩, hC₀sub⟩ := (closed_nhds_basis x).mem_iff.mp hxUA
    obtain ⟨V₀, hV₀sub, hV₀o, hxV₀⟩ := mem_nhds_iff.mp hC₀n
    have hclV₀ : closure V₀ ⊆ U ∩ A := (closure_minimal hV₀sub hC₀cl).trans hC₀sub
    obtain ⟨C₁, ⟨hC₁n, hC₁cl⟩, hC₁sub⟩ := (closed_nhds_basis y).mem_iff.mp hyUB
    obtain ⟨V₁, hV₁sub, hV₁o, hyV₁⟩ := mem_nhds_iff.mp hC₁n
    have hclV₁ : closure V₁ ⊆ U ∩ B := (closure_minimal hV₁sub hC₁cl).trans hC₁sub
    refine ⟨V₀, V₁, hV₀o, ⟨x, hxV₀, hxP⟩, hclV₀.trans inter_subset_left,
      hV₁o, ⟨y, hyV₁, hyP⟩, hclV₁.trans inter_subset_left,
      hAB.mono (hclV₀.trans inter_subset_right) (hclV₁.trans inter_subset_right)⟩
  let Node := {U : Set X // IsOpen U ∧ (U ∩ P).Nonempty}
  let leftChild : Node → Node := fun u ↦
    let h := split u.val u.property.1 u.property.2
    ⟨h.choose, h.choose_spec.choose_spec.1, h.choose_spec.choose_spec.2.1⟩
  let rightChild : Node → Node := fun u ↦
    let h := split u.val u.property.1 u.property.2
    ⟨h.choose_spec.choose, h.choose_spec.choose_spec.2.2.2.1,
      h.choose_spec.choose_spec.2.2.2.2.1⟩
  have hsplit_props : ∀ u : Node,
      closure (leftChild u).val ⊆ u.val ∧
      closure (rightChild u).val ⊆ u.val ∧
      Disjoint (closure (leftChild u).val) (closure (rightChild u).val) := by
    intro u
    dsimp only [leftChild, rightChild]
    have h := (split u.val u.property.1 u.property.2).choose_spec.choose_spec
    exact ⟨h.2.2.1, h.2.2.2.2.2.1, h.2.2.2.2.2.2⟩
  let tree : List Bool → Node := fun l ↦
    l.foldl (fun u b ↦ if b then rightChild u else leftChild u)
      ⟨univ, isOpen_univ, by simpa using hPne⟩
  have htree_snoc : ∀ (l : List Bool) (b : Bool),
      tree (l ++ [b]) = if b then rightChild (tree l) else leftChild (tree l) := by
    intro l b
    simp [tree, List.foldl_append]
  let pref : (ℕ → Bool) → ℕ → List Bool := fun f n ↦ (List.range n).map f
  have hpref_succ : ∀ (f : ℕ → Bool) (n : ℕ), pref f (n + 1) = pref f n ++ [f n] := by
    intro f n
    simp [pref, List.range_succ]
  have hbranch_ne : ∀ f : ℕ → Bool, (⋂ n : ℕ, closure (tree (pref f n)).val ∩ P).Nonempty := by
    intro f
    refine IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
      (fun n ↦ closure (tree (pref f n)).val ∩ P) ?_ ?_ ?_ ?_
    · intro n
      refine inter_subset_inter_left P ?_
      rw [hpref_succ, htree_snoc]
      cases f n
      · exact (hsplit_props (tree (pref f n))).1.trans subset_closure
      · exact (hsplit_props (tree (pref f n))).2.1.trans subset_closure
    · intro n
      exact (tree (pref f n)).property.2.mono (inter_subset_inter_left P subset_closure)
    · exact (isClosed_closure.inter hPcl).isCompact
    · intro n
      exact isClosed_closure.inter hPcl
  choose φ hφ using hbranch_ne
  have hφ_inj : Function.Injective φ := by
    intro f g hfg
    by_contra hne
    have hex : ∃ n, f n ≠ g n := by
      by_contra hall
      push Not at hall
      exact hne (funext hall)
    let n := Nat.find hex
    have hn_ne : f n ≠ g n := Nat.find_spec hex
    have hpref_eq : pref f n = pref g n := by
      simp only [pref, List.map_inj_left, List.mem_range]
      intro k hk
      exact not_not.mp (Nat.find_min hex hk)
    have hf_mem : φ f ∈ closure (tree (pref f (n + 1))).val := (mem_iInter.mp (hφ f) (n + 1)).1
    have hg_mem : φ f ∈ closure (tree (pref g (n + 1))).val := by
      rw [hfg]
      exact (mem_iInter.mp (hφ g) (n + 1)).1
    rw [hpref_succ, htree_snoc] at hf_mem hg_mem
    rw [← hpref_eq] at hg_mem
    have hdisj := (hsplit_props (tree (pref f n))).2.2
    cases hfn : f n <;> cases hgn : g n
    · exact hn_ne (hfn.trans hgn.symm)
    · rw [hfn] at hf_mem; rw [hgn] at hg_mem
      exact disjoint_left.mp hdisj hf_mem hg_mem
    · rw [hfn] at hf_mem; rw [hgn] at hg_mem
      exact disjoint_left.mp hdisj hg_mem hf_mem
    · exact hn_ne (hfn.trans hgn.symm)
  have hle : Cardinal.continuum ≤ Cardinal.mk X := by
    have hbool : Cardinal.mk (ULift.{u} (ℕ → Bool)) = Cardinal.continuum := by
      rw [Cardinal.mk_uLift]
      have hnb : Cardinal.mk (ℕ → Bool) = Cardinal.continuum.{0} := by
        rw [Cardinal.mk_arrow, Cardinal.mk_fintype, Fintype.card_bool, Cardinal.mk_denumerable,
          Nat.cast_ofNat, Cardinal.lift_uzero, Cardinal.lift_uzero, Cardinal.two_power_aleph0]
      rw [hnb, Cardinal.lift_continuum]
    rw [← hbool]
    exact Cardinal.mk_le_of_injective (f := fun f : ULift.{u} (ℕ → Bool) ↦ φ f.down)
      (fun _ _ hxy ↦ ULift.ext (hφ_inj hxy))
  exact not_lt_of_ge hle

/-- Every uncountable σ-compact metrizable space has cardinality at least `𝔠` (since some compact
piece must be uncountable, hence non-scattered). -/
theorem not_card_lt_continuum_of_sigmaCompact_metrizable_not_countable
    [SigmaCompactSpace X] [MetrizableSpace X] (h : ¬Countable X) :
    ¬(Cardinal.mk X < Cardinal.continuum) := by
  have hex : ∃ n : ℕ, ¬(compactCovering X n).Countable := by
    by_contra hall
    push Not at hall
    have huniv : (univ : Set X).Countable := by
      rw [← iUnion_compactCovering X]
      exact countable_iUnion hall
    exact h (countable_univ_iff.mp huniv)
  obtain ⟨n, hn⟩ := hex
  let K : Set X := compactCovering X n
  have : CompactSpace K := isCompact_iff_compactSpace.mp (isCompact_compactCovering X n)
  have : T2Space K := inferInstance
  have : MetrizableSpace K := inferInstance
  have : SecondCountableTopology K := by
    let := TopologicalSpace.metrizableSpaceMetric K
    exact inferInstance
  have hnot_scat : ¬ScatteredSpace K := by
    intro hscat
    have : Countable K := by
      obtain ⟨b, hb_cnt, -, hb_basis⟩ := TopologicalSpace.exists_countable_basis K
      let C : Set K := ⋃ U ∈ {U ∈ b | U.Countable}, U
      have hC_cnt : C.Countable := (hb_cnt.mono (sep_subset b _)).biUnion fun _ hU ↦ hU.2
      have hC_eq : C = univ := by
        by_contra hne
        have hcomp_ne : Cᶜ.Nonempty := nonempty_compl.mpr hne
        obtain ⟨y, hyC, W, hWnhds, hWy⟩ := scatteredSpace_iff_exists_isolated.mp hscat Cᶜ hcomp_ne
        obtain ⟨U, hUb, hyU, hUW⟩ := hb_basis.mem_nhds_iff.mp hWnhds
        have hU_sub : U ⊆ C ∪ {y} := fun z hzU ↦ by
          by_cases hzC : z ∈ C
          · exact Or.inl hzC
          · exact Or.inr (hWy ⟨hUW hzU, hzC⟩)
        have hU_cnt : U.Countable := (hC_cnt.union (countable_singleton y)).mono hU_sub
        exact hyC (mem_biUnion ⟨hUb, hU_cnt⟩ hyU)
      exact countable_univ_iff.mp (hC_eq ▸ hC_cnt)
    exact hn (countable_coe_iff.mp inferInstance)
  have hKge : ¬(Cardinal.mk K < Cardinal.continuum) :=
    not_card_lt_continuum_of_compact_t2_not_scattered hnot_scat
  intro hlt
  exact hKge (lt_of_le_of_lt (Cardinal.mk_subtype_le (· ∈ K)) hlt)

/-- No space with at least two points that admits a topological group structure has the
homeomorphism fixed-point property (left multiplication by a non-identity element has no
fixed point). -/
theorem not_homeomorphismFixedPointProperty_of_topologicalGroup_nontrivial
    [hG : AdmitsTopologicalGroupStructure X] (h : ¬Subsingleton X) :
    ¬HomeomorphismFixedPointProperty X := by
  intro hfpp
  obtain ⟨_, _⟩ := hG.out
  have : Nontrivial X := not_subsingleton_iff_nontrivial.mp h
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  let g : X := x * y⁻¹
  have hg : g ≠ 1 := fun h1 ↦ hxy (mul_inv_eq_one.mp h1)
  let e : X ≃ₜ X := Homeomorph.mulLeft g
  obtain ⟨z, hz⟩ := hfpp.out e
  have : g * z = 1 * z := by simpa [e] using hz
  exact hg (mul_right_cancel this)

end TopologyByExample.SmallPropertySets
