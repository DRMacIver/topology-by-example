/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.CohenSymmetry.FiniteMeet
public import TopologyByExample.Forcing.Definability.Choice
public import TopologyByExample.Forcing.Preservation.NiceNames
public import TopologyByExample.OpenProblems.Resolved.FanStable

/-!
# Reflection of separation in a Cohen extension

Let `L` be a set and let `T` assign to each `i ∈ L` a sequence of points of `L × L`. A subset `B`
of `L` is separated if some subset of `L × L` with finite sections contains, for each `i ∈ B`,
one of the first `n` points assigned to `i`. If `κ` carries a normal fine ultrafilter on the small
subsets of `λ`, then after adding `λ` Cohen reals the whole of `λ` is separated as soon as
all of its subsets of size at most `κ` are.

The proof replaces the elementary embedding of the ultrapower by decisions which are stable on
the ultrafilter.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.FanReflection

open Forcing Forcing.TransitiveModel Forcing.CohenSymmetry

/-- The set `Z` has finite sections and contains, for each `i ∈ B`, one of the first `n` points
assigned to `i`. -/
def Separates (N : Set ZFSet.{u}) (L T n B Z : ZFSet.{u}) : Prop :=
  (∀ y ∈ L, ∃ F ∈ N, IsFiniteIn N F ∧ ∀ x ∈ L, ZFSet.pair x y ∈ Z → x ∈ F) ∧
  ∀ i ∈ B, ∃ k ∈ n, ∃ x ∈ L, ∃ y ∈ L,
    ZFSet.pair (ZFSet.pair i k) (ZFSet.pair x y) ∈ T ∧ ZFSet.pair x y ∈ Z

/-- Separation of all sets of size at most `K` implies separation of the whole index set. -/
def ReflectIn (N : Set ZFSet.{u}) (K L : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega, ∀ T ∈ N, ZFSet.IsFunc (ZFSet.prod L ZFSet.omega) (ZFSet.prod L L) T →
    (∀ B ∈ N, B ⊆ L → HasInjectionIn N B K → ∃ Z ∈ N, Separates N L T n B Z) →
    ∃ Z ∈ N, Separates N L T n L Z

section Names

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}

/-- Membership of ground elements in a set of the extension, read off from the filter. -/
theorem exists_hits (hG : IsGeneric P G) {W X : ZFSet.{u}} (hW : W ∈ M.carrier)
    (hX : X ∈ (M.extend P hG).carrier) :
    ∃ H ∈ M.carrier, (∀ d a, ZFSet.pair d a ∈ H → a ∈ P.P) ∧
      ∀ d ∈ W, (d ∈ X ↔ ∃ a ∈ G, ZFSet.pair d a ∈ H) := by
  obtain ⟨τ, hτ, hname, rfl⟩ := hX
  obtain ⟨F, hF, _, he⟩ := ccc_nice_antichain_map M P hW hτ hname
  obtain ⟨hFM, hf⟩ := (mem_funsIn hW (antichainsIn_mem P)).mp hF
  have ht := trans (M := M.carrier)
  have hn := nonempty (M := M.carrier)
  have hd : Definable2 M.carrier (fun d a ↦ ∃ s ∈ M.carrier, ZFSet.pair d s ∈ F ∧ a ∈ s) :=
    DefinablePred.ex ((Delta0Pred.pair_mem_const ht hn hFM 1 0).toDefinable.and
      (DefinablePred.mem hn 2 0))
  refine ⟨_, pairSep_mem hd hW P.P_mem, fun d a h ↦ ?_, fun d hd ↦ ?_⟩
  · obtain ⟨_, _, _, ha, hp, _⟩ := ZFSet.mem_pairSep.mp h
    exact (ZFSet.pair_inj.mp hp).2 ▸ ha
  · rw [he d hd G hG]
    have hap := graph hf hd
    constructor
    · rintro ⟨a, ha, haG⟩
      exact ⟨a, haG, ZFSet.mem_pairSep.mpr ⟨d, hd, a, hG.subset haG, rfl, _,
        apply_mem hFM (ht hW hd), hap, ha⟩⟩
    · rintro ⟨a, haG, ha⟩
      obtain ⟨d', _, a', _, hp, s, _, hs, has⟩ := ZFSet.mem_pairSep.mp ha
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact ⟨a, apply_eq_of_mem (isFunction_of_isFunc hf) hs ▸ has, haG⟩

/-- If no element of the filter has a definable property, some element of the filter has no
extension with this property. -/
theorem exists_avoiding (hG : IsGeneric P G) {Q : ZFSet.{u} → Prop} (hQ : Definable1 M.carrier Q)
    (h : ∀ q ∈ G, ¬Q q) : ∃ p ∈ G, ∀ q ∈ P.P, P.Le q p → ¬Q q := by
  by_contra hc
  push Not at hc
  obtain ⟨r, hr, hq⟩ := hG.meets_of_refinements hQ hc
  exact h r hr hq

/-- Finitely many elements of the filter have a common extension in the filter. -/
theorem exists_lower (hG : IsGeneric P G) {s : Set ZFSet.{u}} (hs : s.Finite) (h : s ⊆ G) :
    ∃ g ∈ G, ∀ p ∈ s, P.Le g p := by
  induction s, hs using Set.Finite.induction_on with
  | empty => exact ⟨_, hG.one_mem, by simp⟩
  | @insert p s _ _ ih =>
    obtain ⟨g, hg, hs⟩ := ih ((Set.subset_insert _ _).trans h)
    obtain ⟨g', hg', h₁, h₂⟩ := hG.directed (h (Set.mem_insert _ _)) hg
    refine ⟨g', hg', ?_⟩
    rintro q (rfl | hq)
    · exact h₁
    · exact h₂.trans (hs q hq)

end Names

section Sections

variable {E : Set ZFSet.{u}} [TransitiveModel E] {I lam T n W : ZFSet.{u}}

/-- Membership of a pair of pairs in a fixed set is definable. -/
theorem quad_def (hT : T ∈ E) (a b c d : ℕ) : DefinablePred E (fun ρ ↦
    ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ZFSet.pair (ρ c) (ρ d)) ∈ T) := by
  have ht := trans (M := E)
  have hn := nonempty (M := E)
  refine (DefinablePred.ex (DefinablePred.ex
    ((Delta0Pred.isPair ht hn (a + 2) (b + 2) 1).toDefinable.and
      ((Delta0Pred.isPair ht hn (c + 2) (d + 2) 0).toDefinable.and
        (Delta0Pred.pair_mem_const ht hn hT 1 0).toDefinable)))).of_iff fun ρ hρ ↦ ?_
  constructor
  · rintro ⟨u, _, w, _, hu, hw, h⟩
    change u = ZFSet.pair (ρ a) (ρ b) at hu
    change w = ZFSet.pair (ρ c) (ρ d) at hw
    subst hu hw
    exact h
  · exact fun h ↦ ⟨_, pair_mem (hρ a) (hρ b), _, pair_mem (hρ c) (hρ d), rfl, rfl, h⟩

private theorem separates_def (hl : lam ∈ E) (hT : T ∈ E) (hnE : n ∈ E) :
    Definable2 E (fun B Z ↦ Separates E lam T n B Z) := by
  have ht := trans (M := E)
  have hn := nonempty (M := E)
  exact (DefinablePred.ball_const ht hl (DefinablePred.ex
    ((definable1_isFiniteIn.reindex (fun _ ↦ 0)).and (DefinablePred.ball_const ht hl
      ((Delta0Pred.pair_mem ht hn 0 2 4).toDefinable.imp (DefinablePred.mem hn 0 1)))))).and
    (DefinablePred.ball ht 0 (DefinablePred.bex_const ht hnE (DefinablePred.bex_const ht hl
      (DefinablePred.bex_const ht hl ((quad_def hT 3 2 1 0).and
        (Delta0Pred.pair_mem ht hn 1 0 5).toDefinable)))))

/-- Choose finite sections separating all members of a family. -/
theorem exists_sections (hI : I ∈ E) (hl : lam ∈ E) (hT : T ∈ E) (hnE : n ∈ E) (hW : W ∈ E)
    (hfin : ∀ F ∈ E, IsFiniteIn E F → ∃ v ∈ W, ∀ x ∈ lam, x ∈ F → x ∈ v)
    (h : ∀ S ∈ I, ∃ Z ∈ E, Separates E lam T n S Z) :
    ∃ Φ ∈ E, ZFSet.IsFunc (ZFSet.prod I lam) W Φ ∧ ∀ S ∈ I, ∀ i ∈ S, ∃ k ∈ n, ∃ x ∈ lam,
      ∃ y ∈ lam, ZFSet.pair (ZFSet.pair i k) (ZFSet.pair x y) ∈ T ∧
        x ∈ apply Φ (ZFSet.pair S y) := by
  have ht := trans (M := E)
  have hn := nonempty (M := E)
  have hll := prod_mem hl hl
  obtain ⟨F, hF, hFf, hFs⟩ := exists_selector_of_definable hI (powersetIn_mem hll)
    (separates_def hl hT hnE) (fun S hS ↦ by
      obtain ⟨Z, hZ, h₁, h₂⟩ := h S hS
      refine ⟨Z ∩ ZFSet.prod lam lam, (mem_powersetIn hll).mpr ⟨inter_mem hZ hll,
        fun z hz ↦ (ZFSet.mem_inter.mp hz).2⟩, fun y hy ↦ ?_, fun i hi ↦ ?_⟩
      · obtain ⟨F, hF, hf, hs⟩ := h₁ y hy
        exact ⟨F, hF, hf, fun x hx hz ↦ hs x hx (ZFSet.mem_inter.mp hz).1⟩
      · obtain ⟨k, hk, x, hx, y, hy, h', hz⟩ := h₂ i hi
        exact ⟨k, hk, x, hx, y, hy, h', ZFSet.mem_inter.mpr ⟨hz, ZFSet.pair_mem_prod.mpr
          ⟨hx, hy⟩⟩⟩)
  let R (p v : ZFSet.{u}) : Prop := ∃ S ∈ I, ∃ y ∈ lam, p = ZFSet.pair S y ∧
    ∃ Z ∈ E, ZFSet.pair S Z ∈ F ∧ ∀ x ∈ lam, ZFSet.pair x y ∈ Z → x ∈ v
  have hR : Definable2 E R := DefinablePred.bex_const ht hI (DefinablePred.bex_const ht hl
    ((Delta0Pred.isPair ht hn 1 0 2).toDefinable.and (DefinablePred.ex
      ((Delta0Pred.pair_mem_const ht hn hF 2 0).toDefinable.and (DefinablePred.ball_const ht hl
        ((Delta0Pred.pair_mem ht hn 0 2 1).toDefinable.imp (DefinablePred.mem hn 0 5)))))))
  obtain ⟨Φ, hΦ, hΦf, hΦs⟩ := exists_selector_of_definable (prod_mem hI hl) hW hR (by
    intro p hp
    obtain ⟨S, hS, y, hy, rfl⟩ := ZFSet.mem_prod.mp hp
    obtain ⟨A, hA, hf, hs⟩ := (hFs S hS).1 y hy
    obtain ⟨v, hv, hAv⟩ := hfin A hA hf
    exact ⟨v, hv, S, hS, y, hy, rfl, _, apply_mem hF (ht hI hS), graph hFf hS,
      fun x hx hz ↦ hAv x hx (hs x hx hz)⟩)
  refine ⟨Φ, hΦ, hΦf, fun S hS i hi ↦ ?_⟩
  obtain ⟨k, hk, x, hx, y, hy, h', hz⟩ := (hFs S hS).2 i hi
  refine ⟨k, hk, x, hx, y, hy, h', ?_⟩
  obtain ⟨S', _, y', _, hp, Z, _, hZ, hs⟩ := hΦs _ (ZFSet.pair_mem_prod.mpr ⟨hS, hy⟩)
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
  rw [← apply_eq_of_mem (isFunction_of_isFunc hFf) hZ] at hs
  exact hs x hx hz

end Sections

end TopologyByExample.OpenProblems.Resolved.FanReflection
