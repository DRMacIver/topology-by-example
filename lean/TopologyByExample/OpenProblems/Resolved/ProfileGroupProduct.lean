/-
Copyright (c) 2026 Evgenii Pavlov, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.SetTheoreticFlagship
import TopologyByExample.OpenProblems.Resolved.ProfileChain
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# A product of sequentially compact Boolean groups under CH

Assign each free ultrafilter its own group and a sequence in that group
with no limit along the ultrafilter. The diagonal sequence in the product
then has no cluster point. This gives the negative consistency direction
of TBE-OP-0271.

The groups are unions of compact metrizable subgroups. At countable
stages extend the ambient cube by a block of characters retaining the
exclusion of the prescribed limit. Adjoin a new compact subgroup capturing
a subsequence of one prescribed sequence. CH supplies a schedule covering
all sequences of finite sums.

The assignment of a factor to each free ultrafilter, the schedule and the final
diagonal argument are adapted from the CH counterexample for spaces in
`Solutions.Escape`, written by Codex (OpenAI GPT-6) under the direction of
Evgenii Pavlov. This file was written by Codex (OpenAI's AI model) working under
the direction of David R. MacIver.
-/

noncomputable section

open Set Filter Topology Cardinal

namespace TopologyByExample.OpenProblems.Resolved.ProfileEscape

open SpecialAronszajn CountableStages

private theorem schedule (ch : Cardinal.continuum.{0} = ℵ₁) :
    ∃ x : Stage → ℕ → Word, (∀ i n, Valid (below i) (x i n)) ∧ Function.Surjective x := by
  classical
  have hb : #B = 𝔠 := by
    rw [mk_sum, lift_id, lift_id, mk_nat, stages, ← ch]
    exact add_eq_right aleph0_le_continuum aleph0_le_continuum
  have hd : #D = 𝔠 := by
    rw [mk_arrow, lift_id, lift_id, mk_nat, mk_fintype, ZMod.card]
    simp
  have hw : #Word = 𝔠 := by
    rw [mk_list_eq_mk, mk_prod, lift_id, lift_id, hb, hd, mul_eq_self aleph0_le_continuum]
  have he : #((ℕ → Word) × Stage) = #Stage := by
    simp only [mk_prod, mk_arrow, lift_id, mk_nat, hw, stages, ← ch,
      continuum_power_aleph0, mul_eq_self aleph0_le_continuum]
  obtain ⟨e⟩ := Cardinal.eq.mp he
  let x (i : Stage) := if ∀ n, Valid (below i) ((e.symm i).1 n) then
    (e.symm i).1 else fun _ ↦ []
  refine ⟨x, fun i n ↦ ?_, fun u ↦ ?_⟩
  · unfold x
    split
    · next h => exact h n
    simp [Valid]
  let C := ⋃ n, Prod.fst '' {a | a ∈ u n}
  have hc : C.Countable := countable_iUnion fun n ↦ ((u n).finite_toSet.image _).countable
  obtain ⟨b, hb⟩ := bounded (hc.preimage Sum.inr_injective)
  have large : ∃ m : Stage, b ≤ e (u, m) := by
    by_contra! h
    let r : Stage → Iio b := fun m ↦ ⟨e (u, m), h m⟩
    have hr : Function.Injective r := fun _ _ h ↦
      (Prod.mk.inj (e.injective (Subtype.mk.inj h))).2
    have hle := (mk_le_of_injective hr).trans
      (le_aleph0_iff_set_countable.mpr (countable_Iio b))
    rw [stages] at hle
    exact aleph0_lt_aleph_one.not_ge hle
  obtain ⟨m, hm⟩ := large
  refine ⟨e (u, m), ?_⟩
  have hv (n) : Valid (below (e (u, m))) (u n) := by
    intro a ha j he
    have hj : Sum.inr j ∈ C := mem_iUnion.mpr ⟨n, a, ha, he⟩
    exact (mem_Iio.mp (hb hj)).trans_le hm
  simp [x, hv]

private theorem compact {P : Row} (hp : ∀ b, Continuous (P b))
    (h : ∀ x : ℕ → Word, ∃ b, Hit x P b) : SeqCompactSpace (span P univ) := by
  classical
  apply isSeqCompact_univ_iff.mp
  intro x _
  choose u _ hu using fun n ↦ show ∃ w, Valid univ w ∧ val P w = (x n).val from
    (x n).property
  obtain ⟨b, hb⟩ := h u
  let S := {n | ∃ d, val P (u n) = P b d}
  have hi : S.Infinite := hb
  let f := Nat.nth (· ∈ S)
  have hfm : StrictMono f := Nat.nth_strictMono hi
  choose d hd using fun n ↦ show ∃ y, val P (u (f n)) = P b y from
    Nat.nth_mem_of_infinite hi n
  obtain ⟨y, g, hg, hy⟩ := SeqCompactSpace.tendsto_subseq d
  refine ⟨⟨P b y, mem_span _ (mem_univ _) _⟩, mem_univ _, f ∘ g, hfm.comp hg,
    tendsto_subtype_rng.mpr ?_⟩
  apply ((hp b).continuousAt.tendsto.comp hy).congr
  intro n
  exact (hd (g n)).symm.trans (hu _)

private abbrev Free := {p : Ultrafilter ℕ // (p : Filter ℕ) ≤ atTop}

private theorem factor (ch : Cardinal.continuum.{0} = ℵ₁) (p : Free) :
    ∃ (P : Row), SeqCompactSpace (span P univ) ∧
      ∀ y ∈ span P univ, ¬ Tendsto (term P) p.val (𝓝 y) := by
  obtain ⟨x, hx, hs⟩ := schedule ch
  obtain ⟨P, hp, ht⟩ := build p.val p.property x hx
  refine ⟨P, compact (fun b ↦ hp.cont b (mem_univ _)) ?_, ?_⟩
  · intro u
    obtain ⟨i, rfl⟩ := hs u
    exact ⟨_, ht i⟩
  obtain ⟨q, hq, hn⟩ := external hp.avoid
  intro y hy he
  exact hn ((tendsto_nhds_unique he hq) ▸ hy)

/-- Under CH a product of sequentially compact Hausdorff Boolean groups
can fail countable compactness. -/
public theorem op271 (ch : Cardinal.continuum.{0} = ℵ₁) :
    ¬ SetTheoreticFlagship.ScarboroughStoneTopologicalGroups := by
  choose P hp h using factor ch
  let G := fun p ↦ Multiplicative (span (P p) univ)
  intro hall
  have := hall Free G fun p ↦ ⟨inferInstance, inferInstance, hp p⟩
  let x : ℕ → ∀ p, G p := fun n p ↦ Multiplicative.ofAdd
    ⟨term (P p) n, mem_span _ (mem_univ _) _⟩
  obtain ⟨y, _, hy⟩ := CountablyCompactSpace.isCountablyCompact_univ.seq_clusterPt x (by simp)
  obtain ⟨q, hq, ht⟩ := mapClusterPt_iff_ultrafilter.mp hy
  let p : Free := ⟨q, hq⟩
  exact h p (y p).toAdd.val (y p).toAdd.property
    (tendsto_subtype_rng.mp (tendsto_pi_nhds.mp ht p))

assert_standard_axioms op271

end TopologyByExample.OpenProblems.Resolved.ProfileEscape
