/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Slices.FiniteT0.Aspherical.BouquetHomology
public import TopologyByExample.Slices.FiniteT0.HomologyCertificatesPart02
public import TopologyByExample.Slices.FiniteT0.PromotedCorePart02
public import TopologyByExample.Slices.FiniteT0.PromotedCorePart07
public import TopologyByExample.Theorems.AlgebraicTopology.AsphericalGroups

/-!
# `TopologyByExample.Slices.FiniteT0.Pi1CertificatesPart02`

Consolidated from 2 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Wip.FiniteT0ReducedFreeObstruction
section _Consolidated_001

/-!
# Detecting higher homology in spaces with free fundamental group

An aspherical finite T₀ space with free fundamental group has no homology above degree one.
An integral homology certificate can exhibit a surviving class directly by giving a free
block or a pair with a nonunit coefficient at level three or higher.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.GroupCert

theorem Pres.isFreeGroup_of_rels_eq_nil (P : Pres) (h : P.rels = []) : IsFreeGroup P.Group := by
  let f : P.Group →* FreeGroup (Fin P.gens) :=
    PresentedGroup.toGroup (f := FreeGroup.of) (by
      rintro _ ⟨r, hr, rfl⟩
      simp [h] at hr)
  have hz : ∀ u, f (PresentedGroup.mk P.relSet u) = u := fun u => by
    simp only [f, PresentedGroup.toGroup, PresentedGroup.mk]
    exact congrFun (congrArg DFunLike.coe (FreeGroup.lift_of_eq_id _)) u
  suffices Function.Bijective f from IsFreeGroup.ofMulEquiv (MulEquiv.ofBijective f this).symm
  refine ⟨?_, fun y ↦ ⟨_, hz y⟩⟩
  intro x y hxy
  induction x using PresentedGroup.induction_on with
  | H z =>
    induction y using PresentedGroup.induction_on with
    | H z' =>
      rw [hz, hz] at hxy
      rw [hxy]

end TopologyByExample.GroupCert

namespace TopologyByExample.FinitePoset.HomologyCert

open Code OrderHomologyR

theorem aspherical_iff_false_of_free_of_higher {c : Code} {C : Cert} {T : ℕ}
    {x : c.Space} {P : GroupCert.Pres} (hc : PathConnectedSpace c.Space)
    (e : FundamentalGroup c.Space x ≃* P.Group) (hr : P.rels = [])
    (h : C.Sound c T) {n : ℕ} (hb : C.blocks.any (Block.badAt (n + 3)) = true) :
    AsphericalSpace c.Space ↔ false = true := by
  refine iff_of_false (fun ha ↦ ?_) Bool.false_ne_true
  have := P.isFreeGroup_of_rels_eq_nil hr
  have free (y : c.Space) : IsFreeGroup (FundamentalGroup c.Space y) :=
    IsFreeGroup.ofMulEquiv (e.symm.trans
      (FundamentalGroup.fundamentalGroupMulEquivOfPathConnected x y))
  have hex := (subsingleton_singularHomology_succ_iff ℤ (P := c.Space) (n + 1)).mp
    ((homology_of_aspherical_free free).2 (n + 2) (by omega)).1
  rcases exists_bad hb with ⟨a, hB⟩ | ⟨v, a, b, hB, hv⟩
  · obtain ⟨hz, hnot⟩ := not_exact_of_free (R := ℤ) h hB
    exact hnot (hex hz)
  · obtain ⟨hz, -, hu⟩ := not_mem_range_of_pair (R := ℤ) h hB
    exact hv (Int.isUnit_iff.mp (hu (hex hz)))

end TopologyByExample.FinitePoset.HomologyCert

end

end _Consolidated_001

-- Source: TopologyByExample.Wip.FiniteT0WedgeGroup
section _Consolidated_002

/-!
# The fundamental group of an open wedge of upper set spaces

Each strict edge belongs to exactly one summand. Map its holonomy label
into the corresponding factor of the free product. Every strict triangle
is contained in one summand, so the labelling still satisfies the cocycle
condition. Van Kampen identifies its holonomy with the required isomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section


open Set Function Monoid

namespace TopologyByExample.Wedge.IsOpenWedge

open FinitePoset.EdgePath AsphericalUnion

variable {X : Type} [PartialOrder X] [TopologicalSpace X] [Topology.IsUpperSet X]
  {A B : Set X} {p : X}

private theorem labels [PathConnectedSpace X] (x : X) :
    ∃ (l : Edge X → FundamentalGroup X x) (h : IsCocycle l),
      Bijective (loopHom (holonomy h) x) := by
  classical
  let T := (nonempty_rootedTree x).some
  let e := (fundamentalGroupMulEquiv T).symm
  refine ⟨_, isCocycle_mapLabel e.toMonoidHom (isCocycle_gen T), ?_⟩
  rw [loopHom_holonomy_mapLabel _ (isCocycle_gen T)]
  exact e.bijective.comp (fundamentalGroupMulEquiv T).bijective

private theorem patch {G : Type} [Group G] (h : IsOpenWedge A B p)
    {l : Edge A → G} {r : Edge B → G} (hl : IsCocycle l) (hr : IsCocycle r) :
    ∃ L : Edge X → G, IsCocycle L ∧ pullLabel (OrderEmbedding.subtype (· ∈ A)) L = l ∧
      pullLabel (OrderEmbedding.subtype (· ∈ B)) L = r := by
  classical
  have u := Topology.IsUpperSet.isOpen_iff_isUpperSet.mp h.isOpen_left
  have v := Topology.IsUpperSet.isOpen_iff_isUpperSet.mp h.isOpen_right
  let L : Edge X → G := fun ⟨(a, b), hab⟩ ↦
    if e : a ∈ A then l ⟨(⟨a, e⟩, ⟨b, u hab.le e⟩), hab⟩
    else
      let k := h.mem_right_of_notMem_left e
      r ⟨(⟨a, k⟩, ⟨b, v hab.le k⟩), hab⟩
  have left : pullLabel (OrderEmbedding.subtype (· ∈ A)) L = l := by
    funext ⟨⟨a, b⟩, hab⟩
    exact dite_eq_left a.property
  have right : pullLabel (OrderEmbedding.subtype (· ∈ B)) L = r := by
    funext ⟨⟨a, b⟩, hab⟩
    have hn : a.val ∉ A := fun ha ↦ hab.ne (Subtype.ext
      ((h.eq_of_mem_of_mem ha a.property).trans
        (h.eq_of_mem_of_mem (u (show a.val ≤ b.val from hab.le) ha) b.property).symm))
    exact dite_eq_right hn
  refine ⟨L, ?_, left, right⟩
  intro a b c hab hbc
  by_cases e : a ∈ A
  · rw [← left] at hl
    exact hl ⟨a, e⟩ ⟨b, u hab.le e⟩ ⟨c, u (hab.trans hbc).le e⟩ hab hbc
  · rw [← right] at hr
    have k := h.mem_right_of_notMem_left e
    exact hr ⟨a, k⟩ ⟨b, v hab.le k⟩ ⟨c, v (hab.trans hbc).le k⟩ hab hbc

private theorem restrictHolonomy {G H : Type} [Group G] [Group H]
    {L : Edge X → G} (hL : IsCocycle L) {l : Edge A → H} (hl : IsCocycle l)
    (f : H →* G) (a : A)
    (he : pullLabel (OrderEmbedding.subtype (· ∈ A)) L = mapLabel f l) :
    (loopHom (holonomy hL) a.val).comp (FundamentalGroup.map (incl A) a) =
      f.comp (loopHom (holonomy hl) a) := by
  refine (loopHom_holonomy_pullLabel (OrderEmbedding.subtype (· ∈ A)) hL a).symm.trans ?_
  refine Eq.trans ?_ (loopHom_holonomy_mapLabel f hl a)
  exact congrArg (fun k ↦ loopHom k a) (by
    exact (show ∀ {u v : Edge A → G}, u = v → ∀ (hu : IsCocycle u) (hv : IsCocycle v),
      holonomy hu = holonomy hv from by rintro _ _ rfl _ _; rfl) he _ _)

/-- The two open subspaces, indexed for the amalgamated product. -/
def sides (A B : Set X) : Bool → Set X := fun i ↦ bif i then B else A

omit [PartialOrder X] [Topology.IsUpperSet X] in
theorem mem_sides (h : IsOpenWedge A B p) : ∀ i, p ∈ sides A B i
  | false => h.mem_left
  | true => h.mem_right

/-- The pair of groups with trivial amalgamating subgroup. -/
noncomputable def trivialBase (h : IsOpenWedge A B p) (i : Bool) :
    Unit →* FundamentalGroup (sides A B i) ⟨p, h.mem_sides i⟩ := 1

variable [PathConnectedSpace A] [PathConnectedSpace B]

/-- The fundamental group of an open wedge is the free product of its two groups. -/
theorem wedgeGroup (h : IsOpenWedge A B p) :
    Nonempty (FundamentalGroup X p ≃* PushoutI h.trivialBase) := by
  obtain ⟨l, hl, bl⟩ := labels (⟨p, h.mem_left⟩ : A)
  obtain ⟨r, hr, br⟩ := labels (⟨p, h.mem_right⟩ : B)
  let f := PushoutI.of (φ := h.trivialBase) false
  let g := PushoutI.of (φ := h.trivialBase) true
  obtain ⟨L, hL, e, d⟩ := patch h (isCocycle_mapLabel f hl) (isCocycle_mapLabel g hr)
  constructor
  refine pushoutMulEquiv (sides A B) (fun i ↦ ?_) h.union_eq h.mem_sides ?_
    (loopHom (holonomy hL) p)
    (fun i ↦ Bool.rec (motive := fun j ↦ FundamentalGroup (sides A B j)
      ⟨p, h.mem_sides j⟩ ≃* FundamentalGroup (sides A B j) ⟨p, h.mem_sides j⟩)
      (MulEquiv.ofBijective _ bl) (MulEquiv.ofBijective _ br) i) ?_ ?_
  · cases i
    · exact h.isOpen_left
    · exact h.isOpen_right
  · intro x
    obtain ⟨γ, a, b⟩ := h.route x
    exact ⟨γ, fun i ↦ by cases i <;> assumption⟩
  · rintro (_ | _)
    · exact restrictHolonomy hL hl f ⟨p, h.mem_left⟩ e
    · exact restrictHolonomy hL hr g ⟨p, h.mem_right⟩ d
  · exact MonoidHom.ext fun x ↦ by rw [Subsingleton.elim x 1, map_one, map_one]

assert_standard_axioms wedgeGroup

open CWComplexes GroupTheory.PushoutI

private theorem noTorsion {Y : Type} [TopologicalSpace Y]
    (hy : TorsionFreeFundamentalGroupSpace Y) (x : Y) :
    IsMulTorsionFree (FundamentalGroup Y x) := by
  rw [isMulTorsionFree_iff_not_isOfFinOrder]
  intro g hne hfin
  obtain ⟨n, hn, hp⟩ := isOfFinOrder_iff_pow_eq_one.mp hfin
  exact hne (hy.out x g n hn.ne' hp)

theorem torsionFree_iff [PathConnectedSpace X] (h : IsOpenWedge A B p) :
    TorsionFreeFundamentalGroupSpace X ↔
      TorsionFreeFundamentalGroupSpace A ∧ TorsionFreeFundamentalGroupSpace B := by
  refine ⟨fun hx ↦ ⟨h.torsionFree_left hx, h.symm.torsionFree_left hx⟩, ?_⟩
  rintro ⟨ha, hb⟩
  have : ∀ i, IsMulTorsionFree (FundamentalGroup (sides A B i) ⟨p, h.mem_sides i⟩) := by
    rintro (_ | _)
    · exact noTorsion ha _
    · exact noTorsion hb _
  have : IsMulTorsionFree (PushoutI h.trivialBase) :=
    GroupTheory.PushoutI.isMulTorsionFree (fun _ ↦ injective_of_subsingleton _)
  obtain ⟨e⟩ := h.wedgeGroup
  constructor
  intro x g n hn hg
  let f := (FundamentalGroup.fundamentalGroupMulEquivOfPathConnected x p).trans e
  apply f.injective
  rw [map_one]
  exact (pow_eq_one_iff_left hn).mp (by rw [← map_pow, hg, map_one])

private theorem movingLoop {Y : Type} [TopologicalSpace Y] [PathConnectedSpace Y]
    (hy : ¬ AbelianFundamentalGroupSpace Y) (x : Y) : ∃ g : FundamentalGroup Y x, g ≠ 1 := by
  by_contra! h
  apply hy
  constructor
  intro y a b
  let e := FundamentalGroup.fundamentalGroupMulEquivOfPathConnected y x
  exact e.injective ((h _).trans (h _).symm)

theorem not_finite_of_nonabelian (h : IsOpenWedge A B p)
    (ha : ¬ AbelianFundamentalGroupSpace A) (hb : ¬ AbelianFundamentalGroupSpace B) :
    ¬ FiniteFundamentalGroupSpace X := by
  intro hf
  obtain ⟨e⟩ := h.wedgeGroup
  have := hf.out p
  have : Finite (PushoutI h.trivialBase) := Finite.of_surjective e e.surjective
  obtain ⟨a, ha'⟩ := movingLoop ha ⟨p, h.mem_left⟩
  obtain ⟨b, hb'⟩ := movingLoop hb ⟨p, h.mem_right⟩
  have red : IsReducedList h.trivialBase [⟨false, a⟩, ⟨true, b⟩] := by
    constructor
    · intro z hz
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl
      · exact fun ⟨x, hx⟩ ↦ ha' hx.symm
      · exact fun ⟨x, hx⟩ ↦ hb' hx.symm
    · simp
  exact listProd_pow_ne_one (m := []) (fun _ ↦ injective_of_subsingleton _) red
    Bool.false_ne_true (orderOf_pos _).ne' (pow_orderOf_eq_one _)

assert_standard_axioms torsionFree_iff
assert_standard_axioms not_finite_of_nonabelian

end TopologyByExample.Wedge.IsOpenWedge

end

end _Consolidated_002
