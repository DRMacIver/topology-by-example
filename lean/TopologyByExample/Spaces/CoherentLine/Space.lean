/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Spaces.LeafBundle018
public import TopologyByExample.Spaces.CoherentLine.Nodes
public import TopologyByExample.Spaces.CoherentLine.Cuts

/-!
# A homogeneous ordered continuum without reversals

Order the nodes of a coherent tree of rational sequences of countable length lexicographically
and let `X` be the space of the cuts of this order. The space is a connected linearly ordered
space.

Every cut is resolved at some countable level `d`: the elements of the order are then on the same
side of the cut as their truncations at `d`. An automorphism of the countable dense order of
the nodes of level `d` acts on `X`, by changing the initial segments of length `d`. With Cantor's
theorem this shows that `X` is strongly locally homogeneous. Adding `1` to the first value of each
sequence gives a homeomorphism without fixed points.

No homeomorphism of `X` interchanges two points, because it would be decreasing. For a
decreasing homeomorphism `h` take, at each limit level `α`, a point `y` inside the convex set of a
node `z` such that `h y` is inside the convex set of a node `w`, both of level `α`. The nodes `z`
and `w` differ at only finitely many places. By the pressing down lemma there are two levels for
which the nodes `z` split at the same place and in the same direction as the nodes `w`, so
that `h` preserves the order of the corresponding points `y`.

Ordered continua all of whose intervals are isomorphic, and which admit no order-reversing
homeomorphism, were constructed by Hart and van Mill (*A method for constructing ordered continua*,
Topology Appl. 21 (1985), 35-49), who credit an earlier example to Shelah. The proof in this file
was written without following that paper.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.

Reorganised as a library module by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology TopologyByExample.OmegaOne

namespace TopologyByExample

namespace CoherentLine

/-! ### The order of all nodes -/

/-- The nodes of all levels, with the lexicographic order. -/
public abbrev Tree : Type := {t : Seq // ∃ d, t ∈ Node d}

/-- The nodes of level at least `d`. -/
private def High (d : OmegaOne) : Set Tree := {t | ∃ η, d ≤ η ∧ t.val ∈ Node η}

/-- A node of level `d` as a node. -/
private def ofNode {d : OmegaOne} (t : Node d) : Tree := ⟨t, d, t.property⟩

private theorem ofNode_mem {d : OmegaOne} (t : Node d) : ofNode t ∈ High d :=
  ⟨d, le_rfl, t.property⟩

/-- The truncation at level `d` of a node of level at least `d`. -/
private noncomputable def cutOff {d : OmegaOne} (a : High d) : Node d :=
  ⟨trunc d a.val.val, by
    obtain ⟨η, h, ha⟩ := a.property
    exact trunc_mem h ha⟩

private theorem cutOff_ofNode {d : OmegaOne} (t : Node d) :
    cutOff ⟨ofNode t, ofNode_mem t⟩ = t := Subtype.ext (trunc_eq t.property)

private theorem exists_between_high {a b : Tree} (h : a < b) (d : OmegaOne) :
    ∃ η, d ≤ η ∧ ∃ c ∈ Node η, ∀ c' : Seq, (∀ j < η, c' j = c j) → a.val < c' ∧ c' < b.val := by
  obtain ⟨α, ha⟩ := a.property
  obtain ⟨β, hb⟩ := b.property
  exact exists_between_nodes ha hb h d

private theorem high_dense (d : OmegaOne) (a b : Tree) (h : a < b) :
    ∃ c ∈ High d, a < c ∧ c < b := by
  obtain ⟨η, hη, c, hc, hc'⟩ := exists_between_high h d
  exact ⟨⟨c, η, hc⟩, ⟨η, hη, hc⟩, hc' c fun _ _ ↦ rfl⟩

private instance : Nonempty Tree := ⟨⟨_, ⊥, (exists_node ⊥).some_mem⟩⟩

private instance : DenselyOrdered Tree := ⟨fun a b h ↦ by
  obtain ⟨c, -, h⟩ := high_dense ⊥ a b h
  exact ⟨c, h⟩⟩

private theorem exists_change (a : Tree) (r : ℚ) : ∃ (η : OmegaOne) (b : Tree),
    a.val η = 0 ∧ b.val = change a.val η r := by
  obtain ⟨d, hd⟩ := a.property
  exact ⟨d, ⟨change a.val d r, _, change_succ_mem hd r⟩, hd.2 d le_rfl, rfl⟩

private instance : NoMaxOrder Tree := ⟨fun a ↦ by
  obtain ⟨η, b, h, hb⟩ := exists_change a 1
  refine ⟨b, ?_⟩
  change a.val < b.val
  rw [hb]
  exact lt_change (by rw [h]; exact one_pos)⟩

private instance : NoMinOrder Tree := ⟨fun a ↦ by
  obtain ⟨η, b, h, hb⟩ := exists_change a (-1)
  refine ⟨b, ?_⟩
  change b.val < a.val
  rw [hb]
  exact change_lt (by rw [h]; exact neg_one_lt_zero)⟩

/-- The ordered continuum. -/
private abbrev Line : Type := Cut Tree

/-! ### Points inside the convex set of a node -/

/-- The cut `p` splits the set of the nodes that agree with `z` below `d`. -/
private def Inside (p : Line) (z : Seq) (d : OmegaOne) : Prop :=
  ∃ a b : Tree, (∀ j < d, a.val j = z j) ∧ (∀ j < d, b.val j = z j) ∧ a ∈ p.carrier ∧ b ∉ p.carrier

/-- Points inside the convex sets of two nodes are ordered as the nodes. -/
private theorem Inside.lt {p q : Line} {z w : Seq} {d e i : OmegaOne} (hp : Inside p z d)
    (hq : Inside q w e) (hd : i < d) (he : i < e) (h : ∀ j < i, z j = w j) (hi : z i < w i) :
    p < q := by
  obtain ⟨-, b, -, hb, -, hbp⟩ := hp
  obtain ⟨a, -, ha, -, haq, -⟩ := hq
  refine Cut.lt_iff_exists.2 ⟨b, q.lower ?_ haq, hbp⟩
  refine le_of_lt (lt_iff.2 ⟨i, fun j hj ↦ ?_, ?_⟩)
  · rw [hb j (hj.trans hd), ha j (hj.trans he), h j hj]
  · rwa [hb i hd, ha i he]

/-- In every interval there is a point inside the convex set of some node of level `d`. -/
private theorem exists_inside {p q : Line} (h : p < q) (d : OmegaOne) :
    ∃ y, p < y ∧ y < q ∧ ∃ z ∈ Node d, Inside y z d := by
  obtain ⟨a, haq, hap⟩ := Cut.lt_iff_exists.1 h
  obtain ⟨b, hbq, hab⟩ := q.no_max a haq
  obtain ⟨η, hη, c, hc, hc'⟩ := exists_between_high hab d
  let c₀ : Tree := ⟨c, η, hc⟩
  let c₁ : Tree := ⟨change c η 1, _, change_succ_mem hc 1⟩
  have hagree : ∀ j < η, change c η 1 j = c j := fun j hj ↦ change_of_ne c 1 hj.ne
  have h1 := hc' _ hagree
  have hlt : c₀ < c₁ := lt_change (t := c) (hc.right η le_rfl ▸ one_pos)
  refine ⟨Cut.below c₁, Cut.lt_iff_exists.2 ⟨a, h1.1, hap⟩,
    Cut.lt_iff_exists.2 ⟨c₁, q.lower (le_of_lt h1.2) hbq, lt_irrefl c₁⟩, trunc d c,
    trunc_mem hη hc, c₀, c₁, fun j hj ↦ (trunc_of_lt c hj).symm, fun j hj ↦ ?_, hlt,
    lt_irrefl c₁⟩
  rw [trunc_of_lt c hj]
  exact hagree j (hj.trans_le hη)

/-- Some interval consists of points inside the convex set of a node of level `d`. -/
private theorem exists_interval (d : OmegaOne) : ∃ z ∈ Node d, ∃ p q : Line, p < q ∧
    ∀ y, p < y → y < q → Inside y z d := by
  obtain ⟨z, hz⟩ := exists_node d
  let a : Tree := ⟨z, d, hz⟩
  let b : Tree := ⟨change z d 1, _, change_succ_mem hz 1⟩
  have hab : a < b := lt_change (t := z) (hz.right d le_rfl ▸ one_pos)
  refine ⟨z, hz, Cut.below a, Cut.below b, Cut.lt_iff_exists.2 ⟨a, hab, lt_irrefl a⟩,
    fun y h h' ↦ ⟨a, b, fun _ _ ↦ rfl, fun j hj ↦ change_of_ne z 1 hj.ne, ?_, ?_⟩⟩
  · obtain ⟨x, hx, hxa⟩ := Cut.lt_iff_exists.1 h
    exact y.lower (not_lt.1 hxa) hx
  · obtain ⟨x, hx, hxy⟩ := Cut.lt_iff_exists.1 h'
    exact fun hb ↦ hxy (y.lower (le_of_lt hx) hb)

/-! ### There are no reversals -/

private theorem not_strictAnti (h : Line ≃ₜ Line) : ¬ StrictAnti h := fun hh ↦ by
  have key : ∀ d : OmegaOne, ∃ z ∈ Node d, ∃ w ∈ Node d, ∃ y : Line,
      Inside y z d ∧ Inside (h y) w d := fun d ↦ by
    obtain ⟨z, hz, p, q, hpq, hy⟩ := exists_interval d
    obtain ⟨y, h1, h2, w, hw, hyw⟩ := exists_inside (hh hpq) d
    refine ⟨z, hz, w, hw, h.symm y, hy _ ?_ ?_, by rwa [h.apply_symm_apply]⟩
    · refine hh.lt_iff_gt.1 ?_
      rwa [h.apply_symm_apply]
    · refine hh.lt_iff_gt.1 ?_
      rwa [h.apply_symm_apply]
  choose z hz w hw y hyz hyw using key
  have hfin : ∀ l : {μ : OmegaOne // Order.IsSuccLimit μ}, ∃ β < l.val,
      ∀ ξ < l.val, z l.val ξ ≠ w l.val ξ → ξ ≤ β := fun l ↦ by
    have h1 : {ξ | ξ < l.val ∧ z l.val ξ ≠ w l.val ξ}.Finite := by
      refine ((hz l.val).1.union (hw l.val).1).subset fun ξ hξ ↦ ?_
      by_cases h2 : z l.val ξ = coherentSeq l.val ξ
      · exact Or.inr ⟨hξ.1, fun h3 ↦ hξ.2 (h2.trans h3.symm)⟩
      · exact Or.inl ⟨hξ.1, h2⟩
    have hl0 : ⊥ < l.val := bot_lt_iff_ne_bot.2 fun h0 ↦ l.property.not_isMin (by
      rw [h0]; exact isMin_bot)
    obtain ⟨β, hβ, hle⟩ := exists_lt_forall_le_of_finite hl0 h1 fun _ hx ↦ hx.1
    exact ⟨β, hβ, fun ξ hξ hne ↦ hle ξ ⟨hξ, hne⟩⟩
  choose f hf hf' using hfin
  obtain ⟨γ, hγ⟩ := OmegaOneDoubledLimits.exists_unbounded_le_of_regressive f hf
  let δ := Order.succ γ
  let S : Set OmegaOne := {α | δ < α ∧ ∀ ξ < α, γ < ξ → z α ξ = w α ξ}
  have hS : ∀ d, ∃ α ∈ S, d < α := fun d ↦ by
    obtain ⟨l, hl, hle⟩ := hγ (max d δ)
    refine ⟨l.val, ⟨(le_max_right _ _).trans_lt hl, fun ξ hξ hγξ ↦ ?_⟩,
      (le_max_left _ _).trans_lt hl⟩
    by_contra hne
    exact ((hf' l ξ hξ hne).trans hle).not_gt hγξ
  let G : Node δ × Node δ → Set OmegaOne := fun u ↦
    {α ∈ S | trunc δ (z α) = u.1 ∧ trunc δ (w α) = u.2}
  obtain ⟨u, hu⟩ : ∃ u, ∀ d, ∃ α ∈ G u, d < α := by
    by_contra! hno
    choose B hB using hno
    obtain ⟨b, hb⟩ := bddAbove_of_countable (countable_range B)
    obtain ⟨α, hα, hbα⟩ := hS b
    have h1 := hB (⟨_, trunc_mem hα.1.le (hz α)⟩, ⟨_, trunc_mem hα.1.le (hw α)⟩) α
      ⟨hα, rfl, rfl⟩
    exact (h1.trans (hb ⟨_, rfl⟩)).not_gt hbα
  obtain ⟨α, hα, β, hβ, hαβ, i, hi, hagree, hne⟩ := exists_split hu fun α _ ↦ hz α
  have hz' : ∀ j < δ, z α j = z β j := fun j hj ↦ by
    rw [← trunc_of_lt (z α) hj, ← trunc_of_lt (z β) hj, hα.2.1, hβ.2.1]
  have hw' : ∀ j < δ, w α j = w β j := fun j hj ↦ by
    rw [← trunc_of_lt (w α) hj, ← trunc_of_lt (w β) hj, hα.2.2, hβ.2.2]
  have hγi : γ < i := by
    by_contra! hle
    exact hne (hz' i (Order.lt_succ_iff.2 hle))
  have hiβ := hi.trans hαβ
  have hagree' : ∀ j < i, w α j = w β j := fun j hj ↦ by
    rcases lt_or_ge γ j with h1 | h1
    · rw [← hα.1.2 j (hj.trans hi) h1, ← hβ.1.2 j (hj.trans hiβ) h1, hagree j hj]
    · exact hw' j (Order.lt_succ_iff.2 h1)
  have e1 := hα.1.2 i hi hγi
  have e2 := hβ.1.2 i hiβ hγi
  rcases lt_or_gt_of_ne hne with h1 | h1
  · have h2 := (hyz α).lt (hyz β) hi hiβ hagree h1
    have h3 := (hyw α).lt (hyw β) hi hiβ hagree' (by rwa [← e1, ← e2])
    exact (hh h2).not_gt h3
  · have h2 := (hyz β).lt (hyz α) hiβ hi (fun j hj ↦ (hagree j hj).symm) h1
    have h3 := (hyw β).lt (hyw α) hiβ hi (fun j hj ↦ (hagree' j hj).symm) (by rwa [← e1, ← e2])
    exact (hh h2).not_gt h3

/-! ### Resolved cuts -/

/-- The cut `p` is resolved at level `d`: it does not separate nodes from their truncations. -/
private def Resolved (p : Line) (d : OmegaOne) : Prop :=
  ∀ a : High d, a.val ∈ p.carrier ↔ ofNode (cutOff a) ∈ p.carrier

private theorem Resolved.iff {p : Line} {d : OmegaOne} (h : Resolved p d) {a b : Tree}
    (ha : a ∈ High d) (hb : b ∈ High d) (hab : ∀ j < d, a.val j = b.val j) :
    a ∈ p.carrier ↔ b ∈ p.carrier := by
  have h1 : cutOff ⟨a, ha⟩ = cutOff ⟨b, hb⟩ := Subtype.ext <| funext fun ξ ↦
    (lt_or_ge ξ d).elim
      (fun h2 ↦ (trunc_of_lt _ h2).trans ((hab ξ h2).trans (trunc_of_lt _ h2).symm))
      fun h2 ↦ (trunc_of_le _ h2).trans (trunc_of_le _ h2).symm
  exact (h ⟨a, ha⟩).trans (h1 ▸ (h ⟨b, hb⟩).symm)

private theorem Resolved.mono {p : Line} {d e : OmegaOne} (h : Resolved p d) (hde : d ≤ e) :
    Resolved p e := fun a ↦ by
  obtain ⟨η, hη, ha⟩ := a.property
  exact h.iff ⟨η, hde.trans hη, ha⟩ ⟨e, hde, (cutOff a).property⟩
    fun j hj ↦ (trunc_of_lt _ (hj.trans_le hde)).symm

private theorem exists_resolved (p : Line) : ∃ d, Resolved p d := by
  by_contra! h
  have key : ∀ d, ∃ z ∈ Node d, Inside p z d := fun d ↦ by
    have := h d
    simp only [Resolved, not_forall] at this
    obtain ⟨a, ha⟩ := this
    have h1 : ∀ j < d, a.val.val j = (cutOff a).val j := fun j hj ↦ (trunc_of_lt _ hj).symm
    refine ⟨cutOff a, (cutOff a).property, ?_⟩
    by_cases hap : a.val ∈ p.carrier
    · exact ⟨a.val, ofNode (cutOff a), h1, fun _ _ ↦ rfl, hap,
        fun h2 ↦ ha ⟨fun _ ↦ h2, fun _ ↦ hap⟩⟩
    · refine ⟨ofNode (cutOff a), a.val, fun _ _ ↦ rfl, h1, ?_, hap⟩
      by_contra h2
      exact ha ⟨fun h3 ↦ absurd h3 hap, fun h3 ↦ absurd h3 h2⟩
  choose z hz hp using key
  obtain ⟨α, -, β, -, hαβ, i, hi, hagree, hne⟩ :=
    exists_split (F := univ) (fun d ↦ (exists_gt d).imp fun _ h ↦ ⟨mem_univ _, h⟩) fun α _ ↦ hz α
  rcases lt_or_gt_of_ne hne with h1 | h1
  · exact ((hp α).lt (hp β) hi (hi.trans hαβ) hagree h1).false
  · exact ((hp β).lt (hp α) (hi.trans hαβ) hi (fun j hj ↦ (hagree j hj).symm) h1).false

/-- The trace of a cut on the nodes of level `d`. -/
private def trace (d : OmegaOne) (p : Line) : Set (Node d) := {t | ofNode t ∈ p.carrier}

/-- Above the level where it is resolved, a cut is a gap in the order of the nodes. -/
private theorem isGap_trace {p : Line} {d e : OmegaOne} (h : Resolved p d) (hde : d < e) :
    IsGap (trace e p) := by
  have key : ∀ (t : Node e) (r : ℚ), (⟨_, change_mem t.property hde r⟩ : Node e) ∈ trace e p ↔
      t ∈ trace e p := fun t r ↦
    h.iff ⟨e, hde.le, change_mem t.property hde r⟩ ⟨e, hde.le, t.property⟩
      fun j hj ↦ change_of_ne _ r hj.ne
  refine ⟨fun x y hxy hy ↦ p.lower hxy hy, fun x hx ↦ ?_, fun x hx ↦ ?_⟩
  · exact ⟨_, (key x (x.val d + 1)).2 hx, lt_change (lt_add_one (x.val d))⟩
  · exact ⟨_, fun h' ↦ hx ((key x (x.val d - 1)).1 h'), change_lt (sub_one_lt (x.val d))⟩

private theorem trace_sdiff {p q : Line} (h : p < q) {d : OmegaOne} (hp : Resolved p d)
    (hq : Resolved q d) : (trace d q \ trace d p).Nonempty := by
  obtain ⟨a, haq, hap⟩ := Cut.lt_iff_exists.1 h
  obtain ⟨b, hbq, hab⟩ := q.no_max a haq
  obtain ⟨c, hc, hac, hcb⟩ := high_dense d a b hab
  exact ⟨cutOff ⟨c, hc⟩, (hq ⟨c, hc⟩).1 (q.lower hcb.le hbq),
    fun h' ↦ hap (p.lower hac.le ((hp ⟨c, hc⟩).2 h'))⟩

/-! ### The action of the automorphisms of a level -/

private noncomputable def liftFun {d : OmegaOne} (σ : Node d → Node d) (a : High d) : High d :=
  ⟨⟨splice d (σ (cutOff a)) a.val.val,
      a.property.imp fun _ h ↦ splice_mem h.1 (σ (cutOff a)).property h.2⟩,
    a.property.imp fun _ h ↦ ⟨h.1, splice_mem h.1 (σ (cutOff a)).property h.2⟩⟩

private theorem cutOff_liftFun {d : OmegaOne} (σ : Node d → Node d) (a : High d) :
    cutOff (liftFun σ a) = σ (cutOff a) := Subtype.ext (trunc_splice (σ (cutOff a)).property)

private theorem liftFun_liftFun {d : OmegaOne} {σ τ : Node d → Node d} (h : ∀ t, τ (σ t) = t)
    (a : High d) : liftFun τ (liftFun σ a) = a := by
  refine Subtype.ext (Subtype.ext ?_)
  change splice d (τ (cutOff (liftFun σ a))) (splice d (σ (cutOff a)) a.val.val) = a.val.val
  rw [cutOff_liftFun, h, splice_splice]
  exact splice_trunc _ _ rfl

/-- The automorphism of the nodes of level at least `d` that changes the initial segments of length
`d` by means of an automorphism of the nodes of level `d`. -/
private noncomputable def lift {d : OmegaOne} (σ : Node d ≃o Node d) : High d ≃o High d :=
  StrictMono.orderIsoOfRightInverse (liftFun σ)
    (fun a b h ↦ splice_lt σ.strictMono (cutOff a).property (cutOff b).property h)
    (liftFun σ.symm) (liftFun_liftFun σ.apply_symm_apply)

private theorem cutOff_lift {d : OmegaOne} (σ : Node d ≃o Node d) (a : High d) :
    cutOff (lift σ a) = σ (cutOff a) := cutOff_liftFun σ a

private theorem lift_eq {d : OmegaOne} (σ : Node d ≃o Node d) (a : High d)
    (h : σ (cutOff a) = cutOff a) : lift σ a = a := by
  refine Subtype.ext (Subtype.ext ?_)
  change splice d (σ (cutOff a)) a.val.val = a.val.val
  rw [h]
  exact splice_trunc _ _ rfl

/-! ### Local homogeneity and a homeomorphism without fixed points -/

private instance : StronglyLocallyHomogeneousSpace Line := by
  refine ⟨fun p W hW hp ↦ ?_⟩
  obtain ⟨l, u, ⟨hl, hu⟩, hsub⟩ := mem_nhds_iff_exists_Ioo_subset.1 (hW.mem_nhds hp)
  refine ⟨Ioo l u, isOpen_Ioo, ⟨hl, hu⟩, hsub, fun q hq r hr ↦ ?_⟩
  obtain ⟨d₁, h₁⟩ := exists_resolved l
  obtain ⟨d₂, h₂⟩ := exists_resolved u
  obtain ⟨d₃, h₃⟩ := exists_resolved q
  obtain ⟨d₄, h₄⟩ := exists_resolved r
  let d := max (max d₁ d₂) (max d₃ d₄)
  replace h₁ := h₁.mono (show d₁ ≤ d from (le_max_left _ _).trans (le_max_left _ _))
  replace h₂ := h₂.mono (show d₂ ≤ d from (le_max_right _ _).trans (le_max_left _ _))
  replace h₃ := h₃.mono (show d₃ ≤ d from (le_max_left _ _).trans (le_max_right _ _))
  replace h₄ := h₄.mono (show d₄ ≤ d from (le_max_right _ _).trans (le_max_right _ _))
  have hd : d < Order.succ d := Order.lt_succ d
  have g₁ := h₁.mono hd.le
  have g₂ := h₂.mono hd.le
  have g₃ := h₃.mono hd.le
  have g₄ := h₄.mono hd.le
  obtain ⟨σ, hσ, hσ'⟩ := exists_move (isGap_trace h₁ hd) (isGap_trace h₃ hd) (isGap_trace h₄ hd)
    (isGap_trace h₂ hd) (trace_sdiff hq.1 g₁ g₃) (trace_sdiff hr.1 g₁ g₄)
    (trace_sdiff hq.2 g₃ g₂) (trace_sdiff hr.2 g₄ g₂)
  refine ⟨(Cut.act (high_dense _) (lift σ)).toHomeomorph, Cut.act_eq _ _ _ _ fun a ↦ ?_,
    fun x hx ↦ Cut.act_eq _ _ _ _ fun a ↦ ?_⟩
  · rw [g₃ a, g₄ (lift σ a), cutOff_lift]
    exact (hσ (cutOff a)).symm
  · by_cases ha : σ (cutOff a) = cutOff a
    · rw [lift_eq σ a ha]
    obtain ⟨e₁, e₂, e₃, e₄⟩ := hσ' _ ha
    rw [← cutOff_lift] at e₂ e₄
    replace e₁ : a.val ∉ l.carrier := fun h ↦ e₁ ((g₁ a).1 h)
    replace e₂ : (lift σ a).val ∉ l.carrier := fun h ↦ e₂ ((g₁ _).1 h)
    replace e₃ : a.val ∈ u.carrier := (g₂ a).2 e₃
    replace e₄ : (lift σ a).val ∈ u.carrier := (g₂ _).2 e₄
    rcases le_or_gt x l with h | h
    · exact ⟨fun h' ↦ absurd (h h') e₁, fun h' ↦ absurd (h h') e₂⟩
    · have h1 : u ≤ x := not_lt.1 fun h' ↦ hx ⟨h, h'⟩
      exact ⟨fun _ ↦ h1 e₄, fun _ ↦ h1 e₃⟩

/-- Adding `1` to the first value. -/
private noncomputable def shiftNode (r : ℚ) (t : Node (Order.succ ⊥)) : Node (Order.succ ⊥) :=
  ⟨change t.val ⊥ (t.val ⊥ + r), change_mem t.property (Order.lt_succ _) _⟩

private theorem shiftNode_shiftNode {r s : ℚ} (h : r + s = 0) (t : Node (Order.succ ⊥)) :
    shiftNode s (shiftNode r t) = t := by
  refine Subtype.ext (funext fun ξ ↦ ?_)
  change change (change t.val ⊥ (t.val ⊥ + r)) ⊥ (change t.val ⊥ (t.val ⊥ + r) ⊥ + s) ξ = t.val ξ
  by_cases hξ : ξ = ⊥
  · rw [hξ, change_self, change_self, add_assoc, h, add_zero]
  · rw [change_of_ne _ _ hξ, change_of_ne _ _ hξ]

private theorem shiftNode_strictMono (r : ℚ) : StrictMono (shiftNode r) := fun s t h ↦ by
  obtain ⟨i, hi, hst⟩ := lt_iff.1 (show s.val < t.val from h)
  refine lt_iff.2 (show ∃ i,
    (∀ j < i, change s.val ⊥ (s.val ⊥ + r) j = change t.val ⊥ (t.val ⊥ + r) j) ∧
    change s.val ⊥ (s.val ⊥ + r) i < change t.val ⊥ (t.val ⊥ + r) i from ⟨i, fun j hj ↦ ?_, ?_⟩)
  · by_cases h0 : j = ⊥
    · rw [h0, change_self, change_self, hi ⊥ (h0 ▸ hj)]
    · rw [change_of_ne _ _ h0, change_of_ne _ _ h0, hi j hj]
  · by_cases h0 : i = ⊥
    · rw [h0] at hst ⊢
      rw [change_self, change_self]
      exact add_lt_add_left hst r
    · rwa [change_of_ne _ _ h0, change_of_ne _ _ h0]

private noncomputable def shift : Node (Order.succ ⊥) ≃o Node (Order.succ ⊥) :=
  (shiftNode_strictMono 1).orderIsoOfRightInverse (shiftNode 1) (shiftNode (-1))
    (shiftNode_shiftNode (by norm_num))

private theorem not_fixedPointProperty : ¬ HomeomorphismFixedPointProperty Line := fun hF ↦ by
  obtain ⟨p, hp⟩ := hF.out (Cut.act (high_dense _) (lift shift)).toHomeomorph
  replace hp : Cut.act (high_dense _) (lift shift) p = p := hp
  have h1 : ∀ a : High (Order.succ ⊥), a.val ∈ p.carrier → (lift shift a).val ∈ p.carrier :=
    fun a ha ↦ by
      have := (Cut.mem_act (high_dense _) (lift shift) p a).2 ha
      rwa [hp] at this
  obtain ⟨a, ha, hap⟩ := Cut.exists_mem_trace (high_dense (Order.succ ⊥)) p
  obtain ⟨b, -, hbp⟩ := Cut.exists_notMem_trace (high_dense (Order.succ ⊥)) p
  have h2 : ∀ a : High (Order.succ ⊥), (lift shift a).val.val ⊥ = a.val.val ⊥ + 1 := fun a ↦ by
    change splice _ (change (trunc _ a.val.val) ⊥ (trunc _ a.val.val ⊥ + 1)) a.val.val ⊥ = _
    rw [splice_of_lt _ _ (Order.lt_succ _), change_self, trunc_of_lt _ (Order.lt_succ _)]
  have h3 : ∀ n : ℕ, ∃ c : High (Order.succ ⊥), c.val ∈ p.carrier ∧
      c.val.val ⊥ = a.val ⊥ + n := fun n ↦ by
    induction n with
    | zero => exact ⟨⟨a, ha⟩, hap, by simp⟩
    | succ n ih =>
      obtain ⟨c, hc, hc'⟩ := ih
      exact ⟨lift shift c, h1 c hc, by rw [h2, hc']; push_cast; ring⟩
  obtain ⟨n, hn⟩ := exists_nat_gt (b.val ⊥ - a.val ⊥)
  obtain ⟨c, hc, hc'⟩ := h3 n
  refine hbp (p.lower (le_of_lt ?_) hc)
  refine lt_iff.2 ⟨⊥, fun j hj ↦ absurd hj not_lt_bot, ?_⟩
  rw [hc']
  linarith

private theorem not_bihomogeneous : ¬BihomogeneousSpace Line := fun hH ↦ by
  obtain ⟨p⟩ : Nonempty Line := inferInstance
  obtain ⟨q, hpq⟩ := exists_gt p
  obtain ⟨h, h1, h2⟩ := hH.out p q
  rcases Cut.strictMono_or_strictAnti h.continuous h.injective with h3 | h3
  · have := h3 hpq
    rw [h1, h2] at this
    exact this.not_gt hpq
  · exact not_strictAnti h h3

end CoherentLine

open CoherentLine

/-- The ordered continuum of the cuts of the coherent tree. -/
@[expose] public def CoherentContinuum : Type := Cut Tree

namespace CoherentContinuum

/-- The cuts are ordered by inclusion. -/
public noncomputable instance : LinearOrder CoherentContinuum :=
  inferInstanceAs (LinearOrder (Cut Tree))

/-- The topology of the order. -/
public instance : TopologicalSpace CoherentContinuum :=
  inferInstanceAs (TopologicalSpace (Cut Tree))

/-- The topology is the order topology. -/
public instance orderTopology : OrderTopology CoherentContinuum :=
  inferInstanceAs (OrderTopology (Cut Tree))

/-- The topology comes from a linear order. -/
public theorem exists_orderTopology :
    ∃ o : LinearOrder CoherentContinuum, @OrderTopology CoherentContinuum _ o.toPreorder :=
  ⟨inferInstance, inferInstance⟩

/-- Distinct points are separated by open sets. -/
public instance t2Space : T2Space CoherentContinuum := inferInstanceAs (T2Space (Cut Tree))

/-- The space has two points. -/
public instance nontrivial : Nontrivial CoherentContinuum := by
  obtain ⟨p⟩ : Nonempty Line := inferInstance
  obtain ⟨q, hpq⟩ := exists_gt p
  exact ⟨⟨p, q, hpq.ne⟩⟩

/-- The order is complete and dense, so the space is connected. -/
public instance preconnectedSpace : PreconnectedSpace CoherentContinuum :=
  inferInstanceAs (PreconnectedSpace Line)

/-- Automorphisms of the countable orders of nodes give homeomorphisms supported in an interval. -/
public instance stronglyLocallyHomogeneousSpace :
    StronglyLocallyHomogeneousSpace CoherentContinuum :=
  inferInstanceAs (StronglyLocallyHomogeneousSpace Line)

/-- Adding `1` to the first value of every node has no fixed points. -/
public theorem not_homeomorphismFixedPointProperty :
    ¬HomeomorphismFixedPointProperty CoherentContinuum := not_fixedPointProperty

/-- No homeomorphism reverses the order, so no homeomorphism exchanges two points. -/
public theorem not_bihomogeneousSpace : ¬BihomogeneousSpace CoherentContinuum := not_bihomogeneous

end CoherentContinuum

end TopologyByExample
