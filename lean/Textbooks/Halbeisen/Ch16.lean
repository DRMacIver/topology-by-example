/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch16

/-!
# `Halbeisen.Ch16`

This module consolidates 6 items of the library, each in its own section, in dependency order:

* `Halbeisen.Ch16.S_dihedral_s3_example`: Halbeisen 16.S.dihedral_s3_example: the groups of order six as structures in the language of groups
* `Halbeisen.Ch16.S_nonextensional_example`: Halbeisen 16.S.nonextensional_example: a set model that is not extensional
* `Halbeisen.Ch16.I16_3`: Halbeisen 16.3: Mostowski's collapsing theorem
* `Halbeisen.Ch16.I16_4`: Halbeisen 16.4: countable extensional set models are isomorphic to countable transitive sets
* `Halbeisen.Ch16.RR120`: Halbeisen, Related Result 120: hereditarily sets of cardinality below κ
* `Halbeisen.Ch16.RR122`: Halbeisen, Related Result 122: inaccessible cardinals

The items collected here were written by Claude (Anthropic's AI model) working under the direction of David R.
MacIver, who reviews them and is responsible for them. This file was assembled by
`tools/consolidate_textbook.py`, a generator written by Claude (Anthropic's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

section S_dihedral_s3_example

/-!
## Halbeisen 16.S.dihedral_s3_example: the groups of order six as structures in the language of groups

The item compares three groups of order six, regarded as structures in the language of groups. The
dihedral group of order six is isomorphic to the symmetric group `S₃`, whereas the cyclic group `C₆`
is not isomorphic to `S₃`. For the second claim the item names a formula, `x₁ ∘ x₂ = x₂ ∘ x₁`, which
separates the two groups: it holds for all pairs of elements of `C₆` and fails for some pair in `S₃`.
The Lean groups are Mathlib's `DihedralGroup 3`, `Equiv.Perm (Fin 3)` and `Multiplicative (ZMod 6)`.
Isomorphism is the glossary's equivalence of structures `≃[groupLanguage]`, and the formula is the
local construction `commFormula`, with the free variables `x₁`, `x₂` written as `0` and `1`. The book
does not fix the language of groups; the glossary records the standard choice as a judgement call.

No part of the item is deferred.
-/

namespace Halbeisen

open FirstOrder FirstOrder.Language

-- LOCAL DEF
/-- Halbeisen 16.S.dihedral_s3_example (the formula `φ(x₁, x₂)`). The formula of the language of groups
in the free variables `0` and `1` that says the two terms `x₀ · x₁` and `x₁ · x₀` are equal. Local to
this item. -/
def commFormula : groupLanguage.Formula (Fin 2) :=
  Term.equal
    (Term.func (GroupLanguageFunc.mul : groupLanguage.Functions 2) ![Term.var 0, Term.var 1])
    (Term.func (GroupLanguageFunc.mul : groupLanguage.Functions 2) ![Term.var 1, Term.var 0])

/-- The rotation of order three in `S₃`, used to match the dihedral group with `S₃`. Local to this item. -/
private def dihRot : Equiv.Perm (Fin 3) := finRotate 3

/-- A transposition of `S₃`, the reflection used to match the dihedral group with `S₃`. Local to this
item. -/
private def dihRefl : Equiv.Perm (Fin 3) := Equiv.swap 0 1

/-- The map from the dihedral group of order six to `S₃`: rotations go to powers of `dihRot`, and
reflections go to a power of `dihRot` times `dihRefl`. Local to this item. -/
private def dihToPerm : DihedralGroup 3 → Equiv.Perm (Fin 3)
  | .r i => dihRot ^ i.val
  | .sr i => dihRot ^ (-i).val * dihRefl

/-- The map `dihToPerm` respects multiplication, checked by finite computation. -/
private theorem dihToPerm_mul (a b : DihedralGroup 3) :
    dihToPerm (a * b) = dihToPerm a * dihToPerm b := by
  revert a b
  decide

/-- The map `dihToPerm` is bijective, checked by finite computation. -/
private theorem dihToPerm_bijective : Function.Bijective dihToPerm := by
  constructor
  · have h : ∀ a b : DihedralGroup 3, dihToPerm a = dihToPerm b → a = b := by decide
    exact fun a b hab => h a b hab
  · have h : ∀ p : Equiv.Perm (Fin 3), ∃ a, dihToPerm a = p := by decide
    exact h

/-- In the language of groups, the binary function symbol of a group is multiplication. Local to this item. -/
private theorem funMap_mul_eq {G : Type} [Group G] (x : Fin 2 → G) :
    Structure.funMap (L := groupLanguage) (GroupLanguageFunc.mul : groupLanguage.Functions 2) x =
      x 0 * x 1 :=
  rfl

/-- The group isomorphism between the dihedral group of order six and `S₃`. Local to this item. -/
private noncomputable def dihMulEquiv : DihedralGroup 3 ≃* Equiv.Perm (Fin 3) :=
  MulEquiv.ofBijective (⟨dihToPerm, dihToPerm_mul⟩ : DihedralGroup 3 →ₙ* Equiv.Perm (Fin 3))
    dihToPerm_bijective

/-- Halbeisen 16.S.dihedral_s3_example. The dihedral group of order six is isomorphic to the symmetric
group `S₃`, as structures in the language of groups. -/
theorem dihedral_six_isomorphic_symmetric_three :
    Nonempty (DihedralGroup 3 ≃[groupLanguage] Equiv.Perm (Fin 3)) := by
  rw [nonempty_groupLanguage_equiv_iff]
  exact ⟨dihMulEquiv⟩

/-- Halbeisen 16.S.dihedral_s3_example. No isomorphism, in the language of groups, joins the group `C₆`
(the one of order six that is cyclic) with `S₃`. -/
theorem cyclic_six_not_isomorphic_symmetric_three :
    ¬ Nonempty (Multiplicative (ZMod 6) ≃[groupLanguage] Equiv.Perm (Fin 3)) := by
  rw [nonempty_groupLanguage_equiv_iff]
  rintro ⟨f⟩
  have hcomm : ∀ x y : Equiv.Perm (Fin 3), x * y = y * x := by
    intro x y
    have h := congrArg f (mul_comm (f.symm x) (f.symm y))
    simpa using h
  have h := hcomm (Equiv.swap 0 1) (Equiv.swap 1 2)
  revert h
  decide

/-- Halbeisen 16.S.dihedral_s3_example. The formula `commFormula` holds for every pair of elements of the
cyclic group of order six. -/
theorem commFormula_realize_cyclic_six :
    ∀ a b : Multiplicative (ZMod 6), commFormula.Realize ![a, b] := by
  intro a b
  simpa [commFormula, Formula.realize_equal, Term.realize, funMap_mul_eq] using mul_comm a b

/-- Halbeisen 16.S.dihedral_s3_example. The formula `commFormula` fails for some pair of elements of the
symmetric group `S₃`. -/
theorem commFormula_fails_symmetric_three :
    ∃ a b : Equiv.Perm (Fin 3), ¬ commFormula.Realize ![a, b] := by
  refine ⟨Equiv.swap 0 1, Equiv.swap 1 2, fun h => ?_⟩
  have h2 : Equiv.swap (0 : Fin 3) 1 * Equiv.swap 1 2 = Equiv.swap 1 2 * Equiv.swap 0 1 := by
    simpa [commFormula, Formula.realize_equal, Term.realize, funMap_mul_eq] using h
  revert h2
  decide

end Halbeisen

end S_dihedral_s3_example

section S_nonextensional_example

/-!
## Halbeisen 16.S.nonextensional_example: a set model that is not extensional

The item gives a small set model `M = (M, ∈)` that fails extensionality. Its underlying set is
`M = {∅, {{∅}}}`, the glossary object `Halbeisen.nonextensionalExample`. Two facts are stated: the
model satisfies the formula `∀z (z ∈ ∅ ↔ z ∈ {{∅}})`, because no member of `M` lies in `{{∅}}`, while
`∅` and `{{∅}}` are different sets, so the model does not satisfy `∅ = {{∅}}`. Together they say that
the model is not extensional, which the file also states directly. The Lean rendering of satisfaction
in the model is the restriction of the quantifiers to `M` with the genuine equality and membership of
sets; the glossary's `IsExtensionalSetModel` is the notion of extensionality for set models.

No part of the item is deferred.
-/

namespace Halbeisen

universe u

/-- The singleton `{∅}` is not the empty set, since it has the member `∅`. -/
private theorem singleton_empty_ne_empty : ({∅} : ZFSet.{u}) ≠ ∅ := by
  intro h
  have hm : (∅ : ZFSet.{u}) ∈ ({∅} : ZFSet.{u}) := ZFSet.mem_singleton.2 rfl
  rw [h] at hm
  exact ZFSet.notMem_empty _ hm

/-- The singleton `{{∅}}` is not the singleton `{∅}`: equal singletons have equal members, and
`{∅}` is not empty. -/
private theorem singleton_singleton_ne : ({{∅}} : ZFSet.{u}) ≠ ({∅} : ZFSet.{u}) := by
  intro h
  exact singleton_empty_ne_empty (ZFSet.singleton_inj.1 h)

/-- Halbeisen 16.S.nonextensional_example. The model `M = {∅, {{∅}}}` satisfies the formula
`∀z (z ∈ ∅ ↔ z ∈ {{∅}})`: every member `z` of `M` lies outside `{{∅}}`, and `∅` has no members. -/
theorem nonextensionalExample_forall_mem_iff_empty_singleton :
    ∀ z ∈ nonextensionalExample.{u}, (z ∈ (∅ : ZFSet.{u}) ↔ z ∈ ({{∅}} : ZFSet.{u})) := by
  intro z hz
  simp only [nonextensionalExample, ZFSet.mem_insert_iff, ZFSet.mem_singleton] at hz
  rcases hz with rfl | rfl
  · constructor
    · intro h
      exact absurd h (ZFSet.notMem_empty _)
    · intro h
      rw [ZFSet.mem_singleton] at h
      exact absurd h.symm singleton_empty_ne_empty
  · constructor
    · intro h
      exact absurd h (ZFSet.notMem_empty _)
    · intro h
      rw [ZFSet.mem_singleton] at h
      exact absurd h singleton_singleton_ne

/-- Halbeisen 16.S.nonextensional_example. The model `M = {∅, {{∅}}}` does not satisfy `∅ = {{∅}}`:
the two sets are different, since `{{∅}}` has a member and `∅` does not. -/
theorem nonextensionalExample_empty_ne_singleton :
    (∅ : ZFSet.{u}) ≠ ({{∅}} : ZFSet.{u}) := by
  intro h
  have hm : ({∅} : ZFSet.{u}) ∈ ({{∅}} : ZFSet.{u}) := ZFSet.mem_singleton.2 rfl
  rw [← h] at hm
  exact ZFSet.notMem_empty _ hm

/-- Halbeisen 16.S.nonextensional_example. The set model `M = {∅, {{∅}}}` is not extensional: the two
members `∅` and `{{∅}}` of `M` have the same members in `M`, but they are different sets. -/
theorem nonextensionalExample_not_isExtensionalSetModel :
    ¬ IsExtensionalSetModel nonextensionalExample.{u} := by
  intro h
  have hA : (∅ : ZFSet.{u}) ∈ nonextensionalExample.{u} := by
    simp [nonextensionalExample]
  have hB : ({{∅}} : ZFSet.{u}) ∈ nonextensionalExample.{u} := by
    simp [nonextensionalExample]
  exact nonextensionalExample_empty_ne_singleton ((h _ hA _ hB).2
    nonextensionalExample_forall_mem_iff_empty_singleton)

end Halbeisen

end S_nonextensional_example

section I16_3

/-!
## Halbeisen 16.3: Mostowski's collapsing theorem

At the set level, for a set model `(M, ∈)` whose membership relation is extensional, there is a map `π` on
the sets such that the image `N = π[M]` is transitive and `π` is a bijection from `M` onto `N` that preserves
and reflects membership on `M`. Such a map is unique on `M`. The statement is about the sets `M` and `N` of
Chapter 3, so it uses `ZFSet` and the local construction `collapseImage` for the image `π[M]`, and the
`IsExtensionalSetModel` notion of the glossary. The map is total, and only its values on `M` are constrained.

Not formalized (class `DEFERRED_META`): the framing relative to a model `V` of ZFC, and the hypothesis that the
set model satisfies a finite fragment `ZFC*` of ZFC. Only the consequence of that hypothesis that the proof uses,
the extensionality of membership on `M`, is assumed directly. The collapsing map and its uniqueness are stated
inside `ZFSet`, which is a model of ZFC, and not in a model `V` of ZFC.

Degenerate case: when `M` is empty the statement holds with `π` the empty map, since the image is empty and so
transitive; no extra hypothesis is needed.
-/

namespace Halbeisen

universe u

-- LOCAL DEF

/-- Halbeisen 16.3 (local construction): the set `π[M]` of the images of the members of `M` under a map
`π`, which is the set `N` of the theorem. -/
noncomputable def collapseImage (M : ZFSet.{u}) (π : ZFSet.{u} → ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.range (fun x : ↥M => π x)

/-- Halbeisen 16.3 (local definition): the map `π` is a Mostowski collapse of `M` when its image
`N = π[M]` is transitive, and `π` maps `M` bijectively onto `N` with `y ∈ x` if and only if `π y ∈ π x`
for all `x, y ∈ M`. -/
def IsCollapseOf (M : ZFSet.{u}) (π : ZFSet.{u} → ZFSet.{u}) : Prop :=
  (collapseImage M π).IsTransitive ∧
    Set.BijOn π (M : Set ZFSet.{u}) ((collapseImage M π : ZFSet.{u}) : Set ZFSet.{u}) ∧
    ∀ x ∈ M, ∀ y ∈ M, (y ∈ x ↔ π y ∈ π x)

/-- Halbeisen 16.3 (proof device): the collapsing map built by recursion on membership. The value at `x`
is the set of the values at the members of `x` that lie in `M`; outside `M` the values are whatever the
recursion produces, and only the values on `M` matter. -/
private noncomputable def collapseRec (M : ZFSet.{u}) : ZFSet.{u} → ZFSet.{u} :=
  fun x => WellFounded.fix (C := fun _ => ZFSet.{u}) ZFSet.mem_wf
    (fun x ih => ZFSet.range (fun y : {y : ↥x // (y.1 : ZFSet.{u}) ∈ M} => ih y.1.1 y.1.2)) x

/-- Halbeisen 16.3 (proof device): the recursion equation for `collapseRec`. -/
private theorem collapseRec_eq (M x : ZFSet.{u}) :
    collapseRec M x = ZFSet.range (fun y : {y : ↥x // (y.1 : ZFSet.{u}) ∈ M} => collapseRec M y.1.1) :=
  WellFounded.fix_eq _ _ _

/-- Halbeisen 16.3 (proof device): the members of the collapsed value of `x` are the collapsed values of
the members of `x` that lie in `M`. -/
private theorem mem_collapseRec_iff {M x v : ZFSet.{u}} :
    v ∈ collapseRec M x ↔ ∃ w : {w : ↥x // (w.1 : ZFSet.{u}) ∈ M}, collapseRec M w.1.1 = v := by
  rw [collapseRec_eq]
  exact ZFSet.mem_range

/-- Halbeisen 16.3 (proof device): a member of `M` below `x` has its image as a member of the image of
`x`. -/
private theorem collapseRec_mem {M x z : ZFSet.{u}} (hzx : z ∈ x) (hz : z ∈ M) :
    collapseRec M z ∈ collapseRec M x :=
  mem_collapseRec_iff.mpr ⟨⟨⟨z, hzx⟩, hz⟩, rfl⟩

/-- Halbeisen 16.3 (proof device): a member of the image of `x` is the image of a member of `x` that
lies in `M`. -/
private theorem exists_of_collapseRec_mem {M x z : ZFSet.{u}} (h : collapseRec M z ∈ collapseRec M x) :
    ∃ w, w ∈ x ∧ w ∈ M ∧ collapseRec M w = collapseRec M z := by
  obtain ⟨⟨⟨w, hwx⟩, hwM⟩, hw⟩ := mem_collapseRec_iff.mp h
  exact ⟨w, hwx, hwM, hw⟩

/-- Halbeisen 16.3 (proof device): the collapsing map is injective on `M`. The induction is on the
membership relation; the two inclusions of the extensionality test use the hypothesis for the member
of `x` (respectively of the other set) that witnesses the inclusion. -/
private theorem collapseRec_inj {M : ZFSet.{u}} (hM : IsExtensionalSetModel M) (x : ZFSet.{u}) :
    x ∈ M → ∀ y ∈ M, collapseRec M x = collapseRec M y → x = y := by
  induction x using ZFSet.inductionOn with
  | h x ih =>
    intro hx y hy hxy
    refine (hM x hx y hy).2 (fun z hz => ⟨fun hzx => ?_, fun hzy => ?_⟩)
    · have h1 : collapseRec M z ∈ collapseRec M y := by
        rw [← hxy]
        exact collapseRec_mem hzx hz
      obtain ⟨w, hwy, hwM, hw⟩ := exists_of_collapseRec_mem h1
      have hzw : z = w := ih z hzx hz w hwM hw.symm
      rw [hzw]
      exact hwy
    · have h1 : collapseRec M z ∈ collapseRec M x := by
        rw [hxy]
        exact collapseRec_mem hzy hz
      obtain ⟨w, hwx, hwM, hw⟩ := exists_of_collapseRec_mem h1
      have hwz : w = z := ih w hwx hwM z hz hw
      rw [← hwz]
      exact hwx

/-- Halbeisen 16.3 (Mostowski's collapsing theorem). Let `M` be a set whose membership relation is
extensional. Then there is a map `π` such that `π[M]` is transitive and `π` is an isomorphism of `(M, ∈)`
onto `(π[M], ∈)`. Any two such maps agree on `M`. -/
theorem exists_unique_mostowski_collapse (M : ZFSet.{u}) (hM : IsExtensionalSetModel M) :
    ∃ π : ZFSet.{u} → ZFSet.{u}, IsCollapseOf M π ∧
      ∀ π' : ZFSet.{u} → ZFSet.{u}, IsCollapseOf M π' → ∀ x ∈ M, π' x = π x := by
  refine ⟨collapseRec M, ?_, ?_⟩
  · unfold IsCollapseOf
    refine ⟨?_, ?_, ?_⟩
    · -- the image is transitive: an element of an image is the image of a member of `M`
      intro u hu v hv
      have hu' : u ∈ ZFSet.range (fun x : ↥M => collapseRec M x) := hu
      obtain ⟨i, rfl⟩ := ZFSet.mem_range.mp hu'
      have hv' : v ∈ collapseRec M (i : ZFSet.{u}) := hv
      obtain ⟨w, hw⟩ := mem_collapseRec_iff.mp hv'
      show v ∈ ZFSet.range (fun x : ↥M => collapseRec M x)
      exact ZFSet.mem_range.mpr ⟨⟨w.1.1, w.2⟩, hw⟩
    · refine ⟨?_, ?_, ?_⟩
      · intro x hx
        have hx' : x ∈ M := hx
        show collapseRec M x ∈ collapseImage M (collapseRec M)
        exact ZFSet.mem_range.mpr ⟨⟨x, hx'⟩, rfl⟩
      · intro a ha b hb hab
        exact collapseRec_inj hM a ha b hb hab
      · intro v hv
        have hv' : v ∈ collapseImage M (collapseRec M) := hv
        obtain ⟨i, rfl⟩ := ZFSet.mem_range.mp hv'
        exact ⟨i.1, i.2, rfl⟩
    · intro x hx y hy
      refine ⟨fun h => collapseRec_mem h hy, fun h => ?_⟩
      obtain ⟨w, hwx, hwM, hw⟩ := exists_of_collapseRec_mem h
      have hwy : w = y := collapseRec_inj hM w hwM y hy hw
      rw [← hwy]
      exact hwx
  · intro π' hπ' x hx
    obtain ⟨hT, -, hmem⟩ := hπ'
    have key : ∀ x : ZFSet.{u}, x ∈ M → π' x = collapseRec M x := by
      intro x
      induction x using ZFSet.inductionOn with
      | h x ih =>
        intro hx
        ext v
        constructor
        · intro hv
          have hxN : π' x ∈ collapseImage M π' := by
            show π' x ∈ ZFSet.range (fun x : ↥M => π' x)
            exact ZFSet.mem_range.mpr ⟨⟨x, hx⟩, rfl⟩
          have hvN : v ∈ collapseImage M π' := hT (π' x) hxN hv
          have hvN' : v ∈ ZFSet.range (fun x : ↥M => π' x) := hvN
          obtain ⟨⟨y, hy⟩, hyv⟩ := ZFSet.mem_range.mp hvN'
          have hyv' : π' y = v := hyv
          have hyx : y ∈ x := (hmem x hx y hy).mpr (by rw [hyv']; exact hv)
          have hpy : π' y = collapseRec M y := ih y hyx hy
          rw [← hyv', hpy]
          exact collapseRec_mem hyx hy
        · intro hv
          obtain ⟨⟨⟨w, hwx⟩, hwM⟩, rfl⟩ := mem_collapseRec_iff.mp hv
          rw [← ih w hwx hwM]
          exact (hmem x hx w hwM).1 hwx
    exact key x hx

end Halbeisen

end I16_3

section I16_4

/-!
## Halbeisen 16.4: countable extensional set models are isomorphic to countable transitive sets

Corollary 16.4 says that a countable extensional set model is isomorphic to a countable transitive set.
Here the set model is a countable set `M` of the set level with its membership relation, extensional in
the sense of `Halbeisen.IsExtensionalSetModel`, and the transitive set is a countable `N` with
`Halbeisen.IsomorphicSetModels M N`. The book obtains it from Mostowski's Collapsing Theorem 16.3. That
theorem is not imported here (its own file is not yet proved), so the collapsing map is built directly in
this file, by well-founded recursion on the membership relation of `M`, following the same construction.
"Countable" is `M.card ≤ ℵ₀`.

The book's hypotheses that the ambient model satisfies ZFC and that the finite fragment ZFC* contains the
Axiom of Extensionality, with `M` a model of ZFC*, enter the proof only through the extensionality of `M`.
The statement therefore takes extensionality of `M` as its hypothesis (a reading choice, following the
book's proof). The ambient universe is the set level itself, so `N` lies in it automatically.

Not formalized (deferred meta claims, the class given in brackets): that `M` satisfies a finite fragment
ZFC* of ZFC, and that the isomorphic transitive set `N` satisfies ZFC* (the satisfaction relation of
finite fragments of ZFC, `DEFERRED_META`).
-/

namespace Halbeisen

universe u

/-- The membership relation on the members of a set `M`. -/
private def collapseRel (M : ZFSet.{u}) : ↥M → ↥M → Prop :=
  fun a b => (a : ZFSet.{u}) ∈ (b : ZFSet.{u})

private theorem collapseRel_wf (M : ZFSet.{u}) : WellFounded (collapseRel M) :=
  InvImage.wf (fun a : ↥M => (a : ZFSet.{u})) ZFSet.mem_wf

/-- The collapsing map on the members of `M`: the image of `a` is the set of the images of the members
of `M` that lie in `a`, defined by well-founded recursion along membership. -/
private noncomputable def collapseMap (M : ZFSet.{u}) : ↥M → ZFSet.{u} :=
  WellFounded.fix (collapseRel_wf M) fun a IH =>
    ZFSet.range (fun b : {b : ↥M // collapseRel M b a} => IH b.1 b.2)

/-- The image `N` of the collapsing map. -/
private noncomputable def collapseSet (M : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.range (fun a : ↥M => collapseMap M a)

private theorem mem_collapseMap {M : ZFSet.{u}} (a : ↥M) (z : ZFSet.{u}) :
    z ∈ collapseMap M a ↔ ∃ b : ↥M, (b : ZFSet.{u}) ∈ (a : ZFSet.{u}) ∧ collapseMap M b = z := by
  rw [collapseMap, WellFounded.fix_eq, ZFSet.mem_range]
  constructor
  · rintro ⟨⟨b, hb⟩, rfl⟩
    exact ⟨b, hb, rfl⟩
  · rintro ⟨b, hb, rfl⟩
    exact ⟨⟨b, hb⟩, rfl⟩

private theorem mem_collapseSet {M : ZFSet.{u}} (z : ZFSet.{u}) :
    z ∈ collapseSet M ↔ ∃ a : ↥M, collapseMap M a = z := by
  unfold collapseSet
  exact ZFSet.mem_range

private theorem collapseMap_injective {M : ZFSet.{u}} (hM : IsExtensionalSetModel M) :
    ∀ a b : ↥M, collapseMap M a = collapseMap M b → a = b := by
  intro a
  refine WellFounded.induction
    (C := fun a : ↥M => ∀ b : ↥M, collapseMap M a = collapseMap M b → a = b)
    (collapseRel_wf M) a ?_
  intro a ih b hab
  apply Subtype.ext
  apply (hM a.1 a.2 b.1 b.2).2
  intro z hz
  constructor
  · intro hza
    have hmem : collapseMap M ⟨z, hz⟩ ∈ collapseMap M b := by
      rw [← hab]
      exact (mem_collapseMap a _).2 ⟨⟨z, hz⟩, hza, rfl⟩
    obtain ⟨d, hdb, hd⟩ := (mem_collapseMap b _).1 hmem
    have hzd : z = d.1 := congrArg Subtype.val (ih ⟨z, hz⟩ hza d hd.symm)
    rw [hzd]
    exact hdb
  · intro hzb
    have hmem : collapseMap M ⟨z, hz⟩ ∈ collapseMap M a := by
      rw [hab]
      exact (mem_collapseMap b _).2 ⟨⟨z, hz⟩, hzb, rfl⟩
    obtain ⟨d, hda, hd⟩ := (mem_collapseMap a _).1 hmem
    have hdz : d.1 = z := congrArg Subtype.val (ih d hda ⟨z, hz⟩ hd)
    rw [← hdz]
    exact hda

/-- Halbeisen 16.4. A countable extensional set model `M` is isomorphic to a countable transitive set
`N`. -/
theorem exists_countable_transitive_isomorphic_of_extensional (M : ZFSet.{u})
    (hM : IsExtensionalSetModel M) (hcount : M.card ≤ Cardinal.aleph0) :
    ∃ N : ZFSet.{u}, N.IsTransitive ∧ N.card ≤ Cardinal.aleph0 ∧ IsomorphicSetModels M N := by
  have hcountSet : (M : Set ZFSet.{u}).Countable := (card_le_aleph0_iff_countable M).1 hcount
  have : Countable ↥M := hcountSet.to_subtype
  have hset : ((collapseSet M : ZFSet.{u}) : Set ZFSet.{u}) = Set.range (fun a : ↥M => collapseMap M a) := by
    ext z
    rw [Set.mem_range, ← mem_collapseSet]
    rfl
  refine ⟨collapseSet M, ?_, ?_, ?_⟩
  · intro y hy z hz
    obtain ⟨a, rfl⟩ := (mem_collapseSet y).1 hy
    obtain ⟨b, _, rfl⟩ := (mem_collapseMap a z).1 hz
    exact (mem_collapseSet _).2 ⟨b, rfl⟩
  · rw [card_le_aleph0_iff_countable, hset]
    exact Set.countable_range _
  · have hinj : Function.Injective
        (fun a : ↥M => (⟨collapseMap M a, (mem_collapseSet _).2 ⟨a, rfl⟩⟩ :
          ↥(collapseSet M))) := by
      intro a b h
      exact collapseMap_injective hM a b (congrArg Subtype.val h)
    have hsurj : Function.Surjective
        (fun a : ↥M => (⟨collapseMap M a, (mem_collapseSet _).2 ⟨a, rfl⟩⟩ :
          ↥(collapseSet M))) := by
      rintro ⟨z, hz⟩
      obtain ⟨a, ha⟩ := (mem_collapseSet z).1 hz
      exact ⟨a, Subtype.ext ha⟩
    refine ⟨Equiv.ofBijective _ ⟨hinj, hsurj⟩, ?_⟩
    intro x y
    constructor
    · intro hyx
      exact (mem_collapseMap x _).2 ⟨y, hyx, rfl⟩
    · intro h
      obtain ⟨b, hbx, hb⟩ := (mem_collapseMap x _).1 h
      have hby : b = y := collapseMap_injective hM b y hb
      rw [← hby]
      exact hbx

end Halbeisen

end I16_4

section RR120

/-!
## Halbeisen, Related Result 120: hereditarily sets of cardinality below κ

For an infinite regular cardinal κ, the class `H_κ` of Chapter 16 collects the sets whose transitive
closure has cardinality less than κ (the glossary's `hereditarilyLT`). The Related Result makes three
claims about the two classes `H_ω` and `H_{ω₁}`: that `H_ω` coincides with `V_ω`, that it consists of
the hereditarily finite sets, and that `H_{ω₁}` consists of the hereditarily countable sets. Each claim
is stated here pointwise, as an equivalence for every set. The definition of `H_κ` is the glossary's,
and the phrase "hereditarily of cardinality less than κ" is terminology, so neither is stated as a
claim. The notions "hereditarily finite" and "hereditarily countable" are not in the glossary; they are
given here as the finiteness, respectively countability, of the transitive closure. Both claims concern
κ = ℵ₀ and κ = ℵ₁, which are regular, so no regularity hypothesis is needed.
-/

namespace Halbeisen

universe u

namespace RR120

-- LOCAL DEF
/-- Halbeisen, Related Result 120. new: a set is hereditarily finite when its transitive closure
`TC(x)` is a finite set. -/
def TCFinite (x : ZFSet.{u}) : Prop :=
  (transitiveClosure x : Set ZFSet.{u}).Finite

-- LOCAL DEF
/-- Halbeisen, Related Result 120. new: a set is hereditarily countable when its transitive closure
`TC(x)` is countable, in the book's sense (finite or countably infinite, that is `Set.Countable`). -/
def TCCountable (x : ZFSet.{u}) : Prop :=
  (transitiveClosure x : Set ZFSet.{u}).Countable

end RR120

/-- Halbeisen, Related Result 120. The class `H_ω` of sets hereditarily of cardinality less than ℵ₀
has the same members as `V_ω`. -/
def RelatedResult.hereditarilyLT_aleph0_eq_vLevel_omega : Prop :=
  ∀ x : ZFSet.{u}, x ∈ hereditarilyLT (Cardinal.aleph0.{u}) ↔ x ∈ vLevel ZFSet.omega

/-- Halbeisen, Related Result 120. The class `H_ω` of sets hereditarily of cardinality less than ℵ₀
consists of the hereditarily finite sets, that is, the sets whose transitive closure is finite. -/
def RelatedResult.hereditarilyLT_aleph0_eq_hereditarilyFinite : Prop :=
  ∀ x : ZFSet.{u}, x ∈ hereditarilyLT (Cardinal.aleph0.{u}) ↔ RR120.TCFinite x

/-- Halbeisen, Related Result 120. The class `H_{ω₁}` of sets hereditarily of cardinality less than ℵ₁
consists of the hereditarily countable sets, that is, the sets whose transitive closure is countable. -/
def RelatedResult.hereditarilyLT_aleph_one_eq_hereditarilyCountable : Prop :=
  ∀ x : ZFSet.{u}, x ∈ hereditarilyLT (Cardinal.aleph 1) ↔ RR120.TCCountable x

end Halbeisen

end RR120

section RR122

/-!
## Halbeisen, Related Result 122: inaccessible cardinals

This file records the definition of an inaccessible cardinal and the claims that the Related Result
makes about it. The definition is the book's: an uncountable regular cardinal `κ` such that `2 ^ μ < κ`
for every cardinal `μ < κ`. It is stated here as a local definition, because the glossary has only
Mathlib's `Cardinal.IsInaccessible`, with a bridge theorem, and no definition in the book's form. The
letter `μ` ranges over cardinals, as the exponent `2 ^ μ` of cardinal arithmetic requires.

The Related Result makes one claim that is a statement of set theory without a model: an inaccessible
cardinal is a regular limit cardinal, which follows from Cantor's theorem. It is recorded as a
Prop-valued definition and is not proved. The remaining claims concern the models `H_ω` and `H_κ` and
what ZFC can prove. They are statements about satisfaction and provability, which the glossary does
not formalise, so they are recorded as deferred parts of this item and not stated.

Nothing in this file is proved.
-/

namespace Halbeisen

universe u

-- LOCAL DEF
/-- Halbeisen, Related Result 122 (local definition). An inaccessible cardinal is an uncountable regular
cardinal `κ` such that `2 ^ μ < κ` for every cardinal `μ < κ`. Uncountability is `ℵ₀ < κ`, and
regularity is the glossary's `IsRegularCardinal`. -/
def IsInaccessibleCardinal (κ : Cardinal.{u}) : Prop :=
  Cardinal.aleph0 < κ ∧ IsRegularCardinal κ ∧ ∀ μ : Cardinal.{u}, μ < κ → (2 : Cardinal.{u}) ^ μ < κ

/-- Halbeisen, Related Result 122. Every inaccessible cardinal is a regular limit cardinal. The book
derives this from Cantor's theorem (Theorem 3.18); the glossary's `IsLimitCardinal` is the notion of
limit cardinal used. Recorded as a claim, not proved. -/
def RelatedResult.inaccessible_regular_limit : Prop :=
  ∀ κ : Cardinal.{u}, IsInaccessibleCardinal κ → IsRegularCardinal κ ∧ IsLimitCardinal κ

end Halbeisen

end RR122
