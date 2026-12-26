/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.Capture
import TopologyByExample.Forcing.Proper.CountableWitnesses

/-!
# Choosing a condition above all forcing cutoffs

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Incidence

open TransitiveModel PureDelta0

open CoherentTree

variable (N : CTM.{0}) {S : Z} (hS : S ∈ N.carrier) (hT : IsBinarySouslinTreeIn N.carrier S)

local notation "κ" => aleph1In N.carrier
local notation "P" => b3SouslinTreePoset S hS hT
local notation "w" => ZFSet.omega

variable {G : Set Z} (hg : IsGeneric (b3SouslinTreePoset S hS hT) G)
local notation "K" => CTM.carrier (N.extend (b3SouslinTreePoset S hS hT) hg)

variable {σ r f R B A u v : Z} {k : ℕ} {g : ℕ → Z}
local notation "X" => Sites S (aleph1In N.carrier) f r

private theorem rare_dev (hB : B ∈ K) (c : Packet K X B A u v k g)
    {θ : Z} (ht : θ ∈ κ) :
    Rare K A (fun p ↦ ∃ x ∈ ZFSet.prod θ w, Deviation B p x ∧ x ∉ v) := by
  have hnk : N.carrier ⊆ K := subset_genericExtension _ hg.one_mem
  have hθ := hnk (trans aleph1In_mem ht)
  obtain ⟨i, hi, hi'⟩ := isCountableIn_of_mem_aleph1In ht
  have hct : IsCountableIn K θ := ⟨i, hnk hi, hi'⟩
  have hd : PureDelta0 (fun ρ : ℕ → Z ↦
      Deviation (ρ 2) (ρ 0) (ρ 1) ∧ ρ 1 ∉ ρ 3) :=
    ((mem 1 2).not.and (bex 0 (bex_pair 0 (bex_pair 1 (mem 6 1))))).and (mem 1 3).not
  have he : Definable2 K (fun p x ↦ Deviation B p x ∧ x ∉ v) :=
    (hd.toDefinable2 (M := K) [B, v] (by simp [hB, c.bits])).of_iff fun _ _ ↦ Iff.rfl
  refine rare_bex c.mem (prod_mem hθ omega_mem)
    (isCountableIn_prod hθ omega_mem hct isCountableIn_omega) he fun x _ ↦ rare_single c.mem ?_
  intro p hp q hq h h'
  by_contra hn
  exact h.2 (c.overlap _ hp _ hq hn x h.1 h'.1)

/-- A single condition avoids the columns of all earlier conditions. Its
nonroot tokens are above the prescribed level and have no new low deviations. -/
theorem late_condition (hm : Merging S) (d : System N hS hT σ r f R)
    (hB : B ∈ K) (c : Packet K X B A u v k g)
    {z θ : Z} (hz : z ∈ K) (hzf : ZFSet.IsFunc w A z) (ht : θ ∈ κ) :
    ∃ q ∈ A, (∀ m p, ZFSet.pair m p ∈ z → p ≠ q ∧ Respects X R q p) ∧
      ∀ t b n, Entry q t b n → ¬ Entry u t b n → θ ∈ dom t ∧
        ∀ x ∈ t, x ∈ ZFSet.prod θ (zfNat 2) → x ∉ B → x ∈ v := by
  have hnk : N.carrier ⊆ K := subset_genericExtension _ hg.one_mem
  have hsub : ran z ⊆ A := by
    intro p hp
    obtain ⟨m, hmp⟩ := mem_ran.mp hp
    exact (ZFSet.pair_mem_prod.mp (hzf.1 hmp)).2
  have hr := ran_mem hz
  have hc := countable_ran_of_isFunction hz (isFunction_of_isFunc hzf)
    ((dom_eq_of_isFunc hzf).symm ▸ isCountableIn_omega)
  have hr' : Rare K A (fun p ↦ p ∈ ran z) := ⟨_, hr, hc, fun _ _ h ↦ h⟩
  have hU := isCountableIn_sUnion_of_isCountableIn hr hc fun p hp ↦
    isCountableIn_of_isFiniteIn (trans hr hp) (c.fin p (hsub hp))
  have hhit := rare_threat N hS hT hg hm d c (sUnion_mem hr) hU (by
    intro y hy
    obtain ⟨p, hp, hy⟩ := ZFSet.mem_sUnion.mp hy
    exact c.sub p (hsub hp) hy)
  obtain ⟨i, hi, hi'⟩ := isCountableIn_of_mem_aleph1In ht
  have hl := rare_labels N hS hT hg d c (hnk (trans aleph1In_mem ht))
    ⟨i, hnk hi, hi'⟩ (isOrdinal_aleph1In.subset_of_mem ht)
  have hd := rare_dev N hS hT hg hB c ht
  obtain ⟨q, hq, hn⟩ := (hr'.or (hhit.or (hl.or hd))).avoid c.mem (fun _ h ↦ h) c.large
  refine ⟨q, hq, fun m p hmp ↦ ?_, fun t b n htbn hu ↦ ?_⟩
  · have hp := mem_ran.mpr ⟨m, hmp⟩
    refine ⟨fun h ↦ hn (.inl (h ▸ hp)), respects_of_not_threat (c.root_sub (hsub hp)) ?_⟩
    rintro ⟨y, hy, he⟩
    exact hn (.inr (.inl ⟨y, ZFSet.mem_sUnion.mpr ⟨p, hp, hy⟩, he⟩))
  obtain ⟨hts, hb, _, δ, _, hδ, hd', -⟩ := site.mp (ZFSet.pair_mem_prod.mp
    (c.sub q hq htbn)).1
  have hbt := hd' (d.above b δ hδ)
  have ho := isOrdinal_aleph1In.mem (hT.isOrdinal_dom hts)
  constructor
  · rcases (isOrdinal_aleph1In.mem ht).mem_or_subset ho with h | h
    · exact h
    exact (hn (.inr (.inr (.inl ⟨b, h hbt, _, htbn, hu, _, _, rfl, _, _, rfl, rfl⟩)))).elim
  intro x hx hx' hxb
  by_contra hv
  obtain ⟨a, ha, j, hj, rfl⟩ := ZFSet.mem_prod.mp hx'
  exact hn (.inr (.inr (.inr ⟨_, ZFSet.pair_mem_prod.mpr ⟨ha,
    isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) hj⟩,
    ⟨hxb, _, htbn, _, _, rfl, _, _, rfl, hx⟩, hv⟩)))

end TopologyByExample.Forcing.Incidence
