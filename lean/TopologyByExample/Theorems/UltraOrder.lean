/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UltrametricPairs
import all TopologyByExample.Theorems.UltrametricPairs
import Mathlib.Order.Sum.Order
import Mathlib.Order.Prod.Lex.Basic
import Mathlib.Order.SuccPred.Fin

/-!
# Ordering an ultrametrizable space

Refine a nested ball partition while preserving two marked endpoints of
each piece. Discrete orders on the children allow cuts at the endpoints
of neighbouring pieces, making every piece open in the lexicographic
order even if the original metric is incomplete.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter

universe u

namespace TopologyByExample.UltraOrder

private def Near (A : Type*) [LinearOrder A] :=
  (∀ a b : A, a < b → ∃ p, p < b ∧ ∀ x, x < b → x ≤ p) ∧
  (∀ a b : A, a < b → ∃ p, a < p ∧ ∀ x, a < x → p ≤ x)

private theorem near_discrete (A : Type*) [LinearOrder A] [PredOrder A] [SuccOrder A] : Near A :=
  ⟨fun _ b h ↦ ⟨Order.pred b, Order.pred_lt_of_not_isMin h.not_isMin,
    fun _ ↦ Order.le_pred_of_lt⟩, fun a _ h ↦ ⟨Order.succ a,
    Order.lt_succ_of_not_isMax h.not_isMax, fun _ ↦ Order.succ_le_of_lt⟩⟩

open Sum Sum.Lex in
private theorem near_sum {A B : Type*} [LinearOrder A] [LinearOrder B]
    [NoMaxOrder A] [NoMinOrder B] (ha : Near A) (hb : Near B) : Near (A ⊕ₗ B) := by
  constructor
  · rintro a (b | b) h
    · obtain ⟨c, hc⟩ : ∃ c, c < b := by
        rcases a with a | a
        · exact ⟨a, inl_lt_inl_iff.mp h⟩
        exact (not_inr_lt_inl h).elim
      obtain ⟨p, hp, he⟩ := ha.1 _ _ hc
      refine ⟨toLex (inl p), inl_lt_inl_iff.mpr hp, ?_⟩
      rintro (x | x) hx
      · exact inl_le_inl_iff.mpr (he x (inl_lt_inl_iff.mp hx))
      exact (not_inr_lt_inl hx).elim
    obtain ⟨_, hc⟩ := exists_lt b
    obtain ⟨p, hp, he⟩ := hb.1 _ _ hc
    refine ⟨toLex (inr p), inr_lt_inr_iff.mpr hp, ?_⟩
    rintro (x | x) hx
    · exact inl_le_inr _ _
    exact inr_le_inr_iff.mpr (he x (inr_lt_inr_iff.mp hx))
  rintro (a | a) b h
  · obtain ⟨_, hc⟩ := exists_gt a
    obtain ⟨p, hp, he⟩ := ha.2 _ _ hc
    refine ⟨toLex (inl p), inl_lt_inl_iff.mpr hp, ?_⟩
    rintro (x | x) hx
    · exact inl_le_inl_iff.mpr (he x (inl_lt_inl_iff.mp hx))
    exact inl_le_inr _ _
  obtain ⟨c, hc⟩ : ∃ c, a < c := by
    rcases b with b | b
    · exact (not_inr_lt_inl h).elim
    exact ⟨b, inr_lt_inr_iff.mp h⟩
  obtain ⟨p, hp, he⟩ := hb.2 _ _ hc
  refine ⟨toLex (inr p), inr_lt_inr_iff.mpr hp, ?_⟩
  rintro (x | x) hx
  · exact (not_inr_lt_inl hx).elim
  exact inr_le_inr_iff.mpr (he x (inr_lt_inr_iff.mp hx))

private theorem near_int (A : Type*) [LinearOrder A] : Near (A ×ₗ ℤ) := by
  constructor
  · intro _ b _
    refine ⟨toLex ((ofLex b).1, (ofLex b).2 - 1),
      Prod.Lex.lt_iff.mpr (Or.inr ⟨rfl, sub_one_lt _⟩), fun x h ↦ ?_⟩
    rcases Prod.Lex.lt_iff.mp h with hl | ⟨he, hl⟩
    · exact Prod.Lex.le_iff.mpr (Or.inl hl)
    exact Prod.Lex.le_iff.mpr (Or.inr ⟨he, Int.le_sub_one_of_lt hl⟩)
  intro a _ _
  refine ⟨toLex ((ofLex a).1, (ofLex a).2 + 1),
    Prod.Lex.lt_iff.mpr (Or.inr ⟨rfl, lt_add_one _⟩), fun x h ↦ ?_⟩
  rcases Prod.Lex.lt_iff.mp h with hl | ⟨he, hl⟩
  · exact Prod.Lex.le_iff.mpr (Or.inl hl)
  exact Prod.Lex.le_iff.mpr (Or.inr ⟨he, Int.add_one_le_of_lt hl⟩)

private def Arranged {A : Type*} (l r : A) : Prop :=
  ∃ _ : LinearOrder A, Near A ∧ (∀ x, l ≤ x) ∧ (∀ x, x ≤ r)

private theorem transport {A B : Type*} [LinearOrder B] [BoundedOrder B] (e : A ≃ B)
    (hn : Near B) (l r : A) (h : l = r → Subsingleton A) : Arranged l r := by
  classical
  let f := e.trans (Equiv.swap (e l) ⊥)
  have fl : f l = ⊥ := Equiv.swap_apply_left _ _
  let g := f.trans (Equiv.swap (f r) ⊤)
  have gr : g r = ⊤ := Equiv.swap_apply_left _ _
  have gl : g l = ⊥ := by
    by_cases he : l = r
    · have := h he
      exact f.symm.injective.subsingleton.elim _ _
    have hn : f l ≠ f r := fun htt ↦ he (f.injective htt)
    change Equiv.swap (f r) ⊤ (f l) = ⊥
    rw [Equiv.swap_apply_of_ne_of_ne hn (fun ht ↦ hn (le_antisymm
      (fl.trans_le bot_le) (le_top.trans_eq ht.symm))), fl]
  let o := LinearOrder.lift' g g.injective
  refine ⟨o, ⟨?_, ?_⟩, fun x ↦ gl.trans_le bot_le,
    fun x ↦ show g x ≤ g r from le_top.trans_eq gr.symm⟩
  · intro a b h
    obtain ⟨p, hp, hs⟩ := hn.1 (g a) (g b) h
    obtain ⟨c, rfl⟩ := g.surjective p
    exact ⟨c, hp, fun x ↦ hs (g x)⟩
  intro a b h
  obtain ⟨p, hp, hs⟩ := hn.2 (g a) (g b) h
  obtain ⟨c, rfl⟩ := g.surjective p
  exact ⟨c, hp, fun x ↦ hs (g x)⟩

open Cardinal in
private theorem arrange {A : Type*} (l r : A) (h : l = r → Subsingleton A) : Arranged l r := by
  classical
  cases finite_or_infinite A with
  | inl hf =>
    let := Fintype.ofFinite A
    have : Nonempty A := ⟨l⟩
    have : NeZero (Fintype.card A) := ⟨Fintype.card_ne_zero⟩
    exact transport (Fintype.equivFin A) (near_discrete _) l r h
  | inr hi =>
    let : LinearOrder A := linearOrderOfSTO WellOrderingRel
    let B := ℕ ⊕ₗ ((A ×ₗ ℤ) ⊕ₗ ℕᵒᵈ)
    have he : #B = #A := by
      change #(ℕ ⊕ ((A × ℤ) ⊕ ℕ)) = #A
      have ha := aleph0_le_mk A
      simp only [mk_sum, mk_prod, mk_nat, mk_int, lift_aleph0, lift_uzero,
        mul_eq_left ha ha aleph0_ne_zero, add_eq_left ha ha, add_eq_right ha ha]
    obtain ⟨e⟩ := Cardinal.eq.mp he.symm
    exact transport e (near_sum (near_discrete ℕ)
      (near_sum (near_int A) (near_discrete ℕᵒᵈ))) l r h

variable {X : Type u}

/-- Prescribed endpoints and immediate neighbours on an arbitrary set.
The endpoints may coincide only in the singleton case. -/
theorem prescribed {A : Type*} (l r : A) (h : l = r → Subsingleton A) :
    ∃ _ : LinearOrder A, (∀ x, l ≤ x) ∧ (∀ x, x ≤ r) ∧
      (∀ a b : A, a < b → ∃ p, p < b ∧ ∀ x, x < b → x ≤ p) ∧
      (∀ a b : A, a < b → ∃ p, a < p ∧ ∀ x, a < x → p ≤ x) := by
  obtain ⟨o, hn, hl, hr⟩ := arrange l r h
  exact ⟨o, hl, hr, hn⟩

private structure Cell (X : Type u) where
  region : Set X
  lo : X
  hi : X
  left : lo ∈ region
  right : hi ∈ region
  sep : lo = hi → region.Subsingleton

private theorem mark (S : Set X) (hs : S.Nonempty) (a b : X)
    (he : a ∈ S → b ∈ S → S.Subsingleton) :
    ∃ C : Cell X, C.region = S ∧ (a ∈ S → C.lo = a) ∧ (b ∈ S → C.hi = b) := by
  obtain ⟨x, hx⟩ := hs
  rcases S.subsingleton_or_nontrivial with h | h
  · exact ⟨⟨S, x, x, hx, hx, fun _ ↦ h⟩, rfl, fun ha ↦ h hx ha, fun hb ↦ h hx hb⟩
  by_cases ha : a ∈ S
  · obtain ⟨y, hy, hn⟩ := h.exists_ne a
    exact ⟨⟨S, a, y, ha, hy, fun e ↦ (hn e.symm).elim⟩, rfl, fun _ ↦ rfl,
      fun hb ↦ (h.not_subsingleton (he ha hb)).elim⟩
  by_cases hb : b ∈ S
  · obtain ⟨y, hy, hn⟩ := h.exists_ne b
    exact ⟨⟨S, y, b, hy, hb, fun e ↦ (hn e).elim⟩, rfl, fun h ↦ (ha h).elim, fun _ ↦ rfl⟩
  obtain ⟨y, hy, hn⟩ := h.exists_ne x
  exact ⟨⟨S, y, x, hy, hx, fun e ↦ (hn e).elim⟩, rfl, fun h ↦ (ha h).elim,
    fun h ↦ (hb h).elim⟩

private structure Split (P : Cell X) where
  I : Type u
  [ord : LinearOrder I]
  idx : X → I
  part : I → Cell X
  inside : ∀ i x, x ∈ (part i).region ↔ x ∈ P.region ∧ idx x = i
  low : ∀ i, idx P.lo ≤ i
  high : ∀ i, i ≤ idx P.hi
  left : (part (idx P.lo)).lo = P.lo
  right : (part (idx P.hi)).hi = P.hi
  near : Near I

attribute [local instance] Split.ord

private structure Basis (X : Type u) [TopologicalSpace X] where
  B : X → ℕ → Set X
  base : ∀ x, (𝓝 x).HasBasis (fun _ ↦ True) (B x)
  mono : ∀ x, Antitone (B x)
  eq : ∀ x y n, y ∈ B x n → B x n = B y n
  op : ∀ x n, IsOpen (B x n)

variable [TopologicalSpace X]

private theorem Basis.self (D : Basis X) (x n) : x ∈ D.B x n :=
  mem_of_mem_nhds ((D.base x).mem_of_mem trivial)

private theorem Basis.refine [T1Space X] (D : Basis X) (n : ℕ) (P : Cell X) :
    ∃ s : Split P, (IsOpen P.region → ∀ i, IsOpen (s.part i).region) ∧
      ∀ i x, x ∈ (s.part i).region → (s.part i).region ⊆ D.B x n := by
  classical
  obtain ⟨k, hkn, hsep⟩ : ∃ k ≥ n, D.B P.lo k = D.B P.hi k → P.region.Subsingleton := by
    by_cases h : P.lo = P.hi
    · exact ⟨n, le_rfl, fun _ ↦ P.sep h⟩
    obtain ⟨j, _, hj⟩ := (D.base P.lo).mem_iff.mp (isOpen_compl_singleton.mem_nhds h)
    exact ⟨max n j, le_max_left _ _, fun he ↦
      (hj (D.mono P.lo (le_max_right _ _) (he.symm ▸ D.self P.hi _)) rfl).elim⟩
  let F := (fun x ↦ D.B x k) '' P.region
  let idx (x) : F := if h : x ∈ P.region then ⟨_, x, h, rfl⟩ else ⟨_, P.lo, P.left, rfl⟩
  have idx_eq (x) (hx : x ∈ P.region) : (idx x).val = D.B x k := by simp [idx, hx]
  let S (i : F) := P.region ∩ i.val
  have he (i : F) (x) : x ∈ S i ↔ x ∈ P.region ∧ idx x = i := by
    constructor
    · rintro ⟨hx, hx'⟩
      refine ⟨hx, Subtype.ext ((idx_eq _ hx).trans ?_)⟩
      obtain ⟨y, _, hy⟩ := i.property
      change D.B y k = i.val at hy
      exact (D.eq y x k (by rw [hy]; exact hx')).symm.trans hy
    rintro ⟨hx, rfl⟩
    exact ⟨hx, (idx_eq x hx).symm ▸ D.self x _⟩
  have hn (i : F) : (S i).Nonempty := by
    obtain ⟨x, hx, hh⟩ := i.property
    exact ⟨x, hx, hh ▸ D.self x k⟩
  have hsub (h : idx P.lo = idx P.hi) : P.region.Subsingleton :=
    hsep ((idx_eq _ P.left).symm.trans ((congrArg Subtype.val h).trans (idx_eq _ P.right)))
  have hs (i) (hl : P.lo ∈ S i) (hr : P.hi ∈ S i) : (S i).Subsingleton :=
    fun _ hx _ hy ↦ hsub (((he i _).mp hl).2.trans ((he i _).mp hr).2.symm) hx.1 hy.1
  choose C hc hl hr using fun i ↦ mark _ (hn i) P.lo P.hi (hs i)
  obtain ⟨o, hlow, hhigh, hnear⟩ := prescribed (idx P.lo) (idx P.hi) fun h ↦ by
    constructor
    intro i j
    obtain ⟨x, hx⟩ := hn i
    obtain ⟨y, hy⟩ := hn j
    exact ((he i x).mp hx).2.symm.trans
      ((congrArg idx (hsub h hx.1 hy.1)).trans ((he j y).mp hy).2)
  let s : Split P := {
    I := F
    ord := o
    idx := idx
    part := C
    inside := fun i x ↦ by rw [hc, he]
    low := hlow
    high := hhigh
    left := hl _ ((he _ _).mpr ⟨P.left, rfl⟩)
    right := hr _ ((he _ _).mpr ⟨P.right, rfl⟩)
    near := hnear }
  refine ⟨s, ?_, ?_⟩
  · intro hp i
    change IsOpen (C i).region
    rw [hc]
    obtain ⟨x, _, hx⟩ := i.property
    exact hp.inter (hx ▸ D.op x k)
  intro i x hx
  change x ∈ (C i).region at hx
  change (C i).region ⊆ _
  rw [hc] at hx ⊢
  obtain ⟨y, _, hy⟩ := i.property
  change D.B y k = i.val at hy
  have hxy : x ∈ D.B y k := by rw [hy]; exact hx.2
  exact inter_subset_right.trans (by rw [← hy, D.eq y x k hxy]; exact D.mono x hkn)

private structure BallTree (D : Basis X) where
  root : Cell X
  full : root.region = univ
  step : ∀ _ : ℕ, ∀ P : Cell X, Split P
  op : ∀ n P, IsOpen P.region → ∀ i, IsOpen ((step n P).part i).region
  small : ∀ n P i x, x ∈ ((step n P).part i).region → ((step n P).part i).region ⊆ D.B x n

namespace BallTree


private def cell {D : Basis X} (T : BallTree D) : ℕ → X → Cell X
  | 0, _ => T.root
  | n+1, x => (T.step n (cell T n x)).part ((T.step n (cell T n x)).idx x)

private theorem mem {D : Basis X} (T : BallTree D) (n : ℕ) (x : X) : x ∈ (cell T n x).region := by
  induction n with
  | zero => simp [cell, T.full]
  | succ n ih => exact ((T.step _ _).inside _ _).mpr ⟨ih, rfl⟩

private theorem nesting {D : Basis X} (T : BallTree D) (x : X) :
    Antitone fun n ↦ (cell T n x).region := by
  apply antitone_nat_of_succ_le
  intro n y hy
  exact (((T.step n (cell T n x)).inside _ y).mp hy).1

private theorem same {D : Basis X} (T : BallTree D) (n : ℕ) (x y : X)
    (h : y ∈ (cell T n x).region) :
    cell T n y = cell T n x := by
  induction n with
  | zero => rfl
  | succ n ih =>
    obtain ⟨hy, he⟩ :=
      ((T.step n (cell T n x)).inside ((T.step n (cell T n x)).idx x) y).mp h
    rw [cell, cell, ih hy, he]

private theorem earlier {D : Basis X} (T : BallTree D) {n m : ℕ} {x y}
    (hle : n ≤ m) (he : cell T m x = cell T m y) :
    cell T n x = cell T n y :=
  same T n y x (nesting T y hle (show x ∈ (cell T m y).region from he ▸ mem T m x))

private theorem index_eq {D : Basis X} (T : BallTree D) {n : ℕ} {P : Cell X} {x y : X}
    (hx : cell T n x = P) (h : cell T (n + 1) x = cell T (n + 1) y) :
    (T.step n P).idx x = (T.step n P).idx y := by
  have hy : y ∈ (cell T (n + 1) x).region := h.symm ▸ mem T _ y
  rw [cell, hx] at hy
  exact (((T.step _ _).inside _ _).mp hy).2.symm

private def Before {D : Basis X} (T : BallTree D) (x y : X) : Prop :=
  ∃ n P, cell T n x = P ∧ cell T n y = P ∧ (T.step n P).idx x < (T.step n P).idx y

private theorem trich {D : Basis X} (T : BallTree D) [T1Space X] (x y : X)
    (h : ¬ Before T x y) (k : ¬ Before T y x) : x = y := by
  have e (n) : cell T n x = cell T n y := by
    induction n with
    | zero => rfl
    | succ n ih =>
      have he : (T.step n (cell T n y)).idx x = (T.step n (cell T n y)).idx y :=
        le_antisymm (le_of_not_gt fun he ↦ k ⟨n, _, rfl, ih, he⟩)
          (le_of_not_gt fun he ↦ h ⟨n, _, ih, rfl, he⟩)
      rw [cell, cell, ih, he]
  by_contra hn
  obtain ⟨n, _, hs⟩ := (D.base x).mem_iff.mp (isOpen_compl_singleton.mem_nhds hn)
  have hs' : (cell T (n + 1) x).region ⊆ D.B x n :=
    T.small n _ _ x (mem T (n + 1) x)
  exact hs (hs' ((e _).symm ▸ mem T _ y)) rfl

private theorem transitive {D : Basis X} (T : BallTree D) (x y z : X)
    (h : Before T x y) (k : Before T y z) : Before T x z := by
  obtain ⟨n, P, hx, hy, h⟩ := h
  obtain ⟨m, Q, hy', hz, k⟩ := k
  rcases lt_trichotomy n m with hnm | rfl | hmn
  · have e := earlier T (Nat.succ_le_of_lt hnm) (hy'.trans hz.symm)
    exact ⟨n, P, hx, (earlier T n.le_succ e).symm.trans hy, h.trans_eq (index_eq T hy e)⟩
  · rw [← hy, hy'] at h
    exact ⟨n, Q, (hx.trans hy.symm).trans hy', hz, h.trans k⟩
  have e := earlier T (Nat.succ_le_of_lt hmn) (hx.trans hy.symm)
  have he := (earlier T m.le_succ e).trans hy'
  exact ⟨m, Q, he, hz, (index_eq T he e).trans_lt k⟩

private theorem mark_stays {D : Basis X} (T : BallTree D)
    {n : ℕ} {P : Cell X} {x : X} (hx : cell T n x = P) (m : ℕ) (hm : n ≤ m) :
    (cell T m P.lo).lo = P.lo ∧ (cell T m P.hi).hi = P.hi := by
  subst P
  induction m, hm using Nat.le_induction with
  | base =>
    rw [same T n x _ (cell T n x).left, same T n x _ (cell T n x).right]
    exact ⟨rfl, rfl⟩
  | succ m hm ih =>
    constructor
    · rw [cell]
      exact (congrArg (fun a ↦ ((T.step m (cell T m (cell T n x).lo)).part
        ((T.step m (cell T m (cell T n x).lo)).idx a)).lo) ih.1.symm).trans
          ((T.step _ _).left.trans ih.1)
    rw [cell]
    exact (congrArg (fun a ↦ ((T.step m (cell T m (cell T n x).hi)).part
      ((T.step m (cell T m (cell T n x).hi)).idx a)).hi) ih.2.symm).trans
        ((T.step _ _).right.trans ih.2)

private theorem bounds {D : Basis X} (T : BallTree D) [LinearOrder X]
    (hlt : ∀ a b, a < b ↔ Before T a b)
    {n : ℕ} {P : Cell X} {x : X} (hx : cell T n x = P) : P.lo ≤ x ∧ x ≤ P.hi := by
  constructor
  · apply le_of_not_gt
    intro h
    obtain ⟨m, Q, he, he', hm⟩ := (hlt _ _).mp h
    rcases lt_or_ge m n with hmn | hmn
    · have heq : cell T n P.lo = P := by
        subst P
        exact same T _ _ _ (cell T n x).left
      exact hm.ne (index_eq T he (earlier T (Nat.succ_le_of_lt hmn) (hx.trans heq.symm)))
    have hh := (mark_stays T hx m hmn).1
    rw [he'] at hh
    exact hm.not_ge ((congrArg (T.step m Q).idx hh.symm).trans_le ((T.step m Q).low _))
  apply le_of_not_gt
  intro h
  obtain ⟨m, Q, he, he', hm⟩ := (hlt _ _).mp h
  rcases lt_or_ge m n with hmn | hmn
  · have heq : cell T n P.hi = P := by
      subst P
      exact same T _ _ _ (cell T n x).right
    exact hm.ne (index_eq T he (earlier T (Nat.succ_le_of_lt hmn) (heq.trans hx.symm)))
  have hh := (mark_stays T hx m hmn).2
  rw [he] at hh
  exact hm.not_ge (((T.step m Q).high _).trans_eq (congrArg (T.step m Q).idx hh))

private theorem cell_open {D : Basis X} (T : BallTree D) (n : ℕ) (x : X) :
    IsOpen (cell T n x).region := by
  induction n with
  | zero => simp [cell, T.full]
  | succ n ih => exact T.op _ _ ih _

private theorem rays {D : Basis X} (T : BallTree D) [LinearOrder X]
    (hlt : ∀ a b, a < b ↔ Before T a b) :
    ‹TopologicalSpace X› ≤ Preorder.topology X := by
  apply le_generateFrom_iff_subset_isOpen.mpr
  rintro _ ⟨x, rfl | rfl⟩
  · apply isOpen_iff_forall_mem_open.mpr
    intro y hy
    obtain ⟨n, P, hx, hy, he⟩ := (hlt x y).mp hy
    refine ⟨_, ?_, cell_open T (n + 1) y, mem T _ _⟩
    intro z hz
    have h := (same T _ _ _ hz).symm
    exact (hlt x z).mpr ⟨n, P, hx, (earlier T n.le_succ h).symm.trans hy,
      he.trans_eq (index_eq T hy h)⟩
  apply isOpen_iff_forall_mem_open.mpr
  intro y hy
  obtain ⟨n, P, hy, hx, he⟩ := (hlt y x).mp hy
  refine ⟨_, ?_, cell_open T (n + 1) y, mem T _ _⟩
  intro z hz
  have h := same T _ _ _ hz
  have hz' := (earlier T n.le_succ h).trans hy
  exact (hlt z x).mpr ⟨n, P, hz', hx, (index_eq T hz' h).trans_lt he⟩

private theorem cuts {D : Basis X} (T : BallTree D) [LinearOrder X]
    (hlt : ∀ a b, a < b ↔ Before T a b)
    {n : ℕ} {P : Cell X} {x : X} (hx : cell T n x = P)
    (i : (T.step n P).I) (y : X) (hy : cell T n y = P) :
    (((T.step n P).part i).hi < y ↔ i < (T.step n P).idx y) ∧
    (y < ((T.step n P).part i).lo ↔ (T.step n P).idx y < i) := by
  let s := T.step n P
  let C := s.part i
  have sub {z} (hz : z ∈ C.region) : cell T n z = P ∧ s.idx z = i := by
    obtain ⟨hz, he⟩ := (s.inside i z).mp hz
    exact ⟨(same T n x z (hx.symm ▸ hz)).trans hx, he⟩
  obtain ⟨ha, hai⟩ := sub C.left
  obtain ⟨hb, hbi⟩ := sub C.right
  have same_bounds (h : s.idx y = i) : C.lo ≤ y ∧ y ≤ C.hi :=
    bounds T hlt (n := n+1) (by rw [cell, hy]; exact congrArg s.part h)
  change (C.hi < y ↔ i < s.idx y) ∧ (y < C.lo ↔ s.idx y < i)
  constructor
  · constructor
    · intro h
      rcases lt_trichotomy i (s.idx y) with he | he | he
      · exact he
      · exact (h.not_ge (same_bounds he.symm).2).elim
      exact (h.not_gt ((hlt _ _).mpr ⟨n, P, hy, hb, he.trans_eq hbi.symm⟩)).elim
    exact fun h ↦ (hlt _ _).mpr ⟨n, P, hb, hy, hbi.trans_lt h⟩
  constructor
  · intro h
    rcases lt_trichotomy (s.idx y) i with he | he | he
    · exact he
    · exact (h.not_ge (same_bounds he).1).elim
    exact (h.not_gt ((hlt _ _).mpr ⟨n, P, ha, hy, hai.trans_lt he⟩)).elim
  exact fun h ↦ (hlt _ _).mpr ⟨n, P, hy, ha, h.trans_eq hai.symm⟩

private theorem order_open {D : Basis X} (T : BallTree D) [LinearOrder X]
    (hlt : ∀ a b, a < b ↔ Before T a b) (n : ℕ) (x : X) :
    IsOpen[Preorder.topology X] (cell T n x).region := by
  induction n with
  | zero =>
    rw [cell, T.full]
    exact @isOpen_univ X (Preorder.topology X)
  | succ n ih =>
    let P := cell T n x
    let s := T.step n P
    let i := s.idx x
    have hx : cell T n x = P := rfl
    obtain ⟨U, hu, hl⟩ : ∃ U : Set X, IsOpen[Preorder.topology X] U ∧
        ∀ y, cell T n y = P → (y ∈ U ↔ i ≤ s.idx y) := by
      by_cases h : ∃ j, j < i
      · obtain ⟨j, hj⟩ := h
        obtain ⟨k, hk, hp⟩ := s.near.1 j i hj
        refine ⟨Ioi (s.part k).hi, isOpen_generateFrom_of_mem ⟨_, Or.inl rfl⟩, fun y hy ↦ ?_⟩
        exact ((cuts T hlt hx k y hy).1).trans
          ⟨fun h ↦ le_of_not_gt fun e ↦ h.not_ge (hp _ e), fun h ↦ hk.trans_le h⟩
      exact ⟨univ, @isOpen_univ X (Preorder.topology X), fun y _ ↦
        iff_of_true trivial (le_of_not_gt fun he ↦ h ⟨_, he⟩)⟩
    obtain ⟨V, hv, hr⟩ : ∃ V : Set X, IsOpen[Preorder.topology X] V ∧
        ∀ y, cell T n y = P → (y ∈ V ↔ s.idx y ≤ i) := by
      by_cases h : ∃ j, i < j
      · obtain ⟨j, hj⟩ := h
        obtain ⟨k, hk, hp⟩ := s.near.2 i j hj
        refine ⟨Iio (s.part k).lo, isOpen_generateFrom_of_mem ⟨_, Or.inr rfl⟩, fun y hy ↦ ?_⟩
        exact ((cuts T hlt hx k y hy).2).trans
          ⟨fun h ↦ le_of_not_gt fun e ↦ h.not_ge (hp _ e), fun h ↦ h.trans_lt hk⟩
      exact ⟨univ, @isOpen_univ X (Preorder.topology X), fun y _ ↦
        iff_of_true trivial (le_of_not_gt fun he ↦ h ⟨_, he⟩)⟩
    have he : (cell T (n + 1) x).region = P.region ∩ (U ∩ V) := by
      ext y
      change y ∈ (s.part i).region ↔ y ∈ P.region ∧ y ∈ U ∧ y ∈ V
      rw [s.inside]
      refine and_congr_right fun hy ↦ ?_
      have hy' : cell T n y = P := same T n x y hy
      rw [hl y hy', hr y hy']
      exact ⟨fun h ↦ ⟨h.ge, h.le⟩, fun h ↦ le_antisymm h.2 h.1⟩
    rw [he]
    exact (Preorder.topology X).isOpen_inter _ _ ih
      ((Preorder.topology X).isOpen_inter _ _ hu hv)

private theorem order [T1Space X] {D : Basis X} (T : BallTree D) :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder := by
  classical
  have : IsStrictTotalOrder X (Before T) := {
    irrefl := by
      rintro _ ⟨_, _, _, _, h⟩
      exact lt_irrefl _ h
    trans := transitive T
    trichotomous := trich T }
  let ord := linearOrderOfSTO (Before T)
  have hlt : ∀ a b, a < b ↔ Before T a b := fun _ _ ↦ Iff.rfl
  refine ⟨ord, ⟨le_antisymm (rays T hlt) ?_⟩⟩
  intro W hw
  rw [@isOpen_iff_forall_mem_open X (Preorder.topology X)]
  intro x hx
  obtain ⟨n, _, hs⟩ := (D.base x).mem_iff.mp (hw.mem_nhds hx)
  exact ⟨_, (T.small n _ _ x (mem T (n + 1) x)).trans hs,
    order_open T hlt (n + 1) x, mem T (n + 1) x⟩

end BallTree

/-- Every ultrametrizable space admits a linear order inducing the given topology. -/
theorem linearlyOrderable [UltrametrizableSpace X] :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder := by
  classical
  cases isEmpty_or_nonempty X with
  | inl he =>
    let o : LinearOrder X := linearOrderOfSTO WellOrderingRel
    exact ⟨o, ⟨Subsingleton.elim _ _⟩⟩
  | inr hn =>
    have : MetrizableSpace X := metrizable_of_ultrametrizable
    obtain ⟨B, hb, hm, he, ho⟩ := UltrametrizableSpace.ballBasis (X := X)
    let D : Basis X := ⟨B, hb, hm, he, ho⟩
    obtain ⟨x⟩ := hn
    obtain ⟨P, hp⟩ : ∃ P : Cell X, P.region = univ := by
      rcases (univ : Set X).subsingleton_or_nontrivial with h | ⟨a, ha, b, hb, h⟩
      · exact ⟨⟨univ, x, x, trivial, trivial, fun _ ↦ h⟩, rfl⟩
      exact ⟨⟨univ, a, b, ha, hb, fun e ↦ (h e).elim⟩, rfl⟩
    choose step op small using D.refine
    exact BallTree.order (D := D) ⟨P, hp, step, op, small⟩

end TopologyByExample.UltraOrder
