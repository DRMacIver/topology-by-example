/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Spaces.ContinuumCube
import Mathlib.Topology.Baire.Lemmas
import Mathlib.Topology.Baire.LocallyCompactRegular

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
    exact ⟨_, he, e a, hev, by simpa using hes⟩
  obtain ⟨_, hy, d, ⟨r, hrv, hdr⟩, rfl⟩ := (dense_point h hr).inter_open_nonempty U hu ⟨x,hx⟩
  have heq : point F (update d a r) = point F d :=
    Subtype.ext (funext fun f ↦ hb f f.property _ _ fun b hba ↦ update_of_ne hba.ne _ _)
  exact ⟨_, hsu ⟨show point F (update d a r) ∈ U from heq.symm ▸ hy,
    by simpa [base] using hrv⟩, _, hdr, rfl⟩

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
    simp [allStages]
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
  have he : StrictMono (fun n : ℕ ↦ 2*n) := by intro i j hij; dsimp; omega
  have ho : StrictMono (fun n : ℕ ↦ 2*n+1) := by intro i j hij; dsimp; omega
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
      simp [f, y.property]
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
  have hd : Dense S := by simpa [S] using dense_point good_all dense_univ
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
  have he' : StrictMono (fun n : ℕ ↦ 2*n) := by intro i j hij; dsimp; omega
  have ho' : StrictMono (fun n : ℕ ↦ 2*n+1) := by intro i j hij; dsimp; omega
  have hvt := hv.continuousAt.tendsto.comp hu
  have hve : v x = 0 := tendsto_nhds_unique (hvt.comp he'.tendsto_atTop)
    (tendsto_const_nhds.congr (fun n ↦ ((hvu _).trans (he n)).symm))
  have hvo : v x = 1 := tendsto_nhds_unique (hvt.comp ho'.tendsto_atTop)
    (tendsto_const_nhds.congr (fun n ↦ ((hvu _).trans (ho n)).symm))
  exact zero_ne_one (hve.symm.trans hvo)

end TopologyByExample.Oscillation
