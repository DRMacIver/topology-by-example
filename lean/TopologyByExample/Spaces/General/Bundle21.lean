/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

import Mathlib.Analysis.Complex.Circle
import Mathlib.Analysis.Convex.Segment
public import Mathlib.Analysis.Real.Cardinality
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
public import Mathlib.Topology.Baire.CompleteMetrizable
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.ContinuousMap.Bounded.Normed
public import Mathlib.Topology.WithTopology
public import TopologyByExample.Axioms.ConsolidatedPart02
public import TopologyByExample.Spaces.General.Bundle07
public import TopologyByExample.Spaces.General.Bundle12
public import TopologyByExample.Spaces.General.Bundle17
public import TopologyByExample.Spaces.GroupsAndActions.Bundle04
public import TopologyByExample.Theorems.AlgebraicTopology.Bundle01
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Compactness.Bundle01
public import TopologyByExample.Theorems.Connectedness.Bundle03
public import TopologyByExample.Theorems.Connectedness.Bundle06
public import TopologyByExample.Theorems.Connectedness.Bundle07
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.General.Bundle07
public import TopologyByExample.Theorems.General.Bundle15
public import TopologyByExample.Theorems.General.Bundle16
public import TopologyByExample.Theorems.General.Bundle17
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle06
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.Polish.Bundle02
public import TopologyByExample.Theorems.Polish.Bundle09
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.Separation.Bundle01

/-!
# `TopologyByExample.Spaces.General.Bundle21`

Consolidated from 8 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.BranchVectors
section _Consolidated_001

/-!
# Branch indicators with uniform convergence on selected branches

A real vector topology need not be cozero complemented under Martin's
axiom at aleph one. The topology controls a branch indicator uniformly
along a family of aleph one branches of the binary tree.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Filter Cardinal TopologicalSpace
open scoped BoundedContinuousFunction

namespace TopologyByExample.BranchVectors

/-- Branches of the binary tree. -/
abbrev Branch := ℕ → Bool

/-- There are aleph one marked branches. -/
abbrev Index := (ℵ₁ : Cardinal.{0}).out

instance : Uncountable Index := by
  rw [← aleph0_lt_mk_iff, show #Index = ℵ₁ from mk_out _]
  exact aleph0_lt_aleph_one

/-- An injection specifying the marked branches. -/
def label : Index ↪ Branch := Classical.choice (show #Index ≤ #Branch by
  rw [show #Index = ℵ₁ from mk_out _]
  simpa [Branch, mk_arrow] using aleph_one_le_continuum)

section Category

variable {P : Type} [TopologicalSpace P] [SecondCountableTopology P]

/-- Under Martin's axiom at aleph one, aleph one dense open subsets of a
nonempty compact second countable Hausdorff space have a common point. -/
theorem meet_dense [T2Space P] [CompactSpace P] [Nonempty P]
    (hMA : SetTheory.MartinsAxiomKappa ℵ₁) (G : Index → Set P)
    (ho : ∀ i, IsOpen (G i)) (hd : ∀ i, Dense (G i)) : ∃ x, ∀ i, x ∈ G i := by
  let Q := {s : Set P // IsOpen s ∧ s.Nonempty}
  let W (q : Qᵒᵈ) : Set P := (OrderDual.ofDual q).val
  have op (q) : IsOpen (W q) := (OrderDual.ofDual q).property.1
  have ne (q) : (W q).Nonempty := (OrderDual.ofDual q).property.2
  have : Nonempty Qᵒᵈ := ⟨OrderDual.toDual ⟨univ, isOpen_univ, univ_nonempty⟩⟩
  have ccc : SetTheory.CCC Qᵒᵈ := by
    intro A hA
    have dis : A.PairwiseDisjoint W := by
      intro a ha b hb hn
      refine disjoint_left.mpr fun x hx hy ↦ hA a ha b hb hn ?_
      exact ⟨OrderDual.toDual ⟨W a ∩ W b, (op a).inter (op b), x, hx, hy⟩,
        inter_subset_left, inter_subset_right⟩
    exact dis.countable_of_isOpen (fun i _ ↦ op i) (fun i _ ↦ ne i)
  let D (i : Index) := {q | closure (W q) ⊆ G i}
  have co (i) : IsCofinal (D i) := by
    intro q
    obtain ⟨x, hx, hx'⟩ := dense_iff_inter_open.mp (hd i) _ (op q) (ne q)
    obtain ⟨V, hv, hxv, hs⟩ := normal_exists_closure_subset
      isClosed_singleton ((op q).inter (ho i)) (singleton_subset_iff.mpr ⟨hx, hx'⟩)
    exact ⟨OrderDual.toDual ⟨V, hv, x, hxv rfl⟩, hs.trans inter_subset_right,
      subset_closure.trans (hs.trans inter_subset_left)⟩
  obtain ⟨H, ⟨hne, hdir, _⟩, hmeet⟩ :=
    (SetTheory.martinsAxiomKappa_iff_cofinal _).mp hMA _ ccc (range D)
      (forall_mem_range.mpr co) (mk_range_le.trans (mk_out _).le)
  have : Nonempty H := hne.to_subtype
  have hdir' : Directed (· ⊇ ·) (fun q : H ↦ closure (W q.val)) := by
    intro a b
    obtain ⟨c, hc, ha, hb⟩ := hdir a.val a.property b.val b.property
    exact ⟨⟨c, hc⟩, closure_mono ha, closure_mono hb⟩
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    _ hdir' (fun q ↦ (ne q.val).mono subset_closure) (fun _ ↦ isClosed_closure.isCompact)
    (fun _ ↦ isClosed_closure)
  refine ⟨x, fun i ↦ ?_⟩
  obtain ⟨q, hq, hqi⟩ := hmeet _ (mem_range_self i)
  exact hqi (mem_iInter.mp hx ⟨q, hq⟩)

private theorem core (S : Set P) (hs : ¬S.Countable) :
    ∃ K : Set P, IsClosed K ∧ K.Nonempty ∧
      ∀ V : Set P, IsOpen V → (V ∩ K).Nonempty → ¬(V ∩ S ∩ K).Countable := by
  let J := {V : Set P // IsOpen V ∧ (V ∩ S).Countable}
  let U := ⋃ j : J, j.val
  have ho : IsOpen U := isOpen_iUnion fun j ↦ j.property.1
  obtain ⟨a, ha, hcov⟩ := (HereditarilyLindelofSpace.isLindelof U).elim_countable_subcover
    (fun j : J ↦ j.val) (fun j ↦ j.property.1) (Subset.refl U)
  have hc : (U ∩ S).Countable := by
    refine (ha.biUnion (fun j _ ↦ j.property.2)).mono fun x hx ↦ ?_
    obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp (hcov hx.1)
    exact mem_iUnion₂.mpr ⟨j, hj, hxj, hx.2⟩
  refine ⟨Uᶜ, ho.isClosed_compl, ?_, ?_⟩
  · by_contra h
    have hsub : S ⊆ U ∩ S := fun x hx ↦ ⟨Classical.byContradiction fun hn ↦ h ⟨x, hn⟩, hx⟩
    exact hs (hc.mono hsub)
  · rintro V hv ⟨x, hx, hx'⟩ hh
    have ci : (V ∩ S).Countable := by
      apply (hh.union hc).mono
      intro y hy
      exact (em (y ∈ U)).elim (fun h ↦ Or.inr ⟨h, hy.2⟩) fun h ↦ Or.inl ⟨hy, h⟩
    exact hx' (mem_iUnion.mpr ⟨⟨V, hv, ci⟩, hx⟩)

private theorem generic [T2Space P] [CompactSpace P]
    (hMA : SetTheory.MartinsAxiomKappa ℵ₁) (S : Set P) (hs : ¬S.Countable)
    (t : P → Branch) (ht : Continuous t) (hit : InjOn t S)
    {m : ℕ} (b : Fin m → P → Branch) (hb : ∀ i, Continuous (b i)) :
    ∃ K : Set P, ∃ p : K, p ∈ closure (Subtype.val ⁻¹' S : Set K) ∧
      t p.val ∉ range label ∧ ∀ i, b i p.val ∈ range label →
        ∀ᶠ q : K in 𝓝 p, b i q.val = b i p.val := by
  obtain ⟨K, hk, hne, hK⟩ := core S hs
  have : Nonempty K := hne.to_subtype
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk.isCompact
  have hd (V : Set K) (hv : IsOpen V) (hne : V.Nonempty) :
      ¬(V ∩ (Subtype.val ⁻¹' S)).Countable := by
    obtain ⟨W, hw, rfl⟩ := isOpen_induced_iff.mp hv
    obtain ⟨x, hx⟩ := hne
    intro hc
    refine hK W hw ⟨x.val, hx, x.property⟩ ((hc.image Subtype.val).mono ?_)
    rintro y ⟨⟨hy, hy'⟩, hyk⟩
    exact ⟨⟨y, hyk⟩, ⟨hy, hy'⟩, rfl⟩
  let F (a : Index) (i : Fin m) := {x : K | b i x.val = label a}
  let G (a : Index) (i : Fin m) := (F a i)ᶜ ∪ interior (F a i)
  have go (a i) : IsOpen (G a i) :=
    (isClosed_eq ((hb i).comp continuous_subtypeVal) continuous_const).isOpen_compl.union
      isOpen_interior
  have gd (a i) : Dense (G a i) := by
    refine dense_iff_inter_open.mpr fun V hv hne ↦ ?_
    by_cases h : V ⊆ F a i
    · obtain ⟨x, hx⟩ := hne
      exact ⟨x, hx, Or.inr (interior_maximal h hv hx)⟩
    obtain ⟨x, hx, h'⟩ := not_subset.mp h
    exact ⟨x, hx, Or.inl h'⟩
  let T (a : Index) := {x : K | t x.val ≠ label a}
  have to' (a) : IsOpen (T a) :=
    (isClosed_eq (ht.comp continuous_subtypeVal) continuous_const).isOpen_compl
  have td (a) : Dense (T a) := by
    refine dense_iff_inter_open.mpr fun V hv hne ↦ ?_
    by_contra hn
    apply hd V hv hne
    have hx (x : K) (h : x ∈ V) : t x.val = label a :=
      Classical.byContradiction fun he ↦ hn ⟨x, h, he⟩
    exact Set.Subsingleton.countable fun x hi y hj ↦ Subtype.ext
      (hit hi.2 hj.2 ((hx x hi.1).trans (hx y hj.1).symm))
  obtain ⟨p, hp⟩ := meet_dense hMA (fun a ↦ T a ∩ ⋂ i, G a i)
    (fun a ↦ (to' a).inter (isOpen_iInter_of_finite (go a)))
    (fun a ↦ by
      apply dense_iff_inter_open.mpr
      intro V hv hne
      obtain ⟨x, hx, hx'⟩ := dense_iff_inter_open.mp (td a) V hv hne
      obtain ⟨y, h1, h2⟩ := dense_iff_inter_open.mp (dense_iInter_of_isOpen (go a) (gd a))
        _ (hv.inter (to' a)) ⟨x, hx, hx'⟩
      exact ⟨y, h1.1, h1.2, h2⟩)
  refine ⟨K, p, mem_closure_iff.mpr (fun V hv hx ↦ ?_), ?_, ?_⟩
  · exact ne_empty_iff_nonempty.mp fun he ↦ hd V hv ⟨p, hx⟩ (he.symm ▸ countable_empty)
  · rintro ⟨a, he⟩
    exact (hp a).1 he.symm
  · rintro i ⟨a, he⟩
    have h : p ∈ interior (F a i) := (mem_iInter.mp (hp a).2 i).resolve_left
      (fun hn ↦ hn he.symm)
    exact (eventually_mem_set.mpr (mem_interior_iff_mem_nhds.mp h)).mono fun q hq ↦
      Eq.trans hq he

end Category

/-- Finite binary strings indexed by length. -/
abbrev Node := Σ n : ℕ, Fin n → Bool

/-- A branch restricted to its first n bits. -/
def pref (t : Branch) (n : ℕ) : Fin n → Bool := fun i ↦ t i.val

private theorem pref_eq {t s : Branch} {n : ℕ} :
    pref t n = pref s n ↔ ∀ i < n, t i = s i := by
  exact ⟨fun h i hi ↦ congrFun h ⟨i, hi⟩, fun h ↦ funext fun i ↦ h _ i.isLt⟩

private theorem pref_cont (n : ℕ) : Continuous (fun t ↦ pref t n) :=
  continuous_pi fun i ↦ continuous_apply i.val

/-- The value of a branch indicator at a node. -/
def mass (t : Branch) (q : Node) : ℝ := if pref t q.1 = q.2 then 1 else 0

private theorem mass_cont (q : Node) : Continuous (fun t ↦ mass t q) := by
  have h : Continuous (fun u : Fin q.1 → Bool ↦ if u = q.2 then (1 : ℝ) else 0) :=
    continuous_of_discreteTopology
  exact h.comp (pref_cont q.1)

/-- The indicator read on another branch, as a bounded sequence. -/
def along (t a : Branch) : ℕ →ᵇ ℝ :=
  BoundedContinuousFunction.mkOfBound
    ⟨fun n ↦ mass t ⟨n, pref a n⟩, continuous_of_discreteTopology⟩ 1 (by
      intro n m
      simp only [Real.dist_eq, ContinuousMap.coe_mk, mass]
      split_ifs <;> norm_num)

private theorem along_cont (t a : Branch) (hne : t ≠ a) :
    ContinuousAt (fun s ↦ along s a) t := by
  obtain ⟨i, hi⟩ := Function.ne_iff.mp hne
  have he : ∀ᶠ s in 𝓝 t, pref s (i + 1) = pref t (i + 1) :=
    (pref_cont _).continuousAt.eventually ((isOpen_discrete {_}).eventually_mem rfl)
  have he' : ∀ᶠ s in 𝓝 t, along s a = along t a := by
    filter_upwards [he] with s hs
    ext n
    change mass s ⟨n, pref a n⟩ = mass t ⟨n, pref a n⟩
    have h : pref s n = pref a n ↔ pref t n = pref a n := by
      by_cases hn : n ≤ i + 1
      · rw [show pref s n = pref t n from
          pref_eq.mpr fun k hk ↦ pref_eq.mp hs k (hk.trans_le hn)]
      have hlt : i < n := by omega
      exact iff_of_false
        (fun h ↦ hi ((pref_eq.mp hs i (Nat.lt_succ_self i)).symm.trans (pref_eq.mp h i hlt)))
        (fun h ↦ hi (pref_eq.mp h i hlt))
    simp only [mass, h]
  exact tendsto_const_nhds.congr' (he'.mono fun _ h ↦ h.symm)

/-- One product coordinate for each node and one bounded sequence for each marked branch. -/
abbrev Ambient := (Node → ℝ) × (Index → ℕ →ᵇ ℝ)

/-- The indicator of a single branch together with its traces. -/
def atom (t : Branch) : Ambient := (mass t, fun i ↦ along t (label i))

/-- The span of branch indicators in the product space. -/
abbrev Space := ↥(Submodule.span ℝ (range atom))

/-- The individual branch indicator in the span. -/
def e (t : Branch) : Space := ⟨atom t, Submodule.subset_span (mem_range_self _)⟩

/-- The topology is induced from a product of real topological vector spaces. -/
theorem tvs : RealVectorTopologySpace Space := vectorTopology

instance : Nontrivial Space :=
  ⟨e (fun _ ↦ true), 0, fun h ↦ by
    have he := congrArg (fun x : Space ↦ x.val.1 ⟨0, pref (fun _ ↦ true) 0⟩) h
    change mass (fun _ ↦ true) ⟨0, pref (fun _ ↦ true) 0⟩ = 0 at he
    simp [mass] at he⟩

private theorem e_cont {t : Branch} (ht : t ∉ range label) : ContinuousAt e t := by
  apply tendsto_subtype_rng.mpr
  exact (continuous_pi mass_cont).continuousAt.prodMk_nhds
    (continuousAt_pi.mpr fun i ↦ along_cont _ _ (fun h ↦ ht ⟨i, h.symm⟩))

/-- Read the mass assigned to the length n prefix of a branch. -/
def read (x : Space) (t : Branch) (n : ℕ) := x.val.1 ⟨n, pref t n⟩

private theorem cont_read (n : ℕ) :
    Continuous (fun p : Space × Branch ↦ read p.1 p.2 n) := by
  apply continuous_iff_continuousAt.mpr
  intro p
  have he : ∀ᶠ z : Space × Branch in 𝓝 p, pref z.2 n = pref p.2 n :=
    ((pref_cont _).comp continuous_snd).continuousAt.eventually
      ((isOpen_discrete {_}).eventually_mem rfl)
  have h : Continuous (fun z : Space × Branch ↦ read z.1 p.2 n) :=
    (continuous_apply _).comp (continuous_subtypeVal.comp continuous_fst).fst
  exact (h.tendsto p).congr' (he.mono fun z hz ↦ by simp [read, hz])

private theorem trace (x : Space) (i : Index) (n : ℕ) : x.val.2 i n = read x (label i) n := by
  obtain ⟨x, hx⟩ := x
  change x.2 i n = x.1 ⟨n, pref (label i) n⟩
  induction hx using Submodule.span_induction with
  | mem x h => obtain ⟨t, rfl⟩ := h; rfl
  | zero => rfl
  | add x y _ _ hx hy => exact congrArg₂ (· + ·) hx hy
  | smul a x _ hx => exact congrArg (a * ·) hx

private theorem child {t u s : Branch} {n : ℕ}
    (hp : pref t n = pref u n) (hn : t n ≠ u n) :
    mass s ⟨n, pref t n⟩ =
      mass s ⟨n + 1, pref t (n + 1)⟩ + mass s ⟨n + 1, pref u (n + 1)⟩ := by
  have step (a : Branch) : pref s (n + 1) = pref a (n + 1) ↔ pref s n = pref a n ∧ s n = a n := by
    simp only [pref_eq, Nat.lt_succ_iff]
    exact ⟨fun h ↦ ⟨fun i hi ↦ h i hi.le, h n le_rfl⟩,
      fun h i hi ↦ hi.eq_or_lt.elim (fun he ↦ he.symm ▸ h.2) (fun he ↦ h.1 i he)⟩
  simp only [mass, step, ← hp]
  have h : s n = t n ∨ s n = u n := by
    cases hs : s n <;> cases ht : t n <;> cases hu : u n <;> simp_all
  rcases h with h | h
  · simp [h, hn]
  · simp [h, hn.symm]

private theorem split_mass (x : Space) {t u : Branch} {n : ℕ}
    (hp : pref t n = pref u n) (hn : t n ≠ u n) :
    read x t n = read x t (n + 1) + read x u (n + 1) := by
  obtain ⟨x, hx⟩ := x
  change x.1 ⟨n, pref t n⟩ = x.1 ⟨n + 1, pref t (n + 1)⟩ + x.1 ⟨n + 1, pref u (n + 1)⟩
  induction hx using Submodule.span_induction with
  | mem x h => obtain ⟨s, rfl⟩ := h; exact child hp hn
  | zero => exact (zero_add _).symm
  | add x y _ _ hx hy => exact (congrArg₂ (· + ·) hx hy).trans (add_add_add_comm _ _ _ _)
  | smul a x _ hx => exact (congrArg (a * ·) hx).trans (mul_add _ _ _)

private def Good (x : Space) (t : Branch) : Prop :=
  ∀ n, read x t n ∈ Icc (11 / 8 : ℝ) (13 / 8)

private def obstacle : Set Space := {x | ∃ t, ∀ n, 1 ≤ read x t n}ᶜ

private theorem cozero : IsCozero obstacle := by
  let F : Set ((Node → ℝ) × Branch) := {p | ∀ n, 1 ≤ p.1 ⟨n, pref p.2 n⟩}
  have hf : IsClosed F := by
    unfold F
    rw [ofPred_forall]
    refine isClosed_iInter fun n ↦ isClosed_le continuous_const ?_
    apply continuous_iff_continuousAt.mpr
    intro p
    have he : ∀ᶠ z : (Node → ℝ) × Branch in 𝓝 p, pref z.2 n = pref p.2 n :=
      ((pref_cont _).comp continuous_snd).continuousAt.eventually
        ((isOpen_discrete {_}).eventually_mem rfl)
    exact (((continuous_apply ⟨n, pref p.2 n⟩).comp continuous_fst).tendsto p).congr'
      (he.mono fun z hz ↦ by simp [hz])
  have hz := isZeroSet_of_closed_perfectlyNormal (isClosedMap_fst_of_compactSpace _ hf)
  unfold IsCozero obstacle
  rw [compl_compl]
  convert hz.preimage (continuous_subtypeVal (p := fun x ↦ x ∈ Submodule.span ℝ (range atom))).fst
    using 1
  ext x
  exact ⟨fun ⟨t, ht⟩ ↦ ⟨(x.val.1, t), ht, rfl⟩,
    by rintro ⟨⟨y, t⟩, h, he⟩; change y = x.val.1 at he; subst y; exact ⟨t, h⟩⟩

private theorem chosen {V : Set Space} (hd : Dense (obstacle ∪ V)) (a : Index) :
    ∃ x ∈ V, Good x (label a) := by
  let y := (3 / 2 : ℝ) • e (label a)
  let f (x : Space) := x.val.2 a
  have hf : Continuous f := (continuous_apply a).comp continuous_subtypeVal.snd
  let W := f ⁻¹' Metric.ball (f y) (1 / 8)
  have hw : IsOpen W := Metric.isOpen_ball.preimage hf
  obtain ⟨x, hx, hx'⟩ := dense_iff_inter_open.mp hd W hw ⟨y, Metric.mem_ball_self (by norm_num)⟩
  have hg : Good x (label a) := by
    intro n
    have h := (BoundedContinuousFunction.dist_coe_le_dist n).trans_lt
      (show dist (f x) (f y) < 1 / 8 from hx)
    have he : f y n = 3 / 2 := by
      change (3 / 2 : ℝ) * mass (label a) ⟨n, pref (label a) n⟩ = _
      simp [mass]
    rw [he, Real.dist_eq, abs_lt] at h
    rw [← trace]
    change f x n ∈ Icc (11 / 8 : ℝ) (13 / 8)
    constructor <;> linarith [h.1, h.2]
  refine ⟨x, hx'.resolve_left (fun hn ↦ hn ⟨label a, fun n ↦ ?_⟩), hg⟩
  exact le_trans (by norm_num) (hg n).1

private def flipBit (t : Branch) (n : ℕ) : Branch := Function.update t n (!t n)

private theorem flip_ne (t : Branch) (n : ℕ) :
    pref (flipBit t n) (n + 1) ≠ pref t (n + 1) := by
  intro h
  have he := pref_eq.mp h n (Nat.lt_succ_self n)
  simp [flipBit] at he

private def shift (x : Space) (t : Branch) (n : ℕ) :=
  x + (2 / 3 : ℝ) • (e (flipBit t n) - e t)

private theorem shift_read (x : Space) (t s : Branch) (n k : ℕ) :
    read (shift x t n) s k = read x s k +
      2 / 3 * (mass (flipBit t n) ⟨k, pref s k⟩ - mass t ⟨k, pref s k⟩) := rfl

private theorem shift_mem {x : Space} {t : Branch} (hg : Good x t) (n : ℕ) :
    shift x t n ∈ obstacle := by
  rintro ⟨u, hu⟩
  by_cases h : ∃ j ≤ n, t j ≠ u j
  · let i := Nat.find h
    obtain ⟨hi, hne⟩ : i ≤ n ∧ t i ≠ u i := Nat.find_spec h
    have hp : pref t i = pref u i := pref_eq.mpr fun j hj ↦
      Classical.byContradiction fun hn ↦ Nat.find_min h hj ⟨hj.le.trans hi, hn⟩
    have he := split_mass x hp hne
    have hu' := hu (i + 1)
    rw [shift_read] at hu'
    have hb : read x u (i + 1) ≤ 1 / 4 := by
      linarith [(hg i).2, (hg (i + 1)).1]
    have hm : mass (flipBit t n) ⟨i + 1, pref u (i + 1)⟩ ≤ 1 := by
      unfold mass; split <;> norm_num
    have hp' : 0 ≤ mass t ⟨i + 1, pref u (i + 1)⟩ := by
      unfold mass; split <;> norm_num
    linarith
  · have hp : pref t (n + 1) = pref u (n + 1) := by
      push Not at h
      exact pref_eq.mpr fun i hi ↦ h i (Nat.le_of_lt_succ hi)
    have hu' := hu (n + 1)
    rw [shift_read, show read x u (n + 1) = read x t (n + 1) by simp [read, hp]] at hu'
    simp only [mass, ← hp, ite_eq_right (flip_ne t n), ite_true] at hu'
    linarith [(hg (n + 1)).2]

private theorem contAdd (E : Type) [TopologicalSpace E] [AddCommGroup E] [IsTopologicalAddGroup E] :
    ContinuousAdd E := inferInstance

local instance : ContinuousAdd Space := contAdd Space

private theorem shift_limit {E : Type} [TopologicalSpace E] [AddCommGroup E] [Module ℝ E]
    [IsTopologicalAddGroup E] [ContinuousSMul ℝ E] {f : ℕ → E} {y : E}
    (x : E) (h : Tendsto f atTop (𝓝 y)) :
    Tendsto (fun n ↦ x + (2 / 3 : ℝ) • (f n - y)) atTop (𝓝 x) := by
  simpa only [sub_self, smul_zero, add_zero] using
    (tendsto_const_nhds (x := x)).add
      ((tendsto_const_nhds (x := (2 / 3 : ℝ))).smul (h.sub (tendsto_const_nhds (x := y))))

private theorem unmarked {x : Space} {t : Branch} (ht : t ∉ range label) (hg : Good x t) :
    x ∈ closure obstacle := by
  have hf : Tendsto (flipBit t) atTop (𝓝 t) := by
    apply tendsto_pi_nhds.mpr
    intro i
    apply tendsto_const_nhds.congr'
    filter_upwards [eventually_gt_atTop i] with n hn
    exact (Function.update_of_ne hn.ne _ _).symm
  have hh : Tendsto (shift x t) atTop (𝓝 x) :=
    shift_limit x ((e_cont ht).tendsto.comp hf)
  exact mem_closure_of_tendsto hh (Eventually.of_forall (shift_mem hg))

private theorem represent (x : Space) :
    ∃ m : ℕ, ∃ c : Fin m → ℝ, ∃ b : Fin m → Branch, ∑ i, c i • e (b i) = x := by
  classical
  obtain ⟨z, hz, he⟩ := Submodule.mem_span_set.mp x.property
  let f := Fintype.equivFin ↥z.support
  choose b hb using fun y : z.support ↦ (show ∃ t, atom t = y.val from hz y.property)
  refine ⟨_, fun i ↦ z (f.symm i).val, fun i ↦ b (f.symm i), Subtype.ext ?_⟩
  rw [Submodule.coe_sum]
  simp only [Submodule.coe_smul_of_tower, e, hb]
  exact (f.symm.sum_comp (fun y ↦ z y.val • y.val)).trans
    ((Finset.sum_finset_coe _ z.support).trans he)

private abbrev Params (m M : ℕ) := Branch × (Fin m → Icc (-(M : ℝ)) (M : ℝ)) × (Fin m → Branch)

private def eval {m M : ℕ} (p : Params m M) : Space :=
  ∑ i, (p.2.1 i).val • e (p.2.2 i)

private theorem param (t : Branch) (x : Space) :
    ∃ k : ℕ × ℕ, ∃ p : Params k.1 k.2, p.1 = t ∧ eval p = x := by
  obtain ⟨m, c, b, hc⟩ := represent x
  obtain ⟨M, hM⟩ := exists_nat_gt (∑ i, |c i|)
  have hb (i : Fin m) : c i ∈ Icc (-(M : ℝ)) (M : ℝ) :=
    abs_le.mp ((Finset.single_le_sum (fun j _ ↦ abs_nonneg (c j))
      (Finset.mem_univ i)).trans hM.le)
  exact ⟨(m, M), (t, (fun i ↦ ⟨_, hb i⟩), b), rfl, hc⟩

private theorem parameters (hMA : SetTheory.MartinsAxiomKappa ℵ₁)
    {m M : ℕ} {S : Set (Params m M)} (hs : ¬S.Countable) (hit : InjOn Prod.fst S)
    {F : Set Space} (hf : IsClosed F) (h : ∀ p ∈ S, eval p ∈ F ∧ Good (eval p) p.1) :
    (F ∩ closure obstacle).Nonempty := by
  let b (i : Fin m) (p : Params m M) := p.2.2 i
  have hb (i) : Continuous (b i) := (continuous_apply i).comp continuous_snd.snd
  obtain ⟨K, p, hp, ht, hloc⟩ :=
    generic hMA S hs Prod.fst continuous_fst hit b hb
  have he : ContinuousAt (fun q : K ↦ eval q.val) p := by
    refine tendsto_finsetSum _ (f := fun i (q : K) ↦
      (q.val.2.1 i).val • e (b i q.val)) (a := fun i ↦ (p.val.2.1 i).val • e (b i p.val))
      (fun i _ ↦ ?_)
    have hc : Continuous (fun q : K ↦ (q.val.2.1 i).val) :=
      continuous_subtypeVal.comp ((continuous_apply i).comp continuous_subtypeVal.snd.fst)
    refine (hc.tendsto _).smul ?_
    by_cases ha : b i p.val ∈ range label
    · exact tendsto_const_nhds.congr' ((hloc i ha).mono fun q hq ↦ congrArg e hq.symm)
    exact (e_cont ha).tendsto.comp (((hb i).comp continuous_subtypeVal).tendsto p)
  refine ⟨eval p.val, hf.closure_subset (he.continuousWithinAt.mem_closure hp
    (fun _ hx ↦ (h _ hx).1)), unmarked ht ?_⟩
  intro n
  have hread : ContinuousAt (fun q : K ↦ read (eval q.val) q.val.1 n) p :=
    (cont_read n).continuousAt.comp (he.prodMk_nhds continuous_subtypeVal.fst.continuousAt)
  exact isClosed_Icc.closure_subset (hread.continuousWithinAt.mem_closure hp
    (fun _ hx ↦ (h _ hx).2 n))

private theorem choose_params {V : Set Space} (hv : IsCozero V) (hd : Dense (obstacle ∪ V)) :
    ∃ m M : ℕ, ∃ S : Set (Params m M), ¬S.Countable ∧ InjOn Prod.fst S ∧
      ∃ F : Set Space, IsClosed F ∧ F ⊆ V ∧ ∀ p ∈ S, eval p ∈ F ∧ Good (eval p) p.1 := by
  have hg : IsGδ Vᶜ := by
    obtain ⟨f, hf, he⟩ := hv
    rw [← he]
    exact isClosed_singleton.isGδ.preimage hf
  obtain ⟨W, ho, he⟩ := hg.eq_iInter_nat
  have he' : V = ⋃ i, (W i)ᶜ := by rw [← compl_iInter, ← he, compl_compl]
  have hh (a : Index) : ∃ k : ℕ × ℕ × ℕ, ∃ p : Params k.2.1 k.2.2,
      p.1 = label a ∧ eval p ∈ (W k.1)ᶜ ∧ Good (eval p) p.1 := by
    obtain ⟨x, hx, hx'⟩ := chosen hd a
    obtain ⟨k, p, ha, he⟩ := param (label a) x
    rw [he'] at hx
    obtain ⟨i, hi⟩ := mem_iUnion.mp hx
    exact ⟨(i, k), p, ha, by rwa [he], by rwa [he, ha]⟩
  let S (k : ℕ × ℕ × ℕ) := {a : Index | ∃ p : Params k.2.1 k.2.2,
      p.1 = label a ∧ eval p ∈ (W k.1)ᶜ ∧ Good (eval p) p.1}
  have hex : ∃ k, ¬(S k).Countable := by
    by_contra! h
    exact not_countable_univ (α := Index) ((countable_iUnion h).mono
      fun a _ ↦ mem_iUnion.mpr (hh a))
  obtain ⟨k, hk⟩ := hex
  choose p hp using fun a : S k ↦ a.property
  have hi : Function.Injective p := by
    intro a b he
    apply Subtype.ext
    apply label.injective
    rw [← (hp a).1, ← (hp b).1, he]
  refine ⟨k.2.1, k.2.2, range p, ?_, ?_, (W k.1)ᶜ, (ho k.1).isClosed_compl, ?_, ?_⟩
  · intro hc
    have : Countable (range p) := hc.to_subtype
    have : Countable (S k) := (hi.codRestrict (fun a ↦ mem_range_self a)).countable
    exact hk (countable_coe_iff.mp this)
  · rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ h
    have he : a = b := Subtype.ext (label.injective ((hp a).1.symm.trans (h.trans (hp b).1)))
    rw [he]
  · exact (subset_iUnion _ k.1).trans he'.symm.le
  · exact forall_mem_range.mpr fun a ↦ (hp a).2

/-- Under Martin's axiom at aleph one the branch space fails cozero complementation. -/
theorem not_cozero (hMA : SetTheory.MartinsAxiomKappa ℵ₁) :
    ¬CozeroComplementedSpace Space := by
  intro h
  obtain ⟨V, hv, hd, hden⟩ := h.out _ cozero
  obtain ⟨_, _, _, hs, hi, _, hf, hs', h⟩ := choose_params hv hden
  obtain ⟨x, hx, hc⟩ := parameters hMA hs hi hf h
  obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp hc V hv.isOpen (hs' hx)
  exact disjoint_left.mp hd hy' hy

private theorem nocut {E : Type} [TopologicalSpace E] [AddCommGroup E] [Module ℝ E]
    [IsTopologicalAddGroup E] [ContinuousSMul ℝ E] (f : Bool → E)
    (h : ∀ a b : ℝ, a • f true + b • f false = 0 → a = 0 ∧ b = 0) : ¬HasCutPoint E := by
  have hl : LinearIndependent ℝ f := by
    apply Fintype.linearIndependent_iff.mpr
    intro g hg b
    rw [Fintype.sum_bool] at hg
    cases b
    · exact (h _ _ hg).2
    · exact (h _ _ hg).1
  exact CutMore.vector (lt_of_lt_of_le (by simp) hl.cardinal_le_rank)

/-- The indicators of the two constant branches are linearly independent. -/
theorem no_cut : ¬HasCutPoint Space := by
  apply nocut (fun b ↦ e (fun _ ↦ b))
  intro a b h
  have he (d : Bool) :=
    congrArg (fun x : Space ↦ x.val.1 ⟨1, pref (fun _ ↦ d) 1⟩) h
  have he' (d : Bool) : a * mass (fun _ ↦ true) ⟨1, pref (fun _ ↦ d) 1⟩ +
      b * mass (fun _ ↦ false) ⟨1, pref (fun _ ↦ d) 1⟩ = 0 := he d
  have hn : pref (fun _ ↦ true) 1 ≠ pref (fun _ ↦ false) 1 := by
    intro he
    exact (by decide : true ≠ false) (congrFun he 0)
  exact ⟨by simpa [mass, hn.symm] using he' true, by simpa [mass, hn] using he' false⟩

end TopologyByExample.BranchVectors

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.DiscreteSupportExtension
section _Consolidated_002

/-!
# Finite support extensions of discrete spaces

Every point has a smallest open neighborhood, which is regular open. At a vertex it is
determined by the inclusion of finite supports. Each original point and the empty vertex
are isolated. The original points witness the size of any basis.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Topology TopologicalSpace Set Cardinal

namespace TopologyByExample.FiniteSupportExtension

variable {Y : Type*} [TopologicalSpace Y]

/-- A discrete space is anticompact, so its finite support extension is too. -/
theorem anticompact_of_discrete [DiscreteTopology Y] :
    AnticompactSpace (FiniteSupportExtension Y) := by
  have : AnticompactSpace Y := ⟨fun _ h ↦ h.finite_of_discrete⟩
  infer_instance

/-- A finite support extension over a discrete space has open arbitrary intersections. -/
theorem alexandrov_of_discrete [DiscreteTopology Y] :
    AlexandrovDiscrete (FiniteSupportExtension Y) :=
  ⟨fun _ h ↦ isOpen_iff.mpr ⟨isOpen_discrete _, fun F hF x hx ↦
    mem_sInter.mpr fun U hU ↦ (isOpen_iff.mp (h U hU)).2 F (mem_sInter.mp hF U hU) x hx⟩⟩

private theorem isolated_mem {X : Type*} [TopologicalSpace X] {x : X} {U : Set X}
    (hx : IsOpen {x}) (h : x ∈ closure U) : x ∈ U := by
  obtain ⟨y, hxy, hy⟩ := mem_closure_iff.mp h {x} hx rfl
  exact (mem_singleton_iff.mp hxy) ▸ hy

/-- The original points remain isolated if the underlying space is discrete. -/
theorem isOpen_base_singleton [DiscreteTopology Y] (y : Y) :
    IsOpen ({base y} : Set (FiniteSupportExtension Y)) := by
  simpa using isOpenEmbedding_base.isOpenMap {y} (isOpen_discrete _)

/-- The minimal open neighborhood of each point is regular open. -/
theorem semiregular_of_discrete [DiscreteTopology Y] :
    SemiregularSpace (FiniteSupportExtension Y) := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds
    (fun U hu ↦ (show IsRegularOpen U from hu).isOpen) ?_⟩
  rintro (y | F) U hu ho
  · have h := isOpen_base_singleton y
    refine ⟨{base y}, subset_antisymm ?_ h.subset_interior_closure, rfl,
      singleton_subset_iff.mpr hu⟩
    rintro (z | G) hz
    · exact isolated_mem (isOpen_base_singleton z) (interior_subset hz)
    · have hb := (isOpen_iff.mp isOpen_interior).2 G hz (vertex ∅) (by simp)
      have he := isolated_mem isOpen_empty_vertex (interior_subset hb)
      cases mem_singleton_iff.mp he
  · let V := {x : FiniteSupportExtension Y | support x ⊆ F}
    have hv : IsOpen V := isOpen_iff.mpr ⟨isOpen_discrete _,
      fun _ hG _ h ↦ Finset.Subset.trans h hG⟩
    refine ⟨V, subset_antisymm ?_ hv.subset_interior_closure, Finset.Subset.refl _,
      fun x hx ↦ (isOpen_iff.mp ho).2 F hu x hx⟩
    rintro (z | G) hz
    · exact isolated_mem (isOpen_base_singleton z) (interior_subset hz)
    intro z h
    have hb := (isOpen_iff.mp isOpen_interior).2 G hz (base z)
      (Finset.singleton_subset_iff.mpr h)
    have he : support (base z) ⊆ F :=
      isolated_mem (isOpen_base_singleton z) (interior_subset hb)
    exact Finset.singleton_subset_iff.mp he

/-- The extension of an uncountable space cannot be Lindelöf. -/
theorem not_lindelof [Uncountable Y] : ¬LindelofSpace (FiniteSupportExtension Y) := by
  intro h
  have hc : Set.univ ⊆ ⋃ A : Finset Y, chart A := by
    rintro (y | F) _
    · exact mem_iUnion.mpr ⟨∅, trivial⟩
    · exact mem_iUnion.mpr ⟨F, Finset.Subset.refl _⟩
  obtain ⟨s, hs, hcov⟩ := isLindelof_univ.elim_countable_subcover chart isOpen_chart hc
  have he : (⋃ A ∈ s, (A : Set Y)) = Set.univ := by
    refine eq_univ_of_forall fun y ↦ ?_
    obtain ⟨A, ha, hA⟩ := mem_iUnion₂.mp (hcov (mem_univ (vertex {y})))
    exact mem_iUnion₂.mpr ⟨A, ha, Finset.singleton_subset_iff.mp hA⟩
  exact not_countable (countable_univ_iff.mp (he ▸ hs.biUnion fun A _ ↦ A.finite_toSet.countable))

/-- The original isolated points yield a disjoint open family. -/
theorem not_ccc_of_discrete [DiscreteTopology Y] [Uncountable Y] :
    ¬∀ S : Set (Set (FiniteSupportExtension Y)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  intro h
  let f (y : Y) := ({base y} : Set (FiniteSupportExtension Y))
  have hi : Function.Injective f := by
    intro x y e
    exact base.inj (Set.singleton_injective e)
  apply not_countable (α := Y)
  apply countable_univ_iff.mp
  apply countable_of_injective_of_countable_image hi.injOn
  rw [image_univ]
  apply h
  · rintro _ ⟨y, rfl⟩
    exact ⟨isOpen_base_singleton y, singleton_nonempty _⟩
  rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ hxy
  exact disjoint_singleton.mpr (fun he ↦ hxy (congrArg singleton he))

/-- A basis must contain each isolated singleton in the original discrete subspace. -/
theorem not_weight_of_discrete [DiscreteTopology Y] (h : 𝔠 < #Y) :
    ¬WeightAtMostContinuum (FiniteSupportExtension Y) := by
  intro hw
  obtain ⟨B, hb, hcard⟩ := hw.out
  have hmem (y : Y) : ({base y} : Set (FiniteSupportExtension Y)) ∈ B := by
    obtain ⟨V, hv, hy, hs⟩ := hb.exists_subset_of_mem_open (mem_singleton _)
      (isOpen_base_singleton y)
    exact subset_antisymm hs (singleton_subset_iff.mpr hy) ▸ hv
  let f : Y → B := fun y ↦ ⟨{base y}, hmem y⟩
  have hi : Function.Injective f := fun _ _ he ↦
    base.inj (Set.singleton_injective (congrArg Subtype.val he))
  exact h.not_ge ((mk_le_of_injective hi).trans hcard)

/-- Over an infinite discrete space countable compactness would force finiteness. -/
theorem not_countablyCompact_of_discrete [DiscreteTopology Y] [Infinite Y] :
    ¬CountablyCompactSpace (FiniteSupportExtension Y) := by
  intro h
  have := anticompact_of_discrete (Y := Y)
  have := UltraconnectedSpace.seqCompact_of_countablyCompact (X := FiniteSupportExtension Y)
  exact not_finite_iff_infinite.mpr (inferInstance : Infinite (FiniteSupportExtension Y))
    finite_of_anticompactSpace_of_seqCompactSpace

end TopologyByExample.FiniteSupportExtension

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.DispersionTailSolomonScattered
section _Consolidated_003

/-!
# The dispersion tail over Solomon's scattered space

Applying `TopologyByExample.DispersionTail` to `TopologyByExample.SolomonScattered` produces a
ZFC example of a `T₀`, non-`T₁`, non-normal, strongly connected, scattered, non-countably
metacompact space with a closed dispersion point that is neither locally connected nor path
connected.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample

/-- The dispersion tail over Solomon's scattered space. -/
abbrev DispersionTailSolomonScattered : Type := DispersionTail SolomonScattered

namespace DispersionTailSolomonScattered

/-- `DispersionTailSolomonScattered` is nonempty. -/
theorem nonempty : Nonempty DispersionTailSolomonScattered := inferInstance

/-- `DispersionTailSolomonScattered` is nontrivial. -/
theorem nontrivial : Nontrivial DispersionTailSolomonScattered := inferInstance

/-- `DispersionTailSolomonScattered` is `T₀`. -/
theorem t0Space : T0Space DispersionTailSolomonScattered := inferInstance

/-- `DispersionTailSolomonScattered` is not `T₁`. -/
theorem not_t1Space : ¬T1Space DispersionTailSolomonScattered := DispersionTail.not_t1Space

/-- `DispersionTailSolomonScattered` is not normal. -/
theorem not_normalSpace : ¬NormalSpace DispersionTailSolomonScattered :=
  DispersionTail.not_normalSpace

/-- `DispersionTailSolomonScattered` has a closed point. -/
theorem hasClosedPoint : HasClosedPoint DispersionTailSolomonScattered := inferInstance

/-- `DispersionTailSolomonScattered` is strongly connected. -/
theorem stronglyConnectedSpace : StronglyConnectedSpace DispersionTailSolomonScattered :=
  inferInstance

/-- `DispersionTailSolomonScattered` has a dispersion point. -/
theorem hasDispersionPoint : HasDispersionPoint DispersionTailSolomonScattered := inferInstance

/-- `DispersionTailSolomonScattered` is not locally connected. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace DispersionTailSolomonScattered :=
  DispersionTail.not_locallyConnectedSpace

/-- `DispersionTailSolomonScattered` is not path connected. -/
theorem not_pathPreconnectedSpace : ¬PathPreconnectedSpace DispersionTailSolomonScattered :=
  DispersionTail.not_pathPreconnectedSpace

/-- `DispersionTailSolomonScattered` is scattered. -/
theorem scatteredSpace : ScatteredSpace DispersionTailSolomonScattered :=
  DispersionTail.scatteredSpace_iff.mpr SolomonScattered.scatteredSpace

/-- `DispersionTailSolomonScattered` is not countably metacompact. -/
theorem not_countablyMetacompactSpace :
    ¬CountablyMetacompactSpace DispersionTailSolomonScattered :=
  DispersionTail.not_countablyMetacompactSpace_of_not
    SolomonScattered.not_countablyMetacompactSpace

end DispersionTailSolomonScattered

end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.FilippovDisk
section _Consolidated_004

/-!
# Filippov's blown-up disk under CH

Under the continuum hypothesis, fix a Luzin subset `L` of the open unit disk `B(0, 1) ⊆ ℂ`.
Replacing every point `p ∈ L` by the unit circle `S¹` of approach directions yields a closed
subspace `FilippovDisk hCH` of `D̄ × (L → S¹)`, where `D̄ = closedBall (0 : ℂ) 1`:
$$
F(L) = \bigl\{(q, \omega) \in \overline{D} \times (L \to S^1) :
  \forall p \in L,\; \|q - p\| \cdot \omega(p) = q - p\bigr\}.
$$

## Main results

* `TopologyByExample.FilippovDisk.compactSpace`, `t2Space`, `paracompactSpace`: `F(L)` is a closed
  subspace of a compact Hausdorff product.
* `TopologyByExample.FilippovDisk.not_metrizableSpace`: `F(L)` is not second countable (as `L` is
  uncountable), hence not metrizable.
* `TopologyByExample.FilippovDisk.hereditarilyLindelofSpace`,
  `TopologyByExample.FilippovDisk.perfectlyNormalSpace`: using the Luzin property of `L`, every
  open subspace of `F(L)` is Lindelöf, so `F(L)` is hereditarily Lindelöf and hence perfectly
  normal.
* `TopologyByExample.FilippovDisk.pathConnectedSpace`,
  `TopologyByExample.FilippovDisk.locallyPathConnectedSpace`,
  `TopologyByExample.FilippovDisk.connectedSpace`,
  `TopologyByExample.FilippovDisk.injectivelyPathConnectedSpace`,
  `TopologyByExample.FilippovDisk.locallyInjectivelyPathConnectedSpace`: every straight line segment
  in `D̄`
  meets `L` countably and lifts to a continuous path in `F(L)` traversing a semicircle on each
  encountered fibre, yielding path-connectedness and local path-connectedness.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample

namespace FilippovDiskConstructions

/-! ### Ambient spaces and Luzin set in the open unit disk -/

/-- The open unit disk in `ℂ`. -/
abbrev OpenDisk : Type := Metric.ball (0 : ℂ) 1

/-- The closed unit disk in `ℂ`. -/
abbrev ClosedDisk : Type := Metric.closedBall (0 : ℂ) 1

/-- The unit circle in `ℂ`. -/
abbrev S1 : Type := Metric.sphere (0 : ℂ) 1

theorem baireSpace_openDisk : BaireSpace OpenDisk := by
  refine ⟨fun U hUo hUd ↦ ?_⟩
  let V : ℕ → Set ℂ := fun n ↦
    (Subtype.val '' U n) ∪ (closure (Metric.ball (0 : ℂ) 1))ᶜ
  have hVo : ∀ n, IsOpen (V n) := fun n ↦
    (Metric.isOpen_ball.isOpenEmbedding_subtypeVal.isOpenMap _ (hUo n)).union
      isClosed_closure.isOpen_compl
  have hVd : ∀ n, Dense (V n) := fun n ↦ by
    rw [dense_iff_inter_open]
    intro W hWo hWne
    by_cases hhit : (W ∩ Metric.ball (0 : ℂ) 1).Nonempty
    · have hW'o : IsOpen (Subtype.val ⁻¹' W : Set OpenDisk) := hWo.preimage continuous_subtypeVal
      have hW'ne : (Subtype.val ⁻¹' W : Set OpenDisk).Nonempty := by
        obtain ⟨z, hzW, hzB⟩ := hhit
        exact ⟨⟨z, hzB⟩, hzW⟩
      obtain ⟨x, hxW, hxU⟩ := (dense_iff_inter_open.mp (hUd n)) _ hW'o hW'ne
      exact ⟨x.val, hxW, Or.inl ⟨x, hxU, rfl⟩⟩
    · have hdisj : Disjoint W (Metric.ball (0 : ℂ) 1) :=
        Set.disjoint_iff_inter_eq_empty.mpr (Set.not_nonempty_iff_eq_empty.mp hhit)
      have hdisj_cl : Disjoint W (closure (Metric.ball (0 : ℂ) 1)) :=
        hdisj.closure_right hWo
      obtain ⟨z, hzW⟩ := hWne
      exact ⟨z, hzW, Or.inr (disjoint_left.mp hdisj_cl hzW)⟩
  have hI : Dense (⋂ n, V n) := dense_iInter_of_isOpen hVo hVd
  rw [dense_iff_inter_open]
  intro W hWo hWne
  have hWo' : IsOpen (Subtype.val '' W) :=
    Metric.isOpen_ball.isOpenEmbedding_subtypeVal.isOpenMap _ hWo
  obtain ⟨z, ⟨x, hxW, rfl⟩, hzI⟩ := (dense_iff_inter_open.mp hI) _ hWo' (hWne.image _)
  refine ⟨x, hxW, mem_iInter.mpr fun n ↦ ?_⟩
  rcases mem_iInter.mp hzI n with ⟨y, hyU, hyx⟩ | hcompl
  · exact Subtype.ext hyx ▸ hyU
  · exact (hcompl (subset_closure x.property)).elim

theorem perfectSpace_openDisk : PerfectSpace OpenDisk := by
  refine ⟨fun x _ ↦ ?_⟩
  rw [accPt_iff_nhds]
  intro s hs
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp hs
  have hxlt : ‖x.val‖ < 1 := by
    have h := Metric.mem_ball.mp x.property
    rwa [dist_zero_right] at h
  let δ : ℝ := min (ε / 2) ((1 - ‖x.val‖) / 2)
  have hδpos : 0 < δ := lt_min (by linarith) (by linarith)
  have hyB : x.val + (δ : ℂ) ∈ Metric.ball (0 : ℂ) 1 := by
    rw [Metric.mem_ball, dist_zero_right]
    have h1 : ‖x.val + (δ : ℂ)‖ ≤ ‖x.val‖ + ‖(δ : ℂ)‖ := norm_add_le _ _
    have h2 : ‖(δ : ℂ)‖ = δ := by rw [Complex.norm_real, Real.norm_of_nonneg hδpos.le]
    have h3 : δ ≤ (1 - ‖x.val‖) / 2 := min_le_right _ _
    linarith
  let y : OpenDisk := ⟨x.val + (δ : ℂ), hyB⟩
  refine ⟨y, ⟨hball ?_, trivial⟩, ?_⟩
  · change dist y.val x.val < ε
    rw [dist_eq_norm]
    have hsub : y.val - x.val = (δ : ℂ) := by simp [y]
    rw [hsub, Complex.norm_real, Real.norm_of_nonneg hδpos.le]
    calc δ ≤ ε / 2 := min_le_left _ _
      _ < ε := by linarith
  · intro hyx
    have : (δ : ℂ) = 0 := by
      have hval := congrArg Subtype.val hyx
      dsimp [y] at hval
      linear_combination hval
    have hδ0 : δ = 0 := Complex.ofReal_eq_zero.mp this
    linarith

/-- A chosen Luzin subset of the open unit disk `OpenDisk` under CH. -/
def luzinOpenDisk (hCH : continuum.{0} = aleph 1) : Set OpenDisk :=
  have : BaireSpace OpenDisk := baireSpace_openDisk
  have : PerfectSpace OpenDisk := perfectSpace_openDisk
  have : Nonempty OpenDisk := ⟨⟨0, Metric.mem_ball_self zero_lt_one⟩⟩
  (LuzinCH.exists_isLuzinSet (X := OpenDisk) hCH).choose

theorem isLuzinSet_luzinOpenDisk (hCH : continuum.{0} = aleph 1) :
    IsLuzinSet (luzinOpenDisk hCH) := by
  have : BaireSpace OpenDisk := baireSpace_openDisk
  have : PerfectSpace OpenDisk := perfectSpace_openDisk
  have : Nonempty OpenDisk := ⟨⟨0, Metric.mem_ball_self zero_lt_one⟩⟩
  exact (LuzinCH.exists_isLuzinSet (X := OpenDisk) hCH).choose_spec

/-- The Luzin subset viewed as a subset of `ℂ` inside `Metric.ball (0 : ℂ) 1`. -/
def luzinSet (hCH : continuum.{0} = aleph 1) : Set ℂ :=
  Subtype.val '' luzinOpenDisk hCH

theorem luzinSet_subset_ball (hCH : continuum.{0} = aleph 1) :
    luzinSet hCH ⊆ Metric.ball (0 : ℂ) 1 := by
  rintro _ ⟨x, _, rfl⟩
  exact x.property

theorem luzinSet_not_countable (hCH : continuum.{0} = aleph 1) :
    ¬(luzinSet hCH).Countable := fun hc ↦
  (isLuzinSet_luzinOpenDisk hCH).not_countable
    (countable_of_injective_of_countable_image Subtype.val_injective.injOn hc)

theorem luzinSet_countable_inter_isNowhereDense (hCH : continuum.{0} = aleph 1)
    {E : Set ℂ} (hE : IsNowhereDense E) :
    (luzinSet hCH ∩ E).Countable := by
  have hE' : IsNowhereDense (Subtype.val ⁻¹' E : Set OpenDisk) := by
    rw [IsNowhereDense]
    ext x
    simp only [mem_empty_iff_false, iff_false]
    intro hx
    have hsub : closure (Subtype.val ⁻¹' E : Set OpenDisk) ⊆ Subtype.val ⁻¹' closure E :=
      continuous_subtypeVal.closure_preimage_subset E
    have hx' : x ∈ interior (Subtype.val ⁻¹' closure E : Set OpenDisk) :=
      interior_mono hsub hx
    have hopen : IsOpen (Subtype.val '' interior (Subtype.val ⁻¹' closure E : Set OpenDisk)) :=
      Metric.isOpen_ball.isOpenEmbedding_subtypeVal.isOpenMap _ isOpen_interior
    have hsub2 :
        Subtype.val '' interior (Subtype.val ⁻¹' closure E : Set OpenDisk) ⊆ closure E := by
      rintro _ ⟨y, hy, rfl⟩
      exact (interior_subset hy : y ∈ Subtype.val ⁻¹' closure E)
    have hmem : x.val ∈ interior (closure E) :=
      interior_maximal hsub2 hopen ⟨x, hx', rfl⟩
    rw [hE] at hmem
    exact hmem
  have hc := (isLuzinSet_luzinOpenDisk hCH).countable_inter _ hE'.isMeagre
  have heq : luzinSet hCH ∩ E = Subtype.val '' (luzinOpenDisk hCH ∩ Subtype.val ⁻¹' E) := by
    ext z
    constructor
    · rintro ⟨⟨x, hxL, rfl⟩, hzE⟩
      exact ⟨x, ⟨hxL, hzE⟩, rfl⟩
    · rintro ⟨x, ⟨hxL, hxE⟩, rfl⟩
      exact ⟨⟨x, hxL, rfl⟩, hxE⟩
  rw [heq]
  exact hc.image _

/-! ### Unit-direction helper -/

/-- Unit direction `(q - p) / ‖q - p‖` in `S1` for `q ≠ p`. -/
def unitDir (p q : ℂ) (h : q ≠ p) : S1 :=
  ⟨(q - p) / ((‖q - p‖ : ℝ) : ℂ), by
    rw [Metric.mem_sphere, dist_zero_right, norm_div, Complex.norm_real,
      Real.norm_of_nonneg (norm_nonneg _)]
    exact div_self (norm_ne_zero_iff.mpr (sub_ne_zero.mpr h))⟩

@[simp]
theorem unitDir_val (p q : ℂ) (h : q ≠ p) :
    (unitDir p q h).val = (q - p) / ((‖q - p‖ : ℝ) : ℂ) := rfl

theorem norm_mul_unitDir (p q : ℂ) (h : q ≠ p) :
    ((‖q - p‖ : ℝ) : ℂ) * (unitDir p q h).val = q - p := by
  have hne : ((‖q - p‖ : ℝ) : ℂ) ≠ 0 :=
    Complex.ofReal_ne_zero.mpr (norm_ne_zero_iff.mpr (sub_ne_zero.mpr h))
  simp [unitDir, mul_div_cancel₀ _ hne]

theorem unitDir_eq_of_eq {p q : ℂ} {u : S1} (h : q ≠ p)
    (heq : ((‖q - p‖ : ℝ) : ℂ) * u.val = q - p) :
    u = unitDir p q h := by
  have hne : ((‖q - p‖ : ℝ) : ℂ) ≠ 0 :=
    Complex.ofReal_ne_zero.mpr (norm_ne_zero_iff.mpr (sub_ne_zero.mpr h))
  apply Subtype.ext
  rw [unitDir_val, eq_div_iff hne, mul_comm]
  exact heq

theorem unitDir_add_smul_pos (p : ℂ) (u : S1) {t : ℝ} (ht : 0 < t) :
    ∃ hne : p + (t : ℂ) * u.val ≠ p, unitDir p (p + (t : ℂ) * u.val) hne = u := by
  have hu : ‖u.val‖ = 1 := by simp
  have hne : p + (t : ℂ) * u.val ≠ p := by
    intro heq
    have hmul : (t : ℂ) * u.val = 0 := by linear_combination heq
    rcases mul_eq_zero.mp hmul with ht0 | hu0
    · exact ht.ne' (Complex.ofReal_eq_zero.mp ht0)
    · rw [hu0, norm_zero] at hu; norm_num at hu
  refine ⟨hne, ?_⟩
  symm
  refine unitDir_eq_of_eq hne ?_
  have hsub : p + (t : ℂ) * u.val - p = (t : ℂ) * u.val := by ring
  rw [hsub, norm_mul, Complex.norm_real, Real.norm_of_nonneg ht.le, hu, mul_one]

/-- The point `1 : ℂ` on the unit circle `S1`. -/
def oneS1 : S1 := ⟨1, by simp⟩

/-- The boundary point `1 : ℂ` in `ClosedDisk`. -/
def oneDisk : ClosedDisk := ⟨1, by simp⟩

theorem oneDisk_notMem_ball : oneDisk.val ∉ Metric.ball (0 : ℂ) 1 := by
  simp [oneDisk]

/-! ### The Filippov blown-up disk carrier -/

/-- The Filippov blown-up disk subset of `ClosedDisk × (L → S1)`. -/
def FilippovSet (L : Set ℂ) : Set (ClosedDisk × (L → S1)) :=
  { x | ∀ p : L, ((‖x.1.val - p.val‖ : ℝ) : ℂ) * (x.2 p).val = x.1.val - p.val }

theorem isClosed_filippovSet (L : Set ℂ) : IsClosed (FilippovSet L) := by
  have heq : FilippovSet L = ⋂ p : L,
      { x : ClosedDisk × (L → S1) |
        ((‖x.1.val - p.val‖ : ℝ) : ℂ) * (x.2 p).val = x.1.val - p.val } := by
    ext x
    simp [FilippovSet]
  rw [heq]
  refine isClosed_iInter fun p ↦ isClosed_eq ?_ ?_
  · exact (Complex.continuous_ofReal.comp
      ((continuous_subtypeVal.comp continuous_fst).sub continuous_const).norm).mul
      (continuous_subtypeVal.comp ((continuous_apply p).comp continuous_snd))
  · exact (continuous_subtypeVal.comp continuous_fst).sub continuous_const

/-- Lift a point `q ∈ ClosedDisk \ L` into `FilippovSet L`. -/
def liftOff {L : Set ℂ} (q : ClosedDisk) (hq : q.val ∉ L) : FilippovSet L :=
  ⟨(q, fun p ↦ unitDir p.val q.val (fun h ↦ hq (h ▸ p.property))),
    fun p ↦ norm_mul_unitDir p.val q.val (fun h ↦ hq (h ▸ p.property))⟩

/-- Lift a point `p ∈ L` with chosen direction `u ∈ S1` into `FilippovSet L`. -/
def liftOn {L : Set ℂ} (hL : L ⊆ Metric.ball (0 : ℂ) 1) (p : L) (u : S1) : FilippovSet L := by
  classical
  let q : ClosedDisk := ⟨p.val, Metric.ball_subset_closedBall (hL p.property)⟩
  refine ⟨(q, fun p' ↦ if h : p' = p then u
    else unitDir p'.val p.val (fun heq ↦ h (Subtype.ext heq.symm))), fun p' ↦ ?_⟩
  by_cases h : p' = p
  · subst h
    simp [q]
  · simp only [dite_eq_right h, q]
    exact norm_mul_unitDir p'.val p.val (fun heq ↦ h (Subtype.ext heq.symm))

/-- Continuous projection `FilippovSet L → ClosedDisk`. -/
def proj {L : Set ℂ} (z : FilippovSet L) : ClosedDisk := z.val.1

theorem continuous_proj {L : Set ℂ} : Continuous (proj (L := L)) :=
  continuous_fst.comp continuous_subtypeVal

theorem coord_eq_unitDir {L : Set ℂ} (z : FilippovSet L) (p : L) (h : z.val.1.val ≠ p.val) :
    z.val.2 p = unitDir p.val z.val.1.val h :=
  unitDir_eq_of_eq h (z.property p)

/-- Two points of `FilippovSet L` with the same projection outside `L` are equal. -/
theorem eq_of_proj_eq_of_notMem {L : Set ℂ} {z₁ z₂ : FilippovSet L}
    (hproj : z₁.val.1 = z₂.val.1) (hL : z₁.val.1.val ∉ L) : z₁ = z₂ := by
  apply Subtype.ext
  apply Prod.ext hproj
  funext p
  have h1 : z₁.val.1.val ≠ p.val := fun h ↦ hL (h ▸ p.property)
  have h2 : z₂.val.1.val ≠ p.val := by rw [← hproj]; exact h1
  rw [coord_eq_unitDir z₁ p h1, coord_eq_unitDir z₂ p h2]
  apply Subtype.ext
  simp [unitDir, hproj]

theorem eq_liftOn {L : Set ℂ} (hL : L ⊆ Metric.ball (0 : ℂ) 1) {z : FilippovSet L}
    {p : L} (hz : z.val.1.val = p.val) :
    z = liftOn hL p (z.val.2 p) := by
  classical
  apply Subtype.ext
  apply Prod.ext
  · exact Subtype.ext hz
  · funext p'
    dsimp [liftOn]
    by_cases h : p' = p
    · subst h; simp
    · simp only [dite_eq_right h]
      have hne : z.val.1.val ≠ p'.val := by
        rw [hz]
        exact fun heq ↦ h (Subtype.ext heq.symm)
      rw [coord_eq_unitDir z p' hne]
      apply Subtype.ext
      simp [unitDir, hz]

/-! ### Compactness, separation, non-metrizability -/

theorem compactSpace_filippovSet (L : Set ℂ) : CompactSpace (FilippovSet L) :=
  isCompact_iff_compactSpace.mp (isClosed_filippovSet L).isCompact

theorem not_secondCountable_filippovSet {L : Set ℂ} (hL : L ⊆ Metric.ball (0 : ℂ) 1)
    (hLunc : ¬L.Countable) : ¬SecondCountableTopology (FilippovSet L) := by
  intro _
  obtain ⟨ℬ, hℬcnt, -, hℬ⟩ := exists_countable_basis (FilippovSet L)
  let W : L → Set (FilippovSet L) := fun p ↦ { z | 0 < (z.val.2 p).val.re }
  have hWo : ∀ p : L, IsOpen (W p) := fun p ↦
    isOpen_lt continuous_const
      (Complex.continuous_re.comp
        (continuous_subtypeVal.comp ((continuous_apply p).comp
          (continuous_snd.comp continuous_subtypeVal))))
  have hxW : ∀ p : L, liftOn hL p oneS1 ∈ W p := fun p ↦ by
    classical
    change 0 < ((if h : p = p then oneS1 else _).val).re
    simp [oneS1]
  have hB : ∀ p : L, ∃ B ∈ ℬ, liftOn hL p oneS1 ∈ B ∧ B ⊆ W p := fun p ↦
    hℬ.isOpen_iff.mp (hWo p) _ (hxW p)
  choose B hBmem hxB hBW using hB
  have hBinj : Function.Injective B := by
    intro p₁ p₂ hB12
    by_contra hne
    have h1 : liftOn hL p₁ oneS1 ∈ W p₂ := hBW p₂ (hB12 ▸ hxB p₁)
    have h2 : liftOn hL p₂ oneS1 ∈ W p₁ := hBW p₁ (hB12.symm ▸ hxB p₂)
    have hp12 : p₁.val ≠ p₂.val := fun h ↦ hne (Subtype.ext h)
    have hval1 : ((liftOn hL p₁ oneS1).val.2 p₂).val =
        (p₁.val - p₂.val) / ((‖p₁.val - p₂.val‖ : ℝ) : ℂ) := by
      classical
      change (if h : p₂ = p₁ then oneS1 else unitDir p₂.val p₁.val _).val = _
      rw [dite_eq_right (Ne.symm hne)]
      rfl
    have hval2 : ((liftOn hL p₂ oneS1).val.2 p₁).val =
        (p₂.val - p₁.val) / ((‖p₂.val - p₁.val‖ : ℝ) : ℂ) := by
      classical
      change (if h : p₁ = p₂ then oneS1 else unitDir p₁.val p₂.val _).val = _
      rw [dite_eq_right hne]
      rfl
    change 0 < ((liftOn hL p₁ oneS1).val.2 p₂).val.re at h1
    change 0 < ((liftOn hL p₂ oneS1).val.2 p₁).val.re at h2
    rw [hval1, Complex.div_ofReal_re, Complex.sub_re] at h1
    rw [hval2, Complex.div_ofReal_re, Complex.sub_re] at h2
    have hpos1 : 0 < ‖p₁.val - p₂.val‖ := norm_pos_iff.mpr (sub_ne_zero.mpr hp12)
    have hpos2 : 0 < ‖p₂.val - p₁.val‖ := norm_pos_iff.mpr (sub_ne_zero.mpr hp12.symm)
    have hlt1 : 0 < p₁.val.re - p₂.val.re := (div_pos_iff_of_pos_right hpos1).mp h1
    have hlt2 : 0 < p₂.val.re - p₁.val.re := (div_pos_iff_of_pos_right hpos2).mp h2
    linarith
  have : Countable ℬ := hℬcnt.to_subtype
  have hLcnt : Countable L :=
    Function.Injective.countable (f := fun p : L ↦ (⟨B p, hBmem p⟩ : ℬ))
      (fun p₁ p₂ h ↦ hBinj (congrArg Subtype.val h))
  exact hLunc (countable_coe_iff.mp hLcnt)

/-! ### Open sectors and hereditary Lindelöfness -/

/-- Open sector neighbourhood of `{p} × A` of radius `r` in `FilippovSet L`. -/
def sectorNbhd {L : Set ℂ} (p : L) (A : Set S1) (r : ℝ) : Set (FilippovSet L) :=
  { z | z.val.1.val ∈ Metric.ball p.val r ∧ z.val.2 p ∈ A }

theorem isOpen_sectorNbhd {L : Set ℂ} (p : L) {A : Set S1} (hA : IsOpen A) (r : ℝ) :
    IsOpen (sectorNbhd p A r) :=
  (Metric.isOpen_ball.preimage (continuous_subtypeVal.comp continuous_proj)).inter
    (hA.preimage ((continuous_apply p).comp (continuous_snd.comp continuous_subtypeVal)))

/-- The corresponding open Euclidean sector in `ℂ` centred at `p`. -/
def planeSector (p : ℂ) (A : Set S1) (r : ℝ) : Set ℂ :=
  { q : ℂ | q ∈ Metric.ball p r ∧ ∃ h : q ≠ p, unitDir p q h ∈ A }

theorem isOpen_planeSector (p : ℂ) {A : Set S1} (hA : IsOpen A) (r : ℝ) :
    IsOpen (planeSector p A r) := by
  rw [isOpen_iff_mem_nhds]
  intro q ⟨hqB, hqne, hqA⟩
  have hcont : ContinuousAt (fun w : ℂ ↦ (w - p) / ((‖w - p‖ : ℝ) : ℂ)) q := by
    refine (continuousAt_id.sub continuousAt_const).div
      (Complex.continuous_ofReal.continuousAt.comp
        (continuousAt_id.sub continuousAt_const).norm) ?_
    exact Complex.ofReal_ne_zero.mpr (norm_ne_zero_iff.mpr (sub_ne_zero.mpr hqne))
  obtain ⟨V, hVo, hVA⟩ := isOpen_induced_iff.mp hA
  have hmemV : (q - p) / ((‖q - p‖ : ℝ) : ℂ) ∈ V := by
    have : unitDir p q hqne ∈ Subtype.val ⁻¹' V := hVA ▸ hqA
    exact this
  have hnhds1 : Metric.ball p r ∈ 𝓝 q := Metric.isOpen_ball.mem_nhds hqB
  have hnhds2 : ({p}ᶜ : Set ℂ) ∈ 𝓝 q := isClosed_singleton.isOpen_compl.mem_nhds hqne
  have hnhds3 : (fun w : ℂ ↦ (w - p) / ((‖w - p‖ : ℝ) : ℂ)) ⁻¹' V ∈ 𝓝 q :=
    hcont.preimage_mem_nhds (hVo.mem_nhds hmemV)
  refine Filter.mem_of_superset (Filter.inter_mem hnhds1 (Filter.inter_mem hnhds2 hnhds3)) ?_
  rintro w ⟨hwB, hwne, hwV⟩
  refine ⟨hwB, hwne, ?_⟩
  rw [← hVA]
  exact hwV

theorem mem_sectorNbhd_of_mem_planeSector {L : Set ℂ} {p : L} {A : Set S1} {r : ℝ}
    {z : FilippovSet L} (hz : z.val.1.val ∈ planeSector p.val A r) :
    z ∈ sectorNbhd p A r := by
  obtain ⟨hzB, hzne, hzA⟩ := hz
  refine ⟨hzB, ?_⟩
  rwa [coord_eq_unitDir z p hzne]

theorem planeSector_inter_ball_nonempty {p c : ℂ} {A : Set S1} {r δ : ℝ}
    (hA : A.Nonempty) (hr : 0 < r) (hp : p ∈ Metric.ball c δ) :
    (planeSector p A r ∩ Metric.ball c δ).Nonempty := by
  obtain ⟨u, huA⟩ := hA
  have hpc : dist p c < δ := Metric.mem_ball.mp hp
  let t : ℝ := min (r / 2) ((δ - dist p c) / 2)
  have ht : 0 < t := lt_min (by linarith) (by linarith)
  obtain ⟨hne, hdir⟩ := unitDir_add_smul_pos p u ht
  have hu : ‖u.val‖ = 1 := by simp
  refine ⟨p + (t : ℂ) * u.val, ⟨⟨?_, hne, ?_⟩, ?_⟩⟩
  · rw [Metric.mem_ball, dist_eq_norm]
    have hsub : p + (t : ℂ) * u.val - p = (t : ℂ) * u.val := by ring
    rw [hsub, norm_mul, Complex.norm_real, Real.norm_of_nonneg ht.le, hu, mul_one]
    exact lt_of_le_of_lt (min_le_left _ _) (by linarith)
  · rw [hdir]; exact huA
  · rw [Metric.mem_ball]
    have hdp : dist (p + (t : ℂ) * u.val) p = t := by
      rw [dist_eq_norm]
      have hsub : p + (t : ℂ) * u.val - p = (t : ℂ) * u.val := by ring
      rw [hsub, norm_mul, Complex.norm_real, Real.norm_of_nonneg ht.le, hu, mul_one]
    have htri := dist_triangle (p + (t : ℂ) * u.val) p c
    have htle : t ≤ (δ - dist p c) / 2 := min_le_right _ _
    linarith

/-- Every point `z ∈ W` of an open set `W ⊆ FilippovSet L` has either a disk preimage
neighbourhood (when `proj z ∉ L`) or a sector neighbourhood (when `proj z ∈ L`) inside `W`. -/
theorem exists_basic_nbhd_subset {L : Set ℂ} {W : Set (FilippovSet L)} (hW : IsOpen W)
    {z : FilippovSet L} (hz : z ∈ W) :
    (z.val.1.val ∉ L → ∃ r > 0, proj ⁻¹' (Subtype.val ⁻¹' Metric.ball z.val.1.val r) ⊆ W) ∧
    (∀ p : L, z.val.1.val = p.val →
      ∃ (A : Set S1) (r : ℝ), IsOpen A ∧ z.val.2 p ∈ A ∧ 0 < r ∧ sectorNbhd p A r ⊆ W) := by
  obtain ⟨U, hUo, hUW⟩ := isOpen_induced_iff.mp hW
  have hzU : z.val ∈ U := by rw [← mem_preimage, hUW]; exact hz
  rw [isOpen_prod_iff] at hUo
  obtain ⟨V₁, V₂, hV₁o, hV₂o, hz₁, hz₂, hVsub⟩ := hUo z.val.1 z.val.2 hzU
  obtain ⟨r₀, hr₀, hr₀sub⟩ := Metric.isOpen_iff.mp hV₁o z.val.1 hz₁
  rw [isOpen_pi_iff] at hV₂o
  obtain ⟨I, T, hTo, hTsub⟩ := hV₂o z.val.2 hz₂
  have hother : ∀ p' : L, p' ∈ I → p'.val ≠ z.val.1.val →
      ∃ δ > 0, ∀ q : ℂ, q ∈ Metric.ball z.val.1.val δ →
        ∃ hq : q ≠ p'.val, unitDir p'.val q hq ∈ T p' := by
    intro p' hp'I hne
    have hcont : ContinuousAt
        (fun w : ℂ ↦ (w - p'.val) / ((‖w - p'.val‖ : ℝ) : ℂ)) z.val.1.val := by
      refine (continuousAt_id.sub continuousAt_const).div
        (Complex.continuous_ofReal.continuousAt.comp
          (continuousAt_id.sub continuousAt_const).norm) ?_
      exact Complex.ofReal_ne_zero.mpr (norm_ne_zero_iff.mpr (sub_ne_zero.mpr (Ne.symm hne)))
    obtain ⟨G, hGo, hGT⟩ := isOpen_induced_iff.mp (hTo p' hp'I).1
    have hzT : z.val.2 p' ∈ T p' := (hTo p' hp'I).2
    have hzG : (z.val.1.val - p'.val) / ((‖z.val.1.val - p'.val‖ : ℝ) : ℂ) ∈ G := by
      have h1 : unitDir p'.val z.val.1.val (Ne.symm hne) ∈ Subtype.val ⁻¹' G := by
        rw [hGT, ← coord_eq_unitDir z p' (Ne.symm hne)]
        exact hzT
      exact h1
    have hnhds : ({p'.val}ᶜ : Set ℂ) ∩
        ((fun w : ℂ ↦ (w - p'.val) / ((‖w - p'.val‖ : ℝ) : ℂ)) ⁻¹' G) ∈ 𝓝 z.val.1.val :=
      Filter.inter_mem (isClosed_singleton.isOpen_compl.mem_nhds (Ne.symm hne))
        (hcont.preimage_mem_nhds (hGo.mem_nhds hzG))
    obtain ⟨δ, hδ, hδsub⟩ := Metric.mem_nhds_iff.mp hnhds
    refine ⟨δ, hδ, fun q hq ↦ ?_⟩
    obtain ⟨hqne, hqG⟩ := hδsub hq
    refine ⟨hqne, ?_⟩
    rw [← hGT]
    exact hqG
  have hrad : ∀ S : Finset L, (∀ p' ∈ S, p' ∈ I ∧ p'.val ≠ z.val.1.val) →
      ∃ r > 0, r ≤ r₀ ∧ ∀ p' ∈ S, ∀ q : ℂ, q ∈ Metric.ball z.val.1.val r →
        ∃ hq : q ≠ p'.val, unitDir p'.val q hq ∈ T p' := by
    intro S
    classical
    induction S using Finset.induction with
    | empty => intro _; exact ⟨r₀, hr₀, le_rfl, fun _ h ↦ (Finset.notMem_empty _ h).elim⟩
    | @insert a S ha ih =>
      intro hS
      obtain ⟨r₁, hr₁, hr₁le, hr₁spec⟩ := ih fun p' hp' ↦ hS p' (Finset.mem_insert_of_mem hp')
      obtain ⟨haI, hane⟩ := hS a (Finset.mem_insert_self a S)
      obtain ⟨δ, hδ, hδspec⟩ := hother a haI hane
      refine ⟨min r₁ δ, lt_min hr₁ hδ, (min_le_left _ _).trans hr₁le, fun p' hp' q hq ↦ ?_⟩
      rcases Finset.mem_insert.mp hp' with rfl | hp'S
      · exact hδspec q (Metric.ball_subset_ball (min_le_right _ _) hq)
      · exact hr₁spec p' hp'S q (Metric.ball_subset_ball (min_le_left _ _) hq)
  constructor
  · intro hznotL
    obtain ⟨r, hr, hrle, hrspec⟩ :=
      hrad I fun p' hp' ↦ ⟨hp', fun h ↦ hznotL (h ▸ p'.property)⟩
    refine ⟨r, hr, fun w hw ↦ ?_⟩
    rw [← hUW]
    refine hVsub (mk_mem_prod (hr₀sub (Metric.ball_subset_ball hrle hw)) (hTsub ?_))
    intro p' hp'
    obtain ⟨hqne, hqT⟩ := hrspec p' hp' w.val.1.val hw
    rwa [coord_eq_unitDir w p' hqne]
  · intro p hzp
    classical
    let S := I.erase p
    obtain ⟨r, hr, hrle, hrspec⟩ := hrad S fun p' hp' ↦ by
      obtain ⟨hp'ne, hp'I⟩ := Finset.mem_erase.mp hp'
      exact ⟨hp'I, fun h ↦ hp'ne (Subtype.ext (h.trans hzp))⟩
    let A : Set S1 := if hp : p ∈ I then T p else Set.univ
    have hAo : IsOpen A := by
      dsimp [A]; split_ifs with hp
      · exact (hTo p hp).1
      · exact isOpen_univ
    have hzA : z.val.2 p ∈ A := by
      dsimp [A]; split_ifs with hp
      · exact (hTo p hp).2
      · trivial
    refine ⟨A, r, hAo, hzA, hr, fun w hw ↦ ?_⟩
    have hwB : w.val.1.val ∈ Metric.ball z.val.1.val r := hzp.symm ▸ hw.1
    rw [← hUW]
    refine hVsub (mk_mem_prod (hr₀sub (Metric.ball_subset_ball hrle hwB)) (hTsub ?_))
    intro p' hp'
    by_cases hp'p : p' = p
    · subst hp'p
      have hwA : w.val.2 p' ∈ A := hw.2
      have hp'I : p' ∈ I := Finset.mem_coe.mp hp'
      dsimp [A] at hwA
      rw [ite_eq_left hp'I] at hwA
      exact hwA
    · obtain ⟨hqne, hqT⟩ := hrspec p' (Finset.mem_erase.mpr ⟨hp'p, hp'⟩) w.val.1.val hwB
      rwa [coord_eq_unitDir w p' hqne]

theorem hereditarilyLindelofSpace_filippovSet (hCH : continuum.{0} = aleph 1) :
    HereditarilyLindelofSpace (FilippovSet (luzinSet hCH)) := by
  classical
  set L := luzinSet hCH
  have hopen_cov : ∀ {ι : Type} (U : ι → Set (FilippovSet L)), (∀ i, IsOpen (U i)) →
      ∃ C : Set ι, C.Countable ∧ (⋃ i ∈ C, U i) = ⋃ i, U i := by
    intro ι U hUo
    obtain ⟨ℬ_S1, hℬS1_cnt, -, hℬS1⟩ := exists_countable_basis S1
    obtain ⟨ℬ_D, hℬD_cnt, -, hℬD⟩ := exists_countable_basis ClosedDisk
    let 𝒟 : Set (Set ClosedDisk) := { B ∈ ℬ_D | ∃ i, proj ⁻¹' B ⊆ U i }
    have h𝒟cnt : 𝒟.Countable := hℬD_cnt.mono fun _ h ↦ h.1
    choose iD hiD using fun B : 𝒟 ↦ B.property.2
    let C₁ : Set ι := range iD
    have hC₁cnt : C₁.Countable := by
      have : Countable 𝒟 := h𝒟cnt.to_subtype
      exact countable_range iD
    let 𝒜 : Set (Set S1) := { A ∈ ℬ_S1 | A.Nonempty }
    have h𝒜cnt : 𝒜.Countable := hℬS1_cnt.mono fun _ h ↦ h.1
    have hpair : ∀ (A : 𝒜) (k : ℕ),
        ∃ C : Set ι, C.Countable ∧
          ∀ p : L, (∃ i, sectorNbhd p A.val (1 / (k + 1 : ℝ)) ⊆ U i) →
            sectorNbhd p A.val (1 / (k + 1 : ℝ)) ⊆ ⋃ i ∈ C, U i := by
      intro A k
      let r : ℝ := 1 / (k + 1 : ℝ)
      have hr : 0 < r := by positivity
      have hAo : IsOpen A.val := hℬS1.isOpen A.property.1
      let M : Set L := { p : L | ∃ i, sectorNbhd p A.val r ⊆ U i }
      choose iM hiM using fun p : M ↦ p.property
      let G : Set ℂ := ⋃ p : M, planeSector p.val.val A.val r
      have hGlin : IsLindelof G := HereditarilyLindelofSpace.isLindelof G
      obtain ⟨C_M, hC_M_cnt, hC_M_cov⟩ :=
        hGlin.elim_countable_subcover (fun p : M ↦ planeSector p.val.val A.val r)
          (fun p ↦ isOpen_planeSector p.val.val hAo r) subset_rfl
      let E : Set ℂ := { q : ℂ | ∃ p : M, p.val.val = q ∧ q ∉ G }
      have hE_nd : IsNowhereDense E := by
        rw [IsNowhereDense]
        ext c
        simp only [mem_empty_iff_false, iff_false]
        intro hc
        obtain ⟨δ, hδ, hδsub⟩ := Metric.isOpen_iff.mp isOpen_interior c hc
        have hball_cl : Metric.ball c δ ⊆ closure E := hδsub.trans interior_subset
        obtain ⟨q, hqE, hqB⟩ :=
          (mem_closure_iff_nhds_basis Metric.nhds_basis_ball).mp
            (hball_cl (Metric.mem_ball_self hδ)) δ hδ
        obtain ⟨p, rfl, _⟩ := hqE
        obtain ⟨w, hwS, hwB⟩ := planeSector_inter_ball_nonempty A.property.2 hr hqB
        have hw_open : IsOpen (planeSector p.val.val A.val r ∩ Metric.ball c δ) :=
          (isOpen_planeSector p.val.val hAo r).inter Metric.isOpen_ball
        have hw_cl : w ∈ closure E := hball_cl hwB
        obtain ⟨e, heI, heE⟩ :=
          (mem_closure_iff_nhds.mp hw_cl) _ (hw_open.mem_nhds ⟨hwS, hwB⟩)
        obtain ⟨_, _, henotG⟩ := heE
        exact henotG (mem_iUnion.mpr ⟨p, heI.1⟩)
      have hE_subL : E ⊆ L := by rintro _ ⟨p, rfl, _⟩; exact p.val.property
      have hE_cnt : E.Countable := by
        have h := luzinSet_countable_inter_isNowhereDense hCH hE_nd
        rwa [inter_eq_right.mpr hE_subL] at h
      let M_rem : Set M := { p : M | p.val.val ∉ G }
      have hM_rem_cnt : M_rem.Countable := by
        have hinj : Function.Injective (fun p : M ↦ p.val.val) :=
          fun p₁ p₂ h ↦ Subtype.ext (Subtype.ext h)
        refine countable_of_injective_of_countable_image hinj.injOn ?_
        refine hE_cnt.mono ?_
        rintro _ ⟨p, hp, rfl⟩
        exact ⟨p, rfl, hp⟩
      let C : Set ι := (iM '' C_M) ∪ (iM '' M_rem)
      refine ⟨C, (hC_M_cnt.image _).union (hM_rem_cnt.image _), fun p hpM ↦ ?_⟩
      let pm : M := ⟨p, hpM⟩
      by_cases hpG : p.val ∈ G
      · intro z hz
        by_cases hzp : z.val.1.val = p.val
        · obtain ⟨p', hp'C, hp'sec⟩ := mem_iUnion₂.mp (hC_M_cov hpG)
          refine mem_iUnion₂.mpr ⟨iM p', Or.inl ⟨p', hp'C, rfl⟩, hiM p' ?_⟩
          exact mem_sectorNbhd_of_mem_planeSector (hzp.symm ▸ hp'sec)
        · have hz_sec : z.val.1.val ∈ planeSector p.val A.val r :=
            ⟨hz.1, hzp, by rw [← coord_eq_unitDir z p hzp]; exact hz.2⟩
          have hzG : z.val.1.val ∈ G := mem_iUnion.mpr ⟨pm, hz_sec⟩
          obtain ⟨p', hp'C, hp'sec⟩ := mem_iUnion₂.mp (hC_M_cov hzG)
          refine mem_iUnion₂.mpr ⟨iM p', Or.inl ⟨p', hp'C, rfl⟩, hiM p' ?_⟩
          exact mem_sectorNbhd_of_mem_planeSector hp'sec
      · refine subset_trans (hiM pm) ?_
        intro z hz
        exact mem_iUnion₂.mpr ⟨iM pm, Or.inr ⟨pm, hpG, rfl⟩, hz⟩
    choose C_Ak hC_Ak_cnt hC_Ak_cov using hpair
    let C : Set ι := C₁ ∪ ⋃ A : 𝒜, ⋃ k : ℕ, C_Ak A k
    have hCcnt : C.Countable := by
      have : Countable 𝒜 := h𝒜cnt.to_subtype
      exact hC₁cnt.union (countable_iUnion fun A ↦ countable_iUnion fun k ↦ hC_Ak_cnt A k)
    refine ⟨C, hCcnt, subset_antisymm (iUnion₂_subset fun i _ ↦ subset_iUnion U i) ?_⟩
    intro z hz
    obtain ⟨i, hzi⟩ := mem_iUnion.mp hz
    have hbasic := exists_basic_nbhd_subset (hUo i) hzi
    by_cases hzL : z.val.1.val ∈ L
    · let p : L := ⟨z.val.1.val, hzL⟩
      obtain ⟨A, r, hAo, hzA, hr, hsub⟩ := hbasic.2 p rfl
      obtain ⟨A₀, hA₀B, hzA₀, hA₀sub⟩ := hℬS1.isOpen_iff.mp hAo _ hzA
      obtain ⟨k, hk⟩ := exists_nat_one_div_lt hr
      let A' : 𝒜 := ⟨A₀, hA₀B, ⟨z.val.2 p, hzA₀⟩⟩
      have hsec_sub : sectorNbhd p A'.val (1 / (k + 1 : ℝ)) ⊆ U i := fun w hw ↦
        hsub ⟨Metric.ball_subset_ball hk.le hw.1, hA₀sub hw.2⟩
      have hz_sec : z ∈ sectorNbhd p A'.val (1 / (k + 1 : ℝ)) :=
        ⟨Metric.mem_ball_self (by positivity), hzA₀⟩
      obtain ⟨j, hjC, hzj⟩ := mem_iUnion₂.mp (hC_Ak_cov A' k p ⟨i, hsec_sub⟩ hz_sec)
      exact mem_iUnion₂.mpr ⟨j, Or.inr (mem_iUnion.mpr ⟨A', mem_iUnion.mpr ⟨k, hjC⟩⟩), hzj⟩
    · obtain ⟨r, hr, hsub⟩ := hbasic.1 hzL
      have hBo : IsOpen (Subtype.val ⁻¹' Metric.ball z.val.1.val r : Set ClosedDisk) :=
        Metric.isOpen_ball.preimage continuous_subtypeVal
      obtain ⟨B, hBB, hzB, hBsub⟩ := hℬD.isOpen_iff.mp hBo z.val.1 (Metric.mem_ball_self hr)
      have hB_sub : proj ⁻¹' B ⊆ U i := (preimage_mono hBsub).trans hsub
      let Bd : 𝒟 := ⟨B, hBB, ⟨i, hB_sub⟩⟩
      exact mem_iUnion₂.mpr ⟨iD Bd, Or.inl (mem_range_self Bd), hiD Bd hzB⟩
  exact .of_forall_isOpen fun W _ ↦ isLindelof_iff_countable_subcover.mpr fun U hUo hW ↦ by
    obtain ⟨C, hCcnt, hCeq⟩ := hopen_cov U hUo
    exact ⟨C, hCcnt, hCeq ▸ hW⟩

/-! ### Monotone Cantor-style reparametrisation for a countable subset of `(0, 1)` -/

/-- Helper constructing the left/right jump functions `hL_fn`, `hR_fn` for a countable
`S ⊆ (0, 1)` together with their monotonicity and one-sided approximation properties. -/
private theorem exists_jump_functions {S : Set ℝ} (hS01 : ∀ s ∈ S, 0 < s ∧ s < 1)
    (hScnt : S.Countable) :
    ∃ (M : ℝ) (w : S → ℝ) (hL_fn hR_fn : ℝ → ℝ),
      0 < M ∧
      (∀ s : S, 0 < w s) ∧
      hL_fn 0 = 0 ∧ hR_fn 0 = 0 ∧ hL_fn 1 = M ∧ hR_fn 1 = M ∧
      (∀ t, hL_fn t ≤ hR_fn t) ∧
      (∀ {t₁ t₂}, t₁ < t₂ → hR_fn t₁ < hL_fn t₂) ∧
      (∀ s : S, hR_fn s.val - hL_fn s.val = w s) ∧
      (∀ t₀ ∈ Set.Ioc (0 : ℝ) 1, ∀ ε > 0, ∃ t₁ ∈ Set.Ico (0 : ℝ) t₀, hL_fn t₀ - ε < hL_fn t₁) ∧
      (∀ t₀ ∈ Set.Ico (0 : ℝ) 1, ∀ ε > 0, ∃ t₁ ∈ Set.Ioc t₀ 1, hR_fn t₁ < hR_fn t₀ + ε) := by
  classical
  have : Countable S := hScnt.to_subtype
  obtain ⟨idx, hidx_inj⟩ := Countable.exists_injective_nat S
  let w : S → ℝ := fun s ↦ (1 / 2 : ℝ) ^ (idx s + 1)
  have hw_pos : ∀ s : S, 0 < w s := fun s ↦ by positivity
  have hw_sum : Summable w :=
    (summable_geometric_two.comp_injective Nat.succ_injective).comp_injective hidx_inj
  let ind : (S → Prop) → S → ℝ := fun P s ↦ if P s then w s else 0
  have hsum_ind : ∀ P : S → Prop, Summable (ind P) := fun P ↦
    Summable.of_nonneg_of_le
      (fun s ↦ by dsimp [ind]; by_cases h : P s <;> simp [h, (hw_pos s).le])
      (fun s ↦ by dsimp [ind]; by_cases h : P s <;> simp [h, (hw_pos s).le]) hw_sum
  let hL_fn : ℝ → ℝ := fun t ↦ t + ∑' s : S, ind (fun s ↦ s.val < t) s
  let hR_fn : ℝ → ℝ := fun t ↦ t + ∑' s : S, ind (fun s ↦ s.val ≤ t) s
  let M : ℝ := hR_fn 1
  have hL0 : hL_fn 0 = 0 := by
    simp only [hL_fn, zero_add]
    convert tsum_zero with s
    simp [ind, not_lt.mpr (hS01 s.val s.property).1.le]
  have hR0 : hR_fn 0 = 0 := by
    simp only [hR_fn, zero_add]
    convert tsum_zero with s
    simp [ind, not_le.mpr (hS01 s.val s.property).1]
  have hL1 : hL_fn 1 = M := by
    simp only [M, hL_fn, hR_fn]
    congr 1
    refine tsum_congr fun s ↦ ?_
    simp [ind, (hS01 s.val s.property).2, (hS01 s.val s.property).2.le]
  have hM_pos : 0 < M := by
    have hnn : (0 : ℝ) ≤ ∑' s : S, ind (fun s ↦ s.val ≤ 1) s :=
      tsum_nonneg fun s ↦ by dsimp [ind]; by_cases h : s.val ≤ 1 <;> simp [h, (hw_pos s).le]
    change 0 < 1 + _
    linarith
  have hL_le_R : ∀ t, hL_fn t ≤ hR_fn t := fun t ↦ by
    have hts : (∑' s : S, ind (fun s ↦ s.val < t) s) ≤
        ∑' s : S, ind (fun s ↦ s.val ≤ t) s :=
      (hsum_ind _).tsum_le_tsum (fun s ↦ by
        dsimp [ind]
        by_cases h1 : s.val < t
        · simp [h1, h1.le]
        · by_cases h2 : s.val ≤ t <;> simp [h1, h2, (hw_pos s).le]) (hsum_ind _)
    change t + _ ≤ t + _
    linarith
  have hR_lt_L : ∀ {t₁ t₂}, t₁ < t₂ → hR_fn t₁ < hL_fn t₂ := fun {t₁ t₂} hlt ↦ by
    have hts : (∑' s : S, ind (fun s ↦ s.val ≤ t₁) s) ≤
        ∑' s : S, ind (fun s ↦ s.val < t₂) s :=
      (hsum_ind _).tsum_le_tsum (fun s ↦ by
        dsimp [ind]
        by_cases h1 : s.val ≤ t₁
        · simp [h1, lt_of_le_of_lt h1 hlt]
        · by_cases h2 : s.val < t₂ <;> simp [h1, h2, (hw_pos s).le]) (hsum_ind _)
    change t₁ + _ < t₂ + _
    linarith
  have hR_sub_L : ∀ s : S, hR_fn s.val - hL_fn s.val = w s := fun s ↦ by
    have hdiff : hR_fn s.val - hL_fn s.val =
        ∑' s' : S, (ind (fun s' ↦ s'.val ≤ s.val) s' - ind (fun s' ↦ s'.val < s.val) s') := by
      have hts := (hsum_ind (fun s' : S ↦ s'.val ≤ s.val)).tsum_sub
        (hsum_ind (fun s' : S ↦ s'.val < s.val))
      change (s.val + _) - (s.val + _) = _
      linarith
    rw [hdiff, tsum_eq_single s]
    · simp [ind]
    · intro s' hs'
      have hne : s'.val ≠ s.val := fun h ↦ hs' (Subtype.ext h)
      by_cases hlt : s'.val < s.val
      · dsimp only [ind]
        rw [ite_eq_left hlt.le, ite_eq_left hlt, sub_self]
      · have hnle : ¬s'.val ≤ s.val := fun h ↦ hlt (lt_of_le_of_ne h hne)
        dsimp only [ind]
        rw [ite_eq_right hnle, ite_eq_right hlt, sub_self]
  have htail_eps : ∀ ε > 0, ∃ F : Finset S, ∑' s : S, ind (fun s ↦ s ∉ F) s < ε := by
    intro ε hε
    obtain ⟨F, hF⟩ := Metric.tendsto_atTop.mp (hw_sum.hasSum) ε hε
    refine ⟨F, ?_⟩
    have hadd := (hsum_ind (fun s : S ↦ s ∈ F)).tsum_add (hsum_ind (fun s : S ↦ s ∉ F))
    have hsum_eq : (∑' s : S, (ind (fun s ↦ s ∈ F) s + ind (fun s ↦ s ∉ F) s)) = ∑' s : S, w s :=
      tsum_congr fun s ↦ by dsimp [ind]; by_cases hs : s ∈ F <;> simp [hs]
    have hfin : (∑' s : S, ind (fun s ↦ s ∈ F) s) = ∑ s ∈ F, w s := by
      rw [tsum_eq_sum (s := F) (fun s hs ↦ by simp [ind, hs])]
      exact Finset.sum_congr rfl fun s hs ↦ by simp [ind, hs]
    have hdist := hF F subset_rfl
    rw [Real.dist_eq, abs_lt] at hdist
    linarith
  refine ⟨M, w, hL_fn, hR_fn, hM_pos, hw_pos, hL0, hR0, hL1, rfl, hL_le_R, hR_lt_L, hR_sub_L,
    ?_, ?_⟩
  · intro t₀ ⟨ht₀0, _⟩ ε hε
    obtain ⟨F, hF⟩ := htail_eps (ε / 2) (by linarith)
    let F_lt := F.filter (fun s : S ↦ s.val < t₀)
    let m₀ : ℝ := if h : F_lt.Nonempty then F_lt.sup' h Subtype.val else 0
    have hm₀_nonneg : 0 ≤ m₀ := by
      dsimp [m₀]; split_ifs with h
      · obtain ⟨s, hs⟩ := h
        exact le_trans (hS01 s.val s.property).1.le (Finset.le_sup' Subtype.val hs)
      · exact le_rfl
    have hm₀_lt : m₀ < t₀ := by
      dsimp [m₀]; split_ifs with h
      · exact (Finset.sup'_lt_iff h).mpr fun s hs ↦ (Finset.mem_filter.mp hs).2
      · exact ht₀0
    let t₁ : ℝ := max ((m₀ + t₀) / 2) (t₀ - ε / 2)
    have ht₁_nonneg : 0 ≤ t₁ := le_trans (by linarith) (le_max_left _ _)
    have ht₁_lt : t₁ < t₀ := max_lt (by linarith) (by linarith)
    refine ⟨t₁, ⟨ht₁_nonneg, ht₁_lt⟩, ?_⟩
    have hts_sub := (hsum_ind (fun s : S ↦ s.val < t₀)).tsum_sub
      (hsum_ind (fun s : S ↦ s.val < t₁))
    have hts_le : (∑' s : S, (ind (fun s ↦ s.val < t₀) s - ind (fun s ↦ s.val < t₁) s)) ≤
        ∑' s : S, ind (fun s ↦ s ∉ F) s := by
      refine ((hsum_ind _).sub (hsum_ind _)).tsum_le_tsum (fun s ↦ ?_) (hsum_ind _)
      dsimp [ind]
      by_cases hsF : s ∈ F
      · simp only [hsF, not_true_eq_false, ↓reduceIte]
        by_cases hst₀ : s.val < t₀
        · have hs_mem : s ∈ F_lt := Finset.mem_filter.mpr ⟨hsF, hst₀⟩
          have hs_le_m₀ : s.val ≤ m₀ := by
            dsimp [m₀]; rw [dite_eq_left ⟨s, hs_mem⟩]
            exact Finset.le_sup' Subtype.val hs_mem
          have hst₁ : s.val < t₁ := lt_of_le_of_lt hs_le_m₀
            (lt_of_lt_of_le (by linarith) (le_max_left _ _))
          simp [hst₀, hst₁]
        · have hst₁ : ¬s.val < t₁ := fun h ↦ hst₀ (h.trans ht₁_lt)
          simp [hst₀, hst₁]
      · simp only [hsF, not_false_eq_true, ↓reduceIte]
        by_cases hst₀ : s.val < t₀ <;> by_cases hst₁ : s.val < t₁ <;>
          simp only [hst₀, hst₁, ↓reduceIte] <;> linarith [hw_pos s]
    have ht01 : t₀ - t₁ ≤ ε / 2 := by linarith [le_max_right ((m₀ + t₀) / 2) (t₀ - ε / 2)]
    change t₀ + _ - ε < t₁ + _
    linarith
  · intro t₀ ⟨_, ht₀1⟩ ε hε
    obtain ⟨F, hF⟩ := htail_eps (ε / 2) (by linarith)
    let F_gt := F.filter (fun s : S ↦ t₀ < s.val)
    let m₀ : ℝ := if h : F_gt.Nonempty then F_gt.inf' h Subtype.val else 1
    have hm₀_le : m₀ ≤ 1 := by
      dsimp [m₀]; split_ifs with h
      · obtain ⟨s, hs⟩ := h
        exact le_trans (Finset.inf'_le Subtype.val hs) (hS01 s.val s.property).2.le
      · exact le_rfl
    have ht₀_lt : t₀ < m₀ := by
      dsimp [m₀]; split_ifs with h
      · exact (Finset.lt_inf'_iff h).mpr fun s hs ↦ (Finset.mem_filter.mp hs).2
      · exact ht₀1
    let t₁ : ℝ := min ((t₀ + m₀) / 2) (t₀ + ε / 2)
    have ht₁_le : t₁ ≤ 1 := le_trans (min_le_left _ _) (by linarith)
    have ht₀_lt_t₁ : t₀ < t₁ := lt_min (by linarith) (by linarith)
    refine ⟨t₁, ⟨ht₀_lt_t₁, ht₁_le⟩, ?_⟩
    have hts_sub := (hsum_ind (fun s : S ↦ s.val ≤ t₁)).tsum_sub
      (hsum_ind (fun s : S ↦ s.val ≤ t₀))
    have hts_le : (∑' s : S, (ind (fun s ↦ s.val ≤ t₁) s - ind (fun s ↦ s.val ≤ t₀) s)) ≤
        ∑' s : S, ind (fun s ↦ s ∉ F) s := by
      refine ((hsum_ind _).sub (hsum_ind _)).tsum_le_tsum (fun s ↦ ?_) (hsum_ind _)
      dsimp [ind]
      by_cases hsF : s ∈ F
      · simp only [hsF, not_true_eq_false, ↓reduceIte]
        by_cases hst₀ : s.val ≤ t₀
        · have hst₁ : s.val ≤ t₁ := hst₀.trans ht₀_lt_t₁.le
          simp [hst₀, hst₁]
        · have hgt : t₀ < s.val := lt_of_not_ge hst₀
          have hs_mem : s ∈ F_gt := Finset.mem_filter.mpr ⟨hsF, hgt⟩
          have hm₀_le_s : m₀ ≤ s.val := by
            dsimp [m₀]; rw [dite_eq_left ⟨s, hs_mem⟩]
            exact Finset.inf'_le Subtype.val hs_mem
          have hst₁ : ¬s.val ≤ t₁ := not_le.mpr
            (lt_of_le_of_lt (min_le_left _ _) (by linarith))
          simp [hst₀, hst₁]
      · simp only [hsF, not_false_eq_true, ↓reduceIte]
        by_cases hst₁ : s.val ≤ t₁ <;> by_cases hst₀ : s.val ≤ t₀ <;>
          simp only [hst₁, hst₀, ↓reduceIte] <;> linarith [hw_pos s]
    have ht10 : t₁ - t₀ ≤ ε / 2 := by linarith [min_le_right ((t₀ + m₀) / 2) (t₀ + ε / 2)]
    change t₁ + _ < t₀ + _ + ε
    linarith

/-- Given a countable subset `S ⊆ (0, 1)`, there exist `M > 0`, positive weights `w : S → ℝ`,
left/right jump endpoints `hL_fn, hR_fn : ℝ → ℝ`, and a continuous surjection `τ : [0, M] → [0, 1]`
which is constant equal to `s` on `[hL_fn s, hR_fn s]` (of width `w s`) and strictly smaller/larger
outside it. -/
theorem exists_monotone_reparam {S : Set ℝ} (hS01 : ∀ s ∈ S, 0 < s ∧ s < 1) (hScnt : S.Countable) :
    ∃ (M : ℝ) (w : S → ℝ) (hL_fn hR_fn τ : ℝ → ℝ),
      0 < M ∧
      (∀ s : S, 0 < w s) ∧
      (∀ s : S, hR_fn s.val - hL_fn s.val = w s) ∧
      τ 0 = 0 ∧ τ M = 1 ∧
      (∀ x ∈ Set.Icc 0 M, τ x ∈ Set.Icc (0 : ℝ) 1) ∧
      (∀ x, 0 < x → x < M → 0 < τ x ∧ τ x < 1) ∧
      (∀ x ∈ Set.Icc 0 M, ∀ s : S, x < hL_fn s.val → τ x < s.val) ∧
      (∀ x ∈ Set.Icc 0 M, ∀ s : S, hR_fn s.val < x → s.val < τ x) ∧
      (∀ x ∈ Set.Icc 0 M, ∀ s : S, hL_fn s.val ≤ x → x ≤ hR_fn s.val → τ x = s.val) ∧
      ContinuousOn τ (Set.Icc 0 M) := by
  obtain ⟨M, w, hL_fn, hR_fn, hM_pos, hw_pos, hL0, hR0, hL1, hR1, hL_le_R, hR_lt_L,
      hR_sub_L, hL_left_approx, hR_right_approx⟩ := exists_jump_functions hS01 hScnt
  have hL_strictMono : StrictMono hL_fn := fun _ _ hlt ↦
    lt_of_le_of_lt (hL_le_R _) (hR_lt_L hlt)
  let τ : ℝ → ℝ := fun x ↦ sSup { t : ℝ | t ∈ Set.Icc (0 : ℝ) 1 ∧ hL_fn t ≤ x }
  have hτ_ne : ∀ {x}, 0 ≤ x → ({ t : ℝ | t ∈ Set.Icc (0 : ℝ) 1 ∧ hL_fn t ≤ x }).Nonempty :=
    fun hx ↦ ⟨0, ⟨⟨le_rfl, zero_le_one⟩, hL0.symm ▸ hx⟩⟩
  have hτ_bdd : ∀ x, BddAbove { t : ℝ | t ∈ Set.Icc (0 : ℝ) 1 ∧ hL_fn t ≤ x } :=
    fun _ ↦ ⟨1, fun _ ht ↦ ht.1.2⟩
  have hτ_mem_Icc : ∀ x ∈ Set.Icc 0 M, τ x ∈ Set.Icc (0 : ℝ) 1 := fun x hx ↦
    ⟨le_csSup (hτ_bdd x) ⟨⟨le_rfl, zero_le_one⟩, hL0.symm ▸ hx.1⟩,
     csSup_le (hτ_ne hx.1) fun _ ht ↦ ht.1.2⟩
  have hτ_lt_iff : ∀ {x}, x ∈ Set.Icc 0 M → ∀ {t₀}, t₀ ∈ Set.Icc (0 : ℝ) 1 →
      (τ x < t₀ ↔ x < hL_fn t₀) := by
    intro x hx t₀ ht₀
    constructor
    · intro hlt
      by_contra hge
      exact not_lt.mpr (le_csSup (hτ_bdd x) ⟨ht₀, not_lt.mp hge⟩) hlt
    · intro hlt
      have ht₀0 : 0 < t₀ := lt_of_le_of_ne ht₀.1 (fun h0 ↦ by
        rw [← h0, hL0] at hlt; linarith [hx.1])
      obtain ⟨t₁, ⟨_, ht₁_lt⟩, ht₁_approx⟩ :=
        hL_left_approx t₀ ⟨ht₀0, ht₀.2⟩ (hL_fn t₀ - x) (by linarith)
      have hle : τ x ≤ t₁ := csSup_le (hτ_ne hx.1) fun t ht ↦ by
        by_contra hgt
        have h1 : hL_fn t₁ < hL_fn t := hL_strictMono (lt_of_not_ge hgt)
        linarith [ht.2]
      exact lt_of_le_of_lt hle ht₁_lt
  have hlt_τ_iff : ∀ {x}, x ∈ Set.Icc 0 M → ∀ {t₀}, t₀ ∈ Set.Icc (0 : ℝ) 1 →
      (t₀ < τ x ↔ hR_fn t₀ < x) := by
    intro x hx t₀ ht₀
    constructor
    · intro hlt
      obtain ⟨t, ht, ht₀t⟩ := (lt_csSup_iff (hτ_bdd x) (hτ_ne hx.1)).mp hlt
      exact lt_of_lt_of_le (hR_lt_L ht₀t) ht.2
    · intro hlt
      have ht₀1 : t₀ < 1 := lt_of_le_of_ne ht₀.2 (fun h1 ↦ by
        rw [h1] at hlt; linarith [hx.2])
      obtain ⟨t₁, ⟨ht₀_lt_t₁, ht₁_le⟩, ht₁_approx⟩ :=
        hR_right_approx t₀ ⟨ht₀.1, ht₀1⟩ (x - hR_fn t₀) (by linarith)
      have ht₁_mem : t₁ ∈ { t : ℝ | t ∈ Set.Icc (0 : ℝ) 1 ∧ hL_fn t ≤ x } :=
        ⟨⟨le_trans ht₀.1 ht₀_lt_t₁.le, ht₁_le⟩, le_trans (hL_le_R t₁) (by linarith)⟩
      exact lt_of_lt_of_le ht₀_lt_t₁ (le_csSup (hτ_bdd x) ht₁_mem)
  have hτ_0 : τ 0 = 0 := by
    refine le_antisymm ?_ (hτ_mem_Icc 0 ⟨le_rfl, hM_pos.le⟩).1
    by_contra hpos
    have := (hlt_τ_iff ⟨le_rfl, hM_pos.le⟩ ⟨le_rfl, zero_le_one⟩).mp (lt_of_not_ge hpos)
    linarith [hR0]
  have hτ_M : τ M = 1 := by
    refine le_antisymm (hτ_mem_Icc M ⟨hM_pos.le, le_rfl⟩).2 ?_
    by_contra hlt
    have := (hτ_lt_iff ⟨hM_pos.le, le_rfl⟩ ⟨zero_le_one, le_rfl⟩).mp (lt_of_not_ge hlt)
    linarith [hL1]
  have hτ_open : ∀ x, 0 < x → x < M → 0 < τ x ∧ τ x < 1 := fun x hx0 hxM ↦
    ⟨(hlt_τ_iff ⟨hx0.le, hxM.le⟩ ⟨le_rfl, zero_le_one⟩).mpr (by linarith [hR0]),
     (hτ_lt_iff ⟨hx0.le, hxM.le⟩ ⟨zero_le_one, le_rfl⟩).mpr (by linarith [hL1])⟩
  have hτ_cont : ContinuousOn τ (Set.Icc 0 M) := by
    rw [Metric.continuousOn_iff]
    intro x hx ε hε
    have ht₀ : τ x ∈ Set.Icc (0 : ℝ) 1 := hτ_mem_Icc x hx
    have hlow : ∃ δ₁ > 0, ∀ y ∈ Set.Icc 0 M, x - δ₁ < y → τ x - ε < τ y := by
      by_cases h0 : τ x - ε / 2 ≤ 0
      · exact ⟨1, zero_lt_one, fun y hy _ ↦ by linarith [(hτ_mem_Icc y hy).1]⟩
      · have hpos : 0 < τ x - ε / 2 := lt_of_not_ge h0
        have hmem : τ x - ε / 2 ∈ Set.Icc (0 : ℝ) 1 := ⟨hpos.le, by linarith [ht₀.2]⟩
        have hRlt : hR_fn (τ x - ε / 2) < x := (hlt_τ_iff hx hmem).mp (by linarith)
        refine ⟨x - hR_fn (τ x - ε / 2), by linarith, fun y hy hylt ↦ ?_⟩
        have hygt : τ x - ε / 2 < τ y := (hlt_τ_iff hy hmem).mpr (by linarith)
        linarith
    have hhigh : ∃ δ₂ > 0, ∀ y ∈ Set.Icc 0 M, y < x + δ₂ → τ y < τ x + ε := by
      by_cases h1 : 1 ≤ τ x + ε / 2
      · exact ⟨1, zero_lt_one, fun y hy _ ↦ by linarith [(hτ_mem_Icc y hy).2]⟩
      · have hlt1 : τ x + ε / 2 < 1 := lt_of_not_ge h1
        have hmem : τ x + ε / 2 ∈ Set.Icc (0 : ℝ) 1 := ⟨by linarith [ht₀.1], hlt1.le⟩
        have hxlt : x < hL_fn (τ x + ε / 2) := (hτ_lt_iff hx hmem).mp (by linarith)
        refine ⟨hL_fn (τ x + ε / 2) - x, by linarith, fun y hy hylt ↦ ?_⟩
        have hylt' : τ y < τ x + ε / 2 := (hτ_lt_iff hy hmem).mpr (by linarith)
        linarith
    obtain ⟨δ₁, hδ₁, hlow_spec⟩ := hlow
    obtain ⟨δ₂, hδ₂, hhigh_spec⟩ := hhigh
    refine ⟨min δ₁ δ₂, lt_min hδ₁ hδ₂, fun y hy hydist ↦ ?_⟩
    rw [Real.dist_eq, abs_lt] at hydist ⊢
    exact ⟨by linarith [hlow_spec y hy (by linarith [min_le_left δ₁ δ₂])],
           by linarith [hhigh_spec y hy (by linarith [min_le_right δ₁ δ₂])]⟩
  refine ⟨M, w, hL_fn, hR_fn, τ, hM_pos, hw_pos, hR_sub_L, hτ_0, hτ_M, hτ_mem_Icc, hτ_open,
    fun x hx s hlt ↦
      (hτ_lt_iff hx ⟨(hS01 s.val s.property).1.le, (hS01 s.val s.property).2.le⟩).mpr hlt,
    fun x hx s hgt ↦
      (hlt_τ_iff hx ⟨(hS01 s.val s.property).1.le, (hS01 s.val s.property).2.le⟩).mpr hgt,
    fun x hx s hle1 hle2 ↦ ?_, hτ_cont⟩
  have hsIcc : s.val ∈ Set.Icc (0 : ℝ) 1 :=
    ⟨(hS01 s.val s.property).1.le, (hS01 s.val s.property).2.le⟩
  refine le_antisymm ?_ ?_
  · by_contra hgt'
    have := (hlt_τ_iff hx hsIcc).mp (lt_of_not_ge hgt')
    linarith
  · by_contra hlt'
    have := (hτ_lt_iff hx hsIcc).mp (lt_of_not_ge hlt')
    linarith

/-! ### Lifted straight-line segments and path/local path connectedness -/

/-- A straight line segment in `ℂ` is nowhere dense in `ℂ`. -/
theorem isNowhereDense_segment (a b : ℂ) : IsNowhereDense (segment ℝ a b) := by
  have hcl : IsClosed (segment ℝ a b) := by
    rw [segment_eq_image]
    have hcont : Continuous (fun t : ℝ ↦ (1 - t) • a + t • b) :=
      ((continuous_const.sub continuous_id).smul continuous_const).add
        (continuous_id.smul continuous_const)
    exact (isCompact_Icc.image hcont).isClosed
  rw [IsNowhereDense, hcl.closure_eq]
  ext z
  simp only [mem_empty_iff_false, iff_false]
  intro hz
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp isOpen_interior z hz
  have hsub : Metric.ball z ε ⊆ segment ℝ a b := hball.trans interior_subset
  by_cases hab : a = b
  · subst hab
    have hmem : z + ((ε / 2 : ℝ) : ℂ) ∈ segment ℝ a a := by
      apply hsub
      rw [Metric.mem_ball, dist_eq_norm]
      have h1 : z + ((ε / 2 : ℝ) : ℂ) - z = ((ε / 2 : ℝ) : ℂ) := by ring
      rw [h1, Complex.norm_real, Real.norm_of_nonneg (by linarith)]
      linarith
    have hzmem : z ∈ segment ℝ a a := hsub (Metric.mem_ball_self hε)
    rw [segment_same, mem_singleton_iff] at hmem hzmem
    rw [hzmem] at hmem
    have : ((ε / 2 : ℝ) : ℂ) = 0 := by linear_combination hmem
    have : ε / 2 = 0 := Complex.ofReal_eq_zero.mp this
    linarith
  · let u : ℂ := (b - a) / ((‖b - a‖ : ℝ) : ℂ)
    have hu : ‖u‖ = 1 := by
      rw [norm_div, Complex.norm_real, Real.norm_of_nonneg (norm_nonneg _)]
      exact div_self (norm_ne_zero_iff.mpr (sub_ne_zero.mpr (Ne.symm hab)))
    let w : ℂ := z + ((ε / 2 : ℝ) : ℂ) * Complex.I * u
    have hw_mem : w ∈ segment ℝ a b := by
      apply hsub
      rw [Metric.mem_ball, dist_eq_norm]
      have h1 : w - z = ((ε / 2 : ℝ) : ℂ) * Complex.I * u := by simp [w]
      rw [h1, norm_mul, norm_mul, Complex.norm_real, Real.norm_of_nonneg (by linarith),
        Complex.norm_I, hu, mul_one, mul_one]
      linarith
    have hz_mem : z ∈ segment ℝ a b := hsub (Metric.mem_ball_self hε)
    rw [segment_eq_image] at hw_mem hz_mem
    obtain ⟨t₁, _, ht₁⟩ := hz_mem
    obtain ⟨t₂, _, ht₂⟩ := hw_mem
    have hdiff : w - z = ((t₂ - t₁ : ℝ) : ℂ) * (b - a) := by
      rw [← ht₁, ← ht₂]
      simp only [Complex.real_smul, Complex.ofReal_sub]
      ring
    have hne : ((‖b - a‖ : ℝ) : ℂ) ≠ 0 :=
      Complex.ofReal_ne_zero.mpr (norm_ne_zero_iff.mpr (sub_ne_zero.mpr (Ne.symm hab)))
    have hba : b - a = ((‖b - a‖ : ℝ) : ℂ) * u := by
      simp [u, mul_div_cancel₀ _ hne]
    have hune : u ≠ 0 := by intro h0; rw [h0, norm_zero] at hu; norm_num at hu
    have hmul : (((ε / 2 : ℝ) : ℂ) * Complex.I) * u =
        (((t₂ - t₁ : ℝ) : ℂ) * ((‖b - a‖ : ℝ) : ℂ)) * u := by
      calc (((ε / 2 : ℝ) : ℂ) * Complex.I) * u = w - z := by simp [w]
        _ = ((t₂ - t₁ : ℝ) : ℂ) * (b - a) := hdiff
        _ = ((t₂ - t₁ : ℝ) : ℂ) * (((‖b - a‖ : ℝ) : ℂ) * u) :=
          congrArg (((t₂ - t₁ : ℝ) : ℂ) * ·) hba
        _ = (((t₂ - t₁ : ℝ) : ℂ) * ((‖b - a‖ : ℝ) : ℂ)) * u := by ring
    have heq := mul_right_cancel₀ hune hmul
    have him := congrArg Complex.im heq
    have hleft_im : ((((ε / 2 : ℝ) : ℂ) * Complex.I)).im = ε / 2 := by
      simp [Complex.mul_im]
    have hright_im : (((t₂ - t₁ : ℝ) : ℂ) * ((‖b - a‖ : ℝ) : ℂ)).im = 0 := by
      rw [← Complex.ofReal_mul, Complex.ofReal_im]
    rw [hleft_im, hright_im] at him
    linarith

/-- Parametrised lift of the straight line segment `[a, b]` into `FilippovSet L`, assuming `L`
meets `segment ℝ a.val b.val` countably. -/
theorem exists_lifted_segment {L : Set ℂ} {a b : ClosedDisk} (hab : a ≠ b)
    (hcnt : (L ∩ segment ℝ a.val b.val).Countable) :
    ∃ γ : C(unitInterval, FilippovSet L),
      (γ 0).val.1 = a ∧
      (γ 1).val.1 = b ∧
      (∀ p : L, a.val = p.val →
        (γ 0).val.2 p = unitDir a.val b.val (Subtype.coe_ne_coe.mpr hab.symm)) ∧
      (∀ p : L, b.val = p.val →
        (γ 1).val.2 p = unitDir b.val a.val (Subtype.coe_ne_coe.mpr hab)) ∧
      (∀ t : unitInterval, (γ t).val.1.val ∈ segment ℝ a.val b.val) ∧
      (∀ t : unitInterval, 0 < (t : ℝ) → (t : ℝ) < 1 →
        (γ t).val.1.val ∈ openSegment ℝ a.val b.val) := by
  classical
  have hab_val : a.val ≠ b.val := Subtype.coe_ne_coe.mpr hab
  let u : S1 := unitDir a.val b.val hab_val.symm
  let segPt : ℝ → ℂ := fun t ↦ (1 - t) • a.val + t • b.val
  have hseg_inj : Function.Injective segPt := by
    intro t₁ t₂ h
    have hdiff : ((t₂ - t₁ : ℝ) : ℂ) * (b.val - a.val) = 0 := by
      simp only [segPt, Complex.real_smul, Complex.ofReal_sub] at h ⊢
      linear_combination -h
    rcases mul_eq_zero.mp hdiff with ht | hba
    · linarith [Complex.ofReal_eq_zero.mp ht]
    · exact (hab_val (sub_eq_zero.mp hba).symm).elim
  let S : Set ℝ := { t : ℝ | 0 < t ∧ t < 1 ∧ segPt t ∈ L }
  have hScnt : S.Countable := by
    refine countable_of_injective_of_countable_image hseg_inj.injOn ?_
    refine hcnt.mono ?_
    rintro _ ⟨t, ⟨ht0, ht1, htL⟩, rfl⟩
    exact ⟨htL, segment_eq_image (𝕜 := ℝ) (x := a.val) (y := b.val) ▸
      ⟨t, ⟨ht0.le, ht1.le⟩, rfl⟩⟩
  obtain ⟨M, w, hL_fn, hR_fn, τ, hM_pos, hw_pos, hR_sub_L, hτ_0, hτ_M,
      hτ_mem_Icc, hτ_open, hτ_lt, hτ_gt, hτ_eq, hτ_cont⟩ :=
    exists_monotone_reparam (S := S) (fun _ h ↦ ⟨h.1, h.2.1⟩) hScnt
  let xOf : unitInterval → ℝ := fun t ↦ M * (t : ℝ)
  have hxOf_mem : ∀ t : unitInterval, xOf t ∈ Set.Icc 0 M := fun t ↦
    ⟨mul_nonneg hM_pos.le t.property.1, by nlinarith [t.property.2, hM_pos]⟩
  have hxOf_cont : Continuous xOf := continuous_const.mul continuous_subtypeVal
  let tauU : unitInterval → ℝ := fun t ↦ τ (xOf t)
  have htauU_cont : Continuous tauU := hτ_cont.comp_continuous hxOf_cont hxOf_mem
  have htauU_mem : ∀ t : unitInterval, tauU t ∈ Set.Icc (0 : ℝ) 1 :=
    fun t ↦ hτ_mem_Icc (xOf t) (hxOf_mem t)
  let qU : unitInterval → ClosedDisk := fun t ↦
    ⟨segPt (tauU t), by
      have hconv : Convex ℝ (Metric.closedBall (0 : ℂ) 1) := convex_closedBall 0 1
      have hmem := htauU_mem t
      exact hconv a.property b.property (sub_nonneg.mpr hmem.2) hmem.1 (by ring)⟩
  have hqU_cont : Continuous qU := by
    refine Continuous.subtype_mk ?_ _
    exact ((continuous_const.sub htauU_cont).smul continuous_const).add
      (htauU_cont.smul continuous_const)
  have hnegU_mem : (-u.val) ∈ Metric.sphere (0 : ℂ) 1 := by simp
  let negU : S1 := ⟨-u.val, hnegU_mem⟩
  have hnegU_eq : negU = unitDir b.val a.val hab_val := by
    refine unitDir_eq_of_eq hab_val ?_
    have hnorm : ‖a.val - b.val‖ = ‖b.val - a.val‖ := norm_sub_rev _ _
    have hne : ((‖b.val - a.val‖ : ℝ) : ℂ) ≠ 0 :=
      Complex.ofReal_ne_zero.mpr (norm_ne_zero_iff.mpr (sub_ne_zero.mpr hab_val.symm))
    simp only [negU, u, unitDir_val, hnorm]
    rw [mul_neg, mul_div_cancel₀ _ hne]
    ring
  have hseg_sub : ∀ t s : ℝ, segPt t - segPt s = ((t - s : ℝ) : ℂ) * (b.val - a.val) := by
    intro t s
    simp only [segPt, Complex.real_smul, Complex.ofReal_sub]
    ring
  let ω : L → unitInterval → S1 := fun p t ↦
    if _ : p.val = a.val then u
    else if _ : p.val = b.val then negU
    else if hp : ∃ s : S, segPt s.val = p.val then
      let s := hp.choose
      let θ : ℝ := Real.pi * max 0 (min 1 ((xOf t - hL_fn s.val) / w s))
      ⟨(-u.val) * Complex.exp ((θ : ℂ) * Complex.I), by
        rw [Metric.mem_sphere, dist_zero_right, norm_mul, norm_neg,
          Complex.norm_exp_ofReal_mul_I, mul_one]
        simp⟩
    else
      unitDir p.val (qU t).val (fun heq ↦ by
        have hmem := htauU_mem t
        have heq' : segPt (tauU t) = p.val := heq
        rcases eq_or_lt_of_le hmem.1 with h0 | h0
        · apply ‹p.val ≠ a.val›
          rw [← heq']; simp [segPt, ← h0]
        · rcases eq_or_lt_of_le hmem.2 with h1 | h1
          · apply ‹p.val ≠ b.val›
            rw [← heq']; simp [segPt, h1]
          · exact ‹¬∃ s : S, segPt s.val = p.val›
              ⟨⟨tauU t, h0, h1, heq'.symm ▸ p.property⟩, heq'⟩)
  have hω_cont : ∀ p : L, Continuous (ω p) := fun p ↦ by
    dsimp only [ω]
    split_ifs with hpa hpb hp
    · exact continuous_const
    · exact continuous_const
    · refine Continuous.subtype_mk ?_ _
      refine continuous_const.mul (Complex.continuous_exp.comp ?_)
      refine (Complex.continuous_ofReal.comp ?_).mul continuous_const
      refine continuous_const.mul (continuous_const.max (continuous_const.min ?_))
      exact (hxOf_cont.sub continuous_const).div_const _
    · refine Continuous.subtype_mk ?_ _
      refine ((continuous_subtypeVal.comp hqU_cont).sub continuous_const).div
        (Complex.continuous_ofReal.comp
          ((continuous_subtypeVal.comp hqU_cont).sub continuous_const).norm) ?_
      intro t
      refine Complex.ofReal_ne_zero.mpr (norm_ne_zero_iff.mpr (sub_ne_zero.mpr ?_))
      intro heq
      have hmem := htauU_mem t
      have heq' : segPt (tauU t) = p.val := heq
      rcases eq_or_lt_of_le hmem.1 with h0 | h0
      · exact hpa (by rw [← heq']; simp [segPt, ← h0])
      · rcases eq_or_lt_of_le hmem.2 with h1 | h1
        · exact hpb (by rw [← heq']; simp [segPt, h1])
        · exact hp ⟨⟨tauU t, h0, h1, heq'.symm ▸ p.property⟩, heq'⟩
  have hγ_mem : ∀ t : unitInterval, (qU t, fun p ↦ ω p t) ∈ FilippovSet L := fun t p ↦ by
    dsimp only [ω]
    split_ifs with hpa hpb hp
    · rw [hpa]
      have hsub : (qU t).val - a.val = ((tauU t : ℝ) : ℂ) * (b.val - a.val) := by
        simpa [qU, segPt] using hseg_sub (tauU t) 0
      rw [hsub, norm_mul, Complex.norm_real, Real.norm_of_nonneg (htauU_mem t).1,
        Complex.ofReal_mul, mul_assoc, norm_mul_unitDir a.val b.val hab_val.symm]
    · rw [hpb]
      have hsub : (qU t).val - b.val = ((tauU t - 1 : ℝ) : ℂ) * (b.val - a.val) := by
        simpa [qU, segPt] using hseg_sub (tauU t) 1
      have hnorm : ‖(qU t).val - b.val‖ = (1 - tauU t) * ‖b.val - a.val‖ := by
        rw [hsub, norm_mul, Complex.norm_real, Real.norm_eq_abs,
          abs_of_nonpos (by linarith [(htauU_mem t).2]), neg_sub]
      rw [hnorm, Complex.ofReal_mul, mul_assoc]
      change ((1 - tauU t : ℝ) : ℂ) * (((‖b.val - a.val‖ : ℝ) : ℂ) * (-u.val)) = _
      rw [mul_neg, norm_mul_unitDir a.val b.val hab_val.symm, hsub]
      simp only [Complex.ofReal_sub, Complex.ofReal_one]
      ring
    · set s : S := hp.choose
      have hs_eq : segPt s.val = p.val := hp.choose_spec
      rw [← hs_eq]
      have hsub : (qU t).val - segPt s.val = ((tauU t - s.val : ℝ) : ℂ) * (b.val - a.val) :=
        hseg_sub (tauU t) s.val
      rcases lt_trichotomy (xOf t) (hL_fn s.val) with hlt | heq | hgt
      · have hτlt : tauU t < s.val := hτ_lt (xOf t) (hxOf_mem t) s hlt
        have hdiv_nonpos : (xOf t - hL_fn s.val) / w s ≤ 0 :=
          div_nonpos_of_nonpos_of_nonneg (by linarith) (hw_pos s).le
        have hclamp : max (0 : ℝ) (min 1 ((xOf t - hL_fn s.val) / w s)) = 0 := by
          rw [min_eq_right (by linarith), max_eq_left hdiv_nonpos]
        have hnorm : ‖(qU t).val - segPt s.val‖ = (s.val - tauU t) * ‖b.val - a.val‖ := by
          rw [hsub, norm_mul, Complex.norm_real, Real.norm_eq_abs,
            abs_of_nonpos (by linarith), neg_sub]
        dsimp only
        rw [hclamp, mul_zero, Complex.ofReal_zero, zero_mul, Complex.exp_zero, mul_one,
          hnorm, Complex.ofReal_mul, mul_assoc, mul_neg,
          norm_mul_unitDir a.val b.val hab_val.symm, hsub]
        simp only [Complex.ofReal_sub]
        ring
      · have hτeq : tauU t = s.val :=
          hτ_eq (xOf t) (hxOf_mem t) s heq.ge (by linarith [hR_sub_L s, hw_pos s])
        simp [qU, hτeq]
      · by_cases hleR : xOf t ≤ hR_fn s.val
        · have hτeq : tauU t = s.val := hτ_eq (xOf t) (hxOf_mem t) s hgt.le hleR
          simp [qU, hτeq]
        · have hgtR : hR_fn s.val < xOf t := lt_of_not_ge hleR
          have hτgt : s.val < tauU t := hτ_gt (xOf t) (hxOf_mem t) s hgtR
          have hdiv_ge : 1 ≤ (xOf t - hL_fn s.val) / w s := by
            rw [one_le_div (hw_pos s)]
            linarith [hR_sub_L s]
          have hclamp : max (0 : ℝ) (min 1 ((xOf t - hL_fn s.val) / w s)) = 1 := by
            rw [min_eq_left hdiv_ge, max_eq_right zero_le_one]
          have hnorm : ‖(qU t).val - segPt s.val‖ = (tauU t - s.val) * ‖b.val - a.val‖ := by
            rw [hsub, norm_mul, Complex.norm_real, Real.norm_of_nonneg (by linarith)]
          dsimp only
          rw [hclamp, mul_one, Complex.exp_pi_mul_I, mul_neg_one, neg_neg,
            hnorm, Complex.ofReal_mul, mul_assoc,
            norm_mul_unitDir a.val b.val hab_val.symm, hsub]
    · exact norm_mul_unitDir p.val (qU t).val _
  let γ : C(unitInterval, FilippovSet L) :=
    ⟨fun t ↦ ⟨(qU t, fun p ↦ ω p t), hγ_mem t⟩,
     Continuous.subtype_mk (hqU_cont.prodMk (continuous_pi hω_cont)) _⟩
  refine ⟨γ, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · apply Subtype.ext
    change segPt (τ (M * (0 : ℝ))) = a.val
    simp [hτ_0, segPt]
  · apply Subtype.ext
    change segPt (τ (M * (1 : ℝ))) = b.val
    simp [hτ_M, segPt]
  · intro p hpa
    change ω p 0 = u
    dsimp only [ω]
    rw [dite_eq_left hpa.symm]
  · intro p hpb
    change ω p 1 = unitDir b.val a.val hab_val
    dsimp only [ω]
    rw [dite_eq_right (fun h ↦ hab_val (hpb.trans h).symm), dite_eq_left hpb.symm, hnegU_eq]
  · intro t
    rw [segment_eq_image]
    exact ⟨tauU t, htauU_mem t, rfl⟩
  · intro t ht0 ht1
    rw [openSegment_eq_image]
    have hx0 : 0 < xOf t := mul_pos hM_pos ht0
    have hxM : xOf t < M := by nlinarith [hM_pos]
    exact ⟨tauU t, hτ_open (xOf t) hx0 hxM, rfl⟩

/-- Every fibre `{p} × S1` embeds continuously into `FilippovSet L`. -/
theorem continuous_liftOn {L : Set ℂ} (hL : L ⊆ Metric.ball (0 : ℂ) 1) (p : L) :
    Continuous (liftOn hL p) := by
  classical
  refine Continuous.subtype_mk (continuous_const.prodMk (continuous_pi fun p' ↦ ?_)) _
  change Continuous (fun u : S1 ↦ if h : p' = p then u
    else unitDir p'.val p.val (fun heq ↦ h (Subtype.ext heq.symm)))
  by_cases h : p' = p
  · subst h
    simp only [↓reduceDIte]
    exact continuous_id
  · simp only [dite_eq_right h]
    exact continuous_const

/-- `S1` is path-connected. -/
theorem pathConnectedSpace_S1 : PathConnectedSpace S1 := by
  let f : ℝ → S1 := fun t ↦
    ⟨Complex.exp ((t : ℂ) * Complex.I), by
      rw [Metric.mem_sphere, dist_zero_right, Complex.norm_exp_ofReal_mul_I]⟩
  have hsurj : Function.Surjective f := by
    intro u
    refine ⟨Complex.arg u.val, Subtype.ext ?_⟩
    have hu : ‖u.val‖ = 1 := by simp
    have := Complex.norm_mul_exp_arg_mul_I u.val
    rw [hu, Complex.ofReal_one, one_mul] at this
    exact this
  have hcont : Continuous f :=
    Continuous.subtype_mk
      (Complex.continuous_exp.comp (Complex.continuous_ofReal.mul continuous_const)) _
  rw [pathConnectedSpace_iff_univ, ← hsurj.range_eq, ← image_univ]
  exact isPathConnected_univ.image' hcont.continuousOn

/-- Small open arcs around any `u ∈ S1` form a path-connected neighbourhood basis. -/
theorem exists_open_pathConnected_arc {u : S1} {A : Set S1} (hAo : IsOpen A) (huA : u ∈ A) :
    ∃ A₀ : Set S1, IsOpen A₀ ∧ u ∈ A₀ ∧ A₀ ⊆ A ∧ IsPathConnected A₀ := by
  let rot : ℝ → S1 := fun t ↦
    ⟨u.val * Complex.exp ((t : ℂ) * Complex.I), by
      rw [Metric.mem_sphere, dist_zero_right, norm_mul, Complex.norm_exp_ofReal_mul_I, mul_one]
      simp⟩
  have hrot_cont : Continuous rot := Continuous.subtype_mk
    (continuous_const.mul (Complex.continuous_exp.comp
      (Complex.continuous_ofReal.mul continuous_const))) _
  have hrot0 : rot 0 = u := Subtype.ext (by simp [rot])
  have hpre_open : IsOpen (rot ⁻¹' A) := hAo.preimage hrot_cont
  obtain ⟨α, hαpos, hαsub⟩ := Metric.isOpen_iff.mp hpre_open 0 (by simpa [hrot0] using huA)
  let δ : ℝ := min α (Real.pi / 2)
  have hδpos : 0 < δ := lt_min hαpos (by positivity)
  have hδ_le_α : δ ≤ α := min_le_left _ _
  have hδ_lt_pi : δ < Real.pi := lt_of_le_of_lt (min_le_right _ _) (by linarith [Real.pi_pos])
  let A₀ : Set S1 := rot '' Set.Ioo (-δ) δ
  have hA₀_eq : A₀ = { v : S1 | Real.cos δ < (v.val * star u.val).re } := by
    have hu_norm : ‖u.val‖ = 1 := by simp
    have hu_mul : u.val * star u.val = 1 := by
      rw [Complex.star_def, Complex.mul_conj, Complex.normSq_eq_norm_sq, hu_norm]
      simp
    ext v
    constructor
    · rintro ⟨t, ⟨ht1, ht2⟩, rfl⟩
      change Real.cos δ < ((u.val * Complex.exp ((t : ℂ) * Complex.I)) * star u.val).re
      have hmul : (u.val * Complex.exp ((t : ℂ) * Complex.I)) * star u.val =
          Complex.exp ((t : ℂ) * Complex.I) := by
        calc (u.val * Complex.exp ((t : ℂ) * Complex.I)) * star u.val
            = (u.val * star u.val) * Complex.exp ((t : ℂ) * Complex.I) := by ring
          _ = Complex.exp ((t : ℂ) * Complex.I) := by rw [hu_mul, one_mul]
      rw [hmul, Complex.exp_ofReal_mul_I_re]
      have habs : |t| < δ := abs_lt.mpr ⟨ht1, ht2⟩
      rw [← Real.cos_abs t]
      exact Real.strictAntiOn_cos ⟨abs_nonneg t, (habs.trans hδ_lt_pi).le⟩
        ⟨hδpos.le, hδ_lt_pi.le⟩ habs
    · intro hv
      let w : ℂ := v.val * star u.val
      have hw_norm : ‖w‖ = 1 := by
        have hv_norm : ‖v.val‖ = 1 := by simp
        simp [w, hv_norm, hu_norm]
      have hw_re : Real.cos δ < w.re := hv
      let t : ℝ := Complex.arg w
      have hw_eq : Complex.exp ((t : ℂ) * Complex.I) = w := by
        have := Complex.norm_mul_exp_arg_mul_I w
        rwa [hw_norm, Complex.ofReal_one, one_mul] at this
      have hcos_t : Real.cos t = w.re := by
        rw [← Complex.exp_ofReal_mul_I_re, hw_eq]
      have ht_abs_le : |t| ≤ Real.pi := by
        have harg := Complex.arg_mem_Ioc w
        exact abs_le.mpr ⟨by linarith [harg.1], harg.2⟩
      have ht_abs_lt : |t| < δ := by
        by_contra hge
        have hle : δ ≤ |t| := le_of_not_gt hge
        have hcos_le : Real.cos |t| ≤ Real.cos δ :=
          Real.strictAntiOn_cos.antitoneOn ⟨hδpos.le, hδ_lt_pi.le⟩
            ⟨abs_nonneg t, ht_abs_le⟩ hle
        rw [Real.cos_abs] at hcos_le
        linarith
      refine ⟨t, abs_lt.mp ht_abs_lt, Subtype.ext ?_⟩
      change u.val * Complex.exp ((t : ℂ) * Complex.I) = v.val
      rw [hw_eq]
      calc u.val * (v.val * star u.val) = v.val * (u.val * star u.val) := by ring
        _ = v.val := by rw [hu_mul, mul_one]
  refine ⟨A₀, ?_, ⟨0, ⟨by linarith, hδpos⟩, hrot0⟩, ?_, ?_⟩
  · rw [hA₀_eq]
    exact isOpen_lt continuous_const
      (Complex.continuous_re.comp (continuous_subtypeVal.mul continuous_const))
  · rintro _ ⟨t, ⟨ht1, ht2⟩, rfl⟩
    apply hαsub
    rw [Metric.mem_ball, Real.dist_eq, sub_zero, abs_lt]
    exact ⟨by linarith, by linarith⟩
  · exact ((convex_Ioo (-δ) δ).isPathConnected ⟨0, by linarith, hδpos⟩).image'
      hrot_cont.continuousOn

/-- Connecting two points in the same fibre inside any path-connected subset of `S1`. -/
theorem joinedIn_fibre {L : Set ℂ} (hL : L ⊆ Metric.ball (0 : ℂ) 1) {p : L}
    {A : Set S1} {u₁ u₂ : S1} (hj : JoinedIn A u₁ u₂) :
    JoinedIn (liftOn hL p '' A) (liftOn hL p u₁) (liftOn hL p u₂) :=
  hj.map (continuous_liftOn hL p).continuousOn

theorem pathConnectedSpace_filippovSet (hCH : continuum.{0} = aleph 1) :
    PathConnectedSpace (FilippovSet (luzinSet hCH)) := by
  set L := luzinSet hCH
  have hLsub : L ⊆ Metric.ball (0 : ℂ) 1 := luzinSet_subset_ball hCH
  have h1notL : oneDisk.val ∉ L := fun h ↦ oneDisk_notMem_ball (hLsub h)
  let basePt : FilippovSet L := liftOff oneDisk h1notL
  refine ⟨⟨basePt⟩, fun x y ↦ ?_⟩
  suffices hconn : ∀ z : FilippovSet L, Joined basePt z by
    exact (hconn x).symm.trans (hconn y)
  intro z
  by_cases hzq : z.val.1 = oneDisk
  · have hzeq : z = basePt := eq_of_proj_eq_of_notMem hzq (hzq.symm ▸ h1notL)
    rw [hzeq]
  · have hcnt : (L ∩ segment ℝ oneDisk.val z.val.1.val).Countable :=
      luzinSet_countable_inter_isNowhereDense hCH (isNowhereDense_segment _ _)
    obtain ⟨γ, hγ0, hγ1, _, _, _, _⟩ := exists_lifted_segment (Ne.symm hzq) hcnt
    have hstart : γ 0 = basePt := eq_of_proj_eq_of_notMem hγ0 (hγ0.symm ▸ h1notL)
    have hj1 : Joined basePt (γ 1) := ⟨⟨γ, hstart, rfl⟩⟩
    by_cases hzL : z.val.1.val ∈ L
    · let p : L := ⟨z.val.1.val, hzL⟩
      have hγ1_eq : γ 1 = liftOn hLsub p ((γ 1).val.2 p) := eq_liftOn hLsub (by rw [hγ1])
      have hz_eq : z = liftOn hLsub p (z.val.2 p) := eq_liftOn hLsub rfl
      have hS1 : Joined ((γ 1).val.2 p) (z.val.2 p) :=
        @PathConnectedSpace.joined _ _ pathConnectedSpace_S1 _ _
      have hj2 : Joined (γ 1) z := by
        rw [hγ1_eq, hz_eq]
        exact hS1.map (continuous_liftOn hLsub p)
      exact hj1.trans hj2
    · have hend : γ 1 = z := eq_of_proj_eq_of_notMem hγ1 (hγ1.symm ▸ hzL)
      exact hend ▸ hj1

theorem locallyPathConnectedSpace_filippovSet (hCH : continuum.{0} = aleph 1) :
    LocallyPathConnectedSpace (FilippovSet (luzinSet hCH)) := by
  set L := luzinSet hCH
  have hLsub : L ⊆ Metric.ball (0 : ℂ) 1 := luzinSet_subset_ball hCH
  constructor
  intro z
  rw [hasBasis_self]
  intro S hS
  obtain ⟨W, hWS, hWo, hzW⟩ := mem_nhds_iff.mp hS
  have hbasic := exists_basic_nbhd_subset hWo hzW
  by_cases hzL : z.val.1.val ∈ L
  · let p : L := ⟨z.val.1.val, hzL⟩
    obtain ⟨A, r, hAo, hzA, hr, hsub⟩ := hbasic.2 p rfl
    obtain ⟨A₀, hA₀o, hzA₀, hA₀sub, hA₀pc⟩ := exists_open_pathConnected_arc hAo hzA
    let V : Set (FilippovSet L) := sectorNbhd p A₀ r
    have hVo : IsOpen V := isOpen_sectorNbhd p hA₀o r
    have hzV : z ∈ V := ⟨Metric.mem_ball_self hr, hzA₀⟩
    have hVW : V ⊆ W := fun w hw ↦ hsub ⟨hw.1, hA₀sub hw.2⟩
    refine ⟨V, hVo.mem_nhds hzV, ?_, hVW.trans hWS⟩
    refine ⟨z, hzV, fun w hwV ↦ ?_⟩
    by_cases hwp : w.val.1.val = p.val
    · have hz_eq : z = liftOn hLsub p (z.val.2 p) := eq_liftOn hLsub rfl
      have hw_eq : w = liftOn hLsub p (w.val.2 p) := eq_liftOn hLsub hwp
      have hjA : JoinedIn A₀ (z.val.2 p) (w.val.2 p) := hA₀pc.joinedIn _ hzA₀ _ hwV.2
      have hsub_fib : liftOn hLsub p '' A₀ ⊆ V := by
        rintro _ ⟨u, huA₀, rfl⟩
        refine ⟨Metric.mem_ball_self hr, ?_⟩
        classical
        change (if h : p = p then u else _) ∈ A₀
        simpa using huA₀
      rw [hz_eq, hw_eq]
      exact (joinedIn_fibre hLsub hjA).mono hsub_fib
    · have hne_disk : z.val.1 ≠ w.val.1 := fun h ↦ hwp (congrArg Subtype.val h).symm
      let v : S1 := unitDir p.val w.val.1.val hwp
      have hv_eq : v = w.val.2 p := (coord_eq_unitDir w p hwp).symm
      have hvA₀ : v ∈ A₀ := hv_eq ▸ hwV.2
      have hj1 : JoinedIn V z (liftOn hLsub p v) := by
        have hz_eq : z = liftOn hLsub p (z.val.2 p) := eq_liftOn hLsub rfl
        have hsub_fib : liftOn hLsub p '' A₀ ⊆ V := by
          rintro _ ⟨u, huA₀, rfl⟩
          refine ⟨Metric.mem_ball_self hr, ?_⟩
          classical
          change (if h : p = p then u else _) ∈ A₀
          simpa using huA₀
        rw [hz_eq]
        exact (joinedIn_fibre hLsub (hA₀pc.joinedIn _ hzA₀ _ hvA₀)).mono hsub_fib
      have hcnt : (L ∩ segment ℝ z.val.1.val w.val.1.val).Countable :=
        luzinSet_countable_inter_isNowhereDense hCH (isNowhereDense_segment _ _)
      obtain ⟨γ, hγ0, hγ1, hγ0_dir, _, _, hγ_open⟩ :=
        exists_lifted_segment hne_disk hcnt
      have hγ0_eq : γ 0 = liftOn hLsub p v := by
        have h1 : (γ 0).val.1.val = p.val := congrArg Subtype.val hγ0
        rw [eq_liftOn hLsub h1]
        congr 1
        have hd := hγ0_dir p rfl
        exact hd.trans (Subtype.ext (by simp [unitDir, v, p]))
      have hγ_in_V : ∀ t : unitInterval, γ t ∈ V := fun t ↦ by
        rcases eq_or_lt_of_le t.property.1 with ht0 | ht0
        · have ht_zero : t = 0 := Subtype.ext ht0.symm
          rw [ht_zero, hγ0_eq]
          refine ⟨Metric.mem_ball_self hr, ?_⟩
          classical
          change (if h : p = p then v else _) ∈ A₀
          simpa using hvA₀
        · rcases eq_or_lt_of_le t.property.2 with ht1 | ht1
          · have ht_one : t = 1 := Subtype.ext ht1
            rw [ht_one]
            have h1val : (γ 1).val.1.val = w.val.1.val := congrArg Subtype.val hγ1
            refine ⟨h1val.symm ▸ hwV.1, ?_⟩
            rw [coord_eq_unitDir (γ 1) p (h1val.symm ▸ hwp)]
            have : unitDir p.val (γ 1).val.1.val (h1val.symm ▸ hwp) = v := by
              apply Subtype.ext; simp [unitDir, v, h1val]
            exact this ▸ hvA₀
          · have hop := hγ_open t ht0 ht1
            rw [openSegment_eq_image] at hop
            obtain ⟨s, ⟨hs0, hs1⟩, hs_eq⟩ := hop
            have hqsub : (γ t).val.1.val - p.val = ((s : ℝ) : ℂ) * (w.val.1.val - p.val) := by
              change (γ t).val.1.val - z.val.1.val = ((s : ℝ) : ℂ) * (w.val.1.val - z.val.1.val)
              rw [← hs_eq]
              simp only [Complex.real_smul, Complex.ofReal_sub, Complex.ofReal_one]
              ring
            have hqne : (γ t).val.1.val ≠ p.val := by
              intro h0
              rw [h0, sub_self] at hqsub
              rcases mul_eq_zero.mp hqsub.symm with hs' | hw'
              · exact hs0.ne' (Complex.ofReal_eq_zero.mp hs')
              · exact hwp (sub_eq_zero.mp hw')
            refine ⟨?_, ?_⟩
            · rw [Metric.mem_ball, dist_eq_norm, hqsub, norm_mul, Complex.norm_real,
                Real.norm_of_nonneg hs0.le]
              have hwlt : ‖w.val.1.val - p.val‖ < r := by
                simpa [Metric.mem_ball, dist_eq_norm] using hwV.1
              have hwpos : 0 < ‖w.val.1.val - p.val‖ := norm_pos_iff.mpr (sub_ne_zero.mpr hwp)
              nlinarith
            · rw [coord_eq_unitDir (γ t) p hqne]
              have hdir_eq : unitDir p.val (γ t).val.1.val hqne = v := by
                symm
                refine unitDir_eq_of_eq hqne ?_
                rw [hqsub, norm_mul, Complex.norm_real, Real.norm_of_nonneg hs0.le,
                  Complex.ofReal_mul, mul_assoc, norm_mul_unitDir p.val w.val.1.val hwp]
              exact hdir_eq ▸ hvA₀
      have hj2 : JoinedIn V (liftOn hLsub p v) (γ 1) :=
        ⟨⟨γ, hγ0_eq, rfl⟩, hγ_in_V⟩
      by_cases hwL : w.val.1.val ∈ L
      · let p' : L := ⟨w.val.1.val, hwL⟩
        have hγ1_eq : γ 1 = liftOn hLsub p' ((γ 1).val.2 p') :=
          eq_liftOn hLsub (congrArg Subtype.val hγ1)
        have hw_eq : w = liftOn hLsub p' (w.val.2 p') := eq_liftOn hLsub rfl
        have hS1 : JoinedIn (Set.univ : Set S1) ((γ 1).val.2 p') (w.val.2 p') :=
          (pathConnectedSpace_iff_univ.mp pathConnectedSpace_S1).joinedIn _ trivial _ trivial
        have hsub_fib' : liftOn hLsub p' '' (Set.univ : Set S1) ⊆ V := by
          rintro _ ⟨u, _, rfl⟩
          refine ⟨hwV.1, ?_⟩
          have hp'ne : (liftOn hLsub p' u).val.1.val ≠ p.val := hwp
          rw [coord_eq_unitDir (liftOn hLsub p' u) p hp'ne]
          exact hvA₀
        have hj3 : JoinedIn V (γ 1) w := by
          rw [hγ1_eq, hw_eq]
          exact (joinedIn_fibre hLsub hS1).mono hsub_fib'
        exact (hj1.trans hj2).trans hj3
      · have hend : γ 1 = w :=
          eq_of_proj_eq_of_notMem hγ1 ((congrArg Subtype.val hγ1).symm ▸ hwL)
        exact hj1.trans (hend ▸ hj2)
  · obtain ⟨r, hr, hsub⟩ := hbasic.1 hzL
    let V : Set (FilippovSet L) := proj ⁻¹' (Subtype.val ⁻¹' Metric.ball z.val.1.val r)
    have hVo : IsOpen V :=
      (Metric.isOpen_ball.preimage continuous_subtypeVal).preimage continuous_proj
    have hzV : z ∈ V := Metric.mem_ball_self hr
    refine ⟨V, hVo.mem_nhds hzV, ?_, hsub.trans hWS⟩
    refine ⟨z, hzV, fun w hwV ↦ ?_⟩
    by_cases hzw : z.val.1 = w.val.1
    · rw [eq_of_proj_eq_of_notMem hzw.symm (hzw ▸ hzL)]
      exact JoinedIn.refl hzV
    · have hcnt : (L ∩ segment ℝ z.val.1.val w.val.1.val).Countable :=
        luzinSet_countable_inter_isNowhereDense hCH (isNowhereDense_segment _ _)
      obtain ⟨γ, hγ0, hγ1, _, _, hγ_seg, _⟩ := exists_lifted_segment hzw hcnt
      have hstart : γ 0 = z :=
        eq_of_proj_eq_of_notMem hγ0 ((congrArg Subtype.val hγ0).symm ▸ hzL)
      have hγ_in_V : ∀ t : unitInterval, γ t ∈ V := fun t ↦
        (convex_ball z.val.1.val r).segment_subset (Metric.mem_ball_self hr) hwV (hγ_seg t)
      have hj1 : JoinedIn V z (γ 1) := ⟨⟨γ, hstart, rfl⟩, hγ_in_V⟩
      by_cases hwL : w.val.1.val ∈ L
      · let p' : L := ⟨w.val.1.val, hwL⟩
        have hγ1_eq : γ 1 = liftOn hLsub p' ((γ 1).val.2 p') :=
          eq_liftOn hLsub (congrArg Subtype.val hγ1)
        have hw_eq : w = liftOn hLsub p' (w.val.2 p') := eq_liftOn hLsub rfl
        have hS1 : JoinedIn (Set.univ : Set S1) ((γ 1).val.2 p') (w.val.2 p') :=
          (pathConnectedSpace_iff_univ.mp pathConnectedSpace_S1).joinedIn _ trivial _ trivial
        have hsub_fib' : liftOn hLsub p' '' (Set.univ : Set S1) ⊆ V := by
          rintro _ ⟨u, _, rfl⟩
          exact hwV
        have hj2 : JoinedIn V (γ 1) w := by
          rw [hγ1_eq, hw_eq]
          exact (joinedIn_fibre hLsub hS1).mono hsub_fib'
        exact hj1.trans hj2
      · have hend : γ 1 = w :=
          eq_of_proj_eq_of_notMem hγ1 ((congrArg Subtype.val hγ1).symm ▸ hwL)
        exact hend ▸ hj1

end FilippovDiskConstructions

/-! ### Public API: `FilippovDisk` -/

/-- Filippov's blown-up disk under CH: compact, Hausdorff, perfectly normal, non-metrizable,
connected, path-connected, arc-connected, locally connected, locally path-connected, and locally
arc-connected. -/
def FilippovDisk (hCH : continuum.{0} = aleph 1) : Type :=
  FilippovDiskConstructions.FilippovSet (FilippovDiskConstructions.luzinSet hCH)

namespace FilippovDisk

open FilippovDiskConstructions

variable (hCH : continuum.{0} = aleph 1)

instance instTopologicalSpace : TopologicalSpace (FilippovDisk hCH) :=
  inferInstanceAs (TopologicalSpace (FilippovSet (luzinSet hCH)))

/-- `FilippovDisk hCH` is nonempty. -/
theorem nonempty : Nonempty (FilippovDisk hCH) :=
  ⟨liftOff oneDisk (fun h ↦ oneDisk_notMem_ball (luzinSet_subset_ball hCH h))⟩

/-- `FilippovDisk hCH` is nontrivial. -/
theorem nontrivial : Nontrivial (FilippovDisk hCH) := by
  have h1 : oneDisk.val ∉ luzinSet hCH :=
    fun h ↦ oneDisk_notMem_ball (luzinSet_subset_ball hCH h)
  let negOneDisk : ClosedDisk := ⟨-1, by simp [Metric.mem_closedBall]⟩
  have h2 : negOneDisk.val ∉ luzinSet hCH := fun h ↦ by
    have := luzinSet_subset_ball hCH h
    simp [negOneDisk, Metric.mem_ball] at this
  refine ⟨⟨liftOff oneDisk h1, liftOff negOneDisk h2, fun heq ↦ ?_⟩⟩
  have hval := congrArg (fun z : FilippovDisk hCH ↦ z.val.1.val) heq
  norm_num [liftOff, oneDisk, negOneDisk] at hval

/-- `FilippovDisk hCH` is Hausdorff. -/
theorem t2Space : T2Space (FilippovDisk hCH) :=
  inferInstanceAs (T2Space (FilippovSet (luzinSet hCH)))

/-- `FilippovDisk hCH` is compact. -/
theorem compactSpace : CompactSpace (FilippovDisk hCH) :=
  compactSpace_filippovSet (luzinSet hCH)

/-- `FilippovDisk hCH` is paracompact. -/
theorem paracompactSpace : ParacompactSpace (FilippovDisk hCH) := by
  have : CompactSpace (FilippovDisk hCH) := compactSpace hCH
  exact paracompactSpace_of_compactSpace

/-- `FilippovDisk hCH` is hereditarily Lindelöf. -/
theorem hereditarilyLindelofSpace : HereditarilyLindelofSpace (FilippovDisk hCH) :=
  hereditarilyLindelofSpace_filippovSet hCH

/-- `FilippovDisk hCH` is perfectly normal. -/
theorem perfectlyNormalSpace : PerfectlyNormalSpace (FilippovDisk hCH) := by
  have : CompactSpace (FilippovDisk hCH) := compactSpace hCH
  have : T2Space (FilippovDisk hCH) := t2Space hCH
  have : HereditarilyLindelofSpace (FilippovDisk hCH) := hereditarilyLindelofSpace hCH
  exact perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace

/-- `FilippovDisk hCH` is not second countable. -/
theorem not_secondCountableTopology : ¬SecondCountableTopology (FilippovDisk hCH) :=
  not_secondCountable_filippovSet (luzinSet_subset_ball hCH) (luzinSet_not_countable hCH)

/-- `FilippovDisk hCH` is not metrizable. -/
theorem not_metrizableSpace : ¬MetrizableSpace (FilippovDisk hCH) := fun h ↦ by
  have : CompactSpace (FilippovDisk hCH) := compactSpace hCH
  let := TopologicalSpace.metrizableSpaceMetric (FilippovDisk hCH)
  exact not_secondCountableTopology hCH inferInstance

/-- `FilippovDisk hCH` is path connected. -/
theorem pathConnectedSpace : PathConnectedSpace (FilippovDisk hCH) :=
  pathConnectedSpace_filippovSet hCH

/-- `FilippovDisk hCH` is connected. -/
theorem connectedSpace : ConnectedSpace (FilippovDisk hCH) := by
  have : PathConnectedSpace (FilippovDisk hCH) := pathConnectedSpace hCH
  infer_instance

/-- `FilippovDisk hCH` is preconnected. -/
theorem preconnectedSpace : PreconnectedSpace (FilippovDisk hCH) := by
  have : ConnectedSpace (FilippovDisk hCH) := connectedSpace hCH
  infer_instance

/-- `FilippovDisk hCH` is locally path connected. -/
theorem locallyPathConnectedSpace : LocallyPathConnectedSpace (FilippovDisk hCH) :=
  locallyPathConnectedSpace_filippovSet hCH

/-- `FilippovDisk hCH` is arc connected. -/
theorem injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace (FilippovDisk hCH) := by
  have : T2Space (FilippovDisk hCH) := t2Space hCH
  have : PathConnectedSpace (FilippovDisk hCH) := pathConnectedSpace hCH
  exact injectivelyPathConnectedSpace_of_t2_pathPreconnected

/-- `FilippovDisk hCH` is locally arc connected. -/
theorem locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace
    (FilippovDisk hCH) := by
  have : T2Space (FilippovDisk hCH) := t2Space hCH
  have : LocallyPathConnectedSpace (FilippovDisk hCH) := locallyPathConnectedSpace hCH
  exact locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected

end FilippovDisk

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.GluedRoot
section _Consolidated_005

/-!
# Gluing two points of a rigid dendrite

There is an arc connected rigid space that is not coherent.

Let `D` be a compact Hausdorff space without isolated points and `p, a, b ∈ D` distinct. Coarsen
the topology of `D`: an open set of `D` stays open when, if it contains `p`, it also contains a
punctured neighbourhood of `a` and one of `b`.

* The new topology is coarser, so injective paths of `D` remain injective paths, and it is `T₁`.
* Off `p` nothing changes. If `C` is a closed neighbourhood of `a` missing `p`, then `C` and
  `{p} ∪ (C \ {a})` are compact, but their intersection `C \ {a}` is not, as `a` lies in its
  closure in `D`.
* Two points other than `p` are separated by open sets of `D` missing `p`, while `p` cannot be
  separated from `a` or from `b`. So `p` is the only point that cannot be separated from two
  others, and a homeomorphism fixes `p` and restricts to a homeomorphism of `D \ {p}`.

With `D` the rigid dendrite and `p` its root, `D \ {p}` is rigid.

The declarations are in the namespace `TopologyByExample.GluedRoot`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologyByExample

namespace TopologyByExample.GluedRoot

variable {D : Type} [TopologicalSpace D]

/-- `D` with the point `p` glued to the punctured neighbourhoods of `a` and `b`. -/
def Glued (_p _a _b : D) : Type := D

variable (p a b : D)

/-- The identity from `D`. -/
def ofD (x : D) : Glued p a b := x

/-- The identity to `D`. -/
def toD (x : Glued p a b) : D := x

/-- Open sets of `D` that, when they contain `p`, contain punctured neighbourhoods of `a` and
`b`. -/
instance : TopologicalSpace (Glued p a b) where
  IsOpen U := IsOpen (ofD p a b ⁻¹' U) ∧
    (ofD p a b p ∈ U → insert a (ofD p a b ⁻¹' U) ∈ 𝓝 a ∧ insert b (ofD p a b ⁻¹' U) ∈ 𝓝 b)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ ⟨univ_mem' fun _ ↦ Or.inr trivial,
    univ_mem' fun _ ↦ Or.inr trivial⟩⟩
  isOpen_inter U V hU hV := ⟨hU.1.inter hV.1, fun h ↦ by
    have h1 := hU.2 h.1
    have h2 := hV.2 h.2
    refine ⟨?_, ?_⟩
    · rw [preimage_inter, insert_inter_distrib]
      exact inter_mem h1.1 h2.1
    · rw [preimage_inter, insert_inter_distrib]
      exact inter_mem h1.2 h2.2⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, fun h ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1
    · obtain ⟨U, hU, hpU⟩ := h
      have h' := (hS U hU).2 hpU
      have hsub : ofD p a b ⁻¹' U ⊆ ofD p a b ⁻¹' ⋃₀ S := preimage_mono (subset_sUnion_of_mem hU)
      exact ⟨mem_of_superset h'.1 (insert_subset_insert hsub),
        mem_of_superset h'.2 (insert_subset_insert hsub)⟩

variable {p a b}

/-- The open sets of the glued topology. -/
theorem isOpen_iff {U : Set (Glued p a b)} : IsOpen U ↔ IsOpen (ofD p a b ⁻¹' U) ∧
    (ofD p a b p ∈ U → insert a (ofD p a b ⁻¹' U) ∈ 𝓝 a ∧ insert b (ofD p a b ⁻¹' U) ∈ 𝓝 b) :=
  Iff.rfl

/-- The glued topology is coarser. -/
theorem continuous_ofD : Continuous (ofD p a b) :=
  continuous_def.2 fun _ hU ↦ (isOpen_iff.1 hU).1

/-- Open sets of `D` missing `p` stay open. -/
theorem isOpen_of {U : Set D} (hU : IsOpen U) (hp : p ∉ U) :
    IsOpen (toD p a b ⁻¹' U) :=
  isOpen_iff.2 ⟨hU, fun h ↦ (hp h).elim⟩

/-- The glued space is `T₁`. -/
theorem t1Space [T1Space D] : T1Space (Glued p a b) := by
  refine ⟨fun x ↦ ?_⟩
  rw [← isOpen_compl_iff, isOpen_iff]
  refine ⟨isOpen_compl_singleton (x := toD p a b x), fun _ ↦ ⟨?_, ?_⟩⟩
  · by_cases hx : toD p a b x = a
    · refine univ_mem' fun y ↦ ?_
      by_cases hy : y = a
      · exact Or.inl hy
      · exact Or.inr fun h ↦ hy (hx ▸ (mem_singleton_iff.1 h).symm ▸ rfl)
    · exact mem_of_superset (isOpen_compl_singleton.mem_nhds (Ne.symm hx)) (subset_insert _ _)
  · by_cases hx : toD p a b x = b
    · refine univ_mem' fun y ↦ ?_
      by_cases hy : y = b
      · exact Or.inl hy
      · exact Or.inr fun h ↦ hy (hx ▸ (mem_singleton_iff.1 h).symm ▸ rfl)
    · exact mem_of_superset (isOpen_compl_singleton.mem_nhds (Ne.symm hx)) (subset_insert _ _)

/-- Injective paths of `D` remain injective paths. -/
theorem injectivelyPathConnectedSpace [InjectivelyPathConnectedSpace D] :
    InjectivelyPathConnectedSpace (Glued p a b) := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨γ, hγ⟩ := InjectivelyPathConnectedSpace.exists_injective_path
    (toD p a b x) (toD p a b y) hxy
  exact ⟨γ.map continuous_ofD, fun s t hst ↦ hγ hst⟩

/-- Two points can be separated by disjoint open sets. -/
def Sep {Y : Type} [TopologicalSpace Y] (x y : Y) : Prop :=
  ∃ U V : Set Y, IsOpen U ∧ IsOpen V ∧ x ∈ U ∧ y ∈ V ∧ Disjoint U V

/-- Separation is preserved by homeomorphisms. -/
theorem sep_map {Y : Type} [TopologicalSpace Y] (h : Y ≃ₜ Y) {x y : Y} (hs : Sep x y) :
    Sep (h x) (h y) := by
  obtain ⟨U, V, hU, hV, hx, hy, hd⟩ := hs
  exact ⟨h '' U, h '' V, h.isOpenMap _ hU, h.isOpenMap _ hV, mem_image_of_mem _ hx,
    mem_image_of_mem _ hy, (disjoint_image_iff h.injective).2 hd⟩

/-- Points other than `p` are separated. -/
theorem sep_of_ne [T2Space D] {x y : Glued p a b} (hx : toD p a b x ≠ p) (hy : toD p a b y ≠ p)
    (hxy : x ≠ y) : Sep x y := by
  obtain ⟨U, V, hU, hV, hxU, hyV, hd⟩ := t2_separation (x := toD p a b x) (y := toD p a b y) hxy
  refine ⟨toD p a b ⁻¹' (U \ {p}), toD p a b ⁻¹' (V \ {p}),
    isOpen_of (hU.sdiff isClosed_singleton) fun h ↦ h.2 rfl,
    isOpen_of (hV.sdiff isClosed_singleton) fun h ↦ h.2 rfl, ⟨hxU, hx⟩, ⟨hyV, hy⟩, ?_⟩
  exact Set.disjoint_left.2 fun z hz hz' ↦ Set.disjoint_left.1 hd hz.1 hz'.1

/-- `p` cannot be separated from a point `c` whose punctured neighbourhoods it sees. -/
theorem not_sep {c : D} (hiso : ¬IsOpen ({c} : Set D))
    (hcab : (∀ U : Set (Glued p a b), IsOpen U → ofD p a b p ∈ U →
      insert c (ofD p a b ⁻¹' U) ∈ 𝓝 c)) :
    ¬Sep (ofD p a b p) (ofD p a b c) := by
  rintro ⟨U, V, hU, hV, hpU, hcV, hd⟩
  have h1 := hcab U hU hpU
  have h2 : ofD p a b ⁻¹' V ∈ 𝓝 c := (isOpen_iff.1 hV).1.mem_nhds hcV
  obtain ⟨t, hts, hto, hct⟩ := mem_nhds_iff.1 (inter_mem h1 h2)
  have : ¬t ⊆ {c} := fun h ↦ hiso (by
    rwa [show t = {c} from Subset.antisymm h (singleton_subset_iff.2 hct)] at hto)
  obtain ⟨y, hyt, hyc⟩ := not_subset.1 this
  obtain ⟨hy1, hy2⟩ := hts hyt
  exact Set.disjoint_left.1 hd (hy1.resolve_left hyc) hy2

/-- `p` cannot be separated from `a`. -/
theorem not_sep_a (hiso : ¬IsOpen ({a} : Set D)) :
    ¬Sep (ofD p a b p) (ofD p a b a) :=
  not_sep hiso fun _ hU hp ↦ ((isOpen_iff.1 hU).2 hp).1

/-- `p` cannot be separated from `b`. -/
theorem not_sep_b (hiso : ¬IsOpen ({b} : Set D)) :
    ¬Sep (ofD p a b p) (ofD p a b b) :=
  not_sep hiso fun _ hU hp ↦ ((isOpen_iff.1 hU).2 hp).2

/-- On the points other than `p`, the identity to `D` is continuous. -/
theorem continuous_toD_sub [T1Space D] :
    Continuous (fun x : {y : Glued p a b // y ≠ ofD p a b p} ↦ toD p a b x.val) := by
  refine continuous_def.2 fun U hU ↦ isOpen_induced_iff.2 ⟨toD p a b ⁻¹' (U \ {p}),
    isOpen_of (hU.sdiff isClosed_singleton) fun h ↦ h.2 rfl, ?_⟩
  ext x
  exact ⟨fun h ↦ h.1, fun h ↦ ⟨h, x.property⟩⟩

/-- The glued space is rigid when `D \ {p}` is. -/
theorem rigidSpace [T2Space D] (hap : a ≠ p) (hbp : b ≠ p) (hab : a ≠ b)
    (hia : ¬IsOpen ({a} : Set D)) (hib : ¬IsOpen ({b} : Set D))
    [RigidSpace {x : D // x ≠ p}] : RigidSpace (Glued p a b) := by
  have hfix : ∀ h : Glued p a b ≃ₜ Glued p a b, h (ofD p a b p) = ofD p a b p := by
    intro h
    by_contra hne
    have ka : h (ofD p a b a) = ofD p a b p := by
      by_contra hka
      exact not_sep_a hia (by
        simpa using sep_map h.symm (sep_of_ne hne hka fun heq ↦ hap (h.injective heq).symm))
    have kb : h (ofD p a b b) = ofD p a b p := by
      by_contra hkb
      exact not_sep_b hib (by
        simpa using sep_map h.symm (sep_of_ne hne hkb fun heq ↦ hbp (h.injective heq).symm))
    exact hab (h.injective (ka.trans kb.symm))
  have hmaps : ∀ (h : Glued p a b ≃ₜ Glued p a b) (x : D), x ≠ p →
      toD p a b (h (ofD p a b x)) ≠ p := fun h x hx heq ↦
    hx (h.injective ((hfix h).symm ▸ heq : h (ofD p a b x) = h (ofD p a b p)))
  have hcont : ∀ h : Glued p a b ≃ₜ Glued p a b,
      Continuous (fun x : {x : D // x ≠ p} ↦
        (⟨toD p a b (h (ofD p a b x.val)), hmaps h x.val x.property⟩ : {x : D // x ≠ p})) := by
    intro h
    refine Continuous.subtype_mk ?_ _
    have hc : Continuous (fun x : {x : D // x ≠ p} ↦
        (⟨h (ofD p a b x.val), hmaps h x.val x.property⟩ : {y : Glued p a b // y ≠ ofD p a b p})) :=
      (h.continuous.comp (continuous_ofD.comp continuous_subtypeVal)).subtype_mk _
    exact continuous_toD_sub.comp hc
  refine ⟨fun h ↦ ?_⟩
  let e : {x : D // x ≠ p} ≃ₜ {x : D // x ≠ p} :=
    { toFun := fun x ↦ ⟨toD p a b (h (ofD p a b x.val)), hmaps h x.val x.property⟩
      invFun := fun x ↦ ⟨toD p a b (h.symm (ofD p a b x.val)), hmaps h.symm x.val x.property⟩
      left_inv := fun x ↦ Subtype.ext (h.symm_apply_apply (ofD p a b x.val))
      right_inv := fun x ↦ Subtype.ext (h.apply_symm_apply (ofD p a b x.val))
      continuous_toFun := hcont h
      continuous_invFun := hcont h.symm }
  have he := RigidSpace.out e
  ext x : 1
  change h x = x
  by_cases hx : toD p a b x = p
  · have : x = ofD p a b p := hx
    rw [this, hfix]
  · have := congrArg Subtype.val (DFunLike.congr_fun he ⟨toD p a b x, hx⟩)
    exact this

/-- Compact sets missing `p` are compact in `D`. -/
theorem isCompact_toD [T1Space D] {K : Set (Glued p a b)} (hK : IsCompact K)
    (hp : ofD p a b p ∉ K) :
    IsCompact (ofD p a b ⁻¹' K) := by
  refine isCompact_of_finite_subcover fun U hUo hsU ↦ ?_
  have hcov : K ⊆ ⋃ i, toD p a b ⁻¹' (U i \ {p}) := by
    intro x hx
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hsU hx)
    exact mem_iUnion.2 ⟨i, hi, fun h ↦ hp (by
      have : x = ofD p a b p := h
      exact this ▸ hx)⟩
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover _
    (fun i ↦ isOpen_of ((hUo i).sdiff isClosed_singleton) fun h ↦ h.2 rfl) hcov
  refine ⟨t, fun x hx ↦ ?_⟩
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 (ht hx)
  exact mem_iUnion₂.2 ⟨i, hi, hxi.1⟩

/-- The glued space is not coherent. -/
theorem not_coherentSpace [T2Space D] [CompactSpace D] (hap : a ≠ p)
    (hia : ¬IsOpen ({a} : Set D)) : ¬CoherentSpace (Glued p a b) := by
  intro hcoh
  have : T1Space (Glued p a b) := t1Space
  have hsat : ∀ S : Set (Glued p a b), IsSaturated S := fun S ↦
    Subset.antisymm (fun y hy ↦ by
      by_contra hyS
      exact (mem_sInter.1 hy {y}ᶜ ⟨isOpen_compl_singleton,
        fun z hz h ↦ hyS (mem_singleton_iff.1 h ▸ hz)⟩) rfl) (subset_saturation S)
  obtain ⟨C, hCa, hCc, hCp⟩ :=
    exists_mem_nhds_isClosed_subset (isOpen_compl_singleton.mem_nhds hap)
  have hCk : IsCompact C := hCc.isCompact
  let K₁ : Set (Glued p a b) := insert (ofD p a b p) (toD p a b ⁻¹' (C \ {a}))
  let K₂ : Set (Glued p a b) := ofD p a b '' C
  have hK₂ : IsCompact K₂ := hCk.image continuous_ofD
  have hK₁ : IsCompact K₁ := by
    classical
    refine isCompact_of_finite_subcover fun U hUo hsU ↦ ?_
    obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 (hsU (mem_insert _ _))
    obtain ⟨W, hWs, hWo, haW⟩ := mem_nhds_iff.1 (((isOpen_iff.1 (hUo i₀)).2 hi₀).1)
    obtain ⟨t, ht⟩ := (hCk.diff hWo).elim_finite_subcover (fun i ↦ ofD p a b ⁻¹' U i)
      (fun i ↦ (isOpen_iff.1 (hUo i)).1) (fun x hx ↦ by
        have hx' : ofD p a b x ∈ K₁ := Or.inr ⟨hx.1, fun h ↦ hx.2 (by
          have : x = a := h
          exact this ▸ haW)⟩
        exact mem_iUnion.1 (hsU hx') |>.elim fun i hi ↦ mem_iUnion.2 ⟨i, hi⟩)
    refine ⟨insert i₀ t, fun x hx ↦ ?_⟩
    rcases hx with hx | ⟨hxC, hxa⟩
    · exact mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self _ _, hx ▸ hi₀⟩
    · by_cases hxW : toD p a b x ∈ W
      · exact mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self _ _,
          (hWs hxW).resolve_left fun h ↦ hxa (mem_singleton_iff.2 h)⟩
      · obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 (ht ⟨hxC, hxW⟩)
        exact mem_iUnion₂.2 ⟨i, Finset.mem_insert_of_mem hi, hxi⟩
  have hint := hcoh.isCompact_inter K₁ K₂ hK₁ (hsat _) hK₂ (hsat _)
  have hpK : ofD p a b p ∉ K₁ ∩ K₂ := fun h ↦ by
    obtain ⟨y, hyC, hy⟩ := h.2
    exact hCp hyC (by exact hy)
  have hD := isCompact_toD hint hpK
  have heq : ofD p a b ⁻¹' (K₁ ∩ K₂) = C \ {a} := by
    ext x
    refine ⟨fun h ↦ ?_, fun h ↦ ⟨Or.inr h, x, h.1, rfl⟩⟩
    rcases h.1 with h1 | h1
    · have hxp : x = p := h1
      obtain ⟨y, hyC, hy⟩ := h.2
      have hyx : y = x := hy
      exact (hCp hyC (hyx.trans hxp : y = p)).elim
    · exact h1
  rw [heq] at hD
  have hcl : a ∈ closure (C \ {a}) := by
    refine mem_closure_iff_nhds.2 fun N hN ↦ ?_
    obtain ⟨t, hts, hto, hat⟩ := mem_nhds_iff.1 (inter_mem hN hCa)
    have : ¬t ⊆ {a} := fun h ↦ hia (by
      rwa [show t = {a} from Subset.antisymm h (singleton_subset_iff.2 hat)] at hto)
    obtain ⟨y, hyt, hya⟩ := not_subset.1 this
    exact ⟨y, (hts hyt).1, (hts hyt).2, hya⟩
  exact (hD.isClosed.closure_subset hcl).2 rfl

end TopologyByExample.GluedRoot

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.NyikosPart03
section _Consolidated_006

/-!
# Nyikos's spaces and related constructions (part 3)

Consolidated module combining the following components:
- `NyikosCovering`: The ascending-height cover obstruction
- `NyikosNormal`: Normality of the Nyikos space and its finite-height strips
- `NyikosSeparable`: Hereditary separability of the Nyikos space
- `NyikosOpenRows`: Horizontal traces of open sets in the Nyikos space
- `NyikosHereditaryNormal`: Hereditary normality of the actual Nyikos construction
- `NyikosDowker`: Nyikos's diamond Dowker space on the original carrier
- `NyikosPublicationResults`: Combined statements for the Nyikos construction
- `NyikosArcSpace`: The complete arc space over Nyikos's diamond Dowker space
- `NyikosBernsteinSpace`: The complete Bernstein space over Nyikos's diamond Dowker space

This file was written by Codex (OpenAI's AI model) and Gemini (Google's AI model) working under
the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

/-! ## The ascending-height cover obstruction -/

noncomputable section
open Set Filter Topology
open scoped Cardinal

namespace TopologyByExample.NyikosDowker

open OrdinalCombinatorics
local notation "OmegaOne" => OrdinalCombinatorics.OmegaOne

variable (E : StripEnumeration) (G : GuessingLadderSystem)

/-- The point with specified original ordinal coordinate and vertical height. -/
def rowPoint (k : ℕ) (b : OmegaOne) : BlockSpace E G := physicalEquiv.symm (b, k)

/-- The physical coordinates of a horizontal-row point are the specified ones. -/
@[simp]
theorem physicalEquiv_rowPoint (k : ℕ) (b : OmegaOne) :
    physicalEquiv (rowPoint E G k b) = (b, k) := physicalEquiv.apply_symm_apply _

/-- A horizontal-row point has its specified height. -/
theorem rowPoint_height (k : ℕ) (b : OmegaOne) : (rowPoint E G k b).2.2 = k :=
  congrArg Prod.snd (physicalEquiv_rowPoint E G k b)

/-- A guessed ladder row is contained in every uncountable subset of one horizontal row. -/
theorem exists_ladderRow_subset (S : Set (BlockSpace E G)) (k : ℕ)
    (hrow : S ⊆ {x | x.2.2 = k}) (hS : ¬ S.Countable) :
    ∃ a : OmegaOne, ∃ ha : 0 < a.toOrd.val, ladderRow E G a ha k ⊆ S := by
  let A : Set OmegaOne := {b | rowPoint E G k b ∈ S}
  have hA : ¬ A.Countable := by
    intro h
    apply hS
    apply (h.image (rowPoint E G k)).mono
    intro x hx
    refine ⟨(physicalEquiv x).1, ?_, ?_⟩
    · have he : rowPoint E G k (physicalEquiv x).1 = x := by
        apply physicalEquiv.injective
        rw [physicalEquiv_rowPoint]
        exact Prod.ext rfl (hrow hx).symm
      change rowPoint E G k (physicalEquiv x).1 ∈ S
      rw [he]
      exact hx
    · apply physicalEquiv.injective
      rw [physicalEquiv_rowPoint]
      exact Prod.ext rfl (hrow hx).symm
  obtain ⟨c, hc⟩ := G.guesses A hA
  obtain ⟨a, ha, hac⟩ := exists_blockStart c
  have hladder : ladderRow E G a ha k ⊆ S := by
    rintro x ⟨n, rfl⟩
    have h := hc (mem_range_self n)
    rw [← hac] at h
    exact h
  exact ⟨a, ha, hladder⟩

/-- An uncountable set confined to one row closes over a full upper-right rectangle. -/
theorem uncountable_row_closure (S : Set (BlockSpace E G)) (k : ℕ)
    (hrow : S ⊆ {x | x.2.2 = k}) (hS : ¬ S.Countable) :
    ∃ a : OmegaOne, ∃ _ha : 0 < a.toOrd.val,
      {x : BlockSpace E G | blockCoordinate a 0 ≤ (physicalEquiv x).1 ∧ k ≤ x.2.2} ⊆
        closure S := by
  obtain ⟨a, ha, hladder⟩ := exists_ladderRow_subset E G S k hrow hS
  exact ⟨a, ha, (upper_rectangle_subset_closure_ladderRow E G a ha k).trans
    (closure_mono hladder)⟩

/-- Any uncountable subset has an uncountable horizontal trace. -/
theorem exists_uncountable_row (S : Set (BlockSpace E G)) (hS : ¬ S.Countable) :
    ∃ k : ℕ, ¬ {x : BlockSpace E G | x ∈ S ∧ x.2.2 = k}.Countable := by
  by_contra h
  push Not at h
  apply hS
  apply (countable_iUnion h).mono
  intro x hx
  exact mem_iUnion.2 ⟨x.2.2, hx, rfl⟩

/-- The closure of every uncountable set contains an upper-right rectangle. -/
theorem uncountable_closure (S : Set (BlockSpace E G)) (hS : ¬ S.Countable) :
    ∃ a : OmegaOne, ∃ k : ℕ,
      {x : BlockSpace E G | blockCoordinate a 0 ≤ (physicalEquiv x).1 ∧ k ≤ x.2.2} ⊆
        closure S := by
  obtain ⟨k, hk⟩ := exists_uncountable_row E G S hS
  obtain ⟨a, _, ha⟩ := uncountable_row_closure E G
    {x | x ∈ S ∧ x.2.2 = k} k (fun _ hx ↦ hx.2) hk
  exact ⟨a, k, ha.trans (closure_mono (fun _ hx ↦ hx.1))⟩

/-- A closed subset of a finite-height strip must be countable. -/
theorem countable_closed_subset_height {F : Set (BlockSpace E G)} (hF : IsClosed F)
    (n : ℕ) (hFn : F ⊆ {x | x.2.2 < n}) : F.Countable := by
  by_contra hcount
  obtain ⟨a, k, hrect⟩ := uncountable_closure E G F hcount
  let x := rowPoint E G (max k n) (blockCoordinate a 0)
  have hx : x ∈ closure F := hrect ⟨by rw [physicalEquiv_rowPoint],
    by rw [rowPoint_height]; exact le_max_left k n⟩
  rw [hF.closure_eq] at hx
  have hn := hFn hx
  have hheight : x.2.2 = max k n := rowPoint_height E G _ _
  change x.2.2 < n at hn
  rw [hheight] at hn
  exact (not_lt_of_ge (le_max_right k n)) hn

/-- The block-coordinate carrier has cardinality exactly `ℵ₁`. -/
theorem cardinal_blockSpace : Cardinal.mk (BlockSpace E G) = ℵ₁ :=
  (Cardinal.mk_congr (show BlockSpace E G ≃ OrdinalStrip from physicalEquiv)).trans
    cardinal_ordinalStrip

/-- The constructed carrier is uncountable. -/
theorem not_countable_blockSpace : ¬ Countable (BlockSpace E G) := by
  intro hc
  let := hc
  have h := Cardinal.mk_le_aleph0 (α := BlockSpace E G)
  rw [cardinal_blockSpace E G] at h
  exact Cardinal.aleph0_lt_aleph_one.not_ge h

/-- The ascending finite-height cover has no countable closed shrinking. -/
theorem not_countablyMetacompactSpace : ¬ CountablyMetacompactSpace (BlockSpace E G) := by
  intro hc
  let := hc
  let F (n : ℕ) : Set (BlockSpace E G) := {x | n ≤ x.2.2}
  have hFclosed (n : ℕ) : IsClosed (F n) := by
    convert (isOpen_global_height_lt E G n).isClosed_compl using 1
    ext x
    change n ≤ x.2.2 ↔ ¬ x.2.2 < n
    exact ⟨not_lt_of_ge, le_of_not_gt⟩
  have hFmono : Antitone F := fun _ _ h _ hx ↦ h.trans hx
  have hFempty : ⋂ n, F n = ∅ := by
    apply eq_empty_iff_forall_notMem.2
    intro x hx
    exact (Nat.not_succ_le_self x.2.2) (mem_iInter.1 hx (x.2.2 + 1))
  obtain ⟨U, hUo, hFU, hUempty⟩ :=
    exists_open_supersets_of_countablyMetacompactSpace F hFclosed hFmono hFempty
  have hcount (n : ℕ) : (U n)ᶜ.Countable := by
    apply countable_closed_subset_height E G (hUo n).isClosed_compl n
    intro x hx
    change x.2.2 < n
    exact lt_of_not_ge (fun hn ↦ hx (hFU n hn))
  have hcUnion := countable_iUnion hcount
  have he : ⋃ n, (U n)ᶜ = univ := by rw [← compl_iInter, hUempty, compl_empty]
  rw [he, countable_univ_iff] at hcUnion
  exact not_countable_blockSpace E G hcUnion

end TopologyByExample.NyikosDowker
end

/-! ## Normality of the Nyikos space and its finite-height strips -/

noncomputable section
open Set Topology

namespace TopologyByExample.NyikosDowker

open OrdinalCombinatorics
local notation "OmegaOne" => OrdinalCombinatorics.OmegaOne

variable (E : StripEnumeration) (G : GuessingLadderSystem)

/-- The globally preserved Z record is clopen. -/
theorem isClopen_z (a : OmegaOne) :
    IsClopen (show Set (BlockSpace E G) from (stageFamily E G a).record zIndex |>.carrier) := by
  have hv := global_record_valid E G a zIndex
  refine ⟨?_, hv.isOpen⟩
  have hc := hv.closed
  rw [(stageFamily_good E G a).z_cut] at hc
  exact hc

/-- Every countable closed set is captured by its scheduled Z record. -/
theorem countableClopenEnvelopes : HasCountableClopenEnvelopes (BlockSpace E G) := by
  intro F hF hc
  obtain ⟨a, ha, he⟩ := exists_scheduled E F hc
  have hs : IsClosed ((stageFamily E G a).point ⁻¹' scheduled E a ha) := by
    rw [he]
    exact hF.preimage (isOpenEmbedding_stageInclusion E G a).continuous
  refine ⟨(stageFamily E G a).record zIndex |>.carrier, isClopen_z E G a,
    Record.countable _, ?_⟩
  exact he ▸ (stageFamily_selected E G a).closed_cover ha hs

/-- Two disjoint closed sets in the full space have a countable member. -/
theorem countable_or_countable_of_disjoint_closed {A B : Set (BlockSpace E G)}
    (hA : IsClosed A) (hB : IsClosed B) (hd : Disjoint A B) :
    A.Countable ∨ B.Countable := by
  by_contra hn
  push Not at hn
  obtain ⟨a, j, ha⟩ := uncountable_closure E G A hn.1
  obtain ⟨b, k, hb⟩ := uncountable_closure E G B hn.2
  let x := rowPoint E G (max j k) (max (blockCoordinate a 0) (blockCoordinate b 0))
  have hxA : x ∈ closure A := ha ⟨by
    rw [physicalEquiv_rowPoint]; exact le_max_left _ _, by
    rw [rowPoint_height]; exact le_max_left _ _⟩
  have hxB : x ∈ closure B := hb ⟨by
    rw [physicalEquiv_rowPoint]; exact le_max_right _ _, by
    rw [rowPoint_height]; exact le_max_right _ _⟩
  rw [hA.closure_eq] at hxA
  rw [hB.closure_eq] at hxB
  exact disjoint_left.1 hd hxA hxB

instance : NormalSpace (BlockSpace E G) :=
  normalSpace_of_countable_clopen_envelopes (countableClopenEnvelopes E G)
    (fun _ _ ↦ countable_or_countable_of_disjoint_closed E G)

/-- The open subspace below a finite vertical height. -/
def HeightSpace (k : ℕ) := {x : BlockSpace E G // x.2.2 < k}

instance (k : ℕ) : TopologicalSpace (HeightSpace E G k) := inferInstanceAs
  (TopologicalSpace {x : BlockSpace E G // x.2.2 < k})

instance (k : ℕ) : T2Space (HeightSpace E G k) := inferInstanceAs
  (T2Space {x : BlockSpace E G // x.2.2 < k})

instance (k : ℕ) : ZeroDimensionalSpace (HeightSpace E G k) :=
  zeroDimensionalSpace_of_isInducing
    (show IsEmbedding (Subtype.val : HeightSpace E G k → BlockSpace E G) from
      IsEmbedding.subtypeVal).isInducing

instance (k : ℕ) : LocallyCompactSpace (HeightSpace E G k) :=
  (isOpen_global_height_lt E G k).isOpenEmbedding_subtypeVal.locallyCompactSpace

/-- Both the Z and the W record supply countable clopen envelopes in a strip. -/
theorem height_countableClopenEnvelopes (k : ℕ) :
    HasCountableClopenEnvelopes (HeightSpace E G k) := by
  intro F hF hc
  let A : Set (BlockSpace E G) := Subtype.val '' F
  obtain ⟨a, ha, he⟩ := exists_scheduled E A (hc.image Subtype.val)
  have hheight : scheduled E a ha ⊆ {x | x.2.2 < k} := by
    rw [he]
    rintro _ ⟨x, _, rfl⟩
    exact x.property
  have hclosed : IsClosed ((fun x : {x : (stageFamily E G a).Space | x.val.2.2 < k} ↦
      x.val.val) ⁻¹' scheduled E a ha) := by
    let f : {x : (stageFamily E G a).Space | x.val.2.2 < k} → HeightSpace E G k :=
      fun x ↦ ⟨stageInclusion E G a x.val, x.property⟩
    have hf : Continuous f := ((isOpenEmbedding_stageInclusion E G a).continuous.comp
      continuous_subtypeVal).subtype_mk _
    have hp : f ⁻¹' F = (fun x : {x : (stageFamily E G a).Space | x.val.2.2 < k} ↦
        x.val.val) ⁻¹' A := by
      ext x
      change f x ∈ F ↔ (f x).val ∈ Subtype.val '' F
      exact (Subtype.val_injective.mem_set_image).symm
    rw [he, ← hp]
    exact hF.preimage hf
  have hz : ∀ (r : Record), r.carrier.Countable →
      IsClopen ((Subtype.val : HeightSpace E G k → BlockSpace E G) ⁻¹' r.carrier) →
      A ⊆ r.carrier → ∃ Z : Set (HeightSpace E G k),
        IsClopen Z ∧ Z.Countable ∧ F ⊆ Z := by
    intro r hr hro hAr
    refine ⟨Subtype.val ⁻¹' r.carrier, hro, hr.preimage Subtype.val_injective, ?_⟩
    exact fun x hx ↦ hAr ⟨x, hx, rfl⟩
  rcases (stageFamily_selected E G a).relative_cover ha k hheight hclosed with h | h
  · apply hz ((stageFamily E G a).record zIndex) (Record.countable _)
      ((isClopen_z E G a).preimage continuous_subtypeVal)
    exact he ▸ h
  · apply hz ((stageFamily E G a).record (wIndex k)) (Record.countable _)
    · have hv := global_record_valid E G a (wIndex k)
      refine ⟨?_, hv.isOpen.preimage continuous_subtypeVal⟩
      rw [← isOpen_compl_iff]
      have ho : IsOpen {x : BlockSpace E G | x.2.2 < k ∧
          x ∉ ((stageFamily E G a).record (wIndex k)).carrier} := by
        have hc := hv.closed
        rw [(stageFamily_good E G a).w_cut k] at hc
        exact hc
      convert ho.preimage (continuous_subtypeVal (p := fun x : BlockSpace E G ↦ x.2.2 < k))
        using 1
      ext x
      exact ⟨fun hx ↦ ⟨x.property, hx⟩, fun hx ↦ hx.2⟩
    · exact he ▸ h

/-- Two disjoint relatively closed sets in a finite-height strip have a countable member. -/
theorem height_countable_or_countable_of_disjoint_closed (k : ℕ)
    {A B : Set (HeightSpace E G k)} (hA : IsClosed A) (hB : IsClosed B)
    (hd : Disjoint A B) : A.Countable ∨ B.Countable := by
  have rect {S : Set (HeightSpace E G k)} (hS : ¬ S.Countable) :
      ∃ a : OmegaOne, ∃ j < k,
        {x : BlockSpace E G | blockCoordinate a 0 ≤ (physicalEquiv x).1 ∧ j ≤ x.2.2} ⊆
          closure (Subtype.val '' S) := by
    have hi : ¬ (Subtype.val '' S).Countable := fun h ↦
      hS (countable_of_injective_of_countable_image Subtype.val_injective.injOn h)
    obtain ⟨j, hj⟩ := exists_uncountable_row E G (Subtype.val '' S) hi
    have hne : {x : BlockSpace E G | x ∈ Subtype.val '' S ∧ x.2.2 = j}.Nonempty :=
      Set.ne_empty_iff_nonempty.1 (fun he ↦ hj (he ▸ countable_empty))
    obtain ⟨x, ⟨y, hy, rfl⟩, hxy⟩ := hne
    obtain ⟨a, _, ha⟩ := uncountable_row_closure E G
      {x | x ∈ Subtype.val '' S ∧ x.2.2 = j} j (fun _ hx ↦ hx.2) hj
    exact ⟨a, j, hxy ▸ y.property, ha.trans (closure_mono (fun _ hx ↦ hx.1))⟩
  by_contra hn
  push Not at hn
  obtain ⟨a, j, hj, ha⟩ := rect hn.1
  obtain ⟨b, l, hl, hb⟩ := rect hn.2
  let x : HeightSpace E G k := ⟨rowPoint E G (max j l)
    (max (blockCoordinate a 0) (blockCoordinate b 0)), by
      rw [rowPoint_height]; exact max_lt hj hl⟩
  have hi : IsEmbedding (Subtype.val : HeightSpace E G k → BlockSpace E G) :=
    IsEmbedding.subtypeVal
  have hxA : x ∈ closure A := by
    have he : closure A = (Subtype.val : HeightSpace E G k → BlockSpace E G) ⁻¹'
        closure (Subtype.val '' A) := hi.closure_eq_preimage_closure_image A
    rw [he]
    apply ha
    exact ⟨by rw [physicalEquiv_rowPoint]; exact le_max_left _ _, by
      rw [rowPoint_height]; exact le_max_left _ _⟩
  have hxB : x ∈ closure B := by
    have he : closure B = (Subtype.val : HeightSpace E G k → BlockSpace E G) ⁻¹'
        closure (Subtype.val '' B) := hi.closure_eq_preimage_closure_image B
    rw [he]
    apply hb
    exact ⟨by rw [physicalEquiv_rowPoint]; exact le_max_right _ _, by
      rw [rowPoint_height]; exact le_max_right _ _⟩
  rw [hA.closure_eq] at hxA
  rw [hB.closure_eq] at hxB
  exact disjoint_left.1 hd hxA hxB

instance (k : ℕ) : NormalSpace (HeightSpace E G k) :=
  normalSpace_of_countable_clopen_envelopes (height_countableClopenEnvelopes E G k)
    (fun _ _ ↦ height_countable_or_countable_of_disjoint_closed E G k)

end TopologyByExample.NyikosDowker
end

/-! ## Hereditary separability of the Nyikos space -/

noncomputable section
open Set Filter Topology TopologicalSpace

namespace TopologyByExample.NyikosDowker

open OrdinalCombinatorics
local notation "OmegaOne" => OrdinalCombinatorics.OmegaOne

variable (E : StripEnumeration) (G : GuessingLadderSystem)

/-- Any subset with bounded physical first coordinates is countable. -/
theorem countable_of_bounded {S : Set (BlockSpace E G)} (b : OmegaOne)
    (hS : ∀ x ∈ S, (physicalEquiv x).1 < b) : S.Countable :=
  Record.countable { carrier := S, bound := b, support := hS, cut := none }

/-- Each horizontal trace contains a countable subset dense in that trace. -/
theorem exists_countable_dense_row_subset (S : Set (BlockSpace E G)) (k : ℕ)
    (hrow : S ⊆ {x | x.2.2 = k}) :
    ∃ D : Set (BlockSpace E G), D.Countable ∧ D ⊆ S ∧ S ⊆ closure D := by
  by_cases hS : S.Countable
  · exact ⟨S, hS, subset_rfl, subset_closure⟩
  · obtain ⟨a, ha, hladder⟩ := exists_ladderRow_subset E G S k hrow hS
    let B : Set (BlockSpace E G) := {x | x ∈ S ∧ (physicalEquiv x).1 < blockCoordinate a 0}
    have hB : B.Countable := countable_of_bounded E G (blockCoordinate a 0) (fun _ hx ↦ hx.2)
    have hL : (ladderRow E G a ha k).Countable := countable_range _
    refine ⟨ladderRow E G a ha k ∪ B, hL.union hB, union_subset hladder (fun _ hx ↦ hx.1), ?_⟩
    intro x hx
    by_cases hfirst : (physicalEquiv x).1 < blockCoordinate a 0
    · exact subset_closure (Or.inr ⟨hx, hfirst⟩)
    · apply closure_mono (subset_union_left : ladderRow E G a ha k ⊆ _) _
      exact upper_rectangle_subset_closure_ladderRow E G a ha k
        ⟨le_of_not_gt hfirst, (hrow hx).ge⟩

/-- Every subset contains a countable subset dense in it. -/
theorem exists_countable_dense_subset (S : Set (BlockSpace E G)) :
    ∃ D : Set (BlockSpace E G), D.Countable ∧ D ⊆ S ∧ S ⊆ closure D := by
  classical
  have h (k : ℕ) := exists_countable_dense_row_subset E G
    {x | x ∈ S ∧ x.2.2 = k} k (fun _ hx ↦ hx.2)
  choose D hDc hDS hDense using h
  refine ⟨⋃ k, D k, countable_iUnion hDc, ?_, ?_⟩
  · intro x hx
    obtain ⟨k, hk⟩ := mem_iUnion.1 hx
    exact (hDS k hk).1
  · intro x hx
    exact closure_mono (subset_iUnion D x.2.2) (hDense x.2.2 ⟨hx, rfl⟩)

/-- Every subspace of the actual constructed space is separable. -/
theorem separableSpace_subspace (S : Set (BlockSpace E G)) : SeparableSpace S := by
  obtain ⟨D, hDc, hDS, hDense⟩ := exists_countable_dense_subset E G S
  rw [separableSpace_iff]
  refine ⟨(Subtype.val : S → BlockSpace E G) ⁻¹' D,
    hDc.preimage Subtype.val_injective, ?_⟩
  apply Subtype.dense_iff.2
  have he : (Subtype.val : S → BlockSpace E G) '' (Subtype.val ⁻¹' D) = D := by
    ext x
    constructor
    · rintro ⟨y, hy, rfl⟩
      exact hy
    · intro hx
      exact ⟨⟨x, hDS hx⟩, hx, rfl⟩
  rw [he]
  exact hDense

/-- In particular the constructed space is separable. -/
instance : SeparableSpace (BlockSpace E G) := by
  obtain ⟨D, hDc, _, hDense⟩ := exists_countable_dense_subset E G univ
  exact ⟨⟨D, hDc, fun _ ↦ hDense (mem_univ _)⟩⟩

end TopologyByExample.NyikosDowker
end

/-! ## Horizontal traces of open sets in the Nyikos space -/

noncomputable section
open Set Topology

namespace TopologyByExample.NyikosDowker

open OrdinalCombinatorics
local notation "OmegaOne" => OrdinalCombinatorics.OmegaOne

variable (E : StripEnumeration) (G : GuessingLadderSystem)

/-- Every full horizontal row is uncountable. -/
theorem not_countable_row (k : ℕ) : ¬ {x : BlockSpace E G | x.2.2 = k}.Countable := by
  intro hc
  obtain ⟨b, hb⟩ := exists_bound_of_countable (hc.image (fun x ↦ (physicalEquiv x).1))
  have h := hb ⟨rowPoint E G k b, rowPoint_height E G k b,
    congrArg Prod.fst (physicalEquiv_rowPoint E G k b)⟩
  exact lt_irrefl b h

/-- An uncountable complementary row forces the open upper part to be bounded. -/
theorem bounded_upper_part_of_uncountable_compl_row {U : Set (BlockSpace E G)}
    (hU : IsOpen U) (k : ℕ) (hc : ¬ {x | x ∉ U ∧ x.2.2 = k}.Countable) :
    ∃ a : OmegaOne, ∀ x ∈ U, k ≤ x.2.2 → (physicalEquiv x).1 < blockCoordinate a 0 := by
  obtain ⟨a, _, ha⟩ := uncountable_row_closure E G
    {x | x ∉ U ∧ x.2.2 = k} k (fun _ hx ↦ hx.2) hc
  refine ⟨a, fun x hx hk ↦ ?_⟩
  by_contra hn
  have hxc : x ∈ closure {x | x ∉ U ∧ x.2.2 = k} := ha ⟨le_of_not_gt hn, hk⟩
  have hs : {x : BlockSpace E G | x ∉ U ∧ x.2.2 = k} ⊆ Uᶜ := fun _ hx ↦ hx.1
  exact (closure_minimal hs hU.isClosed_compl hxc) hx

/-- Each horizontal trace of an open set is countable or co-countable. -/
theorem open_row_dichotomy {U : Set (BlockSpace E G)} (hU : IsOpen U) (k : ℕ) :
    {x | x ∈ U ∧ x.2.2 = k}.Countable ∨ {x | x ∉ U ∧ x.2.2 = k}.Countable := by
  by_cases hc : {x : BlockSpace E G | x ∉ U ∧ x.2.2 = k}.Countable
  · exact Or.inr hc
  · obtain ⟨a, ha⟩ := bounded_upper_part_of_uncountable_compl_row E G hU k hc
    exact Or.inl (countable_of_bounded E G (blockCoordinate a 0)
      (fun x hx ↦ ha x hx.1 hx.2.ge))

/-- A countable open row has an uncountable complementary row. -/
theorem uncountable_compl_row_of_countable {U : Set (BlockSpace E G)} (k : ℕ)
    (hc : {x | x ∈ U ∧ x.2.2 = k}.Countable) :
    ¬ {x | x ∉ U ∧ x.2.2 = k}.Countable := by
  intro hn
  apply not_countable_row E G k
  apply (hc.union hn).mono
  intro x hx
  by_cases hxu : x ∈ U
  · exact Or.inl ⟨hxu, hx⟩
  · exact Or.inr ⟨hxu, hx⟩

/-- If every row trace is uncountable, the open set has countable complement. -/
theorem countable_compl_of_uncountable_rows {U : Set (BlockSpace E G)} (hU : IsOpen U)
    (h : ∀ k, ¬ {x | x ∈ U ∧ x.2.2 = k}.Countable) : Uᶜ.Countable := by
  have hc (k : ℕ) : {x : BlockSpace E G | x ∉ U ∧ x.2.2 = k}.Countable :=
    (open_row_dichotomy E G hU k).resolve_left (h k)
  apply (countable_iUnion hc).mono
  exact fun x hx ↦ mem_iUnion.2 ⟨x.2.2, hx, rfl⟩

/-- Below the first countable row, the omitted points form a countable set. -/
theorem countable_compl_below_first {U : Set (BlockSpace E G)} (hU : IsOpen U) (k : ℕ)
    (h : ∀ j < k, ¬ {x | x ∈ U ∧ x.2.2 = j}.Countable) :
    {x : BlockSpace E G | x ∉ U ∧ x.2.2 < k}.Countable := by
  have hc (j : Fin k) : {x : BlockSpace E G | x ∉ U ∧ x.2.2 = j.val}.Countable :=
    (open_row_dichotomy E G hU j.val).resolve_left (h j.val j.isLt)
  apply (countable_iUnion hc).mono
  exact fun x hx ↦ mem_iUnion.2 ⟨⟨x.2.2, hx.2⟩, hx.1, rfl⟩

/-- A G record captures all points of an open set above its first countable row. -/
theorem exists_g_cover_upper {U : Set (BlockSpace E G)} (hU : IsOpen U) (k : ℕ)
    (hc : {x | x ∈ U ∧ x.2.2 = k}.Countable) :
    ∃ a : OmegaOne, ∀ x ∈ U, k ≤ x.2.2 →
      x ∈ ((stageFamily E G a).record (gIndex k)).carrier := by
  obtain ⟨a, ha⟩ := bounded_upper_part_of_uncountable_compl_row E G hU k
    (uncountable_compl_row_of_countable E G k hc)
  refine ⟨a, fun x hx hk ↦ ?_⟩
  have hxa : x.1 < a := (blockCoordinate_lt_start_iff x.1 a x.2.1).1 (ha x hx hk)
  exact (stageFamily_good E G a).g_contains k ⟨x, hxa⟩ hk

/-- The complement of a G record is open within the corresponding finite-height strip. -/
theorem isOpen_height_sdiff_g (a : OmegaOne) (k : ℕ) :
    IsOpen {x : BlockSpace E G | x.2.2 < k ∧
      x ∉ ((stageFamily E G a).record (gIndex k)).carrier} := by
  have hc := (global_record_valid E G a (gIndex k)).closed
  rw [(stageFamily_good E G a).g_cut k] at hc
  exact hc

end TopologyByExample.NyikosDowker
end

/-! ## Hereditary normality of the actual Nyikos construction -/

noncomputable section
open Set Topology

namespace TopologyByExample.NyikosDowker

open OrdinalCombinatorics
local notation "OmegaOne" => OrdinalCombinatorics.OmegaOne

variable (E : StripEnumeration) (G : GuessingLadderSystem)

/-- A first countable horizontal trace gives a normal open subspace. -/
theorem normalSpace_open_of_first_countable_row {U : Set (BlockSpace E G)}
    (hU : IsOpen U) (k : ℕ) (hk : {x | x ∈ U ∧ x.2.2 = k}.Countable)
    (hmin : ∀ j < k, ¬ {x | x ∈ U ∧ x.2.2 = j}.Countable) : NormalSpace U := by
  obtain ⟨a, ha⟩ := exists_g_cover_upper E G hU k hk
  let C : Set (BlockSpace E G) := ((stageFamily E G a).record (gIndex k)).carrier
  have hCo : IsOpen C := (global_record_valid E G a (gIndex k)).isOpen
  have hCc : C.Countable := Record.countable _
  have hsmall := countable_compl_below_first E G hU k hmin
  let V : Set U := Subtype.val ⁻¹' C
  have hbelow (x : U) (hx : x ∉ V) : x.val.2.2 < k :=
    lt_of_not_ge (fun hn ↦ hx (ha x.val x.property hn))
  have hV : IsClopen V := by
    refine ⟨?_, hCo.preimage continuous_subtypeVal⟩
    rw [← isOpen_compl_iff]
    have he : Vᶜ = (Subtype.val : U → BlockSpace E G) ⁻¹'
        {x | x.2.2 < k ∧ x ∉ C} := by
      ext x
      exact ⟨fun hx ↦ ⟨hbelow x hx, hx⟩, fun hx ↦ hx.2⟩
    rw [he]
    exact (isOpen_height_sdiff_g E G a k).preimage continuous_subtypeVal
  let : LocallyCompactSpace U := hU.isOpenEmbedding_subtypeVal.locallyCompactSpace
  let : Countable V := (hCc.preimage Subtype.val_injective).to_subtype
  let : LocallyCompactSpace V := hV.isOpen.isOpenEmbedding_subtypeVal.locallyCompactSpace
  let : SigmaCompactSpace V := sigmaCompactSpace_of_countable
  let : NormalSpace V := inferInstance
  let R : Set (HeightSpace E G k) := {x | x.val ∈ U ∧ x.val ∉ C}
  have hRo : IsOpen R := by
    have ho := (hU.inter (isOpen_height_sdiff_g E G a k)).preimage
      (continuous_subtypeVal (p := fun x : BlockSpace E G ↦ x.2.2 < k))
    have he : R = (Subtype.val : HeightSpace E G k → BlockSpace E G) ⁻¹'
        (U ∩ {x | x.2.2 < k ∧ x ∉ C}) := by
      ext x
      exact ⟨fun hx ↦ ⟨hx.1, x.property, hx.2⟩, fun hx ↦ ⟨hx.1, hx.2.2⟩⟩
    rw [he]
    exact ho
  have hRc : Rᶜ.Countable := by
    apply ((hsmall.union hCc).preimage
      (Subtype.val_injective : Function.Injective (Subtype.val : HeightSpace E G k →
        BlockSpace E G))).mono
    intro x hx
    by_cases hxU : x.val ∈ U
    · exact Or.inr (by by_contra hn; exact hx ⟨hxU, hn⟩)
    · exact Or.inl ⟨hxU, x.property⟩
  let : NormalSpace R := normalSpace_of_open_countable_compl
    (height_countableClopenEnvelopes E G k) hRo hRc
  let e : (Vᶜ : Set U) ≃ₜ R :=
    { toEquiv :=
        { toFun := fun x ↦ ⟨⟨x.val.val, hbelow x.val x.property⟩,
            x.val.property, x.property⟩
          invFun := fun x ↦ ⟨⟨x.val.val, x.property.1⟩, x.property.2⟩
          left_inv := fun _ ↦ rfl
          right_inv := fun _ ↦ rfl }
      continuous_toFun := by
        apply Continuous.subtype_mk
        change Continuous (fun x : (Vᶜ : Set U) ↦
          (⟨x.val.val, hbelow x.val x.property⟩ : HeightSpace E G k))
        exact (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _
      continuous_invFun := by
        apply Continuous.subtype_mk
        change Continuous (fun x : R ↦ (⟨x.val.val, x.property.1⟩ : U))
        have hc₁ : Continuous (Subtype.val : R → HeightSpace E G k) :=
          continuous_subtypeVal
        have hc₂ : Continuous (Subtype.val : HeightSpace E G k → BlockSpace E G) :=
          continuous_subtypeVal
        exact (hc₂.comp hc₁).subtype_mk _ }
  let : NormalSpace (Vᶜ : Set U) := e.symm.normalSpace
  exact normalSpace_of_isClopen hV

/-- Every open subspace of the actual constructed topology is normal. -/
theorem normalSpace_open (U : Set (BlockSpace E G)) (hU : IsOpen U) : NormalSpace U := by
  classical
  by_cases h : ∃ k : ℕ, {x | x ∈ U ∧ x.2.2 = k}.Countable
  · exact normalSpace_open_of_first_countable_row E G hU (Nat.find h) (Nat.find_spec h)
      (fun j hj ↦ Nat.find_min h hj)
  · push Not at h
    exact normalSpace_of_open_countable_compl (countableClopenEnvelopes E G) hU
      (countable_compl_of_uncountable_rows E G hU h)

instance : CompletelyNormalSpace (BlockSpace E G) :=
  CompletelyNormalSpace.of_forall_isOpen_normalSpace (normalSpace_open E G)

end TopologyByExample.NyikosDowker
end

/-! ## Nyikos's diamond Dowker space on the original carrier -/

noncomputable section
open Set Filter Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.NyikosDowker

open OrdinalCombinatorics
local notation "OmegaOne" => OrdinalCombinatorics.OmegaOne

variable (E : StripEnumeration) (G : GuessingLadderSystem)

instance : ScatteredSpace (BlockSpace E G) := by
  refine scatteredSpace_iff_exists_isolated.2 fun S hS ↦ ?_
  obtain ⟨_, ⟨x, hx, rfl⟩, hmin⟩ := wellFounded_lt.has_min _ (hS.image (fun x ↦ x.1))
  refine ⟨x, hx, basic E G x.1 x.2 0,
    (hasBasis_basic E G x.1 x.2).mem_of_mem trivial, ?_⟩
  rintro y ⟨hy, hyS⟩
  rcases basic_support E G x.1 x.2 0 hy with he | he
  · exact he
  · exact False.elim (hmin y.1 ⟨y, hyS, rfl⟩ he.1)

instance : CompletelyNormalSpace (PhysicalSpace E G) :=
  (physicalHomeomorph E G).isInducing.completelyNormalSpace

instance : SeparableSpace (PhysicalSpace E G) :=
  (physicalHomeomorph E G).isOpenEmbedding.separableSpace

instance : ScatteredSpace (PhysicalSpace E G) :=
  ScatteredSpace.of_injective (physicalHomeomorph E G).injective
    (physicalHomeomorph E G).continuous

instance : Nonempty (PhysicalSpace E G) := inferInstanceAs (Nonempty OrdinalStrip)

instance : Infinite (PhysicalSpace E G) :=
  Cardinal.aleph0_le_mk_iff.1 (by
    rw [cardinal_physicalSpace E G]
    exact Cardinal.aleph0_le_aleph 1)

instance : Nontrivial (PhysicalSpace E G) := inferInstance

/-- Every subspace of the original-carrier topology is separable. -/
theorem physical_separableSpace_subspace (S : Set (PhysicalSpace E G)) : SeparableSpace S := by
  let e := (physicalHomeomorph E G).isEmbedding.homeomorphImage S
  let : SeparableSpace (physicalHomeomorph E G '' S) :=
    separableSpace_subspace E G _
  exact e.isOpenEmbedding.separableSpace

/-- Every point in the original carrier has a countable open neighbourhood. -/
theorem physical_exists_countable_open_nhds (x : PhysicalSpace E G) :
    ∃ U : Set (PhysicalSpace E G), U.Countable ∧ IsOpen U ∧ x ∈ U := by
  obtain ⟨U, hc, ho, hx⟩ := exists_countable_open_nhds E G (physicalHomeomorph E G x)
  exact ⟨physicalHomeomorph E G ⁻¹' U, hc.preimage (physicalHomeomorph E G).injective,
    ho.preimage (physicalHomeomorph E G).continuous, hx⟩

/-- The original-carrier space has no point-finite refinement of every countable open cover. -/
theorem physical_not_countablyMetacompactSpace :
    ¬CountablyMetacompactSpace (PhysicalSpace E G) := fun h ↦
  not_countablyMetacompactSpace E G
    ((Homeomorph.countablyMetacompactSpace_iff (physicalHomeomorph E G)).mp h)

/-- The original-carrier space is not countably paracompact. -/
theorem physical_not_countablyParacompactSpace :
    ¬CountablyParacompactSpace (PhysicalSpace E G) := by
  intro h
  let := h
  exact physical_not_countablyMetacompactSpace E G inferInstance

/-- The product of the original-carrier space with the unit interval is not normal. -/
theorem physical_not_normalSpace_prod_unitInterval :
    ¬NormalSpace (PhysicalSpace E G × unitInterval) :=
  not_normalSpace_prod_unitInterval_of_not_countablyParacompactSpace
    (physical_not_countablyParacompactSpace E G)

/-- The delayed enumeration chosen from diamond. -/
def diamondEnumeration (h : Diamond) : StripEnumeration := Classical.choice h.stripEnumeration

/-- The whole-ladder guessing system chosen from diamond. -/
def diamondLadders (h : Diamond) : GuessingLadderSystem := Classical.choice h.guessing_ladders

/-- Nyikos's actual diamond construction on `ω₁ × ℕ`. -/
abbrev Space (h : Diamond) := PhysicalSpace (diamondEnumeration h) (diamondLadders h)

/-- The conditional construction has cardinality exactly `ℵ₁`. -/
theorem cardinal_space (h : Diamond) : Cardinal.mk (Space h) = ℵ₁ :=
  cardinal_physicalSpace _ _

/-- Diamond identifies this cardinality with the continuum. -/
theorem cardinal_space_continuum (h : Diamond) : Cardinal.mk (Space h) = Cardinal.continuum :=
  (cardinal_space h).trans h.continuum_hypothesis.symm

end TopologyByExample.NyikosDowker
end

/-! ## Combined statements for the Nyikos construction -/

noncomputable section
open Set Filter Topology

namespace TopologyByExample.NyikosDowker

open OrdinalCombinatorics
local notation "OmegaOne" => OrdinalCombinatorics.OmegaOne

variable (E : StripEnumeration) (G : GuessingLadderSystem)

/-- The recursively chosen neighbourhood expressed in the original physical coordinates. -/
def physicalBasic (x : PhysicalSpace E G) (n : ℕ) : Set (PhysicalSpace E G) :=
  physicalHomeomorph E G ⁻¹'
    basic E G (physicalHomeomorph E G x).1 (physicalHomeomorph E G x).2 n

/-- Compact clopen neighbourhood bases and the exact open embeddings of earlier stages. -/
theorem compact_clopen_bases_and_stages :
    (∀ x : PhysicalSpace E G,
      (𝓝 x).HasBasis (fun _ : ℕ ↦ True) (physicalBasic E G x) ∧
      ∀ n, IsCompact (physicalBasic E G x n) ∧ IsClopen (physicalBasic E G x n)) ∧
    (∀ a : OmegaOne, IsOpenEmbedding
      ((physicalHomeomorph E G).symm ∘ stageInclusion E G a)) := by
  constructor
  · intro x
    constructor
    · exact (physicalHomeomorph E G).isInducing.nhds_eq_comap x ▸
        (hasBasis_basic E G (physicalHomeomorph E G x).1
          (physicalHomeomorph E G x).2).comap (physicalHomeomorph E G)
    · intro n
      exact ⟨(physicalHomeomorph E G).isCompact_preimage.2 (isCompact_basic E G _ _ n),
        (isClopen_basic E G _ _ n).preimage (physicalHomeomorph E G).continuous⟩
  · intro a
    exact (physicalHomeomorph E G).symm.isOpenEmbedding.comp
      (isOpenEmbedding_stageInclusion E G a)

/-- Countable clopen envelopes together with normality of the whole constructed space. -/
theorem normal_and_countable_envelopes :
    NormalSpace (BlockSpace E G) ∧ HasCountableClopenEnvelopes (BlockSpace E G) :=
  ⟨inferInstance, countableClopenEnvelopes E G⟩

/-- Countable clopen envelopes and normality hold in every finite-height strip. -/
theorem height_normal_and_countable_envelopes (k : ℕ) :
    NormalSpace (HeightSpace E G k) ∧ HasCountableClopenEnvelopes (HeightSpace E G k) :=
  ⟨inferInstance, height_countableClopenEnvelopes E G k⟩

/-- Both the specified-ladder and arbitrary-uncountable-set closure conclusions. -/
theorem ladder_and_uncountable_closures :
    (∀ (a : OmegaOne) (ha : 0 < a.toOrd.val) (k : ℕ),
      {x : BlockSpace E G | blockCoordinate a 0 ≤ (physicalEquiv x).1 ∧ k ≤ x.2.2} ⊆
        closure (ladderRow E G a ha k)) ∧
    (∀ S : Set (BlockSpace E G), ¬ S.Countable → ∃ a : OmegaOne, ∃ k : ℕ,
      {x : BlockSpace E G | blockCoordinate a 0 ≤ (physicalEquiv x).1 ∧ k ≤ x.2.2} ⊆
        closure S) :=
  ⟨upper_rectangle_subset_closure_ladderRow E G, uncountable_closure E G⟩

end TopologyByExample.NyikosDowker
end

/-! ## The complete arc space over Nyikos's diamond Dowker space -/

noncomputable section
namespace TopologyByExample

open OrdinalCombinatorics
local notation "OmegaOne" => OrdinalCombinatorics.OmegaOne

/-- The complete arc space over Nyikos's diamond Dowker space. -/
abbrev NyikosArcSpace (hdiam : Diamond) : Type := CompleteArcSpace (NyikosDowker.Space hdiam)

namespace NyikosArcSpace

/-- `NyikosArcSpace hdiam` is nonempty. -/
theorem nonempty (hdiam : Diamond) : Nonempty (NyikosArcSpace hdiam) := inferInstance

/-- `NyikosArcSpace hdiam` is nontrivial. -/
theorem nontrivial (hdiam : Diamond) : Nontrivial (NyikosArcSpace hdiam) := inferInstance

/-- `NyikosArcSpace hdiam` is Hausdorff. -/
theorem t2Space (hdiam : Diamond) : T2Space (NyikosArcSpace hdiam) := inferInstance

/-- `NyikosArcSpace hdiam` is completely normal. -/
theorem completelyNormalSpace (hdiam : Diamond) : CompletelyNormalSpace (NyikosArcSpace hdiam) :=
  inferInstance

/-- `NyikosArcSpace hdiam` is not countably metacompact. -/
theorem not_countablyMetacompactSpace (hdiam : Diamond) :
    ¬CountablyMetacompactSpace (NyikosArcSpace hdiam) :=
  CompleteArcSpace.not_countablyMetacompactSpace_of_not
    (NyikosDowker.physical_not_countablyMetacompactSpace _ _)

/-- `NyikosArcSpace hdiam` is not perfectly normal. -/
theorem not_perfectlyNormalSpace (hdiam : Diamond) :
    ¬PerfectlyNormalSpace (NyikosArcSpace hdiam) := by
  refine CompleteArcSpace.not_perfectlyNormalSpace_of_not fun h ↦ ?_
  let := h
  exact NyikosDowker.physical_not_countablyParacompactSpace
    (NyikosDowker.diamondEnumeration hdiam) (NyikosDowker.diamondLadders hdiam) inferInstance

/-- `NyikosArcSpace hdiam` is connected. -/
theorem connectedSpace (hdiam : Diamond) : ConnectedSpace (NyikosArcSpace hdiam) := inferInstance

/-- `NyikosArcSpace hdiam` is preconnected. -/
theorem preconnectedSpace (hdiam : Diamond) : PreconnectedSpace (NyikosArcSpace hdiam) :=
  inferInstance

/-- `NyikosArcSpace hdiam` is locally path connected. -/
theorem locallyPathConnectedSpace (hdiam : Diamond) :
    LocallyPathConnectedSpace (NyikosArcSpace hdiam) := inferInstance

/-- `NyikosArcSpace hdiam` is arc connected. -/
theorem injectivelyPathConnectedSpace (hdiam : Diamond) : InjectivelyPathConnectedSpace
    (NyikosArcSpace hdiam) :=
  inferInstance

/-- `NyikosArcSpace hdiam` is locally arc connected. -/
theorem locallyInjectivelyPathConnectedSpace (hdiam : Diamond) :
    LocallyInjectivelyPathConnectedSpace (NyikosArcSpace hdiam) := inferInstance

end NyikosArcSpace

end TopologyByExample
end

/-! ## The complete Bernstein space over Nyikos's diamond Dowker space -/

noncomputable section
namespace TopologyByExample

open OrdinalCombinatorics
local notation "OmegaOne" => OrdinalCombinatorics.OmegaOne

/-- The complete Bernstein space over Nyikos's diamond Dowker space. -/
abbrev NyikosBernsteinSpace (hdiam : Diamond) : Type :=
  CompleteBernsteinSpace (NyikosDowker.Space hdiam)

namespace NyikosBernsteinSpace

/-- `NyikosBernsteinSpace hdiam` is nonempty. -/
theorem nonempty (hdiam : Diamond) : Nonempty (NyikosBernsteinSpace hdiam) := inferInstance

/-- `NyikosBernsteinSpace hdiam` is nontrivial. -/
theorem nontrivial (hdiam : Diamond) : Nontrivial (NyikosBernsteinSpace hdiam) := inferInstance

/-- `NyikosBernsteinSpace hdiam` is Hausdorff. -/
theorem t2Space (hdiam : Diamond) : T2Space (NyikosBernsteinSpace hdiam) := inferInstance

/-- `NyikosBernsteinSpace hdiam` is completely normal. -/
theorem completelyNormalSpace (hdiam : Diamond) :
    CompletelyNormalSpace (NyikosBernsteinSpace hdiam) :=
  inferInstance

/-- `NyikosBernsteinSpace hdiam` is not countably metacompact. -/
theorem not_countablyMetacompactSpace (hdiam : Diamond) :
    ¬CountablyMetacompactSpace (NyikosBernsteinSpace hdiam) :=
  CompleteBernsteinSpace.not_countablyMetacompactSpace_of_not
    (NyikosDowker.physical_not_countablyMetacompactSpace _ _)

/-- `NyikosBernsteinSpace hdiam` is not perfectly normal. -/
theorem not_perfectlyNormalSpace (hdiam : Diamond) :
    ¬PerfectlyNormalSpace (NyikosBernsteinSpace hdiam) := by
  refine CompleteBernsteinSpace.not_perfectlyNormalSpace_of_not fun h ↦ ?_
  let := h
  exact NyikosDowker.physical_not_countablyParacompactSpace
    (NyikosDowker.diamondEnumeration hdiam) (NyikosDowker.diamondLadders hdiam) inferInstance

/-- `NyikosBernsteinSpace hdiam` is connected. -/
theorem connectedSpace (hdiam : Diamond) : ConnectedSpace (NyikosBernsteinSpace hdiam) :=
  inferInstance

/-- `NyikosBernsteinSpace hdiam` is preconnected. -/
theorem preconnectedSpace (hdiam : Diamond) : PreconnectedSpace (NyikosBernsteinSpace hdiam) :=
  inferInstance

/-- `NyikosBernsteinSpace hdiam` is locally connected. -/
theorem locallyConnectedSpace (hdiam : Diamond) :
    LocallyConnectedSpace (NyikosBernsteinSpace hdiam) := inferInstance

/-- `NyikosBernsteinSpace hdiam` is totally path disconnected. -/
theorem totallyPathDisconnectedSpace (hdiam : Diamond) :
    TotallyPathDisconnectedSpace (NyikosBernsteinSpace hdiam) := inferInstance

/-- `NyikosBernsteinSpace hdiam` is not strongly connected. -/
theorem not_stronglyConnectedSpace (hdiam : Diamond) :
    ¬StronglyConnectedSpace (NyikosBernsteinSpace hdiam) :=
  CompleteBernsteinSpace.not_stronglyConnectedSpace

/-- `NyikosBernsteinSpace hdiam` is not biconnected. -/
theorem not_biconnectedSpace (hdiam : Diamond) :
    ¬BiconnectedSpace (NyikosBernsteinSpace hdiam) :=
  CompleteBernsteinSpace.not_biconnectedSpace

end NyikosBernsteinSpace

end TopologyByExample
end

end

end _Consolidated_006

-- Source: TopologyByExample.Spaces.TodorcevicStrongS
section _Consolidated_007

/-!
# Todorčević's strong S-space under b = aleph one

Choose an actual strictly increasing unbounded omega-one scale from the
bounding-number hypothesis and apply the recursive meeting-set topology.
The carrier and topology are fixed definitions. Every result using the scale
explicitly retains the bounding-number hypothesis. All finite powers are
hereditarily separable and perfectly normal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample

namespace TodorcevicStrongS

/-- A fixed scale supplied by b = aleph one, with a total definition outside that hypothesis. -/
def chosenScale : OmegaOne → ℕ → ℕ :=
  if hb : CardinalCharacteristics.boundingNumber = aleph 1 then
    (CardinalCharacteristics.exists_omegaOne_bounding_scale hb).choose else fun _ _ ↦ 0

/-- Under its hypothesis the selected family is an actual strictly increasing unbounded scale. -/
theorem chosenScale_spec (hb : CardinalCharacteristics.boundingNumber = aleph 1) :
    (∀ a, StrictMono (chosenScale a)) ∧
      (∀ a b, a < b → ∀ᶠ n in atTop, chosenScale a n < chosenScale b n) ∧
        CardinalCharacteristics.IsUnbounded (range chosenScale) := by
  simp only [chosenScale, dite_eq_left hb]
  exact (CardinalCharacteristics.exists_omegaOne_bounding_scale hb).choose_spec

/-- CH supplies the exact bounding-number hypothesis used in the construction. -/
theorem boundingNumber_eq_aleph_one_of_ch (hCH : continuum.{0} = aleph 1) :
    CardinalCharacteristics.boundingNumber = aleph 1 :=
  (CardinalCharacteristics.bounding_dominating_eq_of_ch hCH).1.trans hCH

/-- The bounding number lies between aleph one and the continuum. -/
theorem boundingNumber_bounds : aleph 1 ≤ CardinalCharacteristics.boundingNumber ∧
    CardinalCharacteristics.boundingNumber ≤ continuum :=
  ⟨CardinalCharacteristics.aleph_one_le_boundingNumber,
    CardinalCharacteristics.boundingNumber_le_continuum⟩

end TodorcevicStrongS

/-- Todorčević's recursively defined strong S-space. -/
abbrev TodorcevicStrongSSpace :=
  TodorcevicStrongS.Space TodorcevicStrongS.chosenScale TodorcevicStrongS.chosenScale

namespace TodorcevicStrongSSpace

open TodorcevicStrongS

/-- The carrier has cardinality aleph one. -/
theorem cardinality : #TodorcevicStrongSSpace = aleph 1 := Space.cardinality _ _

/-- The carrier is uncountable. -/
theorem not_countable : ¬Countable TodorcevicStrongSSpace := _root_.not_countable

/-- Every point has a countable open neighbourhood. -/
theorem exists_countable_open_nhds (x : TodorcevicStrongSSpace) :
    ∃ U : Set TodorcevicStrongSSpace, U.Countable ∧ IsOpen U ∧ x ∈ U :=
  Space.exists_countable_open_nhds _ _ x

/-- The uncountable locally countable space is not Lindelöf. -/
theorem not_lindelofSpace : ¬LindelofSpace TodorcevicStrongSSpace := Space.not_lindelofSpace _ _

/-- The left-separated recursive basis makes the space scattered. -/
theorem scatteredSpace : ScatteredSpace TodorcevicStrongSSpace := Space.scatteredSpace _ _

/-- Every point has a countable neighbourhood basis. -/
theorem firstCountableTopology : FirstCountableTopology TodorcevicStrongSSpace := inferInstance

variable (hb : CardinalCharacteristics.boundingNumber = aleph 1)

include hb

/-- The injective scale separates points. -/
theorem t2Space : T2Space TodorcevicStrongSSpace :=
  Space.t2Space _ _ (injective_of_eventually_increasing _ (chosenScale_spec hb).2.1)

/-- The basic neighbourhoods are compact, giving local compactness. -/
theorem locallyCompactSpace : LocallyCompactSpace TodorcevicStrongSSpace :=
  Space.locallyCompactSpace _ _ (injective_of_eventually_increasing _ (chosenScale_spec hb).2.1)

/-- The compact basic neighbourhoods form a clopen basis. -/
theorem zeroDimensionalSpace : ZeroDimensionalSpace TodorcevicStrongSSpace :=
  Space.zeroDimensionalSpace _ _ (injective_of_eventually_increasing _ (chosenScale_spec hb).2.1)

/-- The original Baire scale gives a coarser metrizable topology. -/
theorem submetrizableSpace : SubmetrizableSpace TodorcevicStrongSSpace :=
  Space.submetrizableSpace _ _ (injective_of_eventually_increasing _ (chosenScale_spec hb).2.1)

/-- Every finite power is perfectly normal. -/
theorem perfectlyNormalSpace_finite_power (n : ℕ) :
    PerfectlyNormalSpace (Fin n → TodorcevicStrongSSpace) :=
  Space.perfectlyNormalSpace_finite_power _ (chosenScale_spec hb).1
    (chosenScale_spec hb).2.1 (chosenScale_spec hb).2.2

/-- Every subspace of every finite power is separable. -/
theorem separableSpace_finite_power_subtype (n : ℕ) (S : Set (Fin n → TodorcevicStrongSSpace)) :
    SeparableSpace S :=
  Space.separableSpace_finite_power_subtype _ (chosenScale_spec hb).1
    (chosenScale_spec hb).2.1 (chosenScale_spec hb).2.2 S

/-- The one-dimensional space is perfectly normal. -/
theorem perfectlyNormalSpace : PerfectlyNormalSpace TodorcevicStrongSSpace :=
  Space.perfectlyNormalSpace _ (chosenScale_spec hb).1
    (chosenScale_spec hb).2.1 (chosenScale_spec hb).2.2

/-- Every subspace is separable. -/
theorem separableSpace_subtype (S : Set TodorcevicStrongSSpace) : SeparableSpace S :=
  Space.separableSpace_subtype _ (chosenScale_spec hb).1
    (chosenScale_spec hb).2.1 (chosenScale_spec hb).2.2 S

/-- In particular the whole space is separable. -/
theorem separableSpace : SeparableSpace TodorcevicStrongSSpace := by
  let : SeparableSpace (Set.univ : Set TodorcevicStrongSSpace) := separableSpace_subtype hb _
  exact (Homeomorph.Set.univ TodorcevicStrongSSpace).surjective.denseRange.separableSpace
    (Homeomorph.Set.univ TodorcevicStrongSSpace).continuous

/-- Hereditary separability gives countable extent. -/
theorem countableExtent :
    ∀ S : Set TodorcevicStrongSSpace, ¬S.Countable → ∃ x, AccPt x (𝓟 S) :=
  Space.countableExtent _ (chosenScale_spec hb).1
    (chosenScale_spec hb).2.1 (chosenScale_spec hb).2.2

/-- Unboundedness of the continuous Baire code rules out pseudocompactness. -/
theorem not_pseudocompactSpace : ¬PseudocompactSpace TodorcevicStrongSSpace :=
  Space.not_pseudocompactSpace _ (chosenScale_spec hb).2.2

/-- Separable metacompact spaces would be Lindelöf. -/
theorem not_metacompactSpace : ¬MetacompactSpace TodorcevicStrongSSpace := by
  intro h
  let := separableSpace hb
  exact not_lindelofSpace lindelofSpace_of_separableSpace_of_metacompactSpace

/-- The uncountable separable space is not discrete. -/
theorem not_discreteTopology : ¬DiscreteTopology TodorcevicStrongSSpace := by
  intro h
  exact not_countable (separableSpace_iff_countable.1 (separableSpace hb))

/-- A point-star refinement would reduce every cover to countably many members. -/
theorem not_fullyT4Space : ¬FullyT4Space TodorcevicStrongSSpace := by
  intro h
  let := separableSpace hb
  exact not_lindelofSpace lindelofSpace_of_separableSpace_of_fullyT4Space

end TodorcevicStrongSSpace

end TopologyByExample

end

end _Consolidated_007

-- Source: TopologyByExample.Spaces.TodorcevicStrongSResults
section _Consolidated_008

/-!
# Stated construction results for the strong S-space

The ordinal-code and compact-clopen-basis statements collect the exact
conclusions used in the construction's mathematical exposition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.TodorcevicStrongS

/-- The concrete codes are injective and have countable levels of restrictions. -/
theorem ordinalCode_properties :
    (∀ b, InjOn (ordinalCode b) (Iio b)) ∧
      ∀ a, (range fun b : Ici a ↦ codeRestriction a b.val).Countable :=
  ⟨ordinalCode_injOn, countable_codeRestrictions⟩

/-- The actual basic neighbourhoods are countable compact clopen sets and form a local basis. -/
theorem compact_clopen_basis
    (hb : CardinalCharacteristics.boundingNumber = Cardinal.aleph 1) :
    (∀ b : TodorcevicStrongSSpace, (𝓝 b).HasBasis (fun _ : ℕ ↦ True)
      (Space.basic chosenScale chosenScale b)) ∧
    ∀ b : TodorcevicStrongSSpace, ∀ n : ℕ,
      (Space.basic chosenScale chosenScale b n).Countable ∧
      IsCompact (Space.basic chosenScale chosenScale b n) ∧
      IsClopen (Space.basic chosenScale chosenScale b n) := by
  have hi := injective_of_eventually_increasing _ (chosenScale_spec hb).2.1
  exact ⟨Space.hasBasis_nhds _ _, fun b n ↦
    ⟨(countable_recursiveSet chosenScale chosenScale b).mono inter_subset_left,
      Space.isCompact_basic _ _ hi b n, Space.isClopen_basic _ _ hi b n⟩⟩

end TopologyByExample.TodorcevicStrongS

end

end _Consolidated_008
