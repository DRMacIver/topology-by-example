/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.TraceLimit.Choose
public import TopologyByExample.Forcing.Capture.Mixed.TracePlay.Solution
public import TopologyByExample.Forcing.Capture.Mixed.TraceStep.Successor

/-!
# Meeting all duties

An intermediate extension drawn from the earlier induction hypotheses
allows a move to every later listed cut. This gives a simultaneous
trace by the countable construction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureNoNew

open TransitiveModel PPointLimit TreePoset
open CaptureCuts CaptureThreads CaptureMixed

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P Q R : ForcingPoset V}
  {A B C D E F H K L N T X Y Z : ZFSet.{u}}
  {a b c d e f g i j k l m n p q r t u v w x y z α β γ δ η θ θ' ξ τ σ ζ π : ZFSet.{u}}
  {G G' J : Set ZFSet.{u}}

open NoNewReals (Tower)
open NoNewReals.Tower (seg mem_seg)

variable {Λ : Layout M}

open CaptureStages CaptureIteration

variable {O : ZFSet.{u}}

namespace Site

variable (s : Site Λ X)

/-- Comparing model conditions in the final order gives the same
comparison as at the supremum. -/
theorem reflect (hq : q ∈ s.U) (hp : p ∈ s.U) (hl : (Λ.order s.hg).Le q p) :
    s.ambient.Le q p := by
  have hc := between (Λ.old_live s.hg s.hσ s.le) (Λ.live s.hg) s.hσ s.hi s.le
  have h := (hc.le (s.bound hq) (s.bound hp)).mp hl
  rw [Λ.old_eq s.hg s.hσ s.le] at h
  exact h

/-- An extension to a later listed cut in the universe of the endpoint. -/
theorem pass (ha : a ∈ s.I) (hb : b ∈ s.I) (hab : a ∈ b)
    (hs : Seed (s.local_gen ha) s.K s.n s.i g)
    (hd : d ∈ (s.far hb).P) (hk : d ∈ Λ.view (s.local_gen hb) s.K)
    (hr : Ready (s.far ha) (s.far hb) g d) :
    ∃ f, Seed (s.local_gen hb) s.K s.n s.i f ∧ d ∈ f ∧
      Advances (s.far ha) (s.far hb) (s.board.rest a ha) (s.board.rest b hb) g f := by
  have h := (Λ.ord.mem (s.indices hb)).subset_of_mem hab
  have he : s.far ha = later (V := (Λ.world (s.local_gen hb)).carrier)
      (W := (Λ.world s.hg).carrier) (Λ.old (s.local_gen hb) (s.indices ha) h)
      ((Λ.cut (s.indices hb) s.hi (s.below hb)).extension s.G) :=
    old_before s.hg _ _ _ (s.below hb) _
  have he' : s.far hb = later (V := (Λ.world (s.local_gen hb)).carrier)
      (W := (Λ.world s.hg).carrier) (Λ.order (s.local_gen hb))
      ((Λ.cut (s.indices hb) s.hi (s.below hb)).extension s.G) :=
    Λ.old_eq s.hg _ _
  rw [he'] at hd
  rw [he, he'] at hr ⊢
  have eq := (Λ.cut (s.indices ha) (s.indices hb) h).part_part s.G
  have hs' := hs.change ((Λ.cut (s.indices ha) (s.indices hb) h).generic (s.local_gen hb)) eq
  obtain ⟨ht, hl, hT⟩ := s.prior b (s.earlier hb) (s.indices hb)
  obtain ⟨f, hf, hdf, had⟩ := s.data.pass (s.local_gen hb) ht hl hT s.hi (s.earlier hb)
    (s.member hb) (s.indices ha) h (s.member ha) hs' hd hk hr
  rw [eq] at had
  exact ⟨_, hf, hdf, had⟩

/-- Every duty can be met while preserving the uniform projection. -/
theorem moves : s.board.CanMove := by
  intro a ha g p hs j hj z hz
  obtain ⟨b, hb, hab, hjb⟩ := s.beyond ha hj
  obtain ⟨q, hq, hqz, hqp, d, hd, hk, hr, hd'⟩ := s.choose ha hb hab hs hz
  obtain ⟨f, hf, hdf, had⟩ := s.pass ha hb hab (s.seed ha hs) hd hk hr
  rw [s.same_shadow hb hq] at hd'
  rw [s.unchanged ha, s.unchanged hb] at had
  exact ⟨_, hb, _, _, s.start hb hf hq ⟨_, hdf, hd'⟩, hab, hjb, hqz,
    s.reflect hq hs.point hqp, had⟩

/-- Uniform extension to the endpoint. -/
theorem extend (ha : a ∈ s.I) (hs : Seed (s.local_gen ha) s.K s.n s.i g)
    (hp : p ∈ (Λ.order s.hg).P) (hk : p ∈ Λ.view s.hg s.K)
    (hr : Ready (s.far ha) (Λ.order s.hg) g p) :
    ∃ f, Extends (s.far ha) (Λ.order s.hg) (Λ.view s.hg s.K)
      (window (Λ.hor (s.indices ha)) (part (Λ.hor (s.indices ha)) s.G) s.n a s.i) g p f := by
  have hu : p ∈ s.U := ZFSet.mem_inter.mpr ⟨hp, hk⟩
  unfold Ready at hr
  rw [s.same_shadow ha hu] at hr
  obtain ⟨Q, D, hd⟩ := s.realizes
  obtain ⟨f, hf, he⟩ := Board.solve s.moves hd (s.start ha hs hu hr)
  have hc := between (Λ.old_live s.hg s.hσ s.le) (Λ.live s.hg) s.hσ s.hi s.le
  have hw : s.world.carrier ⊆ (Λ.world s.hg).carrier := (Λ.cut s.hσ s.hi s.le).extension s.G
  have hf' : Solution (Λ.old s.hg s.hσ s.le) s.U s.Z p f := by
    rw [Λ.old_eq s.hg s.hσ s.le]
    exact hf.later hw
  have htrace := hf'.trace hc rfl s.bound
    (fun _ hd hs hh ↦ (s.duties _).mpr ⟨_, hd, hs, hh, rfl⟩)
  refine ⟨_, hf'.mem, htrace, hf'.start, Projects.weaken ?_ ?_ hc⟩
  · rw [s.unchanged ha, Λ.old_eq s.hg s.hσ s.le]
    exact he
  exact between (Λ.old_live s.hg (s.indices ha) (s.below ha)) (Λ.old_live s.hg s.hσ s.le)
    (s.indices ha) s.hσ (s.inside ha)

end Site

end TopologyByExample.Forcing.CaptureNoNew
