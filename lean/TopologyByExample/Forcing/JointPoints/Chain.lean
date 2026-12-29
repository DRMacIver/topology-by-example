/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointPoints.Run

/-!
# The two descending chains

Each side gives a chain of conditions. After some stage the entries added
on any active coordinate lie in a fixed set separated from the omitted
point. For each promise of each condition there is a positive subfamily
all of whose members contain every subsequent entry, from the time of the
original condition onwards.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Joint

open TransitiveModel TreePoset PPointLimit PartitionTight ProperIteration FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {I J K L g h s θ U : ZFSet.{u}} {H : Ideal V I J}
  {p r d : ℕ → ZFSet.{u}} {m n : ℕ}

/-- A descending chain with bounded ranges and positive residuals. -/
structure Chain (V : Set ZFSet.{u}) [TransitiveModel V] (I J : ZFSet.{u})
    (p : ℕ → ZFSet.{u}) : Prop where
  /-- The range of the chain is countable in the ground. -/
  range : ∃ A ∈ V, IsCountableIn V A ∧ ∀ x, x ∈ A ↔ ∃ n, x = p n
  /-- Every term is a condition. -/
  valid : ∀ n, Cond V I J (p n)
  /-- The chain is descending. -/
  below : ∀ {m n}, m ≤ n → Below (p n) (p m)
  /-- Each active coordinate is eventually bounded. -/
  point : ∀ m, ∀ i ∈ active (p m), ∃ n ≥ m, ∃ U ∈ basis V I, SmallAt V i U ∧
    ∀ l ≥ n, Hits (p (l + 1)) (p l) U
  /-- Every promise has a positive part respected from some stage onwards. -/
  promise : ∀ m, ∀ P ∈ keep (p m), ∃ n ≥ m, ∃ B ∈ promises V I J, B ⊆ residual (p n) (p m) P ∧
    ∀ U ∈ B, ∀ l ≥ n, Hits (p (l + 1)) (p l) U

namespace Run

variable (R : Run H K g h r d)
include R

theorem member (n : ℕ) : fst (r n) ∈ K := (unpack_state H (R.valid n)).1

theorem cond (n : ℕ) : Cond V I J (fst (r n)) := (unpack_state H (R.valid n)).2.1

theorem meet {D : ZFSet.{u}} (hk : D ∈ K) (hd : H.poset.IsDense D) :
    ∃ n, fst (r n) ∈ D := by
  obtain ⟨n, -, rfl⟩ := R.cofinal _ hk 0
  exact ⟨_, (R.step n).2.1 hd⟩

theorem le (hmn : m ≤ n) : H.poset.Le (fst (r n)) (fst (r m)) := by
  induction hmn with
  | refl => exact .refl (H.cond_iff.mpr (R.cond _))
  | step h ih => exact (R.step _).1.trans ih

theorem refines (hmn : m ≤ n) : Refines V I J (snd (r n)) (snd (r m)) := by
  induction hmn with
  | refl => exact .refl
  | step h ih => exact (R.step _).2.2.1.trans ih

theorem hits (S : Side V I J θ K L s)
    (hi : Inside V I J K s (snd (r (n + 1))) U) (l : ℕ) (hn : n ≤ l) :
    Hits (apply s (fst (r (l + 1)))) (apply s (fst (r l))) U := by
  have h := hi.mono (R.refines (Nat.succ_le_succ hn))
  unfold Hits
  rw [(S.project (R.cond _) (R.member (l + 1))).2.1,
    (S.project (R.cond _) (R.member l)).2.1]
  intro α hα hn
  rw [S.entry H (R.cond _) (R.member _) hα]
  exact h.mem ((R.step l).2.2.2.1 α hα hn)

theorem chain (S : Side V I J θ K L s)
    (hs : ∀ n, Secured V I J K s (apply s (d n)) (apply s (fst (r n))) (snd (r (n + 1)))) :
    Chain V I J (fun n ↦ apply s (fst (r n))) := by
  let p n := apply s (fst (r n))
  have hk (n) : p n ∈ L := S.image (R.member n)
  have hp (n) : Cond V I J (p n) := S.condition H (R.cond n) (R.member n)
  have hb {m n} (h : m ≤ n) : Below (p n) (p m) :=
    (H.le_iff.mp ((S.le_iff H (R.member n) (R.member m)).mpr (R.le h))).2.2
  have he (w) (hw : w ∈ L) (m) : ∃ n > m, Secured V I J K s w (p n) (snd (r (n + 1))) := by
    obtain ⟨v, hv, rfl⟩ := S.preimage hw
    obtain ⟨n, hn, rfl⟩ := R.cofinal _ hv m
    exact ⟨n, hn, hs n⟩
  refine ⟨?_, hp, fun h ↦ hb h, ?_, ?_⟩
  · obtain ⟨A, ha, hc, hA⟩ := R.range
    have hh := S.map_mem
    obtain ⟨f, hf, hff, hf'⟩ := exists_selector_of_definable ha S.right.1
      (P := fun x y ↦ y = apply s (fst x))
      (.eq' (.var 1) (.apply (.const hh) (defTerm_fst (.var 0)))) fun x hx ↦ by
        obtain ⟨n, rfl⟩ := (hA x).mp hx
        exact ⟨_, hk n, rfl⟩
    refine ⟨ran f, ran_mem hf, isCountableIn_ran ha hc hf hff, fun x ↦ (in_range hff).trans ?_⟩
    constructor
    · rintro ⟨z, hz, rfl⟩
      rw [hf' z hz]
      obtain ⟨n, rfl⟩ := (hA _).mp hz
      exact ⟨n, rfl⟩
    rintro ⟨n, rfl⟩
    have h := (hA _).mpr ⟨n, rfl⟩
    exact ⟨_, h, (hf' _ h).symm⟩
  · intro m i hi
    have h := (mem_ctbl H.mem).mp (hp m).coords
    have hik := S.target.countable_subset (components S.model₂ (hp m) (hk m)).1 h.2.2 hi
    obtain ⟨n, hn, hn'⟩ := he _ hik m
    obtain ⟨U, hu, hsu, hiu⟩ := hn'.1 (h.2.1 hi)
    exact ⟨n, hn.le, U, hu, hsu, R.hits S hiu⟩
  intro m P hP
  have hPk := S.target.promise (hp m) (hk m) hP
  obtain ⟨n, hn, hn'⟩ := he _ (S.target.pair (hk m) hPk) m
  have hr := hn'.2
  simp only [fst_pair, snd_pair] at hr
  obtain ⟨B, hb, hs, hu⟩ := hr ((hb hn.le).pro P hP)
  exact ⟨n, hn.le, B, hb, hs, fun _ h ↦ R.hits S (hu _ h)⟩

end Run

end TopologyByExample.Forcing.CompactPoints.Joint
