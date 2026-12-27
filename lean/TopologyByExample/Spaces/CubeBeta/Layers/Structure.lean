/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CubeBeta.Layers.Core
public import TopologyByExample.Spaces.CubeBeta.Layers.Leaves
public import TopologyByExample.Theorems.DeLaVega.Traces
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.HomeomorphInvariance
public import Mathlib.Topology.DiscreteSubset
public import TopologyByExample.Spaces.LinedPoset.Collapse
public import TopologyByExample.Theorems.GenericPoints

/-!
# Size, dimension, homotopy and sobriety of the layered spaces

We estimate the size of each part and the dimension of each level,
contract the space fixing the hub, and identify generic points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CubeBeta.Layers

/-! ## Counting the joints and isolated points

The graph of a small assignment is countable. There are therefore at
most continuum many joints, and their leaves together with the hub
give the required dense set. Total assignments contribute at most two
to the continuum many points.
-/

section

open Filter Set Topology Function Cardinal

open Piece Core Leaves Cardinals

/-- The entire layered space, including the private leaves and the hub. -/
abbrev Space (P : Setup) := Leaves (joints P)

variable {P : Setup}

private def graph (p : Piece P) : Set (P.B × ZMod 2) :=
  (fun b ↦ (b, p.val b)) '' p.dom

private theorem graph_injective : Injective (graph (P := P)) := by
  intro p q he
  have h (p q : Piece P) (he : graph p = graph q) : p ≤ q := by
    have h' (b : P.B) (hb : b ∈ p.dom) : b ∈ q.dom ∧ p.val b = q.val b := by
      have hm : (b, p.val b) ∈ graph q := he ▸ mem_image_of_mem (fun b ↦ (b, p.val b)) hb
      obtain ⟨c, hc, hk⟩ := hm
      have : c = b := congrArg Prod.fst hk
      subst c
      exact ⟨hc, (congrArg Prod.snd hk).symm⟩
    exact ⟨fun _ hb ↦ (h' _ hb).1, fun _ hb ↦ (h' _ hb).2⟩
  exact le_antisymm (h _ _ he) (h _ _ he.symm)

private def level : Core P → ℤ
  | .tip _ => 0
  | .node n _ => n

theorem joint_size (P : Setup) : #(joints P) ≤ 𝔠 := by
  let A := {C : Set (P.B × ZMod 2) // C.Countable}
  have hb : #(P.B × ZMod 2) ≤ 𝔠 := by
    simp only [mk_prod, P.size, lift_id]
    exact (mul_le_mul' le_rfl (mk_le_aleph0.trans aleph0_le_continuum)).trans_eq
      continuum_mul_self
  have ha : #A ≤ 𝔠 := by
    have hu := OpenProblems.Solutions.TbeOp0080.mk_countable_subsets_le
      (D := (Set.univ : Set (P.B × ZMod 2))) ((mk_set_le _).trans hb)
    simpa [A] using hu
  let f : joints P → ℤ × A := fun x ↦ (level x.val, ⟨graph x.val.piece,
    (P.d.small _ x.property).image _⟩)
  have hi : Injective f := by
    rintro ⟨x, hx⟩ ⟨y, hy⟩ he
    have hl : level x = level y := congrArg Prod.fst he
    have hp : x.piece = y.piece := graph_injective (congrArg Subtype.val (congrArg Prod.snd he))
    obtain ⟨n, t, D, rfl⟩ := joint_form hx
    obtain ⟨m, u, E, rfl⟩ := joint_form hy
    exact Subtype.ext (congrArg₂ node hl hp)
  refine (mk_le_of_injective hi).trans ?_
  simp only [mk_prod, lift_id]
  exact (mul_le_mul' (mk_le_aleph0.trans aleph0_le_continuum) ha).trans_eq continuum_mul_self

theorem added_size (P : Setup) : #(added (joints P)) ≤ 𝔠 := by
  let f : Option (joints P × Bool) → Space P
    | none => hub
    | some ri => leaf ri.1 ri.2
  have hs : added (joints P) ⊆ range f := by
    rintro (_ | y | ⟨r, i⟩) h
    · exact ⟨none, rfl⟩
    · exact (h y rfl).elim
    exact ⟨some (r, i), rfl⟩
  refine (mk_le_mk_of_subset hs).trans (mk_range_le.trans ?_)
  simp only [mk_option, mk_prod, lift_id]
  exact (add_le_add ((mul_le_mul' (joint_size P)
    (mk_le_aleph0.trans aleph0_le_continuum)).trans_eq continuum_mul_self)
    (one_le_aleph0.trans aleph0_le_continuum)).trans_eq continuum_add_self

theorem density_small (P : Setup) : density (Space P) ≤ 𝔠 :=
  (density_le_iff aleph0_le_continuum).mpr ⟨_, dense_added, added_size P⟩

theorem top_size (P : Setup) : #P.T ≤ 2 ^ 𝔠 := by
  refine (mk_set_le _).trans ?_
  simp [mk_fintype, ZMod.card, P.size]

theorem space_size (P : Setup) : #(Space P) ≤ 2 ^ 𝔠 := by
  let f : (Option ℤ × P.T) ⊕ joints P ⊕ added (joints P) → Space P
    | .inl (none, t) => old (tip t)
    | .inl (some n, t) => old (node n (full t))
    | .inr (.inl r) => old r.val
    | .inr (.inr x) => x.val
  have hs : Surjective f := by
    intro x
    by_cases hx : x ∈ added (joints P)
    · exact ⟨.inr (.inr ⟨_, hx⟩), rfl⟩
    obtain ⟨y, rfl⟩ := not_forall_not.mp hx
    cases y with
    | tip t => exact ⟨.inl (none, t), rfl⟩
    | node n p =>
      rcases p.forms with ⟨t, D, rfl⟩ | ⟨t, rfl⟩
      · exact ⟨.inr (.inl ⟨_, cut_joint n t D⟩), rfl⟩
      exact ⟨.inl (some n, t), rfl⟩
  have hc : 𝔠 ≤ 2 ^ 𝔠 := (cantor _).le
  have he := aleph0_le_continuum.trans hc
  refine (mk_le_of_surjective hs).trans ?_
  simp only [mk_sum, mk_prod, lift_id]
  exact (add_le_add ((mul_le_mul' (mk_le_aleph0.trans he) (top_size P)).trans_eq
    (mul_eq_self he)) (((add_le_add (joint_size P) (added_size P)).trans_eq
    continuum_add_self).trans hc)).trans_eq (add_eq_self he)

end

/-! ## Countable dimension of the layered spaces

Every horizontal level has a clopen basis of cones with finite tests.
Points in the level are separated by these tests and by the domains
of the cones. The top copy has a clopen basis inherited from the cube.
All added points form one discrete subspace.
-/

section

open Set Topology Function Filter

open Piece TopologicalSpace

variable {P : Setup}

namespace Core

/-- A single horizontal level, including both kinds of pieces. -/
def row (P : Setup) (n : ℤ) := range (node (P := P) n)

theorem separate_row {n : ℤ} {p q : Piece P} (h : p ≠ q) :
    ∃ U V : Set (Core P), IsOpen U ∧ IsOpen V ∧ node n p ∈ U ∧ node n q ∈ V ∧
      ∀ r, node n r ∈ U → node n r ∈ V → False := by
  by_cases h' : p ≤ q
  · obtain ⟨F, hf, hh⟩ := test_not_le (show ¬q ≤ p from fun k ↦ h (le_antisymm h' k))
    exact ⟨_, _, cone_open n p, cyl_open q F, self_cone .., match_self hf,
      fun r hr hs ↦ hh r hs (level_cone.mp hr)⟩
  obtain ⟨F, hf, hh⟩ := test_not_le h'
  exact ⟨_, _, cyl_open p F, cone_open n q, match_self hf, self_cone ..,
    fun r hr hs ↦ hh r hr (level_cone.mp hs)⟩

theorem clopen_cone (n : ℤ) (p : Piece P) (F : Finset P.B) :
    IsClopen ((Subtype.val : row P n → Core P) ⁻¹' (cone n p ∩ cyl p F)) := by
  refine ⟨isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr ?_),
    ((cone_open _ _).inter (cyl_open _ _)).preimage continuous_subtypeVal⟩
  rintro ⟨_, ⟨q, rfl⟩⟩ hx
  by_cases hq : q ≤ p
  · have hf : ¬(F : Set P.B) ⊆ q.dom := fun h ↦ hx ⟨in_cone hq, match_of_le hq h⟩
    apply mem_of_superset (((cone_open n q).preimage continuous_subtypeVal).mem_nhds
      (x := (⟨_, mem_range_self q⟩ : row P n)) (self_cone n q))
    rintro ⟨_, ⟨r, rfl⟩⟩ hr hs
    exact hf ((Match.left hs.2).trans (dom_mono (level_cone.mp hr)))
  obtain ⟨G, hg, hh⟩ := test_not_le hq
  apply mem_of_superset (((cyl_open q G).preimage continuous_subtypeVal).mem_nhds
    (x := (⟨_, mem_range_self q⟩ : row P n)) (match_self hg))
  rintro ⟨_, ⟨r, rfl⟩⟩ hr hs
  exact hh r hr (level_cone.mp hs.1)

theorem row_zero (n : ℤ) : ZeroDimensionalSpace (row P n) := by
  refine zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mpr
    (isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) ?_)
  rintro ⟨_, ⟨p, rfl⟩⟩ U hx hu
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hu
  obtain ⟨F, hf, h⟩ := (rules hv).hor n p hx
  refine ⟨_, clopen_cone n p F, ⟨self_cone .., match_self hf⟩, ?_⟩
  rintro ⟨_, ⟨q, rfl⟩⟩ hq
  exact h _ (level_cone.mp hq.1) (Match.left hq.2)

/-- The top has a basis of clopen tests. -/
theorem top_zero : ZeroDimensionalSpace P.T := by
  refine zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mpr
    (isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) ?_)
  intro t U ht hu
  obtain ⟨F, hf⟩ := band_basis (hu.mem_nhds ht)
  exact ⟨_, ⟨band_closed .., band_open ..⟩, match_full t F, hf⟩

theorem countable_dimensional : CountableDimensionalSpace (Core P) := by
  obtain ⟨e, he⟩ := exists_surjective_nat (Option ℤ)
  let S : Option ℤ → Set (Core P)
    | none => range tip
    | some n => row P n
  refine ⟨fun i ↦ S (e i), eq_univ_of_forall ?_, fun i ↦ ?_⟩
  · rintro (⟨n, p⟩ | t)
    · obtain ⟨i, hi⟩ := he (some n)
      exact mem_iUnion.mpr ⟨i, hi.symm ▸ (show node n p ∈ S (some n) from mem_range_self p)⟩
    obtain ⟨i, hi⟩ := he none
    exact mem_iUnion.mpr ⟨i, hi.symm ▸ (show tip t ∈ S none from mem_range_self t)⟩
  change ZeroDimensionalSpace (S (e i))
  cases e i with
  | some n => exact row_zero n
  | none => exact (Homeomorph.zeroDimensionalSpace_iff tip_embedding.toHomeomorph).mp top_zero

end Core

namespace Leaves

variable {Y : Type} [TopologicalSpace Y] {R : Set Y}

theorem discrete_added : DiscreteTopology (added R) :=
  discreteTopology_subtype_iff'.mpr fun x hx ↦ ⟨{x}, added_open.mp hx,
    inter_eq_left.mpr (singleton_subset_iff.mpr hx)⟩

theorem countable_dimensional (hd : CountableDimensionalSpace Y) :
    CountableDimensionalSpace (Leaves R) := by
  obtain ⟨U, hu, he⟩ := hd.out
  let V : ℕ → Set (Leaves R)
    | 0 => added R
    | n + 1 => old '' U n
  refine ⟨V, eq_univ_of_forall fun x ↦ ?_, fun n ↦ ?_⟩
  · by_cases hx : x ∈ added R
    · exact mem_iUnion.mpr ⟨0, hx⟩
    obtain ⟨y, rfl⟩ := not_forall_not.mp hx
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hu.symm.subset (mem_univ y))
    exact mem_iUnion.mpr ⟨n + 1, mem_image_of_mem old hn⟩
  cases n with
  | zero =>
    have := discrete_added (R := R)
    exact inferInstanceAs (ZeroDimensionalSpace (added R))
  | succ n =>
    exact (Homeomorph.zeroDimensionalSpace_iff
      (old_embedding.isEmbedding.homeomorphImage (U n))).mp (he n)

end Leaves

end

/-! ## Contraction and separation in the layered spaces

Collapsing the private leaves onto their original points gives a common
specialization of the identity and the constant map to the hub. Both
homotopies fix the hub. The isolated points and the lower bounds on
levels also rule out a focal point.
-/

section

open Set Filter Topology Function

namespace Leaves

open LinedPoset

variable {Y : Type} [TopologicalSpace Y] {R : Set Y}

/-- Collapse each private leaf to its joint. -/
def collapse : C(Leaves R, Leaves R) where
  toFun
    | hub => hub
    | old y => old y
    | leaf r _ => old r.val
  continuous_toFun := continuous_def.mpr fun _ hu ↦
    ⟨hu.1, fun _ h ↦ hu.2.1 _ h, fun _ h _ ↦ h⟩

theorem unit_contraction : ContractibleSpace (Leaves R) ∧ AdmitsHSpaceStructure (Leaves R) := by
  refine contractible_hSpace_of hub ((homotopicRel_of_specializes
    (f := ContinuousMap.id _) (g := collapse) hub ?_ rfl).trans
    (homotopicRel_of_specializes (f := ContinuousMap.const _ hub) (g := collapse)
      hub ?_ rfl).symm)
  · rintro (_ | y | ⟨r, i⟩)
    · exact specializes_rfl
    · exact specializes_rfl
    exact leaf_old r i
  rintro (_ | y | ⟨r, i⟩)
  · exact specializes_rfl
  · exact hub_old y
  exact hub_old r.val

theorem t0 [T0Space Y] : T0Space (Leaves R) := by
  constructor
  intro a b h
  by_cases ha : a ∈ added R
  · exact ((h.mem_open_iff (added_open.mp ha)).mp rfl : b = a).symm
  by_cases hb : b ∈ added R
  · exact ((h.mem_open_iff (added_open.mp hb)).mpr rfl : a = b)
  obtain ⟨x, rfl⟩ := not_forall_not.mp ha
  obtain ⟨y, rfl⟩ := not_forall_not.mp hb
  exact congrArg old (inseparable_iff_eq.mp (old_embedding.isInducing.inseparable_iff.mp h))

end Leaves

namespace Core

variable {P : Setup}

theorem t0 : T0Space (Core P) := by
  constructor
  rintro (⟨n, p⟩ | t) (⟨m, q⟩ | u) h
  · have he : n = m := le_antisymm
      (not_lt.mp fun hn ↦ lt_irrefl m ((h.mem_open_iff (above_open m)).mp hn))
      (not_lt.mp fun hm ↦ lt_irrefl n ((h.mem_open_iff (above_open n)).mpr hm))
    subst m
    by_contra hn
    obtain ⟨U, _, hu, _, hp, hq, hr⟩ :=
      separate_row (n := n) (show p ≠ q from fun he ↦ hn (congrArg _ he))
    exact hr q ((h.mem_open_iff hu).mp hp) hq
  · exact (lt_irrefl n ((h.mem_open_iff (above_open n)).mpr trivial)).elim
  · exact (lt_irrefl m ((h.mem_open_iff (above_open m)).mp trivial)).elim
  exact congrArg tip (inseparable_iff_eq.mp (tip_embedding.isInducing.inseparable_iff.mp h))

end Core

open Leaves Core Piece

theorem not_focal (P : Setup) [Nonempty P.T] : ¬HasFocalPoint (Space P) := by
  intro h
  obtain ⟨t⟩ := ‹Nonempty P.T›
  obtain ⟨D, hd, _⟩ := P.d.extend _ countable_empty
  obtain ⟨x, hx⟩ := h.out
  by_cases h' : x ∈ added (joints P)
  · exact h' (tip t) ((hx (old (tip t))).mem_open (added_open.mp h') rfl)
  obtain ⟨y, rfl⟩ := not_forall_not.mp h'
  have hy : ∃ k, Above k y := by
    cases y with
    | tip _ => exact ⟨0, trivial⟩
    | node n _ => exact ⟨n - 1, show n - 1 < n by omega⟩
  obtain ⟨k, hk⟩ := hy
  exact lt_irrefl k ((hx (old (node k (cut t ⟨D, hd⟩)))).mem_open
    (isOpen_grow (above_open k)) hk)

end

/-! ## Generic points of irreducible closed sets in the core

Disjoint coordinate tests force all points in an irreducible set to be
compatible. In the crossing case such sets cannot meet distinct levels.
In the fibre case an included top point is generic. In its absence one
may add a whole level to the open complement.
-/

section

open Set Filter Topology Function

namespace Core

open Piece

variable {P : Setup} {S : Set (Core P)} {x y : Core P}

theorem compatible (hi : IsIrreducible S) (hx : x ∈ S) (hy : y ∈ S) :
    ¬x.piece.Clash y.piece := by
  rintro ⟨b, hbx, hby, hn⟩
  have hp : x ∈ cyl x.piece {b} := match_self (by simpa)
  have hq : y ∈ cyl y.piece {b} := match_self (by simpa)
  obtain ⟨z, _, hz, hz'⟩ := hi.2 _ _ (cyl_open ..) (cyl_open ..) ⟨_, hx, hp⟩ ⟨_, hy, hq⟩
  exact hn ((Match.trans (Match.symm hz) hz') b (Finset.mem_singleton_self _)).2.2

theorem cross_bounded (hs : P.style = .cross) (hi : IsIrreducible S)
    {n : ℤ} {p : Piece P} (hx : node n p ∈ S) (hy : y ∈ S) : ¬Above n y := by
  intro ha
  obtain ⟨z, hz, hu, hv⟩ := hi.2 _ _ (cone_open n p) (above_open n)
    ⟨_, hx, self_cone ..⟩ ⟨_, hy, ha⟩
  exact compatible hi hz hx ((above_cone hu hv).2 hs)

private theorem tip_generic (hi : IsIrreducible S) (hc : IsClosed S)
    {t : P.T} (ht : tip t ∈ S) : IsGenericPoint (tip t) S := by
  refine Subset.antisymm (closure_minimal (singleton_subset_iff.mpr ht) hc) ?_
  rintro (⟨n, p⟩ | u) hx
  · have hp : p ≤ full t := compatible_full.mp (compatible hi hx ht)
    refine specializes_iff_mem_closure.mp (specializes_iff_forall_open.mpr fun U ho hy ↦ ?_)
    cases hs : P.style with
    | fiber => exact (rules ho).fiber hs n p hy t hp
    | cross => exact (cross_bounded hs hi hx ht trivial).elim
  have hp : full u ≤ full t := compatible_full.mp (compatible hi hx ht)
  have he := full_injective (full_maximal hp)
  exact subset_closure (congrArg tip he.symm)

private theorem open_with_row (hs : P.style = .fiber) (hc : IsClosed S)
    (ht : ∀ t, tip t ∉ S) (n : ℤ) : IsOpen (Sᶜ ∪ row P n) := by
  have h := rules hc.isOpen_compl
  refine ⟨?_, fun h' ↦ (by cases hs.symm.trans h'), fun _ _ _ _ t _ ↦ .inl (ht t), ?_⟩
  · intro m q hq
    rcases hq with hq | ⟨r, hr⟩
    · obtain ⟨F, hf, hk⟩ := h.hor m q hq
      exact ⟨F, hf, fun r h' h'' ↦ .inl (hk r h' h'')⟩
    obtain ⟨rfl, rfl⟩ := node.inj hr
    exact ⟨∅, by simp, fun r _ _ ↦ .inr (mem_range_self r)⟩
  intro t _
  obtain ⟨F, k, φ, hu, hv⟩ := h.top _ (ht t)
  exact ⟨F, k, φ, fun _ h' ↦ .inl (hu _ h'), fun m hm p hp ha ↦ .inl (hv m hm p hp ha)⟩

private theorem single_row (hi : IsIrreducible S) (hc : IsClosed S) (ht : ∀ t, tip t ∉ S)
    {n : ℤ} {p : Piece P} (hx : node n p ∈ S) : S ⊆ row P n := by
  rintro (⟨m, q⟩ | t) hy
  · suffices h : m = n by
      subst m
      exact mem_range_self q
    cases hs : P.style with
    | cross =>
      exact le_antisymm (not_lt.mp (cross_bounded hs hi hx hy))
        (not_lt.mp (cross_bounded hs hi hy hx))
    | fiber =>
      obtain ⟨z, hz, hu, hv⟩ := hi.2 _ _ (open_with_row hs hc ht n) (open_with_row hs hc ht m)
        ⟨_, hx, .inr (mem_range_self p)⟩ ⟨_, hy, .inr (mem_range_self q)⟩
      obtain ⟨r, rfl⟩ := hu.resolve_left fun h ↦ h hz
      obtain ⟨_, he⟩ := hv.resolve_left fun h ↦ h hz
      exact (node.inj he).1
  exact (ht _ hy).elim

theorem quasi_sober : QuasiSober (Core P) := by
  constructor
  intro S hi hc
  by_cases ht : ∃ t, tip t ∈ S
  · obtain ⟨t, h⟩ := ht
    exact ⟨_, tip_generic hi hc h⟩
  push Not at ht
  obtain ⟨x, hx⟩ := hi.1
  cases x with
  | tip t => exact (ht t hx).elim
  | node n p =>
    have h := single_row hi hc ht hx
    refine ⟨_, Subset.antisymm (closure_minimal (singleton_subset_iff.mpr hx) hc)
      (Subset.trans ?_ subset_closure)⟩
    intro y hy
    obtain ⟨q, rfl⟩ := h hy
    by_cases he : p = q
    · exact congrArg _ he.symm
    obtain ⟨U, V, hu, hv, hp, hq, he⟩ := separate_row (n := n) he
    obtain ⟨z, hz, hzu, hzv⟩ := hi.2 U V hu hv ⟨_, hx, hp⟩ ⟨_, hy, hq⟩
    obtain ⟨r, rfl⟩ := h hz
    exact (he _ hzu hzv).elim

end Core

end

end TopologyByExample.CubeBeta.Layers
