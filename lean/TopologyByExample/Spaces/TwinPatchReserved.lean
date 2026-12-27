/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TwinPatchSpread

/-!
# Isolated points held in reserve

The marked sample only uses countably many of the reserved codes.
The full carrier retains continuum many disjoint open singletons.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TwinPatches

open Set Topology Cardinal BernsteinRecursion

/-- An injection into the isolated points. -/
def Carrier.ManyIsolated (D : Carrier) : Prop :=
  ∃ f : Code → D.Space, Function.Injective f ∧ ∀ a, IsOpen ({f a} : Set D.Space)

theorem Forest.Marked.many {T : Forest} (h : T.Marked) :
    (Carrier.full T.system).ManyIsolated := by
  let e : Code ≃ Index := (Cardinal.eq.mp (code_size.trans cardinal_index.symm)).some
  let p := fun a : Code ↦ (reserve (e a), false)
  let g : Code → (Carrier.full T.system).Space :=
    fun a ↦ ⟨T.system.point (p a), mem_univ _⟩
  refine ⟨g, ?_, fun a ↦ ?_⟩
  · intro a b hab
    have he : p a = p b := T.system.point.injective (congrArg Subtype.val hab)
    have hf : reserve (e a) = reserve (e b) := congrArg Prod.fst he
    exact e.injective (reserve_injective hf)
  have he : T.system.sheet (p a) = {T.system.point (p a)} := by
    change T.system.point '' T.patch (p a) = _
    rw [T.singleton (x := p a) (h.free (e a)), image_singleton]
  have ho := T.system.open_sheet (p a)
  rw [he] at ho
  have ht : ({g a} : Set (Carrier.full T.system).Space) =
      Subtype.val ⁻¹' {T.system.point (p a)} := by
    ext x
    exact ⟨fun h ↦ congrArg Subtype.val h, fun h ↦ Subtype.ext h⟩
  rw [ht]
  exact ho.preimage continuous_subtypeVal

theorem Carrier.not_ccc (D : Carrier) (h : D.ManyIsolated) :
    ¬∀ S : Set (Set D.Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  obtain ⟨f, hi, ho⟩ := h
  let u := fun a : Code ↦ ({f a} : Set D.Space)
  have hu : Function.Injective u := singleton_injective.comp hi
  intro hc
  have hs : (range u).Countable := by
    apply hc
    · exact forall_mem_range.mpr fun a ↦ ⟨ho a, singleton_nonempty _⟩
    · rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ h
      exact disjoint_singleton.mpr (fun e ↦ h (congrArg (fun x : D.Space ↦ ({x} : Set D.Space)) e))
  exact aleph0_lt_continuum.not_ge ((mk_range_eq _ hu |>.trans code_size).symm.trans_le
    hs.le_aleph0)

end TopologyByExample.TwinPatches
