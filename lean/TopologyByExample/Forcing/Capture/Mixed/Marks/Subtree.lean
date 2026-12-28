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

/-- The nodes below a finite tuple from the common trees do not
change between the two models. -/
theorem cut_subset (ha : A ⊆ trees W) (h : Within A t) : cut V t α ⊆ cut W t α := by
  intro c hc
  obtain ⟨hc, hl, d, hd, hcd⟩ := mem_cut.mp hc
  refine mem_cut.mpr ⟨?_, hl, _, hd, hcd⟩
  obtain ⟨T, -, x, hx, rfl⟩ := mem_nodes.mp hc
  obtain ⟨S, hs, y, -, rfl⟩ := h _ hd
  obtain rfl := (nodeLe_pair.mp hcd).1
  exact pair_mem_nodes.mpr ⟨ha hs, hx⟩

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

/-- The pruned subtree is a conditional promise. -/
theorem Subtree.promise (h : Subtree P A α s Z) (hp : Sound P A) :
    Promise P A (prune P Z) := by
  refine promise_of_read hp (prune_code h.toCode) h.finite h.labels
    (fun _ _ _ _ _ _ he ↦ (h.shape ((gives_prune h.toCode).mp he).1).2.2) fun G hg ↦ ?_
  have hs : eval (space M.carrier) Z G ⊆ space (M.extend _ hg).carrier := by
    intro z hz
    obtain ⟨β, hβ, t, ht, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hz)
    obtain ⟨q, -, he⟩ := h.eval_iff.mp hz
    unfold space
    rw [ccc_aleph1In_eq _ _ hp.ccc hg]
    exact ZFSet.pair_mem_prod.mpr ⟨hβ, (h.within he).finite (hp.survives _ hg) ht⟩
  rw [prune_eval h.toCode hp.ccc hg hs]
  refine hull_mem_proms (eval_mem hg space_mem h.mem) hs ?_ ?_
  · intro β t ht
    obtain ⟨p, -, he⟩ := h.eval_iff.mp ht
    exact (h.shape he).2.1
  intro β t γ u ht hu _ η hη hβη hηγ
  obtain ⟨p, -, ht⟩ := h.eval_iff.mp ht
  obtain ⟨q, hq, hu⟩ := h.eval_iff.mp hu
  have hw := h.within hu
  have he : cut (M.extend _ hg).carrier u η = cut M.carrier u η :=
    ZFSet.ext fun _ ↦ ⟨fun hc ↦ cut_subset hp.trees hw hc,
      fun hc ↦ cut_subset (hp.survives _ hg) hw hc⟩
  rw [he]
  rw [ccc_aleph1In_eq _ _ hp.ccc hg] at hη
  exact h.eval_iff.mpr ⟨_, hq, h.project hu _ hη (fun _ hi ↦ hβη ((h.shape ht).1 hi)) hηγ⟩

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
