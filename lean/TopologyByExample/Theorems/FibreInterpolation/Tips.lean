/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FibreInterpolation.Splice

/-!
# Retaining all end regions on a proper subcontinuum

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FibreInterpolation

open Set Filter Topology TopologicalSpace

variable {X : Type*} [MetricSpace X] {F : Set X}

/-- A proper subcontinuum can visit a finite list of nonempty open sets while avoiding
a specified point. Choose a different composant, then the largest of finitely many
subcontinua through a common point of that composant. -/
theorem Fibre.visit (hf : Fibre F) (a : F) {ι : Type*} [Finite ι] [Nonempty ι]
    (U : ι → Set X) (ho : ∀ i, IsOpen (U i)) (hu : ∀ i, (F ∩ U i).Nonempty) :
    ∃ K : NonemptyCompacts X, IsConnected (K : Set X) ∧ (K : Set X) ⊆ F ∧ a.val ∉ K ∧
      ∀ i, ((K : Set X) ∩ U i).Nonempty := by
  let := isCompact_iff_compactSpace.mp hf.compact
  let := isConnected_iff_connectedSpace.mp hf.connected
  let := hf.plural
  obtain ⟨b, -, hb⟩ := (indecomposable_of_nested hf.nested).exists_new_composant
    (countable_singleton a) isOpen_univ univ_nonempty
  have each (i : ι) : ∃ S : Set F, IsCompact S ∧ IsPreconnected S ∧ S ≠ univ ∧ b ∈ S ∧
      ∃ z ∈ S, z.val ∈ U i := by
    obtain ⟨x, hx, hx'⟩ := hu i
    obtain ⟨z, ⟨S, hc, hp, hs, hb', hz'⟩, hz⟩ :=
      (dense_composant b).exists_mem_open ((ho i).preimage continuous_subtypeVal) ⟨⟨x, hx⟩, hx'⟩
    exact ⟨S, hc, hp, hs, hb', z, hz', hz⟩
  choose S hc hp hs hb' hz using each
  obtain ⟨i, -, hi⟩ := finite_univ.exists_maximalFor S univ univ_nonempty
  have hin (j) : S j ⊆ S i := by
    rcases hf.nested _ _ (hc j) (hp j) (hc i) (hp i) ⟨b, hb' j, hb' i⟩ with h | h
    · exact h
    · exact hi (mem_univ j) h
  let K : NonemptyCompacts X :=
    ⟨⟨Subtype.val '' S i, (hc i).image continuous_subtypeVal⟩, ⟨_, b, hb' i, rfl⟩⟩
  refine ⟨K, ⟨K.nonempty, (hp i).image _ continuous_subtypeVal.continuousOn⟩, ?_, ?_, ?_⟩
  · rintro _ ⟨x, -, rfl⟩
    exact x.property
  · rintro ⟨x, hx, e⟩
    have : x = a := Subtype.ext e
    exact hb a rfl ⟨S i, hc i, hp i, hs i, this ▸ hx, hb' i⟩
  · intro j
    obtain ⟨x, hx, hx'⟩ := hz j
    exact ⟨_, ⟨x, hin j hx, rfl⟩, hx'⟩

variable {n : ℕ} {C E : Fin n → Set X}

theorem Fibre.visit_tips (hf : Fibre F) (hc : Links F C) (he : Links F E) (a : F) :
    ∃ K : NonemptyCompacts X, IsConnected (K : Set X) ∧ (K : Set X) ⊆ F ∧ a.val ∉ K ∧
      Hits K C E := by
  let U (i : Bool × Bool) := tip (if i.1 then C else E) (if i.2 then n - 1 else 0)
  have hu (i) : (F ∩ U i).Nonempty := by
    rcases i with ⟨_ | _, _ | _⟩
    · exact he.ends 0 (.inl rfl)
    · exact he.ends _ (.inr rfl)
    · exact hc.ends 0 (.inl rfl)
    · exact hc.ends _ (.inr rfl)
  obtain ⟨K, hk, hs, ha, hh⟩ := hf.visit a U (fun _ ↦ isOpen_tip _ _) hu
  refine ⟨K, hk, hs, ha, fun k e ↦ ?_⟩
  rcases e with rfl | rfl
  · exact ⟨hh (true, false), hh (false, false)⟩
  · exact ⟨hh (true, true), hh (false, true)⟩

theorem Hits.near {K : NonemptyCompacts X} (h : Hits K C E) :
    ∀ᶠ L : NonemptyCompacts X in 𝓝 K, Hits L C E := by
  have step (k) (hk : k = 0 ∨ k = n - 1) :=
    (hit_near (F := K) (isOpen_tip C k) (h k hk).1).and
      (hit_near (F := K) (isOpen_tip E k) (h k hk).2)
  filter_upwards [step 0 (.inl rfl), step (n - 1) (.inr rfl)] with L h₀ h₁ k e
  rcases e with rfl | rfl
  · exact h₀
  · exact h₁

end TopologyByExample.FibreInterpolation
