/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Polish
import TopologyByExample.OpenProblems.Resolved.HeisLift
import Mathlib.Tactic
import Mathlib.Topology.MetricSpace.Ultra.TotallySeparated

/-!
# A homogeneous Polish space that is not bihomogeneous

The space is the quotient of the product of the real and the `2`-adic Heisenberg group by the
diagonal copy of the integral Heisenberg group. It is a compact metrizable coset space, hence
homogeneous. A homeomorphism lifts to the product and acts on the `2`-adic coordinate, near the
identity, as `c ↦ g φ(c)` for a local automorphism `φ` of the integral group. If it exchanged the
points represented by `1` and by a generic `2`-adic element, `φ` would be inversion modulo the
centre, and therefore trivial on the centre, which is impossible for a generic element.

The existence of such spaces is due to K. Kuperberg, *On the bihomogeneity problem of Knaster*,
Trans. Amer. Math. Soc. 321 (1990). The use of the local automorphisms of a non-abelian structure
group follows A. Clark and R. Fokkink, *Bihomogeneity of solenoids*, Algebr. Geom. Topol. 2
(2002).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.HeisenbergNilmanifold

private theorem generators {S : Subgroup (Heis ℤ)} (ha : (⟨1, 0, 0⟩ : Heis ℤ) ∈ S)
    (hb : (⟨0, 1, 0⟩ : Heis ℤ) ∈ S) (hc : (⟨0, 0, 1⟩ : Heis ℤ) ∈ S) (γ : Heis ℤ) : γ ∈ S := by
  have pa (n : ℤ) : (⟨n, 0, 0⟩ : Heis ℤ) ∈ S := by
    induction n using Int.induction_on with
    | zero => exact one_mem S
    | succ n ih => convert! mul_mem ih ha using 1
    | pred n ih => convert! mul_mem ih (inv_mem ha) using 1; ext <;> simp [sub_eq_add_neg]
  have pb (n : ℤ) : (⟨0, n, 0⟩ : Heis ℤ) ∈ S := by
    induction n using Int.induction_on with
    | zero => exact one_mem S
    | succ n ih => convert! mul_mem ih hb using 1
    | pred n ih => convert! mul_mem ih (inv_mem hb) using 1
  have pc (n : ℤ) : (⟨0, 0, n⟩ : Heis ℤ) ∈ S := by
    induction n using Int.induction_on with
    | zero => exact one_mem S
    | succ n ih => convert! mul_mem ih hc using 1
    | pred n ih => convert! mul_mem ih (inv_mem hc) using 1; ext <;> simp [sub_eq_add_neg]
  convert! mul_mem (mul_mem (pb γ.b) (pa γ.a)) (pc γ.c) using 1
  ext <;> simp

private theorem intMap_injective : Function.Injective (intMap ℤ_[2]) := by
  intro x y h
  have h1 := congrArg Heis.a h
  have h2 := congrArg Heis.b h
  have h3 := congrArg Heis.c h
  simp only [Heis.map_a, Heis.map_b, Heis.map_c, eq_intCast, Int.cast_inj] at h1 h2 h3
  exact Heis.ext h1 h2 h3

private instance : PreconnectedSpace (Heis ℝ) :=
  Heis.coordsHomeo.symm.surjective.denseRange.preconnectedSpace
    Heis.coordsHomeo.symm.continuous

private theorem no_swap {g : Heis ℤ_[2]} (hg : Generic g) (h : C(Nil, Nil))
    (h1 : h ((1 : Big) : Nil) = (((1, g) : Big) : Nil))
    (h2 : h (((1, g) : Big) : Nil) = ((1 : Big) : Nil)) : False := by
  obtain ⟨L₀, hL₀⟩ := exists_lift h
  -- normalise the lift at the identity
  obtain ⟨L, hL, hL1⟩ : ∃ L : C(Big, Big), (∀ w, (L w : Nil) = h w) ∧ L 1 = (1, g) := by
    have : (L₀ 1)⁻¹ * (1, g) ∈ Lattice := by
      rw [← QuotientGroup.eq, hL₀, h1]
    refine ⟨⟨fun w ↦ L₀ w * ((L₀ 1)⁻¹ * (1, g)), by fun_prop⟩, fun w ↦ ?_, by simp⟩
    rw [← hL₀, eq_comm, QuotientGroup.eq]
    simpa using this
  let ρ (c : Heis ℤ_[2]) : Heis ℤ_[2] := (L (1, c)).2
  have hρ : Continuous ρ := by fun_prop
  have hρx (x : Heis ℝ) (c : Heis ℤ_[2]) : (L (x, c)).2 = ρ c := by
    have hc : Continuous fun x : Heis ℝ ↦ (L (x, c)).2 := by fun_prop
    have := (isPreconnected_univ.image _ hc.continuousOn).subsingleton
    exact this (mem_image_of_mem _ (mem_univ x)) (mem_image_of_mem _ (mem_univ 1))
  have ρ1 : ρ 1 = g := congrArg Prod.snd hL1
  -- the cocycle
  have ex (c : Heis ℤ_[2]) (γ : Heis ℤ) :
      ∃ δ, L (1, c * intMap _ γ) = L ((intMap ℝ γ)⁻¹, c) * diag δ := by
    have : (L ((intMap ℝ γ)⁻¹, c))⁻¹ * L (1, c * intMap _ γ) ∈ Lattice := by
      rw [← QuotientGroup.eq, hL, hL]
      congr 1
      rw [QuotientGroup.eq]
      exact ⟨γ, by ext1 <;> simp⟩
    obtain ⟨δ, hδ⟩ := this
    exact ⟨δ, by rw [hδ]; group⟩
  choose δ hδ using ex
  have hρδ (c : Heis ℤ_[2]) (γ : Heis ℤ) : ρ (c * intMap _ γ) = ρ c * intMap _ (δ c γ) := by
    have := congrArg Prod.snd (hδ c γ)
    rwa [Prod.snd_mul, hρx, hρx] at this
  have cocycle (c : Heis ℤ_[2]) (γ γ' : Heis ℤ) :
      δ c (γ * γ') = δ c γ * δ (c * intMap _ γ) γ' := by
    apply intMap_injective
    apply mul_left_cancel (a := ρ c)
    rw [← hρδ, map_mul, map_mul, ← mul_assoc, ← mul_assoc, hρδ, hρδ]
  have δ1 (c : Heis ℤ_[2]) : δ c 1 = 1 := by
    have := cocycle c 1 1
    simpa using this
  -- the cocycle is locally constant
  have loc (γ : Heis ℤ) (c : Heis ℤ_[2]) : ∀ᶠ d in 𝓝 c, δ d γ = δ c γ := by
    obtain ⟨V, hV, h1V, hsep⟩ := exists_separating
    let G (d : Heis ℤ_[2]) : Big := (L ((intMap ℝ γ)⁻¹, d))⁻¹ * L (1, d * intMap _ γ)
    have hG : Continuous G := by fun_prop
    have hGδ (d) : G d = diag (δ d γ) := by simp only [G]; rw [hδ]; group
    have hO : IsOpen ((fun d ↦ (G c)⁻¹ * G d) ⁻¹' V) := hV.preimage (by fun_prop)
    filter_upwards [hO.mem_nhds (by simpa using h1V)] with d hd
    have := hsep ((δ c γ)⁻¹ * δ d γ) (by
      rw [map_mul, map_inv, ← hGδ, ← hGδ]; exact hd)
    exact (inv_mul_eq_one.1 this).symm
  obtain ⟨K, hK⟩ := exists_level
    (fun S ↦ ∀ c ∈ S, ∀ d ∈ S, δ d ⟨1, 0, 0⟩ = δ c ⟨1, 0, 0⟩ ∧ δ d ⟨0, 1, 0⟩ = δ c ⟨0, 1, 0⟩ ∧
      δ d ⟨0, 0, 1⟩ = δ c ⟨0, 0, 1⟩)
    (fun S T hST h c hc d hd ↦ h c (hST hc) d (hST hd)) (fun c ↦
      ⟨_, (loc ⟨1, 0, 0⟩ c).and ((loc ⟨0, 1, 0⟩ c).and (loc ⟨0, 0, 1⟩ c)), fun d hd e he ↦
        ⟨he.1.trans hd.1.symm, he.2.1.trans hd.2.1.symm, he.2.2.trans hd.2.2.symm⟩⟩)
  have base (c u : Heis ℤ_[2]) (hu : u ∈ congSubgroup K) := hK c c (by simp [one_mem]) (c * u)
    (by simpa using hu)
  let S : Subgroup (Heis ℤ) :=
    { carrier := {γ | ∀ c, ∀ u ∈ congSubgroup K, δ (c * u) γ = δ c γ}
      one_mem' := fun c u _ ↦ by rw [δ1, δ1]
      mul_mem' := by
        intro γ γ' h h' c u hu
        rw [cocycle, cocycle, h c u hu]
        congr 1
        have hn := (inferInstance : (congSubgroup K).Normal).conj_mem u hu (intMap _ γ)⁻¹
        rw [← h' (c * intMap _ γ) _ hn]
        congr 1
        group
      inv_mem' := by
        intro γ h c u hu
        have e (c) : δ c γ⁻¹ = (δ (c * intMap _ γ⁻¹) γ)⁻¹ := by
          rw [eq_inv_iff_mul_eq_one, ← cocycle, inv_mul_cancel, δ1]
        rw [e, e]
        congr 1
        have hn := (inferInstance : (congSubgroup K).Normal).conj_mem u hu (intMap _ γ⁻¹)⁻¹
        rw [← h (c * intMap _ γ⁻¹) _ hn]
        congr 1
        group }
  have const (γ : Heis ℤ) (c u : Heis ℤ_[2]) (hu : u ∈ congSubgroup K) :
      δ (c * u) γ = δ c γ :=
    generators (S := S) (fun c u hu ↦ (base c u hu).1) (fun c u hu ↦ (base c u hu).2.1)
      (fun c u hu ↦ (base c u hu).2.2) γ c u hu
  have memU (γ : Heis ℤ) (hγ : Cong (2 ^ K) γ) : intMap _ γ ∈ congSubgroup K := by
    have key (n : ℤ) (hn : ((2 ^ K : ℕ) : ℤ) ∣ n) : (2 : ℤ_[2]) ^ K ∣ (n : ℤ_[2]) := by
      have := map_dvd (Int.castRingHom ℤ_[2]) hn
      simpa using this
    exact mem_congSubgroup.2 ⟨key _ hγ.1, key _ hγ.2.1, key _ hγ.2.2⟩
  -- an element of the integral coset of `g` in the congruence subgroup
  obtain ⟨γ₀, hγ₀⟩ : ∃ γ₀ : Heis ℤ, g * intMap _ γ₀ ∈ congSubgroup K := by
    let M := Heis.map (PadicInt.toZModPow K : ℤ_[2] →+* ZMod (2 ^ K)) g⁻¹
    obtain ⟨a, ha⟩ := ZMod.intCast_surjective M.a
    obtain ⟨b, hb⟩ := ZMod.intCast_surjective M.b
    obtain ⟨c, hc⟩ := ZMod.intCast_surjective M.c
    refine ⟨⟨a, b, c⟩, ?_⟩
    rw [congSubgroup, MonoidHom.mem_ker, map_mul]
    have : Heis.map (PadicInt.toZModPow K : ℤ_[2] →+* ZMod (2 ^ K)) (intMap _ ⟨a, b, c⟩) = M := by
      ext <;> simp [ha, hb, hc]
    rw [this, ← map_mul, mul_inv_cancel, map_one]
  obtain ⟨⟨x, hx⟩, ⟨y, hy⟩, ⟨z, hz⟩⟩ := mem_congSubgroup.1 hγ₀
  have hw : (⟨(2 ^ K : ℕ) * x, (2 ^ K : ℕ) * y, (2 ^ K : ℕ) * z⟩ : Heis ℤ_[2]) =
      g * intMap _ γ₀ := by
    ext
    · rw [hx]; push_cast; rfl
    · rw [hy]; push_cast; rfl
    · rw [hz]; push_cast; rfl
  obtain ⟨γ₂, hγ₂⟩ : ∃ γ₂, intMap _ γ₂ = ρ g := by
    have : L (1, g) ∈ Lattice := by
      have h3 : ((1 : Big) : Nil) = L (1, g) := by rw [hL, h2]
      rw [QuotientGroup.eq] at h3
      simpa using h3
    obtain ⟨γ₂, h⟩ := this
    exact ⟨γ₂, congrArg Prod.snd h⟩
  refine no_inversion hg (m := 2 ^ K) (by positivity) ρ hρ (δ 1) ?_ ?_ x y z γ₀
    (γ₂ * δ g γ₀) hw ?_
  · intro γ γ' hγ _
    rw [cocycle, const γ' 1 _ (memU γ hγ)]
  · intro γ _
    have := hρδ 1 γ
    rwa [one_mul, ρ1] at this
  · rw [hw, hρδ, map_mul, hγ₂]

/-- The Heisenberg quotient is homogeneous. -/
private theorem nil_homogeneous : HomogeneousSpace Nil := by
  constructor
  intro x y
  obtain ⟨w, rfl⟩ := MulAction.exists_smul_eq Big x y
  exact ⟨Homeomorph.smul w, rfl⟩

/-- There is a homogeneous Polish space which is not bihomogeneous. -/
public theorem op4903 : FrontierMined.PolishFrontierHomogeneousNotBihomogeneous := by
  refine ⟨Nil, inferInstance, nil_isCompletelyMetrizable, nil_separable, nil_homogeneous, ?_⟩
  intro hb
  obtain ⟨g, hg⟩ := exists_generic
  obtain ⟨h, h1, h2⟩ := hb.out ((1 : Big) : Nil) (((1, g) : Big) : Nil)
  exact no_swap hg ⟨h, h.continuous⟩ h1 h2

end TopologyByExample.OpenProblems.Resolved.HeisenbergNilmanifold
