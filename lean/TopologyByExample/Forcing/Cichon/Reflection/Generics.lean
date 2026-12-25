/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Reflection.Frame

/-!
# Extending a generic to a point of the ambient Boolean algebra

The uncollapsed conditions of a generic form a directed family of
positive elements. Extend this family to a point, then use dense sets
in the ground to check what joins this point preserves.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Reflection

universe u

open Filter hiding map_inf map_bot map_top
open BooleanForcing

variable {B : Type u} [CompleteBooleanAlgebra B] [Nontrivial B]

/-- Every internal generic has an extending point on the ambient algebra. -/
theorem exists_point {s : Hull.{u}} {P : ForcingPoset s.model.carrier}
    (hr : Restriction s (poset B) P) {G : Set ZFSet.{u}} (hg : IsGeneric P G) :
    ∃ w : Point B, ∀ q : Positive B, code q ∈ s.carrier → s.π (code q) ∈ G →
      w (BooleanForcing.val q) := by
  let I := {q : Positive B // code q ∈ s.carrier ∧ s.π (code q) ∈ G}
  let a : I → B := fun i => BooleanForcing.val i.val
  have ht : ∃ _ : I, (⊤ : Prop) = ⊤ := by
    obtain ⟨q, hq, he⟩ := lift_code hr P.one_mem_P
    exact ⟨⟨q, hq, he ▸ hg.one_mem⟩, rfl⟩
  have hd (i j : I) : ∃ k, a k ≤ a i ⊓ a j ∧ (⊤ : Prop) ⊓ ⊤ ≤ ⊤ := by
    obtain ⟨p, hp, hi, hj⟩ := hg.directed i.property.2 j.property.2
    obtain ⟨q, hq, rfl⟩ := lift_code hr (hg.subset hp)
    exact ⟨⟨q, hq, hp⟩, le_inf ((restrict_code_le hr hq i.property.1).mp hi)
      ((restrict_code_le hr hq j.property.1).mp hj), le_top⟩
  obtain ⟨w, hw⟩ := Preparation.extend_directed a (fun _ => (⊤ : Prop)) ht
    (fun i h => (val_ne_bot i.val h).elim) hd
  exact ⟨w, fun q hq hG => hw ⟨q, hq, hG⟩ trivial⟩

/-- A property proved for frames holds at every generic over a sufficiently
closed hull, with some point extending that generic. -/
theorem eventually_all_generics {F : Frame B → Prop} (h : ∀ᶠ t in frames B, F t) :
    ∀ᶠ s in hulls, ∀ P, ∀ hr : Restriction s (poset B) P,
      ∀ hc : HasCCC s.model.carrier P, ∀ G, ∀ hg : IsGeneric P G,
        ∃ w, ∃ hw, F ⟨s, P, hr, hc, G, hg, w, hw⟩ := by
  filter_upwards [eventually_comap.mp h] with s hs P hr hc G hg
  obtain ⟨w, hw⟩ := exists_point hr hg
  exact ⟨w, hw, hs _ rfl⟩

/-- Density of a ground set is preserved under the collapse. -/
theorem collapse_dense {s : Hull.{u}} {P : ForcingPoset (Set.univ : Set ZFSet.{u})}
    {Q : ForcingPoset s.model.carrier} (hr : Restriction s P Q)
    (hp : P.P ∈ s.carrier) (hl : P.le ∈ s.carrier) {D : ZFSet.{u}} (hd : D ∈ s.carrier) :
    Q.IsDense (s.π D) ↔ P.IsDense D := by
  unfold ForcingPoset.IsDense ForcingPoset.Le
  rw [hr.1, hr.2.1]
  exact s.delta (PureDelta0.ball 0 (PureDelta0.bex 2 (PureDelta0.pair_mem 0 1 4)))
    (envCons P.P (envCons D fun _ => P.le))
    (by rintro (_ | _ | n) <;> [exact hp; exact hd; exact hl])

/-- Meet the collapse of any visible dense set, retaining the ambient condition. -/
theorem meet_dense (t : Frame B) (hp : (poset B).P ∈ t.s.carrier)
    (hl : (poset B).le ∈ t.s.carrier) {D : ZFSet.{u}} (hd : D ∈ t.s.carrier)
    (hD : (poset B).IsDense D) :
    ∃ q : Positive B, code q ∈ t.s.carrier ∧ t.s.π (code q) ∈ t.G ∧ code q ∈ D := by
  obtain ⟨p, hg, hpD⟩ := t.generic.meets_dense _ (t.s.mem_model hd)
    ((collapse_dense t.restrict hp hl hd).mpr hD)
  obtain ⟨q, hq, rfl⟩ := Frame.lift (t.generic.subset hg)
  exact ⟨q, hq, hg, (t.s.mem_iff hq).mp hpD⟩

end TopologyByExample.Forcing.Reflection
