/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.InitialSegment

/-!
# Relativizing formulas to a definable part of a structure

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Expr

variable {T A : Type} [LinearOrder T] {M N : Frame T}
    {p : List T} {u v : List (A → T)}

/-- A definable substructure with a change of signature and a fixed
finite tuple of extra parameters. -/
structure Relative (M N : Frame T) (p : List T) (s : Set T) : Prop where
  scope : N.carrier ⊆ s
  sub : M.carrier ⊆ N.carrier
  label : M.label = N.label
  domain : ∀ {A : Type} {v : List (A → T)} {x}, constants A p ⊆ v → x ∈ v →
    (∀ i, x i ∈ N.carrier) →
    Reads (fun _ ↦ N) v (fun a ↦ x a ∈ M.carrier)
  rel : ∀ j, ∀ {A : Type} {v w : List (A → T)}, constants A p ⊆ v → w ⊆ v →
    (∀ i, Inside s (values w i)) →
    Reads (fun _ ↦ N) v (fun a ↦ M.rel j (values w a))

omit [LinearOrder T] in
theorem constants_lift {B : Type} {f : B → A} {w}
    (h : constants A p ⊆ v) (e : Extends v f w) : constants B p ⊆ w := by
  simpa only [constants, List.map_map, Function.comp_def] using e.sub h

theorem Relative.eval {s} (h : Relative M N p s) (q : Query) (hp : constants A p ⊆ v)
    (hu : u ⊆ v) (hi : ∀ i, Inside s (values u i)) :
    Reads (fun _ ↦ N) v (fun a ↦ q.eval M (values u a)) := by
  induction q generalizing A with
  | relation j => exact h.rel j hp hu hi
  | less => exact read_query .less hu
  | equal => exact read_query .equal hu
  | name c =>
    exact (read_query (M := fun _ ↦ N) (.name c) hu).congr fun _ ↦ by
      rw [Query.eval, Query.eval, h.label]
  | subst l q ih =>
    have hs : select l u ⊆ v := by
      intro x hx
      obtain ⟨_, _, he⟩ := List.mem_filterMap.mp hx
      exact hu (List.mem_of_getElem? he)
    have hg (i : A) : values (select l u) i = select l (values u i) :=
      (select_map (fun x : A → T ↦ x i) l u).symm
    exact (ih hp hs (fun i ↦ by rw [hg]; exact (hi i).select _)).congr
      fun _ ↦ by rw [Query.eval, hg]
  | neg q ih => exact (ih hp hu hi).neg
  | conj q r ih jh => exact (ih hp hu hi).and (jh hp hu hi)
  | any q ih => exact read_some (fun i ↦ ih i hp hu hi)
  | ex q ih =>
    let R (a : A) (x : T) := x ∈ M.carrier ∧ q.eval M (x :: values u a)
    have he : Reads (fun _ ↦ N) v (fun a ↦ ∃ x ∈ N.carrier, R a x) := by
      apply read_exists (R := R)
      intro B f w x e hx ht
      have hb := constants_lift hp e
      have hs := List.cons_subset.mpr ⟨hx, e.sub hu⟩
      have hi' (i) : Inside s (values (x :: u.map (· ∘ f)) i) := by
        rw [values_cons, values_map]
        exact inside_cons.mpr ⟨h.scope (ht i), hi _⟩
      exact (h.domain hb hx ht).and ((ih hb hs hi').congr fun _ ↦ by rw [values_cons, values_map])
    exact he.congr fun _ ↦ ⟨fun ⟨x, _, hx, hr⟩ ↦ ⟨x, hx, hr⟩,
      fun ⟨x, hx, hr⟩ ↦ ⟨x, h.sub hx, hx, hr⟩⟩

theorem relative_Iic {b : T} (h : Iic b ⊆ M.carrier) : Relative (M.on (Iic b)) M [b] univ := by
  refine ⟨subset_univ _, h, rfl, fun hp hx _ ↦ ?_, fun j {_ _ _} _ hw _ ↦ read_rel j hw⟩
  exact (read_lt (M := fun _ ↦ M) (hp List.mem_cons_self) hx).neg.congr fun _ ↦ not_lt

theorem relative_Iio {b : T} (h : Iio b ⊆ M.carrier) : Relative (M.on (Iio b)) M [b] univ :=
  ⟨subset_univ _, h, rfl, fun hp hx _ ↦ read_lt hx (hp List.mem_cons_self), fun j {_ _ _} _ hw _ ↦
    read_rel j hw⟩

end TopologyByExample.Approachability
