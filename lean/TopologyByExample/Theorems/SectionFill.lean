/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CopyAcyclic
public import TopologyByExample.Theorems.MarkedSingularChains

/-!
# Filling cycles modulo an embedded acyclic fundamental group

Restrict a free resolution to the embedded group. Comparison with the
marked singular chains of an aspherical acyclic space transfers fillings
from ordinary singular homology to the restricted resolution.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Copies

open CWComplexes CWComplexes.CyclicChains

universe u

section

variable {G : Type u} [Group G]
  (A : ℕ → Type u) [∀ n, MulAction G (A n)] [∀ n, IsCancelSMul G (A n)]
  (d : ∀ n, (A (n + 1) →₀ ℤ) →ₗ[ℤ] (A n →₀ ℤ))
  (dd : ∀ n z, d n (d (n + 1) z) = 0)
  (de : ∀ n (g : G) z, d n (translate g z) = translate g (d n z))
  (h0 : ∀ z, z ∈ LinearMap.range (d 0) ↔ augmentation (A 0) z = 0)
  (hp : ∀ n z, d n z = 0 → z ∈ LinearMap.range (d (n + 1)))
  (B : ℕ → Type u) [∀ n, MulAction G (B n)]
  (b : ∀ n, (B (n + 1) →₀ ℤ) →ₗ[ℤ] (B n →₀ ℤ))
  (be : ∀ n (g : G) z, b n (translate g z) = translate g (b n z))
  (b0 : ∀ z, z ∈ LinearMap.range (b 0) ↔ augmentation (B 0) z = 0)
  (bp : ∀ n z, b n z = 0 → z ∈ LinearMap.range (b (n + 1)))

include dd de h0 be b0 bp in
/-- An augmentation-preserving equivariant chain map out of a free resolution. -/
theorem resolution_map (a : B 0) :
    ∃ f : ∀ n, (A n →₀ ℤ) →ₗ[ℤ] (B n →₀ ℤ),
      (∀ z, augmentation (B 0) (f 0 z) = augmentation (A 0) z) ∧
      (∀ n (g : G) z, f n (translate g z) = translate g (f n z)) ∧
      ∀ n z, b n (f (n + 1) z) = f n (d n z) := by
  classical
  let E (n : ℕ) := {f : (A n →₀ ℤ) →ₗ[ℤ] (B n →₀ ℤ) //
    (∀ (g : G) z, f (translate g z) = translate g (f z)) ∧
      ∀ z, f (d n z) ∈ LinearMap.range (b n)}
  let H := (⊤ : Subgroup G)
  obtain ⟨f₀, he, hf₀⟩ := extend_orbits H H.subtype (fun _ : A 0 ↦ Finsupp.single a 1)
  have ha (z) : augmentation (B 0) (f₀ z) = augmentation (A 0) z := by
    induction z using Finsupp.induction_linear with
    | zero => simp only [map_zero]
    | add _ _ hx hy => rw [map_add, map_add, map_add, hx, hy]
    | single x k =>
      obtain ⟨g, y, -, hy⟩ := hf₀ x k
      rw [hy, map_smul, augmentation_translate]
      simp only [augmentation, Finsupp.lsum_single, LinearMap.id_apply, smul_eq_mul, mul_one]
  let start : E 0 := ⟨f₀, fun g ↦ he ⟨g, trivial⟩,
    fun z ↦ (b0 _).mpr ((ha _).trans ((h0 _).mp ⟨z, rfl⟩))⟩
  have step (n : ℕ) (f : E n) :
      ∃ g : E (n + 1), ∀ z, b n (g.val z) = f.val (d n z) := by
    choose v hv using fun x : A (n + 1) ↦ f.property.2 (Finsupp.single x 1)
    obtain ⟨g, heg, hg⟩ := extend_orbits H H.subtype v
    have hcomm (z) : b n (g z) = f.val (d n z) := by
      induction z using Finsupp.induction_linear with
      | zero => simp only [map_zero]
      | add _ _ hx hy => rw [map_add, map_add, map_add, map_add, hx, hy]
      | single a k =>
        obtain ⟨h, x, rfl, hx⟩ := hg a k
        rw [hx, map_smul, be, hv, ← f.property.1, ← de, ← map_smul, ← map_smul]
        simp only [Subgroup.subtype_apply, translate, Finsupp.lmapDomain_apply,
          Finsupp.mapDomain_single, Finsupp.smul_single, smul_eq_mul, mul_one]
    refine ⟨⟨g, fun t ↦ heg ⟨t, trivial⟩, fun z ↦ bp n _ ?_⟩, hcomm⟩
    rw [hcomm, dd, map_zero]
  choose next hnext using step
  let F : ∀ n, E n := Nat.rec start next
  exact ⟨fun n ↦ (F n).val, ha, fun n ↦ (F n).property.1, fun n ↦ hnext n (F n)⟩

include dd de h0 hp be b0 bp in
/-- If positive cycles bound after taking coinvariants of one free resolution,
then they also bound in the coinvariants of any other free resolution. -/
theorem fills_of_resolution [∀ n, IsCancelSMul G (B n)]
    (bb : ∀ n z, b n (b (n + 1) z) = 0) (a : B 0)
    (n : ℕ) (h : Fills B b (⊤ : Subgroup G) n) : Fills A d (⊤ : Subgroup G) n := by
  intro z hz
  let H := (⊤ : Subgroup G)
  let R := rels H (A (n + 1))
  let L := R ⊔ LinearMap.range (d (n + 1))
  suffices z ∈ L by
    obtain ⟨_, hy, _, ⟨v, rfl⟩, rfl⟩ := Submodule.mem_sup.mp this
    exact ⟨v, by rwa [add_sub_cancel_right]⟩
  have compare (T : ChainMap A d)
      (he : ∀ m (g : G) y, T.app m (translate g y) = translate g (T.app m y)) :
      z - T.app (n + 1) z ∈ L :=
    compare_mod A d dd de h0 hp H H H.subtype (fun t ↦ t.property)
      (identity A d) T (fun _ _ _ ↦ rfl) (fun m t ↦ he m t) n z hz
  rcases isEmpty_or_nonempty (A 0) with hA | hA
  · let Z : ChainMap A d :=
      ⟨fun _ ↦ 0, fun y ↦ congrArg (augmentation (A 0)) (Subsingleton.elim _ _), by simp⟩
    simpa [Z] using compare Z (by simp [Z])
  obtain ⟨x⟩ := hA
  obtain ⟨f, fa, fe, fc⟩ := resolution_map A d dd de h0 B b be b0 bp a
  obtain ⟨g, ga, ge, gc⟩ := resolution_map B b bb be b0 A d de h0 hp x
  let T : ChainMap A d := {
    app m := (g m).comp (f m)
    aug y := (ga _).trans (fa y)
    comm m y := by simp only [LinearMap.comp_apply, gc, fc] }
  have hc := compare T (by simp only [T, LinearMap.comp_apply, fe, ge, implies_true])
  obtain ⟨v, hv⟩ := h (f (n + 1) z) (by rw [fc]; exact map_rels _ (fe n) hz)
  have hm : T.app (n + 1) z - d (n + 1) (g (n + 2) v) ∈ R := by
    have hm := map_rels _ (ge (n + 1)) hv
    rwa [map_sub, ← gc] at hm
  have ht : T.app (n + 1) z ∈ L := by
    have hl : d (n + 1) (g (n + 2) v) ∈ L :=
      (le_sup_right : LinearMap.range (d (n + 1)) ≤ L) ⟨_, rfl⟩
    simpa only [sub_add_cancel] using add_mem ((le_sup_left : R ≤ L) hm) hl
  simpa only [sub_add_cancel] using add_mem hc ht

include dd de h0 hp in
/-- For an aspherical acyclic space, the marked simplices give a free resolution
whose coinvariants have no positive homology. This property passes to any free
resolution of the fundamental group. -/
theorem fills_of_acyclic {X : Type u} [TopologicalSpace X] [AsphericalSpace X]
    [ha : AcyclicSpace X] (x : X) (e : G ≃* FundamentalGroup X x) (n : ℕ) :
    Fills A d (⊤ : Subgroup G) n := by
  have := ha.pathConnected
  apply AveragedCones.of_marked_chains x e
  intro B _ _ b bb be b0 bp π onto orb proj
  obtain ⟨a, -⟩ := onto 0 (ContinuousMap.const _ x)
  apply fills_of_resolution A d dd de h0 hp B b be b0 bp bb a n
  have ker (m) (z : B m →₀ ℤ) : project (π m) z = 0 ↔ z ∈ rels (⊤ : Subgroup G) (B m) :=
    project_eq_zero_iff (π m) (onto m) (fun a b ↦ by simpa using orb m a b) z
  intro z hz
  have hc : concreteBoundary ℤ X n (project (π (n + 1)) z) = 0 := by
    rw [proj, ker]
    exact hz
  have := ha.vanish (n + 1) (Nat.succ_pos n)
  obtain ⟨v, hv⟩ := concrete_boundary_exists _ hc
  obtain ⟨w, hw⟩ := project_surjective _ (onto (n + 2)) v
  exact ⟨w, by rw [← ker, map_sub, ← proj, hw, hv, sub_self]⟩

end

variable {W : Type u} [Group W]

private theorem restricted_rels (H : Subgroup W) (S : Type u) [MulAction W S] :
    rels H S = rels (⊤ : Subgroup H) S := by
  apply le_antisymm <;> apply Submodule.span_le.mpr
  · rintro _ ⟨g, hg, z, rfl⟩
    exact diff_mem_rels (show (⟨g, hg⟩ : H) ∈ (⊤ : Subgroup H) from trivial) z
  · rintro _ ⟨g, -, z, rfl⟩
    exact diff_mem_rels g.property z

/-- Restricting a free resolution to the embedded fundamental group of an
aspherical acyclic space gives fillings modulo the image in every positive degree. -/
theorem section_fills (A : ℕ → Type u) [∀ n, MulAction W (A n)] [∀ n, IsCancelSMul W (A n)]
    (d : ∀ n, (A (n + 1) →₀ ℤ) →ₗ[ℤ] (A n →₀ ℤ))
    (dd : ∀ n z, d n (d (n + 1) z) = 0)
    (de : ∀ n (g : W) z, d n (translate g z) = translate g (d n z))
    (h0 : ∀ z, z ∈ LinearMap.range (d 0) ↔ augmentation (A 0) z = 0)
    (hp : ∀ n z, d n z = 0 → z ∈ LinearMap.range (d (n + 1)))
    {X : Type u} [TopologicalSpace X] [AsphericalSpace X] [AcyclicSpace X]
    (x : X) (s : FundamentalGroup X x →* W) (hs : Function.Injective s) (n : ℕ) :
    Fills A d s.range n := by
  have : ∀ i, IsCancelSMul s.range (A i) :=
    fun _ ↦ ⟨fun g h a he ↦ Subtype.ext (IsCancelSMul.right_cancel (g : W) (h : W) a he)⟩
  unfold Fills
  rw [restricted_rels s.range, restricted_rels s.range]
  exact fills_of_acyclic (G := s.range) A d dd (fun i g ↦ de i g) h0 hp x
    (MonoidHom.ofInjective hs).symm n

end TopologyByExample.Copies
