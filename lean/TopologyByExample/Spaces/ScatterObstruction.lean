/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ScatterRows

/-!
# Countable obstructions to enlarging a trace

For each basic interval missing part of a decided trace, record infinitely many
ranks and the countable sets of coordinates blocking an enlargement there.
The next condition incorporates all these coordinates. This replaces the use
of an elementary submodel in the informal argument.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

noncomputable section

open Set Filter Cardinal Ordinal
open scoped Topology

namespace TopologyByExample.Scatter

open TopologicalSpace

/-- A finite prescription putting the tested part of a basic interval in the input. -/
def Works (p : Cond) (i : Tag) (J : Set ℝ) (a : Rank) (D : Set Tag) : Prop :=
  ∃ s : Set (Tag × Cmd), s.Finite ∧
    (∀ z ∈ s, z.1 ∉ D ∧ z.1.stage < i.stage ∧ Valid z.1) ∧ s.InjOn Prod.fst ∧
    ∀ x, r x = a → p.E i.stage x → (∀ z ∈ s, read x z.1 = z.2) → h x ∈ J → x ∈ i.input

/-- Below the chosen rank the interval can be covered by prescriptions off the root,
apart from finitely many exceptional ranks. -/
def Covers (p : Cond) (i : Tag) (J : Set ℝ) (M : Set Tag) (δ : Rank) : Prop :=
  ∃ E : Set Rank, E.Finite ∧ ∀ a < δ, a ∉ E → Works p i J a M

private theorem obstruction {p : Cond} {ξ : Stage} {i : Tag} {P J : Set ℝ}
    (hp : p.Legal ξ) (hi : (i, P) ∈ p.root) (hl : i.stage < ξ) (ho : IsOpen J)
    (hn : ¬ J ⊆ P) :
    ∃ D : Set Tag, D.Countable ∧ ∀ᶠ δ in atTop, ∀ M : Set Tag,
      (∀ j ∈ D, Valid j → j.stage < ξ → j ∈ M) → ¬ Covers p i J M δ := by
  classical
  obtain ⟨_, hd, rfl⟩ := hp.root_iff hi hl
  let B : Set Rank := {a | ∃ D : Set Tag, D.Countable ∧ ¬ Works p i J a D}
  have hb : B.Infinite := by
    intro hf
    apply hn
    apply strengthen_rows p i.stage i.input J (hp.mono hl.le) ho _ hd
    obtain ⟨b, hb⟩ := rank_bound hf.countable
    filter_upwards [eventually_ge_atTop b] with a ha D hc
    change Works p i J a D
    by_contra he
    exact (hb a ⟨D, hc, he⟩).not_ge ha
  obtain ⟨S, hs, hc, hin⟩ := hb.exists_subset_countable_infinite
  choose D hD hbad using fun a : S ↦ (show ∃ D : Set Tag, D.Countable ∧ ¬ Works p i J a D
    from hs a.property)
  have := hc.to_subtype
  refine ⟨⋃ a, D a, countable_iUnion hD, ?_⟩
  obtain ⟨b, hb⟩ := rank_bound hc
  filter_upwards [eventually_ge_atTop b] with δ hδ M hm
  rintro ⟨E, hf, hw⟩
  obtain ⟨a, ha, he⟩ := not_subset.mp (show ¬ S ⊆ E from fun h ↦ hin (hf.subset h))
  obtain ⟨s, hsc, hgood, hu, hx⟩ := hw a ((hb a ha).trans_le hδ) he
  apply hbad ⟨a, ha⟩
  refine ⟨s, hsc, fun z hz ↦ ?_, hu, hx⟩
  obtain ⟨hout, ht, hv⟩ := hgood z hz
  exact ⟨fun h ↦ hout (hm z.1 (mem_iUnion.mpr ⟨⟨a, ha⟩, h⟩) hv (ht.trans hl)), ht, hv⟩

/-- One step adds the obstruction sets for every root entry and basis element. -/
private theorem step {ξ : Stage} {p : Cond} (hp : p.Legal ξ) :
    ∃ q : Cond, q.Extends p ∧ q.Legal ξ ∧ ∀ᶠ δ in atTop, ∀ M : Set Tag,
      (∀ i P, (i, P) ∈ q.root → i ∈ M) →
      ∀ i P, (i, P) ∈ p.root → i.stage < ξ →
      ∀ J ∈ countableBasis ℝ, Covers p i J M δ → J ⊆ P := by
  classical
  let B := ↥p.root × ↥(countableBasis ℝ)
  have := p.root_countable.to_subtype
  have H (b : B) : ∃ D : Set Tag, D.Countable ∧ ∀ᶠ δ in atTop, ∀ M : Set Tag,
      (∀ j ∈ D, Valid j → j.stage < ξ → j ∈ M) →
      b.1.val.1.stage < ξ → Covers p b.1.val.1 b.2.val M δ → b.2.val ⊆ b.1.val.2 := by
    by_cases h : b.1.val.1.stage < ξ ∧ ¬ b.2.val ⊆ b.1.val.2
    · obtain ⟨D, hc, he⟩ := obstruction hp b.1.property h.1
        (isOpen_of_mem_countableBasis b.2.property) h.2
      exact ⟨D, hc, he.mono fun _ ha M hm _ hw ↦ (ha M hm hw).elim⟩
    · exact ⟨∅, countable_empty, Eventually.of_forall fun _ _ _ hl _ ↦
        by_contra fun hn ↦ h ⟨hl, hn⟩⟩
  choose D hc he using H
  obtain ⟨q, hq, hlegal, hroot⟩ := hp.add_tags _ (countable_iUnion hc)
  refine ⟨q, hq, hlegal, ?_⟩
  filter_upwards [eventually_countable_forall.mpr he] with δ hδ M hm i P hi hl J hJ
  apply hδ (⟨(i, P), hi⟩, ⟨J, hJ⟩) M _ hl
  intro j hj hv ht
  obtain ⟨Q, hQ⟩ := hroot j (mem_iUnion.mpr ⟨_, hj⟩) hv ht
  exact hm j Q hQ

/-- All tags recorded during the construction. -/
def support (u : ℕ → Cond) : Set Tag := {i | ∃ n P, (i, P) ∈ (u n).root}

/-- A sequence closed under adding the obstructions for its own root entries. -/
theorem build_chain {ξ : Stage} {p : Cond} (hp : p.Legal ξ) :
    ∃ u : ℕ → Cond, u 0 = p ∧ (∀ n, (u n).Legal ξ) ∧
      (∀ n m, n ≤ m → (u m).Extends (u n)) ∧
      ∀ᶠ δ in atTop, ∀ n i P, (i, P) ∈ (u n).root → i.stage < ξ →
        ∀ J ∈ countableBasis ℝ, Covers (u n) i J (support u) δ → J ⊆ P := by
  let B := {q : Cond // q.Legal ξ}
  choose f he hl hf using fun q : B ↦ step q.property
  let v : ℕ → B := Nat.rec ⟨p, hp⟩ fun _ q ↦ ⟨f q, hl q⟩
  let u := fun n ↦ (v n).val
  refine ⟨u, rfl, fun n ↦ (v n).property, ?_, ?_⟩
  · intro n m hnm
    induction m, hnm using Nat.le_induction with
    | base => exact .refl _
    | succ m _ ih => exact (he (v m)).trans ih
  · apply eventually_countable_forall.mpr
    intro n
    exact (hf (v n)).mono fun _ hδ ↦ hδ (support u) fun _ P hi ↦ ⟨n + 1, P, hi⟩

end TopologyByExample.Scatter
