/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Weights

/-!
# The actual support of a finite probability vector

The nonzero entries give the least possible vertex set in
which to carry a barycentric vector. The coordinates of
every such vector are bounded by one.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

namespace Weights

variable {P : Type*} [Fintype P] {x : Weights P} {s : Finset P} {i : P}

open Classical in
/-- The nonzero coordinates. -/
def body (x : Weights P) : Finset P := Finset.univ.filter fun i ↦ x i ≠ 0

theorem mem_body : i ∈ body x ↔ x i ≠ 0 := by
  classical
  simp [body]

theorem On.body_subset (h : On s x) : body x ⊆ s :=
  fun _ hi ↦ h.vertices _ (mem_body.mp hi)

theorem On.body_on (h : On s x) : On (body x) x :=
  ⟨h.nonneg, h.mass, fun _ hi ↦ mem_body.mpr hi⟩

theorem On.body_positive (h : On s x) : i ∈ body x ↔ 0 < x i :=
  mem_body.trans ⟨fun e ↦ lt_of_le_of_ne (h.nonneg i) (Ne.symm e), fun e ↦ e.ne'⟩

theorem On.body_nonempty (h : On s x) : (body x).Nonempty := by
  by_contra hn
  have he : ∀ i, x i = 0 :=
    fun _ ↦ by_contra fun hi ↦ hn ⟨_, mem_body.mpr hi⟩
  have h' := h.mass
  simp [he] at h'

theorem On.le_one (h : On s x) (i : P) : x i ≤ 1 :=
  (Finset.single_le_sum (fun j _ ↦ h.nonneg j) (Finset.mem_univ i)).trans_eq h.mass

theorem On.unit (h : On s x) : x ∈ Set.Icc (0 : Weights P) 1 :=
  ⟨h.nonneg, h.le_one⟩

theorem isCompact_on (s : Finset P) : IsCompact {x : Weights P | On s x} :=
  isCompact_Icc.of_isClosed_subset (isClosed_on s) fun _ h ↦ On.unit h

end Weights

end TopologyByExample.CellLike
