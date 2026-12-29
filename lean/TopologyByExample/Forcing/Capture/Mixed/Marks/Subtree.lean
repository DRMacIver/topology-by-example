/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Marks.Hull
public import TopologyByExample.Forcing.Capture.Mixed.Marks.Uniform
public import TopologyByExample.Forcing.Cardinals.AlephOneBounds

/-!
# Pruning a conditional subtree

Every member has the prescribed initial tuple below it. The set
of nodes on an intermediate level below any member belongs to the
same subtree. Pruning therefore gives a conditional promise, and
if the root is always removed we get a uniform bound on the height.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMarks

open TransitiveModel PPointLimit TreePoset CaptureEvents

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {P : ForcingPoset V}
  {A S T Z : ZFSet.{u}}
  {c d h p q s t u x y z α β γ η : ZFSet.{u}}
  {G : Set ZFSet.{u}}

/-- The requirements on the conditional obstruction, before pruning. -/
structure Subtree (P : ForcingPoset V) (A α s Z : ZFSet.{u}) : Prop
    extends Code P (space V) Z where
  height : α ∈ aleph1In V
  finite : s ∈ fins V
  labels : Within A s
  shape : ∀ ⦃p β t⦄, Gives Z p β t → α ⊆ β ∧ Level t β ∧ Above t s
  root : ∀ ⦃p β t⦄, Gives Z p β t → Gives Z p α s
  project : ∀ ⦃p β t⦄, Gives Z p β t → ∀ γ ∈ aleph1In V, α ⊆ γ → γ ⊆ β →
    Gives Z p γ (cut V t γ)

/-- All labels in the obstruction are target trees. -/
theorem Subtree.within (h : Subtree P A α s Z) (he : Gives Z p β t) : Within A t :=
  h.labels.above (mem_fins.mp (ZFSet.pair_mem_prod.mp (h.parts he).2).2).1 (h.shape he).2.2

variable {M : CTM.{u}} {P : ForcingPoset M.carrier}

/-- The pruned subtree is a conditional promise, even for trees that
cease to be Souslin after forcing with P. -/
theorem Subtree.promise (h : Subtree P A α s Z) (hp : HasCCC M.carrier P) :
    Promise P A (prune P Z) := by
  have he := prune_code h.toCode
  refine ⟨he, ⟨_, h.finite, h.labels,
    fun _ _ _ _ _ _ hh ↦ (h.shape ((gives_prune h.toCode).mp hh).1).2.2⟩,
    fun _ _ _ _ _ _ hh ↦ (h.shape ((gives_prune h.toCode).mp hh).1).2.1,
    fun p hp' β hβ t ht hpt γ hγ hβγ ↦ ?_⟩
  obtain ⟨G, hg, hpg⟩ := exists_generic M P hp'
  have hh : IsPromise M.carrier (hull M.carrier (eval (space M.carrier) Z G)) := by
    refine hull_isPromise (W := (M.extend _ hg).carrier) (subset_genericExtension _ hg.one_mem)
      (ccc_aleph1In_eq _ _ hp hg)
      (eval_mem hg space_mem h.mem) ?_ ?_
    · intro β t ht
      obtain ⟨p, -, ht⟩ := h.eval_iff.mp ht
      exact (h.shape ht).2.1
    intro β t γ u ht hu _ η hη hβη hηγ
    obtain ⟨p, -, ht⟩ := h.eval_iff.mp ht
    obtain ⟨q, hq, hu⟩ := h.eval_iff.mp hu
    exact h.eval_iff.mpr ⟨_, hq, h.project hu _ hη (fun _ hi ↦ hβη ((h.shape ht).1 hi)) hηγ⟩
  have eq {β t} : ZFSet.pair β t ∈ eval (space M.carrier) (prune P Z) G ↔
      ZFSet.pair β t ∈ hull M.carrier (eval (space M.carrier) Z G) :=
    (prune_iff h.toCode hg).trans mem_hull.symm
  obtain ⟨u, hu, hu', hut⟩ := (hh β hβ t ht (eq.mp (he.eval_iff.mpr ⟨_, hpg, hpt⟩))).2 _ hγ hβγ
  obtain ⟨q, hq, hqp, hq'⟩ := he.meet hg.toIsFilter hpg (he.eval_iff.mp (eq.mpr hu'))
  exact ⟨_, hg.subset hq, hqp, _, hu, hq', hut⟩

/-- If no pattern condition retains the root after pruning, the subtree
is bounded at a common level above the root. -/
theorem Subtree.bounded (h : Subtree P A α s Z) (hc : HasCCC M.carrier P)
    (hn : ∀ p ∈ P.P, ¬ Gives (prune P Z) p α s) :
    ∃ β ∈ aleph1In M.carrier, α ⊆ β ∧ ∀ p ∈ P.P, ∀ t ∈ fins M.carrier, ¬ Gives Z p β t := by
  have hf := fins_mem (V := M.carrier)
  have hd : Definable2 M.carrier fun p β ↦ ∃ t ∈ fins M.carrier, Gives Z p β t := by
    zfdef [def_gives h.mem]
  obtain ⟨β, hβ, hβ'⟩ := eventual_absence hc hd
    (fun _ _ hqp _ _ ⟨t, ht, he⟩ ↦ ⟨_, ht, h.down hqp he⟩) fun G hg ↦ by
      by_cases hs : ZFSet.pair α s ∈ eval (space M.carrier) Z G
      · have h' : ¬ ZFSet.pair α s ∈ eval (space M.carrier) (prune P Z) G := by
          intro he
          obtain ⟨p, hp, he⟩ := (prune_code h.toCode).eval_iff.mp he
          exact hn _ (hg.subset hp) he
        rw [prune_iff h.toCode hg, and_iff_right hs] at h'
        push Not at h'
        obtain ⟨γ, hγ, hαγ, hh⟩ := h'
        refine ⟨_, hγ, fun β _ hγβ p hp ho ↦ ?_⟩
        obtain ⟨t, _, he⟩ := ho
        have hr := h.project he _ hγ hαγ hγβ
        exact hh _ (ZFSet.pair_mem_prod.mp (h.parts hr).2).2
          (h.eval_iff.mpr ⟨_, hp, hr⟩) (h.shape hr).2.2
      exact ⟨_, h.height, fun _ _ _ _ hp ⟨_, _, he⟩ ↦ hs (h.eval_iff.mpr ⟨_, hp, h.root he⟩)⟩
  obtain ⟨γ, hγ, hαγ, hβγ⟩ := exists_aleph1In_upper h.height hβ
  exact ⟨_, hγ, hαγ, fun _ hp _ ht he ↦ hβ' _ hγ hβγ _ hp ⟨_, ht, he⟩⟩

end TopologyByExample.Forcing.CaptureMarks
