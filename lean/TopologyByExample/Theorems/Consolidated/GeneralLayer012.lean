/-
Copyright (c) 2026 Evgenii Pavlov, David R. MacIver, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver, Lucas Wiman
-/
module

public import Mathlib.Algebra.Module.CharacterModule
public import Mathlib.Analysis.Normed.Module.WeakDual
public import TopologyByExample.Spaces.MooreLSpace.Oscillation
public import TopologyByExample.Spaces.SparseTwin005
public import TopologyByExample.Theorems.CompactAbelian.PeterWeyl
public import TopologyByExample.Theorems.CompactAbelian.SeparableQuotient
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.SparseTwin023
import TopologyByExample.Spaces.ContinuumCube
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.TinyBundle009

/-!
# `TopologyByExample.Theorems.Consolidated.GeneralLayer012`

DAG-level domain-clustered bundle of 14 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: BranchingTree/Basic.lean
section _Consolidated_001

/-!
# Thin compatibility shim re-exporting `TopologyByExample.Spaces.CompleteQBranchingTree.Basic`
-/

end _Consolidated_001

-- Source: CompactModelReductions.lean
section _Consolidated_002

/-!
# Topological consequences of two published model properties

The constructions of the models in Dow (1997) and Dow and Tall (2018) are
external to the forcing library. We use their conclusions as explicit hypotheses.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CompactHausdorff

/-- The model property in Dow, *On compact separable radial spaces* (1997). -/
def DowRadial : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y] [CompactSpace Y] [T2Space Y] [SeparableSpace Y]
    [RadialSpace Y], FrechetUrysohnSpace Y

/-- The sufficient direction of Dow and Tall (2018), Theorem 2.4. -/
def DowTall : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y] [LocallyCompactSpace Y] [T2Space Y]
    [CompletelyNormalSpace Y], (¬ ∃ e : OmegaOne → Y, IsEmbedding e) →
      HereditarilyParacompactSpace Y

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]

/-- The negative side for the separable radial profiles of uncountable tightness. -/
theorem tight_of_dowRadial [SeparableSpace X] [RadialSpace X] (h : DowRadial) :
    CountablyTightSpace X := by
  have := h X
  exact sequential_countablyTight

/-- No countably tight compact Hausdorff space contains the open first uncountable ordinal. -/
theorem no_omegaOne_of_tight [ht : CountablyTightSpace X] :
    ¬ ∃ e : OmegaOne → X, IsEmbedding e := by
  rintro ⟨e, he⟩
  have hclosed : IsClosed (range e) := by
    apply isClosed_of_closure_subset
    intro x hx
    obtain ⟨A, hA, hc, ha⟩ := ht.out (range e) x hx
    have hk := (OmegaOne.omegaBounded _ (hc.preimage he.injective)).image he.continuous
    have hsub : A ⊆ e '' closure (e ⁻¹' A) := by
      intro y hy
      obtain ⟨z, rfl⟩ := hA hy
      exact ⟨z, subset_closure hy, rfl⟩
    exact image_subset_range _ _ (closure_minimal hsub hk.isClosed ha)
  apply OmegaOne.not_compactSpace
  apply isCompact_univ_iff.mp
  exact he.isCompact_iff.mpr (by rw [image_univ]; exact hclosed.isCompact)

/-- In the Dow–Tall model countably tight, completely normal compacta are
hereditarily paracompact. -/
theorem hereditary_of_dowTall [CompletelyNormalSpace X] [CountablyTightSpace X]
    (h : DowTall) : HereditarilyParacompactSpace X :=
  h X no_omegaOne_of_tight

end TopologyByExample.CompactHausdorff

end

end _Consolidated_002

-- Source: CompactOscillation.lean
section _Consolidated_003

/-!
# Oscillating graph extensions of compact connected spaces

Use a fresh interval coordinate to retain a connected dense graph in each
finite projection while adding functions with prescribed oscillations.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Filter Topology TopologicalSpace Function
open scoped unitInterval

namespace TopologyByExample.Oscillation

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]

/-- An observable continuous away from a thin subset of one horizontal slice. -/
structure Test (X : Type) [TopologicalSpace X] where
  /-- The function before taking its ultrafilter limit. -/
  f : X × I → I
  /-- Open dense set over which all vertical values are continuous. -/
  good : Set X
  isOpen : IsOpen good
  dense : Dense good
  /-- Only this horizontal slice may contain discontinuities. -/
  level : I
  cont : ∀ p, p.1 ∈ good ∨ p.2 ≠ level → ContinuousAt f p

private theorem exists_probe (x : X) :
    ∃ u : Ultrafilter X, (u : Filter X) ≤ 𝓝 x ⊓ residual X := by
  have : (𝓝 x ⊓ residual X).NeBot := inf_neBot_iff.mpr fun _ hs _ ht ↦
    mem_closure_iff_nhds.mp (dense_of_mem_residual ht x) _ hs
  exact ⟨Ultrafilter.of _, Ultrafilter.of_le _⟩

private def probe (x : X) : Ultrafilter X := (exists_probe x).choose

private theorem probe_le (x : X) : (probe x : Filter X) ≤ 𝓝 x ⊓ residual X :=
  (exists_probe x).choose_spec

/-- Take all limits in a single ultrafilter at each point. -/
def lift (g : Test X) (p : X × I) : I :=
  (Ultrafilter.map (fun y ↦ g.f (y, p.2)) (probe p.1)).lim

private theorem tendsto_lift (g : Test X) (p : X × I) :
    Tendsto (fun y ↦ g.f (y, p.2)) (probe p.1 : Filter X) (𝓝 (lift g p)) := by
  rw [Tendsto, ← Ultrafilter.coe_map]
  exact Ultrafilter.le_nhds_lim _

theorem lift_eq (g : Test X) (p : X × I) (h : p.1 ∈ g.good ∨ p.2 ≠ g.level) :
    lift g p = g.f p := by
  apply tendsto_nhds_unique (tendsto_lift g p)
  have hh : Tendsto (fun y ↦ (y, p.2)) (probe p.1 : Filter X) (𝓝 p) :=
    (continuous_id.prodMk (continuous_const (y := p.2))).continuousAt.tendsto.mono_left
      ((probe_le p.1).trans inf_le_left)
  exact (g.cont p h).tendsto.comp hh

variable {J : Type} [Finite J]

omit [CompactSpace X] [T2Space X] in
private theorem common (g : J → Test X) :
    (⋂ i, (g i).good) ∈ residual X := by
  rw [countable_iInter_mem]
  exact fun i ↦ residual_of_dense_open (g i).isOpen (g i).dense

/-- The finite lifted graph evaluated on a dense set has the same closure as
the graph on the common vertical strips and a single safe horizontal slice. -/
theorem finite_graph (g : J → Test X) {S : Set (X × I)} (hs : Dense S)
    {r : I} (hr : ∀ i, r ≠ (g i).level) :
    closure ((fun p ↦ (p, fun i ↦ lift (g i) p)) '' S) =
      closure ((fun p ↦ (p, fun i ↦ (g i).f p)) ''
        {p : X × I | p.1 ∈ ⋂ i, (g i).good ∨ p.2 = r}) := by
  let G (p : X × I) := (p, fun i ↦ (g i).f p)
  let L (p : X × I) := (p, fun i ↦ lift (g i) p)
  let D := ⋂ i, (g i).good
  have hdo : IsOpen D := isOpen_iInter_of_finite fun i ↦ (g i).isOpen
  have hd : Dense D := dense_of_mem_residual (common g)
  apply le_antisymm
  · apply closure_minimal _ isClosed_closure
    rintro _ ⟨p, _, rfl⟩
    have ht : Tendsto (fun y ↦ G (y, p.2)) (probe p.1 : Filter X) (𝓝 (L p)) :=
      ((continuous_id.prodMk (continuous_const (y := p.2))).continuousAt.tendsto.mono_left
        ((probe_le p.1).trans inf_le_left)).prodMk_nhds
          (tendsto_pi_nhds.mpr fun i ↦ tendsto_lift (g i) p)
    apply mem_closure_of_tendsto ht
    filter_upwards [(probe_le p.1) (inter_mem_inf (univ_mem : univ ∈ 𝓝 p.1) (common g))]
      with y hy
    exact ⟨(y, p.2), Or.inl hy.2, rfl⟩
  · apply closure_minimal _ isClosed_closure
    rintro _ ⟨p, hp, rfl⟩
    have hc : ContinuousAt G p := continuousAt_id.prodMk
      (continuousAt_pi.mpr fun i ↦ (g i).cont p (by
        rcases hp with hp | hp
        · exact Or.inl (mem_iInter.mp hp i)
        · exact Or.inr (hp ▸ hr i)))
    rw [mem_closure_iff]
    intro U ho hu
    obtain ⟨V, hv, hvo, hpv⟩ := mem_nhds_iff.mp (hc (ho.mem_nhds hu))
    obtain ⟨q, hq, hqd⟩ := (hd.prod dense_univ).inter_open_nonempty V hvo ⟨p, hpv⟩
    obtain ⟨z, ⟨hz, hzd⟩, hzs⟩ := hs.inter_open_nonempty _
      (hvo.inter (hdo.prod isOpen_univ)) ⟨q, hq, hqd⟩
    have heq : L z = G z := Prod.ext rfl (funext fun i ↦
      lift_eq (g i) z (.inl (mem_iInter.mp hzd.1 i)))
    exact ⟨G z, hv hz, z, hzs, heq⟩


/-- Connectedness and preservation of density for every finite list of tests. -/
theorem connected_graph [ConnectedSpace X] (g : J → Test X) {S : Set (X × I)}
    (hs : Dense S) :
    IsPreconnected (closure (range (fun p ↦ (p, fun i ↦ lift (g i) p)))) ∧
    closure ((fun p ↦ (p, fun i ↦ lift (g i) p)) '' S) =
      closure (range (fun p ↦ (p, fun i ↦ lift (g i) p))) := by
  have : Infinite I := Set.infinite_coe_iff.mpr (Set.Icc_infinite zero_lt_one)
  obtain ⟨r, hr⟩ := (finite_range (fun i ↦ (g i).level)).exists_notMem
  have hr' : ∀ i, r ≠ (g i).level := fun i he ↦ hr ⟨i, he.symm⟩
  have hu := finite_graph g dense_univ hr'
  rw [image_univ] at hu
  rw [hu, finite_graph g hs hr']
  refine ⟨IsPreconnected.closure ?_, rfl⟩
  let D := ⋂ i, (g i).good
  let A := {p : X × I | p.1 ∈ D ∨ p.2 = r}
  have ha : IsPreconnected A := by
    let H := range (fun x : X ↦ (x, r))
    let V (x : D) := range (fun t : I ↦ (x.val, t))
    have : Nonempty D := (dense_of_mem_residual (common g)).nonempty.to_subtype
    have he : A = ⋃ x : D, H ∪ V x := by
      ext ⟨x, t⟩
      constructor
      · rintro (h | h)
        · exact mem_iUnion.mpr ⟨⟨x, h⟩, .inr ⟨t, rfl⟩⟩
        · exact mem_iUnion.mpr ⟨Classical.arbitrary D, .inl ⟨x, Prod.ext rfl h.symm⟩⟩
      · intro h
        obtain ⟨y, ⟨z, hz⟩ | ⟨s, hs⟩⟩ := mem_iUnion.mp h
        · exact .inr (congrArg Prod.snd hz).symm
        · exact .inl (show x ∈ D from (show y.val = x from congrArg Prod.fst hs) ▸ y.property)
    rw [he]
    refine isPreconnected_iUnion ⟨(Classical.arbitrary X, r),
      mem_iInter.mpr fun i ↦ .inl (mem_range_self _)⟩ fun x ↦ ?_
    exact IsPreconnected.union (x.val, r) (mem_range_self _) (mem_range_self _)
      (isPreconnected_range (continuous_id.prodMk continuous_const))
      (isPreconnected_range (continuous_const.prodMk continuous_id))
  apply ha.image
  intro p hp
  apply ContinuousAt.continuousWithinAt
  exact continuousAt_id.prodMk (continuousAt_pi.mpr fun i ↦ (g i).cont p (by
    rcases hp with hp | hp
    · exact Or.inl (mem_iInter.mp hp i)
    · exact Or.inr (hp ▸ hr' i)))

/-- Fixed source of the fresh interval coordinates. -/
abbrev Cube := OmegaOne → I

/-- The closure of the image is connected and unchanged on every dense subset. -/
def Good {Y : Type} [TopologicalSpace Y] (e : Cube → Y) : Prop :=
  IsPreconnected (closure (range e)) ∧
    ∀ S : Set Cube, Dense S → closure (e '' S) = closure (range e)

omit [T2Space X] in
theorem Good.post {e : Cube → X} (h : Good e) {Y : Type} [TopologicalSpace Y]
    [T2Space Y] {f : X → Y} (hf : Continuous f) : Good (f ∘ e) := by
  have hh := hf.isClosedMap.closure_image_eq_of_continuous hf
  unfold Good
  rw [range_comp, hh]
  refine ⟨h.1.image _ hf.continuousOn, fun S hs ↦ ?_⟩
  rw [image_comp, hh, h.2 S hs]

private def cut {L : Type} (s : Finset L) (p : L → I) : s → I := fun i ↦ p i

private theorem cut_cont {L : Type} (s : Finset L) : Continuous (cut s) :=
  continuous_pi fun _ ↦ continuous_apply _

/-- Test both invariants on finite projections. -/
private theorem good_of_finite {L : Type} (e : Cube → L → I)
    (h : ∀ s : Finset L, Good (cut s ∘ e)) : Good e := by
  classical
  let K := closure (range e)
  have hc : IsClosed K := isClosed_closure
  have he (s : Finset L) : closure (range (cut s ∘ e)) = cut s '' K := by
    rw [range_comp, (cut_cont s).isClosedMap.closure_image_eq_of_continuous (cut_cont s)]
  constructor
  · apply isPreconnected_closed_iff.mpr
    intro U V hu hv hsub hu' hv'
    have hk := (hc.inter hu).isCompact.prod (hc.inter hv).isCompact
    have hex (s : Finset L) :
        ((K ∩ U) ×ˢ (K ∩ V) ∩ ⋂ i ∈ s, {p : (L → I) × (L → I) | p.1 i = p.2 i}).Nonempty := by
      have hp := (h s).1
      rw [he s] at hp
      have hcov : cut s '' K ⊆ cut s '' (K ∩ U) ∪ cut s '' (K ∩ V) := by
        rintro _ ⟨y, hy, rfl⟩
        exact (hsub hy).imp (fun hyu ↦ ⟨y, ⟨hy, hyu⟩, rfl⟩) fun hyv ↦ ⟨y, ⟨hy, hyv⟩, rfl⟩
      obtain ⟨u, huk, huu⟩ := hu'
      obtain ⟨v, hvk, hvv⟩ := hv'
      obtain ⟨_, _, ⟨a, ha, rfl⟩, b, hb, hab⟩ := isPreconnected_closed_iff.mp hp _ _
        ((cut_cont s).isClosedMap _ (hc.inter hu)) ((cut_cont s).isClosedMap _ (hc.inter hv))
        hcov ⟨_, ⟨u, huk, rfl⟩, u, ⟨huk, huu⟩, rfl⟩ ⟨_, ⟨v, hvk, rfl⟩, v, ⟨hvk, hvv⟩, rfl⟩
      exact ⟨(a,b), ⟨ha,hb⟩, mem_iInter₂.mpr fun i hi ↦ congrFun hab.symm ⟨i,hi⟩⟩
    obtain ⟨⟨a,b⟩, ⟨ha,hb⟩, hab⟩ := hk.inter_iInter_nonempty
      (fun i ↦ {p : (L → I) × (L → I) | p.1 i = p.2 i})
      (fun i ↦ isClosed_eq ((continuous_apply i).comp continuous_fst)
        ((continuous_apply i).comp continuous_snd)) hex
    have heq : a = b := funext fun i ↦ mem_iInter.mp hab i
    exact ⟨a, ha.1, ha.2, heq.symm ▸ hb.2⟩
  · intro S hs
    refine Subset.antisymm (closure_mono (image_subset_range _ _)) ?_
    intro z hz
    have hk := (isClosed_closure (s := e '' S)).isCompact
    obtain ⟨y, hy, hyz⟩ := hk.inter_iInter_nonempty (fun i ↦ {y | y i = z i})
      (fun i ↦ isClosed_eq (continuous_apply i) continuous_const) (by
        intro s
        have hm := (h s).2 S hs
        rw [image_comp, (cut_cont s).isClosedMap.closure_image_eq_of_continuous
          (cut_cont s), he] at hm
        obtain ⟨a, ha, heq⟩ := hm.symm.subset (mem_image_of_mem (cut s) hz)
        exact ⟨a, ha, mem_iInter₂.mpr fun i hi ↦ congrFun heq ⟨i,hi⟩⟩)
    exact (show y = z from funext fun i ↦ mem_iInter.mp hyz i) ▸ hy

/-- Families of interval-valued coordinates on the fixed cube. -/
abbrev Family := Set (Cube → I)

/-- Simultaneous evaluation of the given coordinate family. -/
def ev (F : Family) (d : Cube) : F → I := fun f ↦ f.val d

/-- Compact closure of the evaluation image. -/
abbrev Space (F : Family) := ↥(closure (range (ev F)))

/-- Evaluation with codomain restricted to the closure. -/
def point (F : Family) (d : Cube) : Space F := ⟨ev F d, subset_closure (mem_range_self _)⟩

instance (F : Family) : CompactSpace (Space F) :=
  isCompact_iff_compactSpace.mp isClosed_closure.isCompact

theorem space_connected {F : Family} (h : Good (ev F)) : ConnectedSpace (Space F) :=
  isConnected_iff_connectedSpace.mp ⟨⟨_, (point F 0).property⟩, h.1⟩

theorem dense_point {F : Family} (h : Good (ev F)) {S : Set Cube} (hs : Dense S) :
    Dense (point F '' S) := by
  intro y
  rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image, ← image_comp]
  change y.val ∈ closure (ev F '' S)
  rw [h.2 S hs]
  exact y.property

/-- Pair the earlier evaluation with a fresh parameter. -/
def base (F : Family) (a : OmegaOne) (d : Cube) : Space F × I := (point F d, d a)

/-- Every function in the family ignores coordinates from the given stage onward. -/
def Before (F : Family) (a : OmegaOne) : Prop :=
  ∀ f ∈ F, ∀ d e : Cube, (∀ b < a, d b = e b) → f d = f e

theorem dense_base {F : Family} {a : OmegaOne} (h : Good (ev F)) (hb : Before F a)
    {S : Set Cube} (hs : Dense S) : Dense (base F a '' S) := by
  classical
  rintro ⟨x,t⟩
  rw [mem_closure_iff_nhds]
  intro W hw
  obtain ⟨U,V,hu,hx,hv,ht,hsu⟩ := mem_nhds_prod_iff'.mp hw
  let R := {d : Cube | ∃ r ∈ V, update d a r ∈ S}
  have hr : Dense R := by
    intro d
    rw [mem_closure_iff]
    intro O ho hd
    have hc : Continuous (fun e : Cube ↦ update e a (d a)) :=
      continuous_id.update a continuous_const
    obtain ⟨e, ⟨he,hev⟩, hes⟩ := hs.inter_open_nonempty _
      ((ho.preimage hc).inter (hv.preimage (continuous_apply a)))
      ⟨update d a t, by simpa using hd, by simpa using ht⟩
    exact ⟨_, he, e a, hev, by simpa only [update_idem, update_eq_self] using hes⟩
  obtain ⟨_, hy, d, ⟨r, hrv, hdr⟩, rfl⟩ := (dense_point h hr).inter_open_nonempty U hu ⟨x,hx⟩
  have heq : point F (update d a r) = point F d :=
    Subtype.ext (funext fun f ↦ hb f f.property _ _ fun b hba ↦ update_of_ne hba.ne _ _)
  exact ⟨_, hsu ⟨show point F (update d a r) ∈ U from heq.symm ▸ hy,
    by simpa only [base, update_self] using hrv⟩, _, hdr, rfl⟩

/-- All lifted observations on a single extension. -/
def add (F : Family) (a : OmegaOne) : Family :=
  range (fun g : Test (Space F) ↦ lift g ∘ base F a)

theorem good_add {F : Family} {a : OmegaOne} (h : Good (ev F)) (hb : Before F a) :
    Good (ev (add F a)) := by
  classical
  have := space_connected h
  apply good_of_finite
  intro s
  choose g hg using fun i : s ↦ i.val.property
  let G (p : Space F × I) := (p, fun i : s ↦ lift (g i) p)
  have eq (S : Set Cube) (hs : Dense S) :
        closure ((G ∘ base F a) '' S) = closure (range G) := by
    rw [image_comp]
    exact (connected_graph g (dense_base h hb hs)).2
  have he := eq univ dense_univ
  rw [image_univ] at he
  have hp : Good (G ∘ base F a) := by
    refine ⟨he.symm ▸ (connected_graph g dense_univ).1, fun S hs ↦ (eq S hs).trans he.symm⟩
  have hid : cut s ∘ ev (add F a) = Prod.snd ∘ (G ∘ base F a) := by
    funext d i
    exact (congrFun (hg i) d).symm
  rw [hid]
  exact hp.post continuous_snd

/-- A continuous function as a test with no exceptional points. -/
def plain (f : X × I → I) (hf : Continuous f) : Test X where
  f := f
  good := univ
  isOpen := isOpen_univ
  dense := dense_univ
  level := 0
  cont _ _ := hf.continuousAt

theorem plain_mem (F : Family) (a : OmegaOne) (f : Space F × I → I)
    (hf : Continuous f) : f ∘ base F a ∈ add F a := by
  exact ⟨plain f hf, funext fun d ↦ lift_eq _ _ (.inl trivial)⟩

theorem le_add (F : Family) (a : OmegaOne) : F ⊆ add F a := by
  intro f hf
  exact plain_mem F a (fun p ↦ p.1.val ⟨f,hf⟩)
    ((continuous_apply _).comp (continuous_subtypeVal.comp continuous_fst))

theorem coord_mem (F : Family) (a : OmegaOne) : (fun d ↦ d a) ∈ add F a :=
  plain_mem F a Prod.snd continuous_snd

/-- The coordinates available after processing a countable ordinal. -/
def stage : OmegaOne → Family :=
  wellFounded_lt.fix fun a recF ↦ add (⋃ b, ⋃ h : b < a, recF b h) a

/-- The coordinates available before a stage. -/
def past (a : OmegaOne) : Family := ⋃ b < a, stage b

/-- The union of the coordinate families over the countable ordinals. -/
def allStages : Family := ⋃ a, stage a

theorem stage_eq (a : OmegaOne) : stage a = add (past a) a := by
  rw [stage, WellFounded.fix_eq]
  rfl

theorem stage_mono : Monotone stage := by
  intro a b hab
  rcases hab.eq_or_lt with rfl | h
  · exact le_rfl
  rw [stage_eq b]
  exact Subset.trans (subset_iUnion₂_of_subset a h Subset.rfl) (le_add _ _)

theorem before_past (a : OmegaOne) : Before (past a) a := by
  induction a using WellFoundedLT.induction with
  | ind a ih =>
    intro f hf d e he
    obtain ⟨b, hba, hbf⟩ := mem_iUnion₂.mp hf
    rw [stage_eq] at hbf
    obtain ⟨g, rfl⟩ := hbf
    have hb : base (past b) b d = base (past b) b e := Prod.ext
      (Subtype.ext (funext fun i ↦ ih b hba i i.property d e fun c hc ↦ he c (hc.trans hba)))
      (he b hba)
    exact congrArg (lift g) hb

private theorem good_union (T : Set OmegaOne) (h : ∀ a ∈ T, Good (ev (stage a))) :
    Good (ev (⋃ a ∈ T, stage a)) := by
  classical
  apply good_of_finite
  intro s
  by_cases hem : IsEmpty ↥s
  · let f := cut s ∘ ev (⋃ a ∈ T, stage a)
    have hu (S : Set Cube) (hs : Dense S) : f '' S = univ := by
      obtain ⟨z,hz⟩ := hs.nonempty
      exact eq_univ_of_forall fun _ ↦ ⟨z,hz,Subsingleton.elim _ _⟩
    have hr := hu univ dense_univ
    rw [image_univ] at hr
    change Good f
    unfold Good
    rw [hr]
    exact ⟨isPreconnected_univ.closure, fun S hs ↦ by rw [hu S hs]⟩
  have := not_isEmpty_iff.mp hem
  choose a ha hf using fun i : s ↦ mem_iUnion₂.mp i.val.property
  obtain ⟨i, _, hi⟩ := Finset.exists_max_image Finset.univ a Finset.univ_nonempty
  let k : s → stage (a i) := fun j ↦ ⟨j.val.val, stage_mono (hi j (Finset.mem_univ _)) (hf j)⟩
  exact (h _ (ha i)).post (f := fun y j ↦ y (k j)) (continuous_pi fun j ↦ continuous_apply _)

theorem good_stage (a : OmegaOne) : Good (ev (stage a)) := by
  induction a using WellFoundedLT.induction with
  | ind a ih =>
    rw [stage_eq]
    exact good_add (good_union (Iio a) ih) (before_past a)

theorem good_all : Good (ev allStages) := by
  have he : allStages = ⋃ a ∈ (univ : Set OmegaOne), stage a := by
    ext f
    simp only [allStages, mem_iUnion, mem_univ, iUnion_true]
  rw [he]
  exact good_union univ (fun i _ ↦ good_stage i)

/-- Countable cube for separating the terms of a sequence. -/
abbrev Hilbert := ℕ → I

/-- On the punctured metric product, separate the two subsequences while
keeping value zero on the punctured vertical through the limit. -/
private theorem alternating (w : ℕ → Hilbert × I) (z : Hilbert × I)
    (hw : Tendsto w atTop (𝓝 z)) (hin : Injective w) (hne : ∀ n, (w n).1 ≠ z.1) :
    ∃ f : Hilbert × I → I, ContinuousOn f {z}ᶜ ∧ (∀ t, f (z.1, t) = 0) ∧
      (∀ n, f (w (2*n)) = 0) ∧ ∀ n, f (w (2*n+1)) = 1 := by
  classical
  let P := ({z} : Set (Hilbert × I))ᶜ
  let A := insert z (range fun n ↦ w (2*n)) ∪ {y : Hilbert × I | y.1 = z.1}
  let B := insert z (range fun n ↦ w (2*n+1))
  have he : StrictMono (fun n : ℕ ↦ 2*n) := by intro i j hij; dsimp only; omega
  have ho : StrictMono (fun n : ℕ ↦ 2*n+1) := by intro i j hij; dsimp only; omega
  have ha : IsClosed A := (hw.comp he.tendsto_atTop).isCompact_insert_range.isClosed.union
    (isClosed_eq continuous_fst continuous_const)
  have hb : IsClosed B := (hw.comp ho.tendsto_atTop).isCompact_insert_range.isClosed
  have hd : Disjoint ((Subtype.val : P → Hilbert × I) ⁻¹' A) (Subtype.val ⁻¹' B) := by
    apply disjoint_left.mpr
    rintro ⟨y,hy⟩ ha' (hz | ⟨n, hn⟩)
    · exact hy hz
    rcases ha' with (hz | ⟨m,hm⟩) | h
    · exact hy hz
    · have := hin (hm.trans hn.symm)
      omega
    · exact hne _ ((congrArg Prod.fst hn).trans h)
  obtain ⟨g,hg0,hg1,hg⟩ := exists_continuous_zero_one_of_isClosed
    (ha.preimage continuous_subtypeVal) (hb.preimage continuous_subtypeVal) hd
  let f (y : Hilbert × I) : I := if h : y ∈ P then ⟨g ⟨y,h⟩, hg _⟩ else 0
  have f0 (y) (hy : y ∈ A) : f y = 0 := by
    unfold f
    split
    · exact Subtype.ext (hg0 (show (⟨y, by assumption⟩ : P) ∈ Subtype.val ⁻¹' A from hy))
    · rfl
  refine ⟨f, ?_, fun t ↦ f0 _ (.inr rfl), fun n ↦ f0 _ (.inl (.inr ⟨n,rfl⟩)), fun n ↦ ?_⟩
  · rw [continuousOn_iff_continuous_domRestrict]
    have heq : P.domRestrict f = fun y : P ↦ (⟨g y, hg y⟩ : I) := by
      ext y
      change (f y.val).val = g y
      simp only [y.property, ↓reduceDIte, Subtype.coe_eta, f]
    rw [heq]
    exact g.continuous.subtype_mk _
  · have h : w (2*n+1) ∈ P := fun h ↦ hne _ (congrArg Prod.fst h)
    rw [show f _ = _ from dite_eq_left h]
    exact Subtype.ext (hg1 (show (⟨_, h⟩ : P) ∈ Subtype.val ⁻¹' B from .inr ⟨n,rfl⟩))

omit [CompactSpace X] [T2Space X] in
private theorem make_test (q : X → Hilbert) (hq : Continuous q) (z : Hilbert × I)
    (f : Hilbert × I → I) (hf : ContinuousOn f {z}ᶜ) (h0 : ∀ t, f (z.1, t) = 0) :
    ∃ g : Test X, g.f = (fun p ↦ f (q p.1, p.2)) ∧
      ∀ x, q x ≠ z.1 → x ∈ g.good := by
  let C := q ⁻¹' {z.1}
  have hc : IsClosed C := isClosed_singleton.preimage hq
  have hd : Dense (frontier C)ᶜ := by
    rw [← frontier_compl, ← hc.isOpen_compl.coborder_eq]
    exact dense_coborder
  refine ⟨⟨_, _, isClosed_frontier.isOpen_compl, hd, z.2, ?_⟩, rfl,
    fun x hx h ↦ hx (hc.frontier_subset h)⟩
  intro p hp
  by_cases he : (q p.1, p.2) = z
  · have hm : p.1 ∈ interior C := by
      have hn := hp.resolve_right (not_not.mpr (congrArg Prod.snd he))
      by_contra h
      exact hn (hc.frontier_eq.symm ▸ ⟨show q p.1 = z.1 from congrArg Prod.fst he, h⟩)
    apply (continuousAt_const (y := (0 : I))).congr_of_eventuallyEq
    filter_upwards [continuousAt_fst (isOpen_interior.mem_nhds hm)] with y hy
    exact (show q y.1 = z.1 from interior_subset hy).symm ▸ h0 _
  · let m : X × I → Hilbert × I := fun y ↦ (q y.1, y.2)
    have hmc : Continuous m := (hq.comp continuous_fst).prodMk continuous_snd
    have hh : ContinuousAt f (m p) :=
      hf.continuousAt (isClosed_singleton.isOpen_compl.mem_nhds he)
    exact hh.comp (hmc.continuousAt (x := p))

/-- The compactum after all countable stages. -/
abbrev Limit := Space allStages

theorem connected : ConnectedSpace Limit := space_connected good_all

theorem separable : SeparableSpace Limit := by
  have := ContinuumCube.separableSpace
  obtain ⟨e⟩ := (Cardinal.le_def OmegaOne I).mp (by
    rw [Cardinal.mk_unitInterval]
    simpa [OmegaOne] using Cardinal.aleph_one_le_continuum)
  let f : ContinuumCube → Cube := fun u ↦ u ∘ e
  have hf : Surjective f := fun u ↦ ⟨extend e u 0, funext fun i ↦ e.injective.extend_apply _ _ _⟩
  have : SeparableSpace Cube :=
    hf.denseRange.separableSpace (continuous_pi fun i ↦ continuous_apply _)
  obtain ⟨s, hs, hd⟩ := exists_countable_dense Cube
  exact ⟨point allStages '' s, hs.image _, dense_point good_all hd⟩

private theorem inc (a : OmegaOne) : past a ⊆ allStages :=
  iUnion₂_subset fun b _ ↦ subset_iUnion stage b

private def readAt (f : Cube → I) (hf : f ∈ allStages) (x : Limit) : I := x.val ⟨f,hf⟩

private theorem read_cont (f : Cube → I) (hf : f ∈ allStages) : Continuous (readAt f hf) :=
  (continuous_apply _).comp continuous_subtypeVal

private def project (a : OmegaOne) (x : Limit) : Space (past a) :=
  ⟨fun i ↦ readAt _ (inc a i.property) x, by
    let R (y : allStages → I) := fun i : past a ↦ y ⟨_, inc a i.property⟩
    have hc : Continuous R := continuous_pi fun _ ↦ continuous_apply _
    exact closure_mono (show R '' range (ev allStages) ⊆ range (ev (past a)) by
      rintro _ ⟨_, ⟨d,rfl⟩, rfl⟩
      exact ⟨d,rfl⟩) (image_closure_subset_closure_image hc (mem_image_of_mem R x.property))⟩

private theorem added (a : OmegaOne) : add (past a) a ⊆ allStages := by
  rw [← stage_eq]
  exact subset_iUnion stage a

private def view (a : OmegaOne) (x : Limit) : Space (past a) × I :=
  (project a x, readAt _ (added a (coord_mem _ _)) x)

private theorem view_cont (a : OmegaOne) : Continuous (view a) :=
  (Continuous.subtype_mk (continuous_pi fun _ ↦ read_cont _ _) _).prodMk (read_cont _ _)

theorem nontrivial : Nontrivial Limit := by
  let a := Classical.arbitrary OmegaOne
  refine ⟨point allStages 0, point allStages 1, fun h ↦ ?_⟩
  exact zero_ne_one (α := I) (congrArg (fun x ↦ (view a x).2) h)

private theorem observe (a : OmegaOne) (g : Test (Space (past a))) :
    ∃ v : Limit → I, Continuous v ∧ ∀ x, (view a x).1 ∈ g.good → v x = g.f (view a x) := by
  let v := readAt _ (added a (show lift g ∘ base (past a) a ∈ add (past a) a from ⟨g,rfl⟩))
  have hv : Continuous v := read_cont _ _
  refine ⟨v, hv, fun x hx ↦ ?_⟩
  let S := range (point allStages)
  have hd : Dense S := by simpa only [image_univ] using dense_point good_all dense_univ
  have : (𝓝[S] x).NeBot := mem_closure_iff_nhdsWithin_neBot.mp (hd x)
  have hh := (g.cont (view a x) (.inl hx)).comp ((view_cont a).continuousAt (x := x))
  apply tendsto_nhds_unique (hv.continuousAt.continuousWithinAt (s := S) (x := x))
  apply (hh.continuousWithinAt (s := S)).tendsto.congr'
  filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds
    (((view_cont a).fst.continuousAt (x := x)) (g.isOpen.mem_nhds hx))] with y hy hg
  obtain ⟨d,rfl⟩ := hy
  exact (lift_eq g (base (past a) a d) (.inl hg)).symm

private theorem detect (s : ℕ → Limit) :
    ∃ (a : OmegaOne) (q : Space (past a) → Hilbert), Continuous q ∧
      ∀ m n, q (project a (s m)) = q (project a (s n)) → s m = s n := by
  classical
  have he (m n : ℕ) : ∃ f : allStages, (s m).val f = (s n).val f → s m = s n := by
    by_cases h : s m = s n
    · let a := Classical.arbitrary OmegaOne
      exact ⟨⟨_, added a (coord_mem _ _)⟩, fun _ ↦ h⟩
    have : ¬ ∀ f, (s m).val f = (s n).val f := fun hh ↦ h (Subtype.ext (funext hh))
    exact (not_forall.mp this).imp fun f hf h' ↦ (hf h').elim
  choose f hf using he
  choose b hb using fun m n ↦ mem_iUnion.mp (f m n).property
  obtain ⟨c,hc⟩ := OmegaOne.bddAbove_of_countable (countable_range (fun p : ℕ × ℕ ↦ b p.1 p.2))
  obtain ⟨a,ha⟩ := exists_gt c
  let k (m n : ℕ) : past a := ⟨(f m n).val, mem_iUnion₂.mpr
    ⟨b m n, (hc (mem_range_self (m,n))).trans_lt ha, hb m n⟩⟩
  obtain ⟨u,hu⟩ := exists_surjective_nat (ℕ × ℕ)
  refine ⟨a, fun y i ↦ y.val (k (u i).1 (u i).2),
    continuous_pi fun i ↦ (continuous_apply _).comp continuous_subtypeVal, fun m n h ↦ ?_⟩
  obtain ⟨i,hi⟩ := hu (m,n)
  have h' := congrFun h i
  simp only [hi] at h'
  exact hf m n h'

/-- No injective sequence converges in the final continuum. -/
theorem no_sequence : ¬ HasNontrivialConvergentSequence Limit := by
  classical
  rintro ⟨s,x,hin,ht⟩
  have hshift : ∃ N, ∀ n : ℕ, s (n+N) ≠ x := by
    by_cases h : x ∈ range s
    · obtain ⟨i,rfl⟩ := h
      exact ⟨i+1, fun n h ↦ by have := hin h; omega⟩
    exact ⟨0, fun n h' ↦ h ⟨_, h'⟩⟩
  obtain ⟨N,hN⟩ := hshift
  let u (n : ℕ) := s (n+N)
  have hu : Tendsto u atTop (𝓝 x) := ht.comp (tendsto_add_atTop_nat N)
  obtain ⟨a,q,hq,hsep⟩ := detect (fun n ↦ Nat.casesOn n x u)
  let m (y : Limit) := (q (view a y).1, (view a y).2)
  have hm : Continuous m := (hq.comp (view_cont a).fst).prodMk (view_cont a).snd
  let w := m ∘ u
  have hi : Injective w := by
    intro i j h
    exact Nat.add_right_cancel (hin (hsep (i+1) (j+1) (congrArg Prod.fst h)))
  have hn (n) : (w n).1 ≠ (m x).1 := fun h ↦ hN n (hsep (n+1) 0 h)
  obtain ⟨f,hf,h0,he,ho⟩ := alternating w (m x) (hm.continuousAt.tendsto.comp hu) hi hn
  obtain ⟨g,hg,hgood⟩ := make_test q hq (m x) f hf h0
  obtain ⟨v,hv,hvg⟩ := observe a g
  have hvu (n : ℕ) : v (u n) = f (w n) := by
    rw [hvg _ (hgood _ (hn n)), hg]
    rfl
  have he' : StrictMono (fun n : ℕ ↦ 2*n) := by intro i j hij; dsimp only; omega
  have ho' : StrictMono (fun n : ℕ ↦ 2*n+1) := by intro i j hij; dsimp only; omega
  have hvt := hv.continuousAt.tendsto.comp hu
  have hve : v x = 0 := tendsto_nhds_unique (hvt.comp he'.tendsto_atTop)
    (tendsto_const_nhds.congr (fun n ↦ ((hvu _).trans (he n)).symm))
  have hvo : v x = 1 := tendsto_nhds_unique (hvt.comp ho'.tendsto_atTop)
    (tendsto_const_nhds.congr (fun n ↦ ((hvu _).trans (ho n)).symm))
  exact zero_ne_one (hve.symm.trans hvo)

end TopologyByExample.Oscillation

end

end _Consolidated_003

-- Source: DowkerAlephTwo/Combinatorics.lean
section _Consolidated_004

/-!
# Thin compatibility shim re-exporting `TopologyByExample.Theorems.DowkerAlephTwo.Combinatorics`
-/

end _Consolidated_004

-- Source: DowkerAlephTwo/Topology.lean
section _Consolidated_005

/-!
# Thin compatibility shim re-exporting `TopologyByExample.Theorems.DowkerAlephTwo.Topology`
-/

end _Consolidated_005

-- Source: Kulesza/NotClopenSeparated.lean
section _Consolidated_006

/-!
# Thin compatibility shim re-exporting `TopologyByExample.Spaces.Kulesza.NotClopenSeparated`
-/

end _Consolidated_006

-- Source: MichaelSelection/Necessity.lean
section _Consolidated_007

/-!
# Why a weak-star kernel selector requires separability

Its range must have dense linear span. Otherwise a nonzero functional annihilating the
range can be perturbed by a functional detecting its selected vector. Continuity along
this line contradicts the kernel condition. The countable chain condition of the dual
also bounds the norm density of the image.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Solutions.MichaelSelection

variable {B : Type} [NormedAddCommGroup B] [NormedSpace ℝ B]

/-- The image of every weak-star-to-norm continuous nowhere-zero kernel selector
has dense linear span. -/
theorem dense_span_selector (f : {u : WeakDual ℝ B // u ≠ 0} → B) (hf : Continuous f)
    (hk : ∀ u, f u ≠ 0 ∧ u.val (f u) = 0) : Dense (Submodule.span ℝ (range f) : Set B) := by
  classical
  intro x
  by_contra hx
  let S := (Submodule.span ℝ (range f)).topologicalClosure
  have : IsClosed (S : Set B) := isClosed_closure
  have hx' : S.mkQL x ≠ 0 := by
    change Submodule.Quotient.mk x ≠ (0 : B ⧸ S)
    exact fun he ↦ hx ((Submodule.Quotient.mk_eq_zero S).mp he)
  obtain ⟨l,hl⟩ := SeparatingDual.exists_ne_zero (R := ℝ) hx'
  let u : WeakDual ℝ B := StrongDual.toWeakDual (l.comp S.mkQL)
  have hux : u ≠ 0 := fun e ↦ hl (DFunLike.congr_fun e x)
  have kills (p : {u : WeakDual ℝ B // u ≠ 0}) : u (f p) = 0 := by
    change l (Submodule.Quotient.mk (f p) : B ⧸ S) = 0
    rw [(Submodule.Quotient.mk_eq_zero S).mpr
      (subset_closure (Submodule.subset_span (mem_range_self p))),map_zero]
  let u₀ : {u : WeakDual ℝ B // u ≠ 0} := ⟨u,hux⟩
  obtain ⟨v,hv⟩ := SeparatingDual.exists_ne_zero (R := ℝ) (hk u₀).1
  let line (t : ℝ) : WeakDual ℝ B := u + t • v.toWeakDual
  have hn (t : ℝ) : line t ≠ 0 := by
    by_cases h : t = 0
    · subst t
      simpa [line] using hux
    · intro e
      have he := DFunLike.congr_fun e (f u₀)
      change u (f u₀) + t * v (f u₀) = 0 at he
      rw [kills,zero_add] at he
      exact hv ((mul_eq_zero.mp he).resolve_left h)
  let path (t : ℝ) : {u : WeakDual ℝ B // u ≠ 0} := ⟨line t,hn t⟩
  have hc : Continuous path := (continuous_const.add
    (continuous_id.smul continuous_const)).subtype_mk _
  have iszero (t : ℝ) (ht : t ≠ 0) : v (f (path t)) = 0 := by
    have e := (hk (path t)).2
    change u (f (path t)) + t * v (f (path t)) = 0 at e
    rw [kills,zero_add] at e
    exact (mul_eq_zero.mp e).resolve_left ht
  have e : v (f (path 0)) = 0 :=
    (isClosed_eq (v.continuous.comp (hf.comp hc)) continuous_const).closure_subset_iff.mpr
      (show ({0}ᶜ : Set ℝ) ⊆ {t | v (f (path t)) = 0} from fun t ht ↦ iszero t ht)
      (by simp only [closure_compl, interior_singleton, compl_empty, mem_univ])
  have e0 : path 0 = u₀ := Subtype.ext (by simp only [zero_smul, add_zero, line, path, u₀])
  exact hv (e0 ▸ e)

/-- Under the countable chain condition on the weak-star dual, a selector forces
the original real normed space to be separable. -/
theorem separable_of_selector_of_ccc
    (hc : ∀ S : Set (Set (WeakDual ℝ B)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) (f : {u : WeakDual ℝ B // u ≠ 0} → B) (hf : Continuous f)
    (hk : ∀ u, f u ≠ 0 ∧ u.val (f u) = 0) : SeparableSpace B := by
  have h1 := ccc_of_isOpenEmbedding
    (isOpen_compl_singleton (x := (0 : WeakDual ℝ B))).isOpenEmbedding_subtypeVal hc
  have h2 := ccc_of_continuous_surjective
    (hf.subtype_mk _) (rangeFactorization_surjective (f := f)) h1
  have : SigmaLocallyFiniteBase (range f) := sigmaLocallyFiniteBase_of_metrizableSpace
  have : SecondCountableTopology (range f) :=
    secondCountableTopology_of_sigmaLocallyFiniteBase_of_ccc h2
  have hs : IsSeparable (range f) := IsSeparable.of_subtype _
  have hd := dense_span_selector f hf hk
  exact isSeparable_univ_iff.mp (hd.closure_eq ▸ (hs.span (R := ℝ)).closure)

end TopologyByExample.OpenProblems.Solutions.MichaelSelection

end

end _Consolidated_007

-- Source: ScottBridge.lean
section _Consolidated_008

/-!
# Thin compatibility shim re-exporting `TopologyByExample.Theorems.ScottBridge`
-/

end _Consolidated_008

-- Source: Shani/Reflection.lean
section _Consolidated_009

/-!
# Simultaneous extension of the lower traces of a finite tuple

This generalizes the single-column closing-off argument in
`MooreLSpace.Oscillation` by Lucas Wiman for use with Theorem 13 of Assaf Shani,
*On Moore's partition*. The same finite trace is appended to every column.

The original single-column formalization was written by Claude (Anthropic) under
the direction of Lucas Wiman. Codex (OpenAI) adapted that proof for tuples and
wrote this file under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Order TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.OpenProblems.Solutions.Shani

variable {k l : ℕ}

/-- A finite ordered list of countable ordinals represented by its coordinate function. -/
abbrev Tup (k : ℕ) := Fin k → Ω

/-- Coordinatewise lower bounds. -/
def Above (δ : Ω) (v : Tup k) : Prop := ∀ i, δ ≤ v i

/-- In both extension steps every right column appends precisely the same final block. -/
def Extension (e : Ω → Ω → ℕ) (L : Ω → Ω → Finset Ω) (R : ℕ → ℕ → Prop)
    (δ : Ω) (a a' : Tup k) (b b' : Tup l) : Prop :=
  ∃ P : Finset Ω, P.Nonempty ∧ ∀ j,
    (∀ i, AgreeUpTo e L δ (b j) (a i) (a' i)) ∧
    AgreeUpTo e L δ (b j) (b j) (b' j) ∧
    (∀ x ∈ L δ (b j), ∀ y ∈ P, x < y) ∧
    L δ (b' j) = L δ (b j) ∪ P ∧ ∀ ξ ∈ P, ∀ i, R (e (a' i) ξ) (e (b' j) ξ)

/-- A synchronized extension of the two input tuples. -/
def Step (e : Ω → Ω → ℕ) (L : Ω → Ω → Finset Ω) (A : Set (Tup k)) (B : Set (Tup l))
    (R : ℕ → ℕ → Prop) (δ : Ω) : Prop :=
  ∀ a ∈ A, Above δ a → ∀ b ∈ B, Above δ b →
  ∃ a' ∈ A, Above δ a' ∧ ∃ b' ∈ B, Above δ b' ∧ Extension e L R δ a a' b b'

variable (e : Ω → Ω → ℕ) (L : Ω → Ω → Finset Ω) (A : Set (Tup k)) (B : Set (Tup l))

private abbrev Params (k l : ℕ) := Ω × Ω × (Fin k → Ω → ℕ) × (Fin l → Ω → ℕ) × (Fin l → Finset Ω)

private def Valid (p : Params k l) : Prop :=
  (∀ i, p.2.2.1 i ∈ range (restr e p.1)) ∧
  (∀ j, p.2.2.2.1 j ∈ range (restr e p.1)) ∧
  (∀ j, ∀ x ∈ p.2.2.2.2 j, x < p.1)

private theorem reflParams (he : CoherentFTO e) (D : Params k l → Set Ω) :
    ∃ F : Ω → Set Ω, (∀ ν, (F ν).Countable) ∧
      ∀ δ, ClosedUnder F δ → ∀ p, Valid e p → max p.1 p.2.1 < δ → δ ∈ D p → ¬BddAbove (D p) := by
  have hct (ν : Ω) : {p : Params k l | Valid e p ∧ max p.1 p.2.1 ≤ ν}.Countable := by
    refine ((OmegaOne.countable_Iic ν).biUnion fun θ _ ↦
      (countable_singleton θ).prod ((OmegaOne.countable_Iic ν).prod
        ((countable_pi fun _ ↦ countable_range_restr he θ).prod
         ((countable_pi fun _ ↦ countable_range_restr he θ).prod
           (countable_pi fun _ ↦ countable_finset_lt θ))))).mono ?_
    rintro ⟨θ, γ, f, g, s⟩ ⟨⟨hf, hg, hs⟩, h⟩
    exact mem_biUnion (x := θ) (max_le_iff.mp h).1 ⟨rfl, (max_le_iff.mp h).2, hf, hg, hs⟩
  obtain ⟨F, hF, h⟩ := reflect_unbounded (P := {p : Params k l // Valid e p})
    (fun p ↦ max p.val.1 p.val.2.1)
    (fun ν ↦ ((hct ν).preimage Subtype.val_injective).mono
      fun q hq ↦ show Valid e q.val ∧ max q.val.1 q.val.2.1 ≤ ν from ⟨q.property, hq⟩)
    (fun p ↦ D p.val)
  exact ⟨F, hF, fun δ hδ p hp ↦ h δ hδ ⟨p,hp⟩⟩

/-- The equality extension step of Moore's argument for any number of columns. -/
theorem exists_step_eq (he : CoherentFTO e) (hL : LowerTraceAxioms L) :
    ∃ F : Ω → Set Ω, (∀ ν, (F ν).Countable) ∧
      ∀ δ, IsSuccLimit δ → ClosedUnder F δ → Step e L A B Eq δ := by
  obtain ⟨F, hF, h⟩ := reflParams e he (k := k) (l := l) fun p ↦
    {δ' | ∃ a' ∈ A, Above δ' a' ∧ ∃ b' ∈ B, Above δ' b' ∧
      (∀ i, restr e p.1 (a' i) = p.2.2.1 i) ∧ (∀ j, restr e p.1 (b' j) = p.2.2.2.1 j) ∧
      (∀ j, L δ' (b' j) = p.2.2.2.2 j) ∧ (∀ ξ, p.2.1 < ξ → ξ < δ' → ∀ x ∈ L ξ δ', p.1 < x) ∧
      ∀ i j ξ, p.1 < ξ → ξ < δ' → e (a' i) ξ = e (b' j) ξ}
  refine ⟨F, hF, fun δ hδ hcl a ha haδ b hb hbδ ↦ ?_⟩
  obtain ⟨θ, hθ, hθ'⟩ := exists_gt_of_finite hδ
    (S := (⋃ i, {ξ | ξ < δ ∧ e (a i) ξ ≠ e δ ξ}) ∪
      (⋃ j, {ξ | ξ < δ ∧ e (b j) ξ ≠ e δ ξ}) ∪ ⋃ j, ↑(L δ (b j)))
    (((finite_iUnion fun i ↦ he.finite_ne' (haδ i)).union
      (finite_iUnion fun j ↦ he.finite_ne' (hbδ j))).union
      (finite_iUnion fun j ↦ (L δ (b j)).finite_toSet))
    (by
      rintro x ((hx | hx) | hx)
      · obtain ⟨i, hi⟩ := mem_iUnion.1 hx; exact hi.1
      · obtain ⟨j, hj⟩ := mem_iUnion.1 hx; exact hj.1
      · obtain ⟨j, hj⟩ := mem_iUnion.1 hx; exact hL.lt_of_mem hδ.bot_lt hj)
  have hbnd : ∀ j, ∀ x ∈ L δ (b j), x < θ := fun j x hx ↦ hθ' x (.inr (mem_iUnion.2 ⟨j,hx⟩))
  have hag : ∀ i j ξ, θ < ξ → ξ < δ → e (a i) ξ = e (b j) ξ := by
    intro i j ξ hlo hhi
    have ha' : e (a i) ξ = e δ ξ := by
      by_contra hne
      exact lt_asymm hlo (hθ' ξ (.inl (.inl (mem_iUnion.2 ⟨i,hhi,hne⟩))))
    have hb' : e (b j) ξ = e δ ξ := by
      by_contra hne
      exact lt_asymm hlo (hθ' ξ (.inl (.inr (mem_iUnion.2 ⟨j,hhi,hne⟩))))
    exact ha'.trans hb'.symm
  obtain ⟨γ,hγ,hlim⟩ := hL.limit δ hδ θ hθ
  let p : Params k l := (θ,γ, fun i ↦ restr e θ (a i), fun j ↦ restr e θ (b j),fun j ↦ L δ (b j))
  have hunb := h δ hcl p ⟨fun _ ↦ ⟨_,rfl⟩,fun _ ↦ ⟨_,rfl⟩,hbnd⟩ (max_lt hθ hγ)
    ⟨a,ha,haδ,b,hb,hbδ,fun _ ↦ rfl,fun _ ↦ rfl,fun _ ↦ rfl,hlim,hag⟩
  obtain ⟨δ', ⟨a',ha',haa,b',hb',hbb,hra,hrb,hLb,hlim',hag'⟩, hlt⟩ :=
    not_bddAbove_iff.1 hunb δ
  have hP : ∀ x ∈ L δ δ', θ < x ∧ x < δ := fun x hx ↦
    ⟨hlim' δ hγ hlt x hx,hL.lt_of_mem hδ.bot_lt hx⟩
  refine ⟨a',ha',fun i ↦ hlt.le.trans (haa i),b',hb',fun j ↦ hlt.le.trans (hbb j),
    L δ δ', hL.nonempty δ δ' hδ.bot_lt hlt,fun j ↦ ?_⟩
  have hsep : ∀ x ∈ L δ (b j), ∀ y ∈ L δ δ', x < y :=
    fun x hx y hy ↦ (hbnd j x hx).trans (hP y hy).1
  refine ⟨fun i ξ ⟨x,hx,hx'⟩ ↦ eq_of_restr_eq (hra i) (hx'.trans_lt (hbnd j x hx)),
    fun ξ ⟨x,hx,hx'⟩ ↦ eq_of_restr_eq (hrb j) (hx'.trans_lt (hbnd j x hx)),hsep,?_,
    fun ξ hξ i ↦ hag' i j ξ (hP ξ hξ).1 ((hP ξ hξ).2.trans hlt)⟩
  have ht : L δ' (b' j) = L δ (b j) := hLb j
  rw [hL.concat δ δ' _ hlt.le (hbb j) (ht ▸ hsep),Finset.union_comm,ht]

/-- The strict extension step. A limit of closure points allows all coordinates
on the left to dominate all coordinates on the right along the appended trace. -/
theorem exists_step_gt (he : CoherentFTO e) (hL : LowerTraceAxioms L) :
    ∃ F : Ω → Set Ω, (∀ ν, (F ν).Countable) ∧
      ∀ δ, IsSuccLimit δ → ClosedUnder F δ →
        (∀ β < δ, ∃ δ', β < δ' ∧ δ' < δ ∧ IsSuccLimit δ' ∧ ClosedUnder F δ') →
        Step e L A B (· > ·) δ := by
  obtain ⟨F₁, hF₁, h₁⟩ := reflect_unbounded_param he (k := k) fun p ↦
    {δ' | ∃ a₁ ∈ A, (∀ i, δ' ≤ a₁ i) ∧ (∀ i, restr e p.1 (a₁ i) = p.2.2.2.1 i) ∧
      ∀ i ξ, p.1 ≤ ξ → ξ < δ' → p.2.2.1 < e (a₁ i) ξ}
  -- The next reflection concerns the entire tuple.
  obtain ⟨F₂,hF₂,h₂⟩ := reflParams e he (k := 0) (l := l) fun p ↦
    {δ' | ∃ b' ∈ B, Above δ' b' ∧ (∀ j, restr e p.1 (b' j) = p.2.2.2.1 j) ∧
      (∀ j, L δ' (b' j) = p.2.2.2.2 j) ∧ ∀ ξ, p.2.1 < ξ → ξ < δ' → ∀ x ∈ L ξ δ', p.1 < x}
  -- Moore's Claim 4.3: every limit `ν` closed under `F₁` has the property `E(ν)`
  have hE : ∀ ν, IsSuccLimit ν → ClosedUnder F₁ ν → ∀ a₀ ∈ A, (∀ i, ν ≤ a₀ i) →
      ∀ ν₀ < ν, ∀ ε n, ∃ a₁ ∈ A, (∀ i, ε ≤ a₁ i) ∧
        (∀ i ξ, ξ < ν₀ → e (a₁ i) ξ = e (a₀ i) ξ) ∧ ∀ i ξ, ν ≤ ξ → ξ < ε → n < e (a₁ i) ξ := by
    intro ν hν hcl a₀ ha₀ ha₀ν ν₀ hν₀ ε n
    obtain ⟨ν₁, hν₁ν, hν₁⟩ := exists_gt_of_finite hν
      (S := insert ν₀ (⋃ i, {ξ | ξ < ν ∧ e (a₀ i) ξ ≤ n}))
      ((finite_iUnion fun i ↦ (he.finite_le (a₀ i) n).subset (t := {ξ | ξ < ν ∧ e (a₀ i) ξ ≤ n})
        fun ξ hξ ↦ ⟨hξ.1.trans_le (ha₀ν i), hξ.2⟩).insert ν₀)
      (by
        rintro x (rfl | hx)
        · exact hν₀
        · obtain ⟨i, hi⟩ := mem_iUnion.1 hx
          exact hi.1)
    have hν₀₁ : ν₀ < ν₁ := hν₁ ν₀ (mem_insert _ _)
    set p : Param k := (ν₁, ⊥, n, fun i ↦ restr e ν₁ (a₀ i), restr e ν₁ ν₁, ∅)
    have hp : ParamValid e p :=
      ⟨fun i ↦ restr_mem_range e ν₁ (a₀ i), restr_mem_range e ν₁ ν₁, by simp [p]⟩
    have hunb := h₁ ν hcl p hp (max_lt hν₁ν hν.bot_lt)
      ⟨a₀, ha₀, ha₀ν, fun i ↦ rfl, fun i ξ h1 h2 ↦ by
        by_contra hle
        exact absurd h1 (not_le.2 (hν₁ ξ (mem_insert_of_mem _
          (mem_iUnion.2 ⟨i, h2, not_lt.1 hle⟩))))⟩
    obtain ⟨δ', ⟨a₁, ha₁, ha₁δ', hra₁, hgt⟩, hεδ'⟩ := not_bddAbove_iff.1 hunb ε
    exact ⟨a₁, ha₁, fun i ↦ hεδ'.le.trans (ha₁δ' i),
      fun i ξ hξ ↦ eq_of_restr_eq (hra₁ i) (hξ.trans hν₀₁),
      fun i ξ h1 h2 ↦ hgt i ξ (hν₁ν.le.trans h1) (h2.trans hεδ')⟩
  -- The next reflection concerns the entire tuple.
  refine ⟨F₁ ⊔ F₂, fun ν ↦ (hF₁ ν).union (hF₂ ν), fun δ hδ hcl hcof a ha haδ b hb hbδ ↦ ?_⟩
  obtain ⟨β₀,hβδ,hβ⟩ := exists_gt_of_finite hδ (S := ⋃ j, ↑(L δ (b j)))
    (finite_iUnion fun j ↦ (L δ (b j)).finite_toSet)
    (fun x hx ↦ by obtain ⟨j,hj⟩ := mem_iUnion.1 hx; exact hL.lt_of_mem hδ.bot_lt hj)
  obtain ⟨θ,hβθ,hθ,hθlim,hθcl⟩ := hcof β₀ hβδ
  obtain ⟨γ,hγ,hlim⟩ := hL.limit δ hδ θ hθ
  have hbnd : ∀ j, ∀ x ∈ L δ (b j), x < β₀ := fun j x hx ↦ hβ x (mem_iUnion.2 ⟨j,hx⟩)
  let p : Params 0 l := (θ,γ,fun _ ↦ restr e θ θ,fun j ↦ restr e θ (b j),fun j ↦ L δ (b j))
  have hunb := h₂ δ (closedUnder_union.1 hcl).2 p
    ⟨fun _ ↦ ⟨_,rfl⟩,fun _ ↦ ⟨_,rfl⟩,fun j x hx ↦ (hbnd j x hx).trans hβθ⟩ (max_lt hθ hγ)
    ⟨b,hb,hbδ,fun _ ↦ rfl,fun _ ↦ rfl,hlim⟩
  obtain ⟨δ',⟨b',hb',hbb,hrb,hLb,hlim'⟩,hlt⟩ := not_bddAbove_iff.1 hunb δ
  have hP : ∀ x ∈ L δ δ', θ < x ∧ x < δ := fun x hx ↦
    ⟨hlim' δ hγ hlt x hx,hL.lt_of_mem hδ.bot_lt hx⟩
  obtain ⟨a',ha',haa,hra,hgt⟩ := hE θ hθlim (closedUnder_union.1 hθcl).1 a ha
    (fun i ↦ hθ.le.trans (haδ i)) β₀ hβθ δ (Finset.univ.sup fun j ↦ (L δ δ').sup (e (b' j)))
  refine ⟨a',ha',haa,b',hb',fun j ↦ hlt.le.trans (hbb j),
    L δ δ', hL.nonempty δ δ' hδ.bot_lt hlt,fun j ↦ ?_⟩
  have hsep : ∀ x ∈ L δ (b j), ∀ y ∈ L δ δ', x < y :=
    fun x hx y hy ↦ ((hbnd j x hx).trans hβθ).trans (hP y hy).1
  refine ⟨fun i ξ ⟨x,hx,hx'⟩ ↦ hra i ξ (hx'.trans_lt (hbnd j x hx)),
    fun ξ ⟨x,hx,hx'⟩ ↦ eq_of_restr_eq (hrb j) ((hx'.trans_lt (hbnd j x hx)).trans hβθ),
    hsep,?_,fun ξ hξ i ↦ ?_⟩
  · have ht : L δ' (b' j) = L δ (b j) := hLb j
    rw [hL.concat δ δ' _ hlt.le (hbb j) (ht ▸ hsep),Finset.union_comm,ht]
  · exact (Finset.le_sup (f := e (b' j)) hξ).trans_lt
      ((Finset.le_sup (f := fun j ↦ (L δ δ').sup (e (b' j))) (Finset.mem_univ j)).trans_lt
        (hgt i ξ (hP ξ hξ).1.le (hP ξ hξ).2))

end TopologyByExample.OpenProblems.Solutions.Shani

end

end _Consolidated_009

-- Source: TbeOp0080/Pseudobase.lean
section _Consolidated_010

/-!
# Thin compatibility shim re-exporting `TopologyByExample.Theorems.DeLaVega.Pseudobase`
-/

end _Consolidated_010

-- Source: TbeOp0276/MultiRecursion.lean
section _Consolidated_011

/-!
# A continuum-length recursion for several filters at once

This generalises the library's continuum-length linked-family recursion
(`TopologyByExample.Theorems.LinkedFilterRecursion`) from one filter to a finite family of filters
`F : Fin n → Filter α` sharing one linked matrix and one pool of columns. A *requirement* is an
arbitrary datum; the programme supplies a monotone predicate saying when a family of filters has
handled a requirement, together with a step lemma: any family that is independent on a nonempty set
`K` of columns can be strengthened, coordinatewise, so as to handle a given requirement while
remaining independent on `K` minus finitely many columns. Each proper initial segment of the
recursion consumes fewer than continuum many columns, so the recursion runs through all continuum
many stages without any regularity assumption on the continuum.

The structure of the recursion, and the proofs, are adapted from the single-filter version in
`TopologyByExample.Theorems.LinkedFilterRecursion` (a file written by Codex, OpenAI's AI model,
under the direction of David R. MacIver) and follow it closely.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section
open Set Filter Cardinal
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0276

open TopologyByExample.LinkedFilters

/-- The data retained after one stage of the multi-filter recursion. -/
structure MultiStage (n : ℕ) (ι α : Type) where
  /-- The filters after resolving this stage's requirement. -/
  filter : Fin n → Filter α
  /-- The finitely many columns consumed at this stage. -/
  spent : Finset ι

/-- The matrix, initial filter, requirements and step lemma of a multi-filter recursion. -/
structure MultiProgramme (n : ℕ) (ι α R : Type) where
  /-- The linked matrix. -/
  matrix : ι → ι → ℕ → Set α
  /-- The starting filter of every coordinate. -/
  initial : Filter α
  /-- All columns are initially independent. -/
  independent : Independent matrix initial univ
  /-- There are continuum many available columns. -/
  cardinal : #ι = 𝔠
  /-- The requirement assigned to each stage. -/
  requirement : Stage → R
  /-- When a family of filters has handled a requirement. -/
  handled : R → (Fin n → Filter α) → Prop
  /-- Handling survives strengthening every coordinate. -/
  handled_mono : ∀ r F G, handled r F → (∀ k, G k ≤ F k) → handled r G
  /-- Each requirement can be handled at the cost of finitely many columns. -/
  step : ∀ (r : R) (F : Fin n → Filter α) (K : Set ι), (∀ k, Independent matrix (F k) K) →
    K.Nonempty → ∃ G : Fin n → Filter α, ∃ D : Finset ι, (∀ k, G k ≤ F k) ∧ (D : Set ι) ⊆ K ∧
      (∀ k, Independent matrix (G k) (K \ D)) ∧ handled r G

variable {n : ℕ} {ι α R : Type}

/-- The columns consumed strictly before the current stage. -/
def multiUsedBefore {a : Stage} (old : Iio a → MultiStage n ι α) : Set ι :=
  ⋃ b : Iio a, ((old b).spent : Set ι)

/-- Finitely many columns per earlier stage cannot exhaust continuum many columns. -/
theorem multi_available_nonempty (hι : #ι = 𝔠) {a : Stage} (old : Iio a → MultiStage n ι α) :
    (multiUsedBefore old)ᶜ.Nonempty := by
  have hb : #(multiUsedBefore old) ≤ #(Iio a) * ℵ₀ :=
    (mk_iUnion_le (fun b : Iio a ↦ ((old b).spent : Set ι))).trans
      (by gcongr; exact ciSup_le' fun _ ↦ mk_le_aleph0)
  have hsmall : #(multiUsedBefore old) < 𝔠 := hb.trans_lt
    (mul_lt_of_lt aleph0_le_continuum (BernsteinRecursion.cardinal_initial a)
      aleph0_lt_continuum)
  obtain ⟨x, _, hx⟩ := BernsteinRecursion.exists_outside
    (C := (univ : Set ι)) (by simpa only [mk_univ] using hι) hsmall
  exact ⟨x, hx⟩

/-- The invariants needed from an earlier history. -/
structure MultiGoodHistory (p : MultiProgramme n ι α R) {a : Stage}
    (old : Iio a → MultiStage n ι α) : Prop where
  /-- Every earlier filter extends the initial filter. -/
  extends_initial : ∀ b k, (old b).filter k ≤ p.initial
  /-- Later filters extend earlier filters. -/
  antitone : ∀ b c, b ≤ c → ∀ k, (old c).filter k ≤ (old b).filter k
  /-- Every earlier filter supports all columns still available now. -/
  independent : ∀ b k, Independent p.matrix ((old b).filter k) (multiUsedBefore old)ᶜ

/-- The filter generated, in one coordinate, by the initial filter and the earlier chain. -/
def multiPastFilter (p : MultiProgramme n ι α R) {a : Stage} (old : Iio a → MultiStage n ι α)
    (k : Fin n) : Filter α :=
  ⨅ b : Option (Iio a), b.elim p.initial (fun b ↦ (old b).filter k)

/-- In each coordinate the earlier filters and the initial filter form a directed family. -/
theorem MultiGoodHistory.directed {p : MultiProgramme n ι α R} {a : Stage}
    {old : Iio a → MultiStage n ι α} (h : MultiGoodHistory p old) (k : Fin n) :
    Directed (· ≥ ·) (fun b : Option (Iio a) ↦
      b.elim p.initial (fun b ↦ (old b).filter k)) := by
  intro b c
  cases b with
  | none =>
    cases c with
    | none => exact ⟨none, le_rfl, le_rfl⟩
    | some c => exact ⟨some c, h.extends_initial c k, le_rfl⟩
  | some b =>
    cases c with
    | none => exact ⟨some b, le_rfl, h.extends_initial b k⟩
    | some c =>
      rcases le_total b c with hbc | hcb
      · exact ⟨some c, h.antitone b c hbc k, le_rfl⟩
      · exact ⟨some b, le_rfl, h.antitone c b hcb k⟩

/-- The filters at the start of a stage support every unconsumed column. -/
theorem MultiGoodHistory.past_independent {p : MultiProgramme n ι α R} {a : Stage}
    {old : Iio a → MultiStage n ι α} (h : MultiGoodHistory p old) (k : Fin n) :
    Independent p.matrix (multiPastFilter p old k) (multiUsedBefore old)ᶜ := by
  apply Independent.iInf _ (h.directed k)
  intro b
  cases b with
  | none => exact p.independent.restrict (subset_univ _)
  | some b => exact h.independent b k

/-- The guarantees supplied by one completed stage. -/
structure MultiStepProperty (p : MultiProgramme n ι α R) (a : Stage)
    (old : Iio a → MultiStage n ι α) (d : MultiStage n ι α) : Prop where
  /-- The new filters extend the initial one. -/
  extends_initial : ∀ k, d.filter k ≤ p.initial
  /-- The new filters extend every earlier filter. -/
  extends_past : ∀ b k, d.filter k ≤ (old b).filter k
  /-- All remaining columns are independent. -/
  independent : ∀ k, Independent p.matrix (d.filter k) (multiUsedBefore old ∪ d.spent)ᶜ
  /-- The current requirement has been resolved. -/
  handled : p.handled (p.requirement a) d.filter

/-- A valid earlier history can always be extended through its next requirement. -/
theorem MultiProgramme.exists_step (p : MultiProgramme n ι α R) (a : Stage)
    (old : Iio a → MultiStage n ι α) (h : MultiGoodHistory p old) :
    ∃ d : MultiStage n ι α, MultiStepProperty p a old d := by
  obtain ⟨G, D, hGF, _, hG, hU⟩ := p.step (p.requirement a) (multiPastFilter p old)
    _ h.past_independent (multi_available_nonempty p.cardinal old)
  refine ⟨⟨G, D⟩, ⟨fun k ↦ (hGF k).trans (iInf_le _ none),
    fun b k ↦ (hGF k).trans (iInf_le _ (some b)), fun k ↦ ?_, hU⟩⟩
  simpa only [sdiff_eq, compl_union] using hG k

/-- One recursion step; the fallback is unused on the constructed valid history. -/
def MultiProgramme.stepData (p : MultiProgramme n ι α R) (a : Stage)
    (old : Iio a → MultiStage n ι α) : MultiStage n ι α := by
  classical
  exact if h : MultiGoodHistory p old then (p.exists_step a old h).choose
    else ⟨fun _ ↦ p.initial, ∅⟩

/-- A valid input history receives the promised extension. -/
theorem MultiProgramme.stepData_spec (p : MultiProgramme n ι α R) (a : Stage)
    (old : Iio a → MultiStage n ι α) (h : MultiGoodHistory p old) :
    MultiStepProperty p a old (p.stepData a old) := by
  simpa only [MultiProgramme.stepData, dite_eq_left h] using (p.exists_step a old h).choose_spec

/-- The actual continuum-length sequence of filter extensions. -/
def MultiProgramme.stages (p : MultiProgramme n ι α R) : Stage → MultiStage n ι α :=
  wellFounded_lt.fix fun a old ↦ p.stepData a (fun b : Iio a ↦ old b b.property)

/-- The recursion equation at one stage. -/
theorem MultiProgramme.stages_eq (p : MultiProgramme n ι α R) (a : Stage) :
    p.stages a = p.stepData a (fun b : Iio a ↦ p.stages b) := by
  rw [MultiProgramme.stages, WellFounded.fix_eq]

/-- Every stage satisfies its extension, independence and requirement invariants. -/
theorem MultiProgramme.stages_spec (p : MultiProgramme n ι α R) (a : Stage) :
    MultiStepProperty p a (fun b : Iio a ↦ p.stages b) (p.stages a) := by
  induction a using (wellFounded_lt : WellFounded ((· < ·) : Stage → Stage → Prop)).induction with
  | h a ih =>
    have hh : MultiGoodHistory p (fun b : Iio a ↦ p.stages b) := by
      constructor
      · intro b
        exact (ih b b.property).extends_initial
      · intro b c hbc k
        rcases lt_or_eq_of_le hbc with hbc | rfl
        · exact (ih c c.property).extends_past ⟨b, hbc⟩ k
        · exact le_rfl
      · intro b k
        apply ((ih b b.property).independent k).restrict
        intro x hx hbad
        rcases hbad with hbad | hbad
        · obtain ⟨c, hc⟩ := mem_iUnion.mp hbad
          have hca : (c.val : Stage) < a :=
            lt_trans (show (c.val : Stage) < b.val from c.property) b.property
          exact hx (mem_iUnion.mpr ⟨⟨c, hca⟩, hc⟩)
        · exact hx (mem_iUnion.mpr ⟨b, hbad⟩)
    rw [p.stages_eq a]
    exact p.stepData_spec a _ hh

/-- In each coordinate the filters form an antitone sequence. -/
theorem MultiProgramme.stages_antitone (p : MultiProgramme n ι α R) (k : Fin n) :
    Antitone (fun a ↦ (p.stages a).filter k) := by
  intro a b hab
  rcases lt_or_eq_of_le hab with hab | rfl
  · exact (p.stages_spec b).extends_past ⟨a, hab⟩ k
  · exact le_rfl

/-- The final filters are generated by all stages. -/
def MultiProgramme.result (p : MultiProgramme n ι α R) (k : Fin n) : Filter α :=
  ⨅ a, (p.stages a).filter k

/-- Each final filter is proper. -/
theorem MultiProgramme.result_neBot (p : MultiProgramme n ι α R) (k : Fin n) :
    NeBot (p.result k) := by
  apply iInf_neBot_of_directed' (p.stages_antitone k).directed_ge
  intro a
  exact ((p.stages_spec a).independent k).neBot

/-- Each final filter extends the initial filter. -/
theorem MultiProgramme.result_le_initial (p : MultiProgramme n ι α R) (k : Fin n) :
    p.result k ≤ p.initial :=
  (iInf_le _ (Classical.arbitrary Stage)).trans ((p.stages_spec _).extends_initial k)

/-- Every scheduled requirement is handled by the final filters. -/
theorem MultiProgramme.result_handles (p : MultiProgramme n ι α R) (a : Stage) :
    p.handled (p.requirement a) p.result :=
  p.handled_mono _ _ _ (p.stages_spec a).handled fun k ↦ iInf_le (fun a ↦ (p.stages a).filter k) a

end TopologyByExample.OpenProblems.Solutions.TbeOp0276

end

end _Consolidated_011

-- Source: TbeOp0898/Metrizable.lean
section _Consolidated_012

/-!
# Nontrivial compact abelian groups have nontrivial metrizable closed subgroups

`exists_closed_firstCountable_subgroup`: a nontrivial compact Hausdorff abelian group `A`
contains a nontrivial closed subgroup that is first countable (indeed metrizable).

The proof uses that continuous characters separate the points of compact Hausdorff abelian
groups (`compactAbelianCharsSeparate`). Let `Γ` be the group of continuous characters and
`χ₀ ∈ Γ` nontrivial. A homomorphism `ρ : Γ → ℚ/ℤ` with `ρ χ₀ ≠ 0` exists because `ℚ/ℤ` is an
injective abelian group. Let `C` be the common kernel of the characters in `ker ρ`.

* `C` is metrizable: the restriction of a character to `C` depends only on its image under
  `ρ`, so countably many characters separate the points of `C`, and the compact group `C`
  embeds in a countable power of the circle.
* `C` is nontrivial: otherwise the characters in `ker ρ` separate the points of `A`. Then the
  image of `A` in a power of the circle, under `χ₀` together with the characters in `ker ρ`,
  is a closed subgroup avoiding the circle factor of `χ₀`. Separating the points of that
  circle factor from the image by characters of the product shows that some character of the
  product vanishing on the image has exponent `1` on the factor of `χ₀`; this writes `χ₀` as a
  product of characters in `ker ρ`, contradicting `ρ χ₀ ≠ 0`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0898

open CompactAbelian

/-- A point outside a closed subgroup of a compact Hausdorff abelian group is moved by a
continuous character that vanishes on the subgroup. -/
theorem exists_char_of_notMem {P : Type} [CommGroup P] [TopologicalSpace P]
    [IsTopologicalGroup P] [CompactSpace P] (S : Subgroup P) (hS : IsClosed (S : Set P))
    {x : P} (hx : x ∉ S) :
    ∃ ψ : ContinuousMonoidHom P Circle, (∀ s ∈ S, ψ s = 1) ∧ ψ x ≠ 1 := by
  have : IsClosed (S : Set P) := hS
  have hne : (QuotientGroup.mk x : P ⧸ S) ≠ 1 := by
    rwa [Ne, QuotientGroup.eq_one_iff]
  obtain ⟨χ, hχ⟩ := compactAbelianCharsSeparate (P ⧸ S) inferInstance inferInstance
    inferInstance _ hne
  let π : ContinuousMonoidHom P (P ⧸ S) := ⟨QuotientGroup.mk' S, continuous_quot_mk⟩
  refine ⟨χ.comp π, fun s hs => ?_, hχ⟩
  change χ (QuotientGroup.mk s) = 1
  rw [(QuotientGroup.eq_one_iff s).mpr hs, map_one]

/-- If a family of continuous characters of a compact Hausdorff abelian group separates
points, every continuous character is a finite product of powers of members of the family
(stated for a subgroup `M` of the character group). -/
theorem mem_of_separating {A : Type} [CommGroup A] [TopologicalSpace A]
    [CompactSpace A] (M : Subgroup (ContinuousMonoidHom A Circle))
    (hsep : ∀ x : A, (∀ χ ∈ M, χ x = 1) → x = 1) (χ₀ : ContinuousMonoidHom A Circle) :
    χ₀ ∈ M := by
  classical
  let I := Option M
  let c : I → ContinuousMonoidHom A Circle := fun i => i.elim χ₀ Subtype.val
  let c' : I → ContinuousMonoidHom A Circle := fun i => i.elim 1 Subtype.val
  have hc' : ∀ i, c' i ∈ M := fun i => by cases i <;> simp [c', M.one_mem]
  let Φ := piHom c
  let Φ' := piHom c'
  have hΦ : ∀ x, Φ x = Pi.mulSingle none (χ₀ x) * Φ' x := fun x => by
    funext i
    cases i <;> simp [Φ, Φ', c, c']
  let Gr : Subgroup (I → Circle) := (Φ : A →* (I → Circle)).range
  have hGr : IsClosed (Gr : Set (I → Circle)) := by
    have : (Gr : Set (I → Circle)) = Set.range Φ := MonoidHom.coe_range _
    rw [this]
    exact (isCompact_range Φ.continuous).isClosed
  -- exponents on the `none` factor of characters vanishing on `Gr`
  let D : AddSubgroup ℤ :=
    { carrier := {e | ∃ ψ : ContinuousMonoidHom (I → Circle) Circle,
        (∀ g ∈ Gr, ψ g = 1) ∧ ∀ z, ψ (Pi.mulSingle none z) = z ^ e}
      zero_mem' := ⟨1, fun _ _ => rfl, fun _ => by simp⟩
      add_mem' := by
        rintro a b ⟨ψ, h1, h2⟩ ⟨φ, h3, h4⟩
        refine ⟨ψ * φ, fun g hg => ?_, fun z => ?_⟩
        · change ψ g * φ g = 1
          rw [h1 g hg, h3 g hg, one_mul]
        · change ψ _ * φ _ = _
          rw [h2, h4, zpow_add]
      neg_mem' := by
        rintro a ⟨ψ, h1, h2⟩
        refine ⟨ψ⁻¹, fun g hg => ?_, fun z => ?_⟩
        · change (ψ g)⁻¹ = 1
          rw [h1 g hg, inv_one]
        · change (ψ _)⁻¹ = _
          rw [h2, zpow_neg] }
  have hpow : ∀ φ : ContinuousMonoidHom Circle Circle, ∃ n : ℤ, ∀ h,
      φ h = ContinuousMonoidHom.id Circle h ^ n := fun φ => exists_zpow_of_circle_char φ
  -- every character of the product vanishing on `Gr` has an exponent in `D`
  have hD : ∀ ψ : ContinuousMonoidHom (I → Circle) Circle, (∀ g ∈ Gr, ψ g = 1) →
      ∃ e ∈ D, ∀ z, ψ (Pi.mulSingle none z) = z ^ e := by
    intro ψ hψ
    obtain ⟨F, n, hF⟩ := exists_finset_zpow_char_pi (ContinuousMonoidHom.id Circle) hpow ψ
    have key : ∀ z, ψ (Pi.mulSingle none z) = z ^ (if none ∈ F then n none else 0) := by
      intro z
      rw [hF]
      split_ifs with h
      · rw [Finset.prod_eq_single_of_mem none h]
        · simp only [Pi.mulSingle_eq_same, ContinuousMonoidHom.id_toFun]
        · intro b _ hb
          simp only [ne_eq, hb, not_false_eq_true, Pi.mulSingle_eq_of_ne,
              ContinuousMonoidHom.id_toFun, one_zpow]
      · rw [Finset.prod_eq_one]
        · simp only [zpow_ofNat, pow_zero]
        · intro b hb
          have : b ≠ none := fun e => h (e ▸ hb)
          simp only [ne_eq, this, not_false_eq_true, Pi.mulSingle_eq_of_ne,
              ContinuousMonoidHom.id_toFun, one_zpow]
    exact ⟨_, ⟨ψ, hψ, key⟩, key⟩
  -- the exponent `1` occurs
  have h1 : (1 : ℤ) ∈ D := by
    obtain ⟨⟨d, hd⟩, hgen⟩ := (AddSubgroup.isAddCyclic D).exists_generator
    have hDd : ∀ e ∈ D, ∃ k : ℤ, e = k * d := fun e he => by
      obtain ⟨k, hk⟩ := AddSubgroup.mem_zmultiples_iff.mp (hgen ⟨e, he⟩)
      refine ⟨k, ?_⟩
      have := congrArg Subtype.val hk
      simpa only [mul_comm, AddSubgroupClass.coe_zsmul, Int.zsmul_eq_mul] using this.symm
    by_cases hd1 : d.natAbs = 1
    · rcases Int.natAbs_eq_iff.mp hd1 with h | h
      · simpa only [h, Nat.cast_one] using hd
      · have := D.neg_mem hd
        simpa only [h, Nat.cast_one, Int.reduceNeg, neg_neg] using this
    · let p : ℕ := if d = 0 then 2 else d.natAbs
      have hp1 : 1 < p := by
        by_cases h0 : d = 0
        · simp only [h0, ↓reduceIte, Order.lt_two_iff, Std.le_refl, p]
        · simp only [p, h0, ite_false]
          have := Int.natAbs_pos.mpr h0
          omega
      let ζ := circleRootGen p
      have hζ : ζ ≠ 1 := circleRootGen_ne_one hp1
      have hζd : ζ ^ d = 1 := by
        by_cases h0 : d = 0
        · simp only [h0, zpow_ofNat, pow_zero]
        · have hm : ζ ^ p = 1 := (mem_circleRoots).mp (circleRootGen_mem (by omega))
          simp only [p, h0, ite_false] at hm
          rcases Int.natAbs_eq d with h | h
          · rw [h, zpow_natCast]
            exact hm
          · rw [h, zpow_neg, zpow_natCast, hm, inv_one]
      have hnot : Pi.mulSingle none ζ ∉ Gr := by
        rintro ⟨x, hx⟩
        have hx1 : x = 1 := by
          refine hsep x fun χ hχ => ?_
          have := congrFun hx (some ⟨χ, hχ⟩)
          simpa [Φ, c] using this
        have := congrFun hx none
        simp [Φ, c, hx1] at this
        exact hζ this.symm
      obtain ⟨ψ, hψ, hψx⟩ := exists_char_of_notMem Gr hGr hnot
      obtain ⟨e, he, hez⟩ := hD ψ hψ
      obtain ⟨k, rfl⟩ := hDd e he
      apply absurd _ hψx
      rw [hez, mul_comm, zpow_mul, hζd, one_zpow]
  obtain ⟨ψ, hψ, hψz⟩ := h1
  obtain ⟨F, n, hF⟩ := exists_finset_zpow_char_pi (ContinuousMonoidHom.id Circle) hpow ψ
  let P : ContinuousMonoidHom A Circle := ∏ i ∈ F, c' i ^ n i
  have hP : P ∈ M := M.prod_mem fun i _ => M.zpow_mem (hc' i) _
  have hχ₀ : χ₀ = P⁻¹ := by
    ext x
    have h := hψ (Φ x) ⟨x, rfl⟩
    rw [hΦ, map_mul, hψz, zpow_one] at h
    have hPx : ψ (Φ' x) = P x := by
      rw [hF]
      change _ = evalHom x P
      simp only [P, map_prod, map_zpow, evalHom_apply]
      rfl
    rw [hPx] at h
    change (χ₀ x : ℂ) = ((P x)⁻¹ : Circle)
    rw [eq_inv_of_mul_eq_one_left h]
  rw [hχ₀]
  exact M.inv_mem hP

/-- A nontrivial compact Hausdorff abelian group contains a nontrivial closed first-countable
subgroup. -/
theorem exists_closed_firstCountable_subgroup {A : Type} [CommGroup A] [TopologicalSpace A]
    [IsTopologicalGroup A] [CompactSpace A] [T2Space A] {a : A} (ha : a ≠ 1) :
    ∃ C : Subgroup A, IsClosed (C : Set A) ∧ C ≠ ⊥ ∧ FirstCountableTopology C := by
  classical
  let Γ := ContinuousMonoidHom A Circle
  have sep := compactAbelianCharsSeparate A inferInstance inferInstance inferInstance
  obtain ⟨χ₀, hχ₀⟩ := sep a ha
  have hne : Additive.ofMul χ₀ ≠ 0 := fun h => hχ₀ (by
    have : χ₀ = 1 := Additive.ofMul.injective h
    rw [this]; rfl)
  obtain ⟨ρ, hρ⟩ := CharacterModule.exists_character_apply_ne_zero_of_ne_zero hne
  let M : Subgroup Γ :=
    { carrier := {χ | ρ (Additive.ofMul χ) = 0}
      one_mem' := by simp only [mem_ofPred_eq, ofMul_one, map_zero]
      mul_mem' := by
        intro x y hx hy
        simp only [mem_ofPred_eq] at hx hy ⊢
        rw [ofMul_mul, map_add, hx, hy, add_zero]
      inv_mem' := by
        intro x hx
        simp only [mem_ofPred_eq] at hx ⊢
        rw [ofMul_inv, map_neg, hx, neg_zero] }
  let C : Subgroup A :=
    { carrier := {x | ∀ χ ∈ M, χ x = 1}
      one_mem' := fun χ _ => map_one χ
      mul_mem' := fun hx hy χ hχ => by rw [map_mul, hx χ hχ, hy χ hχ, one_mul]
      inv_mem' := fun hx χ hχ => by rw [map_inv, hx χ hχ, inv_one] }
  have hC : IsClosed (C : Set A) := by
    have : (C : Set A) = ⋂ χ ∈ M, {x | χ x = 1} := by ext; simp only [Subgroup.coe_set_mk,
        Submonoid.coe_set_mk, Subsemigroup.coe_set_mk, mem_ofPred_eq, mem_iInter, C]
    rw [this]
    exact isClosed_biInter fun χ _ => isClosed_eq χ.continuous continuous_const
  refine ⟨C, hC, ?_, ?_⟩
  · intro hbot
    apply hρ
    have := mem_of_separating M (fun x hx => by
      have : x ∈ C := hx
      rw [hbot] at this
      exact this) χ₀
    exact this
  · -- countably many characters separate the points of `C`
    let sel : AddCircle (1 : ℚ) → Γ := fun q =>
      if h : ∃ χ : Γ, ρ (Additive.ofMul χ) = q then h.choose else 1
    have hsel : ∀ χ : Γ, ρ (Additive.ofMul (sel (ρ (Additive.ofMul χ)))) =
        ρ (Additive.ofMul χ) := fun χ => by
      have h : ∃ ψ : Γ, ρ (Additive.ofMul ψ) = ρ (Additive.ofMul χ) := ⟨χ, rfl⟩
      simp only [sel, h, ↓reduceDIte]
      exact h.choose_spec
    let f : C → (AddCircle (1 : ℚ) → Circle) := fun x q => sel q x
    have hf : Continuous f := continuous_pi fun q => (sel q).continuous.comp continuous_subtypeVal
    have hinj : Injective f := by
      intro x y hxy
      have hall : ∀ χ : Γ, χ x = χ y := by
        intro χ
        let ψ := sel (ρ (Additive.ofMul χ))
        have hm : χ / ψ ∈ M := by
          change ρ (Additive.ofMul (χ / ψ)) = 0
          rw [ofMul_div, map_sub, hsel, sub_self]
        have e1 := x.property _ hm
        have e2 := y.property _ hm
        have e3 := congrFun hxy (ρ (Additive.ofMul χ))
        change (χ x) / (ψ x) = 1 at e1
        change (χ y) / (ψ y) = 1 at e2
        change ψ x = ψ y at e3
        rw [div_eq_one] at e1 e2
        rw [e1, e2, e3]
      by_contra hne
      have hxy' : (y : A)⁻¹ * x ≠ 1 := by
        intro h
        exact hne (Subtype.ext (inv_mul_eq_one.mp h).symm)
      obtain ⟨χ, hχ⟩ := sep _ hxy'
      apply hχ
      rw [map_mul, map_inv, hall χ, inv_mul_cancel]
    have : CompactSpace C := isCompact_iff_compactSpace.mp hC.isCompact
    have hemb : IsEmbedding f := hf.isClosedEmbedding hinj |>.isEmbedding
    have : TopologicalSpace.MetrizableSpace C := hemb.metrizableSpace
    infer_instance

end TopologyByExample.OpenProblems.Solutions.TbeOp0898

end

end _Consolidated_012

-- Source: TbeOp1778/Scale.lean
section _Consolidated_013

/-!
# Thin compatibility shim re-exporting `TopologyByExample.Spaces.FitzpatrickZhouCdhMetric.Scale`
-/

end _Consolidated_013

-- Source: TbeOp3749/Space.lean
section _Consolidated_014

/-!
# The sine curve with its two extreme limit points

Let `G = {(t, sin t⁻¹) : 0 < t ≤ 1}` be the graph of `sin t⁻¹` over `(0, 1]`. This file defines
the subspace `X = G ∪ {(0, 1), (0, -1)}` of the plane and records its elementary features: every
point has nonnegative first coordinate, the points with first coordinate `0` are exactly the two
added points, and two distinct points with the same first coordinate both lie on the vertical
axis. It also records the two sequences `uₖ = (π / 2 + 2πk)⁻¹` and `vₖ = (3π / 2 + 2πk)⁻¹`, along
which the curve tends to `(0, 1)` and to `(0, -1)` respectively.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Set Topology Real

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3749

/-- The carrier `G ∪ {(0, 1), (0, -1)}` in the plane, `G` the graph of `sin t⁻¹` over `(0, 1]`. -/
noncomputable def carrier : Set (ℝ × ℝ) := insert (0, 1) (insert (0, -1) SineCurves.graph)

/-- The space `G ∪ {(0, 1), (0, -1)}`, a subspace of the plane. -/
abbrev Space : Type := ↥carrier

/-- The added point `(0, 1)`. -/
noncomputable def topPt : Space := ⟨(0, 1), mem_insert _ _⟩

/-- The added point `(0, -1)`. -/
noncomputable def botPt : Space := ⟨(0, -1), mem_insert_of_mem _ (mem_insert _ _)⟩

/-- The two added points are distinct. -/
theorem topPt_ne_botPt : topPt ≠ botPt := by
  intro h
  have := congrArg (fun p : Space ↦ p.val.2) h
  norm_num [topPt, botPt] at this

/-- Every point of the space has nonnegative first coordinate. -/
theorem fst_nonneg (p : Space) : 0 ≤ p.val.1 := by
  obtain ⟨p, hp⟩ := p
  rcases hp with rfl | rfl | hp
  · exact le_rfl
  · exact le_rfl
  · exact (SineCurves.of_mem_graph hp).1.1.le

/-- A point of the space with first coordinate `0` is one of the two added points. -/
theorem eq_top_or_bot_of_fst_eq_zero (p : Space) (h : p.val.1 = 0) : p = topPt ∨ p = botPt := by
  obtain ⟨p, hp⟩ := p
  rcases hp with rfl | rfl | hp
  · exact Or.inl rfl
  · exact Or.inr rfl
  · exact absurd h (SineCurves.of_mem_graph hp).1.1.ne'

/-- A point of the carrier with positive first coordinate lies on the graph. -/
theorem mem_graph_of_pos {p : ℝ × ℝ} (hp : p ∈ carrier) (h : 0 < p.1) : p ∈ SineCurves.graph := by
  rcases hp with rfl | rfl | hp
  · exact absurd h (lt_irrefl 0)
  · exact absurd h (lt_irrefl 0)
  · exact hp

/-- Two points of the space with the same positive first coordinate are equal. -/
theorem eq_of_fst_eq (p q : Space) (h : p.val.1 = q.val.1) (hp : 0 < p.val.1) : p = q := by
  have e1 := (SineCurves.of_mem_graph (mem_graph_of_pos p.property hp)).2
  have e2 := (SineCurves.of_mem_graph (mem_graph_of_pos q.property (h ▸ hp))).2
  exact Subtype.ext (Prod.ext h (by rw [e1, e2, h]))

/-- The point `(t, sin t⁻¹)` of the space, for `0 < t ≤ 1`. -/
noncomputable def pt (t : Ioc (0 : ℝ) 1) : Space :=
  ⟨(t.val, sin t.val⁻¹),
    mem_insert_of_mem _ (mem_insert_of_mem _ (SineCurves.mk_mem_graph t.property))⟩

/-- The map `t ↦ (t, sin t⁻¹)` from `(0, 1]` into the space is continuous. -/
theorem continuous_pt : Continuous pt := by
  refine Continuous.subtype_mk ?_ _
  have h : ContinuousOn (fun x : ℝ ↦ (x, sin x⁻¹)) (Ioc 0 1) :=
    SineCurves.continuousOn_graphMap.mono Ioc_subset_Ioi_self
  exact h.domRestrict

/-- Distinct parameters give distinct points. -/
theorem pt_injective : Function.Injective pt := by
  intro s t h
  exact Subtype.ext (congrArg (fun p : Space ↦ p.val.1) h)

/-- The sequence `uₖ = (π / 2 + 2πk)⁻¹`, along which `sin uₖ⁻¹ = 1`. -/
noncomputable def u (k : ℕ) : ℝ := (π / 2 + k * (2 * π))⁻¹

/-- The sequence `vₖ = (3π / 2 + 2πk)⁻¹`, along which `sin vₖ⁻¹ = -1`. -/
noncomputable def v (k : ℕ) : ℝ := (3 * π / 2 + k * (2 * π))⁻¹

/-- `uₖ ∈ (0, 1]`. -/
theorem u_mem (k : ℕ) : u k ∈ Ioc (0 : ℝ) 1 := by
  have hk : (0 : ℝ) ≤ k := k.cast_nonneg
  have h1 : 1 ≤ π / 2 + k * (2 * π) := by nlinarith [two_le_pi]
  exact ⟨inv_pos.2 (by linarith), inv_le_one_of_one_le₀ h1⟩

/-- `vₖ ∈ (0, 1]`. -/
theorem v_mem (k : ℕ) : v k ∈ Ioc (0 : ℝ) 1 := by
  have hk : (0 : ℝ) ≤ k := k.cast_nonneg
  have h1 : 1 ≤ 3 * π / 2 + k * (2 * π) := by nlinarith [two_le_pi]
  exact ⟨inv_pos.2 (by linarith), inv_le_one_of_one_le₀ h1⟩

/-- `vₖ < uₖ`. -/
theorem v_lt_u (k : ℕ) : v k < u k := by
  have hk : (0 : ℝ) ≤ k := k.cast_nonneg
  unfold u v
  apply inv_strictAnti₀ (by nlinarith [two_le_pi]) (by nlinarith [two_le_pi])

/-- `uₖ₊₁ < vₖ`. -/
theorem u_succ_lt_v (k : ℕ) : u (k + 1) < v k := by
  have hk : (0 : ℝ) ≤ k := k.cast_nonneg
  unfold u v
  apply inv_strictAnti₀ (by nlinarith [two_le_pi])
  push_cast
  nlinarith [two_le_pi]

/-- `c + 2πk → ∞`. -/
theorem tendsto_denom (c : ℝ) : Tendsto (fun k : ℕ ↦ c + k * (2 * π)) atTop atTop :=
  tendsto_atTop_add_const_left _ _
    (tendsto_natCast_atTop_atTop.atTop_mul_const (by positivity))

/-- Along `uₖ` the curve tends to `(0, 1)`. -/
theorem tendsto_pt_u : Tendsto (fun k ↦ pt ⟨u k, u_mem k⟩) atTop (𝓝 topPt) := by
  rw [tendsto_subtype_rng]
  have hs : ∀ k : ℕ, sin (u k)⁻¹ = 1 := fun k ↦ by
    rw [u, inv_inv, sin_add_nat_mul_two_pi, sin_pi_div_two]
  simp only [pt, topPt, hs]
  exact (tendsto_inv_atTop_zero.comp (tendsto_denom _)).prodMk_nhds tendsto_const_nhds

/-- Along `uₖ₊₁` the curve tends to `(0, 1)`. -/
theorem tendsto_pt_u_succ : Tendsto (fun k ↦ pt ⟨u (k + 1), u_mem (k + 1)⟩) atTop (𝓝 topPt) :=
  tendsto_pt_u.comp (tendsto_add_atTop_nat 1)

/-- Along `vₖ` the curve tends to `(0, -1)`. -/
theorem tendsto_pt_v : Tendsto (fun k ↦ pt ⟨v k, v_mem k⟩) atTop (𝓝 botPt) := by
  rw [tendsto_subtype_rng]
  have hs : ∀ k : ℕ, sin (v k)⁻¹ = -1 := fun k ↦ by
    rw [v, inv_inv, sin_add_nat_mul_two_pi, show 3 * π / 2 = π / 2 + π by ring, sin_add_pi,
      sin_pi_div_two]
  simp only [pt, botPt, hs]
  exact (tendsto_inv_atTop_zero.comp (tendsto_denom _)).prodMk_nhds tendsto_const_nhds

end TopologyByExample.OpenProblems.Solutions.TbeOp3749

end

end _Consolidated_014
