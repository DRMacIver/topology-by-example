/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Windows.Intersection

/-!
# Generated subalgebras of subiterations

A basic condition on a union is the meet of its restrictions to the
constituent windows. To verify this we strengthen finitely many times,
one coordinate of the condition's support at a time. Thus the algebra
on a union is generated as a complete subalgebra by the individual
images, even for an empty union.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Preparation

universe u

open BooleanForcing Assignment

namespace Engine

variable {I L : Type u} [Zero L] {d : Layout I} {s t v : Window d} (E : Engine d L)

variable {E} {p q : Assignment I L} {S : Set (Window d)}

private theorem joint_restrictions
    (h : ∀ s ∈ S, E.basic ⊤ q ≤ E.basic ⊤ (p.keep s))
    (f : Set I) (hf : f.Finite) :
    ∃ r, E.Le ⊤ r q ∧ ∀ i ∈ f, i ∈ sSup S → ∃ s ∈ S, i ∈ s ∧ E.Le s r p := by
  induction f, hf using Set.Finite.induction_on with
  | empty => exact ⟨q, Le.refl _ _, fun _ hi => hi.elim⟩
  | @insert i f _ _ ih =>
    obtain ⟨r, hr, hf⟩ := ih
    by_cases hi : i ∈ sSup S
    · obtain ⟨s, hs, his⟩ := Window.mem_sSup.mp hi
      obtain ⟨z, hzr, hzp⟩ :=
        RO.mem_principal_iff.mp (basic_le.mp (hr.basic.trans (h s hs))) r le_rfl
      have hz : E.Le ⊤ z r := hzr
      have hp : E.Le ⊤ z (p.keep s) := hzp
      refine ⟨z, hz.trans hr, ?_⟩
      rintro j (rfl | hj) hj'
      · exact ⟨s, hs, his, (hp.mono le_top).trans (keep_le _ le_rfl)⟩
      · obtain ⟨t, ht, hjt, ht'⟩ := hf j hj hj'
        exact ⟨t, ht, hjt, (hz.mono le_top).trans ht'⟩
    · refine ⟨r, hr, ?_⟩
      rintro j (rfl | hj) hj'
      · exact (hi hj').elim
      · exact hf j hj hj'

private theorem joint_le
    (h : ∀ s ∈ S, E.basic ⊤ q ≤ E.basic ⊤ (p.keep s)) :
    E.basic ⊤ q ≤ E.basic ⊤ (p.keep (sSup S : Window d)) := by
  refine basic_le_of_dense fun q' hq' => ?_
  obtain ⟨r, hr, hf⟩ := joint_restrictions
    (fun s hs => hq'.basic.trans (h s hs)) p.supp p.supp_finite
  refine ⟨r, hr, Le.basic (le_of_test ?_)⟩
  intro i _
  by_cases hi : i ∈ sSup S
  · rw [keep_in p hi]
    by_cases hn : p i = 0
    · rw [hn, Step.weakest]
      exact RO.mem_top _
    obtain ⟨s, _, his, hp⟩ := hf i hn hi
    exact hp.test his
  · rw [keep_out p hi, Step.weakest]
    exact RO.mem_top _

theorem emb_sSup_basic (E : Engine d L) (S : Set (Window d)) (p : Assignment I L) :
    E.emb le_top (E.basic (sSup S) p) = ⨅ s ∈ S, E.emb le_top (E.basic s p) := by
  apply le_antisymm
  · refine le_iInf fun s => le_iInf fun hs => ?_
    rw [← E.emb_emb (le_sSup hs) le_top]
    exact OrderHomClass.mono _ (E.basic_le_emb_basic (le_sSup hs) p)
  · simp only [emb_basic]
    apply RO.le_iff.mpr
    intro q hq
    have hq' : E.basic ⊤ q ≤ ⨅ s ∈ S, E.basic ⊤ (p.keep s) := basic_le.mpr hq
    exact basic_le.mp (joint_le (fun s hs => hq'.trans (iInf₂_le s hs)))

theorem image_sSup (E : Engine d L) (S : Set (Window d)) :
    E.image (sSup S) = sSup (E.image '' S) := by
  apply le_antisymm
  · rintro _ ⟨a, rfl⟩
    rw [← RO.iSup_principal a]
    simp only [map_iSup]
    refine CompleteSubalgebra.iSup_mem _ fun p => CompleteSubalgebra.iSup_mem _ fun _ => ?_
    rw [show RO.principal p = E.basic (sSup S) p from rfl]
    erw [E.emb_sSup_basic]
    refine CompleteSubalgebra.iInf_mem _ fun s => CompleteSubalgebra.iInf_mem _ fun hs => ?_
    have hl : E.image s ≤ sSup (E.image '' S) := le_sSup (Set.mem_image_of_mem _ hs)
    exact hl ⟨_, rfl⟩
  · refine sSup_le ?_
    rintro _ ⟨_, hs, rfl⟩
    exact image_mono (le_sSup hs)

/-- The subiterations respect arbitrary meets and joins in the lattice of
complete subalgebras of this specified ambient forcing. -/
def subiterations (E : Engine d L) :
    CompleteLatticeHom (Window d) (CompleteSubalgebra (E.Val ⊤)) where
  toFun := E.image
  map_sInf' := E.image_sInf
  map_sSup' := E.image_sSup

end Engine

end TopologyByExample.Forcing.Preparation
