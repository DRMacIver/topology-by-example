/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.Constructions
public import Mathlib.Order.Interval.Finset.Defs
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# A homogeneous ultraconnected space that is not locally connected

A point is a level `n ∈ ℤ` together with a finite set of integers at most `n` (a finitely
supported bit string on the integers up to `n`). A point `q` extends `p` if its level is at least
that of `p` and the two sets agree up to the level of `p`. A set is open if it is closed under
extension and, on each level, open for the topology of pointwise convergence of bit strings.

* Closed sets are closed under truncation, and any two points have a common truncation (the empty
  string at a level below both supports), so the space is ultraconnected.
* Shifting all levels and sets by an integer, and taking the symmetric difference with a fixed
  finite set (cut at each level), are homeomorphisms; together they move any point to any other.
* The set of points of level at least `0` is open. An open set inside it containing the empty
  string `x` of level `0` also contains a string of level `0` with one bit `j ≤ 0` changed; the bit
  `j` then splits the open set into two disjoint nonempty open sets. So the space is not locally
  connected.

The declarations are in the namespace `TopologyByExample.HistoryTree`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.HistoryTree

/-- A level together with a finite set of integers at most the level. -/
@[ext]
structure Pt : Type where
  /-- The level. -/
  lvl : ℤ
  /-- The positions of the bits equal to one. -/
  S : Finset ℤ
  /-- Every position is at most the level. -/
  le : ∀ i ∈ S, i ≤ lvl

/-- `q` extends `p`: its level is at least that of `p`, and the sets agree up to that level. -/
def Ext (p q : Pt) : Prop := p.lvl ≤ q.lvl ∧ ∀ i ≤ p.lvl, (i ∈ q.S ↔ i ∈ p.S)

/-- Sets closed under extension. -/
def IsUp (U : Set Pt) : Prop := ∀ ⦃p q⦄, Ext p q → p ∈ U → q ∈ U

/-- The level and the bit string of a point. -/
def code (p : Pt) : ℤ × (ℤ → Bool) := (p.lvl, fun i ↦ decide (i ∈ p.S))

/-- The topology induced by `code`, open on each level for pointwise convergence. -/
@[instance_reducible]
def indT : TopologicalSpace Pt := TopologicalSpace.induced code inferInstance

/-- Open sets are the sets closed under extension that are open for `indT`. -/
instance : TopologicalSpace Pt where
  IsOpen U := IsUp U ∧ indT.IsOpen U
  isOpen_univ := ⟨fun _ _ _ _ ↦ trivial, indT.isOpen_univ⟩
  isOpen_inter U V hU hV :=
    ⟨fun _ _ h hp ↦ ⟨hU.1 h hp.1, hV.1 h hp.2⟩, indT.isOpen_inter U V hU.2 hV.2⟩
  isOpen_sUnion F hF := ⟨fun _ _ h hp ↦ by
    obtain ⟨U, hUF, hpU⟩ := mem_sUnion.1 hp
    exact mem_sUnion.2 ⟨U, hUF, (hF U hUF).1 h hpU⟩, indT.isOpen_sUnion F fun U h ↦ (hF U h).2⟩

/-- A set is open if it is closed under extension and the preimage under `code` of an open
set. -/
theorem isOpenIff {U : Set Pt} : IsOpen U ↔ IsUp U ∧ ∃ t, IsOpen t ∧ code ⁻¹' t = U :=
  and_congr_right fun _ ↦ isOpen_induced_iff

/-- A set closed under extension that is the preimage of an open set under `code` is open. -/
theorem isOpenOf {U : Set Pt} (hU : IsUp U) {t : Set (ℤ × (ℤ → Bool))} (ht : IsOpen t)
    (h : code ⁻¹' t = U) : IsOpen U :=
  isOpenIff.2 ⟨hU, t, ht, h⟩

/-- Closed sets are closed under truncation. -/
theorem memOfClosed {A : Set Pt} (hA : IsClosed A) {p q : Pt} (h : Ext p q) (hq : q ∈ A) :
    p ∈ A := by
  by_contra hp
  exact (isOpen_compl_iff.2 hA).1 h hp hq

/-- The space is ultraconnected. -/
theorem ultraconnectedSpace : UltraconnectedSpace Pt := by
  refine ⟨fun a b ↦ ?_⟩
  obtain ⟨m, hm⟩ := (a.S ∪ b.S).bddBelow
  let k := min (min a.lvl b.lvl) (m - 1)
  let z : Pt := ⟨k, ∅, by simp⟩
  have hext (c : Pt) (hc : c.S ⊆ a.S ∪ b.S) (hcl : k ≤ c.lvl) : Ext z c := by
    refine ⟨hcl, fun i hi ↦ ⟨fun hic ↦ ?_, fun h ↦ absurd h (Finset.notMem_empty i)⟩⟩
    exfalso
    have := hm (Finset.mem_coe.2 (hc hic))
    have : k ≤ m - 1 := min_le_right _ _
    change i ≤ k at hi
    omega
  refine ⟨z, memOfClosed isClosed_closure (hext a Finset.subset_union_left ?_)
      (subset_closure rfl),
    memOfClosed isClosed_closure (hext b Finset.subset_union_right ?_) (subset_closure rfl)⟩
  · exact (min_le_left _ _).trans (min_le_left _ _)
  · exact (min_le_left _ _).trans (min_le_right _ _)

/-- A map preserving extension and acting continuously on codes is continuous. -/
theorem continuousOf {F : Pt → Pt} (hF : ∀ ⦃p q⦄, Ext p q → Ext (F p) (F q))
    {g : ℤ × (ℤ → Bool) → ℤ × (ℤ → Bool)} (hg : Continuous g) (hc : ∀ p, code (F p) = g (code p)) :
    Continuous F := by
  refine continuous_def.2 fun U hU ↦ ?_
  obtain ⟨hup, t, ht, rfl⟩ := isOpenIff.1 hU
  refine isOpenOf (fun p q h hp ↦ hup (hF h) hp) (ht.preimage hg) ?_
  ext p
  simp [hc]

/-- Shifting levels and positions by `k`. -/
def shift (k : ℤ) (p : Pt) : Pt :=
  ⟨p.lvl + k, p.S.image (· + k), fun i hi ↦ by
    obtain ⟨a, ha, rfl⟩ := Finset.mem_image.1 hi
    have := p.le a ha
    omega⟩

theorem memShift (k : ℤ) (p : Pt) (i : ℤ) : i ∈ (shift k p).S ↔ i - k ∈ p.S := by
  simp only [shift, Finset.mem_image]
  exact ⟨fun ⟨a, ha, h⟩ ↦ by rw [← h, add_sub_cancel_right]; exact ha,
    fun h ↦ ⟨i - k, h, sub_add_cancel i k⟩⟩

theorem shiftExt (k : ℤ) {p q : Pt} (h : Ext p q) : Ext (shift k p) (shift k q) := by
  refine ⟨by change p.lvl + k ≤ q.lvl + k; have := h.1; omega, fun i hi ↦ ?_⟩
  rw [memShift, memShift]
  exact h.2 _ (by change i ≤ p.lvl + k at hi; omega)

theorem continuousShift (k : ℤ) : Continuous (shift k) := by
  refine continuousOf (fun _ _ h ↦ shiftExt k h)
    (g := fun c ↦ (c.1 + k, fun i ↦ c.2 (i - k))) ?_ fun p ↦ ?_
  · exact (continuous_fst.add continuous_const).prodMk
      (continuous_pi fun i ↦ (continuous_apply (i - k)).comp continuous_snd)
  · refine Prod.ext rfl (funext fun i ↦ ?_)
    exact decide_eq_decide.2 (memShift k p i)

theorem shiftShift (k l : ℤ) (p : Pt) : shift k (shift l p) = shift (l + k) p := by
  ext i
  · simp only [shift]; ring
  · rw [memShift, memShift, memShift]; ring_nf

theorem shiftZero (p : Pt) : shift 0 p = p := by
  ext i
  · simp [shift]
  · rw [memShift, sub_zero]

/-- The shift by `k` as a homeomorphism. -/
def shiftHomeo (k : ℤ) : Pt ≃ₜ Pt where
  toFun := shift k
  invFun := shift (-k)
  left_inv p := by rw [shiftShift, add_neg_cancel, shiftZero]
  right_inv p := by rw [shiftShift, neg_add_cancel, shiftZero]
  continuous_toFun := continuousShift k
  continuous_invFun := continuousShift (-k)

/-- Symmetric difference with the part of `D` up to the level. -/
def flip (D : Finset ℤ) (p : Pt) : Pt :=
  ⟨p.lvl, symmDiff p.S (D.filter (· ≤ p.lvl)), fun i hi ↦ by
    rcases Finset.mem_symmDiff.1 hi with ⟨h, _⟩ | ⟨h, _⟩
    · exact p.le i h
    · exact (Finset.mem_filter.1 h).2⟩

theorem memFlip (D : Finset ℤ) (p : Pt) (i : ℤ) :
    i ∈ (flip D p).S ↔ (i ∈ p.S ↔ ¬ (i ∈ D ∧ i ≤ p.lvl)) := by
  simp only [flip, Finset.mem_symmDiff, Finset.mem_filter]
  tauto

theorem flipExt (D : Finset ℤ) {p q : Pt} (h : Ext p q) : Ext (flip D p) (flip D q) := by
  refine ⟨h.1, fun i hi ↦ ?_⟩
  change i ≤ p.lvl at hi
  rw [memFlip, memFlip, h.2 i hi]
  have := h.1
  have : i ≤ q.lvl := hi.trans this
  simp only [hi, this, and_true]

theorem continuousFlip (D : Finset ℤ) : Continuous (flip D) := by
  refine continuousOf (fun _ _ h ↦ flipExt D h)
    (g := fun c ↦ (c.1, fun i ↦ xor (c.2 i) (decide (i ∈ D ∧ i ≤ c.1)))) ?_ fun p ↦ ?_
  · refine continuous_fst.prodMk (continuous_pi fun i ↦ ?_)
    have hc : Continuous fun c : ℤ × (ℤ → Bool) ↦ (c.1, c.2 i) :=
      continuous_fst.prodMk ((continuous_apply i).comp continuous_snd)
    exact (continuous_of_discreteTopology (f := fun c : ℤ × Bool ↦
      xor c.2 (decide (i ∈ D ∧ i ≤ c.1)))).comp hc
  · simp only [code, Prod.mk.injEq]
    refine ⟨rfl, funext fun i ↦ ?_⟩
    have h := memFlip D p i
    change decide (i ∈ (flip D p).S) = xor (decide (i ∈ p.S)) (decide (i ∈ D ∧ i ≤ p.lvl))
    by_cases h1 : i ∈ p.S <;> by_cases h2 : i ∈ D ∧ i ≤ p.lvl <;> simp_all [or_iff_not_imp_left]

theorem flipFlip (D : Finset ℤ) (p : Pt) : flip D (flip D p) = p := by
  ext i
  · rfl
  · rw [memFlip, memFlip]
    change (_ ↔ ¬(i ∈ D ∧ i ≤ p.lvl)) ↔ _
    tauto

/-- Flipping by `D` as a homeomorphism. -/
def flipHomeo (D : Finset ℤ) : Pt ≃ₜ Pt where
  toFun := flip D
  invFun := flip D
  left_inv := flipFlip D
  right_inv := flipFlip D
  continuous_toFun := continuousFlip D
  continuous_invFun := continuousFlip D

/-- The space is homogeneous. -/
theorem homogeneousSpace : HomogeneousSpace Pt := by
  refine ⟨fun s t ↦ ?_⟩
  let p := shift (t.lvl - s.lvl) s
  have hp : p.lvl = t.lvl := by change s.lvl + (t.lvl - s.lvl) = t.lvl; ring
  refine ⟨(shiftHomeo (t.lvl - s.lvl)).trans (flipHomeo (symmDiff p.S t.S)), ?_⟩
  change flip (symmDiff p.S t.S) p = t
  ext i
  · exact hp
  · rw [memFlip, Finset.mem_symmDiff, hp]
    have := t.le i
    have := p.le i
    rw [hp] at this
    by_cases h1 : i ∈ p.S <;> by_cases h2 : i ∈ t.S <;> simp_all

/-- The points of level at least `0` whose bit at position `j ≤ 0` is `b`. -/
def half (j : ℤ) (b : Bool) : Set Pt := {p | 0 ≤ p.lvl ∧ decide (j ∈ p.S) = b}

theorem isOpenHalf {j : ℤ} (hj : j ≤ 0) (b : Bool) : IsOpen (half j b) := by
  refine isOpenOf (t := {m : ℤ | 0 ≤ m} ×ˢ ((fun f : ℤ → Bool ↦ f j) ⁻¹' {b})) (fun p q h hp ↦ ?_)
    ((isOpen_discrete _).prod ((isOpen_discrete {b}).preimage (continuous_apply j))) rfl
  refine ⟨hp.1.trans h.1, ?_⟩
  rw [← hp.2]
  exact decide_eq_decide.2 (h.2 j (hj.trans hp.1))

/-- The space is not locally connected. -/
theorem notLocallyConnectedSpace : ¬ LocallyConnectedSpace Pt := by
  intro hlc
  let x : Pt := ⟨0, ∅, by simp⟩
  have hU : IsOpen {p : Pt | 0 ≤ p.lvl} :=
    isOpenOf (t := {m : ℤ | 0 ≤ m} ×ˢ univ) (fun p q h hp ↦ le_trans hp h.1)
      ((isOpen_discrete _).prod isOpen_univ) (by ext p; simp [code])
  obtain ⟨V, hVU, hV, hxV, hVc⟩ :=
    (locallyConnectedSpace_iff_subsets_isOpen_isConnected.1 hlc) x _
      (hU.mem_nhds (show x ∈ {p : Pt | 0 ≤ p.lvl} from le_refl (0 : ℤ)))
  obtain ⟨-, t, ht, rfl⟩ := isOpenIff.1 hV
  let y (k : ℕ) : Pt := ⟨0, {-((k : ℤ) + 1)}, fun i hi ↦ by rw [Finset.mem_singleton.1 hi]; omega⟩
  have hlim : Tendsto (fun k ↦ code (y k)) atTop (𝓝 (code x)) := by
    refine tendsto_const_nhds.prodMk_nhds (tendsto_pi_nhds.2 fun i ↦ ?_)
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_ge_atTop i.natAbs] with k hk
    change decide (i ∈ (∅ : Finset ℤ)) = decide (i ∈ ({-((k : ℤ) + 1)} : Finset ℤ))
    simp only [Finset.mem_singleton, Finset.notMem_empty, decide_false, eq_comm (a := false),
      decide_eq_false_iff_not]
    omega
  obtain ⟨k, hk⟩ := (hlim.eventually (ht.mem_nhds hxV)).exists
  let j : ℤ := -((k : ℤ) + 1)
  have hj : j ≤ 0 := by omega
  obtain ⟨z, hzV, hz1, hz2⟩ := hVc.isPreconnected (half j false) (half j true) (isOpenHalf hj _)
    (isOpenHalf hj _) (fun p hp ↦ by
      by_cases h : j ∈ p.S
      · exact Or.inr ⟨hVU hp, by simp [h]⟩
      · exact Or.inl ⟨hVU hp, by simp [h]⟩)
    ⟨x, hxV, le_rfl, by simp [x]⟩ ⟨y k, hk, le_rfl, by simp [y, j]⟩
  exact Bool.false_ne_true (hz1.2.symm.trans hz2.2)

end TopologyByExample.HistoryTree
