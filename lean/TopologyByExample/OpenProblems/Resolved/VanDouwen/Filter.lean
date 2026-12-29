/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.VanDouwen.Tube
public import TopologyByExample.OpenProblems.Resolved.VanDouwen.Cut

/-!
# Refining the filter of neighbourhoods of zero

When the terms outside a truncation fail to accumulate at zero we
can separate the set from zero. Pull back successively smaller
neighbourhoods under the truncation. This preserves the selected
sequences and the tails of the discrete rows.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.VanDouwen

open TopologicalSpace
open Cardinal hiding univ

/-- Every set in this filter includes tails of all sufficiently high discrete rows. -/
def rowsFilter : Filter G := Filter.bind atTop fun r ↦ Filter.map (d r) atTop

/-- Conditions on the filter of neighbourhoods of zero. -/
structure Admissible (l : Filter G) : Prop where
  finer : l ≤ 𝓝 0
  zero : pure 0 ≤ l
  rows : rowsFilter ≤ l
  add : Tendsto (fun p : G × G ↦ p.1 + p.2) (l ×ˢ l) l

theorem adm_initial : Admissible (𝓝 0) where
  finer := le_rfl
  zero := pure_le_nhds _
  rows _ h := rows_of_nhds h
  add := by
    have h := (continuous_add : Continuous (fun p : G × G ↦ p.1 + p.2)).tendsto (0,0)
    simpa only [nhds_prod_eq,zero_add] using h

theorem Admissible.iInf {J : Type} [Nonempty J] {f : J → Filter G}
    (hf : ∀ j, Admissible (f j)) : Admissible (⨅ j, f j) where
  finer := iInf_le_of_le (Classical.arbitrary J) (hf _).finer
  zero := le_iInf fun j ↦ (hf j).zero
  rows := le_iInf fun j ↦ (hf j).rows
  add := tendsto_iInf.mpr fun j ↦ (hf j).add.mono_left
    (Filter.prod_mono (iInf_le f j) (iInf_le f j))

variable {S : Seqs} {l : Filter G} {A : Set G} {f : ℕ → ℕ}

private theorem chain (hc : S.Countable) (hs : ∀ z ∈ S, Tendsto z atTop (𝓝 0))
    (ho : OpenOn S Aᶜ) (h₀ : 0 ∉ A) :
    ∃ V : ℕ → Set G, V 0 = Aᶜ ∧ ∀ n, (0 : G) ∈ V n ∧ OpenOn S (V n) ∧
      Double (V (n+1)) (V n) := by
  classical
  let T := {U : Set G // OpenOn S U ∧ 0 ∈ U}
  have h (a : T) := OpenOn.shrink hc hs a.property.1 a.property.2
  let next' (a : T) : T := ⟨(h a).choose,(h a).choose_spec.1,(h a).choose_spec.2.1⟩
  let W : ℕ → T := Nat.rec ⟨Aᶜ,ho,h₀⟩ fun _ a ↦ next' a
  exact ⟨fun n ↦ (W n).val,rfl,fun n ↦
    ⟨(W n).property.2,(W n).property.1,(h (W n)).choose_spec.2.2⟩⟩

private theorem open_null {U : Set G} (h₀ : 0 ∈ U) (ho : OpenOn S U)
    {z : ℕ → G} (hz : z ∈ S) (ht : Tendsto z atTop (𝓝 0)) : ∀ᶠ n in atTop, z n ∈ U := by
  have hh := (ho (.seq ⟨z,hz⟩)).isOpen_compl.mem_nhds (show (0 : G) ∈ _ from fun h ↦ h.2 h₀)
  exact (ht.eventually hh).mono fun n hn ↦ by_contra fun h ↦ hn ⟨Or.inr (mem_range_self n),h⟩

theorem separate [l.IsCountablyGenerated] (hl : Admissible l)
    (hc : S.Countable) (hs : ∀ z ∈ S, Tendsto z atTop l)
    (hf : ∀ z ∈ S, ∀ᶠ n in atTop, Short f (z n)) (ho : OpenOn S Aᶜ) (h₀ : 0 ∉ A)
    (ha : ¬ ∃ᶠ x in l, x ∈ A ∧ ¬ Short f x) :
    ∃ m : Filter G, m.IsCountablyGenerated ∧ m ≤ l ∧ Admissible m ∧
      (∀ z ∈ S, Tendsto z atTop m) ∧ Aᶜ ∈ m := by
  obtain ⟨V,hV,h⟩ := chain hc (fun z hz ↦ (hs z hz).mono_right hl.finer) ho h₀
  let W (n : ℕ) := cut f ⁻¹' V n
  let m := l ⊓ ⨅ n, 𝓟 (W n)
  have hm : m ≤ l := inf_le_left
  have hw (n) : W n ∈ m := le_principal_iff.mp (inf_le_right.trans (iInf_le _ n))
  refine ⟨m,inferInstance,hm,⟨hm.trans hl.finer,?_,?_,?_⟩,fun z hz ↦ ?_,?_⟩
  · refine le_inf hl.zero (le_iInf fun n ↦ le_principal_iff.mpr ?_)
    change cut f 0 ∈ V n
    rw [map_zero]
    exact (h n).1
  · refine le_inf hl.rows (le_iInf fun n ↦ le_principal_iff.mpr ?_)
    change Rows (W n)
    refine Eventually.of_forall fun r ↦ (cut_rows f r).mono fun k hk ↦ ?_
    change cut f (d r k) ∈ V n
    rw [hk]
    exact (h n).1
  · refine tendsto_inf.mpr ⟨hl.add.mono_left (Filter.prod_mono hm hm),
      tendsto_iInf.mpr fun n ↦ tendsto_principal.mpr ?_⟩
    filter_upwards [prod_mem_prod (hw (n+1)) (hw (n+1))] with p hp
    change cut f (p.1 + p.2) ∈ V n
    rw [map_add]
    exact (h n).2.2 _ hp.1 _ hp.2
  · refine tendsto_inf.mpr ⟨hs z hz,tendsto_iInf.mpr fun n ↦ tendsto_principal.mpr ?_⟩
    filter_upwards [hf z hz,open_null (h n).1 (h n).2.1 hz ((hs _ hz).mono_right hl.finer)]
      with k hk he
    exact (show cut f (z k) ∈ V n from (cut_eq hk).symm ▸ he)
  · have he := not_frequently.mp ha
    filter_upwards [hm he,hw 0] with x hx hx' hxa
    have hfix : Short f x := by_contra fun hn ↦ hx ⟨hxa,hn⟩
    change cut f x ∈ V 0 at hx'
    rw [cut_eq hfix,hV] at hx'
    exact hx' hxa

end TopologyByExample.OpenProblems.Resolved.VanDouwen
