/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.Compression

/-!
# Transport of queries along an order collapse

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

variable {T : Type} {f : T → T} {s : Set T} {v : List T}

theorem Inside.map {U : Type} {f : T → U} {t : Set U}
    (h : Inside s v) (hf : MapsTo f s t) : Inside t (v.map f) := by
  intro y hy
  obtain ⟨x, hx, rfl⟩ := List.mem_map.mp hy
  exact hf (h x hx)

variable [LinearOrder T] {M N : Frame T}

/-- A collapse of the carrier that also preserves the named individuals
and the atomic predicates. -/
structure Copy (f : T → T) (M N : Frame T) : Prop where
  order : Compression f M.carrier N.carrier
  named : ∀ c, M.label c ∈ M.carrier
  label : ∀ c, f (M.label c) = N.label c
  rel : ∀ i v, Inside M.carrier v → (M.rel i v ↔ N.rel i (v.map f))

namespace Copy

theorem less (h : Copy f M N) (hv : Inside M.carrier v) :
    Query.less.eval M v ↔ Query.less.eval N (v.map f) := by
  rcases v with _ | ⟨x, _ | ⟨y, _ | ⟨z, v⟩⟩⟩ <;>
    simp only [List.map_cons, List.map_nil] <;> try solve | simp [Query.eval]
  simp only [inside_cons] at hv
  simp only [Query.eval_less]
  exact (h.order.strict.lt_iff_lt hv.1 hv.2.1).symm

theorem equal (h : Copy f M N) (hv : Inside M.carrier v) :
    Query.equal.eval M v ↔ Query.equal.eval N (v.map f) := by
  rcases v with _ | ⟨x, _ | ⟨y, _ | ⟨z, v⟩⟩⟩ <;>
    simp only [List.map_cons, List.map_nil] <;> try solve | simp [Query.eval]
  simp only [inside_cons] at hv
  simp only [Query.eval_equal]
  exact (h.order.inj.eq_iff hv.1 hv.2.1).symm

theorem eval (h : Copy f M N) (q : Query) (hv : Inside M.carrier v) :
    q.eval M v ↔ q.eval N (v.map f) := by
  induction q generalizing v with
  | relation j => exact h.rel j _ hv
  | less => exact h.less hv
  | equal => exact h.equal hv
  | name c =>
    rcases v with _ | ⟨x, _ | ⟨y, v⟩⟩ <;> try solve | simp [Query.eval]
    simp only [Query.eval, List.map_cons, List.map_nil, ← h.label, List.cons.injEq, and_true]
    exact (h.order.inj.eq_iff (inside_cons.mp hv).1 (h.named _)).symm
  | subst l q ih => rw [Query.eval, Query.eval, select_map]; exact ih (hv.select _)
  | neg q ih => exact not_congr (ih hv)
  | conj p q ih jh => exact and_congr (ih hv) (jh hv)
  | any p ih => exact exists_congr fun i ↦ ih i hv
  | ex q ih =>
    constructor
    · rintro ⟨x, hx, he⟩
      exact ⟨f x, h.order.maps hx, (ih (inside_cons.mpr ⟨hx, hv⟩)).mp he⟩
    · rintro ⟨y, hy, he⟩
      obtain ⟨x, hx, rfl⟩ := h.order.surj hy
      exact ⟨x, hx, (ih (inside_cons.mpr ⟨hx, hv⟩)).mpr he⟩

end Copy

end TopologyByExample.Approachability
