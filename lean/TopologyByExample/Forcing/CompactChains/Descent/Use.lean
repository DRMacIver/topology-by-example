/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactChains.Descent.Run
public import TopologyByExample.Forcing.CompactChains.Limit

/-!
# Using the table of actual responses

In an extension in which the table of valid responses was used, the
tail is separated from some level and every earlier promise is kept.
These are the two requirements for the union of the supports to give
a common lower bound.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Cells.Presentation

open FarRelationRows TransitiveModel TreePoset PPointLimit Chains

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
variable {θ K X N J T f p : ZFSet.{u}} {U : Presentation Q}
variable {v : ZFSet.{u} → ZFSet.{u}} {r : ℕ → ZFSet.{u}}

/-- A table with exactly the valid answers and at least one
answer for each genuine request. -/
structure Full (U : Presentation Q) (K X N T : ZFSet.{u}) (v : ZFSet.{u} → ZFSet.{u}) : Prop where
  valid : ∀ a ∈ X, ∀ A ∈ N, ∀ b ∈ X, ∀ B ∈ N, entry a A b B ∈ T ↔
    Answer V U.R U.k U.I K A (v a) B (v b)
  total : ∀ A ∈ N, U.available K A → ∀ a ∈ X, v a = ∅ ∨ v a ∈ proms V U.R U.k U.I →
    ∃ B ∈ N, ∃ b ∈ X, Answer V U.R U.k U.I K A (v a) B (v b)

/-- The decoded conditions of the sequence. -/
abbrev decoded (U : Presentation Q) (v : ZFSet.{u} → ZFSet.{u}) (r : ℕ → ZFSet.{u}) (n : ℕ) :=
  apply U.π (v (r n))

private theorem pro_mem_model (hK : Model V θ K) (hp : p ∈ U.S.poset.P) (hpK : p ∈ K)
    (hf : f ∈ pro p) : f ∈ K ∧ f ∈ proms V U.R U.k U.I ∧ f ≠ ∅ := by
  have hm := (PointSetting.pars_mem_model hK hp hpK).2.2.2.2
  obtain ⟨-, hs, hc⟩ := (mem_ctbl U.S.proms_mem).mp (mem_conds hp).2.2.1
  obtain ⟨_, _, _, _, h, -⟩ := (mem_proms.mp (hs hf)).2.2.2 ∅
    (omega_subset_aleph1In ZFSet.omega_zero)
  exact ⟨hK.countable_subset hm hc hf, hs hf, fun he ↦ ZFSet.notMem_empty _ (he ▸ h)⟩

namespace Descent

variable (h : U.Descent K X N J v r)

include h

theorem condition (n : ℕ) : U.decoded v r n ∈ U.S.poset.P :=
  U.coding.copy.map_mem (h.good n)

theorem mono {i j} (hij : i ≤ j) : U.S.poset.Le (U.decoded v r j) (U.decoded v r i) := by
  induction j, hij using Nat.le_induction with
  | base => exact .refl (h.condition i)
  | succ j _ ih =>
    exact ((U.coding.copy.le_iff _ (h.good (j + 1)) _ (h.good j)).mp (h.step j)).trans ih

theorem fulfills (hK : Model V θ K) (hP : Q.P ∈ K)
    (hv : ∀ a ∈ X, v a ∈ K) (ho : ∀ x ∈ K, ∃ a ∈ X, v a = x)
    (hT : T ∈ J) (ht : U.Full K X N T v) :
    Separates V U.R U.k U.I (U.decoded v r) ∧ Chains.Satisfies V U.k (U.decoded v r) := by
  let d := U.decoded v r
  have hdK (n) : d n ∈ K :=
    U.coding.map_model hK hP (h.good n) (hv _ (h.mem n))
  have h0 := (U.params hK hP).zero
  have service (i : ℕ) {f} (hf : f = ∅ ∨ f ∈ pro (d i)) :
      (f = ∅ → Separates V U.R U.k U.I d) ∧
      (f ≠ ∅ → Often V (fun W ↦ ∀ m ≥ i, Adds U.k (d m) (d i) W) f) := by
    have hfK : f ∈ K := hf.elim (· ▸ h0)
      fun h' ↦ (pro_mem_model (U := U) hK (h.condition i) (hdK i) h').1
    obtain ⟨a, ha, rfl⟩ := ho f hfK
    obtain ⟨j, hj, A, hA, hu, hr⟩ := h.commit T hT i a ha
    obtain ⟨b, hb, hbp, hbr⟩ :
        ∃ b ∈ X, (v b = ∅ ∨ v b ∈ proms V U.R U.k U.I) ∧
          Request V U.k (sup (d i)) (sup (d j)) (v a) (v b) := by
      rcases hf with he | hf
      · exact ⟨a, ha, .inl he, fun _ ↦ he, fun _ ↦ he,
          fun _ _ _ _ h ↦ (ZFSet.notMem_empty _ (he ▸ h)).elim⟩
      · have hf' := (pro_mem_model (U := U) hK (h.condition i) (hdK i) hf).2.2
        have hg := (U.S.le_iff.mp (h.mono hj.le)).2.2.2.2.2 _ hf
        obtain ⟨hgK, hgm, hne⟩ := pro_mem_model (U := U) hK (h.condition j) (hdK j) hg
        obtain ⟨b, hb, he⟩ := ho _ hgK
        refine ⟨b, hb, .inr (he ▸ hgm), fun h ↦ (hf' h).elim, fun h ↦ (hne (he ▸ h)).elim,
          fun α _ W _ h ↦ ?_⟩
        rw [he] at h
        exact pair_mem_restr.mp h
    obtain ⟨B, hB, c, hc, he⟩ := ht.total A hA hu b hb hbp
    obtain ⟨B', hB', t, ht', ⟨-, -, b', hb', c', hc', rfl, hg, hreq⟩, htail⟩ :=
      hr ⟨B, hB, _, he.2.1, fun _ h ↦ he.1 _ h, he.2.2.1, b, hb, c, hc,
        rfl, (ht.valid b hb A hA c hc B hB).mpr he, hbr⟩
    obtain ⟨-, -, -, hsep, hkeep⟩ := (ht.valid b' hb' A hA c' hc' B' hB').mp hg
    constructor
    · intro hzero
      obtain ⟨W, hW, hw, b, hb, hfar, γ, hγ, hγb⟩ := hsep (hreq.1 hzero)
      exact ⟨j, W, hW, b, hb, hfar, γ, hγ, hγb,
        fun m hm y hy hn ↦ hw y ((htail m hm y hy hn).mem U.S)⟩
    · intro hn γ hγ
      obtain ⟨α, hα, W, hW, hm, hall, hγα⟩ := hkeep (fun h ↦ hn (hreq.2.1 h)) γ hγ
      obtain ⟨hp, hinit⟩ := hreq.2.2 α hα W hW hm
      refine ⟨α, hα, W, hW, hp, fun m _ y hy hyi ↦ ?_, hγα⟩
      by_cases hyj : y ∈ sup (d j)
      · exact hinit y hyj hyi
      · have hjm : j ≤ m := le_of_not_gt fun h' ↦
          hyj ((U.S.le_iff.mp (h.mono h'.le)).2.2.1 hy)
        have hcell := htail m hjm y hy hyj
        exact hall y hcell.1 hcell
  exact ⟨(service 0 (.inl rfl)).1 rfl, fun i f hf ↦ (service i (.inr hf)).2
    (pro_mem_model (U := U) hK (h.condition i) (hdK i) hf).2.2⟩

end Descent

end TopologyByExample.Forcing.CompactPoints.Cells.Presentation
