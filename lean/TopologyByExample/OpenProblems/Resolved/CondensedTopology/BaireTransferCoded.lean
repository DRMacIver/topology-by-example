/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.BModelsFilter
import TopologyByExample.Forcing.Combinatorics.DiamondStar
import TopologyByExample.Forcing.Cardinals.Unions
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Coding generic filters over countable submodels by reals

A real `z` codes a countable submodel `N` together with the order of a forcing poset, a table of
digits and one condition. The relation `CodedReads` between `z` and a real `x` says that `x` is
read from the table by a filter that contains the condition and meets the dense sets in `N`. It is
definable from one parameter, which can be taken in any smaller model.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.UniversalBaire

open TransitiveModel

/-- The set of possible entries of a code: a tag and three natural numbers. -/
@[expose] noncomputable def entries : ZFSet.{u} :=
  ZFSet.prod ZFSet.omega (ZFSet.prod ZFSet.omega (ZFSet.prod ZFSet.omega ZFSet.omega))

/-- The code `z` has the entry with tag `t` and values `a`, `b`, `d`. -/
@[expose] def Holds (c z t a b d : ZFSet.{u}) : Prop :=
  apply z (apply c (ZFSet.pair t (ZFSet.pair a (ZFSet.pair b d)))) = ∅

/-- The real `x` is read from the table coded by `z` by a filter that contains the condition
coded by `z` and meets the dense sets coded by `z`. -/
@[expose] def CodedReads (V : Set ZFSet.{u}) [TransitiveModel V] (c z x : ZFSet.{u}) : Prop :=
  ∃ K ∈ powersetIn V ZFSet.omega, (∀ a ∈ ZFSet.omega.{u}, Holds c z (zfNat 4) a ∅ ∅ → a ∈ K) ∧
    (∀ a ∈ K, ∀ b ∈ ZFSet.omega.{u}, Holds c z (zfNat 0) a b ∅ → b ∈ K) ∧
    (∀ a ∈ K, ∀ b ∈ ZFSet.omega.{u}, Holds c z (zfNat 1) a b ∅ →
      ∃ d ∈ K, Holds c z (zfNat 2) d b ∅) ∧
    ∀ a ∈ K, ∀ i ∈ ZFSet.omega.{u}, ∀ d ∈ ZFSet.omega.{u}, Holds c z (zfNat 3) a i d → d = apply x i

theorem definable_codedReads {V : Set ZFSet.{u}} [TransitiveModel V] {c : ZFSet.{u}} (hc : c ∈ V) :
    Definable2 V (CodedReads V c) := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have h (n : ℕ) : zfNat.{u} n ∈ V := trans hw (zfNat_mem_omega n)
  have h0 := h 0
  have h1 := h 1
  have h2 := h 2
  have h3 := h 3
  have h4 := h 4
  have he : (∅ : ZFSet.{u}) ∈ V := empty_mem _
  unfold CodedReads Holds
  zfdef

variable {W : Set ZFSet.{u}} [TransitiveModel W] {c : ZFSet.{u}}

/-- Every definable set of entries has a code. -/
private theorem exists_code (hc : c ∈ W) (hci : IsInjection entries ZFSet.omega c)
    {S : ZFSet.{u} → Prop} (hS : Definable1 W S) : ∃ z ∈ omegaFunsIn W,
      ∀ t ∈ ZFSet.omega.{u}, ∀ a ∈ ZFSet.omega.{u}, ∀ b ∈ ZFSet.omega.{u}, ∀ d ∈ ZFSet.omega.{u},
        Holds c z t a b d ↔ S (ZFSet.pair t (ZFSet.pair a (ZFSet.pair b d))) := by
  have hw : ZFSet.omega.{u} ∈ W := omega_mem
  have he : (∅ : ZFSet.{u}) ∈ W := empty_mem _
  have hE : entries.{u} ∈ W := prod_mem hw (prod_mem hw (prod_mem hw hw))
  let R (k v : ZFSet.{u}) : Prop := ∀ w ∈ entries.{u}, apply c w = k → (v = ∅ ↔ S w)
  have hR : Definable2 W R := by unfold R; zfdef [hS]
  obtain ⟨z, hz, hzf, hzR⟩ := exists_selector_of_definable hw hw hR fun k _ ↦ by
    have hinj {w w' : ZFSet.{u}} (hw : w ∈ entries.{u}) (hw' : w' ∈ entries.{u})
        (h : apply c w = k) (h' : apply c w' = k) : w = w' :=
      hci.2 w hw w' hw' k (h ▸ apply_mem_codomain hci.1 hw)
        ((pair_mem_iff_eq_apply hci.1 hw).mpr h.symm)
        ((pair_mem_iff_eq_apply hci.1 hw').mpr h'.symm)
    by_cases h : ∃ w ∈ entries.{u}, apply c w = k ∧ S w
    · obtain ⟨w, hw, hk, hs⟩ := h
      exact ⟨∅, ZFSet.omega_zero, fun w' hw' hk' ↦
        iff_of_true rfl (hinj hw hw' hk hk' ▸ hs)⟩
    exact ⟨zfNat 1, zfNat_mem_omega 1, fun w hw hk ↦
      iff_of_false (fun h1 ↦ ZFSet.notMem_empty (zfNat 0)
        (h1.subst (motive := (zfNat 0 ∈ ·)) (zfNat_mem_iff.mpr Nat.zero_lt_one)))
        fun hs ↦ h ⟨w, hw, hk, hs⟩⟩
  refine ⟨z, mem_omegaFunsIn.mpr ⟨hz, hzf⟩, fun t ht a ha b hb d hd ↦ ?_⟩
  have hm := ZFSet.pair_mem_prod.mpr
    ⟨ht, ZFSet.pair_mem_prod.mpr ⟨ha, ZFSet.pair_mem_prod.mpr ⟨hb, hd⟩⟩⟩
  exact hzR _ (apply_mem_codomain hci.1 hm) _ hm rfl

/-- The entries of the code of a submodel enumerated by `e`. -/
private def Entry (P : ForcingPoset W) (e T q w : ZFSet.{u}) : Prop :=
  ∃ a ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u}, ∃ d ∈ ZFSet.omega.{u},
    w = ZFSet.pair (zfNat 0) (ZFSet.pair a (ZFSet.pair b d)) ∧ P.Le (apply e a) (apply e b) ∨
    w = ZFSet.pair (zfNat 1) (ZFSet.pair a (ZFSet.pair b d)) ∧
      P.IsDenseBelow (apply e a) (apply e b) ∨
    w = ZFSet.pair (zfNat 2) (ZFSet.pair a (ZFSet.pair b d)) ∧ apply e a ∈ apply e b ∨
    w = ZFSet.pair (zfNat 3) (ZFSet.pair a (ZFSet.pair b d)) ∧
      ZFSet.pair (apply e a) (ZFSet.pair b d) ∈ T ∨
    w = ZFSet.pair (zfNat 4) (ZFSet.pair a (ZFSet.pair b d)) ∧ apply e a = q

private theorem definable_entry (P : ForcingPoset W) {e T q : ZFSet.{u}} (he : e ∈ W) (hT : T ∈ W)
    (hq : q ∈ W) : Definable1 W (Entry P e T q) := by
  have hw : ZFSet.omega.{u} ∈ W := omega_mem
  have h (n : ℕ) : zfNat.{u} n ∈ W := trans hw (zfNat_mem_omega n)
  have h0 := h 0
  have h1 := h 1
  have h2 := h 2
  have h3 := h 3
  have h4 := h 4
  have hP := P.P_mem
  have hl := P.le_mem
  unfold Entry ForcingPoset.IsDenseBelow ForcingPoset.Le
  zfdef

private theorem entry_iff {P : ForcingPoset W} {e T q a b d : ZFSet.{u}} (ha : a ∈ ZFSet.omega.{u})
    (hb : b ∈ ZFSet.omega.{u}) (hd : d ∈ ZFSet.omega.{u}) :
    (Entry P e T q (ZFSet.pair (zfNat 0) (ZFSet.pair a (ZFSet.pair b d))) ↔
      P.Le (apply e a) (apply e b)) ∧
    (Entry P e T q (ZFSet.pair (zfNat 1) (ZFSet.pair a (ZFSet.pair b d))) ↔
      P.IsDenseBelow (apply e a) (apply e b)) ∧
    (Entry P e T q (ZFSet.pair (zfNat 2) (ZFSet.pair a (ZFSet.pair b d))) ↔
      apply e a ∈ apply e b) ∧
    (Entry P e T q (ZFSet.pair (zfNat 3) (ZFSet.pair a (ZFSet.pair b d))) ↔
      ZFSet.pair (apply e a) (ZFSet.pair b d) ∈ T) ∧
    (Entry P e T q (ZFSet.pair (zfNat 4) (ZFSet.pair a (ZFSet.pair b d))) ↔ apply e a = q) := by
  have hn {i j : ℕ} : zfNat.{u} i = zfNat j ↔ i = j := zfNat_injective.eq_iff
  refine ⟨⟨?_, fun h ↦ ⟨a, ha, b, hb, d, hd, .inl ⟨rfl, h⟩⟩⟩,
    ⟨?_, fun h ↦ ⟨a, ha, b, hb, d, hd, .inr (.inl ⟨rfl, h⟩)⟩⟩,
    ⟨?_, fun h ↦ ⟨a, ha, b, hb, d, hd, .inr (.inr (.inl ⟨rfl, h⟩))⟩⟩,
    ⟨?_, fun h ↦ ⟨a, ha, b, hb, d, hd, .inr (.inr (.inr (.inl ⟨rfl, h⟩)))⟩⟩,
    ⟨?_, fun h ↦ ⟨a, ha, b, hb, d, hd, .inr (.inr (.inr (.inr ⟨rfl, h⟩)))⟩⟩⟩ <;>
  · rintro ⟨a', -, b', -, d', -, h⟩
    simp only [ZFSet.pair_inj, hn] at h
    rcases h with ⟨⟨h', rfl, rfl, rfl⟩, h⟩ | ⟨⟨h', rfl, rfl, rfl⟩, h⟩ | ⟨⟨h', rfl, rfl, rfl⟩, h⟩ |
      ⟨⟨h', rfl, rfl, rfl⟩, h⟩ | ⟨⟨h', rfl, rfl, rfl⟩, h⟩ <;>
    first | exact h | exact absurd h' (by decide)

/-- **Codes for submodels.** Let `e` enumerate a submodel `N` of `W`. One real of `W` codes `N`, a
table `T` and a condition `q`, and in every larger model a real is read by a filter for this code
if and only if it is read from `T` by a filter that contains `q` and meets the dense sets
in `N`. -/
theorem exists_reading_code (hc : c ∈ W) (hci : IsInjection entries ZFSet.omega c)
    (P : ForcingPoset W) {N e T q : ZFSet.{u}} (hN : N ∈ W) (he : e ∈ W)
    (hef : ZFSet.IsFunc ZFSet.omega N e) (hes : ∀ y ∈ N, ∃ a ∈ ZFSet.omega.{u}, apply e a = y)
    (hT : T ∈ W) (hq : q ∈ N) : ∃ z ∈ omegaFunsIn W, ∀ (V : Set ZFSet.{u}) [TransitiveModel V],
      W ⊆ V → ∀ x, CodedReads V c z x ↔ ∃ K ∈ V, K ⊆ N ∧
        MeetsBelow P {y | y ∈ N} {y | y ∈ K} ∧ q ∈ K ∧ Reads T {y | y ∈ K} x := by
  obtain ⟨z, hz, h⟩ := exists_code hc hci (definable_entry P he hT (trans hN hq))
  have hz0 : (∅ : ZFSet.{u}) ∈ ZFSet.omega.{u} := ZFSet.omega_zero
  have h0 {a b : ZFSet.{u}} (ha : a ∈ ZFSet.omega.{u}) (hb : b ∈ ZFSet.omega.{u}) :
      Holds c z (zfNat 0) a b ∅ ↔ P.Le (apply e a) (apply e b) :=
    (h _ (zfNat_mem_omega 0) a ha b hb ∅ hz0).trans (entry_iff ha hb hz0).1
  have h1 {a b : ZFSet.{u}} (ha : a ∈ ZFSet.omega.{u}) (hb : b ∈ ZFSet.omega.{u}) :
      Holds c z (zfNat 1) a b ∅ ↔ P.IsDenseBelow (apply e a) (apply e b) :=
    (h _ (zfNat_mem_omega 1) a ha b hb ∅ hz0).trans (entry_iff ha hb hz0).2.1
  have h2 {a b : ZFSet.{u}} (ha : a ∈ ZFSet.omega.{u}) (hb : b ∈ ZFSet.omega.{u}) :
      Holds c z (zfNat 2) a b ∅ ↔ apply e a ∈ apply e b :=
    (h _ (zfNat_mem_omega 2) a ha b hb ∅ hz0).trans (entry_iff ha hb hz0).2.2.1
  have h3 {a b d : ZFSet.{u}} (ha : a ∈ ZFSet.omega.{u}) (hb : b ∈ ZFSet.omega.{u})
      (hd : d ∈ ZFSet.omega.{u}) : Holds c z (zfNat 3) a b d ↔
        ZFSet.pair (apply e a) (ZFSet.pair b d) ∈ T :=
    (h _ (zfNat_mem_omega 3) a ha b hb d hd).trans (entry_iff ha hb hd).2.2.2.1
  have h4 {a : ZFSet.{u}} (ha : a ∈ ZFSet.omega.{u}) :
      Holds c z (zfNat 4) a ∅ ∅ ↔ apply e a = q :=
    (h _ (zfNat_mem_omega 4) a ha ∅ hz0 ∅ hz0).trans (entry_iff ha hz0 hz0).2.2.2.2
  refine ⟨z, hz, fun V _ hWV x ↦ ?_⟩
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hNV := hWV hN
  have heV := hWV he
  constructor
  · rintro ⟨K, hK, hk4, hk0, hk1, hk3⟩
    obtain ⟨hKV, hKs⟩ := (mem_powersetIn hw).mp hK
    let K' := ZFSet.sep (fun y ↦ ∃ a ∈ K, apply e a = y) N
    have hK' : K' ∈ V := sep_mem_of_definable (by zfdef) hNV
    have hm {a : ZFSet.{u}} (ha : a ∈ K) : apply e a ∈ K' :=
      ZFSet.mem_sep.mpr ⟨apply_mem_codomain hef (hKs ha), a, ha, rfl⟩
    refine ⟨K', hK', ZFSet.sep_subset, ⟨fun p q' hp hq' hle ↦ ?_, fun p E hp _ hE hd ↦ ?_⟩, ?_,
      fun p hp i hi d hd hpT ↦ ?_⟩
    · obtain ⟨-, a, ha, rfl⟩ := ZFSet.mem_sep.mp hp
      obtain ⟨b, hb, rfl⟩ := hes q' hq'
      exact hm (hk0 a ha b hb ((h0 (hKs ha) hb).mpr hle))
    · obtain ⟨-, a, ha, rfl⟩ := ZFSet.mem_sep.mp hp
      obtain ⟨b, hb, rfl⟩ := hes E hE
      obtain ⟨d, hd, hdb⟩ := hk1 a ha b hb ((h1 (hKs ha) hb).mpr hd)
      exact ⟨_, hm hd, apply_mem_codomain hef (hKs hd), (h2 (hKs hd) hb).mp hdb⟩
    · obtain ⟨a, ha, rfl⟩ := hes q hq
      exact hm (hk4 a ha ((h4 ha).mpr rfl))
    obtain ⟨-, a, ha, rfl⟩ := ZFSet.mem_sep.mp hp
    exact hk3 a ha i hi d hd ((h3 (hKs ha) hi hd).mpr hpT)
  · rintro ⟨K, hK, hKN, hKm, hqK, hread⟩
    let K' := ZFSet.sep (fun a ↦ apply e a ∈ K) ZFSet.omega
    have hK' : K' ∈ V := sep_mem_of_definable (by zfdef) hw
    refine ⟨K', (mem_powersetIn hw).mpr ⟨hK', ZFSet.sep_subset⟩, fun a ha h' ↦ ?_,
      fun a ha b hb h' ↦ ?_, fun a ha b hb h' ↦ ?_, fun a ha i hi d hd h' ↦ ?_⟩
    · exact ZFSet.mem_sep.mpr ⟨ha, ((h4 ha).mp h').symm ▸ hqK⟩
    · obtain ⟨haw, ha⟩ := ZFSet.mem_sep.mp ha
      exact ZFSet.mem_sep.mpr
        ⟨hb, hKm.upward ha (apply_mem_codomain hef hb) ((h0 haw hb).mp h')⟩
    · obtain ⟨haw, ha⟩ := ZFSet.mem_sep.mp ha
      obtain ⟨y, hy, hyN, hyb⟩ := hKm.meets ha (hKN ha) (apply_mem_codomain hef hb)
        ((h1 haw hb).mp h')
      obtain ⟨d, hd, rfl⟩ := hes y hyN
      exact ⟨d, ZFSet.mem_sep.mpr ⟨hd, hy⟩, (h2 hd hb).mpr hyb⟩
    obtain ⟨haw, ha⟩ := ZFSet.mem_sep.mp ha
    exact hread _ ha i hi d hd ((h3 haw hi hd).mp h')

assert_standard_axioms exists_reading_code

end TopologyByExample.Forcing.UniversalBaire
