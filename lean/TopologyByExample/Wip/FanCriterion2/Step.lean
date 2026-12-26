/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FanCriterion2.Push
import TopologyByExample.Forcing.NoNewReals.NameChain
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# One step along the guide in the submodel

We derive the step of the fusion along the guide in terms of conditions. The new condition of the
submodel and the new tables fulfil a task: they meet a dense set along the guide, or cover the
values of a given table from some place on.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.FanIteration

open TransitiveModel PartitionForcing PPointLimit PartitionTight
open RandomGuess (Table Proj Has)
open PartitionPromise (Widths Guide)

variable {b v : ℕ → ZFSet.{u}} {A B D D' E K N W a c k q s s' θ : ZFSet.{u}}

/-- The set `D` is dense in the product of `Q` with the finite sequences. -/
def DensePairs {V : Set ZFSet.{u}} [TransitiveModel V] (Q : ForcingPoset V) (A D : ZFSet.{u}) :
    Prop :=
  ∀ r ∈ Q.P, ∀ t ∈ finSeqs A, ∃ r' ∈ Q.P, ∃ t' ∈ finSeqs A, Q.Le r' r ∧ t ⊆ t' ∧
    ZFSet.pair r' t' ∈ D

/-- The values of `D'` contain the values of `D`. -/
def Under (D D' : ZFSet.{u}) : Prop := ∀ w t X X', ZFSet.pair w (ZFSet.pair t X) ∈ D →
  ZFSet.pair w (ZFSet.pair t X') ∈ D' → X ⊆ X'

/-- The condition `s'` and the table `D'` fulfil the task `c`. -/
structure Fulfils {V : Set ZFSet.{u}} [TransitiveModel V] (Q : ForcingPoset V) (A B W N : ZFSet.{u})
    (b : ℕ → ZFSet.{u}) (c D' s' : ZFSet.{u}) : Prop where
  dense : DensePairs Q A c → ∃ n, ∃ d ∈ N, Q.Le s' d ∧ ZFSet.pair d (b n) ∈ c
  table : (∃ m : ℕ, Tab A B W Q (zfNat m) c) → ∃ m : ℕ, ∀ l ≥ m, ∀ w X X',
    ZFSet.pair w (ZFSet.pair (b l) X) ∈ c → ZFSet.pair w (ZFSet.pair (b l) X') ∈ D' → X ⊆ X'

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier}

/-- **One step along the guide.** -/
theorem push (hW : Widths M.carrier A B K W) (hm : Model M.carrier θ N)
    (hpow : powersetIn M.carrier P.P ∈ heredCardLtIn M.carrier θ)
    (hIn : InN N A B K W) (hP : Has N P) (hQ : Has N Q) (hk : k ∈ N) (ho : P.one ∈ N)
    (hpr : Proj P Q k) (g : Guide M.carrier N A W b v)
    (hal : ∀ G (hG : IsGeneric P G), aleph1In (M.extend P hG).carrier = aleph1In M.carrier)
    (hq : IsNGenericIn M.carrier P N q)
    (hqw : ∀ G, IsGeneric P G → q ∈ G → Works P A B W N b v G) {m : ℕ}
    (hE : Tab A B W P (zfNat m) E) (hEN : E ∈ N) (hD : Tab A B W Q (zfNat m) D) (hDN : D ∈ N)
    (hs : s ∈ Q.P) (hsN : s ∈ N) (hr : Reads A B P Q k E D (restrict s k) s)
    (haq : P.Le a q) (has : P.Le a (restrict s k)) (hf : Free P b v E a) (hc : c ∈ N) (i : ℕ) :
    ∃ a', P.Le a' a ∧ ∃ s' ∈ N, Q.Le s' s ∧ P.Le a' (restrict s' k) ∧ ∃ m' : ℕ, ∃ D' ∈ N, ∃ E' ∈ N,
      Tab A B W Q (zfNat m') D' ∧ Tab A B W P (zfNat m') E' ∧
      Reads A B P Q k E' D' (restrict s' k) s' ∧ Free P b v E' a' ∧ Under D D' ∧
      (∀ l < i, ∃ X ⊆ v l, ZFSet.pair s' (ZFSet.pair (b l) X) ∈ D') ∧
      Fulfils Q A B W N b c D' s' := by
  classical
  have hS := hIn.seqs
  have hB := hIn.values
  -- The task in a uniform shape.
  obtain ⟨Δ, hΔ, hΔd, hΔc⟩ : ∃ Δ ∈ N, DensePairs Q A Δ ∧ (DensePairs Q A c → Δ = c) := by
    by_cases h : DensePairs Q A c
    · exact ⟨c, hc, h, fun _ ↦ rfl⟩
    · exact ⟨_, RandomGuess.prod_in hm hQ.carrier hS, fun r hr t ht ↦ ⟨r, hr, t, ht, Q.le_refl r hr,
        fun _ h ↦ h, ZFSet.pair_mem_prod.mpr ⟨hr, ht⟩⟩, fun h' ↦ (h h').elim⟩
  obtain ⟨Z, hZN, m₁, hm₁, hZ, hZc⟩ : ∃ Z ∈ N, ∃ m₁ ≥ m, Tab A B W Q (zfNat m₁) Z ∧
      ((∃ m : ℕ, Tab A B W Q (zfNat m) c) → Z = c) := by
    by_cases h : ∃ m : ℕ, Tab A B W Q (zfNat m) c
    · obtain ⟨m₂, h2⟩ := h
      exact ⟨c, hc, max m m₂, le_max_left _ _, h2.raise hW (le_max_right _ _), fun _ ↦ rfl⟩
    · exact ⟨D, hDN, m, le_rfl, hD, fun h' ↦ (h h').elim⟩
  replace hE := hE.raise hW hm₁
  replace hD := hD.raise hW hm₁
  obtain ⟨G, hG, haG⟩ := exists_generic M P haq.mem_left
  have hqG := hG.upward haG haq.mem_right haq
  have hw := hqw G hG hqG
  have hm' := NoNewReals.model_extend hG (hal G hG) hm hP.carrier hP.order hpow hq hqG
  obtain ⟨n, hn, r, hrQ, hrN, hrs, hrG, ⟨n', hn'⟩, hrD, E', hE'N, hE', hE'r, hE'f⟩ :=
    push_generic hW hm hpow hIn hP hQ hk ho hpr g hEN hD hDN hZ hZN hΔ hΔd hs hsN hG hqG hq hm'
      ⟨_, hG.upward haG has.mem_right has, hr⟩ hw (fun w hw n X hX ↦ by
        obtain ⟨w', hw', h1, h2⟩ := hG.directed hw haG
        exact hf w' h2 n X (hE.down h1 hX)) (i + 1)
  let D' := joint A B Q.P D Z (b n)
  have hD'N : D' ∈ N := joint_in hm hS hB hQ.carrier hDN hZN (g.inN n)
  have hD' : Tab A B W Q (zfNat (m₁ + 1)) D' := Tab.joint hW hD hZ
  have hS' := hm.trans hS
  have hB' := hm.trans hB
  have hRk := RandomGuess.resSet_in hm hP hQ hk
  have hPc := hP.carrier
  have hPo := hP.order
  have hQc := hQ.carrier
  have hQo := hQ.order
  have hne : ∃ a, a ∈ N := ⟨_, hS⟩
  have hw₀ := exists_reads hpr hS' hB' (hm.trans hE'N) (hm.trans hD'N) (hm.trans hk) hE' hD' hrQ hG
    hE'r
  -- A condition of the submodel in the generic set which forces the interpretation.
  obtain ⟨w, hwG, hwN, hw⟩ := hw.exists_mem hm hP hS hG (Y := ZFSet.sep (fun w ↦
    (∃ w' ∈ P.P, ZFSet.pair r w' ∈ RandomGuess.resSet P Q k ∧ ZFSet.pair w w' ∈ P.le) ∧
      ReadsB (finSeqs A) B P.P P.le Q.P Q.le (RandomGuess.resSet P Q k) E' D' w r) P.P)
    (sep_mem_model hm hPc (by unfold ReadsB; bdef hne)) (fun {w w'} h hle ↦ by
      obtain ⟨-, ⟨w₁, h1, h2, h3⟩, h4⟩ := ZFSet.mem_sep.mp h
      exact ZFSet.mem_sep.mpr ⟨hle.mem_left, ⟨w₁, h1, h2, hle.trans h3⟩,
        (readsB_iff hpr).mpr (((readsB_iff hpr).mp h4).mono hle)⟩) (by
      obtain ⟨w, hw, h⟩ := hw₀
      obtain ⟨w', hw', h1, h2⟩ := hG.directed hw hrG
      exact ⟨w', hw', ZFSet.mem_sep.mpr ⟨h1.mem_left, ⟨_, hpr.res hrQ,
        (RandomGuess.mem_resSet hpr).mpr ⟨hrQ, rfl⟩, h2⟩, (readsB_iff hpr).mpr (h.mono h1)⟩⟩)
  obtain ⟨-, ⟨w', -, hw', hww⟩, hwr⟩ := ZFSet.mem_sep.mp hw
  obtain rfl := ((RandomGuess.mem_resSet hpr).mp hw').2
  replace hwr := (readsB_iff hpr).mp hwr
  obtain ⟨s₁, hs₁, h1, h2⟩ := hpr.meet hrQ hww
  obtain ⟨s', hs'N, hs'⟩ := hm.pick (sep_mem_model hm hQc (R := fun s' ↦ ZFSet.pair s' r ∈ Q.le ∧
    ZFSet.pair s' w ∈ RandomGuess.resSet P Q k ∧ ∀ x ∈ Q.P, ZFSet.pair x r ∈ Q.le →
      (∃ w' ∈ P.P, ZFSet.pair x w' ∈ RandomGuess.resSet P Q k ∧ ZFSet.pair w' w ∈ P.le) →
        ZFSet.pair x s' ∈ Q.le) (by bdef hne)) ⟨s₁, ZFSet.mem_sep.mpr ⟨hs₁.mem_left, hs₁,
          (RandomGuess.mem_resSet hpr).mpr ⟨hs₁.mem_left, h1.symm⟩, fun x hx h4 ⟨w', _, h5, h6⟩ ↦ by
            obtain rfl := ((RandomGuess.mem_resSet hpr).mp h5).2
            exact h2 x h4 h6⟩⟩
  obtain ⟨hs'Q, hs'r, hs'w, hs'x⟩ := ZFSet.mem_sep.mp hs'
  obtain rfl := ((RandomGuess.mem_resSet hpr).mp hs'w).2
  -- The condition which forces that the values are covered.
  obtain ⟨u, huG, hu⟩ := exists_free hW g hE' (hm.trans hE'N) hG hE'f
  obtain ⟨a₁, ha₁, h4, h5⟩ := hG.directed huG haG
  obtain ⟨a₂, -, h6, h7⟩ := hG.directed ha₁ hwG
  have hsub {l : ℕ} (h : n ≤ l) : b n ⊆ b l := g.mono h
  refine ⟨a₂, h6.trans h5, s', hs'N, ForcingPoset.Le.trans hs'r hrs, h7, m₁ + 1, D', hD'N, E', hE'N,
    hD', hE', fun u hu w₁ hw₁ hle ↦ ?_, hu.mono (h6.trans h4), fun w₁ t X X' h h' ↦
      (mem_joint.mp h').2.2.2.left hD h, fun l hl ↦ ?_, fun h ↦ ?_,
      fun h ↦ ⟨n, fun l hl w₁ X X' h1 h2 ↦
        (mem_joint.mp h2).2.2.2.right (hsub hl) hZ (hZc h ▸ h1)⟩⟩
  · obtain ⟨x, hx, h8, h9, h10⟩ := hwr u hu w₁ hw₁ hle
    exact ⟨x, hx, hs'x x hx h8 ⟨_, hpr.res hx, (RandomGuess.mem_resSet hpr).mpr ⟨hx, rfl⟩,
      h9.trans hle⟩, h9, h10⟩
  · have hln : l < n := by omega
    obtain ⟨X, hX, h8⟩ := hrD l hln
    refine ⟨X, hX, hD'.down hs'r (mem_joint.mpr ⟨hrQ, g.seq l, (hD.mem h8).2.2, .inr ⟨fun h ↦ ?_,
      h8⟩⟩)⟩
    have h := finSeqs_subset_dom_of_subset (show b n ⊆ b l from fun x hx ↦ h x hx)
    rw [g.length, g.length] at h
    exact absurd (zfNat_subset_iff.mp h) (Nat.not_le.mpr hln)
  · exact ⟨n', r, hrN, hs'r, hΔc h ▸ hn'⟩

end TopologyByExample.Forcing.FanIteration
