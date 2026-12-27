/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.CodeQuantifiers
public import TopologyByExample.Theorems.Approachability.Copy

/-!
# Bounded restrictions with and without extra parameters

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Expr

variable {T A : Type} {s : Set T} {v w : List (A → T)} {p : List T}

/-- A context taking its values in a given set. -/
def Ranges (s : Set T) (v : List (A → T)) : Prop := ∀ i, Inside s (values v i)

theorem Ranges.sub (h : Ranges s v) (hw : w ⊆ v) : Ranges s w := by
  intro i x hx
  obtain ⟨y, hy, rfl⟩ := List.mem_map.mp hx
  exact h i _ (List.mem_map_of_mem (hw hy))

theorem Ranges.mono {t : Set T} (h : Ranges s v) (hs : s ⊆ t) : Ranges t v :=
  fun _ ↦ (h _).mono hs

theorem Ranges.append (h : Ranges s v) (g : Ranges s w) : Ranges s (v ++ w) :=
  fun i ↦ by rw [values_append]; exact inside_append.mpr ⟨h i, g i⟩

theorem Ranges.comp {B : Type} (h : Ranges s v) (f : B → A) :
    Ranges s (v.map (· ∘ f)) := fun i ↦ by rw [values_map]; exact h _

theorem ranges_constants (A : Type) (h : Inside s p) : Ranges s (constants A p) :=
  fun _ ↦ by rw [values_constants]; exact h

variable [LinearOrder T] {R : Ground T} {M : Frame T} {b : T} {P : List T → Prop}

/-- The predicate remains coded on bounded inputs with arbitrary fixed
parameters from the structure interspersed among those inputs. -/
def Trace (R : Ground T) (M : Frame T) (b : T) (P : List T → Prop) : Prop :=
  ∀ {A : Type} (v w : List (A → T)) (p : List T), Ranges (Iic b) v →
    Inside M.carrier p → w ⊆ v ++ constants A p → Coded R v (fun i ↦ P (values w i))

/-- All bounded restrictions are coded. -/
def Local (R : Ground T) (M : Frame T) (P : List T → Prop) : Prop :=
  ∀ {b}, b ∈ M.carrier → ∀ {A : Type} (v : List (A → T)), Ranges (Iic b) v →
    Coded R v (fun i ↦ P (values v i))

theorem Local.on (h : Local R M P) (hb : b ∈ M.carrier) (hv : Ranges (Iic b) v)
    (hw : w ⊆ v) : Coded R v (fun i ↦ P (values w i)) :=
  (h hb w (hv.sub hw)).mono hw

theorem Trace.restrict (h : Trace R M b P) (hv : Ranges (Iic b) v) :
    Coded R v (fun i ↦ P (values v i)) :=
  h v v [] hv (inside_nil _) (List.subset_append_left _ _)

theorem Local.trace (h : Local R M P) (hs : M.carrier ⊆ R.carrier) (hb : b ∈ M.carrier) :
    Trace R M b P := by
  intro A v w p hv hp hw
  obtain ⟨c, hc, hl, he⟩ := hp.bounds hb
  exact Coded.params (hp.mono hs) (h.on hc
    ((hv.mono (Iic_subset_Iic.mpr hl)).append (ranges_constants A he)) hw)

end TopologyByExample.Approachability
