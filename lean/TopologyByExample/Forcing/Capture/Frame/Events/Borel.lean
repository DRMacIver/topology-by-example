/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Events.Induction

/-!
# Operations on Borel names

These rules can be applied with a test name represented by any open
code. In particular, a countable union is represented by a literal union
and a Boolean difference by intersecting with the open complement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureEvents

open TransitiveModel CaptureVertices CaptureTraces

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {I X T A B C D E F H K x y z p q r t m α β : ZFSet.{u}}
variable {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}

/-- Intersections of open codes are open. -/
theorem Code.inter {Q : ForcingPoset V} (he : Code Q T E) (hf : Code Q T F) :
    Code Q T (E ∩ F) :=
  ⟨inter_mem he.mem hf.mem, fun _ h ↦ he.sub (ZFSet.mem_inter.mp h).1, fun _ _ _ h ha ↦
    ZFSet.mem_inter.mpr ⟨he.down h (ZFSet.mem_inter.mp ha).1,
      hf.down h (ZFSet.mem_inter.mp ha).2⟩⟩

/-- Interpretation of a binary intersection. -/
theorem happens_inter {Q : ForcingPoset V} (he : Code Q T E) (hf : Code Q T F)
    (hg : IsFilter Q G) : Happens (E ∩ F) G t ↔ Happens E G t ∧ Happens F G t := by
  constructor
  · rintro ⟨p, hp, h⟩
    exact ⟨⟨_, hp, (ZFSet.mem_inter.mp h).1⟩, _, hp, (ZFSet.mem_inter.mp h).2⟩
  · rintro ⟨⟨p, hp, ha⟩, hh⟩
    obtain ⟨q, hq, hqp, h⟩ := hf.meet hg hp hh
    exact ⟨_, hq, ZFSet.mem_inter.mpr ⟨he.down hqp ha, h⟩⟩

/-- Interpretation of a binary union. -/
theorem happens_or : Happens (E ∪ F) G t ↔ Happens E G t ∨ Happens F G t := by
  rw [← ZFSet.sUnion_pair, happens_union]
  simp [or_and_right, exists_or]

namespace Borel

/-- Read a Borel code as a Borel predicate. -/
theorem happens (he : Borel P X m E) (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega)
    (hg : IsGeneric P G) :
    Test (M.extend P hg).carrier X m (Happens E G) := by
  have hs : M.carrier ⊆ (M.extend P hg).carrier := subset_genericExtension _ hg.one_mem
  unfold Test
  rw [tuples_ext hs hx hm]
  exact ((borel_iff hx hm).mp he).2 _ hg

/-- Prove that a code is Borel by working in each extension. -/
theorem of_happens (he : Code P (tuples M.carrier X m) E)
    (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega)
    (h : ∀ G, ∀ hg : IsGeneric P G, Test (M.extend P hg).carrier X m (Happens E G)) :
    Borel P X m E := by
  refine (borel_iff hx hm).mpr ⟨he, fun G hg ↦ ?_⟩
  have hs : M.carrier ⊆ (M.extend P hg).carrier := subset_genericExtension _ hg.one_mem
  have h' := h G hg
  rw [Test, tuples_ext hs hx hm] at h'
  exact h'

/-- Borel names are closed under countable unions of codes. -/
theorem union (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega) (hc : C ∈ M.carrier)
    (hcnt : IsCountableIn M.carrier C) (he : ∀ E ∈ C, Borel P X m E) :
    Borel P X m (ZFSet.sUnion C) := by
  refine of_happens (Code.union hc (fun _ h ↦ (he _ h).toCode)) hx hm fun G hg ↦ ?_
  have hs : M.carrier ⊆ (M.extend P hg).carrier := subset_genericExtension _ hg.one_mem
  have hv : genericSet P G ∈ (M.extend P hg).carrier :=
    genericSet_mem_genericExtension P hg.toIsFilter
  have hd : Definable2 (M.extend P hg).carrier fun E t ↦ Happens E G t := by
    have h : Definable2 (M.extend P hg).carrier fun E t ↦ ∃ p ∈ genericSet P G, At E p t := by
      zfdef [def_at]
    exact h.of_iff fun _ _ ↦ by simp only [Happens, mem_genericSet hg.subset]
  obtain ⟨e, he', hi⟩ := hcnt
  exact (Test.ex (hs hx) (trans omega_mem hm) (hs hc) ⟨_, hs he', hi⟩ hd
    fun _ h ↦ (he _ h).happens hx hm hg).of_iff fun _ _ ↦ happens_union.symm

/-- Binary unions. -/
theorem or (he : Borel P X m E) (hf : Borel P X m F) (hx : X ∈ M.carrier)
    (hm : m ∈ ZFSet.omega) : Borel P X m (E ∪ F) := by
  rw [← ZFSet.sUnion_pair]
  refine union hx hm (upair_mem he.mem hf.mem) (isCountableIn_upair he.mem hf.mem) ?_
  intro A ha
  rcases ZFSet.mem_pair.mp ha with rfl | rfl <;> assumption

/-- Boolean differences. -/
theorem diff (he : Borel P X m E) (hf : Borel P X m F) (hx : X ∈ M.carrier)
    (hm : m ∈ ZFSet.omega) :
    Borel P X m (E ∩ opposite P (tuples M.carrier X m) F) := by
  have ht := tuples_mem _ hx _ (trans omega_mem hm)
  have hc := opposite_code P ht hf.mem
  refine of_happens (he.toCode.inter hc) hx hm fun G hg ↦ ?_
  have hs : M.carrier ⊆ (M.extend P hg).carrier := subset_genericExtension _ hg.one_mem
  have hv := trans (omega_mem (M := (M.extend P hg).carrier)) hm
  refine ((he.happens hx hm hg).and ((hf.happens hx hm hg).not (hs hx) hv) (hs hx) hv).of_iff
    fun t hu ↦ ?_
  rw [tuples_ext hs hx hm] at hu
  rw [happens_inter he.toCode hc hg.toIsFilter, happens_opposite ht hf.toCode hg hu]

end Borel

end TopologyByExample.Forcing.CaptureEvents
