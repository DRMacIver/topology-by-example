/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Filter.Cocardinal
public import TopologyByExample.Axioms.SetTheoryFoundation
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.SparseTwin059

/-!
# Fleissner: under `MA(ℵ₁)` special Aronszajn trees are normal

An `ω₁`-tree with the tree topology (a point `t` has the neighbourhoods `(s, t]`, `s < t`) is
*special* when it carries a colouring `col : T → ℕ` taking different values at comparable points.
Fleissner proved that under `MA(ℵ₁)` every Aronszajn tree is normal; we prove this for special trees
(`IsSpecialTree.normalSpace_of_martinsAxiom`). Every subset of a special tree is a `G_δ`
(`IsSpecialTree.isGδ`), so under `MA(ℵ₁)` a special tree is perfectly normal and hence, by Dowker's
theorem, countably paracompact (`IsSpecialTree.countablyParacompactSpace_of_martinsAxiom`).

The basic neighbourhoods are `B n t = {s ≤ t | n < col x for all x ∈ [s, t)}`, which are
intervals `[low n t, t]`. Fleissner's poset consists of finite assignments `t ↦ n` on the union of
two disjoint closed sets `H, K` whose `H`-side and `K`-side neighbourhoods (together with `H` and
`K`) are disjoint. The source (Todorcevic's chapter of the *Handbook of Set-Theoretic Topology*,
Thm 5.13) only says that a Δ-system argument gives the countable chain condition; the argument
here is our own: after a Δ-system and a reduction to conditions with the same behaviour on the
root, two conditions whose remaining points are pairwise incomparable are compatible
(`Cond.compatible_of_roles`), and such a pair exists in any uncountable family because the tree has
no uncountable chain (`IsSpecialTree.exists_pair_incomparable`, through a uniform ultrafilter on
the index set).

We also assume that a point at a limit height is determined by the points below it; without this
the tree topology is not Hausdorff.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal

namespace TopologyByExample.SpecialAronszajn

/-- A special `ω₁`-tree: heights in `ω₁` strictly increasing along the order, predecessors at every
lower height and linearly ordered, countable levels, a colouring `col` that differs on comparable
points, and points at limit heights determined by their predecessors. -/
structure IsSpecialTree {T : Type} [PartialOrder T] (ht : T → OmegaOne) (col : T → ℕ) : Prop where
  ht_lt : ∀ ⦃s t : T⦄, s < t → ht s < ht t
  exists_pred : ∀ (t : T) (β : OmegaOne), β < ht t → ∃ s < t, ht s = β
  lin : ∀ ⦃t a b : T⦄, a < t → b < t → a ≤ b ∨ b ≤ a
  countable_level : ∀ α : OmegaOne, (ht ⁻¹' {α}).Countable
  col_ne : ∀ ⦃s t : T⦄, s < t → col s ≠ col t
  eq_of_pred : ∀ ⦃x y : T⦄, ht x = ht y → (∀ s, s < x → s < y) → (∃ s, s < x) →
    (∀ s < x, ∃ z, s < z ∧ z < x) → x = y

/-- The tree topology: `U` is open when each of its points is minimal or has some `(s, t]` inside
`U`. -/
def IsTreeTopology (T : Type) [PartialOrder T] [TopologicalSpace T] : Prop :=
  ∀ U : Set T, IsOpen U ↔ ∀ t ∈ U, (∀ s, ¬ s < t) ∨ ∃ s < t, {x | s < x ∧ x ≤ t} ⊆ U

/-- The tree topology on a partial order in which the predecessors of each point are linearly
ordered. -/
@[instance_reducible]
def treeTopology (T : Type) [PartialOrder T]
    (lin : ∀ ⦃t a b : T⦄, a < t → b < t → a ≤ b ∨ b ≤ a) : TopologicalSpace T where
  IsOpen U := ∀ t ∈ U, (∀ s, ¬ s < t) ∨ ∃ s < t, {x | s < x ∧ x ≤ t} ⊆ U
  isOpen_univ t _ := by
    by_cases hmin : ∀ s, ¬ s < t
    · exact Or.inl hmin
    · push Not at hmin
      obtain ⟨s, hs⟩ := hmin
      exact Or.inr ⟨s, hs, subset_univ _⟩
  isOpen_inter U V hU hV t ht := by
    rcases hU t ht.1 with hmin | ⟨s, hs, hsU⟩
    · exact Or.inl hmin
    rcases hV t ht.2 with hmin | ⟨s', hs', hs'V⟩
    · exact Or.inl hmin
    rcases lin hs hs' with hss' | hs's
    · exact Or.inr ⟨s', hs', fun x hx ↦
        ⟨hsU ⟨hss'.trans_lt hx.1, hx.2⟩, hs'V hx⟩⟩
    · exact Or.inr ⟨s, hs, fun x hx ↦ ⟨hsU hx, hs'V ⟨hs's.trans_lt hx.1, hx.2⟩⟩⟩
  isOpen_sUnion S hS t ht := by
    obtain ⟨U, hUS, htU⟩ := mem_sUnion.1 ht
    rcases hS U hUS t htU with hmin | ⟨s, hs, hsU⟩
    · exact Or.inl hmin
    · exact Or.inr ⟨s, hs, hsU.trans (subset_sUnion_of_mem hUS)⟩

theorem isTreeTopology_treeTopology (T : Type) [PartialOrder T]
    (lin : ∀ ⦃t a b : T⦄, a < t → b < t → a ≤ b ∨ b ≤ a) :
    @IsTreeTopology T _ (treeTopology T lin) := fun _ ↦ Iff.rfl

variable {T : Type} [PartialOrder T] {ht : T → OmegaOne} {col : T → ℕ}

/-- The basic neighbourhood `B n t`: the points `s ≤ t` such that every `x ∈ [s, t)` has colour
above `n`. -/
def B (col : T → ℕ) (n : ℕ) (t : T) : Set T := {s | s ≤ t ∧ ∀ x, s ≤ x → x < t → n < col x}

theorem mem_B_self (n : ℕ) (t : T) : t ∈ B col n t :=
  ⟨le_rfl, fun _ hx hxt ↦ absurd (lt_of_le_of_lt hx hxt) (lt_irrefl _)⟩

namespace IsSpecialTree

variable (h : IsSpecialTree ht col)
include h

theorem ht_le {s t : T} (hst : s ≤ t) : ht s ≤ ht t := by
  rcases hst.eq_or_lt with rfl | hlt
  · exact le_rfl
  · exact (h.ht_lt hlt).le

theorem le_total_of_le {t a b : T} (ha : a ≤ t) (hb : b ≤ t) : a ≤ b ∨ b ≤ a := by
  rcases ha.eq_or_lt with rfl | ha'
  · exact Or.inr hb
  rcases hb.eq_or_lt with rfl | hb'
  · exact Or.inl ha
  exact h.lin ha' hb'

/-- Every chain is countable. -/
theorem countable_of_isChain {S : Set T} (hS : ∀ x ∈ S, ∀ y ∈ S, x ≤ y ∨ y ≤ x) : S.Countable := by
  refine MapsTo.countable_of_injOn (mapsTo_univ col S) (fun x hx y hy hxy ↦ ?_) countable_univ
  by_contra hne
  rcases hS x hx y hy with hle | hle
  · exact h.col_ne (lt_of_le_of_ne hle hne) hxy
  · exact h.col_ne (lt_of_le_of_ne hle (Ne.symm hne)) hxy.symm

/-- Only finitely many points below `t` have colour at most `n`. -/
theorem finite_lt_col_le (t : T) (n : ℕ) : {x | x < t ∧ col x ≤ n}.Finite := by
  refine Finite.of_finite_image (f := col) ((finite_Iic n).subset ?_) fun x hx y hy hxy ↦ ?_
  · rintro _ ⟨x, hx, rfl⟩
    exact hx.2
  · by_contra hne
    rcases h.lin hx.1 hy.1 with hle | hle
    · exact h.col_ne (lt_of_le_of_ne hle hne) hxy
    · exact h.col_ne (lt_of_le_of_ne hle (Ne.symm hne)) hxy.symm

/-- The points of `B (col s) y` lie above `s`, for `s < y`. -/
theorem lt_of_mem_B_col {s y z : T} (hsy : s < y) (hz : z ∈ B col (col s) y) : s < z := by
  rcases h.le_total_of_le hsy.le hz.1 with hle | hle
  · rcases hle.eq_or_lt with rfl | hlt
    · exact absurd (hz.2 s le_rfl hsy) (lt_irrefl _)
    · exact hlt
  · exact absurd (hz.2 s hle hsy) (lt_irrefl _)

end IsSpecialTree

/-- The least point of `B n t`. -/
def low (ht : T → OmegaOne) (col : T → ℕ) (n : ℕ) (t : T) : T :=
  Function.argminOn ht (B col n t) ⟨t, mem_B_self n t⟩

theorem low_mem_B (n : ℕ) (t : T) : low ht col n t ∈ B col n t :=
  Function.argminOn_mem _ _ _

namespace IsSpecialTree

variable (h : IsSpecialTree ht col)
include h

theorem low_le_of_mem_B {n : ℕ} {t s : T} (hs : s ∈ B col n t) : low ht col n t ≤ s := by
  rcases h.le_total_of_le (low_mem_B (ht := ht) n t).1 hs.1 with hle | hle
  · exact hle
  · rcases hle.eq_or_lt with rfl | hlt
    · exact le_rfl
    · exact (Function.not_lt_argminOn ht (B col n t) hs (h.ht_lt hlt)).elim

omit h in
theorem low_le_self (n : ℕ) (t : T) : low ht col n t ≤ t := (low_mem_B (ht := ht) n t).1

/-- `B n t` is the interval `[low n t, t]`. -/
theorem mem_B_iff {n : ℕ} {t s : T} : s ∈ B col n t ↔ low ht col n t ≤ s ∧ s ≤ t := by
  refine ⟨fun hs ↦ ⟨h.low_le_of_mem_B hs, hs.1⟩, fun ⟨hls, hst⟩ ↦ ⟨hst, fun x hx hxt ↦ ?_⟩⟩
  exact (low_mem_B (ht := ht) n t).2 x (hls.trans hx) hxt

/-- Two basic neighbourhoods meet exactly when the least point of one lies in the other. -/
theorem nonempty_inter_B_iff {n m : ℕ} {t t' : T} :
    (B col n t ∩ B col m t').Nonempty ↔
      low ht col m t' ∈ B col n t ∨ low ht col n t ∈ B col m t' := by
  constructor
  · rintro ⟨z, hz, hz'⟩
    rw [h.mem_B_iff] at hz hz' ⊢
    rw [h.mem_B_iff]
    rcases h.le_total_of_le hz.1 hz'.1 with hle | hle
    · exact Or.inl ⟨hle, hz'.1.trans hz.2⟩
    · exact Or.inr ⟨hle, hz.1.trans hz'.2⟩
  · rintro (hz | hz)
    · exact ⟨_, hz, low_mem_B m t'⟩
    · exact ⟨_, low_mem_B n t, hz⟩

variable [TopologicalSpace T] (htop : IsTreeTopology T)
include htop

theorem isOpen_B (n : ℕ) (t : T) : IsOpen (B col n t) := by
  rw [htop]
  intro y hy
  by_cases hmin : ∀ s, ¬ s < y
  · exact Or.inl hmin
  right
  push Not at hmin
  obtain ⟨s₀, hs₀⟩ := hmin
  set S := {x | x < y ∧ col x ≤ n}
  have hS : S.Finite := h.finite_lt_col_le y n
  obtain ⟨s, hsy, hsS⟩ : ∃ s < y, ∀ z ∈ S, ¬ s < z := by
    rcases S.eq_empty_or_nonempty with hSe | hSne
    · exact ⟨s₀, hs₀, fun z hz ↦ by rw [hSe] at hz; exact hz.elim⟩
    · obtain ⟨a, haS, hmax⟩ := hS.exists_maximalFor ht S hSne
      refine ⟨a, haS.1, fun z hz haz ↦ ?_⟩
      have := hmax hz (h.ht_lt haz).le
      exact absurd (h.ht_lt haz) (not_lt.2 this)
  refine ⟨s, hsy, fun x ⟨hsx, hxy⟩ ↦ ⟨hxy.trans hy.1, fun z hxz hzt ↦ ?_⟩⟩
  by_cases hyz : y ≤ z
  · exact hy.2 z hyz hzt
  have hzy : z < y := by
    rcases h.le_total_of_le hzt.le hy.1 with hle | hle
    · exact lt_of_le_of_ne hle fun hzy ↦ hyz (hzy ▸ le_rfl)
    · exact absurd hle hyz
  by_contra hcol
  exact hsS z ⟨hzy, not_lt.1 hcol⟩ (lt_of_lt_of_le hsx hxz)

theorem exists_B_subset {U : Set T} (hU : IsOpen U) {t : T} (ht : t ∈ U) :
    ∃ n, B col n t ⊆ U := by
  rw [htop] at hU
  rcases hU t ht with hmin | ⟨s, hst, hsub⟩
  · refine ⟨0, fun y hy ↦ ?_⟩
    rcases hy.1.eq_or_lt with rfl | hlt
    · exact ht
    · exact absurd hlt (hmin y)
  · exact ⟨col s, fun y hy ↦ hsub ⟨h.lt_of_mem_B_col hst hy, hy.1⟩⟩

theorem isOpen_iff_B {U : Set T} : IsOpen U ↔ ∀ t ∈ U, ∃ n, B col n t ⊆ U := by
  refine ⟨fun hU t ht ↦ h.exists_B_subset htop hU ht, fun hU ↦ ?_⟩
  choose! m hm using hU
  have : U = ⋃ t ∈ U, B col (m t) t := by
    refine Subset.antisymm (fun t ht ↦ mem_biUnion ht (mem_B_self _ t)) ?_
    exact iUnion₂_subset fun t ht ↦ hm t ht
  rw [this]
  exact isOpen_biUnion fun t ht ↦ h.isOpen_B htop _ t

/-- Basic neighbourhoods are closed. -/
theorem isClosed_B (n : ℕ) (t : T) : IsClosed (B col n t) := by
  rw [← isOpen_compl_iff, h.isOpen_iff_B htop]
  intro y hy
  have key : ∃ m, Disjoint (B col m y) (B col n t) := by
    by_cases hyt : y ≤ t
    · have : ∃ x, y ≤ x ∧ x < t ∧ col x ≤ n := by
        by_contra hne
        push Not at hne
        exact hy ⟨hyt, fun x hx hxt ↦ hne x hx hxt⟩
      obtain ⟨x, hyx, hxt, hx⟩ := this
      exact ⟨0, disjoint_left.2 fun z hz hz' ↦
        absurd (hz'.2 x (hz.1.trans hyx) hxt) (not_lt.2 hx)⟩
    by_cases hs : ∃ s < y, ¬ s ≤ t
    · obtain ⟨s, hsy, hst⟩ := hs
      exact ⟨col s, disjoint_left.2 fun z hz hz' ↦
        hst ((h.lt_of_mem_B_col hsy hz).le.trans hz'.1)⟩
    push Not at hs
    by_cases hty : t < y
    · exact ⟨col t, disjoint_left.2 fun z hz hz' ↦
        lt_irrefl t ((h.lt_of_mem_B_col hty hz).trans_le hz'.1)⟩
    -- `y` is minimal or has an immediate predecessor
    have hiso : (∀ s, ¬ s < y) ∨ ∃ s < y, ∀ z, s < z → ¬ z < y := by
      by_contra hne
      push Not at hne
      obtain ⟨⟨s₀, hs₀⟩, hlim⟩ := hne
      have hle : ht y ≤ ht t := by
        by_contra hlt
        push Not at hlt
        obtain ⟨w, hwy, hw⟩ := h.exists_pred y (ht t) hlt
        rcases (hs w hwy).eq_or_lt with rfl | hwt
        · exact hty hwy
        · exact absurd hw (h.ht_lt hwt).ne
      obtain ⟨v, hvt, hv⟩ : ∃ v ≤ t, ht v = ht y := by
        rcases hle.eq_or_lt with heq | hlt
        · exact ⟨t, le_rfl, heq.symm⟩
        · obtain ⟨v, hvt, hv⟩ := h.exists_pred t (ht y) hlt
          exact ⟨v, hvt.le, hv⟩
      have hyv : y = v := by
        refine h.eq_of_pred hv.symm (fun s hsy ↦ ?_) ⟨s₀, hs₀⟩ hlim
        rcases h.le_total_of_le (hs s hsy) hvt with hsv | hvs
        · exact lt_of_le_of_ne hsv fun hsv' ↦
            absurd (hsv' ▸ h.ht_lt hsy) (by rw [hv]; exact lt_irrefl _)
        · exact absurd (h.ht_le hvs) (not_le.2 (hv ▸ h.ht_lt hsy))
      exact hyt (hyv ▸ hvt)
    rcases hiso with hmin | ⟨s, hsy, hnext⟩
    · refine ⟨0, disjoint_left.2 fun z hz hz' ↦ ?_⟩
      rcases hz.1.eq_or_lt with rfl | hlt
      · exact hy hz'
      · exact hmin z hlt
    · refine ⟨col s, disjoint_left.2 fun z hz hz' ↦ ?_⟩
      have hsz := h.lt_of_mem_B_col hsy hz
      rcases hz.1.eq_or_lt with rfl | hlt
      · exact hy hz'
      · exact hnext z hsz hlt
  obtain ⟨m, hm⟩ := key
  exact ⟨m, fun z hz hz' ↦ disjoint_left.1 hm hz hz'⟩

/-- Every subset of a special tree is a `G_δ`. -/
theorem isGδ (F : Set T) : IsGδ F := by
  have hF : F = ⋂ n : ℕ, ⋃ t ∈ F, B col n t := by
    refine Subset.antisymm (fun y hy ↦ mem_iInter.2 fun n ↦ mem_biUnion hy (mem_B_self n y)) ?_
    intro y hy
    obtain ⟨t, htF, hyt⟩ := mem_iUnion₂.1 (mem_iInter.1 hy (col y))
    rcases hyt.1.eq_or_lt with rfl | hlt
    · exact htF
    · exact absurd (hyt.2 y le_rfl hlt) (lt_irrefl _)
  rw [hF]
  exact IsGδ.iInter fun n ↦ (isOpen_biUnion fun t _ ↦ h.isOpen_B htop n t).isGδ

end IsSpecialTree

/-! ### Uncountable families of finite sets -/

namespace IsSpecialTree

variable (h : IsSpecialTree ht col)
include h

/-- The points of height at most `a` form a countable set. -/
theorem countable_ht_le (a : OmegaOne) : {y : T | ht y ≤ a}.Countable :=
  ((OmegaOne.countable_Iic a).biUnion fun β _ ↦ h.countable_level β).mono fun y hy ↦
    mem_iUnion₂.2 ⟨ht y, hy, rfl⟩

/-- **Incomparable pairs.** In an uncountable family of pairwise disjoint finite subsets of a
special tree, all of the same size, there are two members no point of one of which is comparable
with a point of the other. -/
theorem exists_pair_incomparable {ι : Type} [Uncountable ι] {k : ℕ} (F : ι → Set T)
    (hfin : ∀ i, (F i).Finite) (hcard : ∀ i, (F i).ncard = k)
    (hdisj : ∀ i j, i ≠ j → Disjoint (F i) (F j)) :
    ∃ i j, i ≠ j ∧ ∀ x ∈ F i, ∀ y ∈ F j, ¬ (x ≤ y ∨ y ≤ x) := by
  by_contra hcon
  push Not at hcon
  have hen : ∀ i, ∃ e : Fin k → T, (∀ a, e a ∈ F i) ∧ ∀ x ∈ F i, ∃ a, e a = x := by
    intro i
    have : Finite (F i) := (hfin i).to_subtype
    let eq : F i ≃ Fin k :=
      Finite.equivFinOfCardEq (by rw [Nat.card_coe_set_eq]; exact hcard i)
    exact ⟨fun a ↦ (eq.symm a).val, fun a ↦ (eq.symm a).property,
      fun x hx ↦ ⟨eq ⟨x, hx⟩, by simp⟩⟩
  choose e he hsurj using hen
  have : (Filter.cocountable : Filter ι).NeBot := ⟨fun hb ↦ not_countable_univ (by
    have h0 : (∅ : Set ι) ∈ (Filter.cocountable : Filter ι) := hb ▸ Filter.mem_bot
    simpa using Filter.mem_cocountable.1 h0)⟩
  let U : Ultrafilter ι := Ultrafilter.of (Filter.cocountable : Filter ι)
  have hUunc : ∀ s ∈ U, ¬ s.Countable := by
    intro s hs hc
    have hcs : sᶜ ∈ U := Ultrafilter.of_le _ (Filter.mem_cocountable.2 (by simpa using hc))
    have := (U : Filter ι).inter_mem hs hcs
    rw [inter_compl_self] at this
    exact U.neBot.ne (empty_mem_iff_bot.1 this)
  have hUco : ∀ s : Set ι, sᶜ.Countable → s ∈ U := fun s hs ↦
    Ultrafilter.of_le _ (Filter.mem_cocountable.2 hs)
  -- for each `i`, almost every `j` lies above some fixed pair of positions
  have hpos : ∀ i, ∃ c : Fin k × Fin k, {j | e i c.1 < e j c.2} ∈ U := by
    intro i
    set Low : Set T := ⋃ x ∈ F i, {y | ht y ≤ ht x}
    have hLow : Low.Countable := (hfin i).countable.biUnion fun x _ ↦ h.countable_ht_le (ht x)
    have hAbove : {j | j ≠ i ∧ ∀ x ∈ F i, ∀ y ∈ F j, ht x < ht y} ∈ U := by
      refine hUco _ (((countable_singleton i).union (hLow.biUnion fun y _ ↦
        Subsingleton.countable (s := {j | y ∈ F j}) fun j hj j' hj' ↦ ?_)).mono ?_)
      · by_contra hne
        exact disjoint_left.1 (hdisj j j' hne) hj hj'
      · intro j hj
        simp only [mem_compl_iff, mem_ofPred_eq, not_and_or, not_not] at hj
        rcases hj with hj | hj
        · exact Or.inl hj
        · push Not at hj
          obtain ⟨x, hx, y, hy, hyx⟩ := hj
          exact Or.inr (mem_biUnion (mem_biUnion hx hyx) hy)
    have hsub : {j | j ≠ i ∧ ∀ x ∈ F i, ∀ y ∈ F j, ht x < ht y} ⊆
        ⋃ c ∈ (univ : Set (Fin k × Fin k)), {j | e i c.1 < e j c.2} := by
      rintro j ⟨hji, hhts⟩
      obtain ⟨x, hx, y, hy, hxy⟩ := hcon i j (Ne.symm hji)
      have hlt : x < y := by
        rcases hxy with hxy | hyx
        · exact lt_of_le_of_ne hxy fun hxy' ↦ (hhts x hx y hy).ne (by rw [hxy'])
        · exact absurd (h.ht_le hyx) (not_le.2 (hhts x hx y hy))
      obtain ⟨a, rfl⟩ := hsurj i x hx
      obtain ⟨b, rfl⟩ := hsurj j y hy
      exact mem_biUnion (mem_univ (a, b)) hlt
    obtain ⟨c, -, hc⟩ :=
      (Ultrafilter.finite_biUnion_mem_iff finite_univ).1 (U.mem_of_superset hAbove hsub)
    exact ⟨c, hc⟩
  choose c hc using hpos
  obtain ⟨c₀, hc₀⟩ : ∃ c₀, ¬ (c ⁻¹' {c₀}).Countable := by
    by_contra hne
    push Not at hne
    have : (univ : Set ι).Countable := by
      have : (univ : Set ι) = ⋃ c₀, c ⁻¹' {c₀} := by ext i; simp
      rw [this]
      exact countable_iUnion hne
    exact not_countable_univ this
  apply hc₀
  set S := c ⁻¹' {c₀}
  have hinj : InjOn (fun i ↦ e i c₀.1) S := by
    intro i _ i' _ hii'
    by_contra hne
    exact disjoint_left.1 (hdisj i i' hne) (he i c₀.1)
      (by rw [show e i c₀.1 = e i' c₀.1 from hii']; exact he i' c₀.1)
  refine MapsTo.countable_of_injOn (mapsTo_image _ S) hinj (h.countable_of_isChain ?_)
  rintro _ ⟨i, hi, rfl⟩ _ ⟨i', hi', rfl⟩
  have hi₀ : c i = c₀ := hi
  have hi₀' : c i' = c₀ := hi'
  obtain ⟨j, hj, hj'⟩ := Filter.nonempty_of_mem
    ((U : Filter ι).inter_mem (hi₀ ▸ hc i) (hi₀' ▸ hc i'))
  exact h.lin hj hj'

end IsSpecialTree

/-! ### Fleissner's poset -/

/-- The set covered by the `A`-side of an assignment: `A` together with the neighbourhoods
`B (val t) t` of the points `t ∈ dom ∩ A`. -/
def side (col : T → ℕ) (A : Set T) (dom : Finset T) (val : T → ℕ) : Set T :=
  A ∪ ⋃ t ∈ (↑dom ∩ A : Set T), B col (val t) t

theorem subset_side {A : Set T} {dom : Finset T} {val : T → ℕ} {t : T} (ht : t ∈ dom)
    (htA : t ∈ A) : B col (val t) t ⊆ side col A dom val :=
  fun _ hz ↦ Or.inr (mem_biUnion ⟨ht, htA⟩ hz)

/-- Fleissner's conditions for separating `H` and `K`: finite assignments of basic
neighbourhoods to points of `H ∪ K` whose two sides are disjoint. -/
structure Cond (col : T → ℕ) (H K : Set T) where
  /-- The points that have been assigned a neighbourhood. -/
  dom : Finset T
  /-- The index of the neighbourhood assigned to each point of `dom`. -/
  val : T → ℕ
  sub : ∀ t ∈ dom, t ∈ H ∨ t ∈ K
  good : Disjoint (side col H dom val) (side col K dom val)

namespace Cond

variable {H K : Set T}

instance : Preorder (Cond col H K) where
  le p q := p.dom ⊆ q.dom ∧ ∀ t ∈ p.dom, p.val t = q.val t
  le_refl _ := ⟨subset_rfl, fun _ _ ↦ rfl⟩
  le_trans _ _ _ hpq hqr := ⟨hpq.1.trans hqr.1, fun t ht ↦ (hpq.2 t ht).trans (hqr.2 t (hpq.1 ht))⟩

theorem le_def {p q : Cond col H K} :
    p ≤ q ↔ p.dom ⊆ q.dom ∧ ∀ t ∈ p.dom, p.val t = q.val t := Iff.rfl

theorem side_mono {p q : Cond col H K} (hpq : p ≤ q) (A : Set T) :
    side col A p.dom p.val ⊆ side col A q.dom q.val := by
  rintro z (hz | hz)
  · exact Or.inl hz
  · obtain ⟨t, ⟨htd, htA⟩, hz⟩ := mem_iUnion₂.1 hz
    rw [hpq.2 t htd] at hz
    exact subset_side (hpq.1 htd) htA hz

theorem not_mem_both (p : Cond col H K) {z t t' : T} (ht : t ∈ p.dom) (htH : t ∈ H)
    (ht' : t' ∈ p.dom) (ht'K : t' ∈ K) (hz : z ∈ B col (p.val t) t)
    (hz' : z ∈ B col (p.val t') t') : False :=
  disjoint_left.1 p.good (subset_side ht htH hz) (subset_side ht' ht'K hz')

/-- The empty condition. -/
def empty (hHK : Disjoint H K) : Cond col H K where
  dom := ∅
  val := fun _ ↦ 0
  sub := by simp
  good := by
    simp only [side, Finset.coe_empty, empty_inter, mem_empty_iff_false, iUnion_of_empty,
      iUnion_empty, union_empty]
    exact hHK

/-- Two conditions that agree on their common points and whose crossed sides are disjoint are
compatible. -/
theorem compatible_of {p q : Cond col H K}
    (hagree : ∀ t ∈ p.dom, t ∈ q.dom → p.val t = q.val t)
    (h₁ : Disjoint (side col H p.dom p.val) (side col K q.dom q.val))
    (h₂ : Disjoint (side col H q.dom q.val) (side col K p.dom p.val)) :
    SetTheory.Compatible p q := by
  classical
  let val : T → ℕ := fun t ↦ if t ∈ p.dom then p.val t else q.val t
  have hside : ∀ A : Set T, side col A (p.dom ∪ q.dom) val ⊆
      side col A p.dom p.val ∪ side col A q.dom q.val := by
    rintro A z (hz | hz)
    · exact Or.inl (Or.inl hz)
    · obtain ⟨t, ⟨htd, htA⟩, hz⟩ := mem_iUnion₂.1 hz
      by_cases htp : t ∈ p.dom
      · simp only [val, htp, ite_true] at hz
        exact Or.inl (subset_side htp htA hz)
      · simp only [val, htp, ite_false] at hz
        have htq : t ∈ q.dom := by
          rcases Finset.mem_union.1 htd with h | h
          · exact absurd h htp
          · exact h
        exact Or.inr (subset_side htq htA hz)
  let r : Cond col H K :=
    { dom := p.dom ∪ q.dom
      val := val
      sub := fun t ht ↦ by
        rcases Finset.mem_union.1 ht with h | h
        · exact p.sub t h
        · exact q.sub t h
      good := by
        refine Disjoint.mono (hside H) (hside K) ?_
        refine Disjoint.union_left (Disjoint.union_right p.good h₁)
          (Disjoint.union_right h₂ q.good) }
  refine ⟨r, ⟨Finset.subset_union_left, fun t ht ↦ ?_⟩, ⟨Finset.subset_union_right, fun t ht ↦ ?_⟩⟩
  · change p.val t = if t ∈ p.dom then p.val t else q.val t
    simp [ht]
  · change q.val t = if t ∈ p.dom then p.val t else q.val t
    by_cases htp : t ∈ p.dom
    · simp [htp, hagree t htp ht]
    · simp [htp]

/-- The points relevant to a condition: its domain and the least points of its neighbourhoods. -/
def pts (ht : T → OmegaOne) (p : Cond col H K) : Set T :=
  ↑p.dom ∪ (fun t ↦ low ht col (p.val t) t) '' ↑p.dom

theorem finite_pts (p : Cond col H K) : (p.pts ht).Finite :=
  (p.dom.finite_toSet).union (p.dom.finite_toSet.image _)

end Cond

namespace IsSpecialTree

variable (h : IsSpecialTree ht col) {H K : Set T}
include h

/-- The key step of the countable chain condition: two conditions with the same behaviour on a
common finite set `R` of points, and pairwise incomparable points outside `R`, have disjoint crossed
neighbourhoods. -/
theorem Cond.disjoint_of_roles {p q : Cond col H K} {R : Set T}
    (hdom : ∀ r ∈ R, r ∈ p.dom → r ∈ q.dom ∧ p.val r = q.val r)
    (hdom' : ∀ r ∈ R, r ∈ q.dom → r ∈ p.dom ∧ q.val r = p.val r)
    (hlowH : ∀ r ∈ R, (∃ t ∈ p.dom, t ∈ H ∧ low ht col (p.val t) t = r) →
      ∃ t ∈ q.dom, t ∈ H ∧ low ht col (q.val t) t = r)
    (hlowK : ∀ r ∈ R, (∃ t ∈ q.dom, t ∈ K ∧ low ht col (q.val t) t = r) →
      ∃ t ∈ p.dom, t ∈ K ∧ low ht col (p.val t) t = r)
    (hinc : ∀ x ∈ p.pts ht \ R, ∀ y ∈ q.pts ht \ R, ¬ (x ≤ y ∨ y ≤ x))
    {t t' : T} (htd : t ∈ p.dom) (htH : t ∈ H) (ht'd : t' ∈ q.dom) (ht'K : t' ∈ K) :
    Disjoint (B col (p.val t) t) (B col (q.val t') t') := by
  rw [Set.disjoint_iff_inter_eq_empty, ← not_nonempty_iff_eq_empty, h.nonempty_inter_B_iff]
  have hlowp : low ht col (p.val t) t ∈ p.pts ht := Or.inr (mem_image_of_mem _ htd)
  have hlowq : low ht col (q.val t') t' ∈ q.pts ht := Or.inr (mem_image_of_mem _ ht'd)
  rintro (ha' | ha)
  · set a' := low ht col (q.val t') t'
    by_cases ha'R : a' ∈ R
    · obtain ⟨t'', ht''d, ht''K, hlow⟩ := hlowK a' ha'R ⟨t', ht'd, ht'K, rfl⟩
      exact p.not_mem_both htd htH ht''d ht''K ha' (hlow ▸ low_mem_B _ _)
    by_cases htR : t ∈ R
    · obtain ⟨htq, hval⟩ := hdom t htR htd
      rw [hval] at ha'
      exact q.not_mem_both htq htH ht'd ht'K ha' (low_mem_B _ _)
    exact hinc t ⟨Or.inl htd, htR⟩ a' ⟨hlowq, ha'R⟩ (Or.inr ha'.1)
  · set a := low ht col (p.val t) t
    by_cases haR : a ∈ R
    · obtain ⟨t'', ht''d, ht''H, hlow⟩ := hlowH a haR ⟨t, htd, htH, rfl⟩
      exact q.not_mem_both ht''d ht''H ht'd ht'K (hlow ▸ low_mem_B _ _) ha
    by_cases ht'R : t' ∈ R
    · obtain ⟨ht'p, hval⟩ := hdom' t' ht'R ht'd
      rw [hval] at ha
      exact p.not_mem_both htd htH ht'p ht'K (low_mem_B _ _) ha
    exact hinc a ⟨hlowp, haR⟩ t' ⟨Or.inl ht'd, ht'R⟩ (Or.inl ha.1)

end IsSpecialTree

namespace IsSpecialTree

variable (h : IsSpecialTree ht col) {H K : Set T}
include h

/-- Conditions with the same behaviour on `R` and pairwise incomparable points outside `R` are
compatible. -/
theorem Cond.compatible_of_roles {p q : Cond col H K} {R : Set T}
    (hdom : ∀ r ∈ R, r ∈ p.dom → r ∈ q.dom ∧ p.val r = q.val r)
    (hdom' : ∀ r ∈ R, r ∈ q.dom → r ∈ p.dom ∧ q.val r = p.val r)
    (hlowH : ∀ r ∈ R, (∃ t ∈ p.dom, t ∈ H ∧ low ht col (p.val t) t = r) ↔
      ∃ t ∈ q.dom, t ∈ H ∧ low ht col (q.val t) t = r)
    (hlowK : ∀ r ∈ R, (∃ t ∈ p.dom, t ∈ K ∧ low ht col (p.val t) t = r) ↔
      ∃ t ∈ q.dom, t ∈ K ∧ low ht col (q.val t) t = r)
    (hinc : ∀ x ∈ p.pts ht \ R, ∀ y ∈ q.pts ht \ R, ¬ (x ≤ y ∨ y ≤ x)) :
    SetTheory.Compatible p q := by
  have hinc' : ∀ x ∈ q.pts ht \ R, ∀ y ∈ p.pts ht \ R, ¬ (x ≤ y ∨ y ≤ x) :=
    fun x hx y hy hxy ↦ hinc y hy x hx hxy.symm
  have hcross : ∀ {p q : Cond col H K},
      (∀ r ∈ R, r ∈ p.dom → r ∈ q.dom ∧ p.val r = q.val r) →
      (∀ r ∈ R, r ∈ q.dom → r ∈ p.dom ∧ q.val r = p.val r) →
      (∀ r ∈ R, (∃ t ∈ p.dom, t ∈ H ∧ low ht col (p.val t) t = r) →
        ∃ t ∈ q.dom, t ∈ H ∧ low ht col (q.val t) t = r) →
      (∀ r ∈ R, (∃ t ∈ q.dom, t ∈ K ∧ low ht col (q.val t) t = r) →
        ∃ t ∈ p.dom, t ∈ K ∧ low ht col (p.val t) t = r) →
      (∀ x ∈ p.pts ht \ R, ∀ y ∈ q.pts ht \ R, ¬ (x ≤ y ∨ y ≤ x)) →
      Disjoint (side col H p.dom p.val) (side col K q.dom q.val) := by
    intro p q hd hd' hH hK hi
    have hHq : Disjoint H (side col K q.dom q.val) :=
      q.good.mono_left fun z hz ↦ Or.inl hz
    have hKp : Disjoint (side col H p.dom p.val) K :=
      p.good.mono_right fun z hz ↦ Or.inl hz
    refine Disjoint.union_left hHq (disjoint_iUnion₂_left.2 fun t ⟨htd, htH⟩ ↦ ?_)
    refine Disjoint.union_right ((hKp.mono_left (subset_side htd htH)))
      (disjoint_iUnion₂_right.2 fun t' ⟨ht'd, ht'K⟩ ↦ ?_)
    exact Cond.disjoint_of_roles h hd hd' hH hK hi htd htH ht'd ht'K
  refine Cond.compatible_of (fun t htp htq ↦ ?_) ?_ ?_
  · by_cases htR : t ∈ R
    · exact (hdom t htR htp).2
    · exact absurd (hinc t ⟨Or.inl htp, htR⟩ t ⟨Or.inl htq, htR⟩) (by simp)
  · exact hcross hdom hdom' (fun r hr ↦ (hlowH r hr).1) (fun r hr ↦ (hlowK r hr).2) hinc
  · exact hcross hdom' hdom (fun r hr ↦ (hlowH r hr).2) (fun r hr ↦ (hlowK r hr).1) hinc'

/-- **Fleissner's poset has the countable chain condition.** -/
theorem Cond.ccc : SetTheory.CCC (Cond col H K) := by
  classical
  intro A hA
  by_contra hAc
  let E : Cond col H K → Set T := fun p ↦ p.pts ht
  -- a Δ-system of the point sets
  obtain ⟨A₁, hA₁A, hA₁, R, hRfin, hER⟩ : ∃ A₁ ⊆ A, ¬ A₁.Countable ∧ ∃ R : Set T, R.Finite ∧
      ∀ p ∈ A₁, ∀ q ∈ A₁, p ≠ q → E p ∩ E q ⊆ R := by
    by_cases hI : (E '' A).Countable
    · obtain ⟨e, hemem, he⟩ : ∃ e ∈ E '' A, ¬ (A ∩ E ⁻¹' {e}).Countable := by
        by_contra hne
        push Not at hne
        exact hAc ((hI.biUnion hne).mono fun p hp ↦
          mem_biUnion (x := E p) (mem_image_of_mem E hp)
            (show p ∈ A ∩ E ⁻¹' {E p} from ⟨hp, rfl⟩))
      obtain ⟨p₀, -, rfl⟩ := hemem
      refine ⟨A ∩ E ⁻¹' {E p₀}, inter_subset_left, he, E p₀, p₀.finite_pts, fun p hp q _ _ ↦ ?_⟩
      exact inter_subset_left.trans (le_of_eq hp.2)
    · obtain ⟨C, hCsub, hC, Δ, hΔfin, hΔ⟩ := SetTheory.exists_uncountable_delta_system (E '' A)
        (by rintro _ ⟨p, -, rfl⟩; exact p.finite_pts) hI
      have hσ : ∀ c ∈ C, ∃ p ∈ A, E p = c := fun c hc ↦ hCsub hc
      choose σ hσA hσE using hσ
      let s : C → Cond col H K := fun c ↦ σ c.val c.property
      have hsinj : Function.Injective s := fun c c' hcc' ↦
        Subtype.ext ((hσE c.val c.property).symm.trans
          ((congrArg E hcc').trans (hσE c'.val c'.property)))
      refine ⟨range s, by rintro _ ⟨c, rfl⟩; exact hσA _ _, ?_, Δ, hΔfin, ?_⟩
      · intro hcount
        exact hC (@Function.Injective.countable _ _ hcount
          (fun c : C ↦ (⟨s c, c, rfl⟩ : range s)) fun c c' hcc' ↦
            hsinj (congrArg Subtype.val hcc'))
      · rintro _ ⟨c, rfl⟩ _ ⟨c', rfl⟩ hne
        have hcc' : c.val ≠ c'.val := fun hcc ↦ hne (congrArg s (Subtype.ext hcc))
        rw [hσE, hσE, hΔ c.val c.property c'.val c'.property hcc']
  -- the same behaviour on `R`
  let role : Cond col H K → (R → Option ℕ × Bool × Bool) := fun p r ↦
    (if (r : T) ∈ p.dom then some (p.val r) else none,
      decide (∃ t ∈ p.dom, t ∈ H ∧ low ht col (p.val t) t = r),
      decide (∃ t ∈ p.dom, t ∈ K ∧ low ht col (p.val t) t = r))
  have : Finite R := hRfin.to_subtype
  obtain ⟨ρ, hρ⟩ : ∃ ρ, ¬ (A₁ ∩ role ⁻¹' {ρ}).Countable := by
    by_contra hne
    push Not at hne
    exact hA₁ ((countable_iUnion hne).mono fun p hp ↦
      mem_iUnion.2 ⟨role p, show p ∈ A₁ ∩ role ⁻¹' {role p} from ⟨hp, rfl⟩⟩)
  obtain ⟨k, hk⟩ : ∃ k, ¬ (A₁ ∩ role ⁻¹' {ρ} ∩ {p | (E p \ R).ncard = k}).Countable := by
    by_contra hne
    push Not at hne
    exact hρ ((countable_iUnion hne).mono fun p hp ↦ mem_iUnion.2 ⟨(E p \ R).ncard,
      show p ∈ A₁ ∩ role ⁻¹' {ρ} ∩ {p | (E p \ R).ncard = (E p \ R).ncard} from ⟨hp, rfl⟩⟩)
  set A₃ := A₁ ∩ role ⁻¹' {ρ} ∩ {p | (E p \ R).ncard = k}
  have : Uncountable A₃ := not_countable_iff.1 hk
  obtain ⟨i, j, hij, hinc⟩ := h.exists_pair_incomparable (fun i : A₃ ↦ E i.val \ R)
    (fun i ↦ i.val.finite_pts.sdiff) (fun i ↦ i.property.2) (fun i j hij ↦ disjoint_left.2
      fun x hxi hxj ↦ hxi.2 (hER i.val i.property.1.1 j.val j.property.1.1
        (fun e ↦ hij (Subtype.ext e)) ⟨hxi.1, hxj.1⟩))
  have hne : i.val ≠ j.val := fun e ↦ hij (Subtype.ext e)
  have hrole : role i.val = role j.val := i.property.1.2.trans j.property.1.2.symm
  have hr : ∀ (r : T) (hr : r ∈ R), role i.val ⟨r, hr⟩ = role j.val ⟨r, hr⟩ := fun r hr ↦
    congrFun hrole ⟨r, hr⟩
  refine hA i.val (hA₁A i.property.1.1) j.val (hA₁A j.property.1.1) hne
    (Cond.compatible_of_roles h (R := R) (fun r hrR hri ↦ ?_) (fun r hrR hrj ↦ ?_)
      (fun r hrR ↦ ?_) (fun r hrR ↦ ?_) hinc)
  · have := congrArg Prod.fst (hr r hrR)
    by_cases hrj : r ∈ j.val.dom
    · simp only [role, hri, hrj, ite_true, Option.some.injEq] at this
      exact ⟨hrj, this⟩
    · simp [role, hri, hrj] at this
  · have := congrArg Prod.fst (hr r hrR)
    by_cases hri : r ∈ i.val.dom
    · simp only [role, hri, hrj, ite_true, Option.some.injEq] at this
      exact ⟨hri, this.symm⟩
    · simp [role, hri, hrj] at this
  · exact decide_eq_decide.1 (congrArg (fun x ↦ x.2.1) (hr r hrR))
  · exact decide_eq_decide.1 (congrArg (fun x ↦ x.2.2) (hr r hrR))


/-- A special tree has at most `ℵ₁` points. -/
theorem mk_le_aleph_one : #T ≤ ℵ₁ := by
  have hO : #OmegaOne = ℵ₁ := by
    change #(Ordinal.omega 1 : Ordinal.{0}).ToType = ℵ₁
    rw [Cardinal.mk_toType, Ordinal.card_omega]
  have hmul : ℵ₁ * ℵ₀ = ℵ₁ :=
    Cardinal.mul_eq_left (aleph0_le_aleph 1) (aleph0_le_aleph 1) aleph0_ne_zero
  refine (Cardinal.mk_le_mk_mul_of_mk_preimage_le ht fun α ↦
    Cardinal.le_aleph0_iff_set_countable.2 (h.countable_level α)).trans ?_
  rw [hO, hmul]

variable [TopologicalSpace T] (htop : IsTreeTopology T)
include htop

theorem isClosed_side {A : Set T} (hA : IsClosed A) (dom : Finset T) (val : T → ℕ) :
    IsClosed (side col A dom val) :=
  hA.union ((dom.finite_toSet.inter_of_left A).isClosed_biUnion fun t _ ↦
    h.isClosed_B htop (val t) t)

/-- The conditions defined at a given point of `H ∪ K` are cofinal. -/
theorem Cond.isCofinal_dom (hH : IsClosed H) (hK : IsClosed K) (hHK : Disjoint H K) {t : T}
    (htHK : t ∈ H ∪ K) : IsCofinal {p : Cond col H K | t ∈ p.dom} := by
  classical
  intro p
  by_cases htd : t ∈ p.dom
  · exact ⟨p, htd, le_rfl⟩
  have hval : ∀ (n : ℕ) (A : Set T), t ∉ A →
      side col A (insert t p.dom) (Function.update p.val t n) = side col A p.dom p.val := by
    intro n A htA
    simp only [side, Finset.coe_insert, insert_inter_of_notMem htA]
    congr 1
    refine iUnion₂_congr fun s hs ↦ ?_
    rw [Function.update_of_ne (fun hst ↦ htA (by rw [← hst]; exact hs.2))]
  have hval' : ∀ (n : ℕ) (A : Set T), t ∈ A →
      side col A (insert t p.dom) (Function.update p.val t n) ⊆
        side col A p.dom p.val ∪ B col n t := by
    rintro n A htA z (hz | hz)
    · exact Or.inl (Or.inl hz)
    · obtain ⟨s, ⟨hsd, hsA⟩, hz⟩ := mem_iUnion₂.1 hz
      by_cases hst : s = t
      · subst hst
        rw [Function.update_self] at hz
        exact Or.inr hz
      · rw [Function.update_of_ne hst] at hz
        have hsd' : s ∈ p.dom := by
          rcases Finset.mem_insert.1 hsd with h' | h'
          · exact absurd h' hst
          · exact h'
        exact Or.inl (subset_side hsd' hsA hz)
  have hle : ∀ n, p.dom ⊆ insert t p.dom ∧
      ∀ s ∈ p.dom, p.val s = Function.update p.val t n s := fun n ↦
    ⟨Finset.subset_insert _ _, fun s hs ↦
      (Function.update_of_ne (fun hst ↦ htd (by rw [← hst]; exact hs)) _ _).symm⟩
  rcases htHK with htH | htK
  · have htK : t ∉ K := fun htK ↦ disjoint_left.1 hHK htH htK
    have hnot : t ∉ side col K p.dom p.val := fun hmem ↦
      disjoint_left.1 p.good (Or.inl htH) hmem
    obtain ⟨n, hn⟩ := h.exists_B_subset htop (h.isClosed_side htop hK p.dom p.val).isOpen_compl hnot
    refine ⟨⟨insert t p.dom, Function.update p.val t n, fun s hs ↦ ?_, ?_⟩,
      Finset.mem_insert_self _ _, hle n⟩
    · rcases Finset.mem_insert.1 hs with rfl | hs
      · exact Or.inl htH
      · exact p.sub s hs
    · rw [hval n K htK]
      exact Disjoint.mono_left (hval' n H htH)
        (Disjoint.union_left p.good (subset_compl_iff_disjoint_right.1 hn))
  · have htH : t ∉ H := fun htH ↦ disjoint_left.1 hHK htH htK
    have hnot : t ∉ side col H p.dom p.val := fun hmem ↦
      disjoint_left.1 p.good hmem (Or.inl htK)
    obtain ⟨n, hn⟩ := h.exists_B_subset htop (h.isClosed_side htop hH p.dom p.val).isOpen_compl hnot
    refine ⟨⟨insert t p.dom, Function.update p.val t n, fun s hs ↦ ?_, ?_⟩,
      Finset.mem_insert_self _ _, hle n⟩
    · rcases Finset.mem_insert.1 hs with rfl | hs
      · exact Or.inr htK
      · exact p.sub s hs
    · rw [hval n H htH]
      exact Disjoint.mono_right (hval' n K htK)
        (Disjoint.union_right p.good (subset_compl_iff_disjoint_right.1 hn).symm)

/-- **Fleissner.** Under `MA(ℵ₁)` a special tree is normal. -/
theorem normalSpace_of_martinsAxiom (hMA : SetTheory.MartinsAxiomKappa ℵ₁) : NormalSpace T := by
  refine ⟨fun H K hH hK hHK ↦ ?_⟩
  let D : Set (Set (Cond col H K)) := (fun t ↦ {p | t ∈ p.dom}) '' (H ∪ K)
  have : Nonempty (Cond col H K) := ⟨Cond.empty hHK⟩
  obtain ⟨G, ⟨-, hdir, -⟩, hGD⟩ := (SetTheory.martinsAxiomKappa_iff_cofinal _).1 hMA
    (Cond col H K) (Cond.ccc h) D
    (by rintro _ ⟨t, ht, rfl⟩; exact Cond.isCofinal_dom h htop hH hK hHK ht)
    ((Cardinal.mk_image_le).trans ((Cardinal.mk_set_le _).trans h.mk_le_aleph_one))
  have hpt : ∀ t ∈ H ∪ K, ∃ p ∈ G, t ∈ p.dom := fun t ht ↦ by
    obtain ⟨p, hpG, hpt⟩ := hGD _ (mem_image_of_mem _ ht)
    exact ⟨p, hpG, hpt⟩
  choose! P hPG hPt using hpt
  let U := ⋃ t ∈ H, B col ((P t).val t) t
  let V := ⋃ t ∈ K, B col ((P t).val t) t
  refine ⟨U, V, isOpen_biUnion fun t _ ↦ h.isOpen_B htop _ t,
    isOpen_biUnion fun t _ ↦ h.isOpen_B htop _ t,
    fun t ht ↦ mem_biUnion ht (mem_B_self _ t), fun t ht ↦ mem_biUnion ht (mem_B_self _ t), ?_⟩
  refine disjoint_iUnion₂_left.2 fun t htH ↦ disjoint_iUnion₂_right.2 fun t' ht'K ↦ ?_
  obtain ⟨r, -, hpr, hqr⟩ := hdir _ (hPG t (Or.inl htH)) _ (hPG t' (Or.inr ht'K))
  have h₁ := hpr.2 t (hPt t (Or.inl htH))
  have h₂ := hqr.2 t' (hPt t' (Or.inr ht'K))
  rw [h₁, h₂]
  exact r.good.mono (subset_side (hpr.1 (hPt t (Or.inl htH))) htH)
    (subset_side (hqr.1 (hPt t' (Or.inr ht'K))) ht'K)

/-- Under `MA(ℵ₁)` a special tree is perfectly normal. -/
theorem perfectlyNormalSpace_of_martinsAxiom (hMA : SetTheory.MartinsAxiomKappa ℵ₁) :
    PerfectlyNormalSpace T :=
  { h.normalSpace_of_martinsAxiom htop hMA with closed_gdelta := fun F _ ↦ h.isGδ htop F }

/-- Under `MA(ℵ₁)` a special tree is countably paracompact. -/
theorem countablyParacompactSpace_of_martinsAxiom (hMA : SetTheory.MartinsAxiomKappa ℵ₁) :
    CountablyParacompactSpace T :=
  have := h.perfectlyNormalSpace_of_martinsAxiom htop hMA
  countablyParacompactSpace_of_perfectlyNormalSpace

end IsSpecialTree

end TopologyByExample.SpecialAronszajn
