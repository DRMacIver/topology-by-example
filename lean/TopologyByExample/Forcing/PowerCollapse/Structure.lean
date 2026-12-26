/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PowerCollapse.Collapse
public import TopologyByExample.Forcing.Iteration.CountableSupport
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Iteration.FiniteSupport
import TopologyByExample.Forcing.Layer018
import TopologyByExample.Forcing.Layer028
import TopologyByExample.Forcing.MillerModels.CollapseReflection
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PowerCollapse.Sequences

/-!
# Structures in the extension by a collapse

Collapse a set to `ω₂` by partial functions of size at most `ℵ₁`. Let `U` be a subset, in the
extension, of a set `E` of the ground model. Suppose that `U` satisfies at most `ℵ₂` requirements,
and that each of them follows from the facts that all members of some set `a` belong to `U` and
that no member of some set `b` does, where `a` and `b` belong to the ground model. Suppose that in
the ground model a set which satisfies all requirements has a subset of size at most `ℵ₁` with a
property `Ψ`. Then `U` has a subset in the ground model with the property `Ψ`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

private theorem pair_apply {a b f x : ZFSet.{u}} (hf : ZFSet.IsFunc a b f) (hx : x ∈ a) :
    ZFSet.pair x (apply f x) ∈ f := by
  obtain ⟨y, hy, -⟩ := hf.2 x hx
  rwa [apply_eq_of_mem (isFunction_of_isFunc hf) hy]

private theorem ran_subset {a b f : ZFSet.{u}} (hf : ZFSet.IsFunc a b f) : ran f ⊆ b := fun _ hy ↦
  have ⟨_, h⟩ := mem_ran.mp hy
  (ZFSet.pair_mem_prod.mp (hf.1 h)).2

/-- Some sets `a` and `b` in `M` of members of `E`, where all members of `a` and no members of `b`
belong to `U`, ensure the property `Φ`: it holds for all pairs of sets which contain `a` and `b`. -/
@[expose] def Ensured (M : Set ZFSet.{u}) [TransitiveModel M] (E U : ZFSet.{u})
    (Φ : ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ∃ a ∈ powersetIn M E, ∃ b ∈ powersetIn M E, a ⊆ U ∧ (∀ e ∈ b, e ∉ U) ∧
    ∀ p q, a ⊆ p → b ⊆ q → Φ p q

namespace Ensured

variable {M : Set ZFSet.{u}} [TransitiveModel M] {E U e : ZFSet.{u}}
  {Φ Φ' : ZFSet.{u} → ZFSet.{u} → Prop}

theorem mono (h : Ensured M E U Φ) (hi : ∀ p q, Φ p q → Φ' p q) : Ensured M E U Φ' :=
  let ⟨a, ha, b, hb, h1, h2, h3⟩ := h
  ⟨a, ha, b, hb, h1, h2, fun p q hp hq ↦ hi p q (h3 p q hp hq)⟩

theorem and (hE : E ∈ M) (h : Ensured M E U Φ) (h' : Ensured M E U Φ') :
    Ensured M E U fun p q ↦ Φ p q ∧ Φ' p q := by
  obtain ⟨a, ha, b, hb, h1, h2, h3⟩ := h
  obtain ⟨a', ha', b', hb', h1', h2', h3'⟩ := h'
  have hu {x y : ZFSet.{u}} (hx : x ∈ powersetIn M E) (hy : y ∈ powersetIn M E) :
      x ∪ y ∈ powersetIn M E := by
    obtain ⟨hx, hxE⟩ := (mem_powersetIn hE).mp hx
    obtain ⟨hy, hyE⟩ := (mem_powersetIn hE).mp hy
    exact (mem_powersetIn hE).mpr ⟨union_mem hx hy, fun _ h ↦ (ZFSet.mem_union.mp h).elim
      (hxE ·) (hyE ·)⟩
  exact ⟨a ∪ a', hu ha ha', b ∪ b', hu hb hb', fun _ h ↦ (ZFSet.mem_union.mp h).elim (h1 ·) (h1' ·),
    fun e h ↦ (ZFSet.mem_union.mp h).elim (h2 e) (h2' e), fun p q hp hq ↦
      ⟨h3 p q (fun _ h ↦ hp (ZFSet.mem_union.mpr (.inl h)))
        fun _ h ↦ hq (ZFSet.mem_union.mpr (.inl h)),
      h3' p q (fun _ h ↦ hp (ZFSet.mem_union.mpr (.inr h)))
        fun _ h ↦ hq (ZFSet.mem_union.mpr (.inr h))⟩⟩

/-- A set of non-members in the ground model is ensured. -/
theorem neg_set (hE : E ∈ M) {b : ZFSet.{u}} (hb : b ∈ powersetIn M E) (h : ∀ e ∈ b, e ∉ U) :
    Ensured M E U fun _ q ↦ b ⊆ q :=
  ⟨∅, (mem_powersetIn hE).mpr ⟨empty_mem M, ZFSet.empty_subset _⟩, b, hb, ZFSet.empty_subset _, h,
    fun _ _ _ h ↦ h⟩

theorem of_true (hE : E ∈ M) (h : ∀ p q, Φ p q) : Ensured M E U Φ :=
  (neg_set hE ((mem_powersetIn hE).mpr ⟨empty_mem M, ZFSet.empty_subset _⟩)
    fun e he ↦ (ZFSet.notMem_empty e he).elim).mono fun p q _ ↦ h p q

theorem neg (hE : E ∈ M) (he : e ∈ E) (h : e ∉ U) : Ensured M E U fun _ q ↦ e ∈ q :=
  (neg_set hE ((mem_powersetIn hE).mpr ⟨singleton_mem (trans hE he), fun _ hx ↦
    ZFSet.mem_singleton.mp hx ▸ he⟩) fun _ hx ↦ ZFSet.mem_singleton.mp hx ▸ h).mono
      fun _ _ hq ↦ hq (ZFSet.mem_singleton.mpr rfl)

theorem pos (hE : E ∈ M) (he : e ∈ E) (h : e ∈ U) : Ensured M E U fun p _ ↦ e ∈ p :=
  ⟨{e}, (mem_powersetIn hE).mpr ⟨singleton_mem (trans hE he), fun _ hx ↦
    ZFSet.mem_singleton.mp hx ▸ he⟩, ∅, (mem_powersetIn hE).mpr ⟨empty_mem M,
      ZFSet.empty_subset _⟩, fun _ hx ↦ ZFSet.mem_singleton.mp hx ▸ h,
        fun e he ↦ (ZFSet.notMem_empty e he).elim, fun _ _ hp _ ↦ hp (ZFSet.mem_singleton.mpr rfl)⟩

end Ensured

/-- Two statements in `K` contradict each other, or `K` states of all members of some set with the
property `Ψ` that they belong to the structure. -/
private def Good (M : Set ZFSet.{u}) (Ψ : ZFSet.{u} → Prop) (K : ZFSet.{u}) : Prop :=
  (∃ s ∈ K, ∃ t ∈ K, ∃ a ∈ M, ∃ b ∈ M, ∃ a' ∈ M, ∃ b' ∈ M, s = ZFSet.pair a b ∧
    t = ZFSet.pair a' b' ∧ ∃ e ∈ a, e ∈ b') ∨
  ∃ Y ∈ M, Ψ Y ∧ ∀ e ∈ Y, ∃ s ∈ K, ∃ a ∈ M, ∃ b ∈ M, s = ZFSet.pair a b ∧ e ∈ a

/-- The sets `Pos` and `Neg` given by the statements in `B` satisfy the requirements, and if they
are disjoint then a small part of `B` is good. -/
private theorem exists_good {M : Set ZFSet.{u}} [TransitiveModel M] {B E I : ZFSet.{u}}
    (hB : B ∈ M) (hE : E ∈ M)
    (hBZ : B ⊆ ZFSet.prod (powersetIn M E) (powersetIn M E))
    {Φ : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    {Ψ : ZFSet.{u} → Prop}
    (h : ∀ Pos ∈ powersetIn M E, ∀ Neg ∈ powersetIn M E, (∀ e ∈ Pos, e ∉ Neg) →
      (∀ i ∈ I, Φ i Pos Neg) → ∃ Y ∈ M, Y ⊆ Pos ∧ HasInjectionIn M Y (aleph1In M) ∧ Ψ Y)
    (hs : ∀ i ∈ I, ∃ s ∈ B, ∃ a ∈ M, ∃ b ∈ M, s = ZFSet.pair a b ∧
      ∀ p ∈ powersetIn M E, ∀ q ∈ powersetIn M E, a ⊆ p → b ⊆ q → Φ i p q) :
    ∃ K ∈ M, K ⊆ B ∧ HasInjectionIn M K (aleph1In M) ∧ Good M Ψ K := by
  have hpr {a b : ZFSet.{u}} (hab : ZFSet.pair a b ∈ B) : a ⊆ E ∧ b ⊆ E := by
    obtain ⟨ha, hb⟩ := ZFSet.pair_mem_prod.mp (hBZ hab)
    exact ⟨((mem_powersetIn hE).mp ha).2, ((mem_powersetIn hE).mp hb).2⟩
  let Pos := ZFSet.sep (fun e ↦ ∃ s ∈ B, ∃ a ∈ M, ∃ b ∈ M, s = ZFSet.pair a b ∧ e ∈ a) E
  let Neg := ZFSet.sep (fun e ↦ ∃ s ∈ B, ∃ a ∈ M, ∃ b ∈ M, s = ZFSet.pair a b ∧ e ∈ b) E
  have hPos : Pos ∈ M := sep_mem_of_definable (by zfdef) hE
  have hNeg : Neg ∈ M := sep_mem_of_definable (by zfdef) hE
  by_cases hc : ∀ e ∈ Pos, e ∉ Neg
  swap
  · push Not at hc
    obtain ⟨e, he, he'⟩ := hc
    obtain ⟨-, s, hsB, a, ha, b, hb, rfl, hea⟩ := ZFSet.mem_sep.mp he
    obtain ⟨-, t, htB, a', ha', b', hb', rfl, heb⟩ := ZFSet.mem_sep.mp he'
    have h1 := trans hB hsB
    have h2 := trans hB htB
    refine ⟨{ZFSet.pair a b, ZFSet.pair a' b'}, insert_mem h1 (singleton_mem h2), fun z hz ↦ ?_,
      smallIn_insert h1 (singleton_mem h2) ?_, .inl ⟨_, ZFSet.mem_pair.mpr (.inl rfl), _,
        ZFSet.mem_pair.mpr (.inr rfl), a, ha, b, hb, a', ha', b', hb', rfl, rfl, e, hea, heb⟩⟩
    · rcases ZFSet.mem_pair.mp hz with rfl | rfl <;> assumption
    · have := smallIn_insert h2 (empty_mem M) smallIn_empty
      rwa [LawfulSingleton.insert_empty_eq] at this
  obtain ⟨Y, hY, hYP, hY1, hΨ⟩ := h Pos ((mem_powersetIn hE).mpr ⟨hPos, ZFSet.sep_subset⟩) Neg
    ((mem_powersetIn hE).mpr ⟨hNeg, ZFSet.sep_subset⟩) hc fun i hi ↦ by
      obtain ⟨s, hsB, a, ha, b, hb, rfl, hab⟩ := hs i hi
      exact hab _ ((mem_powersetIn hE).mpr ⟨hPos, ZFSet.sep_subset⟩) _
        ((mem_powersetIn hE).mpr ⟨hNeg, ZFSet.sep_subset⟩) (fun e he ↦
          ZFSet.mem_sep.mpr ⟨(hpr hsB).1 he, _, hsB, a, ha, b, hb,
        rfl, he⟩) fun e he ↦ ZFSet.mem_sep.mpr ⟨(hpr hsB).2 he, _, hsB, a, ha, b, hb, rfl, he⟩
  -- Choose for each member of `Y` a statement about it.
  obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable
    (P := fun e s ↦ ∃ a ∈ M, ∃ b ∈ M, s = ZFSet.pair a b ∧ e ∈ a) hY hB (by zfdef) fun e he ↦ by
      obtain ⟨-, s, hsB, h⟩ := ZFSet.mem_sep.mp (hYP he)
      exact ⟨s, hsB, h⟩
  refine ⟨ran f, ran_mem hf, ran_subset hff, hasInjectionIn_trans (ran_mem hf) hY aleph1In_mem
    (hasInjectionIn_ran_of_func hY hf hff) hY1, .inr ⟨Y, hY, hΨ, fun e he ↦ ?_⟩⟩
  exact ⟨apply f e, mem_ran.mpr ⟨e, pair_apply hff he⟩, hfs e he⟩

variable (M : CTM.{u}) {A : ZFSet.{u}} (hA : A ∈ M.carrier) {G : Set ZFSet.{u}}
  (hG : IsGeneric (collapseAleph2Poset M.carrier A hA) G)

/-- **Reflection of structures below the collapse.** Let `U` be a set in the extension by the
collapse, and let each of at most `ℵ₂` requirements `Φ i` be ensured by the members of `U` in some
set and the non-members in some set of the ground model. If each pair of disjoint sets of the ground
model which satisfies all requirements has a small set with the property `Ψ` contained in its first
member, then `U` has a subset in the ground model with this property. -/
theorem collapseAleph2_structure {E I U : ZFSet.{u}} (hE : E ∈ M.carrier) (hI : I ∈ M.carrier)
    (hI2 : HasInjectionIn M.carrier I (aleph2In M.carrier))
    (hU : U ∈ (M.extend (collapseAleph2Poset M.carrier A hA) hG).carrier)
    {Φ : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} {Ψ : ZFSet.{u} → Prop}
    (hΦ : Definable3 M.carrier Φ) (hΨ : Definable1 M.carrier Ψ)
    (h : ∀ Pos ∈ powersetIn M.carrier E, ∀ Neg ∈ powersetIn M.carrier E, (∀ e ∈ Pos, e ∉ Neg) →
      (∀ i ∈ I, Φ i Pos Neg) →
        ∃ Y ∈ M.carrier, Y ⊆ Pos ∧ HasInjectionIn M.carrier Y (aleph1In M.carrier) ∧ Ψ Y)
    (hUΦ : ∀ i ∈ I, Ensured M.carrier E U (Φ i)) :
    ∃ Y ∈ M.carrier, Y ⊆ U ∧ Ψ Y := by
  have hN := collapseAleph2_noNewAleph1Sequences M hA hG
  let N := (M.extend (collapseAleph2Poset M.carrier A hA) hG).carrier
  have hP := powersetIn_mem hE
  have hZ := prod_mem hP hP
  let H := ZFSet.sep (fun s ↦ ∃ a ∈ N, ∃ b ∈ N, s = ZFSet.pair a b ∧ a ⊆ U ∧ ∀ e ∈ b, e ∉ U)
    (ZFSet.prod (powersetIn M.carrier E) (powersetIn M.carrier E))
  have hH : H ∈ N := sep_mem_of_definable (by zfdef) (hN.subset hZ)
  have hHd {a b : ZFSet.{u}} (hab : ZFSet.pair a b ∈ H) : a ⊆ U ∧ ∀ e ∈ b, e ∉ U := by
    obtain ⟨-, a', -, b', -, he, h⟩ := ZFSet.mem_sep.mp hab
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h
  obtain ⟨K, -, hKH, -, hK⟩ := collapseAleph2_reflection M hA hG hI hZ hI2
    (Φ := fun i s ↦ ∃ a ∈ M.carrier, ∃ b ∈ M.carrier, s = ZFSet.pair a b ∧
      ∀ p ∈ powersetIn M.carrier E, ∀ q ∈ powersetIn M.carrier E, a ⊆ p → b ⊆ q → Φ i p q)
    (Ψ := Good M.carrier Ψ) (by zfdef [hΦ]) (by unfold Good; zfdef [hΨ]) hH ZFSet.sep_subset
    (fun i hi ↦ by
      obtain ⟨a, ha, b, hb, h1, h2, h3⟩ := hUΦ i hi
      have ha' := trans hP ha
      have hb' := trans hP hb
      exact ⟨ZFSet.pair a b, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩, a,
        hN.subset ha', b, hN.subset hb', rfl, h1, h2⟩, a, ha', b, hb', rfl,
        fun p _ q _ ↦ h3 p q⟩)
    fun B hB hBZ hs ↦ exists_good hB hE hBZ h hs
  rcases hK with ⟨s, hs, t, ht, a, -, b, -, a', -, b', -, rfl, rfl, e, he, he'⟩ |
    ⟨Y, hY, hΨY, hYK⟩
  · exact ((hHd (hKH ht)).2 e he' ((hHd (hKH hs)).1 he)).elim
  · refine ⟨Y, hY, fun e he ↦ ?_, hΨY⟩
    obtain ⟨s, hs, a, -, b, -, rfl, hea⟩ := hYK e he
    exact (hHd (hKH hs)).1 hea

end TopologyByExample.Forcing
