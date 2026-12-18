/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TameDispersion
public import TopologyByExample.Operators.WedgeAt
public import TopologyByExample.Theorems.DenseGraph
public import TopologyByExample.Theorems.SeqDiscreteTransfers
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.CoverMorePara
public import TopologyByExample.Theorems.MillerStripGraphs
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.SparseTwin002
public import TopologyByExample.Theorems.SparseTwin003
public import TopologyByExample.Theorems.SparseTwin004
public import TopologyByExample.Theorems.SparseTwin005
public import TopologyByExample.Theorems.SparseTwin006
public import TopologyByExample.Theorems.SparseTwin008
public import TopologyByExample.Theorems.SparseTwin009
public import TopologyByExample.Theorems.SparseTwin010
public import TopologyByExample.Theorems.SparseTwin012
public import TopologyByExample.Theorems.SparseTwin013
public import TopologyByExample.Theorems.SparseTwin022
public import TopologyByExample.Theorems.SparseTwin062
public import TopologyByExample.Theorems.TinyBundle001
public import TopologyByExample.Theorems.TinyBundle033
public import TopologyByExample.Theorems.TinyBundle045
public import Mathlib.Topology.TietzeExtension
public import Mathlib.Topology.UrysohnsLemma

/-!
# Iterated tame-dispersion graph

Starting from a wedge `EdgeM` of two copies of `TameDispersion.Space` glued at an embedded
non-apex point, we iterate dense-graph edge attachments countably many times and take the
inductive-limit topology on the union `TameDispersionGraph.Space`.

The resulting space is T₁, normal (hence regular and Hausdorff), Lindelöf, paracompact,
separable, connected, locally connected, sequentially discrete, meagre (not of second category),
contains a copy of `βℕ`, has cardinality at most `2^𝔠`, and has a countable dispersion set.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace
open Cardinal hiding univ
open scoped unitInterval

namespace TopologyByExample.TameDispersionGraph

/-! ### Section 1: The model edge `EdgeM` -/

/-- The chosen embedded point of `TameDispersion.Space` used as the wedge midpoint. -/
def basePt : TameDispersion.Space :=
  TameDispersion.Space.embed (Classical.arbitrary ErdosSplit.Erdos)

theorem basePt_ne_infty : basePt ≠ TameDispersion.Space.infty := by
  simp only [basePt, ne_eq, reduceCtorEq, not_false_eq_true]

/-- The model edge: two copies of `TameDispersion.Space` wedged at `basePt`. -/
abbrev EdgeM : Type :=
  WedgeAt TameDispersion.Space TameDispersion.Space basePt basePt

/-- Initial endpoint of the model edge. -/
def ep : EdgeM := WedgeAt.inl TameDispersion.Space.infty

/-- Final endpoint of the model edge. -/
def eq : EdgeM := WedgeAt.inr TameDispersion.Space.infty

/-- The wedge midpoint of the model edge. -/
def mid : EdgeM := WedgeAt.glue

theorem ep_ne_eq : ep ≠ eq := by
  intro h
  have h' := (WedgeAt.inl_eq_inr_iff (x := TameDispersion.Space.infty)
    (y := TameDispersion.Space.infty)).mp h
  exact basePt_ne_infty h'.1.symm

theorem ep_ne_mid : ep ≠ mid := by
  intro h
  have h' : WedgeAt.inl (Y := TameDispersion.Space) (x₀ := basePt) (y₀ := basePt)
      TameDispersion.Space.infty = WedgeAt.inl basePt := h.trans WedgeAt.inl_base.symm
  exact basePt_ne_infty (WedgeAt.inl_injective h').symm

theorem eq_ne_mid : eq ≠ mid := by
  intro h
  have h' : WedgeAt.inr (X := TameDispersion.Space) (x₀ := basePt) (y₀ := basePt)
      TameDispersion.Space.infty = WedgeAt.inr basePt := h.trans WedgeAt.inr_base.symm
  exact basePt_ne_infty (WedgeAt.inr_injective h').symm

/-- The interior of the model edge (excluding its two apex endpoints). -/
abbrev EdgeB : Type := {z : EdgeM // z ≠ ep ∧ z ≠ eq}

/-- The midpoint viewed inside `EdgeB`. -/
def midB : EdgeB := ⟨mid, ep_ne_mid.symm, eq_ne_mid.symm⟩

instance : Nonempty EdgeM := inferInstance
instance : Nontrivial EdgeM := ⟨⟨ep, eq, ep_ne_eq⟩⟩

instance : T1Space EdgeM :=
  (WedgeAt.t1Space_iff isClosed_singleton isClosed_singleton).2 ⟨inferInstance, inferInstance⟩

instance : T2Space EdgeM :=
  (WedgeAt.t2Space_iff isClosed_singleton isClosed_singleton).2 ⟨inferInstance, inferInstance⟩

instance : RegularSpace EdgeM :=
  (WedgeAt.regularSpace_iff isClosed_singleton isClosed_singleton).2 ⟨inferInstance, inferInstance⟩

instance : NormalSpace EdgeM :=
  (WedgeAt.normalSpace_iff isClosed_singleton isClosed_singleton).2 ⟨inferInstance, inferInstance⟩

instance : LindelofSpace EdgeM := by
  constructor
  rw [← WedgeAt.range_inl_union_range_inr (X := TameDispersion.Space) (Y := TameDispersion.Space)
    (x₀ := basePt) (y₀ := basePt)]
  exact (isLindelof_range WedgeAt.continuous_inl).union (isLindelof_range WedgeAt.continuous_inr)

instance : SeparableSpace EdgeM := by
  rw [← isSeparable_univ_iff,
    ← WedgeAt.range_inl_union_range_inr (X := TameDispersion.Space) (Y := TameDispersion.Space)
      (x₀ := basePt) (y₀ := basePt)]
  exact (isSeparable_range WedgeAt.continuous_inl).union (isSeparable_range WedgeAt.continuous_inr)

instance : PreconnectedSpace EdgeM :=
  WedgeAt.preconnectedSpace_iff.2 ⟨inferInstance, inferInstance⟩

instance : ConnectedSpace EdgeM := ConnectedSpace.mk inferInstance

instance : SequentiallyDiscreteSpace EdgeM :=
  (WedgeAt.sequentiallyDiscreteSpace_iff isClosed_singleton isClosed_singleton).2
    ⟨inferInstance, inferInstance⟩

private theorem open_edgeInterior : IsOpen {z : EdgeM | z ≠ ep ∧ z ≠ eq} :=
  isOpen_ne.inter isOpen_ne

/-- Open left arm of `EdgeM` avoiding the midpoint. -/
def P₀ : Set EdgeM := WedgeAt.inl '' ({basePt}ᶜ : Set TameDispersion.Space)

/-- Open right arm of `EdgeM` avoiding the midpoint. -/
def Q₀ : Set EdgeM := WedgeAt.inr '' ({basePt}ᶜ : Set TameDispersion.Space)

theorem isOpen_P₀ : IsOpen P₀ :=
  WedgeAt.isOpen_image_inl_of_notMem isOpen_compl_singleton (fun h ↦ h rfl)

theorem isOpen_Q₀ : IsOpen Q₀ :=
  WedgeAt.isOpen_image_inr_of_notMem isOpen_compl_singleton (fun h ↦ h rfl)

theorem ep_mem_P₀ : ep ∈ P₀ := ⟨TameDispersion.Space.infty, basePt_ne_infty.symm, rfl⟩

theorem eq_mem_Q₀ : eq ∈ Q₀ := ⟨TameDispersion.Space.infty, basePt_ne_infty.symm, rfl⟩

theorem disjoint_P₀_Q₀ : Disjoint P₀ Q₀ := by
  rw [Set.disjoint_left]
  rintro _ ⟨x, hx, rfl⟩ ⟨y, _, hy⟩
  exact hx ((WedgeAt.inl_eq_inr_iff.mp hy.symm).1)

theorem P₀_union_Q₀ : P₀ ∪ Q₀ = ({mid}ᶜ : Set EdgeM) := by
  ext z
  constructor
  · rintro (⟨x, hx, rfl⟩ | ⟨y, hy, rfl⟩)
    · intro h; exact hx (WedgeAt.inl_injective (h.trans WedgeAt.inl_base.symm))
    · intro h; exact hy (WedgeAt.inr_injective (h.trans WedgeAt.inr_base.symm))
  · intro hz
    have hmem : z ∈ range (WedgeAt.inl (X := TameDispersion.Space) (Y := TameDispersion.Space)
        (x₀ := basePt) (y₀ := basePt)) ∪ range WedgeAt.inr := by
      rw [WedgeAt.range_inl_union_range_inr]; trivial
    rcases hmem with ⟨x, rfl⟩ | ⟨y, rfl⟩
    · refine Or.inl ⟨x, fun hx ↦ hz (by rw [hx, WedgeAt.inl_base]; rfl), rfl⟩
    · refine Or.inr ⟨y, fun hy ↦ hz (by rw [hy, WedgeAt.inr_base]; rfl), rfl⟩

theorem exists_connected_nhds_ep {U : Set EdgeM} (hU : U ∈ 𝓝 ep) :
    ∃ P : Set EdgeM, IsOpen P ∧ ep ∈ P ∧ IsPreconnected P ∧ eq ∉ P ∧ P ⊆ U := by
  have hpre : WedgeAt.inl ⁻¹' (U ∩ P₀) ∈ 𝓝 TameDispersion.Space.infty :=
    WedgeAt.continuous_inl.continuousAt.preimage_mem_nhds
      (inter_mem hU (isOpen_P₀.mem_nhds ep_mem_P₀))
  obtain ⟨V, hVo, hinfV, hVconn, hVsub⟩ := TameDispersion.exists_connected_nhds_infty hpre
  have hbase_not : basePt ∉ V := by
    intro hb
    obtain ⟨x, hx, hxeq⟩ := (hVsub hb).2
    exact hx (WedgeAt.inl_injective hxeq)
  refine ⟨WedgeAt.inl '' V, WedgeAt.isOpen_image_inl_of_notMem hVo hbase_not,
    ⟨TameDispersion.Space.infty, hinfV, rfl⟩,
    hVconn.image _ WedgeAt.continuous_inl.continuousOn, ?_, ?_⟩
  · rintro ⟨x, hxV, hxeq⟩
    exact hbase_not ((WedgeAt.inl_eq_inr_iff.mp hxeq).1 ▸ hxV)
  · rintro _ ⟨x, hxV, rfl⟩
    exact (hVsub hxV).1

theorem exists_connected_nhds_eq {U : Set EdgeM} (hU : U ∈ 𝓝 eq) :
    ∃ Q : Set EdgeM, IsOpen Q ∧ eq ∈ Q ∧ IsPreconnected Q ∧ ep ∉ Q ∧ Q ⊆ U := by
  have hpre : WedgeAt.inr ⁻¹' (U ∩ Q₀) ∈ 𝓝 TameDispersion.Space.infty :=
    WedgeAt.continuous_inr.continuousAt.preimage_mem_nhds
      (inter_mem hU (isOpen_Q₀.mem_nhds eq_mem_Q₀))
  obtain ⟨V, hVo, hinfV, hVconn, hVsub⟩ := TameDispersion.exists_connected_nhds_infty hpre
  have hbase_not : basePt ∉ V := by
    intro hb
    obtain ⟨y, hy, hyeq⟩ := (hVsub hb).2
    exact hy (WedgeAt.inr_injective hyeq)
  refine ⟨WedgeAt.inr '' V, WedgeAt.isOpen_image_inr_of_notMem hVo hbase_not,
    ⟨TameDispersion.Space.infty, hinfV, rfl⟩,
    hVconn.image _ WedgeAt.continuous_inr.continuousOn, ?_, ?_⟩
  · rintro ⟨y, hyV, hyeq⟩
    exact hbase_not ((WedgeAt.inl_eq_inr_iff.mp hyeq.symm).2 ▸ hyV)
  · rintro _ ⟨y, hyV, rfl⟩
    exact (hVsub hyV).1

private theorem edgeM_no_isolated : ∀ z : EdgeM, ¬ IsOpen ({z} : Set EdgeM) := by
  intro z hz
  have hu := (isClopen_iff.mp ⟨isClosed_singleton, hz⟩).resolve_left
    (singleton_nonempty z).ne_empty
  exact nontrivial_univ.not_subset_singleton (subset_of_eq hu.symm)

private theorem near_ep {P : Set EdgeM} (h : P ∈ 𝓝 ep) : ∃ t : EdgeB, t.val ∈ P := by
  by_contra hn
  apply edgeM_no_isolated ep
  have he : {ep} ∈ 𝓝 ep := by
    filter_upwards [h, isOpen_ne.mem_nhds ep_ne_eq] with y hy hq
    by_contra hp
    exact hn ⟨⟨y, hp, hq⟩, hy⟩
  exact isOpen_iff_mem_nhds.mpr (by rintro _ rfl; exact he)

theorem edgeM_card_le : #EdgeM ≤ 2 ^ 𝔠 := by
  let f : TameDispersion.Space ⊕ TameDispersion.Space → EdgeM :=
    Sum.elim WedgeAt.inl WedgeAt.inr
  have hf : Function.Surjective f := fun z ↦ by
    have hmem : z ∈ range (WedgeAt.inl (X := TameDispersion.Space) (Y := TameDispersion.Space)
        (x₀ := basePt) (y₀ := basePt)) ∪ range WedgeAt.inr := by
      rw [WedgeAt.range_inl_union_range_inr]; trivial
    rcases hmem with ⟨x, rfl⟩ | ⟨y, rfl⟩
    · exact ⟨Sum.inl x, rfl⟩
    · exact ⟨Sum.inr y, rfl⟩
  have h1 : #EdgeM ≤ #(TameDispersion.Space ⊕ TameDispersion.Space) :=
    Cardinal.mk_le_of_surjective hf
  simp only [Cardinal.mk_sum, Cardinal.lift_id] at h1
  have hinf : ℵ₀ ≤ (2 : Cardinal.{0}) ^ 𝔠 :=
    Cardinal.aleph0_le_continuum.trans (Cardinal.cantor 𝔠).le
  exact h1.trans ((add_le_add TameDispersion.card_le TameDispersion.card_le).trans_eq
    (Cardinal.add_eq_self hinf))

/-- Any two distinct points of `EdgeM \ {ep, eq, mid}` are separated by disjoint open sets in
`EdgeM` covering `EdgeM \ {ep, eq, mid}`. -/
private theorem edgeM_separate_compl_disp {x y : EdgeM} (hxy : x ≠ y)
    (hx : x ∉ ({ep, eq, mid} : Set EdgeM)) (hy : y ∉ ({ep, eq, mid} : Set EdgeM)) :
    ∃ U V : Set EdgeM, IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧ x ∈ U ∧ y ∈ V ∧
      ({ep, eq, mid} : Set EdgeM)ᶜ ⊆ U ∪ V := by
  have hxPQ : x ∈ P₀ ∨ x ∈ Q₀ := by
    rw [← mem_union, P₀_union_Q₀]; exact fun h ↦ hx (Or.inr (Or.inr h))
  have hyPQ : y ∈ P₀ ∨ y ∈ Q₀ := by
    rw [← mem_union, P₀_union_Q₀]; exact fun h ↦ hy (Or.inr (Or.inr h))
  rcases hxPQ with hxP | hxQ <;> rcases hyPQ with hyP | hyQ
  · obtain ⟨x', hx'ne, rfl⟩ := hxP
    obtain ⟨y', hy'ne, rfl⟩ := hyP
    cases x' with
    | infty => exact (hx (Or.inl rfl)).elim
    | embed e₁ =>
      cases y' with
      | infty => exact (hy (Or.inl rfl)).elim
      | embed e₂ =>
        have he12 : e₁ ≠ e₂ := fun h ↦ hxy (by rw [h])
        obtain ⟨A, B, hAo, hBo, he1A, he2B, hABcov, hABdisj⟩ :=
          TotallySeparatedSpace.isTotallySeparated_univ (x := e₁) trivial (y := e₂) trivial he12
        let C₁ : Set TameDispersion.Space := TameDispersion.Space.embed '' A \ {basePt}
        let C₂ : Set TameDispersion.Space := TameDispersion.Space.embed '' B \ {basePt}
        have hC1o : IsOpen C₁ :=
          (TameDispersion.isOpenEmbedding_embed.isOpenMap _ hAo).sdiff isClosed_singleton
        have hC2o : IsOpen C₂ :=
          (TameDispersion.isOpenEmbedding_embed.isOpenMap _ hBo).sdiff isClosed_singleton
        refine ⟨WedgeAt.inl '' C₁, WedgeAt.inl '' C₂ ∪ Q₀,
          WedgeAt.isOpen_image_inl_of_notMem hC1o (fun h ↦ h.2 rfl),
          (WedgeAt.isOpen_image_inl_of_notMem hC2o (fun h ↦ h.2 rfl)).union isOpen_Q₀,
          ?_, ⟨_, ⟨⟨e₁, he1A, rfl⟩, hx'ne⟩, rfl⟩,
          Or.inl ⟨_, ⟨⟨e₂, he2B, rfl⟩, hy'ne⟩, rfl⟩, ?_⟩
        · rw [Set.disjoint_union_right]
          refine ⟨?_, disjoint_P₀_Q₀.mono_left (image_mono fun _ h ↦ h.2)⟩
          rw [Set.disjoint_left]
          rintro _ ⟨_, ⟨⟨a, ha, rfl⟩, _⟩, rfl⟩ ⟨_, ⟨⟨b, hb, rfl⟩, _⟩, heq⟩
          have hab : a = b := TameDispersion.Space.embed.inj (WedgeAt.inl_injective heq.symm)
          exact Set.disjoint_left.mp hABdisj ha (hab ▸ hb)
        · intro z hz
          have hzPQ : z ∈ P₀ ∨ z ∈ Q₀ := by
            rw [← mem_union, P₀_union_Q₀]; exact fun h ↦ hz (Or.inr (Or.inr h))
          rcases hzPQ with ⟨z', hz'ne, rfl⟩ | hzQ
          · cases z' with
            | infty => exact (hz (Or.inl rfl)).elim
            | embed e =>
              rcases hABcov (mem_univ e) with heA | heB
              · exact Or.inl ⟨_, ⟨⟨e, heA, rfl⟩, hz'ne⟩, rfl⟩
              · exact Or.inr (Or.inl ⟨_, ⟨⟨e, heB, rfl⟩, hz'ne⟩, rfl⟩)
          · exact Or.inr (Or.inr hzQ)
  · refine ⟨P₀, Q₀, isOpen_P₀, isOpen_Q₀, disjoint_P₀_Q₀, hxP, hyQ, ?_⟩
    rw [P₀_union_Q₀]; intro z hz hmid; exact hz (Or.inr (Or.inr hmid))
  · refine ⟨Q₀, P₀, isOpen_Q₀, isOpen_P₀, disjoint_P₀_Q₀.symm, hxQ, hyP, ?_⟩
    rw [union_comm, P₀_union_Q₀]; intro z hz hmid; exact hz (Or.inr (Or.inr hmid))
  · obtain ⟨x', hx'ne, rfl⟩ := hxQ
    obtain ⟨y', hy'ne, rfl⟩ := hyQ
    cases x' with
    | infty => exact (hx (Or.inr (Or.inl rfl))).elim
    | embed e₁ =>
      cases y' with
      | infty => exact (hy (Or.inr (Or.inl rfl))).elim
      | embed e₂ =>
        have he12 : e₁ ≠ e₂ := fun h ↦ hxy (by rw [h])
        obtain ⟨A, B, hAo, hBo, he1A, he2B, hABcov, hABdisj⟩ :=
          TotallySeparatedSpace.isTotallySeparated_univ (x := e₁) trivial (y := e₂) trivial he12
        let C₁ : Set TameDispersion.Space := TameDispersion.Space.embed '' A \ {basePt}
        let C₂ : Set TameDispersion.Space := TameDispersion.Space.embed '' B \ {basePt}
        have hC1o : IsOpen C₁ :=
          (TameDispersion.isOpenEmbedding_embed.isOpenMap _ hAo).sdiff isClosed_singleton
        have hC2o : IsOpen C₂ :=
          (TameDispersion.isOpenEmbedding_embed.isOpenMap _ hBo).sdiff isClosed_singleton
        refine ⟨WedgeAt.inr '' C₁, WedgeAt.inr '' C₂ ∪ P₀,
          WedgeAt.isOpen_image_inr_of_notMem hC1o (fun h ↦ h.2 rfl),
          (WedgeAt.isOpen_image_inr_of_notMem hC2o (fun h ↦ h.2 rfl)).union isOpen_P₀,
          ?_, ⟨_, ⟨⟨e₁, he1A, rfl⟩, hx'ne⟩, rfl⟩,
          Or.inl ⟨_, ⟨⟨e₂, he2B, rfl⟩, hy'ne⟩, rfl⟩, ?_⟩
        · rw [Set.disjoint_union_right]
          refine ⟨?_, disjoint_P₀_Q₀.symm.mono_left (image_mono fun _ h ↦ h.2)⟩
          rw [Set.disjoint_left]
          rintro _ ⟨_, ⟨⟨a, ha, rfl⟩, _⟩, rfl⟩ ⟨_, ⟨⟨b, hb, rfl⟩, _⟩, heq⟩
          have hab : a = b := TameDispersion.Space.embed.inj (WedgeAt.inr_injective heq.symm)
          exact Set.disjoint_left.mp hABdisj ha (hab ▸ hb)
        · intro z hz
          have hzPQ : z ∈ P₀ ∨ z ∈ Q₀ := by
            rw [← mem_union, P₀_union_Q₀]; exact fun h ↦ hz (Or.inr (Or.inr h))
          rcases hzPQ with hzP | ⟨z', hz'ne, rfl⟩
          · exact Or.inr (Or.inr hzP)
          · cases z' with
            | infty => exact (hz (Or.inr (Or.inl rfl))).elim
            | embed e =>
              rcases hABcov (mem_univ e) with heA | heB
              · exact Or.inl ⟨_, ⟨⟨e, heA, rfl⟩, hz'ne⟩, rfl⟩
              · exact Or.inr (Or.inl ⟨_, ⟨⟨e, heB, rfl⟩, hz'ne⟩, rfl⟩)

/-! ### Section 2: Single dense-graph edge step `EdgeStep X S` -/

/-- One dense-graph step attaching countably many copies of `EdgeM` to pairs in `S ⊆ X`. -/
inductive EdgeStep {X : Type} (S : Set X) : Type
  | v (x : X)
  | edge (i : DenseGraphEdge S) (t : EdgeB)

namespace EdgeStep

variable {X : Type} {S : Set X}

/-- Whole edge attached between `i.a` and `i.b`. -/
def branch (i : DenseGraphEdge S) (z : EdgeM) : EdgeStep S := by
  classical
  exact if h : z = ep then v i.a.val else if k : z = eq then v i.b.val
    else edge i ⟨z, h, k⟩

@[simp] theorem branch_ep (i : DenseGraphEdge S) : branch i ep = v i.a.val := by simp [branch]

@[simp] theorem branch_eq (i : DenseGraphEdge S) : branch i eq = v i.b.val := by
  simp only [branch, ep_ne_eq.symm, ↓reduceDIte]

@[simp] theorem branch_edge (i : DenseGraphEdge S) (z : EdgeB) :
    branch i z.val = edge i z := by simp only [branch, ne_eq, z.property.1, ↓reduceDIte,
        z.property.2, Subtype.coe_eta]

/-- A tube over `U ⊆ X` with uniform neighbourhoods `P, Q ⊆ EdgeM` of `ep, eq`. -/
def tube (S : Set X) (U : Set X) (P Q : Set EdgeM) : Set (EdgeStep S) := Set.ofPred fun
  | v x => x ∈ U
  | edge i t => (i.a.val ∈ U ∧ i.b.val ∈ U) ∨
    (i.a.val ∈ U ∧ t.val ∈ P) ∨ (i.b.val ∈ U ∧ t.val ∈ Q)

private theorem tube_mono {U V : Set X} {P Q R T : Set EdgeM} (h : U ⊆ V)
    (k : P ⊆ R) (l : Q ⊆ T) : tube S U P Q ⊆ tube S V R T := by
  rintro (x | ⟨i, t⟩)
  · exact fun hx ↦ h hx
  rintro (⟨ha, hb⟩ | ⟨ha, ht⟩ | ⟨hb, ht⟩)
  · exact Or.inl ⟨h ha, h hb⟩
  · exact Or.inr (Or.inl ⟨h ha, k ht⟩)
  · exact Or.inr (Or.inr ⟨h hb, l ht⟩)

variable [TopologicalSpace X]

instance : TopologicalSpace (EdgeStep S) where
  IsOpen W := (∀ i, IsOpen (edge i ⁻¹' W)) ∧ ∀ x, v x ∈ W →
    ∃ U ∈ 𝓝 x, ∃ P ∈ 𝓝 ep, ∃ Q ∈ 𝓝 eq, tube S U P Q ⊆ W
  isOpen_univ := ⟨fun _ ↦ isOpen_univ, fun _ _ ↦
    ⟨univ, univ_mem, univ, univ_mem, univ, univ_mem, subset_univ _⟩⟩
  isOpen_inter W Z hW hZ := by
    refine ⟨fun i ↦ (hW.1 i).inter (hZ.1 i), fun x hx ↦ ?_⟩
    obtain ⟨U, hU, P, hP, Q, hQ, h⟩ := hW.2 x hx.1
    obtain ⟨V, hV, R, hR, T, hT, k⟩ := hZ.2 x hx.2
    exact ⟨_, inter_mem hU hV, _, inter_mem hP hR, _, inter_mem hQ hT,
      subset_inter ((tube_mono inter_subset_left inter_subset_left inter_subset_left).trans h)
        ((tube_mono inter_subset_right inter_subset_right inter_subset_right).trans k)⟩
  isOpen_sUnion C h := by
    refine ⟨fun i ↦ ?_, fun x hx ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun W hW ↦ (h W hW).1 i
    obtain ⟨W, hW, hxW⟩ := hx
    obtain ⟨U, hU, P, hP, Q, hQ, k⟩ := (h W hW).2 x hxW
    exact ⟨U, hU, P, hP, Q, hQ, k.trans (subset_sUnion_of_mem hW)⟩

theorem isOpen_tube {U : Set X} {P Q : Set EdgeM} (h : IsOpen U) (a : IsOpen P)
    (b : IsOpen Q) (hp : ep ∈ P) (hq : eq ∈ Q) : IsOpen (tube S U P Q) := by
  refine ⟨fun i ↦ ?_, fun _ hx ↦
    ⟨_, h.mem_nhds hx, _, a.mem_nhds hp, _, b.mem_nhds hq, Subset.rfl⟩⟩
  change IsOpen ({_x : EdgeB | i.a.val ∈ U ∧ i.b.val ∈ U} ∪
    ({_x : EdgeB | i.a.val ∈ U} ∩ Subtype.val ⁻¹' P ∪
      {_x : EdgeB | i.b.val ∈ U} ∩ Subtype.val ⁻¹' Q))
  exact isOpen_const.union ((isOpen_const.inter (a.preimage continuous_subtypeVal)).union
    (isOpen_const.inter (b.preimage continuous_subtypeVal)))

theorem tube_basis {x : X} {W : Set (EdgeStep S)} (h : W ∈ 𝓝 (v x)) :
    ∃ U ∈ 𝓝 x, ∃ P ∈ 𝓝 ep, ∃ Q ∈ 𝓝 eq, tube S U P Q ⊆ W := by
  obtain ⟨V, hV, hVo, hx⟩ := mem_nhds_iff.mp h
  obtain ⟨U, hU, P, hP, Q, hQ, k⟩ := hVo.2 x hx
  exact ⟨U, hU, P, hP, Q, hQ, k.trans hV⟩

theorem tube_mem {x : X} {U : Set X} {P Q : Set EdgeM} (h : U ∈ 𝓝 x)
    (a : P ∈ 𝓝 ep) (b : Q ∈ 𝓝 eq) : tube S U P Q ∈ 𝓝 (v x) := by
  obtain ⟨V, hV, ho, hx⟩ := mem_nhds_iff.mp h
  obtain ⟨R, hR, hr, hp⟩ := mem_nhds_iff.mp a
  obtain ⟨T, hT, ht, hq⟩ := mem_nhds_iff.mp b
  exact mem_of_superset ((isOpen_tube ho hr ht hp hq).mem_nhds hx) (tube_mono hV hR hT)

theorem continuous_v : Continuous (v (S := S)) := by
  refine continuous_iff_continuousAt.mpr fun x ↦ tendsto_def.mpr fun _ hw ↦ ?_
  obtain ⟨U, hU, _, _, _, _, k⟩ := tube_basis hw
  exact mem_of_superset hU fun _ h ↦ k (show v _ ∈ tube S U _ _ from h)

theorem continuous_edge (i : DenseGraphEdge S) : Continuous (edge i) :=
  continuous_def.mpr fun _ h ↦ h.1 i

theorem isOpenMap_edge (i : DenseGraphEdge S) : IsOpenMap (edge i) := by
  intro U hU
  refine ⟨fun j ↦ ?_, fun x hx ↦ ?_⟩
  · by_cases h : i = j
    · subst j
      rw [preimage_image_eq _ (show Function.Injective (edge i) from
        fun _ _ h ↦ (edge.inj h).2)]
      exact hU
    · have : edge j ⁻¹' (edge i '' U) = ∅ := by ext t; simp only [mem_preimage, mem_image,
        edge.injEq, h, false_and, and_false, exists_false, mem_empty_iff_false]
      rw [this]; exact isOpen_empty
  · simp only [mem_image, reduceCtorEq, and_false, exists_false] at hx

theorem isClosedEmbedding_v : IsClosedEmbedding (v (S := S)) := by
  have hi : IsEmbedding (v (S := S)) := by
    refine ⟨isInducing_iff_nhds.mpr fun x ↦ le_antisymm
      ((continuous_v.tendsto x).le_comap) ?_, fun _ _ h ↦ v.inj h⟩
    intro W hW
    obtain ⟨U, hU, hUo, hx⟩ := mem_nhds_iff.mp hW
    exact mem_comap.mpr ⟨tube S U univ univ, tube_mem (hUo.mem_nhds hx) univ_mem univ_mem, hU⟩
  refine ⟨hi, isOpen_compl_iff.mp ?_⟩
  refine ⟨fun i ↦ ?_, fun x hx ↦ (hx (mem_range_self x)).elim⟩
  have : edge i ⁻¹' (range v)ᶜ = univ := by ext; simp only [preimage_compl, mem_compl_iff,
      mem_preimage, mem_range, reduceCtorEq, exists_false, not_false_eq_true, mem_univ]
  rw [this]; exact isOpen_univ

theorem isOpenEmbedding_edge (i : DenseGraphEdge S) : IsOpenEmbedding (edge i) :=
  .of_continuous_injective_isOpenMap (continuous_edge i) (fun _ _ h ↦ (edge.inj h).2)
    (isOpenMap_edge i)

omit [TopologicalSpace X] in
private theorem from_ep (i : DenseGraphEdge S) {U : Set X} {P Q : Set EdgeM}
    (ha : i.a.val ∈ U) (hp : eq ∉ P) : branch i '' P ⊆ tube S U P Q := by
  rintro _ ⟨z, hz, rfl⟩
  unfold branch
  split
  · exact ha
  split
  · exact (hp (by rwa [← ‹z = eq›])).elim
  · exact Or.inr (Or.inl ⟨ha, hz⟩)

omit [TopologicalSpace X] in
private theorem from_eq (i : DenseGraphEdge S) {U : Set X} {P Q : Set EdgeM}
    (hb : i.b.val ∈ U) (hq : ep ∉ Q) : branch i '' Q ⊆ tube S U P Q := by
  rintro _ ⟨z, hz, rfl⟩
  unfold branch
  split
  · exact (hq (by rwa [← ‹z = ep›])).elim
  split
  · exact hb
  · exact Or.inr (Or.inr ⟨hb, hz⟩)

private theorem continuous_branch (i : DenseGraphEdge S) : Continuous (branch i) := by
  refine continuous_def.mpr fun W hW ↦ isOpen_iff_mem_nhds.mpr fun z hz ↦ ?_
  change branch i z ∈ W at hz
  by_cases hp : z = ep
  · subst z
    rw [branch_ep] at hz
    obtain ⟨U, hU, P, hP, _, _, k⟩ := hW.2 _ hz
    have hm := inter_mem hP (isOpen_ne.mem_nhds ep_ne_eq)
    exact mem_of_superset hm (image_subset_iff.mp
      ((from_ep (P := P ∩ {eq}ᶜ) i (mem_of_mem_nhds hU) (fun h ↦ h.2 rfl)).trans
        ((tube_mono Subset.rfl inter_subset_left Subset.rfl).trans k)))
  by_cases hq : z = eq
  · subst z
    rw [branch_eq] at hz
    obtain ⟨U, hU, _, _, Q, hQ, k⟩ := hW.2 _ hz
    have hm := inter_mem hQ (isOpen_ne.mem_nhds ep_ne_eq.symm)
    exact mem_of_superset hm (image_subset_iff.mp
      ((from_eq (Q := Q ∩ {ep}ᶜ) i (mem_of_mem_nhds hU) (fun h ↦ h.2 rfl)).trans
        ((tube_mono Subset.rfl Subset.rfl inter_subset_left).trans k)))
  let t : EdgeB := ⟨z, hp, hq⟩
  rw [show branch i z = edge i t from branch_edge i t] at hz
  exact mem_of_superset (open_edgeInterior.isOpenMap_subtypeVal.image_mem_nhds
    ((hW.1 i).mem_nhds (show t ∈ edge i ⁻¹' W from hz))) (by
      rintro _ ⟨y, hy, rfl⟩; rwa [mem_preimage, branch_edge])

private theorem closed_tube {U : Set X} {P Q : Set EdgeM} (h : IsClosed U)
    (a : IsClosed P) (b : IsClosed Q) (hp : eq ∉ P) (hq : ep ∉ Q) :
    IsClosed (tube S U P Q) := by
  apply isOpen_compl_iff.mp
  refine ⟨fun i ↦ ?_, fun x hx ↦
    ⟨_, h.isOpen_compl.mem_nhds hx, _, b.isOpen_compl.mem_nhds hq,
      _, a.isOpen_compl.mem_nhds hp, ?_⟩⟩
  · rw [preimage_compl, isOpen_compl_iff]
    change IsClosed ({_x : EdgeB | i.a.val ∈ U ∧ i.b.val ∈ U} ∪
      ({_x : EdgeB | i.a.val ∈ U} ∩ Subtype.val ⁻¹' P ∪
        {_x : EdgeB | i.b.val ∈ U} ∩ Subtype.val ⁻¹' Q))
    exact isClosed_const.union ((isClosed_const.inter (a.preimage continuous_subtypeVal)).union
      (isClosed_const.inter (b.preimage continuous_subtypeVal)))
  · rintro (y | ⟨i, t⟩)
    · exact id
    simp only [tube, mem_compl_iff, mem_ofPred_eq]
    tauto

private theorem edge_closed [T1Space X] (i : DenseGraphEdge S) {K : Set EdgeM} (hK : IsClosed K)
    (hp : ep ∉ K) (hq : eq ∉ K) :
    IsClosed (edge i '' ((Subtype.val : EdgeB → EdgeM) ⁻¹' K)) := by
  refine isOpen_compl_iff.mp ⟨fun j ↦ ?_, fun x _ ↦ ?_⟩
  · rw [preimage_compl]
    by_cases hij : i = j
    · subst j
      rw [preimage_image_eq _ (isOpenEmbedding_edge i).injective]
      exact (hK.preimage continuous_subtypeVal).isOpen_compl
    · have : edge j ⁻¹' (edge i '' (Subtype.val ⁻¹' K)) = ∅ := by ext; simp only [ne_eq,
        mem_preimage, mem_image, edge.injEq, hij, false_and, and_false, exists_false,
        mem_empty_iff_false]
      rw [this]; exact isClosed_empty.isOpen_compl
  obtain ⟨U, hU, hu⟩ : ∃ U ∈ 𝓝 x, ¬(i.a.val ∈ U ∧ i.b.val ∈ U) := by
    by_cases he : x = i.a.val
    · subst x
      exact ⟨_, isOpen_ne.mem_nhds (show i.a.val ≠ i.b.val from
        fun e ↦ i.ne (Subtype.ext e)), fun h ↦ h.2 rfl⟩
    · exact ⟨_, isOpen_ne.mem_nhds he, fun h ↦ h.1 rfl⟩
  refine ⟨U, hU, _, hK.isOpen_compl.mem_nhds hp, _, hK.isOpen_compl.mem_nhds hq, ?_⟩
  rintro _ hz ⟨t, ht, rfl⟩
  rcases hz with h | ⟨_, h⟩ | ⟨_, h⟩
  · exact hu h
  · exact h ht
  · exact h ht

private theorem edge_entire_closed [T1Space X] (i : DenseGraphEdge S) :
    IsClosed (range (edge i) ∪ {v i.a.val, v i.b.val}) := by
  apply isOpen_compl_iff.mp
  refine ⟨fun j ↦ ?_, fun x hx ↦ ?_⟩
  · by_cases h : i = j
    · subst j; simp only [preimage, union_insert, union_singleton, mem_compl_iff, mem_insert_iff,
        reduceCtorEq, mem_range, edge.injEq, true_and, exists_eq, or_true, not_true_eq_false,
        ofPred_false, isOpen_empty]
    · simp only [preimage, union_insert, union_singleton, mem_compl_iff, mem_insert_iff,
        reduceCtorEq, mem_range, edge.injEq, h, false_and, exists_false, or_self,
        not_false_eq_true, ofPred_true, isOpen_univ]
  · have h : x ∈ ({i.a.val, i.b.val} : Set X)ᶜ := by simpa only [mem_compl_iff, mem_insert_iff,
      mem_singleton_iff, not_or, union_insert, union_singleton, v.injEq, mem_range, reduceCtorEq,
      exists_false, or_false] using hx
    refine ⟨_, (Set.finite_singleton _ |>.insert _).isClosed.isOpen_compl.mem_nhds h,
      _, univ_mem, _, univ_mem, ?_⟩
    rintro (y | ⟨j, t⟩)
    · simp only [tube, mem_compl_iff, mem_insert_iff, mem_singleton_iff, not_or, ne_eq, mem_univ,
        and_true, mem_ofPred_eq, union_insert, union_singleton, v.injEq, mem_range, reduceCtorEq,
        exists_false, or_false, imp_self]
    rintro ht (⟨z, e⟩ | he)
    · obtain rfl := (edge.inj e).1
      rcases ht with ⟨h, _⟩ | ⟨h, _⟩ | ⟨h, _⟩ <;> simp at h
    · simp only [mem_insert_iff, reduceCtorEq, mem_singleton_iff, or_self] at he

instance [Nonempty X] : Nonempty (EdgeStep S) := ⟨v (Classical.arbitrary X)⟩

instance [Nontrivial X] : Nontrivial (EdgeStep S) := by
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  exact ⟨⟨v x, v y, fun h ↦ hxy (v.inj h)⟩⟩

instance [T1Space X] : T1Space (EdgeStep S) where
  t1 z := by
    cases z with
    | v x => simpa using isClosedEmbedding_v.isClosedMap {x} isClosed_singleton
    | edge i t =>
      have h := edge_closed i (isClosed_singleton (x := t.val)) t.property.1.symm t.property.2.symm
      have he : (Subtype.val : EdgeB → EdgeM) ⁻¹' {t.val} = {t} := by
        ext y; exact Subtype.val_injective.eq_iff
      rw [he, image_singleton] at h
      exact h

instance [T3Space X] : RegularSpace (EdgeStep S) := by
  apply RegularSpace.of_exists_mem_nhds_isClosed_subset
  intro z W hW
  cases z with
  | v x =>
    obtain ⟨U, hU, P, hP, Q, hQ, k⟩ := tube_basis hW
    obtain ⟨V, hV, cv, sv⟩ := exists_mem_nhds_isClosed_subset hU
    obtain ⟨R, hR, cr, sr⟩ := exists_mem_nhds_isClosed_subset
      (inter_mem hP (isOpen_ne.mem_nhds ep_ne_eq))
    obtain ⟨T, hT, ct, st⟩ := exists_mem_nhds_isClosed_subset
      (inter_mem hQ (isOpen_ne.mem_nhds ep_ne_eq.symm))
    exact ⟨_, tube_mem hV hR hT, closed_tube cv cr ct
      (fun h ↦ (sr h).2 rfl) (fun h ↦ (st h).2 rfl),
      (tube_mono sv (sr.trans inter_subset_left) (st.trans inter_subset_left)).trans k⟩
  | edge i t =>
    have hm := (continuous_edge i).continuousAt.preimage_mem_nhds hW
    obtain ⟨K, hK, hc, hsub⟩ := exists_mem_nhds_isClosed_subset
      (open_edgeInterior.isOpenMap_subtypeVal.image_mem_nhds hm)
    have hn {z} (hz : z ∈ K) : z ≠ ep ∧ z ≠ eq := by
      obtain ⟨y, _, rfl⟩ := hsub hz; exact y.property
    refine ⟨_, (isOpenMap_edge i).image_mem_nhds
      (continuous_subtypeVal.continuousAt.preimage_mem_nhds hK),
      edge_closed i hc (fun h ↦ (hn h).1 rfl) (fun h ↦ (hn h).2 rfl), ?_⟩
    rintro _ ⟨y, hy, rfl⟩
    obtain ⟨z, hz, e⟩ := hsub hy
    exact Subtype.val_injective e ▸ (show edge i z ∈ W from hz)

omit [TopologicalSpace X] in
theorem univ_eq : (univ : Set (EdgeStep S)) =
    range v ∪ ⋃ i : DenseGraphEdge S, range (edge i) := by
  symm
  apply eq_univ_of_forall
  rintro (x | ⟨i, t⟩)
  · exact Or.inl (mem_range_self x)
  · exact Or.inr (mem_iUnion.mpr ⟨i, mem_range_self t⟩)

instance : SeparableSpace EdgeB := by
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense EdgeM
  refine ⟨⟨Subtype.val ⁻¹' D, hDc.preimage Subtype.val_injective, ?_⟩⟩
  rw [dense_iff_inter_open]
  rintro U hUo ⟨t, htU⟩
  obtain ⟨V, hVo, rfl⟩ := isOpen_induced_iff.mp hUo
  obtain ⟨z, ⟨hzV, hzB⟩, hzD⟩ := hDd.inter_open_nonempty (V ∩ {z : EdgeM | z ≠ ep ∧ z ≠ eq})
    (hVo.inter open_edgeInterior) ⟨t.val, htU, t.property⟩
  exact ⟨⟨z, hzB⟩, hzV, hzD⟩

instance [Countable S] [SeparableSpace X] : SeparableSpace (EdgeStep S) := by
  rw [← isSeparable_univ_iff, univ_eq]
  exact (isSeparable_range continuous_v).union
    (isSeparable_iUnion.mpr fun i ↦ isSeparable_range (continuous_edge i))

private theorem isLindelof_edgeB : IsLindelof (univ : Set EdgeB) := by
  have h1 : IsLindelof (({ep, eq}ᶜ : Set EdgeM)) := by
    have hsplit : ({ep, eq}ᶜ : Set EdgeM) =
        WedgeAt.inl '' ({TameDispersion.Space.infty}ᶜ : Set TameDispersion.Space) ∪
        WedgeAt.inr '' ({TameDispersion.Space.infty}ᶜ : Set TameDispersion.Space) := by
      ext z
      constructor
      · intro hz
        have hmem : z ∈ range (WedgeAt.inl (X := TameDispersion.Space) (Y := TameDispersion.Space)
            (x₀ := basePt) (y₀ := basePt)) ∪ range WedgeAt.inr := by
          rw [WedgeAt.range_inl_union_range_inr]; trivial
        rcases hmem with ⟨x, rfl⟩ | ⟨y, rfl⟩
        · exact Or.inl ⟨x, fun h ↦ hz (Or.inl (by rw [h]; rfl)), rfl⟩
        · exact Or.inr ⟨y, fun h ↦ hz (Or.inr (by rw [h]; rfl)), rfl⟩
      · rintro (⟨x, hx, rfl⟩ | ⟨y, hy, rfl⟩) (hep | heq)
        · exact hx (WedgeAt.inl_injective hep)
        · exact basePt_ne_infty (WedgeAt.inl_eq_inr_iff.mp heq).2.symm
        · exact basePt_ne_infty (WedgeAt.inl_eq_inr_iff.mp hep.symm).1.symm
        · exact hy (WedgeAt.inr_injective heq)
    have hcompl : IsLindelof ({TameDispersion.Space.infty}ᶜ : Set TameDispersion.Space) := by
      have hr : ({TameDispersion.Space.infty}ᶜ : Set TameDispersion.Space) =
          range TameDispersion.Space.embed := by ext z; cases z <;> simp
      rw [hr]; exact isLindelof_range TameDispersion.isOpenEmbedding_embed.continuous
    rw [hsplit]
    exact (hcompl.image WedgeAt.continuous_inl).union (hcompl.image WedgeAt.continuous_inr)
  refine (⟨rfl⟩ : IsInducing (Subtype.val : EdgeB → EdgeM)).isLindelof_iff.mpr ?_
  convert h1 using 1
  ext z; simp only [ne_eq, image_univ, Subtype.range_coe_subtype, mem_ofPred_eq, mem_compl_iff,
      mem_insert_iff, mem_singleton_iff, not_or]

instance [Countable S] [LindelofSpace X] : LindelofSpace (EdgeStep S) := by
  constructor
  rw [univ_eq]
  exact (isLindelof_range continuous_v).union
    (isLindelof_iUnion fun i ↦ by
      rw [← image_univ]; exact isLindelof_edgeB.image (continuous_edge i))

/-- Every basic tube with connected endpoint pieces is preconnected when `S` is dense. -/
theorem pre_tube (hd : Dense S) {U : Set X} (hU : IsOpen U) (hne : U.Nonempty)
    {P Q : Set EdgeM} (hp : ep ∈ P) (hq : eq ∈ Q) (cp : IsPreconnected P) (cq : IsPreconnected Q)
    (np : eq ∉ P) (nq : ep ∉ Q) : IsPreconnected (tube S U P Q) := by
  obtain ⟨a, ha, haS⟩ := hd.inter_open_nonempty U hU hne
  let T := tube S U P Q
  let C := connectedComponentIn T (v a)
  have h₀ : v a ∈ C := mem_connectedComponentIn ha
  have full (i : DenseGraphEdge S) (h : i.a.val ∈ U) (k : i.b.val ∈ U)
      (hi : v i.a.val ∈ C) : range (branch i) ⊆ C := by
    unfold C
    rw [connectedComponentIn_eq hi]
    apply (isPreconnected_range (continuous_branch i)).subset_connectedComponentIn
      ⟨ep, branch_ep i⟩
    rintro _ ⟨z, rfl⟩
    unfold branch
    split
    · exact h
    split
    · exact k
    · exact Or.inl ⟨h, k⟩
  have hv (b : S) (hb : b.val ∈ U) : v b.val ∈ C := by
    by_cases he : (⟨a, haS⟩ : S) = b
    · subst b; exact h₀
    let i : DenseGraphEdge S := ⟨⟨a, haS⟩, b, he, 0⟩
    exact full i ha hb h₀ ⟨eq, branch_eq i⟩
  apply (show IsPreconnected C from isPreconnected_connectedComponentIn).subset_closure
    (connectedComponentIn_subset _ _)
  intro z hz
  cases z with
  | v x =>
    apply mem_closure_iff.mpr
    intro W hW hx
    obtain ⟨b, ⟨hb, hbW⟩, hbS⟩ := hd.inter_open_nonempty _
      (hU.inter (hW.preimage continuous_v)) ⟨x, hz, hx⟩
    exact ⟨v b, hbW, hv ⟨b, hbS⟩ hb⟩
  | edge i t =>
    apply subset_closure
    rcases hz with ⟨h, k⟩ | ⟨h, ht⟩ | ⟨k, ht⟩
    · exact full i h k (hv i.a h) ⟨t.val, branch_edge i t⟩
    · unfold C
      rw [connectedComponentIn_eq (hv i.a h)]
      exact (cp.image _ (continuous_branch i).continuousOn).subset_connectedComponentIn
        ⟨ep, hp, branch_ep i⟩ (from_ep i h np) ⟨t.val, ht, branch_edge i t⟩
    · unfold C
      rw [connectedComponentIn_eq (hv i.b k)]
      exact (cq.image _ (continuous_branch i).continuousOn).subset_connectedComponentIn
        ⟨eq, hq, branch_eq i⟩ (from_eq i k nq) ⟨t.val, ht, branch_edge i t⟩

theorem connected [Nonempty X] (hd : Dense S) : ConnectedSpace (EdgeStep S) := by
  obtain ⟨P, _, hp, cp, np, _⟩ := exists_connected_nhds_ep univ_mem
  obtain ⟨Q, _, hq, cq, nq, _⟩ := exists_connected_nhds_eq univ_mem
  have h : tube S univ P Q = univ := by
    apply eq_univ_of_forall
    rintro (_ | _)
    · trivial
    · exact Or.inl ⟨trivial, trivial⟩
  have : PreconnectedSpace (EdgeStep S) :=
    ⟨h ▸ pre_tube hd isOpen_univ univ_nonempty hp hq cp cq np nq⟩
  exact ConnectedSpace.mk inferInstance

/-- Helper: extract a strictly increasing subsequence from a `Frequently` predicate on `ℕ`. -/
private theorem exists_subseq_of_frequently {p : ℕ → Prop} (h : ∃ᶠ k in atTop, p k) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ ∀ j, p (φ j) := by
  have hex : ∀ N : ℕ, ∃ k ≥ N, p k := fun N ↦ (frequently_atTop.mp h) N
  choose f hfge hfp using hex
  let φ : ℕ → ℕ := Nat.rec (f 0) fun _ prev ↦ f (prev + 1)
  refine ⟨φ, strictMono_nat_of_lt_succ fun n ↦ ?_, fun j ↦ ?_⟩
  · exact Nat.lt_of_succ_le (hfge (φ n + 1))
  · cases j with
    | zero => exact hfp 0
    | succ n => exact hfp (φ n + 1)

instance [SequentiallyDiscreteSpace X] : SequentiallyDiscreteSpace (EdgeStep S) where
  eventually_eq_of_tendsto u z hu := by
    cases z with
    | edge i t =>
      have hev : ∀ᶠ k in atTop, u k ∈ range (edge i) :=
        hu ((isOpenEmbedding_edge i).isOpen_range.mem_nhds (mem_range_self t))
      classical
      let w : ℕ → EdgeB := fun k ↦
        if h : u k ∈ range (edge i) then h.choose else t
      have hw_eq : ∀ᶠ k in atTop, edge i (w k) = u k := by
        filter_upwards [hev] with k hk
        simp only [w, dite_eq_left hk]
        exact hk.choose_spec
      have hw_tend : Tendsto w atTop (𝓝 t) := by
        rw [(isOpenEmbedding_edge i).isEmbedding.tendsto_nhds_iff]
        exact hu.congr' (hw_eq.mono fun _ h ↦ h.symm)
      have hw_val : Tendsto (fun k ↦ (w k).val) atTop (𝓝 t.val) :=
        continuous_subtypeVal.continuousAt.tendsto.comp hw_tend
      have heq := SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ t.val hw_val
      filter_upwards [hw_eq, heq] with k hk1 hk2
      rw [← hk1, Subtype.ext hk2]
    | v x =>
      by_contra hnot
      rw [Filter.not_eventually] at hnot
      obtain ⟨φ, hφ_mono, hφ_ne⟩ := exists_subseq_of_frequently hnot
      let w : ℕ → EdgeStep S := u ∘ φ
      have hw : Tendsto w atTop (𝓝 (v x)) := hu.comp hφ_mono.tendsto_atTop
      by_cases hv_freq : ∃ᶠ j in atTop, w j ∈ range (v (S := S))
      · obtain ⟨ψ, hψ_mono, hψ_v⟩ := exists_subseq_of_frequently hv_freq
        choose y hy using hψ_v
        have hy_tend : Tendsto y atTop (𝓝 x) := by
          rw [isClosedEmbedding_v.isEmbedding.tendsto_nhds_iff]
          exact (hw.comp hψ_mono.tendsto_atTop).congr fun j ↦ (hy j).symm
        obtain ⟨j, hj⟩ := (SequentiallyDiscreteSpace.eventually_eq_of_tendsto y x hy_tend).exists
        exact hφ_ne (ψ j) (show w (ψ j) = v x by rw [← hy j, hj])
      · rw [Filter.not_frequently] at hv_freq
        obtain ⟨J₀, hJ₀⟩ := eventually_atTop.mp hv_freq
        let w' : ℕ → EdgeStep S := fun j ↦ w (j + J₀)
        have hw' : Tendsto w' atTop (𝓝 (v x)) :=
          hw.comp (tendsto_add_atTop_nat J₀)
        have hedge : ∀ j, ∃ i t, w' j = edge i t := fun j ↦ by
          cases h : w' j with
          | v y => exact (hJ₀ (j + J₀) (by omega) ⟨y, h.symm⟩).elim
          | edge i t => exact ⟨i, t, rfl⟩
        choose ie te hweq using hedge
        by_cases hC : ∃ᶠ j in atTop, (ie j).a.val ≠ x ∧ (ie j).b.val ≠ x
        · obtain ⟨ψ, hψ_mono, hψ_ne⟩ := exists_subseq_of_frequently hC
          have hpair : ∀ U ∈ 𝓝 x, ∀ᶠ j in atTop, (ie (ψ j)).a.val ∈ U ∨ (ie (ψ j)).b.val ∈ U := by
            intro U hU
            have hev := (hw'.comp hψ_mono.tendsto_atTop) (tube_mem hU univ_mem univ_mem)
            filter_upwards [hev] with j hj
            change w' (ψ j) ∈ tube S U univ univ at hj
            rw [hweq (ψ j)] at hj
            rcases hj with ⟨ha, _⟩ | ⟨ha, _⟩ | ⟨hb, _⟩
            · exact Or.inl ha
            · exact Or.inl ha
            · exact Or.inr hb
          by_cases ha_tend : Tendsto (fun j ↦ (ie (ψ j)).a.val) atTop (𝓝 x)
          · obtain ⟨j, hj⟩ :=
              (SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ x ha_tend).exists
            exact (hψ_ne j).1 hj
          · rw [tendsto_def] at ha_tend; push Not at ha_tend
            obtain ⟨U₁, hU₁, hU₁_not⟩ := ha_tend
            have hfreq₁ : ∃ᶠ j in atTop, (ie (ψ j)).a.val ∉ U₁ :=
              Filter.not_eventually.mp hU₁_not
            obtain ⟨ρ, hρ_mono, hρ_not⟩ := exists_subseq_of_frequently hfreq₁
            have hb_tend : Tendsto (fun j ↦ (ie (ψ (ρ j))).b.val) atTop (𝓝 x) := by
              rw [tendsto_def]
              intro U hU
              have hev := hρ_mono.tendsto_atTop.eventually (hpair (U ∩ U₁) (inter_mem hU hU₁))
              filter_upwards [hev] with j hj
              rcases hj with ha | hb
              · exact (hρ_not j ha.2).elim
              · exact hb.1
            obtain ⟨j, hj⟩ :=
              (SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ x hb_tend).exists
            exact (hψ_ne (ρ j)).2 hj
        · rw [Filter.not_frequently] at hC
          have hor : ∀ᶠ j in atTop, (ie j).a.val = x ∨ (ie j).b.val = x := by
            filter_upwards [hC] with j hj; tauto
          by_cases hA : ∃ᶠ j in atTop, (ie j).a.val = x
          · obtain ⟨ψ, hψ_mono, hψ_a⟩ := exists_subseq_of_frequently hA
            have hb_ne : ∀ j, (ie (ψ j)).b.val ≠ x := fun j hbx ↦
              (ie (ψ j)).ne (Subtype.ext ((hψ_a j).trans hbx.symm))
            have hb_not_tend : ¬ Tendsto (fun j ↦ (ie (ψ j)).b.val) atTop (𝓝 x) := fun ht ↦ by
              obtain ⟨j, hj⟩ := (SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ x ht).exists
              exact hb_ne j hj
            rw [tendsto_def] at hb_not_tend; push Not at hb_not_tend
            obtain ⟨U₁, hU₁, hU₁_not⟩ := hb_not_tend
            obtain ⟨ρ, hρ_mono, hρ_not⟩ :=
              exists_subseq_of_frequently (Filter.not_eventually.mp hU₁_not)
            have ht_tend : Tendsto (fun j ↦ (te (ψ (ρ j))).val) atTop (𝓝 ep) := by
              rw [tendsto_def]
              intro P hP
              have hev := (hw'.comp (hψ_mono.comp hρ_mono).tendsto_atTop)
                (tube_mem hU₁ hP univ_mem)
              filter_upwards [hev] with j hj
              change w' (ψ (ρ j)) ∈ tube S U₁ P univ at hj
              rw [hweq (ψ (ρ j))] at hj
              rcases hj with ⟨_, hb⟩ | ⟨_, ht⟩ | ⟨hb, _⟩
              · exact (hρ_not j hb).elim
              · exact ht
              · exact (hρ_not j hb).elim
            obtain ⟨j, hj⟩ :=
              (SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ ep ht_tend).exists
            exact (te (ψ (ρ j))).property.1 hj
          · rw [Filter.not_frequently] at hA
            have hB : ∃ᶠ j in atTop, (ie j).b.val = x := by
              refine (Filter.eventually_and.mpr ⟨hor, hA⟩).frequently.mono fun j ⟨h1, h2⟩ ↦
                h1.resolve_left h2
            obtain ⟨ψ, hψ_mono, hψ_b⟩ := exists_subseq_of_frequently hB
            have ha_ne : ∀ j, (ie (ψ j)).a.val ≠ x := fun j hax ↦
              (ie (ψ j)).ne (Subtype.ext (hax.trans (hψ_b j).symm))
            have ha_not_tend : ¬ Tendsto (fun j ↦ (ie (ψ j)).a.val) atTop (𝓝 x) := fun ht ↦ by
              obtain ⟨j, hj⟩ := (SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ x ht).exists
              exact ha_ne j hj
            rw [tendsto_def] at ha_not_tend; push Not at ha_not_tend
            obtain ⟨U₁, hU₁, hU₁_not⟩ := ha_not_tend
            obtain ⟨ρ, hρ_mono, hρ_not⟩ :=
              exists_subseq_of_frequently (Filter.not_eventually.mp hU₁_not)
            have ht_tend : Tendsto (fun j ↦ (te (ψ (ρ j))).val) atTop (𝓝 eq) := by
              rw [tendsto_def]
              intro Q hQ
              have hev := (hw'.comp (hψ_mono.comp hρ_mono).tendsto_atTop)
                (tube_mem hU₁ univ_mem hQ)
              filter_upwards [hev] with j hj
              change w' (ψ (ρ j)) ∈ tube S U₁ univ Q at hj
              rw [hweq (ψ (ρ j))] at hj
              rcases hj with ⟨ha, _⟩ | ⟨ha, _⟩ | ⟨_, ht⟩
              · exact (hρ_not j ha).elim
              · exact (hρ_not j ha).elim
              · exact ht
            obtain ⟨j, hj⟩ :=
              (SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ eq ht_tend).exists
            exact (te (ψ (ρ j))).property.2 hj

omit [TopologicalSpace X] in
theorem card_le [Countable S] (hX : #X ≤ 2 ^ 𝔠) : #(EdgeStep S) ≤ 2 ^ 𝔠 := by
  let f : EdgeStep S → X ⊕ (DenseGraphEdge S × EdgeB)
    | v x => Sum.inl x
    | edge i t => Sum.inr (i, t)
  have hf : Function.Injective f := fun a b h ↦ by
    cases a <;> cases b <;> cases h <;> rfl
  have h1 : #(EdgeStep S) ≤ #(X ⊕ (DenseGraphEdge S × EdgeB)) := Cardinal.mk_le_of_injective hf
  simp only [Cardinal.mk_sum, Cardinal.mk_prod, Cardinal.lift_id] at h1
  have hB : #EdgeB ≤ 2 ^ 𝔠 :=
    (Cardinal.mk_le_of_injective Subtype.val_injective).trans edgeM_card_le
  have hE : #(DenseGraphEdge S) ≤ ℵ₀ := Cardinal.mk_le_aleph0
  have hinf : ℵ₀ ≤ (2 : Cardinal.{0}) ^ 𝔠 :=
    Cardinal.aleph0_le_continuum.trans (Cardinal.cantor 𝔠).le
  have hmul : #(DenseGraphEdge S) * #EdgeB ≤ 2 ^ 𝔠 := by
    calc #(DenseGraphEdge S) * #EdgeB ≤ ℵ₀ * (2 ^ 𝔠) := mul_le_mul' hE hB
      _ = 2 ^ 𝔠 := Cardinal.mul_eq_right hinf hinf Cardinal.aleph0_ne_zero
  exact h1.trans ((add_le_add hX hmul).trans_eq (Cardinal.add_eq_self hinf))

/-- Lift a disjoint open separation `(U, V)` of `X \ D` across one edge-attachment step so that
the lifted open sets remain disjoint, restrict to `(U, V)` on `X`, and cover all non-midpoint
points of every attached edge. -/
def liftLeft (S : Set X) (U V : Set X) : Set (EdgeStep S) :=
  tube S U P₀ Q₀ ∪
    (⋃ (i : DenseGraphEdge S) (_ : i.a.val ∉ U ∪ V), edge i '' (Subtype.val ⁻¹' P₀)) ∪
    (⋃ (i : DenseGraphEdge S) (_ : i.b.val ∉ U ∪ V), edge i '' (Subtype.val ⁻¹' Q₀))

/-- Right side of the lifted open separation. -/
def liftRight (S : Set X) (V : Set X) : Set (EdgeStep S) :=
  tube S V P₀ Q₀

theorem isOpen_liftLeft {U V : Set X} (hU : IsOpen U) : IsOpen (liftLeft S U V) := by
  refine ((isOpen_tube hU isOpen_P₀ isOpen_Q₀ ep_mem_P₀ eq_mem_Q₀).union ?_).union ?_
  · exact isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦
      isOpenMap_edge i _ (isOpen_P₀.preimage continuous_subtypeVal)
  · exact isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦
      isOpenMap_edge i _ (isOpen_Q₀.preimage continuous_subtypeVal)

theorem isOpen_liftRight {V : Set X} (hV : IsOpen V) : IsOpen (liftRight S V) :=
  isOpen_tube hV isOpen_P₀ isOpen_Q₀ ep_mem_P₀ eq_mem_Q₀

omit [TopologicalSpace X] in
theorem preimage_v_liftLeft (U V : Set X) : v ⁻¹' liftLeft S U V = U := by
  ext x; simp only [liftLeft, tube, ne_eq, mem_union, not_or, preimage_union, preimage_ofPred_eq,
      ofPred_mem_eq, preimage_iUnion, mem_iUnion, mem_preimage, mem_image, reduceCtorEq, and_false,
      exists_false, or_false]

omit [TopologicalSpace X] in
theorem preimage_v_liftRight (V : Set X) : v ⁻¹' liftRight S V = V := by
  ext x; simp only [liftRight, tube, ne_eq, preimage_ofPred_eq, ofPred_mem_eq]

omit [TopologicalSpace X] in
theorem disjoint_lift {U V : Set X} (hd : Disjoint U V) :
    Disjoint (liftLeft S U V) (liftRight S V) := by
  rw [Set.disjoint_left]
  rintro (x | ⟨i, t⟩) hL hR
  · exact Set.disjoint_left.mp hd (by simpa [liftLeft, tube] using hL)
      (by simpa only [liftRight, tube, ne_eq, mem_ofPred_eq] using hR)
  · rcases hL with (hLt | hLa) | hLb
    · rcases hLt with ⟨haU, hbU⟩ | ⟨haU, htP⟩ | ⟨hbU, htQ⟩
      · rcases hR with ⟨haV, _⟩ | ⟨haV, _⟩ | ⟨hbV, _⟩
        · exact Set.disjoint_left.mp hd haU haV
        · exact Set.disjoint_left.mp hd haU haV
        · exact Set.disjoint_left.mp hd hbU hbV
      · rcases hR with ⟨haV, _⟩ | ⟨haV, _⟩ | ⟨_, htQ⟩
        · exact Set.disjoint_left.mp hd haU haV
        · exact Set.disjoint_left.mp hd haU haV
        · exact Set.disjoint_left.mp disjoint_P₀_Q₀ htP htQ
      · rcases hR with ⟨_, hbV⟩ | ⟨_, htP⟩ | ⟨hbV, _⟩
        · exact Set.disjoint_left.mp hd hbU hbV
        · exact Set.disjoint_left.mp disjoint_P₀_Q₀ htP htQ
        · exact Set.disjoint_left.mp hd hbU hbV
    · obtain ⟨_, ⟨j, rfl⟩, _, ⟨hj, rfl⟩, t', ht'P, heq⟩ := hLa
      obtain ⟨rfl, rfl⟩ := edge.inj heq
      rcases hR with ⟨haV, _⟩ | ⟨haV, _⟩ | ⟨_, htQ⟩
      · exact hj (Or.inr haV)
      · exact hj (Or.inr haV)
      · exact Set.disjoint_left.mp disjoint_P₀_Q₀ ht'P htQ
    · obtain ⟨_, ⟨j, rfl⟩, _, ⟨hj, rfl⟩, t', ht'Q, heq⟩ := hLb
      obtain ⟨rfl, rfl⟩ := edge.inj heq
      rcases hR with ⟨_, hbV⟩ | ⟨_, htP⟩ | ⟨hbV, _⟩
      · exact hj (Or.inr hbV)
      · exact Set.disjoint_left.mp disjoint_P₀_Q₀ htP ht'Q
      · exact hj (Or.inr hbV)

omit [TopologicalSpace X] in
theorem lift_covers {D U V : Set X} (hcov : Dᶜ ⊆ U ∪ V) :
    (v '' D ∪ ⋃ i : DenseGraphEdge S, {edge i midB})ᶜ ⊆ liftLeft S U V ∪ liftRight S V := by
  rintro (x | ⟨i, t⟩) hz
  · have hxD : x ∉ D := fun h ↦ hz (Or.inl ⟨x, h, rfl⟩)
    rcases hcov hxD with hxU | hxV
    · exact Or.inl (Or.inl (Or.inl hxU))
    · exact Or.inr hxV
  · have ht_ne : t.val ≠ mid := fun h ↦
      hz (Or.inr (mem_iUnion.mpr ⟨i, by rw [mem_singleton_iff]; congr 1; exact Subtype.ext h⟩))
    have htPQ : t.val ∈ P₀ ∨ t.val ∈ Q₀ := by
      rw [← mem_union, P₀_union_Q₀]; exact ht_ne
    rcases htPQ with htP | htQ
    · by_cases haU : i.a.val ∈ U
      · exact Or.inl (Or.inl (Or.inl (Or.inr (Or.inl ⟨haU, htP⟩))))
      · by_cases haV : i.a.val ∈ V
        · exact Or.inr (Or.inr (Or.inl ⟨haV, htP⟩))
        · refine Or.inl (Or.inl (Or.inr ?_))
          exact mem_iUnion₂.mpr ⟨i, fun h ↦ h.elim haU haV, ⟨t, htP, rfl⟩⟩
    · by_cases hbU : i.b.val ∈ U
      · exact Or.inl (Or.inl (Or.inl (Or.inr (Or.inr ⟨hbU, htQ⟩))))
      · by_cases hbV : i.b.val ∈ V
        · exact Or.inr (Or.inr (Or.inr ⟨hbV, htQ⟩))
        · refine Or.inl (Or.inr ?_)
          exact mem_iUnion₂.mpr ⟨i, fun h ↦ h.elim hbU hbV, ⟨t, htQ, rfl⟩⟩

/-- Separation propagates through one edge-attachment step. -/
theorem step_separate [T1Space X] {D : Set X}
    (hsep : ∀ x y : X, x ≠ y → x ∉ D → y ∉ D →
      ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧ x ∈ U ∧ y ∈ V ∧ Dᶜ ⊆ U ∪ V) :
    let D' : Set (EdgeStep S) := v '' (D ∪ S) ∪ ⋃ i : DenseGraphEdge S, {edge i midB}
    ∀ x y : EdgeStep S, x ≠ y → x ∉ D' → y ∉ D' →
      ∃ U V : Set (EdgeStep S), IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧ x ∈ U ∧ y ∈ V ∧
        (D')ᶜ ⊆ U ∪ V := by
  intro D' x y hxy hx hy
  have hDsub : v '' D ∪ ⋃ i : DenseGraphEdge S, {edge i midB} ⊆ D' :=
    union_subset_union_left _ (image_mono subset_union_left)
  cases x with
  | v x₀ =>
    cases y with
    | v y₀ =>
      have hxy0 : x₀ ≠ y₀ := fun h ↦ hxy (by rw [h])
      have hx0 : x₀ ∉ D := fun h ↦ hx (Or.inl ⟨x₀, Or.inl h, rfl⟩)
      have hy0 : y₀ ∉ D := fun h ↦ hy (Or.inl ⟨y₀, Or.inl h, rfl⟩)
      obtain ⟨U, V, hUo, hVo, hd, hxU, hyV, hcov⟩ := hsep x₀ y₀ hxy0 hx0 hy0
      exact ⟨liftLeft S U V, liftRight S V, isOpen_liftLeft hUo, isOpen_liftRight hVo,
        disjoint_lift hd, Or.inl (Or.inl hxU), hyV,
        (compl_subset_compl.mpr hDsub).trans (lift_covers hcov)⟩
    | edge j s =>
      refine ⟨(range (edge j) ∪ {v j.a.val, v j.b.val})ᶜ, range (edge j),
        (edge_entire_closed j).isOpen_compl, (isOpenEmbedding_edge j).isOpen_range,
        disjoint_compl_left.mono_right subset_union_left, ?_, mem_range_self s, ?_⟩
      · rintro (⟨_, heq⟩ | hpair)
        · cases heq
        · rcases hpair with h1 | h2
          · exact hx (Or.inl ⟨x₀, Or.inr (by rw [v.inj h1]; exact j.a.property), rfl⟩)
          · exact hx (Or.inl ⟨x₀, Or.inr (by rw [v.inj h2]; exact j.b.property), rfl⟩)
      · intro z hz
        by_cases hzj : z ∈ range (edge j)
        · exact Or.inr hzj
        · refine Or.inl ?_
          rintro (h1 | h2)
          · exact hzj h1
          · rcases h2 with rfl | rfl
            · exact hz (Or.inl ⟨j.a.val, Or.inr j.a.property, rfl⟩)
            · exact hz (Or.inl ⟨j.b.val, Or.inr j.b.property, rfl⟩)
  | edge i t =>
    by_cases hyi : y ∈ range (edge i)
    · obtain ⟨s, rfl⟩ := hyi
      have hts : t.val ≠ s.val := fun h ↦ hxy (congrArg (edge i) (Subtype.ext h))
      have ht_not : t.val ∉ ({ep, eq, mid} : Set EdgeM) := by
        rintro (h1 | h2 | h3)
        · exact t.property.1 h1
        · exact t.property.2 h2
        · exact hx (Or.inr (mem_iUnion.mpr
            ⟨i, by rw [mem_singleton_iff]; congr 1; exact Subtype.ext h3⟩))
      have hs_not : s.val ∉ ({ep, eq, mid} : Set EdgeM) := by
        rintro (h1 | h2 | h3)
        · exact s.property.1 h1
        · exact s.property.2 h2
        · exact hy (Or.inr (mem_iUnion.mpr
            ⟨i, by rw [mem_singleton_iff]; congr 1; exact Subtype.ext h3⟩))
      obtain ⟨A, B, hAo, hBo, hABd, htA, hsB, hABcov⟩ :=
        edgeM_separate_compl_disp hts ht_not hs_not
      refine ⟨edge i '' (Subtype.val ⁻¹' A),
        edge i '' (Subtype.val ⁻¹' B) ∪ (range (edge i) ∪ {v i.a.val, v i.b.val})ᶜ,
        isOpenMap_edge i _ (hAo.preimage continuous_subtypeVal),
        (isOpenMap_edge i _ (hBo.preimage continuous_subtypeVal)).union
          (edge_entire_closed i).isOpen_compl,
        ?_, ⟨t, htA, rfl⟩, Or.inl ⟨s, hsB, rfl⟩, ?_⟩
      · rw [Set.disjoint_union_right]
        refine ⟨?_, disjoint_compl_right.mono_left (image_subset_range _ _) |>.mono_right
          (compl_subset_compl.mpr subset_union_left)⟩
        rw [Set.disjoint_left]
        rintro _ ⟨a, ha, rfl⟩ ⟨b, hb, heq⟩
        have hab : a = b := (edge.inj heq.symm).2
        exact Set.disjoint_left.mp hABd ha (hab ▸ hb)
      · intro z hz
        by_cases hzi : z ∈ range (edge i)
        · obtain ⟨u, rfl⟩ := hzi
          have hu_not : u.val ∉ ({ep, eq, mid} : Set EdgeM) := by
            rintro (h1 | h2 | h3)
            · exact u.property.1 h1
            · exact u.property.2 h2
            · exact hz (Or.inr (mem_iUnion.mpr
                ⟨i, by rw [mem_singleton_iff]; congr 1; exact Subtype.ext h3⟩))
          rcases hABcov hu_not with huA | huB
          · exact Or.inl ⟨u, huA, rfl⟩
          · exact Or.inr (Or.inl ⟨u, huB, rfl⟩)
        · refine Or.inr (Or.inr ?_)
          rintro (h1 | h2)
          · exact hzi h1
          · rcases h2 with rfl | rfl
            · exact hz (Or.inl ⟨i.a.val, Or.inr i.a.property, rfl⟩)
            · exact hz (Or.inl ⟨i.b.val, Or.inr i.b.property, rfl⟩)
    · refine ⟨range (edge i), (range (edge i) ∪ {v i.a.val, v i.b.val})ᶜ,
        (isOpenEmbedding_edge i).isOpen_range, (edge_entire_closed i).isOpen_compl,
        disjoint_compl_right.mono_left subset_union_left, mem_range_self t, ?_, ?_⟩
      · rintro (h1 | h2)
        · exact hyi h1
        · rcases h2 with rfl | rfl
          · exact hy (Or.inl ⟨i.a.val, Or.inr i.a.property, rfl⟩)
          · exact hy (Or.inl ⟨i.b.val, Or.inr i.b.property, rfl⟩)
      · intro z hz
        by_cases hzi : z ∈ range (edge i)
        · exact Or.inl hzi
        · refine Or.inr ?_
          rintro (h1 | h2)
          · exact hzi h1
          · rcases h2 with rfl | rfl
            · exact hz (Or.inl ⟨i.a.val, Or.inr i.a.property, rfl⟩)
            · exact hz (Or.inl ⟨i.b.val, Or.inr i.b.property, rfl⟩)

end EdgeStep

/-! ### Section 3: The `ω`-iterated tower and its direct limit `Space` -/

/-- Bundled stage data for the countable iteration of `EdgeStep`. -/
structure StageData where
  /-- Underlying carrier type at this stage. -/
  X : Type
  [top : TopologicalSpace X]
  [ne : Nonempty X]
  [nt : Nontrivial X]
  [t1 : T1Space X]
  [reg : RegularSpace X]
  [lindelof : LindelofSpace X]
  [sep : SeparableSpace X]
  [sd : SequentiallyDiscreteSpace X]
  /-- Cardinality bound at this stage. -/
  card_le : #X ≤ 2 ^ 𝔠

attribute [instance] StageData.top StageData.ne StageData.nt StageData.t1 StageData.reg
  StageData.lindelof StageData.sep StageData.sd

/-- Countable dense vertex set chosen at stage `d`. -/
def StageData.denseSet (d : StageData) : Set d.X :=
  range (TopologicalSpace.denseSeq d.X)

theorem StageData.dense_denseSet (d : StageData) : Dense d.denseSet :=
  TopologicalSpace.denseRange_denseSeq d.X

instance (d : StageData) : Countable d.denseSet :=
  (countable_range (TopologicalSpace.denseSeq d.X)).to_subtype

/-- Advance one stage by attaching `EdgeM` copies along `d.denseSet`. -/
def StageData.next (d : StageData) : StageData where
  X := EdgeStep d.denseSet
  card_le := EdgeStep.card_le d.card_le

/-- The recursive tower of stages. -/
def stageData : ℕ → StageData
  | 0 => ⟨EdgeM, edgeM_card_le⟩
  | n + 1 => (stageData n).next

/-- The `n`-th stage space. -/
abbrev Stage (n : ℕ) : Type := (stageData n).X

/-- The countable dense set used to build `Stage (n + 1)` from `Stage n`. -/
abbrev denseSet (n : ℕ) : Set (Stage n) := (stageData n).denseSet

theorem dense_denseSet (n : ℕ) : Dense (denseSet n) := (stageData n).dense_denseSet

instance (n : ℕ) : Countable (denseSet n) := inferInstance

instance (n : ℕ) : T2Space (Stage n) := inferInstance

instance (n : ℕ) : ParacompactSpace (Stage n) :=
  paracompactSpace_of_regularSpace_of_lindelofSpace

instance (n : ℕ) : NormalSpace (Stage n) :=
  normalSpace_of_paracompactSpace_of_t2Space

/-- One-step inclusion `Stage n → Stage (n + 1)`. -/
def stepMap (n : ℕ) : Stage n → Stage (n + 1) := EdgeStep.v

theorem isClosedEmbedding_stepMap (n : ℕ) : IsClosedEmbedding (stepMap n) :=
  EdgeStep.isClosedEmbedding_v

/-- Inclusion `Stage m → Stage n` for `m ≤ n`. -/
def embLe {m : ℕ} : ∀ {n : ℕ}, m ≤ n → Stage m → Stage n
  | 0, h, x => (Nat.le_zero.mp h) ▸ x
  | n + 1, h, x =>
    if heq : m = n + 1 then heq ▸ x
    else stepMap n (embLe (Nat.le_of_lt_succ (lt_of_le_of_ne h heq)) x)

theorem embLe_refl (n : ℕ) (x : Stage n) : embLe (le_refl n) x = x := by
  cases n with
  | zero => rfl
  | succ n => simp [embLe]

theorem embLe_succ {m n : ℕ} (h : m ≤ n) (x : Stage m) :
    embLe (Nat.le_succ_of_le h) x = stepMap n (embLe h x) := by
  have hne : m ≠ n + 1 := by omega
  simp only [Nat.succ_eq_add_one, embLe, hne, ↓reduceDIte]

theorem isClosedEmbedding_embLe {m n : ℕ} (h : m ≤ n) : IsClosedEmbedding (embLe h) := by
  induction n with
  | zero =>
    obtain rfl : m = 0 := Nat.le_zero.mp h
    have hf : embLe h = id := funext fun x ↦ embLe_refl 0 x
    rw [hf]; exact IsClosedEmbedding.id
  | succ n ih =>
    by_cases heq : m = n + 1
    · subst heq
      have hf : embLe h = id := funext fun x ↦ embLe_refl (n + 1) x
      rw [hf]; exact IsClosedEmbedding.id
    · have hle : m ≤ n := Nat.le_of_lt_succ (lt_of_le_of_ne h heq)
      have hf : embLe h = stepMap n ∘ embLe hle := funext fun x ↦ embLe_succ hle x
      rw [hf]
      exact (isClosedEmbedding_stepMap n).comp (ih hle)

/-- The `ω`-iterated tame-dispersion graph, represented canonically by birth stage. -/
inductive Space : Type
  | base (x : EdgeM)
  | newEdge (n : ℕ) (i : DenseGraphEdge (denseSet n)) (t : EdgeB)

/-- Inclusion of `Stage n` into `Space`. -/
def incl : (n : ℕ) → Stage n → Space
  | 0, x => Space.base x
  | n + 1, .v x => incl n x
  | n + 1, .edge i t => Space.newEdge n i t

/-- Birth-stage bound: every point of `incl n` has `newEdge` index `< n`. -/
private theorem incl_lt : ∀ (n : ℕ) (x : Stage n) (m : ℕ) (i : DenseGraphEdge (denseSet m))
    (t : EdgeB), incl n x = Space.newEdge m i t → m < n := by
  intro n
  induction n with
  | zero => intro x m i t h; cases h
  | succ n ih =>
    intro x m i t h
    cases x with
    | v y => exact Nat.lt_succ_of_lt (ih y m i t h)
    | edge j s =>
      have hm : n = m := by injection h
      omega

theorem incl_injective (n : ℕ) : Function.Injective (incl n) := by
  induction n with
  | zero => intro x y h; injection h
  | succ n ih =>
    rintro (x | ⟨i, t⟩) (y | ⟨j, s⟩) h
    · exact congrArg EdgeStep.v (ih h)
    · exact absurd (incl_lt n x n j s h) (lt_irrefl n)
    · exact absurd (incl_lt n y n i t h.symm) (lt_irrefl n)
    · cases h; rfl

theorem incl_stepMap (n : ℕ) (x : Stage n) : incl (n + 1) (stepMap n x) = incl n x := rfl

theorem incl_embLe {m n : ℕ} (h : m ≤ n) (x : Stage m) : incl n (embLe h x) = incl m x := by
  induction n with
  | zero =>
    obtain rfl : m = 0 := Nat.le_zero.mp h
    rw [embLe_refl]
  | succ n ih =>
    by_cases heq : m = n + 1
    · subst heq; rw [embLe_refl]
    · have hle : m ≤ n := Nat.le_of_lt_succ (lt_of_le_of_ne h heq)
      rw [embLe_succ hle x, incl_stepMap, ih hle]

theorem embLe_trans {m n k : ℕ} (h1 : m ≤ n) (h2 : n ≤ k) (x : Stage m) :
    embLe (h1.trans h2) x = embLe h2 (embLe h1 x) :=
  incl_injective k (by rw [incl_embLe, incl_embLe, incl_embLe])

/-- The direct-limit (final) topology on `Space`. -/
instance : TopologicalSpace Space where
  IsOpen U := ∀ n, IsOpen (incl n ⁻¹' U)
  isOpen_univ := fun _ ↦ isOpen_univ
  isOpen_inter _ _ hU hV n := (hU n).inter (hV n)
  isOpen_sUnion _ h n := by
    rw [preimage_sUnion]
    exact isOpen_biUnion fun U hU ↦ h U hU n

theorem isOpen_iff {U : Set Space} : IsOpen U ↔ ∀ n, IsOpen (incl n ⁻¹' U) := Iff.rfl

theorem isClosed_iff {F : Set Space} : IsClosed F ↔ ∀ n, IsClosed (incl n ⁻¹' F) := by
  rw [← isOpen_compl_iff, isOpen_iff]
  simp_rw [preimage_compl, isOpen_compl_iff]

theorem continuous_incl (n : ℕ) : Continuous (incl n) :=
  continuous_def.mpr fun _ h ↦ h n

theorem continuous_iff_forall_incl {Y : Type*} [TopologicalSpace Y] {f : Space → Y} :
    Continuous f ↔ ∀ n, Continuous (f ∘ incl n) := by
  constructor
  · intro hf n; exact hf.comp (continuous_incl n)
  · intro h
    refine continuous_def.mpr fun U hU n ↦ ?_
    simpa only [preimage_comp] using hU.preimage (h n)

theorem isClosedEmbedding_incl (n : ℕ) : IsClosedEmbedding (incl n) := by
  refine .of_continuous_injective_isClosedMap (continuous_incl n) (incl_injective n) fun F hF ↦ ?_
  rw [isClosed_iff]
  intro m
  by_cases hmn : m ≤ n
  · have hpre : incl m ⁻¹' (incl n '' F) = embLe hmn ⁻¹' F := by
      ext x
      simp only [mem_preimage, mem_image]
      constructor
      · rintro ⟨y, hy, heq⟩
        rw [← incl_embLe hmn x] at heq
        exact (incl_injective n heq) ▸ hy
      · intro hx; exact ⟨embLe hmn x, hx, incl_embLe hmn x⟩
    rw [hpre]
    exact hF.preimage (isClosedEmbedding_embLe hmn).continuous
  · have hnm : n ≤ m := le_of_not_ge hmn
    have hpre : incl m ⁻¹' (incl n '' F) = embLe hnm '' F := by
      ext x
      simp only [mem_preimage, mem_image]
      constructor
      · rintro ⟨y, hy, heq⟩
        rw [← incl_embLe hnm y] at heq
        exact ⟨y, hy, incl_injective m heq⟩
      · rintro ⟨y, hy, rfl⟩
        exact ⟨y, hy, (incl_embLe hnm y).symm⟩
    rw [hpre]
    exact (isClosedEmbedding_embLe hnm).isClosedMap F hF

theorem univ_eq_iUnion_range : (Set.univ : Set Space) = ⋃ n : ℕ, range (incl n) := by
  symm
  apply eq_univ_of_forall
  intro z
  cases z with
  | base x => exact mem_iUnion.mpr ⟨0, x, rfl⟩
  | newEdge n i t => exact mem_iUnion.mpr ⟨n + 1, .edge i t, rfl⟩

instance : Nonempty Space := ⟨incl 0 ep⟩

instance : Nontrivial Space := ⟨⟨incl 0 ep, incl 0 eq, fun h ↦ ep_ne_eq (incl_injective 0 h)⟩⟩

instance : T1Space Space where
  t1 z := by
    rw [isClosed_iff]
    intro n
    by_cases h : z ∈ range (incl n)
    · obtain ⟨x, rfl⟩ := h
      have hpre : incl n ⁻¹' {incl n x} = {x} := by
        ext y; exact (incl_injective n).eq_iff
      rw [hpre]
      exact isClosed_singleton
    · have : incl n ⁻¹' {z} = ∅ := eq_empty_of_forall_notMem fun x hx ↦ h ⟨x, hx⟩
      rw [this]; exact isClosed_empty

/-- Inductive Tietze extension along the closed tower proves `NormalSpace Space`. -/
instance : NormalSpace Space := ⟨fun A B hA hB hAB ↦ by
  let Good (n : ℕ) := { f : C(Stage n, ℝ) //
    (∀ x, incl n x ∈ A → f x = 0) ∧ (∀ x, incl n x ∈ B → f x = 1) }
  have h0 : Nonempty (Good 0) := by
    have hA0 : IsClosed (incl 0 ⁻¹' A) := hA.preimage (continuous_incl 0)
    have hB0 : IsClosed (incl 0 ⁻¹' B) := hB.preimage (continuous_incl 0)
    have hdisj0 : Disjoint (incl 0 ⁻¹' A) (incl 0 ⁻¹' B) := hAB.preimage (incl 0)
    obtain ⟨f, hfA, hfB, _⟩ := exists_continuous_zero_one_of_isClosed hA0 hB0 hdisj0
    exact ⟨⟨f, fun x hx ↦ hfA hx, fun x hx ↦ hfB hx⟩⟩
  have hstep : ∀ n (g : Good n), ∃ g' : Good (n + 1), ∀ x, g'.val (stepMap n x) = g.val x := by
    intro n g
    let An : Set (Stage (n + 1)) := incl (n + 1) ⁻¹' A
    let Bn : Set (Stage (n + 1)) := incl (n + 1) ⁻¹' B
    let Vn : Set (Stage (n + 1)) := range (stepMap n)
    let K : Set (Stage (n + 1)) := Vn ∪ An ∪ Bn
    have hAn : IsClosed An := hA.preimage (continuous_incl (n + 1))
    have hBn : IsClosed Bn := hB.preimage (continuous_incl (n + 1))
    have hVn : IsClosed Vn := (isClosedEmbedding_stepMap n).isClosed_range
    have hK : IsClosed K := (hVn.union hAn).union hBn
    classical
    let raw : Stage (n + 1) → ℝ := fun z ↦
      if hz : z ∈ Vn then g.val hz.choose else if z ∈ An then 0 else 1
    have hraw_v : ∀ x, raw (stepMap n x) = g.val x := fun x ↦ by
      have hm : stepMap n x ∈ Vn := mem_range_self x
      simp only [raw, dite_eq_left hm]
      exact congrArg g.val ((isClosedEmbedding_stepMap n).injective hm.choose_spec)
    have hraw_A : ∀ z ∈ An, raw z = 0 := fun z hz ↦ by
      by_cases hv : z ∈ Vn
      · obtain ⟨x, rfl⟩ := hv
        rw [hraw_v x]
        exact g.property.1 x hz
      · simp only [hv, ↓reduceDIte, hz, ↓reduceIte, raw]
    have hraw_B : ∀ z ∈ Bn, raw z = 1 := fun z hz ↦ by
      by_cases hv : z ∈ Vn
      · obtain ⟨x, rfl⟩ := hv
        rw [hraw_v x]
        exact g.property.2 x hz
      · have hnotA : z ∉ An := fun ha ↦ Set.disjoint_left.mp hAB ha hz
        simp only [hv, ↓reduceDIte, hnotA, ↓reduceIte, raw]
    have hcont_K : Continuous (fun z : K ↦ raw z.val) := by
      have h1 : ContinuousOn raw Vn := by
        let e := (isClosedEmbedding_stepMap n).isEmbedding.toHomeomorph
        refine continuousOn_iff_continuous_domRestrict.mpr ?_
        have hcomp : Continuous (g.val ∘ e.symm) := g.val.continuous.comp e.symm.continuous
        refine hcomp.congr fun z ↦ ?_
        obtain ⟨x, hx⟩ := z.property
        have h1' : e.symm z = x := by
          apply e.injective; rw [e.apply_symm_apply]; apply Subtype.ext; exact hx.symm
        change g.val (e.symm z) = raw z.val
        rw [h1', ← hx, hraw_v x]
      have h2 : ContinuousOn raw An :=
        continuousOn_const.congr fun z hz ↦ hraw_A z hz
      have h3 : ContinuousOn raw Bn :=
        continuousOn_const.congr fun z hz ↦ hraw_B z hz
      exact continuousOn_iff_continuous_domRestrict.mp
        ((h1.union_of_isClosed h2 hVn hAn).union_of_isClosed h3 (hVn.union hAn) hBn)
    obtain ⟨F, hF⟩ := ContinuousMap.exists_restrict_eq hK ⟨fun z : K ↦ raw z.val, hcont_K⟩
    refine ⟨⟨F, fun z hz ↦ ?_, fun z hz ↦ ?_⟩, fun x ↦ ?_⟩
    · have := congrArg (fun φ : C(K, ℝ) ↦ φ ⟨z, Or.inl (Or.inr hz)⟩) hF
      simpa only [ContinuousMap.restrict_apply, ContinuousMap.coe_mk, hraw_A z hz] using this
    · have := congrArg (fun φ : C(K, ℝ) ↦ φ ⟨z, Or.inr hz⟩) hF
      simpa only [ContinuousMap.restrict_apply, ContinuousMap.coe_mk, hraw_B z hz] using this
    · have := congrArg (fun φ : C(K, ℝ) ↦ φ ⟨stepMap n x, Or.inl (Or.inl (mem_range_self x))⟩) hF
      simpa only [ContinuousMap.restrict_apply, ContinuousMap.coe_mk, hraw_v x] using this
  let seq : (n : ℕ) → Good n := Nat.rec h0.some fun n g ↦ (hstep n g).choose
  have hseq_step : ∀ n x, (seq (n + 1)).val (stepMap n x) = (seq n).val x :=
    fun n ↦ (hstep n (seq n)).choose_spec
  let f : Space → ℝ
    | .base x => (seq 0).val x
    | .newEdge n i t => (seq (n + 1)).val (.edge i t)
  have hf_incl : ∀ n x, f (incl n x) = (seq n).val x := by
    intro n
    induction n with
    | zero => intro x; rfl
    | succ n ih =>
      rintro (x | ⟨i, t⟩)
      · change f (incl n x) = (seq (n + 1)).val (stepMap n x)
        rw [ih x, hseq_step n x]
      · rfl
  have hf_cont : Continuous f := continuous_iff_forall_incl.mpr fun n ↦ by
    have : f ∘ incl n = (seq n).val := funext (hf_incl n)
    rw [this]; exact (seq n).val.continuous
  refine ⟨f ⁻¹' Iio (1 / 2), f ⁻¹' Ioi (1 / 2), isOpen_Iio.preimage hf_cont,
    isOpen_Ioi.preimage hf_cont, ?_, ?_, ?_⟩
  · intro z hz
    obtain ⟨n, x, rfl⟩ := mem_iUnion.mp (univ_eq_iUnion_range ▸ mem_univ z)
    change f (incl n x) < 1 / 2
    rw [hf_incl n x, (seq n).property.1 x hz]; norm_num
  · intro z hz
    obtain ⟨n, x, rfl⟩ := mem_iUnion.mp (univ_eq_iUnion_range ▸ mem_univ z)
    change (1 / 2 : ℝ) < f (incl n x)
    rw [hf_incl n x, (seq n).property.2 x hz]; norm_num
  · rw [Set.disjoint_left]
    intro z h1 h2; linarith [show f z < 1 / 2 from h1, show (1 / 2 : ℝ) < f z from h2]⟩

instance : RegularSpace Space := inferInstance
instance : T2Space Space := inferInstance

instance : LindelofSpace Space := by
  constructor
  rw [univ_eq_iUnion_range]
  exact isLindelof_iUnion fun n ↦ isLindelof_range (continuous_incl n)

instance : ParacompactSpace Space := paracompactSpace_of_regularSpace_of_lindelofSpace

instance : SeparableSpace Space := by
  rw [← isSeparable_univ_iff, univ_eq_iUnion_range]
  exact isSeparable_iUnion.mpr fun n ↦ isSeparable_range (continuous_incl n)

instance : PreconnectedSpace Space := by
  constructor
  have hcov : (Set.univ : Set Space) = ⋃ n : ℕ, range (incl (n + 1)) := by
    symm; apply eq_univ_of_forall; intro z
    obtain ⟨n, x, rfl⟩ := mem_iUnion.mp (univ_eq_iUnion_range ▸ mem_univ z)
    exact mem_iUnion.mpr ⟨n, stepMap n x, rfl⟩
  rw [hcov]
  refine isPreconnected_iUnion ⟨incl 0 ep, mem_iInter.mpr fun n ↦
    ⟨embLe (Nat.zero_le (n + 1)) ep, incl_embLe (Nat.zero_le (n + 1)) ep⟩⟩ fun n ↦ ?_
  have : ConnectedSpace (Stage (n + 1)) := EdgeStep.connected (dense_denseSet n)
  exact isPreconnected_range (continuous_incl (n + 1))

instance : ConnectedSpace Space := ConnectedSpace.mk inferInstance

/-- Openness of a compatible tower of open sets starting at stage `n`. -/
private theorem isOpen_iUnion_tower {n : ℕ} (S : (k : ℕ) → Set (Stage (n + k)))
    (ho : ∀ k, IsOpen (S k)) (hpre : ∀ k, stepMap (n + k) ⁻¹' S (k + 1) = S k) :
    IsOpen (⋃ k : ℕ, incl (n + k) '' S k) ∧
      ∀ k, incl (n + k) ⁻¹' (⋃ j : ℕ, incl (n + j) '' S j) = S k := by
  have hemb : ∀ {k j : ℕ} (h : n + k ≤ n + j), embLe h ⁻¹' S j = S k := by
    intro k j h
    induction j with
    | zero =>
      have hk0 : k = 0 := by omega
      subst hk0
      ext x; simp only [Nat.add_zero, mem_preimage, embLe_refl]
    | succ j ih =>
      by_cases hkj : k = j + 1
      · subst hkj; ext x; simp only [mem_preimage, embLe_refl]
      · have hle : n + k ≤ n + j := by omega
        ext x
        rw [mem_preimage, embLe_succ hle x]
        exact show x ∈ embLe hle ⁻¹' (stepMap (n + j) ⁻¹' S (j + 1)) ↔ x ∈ S k by
          rw [hpre j, ih hle]
  have hV_pre : ∀ k, incl (n + k) ⁻¹' (⋃ j : ℕ, incl (n + j) '' S j) = S k := fun k ↦ by
    ext x
    simp only [mem_preimage, mem_iUnion, mem_image]
    constructor
    · rintro ⟨j, y, hy, heq⟩
      by_cases hkj : k ≤ j
      · have hle : n + k ≤ n + j := by omega
        rw [← incl_embLe hle x] at heq
        have hxy : y = embLe hle x := incl_injective _ heq
        rw [← hemb hle]
        exact show embLe hle x ∈ S j from hxy ▸ hy
      · have hle : n + j ≤ n + k := by omega
        rw [← incl_embLe hle y] at heq
        have hxy : embLe hle y = x := incl_injective _ heq
        have hy' : y ∈ embLe hle ⁻¹' S k := by rwa [hemb hle]
        exact hxy ▸ hy'
    · intro hx; exact ⟨k, x, hx, rfl⟩
  refine ⟨?_, hV_pre⟩
  rw [isOpen_iff]
  intro m
  by_cases hm : n ≤ m
  · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hm
    rw [hV_pre k]; exact ho k
  · have hmn : m ≤ n := le_of_not_ge hm
    have h0 : incl n ⁻¹' (⋃ j : ℕ, incl (n + j) '' S j) = S 0 := hV_pre 0
    have hpre0 : incl m ⁻¹' (⋃ j : ℕ, incl (n + j) '' S j) = embLe hmn ⁻¹' S 0 := by
      ext x
      rw [mem_preimage, ← incl_embLe hmn x, ← mem_preimage, h0]; rfl
    rw [hpre0]
    exact (ho 0).preimage (isClosedEmbedding_embLe hmn).continuous

/-- Every point of `Space` has a basis of connected open neighbourhoods. -/
instance : LocallyConnectedSpace Space := by
  rw [locallyConnectedSpace_iff_connected_subsets]
  intro z W hW
  obtain ⟨W', hW'sub, hW'o, hzW'⟩ := mem_nhds_iff.mp hW
  obtain ⟨n₀, x₀, rfl⟩ := mem_iUnion.mp (univ_eq_iUnion_range ▸ mem_univ z)
  obtain ⟨U₀, hU₀, P₁, hP₁, Q₁, hQ₁, hsub₁⟩ := EdgeStep.tube_basis
    ((hW'o (n₀ + 1)).mem_nhds (show EdgeStep.v x₀ ∈ incl (n₀ + 1) ⁻¹' W' from hzW'))
  obtain ⟨U₀', hU₀'sub, hU₀'o, hx₀U₀'⟩ := mem_nhds_iff.mp hU₀
  obtain ⟨P₁', hP₁'o, hepP₁', hP₁'c, heqnotP₁', hP₁'sub⟩ := exists_connected_nhds_ep hP₁
  obtain ⟨Q₁', hQ₁'o, heqQ₁', hQ₁'c, hepnotQ₁', hQ₁'sub⟩ := exists_connected_nhds_eq hQ₁
  let V₀ : Set (Stage (n₀ + 1)) := EdgeStep.tube (denseSet n₀) U₀' P₁' Q₁'
  have hV₀_open : IsOpen V₀ := EdgeStep.isOpen_tube hU₀'o hP₁'o hQ₁'o hepP₁' heqQ₁'
  have hV₀_conn : IsPreconnected V₀ :=
    EdgeStep.pre_tube (dense_denseSet n₀) hU₀'o ⟨x₀, hx₀U₀'⟩ hepP₁' heqQ₁' hP₁'c hQ₁'c
      heqnotP₁' hepnotQ₁'
  have hV₀_sub : V₀ ⊆ incl (n₀ + 1) ⁻¹' W' :=
    (EdgeStep.tube_mono hU₀'sub hP₁'sub hQ₁'sub).trans hsub₁
  have hx₀V₀ : stepMap n₀ x₀ ∈ V₀ := hx₀U₀'
  let Layer (k : ℕ) := { V : Set (Stage (n₀ + 1 + k)) //
    IsOpen V ∧ IsPreconnected V ∧ V ⊆ incl (n₀ + 1 + k) ⁻¹' W' }
  have hstepV : ∀ k (L : Layer k), ∃ L' : Layer (k + 1),
      stepMap (n₀ + 1 + k) ⁻¹' L'.val = L.val := by
    intro k L
    have hex_y : ∀ y : Stage (n₀ + 1 + k), y ∈ L.val →
        ∃ T : Set (Stage (n₀ + 1 + k + 1)),
          IsOpen T ∧ IsPreconnected T ∧ stepMap (n₀ + 1 + k) y ∈ T ∧
          stepMap (n₀ + 1 + k) ⁻¹' T ⊆ L.val ∧
          T ⊆ incl (n₀ + 1 + k + 1) ⁻¹' W' := fun y hy ↦ by
      have hyW : stepMap (n₀ + 1 + k) y ∈ incl (n₀ + 1 + k + 1) ⁻¹' W' := L.property.2.2 hy
      obtain ⟨Uy, hUy, Py, hPy, Qy, hQy, hsuby⟩ :=
        EdgeStep.tube_basis ((hW'o (n₀ + 1 + k + 1)).mem_nhds hyW)
      obtain ⟨Uy', hUy'sub, hUy'o, hyUy'⟩ :=
        mem_nhds_iff.mp (inter_mem hUy (L.property.1.mem_nhds hy))
      obtain ⟨Py', hPy'o, hepPy', hPy'c, heqnotPy', hPy'sub⟩ := exists_connected_nhds_ep hPy
      obtain ⟨Qy', hQy'o, heqQy', hQy'c, hepnotQy', hQy'sub⟩ := exists_connected_nhds_eq hQy
      refine ⟨EdgeStep.tube (denseSet (n₀ + 1 + k)) Uy' Py' Qy',
        EdgeStep.isOpen_tube hUy'o hPy'o hQy'o hepPy' heqQy',
        EdgeStep.pre_tube (dense_denseSet (n₀ + 1 + k)) hUy'o ⟨y, hyUy'⟩ hepPy' heqQy' hPy'c hQy'c
          heqnotPy' hepnotQy',
        hyUy', fun _ hz ↦ (hUy'sub hz).2,
        (EdgeStep.tube_mono (hUy'sub.trans inter_subset_left) hPy'sub hQy'sub).trans hsuby⟩
    choose T hTo hTc hyT hTpre hTW using hex_y
    let V' : Set (Stage (n₀ + 1 + k + 1)) := ⋃ (y : Stage (n₀ + 1 + k)) (hy : y ∈ L.val), T y hy
    have hV'o : IsOpen V' := isOpen_iUnion fun y ↦ isOpen_iUnion fun hy ↦ hTo y hy
    have hV'pre : stepMap (n₀ + 1 + k) ⁻¹' V' = L.val := by
      ext y; simp only [V', mem_preimage, mem_iUnion]
      exact ⟨fun ⟨y', hy', hyT'⟩ ↦ hTpre y' hy' hyT', fun hy ↦ ⟨y, hy, hyT y hy⟩⟩
    have hV'sub : V' ⊆ incl (n₀ + 1 + k + 1) ⁻¹' W' := iUnion₂_subset fun y hy ↦ hTW y hy
    have hV'conn : IsPreconnected V' := by
      rcases L.val.eq_empty_or_nonempty with hLemp | ⟨y₀, hy₀⟩
      · have hVemp : V' = ∅ := by simp only [hLemp, mem_empty_iff_false, iUnion_of_empty,
          iUnion_empty, V']
        rw [hVemp]; exact isPreconnected_empty
      · let C := connectedComponentIn V' (stepMap (n₀ + 1 + k) y₀)
        have hsub_img : stepMap (n₀ + 1 + k) '' L.val ⊆ C :=
          (L.property.2.1.image _
            (isClosedEmbedding_stepMap _).continuous.continuousOn).subset_connectedComponentIn
            (mem_image_of_mem _ hy₀)
            (by rintro _ ⟨y, hy, rfl⟩; exact mem_iUnion₂.mpr ⟨y, hy, hyT y hy⟩)
        have hVsubC : V' ⊆ C := iUnion₂_subset fun y hy ↦ by
          have hyC : stepMap (n₀ + 1 + k) y ∈ C := hsub_img (mem_image_of_mem _ hy)
          unfold C; rw [connectedComponentIn_eq hyC]
          exact (hTc y hy).subset_connectedComponentIn (hyT y hy)
            fun _ hz ↦ mem_iUnion₂.mpr ⟨y, hy, hz⟩
        have hEq : V' = C := Subset.antisymm hVsubC (connectedComponentIn_subset _ _)
        rw [hEq]; exact isPreconnected_connectedComponentIn
    exact ⟨⟨V', hV'o, hV'conn, hV'sub⟩, hV'pre⟩
  let layers : (k : ℕ) → Layer k :=
    Nat.rec ⟨V₀, hV₀_open, hV₀_conn, hV₀_sub⟩ fun k L ↦ (hstepV k L).choose
  have hlayer_pre : ∀ k, stepMap (n₀ + 1 + k) ⁻¹' (layers (k + 1)).val = (layers k).val :=
    fun k ↦ (hstepV k (layers k)).choose_spec
  let V : Set Space := ⋃ k : ℕ, incl (n₀ + 1 + k) '' (layers k).val
  have ⟨hV_open, hV_pre⟩ :=
    isOpen_iUnion_tower (fun k ↦ (layers k).val) (fun k ↦ (layers k).property.1) hlayer_pre
  have hV_mem : incl n₀ x₀ ∈ V := mem_iUnion.mpr ⟨0, stepMap n₀ x₀, hx₀V₀, rfl⟩
  have hV_sub : V ⊆ W :=
    (iUnion_subset fun k ↦ image_subset_iff.mpr (layers k).property.2.2).trans hW'sub
  have hV_conn : IsPreconnected V := by
    refine isPreconnected_iUnion ⟨incl n₀ x₀, mem_iInter.mpr fun k ↦ ?_⟩ fun k ↦
      (layers k).property.2.1.image _ (continuous_incl _).continuousOn
    refine ⟨embLe (Nat.le_add_right (n₀ + 1) k) (stepMap n₀ x₀), ?_, ?_⟩
    · rw [← hV_pre k]
      change incl (n₀ + 1 + k) (embLe (Nat.le_add_right (n₀ + 1) k) (stepMap n₀ x₀)) ∈ V
      rw [incl_embLe]; exact hV_mem
    · exact incl_embLe (Nat.le_add_right (n₀ + 1) k) (stepMap n₀ x₀)
  exact ⟨V, hV_open.mem_nhds hV_mem, hV_conn, hV_sub⟩

instance : SequentiallyDiscreteSpace Space where
  eventually_eq_of_tendsto u z hu := by
    by_cases hbdd : ∃ N : ℕ, ∀ᶠ k in atTop, u k ∈ range (incl N)
    · obtain ⟨N, hN⟩ := hbdd
      obtain ⟨N₀, x₀, rfl⟩ := mem_iUnion.mp (univ_eq_iUnion_range ▸ mem_univ z)
      let M := max N N₀
      let zM : Stage M := embLe (le_max_right N N₀) x₀
      have hzM : incl M zM = incl N₀ x₀ := incl_embLe (le_max_right N N₀) x₀
      have hM_u : ∀ᶠ k in atTop, u k ∈ range (incl M) := by
        filter_upwards [hN] with k ⟨y, hy⟩
        exact ⟨embLe (le_max_left N N₀) y, (incl_embLe (le_max_left N N₀) y).trans hy⟩
      classical
      let w : ℕ → Stage M := fun k ↦ if h : u k ∈ range (incl M) then h.choose else zM
      have hw_eq : ∀ᶠ k in atTop, incl M (w k) = u k := by
        filter_upwards [hM_u] with k hk
        simp only [w, dite_eq_left hk]; exact hk.choose_spec
      have hw_tend : Tendsto w atTop (𝓝 zM) := by
        rw [(isClosedEmbedding_incl M).isEmbedding.tendsto_nhds_iff, hzM]
        exact hu.congr' (hw_eq.mono fun _ h ↦ h.symm)
      have heq := SequentiallyDiscreteSpace.eventually_eq_of_tendsto w zM hw_tend
      filter_upwards [hw_eq, heq] with k hk1 hk2
      rw [← hk1, hk2, hzM]
    · push Not at hbdd
      obtain ⟨N₀, x₀, rfl⟩ := mem_iUnion.mp (univ_eq_iUnion_range ▸ mem_univ z)
      have hex : ∀ N : ℕ, ∃ k ≥ N, u k ∉ range (incl (N + N₀)) := fun N ↦ by
        simpa only [not_not] using
          (frequently_atTop.mp (Filter.not_eventually.mp (hbdd (N + N₀)))) N
      choose idx hidx_ge hidx_not using hex
      let F : Set Space := range (fun j : ℕ ↦ u (idx j))
      have hF_closed : IsClosed F := by
        rw [isClosed_iff]
        intro m
        have hfin : (incl m ⁻¹' F).Finite := by
          refine ((Finset.range m).finite_toSet.image (fun j : ℕ ↦ u (idx j))).preimage
            (incl_injective m).injOn |>.subset ?_
          intro x ⟨j, hj⟩
          refine ⟨j, Finset.mem_range.mpr ?_, hj⟩
          by_contra hge
          push Not at hge
          exact hidx_not j ⟨embLe (show m ≤ j + N₀ by omega) x,
            (incl_embLe (show m ≤ j + N₀ by omega) x).trans hj.symm⟩
        exact hfin.isClosed
      have hz_notF : incl N₀ x₀ ∉ F := by
        rintro ⟨j, hj⟩
        exact hidx_not j ⟨embLe (show N₀ ≤ j + N₀ by omega) x₀,
          (incl_embLe (show N₀ ≤ j + N₀ by omega) x₀).trans hj.symm⟩
      obtain ⟨K, hK⟩ := eventually_atTop.mp (hu (hF_closed.isOpen_compl.mem_nhds hz_notF))
      exact (hK (idx K) (hidx_ge K) ⟨K, rfl⟩).elim

/-- Dispersion set at each stage `n` (countable). -/
private def stageDisp : (n : ℕ) → Set (Stage n)
  | 0 => {ep, eq, mid}
  | n + 1 => EdgeStep.v '' (stageDisp n ∪ denseSet n) ∪
      ⋃ i : DenseGraphEdge (denseSet n), {EdgeStep.edge i midB}

private theorem stageDisp_countable (n : ℕ) : (stageDisp n).Countable := by
  induction n with
  | zero => exact ((countable_singleton _).insert _).insert _
  | succ n ih =>
    refine ((ih.union (countable_range _)).image _).union
      (countable_iUnion fun _ ↦ countable_singleton _)

private theorem stageDisp_separate (n : ℕ) :
    ∀ x y : Stage n, x ≠ y → x ∉ stageDisp n → y ∉ stageDisp n →
      ∃ U V : Set (Stage n), IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧ x ∈ U ∧ y ∈ V ∧
        (stageDisp n)ᶜ ⊆ U ∪ V := by
  induction n with
  | zero => exact fun _ _ hxy hx hy ↦ edgeM_separate_compl_disp hxy hx hy
  | succ n ih => exact EdgeStep.step_separate ih

/-- `Space` has a countable dispersion set (indeed its complement is totally separated). -/
instance : HasCountableDispersionSet Space := by
  let D : Set Space := ⋃ n : ℕ, incl n '' stageDisp n
  have hD_cnt : D.Countable := countable_iUnion fun n ↦ (stageDisp_countable n).image _
  refine ⟨D, hD_cnt, ?_⟩
  intro A hA hAconn z₁ hz₁ z₂ hz₂
  by_contra hne
  obtain ⟨n₁, x₁, rfl⟩ := mem_iUnion.mp (univ_eq_iUnion_range ▸ mem_univ z₁)
  obtain ⟨n₂, x₂, rfl⟩ := mem_iUnion.mp (univ_eq_iUnion_range ▸ mem_univ z₂)
  let n := max n₁ n₂
  let y₁ : Stage n := embLe (le_max_left n₁ n₂) x₁
  let y₂ : Stage n := embLe (le_max_right n₁ n₂) x₂
  have hy1_eq : incl n y₁ = incl n₁ x₁ := incl_embLe (le_max_left n₁ n₂) x₁
  have hy2_eq : incl n y₂ = incl n₂ x₂ := incl_embLe (le_max_right n₁ n₂) x₂
  have hy12 : y₁ ≠ y₂ := fun h ↦ hne (hy1_eq.symm.trans ((congrArg (incl n) h).trans hy2_eq))
  have hy1_not : y₁ ∉ stageDisp n := fun h ↦ hA hz₁ (mem_iUnion.mpr ⟨n, y₁, h, hy1_eq⟩)
  have hy2_not : y₂ ∉ stageDisp n := fun h ↦ hA hz₂ (mem_iUnion.mpr ⟨n, y₂, h, hy2_eq⟩)
  obtain ⟨U₀, V₀, hU₀o, hV₀o, hUV₀d, hy1U₀, hy2V₀, hUV₀cov⟩ :=
    stageDisp_separate n y₁ y₂ hy12 hy1_not hy2_not
  let Pair (k : ℕ) := Set (Stage (n + k)) × Set (Stage (n + k))
  let pairs : (k : ℕ) → Pair k :=
    Nat.rec (U₀, V₀) fun k p ↦
      (EdgeStep.liftLeft (denseSet (n + k)) p.1 p.2, EdgeStep.liftRight (denseSet (n + k)) p.2)
  have hp_open : ∀ k, IsOpen (pairs k).1 ∧ IsOpen (pairs k).2 := fun k ↦ by
    induction k with
    | zero => exact ⟨hU₀o, hV₀o⟩
    | succ k ih => exact ⟨EdgeStep.isOpen_liftLeft ih.1, EdgeStep.isOpen_liftRight ih.2⟩
  have hp_disj : ∀ k, Disjoint (pairs k).1 (pairs k).2 := fun k ↦ by
    induction k with
    | zero => exact hUV₀d
    | succ k ih => exact EdgeStep.disjoint_lift ih
  have hp_cov : ∀ k, (stageDisp (n + k))ᶜ ⊆ (pairs k).1 ∪ (pairs k).2 := fun k ↦ by
    induction k with
    | zero => exact hUV₀cov
    | succ k ih =>
      have hsub : EdgeStep.v '' stageDisp (n + k) ∪
          ⋃ i : DenseGraphEdge (denseSet (n + k)), {EdgeStep.edge i midB} ⊆
          stageDisp (n + k + 1) :=
        union_subset_union_left _ (image_mono subset_union_left)
      exact (compl_subset_compl.mpr hsub).trans (EdgeStep.lift_covers ih)
  let Uω : Set Space := ⋃ k : ℕ, incl (n + k) '' (pairs k).1
  let Vω : Set Space := ⋃ k : ℕ, incl (n + k) '' (pairs k).2
  have ⟨hUω_open, hU_pre⟩ := isOpen_iUnion_tower (fun k ↦ (pairs k).1)
    (fun k ↦ (hp_open k).1) (fun k ↦ EdgeStep.preimage_v_liftLeft (pairs k).1 (pairs k).2)
  have ⟨hVω_open, hV_pre⟩ := isOpen_iUnion_tower (fun k ↦ (pairs k).2)
    (fun k ↦ (hp_open k).2) (fun k ↦ EdgeStep.preimage_v_liftRight (pairs k).2)
  have hUVω_disj : Disjoint Uω Vω := by
    rw [Set.disjoint_left]
    intro z hzU hzV
    obtain ⟨k₁, x, hx, rfl⟩ := mem_iUnion.mp hzU
    obtain ⟨k₂, y, hy, heq⟩ := mem_iUnion.mp hzV
    let k := max k₁ k₂
    let x' : Stage (n + k) := embLe (show n + k₁ ≤ n + k by omega) x
    have hx'_eq : incl (n + k) x' = incl (n + k₁) x := incl_embLe _ x
    have hx'U : x' ∈ (pairs k).1 := by
      rw [← hU_pre k]; change incl (n + k) x' ∈ Uω; rw [hx'_eq]; exact hzU
    have hx'V : x' ∈ (pairs k).2 := by
      rw [← hV_pre k]; change incl (n + k) x' ∈ Vω; rw [hx'_eq]; exact hzV
    exact Set.disjoint_left.mp (hp_disj k) hx'U hx'V
  have hAsub : A ⊆ Uω ∪ Vω := fun z hzA ↦ by
    obtain ⟨m, x, rfl⟩ := mem_iUnion.mp (univ_eq_iUnion_range ▸ mem_univ z)
    let k := max m n - n
    have hmk : m ≤ n + k := by omega
    let w : Stage (n + k) := embLe hmk x
    have hw_eq : incl (n + k) w = incl m x := incl_embLe hmk x
    have hw_not : w ∉ stageDisp (n + k) := fun h ↦
      hA hzA (mem_iUnion.mpr ⟨n + k, w, h, hw_eq⟩)
    rcases hp_cov k hw_not with hwU | hwV
    · exact Or.inl (mem_iUnion.mpr ⟨k, w, hwU, hw_eq⟩)
    · exact Or.inr (mem_iUnion.mpr ⟨k, w, hwV, hw_eq⟩)
  have hne1 : (A ∩ Uω).Nonempty := ⟨incl n₁ x₁, hz₁, mem_iUnion.mpr ⟨0, y₁, hy1U₀, hy1_eq⟩⟩
  have hne2 : (A ∩ Vω).Nonempty := ⟨incl n₂ x₂, hz₂, mem_iUnion.mpr ⟨0, y₂, hy2V₀, hy2_eq⟩⟩
  obtain ⟨z, _, hzU, hzV⟩ := hAconn Uω Vω hUω_open hVω_open hAsub hne1 hne2
  exact Set.disjoint_left.mp hUVω_disj hzU hzV

/-- `Space` is meagre (a countable union of nowhere-dense closed stage images). -/
theorem isMeagre_univ : IsMeagre (Set.univ : Set Space) := by
  rw [univ_eq_iUnion_range]
  refine isMeagre_iUnion fun n ↦ IsNowhereDense.isMeagre ?_
  rw [(isClosedEmbedding_incl n).isClosed_range.isNowhereDense_iff]
  refine eq_empty_iff_forall_notMem.mpr fun z hz ↦ ?_
  obtain ⟨x, rfl⟩ := interior_subset hz
  have hnhds : incl (n + 1) ⁻¹' interior (range (incl n)) ∈ 𝓝 (stepMap n x) :=
    (isOpen_interior.preimage (continuous_incl (n + 1))).mem_nhds hz
  obtain ⟨U, hU, P, hP, _, _, k⟩ := EdgeStep.tube_basis hnhds
  obtain ⟨V, hV, hVo, hxV⟩ := mem_nhds_iff.mp hU
  obtain ⟨a, haV, haS⟩ := (dense_denseSet n).inter_open_nonempty V hVo ⟨x, hxV⟩
  have hntS : Nontrivial (denseSet n) := by
    obtain ⟨u, v, huv⟩ := exists_pair_ne (Stage n)
    obtain ⟨Ou, Ov, hOuo, hOvo, huO, hvO, hdisj⟩ := t2_separation huv
    obtain ⟨a', ha'O, ha'S⟩ := (dense_denseSet n).inter_open_nonempty Ou hOuo ⟨u, huO⟩
    obtain ⟨b', hb'O, hb'S⟩ := (dense_denseSet n).inter_open_nonempty Ov hOvo ⟨v, hvO⟩
    exact ⟨⟨⟨a', ha'S⟩, ⟨b', hb'S⟩, fun h ↦ by
      have hab : a' = b' := congrArg Subtype.val h
      exact Set.disjoint_left.mp hdisj ha'O (hab ▸ hb'O)⟩⟩
  obtain ⟨b, hbne⟩ := exists_ne (⟨a, haS⟩ : denseSet n)
  let i : DenseGraphEdge (denseSet n) := ⟨⟨a, haS⟩, b, hbne.symm, 0⟩
  obtain ⟨t, htP⟩ := near_ep hP
  have hin : EdgeStep.edge i t ∈ incl (n + 1) ⁻¹' interior (range (incl n)) :=
    k (Or.inr (Or.inl ⟨hV haV, htP⟩))
  obtain ⟨y, hy⟩ := interior_subset hin
  exact absurd (incl_lt n y n i t hy) (lt_irrefl n)

/-- `Space` is not of second category. -/
theorem not_secondCategory : ¬ ¬ IsMeagre (Set.univ : Set Space) :=
  not_not.mpr isMeagre_univ

/-- `Space` contains a copy of `βℕ`. -/
theorem containsBetaNat : ContainsBetaNat Space := by
  obtain ⟨e, he⟩ := TameDispersion.containsBetaNat.out
  exact ⟨⟨_, (isClosedEmbedding_incl 0).isEmbedding.comp
    ((WedgeAt.isClosedEmbedding_inl isClosed_singleton).isEmbedding.comp he)⟩⟩

/-- `Space` has cardinality at most `2^𝔠`. -/
theorem card_le : CardinalityAtMostTwoToContinuum Space := by
  let f : (n : ℕ) × Stage n → Space := fun p ↦ incl p.1 p.2
  have hf : Function.Surjective f := fun z ↦ by
    obtain ⟨n, x, rfl⟩ := mem_iUnion.mp (univ_eq_iUnion_range ▸ mem_univ z)
    exact ⟨⟨n, x⟩, rfl⟩
  have h1 : #Space ≤ #((n : ℕ) × Stage n) := Cardinal.mk_le_of_surjective hf
  rw [Cardinal.mk_sigma] at h1
  have hinf : ℵ₀ ≤ (2 : Cardinal.{0}) ^ 𝔠 :=
    Cardinal.aleph0_le_continuum.trans (Cardinal.cantor 𝔠).le
  have hsum : Cardinal.sum (fun n : ℕ ↦ #(Stage n)) ≤ 2 ^ 𝔠 := by
    calc Cardinal.sum (fun n : ℕ ↦ #(Stage n))
        ≤ Cardinal.sum (fun _ : ℕ ↦ (2 : Cardinal.{0}) ^ 𝔠) :=
          Cardinal.sum_le_sum _ _ fun n ↦ (stageData n).card_le
      _ = ℵ₀ * 2 ^ 𝔠 := by simp only [sum_const, lift_eq_id, mk_eq_aleph0, id_eq]
      _ = 2 ^ 𝔠 := Cardinal.mul_eq_right hinf hinf Cardinal.aleph0_ne_zero
  exact h1.trans hsum

end TopologyByExample.TameDispersionGraph
