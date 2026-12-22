/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CofinalFlips
public import TopologyByExample.Spaces.LeafBundle016
public import TopologyByExample.Spaces.RigidTreeLayer
public import TopologyByExample.Spaces.RigidTreeRefinement
public import TopologyByExample.Theorems.CountableSupportCoarse
public import TopologyByExample.Theorems.SequentiallyDiscretePSpace
public import TopologyByExample.Theorems.TinyBundle031
public import TopologyByExample.Theorems.SequentiallyDiscreteAnticompact

/-!
# Attaching countable branches to isolated points

The final topology lets neighbourhoods at the attachment points shrink independently.
Closure of an open set can be computed in two stages, first on the branches and then
on the original space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function
open Cardinal hiding univ

namespace TopologyByExample.RigidBranches

/-- A countable dense family of isolated points. -/
structure Anchors (X : Type) [TopologicalSpace X] where
  /-- The enumeration. -/
  e : ℕ → X
  /-- Distinct entries receive distinct branches. -/
  inj : Injective e
  /-- Each attachment point is isolated. -/
  isolated : ∀ n, IsOpen ({e n} : Set X)
  /-- Every nonempty open set contains an attachment point. -/
  dense : DenseRange e

local notation "H" => RigidTreeLayer.X

/-- The common choice of attachment point in the rigid tree layer. -/
def root : H := Classical.arbitrary H

variable {X : Type} [TopologicalSpace X] (E : Anchors X)

/-- A copy of the original space with a branch attached at each anchor. -/
@[ext] structure Space where
  /-- Projection to the original space. -/
  base : X
  /-- Position within the branch. -/
  tip : H
  /-- Only anchors admit points off the original space. -/
  valid : tip = root ∨ base ∈ range E.e

/-- Inclusion of the original space. -/
def spine (x : X) : Space E := ⟨x, root, .inl rfl⟩

/-- Inclusion of the branch attached at the indicated anchor. -/
def fiber (n : ℕ) (y : H) : Space E := ⟨E.e n, y, .inr (mem_range_self n)⟩

instance : Nonempty (Space E) := ⟨fiber E 0 root⟩

instance : TopologicalSpace (Space E) where
  IsOpen s := IsOpen (spine E ⁻¹' s) ∧ ∀ n, IsOpen (fiber E n ⁻¹' s)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ isOpen_univ⟩
  isOpen_inter _ _ h k := ⟨h.1.inter k.1, fun n ↦ (h.2 n).inter (k.2 n)⟩
  isOpen_sUnion s h := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun u hu ↦ (h u hu).1
    · intro n
      rw [preimage_sUnion]
      exact isOpen_biUnion fun u hu ↦ (h u hu).2 n

variable {E}

private theorem op {s : Set (Space E)} :
    IsOpen s ↔ IsOpen (spine E ⁻¹' s) ∧ ∀ n, IsOpen (fiber E n ⁻¹' s) := Iff.rfl

private theorem closed {s : Set (Space E)} :
    IsClosed s ↔ IsClosed (spine E ⁻¹' s) ∧ ∀ n, IsClosed (fiber E n ⁻¹' s) := by
  simp only [← isOpen_compl_iff, op, preimage_compl]

private theorem cases_pt (z : Space E) :
    (∃ x, z = spine E x) ∨ ∃ n y, z = fiber E n y := by
  obtain ⟨x, y, h⟩ := z
  rcases h with rfl | ⟨n, rfl⟩
  · exact .inl ⟨_, rfl⟩
  · exact .inr ⟨_, _, rfl⟩

variable (E)

private theorem cs : Continuous (spine E) :=
  continuous_def.mpr fun _ h ↦ (op.mp h).1

private theorem cf (n : ℕ) : Continuous (fiber E n) :=
  continuous_def.mpr fun _ h ↦ (op.mp h).2 n

private theorem cb : Continuous (Space.base (E := E)) :=
  continuous_def.mpr fun _ h ↦ op.mpr ⟨h, fun _ ↦ h.preimage continuous_const⟩

private theorem ct : Continuous (Space.tip (E := E)) :=
  continuous_def.mpr fun _ h ↦ op.mpr ⟨h.preimage continuous_const, fun _ ↦ h⟩

private theorem pair_inj : Injective (fun z : Space E ↦ (z.base, z.tip)) :=
  fun _ _ h ↦ Space.ext (congrArg Prod.fst h) (congrArg Prod.snd h)

instance [T2Space X] : T2Space (Space E) where
  t2 a b h := by
    obtain ⟨u, v, hu, hv, ha, hb, hd⟩ := t2_separation ((pair_inj E).ne h)
    have hc := (cb E).prodMk (ct E)
    exact ⟨_, _, hu.preimage hc, hv.preimage hc, ha, hb, hd.preimage _⟩

private theorem patch (B : Set X) (T : ℕ → Set H)
    (hB : IsClopen B) (hT : ∀ n, IsClopen (T n))
    (h : ∀ n, E.e n ∈ B ↔ root ∈ T n) :
    ∃ V : Set (Space E), IsClopen V ∧ spine E ⁻¹' V = B ∧ ∀ n, fiber E n ⁻¹' V = T n := by
  let V : Set (Space E) := {z | (z.tip = root ∧ z.base ∈ B) ∨ ∃ n, z.base = E.e n ∧ z.tip ∈ T n}
  have hs : spine E ⁻¹' V = B := by
    ext x
    change (root = root ∧ x ∈ B ∨ ∃ n, x = E.e n ∧ root ∈ T n) ↔ _
    constructor
    · rintro (⟨_, hx⟩ | ⟨n, rfl, hn⟩)
      · exact hx
      · exact (h n).mpr hn
    · exact fun hx ↦ .inl ⟨rfl, hx⟩
  have hf : ∀ n, fiber E n ⁻¹' V = T n := by
    intro n
    ext y
    change (y = root ∧ E.e n ∈ B ∨ ∃ m, E.e n = E.e m ∧ y ∈ T m) ↔ _
    constructor
    · rintro (⟨rfl, hn⟩ | ⟨m, he, hm⟩)
      · exact (h n).mp hn
      · rwa [E.inj he]
    · exact fun hy ↦ .inr ⟨_, rfl, hy⟩
  refine ⟨V, ⟨closed.mpr ?_, op.mpr ?_⟩, hs, hf⟩
  · exact ⟨hs.symm ▸ hB.1, fun n ↦ (hf n).symm ▸ (hT n).1⟩
  · exact ⟨hs.symm ▸ hB.2, fun n ↦ (hf n).symm ▸ (hT n).2⟩

private theorem hit {U : Set (Space E)} (h : IsOpen U) (hu : U.Nonempty) :
    ∃ n y, fiber E n y ∈ U := by
  obtain ⟨z, hz⟩ := hu
  rcases cases_pt z with ⟨x, rfl⟩ | ⟨n, y, rfl⟩
  · obtain ⟨n, hn⟩ := E.dense.exists_mem_open (op.mp h).1 ⟨x, hz⟩
    exact ⟨n, root, hn⟩
  · exact ⟨n, y, hz⟩

instance [ExtremallyDisconnected X] : ExtremallyDisconnected (Space E) where
  open_closure U hU := by
    let T := fun n ↦ closure (fiber E n ⁻¹' U)
    have ht : ∀ n, IsClopen (T n) := fun n ↦
      ⟨isClosed_closure, ExtremallyDisconnected.open_closure _ ((op.mp hU).2 n)⟩
    let A := E.e '' {n | root ∈ T n}
    have ha : IsOpen A := by
      rw [show A = ⋃ n ∈ {n | root ∈ T n}, {E.e n} from by
        ext; simp [A, eq_comm]]
      exact isOpen_biUnion fun i _ ↦ E.isolated i
    have hb : IsClopen (closure A) :=
      ⟨isClosed_closure, ExtremallyDisconnected.open_closure _ ha⟩
    have he : ∀ n, E.e n ∈ closure A ↔ root ∈ T n := by
      intro n
      constructor
      · intro hn
        obtain ⟨_, rfl, m, hm, hmn⟩ :=
          mem_closure_iff.mp hn _ (E.isolated n) (mem_singleton _)
        exact E.inj hmn ▸ (show root ∈ T m from hm)
      · exact fun hn ↦ subset_closure ⟨_, hn, rfl⟩
    obtain ⟨V, hv, hs, hf⟩ := patch E _ _ hb ht he
    suffices closure U = V by rw [this]; exact hv.2
    apply Set.Subset.antisymm
    · refine closure_minimal (fun z hz ↦ ?_) hv.1
      rcases cases_pt z with ⟨x, rfl⟩ | ⟨n, y, rfl⟩
      · change x ∈ spine E ⁻¹' V
        rw [hs]
        refine mem_closure_iff.mpr fun W hw hx ↦ ?_
        obtain ⟨n, hn, hn'⟩ := E.dense.exists_mem_open (hw.inter (op.mp hU).1) ⟨x, hx, hz⟩
        exact ⟨_, hn, n, show root ∈ T n from subset_closure hn', rfl⟩
      · change y ∈ fiber E n ⁻¹' V
        rw [hf]
        exact subset_closure hz
    · have hct : ∀ n, T n ⊆ fiber E n ⁻¹' closure U :=
        fun n ↦ closure_minimal (preimage_mono subset_closure)
          (isClosed_closure.preimage (cf E n))
      have hcs : closure A ⊆ spine E ⁻¹' closure U := by
        refine closure_minimal ?_ (isClosed_closure.preimage (cs E))
        rintro _ ⟨n, hn, rfl⟩
        exact hct n hn
      intro z hz
      rcases cases_pt z with ⟨x, rfl⟩ | ⟨n, y, rfl⟩
      · exact hcs (hs ▸ (show x ∈ spine E ⁻¹' V from hz))
      · exact hct n ((hf n) ▸ (show y ∈ fiber E n ⁻¹' V from hz))

private theorem shrink {y : H} {U : Set H} (hy : y ∈ U) (hu : IsOpen U) :
    ∃ W : Set H, IsClopen W ∧ y ∈ W ∧ W ⊆ U :=
  (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.1 inferInstance).exists_subset_of_mem_open
    hy hu

instance [T2Space X] [RegularSpace X] [ExtremallyDisconnected X] : RegularSpace (Space E) := by
  apply RegularSpace.of_exists_mem_nhds_isClosed_subset
  intro z S hs
  obtain ⟨U, hu, ho, hz⟩ := mem_nhds_iff.mp hs
  by_cases h : z.tip = root
  · have he : z = spine E z.base := Space.ext rfl h
    obtain ⟨F, hn, hc, hf⟩ := exists_mem_nhds_isClosed_subset
      ((op.mp ho).1.mem_nhds (show z.base ∈ spine E ⁻¹' U from he ▸ hz))
    let B := closure (interior F)
    have hb : IsClopen B :=
      ⟨isClosed_closure, ExtremallyDisconnected.open_closure _ isOpen_interior⟩
    have hsub : B ⊆ spine E ⁻¹' U := (closure_minimal interior_subset hc).trans hf
    have aux : ∀ n, ∃ W : Set H, IsClopen W ∧ (E.e n ∈ B ↔ root ∈ W) ∧ W ⊆ fiber E n ⁻¹' U := by
      intro n
      by_cases hn : E.e n ∈ B
      · obtain ⟨W, hw, hr, hs⟩ := shrink (show root ∈ fiber E n ⁻¹' U from hsub hn)
          ((op.mp ho).2 n)
        exact ⟨W, hw, iff_of_true hn hr, hs⟩
      · exact ⟨∅, isClopen_empty, iff_of_false hn (notMem_empty _), empty_subset _⟩
    choose W hw hi hsu using aux
    obtain ⟨V, hv, hvb, hvw⟩ := patch E B W hb hw hi
    refine ⟨V, hv.2.mem_nhds ?_, hv.1, fun p hp ↦ hu ?_⟩
    · rw [he]
      change z.base ∈ spine E ⁻¹' V
      rw [hvb]
      exact subset_closure (mem_interior_iff_mem_nhds.mpr hn)
    · rcases cases_pt p with ⟨x, rfl⟩ | ⟨n, y, rfl⟩
      · exact hsub (hvb ▸ (show x ∈ spine E ⁻¹' V from hp))
      · exact hsu n ((hvw n) ▸ (show y ∈ fiber E n ⁻¹' V from hp))
  · obtain ⟨n, hn⟩ := z.valid.resolve_left h
    have he : z = fiber E n z.tip := Space.ext hn.symm rfl
    obtain ⟨W, hw, ht, hsub⟩ := shrink (show z.tip ∈ fiber E n ⁻¹' U from he ▸ hz)
      ((op.mp ho).2 n)
    have ha : IsClopen ({E.e n} : Set X) := ⟨isClosed_singleton, E.isolated n⟩
    have hv := (ha.preimage (cb E)).inter (hw.preimage (ct E))
    refine ⟨_, hv.2.mem_nhds ⟨hn.symm, ht⟩, hv.1, fun p hp ↦ hu ?_⟩
    have hp' : p = fiber E n p.tip := Space.ext hp.1 rfl
    exact hp'.symm ▸ (show fiber E n p.tip ∈ U from hsub hp.2)

private theorem cover :
    (univ : Set (Space E)) = range (spine E) ∪ ⋃ n, range (fiber E n) := by
  refine eq_univ_of_forall (fun z ↦ ?_) |>.symm
  rcases cases_pt z with ⟨x, rfl⟩ | ⟨n, y, rfl⟩
  · exact .inl (mem_range_self _)
  · exact .inr (mem_iUnion.mpr ⟨n, mem_range_self _⟩)

instance [LindelofSpace X] : LindelofSpace (Space E) := by
  constructor
  rw [cover]
  exact (isLindelof_range (cs E)).union
    (countable_iUnion fun _ ↦ countable_range _).isLindelof

instance [SigmaCompactSpace X] : SigmaCompactSpace (Space E) := by
  constructor
  rw [cover]
  obtain ⟨A, ha, ea⟩ := isSigmaCompact_range (cs E)
  have : SigmaCompactSpace H := by
    constructor
    rw [show (univ : Set H) = ⋃ y : H, {y} by ext; simp]
    exact isSigmaCompact_iUnion_of_isCompact (fun y : H ↦ {y}) (fun _ ↦ isCompact_singleton)
  obtain ⟨B, hb, eb⟩ := isSigmaCompact_iUnion _ fun n ↦ isSigmaCompact_range (cf E n)
  exact ⟨fun n ↦ A n ∪ B n, fun n ↦ (ha n).union (hb n), by
    rw [iUnion_union_distrib, ea, eb]⟩

instance : SeparableSpace (Space E) := by
  refine ⟨⟨⋃ n, range (fiber E n), countable_iUnion fun _ ↦ countable_range _,
    dense_iff_inter_open.mpr ?_⟩⟩
  intro U ho hu
  obtain ⟨n, y, hy⟩ := hit E ho hu
  exact ⟨_, hy, mem_iUnion.mpr ⟨n, mem_range_self _⟩⟩

/-- Each level of the projection onto the tree layer is closed with empty interior. -/
theorem meagre : IsMeagre (univ : Set (Space E)) := by
  refine (isMeagre_iUnion (f := fun y : H ↦ Space.tip ⁻¹' {y}) fun y ↦ ?_).mono
    (fun z _ ↦ mem_iUnion.mpr ⟨z.tip, rfl⟩)
  apply IsNowhereDense.isMeagre
  rw [(isClosed_singleton.preimage (ct E)).isNowhereDense_iff]
  by_contra h
  obtain ⟨n, t, ht⟩ := hit E isOpen_interior (ne_empty_iff_nonempty.mp h)
  have he : t = y := interior_subset ht
  apply RigidTreeLayer.not_isOpen_singleton y
  have heq : fiber E n ⁻¹' interior (Space.tip ⁻¹' {y}) = {y} :=
    Subset.antisymm (fun x hy ↦ show fiber E n x ∈ Space.tip ⁻¹' {y} from interior_subset hy)
      (singleton_subset_iff.mpr (he ▸ ht))
  rw [← heq]
  exact isOpen_interior.preimage (cf E n)

instance [AnticompactSpace X] : AnticompactSpace (Space E) := by
  constructor
  intro s hs
  have h₁ := AnticompactSpace.finite_of_isCompact _ (hs.image (cb E))
  have h₂ := AnticompactSpace.finite_of_isCompact _ (hs.image (ct E))
  refine Set.Finite.of_finite_image ((h₁.prod h₂).subset ?_) (pair_inj E).injOn
  rintro _ ⟨z, hz, rfl⟩
  exact ⟨mem_image_of_mem _ hz, mem_image_of_mem _ hz⟩

private theorem inj : Injective (spine E) := fun _ _ h ↦ congrArg Space.base h

private theorem cardinal : #(Space E) = #X := by
  have hx : ℵ₀ ≤ #X := mk_nat ▸ mk_le_of_injective E.inj
  apply le_antisymm _ (mk_le_of_injective (inj E))
  refine (mk_le_of_injective (pair_inj E)).trans ?_
  rw [mk_prod, lift_id, lift_id]
  exact (mul_le_mul_right ((mk_le_aleph0 (α := H)).trans hx) _).trans (mul_eq_self hx).le

private theorem reflects (h : ¬CompletelyNormalSpace X) : ¬CompletelyNormalSpace (Space E) :=
  fun _ ↦ h (IsInducing.of_comp (cs E) (cb E) IsInducing.id).completelyNormalSpace

/-- The usual principal ultrafilters in the Stone–Čech compactification. -/
def beta : Anchors (Ultrafilter ℕ) where
  e := pure
  inj := Ultrafilter.pure_injective
  dense := denseRange_pure
  isolated n := by
    have he : {u : Ultrafilter ℕ | {n} ∈ u} = {pure n} := by
      ext u
      constructor
      · intro h
        obtain ⟨_, rfl, he⟩ := Ultrafilter.eq_pure_of_finite_mem (finite_singleton n) h
        exact he
      · rintro rfl
        exact Ultrafilter.mem_pure.mpr rfl
    rw [← he]
    exact ultrafilter_isOpen_basic _

/-- The same principal ultrafilters in the subspace built from coordinate changes. -/
def flips : Anchors CofinalFlips.space where
  e := CofinalFlips.nat
  inj := fun _ _ h ↦ beta.inj (congrArg Subtype.val h)
  dense := by
    apply Subtype.dense_iff.mpr
    rw [← range_comp]
    exact fun _ _ ↦ denseRange_pure.closure_range ▸ mem_univ _
  isolated n := by
    have he : (Subtype.val : CofinalFlips.space → _) ⁻¹' {beta.e n} = {CofinalFlips.nat n} :=
      Set.ext fun _ ↦ ⟨fun h ↦ Subtype.ext h, fun h ↦ congrArg Subtype.val h⟩
    rw [← he]
    exact (beta.isolated n).preimage continuous_subtypeVal

instance : ExtremallyDisconnected (Space beta) := by
  have : ExtremallyDisconnected (Ultrafilter ℕ) := extremallyDisconnected_ultrafilter ℕ
  exact inferInstanceAs (ExtremallyDisconnected (Space beta))

instance : RegularSpace (Space beta) := by
  have : ExtremallyDisconnected (Ultrafilter ℕ) := extremallyDisconnected_ultrafilter ℕ
  infer_instance

instance : AnticompactSpace (Space flips) := by
  have : SequentiallyDiscreteSpace CofinalFlips.space :=
    SequentiallyDiscreteSpace.of_extremallyDisconnected
  have : AnticompactSpace CofinalFlips.space :=
    SequentiallyDiscreteSpace.anticompactSpace_of_scatteredSpace
  infer_instance

/-- The full compactification remains an infinite compact subspace. -/
theorem beta_not_anticompact : ¬AnticompactSpace (Space beta) := by
  intro h
  have : Infinite (Ultrafilter ℕ) := Infinite.of_injective beta.e beta.inj
  exact infinite_range_of_injective (inj beta)
    (AnticompactSpace.finite_of_isCompact _ (isCompact_range (cs beta)))

/-- The full compactification is not completely normal. -/
theorem beta_not_completelyNormal : ¬CompletelyNormalSpace (Space beta) :=
  reflects beta StoneCechNaturals.not_completelyNormalSpace

/-- The subspace built from coordinate changes is not completely normal. -/
theorem flips_not_completelyNormal : ¬CompletelyNormalSpace (Space flips) :=
  reflects flips CofinalFlips.not_completelyNormal

/-- The full compactification with branches has size two to the continuum. -/
theorem beta_cardinal : #(Space beta) = 2 ^ 𝔠 :=
  (cardinal beta).trans UltrafilterCardinalities.stoneCech

/-- The subspace built from coordinate changes with branches has size continuum. -/
theorem flips_cardinal : #(Space flips) = 𝔠 :=
  (cardinal flips).trans CofinalFlips.cardinal

end TopologyByExample.RigidBranches
