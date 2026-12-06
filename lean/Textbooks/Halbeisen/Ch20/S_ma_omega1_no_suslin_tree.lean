/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch20

/-!
# Halbeisen 20.S.ma_omega1_no_suslin_tree: Martin's Axiom for ℵ₁ excludes Suslin trees

This unnumbered remark of Chapter 20 says that Martin's Axiom for ℵ₁ implies that there is no Suslin
tree. It is stated for trees in the universe `u`, through the glossary's `OrderTree.IsSuslinTree`
(including the root requirement of the chapter) and the glossary's `MAκ` at the cardinal `ℵ₁`,
which is taken as an explicit hypothesis. The remark is a claim the book makes in passing, with
its own proof route through Lemma 20.2 and Proposition 20.3 (items 20.2 and 20.3), and this file
does not restate those items. Nothing in the item is deferred, and no hypothesis is added beyond
the glossary's form of Martin's Axiom.

The proof follows the book's idea: force with the tree itself and meet ℵ₁ dense sets, one for each
level, so that a generic filter is an uncountable chain, which no Suslin tree has. A Suslin tree need
not have extensions of every height, so the forcing is restricted to the nodes that have extensions
of every height below `ω₁`; the argument that these nodes are dense is carried out in full.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open scoped Cardinal
open OrderTree

universe u

section Helpers

variable {T : Type u}

/-- The tree order with equality added: `maLe lt x y` says that `y` is `x` or lies above it. -/
private def maLe (lt : T → T → Prop) (x y : T) : Prop := x = y ∨ lt x y

private theorem maLe_trans {lt : T → T → Prop} (htr : ∀ a b c, lt a b → lt b c → lt a c)
    {a b c : T} (h1 : maLe lt a b) (h2 : maLe lt b c) : maLe lt a c := by
  rcases h1 with rfl | h1
  · exact h2
  rcases h2 with rfl | h2
  · exact Or.inr h1
  exact Or.inr (htr _ _ _ h1 h2)

/-- The preorder on a type `P` pulled back along a map `f` to the tree order. -/
abbrev maForcing {P : Type} {lt : T → T → Prop} (htr : ∀ a b c, lt a b → lt b c → lt a c)
    (f : P → T) : Preorder P where
  le p q := maLe lt (f p) (f q)
  le_refl _ := Or.inl rfl
  le_trans _ _ _ h1 h2 := maLe_trans htr h1 h2

/-- The order type of the predecessors of `x` is strictly below that of any element above `x`. -/
private theorem maOt_lt {lt : T → T → Prop} (hso : IsStrictOrder T lt)
    (hwo : ∀ x : T, IsWellOrder {y // lt y x} (fun a b => lt a.1 b.1)) {x y : T} (h : lt x y) :
    treeOrderType lt x < treeOrderType lt y := by
  have htr : ∀ a b c, lt a b → lt b c → lt a c := fun a b c => hso.trans a b c
  have := hwo y
  have key : Ordinal.typein (fun a b : {z // lt z y} => lt a.1 b.1) ⟨x, h⟩ = treeOrderType lt x := by
    rw [treeOrderType_eq lt x (hwo x), ← Ordinal.type_subrel]
    exact RelIso.ordinalType_congr
      { toFun := fun z => ⟨z.1.1, z.2⟩
        invFun := fun z => ⟨⟨z.1, htr _ _ _ z.2 h⟩, z.2⟩
        left_inv := fun _ => rfl
        right_inv := fun _ => rfl
        map_rel_iff' := Iff.rfl }
  rw [treeOrderType_eq lt y (hwo y), ← key]
  exact Ordinal.typein_lt_type _ _

/-- Two elements below a common element are comparable in the tree order. -/
private theorem maLe_comparable {lt : T → T → Prop}
    (hwo : ∀ x : T, IsWellOrder {y // lt y x} (fun a b => lt a.1 b.1)) {a b c : T}
    (ha : maLe lt a c) (hb : maLe lt b c) : a = b ∨ lt a b ∨ lt b a := by
  rcases ha with ha | ha <;> rcases hb with hb | hb
  · exact Or.inl (ha.trans hb.symm)
  · exact Or.inr (Or.inr (by rw [ha]; exact hb))
  · exact Or.inr (Or.inl (by rw [hb]; exact ha))
  · have := hwo c
    rcases trichotomous_of (fun x y : {y // lt y c} => lt x.1 y.1) ⟨a, ha⟩ ⟨b, hb⟩ with h | h | h
    · exact Or.inr (Or.inl h)
    · exact Or.inl (congrArg Subtype.val h)
    · exact Or.inr (Or.inr h)

/-- A countable set of nodes admits a labelling into `ℕ` that is injective on the set. -/
private theorem maExists_injOn {S : Set T} (hS : S.Countable) :
    ∃ f : T → ℕ, Set.InjOn f S := by
  have : Countable S := hS.to_subtype
  obtain ⟨g, hg⟩ := Countable.exists_injective_nat S
  classical
  refine ⟨fun x => if h : x ∈ S then g ⟨x, h⟩ else 0, fun x hx y hy hxy => ?_⟩
  have hxy' : g ⟨x, hx⟩ = g ⟨y, hy⟩ := by simpa [hx, hy] using hxy
  exact congrArg Subtype.val (hg hxy')

/-- A countable set of ordinals below `ω₁` is bounded below `ω₁`. -/
private theorem maExists_bound {S : Set Ordinal.{u}} (hS : S.Countable)
    (hO : ∀ s ∈ S, s < omegaOneAt.{u}) : ∃ σ < omegaOneAt.{u}, ∀ s ∈ S, s ≤ σ := by
  have : Countable S := hS.to_subtype
  have hcard : Cardinal.lift.{u} #S < (Ordinal.lift.{u+1} omegaOneAt.{u}).cof := by
    rw [← Ordinal.lift_cof]
    unfold omegaOneAt
    rw [Cardinal.isRegular_aleph_one.cof_ord, Cardinal.lift_aleph, Ordinal.lift_one]
    have h1 : Cardinal.lift.{u} #S ≤ Cardinal.lift.{u} Cardinal.aleph0 :=
      Cardinal.lift_le.2 Cardinal.mk_le_aleph0
    rw [Cardinal.lift_aleph0] at h1
    exact lt_of_le_of_lt h1 Cardinal.aleph0_lt_aleph_one
  have hlt := Ordinal.lift_iSup_lt_of_lt_cof hcard (fun i : S => hO i.1 i.2)
  have hbdd : BddAbove (Set.range fun i : S => (i : Ordinal.{u})) := by
    show BddAbove (Set.range Subtype.val)
    rw [Subtype.range_coe]
    exact Ordinal.bddAbove_of_small
  refine ⟨⨆ i : S, (i : Ordinal.{u}), hlt, fun s hs => ?_⟩
  exact le_ciSup hbdd (⟨s, hs⟩ : S)

end Helpers

section Tree

variable {T : Type u} {lt : T → T → Prop}

/-- Every node of a tree has order type below `ω₁`. -/
private theorem maOt_lt_O (hT : IsSuslinTree lt) (x : T) :
    treeOrderType lt x < omegaOneAt.{u} := by
  have h1 : treeOrderType lt x + 1 ≤ height lt := le_ciSup Ordinal.bddAbove_of_small x
  rw [hT.2.1] at h1
  exact Order.add_one_le_iff.mp h1

/-- Every level below `ω₁` is non-empty. -/
private theorem maExists_lev (hT : IsSuslinTree lt) {α : Ordinal.{u}} (hα : α < omegaOneAt.{u}) :
    ∃ y, treeOrderType lt y = α := by
  by_contra hne
  push Not at hne
  have hempty : level lt α = ∅ := by
    ext y
    simp only [level, Set.mem_ofPred_eq, Set.mem_empty_iff_false, iff_false]
    exact hne y
  have h1 : α ∈ {β : Ordinal.{u} | level lt β = ∅} := hempty
  have h2 := csInf_le' h1
  rw [← height_eq_sInf hT.1, hT.2.1] at h2
  exact absurd hα (not_lt.mpr h2)

/-- The levels of a Suslin tree are antichains, hence countable. -/
private theorem maLevel_countable (hT : IsSuslinTree lt) (α : Ordinal.{u}) :
    (level lt α).Countable := by
  apply hT.2.2.2
  refine (isAntichain_book_def lt _).2 fun x hx y hy _ => ?_
  have hx' : treeOrderType lt x = α := hx
  have hy' : treeOrderType lt y = α := hy
  constructor
  · intro h
    have := maOt_lt hT.1.1 hT.1.2.1 h
    rw [hx', hy'] at this
    exact lt_irrefl _ this
  · intro h
    have := maOt_lt hT.1.1 hT.1.2.1 h
    rw [hx', hy'] at this
    exact lt_irrefl _ this

/-- The root is below every node. -/
private theorem maRoot_le (hT : IsSuslinTree lt) {r : T} (hr : level lt 0 = {r}) (y : T) :
    maLe lt r y := by
  have htr : ∀ a b c, lt a b → lt b c → lt a c := fun a b c => hT.1.1.trans a b c
  by_cases hyr : y = r
  · exact Or.inl hyr.symm
  refine Or.inr ?_
  have hne : treeOrderType lt y ≠ 0 := by
    intro h0
    have hmem : y ∈ level lt 0 := h0
    rw [hr] at hmem
    exact hyr (Set.mem_singleton_iff.mp hmem)
  have hex : ∃ z, lt z y := by
    by_contra hno
    push Not at hno
    apply hne
    have := hT.1.2.1 y
    have : IsEmpty {z // lt z y} := ⟨fun ⟨z, hz⟩ => hno z hz⟩
    rw [treeOrderType_eq lt y (hT.1.2.1 y)]
    exact Ordinal.type_of_isEmpty _
  obtain ⟨z, hz⟩ := hex
  obtain ⟨⟨w, hwy⟩, -, hmin⟩ :=
    WellFounded.has_min (hT.1.2.1 y).wf Set.univ ⟨⟨z, hz⟩, trivial⟩
  have hw0 : treeOrderType lt w = 0 := by
    have := hT.1.2.1 w
    rw [treeOrderType_eq lt w (hT.1.2.1 w)]
    have : IsEmpty {v // lt v w} :=
      ⟨fun ⟨v, hv⟩ => hmin ⟨v, htr v w y hv hwy⟩ (Set.mem_univ _) hv⟩
    exact Ordinal.type_of_isEmpty _
  have hwr : w ∈ level lt 0 := hw0
  rw [hr] at hwr
  rw [Set.mem_singleton_iff.mp hwr] at hwy
  exact hwy

/-- A node is alive when it has extensions of arbitrarily large order type below `ω₁`. -/
private def maAlive (lt : T → T → Prop) (x : T) : Prop :=
  ∀ β : Ordinal.{u}, β < omegaOneAt.{u} → ∃ y, maLe lt x y ∧ β < treeOrderType lt y

/-- The root of a Suslin tree is alive. -/
private theorem maAlive_root (hT : IsSuslinTree lt) {r : T} (hr : level lt 0 = {r}) :
    maAlive lt r := by
  intro β hβ
  have hlim : Order.IsSuccLimit omegaOneAt.{u} :=
    Cardinal.isSuccLimit_ord Cardinal.aleph0_lt_aleph_one.le
  obtain ⟨y, hy⟩ := maExists_lev hT (hlim.succ_lt hβ)
  refine ⟨y, maRoot_le hT hr y, ?_⟩
  rw [hy]
  exact Order.lt_succ β

/-- Every alive node has alive extensions of every height below `ω₁`: the alive nodes are dense
above each alive node. -/
private theorem maAlive_dense (hT : IsSuslinTree lt) {p : T} (hp : maAlive lt p)
    (β : Ordinal.{u}) (hβ : β < omegaOneAt.{u}) :
    ∃ q, maAlive lt q ∧ maLe lt p q ∧ β < treeOrderType lt q := by
  have htr : ∀ a b c, lt a b → lt b c → lt a c := fun a b c => hT.1.1.trans a b c
  by_contra H
  push Not at H
  -- Each node above `p` of height above `β` that is not alive has a bound on its heights.
  have hcl : ∀ y, maLe lt p y → β < treeOrderType lt y → ¬ maAlive lt y :=
    fun y hpy hβy hal => absurd (H y hal hpy) (not_le.mpr hβy)
  -- Every such node lies above a minimal such node.
  have claim2 : ∀ α : Ordinal.{u}, ∀ y : T, maLe lt p y → β < treeOrderType lt y →
      treeOrderType lt y = α → ∃ m, maLe lt p m ∧ β < treeOrderType lt m ∧
        (∀ z, maLe lt p z → β < treeOrderType lt z → ¬ lt z m) ∧ maLe lt m y := by
    intro α
    induction' α using WellFoundedLT.induction with α ih
    intro y hpy hβy hα
    by_cases hmin : ∀ z, maLe lt p z → β < treeOrderType lt z → ¬ lt z y
    · exact ⟨y, hpy, hβy, hmin, Or.inl rfl⟩
    · push Not at hmin
      obtain ⟨z, hpz, hβz, hzy⟩ := hmin
      have hlt : treeOrderType lt z < α := by
        rw [← hα]
        exact maOt_lt hT.1.1 hT.1.2.1 hzy
      obtain ⟨m, hpm, hβm, hmmin, hmz⟩ := ih _ hlt z hpz hβz rfl
      exact ⟨m, hpm, hβm, hmmin, maLe_trans htr hmz (Or.inr hzy)⟩
  -- The minimal such nodes form a countable antichain.
  let M : Set T := {m | (maLe lt p m ∧ β < treeOrderType lt m) ∧
    ∀ z, maLe lt p z → β < treeOrderType lt z → ¬ lt z m}
  have hanti : IsAntichain lt M := by
    refine (isAntichain_book_def lt M).2 fun x hx y hy _ => ⟨fun h => ?_, fun h => ?_⟩
    · exact hy.2 x hx.1.1 hx.1.2 h
    · exact hx.2 y hy.1.1 hy.1.2 h
  have hMc : M.Countable := hT.2.2.2 M hanti
  have := hMc.to_subtype
  -- Each minimal node is not alive, so it has a bound on the heights above it.
  have hbd : ∀ m : M, ∃ b : Ordinal.{u}, b < omegaOneAt.{u} ∧
      ∀ y, maLe lt m.1 y → treeOrderType lt y ≤ b := by
    rintro ⟨m, hm⟩
    have hnot : ¬ maAlive lt m := hcl m hm.1.1 hm.1.2
    unfold maAlive at hnot
    push Not at hnot
    obtain ⟨b, hb, hb'⟩ := hnot
    exact ⟨b, hb, hb'⟩
  choose bd hbO hbdle using hbd
  obtain ⟨σ, hσ, hσb⟩ := maExists_bound (Set.countable_range bd)
    (by rintro _ ⟨m, rfl⟩; exact hbO m)
  obtain ⟨y, hpy, hyl⟩ := hp (max σ β) (max_lt hσ hβ)
  have hβy : β < treeOrderType lt y := lt_of_le_of_lt (le_max_right σ β) hyl
  have hσy : σ < treeOrderType lt y := lt_of_le_of_lt (le_max_left σ β) hyl
  obtain ⟨m, hpm, hβm, hmmin, hmy⟩ := claim2 _ y hpy hβy rfl
  have hmM : m ∈ M := ⟨⟨hpm, hβm⟩, hmmin⟩
  have h1 := hbdle ⟨m, hmM⟩ y hmy
  have h2 := hσb (bd ⟨m, hmM⟩) ⟨⟨m, hmM⟩, rfl⟩
  exact absurd (h1.trans h2) (not_le.mpr hσy)

end Tree

section Forcing

variable {T : Type u} {lt : T → T → Prop}

/-- The countable-level cardinality bound: a Suslin tree has at most `ℵ₁` nodes. -/
private theorem maCard_le (hT : IsSuslinTree lt) : #T ≤ Cardinal.aleph.{u} 1 := by
  choose F hF using fun α : Ordinal.{u} => maExists_injOn (maLevel_countable hT α)
  have hψ : Function.Injective (fun x : T =>
      ((⟨treeOrderType lt x, maOt_lt_O hT x⟩ : Set.Iio (omegaOneAt.{u})), F (treeOrderType lt x) x)) := by
    intro x y hxy
    simp only [Prod.mk.injEq, Subtype.mk.injEq] at hxy
    obtain ⟨h1, h2⟩ := hxy
    rw [← h1] at h2
    exact hF _ (show x ∈ level lt (treeOrderType lt x) from rfl)
      (show y ∈ level lt (treeOrderType lt x) from h1.symm) h2
  have hO : Ordinal.card omegaOneAt.{u} = Cardinal.aleph.{u} 1 := Cardinal.card_ord _
  have h := Cardinal.lift_mk_le_lift_mk_of_injective hψ
  have key : Cardinal.lift.{u+1} #T ≤ Cardinal.lift.{u+1} (Cardinal.aleph.{u} 1) := by
    refine h.trans ?_
    rw [Cardinal.mk_prod, Ordinal.cardinalMk_Iio, hO, Cardinal.mk_nat, Cardinal.lift_aleph0]
    simp only [Cardinal.lift_lift, Cardinal.lift_mul, Cardinal.lift_aleph0]
    have h1 : Cardinal.lift.{u+1} (Cardinal.aleph0.{u}) ≤ Cardinal.lift.{u+1} (Cardinal.aleph.{u} 1) :=
      Cardinal.lift_le.2 (Cardinal.aleph0_lt_aleph_one.{u}).le
    rw [Cardinal.lift_aleph0] at h1
    exact le_of_eq (Cardinal.mul_eq_left h1 h1 (Cardinal.aleph0_pos).ne')
  exact Cardinal.lift_le.1 key

/-- The tree is small, so that its nodes can be transported into `Type`. -/
private theorem maSmall (hT : IsSuslinTree lt) : Small.{0} T := by
  apply Cardinal.small_of_lift_mk_le_lift (c := Cardinal.aleph.{0} 1)
  rw [Cardinal.lift_uzero, Cardinal.lift_aleph, Ordinal.lift_one]
  exact maCard_le hT

/-- The poset of alive nodes, as a type in `Type`. -/
abbrev maPoset (lt : T → T → Prop) [Small.{0} T] : Type :=
  {a : Shrink.{0} T // maAlive lt ((equivShrink.{0} T).symm a)}

end Forcing

section Main

variable {T : Type u}

/-- Martin's Axiom for `ℵ₁` excludes a Suslin tree. The alive nodes of the tree form a ccc poset
(its forcing antichains are antichains of the tree); for each level `β < ω₁` the nodes above level
`β` are an open dense set; a generic filter is then a chain meeting unboundedly many levels, which
lies in a countable branch, a contradiction. -/
private theorem maNoSuslin (h : MAκ (Cardinal.aleph 1)) {lt : T → T → Prop}
    (hT : IsSuslinTree lt) : False := by
  have hso : IsStrictOrder T lt := hT.1.1
  have hwo := hT.1.2.1
  have htr : ∀ a b c, lt a b → lt b c → lt a c := fun a b c => hso.trans a b c
  obtain ⟨r, hr⟩ : ∃ r : T, level lt 0 = {r} := hT.1.2.2
  have hSmall : Small.{0} T := maSmall hT
  obtain ⟨g, hg⟩ : ∃ g : maPoset lt → T, ∀ p, g p = (equivShrink.{0} T).symm p.1 :=
    ⟨_, fun p => rfl⟩
  have hginj : Function.Injective g := fun p q hpq =>
    Subtype.ext ((equivShrink.{0} T).symm.injective (by rw [← hg, ← hg]; exact hpq))
  let _ : Preorder (maPoset lt) := maForcing htr g
  have hne : Nonempty (maPoset lt) :=
    ⟨⟨equivShrink.{0} T r, by simpa using maAlive_root hT hr⟩⟩
  -- The dense sets: the nodes above level `β`.
  obtain ⟨D, hD⟩ : ∃ D : Set (Set (maPoset lt)),
      D = Set.range (fun β : Set.Iio omegaOneAt.{u} =>
        {p : maPoset lt | β.1 < treeOrderType lt (g p)}) := ⟨_, rfl⟩
  have hDmem : ∀ β : Set.Iio omegaOneAt.{u}, {p : maPoset lt | β.1 < treeOrderType lt (g p)} ∈ D := by
    intro β
    rw [hD]
    exact Set.mem_range_self β
  have hDforall : ∀ d ∈ D, IsUpperSet d ∧ IsCofinal d := by
    intro d hd
    rw [hD] at hd
    obtain ⟨β, rfl⟩ := hd
    refine ⟨?_, ?_⟩
    · intro a b hab ha
      have ha' : β.1 < treeOrderType lt (g a) := ha
      show β.1 < treeOrderType lt (g b)
      rcases hab with h' | h'
      · rw [← h']
        exact ha'
      · exact lt_trans ha' (maOt_lt hso hwo h')
    · intro a
      have haA : maAlive lt (g a) := by
        rw [hg]
        exact a.2
      obtain ⟨q, hq, hpq, hβq⟩ := maAlive_dense hT haA β.1 β.2
      have hqa : maAlive lt ((equivShrink.{0} T).symm ((equivShrink.{0} T) q)) := by
        simpa using hq
      have hgb : g ⟨(equivShrink.{0} T) q, hqa⟩ = q := by
        rw [hg]
        simp
      refine ⟨⟨(equivShrink.{0} T) q, hqa⟩, ?_, ?_⟩
      · show β.1 < treeOrderType lt (g ⟨(equivShrink.{0} T) q, hqa⟩)
        rw [hgb]
        exact hβq
      · show maLe lt (g a) (g ⟨(equivShrink.{0} T) q, hqa⟩)
        rw [hgb]
        exact hpq
  -- The dense sets are indexed by `ω₁`, so there are at most `ℵ₁` of them.
  have hcardD : #D ≤ Cardinal.aleph.{0} 1 := by
    have h1 := Cardinal.mk_range_le_lift
      (f := fun β : Set.Iio omegaOneAt.{u} => ({p : maPoset lt | β.1 < treeOrderType lt (g p)} : Set (maPoset lt)))
    have hO : Ordinal.card omegaOneAt.{u} = Cardinal.aleph.{u} 1 := Cardinal.card_ord _
    rw [← hD, Ordinal.cardinalMk_Iio, hO] at h1
    have h3 : Cardinal.lift.{0, u+1} (Cardinal.lift.{u+1, u} (Cardinal.aleph.{u} 1)) =
        Cardinal.lift.{u+1} (Cardinal.aleph.{0} 1) := by
      simp [Cardinal.lift_aleph]
    exact Cardinal.lift_le.1 (h1.trans (le_of_eq h3))
  -- The poset of alive nodes satisfies the countable chain condition.
  have hccc : CCC (maPoset lt) := by
    intro A hA
    have hanti : IsAntichain lt (g '' A) := by
      refine (isAntichain_book_def lt _).2 fun x hx y hy hxy => ?_
      obtain ⟨p, hp, rfl⟩ := hx
      obtain ⟨q, hq, rfl⟩ := hy
      have hpq : p ≠ q := fun e => hxy (by rw [e])
      constructor
      · intro hlt
        exact hA p hp q hq hpq ⟨q, Or.inr hlt, Or.inl rfl⟩
      · intro hlt
        exact hA q hq p hp (Ne.symm hpq) ⟨p, Or.inr hlt, Or.inl rfl⟩
    exact Set.Countable.mono (Set.subset_preimage_image g A)
      ((hT.2.2.2 _ hanti).preimage hginj)
  obtain ⟨G, ⟨⟨-, hdir, -⟩, hmeet⟩⟩ := h (maPoset lt) hccc D hDforall hcardD
  -- Any two elements of the generic filter are comparable.
  have hcomp : ∀ x ∈ G, ∀ y ∈ G, g x = g y ∨ lt (g x) (g y) ∨ lt (g y) (g x) := by
    intro x hx y hy
    obtain ⟨z, _, hxz, hyz⟩ := hdir x hx y hy
    exact maLe_comparable hwo (a := g x) (b := g y) (c := g z) hxz hyz
  have hlin : IsLinearSubset lt (g '' G) := by
    rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩ hne'
    rcases hcomp x hx y hy with e | h' | h'
    · exact absurd e hne'
    · exact Or.inl h'
    · exact Or.inr h'
  -- The image of `G` extends to a maximal linear subset, which is a branch.
  have H : ∀ c ⊆ {s : Set T | IsLinearSubset lt s}, IsChain (· ⊆ ·) c → c.Nonempty →
      ∃ ub ∈ {s : Set T | IsLinearSubset lt s}, ∀ s ∈ c, s ⊆ ub := by
    intro c hc hchain _
    have lin : ∀ s ∈ c, IsLinearSubset lt s := fun s hs => hc hs
    refine ⟨⋃₀ c, ?_, fun s hs => Set.subset_sUnion_of_mem hs⟩
    show IsLinearSubset lt (⋃₀ c)
    intro x hx y hy hxy
    obtain ⟨s1, hs1, hxs1⟩ := hx
    obtain ⟨s2, hs2, hys2⟩ := hy
    rcases hchain.total hs1 hs2 with h12 | h21
    · exact lin s2 hs2 x (h12 hxs1) y hys2 hxy
    · exact lin s1 hs1 x hxs1 y (h21 hys2) hxy
  obtain ⟨m, hm_sub, hm_max⟩ :=
    zorn_subset_nonempty {s : Set T | IsLinearSubset lt s} H (g '' G) hlin
  have hBr : IsBranch lt m := ⟨hm_max.1, fun c hc hmc => hm_max.2 hc hmc⟩
  obtain ⟨α, hα, hcnt⟩ := hT.2.2.1 m hBr
  have hmc : m.Countable := (countable_Iio_iff_of_isBranchLength hα).1 hcnt
  have hGc : (g '' G).Countable := hmc.mono hm_sub
  -- The levels met by `G` are countable, hence bounded below `ω₁`.
  have hSc : ((fun x : T => treeOrderType lt x) '' (g '' G)).Countable := hGc.image _
  have hSlt : ∀ s ∈ (fun x : T => treeOrderType lt x) '' (g '' G), s < omegaOneAt.{u} := by
    rintro _ ⟨x, _, rfl⟩
    exact maOt_lt_O hT x
  obtain ⟨σ, hσ, hσb⟩ := maExists_bound hSc hSlt
  obtain ⟨x, hxG, hxd⟩ := hmeet _ (hDmem ⟨σ, hσ⟩)
  have hxS : treeOrderType lt (g x) ∈ (fun x : T => treeOrderType lt x) '' (g '' G) :=
    ⟨g x, ⟨x, hxG, rfl⟩, rfl⟩
  exact absurd (hσb _ hxS) (not_le.mpr hxd)

end Main

/-- Halbeisen 20.S.ma_omega1_no_suslin_tree. Under Martin's Axiom for ℵ₁ there is no Suslin tree:
no tree on a type in universe `u` satisfies `OrderTree.IsSuslinTree`. -/
theorem no_suslinTree_of_maKappa_aleph_one (h : MAκ (Cardinal.aleph 1)) :
    ¬ ∃ (T : Type u) (lt : T → T → Prop), OrderTree.IsSuslinTree lt := by
  rintro ⟨T, lt, hT⟩
  exact maNoSuslin h hT

end Halbeisen
