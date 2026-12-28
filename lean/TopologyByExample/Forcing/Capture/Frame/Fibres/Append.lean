/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Fibres.Joint
public import TopologyByExample.Forcing.Capture.Frame.Fibres.LastPair

/-!
# One-coordinate sections of a joint test

Fixing a prefix leaves a jointly Borel relation on a singleton tuple
and the parameters. Unboundedness of the last coordinate becomes the
ordinary notion of positivity on that one-dimensional power.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFrame

open TransitiveModel CaptureTraces CaptureVertices

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X m n t z : ZFSet.{u}}
  {R : ZFSet.{u} → ZFSet.{u} → Prop}

/-- Read the last entry as a one-coordinate block while fixing a prefix. -/
theorem BorelPair.append_last (h : BorelPair V X (more m) n R) (hx : X ∈ V)
    (hm : m ∈ ZFSet.omega) (ht : t ∈ tuples V X m) :
    BorelPair V X (zfNat 1) n (fun y z ↦ R (append m t (apply y (zfNat 0))) z) := by
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hm
  obtain ⟨s⟩ := exists_tupleSplit hx k 1
  intro a ha f g hf hg
  have hv := trans (omega_mem (M := V)) ha
  obtain ⟨c, hc, he⟩ := Substitution.const hx hm hv ht
  obtain ⟨p, hp, he'⟩ := s.lift hx hv hc hf
  refine (h _ ha _ _ hp hg).of_iff fun u hu ↦ ?_
  obtain ⟨h₁, h₂⟩ := he' _ hu
  have hv := apply_mem_codomain hp.func hu
  have hsame := s.initial _ hv
  rw [h₁, he _ hu] at hsame
  have hl := s.last hv
  rw [h₂] at hl
  dsimp only
  rw [append_eq ((mem_tuples hx hm).mp ht)
    ((mem_tuples hx (ZFSet.omega_succ hm)).mp hv) hsame hl.symm]

/-- Arbitrarily fresh choices of an entry give positivity on the singleton power. -/
theorem positive_last (hx : X ∈ V) (hm : m ∈ ZFSet.omega) (ht : t ∈ tuples V X m)
    (h : ∀ A ∈ cntSubsetsIn V X,
      ∃ u ∈ tuples V X (more m), Same m t u ∧ apply u m ∉ A ∧ R u z) :
    SectionPositive V X (zfNat 1)
      (fun z y ↦ R (append m t (apply y (zfNat 0))) z) z := by
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hm
  obtain ⟨s⟩ := exists_tupleSplit hx k 1
  intro D hd hs hc
  obtain ⟨u, hu, hsame, hlast, hR⟩ := h _ ((mem_cntSubsetsIn hx).mpr ⟨hd, hs, hc⟩)
  have hy := apply_mem_codomain s.right.func hu
  refine ⟨_, hy, ?_, ?_, ZFSet.mem_sep.mpr ⟨hy, ?_⟩⟩
  · intro i hi j hj _
    obtain ⟨i, rfl⟩ := index_cases hi
    obtain ⟨j, rfl⟩ := index_cases hj
    rw [Subsingleton.elim i j]
  · intro i hi
    obtain ⟨i, rfl⟩ := index_cases hi
    rw [Subsingleton.elim i (Fin.last 0)]
    exact fun he ↦ hlast (s.last hu ▸ he)
  dsimp only
  rw [append_eq ((mem_tuples hx hm).mp ht) ((mem_tuples hx (ZFSet.omega_succ hm)).mp hu)
    hsame (s.last hu).symm]
  exact hR

end TopologyByExample.Forcing.CaptureFrame
