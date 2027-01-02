/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.ProductDecide
public import TopologyByExample.Forcing.Preservation.KappaCC
public import TopologyByExample.Forcing.Cardinals.RegularPowers

/-!
# The chain condition for the forcing with small tables

Conditions with the same length whose tables agree on the common rows are compatible. A family of
tables with at most `κ` rows, any two of which differ at a common entry, has at most `2 ^ κ`
members. This is proved by coding rows as sets of subsets of `κ` and restricting the codes to
small sets, without an assumption on `2 ^ κ`. So the forcing has the `(2 ^ κ)⁺`-chain condition.

The coding is adapted from the proof for partial functions under `2 ^ μ = μ⁺` in
`TopologyByExample.Forcing.Preservation.PartialFunctions`, written by Codex and Claude under the
direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ProductModel

open TransitiveModel CaptureHorizontal

section Counting

variable {V : Set ZFSet.{u}} [TransitiveModel V] {κ S Y : ZFSet.{u}}

/-- `(2 ^ κ) ^ κ = 2 ^ κ`. -/
theorem funs_power (hκ : κ ∈ V) (hc : IsCardinalIn V κ) (hω : ZFSet.omega ⊆ κ) :
    HasInjectionIn V (funsIn V κ (powersetIn V κ)) (powersetIn V κ) := by
  have hW := powersetIn_mem (M := V) hκ
  have hκκ := prod_mem hκ hκ
  have hF := funsIn_mem hκ hW
  refine hasInjectionIn_trans hF (powersetIn_mem hκκ) hW ?_
    (hasInjectionIn_powersetIn_of_hasInjectionIn hκκ hκ (hasInjectionIn_card_prod_self hκ hc hω))
  refine hasInjectionIn_of_selector hF (powersetIn_mem hκκ) (P := fun f c ↦ ∀ ξ ∈ κ, ∀ η ∈ κ,
    ZFSet.pair ξ η ∈ c ↔ η ∈ apply f ξ) (by zfdef) (fun f hf ↦ ?_) fun f hf g hg c _ h h' ↦ ?_
  · have hfV := ((mem_funsIn hκ hW).1 hf).1
    refine ⟨ZFSet.sep (fun z ↦ snd z ∈ apply f (fst z)) (ZFSet.prod κ κ), (mem_powersetIn hκκ).2
      ⟨sep_mem_of_definable (by zfdef) hκκ, ZFSet.sep_subset⟩, fun ξ hξ η hη ↦ ?_⟩
    rw [ZFSet.mem_sep, ZFSet.pair_mem_prod, fst_pair, snd_pair]
    exact and_iff_right ⟨hξ, hη⟩
  · have hf := ((mem_funsIn hκ hW).1 hf).2
    have hg := ((mem_funsIn hκ hW).1 hg).2
    refine isFunc_ext hf hg fun ξ hξ ↦ ZFSet.ext fun η ↦ ?_
    have h1 := ((mem_powersetIn hκ).1 (apply_mem_codomain hf hξ)).2
    have h2 := ((mem_powersetIn hκ).1 (apply_mem_codomain hg hξ)).2
    exact ⟨fun hη ↦ (h' ξ hξ η (h1 hη)).1 ((h ξ hξ η (h1 hη)).2 hη),
      fun hη ↦ (h ξ hξ η (h2 hη)).1 ((h' ξ hξ η (h2 hη)).2 hη)⟩

/-- The power set of an infinite cardinal contains the cardinal. -/
theorem inj_power (hκ : κ ∈ V) (hc : IsCardinalIn V κ) : HasInjectionIn V κ (powersetIn V κ) :=
  hasInjectionIn_of_subset hκ fun _ h ↦
    (mem_powersetIn hκ).2 ⟨trans hκ h, hc.1.isTransitive _ h⟩

/-- A set of size at most `2 ^ κ` has at most `2 ^ κ` subsets of size at most `κ`. -/
theorem subsets_power (hκ : κ ∈ V) (hc : IsCardinalIn V κ) (hω : ZFSet.omega ⊆ κ) (hS : S ∈ V)
    (hY : Y ∈ V) (hYW : HasInjectionIn V Y (powersetIn V κ)) (h1 : ∀ s ∈ S, s ⊆ Y)
    (h2 : ∀ s ∈ S, HasInjectionIn V s κ) : HasInjectionIn V S (powersetIn V κ) := by
  have hW := powersetIn_mem (M := V) hκ
  have hYY := insert_mem hY hY
  have hωW := hasInjectionIn_trans omega_mem hκ hW (hasInjectionIn_of_subset omega_mem hω)
    (inj_power hκ hc)
  exact hasInjectionIn_trans hS (funsIn_mem hκ hYY) hW
    (hasInjectionIn_subsets_funsIn hS hY hκ h1 h2)
    (hasInjectionIn_trans (funsIn_mem hκ hYY) (funsIn_mem hκ hW) hW
      (hasInjectionIn_funsIn_of_codomain hκ hYY hW
        (hasInjectionIn_insert_of_infinite hW hωW hY hY hYW)) (funs_power hκ hc hω))

end Counting

namespace Setup

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S : Setup V} {A p q : ZFSet.{u}}

/-- Conditions of the same length which agree on the common rows are compatible. -/
theorem IsCond.compat (hp : S.IsCond p) (hq : S.IsCond q) (hl : ln p = ln q)
    (h : ∀ α ∈ dd (fn p), α ∈ dd (fn q) → ∀ i ∈ ZFSet.omega, vl (fn p) α i = vl (fn q) α i) :
    ∃ r, S.IsCond r ∧ Dir r p ∧ Dir r q := by
  have hpt := hp.valid.tab
  have hqt := hq.valid.tab
  have hk := S.kV
  have hF := hpt.mem
  have hG := hqt.mem
  have hd := dom_mem (dom_mem hF)
  have hd' := dom_mem (dom_mem hG)
  obtain ⟨K, hK, hKf, hKv⟩ := exists_table (union_mem hd hd') hk
    (R := fun α i y ↦ (α ∈ dd (fn p) → y = vl (fn p) α i) ∧
      (α ∉ dd (fn p) → y = vl (fn q) α i)) (by zfdef) fun α hα i hi ↦ by
      by_cases h : α ∈ dd (fn p)
      · exact ⟨_, vl_mem hpt.func h hi, fun _ ↦ rfl, fun h' ↦ (h' h).elim⟩
      · exact ⟨_, vl_mem hqt.func ((ZFSet.mem_union.1 hα).resolve_left h) hi,
          fun h' ↦ (h h').elim, fun _ ↦ rfl⟩
  have he := dd_of_func hKf
  have hKt : S.Tab K := by
    refine ⟨hK, he ▸ fun α hα ↦ (ZFSet.mem_union.1 hα).elim (hpt.sub ·) (hqt.sub ·), he ▸ ?_,
      he ▸ hKf, he ▸ ZFSet.mem_union.2 (.inl hpt.kmem), he ▸ ZFSet.mem_union.2 (.inl hpt.lmem)⟩
    exact hasInjectionIn_union_of_card hk S.base.reg.1 S.wk hd hd' hpt.size hqt.size
  have h1 : fn p ⊆ K := (hpt.sub_iff hKt).2 ⟨he ▸ fun α hα ↦ ZFSet.mem_union.2 (.inl hα),
    fun α hα i hi ↦ (hKv α (ZFSet.mem_union.2 (.inl hα)) i hi).1 hα⟩
  have h2 : fn q ⊆ K := by
    refine (hqt.sub_iff hKt).2 ⟨he ▸ fun α hα ↦ ZFSet.mem_union.2 (.inr hα), fun α hα i hi ↦ ?_⟩
    have := hKv α (ZFSet.mem_union.2 (.inr hα)) i hi
    by_cases hαp : α ∈ dd (fn p)
    · rw [this.1 hαp, h α hαp hα i hi]
    · exact this.2 hαp
  obtain ⟨A', hA', hv, hd⟩ := hp.valid.enlarge hKt h1 hq.valid.large
  rw [← hp.code] at hd
  exact ⟨_, isCond_cd.2 hv, hd, by simpa using hl, by simpa using h2, by rwa [lg_cd]⟩

/-- A family of conditions, no two of which have the same length and agree on the common rows,
has size at most `2 ^ κ`. -/
theorem size_of_disagree (hA : A ∈ V) (hAc : A ⊆ S.conds)
    (h : ∀ p ∈ A, ∀ q ∈ A, ln p = ln q → (∀ α ∈ dd (fn p), α ∈ dd (fn q) →
      ∀ i ∈ ZFSet.omega, vl (fn p) α i = vl (fn q) α i) → p = q) :
    HasInjectionIn V A (powersetIn V S.κ) := by
  have hk := S.kV
  have hc := S.base.reg.1
  have hw := S.wk
  have hW := powersetIn_mem (M := V) hk
  have hkW := inj_power hk hc
  have hωk : HasInjectionIn V ZFSet.omega S.κ := hasInjectionIn_of_subset omega_mem hw
  have hωW := hasInjectionIn_trans omega_mem hk hW hωk hkW
  let μ := cardIn V (powersetIn V S.κ)
  have hμ : μ ∈ V := cardIn_mem hW
  have hWμ : HasInjectionIn V (powersetIn V S.κ) μ := hasInjectionIn_cardIn hW
  let ν := cardSuccIn V μ
  have hν : ν ∈ V := cardSuccIn_mem hμ
  have hνc : IsCardinalIn V ν := isCardinalIn_cardSuccIn hμ
  have hκν : S.κ ∈ ν := (mem_cardSuccIn_iff hμ hk hc.1).2 (hasInjectionIn_trans hk hW hμ hkW hWμ)
  have hκν' := hνc.1.isTransitive _ hκν
  by_contra hno
  obtain ⟨f, hf, hfi⟩ := hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hA hμ fun h ↦
    hno (hasInjectionIn_trans hA hμ hW h (hasInjectionIn_cardIn_rev hW))
  have hB := ran_mem hf
  have hBA : ran f ⊆ A := fun p hp ↦
    let ⟨_, hx⟩ := mem_ran.1 hp; (ZFSet.pair_mem_prod.1 (hfi.1.1 hx)).2
  have hBc {p : ZFSet.{u}} (hp : p ∈ ran f) : S.IsCond p := mem_conds.1 (hAc (hBA hp))
  have hBν := hasInjectionIn_ran_of_func hν hf hfi.1
  -- the rows
  let X := ZFSet.sep (fun α ↦ ∃ p ∈ ran f, α ∈ dd (fn p)) S.Λ
  have hX : X ∈ V := sep_mem_of_definable (by zfdef) S.LV
  have hXm {p α : ZFSet.{u}} (hp : p ∈ ran f) (hα : α ∈ dd (fn p)) : α ∈ X :=
    ZFSet.mem_sep.2 ⟨(hBc hp).valid.tab.sub hα, p, hp, hα⟩
  have hXν : HasInjectionIn V X ν := by
    refine hasInjectionIn_of_cover hν hνc (hw.trans hκν') hX hB hBν
      (R := fun p α ↦ α ∈ dd (fn p)) (by zfdef) (fun α hα ↦ (ZFSet.mem_sep.1 hα).2) fun p hp ↦ ?_
    have hpt := (hBc hp).valid.tab
    have hpV := trans hB hp
    have hs := sep_mem_of_definable (P := fun α ↦ α ∈ dd (fn p)) (by zfdef) hX
    have hd := dom_mem (dom_mem hpt.mem)
    exact hasInjectionIn_trans hs hd hν (hasInjectionIn_of_subset hs fun _ h ↦
      (ZFSet.mem_sep.1 h).2) (hasInjectionIn_trans hd hk hν hpt.size
        (hasInjectionIn_of_subset hk hκν'))
  have hPW := powersetIn_mem (M := V) hW
  obtain ⟨e, he, hei⟩ := hasInjectionIn_trans hX (powersetIn_mem hμ) hPW
    (hasInjectionIn_trans hX hν (powersetIn_mem hμ) hXν (hasInjectionIn_cardSuccIn_powersetIn hμ))
    (hasInjectionIn_powersetIn_of_hasInjectionIn hμ hW (hasInjectionIn_cardIn_rev hW))
  have heW {α : ZFSet.{u}} (hα : α ∈ X) := (mem_powersetIn hW).1 (apply_mem_codomain hei.1 hα)
  -- the codes
  have hid := definable_hasInjectionIn (V := V)
  let S₁ := ZFSet.sep (fun s ↦ HasInjectionIn V s S.κ) (powersetIn V (powersetIn V S.κ))
  have hS₁ : S₁ ∈ V := sep_mem_of_definable (by zfdef [hid]) hPW
  have mem₁ {s : ZFSet.{u}} : s ∈ S₁ ↔ (s ∈ V ∧ s ⊆ powersetIn V S.κ) ∧ HasInjectionIn V s S.κ := by
    rw [ZFSet.mem_sep, mem_powersetIn hW]
  have hS₁W : HasInjectionIn V S₁ (powersetIn V S.κ) := subsets_power hk hc hw hS₁ hW
    (hasInjectionIn_refl hW) (fun s hs ↦ (mem₁.1 hs).1.2) fun s hs ↦ (mem₁.1 hs).2
  let Y := ZFSet.prod (ZFSet.prod S₁ ZFSet.omega) S.κ
  have hS₁ω := prod_mem hS₁ omega_mem
  have hY : Y ∈ V := prod_mem hS₁ω hk
  have hYW : HasInjectionIn V Y (powersetIn V S.κ) := hasInjectionIn_prod_of_infinite hW hωW hS₁ω hk
    (hasInjectionIn_prod_of_infinite hW hωW hS₁ omega_mem hS₁W hωW) hkW
  have hPY := powersetIn_mem (M := V) hY
  let S₂ := ZFSet.sep (fun s ↦ HasInjectionIn V s S.κ) (powersetIn V Y)
  have hS₂ : S₂ ∈ V := sep_mem_of_definable (by zfdef [hid]) hPY
  have mem₂ {s : ZFSet.{u}} : s ∈ S₂ ↔ (s ∈ V ∧ s ⊆ Y) ∧ HasInjectionIn V s S.κ := by
    rw [ZFSet.mem_sep, mem_powersetIn hY]
  have hS₂W : HasInjectionIn V S₂ (powersetIn V S.κ) := subsets_power hk hc hw hS₂ hY hYW
    (fun s hs ↦ (mem₂.1 hs).1.2) fun s hs ↦ (mem₂.1 hs).2
  have hS₁₂ := prod_mem hS₁ hS₂
  have hC := prod_mem omega_mem hS₁₂
  have hCW := hasInjectionIn_prod_of_infinite hW hωW omega_mem hS₁₂ hωW
    (hasInjectionIn_prod_of_infinite hW hωW hS₁ hS₂ hS₁W hS₂W)
  have hfd := definable_isFunction (V := V)
  have hBC : HasInjectionIn V (ran f) (ZFSet.prod ZFSet.omega (ZFSet.prod S₁ S₂)) := by
    refine hasInjectionIn_of_selector hB hC (P := fun p c ↦ ∃ s ∈ S₁, ∃ g ∈ S₂,
      c = ZFSet.pair (ln p) (ZFSet.pair s g) ∧ IsFunction g ∧ ∀ α ∈ dd (fn p), ∀ i ∈ ZFSet.omega,
        ZFSet.pair (ZFSet.pair (apply e α ∩ s) i) (vl (fn p) α i) ∈ g) (by zfdef [hfd])
      (fun p hp ↦ ?_) ?_
    · have hpV := trans hB hp
      have hpc := hBc hp
      have hpt := hpc.valid.tab
      have hd : dd (fn p) ∈ V := dom_mem (dom_mem hpt.mem)
      have hdd := prod_mem hd hd
      have hds := hasInjectionIn_prod_of_bounds hk hc hw hd hd hpt.size hpt.size
      -- a small set of points separating the codes of the rows
      obtain ⟨σ, hσ, hσf, hσs⟩ := exists_selector_of_definable hdd hW
        (P := fun z w ↦ fst z ≠ snd z → ¬ (w ∈ apply e (fst z) ↔ w ∈ apply e (snd z)))
        (by zfdef) fun z hz ↦ by
          obtain ⟨α, hα, β, hβ, rfl⟩ := ZFSet.mem_prod.1 hz
          rw [fst_pair, snd_pair]
          by_cases hab : α = β
          · exact ⟨∅, (mem_powersetIn hk).2 ⟨empty_mem _, ZFSet.empty_subset _⟩,
              fun h ↦ (h hab).elim⟩
          · obtain ⟨w, hw⟩ : ∃ w, ¬ (w ∈ apply e α ↔ w ∈ apply e β) := by
              by_contra! hn
              exact hab (hei.apply_inj (hXm hp hα) (hXm hp hβ) (ZFSet.ext hn))
            refine ⟨w, ?_, fun _ ↦ hw⟩
            by_contra hn
            exact hw (iff_of_false (fun h ↦ hn ((heW (hXm hp hα)).2 h))
              fun h ↦ hn ((heW (hXm hp hβ)).2 h))
      have hs := ran_mem hσ
      have hsW : ran σ ⊆ powersetIn V S.κ := fun w hw ↦
        let ⟨_, hx⟩ := mem_ran.1 hw; (ZFSet.pair_mem_prod.1 (hσf.1 hx)).2
      have hsk := hasInjectionIn_trans hs hdd hk (hasInjectionIn_ran_of_func hdd hσ hσf) hds
      have hs₁ : ran σ ∈ S₁ := mem₁.2 ⟨⟨hs, hsW⟩, hsk⟩
      have hsep {α β : ZFSet.{u}} (hα : α ∈ dd (fn p)) (hβ : β ∈ dd (fn p))
          (hab : apply e α ∩ ran σ = apply e β ∩ ran σ) : α = β := by
        by_contra hne
        have hz := ZFSet.pair_mem_prod.2 ⟨hα, hβ⟩
        have h' := hσs _ hz
        rw [fst_pair, snd_pair] at h'
        have hm : apply σ (ZFSet.pair α β) ∈ ran σ := mem_ran.2
          ⟨_, pair_apply_mem (isFunction_of_isFunc hσf) ((dom_eq_of_isFunc hσf).symm ▸ hz)⟩
        refine h' hne ⟨fun h ↦ ?_, fun h ↦ ?_⟩
        · exact (ZFSet.mem_inter.1 (hab ▸ ZFSet.mem_inter.2 ⟨h, hm⟩)).1
        · exact (ZFSet.mem_inter.1 (hab.symm ▸ ZFSet.mem_inter.2 ⟨h, hm⟩)).1
      have hin {α i : ZFSet.{u}} (hα : α ∈ dd (fn p)) (hi : i ∈ ZFSet.omega) :
          ZFSet.pair (ZFSet.pair (apply e α ∩ ran σ) i) (vl (fn p) α i) ∈ Y := by
        have hm := inter_mem (heW (hXm hp hα)).1 hs
        refine ZFSet.pair_mem_prod.2 ⟨ZFSet.pair_mem_prod.2 ⟨mem₁.2 ⟨⟨hm, fun w hw ↦
          hsW (ZFSet.mem_inter.1 hw).2⟩, hasInjectionIn_trans hm hs hk
            (hasInjectionIn_of_subset hm fun w hw ↦ (ZFSet.mem_inter.1 hw).2) hsk⟩, hi⟩,
          vl_mem hpt.func hα hi⟩
      let g := ZFSet.sep (fun z ↦ ∃ α ∈ dd (fn p), ∃ i ∈ ZFSet.omega,
        z = ZFSet.pair (ZFSet.pair (apply e α ∩ ran σ) i) (vl (fn p) α i)) Y
      have hg : g ∈ V := sep_mem_of_definable (by zfdef) hY
      have hgk : HasInjectionIn V g S.κ := by
        have hdω := prod_mem hd omega_mem
        refine hasInjectionIn_trans hg hdω hk (hasInjectionIn_of_selector hg hdω
          (P := fun z w ↦ z = ZFSet.pair (ZFSet.pair (apply e (fst w) ∩ ran σ) (snd w))
            (vl (fn p) (fst w) (snd w))) (by zfdef) (fun z hz ↦ ?_)
            fun _ _ _ _ _ _ h h' ↦ h.trans h'.symm)
          (hasInjectionIn_prod_of_bounds hk hc hw hd omega_mem hpt.size hωk)
        obtain ⟨-, α, hα, i, hi, h⟩ := ZFSet.mem_sep.1 hz
        exact ⟨ZFSet.pair α i, ZFSet.pair_mem_prod.2 ⟨hα, hi⟩, by rw [fst_pair, snd_pair]; exact h⟩
      have hg₂ : g ∈ S₂ := mem₂.2 ⟨⟨hg, ZFSet.sep_subset⟩, hgk⟩
      refine ⟨_, ZFSet.pair_mem_prod.2 ⟨hpc.valid.nat, ZFSet.pair_mem_prod.2 ⟨hs₁, hg₂⟩⟩,
        _, hs₁, _, hg₂, rfl, ⟨fun z hz ↦ ?_, fun w b b' hb hb' ↦ ?_⟩, fun α hα i hi ↦
          ZFSet.mem_sep.2 ⟨hin hα hi, α, hα, i, hi, rfl⟩⟩
      · obtain ⟨-, α, -, i, -, h⟩ := ZFSet.mem_sep.1 hz
        exact ⟨_, _, h⟩
      · obtain ⟨-, α, hα, i, -, h1⟩ := ZFSet.mem_sep.1 hb
        obtain ⟨-, β, hβ, j, -, h2⟩ := ZFSet.mem_sep.1 hb'
        obtain ⟨h3, rfl⟩ := ZFSet.pair_inj.1 h1
        obtain ⟨h4, rfl⟩ := ZFSet.pair_inj.1 h2
        obtain ⟨h5, rfl⟩ := ZFSet.pair_inj.1 (h3.symm.trans h4)
        rw [hsep hα hβ h5]
    · rintro p hp q hq _ - ⟨s, -, g, -, rfl, hgf, h1⟩ ⟨s', -, g', -, hcc, -, h2⟩
      obtain ⟨hl, hcc⟩ := ZFSet.pair_inj.1 hcc
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.1 hcc
      exact h p (hBA hp) q (hBA hq) hl fun α hα hα' i hi ↦
        hgf.2 _ _ _ (h1 α hα i hi) (h2 α hα' i hi)
  refine not_hasInjectionIn_cardSuccIn hμ (hasInjectionIn_trans hν hB hμ
    ⟨f, hf, dom_eq_of_isFunc hfi.1 ▸ (isFunction_of_isFunc hfi.1).isFunc_dom_ran,
      fun x hx y hy z hz ↦ hfi.2 x hx y hy z (hBA hz)⟩
    (hasInjectionIn_trans hB hC hμ hBC (hasInjectionIn_trans hC hW hμ hCW hWμ)))

/-- The successor of `2 ^ κ`. -/
def big (V : Set ZFSet.{u}) [TransitiveModel V] (κ : ZFSet.{u}) : ZFSet.{u} :=
  cardSuccIn V (cardIn V (powersetIn V κ))

variable (S) in
/-- **The chain condition.** -/
theorem chain : HasKappaCC V S.poset (big V S.κ) := by
  intro A hA hAa
  have hk := S.kV
  have hW := powersetIn_mem (M := V) hk
  have hμ := cardIn_mem hW
  have hωW := hasInjectionIn_trans omega_mem hk hW (hasInjectionIn_of_subset omega_mem S.wk)
    (inj_power hk S.base.reg.1)
  have hB := inter_mem hA S.conds_mem
  have hi := size_of_disagree (S := S) hB (fun _ h ↦ (ZFSet.mem_inter.1 h).2)
    fun p hp q hq hl hv ↦ by
      by_contra hne
      obtain ⟨hpA, hpc⟩ := ZFSet.mem_inter.1 hp
      obtain ⟨hqA, hqc⟩ := ZFSet.mem_inter.1 hq
      have hpc := mem_conds.1 hpc
      have hqc := mem_conds.1 hqc
      obtain ⟨r, hr, h1, h2⟩ := hpc.compat hqc hl hv
      exact hAa.2 p hpA q hqA hne ⟨r, (S.mem_poset).2 (.inr hr),
        (S.poset_le_cond hpc).2 ⟨hr, h1.ext hr hpc⟩, (S.poset_le_cond hqc).2 ⟨hr, h2.ext hr hqc⟩⟩
  have hB' := insert_mem (empty_mem V) hB
  refine ⟨_, mem_cardSuccIn_of_isOrdinal hμ (isOrdinal_cardIn hW), hasInjectionIn_trans hA hB' hμ
    (hasInjectionIn_of_subset hA fun p hp ↦ ?_) (hasInjectionIn_trans hB' hW hμ
      (hasInjectionIn_insert_of_infinite hW hωW hB (empty_mem _) hi) (hasInjectionIn_cardIn hW))⟩
  rcases (S.mem_poset).1 (hAa.1 hp) with h | h
  · exact ZFSet.mem_insert_iff.2 (.inl h)
  · exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_inter.2 ⟨hp, mem_conds.2 h⟩)

end Setup

end TopologyByExample.Forcing.ProductModel
