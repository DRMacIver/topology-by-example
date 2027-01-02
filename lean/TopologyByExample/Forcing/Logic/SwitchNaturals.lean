/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.SwitchChoice
public import TopologyByExample.Forcing.Logic.ChoiceProfiles

/-!
# Changing membership away from the natural numbers

Fixing the numbers pointwise preserves the least inductive set up to
the chosen labeling. It also preserves countable and dependent choice.
If subsets of that set are fixed pointwise as well, choice for sets of
reals is preserved. None of the proofs require external standardness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}

namespace Switch

variable (s : Switch M)

/-- A sufficient condition for preserving the natural numbers. -/
def FixedOn (w : M.Domain) : Prop := ∀ x, M.mem x w → s.turn x = x

variable {s} {w : M.Domain}

theorem FixedOn.zero (h : s.FixedOn w) {x} (hx : M.mem x w) :
    s.model.IsZero x ↔ M.IsZero x := by
  change (∀ y, ¬ M.mem y (s.turn x)) ↔ _
  rw [h x hx]
  rfl

theorem FixedOn.next (h : s.FixedOn w) {x y} (hx : M.mem x w) (hy : M.mem y w) :
    s.model.Next x y ↔ M.Next x y := by
  change (∀ z, M.mem z (s.turn y) ↔ z = x ∨ M.mem z (s.turn x)) ↔ _
  rw [h x hx, h y hy]
  rfl

theorem FixedOn.naturals [M.Has .extensionality] [M.Has .separation]
    (h : s.FixedOn w) (hw : M.Naturals w) : s.model.Naturals (s.turn w) := by
  constructor
  · constructor
    · obtain ⟨e, he, he'⟩ := hw.zero
      exact ⟨e, (s.mem_turn e w).mpr he, (h.zero he).mpr he'⟩
    · intro x hx
      have hx' := (s.mem_turn x w).mp hx
      obtain ⟨y, hy, hy'⟩ := hw.step x hx'
      exact ⟨y, (s.mem_turn y w).mpr hy, (h.next hx' hy).mpr hy'⟩
  · intro a ha x hx
    have hd := s.new_mem.right a
    have hi : ∀ y, M.mem y w → s.model.mem y a := by
      apply hw.induction hd
      · intro e he
        obtain ⟨_, he', he''⟩ := hw.zero
        exact ha.mem_zero ((h.zero (he''.unique he ▸ he')).mpr he)
      · intro y hy hm z hz
        exact ha.mem_next hm ((h.next hy (hw.toInductive.mem_next hy hz)).mpr hz)
    exact hi x ((s.mem_turn x w).mp hx)

theorem FixedOn.path_iff (h : s.FixedOn w) (a x : M.Domain)
    (R F : M.Domain → M.Domain → Prop) :
    s.model.Path (s.turn w) a R x F ↔ M.Path w (s.turn a) R x F := by
  have hf := s.function_iff (a := s.turn w) (F := F)
  rw [s.twice] at hf
  constructor
  · intro hp
    refine ⟨hf.mp hp.func, fun n hn => hp.target n ((s.mem_turn n w).mpr hn), ?_, ?_⟩
    · obtain ⟨e, he, hz, ht⟩ := hp.start
      have he' := (s.mem_turn _ _).mp he
      exact ⟨e, he', (h.zero he').mp hz, ht⟩
    · intro n hn
      obtain ⟨k, hk, hnk, ht⟩ := hp.step n ((s.mem_turn _ _).mpr hn)
      have hk' := (s.mem_turn _ _).mp hk
      exact ⟨k, hk', (h.next hn hk').mp hnk, ht⟩
  · intro hp
    refine ⟨hf.mpr hp.func, fun n hn => hp.target n ((s.mem_turn n w).mp hn), ?_, ?_⟩
    · obtain ⟨e, he, hz, ht⟩ := hp.start
      exact ⟨e, (s.mem_turn _ _).mpr he, (h.zero he).mpr hz, ht⟩
    · intro n hn
      have hn' := (s.mem_turn _ _).mp hn
      obtain ⟨k, hk, hnk, ht⟩ := hp.step n hn'
      exact ⟨k, (s.mem_turn _ _).mpr hk, (h.next hn' hk).mpr hnk, ht⟩

theorem FixedOn.paths_iff (h : s.FixedOn w) :
    s.model.Paths (s.turn w) ↔ M.Paths w := by
  unfold Paths
  apply Iff.trans _ (s.all_turn (P := fun a => ∀ R, M.RelDef R → M.Total a a R →
    ∀ x, M.mem x a → ∃ F, M.Path w a R x F))
  exact forall_congr' fun a => forall_congr' fun R =>
    imp_congr s.rel_iff (imp_congr Iff.rfl (forall_congr' fun x =>
      imp_congr Iff.rfl (exists_congr fun F => h.path_iff a x R F)))

variable [M.Has .extensionality] [M.Has .pairing] [M.Has .union] [M.Has .powerset]
  [M.Has .separation]

theorem FixedOn.dependent_iff (h : s.FixedOn w) (hw : M.Naturals w) :
    s.model.profile .dependentChoice ↔ M.profile .dependentChoice := by
  rw [(h.naturals hw).profile_paths, hw.profile_paths, h.paths_iff]

theorem FixedOn.countable_iff (h : s.FixedOn w) (hw : M.Naturals w) :
    s.model.profile .countableChoice ↔ M.profile .countableChoice := by
  rw [(h.naturals hw).profile_countable, hw.profile_countable]
  exact (forall_congr' fun a => (s.selectsOn_iff _ a).trans
    (by rw [s.twice])).trans (s.all_turn (P := M.SelectsOn w))

omit [M.Has .extensionality] [M.Has .pairing] [M.Has .union] [M.Has .powerset]
  [M.Has .separation] in
theorem real_iff (s : Switch M) (hr : ∀ r, M.Real w r → s.turn r = r) (x : M.Domain) :
    s.model.Real (s.turn w) x ↔ M.Real w x := by
  have he : s.model.Real (s.turn w) x ↔ M.Real w (s.turn x) :=
    forall_congr' fun n => imp_congr Iff.rfl (s.mem_turn n w)
  rw [he]
  constructor
  · intro hx
    have h := (hr _ hx).symm.trans (s.twice x)
    rw [h] at hx
    exact hx
  · intro hx
    rw [hr _ hx]
    exact hx

theorem FixedOn.realChoice_iff (h : s.FixedOn w) (hw : M.Naturals w)
    (hr : ∀ r, M.Real w r → s.turn r = r) :
    s.model.profile .realChoice ↔ M.profile .realChoice := by
  rw [(h.naturals hw).profile_real, hw.profile_real]
  apply Iff.trans _ (s.all_turn (P := fun a => (∀ x, M.mem x a → M.Real w x) → M.SelectsOn w a))
  refine forall_congr' fun a => imp_congr
    (forall_congr' fun x => imp_congr Iff.rfl (s.real_iff hr x)) ?_
  rw [s.selectsOn_iff, s.twice]

end Switch

end TopologyByExample.Forcing.MembershipModel
