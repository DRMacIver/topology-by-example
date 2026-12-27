/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionTight.Relations
public import TopologyByExample.Forcing.PartitionTight.Switch
import TopologyByExample.Forcing.ProperModels.TraceReflect

/-!
# Tables of trees and their joins

A table is a set of pairs of a condition and a node. Below each condition it gives a tree of nodes.
We define when a table is positive, and we join two positive tables: the labels of the new table are
put together from labels of the two given tables. If the tree of the first table meets a line, then
a condition in a given dense set can be found such that the tree of a join meets the line below this
condition.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PartitionTight

open TransitiveModel PPointLimit CreatureQSet Encodable ProperIteration

variable {C Ω P R le T S D p r : ZFSet.{u}} {ℓ : Line.{u}} {w₀ w s u v : Node} {n : ℕ}

/-- The nodes attached by the table `T` to conditions below `p` in the set `R`. -/
def treeAt (R le T p : ZFSet.{u}) : Set Node :=
  {w | ∃ r ∈ R, ZFSet.pair r p ∈ le ∧ ZFSet.pair r (nd w) ∈ T}

/-- The relation `le` is a preorder on `R`. -/
structure Preord (R le : ZFSet.{u}) : Prop where
  refl : ∀ r ∈ R, ZFSet.pair r r ∈ le
  trans : ∀ a ∈ R, ∀ b ∈ R, ∀ c ∈ R, ZFSet.pair a b ∈ le → ZFSet.pair b c ∈ le →
    ZFSet.pair a c ∈ le

/-- The table `T` is positive below `p` and above `w₀`: every pair in it with a condition below `p`
and a node above `w₀` can be extended to satisfy a given requirement. -/
structure PosTable (C Ω R le T p : ZFSet.{u}) (w₀ : Node) : Prop where
  down : ∀ r ∈ R, ∀ r' ∈ R, ∀ w, ZFSet.pair r p ∈ le → ZFSet.pair r' r ∈ le →
    ZFSet.pair r (nd w) ∈ T → ZFSet.pair r' (nd w) ∈ T
  closed : ∀ r ∈ R, ∀ w x, ZFSet.pair r p ∈ le → w₀ <+: w → ZFSet.pair r (nd (w ++ [x])) ∈ T →
    ZFSet.pair r (nd w) ∈ T
  ext : ∀ r ∈ R, ∀ w, ZFSet.pair r p ∈ le → w₀ <+: w → ZFSet.pair r (nd w) ∈ T → ∀ b ∈ Ω, ∀ m,
    ∃ r' ∈ R, ZFSet.pair r' r ∈ le ∧ ∃ x, Good C b m x ∧ ZFSet.pair r' (nd (w ++ [x])) ∈ T

/-- The tree of a positive table is positive. -/
theorem PosTable.positive (h : PosTable C Ω R le T p w₀) (hle : Preord R le) (hp : p ∈ R)
    (h0 : w₀ ∈ treeAt R le T p) : Positive C Ω (treeAt R le T p) w₀ := by
  refine ⟨h0, fun w x hw ⟨r, hr, hrp, hT⟩ ↦ ⟨r, hr, hrp, h.closed r hr w x hrp hw hT⟩,
    fun w ⟨r, hr, hrp, hT⟩ hw b hb m ↦ ?_⟩
  obtain ⟨r', hr', hle', x, hx, hT'⟩ := h.ext r hr w hrp hw hT b hb m
  exact ⟨x, hx, r', hr', hle.trans _ hr' _ hr _ hp hle' hrp, hT'⟩

/-- Positivity passes to smaller conditions and longer nodes. -/
theorem PosTable.mono {q : ZFSet.{u}} (h : PosTable C Ω R le T p w₀) (hle : Preord R le)
    (hp : p ∈ R) (hq : q ∈ R) (hqp : ZFSet.pair q p ∈ le) (hw : w₀ <+: w) :
    PosTable C Ω R le T q w where
  down r hr r' hr' v hrq := h.down r hr r' hr' v (hle.trans _ hr _ hq _ hp hrq hqp)
  closed r hr v x hrq hv := h.closed r hr v x (hle.trans _ hr _ hq _ hp hrq hqp) (hw.trans hv)
  ext r hr v hrq hv := h.ext r hr v (hle.trans _ hr _ hq _ hp hrq hqp) (hw.trans hv)

/-! ### Joins -/

/-- The node `u` above `w` is put together from a node `v` above `w` and a node `v'` above `s`. -/
structure Mixed (u w s v v' : Node) : Prop where
  length : s.length = w.length
  above : w <+: u
  left : w <+: v
  right : s <+: v'
  under : Under w.length v u
  under' : Under w.length v' u

/-- The relation is arithmetical. -/
theorem ar_mixed {𝒩 : Set (Set ℕ)} (h𝒩 : ArithClosed 𝒩) :
    Ar 𝒩 (fun p : Node5 ↦ Mixed p.1 p.2.1 p.2.2.1 p.2.2.2.1 p.2.2.2.2) := by
  have hU : Ar 𝒩 (fun p : Node × Node × Node ↦ Under p.1.length p.2.1 p.2.2) := by
    refine Ar.of_iff (R := fun p : Node × Node × Node ↦ p.2.1.length = p.2.2.length ∧
      ∀ j x y, p.1.length ≤ j → p.2.1[j]? = some x → p.2.2[j]? = some y → Part x y) ?_
      fun _ ↦ Iff.rfl
    refine .and h𝒩 (by arith h𝒩) (.all h𝒩 (.all h𝒩 (.all h𝒩 (.imp h𝒩 (by arith h𝒩)
      (.imp h𝒩 (by arith h𝒩) (.imp h𝒩 (by arith h𝒩) ?_))))))
    exact (ar_part h𝒩).comp h𝒩 (f := fun q : (((Node × Node × Node) × ℕ) × ℕ) × ℕ ↦ (q.1.2, q.2))
      (by arith h𝒩)
  have hf : Primrec (fun p : Node5 ↦ (p.2.1, p.2.2.2.1, p.1)) := by arith h𝒩
  have hg : Primrec (fun p : Node5 ↦ (p.2.1, p.2.2.2.2, p.1)) := by arith h𝒩
  refine Ar.of_iff (R := fun p : Node5 ↦ (p.2.2.1.length = p.2.1.length ∧ p.2.1 <+: p.1 ∧
    p.2.1 <+: p.2.2.2.1 ∧ p.2.2.1 <+: p.2.2.2.2) ∧ Under p.2.1.length p.2.2.2.1 p.1 ∧
      Under p.2.1.length p.2.2.2.2 p.1)
    (.and h𝒩 (by arith h𝒩) (.and h𝒩 (hU.comp h𝒩 hf) (hU.comp h𝒩 hg))) fun p ↦ ?_
  exact ⟨fun ⟨⟨h1, h2, h3, h4⟩, h5, h6⟩ ↦ ⟨h1, h2, h3, h4, h5, h6⟩,
    fun h ↦ ⟨⟨h.length, h.above, h.left, h.right⟩, h.under, h.under'⟩⟩

/-- The join of the table `T` above `w` with the table `S` above `s`, below the condition `r`. -/
def joined (P le T S r : ZFSet.{u}) (w s : Node) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ r' u, z = ZFSet.pair r' (nd u) ∧ ZFSet.pair r' r ∈ le ∧ ∃ v v',
    Mixed u w s v v' ∧ ZFSet.pair r' (nd v) ∈ T ∧ ZFSet.pair r' (nd v') ∈ S)
    (ZFSet.prod P ZFSet.omega)

/-- The pairs in the join. -/
theorem mem_joined {r' : ZFSet.{u}} : ZFSet.pair r' (nd u) ∈ joined P le T S r w s ↔ r' ∈ P ∧
    ZFSet.pair r' r ∈ le ∧ ∃ v v', Mixed u w s v v' ∧ ZFSet.pair r' (nd v) ∈ T ∧
      ZFSet.pair r' (nd v') ∈ S := by
  rw [joined, ZFSet.mem_sep, ZFSet.pair_mem_prod, and_iff_left (nd_mem_omega u)]
  refine and_congr_right fun _ ↦ ⟨?_, fun h ↦ ⟨r', u, rfl, h⟩⟩
  rintro ⟨r₁, u₁, he, h⟩
  obtain ⟨rfl, hu⟩ := ZFSet.pair_inj.mp he
  obtain rfl := nd_injective hu
  exact h

/-- The relation passes to extensions by one label. -/
theorem Under.append {x y : ℕ} (h : Under n v u) (hx : Part x y) :
    Under n (v ++ [x]) (u ++ [y]) := by
  refine ⟨by simp [h.1], fun j a b hj ha hb ↦ ?_⟩
  rcases lt_trichotomy j v.length with h' | rfl | h'
  · rw [List.getElem?_append_left h'] at ha
    rw [List.getElem?_append_left (h.1 ▸ h')] at hb
    exact h.2 j a b hj ha hb
  · rw [List.getElem?_concat_length] at ha
    rw [h.1, List.getElem?_concat_length] at hb
    obtain rfl := Option.some.inj ha
    obtain rfl := Option.some.inj hb
    exact hx
  · have := (List.getElem?_eq_some_iff.mp ha).1
    simp at this
    omega

/-- The relation passes to initial segments of the same length. -/
theorem Under.of_append {x y : ℕ} (h : Under n (v ++ [x]) (u ++ [y])) : Under n v u := by
  have hl : v.length = u.length := by simpa using h.1
  refine ⟨hl, fun j a b hj ha hb ↦ h.2 j a b hj ?_ ?_⟩
  · rw [List.getElem?_append_left (List.getElem?_eq_some_iff.mp ha).1, ha]
  · rw [List.getElem?_append_left (List.getElem?_eq_some_iff.mp hb).1, hb]

private theorem prefix_of_append {x : ℕ} (h : w <+: v ++ [x]) (hl : w.length ≤ v.length) :
    w <+: v :=
  List.prefix_of_prefix_length_le h (List.prefix_append _ _) hl

/-- The two roots belong to the root of the join. -/
theorem Mixed.root (h : s.length = w.length) : Mixed w w s w s := by
  refine ⟨h, List.prefix_rfl, List.prefix_rfl, List.prefix_rfl, .refl _ _, h,
    fun j x y hj hx _ ↦ ?_⟩
  have := (List.getElem?_eq_some_iff.mp hx).1
  omega

/-- The join of two positive tables is positive. -/
theorem posTable_joined {s₀ : Node} (hT : PosTable C Ω R le T p w₀) (hS : PosTable C Ω R le S p s₀)
    (hle : Preord R le) (hRP : R ⊆ P) (hp : p ∈ R) (hr : r ∈ R) (hrp : ZFSet.pair r p ∈ le)
    (hw : w₀ <+: w) (hs : s₀ <+: s) : PosTable C Ω R le (joined P le T S r w s) r w := by
  have hbel {a : ZFSet.{u}} (ha : a ∈ R) (h : ZFSet.pair a r ∈ le) : ZFSet.pair a p ∈ le :=
    hle.trans _ ha _ hr _ hp h hrp
  refine ⟨fun a ha b hb u har hba h ↦ ?_, fun a ha u y har hu h ↦ ?_,
    fun a ha u har hu h b hb m ↦ ?_⟩
  · obtain ⟨-, -, v, v', hm, h1, h2⟩ := mem_joined.mp h
    exact mem_joined.mpr ⟨hRP hb, hle.trans _ hb _ ha _ hr hba har, v, v', hm,
      hT.down a ha b hb v (hbel ha har) hba h1, hS.down a ha b hb v' (hbel ha har) hba h2⟩
  · obtain ⟨-, -, v, v', hm, h1, h2⟩ := mem_joined.mp h
    have hl := hm.under.1
    have hl' := hm.under'.1
    rw [List.length_append] at hl hl'
    have hle' := hu.length_le
    have hls := hm.length
    obtain ⟨v, x, rfl⟩ : ∃ v₁ x, v = v₁ ++ [x] := by
      rcases List.eq_nil_or_concat' v with rfl | h
      · simp at hl
      · exact h
    obtain ⟨v', x', rfl⟩ : ∃ v₁ x, v' = v₁ ++ [x] := by
      rcases List.eq_nil_or_concat' v' with rfl | h
      · simp at hl'
      · exact h
    simp only [List.length_append, List.length_singleton, Nat.add_right_cancel_iff] at hl hl'
    have h3 : w <+: v := prefix_of_append hm.left (by omega)
    have h4 : s <+: v' := prefix_of_append hm.right (by omega)
    exact mem_joined.mpr ⟨hRP ha, har, v, v', ⟨hls, hu, h3, h4, hm.under.of_append,
      hm.under'.of_append⟩, hT.closed a ha v x (hbel ha har) (hw.trans h3) h1,
      hS.closed a ha v' x' (hbel ha har) (hs.trans h4) h2⟩
  · obtain ⟨-, -, v, v', hm, h1, h2⟩ := mem_joined.mp h
    have hap := hbel ha har
    obtain ⟨a₁, ha₁, hle₁, x, hx, h1⟩ := hT.ext a ha v hap (hw.trans hm.left) h1 b hb m
    have ha₁p := hle.trans _ ha₁ _ ha _ hp hle₁ hap
    obtain ⟨a₂, ha₂, hle₂, x', hx', h2⟩ := hS.ext a₁ ha₁ v' ha₁p (hs.trans hm.right)
      (hS.down a ha a₁ ha₁ v' hap hle₁ h2) b hb m
    obtain ⟨y, hym, -, hys, hyp⟩ := exists_label m 0 [x, x'] (by simp [hx.1, hx'.1])
    refine ⟨a₂, ha₂, hle.trans _ ha₂ _ ha₁ _ ha hle₂ hle₁, y, ⟨hym, fun c hc ↦ ?_⟩,
      mem_joined.mpr ⟨hRP ha₂, hle.trans _ ha₂ _ ha₁ _ hr hle₂ (hle.trans _ ha₁ _ ha _ hr hle₁ har),
        v ++ [x], v' ++ [x'], ⟨hm.length, hm.above.trans (List.prefix_append _ _),
          hm.left.trans (List.prefix_append _ _), hm.right.trans (List.prefix_append _ _),
          hm.under.append (hyp x (by simp)), hm.under'.append (hyp x' (by simp))⟩,
        hT.down a₁ ha₁ a₂ ha₂ _ ha₁p hle₂ h1, h2⟩⟩
    obtain ⟨z, hz, hc⟩ := hys c hc
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl
    exacts [hx.2 c hc, hx'.2 c hc]

/-- A node which lies on the line up to `w` and then under a node on the line lies on the line. -/
theorem On.glue {k : ℕ} (hw : On C ℓ k w) (hu : On C ℓ w.length u) (hwv : w <+: v)
    (h : Under w.length v u) : On C ℓ k v := by
  intro j x hj hx
  rcases lt_or_ge j w.length with h' | h'
  · refine hw j x hj ?_
    obtain ⟨t, rfl⟩ := hwv
    rwa [List.getElem?_append_left h'] at hx
  · exact hu.under h le_rfl j x h' hx

/-! ### Choosing the join in the submodel -/

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ N : ZFSet.{u}}

/-- The join of tables in the submodel belongs to the submodel. -/
theorem joined_mem (h : ArithModel V θ N) (hP : P ∈ N) (hle : le ∈ N) (hT : T ∈ N) (hS : S ∈ N)
    (hr : r ∈ N) : joined P le T S r w s ∈ N := by
  have hne := h.nonempty
  have hω := h.omega
  have hw : nd w ∈ N := h.nat _
  have hs : nd s ∈ N := h.nat _
  obtain ⟨E, hE, hd⟩ := h.exists_rel (ar_mixed h.arithClosed)
  have := sep_mem_model h.model (prod_mem_submodel h.model hP hω) (R := fun z ↦ ∃ r' ∈ P,
    ∃ u ∈ ZFSet.omega.{u}, z = ZFSet.pair r' u ∧ ZFSet.pair r' r ∈ le ∧ ∃ v ∈ ZFSet.omega.{u},
      ∃ v' ∈ ZFSet.omega.{u}, E u (nd w) (nd s) v v' ∧ ZFSet.pair r' v ∈ T ∧ ZFSet.pair r' v' ∈ S)
    (by bdef hne [hd _ _ _ _ _ (.var hne 2) (.const hw) (.const hs) (.var hne 1) (.var hne 0)])
  convert this using 1
  ext z
  rw [joined, ZFSet.mem_sep, ZFSet.mem_sep]
  refine and_congr_right fun hz ↦ ?_
  simp only [exists_node, hE]
  constructor
  · rintro ⟨r', u, rfl, h⟩
    exact ⟨r', (ZFSet.pair_mem_prod.mp hz).1, u, rfl, h⟩
  · exact fun ⟨r', _, u, h⟩ ↦ ⟨r', u, h⟩

/-- Positive tables have extensions of any length. -/
theorem PosTable.exists_length (h : PosTable C Ω R le S p []) (hle : Preord R le) (hp : p ∈ R)
    (hΩ : ∃ b, b ∈ Ω) (hr : r ∈ R) (hrp : ZFSet.pair r p ∈ le) (h0 : ZFSet.pair r (nd []) ∈ S)
    (n : ℕ) : ∃ r' ∈ R, ZFSet.pair r' r ∈ le ∧ ∃ s : Node, s.length = n ∧
      ZFSet.pair r' (nd s) ∈ S := by
  induction n with
  | zero => exact ⟨r, hr, hle.refl r hr, [], rfl, h0⟩
  | succ n ih =>
    obtain ⟨r₁, hr₁, h1, s, hs, h2⟩ := ih
    obtain ⟨b, hb⟩ := hΩ
    obtain ⟨r₂, hr₂, h3, x, -, h4⟩ := h.ext r₁ hr₁ s (hle.trans _ hr₁ _ hr _ hp h1 hrp)
      List.nil_prefix h2 b hb 0
    exact ⟨r₂, hr₂, hle.trans _ hr₂ _ hr₁ _ hr h3 h1, s ++ [x], by simp [hs], h4⟩

/-- **Joining.** Suppose that the tree of a positive table `T` in the submodel meets the line above
`w₀`, that `S` is another positive table in the submodel, and that `D` is a dense set. Then there
are a condition `r` in `D` and nodes `w` and `s` such that the tree of the join of the tables above
these nodes meets the line below `r`. -/
theorem join (h : ArithModel V θ N) (hF : Fast C Ω ℓ (reals N)) (hs : ℓ.Steep C)
    (hΩ : ∃ b, b ∈ Ω) (hle : Preord R le) (hRN : R ∈ N) (hlN : le ∈ N) (hTN : T ∈ N)
    (hSN : S ∈ N) (hDN : D ∈ N) (hRP : R ⊆ P) (hp : p ∈ R) (hpN : p ∈ N)
    (hT : PosTable C Ω R le T p w₀) (hm : Meets C ℓ (treeAt R le T p) w₀)
    (hS : PosTable C Ω R le S p [])
    (hS0 : ∀ r ∈ R, ZFSet.pair r p ∈ le →
      ∃ r' ∈ R, ZFSet.pair r' r ∈ le ∧ ZFSet.pair r' (nd []) ∈ S)
    (hD : ∀ r ∈ R, ZFSet.pair r p ∈ le → ∃ r' ∈ R, r' ∈ D ∧ ZFSet.pair r' r ∈ le) (l : ℕ) :
    ∃ r ∈ N, r ∈ R ∧ r ∈ D ∧ ZFSet.pair r p ∈ le ∧ ∃ w s : Node, w₀ <+: w ∧ l ≤ w.length ∧
      On C ℓ w₀.length w ∧ s.length = w.length ∧ ZFSet.pair r (nd w) ∈ T ∧
      ZFSet.pair r (nd s) ∈ S ∧ Meets C ℓ (treeAt R le (joined P le T S r w s) r) w := by
  have hne := h.nonempty
  have hω := h.omega
  have h𝒩 := h.arithClosed
  have hX := prod_mem_submodel h.model hRN hω
  have hY := prod_mem_submodel h.model hω hX
  -- For every node choose a condition and a node of the other table.
  obtain ⟨L, hL, hLd⟩ := h.exists_rel (E := fun a b _ _ _ ↦ b.length = a.length) (by arith h𝒩)
  let Q (w : ZFSet.{u}) (z : ZFSet.{u}) := ∃ r ∈ R, ∃ s ∈ ZFSet.omega.{u}, z = ZFSet.pair r s ∧
    r ∈ D ∧ ZFSet.pair r p ∈ le ∧ L w s s s s ∧ ZFSet.pair r w ∈ T ∧ ZFSet.pair r s ∈ S
  have hB := sep_mem_model h.model hY (R := fun y ↦ ∃ w ∈ ZFSet.omega.{u},
    ∃ z ∈ ZFSet.prod R ZFSet.omega, y = ZFSet.pair w z ∧ Q w z) (by
      unfold Q
      bdef hne [hLd _ _ _ _ _ (.var hne 3) (.var hne 0) (.var hne 0) (.var hne 0) (.var hne 0)])
  obtain ⟨f, hf, hfB, hfd, hff⟩ := exists_uniformization h.model hω hX hB
  have hfQ {w : Node} {r : ZFSet.{u}} {s : Node}
      (hz : ZFSet.pair (nd w) (ZFSet.pair r (nd s)) ∈ f) : r ∈ R ∧ r ∈ D ∧ ZFSet.pair r p ∈ le ∧
        s.length = w.length ∧ ZFSet.pair r (nd w) ∈ T ∧ ZFSet.pair r (nd s) ∈ S := by
    obtain ⟨-, w', -, z, -, he, r', hr', s', -, hz', h1, h2, h3, h4, h5⟩ :=
      ZFSet.mem_sep.mp (hfB _ hz)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hz'
    exact ⟨hr', h1, h2, (hL ..).mp h3, h4, h5⟩
  have hex (w : Node) (hw : w ∈ treeAt R le T p) : ∃ r s,
      ZFSet.pair (nd w) (ZFSet.pair r (nd s)) ∈ f := by
    obtain ⟨r, hr, hrp, hrT⟩ := hw
    obtain ⟨r₀, hr₀, h0, h0S⟩ := hS0 r hr hrp
    obtain ⟨r₁, hr₁, h1, s, hsl, h2⟩ := hS.exists_length hle hp hΩ hr₀
      (hle.trans _ hr₀ _ hr _ hp h0 hrp) h0S w.length
    replace h1 := hle.trans _ hr₁ _ hr₀ _ hr h1 h0
    have hr₁p := hle.trans _ hr₁ _ hr _ hp h1 hrp
    obtain ⟨r₂, hr₂, hD₂, h3⟩ := hD r₁ hr₁ hr₁p
    have hz : ZFSet.pair r₂ (nd s) ∈ ZFSet.prod R ZFSet.omega :=
      ZFSet.pair_mem_prod.mpr ⟨hr₂, nd_mem_omega s⟩
    obtain ⟨y, hy, hyf⟩ := hfd _ (nd_mem_omega w) _ hz (ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨nd_mem_omega w, hz⟩, _, nd_mem_omega w, _, hz, rfl, r₂, hr₂, _,
        nd_mem_omega s, rfl, hD₂, hle.trans _ hr₂ _ hr₁ _ hp h3 hr₁p, (hL ..).mpr hsl,
        hT.down r hr r₂ hr₂ w hrp (hle.trans _ hr₂ _ hr₁ _ hr h3 h1) hrT,
        hS.down r₁ hr₁ r₂ hr₂ s hr₁p h3 h2⟩)
    obtain ⟨r', -, k, hk, rfl⟩ := ZFSet.mem_prod.mp hy
    obtain ⟨s', hs'⟩ := exists_node.mp ⟨k, hk, rfl⟩
    exact ⟨r', s', hs' ▸ hyf⟩
  have huniq {w : Node} {r r' : ZFSet.{u}} {s s' : Node}
      (h1 : ZFSet.pair (nd w) (ZFSet.pair r (nd s)) ∈ f)
      (h2 : ZFSet.pair (nd w) (ZFSet.pair r' (nd s')) ∈ f) : r = r' ∧ s = s' := by
    have := hff _ (nd_mem_omega w) _ (ZFSet.pair_mem_prod.mpr ⟨(hfQ h1).1, nd_mem_omega s⟩) _
      (ZFSet.pair_mem_prod.mpr ⟨(hfQ h2).1, nd_mem_omega s'⟩) h1 h2
    exact ⟨(ZFSet.pair_inj.mp this).1, nd_injective (ZFSet.pair_inj.mp this).2⟩
  -- The trees of the joins form an arithmetical family.
  let J (w : Node) : Set Node := {u | ∃ r s, ZFSet.pair (nd w) (ZFSet.pair r (nd s)) ∈ f ∧
    u ∈ treeAt R le (joined P le T S r w s) r}
  have hJ {w : Node} {r : ZFSet.{u}} {s : Node}
      (h1 : ZFSet.pair (nd w) (ZFSet.pair r (nd s)) ∈ f) :
      J w = treeAt R le (joined P le T S r w s) r := by
    ext u
    refine ⟨fun ⟨r', s', h2, hu⟩ ↦ ?_, fun hu ↦ ⟨r, s, h1, hu⟩⟩
    obtain ⟨rfl, rfl⟩ := huniq h1 h2
    exact hu
  have hJa : Ar (reals N) (fun q : Node × Node ↦ q.2 ∈ J q.1) := by
    obtain ⟨M, hM, hMd⟩ := h.exists_rel (ar_mixed h𝒩)
    have h1 : Ar (reals N) (fun q : Node × Node ↦ q.2 ∈ J q.1) ↔
        Ar (reals N) (fun x : Node ↦ ∃ a b, encode x = encode (a, b) ∧ b ∈ J a) := by
      unfold Ar
      refine iff_of_eq (congrArg (· ∈ reals N) (Set.ext fun n ↦ ?_))
      obtain ⟨x, rfl⟩ := exists_encode n
      simp only [Set.mem_ofPred_eq, encodek, Option.some.injEq, exists_eq_left']
      constructor
      · rintro ⟨q, hq, hJq⟩
        refine ⟨q.1, q.2, ?_, hJq⟩
        have := Denumerable.decode_eq_ofNat (Node × Node) (encode x)
        rw [show (decode (encode x) : Option (Node × Node)) = some q from hq] at this
        rw [Option.some.inj this]
        exact (Denumerable.encode_ofNat _).symm
      · rintro ⟨a, b, hx, hJq⟩
        exact ⟨(a, b), by rw [hx]; exact encodek _, hJq⟩
    rw [h1]
    obtain ⟨K, hK, hKd⟩ := h.exists_rel (E := fun x a b _ _ ↦ encode x = encode (a, b))
      (by arith h𝒩)
    refine h.ar (R := fun x ↦ ∃ w ∈ ZFSet.omega.{u}, ∃ u ∈ ZFSet.omega.{u}, K x w u u u ∧
      ∃ r ∈ R, ∃ s ∈ ZFSet.omega.{u}, ZFSet.pair w (ZFSet.pair r s) ∈ f ∧ ∃ r' ∈ R,
        ZFSet.pair r' r ∈ le ∧ ∃ v ∈ ZFSet.omega.{u}, ∃ v' ∈ ZFSet.omega.{u}, M u w s v v' ∧
          ZFSet.pair r' v ∈ T ∧ ZFSet.pair r' v' ∈ S) ?_ fun x ↦ ?_
    · bdef hne [hKd _ _ _ _ _ (.var hne 2) (.var hne 1) (.var hne 0) (.var hne 0) (.var hne 0),
        hMd _ _ _ _ _ (.var hne 5) (.var hne 6) (.var hne 3) (.var hne 1) (.var hne 0)]
    · simp only [exists_node, hK, hM]
      refine exists_congr fun w ↦ exists_congr fun u ↦ and_congr_right fun _ ↦ ?_
      constructor
      · rintro ⟨r, hr, s, hfr, r', hr', h1, v, v', h2, h3, h4⟩
        exact ⟨r, s, hfr, r', hr', h1, mem_joined.mpr ⟨hRP hr', h1, v, v', h2, h3, h4⟩⟩
      · rintro ⟨r, s, hfr, r', hr', h1, h2⟩
        obtain ⟨-, -, v, v', h2, h3, h4⟩ := mem_joined.mp h2
        exact ⟨r, (hfQ hfr).1, s, hfr, r', hr', h1, v, v', h2, h3, h4⟩
  have hTa : Ar (reals N) (· ∈ treeAt R le T p) :=
    h.ar (R := fun x ↦ ∃ r ∈ R, ZFSet.pair r p ∈ le ∧ ZFSet.pair r x ∈ T) (by bdef hne)
      fun _ ↦ Iff.rfl
  obtain ⟨w, hw, h0w, hlw, hon, hmw⟩ := switch (D := J) h𝒩 hF hs hTa
    (fun w x hw ⟨r, hr, hrp, hrT⟩ ↦ ⟨r, hr, hrp, hT.closed r hr w x hrp hw hrT⟩) hm hJa
    (fun w hw h0 ↦ by
      obtain ⟨r, s, hrs⟩ := hex w hw
      obtain ⟨h1, -, h2, h3, h4, h5⟩ := hfQ hrs
      rw [hJ hrs]
      exact (posTable_joined hT hS hle hRP hp h1 h2 h0 List.nil_prefix).positive hle h1
        ⟨r, h1, hle.refl r h1, mem_joined.mpr ⟨hRP h1, hle.refl r h1, w, s, .root h3, h4, h5⟩⟩) l
  obtain ⟨r, s, hrs⟩ := hex w hw
  obtain ⟨h1, h2, h3, h4, h5, h6⟩ := hfQ hrs
  -- The chosen condition belongs to the submodel.
  have hwN : nd w ∈ N := h.nat _
  obtain ⟨z, hzN, hz⟩ := h.model.pick (sep_mem_model h.model hX (R := fun z ↦
    ZFSet.pair (nd w) z ∈ f) (by bdef hne)) ⟨_, ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨h1, nd_mem_omega s⟩, hrs⟩⟩
  obtain ⟨hz, hzf⟩ := ZFSet.mem_sep.mp hz
  have hzr := hff _ (nd_mem_omega w) _ hz _
    (ZFSet.pair_mem_prod.mpr ⟨h1, nd_mem_omega s⟩) hzf hrs
  exact ⟨r, (elemSubmodel_pair_proj_mem h.model.mem h.model.regular h.model.elem.2.2
    (hzr ▸ hzN)).1, h1, h2, h3, w, s, h0w, hlw, hon, h4, h5, h6, hJ hrs ▸ hmw⟩

end TopologyByExample.Forcing.PartitionTight
