/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Patterns.Commute
public import TopologyByExample.Forcing.Capture.Frame.Start.Fixed
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Preserving countability and the countable chain condition

A decreasing sequence of conditions can generate only countably many
pairwise incompatible labels when the label order has the countable chain
condition. Applying this to possible members of a name preserves that
condition across a closed forcing.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel
open LaverHitting (definable2_positive)

open CapturePatterns

variable {M : CTM.{u}} {G H : Set ZFSet.{u}}
variable {D F Y B a b p q j i f : ZFSet.{u}}

open TreePoset (ctbl ctbl_mem mem_ctbl)
open CaptureStart

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- The chain formulation gives the usual sequence formulation. -/
theorem sequence_closed {P : ForcingPoset V} (hc : Closed P P.P) :
    IsCountablyClosedIn V P := by
  rw [isCountablyClosedIn_iff_isSigmaClosed]
  intro f hf hfun hd
  have hr : ran f ⊆ P.P := by
    intro a ha
    obtain ⟨i, hi⟩ := mem_ran.mp ha
    exact (ZFSet.pair_mem_prod.mp (hfun.1 hi)).2
  have hle {i j : ℕ} (hij : i ≤ j) : P.Le (apply f (zfNat j)) (apply f (zfNat i)) := by
    induction j, hij using Nat.le_induction with
    | base => exact P.le_refl _ (hd i).mem_right
    | succ j _ ih => exact (hd j).trans ih
  have hm {a} (ha : a ∈ ran f) : ∃ i : ℕ, apply f (zfNat i) = a := by
    obtain ⟨i, hi⟩ := mem_ran.mp ha
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hfun.1 hi)).1
    exact ⟨m, apply_eq_of_mem (isFunction_of_isFunc hfun) hi⟩
  have hc' := (mem_ctbl P.P_mem).mpr
    ⟨ran_mem hf, hr, hasInjectionIn_ran_of_func omega_mem hf hfun⟩
  obtain ⟨a, ha, hh⟩ := hc _ hc' (by
    intro x hx y hy
    obtain ⟨i, rfl⟩ := hm hx
    obtain ⟨j, rfl⟩ := hm hy
    exact (le_total j i).imp hle hle)
  exact ⟨a, ha, fun n ↦ hh _ (mem_ran.mpr ⟨_, pair_apply_mem_of_isFunc hfun (zfNat_mem_omega n)⟩)⟩

/-- The preparation is closed under internal countable chains. -/
theorem chain_prep (hD : D ∈ V) : Closed (prep hD true) (prep hD true).P := by
  intro C hC hh
  obtain ⟨hm, hs, hc⟩ := (mem_ctbl (prep hD true).P_mem).mp hC
  have hu := sUnion_prep hm hc hs (by
    intro a ha b hb
    rcases hh _ ha _ hb with h | h
    · exact ⟨_, hs ha, (prep hD true).le_refl _ (hs ha), h⟩
    exact ⟨_, hs hb, h, (prep hD true).le_refl _ (hs hb)⟩)
  exact ⟨_, hu, fun _ ha ↦ prep_le.mpr ⟨hu, hs ha, fun _ hx ↦ ZFSet.mem_sUnion.mpr ⟨_, ha, hx⟩⟩⟩

variable {P Q : ForcingPoset M.carrier}

/-- Old countable subsets are precisely the countable subsets of old sets. -/
theorem fixed_closed (hc : Closed P P.P) (hG : IsGeneric P G) :
    FixedCounts M.carrier (M.extend P hG).carrier :=
  ⟨subset_genericExtension _ hG.one_mem,
    fun _ hA _ hx hs h ↦ (old_countable (sequence_closed hc) hG hA hx hs h).1⟩

/-- A closed order adds no new countable subsets of ground sets. -/
theorem closed_noNew (hc : Closed P P.P) : NoNewReals.NoNew P :=
  fun _ hG ↦ (fixed_closed hc hG).old

/-- A closed order preserves countability of cliques in any fixed relation. -/
theorem thin_closed {R : ZFSet.{u} → ZFSet.{u} → Prop}
    (hc : Closed P P.P) (hG : IsGeneric P G) (hY : Y ∈ M.carrier)
    (hi : Definable2 M.carrier R) (hQ : Thin M.carrier Y R) :
    Thin (M.extend P hG).carrier Y R := by
  intro A hA hsub ha
  have hAM := hA
  obtain ⟨τ, hτ, hn, rfl⟩ := hA
  let F (a y : ZFSet.{u}) := ForcesMem P a (check P.one y) τ
  have hr {y} (hy : y ∈ Y) : y ∈ val G τ ↔ ∃ a ∈ G, F a y := by
    have h := truth_mem hG (check_mem P.one_mem (trans hY hy)) hτ
      (isName_check P.one_mem_P y) hn
    rw [val_check hG.one_mem] at h
    exact h
  have hF : Definable2 M.carrier F := definable2_positive P hτ
  have hD : Definable1 M.carrier (fun p ↦ ∀ y ∈ Y, ∀ z ∈ Y,
      F p y → F p z → y ≠ z → R y z) := by
    zfdef [hF, hi]
  obtain ⟨p, hp, hp'⟩ := eventually_below hG hD (fun p hp y hy z hz hy' hz' hn ↦
    ha y ((hr hy).mpr ⟨p, hp, hy'⟩) z ((hr hz).mpr ⟨p, hp, hz'⟩) hn)
  have hm := trans P.P_mem (hG.subset hp)
  have hP := P.P_mem
  have hB := ctbl_mem hY
  have hd : Definable1 M.carrier (fun q ↦ ∃ B ∈ ctbl M.carrier Y,
      ∀ x ∈ P.P, P.Le x q → ∀ y ∈ Y, F x y → y ∈ B) := by zfdef [hF, definable_le P]
  obtain ⟨q, hq, ⟨B, hb, hh⟩, -⟩ := hG.meets_definable_denseBelow hp hd (by
    intro a ha hle
    let Bounded (x y : ZFSet.{u}) := P.Le x p ∧ F x y
    have hR : Definable2 M.carrier Bounded := by unfold Bounded; zfdef [definable_le P, hF]
    obtain ⟨q, hq, hl, B, hB, hh⟩ := exists_stable hP (fun _ h ↦ h) hY ha hc hR
      (S := R) (fun B hB hs h ↦ hQ B hB hs h) (by
        rintro x hx x' hx' h y hy z hz ⟨h₁, h₂⟩ ⟨h₃, h₄⟩ hne
        rcases h with h | h
        · exact hp' x hx h₁ y hy z hz h₂ (ForcesMem.mono h₄ h) hne
        exact hp' x' hx' h₃ y hy z hz (ForcesMem.mono h₂ h) h₄ hne)
    exact ⟨q, hq, hl, B, hB, fun x hx h y hy hf ↦ hh x hx h y hy
      ⟨h.trans (hl.trans hle), hf⟩⟩)
  obtain ⟨hm, _, hcnt⟩ := (mem_ctbl hY).mp hb
  have hfix := fixed_closed hc hG
  refine isCountableIn_of_subset hAM (hfix.sub hm) ?_ (hfix.up hcnt)
  intro y hy
  have hy' := hsub hy
  obtain ⟨a, ha, h⟩ := (hr hy').mp hy
  obtain ⟨x, hx, hl, h'⟩ := hG.directed ha hq
  exact hh x (hG.subset hx) h' y hy' (ForcesMem.mono h hl)

/-- Every old ccc order remains ccc after the closed forcing. -/
theorem ccc_closed (hc : Closed P P.P) (hG : IsGeneric P G)
    (hQ : HasCCC M.carrier Q) : HasCCC (M.extend P hG).carrier
      (Q.lift (subset_genericExtension _ hG.one_mem)) := by
  intro A hA ha
  exact thin_closed hc hG Q.P_mem (Q.delta0_incompat 0 1).toDefinable
    (fun _ hB hs h ↦ hQ _ hB ⟨hs, h⟩) _ hA ha.1 ha.2

/-- Closed forcing commutes with a ccc order without creating countable data. -/
theorem closed_after (hc : Closed P P.P) (hq : HasCCC M.carrier Q)
    (hH : IsGeneric Q H) : NoNewReals.NoNew (M := M.extend Q hH)
      (P.lift (subset_genericExtension _ hH.one_mem)) :=
  noNew_after (closed_noNew hc) (fun _ hG ↦ ccc_closed hc hG hq) hH

end TopologyByExample.Forcing.CaptureWide
