/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Pictures.Transfer
import TopologyByExample.Forcing.CohenSymmetry.Finite
import Mathlib.Data.Set.Finite.Lattice

/-!
# Ground packets of paths

A packet is a finite set of pairs of an inner name and an old binary
sequence. It represents a tuple in each possible realization. Every
finite set of nodes in inner trees has such a representation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMarks

open TransitiveModel PPointLimit TreePoset
open NoNewReals (Base Suits MeetsDense Agree names mem_names Ev EvR evR_iff pureDelta0_evR)

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {A B C D E F H I K L N Q R T U X Y Z : ZFSet.{u}}
  {a b c d e f g i j k l m n p q r s t u v w x y z α β γ δ η θ θ' ξ τ σ ζ π : ZFSet.{u}}
  {G G' J : Set ZFSet.{u}}

/-- The packets using names of the inner model. -/
def codes (P : ForcingPoset M.carrier) (K : ZFSet.{u}) := packets M.carrier (names P K)

/-- A packet using only names from the model also belongs to the larger code space. -/
theorem codes_sub (hn : names P K ∈ M.carrier) (hk : K ∈ M.carrier) :
    codes P K ⊆ packets M.carrier K := by
  intro B hb
  obtain ⟨hs, hf⟩ := (mem_finSubsetsIn_iff (prod_mem hn binPairs_mem)).mp hb
  refine (mem_finSubsetsIn_iff (prod_mem hk binPairs_mem)).mpr ⟨fun _ h ↦ ?_, hf⟩
  obtain ⟨_, hτ, _, hx, rfl⟩ := ZFSet.mem_prod.mp (hs h)
  exact ZFSet.pair_mem_prod.mpr ⟨(mem_names.mp hτ).1, hx⟩

namespace Scope

variable (S : Scope P C θ θ' K N g)

include S

/-- The inner-name packets belong to the outer model. -/
theorem codes_mem : codes P K ∈ N :=
  model_finSubsets_mem S.outer.model (model_prod_mem S.outer.model S.name_set S.outer.pairs)

/-- A packet consists of matching pairs of inner names and ground binary sequences. -/
theorem code_sub (hb : B ∈ codes P K) :
    B ⊆ ZFSet.prod (names P K) (binPairs M.carrier) :=
  ((mem_finSubsetsIn_iff (prod_mem (S.outer.model.trans S.name_set) binPairs_mem)).mp hb).1

/-- The bounded and semantic tests of packet evaluation coincide. -/
theorem eval_iff (he : Evaluates P K G e) (hb : B ∈ codes P K) :
    EvR e B s ↔ Ev G B s :=
  evR_iff he fun _ _ h ↦ (ZFSet.pair_mem_prod.mp (S.code_sub hb h)).1

/-- A packet gives a finite set in any realization. -/
theorem decode (hg : Suits P K N g G) (hb : B ∈ codes P K) :
    ∃ s, Ev G B s ∧ Set.Finite {x | x ∈ s} := by
  let R (c d : ZFSet.{u}) := ∃ τ x, c = ZFSet.pair τ x ∧ d = ZFSet.pair (val G τ) x
  let D : Set ZFSet.{u} := {d | ∃ c ∈ B, R c d}
  have hv := prod_mem (S.outer.model.trans S.name_set) (binPairs_mem (V := M.carrier))
  have hf : Set.Finite D := by
    have hf := ((mem_finSubsetsIn_iff hv).mp hb).2
    refine (Set.Finite.biUnion hf (t := fun c ↦ {d | R c d}) fun c _ ↦
      Set.Subsingleton.finite fun u hu v hv ↦ ?_).subset fun d hd ↦ ?_
    · obtain ⟨_, _, rfl, rfl⟩ := hu
      obtain ⟨_, _, h, rfl⟩ := hv
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
      rfl
    obtain ⟨c, hc, h⟩ := hd
    exact Set.mem_biUnion (show c ∈ {x | x ∈ B} from hc) h
  have hm : ∀ d ∈ D, d ∈ world hg := by
    rintro _ ⟨_, hc, _, _, rfl, rfl⟩
    obtain ⟨hn, hx⟩ := ZFSet.pair_mem_prod.mp (S.code_sub hb hc)
    exact pair_mem ((S.model hg).trans (value hg hn))
      ((S.quiet _ hg.generic).sub (trans binPairs_mem hx))
  obtain ⟨s, -, -, he⟩ := CohenSymmetry.realise_finite hf hm
  refine ⟨s, fun c ↦ ?_, hf.subset fun _ h ↦ (he _).mp h⟩
  rw [he]
  exact ⟨fun ⟨_, hc, τ, x, h, h'⟩ ↦ ⟨τ, x, h ▸ hc, h'⟩,
    fun ⟨τ, x, hx, h⟩ ↦ ⟨_, hx, τ, x, rfl, h⟩⟩

/-- Encode each node by a name for its label and its ground sequence. -/
theorem encode (hg : Suits P K N g G) (hs : s ∈ fins (world hg))
    (hk : ∀ T x, ZFSet.pair T x ∈ s → T ∈ genericSubmodel P K G) :
    ∃ B ∈ codes P K, Ev G B s := by
  let D := {d : ZFSet.{u} | d ∈ s}
  obtain ⟨hn, hf⟩ := mem_fins.mp hs
  have h (d : D) : ∃ τ ∈ names P K, ∃ x ∈ binPairs M.carrier, d.val = ZFSet.pair (val G τ) x := by
    obtain ⟨d, hd⟩ := d
    change d ∈ s at hd
    obtain ⟨T, ht, x, hx, rfl⟩ := mem_nodes.mp (hn hd)
    obtain ⟨τ, hτ, rfl⟩ := represented hg (hk _ _ hd)
    exact ⟨_, hτ, _, old_sequence (S.quiet _ hg.generic) ht hx, rfl⟩
  choose τ hτ x hx he using h
  let f (d : D) := ZFSet.pair (τ d) (x d)
  have hs' (d : D) : f d ∈ ZFSet.prod (names P K) (binPairs M.carrier) :=
    ZFSet.pair_mem_prod.mpr ⟨hτ d, hx d⟩
  have hv := prod_mem (S.outer.model.trans S.name_set) (binPairs_mem (V := M.carrier))
  have : Finite D := hf.to_subtype
  obtain ⟨B, -, -, hb⟩ := CohenSymmetry.realise_finite (Set.finite_range f) fun z hz ↦ by
    obtain ⟨d, rfl⟩ := hz
    exact trans hv (hs' d)
  refine ⟨B, (mem_finSubsetsIn_iff hv).mpr ⟨?_,
    (Set.finite_range f).subset fun _ h ↦ (hb _).mp h⟩, fun c ↦ ?_⟩
  · intro z hz
    obtain ⟨d, rfl⟩ := (hb z).mp hz
    exact hs' d
  refine ⟨fun hc ↦ ⟨_, _, (hb _).mpr ⟨⟨c, hc⟩, rfl⟩, he ⟨c, hc⟩⟩, ?_⟩
  rintro ⟨σ, y, h, rfl⟩
  obtain ⟨d, e⟩ := (hb _).mp h
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
  exact he d ▸ d.property

end Scope

end TopologyByExample.Forcing.CaptureMarks
