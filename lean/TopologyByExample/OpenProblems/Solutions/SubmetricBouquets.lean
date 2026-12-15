/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Theorems.CountableComplementMetacompact
import TopologyByExample.Spaces.KnasterKuratowskiFan
import TopologyByExample.Theorems.PathToArc
import Mathlib.Topology.Baire.BaireMeasurable
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.FactorTransfers
import TopologyByExample.Theorems.SubmetrizableRadial
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.Realcompact
import Mathlib.NumberTheory.Real.Irrational

/-!
# Submetrizable bouquets with a dispersion point

Start with the project's countable complement extension of the real
line. Delete a translate of the rationals by an irrational number.
The remainder is totally disconnected, yet the rational tails still
obstruct countable metacompactness. Countable sets are closed, and
regular open sets come from ordinary open sets.

Index copies of a pointed metric space by this remainder times the
rationals. Identify their distinguished points to form a bouquet with
the quotient topology. Scaling the two real coordinates of the index
by distance to the distinguished point gives a continuous injection
into a metrizable space. Away from this point one sees an open product
and, inside it, a closed copy of the remainder.

Use the Knaster–Kuratowski fan to obtain a dispersion point. Using
intervals instead gives a contractible space with the same obstructions.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Filter
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.SubmetricBouquets

open FrontierMined CountableComplementExtension

private abbrev R := CountableComplementExtension
private noncomputable def cuts := range (fun q : ℚ ↦ Real.sqrt 2 + (q : ℝ))
private noncomputable def D : Set R := (toReal ⁻¹' cuts)ᶜ

private theorem open_D : IsOpen D :=
  (isClosed_preimage_of_countable (countable_range _)).isOpen_compl

private theorem tail_mem (n) : rationalTail n ⊆ D := by
  rintro _ ⟨q, _, rfl⟩ ⟨r, hr⟩
  exact (irrational_sqrt_two.add_ratCast r) ⟨q, by simpa using hr.symm⟩

private instance : Nonempty D :=
  ⟨_, tail_mem 0 ⟨0, Nat.zero_le _, rfl⟩⟩

private def val (x : D) := toReal x.val

private theorem inj : Function.Injective val := toReal.injective.comp Subtype.val_injective

private theorem cont : Continuous val := continuous_toReal.comp continuous_subtypeVal

private theorem submetric {A B : Type} [TopologicalSpace A] [TopologicalSpace B]
    [MetrizableSpace B] {f : A → B} (hi : Function.Injective f) (hc : Continuous f) :
    SubmetrizableSpace A := by
  refine ⟨_, continuous_iff_le_induced.mp hc, ?_⟩
  let : TopologicalSpace A := induced f inferInstance
  exact (IsEmbedding.induced hi).metrizableSpace

private instance : SubmetrizableSpace D := submetric inj cont

private instance : TotallyDisconnectedSpace D := by
  refine ⟨fun s _ hs ↦ ?_⟩
  have ht := hs.image val cont.continuousOn
  have le (x y : D) (hx : x ∈ s) (hy : y ∈ s) : val x ≤ val y := by
    by_contra! h
    obtain ⟨q, hq, hr⟩ := exists_rat_btwn (sub_lt_sub_right h (Real.sqrt 2))
    obtain ⟨z, _, hz⟩ := ht.Icc_subset (mem_image_of_mem val hy) (mem_image_of_mem val hx)
      (show Real.sqrt 2 + (q : ℝ) ∈ Icc _ _ from ⟨by linarith, by linarith⟩)
    exact z.property ⟨q, hz.symm⟩
  exact fun x hx y hy ↦ inj (le_antisymm (le x y hx hy) (le y x hy hx))

private theorem trace {W : Set D} (hw : IsOpen W) :
    ∃ U : Set ℝ, IsOpen U ∧ ∃ C : Set ℝ, C.Countable ∧ W = val ⁻¹' (U \ C) := by
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hw
  obtain ⟨U, hu, C, hc, rfl⟩ := CountableComplementExtension.isOpen_iff.mp hv
  exact ⟨U, hu, C, hc, rfl⟩

private theorem closed_countable {C : Set D} (hc : C.Countable) : IsClosed C := by
  have h : IsClosed (val ⁻¹' (val '' C)) :=
    (isClosed_preimage_of_countable (hc.image val)).preimage continuous_subtypeVal
  rwa [preimage_image_eq _ inj] at h

private theorem witness {U C : Set ℝ} (hu : IsOpen U) (hn : U.Nonempty) (hc : C.Countable) :
    ∃ x : D, val x ∈ U ∧ val x ∉ C := by
  obtain ⟨x, hx, hy⟩ := ((hc.union (show cuts.Countable from countable_range _)).dense_compl
    ℝ).inter_open_nonempty U hu hn
  refine ⟨⟨toReal.symm x, ?_⟩, ?_, ?_⟩
  · exact fun h ↦ hy (.inr (by simpa using (show toReal (toReal.symm x) ∈ cuts from h)))
  · simpa [val] using hx
  · simpa [val] using (show x ∉ C from fun h ↦ hy (.inl h))

private theorem thick {U C : Set ℝ} (hu : IsOpen U) (hc : C.Countable) :
    val ⁻¹' U ⊆ closure (val ⁻¹' (U \ C)) := by
  intro x hx
  refine mem_closure_iff.mpr ?_
  intro W hw hxw
  obtain ⟨V, hv, F, hf, rfl⟩ := trace hw
  obtain ⟨y, ⟨hyu, hyv⟩, hy⟩ := witness (hu.inter hv) ⟨_, hx, hxw.1⟩ (hc.union hf)
  exact ⟨y, ⟨hyv, fun h ↦ hy (.inr h)⟩, hyu, fun h ↦ hy (.inl h)⟩

private theorem not_semi : ¬SemiregularSpace D := by
  intro h
  let A := val ⁻¹' range ((↑) : ℚ → ℝ)
  have ha : A.Countable := (countable_range _).preimage inj
  obtain ⟨x, _, hx⟩ := witness isOpen_univ univ_nonempty (countable_range ((↑) : ℚ → ℝ))
  obtain ⟨V, hv, hxv, hs⟩ := h.isTopologicalBasis.isOpen_iff.mp
    (closed_countable ha).isOpen_compl x hx
  obtain ⟨U, hu, C, hc, rfl⟩ := trace (IsRegularOpen.isOpen hv)
  have sub := interior_maximal (thick hu hc) (hu.preimage cont)
  rw [show interior (closure _) = _ from hv] at sub
  obtain ⟨y, hy, q, rfl⟩ := Rat.denseRange_cast.inter_open_nonempty U hu ⟨_, hxv.1⟩
  let z : D := ⟨_, tail_mem 0 ⟨q, Nat.zero_le _, rfl⟩⟩
  have eq : val z = (q : ℝ) := by simp [z, val]
  exact hs (sub (show val z ∈ U from eq.symm ▸ hy)) ⟨q, eq.symm⟩

private theorem not_cm : ¬CountablyMetacompactSpace D := by
  have : BaireSpace R := CountableComplementExtension.baireSpace
  have : BaireSpace D := open_D.baireSpace
  let F (n : ℕ) := (Subtype.val : D → R) ⁻¹' rationalTail n
  refine not_countablyMetacompactSpace_of_dense_traces id continuous_id F
    (fun n ↦ (isClosed_rationalTail n).preimage continuous_subtypeVal)
    (fun _ _ h ↦ preimage_mono (antitone_rationalTail h)) ?_ ?_
  · simp [F, ← preimage_iInter, iInter_rationalTail]
  · intro n W hw hs
    change Dense W
    obtain ⟨U, hu, C, hc, rfl⟩ := trace hw
    have hd : Dense U := (dense_image_rationalTail n).mono (by
      rintro _ ⟨y, hy, rfl⟩
      exact (hs (show (⟨y, tail_mem n hy⟩ : D) ∈ F n from hy)).1)
    intro x
    refine mem_closure_iff.mpr ?_
    intro V hv hx
    obtain ⟨Z, hz, E, he, rfl⟩ := trace hv
    obtain ⟨y, hyz, hyu⟩ := hd.inter_open_nonempty Z hz ⟨_, hx.1⟩
    obtain ⟨z, ⟨hzu, hzz⟩, h⟩ := witness (hu.inter hz) ⟨y, hyu, hyz⟩ (hc.union he)
    exact ⟨z, ⟨hzz, fun k ↦ h (.inr k)⟩, hzu, fun k ↦ h (.inl k)⟩


private theorem not_tight : ¬CountablyTightSpace D := by
  intro h
  obtain ⟨x⟩ := (inferInstance : Nonempty D)
  have hcl : x ∈ closure ({x}ᶜ : Set D) := by
    refine mem_closure_iff.mpr ?_
    intro U hu hx
    obtain ⟨V, hv, C, hc, rfl⟩ := trace hu
    obtain ⟨y, hy, hn⟩ := witness hv ⟨_, hx.1⟩ (hc.insert (val x))
    exact ⟨y, ⟨hy, fun h ↦ hn (.inr h)⟩, fun he ↦ hn (.inl (congrArg val he))⟩
  obtain ⟨C, hs, hc, hx⟩ := h.out _ _ hcl
  rw [(closed_countable hc).closure_eq] at hx
  exact hs hx rfl

private theorem not_sep : ¬SeparableSpace D := by
  intro h
  obtain ⟨C, hc, hd⟩ := exists_countable_dense D
  obtain ⟨x, _, hx⟩ := witness isOpen_univ univ_nonempty (hc.image val)
  exact hx (mem_image_of_mem val (show x ∈ C from (closed_countable hc).closure_eq ▸ hd x))

private instance : HereditarilyLindelofSpace D := by
  refine ⟨fun S _ ↦ isLindelof_iff_countable_subcover.mpr fun {ι} W hw hcov ↦ ?_⟩
  choose U hu C hc he using fun i ↦ trace (hw i)
  obtain ⟨T, ht, heq⟩ := isOpen_iUnion_countable U hu
  have hsmall : (S \ ⋃ i ∈ T, W i).Countable := by
    refine ((ht.biUnion fun i _ ↦ hc i).preimage inj).mono ?_
    rintro x ⟨hx, hn⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov hx)
    rw [he i] at hi
    have h : val x ∈ ⋃ i ∈ T, U i := by rw [heq]; exact mem_iUnion.mpr ⟨_, hi.1⟩
    obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp h
    refine mem_iUnion₂.mpr ⟨j, hj, ?_⟩
    by_contra h
    exact hn (mem_iUnion₂.mpr ⟨j, hj, by rw [he]; exact ⟨hxj, h⟩⟩)
  obtain ⟨T', ht', he'⟩ := hsmall.isLindelof.elim_countable_subcover W hw
    (sdiff_subset.trans hcov)
  refine ⟨T ∪ T', ht.union ht', fun x hx ↦ ?_⟩
  by_cases h : x ∈ ⋃ i ∈ T, W i
  · obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp h
    exact mem_iUnion₂.mpr ⟨i, .inl hi, hxi⟩
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (he' ⟨hx, h⟩)
  exact mem_iUnion₂.mpr ⟨i, .inr hi, hxi⟩

private abbrev Y := D × ℚ

variable {K : Type} [MetricSpace K] (p : K)

private inductive Bouquet (p : K)
  | apex
  | branch (z : Y × {x : K // x ≠ p})

namespace Bouquet

private noncomputable def q (z : Y × K) : Bouquet p :=
  open Classical in if h : z.2 = p then apex else branch (z.1, ⟨z.2, h⟩)

private noncomputable instance : TopologicalSpace (Bouquet p) :=
  coinduced (q p) inferInstance

omit [MetricSpace K] in
@[simp] private theorem q_apex (y : Y) : q p (y, p) = apex := by simp [q]

omit [MetricSpace K] in
private theorem q_branch (z : Y × {x : K // x ≠ p}) :
    q p (z.1, z.2.val) = branch z := by simp [q, z.2.property]

private theorem quot : IsQuotientMap (q p) := by
  refine ⟨⟨rfl⟩, ?_⟩
  rintro (_ | z)
  · obtain ⟨y⟩ := (inferInstance : Nonempty Y)
    exact ⟨(y, p), q_apex _ _⟩
  · exact ⟨_, q_branch p z⟩

private theorem branch_open : IsOpenEmbedding (branch (p := p)) := by
  let f := Prod.map (id : Y → Y) (Subtype.val : {x : K // x ≠ p} → K)
  have hf : IsOpenEmbedding f := IsOpenEmbedding.id.prodMap
    (isClosed_singleton (x := p)).isOpen_compl.isOpenEmbedding_subtypeVal
  have hc : Continuous (branch (p := p)) := by
    exact ((quot p).continuous.comp hf.continuous).congr (fun z ↦ q_branch p z)
  refine IsOpenEmbedding.of_continuous_injective_isOpenMap hc
    (fun _ _ h ↦ by cases h; rfl) ?_
  intro U hu
  have he : q p ⁻¹' (branch '' U) = f '' U := by
    ext ⟨y,x⟩
    constructor
    · rintro ⟨z, hz, eq⟩
      by_cases h : x = p
      · subst x; rw [q_apex] at eq; cases eq
      rw [show q p (y,x) = branch (y, ⟨x,h⟩) from q_branch p (y, ⟨x,h⟩)] at eq
      cases eq
      exact ⟨_, hz, rfl⟩
    · rintro ⟨z, hz, hz'⟩
      rw [← hz']
      exact ⟨z, hz, (q_branch p z).symm⟩
  exact (quot p).isOpen_preimage.mp (by rw [he]; exact hf.isOpenMap _ hu)


private noncomputable def embed : Bouquet p → K × ℝ × ℝ
  | apex => (p, 0, 0)
  | branch z => (z.2.val, dist z.2.val p * val z.1.1, dist z.2.val p * (z.1.2 : ℝ))

private instance : SubmetrizableSpace (Bouquet p) := by
  refine submetric (f := embed p) ?_ ?_
  · rintro (_ | ⟨⟨a,b⟩, x⟩) (_ | ⟨⟨c,d⟩, y⟩) h
    · rfl
    · exact (y.property (congrArg Prod.fst h).symm).elim
    · exact (x.property (congrArg Prod.fst h)).elim
    · have e : x = y := Subtype.ext (congrArg Prod.fst h)
      subst y
      have hn := (dist_pos.mpr x.property).ne'
      have ea : a = c := inj (mul_left_cancel₀ hn (congrArg (fun z ↦ z.2.1) h))
      have eb : b = d := Rat.cast_injective (mul_left_cancel₀ hn (congrArg (fun z ↦ z.2.2) h))
      rw [ea, eb]
  · apply (quot p).continuous_iff.mpr
    have h : Continuous fun z : Y × K ↦
        (z.2, dist z.2 p * val z.1.1, dist z.2 p * (z.1.2 : ℝ)) := by
      have hv := cont
      fun_prop
    apply h.congr
    rintro ⟨y,x⟩
    by_cases e : x = p
    · subst x; simp [embed]
    · rw [Function.comp_apply, show q p (y,x) = branch (y, ⟨x,e⟩) from q_branch p (y, ⟨x,e⟩)]
      rfl

variable [Nontrivial K]

private theorem slice : ∃ f : D → Bouquet p, IsClosedEmbedding f := by
  obtain ⟨x, hx⟩ := exists_ne p
  let f (y : D) := branch (p := p) ((y, 0), ⟨x,hx⟩)
  have hf : IsEmbedding f := (branch_open p).isEmbedding.comp
    ((isEmbedding_prodMkLeft (⟨x,hx⟩ : {z : K // z ≠ p})).comp (isEmbedding_prodMkLeft 0))
  refine ⟨f, hf, (quot p).isClosed_preimage.mp ?_⟩
  have eq : q p ⁻¹' range f = (fun z : Y × K ↦ (z.1.2, z.2)) ⁻¹' {(0,x)} := by
    ext ⟨⟨a,b⟩,y⟩
    constructor
    · rintro ⟨d, hd⟩
      by_cases e : y = p
      · subst y; rw [q_apex] at hd; cases hd
      rw [show q p ((a,b),y) = branch ((a,b),⟨y,e⟩) from q_branch p ((a,b),⟨y,e⟩)] at hd
      cases hd
      rfl
    · intro h
      change (b,y) = (0,x) at h
      cases h
      exact ⟨a, (q_branch p ((a,0),⟨x,hx⟩)).symm⟩
  rw [eq]
  exact isClosed_singleton.preimage (continuous_fst.snd.prodMk continuous_snd)

private theorem nonsemiregular : ¬SemiregularSpace (Bouquet p) := by
  intro h
  obtain ⟨x,hx⟩ := exists_ne p
  have : Nonempty {x : K // x ≠ p} := ⟨x,hx⟩
  have : SemiregularSpace (Y × {x : K // x ≠ p}) :=
    SemiregularSpace.of_isOpenEmbedding (branch_open p)
  have : SemiregularSpace Y := Factors.Product.semiregular_left (Y := {x : K // x ≠ p})
  exact not_semi (Factors.Product.semiregular_left (Y := ℚ))

private theorem noncm : ¬CountablyMetacompactSpace (Bouquet p) := by
  intro h
  obtain ⟨_, hf⟩ := slice p
  exact not_cm hf.countablyMetacompactSpace

private theorem nontight : ¬CountablyTightSpace (Bouquet p) := by
  intro h
  obtain ⟨f, hf⟩ := slice p
  apply not_tight
  refine ⟨fun A x hx ↦ ?_⟩
  rw [hf.isInducing.closure_eq_preimage_closure_image] at hx
  obtain ⟨C, hs, hc, he⟩ := h.out _ _ hx
  refine ⟨f ⁻¹' C, (preimage_mono hs).trans (preimage_image_eq _ hf.injective).subset,
    hc.preimage hf.injective, ?_⟩
  rw [hf.isInducing.closure_eq_preimage_closure_image,
    image_preimage_eq_of_subset (hs.trans (image_subset_range _ _))]
  exact he


private instance : Nontrivial (Bouquet p) := by
  obtain ⟨y⟩ := (inferInstance : Nonempty Y)
  obtain ⟨x,hx⟩ := exists_ne p
  exact ⟨apex, branch (y,⟨x,hx⟩), by intro h; cases h⟩

omit [Nontrivial K] [MetricSpace K] in
private theorem punctured :
    branch '' (univ : Set (Y × {x : K // x ≠ p})) = ({apex}ᶜ : Set (Bouquet p)) := by
  ext z
  constructor
  · rintro ⟨_, _, rfl⟩ h
    cases h
  · intro h
    cases z with
    | apex => exact (h rfl).elim
    | branch z => exact ⟨z, trivial, rfl⟩

omit [Nontrivial K] in
private instance [PreconnectedSpace K] : PreconnectedSpace (Bouquet p) where
  isPreconnected_univ := by
    let f (y : Y) := fun x ↦ q p (y,x)
    have he : ⋃ y, range (f y) = univ := by
      refine eq_univ_of_forall fun x ↦ ?_
      obtain ⟨⟨y,z⟩,rfl⟩ := (quot p).surjective x
      exact mem_iUnion.mpr ⟨y, z, rfl⟩
    rw [← he]
    exact isPreconnected_iUnion ⟨apex, mem_iInter.mpr fun y ↦ ⟨p, q_apex p y⟩⟩
      fun y ↦ isPreconnected_range
        ((quot p).continuous.comp (continuous_const.prodMk continuous_id))

omit [Nontrivial K] in
private theorem dispersion [PreconnectedSpace K] [TotallyDisconnectedSpace {x : K // x ≠ p}] :
    HasDispersionPoint (Bouquet p) where
  exists_point := by
    refine ⟨apex, ?_⟩
    rw [← punctured p]
    exact (branch_open p).isEmbedding.isTotallyDisconnected_image.mpr
      (isTotallyDisconnected_of_totallyDisconnectedSpace _)

private theorem meagre [PreconnectedSpace K] : IsMeagre (univ : Set (Bouquet p)) := by
  have hr : IsMeagre (univ : Set ℚ) := by
    have he : ⋃ x : ℚ, ({x} : Set ℚ) = univ :=
      eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨x,rfl⟩
    rw [← he]
    refine isMeagre_iUnion fun x ↦ IsNowhereDense.isMeagre ?_
    rw [IsNowhereDense, isClosed_singleton.closure_eq, interior_singleton]
  have hm : IsMeagre ({apex}ᶜ : Set (Bouquet p)) := by
    rw [← punctured p]
    apply (branch_open p).isInducing.isMeagre_image
    exact hr.preimage_of_isOpenMap continuous_fst.snd (isOpenMap_snd.comp isOpenMap_fst)
  have ha : IsNowhereDense ({apex} : Set (Bouquet p)) := by
    rw [IsNowhereDense, isClosed_singleton.closure_eq]
    by_contra hn
    obtain ⟨x,hx⟩ := ne_empty_iff_nonempty.mp hn
    have ex : x = apex := interior_subset hx
    subst x
    have ho : IsOpen ({apex} : Set (Bouquet p)) :=
      isOpen_iff_mem_nhds.mpr (by rintro _ rfl; exact mem_interior_iff_mem_nhds.mp hx)
    have he := IsClopen.eq_univ (show IsClopen ({apex} : Set (Bouquet p)) from
      ⟨isClosed_singleton, ho⟩) (singleton_nonempty _)
    obtain ⟨y, hy⟩ := exists_ne (apex : Bouquet p)
    exact hy (show y ∈ ({apex} : Set (Bouquet p)) by rw [he]; trivial)
  simpa using ha.isMeagre.union hm

private theorem nonreg : ¬RegularSpace (Bouquet p) := fun _ ↦ nonsemiregular p inferInstance
private theorem noncr : ¬CompletelyRegularSpace (Bouquet p) := fun _ ↦ nonreg p inferInstance
private theorem nonreal : ¬RealcompactSpace (Bouquet p) := fun _ ↦ nonreg p inferInstance
private theorem nonnormal : ¬NormalSpace (Bouquet p) := fun _ ↦ nonreg p inferInstance
private theorem noncn : ¬CompletelyNormalSpace (Bouquet p) := fun _ ↦ nonnormal p inferInstance
private theorem nonpn : ¬PerfectlyNormalSpace (Bouquet p) := fun _ ↦ nonnormal p inferInstance
private theorem nonmetric : ¬MetrizableSpace (Bouquet p) := fun _ ↦ nonreg p inferInstance
private theorem nonmeta : ¬MetacompactSpace (Bouquet p) := fun _ ↦ noncm p inferInstance
private theorem nonpara : ¬ParacompactSpace (Bouquet p) := fun _ ↦ nonmeta p inferInstance
private theorem nonhp : ¬HereditarilyParacompactSpace (Bouquet p) :=
  fun _ ↦ nonpara p CompactHausdorff.hereditarilyParacompact_paracompact
private theorem noncp : ¬CountablyParacompactSpace (Bouquet p) := fun _ ↦ noncm p inferInstance
private theorem nonseq : ¬SequentialSpace (Bouquet p) :=
  fun _ ↦ nontight p CompactHausdorff.sequential_countablyTight
private theorem nonfu : ¬FrechetUrysohnSpace (Bouquet p) := fun _ ↦ nonseq p inferInstance
private theorem nonrad : ¬RadialSpace (Bouquet p) :=
  fun _ ↦ nonfu p RadialSpace.frechetUrysohn_of_submetrizable
private theorem nonfirst : ¬FirstCountableTopology (Bouquet p) := fun _ ↦ nonfu p inferInstance
private theorem nonsigma : ¬SigmaLocallyFiniteBase (Bouquet p) := fun _ ↦ nonfirst p inferInstance

end Bouquet

open Bouquet

private abbrev C := Bouquet (0 : I)

private instance : ContractibleSpace C := by
  let H (z : I × C) : C := match z.2 with
    | apex => apex
    | branch u => q 0 (u.1, unitInterval.symm z.1 * u.2.val)
  have eq (t : I) (z : Y × I) :
      H (t, q 0 z) = q 0 (z.1, unitInterval.symm t * z.2) := by
    rcases z with ⟨y,x⟩
    by_cases h : x = 0
    · subst x; simp [H]
    rw [show q 0 (y,x) = branch (y,⟨x,h⟩) from q_branch 0 (y,⟨x,h⟩)]
  have hc : Continuous H := by
    apply (quot (0 : I)).continuous_lift_prod_right
    simp_rw [eq]
    exact (quot (0 : I)).continuous.comp (continuous_snd.fst.prodMk
      ((unitInterval.continuous_symm.comp continuous_fst).mul continuous_snd.snd))
  refine (contractible_iff_id_nullhomotopic C).mpr ⟨apex, ⟨{
    toContinuousMap := ⟨H, hc⟩
    map_zero_left := ?_
    map_one_left := ?_ }⟩⟩
  · intro x
    obtain ⟨z,rfl⟩ := (quot (0 : I)).surjective x
    change H (0, q 0 z) = q 0 z
    rw [eq, unitInterval.symm_zero, one_mul]
  · intro x
    obtain ⟨z,rfl⟩ := (quot (0 : I)).surjective x
    change H (1, q 0 z) = apex
    rw [eq, unitInterval.symm_one, zero_mul, q_apex]

private instance : InjectivelyPathConnectedSpace C
    := injectivelyPathConnectedSpace_of_t2_pathPreconnected

open KnasterKuratowski

private abbrev F := Bouquet apexPt

private instance : PreconnectedSpace KnasterKuratowskiFan :=
  KnasterKuratowskiFan.preconnectedSpace

private instance : Nontrivial KnasterKuratowskiFan := by
  refine ⟨toFan baseParam, apexPt, ?_⟩
  change toFan baseParam ∈ ({apexPt}ᶜ : Set KnasterKuratowskiFan)
  rw [← range_toFan]
  exact mem_range_self _

private instance : HasDispersionPoint F := by
  have : TotallyDisconnectedSpace {x : KnasterKuratowskiFan // x ≠ apexPt} :=
    KnasterKuratowskiFan.totallyDisconnectedSpace_compl_apex
  exact dispersion _

private theorem nonbaire : ¬BaireSpace F :=
  fun _ ↦ not_isMeagre_of_isOpen isOpen_univ univ_nonempty (meagre apexPt)

private theorem nonhs : ¬HereditarilySeparableSpace D :=
  fun _ ↦ not_sep CompactHausdorff.hereditarilySeparable_separable

public section

/-- TBE-OP-8145. With a dispersion point, submetrizable, not regular. -/
theorem op8145 : Curated100Frontier8145 :=
  ⟨F, inferInstance, inferInstance, inferInstance, nonreg apexPt⟩

/-- TBE-OP-8158. With a dispersion point, submetrizable, not completely regular. -/
theorem op8158 : Curated100Frontier8158 :=
  ⟨F, inferInstance, inferInstance, inferInstance, noncr apexPt⟩

/-- TBE-OP-8202. With a dispersion point, submetrizable, not normal. -/
theorem op8202 : Curated100Frontier8202 :=
  ⟨F, inferInstance, inferInstance, inferInstance, nonnormal apexPt⟩

/-- TBE-OP-8321. With a dispersion point, submetrizable, not semiregular. -/
theorem op8321 : Curated100Frontier8321 :=
  ⟨F, inferInstance, inferInstance, inferInstance, nonsemiregular apexPt⟩

/-- TBE-OP-8344. With a dispersion point, submetrizable, not metrizable. -/
theorem op8344 : Curated100Frontier8344 :=
  ⟨F, inferInstance, inferInstance, inferInstance, nonmetric apexPt⟩

/-- TBE-OP-8466. With a dispersion point, submetrizable, not paracompact. -/
theorem op8466 : Curated100Frontier8466 :=
  ⟨F, inferInstance, inferInstance, inferInstance, nonpara apexPt⟩

/-- TBE-OP-8481. Functionally Hausdorff, with a dispersion point, meagre. -/
theorem op8481 : Curated100Frontier8481 :=
  ⟨F, inferInstance, inferInstance, inferInstance, not_not.mpr (meagre apexPt)⟩

/-- TBE-OP-8529. Contractible, submetrizable, not semiregular. -/
theorem op8529 : Curated100Frontier8529 :=
  ⟨C, inferInstance, inferInstance, inferInstance, nonsemiregular (0 : I)⟩

/-- TBE-OP-8590. With a dispersion point, submetrizable, not hereditarily paracompact. -/
theorem op8590 : Curated100Frontier8590 :=
  ⟨F, inferInstance, inferInstance, inferInstance, nonhp apexPt⟩

/-- TBE-OP-8599. Biconnected, submetrizable, not regular. -/
theorem op8599 : Curated100Frontier8599 :=
  ⟨F, inferInstance, inferInstance, inferInstance, nonreg apexPt⟩

/-- TBE-OP-8618. Biconnected, submetrizable, not completely regular. -/
theorem op8618 : Curated100Frontier8618 :=
  ⟨F, inferInstance, inferInstance, inferInstance, noncr apexPt⟩

/-- TBE-OP-8717. With a dispersion point, submetrizable, not countably metacompact. -/
theorem op8717 : Curated100Frontier8717 :=
  ⟨F, inferInstance, inferInstance, inferInstance, noncm apexPt⟩

/-- TBE-OP-8757. With a dispersion point, submetrizable, not countably paracompact. -/
theorem op8757 : Curated100Frontier8757 :=
  ⟨F, inferInstance, inferInstance, inferInstance, noncp apexPt⟩

/-- TBE-OP-8791. Biconnected, submetrizable, not semiregular. -/
theorem op8791 : Curated100Frontier8791 :=
  ⟨F, inferInstance, inferInstance, inferInstance, nonsemiregular apexPt⟩

/-- TBE-OP-8797. Contractible, functionally Hausdorff, not semiregular. -/
theorem op8797 : Curated100Frontier8797 :=
  ⟨C, inferInstance, inferInstance, inferInstance, nonsemiregular (0 : I)⟩

/-- TBE-OP-8804. With a dispersion point, submetrizable, not metacompact. -/
theorem op8804 : Curated100Frontier8804 :=
  ⟨F, inferInstance, inferInstance, inferInstance, nonmeta apexPt⟩

/-- TBE-OP-8805. With a dispersion point, submetrizable, not sequential. -/
theorem op8805 : Curated100Frontier8805 :=
  ⟨F, inferInstance, inferInstance, inferInstance, nonseq apexPt⟩

/-- TBE-OP-8864. With a dispersion point, submetrizable, not Fréchet–Urysohn. -/
theorem op8864 : Curated100Frontier8864 :=
  ⟨F, inferInstance, inferInstance, inferInstance, nonfu apexPt⟩

/-- TBE-OP-8929. With a dispersion point, submetrizable, not completely normal. -/
theorem op8929 : Curated100Frontier8929 :=
  ⟨F, inferInstance, inferInstance, inferInstance, noncn apexPt⟩

/-- TBE-OP-8934. With a dispersion point, submetrizable, not first countable. -/
theorem op8934 : Curated100Frontier8934 :=
  ⟨F, inferInstance, inferInstance, inferInstance, nonfirst apexPt⟩

/-- TBE-OP-8987. With a dispersion point, submetrizable, not countably tight. -/
theorem op8987 : Curated100Frontier8987 :=
  ⟨F, inferInstance, inferInstance, inferInstance, nontight apexPt⟩

/-- TBE-OP-9060. Contractible, Urysohn, not semiregular. -/
theorem op9060 : Curated100Frontier9060 :=
  ⟨C, inferInstance, inferInstance, inferInstance, nonsemiregular (0 : I)⟩

/-- TBE-OP-9095. Simply connected, submetrizable, not semiregular. -/
theorem op9095 : Curated100Frontier9095 :=
  ⟨C, inferInstance, inferInstance, inferInstance, nonsemiregular (0 : I)⟩

/-- TBE-OP-9119. Contractible, Hausdorff, not semiregular. -/
theorem op9119 : Curated100Frontier9119 :=
  ⟨C, inferInstance, inferInstance, inferInstance, nonsemiregular (0 : I)⟩

/-- TBE-OP-9124. With a dispersion point, submetrizable, not perfectly normal. -/
theorem op9124 : Curated100Frontier9124 :=
  ⟨F, inferInstance, inferInstance, inferInstance, nonpn apexPt⟩

/-- TBE-OP-9142. Simply connected, Hausdorff, not semiregular. -/
theorem op9142 : Curated100Frontier9142 :=
  ⟨C, inferInstance, inferInstance, inferInstance, nonsemiregular (0 : I)⟩

/-- TBE-OP-9242. With a dispersion point, submetrizable, not radial. -/
theorem op9242 : Curated100Frontier9242 :=
  ⟨F, inferInstance, inferInstance, inferInstance, nonrad apexPt⟩

/-- TBE-OP-9271. Biconnected, submetrizable, not countably metacompact. -/
theorem op9271 : Curated100Frontier9271 :=
  ⟨F, inferInstance, inferInstance, inferInstance, noncm apexPt⟩

/-- TBE-OP-9404. Functionally Hausdorff, simply connected, not semiregular. -/
theorem op9404 : Curated100Frontier9404 :=
  ⟨C, inferInstance, inferInstance, inferInstance, nonsemiregular (0 : I)⟩

/-- TBE-OP-9410. With a dispersion point, submetrizable, without a $σ$-locally finite base. -/
theorem op9410 : Curated100Frontier9410 :=
  ⟨F, inferInstance, inferInstance, inferInstance, nonsigma apexPt⟩

/-- TBE-OP-9460. Simply connected, Urysohn, not semiregular. -/
theorem op9460 : Curated100Frontier9460 :=
  ⟨C, inferInstance, inferInstance, inferInstance, nonsemiregular (0 : I)⟩

/-- TBE-OP-9621. With a dispersion point, submetrizable, meagre. -/
theorem op9621 : Curated100Frontier9621 :=
  ⟨F, inferInstance, inferInstance, inferInstance, not_not.mpr (meagre apexPt)⟩

/-- TBE-OP-9785. Biconnected, submetrizable, not realcompact. -/
theorem op9785 : Curated100Frontier9785 :=
  ⟨F, inferInstance, inferInstance, inferInstance, nonreal apexPt⟩

/-- TBE-OP-9818. Simply connected, submetrizable, not realcompact. -/
theorem op9818 : Curated100Frontier9818 :=
  ⟨C, inferInstance, inferInstance, inferInstance, nonreal (0 : I)⟩

/-- TBE-OP-9849. Contractible, submetrizable, not regular. -/
theorem op9849 : Curated100Frontier9849 :=
  ⟨C, inferInstance, inferInstance, inferInstance, nonreg (0 : I)⟩

/-- TBE-OP-9886. Simply connected, submetrizable, not completely regular. -/
theorem op9886 : Curated100Frontier9886 :=
  ⟨C, inferInstance, inferInstance, inferInstance, noncr (0 : I)⟩

/-- TBE-OP-9889. Hereditarily Lindelöf, Urysohn, not countably tight. -/
theorem op9889 : Curated100Frontier9889 :=
  ⟨D, inferInstance, inferInstance, inferInstance, not_tight⟩

/-- TBE-OP-9920. Functionally Hausdorff, hereditarily Lindelöf, not countably tight. -/
theorem op9920 : Curated100Frontier9920 :=
  ⟨D, inferInstance, inferInstance, inferInstance, not_tight⟩

/-- TBE-OP-9994. Hereditarily Lindelöf, Hausdorff, not countably tight. -/
theorem op9994 : Curated100Frontier9994 :=
  ⟨D, inferInstance, inferInstance, inferInstance, not_tight⟩

/-- TBE-OP-10129. Contractible, submetrizable, not completely regular. -/
theorem op10129 : Curated100Frontier10129 :=
  ⟨C, inferInstance, inferInstance, inferInstance, noncr (0 : I)⟩

/-- TBE-OP-10144. Simply connected, submetrizable, not regular. -/
theorem op10144 : Curated100Frontier10144 :=
  ⟨C, inferInstance, inferInstance, inferInstance, nonreg (0 : I)⟩

/-- TBE-OP-10235. Biconnected, submetrizable, not Baire. -/
theorem op10235 : Curated100Frontier10235 :=
  ⟨F, inferInstance, inferInstance, inferInstance, nonbaire⟩

/-- TBE-OP-10283. Arc connected, submetrizable, not countably tight. -/
theorem op10283 : Curated100Frontier10283 :=
  ⟨C, inferInstance, inferInstance, inferInstance, nontight (0 : I)⟩

/-- TBE-OP-10307. Contractible, submetrizable, not realcompact. -/
theorem op10307 : Curated100Frontier10307 :=
  ⟨C, inferInstance, inferInstance, inferInstance, nonreal (0 : I)⟩

/-- TBE-OP-10325. With a dispersion point, submetrizable, not realcompact. -/
theorem op10325 : Curated100Frontier10325 :=
  ⟨F, inferInstance, inferInstance, inferInstance, nonreal apexPt⟩

/-- TBE-OP-10380. Hereditarily Lindelöf, totally disconnected, not countably tight. -/
theorem op10380 : Curated100Frontier10380 :=
  ⟨D, inferInstance, inferInstance, inferInstance, not_tight⟩

/-- TBE-OP-10463. Hereditarily Lindelöf, submetrizable, not countably tight. -/
theorem op10463 : Curated100Frontier10463 :=
  ⟨D, inferInstance, inferInstance, inferInstance, not_tight⟩

/-- TBE-OP-10573. Contractible, submetrizable, not countably tight. -/
theorem op10573 : Curated100Frontier10573 :=
  ⟨C, inferInstance, inferInstance, inferInstance, nontight (0 : I)⟩

/-- TBE-OP-10704. Simply connected, submetrizable, not countably tight. -/
theorem op10704 : Curated100Frontier10704 :=
  ⟨C, inferInstance, inferInstance, inferInstance, nontight (0 : I)⟩

/-- TBE-OP-10757. Hereditarily Lindelöf, submetrizable, not hereditarily separable. -/
theorem op10757 : Curated100Frontier10757 :=
  ⟨D, inferInstance, inferInstance, inferInstance, nonhs⟩

/-- TBE-OP-10966. Contractible, submetrizable, not countably metacompact. -/
theorem op10966 : Curated100Frontier10966 :=
  ⟨C, inferInstance, inferInstance, inferInstance, noncm (0 : I)⟩

/-- TBE-OP-10997. Hereditarily Lindelöf, submetrizable, not separable. -/
theorem op10997 : Curated100Frontier10997 :=
  ⟨D, inferInstance, inferInstance, inferInstance, not_sep⟩

/-- TBE-OP-11055. Simply connected, submetrizable, not countably metacompact. -/
theorem op11055 : Curated100Frontier11055 :=
  ⟨C, inferInstance, inferInstance, inferInstance, noncm (0 : I)⟩

end

end TopologyByExample.OpenProblems.Solutions.SubmetricBouquets
