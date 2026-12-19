/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AbelianCoverHomology
import all TopologyByExample.Theorems.AbelianCoverHomology
import TopologyByExample.Theorems.CyclicFilling

/-!
# Detecting odd-dimensional cycles with a finite cyclic retract

Use a pair of chain maps between acyclic free chains and the cyclic
resolution. Differences and norms cannot generate a basis vector.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.CWComplexes.CyclicChains

universe u

variable {G C : Type u} [CommGroup G] [CommGroup C]

private theorem free_label {S : Type u} [MulAction G S] [IsCancelSMul G S] (r : G →* C) :
    ∃ l : S → C, ∀ (g : G) (a : S), l (g • a) = r g * l a := by
  let q : S → MulAction.orbitRel.Quotient G S := Quotient.mk _
  let s (a : S) := (q a).out
  have hs (a : S) : ∃ g : G, g • s a = a := Quotient.eq.mp (Quotient.out_eq (q a)).symm
  choose c hc using hs
  refine ⟨fun a ↦ r (c a), fun g a ↦ ?_⟩
  have he : s (g • a) = s a :=
    congrArg Quotient.out (show q (g • a) = q a from Quotient.eq.mpr ⟨g, rfl⟩)
  rw [← map_mul]
  apply congrArg r
  apply IsCancelSMul.right_cancel _ _ (s a)
  rw [mul_smul, hc, ← he, hc]

omit [CommGroup C] in
private theorem aug_project {S : Type u} (l : S → C) (z : S →₀ ℤ) :
    project (fun _ : C ↦ ()) (project l z) = Finsupp.single () (augmentation S z) := by
  induction z using Finsupp.induction_linear with
  | zero => simp
  | add _ _ ha hb => rw [map_add, map_add, map_add, ha, hb, Finsupp.single_add]
  | single a r =>
    simp only [project, Finsupp.lmapDomain_apply, Finsupp.mapDomain_single,
      augmentation, Finsupp.lsum_single, LinearMap.id_apply]

section

variable [Fintype C]

private theorem map_alt {S T : Type u} [MulAction C S] [MulAction C T]
    (g : C) (f : (S →₀ ℤ) →ₗ[ℤ] (T →₀ ℤ))
    (he : ∀ h : C, ∀ z, f (translate h z) = translate h (f z)) (n : ℕ) (z : S →₀ ℤ) :
    f (alt g n z) = alt g n (f z) := by
  unfold alt
  split <;> simp only [diff, LinearMap.sub_apply, LinearMap.id_apply, norm, LinearMap.sum_apply,
    map_sub, map_sum, he]

private theorem alt_rev {S : Type u} [MulAction C S] (g : C) (n : ℕ) (z : S →₀ ℤ) :
    alt g (n + 1) (alt g n z) = 0 := by
  simpa only [alt, Nat.even_add_one, not_not] using alt_alt g (n + 1) z

private theorem lift_alt {S : Type u} [MulAction G S] [IsCancelSMul G S] (r : G →* C)
    (g : C) (n : ℕ) (f : (S →₀ ℤ) →ₗ[ℤ] (C →₀ ℤ))
    (he : ∀ h : G, ∀ z, f (translate h z) = translate (r h) (f z))
    (hf : ∀ z, f z ∈ LinearMap.range (alt g n)) :
    ∃ F : (S →₀ ℤ) →ₗ[ℤ] (C →₀ ℤ), (∀ h : G, ∀ z, F (translate h z) = translate (r h) (F z)) ∧
      ∀ z, alt g n (F z) = f z := by
  let : MulAction G C := MulAction.compHom _ r
  exact equivariant_lift (G := G) _ _ (fun h z ↦ alt_translate g n (r h) z) he hf

private noncomputable def bad (g : C) : Submodule ℤ (C →₀ ℤ) :=
  LinearMap.range (diff g) ⊔ LinearMap.range (norm C)

private theorem alt_bad {g : C} {n : ℕ} {z : C →₀ ℤ} (h : z ∈ LinearMap.range (alt g n)) :
    z ∈ bad g := by
  unfold alt at h
  split at h
  · exact Submodule.mem_sup_left h
  · exact Submodule.mem_sup_right h

end

variable {X : Type u} [TopologicalSpace X]

/-- An acyclic free chain complex for a group admitting a nontrivial
finite cyclic retract has nonzero orbit homology in every odd degree. -/
theorem odd_homology_of_cyclic_retract [Finite C] [Nontrivial C] [Nonempty X]
    (i : C →* G) (r : G →* C) (hr : ∀ t, r (i t) = t) (g : C)
    (hg : ∀ t : C, t ∈ Submonoid.powers g)
    (A : ℕ → Type u) [∀ n, MulAction G (A n)] [∀ n, IsCancelSMul G (A n)]
    (d : ∀ n, (A (n + 1) →₀ ℤ) →ₗ[ℤ] (A n →₀ ℤ))
    (dd : ∀ n z, d n (d (n + 1) z) = 0)
    (de : ∀ n (h : G) z, d n (translate h z) = translate h (d n z))
    (zero : ∀ z, z ∈ LinearMap.range (d 0) ↔ augmentation (A 0) z = 0)
    (acyc : ∀ n z, d n z = 0 → z ∈ LinearMap.range (d (n + 1)))
    (π : ∀ n, A n → SheetCover.Simplex X n) (onto : ∀ n, Function.Surjective (π n))
    (orb : ∀ n a b, π n a = π n b ↔ ∃ h : G, h • b = a)
    (proj : ∀ n z, concreteBoundary ℤ X n (project (π (n + 1)) z) = project (π n) (d n z))
    (m : ℕ) (hm : Even m) : ¬ Subsingleton (SingularHomology ℤ X (m + 1)) := by
  classical
  let : Fintype C := Fintype.ofFinite C
  let : ∀ n, MulAction C (A n) := fun _ ↦ MulAction.compHom _ i
  let Det (n : ℕ) (F : (A n →₀ ℤ) →ₗ[ℤ] (C →₀ ℤ)) (z : A n →₀ ℤ) :=
    (∀ (h : G) x, F (translate h x) = translate (r h) (F x)) ∧
    (∀ b, F (d n b) ∈ LinearMap.range (alt g n)) ∧
    F z ∉ bad g ∧ alt g n z ∈ LinearMap.range (d n)
  have start : ∃ F z, Det 0 F z := by
    obtain ⟨l, hl⟩ := free_label (S := A 0) r
    obtain ⟨a, -⟩ := onto 0 (ContinuousMap.const _ (Classical.arbitrary X))
    refine ⟨project l, Finsupp.single a 1, ?_, ?_, ?_, ?_⟩
    · intro h z
      have hh : l ∘ (h • ·) = (r h • ·) ∘ l := funext (hl h)
      simp only [project, translate, Finsupp.lmapDomain_apply, ← Finsupp.mapDomain_comp, hh]
    · intro b
      rw [alt, ite_eq_left (show Even (0 : ℕ) from ⟨0, rfl⟩)]
      apply ker_project hg (fun _ : C ↦ ()) (fun x y ↦
        ⟨fun _ ↦ ⟨x * y⁻¹, by simp⟩, fun _ ↦ rfl⟩) (fun _ ↦ ⟨1, rfl⟩)
      rw [aug_project, (zero _).mp ⟨b, rfl⟩, Finsupp.single_zero]
    · intro h
      obtain ⟨_, ⟨x, rfl⟩, _, ⟨y, rfl⟩, he⟩ := Submodule.mem_sup.mp h
      simp only [project, Finsupp.lmapDomain_apply, Finsupp.mapDomain_single] at he
      exact not_single_diff_norm g (l a) x y he.symm
    rw [zero, alt, ite_eq_left (show Even (0 : ℕ) from ⟨0, rfl⟩)]
    simp only [diff, LinearMap.sub_apply, LinearMap.id_apply, map_sub, translate,
      Finsupp.lmapDomain_apply, Finsupp.mapDomain_single, augmentation, Finsupp.lsum_single,
      LinearMap.id_apply, sub_self]
  have step (n : ℕ) (F z) (h : Det n F z) :
      ∃ F' y, Det (n + 1) F' y ∧ d n y = alt g n z := by
    obtain ⟨he, hF, hz, y, hy⟩ := h
    obtain ⟨F', he', hF'⟩ := lift_alt r g n (F.comp (d n))
      (by intro t w; rw [LinearMap.comp_apply, de, he, LinearMap.comp_apply]) hF
    simp only [LinearMap.comp_apply] at hF'
    refine ⟨F', y, ⟨he', ?_, ?_, ?_⟩, hy⟩
    · intro b
      exact alt_exact hg n _ (by rw [hF', dd, map_zero])
    · intro hb
      apply hz
      have heC (t : C) (x) : F (translate t x) = translate t (F x) := by
        change F (translate (i t) x) = _
        rw [he, hr]
      have hh : F z - F' y ∈ bad g := by
        apply alt_bad (n := n + 1)
        exact alt_exact hg n _ (by rw [map_sub, hF', hy, map_alt g F heC, sub_self])
      simpa only [sub_add_cancel] using add_mem hh hb
    apply acyc
    rw [map_alt g (d n) (fun t ↦ de n (i t)), hy, alt_rev]
  have all (n : ℕ) : ∃ F z, Det n F z := by
    induction n with
    | zero => exact start
    | succ n ih =>
      obtain ⟨F, z, hz⟩ := ih
      obtain ⟨F', y, hy, -⟩ := step n F z hz
      exact ⟨F', y, hy⟩
  intro ht
  obtain ⟨F, z, hz⟩ := all m
  obtain ⟨F', y, ⟨he, hF, hy, -⟩, hd⟩ := step m F z hz
  have hc : concreteBoundary ℤ X m (project (π (m + 1)) y) = 0 := by
    rw [proj, hd, alt, ite_eq_left hm]
    change project _ (translate (i g) z - z) = 0
    rw [map_sub, project_translate _ (orb m), sub_self]
  obtain ⟨b, hb⟩ := concrete_boundary_exists _ hc
  obtain ⟨a, ha⟩ := project_surjective _ (onto (m + 2)) b
  have hrel := (project_eq_zero_iff (H := (⊤ : Subgroup G)) _ (onto (m + 1))
    (fun p q ↦ by simpa using orb _ p q) (y - d (m + 1) a)).mp (by
      rw [map_sub, ← proj, ha, hb, sub_self])
  have hm : F' (y - d (m + 1) a) ∈ bad g := by
    refine show y - d (m + 1) a ∈ (bad g).comap F' from ?_
    apply Submodule.span_le.mpr _ hrel
    rintro _ ⟨t, -, w, rfl⟩
    change F' (translate t w - w) ∈ bad g
    rw [map_sub, he]
    exact Submodule.mem_sup_left (diff_mem hg (F' w) (r t))
  rw [map_sub] at hm
  apply hy
  simpa only [sub_add_cancel] using add_mem hm (alt_bad (hF a))

end TopologyByExample.CWComplexes.CyclicChains
