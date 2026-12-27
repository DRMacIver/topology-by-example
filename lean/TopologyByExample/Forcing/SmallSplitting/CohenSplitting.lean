/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.Cardinals.SmallSets
public import TopologyByExample.Forcing.SmallSplitting.CohenReal
public import TopologyByExample.Forcing.SmallSplitting.ManySplit

/-!
# Splitting families after adding a Cohen real

A family of `ℵ₂` sets which split each infinite set with at most `ℵ₁` exceptions keeps this property
when a Cohen real is added (`ManySplitIn.extend`). For a name of an infinite set `x` and a condition
`p`, the set of numbers which some extension of `p` forces into `x` is infinite. There are countably
many of these sets, so all but `ℵ₁` members of the family split them all, and by genericity such a
member splits `x`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel FilterMiller CccPrecaliber CohenReal LargeMASplitting

/-- Adding a Cohen real preserves a family of `ℵ₂` sets which split each infinite set with at most
`ℵ₁` exceptions. -/
theorem ManySplitIn.extend (M : CTM.{u}) (h : ManySplitIn M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (realPoset M.carrier) G) : ManySplitIn (M.extend _ hG).carrier := by
  obtain ⟨S, hS, A, hA, hn, hS2, h⟩ := h
  have h1 : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ realPoset_hasCCC hG
  have h2 : aleph2In (M.extend _ hG).carrier = aleph2In M.carrier :=
    ccc_aleph2In_eq M _ realPoset_hasCCC hG
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := fun _ hx ↦
    subset_genericExtension _ hG.one_mem hx
  have up {a b : ZFSet.{u}} (h : HasInjectionIn M.carrier a b) :
      HasInjectionIn (M.extend _ hG).carrier a b := let ⟨f, hf, h⟩ := h; ⟨f, hsub hf, h⟩
  refine ⟨S, hsub hS, A, hsub hA, fun hs ↦ ?_, h2 ▸ up hS2, fun x hx hxi ↦ ?_⟩
  · refine not_hasInjectionIn_aleph2In_aleph1In (hasInjectionIn_trans aleph2In_mem (hsub hS)
      aleph1In_mem ?_ hs)
    rw [h2]
    exact up (hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hS aleph1In_mem hn)
  obtain ⟨E, hEd, hEm, hE⟩ := exists_nat_table M hG hx (omega_mem (M := M.carrier))
  have hEd' {t : (ℕ → ZFSet.{u}) → ZFSet.{u}} {a : (ℕ → ZFSet.{u}) → ℕ}
      (ht : DefTerm M.carrier t) (ha : FilterMiller.Term M.carrier a) :
      DefinablePred M.carrier (fun ρ ↦ E (t ρ) (a ρ)) := mixed (Q := E) hEd ht ha
  -- the numbers forced into the set by extensions of a condition
  let B (p : ℕ) (j : ZFSet.{u}) : Prop := ∃ q, Ext q p ∧ E j q
  have hB (p : ℕ) : ZFSet.sep (B p) ZFSet.omega ∈ M.carrier :=
    sep_mem_of_definable (by tvdef [pred_ext, hEd']) omega_mem
  have hBm {p : ℕ} {j : ZFSet.{u}} (hj : j ∈ ZFSet.omega) :
      j ∈ ZFSet.sep (B p) ZFSet.omega ↔ B p j := ZFSet.mem_sep.trans (and_iff_right hj)
  let I (p : ℕ) : Prop := ∀ m ∈ (ZFSet.omega : ZFSet.{u}), ∃ j ∈ (ZFSet.omega : ZFSet.{u}),
    m ∈ j ∧ B p j
  let C (p : ℕ) (ξ : ZFSet.{u}) : Prop := (∀ m ∈ (ZFSet.omega : ZFSet.{u}),
      ∃ j ∈ (ZFSet.omega : ZFSet.{u}), m ∈ j ∧ ZFSet.pair ξ j ∈ A ∧ B p j) ∧
    ∀ m ∈ (ZFSet.omega : ZFSet.{u}), ∃ j ∈ (ZFSet.omega : ZFSet.{u}),
      m ∈ j ∧ ZFSet.pair ξ j ∉ A ∧ B p j
  let T := ZFSet.sep (fun ξ ↦ ∃ p, I p ∧ ¬ C p ξ) S
  have hT : T ∈ M.carrier := sep_mem_of_definable (by
    unfold I C B
    tvdef [pred_ext, hEd']) hS
  have hTs : SmallIn M.carrier T := by
    refine smallIn_of_cover (I := ZFSet.omega) (R := fun p ξ ↦ I (de ℕ p) ∧ ¬ C (de ℕ p) ξ) hT
      omega_mem (smallIn_of_isCountableIn omega_mem isCountableIn_omega) (by
        unfold I C B
        tvdef [pred_ext, hEd']) (fun ξ hξ ↦ ?_) fun p _ U hU hUT hUp ↦ ?_
    · obtain ⟨-, p, hp⟩ := ZFSet.mem_sep.mp hξ
      exact ⟨en p, en_mem_omega p, by simpa using hp⟩
    · by_cases hI : I (de ℕ p)
      · obtain ⟨T', hT', hs, hc⟩ := h _ (hB (de ℕ p)) fun m hm ↦ by
          obtain ⟨j, hj, hmj, hjB⟩ := hI m hm
          exact ⟨j, hj, hmj, (hBm hj).mpr hjB⟩
        refine smallIn_of_subset hU hT' (fun ξ hξ ↦ by_contra fun hξT ↦ (hUp ξ hξ).2 ?_) hs
        obtain ⟨h3, h4⟩ := hc ξ (ZFSet.mem_sep.mp (hUT hξ)).1 hξT
        refine ⟨fun m hm ↦ ?_, fun m hm ↦ ?_⟩
        · obtain ⟨j, hj, hmj, h5, h6⟩ := h3 m hm
          exact ⟨j, hj, hmj, h5, (hBm hj).mp h6⟩
        · obtain ⟨j, hj, hmj, h5, h6⟩ := h4 m hm
          exact ⟨j, hj, hmj, h5, (hBm hj).mp h6⟩
      · refine smallIn_of_isCountableIn hU (isCountableIn_of_finite hU
          (Set.Subsingleton.finite fun ξ hξ ↦ (hI (hUp ξ hξ).1).elim))
  refine ⟨T, hsub hT, ?_, fun ξ hξ hξT ↦ ?_⟩
  · change HasInjectionIn _ T (aleph1In _)
    rw [h1]
    exact up hTs
  have hξM := trans hS hξ
  have hCξ (p : ℕ) (hp : I p) : C p ξ := by_contra fun h ↦ hξT (ZFSet.mem_sep.mpr ⟨hξ, p, hp, h⟩)
  -- some condition below which all these sets are infinite
  obtain ⟨p₀, hp₀, -, hp₀I⟩ := meets_nat hG (Φ := fun p ↦ (∀ q, Ext q p → I q) ∨ ¬ I p) (by
    unfold I B
    tvdef [pred_ext, hEd']) (zero_mem_nums hG) fun q _ ↦ by
      by_cases h : ∀ p, Ext p q → I p
      · exact ⟨q, .refl q, .inl h⟩
      · push Not at h
        obtain ⟨r, hr, h⟩ := h
        exact ⟨r, hr, .inr h⟩
  have hp₀I := hp₀I.resolve_right fun hn ↦ hn fun m hm ↦ by
    obtain ⟨j, hj, hmj, hjx⟩ := hxi m hm
    obtain ⟨q, hq, h⟩ := (hE j hj).mp hjx
    obtain ⟨r, -, h3, h4⟩ := nums_directed hG hp₀ hq
    exact ⟨j, hj, hmj, r, h3, hEm _ _ _ h4 h⟩
  refine ⟨fun m hm ↦ ?_, fun m hm ↦ ?_⟩ <;> have hmM := trans (M := M.carrier) omega_mem hm
  · obtain ⟨q, hq, -, j, hj, hmj, h3, h4⟩ := meets_nat hG (Φ := fun q ↦
      ∃ j ∈ (ZFSet.omega : ZFSet.{u}), m ∈ j ∧ ZFSet.pair ξ j ∈ A ∧ E j q) (by tvdef [hEd'])
        hp₀ fun q hq ↦ by
          obtain ⟨j, hj, hmj, h3, r, hr, h4⟩ := (hCξ q (hp₀I q hq)).1 m hm
          exact ⟨r, hr, j, hj, hmj, h3, h4⟩
    exact ⟨j, hj, hmj, h3, (hE j hj).mpr ⟨q, hq, h4⟩⟩
  · obtain ⟨q, hq, -, j, hj, hmj, h3, h4⟩ := meets_nat hG (Φ := fun q ↦
      ∃ j ∈ (ZFSet.omega : ZFSet.{u}), m ∈ j ∧ ZFSet.pair ξ j ∉ A ∧ E j q) (by tvdef [hEd'])
        hp₀ fun q hq ↦ by
          obtain ⟨j, hj, hmj, h3, r, hr, h4⟩ := (hCξ q (hp₀I q hq)).2 m hm
          exact ⟨r, hr, j, hj, hmj, h3, h4⟩
    exact ⟨j, hj, hmj, h3, (hE j hj).mpr ⟨q, hq, h4⟩⟩

end TopologyByExample.Forcing
