/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Operators.SeparableProduct
import TopologyByExample.Theorems.CountableChainCondition
import Mathlib.Topology.Instances.Real.Lemmas

/-!
# Connecting spaces with a point-countable compact open cover

A compactification of an open space determines a way to attach a ray for
each point of the space to a common interval. The resulting continuum is
Corson when the cover separates points.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.GruenhageKoszmider

/-- The data for attaching intervals to an interval. -/
structure Rays {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] (i : X → Y) (Γ : Type) where
  /-- The old space is open in a compact space. -/
  emb : IsOpenEmbedding i
  /-- The endpoint of each ray. -/
  j : Y → unitInterval
  /-- Endpoints vary continuously. -/
  cont : Continuous j
  /-- A cover by compact open subsets. -/
  P : Γ → Set X
  /-- The sets are open. -/
  op : ∀ g, IsOpen (P g)
  /-- The sets are compact. -/
  cp : ∀ g, IsCompact (P g)
  /-- No point is missed. -/
  cov : ∀ x, ∃ g, x ∈ P g
  /-- The sets separate points. -/
  sep : ∀ x x', (∀ g, x ∈ P g ↔ x' ∈ P g) → x = x'
  /-- Each point belongs to countably many sets. -/
  cnt : ∀ x, {g | x ∈ P g}.Countable

namespace Rays

variable {X Y Γ : Type} [TopologicalSpace X] [TopologicalSpace Y] {i : X → Y} (D : Rays i Γ)

local notation "I" => unitInterval
local notation "J" => Set.Ioc (0 : ℝ) 1

/-- Inclusion of the parameter interval with its lower endpoint removed. -/
def inc (t : J) : I := ⟨t, t.property.1.le, t.property.2⟩

theorem inc_open : IsOpenEmbedding inc := by
  have he : IsEmbedding inc := IsEmbedding.subtypeVal.of_comp_iff.1 IsEmbedding.subtypeVal
  have h : range inc = {u : I | 0 < (u : ℝ)} := by
    ext u
    exact ⟨by rintro ⟨t, rfl⟩; exact t.property.1,
      fun hu ↦ ⟨⟨u.val, hu, u.property.2⟩, rfl⟩⟩
  exact ⟨he, h.symm ▸ isOpen_lt continuous_const continuous_subtypeVal⟩

/-- The parametrization of the spine. -/
def axis (Γ : Type) (s : I) : Option Γ → ℝ
  | none => s
  | some _ => 0

/-- The ray parametrization, constant on the boundary of the open space. -/
noncomputable def point (z : Y × I) : Option Γ → ℝ
  | none => D.j z.1
  | some g => (i '' D.P g).indicator (fun _ ↦ (z.2 : ℝ)) z.1

/-- The connected compactum. -/
noncomputable def K := range D.point ∪ range (axis Γ)

/-- The whole parametrization with codomain restricted. -/
noncomputable def F (z : Y × I) : D.K := ⟨D.point z, Or.inl (mem_range_self z)⟩

/-- The spine in the connected compactum. -/
def spine (s : I) : D.K := ⟨axis Γ s, Or.inr (mem_range_self s)⟩

/-- The positive-height part of the rays. -/
noncomputable def old (u : X × J) : D.K := D.F (i u.1, inc u.2)

theorem spine_cont : Continuous D.spine := by
  refine Continuous.subtype_mk (continuous_pi fun g ↦ ?_) _
  cases g
  · exact continuous_subtypeVal
  · exact continuous_const

theorem zero (y : Y) : D.F (y, 0) = D.spine (D.j y) := by
  classical
  refine Subtype.ext (funext fun g ↦ ?_)
  cases g with
  | none => rfl
  | some g => simp [F, spine, point, axis]

theorem edge {y : Y} (h : y ∉ range i) (t : I) : D.F (y, t) = D.spine (D.j y) := by
  refine Subtype.ext (funext fun g ↦ ?_)
  cases g with
  | none => rfl
  | some g => exact indicator_of_notMem (show y ∉ i '' D.P g from
      fun hh ↦ h (image_subset_range _ _ hh)) (fun _ ↦ (t : ℝ))

theorem positive (u : X × J) (g : Γ) :
    (D.old u).val (some g) ≠ 0 ↔ u.1 ∈ D.P g := by
  change (i '' D.P g).indicator (fun _ ↦ (u.2 : ℝ)) (i u.1) ≠ 0 ↔ _
  by_cases h : u.1 ∈ D.P g
  · rw [indicator_of_mem (mem_image_of_mem i h)]
    exact iff_of_true u.2.property.1.ne' h
  · rw [indicator_of_notMem (mt D.emb.injective.mem_set_image.mp h)]
    simp [h]

theorem old_ne (u : X × J) (s : I) : D.old u ≠ D.spine s := by
  obtain ⟨g, hg⟩ := D.cov u.1
  intro he
  exact (D.positive u g).2 hg (congrFun (Subtype.ext_iff.mp he) (some g))

theorem old_inj : Function.Injective D.old := by
  intro u v he
  have hx : u.1 = v.1 := D.sep _ _ fun g ↦ by
    rw [← D.positive, ← D.positive, he]
  obtain ⟨g, hg⟩ := D.cov u.1
  have h := congrFun (Subtype.ext_iff.mp he) (some g)
  change (i '' D.P g).indicator (fun _ ↦ (u.2 : ℝ)) (i u.1) =
    (i '' D.P g).indicator (fun _ ↦ (v.2 : ℝ)) (i v.1) at h
  rw [← hx, indicator_of_mem (mem_image_of_mem i hg), indicator_of_mem (mem_image_of_mem i hg)] at h
  exact Prod.ext hx (Subtype.ext h)

theorem old_eq (u : X × J) (z : Y × I) (h : D.old u = D.F z) : (i u.1, inc u.2) = z := by
  obtain ⟨y, t⟩ := z
  by_cases hy : y ∈ range i
  · obtain ⟨x, rfl⟩ := hy
    rcases t.property.1.eq_or_lt with ht | ht
    · have h0 : t = 0 := Subtype.ext ht.symm
      rw [h0, D.zero] at h
      exact (D.old_ne _ _ h).elim
    · have he : u = (x, (⟨t.val, ht, t.property.2⟩ : J)) := D.old_inj h
      rw [he]
      rfl
  · rw [D.edge hy] at h
    exact (D.old_ne _ _ h).elim

theorem cases_K (z : D.K) : (∃ u, z = D.old u) ∨ ∃ s, z = D.spine s := by
  obtain ⟨z, ⟨⟨y, t⟩, rfl⟩ | ⟨s, rfl⟩⟩ := z
  · change (∃ u, D.F (y, t) = D.old u) ∨ ∃ s, D.F (y, t) = D.spine s
    by_cases hy : y ∈ range i
    · obtain ⟨x, rfl⟩ := hy
      rcases t.property.1.eq_or_lt with ht | ht
      · have h0 : t = 0 := Subtype.ext ht.symm
        exact Or.inr ⟨_, h0.symm ▸ D.zero (i x)⟩
      · exact Or.inl ⟨(x, ⟨t.val, ht, t.property.2⟩), rfl⟩
    · exact Or.inr ⟨_, D.edge hy t⟩
  · exact Or.inr ⟨s, rfl⟩

theorem univ_eq : (univ : Set D.K) = range D.F ∪ range D.spine := by
  refine (eq_univ_of_forall fun z ↦ ?_).symm
  rcases D.cases_K z with ⟨u, rfl⟩ | ⟨s, rfl⟩
  · exact Or.inl (mem_range_self _)
  · exact Or.inr (mem_range_self _)

variable [T2Space Y]

theorem F_cont : Continuous D.F := by
  refine Continuous.subtype_mk (continuous_pi fun g ↦ ?_) _
  cases g with
  | none => exact (continuous_subtypeVal.comp D.cont).comp continuous_fst
  | some g =>
    have hc : IsClopen (i '' D.P g) :=
      ⟨((D.cp g).image D.emb.continuous).isClosed, D.emb.isOpenMap _ (D.op g)⟩
    exact ((hc.preimage continuous_fst).continuous_indicator
      (continuous_subtypeVal.comp continuous_snd))

variable [CompactSpace Y]

instance : CompactSpace D.K := isCompact_univ_iff.mp (by
  rw [D.univ_eq]
  exact (isCompact_range D.F_cont).union (isCompact_range D.spine_cont))

theorem old_embedding : IsOpenEmbedding D.old := by
  have he := D.emb.prodMap inc_open
  refine .of_continuous_injective_isOpenMap (D.F_cont.comp he.continuous) D.old_inj ?_
  intro U hu
  have h : D.old '' U =
      ((D.F '' (Prod.map i inc '' U)ᶜ) ∪ range D.spine)ᶜ := by
    ext z
    constructor
    · rintro ⟨u, hu', rfl⟩ (⟨w, hw, h⟩ | ⟨s, h⟩)
      · exact hw ⟨u, hu', D.old_eq u w h.symm⟩
      · exact D.old_ne _ _ h.symm
    · intro hz
      rcases D.cases_K z with ⟨u, rfl⟩ | ⟨s, rfl⟩
      · by_contra h
        exact hz (Or.inl ⟨(i u.1, inc u.2), fun ⟨v, hv, he⟩ ↦
          h ⟨v, hv, congrArg D.F he⟩, rfl⟩)
      · exact (hz (Or.inr (mem_range_self s))).elim
  rw [h]
  exact ((((he.isOpenMap _ hu).isClosed_compl.isCompact.image D.F_cont).union
    (isCompact_range D.spine_cont)).isClosed).isOpen_compl

omit [CompactSpace Y] in
theorem preconnected : PreconnectedSpace D.K := by
  have hp := isPreconnected_range D.spine_cont
  let ray := fun y : Y ↦ range fun t : I ↦ D.F (y, t)
  have hr (y : Y) : IsPreconnected (range D.spine ∪ ray y) := by
    exact hp.union' ⟨D.spine (D.j y), mem_range_self _, 0, D.zero y⟩
      (isPreconnected_range (D.F_cont.comp (continuous_const.prodMk continuous_id)))
  suffices h : (univ : Set D.K) = ⋃ y : Option Y,
      match y with | none => range D.spine | some a => range D.spine ∪ ray a by
    constructor
    rw [h]
    refine isPreconnected_iUnion ⟨D.spine 0, mem_iInter.2 ?_⟩ ?_
    · rintro (_ | y)
      · exact mem_range_self _
      · exact Or.inl (mem_range_self _)
    · rintro (_ | y)
      · exact hp
      · exact hr y
  refine (eq_univ_of_forall fun z ↦ ?_).symm
  rcases D.cases_K z with ⟨u, rfl⟩ | ⟨s, rfl⟩
  · exact mem_iUnion.2 ⟨some (i u.1), Or.inr ⟨inc u.2, rfl⟩⟩
  · exact mem_iUnion.2 ⟨none, mem_range_self _⟩

theorem corson : CorsonCompactSpace D.K := by
  refine ⟨inferInstance, inferInstance, Option Γ, Subtype.val, .subtypeVal, fun z ↦ ?_⟩
  rcases D.cases_K z with ⟨u, rfl⟩ | ⟨s, rfl⟩
  · refine ((D.cnt u.1).image some |>.insert none).mono ?_
    rintro (_ | g) hg
    · exact Or.inl rfl
    · exact Or.inr ⟨g, (D.positive _ _).1 hg, rfl⟩
  · refine (countable_singleton none).mono ?_
    rintro (_ | g) hg
    · exact rfl
    · exact (hg rfl).elim

theorem ccc (hc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
    S.PairwiseDisjoint id → S.Countable) :
    ∀ S : Set (Set D.K), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  intro S ho hd
  have h₁ := countable_setOf_preimage_nonempty_of_ccc D.old_embedding.continuous
    (ccc_prod_of_separable_right hc) (fun s hs ↦ (ho s hs).1) hd
  have h₂ := countable_setOf_preimage_nonempty_of_ccc D.spine_cont
    countableChainCondition_of_separableSpace (fun s hs ↦ (ho s hs).1) hd
  refine (h₁.union h₂).mono fun s hs ↦ ?_
  obtain ⟨z, hz⟩ := (ho s hs).2
  rcases D.cases_K z with ⟨x, rfl⟩ | ⟨p, rfl⟩
  · exact Or.inl ⟨hs, x, hz⟩
  · exact Or.inr ⟨hs, p, hz⟩

end Rays
end TopologyByExample.GruenhageKoszmider
