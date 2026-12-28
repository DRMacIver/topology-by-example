/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Projection.Operator
public import TopologyByExample.Forcing.Capture.Iteration.Pure.Rules
public import TopologyByExample.Forcing.Capture.Iteration.Pure.Complement

/-!
# Boolean operations on projected events

An event on the ordinary iteration ignores the remaining assignment.
Split the upper generic before applying the ordinary Boolean identities.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureProjection

open TransitiveModel CaptureEvents CaptureIteration CaptureIteration.Plan CaptureLocate

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide} {G : Set ZFSet.{u}}
  {i δ f T t A D E F : ZFSet.{u}} {I : C.Iter f i} {K : C.Iter f δ}

/-- Project an ordinary code. -/
theorem projected_code (I : C.Iter f i) (K : C.Iter f δ) (ht : T ∈ M.carrier)
    (he : E ∈ M.carrier) : Code I.augmented T (projected K i T E) :=
  I.rho_code K ht (plain_mem K.poset (C.sys.tail K.mem) ht _ he)

/-- Equivalent ordinary events have equivalent projections. -/
theorem projected_iff (hi : i ⊆ δ) (hg : IsGeneric I.augmented G) (hT : T ∈ M.carrier)
    (ht : t ∈ T) (he : Code K.poset T E) (hf : Code K.poset T F)
    (h : ∀ L, IsGeneric K.poset L → (Happens E L t ↔ Happens F L t)) :
    Happens (projected K i T E) G t ↔ Happens (projected K i T F) G t := by
  refine I.rho_iff K hi hg hT ht (plain_code _ hT he) hT ht (plain_code _ hT hf) ?_
  intro J hj
  obtain ⟨_, _, hl, hh, rfl⟩ := Product.exists_eq_joint hj
  rw [happens_plain he hh, happens_plain hf hh]
  exact h _ hl

/-- Projecting a ground set leaves the set unchanged. -/
theorem projected_const (hi : i ⊆ δ) (hg : IsGeneric I.augmented G) (hT : T ∈ M.carrier)
    (ht : t ∈ T) (ha : A ∈ M.carrier) (hs : A ⊆ T) :
    Happens (projected K i T (ZFSet.prod K.poset.P A)) G t ↔ t ∈ A := by
  have he := const_code K.poset ha hs
  refine Iff.trans ?_ (I.rho_const K hg ht)
  refine I.rho_iff K hi hg hT ht (plain_code _ hT he) hT ht
    (const_code K.augmented ha hs) ?_
  intro J hj
  rw [happens_const hj.toIsFilter]
  obtain ⟨_, _, hl, hh, rfl⟩ := Product.exists_eq_joint hj
  rw [happens_plain he hh, happens_const hl.toIsFilter]

/-- Project a restriction by a region of the ordinary iteration. -/
theorem projected_mask (hi : i ⊆ δ) (hg : IsGeneric I.augmented G) (hT : T ∈ M.carrier)
    (ht : t ∈ T) (hd : Region K.poset D) (he : Code K.poset T E) :
    Happens (projected K i T (mask D T E)) G t ↔
      Happens (projected K i {∅} (ZFSet.prod D {∅})) G ∅ ∧ Happens (projected K i T E) G t := by
  have hs := singleton_mem (empty_mem M.carrier)
  have h₀ : (∅ : ZFSet.{u}) ∈ ({∅} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
  have hr := region_code hs hd
  have hm := mask_code hT hd he
  refine I.rho_and K hi hg hs h₀ (plain_code _ hs hr) hT ht (plain_code _ hT he)
    hT ht (plain_code _ hT hm) ?_
  intro J hj
  obtain ⟨_, _, hl, hh, rfl⟩ := Product.exists_eq_joint hj
  rw [happens_plain hm hh, happens_plain hr hh, happens_plain he hh,
    happens_mask hl.toIsFilter hd he]
  exact and_congr_left' (exists_congr fun _ ↦ and_congr_right fun _ ↦
    ⟨fun h ↦ ZFSet.pair_mem_prod.mpr ⟨h, h₀⟩, fun h ↦ (ZFSet.pair_mem_prod.mp h).1⟩)

/-- Pure decision gives the projection of the complement. -/
theorem projected_opposite (ha : Answers I K) (hi : i ⊆ δ) (hg : IsGeneric I.augmented G)
    (hT : T ∈ M.carrier) (ht : t ∈ T) (he : Code K.poset T E) :
    Happens (projected K i T (opposite K.poset T E)) G t ↔
      ¬ Happens (projected K i T E) G t := by
  have hp := plain_code (C.sys.tail K.mem) hT he
  have hn := opposite_code K.poset hT he.mem
  refine Iff.trans ?_ (ha.rho_opposite hi hT ht hp hg)
  refine I.rho_iff K hi hg hT ht (plain_code _ hT hn) hT ht
    (opposite_code K.augmented hT hp.mem) ?_
  intro J hj
  rw [happens_opposite hT hp hj ht]
  obtain ⟨_, _, hl, hh, rfl⟩ := Product.exists_eq_joint hj
  rw [happens_plain hn hh, happens_plain he hh, happens_opposite hT he hl ht]

end TopologyByExample.Forcing.CaptureProjection
