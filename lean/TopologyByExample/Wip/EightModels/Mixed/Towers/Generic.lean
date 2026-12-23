/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Mixed.Tower

/-!
# Generic conditions in a layered poset, together with patterns

Let `P` be a poset with a subset `S` of its conditions, and `Q` a second poset. A condition in `S`
is generic for a submodel `N` together with `Q` if the product of `S` and `Q` is generic below it.
A condition of `S` is a reduct of a condition `z` of `P` if all its extensions in `S` are compatible
with `z`. We prove the main step of the construction of generic conditions at limits. Below a
generic condition of `S` the submodel has a stronger residual condition in a prescribed dense set.

The construction follows the notes on eight models with a small category cover in pull request 1717
of this repository, written by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.EightModels.Mixed

open TransitiveModel PPointLimit

/-! ### Definitions -/

/-- The set `E` consists of pairs from `S` and `U`, and is dense in the product. The orders are
given by `R` and `O`. -/
def DenseP (R S U O E : ZFSet.{u}) : Prop :=
  (∀ e ∈ E, ∃ a w, e = ZFSet.pair a w ∧ a ∈ S ∧ w ∈ U) ∧ ∀ c ∈ S, ∀ u ∈ U, ∃ e ∈ E, ∃ a w,
    e = ZFSet.pair a w ∧ ZFSet.pair a c ∈ R ∧ ZFSet.pair w u ∈ O

/-- The condition `c` of `S` is generic for `N`, together with every element of `U`. -/
def PGen (R S U O N c : ZFSet.{u}) : Prop :=
  ∀ E ∈ N, DenseP R S U O E → ∀ d ∈ S, ZFSet.pair d c ∈ R → ∀ u ∈ U, ∃ d' ∈ S,
    ZFSet.pair d' d ∈ R ∧ ∃ u' ∈ U, ZFSet.pair u' u ∈ O ∧ ∃ e ∈ E, e ∈ N ∧ ∃ a w,
      e = ZFSet.pair a w ∧ ZFSet.pair d' a ∈ R ∧ ZFSet.pair u' w ∈ O

/-- The condition `k` of `S` is a reduct of `z`. -/
def RedTo (A R S k z : ZFSet.{u}) : Prop :=
  k ∈ S ∧ ∀ k' ∈ S, ZFSet.pair k' k ∈ R → ∃ y ∈ A, ZFSet.pair y k' ∈ R ∧ ZFSet.pair y z ∈ R

/-- The pair of `k` and `w` allows a residual condition below `p` in `E` which is generic for the
members of `T`. -/
def StepOK (A R S S₁ S₂ U O p T E k w : ZFSet.{u}) : Prop :=
  ∃ p' ∈ S₂, ZFSet.pair p' p ∈ R ∧ (∀ L ∈ T, PGen R S₂ U O L p') ∧
    (∃ e ∈ E, ∃ a w', e = ZFSet.pair a w' ∧ ZFSet.pair p' a ∈ R ∧ ZFSet.pair w w' ∈ O) ∧
      ∃ r ∈ S₁, RedTo A R S₁ r p' ∧ RedTo A R S k r

theorem pureDelta0_denseP (R S U O E : ℕ) : PureDelta0
    (fun ρ : ℕ → ZFSet.{u} ↦ DenseP (ρ R) (ρ S) (ρ U) (ρ O) (ρ E)) :=
  ((PureDelta0.ball E (.bex_pair 0
    ((PureDelta0.mem 1 (S + 3)).and (PureDelta0.mem 0 (U + 3))))).and
      (PureDelta0.ball S (.ball (U + 1) (.bex (E + 2) (.bex_pair 0 ((PureDelta0.pair_mem 1 4
        (R + 5)).and (PureDelta0.pair_mem 0 3 (O + 5)))))))).of_iff fun _ ↦ Iff.rfl

theorem pureDelta0_pGen (R S U O N c : ℕ) : PureDelta0
    (fun ρ : ℕ → ZFSet.{u} ↦ PGen (ρ R) (ρ S) (ρ U) (ρ O) (ρ N) (ρ c)) :=
  (PureDelta0.ball N ((pureDelta0_denseP (R + 1) (S + 1) (U + 1) (O + 1) 0).imp (.ball (S + 1)
    ((PureDelta0.pair_mem 0 (c + 2) (R + 2)).imp (.ball (U + 2) (.bex (S + 3)
      ((PureDelta0.pair_mem 0 2 (R + 4)).and (.bex (U + 4) ((PureDelta0.pair_mem 0 2 (O + 5)).and
        (.bex 4 ((PureDelta0.mem 0 (N + 6)).and (.bex_pair 0 ((PureDelta0.pair_mem 4 1 (R + 8)).and
          (PureDelta0.pair_mem 3 0 (O + 8))))))))))))))).of_iff fun _ ↦ Iff.rfl

theorem pureDelta0_redTo (A R S k z : ℕ) : PureDelta0
    (fun ρ : ℕ → ZFSet.{u} ↦ RedTo (ρ A) (ρ R) (ρ S) (ρ k) (ρ z)) :=
  ((PureDelta0.mem k S).and (.ball S ((PureDelta0.pair_mem 0 (k + 1) (R + 1)).imp (.bex (A + 1)
    ((PureDelta0.pair_mem 0 1 (R + 2)).and (PureDelta0.pair_mem 0 (z + 2) (R + 2))))))).of_iff
      fun _ ↦ Iff.rfl

theorem pureDelta0_stepOK (A R S S₁ S₂ U O p T E k w : ℕ) : PureDelta0
    (fun ρ : ℕ → ZFSet.{u} ↦ StepOK (ρ A) (ρ R) (ρ S) (ρ S₁) (ρ S₂) (ρ U) (ρ O) (ρ p) (ρ T) (ρ E)
      (ρ k) (ρ w)) :=
  (PureDelta0.bex S₂ ((PureDelta0.pair_mem 0 (p + 1) (R + 1)).and
    ((PureDelta0.ball (T + 1) (pureDelta0_pGen (R + 2) (S₂ + 2) (U + 2) (O + 2) 0 1)).and
      ((PureDelta0.bex (E + 1) (.bex_pair 0 ((PureDelta0.pair_mem 3 1 (R + 4)).and
        (PureDelta0.pair_mem (w + 4) 0 (O + 4))))).and
          (.bex (S₁ + 1) ((pureDelta0_redTo (A + 2) (R + 2) (S₁ + 2) 0 1).and
            (pureDelta0_redTo (A + 2) (R + 2) (S + 2) (k + 2) 0))))))).of_iff fun _ ↦ Iff.rfl

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P Q : ForcingPoset V}
variable {E N S S₁ S₂ T a c c' d k p r v z θ : ZFSet.{u}}

/-- Genericity passes to stronger conditions. -/
theorem PGen.mono (h : PGen P.le S Q.P Q.le N c) (hc : P.Le c' c) : PGen P.le S Q.P Q.le N c' :=
  fun E hE hd d hdS hdc ↦ h E hE hd d hdS (P.le_trans hdc hc)

/-- Being a reduct passes to stronger conditions. -/
theorem RedTo.mono (h : RedTo P.P P.le S k z) (hr : r ∈ S) (hrk : P.Le r k) :
    RedTo P.P P.le S r z := ⟨hr, fun k' hk' hle ↦ h.2 k' hk' (P.le_trans hle hrk)⟩

/-- Being a reduct passes to weaker conditions. -/
theorem RedTo.weaken (h : RedTo P.P P.le S k z) (hz : P.Le z a) : RedTo P.P P.le S k a :=
  ⟨h.1, fun k' hk' hle ↦
    let ⟨y, hy, h₁, h₂⟩ := h.2 k' hk' hle
    ⟨y, hy, h₁, P.le_trans h₂ hz⟩⟩

/-- The set `S` is a layer of the poset: reducts to it exist, below any two given bounds. -/
structure IsLayer (P : ForcingPoset V) (S : ZFSet.{u}) : Prop where
  mem : S ∈ V
  subset : S ⊆ P.P
  red : ∀ z a a', a ∈ S → a' ∈ S → P.Le z a → P.Le z a' →
    ∃ k, RedTo P.P P.le S k z ∧ P.Le k a ∧ P.Le k a'

/-- A reduct of a reduct is a reduct. -/
theorem RedTo.trans (hS₁ : IsLayer P S₁) (hSS : S ⊆ S₁) (h : RedTo P.P P.le S k r)
    (hr : RedTo P.P P.le S₁ r z) : RedTo P.P P.le S k z := by
  refine ⟨h.1, fun k' hk' hle ↦ ?_⟩
  obtain ⟨y, -, h₁, h₂⟩ := h.2 k' hk' hle
  obtain ⟨r', hr', h₃, h₄⟩ := hS₁.red y k' r (hSS hk') hr.1 h₁ h₂
  obtain ⟨y', hy', h₅, h₆⟩ := hr.2 r' hr'.1 h₄
  exact ⟨y', hy', P.le_trans h₅ h₃, h₆⟩

/-- **Extension of generic conditions** from the layer `S` to the layer `S'`, for the members of
`T`. -/
def Extends (P Q : ForcingPoset V) (S S' T : ZFSet.{u}) : Prop :=
  ∀ c ∈ S, (∀ L ∈ T, PGen P.le S Q.P Q.le L c) → ∀ p ∈ S', (∀ L ∈ T, p ∈ L) → ∀ k,
    RedTo P.P P.le S k p → P.Le c k → ∃ c' ∈ S', P.Le c' c ∧ P.Le c' p ∧
      ∀ L ∈ T, PGen P.le S' Q.P Q.le L c'

/-- **The step in one submodel.** The condition `c` of the layer `S` is generic for `N`, and for the
members of `T ∈ N`. It is below a reduct of the residual condition `p ∈ N`. Then some extension of
`c` is below a reduct of a stronger residual condition in `N` which is generic for the members of
`T` and belongs, with a given element of `Q`, to the dense set `E`. -/
theorem exists_step (hN : Model V θ N) (hSN : S ∈ N) (hS₁N : S₁ ∈ N) (hS₂N : S₂ ∈ N)
    (hPN : P.P ∈ N) (hlN : P.le ∈ N) (hQN : Q.P ∈ N) (hoN : Q.le ∈ N) (hS : IsLayer P S)
    (hS₁ : IsLayer P S₁) (hS₂ : IsLayer P S₂) (hSS : S ⊆ S₁) (hT : T ∈ N) (hE : E ∈ N)
    (hd : DenseP P.le S₂ Q.P Q.le E) (hcS : c ∈ S) (hcN : PGen P.le S Q.P Q.le N c)
    (hcT : ∀ L ∈ T, PGen P.le S Q.P Q.le L c) (hp : p ∈ S₂) (hpN : p ∈ N) (hpT : ∀ L ∈ T, p ∈ L)
    (hk : RedTo P.P P.le S k p) (hck : P.Le c k) (hext : Extends P Q S S₂ T) (hv : v ∈ Q.P) :
    ∃ x ∈ S, P.Le x c ∧ ∃ p' ∈ N, p' ∈ S₂ ∧ P.Le p' p ∧ (∀ L ∈ T, PGen P.le S₂ Q.P Q.le L p') ∧
      (∃ e ∈ E, e ∈ N ∧ ∃ a w, e = ZFSet.pair a w ∧ P.Le p' a ∧ ∃ v', Q.Le v' v ∧ Q.Le v' w) ∧
        ∃ r ∈ N, RedTo P.P P.le S₁ r p' ∧ ∃ k' ∈ N, RedTo P.P P.le S k' r ∧ P.Le x k' := by
  let G := StepOK P.P P.le S S₁ S₂ Q.P Q.le p T E
  let H (e : ZFSet.{u}) := ∃ k w, e = ZFSet.pair k w ∧ (G k w ∨ ∀ k' ∈ S, ZFSet.pair k' k ∈ P.le →
    ∀ w' ∈ Q.P, ZFSet.pair w' w ∈ Q.le → ¬ G k' w')
  let D := ZFSet.sep H (ZFSet.prod S Q.P)
  have hGm {k w k' w'} (h : G k w) (hk' : k' ∈ S) (hkk : P.Le k' k) (hw : Q.Le w' w) : G k' w' := by
    obtain ⟨p', h₁, h₂, h₃, ⟨e, he, a, x, h₄, h₅, h₆⟩, r, h₇, h₈, h₉⟩ := h
    exact ⟨p', h₁, h₂, h₃, ⟨e, he, a, x, h₄, h₅, Q.le_trans hw h₆⟩, r, h₇, h₈, h₉.mono hk' hkk⟩
  have hDN : D ∈ N := by
    refine hN.sep (TreePoset.model_prod_mem hN hSN hQN) (.bex_pair 0
      ((pureDelta0_stepOK 3 4 5 6 7 8 9 10 11 12 1 0).or (.ball 5 ((PureDelta0.pair_mem 0 2 5).imp
        (.ball 9 ((PureDelta0.pair_mem 0 2 11).imp
          (pureDelta0_stepOK 5 6 7 8 9 10 11 12 13 14 1 0).not))))))
      [P.P, P.le, S, S₁, S₂, Q.P, Q.le, p, T, E] ?_ fun _ _ ↦ Iff.rfl
    simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
    exact ⟨hPN, hlN, hSN, hS₁N, hS₂N, hQN, hoN, hpN, hT, hE⟩
  have hDd : DenseP P.le S Q.P Q.le D := by
    refine ⟨fun e he ↦ ?_, fun k hk w hw ↦ ?_⟩
    · obtain ⟨a, ha, w, hw, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset he)
      exact ⟨a, w, rfl, ha, hw⟩
    · by_cases h : ∃ k' ∈ S, ZFSet.pair k' k ∈ P.le ∧ ∃ w' ∈ Q.P, ZFSet.pair w' w ∈ Q.le ∧ G k' w'
      · obtain ⟨k', hk', h₁, w', hw', h₂, h₃⟩ := h
        exact ⟨_, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hk', hw'⟩, _, _, rfl, .inl h₃⟩,
          _, _, rfl, h₁, h₂⟩
      · push Not at h
        exact ⟨_, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hk, hw⟩, _, _, rfl, .inr h⟩,
          _, _, rfl, P.le_refl k (hS.subset hk), Q.le_refl w hw⟩
  obtain ⟨x, hx, hxc, v', hv', hvv, e, he, heN, k₁, w₁, rfl, hxk, hvw⟩ := hcN D hDN hDd c hcS
    (P.le_refl c (hS.subset hcS)) v hv
  obtain ⟨hk₁N, hw₁N⟩ := hN.unpair heN
  obtain ⟨hm, k₂, w₂, he', hG⟩ := ZFSet.mem_sep.mp he
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
  obtain ⟨hk₁, hw₁⟩ := ZFSet.pair_mem_prod.mp hm
  have hG : G k₁ w₁ := by
    refine hG.resolve_right fun hno ↦ ?_
    obtain ⟨p₁, hp₁, h₁, h₂, h₃⟩ := hext x hx (fun L hL ↦ (hcT L hL).mono hxc) p hp hpT k hk
      (P.le_trans hxc hck)
    obtain ⟨_, heE, a, w, rfl, h₄, h₅⟩ := hd.2 p₁ hp₁ v' hv'
    obtain ⟨_, _, he, ha, hw⟩ := hd.1 _ heE
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    have hak := P.le_trans h₄ (P.le_trans h₁ hxk)
    obtain ⟨r, hr, hrk, -⟩ := hS₁.red a k₁ k₁ (hSS hk₁) (hSS hk₁) hak hak
    obtain ⟨k₃, hk₃, h₆, -⟩ := hS.red r k₁ k₁ hk₁ hk₁ hrk hrk
    exact hno k₃ hk₃.1 h₆ w hw (Q.le_trans h₅ hvw) ⟨a, ha, P.le_trans h₄ h₂,
      fun L hL ↦ (h₃ L hL).mono h₄, ⟨_, heE, a, w, rfl, P.le_refl a (hS₂.subset ha),
        Q.le_refl w hw⟩, r, hr.1, hr, hk₃⟩
  obtain ⟨p', hp'N, hp', h₁, h₂, ⟨e, he, a, w, rfl, h₃, h₄⟩, r, hr, h₅, h₆⟩ := hN.witness hS₂N
    (P := fun p' ↦ P.Le p' p ∧ (∀ L ∈ T, PGen P.le S₂ Q.P Q.le L p') ∧
      (∃ e ∈ E, ∃ a w', e = ZFSet.pair a w' ∧ P.Le p' a ∧ Q.Le w₁ w') ∧
        ∃ r ∈ S₁, RedTo P.P P.le S₁ r p' ∧ RedTo P.P P.le S k₁ r)
    ((PureDelta0.pair_mem 0 1 3).and ((PureDelta0.ball 9 (pureDelta0_pGen 4 7 8 9 0 1)).and
      ((PureDelta0.bex 10 (.bex_pair 0 ((PureDelta0.pair_mem 3 1 6).and
        (PureDelta0.pair_mem 15 0 11)))).and (.bex 5 ((pureDelta0_redTo 3 4 6 0 1).and
          (pureDelta0_redTo 3 4 5 12 0))))))
    [p, P.P, P.le, S, S₁, S₂, Q.P, Q.le, T, E, k₁, w₁]
    (by
      simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
      exact ⟨hpN, hPN, hlN, hSN, hS₁N, hS₂N, hQN, hoN, hT, hE, hk₁N, hw₁N⟩)
    (fun _ _ ↦ Iff.rfl) hG
  obtain ⟨e, heN, he, a, w, rfl, h₃, h₄⟩ := hN.witness hE
    (P := fun e ↦ ∃ a w', e = ZFSet.pair a w' ∧ P.Le p' a ∧ Q.Le w₁ w')
    (.bex_pair 0 ((PureDelta0.pair_mem 3 1 4).and (PureDelta0.pair_mem 5 0 6)))
    [p', P.le, w₁, Q.le] (by simp [hp'N, hlN, hw₁N, hoN]) (fun _ _ ↦ Iff.rfl)
    ⟨_, he, a, w, rfl, h₃, h₄⟩
  obtain ⟨r, hrN, hr, h₅, h₆⟩ := hN.witness hS₁N
    (P := fun r ↦ RedTo P.P P.le S₁ r p' ∧ RedTo P.P P.le S k₁ r)
    ((pureDelta0_redTo 1 2 3 0 4).and (pureDelta0_redTo 1 2 5 6 0))
    [P.P, P.le, S₁, p', S, k₁] (by simp [hPN, hlN, hS₁N, hp'N, hSN, hk₁N]) (fun _ _ ↦ Iff.rfl)
    ⟨r, hr, h₅, h₆⟩
  exact ⟨x, hx, hxc, p', hp'N, hp', h₁, h₂, ⟨_, he, heN, a, w, rfl, h₃, v', hvv,
    Q.le_trans hvw h₄⟩, r, hrN, h₅, k₁, hk₁N, h₆, hxk⟩

end TopologyByExample.Forcing.EightModels.Mixed
