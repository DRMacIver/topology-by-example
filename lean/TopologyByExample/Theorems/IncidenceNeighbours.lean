/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.Irreducible
public import Mathlib.Topology.Separation.Basic
import all TopologyByExample.Spaces.NoncompactIncidence
public import TopologyByExample.Spaces.SparseTwin036
import all TopologyByExample.Spaces.SparseTwin036
import all TopologyByExample.Spaces.SparseTwin037

/-!
# `TopologyByExample.Theorems.IncidenceNeighbours`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.SquareGrid
section _Consolidated_001

/-!
# Recognizing rows and columns in a topological square

Call two points neighbours if they belong to a common minimal infinite
irreducible closed set. Suppose each point has only finitely many exceptions
to this relation. In the square, two points then lie on a common row or
column precisely when they have infinitely many common neighbours.

Indeed, a closed irreducible subset of a product is a rectangle, so a minimal
infinite one lies on a single line. Two points differing in both coordinates
can therefore have at most two common neighbours. Conversely, a row or column
inherits the neighbour relation of the factor.

Thus each homeomorphism of the square preserves the grid. Its action on one
row determines whether it preserves or exchanges the two directions.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

open Set

namespace TopologyByExample.HomeoGroups

variable {X : Type} [TopologicalSpace X]

/-- Two points are neighbours if they share a minimal infinite closed irreducible set. -/
@[expose] public def Neighbours (x y : X) : Prop :=
  ∃ B : Set X, IsClosed B ∧ IsPreirreducible B ∧ B.Infinite ∧
    (∀ C : Set X, IsClosed C → IsPreirreducible C → C.Infinite → C ⊆ B → B ⊆ C) ∧
    x ∈ B ∧ y ∈ B

private theorem Neighbours.image {Y : Type} [TopologicalSpace Y]
    {x y : X} (h : Neighbours x y) {f : X → Y} {g : Y → X}
    (hf : Continuous f) (hc : IsClosedMap f) (hg : Continuous g)
    (hinv : Function.LeftInverse g f) : Neighbours (f x) (f y) := by
  obtain ⟨B, hb, hir, hi, hmin, hx, hy⟩ := h
  refine ⟨f '' B, hc B hb, hir.image _ hf.continuousOn, hi.image hinv.injective.injOn, ?_,
    mem_image_of_mem _ hx, mem_image_of_mem _ hy⟩
  intro C hC hp hci hsub
  have he : g '' C = f ⁻¹' C := by
    ext z
    constructor
    · rintro ⟨w, hw, rfl⟩
      obtain ⟨v, _, rfl⟩ := hsub hw
      simpa [hinv v] using hw
    · exact fun hz ↦ ⟨f z, hz, hinv z⟩
  apply image_subset_iff.mpr
  apply hmin _ (hC.preimage hf)
  · rw [← he]
    exact hp.image _ hg.continuousOn
  · intro hfin
    apply hci
    apply (hfin.image f).subset
    intro z hz
    obtain ⟨v, _, rfl⟩ := hsub hz
    exact ⟨v, hz, rfl⟩
  · intro z hz
    obtain ⟨v, hv, heq⟩ := hsub hz
    exact hinv.injective heq ▸ hv

private def Aligned (p q : X × X) : Prop := p.1 = q.1 ∨ p.2 = q.2

private theorem rectangle {B : Set (X × X)} (hB : IsClosed B) (hir : IsPreirreducible B)
    {p q : X × X} (hp : p ∈ B) (hq : q ∈ B) : (p.1, q.2) ∈ B := by
  by_contra hn
  obtain ⟨U, V, hu, hv, hx, hy, hd⟩ :=
    isOpen_prod_iff.mp hB.isOpen_compl p.1 q.2 hn
  obtain ⟨z, hz, h1, h2⟩ := hir _ _ (hu.preimage continuous_fst)
    (hv.preimage continuous_snd) ⟨p, hp, hx⟩ ⟨q, hq, hy⟩
  exact hd (show z ∈ U ×ˢ V from ⟨h1, h2⟩) hz

variable [T1Space X]

private theorem aligned_of_neighbours {p q : X × X} (h : Neighbours p q) : Aligned p q := by
  obtain ⟨B, hb, hir, _, hmin, hp, hq⟩ := h
  by_cases h1 : p.1 = q.1
  · exact Or.inl h1
  let f : X × X → X × X := fun z ↦ (z.1, p.2)
  have hsub : closure (f '' B) ⊆ B := by
    apply closure_minimal _ hb
    rintro _ ⟨z, hz, rfl⟩
    exact rectangle hb hir hz hp
  have hc : IsPreirreducible (closure (f '' B)) :=
    (hir.image f (continuous_fst.prodMk continuous_const).continuousOn).closure
  have hi : (closure (f '' B)).Infinite := by
    intro hfin
    have he := hfin.isDiscrete.subsingleton_of_isPreirreducible hc
      (subset_closure (mem_image_of_mem f hp)) (subset_closure (mem_image_of_mem f hq))
    have heq := congrArg Prod.fst he
    exact h1 heq
  have hs : closure (f '' B) ⊆ Prod.snd ⁻¹' {p.2} := by
    apply closure_minimal _ (isClosed_singleton.preimage continuous_snd)
    rintro _ ⟨z, _, rfl⟩
    exact rfl
  exact Or.inr (show q.2 = p.2 from hs (hmin _ isClosed_closure hc hi hsub hq)).symm

private theorem aligned_of_common {p q : X × X}
    (h : {z | Neighbours p z ∧ Neighbours q z}.Infinite) : Aligned p q := by
  by_contra hn
  obtain ⟨hf, hs⟩ := not_or.mp hn
  apply h
  apply ((finite_singleton (p.1, q.2)).insert (q.1, p.2)).subset
  rintro z ⟨hp, hq⟩
  rcases aligned_of_neighbours hp with h1 | h1 <;>
    rcases aligned_of_neighbours hq with h2 | h2
  · exact (hf (h1.trans h2.symm)).elim
  · exact Or.inr (Prod.ext h1.symm h2.symm)
  · exact Or.inl (Prod.ext h2.symm h1.symm)
  · exact (hs (h1.trans h2.symm)).elim

variable [Infinite X]

private theorem common_of_aligned (h : ∀ x : X, {y | ¬ Neighbours x y}.Finite)
    {p q : X × X} (hpq : Aligned p q) :
    {z | Neighbours p z ∧ Neighbours q z}.Infinite := by
  obtain ⟨x, y⟩ := p
  obtain ⟨u, v⟩ := q
  change x = u ∨ y = v at hpq
  rcases hpq with rfl | rfl
  · have hi := ((h y).union (h v)).infinite_compl
    apply (hi.image (f := fun t ↦ (x, t)) (fun a _ b _ e ↦ congrArg Prod.snd e)).mono
    rintro _ ⟨t, ht, rfl⟩
    have hn : Neighbours y t ∧ Neighbours v t := by simpa using ht
    exact ⟨hn.1.image (continuous_const.prodMk continuous_id) (isClosedMap_prodMk_left x)
      continuous_snd (fun _ ↦ rfl), hn.2.image (continuous_const.prodMk continuous_id)
      (isClosedMap_prodMk_left x) continuous_snd (fun _ ↦ rfl)⟩
  · have hi := ((h x).union (h u)).infinite_compl
    apply (hi.image (f := fun t ↦ (t, y)) (fun a _ b _ e ↦ congrArg Prod.fst e)).mono
    rintro _ ⟨t, ht, rfl⟩
    have hn : Neighbours x t ∧ Neighbours u t := by simpa using ht
    exact ⟨hn.1.image (continuous_id.prodMk continuous_const) (isClosedMap_prodMk_right y)
      continuous_fst (fun _ ↦ rfl), hn.2.image (continuous_id.prodMk continuous_const)
      (isClosedMap_prodMk_right y) continuous_fst (fun _ ↦ rfl)⟩

private theorem preserves_grid (h : ∀ x : X, {y | ¬ Neighbours x y}.Finite)
    (e : X × X ≃ₜ X × X) {p q : X × X} (hpq : Aligned p q) : Aligned (e p) (e q) := by
  apply aligned_of_common
  apply ((common_of_aligned h hpq).image e.injective.injOn).mono
  rintro _ ⟨z, ⟨hp, hq⟩, rfl⟩
  exact ⟨hp.image e.continuous e.isClosedMap e.symm.continuous e.symm_apply_apply,
    hq.image e.continuous e.isClosedMap e.symm.continuous e.symm_apply_apply⟩

private theorem split_grid (h : ∀ x : X, {y | ¬ Neighbours x y}.Finite)
    (e : X × X ≃ₜ X × X) {a b : X} (hab : a ≠ b)
    (hdir : (e (a, a)).2 = (e (b, a)).2) :
    ∃ f g : X ≃ₜ X, e = f.prodCongr g := by
  have hne : (e (a, a)).1 ≠ (e (b, a)).1 := fun he ↦
    hab (congrArg Prod.fst (e.injective (Prod.ext he hdir)))
  have row (x : X) : (e (x, a)).2 = (e (a, a)).2 := by
    rcases preserves_grid h e (p := (x, a)) (q := (a, a)) (Or.inr rfl) with hx | hx
    · rcases preserves_grid h e (p := (x, a)) (q := (b, a)) (Or.inr rfl) with hy | hy
      · exact (hne (hx.symm.trans hy)).elim
      · exact hy.trans hdir.symm
    · exact hx
  let f (x : X) := (e (x, a)).1
  let g (y : X) := (e (a, y)).2
  have hfi : Function.Injective f := by
    intro u v huv
    have he := e.injective (show e (u, a) = e (v, a) from
      Prod.ext huv ((row u).trans (row v).symm))
    exact congrArg Prod.fst he
  have fst (x y : X) : (e (x, y)).1 = f x := by
    by_cases hy : y = a
    · subst y
      rfl
    rcases preserves_grid h e (p := (x, y)) (q := (x, a)) (Or.inl rfl) with hx | hx
    · exact hx
    obtain ⟨z, hz⟩ := exists_ne x
    have hcross : Aligned (e (x, y)) (e (z, a)) :=
      Or.inr (hx.trans ((row x).trans (row z).symm))
    have he := preserves_grid h e.symm hcross
    rw [Homeomorph.symm_apply_apply, Homeomorph.symm_apply_apply] at he
    exact (he.elim (fun h ↦ hz h.symm) hy).elim
  have snd (x y : X) : (e (x, y)).2 = g y := by
    rcases preserves_grid h e (p := (x, y)) (q := (a, y)) (Or.inr rfl) with he | he
    · have hx := hfi (((fst x y).symm.trans he).trans (fst a y))
      subst x
      rfl
    · exact he
  have inv (x y : X) : e.symm (f x, g y) = (x, y) := by
    rw [← show e (x, y) = (f x, g y) from Prod.ext (fst x y) (snd x y)]
    exact e.symm_apply_apply _
  have hf (x : X) : f (e.symm (x, g a)).1 = x := by
    rw [← fst _ (e.symm (x, g a)).2, Prod.mk.eta, Homeomorph.apply_symm_apply]
  have hg (y : X) : g (e.symm (f a, y)).2 = y := by
    rw [← snd (e.symm (f a, y)).1 _, Prod.mk.eta, Homeomorph.apply_symm_apply]
  let F : X ≃ₜ X :=
    { toFun := f
      invFun := fun x ↦ (e.symm (x, g a)).1
      left_inv := fun x ↦ congrArg Prod.fst (inv x a)
      right_inv := hf
      continuous_toFun := (e.continuous.comp (continuous_id.prodMk continuous_const)).fst
      continuous_invFun := (e.symm.continuous.comp (continuous_id.prodMk continuous_const)).fst }
  let G : X ≃ₜ X :=
    { toFun := g
      invFun := fun y ↦ (e.symm (f a, y)).2
      left_inv := fun y ↦ congrArg Prod.snd (inv a y)
      right_inv := hg
      continuous_toFun := (e.continuous.comp (continuous_const.prodMk continuous_id)).snd
      continuous_invFun := (e.symm.continuous.comp (continuous_const.prodMk continuous_id)).snd }
  refine ⟨F, G, Homeomorph.ext ?_⟩
  rintro ⟨x, y⟩
  exact Prod.ext (fst x y) (snd x y)

/-- If each point has cofinitely many neighbours, every homeomorphism of the square
acts separately on the factors, possibly followed by interchanging them. -/
public theorem square_rigid (h : ∀ x : X, {y | ¬ Neighbours x y}.Finite)
    (e : X × X ≃ₜ X × X) :
    ∃ f g : X ≃ₜ X, e = f.prodCongr g ∨
      e = (f.prodCongr g).trans (Homeomorph.prodComm X X) := by
  obtain ⟨a, b, hab⟩ := exists_pair_ne X
  rcases preserves_grid h e (p := (a, a)) (q := (b, a)) (Or.inr rfl) with he | he
  · obtain ⟨f, g, hfg⟩ := split_grid h (e.trans (Homeomorph.prodComm X X)) hab he
    refine ⟨f, g, Or.inr ?_⟩
    rw [← hfg]
    exact Homeomorph.ext fun _ ↦ rfl
  · obtain ⟨f, g, hfg⟩ := split_grid h e hab he
    exact ⟨f, g, Or.inl hfg⟩

end TopologyByExample.HomeoGroups

end _Consolidated_001

-- Source: TopologyByExample.Theorems.IncidenceNeighbours
section _Consolidated_002

/-!
# Common blocks in the two incidence topologies

Two group points lie in a common block whenever their difference occurs in the
label set. Since the multiplicities distinguish inverse pairs, at most one
inverse pair can have multiplicity zero. For either topology, each block is
minimal among the infinite closed irreducible sets.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set Topology

namespace TopologyByExample.Spaces.Incidence.Model

open HomeoGroups

variable (M : Model)

private theorem missing_finite : {d : M.G | pairs M.S d = ∅}.Finite := by
  let D := {d : M.G | pairs M.S d = ∅}
  rcases D.eq_empty_or_nonempty with h | ⟨d, hd⟩
  · change D.Finite
    rw [h]
    exact finite_empty
  have ne (g : M.G) (hg : g ∈ D) : g ≠ 1 := by
    rintro rfl
    obtain ⟨x, hx⟩ := M.labels.infinite.nonempty
    have hm : x ∈ pairs M.S 1 := ⟨hx, by simpa using hx⟩
    rw [show pairs M.S 1 = ∅ from hg] at hm
    exact hm
  refine ((finite_singleton d⁻¹).insert d).subset fun g hg ↦ ?_
  exact M.labels.distinguish g (ne g hg) d (ne d hd)
    (congrArg ncard ((show pairs M.S g = ∅ from hg).trans (Eq.symm hd)))

private theorem exceptional (x : M.Y) :
    {y : M.Y | ¬ ∃ i, x ∈ M.B i ∧ y ∈ M.B i}.Finite := by
  let d (y : M.Y) := (M.old x).val⁻¹ * (M.old y).val
  have hi : Function.Injective d := fun _ _ h ↦ Point.ext (mul_left_cancel h)
  refine (M.missing_finite.preimage hi.injOn).subset fun y hy ↦ ?_
  apply eq_empty_of_forall_notMem
  intro s hs
  apply hy
  refine ⟨(M.old x).val * s⁻¹, ?_, ?_⟩
  · change ((M.old x).val * s⁻¹)⁻¹ * (M.old x).val ∈ M.S
    simpa [mul_assoc] using hs.1
  · change ((M.old x).val * s⁻¹)⁻¹ * (M.old y).val ∈ M.S
    simpa [d, mul_assoc] using hs.2

private theorem irredY (i : M.G) : IsPreirreducible (M.B i) := by
  rintro U V hu hv ⟨x, hx, hxu⟩ ⟨y, hy, hyv⟩
  have hi : (M.B i).Infinite := block_inf M.labels i
  have hf := ((M.open_iff.mp hu) i x hxu hx).union ((M.open_iff.mp hv) i y hyv hy)
  obtain ⟨z, hz, hn⟩ := (hi.sdiff hf).nonempty
  exact ⟨z, hz, by_contra fun he ↦ hn (Or.inl ⟨hz, he⟩),
    by_contra fun he ↦ hn (Or.inr ⟨hz, he⟩)⟩

/-- Each group point shares a minimal infinite closed irreducible subset
with all but finitely many points of the noncompact incidence space. -/
theorem neighboursY (x : M.Y) : {y | ¬ Neighbours x y}.Finite := by
  apply (M.exceptional x).subset
  intro y hy
  rintro ⟨i, hx, hy'⟩
  have hc : IsClosed (M.B i) :=
    isOpen_compl_iff.mp (M.original_open.mp (block_closed M.labels M.fc i).isOpen_compl).1
  apply hy
  refine ⟨M.B i, hc, M.irredY i, block_inf M.labels i, ?_, hx, hy'⟩
  intro C hC _ hi hs z hz
  by_contra hn
  have hf := M.open_iff.mp hC.isOpen_compl i z hn hz
  exact hi (hf.subset fun w hw ↦ ⟨hs hw, fun h ↦ h hw⟩)

/-- An irreducible set cannot meet both sides of a clopen cut. -/
theorem preconnectedY : PreconnectedSpace M.Y := by
  refine preconnectedSpace_iff_clopen.mpr fun U hu ↦ ?_
  have h (V : Set M.Y) (hv : IsClopen V) (x : M.Y) (hx : x ∈ V) : Vᶜ.Finite := by
    apply (M.neighboursY x).subset
    intro y hy
    rintro ⟨B, _, hb, _, _, hxB, hyB⟩
    obtain ⟨_, _, hz, hz'⟩ := hb V Vᶜ hv.isOpen hv.compl.isOpen ⟨x, hxB, hx⟩ ⟨y, hyB, hy⟩
    exact hz' hz
  rcases U.eq_empty_or_nonempty with he | ⟨x, hx⟩
  · exact Or.inl he
  right
  apply eq_univ_of_forall
  intro y
  by_contra hy
  have hf := h Uᶜ hu.compl y hy
  rw [compl_compl] at hf
  have : Infinite M.Y := inferInstanceAs (Infinite M.X)
  exact infinite_univ ((hf.union (h U hu x hx)).subset fun z _ ↦ em (z ∈ U))

/-- Any two nonempty open subsets of the noncompact incidence space meet. A nonempty open
set is infinite, so it contains a point sharing an irreducible block with a point of the
other open set. -/
instance preirreducibleSpace_Y : PreirreducibleSpace M.Y := by
  constructor
  rintro U V hu hv ⟨x, _, hx⟩ ⟨y, _, hy⟩
  have hi : U.Infinite := by
    obtain ⟨d, hd⟩ := M.labels.infinite.nonempty
    let i := (M.old x).val * d⁻¹
    have hb : x ∈ M.B i := by
      change ((M.old x).val * d⁻¹)⁻¹ * (M.old x).val ∈ M.S
      simpa [mul_assoc] using hd
    intro hf
    exact (block_inf M.labels i) (((hu i x hx hb).union hf).subset fun a ha ↦
      (em (a ∈ U)).elim Or.inr fun hn ↦ Or.inl ⟨ha, hn⟩)
  obtain ⟨z, hz, hn⟩ := (hi.sdiff (M.neighboursY y)).nonempty
  obtain ⟨B, _, hr, _, _, hyB, hzB⟩ := not_not.mp hn
  obtain ⟨p, _, hp⟩ := hr U V hu hv ⟨z, hzB, hz⟩ ⟨y, hyB, hy⟩
  exact ⟨p, trivial, hp⟩

/-- Each group point shares a minimal infinite closed irreducible subset
with all but finitely many points of the ultrafilter incidence space. -/
theorem neighboursW (x : M.W (Fin 0)) : {y | ¬ Neighbours x y}.Finite := by
  rcases M.casesW _ x with ⟨x, rfl⟩ | ⟨i, _⟩
  · apply ((M.exceptional x).image (M.coreW (Fin 0))).subset
    intro y hy
    rcases M.casesW _ y with ⟨y, rfl⟩ | ⟨i, _⟩
    · refine ⟨y, ?_, rfl⟩
      rintro ⟨a, hx, hy'⟩
      apply hy
      refine ⟨M.blockW _ a, M.blockW_closed _ a, M.blockW_irred _ a, M.blockW_inf _ a, ?_,
        (M.coreW_mem _ x a).mpr hx, (M.coreW_mem _ y a).mpr hy'⟩
      intro C hc hr hi hs
      obtain ⟨b, hb⟩ := M.contains_blockW _ hi hc hr
      rwa [← M.blockW_antichain _ (hb.trans hs)]
    exact Fin.elim0 i
  exact Fin.elim0 i

end TopologyByExample.Spaces.Incidence.Model

end
end _Consolidated_002
