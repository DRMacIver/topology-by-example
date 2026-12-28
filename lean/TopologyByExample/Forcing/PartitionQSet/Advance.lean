/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionQSet.Walk
public import TopologyByExample.Forcing.PartitionTight.Switch

/-!
# Entering a tree of walks

From a tree which meets a line we can pass to a tree of walks which meets the line above its root.
The root of the new tree extends a node of the old tree, up to its last label. The first state of
the new tree is chosen after this last label, and is bounded by it.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PartitionQSet

open PartitionTight Encodable

variable {C Ω : ZFSet.{u}} {ℓ : Line.{u}} {𝒩 : Set (Set ℕ)} {O : Set Node} {w₀ w u : Node}
  {Q : Sys} {dec : ℕ → ℕ → St → Node → Prop} {ent : Node → St → ℕ → Prop}

/-- The relations of a system are arithmetical. -/
structure Sys.Arith (𝒩 : Set (Set ℕ)) (Q : Sys) : Prop where
  /-- The extension relation is arithmetical. -/
  le : Ar 𝒩 fun p : ℕ × ℕ ↦ Q.le p.1 p.2
  /-- The domains are arithmetical. -/
  dom : Ar 𝒩 fun p : ℕ × ℕ ↦ Q.dom p.1 p.2
  /-- The set of numbers is arithmetical. -/
  row : Ar 𝒩 Q.row

section Substitution

variable {α : Type*} [Primcodable α]

/-- Substitution into a relation between two arguments. -/
theorem ar_comp₂ {β γ : Type*} [Primcodable β] [Primcodable γ] (h𝒩 : ArithClosed 𝒩)
    {R : β → γ → Prop} (h : Ar 𝒩 fun p : β × γ ↦ R p.1 p.2) {f : α → β} {g : α → γ}
    (hf : Primrec f) (hg : Primrec g) : Ar 𝒩 fun a ↦ R (f a) (g a) :=
  h.comp h𝒩 (f := fun a ↦ (f a, g a)) (Primrec.pair hf hg)

private theorem primrec_snoc {f : α → Node} {g : α → ℕ}
    (hf : Primrec f) (hg : Primrec g) : Primrec fun a ↦ f a ++ [g a] :=
  Primrec.list_append.comp hf (Primrec.list_cons.comp hg (.const []))

/-- The relations for the last clause of a move are arithmetical in all parameters. -/
def ArDec (𝒩 : Set (Set ℕ)) (dec : ℕ → ℕ → St → Node → Prop) : Prop :=
  Ar 𝒩 fun p : ((ℕ × ℕ) × St) × Node ↦ dec p.1.1.1 p.1.1.2 p.1.2 p.2

private theorem ArDec.comp (h𝒩 : ArithClosed 𝒩) (h : ArDec 𝒩 dec) {n c : α → ℕ} {s : α → St}
    {u : α → Node} (hn : Primrec n) (hc : Primrec c) (hs : Primrec s) (hu : Primrec u) :
    Ar 𝒩 fun a ↦ dec (n a) (c a) (s a) (u a) :=
  Ar.comp h𝒩 h (f := fun a ↦ (((n a, c a), s a), u a))
    (Primrec.pair (Primrec.pair (Primrec.pair hn hc) hs) hu)

private theorem ar_free (h𝒩 : ArithClosed 𝒩) (hQ : Q.Arith 𝒩) {s : α → St} (hs : Primrec s) :
    Ar 𝒩 fun a ↦ ∀ k : ℕ, k ∈ (s a).2 → ¬ Q.dom (s a).1 k := by
  have h1 : Primrec fun p : α × ℕ ↦ s p.1 := hs.comp .fst
  exact .all h𝒩 (.imp h𝒩 (.listMem h𝒩 .snd (Primrec.snd.comp h1))
    (.not h𝒩 (ar_comp₂ h𝒩 hQ.dom (Primrec.fst.comp h1) .snd)))

private theorem ar_bound (h𝒩 : ArithClosed 𝒩) (hQ : Q.Arith 𝒩) {s : α → St} {x : α → ℕ}
    (hs : Primrec s) (hx : Primrec x) :
    Ar 𝒩 fun a ↦ ∀ k : ℕ, Q.dom (s a).1 k → Q.row k → k ≤ x a := by
  have h1 : Primrec fun p : α × ℕ ↦ s p.1 := hs.comp .fst
  have h2 : Primrec fun p : α × ℕ ↦ x p.1 := hx.comp .fst
  have h3 : Ar 𝒩 fun p : α × ℕ ↦ Q.row p.2 := hQ.row.comp h𝒩 .snd
  exact .all h𝒩 (.imp h𝒩 (ar_comp₂ h𝒩 hQ.dom (Primrec.fst.comp h1) .snd)
    (.imp h𝒩 h3 (.le h𝒩 .snd h2)))

private theorem ar_move (h𝒩 : ArithClosed 𝒩) (hQ : Q.Arith 𝒩) (hd : ArDec 𝒩 dec)
    {n c x : α → ℕ} {s : α → St} {u : α → Node} (hn : Primrec n) (hc : Primrec c)
    (hs : Primrec s) (hx : Primrec x) (hu : Primrec u) :
    Ar 𝒩 fun a ↦ Move Q (dec (n a) (c a)) (s a) (x a) (u a) := by
  have hy : Primrec fun a ↦ st (x a) := primrec_st.comp hx
  have hm : Primrec fun a ↦ mark (x a) := primrec_mark.comp hx
  have h1 := ar_comp₂ h𝒩 hQ.le (Primrec.fst.comp hy) (Primrec.fst.comp hs)
  have h2 := Ar.listSubset h𝒩 (Primrec.snd.comp hs) (Primrec.snd.comp hy)
  have h3 := ar_free h𝒩 hQ hy
  have h7 : Ar 𝒩 fun a ↦ Q.row (mark (x a)) := hQ.row.comp h𝒩 hm
  have h4 := Ar.or h𝒩 (.listMem h𝒩 hm (Primrec.snd.comp hy)) (.or h𝒩
    (ar_comp₂ h𝒩 hQ.dom (Primrec.fst.comp hs) hm) (.not h𝒩 h7))
  have h5 := ar_bound h𝒩 hQ hy hx
  have h6 := hd.comp h𝒩 hn hc hy hu
  exact Ar.of_iff (.and h𝒩 h1 (.and h𝒩 h2 (.and h𝒩 h3 (.and h𝒩 h4 (.and h𝒩 h5 h6))))) fun p ↦
    ⟨fun ⟨a, b, c, d, e, f⟩ ↦ ⟨a, b, c, d, e, f⟩, fun ⟨a, b, c, d, e, f⟩ ↦ ⟨a, b, c, d, e, f⟩⟩

/-- Trees of walks are arithmetical in all their parameters. -/
theorem ar_walk (h𝒩 : ArithClosed 𝒩) (hQ : Q.Arith 𝒩) (hd : ArDec 𝒩 dec)
    {n c : α → ℕ} {s : α → St} {w u : α → Node} (hn : Primrec n) (hc : Primrec c)
    (hs : Primrec s) (hw : Primrec w) (hu : Primrec u) :
    Ar 𝒩 fun a ↦ u a ∈ walk Q (dec (n a) (c a)) (s a) (w a) := by
  have h0 : Primrec fun q : (α × Node) × ℕ ↦ q.1.1 := Primrec.fst.comp .fst
  have h1 : Primrec fun q : (α × Node) × ℕ ↦ q.1.2 := Primrec.snd.comp .fst
  have h2 := primrec_snoc h1 (Primrec.snd (α := α × Node) (β := ℕ))
  have h3 : Primrec fun q : (α × Node) × ℕ ↦ cur (s q.1.1) (w q.1.1).length q.1.2 :=
    primrec_cur.comp (Primrec.pair (Primrec.pair (hs.comp h0) (Primrec.list_length.comp
      (hw.comp h0))) h1)
  have h4 := ar_move h𝒩 hQ hd (hn.comp h0) (hc.comp h0) h3 .snd h2
  exact .and h𝒩 (.listPrefix h𝒩 hw hu) (.all h𝒩 (.all h𝒩 (.imp h𝒩 (.listPrefix h𝒩
    (hw.comp h0) h1) (.imp h𝒩 (.listPrefix h𝒩 h2 (hu.comp h0)) h4))))

end Substitution

/-- The label `y` after `w` enters a tree of walks: it contains a label `x` with which the node `w`
stays in the tree `O`, and records a state which may be entered from there. -/
structure Entry (O : Set Node) (Q : Sys) (ent : Node → St → ℕ → Prop) (w : Node) (x y : ℕ) :
    Prop where
  /-- The node with the label `x` belongs to the tree. -/
  mem : w ++ [x] ∈ O
  /-- The label `y` contains the label `x`. -/
  part : Part x y
  /-- The state recorded by `y` may be entered. -/
  ent : ent (w ++ [x]) (st y) y
  /-- The part of the domain in the set of numbers is bounded by `y`. -/
  bound : ∀ k, Q.dom (st y).1 k → Q.row k → k ≤ y

/-- The tree of all walks entered from the node `w`. -/
private def after (O : Set Node) (Q : Sys) (dec : ℕ → ℕ → St → Node → Prop)
    (ent : Node → St → ℕ → Prop) (w : Node) : Set Node :=
  {u | w <+: u ∧ ∀ y, w ++ [y] <+: u → (∃ x, Entry O Q ent w x y) ∧
    u ∈ walk Q (dec (w.length + 1) y) (st y) (w ++ [y])}

private theorem ar_after (h𝒩 : ArithClosed 𝒩) (hO : Ar 𝒩 (· ∈ O)) (hQ : Q.Arith 𝒩)
    (hd : ArDec 𝒩 dec) (he : Ar 𝒩 fun p : (Node × St) × ℕ ↦ ent p.1.1 p.1.2 p.2) :
    Ar 𝒩 fun p : Node × Node ↦ p.2 ∈ after O Q dec ent p.1 := by
  have h1 : Ar 𝒩 fun p : ((Node × Node) × ℕ) × ℕ ↦ Entry O Q ent p.1.1.1 p.2 p.1.2 := by
    have hw : Primrec fun p : ((Node × Node) × ℕ) × ℕ ↦ p.1.1.1 ++ [p.2] :=
      primrec_snoc (Primrec.fst.comp (Primrec.fst.comp .fst)) .snd
    have hy : Primrec fun p : ((Node × Node) × ℕ) × ℕ ↦ p.1.2 := Primrec.snd.comp .fst
    have hs := primrec_st.comp hy
    have a1 : Ar 𝒩 fun p : ((Node × Node) × ℕ) × ℕ ↦ p.1.1.1 ++ [p.2] ∈ O := hO.comp h𝒩 hw
    have a2 : Ar 𝒩 fun p : ((Node × Node) × ℕ) × ℕ ↦ Part p.2 p.1.2 :=
      ar_comp₂ h𝒩 (ar_part h𝒩) .snd hy
    have a3 : Ar 𝒩 fun p : ((Node × Node) × ℕ) × ℕ ↦
        ent (p.1.1.1 ++ [p.2]) (st p.1.2) p.1.2 :=
      Ar.comp h𝒩 he (f := fun p : ((Node × Node) × ℕ) × ℕ ↦
        ((p.1.1.1 ++ [p.2], st p.1.2), p.1.2)) (Primrec.pair (Primrec.pair hw hs) hy)
    have a4 := ar_bound h𝒩 hQ hs hy
    exact Ar.of_iff (.and h𝒩 a1 (.and h𝒩 a2 (.and h𝒩 a3 a4))) fun p ↦
      ⟨fun ⟨a, b, c, d⟩ ↦ ⟨a, b, c, d⟩, fun ⟨a, b, c, d⟩ ↦ ⟨a, b, c, d⟩⟩
  have hv : Primrec fun p : (Node × Node) × ℕ ↦ p.1.1 := Primrec.fst.comp .fst
  have hu : Primrec fun p : (Node × Node) × ℕ ↦ p.1.2 := Primrec.snd.comp .fst
  have hw := primrec_snoc hv .snd
  have h2 := ar_walk h𝒩 hQ hd (Primrec.succ.comp (Primrec.list_length.comp hv)) .snd
    (primrec_st.comp (Primrec.snd (α := Node × Node) (β := ℕ))) hw hu
  exact .and h𝒩 (.listPrefix h𝒩 .fst .snd) (.all h𝒩 (.imp h𝒩 (.listPrefix h𝒩 hw hu)
    (.and h𝒩 (.ex h𝒩 h1) h2)))

private theorem snoc_inj {x y : ℕ} (h : w ++ [x] <+: u) (h' : w ++ [y] <+: u) : x = y := by
  have := List.prefix_of_prefix_length_le h h' (by simp)
  simpa using (List.append_inj' (this.eq_of_length (by simp)) rfl).2

private theorem exists_snoc (h : w <+: u) (hl : w.length < u.length) : ∃ y, w ++ [y] <+: u := by
  obtain ⟨t, rfl⟩ := h
  cases t with
  | nil => simp at hl
  | cons y t => exact ⟨y, t, by simp⟩

private theorem positive_after (h00 : w₀ <+: w)
    (hrich : ∀ n c, w₀.length ≤ n → Rich C Ω Q (dec n c) n)
    (hmono : ∀ w s K K', K ≤ K' → ent w s K → ent w s K')
    (hdec : ∀ w x y s, w₀ <+: w → Part x y → ent (w ++ [x]) s y →
      dec (w.length + 1) y s (w ++ [y]) ∧ ∀ k ∈ s.2, ¬ Q.dom s.1 k)
    (hex : ∀ b ∈ Ω, ∀ m, ∃ x, Good C b m x ∧ w ++ [x] ∈ O ∧ ∃ s K, ent (w ++ [x]) s K) :
    Positive C Ω (after O Q dec ent w) w := by
  refine ⟨⟨List.prefix_rfl, fun y h ↦ ?_⟩, fun u x h0 hu ↦ ⟨h0, fun y hy ↦ ?_⟩,
    fun u hu h0 b hb m ↦ ?_⟩
  · have := h.length_le
    simp at this
  · obtain ⟨h1, h2⟩ := hu.2 y (hy.trans (List.prefix_append _ _))
    exact ⟨h1, walk_prefix h2 (List.prefix_append _ _) hy⟩
  rcases Nat.lt_or_ge w.length u.length with hl | hl
  · obtain ⟨y, hy⟩ := exists_snoc h0 hl
    obtain ⟨⟨x, h1⟩, h2⟩ := hu.2 y hy
    obtain ⟨h3, h4⟩ := hdec w x y (st y) h00 h1.part h1.ent
    have h6 := (hrich (w.length + 1) y (h00.length_le.trans (by omega))).positive (by simp) h3 h4
    obtain ⟨z, hz, h5⟩ := h6.ext u h2 hy b hb m
    refine ⟨z, hz, h0.trans (List.prefix_append _ _), fun y' hy' ↦ ?_⟩
    obtain rfl := snoc_inj hy' (hy.trans (List.prefix_append _ _))
    exact ⟨⟨x, h1⟩, h5⟩
  · obtain rfl := h0.eq_of_length_le hl
    obtain ⟨x, hx, h1, s, K, h2⟩ := hex b hb m
    obtain ⟨K', hK'⟩ := (hrich _ 0 le_rfl).bound s.1
    obtain ⟨y, hy, hxy, hKy, rfl⟩ := exists_record C b hx s (max K K')
    refine ⟨y, hy, List.prefix_append _ _, fun y' hy' ↦ ?_⟩
    obtain rfl := snoc_inj hy' List.prefix_rfl
    exact ⟨⟨x, h1, hxy, hmono _ _ _ _ (le_of_max_le_left hKy) h2,
      fun k hk hr ↦ (hK' k hk hr).trans (le_of_max_le_right hKy)⟩, walk_root⟩

/-- One of finitely many numbers has arbitrarily strong properties. -/
theorem exists_le_forall {P : ℕ → ℕ → Prop} {B : ℕ} (hP : ∀ l l' x, l ≤ l' → P l' x → P l x)
    (h : ∀ l, ∃ x ≤ B, P l x) : ∃ x ≤ B, ∀ l, P l x := by
  by_contra! hn
  choose! f hf using hn
  obtain ⟨x, hx, h1⟩ := h ((Finset.range (B + 1)).sup f)
  exact hf x hx (hP _ _ x (Finset.le_sup (Finset.mem_range.mpr (by omega))) h1)

/-- **Entering a tree of walks.** Suppose that a tree `O` meets the line, that every extension of a
node of `O` by one label can be chosen such that some state may be entered from it, and that the
states can be extended. Then a tree of walks entered from `O` meets the line above its root. -/
theorem advance (h𝒩 : ArithClosed 𝒩) (hF : Fast C Ω ℓ 𝒩) (hs : ℓ.Steep C) (hO : Ar 𝒩 (· ∈ O))
    (hOc : ∀ w x, w₀ <+: w → w ++ [x] ∈ O → w ∈ O) (hm : Meets C ℓ O w₀) (hQ : Q.Arith 𝒩)
    (hd : ArDec 𝒩 dec) (he : Ar 𝒩 fun p : (Node × St) × ℕ ↦ ent p.1.1 p.1.2 p.2)
    (hrich : ∀ n c, w₀.length ≤ n → Rich C Ω Q (dec n c) n)
    (hmono : ∀ w s K K', K ≤ K' → ent w s K → ent w s K')
    (hdec : ∀ w x y s, w₀ <+: w → Part x y → ent (w ++ [x]) s y →
      dec (w.length + 1) y s (w ++ [y]) ∧ ∀ k ∈ s.2, ¬ Q.dom s.1 k)
    (hex : ∀ w ∈ O, w₀ <+: w → ∀ b ∈ Ω, ∀ m, ∃ x, Good C b m x ∧ w ++ [x] ∈ O ∧
      ∃ s K, ent (w ++ [x]) s K) (l : ℕ) :
    ∃ w x y, w₀ <+: w ∧ l ≤ w.length ∧ On C ℓ w₀.length (w ++ [y]) ∧ Entry O Q ent w x y ∧
      Meets C ℓ (walk Q (dec (w.length + 1) y) (st y) (w ++ [y])) (w ++ [y]) := by
  obtain ⟨w, hw, h0, hl, hon, hmw⟩ := switch h𝒩 hF hs hO hOc hm
    (ar_after h𝒩 hO hQ hd he) (fun w hw h0 ↦ positive_after h0 hrich hmono hdec (hex w hw h0)) l
  obtain ⟨y, -, hy⟩ := exists_le_forall (B := ℓ.bd w.length) (P := fun l y ↦
    ∃ u ∈ after O Q dec ent w, w ++ [y] <+: u ∧ l ≤ u.length ∧ On C ℓ w.length u)
    (fun l l' x h ⟨u, h1, h2, h3, h4⟩ ↦ ⟨u, h1, h2, h.trans h3, h4⟩) fun l ↦ by
      obtain ⟨u, hu, h1, h2, h3⟩ := hmw (max l (w.length + 1))
      obtain ⟨y, hy⟩ := exists_snoc h1 (by omega)
      refine ⟨y, (h3 w.length y le_rfl ?_).2, u, hu, hy, by omega, h3⟩
      obtain ⟨t, rfl⟩ := hy
      simp
  obtain ⟨u, hu, h1, -, h2⟩ := hy 0
  obtain ⟨⟨x, hx⟩, -⟩ := hu.2 y h1
  refine ⟨w, x, y, h0, hl, fun j z hj hz ↦ ?_, hx, fun l ↦ ?_⟩
  · rcases Nat.lt_or_ge j w.length with h | h
    · exact hon j z hj (by rwa [List.getElem?_append_left h] at hz)
    · exact h2.prefix h1 j z h hz
  · obtain ⟨u, hu, h1, h2, h3⟩ := hy l
    exact ⟨u, (hu.2 y h1).2, h1, h2, h3.mono (by simp)⟩

end TopologyByExample.Forcing.PartitionQSet
