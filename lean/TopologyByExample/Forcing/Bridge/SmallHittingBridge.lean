/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Bridge.MillerPrinciplesBridge
public import TopologyByExample.Forcing.Bridge.MillerPrinciplesCoding
public import TopologyByExample.Forcing.Bridge.SmallHitting
public import TopologyByExample.Forcing.LaverHitting.Tests
public import TopologyByExample.Theorems.HittingPrinciples
import TopologyByExample.Forcing.Bridge.AgreementInSyntax
import TopologyByExample.Forcing.Bridge.MillerPrinciplesSyntax
import TopologyByExample.Forcing.LindelofCones.Syntax

/-!
# A sentence for small ω-hitting subfamilies

An arbitrary set of ordered pairs determines a sequence by restriction to
natural numbers. Conversely every sequence of subsets of ℕ arises this way.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

namespace TopologyByExample.Forcing

open UniverseCode TransitiveModel Set Alpha

open MillerBridge (U R)

private def rows (D : ZFSet.{0}) (n : ℕ) : Set ℕ :=
  {i | ZFSet.pair (nat.enc n) (nat.enc i) ∈ D}

private theorem rows_surjective : Function.Surjective rows := by
  intro A
  let D := ZFSet.range fun p : {p : ℕ × ℕ // p.2 ∈ A p.1} ↦
    ZFSet.pair (nat.enc p.val.1) (nat.enc p.val.2)
  refine ⟨D, ?_⟩
  ext n i
  unfold rows D
  rw [mem_ofPred_eq, ZFSet.mem_range]
  refine ⟨?_, fun hi ↦ ⟨⟨(n, i), hi⟩, rfl⟩⟩
  rintro ⟨⟨⟨k, j⟩, hj⟩, he⟩
  obtain ⟨hk, hi⟩ := ZFSet.pair_inj.mp he
  exact nat.inj hk ▸ nat.inj hi ▸ hj

public theorem unbounded_omega_iff (P : ZFSet.{0} → Prop) :
    (∀ m ∈ ZFSet.omega, ∃ i ∈ ZFSet.omega, m ∈ i ∧ P i) ↔
      {i | P (nat.enc i)}.Infinite := by
  rw [nat.all_iff]
  constructor
  · intro h
    apply infinite_of_forall_exists_gt
    intro k
    obtain ⟨i, hi, hp⟩ := nat.ex_iff.mp (h k)
    exact ⟨i, hp, zfNat_mem_iff.mp hi⟩
  intro h k
  obtain ⟨i, hi, hk⟩ := h.exists_gt k
  exact ⟨_, nat.mem i, zfNat_mem_iff.mpr hk, hi⟩

public theorem hitting_iff {H : Set (Set ℕ)} :
    OmegaHittingIn U (R.subsetCode H) ↔ OmegaHitting H := by
  have tr (D : ZFSet.{0}) (B : Set ℕ) (n : ℕ) :
      (∀ m ∈ ZFSet.omega, ∃ i ∈ ZFSet.omega,
        m ∈ i ∧ ZFSet.pair (nat.enc n) i ∈ D ∧ i ∈ R.enc B) ↔
      (rows D n ∩ B).Infinite := by
    rw [unbounded_omega_iff]
    have he : {i | ZFSet.pair (nat.enc n) (nat.enc i) ∈ D ∧ nat.enc i ∈ R.enc B} =
        rows D n ∩ B := by
      ext i
      exact and_congr Iff.rfl nat.enc_mem
    rw [he]
  unfold OmegaHittingIn OmegaHitting
  rw [rows_surjective.forall]
  simp only [U, mem_univ, forall_true_left]
  refine forall_congr' fun D ↦ imp_congr (nat.all_iff.trans
    (forall_congr' fun _ ↦ unbounded_omega_iff _)) ?_
  exact R.ex_subset_iff.trans (exists_congr fun B ↦ and_congr_right fun _ ↦
    nat.all_iff.trans (forall_congr' (tr D B)))

public theorem subfamily_iff {H G : Set (Set ℕ)} :
    R.subsetCode G ⊆ R.subsetCode H ↔ G ⊆ H := by
  constructor
  · exact fun h _ hg ↦ R.enc_mem.mp (h (R.enc_mem.mpr hg))
  intro h B hb
  obtain ⟨B, hB, rfl⟩ := R.mem_subsetCode.mp hb
  exact R.enc_mem.mpr (h hB)

/-- The internal principle in the full universe agrees with the principle
for families of subsets of the natural numbers. -/
public theorem SmallHittingIn.univ_iff :
    SmallHittingIn (univ : Set ZFSet.{0}) ↔ SmallHitting := by
  have inf (H : Set (Set ℕ)) :
      (∀ B ∈ R.subsetCode H, IsInfiniteSubOmega B) ↔ ∀ B ∈ H, B.Infinite :=
    R.all_subset_iff.trans (forall_congr' fun _ ↦ imp_congr_right fun _ ↦
      MillerBridge.infinite_iff)
  constructor
  · intro h H hi hh
    obtain ⟨G, _, hg, hc, ht⟩ := h _ (mem_univ _) ((inf H).mpr hi) (hitting_iff.mpr hh)
    have hG : G ⊆ powersetIn U ZFSet.omega :=
      fun b hb ↦ mem_powersetIn_univ.mpr (((inf H).mpr hi) _ (hg hb)).1
    obtain ⟨G, rfl⟩ := (R.pow.mem_iff _).mp (mem_powersetIn_univ.mpr hG)
    exact ⟨G, subfamily_iff.mp hg, R.small_iff.mp hc, hitting_iff.mp ht⟩
  intro h H _ hi hh
  have hH : H ⊆ powersetIn U ZFSet.omega := fun b hb ↦ mem_powersetIn_univ.mpr (hi b hb).1
  obtain ⟨H, rfl⟩ := (R.pow.mem_iff _).mp (mem_powersetIn_univ.mpr hH)
  obtain ⟨G, hg, hc, ht⟩ := h H ((inf H).mp hi) (hitting_iff.mp hh)
  exact ⟨_, mem_univ _, subfamily_iff.mpr hg, R.small_iff.mpr hc, hitting_iff.mpr ht⟩

namespace HittingSyntax

open PureDelta0 SparseAgreementIn MillerSyntax LaverHitting

private def Small : Body.{0} := fun M w κ _ _ _ _ ↦
  ∀ H ∈ M, (∀ B ∈ H, InfiniteAt w B) → HittingAt M w H →
    ∃ G ∈ M, G ⊆ H ∧ HasInjectionIn M G κ ∧ HittingAt M w G

private theorem small_def : Expressible Small :=
  PureFormula.all ((ball 0 (infinite_def 7 0)).toPureFormula.imp
    ((hitting_def 6 0).imp (PureFormula.ex ((subset 0 1).toPureFormula.and
      ((PureFormula.hasInjectionIn 0 6).and (hitting_def 7 0))))))

end HittingSyntax

/-- A closed sentence expressing small ω-hitting subfamilies in any
transitive model. -/
public theorem SmallHittingIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ M : Set ZFSet.{0}, ∀ [TransitiveModel M], (Satisfies M φ ↔ SmallHittingIn M) :=
  MillerSyntax.closed HittingSyntax.small_def SmallHittingIn (fun _ ↦ Iff.rfl)

end TopologyByExample.Forcing
