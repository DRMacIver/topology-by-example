/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SequentialModels.NamedOrder
public import TopologyByExample.Forcing.SequentialModels.Transport
import TopologyByExample.Forcing.TreePoset.Nodes

/-!
# The order on pairs of ordinals which describes a poset

We construct the order which is described in the module on copies of posets. The condition `(ξ, ξ)`
stands for the condition `s(ξ)` of the poset, where `s` is a function from `ω₂` onto the transitive
closure of the poset, and `(ξ, η)` is a condition for `ξ ≠ η` if `s(ξ) ∈ s(η)`. The function `s` is
determined by this set of pairs, by recursion along the membership relation.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.NamedOrder

open TransitiveModel ProperIteration PartitionForcing
open TreePoset (zfNat_mem)

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- The poset `Q` as one set. -/
noncomputable def code (Q : ForcingPoset V) : ZFSet.{u} :=
  {ZFSet.pair (zfNat 0) Q.P, ZFSet.pair (zfNat 1) Q.le, ZFSet.pair (zfNat 2) Q.one}

/-- The set of possible conditions: the empty set and the pairs of ordinals below `κ`. -/
noncomputable def pairs (κ : ZFSet.{u}) : ZFSet.{u} := insert ∅ (ZFSet.prod κ κ)

theorem code_mem (Q : ForcingPoset V) : code Q ∈ V :=
  insert_mem (pair_mem (zfNat_mem 0) Q.P_mem) (insert_mem (pair_mem (zfNat_mem 1) Q.le_mem)
    (singleton_mem (pair_mem (zfNat_mem 2) Q.one_mem)))

theorem pairs_mem {κ : ZFSet.{u}} (h : κ ∈ V) : pairs κ ∈ V :=
  insert_mem (empty_mem V) (prod_mem h h)

theorem pair_ne_empty {a b : ZFSet.{u}} : ZFSet.pair a b ≠ ∅ := fun h ↦
  ZFSet.notMem_empty {a} (h ▸ ZFSet.mem_pair.mpr (.inl rfl))

theorem tag_mem_code {Q : ForcingPoset V} {A : ZFSet.{u}} :
    (ZFSet.pair (zfNat 0) A ∈ code Q ↔ A = Q.P) ∧ (ZFSet.pair (zfNat 1) A ∈ code Q ↔ A = Q.le) ∧
      (ZFSet.pair (zfNat 2) A ∈ code Q ↔ A = Q.one) := by
  have h1 : zfNat.{u} 0 ≠ zfNat 1 := zfNat_ne_of_ne (by decide)
  have h2 : zfNat.{u} 0 ≠ zfNat 2 := zfNat_ne_of_ne (by decide)
  have h3 : zfNat.{u} 1 ≠ zfNat 2 := zfNat_ne_of_ne (by decide)
  simp [code, ZFSet.pair_inj, h1, h2, h3, h1.symm, h2.symm, h3.symm]

/-- The function `s` maps `κ` onto the transitive closure of the set `{x}`. -/
structure Lists (κ s x : ZFSet.{u}) : Prop where
  func : ZFSet.IsFunc κ (ran s) s
  root : x ∈ ran s
  closed : ∀ y ∈ ran s, y ⊆ ran s
  above : ∀ y ∈ ran s, y ≠ x → ∃ z ∈ ran s, y ∈ z
  below : ∀ y ∈ ran s, x ∉ y

/-- Each element of the transitive closure is an element of the set or of another element. -/
theorem exists_above {x y : ZFSet.{u}} (h : y ∈ tc x) : y ∈ x ∨ ∃ z ∈ tc x, y ∈ z := by
  induction x using ZFSet.inductionOn with
  | h x ih =>
    rcases mem_tc_iff.mp h with h | ⟨z, hz, h⟩
    · exact .inl h
    · rcases ih z hz h with h | ⟨w, hw, h⟩
      · exact .inr ⟨z, subset_tc x hz, h⟩
      · exact .inr ⟨w, mem_tc_iff.mpr (.inr ⟨z, hz, hw⟩), h⟩

variable (V) in
/-- The cardinal `ℵ₃` of the model. -/
noncomputable def aleph3In : ZFSet.{u} := cardSuccIn V (aleph2In V)

theorem aleph3In_mem : aleph3In V ∈ V := cardSuccIn_mem aleph2In_mem

theorem aleph3_regular : IsRegularCardinalIn V (aleph3In V) :=
  (isRegularCardinalIn_cardSuccIn aleph2In_mem isCardinalIn_aleph2In (omega_subset_alephNatIn 2)).1

theorem omega_mem_aleph3 : ZFSet.omega ∈ aleph3In V :=
  (isRegularCardinalIn_cardSuccIn aleph2In_mem isCardinalIn_aleph2In (omega_subset_alephNatIn 2)).2

/-- There is such a function if `x` has at most `ℵ₂` hereditary elements. -/
theorem exists_lists {x : ZFSet.{u}} (hx : x ∈ heredCardLtIn V (aleph3In V)) :
    ∃ s ∈ V, Lists (aleph2In V) s x := by
  have hκ := aleph2In_mem (M := V)
  have h3 := aleph3In_mem (V := V)
  have h3r := aleph3_regular (V := V)
  have hsx := singleton_mem_heredCardLtIn h3 h3r omega_mem_aleph3 hx
  obtain ⟨hxV, μ, hμ, hi⟩ := (mem_heredCardLtIn h3 h3r.1).mp hsx
  let D := tc ({x} : ZFSet.{u})
  have hD : D ∈ V := tc_mem hxV
  have hxD : x ∈ D := subset_tc _ (ZFSet.mem_singleton.mpr rfl)
  have hDx {y : ZFSet.{u}} (hy : y ∈ D) : y = x ∨ y ∈ tc x := by
    rcases mem_tc_iff.mp hy with h | ⟨z, hz, h⟩
    · exact .inl (ZFSet.mem_singleton.mp h)
    · exact .inr (ZFSet.mem_singleton.mp hz ▸ h)
  obtain ⟨s, hs, hsf, hso⟩ := hasSurjectionIn_of_hasInjectionIn hD hκ hxD
    (hasInjectionIn_trans hD (trans h3 hμ) hκ hi (hasInjectionIn_of_mem_cardSuccIn hκ hμ))
  have hr : ran s = D := by
    ext y
    rw [mem_ran]
    constructor
    · rintro ⟨ξ, h⟩
      exact (ZFSet.pair_mem_prod.mp (hsf.1 h)).2
    · intro hy
      obtain ⟨ξ, -, h⟩ := hso y hy
      exact ⟨ξ, h⟩
  refine ⟨s, hs, hr.symm ▸ hsf, hr ▸ hxD, ?_, ?_, ?_⟩ <;> rw [hr]
  · exact fun y hy z hz ↦ isTransitive_tc _ _ hy hz
  · exact fun y hy hne ↦ (exists_above hy).resolve_left fun h ↦ hne (ZFSet.mem_singleton.mp h)
  · intro y hy hxy
    have h1 := ZFSet.rank_lt_of_mem hxy
    rcases hDx hy with rfl | hy
    · exact lt_irrefl _ h1
    · exact lt_asymm h1 (rank_lt_of_mem_tc hy)

/-! ### The order -/

section Order

variable (Q : ForcingPoset V) (s : ZFSet.{u})

/-- The condition `a` stands for the condition `q` of `Q`. -/
def Stands (κ a q : ZFSet.{u}) : Prop :=
  (∃ ξ ∈ κ, a = ZFSet.pair ξ ξ ∧ ZFSet.pair ξ q ∈ s) ∨
    (¬∃ ξ ∈ κ, a = ZFSet.pair ξ ξ ∧ ∃ y ∈ Q.P, ZFSet.pair ξ y ∈ s) ∧ q = Q.one

/-- The set of conditions. -/
noncomputable def coded (κ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun a ↦ a = ∅ ∨ (∃ ξ ∈ κ, a = ZFSet.pair ξ ξ) ∨ ∃ ξ ∈ κ, ∃ η ∈ κ,
    a = ZFSet.pair ξ η ∧ ∃ y ∈ ran s, ∃ z ∈ ran s, ZFSet.pair ξ y ∈ s ∧ ZFSet.pair η z ∈ s ∧ y ∈ z)
      (pairs κ)

/-- The map from conditions to conditions of `Q`. -/
noncomputable def standsMap (κ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (Stands Q s κ) (coded s κ) Q.P

/-- The order. -/
noncomputable def codedOrder (κ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun a b ↦ ∃ p ∈ Q.P, ∃ q ∈ Q.P, ZFSet.pair a p ∈ standsMap Q s κ ∧
    ZFSet.pair b q ∈ standsMap Q s κ ∧ ZFSet.pair p q ∈ Q.le) (coded s κ) (coded s κ)

variable {Q s} {κ : ZFSet.{u}} (hκ : κ ∈ V) (hs : s ∈ V) (L : Lists κ s (code Q))

include hκ hs in
theorem coded_mem : coded s κ ∈ V := by
  have h := ran_mem hs
  exact sep_mem_of_definable (by zfdef) (pairs_mem hκ)

include hκ hs in
theorem standsMap_mem : standsMap Q s κ ∈ V := by
  have h := Q.P_mem
  have h1 := Q.one_mem
  exact pairSep_mem (by unfold Stands; zfdef) (coded_mem hκ hs) h

include hκ hs in
theorem codedOrder_mem : codedOrder Q s κ ∈ V := by
  have h := Q.P_mem
  have h1 := Q.le_mem
  have h2 := standsMap_mem (Q := Q) hκ hs
  exact pairSep_mem (by zfdef) (coded_mem hκ hs) (coded_mem hκ hs)

theorem mem_coded {a : ZFSet.{u}} : a ∈ coded s κ ↔ a = ∅ ∨ (∃ ξ ∈ κ, a = ZFSet.pair ξ ξ) ∨
    ∃ ξ ∈ κ, ∃ η ∈ κ, a = ZFSet.pair ξ η ∧ ∃ y ∈ ran s, ∃ z ∈ ran s,
      ZFSet.pair ξ y ∈ s ∧ ZFSet.pair η z ∈ s ∧ y ∈ z := by
  refine ZFSet.mem_sep.trans (and_iff_right_of_imp ?_)
  rintro (rfl | ⟨ξ, hξ, rfl⟩ | ⟨ξ, hξ, η, hη, rfl, -⟩)
  · exact ZFSet.mem_insert _ _
  · exact ZFSet.mem_insert_of_mem _ (ZFSet.pair_mem_prod.mpr ⟨hξ, hξ⟩)
  · exact ZFSet.mem_insert_of_mem _ (ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩)

theorem mem_standsMap {a q : ZFSet.{u}} :
    ZFSet.pair a q ∈ standsMap Q s κ ↔ a ∈ coded s κ ∧ q ∈ Q.P ∧ Stands Q s κ a q := by
  refine ZFSet.mem_pairSep.trans ⟨?_, fun ⟨ha, hq, h⟩ ↦ ⟨a, ha, q, hq, rfl, h⟩⟩
  rintro ⟨a, ha, q, hq, he, h⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨ha, hq, h⟩

namespace Lists

include L

/-- The function `s` is determined by its graph. -/
theorem unique {ξ y y' : ZFSet.{u}} (h : ZFSet.pair ξ y ∈ s) (h' : ZFSet.pair ξ y' ∈ s) : y = y' :=
  ((L.func.2 ξ (ZFSet.pair_mem_prod.mp (L.func.1 h)).1).unique h h')

theorem poset_mem : Q.P ∈ ran s ∧ Q.le ∈ ran s := by
  have h {n : ℕ} {A : ZFSet.{u}} (h : ZFSet.pair (zfNat n) A ∈ code Q) : A ∈ ran s :=
    L.closed _ (L.closed _ (L.closed _ L.root h) (ZFSet.mem_pair.mpr (.inr rfl)))
      (ZFSet.mem_pair.mpr (.inr rfl))
  exact ⟨h (tag_mem_code.1.mpr rfl), h (tag_mem_code.2.1.mpr rfl)⟩

/-- Each condition stands for exactly one condition of `Q`. -/
theorem isFunc_standsMap : ZFSet.IsFunc (coded s κ) Q.P (standsMap Q s κ) := by
  refine ⟨fun z hz ↦ ?_, fun a ha ↦ ?_⟩
  · obtain ⟨a, ha, q, hq, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hq⟩
  by_cases h : ∃ ξ ∈ κ, a = ZFSet.pair ξ ξ ∧ ∃ y ∈ Q.P, ZFSet.pair ξ y ∈ s
  · obtain ⟨ξ, hξ, rfl, y, hy, hs⟩ := id h
    refine ⟨y, mem_standsMap.mpr ⟨ha, hy, .inl ⟨ξ, hξ, rfl, hs⟩⟩, fun y' h' ↦ ?_⟩
    obtain ⟨-, -, ⟨η, -, he, h'⟩ | ⟨h', -⟩⟩ := mem_standsMap.mp h'
    · exact L.unique ((ZFSet.pair_inj.mp he).1 ▸ h') hs
    · exact (h' h).elim
  · refine ⟨Q.one, mem_standsMap.mpr ⟨ha, Q.one_mem_P, .inr ⟨h, rfl⟩⟩, fun y' h' ↦ ?_⟩
    obtain ⟨-, hy, ⟨η, hη, he, h'⟩ | ⟨-, h'⟩⟩ := mem_standsMap.mp h'
    · exact (h ⟨η, hη, he, y', hy, h'⟩).elim
    · exact h'

theorem onto {q : ZFSet.{u}} (hq : q ∈ Q.P) : ∃ a ∈ coded s κ, apply (standsMap Q s κ) a = q := by
  obtain ⟨ξ, h⟩ := mem_ran.mp (L.closed _ L.poset_mem.1 hq)
  have hξ := (ZFSet.pair_mem_prod.mp (L.func.1 h)).1
  have ha : ZFSet.pair ξ ξ ∈ coded s κ := mem_coded.mpr (.inr (.inl ⟨ξ, hξ, rfl⟩))
  exact ⟨_, ha, apply_eq_of_mem (isFunction_of_isFunc L.isFunc_standsMap)
    (mem_standsMap.mpr ⟨ha, hq, .inl ⟨ξ, hξ, rfl, h⟩⟩)⟩

/-- The order. -/
theorem mem_codedOrder {a b : ZFSet.{u}} : ZFSet.pair a b ∈ codedOrder Q s κ ↔
    a ∈ coded s κ ∧ b ∈ coded s κ ∧
      Q.Le (apply (standsMap Q s κ) a) (apply (standsMap Q s κ) b) := by
  have hf := L.isFunc_standsMap
  have hff := isFunction_of_isFunc hf
  refine ZFSet.mem_pairSep.trans ⟨?_, fun ⟨ha, hb, h⟩ ↦ ⟨a, ha, b, hb, rfl, _, h.mem_left, _,
    h.mem_right, ?_, ?_, h⟩⟩
  · rintro ⟨a, ha, b, hb, he, p, -, q, -, hp, hq, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    refine ⟨ha, hb, ?_⟩
    rw [apply_eq_of_mem hff hp, apply_eq_of_mem hff hq]
    exact h
  · exact pair_apply_mem hff ((dom_eq_of_isFunc hf).symm ▸ ha)
  · exact pair_apply_mem hff ((dom_eq_of_isFunc hf).symm ▸ hb)

theorem isOrderOn : IsOrderOn (pairs κ) (codedOrder Q s κ) := by
  have h0 : ∅ ∈ coded s κ := mem_coded.mpr (.inl rfl)
  have hm {a : ZFSet.{u}} (ha : a ∈ coded s κ) : apply (standsMap Q s κ) a ∈ Q.P :=
    apply_mem_codomain L.isFunc_standsMap ha
  have hr {a : ZFSet.{u}} (ha : a ∈ coded s κ) : ZFSet.pair a a ∈ codedOrder Q s κ :=
    L.mem_codedOrder.mpr ⟨ha, ha, Q.le_refl _ (hm ha)⟩
  have h1 : apply (standsMap Q s κ) ∅ = Q.one := by
    refine apply_eq_of_mem (isFunction_of_isFunc L.isFunc_standsMap)
      (mem_standsMap.mpr ⟨h0, Q.one_mem_P, .inr ⟨?_, rfl⟩⟩)
    rintro ⟨ξ, -, he, -⟩
    exact pair_ne_empty he.symm
  refine ⟨fun z hz ↦ ?_, hr h0, fun x _ y _ h ↦ ?_, fun x _ y _ z _ h h' ↦ ?_⟩
  · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨(ZFSet.mem_sep.mp ha).1, (ZFSet.mem_sep.mp hb).1⟩
  · obtain ⟨ha, hb, -⟩ := L.mem_codedOrder.mp h
    exact ⟨⟨hr ha, hr hb⟩, L.mem_codedOrder.mpr ⟨ha, h0, h1 ▸ Q.le_one _ (hm ha)⟩⟩
  · obtain ⟨ha, -, h⟩ := L.mem_codedOrder.mp h
    obtain ⟨-, hc, h'⟩ := L.mem_codedOrder.mp h'
    exact L.mem_codedOrder.mpr ⟨ha, hc, h.trans h'⟩

include hκ hs in
/-- The poset with this order is a copy of `Q`. -/
theorem isCopy : IsCopy (orderPoset (pairs_mem hκ) (codedOrder_mem hκ hs) L.isOrderOn) Q
    (standsMap Q s κ) := by
  have hP : (orderPoset (pairs_mem hκ) (codedOrder_mem hκ hs) L.isOrderOn).P = coded s κ := by
    ext a
    rw [mem_orderPoset, L.mem_codedOrder]
    exact ⟨fun h ↦ h.2.1, fun h ↦ ⟨(ZFSet.mem_sep.mp h).1, h, h,
      Q.le_refl _ (apply_mem_codomain L.isFunc_standsMap h)⟩⟩
  refine ⟨standsMap_mem hκ hs, hP ▸ L.isFunc_standsMap, hP ▸ fun q hq ↦ L.onto hq, ?_⟩
  rw [hP]
  intro a ha b hb
  exact L.mem_codedOrder.trans ⟨fun h ↦ h.2.2, fun h ↦ ⟨ha, hb, h⟩⟩

/-! ### The poset is definable from the set of conditions -/

/-- The property of `κ` for the bounded formula. -/
def KapF (x P : ZFSet.{u}) : Prop :=
  (∀ ξ ∈ x, ZFSet.pair ξ ξ ∈ P) ∧ ∀ z ∈ P, ∀ w ∈ z, ∀ a ∈ w, ZFSet.pair a a ∈ P → a ∈ x

omit L in
theorem delta_kapF : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ KapF (ρ 0) (ρ 1) :=
  (PureDelta0.ball 0 (PureDelta0.pair_mem 0 0 2)).and (PureDelta0.ball 1 (PureDelta0.ball 0
    (PureDelta0.ball 0 ((PureDelta0.pair_mem 0 0 4).imp (PureDelta0.mem 0 3)))))

omit [TransitiveModel V] L in
theorem pair_mem_coded {ξ η : ZFSet.{u}} (hne : ξ ≠ η) : ZFSet.pair ξ η ∈ coded s κ ↔
    ξ ∈ κ ∧ η ∈ κ ∧ ∃ y ∈ ran s, ∃ z ∈ ran s, ZFSet.pair ξ y ∈ s ∧ ZFSet.pair η z ∈ s ∧ y ∈ z := by
  rw [mem_coded]
  constructor
  · rintro (h | ⟨ζ, -, h⟩ | ⟨ζ, hζ, ζ', hζ', h, h'⟩)
    · exact (pair_ne_empty h).elim
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
      exact (hne rfl).elim
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
      exact ⟨hζ, hζ', h'⟩
  · exact fun ⟨h, h', h''⟩ ↦ .inr (.inr ⟨ξ, h, η, h', rfl, h''⟩)

omit [TransitiveModel V] L in
theorem diag_mem_coded {ξ : ZFSet.{u}} : ZFSet.pair ξ ξ ∈ coded s κ ↔ ξ ∈ κ := by
  rw [mem_coded]
  constructor
  · rintro (h | ⟨ζ, hζ, h⟩ | ⟨ζ, hζ, ζ', -, h, -⟩)
    · exact (pair_ne_empty h).elim
    · exact (ZFSet.pair_inj.mp h).1 ▸ hζ
    · exact (ZFSet.pair_inj.mp h).1 ▸ hζ
  · exact fun h ↦ .inr (.inl ⟨ξ, h, rfl⟩)

theorem kapF_iff {x : ZFSet.{u}} : KapF x (coded s κ) ↔ x = κ := by
  constructor
  · rintro ⟨h1, h2⟩
    ext ξ
    refine ⟨fun h ↦ diag_mem_coded.mp (h1 ξ h), fun h ↦ ?_⟩
    have hd := (diag_mem_coded (s := s)).mpr h
    exact h2 _ hd _ (ZFSet.mem_pair.mpr (.inl rfl)) _ (ZFSet.mem_singleton.mpr rfl) hd
  · rintro rfl
    exact ⟨fun ξ h ↦ diag_mem_coded.mpr h, fun _ _ _ _ a _ h ↦ diag_mem_coded.mp h⟩

/-- The property of `s` for the bounded formula. -/
def SurF (x κ P : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc κ (ran x) x ∧ ∀ η ∈ κ, ∀ y ∈ ran x, ZFSet.pair η y ∈ x →
    (∀ z ∈ y, ∃ ξ ∈ κ, (ZFSet.pair ξ η ∈ P ∧ ¬ξ = η) ∧ ZFSet.pair ξ z ∈ x) ∧
      ∀ ξ ∈ κ, ZFSet.pair ξ η ∈ P → ¬ξ = η → ∃ z ∈ y, ZFSet.pair ξ z ∈ x

omit L in
theorem delta_surF : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ SurF (ρ 0) (ρ 1) (ρ 2) := by
  have h1 := PureDelta0.ball 0 (PureDelta0.bex 4 (((PureDelta0.pair_mem 0 3 6).and
    (PureDelta0.eq 0 3).not).and (PureDelta0.pair_mem 0 1 4)))
  have h2 := PureDelta0.ball 3 ((PureDelta0.pair_mem 0 2 5).imp ((PureDelta0.eq 0 2).not.imp
    (PureDelta0.bex 1 (PureDelta0.pair_mem 1 0 4))))
  exact (PureDelta0.isFunc_ran 1 0).and (PureDelta0.ball 1 (PureDelta0.ball_ran 1
    ((PureDelta0.pair_mem 1 0 2).imp (h1.and h2))))

theorem surF : SurF s κ (coded s κ) := by
  refine ⟨L.func, fun η hη y hy h ↦ ⟨fun z hz ↦ ?_, fun ξ hξ hP hne ↦ ?_⟩⟩
  · obtain ⟨ξ, hξ⟩ := mem_ran.mp (L.closed y hy hz)
    have hne : ξ ≠ η := by
      rintro rfl
      exact ZFSet.mem_irrefl _ (L.unique h hξ ▸ hz)
    have hξκ := (ZFSet.pair_mem_prod.mp (L.func.1 hξ)).1
    exact ⟨ξ, hξκ, ⟨(pair_mem_coded hne).mpr
      ⟨hξκ, hη, z, L.closed y hy hz, y, hy, hξ, h, hz⟩, hne⟩, hξ⟩
  · obtain ⟨-, -, z, -, y', -, h1, h2, h3⟩ := (pair_mem_coded hne).mp hP
    exact ⟨z, L.unique h2 h ▸ h3, h1⟩

theorem surF_iff {x : ZFSet.{u}} : SurF x κ (coded s κ) ↔ x = s := by
  refine ⟨fun ⟨hx, h⟩ ↦ ?_, fun h ↦ h ▸ L.surF⟩
  have hs := L.surF
  have hsx (y : ZFSet.{u}) : ∀ η, ZFSet.pair η y ∈ s → ZFSet.pair η y ∈ x := by
    induction y using ZFSet.inductionOn with
    | h y ih =>
      intro η hy
      have hη := (ZFSet.pair_mem_prod.mp (L.func.1 hy)).1
      obtain ⟨y', hy', -⟩ := hx.2 η hη
      obtain ⟨h1, h2⟩ := hs.2 η hη y (mem_ran.mpr ⟨η, hy⟩) hy
      obtain ⟨h3, h4⟩ := h η hη y' (mem_ran.mpr ⟨η, hy'⟩) hy'
      have hu {ξ z z' : ZFSet.{u}} (h : ZFSet.pair ξ z ∈ x) (h' : ZFSet.pair ξ z' ∈ x) : z = z' :=
        (hx.2 ξ (ZFSet.pair_mem_prod.mp (hx.1 h)).1).unique h h'
      have he : y = y' := by
        ext z
        constructor
        · intro hz
          obtain ⟨ξ, hξ, ⟨hP, hne⟩, hξz⟩ := h1 z hz
          obtain ⟨z', hz', hξz'⟩ := h4 ξ hξ hP hne
          exact hu (ih z hz ξ hξz) hξz' ▸ hz'
        · intro hz
          obtain ⟨ξ, hξ, ⟨hP, hne⟩, hξz⟩ := h3 z hz
          obtain ⟨z', hz', hξz'⟩ := h2 ξ hξ hP hne
          exact hu (ih z' hz' ξ hξz') hξz ▸ hz'
      exact he ▸ hy'
  ext z
  constructor
  · intro hz
    obtain ⟨ξ, hξ, y, -, rfl⟩ := ZFSet.mem_prod.mp (hx.1 hz)
    obtain ⟨y', hy', -⟩ := L.func.2 ξ hξ
    exact (hx.2 ξ hξ).unique hz (hsx _ _ hy') ▸ hy'
  · intro hz
    obtain ⟨ξ, -, y, -, rfl⟩ := ZFSet.mem_prod.mp (L.func.1 hz)
    exact hsx _ _ hz

theorem root_iff {x : ZFSet.{u}} : (x ∈ ran s ∧ ∀ y ∈ ran s, x ∉ y) ↔ x = code Q := by
  refine ⟨fun ⟨h, h'⟩ ↦ ?_, fun h ↦ h ▸ ⟨L.root, L.below⟩⟩
  by_contra hne
  obtain ⟨z, hz, hxz⟩ := L.above x h hne
  exact h' z hz hxz

/-- The property of the map for the bounded formula. -/
def MapF (x P A κ s o : ZFSet.{u}) : Prop :=
  (∀ z ∈ x, ∃ a ∈ P, ∃ q ∈ A, z = ZFSet.pair a q) ∧ ∀ a ∈ P, ∀ q ∈ A, ZFSet.pair a q ∈ x ↔
    (∃ ξ ∈ κ, a = ZFSet.pair ξ ξ ∧ ZFSet.pair ξ q ∈ s) ∨
      (¬∃ ξ ∈ κ, a = ZFSet.pair ξ ξ ∧ ∃ y ∈ A, ZFSet.pair ξ y ∈ s) ∧ q = o

omit L in
theorem delta_mapF :
    PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ MapF (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) := by
  refine (PureDelta0.ball 0 (PureDelta0.bex 2 (PureDelta0.bex 4 (PureDelta0.isPair 1 0 2)))).and
    (PureDelta0.ball 1 (PureDelta0.ball 3 ((PureDelta0.pair_mem 1 0 2).iff (.or
      (PureDelta0.bex 5 ((PureDelta0.isPair 0 0 2).and (PureDelta0.pair_mem 0 1 7)))
        (.and (PureDelta0.bex 5 ((PureDelta0.isPair 0 0 2).and (PureDelta0.bex 5
          (PureDelta0.pair_mem 1 0 8)))).not (PureDelta0.eq 0 7))))))

omit L in
theorem mapF_iff {x : ZFSet.{u}} :
    MapF x (coded s κ) Q.P κ s Q.one ↔ x = standsMap Q s κ := by
  constructor
  · rintro ⟨h1, h2⟩
    ext z
    constructor
    · intro hz
      obtain ⟨a, ha, q, hq, rfl⟩ := h1 z hz
      exact mem_standsMap.mpr ⟨ha, hq, (h2 a ha q hq).mp hz⟩
    · intro hz
      obtain ⟨a, ha, q, hq, rfl, h⟩ := ZFSet.mem_pairSep.mp hz
      exact (h2 a ha q hq).mpr h
  · rintro rfl
    refine ⟨fun z hz ↦ ?_, fun a ha q hq ↦ ?_⟩
    · obtain ⟨a, ha, q, hq, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ⟨a, ha, q, hq, rfl⟩
    · exact mem_standsMap.trans ((and_iff_right ha).trans (and_iff_right hq))

end Lists

end Order

/-- The poset and the map are definable from the set of conditions. -/
theorem Lists.definable {Q : ForcingPoset V} {s : ZFSet.{u}} (hs : s ∈ V)
    (L : Lists (aleph2In V) s (code Q)) {θ K₁ K₂ h : ZFSet.{u}} (H : IsoPair V θ K₁ K₂ h)
    (hK : coded s (aleph2In V) ∈ K₁) (hf : apply h (coded s (aleph2In V)) = coded s (aleph2In V)) :
    (standsMap Q s (aleph2In V) ∈ K₁ ∧
      apply h (standsMap Q s (aleph2In V)) = standsMap Q s (aleph2In V)) ∧
        (Q.P ∈ K₁ ∧ apply h Q.P = Q.P) ∧ Q.le ∈ K₁ ∧ apply h Q.le = Q.le := by
  let κ := aleph2In V
  have hκ : κ ∈ V := aleph2In_mem
  let P := coded s κ
  have hPV : P ∈ V := coded_mem hκ hs
  have hθ := H.mem
  have hr := H.regular
  have hHt := heredCardLtIn_isTransitive hθ hr.1
  have hPH : P ∈ heredCardLtIn V θ := H.left.2.2.1 hK
  have hκθ : κ ∈ θ := by
    obtain ⟨-, μ, hμ, hi⟩ := (mem_heredCardLtIn hθ hr.1).mp hPH
    have hi' : HasInjectionIn V κ μ := by
      refine hasInjectionIn_trans hκ hPV (trans hθ hμ) ?_ (hasInjectionIn_trans hPV
        (tc_mem hPV) (trans hθ hμ) (hasInjectionIn_of_subset hPV (subset_tc _)) hi)
      refine ⟨ZFSet.pairSep (fun ξ a ↦ a = ZFSet.pair ξ ξ) κ P, pairSep_mem (by zfdef) hκ hPV,
        ⟨fun z hz ↦ ?_, fun ξ hξ ↦ ?_⟩, fun ξ _ ξ' _ a _ h h' ↦ ?_⟩
      · obtain ⟨c, hc, d, hd, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨hc, hd⟩
      · refine ⟨_, ZFSet.mem_pairSep.mpr ⟨ξ, hξ, _, Lists.diag_mem_coded.mpr hξ, rfl, rfl⟩,
          fun y hy ↦ ?_⟩
        obtain ⟨_, -, _, -, he, h⟩ := ZFSet.mem_pairSep.mp hy
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        exact h
      · obtain ⟨_, -, _, -, he, h1⟩ := ZFSet.mem_pairSep.mp h
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        obtain ⟨_, -, _, -, he, h2⟩ := ZFSet.mem_pairSep.mp h'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        exact (ZFSet.pair_inj.mp (h1.symm.trans h2)).1
    rcases hr.1.1.mem_trichotomous (isOrdinal_aleph2In (M := V)) with h | h | h
    · exact (isCardinalIn_aleph2In.2 μ (isOrdinal_aleph2In.isTransitive _ h hμ) hi').elim
    · exact (isCardinalIn_aleph2In.2 μ (h ▸ hμ) hi').elim
    · exact h
  have hκH := ordinal_mem_heredCardLtIn hθ hr.1 hκθ
  have hDH : ran s ∈ heredCardLtIn V θ := by
    have hD := ran_mem hs
    refine (mem_heredCardLtIn hθ hr.1).mpr ⟨hD, κ, hκθ, hasInjectionIn_trans (tc_mem hD) hD hκ
      (hasInjectionIn_of_subset (tc_mem hD) (tc_subset_of_isTransitive (fun _ h ↦ h) L.closed))
        (hasInjectionIn_of_hasSurjectionIn hD hκ ⟨s, hs, L.func, fun y hy ↦ ?_⟩)⟩
    obtain ⟨ξ, h⟩ := mem_ran.mp hy
    exact ⟨ξ, (ZFSet.pair_mem_prod.mp (L.func.1 h)).1, h⟩
  have hsH : s ∈ heredCardLtIn V θ := subset_mem_heredCardLtIn_of_mem hθ hr.1 hs
    (prod_mem_heredCardLtIn hθ hr H.omega hκH hDH) L.func.1
  have hAH := hHt _ hDH L.poset_mem.1
  have hoH := hHt _ hAH Q.one_mem_P
  have h1 := mem_and_fixed H Lists.delta_kapF (ρ := fun _ ↦ P) (fun _ ↦ hK) (fun _ ↦ hf) hκH
    fun x ↦ L.kapF_iff
  have h2 := mem_and_fixed H Lists.delta_surF (ρ := fun | 0 => κ | _ => P)
    (fun i ↦ by rcases i with _ | i <;> [exact h1.1; exact hK])
    (fun i ↦ by rcases i with _ | i <;> [exact h1.2; exact hf]) hsH fun x ↦ L.surF_iff
  have h3 := mem_and_fixed H ((PureDelta0.mem_ran 0 1).and (PureDelta0.ball_ran 1
    (PureDelta0.mem 1 0).not)) (ρ := fun _ ↦ s) (fun _ ↦ h2.1) (fun _ ↦ h2.2) (hHt _ hDH L.root)
      fun x ↦ L.root_iff
  have h4 := mem_and_fixed H (PureDelta0.tagged_mem 0 0 1) (ρ := fun _ ↦ code Q) (fun _ ↦ h3.1)
    (fun _ ↦ h3.2) hAH fun x ↦ tag_mem_code.1
  have h5 := mem_and_fixed H (PureDelta0.tagged_mem 1 0 1) (ρ := fun _ ↦ code Q) (fun _ ↦ h3.1)
    (fun _ ↦ h3.2) (hHt _ hDH L.poset_mem.2) fun x ↦ tag_mem_code.2.1
  have h6 := mem_and_fixed H (PureDelta0.tagged_mem 2 0 1) (ρ := fun _ ↦ code Q) (fun _ ↦ h3.1)
    (fun _ ↦ h3.2) hoH fun x ↦ tag_mem_code.2.2
  refine ⟨mem_and_fixed H Lists.delta_mapF
    (ρ := fun | 0 => P | 1 => Q.P | 2 => κ | 3 => s | _ => Q.one)
    (fun i ↦ by rcases i with _ | _ | _ | _ | i <;> [exact hK; exact h4.1; exact h1.1; exact h2.1;
      exact h6.1])
    (fun i ↦ by rcases i with _ | _ | _ | _ | i <;> [exact hf; exact h4.2; exact h1.2; exact h2.2;
      exact h6.2]) ?_ fun x ↦ Lists.mapF_iff, h4, h5⟩
  exact subset_mem_heredCardLtIn_of_mem hθ hr.1 (standsMap_mem hκ hs)
    (prod_mem_heredCardLtIn hθ hr H.omega hPH hAH) L.isFunc_standsMap.1

/-- **Orders on pairs of ordinals.** Each poset with at most `ℵ₂` hereditary elements has the same
generic extensions as some order on a subset of the set of pairs of ordinals below `ω₂`. This order
satisfies the isomorphism condition if the poset does. -/
theorem exists_order {N : CTM.{u}} (Q : ForcingPoset N.carrier)
    (hQ : code Q ∈ heredCardLtIn N.carrier (aleph3In N.carrier)) :
    ∃ r, ∃ (hr : r ∈ N.carrier) (ho : IsOrderOn (pairs (aleph2In N.carrier)) r),
      (IsPicIn N.carrier Q → IsPicIn N.carrier (orderPoset (pairs_mem aleph2In_mem) hr ho)) ∧
        ∀ H (hH : IsGeneric (orderPoset (pairs_mem aleph2In_mem) hr ho) H),
          ∃ H', ∃ hH' : IsGeneric Q H', (N.extend Q hH').carrier = (N.extend _ hH).carrier := by
  obtain ⟨s, hs, L⟩ := exists_lists hQ
  have C := L.isCopy aleph2In_mem hs
  refine ⟨_, codedOrder_mem aleph2In_mem hs, L.isOrderOn, fun h ↦ C.isPicIn h ?_,
    fun H hH ↦ C.exists_extend hH⟩
  have hP : (orderPoset (pairs_mem aleph2In_mem) (codedOrder_mem aleph2In_mem hs)
      L.isOrderOn).P = coded s (aleph2In N.carrier) := by
    ext a
    rw [mem_orderPoset, L.mem_codedOrder]
    exact ⟨fun h ↦ h.2.1, fun h ↦ ⟨(ZFSet.mem_sep.mp h).1, h, h,
      Q.le_refl _ (apply_mem_codomain L.isFunc_standsMap h)⟩⟩
  rw [hP]
  exact fun θ K₁ K₂ h H _ h2 _ h3 _ ↦ L.definable hs H h2 h3

end TopologyByExample.Forcing.NamedOrder
