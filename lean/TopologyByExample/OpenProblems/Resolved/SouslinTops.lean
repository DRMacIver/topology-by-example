/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Axioms.BinarySouslinTree
public import TopologyByExample.OpenProblems.Resolved.SouslinSuccessors

/-!
# Adding maximal nodes to a Souslin tree

Let `T` be a normal binary Souslin tree. For each node `s` whose height `λ` is zero or a limit and
each `n : ℕ` we add to `T` a maximal node `top s n` on level `λ + ω`. Its predecessors form a
branch through `s` that has no upper bound in `T`, and these branches are different for different
`n`. This is possible because there are `2 ^ ℵ₀` branches of length `λ + ω` through `s`, only
countably many of which are bounded. The result is a tree of height `ω₁` with countable levels, in
which distinct nodes on the same limit level have different sets of predecessors.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Resolved.SouslinTops

open SuslinLine BranchSums SouslinSuccessors

/-! ### Countable ordinals -/

/-- The ordinals that are zero or a limit. -/
def Lim (α : OmegaOne) : Prop := ∀ β < α, Order.succ β < α

/-- The ordinal `α + k`. -/
noncomputable def plus (α : OmegaOne) (k : ℕ) : OmegaOne := Order.succ^[k] α

theorem plus_succ (α : OmegaOne) (k : ℕ) : plus α (k + 1) = Order.succ (plus α k) :=
  Function.iterate_succ_apply' _ _ _

theorem plus_lt (α : OmegaOne) (k : ℕ) : plus α k < plus α (k + 1) := by
  rw [plus_succ]; exact Order.lt_succ _

theorem plus_mono (α : OmegaOne) : Monotone (plus α) :=
  monotone_nat_of_le_succ fun k ↦ (plus_lt α k).le

/-- For a family of functions there are arbitrarily large ordinals closed under all of them. -/
theorem exists_closed (g : ℕ → OmegaOne → OmegaOne) (α : OmegaOne) :
    ∃ δ, α < δ ∧ ∀ β < δ, ∃ γ < δ, β < γ ∧ ∀ n, g n γ < δ := by
  choose nx hnx hgx using fun β ↦ OmegaOne.exists_gt_and_forall_gt β fun n ↦ g n β
  let x (k : ℕ) : OmegaOne := nx^[k] α
  have hx (k : ℕ) : x (k + 1) = nx (x k) := Function.iterate_succ_apply' _ _ _
  obtain ⟨δ, hδ, hmin⟩ := WellFounded.has_min wellFounded_lt _
    (OmegaOne.bddAbove_of_countable (countable_range x))
  have hxδ (k : ℕ) : x k < δ :=
    ((hnx _).trans_eq (hx k).symm).trans_le (hδ (mem_range_self (k + 1)))
  refine ⟨δ, hxδ 0, fun β hβ ↦ ?_⟩
  obtain ⟨k, hk⟩ : ∃ k, β < x k := by
    by_contra! h2
    exact hmin β (by rintro _ ⟨k, rfl⟩; exact h2 k) hβ
  exact ⟨x k, hxδ k, hk, fun n ↦ (hgx (x k) n).trans (by rw [← hx]; exact hxδ _)⟩

theorem exists_lim (α : OmegaOne) :
    ∃ δ, (∀ k, plus α k < δ) ∧ ∀ β < δ, ∃ k, β < plus α k := by
  obtain ⟨δ, hδ, hmin⟩ := WellFounded.has_min wellFounded_lt _
    (OmegaOne.bddAbove_of_countable (countable_range (plus α)))
  refine ⟨δ, fun k ↦ (plus_lt α k).trans_le (hδ (mem_range_self (k + 1))), fun β hβ ↦ ?_⟩
  by_contra! h2
  exact hmin β (by rintro _ ⟨k, rfl⟩; exact h2 k) hβ

/-- The ordinal `α + ω`. -/
noncomputable def lim (α : OmegaOne) : OmegaOne := (exists_lim α).choose

theorem plus_lt_lim (α : OmegaOne) (k : ℕ) : plus α k < lim α := (exists_lim α).choose_spec.1 k

theorem lt_lim (α : OmegaOne) : α < lim α := plus_lt_lim α 0

theorem exists_lt_plus {α β : OmegaOne} (h : β < lim α) : ∃ k, β < plus α k :=
  (exists_lim α).choose_spec.2 β h

theorem lim_le {α β : OmegaOne} (hβ : Lim β) (h : α < β) : lim α ≤ β := by
  have h1 (k : ℕ) : plus α k < β := by
    induction k with
    | zero => exact h
    | succ k ih => rw [plus_succ]; exact hβ _ ih
  by_contra! h2
  obtain ⟨k, hk⟩ := exists_lt_plus h2
  exact lt_asymm hk (h1 k)

theorem lim_lim (α : OmegaOne) : Lim (lim α) := fun β hβ ↦ by
  obtain ⟨k, hk⟩ := exists_lt_plus hβ
  exact (Order.succ_le_of_lt hk).trans_lt (plus_lt_lim α k)

/-! ### Branches of length `ω` above a node -/

variable {T : BinarySouslinTree}

/-- One of the two immediate successors. -/
noncomputable def child (b : Bool) (t : T.Node) : T.Node := if b then T.right t else T.left t

theorem height_child (b : Bool) (t : T.Node) : T.height (child b t) = Order.succ (T.height t) := by
  cases b
  · exact T.height_left t
  · exact T.height_right t

theorem prefix_child (b : Bool) (t : T.Node) : T.Prefix t (child b t) := by
  cases b
  · exact T.prefix_left t
  · exact T.prefix_right t

theorem child_injective {b c : Bool} {t : T.Node} (h : child b t = child c t) : b = c := by
  have h1 := (T.left_lt t).trans (T.lt_right t)
  cases b <;> cases c
  · rfl
  · exact (h1.ne h).elim
  · exact (h1.ne h.symm).elim
  · rfl

/-- The nodes of the branch through `s` with the letters `x`. -/
noncomputable def walk (s : T.Node) (x : ℕ → Bool) : ℕ → T.Node
  | 0 => s
  | k + 1 => child (x k) (walk s x k)

theorem height_walk (s : T.Node) (x : ℕ → Bool) (k : ℕ) :
    T.height (walk s x k) = plus (T.height s) k := by
  induction k with
  | zero => rfl
  | succ k ih => rw [walk, height_child, ih, plus_succ]

theorem walk_mono (s : T.Node) (x : ℕ → Bool) {k l : ℕ} (h : k ≤ l) :
    T.Prefix (walk s x k) (walk s x l) := by
  induction l, h using Nat.le_induction with
  | base => exact T.prefix_refl _
  | succ l _ ih => exact T.prefix_trans ih (prefix_child _ _)

theorem walk_injective {s : T.Node} {x y : ℕ → Bool} (h : ∀ k, walk s x k = walk s y k) :
    x = y := by
  funext k
  have h1 := h (k + 1)
  rw [walk, walk, ← h k] at h1
  exact child_injective h1

theorem prefix_of_le {s t u : T.Node} (hs : T.Prefix s u) (ht : T.Prefix t u)
    (h : T.height s ≤ T.height t) : T.Prefix s t :=
  ⟨h, fun a ha ↦ (hs.2 a ha).trans (ht.2 a (ha.trans_le h)).symm⟩

theorem eq_of_height {s t u : T.Node} (hs : T.Prefix s u) (ht : T.Prefix t u)
    (h : T.height s = T.height t) : s = t :=
  eq_of_prefix (prefix_of_le hs ht h.le) h.ge

theorem exists_tails (s : T.Node) : ∃ f : ℕ → ℕ → Bool, Function.Injective f ∧
    ∀ n t, T.height t = lim (T.height s) → ∃ k, ¬ T.Prefix (walk s (f n) k) t := by
  let R : Set (ℕ → Bool) :=
    {x | ∃ t, T.height t = lim (T.height s) ∧ ∀ k, T.Prefix (walk s x k) t}
  have hR : R.Countable := by
    choose! t ht hw using fun x (hx : x ∈ R) ↦ hx
    refine MapsTo.countable_of_injOn (f := t) (fun x hx ↦ ht x hx) (fun x hx y hy h ↦ ?_)
      (countable_level (T := T) (lim (T.height s)))
    exact walk_injective fun k ↦ eq_of_height (hw x hx k) (h ▸ hw y hy k)
      (by rw [height_walk, height_walk])
  have hi : Rᶜ.Infinite := fun hf ↦ by
    have : (univ : Set (ℕ → Bool)).Countable := by
      rw [← union_compl_self R]
      exact hR.union hf.countable
    have hu : Uncountable (ℕ → Bool) := by
      rw [← Cardinal.aleph0_lt_mk_iff]
      simpa using Cardinal.cantor Cardinal.aleph0
    exact not_countable (countable_univ_iff.mp this)
  refine ⟨fun n ↦ hi.natEmbedding _ n, fun m n h ↦ (hi.natEmbedding _).injective (Subtype.ext h),
    fun n t ht ↦ ?_⟩
  have h := (hi.natEmbedding _ n).property
  by_contra! h1
  exact h ⟨t, ht, h1⟩

/-- The branches chosen above a node. -/
noncomputable def up (s : T.Node) (n k : ℕ) : T.Node := walk s ((exists_tails s).choose n) k

theorem height_up (s : T.Node) (n k : ℕ) : T.height (up s n k) = plus (T.height s) k :=
  height_walk _ _ _

theorem up_mono (s : T.Node) (n : ℕ) {k l : ℕ} (h : k ≤ l) : T.Prefix (up s n k) (up s n l) :=
  walk_mono _ _ h

theorem up_injective {s : T.Node} {m n : ℕ} (h : ∀ k, up s m k = up s n k) : m = n :=
  (exists_tails s).choose_spec.1 (walk_injective h)

theorem exists_not_prefix (s : T.Node) (n : ℕ) {t : T.Node}
    (h : T.height t = lim (T.height s)) : ∃ k, ¬ T.Prefix (up s n k) t :=
  (exists_tails s).choose_spec.2 n t h

/-! ### The enlarged tree -/

variable (T) in
/-- The nodes of the Souslin tree together with the added maximal nodes. -/
inductive Point : Type
  /-- A node of the Souslin tree. -/
  | node (t : T.Node) : Point
  /-- An added maximal node. -/
  | top (s : T.Node) (n : ℕ) (h : Lim (T.height s)) : Point

namespace Point

/-- The order of the enlarged tree. -/
def Rel : Point T → Point T → Prop
  | node s, node t => T.Prefix s t
  | node s, top u n _ => ∃ k, T.Prefix s (up u n k)
  | top _ _ _, node _ => False
  | top s m _, top u n _ => s = u ∧ m = n

instance : PartialOrder (Point T) where
  le := Rel
  le_refl
    | node t => T.prefix_refl t
    | top _ _ _ => ⟨rfl, rfl⟩
  le_trans
    | node _, node _, node _ => fun h k ↦ T.prefix_trans h k
    | node _, node _, top _ _ _ => fun h ⟨k, hk⟩ ↦ ⟨k, T.prefix_trans h hk⟩
    | node _, top _ _ _, top _ _ _ => by rintro h ⟨rfl, rfl⟩; exact h
    | top _ _ _, top _ _ _, top _ _ _ => by rintro ⟨rfl, rfl⟩ ⟨rfl, rfl⟩; exact ⟨rfl, rfl⟩
    | top _ _ _, top _ _ _, node _ => fun _ h ↦ h.elim
    | top _ _ _, node _, _ => fun h ↦ h.elim
    | node _, top _ _ _, node _ => fun _ h ↦ h.elim
  le_antisymm
    | node _, node _ => fun h k ↦ congrArg node (eq_of_prefix h k.1)
    | node _, top _ _ _ => fun _ h ↦ h.elim
    | top _ _ _, node _ => fun h ↦ h.elim
    | top _ _ _, top _ _ _ => by rintro ⟨rfl, rfl⟩ _; rfl

theorem node_le {s t : T.Node} : node s ≤ node t ↔ T.Prefix s t := Iff.rfl

theorem node_le_top {s u : T.Node} {n h} : node s ≤ top u n h ↔ ∃ k, T.Prefix s (up u n k) :=
  Iff.rfl

theorem not_top_le {s t : T.Node} {n h} : ¬ top s n h ≤ node t := fun h ↦ h

theorem eq_of_top_le {s : T.Node} {n h} {p : Point T} (hp : top s n h ≤ p) : p = top s n h := by
  cases p with
  | node t => exact hp.elim
  | top u m => obtain ⟨rfl, rfl⟩ := hp; rfl

/-- The height of a node. -/
noncomputable def ht : Point T → OmegaOne
  | node t => T.height t
  | top s _ _ => lim (T.height s)

theorem ht_mono {p q : Point T} (h : p ≤ q) : ht p ≤ ht q := by
  cases p with
  | node s =>
    cases q with
    | node t => exact h.1
    | top u n =>
      obtain ⟨k, hk⟩ := h
      exact (hk.1.trans_eq (height_up _ _ _)).trans (plus_lt_lim _ _).le
  | top s n => rw [eq_of_top_le h]

/-- The nodes below a given node are determined by their heights, in an increasing way. -/
theorem le_of_ht {p q r : Point T} (hp : p ≤ r) (hq : q ≤ r) (h : ht p ≤ ht q) : p ≤ q := by
  cases r with
  | node t =>
    cases p with
    | top => exact hp.elim
    | node s =>
      cases q with
      | top => exact hq.elim
      | node u => exact prefix_of_le hp hq h
  | top t n =>
    cases q with
    | top u m => obtain ⟨rfl, rfl⟩ := hq; exact hp
    | node u =>
      obtain ⟨k, hk⟩ := hq
      cases p with
      | top s m =>
        obtain ⟨rfl, rfl⟩ := hp
        exact ((h.trans_lt ((hk.1.trans_eq (height_up _ _ _)).trans_lt
          (plus_lt_lim _ _))).false).elim
      | node s =>
        obtain ⟨l, hl⟩ := hp
        exact prefix_of_le (T.prefix_trans hl (up_mono t n (le_max_left l k)))
          (T.prefix_trans hk (up_mono t n (le_max_right l k))) h

theorem eq_of_ht {p q r : Point T} (hp : p ≤ r) (hq : q ≤ r) (h : ht p = ht q) : p = q :=
  (le_of_ht hp hq h.le).antisymm (le_of_ht hq hp h.ge)

theorem ht_lt {p q : Point T} (h : p < q) : ht p < ht q :=
  (ht_mono h.le).lt_of_ne fun he ↦ h.ne (eq_of_ht h.le le_rfl he)

theorem lin {r p q : Point T} (hp : p < r) (hq : q < r) : p ≤ q ∨ q ≤ p :=
  (le_total (ht p) (ht q)).imp (le_of_ht hp.le hq.le) (le_of_ht hq.le hp.le)

theorem lt_of_ht {p q r : Point T} (hp : p ≤ r) (hq : q ≤ r) (h : ht p < ht q) : p < q :=
  (le_of_ht hp hq h.le).lt_of_ne fun he ↦ (he ▸ h).false

theorem exists_ht (p : Point T) {β : OmegaOne} (h : β < ht p) :
    ∃ s, node s < p ∧ T.height s = β := by
  obtain ⟨s, hs, he⟩ : ∃ s, node s ≤ p ∧ T.height s = β := by
    cases p with
    | node t =>
      obtain ⟨s, hs, h1⟩ := T.initial t β h.le
      exact ⟨s, h1, hs⟩
    | top t n =>
      obtain ⟨k, hk⟩ := exists_lt_plus h
      obtain ⟨s, hs, h1⟩ := T.initial (up t n k) β (by rw [height_up]; exact hk.le)
      exact ⟨s, ⟨k, h1⟩, hs⟩
  exact ⟨s, lt_of_ht hs le_rfl (he.trans_lt h), he⟩

theorem countable_le (α : OmegaOne) : {p : Point T | ht p ≤ α}.Countable := by
  have h : {t : T.Node | T.height t ≤ α}.Countable :=
    ((OmegaOne.countable_Iic α).biUnion fun β _ ↦ countable_level β).mono fun t ht ↦
      mem_iUnion₂.2 ⟨T.height t, ht, rfl⟩
  refine ((h.image node).union (h.biUnion (t := fun s _ ↦ ⋃ n : ℕ, {p | ∃ h, p = top s n h})
    fun s _ ↦ countable_iUnion fun n ↦ Subsingleton.countable ?_)).mono ?_
  · rintro _ ⟨_, rfl⟩ _ ⟨_, rfl⟩
    rfl
  · rintro (t | ⟨s, n, hs⟩) hp
    · exact .inl ⟨t, hp, rfl⟩
    · exact .inr (mem_iUnion₂.2 ⟨s, (lt_lim _).le.trans hp, mem_iUnion.2 ⟨n, hs, rfl⟩⟩)

theorem exists_node (T : BinarySouslinTree) (α : OmegaOne) : ∃ t : T.Node, T.height t = α := by
  obtain ⟨r⟩ := T.nonempty.to_subtype
  obtain ⟨t', ht', -⟩ := T.normal r (max α (T.height r)) (le_max_right _ _)
  obtain ⟨t, ht, -⟩ := T.initial t' α (ht' ▸ le_max_left _ _)
  exact ⟨t, ht⟩

/-- Two nodes of the same height with the same predecessors are equal, unless the height is a
successor. -/
theorem eq_of_forall_lt {p q : Point T} (h : ht p = ht q) (hp : ∀ r < p, r ≤ q)
    (hl : Lim (ht p)) : p = q := by
  have key {s u : T.Node} {n : ℕ} {hs : Lim (T.height s)} (he : T.height u = lim (T.height s))
      (hsu : ∀ k, T.Prefix (up s n k) u) : False := by
    obtain ⟨k, hk⟩ := exists_not_prefix s n he
    exact hk (hsu k)
  cases p with
  | node s =>
    cases q with
    | node t =>
      refine congrArg node (eq_of_prefix ⟨h.le, fun a ha ↦ ?_⟩ h.ge)
      obtain ⟨r, hr, he⟩ := exists_ht (node s) (hl a ha)
      have ha' : a < T.height r := he ▸ Order.lt_succ a
      exact (hr.le.2 a ha').symm.trans ((hp _ hr).2 a ha')
    | top t n ht' =>
      refine (key (hs := ht') (n := n) h fun k ↦ ?_).elim
      obtain ⟨r, hr, he⟩ := exists_ht (node s) (β := plus (T.height t) k)
        ((plus_lt_lim _ _).trans_eq h.symm)
      have : node r = node (up t n k) := eq_of_ht (r := top t n ht') (hp _ hr)
        ⟨k, T.prefix_refl _⟩ (he.trans (height_up _ _ _).symm)
      injection this with this
      exact this ▸ hr.le
  | top s n hs =>
    have hup (k : ℕ) : node (up s n k) < top s n hs :=
      lt_of_ht (r := top s n hs) ⟨k, T.prefix_refl _⟩ le_rfl
        ((height_up _ _ _).trans_lt (plus_lt_lim _ _))
    cases q with
    | node t => exact (key (hs := hs) h.symm fun k ↦ hp _ (hup k)).elim
    | top t m ht' =>
      have hst : T.height s = T.height t := by
        rcases lt_trichotomy (T.height s) (T.height t) with h1 | h1 | h1
        · exact ((h.symm.trans_le (lim_le ht' h1)).not_gt (lt_lim _)).elim
        · exact h1
        · exact ((h.trans_le (lim_le hs h1)).not_gt (lt_lim _)).elim
      have hle (k : ℕ) : node (up s n k) = node (up t m k) :=
        eq_of_ht (hp _ (hup k)) ⟨k, T.prefix_refl _⟩
          ((height_up _ _ _).trans ((congrArg (plus · k) hst).trans (height_up _ _ _).symm))
      obtain rfl : s = t := by
        have := hle 0
        injection this
      obtain rfl : n = m := up_injective fun k ↦ by
        have := hle k
        injection this
      rfl

/-- If `p` is not below `q`, then the nodes just below `p` are not below `q`. -/
theorem exists_bound {p q : Point T} (h : ¬ p ≤ q) :
    ∃ r < p, ∀ x, r < x → x ≤ p → ¬ x ≤ q := by
  by_contra! hc
  have h1 (r) (hr : r < p) : r ≤ q := by
    obtain ⟨x, hrx, -, hx⟩ := hc r hr
    exact hrx.le.trans hx
  have hl : Lim (ht p) := by
    intro β hβ
    refine (Order.succ_le_of_lt hβ).lt_of_ne fun he ↦ ?_
    obtain ⟨r, hr, hrβ⟩ := exists_ht p hβ
    obtain ⟨x, hrx, hxp, hx⟩ := hc _ hr
    refine h ((eq_of_ht hxp le_rfl ((ht_mono hxp).antisymm ?_)) ▸ hx)
    rw [← he]
    exact Order.succ_le_of_lt (hrβ.symm.trans_lt (ht_lt hrx))
  rcases lt_or_ge (ht q) (ht p) with h2 | h2
  · obtain ⟨r, hr, he⟩ := exists_ht p (hl _ h2)
    exact ((Order.lt_succ (ht q)).trans_eq he.symm).not_ge (ht_mono (h1 _ hr))
  · obtain ⟨u, hu, he⟩ : ∃ u ≤ q, ht p = ht u := by
      rcases h2.eq_or_lt with h3 | h3
      · exact ⟨q, le_rfl, h3⟩
      · obtain ⟨r, hr, he⟩ := exists_ht q h3
        exact ⟨_, hr.le, he.symm⟩
    exact h ((eq_of_forall_lt he (fun r hr ↦
      le_of_ht (h1 r hr) hu ((ht_lt hr).le.trans_eq he)) hl) ▸ hu)

end Point

end TopologyByExample.OpenProblems.Resolved.SouslinTops
