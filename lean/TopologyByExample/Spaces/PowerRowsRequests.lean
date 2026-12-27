/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WideRows
import all TopologyByExample.Spaces.WideRows

/-!
# Row choices anticipating finite products

Strengthen the recursion in `WideLindelof`. For each countable family of tuples of
conditions, decide one coordinate with any earlier rows frozen in the other slots.
The family and the frozen slots vary, but each stage asks only countably much.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Cardinal

namespace TopologyByExample.PowerRows

open WideLindelof

/-- A simultaneous requirement on a finite tuple of rows. -/
abbrev Pattern (n : ℕ) := Fin n → Condition

/-- Keep the patterns that the supplied rows already realize in the designated slots. -/
def projection {n : ℕ} (Q : Set (Pattern n)) (k : Fin n)
    (S : Finset (Fin n)) (v : S → Row) : Set Condition :=
  (fun p ↦ p k) '' {p ∈ Q | ∀ j : S, Realizes (v j) (p j)}

/-- Every countable family is eventually available for decisions, even after fixing
any earlier rows in some of its slots. -/
def Prepared (m : Matrix) : Prop :=
  ∀ {n : ℕ} (Q : Set (Pattern n)), Q.Countable → ∃ b : I, ∀ i > b,
    ∀ (k : Fin n) (S : Finset (Fin n)) (v : S → Iio i),
      Decides (m.row i) (projection Q k S (fun j ↦ m.row (v j)))

private abbrev Job := Σ n : ℕ, {Q : Set (Pattern n) // Q.Countable}

private theorem jobs_le : #Job ≤ 𝔠 := by
  rw [Job, mk_sigma]
  refine (sum_le_mk_mul_iSup _).trans
    ((mul_le_mul' (mk_le_aleph0.trans aleph0_le_continuum) ?_).trans_eq continuum_mul_self)
  apply ciSup_le'
  intro n
  apply countable_sets
  rw [Pattern, mk_arrow, lift_id, lift_id]
  exact (power_le_power_right mk_conditions).trans
    ((power_le_power_left continuum_ne_zero mk_le_aleph0).trans_eq continuum_power_aleph0)

private abbrev Slots (i : I) (n : ℕ) :=
  Fin n × (Σ S : Finset (Fin n), S → Iio i)

private def ask {i : I} (old : Iio i → Row) (q : Job) (s : Slots i q.1) : Request :=
  ⟨projection q.2.val s.1 s.2.1 (fun j ↦ old (s.2.2 j)),
    by unfold projection; exact (q.2.property.mono (sep_subset _ _)).image _⟩

private theorem stage (i : I) (old : Iio i → Row) (p : Seed)
    (T : Set Request) (hT : T.Countable) (B : Set Job) (hB : B.Countable) :
    ∃ y, Realizes y p.val ∧ (∀ Q ∈ T, Decides y Q.val) ∧
      ∀ q ∈ B, ∀ s : Slots i q.1, Decides y (ask old q s).val := by
  classical
  let _ : Countable (Iio i) := (to_countable (Iio i)).to_subtype
  have hs (q : Job) : (range (ask old q)).Countable := countable_range _
  obtain ⟨y, hy, hd⟩ := decide_many p (hT.union (hB.biUnion fun q _ ↦ hs q))
  exact ⟨y, hy, fun Q hQ ↦ hd Q (Or.inl hQ), fun q hq s ↦
    hd _ (Or.inr (mem_iUnion₂.mpr ⟨q, hq, mem_range_self s⟩))⟩

/-- Under CH there is a wide matrix prepared for finite products. -/
theorem exists_prepared (ch : continuum.{0} = ℵ₁) : ∃ m : Matrix, Prepared m := by
  classical
  have he : 𝔠 = #I := ch.trans mk_index.symm
  obtain ⟨job⟩ := jobs_le.trans_eq he
  obtain ⟨req⟩ := (show #Request ≤ #I from (countable_sets mk_conditions).trans_eq he)
  obtain ⟨seed⟩ := (show #Seed ≤ #I from (mk_le_of_injective (Subtype.val_injective (p :=
    fun p : Condition ↦ ∃ y, Realizes y p))).trans (mk_conditions.trans_eq he))
  let _ : Nonempty Seed := ⟨⟨∅, fun _ ↦ false, by simp [Realizes]⟩⟩
  let s := invFun seed
  have hs : Surjective s := invFun_surjective seed.injective
  choose next hn hd hf using fun (i : I) (old : Iio i → Row) ↦
    stage i old (s i) _ ((to_countable (Iio i)).preimage req.injective)
      _ ((to_countable (Iio i)).preimage job.injective)
  let step := fun (i : I) (f : ∀ j : I, j < i → Row) ↦ next i fun j ↦ f j.val j.property
  let y : I → Row := wellFounded_lt.fix (C := fun _ : I ↦ Row) step
  have hy (i : I) : y i = next i (fun j ↦ y j.val) := wellFounded_lt.fix_eq step i
  refine ⟨⟨y, ?_, ?_⟩, ?_⟩
  · intro p
    obtain ⟨i, rfl⟩ := hs p
    exact ⟨i, hy i ▸ hn i (fun j ↦ y j.val)⟩
  · exact fun Q ↦ ⟨req Q, fun i hi ↦ hy i ▸ hd i (fun j ↦ y j.val) Q hi⟩
  intro n Q hQ
  let q : Job := ⟨n, Q, hQ⟩
  refine ⟨job q, fun i hi k S v ↦ ?_⟩
  change Decides (y i) (ask (fun j : Iio i ↦ y j.val) q ⟨k, S, v⟩).val
  rw [hy i]
  exact hf i (fun j ↦ y j.val) q hi _

end TopologyByExample.PowerRows
