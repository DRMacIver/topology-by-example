/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Locate.Ignoring

/-!
# Using a frozen Borel test at an arbitrary matching generic

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureLocate

open TransitiveModel

open CaptureEvents CaptureStart CapturePatterns CaptureTraces
open CaptureVertices (def_app app_mem graph countable_range)

variable {M N : CTM.{u}} {G H J : Set ZFSet.{u}}
  {X T A B D E F L Y Z S p q r x y z t u w a b c i j k n m s f g ξ η α β δ d e U : ZFSet.{u}}

open CaptureIteration CaptureIteration.Plan CaptureWide

section

variable {wide : Bool} {C : Plan M.carrier wide} {I : C.Iter f i} {K : C.Iter f j}

/-- A reading replaces supported truth with ordinary forcing. -/
theorem Reads.support (h : Reads I.poset (C.sys.tail I.mem) T E F y)
    (hy : y ∈ (C.sys.tail I.mem).P) (hs : IsFunction s) (hys : y ⊆ s)
    (hp : p ∈ I.poset.P) (ht : t ∈ T) :
    I.Supported s E p t ↔ CaptureEvents.Forces I.poset F p t := by
  constructor
  · rintro ⟨w, hw, hws, hf⟩
    obtain ⟨v, hv, hvw, hvy⟩ := (System.compat_iff hw hy).mpr
      fun _ _ _ a b ↦ hs.2 _ _ _ (hws a) (hys b)
    exact (h _ hv hvy _ hp _ ht).mp (hf.mono (prodPoset_le_iff.mpr ⟨.refl hp, hvw⟩))
  exact fun hf ↦ ⟨y, hy, hys, (h _ hy (.refl hy) _ hp _ ht).mpr hf⟩

/-- A reading determines all parameters in every matching prefix extension. -/
theorem Reads.seen (h : Reads I.poset (C.sys.tail I.mem) T E F y)
    (hy : y ∈ (C.sys.tail I.mem).P) (hs : IsFunction s) (hys : y ⊆ s)
    (hg : IsGeneric I.poset G) (hT : T ∈ M.carrier) (ht : t ∈ T)
    (hf : Code I.poset T F) :
    I.Seen s E G t ↔ Happens F G t := by
  constructor
  · rintro ⟨p, hp, he⟩
    exact ((h.support hy hs hys (hg.subset hp) ht).mp he).truth hf.mem (trans hT ht) hg hp
  rintro ⟨p, hp, ha⟩
  exact ⟨p, hp, (h.support hy hs hys (hg.subset hp) ht).mpr (hf.forces ha)⟩

/-- A reading controls matching witnesses for all smaller cuts. -/
theorem Reads.witness (h : Reads K.poset (C.sys.tail K.mem) T E F y)
    (hy : y ∈ (C.sys.tail K.mem).P) (hs : IsFunction s) (hys : y ⊆ s) (ht : t ∈ T) :
    K.Witness i G s E t ↔ ∃ p ∈ K.poset.P, restrict p i ∈ G ∧
      Matches i j s p C.indices ∧ CaptureEvents.Forces K.poset F p t := by
  refine exists_congr fun p ↦ and_congr_right fun hp ↦ and_congr_right fun _ ↦
    and_congr_right fun _ ↦ h.support hy hs hys hp ht

/-- A name read at one pattern may be replaced by the corresponding
cylinder for all matching witnesses at that pattern. -/
theorem Reads.replace (h : Reads K.poset (C.sys.tail K.mem) T E F y)
    (hy : y ∈ (C.sys.tail K.mem).P) (hs : IsFunction s) (hys : y ⊆ s) (ht : t ∈ T)
    (hf : Code K.poset T F) :
    K.Witness i G s E t ↔ K.Witness i G s (plain K.poset (C.sys.tail K.mem) T F) t :=
  (h.witness hy hs hys ht).trans
    ((plain_reads _ hf).witness hy hs hys ht).symm

end

variable {C : Plan M.carrier true} {I : C.Iter f i}

/-- Every Borel name at a safe cut has a local old reading. -/
theorem read_borel (h : Safe I) (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega)
    (he : Borel I.augmented X m E) (hh : IsGeneric (C.sys.tail I.mem) H) :
    ∃ y ∈ H, ∃ F, Borel I.poset X m F ∧
      Reads I.poset (C.sys.tail I.mem) (tuples M.carrier X m) E F y :=
  read_named hh (h.prepared.fixed hh) (h.stays hh) (cylinders_basis hx (trans omega_mem hm)) he

/-- Apply the local reading to the pattern at a given cut. -/
theorem read_pattern (h : Safe I) (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega)
    (he : Borel I.augmented X m E) (hs : C.Pattern i s) :
    ∃ y ∈ (C.sys.tail I.mem).P, y ⊆ s ∧ ∃ F, Borel I.poset X m F ∧
      Reads I.poset (C.sys.tail I.mem) (tuples M.carrier X m) E F y := by
  obtain ⟨y, ⟨hy, hys⟩, hh⟩ := read_borel h hx hm he (hs.generic rfl I.mem)
  exact ⟨y, hy, hys, hh⟩

/-- Seeing a Borel event gives a Borel test in every prefix extension,
even when that extension is not jointly generic with the pattern. -/
theorem seen_borel (h : Safe I) (hx : X ∈ M.carrier) (hm : m ∈ ZFSet.omega)
    (he : Borel I.augmented X m E) (hs : C.Pattern i s) (hg : IsGeneric I.poset G) :
    Test (M.extend _ hg).carrier X m (I.Seen s E G) := by
  obtain ⟨y, hy, hys, F, hf, hh⟩ := read_pattern h hx hm he hs
  have ht := tuples_mem _ hx _ (trans omega_mem hm)
  have hv : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  refine (hf.happens hx hm hg).of_iff fun t h ↦ ?_
  rw [tuples_ext hv hx hm] at h
  exact (hh.seen hy hs.fn hys hg ht h hf.toCode).symm

end TopologyByExample.Forcing.CaptureLocate
