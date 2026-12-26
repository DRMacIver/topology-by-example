/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Events.Global

/-!
# Induction on names of Borel tests

One may reason about arbitrary open codes by induction on the generators
of the target σ-algebra. The conclusion must respect forcing equivalence.
All the premises of an induction step are themselves names for tests.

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

/-- Being a name for a test over a ccc order is first-order. -/
theorem def_named (hc : HasCCC M.carrier P) (hb : Basis M.carrier T K) :
    Definable1 M.carrier (Named P T K) := by
  obtain ⟨B, h⟩ := family P hb
  have hB := h.mem
  have hp := P.one_mem
  have hd : Definable1 M.carrier fun E ↦ Code P T E ∧ ∃ F ∈ B, Same P T E F P.one := by
    zfdef [def_code P hb.domain, def_same P hb.domain]
  refine hd.of_iff fun _ _ ↦ ⟨?_, fun he ↦ ⟨he.toCode, he.represent hc hb h⟩⟩
  rintro ⟨he, F, hf, hh⟩
  refine ⟨he, fun G hg ↦ ?_⟩
  rw [(same_iff hb.domain he (h.code hb hf)).mp hh G hg]
  exact h.test hb hg hf

/-- Induction on names for members of the generated algebra. -/
theorem Named.induction {Q : ZFSet.{u} → Prop} (he : Named P T K E)
    (hc : HasCCC M.carrier P) (hb : Basis M.carrier T K)
    (base : ∀ A ∈ K, Q (ZFSet.prod P.P A))
    (restrict : ∀ D, Region P D → ∀ F, Named P T K F → Q F → Q (mask D T F))
    (compl : ∀ F, Named P T K F → Q F → Q (opposite P T F))
    (join : ∀ C ∈ M.carrier, IsCountableIn M.carrier C → (∀ F ∈ C, Named P T K F) →
      (∀ F ∈ C, Q F) → Q (ZFSet.sUnion C))
    (congr : ∀ F, Named P T K F → Same P T E F P.one → Q F → Q E) : Q E := by
  obtain ⟨B, h⟩ := family P hb
  obtain ⟨F, hf, hs⟩ := he.represent hc hb h
  apply congr F (h.named hb hf) hs
  exact h.induction hf base (fun D hd F hF ↦ restrict D hd F (h.named hb hF))
    (fun F hF ↦ compl F (h.named hb hF))
    (fun C hc hs hcnt ↦ join C hc hcnt fun _ hf ↦ h.named hb (hs hf))

/-- Every individual test has a name that is a test in all extensions. -/
theorem named_of_mem (hc : HasCCC M.carrier P) (hb : Basis M.carrier T K)
    (hg : IsGeneric P G) (ha : A ∈ generated (M.extend P hg).carrier T K) :
    ∃ E, Named P T K E ∧ eval T E G = A := by
  obtain ⟨B, h⟩ := family P hb
  obtain ⟨E, he, hh⟩ := h.represent hb hc hg ha
  exact ⟨_, h.named hb he, hh⟩

/-- An event with a Borel interpretation on the given finite power. -/
abbrev Borel (P : ForcingPoset M.carrier) (X m E : ZFSet.{u}) : Prop :=
  Named P (tuples M.carrier X m) (cylinders M.carrier X m) E

/-- Interpretation on the power in the new model. -/
theorem borel_iff (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega) :
    Borel P X m E ↔ Code P (tuples M.carrier X m) E ∧
      ∀ G, ∀ hg : IsGeneric P G,
        eval (tuples M.carrier X m) E G ∈ borel (M.extend P hg).carrier X m := by
  constructor
  · intro h
    refine ⟨h.toCode, fun _ hg ↦ ?_⟩
    have hs : M.carrier ⊆ (M.extend P hg).carrier := subset_genericExtension P hg.one_mem
    rw [borel, tuples_ext hs hx hm, cylinders_ext hs hx hm]
    exact h.test _ hg
  · rintro ⟨he, hh⟩
    refine ⟨he, fun G hg ↦ ?_⟩
    have hs : M.carrier ⊆ (M.extend P hg).carrier := subset_genericExtension P hg.one_mem
    have h := hh G hg
    rw [borel, tuples_ext hs hx hm, cylinders_ext hs hx hm] at h
    exact h

/-- Any Borel set on a finite power in an extension has a name which is
Borel on that power in every extension. -/
theorem borel_name (hc : HasCCC M.carrier P) (hg : IsGeneric P G)
    (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega) (ha : A ∈ borel (M.extend P hg).carrier X m) :
    ∃ E, Borel P X m E ∧ eval (tuples M.carrier X m) E G = A := by
  have hs : M.carrier ⊆ (M.extend P hg).carrier := subset_genericExtension P hg.one_mem
  rw [borel, tuples_ext hs hx hm, cylinders_ext hs hx hm] at ha
  exact named_of_mem hc (cylinders_basis hx (trans omega_mem hm)) hg ha

end TopologyByExample.Forcing.CaptureEvents
