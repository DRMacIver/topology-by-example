/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LaverBlocks.Read
public import TopologyByExample.Forcing.Submodels.CountableModel
import TopologyByExample.Forcing.Cardinals.FiniteSubsets

/-!
# Hitting the labels of a ranked Laver tree

Suppose a union-closed collection of blocks hits every family with arbitrarily late
minima in an elementary submodel. Hit first a label of the stem. At a node whose
label belongs to the collection, hit a set of new elements at a child, then use
closure under unions. Induction on the rank of the label gives a pure decision.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.LaverBlocks

open TransitiveModel PPointLimit Hechler

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {θ N T D U R H t b α s : ZFSet.{u}}

/-- Empty blocks are allowed. -/
def Hits (N D H : ZFSet.{u}) : Prop :=
  ∀ W ∈ N, W ⊆ D → (∀ m ∈ ZFSet.omega, ∃ a ∈ W, ∀ i ∈ a, m ∈ i) →
    ∃ a ∈ W, a ∈ H

/-- Only unions belonging to the Schreier family have to be included. -/
def Joins (D H : ZFSet.{u}) : Prop :=
  ∀ a ∈ D, ∀ b ∈ D, a ∈ H → b ∈ H → a ∪ b ∈ D → a ∪ b ∈ H

/-- Test the new elements at a child beyond the bound. -/
def Petal (w T D R t b α n a : ZFSet.{u}) : Prop :=
  ∃ k ∈ w, n ∈ k ∧ ∃ v ∈ T, Edge w t k v ∧
    ∃ c ∈ D, b ⊆ c ∧ a ⊆ c ∧ (∀ i ∈ c, i ∈ a ↔ i ∉ b) ∧ ∃ β ∈ α, Mark R v c β

open PureDelta0 in
theorem petal_formula (w T D R t b α n a : ℕ) :
    PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      Petal (ρ w) (ρ T) (ρ D) (ρ R) (ρ t) (ρ b) (ρ α) (ρ n) (ρ a) :=
  bex w <| (mem (n + 1) 0).and <| bex (T + 1) <|
    (pureDelta0_isSnoc (w + 2) (t + 2) 1 0).and <| bex (D + 2) <|
      (subset (b + 3) 0).and <| (subset (a + 3) 0).and <|
        (ball 0 ((mem 0 (a + 4)).iff (mem 0 (b + 4)).not)).and
          (bex (α + 3) (tripleMem 2 1 0 (R + 4)))

variable (M : Model V θ N) (hT : IsLaverTree V T) (h : Blocks D)
    (hTN : T ∈ N) (hD : D ∈ N) (hR : R ∈ N) (hit : Hits N D H)
    (join : Joins D H) (hv : Valid ZFSet.omega T D U (aleph1In V) R)
    {P : ZFSet.{u} → Prop}
    (hp : ∀ t ∈ T, ∀ b ∈ D, b ∈ H → ZFSet.pair t b ∈ U → P t)
    (hj : ∀ t ∈ T, Often (fun k ↦ snoc t k ∈ T ∧ P (snoc t k)) → P t)

include M hT h hTN hD hR hit join hv hp hj in
private theorem descend (hα : α ∈ N ∩ aleph1In V) (ht : t ∈ T)
    (hb : b ∈ D) (hh : b ∈ H) (hr : Mark R t b α) : P t := by
  classical
  induction α using ZFSet.inductionOn generalizing t b with
  | _ α ih =>
    rcases hv t ht b hb α (ZFSet.mem_inter.mp hα).2 hr with hc | hs
    · exact hp t ht b hb hh hc
    apply hj _ ht
    intro n hn
    have hw := M.omega_mem hD
    have hnN := M.countable_subset hw isCountableIn_omega hn
    have hbN := M.countable_subset hD (h.countable (M.trans hD)) hb
    have htN := M.countable_subset hTN (isCountableIn_of_subset hT.1
      (finSeqs_mem_of_mem TransitiveModel.omega_mem) hT.2.1 isCountableIn_finSeqs_omega) ht
    have hαN := (ZFSet.mem_inter.mp hα).1
    let W := ZFSet.sep (Petal ZFSet.omega T D R t b α n) D
    have hwN : W ∈ N := M.sep hD (petal_formula 1 2 3 4 5 6 7 8 0)
      [ZFSet.omega, T, D, R, t, b, α, n] (by
        simp only [List.mem_cons, List.not_mem_nil, or_false]
        rintro _ (rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl) <;> assumption)
      (fun _ _ ↦ Iff.rfl)
    obtain ⟨a, ha, hh'⟩ := hit W hwN ZFSet.sep_subset (by
      intro m hm
      obtain ⟨k, hk, hl, v, hv', he, c, hc, hbc, hnew, hr'⟩ := hs _ (union_mem_omega hn hm)
      refine ⟨c \ b, ZFSet.mem_sep.mpr ⟨h.subset hc (fun _ hx ↦ (ZFSet.mem_sdiff.mp hx).1),
        k, hk, mem_of_subset_of_mem hn hk (fun _ hx ↦ ZFSet.mem_union.mpr (.inl hx)) hl,
        v, hv', he, c, hc, hbc, fun _ hx ↦ (ZFSet.mem_sdiff.mp hx).1,
        fun _ hx ↦ ZFSet.mem_sdiff.trans (and_iff_right hx), hr'⟩, fun i hi ↦ ?_⟩
      obtain ⟨hi, hi'⟩ := ZFSet.mem_sdiff.mp hi
      exact mem_of_subset_of_mem hm (((h c).mp hc).1 hi)
        (fun _ hx ↦ ZFSet.mem_union.mpr (.inr hx)) (hnew i hi hi'))
    obtain ⟨ha, k, hk, hnk, v, hv', he, c, hc, hbc, hac, hiff, β, hβ, hr'⟩ :=
      ZFSet.mem_sep.mp ha
    obtain rfl := (edge_iff (hT.2.1 ht)).mp he
    have heq : b ∪ a = c := ZFSet.ext fun i ↦ ZFSet.mem_union.trans
      ⟨fun h' ↦ h'.elim (fun hx ↦ hbc hx) (fun hx ↦ hac hx),
        fun hi ↦ or_iff_not_imp_left.mpr (hiff i hi).mpr⟩
    have hβ' := (elemSubmodel_inter_aleph1In_isOrdinal M.mem M.regular M.large
      M.elem).1.isTransitive _ hα hβ
    refine ⟨k, hk, hnk, hv', ih β hβ hβ' hv' hc ?_ hr'⟩
    rw [← heq]
    exact join b hb a ha hh hh' (heq.symm ▸ hc)

include M hT h hTN hD hR hit join hv hp hj in
/-- Meeting block tests in the submodel suffices to reach the stem. -/
theorem reaches (hs : IsLaverStem T s)
    (hl : ∀ m ∈ ZFSet.omega, Above D (aleph1In V) R s m) : P s := by
  have hsN := M.countable_subset hTN (isCountableIn_of_subset hT.1
    (finSeqs_mem_of_mem TransitiveModel.omega_mem) hT.2.1 isCountableIn_finSeqs_omega) hs.1
  have ho := elemSubmodel_aleph1In_mem M.mem M.regular M.large M.elem.2.2 ⟨D, hD⟩
  let W := ZFSet.sep (fun b ↦ ∃ α ∈ aleph1In V, Mark R s b α) D
  have hw : W ∈ N := M.sep hD (PureDelta0.bex 1 (PureDelta0.tripleMem 3 1 0 4))
    [aleph1In V, s, R] (by
      simp only [List.mem_cons, List.not_mem_nil, or_false]
      rintro _ (rfl | rfl | rfl) <;> assumption) (fun _ _ ↦ Iff.rfl)
  obtain ⟨b, hb, hh⟩ := hit W hw ZFSet.sep_subset fun m hm ↦ by
    obtain ⟨b, hb, hi, hr⟩ := hl m hm
    exact ⟨b, ZFSet.mem_sep.mpr ⟨hb, hr⟩, hi⟩
  obtain ⟨hb, hr⟩ := ZFSet.mem_sep.mp hb
  have hbN := M.countable_subset hD (h.countable (M.trans hD)) hb
  obtain ⟨α, hαN, hα, he⟩ := M.witness ho (P := Mark R s b) (PureDelta0.tripleMem 1 2 0 3)
    [s, b, R] (by
      simp only [List.mem_cons, List.not_mem_nil, or_false]
      rintro _ (rfl | rfl | rfl) <;> assumption) (fun _ _ ↦ Iff.rfl) hr
  exact descend M hT h hTN hD hR hit join hv hp hj
    (ZFSet.mem_inter.mpr ⟨hαN, hα⟩) hs.1 hb hh he

end TopologyByExample.Forcing.LaverBlocks
