/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.PuncturedPlane
public import TopologyByExample.Theorems.CutPoints

/-!
# Torsion homeomorphism groups and cut points

A connected strongly locally homogeneous `T₁` space with a torsion homeomorphism group is not a
cut-point space, and hence it is strongly 2-homogeneous.

Suppose `X \ {x} = A ∪ B` with `A`, `B` disjoint, open and nonempty. Then `A ∪ {x}` and
`B ∪ {x}` are connected. Strong local homogeneity, applied inside `X \ {a, b}` for `a ∈ A` and
`b ∈ B`, gives a homeomorphism `h` fixing `a` and `b` and moving `x` to a point `y`, say `y ∈ A`.
Connectedness of `h(B ∪ {x})` forces `x ∉ h(A)`, and then connectedness of `h(A ∪ {x})` forces
`h(A) ⊆ A`. As `y ∈ A \ h(A)`, no positive power of `h` is the identity.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.HomeoGroups

open Set

variable {X : Type*} [TopologicalSpace X] [PreconnectedSpace X]

/-- If `A` and `B` are disjoint open sets covering the complement of `x`, then `Bᶜ = A ∪ {x}` is
preconnected. -/
theorem isPreconnected_compl_of_cover {x : X} {A B : Set X} (hA : IsOpen A) (hB : IsOpen B)
    (hAB : Disjoint A B) (hcov : A ∪ B = {x}ᶜ) : IsPreconnected Bᶜ := by
  have hxB : x ∉ B := fun h ↦ (hcov.symm ▸ subset_union_right h : x ∈ ({x}ᶜ : Set X)) rfl
  have key : ∀ u v : Set X, IsOpen u → IsOpen v → Bᶜ ⊆ u ∪ v → (Bᶜ ∩ v).Nonempty →
      Bᶜ ∩ (u ∩ v) = ∅ → x ∈ u → False := by
    intro u v hu hv hs hsv he hxu
    have hxv : x ∉ v := fun h ↦ (eq_empty_iff_forall_notMem.1 he) x ⟨hxB, hxu, h⟩
    have hQo : Bᶜ ∩ v = A ∩ v := by
      ext z
      refine ⟨fun ⟨hzB, hzv⟩ ↦ ⟨?_, hzv⟩, fun ⟨hzA, hzv⟩ ↦ ⟨disjoint_left.1 hAB hzA, hzv⟩⟩
      have hzx : z ∈ ({x}ᶜ : Set X) := fun h ↦ hxv (h ▸ hzv)
      rw [← hcov] at hzx
      exact hzx.resolve_right hzB
    have hQc : Bᶜ ∩ v = Bᶜ ∩ uᶜ := by
      ext z
      refine ⟨fun ⟨hzB, hzv⟩ ↦ ⟨hzB, fun hzu ↦ (eq_empty_iff_forall_notMem.1 he) z
        ⟨hzB, hzu, hzv⟩⟩, fun ⟨hzB, hzu⟩ ↦ ⟨hzB, (hs hzB).resolve_left hzu⟩⟩
    have hcl : IsClopen (Bᶜ ∩ v) :=
      ⟨hQc ▸ hB.isClosed_compl.inter hu.isClosed_compl, hQo ▸ hA.inter hv⟩
    rcases isClopen_iff.1 hcl with h | h
    · exact hsv.ne_empty h
    · exact hxv (h.symm ▸ mem_univ x : x ∈ Bᶜ ∩ v).2
  intro u v hu hv hs hsu hsv
  by_contra hne
  rw [not_nonempty_iff_eq_empty] at hne
  rcases hs hxB with hxu | hxv
  · exact key u v hu hv hs hsv hne hxu
  · exact key v u hv hu (by rwa [union_comm]) hsu (by rwa [inter_comm v u]) hxv

variable [T1Space X]

omit [T1Space X] in
/-- The core of the argument: a homeomorphism fixing points `a ∈ A` and `b ∈ B` and moving `x`
into `A` maps `A` into a proper subset of itself, so it has infinite order. -/
theorem not_torsion_of_cover {x a b : X} {A B : Set X} (hA : IsOpen A) (hB : IsOpen B)
    (hAB : Disjoint A B) (hcov : A ∪ B = {x}ᶜ) (haA : a ∈ A) (hbB : b ∈ B) (h : X ≃ₜ X)
    (hxA : h x ∈ A) (ha : h a = a) (hb : h b = b) :
    ∀ n : ℕ, 0 < n → (h : X → X)^[n] ≠ id := by
  have hxA' : x ∉ A := fun h ↦ (hcov.symm ▸ subset_union_left h : x ∈ ({x}ᶜ : Set X)) rfl
  have hxB' : x ∉ B := fun h ↦ (hcov.symm ▸ subset_union_right h : x ∈ ({x}ᶜ : Set X)) rfl
  have hcov' : ∀ z, z ≠ x → z ∈ A ∨ z ∈ B := fun z hz ↦ by
    have : z ∈ ({x}ᶜ : Set X) := hz
    rwa [← hcov] at this
  have hsub : ∀ S : Set X, IsPreconnected S → (∀ z ∈ S, z ≠ x) → S ⊆ A ∨ S ⊆ B :=
    fun S hS hSx ↦ hS.subset_or_subset hA hB hAB fun z hz ↦ hcov' z (hSx z hz)
  -- `x` is the image of a point outside `A`
  have hxim : ∃ z, z ∉ A ∧ h z = x := by
    by_contra! H
    have hpre : IsPreconnected (h '' Aᶜ) :=
      (isPreconnected_compl_of_cover hB hA hAB.symm (by rwa [union_comm])).image _
        h.continuous.continuousOn
    rcases hsub _ hpre (by rintro _ ⟨z, hz, rfl⟩; exact H z hz) with hs | hs
    · exact disjoint_left.1 hAB (hb ▸ hs ⟨b, disjoint_right.1 hAB hbB, rfl⟩) hbB
    · exact disjoint_left.1 hAB hxA (hs ⟨x, hxA', rfl⟩)
  obtain ⟨z₀, hz₀A, hz₀⟩ := hxim
  have hAx : ∀ w ∈ A, h w ≠ x := fun w hw e ↦ hz₀A (h.injective (hz₀.trans e.symm) ▸ hw)
  -- hence `h` maps `A` into `A`
  have hmaps : ∀ w ∈ A, h w ∈ A := by
    have hpre : IsPreconnected (h '' Bᶜ) :=
      (isPreconnected_compl_of_cover hA hB hAB hcov).image _ h.continuous.continuousOn
    have hne : ∀ z ∈ h '' Bᶜ, z ≠ x := by
      rintro _ ⟨w, hw, rfl⟩
      by_cases hwA : w ∈ A
      · exact hAx w hwA
      · have hwx : w = x := by
          by_contra hwx
          exact (hcov' w hwx).elim hwA hw
        rw [hwx]
        exact fun e ↦ hxA' (e ▸ hxA)
    rcases hsub _ hpre hne with hs | hs
    · exact fun w hw ↦ hs ⟨w, disjoint_left.1 hAB hw, rfl⟩
    · exact absurd (hs ⟨a, disjoint_left.1 hAB haA, ha⟩) (disjoint_left.1 hAB haA)
  have hiter : ∀ k : ℕ, ∀ w ∈ A, (h : X → X)^[k] w ∈ A := by
    intro k
    induction k with
    | zero => exact fun w hw ↦ hw
    | succ k ih =>
      intro w hw
      rw [Function.iterate_succ_apply']
      exact hmaps _ (ih w hw)
  intro n hn hid
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_lt hn
  rw [zero_add] at hid
  have hy : (h : X → X)^[m + 1] (h x) = h x := by rw [hid]; rfl
  rw [Function.iterate_succ_apply'] at hy
  have := h.injective hy
  exact hxA' (this ▸ hiter m _ hxA)

/-- A connected strongly locally homogeneous `T₁` space with a torsion homeomorphism group is not
a cut-point space. -/
theorem not_cutPointSpace_of_torsion [hS : StronglyLocallyHomogeneousSpace X]
    [hT : TorsionHomeomorphismGroup X] : ¬CutPointSpace X := by
  intro hcut
  obtain ⟨x⟩ := hcut.toNonempty
  have hx := hcut.cut x
  simp only [IsPreconnected, not_forall, not_nonempty_iff_eq_empty, exists_prop] at hx
  obtain ⟨u, v, hu, hv, hcov, ⟨a, hax, hau⟩, ⟨b, hbx, hbv⟩, huv⟩ := hx
  set A := {x}ᶜ ∩ u
  set B := {x}ᶜ ∩ v
  have hA : IsOpen A := isOpen_compl_singleton.inter hu
  have hB : IsOpen B := isOpen_compl_singleton.inter hv
  have hAB : Disjoint A B := disjoint_left.2 fun z hzA hzB ↦
    (eq_empty_iff_forall_notMem.1 huv) z ⟨hzA.1, hzA.2, hzB.2⟩
  have hABc : A ∪ B = {x}ᶜ := by
    ext z
    refine ⟨fun hz ↦ hz.elim (·.1) (·.1), fun hz ↦ ?_⟩
    rcases hcov hz with h | h
    · exact Or.inl ⟨hz, h⟩
    · exact Or.inr ⟨hz, h⟩
  have haA : a ∈ A := ⟨hax, hau⟩
  have hbB : b ∈ B := ⟨hbx, hbv⟩
  have hxa : x ≠ a := fun e ↦ hax e.symm
  have hxb : x ≠ b := fun e ↦ hbx e.symm
  have hW : IsOpen ({a, b}ᶜ : Set X) := (Set.toFinite _).isClosed.isOpen_compl
  obtain ⟨U, hU, hxU, hUW, htr⟩ := hS.out x _ hW (by simp [hxa, hxb])
  have hUx : ∃ y ∈ U, y ≠ x := by
    by_contra! H
    have hUeq : U = {x} := Set.eq_singleton_iff_unique_mem.2 ⟨hxU, H⟩
    rcases isClopen_iff.1 ⟨isClosed_singleton, hUeq ▸ hU⟩ with h | h
    · exact (singleton_nonempty x).ne_empty h
    · exact hxa ((h.symm ▸ mem_univ a : a ∈ ({x} : Set X))).symm
  obtain ⟨y, hyU, hyx⟩ := hUx
  obtain ⟨h, hxy, hfix⟩ := htr x hxU y hyU
  have ha : h a = a := hfix a fun h ↦ hUW h (by simp)
  have hb : h b = b := hfix b fun h ↦ hUW h (by simp)
  obtain ⟨n, hn, hid⟩ := hT.out h
  have hy : y ∈ A ∪ B := by rw [hABc]; exact hyx
  rcases hy with hyA | hyB
  · exact not_torsion_of_cover hA hB hAB hABc haA hbB h (hxy ▸ hyA) ha hb n hn hid
  · exact not_torsion_of_cover hB hA hAB.symm (by rwa [union_comm]) hbB haA h (hxy ▸ hyB) hb ha
      n hn hid

/-- A connected strongly locally homogeneous `T₁` space with a torsion homeomorphism group is
strongly 2-homogeneous. -/
theorem stronglyTwoHomogeneous_of_torsion [StronglyLocallyHomogeneousSpace X]
    [TorsionHomeomorphismGroup X] : StronglyTwoHomogeneousSpace X :=
  stronglyTwoHomogeneous_of_not_cutPointSpace not_cutPointSpace_of_torsion

end TopologyByExample.HomeoGroups
