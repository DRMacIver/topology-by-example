/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.Copy

/-!
# Closure under finite blocks of atomic witnesses

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

variable {T : Type} {M : Frame T} {H : Set T} {u v w : List T} {j : ℕ}

/-- Parameters are allowed on either side of a block of witnesses. -/
def Witnesses (M : Frame T) (H : Set T) : Prop :=
  ∀ j u w v, Inside H u → Inside M.carrier w → Inside H v → M.rel j (u ++ w ++ v) →
    ∃ z, z.length = w.length ∧ Inside H z ∧ M.rel j (u ++ z ++ v)

theorem Witnesses.unique (h : Witnesses M H) (hu : Inside H u)
    (hw : Inside M.carrier w) (hv : Inside H v) (hp : M.rel j (u ++ w ++ v))
    (he : ∀ z, M.rel j (u ++ z ++ v) → z = w) : Inside H w := by
  obtain ⟨z, _, hz, h'⟩ := h j _ _ _ hu hw hv hp
  rwa [← he _ h']

theorem Witnesses.one (h : Witnesses M H) (hu : Inside H u)
    {x : T} (hx : x ∈ M.carrier) (hv : Inside H v) (hp : M.rel j (u ++ x :: v)) :
    ∃ y ∈ H, M.rel j (u ++ y :: v) := by
  have hi : Inside M.carrier [x] := by simp [hx]
  obtain ⟨z, hz, hy, h'⟩ := h j _ [x] _ hu hi hv
    (by simpa only [List.append_assoc, List.singleton_append] using hp)
  obtain ⟨y, rfl⟩ := List.length_eq_one_iff.mp hz
  exact ⟨y, (inside_cons.mp hy).1,
    by simpa only [List.append_assoc, List.singleton_append] using h'⟩

/-- A condition ensuring that quantifiers can be restricted to H. -/
def Elementary [LinearOrder T] (M : Frame T) (H : Set T) : Prop :=
  ∀ q : Query, ∀ v, Inside H v → (q.eval M v ↔ q.eval (M.on H) v)

theorem elementary_of_exists [LinearOrder T] (hs : H ⊆ M.carrier)
    (he : ∀ q : Query, ∀ v, Inside H v → ∀ x ∈ M.carrier, q.eval M (x :: v) →
      ∃ y ∈ H, q.eval M (y :: v)) : Elementary M H := by
  intro q v hv
  induction q generalizing v with
  | relation | less | equal | name => rfl
  | subst l q ih => exact ih _ (hv.select _)
  | neg q ih => exact not_congr (ih _ hv)
  | conj p q ih jh => exact and_congr (ih _ hv) (jh _ hv)
  | any p ih => exact exists_congr fun i ↦ ih i _ hv
  | ex q ih =>
    constructor
    · rintro ⟨x, hx, h⟩
      obtain ⟨y, hy, h'⟩ := he q _ hv x hx h
      exact ⟨y, hy, (ih _ (inside_cons.mpr ⟨hy, hv⟩)).mp h'⟩
    · rintro ⟨x, hx, h⟩
      exact ⟨x, hs hx, (ih _ (inside_cons.mpr ⟨hx, hv⟩)).mpr h⟩

end TopologyByExample.Approachability
