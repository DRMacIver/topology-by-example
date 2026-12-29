/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Coinvariants
public import TopologyByExample.Theorems.SectionFill
import all TopologyByExample.Theorems.AsphericalComparison

/-!
# Computing integral homology from a free resolution

For any aspherical space use comparison with its marked singular
chains to present the integral homology as cycles modulo boundaries
in the orbit complex of a free resolution.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual

open CWComplexes CWComplexes.CyclicChains Copies

/-- Chains whose images in the orbit complex are cycles. -/
abbrev OrbitCycles (G : Type) [Group G] (B : ℕ → Type) [∀ m, MulAction G (B m)]
    (b : ∀ m, Ch (B (m + 1)) →ₗ[ℤ] Ch (B m)) (n : ℕ) :=
  (rels (⊤ : Subgroup G) (B n)).comap (b n)

variable {G : Type} [Group G]

private theorem maps_trivial {S T S' T' : Type} [MulAction G S] [MulAction G T]
    (f : Ch S →ₗ[ℤ] Ch T) (e : ∀ (g : G) z, f (translate g z) = translate g (f z))
    (d : Ch S' →ₗ[ℤ] Ch S) (b : Ch T' →ₗ[ℤ] Ch T) (p : Ch S' →ₗ[ℤ] Ch T')
    (c : ∀ z, b (p z) = f (d z)) {z : Ch S}
    (h : z ∈ rels (⊤ : Subgroup G) S ⊔ LinearMap.range d) :
    f z ∈ rels (⊤ : Subgroup G) T ⊔ LinearMap.range b := by
  obtain ⟨a, ha, _, ⟨w, rfl⟩, rfl⟩ := Submodule.mem_sup.mp h
  rw [map_add, ← c]
  exact Submodule.mem_sup.mpr ⟨_, map_rels _ e ha, _, ⟨_, rfl⟩, rfl⟩

variable {X : Type} [TopologicalSpace X] [PathConnectedSpace X] [AsphericalSpace X]

/-- A presentation of integral homology on cycles of the given free resolution. -/
theorem from_resolution (x : X) (iso : G ≃* FundamentalGroup X x)
    (B : ℕ → Type) [∀ m, MulAction G (B m)] [∀ m, IsCancelSMul G (B m)]
    (b : ∀ m, Ch (B (m + 1)) →ₗ[ℤ] Ch (B m))
    (bb : ∀ m z, b m (b (m + 1) z) = 0)
    (be : ∀ m (g : G) z, b m (translate g z) = translate g (b m z))
    (b₀ : ∀ z, z ∈ LinearMap.range (b 0) ↔ augmentation (B 0) z = 0)
    (bp : ∀ m z, b m z = 0 → z ∈ LinearMap.range (b (m + 1)))
    (v : B 0) (n : ℕ) :
    ∃ q : OrbitCycles G B b n →ₗ[ℤ] SingularHomology ℤ X (n + 1),
      Function.Surjective q ∧
      ∀ z, q z = 0 ↔ ∃ y, descend G z.val = descend G (b (n + 1) y) := by
  apply AveragedCones.of_marked_chains x iso
  intro A _ _ d dd de d₀ dp π onto orb proj
  obtain ⟨p, hs, hk⟩ := Comparison.presentation G A d n π onto orb proj
  obtain ⟨a, -⟩ := onto 0 (ContinuousMap.const _ x)
  obtain ⟨f, fa, fe, fc⟩ := resolution_map A d dd de d₀ B b be b₀ bp v
  obtain ⟨g, ga, ge, gc⟩ := resolution_map B b bb be b₀ A d de d₀ dp a
  let F : OrbitCycles G A d n →ₗ[ℤ] OrbitCycles G B b n :=
    ((f (n + 1)).comp (OrbitCycles G A d n).subtype).codRestrict _ fun z ↦ by
      change b n (f (n + 1) z.val) ∈ rels (⊤ : Subgroup G) (B n)
      rw [fc]
      exact map_rels _ (fe n) z.property
  let L : OrbitCycles G B b n →ₗ[ℤ] OrbitCycles G A d n :=
    ((g (n + 1)).comp (OrbitCycles G B b n).subtype).codRestrict _ fun z ↦ by
      change d n (g (n + 1) z.val) ∈ rels (⊤ : Subgroup G) (A n)
      rw [gc]
      exact map_rels _ (ge n) z.property
  refine ⟨p.comp L, ?_, fun z ↦ ?_⟩
  · intro w
    obtain ⟨z, rfl⟩ := hs w
    let T : ChainMap A d := {
      app m := (g m).comp (f m)
      aug r := (ga _).trans (fa r)
      comm m r := by simp only [LinearMap.comp_apply, gc, fc] }
    refine ⟨F z, ?_⟩
    exact Comparison.fixed G A d n dd de d₀ dp p hk T
      (by simp only [T, LinearMap.comp_apply, fe, ge, implies_true]) z (L (F z)) rfl
  · rw [LinearMap.comp_apply, hk, descend_boundary]
    change g (n + 1) z.val ∈ rels (⊤ : Subgroup G) (A (n + 1)) ⊔
      LinearMap.range (d (n + 1)) ↔ _
    refine ⟨fun h ↦ ?_, maps_trivial _ (ge _) _ _ _ (gc _)⟩
    have h' := maps_trivial _ (fe (n + 1)) _ _ _ (fc (n + 1)) h
    let T : ChainMap B b := {
      app m := (f m).comp (g m)
      aug r := (fa _).trans (ga r)
      comm m r := by simp only [LinearMap.comp_apply, fc, gc] }
    let H : Subgroup G := ⊤
    have eq := compare_mod B b bb be b₀ bp H H H.subtype (fun t ↦ t.property) T (identity B b)
      (by simp only [T, LinearMap.comp_apply, ge, fe, Subgroup.coe_subtype, implies_true])
      (fun _ _ _ ↦ rfl) n z.val z.property
    have r := Submodule.sub_mem _ h' eq
    change _ - (f (n + 1) (g (n + 1) z.val) - z.val) ∈ _ at r
    rw [sub_sub_cancel] at r
    exact r

end TopologyByExample.TriangleGroups.Dual
