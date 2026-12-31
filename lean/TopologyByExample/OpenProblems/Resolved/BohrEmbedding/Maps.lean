/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BohrRetract.Transport
public import Mathlib.Topology.Instances.AddCircle.Real

/-!
# Scalar tests on maps between groups of exponent dividing four

For every output character and every base point, a Bohr continuous
map is constant under that character on some translate of a common
kernel of finitely many source characters.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BohrEmbedding

open BohrRetract Multiplicative

variable {D E F : Type} [AddCommGroup D] [AddCommGroup E] [AddCommGroup F]

/-- Local constancy after projection to any character. -/
def Matches (f : D → E) : Prop :=
  ∀ (b : Dual E) (v : D), ∃ n, ∃ y : Fin n → Dual D, ∀ x ∈ K y, b (f (v + x)) = b (f v)

theorem matches_of_projection {G : Type} [CommGroup G] (hE : ∀ x : E, 4 • x = 0)
    {f : Multiplicative D → G} (hf : @Continuous _ _ (bohr _) (bohr _) f)
    (p : G →* Multiplicative E) :
    Matches (fun v ↦ (p (f (ofAdd v))).toAdd) := by
  let : TopologicalSpace (Multiplicative D) := bohr _
  let : TopologicalSpace G := bohr _
  intro b v
  let e := AddCircle.homeomorphCircle (show (1 : ℝ) ≠ 0 by norm_num)
  let χ : G →* Circle := {
    toFun := fun x ↦ e (b (p x).toAdd)
    map_one' := by simp [e, AddCircle.homeomorphCircle_apply]
    map_mul' := by
      intro x y
      simp [e, AddCircle.homeomorphCircle_apply, AddCircle.toCircle_add] }
  have hχ : Continuous χ := continuous_iff_le_induced.mpr (iInf_le _ χ)
  let q (x : Multiplicative D) := b (p (f x)).toAdd
  have hq : Continuous q := by
    have he : q = e.symm ∘ χ ∘ f := funext fun _ ↦ (e.symm_apply_apply _).symm
    rw [he]
    exact e.symm.continuous.comp (hχ.comp hf)
  have h4 (x) : 4 • q x = 0 := by unfold q; rw [← map_nsmul, hE, map_zero]
  exact finite_test (a := v) (U := {x | q x = q (ofAdd v)}) (isolated hq h4 _)

theorem Matches.recover {f : D → E} (hf : Matches f) {H : AddSubgroup F}
    (u : F →+ D) (p : E →+ H) (he : ∀ v : H, p (f (u v.val) - f 0) = v) :
    Tests (fun x ↦ p (f (u x) - f 0)) := by
  intro b v
  obtain ⟨n, y, hy⟩ := hf (b.comp p) (u v.val)
  refine ⟨n, fun i ↦ (y i).comp u, fun x hx ↦ ?_⟩
  have hux : u x ∈ K y := mem_K.mpr fun i ↦ mem_K.mp hx i
  dsimp only
  rw [map_add, map_sub, map_sub,
    show b (p (f (u v.val + u x))) = b (p (f (u v.val))) from hy _ hux,
    ← map_sub, ← map_sub, he]

variable {I : Type} {m : ℕ} [NeZero m]

theorem Matches.coordinate {f : D → I →₀ ZMod m} (hf : Matches f) (v : D) (i : I) :
    ∃ n, ∃ y : Fin n → Dual D, ∀ x ∈ K y, f (v + x) i = f v i := by
  obtain ⟨n, y, hy⟩ := hf (ZMod.toAddCircle.comp (Finsupp.applyAddHom i)) v
  exact ⟨n, y, fun x hx ↦ ZMod.toAddCircle_injective m (hy x hx)⟩

end TopologyByExample.OpenProblems.Resolved.BohrEmbedding
