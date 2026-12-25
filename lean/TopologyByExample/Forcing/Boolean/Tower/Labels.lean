/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Label.Basic
public import TopologyByExample.Forcing.Layer011

/-!
# A ground set of labels for an order in one extension

Take names for the carrier, order and weakest condition of an actual
poset. The three names need only give the desired data at the chosen
generic. Other generics need no validity hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

open TransitiveModel

/-- A triple of names, with no assumption that the top forces a partial order. -/
structure OrderNames {M : Set ZFSet.{u}} [TransitiveModel M] (P : ForcingPoset M) where
  /-- Candidate carrier name. -/
  X : ZFSet.{u}
  /-- Candidate order name. -/
  R : ZFSet.{u}
  /-- Candidate weakest condition name. -/
  o : ZFSet.{u}
  /-- The carrier name is in the ground. -/
  X_mem : X ∈ M
  /-- The order name is in the ground. -/
  R_mem : R ∈ M
  /-- The weakest name is in the ground. -/
  o_mem : o ∈ M
  /-- Well-founded name for the carrier. -/
  X_name : IsName P.P X
  /-- Well-founded name for the order. -/
  R_name : IsName P.P R
  /-- Well-founded name for the weakest condition. -/
  o_name : IsName P.P o

namespace OrderNames

variable {M : Set ZFSet.{u}} [TransitiveModel M] {P : ForcingPoset M} (A : OrderNames P)

/-- The domain of the carrier name suffices, together with a weakest label. -/
def labels : GroundLabels M where
  X := insert A.o (dom A.X)
  one := A.o
  mem := insert_mem A.o_mem (dom_mem A.X_mem)
  one_mem := ZFSet.mem_insert _ _

theorem label_name {x : ZFSet.{u}} (hx : x ∈ A.labels.X) : IsName P.P x := by
  rcases ZFSet.mem_insert_iff.mp hx with rfl | hd
  · exact A.o_name
  obtain ⟨p, hp⟩ := mem_dom.mp hd
  exact (A.X_name.of_pair_mem hp).1

/-- Parameters for the order test, beginning with the two labels. -/
def env (a b : ZFSet.{u}) : ℕ → ZFSet.{u} :=
  envCons a (envCons b (envCons A.X (envCons A.R (fun _ => A.o))))

theorem env_mem (x y : A.labels.Label) (i : ℕ) :
    A.env (A.labels.val x) (A.labels.val y) i ∈ M := by
  match i with
  | 0 => exact trans A.labels.mem (A.labels.val_mem x)
  | 1 => exact trans A.labels.mem (A.labels.val_mem y)
  | 2 => exact A.X_mem
  | 3 => exact A.R_mem
  | _ + 4 => exact A.o_mem

theorem env_name (x y : A.labels.Label) (i : ℕ) :
    IsName P.P (A.env (A.labels.val x) (A.labels.val y) i) := by
  match i with
  | 0 => exact A.label_name (A.labels.val_mem x)
  | 1 => exact A.label_name (A.labels.val_mem y)
  | 2 => exact A.X_name
  | 3 => exact A.R_name
  | _ + 4 => exact A.o_name

end OrderNames

end TopologyByExample.Forcing
