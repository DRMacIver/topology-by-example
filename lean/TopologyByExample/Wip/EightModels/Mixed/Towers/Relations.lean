/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Mixed.Towers.Generic
public import TopologyByExample.Wip.EightModels.Iteration.Limit

/-!
# States of the construction of generic conditions at a limit: the relations

Let `S n` be an increasing sequence of layers, and `N n` an increasing sequence of members of a
chain of submodels. We define when a condition decides the next residual condition, and when a pair
of a condition and a residual condition follows another one. We show that these relations are
definable.

The construction follows the notes on eight models with a small category cover in pull request 1717
of this repository, written by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.EightModels.Mixed

open TransitiveModel PPointLimit NoNewReals

/-- The value of `f` at the natural number `n`. -/
abbrev nth (f : ZFSet.{u}) (n : ℕ) : ZFSet.{u} := apply f (zfNat n)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P Q : ForcingPoset V}

/-- The set `h` is the trace on `N` of the element `v` of `Q`, which decides it. -/
def Tr (Q : ForcingPoset V) (v h N : ZFSet.{u}) : Prop :=
  ∀ w ∈ Q.P, w ∈ N → (Q.Le v w ↔ w ∈ h) ∧ ∀ v' ∈ Q.P, Q.Le v' v → Q.Le v' w → w ∈ h

/-- The residual condition `p` does the task `w` in the submodel `N`. -/
def TaskOK (P Q : ForcingPoset V) (S₂ N w p : ZFSet.{u}) : Prop :=
  ∀ E ∈ V, ∀ h ∈ V, w = ZFSet.pair E h → E ∈ N → DenseP P.le S₂ Q.P Q.le E →
    (∃ v ∈ Q.P, Tr Q v h N) → ∃ a ∈ V, ∃ x ∈ V, ZFSet.pair a x ∈ E ∧ ZFSet.pair a x ∈ N ∧ P.Le p a ∧
      x ∈ h

/-- Below `x` in the layer `S` the condition `p'` of `N` is a possible next residual condition, for
the next layer `S'` and the task `w`. -/
def Cand (P Q : ForcingPoset V) (T S₂ S S' N w p x p' : ZFSet.{u}) : Prop :=
  p' ∈ N ∧ p' ∈ S₂ ∧ P.Le p' p ∧ (∀ L ∈ T, L ∈ N → PGen P.le S₂ Q.P Q.le L p') ∧
    TaskOK P Q S₂ N w p' ∧
      ∃ r ∈ N, RedTo P.P P.le S' r p' ∧ ∃ k ∈ N, RedTo P.P P.le S k r ∧ P.Le x k

/-- The condition `x` decides that the next residual condition is `p'`. -/
def Decides (P Q : ForcingPoset V) (W T S₂ S S' N w p x p' : ZFSet.{u}) : Prop :=
  Cand P Q T S₂ S S' N w p x p' ∧ ∀ p₁ ∈ S₂, ZFSet.pair p₁ p' ∈ W → ∀ x' ∈ S, P.Le x' x →
    ¬ Cand P Q T S₂ S S' N w p x' p₁

/-- The state `(c', p')` follows the state `(c, p)`. The set `U` consists of the bounded
conditions. -/
def Next (P Q : ForcingPoset V) (W T S₂ U S S' N w c p c' p' : ZFSet.{u}) : Prop :=
  ∃ x ∈ S, P.Le x c ∧ Decides P Q W T S₂ S S' N w p x p' ∧ c' ∈ S' ∧ c' ∈ U ∧ P.Le c' x ∧
    (∀ L ∈ T, N ⊆ L → PGen P.le S' Q.P Q.le L c') ∧ ∃ k ∈ S', RedTo P.P P.le S' k p' ∧ P.Le c' k

/-- Every condition `c` of `S` has a bounded part `c₀`, where `U` is the set of the bounded
conditions. -/
def Bdd (P : ForcingPoset V) (U S : ZFSet.{u}) : Prop :=
  ∀ c ∈ S, ∃ c₀ ∈ S, c₀ ∈ U ∧ P.Le c c₀ ∧ (∀ a ∈ S, a ∈ U → P.Le c a → P.Le c₀ a) ∧
    ∀ y ∈ S, y ∈ U → P.Le y c₀ → ∃ z ∈ S, P.Le z y ∧ P.Le z c

/-- The data for the construction at a limit. -/
structure RunData (P Q : ForcingPoset V) (θ T S₂ U c₀ p₀ 𝒩 Λ τ : ZFSet.{u}) : Prop where
  U_mem : U ∈ V
  bdd : ∀ n, Bdd P U (nth Λ n)
  mem_U : ∀ L ∈ T, ∀ a ∈ S₂, a ∈ L → a ∈ U
  c_U : c₀ ∈ U
  𝒩_mem : 𝒩 ∈ V
  Λ_mem : Λ ∈ V
  τ_mem : τ ∈ V
  chain : IsChain V θ T
  mem : ∀ n, nth 𝒩 n ∈ T
  succ : ∀ n, nth 𝒩 n = nth 𝒩 (n + 1) ∨ nth 𝒩 n ∈ nth 𝒩 (n + 1)
  least : ∀ L ∈ T, nth 𝒩 0 ⊆ L
  param : ∀ L ∈ T, P.P ∈ L ∧ P.le ∈ L ∧ S₂ ∈ L ∧ Q.P ∈ L ∧ Q.le ∈ L ∧ p₀ ∈ L
  layer : ∀ n, IsLayer P (nth Λ n)
  layer₂ : IsLayer P S₂
  mono : ∀ n, nth Λ n ⊆ nth Λ (n + 1)
  sub : ∀ n, nth Λ n ⊆ S₂
  Λ_N : ∀ n, nth Λ n ∈ nth 𝒩 n
  out : ∀ n T', IsChain V θ T' → T' ⊆ T → (∀ L ∈ T', nth 𝒩 (n + 1) ⊆ L) →
    Extends P Q (nth Λ n) (nth Λ (n + 1)) T'
  inn : ∀ n T', IsChain V θ T' → T' ⊆ T → (∀ L ∈ T', nth 𝒩 n ⊆ L) →
    ZFSet.rank T' < ZFSet.rank T → Extends P Q (nth Λ n) S₂ T'
  c_mem : c₀ ∈ nth Λ 0
  c_gen : ∀ L ∈ T, PGen P.le (nth Λ 0) Q.P Q.le L c₀
  p_mem : p₀ ∈ S₂
  red : ∃ k, RedTo P.P P.le (nth Λ 0) k p₀ ∧ P.Le c₀ k

section Definability

/-- Being generic is definable, for varying layers. -/
theorem definable_pGen (P Q : ForcingPoset V) :
    Definable3 V fun S L c ↦ PGen P.le S Q.P Q.le L c :=
  ((pureDelta0_pGen 3 0 4 5 1 2).toDefinable3 (M := V) [P.le, Q.P, Q.le] (by
    simp [P.le_mem, Q.P_mem, Q.le_mem])).of_iff fun _ _ ↦ Iff.rfl

/-- Being a reduct is definable, for varying layers. -/
theorem definable_redTo (P : ForcingPoset V) : Definable3 V fun S k z ↦ RedTo P.P P.le S k z :=
  ((pureDelta0_redTo 3 4 0 1 2).toDefinable3 (M := V) [P.P, P.le] (by
    simp [P.P_mem, P.le_mem])).of_iff fun _ _ ↦ Iff.rfl

/-- Density in the product is definable. -/
theorem definable_denseP (P Q : ForcingPoset V) {S : ZFSet.{u}} (hS : S ∈ V) :
    Definable1 V (DenseP P.le S Q.P Q.le) :=
  ((pureDelta0_denseP 1 2 3 4 0).toDefinable1 (M := V) [P.le, S, Q.P, Q.le] (by
    simp [P.le_mem, Q.P_mem, Q.le_mem, hS])).of_iff fun _ _ ↦ Iff.rfl

variable (P Q)

/-- Being the trace of an element is definable. -/
theorem definable_tr : Definable3 V (Tr Q) := by
  have h := definable_le Q
  have hQ := Q.P_mem
  unfold Tr
  zfdef [h]

/-- Doing a task is definable. -/
theorem definable_taskOK {S₂ : ZFSet.{u}} (hS : S₂ ∈ V) : Definable3 V (TaskOK P Q S₂) := by
  have h := definable_le P
  have h₁ := definable_denseP P Q hS
  have h₂ := definable_tr Q
  have hQ := Q.P_mem
  unfold TaskOK
  zfdef [h, h₁, h₂]

variable {t s s' r a b c : (ℕ → ZFSet.{u}) → ZFSet.{u}} {T S₂ U W : ZFSet.{u}}

/-- Being a candidate is definable. -/
theorem definable_cand (hT : T ∈ V) (hS : S₂ ∈ V) (hs : DefTerm V s) (hs' : DefTerm V s')
    (hr : DefTerm V r) (ht : DefTerm V t) (ha : DefTerm V a) (hb : DefTerm V b)
    (hc : DefTerm V c) : DefinablePred V fun ρ ↦
      Cand P Q T S₂ (s ρ) (s' ρ) (r ρ) (t ρ) (a ρ) (b ρ) (c ρ) := by
  have h := definable_le P
  have hR := definable_redTo P
  have hT' := DefTerm.const (V := V) hT
  refine .and (.mem' hc hr) (.and (.mem' hc (.const hS)) (.and (h.app hc ha) (.and (.ball' hT'
    (.imp (.mem' (.var 0) hr.shift) ((definable_pGen P Q).app (.const hS) (.var 0) hc.shift)))
      (.and ((definable_taskOK P Q hS).app hr ht hc) (.bex' hr (.and (hR.app hs'.shift (.var 0)
        hc.shift) (.bex' hr.shift (.and (hR.app hs.shift.shift (.var 0) (.var 1))
          (h.app hb.shift.shift (.var 0))))))))))

/-- Following a state is definable. -/
theorem definable_next (hW : W ∈ V) (hT : T ∈ V) (hS : S₂ ∈ V) (hU : U ∈ V)
    (hs : DefTerm V s) (hs' : DefTerm V s') (hr : DefTerm V r) (ht : DefTerm V t) (ha : DefTerm V a)
    (hb : DefTerm V b)
    (hc : DefTerm V c) {d : (ℕ → ZFSet.{u}) → ZFSet.{u}} (hd : DefTerm V d) :
    DefinablePred V fun ρ ↦
      Next P Q W T S₂ U (s ρ) (s' ρ) (r ρ) (t ρ) (a ρ) (b ρ) (c ρ) (d ρ) := by
  have h := definable_le P
  have hR := definable_redTo P
  have hT' := DefTerm.const (V := V) hT
  have hS' := DefTerm.const (V := V) hS
  have hW' := DefTerm.const (V := V) hW
  refine .bex' hs (.and (h.app (.var 0) ha.shift) (.and (.and (definable_cand P Q hT hS hs.shift
    hs'.shift hr.shift ht.shift hb.shift (.var 0) hd.shift) (.ball' hS' (.imp (.mem' (.pair (.var 0)
      hd.shift.shift) hW') (.ball' hs.shift.shift (.imp (h.app (.var 0) (.var 2)) (.not
        (definable_cand P Q hT hS hs.shift.shift.shift hs'.shift.shift.shift hr.shift.shift.shift
          ht.shift.shift.shift hb.shift.shift.shift (.var 0) (.var 1)))))))) (.and (.mem' hc.shift
            hs'.shift) (.and (.mem' hc.shift (.const hU)) (.and (h.app hc.shift (.var 0))
              (.and (.ball' hT' (.imp (.subset' hr.shift.shift (.var 0)) ((definable_pGen P Q).app
                hs'.shift.shift (.var 0) hc.shift.shift))) (.bex' hs'.shift
                (.and (hR.app hs'.shift.shift (.var 0) hd.shift.shift)
                  (h.app hc.shift.shift (.var 0))))))))))

end Definability

end TopologyByExample.Forcing.EightModels.Mixed
