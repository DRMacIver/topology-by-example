/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Universe.Properties
public import TopologyByExample.Theorems.QSetExtent
import TopologyByExample.Forcing.InternalForms.Alephs
import TopologyByExample.Forcing.LindelofCones.Syntax
import all TopologyByExample.Forcing.Bridge.CantorTreeCoding
import all TopologyByExample.Forcing.Bridge.MeagreCovering

/-!
# Uncountable `Q`-sets in models and in the universe

* `ExistsQSetIn.exists_sentence`: a closed sentence of set theory holds in a transitive model
  exactly when the model has an uncountable `Q`-set.
* `existsQSetIn_univ_iff`: in the universe of all sets the internal statement says that Cantor
  space has an uncountable `Q`-set.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open Set TransitiveModel UniverseCode CantorTree

/-! ### The sentence -/

/-- `Y` contains the initial segments of `x`, where `t` is the set of the two digits. -/
private def Follows (T : Set ZFSet.{u}) (w t x Y : ZFSet.{u}) : Prop :=
  ∀ s ∈ T, (∃ n ∈ w, ZFSet.IsFunc n t s) → s ⊆ x → s ∈ Y

/-- There is an uncountable `Q`-set, written with quantifiers over the model. -/
private def Statement (T : Set ZFSet.{u}) (_ w : ZFSet.{u}) : Prop :=
  ∃ t ∈ T, t = zfNat 2 ∧ ∃ X ∈ T, ¬ HasInjectionIn T X w ∧ (∀ x ∈ X, ZFSet.IsFunc w t x) ∧
    ∀ A ∈ T, A ⊆ X → ∃ F ∈ T, HasInjectionIn T F w ∧
      ∀ x ∈ X, (x ∈ A → ∃ Y ∈ T, Y ∈ F ∧ Follows T w t x Y) ∧
        ((∃ Y ∈ T, Y ∈ F ∧ Follows T w t x Y) → x ∈ A)

private theorem follows_def (w t x Y : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ Follows T (ρ w) (ρ t) (ρ x) (ρ Y)) :=
  .all (((PureDelta0.isFunc 0 (t + 2) 1).bex (w + 1)).toPureFormula.imp
    ((PureDelta0.subset 0 (x + 1)).imp (PureDelta0.mem 0 (Y + 1))).toPureFormula)

private theorem statement_def : PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
    Statement T (ρ 0) (ρ 1)) :=
  .ex ((PureDelta0.isNat 2 0).toPureFormula.and (.ex ((PureFormula.hasInjectionIn 0 3).not.and
    (((PureDelta0.isFunc 4 2 0).ball 0).toPureFormula.and
      (.all ((PureDelta0.subset 0 1).toPureFormula.imp (.ex
        ((PureFormula.hasInjectionIn 0 5).and (.ball 2
          (((PureDelta0.mem 0 2).toPureFormula.imp
              (.ex ((PureDelta0.mem 0 2).toPureFormula.and (follows_def 7 5 1 0)))).and
            (.imp (.ex ((PureDelta0.mem 0 2).toPureFormula.and (follows_def 7 5 1 0)))
              (PureDelta0.mem 0 2).toPureFormula)))))))))))

/-- A closed sentence says in every transitive model that there is an uncountable `Q`-set. -/
theorem ExistsQSetIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ (M : Set ZFSet.{0}) [TransitiveModel M], Satisfies M φ ↔ ExistsQSetIn M := by
  obtain ⟨φ, h, hφ⟩ := PureFormula.exists_sentence_aleph1 statement_def
  refine ⟨φ, h, fun M _ ↦ (hφ M).trans ?_⟩
  have h2 : zfNat 2 ∈ M := trans omega_mem (zfNat_mem_omega 2)
  have hf {x Y : ZFSet.{0}} : Follows M ZFSet.omega (zfNat 2) x Y ↔ InTreeBody x Y :=
    ⟨fun h s hs ↦ h s (trans rndBinSeqs_mem hs) (mem_finSeqs.mp hs),
      fun h s _ hs ↦ h s (mem_finSeqs.mpr hs)⟩
  constructor
  · rintro ⟨_, -, rfl, X, hX, hc, hXf, hQ⟩
    refine ⟨X, hX, hc, fun x hx ↦ (mem_funsIn omega_mem h2).mpr ⟨trans hX hx, hXf x hx⟩,
      fun A hA hAX ↦ ?_⟩
    obtain ⟨F, hF, hFc, h⟩ := hQ A hA hAX
    simp only [hf] at h
    exact ⟨F, hF, hFc, fun x hx ↦ ⟨fun hx' ↦ let ⟨Y, _, hY⟩ := (h x hx).1 hx'; ⟨Y, hY⟩,
      fun ⟨Y, hY, hx'⟩ ↦ (h x hx).2 ⟨Y, trans hF hY, hY, hx'⟩⟩⟩
  · rintro ⟨X, hX, hc, hXf, hQ⟩
    refine ⟨_, h2, rfl, X, hX, hc, fun x hx ↦ ((mem_funsIn omega_mem h2).mp (hXf hx)).2,
      fun A hA hAX ↦ ?_⟩
    obtain ⟨F, hF, hFc, h⟩ := hQ A hA hAX
    simp only [hf]
    exact ⟨F, hF, hFc, fun x hx ↦ ⟨fun hx' ↦ let ⟨Y, hY, h'⟩ := (h x hx).1 hx';
      ⟨Y, trans hF hY, hY, h'⟩, fun ⟨Y, _, hY⟩ ↦ (h x hx).2 ⟨Y, hY⟩⟩⟩

/-! ### The universe -/

private theorem isClosed_body (T : ZFSet.{0}) : IsClosed (body T) := by
  have h : body T = ⋂ s ∈ {s : ZFSet.{0} | s ∈ rndBinSeqs ∧ s ∉ T}, (basic s)ᶜ := by
    ext x
    simp only [mem_iInter, mem_compl_iff]
    exact ⟨fun h s hs hx ↦ hs.2 (h s hs.1 hx),
      fun h s hs hx ↦ by_contra fun hT ↦ h s ⟨hs, hT⟩ hx⟩
  rw [h]
  exact isClosed_biInter fun s hs ↦ (isOpen_basic hs.1).isClosed_compl

private theorem body_tree {A : Set (ℕ → Bool)} (hA : IsClosed A) : body (tree A) = A := by
  refine (subset_body_tree A).antisymm' fun x hx ↦ by_contra fun hxA ↦ ?_
  obtain ⟨n, hn⟩ := exists_initial hA.isOpen_compl hxA
  obtain ⟨y, hy, hs⟩ := (ZFSet.mem_sep.mp (hx _ (initial_mem x n)
    fun _ hp ↦ (mem_restrict.mp hp).1)).2
  exact hn hs hy

private theorem isQSetIn_iff {Q : Set (ℕ → Bool)} :
    IsQSetIn (univ : Set ZFSet.{0}) (cantor.subsetCode Q) ↔ IsQSubset Q := by
  have hs {A : Set (ℕ → Bool)} : cantor.subsetCode A ⊆ cantor.subsetCode Q ↔ A ⊆ Q :=
    ⟨fun h _ ha ↦ cantor.enc_mem.mp (h (cantor.enc_mem.mpr ha)), fun h _ ↦ by
      rw [cantor.mem_subsetCode, cantor.mem_subsetCode]
      exact fun ⟨a, ha, he⟩ ↦ ⟨a, h ha, he⟩⟩
  constructor
  · intro ⟨_, h⟩ S hS
    obtain ⟨F, -, hF, h⟩ := h _ (mem_univ _) (hs.mpr hS)
    rw [isCountableIn_univ_iff, card_le_aleph0_iff_countable] at hF
    have h' : ∀ x ∈ Q, x ∈ S ↔ ∃ T ∈ F, x ∈ body T := fun x hx ↦
      cantor.enc_mem.symm.trans (h _ (cantor.enc_mem.mpr hx))
    obtain ⟨f, hf⟩ := ((hF.image body).insert ∅).exists_eq_range (insert_nonempty _ _)
    refine ⟨f, fun n ↦ ?_, ?_⟩
    · rcases hf.ge (mem_range_self n) with h | ⟨T, -, h⟩
      · exact h ▸ isClosed_empty
      · exact h ▸ isClosed_body T
    · ext x
      rw [mem_iUnion]
      constructor
      · intro hx
        obtain ⟨T, hT, hxT⟩ := (h' x (hS hx)).mp hx
        obtain ⟨n, hn⟩ := hf.le (mem_insert_of_mem _ (mem_image_of_mem body hT))
        exact ⟨n, hn ▸ hxT, hS hx⟩
      · rintro ⟨n, hn, hx⟩
        rcases hf.ge (mem_range_self n) with h | ⟨T, hT, h⟩
        · exact (h ▸ hn : x ∈ (∅ : Set (ℕ → Bool))).elim
        · exact (h' x hx).mpr ⟨T, hT, h ▸ hn⟩
  · intro h
    refine ⟨mem_powersetIn_univ.mp (cantor.pow.mem Q), fun A _ hA ↦ ?_⟩
    obtain ⟨S, rfl⟩ := (cantor.pow.mem_iff A).mp
      (mem_powersetIn_univ.mpr (hA.trans (mem_powersetIn_univ.mp (cantor.pow.mem Q))))
    obtain ⟨F, hF, hSF⟩ := h S (hs.mp hA)
    refine ⟨ZFSet.range fun n ↦ tree (F n), mem_univ _, ?_, cantor.all_subset_iff.mpr
      fun x hx ↦ cantor.enc_mem.trans ?_⟩
    · rw [isCountableIn_univ_iff, card_le_aleph0_iff_countable]
      exact (countable_range fun n ↦ tree (F n)).mono fun x hx ↦ ZFSet.mem_range.mp hx
    · refine Iff.trans (b := ∃ n, x ∈ F n) ?_ ⟨fun ⟨n, hn⟩ ↦ ⟨_, ZFSet.mem_range.mpr ⟨n, rfl⟩,
        ((body_tree (hF n)).symm ▸ hn : x ∈ body (tree (F n)))⟩, ?_⟩
      · rw [hSF, mem_iUnion]
        exact exists_congr fun n ↦ and_iff_left hx
      · rintro ⟨T, hT, hx'⟩
        obtain ⟨n, rfl⟩ := ZFSet.mem_range.mp hT
        exact ⟨n, (body_tree (hF n)).subset hx'⟩

/-- A sentence says that there is no uncountable `Q`-set. -/
theorem not_existsQSetIn_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ (K : Set ZFSet.{0}) [TransitiveModel K], Satisfies K φ ↔ ¬ ExistsQSetIn K := by
  obtain ⟨φ, hs, hφ⟩ := ExistsQSetIn.exists_sentence
  exact ⟨.not φ, hs, fun K _ ↦ not_congr (hφ K)⟩

/-- In the universe of all sets the internal statement says that Cantor space has an uncountable
`Q`-set. -/
theorem existsQSetIn_univ_iff : ExistsQSetIn (univ : Set ZFSet.{0}) ↔
    ∃ Q : Set (ℕ → Bool), ¬ Q.Countable ∧ IsQSubset Q := by
  have hc {Q : Set (ℕ → Bool)} : IsCountableIn univ (cantor.subsetCode Q) ↔ Q.Countable := by
    rw [isCountableIn_univ_iff, cantor.card_subsetCode, Cardinal.mk_le_aleph0_iff,
      countable_coe_iff]
  constructor
  · rintro ⟨X, -, hX, hQ⟩
    obtain ⟨Q, rfl⟩ := (cantor.pow.mem_iff X).mp (mem_powersetIn_univ.mpr hQ.1)
    exact ⟨Q, mt hc.mpr hX, isQSetIn_iff.mp hQ⟩
  · exact fun ⟨Q, hQ, h⟩ ↦ ⟨_, mem_univ _, mt hc.mp hQ, isQSetIn_iff.mpr h⟩

end TopologyByExample.Forcing
