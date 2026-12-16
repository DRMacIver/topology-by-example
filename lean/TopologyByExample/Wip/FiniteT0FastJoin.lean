/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FastArms
public import TopologyByExample.Wip.FiniteT0ConcreteCylinder
public import TopologyByExample.Slices.FiniteT0.PromotedCorePart07
public import TopologyByExample.Wip.FiniteT0FastPuncturedAcyclic
public import TopologyByExample.Wip.FiniteT0FastJoinCuts
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Critical cuts in the double cylinder over the torus

The two projections reduce the integral homology calculations to
twenty-four points, both for the whole torus and after cutting either edge.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

namespace TopologyByExample.FinitePoset.DoubleCylinder.Punctured

open Edge HomologyCert CWComplexes

private abbrev T := Circle × Circle
private def p : Circle := ⟨2, by decide⟩
private def e₁ : T := (p, o)
private def e₂ : T := (o, p)
private def origin : T := (o, o)

private instance : DecidableLT T := fun a b ↦
  decidable_of_iff (a ≤ b ∧ ¬ b ≤ a) lt_iff_le_not_ge.symm

private theorem firstEdge : origin ⋖ e₁ := by
  refine ⟨by decide +kernel, ?_⟩
  intro x
  exact (show ∀ x : T, origin < x → ¬ x < e₁ by decide +kernel) x

private theorem secondEdge : origin ⋖ e₂ := by
  refine ⟨by decide +kernel, ?_⟩
  intro x
  exact (show ∀ x : T, origin < x → ¬ x < e₂ by decide +kernel) x

private def forgetCut {x : T} (e : origin ⋖ x) : Cut e →o T :=
  ⟨Cut.val, fun _ _ h ↦ h.1⟩

section

variable {A : Type} [PartialOrder A] (j : A →o Circle × Circle) (d : Code) (sz : d.n = 24)

private def num (sz : d.n = 24) (i : ℕ) : d.Space := ⟨i % d.n, Nat.mod_lt _ (by rw [sz]; decide)⟩

private def number (j : A →o Circle × Circle) (d : Code) (sz : d.n = 24) : Base (A := A) j → d.Space
  | left x => num d sz x.val
  | right y => num d sz (4 + y.val)
  | mid w => num d sz (8 + (j w).1.val * 4 + (j w).2.val)

private def order (reflects : ∀ x y, number (A := A) j d sz x ≤ number (A := A) j d sz y ↔ x ≤ y)
    (onto : ∀ i : d.Space, (∃ x, number (A := A) j d sz (left x) = i) ∨
        (∃ y, number (A := A) j d sz (right y) = i) ∨ ∃ a : A, number (A := A) j d sz (mid a) = i) :
    Base (A := A) j ≃o d.Space := by
  have surj : Function.Surjective (number (A := A) j d sz) := by
    intro i
    rcases onto i with ⟨x, hx⟩ | ⟨y, hy⟩ | ⟨a, ha⟩
    · exact ⟨_, hx⟩
    · exact ⟨_, hy⟩
    · exact ⟨_, ha⟩
  have inj : Function.Injective (number (A := A) j d sz) := fun x y e ↦
    le_antisymm ((reflects x y).mp e.le) ((reflects y x).mp e.ge)
  exact ⟨Equiv.ofBijective _ ⟨inj, surj⟩, reflects _ _⟩

end

private def fullOrder : Base (OrderHom.id : T →o T) ≃o JoinFull.code.Space := by
  refine order _ _ rfl ?_ ?_
  · intro x y
    cases x <;> cases y <;>
      simp only [show ∀ a b : Base (OrderHom.id : T →o T), a ≤ b ↔ rel a b from
        fun _ _ ↦ Iff.rfl, rel] <;> decide +revert +kernel
  · decide +kernel

private instance {x : T} {e : origin ⋖ x} : Fintype (Cut e) :=
  Fintype.ofEquiv T ⟨Cut.mk, Cut.val, fun _ ↦ rfl, fun _ ↦ rfl⟩

private instance {x : T} {e : origin ⋖ x} : DecidableLE (Cut e) :=
  fun a b ↦ inferInstanceAs (Decidable (a.val ≤ b.val ∧ (a.val = origin → b.val ≠ x)))

private def firstOrder : Base (forgetCut firstEdge) ≃o JoinFirst.code.Space := by
  refine order _ _ rfl ?_ ?_
  · intro x y
    cases x <;> cases y <;>
      simp only [show ∀ a b : Base (forgetCut firstEdge), a ≤ b ↔ rel a b from
        fun _ _ ↦ Iff.rfl, rel] <;> decide +revert +kernel
  · decide +kernel

private def secondOrder : Base (forgetCut secondEdge) ≃o JoinSecond.code.Space := by
  refine order _ _ rfl ?_ ?_
  · intro x y
    cases x <;> cases y <;>
      simp only [show ∀ a b : Base (forgetCut secondEdge), a ≤ b ↔ rel a b from
        fun _ _ ↦ Iff.rfl, rel] <;> decide +revert +kernel
  · decide +kernel

private theorem middle {x : T} (e : origin ⋖ x) : (mid origin : Full) ⋖ mid x := by
  refine ⟨lt_of_le_of_ne e.1.le (fun h ↦ e.1.ne (mid.inj h)), ?_⟩
  rintro (y | y | y) u v
  · exact False.elim u.le
  · exact False.elim u.le
  · exact e.2 (lt_of_le_of_ne u.le (fun h ↦ u.ne (congrArg mid h)))
      (lt_of_le_of_ne v.le (fun h ↦ v.ne (congrArg mid h)))

private def cutOrder {x : T} (e : origin ⋖ x) :
    Cut (middle e) ≃o Over (forgetCut e) where
  toFun := by rintro ⟨u | v | w⟩; exacts [left u, right v, mid ⟨w⟩]
  invFun := by rintro (u | v | w); exacts [⟨left u⟩, ⟨right v⟩, ⟨mid w.val⟩]
  left_inv := by rintro ⟨u | v | w⟩ <;> rfl
  right_inv := by rintro (u | v | w) <;> rfl
  map_rel_iff' := by
    rintro ⟨u | v | w⟩ ⟨r | s | t⟩
    all_goals try exact ⟨fun h ↦ ⟨h, by simp⟩, fun h ↦ h.1⟩
    exact ⟨fun h ↦ ⟨h.1, fun i j ↦ h.2 (mid.inj i) (mid.inj j)⟩,
      fun h ↦ ⟨h.1, fun i j ↦ h.2 (congrArg mid i) (congrArg mid j)⟩⟩

private theorem critical {x : T} (e : origin ⋖ x) {d : Code}
    (eq : Base (forgetCut e) ≃o d.Space) (ac : AcyclicSpace d.Space) :
    Critical (middle e) := by
  let : TopologicalSpace (Cut (middle e)) := Topology.upperSet _
  have : Topology.IsUpperSet (Cut (middle e)) := ⟨rfl⟩
  let w := (Topology.IsUpperSet.WithUpperSetHomeomorph (α := Cut (middle e))).trans
    (homeomorphOfOrderIso (cutOrder e))
  apply (SameWeakHomotopyCoordinates.of_homeomorph w .rationallyAcyclic rfl).mpr
  have := Pi1Cert.Examples.circle4_pathConnectedSpace
  have : Nonempty (Cut e) := ⟨⟨origin⟩⟩
  have ha : AcyclicSpace (Over (forgetCut e)) := by
    refine ⟨connected _ _, fun n hn ↦ ?_⟩
    have := ac.vanish n hn
    let m := homotopyEquivSingularHomologyEquiv ℤ (homeomorphOfOrderIso eq).toHomotopyEquiv n
    exact ((compare (forgetCut e) n).trans m).injective.subsingleton
  exact acyclic_rationallyAcyclic (h := ha)

open Pi1Cert.Examples HigmanAspherical

/-- The cylinder with the complete torus as its common source. -/
@[expose] def fullOrderModel : FinitePoset.Model :=
  let a := FinitePoset.Model.ofCode circle4Code
  let h := FinitePoset.Model.ofCode hopCode
  present (SphereProduct.product h a) (SphereProduct.product a h)
    (SphereProduct.product a a) f g

/-- The two edges based at a minimal point of the torus meet the subdivision criterion. -/
theorem full_edges :
    let a : Full := mid (o, o)
    let b : Full := mid (⟨2, by decide⟩, o)
    let c : Full := mid (o, ⟨2, by decide⟩)
    let z : Full := mid (⟨2, by decide⟩, ⟨2, by decide⟩)
    ∃ (h : a ⋖ b) (k : a ⋖ c), Critical h ∧ Critical k ∧ b ≠ c ∧ b < z ∧ c < z ∧
      ∀ y, b < y → c < y → y = z := by
  have h := critical firstEdge firstOrder (JoinFirst.agrees.acyclic.mpr rfl)
  have k := critical secondEdge secondOrder (JoinSecond.agrees.acyclic.mpr rfl)
  refine ⟨middle firstEdge, middle secondEdge, h, k,
    fun e ↦ (by decide +kernel : e₁ ≠ e₂) (mid.inj e), ?_, ?_, ?_⟩
  · exact lt_of_le_of_ne (show e₁ ≤ (p, p) by decide +kernel)
      (fun e ↦ (by decide +kernel : e₁ ≠ (p, p)) (mid.inj e))
  · exact lt_of_le_of_ne (show e₂ ≤ (p, p) by decide +kernel)
      (fun e ↦ (by decide +kernel : e₂ ≠ (p, p)) (mid.inj e))
  · rintro (u | v | w) i j
    · exact False.elim i.le
    · exact False.elim i.le
    · exact congrArg mid ((show ∀ x : T, e₁ ≤ x → e₂ ≤ x → x = (p, p) by decide +kernel)
        w i.le j.le)

/-- The double cylinder after alternating subdivisions of the two critical edges. -/
@[expose] def fullFixedModel : FixedModel fullOrderModel := by
  let a : Full := mid (o, o)
  let b : Full := mid (⟨2, by decide⟩, o)
  let c : Full := mid (o, ⟨2, by decide⟩)
  let z : Full := mid (⟨2, by decide⟩, ⟨2, by decide⟩)
  exact fixedModel fullOrderModel (a := a) (b := b) (c := c) (z := z)
    full_edges

theorem full_homology : TrivialFirstHomologySpace Full ∧ TorsionFreeHomologySpace Full := by
  let m (n : ℕ) : SingularHomology ℤ Full n ≃ₗ[ℤ] SingularHomology ℤ JoinFull.code.Space n :=
    (compare (OrderHom.id : T →o T) n).trans
      (homotopyEquivSingularHomologyEquiv ℤ (homeomorphOfOrderIso fullOrder).toHomotopyEquiv n)
  have := (JoinFull.agrees.trivialFirstHomology.mpr rfl).out
  have tf := JoinFull.agrees.torsionFreeHomology.mpr rfl
  refine ⟨⟨(m 1).injective.subsingleton⟩, ⟨fun n y k hk hky ↦ ?_⟩⟩
  apply (m n).injective
  rw [map_zero]
  exact tf.out n _ k hk (by rw [← map_nsmul, hky, map_zero])

assert_standard_axioms fullFixedModel
assert_standard_axioms full_homology

end TopologyByExample.FinitePoset.DoubleCylinder.Punctured
