/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Transport

/-!
# Total properness and the isomorphism condition for the ideal forcing

This proves the single-step preservation properties of the simultaneous
ideal forcing of Eisworth, Nyikos and Shelah, *Gently killing S-spaces*,
§2, with anchored promises. The proof works over any transitive model
given the ladders. CH enters when choosing those ladders.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ENS

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]

open PPointLimit

namespace Ladder

variable (T : Ladder V) {i j x y a b t u v α β γ δ e f p q z r : ZFSet.{u}}
  {θ K L h A : ZFSet.{u}}

/-- Meet an arbitrary dense set in the first submodel while controlling both extensions. -/
theorem dense (H : Pair T.scheme T.I θ K L h) (hp : p ∈ side T.scheme.system K)
    (hz : z ∈ T.masks (Model.height V K)) {E : ZFSet.{u}}
    (hk : E ∈ K) (hs : E ⊆ T.poset.P) (hd : T.poset.IsDense E) :
    ∃ q ∈ side T.scheme.system K, p ⊆ q ∧ Avoid (both h p) (both h q) z ∧ q ∈ E := by
  have hm := H.iso.model₁
  have hδ := hm.height_mem
  obtain ⟨v, hv, e, he, rfl⟩ := T.of_mask hz
  obtain ⟨hsets, hrules, ⟨hi, -⟩, -⟩ := T.parameters H
  obtain ⟨u, hu, huk, hcover⟩ := support H.iso hi hv
  obtain ⟨α, ha, hgood⟩ :=
    T.scheme.good_below hm hsets hrules hu huk hp hk hd
  obtain ⟨β, hb, hab⟩ := above hm ha
  have hbo := (ZFSet.mem_inter.mp hb).2
  have he' := fin_mono (trans aleph1In_mem hδ) aleph1In_mem
    (isOrdinal_aleph1In.isTransitive _ hδ) he
  obtain ⟨f, hf, hsub⟩ := T.loss hv hbo hδ hb he'
  have hfδ := fin_mono (trans aleph1In_mem hbo) (trans aleph1In_mem hδ)
    ((isOrdinal_aleph1In.mem hδ).isTransitive _ hb) hf
  have hf' := fin_mono (trans aleph1In_mem hbo) aleph1In_mem
    (isOrdinal_aleph1In.isTransitive _ hbo) hf
  obtain ⟨h₁, h₂⟩ := T.rule hu hbo hf'
  have hg := hgood β hbo hab _ h₁ h₂
  obtain ⟨q, hq, hpq, hav, -, hqe⟩ :=
    T.scheme.extend_good H.iso hp hk hs (T.internal_ban H hu huk hb hfδ) hg
  exact ⟨q, hq, hpq, fun t ht h ↦ T.transfer_avoid H hp hq hcover hb hav t ht (hsub h), hqe⟩

/-- The finite restrictions at the common height support the entire fusion. -/
theorem restrictions (H : Pair T.scheme T.I θ K L h) :
    Restrictions T.scheme.system θ K L h (T.masks (Model.height V K)) := by
  have hd := H.iso.model₁.height_mem
  refine ⟨H.iso, H.left, H.fixed, T.masks_mem hd, ?_, T.directed hd,
    fun _ hp _ ht ↦ T.protect H hp ht, fun _ hp _ hz _ hk hs he ↦ T.dense H hp hz hk hs he⟩
  exact ⟨_, T.mask hd (empty_mem_finSubsetsIn T.labels)
    (empty_mem_finSubsetsIn (trans aleph1In_mem hd))⟩

/-- One master lies below a generic sequence and its image, provided that
common labels in A are fixed and A contains the coordinate labels. -/
theorem totalPic (hs : T.I ⊆ A) : TotalPicOn A T.poset := by
  apply totalPicOn_of_bounds
  intro θ K L h H hf _ hP _ he _
  have hfix : FixesLabels T.I K L h := fun i hi ↦ hf i (hs hi)
  exact ⟨_, (T.restrictions ⟨H, T.coordinates, hP, he, hfix⟩).toBounds⟩

/-- The isomorphism condition needed by the iteration. -/
theorem pic (hs : T.I ⊆ A) : IsPicOn A T.poset := (T.totalPic hs).pic

/-- Total properness of the simultaneous ladder forcing. -/
theorem total : RowHitting.TotallyProper V T.poset :=
  (T.totalPic (A := T.I) (fun _ h ↦ h)).total

/-- Properness of the simultaneous ladder forcing. -/
theorem proper : IsProperIn V T.poset := T.total.isProperIn

end Ladder

end TopologyByExample.Forcing.ENS
