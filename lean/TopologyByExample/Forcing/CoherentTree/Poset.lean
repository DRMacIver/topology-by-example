/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoherentTree.Antichains
public import TopologyByExample.Forcing.CoherentTree.Branches
public import TopologyByExample.Forcing.CoherentTree.ProductChain
import TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import TopologyByExample.Forcing.CohenSymmetry.Finite
import TopologyByExample.Forcing.CoherentTree.Specialise
import TopologyByExample.Forcing.Examples.NSVGammaNDefs

/-!
# Destroying the Souslin trees of an extension

Let `D` be an order on `X`. The conditions of the poset considered here are finite sets of pairs of
an element of `X` and a natural number, its colour, such that no two elements of one colour are
comparable. A filter meeting ℵ₁ dense sets gives a colouring of `X` with countably many colours
without comparable elements of one colour.

Suppose that `S` is a coherent Souslin tree and that Martin's axiom at ℵ₁ holds for all posets whose
product with `S` is ccc. If forcing with `S` added a Souslin tree then there would be an order `D`
which admits no such colouring, but for which the poset has a ccc product with `S`. So there is no
Souslin tree in the extension by `S`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.CoherentTree

open TransitiveModel

section Colour

variable {K : Set ZFSet.{u}} [TransitiveModel K] {X D x y n p q : ZFSet.{u}}

/-- Comparability of elements of one colour. -/
@[expose] def colourOrder (X D : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ a ∈ ZFSet.prod X ZFSet.omega, ∃ b ∈ ZFSet.prod X ZFSet.omega,
    z = ZFSet.pair a b ∧ ∃ x ∈ X, ∃ y ∈ X, ∃ n ∈ ZFSet.omega, a = ZFSet.pair x n ∧
      b = ZFSet.pair y n ∧ ZFSet.pair x y ∈ D)
    (ZFSet.prod (ZFSet.prod X ZFSet.omega) (ZFSet.prod X ZFSet.omega))

/-- Membership in the coloured order. -/
theorem mem_colourOrder {a b : ZFSet.{u}} : ZFSet.pair a b ∈ colourOrder X D ↔
    ∃ x ∈ X, ∃ y ∈ X, ∃ n ∈ ZFSet.omega, a = ZFSet.pair x n ∧ b = ZFSet.pair y n ∧
      ZFSet.pair x y ∈ D := by
  refine ZFSet.mem_sep.trans ⟨fun ⟨_, a', _, b', _, he, h⟩ ↦ ?_, fun h ↦ ?_⟩
  · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h
  have h' := h
  obtain ⟨x, hx, y, hy, n, hn, rfl, rfl, -⟩ := h'
  have ha := ZFSet.pair_mem_prod.mpr ⟨hx, hn⟩
  have hb := ZFSet.pair_mem_prod.mpr ⟨hy, hn⟩
  exact ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩, _, ha, _, hb, rfl, h⟩

/-- The coloured order belongs to the model. -/
theorem colourOrder_mem (hX : X ∈ K) (hD : D ∈ K) : colourOrder X D ∈ K := by
  have hw : ZFSet.omega.{u} ∈ K := omega_mem
  have hY := prod_mem hX hw
  exact sep_mem_of_definable ((Delta0Pred.bex_const trans hY (Delta0Pred.bex_const trans hY
    ((Delta0Pred.isPair trans nonempty 1 0 2).and (Delta0Pred.bex_const trans hX
      (Delta0Pred.bex_const trans hX (Delta0Pred.bex_const trans hw
        ((Delta0Pred.isPair trans nonempty 2 0 4).and ((Delta0Pred.isPair trans nonempty 1 0 3).and
          (Delta0Pred.pair_mem_const trans nonempty hD 2 1))))))))).toDefinable.of_iff
            fun _ _ ↦ Iff.rfl) (prod_mem hY hY)

/-- Colouring preserves thinness. -/
theorem thinOrder_colourOrder (T : ThinOrder K X D) (hX : X ∈ K) (hD : D ∈ K) :
    ThinOrder K (ZFSet.prod X ZFSet.omega) (colourOrder X D) := by
  have hw : ZFSet.omega.{u} ∈ K := omega_mem
  have hY := prod_mem hX hw
  -- a set of pairs of one colour is countable if its projection is
  have aux {A n} (hA : A ∈ K) (hAY : A ⊆ ZFSet.prod X ZFSet.omega)
      (hn : ∀ x m, ZFSet.pair x m ∈ A → m = n)
      (h : IsCountableIn K (ZFSet.sep (fun x ↦ ∃ m ∈ ZFSet.omega, ZFSet.pair x m ∈ A) X)) :
      IsCountableIn K A := by
    refine SouslinPair.countable_of_relation hA (sep_mem_of_definable ((Delta0Pred.bex_const trans
      hw (Delta0Pred.pair_mem_const trans nonempty hA 1 0)).toDefinable.of_iff fun _ _ ↦ Iff.rfl)
        hX) h (R := fun a x ↦ ∃ m ∈ ZFSet.omega, a = ZFSet.pair x m)
          ((Delta0Pred.bex_const trans hw (Delta0Pred.isPair trans nonempty 2 0 1)).toDefinable
            |>.of_iff fun _ _ ↦ Iff.rfl) (fun a ha ↦ ?_) ?_
    · obtain ⟨x, hx, m, hm, rfl⟩ := ZFSet.mem_prod.mp (hAY ha)
      exact ⟨x, ZFSet.mem_sep.mpr ⟨hx, m, hm, ha⟩, m, hm, rfl⟩
    rintro _ ha _ hb x - ⟨m, -, rfl⟩ ⟨m', -, rfl⟩
    rw [hn _ _ ha, hn _ _ hb]
  refine ⟨fun a ha ↦ ?_, fun a b c hab hbc ↦ ?_, fun a b c hac hbc ↦ ?_, fun c hc ↦ ?_,
    fun C hC hCY h ↦ ?_⟩
  · obtain ⟨x, -, y, -, n, -, rfl, he, h⟩ := mem_colourOrder.mp ha
    exact T.irrefl y ((ZFSet.pair_inj.mp he).1 ▸ h)
  · obtain ⟨x, hx, y, -, n, hn, rfl, rfl, h⟩ := mem_colourOrder.mp hab
    obtain ⟨y', -, z, hz, n', -, he, rfl, h'⟩ := mem_colourOrder.mp hbc
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact mem_colourOrder.mpr ⟨x, hx, z, hz, _, hn, rfl, rfl, T.trans _ _ _ h h'⟩
  · obtain ⟨x, hx, z, -, n, hn, rfl, rfl, h⟩ := mem_colourOrder.mp hac
    obtain ⟨y, hy, z', -, n', -, rfl, he, h'⟩ := mem_colourOrder.mp hbc
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    rcases T.tree _ _ _ h h' with rfl | h | h
    · exact .inl rfl
    · exact .inr (.inl (mem_colourOrder.mpr ⟨x, hx, y, hy, _, hn, rfl, rfl, h⟩))
    exact .inr (.inr (mem_colourOrder.mpr ⟨y, hy, x, hx, _, hn, rfl, rfl, h⟩))
  · obtain ⟨y, hy, n, hn, rfl⟩ := ZFSet.mem_prod.mp hc
    have hP {A c D : ZFSet.{u}} (hA : A ∈ K) (hc : c ∈ K) (hD : D ∈ K) :
        ZFSet.sep (fun x ↦ ZFSet.pair x c ∈ D) A ∈ K :=
      sep_mem_of_definable (((PureDelta0.pair_mem 0 1 2).toDefinable1 (M := K) [c, D]
        (by simp [hc, hD])).of_iff fun _ _ ↦ Iff.rfl) hA
    have hA := hP hY (trans hY hc) (colourOrder_mem hX hD)
    refine aux (n := n) hA ZFSet.sep_subset (fun x m h ↦ ?_) (isCountableIn_of_subset
      (sep_mem_of_definable ((Delta0Pred.bex_const trans hw
        (Delta0Pred.pair_mem_const trans nonempty hA 1 0)).toDefinable.of_iff fun _ _ ↦ Iff.rfl) hX)
      (hP hX (trans hX hy) hD) (fun x hx ↦ ?_) (T.preds y hy))
    · obtain ⟨_, _, _, _, k, -, he, he', -⟩ := mem_colourOrder.mp (ZFSet.mem_sep.mp h).2
      rw [(ZFSet.pair_inj.mp he).2, (ZFSet.pair_inj.mp he').2]
    obtain ⟨hx, m, -, hm⟩ := ZFSet.mem_sep.mp hx
    obtain ⟨_, _, _, _, k, -, he, he', hD⟩ := mem_colourOrder.mp (ZFSet.mem_sep.mp hm).2
    rw [← (ZFSet.pair_inj.mp he).1, ← (ZFSet.pair_inj.mp he').1] at hD
    exact ZFSet.mem_sep.mpr ⟨hx, hD⟩
  rcases ZFSet.eq_empty_or_nonempty C with rfl | ⟨c, hcC⟩
  · exact isCountableIn_empty
  obtain ⟨y, hy, n, hn, rfl⟩ := ZFSet.mem_prod.mp (hCY hcC)
  have hone (x m) (h' : ZFSet.pair x m ∈ C) : m = n := by
    by_cases he : ZFSet.pair x m = ZFSet.pair y n
    · exact (ZFSet.pair_inj.mp he).2
    rcases h _ h' _ hcC he with h | h <;>
      obtain ⟨_, _, _, _, k, -, he, he', -⟩ := mem_colourOrder.mp h <;>
      rw [(ZFSet.pair_inj.mp he).2, (ZFSet.pair_inj.mp he').2]
  refine aux hC hCY hone (T.chain _ (sep_mem_of_definable ((Delta0Pred.bex_const trans hw
    (Delta0Pred.pair_mem_const trans nonempty hC 1 0)).toDefinable.of_iff fun _ _ ↦ Iff.rfl) hX)
      ZFSet.sep_subset fun x hx y hy hne ↦ ?_)
  obtain ⟨-, m, -, hx⟩ := ZFSet.mem_sep.mp hx
  obtain ⟨-, m', -, hy⟩ := ZFSet.mem_sep.mp hy
  refine (h _ hx _ hy fun he ↦ hne (ZFSet.pair_inj.mp he).1).imp ?_ ?_ <;> intro h <;>
    obtain ⟨_, _, _, _, k, -, he, he', h⟩ := mem_colourOrder.mp h <;>
    rwa [(ZFSet.pair_inj.mp he).1, (ZFSet.pair_inj.mp he').1]

/-- Finite sets of coloured elements without comparable elements of one colour. -/
@[expose] def colourConditions (K : Set ZFSet.{u}) [TransitiveModel K] (X D : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (fun p ↦ ∀ a ∈ p, ∀ b ∈ p, ZFSet.pair a b ∉ colourOrder X D)
    (b3FinSubsetsIn K (ZFSet.prod X ZFSet.omega))

/-- Membership in the set of conditions. -/
theorem mem_colourConditions (hX : X ∈ K) : p ∈ colourConditions K X D ↔
    p ∈ K ∧ p ⊆ ZFSet.prod X ZFSet.omega ∧ IsFiniteIn K p ∧
      ∀ a ∈ p, ∀ b ∈ p, ZFSet.pair a b ∉ colourOrder X D := by
  refine ZFSet.mem_sep.trans ?_
  rw [mem_b3FinSubsetsIn (prod_mem hX omega_mem)]
  tauto

/-- The set of conditions belongs to the model. -/
theorem colourConditions_mem (hX : X ∈ K) (hD : D ∈ K) : colourConditions K X D ∈ K :=
  sep_mem_of_definable ((DefinablePred.ball trans 0 (DefinablePred.ball trans 1
    (Delta0Pred.pair_mem_const trans nonempty (colourOrder_mem hX hD) 1 0).toDefinable.not)).of_iff
      fun _ _ ↦ Iff.rfl) (b3FinSubsetsIn_mem (prod_mem hX omega_mem))

theorem empty_mem_colourConditions (hX : X ∈ K) :
    (∅ : ZFSet.{u}) ∈ colourConditions K X D :=
  (mem_colourConditions hX).mpr ⟨empty_mem K, ZFSet.empty_subset _, isFiniteIn_empty,
    fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩

theorem pair_mem_reverse {P : ZFSet.{u}} :
    ZFSet.pair p q ∈ ZFSet.pairSep (fun p q ↦ q ⊆ p) P P ↔ p ∈ P ∧ q ∈ P ∧ q ⊆ p := by
  rw [ZFSet.mem_pairSep]
  exact ⟨fun ⟨a, ha, b, hb, he, h⟩ ↦ by
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨ha, hb, h⟩, fun ⟨ha, hb, h⟩ ↦ ⟨_, ha, _, hb, rfl, h⟩⟩

/-- **The specialising poset** of an order `D` on `X`. -/
@[expose] def colourPoset (K : Set ZFSet.{u}) [TransitiveModel K] (X D : ZFSet.{u}) (hX : X ∈ K)
    (hD : D ∈ K) : ForcingPoset K where
  P := colourConditions K X D
  le := ZFSet.pairSep (fun p q ↦ q ⊆ p) (colourConditions K X D) (colourConditions K X D)
  one := ∅
  P_mem := colourConditions_mem hX hD
  le_mem := pairSep_mem ((PureDelta0.subset 1 0).toDefinablePred.of_iff fun _ _ ↦ Iff.rfl)
    (colourConditions_mem hX hD) (colourConditions_mem hX hD)
  one_mem := empty_mem K
  one_mem_P := empty_mem_colourConditions hX
  le_subset z hz := by
    obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  le_refl p hp := pair_mem_reverse.mpr ⟨hp, hp, fun _ h ↦ h⟩
  le_trans p q r h h' := by
    obtain ⟨hp, -, h⟩ := pair_mem_reverse.mp h
    obtain ⟨-, hr, h'⟩ := pair_mem_reverse.mp h'
    exact pair_mem_reverse.mpr ⟨hp, hr, fun _ hx ↦ h (h' hx)⟩
  le_one p hp := pair_mem_reverse.mpr ⟨hp, empty_mem_colourConditions hX, ZFSet.empty_subset _⟩

variable {hX : X ∈ K} {hD : D ∈ K}

/-- The order of the specialising poset is reverse inclusion. -/
theorem colourPoset_le_iff : (colourPoset K X D hX hD).Le p q ↔
    p ∈ colourConditions K X D ∧ q ∈ colourConditions K X D ∧ q ⊆ p := pair_mem_reverse

/-- The specialising poset of a set of size ℵ₁ has size ℵ₁. -/
theorem hasInjectionIn_colourPoset (h : HasInjectionIn K X (aleph1In K)) :
    HasInjectionIn K (colourPoset K X D hX hD).P (aleph1In K) := by
  have hw : ZFSet.omega.{u} ∈ K := omega_mem
  have h1 := aleph1In_mem (M := K)
  have hY := prod_mem hX hw
  have hs := omega_subset_alephNatIn (M := K) 1
  have hi : HasInjectionIn K (ZFSet.prod X ZFSet.omega) (aleph1In K) :=
    hasInjectionIn_trans hY (prod_mem h1 h1) h1 (hasInjectionIn_prod_map hX hw h1 h1 h
      (hasInjectionIn_of_subset hw hs)) (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In hs)
  exact hasInjectionIn_trans (colourConditions_mem hX hD) (b3FinSubsetsIn_mem hY) h1
    (hasInjectionIn_of_subset (colourConditions_mem hX hD) fun p h ↦
      (ZFSet.mem_sep.mp (show p ∈ colourConditions K X D from h)).1)
      (b3_hasInjectionIn_finSubsetsIn hY h1 isCardinalIn_aleph1In hs hi)

/-- A model in which the order is thin has no uncountable antichain of the specialising poset. -/
theorem ThinOrder.thinIn {N : Set ZFSet.{u}} [TransitiveModel N] (hKN : K ⊆ N)
    (T : ThinOrder N X D) : ThinIn N (colourPoset K X D hX hD) := by
  intro A hA hAP hanti
  have hXN := hKN hX
  have hDN := hKN hD
  have hm {p} (hp : p ∈ A) := (mem_colourConditions hX).mp (hAP hp)
  refine (thinOrder_colourOrder T hXN hDN).isCountableIn_of_crossing (prod_mem hXN omega_mem)
    (colourOrder_mem hXN hDN) hA (fun p hp ↦ ?_) (fun p hp ↦ (hm hp).2.1) (fun p hp ↦ (hm hp).2.2.2)
      fun p hp q hq hne ↦ ?_
  · obtain ⟨n, f, hf, hb⟩ := (hm hp).2.2.1
    exact ⟨n, f, hKN hf, hb⟩
  by_contra hno
  push Not at hno
  obtain ⟨hpK, hpY, hpf, hpD⟩ := hm hp
  obtain ⟨hqK, hqY, hqf, hqD⟩ := hm hq
  have hu : p ∪ q ∈ colourConditions K X D := by
    refine (mem_colourConditions hX).mpr ⟨union_mem hpK hqK, fun z hz ↦
      (ZFSet.mem_union.mp hz).elim (hpY ·) (hqY ·), isFiniteIn_union hpK hqK hpf hqf,
        fun a ha b hb ↦ ?_⟩
    rcases ZFSet.mem_union.mp ha with ha | ha <;> rcases ZFSet.mem_union.mp hb with hb | hb
    exacts [hpD a ha b hb, (hno a ha b hb).1, (hno b hb a ha).2, hqD a ha b hb]
  exact hanti p hp q hq hne ⟨p ∪ q, hu,
    colourPoset_le_iff.mpr ⟨hu, hAP hp, fun _ h ↦ ZFSet.mem_union.mpr (.inl h)⟩,
    colourPoset_le_iff.mpr ⟨hu, hAP hq, fun _ h ↦ ZFSet.mem_union.mpr (.inr h)⟩⟩

/-- Conditions giving a colour to `x`. -/
@[expose] def coloured (K : Set ZFSet.{u}) [TransitiveModel K] (X D x : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun p ↦ ∃ n ∈ ZFSet.omega, ZFSet.pair x n ∈ p) (colourConditions K X D)

/-- The set of conditions giving a colour to an element belongs to the model. -/
theorem coloured_mem (hX : X ∈ K) (hD : D ∈ K) (hx : x ∈ K) : coloured K X D x ∈ K :=
  sep_mem_of_definable (((PureDelta0.bex 2 (PureDelta0.pair_mem 2 0 1)).toDefinable1 (M := K)
    [x, ZFSet.omega] (by simp [hx, omega_mem (M := K)])).of_iff fun _ _ ↦ Iff.rfl)
      (colourConditions_mem hX hD)

/-- A condition uses finitely many colours, so any element can be given a fresh one. -/
theorem coloured_dense (hx : x ∈ X) (hirr : ZFSet.pair x x ∉ D) :
    (colourPoset K X D hX hD).IsDense (coloured K X D x) := by
  intro p hp
  obtain ⟨hpK, hpY, hpf, hpD⟩ := (mem_colourConditions hX).mp hp
  have hxK := trans hX hx
  -- a colour not used by `p`
  obtain ⟨n, hn⟩ : ∃ n : ℕ, ∀ y, ZFSet.pair y (zfNat.{u} n) ∉ p := by
    by_contra h
    push Not at h
    choose f hf using h
    refine Set.infinite_range_of_injective (f := fun n ↦ ZFSet.pair (f n) (zfNat.{u} n))
      (fun m n h ↦ zfNat_injective (ZFSet.pair_inj.mp h).2)
        ((CohenSymmetry.finite_out hpf).subset ?_)
    rintro _ ⟨n, rfl⟩
    exact hf n
  have hnw := zfNat_mem_omega.{u} n
  have hz : ZFSet.pair x (zfNat.{u} n) ∈ K := pair_mem hxK (trans omega_mem hnw)
  have hq : insert (ZFSet.pair x (zfNat.{u} n)) p ∈ colourConditions K X D := by
    refine (mem_colourConditions hX).mpr ⟨insert_mem hz hpK, fun z h ↦ ?_,
      isFiniteIn_insert hz hpK hpf, fun a ha b hb hab ↦ ?_⟩
    · rcases ZFSet.mem_insert_iff.mp h with rfl | h
      · exact ZFSet.pair_mem_prod.mpr ⟨hx, hnw⟩
      exact hpY h
    obtain ⟨y, -, z, -, m, -, rfl, rfl, hD⟩ := mem_colourOrder.mp hab
    rcases ZFSet.mem_insert_iff.mp ha with ha' | ha' <;>
      rcases ZFSet.mem_insert_iff.mp hb with hb' | hb'
    · rw [(ZFSet.pair_inj.mp ha').1, (ZFSet.pair_inj.mp hb').1] at hD
      exact hirr hD
    · exact hn z ((ZFSet.pair_inj.mp ha').2 ▸ hb')
    · exact hn y ((ZFSet.pair_inj.mp hb').2 ▸ ha')
    exact hpD _ ha' _ hb' hab
  exact ⟨_, ZFSet.mem_sep.mpr ⟨hq, _, hnw, ZFSet.mem_insert _ _⟩,
    colourPoset_le_iff.mpr ⟨hq, hp, fun _ h ↦ ZFSet.mem_insert_of_mem _ h⟩⟩

end Colour

/-- Martin's axiom at ℵ₁ for the posets of size at most ℵ₁ whose product with `T` is ccc. -/
@[expose] def MartinAxiomFor (N : Set ZFSet.{u}) [TransitiveModel N] (T : ForcingPoset N) : Prop :=
  ∀ poset : ForcingPoset N, HasCCC N (b3ProdPoset poset T) →
    HasInjectionIn N poset.P (aleph1In N) → ∀ 𝒟 ∈ N, HasInjectionIn N 𝒟 (aleph1In N) →
      (∀ D ∈ 𝒟, poset.IsDense D) → ∃ H ∈ N, H ⊆ poset.P ∧ poset.one ∈ H ∧
        (∀ p ∈ H, ∀ q ∈ poset.P, poset.Le p q → q ∈ H) ∧
        (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, poset.Le r p ∧ poset.Le r q) ∧
        ∀ D ∈ 𝒟, ∃ p ∈ H, p ∈ D

/-- **No Souslin tree after forcing with `S`.** If `S` is a coherent Souslin tree and Martin's axiom
at ℵ₁ holds for the posets with a ccc product with `S`, then there is no Souslin tree in the
extension by `S`. -/
theorem not_existsBinarySouslinTreeIn (N : CTM.{u}) {S : ZFSet.{u}} (hS : S ∈ N.carrier)
    (hT : IsBinarySouslinTreeIn N.carrier S) (hc : Coherent S)
    (hMA : MartinAxiomFor N.carrier (b3SouslinTreePoset S hS hT)) {b : Set ZFSet.{u}}
    (hb : IsGeneric (b3SouslinTreePoset S hS hT) b) :
    ¬ ExistsBinarySouslinTreeIn (N.extend _ hb).carrier := by
  intro hsou
  obtain ⟨X, hX, D, hD, hXi, hthin, hcol⟩ := exists_thinOrder hc hb hsou
  have h1 := aleph1In_mem (M := N.carrier)
  let Q := colourPoset N.carrier X D hX hD
  have hprod : HasCCC N.carrier (b3ProdPoset Q (b3SouslinTreePoset S hS hT)) :=
    prod_hasCCC_of_thinIn (b3SouslinTreePoset_hasCCC S hS hT) fun H hH ↦
      (hthin H hH).thinIn (subset_genericExtension _ hH.one_mem)
  -- the dense sets of conditions which colour a given element
  let F := ZFSet.sep (fun A ↦ ∃ x ∈ X, (∀ p ∈ A, p ∈ Q.P ∧ ∃ n ∈ ZFSet.omega, ZFSet.pair x n ∈ p) ∧
    ∀ p ∈ Q.P, (∃ n ∈ ZFSet.omega, ZFSet.pair x n ∈ p) → p ∈ A) (powersetIn N.carrier Q.P)
  have hin (x p : ℕ) : DefinablePred N.carrier (fun ρ ↦ ∃ n ∈ ZFSet.omega,
      ZFSet.pair (ρ x) n ∈ ρ p) := (Delta0Pred.bex_const trans omega_mem
    (Delta0Pred.pair_mem trans nonempty (x + 1) 0 (p + 1))).toDefinable
  have hF : F ∈ N.carrier := sep_mem_of_definable ((DefinablePred.bex_const trans hX
    ((DefinablePred.ball trans 1 ((DefinablePred.mem_const Q.P_mem 0).and (hin 1 0))).and
      (DefinablePred.ball_const trans Q.P_mem ((hin 1 0).imp
        (DefinablePred.mem nonempty 0 2))))).of_iff fun _ _ ↦ Iff.rfl) (powersetIn_mem Q.P_mem)
  have hFm {A} (h : A ∈ F) : ∃ x ∈ X, A = coloured N.carrier X D x := by
    obtain ⟨-, x, hx, h₁, h₂⟩ := ZFSet.mem_sep.mp h
    exact ⟨x, hx, ZFSet.ext fun p ↦ ⟨fun hp ↦ ZFSet.mem_sep.mpr (h₁ p hp), fun hp ↦
      h₂ p (ZFSet.mem_sep.mp hp).1 (ZFSet.mem_sep.mp hp).2⟩⟩
  have hFx {x} (hx : x ∈ X) : coloured N.carrier X D x ∈ F :=
    ZFSet.mem_sep.mpr ⟨(mem_powersetIn Q.P_mem).mpr ⟨coloured_mem hX hD (trans hX hx),
      ZFSet.sep_subset⟩, x, hx, fun p hp ↦ ZFSet.mem_sep.mp hp, fun p hp h ↦
        ZFSet.mem_sep.mpr ⟨hp, h⟩⟩
  have hFi : HasInjectionIn N.carrier F (aleph1In N.carrier) := by
    refine hasInjectionIn_trans hF hX h1 (hasInjectionIn_of_hasSurjectionIn hF hX ?_) hXi
    let R (x A : ZFSet.{u}) := (∀ p ∈ A, p ∈ Q.P ∧ ∃ n ∈ ZFSet.omega, ZFSet.pair x n ∈ p) ∧
      ∀ p ∈ Q.P, (∃ n ∈ ZFSet.omega, ZFSet.pair x n ∈ p) → p ∈ A
    have hR : Definable2 N.carrier R :=
      ((DefinablePred.ball trans 1 ((DefinablePred.mem_const Q.P_mem 0).and (hin 1 0))).and
        (DefinablePred.ball_const trans Q.P_mem ((hin 1 0).imp
          (DefinablePred.mem nonempty 0 2)))).of_iff fun _ _ ↦ Iff.rfl
    have he {x A} (h : R x A) : A = coloured N.carrier X D x :=
      ZFSet.ext fun p ↦ ⟨fun hp ↦ ZFSet.mem_sep.mpr (h.1 p hp), fun hp ↦
        h.2 p (ZFSet.mem_sep.mp hp).1 (ZFSet.mem_sep.mp hp).2⟩
    obtain ⟨g, hg, hgf, hgs⟩ := Singular.select_rel hX hF hR fun x hx ↦
      ⟨_, hFx hx, fun p hp ↦ ZFSet.mem_sep.mp hp, fun p hp h ↦ ZFSet.mem_sep.mpr ⟨hp, h⟩⟩
    refine ⟨g, hg, hgf, fun A hA ↦ ?_⟩
    obtain ⟨x, hx, rfl⟩ := hFm hA
    obtain ⟨A, hA, -⟩ := hgf.2 x hx
    exact ⟨x, hx, he (hgs x A hA) ▸ hA⟩
  have hirr (x) : ZFSet.pair x x ∉ D := (hthin b hb).irrefl x
  obtain ⟨H, hH, hHP, -, -, hdir, hmeet⟩ := hMA Q hprod (hasInjectionIn_colourPoset hXi) F hF hFi
    fun A hA ↦ by
      obtain ⟨x, hx, rfl⟩ := hFm hA
      exact coloured_dense hx (hirr x)
  obtain ⟨x, hx, y, hy, n, hn, hxc, hyc, hxy⟩ := hcol _ (sUnion_mem hH) fun x hx ↦ by
    obtain ⟨p, hp, h⟩ := hmeet _ (hFx hx)
    obtain ⟨-, n, hn, h⟩ := ZFSet.mem_sep.mp h
    exact ⟨n, hn, ZFSet.mem_sUnion.mpr ⟨p, hp, h⟩⟩
  obtain ⟨p, hp, hxp⟩ := ZFSet.mem_sUnion.mp hxc
  obtain ⟨q, hq, hyq⟩ := ZFSet.mem_sUnion.mp hyc
  obtain ⟨r, hr, hrp, hrq⟩ := hdir p hp q hq
  exact ((mem_colourConditions hX).mp (hHP hr)).2.2.2 _ ((colourPoset_le_iff.mp hrp).2.2 hxp) _
    ((colourPoset_le_iff.mp hrq).2.2 hyq) (mem_colourOrder.mpr ⟨x, hx, y, hy, n, hn, rfl, rfl, hxy⟩)

end TopologyByExample.Forcing.CoherentTree
