/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.ResponseLists

/-!
# A second list cover for finite tables of answers

The first list cover bounds the set of questions to be asked.
For a fixed such bound the finite table of answers is itself a
measurable function, with values in a countable alphabet.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Origin

open CaptureVertices CaptureFrame

variable {c : Construction V} {Y L A D T P K q p F e i j k t : ZFSet.{u}}

variable {G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

variable {H : ZFSet.{u} → ZFSet.{u} → Prop} {y x U W M : ZFSet.{u}}

/-- The graph of the answer function restricted to a finite set of inputs. -/
def snapshot (S W : ZFSet.{u}) (H : ZFSet.{u} → ZFSet.{u} → Prop)
    (G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (t n y : ZFSet.{u}) : Prop :=
  y ∈ W ∧ ∀ x ∈ S, x ∈ y ↔ ∃ i ∈ ZFSet.omega, ∃ j ∈ ZFSet.omega,
    x = ZFSet.pair i j ∧ H n i ∧ G t i j

omit [TransitiveModel V] in
theorem agreement (a : Algebra S B) (h : Responses V S ZFSet.omega F K G)
    (hg : Request S B ZFSet.omega G) (ht : t ∈ S) (hi : i ∈ ZFSet.omega)
    (hj : j ∈ ZFSet.omega) : G t i j ↔ j = apply (apply F t) i := by
  refine ⟨fun h' ↦ (hg.total _ ht _ hi).unique ⟨a.nat hj, h'⟩
    ⟨a.nat (apply_mem_codomain (h.func ht) hi), h.reply ht hi⟩, ?_⟩
  rintro rfl
  exact h.reply ht hi

theorem table_request (f : Frame V S X B) (hs : Stored V S B)
    (hg : Request S B ZFSet.omega G) (h : Responses V S ZFSet.omega F K G)
    (hd : Contours V L D) (hH : Binary S B H)
    (he : ∀ n i, H (zfNat n) i ↔ i ∈ span D n) :
    Request S B (core f) (snapshot S (core f) H G) := by
  have a := f.alg
  have hw := Core.test f
  have hω := f.naturals
  refine ⟨by unfold snapshot; trace_def a [hH, hg.test], fun _ _ _ _ _ _ hh ↦ hh.1, ?_⟩
  intro t ht n hn
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  let R i := ZFSet.pair i (apply (apply F t) i)
  let U := R '' span D n
  have hu : U.Finite := (hd.finite _).image R
  have hs' : U ⊆ {x | x ∈ core f} := by
    rintro x ⟨i, hi, rfl⟩
    exact (Core.domain f).pair ((Core.domain f).nat (hd.nat hi))
      ((Core.domain f).nat (apply_mem_codomain (h.func ht) (hd.nat hi)))
  obtain ⟨y, _, hy⟩ := finite_mem (V := V) hu (fun _ hx ↦ trans (Core.internal f hs) (hs' hx))
  have hy' : y ∈ core f := (Core.domain f).finite (hu.subset fun _ hx ↦ (hy _).mp hx)
    fun _ hx ↦ hs' ((hy _).mp hx)
  have hv : snapshot S (core f) H G t (zfNat n) y := by
    refine ⟨hy', fun x _ ↦ ?_⟩
    rw [hy]
    constructor
    · rintro ⟨i, hi, rfl⟩
      have hi' := hd.nat hi
      exact ⟨i, hi', _, apply_mem_codomain (h.func ht) hi', rfl,
        (he _ _).mpr hi, h.reply ht hi'⟩
    rintro ⟨i, hi, j, hj, rfl, h', h''⟩
    rw [(agreement a h hg ht hi hj).mp h'']
    exact ⟨i, (he _ _).mp h', rfl⟩
  refine ⟨_, ⟨Core.sub f hy', hv⟩, fun y' hy' ↦ ZFSet.ext fun x ↦ ?_⟩
  refine ⟨fun hx ↦ ?_, fun hx ↦ ?_⟩
  · have hxs := a.trans hy'.1 hx
    exact (hv.2 _ hxs).mpr ((hy'.2.2 _ hxs).mp hx)
  have hxs := a.trans (Core.sub f hv.1) hx
  exact (hy'.2.2 _ hxs).mpr ((hv.2 _ hxs).mp hx)

/-- Tables from the second cover give the correct first answers on
all allowable inputs. -/
structure Summaries (V : Set ZFSet.{u}) (S W D F T U : ZFSet.{u}) : Prop where
  mem : T ∈ V
  lists : U ∈ V
  count : IsCountableIn V U
  slim : ∀ ⦃M⦄, M ∈ U → Slim V W Nat.succ M
  hits : ∀ ⦃t⦄, t ∈ S → ∃ M ∈ U, apply T t ⊆ M
  func : ∀ ⦃t⦄, t ∈ S → ZFSet.IsFunc ZFSet.omega W (apply T t)
  exact : ∀ ⦃t⦄, t ∈ S → ∀ n, ∀ i ∈ span D n, ∀ j ∈ ZFSet.omega,
    row (apply (apply T t) (zfNat n)) i j ↔ j = apply (apply F t) i

theorem summaries (b : Base V c.X S) (f : Frame V S c.X (tests V c.X S))
    (hs : Stored V S (tests V c.X S))
    (hg : Request S (tests V c.X S) ZFSet.omega G) (h : Responses V S ZFSet.omega F K G)
    (hd : Contours V L D) : ∃ T U, Summaries V S (core f) D F T U := by
  obtain ⟨H, hH, he⟩ := span_test f hs hd
  obtain ⟨T, U, hu⟩ := responses (c := c) b (Core.internal f hs) (Core.countable f hs)
    (table_request f hs hg h hd hH he)
  refine ⟨T, U, hu.mem, hu.lists, hu.count, hu.slim, hu.hits, hu.func, ?_⟩
  intro t ht n i hi j hj
  have hi' := hd.nat hi
  have a := f.alg
  have hh := (hu.reply ht (zfNat_mem_omega n)).2 _ (a.pair (a.nat hi') (a.nat hj))
  rw [← agreement a h hg ht hi' hj]
  refine hh.trans ⟨?_, fun h ↦ ⟨_, hi', _, hj, rfl, (he _ _).mpr hi, h⟩⟩
  rintro ⟨_, _, _, _, hp, _, hj⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
  exact hj

end Origin

end TopologyByExample.Forcing.CaptureSmall
