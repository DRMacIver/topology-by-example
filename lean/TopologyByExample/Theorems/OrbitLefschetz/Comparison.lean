/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrbitLefschetz.Resolution

/-!
# Chain homotopy for maps with the same twist

The difference of two augmented equivariant maps can be filled on
one generator from each orbit. Extend the filling by the twist and
subtract the term already obtained one degree lower. This constructs
one equivariant homotopy in every degree at once.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.OrbitLefschetz

open TriangleGroups.Dual

open CWComplexes.CyclicChains

variable {G : Type} [Group G] {R S : Resolution G} {φ : G →* G}

private theorem fill {A B C : Type} [MulAction G A] [IsCancelSMul G A]
    [MulAction G B] [MulAction G C]
    (d : Ch C →ₗ[ℤ] Ch B) (de : ∀ (g : G) z, d (translate g z) = translate g (d z))
    (p : Ch A →ₗ[ℤ] Ch B)
    (pe : ∀ (g : G) z, p (translate g z) = translate (φ g) (p z))
    (hp : ∀ z, p z ∈ LinearMap.range d) :
    ∃ h : Ch A →ₗ[ℤ] Ch C, (∀ (g : G) z, h (translate g z) = translate (φ g) (h z)) ∧
      ∀ z, d (h z) = p z := by
  let H : Subgroup G := ⊤
  choose v hv using fun x ↦ hp (atom x)
  obtain ⟨h, he, hh⟩ := Copies.extend_orbits H (φ.comp H.subtype) v
  refine ⟨h, fun g ↦ he ⟨g, trivial⟩, ?_⟩
  suffices d.comp h = p from DFunLike.congr_fun this
  apply on_atoms
  intro x
  obtain ⟨g, b, rfl, hb⟩ := hh x 1
  change d (h (Finsupp.single _ 1)) = _
  rw [hb, one_smul, de, hv]
  have ht : translate g.val (atom b) = atom (g.val • b) := by
    rw [translate_eq_push, push_atom]
  rw [← ht, pe]
  rfl

namespace Lift

variable (f g : Lift R S φ)

theorem homotopy :
    ∃ h : ∀ n, Ch (R.B n) →ₗ[ℤ] Ch (S.B (n + 1)),
      (∀ n (a : G) z, h n (translate a z) = translate (φ a) (h n z)) ∧
      (∀ z, S.d 0 (h 0 z) = f.app 0 z - g.app 0 z) ∧
      ∀ n z, S.d (n + 1) (h (n + 1) z) + h n (R.d n z) =
        f.app (n + 1) z - g.app (n + 1) z := by
  let E (n : ℕ) := {h : Ch (R.B n) →ₗ[ℤ] Ch (S.B (n + 1)) //
    (∀ (a : G) z, h (translate a z) = translate (φ a) (h z)) ∧
    ∀ z, S.d n (h (R.d n z)) = f.app n (R.d n z) - g.app n (R.d n z)}
  obtain ⟨h, he, hh⟩ := fill (φ := φ) (S.d 0) (S.equiv 0) (f.app 0 - g.app 0)
    (by intro a z; rw [LinearMap.sub_apply, f.equiv, g.equiv, LinearMap.sub_apply, map_sub])
    (fun z ↦ (S.exact₀ _).mpr (by rw [LinearMap.sub_apply, map_sub, f.aug, g.aug, sub_self]))
  let start : E 0 := ⟨h, he, fun z ↦ hh _⟩
  have step (n) (k : E n) : ∃ l : E (n + 1), ∀ z,
      S.d (n + 1) (l.val z) + k.val (R.d n z) = f.app (n + 1) z - g.app (n + 1) z := by
    let p := f.app (n + 1) - g.app (n + 1) - k.val.comp (R.d n)
    have pe (a : G) z : p (translate a z) = translate (φ a) (p z) := by
      simp only [p, LinearMap.sub_apply, LinearMap.comp_apply, f.equiv, g.equiv, R.equiv,
        k.property.1, map_sub]
    obtain ⟨l, le, hl⟩ := fill (S.d (n + 1)) (S.equiv _) p pe (fun z ↦ S.exactS n _ (by
      simp only [p, LinearMap.sub_apply, LinearMap.comp_apply, map_sub, f.comm, g.comm,
        k.property.2, sub_self]))
    refine ⟨⟨l, le, ?_⟩, fun z ↦ ?_⟩
    · intro z
      simp only [hl, p, LinearMap.sub_apply, LinearMap.comp_apply, R.dd, map_zero, sub_zero]
    · rw [hl]
      exact sub_add_cancel _ _
  choose next hnext using step
  let H : ∀ n, E n := Nat.rec start next
  exact ⟨fun n ↦ (H n).val, fun n ↦ (H n).property.1, hh, fun n ↦ hnext n (H n)⟩

end Lift

end TopologyByExample.OrbitLefschetz
