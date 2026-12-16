/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.DismantleCode
public import TopologyByExample.Theorems.AlgebraicTopology.AsphericalGroups
public import TopologyByExample.Wip.AsphericalUnionCode
public import TopologyByExample.Wip.FiniteT0FullAsphericalCertCovering
public import TopologyByExample.Wip.GroupTheoryBSAsphericalAffine

/-!
# A Baumslag–Solitar block of the Higman model: data and pieces

The finite model of Higman's presentation complex built by `tools/finite_t0_higman_blocks.py`
is glued from four blocks. Each block is a finite model of the mapping torus of the degree-two
map of the circle, whose fundamental group is the Baumslag–Solitar group `BS(1, 2)`. This file
records one block as it sits in the 161-point model (`blockCode`, 46 points: the base point,
the 40 points of the layers `C × J` of the block, where `C` is an eight-point circle and `J` the
fence `j₀ < j₁ > j₂ < j₃ > j₄`, and five more points of its base circle `A`), with the
up-set topology.

The block is covered by two open sets: `U`, the base circle with the layers `j₀, j₁, j₃, j₄`,
and `V`, the layers `j₁, j₂, j₃`. Their intersection is the disjoint union of the layers `j₁` and
`j₃`, two eight-point circles. This file records that `U` dismantles onto a four-point circle in
`A` and `V` onto the layer `j₂` (`dismantles_U`, `dismantles_V`); with the height-one pieces
this makes the three pieces aspherical (`Wip/FiniteT0FullHigmanAsphericalBlock.lean`).

It also records an edge labelling of the block with values in the dyadic affine group
(`blockLabel`), checked to be a cocycle by computation; its holonomy shows that the pieces are
`π₁`-injective (`Wip/FiniteT0FullHigmanAsphericalBlock.lean`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.HigmanAspherical

open AsphericalUnion BSAspherical EdgePath

/-- The block: 46 points, labelled along a linear extension. -/
def blockCode : Code :=
  ⟨[
    1, 2, 4, 8, 16, 32, 65, 160, 257, 513, 1025, 2080, 4097, 8224, 16385, 32769, 65542, 131084,
    262168, 524306, 1049345, 2097729, 4194371, 8388772, 16777481, 33554961, 67109891, 134219812,
    268439561, 536879152, 1073758241, 2147516449, 5368725729, 10737451425, 18253630497,
    36507260961, 69793247265, 139586479137, 274929550105, 549796184659, 1104893001959,
    2209786003885, 4416501533735, 8833003067437, 17662784860217, 35324563072051], by decide +kernel⟩

/-- The up masks of the points of `blockCode`. -/
def blockUps : List ℕ :=
  [
    70368063706945, 41231757934594, 16492817219588, 28862465835016, 53601763065872, 69543716202656,
    1653568700480, 3311428173952, 2482508923136, 824670421504, 39737104532480, 13245813360640,
    26491626721280, 52983253442560, 23181012254720, 46362024509440, 5497558204416, 10995116408832,
    17867064213504, 35734128427008, 274878955520, 549757911040, 1649271635968, 3298543271936,
    2473917939712, 824667275264, 39582485708800, 13194273751040, 26388547502080, 52777095004160,
    23181012238336, 46362024476672, 1103806595072, 2207613190144, 4415226380288, 8830452760576,
    17660905521152, 35321811042304, 274877906944, 549755813888, 1099511627776, 2199023255552,
    4398046511104, 8796093022208, 17592186044416, 35184372088832]

theorem blockUps_ok : blockCode.upsOK blockUps = true := by decide +kernel

/-- The mask of `U`: the base circle and the layers `j₀, j₁, j₃, j₄`. -/
def maskU : ℕ := 70368743194593

/-- The mask of `V`: the layers `j₁, j₂, j₃`. -/
def maskV : ℕ := 70094936801310

/-- The mask of `U ∩ V`: the layers `j₁` and `j₃`. -/
def maskUV : ℕ := 70094935818240

/-- The mask of a four-point circle in the base circle. -/
def maskCore : ℕ := 3221225505

/-- The mask of the layer `j₂`. -/
def maskL2 : ℕ := 983070

/-- The open set `U`. -/
abbrev setU : Finset blockCode.Space := blockCode.maskSet maskU

/-- The open set `V`. -/
abbrev setV : Finset blockCode.Space := blockCode.maskSet maskV

/-- The intersection `U ∩ V`. -/
abbrev setUV : Finset blockCode.Space := blockCode.maskSet maskUV

/-- The four-point circle onto which `U` dismantles. -/
abbrev setCore : Finset blockCode.Space := blockCode.maskSet maskCore

/-- The layer `j₂`, onto which `V` dismantles. -/
abbrev setL2 : Finset blockCode.Space := blockCode.maskSet maskL2

/-- A dismantling of `U` onto the four-point circle. -/
def dismantleU : List (ℕ × ℕ) :=
  [
    (6, 0), (7, 5), (8, 0), (9, 0), (10, 0), (11, 5), (12, 0), (13, 5), (14, 0), (15, 0), (20, 0),
    (21, 0), (22, 0), (23, 5), (24, 0), (25, 0), (26, 0), (27, 5), (28, 0), (29, 5), (32, 30),
    (33, 31), (34, 30), (35, 31), (36, 30), (37, 31), (38, 0), (39, 0), (40, 30), (41, 31),
    (42, 30), (43, 31), (44, 30), (45, 31)]

/-- A dismantling of `V` onto the layer `j₂`. -/
def dismantleV : List (ℕ × ℕ) :=
  [
    (22, 1), (23, 2), (24, 3), (25, 4), (26, 1), (27, 2), (28, 3), (29, 4), (38, 18), (39, 19),
    (40, 16), (41, 17), (42, 16), (43, 17), (44, 18), (45, 19)]

theorem dismantles_U : Dismantles setU setCore :=
  Code.dismantles_of_checkDismantle blockUps_ok dismantleU _ _ (by decide +kernel)

theorem dismantles_V : Dismantles setV setL2 :=
  Code.dismantles_of_checkDismantle blockUps_ok dismantleV _ _ (by decide +kernel)

/-- The values of the edge labelling: the identity, the translation by one, the doubling, and
the doubling followed by the translations by one and by two. -/
def blockVals : List Aff := [⟨0, 0⟩, ⟨0, 1⟩, ⟨1, 0⟩, ⟨1, 1⟩, ⟨1, 2⟩]

/-- The packed table of the edge labelling (three bits for each pair). -/
def blockTabs : List ℕ :=
  [
    192780793097983750576978908480404690305024, 43556309119379596437796206842336941965312, 0, 0, 0,
    198311524195428067980981146908778928537600, 166153499473114493336347919389818880, 0, 0, 0,
    43556145562028552590725764016514495676416, 0, 0, 0, 16503695779362381255079684021882445627392,
    176276910395934403392690671411562694049792, 0, 0, 0, 0, 0, 0,
    166153499473114484112975882535043072, 0, 0, 0, 43556142965880123323311949751266331066368, 0, 0,
    0, 16503695779362381255079684021882445627392, 176276910395934403392690671411562694049792, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]

/-- The edge labelling of the block. -/
def blockLab : ℕ → ℕ → Aff := packedLabel blockVals blockTabs 3

/-- The edge labelling of the block, on its edges. -/
def blockLabel : Edge blockCode.Space → Aff := codeLabel blockCode blockLab

theorem isCocycle_blockLabel : IsCocycle blockLabel :=
  isCocycle_of_cocycleCheck (by decide +kernel)

end TopologyByExample.FinitePoset.HigmanAspherical
