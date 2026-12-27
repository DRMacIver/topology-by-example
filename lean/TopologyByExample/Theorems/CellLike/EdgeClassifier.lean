/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Potentials

/-!
# The degree-one classifier in characteristic two

The potential construction identifies edge cycles over the
two-element field with the projective space used for the
looped cohomology operations. In particular its pointed
inclusion satisfies the tower test.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace KOne

variable {n : ℕ}

theorem as_potential {x : Co (Simplex n)} (hx : Normal 0 x) :
    ∃ a : Fin (n + 1) → F, potential a = x := by
  refine ⟨fun i ↦ x (.mk (SSet.stdSimplex.const n i (Opposite.op ⦋0⦌))), ?_⟩
  apply (normal _).ext hx
  intro u
  rw [potential_val]
  have h : SSet.stdSimplex.const n (u.val 0) (Opposite.op ⦋0⦌) = u.val := by
    apply SSet.stdSimplex.ext
    intro i
    rw [show i = 0 from @Subsingleton.elim (Fin 1) inferInstance _ _]
    rfl
  rw [h]

theorem differential_surj {x : Co (Simplex n)} (hx : Normal 1 x) (hd : d x = 0) :
    ∃ a : EdgeCycle F (Fin (n + 1)), d (potential (a.val 0)) = x := by
  obtain ⟨b, hb, he⟩ := hx.primitive hd
    ((Simplex.acyclic n).zero hx.pure.on_cl Nat.zero_lt_one)
  obtain ⟨z, rfl⟩ := as_potential hb
  refine ⟨EdgeCycle.of z, (differential_of_const (-z 0) ?_).trans he⟩
  intro i
  change z i - z 0 + z i = -z 0
  rw [sub_eq_add_neg, add_right_comm, twice_zero, zero_add]

/-- The cocycle represented by the transition function. -/
def projective : KOne F ⟶ Space 1 where
  app _ := ↾fun a ↦ ⟨fun _ ↦ d (potential (a.val 0)),
    fun _ ↦ ⟨(normal _).diff, fun _ ↦ d_d _⟩⟩
  naturality _ _ u := ConcreteCategory.hom_ext _ _ fun a ↦
    Subtype.ext (funext fun _ ↦ (differential_natural a u.unop).symm)

instance : IsIso projective := by
  have hm : Mono projective := by
    rw [NatTrans.mono_iff_mono_app]
    intro k
    rw [mono_iff_injective]
    exact fun _ _ h ↦ differential_inj (congrFun (congrArg Subtype.val h) ())
  have he : Epi projective := by
    rw [NatTrans.epi_iff_epi_app]
    rintro ⟨⟨n⟩⟩
    rw [epi_iff_surjective]
    intro x
    obtain ⟨a, ha⟩ := differential_surj (x.property.normal ()) (x.property.cycle ())
    exact ⟨a, Subtype.ext (funext fun _ ↦ ha)⟩
  exact isIso_of_mono_of_epi _

theorem good_projective {m : ℕ} (T : Adams.Tower m) (hm : 2 ≤ m) (x : Simplex 0 ⟶ KOne F) :
    Good T.target x :=
  (T.point_projective hm (x ≫ projective)).cancel (Good.iso projective)

end KOne

end TopologyByExample.CellLike
