/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FastKillLoops
public import TopologyByExample.Wip.AsphericalUnionCodeTables
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Circle generators of the sixteen-point Klein bottle

The two generators in the checked presentation correspond to the
non-tree edges (1, 5) and (2, 10). Their tree loops run around the
four-point subspaces on (0, 1, 4, 5) and (0, 2, 8, 10), respectively.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

namespace TopologyByExample.FinitePoset.DoubleCylinder

open CategoryTheory Set AsphericalUnion EdgePath Pi1Cert Pi1Cert.Examples GroupCert
open GroupCert.Examples

variable {X : Type} [PartialOrder X] [TopologicalSpace X] [Topology.IsUpperSet X]

private theorem step {r : X} (T : RootedTree r) (v p i : X)
    (hv : v ≠ r) (hp : T.parent v = p) (hi : T.base v = i) (hip : i ≤ p) (hiv : i ≤ v) :
    T.route v = T.route p ≫ chartArrow i hip hiv := by
  subst p i
  exact T.route_of_ne v hv

private theorem up {r : X} (T : RootedTree r) (b : X) (hb : r < b) (hp : T.parent b = r) :
    T.route b = chartArrow r le_rfl hb.le := by
  rw [step T b r r hb.ne' hp (by simp [RootedTree.base, hp, hb]) le_rfl hb.le,
    RootedTree.route_root, Category.id_comp]

private theorem down {r : X} (T : RootedTree r) (a c : X)
    (ha : a ≠ r) (hc : r < c) (hac : a < c) (hp : T.parent a = c) (hq : T.parent c = r) :
    T.route a = chartArrow r le_rfl hc.le ≫ chartArrow a hac.le le_rfl := by
  rw [step T a c a ha hp (by simp [RootedTree.base, hp, hac.not_gt]) hac.le le_rfl,
    up T c hc hq]

private theorem map_arrow (f : circle4Code.Space →o X) (i : circle4Code.Space)
    {x y : circle4Code.Space} (hx : i ≤ x) (hy : i ≤ y) :
    (FundamentalGroupoid.map (continuousMap f)).map (chartArrow i hx hy) =
      chartArrow (f i) (f.monotone hx) (f.monotone hy) := by
  have h : range ((chartPath i hx hy).map (continuousMap f).continuous) ⊆ Ici (f i) := by
    rintro _ ⟨t, rfl⟩
    exact f.monotone (range_chartPath_subset i hx hy ⟨t, rfl⟩)
  exact fromPath_eq_chartArrow _ _ h

private abbrev z : circle4Code.Space := ⟨0, by decide⟩
private abbrev a : circle4Code.Space := ⟨1, by decide⟩
private abbrev c : circle4Code.Space := ⟨2, by decide⟩
private abbrev b : circle4Code.Space := ⟨3, by decide⟩

private def square : FundamentalGroup circle4Code.Space z :=
  End.of (chartArrow z le_rfl (show z ≤ b by decide) ≫
    chartArrow a (show a ≤ b by decide) le_rfl ≫
    chartArrow a le_rfl (show a ≤ c by decide) ≫ chartArrow z (show z ≤ c by decide) le_rfl)

private theorem square_eq (f : circle4Code.Space →o X) (T : RootedTree (f z))
    (ha : f a ≠ f z) (hb : f z < f b) (hc : f z < f c)
    (hac : f a < f c) (hab : f a < f b)
    (pa : T.parent (f a) = f c) (pb : T.parent (f b) = f z) (pc : T.parent (f c) = f z) :
    FundamentalGroup.map (continuousMap f) z square = edgeLoop T ⟨(f a, f b), hab⟩ := by
  apply End.ext
  change (FundamentalGroupoid.map (continuousMap f)).map square.asHom = _
  simp only [square, Functor.map_comp, map_arrow, edgeLoop, up T _ hb pb,
    down T _ _ ha hc hac pa pc, IsIso.inv_comp, inv_chartArrow]
  rfl

/-- The two circles following the horizontal and vertical pairs of edges. -/
@[expose] def axis (vertical : Bool) : circle4Code.Space →o kleinQuotientCode.Space :=
  let idx (i : circle4Code.Space) := if vertical then [0, 2, 8, 10].getD i.val 0
    else [0, 1, 4, 5].getD i.val 0
  let p (i : circle4Code.Space) : kleinQuotientCode.Space :=
    ⟨idx i, (show ∀ j, idx j < kleinQuotientCode.n by cases vertical <;> decide +kernel) i⟩
  ⟨p, by unfold Monotone; cases vertical <;> decide +kernel⟩

private theorem gen0 : kleinQuotientPi1.symm (klein.elem [2 * 0]) =
    FundamentalGroup.map (continuousMap (axis false)) z square := by
  simp only [kleinQuotientPi1, MulEquiv.symm_trans_apply, Tietze.mulEquiv_symm_elem _ _ _
    (show 0 < kleinQuotientTietze.bwd.length by decide), Pres.congrMulEquiv_symm_elem]
  let T := TreeData.tree kleinQuotientTree_check
  change (EdgePath.fundamentalGroupMulEquiv T).symm
    ((edgePathMulEquiv _ kleinQuotientTree_check).symm
      ((edgePres kleinQuotientCode kleinQuotientTree).elem [2 * 3])) = _
  rw [edgePathMulEquiv_symm_elem _ (by decide +kernel), EdgePath.fundamentalGroupMulEquiv_symm_gen]
  symm
  exact square_eq (axis false) T (by decide) (by decide) (by decide) (by decide)
    (by decide) (by rfl) (by rfl) (by rfl)

private theorem gen1 : kleinQuotientPi1.symm (klein.elem [2 * 1]) =
    FundamentalGroup.map (continuousMap (axis true)) z square := by
  simp only [kleinQuotientPi1, MulEquiv.symm_trans_apply, Tietze.mulEquiv_symm_elem _ _ _
    (show 1 < kleinQuotientTietze.bwd.length by decide), Pres.congrMulEquiv_symm_elem]
  let T := TreeData.tree kleinQuotientTree_check
  change (EdgePath.fundamentalGroupMulEquiv T).symm
    ((edgePathMulEquiv _ kleinQuotientTree_check).symm
      ((edgePres kleinQuotientCode kleinQuotientTree).elem [2 * 13])) = _
  rw [edgePathMulEquiv_symm_elem _ (by decide +kernel), EdgePath.fundamentalGroupMulEquiv_symm_gen]
  symm
  exact square_eq (axis true) T (by decide) (by decide) (by decide) (by decide)
    (by decide) (by rfl) (by rfl) (by rfl)

theorem axes_detect : Detects [axis false, axis true] := by
  intro M _ F h
  have := kleinQuotient_pathConnectedSpace
  apply TrivialOnLoops.of_point (TreeData.rootPoint kleinQuotientTree_check)
  let ρ := loopHom F (TreeData.rootPoint kleinQuotientTree_check)
  have eq : ρ.comp kleinQuotientPi1.symm.toMonoidHom = 1 := by
    apply PresentedGroup.ext
    intro i
    rw [MonoidHom.comp_apply, MulEquiv.coe_toMonoidHom, MonoidHom.one_apply, Pres.of_eq_elem]
    obtain ⟨n, hn⟩ := i
    have hn' : n < 2 := hn
    interval_cases n
    · rw [gen0]
      exact h _ (List.mem_cons_self) z square
    · rw [gen1]
      exact h _ (by simp : axis true ∈ [axis false, axis true]) z square
  intro p
  obtain ⟨q, rfl⟩ := kleinQuotientPi1.symm.surjective p
  exact DFunLike.congr_fun eq q

assert_standard_axioms axes_detect

end TopologyByExample.FinitePoset.DoubleCylinder
