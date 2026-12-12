/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWWildAttach
public import TopologyByExample.Spaces.CWWildPrism

/-!
# Paired oscillating cylinders

Attaching two copies of the oscillating cylinder at points exchanged by a
fixed-point-free homeomorphism produces examples with infinitely many orbits
and a fixed-point-free homeomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Topology Function
open scoped unitInterval

namespace TopologyByExample.Wild

open WedgeAt CWComplexes GraphStick

variable {X : Type} [TopologicalSpace X] {x y : X}

/-- Attach one oscillating cylinder at each of two points. -/
abbrev Twins (x y : X) := Attach (inl y : Attach x)

private abbrev core (z : X) : Twins x y := inl (inl z)
private abbrev first (p : OscillatingCylinder) : Twins x y := inl (inr p)

private def exchange (e : X ≃ₜ X) : Twins x y → Twins x y :=
  paste (paste (fun z ↦ core (e z)) inr) first

omit [TopologicalSpace X] in
private theorem core_first : (core x : Twins x y) = first origin := by
  unfold core first
  rw [inl_base, inr_base]

omit [TopologicalSpace X] in
private theorem core_second : (core y : Twins x y) = inr origin := by
  unfold core
  rw [inl_base, inr_base]

private theorem exchange_cont (e : X ≃ₜ X) (hx : e x = y) (hy : e y = x) :
    Continuous (exchange (x := x) (y := y) e) := by
  refine continuous_paste (continuous_paste ?_ WedgeAt.continuous_inr ?_) ?_ ?_
  · exact WedgeAt.continuous_inl.comp (WedgeAt.continuous_inl.comp e.continuous)
  · rw [hx]; exact core_second
  · exact WedgeAt.continuous_inl.comp WedgeAt.continuous_inr
  · rw [paste_inl, hy]; exact core_first

private theorem exchange_core (e : X ≃ₜ X) (z : X) :
    exchange e (core z : Twins x y) = core (e z) := by
  simp [exchange, core]

private theorem exchange_first (e : X ≃ₜ X) (hx : e x = y) (p : OscillatingCylinder) :
    exchange e (first p : Twins x y) = inr p := by
  unfold exchange first
  rw [paste_inl]
  exact paste_inr _ _ (by rw [hx]; exact core_second) _

private theorem exchange_second (e : X ≃ₜ X) (hy : e y = x) (p : OscillatingCylinder) :
    exchange e (inr p : Twins x y) = first p :=
  paste_inr _ _ (by rw [paste_inl, hy]; exact core_first) _

omit [TopologicalSpace X] in
private theorem decompose (z : Twins x y) :
    (∃ u, z = core u) ∨ (∃ p, z = first p) ∨ (∃ q, z = inr q) := by
  have hz : z ∈ range inl ∪ range inr := by rw [WedgeAt.range_inl_union_range_inr]; trivial
  rcases hz with ⟨u, rfl⟩ | ⟨p, rfl⟩
  · have hu : u ∈ range inl ∪ range inr := by rw [WedgeAt.range_inl_union_range_inr]; trivial
    rcases hu with ⟨u, rfl⟩ | ⟨p, rfl⟩
    · exact Or.inl ⟨u, rfl⟩
    · exact Or.inr (Or.inl ⟨p, rfl⟩)
  · exact Or.inr (Or.inr ⟨p, rfl⟩)

private theorem exchange_inv (e : X ≃ₜ X) (hx : e x = y) (hy : e y = x) :
    LeftInverse (exchange (x := x) (y := y) e.symm) (exchange e) := by
  intro z
  rcases decompose z with ⟨z, rfl⟩ | ⟨p, rfl⟩ | ⟨q, rfl⟩
  · rw [exchange_core, exchange_core, e.symm_apply_apply]
  · rw [exchange_first e hx, exchange_second e.symm (e.symm_apply_eq.mpr hx.symm)]
  · rw [exchange_second e hy, exchange_first e.symm (e.symm_apply_eq.mpr hy.symm)]

/-- A fixed-point-free homeomorphism exchanging the two attachment points extends
by exchanging the attached copies. -/
theorem twins_noHfpp (e : X ≃ₜ X) (hx : e x = y) (hy : e y = x)
    (hf : ∀ z, e z ≠ z) : ¬HomeomorphismFixedPointProperty (Twins x y) := by
  have hs := e.symm_apply_eq.mpr hy.symm
  have ht := e.symm_apply_eq.mpr hx.symm
  let E : Twins x y ≃ₜ Twins x y :=
    { toFun := exchange e
      invFun := exchange e.symm
      left_inv := exchange_inv e hx hy
      right_inv := exchange_inv e.symm hs ht
      continuous_toFun := exchange_cont e hx hy
      continuous_invFun := exchange_cont e.symm hs ht }
  have h (p : OscillatingCylinder) : (first p : Twins x y) ≠ inr p := by
    intro he
    have h' := (inl_eq_inr_iff.mp he).1
    have heq : (inl y : Attach x) = inr p := h'.symm
    exact hf x (hx.trans (inl_eq_inr_iff.mp heq).1)
  intro hfp
  obtain ⟨z, hz⟩ := hfp.out E
  change exchange e z = z at hz
  rcases decompose z with ⟨z, rfl⟩ | ⟨p, rfl⟩ | ⟨q, rfl⟩
  · rw [exchange_core] at hz
    exact hf z (inl_injective (inl_injective hz))
  · rw [exchange_first e hx] at hz
    exact h p hz.symm
  · rw [exchange_second e hy] at hz
    exact h q hz

/-- The first attachment preserves the marked vertex used by the second. -/
theorem twins_cw [T2Space X] [CompactSpace X] (a : CWComplex (univ : Set X))
    (u v : a.cell 0) :
    CWComplexSpace (Twins (a.map 0 u 0) (a.map 0 v 0)) := by
  obtain ⟨b, j, hj⟩ := cwVertex teeth_zero teeth_one
  unfold Twins Attach origin
  rw [← hj]
  obtain ⟨c, hc⟩ := wedge_marked a b u j
  obtain ⟨k, hk⟩ := hc v
  have : CompactSpace (WedgeAt X OscillatingCylinder (a.map 0 u 0) (b.map 0 j 0)) := by
    rw [hj]; exact attach_compact
  have := (wedge_cw a b u j).t2
  rw [← hk]
  exact wedge_cw c b k j

/-- The two attachments have infinitely many homeomorphism orbits. -/
theorem twins_infinite [T2Space X] [PreconnectedSpace X]
    (hx : ∀ z : X, IsPreconnected ({z}ᶜ : Set X)) :
    ¬FinitelyManyOrbitsSpace (Twins x y) := by
  have := OscillatingCylinder.contractible
  have : T2Space (Attach x) :=
    (t2Space_iff isClosed_singleton isClosed_singleton).mpr ⟨inferInstance, inferInstance⟩
  have : PreconnectedSpace (Attach x) := attach_connected
  have : Nontrivial (Attach x) := nontrivial_of_right
  refine infinite_of_finite_cuts oscillating_no_cut ?_ OscillatingCylinder.infinite_orbits
  refine (Set.finite_singleton glue).subset fun z hz ↦ ?_
  rcases cut_cases z hz with he | ⟨a, _, h⟩ | ⟨b, _, h⟩
  · exact he
  · exact (h (hx a)).elim
  · exact (h (oscillating_no_cut b)).elim

/-- Two attachments on opposite ends of the prism over a space. -/
abbrev Paired (x : X) := Twins (x, (0 : I)) (x, (1 : I))

/-- The prism construction retains both endpoints as vertices. -/
theorem paired_cw [h : CWComplexSpace X] [CompactSpace X] [Nonempty X] :
    CWComplexSpace (Paired (point X)) := by
  have := h.t2
  obtain ⟨a, i, j, hi, hj⟩ := Prism.marked (Classical.choice h.cw)
    (Classical.choice (cwComplex_exists_zeroCell _ (Classical.arbitrary X)))
  have hc := twins_cw a i j
  rw [hi, hj] at hc
  exact hc

/-- The union is compact. -/
theorem paired_compact [CompactSpace X] : CompactSpace (Paired x) := by
  have : CompactSpace (Attach (x, (0 : I))) := attach_compact
  exact attach_compact

/-- The union is connected. -/
theorem paired_connected [PreconnectedSpace X] : PreconnectedSpace (Paired x) := by
  have : PreconnectedSpace (Attach (x, (0 : I))) := attach_connected
  exact attach_connected

/-- Punctured nontrivial products are connected. -/
theorem paired_infinite [T2Space X] [PathConnectedSpace X] [Nontrivial X] :
    ¬FinitelyManyOrbitsSpace (Paired x) := by
  have : ContractibleSpace I := PolishSpaces.unitInterval_contractible
  exact twins_infinite (fun p ↦ prod_compl_singleton_isPreconnected p.1 p.2)

private def triangle (t : I) : I :=
  ⟨1 - |2*t.val - 1|, sub_nonneg.mpr
    (abs_le.mpr ⟨by linarith [t.property.1], by linarith [t.property.2]⟩),
    sub_le_self _ (abs_nonneg _)⟩

private theorem triangle_cont : Continuous triangle := by unfold triangle; fun_prop

/-- A family fixing the marked vertex at time zero and free at time one gives
a fixed-point-free homeomorphism exchanging the two attached copies. -/
theorem paired_motion (g : I → X ≃ₜ X) (hg : Continuous (fun z : I × X ↦ g z.1 z.2))
    (hi : Continuous (fun z : I × X ↦ (g z.1).symm z.2)) (h₀ : g 0 x = x)
    (h₁ : ∀ p, g 1 p ≠ p) : ¬HomeomorphismFixedPointProperty (Paired x) := by
  let E : (X × I) ≃ₜ (X × I) :=
    { toFun := fun z ↦ (g (triangle z.2) z.1, σ z.2)
      invFun := fun z ↦ ((g (triangle (σ z.2))).symm z.1, σ z.2)
      left_inv := by intro z; simp
      right_inv := by intro z; simp
      continuous_toFun :=
        (hg.comp ((triangle_cont.comp continuous_snd).prodMk continuous_fst)).prodMk
          (unitInterval.continuous_symm.comp continuous_snd)
      continuous_invFun :=
        (hi.comp ((triangle_cont.comp (unitInterval.continuous_symm.comp continuous_snd)).prodMk
          continuous_fst)).prodMk (unitInterval.continuous_symm.comp continuous_snd) }
  have ht₀ : triangle 0 = 0 := by norm_num [triangle, Subtype.ext_iff]
  have ht₁ : triangle 1 = 0 := by norm_num [triangle, Subtype.ext_iff]
  refine twins_noHfpp E ?_ ?_ ?_
  · simp [E, ht₀, h₀]
  · simp [E, ht₁, h₀]
  rintro ⟨p, t⟩ h
  have ht : 1 - t.val = t.val := congrArg (fun z ↦ z.2.val) h
  have hmid : triangle t = 1 := by
    apply Subtype.ext
    change 1 - |2*t.val - 1| = 1
    rw [show 2*t.val - 1 = 0 by linarith, abs_zero, sub_zero]
  have hp : g (triangle t) p = p := congrArg Prod.fst h
  rw [hmid] at hp
  exact h₁ p hp

section Group
variable [Group X] [IsTopologicalGroup X] [PathConnectedSpace X] [Nontrivial X]

/-- Translate along a path starting at the identity and ending elsewhere. -/
theorem paired_group : ¬HomeomorphismFixedPointProperty (Paired x) := by
  obtain ⟨a, ha⟩ := exists_ne (1 : X)
  obtain ⟨p⟩ := PathConnectedSpace.joined 1 a
  refine paired_motion (fun t ↦ Homeomorph.mulLeft (p t)) ?_ ?_ ?_ ?_
  · exact (p.continuous.comp continuous_fst).mul continuous_snd
  · exact (p.continuous.comp continuous_fst).inv.mul continuous_snd
  · change p 0 * x = x
    rw [p.source, one_mul]
  · intro z h
    change p 1 * z = z at h
    rw [p.target] at h
    exact ha (mul_right_cancel (h.trans (one_mul _).symm))

/-- Translation in one factor suffices. -/
theorem paired_group_prod {Y : Type} [TopologicalSpace Y] {z : X × Y} :
    ¬HomeomorphismFixedPointProperty (Paired z) := by
  obtain ⟨a, ha⟩ := exists_ne (1 : X)
  obtain ⟨p⟩ := PathConnectedSpace.joined 1 a
  refine paired_motion
    (fun t ↦ (Homeomorph.mulLeft (p t)).prodCongr (Homeomorph.refl Y)) ?_ ?_ ?_ ?_
  · exact ((p.continuous.comp continuous_fst).mul continuous_snd.fst).prodMk continuous_snd.snd
  · exact ((p.continuous.comp continuous_fst).inv.mul continuous_snd.fst).prodMk continuous_snd.snd
  · change (p 0 * z.1, z.2) = z
    rw [p.source, one_mul]
  · intro w h
    have he : p 1 * w.1 = w.1 := congrArg Prod.fst h
    rw [p.target] at he
    exact ha (mul_right_cancel (he.trans (one_mul _).symm))

end Group

private lemma t2_attach [T2Space X] : T2Space (Attach x) :=
  (t2Space_iff isClosed_singleton isClosed_singleton).mpr ⟨inferInstance, inferInstance⟩

/-- Collapse both attachments, then forget the interval coordinate. -/
def pairedEquiv [T2Space X] (x : X) : ContinuousMap.HomotopyEquiv (Paired x) X := by
  have : T2Space (Attach (x, (0 : I))) := t2_attach
  have : ContractibleSpace I := PolishSpaces.unitInterval_contractible
  exact (attachEquiv _).trans ((attachEquiv _).trans
    ((Homeomorph.prodComm X I).toHomotopyEquiv.trans (prodContractibleSndHomotopyEquiv I X)))

/-- Multiplication lifts through both pointed retractions. -/
theorem paired_hSpace [T2Space X] (h : AdmitsHSpaceStructure X) :
    AdmitsHSpaceStructure (Paired x) := by
  have : T2Space (Attach (x, (0 : I))) := t2_attach
  exact attach_hSpace (attach_hSpace (prod_admitsHSpaceStructure_iff.mpr
    ⟨h, CWManifolds.unitInterval_admitsHSpaceStructure⟩))

private theorem extend_path {Z : Type} [TopologicalSpace Z] (z : Z)
    {r : C(Z, X)} {j : C(X, Z)} (hr : ∀ y, r (j y) = y)
    (hp : ∀ y, JoinedIn {a | r a = r y} (j (r y)) y) :
    ∃ (R : C(Attach z, X)) (J : C(X, Attach z)), (∀ y, R (J y) = y) ∧
      ∀ y, JoinedIn {a | R a = R y} (J (R y)) y := by
  let R : C(Attach z, X) := ⟨fun y ↦ r (retractLeft y), r.continuous.comp continuous_retractLeft⟩
  let J : C(X, Attach z) := ⟨fun u ↦ inl (j u), WedgeAt.continuous_inl.comp j.continuous⟩
  refine ⟨R, J, fun u ↦ by simp [R, J, hr], fun y ↦ ?_⟩
  have aux (b : Z) : JoinedIn {a | R a = r b} (J (r b)) (inl b) := by
    obtain ⟨γ, hγ⟩ := hp b
    refine ⟨γ.map WedgeAt.continuous_inl, fun t ↦ ?_⟩
    change r (retractLeft (inl (γ t) : Attach z)) = r b
    rw [retractLeft_inl]
    exact hγ t
  have hy : y ∈ range inl ∪ range inr := by rw [WedgeAt.range_inl_union_range_inr]; trivial
  rcases hy with ⟨b, rfl⟩ | ⟨b, rfl⟩
  · rw [show R (inl b) = r b by simp [R]]
    exact aux b
  · rw [show R (inr b) = r z by simp [R]]
    apply (aux z).trans
    have := OscillatingCylinder.contractible
    obtain ⟨γ⟩ := PathConnectedSpace.joined origin b
    rw [inl_base, ← inr_base]
    refine ⟨γ.map WedgeAt.continuous_inr, fun t ↦ ?_⟩
    change r (retractLeft (inr (γ t) : Attach z)) = r z
    rw [retractLeft_inr]

/-- A multiplication on the paired construction descends to a homogeneous base. -/
theorem paired_noHSpace [CWComplexSpace X] [CompactSpace X] [HomogeneousSpace X]
    (h : ¬AdmitsHSpaceStructure X) : ¬AdmitsHSpaceStructure (Paired x) := by
  let j : C(X, X × I) := ⟨fun z ↦ (z, 0), continuous_id.prodMk continuous_const⟩
  have hp (y : X × I) : JoinedIn {a | a.1 = y.1} (j y.1) y := by
    refine ⟨⟨⟨fun t ↦ (y.1, t * y.2), by fun_prop⟩, ?_, ?_⟩, fun t ↦ rfl⟩
    · exact Prod.ext rfl (zero_mul y.2)
    · exact Prod.ext rfl (one_mul y.2)
  obtain ⟨r, i, hr, hi⟩ := extend_path (x, (0 : I)) (r := ContinuousMap.fst) (j := j)
    (fun _ ↦ rfl) hp
  obtain ⟨R, J, hR, hJ⟩ := extend_path (inl (x, (1 : I)) : Attach (x, (0 : I))) hr hi
  intro hm
  apply h
  refine hSpace_of_fiber_paths R J hR ?_ hm
  intro y
  obtain ⟨γ, hγ⟩ := hJ y
  exact ⟨γ.toContinuousMap, γ.source, γ.target, hγ⟩

end TopologyByExample.Wild
