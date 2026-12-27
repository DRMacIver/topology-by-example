/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Marks.Promise
public import TopologyByExample.Forcing.TreePoset.Poset

/-!
# Interpreting conditional promises

The density condition on a code says exactly that in every extension
it gives a collection of finite node sets which can be refined to any
higher level. We can consequently use the spreading and pruning lemmas
for ordinary promises in the pattern extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMarks

open TransitiveModel PPointLimit TreePoset CaptureEvents

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {P : ForcingPoset V}
  {A B C D E F H I J K L R S T U X Y Z : ZFSet.{u}}
  {a b c d e f g h i j k l m n p q r s t u v w x y z α β γ δ η θ ξ : ZFSet.{u}}
  {G : Set ZFSet.{u}}

/-- A generic containing a witness also sees refinements on any specified
higher level. -/
theorem Promise.refine (h : Promise P A Z) (hg : IsGeneric P G)
    (hs : ZFSet.pair α s ∈ eval (space V) Z G) (hb : β ∈ aleph1In V) (hle : α ⊆ β) :
    ∃ t ∈ fins V, ZFSet.pair β t ∈ eval (space V) Z G ∧ Above t s := by
  obtain ⟨p, hp, hp'⟩ := h.toCode.eval_iff.mp hs
  obtain ⟨_, ha, hs⟩ := h.parts hp'
  have hZ := h.mem
  have hF := fins_mem (V := V)
  have hs' := trans hF hs
  have hb' := trans (aleph1In_mem (M := V)) hb
  have hd : Definable1 V (fun q ↦ ∃ t ∈ fins V, Gives Z q β t ∧ Above t s) := by
    zfdef [def_gives hZ, def_above]
  obtain ⟨q, hq, ⟨t, ht, ht', hts⟩, -⟩ := hg.meets_definable_denseBelow hp hd
    (fun r hr hrp ↦ h.prune _ hr _ ha _ hs (h.down hrp hp') _ hb hle)
  exact ⟨t, ht, h.toCode.eval_iff.mpr ⟨_, hq, ht'⟩, hts⟩

variable {M : CTM.{u}} {P : ForcingPoset M.carrier}

/-- Reading a conditional promise in the generic extension gives an
ordinary promise. -/
theorem Promise.read (h : Promise P A Z) (hp : Sound P A) (hg : IsGeneric P G) :
    eval (space M.carrier) Z G ∈ proms (M.extend _ hg).carrier := by
  have hw := ccc_aleph1In_eq _ _ hp.ccc hg
  have hA := hp.survives _ hg
  have hval {α t} (he : ZFSet.pair α t ∈ eval (space M.carrier) Z G) :
      α ∈ aleph1In M.carrier ∧ t ∈ fins (M.extend _ hg).carrier ∧ Level t α := by
    obtain ⟨p, _, he⟩ := h.toCode.eval_iff.mp he
    exact ⟨(h.parts he).2.1, (h.within he).finite hA (h.parts he).2.2, h.height he⟩
  refine mem_proms.mpr ⟨eval_mem hg space_mem h.mem, ?_, fun α _ s _ hs ↦
    ⟨(hval hs).2.2, fun β hb hab ↦ ?_⟩⟩
  · intro z hz
    obtain ⟨α, -, s, -, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hz)
    rw [hw]
    exact ZFSet.pair_mem_prod.mpr ⟨(hval hz).1, (hval hz).2.1⟩
  obtain ⟨t, -, ht, hts⟩ := h.refine hg hs (hw ▸ hb) hab
  exact ⟨t, (hval ht).2.1, ht, hts⟩

/-- Conversely a code using the indicated roots is a conditional promise
if each reading is an ordinary promise. -/
theorem promise_of_read (hp : Sound P A) (he : Code P (space M.carrier) Z)
    (hs : s ∈ fins M.carrier) (hs' : Within A s)
    (hr : ∀ p ∈ P.P, ∀ α ∈ aleph1In M.carrier, ∀ t ∈ fins M.carrier, Gives Z p α t → Above t s)
    (h : ∀ G, ∀ hg : IsGeneric P G, eval (space M.carrier) Z G ∈ proms (M.extend _ hg).carrier) :
    Promise P A Z := by
  refine ⟨he, ⟨s, hs, hs', hr⟩, fun p hp' _ _ _ _ he' ↦ ?_,
    fun p hp' α ha t ht he' β hb hle ↦ ?_⟩
  · obtain ⟨G, hg, hpg⟩ := exists_generic M P hp'
    exact fun _ hc ↦ isPromise_level (h _ hg) (he.eval_iff.mpr ⟨_, hpg, he'⟩) hc
  obtain ⟨G, hg, hpg⟩ := exists_generic M P hp'
  have hZ := mem_proms.mp (h _ hg)
  have ht' := (he.eval_iff (G := G) (t := ZFSet.pair α t)).mpr ⟨_, hpg, he'⟩
  obtain ⟨ha', ht''⟩ := ZFSet.pair_mem_prod.mp (hZ.2.1 ht')
  obtain ⟨u, -, hu, hut⟩ := (hZ.2.2 _ ha' _ ht'' ht').2 _
    ((ccc_aleph1In_eq _ _ hp.ccc hg).symm ▸ hb) hle
  obtain ⟨q, hq, hqp, hq'⟩ := he.meet hg.toIsFilter hpg (he.eval_iff.mp hu)
  exact ⟨_, hg.subset hq, hqp, _, (ZFSet.pair_mem_prod.mp (he.parts hq').2).2, hq', hut⟩

end TopologyByExample.Forcing.CaptureMarks
