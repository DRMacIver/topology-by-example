/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWHopfMorphism
public import TopologyByExample.Theorems.CWHopfTotal
import Mathlib.Tactic.Lemma
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Theorems.CWHopfProjection`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.CWHopfSplit
section _Consolidated_001

/-!
# Splitting singular chains with projective homology

If homology is projective, the boundaries split off the chain modules by induction
on degree. Projection onto chosen cycles is chain homotopic to the identity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open CategoryTheory

namespace TopologyByExample.CWComplexes.Hopf

-- The coefficient ring varies between applications, so there is no global instance.
set_option linter.concreteInstances false

variable [ChainCoefficients]

/-- A deformation retraction of singular chains onto homology. -/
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

universe u

variable (X : Type u) [TopologicalSpace X]

/-- Singular chains in the concrete model. -/
abbrev K := concreteSingularChainComplex 𝕜 X
/-- Singular cycles in the concrete model. -/
abbrev Z (n : ℕ) := LinearMap.ker ((K X).sc n).g.hom

/-- Identification of singular homology with cycles modulo boundaries. -/
def iso (n : ℕ) :=
  singularHomologyIsoConcrete 𝕜 X n ≪≫ ((K X).sc n).moduleCatHomologyIso

/-- Send a cycle to its class in singular homology. -/
def q (n : ℕ) : Z X n →ₗ[𝕜] SingularHomology 𝕜 X n :=
  (iso X n).inv.hom.comp ((K X).sc n).moduleCatLeftHomologyData.π.hom

theorem onto (n : ℕ) : Function.Surjective (q X n) := by
  intro x
  obtain ⟨z, hz⟩ := Submodule.mkQ_surjective _ ((iso X n).hom x)
  refine ⟨z, ?_⟩
  change (iso X n).inv (Submodule.Quotient.mk z) = _
  rw [show Submodule.Quotient.mk z = (iso X n).hom x from hz]
  simp

theorem cycle_zero (x : ConcreteChain 𝕜 X 0) : x ∈ Z X 0 := by
  have he : ((K X).sc 0).g = 0 := (K X).shape _ _ (by simp)
  rw [LinearMap.mem_ker, he]
  rfl

theorem cycle (n : ℕ) (x : ConcreteChain 𝕜 X (n + 1)) :
    x ∈ Z X (n + 1) ↔ concreteBoundary 𝕜 X n x = 0 := by
  rw [LinearMap.mem_ker]
  change (K X).d (n + 1) ((ComplexShape.down ℕ).next (n + 1)) x = 0 ↔ _
  rw [show (ComplexShape.down ℕ).next (n + 1) = n by simp, concreteSingularChainComplex_d_succ]
  rfl

theorem boundary (n : ℕ) (x : Z X n) :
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

theorem map_cycle {Y : Type u} [TopologicalSpace Y] (f : C(X, Y)) (n : ℕ) (x : Z X n) :
    ∃ y : Z Y n, y.val = concreteMapChain 𝕜 f n x.val ∧
      q Y n y = singularHomologyMap 𝕜 f n (q X n x) := by
  let S := (K X).sc n
  let T := (K Y).sc n
  let a := concreteSingularChainMap 𝕜 f
  let b : S ⟶ T := (HomologicalComplex.shortComplexFunctor _ _ n).map a
  let c := S.moduleCatCyclesIso.inv ≫ ShortComplex.cyclesMap b ≫ T.moduleCatCyclesIso.hom
  refine ⟨c x, ?_, ?_⟩
  · have he : c ≫ T.moduleCatLeftHomologyData.i = S.moduleCatLeftHomologyData.i ≫ b.τ₂ := by
      unfold c
      rw [Category.assoc, Category.assoc, ShortComplex.moduleCatCyclesIso_hom_i,
        ShortComplex.cyclesMap_i, ShortComplex.moduleCatCyclesIso_inv_iCycles_assoc]
    exact congrArg (fun m ↦ m x) he
  have hnat : singularHomologyMap 𝕜 f n ≫ (singularHomologyIsoConcrete 𝕜 Y n).hom =
      (singularHomologyIsoConcrete 𝕜 X n).hom ≫ ShortComplex.homologyMap b :=
    singularHomologyIsoConcrete_naturality 𝕜 f n
  have he : c ≫ T.moduleCatLeftHomologyData.π ≫ (iso Y n).inv =
      S.moduleCatLeftHomologyData.π ≫ (iso X n).inv ≫ singularHomologyMap 𝕜 f n := by
    apply (cancel_mono (singularHomologyIsoConcrete 𝕜 Y n).hom).mp
    simp only [iso, Iso.trans_inv, Category.assoc, Iso.inv_hom_id, Category.comp_id, hnat,
      Iso.inv_hom_id_assoc]
    unfold c
    rw [Category.assoc, Category.assoc, ← ShortComplex.moduleCatCyclesIso_inv_π,
      ← ShortComplex.moduleCatCyclesIso_inv_π_assoc, Iso.hom_inv_id_assoc,
      ShortComplex.homologyπ_naturality]
  exact congrArg (fun m ↦ m x) he

/-- A retraction onto the cycles exists by induction, and the boundaries
split off from the cycles when the homology is projective. -/
private theorem retracts [∀ n, Module.Projective 𝕜 (SingularHomology 𝕜 X n)] (n : ℕ) :
    (∃ p : ConcreteChain 𝕜 X n →ₗ[𝕜] Z X n, ∀ x : Z X n, p x.val = x) ∧
    ∃ p : ConcreteChain 𝕜 X n →ₗ[𝕜] LinearMap.range (concreteBoundary 𝕜 X n),
      ∀ x : LinearMap.range (concreteBoundary 𝕜 X n), p x.val = x := by
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    have hp : ∃ p : ConcreteChain 𝕜 X n →ₗ[𝕜] Z X n, ∀ x : Z X n, p x.val = x := by
      cases n with
      | zero => exact ⟨LinearMap.id.codRestrict _ (cycle_zero X), fun _ ↦ rfl⟩
      | succ n =>
        let d := concreteBoundary 𝕜 X n
        obtain ⟨r, hr⟩ := (ih n (Nat.lt_succ_self _)).2
        have : Module.Projective 𝕜 (LinearMap.range d) :=
          Module.Projective.of_split (LinearMap.range d).subtype r (LinearMap.ext hr)
        obtain ⟨k, hk⟩ := d.rangeRestrict.exists_rightInverse_of_surjective d.range_rangeRestrict
        let p := LinearMap.id - k.comp d.rangeRestrict
        have hc (x) : p x ∈ Z X (n + 1) := by
          rw [cycle, show p x = x - k (d.rangeRestrict x) from rfl, map_sub, sub_eq_zero]
          exact (congrArg Subtype.val (LinearMap.congr_fun hk (d.rangeRestrict x))).symm
        refine ⟨p.codRestrict _ hc, fun x ↦ Subtype.ext ?_⟩
        have hz : d.rangeRestrict x.val = 0 := Subtype.ext ((cycle X n _).mp x.property)
        let y : ConcreteChain 𝕜 X (n + 1) := x.val
        change y - k (d.rangeRestrict x.val) = y
        rw [hz, map_zero, sub_zero]
    obtain ⟨p, hp⟩ := hp
    refine ⟨⟨p, hp⟩, ?_⟩
    obtain ⟨j, hj⟩ := (q X n).exists_rightInverse_of_surjective
      (LinearMap.range_eq_top.mpr (onto X n))
    let b := LinearMap.id - j.comp (q X n)
    have hb (z : Z X n) : (b z).val ∈ LinearMap.range (concreteBoundary 𝕜 X n) := by
      rw [← boundary, show b z = z - j (q X n z) from rfl, map_sub,
        show q X n (j (q X n z)) = q X n z from LinearMap.congr_fun hj _, sub_self]
    refine ⟨((Z X n).subtype.comp (b.comp p)).codRestrict _ (fun x ↦ hb (p x)), ?_⟩
    intro y
    have hc : y.val ∈ Z X n := by
      obtain ⟨w, hw⟩ := y.property
      rw [← hw]
      cases n with
      | zero => exact cycle_zero X _
      | succ m =>
        exact (cycle X m _).mpr
          (LinearMap.congr_fun (concreteBoundary_comp_concreteBoundary 𝕜 X m) w)
    let z : Z X n := ⟨_, hc⟩
    have hz := (boundary X n z).mpr y.property
    apply Subtype.ext
    change (b (p z.val)).val = z.val
    simp only [hp, b, LinearMap.sub_apply, LinearMap.id_apply, LinearMap.comp_apply,
      hz, map_zero, sub_zero]

private theorem lift_boundary [∀ n, Module.Projective 𝕜 (SingularHomology 𝕜 X n)] (n : ℕ) :
    ∃ k : ConcreteChain 𝕜 X n →ₗ[𝕜] ConcreteChain 𝕜 X (n + 1),
      ∀ x ∈ LinearMap.range (concreteBoundary 𝕜 X n), concreteBoundary 𝕜 X n (k x) = x := by
  let d := concreteBoundary 𝕜 X n
  obtain ⟨r, hr⟩ := (retracts X n).2
  have : Module.Projective 𝕜 (LinearMap.range d) :=
    Module.Projective.of_split (LinearMap.range d).subtype r (LinearMap.ext hr)
  obtain ⟨j, hj⟩ := d.rangeRestrict.exists_rightInverse_of_surjective d.range_rangeRestrict
  refine ⟨j.comp r, fun x hx ↦ ?_⟩
  change d (j (r x)) = x
  rw [show r x = ⟨x, hx⟩ from hr ⟨x, hx⟩]
  exact congrArg Subtype.val (LinearMap.congr_fun hj ⟨x, hx⟩)

/-- A splitting whose projection on cycles is the canonical quotient. -/
theorem split [∀ n, Module.Projective 𝕜 (SingularHomology 𝕜 X n)] :
    ∃ s : Split X, ∀ n (z : Z X n), s.p n z.val = q X n z := by
  choose j hj using fun n ↦ (q X n).exists_rightInverse_of_surjective
    (LinearMap.range_eq_top.mpr (onto X n))
  choose p₀ hp using fun n ↦ (retracts X n).1
  let p := fun n ↦ (q X n).comp (p₀ n)
  let i : ∀ n, SingularHomology 𝕜 X n →ₗ[𝕜] ConcreteChain 𝕜 X n :=
    fun n ↦ (Z X n).subtype.comp (j n)
  have hp' (n) (z : Z X n) : p n z.val = q X n z := congrArg (q X n) (hp n z)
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
  choose l hl using lift_boundary X
  let k := fun n ↦ l n - (i (n + 1)).comp ((p (n + 1)).comp (l n))
  have dk (n) (x) (hx : x ∈ LinearMap.range (d n)) : d n (k n x) = x := by
    simp only [k, LinearMap.sub_apply, LinearMap.comp_apply, map_sub]
    rw [show d n (i (n + 1) (p (n + 1) (l n x))) = 0 from di n _, sub_zero]
    exact hl n x hx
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
  refine ⟨⟨p, i, h, pi, pd, di, dh 0, ?_, ?_⟩, hp'⟩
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

/-- Singular chains split over their homology when it is projective in all degrees. -/
theorem exists_split (X : Type*) [TopologicalSpace X]
    [∀ n, Module.Projective 𝕜 (SingularHomology 𝕜 X n)] : Nonempty (Split X) :=
  ⟨(Splitting.split X).choose⟩

end TopologyByExample.CWComplexes.Hopf

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.CWHopfProjection
section _Consolidated_002

/-!
# Projection onto representative cycles in total singular chains

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Hopf

-- The coefficient ring varies between applications, so there is no global instance.
set_option linter.concreteInstances false

variable [ChainCoefficients]

/-- A graded deformation retraction onto a complex with zero differential. -/
structure Retraction (A : Chains) where
  /-- Projection. -/
  R : Morphism A A
  /-- The image consists of cycles. -/
  closed : ∀ x, A.d (R.app x) = 0
  /-- Homotopy operator. -/
  h : V A.B →ₗ[𝕜] V A.B
  /-- The operator raises degree by one. -/
  hg : ∀ {n x}, x ∈ G A.g n → h x ∈ G A.g (n + 1)
  /-- The projection is chain homotopic to the identity. -/
  dh : ∀ x, A.d (h x) + h (A.d x) = x - R.app x

namespace Split

variable {X : Type*} [TopologicalSpace X] (s : Split X)

/-- Totalize a family of homogeneous maps. -/
def total {Y : Type*} [AddCommGroup Y] [Module 𝕜 Y]
    (f : ∀ n, ConcreteChain 𝕜 X n →ₗ[𝕜] Y) : V (SX X) →ₗ[𝕜] Y :=
  extend fun z ↦ f z.1 (e z.2)

theorem total_incl {Y : Type*} [AddCommGroup Y] [Module 𝕜 Y]
    (f : ∀ n, ConcreteChain 𝕜 X n →ₗ[𝕜] Y) (n) (c) :
    total f (incl X n c) = f n c := by
  induction c using lin with
  | zero => simp
  | add _ _ ha hb => simp [ha, hb]
  | smul _ _ ha => simp [ha]
  | basis i => rw [incl_e, total, extend_e]

/-- Projection in all degrees. -/
def P := total (X := X) fun n ↦ (incl X n).comp ((s.i n).comp (s.p n))

/-- Chain homotopy in all degrees. -/
def H := total (X := X) fun n ↦ (incl X (n + 1)).comp (s.h n)

theorem P_incl (n) (c) : s.P (incl X n c) = incl X n (s.i n (s.p n c)) :=
  total_incl _ _ _

theorem H_incl (n) (c) : s.H (incl X n c) = incl X (n + 1) (s.h n c) :=
  total_incl _ _ _

theorem closed (x) : (sing X).d (s.P x) = 0 := by
  induction x using lin with
  | zero => simp
  | add _ _ ha hb => simp [ha, hb]
  | smul _ _ ha => simp [ha]
  | basis z =>
    rcases z with ⟨_ | n, t⟩ <;> rw [← incl_e, P_incl]
    · exact (sing X).d_zero (incl_mem X 0 _)
    rw [d_incl, s.di, map_zero]

theorem kills (x) : s.P ((sing X).d x) = 0 := by
  induction x using lin with
  | zero => simp
  | add _ _ ha hb => simp [ha, hb]
  | smul _ _ ha => simp [ha]
  | basis z =>
    rcases z with ⟨_ | n, t⟩ <;> rw [← incl_e]
    · rw [(sing X).d_zero (incl_mem X 0 _), map_zero]
    rw [d_incl, P_incl, s.pd, map_zero, map_zero]

theorem identity_h (x) :
    (sing X).d (s.H x) + s.H ((sing X).d x) = x - s.P x := by
  induction x using lin with
  | zero => simp
  | add _ _ ha hb =>
    simp only [map_add]
    rw [add_add_add_comm, ha, hb]
    abel
  | smul _ _ ha => simp only [map_smul, ← smul_add, ha, smul_sub]
  | basis z =>
    rcases z with ⟨_ | n, t⟩ <;> rw [← incl_e, P_incl, H_incl, d_incl]
    · rw [(sing X).d_zero (incl_mem X 0 _), map_zero, add_zero, s.dh_zero, map_sub]
    rw [d_incl, H_incl, ← map_add, s.dh, map_sub]

theorem aug_P (x) : aug (sing X).g (s.P x) = aug (sing X).g x := by
  induction x using lin with
  | zero => simp
  | add _ _ ha hb => simp [ha, hb]
  | smul _ _ ha => simp [ha]
  | basis z =>
    obtain ⟨n, t⟩ := z
    rw [← incl_e]
    cases n with
    | zero =>
      have he := congrArg (aug (sing X).g) (s.identity_h (incl X 0 (e t)))
      rw [(sing X).d_zero (incl_mem X 0 _), map_zero, add_zero, (sing X).ad, map_sub] at he
      exact (sub_eq_zero.mp he.symm).symm
    | succ n =>
      rw [P_incl, (sing X).aug_zero (incl_mem X _ _) (Nat.succ_ne_zero n),
        (sing X).aug_zero (incl_mem X _ _) (Nat.succ_ne_zero n)]

/-- The splitting in homogeneous degrees gives a retraction of the total complex. -/
def retraction : Retraction (sing X) where
  R := {
    app := s.P
    d := fun x ↦ (s.closed x).trans (s.kills x).symm
    g := by
      intro n x hx
      rw [← incl_proj X n hx, P_incl]
      exact incl_mem X _ _
    a := s.aug_P }
  closed := s.closed
  h := s.H
  hg := by
    intro n x hx
    rw [← incl_proj X n hx, H_incl]
    exact incl_mem X _ _
  dh := s.identity_h

theorem retraction_incl (n) (c) :
    s.retraction.R.app (incl X n c) = incl X n (s.i n (s.p n c)) :=
  s.P_incl n c

end Split

end TopologyByExample.CWComplexes.Hopf

end
end _Consolidated_002
