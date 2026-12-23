/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tall.Filters
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.Layer029

/-!
# Meeting dense requirements in small posets

Pull an order of size at most ℵ₂ back to ω₂, and push the resulting directed set forward.
Dense requirements may be given by a definable relation indexed by a set of size at most ℵ₂.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Tall

open TransitiveModel

variable {N : Set ZFSet.{u}} [TransitiveModel N] {W : ZFSet.{u}}

/-- A surjection taking zero to the top of the order. -/
private theorem onto (Q : ForcingPoset N) (hW : W ∈ N) (h0 : ∅ ∈ W)
    (hi : HasInjectionIn N Q.P W) :
    ∃ π ∈ N, ZFSet.IsFunc W Q.P π ∧ apply π ∅ = Q.one ∧
      ∀ p ∈ Q.P, ∃ x ∈ W, apply π x = p := by
  obtain ⟨s, hs, hsf, hss⟩ := hasSurjectionIn_of_hasInjectionIn Q.P_mem hW Q.one_mem_P hi
  obtain ⟨a, ha, hat⟩ := hss _ Q.one_mem_P
  have haN := trans hW ha
  let U (x p : ZFSet.{u}) := (x = ∅ ∧ ZFSet.pair a p ∈ s) ∨
    (x = a ∧ ZFSet.pair ∅ p ∈ s) ∨ (x ≠ ∅ ∧ x ≠ a ∧ ZFSet.pair x p ∈ s)
  have hu : Definable2 N U := by zfdef
  have hsi := isFunction_of_isFunc hsf
  have hsp {x : ZFSet.{u}} (hx : x ∈ W) : ZFSet.pair x (apply s x) ∈ s :=
    pair_apply_mem hsi ((dom_eq_of_isFunc hsf).symm ▸ hx)
  obtain ⟨π, hπ, hπf, hπs⟩ := exists_selector_of_definable hW Q.P_mem hu fun x hx ↦ by
    by_cases h : x = ∅
    · exact ⟨_, Q.one_mem_P, Or.inl ⟨h, hat⟩⟩
    by_cases h' : x = a
    · exact ⟨_, apply_mem_codomain hsf h0, Or.inr (Or.inl ⟨h', hsp h0⟩)⟩
    exact ⟨_, apply_mem_codomain hsf hx, Or.inr (Or.inr ⟨h, h', hsp hx⟩)⟩
  have hz : apply π ∅ = Q.one := by
    rcases hπs ∅ h0 with ⟨-, h⟩ | ⟨he, h⟩ | ⟨he, -⟩
    · exact hsi.2 _ _ _ h hat
    · exact hsi.2 _ _ _ (he ▸ h : ZFSet.pair a (apply π ∅) ∈ s) hat
    · exact (he rfl).elim
  refine ⟨π, hπ, hπf, hz, fun p hp ↦ ?_⟩
  obtain ⟨x, hx, hxp⟩ := hss p hp
  by_cases h : x = a
  · exact ⟨_, h0, hz.trans (hsi.2 _ _ _ hat (h ▸ hxp))⟩
  by_cases h' : x = ∅
  · subst x
    refine ⟨a, ha, ?_⟩
    rcases hπs a ha with ⟨he, -⟩ | ⟨-, h⟩ | ⟨-, he, -⟩
    exacts [(h he.symm).elim, hsi.2 _ _ _ h hxp, (he rfl).elim]
  refine ⟨x, hx, ?_⟩
  rcases hπs x hx with ⟨he, -⟩ | ⟨he, -⟩ | ⟨-, -, hs⟩
  exacts [(h' he).elim, (h he).elim, hsi.2 _ _ _ hs hxp]

private theorem accept_of_pullback {Q : ForcingPoset N} (hc : HasCCC N Q)
    {R π : ZFSet.{u}} (hπ : π ∈ N) (hπf : ZFSet.IsFunc W Q.P π) (hπ0 : apply π ∅ = Q.one)
    (hπs : ∀ p ∈ Q.P, ∃ x ∈ W, apply π x = p)
    (hr : ∀ x ∈ W, ∀ y ∈ W, ZFSet.pair x y ∈ R ↔ Q.Le (apply π x) (apply π y)) :
    Accept N (aleph1In N) W R := by
  refine ⟨fun x hx ↦ (hr x hx x hx).mpr (Q.le_refl _ (apply_mem_codomain hπf hx)),
    fun x hx e he he0 ↦ (hr x hx e he).mpr ?_, fun x hx y hy z hz h1 h2 ↦
      (hr x hx z hz).mpr (Q.le_trans ((hr x hx y hy).mp h1) ((hr y hy z hz).mp h2)),
    fun A hA ha hanti f hf hfi ↦ ?_⟩
  · rw [he0, hπ0]
    exact Q.le_one _ (apply_mem_codomain hπf hx)
  have hpf := isFunction_of_isFunc hπf
  have hpp {x} (hx : x ∈ W) : ZFSet.pair x (apply π x) ∈ π :=
    pair_apply_mem hpf ((dom_eq_of_isFunc hπf).symm ▸ hx)
  have inc {x y} (hx : x ∈ A) (hy : y ∈ A) (hne : x ≠ y) :
      ¬ Q.Compat (apply π x) (apply π y) := by
    rintro ⟨p, hp, h1, h2⟩
    obtain ⟨z, hz, rfl⟩ := hπs p hp
    exact hanti x hx y hy hne ⟨z, hz, (hr z hz x (ha hx)).mpr h1, (hr z hz y (ha hy)).mpr h2⟩
  let B := ZFSet.sep (fun p ↦ ∃ x ∈ A, ZFSet.pair x p ∈ π) Q.P
  have hB : B ∈ N := sep_mem_of_definable (by zfdef) Q.P_mem
  have hb : Q.IsAntichain B := by
    refine ⟨ZFSet.sep_subset, fun p hp q hq hne h ↦ ?_⟩
    obtain ⟨-, x, hx, hxp⟩ := ZFSet.mem_sep.mp hp
    obtain ⟨-, y, hy, hyq⟩ := ZFSet.mem_sep.mp hq
    rw [← apply_eq_of_mem hpf hxp, ← apply_eq_of_mem hpf hyq] at hne h
    exact inc hx hy (fun e ↦ hne (e ▸ rfl)) h
  have hi : HasInjectionIn N A B := by
    refine hasInjectionIn_of_uniqueCode hA hB (R := fun x p ↦ ZFSet.pair x p ∈ π) (by zfdef)
      (fun x hx ↦ ⟨_, ZFSet.mem_sep.mpr ⟨apply_mem_codomain hπf (ha hx), x, hx, hpp (ha hx)⟩,
        hpp (ha hx)⟩) fun x hx y hy p hp h1 h2 ↦ ?_
    by_contra hne
    apply inc hx hy hne
    rw [apply_eq_of_mem hpf h1, apply_eq_of_mem hpf h2]
    have hp' := hb.1 hp
    exact ⟨p, hp', Q.le_refl _ hp', Q.le_refl _ hp'⟩
  exact not_isCountableIn_aleph1In (isCountableIn_of_hasInjectionIn aleph1In_mem hA
    ⟨f, hf, hfi⟩ (isCountableIn_of_hasInjectionIn hA hB hi (hc B hB hb)))

/-- Every pullback of a poset satisfying `C` passes the test `A`. -/
def Pulls (N : Set ZFSet.{u}) [TransitiveModel N] (W : ZFSet.{u}) (A : ZFSet.{u} → Prop)
    (C : ForcingPoset N → Prop) : Prop :=
  ∀ Q : ForcingPoset N, C Q → ∀ R π, π ∈ N → ZFSet.IsFunc W Q.P π → apply π ∅ = Q.one →
    (∀ p ∈ Q.P, ∃ x ∈ W, apply π x = p) →
    (∀ x ∈ W, ∀ y ∈ W, ZFSet.pair x y ∈ R ↔ Q.Le (apply π x) (apply π y)) → A R

theorem pulls_accept : Pulls N W (Accept N (aleph1In N) W) (HasCCC N) :=
  fun _ hc _ _ hπ hπf hπ0 hπs hr ↦ accept_of_pullback hc hπ hπf hπ0 hπs hr

/-- Directed sets meeting small families of dense requirements on small posets satisfying `C`. -/
def MeetFor (N : Set ZFSet.{u}) [TransitiveModel N] (W : ZFSet.{u})
    (C : ForcingPoset N → Prop) : Prop :=
  ∀ Q : ForcingPoset N, C Q → HasInjectionIn N Q.P W →
    ∀ A ∈ N, HasInjectionIn N A W →
      ∀ D : ZFSet.{u} → ZFSet.{u} → Prop, Definable2 N D →
        (∀ a ∈ A, ∀ p ∈ Q.P, ∃ q ∈ Q.P, D a q ∧ Q.Le q p) →
          ∃ H ∈ N, H ⊆ Q.P ∧ (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, Q.Le r p ∧ Q.Le r q) ∧
            ∀ a ∈ A, ∃ p ∈ H, D a p

/-- Pull an order back along a surjection, and project the directed set back to the order. -/
theorem RowsFor.meetAt {A : ZFSet.{u} → Prop} {C : ForcingPoset N → Prop}
    (h : RowsFor N W A) (hW : W ∈ N) (h0 : ∅ ∈ W) (ht : Pulls N W A C) :
    MeetFor N W C := by
  intro Q hc hQ A hA hi D hD hd
  have hP := Q.P_mem
  have hL := Q.le_mem
  obtain ⟨π, hπ, hπf, hπ0, hπs⟩ := onto Q hW h0 hQ
  have hpf := isFunction_of_isFunc hπf
  have hpp {x} (hx : x ∈ W) : ZFSet.pair x (apply π x) ∈ π :=
    pair_apply_mem hpf ((dom_eq_of_isFunc hπf).symm ▸ hx)
  let R := ZFSet.pairSep (fun x y ↦ ∃ p ∈ Q.P, ∃ q ∈ Q.P, ZFSet.pair x p ∈ π ∧
    ZFSet.pair y q ∈ π ∧ ZFSet.pair p q ∈ Q.le) W W
  have hR : R ∈ N := pairSep_mem (by zfdef) hW hW
  have hr (x) (hx : x ∈ W) (y) (hy : y ∈ W) :
      ZFSet.pair x y ∈ R ↔ Q.Le (apply π x) (apply π y) := by
    refine Filling.pair_mem_pairSep.trans ⟨?_, fun h ↦ ⟨hx, hy, _, apply_mem_codomain hπf hx, _,
      apply_mem_codomain hπf hy, hpp hx, hpp hy, h⟩⟩
    rintro ⟨-, -, p, -, q, -, h1, h2, h3⟩
    rwa [apply_eq_of_mem hpf h1, apply_eq_of_mem hpf h2]
  obtain ⟨f, hf, hfi⟩ := hi
  let E := ZFSet.pairSep (fun i x ↦ ∃ p ∈ Q.P, ZFSet.pair x p ∈ π ∧
    ∀ a ∈ A, ZFSet.pair a i ∈ f → D a p) W W
  have hE : E ∈ N := pairSep_mem (by zfdef [hD]) hW hW
  have hsub {P : ZFSet.{u} → ZFSet.{u} → Prop} : ZFSet.pairSep P W W ⊆ ZFSet.prod W W := by
    intro z hz
    obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  obtain ⟨H, hH, hHW, hdir, hmeet⟩ := h R hR hsub (ht Q hc R π hπ hπf hπ0 hπs hr)
    E hE hsub fun i hi x hx ↦ by
      have hp := apply_mem_codomain hπf hx
      by_cases hiA : ∃ a ∈ A, ZFSet.pair a i ∈ f
      · obtain ⟨a, ha, hai⟩ := hiA
        obtain ⟨q, hq, he, hle⟩ := hd a ha _ hp
        obtain ⟨y, hy, hqy⟩ := hπs q hq
        subst q
        exact ⟨y, hy, Filling.pair_mem_pairSep.mpr ⟨hi, hy, _, hq, hpp hy, fun b hb hbi ↦
          hfi.2 a ha b hb i hi hai hbi ▸ he⟩, (hr y hy x hx).mpr hle⟩
      exact ⟨x, hx, Filling.pair_mem_pairSep.mpr ⟨hi, hx, _, hp, hpp hx,
        fun a ha hai ↦ (hiA ⟨a, ha, hai⟩).elim⟩, (hr x hx x hx).mpr (Q.le_refl _ hp)⟩
  let B := ZFSet.sep (fun p ↦ ∃ x ∈ H, ZFSet.pair x p ∈ π) Q.P
  have hB : B ∈ N := sep_mem_of_definable (by zfdef) hP
  have hit {x} (hx : x ∈ H) : apply π x ∈ B :=
    ZFSet.mem_sep.mpr ⟨apply_mem_codomain hπf (hHW hx), x, hx, hpp (hHW hx)⟩
  refine ⟨B, hB, ZFSet.sep_subset, fun p hp q hq ↦ ?_, fun a ha ↦ ?_⟩
  · obtain ⟨-, x, hx, hxp⟩ := ZFSet.mem_sep.mp hp
    obtain ⟨-, y, hy, hyq⟩ := ZFSet.mem_sep.mp hq
    obtain ⟨z, hz, h1, h2⟩ := hdir x hx y hy
    rw [← apply_eq_of_mem hpf hxp, ← apply_eq_of_mem hpf hyq]
    exact ⟨_, hit hz, (hr z (hHW hz) x (hHW hx)).mp h1, (hr z (hHW hz) y (hHW hy)).mp h2⟩
  · obtain ⟨i, hi, -⟩ := hfi.1.2 a ha
    obtain ⟨x, hx, he⟩ := hmeet i (ZFSet.pair_mem_prod.mp (hfi.1.1 hi)).2
    obtain ⟨-, -, p, hp, hxp, h⟩ := Filling.pair_mem_pairSep.mp he
    exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, x, hx, hxp⟩, h a ha hi⟩

/-- Meet dense requirements for all small ccc posets. -/
abbrev MeetAt (N : Set ZFSet.{u}) [TransitiveModel N] (W : ZFSet.{u}) : Prop :=
  MeetFor N W (HasCCC N)

theorem Rows.meetAt (h : Rows N (aleph1In N) W) (hW : W ∈ N) (h0 : ∅ ∈ W) : MeetAt N W :=
  RowsFor.meetAt h hW h0 pulls_accept

/-- Meeting families of size at most ℵ₂ on posets of that size. -/
abbrev Meet (N : Set ZFSet.{u}) [TransitiveModel N] : Prop := MeetAt N (aleph2In N)

theorem Rows.meet (h : Rows N (aleph1In N) (aleph2In N)) : Meet N :=
  h.meetAt aleph2In_mem (omega_subset_alephNatIn 2 ZFSet.omega_zero)

/-- The version for orders on ω₁ gives Martin's axiom at ℵ₁. -/
theorem Rows.martin (h : Rows N (aleph1In N) (aleph1In N)) : MartinAxiomAleph1In N := by
  intro Q hc hQ A hA hi hd
  have hm := h.meetAt aleph1In_mem (omega_subset_aleph1In ZFSet.omega_zero)
  have hp := Q.P_mem
  have hl := Q.le_mem
  obtain ⟨H, hH, hs, hdir, hit⟩ := hm Q hc hQ A hA hi (fun a p ↦ p ∈ a)
    (by zfdef) fun a ha p hp ↦ by
      obtain ⟨q, hq, hle⟩ := hd a ha p hp
      exact ⟨q, (ZFSet.pair_mem_prod.mp (Q.le_subset hle)).1, hq, hle⟩
  let B := ZFSet.sep (fun p ↦ ZFSet.pair Q.one p ∈ Q.le ∨ ∃ x ∈ H, ZFSet.pair x p ∈ Q.le) Q.P
  have h1 := Q.one_mem
  have hB : B ∈ N := sep_mem_of_definable (by zfdef) hp
  have htop : Q.one ∈ B := ZFSet.mem_sep.mpr ⟨Q.one_mem_P, Or.inl (Q.le_refl _ Q.one_mem_P)⟩
  have sub {x} (hx : x ∈ H) : x ∈ B :=
    ZFSet.mem_sep.mpr ⟨hs hx, Or.inr ⟨x, hx, Q.le_refl x (hs hx)⟩⟩
  refine ⟨B, hB, ZFSet.sep_subset, htop, fun p hpb q hq hle ↦ ?_,
    fun p hpb q hqb ↦ ?_, fun a ha ↦ ?_⟩
  · refine ZFSet.mem_sep.mpr ⟨hq, ?_⟩
    rcases (ZFSet.mem_sep.mp hpb).2 with h | ⟨x, hx, h⟩
    · exact Or.inl (Q.le_trans h hle)
    exact Or.inr ⟨x, hx, Q.le_trans h hle⟩
  · rcases (ZFSet.mem_sep.mp hpb).2 with he | ⟨x, hx, hxp⟩
    · exact ⟨q, hqb, Q.le_trans (Q.le_one _ (ZFSet.sep_subset hqb)) he,
        Q.le_refl _ (ZFSet.sep_subset hqb)⟩
    rcases (ZFSet.mem_sep.mp hqb).2 with he | ⟨y, hy, hyq⟩
    · exact ⟨x, sub hx, hxp, Q.le_trans (Q.le_one x (hs hx)) he⟩
    obtain ⟨z, hz, hzx, hzy⟩ := hdir x hx y hy
    exact ⟨z, sub hz, Q.le_trans hzx hxp, Q.le_trans hzy hyq⟩
  · obtain ⟨x, hx, he⟩ := hit a ha
    exact ⟨x, sub hx, he⟩

end TopologyByExample.Forcing.Tall
