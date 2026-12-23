/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PortAdjunctionCover
public import TopologyByExample.Theorems.LiphamBouquet
public import TopologyByExample.Spaces.SharpBouquetModels

/-!
# Laws for port adjunctions and port bouquets

A port adjunction attaches copies of a space `Y`, indexed by `B`, to a space `Z` along a set `P` of
ports all of whose subsets are closed, and carries the final topology. A port bouquet over `B`
replaces one port by `B` and shares the others.

## Main results

* `TopologyByExample.PortAdjunction.metacompactSpace`: a metacompact spine and paracompact
  Hausdorff copies give a metacompact adjunction.
* `TopologyByExample.PortAdjunction.semiregularSpace`: if the copies are paracompact Hausdorff
  without isolated ports, and every point of the spine is a port of some copy, the adjunction is
  semiregular.
* `TopologyByExample.PortAdjunction.sequentialSpace`: sequentiality passes to adjunctions.
* `TopologyByExample.PortBouquet.not_frechetUrysohnSpace`: a nontrivial convergent sequence in the
  base destroys the Fréchet–Urysohn property.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample

namespace PortAdjunction

variable {B Z : Type*} {Y : Type} {P : Set Y} {attach : B → P → Z}
  [TopologicalSpace Z] [TopologicalSpace Y]

local notation "W" => PortAdjunction B Z P attach

private theorem expansion' [ParacompactSpace Y] [T2Space Y] (hP : ∀ s ⊆ P, IsClosed s) :
    ∃ D : P → Set Y, (∀ p, IsOpen (D p)) ∧ (∀ p, p.val ∈ D p) ∧
      IsDiscreteFamily fun p ↦ closure (D p) := by
  obtain ⟨E, hEo, hpE, -, hEd⟩ := SharpBouquet.shrink_port_expansion (P := P) hP
  exact ⟨E, hEo, hpE, hEd⟩

private theorem eq_of_mem {D : P → Set Y}
    (hD : IsDiscreteFamily fun p ↦ closure (D p)) {p q : P} {y : Y} (hp : y ∈ closure (D p))
    (hq : y ∈ closure (D q)) : p = q := by
  by_contra h
  exact disjoint_left.mp (hD.pairwiseDisjoint h) hp hq

private theorem isOpen_extend {D : P → Set Y} (hDo : ∀ p, IsOpen (D p))
    (hpD : ∀ p, p.val ∈ D p) (hD : IsDiscreteFamily fun p ↦ closure (D p)) {s : Set Z}
    (hs : IsOpen s) :
    IsOpen (glueSet (attach := attach) s fun b ↦ ⋃ p : P, ⋃ (_ : attach b p ∈ s), D p) := by
  refine isOpen_glueSet hs (fun b ↦ isOpen_iUnion fun p ↦ isOpen_iUnion fun _ ↦ hDo p)
    fun b p ↦ ⟨fun h ↦ ?_, fun h ↦ mem_iUnion₂.mpr ⟨p, h, hpD p⟩⟩
  obtain ⟨q, hq, hpq⟩ := mem_iUnion₂.mp h
  exact eq_of_mem hD (subset_closure (hpD p)) (subset_closure hpq) ▸ hq

/-- Attaching metrizable copies along a closed discrete set preserves metacompactness. -/
theorem metacompactSpace [MetrizableSpace Y] [Nonempty Z] [MetacompactSpace Z]
    (hP : ∀ s ⊆ P, IsClosed s) : MetacompactSpace W := by
  classical
  let := metrizableSpaceMetric Y
  obtain ⟨D, hDo, hpD, hD⟩ := expansion' (P := P) hP
  let r : W → Z
    | spine z => z
    | bulk b y => if h : ∃ p, y.val ∈ D p then attach b h.choose else Classical.arbitrary Z
  let N : Set W := glueSet univ fun b ↦ ⋃ p : P, ⋃ (_ : attach b p ∈ (univ : Set Z)), D p
  have hN : IsOpen N := isOpen_extend hDo hpD hD isOpen_univ
  have hr : ContinuousOn r N := by
    refine (continuousOn_open_iff hN).mpr fun s hs ↦ ?_
    convert isOpen_extend (attach := attach) hDo hpD hD hs using 1
    ext x
    cases x with
    | spine z => exact ⟨fun h ↦ h.2, fun h ↦ ⟨trivial, h⟩⟩
    | bulk b y =>
      constructor
      · rintro ⟨hx, hs'⟩
        obtain ⟨p, -, hp⟩ := mem_iUnion₂.mp hx
        have h : ∃ p, y.val ∈ D p := ⟨p, hp⟩
        change (if h : ∃ p, y.val ∈ D p then _ else _) ∈ s at hs'
        rw [dite_eq_left h] at hs'
        exact mem_iUnion₂.mpr ⟨_, hs', h.choose_spec⟩
      · intro hx
        obtain ⟨p, hps, hp⟩ := mem_iUnion₂.mp hx
        have h : ∃ p, y.val ∈ D p := ⟨p, hp⟩
        refine ⟨mem_iUnion₂.mpr ⟨p, trivial, hp⟩, ?_⟩
        change (if h : ∃ p, y.val ∈ D p then _ else _) ∈ s
        rw [dite_eq_left h, eq_of_mem hD (subset_closure h.choose_spec) (subset_closure hp)]
        exact hps
  have hPo : IsOpen Pᶜ := (hP P Subset.rfl).isOpen_compl
  let k : (Σ _ : B, (Pᶜ : Set Y)) → W := fun x ↦ bulk x.1 x.2
  have hk : IsOpenEmbedding k := by
    refine .of_continuous_injective_isOpenMap (continuous_sigma_iff.mpr fun b ↦ ?_) ?_
      (isOpenMap_sigma.mpr fun b s hs ↦ ?_)
    · convert (continuous_copy (attach := attach) b).comp
        (continuous_subtypeVal (p := (· ∈ Pᶜ))) using 1
      funext y
      exact (copy_nonport b y).symm
    · rintro ⟨b, y⟩ ⟨d, z⟩ h
      cases h
      rfl
    · convert open_copy (attach := attach) b (hPo.isOpenMap_subtypeVal s hs) (by
        rintro _ ⟨y, -, rfl⟩
        exact y.property) using 1
      rw [image_image]
      exact image_congr fun y _ ↦ (copy_nonport b y).symm
  refine metacompactSpace_of_neighbourhood_retract (j := spine) (r := r) (k := k) continuous_spine
    hN hr (fun _ ↦ trivial) (fun _ ↦ rfl) hk fun x hx ↦ ?_
  cases x with
  | spine z => exact (hx ⟨z, rfl⟩).elim
  | bulk b y => exact ⟨⟨b, y⟩, rfl⟩

/-- Attaching sequential copies to a sequential space gives a sequential space. -/
theorem sequentialSpace [SequentialSpace Y] [SequentialSpace Z] : SequentialSpace W where
  isClosed_of_seq s hs := by
    refine isClosed_iff.mpr ⟨IsSeqClosed.isClosed fun u z hu hz ↦ ?_,
      fun b ↦ IsSeqClosed.isClosed fun u z hu hz ↦ ?_⟩
    · exact hs hu ((continuous_spine.tendsto z).comp hz)
    · exact hs hu (((continuous_copy b).tendsto z).comp hz)

/-- A port adjunction is semiregular if its copies are paracompact Hausdorff without isolated
ports and every point of the spine is a port of some copy. -/
theorem semiregularSpace [ParacompactSpace Y] [T2Space Y] (hP : ∀ s ⊆ P, IsClosed s)
    (hn : ∀ p : P, (𝓝[≠] p.val).NeBot) (ha : ∀ z : Z, ∃ b p, attach b p = z) :
    SemiregularSpace W := by
  classical
  obtain ⟨D, hDo, hpD, hD⟩ := expansion' (P := P) hP
  have hPc : IsClosed P := hP P Subset.rfl
  refine semiregularSpace_of_interior_closure fun x O hO hx ↦ ?_
  cases x with
  | spine z =>
    let V : Set Z := spine ⁻¹' O
    have step (b : B) (p : P) (h : attach b p ∈ V) :
        ∃ U, IsOpen U ∧ p.val ∈ U ∧ closure U ⊆ D p ∩ copy (attach := attach) b ⁻¹' O := by
      refine SharpBouquet.regular_shrink ((hDo p).inter (hO.preimage (continuous_copy b)))
        ⟨hpD p, ?_⟩
      rw [mem_preimage, copy_port]
      exact h
    choose U hUo hpU hUD using step
    let C : Set W := glueSet V fun b ↦ ⋃ p : P, ⋃ (h : attach b p ∈ V), U b p h
    let K : Set W := glueSet univ fun b ↦ ⋃ p : P, ⋃ (h : attach b p ∈ V), closure (U b p h)
    have hC : IsOpen C := by
      refine isOpen_glueSet (hO.preimage continuous_spine)
        (fun b ↦ isOpen_iUnion fun p ↦ isOpen_iUnion fun h ↦ hUo b p h)
        fun b p ↦ ⟨fun h ↦ ?_, fun h ↦ mem_iUnion₂.mpr ⟨p, h, hpU b p h⟩⟩
      obtain ⟨q, hq, hpq⟩ := mem_iUnion₂.mp h
      exact eq_of_mem hD (subset_closure (hpD p))
        (subset_closure (hUD b q hq (subset_closure hpq)).1) ▸ hq
    have hK : IsClosed K := by
      refine isClosed_iff.mpr ⟨isClosed_univ, fun b ↦ ?_⟩
      have h : copy (attach := attach) b ⁻¹' K =
          P ∪ ⋃ p : P, ⋃ (h : attach b p ∈ V), closure (U b p h) := by
        ext y
        by_cases hy : y ∈ P
        · rw [mem_preimage, copy_port b (⟨y, hy⟩ : P)]
          exact ⟨fun _ ↦ Or.inl hy, fun _ ↦ trivial⟩
        · rw [mem_preimage, copy_nonport b (⟨y, hy⟩ : ↥Pᶜ)]
          exact ⟨Or.inr, fun h ↦ h.resolve_left hy⟩
      rw [h]
      refine hPc.union (LocallyFinite.isClosed_iUnion (fun y ↦ ?_) fun p ↦ ?_)
      · obtain ⟨T, hT, hyT, hTd⟩ := hD y
        refine ⟨T, hT.mem_nhds hyT, Subsingleton.finite fun p hp q hq ↦ hTd p q ?_ ?_⟩
        · obtain ⟨w, hw, hwT⟩ := hp
          obtain ⟨h, hw⟩ := mem_iUnion.mp hw
          exact ⟨w, hwT, subset_closure (hUD b p h hw).1⟩
        · obtain ⟨w, hw, hwT⟩ := hq
          obtain ⟨h, hw⟩ := mem_iUnion.mp hw
          exact ⟨w, hwT, subset_closure (hUD b q h hw).1⟩
      · by_cases h : attach b p ∈ V
        · simp only [h, iUnion_true]
          exact isClosed_closure
        · simp only [h, iUnion_false]
          exact isClosed_empty
    have hCK : closure C ⊆ K := closure_minimal (fun w hw ↦ by
      cases w with
      | spine _ => trivial
      | bulk b y =>
        obtain ⟨p, h, hy⟩ := mem_iUnion₂.mp hw
        exact mem_iUnion₂.mpr ⟨p, h, subset_closure hy⟩) hK
    refine ⟨C, hC, hx, fun w hw ↦ ?_⟩
    cases w with
    | bulk b y =>
      obtain ⟨p, h, hy⟩ := mem_iUnion₂.mp (hCK (interior_subset hw))
      have := (hUD b p h hy).2
      rwa [mem_preimage, copy_nonport] at this
    | spine z' =>
      obtain ⟨b, p, rfl⟩ := ha z'
      have hT : IsOpen (copy (attach := attach) b ⁻¹' interior (closure C) ∩ D p ∩
          (P \ {p.val})ᶜ) := ((isOpen_interior.preimage (continuous_copy b)).inter (hDo p)).inter
        (hP _ sdiff_subset).isOpen_compl
      have hpT : p.val ∈ copy (attach := attach) b ⁻¹' interior (closure C) ∩ D p ∩
          (P \ {p.val})ᶜ := by
        refine ⟨⟨?_, hpD p⟩, fun h ↦ h.2 rfl⟩
        rw [mem_preimage, copy_port]
        exact hw
      obtain ⟨y, hyp, ⟨hyC, hyD⟩, hyP⟩ := (hn p).nonempty_of_mem
        (inter_mem self_mem_nhdsWithin (mem_nhdsWithin_of_mem_nhds (hT.mem_nhds hpT)))
      have hyP' : y ∉ P := fun h ↦ hyP ⟨h, hyp⟩
      have h₁ := hCK (interior_subset hyC)
      rw [copy_nonport b (⟨y, hyP'⟩ : ↥Pᶜ)] at h₁
      obtain ⟨q, h, hy⟩ := mem_iUnion₂.mp h₁
      rw [eq_of_mem hD (subset_closure hyD) (subset_closure (hUD b q h hy).1)]
      exact h
  | bulk b y =>
    have hx' : y.val ∈ copy (attach := attach) b ⁻¹' O ∩ Pᶜ := by
      refine ⟨?_, y.property⟩
      rw [mem_preimage, copy_nonport]
      exact hx
    obtain ⟨U, hU, hyU, hUG⟩ := SharpBouquet.regular_shrink
      ((hO.preimage (continuous_copy b)).inter hPc.isOpen_compl) hx'
    have hc : IsClosed (copy (attach := attach) b '' closure U) := by
      refine isClosed_iff.mpr ⟨?_, fun d ↦ ?_⟩
      · convert isClosed_empty (X := Z) using 1
        refine eq_empty_iff_forall_notMem.mpr ?_
        rintro z ⟨w, hw, h⟩
        rw [copy_nonport b (⟨w, (hUG hw).2⟩ : ↥Pᶜ)] at h
        cases h
      · have : copy (attach := attach) d ⁻¹' (copy b '' closure U) =
            {w | d = b ∧ w ∈ closure U} := by
          ext w
          constructor
          · rintro ⟨u, hu, h⟩
            rw [copy_nonport b (⟨u, (hUG hu).2⟩ : ↥Pᶜ)] at h
            by_cases hw : w ∈ P
            · rw [copy_port d (⟨w, hw⟩ : P)] at h
              cases h
            · rw [copy_nonport d (⟨w, hw⟩ : ↥Pᶜ)] at h
              cases h
              exact ⟨rfl, hu⟩
          · rintro ⟨rfl, hw⟩
            exact ⟨w, hw, rfl⟩
        rw [this]
        by_cases hd : d = b <;> simp [hd]
    refine ⟨copy b '' U, open_copy b hU fun z hz ↦ (hUG (subset_closure hz)).2,
      ⟨y.val, hyU, copy_nonport b y⟩, fun w hw ↦ ?_⟩
    obtain ⟨u, hu, rfl⟩ := closure_minimal (image_mono subset_closure) hc (interior_subset hw)
    exact (hUG hu).1

end PortAdjunction

namespace PortBouquet

variable {Y : Type} {P : Set Y} (B : Type*) (p : P) [TopologicalSpace Y] [TopologicalSpace B]

omit [TopologicalSpace Y] [TopologicalSpace B] in
/-- The inclusion of the base is injective. -/
theorem injective_base : Function.Injective (base B p) := fun _ _ h ↦
  Sum.inl.inj (PortAdjunction.spine.inj h)

/-- If the base is not metacompact, neither is the bouquet, and conversely over a metrizable
model. -/
theorem metacompactSpace_iff [Nonempty B] [MetrizableSpace Y] (hP : ∀ s ⊆ P, IsClosed s) :
    MetacompactSpace (Space B p) ↔ MetacompactSpace B := by
  refine ⟨fun _ ↦ (isClosedEmbedding_base B p hP).metacompactSpace, fun _ ↦ ?_⟩
  have : MetrizableSpace (Other p) := DiscreteTopology.metrizableSpace
  have : MetacompactSpace (Other p) := by
    let := metrizableSpaceMetric (Other p)
    infer_instance
  have : MetacompactSpace (B ⊕ Other p) := metacompactSpace_sum_iff.mpr ⟨‹_›, inferInstance⟩
  exact PortAdjunction.metacompactSpace hP

/-- Countable metacompactness of the bouquet is that of its base. -/
theorem countablyMetacompactSpace_iff [MetrizableSpace Y] (hP : ∀ s ⊆ P, IsClosed s) :
    CountablyMetacompactSpace (Space B p) ↔ CountablyMetacompactSpace B := by
  refine ⟨fun _ ↦ (isClosedEmbedding_base B p hP).countablyMetacompactSpace, fun _ ↦ ?_⟩
  let := metrizableSpaceMetric Y
  have : CountablyMetacompactSpace (B ⊕ Other p) :=
    countablyMetacompactSpace_sum_iff.mpr ⟨‹_›, inferInstance⟩
  exact PortAdjunction.countablyMetacompactSpace hP

/-- If the base is not countably paracompact, neither is the bouquet. -/
theorem not_countablyParacompactSpace (hP : ∀ s ⊆ P, IsClosed s)
    (h : ¬CountablyParacompactSpace B) : ¬CountablyParacompactSpace (Space B p) := fun _ ↦
  h (isClosedEmbedding_base B p hP).countablyParacompactSpace

/-- If the base is not countably tight, neither is the bouquet. -/
theorem not_countablyTightSpace (hP : ∀ s ⊆ P, IsClosed s) (h : ¬CountablyTightSpace B) :
    ¬CountablyTightSpace (Space B p) :=
  TailCleanupMainClosures.not_countablyTightSpace_of_isInducing
    (isClosedEmbedding_base B p hP).isInducing h

/-- If the base is not functionally Hausdorff, neither is the bouquet. -/
theorem not_functionallyHausdorffSpace (hP : ∀ s ⊆ P, IsClosed s)
    (h : ¬FunctionallyHausdorffSpace B) : ¬FunctionallyHausdorffSpace (Space B p) := fun _ ↦
  h (.of_injective_continuous (isClosedEmbedding_base B p hP).injective
    (isClosedEmbedding_base B p hP).continuous)

/-- If the base is not a Urysohn space, neither is the bouquet. -/
theorem not_t25Space (hP : ∀ s ⊆ P, IsClosed s) (h : ¬T25Space B) : ¬T25Space (Space B p) :=
  fun _ ↦ h (isClosedEmbedding_base B p hP).isEmbedding.t25Space

/-- The bouquet of copies of a sequential space over a sequential base is sequential. -/
theorem sequentialSpace [SequentialSpace B] [SequentialSpace Y] : SequentialSpace (Space B p) :=
  PortAdjunction.sequentialSpace

omit [TopologicalSpace Y] [TopologicalSpace B] in
/-- The projection onto the model is surjective. -/
theorem surjective_project [Nonempty B] : Function.Surjective (project B p) := fun y ↦
  ⟨_, project_copy B p (Classical.arbitrary B) y⟩

/-- The bouquet of copies of a paracompact Hausdorff space without isolated ports is
semiregular, whatever its base. -/
theorem semiregularSpace [Nonempty B] [ParacompactSpace Y] [T2Space Y]
    (hP : ∀ s ⊆ P, IsClosed s) (hn : ∀ p : P, (𝓝[≠] p.val).NeBot) :
    SemiregularSpace (Space B p) := by
  refine PortAdjunction.semiregularSpace hP hn ?_
  rintro (b | q)
  · exact ⟨b, p, by simp [attach]⟩
  · exact ⟨Classical.arbitrary B, q.point, by simp [attach, q.ne]⟩

/-- If a sequence of the base converges to a point different from all its terms and the replaced
port is not isolated, the bouquet is not a Fréchet–Urysohn space. -/
theorem not_frechetUrysohnSpace [T1Space B] [T1Space Y]
    (hP : ∀ s ⊆ P, IsClosed s) (hn : (𝓝[≠] p.val).NeBot) {u : ℕ → B} {b : B}
    (hu : Tendsto u atTop (𝓝 b)) (hne : ∀ n, u n ≠ b) :
    ¬FrechetUrysohnSpace (Space B p) := by
  intro hF
  have hPc : IsClosed P := hP P Subset.rfl
  let A : Set (Space B p) := ⋃ n, copy B p (u n) '' Pᶜ
  have h₁ (n : ℕ) : base B p (u n) ∈ closure A := by
    rw [← copy_base]
    refine closure_mono (subset_iUnion (fun n ↦ copy B p (u n) '' Pᶜ) n)
      (mem_closure_image (PortAdjunction.continuous_copy (u n)).continuousAt ?_)
    refine mem_closure_iff.mpr fun O hO hp ↦ ?_
    obtain ⟨y, hyp, hyO, hyP⟩ := hn.nonempty_of_mem (inter_mem self_mem_nhdsWithin
      (mem_nhdsWithin_of_mem_nhds ((hO.inter (hP (P \ {p.val}) sdiff_subset).isOpen_compl).mem_nhds
        ⟨hp, fun h ↦ h.2 rfl⟩)))
    exact ⟨y, hyO, fun h ↦ hyP ⟨h, hyp⟩⟩
  have h₂ : base B p b ∈ closure A := by
    rw [← closure_closure]
    exact mem_closure_of_tendsto (((isClosedEmbedding_base B p hP).continuous.tendsto b).comp hu)
      (Eventually.of_forall h₁)
  obtain ⟨x, hx, hxb⟩ := mem_closure_iff_seq_limit.mp h₂
  have hx' (j : ℕ) : ∃ n, ∃ y ∉ P, copy B p (u n) y = x j := by
    obtain ⟨n, y, hy, h⟩ := mem_iUnion.mp (hx j)
    exact ⟨n, y, hy, h⟩
  choose n y hy hxy using hx'
  have hc : IsClosed (range x) := by
    refine PortAdjunction.isClosed_iff.mpr ⟨?_, fun d ↦ ?_⟩
    · convert isClosed_empty (X := B ⊕ Other p) using 1
      refine eq_empty_iff_forall_notMem.mpr ?_
      rintro z ⟨j, hj⟩
      rw [← hxy j, copy, PortAdjunction.copy_nonport (u (n j)) (⟨y j, hy j⟩ : ↥Pᶜ)] at hj
      cases hj
    · refine Set.Finite.isClosed ?_
      by_cases hd : d = b
      · refine finite_empty.subset ?_
        rintro z ⟨j, hj⟩
        rw [← hxy j] at hj
        exact hne (n j) (((eq_of_copy_eq B p hj).2.1 (hy j)).trans hd)
      · have hK : IsClosed (range (copy B p d)) := by
          refine PortAdjunction.isClosed_iff.mpr ⟨?_, fun e ↦ ?_⟩
          · refine isClosed_sum_iff.mpr ⟨?_, isClosed_discrete _⟩
            convert isClosed_singleton (x := d) using 1
            ext e
            constructor
            · rintro ⟨w, hw⟩
              have hwp : w = p.val := by
                have h := congrArg (project B p) hw
                rwa [project_copy] at h
              subst hwp
              exact ((injective_base B p (hw.symm.trans (copy_base B p d))))
            · rintro rfl
              exact ⟨p.val, copy_base B p _⟩
          · by_cases he : e = d
            · subst he
              convert isClosed_univ (X := Y) using 1
              exact eq_univ_of_forall fun w ↦ ⟨w, rfl⟩
            · convert hP (P \ {p.val}) sdiff_subset using 1
              ext w
              constructor
              · rintro ⟨v, hv⟩
                obtain ⟨rfl, h, h'⟩ := eq_of_copy_eq B p hv
                exact ⟨by_contra fun hw ↦ he (h hw).symm, fun hw ↦ he (h' hw).symm⟩
              · rintro ⟨hw, hwp⟩
                let q : Other p := ⟨⟨w, hw⟩, fun h ↦ hwp (congrArg Subtype.val h)⟩
                exact ⟨w, (copy_shared B p d q).trans (copy_shared B p e q).symm⟩
        have hev : ∀ᶠ j in atTop, x j ∉ range (copy B p d) := by
          refine hxb (hK.isOpen_compl.mem_nhds ?_)
          rintro ⟨w, hw⟩
          have hwp : w = p.val := by
            have h := congrArg (project B p) hw
            rwa [project_copy] at h
          subst hwp
          exact hd (injective_base B p ((copy_base B p d).symm.trans hw))
        obtain ⟨m, hm⟩ := eventually_atTop.mp hev
        refine ((finite_lt_nat m).image y).subset ?_
        rintro z ⟨j, hj⟩
        refine ⟨j, not_le.mp fun h ↦ hm j h ⟨z, hj.symm⟩, ?_⟩
        rw [← hxy j] at hj
        exact (eq_of_copy_eq B p hj).1
  obtain ⟨j, hj⟩ := hc.mem_of_tendsto hxb (Eventually.of_forall fun j ↦ mem_range_self j)
  rw [← hxy j, copy, PortAdjunction.copy_nonport (u (n j)) (⟨y j, hy j⟩ : ↥Pᶜ)] at hj
  cases hj

end PortBouquet

end TopologyByExample
