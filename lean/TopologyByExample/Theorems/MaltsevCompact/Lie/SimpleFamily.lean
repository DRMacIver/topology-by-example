/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.SimpleRoots

/-!
# Families of simple triples

Choose normalized vectors for each simple root. The simple roots
test centrality, and the normalized vectors remain useful for
subfamilies and after reindexing.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.Lie

open Matrix NormedSpace
open scoped Matrix.Norms.Frobenius

variable {ι : Type} [Fintype ι] [DecidableEq ι]

attribute [local instance 100] LieRing.ofAssociativeRing

namespace Cartan

variable {S : Closed ι} {T : Cartan S}

/-- A family of normalized triples, positive on one common parameter,
whose distinct raising and lowering operators commute. -/
structure Family (T : Cartan S) (I : Type) where
  /-- The roots indexing the family. -/
  α : I → T.Weight
  /-- Normalized triples for these roots. -/
  p : ∀ i, Triple (α i)
  /-- Common direction on which all the roots are positive. -/
  d : T.space
  pos : ∀ i, 0 < α i d
  lower : ∀ i j, i ≠ j → ⁅(p j).eᴴ, (p i).e⁆ = (0 : Mat ι)

namespace Family

variable {I : Type} (F : Family T I)

/-- The coroots of the family. -/
def h (i : I) := (F.p i).h

/-- Every simple root in the chosen positive system occurs in the family. -/
def Full := Regular F.d ∧ ∀ α, Simple F.d α → ∃ i, F.α i = α

theorem test (hf : F.Full) (Z : T.space)
    (P : ℝ → Prop) (ha : ∀ x y, P x → P y → P (x + y)) (hn : ∀ x, P x → P (-x))
    (hz : ∀ i, P (F.α i Z)) : ∀ α : T.Weight, T.IsRoot α → P (α Z) := by
  refine hf.1.test P ha hn fun α h ↦ ?_
  obtain ⟨i, rfl⟩ := hf.2 α h
  exact hz i

theorem commute (hf : F.Full) (Z : T.space) (hz : ∀ i, F.α i Z = 0)
    {X : Mat ι} (hx : X ∈ S.cx) : Commute Z.val X :=
  commute_of_roots (F.test hf Z (· = 0)
    (fun _ _ hx hy ↦ by rw [hx, hy, add_zero]) (fun _ hx ↦ by rw [hx, neg_zero]) hz) hx

theorem exists_full (T : Cartan S) :
    ∃ (I : Type) (_ : Fintype I) (F : Family T I), F.Full := by
  obtain ⟨d, hd⟩ := T.exists_regular
  let I := {α : T.Weight // Simple d α}
  have hf : {α : T.Weight | Simple d α}.Finite :=
    T.finite_roots.subset (fun _ ha ↦ ha.root)
  let p (i : I) := Classical.choice i.property.root.triple
  let F : Family T I :=
    { α := Subtype.val
      p := p
      d := d
      pos := fun i ↦ i.property.1.2
      lower := fun i j hij ↦
        i.property.lower j.property hd (Subtype.val_injective.ne hij) (p i) (p j) }
  exact ⟨I, hf.fintype, F, hd, fun α h ↦ ⟨⟨α, h⟩, rfl⟩⟩

/-- Restriction or reindexing of a family. -/
def select {J : Type} (f : J → I) (hf : Injective f) : Family T J where
  α i := F.α (f i)
  p i := F.p (f i)
  d := F.d
  pos i := F.pos (f i)
  lower i j hij := F.lower (f i) (f j) (hf.ne hij)

theorem value (i : I) : F.α i (F.h i) = 2 := (F.p i).value

theorem nonpos (i j : I) (hne : i ≠ j) : F.α i (F.h j) ≤ 0 :=
  (F.p j).nonpos (F.p i).weight (F.p i).e_ne (F.lower i j hne)

theorem integral (i j : I) : ∃ n : ℤ, F.α i (F.h j) = n :=
  (F.p j).integral (F.p i).weight (F.p i).e_ne

/-- Squared norm of the normalized raising operator. -/
def scale (i : I) := ‖(F.p i).e‖ ^ 2

theorem scale_pos (i : I) : 0 < F.scale i :=
  sq_pos_of_pos (norm_pos_iff.mpr (F.p i).e_ne)

theorem pair (i : I) (A : T.space) :
    realTrace (A.val * (F.h i).val) = F.α i A * F.scale i :=
  (F.p i).trace A

end Family

end Cartan

end TopologyByExample.MaltsevCompact.Lie
