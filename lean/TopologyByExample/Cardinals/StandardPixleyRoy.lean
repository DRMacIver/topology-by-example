/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.SpacesAdvanced
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Independent families and local bases in Pixley–Roy spaces

Each finite membership pattern in an independent family can be realised on
a set of full cardinality, by repeating each point of an independent example.
Local bases in the Pixley–Roy hyperspace are assembled from those at finitely
many points. At singleton sets this estimate is exact.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Topology

namespace TopologyByExample.Cardinals

universe u

/-- On any infinite set there are as many independent subsets as its power
set, with every finite prescription realised by a set of full cardinality. -/
theorem exists_independent_family (X : Type u) [Infinite X] :
    ∃ f : Set X → Set X, Function.Injective f ∧
      ∀ P N : Finset (Set X), Disjoint P N →
        #((⋂ s ∈ P, f s) ∩ (⋂ s ∈ N, (f s)ᶜ) : Set X) = #X := by
  obtain ⟨e⟩ : Nonempty ((IndepCarrier X × X) ≃ X) := Cardinal.eq.mp (by
    rw [mk_prod, lift_id, lift_id, mk_indepCarrier, mul_eq_self (aleph0_le_mk X)])
  let f (S : Set X) := (fun x ↦ (e.symm x).1) ⁻¹' indepSet S
  have h (P N : Finset (Set X)) (hd : Disjoint P N) :
      #((⋂ s ∈ P, f s) ∩ (⋂ s ∈ N, (f s)ᶜ) : Set X) = #X := by
    obtain ⟨p, hp, hn⟩ := (indepSet_bool_comb_infinite P N hd).nonempty
    apply le_antisymm (mk_set_le _)
    have hm (x : X) : e (p, x) ∈ (⋂ s ∈ P, f s) ∩ (⋂ s ∈ N, (f s)ᶜ) := by
      simpa only [f, mem_inter_iff, mem_iInter, mem_compl_iff, mem_preimage,
        e.symm_apply_apply] using And.intro hp hn
    exact mk_le_of_injective (f := fun x ↦
      (⟨e (p, x), hm x⟩ : ↥((⋂ s ∈ P, f s) ∩ (⋂ s ∈ N, (f s)ᶜ) : Set X)))
      fun _ _ he ↦ (Prod.mk.inj (e.injective (congrArg Subtype.val he))).2
  refine ⟨f, ?_, h⟩
  intro A B he
  by_contra hn
  have hc := h {A} {B} (Finset.disjoint_singleton.mpr hn)
  apply (aleph0_pos.trans_le (aleph0_le_mk X)).ne
  simpa [he] using hc

/-- Character is preserved under the Pixley–Roy construction on finite sets. -/
theorem PixleyRoy.character_eq (X : Type u) [TopologicalSpace X] :
    character (PixleyRoy X) = character X := by
  classical
  apply le_antisymm
  · have hk := aleph0_le_character X
    rw [character_le_iff hk]
    intro F
    choose B ho hb hc using fun x : F.toFinset ↦
      (character_le_iff hk).mp le_rfl x.val
    let D := ⋃ x, B x
    have hd : #D ≤ character X := (mk_iUnion_le _).trans
      ((mul_le_mul' (mk_le_aleph0.trans hk) (ciSup_le' hc)).trans_eq (mul_eq_self hk))
    let U (S : Finset D) := ⋃ b ∈ S, b.val
    let J := {S : Finset D | (F.toFinset : Set X) ⊆ U S}
    let V (j : J) := interval F.toFinset (U j.val)
    refine ⟨range V, ?_, ?_, mk_range_le.trans ((mk_set_le _).trans
      ((mk_finset_le_max_aleph0 D).trans (max_le hk hd)))⟩
    · rintro _ ⟨j, rfl⟩
      refine ⟨isOpen_interval _ (isOpen_biUnion fun b _ ↦ ?_), Subset.rfl, j.property⟩
      obtain ⟨x, hx⟩ := mem_iUnion.mp b.property
      exact (ho x _ hx).1
    intro W hw hw'
    obtain ⟨T, ht, hT, hs⟩ := PixleyRoy.isOpen_iff.mp hw F hw'
    choose b hB hsub using fun x : F.toFinset ↦ hb x T ht (hT x.property)
    let g (x : F.toFinset) : D := ⟨b x, mem_iUnion.mpr ⟨x, hB x⟩⟩
    let S := F.toFinset.attach.image g
    have hS : S ∈ J := fun x hx ↦ mem_iUnion₂.mpr
      ⟨g ⟨x, hx⟩, Finset.mem_image_of_mem _ (Finset.mem_attach _ _), (ho _ _ (hB ⟨x, hx⟩)).2⟩
    refine ⟨_, mem_range_self (f := V) ⟨S, hS⟩, fun G hG ↦ hs ⟨hG.1, hG.2.trans ?_⟩⟩
    intro x hx
    obtain ⟨c, hc, hx'⟩ := mem_iUnion₂.mp hx
    obtain ⟨z, _, rfl⟩ := Finset.mem_image.mp hc
    exact hsub z hx'
  have hk := aleph0_le_character (PixleyRoy X)
  rw [character_le_iff hk]
  intro x
  obtain ⟨B, ho, hb, hc⟩ := (character_le_iff hk).mp le_rfl (single x)
  choose V hv hx hs using fun b : B ↦
    PixleyRoy.isOpen_iff.mp (ho _ b.property).1 _ (ho _ b.property).2
  refine ⟨range V, ?_, ?_, mk_range_le.trans hc⟩
  · rintro _ ⟨b, rfl⟩
    exact ⟨hv b, hx b (Finset.mem_singleton_self _)⟩
  intro W hw hxw
  obtain ⟨b, hB, hsub⟩ := hb _ (isOpen_interval {x} hw)
    (show single x ∈ _ from ⟨Subset.rfl, by simpa [single] using hxw⟩)
  let j : B := ⟨b, hB⟩
  refine ⟨_, mem_range_self j, ?_⟩
  intro y hy
  have hg : (⟨{x, y}⟩ : PixleyRoy X) ∈ interval (single x).toFinset (V j) := by
    refine ⟨?_, ?_⟩
    · simp [single]
    simp only [Finset.coe_insert, Finset.coe_singleton]
    exact insert_subset (hx j (Finset.mem_singleton_self _)) (singleton_subset_iff.mpr hy)
  exact (hsub (hs j hg)).2 (show y ∈ ({x, y} : Finset X) by simp)

assert_standard_axioms exists_independent_family
assert_standard_axioms PixleyRoy.character_eq

end TopologyByExample.Cardinals
