/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.RemoteGood.Avoid
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# Remote points on a discrete product

Given a nonempty Tychonoff space, take an infinite cardinal μ bounding
the size of its topology and the space itself. With 2^μ summands the
independent columns supply simultaneous refinements avoiding all
nowhere dense sets and singletons. Use compactness to intersect the
closed sublevel sets of the extended separating functions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.RemoteGood

open Cardinal hiding univ
open scoped unitInterval

variable {X : Type} [TopologicalSpace X] [T35Space X] [Nonempty X]

/-- A rich set meets every cofinite set. -/
theorem Rich.meet {J B L : Type} [Nonempty B] {μ : Cardinal.{0}}
    {v : J → L × Set J → B} {t : Set L} {S : Set J} (hr : Rich μ v t S)
    (hm : ℵ₀ ≤ μ) {P : J → Prop} (hp : ∀ᶠ j in cofinite, P j) :
    ∃ j ∈ S, P j := by
  classical
  let E := {j | P j}ᶜ
  have he : E.Finite := hp
  have hle : #E ≤ μ := (mk_lt_aleph0_iff.mpr he.to_subtype).le.trans hm
  obtain ⟨j, hj, hn, -⟩ := hr ∅ (by simp) (by simp) (fun _ ↦ Classical.arbitrary B) E hle
  exact ⟨j, hj, not_not.mp hn⟩

theorem remote {A : Type} [Infinite A] [TopologicalSpace (Set A)] [DiscreteTopology (Set A)]
    (hx : #X ≤ #A) (hb : #(Zone X) ≤ #A) :
    ∃ p : StoneCech (Set A × X), IsRemotePoint p := by
  classical
  let J := Set A
  let L := {D : Set (J × X) // Forbidden D}
  have hj : #A ≤ #J := (cantor #A).le.trans_eq mk_set.symm
  have hi := (aleph0_le_mk A).trans hj
  have hl : #L ≤ #(Set J) := by
    apply le_trans (mk_subtype_le _)
    rw [mk_set, mk_set, mk_prod, lift_id, lift_id]
    exact power_le_power_left two_ne_zero
      ((mul_le_mul' le_rfl (hx.trans hj)).trans_eq (mul_eq_self hi))
  have hh : #(L × Set J) ≤ #(Set J) := by
    have hk : #J ≤ #(Set J) := (cantor #J).le.trans_eq mk_set.symm
    rw [mk_prod, lift_id, lift_id]
    exact (mul_le_mul' hl le_rfl).trans_eq (mul_eq_self (hi.trans hk))
  have : Nonempty (Zone X) := ⟨⟨univ, isOpen_univ, univ_nonempty⟩⟩
  obtain ⟨v, hv⟩ := columns hb hh
  have hr : Rich #A v ∅ univ := by
    intro s hs _ f E he
    obtain ⟨j, hj', h⟩ := hv s hs f E he
    exact ⟨j, mem_univ _, hj', h⟩
  obtain ⟨U, hu, hf⟩ := simultaneous v hr (aleph0_le_mk A) hb hj hl
    (fun D ↦ Separated D.val) fun D ↦ shrink D.property
  unfold Separated at hu
  choose f hone hlow using hu
  let K (D : L) := {z : StoneCech (J × X) |
    (stoneCechExtend (f D).continuous z).val ≤ 1 / 2}
  have hclosed (D : L) : IsClosed (K D) :=
    isClosed_le (continuous_stoneCechExtend (f D).continuous).subtypeVal continuous_const
  have hfin (s : Finset L) : (⋂ D ∈ s, K D).Nonempty := by
    have he : ∀ᶠ j in (cofinite : Filter J), ∀ D ∈ s, ∀ x ∈ (U D j).val,
        (f D (j, x) : ℝ) < 1 / 2 := (eventually_all_finset _).mpr fun D _ ↦ hlow D
    obtain ⟨j, ⟨x, hx⟩, hj⟩ := (hf s).meet (aleph0_le_mk A) he
    refine ⟨stoneCechUnit (j, x), mem_iInter₂.mpr fun D hd ↦ ?_⟩
    change (stoneCechExtend (f D).continuous (stoneCechUnit (j, x))).val ≤ 1 / 2
    rw [stoneCechExtend_stoneCechUnit]
    exact (hj D hd x (hx D hd)).le
  obtain ⟨z, hz⟩ := CompactSpace.iInter_nonempty hclosed hfin
  have misses (D : L) : z ∉ closure (stoneCechUnit '' D.val) := by
    intro hc
    have he : stoneCechExtend (f D).continuous z = 1 := by
      refine closure_minimal ?_ (isClosed_eq (continuous_stoneCechExtend (f D).continuous)
        continuous_const) hc
      rintro _ ⟨y, hy, rfl⟩
      exact (stoneCechExtend_stoneCechUnit _ _).trans (hone D y hy)
    have hn : (stoneCechExtend (f D).continuous z).val ≤ 1 / 2 := mem_iInter.mp hz D
    rw [he] at hn
    exact (by norm_num : ¬(1 : ℝ) ≤ 1 / 2) hn
  refine ⟨z, ?_, fun D hd ↦ misses ⟨D, forbidden_of_nowhere hd⟩⟩
  rintro ⟨t, rfl⟩
  exact misses ⟨{t}, forbidden_singleton t⟩ (subset_closure ⟨t, rfl, rfl⟩)

/-- Every nonempty Tychonoff space has a discrete product with a remote point. -/
theorem op986 : PearlTopologyProceedings1.PearlNewClassicDowEveryTychonoffDiscreteRemote := by
  intro X _ _ _
  let A := Set X ⊕ ℕ
  let : TopologicalSpace (Set A) := ⊥
  have : DiscreteTopology (Set A) := ⟨rfl⟩
  have hs : #(Set X) ≤ #A := mk_le_of_injective (Sum.inl_injective (β := ℕ))
  have hx : #X ≤ #(Set X) := by rw [mk_set]; exact (cantor _).le
  exact ⟨Set A, inferInstance, inferInstance,
    remote (hx.trans hs) ((mk_subtype_le _).trans hs)⟩

assert_standard_axioms op986

end TopologyByExample.OpenProblems.Resolved.RemoteGood
