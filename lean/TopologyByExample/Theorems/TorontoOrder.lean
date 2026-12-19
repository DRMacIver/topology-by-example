/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import Mathlib.Topology.Order.UpperLowerSetTopology
public import TopologyByExample.Theorems.LeafBundle026
public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Tactic.TypeStar

/-!
# Infinite T₀ Toronto spaces that fail T₁

The specialisation order is a linear order. In one orientation it has a least
element, hence so does every subspace of full cardinality. The points whose final
segments have full cardinality themselves form a subspace of full cardinality.
Every nonempty subset of this subspace has a least element. It follows that the
order is an initial ordinal in this orientation. The successors then determine
the topology.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Cardinal Topology TopologicalSpace
open scoped Ordinal

namespace TopologyByExample.TorontoOrder

universe u

variable {X : Type u} [TopologicalSpace X]

private theorem full [TorontoSpace X] {s : Set X} (h : #X ≤ #s) : Nonempty (X ≃ₜ s) :=
  TorontoSpace.out s (Cardinal.eq.mp (le_antisymm h (mk_set_le _)))

@[instance_reducible] private noncomputable def specOrder (X : Type*) [TopologicalSpace X]
    [HereditarilyConnectedSpace X]
    [T0Space X] : LinearOrder X where
  le x y := y ⤳ x
  le_refl := specializes_refl
  le_trans _ _ _ h k := k.trans h
  le_antisymm _ _ h k := (k.antisymm h).eq
  le_total x y := HereditarilyConnectedSpace.specializes_or_specializes y x
  toDecidableLE := Classical.decRel _

private def Compatible (X : Type*) [TopologicalSpace X] [LinearOrder X] : Prop :=
  (∀ x y : X, x ≤ y ↔ y ⤳ x) ∨ (∀ x y : X, x ≤ y ↔ x ⤳ y)

private theorem orientation [T0Space X] [HereditarilyConnectedSpace X] [Infinite X] :
    ∃ o : LinearOrder X, letI := o
      Compatible X ∧ ∃ x : X, #X ≤ #(Ici x) := by
  let o := specOrder X
  obtain ⟨x⟩ := Nonempty.intro (Classical.arbitrary X)
  rcases le_or_gt (#X) (#(Ici x)) with h | h
  · exact ⟨o, Or.inl fun _ _ ↦ Iff.rfl, x, h⟩
  have hc : #X ≤ #(Iic x) :=
    (mk_compl_of_infinite _ h).ge.trans (mk_le_mk_of_subset fun y hy ↦
      (lt_of_not_ge (show ¬x ≤ y from hy)).le)
  exact ⟨inferInstanceAs (LinearOrder Xᵒᵈ), Or.inr fun _ _ ↦ Iff.rfl, x, hc⟩

section Order

variable [LinearOrder X]

private theorem map_le_iff (ho : Compatible X) {f : X → X} (hf : IsEmbedding f) (x y : X) :
    f x ≤ f y ↔ x ≤ y := by
  rcases ho with h | h
  · rw [h, h, hf.isInducing.specializes_iff]
  · rw [h, h, hf.isInducing.specializes_iff]

private theorem increasing (ho : Compatible X) {f : X → X} (hf : IsEmbedding f) :
    StrictMono f := by
  intro x y hxy
  rwa [lt_iff_not_ge, map_le_iff ho hf, ← lt_iff_not_ge]

variable [TorontoSpace X]

private theorem wellFounded_of_full_tail [Infinite X] (ho : Compatible X)
    {x : X} (ht : #X ≤ #(Ici x)) : WellFoundedLT X := by
  obtain ⟨e⟩ := full ht
  let a := e.symm ⟨x, le_rfl⟩
  have hmin (y : X) : a ≤ y := by
    apply (map_le_iff ho (IsEmbedding.subtypeVal.comp e.isEmbedding) a y).mp
    change (e a).val ≤ (e y).val
    rw [show e a = ⟨x, le_rfl⟩ from e.apply_symm_apply _]
    exact (e y).property
  have least (A : Set X) (ha : #X ≤ #A) : ∃ m, IsLeast A m := by
    obtain ⟨g⟩ := full ha
    refine ⟨(g a).val, (g a).property, fun y hy ↦ ?_⟩
    obtain ⟨z, hz⟩ := g.surjective ⟨y, hy⟩
    have h := (map_le_iff ho (IsEmbedding.subtypeVal.comp g.isEmbedding) a z).mpr (hmin z)
    change (g a).val ≤ (g z).val at h
    rwa [hz] at h
  let S := {y : X | #X ≤ #(Ici y)}
  have hs : #X ≤ #S := by
    by_contra! h
    obtain ⟨m, hm, hl⟩ := least Sᶜ (mk_compl_of_infinite S h).ge
    exact hm ((mk_compl_of_infinite S h).ge.trans (mk_le_mk_of_subset fun _ h ↦ hl h))
  obtain ⟨g⟩ := full hs
  let f := Subtype.val ∘ g
  have hf : IsEmbedding f := IsEmbedding.subtypeVal.comp g.isEmbedding
  refine WellFounded.wellFounded_iff_has_min.mpr fun A hA ↦ ?_
  obtain ⟨b, hb⟩ := hA
  obtain ⟨m, hm, hl⟩ := least (f '' A ∪ Ici (f b))
    ((g b).property.trans (mk_le_mk_of_subset subset_union_right))
  have hm' : m ∈ f '' A := by
    rcases hm with h | h
    · exact h
    rw [le_antisymm (hl (Or.inl (mem_image_of_mem f hb))) h]
    exact mem_image_of_mem f hb
  obtain ⟨c, hc, rfl⟩ := hm'
  exact ⟨c, hc, fun d hd ↦ not_lt.mpr
    ((map_le_iff ho hf c d).mp (hl (Or.inl (mem_image_of_mem f hd))))⟩

private theorem initial [WellFoundedLT X] (ho : Compatible X) (x : X) :
    #(Iio x) < #X := by
  by_contra! h
  obtain ⟨e⟩ := full h
  exact not_lt.mpr (increasing ho (IsEmbedding.subtypeVal.comp e.isEmbedding)).le_apply
    (e x).property

end Order

section Initial

variable [LinearOrder X] [WellFoundedLT X] [TorontoSpace X]

private theorem noMax [Infinite X] (ho : Compatible X) : NoMaxOrder X := by
  refine ⟨fun x ↦ ?_⟩
  by_contra! h
  have hc : ({x} : Set X)ᶜ ⊆ Iio x :=
    fun y hy ↦ lt_of_le_of_ne (h y) hy
  have he : #({x} : Set X) < #X :=
    (mk_le_one_iff_set_subsingleton.mpr subsingleton_singleton).trans_lt
      (one_lt_aleph0.trans_le (aleph0_le_mk X))
  exact (initial ho x).not_ge ((mk_compl_of_infinite _ he).ge.trans (mk_le_mk_of_subset hc))

private theorem topology [NoMaxOrder X] (ho : Compatible X) :
    Topology.IsUpperSet X ∨ Topology.IsLowerSet X := by
  let := SuccOrder.ofLinearWellFoundedLT X
  have hopen (x : X) : IsOpen (closure ({x} : Set X))ᶜ := isClosed_closure.isOpen_compl
  obtain ⟨e⟩ := full (mk_range_eq (Order.succ : X → X) Order.succ_strictMono.injective).ge
  let f := Subtype.val ∘ e
  have hf : IsEmbedding f := IsEmbedding.subtypeVal.comp e.isEmbedding
  have hm := map_le_iff ho hf
  rcases ho with h | h
  · left
    constructor
    ext U
    change IsOpen U ↔ _root_.IsUpperSet U
    refine ⟨fun hu _ _ hle hx ↦ ((h _ _).mp hle).mem_open hu hx, fun hu ↦ ?_⟩
    apply isOpen_iff_forall_mem_open.mpr
    intro x hx
    obtain ⟨a, ha⟩ := (e x).property
    have he : Ici (f x) = (closure ({a} : Set X))ᶜ := by
      ext y
      change (e x).val ≤ y ↔ ¬y ∈ closure ({a} : Set X)
      rw [← ha, Order.succ_le_iff, ← specializes_iff_mem_closure, ← h, not_le]
    exact ⟨_, fun y hy ↦ hu ((hm x y).mp hy) hx,
      (he.symm ▸ hopen a : IsOpen (Ici (f x))).preimage hf.continuous, le_rfl⟩
  right
  constructor
  ext U
  change IsOpen U ↔ _root_.IsLowerSet U
  refine ⟨fun hu _ _ hle hx ↦ ((h _ _).mp hle).mem_open hu hx, fun hu ↦ ?_⟩
  apply isOpen_iff_forall_mem_open.mpr
  intro x hx
  have he : Iic x = (closure ({Order.succ x} : Set X))ᶜ := by
    ext y
    change y ≤ x ↔ ¬y ∈ closure ({Order.succ x} : Set X)
    rw [← specializes_iff_mem_closure, ← h, not_le, Order.lt_succ_iff]
  exact ⟨Iic x, fun _ hy ↦ hu hy hx, he.symm ▸ hopen _, le_rfl⟩

end Initial

/-- An infinite T₀ Toronto space failing T₁ carries either the upper set topology
or the lower set topology of the initial ordinal of its cardinality. -/
theorem classification [TorontoSpace X] [T0Space X] (ht : ¬T1Space X) (hi : ¬Finite X) :
    ∃ o : LinearOrder X, letI := o
      ∃ w : WellFoundedLT X, letI := w
        (#X).ord = typeLT X ∧ (Topology.IsUpperSet X ∨ Topology.IsLowerSet X) := by
  have : Infinite X := not_finite_iff_infinite.mp hi
  have : HereditarilyConnectedSpace X := TorontoSpace.hereditarilyConnected_of_not_t1 ht hi
  obtain ⟨o, ho, _, hx⟩ := orientation (X := X)
  have hw := wellFounded_of_full_tail ho hx
  have := noMax ho
  refine ⟨o, hw, le_antisymm (ord_le.mpr le_rfl) ?_, topology ho⟩
  refine le_of_forall_lt fun b hb ↦ ?_
  obtain ⟨x, rfl⟩ := (Ordinal.mem_range_typein_iff (α := X) (· < ·)).mpr hb
  exact Cardinal.lt_ord.mpr (initial ho x)

private theorem compatible_of_topology [LinearOrder X]
    (h : Topology.IsUpperSet X ∨ Topology.IsLowerSet X) : Compatible X := by
  rcases h with h | h
  · exact Or.inl fun _ _ ↦ Topology.IsUpperSet.specializes_iff_le.symm
  · exact Or.inr fun _ _ ↦ Topology.IsLowerSet.specializes_iff_le.symm

/-- The upper and lower set topologies of any initial ordinal are Toronto. -/
theorem of_initial [LinearOrder X] [WellFoundedLT X] (h : (#X).ord = typeLT X)
    (ho : Topology.IsUpperSet X ∨ Topology.IsLowerSet X) : TorontoSpace X := by
  have hi (x : X) : ¬Nonempty (X ≃ Iio x) :=
    fun e ↦ (Cardinal.mk_Iio_lt x h).ne (Cardinal.eq.mpr e).symm
  rcases ho with ho | ho
  · exact TorontoSpace.of_upper (fun _ ↦ Topology.IsUpperSet.isOpen_iff_isUpperSet)
      (TorontoSpace.orderIso hi)
  · exact TorontoSpace.of_lower (fun _ ↦ Topology.IsLowerSet.isOpen_iff_isLowerSet)
      (TorontoSpace.orderIso hi)

/-- Classification of infinite T₀ Toronto spaces failing T₁ by the two orientations
of the initial ordinal of the given cardinality. -/
theorem toronto_iff [T0Space X] (ht : ¬T1Space X) (hi : ¬Finite X) :
    TorontoSpace X ↔ ∃ o : LinearOrder X, letI := o
      ∃ w : WellFoundedLT X, letI := w
        (#X).ord = typeLT X ∧ (Topology.IsUpperSet X ∨ Topology.IsLowerSet X) := by
  refine ⟨fun _ ↦ classification ht hi, ?_⟩
  rintro ⟨_, _, h, ho⟩
  exact of_initial h ho

section Consequences

variable [TorontoSpace X] [T0Space X]

/-- Both orientations in the classification give Alexandrov spaces. -/
theorem alexandrov (ht : ¬T1Space X) : AlexandrovDiscrete X := by
  by_cases hi : Finite X
  · infer_instance
  obtain ⟨_, _, _, h | h⟩ := classification ht hi <;> infer_instance

/-- Every homeomorphism preserves the well-order and is therefore trivial. -/
theorem rigid (ht : ¬T1Space X) (hi : ¬Finite X) : RigidSpace X := by
  obtain ⟨_, _, _, h⟩ := classification ht hi
  have ho := compatible_of_topology h
  constructor
  intro e
  ext x
  exact le_antisymm (by simpa using
    (increasing ho e.symm.isEmbedding).le_apply (x := e x))
    (increasing ho e.isEmbedding).le_apply

omit [TorontoSpace X] [T0Space X] in
private def toUpper [LinearOrder X] [Topology.IsUpperSet X] {A : Type*} [LinearOrder A]
    (e : X ≃o A) (ho : ∀ a : A, IsOpen (Ici (WithUpper.toUpper a))) :
    X ≃ₜ WithUpper A where
  toEquiv := e.toEquiv.trans WithUpper.toUpper
  continuous_toFun := continuous_def.mpr fun _ hu ↦
    Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr fun {_ _} h hx ↦
      IsUpper.isUpperSet_of_isOpen hu (e.monotone h) hx
  continuous_invFun := continuous_def.mpr fun _ hu ↦
    isOpen_iff_forall_mem_open.mpr fun x hx ↦ ⟨Ici x, fun _ h ↦
      Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hu (e.symm.monotone h) hx,
      ho (WithUpper.ofUpper x), le_rfl⟩

/-- At countably infinite size the two possibilities are the final segments
of the natural numbers and their initial segments. -/
theorem countable [Countable X] [Infinite X] (ht : ¬T1Space X) :
    Nonempty (X ≃ₜ WithUpper ℕ) ∨ Nonempty (X ≃ₜ WithUpper ℕᵒᵈ) := by
  obtain ⟨_, _, he, ho⟩ := classification ht (not_finite_iff_infinite.mpr inferInstance)
  have h : typeLT X = typeLT (ULift.{u} ℕ) := by
    rw [← he, mk_eq_aleph0 X, Cardinal.ord_aleph0]
    rfl
  obtain ⟨f⟩ := Ordinal.type_eq.mp h
  let e : X ≃o ℕ := (OrderIso.ofRelIsoLT f).trans ULift.orderIso
  rcases ho with ho | ho
  · refine Or.inl ⟨toUpper e ?_⟩
    rintro (_ | n)
    · have he : Ici (WithUpper.toUpper (0 : ℕ)) = Set.univ :=
        eq_univ_of_forall fun y ↦ Nat.zero_le (WithUpper.ofUpper y)
      rw [he]
      exact isOpen_univ
    have he : Ici (WithUpper.toUpper (n + 1)) = Ioi (WithUpper.toUpper n) := by
      ext y
      exact Iff.rfl
    rw [he]
    exact isOpen_Ioi
  refine Or.inr ⟨toUpper (X := Xᵒᵈ) e.dual ?_⟩
  intro n
  have he : Ici (WithUpper.toUpper n) =
      Ioi (WithUpper.toUpper (OrderDual.toDual (OrderDual.ofDual n + 1))) := by
    ext y
    exact Nat.lt_succ_iff.symm
  rw [he]
  exact isOpen_Ioi

/-- The successor of the well-order gives a continuous fixed-point-free self-map. -/
theorem not_fixedPointProperty (ht : ¬T1Space X) (hi : ¬Finite X) : ¬FixedPointProperty X := by
  obtain ⟨_, _, _, h⟩ := classification ht hi
  have : Infinite X := not_finite_iff_infinite.mp hi
  have := noMax (compatible_of_topology h)
  let := SuccOrder.ofLinearWellFoundedLT X
  have hc : Continuous (Order.succ : X → X) := by
    rcases h with h | h
    · exact Topology.IsUpperSet.monotone_iff_continuous.mp Order.succ_strictMono.monotone
    · exact Topology.IsLowerSet.monotone_iff_continuous.mp Order.succ_strictMono.monotone
  intro hf
  obtain ⟨x, hx⟩ := hf.out _ hc
  exact (Order.lt_succ x).ne' hx

end Consequences

section ChainConditions

variable [LinearOrder X]

private theorem upper_noetherian [WellFoundedLT X] [Topology.IsUpperSet X] :
    NoetherianSpace X := by
  refine noetherianSpace_iff_isCompact.mpr fun S ↦ ?_
  rcases S.eq_empty_or_nonempty with rfl | hn
  · exact isCompact_empty
  obtain ⟨m, hm, hmin⟩ := wellFounded_lt.has_min S hn
  refine isCompact_of_finite_subcover fun U ho hu ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hu hm)
  refine ⟨{i}, fun y hy ↦ mem_iUnion₂.mpr ⟨i, by simp, ?_⟩⟩
  exact Topology.IsUpperSet.isOpen_iff_isUpperSet.mp (ho i) (not_lt.mp (hmin y hy)) hi

private theorem lower_artinian [WellFoundedLT X] [Topology.IsLowerSet X] : ArtinianSpace X := by
  refine WellFounded.wellFounded_iff_has_min.mpr fun S hS ↦ ?_
  let A := {x : X | ∃ U ∈ S, x ∉ U}
  by_cases hA : A.Nonempty
  · obtain ⟨m, ⟨U, hu, hm⟩, hmin⟩ := wellFounded_lt.has_min A hA
    refine ⟨U, hu, fun V hv ↦ not_lt_of_ge ?_⟩
    intro y hy
    by_contra h
    exact hm (Topology.IsLowerSet.isOpen_iff_isLowerSet.mp U.isOpen
      (not_lt.mp (hmin y ⟨V, hv, h⟩)) hy)
  obtain ⟨U, hu⟩ := hS
  exact ⟨U, hu, fun V hv ↦ not_lt_of_ge fun x _ ↦
    Classical.byContradiction fun h ↦ hA ⟨x, V, hv, h⟩⟩

private theorem lower_noncompact [Nonempty X] [NoMaxOrder X] [Topology.IsLowerSet X] :
    ¬CompactSpace X := by
  intro hc
  have ho (x : X) : IsOpen (Iic x) :=
    Topology.IsLowerSet.isOpen_iff_isLowerSet.mpr (_root_.IsLowerSet.Iic x)
  obtain ⟨F, hf⟩ := isCompact_univ.elim_finite_subcover Iic ho
    fun x _ ↦ mem_iUnion.mpr ⟨x, le_rfl⟩
  obtain ⟨b, hb⟩ := F.bddAbove
  obtain ⟨x, hx⟩ := exists_gt b
  obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp (hf (mem_univ x))
  exact hx.not_ge (le_trans (mem_Iic.mp hxy) (hb hy))

end ChainConditions

variable [TorontoSpace X] [T0Space X]

/-- Compactness selects the upper set topology in the infinite case. -/
theorem noetherian_of_compact [CompactSpace X] (ht : ¬T1Space X) : NoetherianSpace X := by
  rcases finite_or_infinite X with h | h
  · infer_instance
  obtain ⟨_, _, _, ho⟩ := classification ht (not_finite_iff_infinite.mpr h)
  have := noMax (compatible_of_topology ho)
  rcases ho with ho | ho
  · exact upper_noetherian
  · exact (lower_noncompact (X := X) inferInstance).elim

/-- In the non-Noetherian case the topology consists of lower sets. -/
theorem artinian_of_not_noetherian (ht : ¬T1Space X) (hn : ¬NoetherianSpace X) :
    ArtinianSpace X := by
  have hi : ¬Finite X := fun h ↦ hn inferInstance
  obtain ⟨_, _, _, ho | ho⟩ := classification ht hi
  · exact (hn upper_noetherian).elim
  · exact lower_artinian

end TopologyByExample.TorontoOrder
