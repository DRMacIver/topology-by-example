/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0172.Cover
public import TopologyByExample.OpenProblems.Solutions.TbeOp0172.Seq

/-!
# Inverse sequences of finite covers

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

/-- Connected finite covers of the stages of an inverse sequence, with compatible
bonding maps on the covering graphs. -/
structure CoverTower (T : Tower) where
  /-- Connected covers of the individual base graphs. -/
  r : ∀ n, Cover (T.obj n)
  /-- Bonding maps between the covering graphs. -/
  π : ∀ {m n : ℕ}, m ≤ n → GraphEpi (r n).E (r m).E
  self : ∀ m, π (le_refl m) = GraphEpi.id _
  comp : ∀ {m n k : ℕ} (h : m ≤ n) (i : n ≤ k), π (h.trans i) = (π h).comp (π i)
  comm : ∀ {m n : ℕ} (h : m ≤ n) x, r m (π h x) = T.π h (r n x)

namespace CoverTower

variable {T : Tower} (C : CoverTower T)

/-- The inverse sequence of total spaces. -/
def seq : GraphSeq where
  obj n := (C.r n).E
  π := C.π
  self := C.self
  comp := C.comp

/-- Bonding map as a map of covers. -/
def map {m n : ℕ} (h : m ≤ n) : Cover.Map (C.r n) (C.r m) (T.π h).f :=
  ⟨(C.π h).f, (C.π h).hom, C.comm h⟩

/-- The inverse limit map to the base. -/
def proj (x : C.seq.Point) : T.seq.Point :=
  ⟨fun n => C.r n (x.val n), fun {_ _} h =>
    (C.comm h _).symm.trans (congrArg (C.r _) (x.property h))⟩

/-- Every pointed finite covering of an earlier stage is dominated over the base. -/
def Cofinal : Prop :=
  ∀ n (D : Cover (T.obj n)) (x : C.seq.Point) (d : D.E.V), D d = C.r n (x.val n) →
    ∃ m, ∃ h : n ≤ m, ∃ g : Cover.Map (C.r m) D (T.π h).f, g (x.val m) = d

end CoverTower

end TopologyByExample.OpenProblems.Solutions.TbeOp0172
