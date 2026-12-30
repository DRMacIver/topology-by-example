/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrdinalContractionObstruction

/-!
# Ordinal and free-sequence obstructions

The compact sections are initial segments for the ordinal space and closures
of initial segments for a free sequence. Both give obstructions to contracting
an embedded copy in an ambient hereditarily normal space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.OrdinalContraction

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- An embedding of the first uncountable ordinal into a completely normal
Hausdorff space cannot be deformed to a point. -/
theorem omegaOne [T2Space Y] [CompletelyNormalSpace Y]
    (e : C(OmegaOne, Y)) (he : IsEmbedding e) : ¬e.Nullhomotopic := by
  let T : Tower OmegaOne :=
    { part := Iic
      compact := OmegaOne.isCompact_Iic
      mono := fun _ _ h ↦ Iic_subset_Iic.mpr h
      sep := fun i ↦ by
        have hs : (⋃ j : OmegaOne, Iic j) \ Iic i ⊆ (Iic i)ᶜ := fun _ hx ↦ hx.2
        exact disjoint_left.2 fun _ hx hy ↦
          closure_minimal hs (OmegaOne.isOpen_Iic i).isClosed_compl hy hx
      more := fun i ↦ by
        obtain ⟨j, hij⟩ := exists_gt i
        exact ⟨j, j, self_mem_Iic, hij.not_ge⟩ }
  exact T.not_nullhomotopic e he

/-- No contractible completely normal Hausdorff space contains a copy of
the first uncountable ordinal. -/
theorem no_copy [T2Space Y] [CompletelyNormalSpace Y] [ContractibleSpace Y]
    (e : OmegaOne → Y) : ¬IsEmbedding e := by
  intro he
  let f : C(OmegaOne, Y) := ⟨e, he.continuous⟩
  exact omegaOne f he ((id_nullhomotopic Y).comp_left f)

/-- A free sequence whose countable initial segments have compact closures
generates a tower. -/
theorem of_free {x : OmegaOne → X} (hx : ∀ i,
    Disjoint (closure (x '' Iio i)) (closure (x '' Ici i)))
    (hk : ∀ i, IsCompact (closure (x '' Iio i))) : Nonempty (Tower X) := by
  let A := fun i ↦ closure (x '' Iio i)
  have hs (i) : Disjoint (A i) (closure ((⋃ j, A j) \ A i)) := by
    let B := closure (x '' Ici i)
    have hr : closure (range x) ⊆ A i ∪ B := by
      refine closure_minimal ?_ (isClosed_closure.union isClosed_closure)
      rintro _ ⟨a, rfl⟩
      rcases lt_or_ge a i with h | h
      · exact Or.inl (subset_closure ⟨a, h, rfl⟩)
      · exact Or.inr (subset_closure ⟨a, h, rfl⟩)
    refine (hx i).mono_right (closure_minimal ?_ isClosed_closure)
    rintro z ⟨hm, hn⟩
    obtain ⟨j, hj⟩ := mem_iUnion.1 hm
    exact (hr (closure_mono (image_subset_range _ _) hj)).resolve_left hn
  refine ⟨⟨A, fun i ↦ hk i, ?_, hs, ?_⟩⟩
  · exact fun _ _ h ↦ closure_mono (image_mono (Iio_subset_Iio h))
  · intro i
    obtain ⟨j, hij⟩ := exists_gt i
    exact ⟨j, x i, subset_closure ⟨i, hij, rfl⟩,
      fun he ↦ disjoint_left.1 (hx i) he (subset_closure ⟨i, self_mem_Ici, rfl⟩)⟩

/-- An uncountable free sequence with compact initial closures rules out
any nullhomotopic embedding into a completely normal Hausdorff space. -/
theorem no_free [T2Space Y] [CompletelyNormalSpace Y] (e : C(X, Y))
    (he : IsEmbedding e) (hh : e.Nullhomotopic)
    (x : OmegaOne → X) (hk : ∀ i, IsCompact (closure (x '' Iio i))) :
    ¬∀ i, Disjoint (closure (x '' Iio i)) (closure (x '' Ici i)) := by
  intro hx
  have : T2Space X := he.t2Space
  obtain ⟨T⟩ := of_free hx hk
  exact T.not_nullhomotopic e he hh

end TopologyByExample.OrdinalContraction
