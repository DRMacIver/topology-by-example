/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.PPointApprox
public import TopologyByExample.Forcing.Miller.PPointRoute
public import TopologyByExample.Forcing.Internal.PairSelector

/-!
# Choosing the best finite approximations at Miller successors

Fix one approximation set for each condition in a dense family.
At an available child k choose a further condition in the family that
covers as much as possible of the parent's approximation through the
first k bits.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

namespace MillerPPoint

open PPointLimit

variable {U X D b R V k B : ZFSet.{u}}

/-- Close a definable selection of steps inside an internal set of trees. -/
theorem reachable {T : ZFSet.{u}} {E : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hx : X ∈ M) (ht : T ∈ X)
    (hp : ∀ R ∈ X, IsMillerTree M R) (he : Definable3 M E)
    (hs : ∀ ⦃R k V⦄, E R k V → Step R k V)
    (hd : ∀ ⦃R k V W⦄, E R k V → E R k W → V = W) :
    ∃ C, Family M T C E ∧ C ⊆ X ∧
      ∀ R ∈ C, ∀ k ∈ ZFSet.omega, ∀ V ∈ X, E R k V → V ∈ C := by
  have hd' : Definable2 M (fun R V ↦ ∃ k ∈ ZFSet.omega, E R k V) :=
    DefinablePred.bex_const trans omega_mem (he.reindex (fun | 0 => 1 | 1 => 0 | _ => 2))
  obtain ⟨C, hc, hsub, hr⟩ := exists_reachable_mem hx ht hd'
  exact ⟨C, ⟨hc, (hr _ ht).mpr (.inl rfl), fun _ h ↦ hp _ (hsub h),
    fun _ h ↦ (hr _ (hsub h)).mp h, hs, hd⟩, hsub,
    fun R hR k hk _ hV he' ↦ (hr _ hV).mpr (.inr ⟨R, hR, k, hk, he'⟩)⟩

/-- Among the states reachable using k, V covers every initial
segment of length at most k that another candidate covers. -/
def Best (X D B R k V : ZFSet.{u}) : Prop :=
  Step R k V ∧ ∀ n ∈ ZFSet.omega, n ⊆ k →
    (∃ W ∈ X, Step R k W ∧ Covers D W B n) → Covers D V B n

theorem exists_best (hk : k ∈ ZFSet.omega) (hv : V ∈ X) (he : Step R k V) :
    ∃ W ∈ X, Best X D B R k W := by
  suffices aux : ∀ j : ℕ, ∃ W ∈ X, Step R k W ∧ ∀ n ∈ ZFSet.omega, n ⊆ zfNat j →
      (∃ Y ∈ X, Step R k Y ∧ Covers D Y B n) → Covers D W B n by
    obtain ⟨j, hj⟩ := mem_omega_iff.mp hk
    simpa only [Best, ← hj] using aux j
  intro j
  induction j with
  | zero =>
    refine ⟨V, hv, he, fun _ _ hz _ i _ hi ↦ (ZFSet.notMem_empty i (hz hi)).elim⟩
  | succ j ih =>
    by_cases hx : ∃ Y ∈ X, Step R k Y ∧ Covers D Y B (zfNat (j + 1))
    · obtain ⟨Y, hy, hs, hc⟩ := hx
      exact ⟨Y, hy, hs, fun _ _ hn _ i hi h ↦ hc i hi (hn h)⟩
    obtain ⟨W, hw, hs, hc⟩ := ih
    refine ⟨W, hw, hs, fun n hn hl hx' ↦ ?_⟩
    obtain ⟨a, rfl⟩ := mem_omega_iff.mp hn
    rcases Nat.eq_or_lt_of_le (zfNat_subset_iff.mp hl) with h | h
    · exact (hx (h ▸ hx')).elim
    exact hc _ hn (zfNat_subset_iff.mpr (Nat.le_of_lt_succ h)) hx'

theorem definable_best (hu : U ∈ M) (hx : X ∈ M) (hd : D ∈ M) (hb : b ∈ M) :
    Definable3 M (fun R k V ↦ ∃ B ∈ U, ZFSet.pair R B ∈ b ∧ Best X D B R k V) := by
  have hs := definable_step (M := M)
  have hc := definable_covers hd
  have hh : DefinablePred M (fun ρ ↦ ∃ W ∈ X, Step (ρ 2) (ρ 3) W ∧
      Covers D W (ρ 1) (ρ 0)) :=
    DefinablePred.bex_const trans hx ((hs.reindex (fun | 0 => 3 | 1 => 4 | _ => 0)).and
      (hc.reindex (fun | 0 => 0 | 1 => 2 | _ => 1)))
  exact DefinablePred.bex_const trans hu
    ((Delta0Pred.pair_mem_const trans nonempty hb 1 0).toDefinable.and
      ((hs.reindex (· + 1)).and (DefinablePred.ball_const trans omega_mem
        ((PureDelta0.subset 0 3).toDefinablePred.imp
          (hh.imp (hc.reindex (fun | 0 => 4 | 1 => 1 | _ => 0)))))))

/-- Coverage converges along unboundedly many choices of child. -/
def Converges (C D b : ZFSet.{u}) (E : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ∀ R ∈ C, ∀ n ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, n ⊆ k ∧
    ∃ V ∈ C, E R k V ∧ Covers D V (apply b R) n

/-- A dense family of approximations supplies a countable branching
family whose edges cover arbitrarily long initial segments. -/
theorem choose_family {T : ZFSet.{u}} (hu : IsPPointIn M U)
    (hd : Table (millerPoset M) D) (hx : X ∈ M) (ht : T ∈ X)
    (hsub : X ⊆ millerP M) (happ : ∀ R ∈ X, ∃ B ∈ U, Approx M D R B)
    (hdense : ∀ R ∈ X, ∀ V, (millerPoset M).Le V R →
      ∃ W ∈ X, (millerPoset M).Le W V) :
    ∃ C, ∃ b ∈ M, ZFSet.IsFunc X U b ∧ C ⊆ X ∧
      ∃ E, Definable3 M E ∧ Family M T C E ∧ Converges C D b E := by
  have hw : ZFSet.omega ∈ M := omega_mem
  obtain ⟨b, hb, hF, ha⟩ := exists_selector_of_definable hx hu.mem
    (definable_approx hd.mem) happ
  obtain ⟨E, he, hs, hdet, hsel⟩ := exists_definable_pair_selector hx hw hx
    (definable_best hu.mem hx hd.mem hb)
  obtain ⟨C, hc, hcx, hclosed⟩ := reachable hx ht (fun _ hr ↦ mem_millerP.mp (hsub hr))
    he (fun _ _ _ h ↦ by obtain ⟨_, -, -, h'⟩ := hs _ _ _ h; exact h'.1)
    (fun _ _ _ _ ↦ hdet _ _ _ _)
  refine ⟨C, b, hb, hF, hcx, E, he, hc, fun R hr n hn ↦ ?_⟩
  obtain ⟨k, hk, hl, V, hv, hstep, hcov⟩ := ha R (hcx hr) n hn
  have hvr := millerPoset_le_iff.mpr ⟨mem_millerP.mp hv, hc.tree hr, hstep.1⟩
  obtain ⟨W, hW, hWV⟩ := hdense _ (hcx hr) V hvr
  have hstep' := hstep.descend (mem_millerP.mp hv) (mem_millerP.mp (hsub hW))
    (millerPoset_le_iff.mp hWV).2.2
  obtain ⟨Y, hy, hbest⟩ := exists_best (D := D) (B := apply b R) hk hW hstep'
  have hB := apply_mem_codomain hF (hcx hr)
  have hpair := pair_apply_mem (isFunction_of_isFunc hF) ((dom_eq_of_isFunc hF).symm ▸ hcx hr)
  obtain ⟨Z, hz, hZ⟩ := hsel R (hcx hr) k hk ⟨Y, hy, _, hB, hpair, hbest⟩
  obtain ⟨B, _, hp, hZ'⟩ := hs R k Z hZ
  refine ⟨k, hk, hl, Z, hclosed R hr k hk Z hz hZ, hZ, ?_⟩
  rw [← apply_eq_of_mem (isFunction_of_isFunc hF) hp] at hZ'
  exact hZ'.2 n hn hl ⟨W, hW, hstep', fun i hi hin ↦ hd.mono hWV (hcov i hi hin)⟩

end MillerPPoint

end TopologyByExample.Forcing
