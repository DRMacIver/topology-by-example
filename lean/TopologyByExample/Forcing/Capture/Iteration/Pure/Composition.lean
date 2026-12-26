/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Pure.Fuse

/-!
# Composition of pure truth

The reverse implication uses fusion on the one segment above the
intermediate cut. It holds before any complementation result.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

namespace Plan

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide} {R : Requirement.{u}}
variable {i j k ℓ f p q r a b u w s t T E F Z d δ n m A X Y W L y z v c : ZFSet.{u}}

open CaptureEvents CapturePatterns

variable {G H : Set ZFSet.{u}}

/-- One segment with a given event at its end. -/
def Route.one (I : C.Iter f i) (J : C.Iter f j) (h : i ⊆ j) (hE : Code J.augmented T E) :
    C.Route f i j T where
  N := {∅}
  lo := fun _ ↦ i
  hi := fun _ ↦ j
  event := fun _ ↦ E
  index := singleton_mem (empty_mem _)
  count := isCountableIn_singleton (empty_mem _)
  lo_def := by have := I.mem; zfdef
  hi_def := by have := J.mem; zfdef
  event_def := by have := hE.mem; zfdef
  lo_mem := fun _ _ ↦ I.mem
  hi_mem := fun _ _ ↦ J.mem
  event_mem := fun _ _ ↦ hE.mem
  start := fun _ _ ↦ I
  stop := fun _ _ ↦ J
  lower := fun _ _ _ h ↦ h
  segment := fun _ _ ↦ h
  upper := fun _ _ _ h ↦ h
  apart := fun _ hn _ hm _ _ _ ↦ (ZFSet.mem_singleton.mp hn).trans (ZFSet.mem_singleton.mp hm).symm
  code := fun _ _ ↦ hE

/-- A condition supporting the projected event extends, without changing its prefix,
to a matching condition supporting the event itself. -/
theorem Mixing.realize {K₀ : C.Iter f j} (B : Mixing K₀) (I : C.Iter f i) (h : i ⊆ j)
    (hc : C.Sound f j)
    (hT : T ∈ M.carrier) (ht : t ∈ T) (hE : Code K₀.augmented T E)
    (hs : C.Pattern i s) (hp : p ∈ I.poset.P)
    (hf : I.Supported s (C.rho f i j T E) p t) :
    ∃ a ∈ K₀.poset.P, restrict a i = p ∧ Matches i j s a C.indices ∧ K₀.Supported s E a t := by
  obtain ⟨a, ha, he, hm, -, hw⟩ := B.fuse I h (Route.one I K₀ h hE) hc hT ht hs
    (empty_mem _) (ZFSet.empty_subset _) isCountableIn_empty hp
  refine ⟨a, ha, he, hm, (K₀.supported_iff ha (hs.tail I.mem K₀.mem h)
    hc (trans hT ht) hE).mpr ?_⟩
  intro K hK hak
  have hg := K₀.cut_mem_project I h hK hak
  rw [he] at hg
  obtain ⟨b, hb, hb'⟩ := hw K hK hak ∅ (ZFSet.mem_singleton.mpr rfl) ⟨p, hg, hf⟩
  exact ⟨b, hb.2, hb'⟩

/-- Matching truth over a fixed assignment composes at intermediate cuts. -/
theorem Mixing.witness_compose {K₀ : C.Iter f k} (B : Mixing K₀) (I : C.Iter f i) (J : C.Iter f j)
    (hij : i ⊆ j) (hjk : j ⊆ k) (hc : C.Sound f k)
    (hT : T ∈ M.carrier) (ht : t ∈ T) (hE : Code K₀.augmented T E) (hs : C.Pattern i s) :
    J.Witness i G s (C.rho f j k T E) t ↔ K₀.Witness i G s E t := by
  refine ⟨?_, I.witness_iterate J K₀ hij hjk hs.fn hT ht hE.mem⟩
  rintro ⟨p, hp, hg, hm, hf⟩
  obtain ⟨a, ha, he, hm', hf'⟩ := B.realize J hjk hc hT ht hE
    (hs.tail I.mem J.mem hij) hp hf
  exact ⟨a, ha, by rw [← restrict_twice hij, he]; exact hg,
    Matches.join (he.symm ▸ hm) hm', hf'⟩

/-- Decompose a product generic as a product of its two projections. -/
theorem split_generic {V : Set ZFSet.{u}} [TransitiveModel V] {P Q : ForcingPoset V}
    (h : IsGeneric (prodPoset P Q) G) :
    ∃ K H, IsGeneric P K ∧ IsGeneric Q H ∧ G = joint K H := by
  obtain ⟨hK, hH, he⟩ := prod_generic_split h
  refine ⟨_, _, hK, hH, Set.ext fun z ↦ ⟨fun hz ↦ ?_, ?_⟩⟩
  · obtain ⟨p, -, q, -, rfl⟩ := ZFSet.mem_prod.mp (h.subset hz)
    exact mem_joint.mpr ((he _ _).mp hz)
  rintro ⟨p, hp, q, hq, rfl⟩
  exact (he _ _).mpr ⟨hp, hq⟩

/-- The pure truth operations compose at intermediate cuts. -/
theorem Mixing.rho_compose {K₀ : C.Iter f k} (B : Mixing K₀) (I : C.Iter f i) (J : C.Iter f j)
    (hij : i ⊆ j) (hjk : j ⊆ k) (hc : C.Sound f k)
    (hT : T ∈ M.carrier) (ht : t ∈ T) (hE : Code K₀.augmented T E)
    (hG : IsGeneric I.augmented G) :
    Happens (C.rho f i j T (C.rho f j k T E)) G t ↔ Happens (C.rho f i k T E) G t := by
  obtain ⟨K, H, hK, hH, rfl⟩ := split_generic hG
  rw [I.happens_rho J hij hK hH ht, I.happens_rho K₀ (fun _ h ↦ hjk (hij h)) hK hH ht]
  exact B.witness_compose I J hij hjk hc hT ht hE (pattern_of_generic hH)

/-- Specialization to iterations of fans. -/
theorem Built.realize {C : Plan M.carrier} (B : C.Built R Z d f j)
    (I : C.Iter f i) (h : i ⊆ j)
    (hc : HasCCC M.carrier (C.sys.poset C.sys.coords))
    (hT : T ∈ M.carrier) (ht : t ∈ T) (hE : Code B.iter.augmented T E)
    (hs : C.Pattern i s) (hp : p ∈ I.poset.P)
    (hf : I.Supported s (C.rho f i j T E) p t) :
    ∃ a ∈ B.iter.poset.P, restrict a i = p ∧ Matches i j s a ∧ B.iter.Supported s E a t :=
  B.mixing.realize I h hc hT ht hE hs hp hf

/-- Specialization to iterations of fans. -/
theorem Built.witness_compose {C : Plan M.carrier} (B : C.Built R Z d f k)
    (I : C.Iter f i) (J : C.Iter f j)
    (hij : i ⊆ j) (hjk : j ⊆ k) (hc : HasCCC M.carrier (C.sys.poset C.sys.coords))
    (hT : T ∈ M.carrier) (ht : t ∈ T) (hE : Code B.iter.augmented T E) (hs : C.Pattern i s) :
    J.Witness i G s (C.rho f j k T E) t ↔ B.iter.Witness i G s E t :=
  B.mixing.witness_compose I J hij hjk hc hT ht hE hs

/-- Specialization to iterations of fans. -/
theorem Built.rho_compose {C : Plan M.carrier} (B : C.Built R Z d f k)
    (I : C.Iter f i) (J : C.Iter f j)
    (hij : i ⊆ j) (hjk : j ⊆ k) (hc : HasCCC M.carrier (C.sys.poset C.sys.coords))
    (hT : T ∈ M.carrier) (ht : t ∈ T) (hE : Code B.iter.augmented T E)
    (hG : IsGeneric I.augmented G) :
    Happens (C.rho f i j T (C.rho f j k T E)) G t ↔ Happens (C.rho f i k T E) G t :=
  B.mixing.rho_compose I J hij hjk hc hT ht hE hG

end Plan

end TopologyByExample.Forcing.CaptureIteration
