/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.SetTheory.Cardinal.Aleph
public import Mathlib.SetTheory.Cardinal.Pigeonhole

/-!
# Universal partially ordered sets

Let `τ` be an infinite cardinal such that `2 ^ c ≤ τ` for all `c < τ`. We construct a partially
ordered set with at most `τ` elements which contains all partially ordered sets with at most `τ`
elements. Let `I` be a well-ordered set of type `τ`. The points of the universal set are the
partial orders on initial segments `{a | a ≤ b}` of `I`, where `b ∈ I`, and such a point stands for
the element `b`. Two points are compared through a common element of the parts on which the two
orders agree. An element `b` of a partial order on `I` is sent to the restriction of the order to
the elements `a ≤ b`.

The points may also carry a rank in a finite set `Λ`, and one can prescribe that the rank increases
with respect to a transitive relation on `Λ`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.OpenProblems.Resolved.PosetNodes

variable (I Λ : Type) [LinearOrder I] [Inhabited Λ] (ρ : Λ → Λ → Prop)

/-- A ranked partial order on an initial segment of `I` with a last element. -/
@[ext] structure Node where
  /-- The last element of the initial segment. -/
  top : I
  /-- The order. -/
  rel : I → I → Prop
  /-- The rank. -/
  rk : I → Λ
  supp : ∀ a b, rel a b → a ≤ top ∧ b ≤ top
  rk_supp : ∀ a, ¬ a ≤ top → rk a = default
  refl : ∀ a ≤ top, rel a a
  trans : ∀ a b c, rel a b → rel b c → rel a c
  antisymm : ∀ a b, rel a b → rel b a → a = b
  mono : ∀ a b, rel a b → a ≠ b → ρ (rk a) (rk b)

variable {I Λ ρ}

namespace Node

/-- Two nodes agree below an element. -/
structure Agree (e : I) (x y : Node I Λ ρ) : Prop where
  left : e ≤ x.top
  right : e ≤ y.top
  rel : ∀ a ≤ e, ∀ b ≤ e, (x.rel a b ↔ y.rel a b)
  rk : ∀ a ≤ e, x.rk a = y.rk a

/-- The comparison of nodes. -/
def Le (x y : Node I Λ ρ) : Prop := ∃ e, Agree e x y ∧ x.rel x.top e ∧ y.rel e y.top

theorem Agree.of_le {e d : I} {x y : Node I Λ ρ} (h : Agree e x y) (hd : d ≤ e) : Agree d x y :=
  ⟨hd.trans h.left, hd.trans h.right, fun a ha b hb ↦ h.rel a (ha.trans hd) b (hb.trans hd),
    fun a ha ↦ h.rk a (ha.trans hd)⟩

theorem Agree.trans {e : I} {x y z : Node I Λ ρ} (h : Agree e x y) (h' : Agree e y z) :
    Agree e x z :=
  ⟨h.left, h'.right, fun a ha b hb ↦ (h.rel a ha b hb).trans (h'.rel a ha b hb),
    fun a ha ↦ (h.rk a ha).trans (h'.rk a ha)⟩

theorem Le.trans {x y z : Node I Λ ρ} (h : Le x y) (h' : Le y z) : Le x z := by
  obtain ⟨b, hb, h1, h2⟩ := h
  obtain ⟨e, he, h3, h4⟩ := h'
  have hbe : y.rel b e := y.trans _ _ _ h2 h3
  rcases le_total b e with hle | hle
  · exact ⟨b, hb.trans (he.of_le hle), h1, z.trans _ _ _ ((he.rel b hle e le_rfl).1 hbe) h4⟩
  · exact ⟨e, (hb.of_le hle).trans he, x.trans _ _ _ h1 ((hb.rel b le_rfl e hle).2 hbe), h4⟩

theorem eq_of_agree {x y : Node I Λ ρ} (h : Agree x.top x y) (ht : x.top = y.top) : x = y := by
  refine Node.ext ht ?_ ?_
  · funext a b
    refine propext ⟨fun hr ↦ ?_, fun hr ↦ ?_⟩
    · exact (h.rel a (x.supp a b hr).1 b (x.supp a b hr).2).1 hr
    · exact (h.rel a (ht ▸ (y.supp a b hr).1) b (ht ▸ (y.supp a b hr).2)).2 hr
  · funext a
    by_cases ha : a ≤ x.top
    · exact h.rk a ha
    · rw [x.rk_supp a ha, y.rk_supp a (ht ▸ ha)]

theorem Le.antisymm {x y : Node I Λ ρ} (h : Le x y) (h' : Le y x) : x = y := by
  obtain ⟨b, hb, h1, h2⟩ := h
  obtain ⟨e, he, h3, h4⟩ := h'
  have key : ∀ d, Agree d x y → x.rel x.top d → x.rel d x.top → y.rel d y.top → y.rel y.top d →
      x = y := by
    intro d hd h1 h2 h3 h4
    obtain rfl := x.antisymm _ _ h1 h2
    exact eq_of_agree hd (y.antisymm _ _ h3 h4)
  have hbe : y.rel b e := y.trans _ _ _ h2 h3
  rcases le_total b e with hle | hle
  · have h5 : x.rel b x.top := x.trans _ _ _ ((he.rel b hle e le_rfl).1 hbe) h4
    obtain rfl := x.antisymm _ _ h1 h5
    obtain rfl : e = x.top := le_antisymm he.right hle
    exact key _ hb h1 h5 h2 h3
  · have h6 : x.rel x.top e := x.trans _ _ _ h1 ((hb.rel b le_rfl e hle).2 hbe)
    obtain rfl := x.antisymm _ _ h6 h4
    obtain rfl : b = x.top := le_antisymm hb.left hle
    exact key _ hb h1 h4 h2 h3

instance : PartialOrder (Node I Λ ρ) where
  le := Le
  le_refl x := ⟨x.top, ⟨le_rfl, le_rfl, fun _ _ _ _ ↦ Iff.rfl, fun _ _ ↦ rfl⟩,
    x.refl _ le_rfl, x.refl _ le_rfl⟩
  le_trans _ _ _ := Le.trans
  le_antisymm _ _ := Le.antisymm

/-- The rank of a node. -/
def rank (x : Node I Λ ρ) : Λ := x.rk x.top

theorem rank_lt (hρ : ∀ a b c, ρ a b → ρ b c → ρ a c) {x y : Node I Λ ρ} (h : x < y) :
    ρ x.rank y.rank := by
  obtain ⟨e, he, h1, h2⟩ := h.le
  have hrk := he.rk e le_rfl
  by_cases hx : x.top = e
  · by_cases hy : e = y.top
    · exact (h.ne (eq_of_agree (hx ▸ he) (hx.trans hy))).elim
    · have h3 := y.mono _ _ h2 hy
      unfold rank
      rwa [hx, hrk]
  · have h3 := x.mono _ _ h1 hx
    by_cases hy : e = y.top
    · unfold rank
      rw [← hy, ← hrk]
      exact h3
    · have h4 := y.mono _ _ h2 hy
      rw [hrk] at h3
      exact hρ _ _ _ h3 h4

end Node

section Embedding

variable {P : Type} [PartialOrder P] (s : P → Λ) (j : P → I)

/-- The order on `I` transported from `P`. -/
def pushRel (a b : I) : Prop := a = b ∨ ∃ u v, j u = a ∧ j v = b ∧ u ≤ v

/-- The rank on `I` transported from `P`. -/
noncomputable def pushRk : I → Λ := Function.extend j s fun _ ↦ default

variable {s j}

omit [LinearOrder I] in
theorem pushRel_iff (hj : j.Injective) {u v : P} : pushRel j (j u) (j v) ↔ u ≤ v := by
  refine ⟨?_, fun h ↦ .inr ⟨u, v, rfl, rfl, h⟩⟩
  rintro (h | ⟨u', v', hu, hv, h⟩)
  · exact (hj h).le
  · rwa [← hj hu, ← hj hv]

omit [LinearOrder I] in
theorem pushRel_trans (hj : j.Injective) {a b c : I} (h : pushRel j a b) (h' : pushRel j b c) :
    pushRel j a c := by
  rcases h with rfl | ⟨u, v, rfl, rfl, h⟩
  · exact h'
  · rcases h' with rfl | ⟨v', w, hv, rfl, h'⟩
    · exact .inr ⟨u, v, rfl, rfl, h⟩
    · exact .inr ⟨u, w, rfl, rfl, h.trans (hj hv ▸ h')⟩

omit [LinearOrder I] in
theorem pushRel_antisymm (hj : j.Injective) {a b : I} (h : pushRel j a b) (h' : pushRel j b a) :
    a = b := by
  rcases h with rfl | ⟨u, v, rfl, rfl, h⟩
  · rfl
  · rw [h.antisymm ((pushRel_iff hj).1 h')]

/-- The node of an element of `P`. -/
noncomputable def cut (hj : j.Injective) (hs : ∀ u v, u < v → ρ (s u) (s v)) (p : P) :
    Node I Λ ρ where
  top := j p
  rel a b := a ≤ j p ∧ b ≤ j p ∧ pushRel j a b
  rk a := open Classical in if a ≤ j p then pushRk s j a else default
  supp _ _ h := ⟨h.1, h.2.1⟩
  rk_supp _ h := ite_eq_right h
  refl a h := ⟨h, h, .inl rfl⟩
  trans _ _ _ h h' := ⟨h.1, h'.2.1, pushRel_trans hj h.2.2 h'.2.2⟩
  antisymm _ _ h h' := pushRel_antisymm hj h.2.2 h'.2.2
  mono a b h hab := by
    rw [ite_eq_left h.1, ite_eq_left h.2.1]
    rcases h.2.2 with rfl | ⟨u, v, rfl, rfl, huv⟩
    · exact (hab rfl).elim
    · unfold pushRk
      rw [hj.extend_apply, hj.extend_apply]
      exact hs _ _ (lt_of_le_of_ne huv fun h' ↦ hab (h' ▸ rfl))

theorem cut_le_iff (hj : j.Injective) (hs : ∀ u v, u < v → ρ (s u) (s v)) {p q : P} :
    cut hj hs p ≤ cut hj hs q ↔ p ≤ q := by
  constructor
  · rintro ⟨e, -, h1, h2⟩
    exact (pushRel_iff hj).1 (pushRel_trans hj h1.2.2 h2.2.2)
  · intro h
    have hag : ∀ e, e ≤ j p → e ≤ j q → Node.Agree e (cut hj hs p) (cut hj hs q) := by
      refine fun e hp hq ↦ ⟨hp, hq, fun a ha b hb ↦ ?_, fun a ha ↦ ?_⟩
      · exact ⟨fun h ↦ ⟨ha.trans hq, hb.trans hq, h.2.2⟩, fun h ↦ ⟨ha.trans hp, hb.trans hp, h.2.2⟩⟩
      · exact (ite_eq_left (ha.trans hp)).trans (ite_eq_left (ha.trans hq)).symm
    have h' := (pushRel_iff hj).2 h
    rcases le_total (j p) (j q) with hle | hle
    · exact ⟨j p, hag _ le_rfl hle, ⟨le_rfl, le_rfl, .inl rfl⟩, ⟨hle, le_rfl, h'⟩⟩
    · exact ⟨j q, hag _ hle le_rfl, ⟨le_rfl, hle, h'⟩, ⟨le_rfl, le_rfl, .inl rfl⟩⟩

theorem rank_cut (hj : j.Injective) (hs : ∀ u v, u < v → ρ (s u) (s v)) (p : P) :
    (cut hj hs p).rank = s p := by
  refine (ite_eq_left le_rfl).trans ?_
  exact hj.extend_apply _ _ _

end Embedding

/-- A node is determined by its last element and by a subset of a small set. -/
theorem mk_node_le [Finite Λ] {τ : Cardinal.{0}} (hτ : ℵ₀ ≤ τ) (h2 : ∀ c < τ, 2 ^ c ≤ τ)
    (hI : #I ≤ τ) (hlow : ∀ b : I, #(Iic b) < τ) : #(Node I Λ ρ) ≤ τ := by
  let D (b : I) : Type := Set ((Iic b × Iic b) ⊕ (Iic b × Λ))
  have hD : ∀ b, #(D b) ≤ τ := by
    intro b
    change #(Set _) ≤ τ
    rw [mk_set]
    refine h2 _ ?_
    rw [mk_sum, mk_prod, mk_prod]
    simp only [lift_id]
    have hΛ : #Λ < τ := (lt_aleph0_of_finite Λ).trans_le hτ
    exact add_lt_of_lt hτ (mul_lt_of_lt hτ (hlow b) (hlow b)) (mul_lt_of_lt hτ (hlow b) hΛ)
  let f : Node I Λ ρ → Σ b, D b := fun x ↦ ⟨x.top, {z | z.elim
    (fun q ↦ x.rel q.1 q.2) (fun q ↦ x.rk q.1 = q.2)}⟩
  have hf : f.Injective := by
    intro x y hxy
    obtain ⟨t, R, r, h1, h2, h3, h4, h5, h6⟩ := x
    obtain ⟨t', R', r', h1', h2', h3', h4', h5', h6'⟩ := y
    obtain rfl : t = t' := congrArg Sigma.fst hxy
    have h := eq_of_heq (Sigma.mk.inj hxy).2
    refine Node.ext rfl ?_ ?_
    · funext a b
      have key : ∀ (ha : a ≤ t) (hb : b ≤ t), (R a b ↔ R' a b) := fun ha hb ↦
        Set.ext_iff.1 h (.inl (⟨a, ha⟩, ⟨b, hb⟩))
      exact propext ⟨fun hr ↦ (key (h1 a b hr).1 (h1 a b hr).2).1 hr,
        fun hr ↦ (key (h1' a b hr).1 (h1' a b hr).2).2 hr⟩
    · funext a
      by_cases ha : a ≤ t
      · exact ((Set.ext_iff.1 h (.inr (⟨a, ha⟩, r a))).1 rfl).symm
      · exact (h2 a ha).trans (h2' a ha).symm
  refine (mk_le_of_injective hf).trans ?_
  rw [mk_sigma]
  refine (sum_le_mk_mul_iSup _).trans ?_
  exact (mul_le_mul' hI (ciSup_le' hD)).trans (mul_eq_self hτ).le

/-- If `2 ^ c ≤ τ` for all `c < τ`, there is a universal ranked partially ordered set with at most
`τ` elements. -/
theorem exists_universal [Finite Λ] (hρ : ∀ a b c, ρ a b → ρ b c → ρ a c) {τ : Cardinal.{0}}
    (hτ : ℵ₀ ≤ τ) (h2 : ∀ c < τ, 2 ^ c ≤ τ) :
    ∃ (T : Type) (_ : PartialOrder T) (r : T → Λ), #T ≤ τ ∧ (∀ x y, x < y → ρ (r x) (r y)) ∧
      ∀ (P : Type) [PartialOrder P] (s : P → Λ), #P ≤ τ → (∀ u v, u < v → ρ (s u) (s v)) →
        ∃ e : P → T, (∀ u v, e u ≤ e v ↔ u ≤ v) ∧ ∀ u, r (e u) = s u := by
  let I := τ.ord.ToType
  have hI : #I = τ := mk_ord_toType τ
  have hlow : ∀ b : I, #(Iic b) < τ := by
    intro b
    have : NoMaxOrder I := Cardinal.noMaxOrder hτ
    obtain ⟨c, hc⟩ := exists_gt b
    exact (mk_le_mk_of_subset (Iic_subset_Iio.2 hc)).trans_lt
      ((mk_Iio_lt c (by simp [I])).trans_eq hI)
  refine ⟨Node I Λ ρ, inferInstance, Node.rank, mk_node_le hτ h2 hI.le hlow,
    fun x y h ↦ Node.rank_lt hρ h, fun P _ s hP hs ↦ ?_⟩
  obtain ⟨j⟩ : Nonempty (P ↪ I) := by
    change #P ≤ #I
    rwa [hI]
  exact ⟨cut j.injective hs, fun u v ↦ cut_le_iff j.injective hs, rank_cut j.injective hs⟩

end TopologyByExample.OpenProblems.Resolved.PosetNodes
