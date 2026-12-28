/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.BetaNatAndUltrafilters
public import TopologyByExample.Cardinals.Inequalities
public import TopologyByExample.OpenProblems.Resolved.DiamondRefinements
import TopologyByExample.Spaces.TinyBundle006

/-!
# A remote point with no open ccc piece

In countably many copies of a compact space with a small clopen π-base, use
diamond to avoid each nowhere dense set by clopen subsets, one in every copy.
The resulting sequences decrease modulo finite sets of indices. Their tails
have a common limit point in the Stone–Čech compactification.

Take the countable power of the one-point compactification of a discrete space
of size ℵ₁. Fixing finitely many isolated coordinates gives a π-base as above,
yet every nonempty open set contains uncountably many disjoint open sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter TopologicalSpace Topology Cardinal Order
open TopologyByExample.SpecialAronszajn TopologyByExample.CountableStages
open TopologyByExample.OrdinalCombinatorics

namespace TopologyByExample.OpenProblems.Resolved.RemoteDiamond

section Remote

variable {X B : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X] [Nonempty B]

private theorem limit (V : Stage → ℕ → Set X) (hn : ∀ i n, (V i n).Nonempty)
    (h : ∀ i j, i < j → ∀ᶠ n in atTop, V j n ⊆ V i n) :
    ∃ p : StoneCech (ℕ × X), p ∉ range stoneCechUnit ∧
      ∀ i, p ∈ closure (stoneCechUnit '' {z : ℕ × X | z.2 ∈ V i z.1}) := by
  have : Infinite Stage := aleph0_le_mk_iff.mp (stages.symm ▸ aleph0_lt_aleph_one.le)
  let A (k : Stage × ℕ) := {z : ℕ × X | k.2 ≤ z.1 ∧ z.2 ∈ V k.1 z.1}
  let K (k) := closure (stoneCechUnit '' A k)
  have dir : Directed (· ⊇ ·) K := by
    rintro ⟨i, k⟩ ⟨j, l⟩
    obtain ⟨r, hr⟩ := exists_gt (max i j)
    obtain ⟨n, hn⟩ := eventually_atTop.mp
      ((h i r (lt_of_le_of_lt (le_max_left _ _) hr)).and
        (h j r (lt_of_le_of_lt (le_max_right _ _) hr)))
    refine ⟨(r, max n (max k l)), closure_mono (image_mono ?_), closure_mono (image_mono ?_)⟩
    · rintro ⟨m, x⟩ ⟨hm, hx⟩
      obtain ⟨hm, hk, _⟩ := (max_le_iff.mp hm).imp_right max_le_iff.mp
      exact ⟨hk, (hn m hm).1 hx⟩
    · rintro ⟨m, x⟩ ⟨hm, hx⟩
      obtain ⟨hm, _, hl⟩ := (max_le_iff.mp hm).imp_right max_le_iff.mp
      exact ⟨hl, (hn m hm).2 hx⟩
  have ne (k) : (K k).Nonempty := by
    obtain ⟨x, hx⟩ := hn k.1 k.2
    exact ⟨_, subset_closure (mem_image_of_mem stoneCechUnit
      (show (k.2, x) ∈ A k from ⟨le_rfl, hx⟩))⟩
  obtain ⟨p, hp⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed K
    dir ne (fun _ ↦ isClosed_closure.isCompact) (fun _ ↦ isClosed_closure)
  refine ⟨p, ?_, fun i ↦ ?_⟩
  · rintro ⟨z, rfl⟩
    let i := Classical.arbitrary Stage
    have hc : IsClosed {w : ℕ × X | z.1 + 1 ≤ w.1} :=
      (isClosed_discrete (Ici (z.1 + 1))).preimage continuous_fst
    have hz : z ∈ closure {w : ℕ × X | z.1 + 1 ≤ w.1} := by
      rw [isEmbedding_stoneCechUnit.closure_eq_preimage_closure_image]
      apply closure_mono _ (mem_iInter.mp hp (i, z.1 + 1))
      exact image_mono fun _ h ↦ h.1
    exact Nat.not_succ_le_self _ (hc.closure_subset hz)
  · apply closure_mono _ (mem_iInter.mp hp (i, 0))
    exact image_mono fun _ h ↦ h.2

omit [CompactSpace X] [T2Space X] in
private theorem clopen (V : ℕ → Set X) (hv : ∀ n, IsClopen (V n)) :
    IsClopen {z : ℕ × X | z.2 ∈ V z.1} := by
  have ho (W : ℕ → Set X) (hw : ∀ n, IsOpen (W n)) :
      IsOpen {z : ℕ × X | z.2 ∈ W z.1} := by
    refine isOpen_prod_iff.mpr fun n x hx ↦
      ⟨{n}, W n, isOpen_discrete _, hw n, rfl, hx, ?_⟩
    rintro ⟨j, y⟩ ⟨hj, hy⟩
    change j = n at hj
    subst j
    exact hy
  exact ⟨isOpen_compl_iff.mp (ho (fun n ↦ (V n)ᶜ) (fun n ↦ (hv n).compl.isOpen)),
    ho _ (fun n ↦ (hv n).isOpen)⟩

/-- Under diamond, countably many copies of a compact Hausdorff space with a small
clopen π-base have a remote point. -/
public theorem remote (hd : DiamondForStationarySystems) (hb : #(ℕ → B) ≤ ℵ₁)
    (U : B → Set X) (hc : ∀ b, IsClopen (U b)) (hn : ∀ b, (U b).Nonempty)
    (base : ∀ V : Set X, IsOpen V → V.Nonempty → ∃ b, U b ⊆ V) :
    ∃ p : StoneCech (ℕ × X), IsRemotePoint p := by
  obtain ⟨s, hs, meet⟩ := DiamondRefinements.build U hd hb
  obtain ⟨p, hp, h⟩ := limit (fun i n ↦ U (s i n)) (fun i n ↦ hn _) hs
  refine ⟨p, hp, fun F hf ↦ ?_⟩
  let D (n : ℕ) := {b | ∀ x ∈ U b, (n, x) ∉ F}
  have refine' (n : ℕ) (b : B) : ∃ c ∈ D n, U c ⊆ U b := by
    let W := {x | (n, x) ∉ closure F}
    have ho : IsOpen W := isClosed_closure.isOpen_compl.preimage
      (continuous_const.prodMk continuous_id)
    have ne : (U b ∩ W).Nonempty := by
      obtain ⟨x, hx⟩ := hn b
      by_contra he
      have sub : {n} ×ˢ U b ⊆ closure F := by
        rintro ⟨m, y⟩ ⟨hm, hy⟩
        change m = n at hm
        subst m
        exact of_not_not fun h ↦ he ⟨y, hy, h⟩
      have e := interior_maximal sub ((isOpen_discrete _).prod (hc b).isOpen)
        (show (n, x) ∈ {n} ×ˢ U b from ⟨rfl, hx⟩)
      rw [show interior (closure F) = ∅ from hf] at e
      exact e
    obtain ⟨c, sub⟩ := base _ ((hc b).isOpen.inter ho) ne
    exact ⟨c, fun x hx h ↦ (sub hx).2 (subset_closure h), sub.trans inter_subset_left⟩
  obtain ⟨i, hi⟩ := meet D refine'
  have hv := clopen (fun n ↦ U (s i n)) fun _ ↦ hc _
  refine fun he ↦ disjoint_left.mp
    (disjoint_stoneCech_hulls hv.isClosed hv.compl.isClosed disjoint_compl_right)
    (h i) (closure_mono (image_mono ?_) he)
  rintro ⟨n, x⟩ hx h'
  exact hi n x h' hx

end Remote

section Power

variable {D : Type} [TopologicalSpace D] [DiscreteTopology D] [Infinite D]

private abbrev Space (D : Type) := ℕ → OnePoint D

private abbrev Code (D : Type) := Finset ℕ × (ℕ → D)

private def cyl (b : Code D) : Set (Space D) :=
  ⋂ n ∈ b.1, (fun x ↦ x n) ⁻¹' {(b.2 n : OnePoint D)}

omit [Infinite D] in
private theorem iso (d : D) : IsClopen ({(d : OnePoint D)} : Set (OnePoint D)) := by
  exact ⟨isClosed_singleton, by
    simpa using OnePoint.isOpenMap_coe _ (isOpen_discrete ({d} : Set D))⟩

omit [Infinite D] in
private theorem cl (b : Code D) : IsClopen (cyl b) :=
  isClopen_biInter_finset fun i _ ↦ (iso (b.2 i)).preimage (continuous_apply i)

omit [TopologicalSpace D] [DiscreteTopology D] [Infinite D] in
private theorem ne (b : Code D) : (cyl b).Nonempty :=
  ⟨fun i ↦ (b.2 i : OnePoint D), mem_iInter₂.mpr fun _ _ ↦ rfl⟩

private theorem base (V : Set (Space D)) (hv : IsOpen V) (hn : V.Nonempty) :
    ∃ b, cyl b ⊆ V := by
  classical
  have : NoncompactSpace D :=
    ⟨fun h ↦ infinite_univ (isCompact_iff_finite.mp h)⟩
  obtain ⟨x, hx⟩ := hn
  obtain ⟨s, W, hw, sub⟩ := isOpen_pi_iff.mp hv _ hx
  have hit (n : ℕ) : ∃ d : D, n ∈ s → (d : OnePoint D) ∈ W n := by
    by_cases h : n ∈ s
    · obtain ⟨d, hd⟩ := OnePoint.denseRange_coe.exists_mem_open
        (hw n h).1 ⟨x n, (hw n h).2⟩
      exact ⟨d, fun _ ↦ hd⟩
    · exact ⟨Classical.arbitrary _, fun he ↦ (h he).elim⟩
  choose f hf using hit
  refine ⟨(s, f), fun y hy ↦ sub fun n hn ↦ ?_⟩
  have e : y n = f n := mem_iInter₂.mp hy n hn
  exact e.symm ▸ hf n hn

private theorem large (hD : ℵ₀ < #D) (V : Set (Space D)) (hv : IsOpen V)
    (hn : V.Nonempty) : ¬ topCellularity V ≤ ℵ₀ := by
  classical
  obtain ⟨b, sub⟩ := base V hv hn
  obtain ⟨m, hm⟩ := Infinite.exists_notMem_finset b.1
  let A (d : D) : Set V := (fun x : V ↦ x.val m) ⁻¹' {(d : OnePoint D)}
  have ho (d) : IsOpen (A d) :=
    (iso d).isOpen.preimage ((continuous_apply m).comp continuous_subtypeVal)
  have ha (d) : (A d).Nonempty := by
    let f (n : ℕ) : OnePoint D := if n = m then ↑d else ↑(b.2 n)
    have hf : f ∈ cyl b := by
      refine mem_iInter₂.mpr fun n hn ↦ ?_
      have e : n ≠ m := fun h ↦ hm (h ▸ hn)
      exact show f n = ↑(b.2 n) from ite_eq_right e
    exact ⟨⟨f, sub hf⟩, show f m = ↑d from ite_eq_left rfl⟩
  have hd {i j : D} (e : i ≠ j) : Disjoint (A i) (A j) := by
    refine disjoint_left.mpr fun x hi hj ↦ e (OnePoint.coe_injective ?_)
    exact (show x.val m = i from hi).symm.trans hj
  have inj : Function.Injective A := by
    intro i j h
    by_contra he
    obtain ⟨x, hx⟩ := ha i
    exact disjoint_left.mp (hd he) hx (h ▸ hx)
  apply not_le.mpr
  refine hD.trans_le ?_
  have size : #(range A) = #D := by simpa using mk_range_eq_of_injective inj
  rw [← size]
  apply le_csSup
  · refine ⟨#(Set V), ?_⟩
    rintro _ ⟨S, _, _, rfl⟩
    exact mk_set_le _
  · refine ⟨range A, ?_, ?_, rfl⟩
    · rintro _ ⟨d, rfl⟩
      exact ⟨ho d, ha d⟩
    · rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ e
      exact hd (fun h ↦ e (congrArg A h))

end Power

/-- Under diamond for stationary systems and GCH, a compact space with no nonempty
ccc open subspace can have a remote point in the sum of countably many copies. -/
public theorem not_op2145 (h : DiamondForStationarySystems ∧ Cardinals.GCH.{0}) :
    ¬ BetaNatAndUltrafilters.OmegaTimesCompactRemotePointsCccOpenConjecture := by
  have ch : (𝔠 : Cardinal.{0}) = ℵ₁ := by
    rw [← two_power_aleph0, h.2 _ le_rfl, succ_aleph0]
  have : Infinite Stage := aleph0_le_mk_iff.mp (stages.symm ▸ aleph0_lt_aleph_one.le)
  let : TopologicalSpace Stage := ⊥
  have := discreteTopology_bot Stage
  have hb : #(ℕ → Code Stage) ≤ ℵ₁ := by
    simp only [Code, mk_arrow, mk_prod, lift_id, mk_finset_of_infinite, mk_nat,
      stages, ← ch, continuum_power_aleph0, aleph0_mul_continuum, le_refl]
  have hr := remote h.1 hb cyl cl ne base
  intro he
  obtain ⟨V, hv, hn, hs⟩ := he (Space Stage) inferInstance inferInstance inferInstance hr
  exact large (by rw [stages]; exact aleph0_lt_aleph_one) V hv hn hs

end TopologyByExample.OpenProblems.Resolved.RemoteDiamond
