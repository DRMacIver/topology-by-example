/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Stages.ConeCross
public import TopologyByExample.Forcing.Capture.Signs.Stages.GoodStations
public import TopologyByExample.Forcing.Capture.Signs.Stages.StationLimit
public import TopologyByExample.Forcing.Capture.Signs.Stages.StepColumn
public import TopologyByExample.Forcing.Capture.Signs.Stages.TreeLabels

/-!
# A tree step of the iteration

The order of a Souslin tree, with its guides and labels, has all the properties used by the
iteration. The main one is that the projection of an exam of the model at a guide of the
model respects the signs. By elementarity one level in the model decides the exam and its
variables, and the tables of the decided values belong to the model. The guide gives an
ultrafilter on the nodes of this level, and its station handles the tables of the model. So
the values at the nodes converge to the value of a projection at the signs of the labels, and
this projection is the given one, because the labels compare names correctly.

The order adds no tests and the pools shrink, so signs which pass at one stage pass at the
next.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open Topology TransitiveModel Elementary CaptureTraces CaptureFrame CaptureIteration CaptureSmall
open TreePoset CaptureBranch CaptureGuides CaptureEvents
open CaptureSmall.Program CaptureSmall.Walsh CaptureSmall.Germ CaptureSmall.Language
open CaptureSmall.Levels (indices index)
open Filter hiding seq
open Capture.Trace (unpack_pair Large Algebra Stored inhabited row code row_code Unary Listing
  Frame)

section Nodes

variable {V : CTM.{u}} {Ω π S B T D P U α β γ I E X e f g x y a : ZFSet.{u}}
  (H : Tall V.carrier Ω π)

/-- A generic branch passes through a node of every level. -/
theorem exists_node (hα : α ∈ Ω) (G : H.poset.Generics) :
    ∃ n : ℕ, cone Ω π α (zfNat n) ∈ G.val := by
  obtain ⟨n, hn, h⟩ := generic_cone H.levels G.property hα
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  exact ⟨n, h⟩

/-- The node of a level on a generic branch. -/
def node (hα : α ∈ Ω) (G : H.poset.Generics) : ℕ := (exists_node H hα G).choose

/-- The cone of the node of a level belongs to the branch. -/
theorem node_spec (hα : α ∈ Ω) (G : H.poset.Generics) :
    cone Ω π α (zfNat (node H hα G)) ∈ G.val := (exists_node H hα G).choose_spec

/-- The nodes on a branch are projections of each other. -/
theorem node_down (hα : α ∈ Ω) (hγ : γ ∈ Ω) (h : α ⊆ γ) (G : H.poset.Generics) :
    zfNat (node H hα G) = down π γ α (zfNat (node H hγ G)) := by
  have L := H.levels
  have hn := zfNat_mem_omega.{u} (node H hγ G)
  have hd := L.letter hγ hα h hn
  have hG := G.property.upward (node_spec H hγ G) (mem_cones L hα hd)
    (cone_le L (mem_cones L hα hd) (mem_cone.mpr ⟨hγ, hn, h, rfl⟩))
  obtain ⟨δ, -, m, -, h₁, h₂⟩ := (compatible L (mem_cones L hα (zfNat_mem_omega _))
    (mem_cones L hα hd)).mp (G.property.compat (node_spec H hα G) hG)
  exact (mem_cone.mp h₁).2.2.2.symm.trans (mem_cone.mp h₂).2.2.2

/-- Near a guide the nodes of a level are distributed by the ultrafilter of the level. -/
theorem tendsto_node (A : Family V.carrier S B Ω π inhabited D)
    (hU : ∀ p, p ∈ U ↔ p ∈ H.poset.P ∧ Marks Ω D p) (C : H.poset.ConeBasis U.toSet)
    (hα : α ∈ Ω) : Tendsto (node H hα) C.filter (roll (A.ultra α hα)) := by
  have L := H.levels
  refine tendsto_iff_eventually.mpr fun Q hQ ↦ ?_
  obtain ⟨Y, hY, hh⟩ := (roll_iff (A.ultra α hα) (q := fun l ↦ ∀ n, l = zfNat n → Q n)
    fun n ↦ ⟨fun h m e ↦ PartitionForcing.zfNat_injective e ▸ h, fun h ↦ h n rfl⟩).mp hQ
  have hY' : Y ∈ V.carrier := trans (apply_mem A.mem (trans L.indices hα)) hY
  obtain ⟨k, hk, hkY⟩ := (A.ultra _ hα).witness _ hY
  have hp := generated L hα hY' hk hkY
  refine (C.eventually_mem (p := above Ω π α Y) ((hU _).mpr ⟨hp, α, hα, Y, hY, fun l hl ↦ ?_⟩)).mono
    fun G hG ↦ ?_
  · have hl' := (A.ultra _ hα).nat hY hl
    exact mem_above.mpr ⟨hα, hl', fun _ h ↦ h, by rwa [L.refl _ hα _ hl']⟩
  obtain ⟨δ, -, m, -, h₁, h₂⟩ := (compatible L (mem_cones L hα (zfNat_mem_omega _)) hp).mp
    (G.property.compat (node_spec H hα G) hG)
  exact hh _ ((mem_cone.mp h₁).2.2.2 ▸ (mem_above.mp h₂).2.2.2) _ rfl

/-- The restriction of a function of an elementary submodel to a set of the submodel belongs to
the submodel. -/
theorem restrict_model {V : Set ZFSet.{u}} [TransitiveModel V] {θ N : ZFSet.{u}}
    (hk : ElemModel V θ N) (hf : f ∈ N) (hx : x ∈ N) : restrict f x ∈ N := by
  have he : restrict f x = ZFSet.sep (fun p ↦ ∃ a ∈ x, ∃ A ∈ p, ∃ y ∈ A, p = ZFSet.pair a y) f := by
    ext p
    rw [mem_restrict, ZFSet.mem_sep]
    refine and_congr_right fun _ ↦ exists_congr fun a ↦ and_congr_right fun _ ↦
      ⟨fun ⟨y, hp⟩ ↦ ⟨{a, y}, ?_, y, ZFSet.mem_pair.mpr (.inr rfl), hp⟩,
        fun ⟨_, _, y, _, hp⟩ ↦ ⟨y, hp⟩⟩
    rw [hp]
    exact ZFSet.mem_pair.mpr (.inr rfl)
  rw [he]
  elem_sep_mem

/-- The table `e` records at the nodes of the level `α` which pairs with a parameter in `I`
belong to the set named by `E`. -/
def NodeTable (P I S E α e : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega, ∀ c ∈ P, ZFSet.pair α n ∈ c →
    (∀ d ∈ P, ZFSet.pair α n ∈ d → ∀ z ∈ c, z ∈ d) → ∀ t ∈ I, ∀ y ∈ S,
      (ZFSet.pair (ZFSet.pair t n) y ∈ e → ∀ p ∈ P, (∀ z ∈ p, z ∈ c) →
        ∃ q ∈ P, (∀ z ∈ q, z ∈ p) ∧ ZFSet.pair q (ZFSet.pair t y) ∈ E) ∧
      ∀ p ∈ P, (∀ z ∈ p, z ∈ c) → ZFSet.pair p (ZFSet.pair t y) ∈ E →
        ZFSet.pair (ZFSet.pair t n) y ∈ e

/-- A table records the values at the nodes exactly when it is right on every branch. -/
theorem nodeTable_iff (h : Base V.carrier X S) (a : Algebra S B) (hI : I ⊆ S) (hα : α ∈ Ω)
    (hE : Code H.poset S E) :
    NodeTable H.poset.P I S E α e ↔ ∀ n ∈ ZFSet.omega, ∀ t ∈ I, ∀ y ∈ S, ∀ G : H.poset.Generics,
      cone Ω π α n ∈ G.val →
        (ZFSet.pair (ZFSet.pair t n) y ∈ e ↔ ZFSet.pair t y ∈ eval S E G.val) := by
  have L := H.levels
  have le {p q} : H.poset.Le p q ↔ p ∈ H.poset.P ∧ q ∈ H.poset.P ∧ p ⊆ q := le_order L
  have hev {t y} (ht : t ∈ I) (hy : y ∈ S) (G : Set ZFSet.{u}) :
      ZFSet.pair t y ∈ eval S E G ↔ ∃ p ∈ G, ZFSet.pair p (ZFSet.pair t y) ∈ E :=
    ZFSet.mem_sep.trans (and_iff_right (a.pair (hI ht) hy))
  constructor
  · intro hh n hn t ht y hy G hG
    have hc := mem_cones L hα hn
    obtain ⟨h₁, h₂⟩ := hh n hn _ hc (root L hα hn) (fun d hd hd' ↦ cone_sub L hd hd') t ht y hy
    rw [hev ht hy]
    constructor
    · intro he
      have hE' := hE.mem
      have hP := H.poset.P_mem
      obtain ⟨q, hq, h', -⟩ := G.property.meets_definable_denseBelow hG
        (Q := fun q ↦ ZFSet.pair q (ZFSet.pair t y) ∈ E) (by
          have h' := trans h.mem_S (a.pair (hI ht) hy)
          generalize ZFSet.pair t y = z at *
          zfdef) fun p hp hpc ↦ by
          obtain ⟨q, hq, hqp, h'⟩ := h₁ he p hp (le.mp hpc).2.2
          exact ⟨q, hq, le.mpr ⟨hq, hp, hqp⟩, h'⟩
      exact ⟨q, hq, h'⟩
    rintro ⟨p, hp, he⟩
    obtain ⟨q, hq, hqp, hqc⟩ := G.property.directed hp hG
    exact h₂ q (G.property.subset hq) (le.mp hqc).2.2 (hE.down hqp he)
  intro hh n hn c hc hnc hmin t ht y hy
  obtain rfl : c = cone Ω π α n :=
    subset_antisymm (hmin _ (mem_cones L hα hn) (root L hα hn)) (cone_sub L hc hnc)
  constructor
  · intro he p hp hpc
    obtain ⟨G, hg, hG⟩ := exists_generic V H.poset hp
    obtain ⟨q, hq, h'⟩ := (hev ht hy G).mp ((hh n hn t ht y hy ⟨G, hg⟩
      (hg.upward hG hc (le.mpr ⟨hp, hc, hpc⟩))).mp he)
    obtain ⟨r, hr, hrp, hrq⟩ := hg.directed hG hq
    exact ⟨r, hg.subset hr, (le.mp hrp).2.2, hE.down hrq h'⟩
  intro p hp hpc he
  obtain ⟨G, hg, hG⟩ := exists_generic V H.poset hp
  exact (hh n hn t ht y hy ⟨G, hg⟩ (hg.upward hG hc (le.mpr ⟨hp, hc, hpc⟩))).mpr
    ((hev ht hy G).mpr ⟨p, hG, he⟩)

/-- Names of the submodel are decided at a level of the submodel, and the tables of the
decided values belong to the submodel. -/
theorem exists_node_tables {θ N A F : ZFSet.{u}} (h : Base V.carrier X S)
    (hs : Sections V.carrier X)
    (hCH : CHIn V.carrier) (hk : ForcingModel H.poset θ N) (hΩ : Ω ∈ N) (hS : S ∈ N)
    (hB : tests V.carrier X S ∈ N) (hT : T ∈ N) (hTS : T ⊆ S) (hω : ZFSet.omega ⊆ T)
    (hA : A ∈ N) (ha : ArrayCode H.poset X S T A) (hF : F ∈ N)
    (hF' : Named H.poset S (tests V.carrier X S) F) :
    ∃ α ∈ N, α ∈ Ω ∧ ∃ f ∈ N, ∃ e ∈ N, Array S (tests V.carrier X S) f ∧
      e ∈ tests V.carrier X S ∧ (∀ x ∈ S, ∀ n, seq f x n ∈ T) ∧
      ∀ n : ℕ, ∀ G : H.poset.Generics, cone Ω π α (zfNat n) ∈ G.val → ∀ t ∈ S,
        (∀ j, seq f (joinArg t j) n = seq (eval S A G.val) t j) ∧
        ∀ y ∈ S, row e (joinArg t n) y ↔ row (eval S F G.val) t y := by
  have a := h.algebra hs
  have hP := hk.points
  have hωN := hk.omega_in
  have hD := hk.prod_mem hS hωN
  have hDS : ZFSet.prod S ZFSet.omega ⊆ S := fun w hw ↦ by
    obtain ⟨t, ht, i, hi, rfl⟩ := ZFSet.mem_prod.mp hw
    exact a.pair ht (a.nat hi)
  have hIff {α} (hα : α ∈ Ω) (f) := nodeTable_iff (I := ZFSet.prod S ZFSet.omega) (e := f)
    H h a hDS hα ha.code
  have hIff' {α} (hα : α ∈ Ω) (e) := nodeTable_iff (I := S) (e := e) H h a (fun _ h ↦ h) hα
    hF'.toCode
  have hex : ∃ α ∈ Ω, ∃ f ∈ tests V.carrier X S, ∃ e ∈ tests V.carrier X S,
      ZFSet.IsFunc (ZFSet.prod S ZFSet.omega) T f ∧
      NodeTable H.poset.P (ZFSet.prod S ZFSet.omega) S A α f ∧
      NodeTable H.poset.P S S F α e := by
    obtain ⟨β, hβ, h₁⟩ := exists_level_test (H := H) h hs hCH (ha.named h hs)
    obtain ⟨γ, hγ, h₂⟩ := exists_level_test (H := H) h hs hCH hF'
    obtain ⟨α, hα, hβα, hγα⟩ := H.levels.two hβ hγ
    obtain ⟨g, hg, h₁⟩ := h₁ α hα hβα
    obtain ⟨e, he, h₂⟩ := h₂ α hα hγα
    have hat {t} (ht : t ∈ S) (j : ℕ) {n} (hn : n ∈ ZFSet.omega) : ∃ y ∈ T, ∀ z ∈ S,
        ZFSet.pair (ZFSet.pair (joinArg t j) n) z ∈ g ↔ y = z := by
      obtain ⟨G, hG, hc⟩ := exists_generic V H.poset (mem_cones H.levels hα hn)
      refine ⟨_, ha.pool ⟨G, hG⟩ t ht j, fun z hz ↦ ?_⟩
      rw [h₁ _ (arg_mem a ht j) n hn z hz ⟨G, hG⟩ hc]
      exact (ha.array ⟨G, hG⟩).at_iff ht (zfNat_mem_omega j)
    let L x n y := (x ∈ ZFSet.prod S ZFSet.omega ∧ ZFSet.pair (ZFSet.pair x n) y ∈ g) ∨
      (x ∉ ZFSet.prod S ZFSet.omega ∧ y = ∅)
    have hL : Listing S (tests V.carrier X S) L := by
      have hD' : ZFSet.prod S ZFSet.omega ∈ tests V.carrier X S := by
        have : ZFSet.prod S ZFSet.omega = ZFSet.sep (fun w ↦ ∃ t ∈ S, ∃ i ∈ ZFSet.omega,
            w = ZFSet.pair t i) S := by
          ext w
          rw [ZFSet.mem_sep, ZFSet.mem_prod]
          exact ⟨fun h ↦ ⟨hDS (ZFSet.mem_prod.mpr h), h⟩, fun h ↦ h.2⟩
        rw [this]
        have hω' := (h.frame hs).naturals
        exact (show Unary S _ fun w ↦ ∃ t ∈ S, ∃ i ∈ ZFSet.omega, w = ZFSet.pair t i by
          trace_def a).test
      refine ⟨by unfold L; generalize ZFSet.prod S ZFSet.omega = D at *; trace_def a,
        fun x hx n hn ↦ ?_⟩
      by_cases hxD : x ∈ ZFSet.prod S ZFSet.omega
      · obtain ⟨t, ht, j, hj, rfl⟩ := ZFSet.mem_prod.mp hxD
        obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
        obtain ⟨y, hy, hh⟩ := hat ht j hn
        exact ⟨y, ⟨hTS hy, .inl ⟨hxD, (hh y (hTS hy)).mpr rfl⟩⟩, fun z ⟨hz, h'⟩ ↦
          ((hh z hz).mp (h'.resolve_right fun h ↦ h.1 hxD).2).symm⟩
      exact ⟨∅, ⟨a.empty, .inr ⟨hxD, rfl⟩⟩, fun z ⟨_, h'⟩ ↦
        (h'.resolve_left fun h ↦ hxD h.1).2⟩
    obtain ⟨f, hf, hh⟩ := array_of_listing a (h.frame hs).naturals hL
    have hfD {x} (hx : x ∈ ZFSet.prod S ZFSet.omega) {n} (hn : n ∈ ZFSet.omega) {y} (hy : y ∈ S) :
        ZFSet.pair (ZFSet.pair x n) y ∈ f ↔ ZFSet.pair (ZFSet.pair x n) y ∈ g := by
      have h₃ := ((hh x (hDS hx) n hn).resolve_right fun h ↦ h.1 hx).2
      obtain ⟨t, ht, j, hj, rfl⟩ := ZFSet.mem_prod.mp hx
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      obtain ⟨z, hz, hh⟩ := hat ht j hn
      have hx' := arg_mem a ht j
      refine (hf.at_iff hx' hn).trans (Iff.trans ?_ (hh y hy).symm)
      rw [(hh _ (hf.name hx' hn)).mp h₃]
    refine ⟨α, hα, f, hf.mem, e, he, ?_, ?_, ?_⟩
    · refine ⟨fun w hw ↦ ?_, hf.func.2⟩
      obtain ⟨q, hq, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hf.func.1 hw)
      obtain ⟨x, hx, n, hn, rfl⟩ := ZFSet.mem_prod.mp hq
      refine ZFSet.pair_mem_prod.mpr ⟨hq, ?_⟩
      rw [← (hf.at_iff hx hn).mp hw]
      rcases hh x hx n hn with ⟨hxD, h'⟩ | ⟨-, h'⟩
      · obtain ⟨t, ht, j, hj, rfl⟩ := ZFSet.mem_prod.mp hxD
        obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
        obtain ⟨y, hy, hh⟩ := hat ht j hn
        exact (hh _ (hf.name hx hn)).mp h' ▸ hy
      exact h' ▸ hω ZFSet.omega_zero
    · refine (hIff hα f).mpr fun n hn t ht y hy G hG ↦ ?_
      rw [hfD ht hn hy]
      exact h₁ t (hDS ht) n hn y hy G hG
    exact (hIff' hα e).mpr fun n hn t ht y hy G hG ↦ h₂ t ht n hn y hy G hG
  have hk' := hk.toElemModel
  obtain ⟨α, hαN, hα, hex⟩ : ∃ α ∈ N, α ∈ Ω ∧ ∃ f ∈ tests V.carrier X S,
      ∃ e ∈ tests V.carrier X S, ZFSet.IsFunc (ZFSet.prod S ZFSet.omega) T f ∧
      NodeTable H.poset.P (ZFSet.prod S ZFSet.omega) S A α f ∧
      NodeTable H.poset.P S S F α e := by
    clear hIff hIff'
    unfold NodeTable at *
    generalize ZFSet.prod S ZFSet.omega = D at *
    generalize H.poset.P = P at *
    generalize tests V.carrier X S = K at *
    elem_witness [pure_left, pure_right]
    exact hex.imp fun α ⟨h, h'⟩ ↦ ⟨hk'.down (hk'.member hΩ) h, h, h'⟩
  obtain ⟨f, hfN, hfB, hex⟩ : ∃ f ∈ N, f ∈ tests V.carrier X S ∧
      ∃ e ∈ tests V.carrier X S, ZFSet.IsFunc (ZFSet.prod S ZFSet.omega) T f ∧
      NodeTable H.poset.P (ZFSet.prod S ZFSet.omega) S A α f ∧
      NodeTable H.poset.P S S F α e := by
    clear hIff hIff'
    unfold NodeTable at *
    generalize ZFSet.prod S ZFSet.omega = D at *
    generalize H.poset.P = P at *
    generalize tests V.carrier X S = K at *
    elem_witness [pure_left, pure_right]
    exact hex.imp fun α ⟨h, h'⟩ ↦ ⟨hk'.down (hk'.member hB) h, h, h'⟩
  obtain ⟨e, heN, heB, hfun, hAf, hFe⟩ : ∃ e ∈ N, e ∈ tests V.carrier X S ∧
      ZFSet.IsFunc (ZFSet.prod S ZFSet.omega) T f ∧
      NodeTable H.poset.P (ZFSet.prod S ZFSet.omega) S A α f ∧
      NodeTable H.poset.P S S F α e := by
    clear hIff hIff'
    unfold NodeTable at *
    generalize ZFSet.prod S ZFSet.omega = D at *
    generalize H.poset.P = P at *
    generalize tests V.carrier X S = K at *
    elem_witness [pure_left, pure_right]
    exact hex.imp fun α ⟨h, h'⟩ ↦ ⟨hk'.down (hk'.member hB) h, h, h'⟩
  have hf : Array S (tests V.carrier X S) f := ⟨hfB, fun w hw ↦ by
    obtain ⟨q, hq, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hfun.1 hw)
    exact ZFSet.pair_mem_prod.mpr ⟨hq, hTS hy⟩, hfun.2⟩
  refine ⟨α, hαN, hα, f, hfN, e, heN, hf, heB, fun x hx n ↦ ?_, fun n G hG t ht ↦ ⟨fun j ↦ ?_, ?_⟩⟩
  · exact (ZFSet.pair_mem_prod.mp (hfun.1 ((hf.at_iff hx (zfNat_mem_omega n)).mpr rfl))).2
  · have hx := arg_mem a ht j
    have hj := ZFSet.pair_mem_prod.mpr ⟨ht, zfNat_mem_omega.{u} j⟩
    have hy := (ha.array G).seq_mem ht j
    refine (hf.at_iff hx (zfNat_mem_omega n)).mp ?_
    exact ((hIff hα f).mp hAf _ (zfNat_mem_omega n) _ hj _ hy G hG).mpr
      (((ha.array G).at_iff ht (zfNat_mem_omega j)).mpr rfl)
  exact fun y hy ↦ (hIff' hα e).mp hFe _ (zfNat_mem_omega n) t ht y hy G hG

/-- At a guide the labels of an array at a parameter and of a name compare the values of the
array at the nodes with the values of the name. -/
theorem compare_labels {F k l q w J R : ZFSet.{u}} {M : Program.Device.{u}}
    (p : Rule.Stations V.carrier M S X B Ω π w q J R) (F' : Frame V.carrier S X B)
    (hs : Stored V.carrier S B) (A : Family V.carrier S B Ω π inhabited (restrict R Ω))
    (hk : k ∈ S) (hU : ∀ p, p ∈ U ↔ p ∈ H.poset.P ∧ Marks Ω (restrict R Ω) p)
    (C : H.poset.ConeBasis U.toSet) (hα : α ∈ Ω) (hclear : ∀ t ∈ T, ¬ HasTag k t)
    (hg : Array S B g) (hx : x ∈ S) (hgT : ∀ n, seq g x n ∈ T) (hy : y ∈ S)
    (hl : (p.station F' hs H.levels A hα hk).Label g x y) {b : H.poset.ElementName T}
    (hF : b.Realizes F)
    (hz : TreeLabel S B Ω H.poset.P T (indices S B Ω) p.E p.Q p.s w p.c k F l) :
    ∀ᶠ G in C.filter, b.eval G = seq g x (node H hα G) ↔ y = l := by
  have L := H.levels
  have a := F'.alg
  obtain ⟨hlS, β, hβ, f, hf, e, hl'⟩ := hz
  obtain ⟨γ, hγ, hαγ, hβγ⟩ := L.two hα hβ
  have r := e.reads hF hβ hf a.empty
  let P n := atLetter g x (down π γ α n) = atLetter f ∅ (down π γ β n)
  have key : same p.E (ZFSet.pair α g) (ZFSet.pair β f) x ∅ ↔
      Large (apply (restrict R Ω) γ) P := by
    have hh := p.coherent.1 _ (index hα hg) _ (index hβ hf) _ hx _ a.empty _ hγ
      (by simpa only [CaptureSmall.Levels.height, unpack_pair] using hαγ)
      (by simpa only [CaptureSmall.Levels.height, unpack_pair] using hβγ)
    simpa only [CaptureSmall.Levels.read, CaptureSmall.Levels.height,
      CaptureSmall.Levels.array, unpack_pair] using hh
  have hlab : y = l ↔ same p.E (ZFSet.pair α g) (ZFSet.pair β f) x ∅ := by
    constructor
    · rintro rfl
      refine p.book.same_of_tagged (index hα hg) (index hβ hf) hx a.empty hy (fun h ↦ ?_)
        (fun h ↦ hclear _ (e.fixed_mem p F' hs A L hβ hf hy h)) hl hl'
      obtain ⟨n, hn⟩ := ((p.station F' hs L A hα hk).fixed_spec hg hx hy h).exists
      exact hclear _ (hn ▸ hgT n)
    intro h
    exact (p.book.tagged F' hk (index hβ hf) a.empty).unique ⟨hy, p.book.same_tagged a
      (index hα hg) (index hβ hf) hx a.empty hy h hl⟩ ⟨hlS, hl'⟩
  have hiff : ∀ᶠ n in roll (A.ultra γ hγ), P (zfNat n) ↔ y = l := by
    have hP : ZFSet.sep P ZFSet.omega ∈ V.carrier := by
      have hπ := L.mem
      have hγ' := trans L.indices hγ
      have hα' := trans L.indices hα
      have hβ' := trans L.indices hβ
      have hg' := trans hs.tests hg.mem
      have hf' := trans hs.tests hf.mem
      have hx' := trans hs.domain hx
      exact sep_mem_of_definable (by
        unfold P atLetter down
        zfdef [CaptureVertices.def_app, CaptureVertices.app_mem]) omega_mem
    have hh (n : ℕ) : P (zfNat n) ↔ zfNat n ∈ ZFSet.sep P ZFSet.omega := by
      rw [ZFSet.mem_sep, and_iff_right (zfNat_mem_omega n)]
    rw [hlab, key]
    rcases CaptureSmall.Germ.decides (A.ultra γ hγ) hP ZFSet.sep_subset with h | h
    · have h := (roll_iff (A.ultra γ hγ) (p := fun n ↦ P (zfNat n)) hh).mpr h
      exact h.mono fun n hn ↦ iff_of_true hn ((roll_iff _ fun _ ↦ Iff.rfl).mp h)
    have h := (roll_iff (A.ultra γ hγ) (p := fun n ↦ ¬ P (zfNat n)) fun n ↦ not_congr (hh n)).mpr h
    refine h.mono fun n hn ↦ iff_of_false hn fun h' ↦ ?_
    obtain ⟨m, h₁, h₂⟩ := (((roll_iff (A.ultra γ hγ) fun _ ↦ Iff.rfl).mpr h').and h).exists
    exact h₂ h₁
  filter_upwards [(tendsto_node H A hU C hγ).eventually hiff] with G hG
  rw [← hG, r.lower hγ hβγ (zfNat_mem_omega _) G (node_spec H hγ G), seq,
    node_down H hα hγ hαγ G]
  exact eq_comm

end Nodes

namespace TreeColumn

variable {M V : CTM.{u}} {c : ColumnSetup M} {i W R U I e Z : ZFSet.{u}}
  {H : Data V.carrier (aleph1In V.carrier) U}

section

variable (p : TreeColumn c H i W R)
  (hin : IsInjection I (aleph1In M.carrier) e) (hi : i ∈ I)
  (hz : ∀ k ∈ aleph1In M.carrier, ∀ F ∈ V.carrier, F ⊆ ZFSet.prod H.poset.P
    (stagePool c.S c.spec.w e (insert i i)) → ∀ y ∈ stagePool c.S c.spec.w e i,
      LabelAt Z k F y ↔ TreeEntry V.carrier H.poset.P c.S (tests V.carrier c.X c.S)
        (stagePool c.S c.spec.w e (insert i i)) (aleph1In V.carrier) c.spec.w e i R k F y)

include p hin hi hz

/-- The projection of an exam of the model at a guide of the model respects the signs. -/
theorem respects {θ N j δ k : ZFSet.{u}} (a : ReadyModel c V e i W R Z H.poset θ N j δ)
    (hk : k ∈ aleph1In M.carrier) (hkN : k ∈ N) : RespectsAt c e i W Z H.poset N δ k := by
  intro C A F hA hF hE t ht r u G ⟨q⟩ n d K b hw hv
  have h := a.here.base
  have hs := a.here.sections
  have ha := h.stored a.here.ch
  have f' := h.frame hs
  have alg := h.algebra hs
  have hm := a.model.toElemModel
  obtain ⟨s⟩ := p.stations k hk
  have hRk := hm.lookup a.certificates hkN
  have hg := f'.vertex (apply_mem_codomain c.spec.distinct.1 hk)
  have hκ := tag.mem f' c.spec.distinct hin hi hg
  have hii : insert i i ⊆ j := fun x hx ↦
    (ZFSet.mem_insert_iff.mp hx).elim (fun h ↦ h ▸ a.proper) fun h ↦ a.below h
  have hT := hm.pool_mem (X := c.X) a.space a.number a.stages
    (hm.insert a.current a.current) (a.here.one.symm ▸ c.spec.distinct.1)
    (a.here.one.symm ▸ a.inj.1) hii
  have hTS : stagePool c.S c.spec.w e (insert i i) ⊆ c.S := ZFSet.sep_subset
  have hωT : ZFSet.omega ⊆ stagePool c.S c.spec.w e (insert i i) :=
    FreshPool.naturals fun _ hn ↦ h.domain.nat hn
  have hclear {y : ZFSet.{u}} (hy : y ∈ stagePool c.S c.spec.w e (insert i i)) :
      ¬ HasTag (tag c.spec.w e i (apply c.spec.w k)) y := stagePool.fresh hg hy
  obtain ⟨α, hαN, hα, f, hfN, x, hxN, hf, hx, hfT, hread⟩ :=
    exists_node_tables H.system h hs a.here.ch
    a.forcing hm.first a.space a.algebra hT hTS hωT hA hE.labels hF hE.table
  have L := H.system.levels
  have fam := p.family a.here hk
  let st := s.station f' ha L fam hα hκ
  have hst : st.Within θ N δ (stagePool c.S c.spec.w e (insert i i)) (apply c.signs δ) := by
    have hold : stagePool c.S c.spec.w e (insert i i) ⊆ stagePool c.S c.spec.w e i :=
      FreshPool.anti (Plan.sub_succ i)
    refine ⟨hm, a.space, a.algebra, a.primitives, ?_, fun g hg hg' ↦ ?_, fun g hg hg' ↦ ?_,
      fun Y hY hYB hω hYT ↦ ?_⟩
    · exact hm.lookup (restrict_model hm hRk hm.first) hαN
    · exact a.available s hRk f' ha L fam hα hκ hαN hg hg'
    · exact a.known s hRk f' ha L fam hα hκ hg hg'
    exact a.good s hRk f' ha L fam hα hκ a.marked a.passing hg hY hYB hω (hYT.trans hold)
  let ν := node H.system hα
  have hU (o) : o ∈ apply W k ↔ o ∈ H.poset.P ∧
      Marks (aleph1In V.carrier) (restrict (apply R k) (aleph1In V.carrier)) o := by
    rw [p.record k hk]
    have hr := p.rows (a.here.one.symm ▸ hk)
    exact @hr o
  have hν : Tendsto ν C.filter st.filter := tendsto_node H.system fam hU C hα
  have hrow (y : H.poset.Generics) : matrix (exam x (joinArg t (ν y))) r =
      examRow H.poset c.S F t r y := by
    unfold examRow
    congr 1
    funext o
    unfold exam
    congr 1
    funext z
    have hn (n : ℕ) := alg.nat (zfNat_mem_omega.{u} n)
    refine propext ((hread _ y (node_spec H.system hα y) t ht).2 _ ?_)
    exact alg.pair (alg.pair (hn _) (alg.pair (hn _) (pack_mem alg.toDomain fun n _ ↦ hn n)))
      (alg.pair (hn _) (alg.pair (hn _) (hn _)))
  have hlist (y : H.poset.Generics) (j : ℕ) : seq f (joinArg t j) (ν y) = hE.list ht y j :=
    (hread _ y (node_spec H.system hα y) t ht).1 j
  have hrows : hst.lang.Expansion fun t _ (o : ℕ × ℕ) ↦ matrix (exam x (joinArg t o.1)) r o.2 :=
    have := hst.numerical
    read_row (m := hst.lang) (section_of_mem hm a.space a.algebra alg hxN hx) r
  have hinj (l : ℕ) : Function.Injective fun o ↦ seq f (joinArg t o) l := by
    obtain ⟨Y, hY, hc⟩ := exists_generic V H.poset (mem_cones L hα (zfNat_mem_omega l))
    intro o o' h'
    refine hE.inj ⟨Y, hY⟩ t ht ?_
    rw [← (hread l ⟨Y, hY⟩ hc t ht).1, ← (hread l ⟨Y, hY⟩ hc t ht).1]
    exact h'
  have hwf : ∃ᶠ l in st.filter, Weight (matrix (exam x (joinArg t l)) r n) d K := by
    intro h'
    obtain ⟨y, h₁, h₂⟩ := ((hν.eventually h').and hw).exists
    refine h₁ ?_
    beta_reduce
    rw [hrow]
    exact h₂
  obtain ⟨w, τ, π, y, G', hτ, hwT, hy, hproj, htight, hlim⟩ := hst.exists_limit
    (E := fun t l n ↦ matrix (exam x (joinArg t l)) r n) hfN hf hωT hfT
    (fun x hx n ↦ hclear (hfT x hx n)) hrows ht (.of_forall hinj) hwf
  have hcmp (i' j' : ℕ) : ∀ᶠ x' in C.filter, τ (ν x') (q.pos x' j') = π (ν x') i' ↔
      u j' = y i' := by
    obtain ⟨hyS, g, x', hg', hx', hlab, hval⟩ := hy i'
    obtain ⟨b, hb, B, hB, hl⟩ := q.reps j'
    have hl := (p.entry_iff hk a.here s).mp
      ((hz k hk B hB.code.mem hB.code.sub _ (q.mem j')).mp hl)
    have hc := compare_labels H.system s f' ha fam hκ hU C hα (fun _ h ↦ hclear h) hg' hx'
      (fun n ↦ hval n ▸ (hwT _).1) hyS hlab hB hl
    filter_upwards [hc, hb, hν.eventually hτ] with x' h₁ h₂ h₃
    rw [h₂, ← hlist, ← h₃, hval, w.injective.eq_iff] at h₁
    exact h₁.trans eq_comm
  have hpos : (fun x' (m : Finset ℕ) ↦ (imageVar q.pos x' m).map (τ (ν x'))) =
      imageVar fun x' o ↦ τ (ν x') (q.pos x' o) := by
    funext x' m
    rw [Finset.map_eq_image, imageVar, imageVar, Finset.image_image]
    rfl
  have hcan : carry u (G n) = carry y G' := by
    have h₁ := hpos ▸ (q.projects n).carried fun x' ↦ τ (ν x')
    have h₂ := hpos ▸ (q.tight n).carried fun x' ↦ τ (ν x')
    simp only [← hrow] at h₁ h₂
    exact Projects.canonical h₁ (fun m ↦ (hproj m).comp hν) h₂
      (fun ε hε ↦ (htight ε hε).imp fun _ h ↦ hν.eventually h)
      fun _ _ ↦ eventually_image_eq fun j' _ i' _ ↦ hcmp i' j'
  rw [← value_carry, hcan, value_carry]
  refine le_of_tendsto (hlim.comp hν) (hv.mono fun y hy ↦ ?_)
  simp only [Function.comp_def, hrow, hlist]
  exact hy

end

/-- The order of a tree, with its guides and labels, is a step of the iteration. -/
theorem stepColumn (p : TreeColumn c H i W R) (h : Prefix M V c.X c.S) (he : e ∈ M.carrier)
    (hin : IsInjection I (aleph1In M.carrier) e) (hi' : i ∈ M.carrier) (hsub : i ⊆ I) (hi : i ∈ I)
    (hz : ∀ k ∈ aleph1In M.carrier, ∀ F ∈ V.carrier, F ⊆ ZFSet.prod H.poset.P
      (stagePool c.S c.spec.w e (insert i i)) → ∀ y ∈ stagePool c.S c.spec.w e i,
        LabelAt Z k F y ↔ TreeEntry V.carrier H.poset.P c.S (tests V.carrier c.X c.S)
          (stagePool c.S c.spec.w e (insert i i)) (aleph1In V.carrier) c.spec.w e i R k F y) :
    StepColumn c V e i W R Z H.poset where
  cover := p.cover
  ccc := H.system.ccc
  law _ hk := p.labelLaw h he hin hi' hsub hi hk (hz _ hk)
  borel _ hk := p.borelLabels h hin hi hk (hz _ hk)
  respects a _ hk hkN := p.respects hin hi hz a hk hkN
  crosses a := .inl fun G hg v hv hb x hx t ht ↦ by
    have hB := (H.system.fixed hg).tests_eq h.base h.sections
    have hT := a.forcing.trace H.system.ccc hg (tests_mem h.base.mem_X h.base.mem_S)
    rw [hB] at hb
    rw [hB, hT] at hv hx
    exact a.passing v hv ⟨hb.toArray, hb.inj, fun t ht n ↦
      FreshPool.anti (Plan.sub_succ i) (hb.pool ht n)⟩ x hx t ht

end TreeColumn

end TopologyByExample.Forcing.CaptureWide
