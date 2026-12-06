/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch16

/-!
# Halbeisen 16.3: Mostowski's collapsing theorem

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

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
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
