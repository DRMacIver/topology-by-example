/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaPairedFour
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Injections respecting sequences at one point

All five local α-properties pass backwards along injections that
preserve and reflect limits of sequences at the chosen point.
This condition passes to arbitrary products. In T₁ spaces one can
equivalently ask about the convergence of sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
  {x : X} {f : X → Y} {g : Y → Z} {k : Kind}

/-- Convergence of sets can be tested with injective sequences. -/
theorem converges_iff_injections {S : Set X} :
    Converges x S ↔ ∀ a : ℕ → X, Injective a → (∀ n, a n ∈ S) → Tendsto a atTop (𝓝 x) := by
  constructor
  · intro h a hi hs U hu
    rw [← Nat.cofinite_eq_atTop]
    exact mem_cofinite.mpr (((h U hu).preimage hi.injOn).subset fun i hn ↦ ⟨hs i, hn⟩)
  intro h U hu
  by_contra hn
  let a := (show (S \ U).Infinite from hn).natEmbedding _
  have ht := h _ (Subtype.val_injective.comp a.injective) fun i ↦ (a i).property.1
  obtain ⟨n, hh⟩ := (ht.eventually hu).exists
  exact (a n).property.2 hh

/-- A converging range suffices provided each nonlimit value is used only finitely often. -/
theorem tendsto_iff_range [T1Space X] {a : ℕ → X} :
    Tendsto a atTop (𝓝 x) ↔ Converges x (range a) ∧ ∀ b ≠ x, (a ⁻¹' {b}).Finite := by
  refine ⟨fun h ↦ ⟨converges_range_of_tendsto h, fun b hb ↦ ?_⟩, fun ⟨h, he⟩ U hu ↦ ?_⟩
  · rw [← Nat.cofinite_eq_atTop] at h
    have ht := h (isClosed_singleton.isOpen_compl.mem_nhds hb.symm)
    simpa only [preimage_compl, compl_compl] using mem_cofinite.mp ht
  rw [← Nat.cofinite_eq_atTop]
  refine mem_cofinite.mpr (((h U hu).biUnion fun b hb ↦
    he b (fun e ↦ hb.2 (e.symm ▸ mem_of_mem_nhds hu))).subset ?_)
  exact fun n hn ↦ mem_iUnion₂.mpr ⟨a n, ⟨mem_range_self n, hn⟩, rfl⟩

/-- A pointwise test for transferring every α-property at once. -/
structure Matches (x : X) (f : X → Y) : Prop where
  /-- Values are kept distinct. -/
  inj : Injective f
  /-- Limits at the given point agree in both directions. -/
  tendsto : ∀ a : ℕ → X, Tendsto (f ∘ a) atTop (𝓝 (f x)) ↔ Tendsto a atTop (𝓝 x)

namespace Matches

/-- Matching sequences suffice to match arbitrary converging sets. -/
theorem sets (h : Matches x f) (S : Set X) :
    Converges (f x) (f '' S) ↔ Converges x S := by
  rw [converges_iff_injections, converges_iff_injections]
  constructor
  · exact fun hs a ha hm ↦ (h.tendsto a).mp (hs _ (h.inj.comp ha)
      fun i ↦ mem_image_of_mem _ (hm i))
  intro hs a ha hm
  choose b hb he using hm
  have he' : f ∘ b = a := funext he
  rw [← he'] at ha ⊢
  exact (h.tendsto b).mpr (hs b (Injective.of_comp ha) hb)

/-- For T₁ spaces a comparison using sets is enough. -/
theorem of_sets [T1Space X] [T1Space Y] (hi : Injective f)
    (h : ∀ S : Set X, Converges (f x) (f '' S) ↔ Converges x S) : Matches x f := by
  refine ⟨hi, fun a ↦ ?_⟩
  rw [tendsto_iff_range, tendsto_iff_range, range_comp, h]
  refine and_congr_right fun _ ↦ ⟨fun hs b hb ↦ ?_, fun hs b hb ↦ ?_⟩
  · exact (hs _ (hi.ne hb)).subset fun i he ↦ congrArg f (show a i = b from he)
  by_cases hm : b ∈ range f
  · obtain ⟨c, rfl⟩ := hm
    exact (hs c fun h ↦ hb (congrArg _ h)).subset fun i hh ↦ hi hh
  exact finite_empty.subset fun i he ↦ (hm ⟨a i, he⟩).elim

/-- Reflect the local selection property. -/
theorem selects (h : Matches x f) (hs : Selects k (f x)) : Selects k x :=
  hs.restrict h.inj h.sets

/-- The comparison can be composed. -/
theorem comp (hg : Matches (f x) g) (hf : Matches x f) : Matches x (g ∘ f) :=
  ⟨hg.inj.comp hf.inj, fun a ↦ (hg.tendsto (f ∘ a)).trans (hf.tendsto a)⟩

/-- The identity at a point. -/
theorem id (x : X) : Matches x _root_.id := ⟨injective_id, fun _ ↦ Iff.rfl⟩

/-- Products with one fixed factor. -/
theorem prod (h : Matches x f) (z : Z) : Matches (z, x) (Prod.map _root_.id f) := by
  refine ⟨Injective.prodMap injective_id h.inj, fun a ↦ ?_⟩
  have he := h.tendsto fun n ↦ (a n).2
  exact ⟨fun ht ↦ ht.fst_nhds.prodMk_nhds (he.mp ht.snd_nhds),
    fun ht ↦ ht.fst_nhds.prodMk_nhds (he.mpr ht.snd_nhds)⟩

/-- No cardinal bound is needed for the comparison itself. -/
theorem pi {I : Type*} {B C : I → Type*} [∀ i, TopologicalSpace (B i)]
    [∀ i, TopologicalSpace (C i)] {p : ∀ i, B i} {F : ∀ i, B i → C i}
    (h : ∀ i, Matches (p i) (F i)) :
    Matches p (fun u i ↦ F i (u i)) := by
  refine ⟨fun a b he ↦ funext fun i ↦ (h i).inj (congrFun he i), fun a ↦ ?_⟩
  rw [tendsto_pi_nhds, tendsto_pi_nhds]
  exact forall_congr' fun i ↦ (h i).tendsto fun n ↦ a n i

end Matches

end TopologyByExample.Alpha
