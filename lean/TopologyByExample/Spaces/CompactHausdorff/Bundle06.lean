/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.Order.Archimedean.Real.Basic
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Data.Nat.Pairing
import Mathlib.Order.ConditionallyCompleteLattice.WithTop
public import Mathlib.Order.WellFounded
public import Mathlib.Order.WellFoundedSet
public import Mathlib.Topology.Compactification.OnePoint.Basic
import Mathlib.Topology.Compactification.StoneCech
public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.ExtremallyDisconnected
import Mathlib.Topology.Order.Compact
public import Mathlib.Topology.Order.Real
import Mathlib.Topology.Order.WithTop
import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Theorems.CompactHausdorff.Bundle03
public import TopologyByExample.Theorems.CompactHausdorffClasses
import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.General.Bundle02
import TopologyByExample.Theorems.General.Bundle04
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle01
import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.Separation
import TopologyByExample.Theorems.SetTheoretic.Bundle07

/-!
# `TopologyByExample.Spaces.CompactHausdorff.Bundle06`

Consolidated from 2 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.CompactHausdorffCorsonNonEberlein
section _Consolidated_001

/-!
# Todorčević's ZFC Corson non-Eberlein compactum

This file constructs in `Type` (`Type 0`) a ZFC example of a Corson compact Hausdorff space that is
not Eberlein compact, following Todorčević's tree-space construction (`σT` for a non-special tree
`T` with no uncountable branches), realized completely elementarily without ordinals:

* `TopologyByExample.TodorcevicCorsonCompact.T`: the tree of subsets `s ⊆ ℝ × ℝ` on which `Prod.fst`
  is injective and `Prod.fst '' s` is well-ordered and bounded above in `ℝ`, ordered by
  end-extension on the first coordinate.
* `TopologyByExample.TodorcevicCorsonCompact.Space`: the closed subspace of `T → Bool` consisting
  of all downward-closed chains in `T`.
* `TopologyByExample.TodorcevicCorsonCompact.corsonCompactSpace`: every chain in `T` is countable,
  so `f ↦ (fun t ↦ if f.val t then 1 else 0)` embeds `Space` into the Σ-product `Σ(ℝ^T)`.
* `TopologyByExample.TodorcevicCorsonCompact.not_eberleinCompactSpace`: any `c₀(Γ)`-embedding yields
  a `σ`-point-finite `T₀`-separating family of clopen sets (each depending on finitely many
  coordinates of `T`), from which a diagonal recursion produces a limit node `t_ω` and uncountably
  many immediate extensions `t_ω ∪ {(R, r)}` that contradict point-finiteness.
* Proofs of the remaining study properties of `Space` (cardinality and weight `≤ 𝔠`,
  zero-dimensional, Fréchet–Urysohn, sequential, countably tight, radial, sequentially compact,
  nontrivial convergent sequence; not finite, countable, metrizable, separable, ccc, first
  countable, `βℕ`-containing, perfectly normal, hereditarily separable, scattered, extremally
  disconnected, F-space, linearly orderable, dyadic, or connected).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal TopologicalSpace Function

namespace TopologyByExample.TodorcevicCorsonCompact

/-! ### The tree `T` of real-labeled bounded well-ordered subsets of `ℝ` -/

/-- The tree `T : Type` of subsets `s ⊆ ℝ × ℝ` on which `Prod.fst` is injective and whose first
projection is well-ordered and bounded above in `ℝ`. -/
def T : Type :=
  { s : Set (ℝ × ℝ) // s.InjOn Prod.fst ∧ (Prod.fst '' s).IsWF ∧ BddAbove (Prod.fst '' s) }

/-- End-extension order on `T`: `s ≤ t` iff `s ⊆ t` and every first coordinate in `s` is strictly
smaller than every first coordinate in `t \ s`. -/
instance instPartialOrderT : PartialOrder T where
  le s t := s.val ⊆ t.val ∧ ∀ p ∈ s.val, ∀ q ∈ t.val \ s.val, p.1 < q.1
  le_refl s := ⟨Subset.rfl, fun _ _ _ hq ↦ False.elim (hq.2 hq.1)⟩
  le_trans s t u hst htu := ⟨hst.1.trans htu.1, fun p hp q hq ↦ by
    by_cases hqt : q ∈ t.val
    · exact hst.2 p hp q ⟨hqt, hq.2⟩
    · exact htu.2 p (hst.1 hp) q ⟨hq.1, hqt⟩⟩
  le_antisymm s t hst hts := Subtype.ext (Subset.antisymm hst.1 hts.1)

/-- `T` is a tree: any two predecessors of a common node `w` are comparable. -/
theorem tree_comparable {u v w : T} (hu : u ≤ w) (hv : v ≤ w) : u ≤ v ∨ v ≤ u := by
  by_cases huv : u.val ⊆ v.val
  · exact Or.inl ⟨huv, fun p hp q hq ↦ hu.2 p hp q ⟨hv.1 hq.1, hq.2⟩⟩
  · right
    rw [not_subset] at huv
    obtain ⟨q₀, hq₀u, hq₀v⟩ := huv
    have hvu : v.val ⊆ u.val := by
      intro p hpv
      by_contra hpu
      have h1 : p.1 < q₀.1 := hv.2 p hpv q₀ ⟨hu.1 hq₀u, hq₀v⟩
      have h2 : q₀.1 < p.1 := hu.2 q₀ hq₀u p ⟨hv.1 hpv, hpu⟩
      exact lt_asymm h1 h2
    exact ⟨hvu, fun p hp q hq ↦ hv.2 p hp q ⟨hu.1 hq.1, hq.2⟩⟩

/-- The root `∅` of `T`. -/
def emptyNode : T :=
  ⟨∅, injOn_empty Prod.fst, by simp, by simp⟩

/-- Every node of `T` extends `emptyNode`. -/
theorem emptyNode_le (t : T) : emptyNode ≤ t :=
  ⟨empty_subset _, fun _ hp ↦ False.elim hp⟩

/-- Immediate one-point extension of `t : T` by `(x, y)` strictly above all first coordinates of
`t`. -/
def extend (t : T) (x y : ℝ) (hx : ∀ p ∈ t.val, p.1 < x) : T :=
  ⟨insert (x, y) t.val, by
    refine ⟨?_, ?_, ?_⟩
    · intro p hp q hq hpq
      rcases mem_insert_iff.1 hp with rfl | hpt <;> rcases mem_insert_iff.1 hq with rfl | hqt
      · rfl
      · have hlt : q.1 < x := hx q hqt
        have heq : x = q.1 := hpq
        exact False.elim (lt_irrefl x (heq ▸ hlt))
      · have hlt : p.1 < x := hx p hpt
        have heq : p.1 = x := hpq
        exact False.elim (lt_irrefl x (heq ▸ hlt))
      · exact t.property.1 hpt hqt hpq
    · rw [image_insert_eq]
      exact (t.property.2.1).insert x
    · rw [image_insert_eq]
      obtain ⟨M, hM⟩ := t.property.2.2
      refine ⟨max x M, ?_⟩
      rintro a (hax | ha)
      · rw [hax]
        exact le_max_left x M
      · exact (hM ha).trans (le_max_right x M)⟩

/-- Every node `t` lies below `extend t x y hx`. -/
theorem le_extend (t : T) (x y : ℝ) (hx : ∀ p ∈ t.val, p.1 < x) : t ≤ extend t x y hx :=
  ⟨subset_insert _ _, fun p hp q hq ↦ by
    rcases mem_insert_iff.1 hq.1 with rfl | hqt
    · exact hx p hp
    · exact False.elim (hq.2 hqt)⟩

/-- `extend t x y hx` is strictly greater than `t`. -/
theorem ne_extend (t : T) (x y : ℝ) (hx : ∀ p ∈ t.val, p.1 < x) : t ≠ extend t x y hx := by
  intro h
  have hmem : (x, y) ∈ t.val := by
    have : (x, y) ∈ (extend t x y hx).val := mem_insert _ _
    rwa [← h] at this
  exact lt_irrefl x (hx (x, y) hmem)

/-- The predecessors of `extend t x y hx` are precisely the predecessors of `t` together with
`extend t x y hx` itself. -/
theorem le_extend_iff {t : T} {x y : ℝ} {hx : ∀ p ∈ t.val, p.1 < x} {s : T} :
    s ≤ extend t x y hx ↔ s ≤ t ∨ s = extend t x y hx := by
  constructor
  · intro hs
    by_cases hxy : (x, y) ∈ s.val
    · right
      apply Subtype.ext
      apply Subset.antisymm hs.1
      rintro p (rfl | hpt)
      · exact hxy
      · by_contra hps
        have h1 : x < p.1 := hs.2 (x, y) hxy p ⟨mem_insert_of_mem _ hpt, hps⟩
        exact lt_asymm h1 (hx p hpt)
    · left
      have hsub : s.val ⊆ t.val := fun p hp ↦ by
        rcases mem_insert_iff.1 (hs.1 hp) with rfl | hpt
        · exact False.elim (hxy hp)
        · exact hpt
      exact ⟨hsub, fun p hp q hq ↦ hs.2 p hp q ⟨mem_insert_of_mem _ hq.1, hq.2⟩⟩
  · rintro (hst | rfl)
    · exact hst.trans (le_extend t x y hx)
    · exact le_rfl

/-- Varying the second coordinate `y` in `extend t x y hx` is injective. -/
theorem extend_injective_snd (t : T) (x : ℝ) (hx : ∀ p ∈ t.val, p.1 < x) :
    Injective (fun y : ℝ ↦ extend t x y hx) := by
  intro y₁ y₂ h
  have h' : (extend t x y₁ hx).val = (extend t x y₂ hx).val := congrArg Subtype.val h
  have hmem : (x, y₁) ∈ (extend t x y₂ hx).val := h' ▸ mem_insert (x, y₁) t.val
  rcases mem_insert_iff.1 hmem with heq | hpt
  · exact (Prod.mk.inj heq).2
  · exact False.elim (lt_irrefl x (hx (x, y₁) hpt))

/-- Singleton node `{(x, y)}` in `T`. -/
def singleNode (x y : ℝ) : T :=
  extend emptyNode x y (fun _ hp ↦ False.elim hp)

/-- Distinct singleton nodes are incomparable in `T`. -/
theorem singleNode_not_le {x₁ y₁ x₂ y₂ : ℝ} (hne : (x₁, y₁) ≠ (x₂, y₂)) :
    ¬(singleNode x₁ y₁ ≤ singleNode x₂ y₂) := by
  intro hle
  have hmem : (x₁, y₁) ∈ (singleNode x₂ y₂).val := hle.1 (mem_insert _ _)
  rcases mem_insert_iff.1 hmem with heq | hempty
  · exact hne heq
  · exact hempty

/-! ### Countability of well-ordered subsets of `ℝ` and chains in `T` -/

/-- Every well-ordered subset of `ℝ` is countable. -/
private theorem isWF_real_countable {P : Set ℝ} (hP : P.IsWF) : P.Countable := by
  classical
  let P₀ : Set ℝ := { x ∈ P | ∃ y ∈ P, x < y }
  have hdiff_sub : (P \ P₀).Subsingleton := by
    intro x hx y hy
    rcases lt_trichotomy x y with hlt | rfl | hgt
    · exact False.elim (hx.2 ⟨hx.1, y, hy.1, hlt⟩)
    · rfl
    · exact False.elim (hy.2 ⟨hy.1, x, hx.1, hgt⟩)
  have hrat : ∀ x : P₀, ∃ q : ℚ, x.val < (q : ℝ) ∧ ∀ y ∈ P, x.val < y → (q : ℝ) < y := by
    intro x
    let S : Set ℝ := { y ∈ P | x.val < y }
    have hSne : S.Nonempty := x.property.2
    have hSwf : S.IsWF := hP.mono fun _ hy ↦ hy.1
    let m : ℝ := hSwf.min hSne
    have hmS : m ∈ S := hSwf.min_mem hSne
    obtain ⟨q, hxq, hqm⟩ := exists_rat_btwn hmS.2
    refine ⟨q, hxq, fun y hyP hxy ↦ lt_of_lt_of_le hqm (hSwf.min_le hSne ⟨hyP, hxy⟩)⟩
  choose q hq_lt hq_ub using hrat
  have hq_inj : Injective q := by
    intro x y hxy
    apply Subtype.ext
    rcases lt_trichotomy x.val y.val with hlt | heq | hgt
    · have h1 : (q x : ℝ) < y.val := hq_ub x y.val y.property.1 hlt
      have h2 : y.val < (q y : ℝ) := hq_lt y
      rw [hxy] at h1
      exact False.elim (lt_asymm h1 h2)
    · exact heq
    · have h1 : (q y : ℝ) < x.val := hq_ub y x.val x.property.1 hgt
      have h2 : x.val < (q x : ℝ) := hq_lt x
      rw [hxy] at h2
      exact False.elim (lt_asymm h1 h2)
  have hP₀c : P₀.Countable := Set.countable_coe_iff.1 (hq_inj.countable)
  have hPun : P = P₀ ∪ (P \ P₀) := by
    ext x
    constructor
    · intro hx
      by_cases hx0 : x ∈ P₀
      · exact Or.inl hx0
      · exact Or.inr ⟨hx, hx0⟩
    · rintro (hx | hx)
      · exact hx.1
      · exact hx.1
  rw [hPun]
  exact hP₀c.union hdiff_sub.countable

/-- For any chain `C ⊆ T`, the union of the first projections of its members is well-ordered. -/
theorem chain_fst_isWF {C : Set T} (hC : ∀ s ∈ C, ∀ t ∈ C, s ≤ t ∨ t ≤ s) :
    (Prod.fst '' ⋃ s ∈ C, s.val).IsWF := by
  rw [Set.isWF_iff_no_descending_seq]
  intro f hf
  by_contra hmem
  have h0 : f 0 ∈ Prod.fst '' ⋃ s ∈ C, s.val := hmem 0
  rcases h0 with ⟨p₀, hp₀, hp₀eq⟩
  rcases mem_iUnion₂.1 hp₀ with ⟨s₀, hs₀C, hp₀s₀⟩
  have hsub : ∀ n, f n ∈ Prod.fst '' s₀.val := by
    intro n
    rcases hmem n with ⟨p, hp, hpeq⟩
    rcases mem_iUnion₂.1 hp with ⟨t, htC, hpt⟩
    rcases hC t htC s₀ hs₀C with hts | hst
    · exact ⟨p, hts.1 hpt, hpeq⟩
    · by_cases hps₀ : p ∈ s₀.val
      · exact ⟨p, hps₀, hpeq⟩
      · have hlt : p₀.1 < p.1 := hst.2 p₀ hp₀s₀ p ⟨hpt, hps₀⟩
        have hle : f n ≤ f 0 := hf.antitone (Nat.zero_le n)
        rw [← hp₀eq, ← hpeq] at hle
        exact False.elim (not_lt_of_ge hle hlt)
  exact (Set.isWF_iff_no_descending_seq.1 s₀.property.2.1) f hf hsub

/-- Every chain in `T` is countable. -/
theorem chain_countable {C : Set T} (hC : ∀ s ∈ C, ∀ t ∈ C, s ≤ t ∨ t ≤ s) : C.Countable := by
  classical
  let U : Set (ℝ × ℝ) := ⋃ s ∈ C, s.val
  let P : Set ℝ := Prod.fst '' U
  have hPwf : P.IsWF := chain_fst_isWF hC
  have hPc : P.Countable := isWF_real_countable hPwf
  let C₀ : Set T := { s ∈ C | ∃ t ∈ C, s ≤ t ∧ s ≠ t }
  have hdiff_sub : (C \ C₀).Subsingleton := by
    intro s hs t ht
    rcases hC s hs.1 t ht.1 with hst | hts
    · by_contra hne
      exact hs.2 ⟨hs.1, t, ht.1, hst, hne⟩
    · by_contra hne
      exact ht.2 ⟨ht.1, s, hs.1, hts, Ne.symm hne⟩
  have hne_diff : ∀ s : C₀, (P \ Prod.fst '' s.val.val).Nonempty := by
    intro s
    obtain ⟨t, htC, hst, hne⟩ := s.property.2
    have hnot : ¬(t.val ⊆ s.val.val) := fun hsub ↦
      hne (Subtype.ext (Subset.antisymm hst.1 hsub))
    rw [not_subset] at hnot
    obtain ⟨q, hqt, hqs⟩ := hnot
    refine ⟨q.1, ⟨q, mem_iUnion₂.2 ⟨t, htC, hqt⟩, rfl⟩, ?_⟩
    rintro ⟨p, hps, hpq⟩
    exact lt_irrefl q.1 (hpq ▸ hst.2 p hps q ⟨hqt, hqs⟩)
  let m : C₀ → P := fun s ↦
    let hwf : (P \ Prod.fst '' s.val.val).IsWF := hPwf.mono sdiff_subset
    ⟨hwf.min (hne_diff s), (hwf.min_mem (hne_diff s)).1⟩
  have hm_not : ∀ s : C₀, (m s).val ∉ Prod.fst '' s.val.val := fun s ↦
    ((hPwf.mono sdiff_subset).min_mem (hne_diff s)).2
  have hm_le : ∀ (s : C₀) (x : ℝ), x ∈ P \ Prod.fst '' s.val.val → (m s).val ≤ x := fun s _ hx ↦
    (hPwf.mono sdiff_subset).min_le (hne_diff s) hx
  have hm_inj : Injective m := by
    intro s t hst_eq
    apply Subtype.ext
    rcases hC s.val s.property.1 t.val t.property.1 with hst | hts
    · by_contra hne
      have hmem_t : (m s).val ∈ Prod.fst '' t.val.val := by
        have hnot : ¬(t.val.val ⊆ s.val.val) := fun hsub ↦
          hne (Subtype.ext (Subset.antisymm hst.1 hsub))
        rw [not_subset] at hnot
        obtain ⟨q, hqt, hqs⟩ := hnot
        have hqdiff : q.1 ∈ P \ Prod.fst '' s.val.val := by
          refine ⟨⟨q, mem_iUnion₂.2 ⟨t.val, t.property.1, hqt⟩, rfl⟩, ?_⟩
          rintro ⟨p, hps, hpq⟩
          exact lt_irrefl q.1 (hpq ▸ hst.2 p hps q ⟨hqt, hqs⟩)
        have hmq : (m s).val ≤ q.1 := hm_le s q.1 hqdiff
        rcases (m s).property with ⟨r, hrU, hreq⟩
        rcases mem_iUnion₂.1 hrU with ⟨u, huC, hru⟩
        rcases hC u huC t.val t.property.1 with hut | htu
        · exact ⟨r, hut.1 hru, hreq⟩
        · by_cases hrt : r ∈ t.val.val
          · exact ⟨r, hrt, hreq⟩
          · have hlt : q.1 < r.1 := htu.2 q hqt r ⟨hru, hrt⟩
            rw [hreq] at hlt
            exact False.elim (not_lt_of_ge hmq hlt)
      rw [hst_eq] at hmem_t
      exact hm_not t hmem_t
    · by_contra hne
      have hmem_s : (m t).val ∈ Prod.fst '' s.val.val := by
        have hnot : ¬(s.val.val ⊆ t.val.val) := fun hsub ↦
          hne (Subtype.ext (Subset.antisymm hsub hts.1))
        rw [not_subset] at hnot
        obtain ⟨q, hqs, hqt⟩ := hnot
        have hqdiff : q.1 ∈ P \ Prod.fst '' t.val.val := by
          refine ⟨⟨q, mem_iUnion₂.2 ⟨s.val, s.property.1, hqs⟩, rfl⟩, ?_⟩
          rintro ⟨p, hpt, hpq⟩
          exact lt_irrefl q.1 (hpq ▸ hts.2 p hpt q ⟨hqs, hqt⟩)
        have hmq : (m t).val ≤ q.1 := hm_le t q.1 hqdiff
        rcases (m t).property with ⟨r, hrU, hreq⟩
        rcases mem_iUnion₂.1 hrU with ⟨u, huC, hru⟩
        rcases hC u huC s.val s.property.1 with hus | hsu
        · exact ⟨r, hus.1 hru, hreq⟩
        · by_cases hrs : r ∈ s.val.val
          · exact ⟨r, hrs, hreq⟩
          · have hlt : q.1 < r.1 := hsu.2 q hqs r ⟨hru, hrs⟩
            rw [hreq] at hlt
            exact False.elim (not_lt_of_ge hmq hlt)
      rw [← hst_eq] at hmem_s
      exact hm_not s hmem_s
  have hPcoe : Countable P := Set.countable_coe_iff.2 hPc
  have hC₀c : C₀.Countable := Set.countable_coe_iff.1 (hm_inj.countable)
  have hCun : C = C₀ ∪ (C \ C₀) := by
    ext s
    constructor
    · intro hs
      by_cases hs0 : s ∈ C₀
      · exact Or.inl hs0
      · exact Or.inr ⟨hs, hs0⟩
    · rintro (hs | hs)
      · exact hs.1
      · exact hs.1
  rw [hCun]
  exact hC₀c.union hdiff_sub.countable

/-! ### The compact space `Space` of downward-closed chains in `T` -/

/-- The predicate defining downward-closed chains in `T` as indicator functions `T → Bool`. -/
def IsChainDown (f : T → Bool) : Prop :=
  (∀ s t, f s = true → f t = true → s ≤ t ∨ t ≤ s) ∧
    (∀ s t, f t = true → s ≤ t → f s = true)

/-- The set of downward-closed chains is closed in the Cantor cube `T → Bool`. -/
theorem isClosed_isChainDown : IsClosed { f : T → Bool | IsChainDown f } := by
  have heq : { f : T → Bool | IsChainDown f } =
      (⋂ s : T, ⋂ t : T, { f : T → Bool | f s = true → f t = true → s ≤ t ∨ t ≤ s }) ∩
      (⋂ s : T, ⋂ t : T, { f : T → Bool | f t = true → s ≤ t → f s = true }) := by
    ext f
    simp [IsChainDown]
  rw [heq]
  refine (isClosed_iInter fun s ↦ isClosed_iInter fun t ↦ ?_).inter
    (isClosed_iInter fun s ↦ isClosed_iInter fun t ↦ ?_)
  · by_cases h : s ≤ t ∨ t ≤ s
    · have hset : { f : T → Bool | f s = true → f t = true → s ≤ t ∨ t ≤ s } = Set.univ := by
        ext f
        simp [h]
      rw [hset]
      exact isClosed_univ
    · have hset : { f : T → Bool | f s = true → f t = true → s ≤ t ∨ t ≤ s } =
          ({ f : T → Bool | f s = true } ∩ { f : T → Bool | f t = true })ᶜ := by
        ext f
        cases hfs : f s <;> cases hft : f t <;> simp [h, hfs, hft]
      rw [hset]
      have ho1 : IsOpen { f : T → Bool | f s = true } :=
        show IsOpen ((fun f : T → Bool ↦ f s) ⁻¹' {true}) from
          (isOpen_discrete ({true} : Set Bool)).preimage (continuous_apply s)
      have ho2 : IsOpen { f : T → Bool | f t = true } :=
        show IsOpen ((fun f : T → Bool ↦ f t) ⁻¹' {true}) from
          (isOpen_discrete ({true} : Set Bool)).preimage (continuous_apply t)
      exact (ho1.inter ho2).isClosed_compl
  · by_cases h : s ≤ t
    · have hset : { f : T → Bool | f t = true → s ≤ t → f s = true } =
          ({ f : T → Bool | f t = true } ∩ { f : T → Bool | f s = false })ᶜ := by
        ext f
        cases hfs : f s <;> cases hft : f t <;> simp [h, hfs, hft]
      rw [hset]
      have ho1 : IsOpen { f : T → Bool | f t = true } :=
        show IsOpen ((fun f : T → Bool ↦ f t) ⁻¹' {true}) from
          (isOpen_discrete ({true} : Set Bool)).preimage (continuous_apply t)
      have ho2 : IsOpen { f : T → Bool | f s = false } :=
        show IsOpen ((fun f : T → Bool ↦ f s) ⁻¹' {false}) from
          (isOpen_discrete ({false} : Set Bool)).preimage (continuous_apply s)
      exact (ho1.inter ho2).isClosed_compl
    · have hset : { f : T → Bool | f t = true → s ≤ t → f s = true } = Set.univ := by
        ext f
        simp [h]
      rw [hset]
      exact isClosed_univ

/-- Todorčević's Corson non-Eberlein compactum `Space : Type`: the closed subspace of `T → Bool`
consisting of all downward-closed chains in `T`. -/
abbrev Space : Type :=
  { f : T → Bool // IsChainDown f }

/-- `Space` is compact as a closed subspace of the Cantor cube `T → Bool`. -/
instance instCompactSpaceSpace : CompactSpace Space :=
  isCompact_iff_compactSpace.1 isClosed_isChainDown.isCompact

/-- `Space` is compact. -/
theorem compactSpace : CompactSpace Space := inferInstance

/-- `Space` is Hausdorff. -/
theorem t2Space : T2Space Space := inferInstance

/-- `Space` is zero-dimensional. -/
theorem zeroDimensionalSpace : ZeroDimensionalSpace Space := inferInstance

/-- `Space` is nonempty (it contains the empty chain). -/
theorem nonempty : Nonempty Space :=
  ⟨⟨fun _ ↦ false, fun _ _ h ↦ False.elim (Bool.false_ne_true h),
    fun _ _ h ↦ False.elim (Bool.false_ne_true h)⟩⟩

/-- The principal downward-closed chain `{ s : T | s ≤ t }` in `Space`. -/
def principal (t : T) : Space := by
  classical
  exact ⟨fun s ↦ decide (s ≤ t),
    fun s₁ s₂ h₁ h₂ ↦ tree_comparable (of_decide_eq_true h₁) (of_decide_eq_true h₂),
    fun s₁ s₂ h₂ h₁₂ ↦ decide_eq_true (h₁₂.trans (of_decide_eq_true h₂))⟩

/-- The strict principal downward-closed chain `{ s : T | s ≤ t ∧ s ≠ t }` in `Space`. -/
def strictPrincipal (t : T) : Space := by
  classical
  exact ⟨fun s ↦ decide (s ≤ t ∧ s ≠ t),
    fun s₁ s₂ h₁ h₂ ↦ tree_comparable (of_decide_eq_true h₁).1 (of_decide_eq_true h₂).1,
    fun s₁ s₂ h₂ h₁₂ ↦ decide_eq_true ⟨h₁₂.trans (of_decide_eq_true h₂).1, fun heq ↦
      (of_decide_eq_true h₂).2 (le_antisymm (of_decide_eq_true h₂).1 (heq ▸ h₁₂))⟩⟩

/-- Evaluating `principal t` at `s`. -/
theorem principal_apply (t s : T) : (principal t).val s = true ↔ s ≤ t := by
  classical
  simp [principal]

/-- Evaluating `strictPrincipal t` at `s`. -/
theorem strictPrincipal_apply (t s : T) : (strictPrincipal t).val s = true ↔ s ≤ t ∧ s ≠ t := by
  classical
  simp [strictPrincipal]

/-- `principal t` and `strictPrincipal t` differ at `t`. -/
theorem principal_ne_strictPrincipal (t : T) : principal t ≠ strictPrincipal t := by
  intro h
  have h1 : (principal t).val t = true := (principal_apply t t).2 le_rfl
  have h2 : (strictPrincipal t).val t = true := by rwa [← h]
  exact ((strictPrincipal_apply t t).1 h2).2 rfl

/-- `principal t` and `strictPrincipal t` agree at every coordinate `u ≠ t`. -/
theorem principal_eq_strictPrincipal_of_ne {t u : T} (hu : u ≠ t) :
    (principal t).val u = (strictPrincipal t).val u := by
  cases h1 : (principal t).val u <;> cases h2 : (strictPrincipal t).val u
  · rfl
  · exact False.elim (Bool.false_ne_true (h1.symm.trans
      ((principal_apply t u).2 ((strictPrincipal_apply t u).1 h2).1)))
  · exact False.elim (Bool.false_ne_true (h2.symm.trans
      ((strictPrincipal_apply t u).2 ⟨(principal_apply t u).1 h1, hu⟩)))
  · rfl

/-- The strict principal chain of an immediate extension `extend t x y hx` equals `principal t`. -/
theorem strictPrincipal_extend (t : T) (x y : ℝ) (hx : ∀ p ∈ t.val, p.1 < x) :
    strictPrincipal (extend t x y hx) = principal t := by
  apply Subtype.ext
  funext s
  cases h1 : (strictPrincipal (extend t x y hx)).val s <;> cases h2 : (principal t).val s
  · rfl
  · have hle : s ≤ t := (principal_apply t s).1 h2
    have hne : s ≠ extend t x y hx := fun heq ↦
      ne_extend t x y hx (le_antisymm (le_extend t x y hx) (heq ▸ hle))
    have htrue : (strictPrincipal (extend t x y hx)).val s = true :=
      (strictPrincipal_apply _ s).2 ⟨hle.trans (le_extend t x y hx), hne⟩
    exact False.elim (Bool.false_ne_true (h1.symm.trans htrue))
  · rcases (strictPrincipal_apply _ s).1 h1 with ⟨hle, hne⟩
    rcases le_extend_iff.1 hle with hst | rfl
    · exact False.elim (Bool.false_ne_true (h2.symm.trans ((principal_apply t s).2 hst)))
    · exact False.elim (hne rfl)
  · rfl

/-! ### `Space` is Corson compact -/

/-- `Space` is Corson compact: the indicator map into `T → ℝ` is a closed embedding whose image
lies in the Σ-product `Σ(ℝ^T)` because every chain in `T` is countable. -/
theorem corsonCompactSpace : CorsonCompactSpace Space := by
  refine ⟨⟨inferInstance, inferInstance, T, fun f t ↦ if f.val t then (1 : ℝ) else 0, ?_, ?_⟩⟩
  · have hcont : Continuous (fun f : Space ↦ fun t : T ↦ if f.val t then (1 : ℝ) else 0) := by
      refine continuous_pi fun t ↦ ?_
      have heval : Continuous (fun f : Space ↦ f.val t) :=
        (continuous_apply t).comp continuous_subtypeVal
      have hbool : Continuous (fun b : Bool ↦ if b then (1 : ℝ) else 0) :=
        continuous_of_discreteTopology
      exact hbool.comp heval
    have hinj : Injective (fun f : Space ↦ fun t : T ↦ if f.val t then (1 : ℝ) else 0) := by
      intro f g hfg
      apply Subtype.ext
      funext t
      have ht := congrFun hfg t
      cases hf : f.val t <;> cases hg : g.val t <;> simp [hf, hg] at ht ⊢
    exact (hcont.isClosedEmbedding hinj).isEmbedding
  · intro f
    have hsupp : { t : T | (if f.val t then (1 : ℝ) else 0) ≠ 0 } = { t : T | f.val t = true } := by
      ext t
      cases h : f.val t <;> simp [h]
    rw [hsupp]
    exact chain_countable fun s hs t ht ↦ f.property.1 s t hs ht

/-! ### `Space` is not Eberlein compact -/

section NotEberlein

/-- Basic cylinder neighbourhood in `Space` determined by a finite set of coordinates `S`. -/
private def cyl (x : Space) (S : Finset T) : Set Space :=
  { y : Space | ∀ t ∈ S, y.val t = x.val t }

private theorem isOpen_cyl (x : Space) (S : Finset T) : IsOpen (cyl x S) := by
  have heq : cyl x S = ⋂ t ∈ S, { y : Space | y.val t = x.val t } := by
    ext y
    simp [cyl]
  rw [heq]
  refine isOpen_biInter_finset fun t _ ↦ ?_
  have heval : Continuous (fun y : Space ↦ y.val t) :=
    (continuous_apply t).comp continuous_subtypeVal
  exact show IsOpen ((fun y : Space ↦ y.val t) ⁻¹' {x.val t}) from
    (isOpen_discrete ({x.val t} : Set Bool)).preimage heval

private theorem exists_cyl_subset {U : Set Space} (hUo : IsOpen U) {x : Space} (hxU : x ∈ U) :
    ∃ S : Finset T, cyl x S ⊆ U := by
  rw [isOpen_induced_iff] at hUo
  obtain ⟨W, hWo, rfl⟩ := hUo
  obtain ⟨S, u, hu, hSu⟩ := isOpen_pi_iff.1 hWo x.val hxU
  refine ⟨S, fun y hy ↦ hSu fun t ht ↦ ?_⟩
  change y.val t ∈ u t
  rw [hy t ht]
  exact (hu t ht).2

/-- A valid rational window `(p₁, p₂, q₂, q₁, σ)` with `0 < p₁ < p₂ < q₂ < q₁`. -/
private abbrev RatWindow : Type :=
  { c : ℚ × ℚ × ℚ × ℚ × Bool //
    0 < c.1 ∧ c.1 < c.2.1 ∧ c.2.1 < c.2.2.1 ∧ c.2.2.1 < c.2.2.2.1 }

private theorem nonempty_ratWindow : Nonempty RatWindow :=
  ⟨⟨(1, 2, 3, 4, true), by norm_num⟩⟩

/-- From an embedding `e : Space → (Γ → ℝ)` into `c₀(Γ)`, extract a `σ`-point-finite
`T₀`-separating family of clopen sets `V γ n` depending only on finite coordinate sets `D γ n`. -/
private theorem exists_clopen_family_of_eberlein {Γ : Type} {e : Space → (Γ → ℝ)}
    (he : IsEmbedding e) (hc0 : ∀ (x : Space) (ε : ℝ), 0 < ε → { γ : Γ | ε ≤ |e x γ| }.Finite) :
    ∃ (V : Γ → ℕ → Set Space) (D : Γ → ℕ → Finset T),
      (∀ γ n x y, (∀ t ∈ D γ n, x.val t = y.val t) → (x ∈ V γ n ↔ y ∈ V γ n)) ∧
      (∀ x n, { γ : Γ | x ∈ V γ n }.Finite) ∧
      (∀ x y : Space, x ≠ y →
        ∃ (n : ℕ) (γ : Γ), (x ∈ V γ n ∧ y ∉ V γ n) ∨ (y ∈ V γ n ∧ x ∉ V γ n)) := by
  classical
  have : Nonempty RatWindow := nonempty_ratWindow
  obtain ⟨enum, henum⟩ := exists_surjective_nat RatWindow
  let sgnVal : Bool → Space → Γ → ℝ := fun σ x γ ↦ if σ then e x γ else -(e x γ)
  have hcont_sgn : ∀ σ γ, Continuous (fun x : Space ↦ sgnVal σ x γ) := fun σ γ ↦ by
    have hbase : Continuous (fun x : Space ↦ e x γ) := (continuous_apply γ).comp he.continuous
    cases σ
    · exact hbase.neg
    · exact hbase
  have hex : ∀ (γ : Γ) (n : ℕ), ∃ (W : Set Space) (S : Finset T),
      (∀ x y, (∀ t ∈ S, x.val t = y.val t) → (x ∈ W ↔ y ∈ W)) ∧
      ({ x : Space | ((enum n).val.2.1 : ℝ) ≤ sgnVal (enum n).val.2.2.2.2 x γ ∧
          sgnVal (enum n).val.2.2.2.2 x γ ≤ ((enum n).val.2.2.1 : ℝ) } ⊆ W) ∧
      (W ⊆ { x : Space | ((enum n).val.1 : ℝ) < sgnVal (enum n).val.2.2.2.2 x γ ∧
          sgnVal (enum n).val.2.2.2.2 x γ < ((enum n).val.2.2.2.1 : ℝ) }) := by
    intro γ n
    let c := enum n
    let σ := c.val.2.2.2.2
    let K : Set Space := { x | (c.val.2.1 : ℝ) ≤ sgnVal σ x γ ∧ sgnVal σ x γ ≤ (c.val.2.2.1 : ℝ) }
    let U : Set Space := { x | (c.val.1 : ℝ) < sgnVal σ x γ ∧ sgnVal σ x γ < (c.val.2.2.2.1 : ℝ) }
    have hKc : IsClosed K :=
      (isClosed_le continuous_const (hcont_sgn σ γ)).inter
        (isClosed_le (hcont_sgn σ γ) continuous_const)
    have hUo : IsOpen U :=
      (isOpen_lt continuous_const (hcont_sgn σ γ)).inter
        (isOpen_lt (hcont_sgn σ γ) continuous_const)
    have hKU : K ⊆ U := fun x hx ↦
      ⟨lt_of_lt_of_le (Rat.cast_lt.2 c.property.2.1) hx.1,
       lt_of_le_of_lt hx.2 (Rat.cast_lt.2 c.property.2.2.2)⟩
    have hcyl : ∀ x : K, ∃ S : Finset T, cyl x.val S ⊆ U := fun x ↦
      exists_cyl_subset hUo (hKU x.property)
    choose S hS using hcyl
    have hcov : K ⊆ ⋃ x : K, cyl x.val (S x) := fun x hx ↦
      mem_iUnion.2 ⟨⟨x, hx⟩, fun _ _ ↦ rfl⟩
    obtain ⟨F, hFcov⟩ := hKc.isCompact.elim_finite_subcover (fun x : K ↦ cyl x.val (S x))
      (fun x ↦ isOpen_cyl x.val (S x)) hcov
    refine ⟨⋃ x ∈ F, cyl x.val (S x), F.biUnion S, ?_, hFcov, ?_⟩
    · intro x y hxy
      constructor <;> rintro hmem
      · rcases mem_iUnion₂.1 hmem with ⟨z, hzF, hxz⟩
        refine mem_iUnion₂.2 ⟨z, hzF, fun t ht ↦ ?_⟩
        rw [← hxy t (Finset.mem_biUnion.2 ⟨z, hzF, ht⟩), hxz t ht]
      · rcases mem_iUnion₂.1 hmem with ⟨z, hzF, hyz⟩
        refine mem_iUnion₂.2 ⟨z, hzF, fun t ht ↦ ?_⟩
        rw [hxy t (Finset.mem_biUnion.2 ⟨z, hzF, ht⟩), hyz t ht]
    · intro x hx
      rcases mem_iUnion₂.1 hx with ⟨z, _, hxz⟩
      exact hS z hxz
  choose V D hdep hKsub hUsub using hex
  refine ⟨V, D, hdep, ?_, ?_⟩
  · intro x n
    have hp1 : (0 : ℝ) < ((enum n).val.1 : ℝ) := Rat.cast_pos.2 (enum n).property.1
    refine (hc0 x ((enum n).val.1 : ℝ) hp1).subset fun γ hγ ↦ ?_
    have hlt : ((enum n).val.1 : ℝ) < sgnVal (enum n).val.2.2.2.2 x γ := (hUsub γ n hγ).1
    have hle : sgnVal (enum n).val.2.2.2.2 x γ ≤ |e x γ| := by
      cases (enum n).val.2.2.2.2
      · exact neg_le_abs (e x γ)
      · exact le_abs_self (e x γ)
    exact le_of_lt (lt_of_lt_of_le hlt hle)
  · intro x y hxy
    have hne : e x ≠ e y := fun h ↦ hxy (he.injective h)
    have hexγ : ∃ γ : Γ, e x γ ≠ e y γ := by
      by_contra hall
      push Not at hall
      exact hne (funext hall)
    obtain ⟨γ, hγ⟩ := hexγ
    have sep_of_ge : ∀ (a b : Space), e a γ ≠ e b γ → |e b γ| ≤ |e a γ| →
        ∃ n : ℕ, a ∈ V γ n ∧ b ∉ V γ n := by
      intro a b hab hle
      have ha_ne : e a γ ≠ 0 := by
        intro ha0
        rw [ha0, abs_zero] at hle
        exact hab (ha0.trans (abs_nonpos_iff.1 hle).symm)
      let σ : Bool := decide (0 < e a γ)
      have hv_pos : 0 < sgnVal σ a γ := by
        by_cases hpos : 0 < e a γ
        · simp [sgnVal, σ, hpos]
        · have hneg : e a γ < 0 := lt_of_le_of_ne (not_lt.1 hpos) ha_ne
          simp [sgnVal, σ, hpos, hneg]
      have hvw_ne : sgnVal σ a γ ≠ sgnVal σ b γ := by
        cases hσ : σ
        · simp only [sgnVal, Bool.false_eq_true, ↓reduceIte]
          exact fun h ↦ hab (neg_inj.1 h)
        · simp only [sgnVal, ↓reduceIte]
          exact hab
      let v : ℝ := sgnVal σ a γ
      let w : ℝ := sgnVal σ b γ
      let δ : ℝ := min (v / 2) (|v - w| / 2)
      have hδ_pos : 0 < δ := lt_min (half_pos hv_pos) (half_pos (abs_pos.2 (sub_ne_zero.2 hvw_ne)))
      have hδ_lt_v : 0 < v - δ := by
        have : δ ≤ v / 2 := min_le_left _ _
        linarith
      obtain ⟨p₁, hp₁_lo, hp₁_hi⟩ := exists_rat_btwn (show v - δ < v by linarith)
      obtain ⟨p₂, hp₂_lo, hp₂_hi⟩ := exists_rat_btwn hp₁_hi
      obtain ⟨q₂, hq₂_lo, hq₂_hi⟩ := exists_rat_btwn (show v < v + δ by linarith)
      obtain ⟨q₁, hq₁_lo, hq₁_hi⟩ := exists_rat_btwn hq₂_hi
      have hp₁_pos : (0 : ℚ) < p₁ := (Rat.cast_pos (K := ℝ)).1 (hδ_lt_v.trans hp₁_lo)
      let c : RatWindow :=
        ⟨(p₁, p₂, q₂, q₁, σ), hp₁_pos, (Rat.cast_lt (K := ℝ)).1 hp₂_lo,
          (Rat.cast_lt (K := ℝ)).1 (hp₂_hi.trans hq₂_lo), (Rat.cast_lt (K := ℝ)).1 hq₁_lo⟩
      obtain ⟨n, hn⟩ := henum c
      refine ⟨n, ?_, ?_⟩
      · apply hKsub γ n
        rw [hn]
        exact ⟨le_of_lt hp₂_hi, le_of_lt hq₂_lo⟩
      · intro hb
        have hbu := hUsub γ n hb
        rw [hn] at hbu
        have hw1 : v - δ < w := hp₁_lo.trans hbu.1
        have hw2 : w < v + δ := hbu.2.trans hq₁_hi
        have habs : |v - w| < δ := abs_sub_lt_iff.2 ⟨by linarith, by linarith⟩
        have hle2 : δ ≤ |v - w| / 2 := min_le_right _ _
        linarith
    rcases le_total |e y γ| |e x γ| with hle | hle
    · obtain ⟨n, hxV, hyV⟩ := sep_of_ge x y hγ hle
      exact ⟨n, γ, Or.inl ⟨hxV, hyV⟩⟩
    · obtain ⟨n, hyV, hxV⟩ := sep_of_ge y x hγ.symm hle
      exact ⟨n, γ, Or.inr ⟨hyV, hxV⟩⟩

/-- Given a finite set `F : Finset T` and a first coordinate `x : ℝ`, there exists `y : ℝ` such
that `(x, y)` belongs to no node in `F`. -/
private theorem exists_snd_avoiding (F : Finset T) (x : ℝ) :
    ∃ y : ℝ, ∀ u ∈ F, (x, y) ∉ u.val := by
  have hfin : (⋃ u ∈ F, { y : ℝ | (x, y) ∈ u.val }).Finite := by
    refine F.finite_toSet.biUnion fun u _ ↦ ?_
    refine Set.Subsingleton.finite fun y₁ hy₁ y₂ hy₂ ↦ ?_
    have heq := u.property.1 hy₁ hy₂ rfl
    exact (Prod.mk.inj heq).2
  have hinf : (Set.univ : Set ℝ).Infinite := Set.infinite_univ
  obtain ⟨y, _, hy⟩ := (hinf.sdiff hfin).nonempty
  exact ⟨y, fun u hu hmem ↦ hy (mem_iUnion₂.2 ⟨u, hu, hmem⟩)⟩

/-- State of the diagonal recursion refuting Eberlein compactness of `Space`. -/
private structure RecState (Γ : Type) where
  t : T
  a : ℝ
  b : ℝ
  hab : a < b
  ht : ∀ p ∈ t.val, p.1 < a
  F : Finset T
  hF_incomp : ∀ u ∈ F, ¬(u ≤ t) ∧ ¬(t ≤ u)

/-- Target predicate at stage `j` (with family index `n`) of the diagonal recursion. -/
private def GoodTarget {Γ : Type} (V : Γ → ℕ → Set Space) (st : RecState Γ) (n : ℕ)
    (s : T) (γ : Γ) : Prop :=
  st.t ≤ s ∧ (∀ p ∈ s.val, p.1 < (st.a + st.b) / 2) ∧
    principal s ∈ V γ n ∧ strictPrincipal s ∉ V γ n

/-- YES branch of one step of the diagonal recursion. -/
private def recStepYes {Γ : Type} (V : Γ → ℕ → Set Space) (D : Γ → ℕ → Finset T)
    (j : ℕ) (st : RecState Γ)
    (hgood : ∃ s γ, GoodTarget V st (Nat.unpair j).1 s γ) : RecState Γ := by
  classical
  let n : ℕ := (Nat.unpair j).1
  let m : ℝ := (st.a + st.b) / 2
  let s : T := Classical.choose hgood
  let γ : Γ := Classical.choose (Classical.choose_spec hgood)
  have hsg : GoodTarget V st n s γ := Classical.choose_spec (Classical.choose_spec hgood)
  let F' : Finset T := st.F ∪ (D γ n).filter (fun u ↦ ¬(u ≤ s))
  have hF'_not_le : ∀ u ∈ F', ¬(u ≤ s) := by
    intro u hu
    rcases Finset.mem_union.1 hu with huF | huD
    · intro hus
      rcases tree_comparable hus hsg.1 with hust | hstu
      · exact (st.hF_incomp u huF).1 hust
      · exact (st.hF_incomp u huF).2 hstu
    · exact (Finset.mem_filter.1 huD).2
  let y : ℝ := Classical.choose (exists_snd_avoiding F' m)
  have hy : ∀ u ∈ F', (m, y) ∉ u.val := Classical.choose_spec (exists_snd_avoiding F' m)
  let t' : T := extend s m y hsg.2.1
  exact
    { t := t'
      a := (m + st.b) / 2
      b := st.b
      hab := by dsimp [m]; linarith [st.hab]
      ht := fun p hp ↦ by
        rcases mem_insert_iff.1 hp with rfl | hps
        · change m < (m + st.b) / 2; dsimp [m]; linarith [st.hab]
        · exact (hsg.2.1 p hps).trans (by dsimp [m]; linarith [st.hab])
      F := F'
      hF_incomp := fun u hu ↦ ⟨fun hut' ↦ by
          rcases le_extend_iff.1 hut' with hus | heq
          · exact hF'_not_le u hu hus
          · exact hy u hu (heq ▸ mem_insert _ _),
        fun ht'u ↦ hy u hu (ht'u.1 (mem_insert _ _))⟩ }

/-- NO branch of one step of the diagonal recursion. -/
private def recStepNo {Γ : Type} (st : RecState Γ) : RecState Γ :=
  let m : ℝ := (st.a + st.b) / 2
  let q : ℝ := (st.a + m) / 2
  let y : ℝ := Classical.choose (exists_snd_avoiding st.F st.a)
  let hy : ∀ u ∈ st.F, (st.a, y) ∉ u.val :=
    Classical.choose_spec (exists_snd_avoiding st.F st.a)
  let t' : T := extend st.t st.a y st.ht
  { t := t'
    a := (st.a + q) / 2
    b := q
    hab := by dsimp [q, m]; linarith [st.hab]
    ht := fun p hp ↦ by
      rcases mem_insert_iff.1 hp with rfl | hpt
      · change st.a < (st.a + q) / 2; dsimp [q, m]; linarith [st.hab]
      · exact (st.ht p hpt).trans (by dsimp [q, m]; linarith [st.hab])
    F := st.F
    hF_incomp := fun u hu ↦ ⟨fun hut' ↦ by
        rcases le_extend_iff.1 hut' with hut | heq
        · exact (st.hF_incomp u hu).1 hut
        · exact hy u hu (heq ▸ mem_insert _ _),
      fun ht'u ↦ hy u hu (ht'u.1 (mem_insert _ _))⟩ }

/-- One step of the diagonal recursion. -/
private def recStep {Γ : Type} (V : Γ → ℕ → Set Space) (D : Γ → ℕ → Finset T)
    (j : ℕ) (st : RecState Γ) : RecState Γ :=
  @dite _ (∃ s γ, GoodTarget V st (Nat.unpair j).1 s γ) (Classical.propDecidable _)
    (fun hgood ↦ recStepYes V D j st hgood)
    (fun _ ↦ recStepNo st)

/-- The initial state of the diagonal recursion. -/
private def recInit (Γ : Type) : RecState Γ :=
  { t := emptyNode
    a := 0
    b := 1
    hab := zero_lt_one
    ht := fun _ hp ↦ False.elim hp
    F := ∅
    hF_incomp := fun _ hu ↦ False.elim (Finset.notMem_empty _ hu) }

/-- The recursive sequence of states. -/
private def recSeq {Γ : Type} (V : Γ → ℕ → Set Space) (D : Γ → ℕ → Finset T) : ℕ → RecState Γ
  | 0 => recInit Γ
  | j + 1 => recStep V D j (recSeq V D j)

private theorem recStep_le {Γ : Type} (V : Γ → ℕ → Set Space) (D : Γ → ℕ → Finset T)
    (j : ℕ) (st : RecState Γ) : st.t ≤ (recStep V D j st).t := by
  unfold recStep
  split_ifs with hgood
  · exact (Classical.choose_spec (Classical.choose_spec hgood)).1.trans
      (le_extend _ _ _ (Classical.choose_spec (Classical.choose_spec hgood)).2.1)
  · exact le_extend _ _ _ st.ht

private theorem recStep_a_le {Γ : Type} (V : Γ → ℕ → Set Space) (D : Γ → ℕ → Finset T)
    (j : ℕ) (st : RecState Γ) : st.a ≤ (recStep V D j st).a := by
  unfold recStep
  split_ifs
  · change st.a ≤ ((st.a + st.b) / 2 + st.b) / 2; linarith [st.hab]
  · change st.a ≤ (st.a + (st.a + (st.a + st.b) / 2) / 2) / 2; linarith [st.hab]

private theorem recStep_b_le {Γ : Type} (V : Γ → ℕ → Set Space) (D : Γ → ℕ → Finset T)
    (j : ℕ) (st : RecState Γ) : (recStep V D j st).b ≤ st.b := by
  unfold recStep
  split_ifs
  · exact le_rfl
  · change (st.a + (st.a + st.b) / 2) / 2 ≤ st.b; linarith [st.hab]

private theorem recSeq_t_mono {Γ : Type} (V : Γ → ℕ → Set Space) (D : Γ → ℕ → Finset T) :
    Monotone (fun j ↦ (recSeq V D j).t) :=
  monotone_nat_of_le_succ fun j ↦ recStep_le V D j (recSeq V D j)

private theorem recSeq_a_mono {Γ : Type} (V : Γ → ℕ → Set Space) (D : Γ → ℕ → Finset T) :
    Monotone (fun j ↦ (recSeq V D j).a) :=
  monotone_nat_of_le_succ fun j ↦ recStep_a_le V D j (recSeq V D j)

private theorem recSeq_b_anti {Γ : Type} (V : Γ → ℕ → Set Space) (D : Γ → ℕ → Finset T) :
    Antitone (fun j ↦ (recSeq V D j).b) :=
  antitone_nat_of_succ_le fun j ↦ recStep_b_le V D j (recSeq V D j)

private theorem recSeq_a_lt_b {Γ : Type} (V : Γ → ℕ → Set Space) (D : Γ → ℕ → Finset T)
    (j k : ℕ) : (recSeq V D j).a < (recSeq V D k).b := by
  have h1 : (recSeq V D j).a ≤ (recSeq V D (max j k)).a := recSeq_a_mono V D (le_max_left j k)
  have h2 : (recSeq V D (max j k)).a < (recSeq V D (max j k)).b := (recSeq V D (max j k)).hab
  have h3 : (recSeq V D (max j k)).b ≤ (recSeq V D k).b := recSeq_b_anti V D (le_max_right j k)
  exact lt_of_le_of_lt h1 (lt_of_lt_of_le h2 h3)

/-- The union limit node `t_ω = ⋃ j, (recSeq V D j).t` in `T`. -/
private def recLimit {Γ : Type} (V : Γ → ℕ → Set Space) (D : Γ → ℕ → Finset T) : T :=
  ⟨⋃ j : ℕ, (recSeq V D j).t.val, by
    refine ⟨?_, ?_, ?_⟩
    · intro p hp q hq hpq
      rcases mem_iUnion.1 hp with ⟨j, hpj⟩
      rcases mem_iUnion.1 hq with ⟨k, hqk⟩
      let m := max j k
      have hpm : p ∈ (recSeq V D m).t.val := (recSeq_t_mono V D (le_max_left j k)).1 hpj
      have hqm : q ∈ (recSeq V D m).t.val := (recSeq_t_mono V D (le_max_right j k)).1 hqk
      exact (recSeq V D m).t.property.1 hpm hqm hpq
    · have hC : ∀ s ∈ range (fun j ↦ (recSeq V D j).t),
          ∀ t ∈ range (fun j ↦ (recSeq V D j).t), s ≤ t ∨ t ≤ s := by
        rintro _ ⟨j, rfl⟩ _ ⟨k, rfl⟩
        rcases le_total j k with hjk | hkj
        · exact Or.inl (recSeq_t_mono V D hjk)
        · exact Or.inr (recSeq_t_mono V D hkj)
      have heq : (⋃ s ∈ range (fun j ↦ (recSeq V D j).t), s.val) =
          ⋃ j : ℕ, (recSeq V D j).t.val := by
        ext p
        simp
      rw [← heq]
      exact chain_fst_isWF hC
    · refine ⟨1, ?_⟩
      rintro _ ⟨p, hp, rfl⟩
      rcases mem_iUnion.1 hp with ⟨j, hpj⟩
      have h1 : p.1 < (recSeq V D j).a := (recSeq V D j).ht p hpj
      have h2 : (recSeq V D j).a < (recSeq V D 0).b := recSeq_a_lt_b V D j 0
      exact le_of_lt (h1.trans h2)⟩

private theorem recSeq_t_le_limit {Γ : Type} (V : Γ → ℕ → Set Space) (D : Γ → ℕ → Finset T)
    (j : ℕ) : (recSeq V D j).t ≤ recLimit V D := by
  refine ⟨subset_iUnion (fun k ↦ (recSeq V D k).t.val) j, fun p hp q hq ↦ ?_⟩
  rcases mem_iUnion.1 hq.1 with ⟨k, hqk⟩
  rcases le_total k j with hkj | hjk
  · exact False.elim (hq.2 ((recSeq_t_mono V D hkj).1 hqk))
  · exact (recSeq_t_mono V D hjk).2 p hp q ⟨hqk, hq.2⟩

/-- Properties extracted when stage `j` takes the YES branch. -/
private theorem recStep_yes_spec {Γ : Type} (V : Γ → ℕ → Set Space) (D : Γ → ℕ → Finset T)
    {j : ℕ} (hgood : ∃ s γ, GoodTarget V (recSeq V D j) (Nat.unpair j).1 s γ) :
    ∃ s γ, GoodTarget V (recSeq V D j) (Nat.unpair j).1 s γ ∧
      s ≤ (recSeq V D (j + 1)).t ∧ s ≠ (recSeq V D (j + 1)).t ∧
      ∀ u ∈ D γ (Nat.unpair j).1, ¬(u ≤ s) → u ∈ (recSeq V D (j + 1)).F := by
  classical
  let st := recSeq V D j
  let s := Classical.choose hgood
  let γ := Classical.choose (Classical.choose_spec hgood)
  have hsg : GoodTarget V st (Nat.unpair j).1 s γ :=
    Classical.choose_spec (Classical.choose_spec hgood)
  have hstep : recSeq V D (j + 1) = recStepYes V D j st hgood := by
    change @dite _ _ (Classical.propDecidable _) _ _ = _
    rw [dite_eq_left_of_eq_true (eq_true hgood)]
  refine ⟨s, γ, hsg, ?_, ?_, ?_⟩
  · rw [hstep]
    exact le_extend s _ _ hsg.2.1
  · rw [hstep]
    exact ne_extend s _ _ hsg.2.1
  · intro u huD hus
    rw [hstep]
    exact Finset.mem_union_right _ (Finset.mem_filter.2 ⟨huD, hus⟩)

/-- Properties extracted when stage `j` takes the NO branch. -/
private theorem recStep_no_b_lt_mid {Γ : Type} (V : Γ → ℕ → Set Space) (D : Γ → ℕ → Finset T)
    {j : ℕ} (hno : ¬∃ s γ, GoodTarget V (recSeq V D j) (Nat.unpair j).1 s γ) :
    (recSeq V D (j + 1)).b < ((recSeq V D j).a + (recSeq V D j).b) / 2 := by
  have hstep : recSeq V D (j + 1) = recStepNo (recSeq V D j) := by
    change @dite _ _ (Classical.propDecidable _) _ _ = _
    rw [dite_eq_right_of_eq_false (eq_false hno)]
  rw [hstep]
  change ((recSeq V D j).a + ((recSeq V D j).a + (recSeq V D j).b) / 2) / 2 < _
  linarith [(recSeq V D j).hab]

/-- For every family index `n`, some stage `j` with `(Nat.unpair j).1 = n` takes the NO branch. -/
private theorem exists_no_stage {Γ : Type} (V : Γ → ℕ → Set Space) (D : Γ → ℕ → Finset T)
    (hdep : ∀ γ n x y, (∀ t ∈ D γ n, x.val t = y.val t) → (x ∈ V γ n ↔ y ∈ V γ n))
    (hpf : ∀ x n, { γ : Γ | x ∈ V γ n }.Finite) (n : ℕ) :
    ∃ j : ℕ, (Nat.unpair j).1 = n ∧
      ¬∃ s γ, GoodTarget V (recSeq V D j) n s γ := by
  classical
  by_contra hall
  push Not at hall
  have hgood_k : ∀ k : ℕ,
      ∃ s γ, GoodTarget V (recSeq V D (Nat.pair n k)) n s γ ∧
        s ≤ (recSeq V D (Nat.pair n k + 1)).t ∧ s ≠ (recSeq V D (Nat.pair n k + 1)).t ∧
        ∀ u ∈ D γ n, ¬(u ≤ s) → u ∈ (recSeq V D (Nat.pair n k + 1)).F := by
    intro k
    have hunp : (Nat.unpair (Nat.pair n k)).1 = n := by simp [Nat.unpair_pair]
    have hg : ∃ s γ, GoodTarget V (recSeq V D (Nat.pair n k))
        (Nat.unpair (Nat.pair n k)).1 s γ := by
      rw [hunp]
      exact hall (Nat.pair n k) hunp
    simpa only [hunp] using recStep_yes_spec V D hg
  choose s γ hsg hs_le hs_ne hD_mem using hgood_k
  let tω : T := recLimit V D
  have hmem_ω : ∀ k : ℕ, principal tω ∈ V (γ k) n := by
    intro k
    rw [← hdep (γ k) n (principal (s k)) (principal tω)]
    · exact (hsg k).2.2.1
    · intro u huD
      have hst : s k ≤ tω := (hs_le k).trans (recSeq_t_le_limit V D (Nat.pair n k + 1))
      by_cases hus : u ≤ s k
      · have h1 : (principal (s k)).val u = true := (principal_apply _ _).2 hus
        have h2 : (principal tω).val u = true := (principal_apply _ _).2 (hus.trans hst)
        rw [h1, h2]
      · have huF : u ∈ (recSeq V D (Nat.pair n k + 1)).F := hD_mem k u huD hus
        have hu_not_ω : ¬(u ≤ tω) := by
          intro huω
          rcases tree_comparable huω (recSeq_t_le_limit V D (Nat.pair n k + 1)) with h1 | h2
          · exact ((recSeq V D (Nat.pair n k + 1)).hF_incomp u huF).1 h1
          · exact ((recSeq V D (Nat.pair n k + 1)).hF_incomp u huF).2 h2
        have h1 : (principal (s k)).val u = false :=
          Bool.eq_false_iff.2 fun h ↦ hus ((principal_apply _ _).1 h)
        have h2 : (principal tω).val u = false :=
          Bool.eq_false_iff.2 fun h ↦ hu_not_ω ((principal_apply _ _).1 h)
        rw [h1, h2]
  have hγ_inj : Injective γ := by
    intro k₁ k₂ hγ_eq
    by_contra hne_k
    have hpair_ne : Nat.pair n k₁ ≠ Nat.pair n k₂ := by
      intro h
      have h' : (n, k₁) = (n, k₂) := by
        simpa only [Nat.unpair_pair] using congrArg Nat.unpair h
      exact hne_k (Prod.mk.inj h').2
    have step_ne : ∀ a b : ℕ, Nat.pair n a < Nat.pair n b → γ a ≠ γ b := by
      intro a b hlt heq
      have hstep : Nat.pair n a + 1 ≤ Nat.pair n b := hlt
      have ht_le : (recSeq V D (Nat.pair n a + 1)).t ≤ s b :=
        (recSeq_t_mono V D hstep).trans (hsg b).1
      have hsa_sb : s a ≤ s b := (hs_le a).trans ht_le
      have hsa_ne_sb : s a ≠ s b := fun hEq ↦
        hs_ne a (le_antisymm (hs_le a) (hEq ▸ ht_le))
      have hin : strictPrincipal (s b) ∈ V (γ a) n := by
        rw [← hdep (γ a) n (principal (s a)) (strictPrincipal (s b))]
        · exact (hsg a).2.2.1
        · intro u huD
          by_cases hus : u ≤ s a
          · have hu_ne : u ≠ s b := fun hEq ↦
              hsa_ne_sb (le_antisymm hsa_sb (hEq ▸ hus))
            have h1 : (principal (s a)).val u = true := (principal_apply _ _).2 hus
            have h2 : (strictPrincipal (s b)).val u = true :=
              (strictPrincipal_apply _ _).2 ⟨hus.trans hsa_sb, hu_ne⟩
            rw [h1, h2]
          · have huF : u ∈ (recSeq V D (Nat.pair n a + 1)).F := hD_mem a u huD hus
            have hu_not_b : ¬(u ≤ s b) := by
              intro hub
              rcases tree_comparable hub ht_le with h1 | h2
              · exact ((recSeq V D (Nat.pair n a + 1)).hF_incomp u huF).1 h1
              · exact ((recSeq V D (Nat.pair n a + 1)).hF_incomp u huF).2 h2
            have h1 : (principal (s a)).val u = false :=
              Bool.eq_false_iff.2 fun h ↦ hus ((principal_apply _ _).1 h)
            have h2 : (strictPrincipal (s b)).val u = false :=
              Bool.eq_false_iff.2 fun h ↦ hu_not_b ((strictPrincipal_apply _ _).1 h).1
            rw [h1, h2]
      rw [heq] at hin
      exact (hsg b).2.2.2 hin
    rcases lt_or_gt_of_ne hpair_ne with hlt | hgt
    · exact step_ne k₁ k₂ hlt hγ_eq
    · exact step_ne k₂ k₁ hgt hγ_eq.symm
  have hinf : (range γ).Infinite := infinite_range_of_injective hγ_inj
  have hsub : range γ ⊆ { g : Γ | principal tω ∈ V g n } := by
    rintro _ ⟨k, rfl⟩
    exact hmem_ω k
  exact hinf ((hpf (principal tω) n).subset hsub)

/-- `Space` is not Eberlein compact. -/
theorem not_eberleinCompactSpace : ¬EberleinCompactSpace Space := by
  rintro ⟨⟨_, _, Γ, e, he, hc0⟩⟩
  obtain ⟨V, D, hdep, hpf, hsep⟩ := exists_clopen_family_of_eberlein he hc0
  let tω : T := recLimit V D
  let R : ℝ := sInf (range fun j : ℕ ↦ (recSeq V D j).b)
  have hbdd : BddBelow (range fun j : ℕ ↦ (recSeq V D j).b) :=
    ⟨(recSeq V D 0).a, by rintro _ ⟨j, rfl⟩; exact le_of_lt (recSeq_a_lt_b V D 0 j)⟩
  have hR_gt : ∀ p ∈ tω.val, p.1 < R := by
    intro p hp
    rcases mem_iUnion.1 hp with ⟨j, hpj⟩
    have hpa : p.1 < (recSeq V D j).a := (recSeq V D j).ht p hpj
    have haR : (recSeq V D j).a ≤ R :=
      le_csInf (range_nonempty _) (by rintro _ ⟨k, rfl⟩; exact le_of_lt (recSeq_a_lt_b V D j k))
    exact lt_of_lt_of_le hpa haR
  let extNode : ℝ → T := fun r ↦ extend tω R r hR_gt
  have hext_inj : Injective extNode := extend_injective_snd tω R hR_gt
  let Bad : Set ℝ :=
    { r : ℝ | ∃ (n : ℕ) (γ : Γ), principal tω ∈ V γ n ∧ principal (extNode r) ∉ V γ n }
  have hBad_cnt : Bad.Countable := by
    have hsub : Bad ⊆ ⋃ n : ℕ, ⋃ γ ∈ { g : Γ | principal tω ∈ V g n },
        extNode ⁻¹' (D γ n : Set T) := by
      rintro r ⟨n, γ, hω, hr⟩
      refine mem_iUnion.2 ⟨n, mem_iUnion₂.2 ⟨γ, hω, ?_⟩⟩
      change extNode r ∈ D γ n
      by_contra hnotD
      have hagree : ∀ u ∈ D γ n, (principal tω).val u = (principal (extNode r)).val u := by
        intro u huD
        have hne : u ≠ extNode r := fun h ↦ hnotD (h ▸ huD)
        rw [← strictPrincipal_extend tω R r hR_gt]
        exact (principal_eq_strictPrincipal_of_ne hne).symm
      exact hr ((hdep γ n (principal tω) (principal (extNode r)) hagree).1 hω)
    refine (countable_iUnion fun n ↦ (hpf (principal tω) n).countable.biUnion fun γ _ ↦ ?_).mono
      hsub
    exact ((D γ n).finite_toSet.preimage hext_inj.injOn).countable
  have hnot_cnt_real : ¬(Set.univ : Set ℝ).Countable := by
    intro h
    have : Countable ℝ := Set.countable_univ_iff.1 h
    exact Cardinal.aleph0_lt_continuum.not_ge (Cardinal.mk_real ▸ Cardinal.mk_le_aleph0)
  obtain ⟨r, _, hr_not_bad⟩ : ((Set.univ : Set ℝ) \ Bad).Nonempty := by
    by_contra hempty
    rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hempty
    exact hnot_cnt_real (hBad_cnt.mono hempty)
  have hne_pts : principal (extNode r) ≠ principal tω := by
    rw [← strictPrincipal_extend tω R r hR_gt]
    exact principal_ne_strictPrincipal (extNode r)
  obtain ⟨n, γ, hcase⟩ := hsep (principal (extNode r)) (principal tω) hne_pts
  have hcaseA : principal (extNode r) ∈ V γ n ∧ strictPrincipal (extNode r) ∉ V γ n := by
    rcases hcase with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · rw [strictPrincipal_extend tω R r hR_gt]
      exact ⟨h1, h2⟩
    · exact False.elim (hr_not_bad ⟨n, γ, h1, h2⟩)
  obtain ⟨j, hunp, hno⟩ := exists_no_stage V D hdep hpf n
  apply hno
  refine ⟨extNode r, γ, (recSeq_t_le_limit V D j).trans (le_extend tω R r hR_gt), ?_,
    hcaseA.1, hcaseA.2⟩
  have hR_lt_mid : R < ((recSeq V D j).a + (recSeq V D j).b) / 2 := by
    have hle : R ≤ (recSeq V D (j + 1)).b := csInf_le hbdd ⟨j + 1, rfl⟩
    exact lt_of_le_of_lt hle (recStep_no_b_lt_mid V D (hunp.symm ▸ hno))
  intro p hp
  rcases mem_insert_iff.1 hp with rfl | hpω
  · exact hR_lt_mid
  · exact (hR_gt p hpω).trans hR_lt_mid

end NotEberlein

/-! ### Additional Compact Hausdorff study properties of `Space` -/

/-- `Space` embeds `ℝ` injectively via singleton nodes `r ↦ principal (singleNode 0 r)`. -/
private theorem real_injective_space :
    Injective (fun r : ℝ ↦ principal (singleNode 0 r)) := by
  intro r₁ r₂ h
  by_contra hne
  have h1 : (principal (singleNode 0 r₁)).val (singleNode 0 r₁) = true :=
    (principal_apply _ _).2 le_rfl
  have h2 : (principal (singleNode 0 r₂)).val (singleNode 0 r₁) = true := by
    have h' : principal (singleNode 0 r₁) = principal (singleNode 0 r₂) := h
    rwa [← h']
  exact singleNode_not_le (fun heq ↦ hne (Prod.mk.inj heq).2) ((principal_apply _ _).1 h2)

/-- `Space` is not countable. -/
theorem not_countable : ¬Countable Space := by
  intro _
  have : Countable ℝ := real_injective_space.countable
  exact Cardinal.aleph0_lt_continuum.not_ge (Cardinal.mk_real ▸ Cardinal.mk_le_aleph0)

/-- `Space` is not finite. -/
theorem not_finite : ¬Finite Space := fun _ ↦ not_countable inferInstance

/-- Helper: `#(Set.Countable)` subsets of a type `α` of cardinality `≤ 𝔠` has cardinality `≤ 𝔠`. -/
private theorem mk_countable_subsets_le_continuum {α : Type} (hα : #α ≤ 𝔠) :
    #{ S : Set α // S.Countable } ≤ 𝔠 := by
  classical
  let φ : { S : Set α // S.Countable } → Option (ℕ → α) := fun S ↦
    if h : S.val.Nonempty then
      some (fun n ↦ (Classical.choose ((Set.countable_iff_exists_surjective h).1 S.property) n).val)
    else none
  have hφ : Injective φ := by
    intro S₁ S₂ h
    apply Subtype.ext
    by_cases h1 : S₁.val.Nonempty <;> by_cases h2 : S₂.val.Nonempty
    · simp only [φ, h1, h2, ↓reduceDIte, Option.some.injEq] at h
      have hs1 := Classical.choose_spec ((Set.countable_iff_exists_surjective h1).1 S₁.property)
      have hs2 := Classical.choose_spec ((Set.countable_iff_exists_surjective h2).1 S₂.property)
      ext a
      constructor
      · intro ha
        obtain ⟨n, hn⟩ := hs1 ⟨a, ha⟩
        have hval := congrFun h n
        have hEq :
            (Classical.choose ((Set.countable_iff_exists_surjective h2).1 S₂.property) n).val =
              a := by
          rw [← hval]
          exact congrArg Subtype.val hn
        rw [← hEq]
        exact (Classical.choose ((Set.countable_iff_exists_surjective h2).1 S₂.property) n).property
      · intro ha
        obtain ⟨n, hn⟩ := hs2 ⟨a, ha⟩
        have hval := congrFun h n
        have hEq :
            (Classical.choose ((Set.countable_iff_exists_surjective h1).1 S₁.property) n).val =
              a := by
          rw [hval]
          exact congrArg Subtype.val hn
        rw [← hEq]
        exact (Classical.choose ((Set.countable_iff_exists_surjective h1).1 S₁.property) n).property
    · simp only [φ, h1, h2, ↓reduceDIte] at h
      exact False.elim (Option.some_ne_none _ h)
    · simp only [φ, h1, h2, ↓reduceDIte] at h
      exact False.elim (Option.some_ne_none _ h.symm)
    · rw [not_nonempty_iff_eq_empty.1 h1, not_nonempty_iff_eq_empty.1 h2]
  have hle : #{ S : Set α // S.Countable } ≤ #(Option (ℕ → α)) := Cardinal.mk_le_of_injective hφ
  refine hle.trans ?_
  rw [Cardinal.mk_option, Cardinal.mk_arrow, Cardinal.mk_nat, Cardinal.lift_id, Cardinal.lift_id]
  have hpow : #α ^ ℵ₀ ≤ 𝔠 := by
    calc
      #α ^ ℵ₀ ≤ 𝔠 ^ ℵ₀ := Cardinal.power_le_power_right hα
      _ = (2 ^ ℵ₀) ^ ℵ₀ := by rw [Cardinal.two_power_aleph0]
      _ = 2 ^ (ℵ₀ * ℵ₀) := Cardinal.power_mul.symm
      _ = 2 ^ ℵ₀ := by rw [Cardinal.mul_eq_self le_rfl]
      _ = 𝔠 := Cardinal.two_power_aleph0
  calc
    #α ^ ℵ₀ + 1 ≤ 𝔠 + 𝔠 := add_le_add hpow
      (le_of_lt (Cardinal.one_lt_aleph0.trans Cardinal.aleph0_lt_continuum))
    _ = 𝔠 := Cardinal.add_eq_self (le_of_lt Cardinal.aleph0_lt_continuum)

/-- `#Space ≤ 𝔠`. -/
theorem cardinalityAtMostContinuum : #Space ≤ 𝔠 := by
  have hpair : #(ℝ × ℝ) ≤ 𝔠 := by
    rw [Cardinal.mk_prod, Cardinal.mk_real, Cardinal.lift_id]
    exact le_of_eq (Cardinal.mul_eq_self (le_of_lt Cardinal.aleph0_lt_continuum))
  have hT_card : #T ≤ 𝔠 := by
    let ψ : T → { S : Set (ℝ × ℝ) // S.Countable } := fun t ↦
      ⟨t.val, MapsTo.countable_of_injOn (mapsTo_image Prod.fst t.val) t.property.1
        (isWF_real_countable t.property.2.1)⟩
    have hψ : Injective ψ := fun t₁ t₂ h ↦
      Subtype.ext (congrArg (fun p : { S : Set (ℝ × ℝ) // S.Countable } ↦ p.val) h)
    exact (Cardinal.mk_le_of_injective hψ).trans (mk_countable_subsets_le_continuum hpair)
  let θ : Space → { S : Set T // S.Countable } := fun f ↦
    ⟨{ t : T | f.val t = true }, chain_countable fun s hs t ht ↦ f.property.1 s t hs ht⟩
  have hθ : Injective θ := by
    intro f g hfg
    apply Subtype.ext
    funext t
    have hset : { s : T | f.val s = true } = { s : T | g.val s = true } :=
      congrArg Subtype.val hfg
    cases hf : f.val t <;> cases hg : g.val t
    · rfl
    · have : t ∈ { s : T | g.val s = true } := hg
      rw [← hset] at this
      exact False.elim (Bool.false_ne_true (hf.symm.trans this))
    · have : t ∈ { s : T | f.val s = true } := hf
      rw [hset] at this
      exact False.elim (Bool.false_ne_true (hg.symm.trans this))
    · rfl
  exact (Cardinal.mk_le_of_injective hθ).trans (mk_countable_subsets_le_continuum hT_card)

/-- `Space` has weight at most `𝔠`. -/
theorem weightAtMostContinuum : WeightAtMostContinuum Space :=
  CompactHausdorff.compact_t2_cardinalityAtMostContinuum_weight cardinalityAtMostContinuum

/-- `Space` is not metrizable (since every compact metrizable space is Eberlein compact). -/
theorem not_metrizableSpace : ¬MetrizableSpace Space := fun _ ↦
  not_eberleinCompactSpace CompactHausdorff.compact_metrizable_eberleinCompact

/-- `Space` is not separable (since every separable Corson compactum is metrizable). -/
theorem not_separableSpace : ¬SeparableSpace Space := fun _ ↦
  have : CorsonCompactSpace Space := corsonCompactSpace
  not_metrizableSpace CompactHausdorff.corsonCompact_separable_metrizable

/-- `Space` fails the countable chain condition: the cones `{ f | f.val (singleNode 0 r) = true }`
form an uncountable family of pairwise disjoint nonempty open sets. -/
theorem not_ccc :
    ¬(∀ S : Set (Set Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) := by
  intro hccc
  let U : ℝ → Set Space := fun r ↦ { f : Space | f.val (singleNode 0 r) = true }
  have hUo : ∀ r, IsOpen (U r) := fun r ↦
    show IsOpen ((fun f : Space ↦ f.val (singleNode 0 r)) ⁻¹' {true}) from
      (isOpen_discrete ({true} : Set Bool)).preimage
        ((continuous_apply (singleNode 0 r)).comp continuous_subtypeVal)
  have hUne : ∀ r, (U r).Nonempty := fun r ↦
    ⟨principal (singleNode 0 r), (principal_apply _ _).2 le_rfl⟩
  have hUdisj : Pairwise fun r₁ r₂ ↦ Disjoint (U r₁) (U r₂) := by
    intro r₁ r₂ hne
    rw [disjoint_left]
    intro f hf₁ hf₂
    rcases f.property.1 _ _ hf₁ hf₂ with hle | hge
    · exact singleNode_not_le (fun h ↦ hne (Prod.mk.inj h).2) hle
    · exact singleNode_not_le (fun h ↦ hne (Prod.mk.inj h).2.symm) hge
  have hUinj : Injective U := by
    intro r₁ r₂ h
    by_contra hne
    have hmem : principal (singleNode 0 r₁) ∈ U r₁ := (principal_apply _ _).2 le_rfl
    have hmem₂ : principal (singleNode 0 r₁) ∈ U r₂ := h ▸ hmem
    exact (disjoint_left.1 (hUdisj hne)) hmem hmem₂
  have hcnt : (range U).Countable := by
    refine hccc (range U) ?_ ?_
    · rintro _ ⟨r, rfl⟩
      exact ⟨hUo r, hUne r⟩
    · rintro _ ⟨r₁, rfl⟩ _ ⟨r₂, rfl⟩ hne
      exact hUdisj fun h ↦ hne (congrArg U h)
  have : Countable ℝ :=
    Set.countable_univ_iff.1 (MapsTo.countable_of_injOn (mapsTo_range _ _) hUinj.injOn hcnt)
  exact Cardinal.aleph0_lt_continuum.not_ge (Cardinal.mk_real ▸ Cardinal.mk_le_aleph0)

/-- `Space` is not first countable (the point `principal emptyNode` has uncountable character). -/
theorem not_firstCountableTopology : ¬FirstCountableTopology Space := by
  intro hfc
  obtain ⟨B, hB⟩ := (nhds (principal emptyNode)).exists_antitone_basis
  have hcyl : ∀ k : ℕ, ∃ S : Finset T, cyl (principal emptyNode) S ⊆ B k := fun k ↦ by
    obtain ⟨U, hUB, hUo, hmem⟩ := mem_nhds_iff.1 (hB.mem k)
    obtain ⟨S, hSU⟩ := exists_cyl_subset hUo hmem
    exact ⟨S, hSU.trans hUB⟩
  choose S hS using hcyl
  have hScnt : (⋃ k : ℕ, (S k : Set T)).Countable :=
    countable_iUnion fun k ↦ (S k).finite_toSet.countable
  have hsing_inj : Injective (fun r : ℝ ↦ singleNode 0 r) :=
    extend_injective_snd emptyNode 0 (fun _ hp ↦ False.elim hp)
  have hpre_cnt : ((fun r : ℝ ↦ singleNode 0 r) ⁻¹' ⋃ k : ℕ, (S k : Set T)).Countable :=
    hScnt.preimage hsing_inj
  have hnot_cnt_real : ¬(Set.univ : Set ℝ).Countable := by
    intro h
    have : Countable ℝ := Set.countable_univ_iff.1 h
    exact Cardinal.aleph0_lt_continuum.not_ge (Cardinal.mk_real ▸ Cardinal.mk_le_aleph0)
  obtain ⟨r, _, hr⟩ :
      ((Set.univ : Set ℝ) \
        ((fun r : ℝ ↦ singleNode 0 r) ⁻¹' ⋃ k : ℕ, (S k : Set T))).Nonempty := by
    by_contra hempty
    rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hempty
    exact hnot_cnt_real (hpre_cnt.mono hempty)
  let W : Set Space := { f : Space | f.val (singleNode 0 r) = false }
  have hWo : IsOpen W :=
    show IsOpen ((fun f : Space ↦ f.val (singleNode 0 r)) ⁻¹' {false}) from
      (isOpen_discrete ({false} : Set Bool)).preimage
        ((continuous_apply (singleNode 0 r)).comp continuous_subtypeVal)
  have hWmem : principal emptyNode ∈ W := by
    change (principal emptyNode).val (singleNode 0 r) = false
    exact Bool.eq_false_iff.2 fun h ↦
      ne_extend emptyNode 0 r (fun _ hp ↦ False.elim hp)
        (le_antisymm (emptyNode_le _) ((principal_apply _ _).1 h))
  obtain ⟨k, hk⟩ := hB.mem_iff.1 (hWo.mem_nhds hWmem)
  have hin : principal (singleNode 0 r) ∈ cyl (principal emptyNode) (S k) := by
    intro t ht
    have hne : t ≠ singleNode 0 r := by
      intro heq
      have hmem : singleNode 0 r ∈ S k := heq ▸ ht
      exact hr (mem_iUnion.2 ⟨k, hmem⟩)
    rw [← strictPrincipal_extend emptyNode 0 r (fun _ hp ↦ False.elim hp)]
    exact principal_eq_strictPrincipal_of_ne hne
  have hf : (principal (singleNode 0 r)).val (singleNode 0 r) = false := hk (hS k hin)
  exact Bool.false_ne_true (hf.symm.trans ((principal_apply _ _).2 le_rfl))

/-- `Space` is Fréchet–Urysohn (since every Corson compactum is Fréchet–Urysohn). -/
theorem frechetUrysohnSpace : FrechetUrysohnSpace Space :=
  have : CorsonCompactSpace Space := corsonCompactSpace
  CompactHausdorff.corsonCompact_frechetUrysohn

/-- `Space` is sequential. -/
theorem sequentialSpace : SequentialSpace Space :=
  have : FrechetUrysohnSpace Space := frechetUrysohnSpace
  inferInstance

/-- `Space` has countable tightness. -/
theorem countablyTightSpace : CountablyTightSpace Space :=
  have : SequentialSpace Space := sequentialSpace
  CompactHausdorff.sequential_countablyTight

/-- `Space` is radial. -/
theorem radialSpace : RadialSpace Space :=
  have : FrechetUrysohnSpace Space := frechetUrysohnSpace
  CompactHausdorff.frechetUrysohn_radial

/-- `Space` is sequentially compact. -/
theorem seqCompactSpace : SeqCompactSpace Space :=
  have : RadialSpace Space := radialSpace
  CompactHausdorff.radial_compact_t2_seqCompact

/-- `Space` contains a nontrivial convergent sequence. -/
theorem hasNontrivialConvergentSequence : HasNontrivialConvergentSequence Space :=
  have : SeqCompactSpace Space := seqCompactSpace
  CompactHausdorff.seqCompact_infinite_hasNontrivialConvergentSequence not_finite

/-- `Space` does not contain a copy of `βℕ` (since it has countable tightness). -/
theorem not_containsBetaNat : ¬ContainsBetaNat Space := fun _ ↦
  CompactHausdorff.containsBetaNat_not_countablyTight countablyTightSpace

/-- `Space` is not perfectly normal (compact + perfectly normal implies first countable). -/
theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace Space := fun _ ↦
  not_firstCountableTopology firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace

/-- `Space` is not hereditarily separable (since it is not separable). -/
theorem not_hereditarilySeparableSpace : ¬HereditarilySeparableSpace Space := fun _ ↦
  not_separableSpace CompactHausdorff.hereditarilySeparable_separable

/-- Finite prefix node of a binary sequence `g : ℕ → Bool` of length `k`, using first coordinates
`0, 1, ..., k - 1`. -/
private def cantorNode (g : ℕ → Bool) (k : ℕ) : T :=
  ⟨{ p : ℝ × ℝ | ∃ i < k, p = ((i : ℝ), if g i then (1 : ℝ) else 0) }, by
    refine ⟨?_, ?_, ?_⟩
    · rintro p ⟨i, _, rfl⟩ q ⟨j, _, rfl⟩ hpq
      have hij : i = j := Nat.cast_injective hpq
      subst hij
      rfl
    · refine ((Set.finite_lt_nat k).image (fun i : ℕ ↦ (i : ℝ))).isWF.mono ?_
      rintro _ ⟨p, ⟨i, hik, rfl⟩, rfl⟩
      exact ⟨i, hik, rfl⟩
    · refine ⟨k, ?_⟩
      rintro _ ⟨p, ⟨i, hik, rfl⟩, rfl⟩
      exact le_of_lt (Nat.cast_lt.2 hik)⟩

private theorem cantorNode_le_iff {g : ℕ → Bool} {k : ℕ} {s : T} :
    s ≤ cantorNode g k ↔ ∃ j ≤ k, s = cantorNode g j := by
  classical
  constructor
  · intro hs
    by_cases hfull : ∀ i < k, ((i : ℝ), if g i then (1 : ℝ) else 0) ∈ s.val
    · refine ⟨k, le_rfl, Subtype.ext (Subset.antisymm hs.1 ?_)⟩
      rintro _ ⟨i, hik, rfl⟩
      exact hfull i hik
    · push Not at hfull
      have hj_spec := Nat.find_spec hfull
      refine ⟨Nat.find hfull, le_of_lt hj_spec.1, Subtype.ext ?_⟩
      ext p
      constructor
      · intro hp
        rcases hs.1 hp with ⟨i, hik, rfl⟩
        refine ⟨i, ?_, rfl⟩
        by_contra hge
        have hji : Nat.find hfull ≤ i := not_lt.1 hge
        rcases eq_or_lt_of_le hji with hEq | hlt
        · rw [← hEq] at hp
          exact hj_spec.2 hp
        · have hq : ((Nat.find hfull : ℝ), if g (Nat.find hfull) then (1 : ℝ) else 0) ∈
              (cantorNode g k).val \ s.val :=
            ⟨⟨Nat.find hfull, hj_spec.1, rfl⟩, hj_spec.2⟩
          have hlt' : (i : ℝ) < (Nat.find hfull : ℝ) := hs.2 _ hp _ hq
          exact lt_asymm hlt (Nat.cast_lt.1 hlt')
      · rintro ⟨i, hij, rfl⟩
        by_contra hnot
        exact Nat.find_min hfull hij ⟨hij.trans hj_spec.1, hnot⟩
  · rintro ⟨j, hjk, rfl⟩
    refine ⟨?_, ?_⟩
    · rintro p ⟨i, hij, rfl⟩
      exact ⟨i, lt_of_lt_of_le hij hjk, rfl⟩
    · rintro p ⟨i, hij, rfl⟩ q ⟨⟨l, _, rfl⟩, hnot⟩
      have hjl : j ≤ l := by
        by_contra hlt
        exact hnot ⟨l, not_le.1 hlt, rfl⟩
      exact Nat.cast_lt.2 (lt_of_lt_of_le hij hjl)

/-- `Space` is not scattered (it admits a continuous injection from Cantor space `ℕ → Bool`). -/
theorem not_scatteredSpace : ¬ScatteredSpace Space := by
  classical
  intro _
  let emb : (ℕ → Bool) → Space := fun g ↦
    ⟨fun t ↦ decide (∃ k : ℕ, t = cantorNode g k),
      fun s₁ s₂ h₁ h₂ ↦ by
        obtain ⟨k₁, rfl⟩ := of_decide_eq_true h₁
        obtain ⟨k₂, rfl⟩ := of_decide_eq_true h₂
        rcases le_total k₁ k₂ with hle | hle
        · exact Or.inl (cantorNode_le_iff.2 ⟨k₁, hle, rfl⟩)
        · exact Or.inr (cantorNode_le_iff.2 ⟨k₂, hle, rfl⟩),
      fun s₁ s₂ h₂ h₁₂ ↦ by
        obtain ⟨k₂, rfl⟩ := of_decide_eq_true h₂
        obtain ⟨j, _, rfl⟩ := cantorNode_le_iff.1 h₁₂
        exact decide_eq_true ⟨j, rfl⟩⟩
  have hemb_inj : Injective emb := by
    intro g₁ g₂ h
    funext i
    have h1 : (emb g₁).val (cantorNode g₁ (i + 1)) = true :=
      decide_eq_true ⟨i + 1, rfl⟩
    have h2 : (emb g₂).val (cantorNode g₁ (i + 1)) = true := by rwa [← h]
    obtain ⟨k, hk⟩ := of_decide_eq_true h2
    have hmem : ((i : ℝ), if g₁ i then (1 : ℝ) else 0) ∈ (cantorNode g₂ k).val := by
      rw [← hk]
      exact ⟨i, Nat.lt_succ_self i, rfl⟩
    rcases hmem with ⟨j, _, heq⟩
    have hij : i = j := Nat.cast_injective (Prod.mk.inj heq).1
    subst hij
    have hval := (Prod.mk.inj heq).2
    cases hg1 : g₁ i <;> cases hg2 : g₂ i <;> simp [hg1, hg2] at hval ⊢
  have hemb_cont : Continuous emb := by
    refine Continuous.subtype_mk (continuous_pi fun t ↦ ?_) _
    rw [continuous_iff_continuousAt]
    intro g
    by_cases ht : ∃ k : ℕ, t = cantorNode g k
    · obtain ⟨k, rfl⟩ := ht
      have ho : IsOpen { h : ℕ → Bool | ∀ i < k, h i = g i } := by
        have heq : { h : ℕ → Bool | ∀ i < k, h i = g i } =
            ⋂ i ∈ Finset.range k, { h : ℕ → Bool | h i = g i } := by
          ext h; simp [Finset.mem_range]
        rw [heq]
        exact isOpen_biInter_finset fun i _ ↦
          show IsOpen ((fun h : ℕ → Bool ↦ h i) ⁻¹' {g i}) from
            (isOpen_discrete ({g i} : Set Bool)).preimage (continuous_apply i)
      have hev : (fun h ↦ (emb h).val (cantorNode g k)) =ᶠ[𝓝 g] fun _ ↦ true := by
        filter_upwards [ho.mem_nhds (fun _ _ ↦ rfl)] with h hh
        refine decide_eq_true ⟨k, Subtype.ext ?_⟩
        ext p
        constructor <;> rintro ⟨i, hik, rfl⟩
        · exact ⟨i, hik, by simp [hh i hik]⟩
        · exact ⟨i, hik, by simp [hh i hik]⟩
      exact continuousAt_const.congr hev.symm
    · by_cases hex : ∃ (h : ℕ → Bool) (k : ℕ), t = cantorNode h k
      · obtain ⟨h₀, k, rfl⟩ := hex
        have hdiff : ∃ i < k, g i ≠ h₀ i := by
          by_contra hall
          push Not at hall
          apply ht
          refine ⟨k, Subtype.ext ?_⟩
          ext p
          constructor <;> rintro ⟨i, hik, rfl⟩
          · exact ⟨i, hik, by simp [hall i hik]⟩
          · exact ⟨i, hik, by simp [hall i hik]⟩
        obtain ⟨i₀, hi₀k, hi₀ne⟩ := hdiff
        have ho : IsOpen { h : ℕ → Bool | h i₀ = g i₀ } :=
          show IsOpen ((fun h : ℕ → Bool ↦ h i₀) ⁻¹' {g i₀}) from
            (isOpen_discrete ({g i₀} : Set Bool)).preimage (continuous_apply i₀)
        have hev : (fun h ↦ (emb h).val (cantorNode h₀ k)) =ᶠ[𝓝 g] fun _ ↦ false := by
          filter_upwards [ho.mem_nhds rfl] with h hh
          refine decide_eq_false ?_
          rintro ⟨m, hm⟩
          have hmem : ((i₀ : ℝ), if h₀ i₀ then (1 : ℝ) else 0) ∈ (cantorNode h m).val := by
            rw [← hm]
            exact ⟨i₀, hi₀k, rfl⟩
          rcases hmem with ⟨j, _, heq⟩
          have hij : i₀ = j := Nat.cast_injective (Prod.mk.inj heq).1
          subst hij
          have hval := (Prod.mk.inj heq).2
          rw [hh] at hval
          cases hg : g i₀ <;> cases hh0 : h₀ i₀ <;> simp [hg, hh0] at hval hi₀ne
        exact continuousAt_const.congr hev.symm
      · have hev : (fun h ↦ (emb h).val t) =ᶠ[𝓝 g] fun _ ↦ false := by
          filter_upwards with h
          exact decide_eq_false fun ⟨k, hk⟩ ↦ hex ⟨h, k, hk⟩
        exact continuousAt_const.congr hev.symm
  have : ScatteredSpace (ℕ → Bool) := ScatteredSpace.of_injective hemb_inj hemb_cont
  obtain ⟨g, _, U, hUnhds, hUsub⟩ :=
    ScatteredSpace.exists_isolated (s := (Set.univ : Set (ℕ → Bool))) ⟨fun _ ↦ false, trivial⟩
  obtain ⟨V, hVU, hVo, hgV⟩ := mem_nhds_iff.1 hUnhds
  obtain ⟨F, u, hu, hFu⟩ := isOpen_pi_iff.1 hVo g hgV
  let n : ℕ := F.sup id + 1
  let g' : ℕ → Bool := fun i ↦ if i = n then !(g n) else g i
  have hg'V : g' ∈ V := hFu fun i hi ↦ by
    have hne : i ≠ n := by
      have hle : i ≤ F.sup id := Finset.le_sup (f := id) hi
      omega
    simpa [g', hne] using (hu i hi).2
  have heq : g' = g := mem_singleton_iff.1 (hUsub ⟨hVU hg'V, trivial⟩)
  have hfn := congrFun heq n
  simp [g'] at hfn

/-- `Space` is not an F-space (it is compact Hausdorff with a nontrivial convergent sequence). -/
theorem not_fSpace : ¬FSpace Space := fun _ ↦
  CompactHausdorff.fSpace_completelyRegular_t2_not_hasNontrivialConvergentSequence (X := Space)
    hasNontrivialConvergentSequence

/-- `Space` is not extremally disconnected (every extremally disconnected space is an F-space). -/
theorem not_extremallyDisconnected : ¬ExtremallyDisconnected Space := fun _ ↦
  not_fSpace CompactHausdorff.extremallyDisconnected_fSpace

/-- `Space` is not linearly orderable (linearly orderable + countably tight implies first
countable). -/
theorem not_linearlyOrderable :
    ¬(∃ o : LinearOrder Space, @OrderTopology Space _ o.toPreorder) := fun h ↦
  have : CountablyTightSpace Space := countablyTightSpace
  not_firstCountableTopology (CompactHausdorff.linearlyOrderable_countablyTight_firstCountable h)

/-- `Space` is not dyadic (every dyadic space satisfies the countable chain condition). -/
theorem not_dyadicSpace : ¬DyadicSpace Space := fun _ ↦
  not_ccc CompactHausdorff.dyadic_ccc

/-- `Space` is not connected (it is zero-dimensional with at least two points). -/
theorem not_preconnectedSpace : ¬PreconnectedSpace Space := by
  intro hconn
  let U : Set Space := { f : Space | f.val emptyNode = true }
  have hUo : IsOpen U :=
    show IsOpen ((fun f : Space ↦ f.val emptyNode) ⁻¹' {true}) from
      (isOpen_discrete ({true} : Set Bool)).preimage
        ((continuous_apply emptyNode).comp continuous_subtypeVal)
  have hUc : IsClosed U :=
    show IsClosed ((fun f : Space ↦ f.val emptyNode) ⁻¹' {true}) from
      (isClosed_discrete ({true} : Set Bool)).preimage
        ((continuous_apply emptyNode).comp continuous_subtypeVal)
  have hclopen : IsClopen U := ⟨hUc, hUo⟩
  rcases isClopen_iff.1 hclopen with hempty | huniv
  · have hmem : principal emptyNode ∈ U := (principal_apply _ _).2 le_rfl
    rw [hempty] at hmem
    exact hmem
  · let z : Space := ⟨fun _ ↦ false, fun _ _ h ↦ False.elim (Bool.false_ne_true h),
      fun _ _ h ↦ False.elim (Bool.false_ne_true h)⟩
    have hmem : z ∈ U := by rw [huniv]; trivial
    exact Bool.false_ne_true hmem

/-- `Space` is nontrivial. -/
theorem nontrivial : Nontrivial Space :=
  ⟨⟨principal emptyNode, strictPrincipal emptyNode, principal_ne_strictPrincipal emptyNode⟩⟩

end TopologyByExample.TodorcevicCorsonCompact

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
section _Consolidated_002

/-!
# High-weight and Boolean ZFC compact Hausdorff spaces

This file defines four landmark compact Hausdorff spaces of weight greater than `𝔠` (all with
underlying types in `Type`, using `Set ℝ : Type` of cardinality `2^𝔠 > 𝔠`) and establishes enough
direct properties on each to determine all 28 properties of the Compact Hausdorff spaces study:

1. `TopologyByExample.CantorCubeTwoToC.Space`: the Cantor cube `Set ℝ → Bool` (`2^{2^𝔠}`), a
   non-scattered, zero-dimensional dyadic compactum containing `βℕ` with weight `> 𝔠`.
2. `TopologyByExample.FortTwoToC.Space`: the one-point compactification
   `OnePoint (WithDiscreteTopology (Set ℝ))`, a scattered, hereditarily paracompact Eberlein
   compactum of cardinality and weight `> 𝔠` that fails ccc and first countability.
3. `TopologyByExample.StoneCechUncountable.Space`: the Stone–Čech compactification `Ultrafilter ℝ`
   (`βD(𝔠)`), a non-scattered extremally disconnected compactum containing `βℕ` that fails ccc and
   has weight `> 𝔠`.
4. `TopologyByExample.ClosedOrdinalCPlus.Space`: the closed ordinal space `[0, 𝔠⁺]` realized in
   `Type` as `WithTop CPlus`, a scattered linearly orderable compactum with a nontrivial convergent
   sequence that fails countable tightness, hereditary paracompactness, ccc, cardinality `≤ 𝔠`,
   and weight `≤ 𝔠`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal TopologicalSpace Function OnePoint

namespace TopologyByExample

/-! ### Cardinal arithmetic helpers -/

/-- `𝔠 < #(Set ℝ)` (in `Type 0`, `#(Set ℝ) = 2^𝔠`). -/
private theorem continuum_lt_mk_set_real : 𝔠 < #(Set ℝ) := by
  rw [Cardinal.mk_set, Cardinal.mk_real]
  exact Cardinal.cantor 𝔠

/-- `¬(#(Set ℝ) ≤ 𝔠)`. -/
private theorem not_mk_set_real_le_continuum : ¬(#(Set ℝ) ≤ 𝔠) :=
  not_le_of_gt continuum_lt_mk_set_real

/-- `Set ℝ` is infinite. -/
private theorem infinite_set_real : Infinite (Set ℝ) := by
  rw [← Cardinal.aleph0_le_mk_iff]
  exact le_of_lt (Cardinal.aleph0_lt_continuum.trans continuum_lt_mk_set_real)

/-- `Set ℝ` is uncountable. -/
private theorem uncountable_set_real : Uncountable (Set ℝ) := by
  rw [← Cardinal.aleph0_lt_mk_iff]
  exact Cardinal.aleph0_lt_continuum.trans continuum_lt_mk_set_real

/-- If `#α ≤ 𝔠` (with `α : Type`), then `#(α × ℕ) ≤ 𝔠`. -/
private theorem mk_prod_nat_le_continuum {α : Type} (hα : #α ≤ 𝔠) : #(α × ℕ) ≤ 𝔠 := by
  rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_nat]
  calc
    #α * ℵ₀ ≤ 𝔠 * ℵ₀ := mul_le_mul_left hα ℵ₀
    _ = 𝔠 := by rw [mul_comm, Cardinal.aleph0_mul_continuum]

/-- If `#α ≤ 𝔠` (with `α : Type`), then `#(Finset α) ≤ 𝔠`. -/
private theorem mk_finset_le_continuum {α : Type} (hα : #α ≤ 𝔠) : #(Finset α) ≤ 𝔠 := by
  classical
  let φ : Finset α → (ℕ → Option α) := fun F n ↦
    if h : n < F.card then Option.some (F.equivFin.symm ⟨n, h⟩).val else none
  have hφ : Injective φ := by
    intro F₁ F₂ h
    ext a
    constructor
    · intro ha
      let i := F₁.equivFin ⟨a, ha⟩
      have hi := congrFun h i.val
      have hia : (F₁.equivFin.symm i).val = a :=
        congrArg Subtype.val (F₁.equivFin.symm_apply_apply _)
      simp only [φ, i.isLt, dite_true, Fin.eta, hia] at hi
      split_ifs at hi with h2
      have hval : a = (F₂.equivFin.symm ⟨i.val, h2⟩).val := Option.some.inj hi
      rw [hval]
      exact (F₂.equivFin.symm ⟨i.val, h2⟩).property
    · intro ha
      let i := F₂.equivFin ⟨a, ha⟩
      have hi := congrFun h i.val
      have hia : (F₂.equivFin.symm i).val = a :=
        congrArg Subtype.val (F₂.equivFin.symm_apply_apply _)
      simp only [φ, i.isLt, dite_true, Fin.eta, hia] at hi
      split_ifs at hi with h1
      have hval : (F₁.equivFin.symm ⟨i.val, h1⟩).val = a := Option.some.inj hi
      rw [← hval]
      exact (F₁.equivFin.symm ⟨i.val, h1⟩).property
  have hle : #(Finset α) ≤ #(ℕ → Option α) := Cardinal.mk_le_of_injective hφ
  refine hle.trans ?_
  rw [Cardinal.mk_arrow, Cardinal.mk_nat, Cardinal.mk_option, Cardinal.lift_id, Cardinal.lift_id]
  have hopt : #α + 1 ≤ 𝔠 := by
    calc
      #α + 1 ≤ 𝔠 + 𝔠 := add_le_add hα
        (le_of_lt (Cardinal.one_lt_aleph0.trans Cardinal.aleph0_lt_continuum))
      _ = 𝔠 := Cardinal.add_eq_self (le_of_lt Cardinal.aleph0_lt_continuum)
  calc
    (#α + 1) ^ ℵ₀ ≤ 𝔠 ^ ℵ₀ := Cardinal.power_le_power_right hopt
    _ = 𝔠 := by
      rw [← Cardinal.two_power_aleph0, ← Cardinal.power_mul,
        Cardinal.mul_eq_self le_rfl]

private theorem eq_of_pair_finset_equiv {α β : Type} (F : β → Finset α)
    {b₁ b₂ : β} {a₁ a₂ : α} (h1 : a₁ ∈ F b₁) (h2 : a₂ ∈ F b₂)
    (hb : b₁ = b₂)
    (hn : ((F b₁).equivFin ⟨a₁, h1⟩).val = ((F b₂).equivFin ⟨a₂, h2⟩).val) : a₁ = a₂ := by
  subst hb
  exact congrArg Subtype.val ((F b₁).equivFin.injective (Fin.ext hn))

private theorem eq_of_pair_inj {α β γ : Type} (P : β → α → Prop)
    (ι : ∀ b : β, {a : α // P b a} → γ) (hι : ∀ b, Injective (ι b))
    {b₁ b₂ : β} {a₁ a₂ : α} (h1 : P b₁ a₁) (h2 : P b₂ a₂)
    (hb : b₁ = b₂) (hg : ι b₁ ⟨a₁, h1⟩ = ι b₂ ⟨a₂, h2⟩) : a₁ = a₂ := by
  subst hb
  exact congrArg Subtype.val (hι b₁ hg)

/-! ### 1. Cantor cube `2^{2^𝔠}` (`Set ℝ → Bool`) -/

namespace CantorCubeTwoToC

/-- The Cantor cube of weight `2^𝔠`: the product `Set ℝ → Bool` in `Type`. -/
abbrev Space : Type := Set ℝ → Bool

/-- `2^{2^𝔠}` is compact. -/
theorem compactSpace : CompactSpace Space := inferInstance

/-- `2^{2^𝔠}` is Hausdorff. -/
theorem t2Space : T2Space Space := inferInstance

/-- `2^{2^𝔠}` is nonempty. -/
theorem nonempty : Nonempty Space := ⟨fun _ ↦ false⟩

/-- `2^{2^𝔠}` is dyadic (witnessed by the identity map on `Set ℝ → Bool`). -/
theorem dyadicSpace : DyadicSpace Space :=
  ⟨⟨inferInstance, inferInstance, Or.inr ⟨Set ℝ, id, continuous_id, surjective_id⟩⟩⟩

/-- `2^{2^𝔠}` is zero-dimensional. -/
theorem zeroDimensionalSpace : ZeroDimensionalSpace Space := inferInstance

/-- `2^{2^𝔠}` contains a copy of `βℕ` via `u ↦ fun S ↦ decide ((Nat.cast ⁻¹' S) ∈ u)`. -/
theorem containsBetaNat : ContainsBetaNat Space := by
  classical
  let emb : Ultrafilter ℕ → Space := fun u S ↦ decide (((Nat.cast : ℕ → ℝ) ⁻¹' S) ∈ u)
  have hemb_cont : Continuous emb := by
    refine continuous_pi fun S ↦ ?_
    let A : Set ℕ := (Nat.cast : ℕ → ℝ) ⁻¹' S
    have hclopen : IsClopen {u : Ultrafilter ℕ | A ∈ u} :=
      ⟨ultrafilter_isClosed_basic A, ultrafilter_isOpen_basic A⟩
    rw [continuous_iff_continuousAt]
    intro u
    by_cases hu : A ∈ u
    · have hev : (fun v ↦ emb v S) =ᶠ[𝓝 u] fun _ ↦ true := by
        filter_upwards [hclopen.isOpen.mem_nhds hu] with v hv
        simp only [emb, A, hv, decide_true]
      exact continuousAt_const.congr hev.symm
    · have hev : (fun v ↦ emb v S) =ᶠ[𝓝 u] fun _ ↦ false := by
        filter_upwards [hclopen.isClosed.isOpen_compl.mem_nhds hu] with v hv
        have hv' : A ∉ v := hv
        simp only [emb, A, hv', decide_false]
      exact continuousAt_const.congr hev.symm
  have hemb_inj : Injective emb := by
    intro u v huv
    apply Ultrafilter.coe_injective
    ext A
    have hval := congrFun huv ((Nat.cast : ℕ → ℝ) '' A)
    have hpre : (Nat.cast : ℕ → ℝ) ⁻¹' ((Nat.cast : ℕ → ℝ) '' A) = A :=
      Nat.cast_injective.preimage_image A
    simp only [emb, hpre, decide_eq_decide] at hval
    exact hval
  exact ⟨⟨emb, (hemb_cont.isClosedEmbedding hemb_inj).isEmbedding⟩⟩

/-- `2^{2^𝔠}` does not have weight at most `𝔠`: every basis element containing the all-`false`
function contains a basic cylinder determined by finitely many coordinates, so a basis of size
`≤ 𝔠` can control at most `𝔠` coordinates, contradicting `#(Set ℝ) = 2^𝔠 > 𝔠`. -/
theorem not_weightAtMostContinuum : ¬WeightAtMostContinuum Space := by
  classical
  rintro ⟨⟨B, hB, hBcard⟩⟩
  let z : Space := fun _ ↦ false
  have hcyl : ∀ b : B, z ∈ b.val →
      ∃ F : Finset (Set ℝ), {f : Space | ∀ t ∈ F, f t = false} ⊆ b.val := by
    intro b hzb
    obtain ⟨F, t, ht, hFt⟩ := isOpen_pi_iff.1 (hB.isOpen b.property) z hzb
    refine ⟨F, fun f hf ↦ hFt fun s hs ↦ ?_⟩
    rw [hf s hs]
    exact (ht s hs).2
  let F : B → Finset (Set ℝ) := fun b ↦
    if h : z ∈ b.val then Classical.choose (hcyl b h) else ∅
  have hFspec : ∀ b : B, z ∈ b.val → {f : Space | ∀ t ∈ F b, f t = false} ⊆ b.val := by
    intro b hzb
    dsimp only [F]
    rw [dite_eq_left_of_eq_true (eq_true hzb)]
    exact Classical.choose_spec (hcyl b hzb)
  have hcov : ∀ s : Set ℝ, ∃ b : B, s ∈ F b := by
    intro s
    have hUo : IsOpen {f : Space | f s = false} :=
      show IsOpen ((fun f : Space ↦ f s) ⁻¹' {false}) from
        (isOpen_discrete _).preimage (continuous_apply s)
    obtain ⟨U, hUB, hzU, hUsub⟩ := hB.isOpen_iff.1 hUo z rfl
    refine ⟨⟨U, hUB⟩, ?_⟩
    by_contra hsF
    let g : Space := fun t ↦ if t = s then true else false
    have hg : g ∈ U := hFspec ⟨U, hUB⟩ hzU fun t ht ↦ by
      have hts : t ≠ s := fun h ↦ hsF (h ▸ ht)
      simp only [g, hts, ite_false]
    have hgs : g s = false := hUsub hg
    simp only [g, ite_true] at hgs
    exact Bool.false_ne_true hgs.symm
  let φ : Set ℝ → B × ℕ := fun s ↦
    let b := Classical.choose (hcov s)
    let hs : s ∈ F b := Classical.choose_spec (hcov s)
    (b, ((F b).equivFin ⟨s, hs⟩).val)
  have hφ : Injective φ := fun s₁ s₂ h ↦
    eq_of_pair_finset_equiv F (Classical.choose_spec (hcov s₁)) (Classical.choose_spec (hcov s₂))
      (congrArg Prod.fst h) (congrArg Prod.snd h)
  have hle : #(Set ℝ) ≤ #(B × ℕ) := Cardinal.mk_le_of_injective hφ
  exact not_mk_set_real_le_continuum (hle.trans (mk_prod_nat_le_continuum hBcard))

/-- `2^{2^𝔠}` is nontrivial. -/
theorem nontrivial : Nontrivial Space :=
  ⟨⟨fun _ ↦ false, fun _ ↦ true, fun h ↦ Bool.false_ne_true (congrFun h ∅)⟩⟩

/-- `2^{2^𝔠}` is not connected. -/
theorem not_preconnectedSpace : ¬PreconnectedSpace Space := by
  have : Nontrivial Space := nontrivial
  exact not_preconnectedSpace_of_nontrivial

/-- `2^{2^𝔠}` is not scattered: it has no isolated points. -/
theorem not_scatteredSpace : ¬ScatteredSpace Space := by
  classical
  intro h
  have : Infinite (Set ℝ) := infinite_set_real
  refine univ_nonempty.ne_empty (h.eq_empty_of_preperfect univ ?_)
  rw [preperfect_iff_nhds]
  intro x _ U hU
  obtain ⟨V, hVU, hVo, hxV⟩ := mem_nhds_iff.1 hU
  obtain ⟨F, t, ht, hFt⟩ := isOpen_pi_iff.1 hVo x hxV
  obtain ⟨s, hsF⟩ := Infinite.exists_notMem_finset F
  let y : Space := fun r ↦ if r = s then !x r else x r
  have hyV : y ∈ V := hFt fun r hr ↦ by
    have hrs : r ≠ s := fun heq ↦ hsF (heq ▸ hr)
    simpa only [y, hrs, ite_false] using (ht r hr).2
  have hyx : y ≠ x := fun heq ↦ by
    have hxs := congrFun heq s
    simp only [y, ite_true] at hxs
    cases h : x s <;> simp [h] at hxs
  exact ⟨y, ⟨hVU hyV, mem_univ y⟩, hyx⟩

end CantorCubeTwoToC

/-! ### 2. Fort space of cardinality `2^𝔠` (`OnePoint (WithDiscreteTopology (Set ℝ))`) -/

namespace FortTwoToC

/-- The Fort space of cardinality `2^𝔠`: the one-point compactification of `Set ℝ` with the
discrete topology, living in `Type`. -/
abbrev Space : Type := OnePoint (WithDiscreteTopology (Set ℝ))

private theorem uncountable_base : Uncountable (WithDiscreteTopology (Set ℝ)) := by
  have : Uncountable (Set ℝ) := uncountable_set_real
  exact (WithTopology.equiv (Set ℝ) ⊥).symm.injective.uncountable

/-- The Fort space of cardinality `2^𝔠` is compact. -/
theorem compactSpace : CompactSpace Space := inferInstance

/-- The Fort space of cardinality `2^𝔠` is Hausdorff. -/
theorem t2Space : T2Space Space := FortSpaces.t2Space

/-- The Fort space of cardinality `2^𝔠` is nonempty. -/
theorem nonempty : Nonempty Space := ⟨OnePoint.infty⟩

/-- The Fort space of cardinality `2^𝔠` is Eberlein compact. -/
theorem eberleinCompactSpace : EberleinCompactSpace Space :=
  CompactHausdorff.fort_eberleinCompact

/-- The Fort space of cardinality `2^𝔠` is hereditarily paracompact. -/
theorem hereditarilyParacompactSpace : HereditarilyParacompactSpace Space :=
  CompactHausdorff.fort_hereditarilyParacompact

/-- The Fort space of cardinality `2^𝔠` is scattered. -/
theorem scatteredSpace : ScatteredSpace Space :=
  scatteredSpace_of_forall_ne_isOpen_singleton OnePoint.infty fun x hx ↦ by
    rcases x with _ | a
    · exact absurd rfl hx
    · exact FortSpaces.isOpen_singleton_coe a

/-- The Fort space of cardinality `2^𝔠` is zero-dimensional. -/
theorem zeroDimensionalSpace : ZeroDimensionalSpace Space :=
  FortSpaces.zeroDimensionalSpace

/-- The Fort space of cardinality `2^𝔠` does not have weight at most `𝔠`: every isolated singleton
must belong to any topological basis. -/
theorem not_weightAtMostContinuum : ¬WeightAtMostContinuum Space := by
  rintro ⟨⟨B, hB, hBcard⟩⟩
  let emb : Set ℝ → Space := fun s ↦
    OnePoint.some ((WithTopology.equiv (Set ℝ) ⊥).symm s)
  have hemb_inj : Injective emb :=
    OnePoint.coe_injective.comp (WithTopology.equiv (Set ℝ) ⊥).symm.injective
  have hmem : ∀ s : Set ℝ, ({emb s} : Set Space) ∈ B := by
    intro s
    have hopen : IsOpen ({emb s} : Set Space) := FortSpaces.isOpen_singleton_coe _
    obtain ⟨U, hUB, hmemU, hUsub⟩ := hB.isOpen_iff.1 hopen (emb s) rfl
    have hEq : U = {emb s} := Subset.antisymm hUsub (singleton_subset_iff.2 hmemU)
    exact hEq ▸ hUB
  let φ : Set ℝ → B := fun s ↦ ⟨{emb s}, hmem s⟩
  have hφ : Injective φ := fun s₁ s₂ h ↦
    hemb_inj (singleton_injective (congrArg Subtype.val h))
  exact not_mk_set_real_le_continuum ((Cardinal.mk_le_of_injective hφ).trans hBcard)

/-- The Fort space of cardinality `2^𝔠` has cardinality strictly greater than `𝔠`. -/
theorem not_cardinalityAtMostContinuum : ¬(#Space ≤ 𝔠) := by
  intro hle
  let emb : Set ℝ → Space := fun s ↦
    OnePoint.some ((WithTopology.equiv (Set ℝ) ⊥).symm s)
  have hemb_inj : Injective emb :=
    OnePoint.coe_injective.comp (WithTopology.equiv (Set ℝ) ⊥).symm.injective
  exact not_mk_set_real_le_continuum ((Cardinal.mk_le_of_injective hemb_inj).trans hle)

/-- The Fort space of cardinality `2^𝔠` does not satisfy the countable chain condition. -/
theorem not_countableChainCondition :
    ¬∀ S : Set (Set Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable :=
  have : Uncountable (WithDiscreteTopology (Set ℝ)) := uncountable_base
  FortSpaces.not_countableChainCondition

/-- The Fort space of cardinality `2^𝔠` is not first countable. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology Space :=
  have : Uncountable (WithDiscreteTopology (Set ℝ)) := uncountable_base
  FortSpaces.not_firstCountableTopology

/-- The Fort space of cardinality `2^𝔠` is nontrivial. -/
theorem nontrivial : Nontrivial Space :=
  ⟨⟨OnePoint.infty, OnePoint.some ((WithTopology.equiv (Set ℝ) ⊥).symm ∅),
    (OnePoint.coe_ne_infty _).symm⟩⟩

/-- The Fort space of cardinality `2^𝔠` is not connected. -/
theorem not_preconnectedSpace : ¬PreconnectedSpace Space := by
  have : ScatteredSpace Space := scatteredSpace
  have : T2Space Space := t2Space
  have : TotallyDisconnectedSpace Space := inferInstance
  have : Nontrivial Space := nontrivial
  exact not_preconnectedSpace_of_nontrivial

end FortTwoToC

/-! ### 3. Stone–Čech compactification of a discrete space of size `𝔠` (`Ultrafilter ℝ`) -/

namespace StoneCechUncountable

/-- The Stone–Čech compactification `βD(𝔠)` of the discrete continuum `ℝ`, in `Type`. -/
abbrev Space : Type := Ultrafilter ℝ

/-- `βD(𝔠)` is compact. -/
theorem compactSpace : CompactSpace Space := inferInstance

/-- `βD(𝔠)` is Hausdorff. -/
theorem t2Space : T2Space Space := inferInstance

/-- `βD(𝔠)` is nonempty. -/
theorem nonempty : Nonempty Space := ⟨pure 0⟩

/-- `βD(𝔠)` is extremally disconnected. -/
theorem extremallyDisconnected : ExtremallyDisconnected Space :=
  extremallyDisconnected_ultrafilter ℝ

/-- `βD(𝔠)` contains a copy of `βℕ` via `Ultrafilter.map (Nat.cast : ℕ → ℝ)`. -/
theorem containsBetaNat : ContainsBetaNat Space := by
  let f : Ultrafilter ℕ → Space := fun u ↦ u.map (Nat.cast : ℕ → ℝ)
  have hf_cont : Continuous f := by
    refine ultrafilterBasis_is_basis.continuous_iff.2 ?_
    rintro _ ⟨A, rfl⟩
    exact ultrafilter_isOpen_basic ((Nat.cast : ℕ → ℝ) ⁻¹' A)
  have hf_inj : Injective f := by
    intro u v huv
    apply Ultrafilter.coe_injective
    ext A
    have hpre : (Nat.cast : ℕ → ℝ) ⁻¹' ((Nat.cast : ℕ → ℝ) '' A) = A :=
      Nat.cast_injective.preimage_image A
    have hmem : ((Nat.cast : ℕ → ℝ) '' A ∈ f u) ↔ ((Nat.cast : ℕ → ℝ) '' A ∈ f v) := by
      rw [huv]
    simp only [f, Ultrafilter.mem_map, hpre] at hmem
    exact hmem
  exact ⟨⟨f, (hf_cont.isClosedEmbedding hf_inj).isEmbedding⟩⟩

/-- `βD(𝔠)` does not satisfy the countable chain condition: the principal ultrafilters `{pure r}`
for `r : ℝ` form an uncountable pairwise disjoint family of nonempty open sets. -/
theorem not_countableChainCondition :
    ¬∀ S : Set (Set Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  intro h
  have hopen : ∀ r : ℝ, IsOpen ({(pure r : Space)} : Set Space) := by
    intro r
    have hEq : ({(pure r : Space)} : Set Space) = {u : Space | ({r} : Set ℝ) ∈ u} := by
      ext u
      simp only [mem_singleton_iff, mem_ofPred_eq]
      constructor
      · rintro rfl; exact mem_singleton r
      · intro hu; exact Ultrafilter.eq_of_le (Filter.le_pure_iff.2 hu)
    rw [hEq]
    exact ultrafilter_isOpen_basic {r}
  let U : ℝ → Set Space := fun r ↦ {pure r}
  have hU_inj : Injective U := fun r₁ r₂ heq ↦
    Ultrafilter.pure_injective (singleton_injective heq)
  have hcnt : (range U).Countable := h (range U)
    (forall_mem_range.2 fun r ↦ ⟨hopen r, singleton_nonempty _⟩)
    (by
      rintro _ ⟨r₁, rfl⟩ _ ⟨r₂, rfl⟩ hne
      exact disjoint_singleton.2 fun heq ↦ hne (congrArg singleton heq))
  have hreal : (Set.univ : Set ℝ).Countable :=
    countable_of_injective_of_countable_image hU_inj.injOn (by simpa using hcnt)
  exact Cardinal.not_countable_real hreal

/-- `βD(𝔠)` does not have weight at most `𝔠`: every basic clopen set `{u | S ∈ u}` (`S : Set ℝ`)
is compact and open, hence a finite union of basis elements, so `#(Set ℝ) ≤ #(Finset B)`. -/
theorem not_weightAtMostContinuum : ¬WeightAtMostContinuum Space := by
  classical
  rintro ⟨⟨B, hB, hBcard⟩⟩
  have hfin : ∀ S : Set ℝ, ∃ F : Finset B,
      {u : Space | S ∈ u} = ⋃ V ∈ F, V.val := by
    intro S
    have hcl : IsClosed {u : Space | S ∈ u} := ultrafilter_isClosed_basic S
    have hop : IsOpen {u : Space | S ∈ u} := ultrafilter_isOpen_basic S
    have hcov : ∀ u : {u : Space | S ∈ u}, ∃ V : B, u.val ∈ V.val ∧ V.val ⊆ {v | S ∈ v} := by
      intro u
      obtain ⟨V, hVB, huV, hVsub⟩ := hB.isOpen_iff.1 hop u.val u.property
      exact ⟨⟨V, hVB⟩, huV, hVsub⟩
    choose V hVmem hVsub using hcov
    obtain ⟨t, ht⟩ := hcl.isCompact.elim_finite_subcover
      (fun u : {u : Space | S ∈ u} ↦ (V u).val) (fun u ↦ hB.isOpen (V u).property)
      (fun u hu ↦ mem_iUnion.2 ⟨⟨u, hu⟩, hVmem ⟨u, hu⟩⟩)
    refine ⟨t.image V, Subset.antisymm ?_ ?_⟩
    · intro u hu
      obtain ⟨v, hvt, huv⟩ := mem_iUnion₂.1 (ht hu)
      exact mem_iUnion₂.2 ⟨V v, Finset.mem_image_of_mem V hvt, huv⟩
    · refine iUnion₂_subset fun W hW ↦ ?_
      rcases Finset.mem_image.1 hW with ⟨v, _, rfl⟩
      exact hVsub v
  choose F hF using hfin
  have hF_inj : Injective F := by
    intro S₁ S₂ hEq
    have hset : {u : Space | S₁ ∈ u} = {u : Space | S₂ ∈ u} := by
      rw [hF S₁, hF S₂, hEq]
    ext r
    have hr : (pure r : Space) ∈ {u : Space | S₁ ∈ u} ↔
        (pure r : Space) ∈ {u : Space | S₂ ∈ u} := by rw [hset]
    simpa only [mem_ofPred_eq, Ultrafilter.mem_pure] using hr
  exact not_mk_set_real_le_continuum
    ((Cardinal.mk_le_of_injective hF_inj).trans (mk_finset_le_continuum hBcard))

/-- `βD(𝔠)` is not scattered. -/
theorem not_scatteredSpace : ¬ScatteredSpace Space :=
  not_scatteredSpace_ultrafilter ℝ

/-- `βD(𝔠)` is nontrivial. -/
theorem nontrivial : Nontrivial Space :=
  ⟨⟨pure 0, pure 1, fun h ↦ zero_ne_one (Ultrafilter.pure_injective h)⟩⟩

/-- `βD(𝔠)` is not connected. -/
theorem not_preconnectedSpace : ¬PreconnectedSpace Space := by
  have : ExtremallyDisconnected Space := extremallyDisconnected
  have : TotallyDisconnectedSpace Space := inferInstance
  have : Nontrivial Space := nontrivial
  exact not_preconnectedSpace_of_nontrivial

end StoneCechUncountable

/-! ### 4. Closed ordinal space `[0, 𝔠⁺]` in `Type` (`WithTop CPlus`) -/

namespace ClosedOrdinalCPlus

/-- The well-ordered initial segment of `Set ℝ` consisting of elements with at most `𝔠`
predecessors under `WellOrderingRel`: a `Type 0` model of the ordinal `𝔠⁺`. -/
def CPlus : Type := {x : Set ℝ // #{y : Set ℝ | WellOrderingRel y x} ≤ 𝔠}

namespace CPlus

private theorem wo : IsWellOrder (Set ℝ) WellOrderingRel := inferInstance

/-- The well-order linear order on `CPlus` inherited from `WellOrderingRel` on `Set ℝ`. -/
instance instLinearOrder : LinearOrder CPlus where
  le a b := WellOrderingRel a.val b.val ∨ a = b
  lt a b := WellOrderingRel a.val b.val
  le_refl _ := Or.inr rfl
  le_trans a b c hab hbc := by
    rcases hab with h1 | rfl
    · rcases hbc with h2 | rfl
      · exact Or.inl (_root_.trans h1 h2)
      · exact Or.inl h1
    · exact hbc
  lt_iff_le_not_ge a b := by
    constructor
    · intro h
      refine ⟨Or.inl h, fun hba ↦ ?_⟩
      rcases hba with h' | rfl
      · exact irrefl_of WellOrderingRel _ (_root_.trans h h')
      · exact irrefl_of WellOrderingRel _ h
    · rintro ⟨h | rfl, hna⟩
      · exact h
      · exact False.elim (hna (Or.inr rfl))
  le_antisymm a b hab hba := by
    rcases hab with h1 | rfl
    · rcases hba with h2 | rfl
      · exact False.elim (irrefl_of WellOrderingRel _ (_root_.trans h1 h2))
      · rfl
    · rfl
  le_total a b := by
    rcases trichotomous_of WellOrderingRel a.val b.val with h | h | h
    · exact Or.inl (Or.inl h)
    · exact Or.inl (Or.inr (Subtype.ext h))
    · exact Or.inr (Or.inl h)
  toDecidableLE := Classical.decRel _

/-- `CPlus` is well-ordered under `<`. -/
instance instWellFoundedLT : WellFoundedLT CPlus :=
  ⟨(InvImage.wf Subtype.val wo.wf).apply⟩

/-- `CPlus` has cardinality strictly greater than `𝔠`. -/
theorem not_card_le_continuum : ¬(#CPlus ≤ 𝔠) := by
  intro hle
  let T : Set (Set ℝ) := {x : Set ℝ | ¬(#{y : Set ℝ | WellOrderingRel y x} ≤ 𝔠)}
  have hTne : T.Nonempty := by
    by_contra hemp
    rw [not_nonempty_iff_eq_empty] at hemp
    have hall : ∀ x : Set ℝ, #{y : Set ℝ | WellOrderingRel y x} ≤ 𝔠 := by
      intro x
      by_contra hx
      have : x ∈ T := hx
      rw [hemp] at this
      exact notMem_empty x this
    let φ : Set ℝ → CPlus := fun x ↦ ⟨x, hall x⟩
    have hφ : Injective φ := fun _ _ h ↦ congrArg Subtype.val h
    exact not_mk_set_real_le_continuum ((Cardinal.mk_le_of_injective hφ).trans hle)
  let m : Set ℝ := wo.wf.min T hTne
  have hmT : m ∈ T := wo.wf.min_mem T hTne
  have hpred : ∀ y : Set ℝ, WellOrderingRel y m → #{z : Set ℝ | WellOrderingRel z y} ≤ 𝔠 := by
    intro y hym
    by_contra hyT
    exact wo.wf.not_lt_min T hyT hym
  let ψ : {y : Set ℝ | WellOrderingRel y m} → CPlus := fun y ↦ ⟨y.val, hpred y.val y.property⟩
  have hψ : Injective ψ := fun _ _ h ↦ Subtype.ext (congrArg (Subtype.val : CPlus → Set ℝ) h)
  exact hmT ((Cardinal.mk_le_of_injective hψ).trans hle)

/-- `CPlus` is nonempty. -/
instance instNonempty : Nonempty CPlus := by
  by_contra h
  rw [not_nonempty_iff] at h
  have h0 : #CPlus = 0 := Cardinal.mk_eq_zero CPlus
  exact not_card_le_continuum (h0 ▸ zero_le)

/-- `CPlus` has a least element. -/
instance instOrderBot : OrderBot CPlus := WellFoundedLT.toOrderBot CPlus

/-- `CPlus` is a conditionally complete linear order with a least element. -/
instance instConditionallyCompleteLinearOrderBot : ConditionallyCompleteLinearOrderBot CPlus :=
  WellFoundedLT.conditionallyCompleteLinearOrderBot CPlus

/-- `CPlus` is a successor order. -/
instance instSuccOrder : SuccOrder CPlus := SuccOrder.ofLinearWellFoundedLT CPlus

/-- The order topology on `CPlus`. -/
instance instTopologicalSpace : TopologicalSpace CPlus := Preorder.topology CPlus

/-- `CPlus` carries its order topology. -/
instance instOrderTopology : OrderTopology CPlus := ⟨rfl⟩

/-- Every strict initial segment `Iio a` of `CPlus` has cardinality at most `𝔠`. -/
theorem card_Iio_le_continuum (a : CPlus) : #(Iio a) ≤ 𝔠 := by
  let φ : Iio a → {y : Set ℝ | WellOrderingRel y a.val} := fun b ↦
    ⟨b.val.val, show WellOrderingRel b.val.val a.val from b.property⟩
  have hφ : Injective φ := fun _ _ h ↦
    Subtype.ext (Subtype.ext
      (congrArg (Subtype.val : {y : Set ℝ | WellOrderingRel y a.val} → Set ℝ) h))
  exact (Cardinal.mk_le_of_injective hφ).trans a.property

/-- Every closed initial segment `Iic a` of `CPlus` has cardinality at most `𝔠`. -/
theorem card_Iic_le_continuum (a : CPlus) : #(Iic a) ≤ 𝔠 := by
  have hEq : Iic a = insert a (Iio a) := (insert_Iio (a := a)).symm
  rw [hEq]
  have hle : #(insert a (Iio a) : Set CPlus) ≤ #(Iio a) + 1 := Cardinal.mk_insert_le
  refine hle.trans ?_
  calc
    #(Iio a) + 1 ≤ 𝔠 + 𝔠 := add_le_add (card_Iio_le_continuum a)
      (le_of_lt (Cardinal.one_lt_aleph0.trans Cardinal.aleph0_lt_continuum))
    _ = 𝔠 := Cardinal.add_eq_self (le_of_lt Cardinal.aleph0_lt_continuum)

/-- `CPlus` has no greatest element. -/
instance instNoMaxOrder : NoMaxOrder CPlus := ⟨fun a ↦ by
  by_contra! h
  let φ : CPlus → Iic a := fun b ↦ ⟨b, h b⟩
  have hφ : Injective φ := fun _ _ heq ↦ congrArg Subtype.val heq
  exact not_card_le_continuum ((Cardinal.mk_le_of_injective hφ).trans (card_Iic_le_continuum a))⟩

/-- Every subset of `CPlus` of cardinality at most `𝔠` is bounded above. -/
theorem bddAbove_of_card_le_continuum {S : Set CPlus} (hS : #S ≤ 𝔠) : BddAbove S := by
  classical
  by_contra hnot
  rw [not_bddAbove_iff] at hnot
  have hemb : ∀ s : S, ∃ ι : Iio s.val → ℝ, Injective ι := by
    intro s
    have hle : #(Iio s.val) ≤ #ℝ := (card_Iio_le_continuum s.val).trans_eq Cardinal.mk_real.symm
    obtain ⟨f⟩ := (Cardinal.le_def _ _).1 hle
    exact ⟨f, f.injective⟩
  choose ι hι using hemb
  choose up hupS hupGt using hnot
  let φ : CPlus → S × ℝ := fun x ↦
    let s : S := ⟨up x, hupS x⟩
    (s, ι s ⟨x, hupGt x⟩)
  have hφ : Injective φ := fun x₁ x₂ h ↦
    eq_of_pair_inj (fun (s : S) (x : CPlus) ↦ x ∈ Iio s.val) ι hι
      (b₁ := ⟨up x₁, hupS x₁⟩) (b₂ := ⟨up x₂, hupS x₂⟩)
      (hupGt x₁) (hupGt x₂) (congrArg Prod.fst h) (congrArg Prod.snd h)
  have hle : #CPlus ≤ #(S × ℝ) := Cardinal.mk_le_of_injective hφ
  rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_real] at hle
  have hmul : #S * 𝔠 ≤ 𝔠 := by
    calc
      #S * 𝔠 ≤ 𝔠 * 𝔠 := mul_le_mul_left hS 𝔠
      _ = 𝔠 := Cardinal.mul_eq_self (le_of_lt Cardinal.aleph0_lt_continuum)
  exact not_card_le_continuum (hle.trans hmul)

/-- Every countable subset of `CPlus` is bounded above. -/
theorem bddAbove_of_countable {S : Set CPlus} (hS : S.Countable) : BddAbove S := by
  have : Countable S := hS.to_subtype
  exact bddAbove_of_card_le_continuum
    (Cardinal.mk_le_aleph0.trans (le_of_lt Cardinal.aleph0_lt_continuum))

/-- `CPlus` is ω-bounded: the closure of every countable set is compact. -/
theorem omegaBounded : ∀ S : Set CPlus, S.Countable → IsCompact (closure S) :=
  omegaBounded_of_countable_bddAbove fun _ ↦ bddAbove_of_countable

/-- `CPlus` is countably compact. -/
instance instCountablyCompactSpace : CountablyCompactSpace CPlus :=
  countablyCompactSpace_of_omegaBounded omegaBounded

/-- `CPlus` is not compact (a compact linear order has a greatest element). -/
theorem not_compactSpace : ¬CompactSpace CPlus := fun _ ↦ by
  obtain ⟨x, -, hx⟩ := isCompact_univ.exists_isGreatest (univ_nonempty (α := CPlus))
  obtain ⟨y, hy⟩ := exists_gt x
  exact (hy.trans_le (hx (mem_univ y))).false

/-- `CPlus` is not paracompact (a paracompact countably compact space is compact). -/
theorem not_paracompactSpace : ¬ParacompactSpace CPlus := fun _ ↦
  not_compactSpace compactSpace_of_paracompactSpace_of_countablyCompactSpace

end CPlus

/-- The closed ordinal space `[0, 𝔠⁺]`, realized in `Type` as `WithTop CPlus`. -/
abbrev Space : Type := WithTop CPlus

/-- `[0, 𝔠⁺]` is compact. -/
theorem compactSpace : CompactSpace Space := compactSpace_withTop

/-- `[0, 𝔠⁺]` is Hausdorff. -/
theorem t2Space : T2Space Space := inferInstance

/-- `[0, 𝔠⁺]` is nonempty. -/
theorem nonempty : Nonempty Space := ⟨⊤⟩

/-- `[0, 𝔠⁺]` is linearly orderable. -/
theorem linearlyOrderable :
    ∃ o : LinearOrder Space, @OrderTopology Space _ o.toPreorder :=
  ⟨inferInstance, inferInstance⟩

/-- Every closed initial segment `Iic a` in `[0, 𝔠⁺]` is open. -/
private theorem isOpen_Iic_space (a : Space) : IsOpen (Iic a) := by
  induction a using WithTop.recTopCoe with
  | top =>
    have hEq : Iic (⊤ : Space) = Set.univ := Iic_top
    rw [hEq]
    exact isOpen_univ
  | coe c =>
    have hEq : Iic (c : Space) = Iio ((Order.succ c : CPlus) : Space) := by
      ext x
      induction x using WithTop.recTopCoe with
      | top =>
        simp only [mem_Iic, mem_Iio, top_le_iff, WithTop.coe_ne_top, not_top_lt]
      | coe d =>
        simp only [mem_Iic, mem_Iio, WithTop.coe_le_coe, WithTop.coe_lt_coe, Order.lt_succ_iff]
    rw [hEq]
    exact isOpen_Iio

/-- `[0, 𝔠⁺]` is scattered: every nonempty subset has a least element, which is isolated in it. -/
theorem scatteredSpace : ScatteredSpace Space :=
  scatteredSpace_of_isOpen_Iic isOpen_Iic_space

/-- Every successor point `(Order.succ c : Space)` is isolated in `[0, 𝔠⁺]`. -/
private theorem isOpen_singleton_coe_succ (c : CPlus) :
    IsOpen ({((Order.succ c : CPlus) : Space)} : Set Space) := by
  have hEq : ({((Order.succ c : CPlus) : Space)} : Set Space) =
      Ioo (c : Space) ((Order.succ (Order.succ c) : CPlus) : Space) := by
    ext x
    induction x using WithTop.recTopCoe with
    | top =>
      simp only [mem_singleton_iff, mem_Ioo, WithTop.top_ne_coe, not_top_lt, and_false]
    | coe d =>
      simp only [mem_singleton_iff, mem_Ioo, WithTop.coe_eq_coe, WithTop.coe_lt_coe,
        Order.lt_succ_iff]
      exact ⟨fun h ↦ ⟨h ▸ Order.lt_succ c, h.le⟩,
        fun ⟨h1, h2⟩ ↦ le_antisymm h2 (Order.succ_le_of_lt h1)⟩
  rw [hEq]
  exact isOpen_Ioo

/-- `[0, 𝔠⁺]` has cardinality strictly greater than `𝔠`. -/
theorem not_cardinalityAtMostContinuum : ¬(#Space ≤ 𝔠) := fun hle ↦
  CPlus.not_card_le_continuum ((Cardinal.mk_le_of_injective WithTop.coe_injective).trans hle)

/-- `[0, 𝔠⁺]` does not have weight at most `𝔠`: every isolated successor singleton must belong to
any topological basis. -/
theorem not_weightAtMostContinuum : ¬WeightAtMostContinuum Space := by
  rintro ⟨⟨B, hB, hBcard⟩⟩
  let emb : CPlus → Space := fun c ↦ ((Order.succ c : CPlus) : Space)
  have hemb_inj : Injective emb := WithTop.coe_injective.comp Order.succ_injective
  have hmem : ∀ c : CPlus, ({emb c} : Set Space) ∈ B := by
    intro c
    obtain ⟨U, hUB, hcU, hUsub⟩ :=
      hB.isOpen_iff.1 (isOpen_singleton_coe_succ c) (emb c) rfl
    have hEq : U = {emb c} := Subset.antisymm hUsub (singleton_subset_iff.2 hcU)
    exact hEq ▸ hUB
  let φ : CPlus → B := fun c ↦ ⟨{emb c}, hmem c⟩
  have hφ : Injective φ := fun c₁ c₂ h ↦
    hemb_inj (singleton_injective (congrArg Subtype.val h))
  exact CPlus.not_card_le_continuum ((Cardinal.mk_le_of_injective hφ).trans hBcard)

/-- `[0, 𝔠⁺]` does not have countable tightness: `⊤` lies in the closure of `CPlus`, yet every
countable subset of `CPlus` is bounded above in `CPlus`. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace Space := by
  rintro ⟨hCT⟩
  let A : Set Space := range (WithTop.some : CPlus → Space)
  have htop_cl : (⊤ : Space) ∈ closure A := by
    rw [mem_closure_iff]
    intro U hUo htopU
    rcases CompactHausdorff.orderTopology_nhds_cases (hUo.mem_nhds htopU) with
      hall | ⟨a, ha, hsub⟩ | ⟨b, hb, _⟩ | ⟨_, b, _, hb, _⟩
    · exact ⟨((⊥ : CPlus) : Space), hall _, ⟨⊥, rfl⟩⟩
    · induction a using WithTop.recTopCoe with
      | top => exact False.elim (lt_irrefl (⊤ : Space) ha)
      | coe c =>
        refine ⟨((Order.succ c : CPlus) : Space),
          hsub (WithTop.coe_lt_coe.2 (Order.lt_succ c)), ⟨Order.succ c, rfl⟩⟩
    · exact False.elim (not_top_lt hb)
    · exact False.elim (not_top_lt hb)
  obtain ⟨C, hCA, hCc, htopC⟩ := hCT A ⊤ htop_cl
  let S : Set CPlus := (WithTop.some : CPlus → Space) ⁻¹' C
  have hSc : S.Countable := hCc.preimage WithTop.coe_injective
  obtain ⟨b, hb⟩ := CPlus.bddAbove_of_countable hSc
  obtain ⟨x, hxIoi, hxC⟩ := mem_closure_iff.1 htopC (Ioi (b : Space)) isOpen_Ioi
    (WithTop.coe_lt_top b)
  rcases hCA hxC with ⟨c, rfl⟩
  have hcb : c ≤ b := hb hxC
  have hbc : b < c := WithTop.coe_lt_coe.1 hxIoi
  exact not_lt_of_ge hcb hbc

/-- `[0, 𝔠⁺]` is not hereditarily paracompact: its open subspace `CPlus` is not paracompact. -/
theorem not_hereditarilyParacompactSpace : ¬HereditarilyParacompactSpace Space := fun ⟨hHP⟩ ↦ by
  have : ParacompactSpace (range (WithTop.some : CPlus → Space)) := hHP _
  let e : CPlus ≃ₜ range (WithTop.some : CPlus → Space) :=
    (WithTop.isEmbedding_coe (ι := CPlus)).toHomeomorph
  exact CPlus.not_paracompactSpace ((Homeomorph.paracompactSpace_iff e).2 inferInstance)

/-- `[0, 𝔠⁺]` does not satisfy the countable chain condition: its successor points form an
uncountable pairwise disjoint family of nonempty open singletons. -/
theorem not_countableChainCondition :
    ¬∀ S : Set (Set Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  intro h
  let U : CPlus → Set Space := fun c ↦ {((Order.succ c : CPlus) : Space)}
  have hU_inj : Injective U := fun c₁ c₂ heq ↦
    Order.succ_injective (WithTop.coe_injective (singleton_injective heq))
  have hcnt : (range U).Countable := h (range U)
    (forall_mem_range.2 fun c ↦ ⟨isOpen_singleton_coe_succ c, singleton_nonempty _⟩)
    (by
      rintro _ ⟨c₁, rfl⟩ _ ⟨c₂, rfl⟩ hne
      exact disjoint_singleton.2 fun heq ↦ hne (congrArg singleton heq))
  have hCcnt : (Set.univ : Set CPlus).Countable :=
    countable_of_injective_of_countable_image hU_inj.injOn (by simpa using hcnt)
  have : Countable CPlus := countable_univ_iff.1 hCcnt
  exact CPlus.not_card_le_continuum
    (Cardinal.mk_le_aleph0.trans (le_of_lt Cardinal.aleph0_lt_continuum))

/-- `[0, 𝔠⁺]` contains a nontrivial convergent sequence (the strictly increasing sequence
`0 < 1 < 2 < ⋯` in `CPlus` converging to its supremum). -/
theorem hasNontrivialConvergentSequence : HasNontrivialConvergentSequence Space := by
  let seq : ℕ → CPlus := Nat.rec ⊥ fun _ c ↦ Order.succ c
  have hmono : StrictMono seq := strictMono_nat_of_lt_succ fun n ↦ Order.lt_succ (seq n)
  have hbdd : BddAbove (range seq) := CPlus.bddAbove_of_countable (countable_range seq)
  have hlim : Tendsto seq atTop (𝓝 (⨆ n, seq n)) := tendsto_atTop_ciSup hmono.monotone hbdd
  refine ⟨⟨WithTop.some ∘ seq, ((⨆ n, seq n : CPlus) : Space),
    WithTop.coe_injective.comp hmono.injective, ?_⟩⟩
  exact ((WithTop.isEmbedding_coe (ι := CPlus)).continuous.tendsto _).comp hlim

/-- `[0, 𝔠⁺]` is nontrivial. -/
theorem nontrivial : Nontrivial Space :=
  ⟨⟨((⊥ : CPlus) : Space), ⊤, WithTop.coe_ne_top⟩⟩

/-- `[0, 𝔠⁺]` is not connected. -/
theorem not_preconnectedSpace : ¬PreconnectedSpace Space := by
  have : ScatteredSpace Space := scatteredSpace
  have : TotallyDisconnectedSpace Space := inferInstance
  have : Nontrivial Space := nontrivial
  exact not_preconnectedSpace_of_nontrivial

end ClosedOrdinalCPlus

end TopologyByExample

end

end _Consolidated_002
