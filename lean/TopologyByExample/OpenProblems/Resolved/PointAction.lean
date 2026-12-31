/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
import TopologyByExample.Spaces.HomogeneousCellularity.Properties

/-!
# A transitive pointwise topological group after taking a product

For a nonempty homogeneous space let G be its abstract homeomorphism group.
Multiply the space by the binary cube with coordinates indexed by G. Act on the
first factor by G and on the cube by shifts from G followed by arbitrary translations.
This group acts transitively. Two test points detect the shift locally in the topology
of pointwise convergence, while the translation is read continuously at one point.
Hence multiplication and inversion are continuous for that topology.

The homogeneous row spaces then give compact p-homogeneous spaces of
arbitrarily large cellularity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology Filter
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.PointAction

open ArhangelskiiTkachenkoGroups1 HomogeneousCellularity

variable {X : Type} [TopologicalSpace X]

private abbrev Cube (X : Type) [TopologicalSpace X] := (X ≃ₜ X) → Bool
private abbrev Product (X : Type) [TopologicalSpace X] := X × Cube X

/-- A shift by a homeomorphism followed by a translation in the binary cube. -/
@[ext]
private structure Move (X : Type) [TopologicalSpace X] where
  shift : X ≃ₜ X
  bits : Cube X

private instance : Group (Move X) where
  one := ⟨1, fun _ ↦ false⟩
  mul p q := ⟨p.shift * q.shift, fun i ↦ p.bits i ^^ q.bits (p.shift⁻¹ * i)⟩
  inv p := ⟨p.shift⁻¹, fun i ↦ p.bits (p.shift * i)⟩
  mul_assoc p q r := by
    refine Move.ext (mul_assoc _ _ _) ?_
    funext i
    change ((p.bits i ^^ q.bits _) ^^ r.bits ((p.shift * q.shift)⁻¹ * i)) =
      (p.bits i ^^ (q.bits _ ^^ r.bits (q.shift⁻¹ * (p.shift⁻¹ * i))))
    rw [Bool.xor_assoc, mul_inv_rev, mul_assoc]
  one_mul p := by
    refine Move.ext (one_mul _) ?_
    funext i
    change (false ^^ p.bits ((1 : X ≃ₜ X)⁻¹ * i)) = _
    simp
  mul_one p := Move.ext (mul_one _) (funext fun i ↦ Bool.xor_false _)
  inv_mul_cancel p := by
    refine Move.ext (inv_mul_cancel _) ?_
    funext i
    change (p.bits (p.shift * i) ^^ p.bits (p.shift⁻¹⁻¹ * i)) = false
    rw [inv_inv, Bool.xor_self]

private def applyMove (p : Move X) (y : Product X) : Product X :=
  (p.shift y.1, fun i ↦ p.bits i ^^ y.2 (p.shift⁻¹ * i))

private theorem compose (p q : Move X) (y : Product X) :
    applyMove (p * q) y = applyMove p (applyMove q y) := by
  refine Prod.ext rfl ?_
  funext i
  change ((p.bits i ^^ q.bits _) ^^ y.2 ((p.shift * q.shift)⁻¹ * i)) =
    (p.bits i ^^ (q.bits _ ^^ y.2 (q.shift⁻¹ * (p.shift⁻¹ * i))))
  rw [Bool.xor_assoc, mul_inv_rev, mul_assoc]

private theorem identity (y : Product X) : applyMove 1 y = y := by
  refine Prod.ext rfl ?_
  funext i
  change (false ^^ y.2 ((1 : X ≃ₜ X)⁻¹ * i)) = _
  simp

private theorem cxor {Y : Type} [TopologicalSpace Y] {f g : Y → Bool} (hf : Continuous f)
    (hg : Continuous g) : Continuous (fun y ↦ f y ^^ g y) :=
  (continuous_of_discreteTopology (f := fun p : Bool × Bool ↦ p.1 ^^ p.2)).comp
    (hf.prodMk hg)

private theorem continuous_applyMove (p : Move X) : Continuous (applyMove p) :=
  (p.shift.continuous.comp continuous_fst).prodMk (continuous_pi fun _ ↦
    cxor continuous_const ((continuous_apply _).comp continuous_snd))

private def action (p : Move X) : Product X ≃ₜ Product X where
  toFun := applyMove p
  invFun := applyMove p⁻¹
  left_inv y := by rw [← compose, inv_mul_cancel, identity]
  right_inv y := by rw [← compose, mul_inv_cancel, identity]
  continuous_toFun := continuous_applyMove _
  continuous_invFun := continuous_applyMove _

/-- Evaluate at the zero vector to read off a translation bit. -/
private theorem zero_test (p : Move X) (x : X) (i : X ≃ₜ X) :
    (applyMove p (x, fun _ ↦ false)).2 i = p.bits i := Bool.xor_false _

open Classical in
private noncomputable def marker : Cube X := fun g ↦ decide (g = 1)

/-- At a coordinate, the outputs on the zero vector and the marked vector
differ precisely when that coordinate is the shift. -/
private theorem detects (p : Move X) (x : X) (i : X ≃ₜ X) :
    (applyMove p (x, marker)).2 i ≠ (applyMove p (x, fun _ ↦ false)).2 i ↔ p.shift = i := by
  classical
  rw [zero_test]
  change (p.bits i ^^ decide (p.shift⁻¹ * i = 1)) ≠ p.bits i ↔ _
  rw [inv_mul_eq_one]
  by_cases h : p.shift = i
  · subst i
    cases p.bits p.shift <;> simp
  · simp [h]

private theorem injective (x : X) : Function.Injective (action (X := X)) := by
  intro p q he
  have h (y : Product X) : applyMove p y = applyMove q y :=
    congrArg (fun g : Product X ≃ₜ Product X ↦ g y) he
  refine Move.ext ((detects p x q.shift).mp ?_) ?_
  · rw [h, h]
    exact (detects q x _).mpr rfl
  · funext i
    rw [← zero_test p x, ← zero_test q x, h]

/-- Locally the shift is fixed, so the group operations on the cube
are just translations and permutations of coordinates. -/
private theorem pointwise (x : X) :
    @IsTopologicalGroup (Move X)
      (TopologicalSpace.induced applyMove Pi.topologicalSpace) _ := by
  let : TopologicalSpace (Move X) := TopologicalSpace.induced applyMove Pi.topologicalSpace
  have h (y : Product X) : Continuous (fun p : Move X ↦ applyMove p y) :=
    (continuous_apply y).comp (show Continuous (applyMove (X := X)) from continuous_induced_dom)
  have hb (i : X ≃ₜ X) : Continuous (fun p : Move X ↦ p.bits i) := by
    simp_rw [← zero_test _ x]
    exact (continuous_apply _).comp (h _).snd
  have hs (p : Move X) : ∀ᶠ q in 𝓝 p, q.shift = p.shift := by
    have ho : IsOpen {q : Move X | q.shift = p.shift} := by
      simp_rw [← detects _ x]
      exact isOpen_ne_fun ((continuous_apply _).comp (h _).snd)
        ((continuous_apply _).comp (h _).snd)
    exact ho.mem_nhds rfl
  change IsTopologicalGroup (Move X)
  refine { continuous_mul := ?_, continuous_inv := ?_ }
  · rw [continuous_induced_rng, continuous_pi_iff]
    intro y
    rw [continuous_iff_continuousAt]
    intro p
    have hc : Continuous (fun q : Move X × Move X ↦
        (p.1.shift (applyMove q.2 y).1, fun i ↦ q.1.bits i ^^
          (applyMove q.2 y).2 (p.1.shift⁻¹ * i))) :=
      (p.1.shift.continuous.comp ((h y).fst.comp continuous_snd)).prodMk
        (continuous_pi fun i ↦ cxor ((hb i).comp continuous_fst)
          (((continuous_apply _).comp (h y).snd).comp continuous_snd))
    apply hc.continuousAt.congr
    filter_upwards [continuousAt_fst.eventually (hs p.1)] with q hq
    change _ = applyMove (q.1 * q.2) y
    rw [compose]
    unfold applyMove
    rw [hq]
  · rw [continuous_induced_rng, continuous_pi_iff]
    intro y
    rw [continuous_iff_continuousAt]
    intro p
    have hc : Continuous (fun q : Move X ↦ (p.shift.symm y.1, fun i ↦
        q.bits (p.shift * i) ^^ y.2 (p.shift * i))) :=
      continuous_const.prodMk (continuous_pi fun _ ↦ cxor (hb _) continuous_const)
    apply hc.continuousAt.congr
    filter_upwards [hs p] with q hq
    change _ = (q.shift.symm y.1, fun i ↦ q.bits (q.shift * i) ^^ y.2 (q.shift⁻¹⁻¹ * i))
    rw [inv_inv, hq]

/-- Multiplying a homogeneous space by a binary cube makes it p-homogeneous. -/
public theorem product (x : X) (h : ∀ a b : X, ∃ g : X ≃ₜ X, g a = b) :
    IsPHomogeneous (X × ((X ≃ₜ X) → Bool)) := by
  refine ⟨Move X, inferInstance, action, injective x, compose, pointwise x, ?_⟩
  rintro ⟨a, z⟩ ⟨b, w⟩
  obtain ⟨g, hg⟩ := h a b
  refine ⟨⟨g, fun i ↦ w i ^^ z (g⁻¹ * i)⟩, Prod.ext hg ?_⟩
  funext i
  change ((w i ^^ z (g⁻¹ * i)) ^^ z (g⁻¹ * i)) = w i
  simp only [Bool.xor_assoc, Bool.xor_self, Bool.xor_false]

private theorem lower {Y : Type} [TopologicalSpace Y] [Nonempty Y] {𝒰 : Set (Set X)}
    (hu : ∀ U ∈ 𝒰, IsOpen U ∧ U.Nonempty) (hd : 𝒰.PairwiseDisjoint id) :
    #𝒰 ≤ topCellularity (X × Y) := by
  let F (U : Set X) := (Prod.fst : X × Y → X) ⁻¹' U
  have hi : Function.Injective F := Set.preimage_injective.mpr Prod.fst_surjective
  have ho : ∀ V ∈ F '' 𝒰, IsOpen V ∧ V.Nonempty := by
    rintro _ ⟨U, hU, rfl⟩
    obtain ⟨h, a, ha⟩ := hu U hU
    exact ⟨h.preimage continuous_fst, (a, Classical.arbitrary Y), ha⟩
  have hs : (F '' 𝒰).PairwiseDisjoint id := by
    rintro _ ⟨U, hU, rfl⟩ _ ⟨V, hV, rfl⟩ hne
    exact (hd hU hV (fun he ↦ hne (congrArg F he))).preimage Prod.fst
  unfold topCellularity
  refine le_csSup ?_ ⟨_, ho, hs, mk_image_eq hi⟩
  refine ⟨#(Set (X × Y)), ?_⟩
  rintro _ ⟨𝒱, -, -, rfl⟩
  exact mk_set_le _

/-- TBE-OP-1919. There are compact Hausdorff p-homogeneous spaces with
cellularity above the continuum. -/
public theorem not_op1919 : ¬At353CompactPHomogeneousCellularityLeContinuum := by
  intro h
  let κ := Order.succ continuum.{0}
  have hk : ℵ₀ ≤ κ := aleph0_le_continuum.trans (Order.le_succ _)
  obtain ⟨𝒰, hu, hd, he⟩ := exists_pairwiseDisjoint_open_kappa hk
  have hp := product (RowSpace.allBlank κ) (homogeneousSpace_rowSpace hk).out
  have hs := h _ inferInstance inferInstance hp
  exact (Order.lt_succ _).not_ge (he.ge.trans ((lower hu hd).trans hs))

end TopologyByExample.OpenProblems.Resolved.PointAction
