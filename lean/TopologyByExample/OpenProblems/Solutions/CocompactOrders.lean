/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.OpenProblems.Solutions.TbeOp5650
import TopologyByExample.Spaces.LongSpaceCardinalities
import TopologyByExample.Theorems.FixedMore
import TopologyByExample.Theorems.PathToArc
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Operators.SmythPowerdomain.Basic
import Mathlib.Order.Filter.Ultrafilter.Cardinality

/-!
# The cocompact topology on the long line and the first uncountable ordinal

On an ω-bounded Hausdorff space, the cocompact topology does not change
convergent sequences. Thus if the original space is first countable, every
self-map continuous in the coarser topology was continuous originally.
Moreover, every originally closed subset becomes compact. In a noncompact
locally compact ordered example the closed tails witness failure of
well-filteredness.

The long line gives a homogeneous example with the fixed point property.
The ordinal space gives a totally path disconnected example.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Filter
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.CocompactOrders

open FrontierMined

private def Co (A : Type) := A

variable {A : Type} [TopologicalSpace A] [T2Space A]

private def e : A ≃ Co A := Equiv.refl _

private instance : TopologicalSpace (Co A) where
  IsOpen U := U.Nonempty → IsCompact (e ⁻¹' Uᶜ)
  isOpen_univ := by simp
  isOpen_inter U V hu hv h := by
    rw [compl_inter,preimage_union]
    exact (hu (h.mono inter_subset_left)).union (hv (h.mono inter_subset_right))
  isOpen_sUnion F hF h := by
    obtain ⟨x,U,hu,hx⟩ := h
    refine (hF U hu ⟨x,hx⟩).of_isClosed_subset ?_
      (preimage_mono (compl_subset_compl.mpr (subset_sUnion_of_mem hu)))
    rw [sUnion_eq_biUnion,compl_iUnion₂,preimage_iInter₂]
    apply isClosed_biInter
    intro V hv
    rcases V.eq_empty_or_nonempty with rfl|hn
    · simp
    exact (hF V hv hn).isClosed

private theorem co_open {K : Set A} (hk : IsCompact K) : IsOpen (e '' K)ᶜ := by
  intro _
  simpa only [compl_compl,preimage_image_eq _ e.injective] using hk

private instance : T1Space (Co A) := by
  constructor
  intro x
  obtain ⟨y,rfl⟩ := e.surjective x
  exact isOpen_compl_iff.mp (by simpa using (co_open (isCompact_singleton (x := y))))

private theorem cont : Continuous (e : A → Co A) := by
  apply continuous_def.mpr
  intro U hu
  rcases U.eq_empty_or_nonempty with rfl|hn
  · simp
  rw [← isClosed_compl_iff,← preimage_compl]
  exact (hu hn).isClosed

private theorem compact {S : Set A} (hs : IsClosed S) : IsCompact (e '' S) := by
  classical
  rcases S.eq_empty_or_nonempty with rfl|⟨x,hx⟩
  · simp
  apply isCompact_of_finite_subcover
  intro ι U ho hU
  obtain ⟨i,hi⟩ := mem_iUnion.mp (hU (mem_image_of_mem e hx))
  have hk := ((ho i ⟨_,hi⟩).inter_right hs).image cont
  obtain ⟨s,hs⟩ := hk.elim_finite_subcover U ho ((image_mono inter_subset_right).trans hU)
  refine ⟨insert i s,?_⟩
  rintro _ ⟨y,hy,rfl⟩
  by_cases h : e y ∈ U i
  · exact mem_iUnion₂.mpr ⟨i,Finset.mem_insert_self _ _,h⟩
  obtain ⟨j,hj,hj'⟩ := mem_iUnion₂.mp (hs ⟨y,⟨h,hy⟩,rfl⟩)
  exact mem_iUnion₂.mpr ⟨j,Finset.mem_insert_of_mem hj,hj'⟩

private theorem obstruction [LinearOrder A] [OrderTopology A] [NoMaxOrder A] [Nonempty A]
    {Y : Type} [TopologicalSpace Y] [T1Space Y]
    {i : Co A → Y} (hi : Function.Injective i) (hc : Continuous i) :
    ¬WellFilteredSpace Y := by
  intro h
  let T (x : A) := i '' (e '' Ici x)
  have hd : DirectedOn (· ⊇ ·) (range T) := by
    rintro _ ⟨x,rfl⟩ _ ⟨y,rfl⟩
    exact ⟨_,mem_range_self (max x y),
      image_mono (image_mono (Ici_subset_Ici.mpr (le_max_left _ _))),
      image_mono (image_mono (Ici_subset_Ici.mpr (le_max_right _ _)))⟩
  have hk : ∀ S ∈ range T, IsCompact S ∧ IsSaturated S := by
    rintro _ ⟨a,rfl⟩
    exact ⟨(compact isClosed_Ici).image hc,SmythPowerdomain.isSaturated_of_t1Space _⟩
  have he : ⋂₀ range T ⊆ (∅ : Set Y) := by
    intro y hy
    obtain ⟨a⟩ := (inferInstance : Nonempty A)
    obtain ⟨_,⟨x,_,rfl⟩,rfl⟩ := hy _ (mem_range_self a)
    obtain ⟨b,hb⟩ := exists_gt x
    exact hb.not_ge (e.injective.mem_set_image.mp
      (hi.mem_set_image.mp (hy _ (mem_range_self b))))
  obtain ⟨_,⟨x,rfl⟩,hempty⟩ := h.exists_subset_of_sInter_subset (range T)
    (range_nonempty _) hd hk ∅ isOpen_empty he
  exact hempty (mem_image_of_mem i (mem_image_of_mem e (self_mem_Ici (a := x))))

private def Bounded (A : Type) [TopologicalSpace A] : Prop :=
  ∀ S : Set A, S.Countable → IsCompact (closure S)

private theorem restore {ι : Type} {l : Filter ι} {u : ι → Co A} {x : Co A}
    (hk : IsCompact (closure (range (e.symm ∘ u))))
    (h : Tendsto u l (𝓝 x)) : Tendsto (e.symm ∘ u) l (𝓝 (e.symm x)) := by
  apply tendsto_nhds.mpr
  intro U hu hx
  let K := closure (range (e.symm ∘ u))
  have ho := co_open (hk.inter_right hu.isClosed_compl)
  have hmem : x ∈ (e '' (K ∩ Uᶜ))ᶜ := by
    rintro ⟨y,⟨_,hy⟩,rfl⟩
    exact hy (by simpa only [Equiv.symm_apply_apply] using hx)
  filter_upwards [h.eventually (ho.mem_nhds hmem)] with n hn
  by_contra h'
  exact hn ⟨_,⟨subset_closure (mem_range_self n),h'⟩,e.apply_symm_apply (u n)⟩

private theorem original (hb : Bounded A) {u : ℕ → Co A} {x : Co A}
    (h : Tendsto u atTop (𝓝 x)) : Tendsto (e.symm ∘ u) atTop (𝓝 (e.symm x)) :=
  restore (hb _ (countable_range _)) h

private theorem us (hb : Bounded A) : UniqueSequentialLimitsSpace (Co A) :=
  ⟨fun h k ↦ e.symm.injective (tendsto_nhds_unique (original hb h) (original hb k))⟩

private theorem recover (hb : Bounded A) {Y : Type} [TopologicalSpace Y] [SequentialSpace Y]
    {f : Y → Co A} (hf : Continuous f) : Continuous (e.symm ∘ f) :=
  continuous_iff_seqContinuous.mpr fun _ _ hu ↦ original hb ((hf.tendsto _).comp hu)

private theorem move {f : A → A} (hf : IsClosedEmbedding f) :
    Continuous (e ∘ f ∘ e.symm : Co A → Co A) := by
  apply continuous_def.mpr
  intro U hu h
  have hn : U.Nonempty := ⟨_,h.choose_spec⟩
  exact hf.isCompact_preimage (hu hn)

private abbrev L := Co LongLine

private theorem bounded_line : Bounded LongLine := by
  intro S hs
  obtain ⟨⟨b,hb⟩,⟨a,ha⟩⟩ := LongLine.bddAbove_bddBelow_of_countable hs
  exact isCompact_Icc.of_isClosed_subset isClosed_closure
    (closure_minimal (show S ⊆ Icc a b from fun x hx ↦ ⟨ha hx,hb hx⟩) isClosed_Icc)

private instance : UniqueSequentialLimitsSpace L := us bounded_line

private theorem bad : ¬WellFilteredSpace L :=
  obstruction (i := id) Function.injective_id continuous_id

private instance : HomogeneousSpace L := by
  constructor
  intro x y
  obtain ⟨x',hx'⟩ := exists_gt (e.symm x : LongLine)
  obtain ⟨y',hy'⟩ := exists_gt (e.symm y : LongLine)
  obtain ⟨f,hf,-⟩ := TbeOp5650.exists_homeomorph_pair hx' hy'
  let g : L ≃ L := (e.symm.trans f.toEquiv).trans e
  exact ⟨⟨g,move f.isClosedEmbedding,move f.symm.isClosedEmbedding⟩,
    (congrArg e hf).trans (e.apply_symm_apply y)⟩

private instance : FixedPointProperty L := by
  constructor
  intro f hf
  obtain ⟨x,hx⟩ := LongLine.fixedPointProperty.out _ (recover bounded_line (hf.comp cont))
  exact ⟨e x,e.symm.injective (hx.trans (e.symm_apply_apply x).symm)⟩

private instance : InjectivelyPathConnectedSpace L := by
  constructor
  intro x y h
  obtain ⟨p,hp⟩ := (injectivelyPathConnectedSpace_of_t2_pathPreconnected (X
      := LongLine)).exists_injective_path
    _ _ (e.symm.injective.ne h)
  exact ⟨(p.map cont).cast (e.apply_symm_apply x).symm (e.apply_symm_apply y).symm,
    e.injective.comp hp⟩

private theorem card : Cardinal.mk L = Cardinal.continuum := LongSpaceCardinalities.longLine

private theorem no_beta : ¬ContainsBetaNat L := by
  rintro ⟨f,hf⟩
  have h := Cardinal.mk_le_of_injective hf.injective
  rw [card,Cardinal.mk_ultrafilter_of_infinite,Cardinal.mk_nat,Cardinal.two_power_aleph0] at h
  exact (Cardinal.cantor _).not_ge h


private abbrev W := Co OmegaOne

private instance : UniqueSequentialLimitsSpace W := us OmegaOne.omegaBounded

private theorem bad_w : ¬WellFilteredSpace W :=
  obstruction (i := id) Function.injective_id continuous_id

private instance : TotallyPathDisconnectedSpace W := by
  have := OmegaOne.scatteredSpace
  refine ⟨fun x y ⟨p⟩ ↦ e.symm.injective ?_⟩
  have h := (isPreconnected_range (recover OmegaOne.omegaBounded p.continuous)).subsingleton
  simpa using h (mem_range_self 0) (mem_range_self 1)

private theorem escape (x : W) : Tendsto (e : OmegaOne → W) atTop (𝓝 x) := by
  apply tendsto_nhds.mpr
  intro U hu hx
  obtain ⟨b,hb⟩ := (hu ⟨x,hx⟩).bddAbove
  filter_upwards [eventually_gt_atTop b] with n hn
  exact by_contra fun h ↦ hn.not_ge (hb h)

private instance : RadialSpace W := by
  apply RadialSpace.of_net
  intro S x hx
  by_cases h : BddAbove (e ⁻¹' S)
  · obtain ⟨b,hb⟩ := h
    have h' : e.symm x ∈ closure (e ⁻¹' S : Set OmegaOne) := by
      by_contra h'
      have hk := (OmegaOne.isCompact_Iic b).of_isClosed_subset isClosed_closure
        (closure_minimal (show e ⁻¹' S ⊆ Iic b from fun _ hy ↦ hb hy) isClosed_Iic)
      have ho := co_open hk
      have hn : x ∈ (e '' closure (e ⁻¹' S))ᶜ := by
        rintro ⟨a,ha,rfl⟩
        exact h' (by simpa using ha)
      obtain ⟨y,hy,hs⟩ := mem_closure_iff.mp hx _ ho hn
      exact hy ⟨e.symm y,subset_closure (by simpa),e.apply_symm_apply y⟩
    obtain ⟨u,hu,ht⟩ := mem_closure_iff_seq_limit.mp h'
    refine ⟨ℕ,inferInstance,inferInstance,inferInstance,e ∘ u,hu,?_⟩
    simpa only [Equiv.apply_symm_apply] using (cont.tendsto _).comp ht
  have h' (a : OmegaOne) : ∃ b : OmegaOne, b ∈ e ⁻¹' S ∧ a < b := by
    by_contra! hn
    exact h ⟨a,fun _ hy ↦ hn _ hy⟩
  choose g hg hgt using h'
  exact ⟨OmegaOne,inferInstance,inferInstance,inferInstance,e ∘ g,hg,
    (escape x).comp (tendsto_atTop_mono (fun n ↦ (hgt n).le) tendsto_id)⟩

private instance : FixedPointProperty W := by
  constructor
  intro f hf
  let g : OmegaOne → OmegaOne := e.symm ∘ f ∘ e
  have hg : Continuous g := recover OmegaOne.omegaBounded (hf.comp cont)
  suffices ∃ x, g x = x by
    obtain ⟨x,hx⟩ := this
    exact ⟨e x,e.symm.injective (hx.trans (e.symm_apply_apply x).symm)⟩
  by_cases h : BddAbove (range g)
  · obtain ⟨b,hb⟩ := h
    have hk : IsCompact (closure (range g)) :=
      (OmegaOne.isCompact_Iic b).of_isClosed_subset isClosed_closure
        (closure_minimal (fun _ hy ↦ hb hy) isClosed_Iic)
    have ht (a) : Tendsto g atTop (𝓝 (g a)) :=
      restore (u := f ∘ e) hk ((hf.tendsto _).comp (escape (e a)))
    exact ⟨g ⊥,tendsto_nhds_unique (ht _) (ht ⊥)⟩
  have aux (a : OmegaOne) : ∃ b, a < b ∧ g a ≤ b ∧ a ≤ g b := by
    let m := max a (g a)
    obtain ⟨c,hc⟩ := ((OmegaOne.isCompact_Iic m).image hg).bddAbove
    by_contra! hn
    refine h ⟨max a c,?_⟩
    rintro _ ⟨b,rfl⟩
    rcases le_or_gt b m with hb|hb
    · exact le_max_of_le_right (hc (mem_image_of_mem g hb))
    exact le_max_of_le_left (hn b ((le_max_left _ _).trans_lt hb)
      ((le_max_right _ _).trans hb.le)).le
  choose step hs h₁ h₂ using aux
  let u (n : ℕ) := step^[n] ⊥
  have he (n) : u (n+1) = step (u n) := Function.iterate_succ_apply' _ _ _
  have hm : Monotone u := monotone_nat_of_le_succ fun n ↦ by rw [he]; exact (hs _).le
  have ht := tendsto_atTop_ciSup hm (OmegaOne.bddAbove_of_countable (countable_range u))
  have ht' := ht.comp (tendsto_add_atTop_nat 1)
  refine ⟨_,le_antisymm (le_of_tendsto_of_tendsto' ((hg.tendsto _).comp ht) ht'
    (fun n ↦ ?_)) (le_of_tendsto_of_tendsto' ht ((hg.tendsto _).comp ht') (fun n ↦ ?_))⟩
  · change g (u n) ≤ u (n+1)
    rw [he]; exact h₁ _
  · change u n ≤ g (u (n+1))
    rw [he]; exact h₂ _


private instance : SimplyConnectedSpace L := by
  have : Nonempty L := inferInstanceAs (Nonempty LongLine)
  refine simply_connected_iff_loops_nullhomotopic.mpr
    ⟨⟨inferInstance,PathPreconnectedSpace.joined⟩,fun x p ↦ ?_⟩
  have hp := recover bounded_line p.continuous
  obtain ⟨a,ha⟩ := (isCompact_range hp).bddBelow
  obtain ⟨b,hb⟩ := (isCompact_range hp).bddAbove
  obtain ⟨c,hc⟩ := exists_gt b
  have hsub (t) : e.symm (p t) ∈ Icc a c :=
    ⟨ha (mem_range_self t),(hb (mem_range_self t)).trans hc.le⟩
  obtain ⟨g⟩ := LongLine.nonempty_homeomorph_Icc
    (lt_of_le_of_lt ((ha (mem_range_self 0)).trans (hb (mem_range_self 0))) hc)
  have : ContractibleSpace (Icc a c) :=
    g.contractibleSpace_iff.mpr ((convex_Icc (0 : ℝ) 1).contractibleSpace ⟨0,by simp⟩)
  let y : Icc a c := ⟨e.symm x,by simpa using hsub 0⟩
  let q : Path y y := {
    toFun := fun t ↦ ⟨e.symm (p t),hsub t⟩
    continuous_toFun := hp.subtype_mk hsub
    source' := Subtype.ext (congrArg e.symm p.source)
    target' := Subtype.ext (congrArg e.symm p.target) }
  let m : C(Icc a c,L) := ⟨e ∘ Subtype.val,cont.comp continuous_subtypeVal⟩
  exact (SimplyConnectedSpace.paths_homotopic q (Path.refl y)).map m

/-- TBE-OP-8130. Cardinality excludes βℕ. -/
public theorem op8130 : Curated100Frontier8130 :=
  ⟨L,inferInstance,inferInstance,no_beta,bad⟩

/-- TBE-OP-9098. The cocompact long line has cardinality continuum. -/
public theorem op9098 : Curated100Frontier9098 :=
  ⟨L,inferInstance,card,inferInstance,bad⟩

/-- TBE-OP-9571. Every loop lifts to an ordinary compact interval. -/
public theorem op9571 : Curated100Frontier9571 :=
  ⟨L,inferInstance,inferInstance,inferInstance,bad⟩

/-- TBE-OP-10098. Ordinary homeomorphisms preserve the cocompact topology. -/
public theorem op10098 : Curated100Frontier10098 :=
  ⟨L,inferInstance,inferInstance,inferInstance,bad⟩

/-- TBE-OP-10110. Ordinary paths remain continuous. -/
public theorem op10110 : Curated100Frontier10110 :=
  ⟨L,inferInstance,inferInstance,inferInstance,bad⟩

/-- TBE-OP-10424. Ordinary injective paths remain continuous. -/
public theorem op10424 : Curated100Frontier10424 :=
  ⟨L,inferInstance,inferInstance,inferInstance,bad⟩

/-- TBE-OP-10481. Homogeneity and the fixed point property hold together. -/
public theorem op10481 : Curated100Frontier10481 :=
  ⟨L,inferInstance,inferInstance,inferInstance,bad⟩

/-- TBE-OP-10490. Unbounded subsets of ω₁ converge along the ordinal order. -/
public theorem op10490 : Curated100Frontier10490 :=
  ⟨W,inferInstance,inferInstance,inferInstance,bad_w⟩

/-- TBE-OP-10586. The cocompact long line is T₁ with the fixed point property. -/
public theorem op10586 : Curated100Frontier10586 :=
  ⟨L,inferInstance,inferInstance,inferInstance,bad⟩

/-- TBE-OP-10672. Unique sequential limits and the fixed point property hold together. -/
public theorem op10672 : Curated100Frontier10672 :=
  ⟨L,inferInstance,inferInstance,inferInstance,bad⟩

/-- TBE-OP-10848. The ordinal version has the fixed point property and no nonconstant paths. -/
public theorem op10848 : Curated100Frontier10848 :=
  ⟨W,inferInstance,inferInstance,inferInstance,bad_w⟩

end TopologyByExample.OpenProblems.Solutions.CocompactOrders
