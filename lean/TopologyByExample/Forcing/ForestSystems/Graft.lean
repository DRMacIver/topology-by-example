/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ForestSystems.Grow
import Mathlib.Order.Filter.Finite
import Mathlib.Order.Filter.AtTopBot.Basic

/-!
# Grafting systems of nodes

We keep the levels of a system up to a given one and continue it by finitely many given systems
whose roots are above the nodes of this level. Each system stronger than the result has a part
which is stronger than one of the given systems.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.CompactLSpaces

variable {T R F C G p q r E E' a a' b x y : ZFSet.{u}} {D : ZFSet.{u} → Prop}
  {c h i j k l m n : ℕ}

/-- The system `G` has the levels of `F` up to `h`, followed by those of the elements of `C`. -/
structure IsGraft (F : ZFSet.{u}) (h : ℕ) (C G : ZFSet.{u}) : Prop where
  shape : ∀ z ∈ G, ∃ j E a, z = ZFSet.pair (zfNat j) (ZFSet.pair E a)
  nd : ∀ {j E a}, Nd G j E a ↔ (j ≤ h ∧ Nd F j E a) ∨ ∃ i, j = h + 1 + i ∧ ∃ q ∈ C, Nd q i E a

/-- The systems in `C`, in which the same elements occur, can be grafted onto the level `h`
of `F`. -/
structure Grafts (T R F : ZFSet.{u}) (h : ℕ) (C : ZFSet.{u}) (D : ZFSet.{u} → Prop) : Prop where
  base : IsSys T R F
  sys : ∀ q ∈ C, IsSys T R q
  fin : {q | q ∈ C}.Finite
  dom : ∀ q ∈ C, ∀ x, InDom q x ↔ D x
  dom_base : ∀ x, InDom F x → D x
  link : ∀ q ∈ C, ∀ E a, Nd q 0 E a → ∃ E' a', Nd F h E' a' ∧ Above E' a' E a
  apart : ∀ q ∈ C, ∀ q' ∈ C, ∀ E a E' a', Nd q 0 E a → Nd q' 0 E' a' →
    (∀ x ∈ E, x ∈ E' → (x ∈ a ↔ x ∈ a')) → q = q'
  next : ∀ E a, Nd F h E a → ∃ q ∈ C, ∃ E' a', Nd q 0 E' a' ∧ Above E a E' a'

namespace IsGraft

variable (hF : Grafts T R F h C D) (hG : IsGraft F h C G)

include hG

theorem low (hj : j ≤ h) : Nd G j E a ↔ Nd F j E a :=
  hG.nd.trans ⟨fun h' ↦ h'.elim And.right fun ⟨i, hi, _⟩ ↦ by omega, fun h' ↦ .inl ⟨hj, h'⟩⟩

theorem high : Nd G (h + 1 + i) E a ↔ ∃ q ∈ C, Nd q i E a := by
  refine hG.nd.trans ⟨fun h' ↦ ?_, fun h' ↦ .inr ⟨i, rfl, h'⟩⟩
  rcases h' with ⟨h', -⟩ | ⟨i', hi, h'⟩
  · omega
  · obtain rfl : i = i' := by omega
    exact h'

include hF

/-- The elements which occur in the new system. -/
theorem inDom_iff : InDom G x ↔ D x := by
  constructor
  · rintro ⟨j, E, a, hn, hx⟩
    rcases hG.nd.mp hn with ⟨-, hn⟩ | ⟨i, -, q, hq, hn⟩
    exacts [hF.dom_base x (hn.inDom hx), (hF.dom q hq x).mp (hn.inDom hx)]
  · intro hx
    obtain ⟨E, a, hn⟩ := hF.base.exists_nd h
    obtain ⟨q, hq, -⟩ := hF.next E a hn
    obtain ⟨j, E, a, hn, hx⟩ := (hF.dom q hq x).mpr hx
    exact ⟨_, E, a, hG.high.mpr ⟨q, hq, hn⟩, hx⟩

omit hF in
/-- The norms on the lower levels. -/
theorem norm_low (hj : j < h) (hn : Norm T R F n j E a) : Norm T R G n j E a := fun Y hY hc ↦ by
  obtain ⟨E', a', h', ha⟩ := hn Y hY hc
  exact ⟨E', a', (hG.low (Nat.succ_le_of_lt hj)).mpr h', ha⟩

omit hF in
/-- The norms on the level of the graft. -/
theorem norm_mid (hn : ∀ Y : Set ZFSet.{u}, (∀ y ∈ Y, y ∈ T) → Y.encard ≤ n → ∃ q ∈ C, ∃ E' a',
    Nd q 0 E' a' ∧ Above E a E' a' ∧ Off R a' E Y) : Norm T R G n h E a := fun Y hY hc ↦ by
  obtain ⟨q, hq, E', a', h', ha⟩ := hn Y hY hc
  exact ⟨E', a', hG.high (i := 0).mpr ⟨q, hq, h'⟩, ha⟩

omit hF in
/-- The norms on the upper levels. -/
theorem norm_high (hq : q ∈ C) (hn : Norm T R q n i E a) : Norm T R G n (h + 1 + i) E a :=
  fun Y hY hc ↦ by
    obtain ⟨E', a', h', ha⟩ := hn Y hY hc
    exact ⟨E', a', hG.high (i := i + 1).mpr ⟨q, hq, h'⟩, ha⟩

/-- **Grafting.** The new system is a system of nodes. -/
theorem isSys : IsSys T R G where
  shape := hG.shape
  sub {j E a} hn := by
    rcases hG.nd.mp hn with ⟨-, hn⟩ | ⟨i, -, q, hq, hn⟩
    exacts [hF.base.sub hn, (hF.sys q hq).sub hn]
  fin {j E a} hn := by
    rcases hG.nd.mp hn with ⟨-, hn⟩ | ⟨i, -, q, hq, hn⟩
    exacts [hF.base.fin hn, (hF.sys q hq).fin hn]
  mem {j E a} hn := by
    rcases hG.nd.mp hn with ⟨-, hn⟩ | ⟨i, -, q, hq, hn⟩
    exacts [hF.base.mem hn, (hF.sys q hq).mem hn]
  anti {j E a} hn := by
    rcases hG.nd.mp hn with ⟨-, hn⟩ | ⟨i, -, q, hq, hn⟩
    exacts [hF.base.anti hn, (hF.sys q hq).anti hn]
  root := by
    simp only [hG.low (Nat.zero_le h)]
    exact hF.base.root
  level j := by
    rcases le_or_gt j h with hj | hj
    · simp only [hG.low hj]
      exact hF.base.level j
    · obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_le (Nat.succ_le_of_lt hj)
      refine (Set.Finite.biUnion hF.fin fun q hq ↦ (hF.sys q hq).level i).subset ?_
      rintro _ ⟨E, a, rfl, hn⟩
      obtain ⟨q, hq, hn⟩ := hG.high.mp hn
      exact Set.mem_biUnion hq ⟨E, a, rfl, hn⟩
  pred {j E' a'} hn := by
    rcases hG.nd.mp hn with ⟨hj, hn⟩ | ⟨i, hi, q, hq, h₁⟩
    · obtain ⟨E, a, hn, ha⟩ := hF.base.pred hn
      exact ⟨E, a, (hG.low (Nat.le_of_succ_le hj)).mpr hn, ha⟩
    · cases i with
      | zero =>
        obtain rfl : j = h := by omega
        obtain ⟨E, a, hn, ha⟩ := hF.link q hq _ _ h₁
        exact ⟨E, a, (hG.low le_rfl).mpr hn, ha⟩
      | succ i =>
        obtain rfl : j = h + 1 + i := by omega
        obtain ⟨E, a, hn, ha⟩ := (hF.sys q hq).pred h₁
        exact ⟨E, a, hG.high.mpr ⟨q, hq, hn⟩, ha⟩
  sep {j E a E' a'} hn hn' hc := by
    rcases le_or_gt j h with hj | hj
    · exact hF.base.sep ((hG.low hj).mp hn) ((hG.low hj).mp hn') hc
    · obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_le (Nat.succ_le_of_lt hj)
      obtain ⟨q, hq, hn⟩ := hG.high.mp hn
      obtain ⟨q', hq', hn'⟩ := hG.high.mp hn'
      obtain ⟨E₀, a₀, h₀, ha⟩ := (hF.sys q hq).exists_pred (Nat.zero_le i) hn
      obtain ⟨E₁, a₁, h₁, ha₁⟩ := (hF.sys q' hq').exists_pred (Nat.zero_le i) hn'
      obtain rfl := hF.apart q hq q' hq' _ _ _ _ h₀ h₁ fun x hx hx' ↦
        (ha.2 x hx).symm.trans ((hc x (ha.1 hx) (ha₁.1 hx')).trans (ha₁.2 x hx'))
      exact (hF.sys q hq).sep hn hn' hc
  norm n := by
    have key := (Filter.eventually_all_finite hF.fin (l := Filter.atTop)
      (p := fun q i ↦ ∀ E a, Nd q i E a → Norm T R q n i E a)).mpr fun q hq ↦ by
        obtain ⟨i, hi⟩ := (hF.sys q hq).norm n
        exact Filter.eventually_atTop.mpr ⟨i, fun j hj E a hn ↦ hi j hj hn⟩
    obtain ⟨i, hi⟩ := Filter.eventually_atTop.mp key
    refine ⟨h + 1 + i, fun j hj E a hn ↦ ?_⟩
    obtain ⟨l, rfl⟩ := Nat.exists_eq_add_of_le ((Nat.le_add_right _ i).trans hj)
    obtain ⟨q, hq, hn⟩ := hG.high.mp hn
    exact hG.norm_high hq (hi l (by omega) q hq E a hn)
  succ {j E a} hn := by
    rcases hG.nd.mp hn with ⟨hj, hn⟩ | ⟨i, rfl, q, hq, hn⟩
    · rcases hj.lt_or_eq with hj | rfl
      · exact hG.norm_low hj (hF.base.succ hn)
      · refine hG.norm_mid fun Y _ hc ↦ ?_
        obtain ⟨q, hq, E', a', h', ha⟩ := hF.next E a hn
        obtain rfl : Y = ∅ := by simpa using hc
        exact ⟨q, hq, E', a', h', ha, fun _ _ _ _ h ↦ h.elim⟩
    · exact hG.norm_high hq ((hF.sys q hq).succ hn)
  full {x} hx := by
    have key := (Filter.eventually_all_finite hF.fin (l := Filter.atTop)
      (p := fun q i ↦ ∀ E a, Nd q i E a → x ∈ E)).mpr fun q hq ↦ by
        obtain ⟨i, hi⟩ := (hF.sys q hq).exists_full
          ((hF.dom q hq x).mpr ((hG.inDom_iff hF).mp hx))
        exact Filter.eventually_atTop.mpr ⟨i, hi⟩
    obtain ⟨i, hi⟩ := Filter.eventually_atTop.mp key
    refine ⟨h + 1 + i, fun {E a} hn ↦ ?_⟩
    obtain ⟨q, hq, hn⟩ := hG.high.mp hn
    exact hi i le_rfl q hq E a hn
  down {x y} hx hy hxy := by
    obtain ⟨E, a, hn⟩ := hF.base.exists_nd h
    obtain ⟨q, hq, -⟩ := hF.next E a hn
    exact (hG.inDom_iff hF).mpr ((hF.dom q hq y).mp ((hF.sys q hq).down
      ((hF.dom q hq x).mpr ((hG.inDom_iff hF).mp hx)) hy hxy))

omit hF in
/-- The norms from a level after the graft on. -/
theorem normFrom (hn : ∀ q ∈ C, NormFrom T R q n i) : NormFrom T R G n (h + 1 + i) :=
  fun j hj E a hN ↦ by
    obtain ⟨l, rfl⟩ := Nat.exists_eq_add_of_le ((Nat.le_add_right _ i).trans hj)
    obtain ⟨q, hq, hN⟩ := hG.high.mp hN
    exact hG.norm_high hq (hn q hq l (by omega) E a hN)

/-- The new system is stronger than `p` if its parts are. -/
theorem below (hb : ∀ q ∈ C, Below q p) (hl : ∀ j ≤ h, ∀ E a, Nd F j E a →
    ∃ i E' a', Nd p i E' a' ∧ Trace p E a E' a') : Below G p := by
  refine ⟨fun x hx ↦ ?_, fun j E a hn ↦ ?_⟩
  · obtain ⟨E, a, hn⟩ := hF.base.exists_nd h
    obtain ⟨q, hq, -⟩ := hF.next E a hn
    exact (hG.inDom_iff hF).mpr ((hF.dom q hq x).mp ((hb q hq).1 x hx))
  · rcases hG.nd.mp hn with ⟨hj, hn⟩ | ⟨i, -, q, hq, hn⟩
    exacts [hl j hj E a hn, (hb q hq).2 i E a hn]

end IsGraft

/-- The traces of all nodes of `r` above the node `(E, a)` of level `i` are nodes of `q`. -/
def PartBelow (r : ZFSet.{u}) (i : ℕ) (E a q : ZFSet.{u}) : Prop :=
  (∀ x, InDom q x → InDom r x) ∧ ∀ j ≥ i, ∀ E' a', Nd r j E' a' → Above E a E' a' →
    ∃ l F b, Nd q l F b ∧ Trace q E' a' F b

/-- The part above a node, restricted to later levels. -/
theorem PartBelow.mono {E₁ a₁ : ZFSet.{u}} (hr : PartBelow r i E a q) (hij : i ≤ j)
    (ha : Above E a E₁ a₁) : PartBelow r j E₁ a₁ q :=
  ⟨hr.1, fun l hl E' a' hn h ↦ hr.2 l (hij.trans hl) E' a' hn (ha.trans h)⟩

theorem Below.partBelow (h : Below r q) : PartBelow r i E a q :=
  ⟨h.1, fun j _ E' a' hn _ ↦ h.2 j E' a' hn⟩

theorem PartBelow.trans (h : PartBelow r i E a q) (hb : Below q p) : PartBelow r i E a p := by
  refine ⟨fun x hx ↦ h.1 x (hb.1 x hx), fun j hj E' a' hn ha ↦ ?_⟩
  obtain ⟨l, F, b, hF, ht⟩ := h.2 j hj E' a' hn ha
  obtain ⟨m, G, c, hG, ht'⟩ := hb.2 l F b hF
  exact ⟨m, G, c, hG, ht.trans hb.1 ht'⟩

/-- **Parts below the grafted systems.** Each system stronger than the result of grafting has a node
such that the part above this node is stronger than one of the grafted systems. -/
theorem IsGraft.exists_partBelow (hF : Grafts T R F h C D) (hG : IsGraft F h C G)
    (hr : IsSys T R r) (hb : Below r G) :
    ∃ q ∈ C, ∃ k, ∀ i ≥ k, ∃ E a, Nd r i E a ∧ PartBelow r i E a q := by
  have hs := hG.isSys hF
  obtain ⟨k, hk⟩ := hs.exists_trace hr hb (h + 1)
  obtain ⟨E, a, hn⟩ := hr.exists_nd k
  obtain ⟨l, hl, F', b, hF', ht⟩ := hk k le_rfl E a hn
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le hl
  obtain ⟨q, hq, hF'⟩ := hG.high.mp hF'
  have key : PartBelow r k E a q := by
    refine ⟨fun x hx ↦ hb.1 x ((hG.inDom_iff hF).mpr ((hF.dom q hq x).mp hx)),
      fun j hj E' a' hn' ha ↦ ?_⟩
    obtain ⟨l, hl, F₁, b₁, h₁, ht₁, ha₁⟩ := hs.trace_above hb (hG.high.mpr ⟨q, hq, hF'⟩) ht hn' ha
    obtain ⟨i, rfl⟩ := Nat.exists_eq_add_of_le ((Nat.le_add_right _ m).trans hl)
    obtain ⟨q', hq', h₁⟩ := hG.high.mp h₁
    -- both nodes are above the roots, which are compatible
    obtain ⟨E₂, a₂, h₂, ha₂⟩ := (hF.sys q hq).exists_pred (Nat.zero_le m) hF'
    obtain ⟨E₃, a₃, h₃, ha₃⟩ := (hF.sys q' hq').exists_pred (Nat.zero_le i) h₁
    obtain rfl := hF.apart q hq q' hq' _ _ _ _ h₂ h₃ fun x hx hx' ↦
      ((ha₂.trans ha₁).2 x hx).symm.trans (ha₃.2 x hx')
    have hd x : InDom q x ↔ InDom G x := (hF.dom q hq x).trans (hG.inDom_iff hF).symm
    exact ⟨i, F₁, b₁, h₁, ht₁.1, fun x hx h ↦ ht₁.2.1 x hx ((hd x).mp h),
      fun x h ↦ ht₁.2.2 x ((hd x).mp h)⟩
  refine ⟨q, hq, k, fun i hi ↦ ?_⟩
  obtain ⟨E', a', hn', ha⟩ := hr.exists_above hi hn
  exact ⟨E', a', hn', key.mono hi ha⟩

/-- The part of `r` above a node, as a system, is stronger than `q`. -/
theorem IsGrown.below_of_partBelow {e : ℕ → ZFSet.{u}} (hr : IsSys T R r) (hn : Nd r i E a)
    (he : CanAdd T R r a ∅ e) (hg : IsGrown R r i k E a ∅ e p) (hb : PartBelow r i E a q) :
    Below p q := by
  have hN : NormFrom T R r 0 i := fun j _ E a h ↦ hr.succ h
  have hc : {x : ZFSet.{u} | x ∈ (∅ : ZFSet.{u})}.encard ≤ (0 : ℕ) := by simp
  refine ⟨fun x hx ↦ (hg.inDom_iff hr hn he hc hN).mpr (.inl (hb.1 x hx)), fun j E' b h ↦ ?_⟩
  obtain ⟨E₁, a₁, h₁, ha, -, rfl, rfl⟩ := hg.nd.mp h
  obtain ⟨l, F, b, hF, ht⟩ := hb.2 _ ((Nat.le_add_right i j).trans le_skip) _ _ h₁ ha
  exact ⟨l, F, b, hF, (IsGrown.trace he j).trans hb.1 ht⟩

end TopologyByExample.Forcing.CompactLSpaces
