/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Connecting

/-!
# Compatibility of transgression with a connecting map

Pull the universal path extension back to the chosen extended
cochains. Each class of the free system then has a representative
whose pullback admits a primitive restricting to the prescribed
looped operation on the boundary.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace Generators

variable {P : Generators} {B E X : SSet.{0}} {e : X ⟶ B} {u : X ⟶ P.loop.space}
  {n : ℕ}

theorem path_extension (P : Generators) :
    ∃ (E : SSet.{0}) (f : E ⟶ P.space)
      (C : Crossing f P.universal (P.nullMap (Simplex 0))),
      ∀ i, C.ext.a i = Classifier.cocycle P.deg i.val := by
  let z (i : P.loop.I) := Classifier.cocycle P.deg i.val
  have h : Admissible (raise P.loop.deg) True z := by
    intro i
    rw [raise, loop_deg]
    exact ⟨Classifier.normal _ True _, fun _ ↦ Classifier.cycle _ _⟩
  let r : Simplex 0 ⟶ P.space := P.nullMap _
  have hh : ∀ i, cl (h.adjoin.a i) = P.universal.gen.val i.val :=
    fun i ↦ (universal_gen _ _).symm
  obtain ⟨ρ, ⟨hρ, hz⟩, _⟩ := h.adjoin.property (fst (Simplex 0) P.loop.space ≫ r)
    (fun i ↦ pull (snd (Simplex 0) P.loop.space) (Classifier.cocycle P.loop.deg i))
    (fun i ↦ (Classifier.normal _ True i).pull _) (fun i ↦ by
      change d _ = pull _ (Classifier.cocycle P.deg i.val)
      rw [d_pull, Classifier.cycle, pull_comp, pull_nullMap, map_zero, map_zero])
  exact ⟨h.space, h.projection, ⟨h.adjoin, hh, ρ, hρ, hz⟩, fun _ ↦ rfl⟩

namespace Connecting

variable (V : Connecting e u) {f : E ⟶ P.space}

theorem factor (hp : P.Starts 1) (C : Crossing f P.universal (P.nullMap (Simplex 0)))
    (hc : ∀ i, C.ext.a i = Classifier.cocycle P.deg i.val) :
    ∃ g : B ⟶ E, g ≫ f = V.map ∧ e ≫ g = lift (toPoint X) u ≫ C.rho := by
  obtain ⟨g, ⟨hg, hz⟩, _⟩ := C.ext.property V.map V.z V.normal
    (fun i ↦ by rw [hc, V.diff])
  refine ⟨g, hg, C.ext.ext ?_ ?_⟩
  · rw [Category.assoc, hg, V.zero hp, Category.assoc, C.proj, ← Category.assoc,
      lift_fst, comp_nullMap]
  · intro i
    rw [pull_comp, hz, V.along, pull_comp, C.restrict, ← pull_comp, lift_snd]

theorem passage (hp : P.Starts 2) (x : P.V (n + 1)) :
    ∃ (a : Co P.space) (b : Co B), Normal (n + 1) a ∧ d a = 0 ∧
      cl a = P.universal.val _ x ∧ Normal n b ∧ d b = pull V.map a ∧
      cl (pull e b) = act u (P.loop.universal.val n (P.down n x)) := by
  have hp' : P.Starts 1 := fun i ↦ le_trans (by decide : 1 ≤ 2) (hp i)
  obtain ⟨E, f, C, hc⟩ := path_extension P
  obtain ⟨g, hg, hg'⟩ := V.factor hp' C hc
  let W := C.pass hp x
  refine ⟨W.a, pull g W.b, W.base, W.closed, W.source, W.extension.pull _, ?_, ?_⟩
  · rw [d_pull, W.differential, ← pull_comp, hg]
  · rw [← pull_comp, hg', pull_comp, W.along, ← pull_comp, lift_snd,
      ← act_cl _ W.cycle, W.target]

end Connecting

end Generators

end TopologyByExample.CellLike
