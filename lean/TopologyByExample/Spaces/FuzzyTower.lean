/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Sequences
public import Mathlib.SetTheory.Cardinal.Continuum
public import TopologyByExample.Spaces.FranklinRajagopalan
public import TopologyByExample.Spaces.FranklinRajagopalanInitial
public import TopologyByExample.Spaces.FranklinRajagopalanPoint
public import TopologyByExample.Spaces.InjectiveMADCompact
public import TopologyByExample.Spaces.TinyBundle007
public import TopologyByExample.Spaces.OrderedTree
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcPathTools
public import TopologyByExample.Theorems.CorkscrewDispersionTree
public import TopologyByExample.Theorems.LeafBundle007
public import TopologyByExample.Theorems.LeafBundle009
public import TopologyByExample.Theorems.SparseTwin003
public import TopologyByExample.Theorems.SparseTwin007
public import TopologyByExample.Theorems.SparseTwin011
public import TopologyByExample.Theorems.SparseTwin013
public import TopologyByExample.Theorems.SparseTwin038
public import TopologyByExample.Theorems.TinyBundle001
public import TopologyByExample.Theorems.TinyBundle002
public import TopologyByExample.Theorems.TinyBundle011
public import TopologyByExample.Theorems.TinyBundle013
public import TopologyByExample.Theorems.TinyBundle032
public import TopologyByExample.Theorems.TreeIncidenceRealisation
public import TopologyByExample.Theorems.LeafBundle015
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.OpenNatExtension
public import TopologyByExample.Theorems.PointAttachment
public import TopologyByExample.Theorems.SparseTwin058
public import TopologyByExample.Theorems.TinyBundle019
public import TopologyByExample.Theorems.SparseTwin004
public import TopologyByExample.Theorems.SparseTwin009
public import TopologyByExample.Theorems.SparseTwin010
public import TopologyByExample.Theorems.SparseTwin012

/-!
# The fuzzy tower compactum

Take an `ω₁`-indexed strictly almost decreasing chain `(T α)_{α < ω₁}` of infinite subsets of `ℕ`
(the initial segment of the Franklin–Rajagopalan tower). For every finitely supported function
`f : ℕ → unitInterval`, record its values on `ℕ` together with `sup_{n ∈ T α} f n` for each
`α < ω₁`, and take the closure `Space` in `(ℕ ⊕ OmegaOne) → unitInterval`.

Because pointwise maximum and the coordinatewise homotopy `(x, y, t) ↦ max x (y - t)` commute
with finite suprema over each `T α`, the closure is arc-connected and locally arc-connected.
Rational finitely supported functions form a countable dense subset, so `Space` is separable.
The ordinal endpoints `x_α` witness the failure of countable tightness, and their scaled copies
embed `(ω₁ + 1) × [1/2, 1]`, ruling out complete normality via Katětov's theorem.
Finally, over fixed base coordinates `ℕ → unitInterval`, the excess tower coordinates are
governed by a single antitone function `OmegaOne → unitInterval`, yielding both cardinality
continuum and sequential compactness.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal TopologicalSpace Order
open scoped TopologyByExample unitInterval

namespace TopologyByExample.FuzzyTower

/-- The ambient Hilbert-like cube indexed by `ℕ` and `OmegaOne`. -/
abbrev Cube := (ℕ ⊕ OmegaOne) → I

/-- The `ω₁`-indexed strictly almost decreasing tower of infinite subsets of `ℕ`. -/
def towerSet (α : OmegaOne) : Set ℕ :=
  FranklinRajagopalan.shiftedTower (FranklinRajagopalan.initialIndex α)

private theorem towerSet_infinite (α : OmegaOne) : (towerSet α).Infinite :=
  FranklinRajagopalan.isTower_shiftedTower.infinite _

private theorem towerSet_almostSubset {α β : OmegaOne} (h : α ≤ β) :
    (towerSet β \ towerSet α).Finite :=
  FranklinRajagopalan.isTower_shiftedTower.almostSubset_of_le
    (FranklinRajagopalan.initialIndex_strictMono.monotone h)

private theorem towerSet_infinite_sdiff {α β : OmegaOne} (h : α < β) :
    (towerSet α \ towerSet β).Infinite :=
  FranklinRajagopalan.isTower_shiftedTower.infinite_sdiff_of_lt
    (FranklinRajagopalan.initialIndex_strictMono h)

/-- A finitely supported function `ℕ → I` represented by its finite support and values. -/
structure FinFun where
  /-- Support finset outside which the function vanishes. -/
  supp : Finset ℕ
  /-- Values in `[0, 1]`. -/
  val : ℕ → I
  /-- Vanishing outside `supp`. -/
  zero_outside : ∀ n, n ∉ supp → val n = 0

open Classical in
/-- Record a finitely supported function together with its suprema along each tower set. -/
def bits (f : FinFun) : Cube
  | .inl n => f.val n
  | .inr α => (f.supp.filter (· ∈ towerSet α)).sup f.val

/-- The fuzzy tower compactum: closure of `range bits` in `Cube`. -/
def Space : Set Cube := closure (range bits)

instance : CompactSpace Space := isCompact_iff_compactSpace.mp isClosed_closure.isCompact

private def point (f : FinFun) : Space := ⟨bits f, subset_closure (mem_range_self f)⟩

instance : Nonempty Space := ⟨point ⟨∅, fun _ ↦ 0, fun _ _ ↦ rfl⟩⟩

private theorem bits_inr_eq_sSup (f : FinFun) (α : OmegaOne) :
    bits f (.inr α) = ⨆ n ∈ towerSet α, f.val n := by
  classical
  change (f.supp.filter (· ∈ towerSet α)).sup f.val = ⨆ n ∈ towerSet α, f.val n
  apply le_antisymm
  · refine Finset.sup_le fun n hn ↦ ?_
    have hnT : n ∈ towerSet α := (Finset.mem_filter.mp hn).2
    exact le_iSup₂_of_le n hnT le_rfl
  · refine iSup₂_le fun n hnT ↦ ?_
    by_cases hns : n ∈ f.supp
    · exact Finset.le_sup (f := f.val) (Finset.mem_filter.mpr ⟨hns, hnT⟩)
    · rw [f.zero_outside n hns]
      exact bot_le

/-- `Space` is separable: finitely supported rational-valued functions are dense. -/
theorem separable : SeparableSpace Space := by
  let Q := {q : ℚ // (0 : ℚ) ≤ q ∧ q ≤ 1}
  have : Countable Q := Subtype.countable
  let mkFinFun (l : List (ℕ × Q)) : FinFun :=
    { supp := (l.map Prod.fst).toFinset
      val := fun n ↦ match l.find? (fun p ↦ p.1 == n) with
        | none => 0
        | some p => ⟨(p.2.val : ℝ), by exact_mod_cast p.2.property.1,
            by exact_mod_cast p.2.property.2⟩
      zero_outside := fun n hn ↦ by
        have hnone : l.find? (fun p ↦ p.1 == n) = none := by
          rw [List.find?_eq_none]
          intro p hp
          simp only [beq_iff_eq]
          intro hpn
          exact hn (List.mem_toFinset.mpr (List.mem_map.mpr ⟨p, hp, hpn⟩))
        simp only [hnone] }
  refine ⟨⟨range (fun l ↦ point (mkFinFun l)), countable_range _, fun x ↦ ?_⟩⟩
  rw [mem_closure_iff]
  intro U hUo hxU
  obtain ⟨W, hWo, rfl⟩ := isOpen_induced_iff.mp hUo
  obtain ⟨f, hfb⟩ : ∃ f : FinFun, bits f ∈ W := by
    obtain ⟨_, hfW, ⟨f, rfl⟩⟩ := mem_closure_iff.mp x.property W hWo hxU
    exact ⟨f, hfW⟩
  obtain ⟨F, V, hV, hFV⟩ := isOpen_pi_iff.mp hWo (bits f) hfb
  have hε : ∃ ε : ℝ, 0 < ε ∧ ∀ p ∈ F, Metric.ball (bits f p) ε ⊆ V p := by
    have h1 : ∀ p ∈ F, ∃ ε : ℝ, 0 < ε ∧ Metric.ball (bits f p) ε ⊆ V p :=
      fun p hp ↦ Metric.isOpen_iff.mp (hV p hp).1 (bits f p) (hV p hp).2
    choose ε hεp hεsub using h1
    by_cases hF : F.Nonempty
    · let S_eps := F.attach.image fun p ↦ ε p.val p.property
      have hSne : S_eps.Nonempty := by
        obtain ⟨p, hp⟩ := hF
        exact ⟨ε p hp, Finset.mem_image.mpr ⟨⟨p, hp⟩, Finset.mem_attach _ _, rfl⟩⟩
      let δ := S_eps.min' hSne
      have hδpos : 0 < δ := by
        obtain ⟨q, _, heq⟩ := Finset.mem_image.mp (Finset.min'_mem S_eps hSne)
        change 0 < S_eps.min' hSne
        rw [← heq]
        exact hεp q.val q.property
      refine ⟨δ, hδpos, fun p hp z hz ↦ hεsub p hp ?_⟩
      exact Metric.mem_ball.mpr (lt_of_lt_of_le (Metric.mem_ball.mp hz)
        (Finset.min'_le S_eps _ (Finset.mem_image.mpr ⟨⟨p, hp⟩, Finset.mem_attach _ _, rfl⟩)))
    · exact ⟨1, zero_lt_one, fun p hp ↦ (hF ⟨p, hp⟩).elim⟩
  obtain ⟨ε, hεpos, hεsub⟩ := hε
  have hrat : ∀ n ∈ f.supp, ∃ q : Q, |(q.val : ℝ) - (f.val n : ℝ)| < ε := by
    intro n _
    let a : ℝ := max 0 ((f.val n : ℝ) - ε / 2)
    let b : ℝ := min 1 ((f.val n : ℝ) + ε / 2)
    have hab : a < b := by
      have h0 : (0 : ℝ) ≤ f.val n := (f.val n).property.1
      have h1 : (f.val n : ℝ) ≤ 1 := (f.val n).property.2
      dsimp only [a, b]
      rw [max_lt_iff, lt_min_iff, lt_min_iff]
      constructor <;> constructor <;> linarith
    obtain ⟨q, hqa, hqb⟩ := exists_rat_btwn hab
    have hq0 : (0 : ℚ) ≤ q := by exact_mod_cast le_trans (le_max_left _ _) hqa.le
    have hq1 : q ≤ 1 := by exact_mod_cast le_trans hqb.le (min_le_left _ _)
    refine ⟨⟨q, hq0, hq1⟩, abs_lt.mpr ⟨?_, ?_⟩⟩
    · have : (f.val n : ℝ) - ε / 2 < q := lt_of_le_of_lt (le_max_right _ _) hqa
      linarith
    · have : (q : ℝ) < (f.val n : ℝ) + ε / 2 := lt_of_lt_of_le hqb (min_le_right _ _)
      linarith
  choose q_of hq_of using hrat
  let l : List (ℕ × Q) := f.supp.attach.toList.map fun ⟨n, hn⟩ ↦ (n, q_of n hn)
  have hval_diff : ∀ n : ℕ, |((mkFinFun l).val n : ℝ) - (f.val n : ℝ)| < ε := by
    intro n
    by_cases hns : n ∈ f.supp
    · have hmem : (n, q_of n hns) ∈ l :=
        List.mem_map.mpr ⟨⟨n, hns⟩, Finset.mem_toList.mpr (Finset.mem_attach _ _), rfl⟩
      have hfind : l.find? (fun p ↦ p.1 == n) = some (n, q_of n hns) := by
        cases hres : l.find? (fun p ↦ p.1 == n) with
        | none =>
          have := (List.find?_eq_none.mp hres) (n, q_of n hns) hmem
          simp only [BEq.rfl, not_true_eq_false] at this
        | some p =>
          have hp_mem := List.mem_of_find?_eq_some hres
          have hp_eq : p.1 = n := by simpa only [beq_iff_eq] using List.find?_some hres
          have hp_eq' : p = (n, q_of n hns) := by
            obtain ⟨⟨k, hk⟩, _, rfl⟩ := List.mem_map.mp hp_mem
            dsimp only at hp_eq
            subst hp_eq
            rfl
          rw [hp_eq']
      simpa only [mkFinFun, hfind] using hq_of n hns
    · have hnone : l.find? (fun p ↦ p.1 == n) = none := by
        rw [List.find?_eq_none]
        intro p hp
        obtain ⟨⟨k, hk⟩, _, rfl⟩ := List.mem_map.mp hp
        simp only [beq_iff_eq]
        rintro rfl
        exact hns hk
      simp only [mkFinFun, hnone, f.zero_outside n hns, Set.Icc.coe_zero, sub_self, abs_zero]
      exact hεpos
  have hbits_diff : ∀ p : ℕ ⊕ OmegaOne, dist (bits (mkFinFun l) p) (bits f p) < ε := by
    rintro (n | α)
    · simpa only [bits, Subtype.dist_eq, Real.dist_eq] using hval_diff n
    · classical
      rw [Subtype.dist_eq, Real.dist_eq, abs_lt]
      have hsupp : (mkFinFun l).supp = f.supp := by
        ext n
        simp only [mkFinFun, List.mem_toFinset, List.mem_map]
        constructor
        · rintro ⟨p, hp, rfl⟩
          obtain ⟨⟨k, hk⟩, _, rfl⟩ := List.mem_map.mp hp
          exact hk
        · intro hn
          exact ⟨(n, q_of n hn),
            List.mem_map.mpr ⟨⟨n, hn⟩, Finset.mem_toList.mpr (Finset.mem_attach _ _), rfl⟩, rfl⟩
      let S := f.supp.filter (· ∈ towerSet α)
      have h1 : bits (mkFinFun l) (.inr α) = S.sup (mkFinFun l).val := by
        simp only [bits, hsupp, S]
      have h2 : bits f (.inr α) = S.sup f.val := rfl
      rw [h1, h2]
      by_cases hSne : S.Nonempty
      · obtain ⟨n₁, hn₁, heq₁⟩ := Finset.exists_mem_eq_sup S hSne (mkFinFun l).val
        obtain ⟨n₂, hn₂, heq₂⟩ := Finset.exists_mem_eq_sup S hSne f.val
        have hle₁ : ((mkFinFun l).val n₂ : ℝ) ≤ ((S.sup (mkFinFun l).val : I) : ℝ) :=
          Finset.le_sup (f := (mkFinFun l).val) hn₂
        have hle₂ : (f.val n₁ : ℝ) ≤ ((S.sup f.val : I) : ℝ) := Finset.le_sup (f := f.val) hn₁
        have hd₁ := abs_lt.mp (hval_diff n₁)
        have hd₂ := abs_lt.mp (hval_diff n₂)
        rw [heq₁] at hle₁ ⊢
        rw [heq₂] at hle₂ ⊢
        constructor <;> linarith
      · rw [Finset.not_nonempty_iff_eq_empty] at hSne
        simp only [hSne, Finset.sup_empty, Icc.coe_bot, sub_self, Left.neg_neg_iff, hεpos, and_self]
  refine ⟨point (mkFinFun l), ?_, mem_range_self l⟩
  change bits (mkFinFun l) ∈ W
  apply hFV
  intro p hp
  exact hεsub p hp (hbits_diff p)

private def clampSub (a b : I) : I :=
  ⟨max 0 ((a : ℝ) - (b : ℝ)), le_max_left _ _,
    max_le zero_le_one (by linarith [a.property.2, b.property.1])⟩

private theorem continuous_clampSub : Continuous (fun p : I × I ↦ clampSub p.1 p.2) :=
  Continuous.subtype_mk
    (continuous_const.max ((continuous_subtypeVal.comp continuous_fst).sub
      (continuous_subtypeVal.comp continuous_snd))) _

private theorem max_mem_space {x y : Space} : (fun p ↦ max (x.val p) (y.val p)) ∈ Space := by
  let op : Cube × Cube → Cube := fun pq p ↦ max (pq.1 p) (pq.2 p)
  have hopc : Continuous op :=
    continuous_pi fun p ↦ ((continuous_apply p).comp continuous_fst).max
      ((continuous_apply p).comp continuous_snd)
  have hop_range : ∀ f g : FinFun, op (bits f, bits g) ∈ range bits := by
    intro f g
    let h : FinFun :=
      { supp := f.supp ∪ g.supp
        val := fun n ↦ max (f.val n) (g.val n)
        zero_outside := fun n hn ↦ by
          rw [Finset.mem_union, not_or] at hn
          rw [f.zero_outside n hn.1, g.zero_outside n hn.2, max_self] }
    refine ⟨h, funext fun p ↦ ?_⟩
    rcases p with n | α
    · rfl
    · rw [bits_inr_eq_sSup, show op (bits f, bits g) (.inr α) =
          max (bits f (.inr α)) (bits g (.inr α)) from rfl,
        bits_inr_eq_sSup, bits_inr_eq_sSup]
      apply le_antisymm
      · refine iSup₂_le fun n hn ↦ ?_
        exact max_le_max (le_iSup₂_of_le n hn le_rfl) (le_iSup₂_of_le n hn le_rfl)
      · exact max_le
          (iSup₂_le fun n hn ↦ le_iSup₂_of_le n hn (le_max_left _ _))
          (iSup₂_le fun n hn ↦ le_iSup₂_of_le n hn (le_max_right _ _))
  have hmem : (x.val, y.val) ∈ closure (range bits ×ˢ range bits) := by
    rw [closure_prod_eq]
    exact ⟨x.property, y.property⟩
  have himg := image_closure_subset_closure_image hopc (mem_image_of_mem op hmem)
  refine closure_mono ?_ himg
  rintro _ ⟨⟨_, _⟩, ⟨⟨f, rfl⟩, ⟨g, rfl⟩⟩, rfl⟩
  exact hop_range f g

private def slide (x y : Cube) (t : I) : Cube :=
  fun p ↦ max (x p) (clampSub (y p) t)

private theorem continuous_slide :
    Continuous (fun q : (Cube × Cube) × I ↦ slide q.1.1 q.1.2 q.2) := by
  refine continuous_pi fun p ↦ ?_
  have h1 : Continuous fun q : (Cube × Cube) × I ↦ q.1.1 p :=
    (continuous_apply p).comp (continuous_fst.comp continuous_fst)
  have h2 : Continuous fun q : (Cube × Cube) × I ↦ clampSub (q.1.2 p) q.2 := by
    change Continuous ((fun r : I × I ↦ clampSub r.1 r.2) ∘
      fun q : (Cube × Cube) × I ↦ (q.1.2 p, q.2))
    exact continuous_clampSub.comp
      (((continuous_apply p).comp (continuous_snd.comp continuous_fst)).prodMk continuous_snd)
  exact h1.max h2

private theorem slide_mem_space {x y : Space} (t : I) : slide x.val y.val t ∈ Space := by
  have hop_range : ∀ (f g : FinFun) (t : I), slide (bits f) (bits g) t ∈ range bits := by
    intro f g t
    let h : FinFun :=
      { supp := f.supp ∪ g.supp
        val := fun n ↦ max (f.val n) (clampSub (g.val n) t)
        zero_outside := fun n hn ↦ by
          rw [Finset.mem_union, not_or] at hn
          rw [f.zero_outside n hn.1, g.zero_outside n hn.2]
          apply Subtype.ext
          simp [clampSub, t.property.1] }
    refine ⟨h, funext fun p ↦ ?_⟩
    rcases p with n | α
    · rfl
    · rw [bits_inr_eq_sSup, show slide (bits f) (bits g) t (.inr α) =
          max (bits f (.inr α)) (clampSub (bits g (.inr α)) t) from rfl,
        bits_inr_eq_sSup, bits_inr_eq_sSup]
      let sg : I := ⨆ k ∈ towerSet α, g.val k
      let sh : I := ⨆ k ∈ towerSet α, h.val k
      apply le_antisymm
      · refine iSup₂_le fun n hn ↦ max_le_max (le_iSup₂_of_le n hn le_rfl) ?_
        change max 0 ((g.val n : ℝ) - (t : ℝ)) ≤ max 0 ((sg : ℝ) - (t : ℝ))
        have hle : (g.val n : ℝ) ≤ (sg : ℝ) :=
          le_iSup₂_of_le (f := fun k _ ↦ g.val k) n hn le_rfl
        exact max_le_max_left 0 (by linarith)
      · refine max_le (iSup₂_le fun n hn ↦ le_iSup₂_of_le n hn (le_max_left _ _)) ?_
        change max 0 ((sg : ℝ) - (t : ℝ)) ≤ (sh : ℝ)
        refine max_le sh.property.1 ?_
        rw [sub_le_iff_le_add]
        have hsup_le : sg ≤ ⟨min 1 ((sh : ℝ) + (t : ℝ)),
            le_min zero_le_one (by linarith [sh.property.1, t.property.1]),
            min_le_left _ _⟩ := by
          refine iSup₂_le fun n hn ↦ ?_
          change (g.val n : ℝ) ≤ min 1 ((sh : ℝ) + (t : ℝ))
          refine le_min (g.val n).property.2 ?_
          have hhn : (h.val n : ℝ) ≤ (sh : ℝ) :=
            le_iSup₂_of_le (f := fun k _ ↦ h.val k) n hn le_rfl
          have h1 : (g.val n : ℝ) - (t : ℝ) ≤ (h.val n : ℝ) :=
            le_trans (le_max_right 0 _) (le_max_right _ _)
          linarith
        exact le_trans hsup_le (min_le_right _ _)
  have hmem : ((x.val, y.val), t) ∈ closure ((range bits ×ˢ range bits) ×ˢ ({t} : Set I)) := by
    rw [closure_prod_eq, closure_prod_eq]
    exact ⟨⟨x.property, y.property⟩, subset_closure (mem_singleton t)⟩
  have himg := image_closure_subset_closure_image continuous_slide (mem_image_of_mem _ hmem)
  refine closure_mono ?_ himg
  rintro _ ⟨⟨⟨_, _⟩, s⟩, ⟨⟨⟨f, rfl⟩, ⟨g, rfl⟩⟩, hs⟩, rfl⟩
  exact hop_range f g s

private theorem arcJoined_of_le_in_box {U : Set Cube} (hUbox : ∀ a b c : Cube, a ∈ U → b ∈ U →
    (∀ p, a p ≤ c p ∧ c p ≤ b p) → c ∈ U) {x y : Space} (hx : x.val ∈ U) (hy : y.val ∈ U)
    (hle : ∀ p, x.val p ≤ y.val p) :
    ArcJoined (⟨x, hx⟩ : (Subtype.val ⁻¹' U : Set Space)) ⟨y, hy⟩ := by
  intro hne_xy
  have hxy : x ≠ y := fun h ↦ hne_xy (Subtype.ext h)
  let D : Set ℝ := range fun p : ℕ ⊕ OmegaOne ↦ (y.val p : ℝ) - (x.val p : ℝ)
  have hDbdd : BddAbove D := ⟨1, by
    rintro _ ⟨p, rfl⟩
    linarith [(y.val p).property.2, (x.val p).property.1]⟩
  let T : ℝ := sSup D
  have hTpos : 0 < T := by
    have hex : ∃ p, x.val p ≠ y.val p := by
      by_contra h; push Not at h; exact hxy (Subtype.ext (funext h))
    obtain ⟨p, hp⟩ := hex
    have hlt : (x.val p : ℝ) < (y.val p : ℝ) := lt_of_le_of_ne (hle p) (fun h ↦ hp (Subtype.ext h))
    exact lt_of_lt_of_le (sub_pos.mpr hlt) (le_csSup hDbdd (mem_range_self p))
  have hTle1 : T ≤ 1 := csSup_le ⟨_, mem_range_self (.inl 0)⟩ fun _ ⟨p, hp⟩ ↦ by
    subst hp; linarith [(y.val p).property.2, (x.val p).property.1]
  let sc (s : I) : I :=
    ⟨(1 - (s : ℝ)) * T, mul_nonneg (sub_nonneg.mpr s.property.2) hTpos.le,
      by nlinarith [s.property.1, s.property.2]⟩
  have hsc_cont : Continuous sc :=
    Continuous.subtype_mk ((continuous_const.sub continuous_subtypeVal).mul continuous_const) _
  have hslide_U : ∀ s : I, slide x.val y.val (sc s) ∈ U := fun s ↦
    hUbox x.val y.val _ hx hy fun p ↦
      ⟨le_max_left _ _, max_le (hle p) (by
        change max 0 ((y.val p : ℝ) - (sc s : ℝ)) ≤ (y.val p : ℝ)
        exact max_le (y.val p).property.1 (by linarith [(sc s).property.1]))⟩
  have hslide_cont : Continuous (fun s : I ↦ slide x.val y.val (sc s)) := by
    change Continuous ((fun q : (Cube × Cube) × I ↦ slide q.1.1 q.1.2 q.2) ∘
      fun s : I ↦ ((x.val, y.val), sc s))
    exact continuous_slide.comp (continuous_const.prodMk hsc_cont)
  let γ : Path (⟨x, hx⟩ : (Subtype.val ⁻¹' U : Set Space)) ⟨y, hy⟩ :=
    { toFun := fun s ↦ ⟨⟨slide x.val y.val (sc s), slide_mem_space (sc s)⟩, hslide_U s⟩
      continuous_toFun := Continuous.subtype_mk (Continuous.subtype_mk hslide_cont _) _
      source' := by
        apply Subtype.ext; apply Subtype.ext; funext p; apply Subtype.ext
        have hleT : (y.val p : ℝ) - (x.val p : ℝ) ≤ T := le_csSup hDbdd (mem_range_self p)
        change max (x.val p : ℝ) (max 0 ((y.val p : ℝ) - (1 - 0) * T)) = (x.val p : ℝ)
        rw [sub_zero, one_mul, max_eq_left]
        exact max_le (x.val p).property.1 (by linarith)
      target' := by
        apply Subtype.ext; apply Subtype.ext; funext p; apply Subtype.ext
        change max (x.val p : ℝ) (max 0 ((y.val p : ℝ) - (1 - 1) * T)) = (y.val p : ℝ)
        rw [sub_self, zero_mul, sub_zero, max_eq_right (y.val p).property.1,
          max_eq_right (show (x.val p : ℝ) ≤ (y.val p : ℝ) from hle p)] }
  refine ⟨γ, fun s₁ s₂ heq ↦ ?_⟩
  by_contra hne
  have hlt_or : (s₁ : ℝ) < (s₂ : ℝ) ∨ (s₂ : ℝ) < (s₁ : ℝ) :=
    lt_or_gt_of_ne fun h ↦ hne (Subtype.ext h)
  have hstep : ∀ a b : I, (a : ℝ) < (b : ℝ) →
      slide x.val y.val (sc a) ≠ slide x.val y.val (sc b) := by
    intro a b hab hEq
    have hltT : (1 - (b : ℝ)) * T < T := by nlinarith [a.property.1]
    obtain ⟨_, ⟨p, rfl⟩, hp⟩ := exists_lt_of_lt_csSup ⟨_, mem_range_self (.inl 0)⟩ hltT
    have hp_eq := congrArg Subtype.val (congrFun hEq p)
    change max (x.val p : ℝ) (max 0 ((y.val p : ℝ) - (1 - (a : ℝ)) * T)) =
      max (x.val p : ℝ) (max 0 ((y.val p : ℝ) - (1 - (b : ℝ)) * T)) at hp_eq
    have h1 : (x.val p : ℝ) < (y.val p : ℝ) - (1 - (b : ℝ)) * T := by linarith
    have h2 : (y.val p : ℝ) - (1 - (a : ℝ)) * T < (y.val p : ℝ) - (1 - (b : ℝ)) * T := by
      nlinarith
    have hpos : 0 < (y.val p : ℝ) - (1 - (b : ℝ)) * T := lt_of_le_of_lt (x.val p).property.1 h1
    rw [max_eq_right hpos.le, max_eq_right h1.le] at hp_eq
    have h3 : max (x.val p : ℝ) (max 0 ((y.val p : ℝ) - (1 - (a : ℝ)) * T)) <
        (y.val p : ℝ) - (1 - (b : ℝ)) * T :=
      max_lt h1 (max_lt hpos h2)
    linarith
  have hval : slide x.val y.val (sc s₁) = slide x.val y.val (sc s₂) :=
    congrArg (fun z ↦ z.val.val) heq
  rcases hlt_or with h | h
  · exact hstep s₁ s₂ h hval
  · exact hstep s₂ s₁ h hval.symm

private theorem injectivelyPathConnected_box {U : Set Cube}
    (hUbox : ∀ a b c : Cube, a ∈ U → b ∈ U →
      (∀ p, min (a p) (b p) ≤ c p ∧ c p ≤ max (a p) (b p)) → c ∈ U) :
    InjectivelyPathConnectedSpace (Subtype.val ⁻¹' U : Set Space) := by
  have hUord : ∀ a b c : Cube, a ∈ U → b ∈ U → (∀ p, a p ≤ c p ∧ c p ≤ b p) → c ∈ U :=
    fun a b c ha hb h ↦ hUbox a b c ha hb fun p ↦
      ⟨le_trans (min_le_left _ _) (h p).1, le_trans (h p).2 (le_max_right _ _)⟩
  constructor
  intro a b hab
  let z : Space := ⟨fun p ↦ max (a.val.val p) (b.val.val p), max_mem_space⟩
  have hzU : z.val ∈ U := hUbox a.val.val b.val.val z.val a.property b.property fun p ↦
    ⟨min_le_max, le_rfl⟩
  have h1 : ArcJoined a ⟨z, hzU⟩ := arcJoined_of_le_in_box hUord a.property hzU fun p ↦
    le_max_left _ _
  have h2 : ArcJoined b ⟨z, hzU⟩ := arcJoined_of_le_in_box hUord b.property hzU fun p ↦
    le_max_right _ _
  exact (h1.trans h2.symm) hab

/-- `Space` is locally arc connected. -/
theorem locallyArcConnected : LocallyInjectivelyPathConnectedSpace Space := by
  constructor
  intro x U hUo hxU
  obtain ⟨W, hWo, rfl⟩ := isOpen_induced_iff.mp hUo
  obtain ⟨F, V, hV, hFV⟩ := isOpen_pi_iff.mp hWo x.val hxU
  have hI : ∀ p ∈ F, ∃ a b : ℝ, a < (x.val p : ℝ) ∧ (x.val p : ℝ) < b ∧
      {t : I | a < (t : ℝ) ∧ (t : ℝ) < b} ⊆ V p := by
    intro p hp
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp (hV p hp).1 (x.val p) (hV p hp).2
    refine ⟨(x.val p : ℝ) - ε, (x.val p : ℝ) + ε, by linarith, by linarith, fun t ht ↦ hball ?_⟩
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_lt]
    constructor <;> linarith [ht.1, ht.2]
  choose a b ha hb hsub using hI
  let B : Set Cube := {y | ∀ p (hp : p ∈ F), a p hp < (y p : ℝ) ∧ (y p : ℝ) < b p hp}
  have hBo : IsOpen B := by
    have heq : B = ⋂ p ∈ F.attach,
        {y : Cube | a p.val p.property < (y p.val : ℝ) ∧ (y p.val : ℝ) < b p.val p.property} := by
      ext y; simp only [Sum.forall, mem_ofPred_eq, Finset.mem_attach, iInter_true, mem_iInter,
          Subtype.forall, B]
    rw [heq]
    refine isOpen_biInter_finset fun p _ ↦ ?_
    have hc : Continuous (fun y : Cube ↦ (y p.val : ℝ)) :=
      continuous_subtypeVal.comp (continuous_apply p.val)
    exact (isOpen_lt continuous_const hc).inter (isOpen_lt hc continuous_const)
  have hxB : x.val ∈ B := fun p hp ↦ ⟨ha p hp, hb p hp⟩
  have hBW : B ⊆ W := fun y hy ↦ hFV fun p hp ↦ hsub p hp (hy p hp)
  have hBbox : ∀ u v w : Cube, u ∈ B → v ∈ B →
      (∀ p, min (u p) (v p) ≤ w p ∧ w p ≤ max (u p) (v p)) → w ∈ B := by
    intro u v w hu hv h p hp
    have h1 := (h p).1
    have h2 := (h p).2
    change min (u p : ℝ) (v p : ℝ) ≤ (w p : ℝ) at h1
    change (w p : ℝ) ≤ max (u p : ℝ) (v p : ℝ) at h2
    exact ⟨lt_of_lt_of_le (lt_min (hu p hp).1 (hv p hp).1) h1,
      lt_of_le_of_lt h2 (max_lt (hu p hp).2 (hv p hp).2)⟩
  exact ⟨Subtype.val ⁻¹' B, hBo.preimage continuous_subtypeVal, hxB, preimage_mono hBW,
    injectivelyPathConnected_box hBbox⟩

/-- `Space` is arc connected. -/
theorem arcConnected : InjectivelyPathConnectedSpace Space := by
  have : InjectivelyPathConnectedSpace (Subtype.val ⁻¹' (univ : Set Cube) : Set Space) :=
    injectivelyPathConnected_box fun _ _ _ _ _ _ ↦ trivial
  let e : (Subtype.val ⁻¹' (univ : Set Cube) : Set Space) ≃ₜ Space :=
    { toFun := Subtype.val
      invFun := fun x ↦ ⟨x, trivial⟩
      left_inv := fun _ ↦ rfl
      right_inv := fun _ ↦ rfl
      continuous_toFun := continuous_subtypeVal
      continuous_invFun := continuous_id.subtype_mk _ }
  exact injectivelyPathConnectedSpace_of_continuous_bijective e.continuous e.injective e.surjective

private def cutCube (α : WithTop OmegaOne) : Cube
  | .inl _ => 0
  | .inr β => if (β : WithTop OmegaOne) < α then 1 else 0

private theorem cutCube_mem_space (α : WithTop OmegaOne) : cutCube α ∈ Space := by
  classical
  rw [Space, mem_closure_iff]
  intro W hWo hαW
  obtain ⟨F, V, hV, hFV⟩ := isOpen_pi_iff.mp hWo (cutCube α) hαW
  let N : ℕ := (F.biUnion fun p ↦ match p with | .inl n => {n + 1} | .inr _ => ∅).sup id
  let I_lt : Finset OmegaOne := F.biUnion fun p ↦ match p with
    | .inr β => if (β : WithTop OmegaOne) < α then {β} else ∅
    | .inl _ => ∅
  let I_ge : Finset OmegaOne := F.biUnion fun p ↦ match p with
    | .inr β => if α ≤ (β : WithTop OmegaOne) then {β} else ∅
    | .inl _ => ∅
  have hI_lt : ∀ β ∈ I_lt, (β : WithTop OmegaOne) < α := by
    intro β hβ
    obtain ⟨p, _, hp⟩ := Finset.mem_biUnion.mp hβ
    rcases p with n | β'
    · simp only [Finset.notMem_empty] at hp
    · by_cases h : (β' : WithTop OmegaOne) < α
      · simp only [h, ↓reduceIte, Finset.mem_singleton] at hp
        exact hp ▸ h
      · simp only [h, ↓reduceIte, Finset.notMem_empty] at hp
  have hI_ge : ∀ γ ∈ I_ge, α ≤ (γ : WithTop OmegaOne) := by
    intro γ hγ
    obtain ⟨p, _, hp⟩ := Finset.mem_biUnion.mp hγ
    rcases p with n | γ'
    · simp only [Finset.notMem_empty] at hp
    · by_cases h : α ≤ (γ' : WithTop OmegaOne)
      · simp only [h, ↓reduceIte, Finset.mem_singleton] at hp
        exact hp ▸ h
      · simp only [h, ↓reduceIte, Finset.notMem_empty] at hp
  have hex_n : ∃ n : ℕ, N ≤ n ∧ (∀ β ∈ I_lt, n ∈ towerSet β) ∧ (∀ γ ∈ I_ge, n ∉ towerSet γ) := by
    cases α with
    | top =>
      have hge_empty : I_ge = ∅ := by
        ext γ
        simp only [Finset.notMem_empty, iff_false]
        intro hγ
        exact (WithTop.coe_lt_top γ).not_ge (hI_ge γ hγ)
      let base : OmegaOne := I_lt.sup id
      have hfin : ((Finset.range N : Set ℕ) ∪ ⋃ β ∈ I_lt, (towerSet base \ towerSet β)).Finite :=
        (Finset.finite_toSet _).union
          (I_lt.finite_toSet.biUnion fun β hβ ↦
            towerSet_almostSubset (Finset.le_sup (f := id) hβ))
      obtain ⟨n, hnT, hnBad⟩ := ((towerSet_infinite base).sdiff hfin).nonempty
      refine ⟨n, ?_, ?_, by simp [hge_empty]⟩
      · by_contra hlt
        exact hnBad (Or.inl (Finset.mem_range.mpr (not_le.mp hlt)))
      · intro β hβ
        by_contra hnot
        exact hnBad (Or.inr (mem_biUnion hβ ⟨hnT, hnot⟩))
    | coe α₀ =>
      by_cases hlt_ne : I_lt.Nonempty
      · let β₀ := I_lt.max' hlt_ne
        have hβ₀_lt : β₀ < α₀ := WithTop.coe_lt_coe.mp (hI_lt β₀ (Finset.max'_mem I_lt hlt_ne))
        have hfin : ((Finset.range N : Set ℕ) ∪
            (⋃ β ∈ I_lt, (towerSet β₀ \ towerSet β)) ∪
            (⋃ γ ∈ I_ge, (towerSet γ \ towerSet α₀))).Finite :=
          ((Finset.finite_toSet _).union (I_lt.finite_toSet.biUnion fun β hβ ↦
            towerSet_almostSubset (Finset.le_max' I_lt β hβ))).union
          (I_ge.finite_toSet.biUnion fun γ hγ ↦
            towerSet_almostSubset (WithTop.coe_le_coe.mp (hI_ge γ hγ)))
        obtain ⟨n, ⟨hnβ₀, hnα₀⟩, hnBad⟩ := ((towerSet_infinite_sdiff hβ₀_lt).sdiff hfin).nonempty
        refine ⟨n, ?_, ?_, ?_⟩
        · by_contra hlt
          exact hnBad (Or.inl (Or.inl (Finset.mem_range.mpr (not_le.mp hlt))))
        · intro β hβ
          by_contra hnot
          exact hnBad (Or.inl (Or.inr (mem_biUnion hβ ⟨hnβ₀, hnot⟩)))
        · intro γ hγ hnγ
          exact hnBad (Or.inr (mem_biUnion hγ ⟨hnγ, hnα₀⟩))
      · rw [Finset.not_nonempty_iff_eq_empty] at hlt_ne
        have hco : (towerSet α₀)ᶜ.Infinite :=
          FranklinRajagopalan.infinite_cotower (FranklinRajagopalan.initialIndex α₀)
        have hfin : ((Finset.range N : Set ℕ) ∪
            ⋃ γ ∈ I_ge, (towerSet γ \ towerSet α₀)).Finite :=
          (Finset.finite_toSet _).union (I_ge.finite_toSet.biUnion fun γ hγ ↦
            towerSet_almostSubset (WithTop.coe_le_coe.mp (hI_ge γ hγ)))
        obtain ⟨n, hnα₀, hnBad⟩ := (hco.sdiff hfin).nonempty
        refine ⟨n, ?_, by simp [hlt_ne], ?_⟩
        · by_contra hlt
          exact hnBad (Or.inl (Finset.mem_range.mpr (not_le.mp hlt)))
        · intro γ hγ hnγ
          exact hnBad (Or.inr (mem_biUnion hγ ⟨hnγ, hnα₀⟩))
  obtain ⟨n, hnN, hn_lt, hn_ge⟩ := hex_n
  let f : FinFun :=
    { supp := {n}
      val := fun k ↦ if k = n then 1 else 0
      zero_outside := fun k hk ↦ by simp only [Finset.mem_singleton.not.mp hk, ↓reduceIte] }
  refine ⟨bits f, hFV fun p hp ↦ ?_, mem_range_self f⟩
  have heq : bits f p = cutCube α p := by
    rcases p with k | β
    · have hklt : k < N := by
        have hmem : k + 1 ∈ F.biUnion fun p ↦ match p with | .inl n => {n + 1} | .inr _ => ∅ :=
          Finset.mem_biUnion.mpr ⟨.inl k, hp, Finset.mem_singleton_self _⟩
        exact Nat.lt_of_succ_le (Finset.le_sup (f := id) hmem)
      have hkn : k ≠ n := (lt_of_lt_of_le hklt hnN).ne
      simp only [bits, hkn, ↓reduceIte, cutCube, f]
    · by_cases hβα : (β : WithTop OmegaOne) < α
      · have hβ_mem : β ∈ I_lt := Finset.mem_biUnion.mpr ⟨.inr β, hp, by simp [hβα]⟩
        have hnβ : n ∈ towerSet β := hn_lt β hβ_mem
        rw [bits_inr_eq_sSup]
        simp only [cutCube, hβα, ↓reduceIte]
        apply le_antisymm (show (⨆ n ∈ towerSet β, f.val n) ≤ 1 from unitInterval.le_one _)
        exact le_iSup₂_of_le n hnβ (by simp only [↓reduceIte, Std.le_refl, f])
      · have hαβ : α ≤ (β : WithTop OmegaOne) := not_lt.mp hβα
        have hβ_mem : β ∈ I_ge := Finset.mem_biUnion.mpr ⟨.inr β, hp, by simp [hαβ]⟩
        have hnβ : n ∉ towerSet β := hn_ge β hβ_mem
        rw [bits_inr_eq_sSup]
        simp only [cutCube, hβα, ↓reduceIte]
        apply le_antisymm _ (show (0 : I) ≤ (⨆ n ∈ towerSet β, f.val n) from unitInterval.nonneg _)
        refine iSup₂_le fun k hk ↦ ?_
        have hkn : k ≠ n := fun h ↦ hnβ (h ▸ hk)
        simp only [hkn, ↓reduceIte, Std.le_refl, f]
  rw [heq]
  exact (hV p hp).2

private def cutPt (α : WithTop OmegaOne) : Space := ⟨cutCube α, cutCube_mem_space α⟩

/-- `Space` does not have countable tightness. -/
theorem not_countablyTight : ¬CountablyTightSpace Space := by
  intro hct
  let A : Set Space := range (fun α : OmegaOne ↦ cutPt (α : WithTop OmegaOne))
  have hmem : cutPt ⊤ ∈ closure A := by
    rw [mem_closure_iff]
    intro U hUo hxU
    obtain ⟨W, hWo, rfl⟩ := isOpen_induced_iff.mp hUo
    obtain ⟨F, V, hV, hFV⟩ := isOpen_pi_iff.mp hWo (cutCube ⊤) hxU
    let S : Finset OmegaOne := F.biUnion fun p ↦ match p with | .inr β => {β} | .inl _ => ∅
    let α₀ : OmegaOne := Order.succ (S.sup id)
    refine ⟨cutPt α₀, ?_, mem_range_self α₀⟩
    change cutCube α₀ ∈ W
    apply hFV
    intro p hp
    have heq : cutCube α₀ p = cutCube ⊤ p := by
      rcases p with k | β
      · rfl
      · have hβS : β ∈ S := Finset.mem_biUnion.mpr ⟨.inr β, hp, Finset.mem_singleton_self _⟩
        have hlt : β < α₀ := lt_of_le_of_lt (Finset.le_sup (f := id) hβS) (Order.lt_succ _)
        simp only [cutCube, WithTop.coe_lt_coe.mpr hlt, ↓reduceIte, WithTop.coe_lt_top]
    rw [heq]
    exact (hV p hp).2
  obtain ⟨C, hCA, hCcnt, hxC⟩ := hct.out A (cutPt ⊤) hmem
  choose idx hidx using fun x : C ↦ hCA x.property
  have : Countable C := hCcnt.to_subtype
  obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable (countable_range idx)
  let O : Set Space := {y | (1 / 2 : ℝ) < (y.val (Sum.inr γ) : ℝ)}
  have hOo : IsOpen O := isOpen_lt continuous_const
    (continuous_subtypeVal.comp ((continuous_apply (Sum.inr γ)).comp continuous_subtypeVal))
  have hxO : cutPt ⊤ ∈ O := by
    change (1 / 2 : ℝ) < (cutCube ⊤ (.inr γ) : ℝ)
    simp only [cutCube, WithTop.coe_lt_top, ↓reduceIte, Set.Icc.coe_one]
    norm_num
  obtain ⟨y, hyO, hyC⟩ := mem_closure_iff.mp hxC O hOo hxO
  have hy_eq : y = cutPt (idx ⟨y, hyC⟩) := (hidx ⟨y, hyC⟩).symm
  have hle : idx ⟨y, hyC⟩ ≤ γ := hγ (mem_range_self (⟨y, hyC⟩ : C))
  have hzero : y.val (.inr γ) = 0 := by
    rw [hy_eq]
    change cutCube (idx ⟨y, hyC⟩ : WithTop OmegaOne) (.inr γ) = 0
    simp only [cutCube, not_lt.mpr (WithTop.coe_le_coe.mpr hle), ↓reduceIte]
  have : (1 / 2 : ℝ) < (0 : ℝ) := by simpa [O, hzero] using hyO
  norm_num at this

private theorem smul_mem_space (c : I) {x : Space} :
    (fun p ↦ ⟨(c : ℝ) * (x.val p : ℝ),
      mul_nonneg c.property.1 (x.val p).property.1,
      by nlinarith [c.property.1, c.property.2, (x.val p).property.1, (x.val p).property.2]⟩) ∈
      Space := by
  let op : Cube → Cube := fun y p ↦
    ⟨(c : ℝ) * (y p : ℝ),
      mul_nonneg c.property.1 (y p).property.1,
      by nlinarith [c.property.1, c.property.2, (y p).property.1, (y p).property.2]⟩
  have hopc : Continuous op := continuous_pi fun p ↦
    Continuous.subtype_mk (continuous_const.mul (continuous_subtypeVal.comp (continuous_apply p))) _
  have hop_range : ∀ f : FinFun, op (bits f) ∈ range bits := by
    intro f
    let g : FinFun :=
      { supp := f.supp
        val := fun n ↦ ⟨(c : ℝ) * (f.val n : ℝ),
          mul_nonneg c.property.1 (f.val n).property.1,
          by nlinarith [c.property.1, c.property.2, (f.val n).property.1, (f.val n).property.2]⟩
        zero_outside := fun n hn ↦ by
          apply Subtype.ext
          simp only [f.zero_outside n hn, Icc.coe_zero, mul_zero] }
    refine ⟨g, funext fun p ↦ ?_⟩
    rcases p with n | α
    · rfl
    · classical
      apply Subtype.ext
      change (((f.supp.filter (· ∈ towerSet α)).sup g.val : I) : ℝ) =
        (c : ℝ) * (((f.supp.filter (· ∈ towerSet α)).sup f.val : I) : ℝ)
      let S := f.supp.filter (· ∈ towerSet α)
      by_cases hSne : S.Nonempty
      · obtain ⟨n₁, hn₁, heq₁⟩ := Finset.exists_mem_eq_sup S hSne g.val
        obtain ⟨n₂, hn₂, heq₂⟩ := Finset.exists_mem_eq_sup S hSne f.val
        have hle₁ : (g.val n₂ : ℝ) ≤ ((S.sup g.val : I) : ℝ) := Finset.le_sup (f := g.val) hn₂
        have hle₂ : (f.val n₁ : ℝ) ≤ ((S.sup f.val : I) : ℝ) := Finset.le_sup (f := f.val) hn₁
        apply le_antisymm
        · rw [heq₁]
          exact mul_le_mul_of_nonneg_left hle₂ c.property.1
        · rw [heq₂]
          exact hle₁
      · rw [Finset.not_nonempty_iff_eq_empty] at hSne
        simp only [hSne, Finset.sup_empty, Icc.coe_bot, mul_zero, S]
  have himg := image_closure_subset_closure_image hopc (mem_image_of_mem op x.property)
  refine closure_mono ?_ himg
  rintro _ ⟨_, ⟨f, rfl⟩, rfl⟩
  exact hop_range f

/-- `Space` is not completely normal (it contains `[1, ω₁] × [1/2, 1]`). -/
theorem not_completelyNormal : ¬CompletelyNormalSpace Space := by
  intro hcn
  let topSeg : Set (WithTop OmegaOne) := Ioi ((⊥ : OmegaOne) : WithTop OmegaOne)
  let half : Set I := {t : I | (1 / 2 : ℝ) ≤ (t : ℝ)}
  have htopSeg_cl : IsClosed topSeg := by
    have hcompl : topSegᶜ = Iio ((Order.succ (⊥ : OmegaOne) : OmegaOne) : WithTop OmegaOne) := by
      ext α
      simp only [topSeg, mem_compl_iff, mem_Ioi, not_lt, mem_Iio]
      cases α with
      | top => simp only [WithTop.coe_bot, le_bot_iff, top_ne_bot, not_top_lt]
      | coe α₀ =>
        exact WithTop.coe_le_coe.trans (Order.lt_succ_iff.symm.trans WithTop.coe_lt_coe.symm)
    rw [← isOpen_compl_iff, hcompl]
    exact isOpen_Iio
  have hhalf_cl : IsClosed half := isClosed_le continuous_const continuous_subtypeVal
  have : CompactSpace topSeg := isCompact_iff_compactSpace.mp htopSeg_cl.isCompact
  have : CompactSpace half := isCompact_iff_compactSpace.mp hhalf_cl.isCompact
  have hcont_cut : Continuous (fun α : WithTop OmegaOne ↦ cutCube α) := by
    refine continuous_pi fun p ↦ ?_
    rcases p with n | β
    · exact continuous_const
    · have hcl : IsClopen {α : WithTop OmegaOne | (β : WithTop OmegaOne) < α} := by
        have heq : {α : WithTop OmegaOne | (β : WithTop OmegaOne) < α} =
            Ioi (β : WithTop OmegaOne) := rfl
        rw [heq]
        refine ⟨?_, isOpen_Ioi⟩
        have hcompl : (Ioi (β : WithTop OmegaOne))ᶜ =
            Iio ((Order.succ β : OmegaOne) : WithTop OmegaOne) := by
          ext α
          simp only [mem_compl_iff, mem_Ioi, not_lt, mem_Iio]
          cases α with
          | top => simp only [top_le_iff, WithTop.coe_ne_top, not_top_lt]
          | coe α₀ =>
            exact WithTop.coe_le_coe.trans (Order.lt_succ_iff.symm.trans WithTop.coe_lt_coe.symm)
        rw [← isOpen_compl_iff, hcompl]
        exact isOpen_Iio
      have hfun : (fun α : WithTop OmegaOne ↦ cutCube α (.inr β)) =
          fun α ↦ if α ∈ {α : WithTop OmegaOne | (β : WithTop OmegaOne) < α}
            then (1 : I) else 0 := rfl
      rw [hfun]
      exact continuous_if (by simp [hcl.frontier_eq]) continuous_const.continuousOn
        continuous_const.continuousOn
  let emb : topSeg × half → Space := fun p ↦
    ⟨fun q ↦ ⟨(p.2.val : ℝ) * (cutCube p.1.val q : ℝ),
      mul_nonneg p.2.val.property.1 (cutCube p.1.val q).property.1,
      by nlinarith [p.2.val.property.1, p.2.val.property.2,
        (cutCube p.1.val q).property.1, (cutCube p.1.val q).property.2]⟩,
      smul_mem_space p.2.val (x := cutPt p.1.val)⟩
  have hemb_cont : Continuous emb := Continuous.subtype_mk
    (continuous_pi fun q ↦ Continuous.subtype_mk
      ((continuous_subtypeVal.comp (continuous_subtypeVal.comp continuous_snd)).mul
        (continuous_subtypeVal.comp ((continuous_apply q).comp
          (hcont_cut.comp (continuous_subtypeVal.comp continuous_fst))))) _) _
  have hemb_inj : Function.Injective emb := by
    intro ⟨⟨α₁, hα₁⟩, t₁⟩ ⟨⟨α₂, hα₂⟩, t₂⟩ heq
    have hval := congrArg Subtype.val heq
    have hα : α₁ = α₂ := by
      by_contra hne
      rcases lt_or_gt_of_ne hne with hlt | hgt
      · cases α₁ with
        | top => exact (not_top_lt hlt).elim
        | coe β =>
          have h1 := congrArg Subtype.val (congrFun hval (.inr β))
          simp only [emb, cutCube, lt_irrefl, ↓reduceIte, Set.Icc.coe_zero, mul_zero,
            hlt, Set.Icc.coe_one, mul_one] at h1
          have ht₂ : (1 / 2 : ℝ) ≤ (t₂.val : ℝ) := t₂.property
          linarith
      · cases α₂ with
        | top => exact (not_top_lt hgt).elim
        | coe β =>
          have h1 := congrArg Subtype.val (congrFun hval (.inr β))
          simp only [emb, cutCube, lt_irrefl, ↓reduceIte, Set.Icc.coe_zero, mul_zero,
            hgt, Set.Icc.coe_one, mul_one] at h1
          have ht₁ : (1 / 2 : ℝ) ≤ (t₁.val : ℝ) := t₁.property
          linarith
    subst hα
    have ht : t₁ = t₂ := by
      have h0 := congrArg Subtype.val (congrFun hval (.inr ⊥))
      have hlt : ((⊥ : OmegaOne) : WithTop OmegaOne) < α₁ := hα₁
      simp only [emb, cutCube, hlt, ↓reduceIte, Set.Icc.coe_one, mul_one] at h0
      exact Subtype.ext (Subtype.ext h0)
    exact Prod.ext (Subtype.ext rfl) ht
  have hemb : IsEmbedding emb := (hemb_cont.isClosedEmbedding hemb_inj).isEmbedding
  have hcn_prod : CompletelyNormalSpace (topSeg × half) :=
    hemb.completelyNormalSpace
  have hnot_pn : ¬PerfectlyNormalSpace topSeg := by
    intro hpn
    let topPt : topSeg := ⟨⊤, WithTop.coe_lt_top ⊥⟩
    have hgd : IsGδ ({topPt} : Set topSeg) := hpn.closed_gdelta isClosed_singleton
    obtain ⟨U, hUo, hUeq⟩ := hgd.eq_iInter_nat
    have hbelow : ∀ n : ℕ, ∃ β : OmegaOne,
        ∀ α : topSeg, (β : WithTop OmegaOne) < α.val → α ∈ U n := by
      intro n
      have hmem : topPt ∈ U n := by
        have : topPt ∈ ⋂ k, U k := hUeq.symm ▸ mem_singleton topPt
        exact mem_iInter.mp this n
      obtain ⟨W, hWo, hWU⟩ := isOpen_induced_iff.mp (hUo n)
      rw [← hWU] at hmem
      obtain ⟨a, ha, hsub⟩ :=
        (nhds_top_basis (α := WithTop OmegaOne)).mem_iff.mp (hWo.mem_nhds hmem)
      cases a with
      | top => exact (lt_irrefl _ ha).elim
      | coe β => exact ⟨β, fun α hα ↦ hWU ▸ hsub hα⟩
    choose β hβ using hbelow
    obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable (countable_range β)
    let δ : OmegaOne := Order.succ γ
    have hδ_pos : ((⊥ : OmegaOne) : WithTop OmegaOne) < (δ : WithTop OmegaOne) :=
      WithTop.coe_lt_coe.mpr (lt_of_le_of_lt bot_le (Order.lt_succ γ))
    have hδ_in : (⟨(δ : WithTop OmegaOne), hδ_pos⟩ : topSeg) ∈ ⋂ n, U n := by
      refine mem_iInter.mpr fun n ↦ hβ n _ ?_
      exact WithTop.coe_lt_coe.mpr (lt_of_le_of_lt (hγ (mem_range_self n)) (Order.lt_succ γ))
    rw [← hUeq, mem_singleton_iff] at hδ_in
    have := congrArg Subtype.val hδ_in
    exact WithTop.coe_ne_top this
  let seq : ℕ → half := fun n ↦
    ⟨⟨1 / 2 + 1 / (2 * ((n : ℝ) + 1)), by positivity, by
      have : (1 : ℝ) / (2 * ((n : ℝ) + 1)) ≤ 1 / 2 := by
        apply one_div_le_one_div_of_le (by norm_num)
        linarith
      linarith⟩, by
      change (1 / 2 : ℝ) ≤ 1 / 2 + 1 / (2 * ((n : ℝ) + 1))
      have : (0 : ℝ) ≤ 1 / (2 * ((n : ℝ) + 1)) := by positivity
      linarith⟩
  let limPt : half := ⟨⟨1 / 2, by norm_num, by norm_num⟩, by change (1 / 2 : ℝ) ≤ 1 / 2; rfl⟩
  have hseq_lim : Tendsto seq atTop (𝓝 limPt) := by
    rw [tendsto_subtype_rng, tendsto_subtype_rng]
    have h0 : Tendsto (fun n : ℕ ↦ (1 : ℝ) / (2 * ((n : ℝ) + 1))) atTop (𝓝 0) := by
      have h1 : Tendsto (fun n : ℕ ↦ (1 : ℝ) / ((n : ℝ) + 1)) atTop (𝓝 0) :=
        tendsto_one_div_add_atTop_nhds_zero_nat
      simpa [div_eq_mul_inv, mul_comm, mul_left_comm, mul_assoc] using h1.const_mul (1 / 2 : ℝ)
    simpa [seq, limPt] using h0.const_add (1 / 2 : ℝ)
  have hseq_ne : ∀ n, seq n ≠ limPt := fun n heq ↦ by
    have hval := congrArg (fun z : half ↦ (z.val : ℝ)) heq
    change (1 / 2 : ℝ) + 1 / (2 * ((n : ℝ) + 1)) = 1 / 2 at hval
    have hpos : (0 : ℝ) < 1 / (2 * ((n : ℝ) + 1)) := by positivity
    linarith
  exact TopologyByExample.not_completelyNormalSpace_prod hnot_pn hseq_lim hseq_ne hcn_prod

private def base (x : Space) (n : ℕ) : I := x.val (.inl n)

private def baseSup (b : ℕ → I) (α : OmegaOne) : I := ⨆ n ∈ towerSet α, b n

private theorem inr_ge_base (x : Space) (α : OmegaOne) (n : ℕ) (hn : n ∈ towerSet α) :
    base x n ≤ x.val (.inr α) := by
  have hcl : IsClosed {y : Cube | y (Sum.inl n) ≤ y (Sum.inr α)} :=
    isClosed_le (continuous_apply (Sum.inl n)) (continuous_apply (Sum.inr α))
  have hsub : range bits ⊆ {y : Cube | y (Sum.inl n) ≤ y (Sum.inr α)} := by
    rintro _ ⟨f, rfl⟩
    change f.val n ≤ bits f (.inr α)
    rw [bits_inr_eq_sSup]
    exact le_iSup₂_of_le n hn le_rfl
  exact closure_minimal hsub hcl x.property

private theorem inr_ge_baseSup (x : Space) (α : OmegaOne) :
    baseSup (base x) α ≤ x.val (.inr α) :=
  iSup₂_le fun n hn ↦ inr_ge_base x α n hn

private theorem inr_step_le (x : Space) {α β : OmegaOne} (h : α ≤ β) :
    x.val (.inr β) ≤ max ((towerSet_almostSubset h).toFinset.sup (base x)) (x.val (.inr α)) := by
  let F := (towerSet_almostSubset h).toFinset
  have hcl : IsClosed {y : Cube |
      y (Sum.inr β) ≤ max (F.sup (fun n ↦ y (Sum.inl n))) (y (Sum.inr α))} := by
    refine isClosed_le (continuous_apply (Sum.inr β))
      (Continuous.max ?_ (continuous_apply (Sum.inr α)))
    refine Finset.induction_on F continuous_const fun k s _ ih ↦ ?_
    simp only [Finset.sup_insert]
    exact (continuous_apply (Sum.inl k)).max ih
  have hsub : range bits ⊆
      {y : Cube | y (Sum.inr β) ≤ max (F.sup (fun n ↦ y (Sum.inl n))) (y (Sum.inr α))} := by
    rintro _ ⟨f, rfl⟩
    change bits f (.inr β) ≤ max (F.sup f.val) (bits f (.inr α))
    rw [bits_inr_eq_sSup, bits_inr_eq_sSup]
    refine iSup₂_le fun n hnβ ↦ ?_
    by_cases hnα : n ∈ towerSet α
    · exact le_trans (le_iSup₂_of_le n hnα le_rfl) (le_max_right _ _)
    · have hnF : n ∈ F := (towerSet_almostSubset h).mem_toFinset.mpr ⟨hnβ, hnα⟩
      exact le_trans (Finset.le_sup (f := f.val) hnF) (le_max_left _ _)
  exact closure_minimal hsub hcl x.property

private def excess (x : Space) (α : OmegaOne) : I :=
  ⨆ (β : OmegaOne) (_ : α ≤ β) (_ : baseSup (base x) β < x.val (.inr β)), x.val (.inr β)

private theorem excess_antitone (x : Space) : Antitone (excess x) := by
  intro α₁ α₂ h
  refine iSup_le fun β ↦ iSup_le fun hβ ↦ iSup_le fun hlt ↦ ?_
  exact le_iSup_of_le β (le_iSup_of_le (h.trans hβ) (le_iSup_of_le hlt le_rfl))

private theorem inr_eq_max_excess (x : Space) (α : OmegaOne) :
    x.val (.inr α) = max (baseSup (base x) α) (excess x α) := by
  have hex_le : excess x α ≤ x.val (.inr α) := by
    refine iSup_le fun β ↦ iSup_le fun hαβ ↦ iSup_le fun hlt ↦ ?_
    have hstep := inr_step_le x hαβ
    have hF_le : (towerSet_almostSubset hαβ).toFinset.sup (base x) ≤ baseSup (base x) β := by
      refine Finset.sup_le fun n hn ↦ ?_
      have hnβ : n ∈ towerSet β := ((towerSet_almostSubset hαβ).mem_toFinset.mp hn).1
      exact le_iSup₂_of_le n hnβ le_rfl
    have hF_lt : (towerSet_almostSubset hαβ).toFinset.sup (base x) < x.val (.inr β) :=
      lt_of_le_of_lt hF_le hlt
    rcases le_max_iff.mp hstep with hbad | hgood
    · exact (hF_lt.not_ge hbad).elim
    · exact hgood
  apply le_antisymm _ (max_le (inr_ge_baseSup x α) hex_le)
  rcases eq_or_lt_of_le (inr_ge_baseSup x α) with heq | hlt
  · exact heq ▸ le_max_left _ _
  · have hmem_ex : x.val (.inr α) ≤ excess x α := by
      unfold excess
      exact le_iSup_of_le α (le_iSup_of_le (le_rfl : α ≤ α)
        (le_iSup_of_le (f := fun _ : baseSup (base x) α < x.val (.inr α) ↦ x.val (.inr α))
          hlt le_rfl))
    exact le_trans hmem_ex (le_max_right _ _)

/-- `Space` has cardinality continuum. -/
theorem card_eq : #Space = 𝔠 := by
  apply le_antisymm
  · let cutOf (x : Space) (q : ℚ) : Option OmegaOne := by
      classical
      exact if h : ∃ α : OmegaOne, (excess x α : ℝ) ≤ (q : ℝ)
        then some (wellFounded_lt.min {α | (excess x α : ℝ) ≤ (q : ℝ)} h) else none
    have hinj : Function.Injective (fun x : Space ↦ (base x, cutOf x)) := by
      intro x y h
      have hb : base x = base y := congrArg Prod.fst h
      have hc : cutOf x = cutOf y := congrArg Prod.snd h
      have hex_eq : excess x = excess y := by
        funext α
        by_contra hne
        have hlt_or : (excess x α : ℝ) < (excess y α : ℝ) ∨
            (excess y α : ℝ) < (excess x α : ℝ) :=
          lt_or_gt_of_ne fun heq ↦ hne (Subtype.ext heq)
        have hcontr : ∀ u v : Space, cutOf u = cutOf v →
            (excess u α : ℝ) < (excess v α : ℝ) → False := by
          intro u v huv hlt
          obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn hlt
          have hqeq := congrFun huv q
          have hexu : ∃ β : OmegaOne, (excess u β : ℝ) ≤ (q : ℝ) := ⟨α, hq1.le⟩
          classical
          simp only [cutOf, dite_eq_left hexu] at hqeq
          split at hqeq
          · rename_i hexv
            have hmin_eq : wellFounded_lt.min {β | (excess u β : ℝ) ≤ (q : ℝ)} hexu =
                wellFounded_lt.min {β | (excess v β : ℝ) ≤ (q : ℝ)} hexv :=
              Option.some.inj hqeq
            have hle_α : wellFounded_lt.min {β | (excess v β : ℝ) ≤ (q : ℝ)} hexv ≤ α :=
              hmin_eq ▸ WellFoundedLT.min_le (show (excess u α : ℝ) ≤ q from hq1.le)
            have hv_le : (excess v α : ℝ) ≤
                (excess v (wellFounded_lt.min {β | (excess v β : ℝ) ≤ (q : ℝ)} hexv) : ℝ) :=
              excess_antitone v hle_α
            have hv_q :
                (excess v (wellFounded_lt.min {β | (excess v β : ℝ) ≤ (q : ℝ)} hexv) : ℝ) ≤ q :=
              wellFounded_lt.min_mem {β | (excess v β : ℝ) ≤ (q : ℝ)} hexv
            linarith
          · cases hqeq
        rcases hlt_or with h1 | h2
        · exact hcontr x y hc h1
        · exact hcontr y x hc.symm h2
      apply Subtype.ext; funext p
      rcases p with n | α
      · exact congrFun hb n
      · rw [inr_eq_max_excess x α, inr_eq_max_excess y α, hb, hex_eq]
    refine (mk_le_of_injective hinj).trans ?_
    have hI : #I = 𝔠 := by rw [unitInterval, Cardinal.mk_Icc_real zero_lt_one]
    have h1 : #(ℕ → I) = 𝔠 := by
      rw [mk_pi, Cardinal.prod_const, lift_id, mk_nat, hI, ← two_power_aleph0, ← power_mul,
        Cardinal.lift_aleph0, mul_eq_self le_rfl]
    have hω : #OmegaOne = aleph 1 := by
      change #(Ordinal.omega 1 : Ordinal.{0}).ToType = _
      rw [Cardinal.mk_toType, Ordinal.card_omega]
    have h2 : #(ℚ → Option OmegaOne) ≤ 𝔠 := by
      rw [mk_pi, Cardinal.prod_const, lift_id, mk_denumerable (α := ℚ), mk_option, lift_id, hω]
      have hopt : aleph 1 + 1 ≤ 𝔠 :=
        (add_le_add aleph_one_le_continuum one_le_aleph0).trans continuum_add_aleph0.le
      calc (aleph 1 + 1) ^ ℵ₀ ≤ 𝔠 ^ ℵ₀ := power_le_power_right hopt
        _ = 𝔠 := by rw [← two_power_aleph0, ← power_mul, mul_eq_self le_rfl]
    rw [mk_prod, lift_id, lift_id, h1]
    exact (mul_le_mul_right h2 𝔠).trans continuum_mul_self.le
  · have hI : #I = 𝔠 := by rw [unitInterval, Cardinal.mk_Icc_real zero_lt_one]
    rw [← hI]
    let emb : I → Space := fun c ↦
      ⟨fun q ↦ ⟨(c : ℝ) * (cutCube ⊤ q : ℝ),
        mul_nonneg c.property.1 (cutCube ⊤ q).property.1,
        by nlinarith [c.property.1, c.property.2,
          (cutCube ⊤ q).property.1, (cutCube ⊤ q).property.2]⟩,
        smul_mem_space c (x := cutPt ⊤)⟩
    refine mk_le_of_injective (f := emb) fun c₁ c₂ heq ↦ ?_
    have h0 := congrArg Subtype.val (congrFun (congrArg Subtype.val heq) (.inr ⊥))
    simpa [emb, cutCube] using Subtype.ext h0

private theorem bddAbove_I (f : ℕ → I) : IsBoundedUnder (· ≤ ·) atTop (fun k ↦ (f k : ℝ)) :=
  ⟨1, eventually_map.mpr (Eventually.of_forall fun k ↦ (f k).property.2)⟩

private theorem bddBelow_I (f : ℕ → I) : IsBoundedUnder (· ≥ ·) atTop (fun k ↦ (f k : ℝ)) :=
  ⟨0, eventually_map.mpr (Eventually.of_forall fun k ↦ (f k).property.1)⟩

private theorem limsup_I_le_one (f : ℕ → I) : limsup (fun k ↦ (f k : ℝ)) atTop ≤ 1 :=
  limsup_le_of_le (bddBelow_I f).isCoboundedUnder_le
    (Eventually.of_forall fun k ↦ (f k).property.2)

private theorem zero_le_liminf_I (f : ℕ → I) : 0 ≤ liminf (fun k ↦ (f k : ℝ)) atTop :=
  le_liminf_of_le (bddAbove_I f).isCoboundedUnder_ge
    (Eventually.of_forall fun k ↦ (f k).property.1)

private theorem zero_le_limsup_I (f : ℕ → I) : 0 ≤ limsup (fun k ↦ (f k : ℝ)) atTop :=
  (zero_le_liminf_I f).trans (liminf_le_limsup (bddAbove_I f) (bddBelow_I f))

private theorem limsup_comp_le_I (f : ℕ → I) {ρ : ℕ → ℕ} (hρ : StrictMono ρ) :
    limsup (fun k ↦ (f (ρ k) : ℝ)) atTop ≤ limsup (fun k ↦ (f k : ℝ)) atTop := by
  refine le_of_forall_pos_le_add fun δ hδ ↦ ?_
  have hev : ∀ᶠ k in atTop, (f k : ℝ) ≤ limsup (fun k ↦ (f k : ℝ)) atTop + δ :=
    (eventually_lt_of_limsup_lt (by linarith) (bddAbove_I f)).mono fun _ h ↦ h.le
  exact limsup_le_of_le (bddBelow_I (f ∘ ρ)).isCoboundedUnder_le
    (hρ.tendsto_atTop.eventually hev)

private theorem liminf_le_liminf_comp_I (f : ℕ → I) {ρ : ℕ → ℕ} (hρ : StrictMono ρ) :
    liminf (fun k ↦ (f k : ℝ)) atTop ≤ liminf (fun k ↦ (f (ρ k) : ℝ)) atTop := by
  refine le_of_forall_pos_le_add fun δ hδ ↦ ?_
  have hev : ∀ᶠ k in atTop, liminf (fun k ↦ (f k : ℝ)) atTop - δ ≤ (f k : ℝ) :=
    (eventually_lt_of_lt_liminf (by linarith) (bddBelow_I f)).mono fun _ h ↦ h.le
  have hle : liminf (fun k ↦ (f k : ℝ)) atTop - δ ≤ liminf (fun k ↦ (f (ρ k) : ℝ)) atTop :=
    le_liminf_of_le (bddAbove_I (f ∘ ρ)).isCoboundedUnder_ge (hρ.tendsto_atTop.eventually hev)
  linarith

private theorem exists_subseq_tendsto_liminf_I (f : ℕ → I) :
    ∃ ρ : ℕ → ℕ, StrictMono ρ ∧
      Tendsto (fun k ↦ (f (ρ k) : ℝ)) atTop (𝓝 (liminf (fun k ↦ (f k : ℝ)) atTop)) := by
  let L := liminf (fun k ↦ (f k : ℝ)) atTop
  have hfreq : ∀ n : ℕ, ∃ᶠ k in atTop, (f k : ℝ) < L + 1 / ((n : ℝ) + 1) := fun n ↦
    frequently_lt_of_liminf_lt (bddAbove_I f).isCoboundedUnder_ge (by
      dsimp only [L]
      have : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
      linarith)
  have hpick : ∀ m : ℕ, ∃ k > m, (f k : ℝ) < L + 1 / ((m : ℝ) + 1) := fun m ↦ by
    obtain ⟨k, hk1, hk2⟩ := (frequently_atTop.mp (hfreq m)) (m + 1)
    exact ⟨k, hk1, hk2⟩
  let ρ : ℕ → ℕ := Nat.rec (hpick 0).choose fun m prev ↦ (hpick (max m prev)).choose
  have hρ_mono : StrictMono ρ := strictMono_nat_of_lt_succ fun m ↦
    lt_of_le_of_lt (le_max_right m (ρ m)) (hpick (max m (ρ m))).choose_spec.1
  have hρ_ub : ∀ m, (f (ρ (m + 1)) : ℝ) < L + 1 / ((m : ℝ) + 1) := fun m ↦ by
    have h1 := (hpick (max m (ρ m))).choose_spec.2
    have h2 : (1 : ℝ) / ((max m (ρ m) : ℕ) + 1 : ℝ) ≤ 1 / ((m : ℝ) + 1) := by
      apply one_div_le_one_div_of_le (by positivity)
      exact_mod_cast Nat.succ_le_succ (le_max_left m (ρ m))
    exact lt_of_lt_of_le h1 (by linarith)
  refine ⟨ρ, hρ_mono, tendsto_order.mpr ⟨fun a ha ↦ ?_, fun b hb ↦ ?_⟩⟩
  · exact hρ_mono.tendsto_atTop.eventually (eventually_lt_of_lt_liminf ha (bddBelow_I f))
  · obtain ⟨N, hN⟩ := exists_nat_one_div_lt (sub_pos.mpr hb)
    filter_upwards [eventually_ge_atTop (N + 1)] with m hm
    have h1 := hρ_ub (m - 1)
    rw [Nat.sub_add_cancel (by omega)] at h1
    have h2 : (1 : ℝ) / (((m - 1 : ℕ) : ℝ) + 1) ≤ 1 / ((N : ℝ) + 1) := by
      apply one_div_le_one_div_of_le (by positivity)
      have : N ≤ m - 1 := by omega
      exact_mod_cast Nat.succ_le_succ this
    linarith

private theorem seq_osc_lt {v : ℕ → Space} {b : ℕ → I}
    (hv_base : Tendsto (base ∘ v) atTop (𝓝 b)) {ε : ℝ} (hε : 0 < ε)
    (ψ : ℕ → ℕ) (hψ : StrictMono ψ) :
    ∃ χ : ℕ → ℕ, StrictMono χ ∧
      ∀ α : OmegaOne, limsup (fun k ↦ ((v (ψ (χ k))).val (.inr α) : ℝ)) atTop -
        liminf (fun k ↦ ((v (ψ (χ k))).val (.inr α) : ℝ)) atTop < ε := by
  have hloop : ∀ r : ℕ, ∃ χ : ℕ → ℕ, StrictMono χ ∧
      ∀ α : OmegaOne,
        ε ≤ limsup (fun k ↦ ((v (ψ (χ k))).val (.inr α) : ℝ)) atTop -
            liminf (fun k ↦ ((v (ψ (χ k))).val (.inr α) : ℝ)) atTop →
        limsup (fun k ↦ ((v (ψ (χ k))).val (.inr α) : ℝ)) atTop ≤ 1 - (r : ℝ) * ε := by
    intro r
    induction r with
    | zero =>
      refine ⟨id, strictMono_id, fun α _ ↦ ?_⟩
      simp only [Nat.cast_zero, zero_mul, sub_zero]
      exact limsup_I_le_one fun k ↦ (v (ψ k)).val (.inr α)
    | succ r ih =>
      obtain ⟨χ, hχ, hih⟩ := ih
      let Bad : Set OmegaOne := {α |
        ε ≤ limsup (fun k ↦ ((v (ψ (χ k))).val (.inr α) : ℝ)) atTop -
            liminf (fun k ↦ ((v (ψ (χ k))).val (.inr α) : ℝ)) atTop}
      by_cases hBad : Bad.Nonempty
      · let α₀ := wellFounded_lt.min Bad hBad
        have hα₀_mem : α₀ ∈ Bad := wellFounded_lt.min_mem Bad hBad
        have hU₀ := hih α₀ hα₀_mem
        let L₀ := liminf (fun k ↦ ((v (ψ (χ k))).val (.inr α₀) : ℝ)) atTop
        have hL₀ : L₀ ≤ 1 - ((r + 1 : ℕ) : ℝ) * ε := by
          have hα₀_gap : ε ≤ limsup (fun k ↦ ((v (ψ (χ k))).val (.inr α₀) : ℝ)) atTop - L₀ :=
            hα₀_mem
          push_cast
          linarith
        obtain ⟨ρ, hρ, hρ_lim⟩ :=
          exists_subseq_tendsto_liminf_I (fun k ↦ (v (ψ (χ k))).val (.inr α₀))
        refine ⟨χ ∘ ρ, hχ.comp hρ, fun β hβbad ↦ ?_⟩
        dsimp only [Function.comp_apply] at hβbad ⊢
        have hβ_in_Bad : β ∈ Bad := by
          have hle_sup := limsup_comp_le_I (fun k ↦ (v (ψ (χ k))).val (.inr β)) hρ
          have hle_inf := liminf_le_liminf_comp_I (fun k ↦ (v (ψ (χ k))).val (.inr β)) hρ
          change ε ≤ _
          linarith
        have hα₀_le_β : α₀ ≤ β := WellFoundedLT.min_le hβ_in_Bad
        have hbase_le_inf : (baseSup b β : ℝ) ≤
            liminf (fun k ↦ ((v (ψ (χ (ρ k)))).val (.inr β) : ℝ)) atTop := by
          have h1 : ∀ n ∈ towerSet β, (b n : ℝ) ≤
              liminf (fun k ↦ ((v (ψ (χ (ρ k)))).val (.inr β) : ℝ)) atTop := by
            intro n hn
            have hlim_n : Tendsto (fun k ↦ (base (v (ψ (χ (ρ k)))) n : ℝ)) atTop (𝓝 (b n : ℝ)) :=
              continuous_subtypeVal.continuousAt.tendsto.comp
                ((continuous_apply n).continuousAt.tendsto.comp
                  (hv_base.comp (hψ.comp (hχ.comp hρ)).tendsto_atTop))
            rw [← hlim_n.liminf_eq]
            exact liminf_le_liminf (Eventually.of_forall fun k ↦ inr_ge_base _ β n hn)
              (bddBelow_I (fun k ↦ base (v (ψ (χ (ρ k)))) n))
              (bddAbove_I (fun k ↦ (v (ψ (χ (ρ k)))).val (.inr β))).isCoboundedUnder_ge
          have hinf_nonneg := zero_le_liminf_I (fun k ↦ (v (ψ (χ (ρ k)))).val (.inr β))
          have hsup : baseSup b β ≤
              ⟨min 1 (liminf (fun k ↦ ((v (ψ (χ (ρ k)))).val (.inr β) : ℝ)) atTop),
                le_min zero_le_one hinf_nonneg, min_le_left _ _⟩ := by
            refine iSup₂_le fun n hn ↦ ?_
            change (b n : ℝ) ≤ min 1 _
            exact le_min (b n).property.2 (h1 n hn)
          exact le_trans hsup (min_le_right _ _)
        have hF_lim : Tendsto (fun k ↦ (((towerSet_almostSubset hα₀_le_β).toFinset.sup
            (base (v (ψ (χ (ρ k))))) : I) : ℝ)) atTop
            (𝓝 (((towerSet_almostSubset hα₀_le_β).toFinset.sup b : I) : ℝ)) := by
          have hsup_cont : Continuous (fun f : ℕ → I ↦
              ((towerSet_almostSubset hα₀_le_β).toFinset.sup f : I)) := by
            refine Finset.induction_on (towerSet_almostSubset hα₀_le_β).toFinset
              continuous_const fun k s _ ih ↦ ?_
            simp only [Finset.sup_insert]
            exact (continuous_apply k).max ih
          exact continuous_subtypeVal.continuousAt.tendsto.comp
            (hsup_cont.continuousAt.tendsto.comp
              (hv_base.comp (hψ.comp (hχ.comp hρ)).tendsto_atTop))
        have hF_le_sup : (((towerSet_almostSubset hα₀_le_β).toFinset.sup b : I) : ℝ) ≤
            (baseSup b β : ℝ) := by
          change (towerSet_almostSubset hα₀_le_β).toFinset.sup b ≤ baseSup b β
          refine Finset.sup_le fun n hn ↦ ?_
          have hnβ : n ∈ towerSet β := ((towerSet_almostSubset hα₀_le_β).mem_toFinset.mp hn).1
          exact le_iSup₂_of_le n hnβ le_rfl
        have hlimsup_le : limsup (fun k ↦ ((v (ψ (χ (ρ k)))).val (.inr β) : ℝ)) atTop ≤
            max (baseSup b β : ℝ) L₀ := by
          refine le_of_forall_pos_le_add fun δ hδ ↦ ?_
          have hev1 : ∀ᶠ k in atTop, (((towerSet_almostSubset hα₀_le_β).toFinset.sup
              (base (v (ψ (χ (ρ k))))) : I) : ℝ) ≤ (baseSup b β : ℝ) + δ :=
            (hF_lim.eventually (gt_mem_nhds (by linarith))).mono fun _ h ↦ h.le
          have hev2 : ∀ᶠ k in atTop, ((v (ψ (χ (ρ k)))).val (.inr α₀) : ℝ) ≤ L₀ + δ :=
            (hρ_lim.eventually (gt_mem_nhds (by linarith))).mono fun _ h ↦ h.le
          refine limsup_le_of_le
            (bddBelow_I (fun k ↦ (v (ψ (χ (ρ k)))).val (.inr β))).isCoboundedUnder_le ?_
          filter_upwards [hev1, hev2] with k hk1 hk2
          have hstep' := inr_step_le (v (ψ (χ (ρ k)))) hα₀_le_β
          change ((v (ψ (χ (ρ k)))).val (.inr β) : ℝ) ≤ max _ _ at hstep'
          exact le_trans hstep' (max_le
            (le_trans hk1 (by linarith [le_max_left (baseSup b β : ℝ) L₀]))
            (le_trans hk2 (by linarith [le_max_right (baseSup b β : ℝ) L₀])))
        have hstrict : (baseSup b β : ℝ) <
            limsup (fun k ↦ ((v (ψ (χ (ρ k)))).val (.inr β) : ℝ)) atTop := by
          linarith
        rcases le_max_iff.mp hlimsup_le with hbad | hgood
        · exact (hstrict.not_ge hbad).elim
        · exact hgood.trans hL₀
      · rw [not_nonempty_iff_eq_empty] at hBad
        refine ⟨χ, hχ, fun α hα ↦ ?_⟩
        have : α ∈ Bad := hα
        rw [hBad] at this
        exact this.elim
  obtain ⟨r, hr⟩ := exists_nat_gt (1 / ε)
  obtain ⟨χ, hχ, hbound⟩ := hloop r
  refine ⟨χ, hχ, fun α ↦ ?_⟩
  by_contra hge
  push Not at hge
  have hle := hbound α hge
  have hneg : 1 - (r : ℝ) * ε < 0 := by
    have : 1 < (r : ℝ) * ε := (div_lt_iff₀ hε).mp hr
    linarith
  have hnonneg := zero_le_limsup_I (fun k ↦ (v (ψ (χ k))).val (.inr α))
  linarith

/-- `Space` is sequentially compact. -/
theorem seqCompactSpace : SeqCompactSpace Space := by
  rw [seqCompactSpace_iff]
  intro u _
  obtain ⟨b, φ₀, hφ₀, hb_lim⟩ := CompactSpace.tendsto_subseq (base ∘ u)
  let v : ℕ → Space := u ∘ φ₀
  have hv_base : Tendsto (base ∘ v) atTop (𝓝 b) := hb_lim
  have hnext : ∀ (m : ℕ) (ψ : ℕ → ℕ), StrictMono ψ →
      ∃ χ : ℕ → ℕ, StrictMono χ ∧
        ∀ α : OmegaOne, limsup (fun k ↦ ((v (ψ (χ k))).val (.inr α) : ℝ)) atTop -
          liminf (fun k ↦ ((v (ψ (χ k))).val (.inr α) : ℝ)) atTop < 1 / ((m : ℝ) + 1) :=
    fun m ψ hψ ↦ seq_osc_lt hv_base (by positivity) ψ hψ
  let seq : ℕ → {ψ : ℕ → ℕ // StrictMono ψ} :=
    Nat.rec ⟨id, strictMono_id⟩ fun m prev ↦
      ⟨prev.val ∘ (hnext m prev.val prev.property).choose,
        prev.property.comp (hnext m prev.val prev.property).choose_spec.1⟩
  let diag : ℕ → ℕ := fun m ↦ (seq m).val m
  have hdiag_mono : StrictMono diag := by
    refine strictMono_nat_of_lt_succ fun m ↦ ?_
    change (seq m).val m < (seq m).val ((hnext m (seq m).val (seq m).property).choose (m + 1))
    exact (seq m).property (lt_of_lt_of_le (Nat.lt_succ_self m)
      ((hnext m (seq m).val (seq m).property).choose_spec.1.id_le (m + 1)))
  have hconv_inr : ∀ α : OmegaOne, ∃ L : I,
      Tendsto (fun k ↦ (v (diag k)).val (.inr α)) atTop (𝓝 L) := by
    intro α
    have hsub_tail : ∀ m : ℕ, ∃ τ : ℕ → ℕ, StrictMono τ ∧
        ∀ k, diag (m + k) = (seq m).val (τ k) := by
      intro m
      have hfactor : ∀ d : ℕ, ∃ f_sub : ℕ → ℕ, StrictMono f_sub ∧
          (seq (m + d)).val = (seq m).val ∘ f_sub := by
        intro d
        induction d with
        | zero => exact ⟨id, strictMono_id, rfl⟩
        | succ d ih =>
          obtain ⟨f_sub, hf_sub, heq⟩ := ih
          refine ⟨f_sub ∘ (hnext (m + d) (seq (m + d)).val (seq (m + d)).property).choose,
            hf_sub.comp
              (hnext (m + d) (seq (m + d)).val (seq (m + d)).property).choose_spec.1, ?_⟩
          funext k
          exact congrFun heq ((hnext (m + d) (seq (m + d)).val (seq (m + d)).property).choose k)
      choose f_sub hf_sub hf_eq using hfactor
      refine ⟨fun k ↦ f_sub k (m + k), ?_, fun k ↦ by
        change (seq (m + k)).val (m + k) = _
        rw [hf_eq k]; rfl⟩
      refine strictMono_nat_of_lt_succ fun k ↦ ?_
      have h1 : (seq m).val (f_sub k (m + k)) = diag (m + k) := by
        change _ = (seq (m + k)).val (m + k); rw [hf_eq k]; rfl
      have h2 : (seq m).val (f_sub (k + 1) (m + (k + 1))) = diag (m + (k + 1)) := by
        change _ = (seq (m + (k + 1))).val (m + (k + 1)); rw [hf_eq (k + 1)]; rfl
      have hlt : (seq m).val (f_sub k (m + k)) < (seq m).val (f_sub (k + 1) (m + (k + 1))) := by
        rw [h1, h2]; exact hdiag_mono (show m + k < m + (k + 1) by omega)
      exact (seq m).property.lt_iff_lt.mp hlt
    have hgap : limsup (fun k ↦ ((v (diag k)).val (.inr α) : ℝ)) atTop -
        liminf (fun k ↦ ((v (diag k)).val (.inr α) : ℝ)) atTop ≤ 0 := by
      refine le_of_forall_pos_le_add fun δ hδ ↦ ?_
      obtain ⟨m, hm⟩ := exists_nat_one_div_lt hδ
      obtain ⟨τ, hτ, hτeq⟩ := hsub_tail (m + 1)
      have hshift_sup : limsup (fun k ↦ ((v (diag k)).val (.inr α) : ℝ)) atTop =
          limsup (fun k ↦ ((v (diag (m + 1 + k))).val (.inr α) : ℝ)) atTop := by
        simpa [add_comm] using
          (limsup_nat_add (fun k ↦ ((v (diag k)).val (.inr α) : ℝ)) (m + 1)).symm
      have hshift_inf : liminf (fun k ↦ ((v (diag k)).val (.inr α) : ℝ)) atTop =
          liminf (fun k ↦ ((v (diag (m + 1 + k))).val (.inr α) : ℝ)) atTop := by
        simpa [add_comm] using
          (liminf_nat_add (fun k ↦ ((v (diag k)).val (.inr α) : ℝ)) (m + 1)).symm
      rw [hshift_sup, hshift_inf]
      have heq_fn : (fun k ↦ ((v (diag (m + 1 + k))).val (.inr α) : ℝ)) =
          (fun k ↦ ((v ((seq (m + 1)).val (τ k))).val (.inr α) : ℝ)) := by
        funext k; rw [hτeq k]
      rw [heq_fn]
      have hle_sup := limsup_comp_le_I (fun k ↦ (v ((seq (m + 1)).val k)).val (.inr α)) hτ
      have hle_inf := liminf_le_liminf_comp_I (fun k ↦ (v ((seq (m + 1)).val k)).val (.inr α)) hτ
      have hspec := (hnext m (seq m).val (seq m).property).choose_spec.2 α
      change limsup (fun k ↦ ((v ((seq (m + 1)).val k)).val (.inr α) : ℝ)) atTop -
        liminf (fun k ↦ ((v ((seq (m + 1)).val k)).val (.inr α) : ℝ)) atTop < 1 / ((m : ℝ) + 1)
        at hspec
      linarith
    have hinf_le_sup := liminf_le_limsup
      (bddAbove_I (fun k ↦ (v (diag k)).val (.inr α)))
      (bddBelow_I (fun k ↦ (v (diag k)).val (.inr α)))
    let Lr := limsup (fun k ↦ ((v (diag k)).val (.inr α) : ℝ)) atTop
    have hLr_eq : liminf (fun k ↦ ((v (diag k)).val (.inr α) : ℝ)) atTop = Lr := by linarith
    have hLr0 := zero_le_limsup_I (fun k ↦ (v (diag k)).val (.inr α))
    have hLr1 := limsup_I_le_one (fun k ↦ (v (diag k)).val (.inr α))
    refine ⟨⟨Lr, hLr0, hLr1⟩, tendsto_subtype_rng.mpr (tendsto_of_le_liminf_of_limsup_le ?_ ?_
      (bddAbove_I (fun k ↦ (v (diag k)).val (.inr α)))
      (bddBelow_I (fun k ↦ (v (diag k)).val (.inr α))))⟩
    · exact hLr_eq.ge
    · exact le_rfl
  choose L hL using hconv_inr
  let limCube : Cube := Sum.elim b L
  have hlim_tend : Tendsto (fun k ↦ (v (diag k)).val) atTop (𝓝 limCube) := by
    rw [tendsto_pi_nhds]
    rintro (n | α)
    · exact (continuous_apply n).continuousAt.tendsto.comp
        (hv_base.comp hdiag_mono.tendsto_atTop)
    · exact hL α
  have hlim_mem : limCube ∈ Space :=
    isClosed_closure.mem_of_tendsto hlim_tend (Eventually.of_forall fun k ↦ (v (diag k)).property)
  exact ⟨⟨limCube, hlim_mem⟩, mem_univ _, φ₀ ∘ diag, hφ₀.comp hdiag_mono,
    tendsto_subtype_rng.mpr hlim_tend⟩

end TopologyByExample.FuzzyTower
