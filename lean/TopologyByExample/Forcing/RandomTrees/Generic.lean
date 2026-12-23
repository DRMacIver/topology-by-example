/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomTrees.Proper
public import TopologyByExample.Forcing.SouslinFree.Countable.ProperStep
import TopologyByExample.Forcing.RandomGuess.TotallyProper
import TopologyByExample.Forcing.ProperTreeAxiom.Souslin
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The generic sets

The poset is totally proper, so it adds no countable subsets of ground-model sets. For each good
ideal of the ground model the generic filter gives an uncountable subset of `ω₁` all of whose
countable subsets in the extension belong to the ideal.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomTrees

open TransitiveModel PPointLimit TreePoset RowHitting

/-- The poset is totally proper. -/
theorem totallyProper_idealPoset {V : Set ZFSet.{u}} [TransitiveModel V] :
    TotallyProper V (idealPoset V) := by
  intro θ hθ hr h1 _ N hN hP _ T hT hTN
  obtain ⟨r, h0, hrN, hD, q, hq⟩ := exists_ideal_total_master ⟨hθ, hr, h1, hN⟩ hP hT hTN
  refine ⟨q, h0 ▸ hq 0, fun D hDN hs hd ↦ ?_⟩
  obtain ⟨n, hn⟩ := hD D hDN hs hd
  exact ⟨r n, hn, (hrN n).1, hq n⟩

variable (M : CTM.{u}) {G : Set ZFSet.{u}} (hG : IsGeneric (idealPoset M.carrier) G)

include hG

/-- The forcing preserves `ω₁`. -/
theorem idealPoset_aleph1In_extend_eq :
    aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
  proper_preserves_aleph1 M _ isProperIn_idealPoset hG

/-- The forcing adds no countable subsets of ground-model sets. -/
theorem idealPoset_countable_mem {A s : ZFSet.{u}} (hA : A ∈ M.carrier)
    (hs : s ∈ (M.extend _ hG).carrier) (hsA : s ⊆ A)
    (hc : IsCountableIn (M.extend _ hG).carrier s) : s ∈ M.carrier :=
  (RandomGuess.hasMasters_of_totallyProper totallyProper_idealPoset).noNew G hG A hA s hs hsA hc

/-- **Generic sets.** For each good ideal of the ground model the extension has an uncountable
subset of `ω₁` all of whose countable subsets in the extension belong to the ideal. -/
theorem exists_generic_set {I : ZFSet.{u}} (hI : IsGoodIdeal M.carrier I) :
    ∃ X ∈ (M.extend _ hG).carrier, X ⊆ aleph1In M.carrier ∧
      IsCofinalAleph1In (M.extend _ hG).carrier X ∧
        ∀ s ∈ (M.extend _ hG).carrier, s ⊆ X → IsCountableIn (M.extend _ hG).carrier s → s ∈ I := by
  have hIg := mem_goods.mpr hI
  have hIM := hI.1.mem
  have hW := aleph1In_mem (M := M.carrier)
  have hs : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  let g := genericSet (idealPoset M.carrier) G
  have hg : g ∈ (M.extend _ hG).carrier := genericSet_mem_genericExtension _ hG.toIsFilter
  have hgm {p : ZFSet.{u}} : p ∈ g ↔ p ∈ G := mem_genericSet hG.subset
  let X := ZFSet.sep (fun a ↦ ∃ p ∈ g, ∃ x S, p = ZFSet.pair x S ∧ ZFSet.pair I a ∈ x)
    (aleph1In M.carrier)
  have hX {a : ZFSet.{u}} : a ∈ X ↔ a ∈ aleph1In M.carrier ∧
      ∃ x S, ZFSet.pair x S ∈ G ∧ ZFSet.pair I a ∈ x := by
    rw [ZFSet.mem_sep]
    refine and_congr_right fun _ ↦ ⟨?_, ?_⟩
    · rintro ⟨_, hp, x, S, rfl, h⟩
      exact ⟨x, S, hgm.mp hp, h⟩
    · rintro ⟨x, S, hp, h⟩
      exact ⟨_, hgm.mpr hp, x, S, rfl, h⟩
  have hXE : X ∈ (M.extend _ hG).carrier := by
    have hR : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ p ∈ ρ 1, ∃ x S, p = ZFSet.pair x S ∧
        ZFSet.pair (ρ 2) (ρ 0) ∈ x) := .bex 1 (.bex_pair 0 (.pair_mem 5 3 1))
    exact sep_mem_of_definable ((hR.toDefinable1 (M := (M.extend _ hG).carrier) [g, I]
      (by simp [hg, hs hIM])).of_iff fun _ _ ↦ Iff.rfl) (hs hW)
  refine ⟨X, hXE, ZFSet.sep_subset, fun α hα ↦ ?_, fun s hsE hsX hsc ↦ ?_⟩
  · rw [idealPoset_aleph1In_extend_eq M hG] at hα
    have hαM := trans hW hα
    have hQ : Definable1 M.carrier (fun q ↦ ∃ x S, q = ZFSet.pair x S ∧
        ∃ a ∈ aleph1In M.carrier, α ∈ a ∧ ZFSet.pair I a ∈ x) := by
      have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ x S, ρ 0 = ZFSet.pair x S ∧
          ∃ a ∈ ρ 1, ρ 2 ∈ a ∧ ZFSet.pair (ρ 3) a ∈ x) :=
        .bex_pair 0 (.bex 3 ((PureDelta0.mem 5 0).and (.pair_mem 6 0 2)))
      exact (h.toDefinable1 (M := M.carrier) [aleph1In M.carrier, α, I] (by
        simp [hW, hαM, hIM])).of_iff fun _ _ ↦ Iff.rfl
    obtain ⟨_, hqG, ⟨x, S, rfl, a, ha, hαa, hm⟩, -⟩ :=
      hG.meets_definable_denseBelow hG.one_mem hQ fun q hq _ ↦ by
        obtain ⟨x, S, rfl⟩ := exists_of_mem_idealConds hq
        obtain ⟨a, ha, hαa, hr⟩ := exists_point hq hIg hα
        exact ⟨_, hr, idealPoset_le_iff.mpr ⟨hr, hq, condLe_pair.mpr
          ⟨fun _ h ↦ ZFSet.mem_insert_of_mem _ h, fun _ h ↦ h⟩⟩, _, _, rfl, a, ha, hαa,
            ZFSet.mem_insert _ _⟩
    exact ⟨a, hX.mpr ⟨ha, x, S, hqG, hm⟩, hαa⟩
  · have hsW : s ⊆ aleph1In M.carrier := fun a ha ↦ (hX.mp (hsX ha)).1
    have hsM := idealPoset_countable_mem M hG hW hsE hsW hsc
    have hscM : IsCountableIn M.carrier s := isCountableIn_of_subset_model hs
      (idealPoset_aleph1In_extend_eq M hG) hsM hsc
    rcases (isCountableIn_iff_empty_or_surj hsM).mp hscM with rfl | ⟨e, he, hef, hes⟩
    · exact hI.1.empty_mem
    -- some condition of the filter decides which points of `s` are added
    let D := ZFSet.pairSep (fun p n ↦ ∃ x S, p = ZFSet.pair x S ∧ ∃ t ∈ x, ∃ J a,
      t = ZFSet.pair J a ∧ J = I ∧ ZFSet.pair n a ∈ e) (idealConds M.carrier) ZFSet.omega
    have hD : D ∈ M.carrier := by
      have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ x S, ρ 0 = ZFSet.pair x S ∧ ∃ t ∈ x, ∃ J a,
          t = ZFSet.pair J a ∧ J = ρ 2 ∧ ZFSet.pair (ρ 1) a ∈ ρ 3) :=
        .bex_pair 0 (.bex 1 (.bex_pair 0 ((PureDelta0.eq 1 7).and (.pair_mem 6 0 8))))
      exact pairSep_mem ((h.toDefinable2 (M := M.carrier) [I, e] (by
        simp [hIM, he])).of_iff fun _ _ ↦ Iff.rfl) idealConds_mem omega_mem
    have hDm {x S n : ZFSet.{u}} : ZFSet.pair (ZFSet.pair x S) n ∈ D ↔
        ZFSet.pair x S ∈ idealConds M.carrier ∧ n ∈ ZFSet.omega ∧
          ∃ a, ZFSet.pair I a ∈ x ∧ ZFSet.pair n a ∈ e := by
      rw [pair_mem_sep]
      refine and_congr_right fun _ ↦ and_congr_right fun _ ↦ ⟨?_, ?_⟩
      · rintro ⟨_, _, he, _, ht, _, a, rfl, rfl, h⟩
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        exact ⟨a, ht, h⟩
      · rintro ⟨a, h, h'⟩
        exact ⟨x, S, rfl, _, h, I, a, rfl, rfl, h'⟩
    have hQ : Definable1 M.carrier (RowHitting.Settles (idealPoset M.carrier) D) := by
      have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ i ∈ ρ 1, (∃ a ∈ ρ 2, ZFSet.pair (ρ 0) a ∈ ρ 3 ∧
          ZFSet.pair a i ∈ ρ 4) ∨ ∀ a ∈ ρ 2, ZFSet.pair a (ρ 0) ∈ ρ 3 → ZFSet.pair a i ∉ ρ 4) :=
        .ball 1 ((PureDelta0.bex 3 ((PureDelta0.pair_mem 2 0 5).and (.pair_mem 0 1 6))).or
          (.ball 3 ((PureDelta0.pair_mem 0 2 5).imp (PureDelta0.pair_mem 0 1 6).not)))
      exact (h.toDefinable1 (M := M.carrier) [ZFSet.omega, (idealPoset M.carrier).P,
        (idealPoset M.carrier).le, D] (by simp [omega_mem, (idealPoset M.carrier).P_mem,
          (idealPoset M.carrier).le_mem, hD])).of_iff fun _ _ ↦ Iff.rfl
    obtain ⟨q, hqG, hq, -⟩ := hG.meets_definable_denseBelow hG.one_mem hQ fun q hq _ ↦ by
      obtain ⟨r, hr, h⟩ := totallyProper_idealPoset.exists_settles hD hq
      exact ⟨r, hr.mem_left, hr, h⟩
    have hqP := hG.subset hqG
    obtain ⟨x, S, rfl⟩ := exists_of_mem_idealConds hqP
    obtain ⟨u, hu, hxu⟩ := (mem_idealConds.mp hqP).2.2.1 I hIg
    refine hI.1.down u hu s hsM fun a ha ↦ hxu a (hsW ha) ?_
    obtain ⟨n, hn, hna⟩ := hes a ha
    have hen := isFunction_of_isFunc hef
    rcases hq n hn with ⟨p, -, hqp, h⟩ | h
    · obtain ⟨-, hp, hqp⟩ := idealPoset_le_iff.mp hqp
      obtain ⟨y, T, rfl⟩ := exists_of_mem_idealConds hp
      obtain ⟨-, -, b, hb, hnb⟩ := hDm.mp h
      obtain rfl := hen.2 n a b hna hnb
      exact (condLe_pair.mp hqp).1 hb
    · obtain ⟨-, y, T, hpG, hay⟩ := hX.mp (hsX ha)
      obtain ⟨r, -, hrq, hrp⟩ := hG.directed hqG hpG
      obtain ⟨hr, -, hrp⟩ := idealPoset_le_iff.mp hrp
      obtain ⟨z, U, rfl⟩ := exists_of_mem_idealConds hr
      exact (h _ hr hrq (hDm.mpr ⟨hr, hn, a, (condLe_pair.mp hrp).1 hay, hna⟩)).elim

end TopologyByExample.Forcing.RandomTrees
