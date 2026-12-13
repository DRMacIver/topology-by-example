/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0SmallHolonomy
public import TopologyByExample.Wip.FiniteT0Periodic
import TopologyByExample.Wip.FiniteT0ReducedWeakPoint
import TopologyByExample.Wip.FiniteT0FullAsphericalCertProduct
import TopologyByExample.Wip.FiniteT0FullAsphericalCertGraph
public import TopologyByExample.Wip.FiniteT0FullHomologyCertValues
import TopologyByExample.Wip.FiniteT0FullAsphericalTorsionFinite
import TopologyByExample.Wip.FiniteT0FullAsphericalTorsionTorus
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Asphericity of the seventy-point bundle

The projection has layers of sizes 22, 16, 16 and 16 in cyclic order.
Layer two is the product of two four-point circles. Each entry of the
certificate gives the mask of a backwards neighbourhood, its final
point and a list of beat deletions contracting it to that point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

namespace TopologyByExample.FinitePoset.SmallOrders.Bundle

open McCord.Realization Periodic Pi1Cert.Examples CWComplexes

/-- Cyclic levels, starting with the refined layer. -/
def levels : List ℤ :=
  [0, 0, 2, 2, 2, 2, 0, 0, 0, 1, 3, 3, 2, 2, 0, 0, 0, 0, 1, 0, 1, 1, 0, 2, 2, 2, 2, 0, 2, 3, 2,
    0, 3, 0, 0, 0, 0, 0, 0, 1, 3, 3, 3, 1, 1, 2, 1, 0, 0, 2, 1, 2, 3, 3, 3, 2, 3, 1, 1, 3, 1, 0,
    3, 3, 1, 3, 1, 1, 3, 1]

private def ups : List ℕ :=
  [1180380308756079134209, 1179467360528828497922, 1178113062573533304324,
    1176541245835994992648, 1176191105804591439888, 1177762922545889159200,
    1180461441005998573632, 1178521263908123230336, 1142473585064021524736,
    831544706116188373504, 346529477726069326848, 346466425132262885376, 622938498592212520960,
    622578230413232185344, 922337208495840968704, 269784759146140172288, 533298535499437244416,
    108446828560663052288, 830535838227006488576, 479624634659399794688, 830248750793192636416,
    831257618682375831552, 109527685874166267904, 553450735907289169920, 1038242477014199042048,
    553440607755955077120, 139510292641308737536, 1033018020246467903488, 138352877432880496640,
    345903476278890070016, 1037828075480793743360, 908520318635404689408, 345966528876454608896,
    774907366498625388544, 732397889555745734656, 1057085326783227625472, 184467440805814992896,
    627189298643563708416, 885443715812936384512, 221360929434270433280, 46116861283785506816,
    13835060254305419264, 332041397724818440192, 92233729164640780288, 608742572024601247744,
    27670151294936416256, 737869833317126242304, 23058570829625294848, 442722139244005949440,
    594908059327086460928, 221362054784421462016, 110682716242070994944, 46121363783901249536,
    332050400526026670080, 299777605596289695744, 442757886566048202752, 13907115649320091648,
    738013878136457920512, 609030784808566915072, 300336051950083637248, 93386641873154605056,
    85316191340906676224, 4611686018427387904, 9223372036854775808, 18446744073709551616,
    36893488147419103232, 73786976294838206464, 147573952589676412928, 295147905179352825856,
    590295810358705651712]

private def checks : List (ℕ × ℕ × List (ℕ × ℕ)) :=
  [
    (346529477726069326848, 68, [(42, 10), (52, 10), (56, 10), (59, 10), (62, 10), (63, 10),
      (65, 10), (10, 68)]),
    (345903476278890070016, 68, [(40, 29), (41, 29), (53, 29), (54, 29), (62, 29), (63, 29),
      (65, 29), (29, 68)]),
    (831544706116188373504, 69, [(39, 9), (46, 9), (58, 9), (60, 9), (64, 9), (66, 9), (67, 9),
      (9, 69)]),
    (830535838227006488576, 69, [(39, 18), (43, 18), (57, 18), (58, 18), (64, 18), (66, 18),
      (67, 18), (18, 69)]),
    (830248750793192636416, 69, [(43, 20), (44, 20), (50, 20), (57, 20), (64, 20), (66, 20),
      (67, 20), (20, 69)]),
    (831257618682375831552, 69, [(44, 21), (46, 21), (50, 21), (60, 21), (64, 21), (66, 21),
      (67, 21), (21, 69)]),
    (346466425132262885376, 68, [(41, 11), (52, 11), (53, 11), (59, 11), (62, 11), (63, 11),
      (65, 11), (11, 68)]),
    (345966528876454608896, 68, [(40, 32), (42, 32), (54, 32), (56, 32), (62, 32), (63, 32),
      (65, 32), (32, 68)]),
    (309631481580976340992, 68, [(63, 56), (56, 62), (62, 59), (59, 68)]),
    (1, 0, []),
    (4, 2, []),
    (32, 5, []),
    (609030784808566915072, 69, [(64, 58), (58, 69)]),
    (608742572024601247744, 69, [(64, 44), (44, 69)]),
    (332041397724818440192, 68, [(65, 42), (42, 68)]),
    (46116861283785506816, 65, [(63, 40), (40, 65)]),
    (309631481580976340992, 68, [(63, 56), (56, 62), (62, 59), (59, 68)]),
    (13907115649320091648, 63, [(62, 56), (56, 63)]),
    (256, 8, []),
    (332050400526026670080, 68, [(65, 53), (53, 68)]),
    (128, 7, []),
    (2, 1, []),
    (13835060254305419264, 63, [(62, 41), (41, 63)]),
    (221362054784421462016, 67, [(66, 50), (50, 67)]),
    (737869833317126242304, 69, [(67, 46), (46, 69)]),
    (221360929434270433280, 67, [(66, 39), (39, 67)]),
    (93386641873154605056, 66, [(64, 60), (60, 66)]),
    (295147905179352825856, 68, []),
    (92233729164640780288, 66, [(64, 43), (43, 66)]),
    (16, 4, []),
    (738013878136457920512, 69, [(67, 57), (57, 69)]),
    (299777605596289695744, 68, [(62, 54), (54, 68)]),
    (8, 3, []),
    (36893488147419103232, 65, []),
    (46121363783901249536, 65, [(63, 52), (52, 65)]),
    (300336051950083637248, 68, [(62, 59), (59, 68)]),
    (36893488147419103232, 65, []),
    (36893488147419103232, 65, []),
    (295147905179352825856, 68, []),
    (65793, 16, [(0, 16), (8, 16)]),
    (268435480, 28, [(3, 28), (4, 28)]),
    (8240, 13, [(4, 13), (5, 13)]),
    (33554444, 25, [(2, 25), (3, 25)]),
    (131456, 17, [(7, 17), (8, 17)]),
    (2147483778, 31, [(1, 31), (7, 31)]),
    (18446744073709551616, 64, []),
    (134217731, 27, [(0, 27), (1, 27)]),
    (4611686018427387904, 62, []),
    (295147905179352825856, 68, []),
    (590295810358705651712, 69, []),
    (32898, 15, [(1, 15), (7, 15)]),
    (73786976294838206464, 66, []),
    (67108900, 26, [(2, 26), (5, 26)]),
    (8388656, 23, [(4, 23), (5, 23)]),
    (1073741848, 30, [(3, 30), (4, 30)]),
    (147573952589676412928, 67, []),
    (4108, 12, [(2, 12), (3, 12)]),
    (42949673408, 35, [(7, 33), (8, 35), (33, 6), (6, 35)]),
    (51539607873, 35, [(0, 34), (8, 35), (34, 6), (6, 35)]),
    (16777252, 24, [(2, 24), (5, 24)]),
    (17184063555, 34, [(0, 34), (1, 22), (22, 6), (6, 34)]),
    (9223372036854775808, 63, []),
    (562951043952700, 49, [(12, 49), (2, 24), (3, 30), (13, 49), (4, 30), (5, 24), (24, 49),
      (30, 49)]),
    (35184707645500, 45, [(12, 45), (2, 26), (3, 28), (13, 45), (4, 28), (5, 26), (26, 45),
      (28, 45)]),
    (140791179772355, 47, [(0, 34), (17, 47), (7, 31), (8, 35), (22, 47), (1, 31), (31, 47),
      (34, 6), (6, 35), (35, 47)]),
    (2251800191172668, 51, [(23, 51), (4, 28), (5, 26), (25, 51), (2, 26), (3, 28), (26, 51),
      (28, 51)]),
    (2305843026397987267, 61, [(15, 61), (1, 22), (7, 17), (16, 61), (0, 34), (8, 17), (17,
      61), (22, 6), (6, 34), (34, 61)]),
    (281586780701123, 48, [(15, 36), (7, 33), (16, 48), (0, 27), (8, 35), (27, 1), (1, 19),
      (19, 6), (33, 6), (35, 6), (36, 6), (6, 48)]),
    (36028798151426108, 55, [(23, 55), (4, 30), (5, 24), (24, 2), (2, 25), (25, 3), (3, 30),
      (30, 55)]),
    (474728120771, 38, [(8, 35), (27, 38), (1, 31), (31, 7), (33, 37), (7, 14), (14, 0), (34,
      37), (35, 6), (6, 37), (37, 0), (0, 38)])]

private def square : List ℕ :=
  [2, 3, 12, 25, 5, 4, 13, 23, 24, 30, 49, 55, 26, 28, 45, 51]

private def inverse : List ℕ :=
  [0, 0, 0, 1, 5, 4, 0, 0, 0, 0, 0, 0, 2, 6, 0, 0, 0, 0, 0, 0, 0, 0, 0, 7, 8, 3, 12, 0, 13, 0,
    9, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 14, 0, 0, 0, 10, 0, 15, 0, 0, 0, 11, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]

/-- Projection to the four layers. -/
def cycle : Periodic.Cycle bundle.Space where
  colour x := levels.getD x.val 0
  step := by decide +kernel

private def entry (x : bundle.Space) := checks.getD x.val (0, 0, [])

private theorem back_contracts (x : bundle.Space) :
    ContractibleSpace (OfFinite (back cycle x)) := by
  have hu : bundle.upsOK ups = true := by decide +kernel
  have ht : ∀ a, (entry a).2.1 < bundle.n := by decide +kernel
  have hm : ∀ a y, y ∈ bundle.maskSet (entry a).1 ↔ y ∈ back cycle a := by
    simp only [back, Set.mem_ofPred_eq]
    decide +kernel
  have hd : ∀ a, bundle.checkDismantle ups (entry a).1 (entry a).2.2 (2 ^ (entry a).2.1) =
      true := by decide +kernel
  exact Code.contractible_mask_realization hu (hm x) ⟨_, ht x⟩ (hd x)

private abbrev Torus := circle4Code.Space × circle4Code.Space

private def num (x : Torus) := square.getD (4 * x.1.val + x.2.val) 0

private def image (x : Torus) : bundle.Space :=
  ⟨num x, (show ∀ y, num y < bundle.n by decide +kernel) x⟩

private def pre (x : bundle.Space) : Torus :=
  let i := inverse.getD x.val 0
  (⟨i / 4 % 4, Nat.mod_lt _ (by decide : 0 < 4)⟩, ⟨i % 4, Nat.mod_lt _ (by decide : 0 < 4)⟩)

private def torusLayer : Torus ≃o layer cycle 2 where
  toFun x := ⟨image x, (show ∀ y, image y ∈ layer cycle 2 by
    simp only [layer, Set.mem_ofPred_eq]; decide +kernel) x⟩
  invFun x := pre x.val
  left_inv x := (show ∀ y, pre (image y) = y by decide +kernel) x
  right_inv x := Subtype.ext ((show ∀ y ∈ layer cycle 2, image (pre y) = y by
    simp only [layer, Set.mem_ofPred_eq]; decide +kernel) _ x.property)
  map_rel_iff' := by
    intro x y
    exact (show ∀ a b, image a ≤ image b ↔ a ≤ b by decide +kernel) x y

theorem aspherical : AsphericalSpace bundle.Space := by
  have := circle4_pathConnectedSpace
  have hc : AsphericalSpace circle4Code.Space := asphericalSpace_of_heightAtMostOne (by decide)
  have ht : AsphericalSpace Torus := prod_aspherical_iff.mpr ⟨hc, hc⟩
  apply Periodic.aspherical cycle back_contracts 2
  exact (asphericalSpace_iff_of_homotopyEquiv
    (homeomorphOfOrderIso torusLayer).toHomotopyEquiv).mp ht

theorem joined_of_sphere (hs : AsphericalSpace sphere.Space) : AsphericalSpace Joined :=
  Sheets.aspherical_of_cores hs aspherical

theorem homotopy (h : (⟨false, false, false, false⟩ : HomologyValues).Agrees bundle.Space) :
    (⟨false, true, false, false, true, false, false, false, false⟩ :
      HomotopyValues).Agrees bundle.Space := by
  have := aspherical
  have na : ¬ AbelianFundamentalGroupSpace bundle.Space := fun _ ↦
    Bool.false_ne_true (h.torsionFreeHomology.mp
      FiniteT0.torsionFreeHomologySpace_of_aspherical_abelian)
  have ns : ¬ SimplyConnectedSpace bundle.Space := fun _ ↦ na ⟨fun _ _ _ ↦ Subsingleton.elim _ _⟩
  have nf : ¬ FiniteFundamentalGroupSpace bundle.Space := fun _ ↦
    ns simplyConnectedSpace_of_aspherical_of_finiteFundamentalGroup
  exact ⟨iff_of_false ns Bool.false_ne_true, iff_of_true aspherical rfl,
    iff_of_false na Bool.false_ne_true, iff_of_false nf Bool.false_ne_true,
    iff_of_true torsionFreeFundamentalGroupSpace_of_aspherical rfl,
    h.acyclic, h.rationallyAcyclic, h.torsionFreeHomology, h.trivialFirstHomology⟩

assert_standard_axioms homotopy
assert_standard_axioms joined_of_sphere
assert_standard_axioms aspherical

end TopologyByExample.FinitePoset.SmallOrders.Bundle
