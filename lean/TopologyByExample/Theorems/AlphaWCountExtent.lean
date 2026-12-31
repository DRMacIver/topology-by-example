/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaWCountStrategy
public import TopologyByExample.Theorems.CountableSpread
import TopologyByExample.Theorems.SparseTwin005
import TopologyByExample.Theorems.TinyBundle057
import TopologyByExample.Theorems.ClosedPointCovering

/-!
# Spread and extent tests for the W-game at infinity

At each countable stage choose a point outside all moves following
earlier replies. Every infinite subset of the chosen points contains
a legal play, so the set is locally finite. By enlarging each excluded
compact set to an open neighbourhood we can ensure that the chosen
points are pairwise incomparable in the specialisation order.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace OnePoint
open Cardinal hiding univ

namespace TopologyByExample.WSpace

open CardinalFunctions.SuccessorStages

variable {X : Type*} [TopologicalSpace X] [LocallyRelativelyCompactSpace X]
  [WSpace (OnePoint X)]

/-- Select the points among any given set of specialisations. -/
private theorem large_discrete (hl : ¬ LindelofSpace X) (P : Set X)
    (hp : ∀ x : X, ∃ p ∈ closure ({x} : Set X), p ∈ P) :
    ∃ D : Set X, ¬ D.Countable ∧ D ⊆ P ∧ IsDiscrete D ∧
      ∀ x, ∃ U ∈ 𝓝 x, (D ∩ U).Finite := by
  classical
  obtain ⟨M⟩ := compact_moves (X := X)
  choose U hu hs hc using fun n t ↦ SatJ.exists_open_compact_closure (M.compact n t)
  let I := Stage (ℵ₀ : Cardinal.{0})
  have step (a : I) (p : Iio a → P) :
      ∃ z : P, ∀ n (t : Fin n → Iio a), z.val ∉ U n (fun k ↦ (p (t k)).val) := by
    have : Countable (Iio a) := (le_aleph0_iff_set_countable.mp (cardinal_Iio_le a)).to_subtype
    have hL := isLindelof_iUnion fun n ↦ isLindelof_iUnion fun t : Fin n → Iio a ↦
      (hc n (fun k ↦ (p (t k)).val)).isLindelof
    obtain ⟨x, _, hx⟩ := not_subset.mp (show ¬ univ ⊆
        ⋃ n, ⋃ t : Fin n → Iio a, closure (U n (fun k ↦ (p (t k)).val)) from
      fun hh ↦ hl ⟨hL.of_isClosed_subset isClosed_univ hh⟩)
    obtain ⟨z, hz, hzp⟩ := hp x
    exact ⟨⟨z, hzp⟩, fun n t h ↦ hx (mem_iUnion₂.mpr
      ⟨n, t, subset_closure ((specializes_iff_mem_closure.mpr hz).mem_open (hu _ _) h)⟩)⟩
  choose pick hpick using step
  let y : I → P := wellFounded_lt.fix fun a old ↦ pick a (fun b ↦ old b.val b.property)
  let f (a : I) := (y a).val
  have avoid (a : I) (A : Set X) (hA : ∀ x ∈ A, ∃ j < a, f j = x)
      (n : ℕ) (t : Fin n → A) : f a ∉ U n (Subtype.val ∘ t) := by
    choose r hr he using fun i ↦ hA (t i) (t i).property
    have ht : Subtype.val ∘ t = fun i ↦ f (r i) := funext fun i ↦ (he i).symm
    have hy : y a = pick a (fun b ↦ y b.val) := by
      unfold y
      rw [WellFounded.fix_eq]
    rw [ht, show f a = (pick a (fun b ↦ y b.val)).val from congrArg Subtype.val hy]
    exact hpick a (fun b ↦ y b.val) n (fun i ↦ ⟨r i, hr i⟩)
  have sep {i j : I} (h : i < j) : ¬ f i ⤳ f j ∧ ¬ f j ⤳ f i := by
    obtain ⟨n, t, hK⟩ := M.cofinal {f i} {f i} isCompact_singleton
    have hmem := hK (show f i ∈ closure {f i} ∩ {f i} from ⟨subset_closure rfl, rfl⟩)
    have he := avoid j {f i} (fun _ h' ↦ ⟨i, h, (mem_singleton_iff.mp h').symm⟩) _ t
    exact ⟨fun h ↦ he (hs _ _ (h.mem_closed (M.closed _ _) hmem)),
      fun h ↦ he (h.mem_open (hu _ _) (hs _ _ hmem))⟩
  have ne {i j : I} (h : f i ⤳ f j) : i = j :=
    (lt_trichotomy i j).elim (fun h' ↦ ((sep h').1 h).elim)
      (fun e ↦ e.elim id fun h' ↦ ((sep h').2 h).elim)
  have inj : Function.Injective f := fun _ _ h ↦ ne (h ▸ specializes_rfl)
  have fin (L : Set X) (hl : IsCompact L) : {a | f a ∈ L}.Finite := by
    let A := {a | f a ∈ L}
    by_contra hn
    have : Infinite A := ⟨fun h ↦ hn (finite_coe_iff.mp h)⟩
    obtain ⟨g, hg | hg⟩ := Infinite.exists_strictMono_or_strictAnti A
    · let z (i : ℕ) := f (g i)
      obtain ⟨n, t, hK⟩ := M.cofinal (range z) L hl
      choose r hr using fun i ↦ (t i).property
      obtain ⟨m, hm⟩ := (finite_range r).bddAbove
      let B := range fun i : Fin n ↦ z (r i)
      have hb : ∀ x ∈ B, ∃ j < (g (m + 1)).val, f j = x := by
        rintro _ ⟨i, rfl⟩
        exact ⟨g (r i), hg (Nat.lt_succ_of_le (hm (mem_range_self i))), rfl⟩
      let t' (i : Fin n) : B := ⟨(t i).val, i, hr i⟩
      exact avoid _ B hb _ t' (hs _ _ (hK ⟨subset_closure (mem_range_self (m + 1)),
        (g (m + 1)).property⟩))
    exact not_strictAnti_of_wellFoundedLT g hg
  have loc (x : X) : ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ (range f ∩ V).Finite := by
    obtain ⟨V, hv, hx, hV⟩ := LocallyRelativelyCompactSpace.exists_isOpen_isCompact_closure x
    refine ⟨V, hv, hx, ((fin _ hV).image f).subset ?_⟩
    rintro _ ⟨⟨i, rfl⟩, hi⟩
    exact ⟨i, subset_closure hi, rfl⟩
  refine ⟨range f, fun h ↦ ?_, range_subset_iff.mpr fun a ↦ (y a).property, ?_, fun x ↦ ?_⟩
  · have := h.to_subtype
    have := (Equiv.ofInjective f inj).injective.countable
    have hl : #I ≤ ℵ₀ := mk_le_aleph0
    rw [cardinal_stage] at hl
    exact (Order.lt_succ _).not_ge hl
  · apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    rintro _ ⟨i, rfl⟩
    obtain ⟨V, hv, hx, hf⟩ := loc (f i)
    let S := (range f ∩ V) \ {f i}
    let F := ⋃ z ∈ S, closure {z}
    have hF : IsClosed F := hf.sdiff.isClosed_biUnion fun _ _ ↦ isClosed_closure
    refine ⟨V \ F, hv.sdiff hF, subset_antisymm (fun z hz ↦ ?_)
      (singleton_subset_iff.mpr ⟨⟨hx, ?_⟩, mem_range_self i⟩)⟩
    · by_contra hn
      exact hz.1.2 (mem_iUnion₂.mpr ⟨z, ⟨⟨hz.2, hz.1.1⟩, hn⟩, subset_closure rfl⟩)
    intro he
    obtain ⟨_, ⟨⟨⟨j, rfl⟩, _⟩, hn⟩, hj⟩ := mem_iUnion₂.mp he
    exact hn (congrArg f (ne (specializes_iff_mem_closure.mpr hj)))
  obtain ⟨V, hv, hx, hf⟩ := loc x
  exact ⟨V, hv.mem_nhds hx, hf⟩

/-- Countable spread rules out the locally finite uncountable discrete set. -/
theorem lindelof_of_spread [CountableSpread X] : LindelofSpace X := by
  by_contra hn
  obtain ⟨D, hd, _, hs, _⟩ := large_discrete hn univ fun x ↦
    ⟨x, subset_closure rfl, mem_univ _⟩
  exact hd (CountableSpread.out _ hs)

/-- With T₀ we can choose closed points at every step. -/
theorem lindelof_of_extent [T0Space X]
    (he : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) : LindelofSpace X := by
  by_contra hn
  have hp (x : X) : ∃ p ∈ closure ({x} : Set X), IsClosed ({p} : Set X) := by
    obtain ⟨V, _, hx, hv⟩ := LocallyRelativelyCompactSpace.exists_isOpen_isCompact_closure x
    exact closedPoint_of_compact_closure_singleton x (hv.of_isClosed_subset isClosed_closure
      (closure_mono (singleton_subset_iff.mpr hx)))
  obtain ⟨D, hd, hc, _, hloc⟩ := large_discrete hn {p | IsClosed ({p} : Set X)} hp
  obtain ⟨x, hx⟩ := he D hd
  obtain ⟨U, hu, hf⟩ := hloc x
  have hu' : ((D ∩ U) \ {x})ᶜ ∈ 𝓝 x :=
    (show IsClosed ((D ∩ U) \ {x}) by
      simpa only [biUnion_of_singleton] using
        hf.sdiff.isClosed_biUnion (f := fun p ↦ ({p} : Set X)) fun p h ↦ hc h.1.1
    ).isOpen_compl.mem_nhds (fun h ↦ h.2 rfl)
  obtain ⟨y, ⟨⟨hy, hy'⟩, hyD⟩, hne⟩ := accPt_iff_nhds.mp hx _ (inter_mem hu hu')
  exact hy' ⟨⟨hyD, hy⟩, hne⟩

end TopologyByExample.WSpace
