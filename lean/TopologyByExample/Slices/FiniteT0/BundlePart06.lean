/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.BundlePart01
public import TopologyByExample.Slices.FiniteT0.BundlePart04
public import TopologyByExample.Slices.FiniteT0.BundlePart05

/-!
# `TopologyByExample.Slices.FiniteT0.BundlePart06`

Consolidated from 15 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Slices.FiniteT0.UpperBoundMaps
section _Consolidated_001

/-!
# Valid clauses about self-maps of finite T₀ spaces

Eight valid clauses over the projected finite T₀ coordinates involving self-maps and
homeomorphisms.

Several hold in every topological space: a rigid space has an abelian homeomorphism group, the
fixed-point property implies the homeomorphism fixed-point property and connectedness (a
nontrivial clopen set `U` gives the fixed-point-free continuous map sending `U` to a point
outside it and its complement to a point inside it), a rigid nonempty space has the
homeomorphism fixed-point property, and so does an almost discrete space, since a homeomorphism
sends its only non-isolated point to a non-isolated point.

The others use the specialization order. An order automorphism of a finite chain fixes every
point, so a hereditarily connected finite T₀ space is rigid. In a completely normal, semiregular
finite T₀ space that is not discrete, a point `p` maximal among the non-maximal points lies
below two maximal points, and exchanging them is an order automorphism (`exists_swap`), so the
space is not rigid. The last clause is
`discreteTopology_of_not_homeomorphismFixedPointProperty`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset

open Set Topology

section Order

variable {α : Type*} [PartialOrder α]

/-- An order automorphism of a finite chain is the identity. -/
theorem orderRigid_of_comparable [Finite α] (h : ∀ a b : α, a ≤ b ∨ b ≤ a) :
    OrderRigid α := by
  intro e he a
  rcases h (e a) a with hle | hle
  · exact he.eq_of_apply_le hle
  · have := he.symm.eq_of_apply_le (p := e a) (by simpa only [Equiv.symm_apply_apply] using hle)
    rw [Equiv.symm_apply_apply] at this
    exact this.symm

/-- In a finite poset where any two points below a common point are comparable and the
semiregularity test holds, a strict comparability gives two distinct points whose exchange is an
order automorphism. -/
theorem exists_swap [Finite α] [DecidableEq α]
    (hcn : ∀ x a b : α, a ≤ x → b ≤ x → a ≤ b ∨ b ≤ a)
    (hsr : ∀ x y : α, (∀ z, y ≤ z → ∃ w, x ≤ w ∧ z ≤ w) → x ≤ y)
    {a b : α} (hab : a < b) : ∃ c d : α, c ≠ d ∧ PreservesOrder (Equiv.swap c d) := by
  classical
  obtain ⟨p, -, hp⟩ := Finite.exists_le_maximal (p := fun x : α ↦ ¬ IsMax x) (a := a)
    (not_isMax_iff.2 ⟨b, hab⟩)
  have hmax (q : α) (hpq : p < q) : IsMax q := by
    by_contra hq
    exact hpq.not_ge (hp.2 hq hpq.le)
  have hbelow (c : α) (hpc : p < c) (z : α) (hzc : z < c) : z ≤ p := by
    rcases hcn c z p hzc.le hpc.le with h | h
    · exact h
    · rcases h.eq_or_lt with h | h
      · exact h.ge
      · exact absurd hzc ((hmax z h).not_lt)
  obtain ⟨c, hpc⟩ := not_isMax_iff.1 hp.1
  obtain ⟨d, hpd, hdc⟩ : ∃ d, p < d ∧ d ≠ c := by
    by_contra! h
    refine hpc.not_ge (hsr c p fun z hz ↦ ⟨c, le_rfl, ?_⟩)
    rcases hz.eq_or_lt with rfl | hz
    · exact hpc.le
    · exact (h z hz).le
  have hmono (x y : α) (hxy : x ≤ y) : Equiv.swap c d x ≤ Equiv.swap c d y := by
    by_cases hxc : x = c
    · rw [hxc] at hxy ⊢
      rw [← (hmax c hpc).eq_of_le hxy]
    by_cases hxd : x = d
    · rw [hxd] at hxy ⊢
      rw [← (hmax d hpd).eq_of_le hxy]
    rw [Equiv.swap_apply_of_ne_of_ne hxc hxd]
    by_cases hyc : y = c
    · rw [hyc] at hxy ⊢
      rw [Equiv.swap_apply_left]
      exact (hbelow c hpc x (hxy.lt_of_ne hxc)).trans hpd.le
    by_cases hyd : y = d
    · rw [hyd] at hxy ⊢
      rw [Equiv.swap_apply_right]
      exact (hbelow d hpd x (hxy.lt_of_ne hxd)).trans hpc.le
    rwa [Equiv.swap_apply_of_ne_of_ne hyc hyd]
  exact ⟨c, d, hdc.symm, fun x y ↦ ⟨fun h ↦ by simpa using hmono _ _ h, hmono x y⟩⟩

end Order

namespace UpperBound

/-- A rigid space has an abelian homeomorphism group. -/
theorem abelianHomeomorphismGroup_of_rigidSpace (X : Type*) [TopologicalSpace X]
    [h : RigidSpace X] : AbelianHomeomorphismGroup X :=
  ⟨fun f g ↦ by rw [h.out f, h.out g]⟩

/-- The fixed-point property implies the homeomorphism fixed-point property. -/
theorem homeomorphismFixedPointProperty_of_fixedPointProperty (X : Type*) [TopologicalSpace X]
    [h : FixedPointProperty X] : HomeomorphismFixedPointProperty X :=
  ⟨fun e ↦ h.out e e.continuous⟩

/-- A space with the fixed-point property is preconnected. -/
theorem preconnectedSpace_of_fixedPointProperty (X : Type*) [TopologicalSpace X]
    [h : FixedPointProperty X] : PreconnectedSpace X := by
  classical
  rw [preconnectedSpace_iff_clopen]
  intro U hU
  by_contra hne
  push Not at hne
  obtain ⟨a, ha⟩ := hne.1
  obtain ⟨b, hb⟩ : ∃ b, b ∉ U := by
    by_contra! hall
    exact hne.2 (eq_univ_of_forall hall)
  obtain ⟨x, hx⟩ := h.out (fun x ↦ if x ∈ U then b else a)
    (continuous_piecewise (by simp [hU.frontier_eq]) continuousOn_const continuousOn_const)
  by_cases hxU : x ∈ U
  · simp only [hxU, ite_true] at hx
    exact hb (hx ▸ hxU)
  · simp only [hxU, ite_false] at hx
    exact hxU (hx ▸ ha)

/-- A rigid nonempty space has the homeomorphism fixed-point property. -/
theorem homeomorphismFixedPointProperty_of_rigidSpace (X : Type*) [TopologicalSpace X]
    [h : RigidSpace X] [Nonempty X] : HomeomorphismFixedPointProperty X :=
  ⟨fun e ↦ ⟨Classical.arbitrary X, by rw [h.out e]; rfl⟩⟩

/-- An almost discrete space has the homeomorphism fixed-point property: a homeomorphism sends
the only non-isolated point to a non-isolated point. -/
theorem homeomorphismFixedPointProperty_of_almostDiscreteSpace (X : Type*) [TopologicalSpace X]
    [h : AlmostDiscreteSpace X] : HomeomorphismFixedPointProperty X := by
  obtain ⟨p, hp, hother⟩ := h.exists_not_isOpen_singleton
  refine ⟨fun e ↦ ⟨p, by_contra fun hne ↦ hp ?_⟩⟩
  have hpre : e ⁻¹' {e p} = {p} := by
    ext x
    simp [e.injective.eq_iff]
  exact hpre ▸ (hother _ hne).preimage e.continuous

/-- An almost discrete finite T₀ space has the homeomorphism fixed-point property. -/
theorem clause_almostDiscrete_hfpp : ClauseValid [(4, false), (20, true)] := by
  intro X _ _ _
  clause_simp
  by_cases h : AlmostDiscreteSpace X
  · exact Or.inr (homeomorphismFixedPointProperty_of_almostDiscreteSpace X)
  · exact Or.inl h

/-- A rigid finite T₀ space has an abelian homeomorphism group. -/
theorem clause_rigid_abelian : ClauseValid [(6, false), (7, true)] := by
  intro X _ _ _
  clause_simp
  by_cases h : RigidSpace X
  · exact Or.inr (abelianHomeomorphismGroup_of_rigidSpace X)
  · exact Or.inl h

/-- A hereditarily connected finite T₀ space is rigid. -/
theorem clause_hereditarilyConnected_rigid : ClauseValid [(6, true), (14, false)] :=
  ClauseValid.of_poset fun α _ _ _ _ ↦ by
    clause_simp
    by_cases h : HereditarilyConnectedSpace α
    · exact Or.inl (rigidSpace_iff.2 (orderRigid_of_comparable
        (FiniteT0.hereditarilyConnectedSpace_iff_comparable.1 h)))
    · exact Or.inr h

/-- A finite T₀ space with the fixed-point property is connected. -/
theorem clause_fpp_connected : ClauseValid [(13, true), (19, false)] := by
  intro X _ _ _
  clause_simp
  by_cases h : FixedPointProperty X
  · exact Or.inl (preconnectedSpace_of_fixedPointProperty X)
  · exact Or.inr h

/-- The fixed-point property implies the homeomorphism fixed-point property. -/
theorem clause_fpp_hfpp : ClauseValid [(19, false), (20, true)] := by
  intro X _ _ _
  clause_simp
  by_cases h : FixedPointProperty X
  · exact Or.inr (homeomorphismFixedPointProperty_of_fixedPointProperty X)
  · exact Or.inl h

/-- A rigid finite T₀ space that is not indiscrete has the homeomorphism fixed-point
property. -/
theorem clause_rigid_indiscrete_hfpp : ClauseValid [(1, true), (6, false), (20, true)] := by
  intro X _ _ _
  clause_simp
  by_cases hX : Nonempty X
  · by_cases h : RigidSpace X
    · exact Or.inr (Or.inr (homeomorphismFixedPointProperty_of_rigidSpace X))
    · exact Or.inr (Or.inl h)
  · rw [not_nonempty_iff] at hX
    exact Or.inl inferInstance

/-- A completely normal, semiregular, rigid finite T₀ space is discrete. -/
theorem clause_completelyNormal_semiregular_rigid_discrete :
    ClauseValid [(0, true), (6, false), (9, false), (10, false)] :=
  ClauseValid.of_poset fun α _ _ _ _ ↦ by
    clause_simp
    classical
    by_contra! h
    obtain ⟨hd, hr, hcn, hsr⟩ := h
    rw [FiniteT0.discreteTopology_iff_le_eq] at hd
    push Not at hd
    obtain ⟨a, b, hab, hne⟩ := hd
    obtain ⟨c, d, hcd, hswap⟩ := exists_swap
      (FiniteT0.completelyNormalSpace_iff_comparable_below.1 hcn)
      (FiniteT0.semiregularSpace_iff_common_upper_bounds.1 hsr) (hab.lt_of_ne hne)
    have := rigidSpace_iff.1 hr _ hswap c
    rw [Equiv.swap_apply_left] at this
    exact hcd this.symm

/-- A completely normal, semiregular finite T₀ space with an abelian homeomorphism group is
discrete or has the homeomorphism fixed-point property. -/
theorem clause_completelyNormal_semiregular_abelian_hfpp :
    ClauseValid [(0, true), (7, false), (9, false), (10, false), (20, true)] := by
  intro X _ _ _
  clause_simp
  by_contra! h
  obtain ⟨hd, ha, hcn, hsr, hh⟩ := h
  have := ha
  have := hcn
  have := hsr
  exact hd (discreteTopology_of_not_homeomorphismFixedPointProperty X hh)

end UpperBound

end TopologyByExample.FinitePoset

end

end _Consolidated_001

-- Source: TopologyByExample.Slices.FiniteT0.UpperBoundClauses
section _Consolidated_002

/-!
# At most 230 projected finite T₀ rows

Each of the 52 clauses is valid for all finite T₀ spaces. Together with the
decision tree this bounds the number of realised projections.

Generated by `tools/gen_finite_t0_upper_bound.py`.
The generator was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.UpperBound

open Slices.Sparse

private theorem forall_cons {P : List (Slices.Sparse.Literal 23) → Prop}
    {a : List (Slices.Sparse.Literal 23)} {l : List (List (Slices.Sparse.Literal 23))}
    (ha : P a) (hl : ∀ x ∈ l, P x) : ∀ x ∈ a :: l, P x :=
  List.forall_mem_cons.mpr ⟨ha, hl⟩

/-- Every clause of the upper bound is valid for finite T₀ spaces. -/
theorem upperClauses_valid : ∀ cl ∈ upperClauses, ClauseValid cl :=
  forall_cons clause_discrete_almostDiscrete <|
  forall_cons clause_discrete_completelyNormal <|
  forall_cons clause_discrete_semiregular <|
  forall_cons clause_discrete_extremallyDisconnected <|
  forall_cons clause_uniquelyHomogeneous_discrete <|
  forall_cons clause_indiscrete_uniquelyHomogeneous <|
  forall_cons clause_indiscrete_biconnected <|
  forall_cons clause_empty_indiscrete <|
  forall_cons clause_sizeOne_indiscrete <|
  forall_cons clause_empty_dispersion <|
  forall_cons clause_empty_eulerZero <|
  forall_cons clause_sizeOne_dispersion <|
  forall_cons clause_almostDiscrete_completelyNormal <|
  forall_cons clause_almostDiscrete_hfpp <|
  forall_cons clause_uniquelyHomogeneous_abelian <|
  forall_cons clause_rigid_abelian <|
  forall_cons clause_hereditarilyConnected_rigid <|
  forall_cons clause_normal_dimAtMostOne <|
  forall_cons clause_completelyNormal_normal <|
  forall_cons clause_ultraconnected_normal <|
  forall_cons clause_hereditarilyConnected_completelyNormal <|
  forall_cons clause_hyperconnected_extremallyDisconnected <|
  forall_cons clause_hyperconnected_connected <|
  forall_cons clause_ultraconnected_connected <|
  forall_cons clause_biconnected_connected <|
  forall_cons clause_fpp_connected <|
  forall_cons clause_hereditarilyConnected_hyperconnected <|
  forall_cons clause_dispersion_biconnected <|
  forall_cons clause_fpp_hfpp <|
  forall_cons clause_discrete_hfpp_sizeOne <|
  forall_cons clause_discrete_abelian_uniquelyHomogeneous <|
  forall_cons clause_normal_eulerZero_discrete <|
  forall_cons clause_semiregular_extremallyDisconnected_discrete <|
  forall_cons clause_extremallyDisconnected_discrete_hSpace <|
  forall_cons clause_rigid_indiscrete_hfpp <|
  forall_cons clause_normal_empty_hSpace <|
  forall_cons clause_extremallyDisconnected_eulerZero_empty <|
  forall_cons clause_almostDiscrete_semiregular_extremallyDisconnected <|
  forall_cons clause_almostDiscrete_ultraconnected_dispersion <|
  forall_cons clause_biconnected_almostDiscrete_extremallyDisconnected <|
  forall_cons clause_dispersion_rigid_hereditarilyConnected <|
  forall_cons clause_dispersion_abelian_dimAtMostOne <|
  forall_cons clause_normal_connected_ultraconnected <|
  forall_cons clause_completelyNormal_hyperconnected_hereditarilyConnected <|
  forall_cons clause_biconnected_completelyNormal_dispersion <|
  forall_cons clause_extremallyDisconnected_connected_hyperconnected <|
  forall_cons clause_connected_hSpace_fpp <|
  forall_cons clause_connected_hSpace_eulerZero <|
  forall_cons clause_normal_dispersion_discrete_almostDiscrete <|
  forall_cons clause_completelyNormal_semiregular_rigid_discrete <|
  forall_cons clause_dispersion_dimAtMostOne_abelian_normal <|
  forall_cons clause_completelyNormal_semiregular_abelian_hfpp <|
  fun _ h ↦ absurd h List.not_mem_nil

/-- **At most 230 projected rows are realised by finite T₀ spaces.** -/
theorem ncard_realisedProjections_le : realisedProjections.ncard ≤ 230 :=
  ncard_realisedProjections_le_of_valid upperClauses_valid

end TopologyByExample.FinitePoset.UpperBound

end

end _Consolidated_002

-- Source: TopologyByExample.Slices.FiniteT0.Witnesses.Batch00
section _Consolidated_003

/-!
# Finite T₀ witnesses, batch 00

The witnesses `w000` of the projected finite T₀ rows, each a poset code with all 23 projected values
proved by kernel computation.

GENERATED by `tools/gen_finite_t0_witnesses.py`. Do not edit by hand: change the generator
and regenerate. The Python tests fail if this file is out of date.

The generator was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Witnesses

/-- The witness `search-9.json#186`, with 9 points. -/
def w000 : Code := ⟨[1, 2, 4, 8, 16, 35, 67, 156, 284], by decide +kernel⟩

/-- The up masks of the points of `w000`. -/
def w000Ups : List ℕ := [97, 98, 388, 392, 400, 32, 64, 128, 256]

/-- A dismantling of `w000` onto its core. -/
def w000Steps : List (ℕ × ℕ) := []

theorem w000_ups : w000.upsOK w000Ups = true := by decide +kernel

theorem w000_dismantle : w000.checkDismantle w000Ups (2 ^ w000.n - 1) w000Steps
    511 = true := by
  decide +kernel

/-- A monotone self-map of `w000` without fixed points. -/
def w000Free : List ℕ := [1, 0, 0, 0, 0, 6, 5, 0, 0]

/-- An automorphism of `w000`. -/
def w000Moving : List ℕ := [0, 1, 2, 4, 3, 5, 6, 7, 8]

/-- An automorphism of `w000`. -/
def w000G : List ℕ := [0, 1, 2, 4, 3, 5, 6, 7, 8]

/-- An automorphism of `w000`. -/
def w000K : List ℕ := [0, 1, 3, 2, 4, 5, 6, 7, 8]

/-- An automorphism of `w000`. -/
def w000FreeAut : List ℕ := [1, 0, 3, 4, 2, 6, 5, 8, 7]

theorem w000_hspace : ¬AdmitsHSpaceStructure w000.Space :=
  Code.not_admitsHSpaceStructure_of_check w000_ups w000_dismantle (by decide +kernel)
    (by decide +kernel)

theorem w000_fpp : ¬FixedPointProperty w000.Space :=
  Code.not_fpp_of_not_orderFixedPointProperty
    (Code.not_orderFixedPointProperty_of_lists (g := w000Free) (by decide +kernel)
      (by decide +kernel) (by decide +kernel))

theorem w000_rigid : ¬RigidSpace w000.Space :=
  Code.not_rigidSpace_of_not_orderRigid
    (Code.not_orderRigid_of_lists (g := w000Moving) (by decide +kernel) (by decide +kernel)
      (by decide +kernel) (by decide +kernel))

theorem w000_abel : ¬AbelianHomeomorphismGroup w000.Space :=
  Code.not_abelian_of_not_orderAutomorphismsCommute
    (Code.not_orderAutomorphismsCommute_of_lists (g := w000G) (k := w000K)
      (by decide +kernel) (by decide +kernel) (by decide +kernel)
      (by decide +kernel) (by decide +kernel) (by decide +kernel)
      (by decide +kernel))

theorem w000_hfpp : ¬HomeomorphismFixedPointProperty w000.Space :=
  Code.not_hfpp_of_not_orderAutomorphismFixedPointProperty
    (Code.not_orderAutomorphismFixedPointProperty_of_lists (g := w000FreeAut)
      (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel))

/-- The witness `search-9.json#186` realises the row `0`. -/
theorem w000_realises : w000.RealisesWord 0 :=
  w000.realisesWord_of 0 (by decide +kernel)
    (Code.iff_bit_of_false w000_rigid rfl)
    (Code.iff_bit_of_false w000_abel rfl)
    (Code.iff_bit_of_false w000_fpp rfl)
    (Code.iff_bit_of_false w000_hfpp rfl)
    (Code.iff_bit_of_false w000_hspace rfl)
    (by decide +kernel)

/-- The words of the rows realised in batch 00. -/
def batch00Words : List ℕ := [0]

theorem batch00_realised : AllRealised batch00Words :=
  .cons w000_realises.mem <|
    .nil

end TopologyByExample.FinitePoset.Witnesses

end

end _Consolidated_003

-- Source: TopologyByExample.Slices.FiniteT0.Witnesses.Batch01
section _Consolidated_004

/-!
# Finite T₀ witnesses, batch 01

The witnesses `w001` of the projected finite T₀ rows, each a poset code with all 23 projected values
proved by kernel computation.

GENERATED by `tools/gen_finite_t0_witnesses.py`. Do not edit by hand: change the generator
and regenerate. The Python tests fail if this file is out of date.

The generator was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Witnesses

open MapSearch

/-- The witness `doubled-rigid-projective-plane-plus-point`, with 100 points. -/
def w001 : Code := ⟨[1, 2, 7, 8, 25, 42, 127, 128, 256, 896, 1024, 3200, 5376, 16256, 16384,
    49153, 65536, 212992, 327682, 1032199, 1048576, 2097152, 7340032, 8388608, 16777216, 58720256,
    67108864, 209715200, 336592896, 555745280, 2146435072, 2147483648, 4294967296, 15032385536,
    17179869184, 53687091200, 73015492608, 154620919808, 547615670272, 551911686144,
    1103806595200, 2199040033024, 8261428315008, 8796160147456, 17609365913608, 62176303824921,
    70368744244224, 221075188436096, 371790105089322, 562949953421439, 1125899906842624,
    2251799813685248, 7881299347898368, 9007199254740992, 28147497671065600, 47287796087390208,
    142989288169013248, 144115188075855872, 288230376151711744, 1008806316530991104,
    1152921504606846976, 3602879701896396800, 6052837899185946624, 18302628885633695744,
    18446744073709551616, 55341358121035497472, 73786976294838206464, 239807672958224171008,
    368937133274004717568, 1162152757943049650176, 1180591620717411303424, 2361183241434822606848,
    8264141345021879123968, 9444732965739290427392, 18889465931478580854784,
    66113130760175032991744, 75557863725914323419136, 236118324143482260684800,
    378969910250289028399104, 625713558980227990814720, 2416671047608540938108928,
    2417851639229258349412352, 4835703278458516698824704, 16924961474604808445886464,
    19342813113834066795298816, 60446290980731458735308800, 82208136325415501291323392,
    174087679207748035980296192, 616560432144805900979273728, 621397316014885135089401856,
    1242775742707953979673804800, 2475898968324922404530814976, 9301541370254523361753300992,
    9903595890593512187225964544, 19826383441688925664436027392, 70004294684297240191596232704,
    79228162589204235392989003776, 248908534065416032987752955904, 418598444685077026914516860928,
    633825300114257690036520615936], by decide +kernel⟩

/-- The up masks of the points of `w001`. -/
def w001Ups : List ℕ := [598134326067285, 844424930918502, 562949953945668, 897201488265336,
    598134325510224, 844424930132064, 562949953421376, 146235046505088, 288072046490368,
    4398046519808, 492581209259008, 140737488365568, 281474976722944, 8192, 184717954170880,
    35184372645888, 492581210226688, 140737489010688, 281474977497088, 524288, 141082433159168,
    281888910475264, 275955843072, 40133424316416, 288073707421696, 4399153807360,
    184719496970240, 35185580048384, 140738830532608, 281476587323392, 1073741824, 40452149477376,
    146591528779776, 4681514352640, 334715391311872, 35493609734144, 141081085739008,
    281887293571072, 274877906944, 40132174413824, 146235046494208, 288072046477312,
    4398046511104, 184717953466368, 334251534843904, 35184372088832, 492581209243648,
    140737488355328, 281474976710656, 562949953421312, 673439381998531869543329955840,
    950737951056730608451083829248, 633825300704487072300722552832,
    1010159072057005412306506481664, 673439381371336941537670987776,
    950737950171280137513584295936, 633825300114186758342389530624,
    164646025237205367548031270912, 324340290307469381207307845632, 4951760166941353888754696192,
    554597137617144185723910356992, 158456325040057890233156370432,
    316912650070892408429457965056, 9223372036854775808, 207973927393153881352563589120,
    39614081884321467302896730112, 554597138706655007577380749312, 158456325766398438135469965312,
    316912650942501065912234278912, 590295810358705651712, 158844698351037978396518776832,
    317378698044068514225492852736, 310698658007442567544700928, 45186218699128275188091715584,
    324342160349896848403075170304, 4953006861892998685932912640, 207975664430809582212491509760,
    39615441298679235254593519616, 158457836185803193473556283392, 316914463445786772317937860608,
    1208925819614629174706176, 45545071328161539527880474624, 165047388597067633447585972224,
    5270916573519783201718927360, 376856027896829123372806832128, 39962251893181181999087353856,
    158843181290805356522993876992, 317376877571789367977262972928, 309485009821345068724781056,
    45184811433916380033818034176, 164646025224955576561583521792, 324340290292769632023570546688,
    4951760157141521099596496896, 207973926599943886183052869632, 376333771942755603569333764096,
    39614081257132168796771975168, 554597137599850363154807652352, 158456325028528675187087900672,
    316912650057057350374175801344, 633825300114114700748351602688]

/-- A dismantling of `w001` onto its core. -/
def w001Steps : List (ℕ × ℕ) := [(6, 49), (56, 99)]

theorem w001_ups : w001.upsOK w001Ups = true := by decide +kernel

theorem w001_dismantle : w001.checkDismantle w001Ups (2 ^ w001.n - 1) w001Steps
    1267650600228157343902665277375 = true := by
  decide +kernel

/-- A monotone self-map of `w001` without fixed points. -/
def w001Free : List ℕ := [50, 50, 50, 50, 50, 50, 50, 50, 50, 50, 50, 50, 50, 50, 50, 50, 50, 50,
    50, 50, 50, 50, 50, 50, 50, 50, 50, 50, 50, 50, 50, 50, 50, 50, 50, 50, 50, 50, 50, 50, 50,
    50, 50, 50, 50, 50, 50, 50, 50, 50, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]

/-- The search problem `w001Aut`. -/
def w001Aut : Problem where
  n := 100
  downs := ofLimbs [2535301200456458802993406410753, 10141204801825835211973625643015,
      53241325209585634862861534625817, 162259276829213363391578010288255,
      1135814937804493543741046072017152, 4056481920730334084789450257204224,
      20606928157310097150730407306597632, 62308829953018159771767452653862912,
      269999436643811036683585809119510528, 1308467681904978159995495551886229506,
      2658455991569831745807614120561737728, 10633823966279326983230456482250096640,
      74436767763955288882613195375716073472, 265845599156983174580761412056136024064,
      704490837766005412639017741948919218176, 2722258935367507707706996859456292126720,
      19055812547572553953948978016183314808832, 68056473384187692692674921486370822160384,
      196005301802452124786649581494892065980416, 699631180213415760207681423336745301180416,
      2787614417788779005004357971778269500932224, 11150457690626229239523035494106285440238464,
      78817828863633861211838898110608919175888904, 280246095316586014000141071583878460483896320,
      713623846353140932155371969859109439603545386,
      2854495385411919762116571938900116172672335872,
      11417981541647679048466287755603842390409871360,
      59944403093650315004448010716906943225746423808,
      182687704666362864775460604089678366745160581120,
      1278813932664540053428224228627035872575092686848,
      4567192616659071619386515102239537357929396043776,
      23201338492628083826483496719377045774937115066368,
      70153505839576046033657930256369481182694854361088,
      303992340564827806986366445205060655064728807145472,
      1473203641163399083268481719380168367412408687263744,
      2993155353253689176481146537404128215876067259318272,
      11972621413014756705924586149620054638366421271183360,
      83808349891103296941472103047301422945081274325270528,
      299315535325368917648114653740370320289260899124903936,
      793186168612227631767503832412160090337917998752333824,
      3064991081731777716716694054303035038285086785305313280,
      21454937572122444017016858380109164273940806227269255168,
      76624777043294442917917351357534801994050790175975407616,
      220682351040041249292778453056264133525048104445578051584,
      787714680626479887952896296542025092602673736102742851584,
      3138574813301541820764032290328296415553950473924458315776,
      12554299275128691843019672934372788591359469897979879489536,
      88740986175103245385217080139642699384448644391707235844096,
      315529052609953319223716489943882900076537585088528572743680,
      803469022129676398227954703075894302023906659800631543332864]
  ups := ofLimbs [1070435770526520207993624661164527445550334037,
      1137338005125213898290349019433808991143592004,
      1070435769529591605251336387110263170120286288,
      185374944476577843394498794030236585846374464, 5575186310666286609770438279077467122578176,
      178405961601225727278622815253005714080152576, 10384593717069655257342467635163136,
      44601491103213619043807994025628941740064768, 178405962419012482497858166746558885933285376,
      664613997892457936452185005117669376, 357336646561650032084727253430017014792978432,
      50875159423918959661348858647495204812095488, 5576589964396204656545715988705820127789056,
      44603021667712390506157021731214885465882624, 356813964870691495895352272610159113535488000,
      51279191565517742690076699841537743467315200, 5934524479101166802801253153756629136572416,
      44993495683754167392981244093392835382870016, 357334596892080531744451235759530061154222080,
      50873574984147984041628357309479349563424768, 365174702625938953942647386714763154706923520,
      234157824584571542986125041862812193859305472, 44601490397061246283071436545630974546804736,
      178405961588244985132285746181679473257086976,
      713623846352979940529142984725029043168083968,
      1205203534316821543391261018344843287968639984806305189593088,
      1280528754019054145545625757520724768501918937159329692778496,
      1205203533194379722434971341405126986726090733811725041139712,
      208713632717135590294180841828202884983128012370615820353536,
      6277101747809444681148464228263327784498230492746768973824,
      200867255546988800816054290725236770780055348605132340199424,
      11692013098647223345946391311801156565676918308864,
      50216814678150336818697502888673854253869960129892143071232,
      200867256467734832334523129193558215392403161810223312666624,
      748288838313422294120603547001679407129749696282624,
      402325297075217428801455195307855551728029683121746050285568,
      57280337255994001168750761250106558902376057061811276480512,
      6278682121413198711720971468903757332797859117586861522944,
      50218537940576920235651968526274851091081224219437224165376,
      401736809808058867718778060605989833930511979747855040512000,
      57735237006581496849792365900860749392578197303774203084800,
      6681680558175275422442393038540395429174770206168091459584,
      50658172598862822101893519329857476401597869546273960361984,
      402322989352440070207100128343875212538351149625139705937920,
      57278553335403461970001578486770265531943814775803039711232,
      411150163667827590031244207220266796279929237188955844116480,
      263638272886240592081103155774726941236456070188589046038528,
      50216813883093446110686315386037665100761599159281609867264,
      200867255532373784442745261543199922452875224586003912065024,
      803469022129495137770981046170898213911158554241770593452032]
  edges := [(0, 2), (1, 2), (0, 4), (3, 4), (1, 5), (3, 5), (2, 6), (4, 6), (5, 6), (7, 9), (8,
      9), (7, 11), (10, 11), (8, 12), (10, 12), (9, 13), (11, 13), (12, 13), (0, 15), (14, 15),
      (14, 17), (16, 17), (1, 18), (16, 18), (2, 19), (15, 19), (17, 19), (18, 19), (20, 22), (21,
      22), (23, 25), (24, 25), (23, 27), (26, 27), (20, 28), (26, 28), (21, 29), (24, 29), (22,
      30), (25, 30), (27, 30), (28, 30), (29, 30), (31, 33), (32, 33), (31, 35), (34, 35), (20,
      36), (32, 36), (21, 37), (34, 37), (22, 38), (33, 38), (35, 38), (36, 38), (37, 38), (23,
      39), (31, 39), (7, 40), (32, 40), (8, 41), (24, 41), (9, 42), (25, 42), (33, 42), (39, 42),
      (40, 42), (41, 42), (14, 43), (26, 43), (3, 44), (34, 44), (4, 45), (15, 45), (27, 45), (35,
      45), (39, 45), (43, 45), (44, 45), (10, 46), (16, 46), (11, 47), (17, 47), (28, 47), (36,
      47), (40, 47), (43, 47), (46, 47), (5, 48), (12, 48), (18, 48), (29, 48), (37, 48), (41,
      48), (44, 48), (46, 48), (6, 49), (50, 52), (51, 52), (50, 54), (53, 54), (51, 55), (53,
      55), (52, 56), (54, 56), (55, 56), (57, 59), (58, 59), (57, 61), (60, 61), (58, 62), (60,
      62), (59, 63), (61, 63), (62, 63), (50, 65), (64, 65), (64, 67), (66, 67), (51, 68), (66,
      68), (52, 69), (65, 69), (67, 69), (68, 69), (70, 72), (71, 72), (73, 75), (74, 75), (73,
      77), (76, 77), (70, 78), (76, 78), (71, 79), (74, 79), (72, 80), (75, 80), (77, 80), (78,
      80), (79, 80), (81, 83), (82, 83), (81, 85), (84, 85), (70, 86), (82, 86), (71, 87), (84,
      87), (72, 88), (83, 88), (85, 88), (86, 88), (87, 88), (73, 89), (81, 89), (57, 90), (82,
      90), (58, 91), (74, 91), (59, 92), (75, 92), (83, 92), (89, 92), (90, 92), (91, 92), (64,
      93), (76, 93), (53, 94), (84, 94), (54, 95), (65, 95), (77, 95), (85, 95), (89, 95), (93,
      95), (94, 95), (60, 96), (66, 96), (61, 97), (67, 97), (78, 97), (86, 97), (90, 97), (93,
      97), (96, 97), (55, 98), (62, 98), (68, 98), (79, 98), (87, 98), (91, 98), (94, 98), (96,
      98), (56, 99)]
  strict := true
  accepted := [[0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22,
      23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45,
      46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68,
      69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91,
      92, 93, 94, 95, 96, 97, 98, 99], [50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63,
      64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86,
      87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11,
      12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34,
      35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49]]
  fuel := 64

theorem w001_autMatches : w001Aut.Matches w001 = true := by decide +kernel

/-- The search tree for the automorphisms of `w001`. -/
def w001AutTokens : List ℕ := [2, 0, 0, 1, 0, 1, 1]

theorem w001_autRun : w001Aut.run w001Aut.degreeState w001AutTokens = true :=
  by decide +kernel

/-- An automorphism of `w001`. -/
def w001Moving : List ℕ := [50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66,
    67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89,
    90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15,
    16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38,
    39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49]

/-- An automorphism of `w001`. -/
def w001FreeAut : List ℕ := [50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66,
    67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89,
    90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15,
    16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38,
    39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49]

theorem w001_hspace : ¬AdmitsHSpaceStructure w001.Space :=
  Code.not_admitsHSpaceStructure_of_check w001_ups w001_dismantle (by decide +kernel)
    (by decide +kernel)

theorem w001_fpp : ¬FixedPointProperty w001.Space :=
  Code.not_fpp_of_not_orderFixedPointProperty
    (Code.not_orderFixedPointProperty_of_lists (g := w001Free) (by decide +kernel)
      (by decide +kernel) (by decide +kernel))

theorem w001_rigid : ¬RigidSpace w001.Space :=
  Code.not_rigidSpace_of_not_orderRigid
    (Code.not_orderRigid_of_lists (g := w001Moving) (by decide +kernel) (by decide +kernel)
      (by decide +kernel) (by decide +kernel))

theorem w001_abel : AbelianHomeomorphismGroup w001.Space :=
  Code.abelian_of_orderAutomorphismsCommute
    (MapSearch.Code.orderAutomorphismsCommute_of_run w001_autMatches w001_autRun
      rfl (by decide +kernel))

theorem w001_hfpp : ¬HomeomorphismFixedPointProperty w001.Space :=
  Code.not_hfpp_of_not_orderAutomorphismFixedPointProperty
    (Code.not_orderAutomorphismFixedPointProperty_of_lists (g := w001FreeAut)
      (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel))

/-- The witness `doubled-rigid-projective-plane-plus-point` realises the row `128`. -/
theorem w001_realises : w001.RealisesWord 128 :=
  w001.realisesWord_of 128 (by decide +kernel)
    (Code.iff_bit_of_false w001_rigid rfl)
    (Code.iff_bit_of_true w001_abel rfl)
    (Code.iff_bit_of_false w001_fpp rfl)
    (Code.iff_bit_of_false w001_hfpp rfl)
    (Code.iff_bit_of_false w001_hspace rfl)
    (by decide +kernel)

/-- The words of the rows realised in batch 01. -/
def batch01Words : List ℕ := [128]

theorem batch01_realised : AllRealised batch01Words :=
  .cons w001_realises.mem <|
    .nil

end TopologyByExample.FinitePoset.Witnesses

end

end _Consolidated_004

-- Source: TopologyByExample.Slices.FiniteT0.Witnesses.Batch02
section _Consolidated_005

/-!
# Finite T₀ witnesses, batch 02

The witnesses `w002` of the projected finite T₀ rows, each a poset code with all 23 projected values
proved by kernel computation.

GENERATED by `tools/gen_finite_t0_witnesses.py`. Do not edit by hand: change the generator
and regenerate. The Python tests fail if this file is out of date.

The generator was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Witnesses

/-- The witness `z3-expanded-derangement-torsion-1`, with 62 points. -/
def w002 : Code := ⟨[1, 2, 4, 8, 16, 32, 67, 133, 262, 521, 1034, 2060, 4113, 8210, 16404, 32792,
    65569, 131106, 262180, 524328, 1048624, 2097607, 4195915, 8409237, 16819226, 33605660,
    67502374, 134808105, 269223980, 537989169, 1074929714, 2147483648, 4294967296, 8589934592,
    17179869184, 34359738368, 68719476736, 143881404416, 285615325184, 562640715776,
    1118838980608, 2220498092032, 4423816314880, 8832600244224, 17630840750080, 35227321761792,
    70420283785216, 140808355315712, 281547991154688, 563027262832640, 1125985806188544,
    2251902892900352, 4504576732430336, 9010658850897920, 18058698949656576, 36119012807016448,
    72167605330247680, 144960244366180352, 289498201105367040, 578154094699479040,
    1155322943228608512, 2308393983564316672], by decide +kernel⟩

/-- The up masks of the points of `w002`. -/
def w002Ups : List ℕ := [685839041, 1164059970, 379865476, 457739784, 1670443024, 2082406432,
    6291520, 10485888, 69206272, 138412544, 20972544, 301991936, 545263616, 1090527232, 41959424,
    50364416, 671154176, 1140981760, 335806464, 403177472, 1611661312, 2097152, 4194304, 8388608,
    16777216, 33554432, 67108864, 134217728, 268435456, 536870912, 1073741824,
    1472828125707501568, 2499799750866370560, 815754898149736448, 982988701179052032,
    3587249078955671552, 4471933761210023936, 13510936321064960, 22518273014759424,
    148619337459040256, 297238674918080512, 45038195296960512, 648522744387862528,
    1170944699209351168, 2341889398418702336, 90107176919498752, 108156759801069568,
    1441292618246914048, 2450239672266260480, 721138890332700672, 865817028361977856,
    3461016313634226176, 4503599627370496, 9007199254740992, 18014398509481984, 36028797018963968,
    72057594037927936, 144115188075855872, 288230376151711744, 576460752303423488,
    1152921504606846976, 2305843009213693952]

/-- A dismantling of `w002` onto its core. -/
def w002Steps : List (ℕ × ℕ) := []

theorem w002_ups : w002.upsOK w002Ups = true := by decide +kernel

theorem w002_dismantle : w002.checkDismantle w002Ups (2 ^ w002.n - 1) w002Steps
    4611686018427387903 = true := by
  decide +kernel

/-- A monotone self-map of `w002` without fixed points. -/
def w002Free : List ℕ := [31, 31, 31, 31, 31, 31, 31, 31, 31, 31, 31, 31, 31, 31, 31, 31, 31, 31,
    31, 31, 31, 31, 31, 31, 31, 31, 31, 31, 31, 31, 31, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]

/-- An automorphism of `w002`. -/
def w002Moving : List ℕ := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19,
    20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 34, 33, 36, 35, 37, 40, 41, 38, 39, 42,
    47, 48, 50, 49, 43, 44, 46, 45, 51, 53, 52, 58, 57, 59, 55, 54, 56, 60, 61]

/-- An automorphism of `w002`. -/
def w002G : List ℕ := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20,
    21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 34, 33, 36, 35, 37, 40, 41, 38, 39, 42, 47,
    48, 50, 49, 43, 44, 46, 45, 51, 53, 52, 58, 57, 59, 55, 54, 56, 60, 61]

/-- An automorphism of `w002`. -/
def w002K : List ℕ := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20,
    21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 33, 32, 35, 34, 36, 38, 37, 39, 43, 45, 44, 40,
    42, 41, 46, 47, 49, 48, 51, 50, 52, 54, 53, 56, 55, 57, 60, 61, 58, 59]

/-- An automorphism of `w002`. -/
def w002FreeAut : List ℕ := [31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47,
    48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11,
    12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30]

theorem w002_hspace : ¬AdmitsHSpaceStructure w002.Space :=
  Code.not_admitsHSpaceStructure_of_check w002_ups w002_dismantle (by decide +kernel)
    (by decide +kernel)

theorem w002_fpp : ¬FixedPointProperty w002.Space :=
  Code.not_fpp_of_not_orderFixedPointProperty
    (Code.not_orderFixedPointProperty_of_lists (g := w002Free) (by decide +kernel)
      (by decide +kernel) (by decide +kernel))

theorem w002_rigid : ¬RigidSpace w002.Space :=
  Code.not_rigidSpace_of_not_orderRigid
    (Code.not_orderRigid_of_lists (g := w002Moving) (by decide +kernel) (by decide +kernel)
      (by decide +kernel) (by decide +kernel))

theorem w002_abel : ¬AbelianHomeomorphismGroup w002.Space :=
  Code.not_abelian_of_not_orderAutomorphismsCommute
    (Code.not_orderAutomorphismsCommute_of_lists (g := w002G) (k := w002K)
      (by decide +kernel) (by decide +kernel) (by decide +kernel)
      (by decide +kernel) (by decide +kernel) (by decide +kernel)
      (by decide +kernel))

theorem w002_hfpp : ¬HomeomorphismFixedPointProperty w002.Space :=
  Code.not_hfpp_of_not_orderAutomorphismFixedPointProperty
    (Code.not_orderAutomorphismFixedPointProperty_of_lists (g := w002FreeAut)
      (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel))

/-- The witness `z3-expanded-derangement-torsion-1` realises the row `1024`. -/
theorem w002_realises : w002.RealisesWord 1024 :=
  w002.realisesWord_of 1024 (by decide +kernel)
    (Code.iff_bit_of_false w002_rigid rfl)
    (Code.iff_bit_of_false w002_abel rfl)
    (Code.iff_bit_of_false w002_fpp rfl)
    (Code.iff_bit_of_false w002_hfpp rfl)
    (Code.iff_bit_of_false w002_hspace rfl)
    (by decide +kernel)

/-- The words of the rows realised in batch 02. -/
def batch02Words : List ℕ := [1024]

theorem batch02_realised : AllRealised batch02Words :=
  .cons w002_realises.mem <|
    .nil

end TopologyByExample.FinitePoset.Witnesses

end

end _Consolidated_005

-- Source: TopologyByExample.Slices.FiniteT0.Witnesses.Batch03
section _Consolidated_006

/-!
# Finite T₀ witnesses, batch 03

The witnesses `w003` of the projected finite T₀ rows, each a poset code with all 23 projected values
proved by kernel computation.

GENERATED by `tools/gen_finite_t0_witnesses.py`. Do not edit by hand: change the generator
and regenerate. The Python tests fail if this file is out of date.

The generator was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Witnesses

open MapSearch

/-- The witness `doubled-rigid-projective-plane`, with 98 points. -/
def w003 : Code := ⟨[1, 2, 7, 8, 25, 42, 127, 128, 256, 896, 1024, 3200, 5376, 16256, 16384,
    49153, 65536, 212992, 327682, 1032199, 1048576, 2097152, 7340032, 8388608, 16777216, 58720256,
    67108864, 209715200, 336592896, 555745280, 2146435072, 2147483648, 4294967296, 15032385536,
    17179869184, 53687091200, 73015492608, 154620919808, 547615670272, 551911686144,
    1103806595200, 2199040033024, 8261428315008, 8796160147456, 17609365913608, 62176303824921,
    70368744244224, 221075188436096, 371790105089322, 562949953421312, 1125899906842624,
    3940649673949184, 4503599627370496, 14073748835532800, 23643898043695104, 71494644084506624,
    72057594037927936, 144115188075855872, 504403158265495552, 576460752303423488,
    1801439850948198400, 3026418949592973312, 9151314442816847872, 9223372036854775808,
    27670679060517748736, 36893488147419103232, 119903836479112085504, 184468566637002358784,
    581076378971524825088, 590295810358705651712, 1180591620717411303424, 4132070672510939561984,
    4722366482869645213696, 9444732965739290427392, 33056565380087516495872,
    37778931862957161709568, 118059162071741130342400, 189484955125144514199552,
    312856779490113995407360, 1208335523804270469054464, 1208925819614629174706176,
    2417851639229258349412352, 8462480737302404222943232, 9671406556917033397649408,
    30223145490365729367654400, 41104068162707750645661696, 87043839603874017990148096,
    308280216072402950489636864, 310698658007442567544700928, 621387871353976989836902400,
    1237949484162461202265407488, 4650770685127261680876650496, 4951797945296756093612982272,
    9913191720844462832218013696, 35002147342148620095798116352, 39614081294602117696494501888,
    124454267032708016493876477952, 209299222342538513457258430464], by decide +kernel⟩

/-- The up masks of the points of `w003`. -/
def w003Ups : List ℕ := [35184372645973, 281474977497190, 524356, 334251534844024, 35184372088912,
    281474976710752, 64, 146235046505088, 288072046490368, 4398046519808, 492581209259008,
    140737488365568, 281474976722944, 8192, 184717954170880, 35184372645888, 492581210226688,
    140737489010688, 281474977497088, 524288, 141082433159168, 281888910475264, 275955843072,
    40133424316416, 288073707421696, 4399153807360, 184719496970240, 35185580048384,
    140738830532608, 281476587323392, 1073741824, 40452149477376, 146591528779776, 4681514352640,
    334715391311872, 35493609734144, 141081085739008, 281887293571072, 274877906944,
    40132174413824, 146235046494208, 288072046477312, 4398046511104, 184717953466368,
    334251534843904, 35184372088832, 492581209243648, 140737488355328, 281474976710656,
    19807040942208584397489176576, 158456325471307953851366113280, 295186185776185475072,
    188166885971445355779077439488, 19807040628611120394659692544, 158456325028582718382616346624,
    36028797018963968, 82323012618602683774015635456, 162170145153734690603653922816,
    2475880083470676944377348096, 277298568808572092861955178496, 79228162520028945116578185216,
    158456325035446204214728982528, 4611686018427387904, 103986963696576940676281794560,
    19807040942160733651448365056, 277298569353327503788690374656, 79228162883199219067734982656,
    158456325471250532956117139456, 295147905179352825856, 79422349175518989198259388416,
    158689349022034257112746426368, 155349329003721283772350464, 22593109349564137594045857792,
    162171080174948424201537585152, 2476503430946499342966456320, 103987832215404791106245754880,
    19807720649339617627296759808, 79228918092901596736778141696, 158457231722893386158968930304,
    604462909807314587353088, 22772535664080769763940237312, 82523694298533816723792986112,
    2635458286759891600859463680, 188428013948414561686403416064, 19981125946590590999543676928,
    79421590645402678261496938496, 158688438785894683988631486464, 154742504910672534362390528,
    22592405716958190016909017088, 82323012612477788280791760896, 162170145146384816011785273344,
    2475880078570760549798248448, 103986963299971943091526434816, 188166885971377801784666882048,
    19807040628566084398385987584, 277298568799925181577403826176, 79228162514264337593543950336,
    158456325028528675187087900672]

/-- A dismantling of `w003` onto its core. -/
def w003Steps : List (ℕ × ℕ) := []

theorem w003_ups : w003.upsOK w003Ups = true := by decide +kernel

theorem w003_dismantle : w003.checkDismantle w003Ups (2 ^ w003.n - 1) w003Steps
    316912650057057350374175801343 = true := by
  decide +kernel

/-- A monotone self-map of `w003` without fixed points. -/
def w003Free : List ℕ := [49, 49, 49, 49, 49, 49, 49, 49, 49, 49, 49, 49, 49, 49, 49, 49, 49, 49,
    49, 49, 49, 49, 49, 49, 49, 49, 49, 49, 49, 49, 49, 49, 49, 49, 49, 49, 49, 49, 49, 49, 49,
    49, 49, 49, 49, 49, 49, 49, 49, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]

/-- The search problem `w003Aut`. -/
def w003Aut : Problem where
  n := 98
  downs := ofLimbs [703035394363308245549608415399892463903577924480720217047041,
      156927543384667019095894735580350116727587414786787950723072,
      49824495024631778562946578546762845659462432311979037163520,
      6277101735386680763835789423217569936416638486663227506688,
      1569275433846670190958947355806249394163087692078155563008,
      514918501730938656408404601123471026351588048393455271936,
      98079714615416886934934209737926854909781419630125907968,
      24519928653854221733733552434462976557832948872734834688,
      7662524472381838880685117653681908874805314780030566400,
      1532495540865888858358347027155069361315273853550723072,
      670466799128826375531776824378864730743005680542679040,
      95780971304118053647396689197045439703623023783313408,
      23945242826029513411849172299289694124802973817110528,
      7506272409331517387894125300845586984211837182017536,
      2991693851616358273562942852572675534825460431060992,
      374144419156711147060143317175958748842277436653568,
      93536104789177786765035829294100367675011616473088,
      24845884646548526099432906727726819783165291266048,
      11646497277697022343797604260746165285692704292864,
      1467210628271867941188387208328083189310188158976,
      686332612592427404141670765380587776063249055744,
      91433055314017093255164723539030642433009385472,
      22835963104895313028437458445942455446796264448,
      7540799198006328320962117575711238863109431296,
      1427247692705959881058285969451746936196431872,
      356811923176489970264571492363358946514173952,
      117078912292285771493062520931623800231952384, 22300745198530623141535718272718180494344192,
      9756576024357147624421876744292454251888640, 2177807148294006166165597487565515576573952,
      691453769583346957757577202302074560184320, 130671087353631939801681656868056992841728,
      35389366159777600200190959172938253729792, 10718967250165581086683099561060045225984,
      1361129467683753853853498429729220329472, 340282366920938463463374607432707735552,
      148873535527910577765226390751532810240, 33230699894622896822595176507042168832,
      5503834670046917286242326108983820288, 1329227995784915872903807060284536832,
      581537248155900694395415588873175040,
      803469022129495137770981175978002764631792210153804648284160,
      351517697181654122774804231065282095358513290627593590048768,
      383123885216472214594799415283878289467976817670373312,
      1216188628847869180199778084988775580990035243291150097844232,
      200867255625909889231923048632202184752085694831849193341889,
      48638774490372449117962000028311339642061824114819200,
      910989786518614899374919882941604133247095061509230871707680, 10]
  ups := ofLimbs [401734511064747658088471566470357516750969858276318339694677,
      502168138830934467727396884672768903307032727877411401662468,
      25108406941546723403792301419990494494676416294514541461504,
      320132188504720718966939649284553990358091391951703457660928,
      23539131507700052864405477985003397675685996759055580790784,
      1176956575385002643261745812719649611050326922453695070208,
      4217427728462926138202171018717805615823680736783652356096,
      367798929807813326006044824891600138335395991565739130880,
      18389946490390666300310548919569136891466515625850028032,
      504137395600947128289853629786501463006990154558387039244288,
      25206869780047356414492681570574019728738465408182604791936,
      37672092728479192270325828812199470533873826018112185565184,
      65910118962145146699084261474648332518299488149930330030081,
      3138580799246872918809659523071683202608587727933909499904,
      1496577676626844588240574506648596647232254290952192,
      12769923170237708160309751558523620072612145146185646080,
      1822363929607550819543193062132006320409379532672335872,
      48007405783045499057154639385102575602914356105314304,
      5846006549323611672814739349782268126212875354112,
      194379717765010088121090082751433968153911627874304,
      365375409332725729550921208254587113465731612672,
      1735533194330447215366875738853612504791012868096,
      159851741583067506678528028578379484071886585856,
      5708990770823839524233143877806987744785727488,
      200867256093663202810139986086873501826538812360272677699584,
      14908116621548718992957647229672176310702326333807563636736,
      784637716923602704421856045378966215641888259652242636800,
      25477738368790965612082622293404426230836683818682810368,
      47890485746837193917453492959872044795384511080693760,
      95780971311087036521937508929682046028569593983795200,
      348449143727040986624274529874737077682176,
      93536106270086647604960022287997931309136416342016,
      23384026306184804105959265631998657110208078151680,
      5444517870735015415423217090970915962880, 182956363039564816427380353756385414191337439232,
      1628005101565406709163163476719873045747990528,
      11153179928792409313091431979140082500108288, 5575377708464048813269627716471130494599168,
      2787609100552277311682439629770166640836608, 25038667756600460297889013594500852875264,
      181107314425694787683143711981091422208, 85818282477863631044352043331903422464,
      42597603427419725864464191884988940288, 379037670673042416882726232033075200,
      170047722117015604834373754782230528, 6814889626826961262446276432101888,
      81129638414606681695789005146496, 20282409603651670423947251286240, 8]
  edges := [(0, 2), (1, 2), (0, 4), (3, 4), (1, 5), (3, 5), (2, 6), (4, 6), (5, 6), (7, 9), (8,
      9), (7, 11), (10, 11), (8, 12), (10, 12), (9, 13), (11, 13), (12, 13), (0, 15), (14, 15),
      (14, 17), (16, 17), (1, 18), (16, 18), (2, 19), (15, 19), (17, 19), (18, 19), (20, 22), (21,
      22), (23, 25), (24, 25), (23, 27), (26, 27), (20, 28), (26, 28), (21, 29), (24, 29), (22,
      30), (25, 30), (27, 30), (28, 30), (29, 30), (31, 33), (32, 33), (31, 35), (34, 35), (20,
      36), (32, 36), (21, 37), (34, 37), (22, 38), (33, 38), (35, 38), (36, 38), (37, 38), (23,
      39), (31, 39), (7, 40), (32, 40), (8, 41), (24, 41), (9, 42), (25, 42), (33, 42), (39, 42),
      (40, 42), (41, 42), (14, 43), (26, 43), (3, 44), (34, 44), (4, 45), (15, 45), (27, 45), (35,
      45), (39, 45), (43, 45), (44, 45), (10, 46), (16, 46), (11, 47), (17, 47), (28, 47), (36,
      47), (40, 47), (43, 47), (46, 47), (5, 48), (12, 48), (18, 48), (29, 48), (37, 48), (41,
      48), (44, 48), (46, 48), (49, 51), (50, 51), (49, 53), (52, 53), (50, 54), (52, 54), (51,
      55), (53, 55), (54, 55), (56, 58), (57, 58), (56, 60), (59, 60), (57, 61), (59, 61), (58,
      62), (60, 62), (61, 62), (49, 64), (63, 64), (63, 66), (65, 66), (50, 67), (65, 67), (51,
      68), (64, 68), (66, 68), (67, 68), (69, 71), (70, 71), (72, 74), (73, 74), (72, 76), (75,
      76), (69, 77), (75, 77), (70, 78), (73, 78), (71, 79), (74, 79), (76, 79), (77, 79), (78,
      79), (80, 82), (81, 82), (80, 84), (83, 84), (69, 85), (81, 85), (70, 86), (83, 86), (71,
      87), (82, 87), (84, 87), (85, 87), (86, 87), (72, 88), (80, 88), (56, 89), (81, 89), (57,
      90), (73, 90), (58, 91), (74, 91), (82, 91), (88, 91), (89, 91), (90, 91), (63, 92), (75,
      92), (52, 93), (83, 93), (53, 94), (64, 94), (76, 94), (84, 94), (88, 94), (92, 94), (93,
      94), (59, 95), (65, 95), (60, 96), (66, 96), (77, 96), (85, 96), (89, 96), (92, 96), (95,
      96), (54, 97), (61, 97), (67, 97), (78, 97), (86, 97), (90, 97), (93, 97), (95, 97)]
  strict := true
  accepted := [[0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22,
      23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45,
      46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68,
      69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91,
      92, 93, 94, 95, 96, 97], [49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64,
      65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87,
      88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14,
      15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37,
      38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48]]
  fuel := 64

theorem w003_autMatches : w003Aut.Matches w003 = true := by decide +kernel

/-- The search tree for the automorphisms of `w003`. -/
def w003AutTokens : List ℕ := [2, 0, 0, 1, 0, 1, 1]

theorem w003_autRun : w003Aut.run w003Aut.degreeState w003AutTokens = true :=
  by decide +kernel

/-- An automorphism of `w003`. -/
def w003Moving : List ℕ := [49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65,
    66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88,
    89, 90, 91, 92, 93, 94, 95, 96, 97, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16,
    17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39,
    40, 41, 42, 43, 44, 45, 46, 47, 48]

/-- An automorphism of `w003`. -/
def w003FreeAut : List ℕ := [49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65,
    66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88,
    89, 90, 91, 92, 93, 94, 95, 96, 97, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16,
    17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39,
    40, 41, 42, 43, 44, 45, 46, 47, 48]

theorem w003_hspace : ¬AdmitsHSpaceStructure w003.Space :=
  Code.not_admitsHSpaceStructure_of_check w003_ups w003_dismantle (by decide +kernel)
    (by decide +kernel)

theorem w003_fpp : ¬FixedPointProperty w003.Space :=
  Code.not_fpp_of_not_orderFixedPointProperty
    (Code.not_orderFixedPointProperty_of_lists (g := w003Free) (by decide +kernel)
      (by decide +kernel) (by decide +kernel))

theorem w003_rigid : ¬RigidSpace w003.Space :=
  Code.not_rigidSpace_of_not_orderRigid
    (Code.not_orderRigid_of_lists (g := w003Moving) (by decide +kernel) (by decide +kernel)
      (by decide +kernel) (by decide +kernel))

theorem w003_abel : AbelianHomeomorphismGroup w003.Space :=
  Code.abelian_of_orderAutomorphismsCommute
    (MapSearch.Code.orderAutomorphismsCommute_of_run w003_autMatches w003_autRun
      rfl (by decide +kernel))

theorem w003_hfpp : ¬HomeomorphismFixedPointProperty w003.Space :=
  Code.not_hfpp_of_not_orderAutomorphismFixedPointProperty
    (Code.not_orderAutomorphismFixedPointProperty_of_lists (g := w003FreeAut)
      (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel))

/-- The witness `doubled-rigid-projective-plane` realises the row `1152`. -/
theorem w003_realises : w003.RealisesWord 1152 :=
  w003.realisesWord_of 1152 (by decide +kernel)
    (Code.iff_bit_of_false w003_rigid rfl)
    (Code.iff_bit_of_true w003_abel rfl)
    (Code.iff_bit_of_false w003_fpp rfl)
    (Code.iff_bit_of_false w003_hfpp rfl)
    (Code.iff_bit_of_false w003_hspace rfl)
    (by decide +kernel)

/-- The words of the rows realised in batch 03. -/
def batch03Words : List ℕ := [1152]

theorem batch03_realised : AllRealised batch03Words :=
  .cons w003_realises.mem <|
    .nil

end TopologyByExample.FinitePoset.Witnesses

end

end _Consolidated_006

-- Source: TopologyByExample.Slices.FiniteT0.Witnesses.Batch04
section _Consolidated_007

/-!
# Finite T₀ witnesses, batch 04

The witnesses `w004` of the projected finite T₀ rows, each a poset code with all 23 projected values
proved by kernel computation.

GENERATED by `tools/gen_finite_t0_witnesses.py`. Do not edit by hand: change the generator
and regenerate. The Python tests fail if this file is out of date.

The generator was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Witnesses

/-- The witness `search-9.json#204`, with 9 points. -/
def w004 : Code := ⟨[1, 2, 4, 8, 19, 35, 67, 140, 268], by decide +kernel⟩

/-- The up masks of the points of `w004`. -/
def w004Ups : List ℕ := [113, 114, 388, 392, 16, 32, 64, 128, 256]

/-- A dismantling of `w004` onto its core. -/
def w004Steps : List (ℕ × ℕ) := []

theorem w004_ups : w004.upsOK w004Ups = true := by decide +kernel

theorem w004_dismantle : w004.checkDismantle w004Ups (2 ^ w004.n - 1) w004Steps
    511 = true := by
  decide +kernel

/-- A monotone self-map of `w004` without fixed points. -/
def w004Free : List ℕ := [1, 0, 0, 0, 5, 4, 4, 0, 0]

/-- An automorphism of `w004`. -/
def w004Moving : List ℕ := [0, 1, 2, 3, 4, 6, 5, 7, 8]

/-- An automorphism of `w004`. -/
def w004G : List ℕ := [0, 1, 2, 3, 4, 6, 5, 7, 8]

/-- An automorphism of `w004`. -/
def w004K : List ℕ := [0, 1, 2, 3, 5, 4, 6, 7, 8]

/-- An automorphism of `w004`. -/
def w004FreeAut : List ℕ := [1, 0, 3, 2, 5, 6, 4, 8, 7]

theorem w004_hspace : ¬AdmitsHSpaceStructure w004.Space :=
  Code.not_admitsHSpaceStructure_of_check w004_ups w004_dismantle (by decide +kernel)
    (by decide +kernel)

theorem w004_fpp : ¬FixedPointProperty w004.Space :=
  Code.not_fpp_of_not_orderFixedPointProperty
    (Code.not_orderFixedPointProperty_of_lists (g := w004Free) (by decide +kernel)
      (by decide +kernel) (by decide +kernel))

theorem w004_rigid : ¬RigidSpace w004.Space :=
  Code.not_rigidSpace_of_not_orderRigid
    (Code.not_orderRigid_of_lists (g := w004Moving) (by decide +kernel) (by decide +kernel)
      (by decide +kernel) (by decide +kernel))

theorem w004_abel : ¬AbelianHomeomorphismGroup w004.Space :=
  Code.not_abelian_of_not_orderAutomorphismsCommute
    (Code.not_orderAutomorphismsCommute_of_lists (g := w004G) (k := w004K)
      (by decide +kernel) (by decide +kernel) (by decide +kernel)
      (by decide +kernel) (by decide +kernel) (by decide +kernel)
      (by decide +kernel))

theorem w004_hfpp : ¬HomeomorphismFixedPointProperty w004.Space :=
  Code.not_hfpp_of_not_orderAutomorphismFixedPointProperty
    (Code.not_orderAutomorphismFixedPointProperty_of_lists (g := w004FreeAut)
      (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel))

/-- The witness `search-9.json#204` realises the row `4096`. -/
theorem w004_realises : w004.RealisesWord 4096 :=
  w004.realisesWord_of 4096 (by decide +kernel)
    (Code.iff_bit_of_false w004_rigid rfl)
    (Code.iff_bit_of_false w004_abel rfl)
    (Code.iff_bit_of_false w004_fpp rfl)
    (Code.iff_bit_of_false w004_hfpp rfl)
    (Code.iff_bit_of_false w004_hspace rfl)
    (by decide +kernel)

/-- The words of the rows realised in batch 04. -/
def batch04Words : List ℕ := [4096]

theorem batch04_realised : AllRealised batch04Words :=
  .cons w004_realises.mem <|
    .nil

end TopologyByExample.FinitePoset.Witnesses

end

end _Consolidated_007

-- Source: TopologyByExample.Slices.FiniteT0.Witnesses.Batch05
section _Consolidated_008

/-!
# Finite T₀ witnesses, batch 05

The witnesses `w005` of the projected finite T₀ rows, each a poset code with all 23 projected values
proved by kernel computation.

GENERATED by `tools/gen_finite_t0_witnesses.py`. Do not edit by hand: change the generator
and regenerate. The Python tests fail if this file is out of date.

The generator was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Witnesses

open MapSearch

/-- The witness `doubled-decorated-suspension-plus-point`, with 110 points. -/
def w005 : Code := ⟨[1, 3, 4, 12, 28, 37, 69, 229, 261, 805, 1349, 4077, 4101, 8197, 28677, 32773,
    102405, 172037, 520197, 524293, 1572901, 2097157, 6815749, 10485829, 33030373, 33554437,
    67108869, 234881029, 268435461, 536870917, 1879048197, 2147483653, 6710886405, 10770972677,
    17783848965, 68685922309, 68719476741, 137438953477, 481036337157, 549755813893,
    1717986918405, 2336495763461, 4947869433861, 17523701448709, 17661173956613, 35321811046405,
    70369281056773, 264365706080261, 281477124718597, 563499709235461, 1989641722397477,
    2251799815815173, 7074406029955077, 11897283362858309, 18014398509481987, 36028797018963968,
    108086391056891904, 144115188075855872, 432345564227567616, 1008806316530991104,
    1333065489701666816, 2485986994308513792, 8250594517342748672, 9403516021949595648,
    29003181600265994240, 48602847178582392832, 146889405446316097536, 147754096574771232768,
    295328049164447645696, 1033197812112829710336, 1180771764702506123264, 3689528958727005143040,
    6198286152751504162816, 18742072122873999261696, 18889646075463675674624,
    56669730859925444231168, 75558043869899418238976, 245563237253206645932032,
    377791804616565925609472, 1190044604277667936600064, 1208925999758614269526016,
    2417851819373243444232192, 8462480917446389317763072, 9671406737061018492469248,
    19342813293978051890118656, 67699846078563218878365696, 77371252635480252276015104,
    241785164103069820036055040, 388065188276439950175502336, 640730684575897447689093120,
    2474671152931289905718362112, 2475880078750904534893068288, 4951760157321665084691316736,
    17331160550175467833682558976, 19807040628746228383480807424, 61897001964449157730051031040,
    84181131597405617307409973248, 178265783508914132828918120448, 631357882516461386587871117312,
    636310851599422522316642320384, 1272602360533125019171070935040,
    2535320543564900686224649355264, 9524778363140812066420475035648,
    10141282191967936623704482512896, 20302216644289640024367586869248,
    71684397756720554100179637108736, 81129638491345317186405834686464,
    254882338882986197923444121665536, 428644807357519055704450360410112,
    649037107316853561652703098044416], by decide +kernel⟩

/-- The up masks of the points of `w005`. -/
def w005Ups : List ℕ := [36028797018963939, 18014398509481986, 18014398509481980, 2072, 16,
    1125899924671136, 9007199279910080, 16779392, 10696049115008768, 1125899906845184,
    9007199254744064, 2048, 4679521488162816, 9218305487691776, 140737488633856,
    15762598696288256, 4503599627698176, 9007199255134208, 262144, 5910974533468160,
    1125899924668416, 15762598727254016, 4503599648342016, 9007199279906816, 16777216,
    4514637861093376, 9020445135208448, 8830586978304, 1284269578125312, 9218358637494272,
    140772921835520, 5911023903047680, 1125938561548288, 4503642577043456, 9007250794348544,
    34359738368, 1294468783276032, 4690928920952832, 149808459284480, 10710892521979904,
    1135795511492608, 4514594743648256, 9020393394274304, 8796093022208, 1284229581242368,
    4679521487814656, 9218305487273984, 140737488355328, 5910974510923776, 10696049115004928,
    1125899906842624, 15762598695796736, 4503599627370496, 9007199254740992, 18014398509481984,
    1298074214633705862297510532349952, 649037107316853525623906079080448,
    649037107316853309451123965296640, 74651667423293341696, 576460752303423488,
    40564819849643180846057833627648, 324518554565238689487597799997440, 604541308469627852947456,
    385365782469520088635550596071424, 40564819207395574568263050330112,
    324518553658537407247598277885952, 73786976294838206464, 168597529842898296369184021413888,
    332124457274848646356283233927168, 5070602410947946382084808900608,
    567907468919955646181284205559808, 162259276841019279598752123322368,
    324518553672593826231764956217344, 9444732965739290427392, 212965301650589574505025115258880,
    40564819849545182518166251634688, 567907470035614727759237887295488,
    162259277584792000650721244479488, 324518554565121091494127901605888,
    604462909807314587353088, 162656971111462889878035227475968,
    324995786797126158566904681201664, 318155425799621189165773750272,
    46270687947907353792605916758016, 332126372198294372764748974391296,
    5071879026578430654395302543360, 212967080377149012185591305994240,
    40566211889847536900703764086784, 162260824254262470116921634193408,
    324520410568485654853568369262592, 1237940039285380274899124224,
    46638153040037416476549606014976, 169008525923397256650328035557376,
    5397418571284257998560181616640, 385900572566353022333754196099072,
    40921345938617530367065450348544, 162655417641784685079545730039808,
    324993922633512312808717284278272, 316912650057057350374175801344,
    46269246908330373154629666996224, 168597529830354510399061526315008,
    332124457259796103192136239808512, 5070602400912917605986812821504,
    212965300838342539451446138503168, 385365782469381738054997774434304,
    40564819207303340847894502572032, 567907468902246771870523036008448,
    162259276829213363391578010288128, 324518553658426726783156020576256,
    649037107316853453566312041152512]

/-- A dismantling of `w005` onto its core. -/
def w005Steps : List (ℕ × ℕ) := [(1, 0), (3, 2), (4, 2), (54, 0), (56, 55), (58, 57), (59, 57),
    (109, 55)]

theorem w005_ups : w005.upsOK w005Ups = true := by decide +kernel

theorem w005_dismantle : w005.checkDismantle w005Ups (2 ^ w005.n - 1) w005Steps
    649037107316852498803191038607333 = true := by
  decide +kernel

/-- A monotone self-map of `w005` without fixed points. -/
def w005Free : List ℕ := [55, 55, 55, 55, 55, 55, 55, 55, 55, 55, 55, 55, 55, 55, 55, 55, 55, 55,
    55, 55, 55, 55, 55, 55, 55, 55, 55, 55, 55, 55, 55, 55, 55, 55, 55, 55, 55, 55, 55, 55, 55,
    55, 55, 55, 55, 55, 55, 55, 55, 55, 55, 55, 55, 55, 55, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]

/-- The search problem `w005Aut`. -/
def w005Aut : Problem where
  n := 110
  downs := ofLimbs [3894222643901120721397872246915073, 16333553612205046246241981156724878344192,
      52808164630120515599156580869631350832487202816,
      342716287947547410707091278532637582528821375470141440,
      1263266724246569503721952621420543181770237952616601544032256,
      1710060659707881462619052624052224, 5451164010713939994778512754209697281024,
      39969904378641417489363737056546075233149255680,
      149665075170871113338648345294310999526983419016773632,
      797199582871812786451437048482509589496357888503831708303360,
      649043297017049880467686536773632, 2722265425738580876241532522574558789669,
      14272570844992868989598775585886609678684651520,
      47890492788297490353497749889877045552840462760411136,
      351517704664542505909027148902495740180359185472150768189440,
      7846377169233350954794737103528142723183769161881937248256,
      2381976574784822245384769259505894031360, 8920298086058389235538866673578382102817149952,
      24787067776101096367275314494598083538811077355634688,
      100433627773494400408027145362341164154692631312513768620032,
      7662477704329444291791897395028381034415190775984816128,
      680564733848066627123176116238032502784, 3032944903149620998445349531565593269542846469,
      23852026424730307407435912295256168248061143681073152,
      50412973318177422672343325277356621083700547188315450769408,
      1205246450552275334678728544256628761450239452630079166742528,
      409580888233980919840625544828003432726299094397852410167745,
      2522170523636289897031845880685929947727921152,
      9403498548565910525058760501445387740206230755349504,
      25108406941546727236732882417322517476967336579758479638528,
      40564819207303340847894502572032, 170141183460469231731687303715884204032,
      1248841731117714895926000223268308656651763712,
      3226995615226633643393736110637554240465788756557824,
      12799402757311903745008914370759390952959105765667476865024,
      31889335411991395881401440010240, 169351954337971937932150668273842694304,
      357029703891319370881188052111130253357744128,
      1496806036257677541821542594456586740331734554902528,
      8238935480123278797668592109683058185021935685300152958976,
      251084069415467230553431576948430803350848497867989496889344,
      63804444695986632122994110990051721216, 289909900257377426426504002153558413152518144,
      1473203864170851068574713134736982517053090753937408,
      3138551101533602354862361624193407651582460625795493658624,
      245199286538542217337335533217603859871263384812107333632,
      21267648130629060252121756948345397248, 89202981001814366907535978231813359322267808,
      469142025801000551572783447918486823245867537924096,
      3137018372380834123892489945546009279693037361080924372992,
      239452428260295134118494258293436450866671718343114752,
      251084069415467230553450186120247838894446009418073258332160,
      69689828745611021413335636306265619398918144,
      210459090271248108620418319022748339512665083904000,
      787714680626702895404881602772824491463052430400634748928,
      25108790299272201500502214193449628836843734626756961763328,
      245199286538542217347322978340958209532357175580355987456,
      22322523270023902478405485743579960747032592,
      93536104877651409856354171187424716078627703252128,
      518199775058243554413849009281029752683419450038053502976, 633825300114114806301467869184]
  ups := ofLimbs [23384026197294449287407386590874378608540104261603,
      2820260257040737985203338212325973513207808,
      25445702616380518210966224105761957432959026964987904,
      25111663494571063069167179564857106159062675201620378124289,
      803469022129495137783911776113581605147857052149834481401856,
      11417981541651573271110188876317360062820515842,
      6220150968943106838887358958350689997762853672583168,
      196159429619045146285889507123103257273609828112720199680,
      478904856520590268237001193092875368494799140813799424,
      401734511064747568885501156909257394185048710919783538757632,
      7317432046176456332941106061564161388707840,
      20461022963466524885364203273632916292895165644800,
      12259964361181055491809813362601341458104301110532505600,
      15754293612529597759057925930828170643429025348108981108736,
      200867255532373784442745271942510502823312448363798902865924,
      1552586652341276845133937336654508335136, 178450878860678549009462911629376887755112448,
      1496629057543782002796291366996380046841061423710208,
      12554275306501839616211814393932235338697088336025394085888,
      502168138830934461106863153856613351973814663225256351629312,
      5538071377457881305917949069144097945, 13259442709441288167313854953186280270462976,
      5860279026250671271625322190559628165783069130752,
      11972621413014756705924586149621249065045193964650496,
      251084069415467230553431576928308068669451527665437437329408,
      10627982632313475302148359673872388, 7145929705339707732730866756067132571648,
      1427247692705959881058285969449505581743210496,
      5986310706507378352962293074805911389411764191887360,
      25108406941546723055343157692830675335815978694889535700992,
      1461501637330901741823927820919398430715357954048,
      766247770432944259037990053105923450417876203913412608,
      713623846352979940529142984724818761569271808,
      1177109226308018581367211095889664852991209514737088856064,
      188313052061600422915073682696863899990140511829453267271680,
      44601490397162658331089694897416785685905408, 85070591730234615866131882234093862912,
      401513831725060288971887909596874309237276280098998190080,
      22448665149402668823608603982282274123269012614807552,
      18831305206160042291507534423122484452049375455566385643968,
      10141204801825835211973894078464, 45671926889690745900859385882055069874709512192,
      191561943500265915236018304055217895367111945171763200,
      748288838313422294120286943835747592100034641920000,
      812884674732575158916734730468049771996717919936127696896000,
      333610143763263588050690375965475201, 365176808123084277249390066345000442919034880,
      245534326740149955075548073182416635456188716154880,
      196161299952929557425603720191825490125692666883000500224,
      1569275433846670190958947356118831067471375633433946488832,
      47757468712998314471986796559335424, 5795434061622233205860598782822442151936,
      46073339580164267410412793951291849586746851328,
      383685101845207281310176971763340496518473218508455936,
      57278553335403461970001578486769956349165448334391608606720,
      168597529830354510399061526315008, 5316911983139663491615228241121646592,
      423714158772081839689178647180319049002254336,
      654752733524244507355250805056894828834654798217216,
      392318858461667547739736838950479302122124667107648995328, 633825300114114700748351602688]
  edges := [(0, 1), (2, 3), (3, 4), (0, 5), (2, 5), (0, 6), (2, 6), (5, 7), (6, 7), (0, 8), (2,
      8), (5, 9), (8, 9), (6, 10), (8, 10), (3, 11), (7, 11), (9, 11), (10, 11), (0, 12), (2, 12),
      (0, 13), (2, 13), (12, 14), (13, 14), (0, 15), (2, 15), (12, 16), (15, 16), (13, 17), (15,
      17), (14, 18), (16, 18), (17, 18), (0, 19), (2, 19), (5, 20), (19, 20), (0, 21), (2, 21),
      (19, 22), (21, 22), (6, 23), (21, 23), (7, 24), (20, 24), (22, 24), (23, 24), (0, 25), (2,
      25), (0, 26), (2, 26), (25, 27), (26, 27), (0, 28), (2, 28), (0, 29), (2, 29), (28, 30),
      (29, 30), (0, 31), (2, 31), (28, 32), (31, 32), (25, 33), (31, 33), (26, 34), (29, 34), (27,
      35), (30, 35), (32, 35), (33, 35), (34, 35), (0, 36), (2, 36), (0, 37), (2, 37), (36, 38),
      (37, 38), (0, 39), (2, 39), (36, 40), (39, 40), (25, 41), (37, 41), (26, 42), (39, 42), (27,
      43), (38, 43), (40, 43), (41, 43), (42, 43), (28, 44), (36, 44), (12, 45), (37, 45), (13,
      46), (29, 46), (14, 47), (30, 47), (38, 47), (44, 47), (45, 47), (46, 47), (19, 48), (31,
      48), (8, 49), (39, 49), (9, 50), (20, 50), (32, 50), (40, 50), (44, 50), (48, 50), (49, 50),
      (15, 51), (21, 51), (16, 52), (22, 52), (33, 52), (41, 52), (45, 52), (48, 52), (51, 52),
      (10, 53), (17, 53), (23, 53), (34, 53), (42, 53), (46, 53), (49, 53), (51, 53), (1, 54),
      (55, 56), (57, 58), (58, 59), (55, 60), (57, 60), (55, 61), (57, 61), (60, 62), (61, 62),
      (55, 63), (57, 63), (60, 64), (63, 64), (61, 65), (63, 65), (58, 66), (62, 66), (64, 66),
      (65, 66), (55, 67), (57, 67), (55, 68), (57, 68), (67, 69), (68, 69), (55, 70), (57, 70),
      (67, 71), (70, 71), (68, 72), (70, 72), (69, 73), (71, 73), (72, 73), (55, 74), (57, 74),
      (60, 75), (74, 75), (55, 76), (57, 76), (74, 77), (76, 77), (61, 78), (76, 78), (62, 79),
      (75, 79), (77, 79), (78, 79), (55, 80), (57, 80), (55, 81), (57, 81), (80, 82), (81, 82),
      (55, 83), (57, 83), (55, 84), (57, 84), (83, 85), (84, 85), (55, 86), (57, 86), (83, 87),
      (86, 87), (80, 88), (86, 88), (81, 89), (84, 89), (82, 90), (85, 90), (87, 90), (88, 90),
      (89, 90), (55, 91), (57, 91), (55, 92), (57, 92), (91, 93), (92, 93), (55, 94), (57, 94),
      (91, 95), (94, 95), (80, 96), (92, 96), (81, 97), (94, 97), (82, 98), (93, 98), (95, 98),
      (96, 98), (97, 98), (83, 99), (91, 99), (67, 100), (92, 100), (68, 101), (84, 101), (69,
      102), (85, 102), (93, 102), (99, 102), (100, 102), (101, 102), (74, 103), (86, 103), (63,
      104), (94, 104), (64, 105), (75, 105), (87, 105), (95, 105), (99, 105), (103, 105), (104,
      105), (70, 106), (76, 106), (71, 107), (77, 107), (88, 107), (96, 107), (100, 107), (103,
      107), (106, 107), (65, 108), (72, 108), (78, 108), (89, 108), (97, 108), (101, 108), (104,
      108), (106, 108), (56, 109)]
  strict := true
  accepted := [[0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22,
      23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45,
      46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68,
      69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91,
      92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109], [55, 56,
      57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79,
      80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101,
      102, 103, 104, 105, 106, 107, 108, 109, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14,
      15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37,
      38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54]]
  fuel := 64

theorem w005_autMatches : w005Aut.Matches w005 = true := by decide +kernel

/-- The search tree for the automorphisms of `w005`. -/
def w005AutTokens : List ℕ := [2, 0, 0, 1, 0, 1, 1]

theorem w005_autRun : w005Aut.run w005Aut.degreeState w005AutTokens = true :=
  by decide +kernel

/-- An automorphism of `w005`. -/
def w005Moving : List ℕ := [55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71,
    72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94,
    95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 0, 1, 2, 3, 4, 5, 6, 7,
    8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31,
    32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54]

/-- An automorphism of `w005`. -/
def w005FreeAut : List ℕ := [55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71,
    72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94,
    95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 0, 1, 2, 3, 4, 5, 6, 7,
    8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31,
    32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54]

theorem w005_hspace : ¬AdmitsHSpaceStructure w005.Space :=
  Code.not_admitsHSpaceStructure_of_check w005_ups w005_dismantle (by decide +kernel)
    (by decide +kernel)

theorem w005_fpp : ¬FixedPointProperty w005.Space :=
  Code.not_fpp_of_not_orderFixedPointProperty
    (Code.not_orderFixedPointProperty_of_lists (g := w005Free) (by decide +kernel)
      (by decide +kernel) (by decide +kernel))

theorem w005_rigid : ¬RigidSpace w005.Space :=
  Code.not_rigidSpace_of_not_orderRigid
    (Code.not_orderRigid_of_lists (g := w005Moving) (by decide +kernel) (by decide +kernel)
      (by decide +kernel) (by decide +kernel))

theorem w005_abel : AbelianHomeomorphismGroup w005.Space :=
  Code.abelian_of_orderAutomorphismsCommute
    (MapSearch.Code.orderAutomorphismsCommute_of_run w005_autMatches w005_autRun
      rfl (by decide +kernel))

theorem w005_hfpp : ¬HomeomorphismFixedPointProperty w005.Space :=
  Code.not_hfpp_of_not_orderAutomorphismFixedPointProperty
    (Code.not_orderAutomorphismFixedPointProperty_of_lists (g := w005FreeAut)
      (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel))

/-- The witness `doubled-decorated-suspension-plus-point` realises the row `4224`. -/
theorem w005_realises : w005.RealisesWord 4224 :=
  w005.realisesWord_of 4224 (by decide +kernel)
    (Code.iff_bit_of_false w005_rigid rfl)
    (Code.iff_bit_of_true w005_abel rfl)
    (Code.iff_bit_of_false w005_fpp rfl)
    (Code.iff_bit_of_false w005_hfpp rfl)
    (Code.iff_bit_of_false w005_hspace rfl)
    (by decide +kernel)

/-- The words of the rows realised in batch 05. -/
def batch05Words : List ℕ := [4224]

theorem batch05_realised : AllRealised batch05Words :=
  .cons w005_realises.mem <|
    .nil

end TopologyByExample.FinitePoset.Witnesses

end

end _Consolidated_008

-- Source: TopologyByExample.Slices.FiniteT0.Witnesses.Batch06
section _Consolidated_009

/-!
# Finite T₀ witnesses, batch 06

The witnesses `w006` of the projected finite T₀ rows, each a poset code with all 23 projected values
proved by kernel computation.

GENERATED by `tools/gen_finite_t0_witnesses.py`. Do not edit by hand: change the generator
and regenerate. The Python tests fail if this file is out of date.

The generator was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Witnesses

/-- The witness `projected-z3-coverage-after-symmetry.json#15`, with 14 points. -/
def w006 : Code := ⟨[1, 2, 4, 8, 22, 33, 66, 136, 265, 521, 1030, 2052, 4102, 8198],
    by decide +kernel⟩

/-- The up masks of the points of `w006`. -/
def w006Ups : List ℕ := [801, 13394, 15380, 904, 16, 32, 64, 128, 256, 512, 1024, 2048, 4096, 8192]

/-- A dismantling of `w006` onto its core. -/
def w006Steps : List (ℕ × ℕ) := [(5, 0), (6, 1), (7, 3), (11, 2)]

theorem w006_ups : w006.upsOK w006Ups = true := by decide +kernel

theorem w006_dismantle : w006.checkDismantle w006Ups (2 ^ w006.n - 1) w006Steps
    14111 = true := by
  decide +kernel

/-- A monotone self-map of `w006` without fixed points. -/
def w006Free : List ℕ := [1, 0, 0, 1, 0, 1, 0, 1, 1, 1, 0, 0, 0, 0]

/-- An automorphism of `w006`. -/
def w006Moving : List ℕ := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 13, 12]

/-- An automorphism of `w006`. -/
def w006G : List ℕ := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 13, 12]

/-- An automorphism of `w006`. -/
def w006K : List ℕ := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 12, 11, 10, 13]

/-- An automorphism of `w006`. -/
def w006FreeAut : List ℕ := [3, 2, 1, 0, 10, 7, 11, 5, 9, 8, 4, 6, 13, 12]

theorem w006_hspace : ¬AdmitsHSpaceStructure w006.Space :=
  Code.not_admitsHSpaceStructure_of_check w006_ups w006_dismantle (by decide +kernel)
    (by decide +kernel)

theorem w006_fpp : ¬FixedPointProperty w006.Space :=
  Code.not_fpp_of_not_orderFixedPointProperty
    (Code.not_orderFixedPointProperty_of_lists (g := w006Free) (by decide +kernel)
      (by decide +kernel) (by decide +kernel))

theorem w006_rigid : ¬RigidSpace w006.Space :=
  Code.not_rigidSpace_of_not_orderRigid
    (Code.not_orderRigid_of_lists (g := w006Moving) (by decide +kernel) (by decide +kernel)
      (by decide +kernel) (by decide +kernel))

theorem w006_abel : ¬AbelianHomeomorphismGroup w006.Space :=
  Code.not_abelian_of_not_orderAutomorphismsCommute
    (Code.not_orderAutomorphismsCommute_of_lists (g := w006G) (k := w006K)
      (by decide +kernel) (by decide +kernel) (by decide +kernel)
      (by decide +kernel) (by decide +kernel) (by decide +kernel)
      (by decide +kernel))

theorem w006_hfpp : ¬HomeomorphismFixedPointProperty w006.Space :=
  Code.not_hfpp_of_not_orderAutomorphismFixedPointProperty
    (Code.not_orderAutomorphismFixedPointProperty_of_lists (g := w006FreeAut)
      (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel))

/-- The witness `projected-z3-coverage-after-symmetry.json#15` realises the row `5120`. -/
theorem w006_realises : w006.RealisesWord 5120 :=
  w006.realisesWord_of 5120 (by decide +kernel)
    (Code.iff_bit_of_false w006_rigid rfl)
    (Code.iff_bit_of_false w006_abel rfl)
    (Code.iff_bit_of_false w006_fpp rfl)
    (Code.iff_bit_of_false w006_hfpp rfl)
    (Code.iff_bit_of_false w006_hspace rfl)
    (by decide +kernel)

/-- The words of the rows realised in batch 06. -/
def batch06Words : List ℕ := [5120]

theorem batch06_realised : AllRealised batch06Words :=
  .cons w006_realises.mem <|
    .nil

end TopologyByExample.FinitePoset.Witnesses

end

end _Consolidated_009

-- Source: TopologyByExample.Slices.FiniteT0.Witnesses.Batch07
section _Consolidated_010

/-!
# Finite T₀ witnesses, batch 07

The witnesses `w007` of the projected finite T₀ rows, each a poset code with all 23 projected values
proved by kernel computation.

GENERATED by `tools/gen_finite_t0_witnesses.py`. Do not edit by hand: change the generator
and regenerate. The Python tests fail if this file is out of date.

The generator was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Witnesses

open MapSearch

/-- The witness `doubled-suspension`, with 108 points. -/
def w007 : Code := ⟨[1, 3, 4, 12, 28, 37, 69, 229, 261, 805, 1349, 4077, 4101, 8197, 28677, 32773,
    102405, 172037, 520197, 524293, 1572901, 2097157, 6815749, 10485829, 33030373, 33554437,
    67108869, 234881029, 268435461, 536870917, 1879048197, 2147483653, 6710886405, 10770972677,
    17783848965, 68685922309, 68719476741, 137438953477, 481036337157, 549755813893,
    1717986918405, 2336495763461, 4947869433861, 17523701448709, 17661173956613, 35321811046405,
    70369281056773, 264365706080261, 281477124718597, 563499709235461, 1989641722397477,
    2251799815815173, 7074406029955077, 11897283362858309, 18014398509481984, 54043195528445952,
    72057594037927936, 216172782113783808, 504403158265495552, 666532744850833408,
    1242993497154256896, 4125297258671374336, 4701758010974797824, 14501590800132997120,
    24301423589291196416, 73444702723158048768, 73877048287385616384, 147664024582223822848,
    516598906056414855168, 590385882351253061632, 1844764479363502571520, 3099143076375752081408,
    9371036061436999630848, 9444823037731837837312, 28334865429962722115584,
    37779021934949709119488, 122781618626603322966016, 188895902308282962804736,
    595022302138833968300032, 604462999879307134763008, 1208925909686621722116096,
    4231240458723194658881536, 4835703368530509246234624, 9671406646989025945059328,
    33849923039281609439182848, 38685626317740126138007552, 120892582051534910018027520,
    194032594138219975087751168, 320365342287948723844546560, 1237335576465644952859181056,
    1237940039375452267446534144, 2475880078660832542345658368, 8665580275087733916841279488,
    9903520314373114191740403712, 30948500982224578865025515520, 42090565798702808653704986624,
    89132891754457066414459060224, 315678941258230693293935558656, 318155425799711261158321160192,
    636301180266562509585535467520, 1267660271782450343112324677632,
    4762389181570406033210237517824, 5070641095983968311852241256448,
    10151108322144820012183793434624, 35842198878360277050089818554368,
    40564819245672658593202917343232, 127441169441493098961722060832768,
    214322403678759527852225180205056], by decide +kernel⟩

/-- The up masks of the points of `w007`. -/
def w007Ups : List ℕ := [18014398509481955, 2, 18014398509481980, 2072, 16, 1125899924671136,
    9007199279910080, 16779392, 10696049115008768, 1125899906845184, 9007199254744064, 2048,
    4679521488162816, 9218305487691776, 140737488633856, 15762598696288256, 4503599627698176,
    9007199255134208, 262144, 5910974533468160, 1125899924668416, 15762598727254016,
    4503599648342016, 9007199279906816, 16777216, 4514637861093376, 9020445135208448,
    8830586978304, 1284269578125312, 9218358637494272, 140772921835520, 5911023903047680,
    1125938561548288, 4503642577043456, 9007250794348544, 34359738368, 1294468783276032,
    4690928920952832, 149808459284480, 10710892521979904, 1135795511492608, 4514594743648256,
    9020393394274304, 8796093022208, 1284229581242368, 4679521487814656, 9218305487273984,
    140737488355328, 5910974510923776, 10696049115004928, 1125899906842624, 15762598695796736,
    4503599627370496, 9007199254740992, 324518553658426204365599245598720, 36028797018963968,
    324518553658426654725561982648320, 37325833711646670848, 288230376151711744,
    20282409924821590423028916813824, 162259277282619344743798899998720, 302270654234813926473728,
    192682891234760044317775298035712, 20282409603697787284131525165056,
    162259276829268703623799138942976, 36893488147419103232, 84298764921449148184592010706944,
    166062228637424323178141616963584, 2535301205473973191042404450304,
    283953734459977823090642102779904, 81129638420509639799376061661184,
    162259276836296913115882478108672, 4722366482869645213696, 106482650825294787252512557629440,
    20282409924772591259083125817344, 283953735017807363879618943647744,
    81129638792396000325360622239744, 162259277282560545747063950802944, 302231454903657293676544,
    81328485555731444939017613737984, 162497893398563079283452340600832,
    159077712899810594582886875136, 23135343973953676896302958379008,
    166063186099147186382374487195648, 2535939513289215327197651271680,
    106483540188574506092795652997120, 20283105944923768450351882043392,
    81130412127131235058460817096704, 162260205284242827426784184631296,
    618970019642690137449562112, 23319076520018708238274803007488,
    84504262961698628325164017778688, 2698709285642128999280090808320,
    192950286283176511166877098049536, 20460672969308765183532725174272,
    81327708820892342539772865019904, 162496961316756156404358642139136,
    158456325028528675187087900672, 23134623454165186577314833498112,
    84298764915177255199530763157504, 166062228629898051596068119904256,
    2535301200456458802993406410752, 106482650419171269725723069251584,
    192682891234690869027498887217152, 20282409603651670423947251286016,
    283953734451123385935261518004224, 81129638414606681695789005144064,
    162259276829213363391578010288128]

/-- A dismantling of `w007` onto its core. -/
def w007Steps : List (ℕ × ℕ) := [(1, 0), (3, 2), (4, 2), (55, 54), (57, 56), (58, 56)]

theorem w007_ups : w007.upsOK w007Ups = true := by decide +kernel

theorem w007_dismantle : w007.checkDismantle w007Ups (2 ^ w007.n - 1) w007Steps
    324518553658426258408794774044645 = true := by
  decide +kernel

/-- A monotone self-map of `w007` without fixed points. -/
def w007Free : List ℕ := [54, 54, 54, 54, 54, 54, 54, 54, 54, 54, 54, 54, 54, 54, 54, 54, 54, 54,
    54, 54, 54, 54, 54, 54, 54, 54, 54, 54, 54, 54, 54, 54, 54, 54, 54, 54, 54, 54, 54, 54, 54,
    54, 54, 54, 54, 54, 54, 54, 54, 54, 54, 54, 54, 54, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0]

/-- The search problem `w007Aut`. -/
def w007Aut : Problem where
  n := 108
  downs := ofLimbs [973555660975280180349468061728769, 255211775190703847597530955573826420736,
      51570473271602066014801348505499456241664000,
      20917742184298548016790239168251820140598927556608,
      4818980118738439574134645925218750489651316493496877056,
      1599483985948218592134907092401105129494012106827248472948736,
      324914694470998048471123740327936, 148899497012203251903369043233044824144,
      34846615784538703350966876674050258059132928,
      11600780750040034566357456038276871532619113693184,
      2298797386859414530945494077064276639105595385738952704,
      652819059385071320029190336997043910717760229296269485408256,
      1437456297403549894918395778117381039978060955572345291931648,
      42535302203370309074068833412487182336, 19513152464098043931629963771007039835211008,
      2923003301884395190082446742502539137453033259008,
      766247772217004045061623364898014119656580234598154240,
      251868707249310696635383284062502885133737859921234060378112,
      7662477704329444291791819117603834650123959115731435520,
      502168138830934461106884421504547419367204003195430870515680,
      9756576024458559672440135096403403005231104,
      2283596308336181949672182130483713505313610027008,
      431020216875516126454616717358589069720667371876646912,
      100827479120217970611824845154921766117432765459464812756992,
      200870322394177612004017713578139487347544877474161396547584,
      122599643269271108688642670165842214996216961836647464960,
      2790315408752987809800685717947498314629128,
      730750819356651639502766962401757086595570729765,
      253027233915157985553637211563003156648656087690838016,
      75325220824640169166029473078492074364480720669835595350016,
      20282409603651670423947251286016, 9304595970494411110326649421962424320,
      1502686932322864254654262266418690904817664,
      372511647796255528956212638026319237748547911680,
      126180205360600834346033333717393242810467394158329856,
      25139056852364040832510324633373748860434399198473955049472,
      401734511064747568885490523095438045132573010559046330089472,
      2658861639761904779216093065586416641, 914705586843398288107009020917800237088768,
      182689446912081499980393536567525986667509841920,
      47890599831874443300488829261324828630764593979850752,
      15692857602326389161866062157574737874043293831180522094592,
      490398573077084434674671058670916626558475993405542367232,
      1329228094820119015734229052210284544, 348449150217412059755030133673251999580180,
      159851742008420465329701107907561855302067552256,
      37414441943547046204177610644456530037490558301110272,
      6497781095098245806103020042871929106475941291376831889408,
      119726214130147567059250929622639108251940905126199296,
      7846377169233350954795401393007499656580788501693677437952,
      174224571865105056543533085756936673034240, 48527118450393935975125592505049574776057626944,
      23852026424730307407435912295256183812712562121768960,
      3150810832386088917021457829834792458731182725018096238592,
      1216188628877099212946396142056032819611006436400729151242240,
      99995334041499248008214453056424079578408276205462619073,
      125542034707733615430656860463438600357682233442865382555648,
      35871500200523035145030061727315500861111697920, 12182818163566908416]
  ups := ofLimbs [649037107316853471580710550634467, 44066566516261531019687603283131394424832,
      1569275458695989152268047171198619832308750416791598006272,
      1532694305088565861155225263588766139036673950867259392,
      15324955408658888583780777552127486121568793127024590848,
      803469022129495137781870081912055045912047340470037701984256,
      370749888953155686788997588059347271785906176,
      730750820111651518515830886077631084300784238592,
      1532495540977392584351000142858004303264671488867827712,
      5846006549323611672815358300884801790358943956992,
      26052424194720110592091926082217962445215378205260644352,
      401734511064747568885495175383285182386400552122470933464064,
      174224572350298323780887889179799623565313, 5722983394428107839437297506264704499241254912,
      733616464423462644175529756158486058236098117632,
      50189518340682051630013669468769525134019712563390971904,
      502185762529654418828734274847425696625264485213236807860224,
      1004336277661868922213726307794359050356071944915653050236929,
      42535539254032551752966913295986524160, 400618684105607364766224217512013612482560,
      3038476533299797403034241614648632438247391232,
      1509731191362822714504406432195964231120348346580992,
      785787088578984512123242438171322245777807151322344980480,
      903902649895682029992353676941904118661244094675355332247552,
      5395120954571344332769968842080260, 10633823966279326983230456482244902912,
      52964269846510229961147330897539948771016704,
      5115255730658160213712896914506991694695670743040,
      191561942608236107294793378393788943100247569625776128,
      50216813883093447504482890293823033908480030844486615564288,
      91343852333181412105320698393097264781244497920, 5316911983139663491615228241123500032,
      196159429778967971494277330162885108431663729028286644224,
      803469022134975768910971932113845119383861354761550211055616,
      287342913912354160942514586144342136525059689812066313,
      527276545772481184162206311549444017638224085003112490205184,
      11411709457577793755600848430642451498139649,
      1278813932704416893301771704813861889191723470848,
      47890485654149721686060590517966209363122681666338816,
      2059674014779325926287221589834821518633606892340375453696,
      718357284780885402355475248204871198464218569317023744,
      37662610412320084583014757308433529349990215959103500452064,
      5070602400912917605986821210112, 178668323280825016042363626714938241731536896,
      1667077224002976470183079400161113864084027080704,
      11975635760141751693193381249581684368156107051368448,
      6277317242572115029456496065758460978948699685894406275072,
      18831305206160042291507368274693650006252768524545904607232,
      2535301200456458802993406412800, 22683940362067481829039919387214239650816,
      3394417333616969770832346868015687858961514496,
      93764464420010740346005155048954105170713657737216,
      11972621413014756705924586149649624769116577682423808,
      417427265403214270795079996643310169677145964528577309310976,
      166062228629898051596068119904256, 6978446977870808332744987066471809536,
      87112285931760246646623899502535212269568, 22835963083295358096932575511192168472728567808,
      9223372036854775808]
  edges := [(0, 1), (2, 3), (3, 4), (0, 5), (2, 5), (0, 6), (2, 6), (5, 7), (6, 7), (0, 8), (2,
      8), (5, 9), (8, 9), (6, 10), (8, 10), (3, 11), (7, 11), (9, 11), (10, 11), (0, 12), (2, 12),
      (0, 13), (2, 13), (12, 14), (13, 14), (0, 15), (2, 15), (12, 16), (15, 16), (13, 17), (15,
      17), (14, 18), (16, 18), (17, 18), (0, 19), (2, 19), (5, 20), (19, 20), (0, 21), (2, 21),
      (19, 22), (21, 22), (6, 23), (21, 23), (7, 24), (20, 24), (22, 24), (23, 24), (0, 25), (2,
      25), (0, 26), (2, 26), (25, 27), (26, 27), (0, 28), (2, 28), (0, 29), (2, 29), (28, 30),
      (29, 30), (0, 31), (2, 31), (28, 32), (31, 32), (25, 33), (31, 33), (26, 34), (29, 34), (27,
      35), (30, 35), (32, 35), (33, 35), (34, 35), (0, 36), (2, 36), (0, 37), (2, 37), (36, 38),
      (37, 38), (0, 39), (2, 39), (36, 40), (39, 40), (25, 41), (37, 41), (26, 42), (39, 42), (27,
      43), (38, 43), (40, 43), (41, 43), (42, 43), (28, 44), (36, 44), (12, 45), (37, 45), (13,
      46), (29, 46), (14, 47), (30, 47), (38, 47), (44, 47), (45, 47), (46, 47), (19, 48), (31,
      48), (8, 49), (39, 49), (9, 50), (20, 50), (32, 50), (40, 50), (44, 50), (48, 50), (49, 50),
      (15, 51), (21, 51), (16, 52), (22, 52), (33, 52), (41, 52), (45, 52), (48, 52), (51, 52),
      (10, 53), (17, 53), (23, 53), (34, 53), (42, 53), (46, 53), (49, 53), (51, 53), (54, 55),
      (56, 57), (57, 58), (54, 59), (56, 59), (54, 60), (56, 60), (59, 61), (60, 61), (54, 62),
      (56, 62), (59, 63), (62, 63), (60, 64), (62, 64), (57, 65), (61, 65), (63, 65), (64, 65),
      (54, 66), (56, 66), (54, 67), (56, 67), (66, 68), (67, 68), (54, 69), (56, 69), (66, 70),
      (69, 70), (67, 71), (69, 71), (68, 72), (70, 72), (71, 72), (54, 73), (56, 73), (59, 74),
      (73, 74), (54, 75), (56, 75), (73, 76), (75, 76), (60, 77), (75, 77), (61, 78), (74, 78),
      (76, 78), (77, 78), (54, 79), (56, 79), (54, 80), (56, 80), (79, 81), (80, 81), (54, 82),
      (56, 82), (54, 83), (56, 83), (82, 84), (83, 84), (54, 85), (56, 85), (82, 86), (85, 86),
      (79, 87), (85, 87), (80, 88), (83, 88), (81, 89), (84, 89), (86, 89), (87, 89), (88, 89),
      (54, 90), (56, 90), (54, 91), (56, 91), (90, 92), (91, 92), (54, 93), (56, 93), (90, 94),
      (93, 94), (79, 95), (91, 95), (80, 96), (93, 96), (81, 97), (92, 97), (94, 97), (95, 97),
      (96, 97), (82, 98), (90, 98), (66, 99), (91, 99), (67, 100), (83, 100), (68, 101), (84,
      101), (92, 101), (98, 101), (99, 101), (100, 101), (73, 102), (85, 102), (62, 103), (93,
      103), (63, 104), (74, 104), (86, 104), (94, 104), (98, 104), (102, 104), (103, 104), (69,
      105), (75, 105), (70, 106), (76, 106), (87, 106), (95, 106), (99, 106), (102, 106), (105,
      106), (64, 107), (71, 107), (77, 107), (88, 107), (96, 107), (100, 107), (103, 107), (105,
      107)]
  strict := true
  accepted := [[0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22,
      23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45,
      46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68,
      69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91,
      92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107], [54, 55, 56, 57,
      58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80,
      81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102,
      103, 104, 105, 106, 107, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18,
      19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41,
      42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53]]
  fuel := 64

theorem w007_autMatches : w007Aut.Matches w007 = true := by decide +kernel

/-- The search tree for the automorphisms of `w007`. -/
def w007AutTokens : List ℕ := [2, 0, 0, 1, 0, 1, 1]

theorem w007_autRun : w007Aut.run w007Aut.degreeState w007AutTokens = true :=
  by decide +kernel

/-- An automorphism of `w007`. -/
def w007Moving : List ℕ := [54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70,
    71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93,
    94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9,
    10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32,
    33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53]

/-- An automorphism of `w007`. -/
def w007FreeAut : List ℕ := [54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70,
    71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93,
    94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9,
    10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32,
    33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53]

theorem w007_hspace : ¬AdmitsHSpaceStructure w007.Space :=
  Code.not_admitsHSpaceStructure_of_check w007_ups w007_dismantle (by decide +kernel)
    (by decide +kernel)

theorem w007_fpp : ¬FixedPointProperty w007.Space :=
  Code.not_fpp_of_not_orderFixedPointProperty
    (Code.not_orderFixedPointProperty_of_lists (g := w007Free) (by decide +kernel)
      (by decide +kernel) (by decide +kernel))

theorem w007_rigid : ¬RigidSpace w007.Space :=
  Code.not_rigidSpace_of_not_orderRigid
    (Code.not_orderRigid_of_lists (g := w007Moving) (by decide +kernel) (by decide +kernel)
      (by decide +kernel) (by decide +kernel))

theorem w007_abel : AbelianHomeomorphismGroup w007.Space :=
  Code.abelian_of_orderAutomorphismsCommute
    (MapSearch.Code.orderAutomorphismsCommute_of_run w007_autMatches w007_autRun
      rfl (by decide +kernel))

theorem w007_hfpp : ¬HomeomorphismFixedPointProperty w007.Space :=
  Code.not_hfpp_of_not_orderAutomorphismFixedPointProperty
    (Code.not_orderAutomorphismFixedPointProperty_of_lists (g := w007FreeAut)
      (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel))

/-- The witness `doubled-suspension` realises the row `5248`. -/
theorem w007_realises : w007.RealisesWord 5248 :=
  w007.realisesWord_of 5248 (by decide +kernel)
    (Code.iff_bit_of_false w007_rigid rfl)
    (Code.iff_bit_of_true w007_abel rfl)
    (Code.iff_bit_of_false w007_fpp rfl)
    (Code.iff_bit_of_false w007_hfpp rfl)
    (Code.iff_bit_of_false w007_hspace rfl)
    (by decide +kernel)

/-- The words of the rows realised in batch 07. -/
def batch07Words : List ℕ := [5248]

theorem batch07_realised : AllRealised batch07Words :=
  .cons w007_realises.mem <|
    .nil

end TopologyByExample.FinitePoset.Witnesses

end

end _Consolidated_010

-- Source: TopologyByExample.Slices.FiniteT0.Witnesses.Batch08
section _Consolidated_011

/-!
# Finite T₀ witnesses, batch 08

The witnesses `w008`, `w009`, `w010`, `w011`, `w012`, `w013`, `w014`, `w015`, `w016` of the
projected finite T₀ rows, each a poset code with all 23 projected values proved by kernel
computation.

GENERATED by `tools/gen_finite_t0_witnesses.py`. Do not edit by hand: change the generator
and regenerate. The Python tests fail if this file is out of date.

The generator was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Witnesses

open MapSearch

/-- The witness `search-9.json#34`, with 5 points. -/
def w008 : Code := ⟨[1, 2, 4, 15, 23], by decide +kernel⟩

/-- The up masks of the points of `w008`. -/
def w008Ups : List ℕ := [25, 26, 28, 8, 16]

/-- A dismantling of `w008` onto its core. -/
def w008Steps : List (ℕ × ℕ) := []

theorem w008_ups : w008.upsOK w008Ups = true := by decide +kernel

theorem w008_dismantle : w008.checkDismantle w008Ups (2 ^ w008.n - 1) w008Steps
    31 = true := by
  decide +kernel

/-- A monotone self-map of `w008` without fixed points. -/
def w008Free : List ℕ := [1, 0, 0, 4, 3]

/-- An automorphism of `w008`. -/
def w008Moving : List ℕ := [0, 2, 1, 3, 4]

/-- An automorphism of `w008`. -/
def w008G : List ℕ := [0, 2, 1, 3, 4]

/-- An automorphism of `w008`. -/
def w008K : List ℕ := [1, 0, 2, 3, 4]

/-- An automorphism of `w008`. -/
def w008FreeAut : List ℕ := [1, 2, 0, 4, 3]

theorem w008_hspace : ¬AdmitsHSpaceStructure w008.Space :=
  Code.not_admitsHSpaceStructure_of_check w008_ups w008_dismantle (by decide +kernel)
    (by decide +kernel)

theorem w008_fpp : ¬FixedPointProperty w008.Space :=
  Code.not_fpp_of_not_orderFixedPointProperty
    (Code.not_orderFixedPointProperty_of_lists (g := w008Free) (by decide +kernel)
      (by decide +kernel) (by decide +kernel))

theorem w008_rigid : ¬RigidSpace w008.Space :=
  Code.not_rigidSpace_of_not_orderRigid
    (Code.not_orderRigid_of_lists (g := w008Moving) (by decide +kernel) (by decide +kernel)
      (by decide +kernel) (by decide +kernel))

theorem w008_abel : ¬AbelianHomeomorphismGroup w008.Space :=
  Code.not_abelian_of_not_orderAutomorphismsCommute
    (Code.not_orderAutomorphismsCommute_of_lists (g := w008G) (k := w008K)
      (by decide +kernel) (by decide +kernel) (by decide +kernel)
      (by decide +kernel) (by decide +kernel) (by decide +kernel)
      (by decide +kernel))

theorem w008_hfpp : ¬HomeomorphismFixedPointProperty w008.Space :=
  Code.not_hfpp_of_not_orderAutomorphismFixedPointProperty
    (Code.not_orderAutomorphismFixedPointProperty_of_lists (g := w008FreeAut)
      (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel))

/-- The witness `search-9.json#34` realises the row `8192`. -/
theorem w008_realises : w008.RealisesWord 8192 :=
  w008.realisesWord_of 8192 (by decide +kernel)
    (Code.iff_bit_of_false w008_rigid rfl)
    (Code.iff_bit_of_false w008_abel rfl)
    (Code.iff_bit_of_false w008_fpp rfl)
    (Code.iff_bit_of_false w008_hfpp rfl)
    (Code.iff_bit_of_false w008_hspace rfl)
    (by decide +kernel)

/-- The witness `search-9.json#137`, with 8 points. -/
def w009 : Code := ⟨[1, 2, 4, 8, 17, 34, 79, 143], by decide +kernel⟩

/-- The up masks of the points of `w009`. -/
def w009Ups : List ℕ := [209, 226, 196, 200, 16, 32, 64, 128]

/-- A dismantling of `w009` onto its core. -/
def w009Steps : List (ℕ × ℕ) := [(4, 0), (5, 1)]

theorem w009_ups : w009.upsOK w009Ups = true := by decide +kernel

theorem w009_dismantle : w009.checkDismantle w009Ups (2 ^ w009.n - 1) w009Steps
    207 = true := by
  decide +kernel

/-- A monotone self-map of `w009` without fixed points. -/
def w009Free : List ℕ := [1, 0, 0, 0, 1, 0, 7, 6]

/-- The search problem `w009Aut`. -/
def w009Aut : Problem where
  n := 8
  downs := 10326509927128105473
  ups := 9241421691824169681
  edges := [(0, 4), (1, 5), (0, 6), (1, 6), (2, 6), (3, 6), (0, 7), (1, 7), (2, 7), (3, 7)]
  strict := true
  accepted := [[0, 1, 2, 3, 4, 5, 6, 7], [0, 1, 2, 3, 4, 5, 7, 6], [0, 1, 3, 2, 4, 5, 6, 7], [0,
      1, 3, 2, 4, 5, 7, 6], [1, 0, 2, 3, 5, 4, 6, 7], [1, 0, 2, 3, 5, 4, 7, 6], [1, 0, 3, 2, 5, 4,
      6, 7], [1, 0, 3, 2, 5, 4, 7, 6]]
  fuel := 64

theorem w009_autMatches : w009Aut.Matches w009 = true := by decide +kernel

/-- The search tree for the automorphisms of `w009`. -/
def w009AutTokens : List ℕ := [2, 0, 0, 2, 2, 2, 2, 6, 6, 1, 0, 1, 1, 2, 6, 6, 1, 2, 1, 3, 2, 2,
    2, 2, 6, 6, 1, 4, 1, 5, 2, 6, 6, 1, 6, 1, 7]

theorem w009_autRun : w009Aut.run w009Aut.degreeState w009AutTokens = true :=
  by decide +kernel

/-- An automorphism of `w009`. -/
def w009Moving : List ℕ := [0, 1, 2, 3, 4, 5, 7, 6]

/-- An automorphism of `w009`. -/
def w009FreeAut : List ℕ := [1, 0, 3, 2, 5, 4, 7, 6]

theorem w009_hspace : ¬AdmitsHSpaceStructure w009.Space :=
  Code.not_admitsHSpaceStructure_of_check w009_ups w009_dismantle (by decide +kernel)
    (by decide +kernel)

theorem w009_fpp : ¬FixedPointProperty w009.Space :=
  Code.not_fpp_of_not_orderFixedPointProperty
    (Code.not_orderFixedPointProperty_of_lists (g := w009Free) (by decide +kernel)
      (by decide +kernel) (by decide +kernel))

theorem w009_rigid : ¬RigidSpace w009.Space :=
  Code.not_rigidSpace_of_not_orderRigid
    (Code.not_orderRigid_of_lists (g := w009Moving) (by decide +kernel) (by decide +kernel)
      (by decide +kernel) (by decide +kernel))

theorem w009_abel : AbelianHomeomorphismGroup w009.Space :=
  Code.abelian_of_orderAutomorphismsCommute
    (MapSearch.Code.orderAutomorphismsCommute_of_run w009_autMatches w009_autRun
      rfl (by decide +kernel))

theorem w009_hfpp : ¬HomeomorphismFixedPointProperty w009.Space :=
  Code.not_hfpp_of_not_orderAutomorphismFixedPointProperty
    (Code.not_orderAutomorphismFixedPointProperty_of_lists (g := w009FreeAut)
      (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel))

/-- The witness `search-9.json#137` realises the row `8320`. -/
theorem w009_realises : w009.RealisesWord 8320 :=
  w009.realisesWord_of 8320 (by decide +kernel)
    (Code.iff_bit_of_false w009_rigid rfl)
    (Code.iff_bit_of_true w009_abel rfl)
    (Code.iff_bit_of_false w009_fpp rfl)
    (Code.iff_bit_of_false w009_hfpp rfl)
    (Code.iff_bit_of_false w009_hspace rfl)
    (by decide +kernel)

/-- The witness `search-9.json#154`, with 8 points. -/
def w010 : Code := ⟨[1, 2, 4, 8, 23, 43, 77, 142], by decide +kernel⟩

/-- The up masks of the points of `w010`. -/
def w010Ups : List ℕ := [113, 178, 212, 232, 16, 32, 64, 128]

/-- A dismantling of `w010` onto its core. -/
def w010Steps : List (ℕ × ℕ) := []

theorem w010_ups : w010.upsOK w010Ups = true := by decide +kernel

theorem w010_dismantle : w010.checkDismantle w010Ups (2 ^ w010.n - 1) w010Steps
    255 = true := by
  decide +kernel

/-- A monotone self-map of `w010` without fixed points. -/
def w010Free : List ℕ := [1, 0, 0, 0, 5, 4, 4, 0]

/-- An automorphism of `w010`. -/
def w010Moving : List ℕ := [0, 1, 3, 2, 5, 4, 6, 7]

/-- An automorphism of `w010`. -/
def w010G : List ℕ := [0, 1, 3, 2, 5, 4, 6, 7]

/-- An automorphism of `w010`. -/
def w010K : List ℕ := [0, 2, 1, 3, 4, 6, 5, 7]

/-- An automorphism of `w010`. -/
def w010FreeAut : List ℕ := [1, 0, 3, 2, 5, 4, 7, 6]

theorem w010_hspace : ¬AdmitsHSpaceStructure w010.Space :=
  Code.not_admitsHSpaceStructure_of_check w010_ups w010_dismantle (by decide +kernel)
    (by decide +kernel)

theorem w010_fpp : ¬FixedPointProperty w010.Space :=
  Code.not_fpp_of_not_orderFixedPointProperty
    (Code.not_orderFixedPointProperty_of_lists (g := w010Free) (by decide +kernel)
      (by decide +kernel) (by decide +kernel))

theorem w010_rigid : ¬RigidSpace w010.Space :=
  Code.not_rigidSpace_of_not_orderRigid
    (Code.not_orderRigid_of_lists (g := w010Moving) (by decide +kernel) (by decide +kernel)
      (by decide +kernel) (by decide +kernel))

theorem w010_abel : ¬AbelianHomeomorphismGroup w010.Space :=
  Code.not_abelian_of_not_orderAutomorphismsCommute
    (Code.not_orderAutomorphismsCommute_of_lists (g := w010G) (k := w010K)
      (by decide +kernel) (by decide +kernel) (by decide +kernel)
      (by decide +kernel) (by decide +kernel) (by decide +kernel)
      (by decide +kernel))

theorem w010_hfpp : ¬HomeomorphismFixedPointProperty w010.Space :=
  Code.not_hfpp_of_not_orderAutomorphismFixedPointProperty
    (Code.not_orderAutomorphismFixedPointProperty_of_lists (g := w010FreeAut)
      (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel))

/-- The witness `search-9.json#154` realises the row `9216`. -/
theorem w010_realises : w010.RealisesWord 9216 :=
  w010.realisesWord_of 9216 (by decide +kernel)
    (Code.iff_bit_of_false w010_rigid rfl)
    (Code.iff_bit_of_false w010_abel rfl)
    (Code.iff_bit_of_false w010_fpp rfl)
    (Code.iff_bit_of_false w010_hfpp rfl)
    (Code.iff_bit_of_false w010_hspace rfl)
    (by decide +kernel)

/-- The witness `search-before-fixed-point-sweep.json#246`, with 14 points. -/
def w011 : Code := ⟨[1, 2, 4, 8, 16, 32, 64, 234, 309, 583, 1024, 3098, 5204, 9257],
    by decide +kernel⟩

/-- The up masks of the points of `w011`. -/
def w011Ups : List ℕ := [8961, 2690, 4868, 10376, 6416, 8608, 4800, 128, 256, 512, 15360, 2048,
    4096, 8192]

/-- A dismantling of `w011` onto its core. -/
def w011Steps : List (ℕ × ℕ) := []

theorem w011_ups : w011.upsOK w011Ups = true := by decide +kernel

theorem w011_dismantle : w011.checkDismantle w011Ups (2 ^ w011.n - 1) w011Steps
    16383 = true := by
  decide +kernel

/-- A monotone self-map of `w011` without fixed points. -/
def w011Free : List ℕ := [2, 0, 0, 0, 0, 0, 0, 0, 9, 8, 0, 0, 0, 8]

/-- The search problem `w011Aut`. -/
def w011Aut : Problem where
  n := 14
  downs := 56747192005486665101441659523937272690801129880672119324673
  ups := 50218346425423773153081628747955853686894897571969823187713
  edges := [(1, 7), (3, 7), (5, 7), (6, 7), (0, 8), (2, 8), (4, 8), (5, 8), (0, 9), (1, 9), (2,
      9), (6, 9), (1, 11), (3, 11), (4, 11), (10, 11), (2, 12), (4, 12), (6, 12), (10, 12), (0,
      13), (3, 13), (5, 13), (10, 13)]
  strict := true
  accepted := [[0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13], [10, 0, 3, 2, 1, 4, 5, 8, 11, 13,
      6, 9, 7, 12], [5, 6, 3, 2, 10, 0, 1, 9, 13, 7, 4, 12, 11, 8], [6, 10, 2, 3, 0, 1, 4, 11, 9,
      12, 5, 13, 8, 7], [1, 4, 3, 2, 5, 6, 10, 12, 7, 11, 0, 8, 13, 9], [4, 5, 2, 3, 6, 10, 0, 13,
      12, 8, 1, 7, 9, 11]]
  fuel := 64

theorem w011_autMatches : w011Aut.Matches w011 = true := by decide +kernel

/-- The search tree for the automorphisms of `w011`. -/
def w011AutTokens : List ℕ := [2, 7, 7, 2, 0, 0, 2, 2, 2, 1, 0, 0, 2, 0, 2, 2, 1, 1, 0, 0, 2, 0,
    4, 2, 11, 9, 0, 0, 2, 11, 8, 0, 0, 2, 7, 8, 2, 0, 1, 2, 11, 12, 0, 0, 2, 0, 3, 2, 1, 0, 0, 0,
    2, 0, 6, 2, 11, 11, 0, 0, 2, 2, 3, 1, 1, 0, 2, 7, 9, 2, 0, 3, 2, 1, 0, 0, 0, 2, 0, 4, 2, 11,
    7, 0, 0, 2, 0, 5, 2, 2, 3, 1, 2, 0, 2, 11, 7, 0, 0, 2, 7, 11, 2, 0, 0, 2, 11, 7, 0, 0, 2, 0,
    2, 2, 1, 1, 0, 0, 2, 0, 5, 2, 11, 9, 0, 0, 2, 2, 2, 1, 3, 0, 2, 7, 12, 2, 0, 0, 2, 11, 7, 0,
    0, 2, 0, 1, 2, 2, 0, 0, 1, 4, 2, 0, 3, 2, 1, 4, 0, 0, 2, 11, 9, 0, 0, 2, 0, 1, 2, 11, 8, 0, 0,
    2, 0, 2, 2, 1, 5, 0, 0, 2, 0, 4, 2, 2, 1, 0, 1, 5, 2, 11, 8, 0, 0]

theorem w011_autRun : w011Aut.run w011Aut.degreeState w011AutTokens = true :=
  by decide +kernel

/-- An automorphism of `w011`. -/
def w011Moving : List ℕ := [10, 0, 3, 2, 1, 4, 5, 8, 11, 13, 6, 9, 7, 12]

/-- An automorphism of `w011`. -/
def w011FreeAut : List ℕ := [10, 0, 3, 2, 1, 4, 5, 8, 11, 13, 6, 9, 7, 12]

theorem w011_hspace : ¬AdmitsHSpaceStructure w011.Space :=
  Code.not_admitsHSpaceStructure_of_check w011_ups w011_dismantle (by decide +kernel)
    (by decide +kernel)

theorem w011_fpp : ¬FixedPointProperty w011.Space :=
  Code.not_fpp_of_not_orderFixedPointProperty
    (Code.not_orderFixedPointProperty_of_lists (g := w011Free) (by decide +kernel)
      (by decide +kernel) (by decide +kernel))

theorem w011_rigid : ¬RigidSpace w011.Space :=
  Code.not_rigidSpace_of_not_orderRigid
    (Code.not_orderRigid_of_lists (g := w011Moving) (by decide +kernel) (by decide +kernel)
      (by decide +kernel) (by decide +kernel))

theorem w011_abel : AbelianHomeomorphismGroup w011.Space :=
  Code.abelian_of_orderAutomorphismsCommute
    (MapSearch.Code.orderAutomorphismsCommute_of_run w011_autMatches w011_autRun
      rfl (by decide +kernel))

theorem w011_hfpp : ¬HomeomorphismFixedPointProperty w011.Space :=
  Code.not_hfpp_of_not_orderAutomorphismFixedPointProperty
    (Code.not_orderAutomorphismFixedPointProperty_of_lists (g := w011FreeAut)
      (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel))

/-- The witness `search-before-fixed-point-sweep.json#246` realises the row `9344`. -/
theorem w011_realises : w011.RealisesWord 9344 :=
  w011.realisesWord_of 9344 (by decide +kernel)
    (Code.iff_bit_of_false w011_rigid rfl)
    (Code.iff_bit_of_true w011_abel rfl)
    (Code.iff_bit_of_false w011_fpp rfl)
    (Code.iff_bit_of_false w011_hfpp rfl)
    (Code.iff_bit_of_false w011_hspace rfl)
    (by decide +kernel)

/-- The witness `search-9.json#43`, with 5 points. -/
def w012 : Code := ⟨[1, 2, 7, 11, 19], by decide +kernel⟩

/-- The up masks of the points of `w012`. -/
def w012Ups : List ℕ := [29, 30, 4, 8, 16]

/-- A dismantling of `w012` onto its core. -/
def w012Steps : List (ℕ × ℕ) := []

theorem w012_ups : w012.upsOK w012Ups = true := by decide +kernel

theorem w012_dismantle : w012.checkDismantle w012Ups (2 ^ w012.n - 1) w012Steps
    31 = true := by
  decide +kernel

/-- A monotone self-map of `w012` without fixed points. -/
def w012Free : List ℕ := [1, 0, 3, 2, 2]

/-- An automorphism of `w012`. -/
def w012Moving : List ℕ := [0, 1, 2, 4, 3]

/-- An automorphism of `w012`. -/
def w012G : List ℕ := [0, 1, 2, 4, 3]

/-- An automorphism of `w012`. -/
def w012K : List ℕ := [0, 1, 3, 2, 4]

/-- An automorphism of `w012`. -/
def w012FreeAut : List ℕ := [1, 0, 3, 4, 2]

theorem w012_hspace : ¬AdmitsHSpaceStructure w012.Space :=
  Code.not_admitsHSpaceStructure_of_check w012_ups w012_dismantle (by decide +kernel)
    (by decide +kernel)

theorem w012_fpp : ¬FixedPointProperty w012.Space :=
  Code.not_fpp_of_not_orderFixedPointProperty
    (Code.not_orderFixedPointProperty_of_lists (g := w012Free) (by decide +kernel)
      (by decide +kernel) (by decide +kernel))

theorem w012_rigid : ¬RigidSpace w012.Space :=
  Code.not_rigidSpace_of_not_orderRigid
    (Code.not_orderRigid_of_lists (g := w012Moving) (by decide +kernel) (by decide +kernel)
      (by decide +kernel) (by decide +kernel))

theorem w012_abel : ¬AbelianHomeomorphismGroup w012.Space :=
  Code.not_abelian_of_not_orderAutomorphismsCommute
    (Code.not_orderAutomorphismsCommute_of_lists (g := w012G) (k := w012K)
      (by decide +kernel) (by decide +kernel) (by decide +kernel)
      (by decide +kernel) (by decide +kernel) (by decide +kernel)
      (by decide +kernel))

theorem w012_hfpp : ¬HomeomorphismFixedPointProperty w012.Space :=
  Code.not_hfpp_of_not_orderAutomorphismFixedPointProperty
    (Code.not_orderAutomorphismFixedPointProperty_of_lists (g := w012FreeAut)
      (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel))

/-- The witness `search-9.json#43` realises the row `12288`. -/
theorem w012_realises : w012.RealisesWord 12288 :=
  w012.realisesWord_of 12288 (by decide +kernel)
    (Code.iff_bit_of_false w012_rigid rfl)
    (Code.iff_bit_of_false w012_abel rfl)
    (Code.iff_bit_of_false w012_fpp rfl)
    (Code.iff_bit_of_false w012_hfpp rfl)
    (Code.iff_bit_of_false w012_hspace rfl)
    (by decide +kernel)

/-- The witness `search-9.json#83`, with 6 points. -/
def w013 : Code := ⟨[1, 2, 7, 11, 31, 47], by decide +kernel⟩

/-- The up masks of the points of `w013`. -/
def w013Ups : List ℕ := [61, 62, 52, 56, 16, 32]

/-- A dismantling of `w013` onto its core. -/
def w013Steps : List (ℕ × ℕ) := []

theorem w013_ups : w013.upsOK w013Ups = true := by decide +kernel

theorem w013_dismantle : w013.checkDismantle w013Ups (2 ^ w013.n - 1) w013Steps
    63 = true := by
  decide +kernel

/-- A monotone self-map of `w013` without fixed points. -/
def w013Free : List ℕ := [1, 0, 3, 2, 5, 4]

/-- The search problem `w013Aut`. -/
def w013Aut : Problem where
  n := 6
  downs := 50988871809
  ups := 34643070909
  edges := [(0, 2), (1, 2), (0, 3), (1, 3), (2, 4), (3, 4), (2, 5), (3, 5)]
  strict := true
  accepted := [[0, 1, 2, 3, 4, 5], [0, 1, 2, 3, 5, 4], [0, 1, 3, 2, 4, 5], [0, 1, 3, 2, 5, 4], [1,
      0, 2, 3, 4, 5], [1, 0, 2, 3, 5, 4], [1, 0, 3, 2, 4, 5], [1, 0, 3, 2, 5, 4]]
  fuel := 64

theorem w013_autMatches : w013Aut.Matches w013 = true := by decide +kernel

/-- The search tree for the automorphisms of `w013`. -/
def w013AutTokens : List ℕ := [2, 0, 0, 2, 2, 2, 2, 4, 4, 1, 0, 1, 1, 2, 4, 4, 1, 2, 1, 3, 2, 2,
    2, 2, 4, 4, 1, 4, 1, 5, 2, 4, 4, 1, 6, 1, 7]

theorem w013_autRun : w013Aut.run w013Aut.degreeState w013AutTokens = true :=
  by decide +kernel

/-- An automorphism of `w013`. -/
def w013Moving : List ℕ := [0, 1, 2, 3, 5, 4]

/-- An automorphism of `w013`. -/
def w013FreeAut : List ℕ := [1, 0, 3, 2, 5, 4]

theorem w013_hspace : ¬AdmitsHSpaceStructure w013.Space :=
  Code.not_admitsHSpaceStructure_of_check w013_ups w013_dismantle (by decide +kernel)
    (by decide +kernel)

theorem w013_fpp : ¬FixedPointProperty w013.Space :=
  Code.not_fpp_of_not_orderFixedPointProperty
    (Code.not_orderFixedPointProperty_of_lists (g := w013Free) (by decide +kernel)
      (by decide +kernel) (by decide +kernel))

theorem w013_rigid : ¬RigidSpace w013.Space :=
  Code.not_rigidSpace_of_not_orderRigid
    (Code.not_orderRigid_of_lists (g := w013Moving) (by decide +kernel) (by decide +kernel)
      (by decide +kernel) (by decide +kernel))

theorem w013_abel : AbelianHomeomorphismGroup w013.Space :=
  Code.abelian_of_orderAutomorphismsCommute
    (MapSearch.Code.orderAutomorphismsCommute_of_run w013_autMatches w013_autRun
      rfl (by decide +kernel))

theorem w013_hfpp : ¬HomeomorphismFixedPointProperty w013.Space :=
  Code.not_hfpp_of_not_orderAutomorphismFixedPointProperty
    (Code.not_orderAutomorphismFixedPointProperty_of_lists (g := w013FreeAut)
      (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel))

/-- The witness `search-9.json#83` realises the row `12416`. -/
theorem w013_realises : w013.RealisesWord 12416 :=
  w013.realisesWord_of 12416 (by decide +kernel)
    (Code.iff_bit_of_false w013_rigid rfl)
    (Code.iff_bit_of_true w013_abel rfl)
    (Code.iff_bit_of_false w013_fpp rfl)
    (Code.iff_bit_of_false w013_hfpp rfl)
    (Code.iff_bit_of_false w013_hspace rfl)
    (by decide +kernel)

/-- The witness `search-9.json#119`, with 7 points. -/
def w014 : Code := ⟨[1, 2, 5, 10, 19, 35, 67], by decide +kernel⟩

/-- The up masks of the points of `w014`. -/
def w014Ups : List ℕ := [117, 122, 4, 8, 16, 32, 64]

/-- A dismantling of `w014` onto its core. -/
def w014Steps : List (ℕ × ℕ) := [(2, 0), (3, 1)]

theorem w014_ups : w014.upsOK w014Ups = true := by decide +kernel

theorem w014_dismantle : w014.checkDismantle w014Ups (2 ^ w014.n - 1) w014Steps
    115 = true := by
  decide +kernel

/-- A monotone self-map of `w014` without fixed points. -/
def w014Free : List ℕ := [1, 0, 1, 0, 5, 4, 4]

/-- An automorphism of `w014`. -/
def w014Moving : List ℕ := [0, 1, 2, 3, 4, 6, 5]

/-- An automorphism of `w014`. -/
def w014G : List ℕ := [0, 1, 2, 3, 4, 6, 5]

/-- An automorphism of `w014`. -/
def w014K : List ℕ := [0, 1, 2, 3, 5, 4, 6]

/-- An automorphism of `w014`. -/
def w014FreeAut : List ℕ := [1, 0, 3, 2, 5, 6, 4]

theorem w014_hspace : ¬AdmitsHSpaceStructure w014.Space :=
  Code.not_admitsHSpaceStructure_of_check w014_ups w014_dismantle (by decide +kernel)
    (by decide +kernel)

theorem w014_fpp : ¬FixedPointProperty w014.Space :=
  Code.not_fpp_of_not_orderFixedPointProperty
    (Code.not_orderFixedPointProperty_of_lists (g := w014Free) (by decide +kernel)
      (by decide +kernel) (by decide +kernel))

theorem w014_rigid : ¬RigidSpace w014.Space :=
  Code.not_rigidSpace_of_not_orderRigid
    (Code.not_orderRigid_of_lists (g := w014Moving) (by decide +kernel) (by decide +kernel)
      (by decide +kernel) (by decide +kernel))

theorem w014_abel : ¬AbelianHomeomorphismGroup w014.Space :=
  Code.not_abelian_of_not_orderAutomorphismsCommute
    (Code.not_orderAutomorphismsCommute_of_lists (g := w014G) (k := w014K)
      (by decide +kernel) (by decide +kernel) (by decide +kernel)
      (by decide +kernel) (by decide +kernel) (by decide +kernel)
      (by decide +kernel))

theorem w014_hfpp : ¬HomeomorphismFixedPointProperty w014.Space :=
  Code.not_hfpp_of_not_orderAutomorphismFixedPointProperty
    (Code.not_orderAutomorphismFixedPointProperty_of_lists (g := w014FreeAut)
      (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel))

/-- The witness `search-9.json#119` realises the row `13312`. -/
theorem w014_realises : w014.RealisesWord 13312 :=
  w014.realisesWord_of 13312 (by decide +kernel)
    (Code.iff_bit_of_false w014_rigid rfl)
    (Code.iff_bit_of_false w014_abel rfl)
    (Code.iff_bit_of_false w014_fpp rfl)
    (Code.iff_bit_of_false w014_hfpp rfl)
    (Code.iff_bit_of_false w014_hspace rfl)
    (by decide +kernel)

/-- The witness `search-before-fixed-point-sweep.json#249`, with 10 points. -/
def w015 : Code := ⟨[1, 2, 4, 11, 21, 35, 70, 128, 386, 641], by decide +kernel⟩

/-- The up masks of the points of `w015`. -/
def w015Ups : List ℕ := [569, 362, 84, 8, 16, 32, 64, 896, 256, 512]

/-- A dismantling of `w015` onto its core. -/
def w015Steps : List (ℕ × ℕ) := []

theorem w015_ups : w015.upsOK w015Ups = true := by decide +kernel

theorem w015_dismantle : w015.checkDismantle w015Ups (2 ^ w015.n - 1) w015Steps
    1023 = true := by
  decide +kernel

/-- A monotone self-map of `w015` without fixed points. -/
def w015Free : List ℕ := [1, 0, 0, 5, 3, 3, 0, 0, 0, 3]

/-- The search problem `w015Aut`. -/
def w015Aut : Problem where
  n := 10
  downs := 793986361744771389821200369665
  ups := 634135843007851231310325852729
  edges := [(0, 3), (1, 3), (0, 4), (2, 4), (0, 5), (1, 5), (1, 6), (2, 6), (1, 8), (7, 8), (0,
      9), (7, 9)]
  strict := true
  accepted := [[0, 1, 2, 3, 4, 5, 6, 7, 8, 9], [0, 1, 2, 5, 4, 3, 6, 7, 8, 9], [0, 1, 7, 3, 9, 5,
      8, 2, 6, 4], [0, 1, 7, 5, 9, 3, 8, 2, 6, 4], [1, 0, 2, 3, 6, 5, 4, 7, 9, 8], [1, 0, 2, 5, 6,
      3, 4, 7, 9, 8], [1, 0, 7, 3, 8, 5, 9, 2, 4, 6], [1, 0, 7, 5, 8, 3, 9, 2, 4, 6]]
  fuel := 64

theorem w015_autMatches : w015Aut.Matches w015 = true := by decide +kernel

/-- The search tree for the automorphisms of `w015`. -/
def w015AutTokens : List ℕ := [2, 0, 0, 2, 2, 2, 2, 3, 3, 1, 0, 1, 1, 2, 3, 3, 1, 2, 1, 3, 2, 2,
    2, 2, 3, 3, 1, 4, 1, 5, 2, 3, 3, 1, 6, 1, 7]

theorem w015_autRun : w015Aut.run w015Aut.degreeState w015AutTokens = true :=
  by decide +kernel

/-- An automorphism of `w015`. -/
def w015Moving : List ℕ := [0, 1, 2, 5, 4, 3, 6, 7, 8, 9]

/-- An automorphism of `w015`. -/
def w015FreeAut : List ℕ := [1, 0, 7, 5, 8, 3, 9, 2, 4, 6]

theorem w015_hspace : ¬AdmitsHSpaceStructure w015.Space :=
  Code.not_admitsHSpaceStructure_of_check w015_ups w015_dismantle (by decide +kernel)
    (by decide +kernel)

theorem w015_fpp : ¬FixedPointProperty w015.Space :=
  Code.not_fpp_of_not_orderFixedPointProperty
    (Code.not_orderFixedPointProperty_of_lists (g := w015Free) (by decide +kernel)
      (by decide +kernel) (by decide +kernel))

theorem w015_rigid : ¬RigidSpace w015.Space :=
  Code.not_rigidSpace_of_not_orderRigid
    (Code.not_orderRigid_of_lists (g := w015Moving) (by decide +kernel) (by decide +kernel)
      (by decide +kernel) (by decide +kernel))

theorem w015_abel : AbelianHomeomorphismGroup w015.Space :=
  Code.abelian_of_orderAutomorphismsCommute
    (MapSearch.Code.orderAutomorphismsCommute_of_run w015_autMatches w015_autRun
      rfl (by decide +kernel))

theorem w015_hfpp : ¬HomeomorphismFixedPointProperty w015.Space :=
  Code.not_hfpp_of_not_orderAutomorphismFixedPointProperty
    (Code.not_orderAutomorphismFixedPointProperty_of_lists (g := w015FreeAut)
      (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel))

/-- The witness `search-before-fixed-point-sweep.json#249` realises the row `13440`. -/
theorem w015_realises : w015.RealisesWord 13440 :=
  w015.realisesWord_of 13440 (by decide +kernel)
    (Code.iff_bit_of_false w015_rigid rfl)
    (Code.iff_bit_of_true w015_abel rfl)
    (Code.iff_bit_of_false w015_fpp rfl)
    (Code.iff_bit_of_false w015_hfpp rfl)
    (Code.iff_bit_of_false w015_hspace rfl)
    (by decide +kernel)

/-- The witness `z3-expanded-no-hspace-nonsemiregular-1`, with 36 points. -/
def w016 : Code := ⟨[1, 2, 4, 8, 16, 32, 64, 134, 266, 524, 1042, 2068, 4120, 8226, 16420, 32808,
    65584, 131138, 262212, 524360, 1048656, 2097248, 4195214, 8391830, 16818474, 33638452,
    67211320, 135004748, 269616210, 538447960, 1075978338, 2149859429, 4294967296, 8589934592,
    30064771072, 47244640256], by decide +kernel⟩

/-- The up masks of the points of `w016`. -/
def w016Ups : List ℕ := [2147483649, 1371678082, 2328119940, 759730952, 915479568, 3340886048,
    4164812864, 12583040, 20971776, 138412544, 276825088, 41945088, 603983872, 1090527232,
    2181054464, 83918848, 100728832, 1342308352, 2281963520, 671612928, 806354944, 3223322624,
    4194304, 8388608, 16777216, 33554432, 67108864, 134217728, 268435456, 536870912, 1073741824,
    2147483648, 55834574848, 60129542144, 17179869184, 34359738368]

/-- A dismantling of `w016` onto its core. -/
def w016Steps : List (ℕ × ℕ) := [(0, 31)]

theorem w016_ups : w016.upsOK w016Ups = true := by decide +kernel

theorem w016_dismantle : w016.checkDismantle w016Ups (2 ^ w016.n - 1) w016Steps
    68719476734 = true := by
  decide +kernel

/-- A monotone self-map of `w016` without fixed points. -/
def w016Free : List ℕ := [32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32,
    32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 1, 1, 1, 1]

/-- The search problem `w016Hfpp`. -/
def w016Hfpp : Problem where
  n := 36
  downs := ofLimbs [49039857308065255390646190987503751671442222558155374593,
      401734512587632274995435611370273304011956254591201191133184,
      6281699222055006108440784544206530722286306364016325296257,
      891348637995620287918677723556058470971738657560940469559296,
      808180368387585506408063107970829061498549777500995315580931,
      24519928654032825067486664065232486598035179628744954368, 54469361729061135253829058560]
  ups := ofLimbs [188362112334784712033977047908594878724836441908320772554753,
      404580319369214994706440129915965259306910806313944484978,
      6277101852352483720711653602739131491702737970907499200640,
      294430705789930726478214791549344993572764606003536723974,
      803469022135341144320347193139261467384909374392817657331712,
      318759072500283288500125724706611239090519022738329305088, 39614081257420399172938366976]
  edges := [(1, 7), (2, 7), (1, 8), (3, 8), (2, 9), (3, 9), (1, 10), (4, 10), (2, 11), (4, 11),
      (3, 12), (4, 12), (1, 13), (5, 13), (2, 14), (5, 14), (3, 15), (5, 15), (4, 16), (5, 16),
      (1, 17), (6, 17), (2, 18), (6, 18), (3, 19), (6, 19), (4, 20), (6, 20), (5, 21), (6, 21),
      (7, 22), (8, 22), (9, 22), (7, 23), (10, 23), (11, 23), (8, 24), (13, 24), (15, 24), (11,
      25), (14, 25), (16, 25), (12, 26), (15, 26), (16, 26), (9, 27), (18, 27), (19, 27), (10,
      28), (17, 28), (20, 28), (12, 29), (19, 29), (20, 29), (13, 30), (17, 30), (21, 30), (0,
      31), (14, 31), (18, 31), (21, 31), (32, 34), (33, 34), (32, 35), (33, 35)]
  strict := true
  accepted := []
  fuel := 64

theorem w016_hfppMatches : w016Hfpp.Matches w016 = true := by decide +kernel

/-- The search tree for the fixed points of the automorphisms of `w016`. -/
def w016HfppTokens : List ℕ := [0]

/-- An automorphism of `w016`. -/
def w016Moving : List ℕ := [0, 1, 2, 4, 3, 6, 5, 7, 10, 11, 8, 9, 12, 17, 18, 20, 19, 13, 14, 16,
    15, 21, 23, 22, 28, 27, 29, 25, 24, 26, 30, 31, 32, 33, 34, 35]

/-- An automorphism of `w016`. -/
def w016G : List ℕ := [0, 1, 2, 4, 3, 6, 5, 7, 10, 11, 8, 9, 12, 17, 18, 20, 19, 13, 14, 16, 15,
    21, 23, 22, 28, 27, 29, 25, 24, 26, 30, 31, 32, 33, 34, 35]

/-- An automorphism of `w016`. -/
def w016K : List ℕ := [0, 3, 5, 1, 4, 2, 6, 15, 8, 13, 12, 16, 10, 9, 14, 7, 11, 19, 21, 17, 20,
    18, 24, 26, 22, 25, 23, 30, 29, 28, 27, 31, 32, 33, 34, 35]

theorem w016_hspace : ¬AdmitsHSpaceStructure w016.Space :=
  Code.not_admitsHSpaceStructure_of_check w016_ups w016_dismantle (by decide +kernel)
    (by decide +kernel)

theorem w016_fpp : ¬FixedPointProperty w016.Space :=
  Code.not_fpp_of_not_orderFixedPointProperty
    (Code.not_orderFixedPointProperty_of_lists (g := w016Free) (by decide +kernel)
      (by decide +kernel) (by decide +kernel))

theorem w016_rigid : ¬RigidSpace w016.Space :=
  Code.not_rigidSpace_of_not_orderRigid
    (Code.not_orderRigid_of_lists (g := w016Moving) (by decide +kernel) (by decide +kernel)
      (by decide +kernel) (by decide +kernel))

theorem w016_abel : ¬AbelianHomeomorphismGroup w016.Space :=
  Code.not_abelian_of_not_orderAutomorphismsCommute
    (Code.not_orderAutomorphismsCommute_of_lists (g := w016G) (k := w016K)
      (by decide +kernel) (by decide +kernel) (by decide +kernel)
      (by decide +kernel) (by decide +kernel) (by decide +kernel)
      (by decide +kernel))

theorem w016_hfpp : HomeomorphismFixedPointProperty w016.Space :=
  Code.hfpp_of_orderAutomorphismFixedPointProperty
    (MapSearch.Code.orderAutomorphismFixedPointProperty_of_run w016_hfppMatches
      (tokens := w016HfppTokens) (by decide +kernel) rfl rfl)

/-- The witness `z3-expanded-no-hspace-nonsemiregular-1` realises the row `1048576`. -/
theorem w016_realises : w016.RealisesWord 1048576 :=
  w016.realisesWord_of 1048576 (by decide +kernel)
    (Code.iff_bit_of_false w016_rigid rfl)
    (Code.iff_bit_of_false w016_abel rfl)
    (Code.iff_bit_of_false w016_fpp rfl)
    (Code.iff_bit_of_true w016_hfpp rfl)
    (Code.iff_bit_of_false w016_hspace rfl)
    (by decide +kernel)

/-- The words of the rows realised in batch 08. -/
def batch08Words : List ℕ := [8192, 8320, 9216, 9344, 12288, 12416, 13312, 13440, 1048576]

theorem batch08_realised : AllRealised batch08Words :=
  .cons w008_realises.mem <|
    .cons w009_realises.mem <|
    .cons w010_realises.mem <|
    .cons w011_realises.mem <|
    .cons w012_realises.mem <|
    .cons w013_realises.mem <|
    .cons w014_realises.mem <|
    .cons w015_realises.mem <|
    .cons w016_realises.mem <|
    .nil

end TopologyByExample.FinitePoset.Witnesses

end

end _Consolidated_011

-- Source: TopologyByExample.Slices.FiniteT0.Witnesses.Batch09
section _Consolidated_012

/-!
# Finite T₀ witnesses, batch 09

The witnesses `w017`, `w018`, `w019`, `w020`, `w021` of the projected finite T₀ rows, each a poset
code with all 23 projected values proved by kernel computation.

GENERATED by `tools/gen_finite_t0_witnesses.py`. Do not edit by hand: change the generator
and regenerate. The Python tests fail if this file is out of date.

The generator was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Witnesses

open MapSearch

/-- The witness `search-before-fixed-point-sweep.json#243`, with 10 points. -/
def w017 : Code := ⟨[1, 2, 4, 8, 16, 40, 107, 171, 276, 532], by decide +kernel⟩

/-- The up masks of the points of `w017`. -/
def w017Ups : List ℕ := [193, 194, 772, 232, 784, 224, 64, 128, 256, 512]

/-- A dismantling of `w017` onto its core. -/
def w017Steps : List (ℕ × ℕ) := [(3, 5)]

theorem w017_ups : w017.upsOK w017Ups = true := by decide +kernel

theorem w017_dismantle : w017.checkDismantle w017Ups (2 ^ w017.n - 1) w017Steps
    1015 = true := by
  decide +kernel

/-- A monotone self-map of `w017` without fixed points. -/
def w017Free : List ℕ := [2, 2, 0, 2, 0, 2, 2, 2, 0, 0]

/-- The search problem `w017Aut`. -/
def w017Aut : Problem where
  n := 10
  downs := 658917966430610741165872384001
  ups := 634134936313703537786728155329
  edges := [(3, 5), (0, 6), (1, 6), (5, 6), (0, 7), (1, 7), (5, 7), (2, 8), (4, 8), (2, 9), (4, 9)]
  strict := true
  accepted := [[0, 1, 2, 3, 4, 5, 6, 7, 8, 9], [0, 1, 2, 3, 4, 5, 6, 7, 9, 8], [0, 1, 2, 3, 4, 5,
      7, 6, 8, 9], [0, 1, 2, 3, 4, 5, 7, 6, 9, 8], [0, 1, 4, 3, 2, 5, 6, 7, 8, 9], [0, 1, 4, 3, 2,
      5, 6, 7, 9, 8], [0, 1, 4, 3, 2, 5, 7, 6, 8, 9], [0, 1, 4, 3, 2, 5, 7, 6, 9, 8], [1, 0, 2, 3,
      4, 5, 6, 7, 8, 9], [1, 0, 2, 3, 4, 5, 6, 7, 9, 8], [1, 0, 2, 3, 4, 5, 7, 6, 8, 9], [1, 0, 2,
      3, 4, 5, 7, 6, 9, 8], [1, 0, 4, 3, 2, 5, 6, 7, 8, 9], [1, 0, 4, 3, 2, 5, 6, 7, 9, 8], [1, 0,
      4, 3, 2, 5, 7, 6, 8, 9], [1, 0, 4, 3, 2, 5, 7, 6, 9, 8]]
  fuel := 64

theorem w017_autMatches : w017Aut.Matches w017 = true := by decide +kernel

/-- The search tree for the automorphisms of `w017`. -/
def w017AutTokens : List ℕ := [2, 0, 0, 2, 2, 2, 2, 6, 6, 2, 8, 8, 1, 0, 1, 1, 2, 8, 8, 1, 2, 1,
    3, 2, 6, 6, 2, 8, 8, 1, 4, 1, 5, 2, 8, 8, 1, 6, 1, 7, 2, 2, 2, 2, 6, 6, 2, 8, 8, 1, 8, 1, 9,
    2, 8, 8, 1, 10, 1, 11, 2, 6, 6, 2, 8, 8, 1, 12, 1, 13, 2, 8, 8, 1, 14, 1, 15]

theorem w017_autRun : w017Aut.run w017Aut.degreeState w017AutTokens = true :=
  by decide +kernel

/-- An automorphism of `w017`. -/
def w017Moving : List ℕ := [0, 1, 2, 3, 4, 5, 6, 7, 9, 8]

theorem w017_hspace : ¬AdmitsHSpaceStructure w017.Space :=
  Code.not_admitsHSpaceStructure_of_check w017_ups w017_dismantle (by decide +kernel)
    (by decide +kernel)

theorem w017_fpp : ¬FixedPointProperty w017.Space :=
  Code.not_fpp_of_not_orderFixedPointProperty
    (Code.not_orderFixedPointProperty_of_lists (g := w017Free) (by decide +kernel)
      (by decide +kernel) (by decide +kernel))

theorem w017_rigid : ¬RigidSpace w017.Space :=
  Code.not_rigidSpace_of_not_orderRigid
    (Code.not_orderRigid_of_lists (g := w017Moving) (by decide +kernel) (by decide +kernel)
      (by decide +kernel) (by decide +kernel))

theorem w017_abel : AbelianHomeomorphismGroup w017.Space :=
  Code.abelian_of_orderAutomorphismsCommute
    (MapSearch.Code.orderAutomorphismsCommute_of_run w017_autMatches w017_autRun
      rfl (by decide +kernel))

theorem w017_hfpp : HomeomorphismFixedPointProperty w017.Space :=
  Code.hfpp_of_orderAutomorphismFixedPointProperty
    (MapSearch.Code.orderAutomorphismFixedPointProperty_of_run_accepted
      w017_autMatches w017_autRun rfl (by decide +kernel))

/-- The witness `search-before-fixed-point-sweep.json#243` realises the row `1048704`. -/
theorem w017_realises : w017.RealisesWord 1048704 :=
  w017.realisesWord_of 1048704 (by decide +kernel)
    (Code.iff_bit_of_false w017_rigid rfl)
    (Code.iff_bit_of_true w017_abel rfl)
    (Code.iff_bit_of_false w017_fpp rfl)
    (Code.iff_bit_of_true w017_hfpp rfl)
    (Code.iff_bit_of_false w017_hspace rfl)
    (by decide +kernel)

/-- The witness `projected-z3-coverage-after-fixed-point.json#1`, with 12 points. -/
def w018 : Code := ⟨[1, 2, 5, 8, 16, 61, 66, 141, 413, 512, 1602, 2562], by decide +kernel⟩

/-- The up masks of the points of `w018`. -/
def w018Ups : List ℕ := [421, 3138, 420, 424, 304, 32, 1088, 384, 256, 3584, 1024, 2048]

/-- A dismantling of `w018` onto its core. -/
def w018Steps : List (ℕ × ℕ) := [(0, 2), (6, 1), (7, 8)]

theorem w018_ups : w018.upsOK w018Ups = true := by decide +kernel

theorem w018_dismantle : w018.checkDismantle w018Ups (2 ^ w018.n - 1) w018Steps
    3902 = true := by
  decide +kernel

/-- A monotone self-map of `w018` without fixed points. -/
def w018Free : List ℕ := [1, 2, 1, 1, 1, 1, 2, 1, 1, 2, 2, 2]

/-- The search problem `w018Aut`. -/
def w018Aut : Problem where
  n := 12
  downs := 13950984374258580361400314662344373028528129
  ups := 11151734891827781478804960520738540666233253
  edges := [(0, 2), (2, 5), (3, 5), (4, 5), (1, 6), (2, 7), (3, 7), (4, 8), (7, 8), (6, 10), (9,
      10), (1, 11), (9, 11)]
  strict := true
  accepted := [[0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11]]
  fuel := 64

theorem w018_autMatches : w018Aut.Matches w018 = true := by decide +kernel

/-- The search tree for the automorphisms of `w018`. -/
def w018AutTokens : List ℕ := [1, 0]

theorem w018_autRun : w018Aut.run w018Aut.degreeState w018AutTokens = true :=
  by decide +kernel

theorem w018_hspace : ¬AdmitsHSpaceStructure w018.Space :=
  Code.not_admitsHSpaceStructure_of_check w018_ups w018_dismantle (by decide +kernel)
    (by decide +kernel)

theorem w018_fpp : ¬FixedPointProperty w018.Space :=
  Code.not_fpp_of_not_orderFixedPointProperty
    (Code.not_orderFixedPointProperty_of_lists (g := w018Free) (by decide +kernel)
      (by decide +kernel) (by decide +kernel))

theorem w018_rigid : RigidSpace w018.Space :=
  Code.rigidSpace_of_orderRigid
    (MapSearch.Code.orderRigid_of_run w018_autMatches w018_autRun rfl (by decide +kernel))

theorem w018_abel : AbelianHomeomorphismGroup w018.Space :=
  Code.abelian_of_orderAutomorphismsCommute
    (MapSearch.Code.orderAutomorphismsCommute_of_run w018_autMatches w018_autRun
      rfl (by decide +kernel))

theorem w018_hfpp : HomeomorphismFixedPointProperty w018.Space :=
  Code.hfpp_of_orderAutomorphismFixedPointProperty
    (MapSearch.Code.orderAutomorphismFixedPointProperty_of_run_accepted
      w018_autMatches w018_autRun rfl (by decide +kernel))

/-- The witness `projected-z3-coverage-after-fixed-point.json#1` realises the row `1048768`. -/
theorem w018_realises : w018.RealisesWord 1048768 :=
  w018.realisesWord_of 1048768 (by decide +kernel)
    (Code.iff_bit_of_true w018_rigid rfl)
    (Code.iff_bit_of_true w018_abel rfl)
    (Code.iff_bit_of_false w018_fpp rfl)
    (Code.iff_bit_of_true w018_hfpp rfl)
    (Code.iff_bit_of_false w018_hspace rfl)
    (by decide +kernel)

/-- The witness `projected-z3-coverage-after-fixed-point.json#6`, with 14 points. -/
def w019 : Code := ⟨[1, 2, 4, 14, 19, 32, 64, 128, 448, 992, 1029, 2144, 4544, 8352],
    by decide +kernel⟩

/-- The up masks of the points of `w019`. -/
def w019Ups : List ℕ := [1041, 26, 1036, 8, 16, 10784, 6976, 13184, 4864, 512, 1024, 2048, 4096,
    8192]

/-- A dismantling of `w019` onto its core. -/
def w019Steps : List (ℕ × ℕ) := [(12, 8), (8, 9)]

theorem w019_ups : w019.upsOK w019Ups = true := by decide +kernel

theorem w019_dismantle : w019.checkDismantle w019Ups (2 ^ w019.n - 1) w019Steps
    12031 = true := by
  decide +kernel

/-- A monotone self-map of `w019` without fixed points. -/
def w019Free : List ℕ := [1, 2, 0, 10, 3, 0, 0, 0, 0, 0, 4, 0, 0, 0]

/-- The search problem `w019Hfpp`. -/
def w019Hfpp : Problem where
  n := 14
  downs := 51199311190450002227141080220746425719279716041267563495425
  ups := 50218346425403791685407675551198817843817495061000685519889
  edges := [(1, 3), (2, 3), (0, 4), (1, 4), (6, 8), (7, 8), (5, 9), (8, 9), (0, 10), (2, 10), (5,
      11), (6, 11), (8, 12), (5, 13), (7, 13)]
  strict := true
  accepted := []
  fuel := 64

theorem w019_hfppMatches : w019Hfpp.Matches w019 = true := by decide +kernel

/-- The search tree for the fixed points of the automorphisms of `w019`. -/
def w019HfppTokens : List ℕ := [0]

/-- An automorphism of `w019`. -/
def w019Moving : List ℕ := [0, 2, 1, 3, 10, 5, 6, 7, 8, 9, 4, 11, 12, 13]

/-- An automorphism of `w019`. -/
def w019G : List ℕ := [0, 2, 1, 3, 10, 5, 6, 7, 8, 9, 4, 11, 12, 13]

/-- An automorphism of `w019`. -/
def w019K : List ℕ := [1, 0, 2, 10, 4, 5, 6, 7, 8, 9, 3, 11, 12, 13]

theorem w019_hspace : ¬AdmitsHSpaceStructure w019.Space :=
  Code.not_admitsHSpaceStructure_of_check w019_ups w019_dismantle (by decide +kernel)
    (by decide +kernel)

theorem w019_fpp : ¬FixedPointProperty w019.Space :=
  Code.not_fpp_of_not_orderFixedPointProperty
    (Code.not_orderFixedPointProperty_of_lists (g := w019Free) (by decide +kernel)
      (by decide +kernel) (by decide +kernel))

theorem w019_rigid : ¬RigidSpace w019.Space :=
  Code.not_rigidSpace_of_not_orderRigid
    (Code.not_orderRigid_of_lists (g := w019Moving) (by decide +kernel) (by decide +kernel)
      (by decide +kernel) (by decide +kernel))

theorem w019_abel : ¬AbelianHomeomorphismGroup w019.Space :=
  Code.not_abelian_of_not_orderAutomorphismsCommute
    (Code.not_orderAutomorphismsCommute_of_lists (g := w019G) (k := w019K)
      (by decide +kernel) (by decide +kernel) (by decide +kernel)
      (by decide +kernel) (by decide +kernel) (by decide +kernel)
      (by decide +kernel))

theorem w019_hfpp : HomeomorphismFixedPointProperty w019.Space :=
  Code.hfpp_of_orderAutomorphismFixedPointProperty
    (MapSearch.Code.orderAutomorphismFixedPointProperty_of_run w019_hfppMatches
      (tokens := w019HfppTokens) (by decide +kernel) rfl rfl)

/-- The witness `projected-z3-coverage-after-fixed-point.json#6` realises the row `1049600`. -/
theorem w019_realises : w019.RealisesWord 1049600 :=
  w019.realisesWord_of 1049600 (by decide +kernel)
    (Code.iff_bit_of_false w019_rigid rfl)
    (Code.iff_bit_of_false w019_abel rfl)
    (Code.iff_bit_of_false w019_fpp rfl)
    (Code.iff_bit_of_true w019_hfpp rfl)
    (Code.iff_bit_of_false w019_hspace rfl)
    (by decide +kernel)

/-- The witness `projected-z3-coverage-after-fixed-point.json#3`, with 14 points. -/
def w020 : Code := ⟨[1, 3, 4, 8, 16, 44, 64, 144, 273, 584, 1608, 2636, 4113, 8260],
    by decide +kernel⟩

/-- The up masks of the points of `w020`. -/
def w020Ups : List ℕ := [4355, 2, 10276, 3624, 4496, 32, 11840, 128, 256, 3584, 1024, 2048, 4096,
    8192]

/-- A dismantling of `w020` onto its core. -/
def w020Steps : List (ℕ × ℕ) := [(1, 0), (7, 4), (10, 9), (9, 11)]

theorem w020_ups : w020.upsOK w020Ups = true := by decide +kernel

theorem w020_dismantle : w020.checkDismantle w020Ups (2 ^ w020.n - 1) w020Steps
    14717 = true := by
  decide +kernel

/-- A monotone self-map of `w020` without fixed points. -/
def w020Free : List ℕ := [2, 2, 0, 0, 2, 0, 0, 2, 2, 0, 0, 0, 2, 0]

/-- The search problem `w020Aut`. -/
def w020Aut : Problem where
  n := 14
  downs := 50635191586402799395249303530785806378196778524045299728385
  ups := 50218346425403791946720603105037940902623575430666806923523
  edges := [(0, 1), (2, 5), (3, 5), (4, 7), (0, 8), (4, 8), (3, 9), (6, 9), (9, 10), (2, 11), (9,
      11), (0, 12), (4, 12), (2, 13), (6, 13)]
  strict := true
  accepted := [[0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13], [0, 1, 2, 3, 4, 5, 6, 7, 12, 9, 10,
      11, 8, 13], [0, 1, 2, 6, 4, 13, 3, 7, 8, 9, 10, 11, 12, 5], [0, 1, 2, 6, 4, 13, 3, 7, 12, 9,
      10, 11, 8, 5], [4, 7, 2, 3, 0, 5, 6, 1, 8, 9, 10, 11, 12, 13], [4, 7, 2, 3, 0, 5, 6, 1, 12,
      9, 10, 11, 8, 13], [4, 7, 2, 6, 0, 13, 3, 1, 8, 9, 10, 11, 12, 5], [4, 7, 2, 6, 0, 13, 3, 1,
      12, 9, 10, 11, 8, 5]]
  fuel := 64

theorem w020_autMatches : w020Aut.Matches w020 = true := by decide +kernel

/-- The search tree for the automorphisms of `w020`. -/
def w020AutTokens : List ℕ := [2, 0, 0, 2, 3, 3, 2, 8, 8, 1, 0, 1, 1, 2, 8, 8, 1, 2, 1, 3, 2, 3,
    3, 2, 8, 8, 1, 4, 1, 5, 2, 8, 8, 1, 6, 1, 7]

theorem w020_autRun : w020Aut.run w020Aut.degreeState w020AutTokens = true :=
  by decide +kernel

/-- An automorphism of `w020`. -/
def w020Moving : List ℕ := [0, 1, 2, 3, 4, 5, 6, 7, 12, 9, 10, 11, 8, 13]

theorem w020_hspace : ¬AdmitsHSpaceStructure w020.Space :=
  Code.not_admitsHSpaceStructure_of_check w020_ups w020_dismantle (by decide +kernel)
    (by decide +kernel)

theorem w020_fpp : ¬FixedPointProperty w020.Space :=
  Code.not_fpp_of_not_orderFixedPointProperty
    (Code.not_orderFixedPointProperty_of_lists (g := w020Free) (by decide +kernel)
      (by decide +kernel) (by decide +kernel))

theorem w020_rigid : ¬RigidSpace w020.Space :=
  Code.not_rigidSpace_of_not_orderRigid
    (Code.not_orderRigid_of_lists (g := w020Moving) (by decide +kernel) (by decide +kernel)
      (by decide +kernel) (by decide +kernel))

theorem w020_abel : AbelianHomeomorphismGroup w020.Space :=
  Code.abelian_of_orderAutomorphismsCommute
    (MapSearch.Code.orderAutomorphismsCommute_of_run w020_autMatches w020_autRun
      rfl (by decide +kernel))

theorem w020_hfpp : HomeomorphismFixedPointProperty w020.Space :=
  Code.hfpp_of_orderAutomorphismFixedPointProperty
    (MapSearch.Code.orderAutomorphismFixedPointProperty_of_run_accepted
      w020_autMatches w020_autRun rfl (by decide +kernel))

/-- The witness `projected-z3-coverage-after-fixed-point.json#3` realises the row `1049728`. -/
theorem w020_realises : w020.RealisesWord 1049728 :=
  w020.realisesWord_of 1049728 (by decide +kernel)
    (Code.iff_bit_of_false w020_rigid rfl)
    (Code.iff_bit_of_true w020_abel rfl)
    (Code.iff_bit_of_false w020_fpp rfl)
    (Code.iff_bit_of_true w020_hfpp rfl)
    (Code.iff_bit_of_false w020_hspace rfl)
    (by decide +kernel)

/-- The witness `distinct-rigid-projective-planes`, with 104 points. -/
def w021 : Code := ⟨[1, 2, 7, 8, 25, 42, 127, 128, 256, 896, 1024, 3200, 5376, 16256, 16384,
    49153, 65536, 212992, 327682, 1032199, 1048576, 2097152, 7340032, 8388608, 16777216, 58720256,
    67108864, 209715200, 336592896, 555745280, 2146435072, 2147483648, 4294967296, 15032385536,
    17179869184, 53687091200, 73015492608, 154620919808, 547615670272, 551911686144,
    1103806595200, 2199040033024, 8261428315008, 8796160147456, 17609365913608, 62176303824921,
    70368744244224, 221075188436096, 371790105089322, 562949953421312, 1125899906842624,
    3940649673949184, 4503599627370496, 14073748835532800, 23643898043695104, 71494644084506624,
    72057594037927936, 144115188075855872, 504403158265495552, 576460752303423488,
    1801439850948198400, 3026418949592973312, 9151314442816847872, 9223372036854775808,
    18446744073709551616, 64563604257983430656, 73786976294838206464, 230584300921369395200,
    387381625547900583936, 1171368248680556527616, 1180591620717411303424, 3541846919746271838208,
    5902958666537009938432, 9444878206827273125888, 36598848586047689850880,
    37778931862957161709568, 75557863725914323419136, 264452523040700131966976,
    302231454903657293676544, 604462909807314587353088, 2115620184325601055735808,
    2417851639229258349412352, 7555786372591432341913600, 12127037128009248908771328,
    20022833887367295706071040, 77333473523473310019485696, 77371252455336267181195264,
    154742504910672534362390528, 541598767187353870268366848, 618970019642690137449562112,
    1934281311383406679529881600, 2630660362413296041322348544, 5570805734647937151369478144,
    19729933828633788831336759296, 19884714112476324322860859392, 39768823771266213367989141504,
    79228766995620888981840855040, 297649323880426549705097347072, 316915069089288200349936517120,
    634444270134333851638104588288, 2240137431669299837132670500864,
    2535301200530250282887871987712, 7965073088437731848741497864192,
    13395150227756509285976507416576], by decide +kernel⟩

/-- The up masks of the points of `w021`. -/
def w021Ups : List ℕ := [35184372645973, 281474977497190, 524356, 334251534844024, 35184372088912,
    281474976710752, 64, 146235046505088, 288072046490368, 4398046519808, 492581209259008,
    140737488365568, 281474976722944, 8192, 184717954170880, 35184372645888, 492581210226688,
    140737489010688, 281474977497088, 524288, 141082433159168, 281888910475264, 275955843072,
    40133424316416, 288073707421696, 4399153807360, 184719496970240, 35185580048384,
    140738830532608, 281476587323392, 1073741824, 40452149477376, 146591528779776, 4681514352640,
    334715391311872, 35493609734144, 141081085739008, 281887293571072, 274877906944,
    40132174413824, 146235046494208, 288072046477312, 4398046511104, 184717953466368,
    334251534843904, 35184372088832, 492581209243648, 140737488355328, 281474976710656,
    5070602424524797871081079701504, 10141204830160091530086745899008, 18889504212075413504000,
    17747108403195279174948255432704, 5070602400912962641983086526464,
    10141204801825889255169154088960, 36028797018963968, 1267650621485003469903330541568,
    10141204830167383983783365574656, 18894365847873159954432, 12042680702176826225503231803392,
    1267650600233994009019737440256, 10141204801832752741001266724864, 4611686018427387904,
    5268672807982565073103328641024, 10378889290309412172513444626432,
    158456325655717973693212655616, 17747108404302016265376417972224,
    5070602401650787368935194886144, 10141204802711278927511684120576, 590295810358705651712,
    6655165678351811634358151806976, 1267650621478878574410106667008,
    5070602424524750020335038889984, 10141204830160034109191496925184, 18889465931478580854784,
    5083030347233215308688600858624, 10156118337410192455215771287552,
    9942357056238162161430429696, 1445958998372104806018934898688,
    10378949131196699148898405449728, 158496219580575957949853204480,
    6655221261785906630799728312320, 1267694121557735528146992627712,
    5070650757945702191153801068544, 10141262830265176714174011539456, 38685626227668133590597632,
    1457442282501169264892175187968, 5281516435106164270322751111168,
    168669330352633062455005675520, 12059392892698531947929818628096,
    1278792060581797823970795323392, 5082981801305771408735804063744,
    10156060082297259775272415133696, 9903520314283042199192993792,
    1445913965885324161082177093632, 5268672807198578449970672697344,
    10378889289368628224754257494016, 158456325028528675187087900672,
    6655165651198204357857691828224, 12042680702168179314218680451072,
    1267650600228229401496703205376, 17747108403195211620953844875264,
    5070602400912917605986812821504, 10141204801825835211973625643008]

/-- A dismantling of `w021` onto its core. -/
def w021Steps : List (ℕ × ℕ) := []

theorem w021_ups : w021.upsOK w021Ups = true := by decide +kernel

theorem w021_dismantle : w021.checkDismantle w021Ups (2 ^ w021.n - 1) w021Steps
    20282409603651670423947251286015 = true := by
  decide +kernel

/-- A monotone self-map of `w021` without fixed points. -/
def w021Free : List ℕ := [49, 49, 49, 49, 49, 49, 49, 49, 49, 49, 49, 49, 49, 49, 49, 49, 49, 49,
    49, 49, 49, 49, 49, 49, 49, 49, 49, 49, 49, 49, 49, 49, 49, 49, 49, 49, 49, 49, 49, 49, 49,
    49, 49, 49, 49, 49, 49, 49, 49, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0]

/-- The search problem `w021Aut`. -/
def w021Aut : Problem where
  n := 104
  downs := ofLimbs [40564819207303340847894502572033, 41538374868278621028243970633762560,
      55827575822966466661959896531776110592, 43556142965880123323311949751268461772800,
      78052608194857180995375013954270364782559232,
      71362384635297994052914298472475882719044173824,
      92805353970512335305933986877485484957626512965632,
      71837189979725871138465720582504639856768769696202752,
      79689768125026220634634045411817286473994048982722019328,
      98865022799139350856789215192346671748373771139757413236736,
      1267650600228229401496703205376, 2271629875608987087482092144033824,
      1329227995784915872903807060280377344, 1361129467683753853853498429727131566080,
      1747690236505939948347891983769615221129216, 2853101588837011598170225956506986171494039552,
      1461501637330902918203684832716319048452951506944,
      1496577676626844588240573268701538375731932907438080,
      1628299896196204206452434975304585997704260682805936128,
      3126332807541358822699498671438197897768769321161415720960,
      6277101922458890342191362953319094432011534609069121732608,
      825439213436748084857594075080785451544629186222036388675585,
      766247770432944429220712205433454522350300173082560387,
      25108406941546723055418324231892816487250912426231260513280,
      263638272886240592149522612639122871800552119972131170680833,
      44601490397061246283071436545298175317058837,
      79925870791533753339264014289172853537340653568,
      73075081866545145910184241635815303904301233995776,
      95032682465804631353276402562545136596609549276807168,
      49039857307708443467467104868811102801619266539049975808,
      50216813883093446110686315385663497723887592971193349570560,
      1980704062856608439838598758400, 2575866019663762143841300913324074,
      1329227995784915872903807060280377344, 1361129467683753853853498429727131566080,
      1829358004566965179579101889553239591878656, 1427247692705959881058285969449564955371110400,
      1826877220888200511275099334143206823930280017920,
      2899659523610339936021504321616342807993745384931328,
      1532495540865888858358347027150346962550602079345311744,
      1569275433846670190958947355801984303871487280349792174080,
      1205203533194242706656471569255911565972909377505891398451200,
      40564819207303340847894502572033, 52085227862177489648696541302490688,
      85029053355366337244815407887309377536, 43556142965880123323311949751267404808192,
      44601490397061246283071436545298647157309440,
      48527118450290090037954895952480614116914888704,
      93171978221576178750380834085887607865594903265280,
      48077557872787754996493727827803890572246872034902016,
      92118003924450530037774559420735385486211652830648860672,
      50265853740446826480320373206725244323205657084019016204288,
      1496669020479177769675201136435187879653536090292224,
      104015564586878737191288348451406477645076715565451801788448, 43282]
  ups := ofLimbs [5708990786776644279431706823026943072898941013,
      1735533194331070290989899918166009745401060541440,
      374144419156838752947738669099169524352714863017984,
      49761207751544854711098871666805519982102830437629952,
      383123885974697551339627943601028977193296993888239616,
      3138550867921700012750848292573700561930301186422127722496,
      46768052394588893382597142809438779731097205866496,
      814138256085003456002885168504954915645861722729742336,
      245199286538542217337344610863570039214642407355573076000,
      50216813883093446110687644613660830064809603503597253853184,
      170558196140173311216750666685840621568, 85404196803395478540976736251395727456,
      22823550507692767328086879146562682004078592,
      3746556499330901414116639300268812854833971200,
      730757787648325999921574146270110719949429276672,
      1427247692705959881058285987896344763208564736,
      49882512383741047501209967025440134418326079848579072,
      29157822873720813112691088994110834388634530887847903232,
      3146213345397669826209686446739623779605885852590981251072,
      1569275433846670190958947355881260823418536203110324371456, 2891827931770648322164354187264,
      5313991316156737651074179836936325, 872305872233851041593123383308977152,
      42535295865117307932921825928990949376, 43556142965880123323311949751273847259136,
      401734512935473455795730008591941297579499363827847392133120,
      383124661639217046631772193699974836521569059505963008,
      233840261972944471455849324452596751931702597648384,
      47890485652059027488312342490908640214851279942336512,
      2501032722693130616862089996598492731641099923018922065920,
      753252208246401691660294730866070653327557186496148579287046,
      1393796574914502199347123539048658945179648, 1298074214633706907273361570660448,
      747877791045713605459572557509648329624810848256,
      327376366782539195692881710336250016964023628595200,
      47890485656240416548422836437486289755828054560604160,
      8045601622372613438618399156879700511336803712639172608,
      1569275441154178377613461946820360110420442052635637317632,
      1496577676626844588240612882782841624760913953292288,
      302482437360568276973912177876983906700716324506165814755328,
      233822039643153858452883156017030817406209709819611475607680,
      680194810262106875422205899553378880, 111656084636774701300759294637108232225,
      21778279174814403054761116095486602781696, 42535295865117307932921826478729986048,
      1486614715568454489147960156960491371700944896,
      868970837405944261333080798212016653675870027776,
      93764464420010740346005155048955195534404690640896,
      46768052394588893382517914649285698634938484523008,
      6369434591723850567551879831593558727603696847600746496,
      49039857307708443467467104868968263158169168331761778688,
      954119463778775476103039992327591291988383020544306127568896,
      1267650600228229401496703205376, 1298074214633706907132624082305248, 32768]
  edges := [(0, 2), (1, 2), (0, 4), (3, 4), (1, 5), (3, 5), (2, 6), (4, 6), (5, 6), (7, 9), (8,
      9), (7, 11), (10, 11), (8, 12), (10, 12), (9, 13), (11, 13), (12, 13), (0, 15), (14, 15),
      (14, 17), (16, 17), (1, 18), (16, 18), (2, 19), (15, 19), (17, 19), (18, 19), (20, 22), (21,
      22), (23, 25), (24, 25), (23, 27), (26, 27), (20, 28), (26, 28), (21, 29), (24, 29), (22,
      30), (25, 30), (27, 30), (28, 30), (29, 30), (31, 33), (32, 33), (31, 35), (34, 35), (20,
      36), (32, 36), (21, 37), (34, 37), (22, 38), (33, 38), (35, 38), (36, 38), (37, 38), (23,
      39), (31, 39), (7, 40), (32, 40), (8, 41), (24, 41), (9, 42), (25, 42), (33, 42), (39, 42),
      (40, 42), (41, 42), (14, 43), (26, 43), (3, 44), (34, 44), (4, 45), (15, 45), (27, 45), (35,
      45), (39, 45), (43, 45), (44, 45), (10, 46), (16, 46), (11, 47), (17, 47), (28, 47), (36,
      47), (40, 47), (43, 47), (46, 47), (5, 48), (12, 48), (18, 48), (29, 48), (37, 48), (41,
      48), (44, 48), (46, 48), (49, 51), (50, 51), (49, 53), (52, 53), (50, 54), (52, 54), (51,
      55), (53, 55), (54, 55), (56, 58), (57, 58), (56, 60), (59, 60), (57, 61), (59, 61), (58,
      62), (60, 62), (61, 62), (63, 65), (64, 65), (63, 67), (66, 67), (64, 68), (66, 68), (65,
      69), (67, 69), (68, 69), (56, 71), (70, 71), (49, 72), (70, 72), (50, 73), (57, 73), (51,
      74), (58, 74), (71, 74), (72, 74), (73, 74), (75, 77), (76, 77), (78, 80), (79, 80), (78,
      82), (81, 82), (75, 83), (81, 83), (76, 84), (79, 84), (77, 85), (80, 85), (82, 85), (83,
      85), (84, 85), (86, 88), (87, 88), (86, 90), (89, 90), (75, 91), (87, 91), (76, 92), (89,
      92), (77, 93), (88, 93), (90, 93), (91, 93), (92, 93), (78, 94), (86, 94), (63, 95), (87,
      95), (64, 96), (79, 96), (65, 97), (80, 97), (88, 97), (94, 97), (95, 97), (96, 97), (70,
      98), (81, 98), (59, 99), (89, 99), (60, 100), (71, 100), (82, 100), (90, 100), (94, 100),
      (98, 100), (99, 100), (52, 101), (66, 101), (53, 102), (67, 102), (72, 102), (83, 102), (91,
      102), (95, 102), (98, 102), (101, 102), (54, 103), (61, 103), (68, 103), (73, 103), (84,
      103), (92, 103), (96, 103), (99, 103), (101, 103)]
  strict := true
  accepted := [[0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22,
      23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45,
      46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68,
      69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91,
      92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103]]
  fuel := 64

theorem w021_autMatches : w021Aut.Matches w021 = true := by decide +kernel

/-- The search tree for the automorphisms of `w021`. -/
def w021AutTokens : List ℕ := [1, 0]

theorem w021_autRun : w021Aut.run w021Aut.degreeState w021AutTokens = true :=
  by decide +kernel

theorem w021_hspace : ¬AdmitsHSpaceStructure w021.Space :=
  Code.not_admitsHSpaceStructure_of_check w021_ups w021_dismantle (by decide +kernel)
    (by decide +kernel)

theorem w021_fpp : ¬FixedPointProperty w021.Space :=
  Code.not_fpp_of_not_orderFixedPointProperty
    (Code.not_orderFixedPointProperty_of_lists (g := w021Free) (by decide +kernel)
      (by decide +kernel) (by decide +kernel))

theorem w021_rigid : RigidSpace w021.Space :=
  Code.rigidSpace_of_orderRigid
    (MapSearch.Code.orderRigid_of_run w021_autMatches w021_autRun rfl (by decide +kernel))

theorem w021_abel : AbelianHomeomorphismGroup w021.Space :=
  Code.abelian_of_orderAutomorphismsCommute
    (MapSearch.Code.orderAutomorphismsCommute_of_run w021_autMatches w021_autRun
      rfl (by decide +kernel))

theorem w021_hfpp : HomeomorphismFixedPointProperty w021.Space :=
  Code.hfpp_of_orderAutomorphismFixedPointProperty
    (MapSearch.Code.orderAutomorphismFixedPointProperty_of_run_accepted
      w021_autMatches w021_autRun rfl (by decide +kernel))

/-- The witness `distinct-rigid-projective-planes` realises the row `1049792`. -/
theorem w021_realises : w021.RealisesWord 1049792 :=
  w021.realisesWord_of 1049792 (by decide +kernel)
    (Code.iff_bit_of_true w021_rigid rfl)
    (Code.iff_bit_of_true w021_abel rfl)
    (Code.iff_bit_of_false w021_fpp rfl)
    (Code.iff_bit_of_true w021_hfpp rfl)
    (Code.iff_bit_of_false w021_hspace rfl)
    (by decide +kernel)

/-- The words of the rows realised in batch 09. -/
def batch09Words : List ℕ := [1048704, 1048768, 1049600, 1049728, 1049792]

theorem batch09_realised : AllRealised batch09Words :=
  .cons w017_realises.mem <|
    .cons w018_realises.mem <|
    .cons w019_realises.mem <|
    .cons w020_realises.mem <|
    .cons w021_realises.mem <|
    .nil

end TopologyByExample.FinitePoset.Witnesses

end

end _Consolidated_012

-- Source: TopologyByExample.Slices.FiniteT0.Witnesses.Batch10
section _Consolidated_013

/-!
# Finite T₀ witnesses, batch 10

The witnesses `w022`, `w023` of the projected finite T₀ rows, each a poset code with all 23
projected values proved by kernel computation.

GENERATED by `tools/gen_finite_t0_witnesses.py`. Do not edit by hand: change the generator
and regenerate. The Python tests fail if this file is out of date.

The generator was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Witnesses

open MapSearch

/-- The witness `z3-expanded-no-hspace-dimension-1`, with 37 points. -/
def w022 : Code := ⟨[1, 2, 7, 11, 19, 35, 67, 131, 271, 535, 1051, 2087, 4139, 8243, 16455, 32843,
    65619, 131171, 262279, 524427, 1048723, 2097315, 4194499, 8390431, 16783663, 33636951,
    67276907, 134422643, 270009499, 539232423, 1076895923, 2151956679, 4299718859, 8589934592,
    17179869184, 60129542144, 94489280512], by decide +kernel⟩

/-- The up masks of the points of `w022`. -/
def w022Ups : List ℕ := [8589934589, 8589934590, 2743356164, 4656239880, 1519461904, 1830959136,
    6681772096, 8329625728, 25166080, 41943552, 276825088, 553650176, 83890176, 1207967744,
    2181054464, 4362108928, 167837696, 201457664, 2684616704, 4563927040, 1343225856, 1612709888,
    6446645248, 8388608, 16777216, 33554432, 67108864, 134217728, 268435456, 536870912,
    1073741824, 2147483648, 4294967296, 111669149696, 120259084288, 34359738368, 68719476736]

/-- A dismantling of `w022` onto its core. -/
def w022Steps : List (ℕ × ℕ) := []

theorem w022_ups : w022.upsOK w022Ups = true := by decide +kernel

theorem w022_dismantle : w022.checkDismantle w022Ups (2 ^ w022.n - 1) w022Steps
    137438953471 = true := by
  decide +kernel

/-- A monotone self-map of `w022` without fixed points. -/
def w022Free : List ℕ := [33, 33, 33, 33, 33, 33, 33, 33, 33, 33, 33, 33, 33, 33, 33, 33, 33, 33,
    33, 33, 33, 33, 33, 33, 33, 33, 33, 33, 33, 33, 33, 33, 33, 0, 0, 0, 0]

/-- The search problem `w022Hfpp`. -/
def w022Hfpp : Problem where
  n := 37
  downs := ofLimbs [1716395005776574947901730537476095217786091357098207084545,
      1572903138140639296362550442731783390977264619351965696,
      520999445537097574493177525749029595587868378230368892097408,
      401765735662854417896412307145883262342351958628656901783808,
      803862323368436804064059908464561456996282796753233854382080,
      808446951568128159422063430488334349503156274169531171180601,
      514448576342859803776148582120532404706408738652232]
  ups := ofLimbs [704605211959279087480035468670356003505149100554557732159485,
      414290247031518521138874660935608459345867107670950542367300,
      199225916890966958094646390776714189547021720580268490752,
      401734512936931166352660880117639781783718741298719851413760,
      392318858463094795432447991128395990692941278012130721984,
      383123885217866011164499991336324209661075363729506304,
      374144419158072276527861733350322176296523602657280]
  edges := [(0, 2), (1, 2), (0, 3), (1, 3), (0, 4), (1, 4), (0, 5), (1, 5), (0, 6), (1, 6), (0,
      7), (1, 7), (2, 8), (3, 8), (2, 9), (4, 9), (3, 10), (4, 10), (2, 11), (5, 11), (3, 12), (5,
      12), (4, 13), (5, 13), (2, 14), (6, 14), (3, 15), (6, 15), (4, 16), (6, 16), (5, 17), (6,
      17), (2, 18), (7, 18), (3, 19), (7, 19), (4, 20), (7, 20), (5, 21), (7, 21), (6, 22), (7,
      22), (8, 23), (9, 23), (10, 23), (8, 24), (11, 24), (12, 24), (9, 25), (14, 25), (16, 25),
      (12, 26), (15, 26), (17, 26), (13, 27), (16, 27), (17, 27), (10, 28), (19, 28), (20, 28),
      (11, 29), (18, 29), (21, 29), (13, 30), (20, 30), (21, 30), (14, 31), (18, 31), (22, 31),
      (15, 32), (19, 32), (22, 32), (33, 35), (34, 35), (33, 36), (34, 36)]
  strict := true
  accepted := []
  fuel := 64

theorem w022_hfppMatches : w022Hfpp.Matches w022 = true := by decide +kernel

/-- The search tree for the fixed points of the automorphisms of `w022`. -/
def w022HfppTokens : List ℕ := [2, 2, 3, 2, 3, 4, 0, 2, 3, 5, 0, 0, 2, 2, 4, 2, 3, 2, 0, 2, 3, 5,
    0, 0, 2, 2, 5, 2, 3, 2, 0, 2, 3, 4, 0, 0, 2, 2, 6, 2, 3, 2, 0, 2, 3, 4, 0, 0, 2, 3, 2, 0, 2,
    3, 4, 0, 2, 3, 5, 0, 0]

/-- An automorphism of `w022`. -/
def w022Moving : List ℕ := [0, 1, 2, 3, 5, 4, 7, 6, 8, 11, 12, 9, 10, 13, 18, 19, 21, 20, 14, 15,
    17, 16, 22, 24, 23, 29, 28, 30, 26, 25, 27, 31, 32, 33, 34, 35, 36]

/-- An automorphism of `w022`. -/
def w022G : List ℕ := [0, 1, 2, 3, 5, 4, 7, 6, 8, 11, 12, 9, 10, 13, 18, 19, 21, 20, 14, 15, 17,
    16, 22, 24, 23, 29, 28, 30, 26, 25, 27, 31, 32, 33, 34, 35, 36]

/-- An automorphism of `w022`. -/
def w022K : List ℕ := [0, 1, 2, 4, 3, 6, 5, 7, 9, 8, 10, 14, 16, 15, 11, 13, 12, 17, 18, 20, 19,
    22, 21, 23, 25, 24, 27, 26, 28, 31, 32, 29, 30, 33, 34, 35, 36]

theorem w022_hspace : ¬AdmitsHSpaceStructure w022.Space :=
  Code.not_admitsHSpaceStructure_of_check w022_ups w022_dismantle (by decide +kernel)
    (by decide +kernel)

theorem w022_fpp : ¬FixedPointProperty w022.Space :=
  Code.not_fpp_of_not_orderFixedPointProperty
    (Code.not_orderFixedPointProperty_of_lists (g := w022Free) (by decide +kernel)
      (by decide +kernel) (by decide +kernel))

theorem w022_rigid : ¬RigidSpace w022.Space :=
  Code.not_rigidSpace_of_not_orderRigid
    (Code.not_orderRigid_of_lists (g := w022Moving) (by decide +kernel) (by decide +kernel)
      (by decide +kernel) (by decide +kernel))

theorem w022_abel : ¬AbelianHomeomorphismGroup w022.Space :=
  Code.not_abelian_of_not_orderAutomorphismsCommute
    (Code.not_orderAutomorphismsCommute_of_lists (g := w022G) (k := w022K)
      (by decide +kernel) (by decide +kernel) (by decide +kernel)
      (by decide +kernel) (by decide +kernel) (by decide +kernel)
      (by decide +kernel))

theorem w022_hfpp : HomeomorphismFixedPointProperty w022.Space :=
  Code.hfpp_of_orderAutomorphismFixedPointProperty
    (MapSearch.Code.orderAutomorphismFixedPointProperty_of_run w022_hfppMatches
      (tokens := w022HfppTokens) (by decide +kernel) rfl rfl)

/-- The witness `z3-expanded-no-hspace-dimension-1` realises the row `1052672`. -/
theorem w022_realises : w022.RealisesWord 1052672 :=
  w022.realisesWord_of 1052672 (by decide +kernel)
    (Code.iff_bit_of_false w022_rigid rfl)
    (Code.iff_bit_of_false w022_abel rfl)
    (Code.iff_bit_of_false w022_fpp rfl)
    (Code.iff_bit_of_true w022_hfpp rfl)
    (Code.iff_bit_of_false w022_hspace rfl)
    (by decide +kernel)

/-- The witness `projected-z3-coverage-after-fixed-point.json#2`, with 10 points. -/
def w023 : Code := ⟨[1, 2, 4, 8, 21, 42, 74, 133, 266, 554], by decide +kernel⟩

/-- The up masks of the points of `w023`. -/
def w023Ups : List ℕ := [145, 866, 148, 872, 16, 544, 64, 128, 256, 512]

/-- A dismantling of `w023` onto its core. -/
def w023Steps : List (ℕ × ℕ) := [(5, 9)]

theorem w023_ups : w023.upsOK w023Ups = true := by decide +kernel

theorem w023_dismantle : w023.checkDismantle w023Ups (2 ^ w023.n - 1) w023Steps
    991 = true := by
  decide +kernel

/-- A monotone self-map of `w023` without fixed points. -/
def w023Free : List ℕ := [1, 0, 1, 0, 1, 0, 0, 1, 0, 0]

/-- The search problem `w023Aut`. -/
def w023Aut : Problem where
  n := 10
  downs := 686140513136167221305622398977
  ups := 634134936314062982018528807057
  edges := [(0, 4), (2, 4), (1, 5), (3, 5), (1, 6), (3, 6), (0, 7), (2, 7), (1, 8), (3, 8), (5, 9)]
  strict := true
  accepted := [[0, 1, 2, 3, 4, 5, 6, 7, 8, 9], [0, 1, 2, 3, 4, 5, 8, 7, 6, 9], [0, 1, 2, 3, 7, 5,
      6, 4, 8, 9], [0, 1, 2, 3, 7, 5, 8, 4, 6, 9], [0, 3, 2, 1, 4, 5, 6, 7, 8, 9], [0, 3, 2, 1, 4,
      5, 8, 7, 6, 9], [0, 3, 2, 1, 7, 5, 6, 4, 8, 9], [0, 3, 2, 1, 7, 5, 8, 4, 6, 9], [2, 1, 0, 3,
      4, 5, 6, 7, 8, 9], [2, 1, 0, 3, 4, 5, 8, 7, 6, 9], [2, 1, 0, 3, 7, 5, 6, 4, 8, 9], [2, 1, 0,
      3, 7, 5, 8, 4, 6, 9], [2, 3, 0, 1, 4, 5, 6, 7, 8, 9], [2, 3, 0, 1, 4, 5, 8, 7, 6, 9], [2, 3,
      0, 1, 7, 5, 6, 4, 8, 9], [2, 3, 0, 1, 7, 5, 8, 4, 6, 9]]
  fuel := 64

theorem w023_autMatches : w023Aut.Matches w023 = true := by decide +kernel

/-- The search tree for the automorphisms of `w023`. -/
def w023AutTokens : List ℕ := [2, 0, 0, 2, 1, 1, 2, 4, 4, 2, 6, 6, 1, 0, 1, 1, 2, 6, 6, 1, 2, 1,
    3, 2, 4, 4, 2, 6, 6, 1, 4, 1, 5, 2, 6, 6, 1, 6, 1, 7, 2, 1, 1, 2, 4, 4, 2, 6, 6, 1, 8, 1, 9,
    2, 6, 6, 1, 10, 1, 11, 2, 4, 4, 2, 6, 6, 1, 12, 1, 13, 2, 6, 6, 1, 14, 1, 15]

theorem w023_autRun : w023Aut.run w023Aut.degreeState w023AutTokens = true :=
  by decide +kernel

/-- An automorphism of `w023`. -/
def w023Moving : List ℕ := [0, 1, 2, 3, 4, 5, 8, 7, 6, 9]

theorem w023_hspace : ¬AdmitsHSpaceStructure w023.Space :=
  Code.not_admitsHSpaceStructure_of_check w023_ups w023_dismantle (by decide +kernel)
    (by decide +kernel)

theorem w023_fpp : ¬FixedPointProperty w023.Space :=
  Code.not_fpp_of_not_orderFixedPointProperty
    (Code.not_orderFixedPointProperty_of_lists (g := w023Free) (by decide +kernel)
      (by decide +kernel) (by decide +kernel))

theorem w023_rigid : ¬RigidSpace w023.Space :=
  Code.not_rigidSpace_of_not_orderRigid
    (Code.not_orderRigid_of_lists (g := w023Moving) (by decide +kernel) (by decide +kernel)
      (by decide +kernel) (by decide +kernel))

theorem w023_abel : AbelianHomeomorphismGroup w023.Space :=
  Code.abelian_of_orderAutomorphismsCommute
    (MapSearch.Code.orderAutomorphismsCommute_of_run w023_autMatches w023_autRun
      rfl (by decide +kernel))

theorem w023_hfpp : HomeomorphismFixedPointProperty w023.Space :=
  Code.hfpp_of_orderAutomorphismFixedPointProperty
    (MapSearch.Code.orderAutomorphismFixedPointProperty_of_run_accepted
      w023_autMatches w023_autRun rfl (by decide +kernel))

/-- The witness `projected-z3-coverage-after-fixed-point.json#2` realises the row `1052800`. -/
theorem w023_realises : w023.RealisesWord 1052800 :=
  w023.realisesWord_of 1052800 (by decide +kernel)
    (Code.iff_bit_of_false w023_rigid rfl)
    (Code.iff_bit_of_true w023_abel rfl)
    (Code.iff_bit_of_false w023_fpp rfl)
    (Code.iff_bit_of_true w023_hfpp rfl)
    (Code.iff_bit_of_false w023_hspace rfl)
    (by decide +kernel)

/-- The words of the rows realised in batch 10. -/
def batch10Words : List ℕ := [1052672, 1052800]

theorem batch10_realised : AllRealised batch10Words :=
  .cons w022_realises.mem <|
    .cons w023_realises.mem <|
    .nil

end TopologyByExample.FinitePoset.Witnesses

end

end _Consolidated_013

-- Source: TopologyByExample.Slices.FiniteT0.Witnesses.Batch11
section _Consolidated_014

/-!
# Finite T₀ witnesses, batch 11

The witnesses `w024`, `w025` of the projected finite T₀ rows, each a poset code with all 23
projected values proved by kernel computation.

GENERATED by `tools/gen_finite_t0_witnesses.py`. Do not edit by hand: change the generator
and regenerate. The Python tests fail if this file is out of date.

The generator was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Witnesses

open MapSearch

/-- The witness `distinct-suspensions-plus-beat-point`, with 115 points. -/
def w024 : Code := ⟨[1, 2, 4, 8, 18, 36, 72, 129, 385, 530, 1027, 2051, 4099, 8195, 16387, 32771,
    65539, 131075, 262147, 524291, 1048579, 2097155, 4194307, 8388611, 16777219, 33554435,
    67108936, 134217740, 268435468, 536870924, 1073741836, 2147483660, 4294967308, 8589934604,
    17179869196, 34359738380, 68719476748, 137438953484, 274877906956, 549755813900,
    1099511627788, 2199023255564, 4398046511116, 8796093022220, 17592186044428, 35184372091907,
    70368744182787, 140737488361475, 281474976735235, 562949953462275, 1125899906891779,
    2251799813751811, 4503599627567107, 9007199254874115, 18014398510268419, 36028797022109699,
    72057594043170819, 144115188080312323, 288230376154333187, 576460752328589315,
    1152921504648790019, 2305843009230733315, 4611686018461466627, 9223372036864212995,
    18446744073726337027, 36893488147421216771, 73786976294842466307, 147573952589709971459,
    295147905179352989699, 590295810359108304908, 1180591620718082392076, 2361183241435627913228,
    4722366482872866439180, 9444732965744659136524, 18889465931485023305740,
    37778931862982931513356, 75557863725957273092108, 151115727451880186445836,
    302231454903727086895116, 604462909807383441047564, 1208925819614631590625292,
    2417851639229670666272780, 4835703278460165966266380, 9671406556919782176718860,
    19342813113836403257507852, 38685626227669507980132364, 77371252455349461320728588,
    154742504910694524594946060, 309485009821354002256756748, 618970019642708004513513484,
    1237940039285385222701449228, 2475880078570769354481205260, 4951760157141522216287993868,
    9903520314283044466935726092, 19807040628566101994866999308, 39614081257132168831668584460,
    79228162514266307918380982275, 158456358085094055282120589324, 316912914509580391134437310476,
    633825300114114947038956231699, 1267650604360300074008582291532,
    2535301200456474600776474496003, 5070602400913476052340614889475,
    10141204801834500137656745984003, 20282411724584517042849001242636,
    40564894160704156959163941912588, 81130801401245151000253714923532,
    162259276829278539766860321153027, 324527301483436390117690532954124,
    649037107317085265168500660442115, 1298074214634096743782918874701827,
    2596179542493983604255898086670348, 5192296858535312154066644042962947,
    10384646040060329543376865159282700, 20769252466058291420512947699449868], by decide +kernel⟩

/-- The up masks of the points of `w024`. -/
def w024Ups : List ℕ := [7320127619181015239055480604065153, 7320127619181015239055480604065298,
    34218247249097605789188489962586148, 34218247249097605789188490029695048,
    633825300114114700748351603216, 32, 1267650600228229401496770314304, 384, 256, 512,
    652206233817424029427406729118720, 5195465985035398211217359202420736,
    5841967791151942770961252630925312, 1460412719625452982450294276235264,
    5354635363526592151155190186131456, 6490450301331343949594743168598016,
    1949646623151090613233623809196032, 6492906374369286155882092053004288,
    1313286021836448127923180320063488, 5207508665737571299279249856790528,
    816366986546989066022304776978432, 5359626737764991127275381744205824,
    1952181924351547281453999892463616, 821437588947903604924157450518528,
    1470474696264767434784010961682432, 5851475170653660255868894740217856, 67108864,
    10406143777879768954124827451457536, 20790737495555067712613852242771968,
    31155088415893992907615424221282304, 2616589295512492567716649806856192,
    20789628301300528365250099204325376, 23365514126800715622044041121628160,
    10709431659371554407543952728129536, 21094027852396846099091418098171904,
    31154137678166953551879926253092864, 13001034460367729389503427867836416,
    10506288505937239854013207474601984, 20890882551834718046253473092075520,
    2961233054580293002652673439170560, 21134275802286527229401885237575680,
    13021316898078906365969633734819840, 3001798091394243874137667679551488,
    10790244771879029512990619481407488, 23446486082574484129547684870619136,
    3169126500570573538926130102272, 649670932616967568337429136932864,
    5192930683834941743371982169178112, 162338504991727628010646530949120,
    1298153442796221172033167579676672, 5192376086697341893993989780013056,
    651572408517309914621105261248512, 1300609515834163370439217116086272,
    5194832159735284096340688990371840, 15211807202738770832358947946496,
    167329879230126317026361842073600, 654107709717766443229892891901952,
    1303144817034619968853798970982400, 5197367460935740834366859293753344,
    172400481631039775064303939354624, 659178312118680441699790273642496,
    1308215419435535048187606921641984, 5202438063336658075428488382251008,
    811296384146076040329926906216448, 1460333491462938717268275802144768,
    5354556135364077885410221758611456, 1947111321950634147675230961664000,
    5841333965851828656049398046785536, 6490371073168829683568299764350976,
    21550060204470195635802660143104, 10385861367671064078083206772948992,
    20770455084741899926764916842692608, 20440865933402565582003984400384,
    2596306885601887075906174542938112, 20769345890483228508728650985635840,
    324835466346262715996487358087168, 10384910629795270178137281157660672,
    20769504346940483298924188139520000, 2616430839173296939592852709572608,
    10404876127277769837292254497079296, 20789469844951888004160561742872576,
    121694460039761661772941857128448, 365083377701433346089567221972992,
    2636713258146123712030176064831488, 10425158555619771711742953956311040,
    20809752292032240082638013410050048, 405648269444285863815212206915584,
    2677278222424525406633571532144640, 10465723664969271760101850388365312,
    20850317691523936838507911771586560, 2920668220865879826428679084310528,
    10709114746608160554604698477264896, 21093710939557894382426240933953536,
    12980752049857383354368440016044032, 23365355670447352894471631867478016,
    31153820765290222903351774747295744, 79228162514264337593543950336,
    158456325028528675187087900672, 316912650057057350374175801344,
    633825300114114700748351602688, 1267650600228229401496703205376,
    2535301200456458802993406410752, 5070602400912917605986812821504,
    10141204801825835211973625643008, 20282409603651670423947251286016,
    40564819207303340847894502572032, 81129638414606681695789005144064,
    162259276829213363391578010288128, 324518553658426726783156020576256,
    649037107316853453566312041152512, 1298074214633706907132624082305024,
    2596148429267413814265248164610048, 5192296858534827628530496329220096,
    10384593717069655257060992658440192, 20769187434139310514121985316880384]

/-- A dismantling of `w024` onto its core. -/
def w024Steps : List (ℕ × ℕ) := [(4, 1), (5, 2), (6, 3), (7, 0), (8, 0), (9, 1), (26, 3)]

theorem w024_ups : w024.upsOK w024Ups = true := by decide +kernel

theorem w024_dismantle : w024.checkDismantle w024Ups (2 ^ w024.n - 1) w024Steps
    41538374868278621028243970566650895 = true := by
  decide +kernel

/-- A monotone self-map of `w024` without fixed points. -/
def w024Free : List ℕ := [2, 2, 0, 0, 2, 0, 0, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
    2, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
    2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 2, 0, 2, 2, 2, 0, 0, 0, 2, 0, 2, 2, 0, 2, 0, 0]

/-- The search problem `w024Aut`. -/
def w024Aut : Problem where
  n := 115
  downs := ofLimbs [83076749736557242056487941267521537,
      356811923176489970264571492362373788390653952,
      1724057483474124965653140405544097852323668595379798016, 89131682828547379792736944128,
      511752778377192611067965718207932665888, 1465783380409020797846859690624631523275742117888,
      6281699222009278430410864464289117419321755852187166048256,
      324637395902198123289546336501760, 1393924180795759298269781157518309523983360,
      5986447722285878125110874670258962472104685012516864,
      147119571923125330402401314606739170178995162950584500224,
      1329231798736716557592011550389960720, 5708994854212242575494705438293269795469099008,
      24519933038359133726442307045459445381896895655204356096,
      112987831236960253749044209619005646203407422990720809566208,
      5444518357512845903054083893642322313216,
      23384026719968162281820437203203925611165882777600,
      100433628327403520956439351361537639629616199784730705526784,
      602601766597121353328235789820232848987763586574593738932224,
      22300745214107513717140201158239850762076160,
      95780971320843612546294656553046113833578971275460608,
      17958932119522135058886884176177843319398762912153600,
      21267647933022881481192930567572685056, 91343852333679892886149645497106617475612540940,
      392318858462202765624501573905876012967307258837675802624,
      147263243380081507482872429922634626778868694524863971328,
      87112285938102213467882902650840876580864,
      374144419189382241968540764415471131270148947902560,
      70156360334961457953420066171103048670438668369920,
      301305480785183274330693050431799177913447225596239243378689,
      356811923181763515603764698069106464040943616,
      1532495540999693457155418361351447310466851152647425024,
      203534701037029363772866625367016025629845297521754112,
      147119571923125330742683681530462998730761876000875745280,
      1461501637384072041838033268317123524149441987328,
      6277101735433066317932121522393322347227823052050361581568,
      24531905659772148483148556150162715636014188358036094976,
      4707826301540011966673416975649543403929861240473115426816,
      5986310706508739648705170759396142954517586849566784,
      17538020170644550609006007357348614596307689930752,
      37662610973536713318082786357456759931118366791664700227600,
      602601766597127062319006612361682867497934477422583907090432,
      24519928653862584513198578308658627610285565759010635776,
      59863107081799342428522165754810970283685893650776064,
      17958932119527579576757616096743159099666983955791872,
      23384026197297110339547849917548696758189874479169,
      100433627766204019193685600750393782641649239595340340920332,
      122599643269806326553437689424280128526558652036162781184,
      574685827847009067082913452080427160952211768369741824,
      95780971304134387201008909098421038534812723407003648,
      11874700803329536946359310016451787444214854320512,
      7061739452327142831649002267613883417622647503089311940864,
      18389946581734518633481921549000321174698550593436254208,
      392318858461667637574281706553602485145246085696719962112,
      1484337600924621846964434707074225295729516097536,
      343279001702022305383644260170464111091915667447156310016,
      352449454844645314567830009251992439587744318821278259609600,
      5238021868195147047222571190037438701920697177866240,
      760117788280542047447682794345753190658341724607536529409,
      105729932372957780575753089910438583117294684745226933764096,
      18832837704532567602694511981872403953900596969972489519104,
      2643867879914294476740643021592758571685507653173248,
      455191020523289818354089083978385865064808401698067497095168,
      251084069978145360925829639353773567987212648375236677337094,
      608878868332508619847502485643615602674801987959431865828050,
      855478855795426370179008297509343576566631417051794162843648, 16777268]
  ups := ofLimbs [24519927192355371975467813501302348413687421331719585153,
      1569272440694564986141574613433354460717918202765521668096,
      1532496271616707523809806128992726151452550531521691648,
      1569275433846670190959030432630881323781909686650820100096,
      340282366920938463463374607431768223744,
      150650441650741839969389849075187678819172813704384946896896,
      6277293414249419986415656470250866295114153975630786461698,
      3138550868424124651701144291164512921053149147047586168832,
      12554275306501841010013872448708428079292867972597614116900,
      5986312850166510561799579620981656672869653697003520,
      1550454472985413907085000667219805468870190755653616000,
      11829028877148324722365779583213580340273996627984,
      100727866910038851873123881489002838394028842712423471252100,
      24519928682755987511029625391617707496138064297377923072,
      221062481769910260785206021990484701791938383637681537024,
      24591764382332315718486970686318033094875673259581440000,
      23384026219095115051398108005282311043811780067872,
      100433627769132909865435553313682455847191667011055259746400,
      28247173316459751647506707276427449887841779638610014765056,
      245199286538564518082534389636930360458346143659405082624,
      95780971305163413041637380124498037433795614448288004,
      378528936003087028465913114021148686735560682504192,
      114557155122509204734117968910032064414199639572196196614400,
      1205203533194334050508804771822535484480224242427708359835648,
      392318858461670770895894772324599668412118562741565784320,
      27031958012065271611698659669528264799326172606365696,
      804253659846418472953572805780242506304185520481879989420032,
      374144419156711313233925199893504240935348144701440,
      44604212655996613810121956655990244087234560,
      24038778930818691281690957865074669775545106905956353,
      100433627766187249033295807261294167587020974094746191396864,
      1532495540865888858373923917725913684951074684880814208,
      719199032652612675542689428557247256541003776,
      6135968474170063152068717322614506130135677955693613056,
      1461501637330902918208946077883245903416439865344,
      6277101735386680763878657026071730028561366948072399045128,
      28544953854119522139719377815716690290311954432,
      202289411394298723099876715747787159548231177957934104576,
      5986310706507378352964194550706237664670538788765696,
      6805647338419078754277313493704089157632,
      11693440346341258533506321863572617460028238987280,
      24711490602171448611852185337032483963453444421467504640,
      24519928653854221733733633568995121996870948022892101632,
      10899669566703960758039447295795545505920,
      748300256300408459670070116053906504751310948073472,
      402519148805054930178264443454450568692765176632963040804864,
      100433627766186892221372651560792507609525691271986295078912,
      392005291885217968444635176291893311963136,
      12019389487710090797837727205794429899482244952621056,
      502168234611905765224916801253303130361459026954589128622080,
      85672903117584813012274289028628480, 716411460770444200980488915969741586522177792,
      395096597973339304476943730667491133763469393310777344,
      392318858461667547739736838970595681367151127615758139392,
      23926124206538089363938951032297488704, 87112285931760246646623899503357296902144,
      374144419156711147060143317175368457535518358372352, 19342813113834066795298816,
      83076749736557242056487941267521537, 356811923176489970264571492362373788390653952,
      1532495540865888858358347027150309202065483195893153792, 79228162514264337593543950336,
      340282366920938463463374607431768215552, 1461501637330902918203684832716283037248118587392,
      6277101735386680763835789423207666491660219170378357932032,
      324518553658426726783156020576256, 16777216]
  edges := [(1, 4), (2, 5), (3, 6), (0, 7), (7, 8), (4, 9), (0, 10), (1, 10), (0, 11), (1, 11),
      (0, 12), (1, 12), (0, 13), (1, 13), (0, 14), (1, 14), (0, 15), (1, 15), (0, 16), (1, 16),
      (0, 17), (1, 17), (0, 18), (1, 18), (0, 19), (1, 19), (0, 20), (1, 20), (0, 21), (1, 21),
      (0, 22), (1, 22), (0, 23), (1, 23), (0, 24), (1, 24), (0, 25), (1, 25), (6, 26), (2, 27),
      (3, 27), (2, 28), (3, 28), (2, 29), (3, 29), (2, 30), (3, 30), (2, 31), (3, 31), (2, 32),
      (3, 32), (2, 33), (3, 33), (2, 34), (3, 34), (2, 35), (3, 35), (2, 36), (3, 36), (2, 37),
      (3, 37), (2, 38), (3, 38), (2, 39), (3, 39), (2, 40), (3, 40), (2, 41), (3, 41), (2, 42),
      (3, 42), (2, 43), (3, 43), (2, 44), (3, 44), (10, 45), (11, 45), (10, 46), (12, 46), (11,
      47), (12, 47), (13, 48), (14, 48), (13, 49), (15, 49), (14, 50), (15, 50), (10, 51), (16,
      51), (16, 52), (17, 52), (11, 53), (17, 53), (18, 54), (19, 54), (20, 55), (21, 55), (20,
      56), (22, 56), (18, 57), (22, 57), (19, 58), (21, 58), (23, 59), (24, 59), (23, 60), (25,
      60), (18, 61), (24, 61), (19, 62), (25, 62), (20, 63), (23, 63), (13, 64), (24, 64), (14,
      65), (21, 65), (16, 66), (22, 66), (12, 67), (25, 67), (15, 68), (17, 68), (27, 69), (28,
      69), (27, 70), (29, 70), (28, 71), (29, 71), (30, 72), (31, 72), (30, 73), (32, 73), (31,
      74), (32, 74), (33, 75), (34, 75), (33, 76), (35, 76), (34, 77), (35, 77), (30, 78), (36,
      78), (27, 79), (36, 79), (28, 80), (31, 80), (37, 81), (38, 81), (39, 82), (40, 82), (39,
      83), (41, 83), (37, 84), (41, 84), (38, 85), (40, 85), (42, 86), (43, 86), (42, 87), (44,
      87), (37, 88), (43, 88), (38, 89), (44, 89), (39, 90), (42, 90), (33, 91), (43, 91), (34,
      92), (40, 92), (36, 93), (41, 93), (32, 94), (44, 94), (29, 95), (35, 95), (48, 96), (49,
      96), (50, 96), (72, 97), (73, 97), (74, 97), (75, 98), (76, 98), (77, 98), (4, 99), (45,
      99), (46, 99), (47, 99), (6, 100), (69, 100), (70, 100), (71, 100), (45, 101), (51, 101),
      (52, 101), (53, 101), (54, 102), (55, 102), (56, 102), (57, 102), (58, 102), (54, 103), (59,
      103), (60, 103), (61, 103), (62, 103), (69, 104), (72, 104), (78, 104), (79, 104), (80,
      104), (81, 105), (82, 105), (83, 105), (84, 105), (85, 105), (81, 106), (86, 106), (87,
      106), (88, 106), (89, 106), (48, 107), (55, 107), (59, 107), (63, 107), (64, 107), (65,
      107), (75, 108), (82, 108), (86, 108), (90, 108), (91, 108), (92, 108), (46, 109), (51,
      109), (56, 109), (60, 109), (63, 109), (66, 109), (67, 109), (49, 110), (52, 110), (57,
      110), (61, 110), (64, 110), (66, 110), (68, 110), (73, 111), (78, 111), (83, 111), (87,
      111), (90, 111), (93, 111), (94, 111), (47, 112), (50, 112), (53, 112), (58, 112), (62,
      112), (65, 112), (67, 112), (68, 112), (70, 113), (76, 113), (79, 113), (84, 113), (88,
      113), (91, 113), (93, 113), (95, 113), (71, 114), (74, 114), (77, 114), (80, 114), (85,
      114), (89, 114), (92, 114), (94, 114), (95, 114)]
  strict := true
  accepted := [[0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22,
      23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45,
      46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68,
      69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91,
      92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111,
      112, 113, 114]]
  fuel := 64

theorem w024_autMatches : w024Aut.Matches w024 = true := by decide +kernel

/-- The search tree for the automorphisms of `w024`. -/
def w024AutTokens : List ℕ := [1, 0]

theorem w024_autRun : w024Aut.run w024Aut.degreeState w024AutTokens = true :=
  by decide +kernel

theorem w024_hspace : ¬AdmitsHSpaceStructure w024.Space :=
  Code.not_admitsHSpaceStructure_of_check w024_ups w024_dismantle (by decide +kernel)
    (by decide +kernel)

theorem w024_fpp : ¬FixedPointProperty w024.Space :=
  Code.not_fpp_of_not_orderFixedPointProperty
    (Code.not_orderFixedPointProperty_of_lists (g := w024Free) (by decide +kernel)
      (by decide +kernel) (by decide +kernel))

theorem w024_rigid : RigidSpace w024.Space :=
  Code.rigidSpace_of_orderRigid
    (MapSearch.Code.orderRigid_of_run w024_autMatches w024_autRun rfl (by decide +kernel))

theorem w024_abel : AbelianHomeomorphismGroup w024.Space :=
  Code.abelian_of_orderAutomorphismsCommute
    (MapSearch.Code.orderAutomorphismsCommute_of_run w024_autMatches w024_autRun
      rfl (by decide +kernel))

theorem w024_hfpp : HomeomorphismFixedPointProperty w024.Space :=
  Code.hfpp_of_orderAutomorphismFixedPointProperty
    (MapSearch.Code.orderAutomorphismFixedPointProperty_of_run_accepted
      w024_autMatches w024_autRun rfl (by decide +kernel))

/-- The witness `distinct-suspensions-plus-beat-point` realises the row `1052864`. -/
theorem w024_realises : w024.RealisesWord 1052864 :=
  w024.realisesWord_of 1052864 (by decide +kernel)
    (Code.iff_bit_of_true w024_rigid rfl)
    (Code.iff_bit_of_true w024_abel rfl)
    (Code.iff_bit_of_false w024_fpp rfl)
    (Code.iff_bit_of_true w024_hfpp rfl)
    (Code.iff_bit_of_false w024_hspace rfl)
    (by decide +kernel)

/-- The witness `projected-z3-coverage-after-fixed-point.json#5`, with 14 points. -/
def w025 : Code := ⟨[1, 2, 4, 10, 16, 35, 81, 128, 273, 644, 1024, 3076, 4114, 9344],
    by decide +kernel⟩

/-- The up masks of the points of `w025`. -/
def w025Ups : List ℕ := [353, 4138, 2564, 8, 4432, 32, 64, 8832, 256, 512, 11264, 2048, 4096, 8192]

/-- A dismantling of `w025` onto its core. -/
def w025Steps : List (ℕ × ℕ) := [(3, 1)]

theorem w025_ups : w025.upsOK w025Ups = true := by decide +kernel

theorem w025_dismantle : w025.checkDismantle w025Ups (2 ^ w025.n - 1) w025Steps
    16375 = true := by
  decide +kernel

/-- A monotone self-map of `w025` without fixed points. -/
def w025Free : List ℕ := [1, 4, 0, 4, 0, 12, 5, 0, 5, 0, 0, 0, 6, 0]

/-- The search problem `w025Hfpp`. -/
def w025Hfpp : Problem where
  n := 14
  downs := 57280092635788722426356689994302334713178890591656319418369
  ups := 50218346425418064162310807666747708951840411969252666016097
  edges := [(1, 3), (0, 5), (1, 5), (0, 6), (4, 6), (0, 8), (4, 8), (2, 9), (7, 9), (2, 11), (10,
      11), (1, 12), (4, 12), (7, 13), (10, 13)]
  strict := true
  accepted := []
  fuel := 64

theorem w025_hfppMatches : w025Hfpp.Matches w025 = true := by decide +kernel

/-- The search tree for the fixed points of the automorphisms of `w025`. -/
def w025HfppTokens : List ℕ := [0]

/-- An automorphism of `w025`. -/
def w025Moving : List ℕ := [0, 1, 2, 3, 4, 5, 6, 10, 8, 11, 7, 9, 12, 13]

/-- An automorphism of `w025`. -/
def w025G : List ℕ := [0, 1, 2, 3, 4, 5, 6, 10, 8, 11, 7, 9, 12, 13]

/-- An automorphism of `w025`. -/
def w025K : List ℕ := [0, 1, 7, 3, 4, 5, 6, 2, 8, 9, 10, 13, 12, 11]

theorem w025_hspace : ¬AdmitsHSpaceStructure w025.Space :=
  Code.not_admitsHSpaceStructure_of_check w025_ups w025_dismantle (by decide +kernel)
    (by decide +kernel)

theorem w025_fpp : ¬FixedPointProperty w025.Space :=
  Code.not_fpp_of_not_orderFixedPointProperty
    (Code.not_orderFixedPointProperty_of_lists (g := w025Free) (by decide +kernel)
      (by decide +kernel) (by decide +kernel))

theorem w025_rigid : ¬RigidSpace w025.Space :=
  Code.not_rigidSpace_of_not_orderRigid
    (Code.not_orderRigid_of_lists (g := w025Moving) (by decide +kernel) (by decide +kernel)
      (by decide +kernel) (by decide +kernel))

theorem w025_abel : ¬AbelianHomeomorphismGroup w025.Space :=
  Code.not_abelian_of_not_orderAutomorphismsCommute
    (Code.not_orderAutomorphismsCommute_of_lists (g := w025G) (k := w025K)
      (by decide +kernel) (by decide +kernel) (by decide +kernel)
      (by decide +kernel) (by decide +kernel) (by decide +kernel)
      (by decide +kernel))

theorem w025_hfpp : HomeomorphismFixedPointProperty w025.Space :=
  Code.hfpp_of_orderAutomorphismFixedPointProperty
    (MapSearch.Code.orderAutomorphismFixedPointProperty_of_run w025_hfppMatches
      (tokens := w025HfppTokens) (by decide +kernel) rfl rfl)

/-- The witness `projected-z3-coverage-after-fixed-point.json#5` realises the row `1053696`. -/
theorem w025_realises : w025.RealisesWord 1053696 :=
  w025.realisesWord_of 1053696 (by decide +kernel)
    (Code.iff_bit_of_false w025_rigid rfl)
    (Code.iff_bit_of_false w025_abel rfl)
    (Code.iff_bit_of_false w025_fpp rfl)
    (Code.iff_bit_of_true w025_hfpp rfl)
    (Code.iff_bit_of_false w025_hspace rfl)
    (by decide +kernel)

/-- The words of the rows realised in batch 11. -/
def batch11Words : List ℕ := [1052864, 1053696]

theorem batch11_realised : AllRealised batch11Words :=
  .cons w024_realises.mem <|
    .cons w025_realises.mem <|
    .nil

end TopologyByExample.FinitePoset.Witnesses

end

end _Consolidated_014

-- Source: TopologyByExample.Slices.FiniteT0.Witnesses.Batch12
section _Consolidated_015

/-!
# Finite T₀ witnesses, batch 12

The witnesses `w026`, `w027`, `w028` of the projected finite T₀ rows, each a poset code with all 23
projected values proved by kernel computation.

GENERATED by `tools/gen_finite_t0_witnesses.py`. Do not edit by hand: change the generator
and regenerate. The Python tests fail if this file is out of date.

The generator was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Witnesses

open MapSearch

/-- The witness `projected-z3-coverage-after-symmetry.json#14`, with 14 points. -/
def w026 : Code := ⟨[1, 2, 4, 8, 16, 33, 80, 130, 274, 521, 1036, 2053, 4114, 8204],
    by decide +kernel⟩

/-- The up masks of the points of `w026`. -/
def w026Ups : List ℕ := [2593, 4482, 11268, 9736, 4432, 32, 64, 128, 256, 512, 1024, 2048, 4096,
    8192]

/-- A dismantling of `w026` onto its core. -/
def w026Steps : List (ℕ × ℕ) := [(5, 0), (6, 4), (7, 1)]

theorem w026_ups : w026.upsOK w026Ups = true := by decide +kernel

theorem w026_dismantle : w026.checkDismantle w026Ups (2 ^ w026.n - 1) w026Steps
    16159 = true := by
  decide +kernel

/-- A monotone self-map of `w026` without fixed points. -/
def w026Free : List ℕ := [3, 0, 0, 2, 0, 3, 0, 0, 0, 10, 11, 9, 0, 11]

/-- The search problem `w026Aut`. -/
def w026Aut : Problem where
  n := 14
  downs := 50291912946079095713126697525414062977985485256877523632129
  ups := 50218346425403791685383745309529419995518782147595591518753
  edges := [(0, 5), (4, 6), (1, 7), (1, 8), (4, 8), (0, 9), (3, 9), (2, 10), (3, 10), (0, 11), (2,
      11), (1, 12), (4, 12), (2, 13), (3, 13)]
  strict := true
  accepted := [[0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13], [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 13,
      11, 12, 10], [0, 1, 2, 3, 4, 5, 6, 7, 12, 9, 10, 11, 8, 13], [0, 1, 2, 3, 4, 5, 6, 7, 12, 9,
      13, 11, 8, 10], [0, 1, 3, 2, 4, 5, 6, 7, 8, 11, 10, 9, 12, 13], [0, 1, 3, 2, 4, 5, 6, 7, 8,
      11, 13, 9, 12, 10], [0, 1, 3, 2, 4, 5, 6, 7, 12, 11, 10, 9, 8, 13], [0, 1, 3, 2, 4, 5, 6, 7,
      12, 11, 13, 9, 8, 10], [0, 4, 2, 3, 1, 5, 7, 6, 8, 9, 10, 11, 12, 13], [0, 4, 2, 3, 1, 5, 7,
      6, 8, 9, 13, 11, 12, 10], [0, 4, 2, 3, 1, 5, 7, 6, 12, 9, 10, 11, 8, 13], [0, 4, 2, 3, 1, 5,
      7, 6, 12, 9, 13, 11, 8, 10], [0, 4, 3, 2, 1, 5, 7, 6, 8, 11, 10, 9, 12, 13], [0, 4, 3, 2, 1,
      5, 7, 6, 8, 11, 13, 9, 12, 10], [0, 4, 3, 2, 1, 5, 7, 6, 12, 11, 10, 9, 8, 13], [0, 4, 3, 2,
      1, 5, 7, 6, 12, 11, 13, 9, 8, 10]]
  fuel := 64

theorem w026_autMatches : w026Aut.Matches w026 = true := by decide +kernel

/-- The search tree for the automorphisms of `w026`. -/
def w026AutTokens : List ℕ := [2, 0, 0, 2, 1, 1, 2, 2, 2, 2, 8, 8, 2, 10, 10, 1, 0, 1, 1, 2, 10,
    10, 1, 2, 1, 3, 2, 8, 8, 2, 10, 10, 1, 4, 1, 5, 2, 10, 10, 1, 6, 1, 7, 2, 2, 2, 2, 8, 8, 2,
    10, 10, 1, 8, 1, 9, 2, 10, 10, 1, 10, 1, 11, 2, 8, 8, 2, 10, 10, 1, 12, 1, 13, 2, 10, 10, 1,
    14, 1, 15, 2, 0, 1, 0, 0]

theorem w026_autRun : w026Aut.run w026Aut.degreeState w026AutTokens = true :=
  by decide +kernel

/-- An automorphism of `w026`. -/
def w026Moving : List ℕ := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 13, 11, 12, 10]

theorem w026_hspace : ¬AdmitsHSpaceStructure w026.Space :=
  Code.not_admitsHSpaceStructure_of_check w026_ups w026_dismantle (by decide +kernel)
    (by decide +kernel)

theorem w026_fpp : ¬FixedPointProperty w026.Space :=
  Code.not_fpp_of_not_orderFixedPointProperty
    (Code.not_orderFixedPointProperty_of_lists (g := w026Free) (by decide +kernel)
      (by decide +kernel) (by decide +kernel))

theorem w026_rigid : ¬RigidSpace w026.Space :=
  Code.not_rigidSpace_of_not_orderRigid
    (Code.not_orderRigid_of_lists (g := w026Moving) (by decide +kernel) (by decide +kernel)
      (by decide +kernel) (by decide +kernel))

theorem w026_abel : AbelianHomeomorphismGroup w026.Space :=
  Code.abelian_of_orderAutomorphismsCommute
    (MapSearch.Code.orderAutomorphismsCommute_of_run w026_autMatches w026_autRun
      rfl (by decide +kernel))

theorem w026_hfpp : HomeomorphismFixedPointProperty w026.Space :=
  Code.hfpp_of_orderAutomorphismFixedPointProperty
    (MapSearch.Code.orderAutomorphismFixedPointProperty_of_run_accepted
      w026_autMatches w026_autRun rfl (by decide +kernel))

/-- The witness `projected-z3-coverage-after-symmetry.json#14` realises the row `1053824`. -/
theorem w026_realises : w026.RealisesWord 1053824 :=
  w026.realisesWord_of 1053824 (by decide +kernel)
    (Code.iff_bit_of_false w026_rigid rfl)
    (Code.iff_bit_of_true w026_abel rfl)
    (Code.iff_bit_of_false w026_fpp rfl)
    (Code.iff_bit_of_true w026_hfpp rfl)
    (Code.iff_bit_of_false w026_hspace rfl)
    (by decide +kernel)

/-- The witness `distinct-suspensions`, with 114 points. -/
def w027 : Code := ⟨[1, 3, 4, 12, 28, 37, 69, 229, 261, 805, 1349, 4077, 4101, 8197, 28677, 32773,
    102405, 172037, 520197, 524293, 1572901, 2097157, 6815749, 10485829, 33030373, 33554437,
    67108869, 234881029, 268435461, 536870917, 1879048197, 2147483653, 6710886405, 10770972677,
    17783848965, 68685922309, 68719476741, 137438953477, 481036337157, 549755813893,
    1717986918405, 2336495763461, 4947869433861, 17523701448709, 17661173956613, 35321811046405,
    70369281056773, 264365706080261, 281477124718597, 563499709235461, 1989641722397477,
    2251799815815173, 7074406029955077, 11897283362858309, 18014398509481984, 54043195528445952,
    72057594037927936, 216172782113783808, 504403158265495552, 666532744850833408,
    1242993497154256896, 4125297258671374336, 4701758010974797824, 14501590800132997120,
    24301423589291196416, 73444702723158048768, 73877048287385616384, 147664024582223822848,
    516598906056414855168, 590385882351253061632, 1844764479363502571520, 3099143076375752081408,
    9371036061436999630848, 9444823037731837837312, 18889556003471128264704,
    66113220832167580401664, 75557953797906870829056, 236118414215474808094720,
    396678874633042745360384, 1199481176720882431688704, 1208925909686621722116096,
    3626851335892174909734912, 6044629764605890724364288, 9671555373863120228319232,
    37477221042184826954711040, 38685626317740126138007552, 77371252545408259728605184,
    270799383683748927681593344, 309485009911417061272190976, 618970019732762129996972032,
    2166395068839487473620877312, 2475880078660832542345658368, 7737125245623698710666936320,
    12418086019171542875129249792, 20503381900754182795564154880, 79189476888126741452500762624,
    79228162514354409586091360256, 158456325028618747179635310592, 554597137599940435147355062272,
    633825300114204772740899012608, 1980704062856698511831146168320,
    2693796211111305218306632318976, 5704505072279577714994893029376,
    20203452240521089835281388929024, 20361947251175846178602067427328,
    40723275541776692560813428310016, 81130257403515880389397582970880,
    304792907653556876970012230811648, 324521030747431207230327540940800,
    649670932617557954149411645816832, 2293900730029363123295847140294656,
    2596148429342976379749173462827008, 8156234842560237503183286360342528,
    13716633833222665598911936141983744], by decide +kernel⟩

/-- The up masks of the points of `w027`. -/
def w027Ups : List ℕ := [18014398509481955, 2, 18014398509481980, 2072, 16, 1125899924671136,
    9007199279910080, 16779392, 10696049115008768, 1125899906845184, 9007199254744064, 2048,
    4679521488162816, 9218305487691776, 140737488633856, 15762598696288256, 4503599627698176,
    9007199255134208, 262144, 5910974533468160, 1125899924668416, 15762598727254016,
    4503599648342016, 9007199279906816, 16777216, 4514637861093376, 9020445135208448,
    8830586978304, 1284269578125312, 9218358637494272, 140772921835520, 5911023903047680,
    1125938561548288, 4503642577043456, 9007250794348544, 34359738368, 1294468783276032,
    4690928920952832, 149808459284480, 10710892521979904, 1135795511492608, 4514594743648256,
    9020393394274304, 8796093022208, 1284229581242368, 4679521487814656, 9218305487273984,
    140737488355328, 5910974510923776, 10696049115004928, 1125899906842624, 15762598695796736,
    4503599627370496, 9007199254740992, 20769187434139309991704428541902848, 36028797018963968,
    20769187434139310442064391278952448, 37325833711646670848, 288230376151711744,
    5192296882713393019987025614340096, 10384593746083933726808827800584192,
    19342852313165223428096000, 18173039004871965875147013563088896,
    5192296858534873745390680603099136, 10384593717069710597293213787095040, 36893488147419103232,
    1298074236400643553181010474565632, 10384593746091401199394166348447744,
    19347830628222115793338368, 12331705039029070054915309366673408,
    1298074214639609865236211138822144, 10384593717076738806785297126260736,
    4722366482869645213696, 5395120955374146634857808528408576,
    10627982633276838064653767297466368, 162259277471455205061849759350784,
    18173039006005264655745452003557376, 5192296859290406265789639563411456,
    10384593717976349621771964539469824, 604462909807314587353088,
    6814889654632255113582747450343424, 1298074236394371660195949227016192,
    5192296882713344020823079823343616, 10384593746083874927812092851388416,
    19342813113834066795298816, 5205023075566812476097127279230976,
    10399865177508037074140949798453248, 10180973625587878053304760008704,
    1480662014333035321363389336256512, 10628043910345419928471967180521472,
    162300128850509780940649681387520, 6814946572068768389938921791815680,
    1298118780475121180822520450777088, 5192346376136399043741492294189056,
    10384653138191540955314187816402944, 39614081257132168796771975168,
    1492420897281197327249587392479232, 5408272829548712212810497137836032,
    172717394281096255953925811732480, 12348818322123296714680134275170304,
    1309483070035760971746094411153408, 5204973364537109922545463361273856,
    10399805524272394009878953096904704, 10141204801825835211973625643008,
    1480615901066571940948149343879168, 5395120954571344332769968842080256,
    10627982632313475302148359673872384, 162259276829213363391578010288128,
    6814889626826961262446276432101376, 12331705039020215617759928781897728,
    1298074214633706907132624082305024, 18173039004871896699856737152270336,
    5192296858534827628530496329220096, 10384593717069655257060992658440192]

/-- A dismantling of `w027` onto its core. -/
def w027Steps : List (ℕ × ℕ) := [(1, 0), (3, 2), (4, 2), (55, 54), (57, 56), (58, 56)]

theorem w027_ups : w027.upsOK w027Ups = true := by decide +kernel

theorem w027_dismantle : w027.checkDismantle w027Ups (2 ^ w027.n - 1) w027Steps
    20769187434139310045747624070348773 = true := by
  decide +kernel

/-- A monotone self-map of `w027` without fixed points. -/
def w027Free : List ℕ := [54, 54, 54, 54, 54, 54, 54, 54, 54, 54, 54, 54, 54, 54, 54, 54, 54, 54,
    54, 54, 54, 54, 54, 54, 54, 54, 54, 54, 54, 54, 54, 54, 54, 54, 54, 54, 54, 54, 54, 54, 54,
    54, 54, 54, 54, 54, 54, 54, 54, 54, 54, 54, 54, 54, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]

/-- The search problem `w027Aut`. -/
def w027Aut : Problem where
  n := 114
  downs := ofLimbs [62307562302417931542365955950641153,
      66902235595591869424607154817945085591683072,
      55373374035193249764901210941954533066336605250256896,
      401734511064747568885490523085291985284655602996307084443648,
      1355189480077590011046459541926445113, 1880231579551113163620730246862665033495609344,
      1534366262961672414093647743736186099328601438996660224,
      502168138830934461106863153856652951547961960018503027130368,
      42541786236190476467457489049382553344, 59946145339368950209380943194868848099388817408,
      49040324988232389356400930047956365429124957167538929664,
      125542034707733615276715788466054848952644778732805209194496,
      2211837007578868304645568864086596288512, 2877351297208693493309986591283168318908000108544,
      1569275550766801177431180812096703259107167926047307988992,
      31385508676933403819178947187026767204449898224422020448256,
      43556143371528315396345358230211357835264,
      46768052503479250797218222955200932977480511258624,
      62967176812327674158845821015625602279799008000631466098688,
      7846377169233350954794738122719219639840428521657057935360,
      1393796575009575994364240744160258917629952,
      2619010934124200618774678297304649175846769594204160,
      903902649902989538179008191532922426767946827121077944057856,
      1961594292308337738698728329909518695628272943755065032705,
      88855722638705027876183063891739261836214272,
      48077557867219374344199490811688044432354979095052288,
      176445417071005593030522389649746723065823348789188799496192,
      25598805514623807490019157979658230224556560490886821052476,
      2522170523636289897031845880685929431828529152,
      2407295628432873094415042688370018708090472338632556544, 52324805585634650354547163136,
      63802943797675961899382738893456540672, 68507889249886074290797726533575767645883465728,
      56702335012037887759258840004561441859928683776263061504, 1366685803371059823488633143296,
      1387714027599452171311574570932679795968, 1925357137460339879547627772787368994299503968256,
      1571191053272752552031895289585854565712487873532580069376,
      40589578008089048453392485056512, 43562789105859047902676468786567734624576,
      61384852827513805014406085831545700453774149025792,
      50217292787949966700954552369107318199423956139559863975936,
      1298080404333903334033998577926144, 1393798236443158677490823521799348003274832,
      1964258646587637492678215245885049887679820274335744,
      119726214130147567059245861572884700280350469548670976, 62308831500443208878492796277751809,
      44602176694090819982448065192179535349547156,
      47890485763562752816351460306125755585143852486361088,
      29931553532536891764811466611969516969085654137831424,
      1329227996171772135180488396186320952, 2497683462339275729022696999107226449613946885,
      2394524282630827272683080508849277784138578479055634432,
      7482888383134222941202916015851445746809875137036288,
      401734511064747568885575552138646113681861133023919493612580,
      45671926166616677678157825160526497945405620225,
      49039857307715412450341645688541625853795190778651213824,
      803469024000217233554536781473278591200800460562821218828288,
      502168138830934461108394445276944994691600527705134529021952,
      1467232928846931778722132680846889381778186829824,
      1569287406833460357294097645143920394399652512425641508864,
      6277102203067204709724723324585039798702140976865505968128,
      125542034707733615320314466725938189079178210708418638905352,
      46768052395950107549544173350150247452080008595008,
      66329571196729855004752784953082824745228555038013987487744]
  ups := ofLimbs [41538374868278621046258369143242723,
      11551786012838862787320337768510309775722938368,
      26681753066673818263582119407923450277205150836270053720064,
      174224572350361458722891443573819211513856,
      55537062218594249311676797381312311852829645996576,
      12554203470777643270749696726058507765670923100423339376640,
      130262120973600552960459497307776280644486313533025288192,
      44576990068663256857815814182197007523840,
      20461022923270670292828347277021789672913714037760,
      3138550867830356160417666860185428736676192986736642490368,
      2108713864231463069101085509358825437839976652842047897600,
      1361129489233814057733398255171027681280, 1461501644136550256622454101983775414581901885440,
      1461501637330902918203684870495214988166210519040,
      1209911359495782717229348411328360732050962227229131253219328,
      2668881150106108704405523007721832640, 747882103036076599806750855874560831848012840960,
      128730701097939739646648948192662850755887660316376432640,
      251084069415467230553431576928623580174483651660598128672768,
      680568628064520828047470612735783354368, 26254946081545084257319270318867324105543122944,
      815634833761630300591112431442304457308453887843237888, 753712055793658246745613664256,
      85278283604576008970984871711110857737, 44601490397061246283071436545298925256441856,
      6369434591723850567551879831593472628578654312875425792, 162170145146384816011785273344,
      27913787911483233330979948265887236128, 1427247692705959881058285969449495789217775616,
      1532495540865888858358347027150309441873156154117324800, 39614081257132168796771975168,
      42535295865117309113513446646382300160, 11829028877146995494527986764854473039614868193280,
      4168387871155217694734703913848840980623562033056809222144,
      11417981573549215597484880344986807144531625216,
      5363734393030631421196229851333889945142033108613758976,
      4384504911992708754630861538777415319288044060672,
      133388411876966966231510525243162911379953985057817895109120,
      2854495393389356542605639646705075271258603808,
      909919227389774851794756749220345757019895417499811840,
      140304157183766680147554981880802460896743957463040,
      1054553091544962368324412623098887959114121534284586972872832,
      730349405318079692831613825692997685369372674,
      335233399585320136389510871384319869941322210535800832,
      4489733029880533764721721044044460901907284765966336, 38685626227668133590597664,
      22300745572375996956043307526844102846971927,
      47890485785863498014882083447661472776897276579676160,
      15754293612529597759057925930828170643411731525539878404096,
      166397842840128593186255196775251972, 6359394927989869957668607330936866109136928,
      187119308752214870206146582024676649830412795772928,
      401748303524615361885215748208535104963820714954039175938048,
      20769385504545596174965969176756224, 42535295865117307932921825929507900416,
      1558828511991907734412811469544983012707645333176320,
      955443539926083604076661604159023163025627051451089038606336,
      1309483070035760971746094411153408, 2791676538219379154253525279370226474057728,
      106689619525155913028868992788288660470067447726080,
      205575081833913795015622103610051080151950078579499637669888,
      40564819207303340847894502572032, 827566716351722343142927045274060312281088,
      327376366762122253677625402528447397528828796469248,
      50216813883093446110686315385661332537744663170341450809344]
  edges := [(0, 1), (2, 3), (3, 4), (0, 5), (2, 5), (0, 6), (2, 6), (5, 7), (6, 7), (0, 8), (2,
      8), (5, 9), (8, 9), (6, 10), (8, 10), (3, 11), (7, 11), (9, 11), (10, 11), (0, 12), (2, 12),
      (0, 13), (2, 13), (12, 14), (13, 14), (0, 15), (2, 15), (12, 16), (15, 16), (13, 17), (15,
      17), (14, 18), (16, 18), (17, 18), (0, 19), (2, 19), (5, 20), (19, 20), (0, 21), (2, 21),
      (19, 22), (21, 22), (6, 23), (21, 23), (7, 24), (20, 24), (22, 24), (23, 24), (0, 25), (2,
      25), (0, 26), (2, 26), (25, 27), (26, 27), (0, 28), (2, 28), (0, 29), (2, 29), (28, 30),
      (29, 30), (0, 31), (2, 31), (28, 32), (31, 32), (25, 33), (31, 33), (26, 34), (29, 34), (27,
      35), (30, 35), (32, 35), (33, 35), (34, 35), (0, 36), (2, 36), (0, 37), (2, 37), (36, 38),
      (37, 38), (0, 39), (2, 39), (36, 40), (39, 40), (25, 41), (37, 41), (26, 42), (39, 42), (27,
      43), (38, 43), (40, 43), (41, 43), (42, 43), (28, 44), (36, 44), (12, 45), (37, 45), (13,
      46), (29, 46), (14, 47), (30, 47), (38, 47), (44, 47), (45, 47), (46, 47), (19, 48), (31,
      48), (8, 49), (39, 49), (9, 50), (20, 50), (32, 50), (40, 50), (44, 50), (48, 50), (49, 50),
      (15, 51), (21, 51), (16, 52), (22, 52), (33, 52), (41, 52), (45, 52), (48, 52), (51, 52),
      (10, 53), (17, 53), (23, 53), (34, 53), (42, 53), (46, 53), (49, 53), (51, 53), (54, 55),
      (56, 57), (57, 58), (54, 59), (56, 59), (54, 60), (56, 60), (59, 61), (60, 61), (54, 62),
      (56, 62), (59, 63), (62, 63), (60, 64), (62, 64), (57, 65), (61, 65), (63, 65), (64, 65),
      (54, 66), (56, 66), (54, 67), (56, 67), (66, 68), (67, 68), (54, 69), (56, 69), (66, 70),
      (69, 70), (67, 71), (69, 71), (68, 72), (70, 72), (71, 72), (54, 73), (56, 73), (54, 74),
      (56, 74), (73, 75), (74, 75), (54, 76), (56, 76), (73, 77), (76, 77), (74, 78), (76, 78),
      (75, 79), (77, 79), (78, 79), (54, 80), (56, 80), (66, 81), (80, 81), (59, 82), (80, 82),
      (60, 83), (67, 83), (61, 84), (68, 84), (81, 84), (82, 84), (83, 84), (54, 85), (56, 85),
      (54, 86), (56, 86), (85, 87), (86, 87), (54, 88), (56, 88), (54, 89), (56, 89), (88, 90),
      (89, 90), (54, 91), (56, 91), (88, 92), (91, 92), (85, 93), (91, 93), (86, 94), (89, 94),
      (87, 95), (90, 95), (92, 95), (93, 95), (94, 95), (54, 96), (56, 96), (54, 97), (56, 97),
      (96, 98), (97, 98), (54, 99), (56, 99), (96, 100), (99, 100), (85, 101), (97, 101), (86,
      102), (99, 102), (87, 103), (98, 103), (100, 103), (101, 103), (102, 103), (88, 104), (96,
      104), (73, 105), (97, 105), (74, 106), (89, 106), (75, 107), (90, 107), (98, 107), (104,
      107), (105, 107), (106, 107), (80, 108), (91, 108), (69, 109), (99, 109), (70, 110), (81,
      110), (92, 110), (100, 110), (104, 110), (108, 110), (109, 110), (62, 111), (76, 111), (63,
      112), (77, 112), (82, 112), (93, 112), (101, 112), (105, 112), (108, 112), (111, 112), (64,
      113), (71, 113), (78, 113), (83, 113), (94, 113), (102, 113), (106, 113), (109, 113), (111,
      113)]
  strict := true
  accepted := [[0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22,
      23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45,
      46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68,
      69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91,
      92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111,
      112, 113]]
  fuel := 64

theorem w027_autMatches : w027Aut.Matches w027 = true := by decide +kernel

/-- The search tree for the automorphisms of `w027`. -/
def w027AutTokens : List ℕ := [1, 0]

theorem w027_autRun : w027Aut.run w027Aut.degreeState w027AutTokens = true :=
  by decide +kernel

theorem w027_hspace : ¬AdmitsHSpaceStructure w027.Space :=
  Code.not_admitsHSpaceStructure_of_check w027_ups w027_dismantle (by decide +kernel)
    (by decide +kernel)

theorem w027_fpp : ¬FixedPointProperty w027.Space :=
  Code.not_fpp_of_not_orderFixedPointProperty
    (Code.not_orderFixedPointProperty_of_lists (g := w027Free) (by decide +kernel)
      (by decide +kernel) (by decide +kernel))

theorem w027_rigid : RigidSpace w027.Space :=
  Code.rigidSpace_of_orderRigid
    (MapSearch.Code.orderRigid_of_run w027_autMatches w027_autRun rfl (by decide +kernel))

theorem w027_abel : AbelianHomeomorphismGroup w027.Space :=
  Code.abelian_of_orderAutomorphismsCommute
    (MapSearch.Code.orderAutomorphismsCommute_of_run w027_autMatches w027_autRun
      rfl (by decide +kernel))

theorem w027_hfpp : HomeomorphismFixedPointProperty w027.Space :=
  Code.hfpp_of_orderAutomorphismFixedPointProperty
    (MapSearch.Code.orderAutomorphismFixedPointProperty_of_run_accepted
      w027_autMatches w027_autRun rfl (by decide +kernel))

/-- The witness `distinct-suspensions` realises the row `1053888`. -/
theorem w027_realises : w027.RealisesWord 1053888 :=
  w027.realisesWord_of 1053888 (by decide +kernel)
    (Code.iff_bit_of_true w027_rigid rfl)
    (Code.iff_bit_of_true w027_abel rfl)
    (Code.iff_bit_of_false w027_fpp rfl)
    (Code.iff_bit_of_true w027_hfpp rfl)
    (Code.iff_bit_of_false w027_hspace rfl)
    (by decide +kernel)

/-- The witness `search-9.json#61`, with 6 points. -/
def w028 : Code := ⟨[1, 2, 4, 8, 23, 47], by decide +kernel⟩

/-- The up masks of the points of `w028`. -/
def w028Ups : List ℕ := [49, 50, 52, 40, 16, 32]

/-- A dismantling of `w028` onto its core. -/
def w028Steps : List (ℕ × ℕ) := [(3, 5)]

theorem w028_ups : w028.upsOK w028Ups = true := by decide +kernel

theorem w028_dismantle : w028.checkDismantle w028Ups (2 ^ w028.n - 1) w028Steps
    55 = true := by
  decide +kernel

/-- A monotone self-map of `w028` without fixed points. -/
def w028Free : List ℕ := [1, 0, 0, 4, 5, 4]

/-- The search problem `w028Hfpp`. -/
def w028Hfpp : Problem where
  n := 6
  downs := 50853855361
  ups := 34638875825
  edges := [(0, 4), (1, 4), (2, 4), (0, 5), (1, 5), (2, 5), (3, 5)]
  strict := true
  accepted := []
  fuel := 64

theorem w028_hfppMatches : w028Hfpp.Matches w028 = true := by decide +kernel

/-- The search tree for the fixed points of the automorphisms of `w028`. -/
def w028HfppTokens : List ℕ := [0]

/-- An automorphism of `w028`. -/
def w028Moving : List ℕ := [0, 2, 1, 3, 4, 5]

/-- An automorphism of `w028`. -/
def w028G : List ℕ := [0, 2, 1, 3, 4, 5]

/-- An automorphism of `w028`. -/
def w028K : List ℕ := [1, 0, 2, 3, 4, 5]

theorem w028_hspace : ¬AdmitsHSpaceStructure w028.Space :=
  Code.not_admitsHSpaceStructure_of_check w028_ups w028_dismantle (by decide +kernel)
    (by decide +kernel)

theorem w028_fpp : ¬FixedPointProperty w028.Space :=
  Code.not_fpp_of_not_orderFixedPointProperty
    (Code.not_orderFixedPointProperty_of_lists (g := w028Free) (by decide +kernel)
      (by decide +kernel) (by decide +kernel))

theorem w028_rigid : ¬RigidSpace w028.Space :=
  Code.not_rigidSpace_of_not_orderRigid
    (Code.not_orderRigid_of_lists (g := w028Moving) (by decide +kernel) (by decide +kernel)
      (by decide +kernel) (by decide +kernel))

theorem w028_abel : ¬AbelianHomeomorphismGroup w028.Space :=
  Code.not_abelian_of_not_orderAutomorphismsCommute
    (Code.not_orderAutomorphismsCommute_of_lists (g := w028G) (k := w028K)
      (by decide +kernel) (by decide +kernel) (by decide +kernel)
      (by decide +kernel) (by decide +kernel) (by decide +kernel)
      (by decide +kernel))

theorem w028_hfpp : HomeomorphismFixedPointProperty w028.Space :=
  Code.hfpp_of_orderAutomorphismFixedPointProperty
    (MapSearch.Code.orderAutomorphismFixedPointProperty_of_run w028_hfppMatches
      (tokens := w028HfppTokens) (by decide +kernel) rfl rfl)

/-- The witness `search-9.json#61` realises the row `1056768`. -/
theorem w028_realises : w028.RealisesWord 1056768 :=
  w028.realisesWord_of 1056768 (by decide +kernel)
    (Code.iff_bit_of_false w028_rigid rfl)
    (Code.iff_bit_of_false w028_abel rfl)
    (Code.iff_bit_of_false w028_fpp rfl)
    (Code.iff_bit_of_true w028_hfpp rfl)
    (Code.iff_bit_of_false w028_hspace rfl)
    (by decide +kernel)

/-- The words of the rows realised in batch 12. -/
def batch12Words : List ℕ := [1053824, 1053888, 1056768]

theorem batch12_realised : AllRealised batch12Words :=
  .cons w026_realises.mem <|
    .cons w027_realises.mem <|
    .cons w028_realises.mem <|
    .nil

end TopologyByExample.FinitePoset.Witnesses

end

end _Consolidated_015
