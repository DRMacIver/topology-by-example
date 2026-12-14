/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWHopfBase

/-!
# Splitting singular chains over a field

Over a field, homology admits a linear choice of representative cycles.
The resulting projection is chain homotopic to the identity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open CategoryTheory

namespace TopologyByExample.CWComplexes.Hopf

-- The coefficient field varies between applications, so there is no global instance.
set_option linter.concreteInstances false

variable [Coefficients]

/-- A deformation retraction of singular chains over a field onto homology. -/
structure Split (X : Type*) [TopologicalSpace X] where
  /-- Projection onto homology. -/
  p : ∀ n, ConcreteChain 𝕜 X n →ₗ[𝕜] SingularHomology 𝕜 X n
  /-- Choice of representative cycles. -/
  i : ∀ n, SingularHomology 𝕜 X n →ₗ[𝕜] ConcreteChain 𝕜 X n
  /-- Chain homotopy. -/
  h : ∀ n, ConcreteChain 𝕜 X n →ₗ[𝕜] ConcreteChain 𝕜 X (n + 1)
  /-- Projection recovers the class. -/
  pi : ∀ n x, p n (i n x) = x
  /-- Boundaries project to zero. -/
  pd : ∀ n x, p n (concreteBoundary 𝕜 X n x) = 0
  /-- Representatives are cycles. -/
  di : ∀ n x, concreteBoundary 𝕜 X n (i (n + 1) x) = 0
  /-- Homotopy identity in degree zero. -/
  dh_zero : ∀ x, concreteBoundary 𝕜 X 0 (h 0 x) = x - i 0 (p 0 x)
  /-- Homotopy identity in positive degrees. -/
  dh : ∀ n x, concreteBoundary 𝕜 X (n + 1) (h (n + 1) x) +
    h n (concreteBoundary 𝕜 X n x) = x - i (n + 1) (p (n + 1) x)
  /-- Homotopic self-maps induce the same action. -/
  homotopy : ∀ (f g : C(X, X)), ContinuousMap.Homotopic f g → ∀ n x,
    p n (concreteMapChain 𝕜 f n (i n x)) = p n (concreteMapChain 𝕜 g n (i n x))

namespace Splitting

variable (X : Type*) [TopologicalSpace X]

private abbrev K := concreteSingularChainComplex 𝕜 X
private abbrev Z (n : ℕ) := LinearMap.ker ((K X).sc n).g.hom

private def iso (n : ℕ) :=
  singularHomologyIsoConcrete 𝕜 X n ≪≫ ((K X).sc n).moduleCatHomologyIso

private def q (n : ℕ) : Z X n →ₗ[𝕜] SingularHomology 𝕜 X n :=
  (iso X n).inv.hom.comp ((K X).sc n).moduleCatLeftHomologyData.π.hom

private lemma onto (n : ℕ) : Function.Surjective (q X n) := by
  intro x
  obtain ⟨z, hz⟩ := Submodule.mkQ_surjective _ ((iso X n).hom x)
  refine ⟨z, ?_⟩
  change (iso X n).inv (Submodule.Quotient.mk z) = _
  rw [show Submodule.Quotient.mk z = (iso X n).hom x from hz]
  simp

private lemma cycle_zero (x : ConcreteChain 𝕜 X 0) : x ∈ Z X 0 := by
  have he : ((K X).sc 0).g = 0 := (K X).shape _ _ (by simp)
  rw [LinearMap.mem_ker, he]
  rfl

private lemma cycle (n : ℕ) (x : ConcreteChain 𝕜 X (n + 1)) :
    x ∈ Z X (n + 1) ↔ concreteBoundary 𝕜 X n x = 0 := by
  rw [LinearMap.mem_ker]
  change (K X).d (n + 1) ((ComplexShape.down ℕ).next (n + 1)) x = 0 ↔ _
  rw [show (ComplexShape.down ℕ).next (n + 1) = n by simp, concreteSingularChainComplex_d_succ]
  rfl

private lemma boundary (n : ℕ) (x : Z X n) :
    q X n x = 0 ↔ x.val ∈ LinearMap.range (concreteBoundary 𝕜 X n) := by
  change (iso X n).inv (Submodule.Quotient.mk x) = 0 ↔ _
  rw [map_eq_zero_iff _ (ConcreteCategory.bijective_of_isIso (iso X n).inv).1,
    Submodule.Quotient.mk_eq_zero]
  have he : ((K X).sc n).f =
      eqToHom (congrArg (K X).X (by simp : (ComplexShape.down ℕ).prev n = n + 1)) ≫
      (K X).d (n + 1) n := by
    change (K X).d ((ComplexShape.down ℕ).prev n) n = _
    simp
  constructor
  · rintro ⟨w, hw⟩
    have hw' : ((K X).sc n).f w = x.val := congrArg Subtype.val hw
    rw [he, ConcreteCategory.comp_apply, concreteSingularChainComplex_d_succ] at hw'
    exact ⟨_, hw'⟩
  rintro ⟨w, hw⟩
  refine ⟨(eqToHom (congrArg (K X).X (by simp : n + 1 = (ComplexShape.down ℕ).prev n)) :
    (K X).X (n + 1) ⟶
    (K X).X ((ComplexShape.down ℕ).prev n)) w, Subtype.ext ?_⟩
  change ((K X).sc n).f _ = _
  rw [he, ← ConcreteCategory.comp_apply, eqToHom_trans_assoc]
  rw [eqToHom_refl, Category.id_comp, concreteSingularChainComplex_d_succ]
  exact hw

private lemma map_cycle (f : C(X, X)) (n : ℕ) (x : Z X n) :
    ∃ y : Z X n, y.val = concreteMapChain 𝕜 f n x.val ∧
      q X n y = singularHomologyMap 𝕜 f n (q X n x) := by
  let S := (K X).sc n
  let a := concreteSingularChainMap 𝕜 f
  let b : S ⟶ S := (HomologicalComplex.shortComplexFunctor _ _ n).map a
  let c := S.moduleCatCyclesIso.inv ≫ ShortComplex.cyclesMap b ≫ S.moduleCatCyclesIso.hom
  refine ⟨c x, ?_, ?_⟩
  · have he : c ≫ S.moduleCatLeftHomologyData.i = S.moduleCatLeftHomologyData.i ≫ b.τ₂ := by
      unfold c
      rw [Category.assoc, Category.assoc, ShortComplex.moduleCatCyclesIso_hom_i,
        ShortComplex.cyclesMap_i, ShortComplex.moduleCatCyclesIso_inv_iCycles_assoc]
    exact congrArg (fun m ↦ m x) he
  have hnat : singularHomologyMap 𝕜 f n ≫ (singularHomologyIsoConcrete 𝕜 X n).hom =
      (singularHomologyIsoConcrete 𝕜 X n).hom ≫ ShortComplex.homologyMap b :=
    singularHomologyIsoConcrete_naturality 𝕜 f n
  have he : c ≫ S.moduleCatLeftHomologyData.π ≫ (iso X n).inv =
      S.moduleCatLeftHomologyData.π ≫ (iso X n).inv ≫ singularHomologyMap 𝕜 f n := by
    apply (cancel_mono (singularHomologyIsoConcrete 𝕜 X n).hom).mp
    simp only [iso, Iso.trans_inv, Category.assoc, Iso.inv_hom_id, Category.comp_id, hnat,
      Iso.inv_hom_id_assoc]
    unfold c
    rw [Category.assoc, Category.assoc, ← ShortComplex.moduleCatCyclesIso_inv_π,
      ← ShortComplex.moduleCatCyclesIso_inv_π_assoc, Iso.hom_inv_id_assoc,
      ShortComplex.homologyπ_naturality]
  exact congrArg (fun m ↦ m x) he

private lemma lift_boundary {V W : Type*} [AddCommGroup V] [AddCommGroup W]
    [Module 𝕜 V] [Module 𝕜 W] (f : V →ₗ[𝕜] W) :
    ∃ k : W →ₗ[𝕜] V, ∀ x ∈ LinearMap.range f, f (k x) = x := by
  obtain ⟨j, hj⟩ := f.rangeRestrict.exists_rightInverse_of_surjective f.range_rangeRestrict
  obtain ⟨k, hk⟩ := j.exists_extend
  refine ⟨k, fun x hx ↦ ?_⟩
  have he : k x = j ⟨x, hx⟩ := LinearMap.congr_fun hk ⟨x, hx⟩
  rw [he]
  exact congrArg Subtype.val (LinearMap.congr_fun hj ⟨x, hx⟩)

private lemma split : Nonempty (Split X) := by
  choose j hj using fun n ↦ (q X n).exists_rightInverse_of_surjective
    (LinearMap.range_eq_top.mpr (onto X n))
  choose p₀ hp using fun n ↦ (q X n).exists_extend
  let p : ∀ n, ConcreteChain 𝕜 X n →ₗ[𝕜] SingularHomology 𝕜 X n := p₀
  let i : ∀ n, SingularHomology 𝕜 X n →ₗ[𝕜] ConcreteChain 𝕜 X n :=
    fun n ↦ (Z X n).subtype.comp (j n)
  have hp' (n) (z : Z X n) : p n z.val = q X n z := LinearMap.congr_fun (hp n) z
  have pi (n) (x) : p n (i n x) = x :=
    (hp' n (j n x)).trans (LinearMap.congr_fun (hj n) x)
  have di (n) (x) : concreteBoundary 𝕜 X n (i (n + 1) x) = 0 :=
    (cycle X n _).mp (j (n + 1) x).property
  let d := concreteBoundary 𝕜 X
  have dd (n) (x) : d n (d (n + 1) x) = 0 :=
    LinearMap.congr_fun (concreteBoundary_comp_concreteBoundary 𝕜 X n) x
  have pd (n) (x) : p n (d n x) = 0 := by
    have hc : d n x ∈ Z X n := by
      cases n with
      | zero => exact cycle_zero X _
      | succ n => exact (cycle X n _).mpr (dd n _)
    exact (hp' n ⟨_, hc⟩).trans ((boundary X n _).mpr ⟨x, rfl⟩)
  choose l hl using fun n ↦ lift_boundary (d n)
  let k := fun n ↦ l n - (i (n + 1)).comp ((p (n + 1)).comp (l n))
  have dk (n) (x) (hx : x ∈ LinearMap.range (d n)) : d n (k n x) = x := by
    simp only [k, LinearMap.sub_apply, LinearMap.comp_apply, map_sub, hl n x hx]
    rw [show d n (i (n + 1) (p (n + 1) (l n x))) = 0 from di n _, sub_zero]
  have pk (n) (x) : p (n + 1) (k n x) = 0 := by
    simp only [k, LinearMap.sub_apply, LinearMap.comp_apply, map_sub, pi, sub_self]
  let r : ∀ n, ConcreteChain 𝕜 X n →ₗ[𝕜] ConcreteChain 𝕜 X n
    | 0 => LinearMap.id
    | n + 1 => LinearMap.id - (k n).comp (d n)
  have rd (n) (x) : r n (d n x) = d n x := by
    cases n with
    | zero => rfl
    | succ n => simp [r, dd]
  let h := fun n ↦ (k n).comp (r n - (i n).comp (p n))
  have dh (n) (x) : d n (h n x) = r n x - i n (p n x) := by
    apply dk
    have hc : r n x ∈ Z X n := by
      cases n with
      | zero => exact cycle_zero X _
      | succ n =>
        apply (cycle X n _).mpr
        change d n (x - k n (d n x)) = 0
        rw [map_sub, dk n _ ⟨x, rfl⟩, sub_self]
    have hz : r n x - i n (p n x) ∈ Z X n :=
      (Z X n).sub_mem hc (j n _).property
    apply (boundary X n ⟨_, hz⟩).mp
    rw [← hp']
    change p n (r n x - i n (p n x)) = 0
    rw [map_sub, pi]
    cases n with
    | zero => exact sub_self _
    | succ n => simp [r, pk]
  refine ⟨⟨p, i, h, pi, pd, di, dh 0, ?_, ?_⟩⟩
  · intro n x
    change d (n + 1) _ + h n (d n x) = _
    rw [dh]
    change x - k n (d n x) - _ + k n (r n (d n x) - i n (p n (d n x))) = _
    rw [rd, pd, map_zero, sub_zero]
    abel
  intro f g hfg n x
  obtain ⟨a, ha, ha'⟩ := map_cycle X f n (j n x)
  obtain ⟨b, hb, hb'⟩ := map_cycle X g n (j n x)
  change p n (concreteMapChain 𝕜 f n (j n x).val) =
    p n (concreteMapChain 𝕜 g n (j n x).val)
  rw [← ha, ← hb, hp', hp', ha', hb', singularHomologyMap_congr_homotopic 𝕜 hfg n]

end Splitting

/-- Singular chains over a field split over their homology in all degrees. -/
theorem exists_split (X : Type*) [TopologicalSpace X] : Nonempty (Split X) :=
  Splitting.split X

end TopologyByExample.CWComplexes.Hopf
