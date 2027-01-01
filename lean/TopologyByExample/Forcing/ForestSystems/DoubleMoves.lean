/-
Copyright (c) 2027 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.ForestSystems.DoubleNodes
public import TopologyByExample.Forcing.ForestSystems.ForestIso
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.Definability.PurePairs

/-!
# A doubled system moves a generic filter

A trace on a doubled system records the same decisions at each node and its image.
Thus a condition extending the doubled system and a condition from the submodel
also extends the image of the submodel condition.

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactLSpaces

open TransitiveModel ProperIteration PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {θ K₁ K₂ h T R p q s E a x : ZFSet.{u}} {j : ℕ}

private theorem nd_images (H : IsoPair V θ K₁ K₂ h) (ht : T ∈ V) (hsK : s ∈ K₁)
    (hs : IsSys T R s) (hn : Nd s j E a) :
    (∀ x, x ∈ apply h E ↔ ∃ y ∈ E, apply h y = x) ∧
      (∀ x, x ∈ apply h a ↔ ∃ y ∈ a, apply h y = x) := by
  have hw := H.model₁.countable_subset hsK (isCountableIn_sys ht (H.model₁.trans hsK) hs) hn
  obtain ⟨hE, ha⟩ := H.model₁.unpair (H.model₁.unpair hw).2
  exact ⟨fun _ ↦ H.mem_image hE (isCountableIn_of_finite (H.model₁.trans hE) (hs.fin hn)),
    fun _ ↦ H.mem_image ha (isCountableIn_of_finite (H.model₁.trans ha)
      ((hs.fin hn).subset fun _ hx ↦ hs.mem hn hx))⟩

/-- If a forest node in the submodel occurs in some system, it occurs in one in the submodel. -/
theorem exists_system_of_inDom_submodel (ht : T ∈ V) (hm : Model V θ K₁)
    (hC : conds V T R ∈ K₁) (hp : p ∈ conds V T R) (hxK : x ∈ K₁) (hx : InDom p x) :
    ∃ r ∈ conds V T R, r ∈ K₁ ∧ InDom r x := by
  let F (ρ : ℕ → ZFSet.{u}) := ∃ i w, ZFSet.pair i w ∈ ρ 0 ∧
    ∃ E a, w = ZFSet.pair E a ∧ ρ 1 ∈ E
  have hF : PureDelta0 F :=
    PureDelta0.bex_pair_mem 0 (PureDelta0.bex_pair 0 (PureDelta0.mem 5 1))
  obtain ⟨j, E, a, hn, hxE⟩ := hx
  obtain ⟨r, hrK, hr, hxr⟩ := hm.witness hC hF [x] (by simp [hxK])
    (fun _ _ ↦ Iff.rfl) ⟨p, hp, zfNat j, ZFSet.pair E a, hn, E, a, rfl, hxE⟩
  obtain ⟨i, w, hi, E', a', rfl, hxE'⟩ := hxr
  obtain ⟨k, _, _, he⟩ := ((mem_conds ht).mp hr).2.shape _ hi
  refine ⟨r, hr, hrK, k, E', a', ?_, hxE'⟩
  unfold Nd
  rwa [← (ZFSet.pair_inj.mp he).1]

/-- Doubling a system on all the submodel's nodes gives a condition that moves the generic
filter along the isomorphism whenever the set of conditions is fixed. -/
theorem moves_of_double (ht : IsThinTree V T R) (hp : IsSys T R p) (m : Mirrors T R p h)
    (d : IsDouble p h q) (hdom : ∀ x, InDom p x ↔ x ∈ T ∧ x ∈ K₁)
    (H : IsoPair V θ K₁ K₂ h) (hC : conds V T R ∈ K₁)
    (hfix : apply h (conds V T R) = conds V T R) :
    Moves (sysPoset ht.mem ht.rel_mem) K₁ h q := by
  intro s hsK hsP v hvq hvs
  have hs := ((mem_conds ht.mem).mp hsP).2
  have hs'P := hfix ▸ (H.mem_iff hsK hC).mp hsP
  obtain ⟨hvP, _, hvq⟩ := sysPoset_le.mp hvq
  obtain ⟨_, _, hvs⟩ := sysPoset_le.mp hvs
  have hsp {x} (hx : InDom s x) : InDom p x := by
    have hxK := inDom_mem_submodel H.model₁ ht.mem hsK hs hx
    obtain ⟨j, E, a, hn, hxE⟩ := hx
    exact (hdom x).mpr ⟨hs.sub hn hxE, hxK⟩
  have hImage {x} := isSys_inDom_map_iff (y := x) H ht.mem hsK hs
  refine sysPoset_le.mpr ⟨hvP, hs'P, ?_, ?_⟩
  · intro x hx
    obtain ⟨y, hy, rfl⟩ := hImage.mp hx
    exact hvq.1 _ (d.dom.mpr (.inr ⟨y, hsp hy, rfl⟩))
  · intro j E a hn
    obtain ⟨i, F, b, hnq, hq⟩ := hvq.2 j E a hn
    obtain ⟨P, B, hnp, rfl, rfl⟩ := d.nd.mp hnq
    obtain ⟨k, A, c, hns, hsTrace⟩ := hvs.2 j E a hn
    have hP (x) (hx : x ∈ P) : InDom p x := hnp.inDom hx
    have hB (x) (hx : x ∈ B) : InDom p x := hnp.inDom (hp.mem hnp hx)
    have hE {x} (hx : InDom p x) : x ∈ E ↔ apply h x ∈ E := by
      have hxq := d.dom.mpr (.inl hx)
      have hhq := d.dom.mpr (.inr ⟨x, hx, rfl⟩)
      calc
        x ∈ E ↔ x ∈ dup h P := ⟨fun hxE ↦ hq.2.1 _ hxE hxq, fun hxP ↦ hq.1 hxP⟩
        _ ↔ x ∈ P := m.orig ht hp hP hx
        _ ↔ apply h x ∈ dup h P := (m.copy ht hp hP hx).symm
        _ ↔ apply h x ∈ E := ⟨fun hxP ↦ hq.1 hxP, fun hxE ↦ hq.2.1 _ hxE hhq⟩
    have ha {x} (hx : InDom p x) : x ∈ a ↔ apply h x ∈ a := by
      have hxq := d.dom.mpr (.inl hx)
      have hhq := d.dom.mpr (.inr ⟨x, hx, rfl⟩)
      rw [hq.2.2 _ hxq, hq.2.2 _ hhq, m.orig ht hp hB hx, m.copy ht hp hB hx]
    obtain ⟨hA, hc⟩ := nd_images H ht.mem hsK hs hns
    refine ⟨k, _, _, nd_map H ht.mem hsK hs hns, ?_, ?_, ?_⟩
    · intro x hx
      obtain ⟨y, hy, rfl⟩ := (hA x).mp hx
      exact (hE (hsp (hns.inDom hy))).mp (hsTrace.1 hy)
    · intro x hx hxdom
      obtain ⟨y, hy, rfl⟩ := hImage.mp hxdom
      exact (hA _).mpr ⟨y, hsTrace.2.1 _ ((hE (hsp hy)).mpr hx) hy, rfl⟩
    · intro x hx
      obtain ⟨y, hy, rfl⟩ := hImage.mp hx
      have hh : apply h y ∈ apply h c ↔ y ∈ c := by
        refine ⟨fun hcy ↦ ?_, fun hcy ↦ (hc _).mpr ⟨y, hcy, rfl⟩⟩
        obtain ⟨z, hz, he⟩ := (hc _).mp hcy
        exact m.inj (hsp (hns.inDom (hs.mem hns hz))) (hsp hy) he ▸ hz
      exact (ha (hsp hy)).symm.trans ((hsTrace.2.2 _ hy).trans hh.symm)

assert_standard_axioms moves_of_double
assert_standard_axioms exists_system_of_inDom_submodel

end TopologyByExample.Forcing.CompactLSpaces
