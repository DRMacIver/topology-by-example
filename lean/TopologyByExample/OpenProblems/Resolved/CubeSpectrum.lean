/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CubeIso
public import TopologyByExample.OpenProblems.Resolved.CubeQuotient
import all TopologyByExample.OpenProblems.Resolved.CubeQuotient
import all TopologyByExample.Theorems.CWHopf
import all TopologyByExample.Spaces.CWDihedralRational

/-!
# Rational homology of the quotient by sign changes

The rational homology of the quotient of the cubical space of a graph by a free group of sign
changes is carried by the isotypic parts whose characters are trivial on the group. If only one
of these parts is not zero in some degree, it is isomorphic to the homology of the quotient in
that degree.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction
of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology CategoryTheory

namespace TopologyByExample.CWComplexes.CoverTransfer

universe u

variable {E B G : Type u} [TopologicalSpace E] [TopologicalSpace B] [Group G]
    [MulAction G E] {q : E → B} (hq : IsQuotientCoveringMap q G)
    [ContinuousConstSMul G E] [Fintype G]

omit [Fintype G] in
/-- The projection from a finite regular cover is surjective on rational homology. -/
theorem homology_surjective [Finite G] (n : ℕ) : Function.Surjective
    (singularHomologyMap ℚ (⟨q, hq.isCoveringMap.continuous⟩ : C(E, B)) n) := by
  let := Fintype.ofFinite G
  let H := HomologicalComplex.homologyFunctor (ModuleCat.{u} ℚ) (ComplexShape.down ℕ) n
  have e := congrArg H.map (transfer_projection hq)
  rw [H.map_comp, H.map_sum] at e
  simp only [H.map_id, Finset.sum_const, Finset.card_univ] at e
  intro y
  let i := singularHomologyIsoConcrete ℚ B n
  let j := singularHomologyIsoConcrete ℚ E n
  have hr : (Fintype.card G : ℚ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  let w := H.map (transfer hq) (i.hom y)
  refine ⟨(Fintype.card G : ℚ)⁻¹ • j.inv w, ?_⟩
  apply i.toLinearEquiv.injective
  have hn := singularHomologyIsoConcrete_naturality ℚ
    (⟨q, hq.isCoveringMap.continuous⟩ : C(E, B)) n
  have h1 : i.hom (singularHomologyMap ℚ (⟨q, hq.isCoveringMap.continuous⟩ : C(E, B)) n
      (j.inv w)) = H.map (concreteSingularChainMap ℚ (projection hq)) (j.hom (j.inv w)) :=
    congrArg (fun f ↦ f (j.inv w)) hn
  have h2 : j.hom (j.inv w) = w := congrArg (fun f ↦ f w) j.inv_hom_id
  have h3 : H.map (concreteSingularChainMap ℚ (projection hq)) w =
      Fintype.card G • i.hom y := by
    simpa using congrArg (fun f : H.obj (concreteSingularChainComplex ℚ B) ⟶
      H.obj (concreteSingularChainComplex ℚ B) ↦ f (i.hom y)) e
  change i.hom _ = i.hom y
  rw [map_smul, map_smul, h1, h2, h3, ← Nat.cast_smul_eq_nsmul ℚ, smul_smul, inv_mul_cancel₀ hr,
    one_smul]

omit [Fintype G] in
/-- A class killed by the projection has zero sum of translates. -/
theorem sum_translates [Fintype G] (n : ℕ) (z : SingularHomology ℚ E n)
    (hz : singularHomologyMap ℚ (⟨q, hq.isCoveringMap.continuous⟩ : C(E, B)) n z = 0) :
    ∑ g : G, singularHomologyMap ℚ (⟨(g • ·), continuous_const_smul g⟩ : C(E, E)) n z = 0 := by
  let H := HomologicalComplex.homologyFunctor (ModuleCat.{u} ℚ) (ComplexShape.down ℕ) n
  have e := congrArg H.map (project_transfer hq)
  rw [H.map_comp, H.map_sum] at e
  let i := singularHomologyIsoConcrete ℚ B n
  let j := singularHomologyIsoConcrete ℚ E n
  apply j.toLinearEquiv.injective
  change j.hom _ = j.hom 0
  have h1 : i.hom (singularHomologyMap ℚ (⟨q, hq.isCoveringMap.continuous⟩ : C(E, B)) n z) =
      H.map (concreteSingularChainMap ℚ (projection hq)) (j.hom z) :=
    congrArg (fun f ↦ f z) (singularHomologyIsoConcrete_naturality ℚ
      (⟨q, hq.isCoveringMap.continuous⟩ : C(E, B)) n)
  have h2 (g : G) : j.hom (singularHomologyMap ℚ
      (⟨(g • ·), continuous_const_smul g⟩ : C(E, E)) n z) =
      H.map (concreteSingularChainMap ℚ (action (E := E) g)) (j.hom z) :=
    congrArg (fun f ↦ f z) (singularHomologyIsoConcrete_naturality ℚ
      (⟨(g • ·), continuous_const_smul g⟩ : C(E, E)) n)
  have h3 := congrArg (fun f : H.obj (concreteSingularChainComplex ℚ E) ⟶
      H.obj (concreteSingularChainComplex ℚ E) ↦ f.hom (j.hom z)) e
  simp only [ModuleCat.hom_sum, LinearMap.sum_apply, ModuleCat.hom_comp,
    LinearMap.comp_apply] at h3
  rw [map_sum, map_zero, Finset.sum_congr rfl fun g _ ↦ h2 g, ← h3, ← h1, hz, map_zero, map_zero]

end TopologyByExample.CWComplexes.CoverTransfer

namespace TopologyByExample.OpenProblems.Resolved.CubeManifold

variable {V : Type} {adj : V → V → Prop} [DecidableEq V] {G : Subgroup (V → ℤˣ)} {n : ℕ}

/-- The projection maps every class into a subspace once it does so for isotypic classes. -/
theorem projMap_mem (W : Submodule ℚ (SingularHomology ℚ (Base adj G) n))
    (H : ∀ S : Set V, ∀ z ∈ Iso adj univ S n, hm (projMap G) n z ∈ W) (s : Finset V) :
    ∀ z : SingularHomology ℚ (Full adj) n,
      (∀ v ∉ s, hm (flip v (mem_univ v)) n z = z ∨ hm (flip v (mem_univ v)) n z = -z) →
      hm (projMap G) n z ∈ W := by
  induction s using Finset.induction with
  | empty =>
    intro z hz
    refine H {v | hm (flip v (mem_univ v)) n z = -z} z fun v _ ↦
      ⟨fun h ↦ h, fun h ↦ (hz v (by simp)).resolve_right h⟩
  | insert v s _ ih =>
    intro z hz
    let t := hm (flip v (mem_univ v)) n z
    have hu (u : V) (hu : u ∉ insert v s) (e : ℚ) :
        hm (flip u (mem_univ u)) n (z + e • t) = z + e • t ∨
          hm (flip u (mem_univ u)) n (z + e • t) = -(z + e • t) := by
      rw [map_add, map_smul, flip_comm]
      rcases hz u hu with h | h
      · left; rw [h]
      · right; rw [h, map_neg, smul_neg, neg_add]
    have h1 := ih (z + (1 : ℚ) • t) fun u hs ↦ ?_
    · have h2 := ih (z + (-1 : ℚ) • t) fun u hs ↦ ?_
      · have hd : (2 : ℚ) • hm (projMap G) n z ∈ W := by
          rw [← map_smul, show (2 : ℚ) • z = (z + (1 : ℚ) • t) + (z + (-1 : ℚ) • t) by
            rw [two_smul, one_smul, neg_one_smul]; abel, map_add]
          exact W.add_mem h1 h2
        exact (W.smul_mem_iff two_ne_zero).mp hd
      · by_cases a : u = v
        · subst a
          right
          rw [map_add, map_smul, flip_flip, neg_one_smul, neg_one_smul, neg_add, neg_neg,
            add_comm]
        · exact hu u (by simp [a, hs]) _
    · by_cases a : u = v
      · subst a
        left
        rw [map_add, map_smul, flip_flip, one_smul, one_smul, add_comm]
      · exact hu u (by simp [a, hs]) _

/-- An isotypic part whose character is nontrivial on the group is killed. -/
theorem projMap_iso_zero [Finite V] {S : Set V} {g : V → ℤˣ} (hg : g ∈ G) {s : Finset V}
    (hs : ∀ v, v ∈ s ↔ v ∈ S) (hp : ∏ v ∈ s, g v = -1)
    {z : SingularHomology ℚ (Full adj) n} (hz : z ∈ Iso adj univ S n) :
    hm (projMap G) n z = 0 := by
  have := Fintype.ofFinite V
  classical
  have ha := act_isotypic S z (fun v hv ↦ (hz v (mem_univ v)).1 hv)
    (fun v hv ↦ (hz v (mem_univ v)).2 hv) Finset.univ g fun v hv ↦
      absurd (Finset.mem_univ v) hv
  have hb : (∏ v, if v ∈ S then g v else 1) = -1 := by
    rw [← hp, ← Finset.prod_filter]
    congr 1
    ext v
    simp [hs]
  rw [hb] at ha
  have hq : (projMap (adj := adj) G).comp (act g) = projMap G := by
    ext x : 1
    exact Quotient.sound ⟨⟨g, hg⟩, rfl⟩
  have hc := hm_comp (projMap G) (act g) n z
  rw [hq, ha, map_smul] at hc
  have hd : (2 : ℚ) • hm (projMap G) n z = 0 := by
    have : hm (projMap G) n z = -hm (projMap G) n z := by simpa using hc
    rw [two_smul]
    nth_rewrite 1 [this]
    exact neg_add_cancel _
  exact (smul_eq_zero.mp hd).resolve_left two_ne_zero

/-- The projection is injective on an isotypic part whose character is trivial on the group. -/
theorem projMap_injective [Finite V] (hf : Free adj G) {S : Set V} {s : Finset V}
    (hs : ∀ v, v ∈ s ↔ v ∈ S) (hp : ∀ g ∈ G, ∏ v ∈ s, g v = 1)
    {z : SingularHomology ℚ (Full adj) n} (hz : z ∈ Iso adj univ S n)
    (h0 : hm (projMap G) n z = 0) : z = 0 := by
  have := Fintype.ofFinite V
  classical
  have := Fintype.ofFinite G
  have hc (g : G) : hm (act (adj := adj) g.val) n z = z := by
    rw [act_isotypic S z (fun v hv ↦ (hz v (mem_univ v)).1 hv)
      (fun v hv ↦ (hz v (mem_univ v)).2 hv) Finset.univ g.val fun v hv ↦
        absurd (Finset.mem_univ v) hv]
    have hb : (∏ v, if v ∈ S then g.val v else 1) = 1 := by
      rw [← Finset.prod_filter]
      refine Eq.trans ?_ (hp g.val g.property)
      congr 1
      ext v
      simp [hs]
    rw [hb]
    simp
  have h1 := CWComplexes.CoverTransfer.sum_translates (covering hf) n z h0
  have h2 : ∑ g : G, hm (act (adj := adj) g.val) n z = 0 := h1
  rw [Finset.sum_congr rfl fun g _ ↦ hc g, Finset.sum_const, Finset.card_univ,
    ← Nat.cast_smul_eq_nsmul ℚ] at h2
  exact (smul_eq_zero.mp h2).resolve_left (by exact_mod_cast Fintype.card_ne_zero)

/-- If a single isotypic part contributes, it is the homology of the quotient. -/
theorem base_homology [Finite V] (hf : Free adj G) (s : Finset V)
    (hp : ∀ g ∈ G, ∏ v ∈ s, g v = 1)
    (H : ∀ t : Finset V, t ≠ s → (∃ g ∈ G, ∏ v ∈ t, g v = -1) ∨
      Vanish adj univ (↑t : Set V) n) :
    Nonempty (Iso adj univ (↑s : Set V) n ≃ₗ[ℚ] SingularHomology ℚ (Base adj G) n) := by
  have := Fintype.ofFinite V
  classical
  let f := (hm (projMap (adj := adj) G) n).domRestrict (Iso adj univ (↑s : Set V) n)
  refine ⟨LinearEquiv.ofBijective f ⟨?_, ?_⟩⟩
  · rw [injective_iff_map_eq_zero]
    exact fun z hz ↦ Subtype.ext (projMap_injective hf (fun v ↦ Finset.mem_coe.symm) hp
      z.property hz)
  · intro y
    obtain ⟨z, rfl⟩ := CWComplexes.CoverTransfer.homology_surjective (covering hf) n y
    have := projMap_mem (G := G) (adj := adj) (LinearMap.range f) (fun S z hz ↦ ?_) Finset.univ z
      fun v hv ↦ absurd (Finset.mem_univ v) hv
    · exact this
    · let t : Finset V := {v | v ∈ S}
      have ht : (↑t : Set V) = S := by ext v; simp [t]
      by_cases e : t = s
      · rw [e] at ht
        subst ht
        exact ⟨⟨z, hz⟩, rfl⟩
      · have h0 : hm (projMap G) n z = 0 := by
          rcases H t e with ⟨g, hg, hp⟩ | h
          · exact projMap_iso_zero hg (fun v ↦ by simp [t]) hp hz
          · rw [ht] at h
            rw [h z (fun v hv ↦ (hz v hv).1) fun v hv ↦ (hz v hv).2, map_zero]
        rw [h0]
        exact Submodule.zero_mem _

/-- If no isotypic part contributes, the homology of the quotient vanishes. -/
theorem base_vanish [Finite V] (hf : Free adj G)
    (H : ∀ t : Finset V, (∃ g ∈ G, ∏ v ∈ t, g v = -1) ∨ Vanish adj univ (↑t : Set V) n) :
    Subsingleton (SingularHomology ℚ (Base adj G) n) := by
  have := Fintype.ofFinite V
  classical
  refine CWComplexes.CoverTransfer.subsingleton_of_zero (covering hf) n ?_
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro z
  refine projMap_zero (fun S ↦ ?_) Finset.univ z fun v hv ↦ absurd (Finset.mem_univ v) hv
  let t : Finset V := {v | v ∈ S}
  have ht : (↑t : Set V) = S := by ext v; simp [t]
  rcases H t with ⟨g, hg, hp⟩ | h
  · exact Or.inl ⟨g, hg, t, fun v ↦ by simp [t], hp⟩
  · rw [ht] at h
    exact Or.inr h

end TopologyByExample.OpenProblems.Resolved.CubeManifold
