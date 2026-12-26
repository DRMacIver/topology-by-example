/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionTight.OneStep
public import TopologyByExample.Forcing.RandomSouslin.MeasureRep
import TopologyByExample.Forcing.PartitionTight.Reorder
import TopologyByExample.Forcing.PartitionTight.TotallyProper
import TopologyByExample.Forcing.PPoint.LimitPairs
import TopologyByExample.Forcing.ProperModels.TraceReflect
import all TopologyByExample.Forcing.PartitionTight.Forced
import all TopologyByExample.Forcing.PartitionTight.Fusion
import TopologyByExample.Forcing.Examples.OCADefs

/-!
# Posets of sets of positive measure preserve that positive trees meet a line

Let the conditions of a ccc poset be represented by sets of positive measure. If the relation
`a < b μ(c)` between numbers `a`, `b` and conditions `c` belongs to the submodels considered, then
the poset has the one-step preservation property for lines.

Such a poset need not have a fusion, and the proof is different from the one for posets with
fusion. For a table `T` consider the nodes `z` such that below some condition `c` of measure greater
than a fixed number `δ` it is dense to have a node of the tree whose labels are parts of the labels
of `z`. If a set of conditions is dense below `c`, then finitely many of its members are predense
below some `c' ≤ c` which also has measure greater than `δ`. As finitely many labels are parts of
one label, the nodes `z` form a positive tree in the submodel, which meets the line. So there are
such nodes `z` of any length on the line. If below each condition some condition were incompatible
with all long nodes, then finitely many such conditions would cover everything up to a set of
measure `δ`, in contradiction with the choice of `c` for a long node.

* `MeasureRep.exists_finite_predense`: the finite covering.
* `MeasureRep.exists_forall_dense`: the limit.
* `preservesLines_of_measureRep`: the theorem.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u v

namespace TopologyByExample.Forcing

open TransitiveModel MeasureTheory PartitionTight PPointLimit CreatureQSet PartitionForcing
open ProperIteration (prod_mem_submodel)

namespace MeasureRep

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V} (m : MeasureRep.{u, v} V Q)
  {D H c q : ZFSet.{u}} {δ : ℝ}
include m

/-- A set of measure at least `δ` meets one of finitely many sets which cover everything up to
measure less than `δ`. -/
private theorem exists_pos_inter {S : Finset ZFSet.{u}} (hS : m.μ.real (⋃ s ∈ S, m.c s)ᶜ < δ)
    {A : Set m.X} (hA : δ ≤ m.μ.real A) : ∃ s ∈ S, 0 < m.μ.real (A ∩ m.c s) := by
  by_contra! hno
  refine (hS.trans_le hA).not_ge ?_
  calc m.μ.real A ≤ m.μ.real ((⋃ s ∈ S, m.c s)ᶜ ∪ ⋃ s ∈ S, A ∩ m.c s) := by
        refine measureReal_mono (fun x hx ↦ ?_) (measure_ne_top _ _)
        by_cases h : x ∈ ⋃ s ∈ S, m.c s
        · obtain ⟨s, hs, h⟩ := Set.mem_iUnion₂.mp h
          exact .inr (Set.mem_iUnion₂.mpr ⟨s, hs, hx, h⟩)
        · exact .inl h
    _ ≤ m.μ.real (⋃ s ∈ S, m.c s)ᶜ + m.μ.real (⋃ s ∈ S, A ∩ m.c s) := measureReal_union_le _ _
    _ ≤ m.μ.real (⋃ s ∈ S, m.c s)ᶜ + ∑ s ∈ S, m.μ.real (A ∩ m.c s) := by
        gcongr
        exact measureReal_biUnion_finset_le _ _
    _ ≤ m.μ.real (⋃ s ∈ S, m.c s)ᶜ := by linarith [Finset.sum_nonpos hno]

/-- **Finite covering.** If `D` is dense below `c`, then finitely many members of `D` are predense
below a condition `c' ≤ c` whose measure is still greater than `δ`. -/
theorem exists_finite_predense (hD : D ∈ V) (hc : c ∈ Q.P) (h0 : 0 ≤ δ)
    (hδ : δ < m.μ.real (m.c c)) (hden : ∀ r, Q.Le r c → ∃ d ∈ D, Q.Le d r) :
    ∃ c', Q.Le c' c ∧ δ < m.μ.real (m.c c') ∧ ∃ E : Set ZFSet.{u}, E.Finite ∧ E ⊆ D ∧
      ∀ r, Q.Le r c' → ∃ d ∈ E, ∃ r', Q.Le r' r ∧ Q.Le r' d := by
  classical
  have hP := Q.P_mem
  have hcV := trans hP hc
  have hl := definable_le Q
  obtain ⟨S, hS, -, hlt⟩ := m.exhaust_dense
    (D := fun s ↦ (∃ d ∈ D, Q.Le s d) ∨ ∀ t ∈ Q.P, Q.Le t s → ¬ Q.Le t c) (by zfdef [hl])
    (fun p hp ↦ by
      by_cases h : ∃ t ∈ Q.P, Q.Le t p ∧ Q.Le t c
      · obtain ⟨t, -, h1, h2⟩ := h
        obtain ⟨d, hd, hdt⟩ := hden t h2
        exact ⟨d, hdt.trans h1, .inl ⟨d, hd, .refl hdt.mem_left⟩⟩
      · push Not at h
        exact ⟨p, .refl hp, .inr h⟩) (sub_pos.mpr hδ)
  let S₁ := S.filter fun s ↦ ∃ d ∈ D, Q.Le s d
  have hδ' : δ < m.μ.real (m.c c ∩ ⋃ s ∈ S₁, m.c s) := by
    by_contra! hle
    have h1 : m.μ.real (m.c c) - δ ≤ m.μ.real (m.c c \ ⋃ s ∈ S₁, m.c s) := by
      have h1 := measureReal_mono (μ := m.μ)
        (Set.inter_union_sdiff (m.c c) (⋃ s ∈ S₁, m.c s)).ge (measure_ne_top _ _)
      have h2 := measureReal_union_le (μ := m.μ) (m.c c ∩ ⋃ s ∈ S₁, m.c s)
        (m.c c \ ⋃ s ∈ S₁, m.c s)
      linarith
    obtain ⟨s, hs, hpos⟩ := m.exists_pos_inter hlt h1
    rcases (hS s hs).2 with h2 | h2
    · have : (m.c c \ ⋃ s ∈ S₁, m.c s) ∩ m.c s = ∅ := by
        refine Set.eq_empty_of_forall_notMem fun x ⟨⟨_, hx⟩, hxs⟩ ↦ hx ?_
        exact Set.mem_iUnion₂.mpr ⟨s, Finset.mem_filter.mpr ⟨hs, h2⟩, hxs⟩
      rw [this, measureReal_empty] at hpos
      exact hpos.false
    · obtain ⟨t, h3, h4, -⟩ := m.inter c hc s (hS s hs).1 (hpos.trans_le
        (measureReal_mono (by gcongr; exact Set.sdiff_subset) (measure_ne_top _ _)))
      exact h2 t h4.mem_left h4 h3
  have hne : S₁.Nonempty := by
    by_contra hne
    rw [Finset.not_nonempty_iff_eq_empty] at hne
    rw [hne] at hδ'
    simp only [Finset.notMem_empty, Set.iUnion_of_empty, Set.iUnion_empty, Set.inter_empty,
      measureReal_empty] at hδ'
    exact hδ'.not_ge h0
  obtain ⟨r₀, hr₀, hr₀c⟩ := m.exists_biUnion S₁ hne fun s hs ↦ (hS s (Finset.mem_filter.mp hs).1).1
  rw [← hr₀c] at hδ'
  obtain ⟨c', h1, -, hc'⟩ := m.inter c hc r₀ hr₀ (h0.trans_lt hδ')
  have hex : ∀ s ∈ S₁, ∃ d ∈ D, Q.Le s d := fun s hs ↦ (Finset.mem_filter.mp hs).2
  choose! g hg hsg using hex
  refine ⟨c', h1, hc' ▸ hδ', g '' S₁, S₁.finite_toSet.image g, ?_, fun r hr ↦ ?_⟩
  · rintro _ ⟨s, hs, rfl⟩
    exact hg s hs
  · have hsub : m.c r ⊆ ⋃ s ∈ S₁, m.c s := (m.mono _ _ hr).trans
      (hc' ▸ hr₀c ▸ Set.inter_subset_right)
    obtain ⟨s, hs, hpos⟩ := m.exists_pos_of_subset hr.mem_left hsub
    obtain ⟨r', h2, h3, -⟩ := m.inter r hr.mem_left s (hS s (Finset.mem_filter.mp hs).1).1 hpos
    exact ⟨g s, ⟨s, hs, rfl⟩, r', h2, h3.trans (hsg s hs)⟩

/-- **The limit.** Let `H` give a sequence of sets of conditions which decreases with the length of
the index. If each of them is dense below a condition which meets `q` in a set of measure greater
than `δ`, then all of them are dense below one condition `y ≤ q`. -/
theorem exists_forall_dense (hH : H ∈ V) (hq : q ∈ Q.P) (h0 : 0 < δ)
    (hanti : ∀ (u v : Node) (s : ZFSet.{u}), u.length ≤ v.length → ZFSet.pair (nd v) s ∈ H →
      ZFSet.pair (nd u) s ∈ H)
    (h : ∀ u : Node, ∃ c ∈ Q.P, δ < m.μ.real (m.c c ∩ m.c q) ∧
      ∀ r, Q.Le r c → ∃ t, Q.Le t r ∧ ZFSet.pair (nd u) t ∈ H) :
    ∃ y, Q.Le y q ∧ ∀ u : Node, ∀ r, Q.Le r y → ∃ t, Q.Le t r ∧ ZFSet.pair (nd u) t ∈ H := by
  by_contra! hno
  have hP := Q.P_mem
  have hqV := trans hP hq
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hl := definable_le Q
  obtain ⟨S, hS, -, hlt⟩ := m.exhaust_dense
    (D := fun s ↦ (∃ x ∈ ZFSet.omega.{u}, ∀ t ∈ Q.P, Q.Le t s → ZFSet.pair x t ∉ H) ∨
      ∀ t ∈ Q.P, Q.Le t s → ¬ Q.Le t q) (by zfdef [hl])
    (fun p hp ↦ by
      by_cases h : ∃ t ∈ Q.P, Q.Le t p ∧ Q.Le t q
      · obtain ⟨t, -, h1, h2⟩ := h
        obtain ⟨u, r, hr, h3⟩ := hno t h2
        exact ⟨r, hr.trans h1, .inl ⟨_, nd_mem_omega u, fun t _ ht ↦ h3 t ht⟩⟩
      · push Not at h
        exact ⟨p, .refl hp, .inr h⟩) h0
  have hex (s : ZFSet.{u}) : ∃ u : Node, (∃ x ∈ ZFSet.omega.{u}, ∀ t ∈ Q.P, Q.Le t s →
      ZFSet.pair x t ∉ H) → ∀ t, Q.Le t s → ZFSet.pair (nd u) t ∉ H := by
    by_cases h : ∃ x ∈ ZFSet.omega.{u}, ∀ t ∈ Q.P, Q.Le t s → ZFSet.pair x t ∉ H
    · obtain ⟨x, hx, h⟩ := h
      obtain ⟨u, rfl⟩ := exists_node.mp ⟨x, hx, rfl⟩
      exact ⟨u, fun _ t ht ↦ h t ht.mem_left ht⟩
    · exact ⟨[], fun h' ↦ (h h').elim⟩
  choose g hg using hex
  let L := S.sup fun s ↦ (g s).length
  obtain ⟨c, hc, hcδ, hcH⟩ := h (List.replicate L 0)
  obtain ⟨s, hs, hpos⟩ := m.exists_pos_inter hlt hcδ.le
  rcases (hS s hs).2 with h1 | h1
  · obtain ⟨t, h2, h3, -⟩ := m.inter c hc s (hS s hs).1 (hpos.trans_le
      (measureReal_mono (by gcongr; exact Set.inter_subset_left) (measure_ne_top _ _)))
    obtain ⟨t', h4, h5⟩ := hcH t h2
    refine hg s h1 t' (h4.trans h3) (hanti _ _ _ ?_ h5)
    rw [List.length_replicate]
    exact Finset.le_sup (f := fun s ↦ (g s).length) hs
  · obtain ⟨t, h2, h3, -⟩ := m.inter q hq s (hS s hs).1 (hpos.trans_le
      (measureReal_mono (by gcongr; exact Set.inter_subset_right) (measure_ne_top _ _)))
    exact h1 t h3.mem_left h3 h2

/-- The weakest condition has measure one. -/
private theorem measure_one : m.μ.real (m.c Q.one) = 1 := by
  refine le_antisymm measureReal_le_one (le_of_forall_pos_lt_add fun ε hε ↦ ?_)
  obtain ⟨S, hS, -, hlt⟩ := m.exhaust_dense (D := fun s ↦ s = s)
    ((PureDelta0.eq 0 0).toDefinablePred.of_iff fun _ _ ↦ Iff.rfl)
    (fun p hp ↦ ⟨p, .refl hp, rfl⟩) hε
  have h1 : m.μ.real (m.c Q.one)ᶜ ≤ m.μ.real (⋃ s ∈ S, m.c s)ᶜ := by
    refine measureReal_mono (Set.compl_subset_compl.mpr ?_) (measure_ne_top _ _)
    exact Set.iUnion₂_subset fun s hs ↦ m.mono _ _ (Q.le_one s (hS s hs).1)
  rw [probReal_compl_eq_one_sub (m.meas _ Q.one_mem_P)] at h1
  linarith

end MeasureRep

namespace PartitionTight

section Forced

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V} (m : MeasureRep.{u, v} V Q)
  {C Ω T c c' p : ZFSet.{u}} {w w₀ : Node} {x : ℕ} {δ : ℝ}

/-- Forced nodes pass to stronger conditions. -/
private theorem forced_down (h : ZFSet.pair c (nd w) ∈ forced Q T w₀) (hc : Q.Le c' c) :
    ZFSet.pair c' (nd w) ∈ forced Q T w₀ :=
  mem_forced.mpr ⟨hc.mem_left, fun s hs ↦ (mem_forced.mp h).2 s (hs.trans hc)⟩

/-- Forced nodes pass to initial segments. -/
private theorem forced_closed (hT : PosTable C Ω Q.P Q.le T p w₀) (hrp : Q.Le c p) (hw : w₀ <+: w)
    (h1 : ZFSet.pair c (nd (w ++ [x])) ∈ forced Q T w₀) :
    ZFSet.pair c (nd w) ∈ forced Q T w₀ := by
  obtain ⟨-, h1⟩ := mem_forced.mp h1
  refine mem_forced.mpr ⟨hrp.mem_left, fun s hs ↦ ?_⟩
  obtain ⟨s', hs', v, hv, hvu, h2⟩ := h1 s hs
  obtain ⟨v, y, rfl⟩ : ∃ v' y, v = v' ++ [y] := by
    rcases List.eq_nil_or_concat' v with rfl | h
    · simpa using hvu.1
    · exact h
  have hu := hvu.of_append
  have hv' : w₀ <+: v := by
    refine (List.prefix_concat_iff.mp hv).resolve_left fun h ↦ ?_
    have h3 := hw.length_le
    have h4 := congrArg List.length h
    rw [List.length_append, hu.1] at h4
    simp at h4
    omega
  exact ⟨s', hs', v, hv', hu, hT.closed s' hs'.mem_left v y (hs'.trans (hs.trans hrp)) hv' h2⟩

include m in
/-- Forced nodes have good extensions forced by conditions which are almost as large. -/
private theorem forced_ext (hst : stepSet C Ω ∈ V) (hTV : T ∈ V)
    (hT : PosTable C Ω Q.P Q.le T p w₀) (hrp : Q.Le c p) (h0 : 0 ≤ δ)
    (hδ : δ < m.μ.real (m.c c)) (h1 : ZFSet.pair c (nd w) ∈ forced Q T w₀) {b : ZFSet.{u}}
    (hb : b ∈ Ω) (k : ℕ) : ∃ c', Q.Le c' c ∧ δ < m.μ.real (m.c c') ∧ ∃ x, Good C b k x ∧
      ZFSet.pair c' (nd (w ++ [x])) ∈ forced Q T w₀ := by
  obtain ⟨-, h1⟩ := mem_forced.mp h1
  have hr := hrp.mem_left
  let D := ZFSet.sep (fun d ↦ ZFSet.pair d c ∈ Q.le ∧ ∃ v ∈ ZFSet.omega.{u},
    ZFSet.pair v (nd w) ∈ below w₀ ∧ ∃ u ∈ ZFSet.omega.{u},
      ZFSet.pair (ZFSet.pair b (zfNat k)) (ZFSet.pair v u) ∈ stepSet C Ω ∧ ZFSet.pair d u ∈ T) Q.P
  have hD : D ∈ V := by
    have hP := Q.P_mem
    have hl := Q.le_mem
    have hrV := trans hP hr
    have hwV : nd.{u} w ∈ V := nat_mem _
    have hkV : ZFSet.pair b (zfNat k) ∈ V := by
      obtain ⟨x, hx⟩ := exists_good C b k
      have h2 : ZFSet.pair (ZFSet.pair b (zfNat k)) (ZFSet.pair (nd w) (nd (w ++ [x]))) ∈
          stepSet C Ω := mem_stepSet.mpr ⟨hb, x, hx, rfl⟩
      exact oca_fst_mem_of_pair_mem (trans hst h2)
    have h2 : below.{u} w₀ ∈ V := nodeRel_mem (ar_below (arithClosed_reals (V := V)) w₀)
    exact sep_mem_of_definable (by zfdef) hP
  have hDi {d : ZFSet.{u}} : d ∈ D ↔ Q.Le d c ∧ ∃ v x, w₀ <+: v ∧ Under w₀.length v w ∧
      Good C b k x ∧ ZFSet.pair d (nd (v ++ [x])) ∈ T := by
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨-, hd, v, hv, h2, u, hu, h3, h4⟩
      obtain ⟨v, rfl⟩ := exists_node.mp ⟨v, hv, rfl⟩
      obtain ⟨u, rfl⟩ := exists_node.mp ⟨u, hu, rfl⟩
      obtain ⟨-, x, hx, rfl⟩ := mem_stepSet.mp h3
      exact ⟨hd, v, x, (mem_nodeRel.mp h2).1, (mem_nodeRel.mp h2).2, hx, h4⟩
    · rintro ⟨hd, v, x, h2, h3, hx, h4⟩
      exact ⟨hd.mem_left, hd, _, nd_mem_omega v, mem_nodeRel.mpr ⟨h2, h3⟩, _, nd_mem_omega _,
        mem_stepSet.mpr ⟨hb, x, hx, rfl⟩, h4⟩
  obtain ⟨q, hqr, hq, E, hE, hED, hpre⟩ := m.exists_finite_predense hD hr h0 hδ fun s hs ↦ by
    obtain ⟨s', hs', v, h2, h3, h4⟩ := h1 s hs
    have hs'r := hs'.trans hs
    obtain ⟨d, hd, hds, x, hx, h5⟩ := hT.ext s' hs'.mem_left v (hs'r.trans hrp) h2 h4 b hb k
    have hds : Q.Le d s' := hds
    exact ⟨d, hDi.mpr ⟨hds.trans hs'r, v, x, h2, h3, hx, h5⟩, hds.trans hs'⟩
  -- One label which contains the labels chosen by the finitely many conditions.
  have hdata : ∀ d ∈ E, ∃ v x, w₀ <+: v ∧ Under w₀.length v w ∧ Good C b k x ∧
    ZFSet.pair d (nd (v ++ [x])) ∈ T := fun d hd ↦ (hDi.mp (hED hd)).2
  choose! f g hfg using hdata
  obtain ⟨y, hym, -, hys, hyp⟩ := exists_label k 0 (hE.toFinset.toList.map g) fun x hx ↦ by
    obtain ⟨d, hd, rfl⟩ := List.mem_map.mp hx
    exact (hfg d (by simpa using hd)).2.2.1.1
  refine ⟨q, hqr, hq, y, ⟨hym, fun s hs ↦ ?_⟩, mem_forced.mpr ⟨hqr.mem_left, fun s hs ↦ ?_⟩⟩
  · obtain ⟨x, hx, hs⟩ := hys s hs
    obtain ⟨d, hd, rfl⟩ := List.mem_map.mp hx
    exact (hfg d (by simpa using hd)).2.2.1.2 s hs
  · obtain ⟨d, hd, s', hs', hs'd⟩ := hpre s hs
    obtain ⟨h2, h3, -, h4⟩ := hfg d hd
    have hdr := (hDi.mp (hED hd)).1
    exact ⟨s', hs', _, h2.trans (List.prefix_append _ _), h3.append (hyp _
      (List.mem_map.mpr ⟨d, by simpa using hd, rfl⟩)), hT.down d hdr.mem_left s' hs'.mem_left _
        (hdr.trans hrp) hs'd h4⟩

end Forced

section Hits

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V} (m : MeasureRep.{u, v} V Q)
  {C Ω T q y : ZFSet.{u}} {w w₀ s : Node} {δ : ℝ} {ℓ : Line.{u}} {G : Set ZFSet.{u}}

/-- The pairs of a node `x` and a condition which decides a node of the tree of `T` whose labels are
parts of those of a node on the line above `s` which is at least as long as `x`. -/
private noncomputable def hits (Q : ForcingPoset V) (C T : ZFSet.{u}) (ℓ : Line.{u})
    (w₀ s : Node) : ZFSet.{u} :=
  ZFSet.pairSep (fun x t ↦ ∃ z ∈ ZFSet.omega.{u}, ZFSet.pair (nd s) z ∈ lineRel C ℓ ∧
    ZFSet.pair x z ∈ longRel ∧ ∃ v ∈ ZFSet.omega.{u}, ZFSet.pair v z ∈ below w₀ ∧
      ZFSet.pair t v ∈ T) ZFSet.omega Q.P

private theorem mem_hits {x : Node} {t : ZFSet.{u}} : ZFSet.pair (nd x) t ∈ hits Q C T ℓ w₀ s ↔
    t ∈ Q.P ∧ ∃ z v, s <+: z ∧ On C ℓ s.length z ∧ x.length ≤ z.length ∧ w₀ <+: v ∧
      Under w₀.length v z ∧ ZFSet.pair t (nd v) ∈ T := by
  constructor
  · intro h
    obtain ⟨_, -, _, ht, he, z, hz, h1, h2, v, hv, h3, h4⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨z, rfl⟩ := exists_node.mp ⟨z, hz, rfl⟩
    obtain ⟨v, rfl⟩ := exists_node.mp ⟨v, hv, rfl⟩
    obtain ⟨h5, h6⟩ := mem_nodeRel.mp h1
    obtain ⟨h7, h8⟩ := mem_nodeRel.mp h3
    exact ⟨ht, z, v, h5, h6, mem_nodeRel.mp h2, h7, h8, h4⟩
  · rintro ⟨ht, z, v, h1, h2, h3, h4, h5, h6⟩
    exact ZFSet.mem_pairSep.mpr ⟨_, nd_mem_omega x, t, ht, rfl, _, nd_mem_omega z,
      mem_nodeRel.mpr ⟨h1, h2⟩, mem_nodeRel.mpr h3, _, nd_mem_omega v,
        mem_nodeRel.mpr ⟨h4, h5⟩, h6⟩

private theorem hits_mem (hO : lineRel C ℓ ∈ V) (hT : T ∈ V) : hits Q C T ℓ w₀ s ∈ V := by
  have hP := Q.P_mem
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have h1 : longRel ∈ V := longRel_mem
  have h2 : below.{u} w₀ ∈ V := nodeRel_mem (ar_below (arithClosed_reals (V := V)) w₀)
  have h3 : nd.{u} s ∈ V := nat_mem _
  exact pairSep_mem (by zfdef) hω hP

/-- It is dense below `y` to decide long nodes of the tree under nodes on the line. -/
private def Hits (Q : ForcingPoset V) (H y : ZFSet.{u}) : Prop :=
  ∀ x ∈ ZFSet.omega.{u}, ∀ r ∈ Q.P, Q.Le r y → ∃ t ∈ Q.P, Q.Le t r ∧ ZFSet.pair x t ∈ H

include m in
/-- If nodes of any length on the line are forced by conditions whose intersections with `q` are not
too small, then below `q` there is a condition below which the tree has long nodes under nodes on
the line. -/
private theorem exists_hits (hO : lineRel C ℓ ∈ V) (hT : T ∈ V) (hq : q ∈ Q.P) (h0 : 0 < δ)
    (h : ∀ l : ℕ, ∃ z c, s <+: z ∧ On C ℓ s.length z ∧ l ≤ z.length ∧
      ZFSet.pair c (nd z) ∈ forced Q T w₀ ∧ δ < m.μ.real (m.c c ∩ m.c q)) :
    ∃ y, Q.Le y q ∧ Hits Q (hits Q C T ℓ w₀ s) y := by
  obtain ⟨y, hy, h1⟩ := m.exists_forall_dense (hits_mem (Q := Q) (w₀ := w₀) (s := s) hO hT) hq h0
    (fun u v t huv ht ↦ by
      obtain ⟨h1, z, v', h2, h3, h4, h5⟩ := mem_hits.mp ht
      exact mem_hits.mpr ⟨h1, z, v', h2, h3, huv.trans h4, h5⟩)
    fun u ↦ by
      obtain ⟨z, c, h1, h2, h3, h4, h5⟩ := h u.length
      obtain ⟨hc, h4⟩ := mem_forced.mp h4
      refine ⟨c, hc, h5, fun r hr ↦ ?_⟩
      obtain ⟨t, ht, v, h6, h7, h8⟩ := h4 r hr
      exact ⟨t, ht, mem_hits.mpr ⟨ht.mem_left, z, v, h1, h2, h3, h6, h7, h8⟩⟩
  refine ⟨y, hy, forall_node.mpr fun u r _ hr ↦ ?_⟩
  obtain ⟨t, ht, h2⟩ := h1 u r hr
  exact ⟨t, ht.mem_left, ht, h2⟩

/-- The nodes which are given by a generic set. -/
private theorem Hits.exists_node (h : Hits Q (hits Q C T ℓ w₀ s) y) (hO : lineRel C ℓ ∈ V)
    (hT : T ∈ V) (hG : IsGeneric Q G) (hy : y ∈ G) (l : ℕ) :
    ∃ z v, s <+: z ∧ On C ℓ s.length z ∧ l ≤ z.length ∧ w₀ <+: v ∧ Under w₀.length v z ∧
      v ∈ genTree G T := by
  have hH := hits_mem (Q := Q) (w₀ := w₀) (s := s) hO hT
  have hx : nd.{u} (List.replicate l 0) ∈ V := nat_mem _
  obtain ⟨t, ht, h1, -⟩ := hG.meets_definable_denseBelow hy
    (Q := fun t ↦ ZFSet.pair (nd (List.replicate l 0)) t ∈ hits Q C T ℓ w₀ s) (by zfdef)
    fun r hr hry ↦ h _ (nd_mem_omega _) r hr hry
  obtain ⟨-, z, v, h2, h3, h4, h5, h6, h7⟩ := mem_hits.mp h1
  exact ⟨z, v, h2, h3, by simpa using h4, h5, h6, t, ht, h7⟩

end Hits

variable {M : CTM.{u}} {Q : ForcingPoset M.carrier} {C Ω B X Λ : ZFSet.{u}}

/-- **Preservation by posets of sets of positive measure.** A ccc poset which is represented by sets
of positive measure has the one-step preservation property for lines, if the relation `a < b μ(c)`
belongs to the submodels considered. -/
theorem preservesLines_of_measureRep (m : MeasureRep.{u, v} M.carrier Q)
    (hccc : HasCCC M.carrier Q)
    (hΛ : ∀ (a b : ℕ) (c : ZFSet.{u}), ZFSet.pair (zfNat a) (ZFSet.pair (zfNat b) c) ∈ Λ ↔
      c ∈ Q.P ∧ (a : ℝ) < b * m.μ.real (m.c c))
    (hN : ∀ θ N, ArithModel M.carrier θ N → Q.P ∈ N → Q.le ∈ N → X ∈ N → Λ ∈ N) :
    PreservesLines M.carrier Q C Ω B X := by
  intro θ N ℓ A hpow hP hl hC hΩ hB hX hℓ hF p hpN hp T hT w₀ hpos hmeet
  have hm := A.model
  have hne := A.nonempty
  have hω := A.omega
  have hΛN := hN θ N A hP hl hX
  have hst := hm.trans (A.stepSet_mem hC hΩ)
  have hO : lineRel C ℓ ∈ M.carrier := lineRel_mem hℓ.arith
  -- The conditions which are as large as `r` in the sense of the model.
  have hbig (r : ZFSet.{u}) (hr : r ∈ Q.P) : ∃ δ : ℝ, 0 < δ ∧ ∀ c ∈ Q.P,
      (∀ j ∈ ZFSet.omega.{u}, ZFSet.pair (zfNat 1) (ZFSet.pair j r) ∈ Λ →
        ZFSet.pair (zfNat 1) (ZFSet.pair j c) ∈ Λ) ↔ δ < m.μ.real (m.c c) := by
    classical
    have hex : ∃ j : ℕ, (1 : ℝ) < j * m.μ.real (m.c r) := by
      obtain ⟨j, hj⟩ := exists_nat_gt (1 / m.μ.real (m.c r))
      exact ⟨j, (div_lt_iff₀ (m.pos r hr)).mp hj⟩
    have hj0 : 0 < (Nat.find hex : ℝ) := by
      rcases Nat.eq_zero_or_pos (Nat.find hex) with h | h
      · have := Nat.find_spec hex
        rw [h] at this
        norm_num at this
      · exact_mod_cast h
    refine ⟨1 / Nat.find hex, by positivity, fun c hc ↦ ⟨fun h ↦ ?_, fun h ↦ ?_⟩⟩
    · have := ((hΛ 1 _ c).mp (h _ (zfNat_mem_omega (Nat.find hex))
        ((hΛ 1 _ r).mpr ⟨hr, by exact_mod_cast Nat.find_spec hex⟩))).2
      rw [div_lt_iff₀ hj0, mul_comm]
      exact_mod_cast this
    · intro j hj hjr
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      have h1 := ((hΛ 1 j r).mp hjr).2
      refine (hΛ 1 j c).mpr ⟨hc, ?_⟩
      have h2 : Nat.find hex ≤ j := Nat.find_min' hex (by exact_mod_cast h1)
      rw [div_lt_iff₀ hj0, mul_comm] at h
      push_cast
      refine h.trans_le ?_
      gcongr
  -- The table of the nodes forced by large conditions.
  have hfT : forced Q T w₀ ∈ N := forced_mem A hP hl hT
  have h1N : zfNat.{u} 1 ∈ N := A.nat 1
  let J := ZFSet.sep (fun y ↦ ∃ r ∈ Q.P, ∃ z ∈ ZFSet.omega.{u}, y = ZFSet.pair r z ∧
    ∃ c ∈ Q.P, ZFSet.pair c r ∈ Q.le ∧
      (∀ j ∈ ZFSet.omega.{u}, ZFSet.pair (zfNat 1) (ZFSet.pair j r) ∈ Λ →
        ZFSet.pair (zfNat 1) (ZFSet.pair j c) ∈ Λ) ∧ ZFSet.pair c z ∈ forced Q T w₀)
    (ZFSet.prod Q.P ZFSet.omega)
  have hJN : J ∈ N := sep_mem_model hm (prod_mem_submodel hm hP hω) (by bdef hne)
  have hJi {r : ZFSet.{u}} {z : Node} : ZFSet.pair r (nd z) ∈ J ↔ r ∈ Q.P ∧ ∃ c, Q.Le c r ∧
      (∀ j ∈ ZFSet.omega.{u}, ZFSet.pair (zfNat 1) (ZFSet.pair j r) ∈ Λ →
        ZFSet.pair (zfNat 1) (ZFSet.pair j c) ∈ Λ) ∧ ZFSet.pair c (nd z) ∈ forced Q T w₀ := by
    constructor
    · intro h
      obtain ⟨-, _, hr, _, -, he, c, -, h1, h2⟩ := ZFSet.mem_sep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hr, c, h1, h2⟩
    · exact fun ⟨hr, c, h1, h2⟩ ↦ ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨hr, nd_mem_omega z⟩, r, hr, _, nd_mem_omega z, rfl, c, h1.mem_left, h1, h2⟩
  let e := ZFSet.sep (fun y ↦ ∃ a ∈ Q.P, y = ZFSet.pair a a) (ZFSet.prod Q.P Q.P)
  have heN : e ∈ N := sep_mem_model hm (prod_mem_submodel hm hP hP) (by bdef hne)
  have hei {a b : ZFSet.{u}} : ZFSet.pair a b ∈ e ↔ a ∈ Q.P ∧ a = b := by
    constructor
    · intro h
      obtain ⟨-, _, ha, he⟩ := ZFSet.mem_sep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨ha, rfl⟩
    · rintro ⟨ha, rfl⟩
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ha, ha⟩, a, ha, rfl⟩
  have heP : Preord Q.P e := ⟨fun a ha ↦ hei.mpr ⟨ha, rfl⟩, fun a _ b _ c _ h h' ↦ by
    obtain ⟨ha, rfl⟩ := hei.mp h
    exact h'⟩
  obtain ⟨r, hrN, hr, hrp, w₁, h01, -, hon, -, hm₁⟩ := reorder (le' := e) (J := J) A hF
    hℓ.steep heP hP hl heN hT hJN hpN hpos hmeet
    (fun a ha w hap hw h ↦ hJi.mpr ⟨ha, a, .refl ha, fun _ _ h ↦ h, subset_forced hpos hap hw h⟩)
    (fun a ha hap ↦ by
      have hap : Q.Le a p := hap
      refine ⟨fun r _ r' _ w _ h h' ↦ (hei.mp h).2 ▸ h', fun r hr w x hra hw h ↦ ?_,
        fun r hr w hra hw h b hb k ↦ ?_⟩
      · obtain rfl := (hei.mp hra).2
        obtain ⟨-, c, h1, h2, h3⟩ := hJi.mp h
        exact hJi.mpr ⟨hr, c, h1, h2, forced_closed hpos (h1.trans hap) hw h3⟩
      · obtain rfl := (hei.mp hra).2
        obtain ⟨-, c, h1, h2, h3⟩ := hJi.mp h
        obtain ⟨δ, h0, hδ⟩ := hbig r hr
        obtain ⟨c', h4, h5, x, hx, h6⟩ := forced_ext m hst (hm.trans hT) hpos (h1.trans hap) h0.le
          ((hδ c h1.mem_left).mp h2) h3 hb k
        exact ⟨r, hr, heP.refl r hr, x, hx, hJi.mpr ⟨hr, c', h4.trans h1,
          (hδ c' h4.mem_left).mpr h5, h6⟩⟩) 0
  have hrp : Q.Le r p := hrp
  obtain ⟨δ, h0, hδ⟩ := hbig r hr
  obtain ⟨y, hyr, hy⟩ := exists_hits (w₀ := w₀) (s := w₁) m hO (hm.trans hT) hr h0 fun l ↦ by
    obtain ⟨z, ⟨r', -, hr', h1⟩, h2, h3, h4⟩ := hm₁ l
    obtain rfl := (hei.mp hr').2
    obtain ⟨-, c, h5, h6, h7⟩ := hJi.mp h1
    refine ⟨z, c, h2, h4, h3, h7, ?_⟩
    rw [Set.inter_eq_left.mpr (m.mono _ _ h5)]
    exact (hδ c h5.mem_left).mp h6
  refine ⟨y, hyr.trans hrp, ⟨hyr.mem_left, fun D hD hs hden v hv ↦ ?_⟩, fun G hG hyG ↦
    ⟨fast_of_fullTables A hpow hP hl hC hΩ hG fun U hU hfull ↦ ?_, fun l ↦ ?_⟩⟩
  · -- Each condition is generic over the submodel.
    obtain ⟨A', hAN, hAMax, hAD⟩ :=
      elemSubmodel_exists_maxAntichain_in hm.mem hm.regular hm.elem.2.2 Q hP hl hD hs hden
    obtain ⟨a, haA, h1⟩ := hAMax.2 v hv.mem_left
    exact ⟨a, ZFSet.mem_inter.mpr ⟨hAD haA, elemSubmodel_countable_subset hm.mem hm.regular
      hm.omega hm.elem.2.2 hAN (hccc A' (hm.trans hAN) hAMax.1) haA⟩, h1⟩
  · -- The tables in the submodel.
    have hUV := hm.trans hU
    have hfU : forced Q U [] ∈ N := forced_mem A hP hl hU
    have key : ∀ q ∈ Q.P, ∃ y, Q.Le y q ∧ ∃ s : Node, Hits Q (hits Q C U ℓ [] s) y := by
      intro q hq
      obtain ⟨k, hk⟩ := exists_nat_gt (1 / m.μ.real (m.c q))
      have hk0 : 0 < (k : ℝ) := (div_pos one_pos (m.pos q hq)).trans hk
      have hk1 : 1 / (k : ℝ) < m.μ.real (m.c q) := by
        rw [div_lt_iff₀ (m.pos q hq)] at hk
        rwa [div_lt_iff₀ hk0, mul_comm]
      have hkN : zfNat.{u} k ∈ N := A.nat k
      have hkN' : zfNat.{u} (k - 1) ∈ N := A.nat (k - 1)
      have hk2 : ((k - 1 : ℕ) : ℝ) = k - 1 := by
        rw [Nat.cast_sub (by exact_mod_cast hk0), Nat.cast_one]
      let S : Set Node := {z | ∃ c ∈ Q.P,
        ZFSet.pair (zfNat (k - 1)) (ZFSet.pair (zfNat k) c) ∈ Λ ∧
          ZFSet.pair c (nd z) ∈ forced Q U []}
      have hSi {c : ZFSet.{u}} : ZFSet.pair (zfNat (k - 1)) (ZFSet.pair (zfNat k) c) ∈ Λ ↔
          c ∈ Q.P ∧ 1 - 1 / (k : ℝ) < m.μ.real (m.c c) := by
        rw [hΛ, hk2]
        refine and_congr_right fun _ ↦ ?_
        rw [← mul_lt_mul_iff_right₀ hk0 (b := 1 - 1 / (k : ℝ)), mul_sub, mul_one,
          mul_one_div_cancel hk0.ne']
      have hk3 : 0 ≤ 1 - 1 / (k : ℝ) := by linarith [measureReal_le_one (μ := m.μ) (s := m.c q)]
      obtain ⟨s, -, hs⟩ := hF S (ar_iff.mp (A.ar (R := fun x ↦ ∃ c ∈ Q.P,
        ZFSet.pair (zfNat (k - 1)) (ZFSet.pair (zfNat k) c) ∈ Λ ∧
          ZFSet.pair c x ∈ forced Q U []) (by bdef hne) fun _ ↦ Iff.rfl))
        ⟨⟨Q.one, Q.one_mem_P, hSi.mpr ⟨Q.one_mem_P, by
          rw [m.measure_one]
          linarith [div_pos one_pos hk0]⟩, mem_forced.mpr ⟨Q.one_mem_P, fun a ha ↦ by
            obtain ⟨a', h1, h2⟩ := hfull.root a ha.mem_left
            exact ⟨a', h1, [], List.prefix_rfl, .refl _ _, h2⟩⟩⟩,
          fun w x _ ⟨c, hc, h1, h2⟩ ↦ ⟨c, hc, h1, forced_closed hfull.table (Q.le_one c hc)
            List.nil_prefix h2⟩,
          fun w ⟨c, hc, h1, h2⟩ _ b hb k ↦ by
            obtain ⟨c', h3, h4, x, hx, h5⟩ := forced_ext m hst hUV hfull.table (Q.le_one c hc) hk3
              (hSi.mp h1).2 h2 hb k
            exact ⟨x, hx, c', h3.mem_left, hSi.mpr ⟨h3.mem_left, h4⟩, h5⟩⟩
      obtain ⟨y, hy, h⟩ := exists_hits (w₀ := []) (s := s) (δ := m.μ.real (m.c q) - 1 / k) m hO hUV
        hq (by linarith) fun l ↦ by
          obtain ⟨z, ⟨c, hc, h1, h2⟩, h3, h4, h5⟩ := hs l
          refine ⟨z, c, h3, h5, h4, h2, ?_⟩
          have h6 := measureReal_union_add_inter (μ := m.μ) (s := m.c c) (m.meas q hq)
          have h7 := measureReal_le_one (μ := m.μ) (s := m.c c ∪ m.c q)
          linarith [(hSi.mp h1).2]
      exact ⟨y, hy, s, h⟩
    -- A generic set contains such a condition.
    obtain ⟨y', hy', s, hs⟩ : ∃ y' ∈ G, ∃ s : Node, Hits Q (hits Q C U ℓ [] s) y' := by
      have hPV := Q.P_mem
      have hωV : ZFSet.omega.{u} ∈ M.carrier := omega_mem
      have hl' := definable_le Q
      have h1 : longRel ∈ M.carrier := longRel_mem
      have h2 : below.{u} [] ∈ M.carrier := nodeRel_mem (ar_below (arithClosed_reals (V := _)) [])
      have hiff (s x : Node) (t : ZFSet.{u}) (ht : t ∈ Q.P) :
          ZFSet.pair (nd x) t ∈ hits Q C U ℓ [] s ↔ ∃ z ∈ ZFSet.omega.{u},
            ZFSet.pair (nd s) z ∈ lineRel C ℓ ∧ ZFSet.pair (nd x) z ∈ longRel ∧
              ∃ v ∈ ZFSet.omega.{u}, ZFSet.pair v z ∈ below [] ∧ ZFSet.pair t v ∈ U := by
        refine ⟨fun h ↦ ?_, fun h ↦ ZFSet.mem_pairSep.mpr ⟨_, nd_mem_omega x, t, ht, rfl, h⟩⟩
        obtain ⟨_, -, _, -, he, h⟩ := ZFSet.mem_pairSep.mp h
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        exact h
      obtain ⟨y', hy', ⟨s, hs, h3⟩, -⟩ := hG.meets_definable_denseBelow hyG
        (Q := fun y ↦ ∃ s ∈ ZFSet.omega.{u}, ∀ x ∈ ZFSet.omega.{u}, ∀ r ∈ Q.P, Q.Le r y →
          ∃ t ∈ Q.P, Q.Le t r ∧ ∃ z ∈ ZFSet.omega.{u}, ZFSet.pair s z ∈ lineRel C ℓ ∧
            ZFSet.pair x z ∈ longRel ∧ ∃ v ∈ ZFSet.omega.{u}, ZFSet.pair v z ∈ below [] ∧
              ZFSet.pair t v ∈ U) (by zfdef [hl']) fun q hq _ ↦ by
          obtain ⟨y, hyq, s, hs⟩ := key q hq
          refine ⟨y, hyq.mem_left, hyq, _, nd_mem_omega s, forall_node.mpr fun x r hr hry ↦ ?_⟩
          obtain ⟨t, ht, htr, h⟩ := hs _ (nd_mem_omega x) r hr hry
          exact ⟨t, ht, htr, (hiff s x t ht).mp h⟩
      obtain ⟨s, rfl⟩ := exists_node.mp ⟨s, hs, rfl⟩
      refine ⟨y', hy', s, forall_node.mpr fun x r hr hry ↦ ?_⟩
      obtain ⟨t, ht, htr, h⟩ := h3 _ (nd_mem_omega x) r hr hry
      exact ⟨t, ht, htr, (hiff s x t ht).mpr h⟩
    refine exists_meets (ℓ := ℓ) (C := C) (s := s) fun l ↦ ?_
    obtain ⟨z, v, h1, h2, h3, -, h5, h6⟩ := hs.exists_node hO hUV hG hy' l
    exact ⟨z, h1, h2, h3, v, h6, h5⟩
  · -- The given table.
    obtain ⟨z, v, h1, h2, h3, h4, h5, h6⟩ := hy.exists_node hO (hm.trans hT) hG hyG l
    exact ⟨v, h6, h4, h5.1 ▸ h3, (hon.glue h2 h1 (.refl _ z)).under h5 le_rfl⟩

end PartitionTight

end TopologyByExample.Forcing
