/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartLoops.Increments
public import TopologyByExample.Theorems.PathDevelopmentTrans
import all TopologyByExample.Theorems.FundamentalGroupLifts
import Mathlib.Tactic.Group

/-!
# Group-valued transport along paths

Matching increments determine a homotopy-invariant transport. Its
restriction to loops induces a homomorphism of fundamental groups.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartLoops

open FreeCharts
open scoped unitInterval

/-- Path transport, with the last factor traversed written on the left. -/
structure Transport (X G : Type) [TopologicalSpace X] [Group G] where
  /-- Value of a path. -/
  run : ∀ {x y : X}, Path x y → G
  /-- Concatenation acts by multiplication. -/
  trans : ∀ {x y z : X} (p : Path x y) (q : Path y z), run (p.trans q) = run q * run p
  /-- Values are invariant under endpoint-preserving homotopies. -/
  homotopic : ∀ {x y : X} (p q : Path x y), p.Homotopic q → run p = run q

variable {X ι G : Type} [TopologicalSpace X] [Group G] [LinearOrder ι]

namespace Transport

/-- The homomorphism on the fundamental group at any basepoint. -/
def loops (v : Transport X G) (x : X) : FundamentalGroup X x →* G := by
  let f (a : FundamentalGroup X x) : G := Quotient.lift v.run (fun _ _ h ↦
    v.homotopic _ _ h) a.asHom
  refine MonoidHom.mk' f ?_
  rintro ⟨a⟩ ⟨b⟩
  exact Quotient.inductionOn₂ a b fun p q ↦ v.trans q p

/-- Compute the homomorphism on a representative loop. -/
theorem loops_run (v : Transport X G) {x : X} (p : Path x x) :
    v.loops x (FundamentalGroup.fromPath (.mk p)) = v.run p := rfl

/-- Change both the target group and the labels at the endpoints. -/
def change {H : Type} [Group H] (v : Transport X G) (φ : G →* H) (a : X → H) :
    Transport X H where
  run {x y} p := (a y)⁻¹ * φ (v.run p) * a x
  trans p q := by rw [v.trans, map_mul]; group
  homotopic p q h := by rw [v.homotopic p q h]

end Transport

namespace Cover

variable (C : Cover X ι)

/-- Within each chart the transport is given by label increments. -/
def Expresses (k : WithBot ι → X → G) (v : Transport X G) : Prop :=
  ∀ i, ∀ {x y : X} (p : Path x y), (∀ t, p t ∈ C.U i) → (k i y)⁻¹ * k i x = v.run p

/-- Develop a coherent system of increments to obtain transport. -/
theorem transport {k : WithBot ι → X → G} (h : Coherent C.U k) :
    ∃ v : Transport X G, C.Expresses k v := by
  choose D hz hd using fun (x y : X) (p : Path x y) ↦
    exists_development C.isOpen p.continuous (fun _ ↦ C.covers _) (h.agree _ p.continuous)
  let v : Transport X G := {
    run := fun p ↦ D _ _ p 1
    trans := fun p q ↦ develops_trans p q (hd _ _ p) (hd _ _ q) (hd _ _ (p.trans q))
      (hz _ _ p) (hz _ _ q) (hz _ _ (p.trans q)) C.isOpen (fun _ ↦ C.covers _)
      (fun _ ↦ C.covers _)
    homotopic := by
      rintro x y p q ⟨H⟩
      exact same_endpoint C.isOpen h.agree H (fun _ ↦ C.covers _)
        (hd _ _ p) (hd _ _ q) (hz _ _ p) (hz _ _ q) }
  refine ⟨v, ?_⟩
  intro i x y p hp
  have e := hd _ _ p i 0 1 bot_le (fun t _ ↦ hp t)
  rw [p.source, p.target, hz, mul_one] at e
  exact e.symm

private theorem develops {v : Transport X G} {k : WithBot ι → X → G}
    (h : C.Expresses k v) {x y : X} (p : Path x y) :
    Develops C.U k p (fun t ↦ v.run (p.subpath 0 t)) := by
  intro i a b hab hm
  rw [h i _ (ChartLoops.subpath_mem p hab hm), ← v.trans]
  exact (v.homotopic _ _ (Path.Homotopic.subpath_trans_subpath p 0 a b)).symm

private theorem cast_run (v : Transport X G) {x y : X} (p : Path x y)
    {x' y' : X} (hx : x' = x) (hy : y' = y) : v.run (p.cast hx hy) = v.run p := by
  subst x' y'
  rfl

/-- The chart increments determine the value of every path. -/
theorem unique {v w : Transport X G} {k : WithBot ι → X → G}
    (hv : C.Expresses k v) (hw : C.Expresses k w) {x y : X} (p : Path x y) :
    v.run p = w.run p := by
  obtain ⟨i, hi⟩ := C.covers (p 0)
  have he : v.run (p.subpath 0 0) = w.run (p.subpath 0 0) := by
    rw [Path.subpath_self, ← hv i _ (fun _ ↦ hi), ← hw i _ (fun _ ↦ hi)]
  have h := endpoint C.isOpen p.continuous (fun _ ↦ C.covers _)
    (C.develops hv p) (C.develops hw p) he
  rwa [Path.subpath_zero_one, cast_run, cast_run] at h

end Cover

end TopologyByExample.ChartLoops
