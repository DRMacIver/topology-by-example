/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Pure.Tags
public import TopologyByExample.Forcing.Capture.Iteration.Locate.Projects
public import TopologyByExample.Forcing.Capture.Iteration.Basic.DenseBorel

/-!
# Borel projection through arbitrary successor orders

Over the prefix generic, first read the event on an ordinary
condition and then transport it to the last forcing. Pure truth
there is exactly the existence of a matching witness. It suffices
to show that this test is Borel at each guide.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureLocate

open TransitiveModel CaptureEvents CaptureTraces CapturePatterns
open CaptureIteration CaptureIteration.Plan CaptureWide

variable {M : CTM.{u}} {Q : ForcingPoset M.carrier}
  {X m : ZFSet.{u}} {R S : ZFSet.{u} → Prop}

/-- At a prescribed guide, the parameters admitting a recognized
condition which forces a Borel event form a Borel set. -/
def GuideProjects (Q : ForcingPoset M.carrier) (X m : ZFSet.{u})
    (R : ZFSet.{u} → Prop) : Prop :=
  ∀ E, Borel Q X m E → CaptureTraces.Test M.carrier X m fun t ↦
    ∃ p ∈ Q.P, R p ∧ CaptureEvents.Forces Q E p t

/-- The predicate is only tested on conditions. -/
theorem GuideProjects.of_iff (h : GuideProjects Q X m R)
    (hs : ∀ p ∈ Q.P, R p ↔ S p) : GuideProjects Q X m S :=
  fun _ he ↦ (h _ he).of_iff fun _ _ ↦ exists_congr fun _ ↦
    and_congr_right fun hp ↦ and_congr (hs _ hp) Iff.rfl

variable {C : Plan M.carrier true} {j f : ZFSet.{u}} {J : C.Iter f (insert j j)}

/-- Projecting through a row requires only projection within each
presentation of the last forcing, at each represented guide. -/
theorem Projects.of_guides (h : Safe J) (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega)
    (hp : ∀ G, ∀ hg : IsGeneric J.prev.poset G,
      ∃ Q : ForcingPoset (M.extend _ hg).carrier, ∃ π,
        DenseMap (J.quotient J.prev hg) Q π ∧ ∀ k ∈ C.indices, ∃ R,
          GuideTags J hg Q π k R ∧ GuideProjects Q X m R) :
    Projects J.prev J X m := by
  refine of_witness (sub_succ _) hx hm ?_
  intro E he G hg s hs
  have hv : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  obtain ⟨y, hy, hys, F, hf, hr⟩ := read_pattern h hx hm he
    (hs.tail J.prev.mem J.mem (sub_succ _))
  obtain ⟨k, hk, hsk⟩ := hs.value J.last_mem (ZFSet.mem_irrefl _)
  obtain ⟨Q, π, d, hq⟩ := hp _ hg
  obtain ⟨R, htags, htest⟩ := hq _ hk
  refine (htest _ (d.pull_borel (sub_succ _) hx hm hf)).of_iff fun t ht ↦ ?_
  rw [tuples_ext hv hx hm] at ht
  have hT := tuples_mem _ hx _ (trans omega_mem hm)
  exact (d.value_iff htags hs.fn hk hsk hT ht hf.toCode).trans
    (hr.witness hy hs.fn hys ht).symm

end TopologyByExample.Forcing.CaptureLocate
