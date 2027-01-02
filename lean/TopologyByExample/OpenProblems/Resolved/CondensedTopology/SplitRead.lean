/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SplitCantor
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SplitOpens
public import TopologyByExample.Forcing.Principles.CantorTrees

/-!
# Reading the open splitting codes

The splitting assertion in the full set universe gives the topological
assertion used in the comparison of the two cardinal characteristics.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.OpenSplit

open TransitiveModel Filter Topology Set Function UniverseCode CantorTree
open OpenProblems.CondensedTopology.OpenSplit

/-- The κ rows of countable lists of basic opens jointly split all
injective sequences with a limit in the model. -/
def CantorSplitIn (V : Set ZFSet.{u}) [TransitiveModel V] (κ U : ZFSet.{u}) : Prop :=
  ∀ f ∈ V, IsInjection ZFSet.omega (cantorRealsIn V) f →
    ∀ x ∈ cantorRealsIn V, Converges f x → ∃ i ∈ κ, OpenSplits (apply U i) f

/-- It suffices for each old sequence with its limit to be present in
one of the models over which a splitting list is added. -/
theorem cantorSplitIn_of_capture {V : Set ZFSet.{u}} [TransitiveModel V] {κ U : ZFSet.{u}}
    (h : ∀ f ∈ V, IsInjection ZFSet.omega (cantorRealsIn V) f →
      ∀ x ∈ cantorRealsIn V, ∃ i ∈ κ, ∃ (W : Set ZFSet.{u}) (_ : TransitiveModel W),
      f ∈ W ∧ x ∈ W ∧ SplitsOld W (apply U i)) : CantorSplitIn V κ U := by
  intro f hf hi x hx hc
  obtain ⟨i, hi', W, _, hfW, hxW, hu⟩ := h f hf hi x hx
  have hfw : IsInjection ZFSet.omega (cantorRealsIn W) f := by
    refine ⟨⟨fun p hp ↦ ?_, hi.1.2⟩, fun a ha b hb y _ h₁ h₂ ↦ ?_⟩
    · obtain ⟨a, ha, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hi.1.1 hp)
      have hyW : y ∈ W := by
        rw [← apply_eq_of_mem (isFunction_of_isFunc hi.1) hp]
        exact apply_mem hfW (trans omega_mem ha)
      exact ZFSet.pair_mem_prod.mpr ⟨ha, mem_cantorRealsIn.mpr
        ⟨hyW, (mem_cantorRealsIn.mp hy).2⟩⟩
    exact hi.2 a ha b hb y (ZFSet.pair_mem_prod.mp (hi.1.1 h₁)).2 h₁ h₂
  exact ⟨i, hi', hu f hfW hfw x (mem_cantorRealsIn.mpr
    ⟨hxW, (mem_cantorRealsIn.mp hx).2⟩) hc⟩

private theorem code_inj {f : ℕ → ℕ → Bool} (hf : Injective f) :
    IsInjection ZFSet.omega (cantorRealsIn univ) (nat.graph cantor f) := by
  have hg := nat.isFunc_graph cantor f
  refine ⟨hg, fun a ha b hb y _ h₁ h₂ ↦ ?_⟩
  obtain ⟨i, rfl⟩ := (nat.mem_iff a).mp ha
  obtain ⟨j, rfl⟩ := (nat.mem_iff b).mp hb
  have he := (apply_eq_of_mem (isFunction_of_isFunc hg) h₁).trans
    (apply_eq_of_mem (isFunction_of_isFunc hg) h₂).symm
  rw [nat.apply_graph, nat.apply_graph] at he
  exact congrArg nat.enc (hf (cantor.inj he))

private theorem code_converges {f : ℕ → ℕ → Bool} {x : ℕ → Bool}
    (hf : Tendsto f atTop (𝓝 x)) : Converges (nat.graph cantor f) (cantor.enc x) := by
  intro s hs hh
  obtain ⟨p, hp, hpx⟩ : ∃ p ∈ s, p ∉ cantor.enc x := by
    by_contra! h
    exact hh fun p hp ↦ h p hp
  obtain ⟨m, hm, hms⟩ := mem_finSeqs.mp hs
  obtain ⟨a, ha, b, _, rfl⟩ := ZFSet.mem_prod.mp (hms.1 hp)
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hm ha)
  have he : ∀ᶠ k in atTop, f k j = x j :=
    (tendsto_pi_nhds.mp hf j).eventually (isOpen_discrete _ |>.mem_nhds
      (show x j ∈ ({x j} : Set Bool) from rfl))
  filter_upwards [he] with k hk
  change ¬ s ⊆ apply (nat.graph cantor f) (nat.enc k)
  rw [nat.apply_graph]
  intro hsub
  exact hpx (pair_mem_iff.mpr (hk ▸ pair_mem_iff.mp (hsub hp)))

/-- Reading a union of basic cylinders from a row. -/
def readOpen (U : ZFSet.{0}) (n : ℕ) : Set (ℕ → Bool) :=
  {x | Covered U (zfNat n) (cantor.enc x)}

theorem isOpen_readOpen (U : ZFSet.{0}) (n : ℕ) : IsOpen (readOpen U n) := by
  refine isOpen_iff_forall_mem_open.mpr fun x hx ↦ ?_
  obtain ⟨s, hs, he, hsub⟩ := hx
  exact ⟨basic s, fun _ hy ↦ ⟨s, hs, he, hy⟩, isOpen_basic hs, hsub⟩

private theorem visits {f : ℕ → ℕ → Bool} {P : ZFSet.{0} → Prop}
    (h : ∀ m ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, m ∈ n ∧ P (apply (nat.graph cantor f) n)) :
    ∃ᶠ k in atTop, P (cantor.enc (f k)) := by
  refine frequently_atTop.mpr fun k ↦ ?_
  obtain ⟨n, hn, hkn, hp⟩ := h _ (zfNat_mem_omega k)
  obtain ⟨j, rfl⟩ := (nat.mem_iff n).mp hn
  rw [nat.apply_graph] at hp
  exact ⟨j, (zfNat_mem_iff.mp hkn).le, hp⟩

/-- Read the coded splitting family in the full universe. -/
theorem CantorSplitIn.read {ι : Type} {κ U : ZFSet.{0}} (h : CantorSplitIn univ κ U)
    (c : UniverseCode ι κ) : CantorSplit ι := by
  refine ⟨fun i ↦ readOpen (apply U (c.enc i)), fun _ ↦ isOpen_readOpen _,
    fun f x hi hc ↦ ?_⟩
  obtain ⟨i, hi', n, hn, h₁, h₂⟩ := h _ (mem_univ _) (code_inj hi) _ (cantor.mem x)
    (code_converges hc)
  obtain ⟨j, rfl⟩ := (c.mem_iff i).mp hi'
  obtain ⟨l, rfl⟩ := mem_omega_iff.mp hn
  exact ⟨j, l, visits h₁, visits (P := fun y ↦ ¬ Covered (apply U (c.enc j)) (zfNat l) y) h₂⟩

/-- Apply the coded open splitting assertion to the catalogue comparison. -/
theorem of_codes {ι : Type} [LinearOrder ι] [WellFoundedLT ι] {κ U : ZFSet.{0}}
    {Λ : ℕ → Type} [∀ n, LinearOrder (Λ n)] [∀ n, WellFoundedLT (Λ n)]
    (T : Tower ι) (hi : Sapirovskii.IsRegularIndex ι) (P : ProductBound (Cardinal.mk ι) Λ)
    (c : UniverseCode ι κ) (h : CantorSplitIn univ κ U) :
    OpenProblems.CondensedTopology.OpenSplittingLtMinNoConvSeqWeight :=
  of_cantor T hi P (h.read c)

end TopologyByExample.Forcing.OpenSplit
