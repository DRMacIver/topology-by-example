/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Mixed.Towers.Relations

public import TopologyByExample.Wip.EightModels.Mixed.Towers.Generic

/-!
# Transfer of generic conditions along projections

Let `J` be a projection of the product of the layer `S` with `Q` to the product of the smaller layer
`S₀` with `Q₀`, defined on a dense set, which pulls back compatibility. Then a condition of `S` is
generic if it is below a generic condition of `S₀`.

The construction follows the notes on eight models with a small category cover in pull request 1717
of this repository, written by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.EightModels.Mixed

open TransitiveModel PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P Q Q₀ : ForcingPoset V}
variable {E J N S S₀ g g₀ θ : ZFSet.{u}}

/-- The set `J` is a projection of a dense part of the product of `S` and `Q` to the product of `S₀`
and `Q₀` which pulls back compatibility. -/
structure IsProj (P Q Q₀ : ForcingPoset V) (S S₀ J : ZFSet.{u}) : Prop where
  dense : ∀ c ∈ S, ∀ u ∈ Q.P, ∃ c' ∈ S, P.Le c' c ∧ ∃ u' ∈ Q.P, Q.Le u' u ∧ ∃ a ∈ S₀, ∃ t ∈ Q₀.P,
    ZFSet.pair (ZFSet.pair c' u') (ZFSet.pair a t) ∈ J
  mono : ∀ c u a t, ZFSet.pair (ZFSet.pair c u) (ZFSet.pair a t) ∈ J → ∀ b ∈ S₀, P.Le c b → P.Le a b
  pull : ∀ c u a t c₁ u₁ a₁ t₁, ZFSet.pair (ZFSet.pair c u) (ZFSet.pair a t) ∈ J →
    ZFSet.pair (ZFSet.pair c₁ u₁) (ZFSet.pair a₁ t₁) ∈ J → ∀ b ∈ S₀, ∀ s ∈ Q₀.P, P.Le b a →
      P.Le b a₁ → Q₀.Le s t → Q₀.Le s t₁ → ∃ c' ∈ S, P.Le c' c ∧ P.Le c' c₁ ∧
        ∃ u' ∈ Q.P, Q.Le u' u ∧ Q.Le u' u₁

/-- The pair of `a` and `t` is below the projection of a pair which is below a member of `E`. -/
def Hits (R O O₀ J E a t : ZFSet.{u}) : Prop :=
  ∃ j ∈ J, ∃ x y, j = ZFSet.pair x y ∧ ∃ c u, x = ZFSet.pair c u ∧ ∃ a' t', y = ZFSet.pair a' t' ∧
    (∃ e ∈ E, ∃ c₀ u₀, e = ZFSet.pair c₀ u₀ ∧ ZFSet.pair c c₀ ∈ R ∧ ZFSet.pair u u₀ ∈ O) ∧
      ZFSet.pair a a' ∈ R ∧ ZFSet.pair t t' ∈ O₀

theorem pureDelta0_hits (R O O₀ J E a t : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    Hits (ρ R) (ρ O) (ρ O₀) (ρ J) (ρ E) (ρ a) (ρ t)) :=
  (PureDelta0.bex J (.bex_pair 0 (.bex_pair 1 (.bex_pair 2 ((PureDelta0.bex (E + 7) (.bex_pair 0
    ((PureDelta0.pair_mem 6 1 (R + 10)).and (PureDelta0.pair_mem 5 0 (O + 10))))).and
      ((PureDelta0.pair_mem (a + 7) 1 (R + 7)).and
        (PureDelta0.pair_mem (t + 7) 0 (O₀ + 7)))))))).of_iff fun _ ↦ Iff.rfl

/-- **Transfer.** Conditions below a generic condition of the smaller layer are generic. -/
theorem IsProj.pGen (hJ : IsProj P Q Q₀ S S₀ J) (hN : Model V θ N) (hJN : J ∈ N) (hS₀N : S₀ ∈ N)
    (hlN : P.le ∈ N) (hoN : Q.le ∈ N) (hQ₀N : Q₀.P ∈ N) (ho₀N : Q₀.le ∈ N) (hS₀ : S₀ ⊆ P.P)
    (hg₀S : g₀ ∈ S₀) (hle : P.Le g g₀) (hg₀ : PGen P.le S₀ Q₀.P Q₀.le N g₀) :
    PGen P.le S Q.P Q.le N g := by
  intro E hE hEd d hd hdg u hu
  let G := Hits P.le Q.le Q₀.le J E
  let D := ZFSet.sep (fun e ↦ ∃ a t, e = ZFSet.pair a t ∧ (G a t ∨
    ∀ a' ∈ S₀, ZFSet.pair a' a ∈ P.le → ∀ t' ∈ Q₀.P, ZFSet.pair t' t ∈ Q₀.le → ¬ G a' t'))
      (ZFSet.prod S₀ Q₀.P)
  have hGm {a t a' t' : ZFSet.{u}} (h : G a t) (ha : P.Le a' a) (ht : Q₀.Le t' t) : G a' t' := by
    obtain ⟨j, hj, x, y, h₁, c, u, h₂, b, s, h₃, h₄, h₅, h₆⟩ := h
    exact ⟨j, hj, x, y, h₁, c, u, h₂, b, s, h₃, h₄, P.le_trans ha h₅, Q₀.le_trans ht h₆⟩
  have hDN : D ∈ N := by
    refine hN.sep (TreePoset.model_prod_mem hN hS₀N hQ₀N) (.bex_pair 0
      ((pureDelta0_hits 3 4 5 6 7 1 0).or (.ball 8 ((PureDelta0.pair_mem 0 2 4).imp
        (.ball 10 ((PureDelta0.pair_mem 0 2 7).imp (pureDelta0_hits 5 6 7 8 9 1 0).not))))))
      [P.le, Q.le, Q₀.le, J, E, S₀, Q₀.P] ?_ fun _ _ ↦ Iff.rfl
    simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
    exact ⟨hlN, hoN, ho₀N, hJN, hE, hS₀N, hQ₀N⟩
  have hDd : DenseP P.le S₀ Q₀.P Q₀.le D := by
    refine ⟨fun e he ↦ ?_, fun k hk w hw ↦ ?_⟩
    · obtain ⟨a, ha, w, hw, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset he)
      exact ⟨a, w, rfl, ha, hw⟩
    · by_cases h : ∃ k' ∈ S₀, ZFSet.pair k' k ∈ P.le ∧
          ∃ w' ∈ Q₀.P, ZFSet.pair w' w ∈ Q₀.le ∧ G k' w'
      · obtain ⟨k', hk', h₁, w', hw', h₂, h₃⟩ := h
        exact ⟨_, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hk', hw'⟩, _, _, rfl, .inl h₃⟩,
          _, _, rfl, h₁, h₂⟩
      · push Not at h
        exact ⟨_, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hk, hw⟩, _, _, rfl, .inr h⟩,
          _, _, rfl, P.le_refl k (hS₀ hk), Q₀.le_refl w hw⟩
  -- an extension of the given pair in the dense set, and its projection
  obtain ⟨_, heE, c₀, u₀, rfl, h₁, h₂⟩ := hEd.2 d hd u hu
  obtain ⟨_, _, he, hc₀, hu₀⟩ := hEd.1 _ heE
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  obtain ⟨c₁, hc₁, h₃, u₁, hu₁, h₄, a, ha, t, ht, hj⟩ := hJ.dense c₀ hc₀ u₀ hu₀
  have hag := hJ.mono _ _ _ _ hj g₀ hg₀S (P.le_trans h₃ (P.le_trans h₁ (P.le_trans hdg hle)))
  obtain ⟨d', hd', hda, t', ht', htt, e, he, heN, k, w, rfl, hdk, htw⟩ :=
    hg₀ D hDN hDd a ha hag t ht
  obtain ⟨hkN, hwN⟩ := hN.unpair heN
  obtain ⟨-, _, _, he', hG⟩ := ZFSet.mem_sep.mp he
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
  have hG : G k w := by
    refine hG.resolve_right fun hno ↦ hno d' hd' hdk t' ht' htw ?_
    exact ⟨_, hj, _, _, rfl, _, _, rfl, _, _, rfl, ⟨_, heE, _, _, rfl, h₃, h₄⟩, hda, htt⟩
  -- a projection in the submodel
  obtain ⟨j, hjN, hj₂, x, y, rfl, c₂, u₂, rfl, a₂, t₂, rfl, hE₂, h₅, h₆⟩ := hN.witness hJN
    (P := fun j ↦ ∃ x y, j = ZFSet.pair x y ∧ ∃ c u, x = ZFSet.pair c u ∧ ∃ a' t',
      y = ZFSet.pair a' t' ∧ (∃ e ∈ E, ∃ c₀ u₀, e = ZFSet.pair c₀ u₀ ∧ ZFSet.pair c c₀ ∈ P.le ∧
        ZFSet.pair u u₀ ∈ Q.le) ∧ ZFSet.pair k a' ∈ P.le ∧ ZFSet.pair w t' ∈ Q₀.le)
    (.bex_pair 0 (.bex_pair 1 (.bex_pair 2 ((PureDelta0.bex 11 (.bex_pair 0
      ((PureDelta0.pair_mem 6 1 10).and (PureDelta0.pair_mem 5 0 11)))).and
        ((PureDelta0.pair_mem 12 1 7).and (PureDelta0.pair_mem 13 0 9))))))
    [P.le, Q.le, Q₀.le, J, E, k, w]
    (by
      simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
      exact ⟨hlN, hoN, ho₀N, hJN, hE, hkN, hwN⟩)
    (fun _ _ ↦ Iff.rfl) hG
  obtain ⟨hcN, huN⟩ := hN.unpair (hN.unpair hjN).1
  obtain ⟨e, heN, he, c₃, u₃, rfl, h₇, h₈⟩ := hN.witness hE
    (P := fun e ↦ ∃ c₀ u₀, e = ZFSet.pair c₀ u₀ ∧ ZFSet.pair c₂ c₀ ∈ P.le ∧
      ZFSet.pair u₂ u₀ ∈ Q.le)
    (.bex_pair 0 ((PureDelta0.pair_mem 3 1 5).and (PureDelta0.pair_mem 4 0 6)))
    [c₂, u₂, P.le, Q.le] (by simp [hcN, huN, hlN, hoN]) (fun _ _ ↦ Iff.rfl) hE₂
  obtain ⟨c', hc', h₉, h₁₀, u', hu', h₁₁, h₁₂⟩ := hJ.pull _ _ _ _ _ _ _ _ hj hj₂ d' hd' t' ht' hda
    (P.le_trans hdk h₅) htt (Q₀.le_trans htw h₆)
  exact ⟨c', hc', P.le_trans h₉ (P.le_trans h₃ h₁), u', hu', Q.le_trans h₁₁ (Q.le_trans h₄ h₂), _,
    he, heN, c₃, u₃, rfl, P.le_trans h₁₀ h₇, Q.le_trans h₁₂ h₈⟩

end TopologyByExample.Forcing.EightModels.Mixed
