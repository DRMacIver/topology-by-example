/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FanTests
public import Mathlib.Topology.ShrinkingLemma

/-!
# Covers and separation on trees of test fans

Label points by finite sets of cover indices. A shrinking on each arm allows
the labels at its ends to be prescribed. Copying the label at a test limit
to all sufficiently late feet preserves local finiteness at that limit.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology
open TopologyByExample.SequentialBridge TopologyByExample.UniformUltrafilterOmegaOne
open TopologyByExample.BiconnectedBridge

namespace TopologyByExample.FanTests.Tree

variable {J : Type} [System J]

private theorem arm_inj (w : TreeOf J) (t : TestOf J) (n : ℕ) : Function.Injective (arm w t n) := by
  intro x y h
  unfold arm at h
  split at h <;> split at h <;> simp_all

instance : T1Space (TreeOf J) where
  t1 x := by
    apply isOpen_compl_iff.mp
    constructor
    · intro w t n
      rw [preimage_compl]
      exact ((Set.subsingleton_singleton.preimage (arm_inj w t n)).isClosed).isOpen_compl
    · intro w t _
      have hi : Function.Injective (feet w t) := by
        intro m n h
        simpa [feet_eq] using h
      rw [← Nat.cofinite_eq_atTop]
      exact mem_cofinite.mpr (by
        change {n | feet w t n ∈ ({x} : Set (TreeOf J))ᶜ}ᶜ.Finite
        exact ((Set.finite_singleton x).preimage hi.injOn).subset fun _ h ↦ not_not.mp h)

private theorem closed_gdelta {F : Set (TreeOf J)} (hF : IsClosed F) : IsGδ F := by
  classical
  choose V ho hv using fun w t n ↦
    (hF.preimage (continuous_arm w t n)).isGδ.eq_iInter_nat
  let U (k : ℕ) : Set (TreeOf J) := {x | match x with
    | apex i => apex i ∈ F
    | child w z => child w z ∈ F
    | inner w t n z => k < n ∨ z.val ∈ V w t n (k - n)}
  have hop (k : ℕ) : IsOpen (U k) := by
    constructor
    · intro w t n
      let A := if k < n then univ else V w t n (k - n)
      have ha : IsOpen A := by
        unfold A
        split
        · exact isOpen_univ
        · exact ho _ _ _ _
      by_cases h : child w (t.u n) ∈ F
      · suffices arm w t n ⁻¹' U k = A by rwa [this]
        ext z
        by_cases e : z = q
        · subst z
          have hq : q ∈ arm w t n ⁻¹' F := by simpa
          rw [hv] at hq
          simp [U, h, A, mem_iInter.mp hq (k - n)]
        · by_cases hkn : k < n <;> simp [U, arm, e, A, hkn]
      · suffices arm w t n ⁻¹' U k = A \ {q} by rw [this]; exact ha.sdiff isClosed_singleton
        ext z
        by_cases e : z = q
        · subst z; simp [U, h]
        · by_cases hkn : k < n <;> simp [U, arm, e, A, hkn]
    · intro w t _
      filter_upwards [eventually_gt_atTop k] with n hn
      rw [feet_eq]
      exact Or.inl hn
  refine isGδ_iff_eq_iInter_nat.mpr ⟨U, hop, ?_⟩
  ext x
  rw [mem_iInter]
  cases x with
  | apex i => simp [U]
  | child w z => simp [U]
  | inner w t n z =>
    rw [← arm_inner w t n z]
    change z.val ∈ arm w t n ⁻¹' F ↔ _
    rw [hv, mem_iInter, arm_inner]
    constructor
    · exact fun h k ↦ Or.inr (h _)
    · intro h k
      have e : k + n < n ∨ z.val ∈ V w t n (k + n - n) := h (k + n)
      simpa using e

private abbrev Bag (ι : Type) := {D : Set ι // D.Finite ∧ D.Nonempty}

@[ext] private structure Label (ι : Type) where
  lo : Bag ι
  hi : Set ι
  fin : hi.Finite
  sub : lo.val ⊆ hi

variable {ι : Type}

private def flat (D : Bag ι) : Label ι := ⟨D, D.val, D.property.1, Subset.rfl⟩

private theorem patch (U : ι → Set Z) (ho : ∀ i, IsOpen (U i))
    (hc : ∀ z, ∃ i, z ∈ U i) (P Q : Bag ι) (hp : ∀ i ∈ P.val, p ∈ U i)
    (hq : ∀ i ∈ Q.val, q ∈ U i) :
    ∃ f : Z → Label ι, f p = flat P ∧ f q = flat Q ∧
      (∀ z i, i ∈ (f z).hi → z ∈ U i) ∧
      (∀ i, IsOpen {z | i ∈ (f z).lo.val}) ∧
      (∀ K, IsOpen {z | (f z).hi ⊆ K}) := by
  classical
  let W (D : Bag ι) : Set Z :=
    {z | (∀ i ∈ D.val, z ∈ U i) ∧ (z = p → D = P) ∧ (z = q → D = Q)}
  have wo (D : Bag ι) : IsOpen (W D) := by
    apply isOpen_iff_mem_nhds.mpr
    rintro z ⟨hz, a, b⟩
    have h₁ : ∀ᶠ y in 𝓝 z, y = p → D = P := by
      by_cases e : z = p
      · exact Eventually.of_forall fun _ _ ↦ a e
      · filter_upwards [isOpen_ne.mem_nhds e] with _ h using fun h' ↦ (h h').elim
    have h₂ : ∀ᶠ y in 𝓝 z, y = q → D = Q := by
      by_cases e : z = q
      · exact Eventually.of_forall fun _ _ ↦ b e
      · filter_upwards [isOpen_ne.mem_nhds e] with _ h using fun h' ↦ (h h').elim
    exact ((eventually_all_finite D.property.1).mpr fun i hi ↦
      (ho i).mem_nhds (hz i hi)).and (h₁.and h₂)
  have wc : ⋃ D, W D = univ := by
    apply iUnion_eq_univ_iff.mpr
    intro z
    by_cases a : z = p
    · subst z; exact ⟨P, hp, fun _ ↦ rfl, fun e ↦ (p_ne_q e).elim⟩
    by_cases b : z = q
    · subst z; exact ⟨Q, hq, fun e ↦ (a e).elim, fun _ ↦ rfl⟩
    obtain ⟨i, hi⟩ := hc z
    exact ⟨⟨{i}, finite_singleton i, singleton_nonempty i⟩, by simpa,
      fun e ↦ (a e).elim, fun e ↦ (b e).elim⟩
  obtain ⟨R, ro, rc, rf, rs⟩ := precise_refinement W wo wc
  obtain ⟨V, vc, vo, vs⟩ := exists_iUnion_eq_closure_subset ro rf.point_finite rc
  have vf : LocallyFinite (fun D ↦ closure (V D)) := rf.subset vs
  have vw (D) : closure (V D) ⊆ W D := (vs D).trans (rs D)
  let L (z : Z) : Set ι := ⋃ (D : Bag ι) (_ : z ∈ V D), D.val
  let H (z : Z) : Set ι := ⋃ (D : Bag ι) (_ : z ∈ closure (V D)), D.val
  have sub (z) : L z ⊆ H z := by
    intro i hi
    obtain ⟨D, h, hi⟩ := mem_iUnion₂.mp hi
    exact mem_iUnion₂.mpr ⟨D, subset_closure h, hi⟩
  have fin (z) : (H z).Finite :=
    (vf.point_finite z).biUnion fun D _ ↦ D.property.1
  have ne (z) : (L z).Nonempty := by
    obtain ⟨D, hd⟩ := iUnion_eq_univ_iff.mp vc z
    obtain ⟨i, hi⟩ := D.property.2
    exact ⟨i, mem_iUnion₂.mpr ⟨D, hd, hi⟩⟩
  let f (z : Z) : Label ι := ⟨⟨L z, (fin z).subset (sub z), ne z⟩, H z, fin z, sub z⟩
  have endpoint (x : Z) (B : Bag ι) (hb : ∀ D, x ∈ W D → D = B) : f x = flat B := by
    have bl : B.val ⊆ L x := by
      obtain ⟨D, hd⟩ := iUnion_eq_univ_iff.mp vc x
      rw [← hb D (vw D (subset_closure hd))]
      exact fun _ hi ↦ mem_iUnion₂.mpr ⟨D, hd, hi⟩
    have hb' : H x ⊆ B.val := by
      intro i hi
      obtain ⟨D, hd, hi⟩ := mem_iUnion₂.mp hi
      rwa [← hb D (vw D hd)]
    exact Label.ext (Subtype.ext ((sub x).trans hb' |>.antisymm bl))
      (hb'.antisymm (bl.trans (sub x)))
  refine ⟨f, endpoint p P (fun _ h ↦ h.2.1 rfl), endpoint q Q (fun _ h ↦ h.2.2 rfl),
    ?_, ?_, ?_⟩
  · intro z i hi
    obtain ⟨D, hd, hi⟩ := mem_iUnion₂.mp hi
    exact (vw D hd).1 i hi
  · intro i
    apply isOpen_iff_mem_nhds.mpr
    intro z hz
    obtain ⟨D, hd, hi⟩ := mem_iUnion₂.mp hz
    exact mem_of_superset ((vo D).mem_nhds hd) fun _ h ↦ mem_iUnion₂.mpr ⟨D, h, hi⟩
  · intro K
    apply isOpen_iff_mem_nhds.mpr
    intro z hz
    filter_upwards [vf.iInter_compl_mem_nhds (fun _ ↦ isClosed_closure) z] with y hy
    intro i hi
    obtain ⟨D, hd, hi⟩ := mem_iUnion₂.mp hi
    have hd' : z ∈ closure (V D) := by
      by_contra hn
      exact mem_iInter₂.mp hy D hn hd
    exact hz (mem_iUnion₂.mpr ⟨D, hd', hi⟩)

private def assign (seed : (TreeOf J) → Label ι)
    (a : TreeOf J → TestOf J → ℕ → Label ι → Z → Label ι) :
    (TreeOf J) → Label ι
  | apex i => seed (apex i)
  | child w z => seed (child w z)
  | inner w t n z => a w t n (by
      classical
      exact if hx : Defect t.x then seed (child w ⟨t.x, hx⟩)
        else if h : ∃ i, evalAt i = t.x then seed (apex h.choose) else assign seed a w) z.val

private theorem assign_inner (seed : (TreeOf J) → Label ι)
    (a : TreeOf J → TestOf J → ℕ → Label ι → Z → Label ι)
    (w : TreeOf J) (t : TestOf J) (n : ℕ) (z : {x : Z // x ≠ q}) :
    assign seed a (inner w t n z) = a w t n (assign seed a (point w t.x)) z.val := by
  rw [assign]
  unfold point
  split <;> simp [assign]
  split <;> simp [assign]

private theorem labels (U : ι → Set (TreeOf J)) (ho : ∀ i, IsOpen (U i)) (hc : ⋃ i, U i = univ) :
    ∃ f : (TreeOf J) → Label ι, (∀ x i, i ∈ (f x).hi → x ∈ U i) ∧
      (∀ i, IsOpen {x | i ∈ (f x).lo.val}) ∧ (∀ K, IsOpen {x | (f x).hi ⊆ K}) := by
  classical
  choose s hs using iUnion_eq_univ_iff.mp hc
  let B (x : (TreeOf J)) : Bag ι := ⟨{s x}, finite_singleton _, singleton_nonempty _⟩
  have hb (x) : ∀ i ∈ (B x).val, x ∈ U i := by simpa [B] using hs x
  let P (x : (TreeOf J)) (c : Label ι) : Bag ι :=
    if ∀ i ∈ c.lo.val, x ∈ U i then c.lo else B x
  have hp (x c) : ∀ i ∈ (P x c).val, x ∈ U i := by
    unfold P
    split
    · assumption
    · exact hb x
  choose a ap aq au al ah using fun w t n c ↦
    patch (fun i ↦ arm w t n ⁻¹' U i) (fun i ↦ (ho i).preimage (continuous_arm w t n))
      (fun z ↦ ⟨s (arm w t n z), hs _⟩)
      (P (feet w t n) c) (B (child w (t.u n))) (hp _ _)
      (by simpa only [mem_preimage, arm_q] using hb (child w (t.u n)))
  let f := assign (fun x ↦ flat (B x)) a
  have fa (w t n z) : f (arm w t n z) = a w t n (f (point w t.x)) z := by
    by_cases e : z = q
    · subst z
      rw [arm_q, aq]
      rfl
    · rw [show arm w t n z = inner w t n ⟨z, e⟩ from arm_inner w t n ⟨z, e⟩]
      exact assign_inner _ _ _ _ _ _
  have good (x : (TreeOf J)) : ∀ i ∈ (f x).hi, x ∈ U i := by
    cases x with
    | apex i => exact hb _
    | child w z => exact hb _
    | inner w t n z =>
      rw [← arm_inner w t n z, fa]
      exact au _ _ _ _ _
  have ev (w : TreeOf J) (t : TestOf J) :
      ∀ᶠ n in atTop, f (feet w t n) = flat (f (point w t.x)).lo := by
    let c := f (point w t.x)
    have h : ∀ᶠ n in atTop, ∀ i ∈ c.lo.val, feet w t n ∈ U i :=
      (eventually_all_finite c.lo.property.1).mpr fun i hi ↦
        (tendsto_feet w t).eventually ((ho i).eventually_mem (good _ i (c.sub hi)))
    filter_upwards [h] with n hn
    unfold feet at *
    rw [fa, ap, show P (arm w t n p) c = c.lo from ite_eq_left hn]
  refine ⟨f, good, fun i ↦ ⟨?_, ?_⟩, fun K ↦ ⟨?_, ?_⟩⟩
  · intro w t n
    simp only [preimage_ofPred_eq, fa]
    exact al _ _ _ _ _
  · intro w t h
    filter_upwards [ev w t] with n hn
    rw [hn]
    exact h
  · intro w t n
    simp only [preimage_ofPred_eq, fa]
    exact ah _ _ _ _ _
  · intro w t h
    filter_upwards [ev w t] with n hn
    rw [hn]
    exact (f (point w t.x)).sub.trans h

instance : ParacompactSpace (TreeOf J) where
  locallyFinite_refinement ι U ho hc := by
    obtain ⟨f, good, lo, hi⟩ := labels U ho hc
    refine ⟨ι, fun i ↦ {x | i ∈ (f x).lo.val}, lo,
      iUnion_eq_univ_iff.mpr (fun x ↦ (f x).lo.property.2), ?_,
      fun i ↦ ⟨i, fun x h ↦ good x i ((f x).sub h)⟩⟩
    intro x
    refine ⟨_, (hi (f x).hi).mem_nhds (show (f x).hi ⊆ (f x).hi from Subset.rfl),
      (f x).fin.subset ?_⟩
    rintro i ⟨y, hy, h⟩
    exact h ((f y).sub hy)

instance : PerfectlyNormalSpace (TreeOf J) where
  closed_gdelta _ h := closed_gdelta h
  normal S T hS hT hd := by
    let U : Bool → Set (TreeOf J) := fun b ↦ if b then Tᶜ else Sᶜ
    have ho (b) : IsOpen (U b) := by
      cases b
      · exact hS.isOpen_compl
      · exact hT.isOpen_compl
    have hc : ⋃ b, U b = univ := by
      apply iUnion_eq_univ_iff.mpr
      intro x
      by_cases h : x ∈ S
      · exact ⟨true, fun g ↦ Set.disjoint_left.mp hd h g⟩
      · exact ⟨false, h⟩
    obtain ⟨f, good, lo, hi⟩ := labels U ho hc
    refine ⟨_, _, lo true, hi {false}, ?_, ?_, ?_⟩
    · intro x hx
      obtain ⟨b, hb⟩ := (f x).lo.property.2
      cases b
      · exact ((show x ∉ S from good _ _ ((f x).sub hb)) hx).elim
      · exact hb
    · intro x hx b hb
      cases b
      · exact rfl
      · exact ((show x ∉ T from good _ _ hb) hx).elim
    · exact Set.disjoint_left.mpr fun x h g ↦
        Bool.noConfusion (show true = false from g ((f x).sub h))

end TopologyByExample.FanTests.Tree
