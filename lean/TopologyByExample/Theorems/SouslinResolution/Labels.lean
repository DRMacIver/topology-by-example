/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SouslinResolution.Stage
public import Mathlib.Data.Set.Card

/-!
# Resolutions controlled by a tree

Let a tree have countably infinite levels, indexed by a well-ordered set `Ω`, with the nodes of each
level numbered by the natural numbers. In a function from `Ω` to `ℕ∞` the value `t + 1` at `d` is
read as the node with the number `t` of the level `d`, and `0` and `∞` are two additional values. A
node `p` of the level `d` is alive at `x` and `c > d` if it is the value of `x` at `d` and all
values of `x` strictly between `d` and `c` are `0`.

If `y` differs from `x` at `d` for the first time, then `y` has a label with respect to `x`, a node
of the level `d`. It is the value of `y` at `d` if this is a node, and it is above the node which is
alive at `x` and `d` if the value is `0`. We require of the map which resolves `x` at `c` that it
takes the value `q`, for each node `q` of the level `c`, at all `y` whose label is a predecessor of
`q` of sufficiently large level, and the value `0` at all `y` whose label is a predecessor of
sufficiently large level of the node which is alive at `x` and `c`. The main result of this file
describes the limits of functions `y` whose labels are predecessors of a given node.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.SouslinResolution

variable {Ω : Type*} [LinearOrder Ω]

/-- The restriction maps between the levels of a tree with countably infinite levels. -/
structure Levels (Ω : Type*) [LinearOrder Ω] where
  /-- The predecessor on the level `d` of a node of the level `c`, for `d ≤ c`. -/
  res : Ω → Ω → ℕ → ℕ
  /-- Each node is its own predecessor on its level. -/
  res_self : ∀ c n, res c c n = n
  /-- The predecessors of a predecessor are predecessors. -/
  res_res : ∀ {d b c} n, d ≤ b → b ≤ c → res d b (res b c n) = res d c n
  /-- The common predecessors of two nodes are bounded. -/
  exists_ne : ∀ c n m, n ≠ m → (∃ a, a < c) → ∃ e < c, ∀ d, e < d → d ≤ c → res d c n ≠ res d c m
  /-- Each node has infinitely many successors on each higher level. -/
  infinite : ∀ {b c} n, b < c → {t | res b c t = n}.Infinite

/-- The value that is read as the node with the number `t`. -/
@[expose] def node (t : ℕ) : ℕ∞ := ((t + 1 : ℕ) : ℕ∞)

theorem node_ne_zero (t : ℕ) : node t ≠ 0 := by simp [node]

theorem node_ne_top (t : ℕ) : node t ≠ ⊤ := ENat.natCast_ne_top _

theorem node_injective : Function.Injective node := fun s t h ↦ by
  simpa [node] using h

theorem eq_node_of_ne {m : ℕ∞} (h0 : m ≠ 0) (ht : m ≠ ⊤) : ∃ t, m = node t := by
  lift m to ℕ using ht
  obtain ⟨t, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (fun h : m = 0 ↦ h0 (by simp [h]))
  exact ⟨t, rfl⟩

/-- The node `p` of the level `d` is alive at `x` and `c`. -/
@[expose] def AliveAt (x : Ω → ℕ∞) (c d : Ω) (p : ℕ) : Prop :=
  d < c ∧ x d = node p ∧ ∀ e, d < e → e < c → x e = 0

variable {x y z : Ω → ℕ∞} {a b c d e h : Ω} {p p' q : ℕ}

theorem AliveAt.unique (h : AliveAt x c d p) (h' : AliveAt x c e p') : d = e ∧ p = p' := by
  rcases lt_trichotomy d e with hlt | rfl | hlt
  · exact (node_ne_zero p' (h'.2.1.symm.trans (h.2.2 e hlt h'.1))).elim
  · exact ⟨rfl, node_injective (h.2.1.symm.trans h'.2.1)⟩
  · exact (node_ne_zero p (h.2.1.symm.trans (h'.2.2 d hlt h.1))).elim

theorem AliveAt.congr (h : AliveAt x c d p) (he : EqOn x y (Iio c)) : AliveAt y c d p :=
  ⟨h.1, (he h.1).symm.trans h.2.1, fun e hde hec ↦ (he hec).symm.trans (h.2.2 e hde hec)⟩

theorem AliveAt.mono (h : AliveAt x c d p) (hd : d < b) (hb : b ≤ c) : AliveAt x b d p :=
  ⟨hd, h.2.1, fun e hde hec ↦ h.2.2 e hde (hec.trans_le hb)⟩

namespace Levels

variable (T : Levels Ω)

/-- The label of the value `m` with respect to `x` at the level `c`. -/
@[expose] noncomputable def label (x : Ω → ℕ∞) (c : Ω) (m : ℕ∞) : ℕ :=
  open Classical in
  if m = 0 then
    if h : ∃ q, ∀ d p, AliveAt x c d p → T.res d c q = p then h.choose else 0
  else m.toNat - 1

theorem label_node (x : Ω → ℕ∞) (c : Ω) (t : ℕ) : T.label x c (node t) = t := by
  rw [label, ite_eq_right (node_ne_zero t), node, ENat.toNat_natCast, Nat.add_sub_cancel]

theorem label_zero (h : AliveAt x c d p) : T.res d c (T.label x c 0) = p := by
  have hex : ∃ q, ∀ d p, AliveAt x c d p → T.res d c q = p := by
    obtain ⟨q, hq⟩ := (T.infinite p h.1).nonempty
    refine ⟨q, fun e p' h' ↦ ?_⟩
    obtain ⟨rfl, rfl⟩ := h.unique h'
    exact hq
  rw [label, ite_eq_left rfl, dite_eq_left hex]
  exact hex.choose_spec d p h

theorem label_congr (he : EqOn x y (Iio c)) : T.label x c = T.label y c := by
  have : AliveAt x c = AliveAt y c := funext₂ fun d p ↦
    propext ⟨fun h ↦ h.congr he, fun h ↦ h.congr he.symm⟩
  funext m
  unfold label
  rw [this]

theorem finite_label (x : Ω → ℕ∞) (c : Ω) (q : ℕ) : {m | T.label x c m = q}.Finite := by
  refine (Set.toFinite {⊤, 0, node q}).subset fun m hm ↦ ?_
  by_cases h0 : m = 0
  · exact Or.inr (Or.inl h0)
  by_cases ht : m = ⊤
  · exact Or.inl ht
  obtain ⟨t, rfl⟩ := eq_node_of_ne h0 ht
  exact Or.inr (Or.inr (congrArg node ((T.label_node x c t).symm.trans hm)))

/-- The functions whose label with respect to `x` is a predecessor, on a level above `e`, of the
node `q` of the level `h`. -/
@[expose] def branch (x : Ω → ℕ∞) (h : Ω) (q : ℕ) (e : Ω) : Set (Ω → ℕ∞) :=
  {y | ∃ d, e < d ∧ d < h ∧ SplitAt x y d ∧ T.label x d (y d) = T.res d h q}

theorem branch_congr (he : EqOn x y (Iio h)) (q : ℕ) (e : Ω) :
    T.branch x h q e = T.branch y h q e := by
  ext w
  refine exists_congr fun d ↦ and_congr_right fun _ ↦ and_congr_right fun hd ↦ ?_
  have h' : EqOn x y (Iio d) := he.mono (Iio_subset_Iio (le_of_lt hd))
  rw [T.label_congr h', SplitAt, SplitAt, he hd]
  exact and_congr_left' (and_congr_left' ⟨fun hh ↦ h'.symm.trans hh, fun hh ↦ h'.trans hh⟩)

/-- The maps `f x` resolve the points of the stage below `c` as the tree requires. -/
structure IsStep (F : Ω → (Ω → ℕ∞) → (Ω → ℕ∞) → ℕ∞) (c : Ω)
    (f : (Ω → ℕ∞) → (Ω → ℕ∞) → ℕ∞) : Prop extends IsResolving F c f where
  /-- The value is `q` where the label is a high predecessor of `q`. -/
  eq_node : (∃ a, a < c) → ∀ x q, ∃ a < c, ∀ y ∈ T.branch x c q a, f x y = node q
  /-- The value is `0` where the label is a high predecessor of the node which is alive. -/
  eq_zero : ∀ x h p, AliveAt x c h p → (∃ a, a < h) →
    ∃ a < h, ∀ y ∈ T.branch x h p a, f x y = 0
  /-- Each value is taken on many cells close to the point. -/
  finite : ∀ x, ∀ b < c, ∀ n m, ∀ N : ℕ, ∀ O ∈ nhdsAt F (Iio c) x,
    {d | d < c ∧ b < d ∧ ¬ (N : ℕ∞) ≤ {t | T.res b d t = n ∧ node t ≠ x d ∧
      cell x d (node t) ⊆ O ∧ ∀ y ∈ cell x d (node t), f x y = m}.encard}.Finite

variable {T} {F : Ω → (Ω → ℕ∞) → (Ω → ℕ∞) → ℕ∞} [WellFoundedLT Ω]

/-- **Limits of a branch.** Let `z` be a limit of functions whose labels with respect to `x` are
predecessors of the node `q` on levels above `e`, and let `z` differ from `x` for the first time at
`c`. Then `c > e`, and the label of `z` is a predecessor of `q`; or `z` has the value `0` at `c`,
and a predecessor of `q` on a level above `e` is alive at `x` and `c`. -/
theorem split_of_le_nhdsAt {g : Ω} (hhg : h ≤ g)
    (hF : ∀ d < g, T.IsStep F d (F d)) {𝓕 : Ultrafilter (Ω → ℕ∞)}
    (hz : ↑𝓕 ≤ nhdsAt F (Iio g) z) (hb : T.branch x h q e ∈ 𝓕) (hcg : c < g)
    (hc : SplitAt x z c) :
    (e < c ∧ c ≤ h ∧ T.label x c (z c) = T.res c h q) ∨
      (z c = 0 ∧ ∃ d, e < d ∧ d ≤ h ∧ AliveAt x c d (T.res d h q)) := by
  -- the limit agrees with `x` as far as almost all functions do
  have hagree (S : Set Ω) (hS : IsLowerSet S) (hSg : S ⊆ Iio g) (h : ∀ᶠ y in 𝓕, EqOn x y S) :
      EqOn x z S := by
    let _ := stage F (Iio g)
    exact (isClosed_eqOn_of_subset (F := F) hS hSg x).mem_of_tendsto (f := id) hz h
  have hcoord (d : Ω) (hd : d < g) (h : EqOn x z (Iio d)) : Tendsto (coord F d x) 𝓕 (𝓝 (z d)) := by
    have := (tendsto_coord (F := F) (S := Iio g) hd x z).mono_left hz
    rwa [coord_of_eqOn h] at this
  have hh : ∀ᶠ y in 𝓕, ∃ d ≤ h, SplitAt x y d := by
    filter_upwards [hb] with y ⟨d, _, hd, hs, _⟩ using ⟨d, le_of_lt hd, hs⟩
  let d₀ := wellFounded_lt.min {a | ∀ᶠ y in 𝓕, ∃ d ≤ a, SplitAt x y d} ⟨h, hh⟩
  have hd₀ : ∀ᶠ y in 𝓕, ∃ d ≤ d₀, SplitAt x y d :=
    wellFounded_lt.min_mem {a | ∀ᶠ y in 𝓕, ∃ d ≤ a, SplitAt x y d} ⟨h, hh⟩
  have hdh : d₀ ≤ h := WellFoundedLT.min_le (s := {a | ∀ᶠ y in 𝓕, ∃ d ≤ a, SplitAt x y d}) hh
  have hlow (a : Ω) (ha : a < d₀) : ∀ᶠ y in 𝓕, ¬ ∃ d ≤ a, SplitAt x y d :=
    Ultrafilter.eventually_not.mpr fun hn ↦
      wellFounded_lt.not_lt_min {a | ∀ᶠ y in 𝓕, ∃ d ≤ a, SplitAt x y d} hn ha
  have hed : e < d₀ := by
    obtain ⟨y, ⟨d, hd, hs⟩, d', hed, -, hs', -⟩ := (hd₀.and hb).exists
    exact hed.trans_le ((hs'.unique hs).le.trans hd)
  by_cases hconst : ∀ᶠ y in 𝓕, SplitAt x y d₀
  · -- almost all functions differ from `x` at the same place for the first time
    have hlab : ∀ᶠ y : Ω → ℕ∞ in 𝓕, d₀ < h ∧ T.label x d₀ (y d₀) = T.res d₀ h q := by
      filter_upwards [hconst, hb] with y hy ⟨d, _, hd, hs, hl⟩
      obtain rfl := hy.unique hs
      exact ⟨hd, hl⟩
    obtain ⟨m, -, hm⟩ := (Ultrafilter.eventually_exists_mem_iff
      (f := 𝓕) (P := fun m (y : Ω → ℕ∞) ↦ y d₀ = m) (T.finite_label x d₀ (T.res d₀ h q))).mp
        (hlab.mono fun y hy ↦ ⟨y d₀, hy.2, rfl⟩)
    have hlt : d₀ < h := hlab.exists.choose_spec.1
    have hx : EqOn x z (Iio d₀) := 
      hagree _ (IsLowerSet.Iio d₀) (Iio_subset_Iio (hdh.trans hhg)) (hconst.mono fun y hy ↦ hy.1)
    have hzm : z d₀ = m := by
      refine tendsto_nhds_unique (hcoord d₀ (hlt.trans_le hhg) hx)
        (tendsto_const_nhds.congr' ?_)
      filter_upwards [hconst, hm] with y hy hym
      rw [coord_of_eqOn hy.1, hym]
    obtain ⟨y, hy, hym, hl⟩ := (hconst.and (hm.and hlab)).exists
    have hs : SplitAt x z d₀ := ⟨hx, hzm.symm ▸ hym ▸ hy.2⟩
    obtain rfl := hc.unique hs
    exact Or.inl ⟨hed, hdh, by rw [hzm, ← hym]; exact hl.2⟩
  · -- the places of the first difference converge to `d₀`
    have hconst := Ultrafilter.eventually_not.mpr hconst
    have hbr (a : Ω) (ha : a < d₀) : ∀ᶠ y in 𝓕, y ∈ T.branch x d₀ (T.res d₀ h q) a := by
      filter_upwards [hb, hlow a ha, hconst, hd₀] with y ⟨d, _, hd, hs, hl⟩ h1 h2 ⟨d', h3, hs'⟩
      obtain rfl := hs.unique hs'
      have hdd : d < d₀ := lt_of_le_of_ne h3 fun hh ↦ h2 (hh ▸ hs)
      exact ⟨d, not_le.mp fun hh ↦ h1 ⟨d, hh, hs⟩, hdd, hs,
        hl.trans (T.res_res q (le_of_lt hdd) hdh).symm⟩
    have hx : EqOn x z (Iio d₀) := fun a ha ↦ by
      refine hagree _ (IsLowerSet.Iic a)
        (Iic_subset_Iio.mpr ((mem_Iio.mp ha).trans_le (hdh.trans hhg))) ?_ (mem_Iic.mpr le_rfl)
      filter_upwards [hlow a ha] with y hy
      by_contra hn
      exact hy (exists_splitAt (IsLowerSet.Iic a) hn)
    have hd₀c : d₀ ≤ c := not_lt.mp fun hlt ↦ hc.2 (hx hlt)
    have hnot (b : Ω) (hb : d₀ ≤ b) : ∀ᶠ y in 𝓕, ¬ EqOn x y (Iio b) := by
      filter_upwards [hbr e hed] with y ⟨d, _, hd, hs, _⟩
      exact hs.not_eqOn (hd.trans_le hb)
    have hzd : z d₀ = node (T.res d₀ h q) := by
      obtain ⟨a, ha, hF₀⟩ := (hF d₀ (hd₀c.trans_lt hcg)).eq_node ⟨e, hed⟩ x (T.res d₀ h q)
      refine tendsto_nhds_unique (hcoord d₀ (hd₀c.trans_lt hcg) hx)
        (tendsto_const_nhds.congr' ?_)
      filter_upwards [hbr a ha, hnot d₀ le_rfl] with y hy hn
      rw [coord_of_not_eqOn hn, hF₀ y hy]
    rcases hd₀c.eq_or_lt with heq | hlt
    · refine Or.inl ⟨heq ▸ hed, heq ▸ hdh, ?_⟩
      rw [← heq, hzd, T.label_node]
    · have hz0 (b : Ω) : d₀ < b → b ≤ c → z b = 0 := by
        induction b using WellFoundedLT.induction with
        | ind b ih =>
          intro h1 h2
          have hxb : EqOn x z (Iio b) := hc.1.mono (Iio_subset_Iio h2)
          have hal : AliveAt x b d₀ (T.res d₀ h q) := ⟨h1, (hc.1 hlt).trans hzd,
            fun a h3 h4 ↦ (hxb h4).trans (ih a h4 h3 ((le_of_lt h4).trans h2))⟩
          obtain ⟨a, ha, hF₀⟩ := (hF b (h2.trans_lt hcg)).eq_zero x d₀ _ hal ⟨e, hed⟩
          refine tendsto_nhds_unique (hcoord b (h2.trans_lt hcg) hxb)
            (tendsto_const_nhds.congr' ?_)
          filter_upwards [hbr a ha, hnot b (le_of_lt h1)] with y hy hn
          rw [coord_of_not_eqOn hn, hF₀ y hy]
      exact Or.inr ⟨hz0 c hlt le_rfl, d₀, hed, hdh, hlt, (hc.1 hlt).trans hzd,
        fun a h1 h2 ↦ (hc.1 h2).trans (hz0 a h1 (le_of_lt h2))⟩

end Levels

end TopologyByExample.SouslinResolution
