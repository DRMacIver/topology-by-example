/-
Copyright (c) 2026 David R. MacIver, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Evgenii Pavlov
-/
module

public import Mathlib.Analysis.LocallyConvex.Basic
public import Mathlib.Data.List.Infix
public import Mathlib.Data.Nat.Pairing
import Mathlib.Data.Rat.Denumerable
public import Mathlib.Order.Filter.AtTopBot.Basic
import Mathlib.Order.Filter.AtTopBot.CountablyGenerated
public import Mathlib.Order.Filter.Bases.Finite
public import Mathlib.Order.Filter.Cofinite
public import Mathlib.Order.Filter.Ultrafilter.Basic
import Mathlib.Order.Interval.Finset.Nat
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.SetTheory.Cardinal.Ordinal
public import Mathlib.SetTheory.Cardinal.Regular
public import Mathlib.SetTheory.Ordinal.FundamentalSequence
public import Mathlib.Topology.Bases
public import Mathlib.Topology.Basic
public import Mathlib.Topology.CompactOpen
public import Mathlib.Topology.DenseEmbedding
public import Mathlib.Topology.InductiveDimension.Classes
import Mathlib.Topology.Irreducible
public import Mathlib.Topology.Metrizable.CompletelyMetrizable
public import Mathlib.Topology.Order.IsLUB
public import Mathlib.Topology.Order.Monotone
public import Mathlib.Topology.Separation.Basic
public import Mathlib.Topology.Separation.CompletelyRegular
public import Mathlib.Topology.Separation.Hausdorff
public import Mathlib.Topology.Sequences
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle01
public import TopologyByExample.Spaces.General.Bundle06
public import TopologyByExample.Spaces.Kulesza.Bundle01
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.Compactness.Bundle01
public import TopologyByExample.Theorems.Connectedness.Bundle01
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.DowkerAlephTwo.Bundle01
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle01
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.SetTheoretic.Bundle01

/-!
# `TopologyByExample.Spaces.SetTheoretic.Bundle02`

Consolidated from 16 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.BaloghLayers
section _Consolidated_001

/-!
# Balogh's layered topology

A transformation of the subsets of an index set assigns to each point a filter on the
preceding level. A cut on a level extends downwards by iterating the transformation.
This is the topological part of Z. Balogh's construction in *A small Dowker space in ZFC*.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.Balogh

variable {ι : Type*} (d : Set ι → Set ι)

/-- A filter on the preceding layer. Each cut and each finite set of excluded indices
contribute a constraint. -/
def traceFilter (a : ι) : Filter ι :=
  cofinite ⊓ ⨅ s : Set ι, 𝓟 {b | b ∈ d s ↔ a ∈ s}

theorem eventually_cut (a : ι) (s : Set ι) :
    ∀ᶠ b in traceFilter d a, b ∈ d s ↔ a ∈ s :=
  (inf_le_right.trans (iInf_le _ s) : traceFilter d a ≤ _) (by simp)

theorem eventually_avoid (a b : ι) : ∀ᶠ c in traceFilter d a, c ≠ b :=
  (inf_le_left : traceFilter d a ≤ cofinite) (by simp)

/-- The topology has a discrete bottom layer and one copy of the index set at each height. -/
structure Layers (_d : Set ι → Set ι) where
  /-- Horizontal coordinate. -/
  index : ι
  /-- Height above the bottom layer. -/
  height : ℕ

instance [Nonempty ι] : Nonempty (Layers d) := Nonempty.map (fun a ↦ ⟨a, 0⟩) inferInstance

instance [Nonempty ι] : Nontrivial (Layers d) := by
  obtain ⟨a⟩ := ‹Nonempty ι›
  exact ⟨⟨⟨a, 0⟩, ⟨a, 1⟩, fun h ↦ Nat.zero_ne_one (congrArg Layers.height h)⟩⟩

instance : TopologicalSpace (Layers d) where
  IsOpen U := ∀ a n, (⟨a, n + 1⟩ : Layers d) ∈ U →
    ∀ᶠ b in traceFilter d a, (⟨b, n⟩ : Layers d) ∈ U
  isOpen_univ := by simp
  isOpen_inter U V hU hV a n hx := (hU a n hx.1).and (hV a n hx.2)
  isOpen_sUnion F hF a n hx := by
    obtain ⟨U, hUF, ha⟩ := hx
    exact (hF U hUF a n ha).mono fun _ hb ↦ mem_sUnion_of_mem hb hUF

/-- The open-set test at every positive height. -/
theorem isOpen_iff (U : Set (Layers d)) : IsOpen U ↔
    ∀ a n, (⟨a, n + 1⟩ : Layers d) ∈ U →
      ∀ᶠ b in traceFilter d a, (⟨b, n⟩ : Layers d) ∈ U := Iff.rfl

instance : T1Space (Layers d) where
  t1 x := by
    apply isOpen_compl_iff.mp
    apply (isOpen_iff d _).2
    intro a n _
    filter_upwards [eventually_avoid d a x.index] with b hb
    exact fun h ↦ hb (congrArg Layers.index (mem_singleton_iff.mp h))

/-- The part of a level indexed by a specified set. -/
def slice (n : ℕ) (s : Set ι) : Set (Layers d) := {x | x.height = n ∧ x.index ∈ s}

/-- The extension of a cut in level `n` to every lower level. -/
def cell (n : ℕ) (s : Set ι) : Set (Layers d) :=
  {x | x.height ≤ n ∧ x.index ∈ d^[n - x.height] s}

theorem isOpen_cell (n : ℕ) (s : Set ι) : IsOpen (cell d n s) := by
  apply (isOpen_iff d _).2
  intro a k ha
  obtain ⟨hk, has⟩ := ha
  change k + 1 ≤ n at hk
  change a ∈ d^[n - (k + 1)] s at has
  filter_upwards [eventually_cut d a (d^[n - (k + 1)] s)] with b hb
  refine ⟨Nat.le_of_succ_le hk, ?_⟩
  change b ∈ d^[n - k] s
  rw [show n - k = (n - (k + 1)) + 1 by omega, Function.iterate_succ_apply']
  exact hb.mpr has

/-- Every layer point can be isolated from any other point of at least its height. -/
instance : ScatteredSpace (Layers d) := by
  apply scatteredSpace_iff_exists_isolated.2
  intro S hS
  obtain ⟨_, ⟨x, hx, rfl⟩, hmin⟩ := wellFounded_lt.has_min _ (hS.image Layers.height)
  refine ⟨x, hx, cell d x.height {x.index}, (isOpen_cell d _ _).mem_nhds ?_, ?_⟩
  · simp [cell]
  rintro y ⟨⟨hy, hindex⟩, hyS⟩
  have hheight := le_antisymm hy (Nat.le_of_not_gt (hmin _ ⟨y, hyS, rfl⟩))
  have hi : y.index = x.index := by simpa [hheight] using hindex
  change y = x
  cases x
  cases y
  simp_all

/-- Below the cut, take the opposite colour. Above it remove the closure of its top slice. -/
def opposite (n : ℕ) (s : Set ι) : Set (Layers d) :=
  {x | if x.height ≤ n then x ∉ cell d n s else x ∉ closure (slice d n s)}

theorem isOpen_opposite (n : ℕ) (s : Set ι) : IsOpen (opposite d n s) := by
  apply (isOpen_iff d _).2
  intro a k ha
  by_cases hk : k + 1 ≤ n
  · have hna : a ∉ d^[n - (k + 1)] s := by
      simpa [opposite, cell, hk] using ha
    filter_upwards [eventually_cut d a (d^[n - (k + 1)] s)] with b hb
    have hle := Nat.le_of_succ_le hk
    simpa [opposite, cell, hle, show n - k = n - (k + 1) + 1 by omega,
      Function.iterate_succ_apply'] using (fun h ↦ hna (hb.mp h) : b ∉ d (d^[n - (k+1)] s))
  · have ha' : (⟨a, k + 1⟩ : Layers d) ∈ (closure (slice d n s))ᶜ := by
      simpa [opposite, hk] using ha
    have h := (isOpen_iff d _).1 isClosed_closure.isOpen_compl a k ha'
    filter_upwards [h] with b hb
    by_cases hk' : k ≤ n
    · obtain rfl : k = n := by omega
      have hbs : b ∉ s := fun hbs ↦ hb (subset_closure (show
        (⟨b, k⟩ : Layers d) ∈ slice d k s from ⟨rfl, hbs⟩))
      simpa [opposite, cell] using hbs
    · simpa [opposite, hk'] using hb

theorem disjoint_cell_opposite (n : ℕ) (s : Set ι) :
    Disjoint (cell d n s) (opposite d n s) := by
  refine Set.disjoint_left.2 fun x hx ho ↦ ?_
  exact (show x ∉ cell d n s by simpa [opposite, hx.1] using ho) hx

private def stripe (H K : Set (Layers d)) (n : ℕ) : Set (Layers d) :=
  cell d n {a | (⟨a, n⟩ : Layers d) ∈ H} ∩
    ⋂ k ∈ Finset.range (n+1), opposite d k {a | (⟨a, k⟩ : Layers d) ∈ K}

private theorem isOpen_stripe (H K : Set (Layers d)) (n : ℕ) : IsOpen (stripe d H K n) :=
  (isOpen_cell d _ _).inter (isOpen_biInter_finset fun k _ ↦ isOpen_opposite d k _)

private theorem mem_stripe {H K : Set (Layers d)} (hHK : Disjoint H (closure K))
    {x : Layers d} (hx : x ∈ H) : x ∈ stripe d H K x.height := by
  obtain ⟨a, n⟩ := x
  refine ⟨by simpa [cell] using hx, mem_iInter₂.2 fun k hk ↦ ?_⟩
  change k ∈ Finset.range (n+1) at hk
  have hkn := Finset.mem_range.mp hk
  rcases Nat.eq_or_lt_of_le (show k ≤ n by omega) with rfl | hlt
  · have := Set.disjoint_left.1 hHK hx
    simpa [opposite, cell] using (fun h ↦ this (subset_closure h) :
      (⟨a, k⟩ : Layers d) ∉ K)
  · have hsub : slice d k {b | (⟨b, k⟩ : Layers d) ∈ K} ⊆ K := by
      rintro ⟨b, j⟩ ⟨rfl, hm⟩
      exact hm
    have := Set.disjoint_left.1 hHK hx
    simpa [opposite, Nat.not_le.mpr hlt] using
      (fun h ↦ this (closure_mono hsub h) : (⟨a, n⟩ : Layers d) ∉ closure _)

private theorem disjoint_stripe_of_le (H K : Set (Layers d)) {m n : ℕ} (hle : m ≤ n) :
    Disjoint (stripe d H K n) (stripe d K H m) := by
  apply Set.disjoint_left.2
  intro x hx hy
  refine Set.disjoint_left.1 (disjoint_cell_opposite d m _) hy.1 ?_
  exact mem_iInter₂.1 hx.2 m (Finset.mem_range.mpr (by omega))

instance : CompletelyNormalSpace (Layers d) where
  completely_normal := by
    intro H K hKH hHK
    apply separatedNhds_iff_disjoint.1
    refine ⟨⋃ n, stripe d H K n, ⋃ n, stripe d K H n, isOpen_iUnion (isOpen_stripe d _ _),
      isOpen_iUnion (isOpen_stripe d _ _), fun x hx ↦ mem_iUnion.2 ⟨x.height, mem_stripe d hHK hx⟩,
      fun x hx ↦ mem_iUnion.2 ⟨x.height, mem_stripe d hKH.symm hx⟩, ?_⟩
    refine Set.disjoint_left.2 fun x hx hy ↦ ?_
    obtain ⟨n, hn⟩ := mem_iUnion.1 hx
    obtain ⟨m, hm⟩ := mem_iUnion.1 hy
    rcases le_total m n with h | h
    · exact Set.disjoint_left.1 (disjoint_stripe_of_le d H K h) hn hm
    · exact Set.disjoint_left.1 (disjoint_stripe_of_le d K H h) hm hn

/-- In a neighbourhood of a particular point, propagate its desired colour downwards
intersecting with the neighbourhood at each new height. -/
private def colour (U : Set (Layers d)) (a : ι) (n : ℕ) : ℕ → Set ι
  | 0 => {a}
  | k + 1 => d (colour U a n k) ∩ {b | (⟨b, n - (k+1)⟩ : Layers d) ∈ U}

private theorem mem_of_colour {U : Set (Layers d)} {a : ι} {n : ℕ}
    (ha : (⟨a, n⟩ : Layers d) ∈ U) {b : ι} (j : ℕ) (h : b ∈ colour d U a n j) :
    (⟨b, n-j⟩ : Layers d) ∈ U := by
  cases j with
  | zero =>
    have hb : b = a := h
    simpa [hb] using ha
  | succ k => exact h.2

instance : ZeroDimensionalSpace (Layers d) := by
  classical
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  apply isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ IsClopen.isOpen h)
  rintro ⟨a, n⟩ U ha hU
  let V : Set (Layers d) := {x | x.height ≤ n ∧ x.index ∈ colour d U a n (n - x.height)}
  have hVU : V ⊆ U := by
    rintro ⟨b, k⟩ ⟨hk, hb⟩
    change k ≤ n at hk
    simpa [show n - (n-k) = k by omega] using mem_of_colour d ha (n-k) hb
  have hstep (b : ι) (k : ℕ) (hk : k+1 ≤ n) :
      ∀ᶠ c in traceFilter d b, ((⟨c, k⟩ : Layers d) ∈ V ↔ (⟨b, k+1⟩ : Layers d) ∈ V) := by
    let S := colour d U a n (n-(k+1))
    have h₁ : ∀ᶠ c in traceFilter d b, c ∈ d S ↔ b ∈ S := eventually_cut d b S
    by_cases hb : b ∈ S
    · have hbV : (⟨b, k+1⟩ : Layers d) ∈ V := ⟨hk, hb⟩
      filter_upwards [h₁, (isOpen_iff d _).1 hU b k (hVU hbV)] with c hc hcU
      exact iff_of_true ⟨by change k ≤ n; omega, by
        change c ∈ colour d U a n (n-k)
        rw [show n-k = n-(k+1)+1 by omega]
        exact ⟨hc.mpr hb, by simpa [show n-(n-(k+1)+1) = k by omega] using hcU⟩⟩ hbV
    · filter_upwards [h₁] with c hc
      apply iff_of_false _ fun h ↦ hb h.2
      intro hv
      have hp := hv.2
      change c ∈ colour d U a n (n-k) at hp
      rw [show n-k = n-(k+1)+1 by omega] at hp
      exact hb (hc.mp hp.1)
  have hstep' (b : ι) (k : ℕ) :
      ∀ᶠ c in traceFilter d b, ((⟨c, k⟩ : Layers d) ∈ V ↔ (⟨b, k+1⟩ : Layers d) ∈ V) := by
    by_cases hk : k+1 ≤ n
    · exact hstep b k hk
    · filter_upwards [eventually_avoid d b a] with c hca
      apply iff_of_false _ (fun h ↦ hk h.1)
      rintro ⟨hle, hm⟩
      change k ≤ n at hle
      obtain rfl : k = n := by omega
      simp [colour, hca] at hm
  refine ⟨V, ⟨isOpen_compl_iff.mp ((isOpen_iff d _).2 fun b k h ↦
    (hstep' b k).mono fun _ hh ↦ fun hy ↦ h (hh.mp hy)), (isOpen_iff d _).2 fun b k h ↦
    (hstep' b k).mono fun _ hh ↦ hh.mpr h⟩, ⟨le_rfl, by simp [colour]⟩, hVU⟩

/-- Extract both finite parts of a trace neighbourhood. -/
theorem traceFilter_constraints {a : ι} {U : Set ι} (hU : U ∈ traceFilter d a) :
    ∃ (g : Finset (Set ι)) (h : Finset ι), ∀ b, b ∉ h →
      (∀ c ∈ g, (b ∈ d c ↔ a ∈ c)) → b ∈ U := by
  classical
  obtain ⟨⟨h, g⟩, ⟨hh, hg⟩, hsub⟩ := (hasBasis_cofinite.inf
    (hasBasis_iInf_principal_finite fun c : Set ι ↦ {b | b ∈ d c ↔ a ∈ c})).mem_iff.mp hU
  exact ⟨hg.toFinset, hh.toFinset, fun b hb hc ↦
    hsub ⟨by simpa using hb, mem_iInter₂.2 fun c hcg ↦ hc c (by simpa using hcg)⟩⟩

/-- The diagonal property prevents all point-finite refinements of the cover by finite
initial unions of levels. -/
theorem not_countablyMetacompactSpace_of_diagonal
    (diagonal : ∀ (f : ι → ℕ) (g : ι → Finset (Set ι)) (h : ι → Finset ι),
      ∃ a b, a ≠ b ∧ f a = f b ∧ b ∉ h a ∧ ∀ c ∈ g a, (b ∈ d c ↔ a ∈ c)) :
    ¬CountablyMetacompactSpace (Layers d) := by
  classical
  intro hc
  let F : ℕ → Set (Layers d) := fun n ↦ {x | n ≤ x.height}
  have hclosed (n : ℕ) : IsClosed (F n) := by
    apply isOpen_compl_iff.mp ((isOpen_iff d _).2 ?_)
    intro a k hx
    have hk : ¬ n ≤ k+1 := hx
    exact Eventually.of_forall fun _ h ↦ hk (Nat.le_succ_of_le h)
  have hempty : ⋂ n, F n = ∅ := eq_empty_of_forall_notMem fun x hx ↦
    Nat.not_succ_le_self _ (mem_iInter.1 hx (x.height+1))
  obtain ⟨G, ho, hFG, hg⟩ := exists_open_supersets_of_countablyMetacompactSpace F hclosed
    (fun _ _ h _ h' ↦ h.trans h') hempty
  have hex (a : ι) : ∃ n, (⟨a, 0⟩ : Layers d) ∉ G n := by
    by_contra! h
    exact (eq_empty_iff_forall_notMem.mp hg) _ (mem_iInter.2 h)
  choose N hN using hex
  have hcross (a : ι) : ∃ k, (⟨a, k⟩ : Layers d) ∉ G (N a) ∧
      (⟨a, k+1⟩ : Layers d) ∈ G (N a) := by
    by_contra! hf
    have hall (k : ℕ) : (⟨a, k⟩ : Layers d) ∉ G (N a) := by
      induction k with
      | zero => exact hN a
      | succ k ih => exact hf k ih
    exact hall (N a) (hFG _ (show (⟨a, N a⟩ : Layers d) ∈ F (N a) from Nat.le_refl _))
  choose k hk₀ hk₁ using hcross
  choose g h hgh using fun a ↦ traceFilter_constraints d ((isOpen_iff d _).1
    (ho (N a)) a (k a) (hk₁ a))
  obtain ⟨a, b, -, hab, havoid, hcut⟩ := diagonal (fun i ↦ Nat.pair (N i) (k i)) g h
  obtain ⟨hN', hk'⟩ := Nat.pair_eq_pair.mp hab
  exact hk₀ b (by simpa [← hk', ← hN'] using hgh a b havoid hcut)

end TopologyByExample.Balogh

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.CarvalhoRodriguesDowker
section _Consolidated_002

/-!
# The Carvalho–Rodrigues Dowker P-space of cardinality `ℵ₂`

This module exposes the canonical space carrier `CarvalhoRodriguesDowkerPSpace` built in
`TopologyByExample.Theorems.DowkerAlephTwo`, together with its verified topological properties:

* `normalSpace`: normal (`T₄`);
* `not_countablyMetacompactSpace`: not countably metacompact (hence not countably paracompact);
* `pSpace`: a P-space (every `G_δ` set is open);
* `zeroDimensionalSpace`: zero-dimensional (has a basis of clopen sets);
* `card_eq_aleph_two`: cardinality exactly `ℵ₂` (and hence at most `2 ^ 𝔠`).

## References

* R. R. Carvalho and V. de O. Rodrigues, *A Dowker P-space of cardinality ℵ₂ in ZFC*,
  arXiv:2612.09821v1 (2026), preprint.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

noncomputable section

open Set Cardinal Topology TopologicalSpace
open TopologyByExample.DowkerAlephTwo

namespace TopologyByExample.Spaces.CarvalhoRodriguesDowker

/-- The Carvalho–Rodrigues Dowker P-space of cardinality `ℵ₂` in ZFC. -/
abbrev CarvalhoRodriguesDowkerPSpace : Type := TopologyByExample.DowkerAlephTwo.core

instance : Nonempty CarvalhoRodriguesDowkerPSpace := by
  obtain ⟨θ⟩ := (inferInstance : Nonempty Omega2)
  obtain ⟨p, hp, _⟩ := big_core θ
  exact ⟨⟨p, hp⟩⟩

instance : Nontrivial CarvalhoRodriguesDowkerPSpace := by
  obtain ⟨θ⟩ := (inferInstance : Nonempty Omega2)
  obtain ⟨p, hp, _⟩ := big_core θ
  obtain ⟨q, hq, hpq⟩ := big_core p.o
  refine ⟨⟨p, hp⟩, ⟨q, hq⟩, fun h ↦ ?_⟩
  have ho : p.o = q.o := congrArg (fun x : CarvalhoRodriguesDowkerPSpace ↦ x.val.o) h
  exact hpq.ne ho

/-- `CarvalhoRodriguesDowkerPSpace` is normal. -/
theorem normalSpace : NormalSpace CarvalhoRodriguesDowkerPSpace :=
  normalSpace_core

/-- `CarvalhoRodriguesDowkerPSpace` is not countably metacompact. -/
theorem not_countablyMetacompactSpace :
    ¬ CountablyMetacompactSpace CarvalhoRodriguesDowkerPSpace :=
  not_countablyMetacompactSpace_core

/-- The ambient walk space `Pt` is a P-space. -/
theorem pSpace_pt : PSpace Pt := by
  refine ⟨fun s hs ↦ ?_⟩
  obtain ⟨T, hTo, hTc, rfl⟩ := hs
  rw [isOpen_iff]
  intro p hp hE
  have hex : ∀ U : T, ∃ γ < p.o, ∀ ξ, γ < ξ → ξ < p.o → (⟨ξ, p.z + rho2 ξ p.o⟩ : Pt) ∈ U.val :=
    fun U ↦ (isOpen_iff.mp (hTo U.val U.property)) p (hp U.val U.property) hE
  choose γ hγlt hγ using hex
  have : Countable T := hTc.to_subtype
  obtain ⟨γ₀, hγ₀lt, hγ₀⟩ :=
    exists_bound_of_mem_E hE (countable_range γ) (by rintro _ ⟨U, rfl⟩; exact hγlt U)
  refine ⟨γ₀, hγ₀lt, fun ξ h1 h2 ↦ mem_sInter.mpr fun U hUT ↦ ?_⟩
  exact hγ ⟨U, hUT⟩ ξ ((hγ₀ (γ ⟨U, hUT⟩) ⟨⟨U, hUT⟩, rfl⟩).trans h1) h2

/-- `CarvalhoRodriguesDowkerPSpace` is a P-space. -/
theorem pSpace : PSpace CarvalhoRodriguesDowkerPSpace := by
  refine ⟨fun s hs ↦ ?_⟩
  obtain ⟨T, hTo, hTc, rfl⟩ := hs
  have hU' : ∀ U : T, ∃ V : Set Pt, IsOpen V ∧ Subtype.val ⁻¹' V = U.val :=
    fun U ↦ isOpen_induced_iff.mp (hTo U.val U.property)
  choose V hVo hV using hU'
  have : Countable T := hTc.to_subtype
  have hGδ : IsGδ (⋂₀ Set.range V) :=
    ⟨Set.range V, by rintro _ ⟨U, rfl⟩; exact hVo U, countable_range V, rfl⟩
  have hOpen : IsOpen (⋂₀ Set.range V) := pSpace_pt.isOpen_of_isGδ _ hGδ
  have heq : ⋂₀ T = Subtype.val ⁻¹' (⋂₀ Set.range V) := by
    ext x
    simp only [mem_sInter, mem_preimage, mem_range, forall_exists_index, forall_apply_eq_imp_iff]
    constructor
    · intro hx U
      rw [← mem_preimage, hV U]
      exact hx U.val U.property
    · intro hx U hUT
      have h := hx ⟨U, hUT⟩
      rwa [← mem_preimage, hV ⟨U, hUT⟩] at h
  rw [heq]
  exact hOpen.preimage continuous_subtypeVal

/-- The ambient walk space `Pt` is zero-dimensional. -/
theorem zeroDimensionalSpace_pt : ZeroDimensionalSpace Pt := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) ?_
  intro p U hp hUo
  by_cases hE : p.o ∈ E
  · obtain ⟨γ, hγ, hG⟩ := (isOpen_iff.mp hUo) p hp hE
    refine ⟨G p.o p.z γ, ⟨isClosed_G p.o p.z hγ, isOpen_G p.o p.z hγ⟩, mem_G_self _ _ _, ?_⟩
    rintro q (rfl | ⟨h1, h2, h3⟩)
    · exact hp
    · rw [show q = ⟨q.o, p.z + rho2 q.o p.o⟩ from Pt.ext rfl h3]
      exact hG q.o h1 h2
  · refine ⟨{p}, ⟨isClosed_singleton_pt p, isOpen_singleton_of_not_mem hE⟩, mem_singleton p,
      singleton_subset_iff.mpr hp⟩

/-- `CarvalhoRodriguesDowkerPSpace` is zero-dimensional. -/
theorem zeroDimensionalSpace : ZeroDimensionalSpace CarvalhoRodriguesDowkerPSpace := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  have hB := zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mp zeroDimensionalSpace_pt
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) ?_
  intro x W hx hWo
  obtain ⟨V, hVo, rfl⟩ := isOpen_induced_iff.mp hWo
  obtain ⟨U, hUcl, hxU, hUV⟩ := hB.exists_subset_of_mem_open hx hVo
  exact ⟨Subtype.val ⁻¹' U, hUcl.preimage continuous_subtypeVal, hxU, preimage_mono hUV⟩

/-- `CarvalhoRodriguesDowkerPSpace` has cardinality `ℵ₂`. -/
theorem card_eq_aleph_two : #CarvalhoRodriguesDowkerPSpace = ℵ_ 2 := by
  apply le_antisymm mk_core_le
  have hcof : IsCofinal (Set.range (fun x : CarvalhoRodriguesDowkerPSpace ↦ x.val.o)) := by
    intro θ
    obtain ⟨p, hp, hθp⟩ := big_core θ
    exact ⟨p.o, ⟨⟨p, hp⟩, rfl⟩, hθp.le⟩
  have h1 : Order.cof Omega2 ≤ #(Set.range (fun x : CarvalhoRodriguesDowkerPSpace ↦ x.val.o)) :=
    Order.cof_le hcof
  have h2 : #(Set.range (fun x : CarvalhoRodriguesDowkerPSpace ↦ x.val.o)) ≤
      #CarvalhoRodriguesDowkerPSpace := mk_range_le
  have h3 : (ℵ_ 2 : Cardinal.{0}) = Order.cof Omega2 := by
    rw [cof_omega2, Cardinal.succ_aleph, one_add_one_eq_two]
  exact h3.le.trans (h1.trans h2)

/-- `CarvalhoRodriguesDowkerPSpace` has cardinality at most `2 ^ 𝔠`. -/
theorem card_le_two_pow_continuum : #CarvalhoRodriguesDowkerPSpace ≤ 2 ^ Cardinal.continuum := by
  rw [card_eq_aleph_two]
  have h1 : (ℵ_ 1 : Cardinal.{0}) ≤ Cardinal.continuum := by
    rw [← Cardinal.succ_aleph0]
    exact Order.succ_le_of_lt Cardinal.aleph0_lt_continuum
  have h2 : (ℵ_ 2 : Cardinal.{0}) = Order.succ (ℵ_ 1 : Cardinal.{0}) := by
    rw [Cardinal.succ_aleph, one_add_one_eq_two]
  rw [h2]
  exact Order.succ_le_of_lt (h1.trans_lt (Cardinal.cantor Cardinal.continuum))

end TopologyByExample.Spaces.CarvalhoRodriguesDowker

end
end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.HeightTails
section _Consolidated_003

/-!
# A coherent locally compact countable space with no nonempty compact open set

Label the natural numbers with rational heights, using each height infinitely
often. A basic neighbourhood at a tag consists of all tags from there on whose
height is strictly below a bound above the given height. Compactness of a
nonempty subset amounts to attainment of the greatest height. For saturated
sets, repetition of heights makes this criterion stable under intersection.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Spaces.HeightTails

/-- A point is determined by its position in the enumeration. -/
@[ext] structure X where
  /-- Index in a list of rational heights. -/
  tag : ℕ

namespace X

instance : Countable X := Function.Injective.countable (f := tag) fun _ _ h ↦ X.ext h

/-- Pair natural tags with rational heights and repetition indices. -/
noncomputable def enumeration : ℕ ≃ ℚ × ℕ := nonempty_equiv_of_countable.some

/-- The first coordinate supplies the height and the second gives repetitions. -/
noncomputable def height (x : X) : ℚ := (enumeration x.tag).1

theorem later (m : ℕ) (q : ℚ) : ∃ x : X, m < x.tag ∧ x.height = q := by
  let f (n : ℕ) := enumeration.symm (q, n)
  have hi : Function.Injective f := fun _ _ h ↦ congrArg Prod.snd (enumeration.symm.injective h)
  obtain ⟨_, ⟨k, rfl⟩, hk⟩ := (infinite_range_of_injective hi).exists_gt m
  exact ⟨⟨f k⟩, hk, by simp [height, f]⟩

/-- A horizontal cut in a tail of the enumeration. -/
def basic (n : ℕ) (q : ℚ) : Set X := {y | n ≤ y.tag ∧ y.height < q}

instance : TopologicalSpace X where
  IsOpen U := ∀ x ∈ U, ∃ q, x.height < q ∧ basic x.tag q ⊆ U
  isOpen_univ x _ := ⟨_, lt_add_one x.height, subset_univ _⟩
  isOpen_inter _ _ hu hv x hx := by
    obtain ⟨q, hq, h⟩ := hu x hx.1
    obtain ⟨r, hr, k⟩ := hv x hx.2
    exact ⟨min q r, lt_min hq hr, fun _ hy ↦
      ⟨h ⟨hy.1, (lt_min_iff.mp hy.2).1⟩, k ⟨hy.1, (lt_min_iff.mp hy.2).2⟩⟩⟩
  isOpen_sUnion _ h x hx := by
    obtain ⟨U, hu, hx⟩ := mem_sUnion.mp hx
    obtain ⟨q, hq, k⟩ := h _ hu x hx
    exact ⟨q, hq, k.trans (subset_sUnion_of_mem hu)⟩

theorem isOpen_basic (n : ℕ) (q : ℚ) : IsOpen (basic n q) :=
  fun _ hx ↦ ⟨q, hx.2, fun _ hy ↦ ⟨hx.1.trans hy.1, hy.2⟩⟩

theorem isOpen_tail (n : ℕ) : IsOpen {x : X | n ≤ x.tag} :=
  fun x hx ↦ ⟨_, lt_add_one x.height, fun _ hy ↦ le_trans hx hy.1⟩

instance : TDSpace X where
  isLocallyClosed_singleton x := by
    refine ⟨_, _, isOpen_tail x.tag, (isOpen_tail (x.tag+1)).isClosed_compl, ?_⟩
    ext y
    simp only [mem_singleton_iff, mem_inter_iff, mem_ofPred_eq, mem_compl_iff]
    exact ⟨fun h ↦ by subst y; omega, fun h ↦ X.ext (by omega)⟩

instance : T0Space X := t0Space_of_tdSpace

instance : SecondCountableTopology X := by
  let B := range fun p : ℕ × ℚ ↦ basic p.1 p.2
  have hb : IsTopologicalBasis B := by
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ fun x U hx hU ↦ ?_
    · rintro _ ⟨⟨n, q⟩, rfl⟩
      exact isOpen_basic n q
    obtain ⟨q, hq, h⟩ := hU x hx
    exact ⟨_, ⟨(x.tag, q), rfl⟩, ⟨le_rfl, hq⟩, h⟩
  exact ⟨⟨B, countable_range _, hb.eq_generateFrom⟩⟩

theorem spec {x y : X} (hn : x.tag ≤ y.tag) (hq : y.height ≤ x.height) : SpecLE x y := by
  apply specLE_iff_forall_isOpen.mpr
  intro U hU hx
  obtain ⟨q, hq', h⟩ := hU x hx
  exact h ⟨hn, hq.trans_lt hq'⟩

/-- An open set covering a highest point covers all but finitely many members. -/
theorem compact_of_max {K : Set X} {x : X} (hx : x ∈ K)
    (hm : ∀ y ∈ K, y.height ≤ x.height) : IsCompact K := by
  classical
  refine isCompact_iff_finite_subcover.mpr fun U hU hcov ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov hx)
  have hf : (K \ U i).Finite := by
    refine ((finite_Iio x.tag).preimage (show Function.Injective tag from
      fun _ _ h ↦ X.ext h).injOn).subset ?_
    intro y hy
    exact lt_of_not_ge fun hn ↦ hy.2
      (specLE_iff_forall_isOpen.mp (spec hn (hm y hy.1)) _ (hU i) hi)
  obtain ⟨s, hs⟩ := hf.isCompact.elim_finite_subcover U hU (sdiff_subset.trans hcov)
  refine ⟨insert i s, fun y hy ↦ ?_⟩
  by_cases h : y ∈ U i
  · exact mem_biUnion (Finset.mem_insert_self _ _) h
  obtain ⟨j, hj, hyj⟩ := mem_iUnion₂.mp (hs ⟨hy, h⟩)
  exact mem_biUnion (Finset.mem_insert_of_mem hj) hyj

/-- The cover by strict cuts would otherwise have no finite subcover. -/
theorem max_of_compact {K : Set X} (hk : IsCompact K) (he : K.Nonempty) :
    ∃ x ∈ K, ∀ y ∈ K, y.height ≤ x.height := by
  by_contra h
  push Not at h
  have hc : K ⊆ ⋃ z ∈ K, basic 0 z.height := by
    intro y hy
    obtain ⟨z, hz, hlt⟩ := h y hy
    exact mem_biUnion hz ⟨Nat.zero_le _, hlt⟩
  obtain ⟨s, hsub, hfin, hs⟩ := hk.elim_finite_subcover_image
    (fun z _ ↦ isOpen_basic 0 z.height) hc
  obtain ⟨y, hy⟩ := he
  obtain ⟨z, hz, _⟩ := mem_iUnion₂.mp (hs hy)
  obtain ⟨m, hm, hmax⟩ := hfin.toFinset.exists_max_image height
    (hfin.toFinset_nonempty.mpr ⟨z, hz⟩)
  obtain ⟨w, hw, hmw⟩ := mem_iUnion₂.mp (hs (hsub (hfin.mem_toFinset.mp hm)))
  exact (hmax w (hfin.mem_toFinset.mpr hw)).not_gt hmw.2

instance : LocallyCompactSpace X where
  local_compact_nhds x U hu := by
    obtain ⟨W, hw, ho, hx⟩ := mem_nhds_iff.mp hu
    obtain ⟨q, hq, h⟩ := ho x hx
    obtain ⟨r, hxr, hr⟩ := exists_between hq
    let K := {y : X | x.tag ≤ y.tag ∧ y.height ≤ r}
    have hk : K ∈ 𝓝 x := Filter.mem_of_superset
      ((isOpen_basic x.tag r).mem_nhds ⟨le_rfl, hxr⟩) fun _ hy ↦ ⟨hy.1, hy.2.le⟩
    obtain ⟨z, hz, he⟩ := later x.tag r
    exact ⟨K, hk, fun _ hy ↦ hw (h ⟨hy.1, hy.2.trans_lt hr⟩),
      compact_of_max (x := z) ⟨hz.le, he.le⟩ fun _ hy ↦ hy.2.trans he.ge⟩

instance : CoherentSpace X where
  isCompact_inter K L hk sk hl sl := by
    rcases K.eq_empty_or_nonempty with h | h
    · simp [h]
    rcases L.eq_empty_or_nonempty with k | k
    · simp [k]
    obtain ⟨x, hx, hm⟩ := max_of_compact hk h
    obtain ⟨y, hy, hn⟩ := max_of_compact hl k
    obtain ⟨z, hz, he⟩ := later (max x.tag y.tag) (min x.height y.height)
    have hkz := isSaturated_iff_forall_specLE.mp sk x hx z
      (spec ((le_max_left _ _).trans hz.le) (he.le.trans (min_le_left _ _)))
    have hlz := isSaturated_iff_forall_specLE.mp sl y hy z
      (spec ((le_max_right _ _).trans hz.le) (he.le.trans (min_le_right _ _)))
    exact compact_of_max (x := z) ⟨hkz, hlz⟩ fun w hw ↦
      (le_min (hm w hw.1) (hn w hw.2)).trans he.ge

/-- Every nonempty open set admits a strict increase of height at every member. -/
theorem not_compact_open {U : Set X} (hu : IsOpen U) (he : U.Nonempty) : ¬IsCompact U := by
  intro h
  obtain ⟨x, hx, hm⟩ := max_of_compact h he
  obtain ⟨q, hq, hs⟩ := hu x hx
  obtain ⟨r, hxr, hr⟩ := exists_between hq
  obtain ⟨z, hz, e⟩ := later x.tag r
  exact hxr.not_ge (e.ge.trans (hm z (hs ⟨hz.le, e.trans_lt hr⟩)))

theorem not_compactSpace : ¬CompactSpace X := fun _ ↦
  not_compact_open isOpen_univ ⟨⟨0⟩, trivial⟩ isCompact_univ

theorem not_prespectralSpace : ¬PrespectralSpace X := by
  intro h
  obtain ⟨K, ⟨ho, hk⟩, hx, _⟩ := h.isTopologicalBasis.exists_subset_of_mem_open
    (mem_univ (⟨0⟩ : X)) isOpen_univ
  exact not_compact_open ho ⟨_, hx⟩ hk

theorem not_scottTopologySpace : ¬ScottTopologySpace X := by
  intro h
  have : AlexandrovDiscrete X := alexandrovDiscrete_of_tdSpace_of_scott
  have : BSpace X := bSpace_of_alexandrovDiscrete
  exact not_prespectralSpace prespectralSpace_of_bSpace

/-- The whole space is directed under specialization and has no upper bound. -/
theorem not_dSpace : ¬DSpace X := by
  intro hd
  have dir : DirectedOn SpecLE (univ : Set X) := by
    intro x _ y _
    obtain ⟨z, hz, he⟩ := later (max x.tag y.tag) (min x.height y.height)
    exact ⟨z, trivial, spec ((le_max_left _ _).trans hz.le) (he.le.trans (min_le_left _ _)),
      spec ((le_max_right _ _).trans hz.le) (he.le.trans (min_le_right _ _))⟩
  obtain ⟨s, hs, _⟩ := hd.exists_lub_and_mem_closure univ ⟨⟨0⟩, trivial⟩ dir
  exact Nat.not_succ_le_self s.tag (specLE_iff_forall_isOpen.mp
    (hs.1 ⟨s.tag + 1⟩ trivial) _ (isOpen_tail _) (le_refl (s.tag+1)))

theorem not_baireSpace : ¬BaireSpace X := by
  intro hb
  let f (n : ℕ) := {x : X | n ≤ x.tag}
  have dense (n : ℕ) : Dense (f n) := by
    rw [dense_iff_inter_open]
    rintro U hu ⟨x, hx⟩
    obtain ⟨q, hq, hs⟩ := hu x hx
    obtain ⟨z, hz, he⟩ := later (max x.tag n) x.height
    exact ⟨z, hs ⟨(le_max_left _ _).trans hz.le, he.trans_lt hq⟩, (le_max_right _ _).trans hz.le⟩
  have : Nonempty X := ⟨⟨0⟩⟩
  obtain ⟨x, hx⟩ := (hb.baire_property f isOpen_tail dense).nonempty
  exact Nat.not_succ_le_self x.tag (mem_iInter.mp hx (x.tag + 1))

end X
end TopologyByExample.Spaces.HeightTails

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.Helly
section _Consolidated_004

/-!
# Helly space

The nondecreasing self-maps of the closed unit interval carry the topology of
pointwise convergence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.Helly

/-- The full subspace of nondecreasing functions in the continuum cube. -/
abbrev Space := {f : ContinuumCube // Monotone f}

/-- The pairwise inequalities defining monotonicity are closed. -/
theorem isClosed_monotone : IsClosed {f : ContinuumCube | Monotone f} := by
  change IsClosed {f : ContinuumCube | ∀ a b, a ≤ b → f a ≤ f b}
  simp only [ofPred_forall]
  exact isClosed_iInter fun a ↦ isClosed_iInter fun b ↦ isClosed_iInter fun _ ↦
    isClosed_le (continuous_apply a) (continuous_apply b)

instance : CompactSpace Space := isCompact_iff_compactSpace.mp isClosed_monotone.isCompact

/-- At a continuity point, the value of a monotone function is forced by its values
on a dense set on either side. Include the endpoints separately. -/
private theorem fibre {D : Set unitInterval} (hd : Dense D) (f : Space) :
    ∃ S : Set unitInterval, S = D ∪ {x | ¬ContinuousAt f.val x} ∪ {0, 1} ∧
      ∀ g : Space, EqOn f.val g.val S → f = g := by
  let S := D ∪ {x | ¬ContinuousAt f.val x} ∪ {0, 1}
  refine ⟨S, rfl, fun g h ↦ Subtype.ext (funext fun x ↦ ?_)⟩
  by_cases hx : x ∈ S
  · exact h hx
  have hc : ContinuousAt f.val x := by
    by_contra hh
    exact hx (Or.inl (Or.inr hh))
  have hbot : 0 < x := bot_lt_iff_ne_bot.mpr fun he ↦ hx (Or.inr (Or.inl he))
  have htop : x < 1 := lt_top_iff_ne_top.mpr fun he ↦ hx (Or.inr (Or.inr he))
  obtain ⟨u, _, hu, hux⟩ := hd.exists_seq_strictMono_tendsto_of_lt hbot
  obtain ⟨v, _, hv, hvx⟩ := hd.exists_seq_strictAnti_tendsto_of_lt htop
  apply le_antisymm
  · apply le_of_tendsto_of_tendsto' (hc.tendsto.comp hux) tendsto_const_nhds
    intro n
    rw [Function.comp_apply, h (Or.inl (Or.inl (hu n).2))]
    exact g.property (hu n).1.2.le
  · apply le_of_tendsto_of_tendsto' tendsto_const_nhds (hc.tendsto.comp hvx)
    intro n
    rw [Function.comp_apply, h (Or.inl (Or.inl (hv n).2))]
    exact g.property (hv n).1.1.le

instance : FirstCountableTopology Space := by
  constructor
  intro f
  obtain ⟨D, hD, hd⟩ := exists_countable_dense unitInterval
  obtain ⟨S, he, hs⟩ := fibre hd f
  have hS : S.Countable := by
    rw [he]
    exact (hD.union f.property.countable_not_continuousAt).union (by simp)
  let _ := hS.to_subtype
  let p (g : Space) : S → unitInterval := fun t ↦ g.val t
  have hp : Continuous p :=
    continuous_pi fun t ↦ (continuous_apply t.val).comp continuous_subtypeVal
  have hf : p ⁻¹' {p f} = {f} := by
    ext g
    constructor
    · intro h
      exact (hs g (fun x hx ↦ (congrFun (show p g = p f from h) ⟨x, hx⟩).symm)).symm
    · rintro rfl
      rfl
  have heq := hp.isClosedMap.comap_nhds_eq hp (p f)
  rw [hf, nhdsSet_singleton] at heq
  rw [← heq]
  infer_instance

/-- A rational cut may be placed below each of finitely many sample points and above
every earlier sample point. -/
private theorem cuts (s : Finset unitInterval) (a : s) :
    ∃ q : ℚ, (q : ℝ) ≤ a.val.val ∧ ∀ b ∈ s, b < a.val → b.val < q := by
  classical
  let l := s.filter (· < a.val)
  by_cases hl : l.Nonempty
  · have hm := Finset.mem_filter.mp (Finset.max'_mem l hl)
    obtain ⟨q, hq, hqa⟩ := exists_rat_btwn (show (l.max' hl).val < a.val.val from hm.2)
    refine ⟨q, hqa.le, fun b hb hba ↦ ?_⟩
    exact lt_of_le_of_lt (show b.val ≤ (l.max' hl).val from
      Finset.le_max' l b (Finset.mem_filter.mpr ⟨hb, hba⟩)) hq
  · exact ⟨-1, by push_cast; linarith [a.val.property.1], fun b hb hba ↦
      (hl ⟨b, Finset.mem_filter.mpr ⟨hb, hba⟩⟩).elim⟩

/-- A finite monotone staircase with rational cut points and arbitrary interval heights. -/
noncomputable def staircase {n : ℕ} (q : Fin n → ℚ) (h : Fin n → unitInterval) : Space :=
  ⟨fun x ↦ Finset.univ.sup fun i ↦ if (q i : ℝ) ≤ x.val then h i else 0, by
    intro a b hab
    apply Finset.sup_mono_fun
    intro i _
    split_ifs with ha hb hb
    · rfl
    · exact (hb (ha.trans hab)).elim
    · exact bot_le
    · rfl⟩

private theorem continuous_staircase {n : ℕ} (q : Fin n → ℚ) : Continuous (staircase q) := by
  apply Continuous.subtype_mk
  apply continuous_pi
  intro t
  apply Continuous.finset_sup_apply
  intro i _
  by_cases h : (q i : ℝ) ≤ t.val
  · simpa [h] using (continuous_apply i : Continuous fun x : Fin n → unitInterval ↦ x i)
  · simp [h, continuous_const]

private theorem staircase_interpolates (f : Space) (s : Finset unitInterval) :
    ∃ (n : ℕ) (q : Fin n → ℚ) (h : Fin n → unitInterval),
       ∀ t ∈ s, (staircase q h).val t = f.val t := by
  classical
  choose Q hQ hsep using cuts s
  let e := (Fintype.equivFin s).symm
  refine ⟨_, fun i ↦ Q (e i), fun i ↦ f.val (e i), fun t ht ↦ ?_⟩
  change (Finset.univ.sup fun j ↦ if (Q (e j) : ℝ) ≤ t.val then f.val (e j) else 0) = _
  apply le_antisymm
  · apply Finset.sup_le
    intro i _
    split_ifs with h
    · apply f.property
      by_contra! hn
      exact (hsep (e i) t ht hn).not_ge h
    · exact bot_le
  · let i := e.symm ⟨t, ht⟩
    have hi : e i = ⟨t, ht⟩ := e.apply_symm_apply _
    have hle := Finset.le_sup (s := Finset.univ)
      (f := fun j ↦ if (Q (e j) : ℝ) ≤ t.val then f.val (e j) else 0) (Finset.mem_univ i)
    simpa [hi, hQ ⟨t, ht⟩] using hle

instance : SeparableSpace Space := by
  let A := ⋃ n : ℕ, ⋃ q : Fin n → ℚ, range (staircase q)
  have hA : IsSeparable A := isSeparable_iUnion.mpr fun _ ↦ isSeparable_iUnion.mpr fun q ↦
    isSeparable_range (continuous_staircase q)
  suffices hd : Dense A from hd.isSeparable_iff.mp hA
  apply dense_iff_inter_open.mpr
  intro U hU hne
  obtain ⟨f, hf⟩ := hne
  obtain ⟨O, hO, rfl⟩ := isOpen_induced_iff.mp hU
  obtain ⟨s, V, hV, hsub⟩ := isOpen_pi_iff.mp hO f.val hf
  obtain ⟨n, q, h, he⟩ := staircase_interpolates f s
  refine ⟨staircase q h, hsub (fun t ht ↦ ?_), mem_iUnion₂.mpr ⟨n, q, h, rfl⟩⟩
  rw [he t ht]
  exact (hV t ht).2

/-- Real-valued coordinates embed the Helly space into a real topological vector space. -/
def realMap (f : Space) (t : unitInterval) : ℝ := (f.val t).val

private theorem embedding_realMap : IsEmbedding realMap :=
  (IsEmbedding.piMap fun _ : unitInterval ↦
    (IsEmbedding.subtypeVal (p := fun r : ℝ ↦ r ∈ unitInterval))).comp IsEmbedding.subtypeVal

private theorem convex_range : Convex ℝ (range realMap) := by
  rintro _ ⟨f, rfl⟩ _ ⟨g, rfl⟩ a b ha hb hab
  let h (x : unitInterval) : unitInterval :=
    ⟨a * realMap f x + b * realMap g x,
      convex_Icc (0 : ℝ) 1 (f.val x).property (g.val x).property ha hb hab⟩
  have hm : Monotone h := fun _ _ hxy ↦
    add_le_add (mul_le_mul_of_nonneg_left (f.property hxy) ha)
      (mul_le_mul_of_nonneg_left (g.property hxy) hb)
  exact ⟨⟨h, hm⟩, rfl⟩

/-- Straight segments are arcs in the Helly space. -/
theorem injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace Space :=
  (Homeomorph.injectivelyPathConnectedSpace_iff embedding_realMap.toHomeomorph).mpr
    (injectivelyPathConnectedSpace_of_convex convex_range)

/-- Restricting an open convex neighbourhood in the pointwise function space gives
an open arc-connected neighbourhood in the Helly space. -/
theorem locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace Space := by
  refine ⟨fun f U hU hf ↦ ?_⟩
  obtain ⟨O, hO, rfl⟩ := embedding_realMap.isOpen_iff.mp hU
  obtain ⟨V, ⟨hV, hc⟩, hsub⟩ := (LocallyConvexSpace.convex_basis (𝕜 := ℝ) (realMap f)).mem_iff.mp
    (hO.mem_nhds hf)
  let W := realMap ⁻¹' interior V
  refine ⟨W, isOpen_interior.preimage embedding_realMap.continuous,
    mem_interior_iff_mem_nhds.mpr hV, preimage_mono (interior_subset.trans hsub), ?_⟩
  apply (Homeomorph.injectivelyPathConnectedSpace_iff (embedding_realMap.homeomorphImage W)).mpr
  apply injectivelyPathConnectedSpace_of_convex
  rw [show realMap '' W = interior V ∩ range realMap from image_preimage_eq_inter_range]
  exact hc.interior.inter convex_range

/-- The value assigned at the moving jump. -/
noncomputable def mid : unitInterval := ⟨1/2, by constructor <;> norm_num⟩

/-- The step at t takes the middle value at its jump. -/
noncomputable def jump (t : unitInterval) : Space :=
  ⟨fun x ↦ if x < t then 0 else if x = t then mid else 1, by
    intro x y hxy
    dsimp only
    split_ifs <;>
      first | exact le_rfl | exact bot_le | exact le_top | order⟩

private theorem jump_interior (t x : unitInterval) :
    (jump t).val x ∈ Ioo (0 : unitInterval) 1 ↔ x = t := by
  by_cases he : x = t
  · subst x
    simp only [jump, lt_irrefl, ↓reduceIte, mem_Ioo, iff_true]
    change (0 : ℝ) < 1/2 ∧ (1/2 : ℝ) < 1
    norm_num
  · rcases lt_or_gt_of_ne he with h | h
    · simp [jump, h, he]
    · simp [jump, h.not_gt, he]

private theorem jump_injective : Function.Injective jump := by
  intro x y h
  apply (jump_interior y x).mp
  rw [← h]
  exact (jump_interior x x).mpr rfl

instance : DiscreteTopology (range jump) := by
  apply discreteTopology_iff_isOpen_singleton.mpr
  rintro ⟨_, t, rfl⟩
  let v (f : range jump) := f.val.val t
  have hv : Continuous v :=
    ((continuous_apply t).comp continuous_subtypeVal).comp continuous_subtypeVal
  have he : {⟨jump t, mem_range_self t⟩} = v ⁻¹' Ioo 0 1 := by
    ext ⟨_, s, rfl⟩
    change (⟨jump s, mem_range_self s⟩ : range jump) = ⟨jump t, mem_range_self t⟩ ↔
      (jump s).val t ∈ Ioo 0 1
    rw [Subtype.mk.injEq, jump_injective.eq_iff, jump_interior, eq_comm]
  rw [he]
  exact isOpen_Ioo.preimage hv

/-- The single-jump functions give a discrete subspace of cardinality continuum. -/
theorem discrete_jumps : IsDiscrete (range jump) ∧ #(range jump) = 𝔠 :=
  ⟨⟨inferInstance⟩, (mk_range_eq _ jump_injective).trans mk_unitInterval⟩

/-- The large discrete subspace is incompatible with complete normality and separability. -/
theorem not_completelyNormalSpace : ¬CompletelyNormalSpace Space :=
  not_completelyNormalSpace_of_continuum_le_mk discrete_jumps.2.ge

/-- The large discrete subspace is not Lindelöf. -/
theorem not_hereditarilyLindelofSpace : ¬HereditarilyLindelofSpace Space := by
  intro _
  have hc := (HereditarilyLindelofSpace.isLindelof (range jump)).countable_of_isDiscrete
    discrete_jumps.1
  exact aleph0_lt_continuum.not_ge (discrete_jumps.2 ▸ hc.le_aleph0)

/-- The Helly space has continuum cardinality. -/
theorem cardinalityContinuum : CardinalityContinuum Space := by
  classical
  change #Space = 𝔠
  obtain ⟨D, hc, hd⟩ := exists_countable_dense Space
  have hseq (f : Space) : ∃ u : ℕ → D, Tendsto (fun n ↦ (u n).val) atTop (𝓝 f) := by
    obtain ⟨u, hu, hf⟩ := mem_closure_iff_seq_limit.mp (hd f)
    exact ⟨fun n ↦ ⟨u n, hu n⟩, hf⟩
  choose u hu using hseq
  have hi : Function.Injective u := fun f g he ↦ tendsto_nhds_unique (hu f) (he ▸ hu g)
  apply le_antisymm
  · calc
      #Space ≤ #(ℕ → D) := mk_le_of_injective hi
      _ = #D ^ ℵ₀ := by simp only [mk_arrow, mk_nat, lift_uzero]
      _ ≤ 𝔠 ^ ℵ₀ := power_le_power_right (hc.le_aleph0.trans aleph0_le_continuum)
      _ = 𝔠 := continuum_power_aleph0
  · exact discrete_jumps.2 ▸ mk_set_le (range jump)

instance : Nontrivial Space :=
  one_lt_iff_nontrivial.mp ((show #Space = 𝔠 from cardinalityContinuum) ▸
    one_lt_aleph0.trans aleph0_lt_continuum)

end TopologyByExample.Helly

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.KannanPorts
section _Consolidated_005

/-!
# The two attachment maps for the Kannan–Rajagopalan space

Nodes are finite words in reverse chronological order. Each non-root node of an
even layer is assigned a row of children of an odd-layer node on either side.
Each generation in the even layer advances two generations in the odd layer.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Cardinal

namespace TopologyByExample.Kannan

/-- The descendants of a node are obtained by prepending letters. -/
abbrev Node := List D

/-- The tail of a letter after the row and tag. -/
abbrev Aux := (Finset ℕ × Finset (Finset ℕ)) × ℕ

/-- Each row has one child per branch. -/
abbrev Branch := Fin 3 × Aux

/-- A countably infinite set may be reindexed by any other such set. -/
def reindex (A B : Type) [Countable A] [Infinite A] [Countable B] [Infinite B] : A ≃ B :=
  Classical.choice (Cardinal.eq.mp ((mk_eq_aleph0 A).trans (mk_eq_aleph0 B).symm))

/-- Different directions have different tags on almost all first letters. -/
def tag (s : Bool) : Fin 3 := if s then 2 else 1

/-- A first-generation node on one side points to level one, on the other to level two. -/
def start (s : Bool) (d : D) : Node × ℕ :=
  let t := Equiv.swap 0 (tag s) d.2.1
  if s then
    let a := reindex Aux (Aux × D × ℕ) d.2.2
    ([a.2.1, (d.1, t, a.1)], a.2.2)
  else
    let a := reindex Aux (Aux × ℕ) d.2.2
    ([(d.1, t, a.1)], a.2)

/-- The child's row specifies a branch of the parent's assigned row. -/
def step (p : Node × ℕ) (d : D) : Node × ℕ :=
  let a := reindex Branch (D × ℕ) d.2
  (a.1 :: (p.2, reindex ℕ Branch d.1) :: p.1, a.2)

/-- A non-root node points to a row in a neighbouring layer. -/
def port (s : Bool) : Node → Node × ℕ
  | [] => ([], 0)
  | [d] => start s d
  | d :: a :: x => step (port s (a :: x)) d

theorem port_cons {s : Bool} {x : Node} (hx : x ≠ []) (d : D) :
    port s (d :: x) = step (port s x) d := by
  cases x with
  | nil => contradiction
  | cons => rfl

theorem port_length (s : Bool) (x : Node) (hx : x ≠ []) :
    (port s x).1.length + (if s then 0 else 1) = 2 * x.length := by
  induction x with
  | nil => contradiction
  | cons d x ih =>
    by_cases he : x = []
    · subst x
      cases s <;> rfl
    rw [port_cons he]
    have := ih he
    simp only [step, List.length_cons]
    omega

private theorem start_inj (s : Bool) : Function.Injective (start s) := by
  rintro ⟨i, t, a⟩ ⟨j, u, b⟩
  cases s <;> simp only [start, Bool.false_eq_true, ↓reduceIte, Prod.mk.injEq,
    List.cons.injEq, and_true, Equiv.apply_eq_iff_eq] <;> intro h
  · have hab : reindex Aux (Aux × ℕ) a = reindex Aux (Aux × ℕ) b :=
      Prod.ext h.1.2.2 h.2
    exact ⟨h.1.1, h.1.2.1, (reindex _ _).injective hab⟩
  · have hab : reindex Aux (Aux × D × ℕ) a = reindex Aux (Aux × D × ℕ) b :=
      Prod.ext h.1.2.2.2 (Prod.ext h.1.1 h.2)
    exact ⟨h.1.2.1, h.1.2.2.1, (reindex _ _).injective hab⟩

private theorem step_inj {p q : Node × ℕ} {d e : D} (h : step p d = step q e) :
    p = q ∧ d = e := by
  simp only [step, Prod.mk.injEq, List.cons.injEq, Equiv.apply_eq_iff_eq] at h
  exact ⟨Prod.ext h.1.2.2 h.1.2.1.1,
    Prod.ext h.1.2.1.2 ((reindex _ _).injective (Prod.ext h.1.1 h.2))⟩

/-- Each row has at most one owner on its side. -/
theorem port_injective (s : Bool) : Function.Injective (port s) := by
  intro x
  induction x with
  | nil =>
    rintro (_ | ⟨d, y⟩) h
    · rfl
    have := port_length s (d :: y) (by simp)
    rw [← h] at this
    simp only [port, List.length_cons, List.length_nil] at this
    split at this <;> omega
  | cons d x ih =>
    intro y h
    have hx := port_length s (d :: x) (by simp)
    rw [h] at hx
    cases y with
    | nil =>
      simp only [port, List.length_cons, List.length_nil] at hx
      split at hx <;> omega
    | cons e y =>
      have hy := port_length s (e :: y) (by simp)
      have he : x.length = y.length := by simp only [List.length_cons] at hx hy; omega
      by_cases ha : x = []
      · subst x
        have : y = [] := List.length_eq_zero_iff.mp he.symm
        subst y
        exact congrArg (fun a ↦ [a]) (start_inj s h)
      have hb : y ≠ [] := fun h ↦ ha (List.length_eq_zero_iff.mp (by rw [he, h]; rfl))
      rw [port_cons ha, port_cons hb] at h
      exact congrArg₂ List.cons (step_inj h).2 (ih (step_inj h).1)

/-- Odd and positive even levels belong to opposite sides. -/
theorem port_parity (s : Bool) {x : Node} (hx : x ≠ []) :
    (port s x).1.length % 2 = if s then 0 else 1 := by
  have := port_length s x hx
  cases s <;> simp at * <;> omega

theorem port_ne_nil (s : Bool) {x : Node} (hx : x ≠ []) : (port s x).1 ≠ [] := by
  have hh := port_length s x hx
  intro he
  rw [he, List.length_nil] at hh
  have : 0 < x.length := List.length_pos_iff.mpr hx
  split at hh <;> omega

private theorem reach_one (d : D) (r : ℕ) : ∃ a, start false a = ([d], r) := by
  refine ⟨(d.1, Equiv.swap 0 (tag false) d.2.1, (reindex Aux (Aux × ℕ)).symm (d.2.2, r)), ?_⟩
  simp [start]

private theorem reach_two (d e : D) (r : ℕ) : ∃ a, start true a = ([d, e], r) := by
  refine ⟨(e.1, Equiv.swap 0 (tag true) e.2.1,
    (reindex Aux (Aux × D × ℕ)).symm (e.2.2, d, r)), ?_⟩
  simp [start]

/-- Every row at the appropriate positive level is assigned. -/
theorem reach (s : Bool) (y : Node) (r : ℕ) (hy : y ≠ [])
    (hp : y.length % 2 = if s then 0 else 1) :
    ∃ x : Node, x ≠ [] ∧ port s x = (y, r) := by
  match y with
  | [] => contradiction
  | [d] =>
    cases s with
    | true => simp at hp
    | false =>
      obtain ⟨a, ha⟩ := reach_one d r
      exact ⟨[a], by simp, ha⟩
  | [d, e] =>
    cases s with
    | false => simp at hp
    | true =>
      obtain ⟨a, ha⟩ := reach_two d e r
      exact ⟨[a], by simp, ha⟩
  | d :: (n, b) :: a :: y =>
    obtain ⟨x, hx, he⟩ := reach s (a :: y) n (by simp) (by
      simp only [List.length_cons] at hp ⊢
      omega)
    refine ⟨((reindex ℕ Branch).symm b, (reindex Branch (D × ℕ)).symm (d, r)) :: x,
      by simp, ?_⟩
    rw [port_cons hx, he]
    simp [step]

end TopologyByExample.Kannan

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.KannanSpace
section _Consolidated_006

/-!
# The Kannan–Rajagopalan–Hart topology

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.Kannan

/-- One tree per integer, together with the two ends. -/
inductive Space
  | bot
  | top
  | pt (i : ℤ) (x : Node)

open Space

/-- Increasing or decreasing the layer number. -/
def adj (i : ℤ) (s : Bool) := if s then i - 1 else i + 1

/-- Nodes get distinct labels to select incomparable ultrafilters. -/
def label := reindex (ℤ × Node) ℕ

/-- Ultrafilter at an individual tree node. -/
def u (i : ℤ) (x : Node) : Ultrafilter D :=
  exists_incomparable.choose (label (i, x))

theorem u_le (i : ℤ) (x : Node) : (u i x : Filter D) ≤ rows :=
  exists_incomparable.choose_spec.1 _

theorem u_ne {i j : ℤ} {x y : Node} (h : pt i x ≠ pt j y) (g : D → D) :
    (u i x).map g ≠ u j y :=
  exists_incomparable.choose_spec.2 _ _ (fun he ↦ h
    (congrArg (fun p : ℤ × Node ↦ pt p.1 p.2) (label.injective he))) g

/-- The row coordinate tends to infinity while the tag is almost always zero. -/
theorem large (i : ℤ) (x : Node) {P : D → Prop}
    (h : ∀ᶠ n : ℕ in atTop, ∀ a : Aux, P (n, 0, a)) : ∀ᶠ d in (u i x : Filter D), P d := by
  apply u_le
  exact mem_bind.mpr ⟨_, h, fun n hn ↦ mem_map.mpr (univ_mem' fun a ↦ hn a)⟩

theorem late (i : ℤ) (x : Node) (n : ℕ) :
    ∀ᶠ d in (u i x : Filter D), n < d.1 :=
  large i x ((eventually_gt_atTop n).mono fun _ h _ ↦ h)

/-- The entire subtree above a letter in the assigned row. -/
def arm (p : Node × ℕ) (b : Branch) (y : Node) : Prop := (p.2, b) :: p.1 <:+ y

/-- Openness combines the tree conditions, the adjacent layers and the two tails. -/
structure Admissible (U : Set Space) : Prop where
  /-- The immediate children belong on an ultrafilter-large set. -/
  tree : ∀ i x, pt i x ∈ U → ∀ᶠ d in (u i x : Filter D), pt i (d :: x) ∈ U
  /-- At non-root even nodes take cofinitely many branches in each assigned row. -/
  bridge : ∀ i : ℤ, i % 2 = 0 → ∀ x, x ≠ [] → pt i x ∈ U → ∀ s,
    ∀ᶠ b in cofinite, ∀ y, arm (port s x) b y → pt (adj i s) y ∈ U
  /-- A lower tail at the negative end. -/
  lower : bot ∈ U → ∀ᶠ i in atBot, ∀ x, pt i x ∈ U
  /-- An upper tail at the positive end. -/
  upper : top ∈ U → ∀ᶠ i in atTop, ∀ x, pt i x ∈ U

instance : TopologicalSpace Space where
  IsOpen := Admissible
  isOpen_univ := ⟨fun _ _ _ ↦ Eventually.of_forall fun _ ↦ trivial,
    fun _ _ _ _ _ _ ↦ Eventually.of_forall fun _ _ _ ↦ trivial,
    fun _ ↦ Eventually.of_forall fun _ _ ↦ trivial,
    fun _ ↦ Eventually.of_forall fun _ _ ↦ trivial⟩
  isOpen_inter := by
    intro U V hu hv
    constructor
    · exact fun i x h ↦ (hu.tree i x h.1).and (hv.tree i x h.2)
    · intro i he x hx h s
      filter_upwards [hu.bridge i he x hx h.1 s, hv.bridge i he x hx h.2 s] with b hb hc
      exact fun y hy ↦ ⟨hb y hy, hc y hy⟩
    · intro h
      filter_upwards [hu.lower h.1, hv.lower h.2] with i a b
      exact fun x ↦ ⟨a x, b x⟩
    · intro h
      filter_upwards [hu.upper h.1, hv.upper h.2] with i a b
      exact fun x ↦ ⟨a x, b x⟩
  isOpen_sUnion := by
    intro S hS
    constructor
    · rintro i x ⟨U, hu, hx⟩
      exact ((hS _ hu).tree i x hx).mono fun _ h ↦ mem_sUnion_of_mem h hu
    · rintro i he x hx ⟨U, hu, h⟩ s
      exact ((hS _ hu).bridge i he x hx h s).mono fun _ hb y hy ↦
        mem_sUnion_of_mem (hb y hy) hu
    · rintro ⟨U, hu, h⟩
      exact ((hS _ hu).lower h).mono fun i hi x ↦ mem_sUnion_of_mem (hi x) hu
    · rintro ⟨U, hu, h⟩
      exact ((hS _ hu).upper h).mono fun i hi x ↦ mem_sUnion_of_mem (hi x) hu

theorem open_iff {U : Set Space} : IsOpen U ↔ Admissible U := Iff.rfl

instance : Infinite Space := Infinite.of_injective (fun i : ℤ ↦ pt i [])
  (fun _ _ h ↦ (pt.inj h).1)

instance : Countable Space := by
  let f : Space → Bool ⊕ (ℤ × Node)
    | bot => .inl false
    | top => .inl true
    | pt i x => .inr (i, x)
  exact Function.Injective.countable (f := f) (by
    intro x y; cases x <;> cases y <;> simp [f])

/-- A layer of the space. -/
def layer (i : ℤ) : Set Space := range (pt i)

@[simp] theorem in_layer {i j : ℤ} {x : Node} : pt i x ∈ layer j ↔ j = i := by
  simp [layer]

/-- Unions of whole layers following the adjacency condition. -/
def block (P : ℤ → Prop) (l r : Prop) : Set Space := {x | match x with
  | bot => l
  | top => r
  | pt i _ => P i}

theorem block_open {P : ℤ → Prop} {l r : Prop}
    (ha : ∀ i, i % 2 = 0 → P i → ∀ s, P (adj i s))
    (hl : l → ∀ᶠ i in atBot, P i) (hr : r → ∀ᶠ i in atTop, P i) :
    IsOpen (block P l r) := by
  exact open_iff.mpr ⟨fun _ _ h ↦ Eventually.of_forall fun _ ↦ h,
    fun i hi _ _ h s ↦ Eventually.of_forall fun _ _ _ ↦ ha i hi h s,
    fun h ↦ (hl h).mono fun _ a _ ↦ a, fun h ↦ (hr h).mono fun _ a _ ↦ a⟩

/-- An odd layer is open. -/
theorem odd_open {i : ℤ} (hi : i % 2 = 1) : IsOpen (layer i) := by
  have he : layer i = block (· = i) False False := by
    ext x
    cases x <;> simp [layer, block, eq_comm]
  rw [he]
  exact block_open (fun j hj h ↦ by omega) False.elim False.elim

/-- Open tail starting at an odd layer. -/
theorem upper_open {i : ℤ} (hi : i % 2 = 1) :
    IsOpen (block (i ≤ ·) False True) :=
  block_open (fun j hj h s ↦ by unfold adj; split <;> omega)
    False.elim fun _ ↦ eventually_ge_atTop _

/-- Open tail ending at an odd layer. -/
theorem lower_open {i : ℤ} (hi : i % 2 = 1) :
    IsOpen (block (· ≤ i) True False) :=
  block_open (fun j hj h s ↦ by unfold adj; split <;> omega)
    (fun _ ↦ eventually_le_atBot _) False.elim

/-- An even layer together with its two neighbours. -/
theorem band_open {i : ℤ} (hi : i % 2 = 0) :
    IsOpen (block (fun j ↦ i - 1 ≤ j ∧ j ≤ i + 1) False False) :=
  block_open (fun j hj h s ↦ by unfold adj; split <;> omega) False.elim False.elim

end TopologyByExample.Kannan

end

end _Consolidated_006

-- Source: TopologyByExample.Spaces.KannanColors
section _Consolidated_007

/-!
# Open sets separating neighbours in the Kannan–Rajagopalan–Hart space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.Kannan

open Space

/-- A union of entire cones in a single tree. -/
def flare (y : Node) (P : D → Prop) : Set Node :=
  {z | ∃ d, P d ∧ d :: y <:+ z}

theorem flare_cons {y x : Node} {P : D → Prop} {d : D} :
    d :: x ∈ flare y P ↔ (x = y ∧ P d) ∨ x ∈ flare y P := by
  simp only [flare, mem_ofPred_eq, List.suffix_cons_iff, List.cons.injEq]
  constructor
  · rintro ⟨a, ha, (⟨rfl, rfl⟩ | h)⟩
    · exact Or.inl ⟨rfl, ha⟩
    exact Or.inr ⟨a, ha, h⟩
  · rintro (⟨rfl, h⟩ | ⟨a, ha, h⟩)
    · exact ⟨_, h, Or.inl ⟨rfl, rfl⟩⟩
    exact ⟨_, ha, Or.inr h⟩

theorem longer {y z : Node} {P : D → Prop} (h : z ∈ flare y P) : y.length < z.length := by
  obtain ⟨d, _, hd⟩ := h
  exact hd.length_le

/-- Membership in a tree-open set is inherited by many immediate children. -/
def TreeOpen (i : ℤ) (A : Set Node) :=
  ∀ x ∈ A, ∀ᶠ d in (u i x : Filter D), d :: x ∈ A

theorem flare_open (i : ℤ) (y : Node) (P : D → Prop) : TreeOpen i (flare y P) :=
  fun _ hx ↦ Eventually.of_forall fun _ ↦ flare_cons.mpr (.inr hx)

theorem compl_flare_open (i : ℤ) (y : Node) {P : D → Prop}
    (h : ∀ᶠ d in (u i y : Filter D), ¬P d) : TreeOpen i (flare y P)ᶜ := by
  intro x hx
  by_cases he : x = y
  · subst x
    exact h.mono fun _ hn hc ↦ (flare_cons.mp hc).elim (fun e ↦ hn e.2) hx
  exact Eventually.of_forall fun _ hc ↦ (flare_cons.mp hc).elim (fun e ↦ he e.1) hx

/-- Almost every arm of a port is contained in the indicated set. -/
def Accept (A : Set Node) (p : Node × ℕ) : Prop :=
  ∀ᶠ b in cofinite, ∀ y, arm p b y → y ∈ A

private theorem next_accept {A : Set Node} {p : Node × ℕ} {d : D}
    (h : ∀ y, arm p (reindex ℕ Branch d.1) y → y ∈ A) : Accept A (step p d) :=
  Eventually.of_forall fun _ y hy ↦ h y
    (((List.suffix_cons _ _).trans (List.suffix_cons _ _)).trans hy)

/-- Extend an odd-layer open set to the attached even layer. -/
def liftSet (i : ℤ) (s : Bool) (A : Set Node) : Set Node := {x | match x with
  | [] => ∀ᶠ d in (u i [] : Filter D), Accept A (start s d)
  | a :: l => Accept A (port s (a :: l))}

theorem lift_nonroot {i : ℤ} {s : Bool} {A : Set Node} {x : Node} (h : x ≠ []) :
    x ∈ liftSet i s A ↔ Accept A (port s x) := by
  cases x <;> simp_all [liftSet]

theorem lift_open (i : ℤ) (s : Bool) (A : Set Node) : TreeOpen i (liftSet i s A) := by
  intro x hx
  by_cases he : x = []
  · subst x
    exact hx
  have ha := (lift_nonroot he).mp hx
  let T := {b | ∀ y, arm (port s x) b y → y ∈ A}
  have hf : (reindex ℕ Branch ⁻¹' Tᶜ).Finite :=
    (mem_cofinite.mp ha).preimage (reindex _ _).injective.injOn
  obtain ⟨n, hn⟩ := hf.bddAbove
  filter_upwards [late i x n] with d hd
  rw [lift_nonroot (by simp), port_cons he]
  apply next_accept
  exact show reindex ℕ Branch d.1 ∈ T from by_contra fun ht ↦ hd.not_ge (hn ht)

private theorem small_avoid {y : Node} {P : D → Prop} {p : Node × ℕ}
    (hl : p.1.length ≤ y.length)
    (he : p.1 = y → ∀ᶠ b in cofinite, ¬P (p.2, b)) : Accept (flare y P)ᶜ p := by
  have h : ∀ᶠ b in cofinite, p.1 = y → ¬P (p.2, b) := by
    by_cases hh : p.1 = y
    · exact (he hh).mono fun _ h _ ↦ h
    exact Eventually.of_forall fun _ h ↦ (hh h).elim
  have hf : ∀ᶠ b in cofinite, (p.2, b) ∉ y := by
    simpa [eventually_cofinite] using
      (List.finite_toSet y).preimage (f := fun b : Branch ↦ (p.2, b))
        (Function.Injective.injOn (fun _ _ h ↦ congrArg Prod.snd h))
  filter_upwards [h, hf] with b hb hn
  rintro z hz ⟨d, hd, hs⟩
  change (p.2, b) :: p.1 <:+ z at hz
  have ha : (p.2, b) :: p.1 <:+ d :: y := by
    rcases List.suffix_or_suffix_of_suffix hz hs with h' | h'
    · exact h'
    rw [h'.eq_of_length (le_antisymm h'.length_le (Nat.succ_le_succ hl))]
  rcases List.suffix_cons_iff.mp ha with h' | h'
  · obtain ⟨rfl, hpy⟩ := List.cons.inj h'
    exact hb hpy hd
  exact hn (h'.mem List.mem_cons_self)

private theorem root_avoid (i : ℤ) (s : Bool) (y : Node) {P : D → Prop}
    (n : ℕ) (h : ∀ d, P d → d.1 = n) : [] ∈ liftSet i s (flare y P)ᶜ := by
  obtain ⟨m, hm⟩ := ((List.finite_toSet y).image Prod.fst).bddAbove
  apply large
  filter_upwards [eventually_gt_atTop n, eventually_gt_atTop m] with j hn hj
  intro a
  let p := start s (j, 0, a)
  let d : D := (j, tag s, if s then (reindex Aux (Aux × D × ℕ) a).1
    else (reindex Aux (Aux × ℕ) a).1)
  have hs : [d] <:+ p.1 := by
    cases s
    · simp [d, p, start]
    · simp only [d, p, start, ↓reduceIte, Equiv.swap_apply_left]
      exact List.suffix_cons _ _
  apply Eventually.of_forall
  rintro b z hz ⟨e, he, h'⟩
  have hd : [d] <:+ z := (hs.trans (List.suffix_cons _ _)).trans hz
  have he' : [d] <:+ e :: y := by
    rcases List.suffix_or_suffix_of_suffix hd h' with h1 | h1
    · exact h1
    rw [h1.eq_of_length (le_antisymm h1.length_le (Nat.succ_le_succ y.length.zero_le))]
  rcases List.mem_cons.mp (he'.mem List.mem_cons_self) with rfl | hd'
  · exact hn.ne (h _ he).symm
  exact hj.not_ge (hm ⟨d, hd', rfl⟩)

private theorem root_tag (i : ℤ) (s : Bool) {P : D → Prop}
    (h : ∀ d : D, d.2.1 = tag s → P d) : [] ∈ liftSet i s (flare [] P) := by
  apply large
  apply Eventually.of_forall
  intro j a
  apply Eventually.of_forall
  intro b z hz
  cases s
  · simp only [arm, start, Bool.false_eq_true, ↓reduceIte, Equiv.swap_apply_left] at hz
    exact ⟨_, h _ rfl, (List.suffix_cons _ _).trans hz⟩
  · simp only [arm, start, ↓reduceIte, Equiv.swap_apply_left] at hz
    exact ⟨_, h _ rfl, ((List.suffix_cons _ _).trans (List.suffix_cons _ _)).trans hz⟩

/-- Seen from one odd layer, a point is either a node or attached on one side. -/
inductive View
  | node (x : Node)
  | near (s : Bool) (x : Node)

namespace View

/-- Which traces in layer i give neighbourhoods of the specified point? -/
def sees (i : ℤ) (A : Set Node) : View → Prop
  | node x => x ∈ A
  | near s x => x ∈ liftSet (adj i (!s)) s A

/-- Two views distinguishable by a clopen trace. -/
def Sep (i : ℤ) (v w : View) : Prop :=
  ∃ A : Set Node, TreeOpen i A ∧ TreeOpen i Aᶜ ∧ sees i A v ∧ sees i Aᶜ w

theorem Sep.symm {i : ℤ} {v w : View} : Sep i v w → Sep i w v := by
  rintro ⟨A, ha, hb, hv, hw⟩
  exact ⟨Aᶜ, hb, by rwa [compl_compl], hw, by rwa [compl_compl]⟩

private theorem node_test (i : ℤ) (d : D) (x : Node) (v : View)
    (h : sees i (flare x (· = d))ᶜ v) : Sep i (node (d :: x)) v := by
  refine ⟨flare x (· = d), flare_open _ _ _, compl_flare_open _ _ ?_, ⟨d, rfl, by rfl⟩, h⟩
  exact (late _ _ d.1).mono fun _ ht he ↦ ht.ne (congrArg Prod.fst he.symm)

private theorem row_test (i : ℤ) (s : Bool) {x : Node} (hx : x ≠ []) (v : View)
    (h : sees i (flare (port s x).1 (fun d ↦ d.1 = (port s x).2))ᶜ v) :
    Sep i (near s x) v := by
  refine ⟨_, flare_open _ _ _, compl_flare_open _ _ ?_, ?_, h⟩
  · exact (late _ _ _).mono fun _ ht he ↦ ht.ne he.symm
  exact (lift_nonroot hx).mpr (Eventually.of_forall fun b _ hb ↦ ⟨_, rfl, hb⟩)

private theorem nodes (i : ℤ) (x y : Node) (hl : y.length ≤ x.length) (hne : x ≠ y) :
    Sep i (node x) (node y) := by
  cases x with
  | nil => exact (hne (List.length_eq_zero_iff.mp (Nat.eq_zero_of_le_zero hl)).symm).elim
  | cons d x =>
    apply node_test
    rintro ⟨_, rfl, hs⟩
    exact hne (hs.eq_of_length (le_antisymm hs.length_le hl))

private theorem node_near (i : ℤ) (s : Bool) (x y : Node) :
    Sep i (node x) (near s y) := by
  by_cases hy : y = []
  · subst y
    cases x with
    | nil =>
      apply Sep.symm
      have ht : tag s ≠ 0 := by cases s <;> decide
      exact ⟨flare [] (fun d ↦ d.2.1 = tag s), flare_open _ _ _,
        compl_flare_open _ _ (large _ _ (Eventually.of_forall fun _ _ ↦ Ne.symm ht)),
        root_tag _ _ (fun _ h ↦ h), fun h ↦ (Nat.lt_irrefl 0) (longer h)⟩
    | cons d x => exact node_test i d x _ (root_avoid _ _ _ d.1 fun _ he ↦ congrArg Prod.fst he)
  by_cases hl : x.length ≤ (port s y).1.length
  · exact (row_test i s hy (node x) (fun h ↦ hl.not_gt (longer h))).symm
  cases x with
  | nil => simp at hl
  | cons d x =>
    apply node_test
    apply (lift_nonroot hy).mpr
    apply small_avoid (by simp at hl; omega)
    intro _
    exact (eventually_cofinite_ne d.2).mono fun _ h he ↦ h (congrArg Prod.snd he)

private theorem near_near (i : ℤ) (s t : Bool) {x y : Node} (hx : x ≠ [])
    (hl : (port t y).1.length ≤ (port s x).1.length)
    (hne : near s x ≠ near t y) : Sep i (near s x) (near t y) := by
  apply row_test _ _ hx
  by_cases hy : y = []
  · subst y
    exact root_avoid _ _ _ _ fun _ he ↦ he
  apply (lift_nonroot hy).mpr
  apply small_avoid hl
  intro he
  apply Eventually.of_forall
  intro b hb
  have hp := port_parity s hx
  rw [← he, port_parity t hy] at hp
  have hst : s = t := by cases s <;> cases t <;> simp_all
  subst t
  exact hne (congrArg (near s) (port_injective s (Prod.ext he.symm (Eq.symm hb))))

/-- Distinct points visible from an odd layer have disjoint traces there. -/
theorem sep (i : ℤ) {v w : View} (hne : v ≠ w) : Sep i v w := by
  cases v with
  | node x =>
    cases w with
    | node y =>
      rcases le_total y.length x.length with h | h
      · exact nodes i x y h (fun he ↦ hne (he ▸ rfl))
      exact (nodes i y x h (fun he ↦ hne (he ▸ rfl))).symm
    | near t y => exact node_near i t x y
  | near s x =>
    cases w with
    | node y => exact (node_near i s y x).symm
    | near t y =>
      by_cases hx : x = []
      · subst x
        by_cases hy : y = []
        · subst y
          have ht : tag s ≠ 0 := by cases s <;> decide
          have hn : tag s ≠ tag t := by cases s <;> cases t <;> simp_all [tag]
          refine ⟨flare [] (fun d ↦ d.2.1 = tag s), flare_open _ _ _,
            compl_flare_open _ _ (large _ _ (Eventually.of_forall fun _ _ ↦ Ne.symm ht)),
            root_tag _ _ (fun _ h ↦ h), ?_⟩
          apply large
          apply Eventually.of_forall
          intro j a
          apply Eventually.of_forall
          rintro b z hz ⟨d, hd, hs⟩
          have hd' : d.2.1 = tag t := by
            have h := List.suffix_or_suffix_of_suffix hs hz
            cases t <;> simp [start, List.suffix_cons_iff] at h <;> grind
          exact hn (hd.symm.trans hd')
        exact (near_near i t s hy (Nat.zero_le _) (Ne.symm hne)).symm
      by_cases hy : y = []
      · subst y
        exact near_near i s t hx (Nat.zero_le _) hne
      rcases le_total (port t y).1.length (port s x).1.length with hl | hl
      · exact near_near i s t hx hl hne
      exact (near_near i t s hy hl (Ne.symm hne)).symm

end View

end TopologyByExample.Kannan

end

end _Consolidated_007

-- Source: TopologyByExample.Spaces.KannanHausdorff
section _Consolidated_008

/-!
# Separation in the Kannan–Rajagopalan–Hart space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.Kannan

open Space

/-- Recover an actual point from a view on an odd layer. -/
def View.point (i : ℤ) : View → Space
  | .node x => pt i x
  | .near s x => pt (adj i (!s)) x

/-- Put a specified trace on layer i and lift it to the two adjacent layers. -/
def shade (i : ℤ) (A : Set Node) : Set Space := {x | match x with
  | pt j y => (j % 2 = 1 ∧ (j = i → y ∈ A)) ∨
      ∃ s, j = adj i (!s) ∧ y ∈ liftSet j s A
  | _ => False}

theorem shade_open {i : ℤ} {A : Set Node} (hi : i % 2 = 1) (ha : TreeOpen i A) :
    IsOpen (shade i A) := by
  apply open_iff.mpr
  constructor
  · intro j x h
    rcases h with ⟨hj, hx⟩ | ⟨s, hj, hx⟩
    · by_cases he : j = i
      · subst j
        exact (ha x (hx rfl)).mono fun _ hd ↦ Or.inl ⟨hi, fun _ ↦ hd⟩
      exact Eventually.of_forall fun _ ↦ Or.inl ⟨hj, fun e ↦ (he e).elim⟩
    exact (lift_open j s A x hx).mono fun _ hd ↦ Or.inr ⟨s, hj, hd⟩
  · intro j hj x hx h s
    rcases h with ⟨h', _⟩ | ⟨t, ht, h'⟩
    · omega
    have ho : adj j s % 2 = 1 := by unfold adj; split <;> omega
    by_cases he : adj j s = i
    · have hst : s = t := by cases s <;> cases t <;> simp [adj] at ht he ⊢ <;> omega
      subst t
      exact ((lift_nonroot hx).mp h').mono fun b hb y hy ↦ Or.inl ⟨ho, fun _ ↦ hb y hy⟩
    exact Eventually.of_forall fun _ _ _ ↦ Or.inl ⟨ho, fun e ↦ (he e).elim⟩
  · exact False.elim
  · exact False.elim

theorem shade_trace {i : ℤ} {A : Set Node} {x : Node} (h : pt i x ∈ shade i A) : x ∈ A := by
  rcases h with ⟨_, h⟩ | ⟨s, he, _⟩
  · exact h rfl
  cases s <;> simp [adj] at he; omega

private theorem shade_mem {i : ℤ} {A : Set Node} {v : View}
    (hi : i % 2 = 1) (h : View.sees i A v) : View.point i v ∈ shade i A := by
  cases v with
  | node x => exact Or.inl ⟨hi, fun _ ↦ h⟩
  | near s x => exact Or.inr ⟨s, rfl, h⟩

/-- A neighbourhood meeting only finitely many layers. -/
theorem narrow (i : ℤ) (x : Node) :
    ∃ U ∈ 𝓝 (pt i x), ∀ j y, pt j y ∈ U → j = i - 1 ∨ j = i ∨ j = i + 1 := by
  by_cases hi : i % 2 = 0
  · exact ⟨_, (band_open hi).mem_nhds (show i - 1 ≤ i ∧ i ≤ i + 1 by omega),
      fun j _ (h : i - 1 ≤ j ∧ j ≤ i + 1) ↦ by omega⟩
  exact ⟨_, (odd_open (i := i) (by omega)).mem_nhds (mem_range_self x),
    fun j _ h ↦ Or.inr (Or.inl (in_layer.mp h).symm)⟩

private theorem possible {i j : ℤ} {x : Node} (hi : i % 2 = 1)
    (h : pt j x ∈ closure (layer i)) : ∃ v, View.point i v = pt j x := by
  by_cases hj : j % 2 = 1
  · obtain ⟨_, hy, ⟨y, rfl⟩⟩ :=
      mem_closure_iff.mp h _ (odd_open hj) (mem_range_self x)
    rw [in_layer.mp hy]
    exact ⟨.node x, rfl⟩
  obtain ⟨U, hu, hb⟩ := narrow j x
  obtain ⟨_, hy, ⟨y, rfl⟩⟩ := mem_closure_iff_nhds.mp h _ hu
  rcases hb i y hy with he | he | he
  · exact ⟨.near true x, by simp [View.point, adj]; omega⟩
  · omega
  · exact ⟨.near false x, by simp [View.point, adj]; omega⟩

private theorem avoid {i j k : ℤ} {x y : Node} (hi : i % 2 = 1)
    (hne : pt j x ≠ pt k y) : (layer i)ᶜ ∈ 𝓝 (pt j x) ⊓ 𝓝 (pt k y) := by
  by_cases hx : pt j x ∈ closure (layer i)
  · by_cases hy : pt k y ∈ closure (layer i)
    · obtain ⟨v, hv⟩ := possible hi hx
      obtain ⟨w, hw⟩ := possible hi hy
      have hn : v ≠ w := fun e ↦ hne (hv.symm.trans (e ▸ hw))
      obtain ⟨A, ha, hb, h1, h2⟩ := View.sep i hn
      rw [← hv, ← hw]
      refine mem_of_superset (inter_mem
        (mem_inf_of_left ((shade_open hi ha).mem_nhds (shade_mem hi h1)))
        (mem_inf_of_right ((shade_open hi hb).mem_nhds (shade_mem hi h2)))) ?_
      rintro _ ⟨a, b⟩ ⟨z, rfl⟩
      exact shade_trace b (shade_trace a)
    exact mem_inf_of_right (not_not.mp (mt mem_closure_iff_frequently.mpr hy))
  exact mem_inf_of_left (not_not.mp (mt mem_closure_iff_frequently.mpr hx))

theorem odd_meets {U : Set Space} (ho : IsOpen U) (hne : U.Nonempty) :
    ∃ i : ℤ, i % 2 = 1 ∧ ∃ x, pt i x ∈ U := by
  have h : ∃ i x, pt i x ∈ U := by
    obtain ⟨a, ha⟩ := hne
    cases a with
    | pt i x => exact ⟨_, _, ha⟩
    | bot =>
      obtain ⟨i, hi⟩ := ((open_iff.mp ho).lower ha).exists
      exact ⟨i, [], hi []⟩
    | top =>
      obtain ⟨i, hi⟩ := ((open_iff.mp ho).upper ha).exists
      exact ⟨i, [], hi []⟩
  obtain ⟨i, x, hx⟩ := h
  by_cases hi : i % 2 = 1
  · exact ⟨i, hi, x, hx⟩
  obtain ⟨d, hd⟩ := ((open_iff.mp ho).tree i x hx).exists
  obtain ⟨b, hb⟩ := ((open_iff.mp ho).bridge i (by omega) (d :: x) (by simp) hd false).exists
  exact ⟨adj i false, by simp [adj]; omega, _, hb _ (List.suffix_refl _)⟩

private theorem pair {i j : ℤ} {x y : Node} (hne : pt i x ≠ pt j y) :
    Disjoint (𝓝 (pt i x)) (𝓝 (pt j y)) := by
  let F := 𝓝 (pt i x) ⊓ 𝓝 (pt j y)
  have h (k : ℤ) : {z | k % 2 = 1 → z ∉ layer k} ∈ F := by
    by_cases hk : k % 2 = 1
    · exact mem_of_superset (avoid hk hne) fun _ h _ ↦ h
    exact univ_mem' fun _ e ↦ (hk e).elim
  obtain ⟨U, hu, hb⟩ := narrow i x
  have hz := inter_mem (mem_inf_of_left (g := 𝓝 (pt j y)) hu)
    (inter_mem (h (i - 1)) (inter_mem (h i) (h (i + 1))))
  obtain ⟨A, ha, B, hb', he⟩ := mem_inf_iff.mp hz
  rw [disjoint_iff]
  by_contra hn
  have hf : F.NeBot := ⟨hn⟩
  have hs : (interior A ∩ interior B).Nonempty :=
    nonempty_of_mem (show _ ∈ F from inter_mem (mem_inf_of_left (interior_mem_nhds.mpr ha))
      (mem_inf_of_right (interior_mem_nhds.mpr hb')))
  obtain ⟨k, hk, z, hz⟩ := odd_meets (isOpen_interior.inter isOpen_interior) hs
  have hz' : pt k z ∈ A ∩ B := ⟨interior_subset hz.1, interior_subset hz.2⟩
  rw [← he] at hz'
  obtain ⟨hu, hl, hm, hr⟩ := hz'
  rcases hb k z hu with rfl | rfl | rfl
  · exact hl hk (mem_range_self z)
  · exact hm hk (mem_range_self z)
  · exact hr hk (mem_range_self z)

private theorem cut_ends (k : ℤ) (hk : k % 2 = 1) {a b : Space}
    (ha : a ∈ block (· ≤ k) True False) (hb : b ∈ block (k + 2 ≤ ·) False True) :
    Disjoint (𝓝 a) (𝓝 b) := by
  refine Filter.disjoint_iff.mpr ⟨_, (lower_open hk).mem_nhds ha, _,
    (upper_open (by omega)).mem_nhds hb, ?_⟩
  rw [disjoint_left]
  intro x h h'
  cases x with
  | bot => exact h'
  | top => exact h
  | pt j y =>
    change j ≤ k at h
    change k + 2 ≤ j at h'
    omega

private theorem below (i : ℤ) (x : Node) : Disjoint (𝓝 bot) (𝓝 (pt i x)) := by
  apply cut_ends (a := bot) (b := pt i x) (2 * min i 0 - 3) (by omega) trivial
  change 2 * min i 0 - 3 + 2 ≤ i
  omega

private theorem above (i : ℤ) (x : Node) : Disjoint (𝓝 (pt i x)) (𝓝 top) := by
  apply cut_ends (a := pt i x) (b := top) (2 * max i 0 + 1) (by omega) _ trivial
  change i ≤ 2 * max i 0 + 1
  omega

instance : T2Space Space := by
  rw [t2Space_iff_disjoint_nhds]
  intro a b h
  have h' : Disjoint (𝓝 bot) (𝓝 top) := cut_ends 1 (by decide) trivial trivial
  cases a <;> cases b
  · exact (h rfl).elim
  · exact h'
  · exact below _ _
  · exact h'.symm
  · exact (h rfl).elim
  · exact (above _ _).symm
  · exact (below _ _).symm
  · exact above _ _
  · exact pair h

end TopologyByExample.Kannan

end

end _Consolidated_008

-- Source: TopologyByExample.Spaces.KannanConvergence
section _Consolidated_009

/-!
# Local constancy on trees with incomparable ultrafilters

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.Kannan

open Space

/-- Only one child of y lies below a given proper descendant. -/
theorem unique_child {d e : D} {y z : Node} (h : d :: y <:+ z) (k : e :: y <:+ z) :
    d = e := by
  rcases List.suffix_or_suffix_of_suffix h k with h' | h'
  · exact (List.cons.inj (h'.eq_of_length rfl)).1
  exact (List.cons.inj (h'.eq_of_length rfl)).1.symm

/-- Read the first letter beyond a node in its layer. -/
def project (i : ℤ) (y : Node) (p : Space) : D :=
  Classical.epsilon fun d ↦ ∃ z, p = pt i z ∧ d :: y <:+ z

theorem project_eq {i : ℤ} {y z : Node} {d : D} (h : d :: y <:+ z) :
    project i y (pt i z) = d := by
  have hp : ∃ e : D, ∃ w, pt i z = pt i w ∧ e :: y <:+ w := ⟨d, z, rfl, h⟩
  obtain ⟨w, he, hw⟩ := Classical.epsilon_spec hp
  rw [← (pt.inj he).2] at hw
  exact unique_child hw h

/-- On its own layer every tree-open set is the trace of an open set. -/
theorem trace_open (i : ℤ) (A : Set Node) (ha : TreeOpen i A) :
    ∃ U : Set Space, IsOpen U ∧ ∀ x, pt i x ∈ U ↔ x ∈ A := by
  let U : Set Space := {p | match p with
    | pt j x => if j = i then x ∈ A else j % 2 = 1
    | _ => False}
  have hh (j : ℤ) (x : Node) : pt j x ∈ U ↔ if j = i then x ∈ A else j % 2 = 1 := Iff.rfl
  refine ⟨U, open_iff.mpr ⟨?_, ?_, False.elim, False.elim⟩, fun x ↦ by simp [hh]⟩
  · intro j x hx
    by_cases he : j = i
    · subst i
      simpa only [hh, ↓reduceIte] using ha x (by simpa only [hh, ↓reduceIte] using hx)
    exact Eventually.of_forall fun d ↦ by simpa [hh, he] using hx
  intro j hj x _ hx s
  have he : j = i := by
    by_contra hn
    simp [hh, hn, hj] at hx
  apply Eventually.of_forall
  intro b z _
  rw [hh]
  unfold adj
  split <;> split <;> omega

/-- Neighbourhoods in a layer may prescribe any large set of child letters. -/
theorem test_child (i : ℤ) (x : Node) {S : Set D} (hs : S ∈ u i x) :
    ∀ᶠ p in 𝓝 (pt i x), p ∈ layer i → p ≠ pt i x → project i x p ∈ S := by
  let A := insert x (flare x (· ∈ S))
  have ha : TreeOpen i A := by
    rintro y (hy | hy)
    · subst y
      exact (show ∀ᶠ d in (u i x : Filter D), d ∈ S from hs).mono
          fun d hd ↦ Or.inr ⟨d, hd, by rfl⟩
    exact ((flare_open i _ _ y hy)).mono fun _ h ↦ Or.inr h
  obtain ⟨U, ho, hU⟩ := trace_open _ _ ha
  filter_upwards [ho.mem_nhds ((hU x).mpr (mem_insert _ _))] with p hp
  rintro ⟨z, rfl⟩ hn
  rcases (hU _).mp hp with rfl | ⟨d, hd, h⟩
  · exact (hn rfl).elim
  rw [project_eq h]
  exact hd

/-- Along a tree's immediate children the assigned ultrafilter converges. -/
theorem child_tendsto (i : ℤ) (x : Node) :
    Tendsto (fun d ↦ pt i (d :: x)) (u i x : Filter D) (𝓝 (pt i x)) := by
  apply tendsto_nhds.mpr
  exact fun _ ho h ↦ (open_iff.mp ho).tree i x h

/-- A moved point whose nearby children map into the target layer has
ultrafilter-many children with exactly the same image. -/
theorem constant_children {f : Space → Space} (hf : Continuous f)
    {i j : ℤ} {x y : Node} (he : f (pt i x) = pt j y) (hn : pt i x ≠ pt j y)
    (h : ∀ᶠ d in (u i x : Filter D), f (pt i (d :: x)) ∈ layer j) :
    ∀ᶠ d in (u i x : Filter D), f (pt i (d :: x)) = pt j y := by
  by_contra ha
  have hb : ∀ᶠ d in (u i x : Filter D), f (pt i (d :: x)) ≠ pt j y :=
    Ultrafilter.compl_mem_iff_notMem.mpr ha
  apply u_ne hn (fun d ↦ project j y (f (pt i (d :: x))))
  apply Ultrafilter.eq_of_le
  intro S hs
  have ht := (hf.tendsto _).comp (child_tendsto i x)
  rw [he] at ht
  apply Ultrafilter.mem_map.mpr
  filter_upwards [h, hb, ht.eventually (test_child j y hs)] with d hd hd' h'
  exact h' hd hd'

/-- No sequence of letters converges along one of the free ultrafilters. -/
private theorem no_sequence (i : ℤ) (x : Node) (g : ℕ → D)
    (hg : Tendsto g atTop (u i x : Filter D)) : False := by
  have ht : Tendsto (fun n ↦ (g n).1) atTop atTop :=
    tendsto_atTop.2 fun n ↦ (hg.eventually (late i x n)).mono fun _ hn ↦ hn.le
  obtain ⟨φ, hφ, hm⟩ := strictMono_subseq_of_tendsto_atTop ht
  let B := range fun n : ℕ ↦ g (φ (2 * n))
  by_cases hb : B ∈ u i x
  · obtain ⟨n, hn⟩ := eventually_atTop.1 ((hg.comp hφ.tendsto_atTop).eventually
      (show ∀ᶠ a in (u i x : Filter D), a ∈ B from hb))
    obtain ⟨k, hk⟩ := hn (2 * n + 1) (by omega)
    have he : 2 * k = 2 * n + 1 := hm.injective (congrArg Prod.fst hk)
    omega
  obtain ⟨n, hn⟩ := eventually_atTop.1 ((hg.comp hφ.tendsto_atTop).eventually
    (show ∀ᶠ a in (u i x : Filter D), a ∉ B from Ultrafilter.compl_mem_iff_notMem.mpr hb))
  exact hn (2 * n) (by omega) (mem_range_self n)

/-- A sequence avoiding a point cannot converge to it from its own layer. -/
theorem no_layer_limit {i : ℤ} {x : Node} (g : ℕ → Space)
    (hg : Tendsto g atTop (𝓝 (pt i x))) (hs : ∀ n, g n ∈ layer i)
    (hn : ∀ n, g n ≠ pt i x) : False := by
  apply no_sequence i x (project i x ∘ g)
  intro S hS
  exact (hg.eventually (test_child i x hS)).mono fun n h ↦ h (hs n) (hn n)

end TopologyByExample.Kannan

end

end _Consolidated_009

-- Source: TopologyByExample.Spaces.KannanClosure
section _Consolidated_010

/-!
# Propagation between adjacent layers

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.Kannan

open Space

private theorem next {i : ℤ} {A : Set Node} (ha : TreeOpen i A) {x : Node} (hx : x ∈ A) :
    ∃ d, d :: x ∈ A := (ha _ hx).exists

private theorem both_levels {i : ℤ} {A : Set Node} (ha : TreeOpen i A) (h : A.Nonempty)
    (s : Bool) : ∃ y ∈ A, y ≠ [] ∧ y.length % 2 = if s then 0 else 1 := by
  obtain ⟨x, hx⟩ := h
  obtain ⟨d, hd⟩ := next ha hx
  obtain ⟨e, he⟩ := next ha hd
  by_cases hp : (d :: x).length % 2 = if s then 0 else 1
  · exact ⟨_, hd, by simp, hp⟩
  refine ⟨_, he, by simp, ?_⟩
  simp only [List.length_cons] at hp ⊢
  cases s <;> simp at hp ⊢ <;> omega

private theorem many_in_row {i : ℤ} {A : Set Node} (ha : TreeOpen i A)
    {y : Node} (hy : y ∈ A) (m : ℕ) :
    ∃ n > m, {b : Branch | (n, b) :: y ∈ A}.Infinite := by
  by_contra! hn
  have hu := ha y hy
  apply Filter.nonempty_of_mem (inter_mem hu (show {d | d :: y ∉ A} ∈ (u i y : Filter D) from
    u_le i y (mem_bind.mpr ⟨Ioi m, Ioi_mem_atTop _, fun n h ↦
      mem_map.mpr (mem_cofinite.mpr ?_)⟩))) |>.elim
  · exact fun _ h ↦ h.2 h.1
  simpa only [preimage, mem_ofPred_eq, compl_ofPred, not_not] using
    (hn n h).preimage (f := fun a : Aux ↦ ((0 : Fin 3), a))
      (Function.Injective.injOn fun _ _ he ↦ congrArg Prod.snd he)

/-- The closure in either adjacent even layer escapes any one prescribed point. -/
theorem hit_even {i j : ℤ} (hi : i % 2 = 1) (hj : j = i + 1 ∨ j = i - 1)
    {A : Set Node} (ha : TreeOpen i A) (h : A.Nonempty) (t : Space) :
    ∃ x, pt j x ≠ t ∧ pt j x ∈ closure (pt i '' A) := by
  obtain ⟨s, hs⟩ : ∃ s, adj j s = i := by
    rcases hj with rfl | rfl
    · exact ⟨true, by simp [adj]⟩
    exact ⟨false, by simp [adj]⟩
  let bound : Space → ℕ
    | pt _ z => (port s z).2
    | _ => 0
  obtain ⟨y, hy, hn, hp⟩ := both_levels ha h s
  obtain ⟨n, hlt, hI⟩ := many_in_row ha hy (bound t)
  obtain ⟨x, hx, he⟩ := reach s y n hn hp
  refine ⟨x, fun ht ↦ hlt.ne ?_, mem_closure_iff.mpr ?_⟩
  · rw [← ht]
    exact congrArg Prod.snd he
  intro U ho hu
  have hj' : j % 2 = 0 := by omega
  have hf := (open_iff.mp ho).bridge j hj' x hx hu s
  rw [he, hs] at hf
  obtain ⟨b, hb, hb'⟩ := (hI.sdiff (mem_cofinite.mp hf)).nonempty
  exact ⟨_, (not_not.mp hb') _ (List.suffix_refl _), _, hb, rfl⟩

/-- Any neighbourhood at an even node meets both adjacent layers. -/
theorem hit_odd {i j : ℤ} (hi : i % 2 = 0) (hj : j = i + 1 ∨ j = i - 1)
    (x : Node) : pt i x ∈ closure (layer j) := by
  obtain ⟨s, hs⟩ : ∃ s, adj i s = j := by
    rcases hj with rfl | rfl
    · exact ⟨false, rfl⟩
    exact ⟨true, rfl⟩
  apply mem_closure_iff.mpr
  intro U ho hu
  obtain ⟨d, hd⟩ := ((open_iff.mp ho).tree _ _ hu).exists
  obtain ⟨b, hb⟩ := ((open_iff.mp ho).bridge i hi _ (by simp) hd s).exists
  exact ⟨_, hb _ (List.suffix_refl _), in_layer.mpr hs.symm⟩

/-- If an open set hits a layer its closure hits either neighbour. -/
theorem propagate {i j : ℤ} (hj : j = i + 1 ∨ j = i - 1) {U : Set Space} (ho : IsOpen U)
    (h : ∃ x, pt i x ∈ U) : ∃ y, pt j y ∈ closure U := by
  by_cases hi : i % 2 = 1
  · have ha : TreeOpen i (pt i ⁻¹' U) := fun x hx ↦ (open_iff.mp ho).tree _ _ hx
    obtain ⟨x, _, hx⟩ := hit_even hi hj ha h bot
    exact ⟨x, closure_mono (image_preimage_subset _ _) hx⟩
  obtain ⟨x, hx⟩ := h
  obtain ⟨_, hu, y, rfl⟩ := mem_closure_iff.mp (hit_odd (by omega) hj x) U ho hx
  exact ⟨y, subset_closure hu⟩

end TopologyByExample.Kannan

end

end _Consolidated_010

-- Source: TopologyByExample.Spaces.KannanPropagation
section _Consolidated_011

/-!
# Propagation of constant values and moved points

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.Kannan

open Space

variable {f : Space → Space} {i j : ℤ} {t : Space}

/-- A layer contains a nonempty tree-open set on which a map is constant. -/
def Patch (f : Space → Space) (i : ℤ) (t : Space) :=
  ∃ A : Set Node, TreeOpen i A ∧ A.Nonempty ∧ ∀ x ∈ A, f (pt i x) = t

private theorem one_layer (hf : Continuous f) {V : Set Space} (hv : IsOpen V)
    (hsub : ∀ z ∈ V, f z ≠ z) (him : ∀ z, pt i z ∈ V → f (pt i z) ∈ layer j)
    {z : Node} (hz : pt i z ∈ V) : Patch f i (f (pt i z)) := by
  obtain ⟨y, hy⟩ := him z hz
  rw [← hy]
  refine ⟨{w | pt i w ∈ V ∧ f (pt i w) = pt j y}, ?_, ⟨z, hz, hy.symm⟩,
    fun _ hw ↦ hw.2⟩
  rintro w ⟨hw, he⟩
  have hl := (open_iff.mp hv).tree i w hw
  exact hl.and (constant_children hf he (fun e ↦ hsub _ hw (he.trans e.symm))
    (hl.mono fun _ h' ↦ him _ h'))

private theorem even_image {z : Space} (h : ∀ k : ℤ, k % 2 = 1 → z ∉ layer k)
    (hj : j % 2 = 0) (hb : z ∈ block (fun k ↦ j - 1 ≤ k ∧ k ≤ j + 1) False False) :
    z ∈ layer j := by
  cases z with
  | top | bot => exact False.elim hb
  | pt k y =>
    change j - 1 ≤ k ∧ k ≤ j + 1 at hb
    apply in_layer.mpr
    by_contra hl
    exact h k (by omega) (mem_range_self y)

/-- Any open set of moved points in a layer contains a patch of constancy. -/
theorem moved_patch (hf : Continuous f) {V : Set Space} (hv : IsOpen V)
    (hsub : ∀ z ∈ V, f z ≠ z) (h : ∃ x, pt i x ∈ V) :
    ∃ x, pt i x ∈ V ∧ Patch f i (f (pt i x)) := by
  classical
  by_cases hodd : ∃ (z : Node) (k : ℤ), pt i z ∈ V ∧ k % 2 = 1 ∧ f (pt i z) ∈ layer k
  · obtain ⟨z, k, hz, hk, hm⟩ := hodd
    exact ⟨z, hz, one_layer hf (hv.inter ((odd_open hk).preimage hf))
      (fun _ h' ↦ hsub _ h'.1) (j := k) (fun _ h' ↦ h'.2) ⟨hz, hm⟩⟩
  by_cases hfin : ∃ (z : Node) (k : ℤ) (y : Node), pt i z ∈ V ∧ f (pt i z) = pt k y
  · obtain ⟨z, k, y, hz, he⟩ := hfin
    have hk : k % 2 = 0 := by
      by_contra hn
      exact hodd ⟨z, k, hz, by omega, y, he.symm⟩
    refine ⟨z, hz, one_layer hf (hv.inter ((band_open hk).preimage hf))
      (fun _ h' ↦ hsub _ h'.1) (j := k) ?_ ⟨hz, ?_⟩⟩
    · exact fun a ha ↦ even_image (fun l hl hm ↦ hodd ⟨a, l, ha.1, hl, hm⟩) hk ha.2
    rw [mem_preimage, he]
    exact ⟨by omega, by omega⟩
  push Not at hfin
  obtain ⟨x, hx⟩ := h
  have ends (w : Node) (hw : pt i w ∈ V) : f (pt i w) = top ∨ f (pt i w) = bot := by
    cases he : f (pt i w) with
    | pt k y => exact (hfin w k y hw he).elim
    | top => exact .inl rfl
    | bot => exact .inr rfl
  obtain ⟨b, hn, hb⟩ : ∃ b : Space, f (pt i x) ≠ b ∧
      ∀ w, pt i w ∈ V → f (pt i w) ≠ b → f (pt i w) = f (pt i x) := by
    rcases ends x hx with h | h
    · exact ⟨bot, by rw [h]; simp, fun w hw hn ↦ ((ends w hw).resolve_right hn).trans h.symm⟩
    exact ⟨top, by rw [h]; simp, fun w hw hn ↦ ((ends w hw).resolve_left hn).trans h.symm⟩
  let W := V ∩ f ⁻¹' {b}ᶜ
  have hw : IsOpen W := hv.inter (isClosed_singleton.isOpen_compl.preimage hf)
  exact ⟨x, hx, pt i ⁻¹' W, fun _ h' ↦ (open_iff.mp hw).tree _ _ h',
    ⟨x, hx, hn⟩, fun w h' ↦ hb w h'.1 h'.2⟩

/-- The image of a patch closure has the same constant value. -/
theorem Patch.neighbour (hf : Continuous f) (hi : i % 2 = 1)
    (hj : j = i + 1 ∨ j = i - 1) (h : Patch f i t) :
    ∃ x, pt j x ≠ t ∧ f (pt j x) = t := by
  obtain ⟨A, ha, hn, hh⟩ := h
  obtain ⟨x, hx, hc⟩ := hit_even hi hj ha hn t
  refine ⟨_, hx, (closure_minimal ?_ (isClosed_singleton.preimage hf)) hc⟩
  rintro _ ⟨y, hy, rfl⟩
  exact hh y hy

/-- All layers intersect any open set that can propagate from one odd layer
to either even neighbour, provided it intersects at least one layer. -/
theorem all_layers {U : Set Space} (ho : IsOpen U) (h : ∃ x, pt i x ∈ U)
    (step : ∀ k : ℤ, k % 2 = 1 → (∃ x, pt k x ∈ U) → ∀ l : ℤ, l = k + 1 ∨ l = k - 1 →
      ∃ y, pt l y ∈ U) (j : ℤ) : ∃ y, pt j y ∈ U := by
  have aux (k : ℤ) (hk : ∃ x, pt k x ∈ U) (l : ℤ) (hl : l = k + 1 ∨ l = k - 1) :
      ∃ y, pt l y ∈ U := by
    by_cases he : k % 2 = 1
    · exact step k he hk l hl
    obtain ⟨x, hx⟩ := hk
    obtain ⟨_, hy, y, rfl⟩ := mem_closure_iff.mp (hit_odd (by omega) hl x) _ ho hx
    exact ⟨y, hy⟩
  refine Int.inductionOn' j i h ?_ ?_
  · intro k _ ih; exact aux _ ih _ (.inl rfl)
  · intro k _ ih; exact aux _ ih _ (.inr rfl)

theorem ends {U : Set Space} (h : ∀ i : ℤ, ∃ x, pt i x ∈ U) :
    top ∈ closure U ∧ bot ∈ closure U := by
  constructor
  · apply mem_closure_iff.mpr
    intro V hv ht
    obtain ⟨i, hi⟩ := ((open_iff.mp hv).upper ht).exists
    obtain ⟨x, hx⟩ := h i
    exact ⟨_, hi x, hx⟩
  apply mem_closure_iff.mpr
  intro V hv ht
  obtain ⟨i, hi⟩ := ((open_iff.mp hv).lower ht).exists
  obtain ⟨x, hx⟩ := h i
  exact ⟨_, hi x, hx⟩


private theorem ends_moved (hf : Continuous f) {x : Node} (hx : f (pt i x) ≠ pt i x) :
    f top = f (pt i x) ∧ f bot = f (pt i x) := by
  have aux (a : Space) (ha : a = top ∨ a = bot) : f a = f (pt i x) := by
    by_contra hn
    obtain ⟨S, T, hs, ht, hfa, hft, hd⟩ := t2_separation hn
    let V := f ⁻¹' T ∩ {z | f z ≠ z}
    have hv : IsOpen V := (ht.preimage hf).inter (isOpen_ne_fun hf continuous_id)
    have h : ∀ k : ℤ, ∃ y, pt k y ∈ V := by
      refine all_layers hv ⟨x, hft, hx⟩ ?_
      intro k hk hm j hj
      obtain ⟨z, hz, hp⟩ := moved_patch hf hv (fun _ h ↦ h.2) hm
      obtain ⟨w, hw, he⟩ := hp.neighbour hf hk hj
      refine ⟨w, ?_, fun e ↦ hw (e.symm.trans he)⟩
      change f (pt j w) ∈ T
      rw [he]
      exact hz.1
    have hc : a ∈ closure V := ha.elim (fun e ↦ e.symm ▸ (ends h).1)
      (fun e ↦ e.symm ▸ (ends h).2)
    obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp hc _ (hs.preimage hf) hfa
    exact disjoint_left.mp hd hz hz'.1
  exact ⟨aux _ (.inl rfl), aux _ (.inr rfl)⟩

/-- Every continuous self-map is constant or the identity. -/
theorem rigid (f : Space → Space) (hf : Continuous f) :
    f = id ∨ ∃ t, ∀ z, f z = t := by
  by_cases he : f = id
  · exact .inl he
  have hm : {z | f z ≠ z}.Nonempty := by
    by_contra hn
    exact he (funext fun z ↦ by_contra fun hz ↦ hn ⟨z, hz⟩)
  obtain ⟨i, _, x, hx⟩ := odd_meets (isOpen_ne_fun hf continuous_id) hm
  obtain ⟨ht, hb⟩ := ends_moved hf hx
  let t := f (pt i x)
  refine .inr ⟨t, fun z ↦ ?_⟩
  by_contra hn
  let U := f ⁻¹' {t}ᶜ
  have hu : IsOpen U := isClosed_singleton.isOpen_compl.preimage hf
  have fixed : closure U ⊆ {a | f a = a} := by
    refine closure_minimal ?_ (isClosed_eq hf continuous_id)
    rintro (a | a | ⟨k, y⟩) ha
    · exact (ha hb).elim
    · exact (ha ht).elim
    change f (pt k y) = pt k y
    by_contra h
    exact ha ((ends_moved hf h).1.symm.trans ht)
  obtain ⟨k, _, hk⟩ := odd_meets hu ⟨z, hn⟩
  have hall : ∀ j : ℤ, ∃ y, pt j y ∈ U := by
    refine all_layers hu hk ?_
    intro l hl hm j hj
    have ha : TreeOpen l (pt l ⁻¹' U) := fun _ h ↦ (open_iff.mp hu).tree _ _ h
    obtain ⟨w, hw, hc⟩ := hit_even hl hj ha hm t
    have he : f (pt j w) = pt j w := fixed (closure_mono (image_preimage_subset _ _) hc)
    exact ⟨w, fun e ↦ hw (he.symm.trans e)⟩
  have he : f top = top := fixed (ends hall).1
  have he' : f bot = bot := fixed (ends hall).2
  exact Space.noConfusion (he.symm.trans (ht.trans (hb.symm.trans he')))

instance : CountableEndomorphisms Space := by
  let g : Option Space → C(Space, Space)
    | none => ContinuousMap.id _
    | some t => ContinuousMap.const _ t
  have hs : Function.Surjective g := by
    intro f
    rcases rigid f f.continuous with h | ⟨t, h⟩
    · exact ⟨none, ContinuousMap.ext fun x ↦ (congrFun h x).symm⟩
    exact ⟨some t, ContinuousMap.ext fun x ↦ (h x).symm⟩
  exact ⟨hs.countable⟩

theorem infinite_space : ¬Finite Space := fun h ↦ Infinite.not_finite h

end TopologyByExample.Kannan

end

end _Consolidated_011

-- Source: TopologyByExample.Spaces.HyperKannan
section _Consolidated_012

/-!
# A hyperconnected Kannan space

Keep the nonempty open sets containing many entire odd layers, measured
by the product filter of two incomparable ultrafilters. The new topology
has the same continuous self-maps as the original one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.HyperKannan

open Kannan Kannan.Space

/-- The product filter from two distinct roots. -/
def G : Filter (D × D) := (u 0 [] : Filter D) ×ˢ (u 1 [] : Filter D)

instance : G.NeBot := by unfold G; infer_instance

/-- Encode pairs of letters by odd integers. -/
def index (p : D × D) : ℤ := 2 * reindex (D × D) ℤ p + 1

/-- The pair indexing the layer at an odd node, with arbitrary values elsewhere. -/
def read : Kannan.Space → D × D
  | .pt i _ => (reindex (D × D) ℤ).symm ((i - 1) / 2)
  | _ => default

private theorem read_layer {p : D × D} {x : Kannan.Space} (h : x ∈ layer (index p)) :
    read x = p := by
  obtain ⟨y, rfl⟩ := h
  simp [read, index]

private theorem no_map (i : ℤ) (x : Node) (g : D → D × D)
    (hg : Tendsto g (u i x : Filter D) G) : False := by
  by_cases he : pt i x = pt 0 []
  · apply u_ne (show pt i x ≠ pt 1 [] by simp [he]) (Prod.snd ∘ g)
    exact Ultrafilter.eq_of_le (tendsto_snd.comp hg)
  apply u_ne he (Prod.fst ∘ g)
  exact Ultrafilter.eq_of_le (tendsto_fst.comp hg)

/-- The points of the coarser topology. -/
def Space := Kannan.Space

/-- The original point set identified with the new one. -/
def old : Kannan.Space ≃ Space := Equiv.refl _

instance : Nontrivial Space := old.injective.nontrivial
instance : Countable Space := old.surjective.countable

/-- A nonempty open set must contain whole layers on a filter-large set. -/
structure Open (U : Set Space) : Prop where
  /-- Openness in the original topology. -/
  orig : IsOpen (old ⁻¹' U)
  /-- The additional condition on odd layers. -/
  full : U.Nonempty → ∀ᶠ p in G, layer (index p) ⊆ old ⁻¹' U

instance : TopologicalSpace Space where
  IsOpen := Open
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ Eventually.of_forall fun _ ↦ subset_univ _⟩
  isOpen_inter U V hu hv := by
    refine ⟨hu.orig.inter hv.orig, ?_⟩
    rintro ⟨z, hz, hz'⟩
    filter_upwards [hu.full ⟨z, hz⟩, hv.full ⟨z, hz'⟩] with p h h'
    exact subset_inter h h'
  isOpen_sUnion S hs := by
    refine ⟨?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hs _ hu).orig
    rintro ⟨z, U, hu, hz⟩
    exact ((hs _ hu).full ⟨z, hz⟩).mono fun _ h ↦ h.trans (preimage_mono (subset_sUnion_of_mem hu))

private theorem op {U : Set Space} : IsOpen U ↔ Open U := Iff.rfl

/-- All nonempty opens share an odd layer in pairs. -/
theorem hyperconnected : PreirreducibleSpace Space := by
  refine ⟨fun U V hu hv hne hne' ↦ ?_⟩
  obtain ⟨p, hp, hp'⟩ := (((op.mp hu).full (hne.mono inter_subset_right)).and
    ((op.mp hv).full (hne'.mono inter_subset_right))).exists
  exact ⟨old (pt (index p) []), trivial, hp (mem_range_self _), hp' (mem_range_self _)⟩

instance : T1Space Space := by
  constructor
  intro z
  apply isOpen_compl_iff.mp
  refine op.mpr ⟨?_, fun _ ↦ ?_⟩
  · have he : old ⁻¹' {z} = {old.symm z} := by ext; simp [Equiv.eq_symm_apply]
    rw [preimage_compl, he]
    exact isOpen_compl_singleton
  have h : ∀ᶠ p in G, (read (old.symm z)).1.1 < p.1.1 :=
    tendsto_fst.eventually (late 0 [] _)
  filter_upwards [h] with p hp x hx
  intro he
  have e : old x = z := he
  rw [← e, Equiv.symm_apply_apply, read_layer hx] at hp
  exact lt_irrefl _ hp

private def extra (S : Set (D × D)) := ⋃ p ∈ S, layer (index p)

private theorem read_extra {S : Set (D × D)} {x : Kannan.Space}
    (h : x ∈ extra S) : read x ∈ S := by
  obtain ⟨p, hp, hx⟩ := mem_iUnion₂.mp h
  exact (read_layer hx).symm ▸ hp

private theorem enlarge {V : Set Kannan.Space} (hv : IsOpen V) {S : Set (D × D)}
    (hs : S ∈ G) : IsOpen (old.symm ⁻¹' (V ∪ extra S)) := by
  apply op.mpr
  have e : old ⁻¹' (old.symm ⁻¹' (V ∪ extra S)) = V ∪ extra S := by ext; simp
  refine ⟨?_, fun _ ↦ ?_⟩
  · rw [e]
    exact hv.union (isOpen_biUnion fun p _ ↦ odd_open (by unfold index; omega))
  rw [e]
  filter_upwards [hs] with p hp x hx
  exact .inr (mem_iUnion₂.mpr ⟨p, hp, hx⟩)

private theorem test {ι : Type} {l : Filter ι} [l.IsCountablyGenerated]
    {V : Set Kannan.Space} (A : ι → Set Kannan.Space)
    (h : ∀ S ∈ G, ∀ᶠ i in l, A i ⊆ V ∪ extra S) : ∀ᶠ i in l, A i ⊆ V := by
  by_contra hn
  obtain ⟨w, hw, hbad⟩ := exists_seq_forall_of_frequently
    (show ∃ᶠ i in l, ¬ A i ⊆ V from not_eventually.mp hn)
  choose a ha hv using fun n ↦ not_subset.mp (hbad n)
  have ht : Tendsto (fun n ↦ read (a n)) atTop G := by
    intro S hs
    apply mem_map.mpr
    filter_upwards [hw.eventually (h S hs)] with n h'
    exact read_extra ((h' (ha n)).resolve_left (hv n))
  have hrow : Tendsto (fun d : D ↦ d.1) (u 0 [] : Filter D) atTop :=
    tendsto_atTop.2 fun n ↦ (late 0 [] n).mono fun _ h ↦ h.le
  exact no_map 0 [] _ (ht.comp hrow)

private theorem original {f : Space → Space} (hf : Continuous f) :
    Continuous (old.symm ∘ f ∘ old) := by
  apply continuous_def.mpr
  intro V hv
  let g := old.symm ∘ f ∘ old
  have ho (S) (hs : S ∈ G) : Kannan.Admissible (g ⁻¹' (V ∪ extra S)) :=
    Kannan.open_iff.mp (op.mp ((enlarge hv hs).preimage hf)).orig
  apply Kannan.open_iff.mpr
  constructor
  · intro i x hx
    by_contra hn
    have hn' : ∀ᶠ d in (u i x : Filter D), g (pt i (d :: x)) ∉ V :=
      Ultrafilter.compl_mem_iff_notMem.mpr hn
    apply no_map i x (fun d ↦ read (g (pt i (d :: x))))
    intro S hs
    apply mem_map.mpr
    filter_upwards [hn', (ho S hs).tree i x (.inl hx)] with d hd hd'
    exact read_extra (hd'.resolve_left hd)
  · intro i hi x hx hm s
    have : (cofinite : Filter Branch).IsCountablyGenerated := by
      rw [← (reindex Branch ℕ).injective.comap_cofinite_eq, Nat.cofinite_eq_atTop]
      infer_instance
    let A (b : Branch) := (g ∘ pt (adj i s)) '' {y | arm (port s x) b y}
    refine (test (l := cofinite) (V := V) A ?_).mono fun _ h y hy ↦ h (mem_image_of_mem _ hy)
    intro S hs
    filter_upwards [(ho S hs).bridge i hi x hx (.inl hm) s] with b hb
    rintro _ ⟨y, hy, rfl⟩
    exact hb y hy
  · intro hx
    refine (test (l := atBot) (V := V) (fun i ↦ range (g ∘ pt i)) ?_).mono
      fun _ h y ↦ h (mem_range_self y)
    intro S hs
    filter_upwards [(ho S hs).lower (.inl hx)] with i hi
    exact range_subset_iff.mpr hi
  · intro hx
    refine (test (l := atTop) (V := V) (fun i ↦ range (g ∘ pt i)) ?_).mono
      fun _ h y ↦ h (mem_range_self y)
    intro S hs
    filter_upwards [(ho S hs).upper (.inl hx)] with i hi
    exact range_subset_iff.mpr hi

/-- The coarsening introduces no new continuous self-maps. -/
theorem rigid (f : Space → Space) (hf : Continuous f) :
    f = id ∨ ∃ z, ∀ x, f x = z := by
  rcases Kannan.rigid _ (original hf) with he | ⟨t, ht⟩
  · exact .inl (funext fun x ↦ by simpa using congrArg old (congrFun he (old.symm x)))
  exact .inr ⟨old t, fun x ↦ by simpa using congrArg old (ht (old.symm x))⟩

/-- A countable list of maps suffices. -/
theorem countableMaps : CountableEndomorphisms Space := by
  let g : Option Space → C(Space, Space)
    | none => ContinuousMap.id _
    | some t => ContinuousMap.const _ t
  have hs : Function.Surjective g := by
    intro f
    rcases rigid f f.continuous with h | ⟨t, h⟩
    · exact ⟨none, ContinuousMap.ext fun x ↦ (congrFun h x).symm⟩
    exact ⟨some t, ContinuousMap.ext fun x ↦ (h x).symm⟩
  exact ⟨hs.countable⟩

end TopologyByExample.HyperKannan

end

end _Consolidated_012

-- Source: TopologyByExample.Spaces.KannanRamp
section _Consolidated_013

/-!
# A contractible space without a multiplication with homotopy unit

At successive integer heights, collapse all labels to a single one. Sliding
one unit forward gives a map through the real line. Near any proposed
homotopy unit, one of the label coordinates would acquire a strict unit,
which is impossible by rigidity of the Kannan–Rajagopalan–Hart space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Filter
open scoped unitInterval

namespace TopologyByExample
namespace KannanRamp

/-- The space of labels. -/
abbrev Label := ℕ → Kannan.Space

/-- The distinguished label on the central line. -/
def origin : Label := fun _ ↦ Kannan.Space.bot

/-- An integer interval carries a fresh set of labels. -/
structure Space where
  /-- Real coordinate. -/
  height : ℝ
  /-- Label at the current level. -/
  label : Label

instance : Nontrivial Space := ⟨⟨0, origin⟩, ⟨1, origin⟩, by simp⟩

/-- At the top of the interval all labels collapse to the distinguished one. -/
def chart (x : ℤ × Label × I) : Space :=
  ⟨x.1 + (x.2.2 : ℝ), if x.2.2 = 1 then origin else x.2.1⟩

instance : TopologicalSpace Space := .coinduced chart inferInstance

private def frac (r : ℝ) : I :=
  ⟨r - ⌊r⌋, sub_nonneg.mpr (Int.floor_le r), by linarith [Int.lt_floor_add_one r]⟩

private theorem frac_ne (r : ℝ) : frac r ≠ 1 := by
  intro h
  have : r - ⌊r⌋ = 1 := congrArg Subtype.val h
  linarith [Int.lt_floor_add_one r]

private theorem recover (x : Space) :
    chart (⌊x.height⌋, x.label, frac x.height) = x := by
  cases x with
  | mk r d => simp [chart, frac_ne, show (frac r : ℝ) = r - ⌊r⌋ from rfl]

/-- The topology is the quotient topology from the labelled intervals. -/
theorem quotient : IsQuotientMap chart :=
  ⟨⟨rfl⟩, fun x ↦ ⟨_, recover x⟩⟩

/-- The height coordinate is continuous. -/
theorem height : Continuous Space.height := by
  rw [quotient.continuous_iff]
  change Continuous (fun z : ℤ × Label × I ↦ (z.1 : ℝ) + (z.2.2 : ℝ))
  exact ((continuous_of_discreteTopology (f := (Int.cast : ℤ → ℝ))).comp continuous_fst).add
    (continuous_subtypeVal.comp (continuous_snd.comp continuous_snd))

private def line (r : ℝ) : Space := ⟨r, origin⟩

private theorem line_interval (n : ℤ) : ContinuousOn line (Icc (n : ℝ) (n + 1)) := by
  let u : ℝ → I := fun r ↦ projIcc 0 1 zero_le_one (r - (n : ℝ))
  have hu : Continuous u := continuous_projIcc.comp (continuous_id.sub continuous_const)
  apply (quotient.continuous.comp (continuous_const.prodMk
    (continuous_const.prodMk hu)) : Continuous fun r ↦ chart (n, origin, u r)).continuousOn.congr
  rintro r ⟨hr,hr'⟩
  have h : r - (n : ℝ) ∈ Icc (0 : ℝ) 1 := ⟨by linarith, by linarith⟩
  simp [u, projIcc_of_mem zero_le_one h, chart, line]

private theorem line_cont : Continuous line := by
  apply continuous_iff_continuousAt.mpr
  intro r
  have h₁ := line_interval (⌊r⌋ - 1)
  have h₂ := line_interval ⌊r⌋
  apply (h₁.union_of_isClosed h₂ isClosed_Icc isClosed_Icc).continuousAt
  have he : ((⌊r⌋ - 1 : ℤ) : ℝ) = (⌊r⌋ : ℝ) - 1 := by push_cast; rfl
  refine Filter.mem_of_superset (Ioo_mem_nhds
    (show (⌊r⌋ : ℝ) - 1 < r by linarith [Int.floor_le r]) (Int.lt_floor_add_one r)) ?_
  rintro z ⟨hz,hz'⟩
  rcases le_total z (⌊r⌋ : ℝ) with h | h
  · exact Or.inl ⟨by linarith, by linarith⟩
  exact Or.inr ⟨h, hz'.le⟩

private def move (t : I) (x : Space) : Space :=
  ⟨x.height + t, if x.height + t < (⌊x.height⌋ : ℝ) + 1 then x.label else origin⟩

private theorem chart_lt {t : I} (ht : t ≠ 1) : (t : ℝ) < 1 :=
  lt_of_le_of_ne t.property.2 fun he ↦ ht (Subtype.ext he)

private theorem floor_chart (n : ℤ) {t : I} (ht : t ≠ 1) :
    ⌊(n : ℝ) + t⌋ = n :=
  Int.floor_eq_iff.mpr ⟨le_add_of_nonneg_right t.property.1,
    add_lt_add_right (chart_lt ht) _⟩

private theorem move_chart (s : I) (n : ℤ) (d : Label) (t : I) :
    move s (chart (n, d, t)) =
      ⟨(n : ℝ) + ((t : ℝ) + s), if (t : ℝ) + s < 1 then d else origin⟩ := by
  by_cases ht : t = 1
  · subst t
    have h : ¬ (1 : ℝ) + s < 1 := by linarith [s.property.1]
    simp [move, chart, h, add_assoc]
  simp [move, chart, ht, floor_chart n ht, add_assoc]

private theorem move_cont : Continuous (fun p : I × Space ↦ move p.1 p.2) := by
  apply quotient.continuous_lift_prod_right
  let R := I × ℤ × Label × I
  let u : R → ℝ := fun p ↦ (p.2.2.2 : ℝ) + p.1
  have hu : Continuous u :=
    (continuous_subtypeVal.comp (continuous_snd.comp (continuous_snd.comp continuous_snd))).add
      (continuous_subtypeVal.comp continuous_fst)
  apply continuousOn_univ.mp
  rw [show (univ : Set R) = u ⁻¹' Iic 1 ∪ u ⁻¹' Ici 1 from
    (eq_univ_of_forall fun p ↦ le_total (u p) 1).symm]
  apply ContinuousOn.union_of_isClosed _ _ (isClosed_Iic.preimage hu) (isClosed_Ici.preimage hu)
  · let c : R → I := fun p ↦ projIcc 0 1 zero_le_one (u p)
    have hc : Continuous c := continuous_projIcc.comp hu
    let k : R → ℤ × Label × I := fun p ↦ (p.2.1, p.2.2.1, c p)
    have hk : Continuous k := (continuous_fst.comp continuous_snd).prodMk
      ((continuous_fst.comp (continuous_snd.comp continuous_snd)).prodMk hc)
    apply (quotient.continuous.comp hk).continuousOn.congr
    rintro ⟨s,n,d,t⟩ hp
    have h : (t : ℝ) + s ∈ Icc (0 : ℝ) 1 := ⟨add_nonneg t.property.1 s.property.1, hp⟩
    change move s (chart (n,d,t)) = chart (n,d,projIcc 0 1 zero_le_one ((t : ℝ) + s))
    rw [move_chart, projIcc_of_mem zero_le_one h]
    by_cases he : (t : ℝ) + s < 1
    · have hne : (⟨(t : ℝ) + s, h⟩ : I) ≠ 1 := fun h ↦ he.ne (congrArg Subtype.val h)
      simp [chart, hne, he]
    simp [chart, le_antisymm h.2 (not_lt.mp he)]
  · have h : Continuous (fun p : R ↦ line ((p.2.1 : ℝ) + u p)) :=
      line_cont.comp (((continuous_of_discreteTopology (f := (Int.cast : ℤ → ℝ))).comp
        (continuous_fst.comp continuous_snd)).add hu)
    apply h.continuousOn.congr
    rintro ⟨s,n,d,t⟩ hp
    change move s (chart (n,d,t)) = _
    rw [move_chart, ite_eq_right (not_lt.mpr (show (1 : ℝ) ≤ (t : ℝ) + s from hp))]
    rfl


/-- Sliding one level forward and contracting along the central line. -/
theorem contractible : ContractibleSpace Space := by
  let f : C(Space, Space) := ⟨fun x ↦ line (x.height + 1),
    line_cont.comp (height.add continuous_const)⟩
  have h : (ContinuousMap.id Space).Homotopic f := by
    refine ⟨{
      toFun := fun p ↦ move p.1 p.2
      continuous_toFun := move_cont
      map_zero_left := ?_
      map_one_left := ?_ }⟩
    · rintro ⟨r, d⟩
      simp [move, Int.lt_floor_add_one]
    rintro ⟨r, d⟩
    have hr := Int.floor_le r
    simp [move, f, line, hr]
  apply (contractible_iff_id_nullhomotopic Space).mpr
  refine ⟨line 0, h.trans ⟨{
    toFun := fun p ↦ line ((1 - (p.1 : ℝ)) * (p.2.height + 1))
    continuous_toFun := line_cont.comp ((continuous_const.sub
      (continuous_subtypeVal.comp continuous_fst)).mul
      ((height.comp continuous_snd).add continuous_const))
    map_zero_left := fun x ↦ by simp [f]
    map_one_left := fun x ↦ by simp }⟩⟩

private def below (n : ℤ) : Set Space := {x | x.height < (n : ℝ) + 1}

private theorem open_below (n : ℤ) : IsOpen (below n) := isOpen_lt height continuous_const

private def read (n : ℤ) (x : Space) : Label :=
  if ⌊x.height⌋ = n then x.label else origin

private theorem read_cont (n : ℤ) : ContinuousOn (read n) (below n) := by
  rw [quotient.continuousOn_isOpen_iff (open_below n)]
  let A := {x : ℤ × Label × I | x.1 = n}
  have ha : IsClopen A := (isClopen_discrete {n}).preimage continuous_fst
  have h : Continuous (A.piecewise (fun x ↦ x.2.1) (fun _ ↦ origin)) :=
    Continuous.piecewise (by simp [ha.frontier_eq])
      (continuous_fst.comp continuous_snd) continuous_const
  apply h.continuousOn.congr
  rintro ⟨m, d, t⟩ hx
  by_cases ht : t = 1
  · subst t
    have hm : m ≠ n := by
      rintro rfl
      exact lt_irrefl _ (show (m : ℝ) + 1 < m + 1 from hx)
    simp [read, chart, A, hm, Set.piecewise]
  simp [A, read, chart, ht, floor_chart m ht, Set.piecewise]

private def vary (e : Space) (d : Label) : Space := ⟨e.height, d⟩

private theorem vary_cont (e : Space) : Continuous (vary e) := by
  have he : vary e = fun d ↦ chart (⌊e.height⌋, d, frac e.height) :=
    funext fun d ↦ (recover (vary e d)).symm
  rw [he]
  exact quotient.continuous.comp (continuous_const.prodMk
    (continuous_id.prodMk continuous_const))

private theorem free (e : Space) {V : Set Space} (hv : V ∈ 𝓝 e) :
    ∃ i : ℕ, ∀ a : Kannan.Space, vary e (update e.label i a) ∈ V := by
  by_contra! hn
  choose a ha using hn
  have h : Tendsto (fun i : ℕ ↦ update e.label i (a i)) atTop (𝓝 e.label) := by
    apply tendsto_pi_nhds.mpr
    intro j
    apply tendsto_const_nhds.congr'
    filter_upwards [eventually_gt_atTop j] with i hi
    exact (update_of_ne hi.ne _ _).symm
  have hv' : V ∈ 𝓝 (vary e e.label) := hv
  exact (h.eventually ((vary_cont e).continuousAt hv')).exists.elim fun i hi ↦ ha i hi


/-- The separated labels and the height distinguish any two points. -/
instance : T2Space Space := by
  constructor
  intro x y h
  by_cases he : x.height = y.height
  · have hd : x.label ≠ y.label := by
      intro e
      exact h (by cases x; cases y; congr)
    obtain ⟨A, B, ha, hb, hx, hy, hdis⟩ := t2_separation hd
    let n := ⌊x.height⌋
    have ho := open_below n
    have hr := (continuousOn_open_iff ho).mp (read_cont n)
    refine ⟨_, _, hr A ha, hr B hb, ⟨Int.lt_floor_add_one x.height, ?_⟩, ⟨?_, ?_⟩,
      disjoint_left.mpr fun _ hu hv ↦ disjoint_left.mp hdis hu.2 hv.2⟩
    · simpa [n, read] using hx
    · exact (show y.height < (⌊x.height⌋ : ℝ) + 1 by rw [he]; exact Int.lt_floor_add_one _)
    simpa [n, read, he] using hy
  obtain ⟨A, B, ha, hb, hx, hy, hdis⟩ := t2_separation he
  exact ⟨_, _, ha.preimage height, hb.preimage height, hx, hy, hdis.preimage _⟩

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem unit_tube {e : X} {U : Set X} (hu : IsOpen U) (he : e ∈ U)
    {f : C(X, X)} (H : f.HomotopyRel (ContinuousMap.id X) {e}) :
    ∃ V ∈ 𝓝 e, ∀ x ∈ V, ∀ t, H (t, x) ∈ U := by
  have hs : (univ : Set I) ×ˢ {e} ⊆ H ⁻¹' U := by
    rintro ⟨t,x⟩ ⟨_, hx⟩
    have hxe : x = e := hx
    subst x
    have ht : H (t, e) = H (1, e) := (H.prop' t e rfl).trans (H.prop' 1 e rfl).symm
    change H (t, e) ∈ U
    rw [ht, H.apply_one]
    exact he
  obtain ⟨_, V, _, hv, h₁, h₂, h⟩ := generalized_tube_lemma isCompact_univ
    isCompact_singleton (hu.preimage H.continuous) hs
  exact ⟨V, hv.mem_nhds (h₂ rfl), fun x hx t ↦ h ⟨h₁ trivial, hx⟩⟩

private theorem unit_read [TotallyPathDisconnectedSpace Y] {e : X}
    {U : Set X} {r : X → Y} (hr : ContinuousOn r U)
    {f : C(X, X)} (H : f.HomotopyRel (ContinuousMap.id X) {e}) {x : X}
    (hx : ∀ t, H (t, x) ∈ U) : r (f x) = r x := by
  apply TotallyPathDisconnectedSpace.eq_of_joined
  exact ⟨{
    toFun := fun t ↦ r (H (t,x))
    continuous_toFun := hr.comp_continuous
      (H.continuous.comp (continuous_id.prodMk continuous_const)) hx
    source' := congrArg r (H.apply_zero x)
    target' := congrArg r (H.apply_one x) }⟩

/-- Arbitrarily small copies of a totally path disconnected space admitting left inverses
on a fixed neighbourhood of the unit inherit a multiplication with a strict unit. -/
theorem local_unit [TotallyPathDisconnectedSpace Y] (H : HSpace X) {U : Set X}
    (hu : IsOpen U) (he : H.e ∈ U)
    (h : ∀ V ∈ 𝓝 H.e, ∃ (i : C(Y, X)) (r : X → Y), ContinuousOn r U ∧
      LeftInverse r i ∧ H.e ∈ range i ∧ range i ⊆ V) :
    ∃ (u : Y) (m : C(Y × Y, Y)), ∀ y, m (u, y) = y ∧ m (y, u) = y := by
  obtain ⟨A, ha, ht⟩ := unit_tube hu he H.eHmul
  obtain ⟨B, hb, hs⟩ := unit_tube hu he H.hmulE
  have hm : H.hmul ⁻¹' U ∈ 𝓝 (H.e, H.e) :=
    (hu.preimage H.hmul.continuous).mem_nhds
      (show H.hmul (H.e, H.e) ∈ U by rw [H.hmul_e_e]; exact he)
  obtain ⟨L, hl, R, hr, hp⟩ := mem_nhds_prod_iff.mp hm
  obtain ⟨i, r, hrc, hi, ⟨u, hu⟩, hsub⟩ := h _
    (inter_mem (inter_mem ha hb) (inter_mem hl hr))
  let m : Y × Y → Y := fun p ↦ r (H.hmul (i p.1, i p.2))
  have hc : Continuous m := hrc.comp_continuous (H.hmul.continuous.comp
    ((i.continuous.comp continuous_fst).prodMk (i.continuous.comp continuous_snd)))
    (fun p ↦ hp ⟨(hsub (mem_range_self p.1)).2.1, (hsub (mem_range_self p.2)).2.2⟩)
  refine ⟨u, ⟨m, hc⟩, fun y ↦ ?_⟩
  change r (H.hmul (i u, i y)) = y ∧ r (H.hmul (i y, i u)) = y
  rw [hu]
  exact ⟨(unit_read hrc H.eHmul (ht _ (hsub (mem_range_self y)).1.1)).trans (hi y),
    (unit_read hrc H.hmulE (hs _ (hsub (mem_range_self y)).1.2)).trans (hi y)⟩

private theorem forbid (u : Kannan.Space) (m : C(Kannan.Space × Kannan.Space, Kannan.Space))
    (hu : ∀ y, m (u, y) = y ∧ m (y, u) = y) : False := by
  have h : ∃ x y : Kannan.Space, x ≠ u ∧ y ≠ u ∧ x ≠ y := by
    cases u with
    | bot => exact ⟨.top, .pt 0 [], by simp⟩
    | top => exact ⟨.bot, .pt 0 [], by simp⟩
    | pt i p => exact ⟨.bot, .top, by simp⟩
  obtain ⟨x, y, hx, hy, hxy⟩ := h
  have hl : m (x, y) = x := by
    rcases Kannan.rigid _ (m.continuous.comp (continuous_const.prodMk continuous_id) :
        Continuous fun z ↦ m (x,z)) with he | ⟨c, hc⟩
    · exact (hx ((hu x).2.symm.trans (congrFun he u))).elim
    exact (hc y).trans ((hc u).symm.trans (hu x).2)
  rcases Kannan.rigid _ (m.continuous.comp (continuous_id.prodMk continuous_const) :
      Continuous fun z ↦ m (z,y)) with he | ⟨c, hc⟩
  · exact hy ((hu y).1.symm.trans (congrFun he u))
  exact hxy (hl.symm.trans ((hc x).trans ((hc u).symm.trans (hu y).1)))

/-- The label factor admits no multiplication with homotopy unit. -/
theorem label_not_hspace : ¬AdmitsHSpaceStructure Kannan.Space := by
  rintro ⟨⟨H⟩⟩
  apply forbid H.e H.hmul
  intro y
  exact ⟨unit_read continuousOn_id H.eHmul (x := y) (U := univ) (fun _ ↦ trivial),
    unit_read continuousOn_id H.hmulE (x := y) (U := univ) (fun _ ↦ trivial)⟩

/-- No point can be a homotopy unit in the labelled line. -/
theorem not_hspace : ¬AdmitsHSpaceStructure Space := by
  rintro ⟨⟨H⟩⟩
  let n := ⌊H.e.height⌋
  suffices h : ∀ V ∈ 𝓝 H.e, ∃ (i : C(Kannan.Space, Space)) (r : Space → Kannan.Space),
      ContinuousOn r (below n) ∧ LeftInverse r i ∧ H.e ∈ range i ∧ range i ⊆ V by
    obtain ⟨u, m, hu⟩ := local_unit H (open_below n) (Int.lt_floor_add_one H.e.height) h
    exact forbid u m hu
  intro V hv
  obtain ⟨j, hj⟩ := free H.e hv
  let i (a : Kannan.Space) := vary H.e (update H.e.label j a)
  have hi : Continuous i := by
    apply (vary_cont H.e).comp
    apply continuous_pi
    intro k
    by_cases he : k = j
    · subst k
      simp only [update_self]
      exact continuous_id
    simpa [he] using (continuous_const (y := H.e.label k) (X := Kannan.Space))
  refine ⟨⟨i, hi⟩, fun x ↦ read n x j, (continuous_apply _).comp_continuousOn (read_cont n),
    fun a ↦ ?_, ⟨H.e.label j, ?_⟩, range_subset_iff.mpr hj⟩
  · simp [i, vary, read, n]
  simp [i, vary]

end KannanRamp

end TopologyByExample

end

end _Consolidated_013

-- Source: TopologyByExample.Spaces.KuleszaComplete
section _Consolidated_014

/-!
# Completeness of Kulesza's uniformity

For each Cauchy filter choose basic neighbourhoods belonging to the filter, one
at every depth. Their centres eventually agree in each coordinate, since any
limit value in that coordinate can be read off from the following coordinate.
The resulting sequence of ordinals satisfies the coding conditions and is the
limit of the filter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology Order Uniformity

namespace TopologyByExample.OpenProblems.Solutions.Kulesza

private theorem small_subset {m : ℕ} (A : Set KuleszaSpace) (ha : A.Nonempty)
    (h : A ×ˢ A ⊆ entourage (m + 1)) : ∃ z, A ⊆ nbhd m z := by
  by_cases hex : ∃ x ∈ A, ∃ z : KuleszaSpace, x ∈ nbhd (m + 1) z ∧
      ∃ k < m, IsSuccLimit (z.val k)
  · obtain ⟨x, hx, z, hz, k, hk, hl⟩ := hex
    refine ⟨z, fun y hy ↦ ?_⟩
    obtain ⟨w, hw, hyw⟩ := h (show (x, y) ∈ A ×ˢ A from ⟨hx, hy⟩)
    by_cases ht : ∀ i < m, ¬ IsSuccLimit (w.val i)
    · exact nbhd_succ_subset_of_forall_not_isSuccLimit hz hw ht hyw
    push Not at ht
    obtain ⟨i, hi, hl'⟩ := ht
    rw [← nbhd_succ_eq_of_isSuccLimit hz hw hk hi hl hl'] at hyw
    exact nbhd_antitone z m.le_succ hyw
  obtain ⟨x, hx⟩ := ha
  refine ⟨x, fun y hy ↦ ?_⟩
  obtain ⟨w, hw, hyw⟩ := h (show (x, y) ∈ A ×ˢ A from ⟨hx, hy⟩)
  apply mem_nbhd_of_eq (mem_nbhd_self m x)
  intro i hi
  have hn : ¬ IsSuccLimit (w.val i) := fun hl ↦ hex ⟨x, hx, w, hw, i, hi, hl⟩
  exact (eq_of_mem_nbhd hyw (by omega) hn).trans (eq_of_mem_nbhd hw (by omega) hn).symm

private theorem stable (z : ℕ → KuleszaSpace)
    (meet : ∀ m n, (nbhd m (z m) ∩ nbhd n (z n)).Nonempty) (i : ℕ) :
    ∃ a, ∀ᶠ n in atTop, (z n).val i = a := by
  have same {m n j : ℕ} (hm : j < m) (hn : j < n)
      (h₁ : ¬ IsSuccLimit ((z m).val j)) (h₂ : ¬ IsSuccLimit ((z n).val j)) :
      (z m).val j = (z n).val j := by
    obtain ⟨x, hx, hy⟩ := meet m n
    exact (eq_of_mem_nbhd hx hm h₁).symm.trans (eq_of_mem_nbhd hy hn h₂)
  have lim {m n : ℕ} (hm : i + 1 < m) (hn : i + 1 < n)
      (h₁ : IsSuccLimit ((z m).val i)) (h₂ : IsSuccLimit ((z n).val i)) :
      (z m).val i = (z n).val i := by
    have he := same hm hn (not_isSuccLimit_code _ h₁) (not_isSuccLimit_code _ h₂)
    rw [((z m).property.2 i h₁).2.1, ((z n).property.2 i h₂).2.1] at he
    exact succ_injective.iterate i he
  by_cases hex : ∃ m, i + 1 < m ∧ ¬ IsSuccLimit ((z m).val i)
  · obtain ⟨m, hm, h₁⟩ := hex
    refine ⟨(z m).val i, ?_⟩
    by_cases hl : ∃ j, i + 1 < j ∧ IsSuccLimit ((z j).val i)
    · obtain ⟨j, hj, h₂⟩ := hl
      obtain ⟨x, hx, hy⟩ := meet m j
      have hle := ((hy i (by omega)).1 h₂).2
      rw [eq_of_mem_nbhd hx (by omega) h₁] at hle
      obtain ⟨k, hk⟩ := exists_lt_ladder (hle.lt_of_ne fun e ↦ h₁ (e.symm ▸ h₂))
      filter_upwards [eventually_gt_atTop (i + 1), eventually_ge_atTop k] with n hn hkn
      by_cases ht : IsSuccLimit ((z n).val i)
      · obtain ⟨y, hm', hn'⟩ := meet m n
        have ha := ((hn' i (by omega)).1 ht).1
        rw [eq_of_mem_nbhd hm' (by omega) h₁, lim hn hj ht h₂] at ha
        exact (ha.not_ge (hk.le.trans ((ladder_strictMono _).monotone hkn))).elim
      exact same (by omega) (by omega) ht h₁
    push Not at hl
    filter_upwards [eventually_gt_atTop (i + 1)] with n hn
    exact same (by omega) (by omega) (hl n hn) h₁
  push Not at hex
  refine ⟨(z (i + 2)).val i, ?_⟩
  filter_upwards [eventually_gt_atTop (i + 1)] with n hn
  exact lim hn (by omega) (hex n hn) (hex _ (by omega))

private theorem coded (z : ℕ → KuleszaSpace) (a : ℕ → OmegaOne)
    (ha : ∀ i, ∀ᶠ n in atTop, (z n).val i = a i) : a ∈ kSet := by
  constructor
  · obtain ⟨n, hn⟩ := (ha 0).exists
    rw [← hn]
    exact (z n).property.1
  intro k hk
  refine ⟨fun j hj ↦ ?_, ?_, fun i ↦ ?_⟩
  · obtain ⟨n, hn, hn'⟩ := ((ha k).and (ha j)).exists
    exact ((z n).property.2 k (hn.symm ▸ hk)).1 j (hn'.symm ▸ hj)
  · obtain ⟨n, hn, hn'⟩ := ((ha k).and (ha (k + 1))).exists
    rw [← hn, ← hn']
    exact ((z n).property.2 k (hn.symm ▸ hk)).2.1
  · obtain ⟨n, hn, hn'⟩ := ((ha k).and (ha (k + 2 + i))).exists
    rw [← hn']
    exact ((z n).property.2 k (hn.symm ▸ hk)).2.2 i

/-- The compatible countably based uniformity on Kulesza's space is complete. -/
theorem completelyMetrizable : TopologicalSpace.IsCompletelyMetrizableSpace KuleszaSpace := by
  let := uniformSpace
  have : IsCountablyGenerated (𝓤 KuleszaSpace) := hasBasis_entourage.isCountablyGenerated
  have : CompleteSpace KuleszaSpace := by
    constructor
    intro F hf
    obtain ⟨hne, h⟩ := cauchy_iff.mp hf
    have hc (m : ℕ) : ∃ z, nbhd m z ∈ F := by
      obtain ⟨A, ha, hs⟩ := h (entourage (m + 1)) (hasBasis_entourage.mem_of_mem trivial)
      obtain ⟨z, hz⟩ := small_subset A (nonempty_of_mem ha) hs
      exact ⟨z, mem_of_superset ha hz⟩
    choose z hz using hc
    choose a ha using stable z (fun i j ↦ nonempty_of_mem (inter_mem (hz i) (hz j)))
    let x : KuleszaSpace := ⟨a, coded z a ha⟩
    refine ⟨x, (nhds_hasBasis_nbhd x).ge_iff.mpr fun m _ ↦ ?_⟩
    obtain ⟨n, hn, he⟩ := ((eventually_ge_atTop m).and
      ((eventually_all_finset (Finset.range m)).mpr fun i _ ↦ ha i)).exists
    rw [← nbhd_congr (z := z n) (z' := x) fun i hi ↦ he i (Finset.mem_range.mpr hi)]
    exact mem_of_superset (hz n) (nbhd_antitone (z n) hn)
  infer_instance

end TopologyByExample.OpenProblems.Solutions.Kulesza

end

end _Consolidated_014

-- Source: TopologyByExample.Spaces.KuleszaComposition
section _Consolidated_015

/-!
# Discontinuity of composition on Kulesza's space

After an initial segment of zeroes we can interchange zero and a successor
ordinal without affecting the codes for limit ordinals. This gives an orbit
escaping every compact set in every neighbourhood of each of its points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology Order

namespace TopologyByExample.OpenProblems.Solutions.Kulesza

private noncomputable def origin : KuleszaSpace :=
  ⟨fun _ ↦ ⊥, not_isSuccLimit_bot, fun _ hk ↦ (not_isSuccLimit_bot hk).elim⟩

open Classical in
private noncomputable def flip (b : OmegaOne) := Equiv.swap (⊥ : OmegaOne) (succ b)

private theorem continuous_flip (b : OmegaOne) : Continuous (flip b) := by
  classical
  rw [continuous_iff_continuousAt]
  intro y
  by_cases hy : y ∈ ({⊥, succ b} : Set OmegaOne)
  · have ho : IsOpen ({y} : Set OmegaOne) := by
      apply SuccOrder.isOpen_singleton_of_not_isSuccLimit
      rcases hy with rfl | hy
      · exact not_isSuccLimit_bot
      · rw [show y = succ b from hy]
        exact not_isSuccLimit_succ _
    rw [ContinuousAt, (isOpen_singleton_iff_nhds_eq_pure _).mp ho, tendsto_pure_left]
    exact fun _ h ↦ mem_of_mem_nhds h
  · apply continuousAt_id.congr
    filter_upwards [(isClosed_singleton.union isClosed_singleton).isOpen_compl.mem_nhds
      (show y ∈ ({⊥, succ b}ᶜ : Set OmegaOne) from hy)] with z hz
    exact (Equiv.swap_apply_of_ne_of_ne (fun h ↦ hz (Or.inl h)) (fun h ↦ hz (Or.inr h))).symm

private theorem flip_limit (b : OmegaOne) {t : OmegaOne} (ht : IsSuccLimit t) :
    flip b t = t := by
  classical
  apply Equiv.swap_apply_of_ne_of_ne
  · rintro rfl
    exact not_isSuccLimit_bot ht
  · rintro rfl
    exact not_isSuccLimit_succ _ ht

private theorem flip_twice (b t : OmegaOne) : flip b (flip b t) = t :=
  open Classical in DFunLike.congr_fun (Equiv.swap_swap (⊥ : OmegaOne) (succ b)) t

open Classical in
private noncomputable def raw (m : ℕ) (b : OmegaOne) (x : KuleszaSpace) (i : ℕ) :=
  if x ∈ nbhd m origin ∧ i = m then flip b (x.val i) else x.val i

private theorem raw_limit (m : ℕ) (b : OmegaOne) (x : KuleszaSpace) (i : ℕ) :
    IsSuccLimit (raw m b x i) ↔ IsSuccLimit (x.val i) := by
  unfold raw
  split
  · constructor
    · intro h
      rwa [← flip_limit b h, flip_twice] at h
    · intro h
      rwa [flip_limit b h]
  · rfl

private theorem raw_mem (m : ℕ) (b : OmegaOne) (x : KuleszaSpace) : raw m b x ∈ kSet := by
  refine ⟨fun h ↦ x.property.1 ((raw_limit m b x 0).mp h), ?_⟩
  intro k h
  have hk := (raw_limit m b x k).mp h
  have eq (i : ℕ) (hi : k ≤ i) : raw m b x i = x.val i := by
    unfold raw
    split
    · next h =>
        obtain ⟨hx, rfl⟩ := h
        have hmk : i ≤ k := by
          by_contra! hlt
          rw [eq_of_mem_nbhd hx hlt not_isSuccLimit_bot] at hk
          exact not_isSuccLimit_bot hk
        obtain rfl := le_antisymm hi hmk
        exact flip_limit b hk
    · rfl
  obtain ⟨hu, hc, ht⟩ := x.property.2 k hk
  refine ⟨fun j hj ↦ hu j ((raw_limit m b x j).mp hj), ?_, fun i ↦ ?_⟩
  · rwa [eq _ (by omega), eq _ le_rfl]
  · rw [eq _ (by omega)]
    exact ht i

private noncomputable def act (m : ℕ) (b : OmegaOne) (x : KuleszaSpace) : KuleszaSpace :=
  ⟨raw m b x, raw_mem m b x⟩

private theorem act_mem (m : ℕ) (b : OmegaOne) (x : KuleszaSpace) :
    act m b x ∈ nbhd m origin ↔ x ∈ nbhd m origin := by
  have eq (i : ℕ) (hi : i < m) : (act m b x).val i = x.val i := by
    simp [act, raw, hi.ne]
  exact ⟨fun h ↦ mem_nbhd_of_eq h fun i hi ↦ (eq i hi).symm, fun h ↦ mem_nbhd_of_eq h eq⟩

private theorem act_twice (m : ℕ) (b : OmegaOne) : Function.Involutive (act m b) := by
  intro x
  apply Subtype.ext
  funext i
  change raw m b (act m b x) i = x.val i
  unfold raw
  rw [act_mem]
  split <;> rename_i h <;> simp [act, raw, h, flip_twice]

private theorem continuous_act (m : ℕ) (b : OmegaOne) : Continuous (act m b) := by
  apply Continuous.subtype_mk
  apply continuous_pi
  intro i
  rw [continuous_iff_continuousAt]
  intro x
  by_cases h : x ∈ nbhd m origin ∧ i = m
  · apply ((continuous_flip b).comp (continuous_coord i)).continuousAt.congr
    filter_upwards [(isClopen_nbhd m origin).isOpen.mem_nhds h.1] with y hy
    simp [raw, hy, h.2]
  · apply (continuous_coord i).continuousAt.congr
    by_cases hi : i = m
    · filter_upwards [(isClopen_nbhd m origin).isClosed.isOpen_compl.mem_nhds
        (show x ∈ (nbhd m origin)ᶜ from fun hx ↦ h ⟨hx, hi⟩)] with y hy
      simp [raw, show y ∉ nbhd m origin from hy]
    · filter_upwards with y
      simp [raw, hi]

private theorem escape_origin (K V : Set KuleszaSpace) (hK : IsCompact K) (hV : IsOpen V)
    (h : origin ∈ V) : ∃ e : KuleszaSpace ≃ₜ KuleszaSpace, e origin ∈ V ∧ e origin ∉ K := by
  obtain ⟨m, -, hm⟩ := (nhds_hasBasis_nbhd origin).mem_iff.mp (hV.mem_nhds h)
  obtain ⟨b, hb⟩ := (hK.image (continuous_coord m)).bddAbove
  let e : KuleszaSpace ≃ₜ KuleszaSpace :=
    ⟨⟨act m b, act m b, act_twice m b, act_twice m b⟩, continuous_act m b, continuous_act m b⟩
  refine ⟨e, hm ((act_mem m b origin).mpr (mem_nbhd_self m origin)), ?_⟩
  intro hk
  have hy : (e origin).val m ≤ b := hb (mem_image_of_mem _ hk)
  have hh : (e origin).val m = succ b := by
    change raw m b origin m = succ b
    rw [raw, ite_eq_left ⟨mem_nbhd_self m origin, rfl⟩]
    classical
    exact Equiv.swap_apply_left _ _
  rw [hh] at hy
  exact (lt_succ b).not_ge hy

/-- Composition is discontinuous on the compact-open homeomorphism group of Kulesza's space. -/
theorem not_compactOpen : ¬ CompactOpenHomeoGroup KuleszaSpace := by
  have : ZeroDimensionalSpace KuleszaSpace := zeroDimensionalSpace
  apply HomeoGroups.not_compactOpenHomeoGroup_of_escaping_orbit origin
  rintro _ ⟨f, rfl⟩ K V hK hV hz
  obtain ⟨e, he, hn⟩ := escape_origin (f ⁻¹' K) (f ⁻¹' V)
    (f.isCompact_preimage.mpr hK) (hV.preimage f.continuous) hz
  exact ⟨f (e origin), he, hn, e.trans f, rfl⟩

end TopologyByExample.OpenProblems.Solutions.Kulesza

end

end _Consolidated_015

-- Source: TopologyByExample.Spaces.RudinPart01
section _Consolidated_016

/-!
# Rudin's Dowker and related spaces (part 1)

Consolidated module combining the following components:
- `RudinDowker`: The coordinate system and topology of Rudin's Dowker space
- `RudinTopology`: Elementary topology of Rudin's Dowker space
- `RudinCardinalEncoding`: Encoding countably many ambient points in Rudin's space
- `RudinCardinality`: The exact cardinality of Rudin's Dowker space
- `RudinCardinalCases`: Explicit cardinal comparison hypotheses for Rudin's space
- `RudinClosedSequence`: Rudin's decreasing closed sets
- `RudinRealcompactification`: The unrestricted space in Rudin's Section IV
- `RudinRealcompactTopology`: Clopen boxes and the P-space topology on the unrestricted carrier
- `RudinStrata`: Finite strata and coordinate bounds in Rudin's space
- `RudinOrdinalIndex`: Regular ordinal indices for Rudin's transfinite arguments
- `RudinCofinalityTools`: Finite cofinality classes and cofinal coordinate sequences
- `RudinConeChain`: Strict tail chains in Rudin's strata
- `RudinChainLimit`: Limits of strict tail chains

This file was written by Codex (OpenAI's AI model) and Gemini (Google's AI model) working under
the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

/-! ## The coordinate system and topology of Rudin's Dowker space -/

noncomputable section
open Set Topology TopologicalSpace
open scoped Cardinal Ordinal

namespace TopologyByExample.RudinDowker

/-- The closed ordinal interval through the `(n + 1)`st initial ordinal, in `Type`. -/
abbrev Coordinate (n : ℕ) : Type := (Order.succ (Ordinal.omega (n + 1))).ToType

/-- Coordinate functions with their ordinal bounds built into their types. -/
abbrev Ambient : Type := ∀ n : ℕ, Coordinate n

/-- The ordinal represented by a coordinate. -/
def ordinal {n : ℕ} (a : Coordinate n) : Ordinal.{0} := a.toOrd

/-- A coordinate is at most its prescribed initial ordinal. -/
theorem ordinal_le {n : ℕ} (a : Coordinate n) : ordinal a ≤ Ordinal.omega (n + 1) :=
  Order.lt_succ_iff.mp a.toOrd.property

/-- Make a coordinate from an ordinal satisfying its prescribed bound. -/
def coordinate (n : ℕ) (a : Ordinal.{0}) (ha : a ≤ Ordinal.omega (n + 1)) : Coordinate n :=
  Ordinal.ToType.mk ⟨a, Order.lt_succ_iff.mpr ha⟩

@[simp]
theorem ordinal_coordinate (n : ℕ) (a : Ordinal.{0}) (ha : a ≤ Ordinal.omega (n + 1)) :
    ordinal (coordinate n a ha) = a := by
  simp [ordinal, coordinate, Ordinal.ToType.toOrd]

/-- The ordinal representation preserves and reflects strict order. -/
theorem ordinal_lt_ordinal {n : ℕ} {a b : Coordinate n} : ordinal a < ordinal b ↔ a < b :=
  Ordinal.ToType.mk.symm.lt_iff_lt

/-- The ordinal representation preserves and reflects order. -/
theorem ordinal_le_ordinal {n : ℕ} {a b : Coordinate n} : ordinal a ≤ ordinal b ↔ a ≤ b :=
  Ordinal.ToType.mk.symm.le_iff_le

/-- The bottom ambient function. -/
def zero : Ambient := fun n ↦ coordinate n 0 (by exact bot_le)

/-- The top ambient function; it is not a point of Rudin's space. -/
def top : Ambient := fun n ↦ coordinate n (Ordinal.omega (n + 1)) le_rfl

/-- Rudin's original Dowker space, with a finite uniform bound on each point's
coordinate cofinalities. -/
@[ext] structure Space where
  /-- The bounded coordinate function. -/
  coord : Ambient
  /-- All coordinate cofinalities are uncountable and below a single finite aleph. -/
  cofinalities : ∃ i : ℕ, ∀ n : ℕ,
    ℵ₀ < (ordinal (coord n)).cof ∧ (ordinal (coord n)).cof < Cardinal.aleph i

/-- Every coordinate of a point has uncountable cofinality. -/
theorem uncountable_cofinality (x : Space) (n : ℕ) : ℵ₀ < (ordinal (x.coord n)).cof :=
  (x.cofinalities.choose_spec n).1

/-- Every coordinate of a point is strictly positive. -/
theorem zero_lt_coord (x : Space) (n : ℕ) : zero n < x.coord n := by
  rw [← ordinal_lt_ordinal, zero, ordinal_coordinate]
  apply pos_iff_ne_zero.2
  intro h
  have hc := uncountable_cofinality x n
  simp [h] at hc

/-- The basic half-open box with coordinatewise lower and upper bounds. -/
def box (lower upper : Ambient) : Set Space :=
  {x | ∀ n, lower n < x.coord n ∧ x.coord n ≤ upper n}

/-- The family of Rudin's basic half-open boxes. -/
def boxes : Set (Set Space) := {U | ∃ lower upper, U = box lower upper}

instance : TopologicalSpace Space := generateFrom boxes

/-- Basic half-open boxes are open in Rudin's topology. -/
theorem isOpen_box (lower upper : Ambient) : IsOpen (box lower upper) :=
  isOpen_generateFrom_of_mem ⟨lower, upper, rfl⟩

/-- A point lies in the box bounded below by zero and above by itself. -/
theorem mem_box_zero_self (x : Space) : x ∈ box zero x.coord :=
  fun n ↦ ⟨zero_lt_coord x n, le_rfl⟩

/-- The full space is one of the basic boxes. -/
theorem univ_mem_boxes : univ ∈ boxes := by
  refine ⟨zero, top, ?_⟩
  ext x
  simp only [mem_univ, true_iff, box, mem_ofPred_eq]
  intro n
  refine ⟨zero_lt_coord x n, ?_⟩
  rw [← ordinal_le_ordinal, top, ordinal_coordinate]
  exact ordinal_le _

/-- Intersections of basic boxes are again basic boxes. -/
theorem inter_mem_boxes {U V : Set Space} (hU : U ∈ boxes) (hV : V ∈ boxes) :
    U ∩ V ∈ boxes := by
  obtain ⟨l, u, rfl⟩ := hU
  obtain ⟨l', u', rfl⟩ := hV
  refine ⟨fun n ↦ max (l n) (l' n), fun n ↦ min (u n) (u' n), ?_⟩
  ext x
  simp only [box, mem_inter_iff, mem_ofPred_eq, max_lt_iff, le_min_iff]
  constructor
  · rintro ⟨h, h'⟩ n
    exact ⟨⟨(h n).1, (h' n).1⟩, (h n).2, (h' n).2⟩
  · intro h
    exact ⟨fun n ↦ ⟨(h n).1.1, (h n).2.1⟩, fun n ↦ ⟨(h n).1.2, (h n).2.2⟩⟩

/-- Rudin's half-open boxes form a topological basis. -/
theorem basis : IsTopologicalBasis boxes := by
  simpa only [insert_eq_of_mem univ_mem_boxes] using
    isTopologicalBasis_of_subbasis_of_inter (r := boxes) rfl
      (fun _ hU _ hV ↦ inter_mem_boxes hU hV)

/-- Every open neighbourhood contains a basic box with the point as its upper bound. -/
theorem exists_box_self_subset {x : Space} {U : Set Space} (hU : IsOpen U) (hx : x ∈ U) :
    ∃ lower : Ambient, x ∈ box lower x.coord ∧ box lower x.coord ⊆ U := by
  obtain ⟨V, ⟨l, u, rfl⟩, hxV, hVU⟩ := basis.exists_subset_of_mem_open hx hU
  refine ⟨l, fun n ↦ ⟨(hxV n).1, le_rfl⟩, ?_⟩
  intro y hy
  exact hVU (fun n ↦ ⟨(hy n).1, (hy n).2.trans (hxV n).2⟩)

end TopologyByExample.RudinDowker
end

/-! ## Elementary topology of Rudin's Dowker space -/

noncomputable section
open Set Filter Topology TopologicalSpace
open scoped Cardinal Ordinal

namespace TopologyByExample.RudinDowker

/-- Distinct coordinates represent distinct ordinals. -/
theorem ordinal_injective {n : ℕ} : Function.Injective (@ordinal n) := by
  intro a b h
  apply le_antisymm
  · exact ordinal_le_ordinal.1 h.le
  · exact ordinal_le_ordinal.1 h.ge

/-- The constant function with value `ω₁` belongs to Rudin's space. -/
def constantOmegaOne : Space where
  coord n := coordinate n ω₁ (Ordinal.omega_le_omega.2 (by norm_cast; omega))
  cofinalities := by
    refine ⟨2, fun n ↦ ?_⟩
    simp only [ordinal_coordinate, Cardinal.cof_omega_one]
    exact ⟨Cardinal.aleph0_lt_aleph_one, Cardinal.aleph.strictMono (by norm_num)⟩

instance : Nonempty Space := ⟨constantOmegaOne⟩

/-- Every basic half-open box is closed. -/
theorem isClosed_box (lower upper : Ambient) : IsClosed (box lower upper) := by
  classical
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro x hx
  change ¬ (∀ n, lower n < x.coord n ∧ x.coord n ≤ upper n) at hx
  obtain ⟨n, hn⟩ := not_forall.1 hx
  by_cases hlo : lower n < x.coord n
  · have hhi : upper n < x.coord n := lt_of_not_ge (fun h ↦ hn ⟨hlo, h⟩)
    let l : Ambient := Function.update zero n (upper n)
    have hxl : x ∈ box l x.coord := by
      intro k
      by_cases hk : k = n
      · subst k
        simpa [l] using And.intro hhi (le_refl (x.coord n))
      · simpa [l, hk] using And.intro (zero_lt_coord x k) (le_refl (x.coord k))
    apply mem_of_superset ((isOpen_box l x.coord).mem_nhds hxl)
    intro y hy hybox
    have hyl : upper n < y.coord n := by simpa [l] using (hy n).1
    exact (not_lt_of_ge (hybox n).2) hyl
  · apply mem_of_superset ((isOpen_box zero x.coord).mem_nhds (mem_box_zero_self x))
    intro y hy hybox
    exact hlo ((hybox n).1.trans_le (hy n).2)

/-- Rudin's defining boxes are clopen. -/
theorem isClopen_box (lower upper : Ambient) : IsClopen (box lower upper) :=
  ⟨isClosed_box lower upper, isOpen_box lower upper⟩

instance : ZeroDimensionalSpace Space := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  apply basis.of_isOpen_of_subset
  · exact fun U hU ↦ hU.isOpen
  · rintro U ⟨l, u, rfl⟩
    exact isClopen_box l u

/-- A coordinate inequality yields disjoint clopen neighbourhoods. -/
theorem exists_disjoint_nhds_of_coord_lt {x y : Space} {n : ℕ}
    (h : x.coord n < y.coord n) :
    ∃ U V : Set Space, IsOpen U ∧ IsOpen V ∧ x ∈ U ∧ y ∈ V ∧ Disjoint U V := by
  refine ⟨box zero x.coord, (box zero x.coord)ᶜ, isOpen_box _ _,
    (isClosed_box _ _).isOpen_compl, mem_box_zero_self x, ?_, disjoint_compl_right⟩
  intro hy
  exact (not_lt_of_ge (hy n).2) h

instance : T2Space Space where
  t2 x y hxy := by
    have hc : ∃ n, x.coord n ≠ y.coord n := by
      by_contra! h
      exact hxy (Space.ext (funext h))
    obtain ⟨n, hn⟩ := hc
    rcases lt_or_gt_of_ne hn with h | h
    · exact exists_disjoint_nhds_of_coord_lt h
    · obtain ⟨U, V, hUo, hVo, hyU, hxV, hUV⟩ := exists_disjoint_nhds_of_coord_lt h
      exact ⟨V, U, hVo, hUo, hxV, hyU, hUV.symm⟩

/-- Countably many strict coordinate lower bounds have a common strict upper bound
below a point of Rudin's space. -/
theorem exists_upper_bound_below (x : Space) (lower : ℕ → Ambient)
    (h : ∀ i n, lower i n < x.coord n) :
    ∃ l : Ambient, (∀ n, l n < x.coord n) ∧ ∀ i n, lower i n ≤ l n := by
  let s : ℕ → Ordinal := fun n ↦ ⨆ i, ordinal (lower i n)
  have hs : ∀ n, s n < ordinal (x.coord n) := by
    intro n
    exact Ordinal.iSup_lt_of_lt_cof (by simpa using uncountable_cofinality x n)
      (fun i ↦ ordinal_lt_ordinal.2 (h i n))
  let l : Ambient := fun n ↦ coordinate n (s n) ((hs n).le.trans (ordinal_le _))
  refine ⟨l, ?_, ?_⟩
  · intro n
    exact ordinal_lt_ordinal.1 (by simpa [l] using hs n)
  · intro i n
    apply ordinal_le_ordinal.1
    simpa only [l, ordinal_coordinate] using Ordinal.le_iSup (fun i ↦ ordinal (lower i n)) i

/-- Rudin's space is a P-space. -/
instance : PSpace Space where
  isOpen_of_isGδ S hS := by
    classical
    obtain ⟨U, hUo, rfl⟩ := hS.eq_iInter_nat
    rw [isOpen_iff_mem_nhds]
    intro x hx
    choose lower hxlower hsubset using fun i ↦
      exists_box_self_subset (hUo i) (mem_iInter.1 hx i)
    obtain ⟨l, hl, hll⟩ := exists_upper_bound_below x lower (fun i n ↦ (hxlower i n).1)
    apply mem_of_superset ((isOpen_box l x.coord).mem_nhds (fun n ↦ ⟨hl n, le_rfl⟩))
    intro y hy
    exact mem_iInter.2 fun i ↦ hsubset i (fun n ↦ ⟨(hll i n).trans_lt (hy n).1, (hy n).2⟩)

end TopologyByExample.RudinDowker
end

/-! ## Encoding countably many ambient points in Rudin's space -/

noncomputable section
open Set
open scoped Cardinal Ordinal

namespace TopologyByExample.RudinDowker

/-- An injective ordinal encoding with fixed uncountable cofinality. -/
def inflate (a : Ordinal.{0}) : Ordinal.{0} := ω₁ * (a + 1)

/-- The encoding is strictly increasing. -/
theorem inflate_strictMono : StrictMono inflate := by
  intro a b hab
  apply mul_lt_mul_of_pos_left _ (Ordinal.omega_pos 1)
  simpa only [Order.succ_eq_add_one] using (Order.succ_lt_succ hab)

/-- Every encoded ordinal has cofinality `ℵ₁`. -/
theorem cof_inflate (a : Ordinal.{0}) : (inflate a).cof = ℵ₁ := by
  rw [inflate, mul_add, mul_one, Ordinal.cof_add _ (Ordinal.omega_pos _).ne',
    Cardinal.cof_omega_one]

/-- Moving one coordinate upward leaves enough room for the ordinal encoding. -/
theorem inflate_lt_next {m k : ℕ} (hmk : m ≤ k) (a : Coordinate m) :
    inflate (ordinal a) < Ordinal.omega (k + 2) := by
  apply Ordinal.isPrincipal_mul_omega
  · exact Ordinal.omega_strictMono (by norm_cast; omega)
  · apply (Cardinal.isSuccLimit_omega (k + 2)).add_one_lt
    exact (ordinal_le a).trans_lt (Ordinal.omega_strictMono (by norm_cast; omega))

/-- Encode a countable array of bounded coordinates as one point of the space. -/
def encodeAmbientSequence (x : ℕ → Ambient) : Space where
  coord
    | 0 => coordinate 0 ω₁ (by simp)
    | k + 1 => coordinate (k + 1)
        (inflate (ordinal (x (Nat.unpair k).1 (Nat.unpair k).2)))
        (by simpa only [Nat.cast_add, Nat.cast_one, add_assoc, one_add_one_eq_two] using
          (inflate_lt_next (Nat.unpair_right_le k)
            (x (Nat.unpair k).1 (Nat.unpair k).2)).le)
  cofinalities := by
    refine ⟨2, fun n ↦ ?_⟩
    cases n <;> simp only [ordinal_coordinate, Cardinal.cof_omega_one, cof_inflate]
    all_goals exact ⟨Cardinal.aleph0_lt_aleph_one,
      Cardinal.aleph.strictMono (by norm_num)⟩

/-- The diagonal encoding loses no coordinate of any input point. -/
theorem encodeAmbientSequence_injective : Function.Injective encodeAmbientSequence := by
  intro x y h
  funext i m
  apply ordinal_injective
  apply inflate_strictMono.injective
  have he := congrArg (fun z : Space ↦ ordinal (z.coord (Nat.pair i m + 1))) h
  simp only [encodeAmbientSequence, ordinal_coordinate] at he
  rw [Nat.unpair_pair] at he
  exact he

/-- The space is large enough to encode a countable sequence of ambient points. -/
theorem cardinal_ambient_sequence_le : Cardinal.mk (ℕ → Ambient) ≤ Cardinal.mk Space :=
  Cardinal.mk_le_of_injective encodeAmbientSequence_injective

end TopologyByExample.RudinDowker
end

/-! ## The exact cardinality of Rudin's Dowker space -/

noncomputable section
open Set
open scoped Cardinal Ordinal

namespace TopologyByExample.RudinDowker

/-- A bounded coordinate interval has its corresponding infinite cardinality. -/
theorem cardinal_coordinate (n : ℕ) : Cardinal.mk (Coordinate n) = Cardinal.aleph (n + 1) := by
  simp only [Coordinate, Cardinal.mk_toType, Order.succ_eq_add_one, Ordinal.card_add_one,
    Ordinal.card_omega, Cardinal.add_one_eq (Cardinal.aleph0_le_aleph _)]

/-- Evaluation at any coordinate is surjective on the ambient product. -/
theorem ambient_eval_surjective (n : ℕ) : Function.Surjective (fun x : Ambient ↦ x n) := by
  classical
  intro a
  exact ⟨Function.update zero n a, Function.update_self n a zero⟩

/-- The ambient product dominates every finite aleph. -/
theorem aleph_nat_le_cardinal_ambient (n : ℕ) : Cardinal.aleph n ≤ Cardinal.mk Ambient := by
  calc
    Cardinal.aleph n ≤ Cardinal.aleph (n + 1) := Cardinal.aleph.monotone le_self_add
    _ = Cardinal.mk (Coordinate n) := (cardinal_coordinate n).symm
    _ ≤ Cardinal.mk Ambient := Cardinal.mk_le_of_surjective (ambient_eval_surjective n)

/-- The ambient product has cardinality at least `ℵ_ω`. -/
theorem aleph_omega_le_cardinal_ambient : Cardinal.aleph.{0} ω ≤ Cardinal.mk Ambient := by
  rw [Cardinal.aleph_limit Ordinal.isSuccLimit_omega0]
  apply ciSup_le'
  intro a
  obtain ⟨n, hn⟩ := Ordinal.lt_omega0.1 a.property
  simpa only [hn] using aleph_nat_le_cardinal_ambient n

/-- The ambient product is bounded by the countable power of `ℵ_ω`. -/
theorem cardinal_ambient_le : Cardinal.mk Ambient ≤ Cardinal.aleph.{0} ω ^ ℵ₀ := by
  rw [Cardinal.mk_pi]
  calc
    Cardinal.prod (fun n : ℕ ↦ Cardinal.mk (Coordinate n)) ≤
        Cardinal.prod (fun _ : ℕ ↦ Cardinal.aleph.{0} ω) := by
      apply Cardinal.prod_le_prod
      intro n
      rw [cardinal_coordinate]
      exact Cardinal.aleph.monotone (by
        simpa only [Nat.cast_add, Nat.cast_one] using (Ordinal.natCast_lt_omega0 (n + 1)).le)
    _ = Cardinal.aleph.{0} ω ^ ℵ₀ := by simp [Cardinal.prod_const]

/-- Rudin's exact source carrier has cardinality `ℵ_ω ^ ℵ₀`. -/
theorem cardinality : Cardinal.mk Space = Cardinal.aleph.{0} ω ^ ℵ₀ := by
  apply le_antisymm
  · exact (Cardinal.mk_le_of_injective (fun x y h ↦ Space.ext h)).trans cardinal_ambient_le
  · calc
      Cardinal.aleph.{0} ω ^ ℵ₀ ≤ Cardinal.mk Ambient ^ ℵ₀ :=
        Cardinal.power_le_power_right aleph_omega_le_cardinal_ambient
      _ = Cardinal.mk (ℕ → Ambient) := by simp
      _ ≤ Cardinal.mk Space := cardinal_ambient_sequence_le

/-- The space has at least continuum many points. -/
theorem continuum_le_cardinal : Cardinal.continuum.{0} ≤ Cardinal.mk Space := by
  rw [cardinality, Cardinal.continuum]
  exact Cardinal.power_le_power_right
    ((Cardinal.natCast_le_aleph0 (n := 2)).trans (Cardinal.aleph0_le_aleph _))

/-- The space also has at least `ℵ_ω` points. -/
theorem aleph_omega_le_cardinal : Cardinal.aleph.{0} ω ≤ Cardinal.mk Space := by
  rw [cardinality]
  exact Cardinal.self_le_power _ Cardinal.one_le_aleph0

/-- Comparison with a cardinal fixed by countable powers reduces to `ℵ_ω`. -/
theorem cardinal_le_iff {c : Cardinal.{0}} (hc : c ^ ℵ₀ = c) :
    Cardinal.mk Space ≤ c ↔ Cardinal.aleph.{0} ω ≤ c := by
  constructor
  · exact aleph_omega_le_cardinal.trans
  · intro h
    rw [cardinality]
    exact (Cardinal.power_le_power_right h).trans_eq hc

/-- Rudin's space has cardinality continuum exactly when `ℵ_ω ≤ 𝔠`. -/
theorem cardinal_eq_continuum_iff :
    Cardinal.mk Space = Cardinal.continuum.{0} ↔ Cardinal.aleph.{0} ω ≤ Cardinal.continuum.{0} := by
  rw [le_antisymm_iff, and_iff_left continuum_le_cardinal]
  apply cardinal_le_iff
  rw [Cardinal.continuum, ← Cardinal.power_mul, Cardinal.aleph0_mul_aleph0]

/-- The power-set comparison is likewise equivalent to an explicit inequality. -/
theorem cardinal_le_two_power_continuum_iff :
    Cardinal.mk Space ≤ 2 ^ Cardinal.continuum.{0} ↔
      Cardinal.aleph.{0} ω ≤ 2 ^ Cardinal.continuum.{0} := by
  apply cardinal_le_iff
  rw [← Cardinal.power_mul,
    Cardinal.mul_eq_left Cardinal.aleph0_le_continuum Cardinal.aleph0_le_continuum
      Cardinal.aleph0_ne_zero]

end TopologyByExample.RudinDowker
end

/-! ## Explicit cardinal comparison hypotheses for Rudin's space -/

section
open scoped Cardinal Ordinal

namespace TopologyByExample

/-- A lower bound by the continuum also gives a lower bound by its power set. -/
theorem alephOmega_le_power_continuum_of_le_continuum
    (h : Cardinal.aleph.{0} ω ≤ Cardinal.continuum) :
    Cardinal.aleph.{0} ω ≤ 2 ^ Cardinal.continuum :=
  h.trans (Cardinal.cantor _).le

namespace RudinDowker

/-- Under the large-continuum comparison Rudin's space has cardinality continuum. -/
theorem cardinalityContinuum_of_alephOmega_le
    (h : Cardinal.aleph.{0} ω ≤ Cardinal.continuum) : Cardinal.mk Space = Cardinal.continuum :=
  cardinal_eq_continuum_iff.2 h

/-- Failure of that comparison rules out cardinality continuum. -/
theorem not_cardinalityContinuum_of_not_alephOmega_le
    (h : ¬Cardinal.aleph.{0} ω ≤ Cardinal.continuum) : ¬Cardinal.mk Space = Cardinal.continuum :=
  fun he ↦ h (cardinal_eq_continuum_iff.1 he)

/-- The power-set comparison supplies the corresponding upper bound. -/
theorem cardinalityAtMostPowerContinuum_of_alephOmega_le
    (h : Cardinal.aleph.{0} ω ≤ 2 ^ Cardinal.continuum) :
    Cardinal.mk Space ≤ 2 ^ Cardinal.continuum :=
  cardinal_le_two_power_continuum_iff.2 h

/-- Failure of the power-set comparison rules out that upper bound. -/
theorem not_cardinalityAtMostPowerContinuum_of_not_alephOmega_le
    (h : ¬Cardinal.aleph.{0} ω ≤ 2 ^ Cardinal.continuum) :
    ¬Cardinal.mk Space ≤ 2 ^ Cardinal.continuum :=
  fun he ↦ h (cardinal_le_two_power_continuum_iff.1 he)

end RudinDowker
end TopologyByExample
end

/-! ## Rudin's decreasing closed sets -/

noncomputable section
open Set Filter Topology TopologicalSpace
open scoped Cardinal Ordinal

namespace TopologyByExample.RudinDowker

/-- The cofinality of a coordinate is at most the corresponding finite aleph. -/
theorem cof_coordinate_le {n : ℕ} (a : Coordinate n) :
    (ordinal a).cof ≤ Cardinal.aleph (n + 1) := by
  exact (Ordinal.cof_le_card _).trans (by
    simpa only [Ordinal.card_omega] using Ordinal.card_le_card (ordinal_le a))

/-- Changing one coordinate to another value of uncountable cofinality preserves
membership in Rudin's space. -/
def replaceCoordinate (x : Space) (n : ℕ) (a : Coordinate n)
    (ha : ℵ₀ < (ordinal a).cof) : Space where
  coord := Function.update x.coord n a
  cofinalities := by
    classical
    obtain ⟨i, hi⟩ := x.cofinalities
    refine ⟨max i (n + 2), fun k ↦ ?_⟩
    by_cases hk : k = n
    · subst k
      simp only [Function.update_self]
      refine ⟨ha, (cof_coordinate_le a).trans_lt (Cardinal.aleph.strictMono ?_)⟩
      exact_mod_cast (show n + 1 < max i (n + 2) by omega)
    · simp only [Function.update_of_ne hk]
      refine ⟨(hi k).1, (hi k).2.trans_le (Cardinal.aleph.monotone ?_)⟩
      exact_mod_cast le_max_left i (n + 2)

/-- A top coordinate has the successor aleph as its cofinality. -/
theorem cof_top (n : ℕ) : (ordinal (top n)).cof = Cardinal.aleph (n + 1) := by
  simp only [top, ordinal_coordinate, Cardinal.cof_omega_add_one]

/-- Points whose coordinate at some index at least `n` reaches its upper endpoint. -/
def closedTail (n : ℕ) : Set Space := {x | ∃ k, n ≤ k ∧ x.coord k = top k}

/-- Rudin's closed sets decrease with their index. -/
theorem closedTail_antitone : Antitone closedTail := by
  intro n m hnm x hx
  obtain ⟨k, hmk, hk⟩ := hx
  exact ⟨k, hnm.trans hmk, hk⟩

/-- Rudin's tail sets are closed. -/
theorem isClosed_closedTail (n : ℕ) : IsClosed (closedTail n) := by
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro x hx
  apply mem_of_superset ((isOpen_box zero x.coord).mem_nhds (mem_box_zero_self x))
  intro y hy ⟨k, hk, hyk⟩
  apply hx
  refine ⟨k, hk, ?_⟩
  apply le_antisymm
  · apply ordinal_le_ordinal.1
    simpa only [top, ordinal_coordinate] using ordinal_le (x.coord k)
  · simpa only [hyk] using (hy k).2

/-- The finite uniform cofinality bound prevents a point from lying in every tail set. -/
theorem iInter_closedTail : ⋂ n, closedTail n = ∅ := by
  apply eq_empty_of_forall_notMem
  intro x hx
  obtain ⟨i, hi⟩ := x.cofinalities
  obtain ⟨k, hik, hk⟩ := mem_iInter.1 hx i
  have hc := (hi k).2
  rw [hk, cof_top] at hc
  have hle : Cardinal.aleph i ≤ Cardinal.aleph (k + 1) :=
    Cardinal.aleph.monotone (by exact_mod_cast Nat.le_add_right_of_le hik)
  exact hc.not_ge hle

/-- Every member of the decreasing closed sequence is nonempty. -/
theorem closedTail_nonempty (n : ℕ) : (closedTail n).Nonempty := by
  have htop : ℵ₀ < (ordinal (top n)).cof := by
    rw [cof_top]
    exact Cardinal.aleph0_lt_aleph.2 (by positivity)
  refine ⟨replaceCoordinate constantOmegaOne n (top n) htop, n, le_rfl, ?_⟩
  simp only [replaceCoordinate, Function.update_self]

end TopologyByExample.RudinDowker
end

/-! ## The unrestricted space in Rudin's Section IV -/

noncomputable section
open Set Filter Topology TopologicalSpace
open scoped Cardinal Ordinal
open TopologyByExample.RudinDowker

namespace TopologyByExample.RudinRealcompactification

/-- The original bounded coordinate functions with all cofinalities uncountable. -/
@[ext] structure Space where
  /-- The same coordinate function as in Rudin's original construction. -/
  coord : Ambient
  /-- Every coordinate has uncountable cofinality, without a finite uniform bound. -/
  cofinalities : ∀ n : ℕ, ℵ₀ < (ordinal (coord n)).cof

/-- The natural inclusion of the original Dowker space. -/
def inclusion (x : RudinDowker.Space) : Space :=
  ⟨x.coord, RudinDowker.uncountable_cofinality x⟩

/-- The original point is recovered from its coordinates after inclusion. -/
theorem inclusion_injective : Function.Injective inclusion := by
  intro x y h
  exact RudinDowker.Space.ext (congrArg Space.coord h)

instance : Nonempty Space := ⟨inclusion constantOmegaOne⟩

/-- Every coordinate of an unrestricted point is strictly positive. -/
theorem zero_lt_coord (x : Space) (n : ℕ) : zero n < x.coord n := by
  rw [← ordinal_lt_ordinal, zero, ordinal_coordinate]
  apply pos_iff_ne_zero.2
  intro h
  have hc := x.cofinalities n
  simp [h] at hc

/-- A half-open box in the unrestricted space. -/
def box (lower upper : Ambient) : Set Space :=
  {x | ∀ n, lower n < x.coord n ∧ x.coord n ≤ upper n}

/-- The family of all coordinatewise half-open boxes. -/
def boxes : Set (Set Space) := {U | ∃ lower upper, U = box lower upper}

instance : TopologicalSpace Space := generateFrom boxes

/-- Every defining box is open. -/
theorem isOpen_box (lower upper : Ambient) : IsOpen (box lower upper) :=
  isOpen_generateFrom_of_mem ⟨lower, upper, rfl⟩

/-- The zero lower bound and a point itself define a neighbourhood of that point. -/
theorem mem_box_zero_self (x : Space) : x ∈ box zero x.coord :=
  fun n ↦ ⟨zero_lt_coord x n, le_rfl⟩

/-- The full unrestricted space is a defining box. -/
theorem univ_mem_boxes : univ ∈ boxes := by
  refine ⟨zero, top, ?_⟩
  ext x
  simp only [mem_univ, true_iff, box, mem_ofPred_eq]
  intro n
  refine ⟨zero_lt_coord x n, ?_⟩
  rw [← ordinal_le_ordinal, top, ordinal_coordinate]
  exact ordinal_le _

/-- Intersect boxes by taking maxima of lower bounds and minima of upper bounds. -/
theorem inter_mem_boxes {U V : Set Space} (hU : U ∈ boxes) (hV : V ∈ boxes) :
    U ∩ V ∈ boxes := by
  obtain ⟨l, u, rfl⟩ := hU
  obtain ⟨l', u', rfl⟩ := hV
  refine ⟨fun n ↦ max (l n) (l' n), fun n ↦ min (u n) (u' n), ?_⟩
  ext x
  simp only [box, mem_inter_iff, mem_ofPred_eq, max_lt_iff, le_min_iff]
  constructor
  · rintro ⟨h, h'⟩ n
    exact ⟨⟨(h n).1, (h' n).1⟩, (h n).2, (h' n).2⟩
  · intro h
    exact ⟨fun n ↦ ⟨(h n).1.1, (h n).2.1⟩, fun n ↦ ⟨(h n).1.2, (h n).2.2⟩⟩

/-- The defining boxes form a topological basis. -/
theorem basis : IsTopologicalBasis boxes := by
  simpa only [insert_eq_of_mem univ_mem_boxes] using
    isTopologicalBasis_of_subbasis_of_inter (r := boxes) rfl
      (fun _ hU _ hV ↦ inter_mem_boxes hU hV)

/-- An open neighbourhood contains a box with the point as upper endpoint. -/
theorem exists_box_self_subset {x : Space} {U : Set Space} (hU : IsOpen U) (hx : x ∈ U) :
    ∃ lower : Ambient, x ∈ box lower x.coord ∧ box lower x.coord ⊆ U := by
  obtain ⟨V, ⟨l, u, rfl⟩, hxV, hVU⟩ := basis.exists_subset_of_mem_open hx hU
  refine ⟨l, fun n ↦ ⟨(hxV n).1, le_rfl⟩, ?_⟩
  intro y hy
  exact hVU (fun n ↦ ⟨(hy n).1, (hy n).2.trans (hxV n).2⟩)

/-- Taking the preimage of a box recovers exactly the original box. -/
theorem preimage_box (lower upper : Ambient) :
    inclusion ⁻¹' box lower upper = RudinDowker.box lower upper := rfl

/-- The topology on the original space is the induced unrestricted topology. -/
theorem isEmbedding_inclusion : IsEmbedding inclusion := by
  refine ⟨⟨?_⟩, inclusion_injective⟩
  change generateFrom RudinDowker.boxes = (generateFrom boxes).induced inclusion
  rw [induced_generateFrom_eq]
  congr 1
  ext U
  constructor
  · rintro ⟨l, u, rfl⟩
    exact ⟨box l u, ⟨l, u, rfl⟩, rfl⟩
  · rintro ⟨V, ⟨l, u, rfl⟩, rfl⟩
    exact ⟨l, u, rfl⟩

/-- Every nonempty self-bounded box contains a point of the original space. -/
theorem exists_original_in_box (x : Space) (lower : Ambient)
    (h : ∀ n, lower n < x.coord n) : ∃ y : RudinDowker.Space, inclusion y ∈ box lower x.coord := by
  let b : ℕ → Ordinal.{0} := fun n ↦ ordinal (lower n) + ω₁
  have hb (n : ℕ) : b n ≤ ordinal (x.coord n) :=
    add_omegaOne_le_of_uncountable_cofinality (ordinal_lt_ordinal.2 (h n)) (x.cofinalities n)
  let y : RudinDowker.Space := {
    coord := fun n ↦ coordinate n (b n) ((hb n).trans (ordinal_le _))
    cofinalities := by
      refine ⟨2, fun n ↦ ?_⟩
      simp only [ordinal_coordinate, b, Ordinal.cof_add _ (Ordinal.omega_pos _).ne',
        Cardinal.cof_omega_one]
      exact ⟨Cardinal.aleph0_lt_aleph_one, Cardinal.aleph.strictMono (by norm_num)⟩ }
  refine ⟨y, fun n ↦ ⟨?_, ?_⟩⟩
  · apply ordinal_lt_ordinal.1
    change ordinal (lower n) < ordinal (coordinate n (b n) ((hb n).trans (ordinal_le _)))
    rw [ordinal_coordinate]
    exact lt_add_of_pos_right _ (Ordinal.omega_pos _)
  · apply ordinal_le_ordinal.1
    change ordinal (coordinate n (b n) ((hb n).trans (ordinal_le _))) ≤ ordinal (x.coord n)
    simpa only [ordinal_coordinate] using hb n

/-- The original Rudin space is dense in the unrestricted space. -/
theorem denseRange_inclusion : DenseRange inclusion := by
  change Dense (range inclusion)
  rw [dense_iff_inter_open]
  intro U hU hne
  obtain ⟨x, hx⟩ := hne
  obtain ⟨l, hxl, hlU⟩ := exists_box_self_subset hU hx
  obtain ⟨y, hy⟩ := exists_original_in_box x l (fun n ↦ (hxl n).1)
  exact ⟨inclusion y, hlU hy, mem_range_self y⟩

/-- The original inclusion is a dense embedding. -/
theorem isDenseEmbedding_inclusion : IsDenseEmbedding inclusion :=
  ⟨⟨isEmbedding_inclusion.isInducing, denseRange_inclusion⟩, inclusion_injective⟩

end TopologyByExample.RudinRealcompactification
end

/-! ## Clopen boxes and the P-space topology on the unrestricted carrier -/

noncomputable section
open Set Filter Topology TopologicalSpace
open scoped Cardinal Ordinal
open TopologyByExample.RudinDowker

namespace TopologyByExample.RudinRealcompactification

/-- Every basic half-open box is closed. -/
theorem isClosed_box (lower upper : Ambient) : IsClosed (box lower upper) := by
  classical
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro x hx
  change ¬ (∀ n, lower n < x.coord n ∧ x.coord n ≤ upper n) at hx
  obtain ⟨n, hn⟩ := not_forall.1 hx
  by_cases hlo : lower n < x.coord n
  · have hhi : upper n < x.coord n := lt_of_not_ge (fun h ↦ hn ⟨hlo, h⟩)
    let l : Ambient := Function.update zero n (upper n)
    have hxl : x ∈ box l x.coord := by
      intro k
      by_cases hk : k = n
      · subst k
        simpa [l] using And.intro hhi (le_refl (x.coord n))
      · simpa [l, hk] using And.intro (zero_lt_coord x k) (le_refl (x.coord k))
    apply mem_of_superset ((isOpen_box l x.coord).mem_nhds hxl)
    intro y hy hybox
    have hyl : upper n < y.coord n := by simpa [l] using (hy n).1
    exact (not_lt_of_ge (hybox n).2) hyl
  · apply mem_of_superset ((isOpen_box zero x.coord).mem_nhds (mem_box_zero_self x))
    intro y hy hybox
    exact hlo ((hybox n).1.trans_le (hy n).2)

/-- The unrestricted defining boxes are clopen. -/
theorem isClopen_box (lower upper : Ambient) : IsClopen (box lower upper) :=
  ⟨isClosed_box lower upper, isOpen_box lower upper⟩

instance : ZeroDimensionalSpace Space := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  apply basis.of_isOpen_of_subset
  · exact fun U hU ↦ hU.isOpen
  · rintro U ⟨l, u, rfl⟩
    exact isClopen_box l u

/-- A coordinate inequality yields disjoint clopen neighbourhoods. -/
theorem exists_disjoint_nhds_of_coord_lt {x y : Space} {n : ℕ}
    (h : x.coord n < y.coord n) :
    ∃ U V : Set Space, IsOpen U ∧ IsOpen V ∧ x ∈ U ∧ y ∈ V ∧ Disjoint U V := by
  refine ⟨box zero x.coord, (box zero x.coord)ᶜ, isOpen_box _ _,
    (isClosed_box _ _).isOpen_compl, mem_box_zero_self x, ?_, disjoint_compl_right⟩
  intro hy
  exact (not_lt_of_ge (hy n).2) h

instance : T2Space Space where
  t2 x y hxy := by
    have hc : ∃ n, x.coord n ≠ y.coord n := by
      by_contra! h
      exact hxy (Space.ext (funext h))
    obtain ⟨n, hn⟩ := hc
    rcases lt_or_gt_of_ne hn with h | h
    · exact exists_disjoint_nhds_of_coord_lt h
    · obtain ⟨U, V, hUo, hVo, hyU, hxV, hUV⟩ := exists_disjoint_nhds_of_coord_lt h
      exact ⟨V, U, hVo, hUo, hxV, hyU, hUV.symm⟩

/-- Countably many strict coordinate lower bounds have a common strict upper bound
below a point of the unrestricted space. -/
theorem exists_upper_bound_below (x : Space) (lower : ℕ → Ambient)
    (h : ∀ i n, lower i n < x.coord n) :
    ∃ l : Ambient, (∀ n, l n < x.coord n) ∧ ∀ i n, lower i n ≤ l n := by
  let s : ℕ → Ordinal := fun n ↦ ⨆ i, ordinal (lower i n)
  have hs : ∀ n, s n < ordinal (x.coord n) := by
    intro n
    exact Ordinal.iSup_lt_of_lt_cof (by simpa using x.cofinalities n)
      (fun i ↦ ordinal_lt_ordinal.2 (h i n))
  let l : Ambient := fun n ↦ coordinate n (s n) ((hs n).le.trans (ordinal_le _))
  refine ⟨l, ?_, ?_⟩
  · intro n
    exact ordinal_lt_ordinal.1 (by simpa [l] using hs n)
  · intro i n
    apply ordinal_le_ordinal.1
    simpa only [l, ordinal_coordinate] using Ordinal.le_iSup (fun i ↦ ordinal (lower i n)) i

/-- The unrestricted space is a P-space. -/
instance : PSpace Space where
  isOpen_of_isGδ S hS := by
    classical
    obtain ⟨U, hUo, rfl⟩ := hS.eq_iInter_nat
    rw [isOpen_iff_mem_nhds]
    intro x hx
    choose lower hxlower hsubset using fun i ↦
      exists_box_self_subset (hUo i) (mem_iInter.1 hx i)
    obtain ⟨l, hl, hll⟩ := exists_upper_bound_below x lower (fun i n ↦ (hxlower i n).1)
    apply mem_of_superset ((isOpen_box l x.coord).mem_nhds (fun n ↦ ⟨hl n, le_rfl⟩))
    intro y hy
    exact mem_iInter.2 fun i ↦ hsubset i (fun n ↦ ⟨(hll i n).trans_lt (hy n).1, (hy n).2⟩)

/-- Bounding one coordinate defines a clopen subset. -/
theorem isClopen_coordinate_le (k : ℕ) (a : Coordinate k) :
    IsClopen {x : Space | x.coord k ≤ a} := by
  classical
  have he : {x : Space | x.coord k ≤ a} = box zero (Function.update top k a) := by
    ext x
    constructor
    · intro hx j
      change x.coord k ≤ a at hx
      refine ⟨zero_lt_coord x j, ?_⟩
      by_cases hj : j = k
      · subst j
        simpa only [Function.update_self] using hx
      · rw [Function.update_of_ne hj]
        apply ordinal_le_ordinal.1
        simpa only [top, ordinal_coordinate] using ordinal_le (x.coord j)
    · intro hx
      change x.coord k ≤ a
      simpa only [Function.update_self] using (hx k).2
  rw [he]
  exact isClopen_box _ _

end TopologyByExample.RudinRealcompactification
end

/-! ## Finite strata and coordinate bounds in Rudin's space -/

noncomputable section
open Set Filter Topology TopologicalSpace
open scoped Cardinal Ordinal

namespace TopologyByExample.RudinDowker

/-- The first `n` coordinates are at their top endpoints, and all later ones are below them. -/
def stratum (n : ℕ) : Set Space :=
  {x | (∀ k < n, x.coord k = top k) ∧ (∀ k, n ≤ k → x.coord k < top k)}

/-- Coordinatewise strict inequality on a tail. -/
def TailLT (n : ℕ) (x y : Ambient) : Prop := ∀ k, n ≤ k → x k < y k

/-- A small enough family of ordinal bounds on a tail admits a simultaneous
strict upper bound in the corresponding stratum. -/
theorem exists_stratum_above {n : ℕ} (hn : 1 ≤ n) {ι : Type}
    (hι : Cardinal.mk ι < Cardinal.aleph (n + 1))
    (a : ι → ℕ → Ordinal.{0})
    (ha : ∀ i k, n ≤ k → a i k < Ordinal.omega (k + 1)) :
    ∃ x ∈ stratum n, ∀ i k, n ≤ k → a i k < ordinal (x.coord k) := by
  classical
  let b : ℕ → Ordinal := fun k ↦ (⨆ i, a i k) + ω₁
  have hb : ∀ k, n ≤ k → b k < Ordinal.omega (k + 1) := by
    intro k hk
    apply Ordinal.isPrincipal_add_omega
    · apply Ordinal.iSup_lt_of_lt_cof
      · rw [Cardinal.cof_omega_add_one]
        exact hι.trans_le (Cardinal.aleph.monotone (by exact_mod_cast Nat.add_le_add_right hk 1))
      · exact fun i ↦ ha i k hk
    · apply Ordinal.omega_strictMono
      exact_mod_cast (show 1 < k + 1 by omega)
  let f : Ambient := fun k ↦ if hk : k < n then top k
    else coordinate k (b k) ((hb k (Nat.le_of_not_gt hk)).le)
  have hfearly : ∀ k, k < n → f k = top k := by
    intro k hk
    simp only [f, dite_eq_left hk]
  have hflate : ∀ k, n ≤ k → ordinal (f k) = b k := by
    intro k hk
    simp only [f, dite_eq_right (Nat.not_lt.2 hk), ordinal_coordinate]
  have hfc : ∀ k, n ≤ k → (ordinal (f k)).cof = Cardinal.aleph 1 := by
    intro k hk
    rw [hflate k hk]
    dsimp only [b]
    rw [Ordinal.cof_add _ (Ordinal.omega_pos _).ne', Cardinal.cof_omega_one]
  have hpoint : ∃ i : ℕ, ∀ k, ℵ₀ < (ordinal (f k)).cof ∧
      (ordinal (f k)).cof < Cardinal.aleph i := by
    refine ⟨n + 2, fun k ↦ ?_⟩
    by_cases hk : k < n
    · rw [hfearly k hk, cof_top]
      exact ⟨Cardinal.aleph0_lt_aleph.2 (by positivity),
        Cardinal.aleph.strictMono (by exact_mod_cast (show k + 1 < n + 2 by omega))⟩
    · rw [hfc k (Nat.le_of_not_gt hk)]
      exact ⟨Cardinal.aleph0_lt_aleph_one,
        Cardinal.aleph.strictMono (by exact_mod_cast (show 1 < n + 2 by omega))⟩
  refine ⟨⟨f, hpoint⟩, ⟨hfearly, ?_⟩, ?_⟩
  · intro k hk
    apply ordinal_lt_ordinal.1
    simpa only [hflate k hk, top, ordinal_coordinate] using hb k hk
  · intro i k hk
    change a i k < ordinal (f k)
    rw [hflate k hk]
    exact (Ordinal.le_iSup (fun i ↦ a i k) i).trans_lt
      (lt_add_of_pos_right _ (Ordinal.omega_pos _))

/-- Every positive-index stratum is nonempty. -/
theorem stratum_nonempty {n : ℕ} (hn : 1 ≤ n) : (stratum n).Nonempty := by
  obtain ⟨x, hx, -⟩ := exists_stratum_above hn
    (ι := PEmpty) (by simpa using Cardinal.aleph_pos (n + 1))
    (fun i ↦ PEmpty.elim i) (fun i ↦ PEmpty.elim i)
  exact ⟨x, hx⟩

/-- The next stratum is contained in the preceding closed tail. -/
theorem stratum_succ_subset_closedTail (n : ℕ) : stratum (n + 1) ⊆ closedTail n := by
  intro x hx
  exact ⟨n, le_rfl, hx.1 n (Nat.lt_succ_self n)⟩

end TopologyByExample.RudinDowker
end

/-! ## Regular ordinal indices for Rudin's transfinite arguments -/

noncomputable section
open Set Filter Topology TopologicalSpace
open scoped Cardinal Ordinal

namespace TopologyByExample.RudinDowker

/-- A small type of order type `ω_(n+1)`. -/
abbrev Index (n : ℕ) : Type := (Ordinal.omega (n + 1)).ToType

instance (n : ℕ) : Nonempty (Index n) :=
  Ordinal.nonempty_toType_iff.2 (Ordinal.omega_pos _).ne'

instance (n : ℕ) : NoMaxOrder (Index n) := by
  apply Ordinal.isSuccPrelimit_type_lt_iff.1
  simpa only [Ordinal.type_toType] using (Cardinal.isSuccLimit_omega (n + 1)).isSuccPrelimit

/-- The index type has its expected cardinality. -/
theorem cardinal_index (n : ℕ) : Cardinal.mk (Index n) = Cardinal.aleph (n + 1) := by
  simp only [Index, Cardinal.mk_toType, Ordinal.card_omega]

/-- Every proper initial segment of the index type has smaller cardinality. -/
theorem cardinal_initial_lt {n : ℕ} (a : Index n) :
    Cardinal.mk (Iio a) < Cardinal.aleph (n + 1) := by
  rw [← cardinal_index]
  exact Cardinal.mk_Iio_lt a (by simp only [Index, Cardinal.mk_toType,
    Ordinal.card_omega, Cardinal.ord_aleph, Ordinal.type_toType])

instance (a : Index 0) : Countable (Iio a) := by
  apply Cardinal.mk_le_aleph0_iff.1
  apply Cardinal.lt_aleph_one_iff.1
  simpa using cardinal_initial_lt a

/-- The index type is regular. -/
theorem cof_index (n : ℕ) : Order.cof (Index n) = Cardinal.aleph (n + 1) := by
  simp only [Index, Ordinal.cof_toType, Cardinal.cof_omega_add_one]

/-- A strictly increasing ordinal sequence of this length has the same cofinality. -/
theorem cof_iSup_index {n : ℕ} {f : Index n → Ordinal.{0}} (hf : StrictMono f) :
    (⨆ i, f i).cof = Cardinal.aleph (n + 1) := by
  rw [Ordinal.cof_iSup hf, cof_index]

/-- Fewer than `ℵ_(n+1)` chosen indices have a common strict upper bound. -/
theorem exists_index_above {n : ℕ} {ι : Type}
    (hι : Cardinal.mk ι < Cardinal.aleph (n + 1)) (f : ι → Index n) :
    ∃ a : Index n, ∀ i, f i < a := by
  let b : Ordinal := ⨆ i, ((f i).toOrd : Ordinal) + 1
  have hb : b < Ordinal.omega (n + 1) :=
    Ordinal.iSup_add_one_lt_of_lt_cof (by simpa only [Cardinal.cof_omega_add_one] using hι)
      (fun i ↦ (f i).toOrd.property)
  refine ⟨Ordinal.ToType.mk ⟨b, hb⟩, fun i ↦ ?_⟩
  have hi : (f i).toOrd < (⟨b, hb⟩ : Iio (Ordinal.omega (n + 1))) := by
    change ((f i).toOrd : Ordinal) < b
    exact (lt_add_one ((f i).toOrd : Ordinal)).trans_le
      (Ordinal.le_iSup (fun i ↦ ((f i).toOrd : Ordinal) + 1) i)
  simpa only [Ordinal.ToType.toOrd, OrderIso.apply_symm_apply] using
    (Ordinal.ToType.mk (o := Ordinal.omega (n + 1))).strictMono hi

end TopologyByExample.RudinDowker
end

/-! ## Finite cofinality classes and cofinal coordinate sequences -/

noncomputable section
open Set Filter Topology TopologicalSpace
open scoped Cardinal Ordinal

namespace TopologyByExample.RudinDowker

/-- Cardinals above `ℵ₀` and at most a finite successor aleph have a finite aleph index. -/
theorem exists_finite_aleph_index {c : Cardinal.{0}} (hc : ℵ₀ < c) (n : ℕ)
    (hn : c ≤ Cardinal.aleph (n + 1)) :
    ∃ i : ℕ, i ≤ n ∧ c = Cardinal.aleph (i + 1) := by
  induction n with
  | zero =>
    refine ⟨0, le_rfl, hn.antisymm ?_⟩
    simpa using Cardinal.aleph_one_le_iff.2 hc
  | succ n ih =>
    rcases lt_or_eq_of_le hn with hlt | heq
    · have hle : c ≤ Cardinal.aleph (n + 1) := by
        apply Order.lt_succ_iff.1
        simpa only [Cardinal.succ_aleph, Nat.cast_add, Nat.cast_one, add_assoc] using hlt
      obtain ⟨i, hi, hci⟩ := ih hle
      exact ⟨i, Nat.le_succ_of_le hi, hci⟩
    · exact ⟨n + 1, le_rfl, heq⟩

/-- An ordinal with the prescribed cofinality has a small strictly increasing
cofinal sequence, in the strict form used for neighbourhood bounds. -/
theorem exists_cofinal_index_map {n : ℕ} {a : Ordinal.{0}}
    (ha : a.cof = Cardinal.aleph (n + 1)) :
    ∃ f : Index n → Ordinal.{0}, StrictMono f ∧ (∀ i, f i < a) ∧
      ∀ b < a, ∃ i, b < f i := by
  obtain ⟨f, hf⟩ := Ordinal.exists_isFundamentalSeq (o := a)
    (a := Ordinal.omega (n + 1)) (by rw [ha, Cardinal.ord_aleph])
  let g : Index n → Ordinal := fun i ↦ (f i.toOrd).val
  refine ⟨g, ?_, fun i ↦ (f i.toOrd).property, ?_⟩
  · intro i j hij
    exact hf.strictMono (Ordinal.ToType.mk.symm.strictMono hij)
  · intro b hb
    have hlim : Order.IsSuccLimit a := Ordinal.one_lt_cof_iff.1 (by
      rw [ha]
      exact Cardinal.one_lt_aleph0.trans_le (Cardinal.aleph0_le_aleph _))
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := hf.isCofinal_range ⟨b + 1, hlim.add_one_lt hb⟩
    refine ⟨Ordinal.ToType.mk i, ?_⟩
    have hlt : b < (f i).val := (lt_add_one b).trans_le hi
    simpa only [g, Ordinal.ToType.toOrd, OrderIso.symm_apply_apply] using hlt

end TopologyByExample.RudinDowker
end

/-! ## Strict tail chains in Rudin's strata -/

noncomputable section
open Set Filter Topology TopologicalSpace
open scoped Cardinal Ordinal

namespace TopologyByExample.RudinDowker

/-- Tail strict inequality is transitive. -/
theorem TailLT.trans {n : ℕ} {a b c : Ambient} (h : TailLT n a b) (h' : TailLT n b c) :
    TailLT n a c := fun k hk ↦ (h k hk).trans (h' k hk)

/-- A set meeting every strict tail cone contains a chain of the regular length
associated with that stratum, above a prescribed lower bound. -/
theorem exists_strict_tail_chain {n : ℕ} (hn : 1 ≤ n) {S : Set Space}
    (hS : S ⊆ stratum n)
    (hcofinal : ∀ g ∈ stratum n, ∃ x ∈ S, TailLT n g.coord x.coord)
    (lower : Ambient) (hlower : ∀ k, n ≤ k → lower k < top k) :
    ∃ c : Index n → S,
      (∀ a, TailLT n lower (c a).val.coord) ∧
      (∀ a b, a < b → TailLT n (c a).val.coord (c b).val.coord) := by
  classical
  have stage (a : Index n) (prev : ∀ b, b < a → S) :
      ∃ x : S, TailLT n lower x.val.coord ∧
        ∀ b (hb : b < a), TailLT n (prev b hb).val.coord x.val.coord := by
    let bounds : Option (Iio a) → ℕ → Ordinal := fun i k ↦
      match i with
      | none => ordinal (lower k)
      | some b => ordinal ((prev b.val b.property).val.coord k)
    have hsize : Cardinal.mk (Option (Iio a)) < Cardinal.aleph (n + 1) := by
      rw [Cardinal.mk_option]
      exact Cardinal.add_one_lt_of_lt (Cardinal.aleph0_le_aleph _) (cardinal_initial_lt a)
    have hbounds : ∀ i k, n ≤ k → bounds i k < Ordinal.omega (k + 1) := by
      intro i k hk
      cases i with
      | none => simpa only [bounds, top, ordinal_coordinate] using
          ordinal_lt_ordinal.2 (hlower k hk)
      | some b => simpa only [bounds, top, ordinal_coordinate] using
          ordinal_lt_ordinal.2 ((hS (prev b.val b.property).property).2 k hk)
    obtain ⟨g, hg, hgb⟩ := exists_stratum_above hn hsize bounds hbounds
    obtain ⟨x, hx, hgx⟩ := hcofinal g hg
    refine ⟨⟨x, hx⟩, ?_, ?_⟩
    · intro k hk
      exact (ordinal_lt_ordinal.1 (hgb none k hk)).trans (hgx k hk)
    · intro b hb k hk
      exact (ordinal_lt_ordinal.1 (hgb (some ⟨b, hb⟩) k hk)).trans (hgx k hk)
  let c : Index n → S := wellFounded_lt.fix fun a prev ↦ (stage a prev).choose
  have hc (a : Index n) :
      TailLT n lower (c a).val.coord ∧
        ∀ b, b < a → TailLT n (c b).val.coord (c a).val.coord := by
    have he : c a = (stage a (fun b _ ↦ c b)).choose := by
      dsimp only [c]
      rw [WellFounded.fix_eq]
    rw [he]
    exact (stage a (fun b _ ↦ c b)).choose_spec
  exact ⟨c, fun a ↦ (hc a).1, fun a b hab ↦ (hc b).2 a hab⟩

end TopologyByExample.RudinDowker
end

/-! ## Limits of strict tail chains -/

noncomputable section
open Set Filter Topology TopologicalSpace
open scoped Cardinal Ordinal

namespace TopologyByExample.RudinDowker

/-- A strict tail chain of regular length has a supremum in the next stratum,
and that supremum belongs to the closure of the chain. -/
theorem exists_strict_tail_chain_limit {n : ℕ} (c : Index n → Space)
    (hc : ∀ a, c a ∈ stratum n)
    (hstrict : ∀ a b, a < b → TailLT n (c a).coord (c b).coord) :
    ∃ x ∈ stratum (n + 1),
      (∀ k, ordinal (x.coord k) = ⨆ a, ordinal ((c a).coord k)) ∧
      x ∈ closure (range c) := by
  classical
  let s : ℕ → Ordinal.{0} := fun k ↦ ⨆ a, ordinal ((c a).coord k)
  have hsle (k : ℕ) : s k ≤ Ordinal.omega (k + 1) :=
    Ordinal.iSup_le fun a ↦ ordinal_le _
  have hsearly (k : ℕ) (hk : k < n) : s k = Ordinal.omega (k + 1) := by
    simp only [s, fun a ↦ (hc a).1 k hk, top, ordinal_coordinate, ciSup_const]
  have hscof (k : ℕ) (hk : n ≤ k) : (s k).cof = Cardinal.aleph (n + 1) := by
    apply cof_iSup_index
    intro a b hab
    exact ordinal_lt_ordinal.2 (hstrict a b hab k hk)
  have hsindex : s n = Ordinal.omega (n + 1) := by
    apply (hsle n).eq_of_not_lt
    intro hlt
    have hcard : (s n).card < Cardinal.aleph (n + 1) :=
      Cardinal.lt_ord.1 (by simpa only [Cardinal.ord_aleph] using hlt)
    exact hcard.not_ge (by rw [← hscof n le_rfl]; exact Ordinal.cof_le_card _)
  have hslate (k : ℕ) (hk : n + 1 ≤ k) : s k < Ordinal.omega (k + 1) := by
    apply Ordinal.iSup_lt_of_lt_cof
    · rw [cardinal_index, Cardinal.cof_omega_add_one]
      exact Cardinal.aleph.strictMono (by exact_mod_cast (show n + 1 < k + 1 by omega))
    · intro a
      simpa only [top, ordinal_coordinate] using
        ordinal_lt_ordinal.2 ((hc a).2 k (by omega))
  let f : Ambient := fun k ↦ coordinate k (s k) (hsle k)
  have hfc : ∃ i : ℕ, ∀ k, ℵ₀ < (ordinal (f k)).cof ∧
      (ordinal (f k)).cof < Cardinal.aleph i := by
    refine ⟨n + 2, fun k ↦ ?_⟩
    simp only [f, ordinal_coordinate]
    by_cases hk : k < n
    · rw [hsearly k hk, Cardinal.cof_omega_add_one]
      exact ⟨Cardinal.aleph0_lt_aleph.2 (by positivity),
        Cardinal.aleph.strictMono (by exact_mod_cast (show k + 1 < n + 2 by omega))⟩
    · rw [hscof k (Nat.le_of_not_gt hk)]
      exact ⟨Cardinal.aleph0_lt_aleph.2 (by positivity),
        Cardinal.aleph.strictMono (by exact_mod_cast (show n + 1 < n + 2 by omega))⟩
  let x : Space := ⟨f, hfc⟩
  have hxord (k : ℕ) : ordinal (x.coord k) = s k := ordinal_coordinate k (s k) (hsle k)
  refine ⟨x, ⟨?_, ?_⟩, hxord, ?_⟩
  · intro k hk
    apply ordinal_injective
    rw [hxord, top, ordinal_coordinate]
    rcases lt_or_eq_of_le (Nat.le_of_lt_succ hk) with hkn | rfl
    · exact hsearly k hkn
    · exact hsindex
  · intro k hk
    apply ordinal_lt_ordinal.1
    simpa only [hxord, top, ordinal_coordinate] using hslate k hk
  · rw [mem_closure_iff]
    intro U hUo hxU
    obtain ⟨l, hxl, hlU⟩ := exists_box_self_subset hUo hxU
    have hl : ∀ k, ∃ a, ordinal (l k) < ordinal ((c a).coord k) := by
      intro k
      apply Ordinal.lt_iSup_iff.1
      change ordinal (l k) < s k
      rw [← hxord k]
      exact ordinal_lt_ordinal.2 (hxl k).1
    choose a ha using hl
    have hcount : Cardinal.mk ℕ < Cardinal.aleph (n + 1) := by
      simp
    obtain ⟨b, hb⟩ := exists_index_above hcount a
    refine ⟨c b, hlU (fun k ↦ ⟨?_, ?_⟩), mem_range_self b⟩
    · by_cases hk : k < n
      · have he : (c (a k)).coord k = (c b).coord k :=
          ((hc (a k)).1 k hk).trans ((hc b).1 k hk).symm
        exact he ▸ ordinal_lt_ordinal.1 (ha k)
      · exact (ordinal_lt_ordinal.1 (ha k)).trans
          (hstrict (a k) b (hb k) k (Nat.le_of_not_gt hk))
    · apply ordinal_le_ordinal.1
      rw [hxord]
      exact Ordinal.le_iSup (fun a ↦ ordinal ((c a).coord k)) b

end TopologyByExample.RudinDowker
end

end

end _Consolidated_016
