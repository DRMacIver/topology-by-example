/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.KolmogorovQuotient
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.UniqueSequentialLimits
import all TopologyByExample.Theorems.CoverGames
import Mathlib.SetTheory.Cardinal.Continuum
import Mathlib.Topology.Connected.PathConnected
import Mathlib.Topology.WithTopology
import Mathlib.Tactic.TypeStar

/-!
# Non-Hausdorff counterexample spaces

We construct five self-contained counterexample spaces addressing unwitnessed regions:

1. `IndiscretePairPlusPoint`: `{0, 1}_indiscrete ⊕ {2}`, a 3-point strongly locally
   homogeneous non-`T₁` space without nontrivial point stabilisers.
2. `OriginsOfSequenceLarge`: `ℕ ⊕ Set ℝ`, a locally Hausdorff, locally compact,
   first-countable, separable space with two homeomorphism orbits and cardinality `2^𝔠 > 𝔠`.
3. `CocountableUnitInterval`: `[0, 1]` with the empty set and Euclidean open sets with
   countable complement — a compact `US`, path-connected, non-totally-path-disconnected
   space in which Player II has a winning strategy in the Rothberger game.
4. `IndiscretePairPlusLeftRayInt`: `{0, 1}_indiscrete ⊕ (ℤ, left-ray)`, a countably infinite
   non-`T₀` space with countable homeomorphism group (`ℤ/2 × ℤ`).
5. `RigidRayPlusTwoPoints`: `(ω₁, closed-ray) ⊕ Bool`, a non-rigid, non-homogeneous space
   with the homeomorphism fixed-point property and without nontrivial point stabilisers.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function
open Cardinal hiding univ
open scoped unitInterval

namespace TopologyByExample

universe u

/-! ### 1. Indiscrete pair plus an isolated point -/

namespace IndiscretePairPlusPoint

/-- The disjoint union of the two-point indiscrete space and a singleton. -/
abbrev Space : Type := IndiscreteBool.{0} ⊕ Unit

instance : Nonempty Space := ⟨Sum.inr ()⟩

instance : Finite Space := inferInstance

instance : CompactSpace Space := inferInstance

theorem three_le_card : (3 : Cardinal.{0}) ≤ #Space := by
  let f : Fin 3 → Space
    | ⟨0, _⟩ => Sum.inl ⟨false⟩
    | ⟨1, _⟩ => Sum.inl ⟨true⟩
    | ⟨2, _⟩ => Sum.inr ()
  have hf : Injective f := by
    intro a b hab
    fin_cases a <;> fin_cases b <;> simp [f] at hab ⊢
  simpa using Cardinal.mk_le_of_injective hf

theorem not_t0 : ¬ T0Space Space := by
  intro h
  have hinsep : Inseparable (Sum.inl ⟨false⟩ : Space) (Sum.inl ⟨true⟩) := by
    have hi : Inseparable (⟨false⟩ : IndiscreteBool.{0}) ⟨true⟩ :=
      TopologicalSpace.indiscrete_iff_forall_inseparable.1 inferInstance _ _
    exact hi.map continuous_inl
  exact Bool.false_ne_true (congrArg IndiscreteBool.val (Sum.inl.inj hinsep.eq))

theorem not_t1 : ¬ T1Space Space := fun _ ↦ not_t0 inferInstance

theorem not_connected : ¬ ConnectedSpace Space := by
  intro h
  have hc := h.isPreconnected_univ (range Sum.inl) (range Sum.inr)
    isOpen_range_inl isOpen_range_inr
    (fun x _ ↦ by cases x with | inl a => exact Or.inl ⟨a, rfl⟩ | inr b => exact Or.inr ⟨b, rfl⟩)
    ⟨Sum.inl ⟨false⟩, trivial, ⟨_, rfl⟩⟩ ⟨Sum.inr (), trivial, ⟨_, rfl⟩⟩
  obtain ⟨_, _, ⟨_, h1⟩, ⟨_, h2⟩⟩ := hc
  exact Sum.inl_ne_inr (h1.trans h2.symm)

theorem not_preconnected : ¬ PreconnectedSpace Space := fun h ↦
  not_connected { toPreconnectedSpace := h, toNonempty := inferInstance }

private theorem isOpen_singleton_inr : IsOpen ({Sum.inr ()} : Set Space) := by
  have heq : ({Sum.inr ()} : Set Space) = range Sum.inr := by
    ext y; cases y <;> simp
  rw [heq]
  exact isOpen_range_inr

theorem stronglyLocallyHomogeneous : StronglyLocallyHomogeneousSpace Space := by
  refine ⟨fun x W hWo hxW ↦ ?_⟩
  cases x with
  | inr u =>
    refine ⟨{Sum.inr ()}, isOpen_singleton_inr, rfl, ?_, ?_⟩
    · rintro _ rfl; exact hxW
    · rintro a rfl b rfl
      exact ⟨Homeomorph.refl _, rfl, fun _ _ ↦ rfl⟩
  | inl b =>
    refine ⟨range Sum.inl, isOpen_range_inl, ⟨b, rfl⟩, ?_, ?_⟩
    · rintro _ ⟨c, rfl⟩
      have hinsep : Inseparable (Sum.inl b : Space) (Sum.inl c) :=
        (TopologicalSpace.indiscrete_iff_forall_inseparable.1 inferInstance b c).map continuous_inl
      exact (hinsep.mem_open_iff hWo).1 hxW
    · rintro _ ⟨a, rfl⟩ _ ⟨c, rfl⟩
      by_cases hac : a = c
      · subst hac; exact ⟨Homeomorph.refl _, rfl, fun _ _ ↦ rfl⟩
      · let sw : IndiscreteBool.{0} ≃ₜ IndiscreteBool.{0} :=
          { toFun := fun d ↦ ⟨!d.val⟩
            invFun := fun d ↦ ⟨!d.val⟩
            left_inv := fun ⟨d⟩ ↦ by cases d <;> rfl
            right_inv := fun ⟨d⟩ ↦ by cases d <;> rfl
            continuous_toFun := by
              rw [continuous_iff_le_induced, IndiscreteTopology.eq_top (α := IndiscreteBool.{0}),
                induced_top]
            continuous_invFun := by
              rw [continuous_iff_le_induced, IndiscreteTopology.eq_top (α := IndiscreteBool.{0}),
                induced_top] }
        refine ⟨sw.sumCongr (Homeomorph.refl Unit), ?_, fun z hz ↦ ?_⟩
        · cases a with | mk av => cases c with | mk cv =>
            cases av <;> cases cv
            · exact (hac rfl).elim
            · rfl
            · rfl
            · exact (hac rfl).elim
        · cases z with
          | inl d => exact (hz ⟨d, rfl⟩).elim
          | inr u => rfl

theorem not_nontrivialPointStabilizers :
    ¬ (∀ x : Space, ∃ e : Space ≃ₜ Space, e x = x ∧ e ≠ Homeomorph.refl Space) := by
  intro h
  obtain ⟨e, he0, hene⟩ := h (Sum.inl ⟨false⟩)
  have he_inr : e (Sum.inr ()) = Sum.inr () := by
    have ho : IsOpen ({e (Sum.inr ())} : Set Space) := by
      simpa using e.isOpenMap _ isOpen_singleton_inr
    cases hval : e (Sum.inr ()) with
    | inr u => rfl
    | inl b =>
      rw [hval] at ho
      have hinsep : Inseparable (Sum.inl b : Space) (Sum.inl ⟨!b.val⟩) :=
        (TopologicalSpace.indiscrete_iff_forall_inseparable.1 inferInstance b ⟨!b.val⟩).map
          continuous_inl
      have hmem : Sum.inl ⟨!b.val⟩ ∈ ({Sum.inl b} : Set Space) :=
        (hinsep.mem_open_iff ho).1 rfl
      cases b with | mk bv => cases bv <;> simp at hmem
  have he1 : e (Sum.inl ⟨true⟩) = Sum.inl ⟨true⟩ := by
    cases hval : e (Sum.inl ⟨true⟩) with
    | inr u =>
      exact (Sum.inl_ne_inr (e.injective (hval.trans he_inr.symm))).elim
    | inl b =>
      cases b with | mk bv =>
        cases bv
        · exact (Bool.false_ne_true.symm (congrArg IndiscreteBool.val
            (Sum.inl.inj (e.injective (hval.trans he0.symm))))).elim
        · rfl
  apply hene
  ext z
  cases z with
  | inr u => exact he_inr
  | inl b => cases b with | mk bv => cases bv <;> [exact he0; exact he1]

/-- Homeomorphism between `IndiscretePairPlusPoint.Space` and `Unit ⊕ WithTopology Bool ⊤`. -/
def equivPointPlusIndiscretePair : Space ≃ₜ (Unit ⊕ WithTopology Bool ⊤) where
  toFun := fun
    | Sum.inl b => Sum.inr (WithTopology.toTopology ⊤ b.val)
    | Sum.inr u => Sum.inl u
  invFun := fun
    | Sum.inl u => Sum.inr u
    | Sum.inr b => Sum.inl ⟨WithTopology.ofTopology b⟩
  left_inv := fun z ↦ by cases z <;> rfl
  right_inv := fun z ↦ by cases z <;> rfl
  continuous_toFun := by
    refine continuous_sum_dom.mpr ⟨?_, continuous_inl⟩
    have hind : Continuous (fun b : IndiscreteBool.{0} ↦ WithTopology.toTopology ⊤ b.val) := by
      refine continuous_def.mpr fun s hs ↦ ?_
      rw [WithTopology.isOpen_iff] at hs
      have hpre : (fun b : IndiscreteBool.{0} ↦ WithTopology.toTopology ⊤ b.val) ⁻¹' s =
          IndiscreteBool.val ⁻¹' (WithTopology.toTopology ⊤ ⁻¹' s) := rfl
      rw [hpre]
      rcases (@isOpen_top_iff Bool _).mp hs with h | h <;> rw [h]
      · exact isOpen_empty
      · exact isOpen_univ
    exact continuous_inr.comp hind
  continuous_invFun := by
    refine continuous_sum_dom.mpr ⟨continuous_inr, ?_⟩
    have hind : Continuous
        (fun b : WithTopology Bool ⊤ ↦ (⟨WithTopology.ofTopology b⟩ : IndiscreteBool.{0})) := by
      rw [continuous_iff_le_induced, IndiscreteTopology.eq_top (α := IndiscreteBool.{0}),
        induced_top]
      exact le_top
    exact continuous_inl.comp hind

theorem pointPlusIndiscretePair_stronglyLocallyHomogeneous :
    StronglyLocallyHomogeneousSpace (Unit ⊕ WithTopology Bool ⊤) :=
  (Homeomorph.stronglyLocallyHomogeneousSpace_iff equivPointPlusIndiscretePair).mp
    stronglyLocallyHomogeneous

theorem pointPlusIndiscretePair_not_nontrivialPointStabilizers :
    ¬ (∀ x : Unit ⊕ WithTopology Bool ⊤,
      ∃ e : (Unit ⊕ WithTopology Bool ⊤) ≃ₜ (Unit ⊕ WithTopology Bool ⊤),
        e x = x ∧ e ≠ Homeomorph.refl _) := by
  intro h
  apply not_nontrivialPointStabilizers
  intro x
  obtain ⟨e, hex, hene⟩ := h (equivPointPlusIndiscretePair x)
  refine ⟨(equivPointPlusIndiscretePair.trans e).trans equivPointPlusIndiscretePair.symm, ?_, ?_⟩
  · simp [hex]
  · intro heq
    apply hene
    ext y
    have := congrArg (fun f : Space ≃ₜ Space ↦
      equivPointPlusIndiscretePair (f (equivPointPlusIndiscretePair.symm y))) heq
    simpa using this

end IndiscretePairPlusPoint

/-! ### 2. Large family of origins of a convergent sequence -/

namespace OriginsOfSequenceLarge

/-- `ℕ ⊕ Set ℝ`: isolated natural numbers converging simultaneously to `2^𝔠` limit points. -/
inductive Space : Type
  /-- An isolated sequence point. -/
  | nat (n : ℕ)
  /-- One of `2^𝔠` simultaneous limit points of the sequence. -/
  | lim (α : Set ℝ)

instance : Nonempty Space := ⟨Space.nat 0⟩

instance : TopologicalSpace Space where
  IsOpen U := ∀ α : Set ℝ, Space.lim α ∈ U → {n : ℕ | Space.nat n ∉ U}.Finite
  isOpen_univ := fun _ _ ↦ by simp
  isOpen_inter U V hU hV α hα := by
    have hsub : {n : ℕ | Space.nat n ∉ U ∩ V} ⊆
        {n : ℕ | Space.nat n ∉ U} ∪ {n : ℕ | Space.nat n ∉ V} := by
      intro n hn
      by_cases h1 : Space.nat n ∈ U
      · exact Or.inr fun h2 ↦ hn ⟨h1, h2⟩
      · exact Or.inl h1
    exact ((hU α hα.1).union (hV α hα.2)).subset hsub
  isOpen_sUnion S hS α hα := by
    obtain ⟨U, hUS, hαU⟩ := mem_sUnion.mp hα
    exact (hS U hUS α hαU).subset fun n hn hU ↦ hn (mem_sUnion_of_mem hU hUS)

private def basicNbhd (α : Set ℝ) (k : ℕ) : Set Space :=
  insert (Space.lim α) (Space.nat '' Ici k)

private theorem isOpen_basicNbhd (α : Set ℝ) (k : ℕ) : IsOpen (basicNbhd α k) := by
  intro β hβ
  have hβα : β = α := by
    rcases hβ with h1 | ⟨n, _, h2⟩
    · exact Space.lim.inj h1
    · cases h2
  subst hβα
  refine (finite_Iio k).subset fun n hn ↦ ?_
  by_contra hge
  exact hn (Or.inr ⟨n, Nat.le_of_not_lt hge, rfl⟩)

private theorem isCompact_basicNbhd (α : Set ℝ) (k : ℕ) : IsCompact (basicNbhd α k) := by
  refine isCompact_of_finite_subcover fun {ι} U hUo hUcov ↦ ?_
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hUcov (mem_insert _ _))
  have hfin : {n : ℕ | Space.nat n ∉ U i₀}.Finite := hUo i₀ α hi₀
  classical
  let bad : Finset ℕ := hfin.toFinset.filter (k ≤ ·)
  have hpick : ∀ n ∈ bad, ∃ i : ι, Space.nat n ∈ U i := by
    intro n hn
    have hnk : k ≤ n := (Finset.mem_filter.mp hn).2
    exact mem_iUnion.mp (hUcov (Or.inr ⟨n, hnk, rfl⟩))
  choose f hf using hpick
  refine ⟨insert i₀ (bad.attach.image fun n ↦ f n.val n.property), fun x hx ↦ ?_⟩
  rcases hx with rfl | ⟨n, hnk, rfl⟩
  · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hi₀⟩
  · by_cases hn0 : Space.nat n ∈ U i₀
    · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hn0⟩
    · have hnbad : n ∈ bad := Finset.mem_filter.mpr ⟨hfin.mem_toFinset.mpr hn0, hnk⟩
      exact mem_iUnion₂.mpr ⟨f n hnbad, Finset.mem_insert_of_mem
        (Finset.mem_image.mpr ⟨⟨n, hnbad⟩, Finset.mem_attach _ _, rfl⟩), hf n hnbad⟩

private theorem isOpen_singleton_nat (n : ℕ) : IsOpen ({Space.nat n} : Set Space) := by
  intro α hα
  cases hα

theorem t1Space : T1Space Space := by
  refine ⟨fun x ↦ isOpen_compl_iff.mp fun α _ ↦ ?_⟩
  cases x with
  | nat n =>
    refine (finite_singleton n).subset fun m hm ↦ ?_
    simp only [mem_ofPred_eq, mem_compl_iff, mem_singleton_iff, not_not] at hm
    exact Space.nat.inj hm
  | lim β =>
    exact finite_empty.subset fun m hm ↦ by
      simp only [mem_ofPred_eq, mem_compl_iff, mem_singleton_iff, not_not] at hm
      cases hm

theorem not_t2Space : ¬ T2Space Space := by
  intro h
  obtain ⟨U, V, hUo, hVo, h0U, h1V, hUV⟩ :=
    t2_separation (show Space.lim (∅ : Set ℝ) ≠ Space.lim univ by
      intro he; exact Set.empty_ne_univ (Space.lim.inj he))
  have hfin : ({n : ℕ | Space.nat n ∉ U} ∪ {n : ℕ | Space.nat n ∉ V}).Finite :=
    (hUo ∅ h0U).union (hVo univ h1V)
  obtain ⟨n, hn⟩ := hfin.exists_notMem
  have hnU : Space.nat n ∈ U := by by_contra h; exact hn (Or.inl h)
  have hnV : Space.nat n ∈ V := by by_contra h; exact hn (Or.inr h)
  exact Set.disjoint_left.mp hUV hnU hnV

theorem locallyHausdorffSpace : LocallyHausdorffSpace Space := by
  refine ⟨fun x ↦ ?_⟩
  cases x with
  | nat n =>
    refine ⟨{Space.nat n}, (isOpen_singleton_nat n).mem_nhds rfl, ?_⟩
    have : Subsingleton ({Space.nat n} : Set Space) :=
      ⟨fun a b ↦ Subtype.ext (a.property.trans b.property.symm)⟩
    infer_instance
  | lim α =>
    refine ⟨basicNbhd α 0, (isOpen_basicNbhd α 0).mem_nhds (mem_insert _ _), ⟨fun a b hab ↦ ?_⟩⟩
    cases ha : a.val with
    | nat n =>
      refine ⟨(Subtype.val : basicNbhd α 0 → Space) ⁻¹' {Space.nat n},
        (Subtype.val : basicNbhd α 0 → Space) ⁻¹' {Space.nat n}ᶜ,
        (isOpen_singleton_nat n).preimage continuous_subtypeVal,
        (t1Space.t1 (Space.nat n)).isOpen_compl.preimage continuous_subtypeVal,
        ha, fun h ↦ hab (Subtype.ext (ha.trans h.symm)),
        disjoint_compl_right.preimage _⟩
    | lim β =>
      have hβα : β = α := by
        rcases a.property with h1 | ⟨_, _, h2⟩
        · exact Space.lim.inj (ha.symm.trans h1)
        · exact Space.noConfusion (h2.trans ha)
      cases hb : b.val with
      | nat m =>
        refine ⟨(Subtype.val : basicNbhd α 0 → Space) ⁻¹' {Space.nat m}ᶜ,
          (Subtype.val : basicNbhd α 0 → Space) ⁻¹' {Space.nat m},
          (t1Space.t1 (Space.nat m)).isOpen_compl.preimage continuous_subtypeVal,
          (isOpen_singleton_nat m).preimage continuous_subtypeVal,
          fun h ↦ Space.noConfusion (ha.symm.trans h), hb,
          disjoint_compl_left.preimage _⟩
      | lim γ =>
        have hγα : γ = α := by
          rcases b.property with h1 | ⟨_, _, h2⟩
          · exact Space.lim.inj (hb.symm.trans h1)
          · exact Space.noConfusion (h2.trans hb)
        exact (hab (Subtype.ext (by rw [ha, hb, hβα, hγα]))).elim

theorem locallyCompactSpace : LocallyCompactSpace Space := by
  refine ⟨fun x s hs ↦ ?_⟩
  obtain ⟨U, hUs, hUo, hxU⟩ := mem_nhds_iff.mp hs
  cases x with
  | nat n =>
    exact ⟨{Space.nat n}, (isOpen_singleton_nat n).mem_nhds rfl,
      singleton_subset_iff.mpr (hUs hxU), isCompact_singleton⟩
  | lim α =>
    obtain ⟨M, hM⟩ := (hUo α hxU).bddAbove
    refine ⟨basicNbhd α (M + 1), (isOpen_basicNbhd α (M + 1)).mem_nhds (mem_insert _ _), ?_,
      isCompact_basicNbhd α (M + 1)⟩
    rintro y (rfl | ⟨n, hn, rfl⟩)
    · exact hUs hxU
    · apply hUs
      by_contra hnot
      have h1 : M + 1 ≤ n := hn
      have h2 : n ≤ M := hM hnot
      omega

theorem firstCountableTopology : FirstCountableTopology Space := by
  refine ⟨fun x ↦ ?_⟩
  cases x with
  | nat n =>
    have : 𝓝 (Space.nat n) = pure (Space.nat n) :=
      le_antisymm (le_pure_iff.mpr ((isOpen_singleton_nat n).mem_nhds rfl)) (pure_le_nhds _)
    rw [this]
    infer_instance
  | lim α =>
    have hbasis : (𝓝 (Space.lim α)).HasBasis (fun _ : ℕ ↦ True) (basicNbhd α) := by
      refine ⟨fun s ↦ ⟨fun hs ↦ ?_, fun ⟨k, _, hks⟩ ↦
        mem_of_superset ((isOpen_basicNbhd α k).mem_nhds (mem_insert _ _)) hks⟩⟩
      obtain ⟨U, hUs, hUo, hαU⟩ := mem_nhds_iff.mp hs
      obtain ⟨M, hM⟩ := (hUo α hαU).bddAbove
      refine ⟨M + 1, trivial, fun y hy ↦ ?_⟩
      rcases hy with rfl | ⟨n, hn, rfl⟩
      · exact hUs hαU
      · apply hUs
        by_contra hnot
        have h1 : M + 1 ≤ n := hn
        have h2 : n ≤ M := hM hnot
        omega
    exact hbasis.isCountablyGenerated

theorem separableSpace : SeparableSpace Space := by
  refine ⟨⟨range Space.nat, countable_range _, fun x ↦ ?_⟩⟩
  rw [mem_closure_iff]
  intro U hUo hxU
  cases x with
  | nat n => exact ⟨Space.nat n, hxU, mem_range_self n⟩
  | lim α =>
    obtain ⟨n, hn⟩ := (hUo α hxU).exists_notMem
    exact ⟨Space.nat n, not_not.mp hn, mem_range_self n⟩

private def mapNat (f : ℕ ≃ ℕ) : Space → Space
  | Space.nat n => Space.nat (f n)
  | Space.lim α => Space.lim α

private def mapLim (f : Set ℝ ≃ Set ℝ) : Space → Space
  | Space.nat n => Space.nat n
  | Space.lim α => Space.lim (f α)

theorem finitelyManyOrbitsSpace : FinitelyManyOrbitsSpace Space := by
  let f : Bool → Quotient (homeoOrbitSetoid Space)
    | false => Quotient.mk _ (Space.nat 0)
    | true => Quotient.mk _ (Space.lim ∅)
  have hf_surj : Surjective f := by
    intro q
    obtain ⟨x, rfl⟩ := Quotient.exists_rep q
    cases x with
    | nat n =>
      refine ⟨false, Quotient.sound ?_⟩
      let sw : ℕ ≃ ℕ := Equiv.swap 0 n
      have hcont : Continuous (mapNat sw) := by
        refine continuous_def.mpr fun U hUo α hα ↦ ?_
        have hfin : {m : ℕ | Space.nat m ∉ U}.Finite := hUo α hα
        exact hfin.preimage sw.injective.injOn
      let e : Space ≃ₜ Space :=
        { toFun := mapNat sw
          invFun := mapNat sw
          left_inv := fun z ↦ by cases z <;> simp [mapNat, sw]
          right_inv := fun z ↦ by cases z <;> simp [mapNat, sw]
          continuous_toFun := hcont
          continuous_invFun := hcont }
      exact ⟨e, by simp [e, mapNat, sw]⟩
    | lim α =>
      refine ⟨true, Quotient.sound ?_⟩
      let sw : Set ℝ ≃ Set ℝ := Equiv.swap ∅ α
      have hcont : Continuous (mapLim sw) := by
        refine continuous_def.mpr fun U hUo β hβ ↦ ?_
        exact hUo (sw β) hβ
      let e : Space ≃ₜ Space :=
        { toFun := mapLim sw
          invFun := mapLim sw
          left_inv := fun z ↦ by cases z <;> simp [mapLim, sw]
          right_inv := fun z ↦ by cases z <;> simp [mapLim, sw]
          continuous_toFun := hcont
          continuous_invFun := hcont }
      exact ⟨e, by simp [e, mapLim, sw]⟩
  exact ⟨Finite.of_surjective f hf_surj⟩

theorem not_card_le_continuum : ¬ (#Space ≤ continuum) := by
  intro hle
  have h1 : (2 : Cardinal.{0}) ^ continuum ≤ #Space := by
    have hinj : Injective Space.lim := fun _ _ h ↦ Space.lim.inj h
    have := Cardinal.mk_le_of_injective hinj
    rwa [Cardinal.mk_set, Cardinal.mk_real] at this
  exact not_lt_of_ge (h1.trans hle) (Cardinal.cantor continuum)

theorem card_le_two_pow_continuum : #Space ≤ (2 : Cardinal.{0}) ^ continuum := by
  let e : Space ≃ ℕ ⊕ Set ℝ :=
    { toFun := fun | Space.nat n => Sum.inl n | Space.lim α => Sum.inr α
      invFun := fun | Sum.inl n => Space.nat n | Sum.inr α => Space.lim α
      left_inv := fun z ↦ by cases z <;> rfl
      right_inv := fun z ↦ by cases z <;> rfl }
  have heq : #Space = ℵ₀ + (2 : Cardinal.{0}) ^ continuum := by
    rw [Cardinal.mk_congr e, Cardinal.mk_sum, Cardinal.lift_id, Cardinal.lift_id,
      Cardinal.mk_nat, Cardinal.mk_set, Cardinal.mk_real]
  rw [heq]
  have hle : ℵ₀ ≤ (2 : Cardinal.{0}) ^ continuum :=
    (Cardinal.aleph0_lt_continuum.trans (Cardinal.cantor _)).le
  rw [Cardinal.add_eq_right hle hle]

theorem not_connected : ¬ ConnectedSpace Space := by
  intro h
  have hc := h.isPreconnected_univ {Space.nat 0} {Space.nat 0}ᶜ
    (isOpen_singleton_nat 0) (t1Space.t1 (Space.nat 0)).isOpen_compl
    (fun x _ ↦ by by_cases hx : x = Space.nat 0 <;> [exact Or.inl hx; exact Or.inr hx])
    ⟨Space.nat 0, trivial, rfl⟩ ⟨Space.nat 1, trivial, by simp⟩
  obtain ⟨x, _, h1, h2⟩ := hc
  exact h2 h1

theorem not_preconnected : ¬ PreconnectedSpace Space := fun h ↦
  not_connected { toPreconnectedSpace := h, toNonempty := inferInstance }

end OriginsOfSequenceLarge

/-! ### 3. Cocountable coarsening of the unit interval -/

namespace CocountableUnitInterval

/-- The unit interval `[0, 1]` with topology: `∅` and Euclidean open sets with countable
complement. -/
@[ext]
structure Space where
  /-- The underlying point of `[0, 1]`. -/
  val : I

instance : Nonempty Space := ⟨⟨0⟩⟩

instance : TopologicalSpace Space where
  IsOpen U := U = ∅ ∨ (IsOpen (Space.mk ⁻¹' U) ∧ (Space.mk ⁻¹' U)ᶜ.Countable)
  isOpen_univ := Or.inr ⟨isOpen_univ, by simp⟩
  isOpen_inter U V hU hV := by
    rcases hU with rfl | ⟨hUo, hUc⟩
    · exact Or.inl (empty_inter V)
    rcases hV with rfl | ⟨hVo, hVc⟩
    · exact Or.inl (inter_empty U)
    exact Or.inr ⟨hUo.inter hVo, by rw [preimage_inter, compl_inter]; exact hUc.union hVc⟩
  isOpen_sUnion S hS := by
    by_cases hne : ∃ U ∈ S, U.Nonempty
    · obtain ⟨U₀, hU₀S, hU₀ne⟩ := hne
      have hU₀ : IsOpen (Space.mk ⁻¹' U₀) ∧ (Space.mk ⁻¹' U₀)ᶜ.Countable :=
        (hS U₀ hU₀S).resolve_left hU₀ne.ne_empty
      refine Or.inr ⟨?_, ?_⟩
      · rw [preimage_sUnion]
        refine isOpen_biUnion fun U hUS ↦ ?_
        rcases hS U hUS with rfl | ⟨hUo, _⟩
        · exact isOpen_empty
        · exact hUo
      · exact hU₀.2.mono (compl_subset_compl.mpr (preimage_mono (subset_sUnion_of_mem hU₀S)))
    · left
      push Not at hne
      exact sUnion_eq_empty.mpr hne

/-- The continuous identity from Euclidean `[0, 1]` to `CocountableUnitInterval.Space`. -/
def ofI : C(I, Space) :=
  ⟨Space.mk, continuous_def.mpr fun U hU ↦ by
    rcases hU with rfl | ⟨hUo, _⟩
    · exact isOpen_empty
    · exact hUo⟩

private theorem bijective_ofI : Bijective ofI :=
  ⟨fun _ _ h ↦ congrArg Space.val h, fun x ↦ ⟨x.val, rfl⟩⟩

theorem compactSpace : CompactSpace Space :=
  bijective_ofI.surjective.compactSpace ofI.continuous

theorem card_eq_continuum : #Space = continuum := by
  let e : Space ≃ I :=
    { toFun := Space.val, invFun := Space.mk, left_inv := fun _ ↦ rfl, right_inv := fun _ ↦ rfl }
  rw [Cardinal.mk_congr e, Cardinal.mk_Icc_real (by norm_num : (0 : ℝ) < 1)]

theorem t1Space : T1Space Space := by
  refine ⟨fun x ↦ isOpen_compl_iff.mp (Or.inr ⟨?_, ?_⟩)⟩
  · have : Space.mk ⁻¹' ({x}ᶜ : Set Space) = ({x.val}ᶜ : Set I) := by
      ext t; simp [Space.ext_iff]
    rw [this]
    exact isClosed_singleton.isOpen_compl
  · have : (Space.mk ⁻¹' ({x}ᶜ : Set Space))ᶜ = {x.val} := by
      ext t; simp [Space.ext_iff]
    rw [this]
    exact countable_singleton _

theorem not_t2Space : ¬ T2Space Space := by
  intro h
  obtain ⟨U, V, hUo, hVo, h0U, h1V, hUV⟩ :=
    t2_separation (show (⟨0⟩ : Space) ≠ ⟨1⟩ by intro he; exact zero_ne_one (congrArg Space.val he))
  have hUc : (Space.mk ⁻¹' U)ᶜ.Countable :=
    (hUo.resolve_left (Set.ne_empty_iff_nonempty.mpr ⟨_, h0U⟩)).2
  have hVc : (Space.mk ⁻¹' V)ᶜ.Countable :=
    (hVo.resolve_left (Set.ne_empty_iff_nonempty.mpr ⟨_, h1V⟩)).2
  have hunc : ¬ Countable (I : Set ℝ) := by
    intro hc
    have hcard : #(Icc (0 : ℝ) 1) ≤ ℵ₀ := Cardinal.mk_le_aleph0
    rw [Cardinal.mk_Icc_real (by norm_num : (0 : ℝ) < 1)] at hcard
    exact not_lt_of_ge hcard Cardinal.aleph0_lt_continuum
  have hcov : (univ : Set I) ⊆ (Space.mk ⁻¹' U)ᶜ ∪ (Space.mk ⁻¹' V)ᶜ := by
    intro t _
    by_contra hnot
    rcases not_or.mp hnot with ⟨h1, h2⟩
    exact Set.disjoint_left.mp hUV (not_not.mp h1) (not_not.mp h2)
  exact hunc (countable_univ_iff.mp ((hUc.union hVc).mono hcov))

theorem pathConnectedSpace : PathConnectedSpace Space :=
  have : PathConnectedSpace I :=
    isPathConnected_iff_pathConnectedSpace.mp
      ((convex_Icc (0 : ℝ) 1).isPathConnected ⟨0, unitInterval.zero_mem⟩)
  bijective_ofI.surjective.pathConnectedSpace ofI.continuous

theorem pathPreconnectedSpace : PathPreconnectedSpace Space := ⟨pathConnectedSpace.joined⟩

theorem not_totallyPathDisconnected : ¬ TotallyPathDisconnectedSpace Space := fun h ↦
  zero_ne_one (congrArg Space.val (h.eq_of_joined ⟨0⟩ ⟨1⟩ (pathConnectedSpace.joined ⟨0⟩ ⟨1⟩)))

theorem uniqueSequentialLimitsSpace : UniqueSequentialLimitsSpace Space := by
  refine ⟨fun {f x y} hfx hfy ↦ ?_⟩
  have ht_eucl : ∀ z : Space, Tendsto f atTop (𝓝 z) →
      Tendsto (fun n ↦ (f n).val) atTop (𝓝 z.val) := by
    intro z hfz
    by_contra hnot
    rw [Metric.tendsto_nhds] at hnot
    push Not at hnot
    obtain ⟨ε, hε, hfreq⟩ := hnot
    obtain ⟨φ, hφ_mono, hφ_far⟩ := Filter.extraction_of_frequently_atTop hfreq
    obtain ⟨w, -, ψ, hψ_mono, hψ_lim⟩ := isCompact_univ.tendsto_subseq
      (x := fun n ↦ (f (φ n)).val) (fun _ ↦ mem_univ _)
    have hw_ne : w ≠ z.val := by
      intro hwz
      obtain ⟨k, hk⟩ := (Metric.tendsto_nhds.mp hψ_lim ε hε).exists
      dsimp only [Function.comp_apply] at hk
      have hfar := hφ_far (ψ k)
      rw [hwz] at hk
      linarith
    let C : Set I := insert w (range fun k ↦ (f (φ (ψ k))).val)
    have hCc : C.Countable := (countable_range _).insert w
    have hCcl : IsClosed C := hψ_lim.isCompact_insert_range.isClosed
    have hznotC : z.val ∉ C := by
      rintro (rfl | ⟨k, hk⟩)
      · exact hw_ne rfl
      · dsimp only at hk
        have hfar := hφ_far (ψ k)
        rw [hk, dist_self] at hfar
        linarith
    let U : Set Space := Space.mk '' Cᶜ
    have hpre : Space.mk ⁻¹' U = Cᶜ := by
      ext t; simp [U, Space.ext_iff]
    have hUo : IsOpen U := Or.inr ⟨hpre.symm ▸ hCcl.isOpen_compl, by rwa [hpre, compl_compl]⟩
    have hzU : z ∈ U := ⟨z.val, hznotC, rfl⟩
    obtain ⟨N, hN⟩ := eventually_atTop.mp (hfz.eventually (hUo.mem_nhds hzU))
    have hge : N ≤ φ (ψ N) := le_trans (hψ_mono.id_le N) (hφ_mono.id_le (ψ N))
    obtain ⟨t, htC, ht_eq⟩ := hN (φ (ψ N)) hge
    have hteq : t = (f (φ (ψ N))).val := congrArg Space.val ht_eq
    exact htC (hteq ▸ Or.inr ⟨N, rfl⟩)
  exact Space.ext (tendsto_nhds_unique (ht_eucl x hfx) (ht_eucl y hfy))

private theorem compl_countable_of_nonempty_open {u : Set Space} (ho : IsOpen u)
    (hne : u.Nonempty) : uᶜ.Countable := by
  have hc' := (ho.resolve_left hne.ne_empty).2
  have himg : uᶜ = Space.mk '' (Space.mk ⁻¹' u)ᶜ := by
    ext x
    exact ⟨fun hx ↦ ⟨x.val, hx, rfl⟩, fun ⟨t, ht, htx⟩ ↦ htx ▸ ht⟩
  exact himg ▸ hc'.image Space.mk

theorem strategicallyRothberger : CoverGames.Wins .point .one .history Space := by
  classical
  have hpick0 : ∀ U : Set (Set Space), CoverGames.Legal .point U →
      ∃ u ∈ U, u.Nonempty := by
    intro U hU
    obtain ⟨u, hu, hx⟩ := hU.2.2.2 {⟨0⟩} ⟨⟨0⟩, rfl⟩
    exact ⟨u, hu, ⟨0⟩, hx rfl⟩
  let firstOpen (U : Set (Set Space)) : Set Space :=
    if h : CoverGames.Legal .point U then (hpick0 U h).choose else ∅
  let enumCompl (U : Set (Set Space)) : ℕ → Space :=
    if h : CoverGames.Legal .point U then
      let u0 := (hpick0 U h).choose
      have hc : u0ᶜ.Countable := compl_countable_of_nonempty_open
        (h.2.1 u0 (hpick0 U h).choose_spec.1) (hpick0 U h).choose_spec.2
      if hne : u0ᶜ.Nonempty then (hc.exists_eq_range hne).choose else fun _ ↦ ⟨0⟩
    else fun _ ↦ ⟨0⟩
  let pickPoint (U : Set (Set Space)) (x : Space) : Set Space :=
    if h : CoverGames.Legal .point U then (h.2.2.2 {x} ⟨x, rfl⟩).choose else ∅
  let F : (ℕ → Set (Set Space)) → ℕ → Set (Set Space) := fun U n ↦
    match n with
    | 0 => {firstOpen (U 0)}
    | k + 1 => {pickPoint (U (k + 1)) (enumCompl (U 0) k)}
  refine ⟨F, ?_, ?_⟩
  · intro U V n hUV
    cases n with
    | zero =>
      simp only [F, hUV 0 le_rfl]
    | succ k =>
      simp only [F, hUV 0 (Nat.zero_le _), hUV (k + 1) le_rfl]
  · intro U hU
    refine ⟨fun n ↦ ?_, ?_⟩
    · cases n with
      | zero =>
        refine ⟨singleton_subset_iff.mpr ?_, firstOpen (U 0), rfl⟩
        dsimp only [firstOpen]
        rw [dite_eq_left (hU 0)]
        exact (hpick0 (U 0) (hU 0)).choose_spec.1
      | succ k =>
        refine ⟨singleton_subset_iff.mpr ?_, pickPoint (U (k + 1)) (enumCompl (U 0) k), rfl⟩
        dsimp only [pickPoint]
        rw [dite_eq_left (hU (k + 1))]
        exact ((hU (k + 1)).2.2.2 _ ⟨_, rfl⟩).choose_spec.1
    · rintro _ ⟨x, rfl⟩
      by_cases hx0 : x ∈ firstOpen (U 0)
      · exact ⟨firstOpen (U 0), mem_iUnion.mpr ⟨0, mem_singleton _⟩, singleton_subset_iff.mpr hx0⟩
      · have hne : (firstOpen (U 0))ᶜ.Nonempty := ⟨x, hx0⟩
        have hmem_range : x ∈ range (enumCompl (U 0)) := by
          dsimp only [enumCompl, firstOpen] at hx0 hne ⊢
          rw [dite_eq_left (hU 0)] at hx0 hne ⊢
          rw [dite_eq_left hne]
          have hspec := ((compl_countable_of_nonempty_open
            ((hU 0).2.1 _ (hpick0 (U 0) (hU 0)).choose_spec.1)
            (hpick0 (U 0) (hU 0)).choose_spec.2).exists_eq_range hne).choose_spec
          rw [← hspec]
          exact hx0
        obtain ⟨k, hk⟩ := hmem_range
        refine ⟨pickPoint (U (k + 1)) (enumCompl (U 0) k),
          mem_iUnion.mpr ⟨k + 1, mem_singleton _⟩, ?_⟩
        dsimp only [pickPoint]
        rw [dite_eq_left (hU (k + 1)), hk]
        exact ((hU (k + 1)).2.2.2 {x} ⟨x, rfl⟩).choose_spec.2

theorem separableSpace : SeparableSpace Space := by
  obtain ⟨s, hs_count, hs_dense⟩ := TopologicalSpace.exists_countable_dense I
  refine ⟨⟨ofI '' s, hs_count.image _, fun x ↦ mem_closure_iff.mpr fun U hUo hxU ↦ ?_⟩⟩
  have hpre : IsOpen (ofI ⁻¹' U) := hUo.preimage ofI.continuous
  obtain ⟨t, htU, hts⟩ := mem_closure_iff.mp (hs_dense x.val) (ofI ⁻¹' U) hpre hxU
  exact ⟨ofI t, htU, t, hts, rfl⟩

end CocountableUnitInterval

/-! ### 4. Indiscrete pair plus left-ray integers -/

namespace IndiscretePairPlusLeftRayInt

/-- The integers with the left-ray topology: open sets are `∅`, `univ`, and `{k | k < n}`. -/
@[ext]
structure LeftRayInt where
  /-- The underlying integer. -/
  val : ℤ

instance : Nonempty LeftRayInt := ⟨⟨0⟩⟩

instance : Countable LeftRayInt :=
  Function.Injective.countable (f := LeftRayInt.val) (fun _ _ h ↦ LeftRayInt.ext h)

instance : Infinite LeftRayInt :=
  Infinite.of_injective LeftRayInt.mk (fun _ _ h ↦ congrArg LeftRayInt.val h)

instance : TopologicalSpace LeftRayInt where
  IsOpen U := ∀ a b : LeftRayInt, a ∈ U → b.val ≤ a.val → b ∈ U
  isOpen_univ := fun _ _ _ _ ↦ trivial
  isOpen_inter U V hU hV a b ha hba := ⟨hU a b ha.1 hba, hV a b ha.2 hba⟩
  isOpen_sUnion S hS a b ha hba := by
    obtain ⟨U, hUS, haU⟩ := mem_sUnion.mp ha
    exact mem_sUnion_of_mem (hS U hUS a b haU hba) hUS

/-- `{0, 1}_indiscrete ⊕ (ℤ, left-ray)`. -/
abbrev Space : Type := IndiscreteBool.{0} ⊕ LeftRayInt

instance : Nonempty Space := ⟨Sum.inr ⟨0⟩⟩

instance : Countable Space := inferInstance

instance : Infinite Space := inferInstance

theorem not_finite : ¬ Finite Space := not_finite_iff_infinite.mpr inferInstance

theorem not_t0 : ¬ T0Space Space := by
  intro h
  have hinsep : Inseparable (Sum.inl ⟨false⟩ : Space) (Sum.inl ⟨true⟩) :=
    (TopologicalSpace.indiscrete_iff_forall_inseparable.1 inferInstance _ _).map continuous_inl
  exact Bool.false_ne_true (congrArg IndiscreteBool.val (Sum.inl.inj hinsep.eq))

theorem not_connected : ¬ ConnectedSpace Space := by
  intro h
  have hc := h.isPreconnected_univ (range Sum.inl) (range Sum.inr)
    isOpen_range_inl isOpen_range_inr
    (fun x _ ↦ by cases x with | inl a => exact Or.inl ⟨a, rfl⟩ | inr b => exact Or.inr ⟨b, rfl⟩)
    ⟨Sum.inl ⟨false⟩, trivial, ⟨_, rfl⟩⟩ ⟨Sum.inr ⟨0⟩, trivial, ⟨_, rfl⟩⟩
  obtain ⟨_, _, ⟨_, h1⟩, ⟨_, h2⟩⟩ := hc
  exact Sum.inl_ne_inr (h1.trans h2.symm)

theorem not_preconnected : ¬ PreconnectedSpace Space := fun h ↦
  not_connected { toPreconnectedSpace := h, toNonempty := inferInstance }

theorem countableHomeomorphismGroup : CountableHomeomorphismGroup Space := by
  have hle_iff (a b : LeftRayInt) : a.val ≤ b.val ↔ (Sum.inr a : Space) ⤳ Sum.inr b := by
    rw [specializes_iff_forall_open]
    constructor
    · intro hab U hUo hbU
      have hU' : IsOpen (Sum.inr ⁻¹' U : Set LeftRayInt) := hUo.preimage continuous_inr
      exact hU' b a hbU hab
    · intro h
      let U : Set Space := Sum.inr '' {c : LeftRayInt | c.val ≤ b.val}
      have hUo : IsOpen U := isOpen_sum_iff.mpr ⟨by simp [U], by
        intro c d hc hdc
        obtain ⟨e, he, hed⟩ := hc
        have hce : e = c := Sum.inr.inj hed
        exact ⟨d, hdc.trans (hce ▸ he), rfl⟩⟩
      obtain ⟨c, hc, hca⟩ := h U hUo ⟨b, show b.val ≤ b.val from le_rfl, rfl⟩
      exact (Sum.inr.inj hca) ▸ hc
  have h_inr_t0 : ∀ a b : LeftRayInt, Inseparable (Sum.inr a : Space) (Sum.inr b) → a = b := by
    intro a b hab
    have h1 := (hle_iff a b).mpr hab.specializes
    have h2 := (hle_iff b a).mpr hab.symm.specializes
    exact LeftRayInt.ext (le_antisymm h1 h2)
  let inv : (Space ≃ₜ Space) → Bool × ℤ := fun e ↦
    ((match e (Sum.inl ⟨false⟩) with | Sum.inl b => b.val | Sum.inr _ => false),
     (match e (Sum.inr ⟨0⟩) with | Sum.inr z => z.val | Sum.inl _ => 0))
  have h_pres_inl (e : Space ≃ₜ Space) (b : IndiscreteBool.{0}) :
      ∃ c : IndiscreteBool.{0}, e (Sum.inl b) = Sum.inl c := by
    have hinsep : Inseparable (e (Sum.inl b)) (e (Sum.inl ⟨!b.val⟩)) :=
      ((TopologicalSpace.indiscrete_iff_forall_inseparable.1 inferInstance b ⟨!b.val⟩).map
        continuous_inl).map e.continuous
    cases h1 : e (Sum.inl b) with
    | inl c => exact ⟨c, rfl⟩
    | inr a =>
      cases h2 : e (Sum.inl ⟨!b.val⟩) with
      | inl c =>
        have : Sum.inl c ∈ range (Sum.inr : LeftRayInt → Space) :=
          ((h1 ▸ h2 ▸ hinsep).mem_open_iff isOpen_range_inr).1 ⟨a, rfl⟩
        obtain ⟨_, he⟩ := this
        exact (Sum.inr_ne_inl he).elim
      | inr a' =>
        have haa' : a = a' := h_inr_t0 a a' (h1 ▸ h2 ▸ hinsep)
        have hneq : (Sum.inl b : Space) ≠ Sum.inl ⟨!b.val⟩ := by
          intro h; cases b with | mk bv => cases bv <;> simp at h
        exact (hneq (e.injective (h1.trans (by rw [haa', h2])))).elim
  have h_pres_inr (e : Space ≃ₜ Space) (a : LeftRayInt) :
      ∃ c : LeftRayInt, e (Sum.inr a) = Sum.inr c := by
    cases h1 : e (Sum.inr a) with
    | inr c => exact ⟨c, rfl⟩
    | inl c =>
      obtain ⟨d, hd⟩ := h_pres_inl e.symm c
      have := e.symm_apply_apply (Sum.inr a)
      rw [h1, hd] at this
      exact (Sum.inl_ne_inr this).elim
  have h_step (e : Space ≃ₜ Space) : ∀ k : ℤ,
      ∃ z : ℤ, e (Sum.inr ⟨k⟩) = Sum.inr ⟨z⟩ ∧
        ∀ m : ℤ, e (Sum.inr ⟨m⟩) = Sum.inr ⟨z + (m - k)⟩ := by
    choose g hg using h_pres_inr e
    have hg_mono : ∀ a b : ℤ, a ≤ b ↔ (g ⟨a⟩).val ≤ (g ⟨b⟩).val := fun a b ↦ by
      rw [hle_iff ⟨a⟩ ⟨b⟩, hle_iff (g ⟨a⟩) (g ⟨b⟩), ← hg ⟨a⟩, ← hg ⟨b⟩]
      exact ⟨fun h ↦ h.map e.continuous,
        fun h ↦ by simpa using h.map e.symm.continuous⟩
    have hg_surj : Surjective (fun m : ℤ ↦ (g ⟨m⟩).val) := by
      intro z
      obtain ⟨a, ha⟩ := h_pres_inr e.symm ⟨z⟩
      refine ⟨a.val, ?_⟩
      have h1 := hg a
      have h2 : e (Sum.inr a) = Sum.inr ⟨z⟩ := by
        rw [← ha, e.apply_symm_apply]
      exact congrArg LeftRayInt.val (Sum.inr.inj (h1.symm.trans h2))
    have hg_succ (m : ℤ) : (g ⟨m + 1⟩).val = (g ⟨m⟩).val + 1 := by
      have hlt : (g ⟨m⟩).val < (g ⟨m + 1⟩).val := by
        refine lt_of_le_of_ne ((hg_mono m (m + 1)).mp (by omega)) fun heq ↦ ?_
        have hle := (hg_mono (m + 1) m).mpr heq.ge
        omega
      by_contra hne
      have hmid : (g ⟨m⟩).val + 1 < (g ⟨m + 1⟩).val := by omega
      obtain ⟨r, hr⟩ := hg_surj ((g ⟨m⟩).val + 1)
      dsimp only at hr
      have hr1 : m < r := lt_of_le_of_ne ((hg_mono m r).mpr (by omega)) (by
        intro hmr; subst hmr; omega)
      have hr2 : r < m + 1 := lt_of_le_of_ne ((hg_mono r (m + 1)).mpr (by omega)) (by
        intro hmr; subst hmr; omega)
      omega
    have hg_trans (m : ℤ) : (g ⟨m⟩).val = (g ⟨0⟩).val + m := by
      induction m using Int.induction_on with
      | zero => simp
      | succ n ih =>
        have h1 := hg_succ (n : ℤ)
        omega
      | pred n ih =>
        have h1 := hg_succ (-(n : ℤ) - 1)
        have h2 : (-(n : ℤ) - 1) + 1 = -(n : ℤ) := by omega
        rw [h2] at h1
        omega
    intro k
    refine ⟨(g ⟨k⟩).val, hg ⟨k⟩, fun m ↦ ?_⟩
    rw [hg ⟨m⟩]
    apply congrArg Sum.inr
    apply LeftRayInt.ext
    dsimp only
    have h1 := hg_trans k
    have h2 := hg_trans m
    omega
  have hinv_inj : Injective inv := by
    intro e₁ e₂ heq
    have hbool : (inv e₁).1 = (inv e₂).1 := congrArg Prod.fst heq
    have hint : (inv e₁).2 = (inv e₂).2 := congrArg Prod.snd heq
    obtain ⟨c₁, hc₁⟩ := h_pres_inl e₁ ⟨false⟩
    obtain ⟨c₂, hc₂⟩ := h_pres_inl e₂ ⟨false⟩
    have hc_eq : c₁ = c₂ := by
      dsimp only [inv] at hbool
      rw [hc₁, hc₂] at hbool
      cases c₁; cases c₂; congr 1
    obtain ⟨z₁, hz₁, htr₁⟩ := h_step e₁ 0
    obtain ⟨z₂, hz₂, htr₂⟩ := h_step e₂ 0
    have hz_eq : z₁ = z₂ := by
      dsimp only [inv] at hint
      rw [hz₁, hz₂] at hint
      exact hint
    ext x
    cases x with
    | inr a =>
      cases a with | mk m =>
        rw [htr₁ m, htr₂ m, hz_eq]
    | inl b =>
      cases b with | mk bv =>
        cases bv
        · rw [hc₁, hc₂, hc_eq]
        · obtain ⟨d₁, hd₁⟩ := h_pres_inl e₁ ⟨true⟩
          obtain ⟨d₂, hd₂⟩ := h_pres_inl e₂ ⟨true⟩
          have hd₁_ne : d₁ ≠ c₁ := fun h ↦ by
            have := e₁.injective (hd₁.trans (h ▸ hc₁.symm))
            exact Bool.false_ne_true.symm (congrArg IndiscreteBool.val (Sum.inl.inj this))
          have hd₂_ne : d₂ ≠ c₂ := fun h ↦ by
            have := e₂.injective (hd₂.trans (h ▸ hc₂.symm))
            exact Bool.false_ne_true.symm (congrArg IndiscreteBool.val (Sum.inl.inj this))
          rw [hd₁, hd₂]
          congr 1
          subst hc_eq
          rcases c₁ with ⟨cv⟩; rcases d₁ with ⟨dv₁⟩; rcases d₂ with ⟨dv₂⟩
          cases cv <;> cases dv₁ <;> cases dv₂ <;> simp_all
  exact ⟨hinv_inj.countable⟩

end IndiscretePairPlusLeftRayInt

/-! ### 5. Rigid closed-ray ω₁ plus two isolated points -/

namespace RigidRayPlusTwoPoints

/-- `ω₁` with the closed-ray (upper-set) topology: nonempty open sets are `[α, ω₁)`. -/
@[ext]
structure ClosedRayOmegaOne where
  /-- The underlying countable ordinal. -/
  val : OmegaOne

instance : Nonempty ClosedRayOmegaOne := ⟨⟨⊥⟩⟩

instance : TopologicalSpace ClosedRayOmegaOne where
  IsOpen U := ∀ a b : ClosedRayOmegaOne, a ∈ U → a.val ≤ b.val → b ∈ U
  isOpen_univ := fun _ _ _ _ ↦ trivial
  isOpen_inter U V hU hV a b ha hab := ⟨hU a b ha.1 hab, hV a b ha.2 hab⟩
  isOpen_sUnion S hS a b ha hab := by
    obtain ⟨U, hUS, haU⟩ := mem_sUnion.mp ha
    exact mem_sUnion_of_mem (hS U hUS a b haU hab) hUS

/-- `(ω₁, closed-ray) ⊕ Bool`: non-rigid, non-homogeneous, homeomorphism FPP, no nontrivial
point stabilisers. -/
abbrev Space : Type := ClosedRayOmegaOne ⊕ Bool

instance : Nonempty Space := ⟨Sum.inr false⟩

private theorem isOpen_singleton_inr (b : Bool) : IsOpen ({Sum.inr b} : Set Space) := by
  have hpre : Sum.inl ⁻¹' ({Sum.inr b} : Set Space) = ∅ := by ext x; simp
  exact isOpen_sum_iff.mpr ⟨hpre.symm ▸ isOpen_empty, isOpen_discrete _⟩

private theorem isClosed_singleton_inr (b : Bool) : IsClosed ({Sum.inr b} : Set Space) := by
  have hpre : Sum.inl ⁻¹' ({Sum.inr b} : Set Space) = ∅ := by ext x; simp
  exact isClosed_sum_iff.mpr ⟨hpre.symm ▸ isClosed_empty, isClosed_discrete _⟩

private theorem isConnected_range_inl :
    IsConnected (range (Sum.inl : ClosedRayOmegaOne → Space)) := by
  refine ⟨⟨Sum.inl ⟨⊥⟩, ⟨⟨⊥⟩, rfl⟩⟩, ?_⟩
  intro U V hUo hVo _ ⟨_, ⟨a, rfl⟩, haU⟩ ⟨_, ⟨b, rfl⟩, hbV⟩
  have hU' : IsOpen (Sum.inl ⁻¹' U : Set ClosedRayOmegaOne) := hUo.preimage continuous_inl
  have hV' : IsOpen (Sum.inl ⁻¹' V : Set ClosedRayOmegaOne) := hVo.preimage continuous_inl
  let c : ClosedRayOmegaOne := ⟨max a.val b.val⟩
  exact ⟨Sum.inl c, ⟨c, rfl⟩, hU' a c haU (le_max_left _ _), hV' b c hbV (le_max_right _ _)⟩

private theorem pres_inl_of_homeo (e : Space ≃ₜ Space) (x : ClosedRayOmegaOne) :
    ∃ y : ClosedRayOmegaOne, e (Sum.inl x) = Sum.inl y := by
  cases h : e (Sum.inl x) with
  | inl y => exact ⟨y, rfl⟩
  | inr b =>
    have hconn : IsPreconnected (e '' range (Sum.inl : ClosedRayOmegaOne → Space)) :=
      isConnected_range_inl.isPreconnected.image e e.continuous.continuousOn
    have hsub : e '' range (Sum.inl : ClosedRayOmegaOne → Space) ⊆ {Sum.inr b} := by
      intro z hz
      by_contra hne
      have := hconn {Sum.inr b} {Sum.inr b}ᶜ (isOpen_singleton_inr b)
        (isClosed_singleton_inr b).isOpen_compl
        (fun w _ ↦ by by_cases hw : w = Sum.inr b <;> [exact Or.inl hw; exact Or.inr hw])
        ⟨Sum.inr b, ⟨Sum.inl x, ⟨x, rfl⟩, h⟩, rfl⟩ ⟨z, hz, hne⟩
      obtain ⟨w, _, h1, h2⟩ := this
      exact h2 h1
    have h1 : e (Sum.inl ⟨⊥⟩) = Sum.inr b := hsub ⟨Sum.inl ⟨⊥⟩, ⟨⟨⊥⟩, rfl⟩, rfl⟩
    obtain ⟨y, hy⟩ := exists_ne (⊥ : OmegaOne)
    have h2 : e (Sum.inl ⟨y⟩) = Sum.inr b := hsub ⟨Sum.inl ⟨y⟩, ⟨⟨y⟩, rfl⟩, rfl⟩
    exact (hy (congrArg ClosedRayOmegaOne.val (Sum.inl.inj (e.injective (h2.trans h1.symm))))).elim

private theorem rigid_ray (e : Space ≃ₜ Space) (a : ClosedRayOmegaOne) :
    e (Sum.inl a) = Sum.inl a := by
  choose g hg using pres_inl_of_homeo e
  have hle_iff (x y : ClosedRayOmegaOne) :
      x.val ≤ y.val ↔ (Sum.inl y : Space) ⤳ Sum.inl x := by
    rw [specializes_iff_forall_open]
    constructor
    · intro hxy U hUo hxU
      exact (hUo.preimage continuous_inl) x y hxU hxy
    · intro h
      let U : Set Space := Sum.inl '' {c : ClosedRayOmegaOne | x.val ≤ c.val}
      have hUo : IsOpen U := isOpen_sum_iff.mpr ⟨by
        intro c d hc hcd
        obtain ⟨z, hz, hzc⟩ := hc
        have hzx : z = c := Sum.inl.inj hzc
        exact ⟨d, (hzx ▸ hz).trans hcd, rfl⟩, by simp [U]⟩
      obtain ⟨z, hz, hzy⟩ := h U hUo ⟨x, show x.val ≤ x.val from le_rfl, rfl⟩
      exact (Sum.inl.inj hzy) ▸ hz
  have hg_mono (x y : ClosedRayOmegaOne) : x.val ≤ y.val ↔ (g x).val ≤ (g y).val := by
    rw [hle_iff x y, hle_iff (g x) (g y), ← hg x, ← hg y]
    exact ⟨fun h ↦ h.map e.continuous, fun h ↦ by simpa using h.map e.symm.continuous⟩
  have hg_surj : Surjective g := by
    intro y
    obtain ⟨x, hx⟩ := pres_inl_of_homeo e.symm y
    refine ⟨x, Sum.inl.inj ((hg x).symm.trans ?_)⟩
    rw [← hx, e.apply_symm_apply]
  have hfix : ∀ α : OmegaOne, (g ⟨α⟩).val = α := by
    intro α
    induction α using WellFoundedLT.induction with
    | ind α ih =>
      apply le_antisymm
      · by_contra hlt
        have hlt' : α < (g ⟨α⟩).val := lt_of_not_ge hlt
        obtain ⟨β, hβ⟩ := hg_surj ⟨α⟩
        have hβα : β.val < α := lt_of_le_of_ne ((hg_mono β ⟨α⟩).mpr (by rw [hβ]; exact hlt'.le))
          fun heq ↦ by
            have : β = ⟨α⟩ := ClosedRayOmegaOne.ext heq
            rw [this] at hβ
            exact hlt'.ne (congrArg ClosedRayOmegaOne.val hβ).symm
        have h1 : (g β).val = β.val := ih β.val hβα
        have h2 : (g β).val = α := congrArg ClosedRayOmegaOne.val hβ
        exact hβα.ne (h1.symm.trans h2)
      · by_contra hlt
        have hlt' : (g ⟨α⟩).val < α := lt_of_not_ge hlt
        have h1 : (g (g ⟨α⟩)).val = (g ⟨α⟩).val := ih (g ⟨α⟩).val hlt'
        have heq : g (g ⟨α⟩) = g ⟨α⟩ := ClosedRayOmegaOne.ext h1
        have he_eq : e (Sum.inl (g ⟨α⟩)) = e (Sum.inl ⟨α⟩) := by rw [hg, hg, heq]
        have hsub : g ⟨α⟩ = ⟨α⟩ := Sum.inl.inj (e.injective he_eq)
        exact hlt'.ne (congrArg ClosedRayOmegaOne.val hsub)
  rw [hg a]
  exact congrArg Sum.inl (ClosedRayOmegaOne.ext (hfix a.val))

theorem homeomorphismFixedPointProperty : HomeomorphismFixedPointProperty Space :=
  ⟨fun e ↦ ⟨Sum.inl ⟨⊥⟩, rigid_ray e ⟨⊥⟩⟩⟩

theorem not_rigid : ¬ RigidSpace Space := by
  intro h
  let sw : Space ≃ₜ Space := (Homeomorph.refl ClosedRayOmegaOne).sumCongr
    { toFun := (!·), invFun := (!·), left_inv := Bool.not_not, right_inv := Bool.not_not,
      continuous_toFun := continuous_of_discreteTopology,
      continuous_invFun := continuous_of_discreteTopology }
  have h1 := h.out sw
  have h2 := congrArg (fun f : Space ≃ₜ Space ↦ f (Sum.inr false)) h1
  change Sum.inr true = Sum.inr false at h2
  cases h2

theorem not_homogeneous : ¬ HomogeneousSpace Space := by
  intro h
  obtain ⟨e, he⟩ := h.out (Sum.inl ⟨⊥⟩) (Sum.inr false)
  exact Sum.inl_ne_inr ((rigid_ray e ⟨⊥⟩).symm.trans he)

theorem not_nontrivialPointStabilizers :
    ¬ (∀ x : Space, ∃ e : Space ≃ₜ Space, e x = x ∧ e ≠ Homeomorph.refl Space) := by
  intro h
  obtain ⟨e, he0, hene⟩ := h (Sum.inr false)
  have he1 : e (Sum.inr true) = Sum.inr true := by
    cases hval : e (Sum.inr true) with
    | inl a =>
      have := e.injective (hval.trans (rigid_ray e a).symm)
      exact (Sum.inr_ne_inl this).elim
    | inr b =>
      cases b
      · exact (Bool.false_ne_true.symm (Sum.inr.inj (e.injective (hval.trans he0.symm)))).elim
      · rfl
  apply hene
  ext z
  cases z with
  | inl a => exact rigid_ray e a
  | inr b => cases b <;> [exact he0; exact he1]

end RigidRayPlusTwoPoints

end TopologyByExample
