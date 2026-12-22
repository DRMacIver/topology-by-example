/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CopyHomotopy
import TopologyByExample.Theorems.CopyLifts

/-!
# Filling positive cycles for a split extension

Lift the retraction onto the section to the free resolution. Modulo kernel
relations, this lift and the identity intertwine the same action. Comparing
them reduces a filling for the whole group to one filling modulo the kernel
and another modulo the image of the section.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Copies

open CWComplexes.CyclicChains

universe u

variable {W : Type u} [Group W] {K : Type*} [Group K]
  (A : ℕ → Type u) [∀ n, MulAction W (A n)] [∀ n, IsCancelSMul W (A n)]
  (d : ∀ n, (A (n + 1) →₀ ℤ) →ₗ[ℤ] (A n →₀ ℤ))
  (dd : ∀ n z, d n (d (n + 1) z) = 0)
  (de : ∀ n (g : W) z, d n (translate g z) = translate g (d n z))
  (h0 : ∀ z, z ∈ LinearMap.range (d 0) ↔ augmentation (A 0) z = 0)
  (hp : ∀ n z, d n z = 0 → z ∈ LinearMap.range (d (n + 1)))

include dd de h0 hp in
/-- If every positive cycle bounds after taking coinvariants by the kernel
and likewise by the section, the same holds for the split extension. -/
theorem split_fills (p : W →* K) (s : K →* W) (hs : ∀ k, p (s k) = k)
    (hker : ∀ n, Fills A d p.ker n) (hsfill : ∀ n, Fills A d s.range n) (n : ℕ) :
    Fills A d (⊤ : Subgroup W) n := by
  let H : Subgroup W := ⊤
  let t := s.comp (p.comp H.subtype)
  obtain ⟨f, hf⟩ := lift A d dd de h0 hp H t
  have hn (h : H) (k : W) (hk : k ∈ p.ker) : t h * k * (t h)⁻¹ ∈ p.ker := by
    simp [MonoidHom.mem_ker, MonoidHom.mem_ker.mp hk]
  have hi (m : ℕ) (h : H) (x : A m →₀ ℤ) :
      translate (h : W) x - translate (t h) x ∈ rels p.ker (A m) := by
    have hk : (h : W) * (t h)⁻¹ ∈ p.ker := by simp [MonoidHom.mem_ker, t, hs]
    simpa only [diff, LinearMap.sub_apply, LinearMap.id_apply, ← translate_mul,
      inv_mul_cancel_right] using diff_mem_rels hk (translate (t h) x)
  obtain ⟨P, he, hP⟩ := increasing_homotopy_of_normalizes A d dd de h0 H (fun _ ↦ p.ker) t
    monotone_const n (fun _ _ ↦ hn) (identity A d) f hi
    (by intros; rw [hf, sub_self]; exact zero_mem _) (fun m _ ↦ hker m)
  intro z hz
  have ht (h : H) : t h ∈ s.range := ⟨p h, rfl⟩
  have hdz : d n (f.app (n + 1) z) ∈ rels s.range (A n) := by
    rw [f.comm]
    exact map_relations H s.range t ht _ (hf n) hz
  obtain ⟨v, hv⟩ := hsfill n _ hdz
  have hy : d n (z - f.app (n + 1) z - P (d n z)) ∈ rels p.ker (A n) := hP z
  obtain ⟨u, hu⟩ := hker n _ hy
  have hrel := map_relations H s.range t ht P he hz
  refine ⟨u + v, ?_⟩
  have hb := add_mem (rels_mono (le_top (a := p.ker)) hu)
    (rels_mono (le_top (a := s.range)) (add_mem hv hrel))
  rw [map_add]
  convert hb using 1
  abel

end TopologyByExample.Copies
