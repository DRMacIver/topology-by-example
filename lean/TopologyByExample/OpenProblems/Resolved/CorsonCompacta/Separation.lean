/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CorsonCompacta.Space
import TopologyByExample.Spaces.CompactHausdorffBatch8QSetCompacta

/-!
# Complete normality in the Gruenhage–Koszmider construction

The separation argument of Gruenhage and Koszmider, Fund. Math. 149 (1996), 143–166,
Proposition 1, extends to separated pairs. On a fixed level we use complete normality,
and on the tips we use finite selections of cones with clopen traces in every level.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.GruenhageKoszmider.Space

/-- Cover a Lindelöf set by countably many opens whose closures avoid a second set. -/
theorem lindelof_cover {Y : Type} [TopologicalSpace Y] [RegularSpace Y]
    {H J : Set Y} (hl : IsLindelof H) (hd : Disjoint H (closure J)) :
    ∃ U : ℕ → Set Y, (∀ n, IsOpen (U n)) ∧ (∀ n, Disjoint (closure (U n)) J) ∧
      H ⊆ ⋃ n, U n := by
  let B := {U : Set Y | IsOpen U ∧ Disjoint (closure U) J}
  have : Nonempty B := ⟨⟨∅, isOpen_empty, by simp⟩⟩
  have hs : H ⊆ ⋃ b : B, b.val := by
    intro x hx
    obtain ⟨K, hk, hkc, hsub⟩ := exists_mem_nhds_isClosed_subset
      (isClosed_closure.isOpen_compl.mem_nhds (show x ∈ (closure J)ᶜ from disjoint_left.1 hd hx))
    have hb : interior K ∈ B := ⟨isOpen_interior, disjoint_left.2 fun _ hy hz ↦
      hsub (closure_minimal interior_subset hkc hy) (subset_closure hz)⟩
    exact mem_iUnion.2 ⟨⟨_, hb⟩, mem_interior_iff_mem_nhds.2 hk⟩
  obtain ⟨f, hf⟩ := hl.indexed_countable_subcover _ (fun b ↦ b.property.1) hs
  exact ⟨fun n ↦ (f n).val, fun n ↦ (f n).property.1, fun n ↦ (f n).property.2, hf⟩

variable {A : Type} {G : System A} {H J : Set (Space G)}

/-- Separate a subset of tips with a common cutoff from an opposing set. -/
theorem expand_tips (S : Set A) (u : Set ℕ) (m : ℕ)
    (hS : ∀ a ∈ S, Disjoint (tail G a m) J ∧ ∀ n ≥ m, n ∈ G.X a → n ∈ u)
    (hJ : ∀ a, tip a ∈ J → ∃ k, ∀ n ≥ k, n ∈ G.X a → n ∉ u) :
    ∃ V : Set (Space G), IsOpen V ∧ tip '' S ⊆ V ∧ Disjoint (closure V) J := by
  obtain ⟨F, hf, hs, hc⟩ := G.cover S
  let B := fun n ↦ {b | b ∈ F n ∧ m ≤ n}
  let C := fun n ↦ ⋃ b ∈ B n, (G.L n).cone (G.word b n)
  have hC (n : ℕ) : IsClopen (C n) :=
    ((hf n).subset (show B n ⊆ F n from fun _ h ↦ h.1)).isClopen_biUnion
      fun _ _ ↦ (G.L n).clopen _
  let V : Set (Space G) := {z | match z with
    | tip a => a ∈ S
    | node n x => x ∈ C n}
  refine ⟨V, isOpen_iff.2 ⟨fun n ↦ (hC n).isOpen, ?_⟩, ?_, disjoint_left.2 ?_⟩
  · intro a ha
    obtain ⟨k, hk⟩ := hc a ha
    refine ⟨max k m, ?_⟩
    rintro (b | ⟨n, x⟩) hx
    · rw [(tip_mem _ _ _).1 hx]
      exact ha
    · obtain ⟨b, hb, he⟩ := mem_iUnion₂.1 (hk n ((le_max_left _ _).trans hx.1) hx.2.1 hx.2.2)
      exact mem_iUnion₂.2 ⟨b, ⟨hb, (le_max_right _ _).trans hx.1⟩, he⟩
  · rintro _ ⟨a, ha, rfl⟩
    exact ha
  · rintro (a | ⟨n, x⟩) hx hj
    · obtain ⟨k, hk⟩ := hJ a hj
      obtain ⟨z, hz, hzV⟩ := mem_closure_iff.1 hx _ (tail_open a k) rfl
      rcases z with b | ⟨n, x⟩
      · have he := (tip_mem _ _ _).1 hz
        subst b
        exact disjoint_left.1 (hS a hzV).1 rfl hj
      · obtain ⟨b, hb, -⟩ := mem_iUnion₂.1 (show x ∈ C n from hzV)
        obtain ⟨hbS, hnb⟩ := hs n hb.1
        exact hk n hz.1 hz.2.1 ((hS b hbS).2 n hb.2 hnb)
    · have hc' : x ∈ closure (C n) := by
        change x ∈ closure (node n ⁻¹' V)
        rw [← (node_open n).preimage_closure_eq_closure_preimage (node_cont n)]
        exact hx
      obtain ⟨b, hb, hxb⟩ := mem_iUnion₂.1 ((hC n).isClosed.closure_subset hc')
      obtain ⟨hbS, hnb⟩ := hs n hb.1
      exact disjoint_left.1 (hS b hbS).1 (show node n x ∈ tail G b m from ⟨hb.2, hnb, hxb⟩) hj

/-- The tips of one separated set have a countable cover by open sets whose closures
miss the other set. -/
theorem tip_cover (hd : Disjoint H (closure J)) :
    ∃ V : ℕ → Set (Space G), (∀ n, IsOpen (V n)) ∧ (∀ n, Disjoint (closure (V n)) J) ∧
      ∀ a, tip a ∈ H → ∃ n, tip a ∈ V n := by
  obtain ⟨u, hu⟩ := G.split (tip ⁻¹' H)
  let S := fun m ↦ {a | Disjoint (tail G a m) J ∧ ∀ n ≥ m, n ∈ G.X a → n ∈ u}
  have hJ (a : A) (ha : tip a ∈ J) : ∃ k, ∀ n ≥ k, n ∈ G.X a → n ∉ u := by
    obtain ⟨k, hk⟩ := hu a
    exact ⟨k, fun n hn hna hnu ↦ disjoint_left.1 hd ((hk n hn hna).1 hnu) (subset_closure ha)⟩
  choose V ho hs hc using fun m ↦ expand_tips (S m) u m (fun _ h ↦ h) hJ
  refine ⟨V, ho, hc, fun a ha ↦ ?_⟩
  obtain ⟨i, hi⟩ := hu a
  have h : tip a ∈ (closure J)ᶜ := disjoint_left.1 hd ha
  obtain ⟨j, hj⟩ := (isOpen_iff.1 isClosed_closure.isOpen_compl).2 a h
  refine ⟨max i j, hs _ ⟨a, ⟨disjoint_left.2 ?_, fun n hn hna ↦ ?_⟩, rfl⟩⟩
  · exact fun _ hx hy ↦ hj (tail_anti _ (le_max_right i j) hx) (subset_closure hy)
  · exact (hi n ((le_max_left _ _).trans hn) hna).2 ha

/-- On each clopen level use complete normality inside that level. -/
theorem level_cover (hd : Disjoint H (closure J)) (hd' : Disjoint (closure H) J)
    (n : ℕ) : ∃ V : Set (Space G), IsOpen V ∧ Disjoint (closure V) J ∧
      ∀ x, node n x ∈ H → node n x ∈ V := by
  have hsep : SeparatedNhds (node n ⁻¹' H) (node n ⁻¹' J) := by
    refine separatedNhds_iff_disjoint.2 (completely_normal ?_ ?_)
    · rw [← (node_open n).preimage_closure_eq_closure_preimage (node_cont n)]
      exact hd'.preimage _
    · rw [← (node_open n).preimage_closure_eq_closure_preimage (node_cont n)]
      exact hd.preimage _
  obtain ⟨U, W, hu, hw, hs, ht, hdis⟩ := hsep
  refine ⟨node n '' U, node_open n _ hu, disjoint_left.2 ?_, fun x hx ↦
    mem_image_of_mem _ (hs hx)⟩
  intro z hz hj
  obtain ⟨x, rfl⟩ := closure_minimal (image_subset_range _ _) (level_compact n).isClosed hz
  obtain ⟨_, ⟨y, hy, rfl⟩, ⟨w, hwu, he⟩⟩ := mem_closure_iff.1 hz _
    (node_open n _ hw) (mem_image_of_mem _ (ht hj))
  exact disjoint_left.1 hdis hwu ((node_inj n he).symm ▸ hy)

private theorem open_cover (hd : Disjoint H (closure J)) (hd' : Disjoint (closure H) J) :
    ∃ U : ℕ → Set (Space G), (∀ n, IsOpen (U n)) ∧
      (∀ n, Disjoint (closure (U n)) J) ∧ H ⊆ ⋃ n, U n := by
  obtain ⟨V, hV, hdV, ht⟩ := tip_cover hd
  choose W hW hdW hn using level_cover hd hd'
  refine ⟨fun n ↦ V n ∪ W n, fun n ↦ (hV n).union (hW n), fun n ↦ ?_, ?_⟩
  · rw [closure_union]
    exact disjoint_union_left.2 ⟨hdV n, hdW n⟩
  · rintro (a | ⟨n, x⟩) hx
    · obtain ⟨m, hm⟩ := ht a hx
      exact mem_iUnion.2 ⟨m, Or.inl hm⟩
    · exact mem_iUnion.2 ⟨n, Or.inr (hn n x hx)⟩

instance : CompletelyNormalSpace (Space G) where
  completely_normal H J hd' hd := by
    obtain ⟨U, hu, hdu, hH⟩ := open_cover hd hd'
    obtain ⟨V, hv, hdv, hJ⟩ := open_cover hd'.symm hd.symm
    exact separatedNhds_iff_disjoint.1
      (MrowkaQSetConstruction.separated_of_countable_open_covers hu hv hH hJ hdu hdv)

end TopologyByExample.GruenhageKoszmider.Space
