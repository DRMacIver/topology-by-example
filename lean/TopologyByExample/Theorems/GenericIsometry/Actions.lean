/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GenericIsometry.Basic

/-!
# From finite colouring tests to fixed points

A fixed-point-free generator would give a finite open cover whose members are moved
away from themselves by every sufficiently small perturbation of the generator. Colouring
an inverse orbit according to this cover contradicts a single finite colouring test.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter Function

namespace TopologyByExample.GenericIsometry

variable {U G : Type} [MetricSpace U] [Group G] [TopologicalSpace G]

/-- Finite colouring tests with the error measured in a neighbourhood of the identity. -/
def Tests (h : G) : Prop :=
  ∀ V ∈ 𝓝 (1 : G), ∀ r : ℕ, ∃ I : Type, Finite I ∧
    ∃ k : I → ℕ, ∀ c : I → Fin r, ∃ i j, c i = c j ∧ (h ^ (k i + 1))⁻¹ * h ^ k j ∈ V

/-- In any subgroup containing the generator the pointwise tests give neighbourhood tests. -/
theorem Model.Full.tests {P : Model U G} {H : Subgroup G} {h : H}
    (hh : P.Full (h : G)) : Tests h := by
  intro V hV r
  rw [(IsInducing.subtypeVal (t := (H : Set G))).nhds_eq_comap] at hV
  obtain ⟨S, hS, hSV⟩ := mem_comap.mp hV
  obtain ⟨F, δ, hδ, hF⟩ := P.radius hS
  obtain ⟨I, hI, k, hk⟩ := hh F δ hδ r
  refine ⟨I, hI, k, fun c ↦ ?_⟩
  obtain ⟨i, j, hij, hg⟩ := hk c
  refine ⟨i, j, hij, hSV (hF _ fun x hx ↦ ?_)⟩
  simp only [Subgroup.coe_one, Subgroup.coe_mul, Subgroup.coe_pow, Subgroup.coe_inv, P.one]
  rw [← (P.iso ((h : G) ^ (k i + 1))).dist_eq, ← P.mul, mul_inv_cancel_left, dist_comm]
  exact hg x hx

section Action

variable {X : Type} [TopologicalSpace X] [T2Space X]

private theorem separate {h : G} {a : G → X → X}
    (hc : Continuous (fun p : G × X ↦ a p.1 p.2)) (ho : ∀ x, a 1 x = x)
    (hn : ∀ x, a h x ≠ x) (x : X) :
    ∃ V ∈ 𝓝 (1 : G), ∃ O : Set X, IsOpen O ∧ x ∈ O ∧
      ∀ v ∈ V, ∀ y ∈ O, ∀ z ∈ O, a h y ≠ a v z := by
  have hu : IsOpen {p : G × X × X | a h p.2.1 ≠ a p.1 p.2.2} :=
    isOpen_ne_fun (hc.comp (continuous_const.prodMk continuous_snd.fst))
      (hc.comp (continuous_fst.prodMk continuous_snd.snd))
  have hx : a h x ≠ a 1 x := by rw [ho]; exact hn x
  obtain ⟨V, W, hV, hv, hW, hw, hs⟩ :=
    mem_nhds_prod_iff'.mp (hu.mem_nhds (x := (1, x, x)) hx)
  obtain ⟨Y, Z, hY, hy, hZ, hz, hYZ⟩ := mem_nhds_prod_iff'.mp (hW.mem_nhds hw)
  exact ⟨V, hV.mem_nhds hv, Y ∩ Z, hY.inter hZ, ⟨hy, hz⟩,
    fun v hv y hy z hz ↦ @hs (v, y, z) ⟨hv, hYZ ⟨hy.1, hz.2⟩⟩⟩

/-- Neighbourhood tests force a fixed point of the generator in each compact action. -/
theorem Tests.fixed [CompactSpace X] [Nonempty X] {h : G} (hh : Tests h) (a : G → X → X)
    (hc : Continuous (fun p : G × X ↦ a p.1 p.2)) (ho : ∀ x, a 1 x = x)
    (hm : ∀ g h x, a (g * h) x = a g (a h x)) : ∃ x, a h x = x := by
  classical
  suffices ∃ x, a h⁻¹ x = x by
    obtain ⟨x, hx⟩ := this
    exact ⟨x, by simpa only [← hm, mul_inv_cancel, ho] using (congrArg (a h) hx).symm⟩
  by_contra! hn
  choose V hV O hO hx hs using separate hc ho hn
  obtain ⟨T, hT⟩ := isCompact_univ.elim_finite_subcover O hO
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hx x⟩)
  have hcover (x : X) : ∃ y : T, x ∈ O y := by
    obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (hT (mem_univ x))
    exact ⟨⟨y, hy⟩, hxy⟩
  choose b hb using hcover
  let e := Fintype.equivFin T
  obtain ⟨I, -, k, hk⟩ := hh (⋂ y : T, V y) (iInter_mem.mpr (fun y ↦ hV _)) _
  let x₀ := Classical.arbitrary X
  let u (i : I) := a (h ^ k i)⁻¹ x₀
  obtain ⟨i, j, hij, hg⟩ := hk (fun i ↦ e (b (u i)))
  have hj : u j ∈ O (b (u i)) := by rw [e.injective hij]; exact hb _
  refine hs _ _ (mem_iInter.mp hg (b (u i))) _ (hb _) _ hj ?_
  simp only [u, ← hm, pow_succ, mul_inv_rev, mul_assoc, mul_inv_cancel, mul_one]

end Action

/-- Passing every test gives a fixed point of the entire closed cyclic subgroup. -/
theorem Model.Full.fixed {P : Model U G} {g : G} (hg : P.Full g) {H : Subgroup G}
    (hH : (H : Set G) = closure {f : G | ∃ k : ℤ, f = g ^ k})
    (X : Type) [TopologicalSpace X] (a : H → X → X)
    [CompactSpace X] [T2Space X] [Nonempty X]
    (hc : Continuous (fun p : H × X ↦ a p.1 p.2)) (ho : ∀ x, a 1 x = x)
    (hm : ∀ g h x, a (g * h) x = a g (a h x)) :
    ∃ x, ∀ f : H, a f x = x := by
  have hh : g ∈ H := by
    change g ∈ (H : Set G)
    rw [hH]
    exact subset_closure ⟨1, (zpow_one g).symm⟩
  let h : H := ⟨g, hh⟩
  obtain ⟨x, hx⟩ := (hg.tests (h := h)).fixed a hc ho hm
  let K : Subgroup H := {
    carrier := {f : H | a f x = x}
    one_mem' := ho x
    mul_mem' := fun {f b} hf hb ↦ (hm f b x).trans ((congrArg (a f) hb).trans hf)
    inv_mem' := fun {f} hf ↦ by
      change a f⁻¹ x = x
      simpa only [← hm, inv_mul_cancel, ho] using (congrArg (a f⁻¹) (show a f x = x from hf)).symm }
  have hK : IsClosed (K : Set H) :=
    isClosed_eq (hc.comp (continuous_id.prodMk continuous_const)) continuous_const
  have hsub : {f : G | ∃ k : ℤ, f = g ^ k} ⊆ ((↑) : H → G) '' (K : Set H) := by
    rintro f ⟨k, rfl⟩
    exact ⟨h ^ k, K.zpow_mem hx _, Subgroup.coe_zpow H h k⟩
  refine ⟨x, fun f ↦ ?_⟩
  change f ∈ (K : Set H)
  rw [← hK.closure_eq, (IsInducing.subtypeVal (t := (H : Set G))).closure_eq_preimage_closure_image]
  exact closure_mono hsub (hH ▸ (show (f : G) ∈ (H : Set G) from f.property))

end TopologyByExample.GenericIsometry
