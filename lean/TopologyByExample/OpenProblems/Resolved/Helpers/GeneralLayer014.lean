/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

import Mathlib.Topology.ShrinkingLemma
import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer016
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer017
public import Mathlib.Topology.UnitInterval
import TopologyByExample.Theorems.PolishSpacesBrouwerDim

/-!
# `TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer014`

DAG-level domain-clustered bundle of 1 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp0508/Cube.lean
section _Consolidated_001

/-!
# Fixed points from controlled extensions on faces

Associate a coordinate to each member of a finite open cover. Shrinking the cover
gives a map to the upper surface of the cube, with each positive coordinate
witnessing membership. Fill the faces one dimension at a time to give an approximate
left inverse. The upper surface is a retract of the cube, so Brouwer gives
approximate fixed points.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0508

variable {ι Y : Type}

private theorem continuousOn_finset {X : Type} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (u : ι → Set X) (s : Finset ι) (hc : ∀ i ∈ s, IsClosed (u i))
    (hf : ∀ i ∈ s, ContinuousOn f (u i)) : ContinuousOn f (⋃ i ∈ s, u i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | @insert i s _ ih =>
    simp only [Finset.mem_insert, forall_eq_or_imp] at hc hf
    rw [Finset.set_biUnion_insert]
    exact hf.1.union_of_isClosed (ih hc.2 hf.2) hc.1 (isClosed_biUnion_finset hc.2)

private theorem rim_union [DecidableEq ι] (s : Finset ι) :
    rim s = ⋃ i ∈ s, face (s.erase i) := by
  ext x
  constructor
  · rintro ⟨⟨hx, j, hj, he⟩, i, hi, hz⟩
    have hn : j ≠ i := by
      rintro rfl
      exact zero_ne_one (hz.symm.trans he)
    refine mem_iUnion₂.mpr ⟨i, hi, ?_, j, Finset.mem_erase.mpr ⟨hn, hj⟩, he⟩
    intro l hl
    by_cases h : l = i
    · exact h.symm ▸ hz
    · exact hx _ fun h' ↦ hl (Finset.mem_erase.mpr ⟨h, h'⟩)
  · intro h
    obtain ⟨i, hi, hx, j, hj, he⟩ := mem_iUnion₂.mp h
    exact ⟨⟨fun l hl ↦ hx _ (fun hm ↦ hl (Finset.mem_of_mem_erase hm)), j,
      Finset.mem_of_mem_erase hj, he⟩, i, hi, hx i (Finset.notMem_erase _ _)⟩

private theorem retract [Fintype ι] [Nonempty ι] :
    ∃ r : (ι → I) → ι → I, Continuous r ∧ (∀ x, r x ∈ face Finset.univ) ∧
      EqOn r id (face Finset.univ) := by
  let m (x : ι → I) := Finset.univ.sup' Finset.univ_nonempty (fun i ↦ (x i).val)
  have hc : Continuous m := Continuous.finset_sup'_apply (f := fun i (x : ι → I) ↦ (x i).val)
    Finset.univ_nonempty (fun i _ ↦ (continuous_apply i).subtypeVal)
  have hle (x : ι → I) (i : ι) : (x i).val ≤ m x :=
    Finset.le_sup' (fun j ↦ (x j).val) (Finset.mem_univ i)
  have h1 (x : ι → I) : m x ≤ 1 :=
    Finset.sup'_le _ _ fun i _ ↦ (x i).property.2
  let r (x : ι → I) (i : ι) : I :=
    ⟨(x i).val + (1 - m x), add_nonneg (x i).property.1 (sub_nonneg.mpr (h1 x)),
      by linarith [hle x i]⟩
  refine ⟨r, continuous_pi fun i ↦ ?_, ?_, ?_⟩
  · exact ((continuous_apply i).subtypeVal.add (continuous_const.sub hc)).subtype_mk _
  · intro x
    obtain ⟨i, hi, he⟩ := Finset.exists_mem_eq_sup' (s := Finset.univ)
      Finset.univ_nonempty (fun j ↦ (x j).val)
    refine ⟨by simp, i, hi, Subtype.ext ?_⟩
    change (x i).val + (1 - m x) = 1
    change m x = (x i).val at he
    linarith
  · rintro x ⟨_, i, _, hi⟩
    have hm : m x = 1 := le_antisymm (h1 x) (by simpa [hi] using hle x i)
    refine funext fun j ↦ Subtype.ext ?_
    change (x j).val + (1 - m x) = (x j).val
    rw [hm, sub_self, add_zero]

variable [MetricSpace Y]

private theorem weights [Fintype ι] {U : ι → Set Y} (ho : ∀ i, IsOpen (U i))
    (hcov : ∀ y, ∃ i, y ∈ U i) :
    ∃ p : Y → ι → I, Continuous p ∧ (∀ y, p y ∈ face Finset.univ) ∧
      ∀ y i, p y i ≠ 0 → y ∈ U i := by
  obtain ⟨V, hv, hcl, hs⟩ := exists_subset_iUnion_closed_subset isClosed_univ ho
    (fun _ _ ↦ toFinite _) (fun y _ ↦ mem_iUnion.mpr (hcov y))
  choose q hq0 hq1 hq using fun i ↦ exists_continuous_zero_one_of_isClosed
    (ho i).isClosed_compl (hcl i) (disjoint_compl_left.mono_right (hs i))
  refine ⟨fun y i ↦ ⟨q i y, hq i y⟩, continuous_pi fun i ↦ (q i).continuous.subtype_mk _,
    ?_, ?_⟩
  · intro y
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hv (mem_univ y))
    exact ⟨by simp, i, Finset.mem_univ _, Subtype.ext (hq1 i hi)⟩
  · exact fun y i hn ↦ by_contra fun h ↦ hn (Subtype.ext (hq0 i h))

/-- A face of size `k` controls distance to each point common to its cover members. -/
def Controlled (U : ι → Set Y) (r : ℕ → ℝ) (s : Finset ι) (f : (ι → I) → Y) : Prop :=
  ContinuousOn f (face s) ∧
    ∀ x ∈ face s, ∀ z, (∀ i ∈ s, z ∈ U i) → dist (f x) z ≤ r s.card

/-- A sufficient extension condition on the positive-dimensional faces. -/
def Fill (U : ι → Set Y) (r : ℕ → ℝ) : Prop :=
  ∀ s : Finset ι, 2 ≤ s.card → ∀ f : (ι → I) → Y, ContinuousOn f (rim s) →
    (∀ x ∈ rim s, ∀ z, (∀ i ∈ s, z ∈ U i) → dist (f x) z ≤ r (s.card - 1)) →
    ∃ g : (ι → I) → Y, ContinuousOn g (face s) ∧ EqOn g f (rim s) ∧
      ∀ x ∈ face s, ∀ z, (∀ i ∈ s, z ∈ U i) → dist (g x) z ≤ r s.card

private theorem step {U : ι → Set Y} {r : ℕ → ℝ}
    (hv : ∀ i, ∃ y, ∀ z ∈ U i, dist y z ≤ r 1) (he : Fill U r)
    {k : ℕ} {f : (ι → I) → Y} (hf : ∀ s : Finset ι, s.card ≤ k → Controlled U r s f)
    (s : Finset ι) (hs : s.card ≤ k + 1) :
    ∃ g : (ι → I) → Y, Controlled U r s g ∧
      ∀ t : Finset ι, t.card ≤ k + 1 → s ≠ t → EqOn g f (face s ∩ face t) := by
  classical
  by_cases h : s.card ≤ k
  · exact ⟨f, hf s h, fun _ _ _ ↦ eqOn_refl _ _⟩
  have hcard : s.card = k + 1 := by omega
  have overlap (t : Finset ι) (ht : t.card ≤ k + 1) (hne : s ≠ t) :
      face s ∩ face t ⊆ rim s := by
    intro x hx
    refine ⟨hx.1, ?_⟩
    by_contra hn
    exact hne (Finset.eq_of_subset_of_card_le
      (fun i hi ↦ by_contra fun hni ↦ hn ⟨i, hi, hx.2.1 i hni⟩) (hcard.symm ▸ ht))
  by_cases h1 : s.card = 1
  · obtain ⟨i, rfl⟩ := Finset.card_eq_one.mp h1
    obtain ⟨y, hy⟩ := hv i
    refine ⟨fun _ ↦ y, ⟨continuousOn_const, fun _ _ z hz ↦ ?_⟩, ?_⟩
    · exact h1.symm ▸ hy z (hz _ (Finset.mem_singleton_self i))
    · intro t ht hne x hx
      obtain ⟨⟨_, j, hj, hj1⟩, l, hl, hl0⟩ := overlap t ht hne hx
      rw [Finset.mem_singleton.mp hj] at hj1
      rw [Finset.mem_singleton.mp hl] at hl0
      exact (zero_ne_one (hl0.symm.trans hj1)).elim
  have herase (i) (hi : i ∈ s) : (s.erase i).card ≤ k := by
    rw [Finset.card_erase_of_mem hi, hcard, Nat.add_sub_cancel]
  have hc : ContinuousOn f (rim s) := by
    rw [rim_union]
    exact continuousOn_finset _ _ (fun _ _ ↦ isClosed_face _)
      (fun i hi ↦ (hf _ (herase i hi)).1)
  have hb : ∀ x ∈ rim s, ∀ z, (∀ i ∈ s, z ∈ U i) → dist (f x) z ≤ r (s.card - 1) := by
    rw [rim_union]
    intro x hx z hz
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hx
    rw [← Finset.card_erase_of_mem hi]
    exact (hf _ (herase i hi)).2 x hxi z fun j hj ↦ hz j (Finset.mem_of_mem_erase hj)
  obtain ⟨g, hg, hgf, hctrl⟩ := he s (by omega) f hc hb
  exact ⟨g, ⟨hg, hctrl⟩, fun t ht hne ↦ hgf.mono (overlap t ht hne)⟩

private theorem extend_all [Nonempty Y] {U : ι → Set Y} {r : ℕ → ℝ}
    (hv : ∀ i, ∃ y, ∀ z ∈ U i, dist y z ≤ r 1) (he : Fill U r) (k : ℕ) :
    ∃ f : (ι → I) → Y, ∀ s : Finset ι, s.card ≤ k → Controlled U r s f := by
  classical
  induction k with
  | zero =>
    refine ⟨fun _ ↦ Classical.arbitrary Y, fun s hs ↦ ?_⟩
    have heq := Finset.card_eq_zero.mp (Nat.eq_zero_of_le_zero hs)
    subst s
    simp [Controlled, face]
  | succ k ih =>
    obtain ⟨f, hf⟩ := ih
    choose g hg ho using step hv he hf
    let Q (x : ι → I) := ∃ s : Finset ι, s.card ≤ k + 1 ∧ x ∈ face s
    let q (x : ι → I) := if h : Q x then g h.choose h.choose_spec.1 x else f x
    refine ⟨q, fun s hs ↦ ?_⟩
    have eq : EqOn q (g s hs) (face s) := by
      intro x hx
      have h : Q x := ⟨s, hs, hx⟩
      simp only [q, dite_eq_left h]
      by_cases heq : h.choose = s
      · exact congrArg (fun a : {t : Finset ι // t.card ≤ k + 1} ↦ g a.val a.property x)
          (show (⟨h.choose, h.choose_spec.1⟩ : {t : Finset ι // t.card ≤ k + 1}) =
            ⟨s, hs⟩ from Subtype.ext heq)
      · exact (ho _ h.choose_spec.1 s hs heq ⟨h.choose_spec.2, hx⟩).trans
          (ho _ hs _ h.choose_spec.1 (Ne.symm heq) ⟨hx, h.choose_spec.2⟩).symm
    refine ⟨(hg s hs).1.congr eq, fun x hx z hz ↦ ?_⟩
    rw [eq hx]
    exact (hg s hs).2 x hx z hz

/-- Compact metric spaces admitting arbitrarily accurate controlled extensions
on the faces associated to finite open covers have the fixed-point property. -/
theorem fixedPoint_of_faces [CompactSpace Y] [Nonempty Y]
    (h : ∀ ε : ℝ, 0 < ε → ∃ (ι : Type) (_ : Finite ι) (U : ι → Set Y) (r : ℕ → ℝ),
      (∀ i, IsOpen (U i)) ∧ (∀ y, ∃ i, y ∈ U i) ∧ (∀ k, r k ≤ ε) ∧
      (∀ i, ∃ y, ∀ z ∈ U i, dist y z ≤ r 1) ∧ Fill U r) :
    HasFixedPointProperty Y := by
  classical
  intro f hf
  apply fixedPoint_of_approx hf
  intro ε hε
  obtain ⟨ι, hi, U, r, ho, hcov, hr, hv, he⟩ := h ε hε
  let : Fintype ι := Fintype.ofFinite ι
  let : Nonempty ι := (hcov (Classical.arbitrary Y)).nonempty
  obtain ⟨p, hp, htop, hsupp⟩ := weights ho hcov
  obtain ⟨q, hq⟩ := extend_all hv he (Fintype.card ι)
  obtain ⟨R, hR, hRtop, hRid⟩ := retract (ι := ι)
  have hqR := (hq Finset.univ (Finset.card_le_univ _)).1.comp_continuous hR hRtop
  have hb : HasFixedPointProperty (ι → I) :=
    fixedPoint_of_homeomorph (Homeomorph.piCongrLeft (Y := fun _ ↦ I) (Fintype.equivFin ι))
      (PolishSpaces.fixedPointProperty_fin_unitInterval _).out
  obtain ⟨x, hx⟩ := hb (p ∘ f ∘ (q ∘ R)) (hp.comp (hf.comp hqR))
  let y := q (R x)
  change p (f y) = x at hx
  have heq : y = q (p (f y)) := by
    change q (R x) = _
    rw [← hx]
    exact congrArg q (hRid (htop _))
  let s := Finset.univ.filter (fun i ↦ p (f y) i ≠ 0)
  have hs : p (f y) ∈ face s := by
    obtain ⟨i, hi, h1⟩ := (htop (f y)).2
    exact ⟨fun j hj ↦ by_contra fun hn ↦ hj (Finset.mem_filter.mpr ⟨Finset.mem_univ j, hn⟩),
      i, Finset.mem_filter.mpr ⟨hi, h1 ▸ one_ne_zero⟩, h1⟩
  refine ⟨y, ?_⟩
  nth_rw 1 [heq]
  exact ((hq s (Finset.card_le_univ s)).2 _ hs _ fun i hi ↦
    hsupp _ _ (Finset.mem_filter.mp hi).2).trans (hr _)

end TopologyByExample.OpenProblems.Solutions.TbeOp0508

end

end _Consolidated_001
