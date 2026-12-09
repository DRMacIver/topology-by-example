/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1

/-!
# TBE-OP-2332: the discrete group `ℤ` cancels from products of abelian topological groups

We disprove `ArhangelskiiTkachenkoGroups1.At132AbelianCancellationDiscreteInt`
(Arhangel'skii–Tkachenko, *Topological Groups and Related Structures*, Open Problem 1.3.2), which
asks for Hausdorff abelian topological groups `G` and `H` that are not topologically isomorphic
although `G × ℤ` and `H × ℤ` are (with `ℤ` discrete). There are none: if `G × ℤ ≅ H × ℤ` then
`G ≅ H`, and no separation axiom is needed.

The result is due to De Kui Peng and Wei He, *On cancellable abelian groups*, Topology Appl. 235
(2018) 346–351, as recorded in M. Tkachenko's *Report on solutions to open problems from the book
"Topological groups and related structures"*, Questions Answers Gen. Topology 37 (2019), item 2
(read). We could not obtain Peng and He's paper and saw only its abstract and the zbMATH review,
so the argument below is not taken from it: it is an independent elementary proof, written out
with OpenAI Codex during a literature search and checked and rearranged here.

## The proof

Let `F : G × ℤ → H × ℤ` be a topological isomorphism and `f = pr₂ ∘ F : G × ℤ → ℤ`, a continuous
surjective homomorphism; `F` restricts to a topological isomorphism of `ker f` onto `H × 0`. Write
`f (g, n) = φ g + a n`. It remains to identify `ker f` with `G`.

* If `φ = 0` then `a = ±1` and `ker f = G × 0`.
* Otherwise `φ(G) = dℤ` with `d ≠ 0`; put `r = φ / d`, a continuous homomorphism `G → ℤ`, and fix
  `u` with `r u = 1`. Surjectivity of `f` gives integers `x`, `y` with `x a + y d = 1`. The maps
  `Θ g = (g + (a - 1) r(g) u, -d r(g))` and `Ψ (g, n) = g + ((x - 1) r(g) - y n) u` are continuous
  homomorphisms; `Θ` maps into `ker f`, `Ψ ∘ Θ = id`, and `Θ ∘ Ψ = id` on `ker f`. (This packages
  the decomposition `G ≅ ker r × ℤ` and the kernel `{(a t, -d t)}` of `(m, n) ↦ d m + a n` used in
  the written-out proof.)

The isomorphism `G → H` is then `g ↦ pr₁ (F (Θ g))`, with inverse `h ↦ Ψ (F⁻¹ (h, 0))`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2332

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1

section Kernel

variable {G : Type} [AddCommGroup G] [TopologicalSpace G] [IsTopologicalAddGroup G]

/-- For a continuous surjective homomorphism `f : G × ℤ → ℤ` (with `ℤ` discrete), continuous
homomorphisms `Θ : G → G × ℤ` and `Ψ : G × ℤ → G` that identify `G` with `ker f`. -/
theorem exists_kernel_equiv :
    letI : TopologicalSpace ℤ := ⊥
    ∀ f : G × ℤ →+ ℤ, Continuous f → Function.Surjective f →
      ∃ (Θ : G →+ G × ℤ) (Ψ : G × ℤ →+ G), Continuous Θ ∧ Continuous Ψ ∧
        (∀ g, f (Θ g) = 0) ∧ (∀ g, Ψ (Θ g) = g) ∧ (∀ p, f p = 0 → Θ (Ψ p) = p) := by
  let : TopologicalSpace ℤ := ⊥
  intro f hf hsurj
  have : DiscreteTopology ℤ := ⟨rfl⟩
  set a : ℤ := f (0, 1) with ha
  let φ : G →+ ℤ := f.comp (AddMonoidHom.inl G ℤ)
  have hφc : Continuous φ := hf.comp (continuous_id.prodMk continuous_const)
  have hfφ : ∀ p : G × ℤ, f p = φ p.1 + a * p.2 := by
    intro p
    have : p = (p.1, 0) + p.2 • ((0 : G), (1 : ℤ)) := by ext <;> simp
    rw [this, map_add, map_zsmul]
    simp [φ, ha, mul_comm]
  by_cases hφ0 : ∀ g, φ g = 0
  · -- the case `φ = 0`
    obtain ⟨p, hp⟩ := hsurj 1
    rw [hfφ, hφ0, zero_add] at hp
    have ha0 : a ≠ 0 := by rintro h; rw [h, zero_mul] at hp; exact zero_ne_one hp
    refine ⟨AddMonoidHom.inl G ℤ, AddMonoidHom.fst G ℤ, continuous_id.prodMk continuous_const,
      continuous_fst, fun g => ?_, fun g => rfl, fun p hp0 => ?_⟩
    · rw [hfφ]; simp [hφ0]
    · rw [hfφ, hφ0, zero_add] at hp0
      have h2 : p.2 = 0 := (mul_eq_zero.mp hp0).resolve_left ha0
      ext <;> simp [h2]
  · push Not at hφ0
    obtain ⟨d, hd⟩ := (AddSubgroup.isAddCyclic φ.range).exists_generator
    have hdvd : ∀ g, (d : ℤ) ∣ φ g := by
      intro g
      obtain ⟨k, hk⟩ := AddSubgroup.mem_zmultiples_iff.mp (hd ⟨φ g, g, rfl⟩)
      refine ⟨k, ?_⟩
      have := congrArg Subtype.val hk
      simp only [AddSubgroup.coe_zsmul, smul_eq_mul] at this
      rw [← this, mul_comm]
    obtain ⟨u, hu⟩ := d.property
    have hd0 : (d : ℤ) ≠ 0 := by
      intro h0
      obtain ⟨g, hg⟩ := hφ0
      obtain ⟨k, hk⟩ := hdvd g
      exact hg (by rw [hk, h0, zero_mul])
    let r : G →+ ℤ := AddMonoidHom.mk' (fun g => φ g / d) (fun g h => by
      simp only [map_add]
      exact Int.add_ediv_of_dvd_left (hdvd g))
    have hr : ∀ g, φ g = d * r g := fun g => (Int.mul_ediv_cancel' (hdvd g)).symm
    have hrc : Continuous r := (continuous_of_discreteTopology (f := fun n : ℤ => n / d)).comp hφc
    have hru : r u = 1 := by
      change φ u / d = 1
      rw [hu]; exact Int.ediv_self hd0
    obtain ⟨p₀, hp₀⟩ := hsurj 1
    set x : ℤ := p₀.2
    set y : ℤ := r p₀.1
    have hxy : x * a + y * (d : ℤ) = 1 := by
      rw [hfφ, hr] at hp₀; linear_combination hp₀
    set D : ℤ := (d : ℤ)
    let Θ : G →+ G × ℤ := AddMonoidHom.mk'
      (fun g => (g + ((a - 1) * r g) • u, -(D * r g))) (fun g h => by
        ext
        · simp only [map_add, Prod.fst_add, mul_add, add_zsmul]; abel
        · simp only [map_add, Prod.snd_add]; ring)
    let Ψ : G × ℤ →+ G := AddMonoidHom.mk'
      (fun p => p.1 + ((x - 1) * r p.1 - y * p.2) • u) (fun p q => by
        simp only [Prod.fst_add, Prod.snd_add, map_add]
        rw [show (x - 1) * (r p.1 + r q.1) - y * (p.2 + q.2) =
          ((x - 1) * r p.1 - y * p.2) + ((x - 1) * r q.1 - y * q.2) by ring, add_zsmul]
        abel)
    have hrsmul : ∀ (g : G) (c : ℤ), r (g + c • u) = r g + c := by
      intro g c; rw [map_add, map_zsmul, hru, smul_eq_mul, mul_one]
    have hΘc : Continuous Θ := by
      refine Continuous.prodMk ?_ ?_
      · exact continuous_id.add
          ((continuous_of_discreteTopology (f := fun n : ℤ => n • u)).comp
            ((continuous_of_discreteTopology (f := fun n : ℤ => (a - 1) * n)).comp hrc))
      · exact (continuous_of_discreteTopology (f := fun n : ℤ => -(D * n))).comp hrc
    have hΨc : Continuous Ψ := by
      refine continuous_fst.add ?_
      exact (continuous_of_discreteTopology (f := fun n : ℤ => n • u)).comp
        (continuous_of_discreteTopology (f := fun q : ℤ × ℤ => (x - 1) * q.1 - y * q.2) |>.comp
          ((hrc.comp continuous_fst).prodMk continuous_snd))
    refine ⟨Θ, Ψ, hΘc, hΨc, fun g => ?_, fun g => ?_, fun p hp => ?_⟩
    · change f (g + ((a - 1) * r g) • u, -(D * r g)) = 0
      rw [hfφ]
      simp only [hr, hrsmul]
      ring
    · change g + ((a - 1) * r g) • u +
          ((x - 1) * r (g + ((a - 1) * r g) • u) - y * -(D * r g)) • u = g
      rw [hrsmul, add_assoc, ← add_zsmul]
      have : (a - 1) * r g + ((x - 1) * (r g + (a - 1) * r g) - y * -(D * r g)) = 0 := by
        linear_combination (r g) * hxy
      rw [this, zero_zsmul, add_zero]
    · rw [hfφ, hr] at hp
      obtain ⟨g, n⟩ := p
      simp only at hp
      change (g + ((x - 1) * r g - y * n) • u +
          ((a - 1) * r (g + ((x - 1) * r g - y * n) • u)) • u,
          -(D * r (g + ((x - 1) * r g - y * n) • u))) = (g, n)
      rw [hrsmul]
      ext
      · simp only
        rw [add_assoc, ← add_zsmul]
        have : (x - 1) * r g - y * n + (a - 1) * (r g + ((x - 1) * r g - y * n)) = 0 := by
          linear_combination (r g) * hxy - y * hp
        rw [this, zero_zsmul, add_zero]
      · simp only
        linear_combination n * hxy - x * hp

end Kernel

/-- **TBE-OP-2332** is false: if `G × ℤ` and `H × ℤ` are topologically isomorphic (with `ℤ`
discrete), so are `G` and `H` (Peng–He, 2018). -/
theorem disproved : ¬ At132AbelianCancellationDiscreteInt := by
  let : TopologicalSpace ℤ := ⊥
  rintro ⟨G, H, _, _, _, _, hG, -, hH, -, ⟨F, hF⟩, hne⟩
  apply hne
  let f : G × ℤ →+ ℤ := AddMonoidHom.mk' (fun p => (F p).2) (fun p q => by
    simp [hF])
  have hfc : Continuous f := continuous_snd.comp F.continuous
  have hfs : Function.Surjective f := fun n => ⟨F.symm (0, n), by simp [f]⟩
  obtain ⟨Θ, Ψ, hΘ, hΨ, hfΘ, hΨΘ, hΘΨ⟩ := exists_kernel_equiv f hfc hfs
  have hF0 : ∀ p, f p = 0 → F p = ((F p).1, 0) := fun p hp => Prod.ext rfl hp
  have hFsymm : ∀ z, F.symm (z + 0) = F.symm z := fun z => by rw [add_zero]
  refine ⟨⟨⟨fun g => (F (Θ g)).1, fun h => Ψ (F.symm (h, 0)), fun g => ?_, fun h => ?_⟩,
    continuous_fst.comp (F.continuous.comp hΘ),
    hΨ.comp (F.symm.continuous.comp (continuous_id.prodMk continuous_const))⟩, fun g g' => ?_⟩
  · change Ψ (F.symm ((F (Θ g)).1, 0)) = g
    rw [← hF0 _ (hfΘ g), Homeomorph.symm_apply_apply, hΨΘ]
  · change (F (Θ (Ψ (F.symm (h, 0))))).1 = h
    have hk : f (F.symm (h, 0)) = 0 := by simp [f]
    rw [hΘΨ _ hk, Homeomorph.apply_symm_apply]
  · change (F (Θ (g + g'))).1 = (F (Θ g)).1 + (F (Θ g')).1
    rw [map_add, hF]
    rfl

end TopologyByExample.OpenProblems.Solutions.TbeOp2332
