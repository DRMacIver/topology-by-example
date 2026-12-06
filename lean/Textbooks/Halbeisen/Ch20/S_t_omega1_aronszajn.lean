/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch20

/-!
# Halbeisen 20.S.t_omega1_aronszajn: the tree T_ω₁ has height ω₁ and countable branches and levels

The item states that, for the sequence of Lemma 20.5, the ordered set `(T_ω₁, <)` is a tree of height
`ω₁`, all of whose branches and all of whose levels are countable. The Lean takes the sequence as a
hypothesis `he : IsLemma205Sequence e`, and states the four clauses as four theorems about the
glossary's `TOmega1 e` with its order `tOmega1Lt e`: the tree property `OrderTree.IsOrderTree` (which
includes the chapter's standing root requirement), the height `OrderTree.height` being `omegaOneAt`,
the countability of every branch, and the countability of every level `OrderTree.level` (for every
ordinal index, as in the glossary's notion of an Aronszajn tree).

The book leaves the claim that `T_ω₁` is a tree to the reader; it is part of the statement and is
formalized here as well. Nothing is deferred. No degenerate-case hypothesis is added.

The proofs work with the first coordinate `α` of a node `(α, η)` and its function `η`. Two nodes are
comparable when one first coordinate is below the other and the functions agree below it, so the
predecessors of a node are a chain indexed by the ordinals below its first coordinate. A branch is a
chain, so its first coordinates are strictly increasing and its functions glue to one injection on the
union of their domains; that union is countable, which bounds the branch. A level is countable because a
node on a fixed level is determined by the finite set of places where its function departs from the
sequence.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-! ### Basic facts about the nodes of `T_ω₁` -/

private theorem tOmega1_lt_omegaOne (e : Ordinal.{0} → Ordinal.{0} → ℕ) (x : TOmega1 e) :
    x.1.1 < omegaOne :=
  x.2.1

private theorem tOmega1_zero_out (e : Ordinal.{0} → Ordinal.{0} → ℕ) (x : TOmega1 e) :
    ∀ ξ, x.1.1 ≤ ξ → x.1.2 ξ = 0 :=
  x.2.2.1

private theorem tOmega1_injOn (e : Ordinal.{0} → Ordinal.{0} → ℕ) (x : TOmega1 e) :
    Set.InjOn x.1.2 (Set.Iio x.1.1) :=
  x.2.2.2.1

private theorem tOmega1_fin (e : Ordinal.{0} → Ordinal.{0} → ℕ) (x : TOmega1 e) :
    {ξ | ξ < x.1.1 ∧ x.1.2 ξ ≠ e x.1.1 ξ}.Finite :=
  x.2.2.2.2

private theorem tOmega1_ext (e : Ordinal.{0} → Ordinal.{0} → ℕ) (x y : TOmega1 e)
    (h : x.1 = y.1) : x = y :=
  Subtype.ext h

private theorem tOmega1Lt_iff (e : Ordinal.{0} → Ordinal.{0} → ℕ) (x y : TOmega1 e) :
    tOmega1Lt e x y ↔ x.1.1 < y.1.1 ∧ ∀ ξ, ξ < x.1.1 → y.1.2 ξ = x.1.2 ξ :=
  Iff.rfl

private theorem tOmega1Lt_trans (e : Ordinal.{0} → Ordinal.{0} → ℕ) (x y z : TOmega1 e)
    (h1 : tOmega1Lt e x y) (h2 : tOmega1Lt e y z) : tOmega1Lt e x z := by
  obtain ⟨h1a, h1b⟩ := (tOmega1Lt_iff e x y).1 h1
  obtain ⟨h2a, h2b⟩ := (tOmega1Lt_iff e y z).1 h2
  refine (tOmega1Lt_iff e x z).2 ⟨h1a.trans h2a, fun ξ hξ => ?_⟩
  rw [h2b ξ (hξ.trans h1a), h1b ξ hξ]

private theorem tOmega1Lt_irrefl (e : Ordinal.{0} → Ordinal.{0} → ℕ) (x : TOmega1 e) :
    ¬ tOmega1Lt e x x :=
  fun h => lt_irrefl _ ((tOmega1Lt_iff e x x).1 h).1

private theorem isStrictOrder_tOmega1 (e : Ordinal.{0} → Ordinal.{0} → ℕ) :
    IsStrictOrder (TOmega1 e) (tOmega1Lt e) where
  irrefl := fun x => tOmega1Lt_irrefl e x
  trans := fun a b c h1 h2 => tOmega1Lt_trans e a b c h1 h2

private theorem not_lt_zero_ord (a : Ordinal.{0}) : ¬ a < 0 := by
  simp

/-- A relation whose source strictly increases a rank into the ordinals is well-founded. -/
private theorem wf_of_rank {S : Type 1} (r : S → S → Prop) (f : S → Ordinal.{0})
    (h : ∀ a b, r a b → f a < f b) : WellFounded r :=
  Subrelation.wf (fun {a b} hab => h a b hab) (InvImage.wf f Ordinal.lt_wf)

/-- Any set of nodes that is a chain is well-ordered by the order of `T_ω₁`. -/
private theorem isWellOrder_of_linear (e : Ordinal.{0} → Ordinal.{0} → ℕ) (s : Set (TOmega1 e))
    (hs : ∀ x ∈ s, ∀ y ∈ s, x ≠ y → tOmega1Lt e x y ∨ tOmega1Lt e y x) :
    IsWellOrder ↥s (fun x y : ↥s => tOmega1Lt e x y) where
  trichotomous := fun a b hab hba => by
    by_contra hne
    rcases hs a a.2 b b.2 (fun h => hne (Subtype.ext h)) with h | h
    · exact hab h
    · exact hba h
  wf := wf_of_rank _ (fun a : ↥s => a.1.1.1)
    (fun a b h => ((tOmega1Lt_iff e a.1 b.1).1 h).1)

/-- Two predecessors of a node are comparable, and the one with the smaller first coordinate is
below the other. -/
private theorem lt_of_pred_lt (e : Ordinal.{0} → Ordinal.{0} → ℕ) (x y z : TOmega1 e)
    (hy : tOmega1Lt e y x) (hz : tOmega1Lt e z x) (h : y.1.1 < z.1.1) :
    tOmega1Lt e y z := by
  refine (tOmega1Lt_iff e y z).2 ⟨h, fun ξ hξ => ?_⟩
  have a1 := ((tOmega1Lt_iff e z x).1 hz).2 ξ (hξ.trans h)
  have a2 := ((tOmega1Lt_iff e y x).1 hy).2 ξ hξ
  exact a1.symm.trans a2

/-- The predecessors of a node form a chain. -/
private theorem pred_linear (e : Ordinal.{0} → Ordinal.{0} → ℕ) (x y z : TOmega1 e)
    (hy : tOmega1Lt e y x) (hz : tOmega1Lt e z x) :
    y = z ∨ tOmega1Lt e y z ∨ tOmega1Lt e z y := by
  rcases lt_trichotomy y.1.1 z.1.1 with h | h | h
  · exact Or.inr (Or.inl (lt_of_pred_lt e x y z hy hz h))
  · left
    apply tOmega1_ext e
    apply Prod.ext h
    funext ξ
    by_cases hξ : ξ < y.1.1
    · have a1 := ((tOmega1Lt_iff e z x).1 hz).2 ξ (hξ.trans_eq h)
      have a2 := ((tOmega1Lt_iff e y x).1 hy).2 ξ hξ
      exact a2.symm.trans a1
    · rw [tOmega1_zero_out e y ξ (not_lt.1 hξ),
        tOmega1_zero_out e z ξ (by rw [← h]; exact not_lt.1 hξ)]
  · exact Or.inr (Or.inr (lt_of_pred_lt e x z y hz hy h))

private theorem pred_lt_iff (e : Ordinal.{0} → Ordinal.{0} → ℕ) (x a b : TOmega1 e)
    (ha : tOmega1Lt e a x) (hb : tOmega1Lt e b x) :
    tOmega1Lt e a b ↔ a.1.1 < b.1.1 := by
  refine ⟨fun h => ((tOmega1Lt_iff e a b).1 h).1, fun h => ?_⟩
  rcases pred_linear e x a b ha hb with h' | h' | h'
  · subst h'
    exact absurd h (lt_irrefl _)
  · exact h'
  · exact absurd ((tOmega1Lt_iff e b a).1 h').1 (lt_asymm h)

private theorem predWO (e : Ordinal.{0} → Ordinal.{0} → ℕ) (x : TOmega1 e) :
    IsWellOrder {y : TOmega1 e // tOmega1Lt e y x} (fun a b => tOmega1Lt e a.1 b.1) :=
  isWellOrder_of_linear e {y | tOmega1Lt e y x} fun a ha b hb hab =>
    (pred_linear e x a b ha hb).elim (fun h => absurd h hab) id

/-! ### The restriction of a node to a smaller ordinal -/

private theorem mem_restr (e : Ordinal.{0} → Ordinal.{0} → ℕ) (he : IsLemma205Sequence e)
    (x : TOmega1 e) (β : Ordinal.{0}) (hβ : β < x.1.1) :
    (β, fun ξ => if ξ < β then x.1.2 ξ else 0) ∈ tOmega1Set e := by
  have hxω := tOmega1_lt_omegaOne e x
  have hβω : β < omegaOne := hβ.trans hxω
  refine ⟨hβω, fun ξ hξ => ?_, fun a ha b hb hab => ?_, ?_⟩
  · have hξ' : ¬ ξ < β := not_lt.2 hξ
    show (if ξ < β then x.1.2 ξ else 0) = 0
    simp [hξ']
  · have ha' : a < β := ha
    have hb' : b < β := hb
    have hab' : x.1.2 a = x.1.2 b := by
      simpa [ha', hb'] using hab
    exact tOmega1_injOn e x (Set.mem_Iio.2 (ha'.trans hβ)) (Set.mem_Iio.2 (hb'.trans hβ)) hab'
  · have hfin2 := he.2.1 β x.1.1 hβ hxω
    refine ((tOmega1_fin e x).union hfin2).subset ?_
    rintro ξ ⟨hξβ, hne⟩
    have hne' : x.1.2 ξ ≠ e β ξ := by
      simpa [hξβ] using hne
    by_cases h : x.1.2 ξ = e x.1.1 ξ
    · right
      exact ⟨hξβ, fun h2 => hne' (h.trans h2.symm)⟩
    · left
      exact ⟨hξβ.trans hβ, h⟩

private noncomputable def restrT (e : Ordinal.{0} → Ordinal.{0} → ℕ) (he : IsLemma205Sequence e)
    (x : TOmega1 e) (β : Ordinal.{0}) (hβ : β < x.1.1) : TOmega1 e :=
  ⟨(β, fun ξ => if ξ < β then x.1.2 ξ else 0), mem_restr e he x β hβ⟩

private theorem restr_lt (e : Ordinal.{0} → Ordinal.{0} → ℕ) (he : IsLemma205Sequence e)
    (x : TOmega1 e) (β : Ordinal.{0}) (hβ : β < x.1.1) :
    tOmega1Lt e (restrT e he x β hβ) x := by
  refine (tOmega1Lt_iff e _ x).2 ⟨hβ, fun ξ hξ => ?_⟩
  have hξ' : ξ < β := hξ
  show x.1.2 ξ = if ξ < β then x.1.2 ξ else 0
  simp [hξ']

private theorem restr_eq (e : Ordinal.{0} → Ordinal.{0} → ℕ) (x y : TOmega1 e)
    (hy : tOmega1Lt e y x) (ξ : Ordinal.{0}) :
    (if ξ < y.1.1 then x.1.2 ξ else 0) = y.1.2 ξ := by
  by_cases h : ξ < y.1.1
  · have h1 : (if ξ < y.1.1 then x.1.2 ξ else 0) = x.1.2 ξ := by simp [h]
    rw [h1]
    exact ((tOmega1Lt_iff e y x).1 hy).2 ξ h
  · have h1 : (if ξ < y.1.1 then x.1.2 ξ else 0) = 0 := by simp [h]
    rw [h1]
    exact (tOmega1_zero_out e y ξ (not_lt.1 h)).symm

/-- The nodes below `x` are in bijection with the ordinals below `x`'s first coordinate. -/
private noncomputable def predEquiv (e : Ordinal.{0} → Ordinal.{0} → ℕ) (he : IsLemma205Sequence e)
    (x : TOmega1 e) : {y : TOmega1 e // tOmega1Lt e y x} ≃ ↥(Set.Iio x.1.1) where
  toFun y := ⟨y.1.1.1, ((tOmega1Lt_iff e y.1 x).1 y.2).1⟩
  invFun β := ⟨restrT e he x β.1 β.2, restr_lt e he x β.1 β.2⟩
  left_inv y := Subtype.ext
    (tOmega1_ext e _ _ (Prod.ext rfl (funext fun ξ => restr_eq e x y.1 y.2 ξ)))
  right_inv β := Subtype.ext (show (restrT e he x β.1 β.2).1.1 = β.1 from rfl)

private noncomputable def predRelIso (e : Ordinal.{0} → Ordinal.{0} → ℕ) (he : IsLemma205Sequence e)
    (x : TOmega1 e) :
    RelIso (fun a b : {y : TOmega1 e // tOmega1Lt e y x} => tOmega1Lt e a.1 b.1)
      (fun a b : ↥(Set.Iio x.1.1) => a.1 < b.1) where
  toEquiv := predEquiv e he x
  map_rel_iff' := fun {a b} => (pred_lt_iff e x a.1 b.1 a.2 b.2).symm

/-- The order type of the predecessors of a node is its first coordinate, lifted to universe one. -/
private theorem treeOrderType_tOmega1 (e : Ordinal.{0} → Ordinal.{0} → ℕ) (he : IsLemma205Sequence e)
    (x : TOmega1 e) :
    OrderTree.treeOrderType (tOmega1Lt e) x = Ordinal.lift.{1} x.1.1 := by
  have := predWO e x
  rw [OrderTree.treeOrderType_eq (tOmega1Lt e) x (predWO e x), ← Ordinal.typein_ordinal,
    ← Ordinal.type_Iio_lt]
  exact Ordinal.type_eq.2 ⟨predRelIso e he x⟩

/-! ### The root and the height -/

private theorem zero_lt_omegaOne : (0 : Ordinal.{0}) < omegaOne := by
  unfold omegaOne
  rw [Cardinal.lt_ord, Ordinal.card_zero]
  exact Cardinal.aleph_pos 1

private theorem mem_zero (e : Ordinal.{0} → Ordinal.{0} → ℕ) :
    ((0 : Ordinal.{0}), fun _ => (0 : ℕ)) ∈ tOmega1Set e := by
  refine ⟨zero_lt_omegaOne, fun ξ _ => rfl, fun a ha => absurd ha (not_lt_zero_ord a), ?_⟩
  exact Set.Finite.subset Set.finite_empty fun ξ hξ => absurd hξ.1 (not_lt_zero_ord ξ)

private theorem hasRoot_tOmega1 (e : Ordinal.{0} → Ordinal.{0} → ℕ) (he : IsLemma205Sequence e) :
    OrderTree.HasRoot (tOmega1Lt e) := by
  refine ⟨⟨((0 : Ordinal.{0}), fun _ => (0 : ℕ)), mem_zero e⟩, ?_⟩
  ext x
  simp only [OrderTree.level, Set.mem_ofPred_eq, treeOrderType_tOmega1 e he]
  constructor
  · intro hx
    have h0 : x.1.1 = 0 := Ordinal.lift_inj.1 (hx.trans Ordinal.lift_zero.symm)
    apply Subtype.ext
    apply Prod.ext h0
    funext ξ
    exact tOmega1_zero_out e x ξ (by rw [h0]; exact zero_le)
  · intro hx
    rw [hx]
    simp

private theorem lift_omegaOne : Ordinal.lift.{1} omegaOne = omegaOneAt.{1} := by
  unfold omegaOne omegaOneAt
  rw [Cardinal.lift_ord, Cardinal.lift_aleph, Ordinal.lift_one]

/-- The node `(β, e_β)` with `β < ω₁`, the initial part of the sequence. -/
private theorem mem_elem (e : Ordinal.{0} → Ordinal.{0} → ℕ) (he : IsLemma205Sequence e)
    (β : Ordinal.{0}) (hβ : β < omegaOne) :
    (β, fun ξ => if ξ < β then e β ξ else 0) ∈ tOmega1Set e := by
  refine ⟨hβ, fun ξ hξ => ?_, fun a ha b hb hab => ?_, ?_⟩
  · have hξ' : ¬ ξ < β := not_lt.2 hξ
    show (if ξ < β then e β ξ else 0) = 0
    simp [hξ']
  · have ha' : a < β := ha
    have hb' : b < β := hb
    have hab' : e β a = e β b := by
      simpa [ha', hb'] using hab
    exact (he.1 β hβ) ha hb hab'
  · refine Set.Finite.subset Set.finite_empty ?_
    rintro ξ ⟨hξ, hne⟩
    exact absurd (by simp [hξ]) hne

private noncomputable def elemT (e : Ordinal.{0} → Ordinal.{0} → ℕ) (he : IsLemma205Sequence e)
    (β : Ordinal.{0}) (hβ : β < omegaOne) : TOmega1 e :=
  ⟨(β, fun ξ => if ξ < β then e β ξ else 0), mem_elem e he β hβ⟩

private theorem tOmega1_height_aux (e : Ordinal.{0} → Ordinal.{0} → ℕ) (he : IsLemma205Sequence e) :
    OrderTree.height (tOmega1Lt e) = omegaOneAt := by
  unfold OrderTree.height
  apply le_antisymm
  · apply ciSup_le'
    intro x
    rw [treeOrderType_tOmega1 e he x, Order.add_one_le_iff, ← lift_omegaOne]
    exact Ordinal.lift_lt.2 (tOmega1_lt_omegaOne e x)
  · apply le_of_forall_lt
    intro γ hγ
    rw [← lift_omegaOne] at hγ
    obtain ⟨β, hβ, rfl⟩ := Ordinal.lt_lift_iff.1 hγ
    have hx : OrderTree.treeOrderType (tOmega1Lt e) (elemT e he β hβ) + 1 ≤
        ⨆ x : TOmega1 e, OrderTree.treeOrderType (tOmega1Lt e) x + 1 :=
      le_ciSup Ordinal.bddAbove_of_small (elemT e he β hβ)
    rw [treeOrderType_tOmega1 e he] at hx
    exact lt_of_lt_of_le (lt_add_one _) hx

/-! ### Branches -/

/-- A chain of nodes has countably many first coordinates, so it is countable. -/
private theorem branch_countable (e : Ordinal.{0} → Ordinal.{0} → ℕ) (b : Set (TOmega1 e))
    (hc : ∀ x ∈ b, ∀ y ∈ b, x ≠ y → tOmega1Lt e x y ∨ tOmega1Lt e y x) : b.Countable := by
  have agree : ∀ x ∈ b, ∀ y ∈ b, ∀ ξ, ξ < x.1.1 → ξ < y.1.1 → x.1.2 ξ = y.1.2 ξ := by
    intro x hx y hy ξ hxξ hyξ
    by_cases hxy : x = y
    · subst hxy
      rfl
    · rcases hc x hx y hy hxy with h | h
      · exact (((tOmega1Lt_iff e x y).1 h).2 ξ hxξ).symm
      · exact ((tOmega1Lt_iff e y x).1 h).2 ξ hyξ
  have hf : ∀ ξ : Ordinal.{0}, ∃ n : ℕ, ∀ x ∈ b, ξ < x.1.1 → x.1.2 ξ = n := by
    intro ξ
    by_cases h : ∃ x ∈ b, ξ < x.1.1
    · obtain ⟨x0, hx0, hξ0⟩ := h
      exact ⟨x0.1.2 ξ, fun y hy hξy => agree y hy x0 hx0 ξ hξy hξ0⟩
    · exact ⟨0, fun y hy hξy => absurd ⟨y, hy, hξy⟩ h⟩
  choose f hf using hf
  have hD : {ξ : Ordinal.{0} | ∃ x ∈ b, ξ < x.1.1}.Countable := by
    refine Set.countable_iff_exists_injOn.2 ⟨f, ?_⟩
    rintro ξ ⟨x, hx, hξx⟩ ζ ⟨y, hy, hζy⟩ hfξζ
    rcases le_total x.1.1 y.1.1 with hle | hle
    · have h1 := hf ξ y hy (hξx.trans_le hle)
      have h2 := hf ζ y hy hζy
      exact tOmega1_injOn e y (Set.mem_Iio.2 (hξx.trans_le hle)) (Set.mem_Iio.2 hζy)
        (h1.trans (hfξζ.trans h2.symm))
    · have h1 := hf ξ x hx hξx
      have h2 := hf ζ x hx (hζy.trans_le hle)
      exact tOmega1_injOn e x (Set.mem_Iio.2 hξx) (Set.mem_Iio.2 (hζy.trans_le hle))
        (h1.trans (hfξζ.trans h2.symm))
  have hW : {ξ : Ordinal.{0} | (∀ z ∈ b, z.1.1 ≤ ξ) ∧ ∃ x ∈ b, x.1.1 = ξ}.Subsingleton := by
    rintro a ⟨ha, x, hx, rfl⟩ c ⟨hc', y, hy, rfl⟩
    exact le_antisymm (hc' x hx) (ha y hy)
  have hS := hD.union hW.countable
  refine Set.MapsTo.countable_of_injOn (f := fun x : TOmega1 e => x.1.1)
    (t := {ξ : Ordinal.{0} | ∃ x ∈ b, ξ < x.1.1} ∪
      {ξ : Ordinal.{0} | (∀ z ∈ b, z.1.1 ≤ ξ) ∧ ∃ x ∈ b, x.1.1 = ξ}) ?_ ?_ hS
  · intro x hx
    by_cases h : ∃ y ∈ b, x.1.1 < y.1.1
    · obtain ⟨y, hy, hxy⟩ := h
      exact Set.mem_union_left _ ⟨y, hy, hxy⟩
    · exact Set.mem_union_right _
        ⟨fun z hz => not_lt.1 (fun hlt => h ⟨z, hz, hlt⟩), x, hx, rfl⟩
  · intro x hx y hy hxy
    by_contra hne
    rcases hc x hx y hy hne with h | h
    · exact ((tOmega1Lt_iff e x y).1 h).1.ne hxy
    · exact ((tOmega1Lt_iff e y x).1 h).1.ne' hxy

/-! ### Levels -/

/-- The set of finite pieces where a node departs from `e β`. -/
private def pTrace (e : Ordinal.{0} → Ordinal.{0} → ℕ) (β : Ordinal.{0})
    (f : Ordinal.{0} → ℕ) : Set (Ordinal.{0} × ℕ) :=
  (fun ξ => (ξ, f ξ)) '' {ξ | ξ < β ∧ f ξ ≠ e β ξ}

private theorem mem_pTrace_iff (e : Ordinal.{0} → Ordinal.{0} → ℕ) (β : Ordinal.{0})
    (f : Ordinal.{0} → ℕ) (ξ : Ordinal.{0}) (v : ℕ) :
    (ξ, v) ∈ pTrace e β f ↔ ξ < β ∧ f ξ ≠ e β ξ ∧ f ξ = v := by
  constructor
  · rintro ⟨ξ', ⟨h1, h2⟩, heq⟩
    simp only [Prod.mk.injEq] at heq
    obtain ⟨rfl, rfl⟩ := heq
    exact ⟨h1, h2, rfl⟩
  · rintro ⟨h1, h2, rfl⟩
    exact ⟨ξ, ⟨h1, h2⟩, rfl⟩

/-- A function vanishing from `β` on is determined by the finite pieces of its departures. -/
private theorem pTrace_inj (e : Ordinal.{0} → Ordinal.{0} → ℕ) (β : Ordinal.{0})
    (f g : Ordinal.{0} → ℕ) (hf : ∀ ξ, β ≤ ξ → f ξ = 0) (hg : ∀ ξ, β ≤ ξ → g ξ = 0)
    (h : pTrace e β f = pTrace e β g) : f = g := by
  funext ξ
  by_cases hξ : ξ < β
  · have hA : (ξ, f ξ) ∈ pTrace e β f ↔ (ξ, f ξ) ∈ pTrace e β g := by rw [h]
    have hB : (ξ, g ξ) ∈ pTrace e β f ↔ (ξ, g ξ) ∈ pTrace e β g := by rw [h]
    rw [mem_pTrace_iff, mem_pTrace_iff] at hA
    rw [mem_pTrace_iff, mem_pTrace_iff] at hB
    by_cases hfE : f ξ = e β ξ
    · have hgE : g ξ = e β ξ := by
        by_contra hgE
        exact (hB.2 ⟨hξ, hgE, rfl⟩).2.1 hfE
      rw [hfE, hgE]
    · exact (hA.1 ⟨hξ, hfE, rfl⟩).2.2.symm
  · rw [hf ξ (not_lt.1 hξ), hg ξ (not_lt.1 hξ)]

/-- The countable ordinals below a point of `ω₁`. -/
private theorem countable_Iio_of_lt_omegaOne {β : Ordinal.{0}} (h : β < omegaOne) :
    (Set.Iio β).Countable := by
  have hω : omegaOne = Ordinal.omega 1 := Cardinal.ord_aleph 1
  exact Cardinal.countable_Iio_of_lt_omega_one (by rw [← hω]; exact h)

/-- The departure data of the nodes on one level determine the nodes. -/
private theorem level_countable (e : Ordinal.{0} → Ordinal.{0} → ℕ) (he : IsLemma205Sequence e)
    (α : Ordinal.{1}) : (OrderTree.level (tOmega1Lt e) α).Countable := by
  rcases (OrderTree.level (tOmega1Lt e) α).eq_empty_or_nonempty with hemp | ⟨x0, hx0⟩
  · rw [hemp]
    exact Set.countable_empty
  · have hx0' : OrderTree.treeOrderType (tOmega1Lt e) x0 = α := hx0
    have hsame : ∀ y ∈ OrderTree.level (tOmega1Lt e) α, y.1.1 = x0.1.1 := by
      intro y hy
      have hy' : OrderTree.treeOrderType (tOmega1Lt e) y = α := hy
      rw [treeOrderType_tOmega1 e he] at hy' hx0'
      exact Ordinal.lift_inj.1 (hy'.trans hx0'.symm)
    have hcount : (Set.Iio x0.1.1 ×ˢ (Set.univ : Set ℕ)).Countable :=
      (countable_Iio_of_lt_omegaOne (tOmega1_lt_omegaOne e x0)).prod Set.countable_univ
    refine Set.MapsTo.countable_of_injOn (f := fun y : TOmega1 e => pTrace e x0.1.1 y.1.2)
      (t := {t | t.Finite ∧ t ⊆ Set.Iio x0.1.1 ×ˢ Set.univ})
      ?_ ?_ (Set.countable_ofPred_finite_subset hcount)
    · intro y hy
      have hyβ : y.1.1 = x0.1.1 := hsame y hy
      have hfin : {ξ | ξ < x0.1.1 ∧ y.1.2 ξ ≠ e x0.1.1 ξ}.Finite := by
        have := tOmega1_fin e y
        rw [hyβ] at this
        exact this
      show (pTrace e x0.1.1 y.1.2).Finite ∧ pTrace e x0.1.1 y.1.2 ⊆ Set.Iio x0.1.1 ×ˢ Set.univ
      refine ⟨?_, ?_⟩
      · unfold pTrace
        exact hfin.image _
      · rintro ⟨ξ, v⟩ hp
        exact ⟨((mem_pTrace_iff e x0.1.1 y.1.2 ξ v).1 hp).1, Set.mem_univ _⟩
    · intro y hy z hz hPyz
      have hyβ : y.1.1 = x0.1.1 := hsame y hy
      have hzβ : z.1.1 = x0.1.1 := hsame z hz
      have hfun : y.1.2 = z.1.2 := pTrace_inj e x0.1.1 y.1.2 z.1.2
        (fun ξ hξ => tOmega1_zero_out e y ξ (by rw [hyβ]; exact hξ))
        (fun ξ hξ => tOmega1_zero_out e z ξ (by rw [hzβ]; exact hξ)) hPyz
      exact tOmega1_ext e y z (Prod.ext (hyβ.trans hzβ.symm) hfun)

/-- Halbeisen 20.S.t_omega1_aronszajn. For the sequence of Lemma 20.5, `(T_ω₁, <)` is a tree. -/
theorem tOmega1_isOrderTree (e : Ordinal.{0} → Ordinal.{0} → ℕ) (he : IsLemma205Sequence e) :
    OrderTree.IsOrderTree (tOmega1Lt e) :=
  ⟨isStrictOrder_tOmega1 e, fun x => predWO e x, hasRoot_tOmega1 e he⟩

/-- Halbeisen 20.S.t_omega1_aronszajn. For the sequence of Lemma 20.5, the tree `(T_ω₁, <)` has
height `ω₁`. -/
theorem tOmega1_height (e : Ordinal.{0} → Ordinal.{0} → ℕ) (he : IsLemma205Sequence e) :
    OrderTree.height (tOmega1Lt e) = omegaOneAt :=
  tOmega1_height_aux e he

/-- Halbeisen 20.S.t_omega1_aronszajn. For the sequence of Lemma 20.5, every branch of `(T_ω₁, <)` is
countable. -/
theorem tOmega1_branches_countable (e : Ordinal.{0} → Ordinal.{0} → ℕ) (he : IsLemma205Sequence e) :
    ∀ b : Set (TOmega1 e), OrderTree.IsBranch (tOmega1Lt e) b →
      OrderTree.IsCountableBranch (tOmega1Lt e) b := by
  have _he' : IsLemma205Sequence e := he
  intro b hb
  have hc : ∀ x ∈ b, ∀ y ∈ b, x ≠ y → tOmega1Lt e x y ∨ tOmega1Lt e y x := hb.1
  exact (OrderTree.isCountableBranch_iff_countable ⟨isWellOrder_of_linear e b hc, rfl⟩).2
    (branch_countable e b hc)

/-- Halbeisen 20.S.t_omega1_aronszajn. For the sequence of Lemma 20.5, every level of `(T_ω₁, <)` is
countable. -/
theorem tOmega1_levels_countable (e : Ordinal.{0} → Ordinal.{0} → ℕ) (he : IsLemma205Sequence e) :
    ∀ α : Ordinal.{1}, (OrderTree.level (tOmega1Lt e) α).Countable :=
  fun α => level_countable e he α

end Halbeisen
