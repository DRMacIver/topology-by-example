/-
Copyright (c) 2026 Lucas Alves de Almeida, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Alves de Almeida, David R. MacIver
-/
module

public import TopologyByExample.Theorems.Consolidated.DoubleMidsetPart02
import Mathlib.Tactic.Linter.Style

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.DoubleMidsetPart03`

Consolidated from 6 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: DoubleMidset/Centers.lean
section _Consolidated_001

/-!
# Where the center of a spherical arc can lie (Section 7)

* `lemma_7_2`: a nondegenerate component of a sphere about an edge point is an arc in one edge;
  all its pairs are strict with `N` even, and both midset points are crossings;
* `lemma_7_1`: tips are not centers;
* `lemma_7_3`: matching beyond the center;
* `lemma_7_4`: in a branched tree no center lies in the open edge carrying its arc.

## Provenance

Adapted from Lucas Alves de Almeida, *The Double Midset Conjecture for Metric Continua*
(preprint, Zenodo doi:10.5281/zenodo.24447758, Palomar `PALOMAR-2026-11-22-000025` v1),
repository https://github.com/LucasAlves8Sp/Double-midset-conjecture-for-metric-continua,
commit `b675cf4ad3986e7ae48e7bebefa9d78e93b98d39`,
file `lean/DoubleMidset/Centers.lean`, released under the Apache License 2.0.
Changes: ported from Lean `v4.35.0-rc2` and Mathlib `v4.35.0-rc2` to this repository's pinned Lean
and Mathlib; namespace `DoubleMidset` moved to `TopologyByExample.DoubleMidset`; `push_neg`
updated to `push Not`; deprecated Mathlib names updated; goal-changing `show` replaced by
`change`; unused section variables omitted via `omit ... in`; `set_option linter.longDeclaration
false in` added to declarations over 200 lines; explicit set/type annotations added for Lean 4.37
elaboration; long lines wrapped to 100 columns; no statement of the paper changed.

Per the upstream `AI_DISCLOSURE.md`, the upstream Lean code was written by Claude Opus 5.5 at the
request of Lucas Alves de Almeida (the mathematical proof and paper were developed with extensive
assistance from Claude Opus 5.5, ChatGPT Astra 6.2, and ChatGPT Sol 6.1). This port was made by
Antigravity (Google's AI model) working under the direction of David R. MacIver, following Lucas
Wiman's (`lucaswiman`) identification of the formalization; the upstream author has not reviewed
this port.
-/

@[expose] public section

open Set Topology Function Metric Filter

namespace TopologyByExample.DoubleMidset

universe u

variable {T : Type u} [MetricSpace T] [CompactSpace T] [ConnectedSpace T]
  [LocallyConnectedSpace T] [Nontrivial T] (hT : TreeHyp T)
include hT

theorem even_oddCount_swap {a b : T} (h : IsStrictPair a b) (hev : Even (oddCount a b)) :
    Even (oddCount b a) := by
  by_contra hodd
  rw [Nat.not_even_iff_odd] at hodd
  exact (Nat.not_even_iff_odd.2 (odd_oddCount_swap hT h.symm hodd)) hev

set_option linter.longDeclaration false in
/-- **Lemma 7.2 (the center is a crossing).** Let `x` be an edge point, `r > 0`, and `K` a
nondegenerate component of `S(x, r)`. Then `K` is an arc contained in one edge. For all distinct
`p, q ∈ K`, the pair `(p, q)` is strict, `N(p, q)` is even, and `M(p, q) = {x, y}` with
`y ∈ (p, q)`, where both `x` and `y` are crossings. -/
theorem lemma_7_2 (hDMP : HasDMP T) {x : T} (hx : x ∉ vertices T) {r : ℝ} (hr : 0 < r)
    {K : Set T} (hKdef : ∃ z ∈ sphere x r, K = connectedComponentIn (sphere x r) z)
    (hKnt : K.Nontrivial) :
    IsArc K ∧ (∃ ℓ, IsEdge ℓ ∧ K ⊆ ℓ) ∧
    ∀ p ∈ K, ∀ q ∈ K, p ≠ q → IsStrictPair p q ∧ Even (oddCount p q) ∧
      ∃ y, midset p q = {x, y} ∧ (∀ A, IsArcBetween A p q → y ∈ A ∧ y ≠ p ∧ y ≠ q) ∧
        IsCrossing (sgnf p q) x ∧ IsCrossing (sgnf p q) y := by
  have h2 : MidsetsAtMostTwo T := fun p q hpq => (hDMP p q hpq).le
  obtain ⟨z₀, hz₀, rfl⟩ := hKdef
  set K := connectedComponentIn (sphere x r) z₀ with hKeq
  have hKs : K ⊆ sphere x r := connectedComponentIn_subset _ _
  have hKc : IsClosed K := isClosed_of_closure_subset
    (isPreconnected_connectedComponentIn.closure.subset_connectedComponentIn
      (subset_closure (mem_connectedComponentIn hz₀))
      (closure_minimal hKs isClosed_sphere))
  have hKp : IsPreconnected K := isPreconnected_connectedComponentIn
  have hxK : x ∉ K := fun h => by
    have := hKs h; rw [mem_sphere, dist_self] at this; linarith
  have hsph : ∀ a ∈ K, ∀ b ∈ K, a ≠ b → IsSphericalArc (seg a b) x r := fun a ha b hb hab =>
    ⟨(seg_isArcBetween hab).isArc, hr, (seg_subset hT.noSCC hKp ha hb).trans hKs⟩
  obtain ⟨p₁, hp₁, q₁, hq₁, hpq₁⟩ := hKnt
  obtain ⟨-, -, ⟨hint, ℓ, hℓ, hℓsub⟩, -⟩ := lemma_6_2 hT h2 (hsph p₁ hp₁ q₁ hq₁ hpq₁)
  obtain ⟨g, hg, hgim, hg0, hg1⟩ := (seg_isArcBetween hpq₁).exists_param
  have hmseg : g (1 / 2) ∈ seg p₁ q₁ := hgim ▸ ⟨1 / 2, ⟨by norm_num, by norm_num⟩, rfl⟩
  have hmp : g (1 / 2) ≠ p₁ := fun e => by
    have := hg.2 ⟨by norm_num, by norm_num⟩ ⟨le_rfl, zero_le_one⟩ (e.trans hg0.symm)
    norm_num at this
  have hmq : g (1 / 2) ≠ q₁ := fun e => by
    have := hg.2 ⟨by norm_num, by norm_num⟩ ⟨zero_le_one, le_rfl⟩ (e.trans hg1.symm)
    norm_num at this
  have hmV : g (1 / 2) ∉ vertices T := hint p₁ q₁ (seg_isArcBetween hpq₁) _ hmseg hmp hmq
  have hmK : g (1 / 2) ∈ K := seg_subset hT.noSCC hKp hp₁ hq₁ hmseg
  have hKℓ : K ⊆ ℓ := by
    intro w hw
    by_cases hwm : w = g (1 / 2)
    · rw [hwm]; exact hℓsub hmseg
    · obtain ⟨-, -, ⟨-, ℓ', hℓ', hsub'⟩, -⟩ :=
        lemma_6_2 hT h2 (hsph _ hmK w hw (Ne.symm hwm))
      have := edge_unique hT hℓ hℓ' (hℓsub hmseg) (hsub' (left_mem_seg _ w)) hmV
      rw [this]; exact hsub' (right_mem_seg hT.noSCC _ w)
  obtain ⟨γ, hγ, hγℓ⟩ := exists_param_of_isEdge hT hℓ
  obtain ⟨α, β, hα, hαβ, hβ, hKeqγ⟩ :=
    exists_Icc_of_subset_edge hT hγ.arc hKc hKp (hγℓ ▸ hKℓ) hp₁ hq₁ hpq₁
  have hKarc : IsArcBetween K (γ α) (γ β) := by
    rw [hKeqγ]; exact hγ.arc.isArcBetween_Icc hα hαβ hβ
  have hγK : ∀ t ∈ Icc α β, γ t ∈ K := fun t ht => by rw [hKeqγ]; exact ⟨t, ht, rfl⟩
  have h01 : ∀ t ∈ Icc α β, t ∈ Icc (0 : ℝ) 1 := fun t ht => ⟨hα.trans ht.1, ht.2.trans hβ⟩
  have hγV : ∀ t ∈ Ioo α β, γ t ∉ vertices T := fun t ht =>
    hγ.interior t ⟨lt_of_le_of_lt hα ht.1, lt_of_lt_of_le ht.2 hβ⟩
  have hsphγ : ∀ t ∈ Icc α β, dist x (γ t) = r := fun t ht => by
    have := hKs (hγK t ht); rw [mem_sphere, dist_comm] at this; exact this
  have hxK' : x ∉ γ '' Icc α β := by rw [← hKeqγ]; exact hxK
  -- the exit end `q₀` of `K` towards `x`
  obtain ⟨τq, hτq, k, hk, hk0, hk1, -, hkout⟩ := exists_exit hT hγ hα hαβ hβ hxK'
  have hτqI : τq ∈ Icc α β := by
    rcases hτq with rfl | rfl
    exacts [⟨le_rfl, hαβ.le⟩, ⟨hαβ.le, le_rfl⟩]
  have hq₀K : γ τq ∈ K := hγK τq hτqI
  -- points off the sphere accumulate at `q₀`
  have hacc : ∀ ε > 0, ∃ b, dist b (γ τq) < ε ∧ dist x b ≠ r := by
    intro ε hε
    by_contra hall
    push Not at hall
    obtain ⟨δ, hδ, hδb⟩ := Metric.continuous_iff.1 hk.1 1 ε hε
    have hm1 : min (δ / 2) (1 / 2) ≤ δ / 2 := min_le_left _ _
    have hm2 : min (δ / 2) (1 / 2) ≤ 1 / 2 := min_le_right _ _
    have hm3 : 0 < min (δ / 2) (1 / 2) := lt_min (by linarith) (by norm_num)
    have hsub : k '' Icc (1 - min (δ / 2) (1 / 2)) 1 ⊆ sphere x r := by
      rintro _ ⟨t, ht, rfl⟩
      have hd : dist (k t) (k 1) < ε := hδb t (by
        rw [Real.dist_eq, abs_lt]; constructor <;> linarith [ht.1, ht.2])
      rw [hk1] at hd
      rw [mem_sphere, dist_comm]; exact hall _ hd
    have hcc : k '' Icc (1 - min (δ / 2) (1 / 2)) 1 ⊆ K := by
      rw [hKeq, connectedComponentIn_eq (show γ τq ∈ connectedComponentIn (sphere x r) z₀
        from hq₀K)]
      exact hk.isPreconnected_image.subset_connectedComponentIn
        ⟨1, ⟨by linarith, le_rfl⟩, hk1⟩ hsub
    have := hcc ⟨1 - min (δ / 2) (1 / 2), ⟨le_rfl, by linarith⟩, rfl⟩
    rw [hKeqγ] at this
    exact hkout _ ⟨by linarith, by linarith⟩ this
  -- the midset of a pair in `K`
  have hpair : ∀ t₁ ∈ Icc α β, ∀ t₂ ∈ Icc α β, t₁ ≠ t₂ →
      ∃ ρ ∈ Ioo (min t₁ t₂) (max t₁ t₂), midset (γ t₁) (γ t₂) = {x, γ ρ} := by
    intro t₁ ht₁ t₂ ht₂ hne
    have hne' : γ t₁ ≠ γ t₂ := fun e => hne (hγ.arc.2 (h01 _ ht₁) (h01 _ ht₂) e)
    have hs : sgnf (γ t₁) (γ t₂) (γ (min t₁ t₂)) * sgnf (γ t₁) (γ t₂) (γ (max t₁ t₂)) < 0 := by
      rcases le_total t₁ t₂ with h | h
      · rw [min_eq_left h, max_eq_right h]
        exact mul_neg_of_neg_of_pos (sgnf_left_neg hne') (sgnf_right_pos hne')
      · rw [min_eq_right h, max_eq_left h]
        exact mul_neg_of_pos_of_neg (sgnf_right_pos hne') (sgnf_left_neg hne')
    obtain ⟨ρ, hρ, hρ0⟩ := exists_zero_Ioo (continuous_sgnf _ _) hγ.arc.1 (min_lt_max.2 hne) hs
    have hyM : γ ρ ∈ midset (γ t₁) (γ t₂) := sgnf_eq_zero_iff.1 hρ0
    have hxM : x ∈ midset (γ t₁) (γ t₂) := by
      change dist x (γ t₁) = dist x (γ t₂); rw [hsphγ t₁ ht₁, hsphγ t₂ ht₂]
    have hρI : ρ ∈ Icc α β := ⟨le_trans (le_min ht₁.1 ht₂.1) hρ.1.le,
      hρ.2.le.trans (max_le ht₁.2 ht₂.2)⟩
    have hxy : x ≠ γ ρ := fun e => hxK (e ▸ hγK ρ hρI)
    refine ⟨ρ, hρ, ?_⟩
    have hsub : ({x, γ ρ} : Set T) ⊆ midset (γ t₁) (γ t₂) := by
      rintro w (rfl | rfl)
      exacts [hxM, hyM]
    exact ((toFinite _).eq_of_subset_of_encard_le hsub
      (by rw [hDMP _ _ hne', encard_pair hxy])).symm
  have hstrict : ∀ t₁ ∈ Icc α β, ∀ t₂ ∈ Icc α β, t₁ ≠ t₂ → IsStrictPair (γ t₁) (γ t₂) := by
    intro t₁ ht₁ t₂ ht₂ hne
    obtain ⟨ρ, hρ, hM⟩ := hpair t₁ ht₁ t₂ ht₂ hne
    refine ⟨fun e => hne (hγ.arc.2 (h01 _ ht₁) (h01 _ ht₂) e), fun u hu h0 => ?_⟩
    have huM : u ∈ midset (γ t₁) (γ t₂) := sgnf_eq_zero_iff.1 h0
    rw [hM] at huM
    rcases huM with rfl | rfl
    · exact hx hu
    · exact hγV ρ ⟨lt_of_le_of_lt (le_min ht₁.1 ht₂.1) hρ.1,
        lt_of_lt_of_le hρ.2 (max_le ht₁.2 ht₂.2)⟩ hu
  -- an interior point `p` of `K`; `N(p, q₀)` is even
  have hρp : (α + β) / 2 ∈ Ioo α β := ⟨by linarith, by linarith⟩
  have hρpτq : (α + β) / 2 ≠ τq := by
    rcases hτq with rfl | rfl
    · exact ne_of_gt hρp.1
    · exact ne_of_lt hρp.2
  have hstr0 := hstrict _ (Ioo_subset_Icc_self hρp) τq hτqI hρpτq
  have heven0 : Even (oddCount (γ ((α + β) / 2)) (γ τq)) := by
    have hS := strict_nhds hT hstr0
    have hcont : Continuous fun b : T => (γ ((α + β) / 2), b) :=
      continuous_const.prodMk continuous_id
    obtain ⟨ε, hε, hεb⟩ := Metric.mem_nhds_iff.1 (hcont.continuousAt.preimage_mem_nhds hS)
    obtain ⟨b, hb, hbr⟩ := hacc ε hε
    obtain ⟨hstrb, hcount⟩ := hεb (mem_ball.2 hb)
    have hpe : ∀ t ∈ Icc α β, t ≠ (α + β) / 2 → γ ((α + β) / 2) ≠ γ t := fun t ht hne e =>
      hne (hγ.arc.2 (h01 _ ht) (h01 _ (Ioo_subset_Icc_self hρp)) e.symm)
    have := lemma_6_3 hT hDMP (⟨hKarc.isArc, hr, hKs⟩ : IsSphericalArc K x r) hKarc
      (hγK _ (Ioo_subset_Icc_self hρp)) (hpe α ⟨le_rfl, hαβ.le⟩ (ne_of_lt hρp.1))
      (hpe β ⟨hαβ.le, le_rfl⟩ (ne_of_gt hρp.2)) hbr hstrb
    rw [hcount] at this; exact this
  refine ⟨hKarc.isArc, ⟨ℓ, hℓ, hKℓ⟩, fun p' hp' q' hq' hpq' => ?_⟩
  rw [hKeqγ] at hp' hq'
  obtain ⟨t₁, ht₁, rfl⟩ := hp'
  obtain ⟨t₂, ht₂, rfl⟩ := hq'
  have ht : t₁ ≠ t₂ := fun e => hpq' (congrArg γ e)
  -- distances from vertices are strictly monotone along `K`
  have hmono : ∀ u ∈ vertices T, StrictMonoOn (fun t => dist u (γ t)) (Icc α β) ∨
      StrictAntiOn (fun t => dist u (γ t)) (Icc α β) := by
    intro u hu
    refine (continuous_const.dist hγ.arc.1).continuousOn.strictMonoOn_of_injOn_Icc' hαβ.le ?_
    intro a ha b hb hab
    by_contra hne
    wlog hlt : a < b generalizing a b
    · exact this hb ha hab.symm (Ne.symm hne) (lt_of_le_of_ne (not_lt.1 hlt) (Ne.symm hne))
    have hux : u ≠ x := fun e => hx (e ▸ hu)
    by_cases hon : ∃ t ∈ Icc a b, γ t = u
    · obtain ⟨t, htI, rfl⟩ := hon
      have htab : t = a ∨ t = b := by
        by_contra hc
        push Not at hc
        exact hγV t ⟨lt_of_le_of_lt ha.1 (lt_of_le_of_ne htI.1 (Ne.symm hc.1)),
          lt_of_lt_of_le (lt_of_le_of_ne htI.2 hc.2) hb.2⟩ hu
      have hab' : dist (γ t) (γ a) = dist (γ t) (γ b) := hab
      rcases htab with rfl | rfl
      · rw [dist_self] at hab'
        exact hne (hγ.arc.2 (h01 _ ha) (h01 _ hb) (dist_eq_zero.1 hab'.symm))
      · rw [dist_self] at hab'
        exact hne (hγ.arc.2 (h01 _ ha) (h01 _ hb) (dist_eq_zero.1 hab').symm)
    · push Not at hon
      rcases sphere_strictMonoOn h2 hγ.arc (hα.trans ha.1) hlt.le (hb.2.trans hβ) hr
        (fun t ht => hsphγ t ⟨ha.1.trans ht.1, ht.2.trans hb.2⟩) hon hux with h | h
      · exact absurd hab (h ⟨le_rfl, hlt.le⟩ ⟨hlt.le, le_rfl⟩ hlt).ne
      · exact absurd hab (h ⟨le_rfl, hlt.le⟩ ⟨hlt.le, le_rfl⟩ hlt).ne'
  have hstr := hstrict t₁ ht₁ t₂ ht₂ ht
  have hmid : (α + β) / 2 ∈ Icc α β := Ioo_subset_Icc_self hρp
  have heven : Even (oddCount (γ t₁) (γ t₂)) := by
    by_cases hord : (t₁ < t₂ ↔ (α + β) / 2 < τq)
    · have : oddCount (γ t₁) (γ t₂) = oddCount (γ ((α + β) / 2)) (γ τq) := by
        unfold oddCount; congr 1; ext u
        simp only [mem_ofPred_eq]
        refine and_congr_right fun hu => ?_
        exact sub_neg_iff_of_strictMono (hmono u hu.1) ht₁ ht₂ hmid hτqI ht hρpτq hord
      rw [this]; exact heven0
    · have hord' : (t₁ < t₂ ↔ τq < (α + β) / 2) := by
        constructor
        · intro h; by_contra h'; push Not at h'
          exact hord ⟨fun _ => lt_of_le_of_ne h' hρpτq, fun _ => h⟩
        · intro h; by_contra h'; push Not at h'
          exact hord ⟨fun h'' => absurd h'' (not_lt.2 h'), fun h'' => absurd h (not_lt.2 h''.le)⟩
      have : oddCount (γ t₁) (γ t₂) = oddCount (γ τq) (γ ((α + β) / 2)) := by
        unfold oddCount; congr 1; ext u
        simp only [mem_ofPred_eq]
        refine and_congr_right fun hu => ?_
        exact sub_neg_iff_of_strictMono (hmono u hu.1) ht₁ ht₂ hτqI hmid ht (Ne.symm hρpτq) hord'
      rw [this]; exact even_oddCount_swap hT hstr0 heven0
  obtain ⟨ρ, hρ, hM⟩ := hpair t₁ ht₁ t₂ ht₂ ht
  obtain ⟨-, -, h3, -⟩ := cor_5_5 hT hDMP hstr
  have hcr := h3 heven
  refine ⟨hstr, heven, γ ρ, hM, fun A hA => ?_, hcr x (hM ▸ mem_insert _ _),
    hcr (γ ρ) (hM ▸ mem_insert_of_mem _ rfl)⟩
  have hρI : ρ ∈ Icc (0 : ℝ) 1 := ⟨(hα.trans (le_min ht₁.1 ht₂.1)).trans hρ.1.le,
    hρ.2.le.trans ((max_le ht₁.2 ht₂.2).trans hβ)⟩
  rw [← seg_eq hT.noSCC hA, hγ.arc.seg_image hT (h01 _ ht₁) (h01 _ ht₂), ← Icc_min_max]
  refine ⟨⟨ρ, Ioo_subset_Icc_self hρ, rfl⟩, fun e => ?_, fun e => ?_⟩
  · have := hγ.arc.2 hρI (h01 _ ht₁) e
    rw [this] at hρ
    rcases le_total t₁ t₂ with h | h
    · rw [min_eq_left h] at hρ; linarith [hρ.1]
    · rw [max_eq_left h] at hρ; linarith [hρ.2]
  · have := hγ.arc.2 hρI (h01 _ ht₂) e
    rw [this] at hρ
    rcases le_total t₁ t₂ with h | h
    · rw [max_eq_right h] at hρ; linarith [hρ.2]
    · rw [min_eq_right h] at hρ; linarith [hρ.1]

set_option linter.longDeclaration false in
/-- **Lemma 7.1 (tips are not centers).** No tip of `T` is the center of a spherical arc. -/
theorem lemma_7_1 (hDMP : HasDMP T) {x : T} (hx : IsTip x) {I : Set T} {r : ℝ} :
    ¬ IsSphericalArc I x r := by
  intro hI
  have h2 : MidsetsAtMostTwo T := fun p q hpq => (hDMP p q hpq).le
  have hxV : x ∈ vertices T := Or.inl hx
  have hr := hI.2.1
  obtain ⟨-, -, ⟨-, ℓ, hℓ, hIℓ⟩, -⟩ := lemma_6_2 hT h2 hI
  obtain ⟨γ, hγ, hγℓ⟩ := exists_param_of_isEdge hT hℓ
  obtain ⟨e₁, e₂, hIe⟩ := hI.1.exists_isArcBetween
  obtain ⟨α, β, hα, hαβ, hβ, hIeq⟩ := exists_Icc_of_subset_edge hT hγ.arc hIe.isCompact.isClosed
    hIe.isConnected.isPreconnected (hγℓ ▸ hIℓ) hIe.left_mem hIe.right_mem hIe.ne
  have hsphγ : ∀ t ∈ Icc α β, dist x (γ t) = r := fun t ht => by
    have := hI.2.2 (show γ t ∈ I by rw [hIeq]; exact ⟨t, ht, rfl⟩)
    rw [mem_sphere, dist_comm] at this; exact this
  -- shrink `I` into the open edge
  set α' := (2 * α + β) / 3
  set β' := (α + 2 * β) / 3
  have hα' : 0 < α' := by simp only [α']; linarith
  have hαβ' : α' < β' := by simp only [α', β']; linarith
  have hβ' : β' < 1 := by simp only [β']; linarith
  have hsub' : Icc α' β' ⊆ Icc α β := Icc_subset_Icc (by simp only [α']; linarith)
    (by simp only [β']; linarith)
  set I₀ := γ '' Icc α' β'
  have hI₀ab : IsArcBetween I₀ (γ α') (γ β') := hγ.arc.isArcBetween_Icc hα'.le hαβ' hβ'.le
  have hI₀ : IsSphericalArc I₀ x r := ⟨hI₀ab.isArc, hr, by
    rintro _ ⟨t, ht, rfl⟩; rw [mem_sphere, dist_comm]; exact hsphγ t (hsub' ht)⟩
  have hI₀V : ∀ z ∈ I₀, z ∉ vertices T := by
    rintro _ ⟨t, ht, rfl⟩; exact hγ.interior t ⟨by linarith [ht.1], by linarith [ht.2]⟩
  have hxI₀ : x ∉ I₀ := fun h => hI₀V x h hxV
  have h01' : ∀ t ∈ Icc α' β', t ∈ Icc (0 : ℝ) 1 := fun t ht =>
    ⟨by linarith [ht.1], by linarith [ht.2]⟩
  -- the exit end `s` and the arc `k` from `x` to `s`
  obtain ⟨τs, hτs, k, hk, hk0, hk1, -, hkout⟩ := exists_exit hT hγ hα'.le hαβ' hβ'.le hxI₀
  have hτsI : τs ∈ Icc α' β' := by
    rcases hτs with rfl | rfl
    exacts [⟨le_rfl, hαβ'.le⟩, ⟨hαβ'.le, le_rfl⟩]
  have hsI₀ : k 1 ∈ I₀ := by rw [hk1]; exact ⟨τs, hτsI, rfl⟩
  -- the point `q`: closest to `x` on `[s, x]` at distance `r`
  set Q := {t | t ∈ Icc (0 : ℝ) 1 ∧ dist x (k t) = r}
  have hQc : IsCompact Q := isCompact_Icc.inter_right
    (isClosed_eq (continuous_const.dist hk.1) continuous_const)
  have h1Q : (1 : ℝ) ∈ Q := ⟨⟨zero_le_one, le_rfl⟩, by
    have := hI₀.2.2 hsI₀; rw [mem_sphere, dist_comm] at this; exact this⟩
  have hτQ : sInf Q ∈ Q := hQc.sInf_mem ⟨1, h1Q⟩
  set τ := sInf Q
  have hτpos : 0 < τ := by
    rcases eq_or_lt_of_le hτQ.1.1 with e | e
    · exfalso; have := hτQ.2; rw [← e, hk0, dist_self] at this; linarith
    · exact e
  have hτ1 : τ ≤ 1 := hτQ.1.2
  have hbelow : ∀ t ∈ Ico (0 : ℝ) τ, dist x (k t) < r := by
    intro t ht
    by_contra hge
    push Not at hge
    have hc : ContinuousOn (fun t => dist x (k t)) (Icc 0 t) :=
      (continuous_const.dist hk.1).continuousOn
    obtain ⟨t', ht', he⟩ := intermediate_value_Icc ht.1 hc
      (show r ∈ Icc (dist x (k 0)) (dist x (k t)) by rw [hk0, dist_self]; exact ⟨hr.le, hge⟩)
    have : τ ≤ t' := csInf_le ⟨0, fun t ht => ht.1.1⟩
      ⟨⟨ht'.1, ht'.2.trans (ht.2.le.trans hτ1)⟩, he⟩
    linarith [ht'.2, ht.2]
  set q := k τ
  have hxq : dist x q = r := hτQ.2
  have hτI : τ ∈ Icc (0 : ℝ) 1 := ⟨hτpos.le, hτ1⟩
  -- the site `p`
  have hbad : (⋃ u ∈ vertices T \ {x}, {t | t ∈ Ioo α' β' ∧ dist u (γ t) = dist u q}).Finite := by
    refine (hT.vertices_finite.sdiff).biUnion fun u hu => Subsingleton.finite ?_
    rintro t ⟨ht, hte⟩ t' ⟨ht', hte'⟩
    have hinj := (lemma_6_2 hT h2 hI₀).1 u (fun h => hI₀V u h hu.1) hu.2
    exact hγ.arc.2 (h01' t (Ioo_subset_Icc_self ht)) (h01' t' (Ioo_subset_Icc_self ht'))
      (hinj ⟨t, Ioo_subset_Icc_self ht, rfl⟩ ⟨t', Ioo_subset_Icc_self ht', rfl⟩
        (hte.trans hte'.symm))
  obtain ⟨tp, htp, htpbad⟩ := ((Ioo_infinite hαβ').sdiff hbad).nonempty
  set p := γ tp
  have hpI₀ : p ∈ I₀ := ⟨tp, Ioo_subset_Icc_self htp, rfl⟩
  have hxp : dist x p = r := hsphγ tp (hsub' (Ioo_subset_Icc_self htp))
  have hpu : ∀ u ∈ vertices T, u ≠ x → dist u p ≠ dist u q := fun u hu hux he =>
    htpbad (mem_biUnion (x := u) ⟨hu, hux⟩ ⟨htp, he⟩)
  have hpα : p ≠ γ α' := fun e => by
    have := hγ.arc.2 (h01' _ (Ioo_subset_Icc_self htp)) (h01' α' ⟨le_rfl, hαβ'.le⟩) e
    linarith [htp.1]
  have hpβ : p ≠ γ β' := fun e => by
    have := hγ.arc.2 (h01' _ (Ioo_subset_Icc_self htp)) (h01' β' ⟨hαβ'.le, le_rfl⟩) e
    linarith [htp.2]
  have hpq : p ≠ q := by
    intro e
    rcases eq_or_lt_of_le hτ1 with e1 | e1
    · rw [show q = k 1 by rw [← e1], hk1] at e
      have := hγ.arc.2 (h01' _ (Ioo_subset_Icc_self htp)) (h01' _ hτsI) e
      rcases hτs with h | h <;> rw [h] at this <;> linarith [htp.1, htp.2]
    · exact hkout τ ⟨hτpos.le, e1⟩ (show q ∈ I₀ from e ▸ hpI₀)
  -- the arc `[p, q]` avoids `x`
  have hsegpq : seg p q ⊆ I₀ ∪ k '' Icc τ 1 := by
    have hu : IsPreconnected (I₀ ∪ k '' Icc τ 1) :=
      hI₀ab.isConnected.isPreconnected.union (k 1) hsI₀ ⟨1, ⟨hτ1, le_rfl⟩, rfl⟩
        hk.isPreconnected_image
    exact seg_subset hT.noSCC hu (Or.inl hpI₀) (Or.inr ⟨τ, ⟨le_rfl, hτ1⟩, rfl⟩)
  have hxseg : x ∉ seg p q := by
    intro h
    rcases hsegpq h with h | ⟨t, ht, he⟩
    · exact hxI₀ h
    · have := hk.2 ⟨hτpos.le.trans ht.1, ht.2⟩ ⟨le_rfl, zero_le_one⟩ (he.trans hk0.symm)
      linarith [ht.1]
  have hinter : seg p q ∩ k '' Icc 0 τ ⊆ {q} := by
    rintro w ⟨hw, ⟨t, ht, rfl⟩⟩
    rcases hsegpq hw with h | ⟨t', ht', he⟩
    · rcases eq_or_lt_of_le (ht.2.trans hτ1) with e1 | e1
      · have : t = τ := le_antisymm ht.2 (e1 ▸ hτ1)
        rw [this]; rfl
      · exact absurd h (hkout t ⟨ht.1, e1⟩)
    · have := hk.2 ⟨hτpos.le.trans ht'.1, ht'.2⟩ ⟨ht.1, ht.2.trans hτ1⟩ he
      have : t = τ := le_antisymm ht.2 (this ▸ ht'.1)
      rw [this]; rfl
  -- the second midset point `y` is a crossing
  obtain ⟨m, hm, hmim, hm0, hm1⟩ := (seg_isArcBetween hpq).exists_param
  set f := sgnf p q
  have hfs : f (m 0) * f (m 1) < 0 := by
    rw [hm0, hm1]; exact mul_neg_of_neg_of_pos (sgnf_left_neg hpq) (sgnf_right_pos hpq)
  obtain ⟨ρ, hρ, hρ0⟩ := exists_zero_Ioo (continuous_sgnf p q) hm.1 zero_lt_one hfs
  set y := m ρ
  have hyseg : y ∈ seg p q := hmim ▸ ⟨ρ, Ioo_subset_Icc_self hρ, rfl⟩
  have hxy : x ≠ y := fun e => hxseg (e ▸ hyseg)
  have hxM : x ∈ midset p q := by change dist x p = dist x q; rw [hxp, hxq]
  have hM : midset p q = {x, y} := by
    have hsub : ({x, y} : Set T) ⊆ midset p q := by
      rintro w (rfl | rfl)
      exacts [hxM, sgnf_eq_zero_iff.1 hρ0]
    exact ((toFinite _).eq_of_subset_of_encard_le hsub
      (by rw [hDMP _ _ hpq, encard_pair hxy])).symm
  have hyV : y ∉ vertices T := fun hyV => hpu y hyV (Ne.symm hxy) (sgnf_eq_zero_iff.1 hρ0)
  have hmuniq : ∀ t ∈ Icc (0 : ℝ) 1, ∀ (g : T → ℝ), (∀ z, g z = 0 → z = y) → g (m t) = 0 →
      t = ρ := fun t ht g hg h0 => hm.2 ht (Ioo_subset_Icc_self hρ) (hg _ h0)
  have hfzero : ∀ z, f z = 0 → z = x ∨ z = y := fun z hz => by
    have : z ∈ midset p q := sgnf_eq_zero_iff.1 hz
    rw [hM] at this; exact this
  -- `f > 0` on `(x, q]`
  have hfq : 0 < f q := sgnf_right_pos hpq
  have hpos : ∀ t ∈ Ioc (0 : ℝ) τ, 0 < f (k t) := by
    have hnz : ∀ t ∈ Ioc (0 : ℝ) τ, (f ∘ k) t ≠ 0 := by
      intro t ht h0
      rcases hfzero _ h0 with h | h
      · have := hk.2 ⟨ht.1.le, ht.2.trans hτ1⟩ ⟨le_rfl, zero_le_one⟩ (h.trans hk0.symm)
        linarith [ht.1]
      · have hyq : y ∈ ({q} : Set T) :=
          hinter ⟨hyseg, ⟨t, ⟨ht.1.le, ht.2⟩, h⟩⟩
        rw [mem_singleton_iff] at hyq
        rw [hyq] at hρ0; exact absurd hρ0 hfq.ne'
    intro t ht
    have := const_sign isPreconnected_Ioc ((continuous_sgnf p q).comp hk.1).continuousOn hnz
      t ht τ ⟨hτpos, le_rfl⟩
    exact pos_of_mul_pos_left this hfq.le |>.trans_le' le_rfl
  -- a neighbourhood of the tip
  obtain ⟨δ₁, hδ₁, hball₁, hδV⟩ := tip_nhds hT hx hk hk0 hτpos hτ1
  set δ := min (δ₁ / 2) (r / 2)
  have hδ : 0 < δ := lt_min (by linarith) (by linarith)
  have hδ1 : δ ≤ δ₁ / 2 := min_le_left _ _
  have hδ2 : δ ≤ r / 2 := min_le_right _ _
  have hnear : ∀ z, dist x z ≤ δ → z ≠ x → 0 < f z := by
    intro z hz hzx
    obtain ⟨t, ht, rfl⟩ := hball₁ (show z ∈ ball x δ₁ by
      rw [mem_ball, dist_comm]; linarith)
    refine hpos t ⟨lt_of_le_of_ne ht.1 fun e => hzx ?_, ht.2.le⟩
    rw [← e, hk0]
  -- the modified function `g` (instead of cutting the tree)
  set g : T → ℝ := fun z => max (f z) (δ - dist x z)
  have hgc : Continuous g :=
    (continuous_sgnf p q).max (continuous_const.sub (continuous_const.dist continuous_id))
  have hgx : 0 < g x := lt_max_of_lt_right (by rw [dist_self]; linarith)
  have hgzero : ∀ z, g z = 0 ↔ z = y := by
    intro z
    constructor
    · intro hz
      by_cases hzδ : dist x z ≤ δ
      · exfalso
        by_cases hzx : z = x
        · rw [hzx] at hz; linarith
        · have := hnear z hzδ hzx
          have : f z ≤ g z := le_max_left _ _
          linarith
      · push Not at hzδ
        have hf0 : f z = 0 := by
          have h1 : f z ≤ 0 := hz ▸ le_max_left _ _
          by_contra hne
          have h3 : f z < 0 := lt_of_le_of_ne h1 hne
          have : g z < 0 := max_lt h3 (by linarith)
          linarith
        rcases hfzero z hf0 with h | h
        · rw [h, dist_self] at hzδ; linarith
        · exact h
    · rintro rfl
      have hyδ : δ < dist x y := by
        by_contra hle
        push Not at hle
        have := hnear y hle (Ne.symm hxy)
        have hfy : f y = 0 := hρ0
        rw [hfy] at this; exact lt_irrefl _ this
      change max (f y) (δ - dist x y) = 0
      have hfy : f y = 0 := hρ0
      rw [hfy]; exact max_eq_left (by linarith)
  have hgfin : (g ⁻¹' {0}).Finite := (finite_singleton y).subset fun z hz => (hgzero z).1 hz
  have hgV : ∀ u ∈ vertices T, g u ≠ 0 := fun u hu h0 => hyV ((hgzero u).1 h0 ▸ hu)
  have hgp : g p < 0 := max_lt (sgnf_left_neg hpq) (by rw [hxp]; linarith)
  have hgq : 0 < g q := lt_max_of_lt_left hfq
  have hcross : IsCrossing g y := by
    refine isCrossing_of_arc hT hm hgc hgfin le_rfl hρ.1 hρ.2 le_rfl ?_ ((hgzero y).2 rfl) hyV
      fun t ht h0 => hmuniq t ht g (fun z hz => (hgzero z).1 hz) h0
    rw [hm0, hm1]; exact mul_neg_of_neg_of_pos hgp hgq
  have hcr : {z | IsCrossing g z} = {y} := by
    ext z; constructor
    · intro hz; exact (hgzero z).1 hz.2.1
    · rintro rfl; exact hcross
  have hpar := lemma_5_4 hT hgc hgfin hgV
  rw [hcr, ncard_singleton] at hpar
  -- `g` and `f` have the same signs at the vertices other than `x`
  have hfar : ∀ u ∈ vertices T, u ≠ x → δ < dist x u := fun u hu hux => by
    have := hδV u hu hux; linarith
  have hS : {u | u ∈ oddVertices T ∧ g u < 0} = {u | u ∈ oddVertices T ∧ u ≠ x ∧ f u < 0} := by
    ext u
    simp only [mem_ofPred_eq]
    constructor
    · rintro ⟨hu, hgu⟩
      have hux : u ≠ x := fun e => by rw [e] at hgu; linarith
      exact ⟨hu, hux, lt_of_le_of_lt (le_max_left _ _) hgu⟩
    · rintro ⟨hu, hux, hfu⟩
      exact ⟨hu, max_lt hfu (by linarith [hfar u hu.1 hux])⟩
  rw [hS] at hpar
  -- a site `b` just beyond `q`
  have hfu : ∀ u ∈ vertices T \ {x}, f u ≠ 0 := fun u hu h0 => by
    rcases hfzero u h0 with h | h
    · exact hu.2 h
    · exact hyV (h ▸ hu.1)
  have hev : ∀ᶠ b in 𝓝 q, ∀ u ∈ vertices T \ {x}, 0 < sgnf p b u * f u := by
    refine (eventually_all_finite hT.vertices_finite.sdiff).2 fun u hu => ?_
    have hc : Continuous fun b => sgnf p b u * f u :=
      (continuous_sgnf_param continuous_const continuous_id continuous_const).mul continuous_const
    exact hc.continuousAt.eventually (lt_mem_nhds (mul_self_pos.2 (hfu u hu)))
  obtain ⟨ε, hε, hεb⟩ := Metric.eventually_nhds_iff.1 hev
  obtain ⟨η, hη, hηk⟩ := Metric.continuous_iff.1 hk.1 τ ε hε
  set tb := τ - min (η / 2) (τ / 2)
  have hm1' : min (η / 2) (τ / 2) ≤ η / 2 := min_le_left _ _
  have hm2' : min (η / 2) (τ / 2) ≤ τ / 2 := min_le_right _ _
  have hm3' : 0 < min (η / 2) (τ / 2) := lt_min (by linarith) (by linarith)
  have htb : tb ∈ Ico (0 : ℝ) τ := ⟨by simp only [tb]; linarith, by simp only [tb]; linarith⟩
  set b := k tb
  have hbq : dist b q < ε := hηk tb (by
    rw [Real.dist_eq, abs_lt]; constructor <;> simp only [tb] <;> linarith)
  have hsignb := hεb hbq
  have hxb : dist x b < r := hbelow tb htb
  have hbp : p ≠ b := fun e => hkout tb ⟨htb.1, htb.2.trans_le hτ1⟩ (show b ∈ I₀ from e ▸ hpI₀)
  have hpbx : 0 < sgnf p b x := by
    change 0 < dist x p - dist x b; rw [hxp]; linarith
  have hstr : IsStrictPair p b := by
    refine ⟨hbp, fun u hu h0 => ?_⟩
    by_cases hux : u = x
    · rw [hux] at h0; linarith
    · have := hsignb u ⟨hu, hux⟩; rw [h0, zero_mul] at this; exact lt_irrefl _ this
  have hcount : oddCount p b = {u | u ∈ oddVertices T ∧ u ≠ x ∧ f u < 0}.ncard := by
    unfold oddCount; congr 1; ext u
    simp only [mem_ofPred_eq]
    constructor
    · rintro ⟨hu, hbu⟩
      have hux : u ≠ x := fun e => by rw [e] at hbu; linarith
      have := hsignb u ⟨hu.1, hux⟩
      refine ⟨hu, hux, ?_⟩
      by_contra hc; push Not at hc; nlinarith
    · rintro ⟨hu, hux, hfu'⟩
      have := hsignb u ⟨hu.1, hux⟩
      refine ⟨hu, ?_⟩
      by_contra hc; push Not at hc; nlinarith
  have hodd : Odd (oddCount p b) := by rw [hcount, Nat.odd_iff]; omega
  exact (Nat.not_even_iff_odd.2 hodd) (lemma_6_3 hT hDMP hI₀ hI₀ab hpI₀ hpα hpβ hxb.ne hstr)

omit hT [CompactSpace T] [ConnectedSpace T] [LocallyConnectedSpace T] [Nontrivial T] in
theorem IsTip.mem_oddVertices {e : T} (he : IsTip e) : e ∈ oddVertices T :=
  ⟨Or.inl he, 1, by rw [he]; rfl, odd_one⟩

omit [CompactSpace T] [ConnectedSpace T] [LocallyConnectedSpace T] [Nontrivial T] hT in
/-- Signs at finitely many points persist for nearby sites. -/
theorem sign_persist {F : Set T} (hF : F.Finite) {a b : T} (h : ∀ u ∈ F, sgnf a b u ≠ 0) :
    ∀ᶠ p : T × T in 𝓝 (a, b), ∀ u ∈ F, 0 < sgnf p.1 p.2 u * sgnf a b u := by
  refine (eventually_all_finite hF).2 fun u hu => ?_
  have hc : Continuous fun p : T × T => sgnf p.1 p.2 u * sgnf a b u :=
    (continuous_sgnf_param continuous_fst continuous_snd continuous_const).mul continuous_const
  exact hc.continuousAt.eventually (lt_mem_nhds (mul_self_pos.2 (h u hu)))

set_option linter.longDeclaration false in
/-- **Lemma 7.3 (matching beyond the center).** Let `ℓ` be an edge parametrized by `k` with the
tip `e = k 1` as an end, and `s = k σ`, `s' = k σ'`, `x = k ξ` with `0 < σ < σ' < ξ < 1`, and
`I = [s, s'] ⊆ S(x, r)`, `r > 0`. Then
(a) `h_e` is strictly increasing on `I` from `s` to `s'`;
(b) `Z = {z ∈ (s', e) : h_e(s) < h_e(z) < h_e(s')}` is open, and for every `a ∈ (s, s')` it
contains a point `b` with `h_e(b) = h_e(a)`;
(c) `Z ⊆ S(x, r) ∩ (x, e)`, and `M(p_z, z) = {e, x}` for `z ∈ Z` and `p_z ∈ (s, s')` with
`h_e(p_z) = h_e(z)`. -/
theorem lemma_7_3 (hDMP : HasDMP T) {ℓ : Set T} (hℓ : IsEdge ℓ) {k : ℝ → T} (hkc : Continuous k)
    (hki : InjOn k (Icc 0 1)) (hkℓ : k '' Icc 0 1 = ℓ) (he : IsTip (k 1)) {σ σ' ξ : ℝ}
    (h0 : 0 < σ) (h1 : σ < σ') (h2 : σ' < ξ) (h3 : ξ < 1) {r : ℝ} (hr : 0 < r)
    (hI : k '' Icc σ σ' ⊆ sphere (k ξ) r) :
    StrictMonoOn (fun t => dist (k 1) (k t)) (Icc σ σ') ∧
    (IsOpen {z | z ∈ k '' Ioo σ' 1 ∧ dist (k 1) (k σ) < dist (k 1) z ∧
        dist (k 1) z < dist (k 1) (k σ')} ∧
      ∀ a ∈ k '' Ioo σ σ', ∃ b ∈ {z | z ∈ k '' Ioo σ' 1 ∧ dist (k 1) (k σ) < dist (k 1) z ∧
        dist (k 1) z < dist (k 1) (k σ')}, dist (k 1) b = dist (k 1) a) ∧
    ({z | z ∈ k '' Ioo σ' 1 ∧ dist (k 1) (k σ) < dist (k 1) z ∧
        dist (k 1) z < dist (k 1) (k σ')} ⊆ sphere (k ξ) r ∩ k '' Ioo ξ 1 ∧
      ∀ z ∈ {z | z ∈ k '' Ioo σ' 1 ∧ dist (k 1) (k σ) < dist (k 1) z ∧
        dist (k 1) z < dist (k 1) (k σ')}, ∀ pz ∈ k '' Ioo σ σ', dist (k 1) pz = dist (k 1) z →
        midset pz z = {k 1, k ξ}) := by
  have hk : IsArcParam k := ⟨hkc, hki⟩
  have hγ : IsEdgeParam k := isEdgeParam_of_isEdge hT hℓ hk hkℓ
  have hD2 : MidsetsAtMostTwo T := fun p q hpq => (hDMP p q hpq).le
  set e := k 1
  set x := k ξ
  set φ := fun t => dist e (k t)
  have hφc : Continuous φ := continuous_const.dist hkc
  have hxV : x ∉ vertices T := hγ.interior ξ ⟨by linarith, h3⟩
  have hI01 : ∀ t ∈ Icc σ σ', t ∈ Icc (0 : ℝ) 1 := fun t ht =>
    ⟨by linarith [ht.1], by linarith [ht.2]⟩
  have hsphI : ∀ t ∈ Icc σ σ', dist x (k t) = r := fun t ht => by
    have := hI ⟨t, ht, rfl⟩; rw [mem_sphere, dist_comm] at this; exact this
  -- (a) strict increase of `h_e` on `I`
  have ha : StrictMonoOn φ (Icc σ σ') := by
    intro t₁ ht₁ t₂ ht₂ hlt
    have hne : k t₁ ≠ k t₂ := fun e' => hlt.ne (hki (hI01 _ ht₁) (hI01 _ ht₂) e')
    set K := connectedComponentIn (sphere x r) (k t₁)
    have hIK : k '' Icc σ σ' ⊆ K :=
      hk.isPreconnected_image.subset_connectedComponentIn ⟨t₁, ht₁, rfl⟩ hI
    obtain ⟨-, -, hpairs⟩ := lemma_7_2 hT hDMP hxV hr ⟨k t₁, hI ⟨t₁, ht₁, rfl⟩, rfl⟩
      ⟨k t₁, hIK ⟨t₁, ht₁, rfl⟩, k t₂, hIK ⟨t₂, ht₂, rfl⟩, hne⟩
    obtain ⟨hstr, -, y, hM, hyA, hxcr, -⟩ :=
      hpairs _ (hIK ⟨t₁, ht₁, rfl⟩) _ (hIK ⟨t₂, ht₂, rfl⟩) hne
    obtain ⟨hyA', hy1, hy2⟩ := hyA _ (hk.isArcBetween_Icc (by linarith [ht₁.1]) hlt
      (by linarith [ht₂.2]))
    obtain ⟨ρ, hρ, rfl⟩ := hyA'
    have hρ' : ρ ∈ Ioo t₁ t₂ := ⟨lt_of_le_of_ne hρ.1 fun e' => hy1 (by rw [e']),
      lt_of_le_of_ne hρ.2 fun e' => hy2 (by rw [e'])⟩
    set f := sgnf (k t₁) (k t₂)
    have hfc : Continuous (f ∘ k) := (continuous_sgnf _ _).comp hkc
    have hzeros : ∀ t ∈ Icc (0 : ℝ) 1, f (k t) = 0 → t = ρ ∨ t = ξ := by
      intro t ht h0
      have : k t ∈ midset (k t₁) (k t₂) := sgnf_eq_zero_iff.1 h0
      rw [hM] at this
      rcases this with h | h
      · right; exact hki ht ⟨by linarith, by linarith⟩ h
      · left; exact hki ht ⟨by linarith [hρ'.1, ht₁.1], by linarith [hρ'.2, ht₂.2]⟩ h
    have hft₂ : 0 < f (k t₂) := sgnf_right_pos hne
    -- positive between `y` and `x`
    have hmid : ∀ t ∈ Ioo ρ ξ, 0 < f (k t) := by
      intro t ht
      have := const_sign isPreconnected_Ioo hfc.continuousOn (fun t' ht' h0 => by
        rcases hzeros t' ⟨by linarith [ht'.1, hρ'.1, ht₁.1], by linarith [ht'.2]⟩ h0 with h | h
        · linarith [ht'.1]
        · linarith [ht'.2]) t ht t₂ ⟨hρ'.2, by linarith [ht₂.2]⟩
      exact pos_of_mul_pos_left this hft₂.le |>.trans_le' le_rfl
    obtain ⟨ε, hε, hside⟩ := hxcr.along hT hk ⟨by linarith, h3⟩ rfl
    set δ := min (ε / 2) (min ((ξ - t₂) / 2) ((1 - ξ) / 2))
    have hδ : 0 < δ := lt_min (by linarith) (lt_min (by linarith [ht₂.2]) (by linarith))
    have hδ1 : δ ≤ ε / 2 := min_le_left _ _
    have hδ2 : δ ≤ (ξ - t₂) / 2 := (min_le_right _ _).trans (min_le_left _ _)
    have hδ3 : δ ≤ (1 - ξ) / 2 := (min_le_right _ _).trans (min_le_right _ _)
    have hpos := hmid (ξ - δ) ⟨by linarith [hρ'.2], by linarith⟩
    have hneg : f (k (ξ + δ)) < 0 := by
      have := hside (ξ - δ) ⟨by linarith, by linarith⟩ (ξ + δ) ⟨by linarith, by linarith⟩
      by_contra hc; push Not at hc
      have : 0 ≤ f (k (ξ - δ)) * f (k (ξ + δ)) := mul_nonneg hpos.le hc
      linarith
    have hfe : f e < 0 := by
      have hnz : ∀ t' ∈ Ioc ξ 1, (f ∘ k) t' ≠ 0 := fun t' ht' h0 => by
        rcases hzeros t' ⟨by linarith [ht'.1], ht'.2⟩ h0 with h | h
        · linarith [ht'.1, hρ'.2, ht₂.2]
        · linarith [ht'.1]
      have hprod : 0 < f (k 1) * f (k (ξ + δ)) :=
        const_sign isPreconnected_Ioc hfc.continuousOn hnz 1 ⟨h3, le_rfl⟩ (ξ + δ)
          ⟨by linarith, by linarith⟩
      by_contra hc; push Not at hc
      linarith [mul_nonpos_of_nonneg_of_nonpos hc hneg.le]
    change dist e (k t₁) < dist e (k t₂)
    have : f e = dist e (k t₁) - dist e (k t₂) := rfl
    linarith
  -- the set `Z`
  set Z := {z | z ∈ k '' Ioo σ' 1 ∧ dist e (k σ) < dist e z ∧ dist e z < dist e (k σ')}
  have hZo : IsOpen Z := (hγ.isOpen_image_Ioo hT (by linarith) le_rfl).inter
    ((isOpen_lt continuous_const (continuous_const.dist continuous_id)).inter
      (isOpen_lt (continuous_const.dist continuous_id) continuous_const))
  have hφpos : ∀ t ∈ Icc (0 : ℝ) 1, t ≠ 1 → 0 < φ t := fun t ht h1' =>
    dist_pos.2 fun e' => h1' (hki ⟨zero_le_one, le_rfl⟩ ht e').symm
  have hmatch : ∀ t ∈ Ioo σ σ', ∃ b ∈ Z, dist e b = dist e (k t) := by
    intro t ht
    have hφt : φ t < φ σ' := ha ⟨ht.1.le, ht.2.le⟩ ⟨h1.le, le_rfl⟩ ht.2
    have hφ1 : φ 1 = 0 := dist_self e
    have hφt0 : 0 < φ t := hφpos t ⟨by linarith [ht.1], by linarith [ht.2]⟩
      (ne_of_lt (by linarith [ht.2]))
    obtain ⟨tb, htb, hφb⟩ := intermediate_value_Ioo' (show σ' ≤ 1 by linarith)
      hφc.continuousOn (show φ t ∈ Ioo (φ 1) (φ σ') from ⟨by rw [hφ1]; exact hφt0, hφt⟩)
    refine ⟨k tb, ⟨⟨tb, htb, rfl⟩, ?_, ?_⟩, hφb⟩
    · rw [show dist e (k tb) = φ tb from rfl, hφb]
      exact ha ⟨le_rfl, h1.le⟩ ⟨ht.1.le, ht.2.le⟩ ht.1
    · rw [show dist e (k tb) = φ tb from rfl, hφb]; exact hφt
  -- (c)
  have hc : ∀ z ∈ Z, z ∈ sphere x r ∧ z ∈ k '' Ioo ξ 1 ∧
      ∀ pz ∈ k '' Ioo σ σ', dist e pz = dist e z → midset pz z = {e, x} := by
    rintro z ⟨⟨tz, htz, rfl⟩, hz1, hz2⟩
    obtain ⟨tp, htp, hφp⟩ := intermediate_value_Ioo h1.le hφc.continuousOn
      (show φ tz ∈ Ioo (φ σ) (φ σ') from ⟨hz1, hz2⟩)
    have htpz : k tp ≠ k tz := fun e' => by
      have := hki ⟨by linarith [htp.1], by linarith [htp.2]⟩ ⟨by linarith [htz.1], htz.2.le⟩ e'
      linarith [htp.2, htz.1]
    have heM : ∀ p', dist e p' = dist e (k tz) → e ∈ midset p' (k tz) := fun p' h => h
    -- `z` lies on the sphere
    have hzs : dist x (k tz) = r := by
      by_contra hzr
      -- the midset of `(k tp, z)`
      have hs0 : sgnf (k tp) (k tz) (k tp) * sgnf (k tp) (k tz) (k tz) < 0 :=
        mul_neg_of_neg_of_pos (sgnf_left_neg htpz) (sgnf_right_pos htpz)
      obtain ⟨ρ', hρ', hρ'0⟩ := exists_zero_Ioo (continuous_sgnf _ _) hkc
        (show tp < tz by linarith [htp.2, htz.1]) hs0
      have hρ'01 : ρ' ∈ Ioo (0 : ℝ) 1 := ⟨by linarith [hρ'.1, htp.1], by linarith [hρ'.2, htz.2]⟩
      have hey : e ≠ k ρ' := fun e' => by
        have := hki ⟨zero_le_one, le_rfl⟩ (Ioo_subset_Icc_self hρ'01) e'; linarith [hρ'01.2]
      have hM : midset (k tp) (k tz) = {e, k ρ'} := by
        have hsub : ({e, k ρ'} : Set T) ⊆ midset (k tp) (k tz) := by
          rintro w (rfl | rfl)
          exacts [heM _ (show φ tp = φ tz from hφp), sgnf_eq_zero_iff.1 hρ'0]
        exact ((toFinite _).eq_of_subset_of_encard_le hsub
          (by rw [hDMP _ _ htpz, encard_pair hey])).symm
      have hfu : ∀ u ∈ vertices T \ {e}, sgnf (k tp) (k tz) u ≠ 0 := fun u hu h0 => by
        have : u ∈ midset (k tp) (k tz) := sgnf_eq_zero_iff.1 h0
        rw [hM] at this
        rcases this with h | h
        · exact hu.2 h
        · rw [mem_singleton_iff] at h; exact hγ.interior ρ' hρ'01 (h ▸ hu.1)
      have hev := sign_persist hT.vertices_finite.sdiff hfu
      have hcont : Continuous fun t : ℝ => (k t, k tz) := hkc.prodMk continuous_const
      obtain ⟨η, hη, hηb⟩ := Metric.eventually_nhds_iff.1 ((hcont.tendsto tp).eventually hev)
      set η' := min (η / 2) (min ((tp - σ) / 2) ((σ' - tp) / 2))
      have hη' : 0 < η' := lt_min (by linarith) (lt_min (by linarith [htp.1]) (by linarith [htp.2]))
      have e1 : η' ≤ η / 2 := min_le_left _ _
      have e2 : η' ≤ (tp - σ) / 2 := (min_le_right _ _).trans (min_le_left _ _)
      have e3 : η' ≤ (σ' - tp) / 2 := (min_le_right _ _).trans (min_le_right _ _)
      have hn₀ : ((vertices T \ {e}) ∩ {u | u ∈ oddVertices T ∧ sgnf (k tp) (k tz) u < 0}).Finite :=
        hT.vertices_finite.sdiff.inter_of_left _
      -- the two nearby sites
      have hsite : ∀ t', |t' - tp| < η → t' ∈ Ioo σ σ' → t' ≠ tp →
          IsStrictPair (k t') (k tz) ∧ (oddCount (k t') (k tz) =
            {u | u ∈ oddVertices T ∧ u ≠ e ∧ sgnf (k tp) (k tz) u < 0}.ncard +
              if t' < tp then 1 else 0) := by
        intro t' ht' ht'I hne'
        have hsg := hηb (show dist t' tp < η by rw [Real.dist_eq]; exact ht')
        have hef : sgnf (k t') (k tz) e = φ t' - φ tp := by
          change dist e (k t') - dist e (k tz) = φ t' - φ tp
          rw [hφp]
        have hI' : t' ∈ Icc σ σ' := Ioo_subset_Icc_self ht'I
        have hIp : tp ∈ Icc σ σ' := Ioo_subset_Icc_self htp
        have hne0 : sgnf (k t') (k tz) e ≠ 0 := by
          rw [hef]; intro h0
          exact hne' (ha.injOn hI' hIp (by linarith))
        have hk't : k t' ≠ k tz := fun e' => by
          have := hki (hI01 _ hI') ⟨by linarith [htz.1], htz.2.le⟩ e'
          linarith [ht'I.2, htz.1]
        refine ⟨⟨hk't, fun u hu h0 => ?_⟩, ?_⟩
        · by_cases hue : u = e
          · rw [hue] at h0; exact hne0 h0
          · have := hsg u ⟨hu, hue⟩; simp only at this; rw [h0, zero_mul] at this
            exact lt_irrefl _ this
        · unfold oddCount
          have hset : ∀ u, u ∈ oddVertices T → u ≠ e →
              (sgnf (k t') (k tz) u < 0 ↔ sgnf (k tp) (k tz) u < 0) := by
            intro u hu hue
            have := hsg u ⟨hu.1, hue⟩
            simp only at this
            constructor
            · intro h; by_contra h'; push Not at h'; nlinarith
            · intro h; by_contra h'; push Not at h'; nlinarith
          by_cases hlt : t' < tp
          · rw [ite_eq_left hlt]
            have heneg : sgnf (k t') (k tz) e < 0 := by
              rw [hef]; have := ha hI' hIp hlt; linarith
            have : {u | u ∈ oddVertices T ∧ sgnf (k t') (k tz) u < 0} =
                insert e {u | u ∈ oddVertices T ∧ u ≠ e ∧ sgnf (k tp) (k tz) u < 0} := by
              ext u; simp only [mem_ofPred_eq, mem_insert_iff]
              constructor
              · rintro ⟨hu, hu'⟩
                by_cases hue : u = e
                · exact Or.inl hue
                · exact Or.inr ⟨hu, hue, (hset u hu hue).1 hu'⟩
              · rintro (rfl | ⟨hu, hue, hu'⟩)
                · exact ⟨he.mem_oddVertices, heneg⟩
                · exact ⟨hu, (hset u hu hue).2 hu'⟩
            rw [this, ncard_insert_of_notMem
              (s := {u | u ∈ oddVertices T ∧ u ≠ e ∧ sgnf (k tp) (k tz) u < 0})
              (fun h => h.2.1 rfl)
              (hT.vertices_finite.subset
                (t := {u | u ∈ oddVertices T ∧ u ≠ e ∧ sgnf (k tp) (k tz) u < 0})
                fun _ hu => hu.1.1)]
          · rw [ite_eq_right hlt, add_zero]
            have hgt : tp < t' := lt_of_le_of_ne (not_lt.1 hlt) (Ne.symm hne')
            have hepos : 0 < sgnf (k t') (k tz) e := by
              rw [hef]; have := ha hIp hI' hgt; linarith
            congr 1; ext u; simp only [mem_ofPred_eq]
            constructor
            · rintro ⟨hu, hu'⟩
              have hue : u ≠ e := fun h => by rw [h] at hu'; linarith
              exact ⟨hu, hue, (hset u hu hue).1 hu'⟩
            · rintro ⟨hu, hue, hu'⟩; exact ⟨hu, (hset u hu hue).2 hu'⟩
      have hspharc : IsSphericalArc (k '' Icc σ σ') x r :=
        ⟨(hk.isArcBetween_Icc h0.le h1 (by linarith)).isArc, hr, hI⟩
      have hev' : ∀ t' ∈ Ioo σ σ', IsStrictPair (k t') (k tz) → Even (oddCount (k t') (k tz)) :=
        fun t' ht' hstr => lemma_6_3 hT hDMP hspharc (hk.isArcBetween_Icc h0.le h1 (by linarith))
          ⟨t', Ioo_subset_Icc_self ht', rfl⟩
          (fun e' => by have := hki (hI01 _ (Ioo_subset_Icc_self ht')) (hI01 σ ⟨le_rfl, h1.le⟩) e'
                        linarith [ht'.1])
          (fun e' => by have := hki (hI01 _ (Ioo_subset_Icc_self ht')) (hI01 σ' ⟨h1.le, le_rfl⟩) e'
                        linarith [ht'.2]) hzr hstr
      obtain ⟨hsm, hcm⟩ := hsite (tp - η') (by rw [abs_lt]; constructor <;> linarith)
        ⟨by linarith, by linarith⟩ (by linarith)
      obtain ⟨hsp, hcp⟩ := hsite (tp + η') (by rw [abs_lt]; constructor <;> linarith)
        ⟨by linarith, by linarith⟩ (by linarith)
      have Em := hev' (tp - η') ⟨by linarith, by linarith⟩ hsm
      have Ep := hev' (tp + η') ⟨by linarith, by linarith⟩ hsp
      rw [hcm, ite_eq_left (by linarith)] at Em
      rw [hcp, ite_eq_right (by linarith), add_zero] at Ep
      exact (Nat.not_even_iff_odd.2 (Even.add_one Ep)) Em
    have hM' : ∀ pz ∈ k '' Ioo σ σ', dist e pz = dist e (k tz) → midset pz (k tz) = {e, x} := by
      rintro _ ⟨t, ht, rfl⟩ hpe
      have hne : k t ≠ k tz := fun e' => by
        have := hki ⟨by linarith [ht.1], by linarith [ht.2]⟩ ⟨by linarith [htz.1], htz.2.le⟩ e'
        linarith [ht.2, htz.1]
      have hex : e ≠ x := fun e' => by
        have := hki ⟨zero_le_one, le_rfl⟩ ⟨by linarith, h3.le⟩ e'; linarith
      have hsub : ({e, x} : Set T) ⊆ midset (k t) (k tz) := by
        rintro w (rfl | rfl)
        · exact hpe
        · change dist x (k t) = dist x (k tz)
          rw [hzs, hsphI t (Ioo_subset_Icc_self ht)]
      exact ((toFinite _).eq_of_subset_of_encard_le hsub
        (by rw [hDMP _ _ hne, encard_pair hex])).symm
    refine ⟨by rw [mem_sphere, dist_comm]; exact hzs, ?_, hM'⟩
    -- `z` lies beyond `x`
    have htpz' : tp < tz := by linarith [htp.2, htz.1]
    obtain ⟨ρ', hρ', hρ'0⟩ := exists_zero_Ioo (continuous_sgnf (k tp) (k tz)) hkc htpz'
      (mul_neg_of_neg_of_pos (sgnf_left_neg htpz) (sgnf_right_pos htpz))
    have hmem : k ρ' ∈ midset (k tp) (k tz) := sgnf_eq_zero_iff.1 hρ'0
    rw [hM' _ ⟨tp, htp, rfl⟩ (show φ tp = φ tz from hφp)] at hmem
    have hρ'01 : ρ' ∈ Icc (0 : ℝ) 1 := ⟨by linarith [hρ'.1, htp.1], by linarith [hρ'.2, htz.2]⟩
    rcases hmem with h | h
    · have := hki hρ'01 ⟨zero_le_one, le_rfl⟩ h; linarith [hρ'.2, htz.2]
    · rw [mem_singleton_iff] at h
      have := hki hρ'01 ⟨by linarith, h3.le⟩ h
      exact ⟨tz, ⟨by linarith [hρ'.2], htz.2⟩, rfl⟩
  refine ⟨ha, ⟨hZo, ?_⟩, fun z hz => ⟨(hc z hz).1, (hc z hz).2.1⟩, fun z hz => (hc z hz).2.2⟩
  rintro _ ⟨t, ht, rfl⟩
  exact hmatch t ht

omit [MetricSpace T] [CompactSpace T] [ConnectedSpace T] [LocallyConnectedSpace T]
  [Nontrivial T] hT in
theorem image_symm_Icc (γ : ℝ → T) (a b : ℝ) :
    (fun t => γ (1 - t)) '' Icc a b = γ '' Icc (1 - b) (1 - a) := by
  ext z; constructor
  · rintro ⟨t, ht, rfl⟩; exact ⟨1 - t, ⟨by linarith [ht.2], by linarith [ht.1]⟩, rfl⟩
  · rintro ⟨t, ht, rfl⟩
    exact ⟨1 - t, ⟨by linarith [ht.2], by linarith [ht.1]⟩, by simp only [sub_sub_cancel]⟩

omit hT [CompactSpace T] [ConnectedSpace T] [LocallyConnectedSpace T] [Nontrivial T] in
theorem IsEdgeParam.symm {γ : ℝ → T} (hγ : IsEdgeParam γ) : IsEdgeParam fun t => γ (1 - t) :=
  ⟨hγ.arc.symm, by simp only [sub_zero]; exact hγ.end1, by simp only [sub_self]; exact hγ.end0,
    fun t ht => hγ.interior _ ⟨by linarith [ht.2], by linarith [ht.1]⟩⟩

/-- Case 1 of Lemma 7.4: the center lies between a branch point end and the arc. -/
theorem ownedge_case1 (hDMP : HasDMP T) {γ : ℝ → T} (hγ : IsEdgeParam γ)
    (hw : IsBranchPoint (γ 0)) {ξ α β : ℝ} (h0 : 0 < ξ) (h1 : ξ < α) (h2 : α < β) (h3 : β < 1)
    {r : ℝ} (hr : 0 < r) (hI : γ '' Icc α β ⊆ sphere (γ ξ) r) : False := by
  have hD2 : MidsetsAtMostTwo T := fun p q hpq => (hDMP p q hpq).le
  have hxV : γ ξ ∉ vertices T := hγ.interior ξ ⟨h0, by linarith⟩
  have hne : γ α ≠ γ β :=
    fun e => h2.ne (hγ.arc.2 ⟨by linarith, by linarith⟩ ⟨by linarith, h3.le⟩ e)
  set K := connectedComponentIn (sphere (γ ξ) r) (γ α)
  have hIK : γ '' Icc α β ⊆ K :=
    hγ.arc.isPreconnected_image.subset_connectedComponentIn ⟨α, ⟨le_rfl, h2.le⟩, rfl⟩ hI
  obtain ⟨-, -, hpairs⟩ := lemma_7_2 hT hDMP hxV hr ⟨γ α, hI ⟨α, ⟨le_rfl, h2.le⟩, rfl⟩, rfl⟩
    ⟨γ α, hIK ⟨α, ⟨le_rfl, h2.le⟩, rfl⟩, γ β, hIK ⟨β, ⟨h2.le, le_rfl⟩, rfl⟩, hne⟩
  obtain ⟨-, -, y, hM, hyA, hxcr, -⟩ :=
    hpairs _ (hIK ⟨α, ⟨le_rfl, h2.le⟩, rfl⟩) _ (hIK ⟨β, ⟨h2.le, le_rfl⟩, rfl⟩) hne
  obtain ⟨⟨ρ, hρ, rfl⟩, hy1, hy2⟩ := hyA _ (hγ.arc.isArcBetween_Icc (by linarith) h2 h3.le)
  have hρ' : ρ ∈ Ioo α β := ⟨lt_of_le_of_ne hρ.1 fun e => hy1 (by rw [e]),
    lt_of_le_of_ne hρ.2 fun e => hy2 (by rw [e])⟩
  set f := sgnf (γ α) (γ β)
  have hfc : Continuous (f ∘ γ) := (continuous_sgnf _ _).comp hγ.arc.1
  have hzeros : ∀ t ∈ Icc (0 : ℝ) 1, f (γ t) = 0 → t = ρ ∨ t = ξ := by
    intro t ht h0
    have : γ t ∈ midset (γ α) (γ β) := sgnf_eq_zero_iff.1 h0
    rw [hM] at this
    rcases this with h | h
    · right; exact hγ.arc.2 ht ⟨by linarith, by linarith⟩ h
    · left; exact hγ.arc.2 ht ⟨by linarith [hρ'.1], by linarith [hρ'.2]⟩ h
  have hfα : f (γ α) < 0 := sgnf_left_neg hne
  have hneg : ∀ t ∈ Ioc ξ α, f (γ t) < 0 := by
    intro t ht
    have hprod : 0 < f (γ t) * f (γ α) := const_sign isPreconnected_Ioc hfc.continuousOn
      (fun t' ht' h0 => by
        rcases hzeros t' ⟨by linarith [ht'.1], by linarith [ht'.2]⟩ h0 with h | h
        · linarith [ht'.2, hρ'.1]
        · linarith [ht'.1]) t ht α ⟨h1, le_rfl⟩
    by_contra hc; push Not at hc
    linarith [mul_nonpos_of_nonneg_of_nonpos hc hfα.le]
  obtain ⟨ε, hε, hside⟩ := hxcr.along hT hγ.arc ⟨h0, by linarith⟩ rfl
  set δ := min (ε / 2) (min (ξ / 2) ((α - ξ) / 2))
  have hδ : 0 < δ := lt_min (by linarith) (lt_min (by linarith) (by linarith))
  have hδ1 : δ ≤ ε / 2 := min_le_left _ _
  have hδ2 : δ ≤ ξ / 2 := (min_le_right _ _).trans (min_le_left _ _)
  have hδ3 : δ ≤ (α - ξ) / 2 := (min_le_right _ _).trans (min_le_right _ _)
  have hn := hneg (ξ + δ) ⟨by linarith, by linarith⟩
  have hp : 0 < f (γ (ξ - δ)) := by
    have := hside (ξ - δ) ⟨by linarith, by linarith⟩ (ξ + δ) ⟨by linarith, by linarith⟩
    by_contra hc; push Not at hc
    linarith [mul_nonneg_of_nonpos_of_nonpos hc hn.le]
  have hfw : 0 < f (γ 0) := by
    have hprod : 0 < f (γ 0) * f (γ (ξ - δ)) := const_sign isPreconnected_Ico hfc.continuousOn
      (fun t' ht' h0 => by
        rcases hzeros t' ⟨ht'.1, by linarith [ht'.2]⟩ h0 with h | h
        · linarith [ht'.2, hρ'.1]
        · linarith [ht'.2]) 0 ⟨le_rfl, h0⟩ (ξ - δ) ⟨by linarith, by linarith⟩
    by_contra hc; push Not at hc
    linarith [mul_nonpos_of_nonpos_of_nonneg hc hp.le]
  have hmono := lemma_4_3 hT.noSCC hD2 hw hγ.arc rfl
  have := hmono ⟨by linarith, by linarith⟩ ⟨by linarith, h3.le⟩ h2.le
  have hfw' : f (γ 0) = dist (γ 0) (γ α) - dist (γ 0) (γ β) := rfl
  simp only at this
  linarith

/-- Case 2 of Lemma 7.4: the arc lies between a branch point end and the center. -/
theorem ownedge_case2 (hDMP : HasDMP T) {γ : ℝ → T} (hγ : IsEdgeParam γ)
    (hw : IsBranchPoint (γ 0)) {ξ α β : ℝ} (h0 : 0 < α) (h1 : α < β) (h2 : β < ξ) (h3 : ξ < 1)
    {r : ℝ} (hr : 0 < r) (hI : γ '' Icc α β ⊆ sphere (γ ξ) r) : False := by
  by_cases hb : IsBranchPoint (γ 1)
  · refine ownedge_case1 hT hDMP hγ.symm (by simpa using hb) (ξ := 1 - ξ) (α := 1 - β)
      (β := 1 - α) (by linarith) (by linarith) (by linarith) (by linarith) hr ?_
    rw [image_symm_Icc]; simpa only [sub_sub_cancel, image_subset_iff] using hI
  · have he : IsTip (γ 1) := (hγ.end1).resolve_right hb
    obtain ⟨-, ⟨-, hmatch⟩, ⟨hZ, -⟩⟩ := lemma_7_3 hT hDMP (hγ.isEdge hT) hγ.arc.1 hγ.arc.2 rfl he
      h0 h1 h2 h3 hr hI
    obtain ⟨z₀, hz₀Z, -⟩ := hmatch (γ ((α + β) / 2)) ⟨(α + β) / 2, ⟨by linarith, by linarith⟩, rfl⟩
    have hZo := (lemma_7_3 hT hDMP (hγ.isEdge hT) hγ.arc.1 hγ.arc.2 rfl he h0 h1 h2 h3 hr hI).2.1.1
    obtain ⟨-, t₀, ht₀, rfl⟩ := hZ hz₀Z
    obtain ⟨η, hη, hball⟩ := Metric.isOpen_iff.1 (hZo.preimage hγ.arc.1) t₀ hz₀Z
    set η' := min (η / 2) (min ((t₀ - ξ) / 2) ((1 - t₀) / 2))
    have hη' : 0 < η' := lt_min (by linarith) (lt_min (by linarith [ht₀.1]) (by linarith [ht₀.2]))
    have e1 : η' ≤ η / 2 := min_le_left _ _
    have e2 : η' ≤ (t₀ - ξ) / 2 := (min_le_right _ _).trans (min_le_left _ _)
    have e3 : η' ≤ (1 - t₀) / 2 := (min_le_right _ _).trans (min_le_right _ _)
    refine ownedge_case1 hT hDMP hγ hw (ξ := ξ) (α := t₀ - η') (β := t₀ + η') (by linarith)
      (by linarith) (by linarith) (by linarith) hr ?_
    rintro _ ⟨t, ht, rfl⟩
    have hmem := hball (show t ∈ ball t₀ η by
      rw [mem_ball, Real.dist_eq, abs_lt]; constructor <;> linarith [ht.1, ht.2])
    exact (hZ hmem).1

/-- **Lemma 7.4 (no center in the arc's own edge).** Let `T` be branched. If a spherical arc `I`
with center `x` lies in an open edge `W`, then `x ∉ W`. -/
theorem lemma_7_4 (hDMP : HasDMP T) (hbr : ∃ v : T, IsBranchPoint v) {I : Set T} {x : T}
    {r : ℝ} (hI : IsSphericalArc I x r) {W : Set T} (hW : IsOpenEdge W) (hIW : I ⊆ W) :
    x ∉ W := by
  intro hxW
  have hxV : x ∉ vertices T := hW.notMem_vertices hxW
  obtain ⟨γ, ξ, hξ, hγ, rfl, hWeq, hcl⟩ := exists_edgeParam hT hxV
  rw [hW.eq_cc hxW, ← hWeq] at hIW
  obtain ⟨e₁, e₂, hIe⟩ := hI.1.exists_isArcBetween
  obtain ⟨α, β, hα, hαβ, hβ, hIeq⟩ := exists_Icc_of_subset_edge hT hγ.arc hIe.isCompact.isClosed
    hIe.isConnected.isPreconnected (hIW.trans (image_mono Ioo_subset_Icc_self)) hIe.left_mem
    hIe.right_mem hIe.ne
  have hin : ∀ t ∈ Icc α β, t ∈ Ioo (0 : ℝ) 1 := fun t ht => by
    obtain ⟨t', ht', he⟩ := hIW (show γ t ∈ I by rw [hIeq]; exact ⟨t, ht, rfl⟩)
    have := hγ.arc.2 (Ioo_subset_Icc_self ht') ⟨hα.trans ht.1, ht.2.trans hβ⟩ he
    rw [← this]; exact ht'
  have hα0 := (hin α ⟨le_rfl, hαβ.le⟩).1
  have hβ1 := (hin β ⟨hαβ.le, le_rfl⟩).2
  have hsph : γ '' Icc α β ⊆ sphere (γ ξ) r := hIeq ▸ hI.2.2
  have hξ' : ξ ∉ Icc α β := fun h => by
    have := hsph ⟨ξ, h, rfl⟩; rw [mem_sphere, dist_self] at this; linarith [hI.2.1]
  obtain ⟨v, hv⟩ := hbr
  obtain ⟨a, b, -, hseg, -, ha⟩ := edge_has_branch_end hT ⟨v, hv⟩ (hγ.isEdge hT)
  have ha' : a ∈ ({γ 0, γ 1} : Set T) := by
    rw [← hγ.inter_vertices]; exact ⟨hseg ▸ left_mem_seg a b, Or.inr ha⟩
  have hsph' : (fun t => γ (1 - t)) '' Icc (1 - β) (1 - α) ⊆
      sphere ((fun t => γ (1 - t)) (1 - ξ)) r := by
    rw [image_symm_Icc]; simpa only [sub_sub_cancel, image_subset_iff] using hsph
  rcases ha' with h | h
  · rw [h] at ha
    by_cases hlt : ξ < α
    · exact ownedge_case1 hT hDMP hγ ha hξ.1 hlt hαβ hβ1 hI.2.1 hsph
    · have : β < ξ := by
        by_contra h'; push Not at h'; exact hξ' ⟨not_lt.1 hlt, h'⟩
      exact ownedge_case2 hT hDMP hγ ha hα0 hαβ this hξ.2 hI.2.1 hsph
  · rw [mem_singleton_iff] at h
    rw [h] at ha
    have ha'' : IsBranchPoint ((fun t => γ (1 - t)) 0) := by simpa only [sub_zero] using ha
    by_cases hlt : β < ξ
    · exact ownedge_case1 hT hDMP hγ.symm ha'' (by linarith [hξ.2]) (by linarith) (by linarith)
        (by linarith) hI.2.1 hsph'
    · have : ξ < α := by
        by_contra h'; push Not at h'; exact hξ' ⟨h', not_lt.1 hlt⟩
      exact ownedge_case2 hT hDMP hγ.symm ha'' (by linarith) (by linarith) (by linarith)
        (by linarith [hξ.1]) hI.2.1 hsph'

end TopologyByExample.DoubleMidset

end
end _Consolidated_001

-- Source: DoubleMidset/Tips.lean
section _Consolidated_002

/-!
# Distances to the tips (Section 8)

* `lemma_8_1` (no flip at a tip), via `noflip_core`;
* `prop_8_2_a`: the distance from a tip is injective (strictly monotone) on every edge;
* `prop_8_2_b`: ties seen by a tip through a branch point are seen by the branch point.

## Provenance

Adapted from Lucas Alves de Almeida, *The Double Midset Conjecture for Metric Continua*
(preprint, Zenodo doi:10.5281/zenodo.24447758, Palomar `PALOMAR-2026-11-22-000025` v1),
repository https://github.com/LucasAlves8Sp/Double-midset-conjecture-for-metric-continua,
commit `b675cf4ad3986e7ae48e7bebefa9d78e93b98d39`,
file `lean/DoubleMidset/Tips.lean`, released under the Apache License 2.0.
Changes: ported from Lean `v4.35.0-rc2` and Mathlib `v4.35.0-rc2` to this repository's pinned Lean
and Mathlib; namespace `DoubleMidset` moved to `TopologyByExample.DoubleMidset`; `push_neg`
updated to `push Not`; deprecated Mathlib names updated; goal-changing `show` replaced by
`change`; unused section variables omitted via `omit ... in`; explicit set/type annotations added
for Lean 4.37 elaboration; long lines wrapped to 100 columns; no statement of the paper changed.

Per the upstream `AI_DISCLOSURE.md`, the upstream Lean code was written by Claude Opus 5.5 at the
request of Lucas Alves de Almeida (the mathematical proof and paper were developed with extensive
assistance from Claude Opus 5.5, ChatGPT Astra 6.2, and ChatGPT Sol 6.1). This port was made by
Antigravity (Google's AI model) working under the direction of David R. MacIver, following Lucas
Wiman's (`lucaswiman`) identification of the formalization; the upstream author has not reviewed
this port.
-/

@[expose] public section

open Set Topology Function Metric Filter

namespace TopologyByExample.DoubleMidset

universe u

variable {T : Type u} [MetricSpace T] [CompactSpace T] [ConnectedSpace T]
  [LocallyConnectedSpace T] [Nontrivial T] (hT : TreeHyp T)
include hT

/-- An open set of edge points on a sphere contains a spherical arc. -/
theorem exists_sphericalArc_in {O : Set T} (hO : IsOpen O) {z : T} (hz : z ∈ O)
    (hzV : z ∉ vertices T) {c : T} {r : ℝ} (hr : 0 < r) (hOs : O ⊆ sphere c r) :
    ∃ I, IsSphericalArc I c r ∧ I ⊆ O := by
  obtain ⟨γ, hγ, -, α, β, h1, h2, h3, -, hsub⟩ := exists_param_interval hT hO hz hzV
  obtain ⟨I, -, -, hI, -, hIsub, -⟩ := exists_sphericalArc_of_param hγ.arc h1 h2 h3 hr
    (fun s hs => by
      have := hOs (hsub ⟨s, hs, rfl⟩); rw [mem_sphere, dist_comm] at this; exact this)
  exact ⟨I, hI, hIsub.trans hsub⟩

/-- Two spheres containing open neighbourhoods of a common edge point have the same center. -/
theorem center_eq_of_nhds (hD2 : MidsetsAtMostTwo T) {O₁ O₂ : Set T} (h₁ : IsOpen O₁)
    (h₂ : IsOpen O₂) {z : T} (hz₁ : z ∈ O₁) (hz₂ : z ∈ O₂) (hzV : z ∉ vertices T)
    {c₁ c₂ : T} {r₁ r₂ : ℝ} (hr₁ : 0 < r₁) (hs₁ : O₁ ⊆ sphere c₁ r₁) (hs₂ : O₂ ⊆ sphere c₂ r₂) :
    c₂ = c₁ := by
  obtain ⟨I, hI, hIO⟩ := exists_sphericalArc_in hT (h₁.inter h₂) ⟨hz₁, hz₂⟩ hzV hr₁
    (inter_subset_left.trans hs₁)
  exact (lemma_6_2 hT hD2 hI).2.1.1 c₂ r₂ (hIO.trans (inter_subset_right.trans hs₂))

theorem IsOpenEdge.mem_of_mem_closure {W : Set T} (hW : IsOpenEdge W) {z : T}
    (hz : z ∈ closure W) (hzV : z ∉ vertices T) : z ∈ W := by
  obtain ⟨x, hx, rfl⟩ := hW
  obtain ⟨γ, s, hs, hγ, -, hWeq, hcl⟩ := exists_edgeParam hT hx
  rw [← hcl] at hz
  obtain ⟨t, ht, he⟩ := hγ.mem_Ioo hz hzV
  rw [← hWeq, ← he]; exact ⟨t, ht, rfl⟩

omit [CompactSpace T] [ConnectedSpace T] [LocallyConnectedSpace T] [Nontrivial T] hT in
/-- A local extremum on an open set, read along a continuous parametrization. -/
theorem IsLocalExtrOn.param {f : T → ℝ} {W : Set T} (hW : IsOpen W) {γ : ℝ → T}
    (hγ : Continuous γ) {t : ℝ} (ht : γ t ∈ W) (hf : IsLocalExtrOn f W (γ t)) :
    IsLocalExtr (f ∘ γ) t :=
  IsExtrFilter.comp_of_tendsto hf (tendsto_nhdsWithin_iff.2
    ⟨hγ.continuousAt.tendsto, hγ.continuousAt.preimage_mem_nhds (hW.mem_nhds ht)⟩)

/-- The core of Lemma 8.1, in parametric form along the edge of `a`: an odd segment ending at a
tie produces a forbidden center. -/
theorem noflip_core (hDMP : HasDMP T) (hbr : ∃ v : T, IsBranchPoint v) {e : T} (he : IsTip e)
    {γ : ℝ → T} (hγ : IsEdgeParam γ) {ta t₁ : ℝ} (h0 : 0 < ta) (h01 : ta < t₁) (h1 : t₁ < 1)
    {b : T} (hb : b ∉ vertices T) {σ0 : ℝ} (htie : dist e (γ ta) = dist e b)
    (ht₁ : 0 < σ0 * sgnf (γ t₁) b e)
    (hfroz : ∀ s ∈ γ '' Icc ta t₁, (∀ u ∈ vertices T, u ≠ e → sgnf s b u ≠ 0) ∧
      (0 < σ0 * sgnf s b e → IsStrictPair s b ∧ Odd (oddCount s b)) ∧
      seg s b ⊆ γ '' Icc 0 1 ∪ closure (connectedComponentIn (vertices T)ᶜ b) ∧ s ≠ b) :
    False := by
  have hD2 : MidsetsAtMostTwo T := fun p q hpq => (hDMP p q hpq).le
  have heV : e ∈ vertices T := Or.inl he
  have hI01 : ∀ t ∈ Icc ta t₁, t ∈ Ioo (0 : ℝ) 1 := fun t ht =>
    ⟨by linarith [ht.1], by linarith [ht.2]⟩
  have hFc : Continuous fun t => sgnf (γ t) b e :=
    continuous_sgnf_param hγ.arc.1 continuous_const continuous_const
  -- the last tie `τ₀`
  set Ties := {t | t ∈ Icc ta t₁ ∧ dist e (γ t) = dist e b}
  have hTc : IsCompact Ties := isCompact_Icc.inter_right
    (isClosed_eq (continuous_const.dist hγ.arc.1) continuous_const)
  have hτ : sSup Ties ∈ Ties := hTc.sSup_mem ⟨ta, ⟨le_rfl, h01.le⟩, htie⟩
  have hle : ∀ t ∈ Ties, t ≤ sSup Ties := fun t ht => le_csSup ⟨t₁, fun t ht => ht.1.2⟩ ht
  set τ₀ := sSup Ties
  have hF₁ : sgnf (γ t₁) b e ≠ 0 := fun h => by rw [h, mul_zero] at ht₁; exact lt_irrefl _ ht₁
  have hτt₁ : τ₀ < t₁ := lt_of_le_of_ne hτ.1.2 fun e' => hF₁ (by
    change dist e (γ t₁) - dist e b = 0; rw [← e', hτ.2, sub_self])
  -- the odd segment `L = (τ₀, t₁]`
  have hgood : ∀ t ∈ Ioc τ₀ t₁, 0 < σ0 * sgnf (γ t) b e := by
    have hnz : ∀ t ∈ Ioc τ₀ t₁, (fun t => σ0 * sgnf (γ t) b e) t ≠ 0 := by
      intro t ht h0
      have hF0 : sgnf (γ t) b e = 0 := by
        rcases mul_eq_zero.1 h0 with h | h
        · rw [h, zero_mul] at ht₁; exact absurd ht₁ (lt_irrefl _)
        · exact h
      have hT' : t ∈ Ties := ⟨⟨by linarith [ht.1, hτ.1.1], ht.2⟩, by
        have : dist e (γ t) - dist e b = 0 := hF0; linarith⟩
      linarith [hle t hT', ht.1]
    intro t ht
    have := const_sign isPreconnected_Ioc (continuous_const.mul hFc).continuousOn hnz t ht t₁
      ⟨hτt₁, le_rfl⟩
    exact pos_of_mul_pos_left this ht₁.le
  have hLI : ∀ t ∈ Ioc τ₀ t₁, t ∈ Icc ta t₁ := fun t ht => ⟨by linarith [ht.1, hτ.1.1], ht.2⟩
  have hstrodd : ∀ t ∈ Ioc τ₀ t₁, IsStrictPair (γ t) b ∧ Odd (oddCount (γ t) b) := fun t ht =>
    (hfroz (γ t) ⟨t, hLI t ht, rfl⟩).2.1 (hgood t ht)
  -- one center along `L`
  obtain ⟨c, ⟨r₁, hr₁, U₁, V₁, hU₁, hV₁, hU₁m, hV₁m, ⟨W₁, hW₁, hU₁W⟩, ⟨W₂, hW₂, hV₁W⟩, hsph₁, -⟩,
      hcV, -⟩ := cor_6_7 hT hDMP (hstrodd t₁ ⟨hτt₁, le_rfl⟩).1
    (hγ.interior t₁ (hI01 t₁ ⟨h01.le, le_rfl⟩)) hb (hstrodd t₁ ⟨hτt₁, le_rfl⟩).2
  have hinv : ∀ t ∈ Ioc τ₀ t₁, dist c (γ t) = dist c b := by
    intro t ht
    obtain ⟨c', ⟨r', -, U', V', -, hV', hU'm, hV'm, -, -, hsph', -⟩, -, -⟩ :=
      cor_6_7 hT hDMP (hstrodd t ht).1 (hγ.interior t (hI01 t (hLI t ht))) hb (hstrodd t ht).2
    have hcc : c' = c := center_eq_of_nhds hT hD2 hV₁.1 hV'.1 hV₁m hV'm hb hr₁
      (subset_union_right.trans hsph₁) (subset_union_right.trans hsph')
    have e1 := hsph' (Or.inl hU'm)
    have e2 := hsph' (Or.inr hV'm)
    rw [mem_sphere, dist_comm, hcc] at e1 e2
    rw [e1, e2]
  -- passage to the boundary
  have hτ0c : dist c (γ τ₀) = dist c b := by
    have hcl : Icc τ₀ t₁ ⊆ {t | dist c (γ t) = dist c b} := by
      rw [← closure_Ioc hτt₁.ne]
      exact closure_minimal (fun t ht => hinv t ht)
        (isClosed_eq (continuous_const.dist hγ.arc.1) continuous_const)
    exact hcl ⟨le_rfl, hτt₁.le⟩
  -- the boundary midset
  obtain ⟨hfu, -, hloc, ha₀b⟩ := hfroz (γ τ₀) ⟨τ₀, hτ.1, rfl⟩
  have heM : e ∈ midset (γ τ₀) b := hτ.2
  obtain ⟨m, hm, hmim, hm0, hm1⟩ := (seg_isArcBetween ha₀b).exists_param
  obtain ⟨ρ, hρ, hρ0⟩ := exists_zero_Ioo (continuous_sgnf (γ τ₀) b) hm.1 zero_lt_one
    (by rw [hm0, hm1]; exact mul_neg_of_neg_of_pos (sgnf_left_neg ha₀b) (sgnf_right_pos ha₀b))
  have hy₀seg : m ρ ∈ seg (γ τ₀) b := hmim ▸ ⟨ρ, Ioo_subset_Icc_self hρ, rfl⟩
  have hy₀a : m ρ ≠ γ τ₀ := fun e' => by
    have := hm.2 (Ioo_subset_Icc_self hρ) ⟨le_rfl, zero_le_one⟩ (e'.trans hm0.symm)
    linarith [hρ.1]
  have hy₀b : m ρ ≠ b := fun e' => by
    have := hm.2 (Ioo_subset_Icc_self hρ) ⟨zero_le_one, le_rfl⟩ (e'.trans hm1.symm)
    linarith [hρ.2]
  have hy₀e : m ρ ≠ e := fun e' => by
    have h2o := two_le_order_of_mem_arc hT.noSCC (seg_isArcBetween ha₀b) hy₀seg hy₀a hy₀b
    have h1o : order e = 1 := he
    rw [e', h1o] at h2o; exact absurd h2o (by decide)
  have hy₀V : m ρ ∉ vertices T := fun hV => hfu _ hV hy₀e hρ0
  have hM : midset (γ τ₀) b = {e, m ρ} := by
    have hsub : ({e, m ρ} : Set T) ⊆ midset (γ τ₀) b := by
      rintro w (rfl | rfl)
      exacts [heM, sgnf_eq_zero_iff.1 hρ0]
    exact ((toFinite _).eq_of_subset_of_encard_le hsub
      (by rw [hDMP _ _ ha₀b, encard_pair (Ne.symm hy₀e)])).symm
  have hcM : c ∈ midset (γ τ₀) b := hτ0c
  rw [hM] at hcM
  have hcy : c = m ρ := by
    rcases hcM with h | h
    · exact absurd (h ▸ heV) hcV
    · exact h
  rcases hloc hy₀seg with hya | hyb
  · obtain ⟨t, ht, he'⟩ := hγ.mem_Ioo hya hy₀V
    have hW₁eq : W₁ = γ '' Ioo 0 1 :=
      (hW₁.eq_cc (hU₁W hU₁m)).trans (hγ.image_Ioo_eq hT (hI01 t₁ ⟨h01.le, le_rfl⟩)).symm
    obtain ⟨I, hI, hIU⟩ := exists_sphericalArc_in hT hU₁.1 hU₁m
      (hγ.interior t₁ (hI01 t₁ ⟨h01.le, le_rfl⟩)) hr₁ (subset_union_left.trans hsph₁)
    exact lemma_7_4 hT hDMP hbr hI hW₁ (hIU.trans hU₁W)
      (by rw [hW₁eq, hcy, ← he']; exact ⟨t, ht, rfl⟩)
  · have hyW : m ρ ∈ connectedComponentIn (vertices T)ᶜ b :=
      IsOpenEdge.mem_of_mem_closure hT ⟨b, hb, rfl⟩ hyb hy₀V
    have hW₂eq : W₂ = connectedComponentIn (vertices T)ᶜ b := hW₂.eq_cc (hV₁W hV₁m)
    obtain ⟨I, hI, hIV⟩ := exists_sphericalArc_in hT hV₁.1 hV₁m hb hr₁
      (subset_union_right.trans hsph₁)
    exact lemma_7_4 hT hDMP hbr hI hW₂ (hIV.trans hV₁W) (by rw [hW₂eq, hcy]; exact hyW)

omit [CompactSpace T] [ConnectedSpace T] [LocallyConnectedSpace T] [Nontrivial T] hT in
/-- Frozen vertex signs determine strictness and the count `N`. -/
theorem count_of_frozen {e s a b : T} (he : e ∈ oddVertices T) (hfin : (vertices T).Finite)
    (hfroz : ∀ u ∈ vertices T \ {e}, 0 < sgnf s b u * sgnf a b u) (hsb : s ≠ b)
    (he0 : sgnf s b e ≠ 0) :
    IsStrictPair s b ∧ oddCount s b =
      {u | u ∈ oddVertices T ∧ u ≠ e ∧ sgnf a b u < 0}.ncard + if sgnf s b e < 0 then 1 else 0 := by
  have hset : ∀ u, u ∈ oddVertices T → u ≠ e → (sgnf s b u < 0 ↔ sgnf a b u < 0) := by
    intro u hu hue
    have := hfroz u ⟨hu.1, hue⟩
    constructor
    · intro h; by_contra h'; push Not at h'; nlinarith
    · intro h; by_contra h'; push Not at h'; nlinarith
  refine ⟨⟨hsb, fun u hu h0 => ?_⟩, ?_⟩
  · by_cases hue : u = e
    · rw [hue] at h0; exact he0 h0
    · have := hfroz u ⟨hu, hue⟩; rw [h0, zero_mul] at this; exact lt_irrefl _ this
  · unfold oddCount
    by_cases hlt : sgnf s b e < 0
    · rw [ite_eq_left hlt]
      have : {u | u ∈ oddVertices T ∧ sgnf s b u < 0} =
          insert e {u | u ∈ oddVertices T ∧ u ≠ e ∧ sgnf a b u < 0} := by
        ext u; simp only [mem_ofPred_eq, mem_insert_iff]
        constructor
        · rintro ⟨hu, hu'⟩
          by_cases hue : u = e
          · exact Or.inl hue
          · exact Or.inr ⟨hu, hue, (hset u hu hue).1 hu'⟩
        · rintro (rfl | ⟨hu, hue, hu'⟩)
          · exact ⟨he, hlt⟩
          · exact ⟨hu, (hset u hu hue).2 hu'⟩
      rw [this, ncard_insert_of_notMem
        (s := {u | u ∈ oddVertices T ∧ u ≠ e ∧ sgnf a b u < 0}) (fun h => h.2.1 rfl)
        (hfin.subset (t := {u | u ∈ oddVertices T ∧ u ≠ e ∧ sgnf a b u < 0})
          fun _ hu => hu.1.1)]
    · rw [ite_eq_right hlt, add_zero]
      congr 1; ext u; simp only [mem_ofPred_eq]
      constructor
      · rintro ⟨hu, hu'⟩
        have hue : u ≠ e := fun h => by rw [h] at hu'; exact hlt hu'
        exact ⟨hu, hue, (hset u hu hue).1 hu'⟩
      · rintro ⟨hu, hue, hu'⟩; exact ⟨hu, (hset u hu hue).2 hu'⟩

/-- **Lemma 8.1 (no flip at a tip).** Let `T` be branched, `e` a tip, and `a, b` distinct edge
points lying either in one open edge or in two open edges with a common end `v`. If
`h_e(a) = h_e(b)` and `f_{a,b}(u) ≠ 0` for every vertex `u ≠ e`, then `a` is a local extremum of
`h_e` on its open edge. -/
theorem lemma_8_1 (hDMP : HasDMP T) (hbr : ∃ v : T, IsBranchPoint v) {e : T} (he : IsTip e)
    {a b : T} (hab : a ≠ b) (ha : a ∉ vertices T) (hb : b ∉ vertices T)
    (hpos : (∃ W, IsOpenEdge W ∧ a ∈ W ∧ b ∈ W) ∨
      ∃ v ∈ vertices T, v ∈ closure (connectedComponentIn (vertices T)ᶜ a) ∧
        v ∈ closure (connectedComponentIn (vertices T)ᶜ b))
    (htie : dist e a = dist e b) (hsign : ∀ u ∈ vertices T, u ≠ e → sgnf a b u ≠ 0) :
    IsLocalExtrOn (dist e) (connectedComponentIn (vertices T)ᶜ a) a := by
  by_contra hne
  have hF : (vertices T \ {e}).Finite := hT.vertices_finite.sdiff
  have hev := sign_persist hF (fun u hu => hsign u hu.1 hu.2)
  have hcont : Continuous fun s : T => (s, b) := continuous_id.prodMk continuous_const
  obtain ⟨ε, hε, hεb⟩ := Metric.eventually_nhds_iff.1 ((hcont.tendsto a).eventually hev)
  have hd : 0 < dist a b := dist_pos.2 hab
  have hm : 0 < min ε (dist a b / 2) := lt_min hε (by linarith)
  obtain ⟨γ, hγ, hWa, α₁, β₁, hα₁, hαβ₁, hβ₁, ⟨ta, hta, hγta⟩, hsub⟩ :=
    exists_param_interval hT isOpen_ball (mem_ball_self hm) ha
  have hnear : ∀ t ∈ Ioo α₁ β₁, dist (γ t) a < ε ∧ dist (γ t) a < dist a b / 2 := fun t ht => by
    have := hsub ⟨t, ht, rfl⟩; rw [mem_ball] at this
    exact ⟨this.trans_le (min_le_left _ _), this.trans_le (min_le_right _ _)⟩
  have hsb : ∀ t ∈ Ioo α₁ β₁, γ t ≠ b := fun t ht e' => by
    have := (hnear t ht).2; rw [e', dist_comm] at this; linarith
  set N₀ := {u | u ∈ oddVertices T ∧ u ≠ e ∧ sgnf a b u < 0}.ncard
  set σ0 : ℝ := if Even N₀ then -1 else 1 with hσ0
  have hodd : ∀ t ∈ Ioo α₁ β₁, 0 < σ0 * sgnf (γ t) b e →
      IsStrictPair (γ t) b ∧ Odd (oddCount (γ t) b) := by
    intro t ht hpos'
    have he0 : sgnf (γ t) b e ≠ 0 := fun h => by
      rw [h, mul_zero] at hpos'; exact lt_irrefl _ hpos'
    obtain ⟨hstr, hcount⟩ := count_of_frozen he.mem_oddVertices hT.vertices_finite
      (hεb (hnear t ht).1) (hsb t ht) he0
    refine ⟨hstr, ?_⟩
    rw [hcount]
    by_cases hev' : Even N₀
    · have : σ0 = -1 := ite_eq_left hev'
      rw [this] at hpos'
      rw [ite_eq_left (by linarith)]; exact hev'.add_one
    · have : σ0 = 1 := ite_eq_right hev'
      rw [this] at hpos'
      rw [ite_eq_right (by linarith), add_zero]; exact Nat.not_even_iff_odd.1 hev'
  have hfu : ∀ t ∈ Ioo α₁ β₁, ∀ u ∈ vertices T, u ≠ e → sgnf (γ t) b u ≠ 0 :=
    fun t ht u hu hue h0 => by
      have := hεb (hnear t ht).1 u ⟨hu, hue⟩
      simp only at this; rw [h0, zero_mul] at this; exact lt_irrefl _ this
  have hloc : ∀ t ∈ Ioo α₁ β₁, seg (γ t) b ⊆
      γ '' Icc 0 1 ∪ closure (connectedComponentIn (vertices T)ᶜ b) := by
    intro t ht
    have hγt : γ t ∈ γ '' Icc 0 1 := ⟨t, ⟨by linarith [ht.1], by linarith [ht.2]⟩, rfl⟩
    rcases hpos with ⟨W, hW, haW, hbW⟩ | ⟨v, -, hva, hvb⟩
    · have hWeq : W = γ '' Ioo 0 1 := by rw [hW.eq_cc haW, hWa]
      have hbγ : b ∈ γ '' Ioo 0 1 := hWeq ▸ hbW
      exact (seg_subset hT.noSCC hγ.arc.isPreconnected_image hγt
        (image_mono Ioo_subset_Icc_self hbγ)).trans subset_union_left
    · have hvγ : v ∈ γ '' Icc 0 1 := by
        rw [← hWa] at hva
        exact closure_minimal (image_mono Ioo_subset_Icc_self) hγ.arc.isCompact_image.isClosed hva
      have hu : IsPreconnected (γ '' Icc 0 1 ∪ closure (connectedComponentIn (vertices T)ᶜ b)) :=
        hγ.arc.isPreconnected_image.union v hvγ hvb isPreconnected_connectedComponentIn.closure
      exact seg_subset hT.noSCC hu (Or.inl hγt)
        (Or.inr (subset_closure (mem_connectedComponentIn hb)))
  have hsgn : ∀ t, sgnf (γ t) b e = dist e (γ t) - dist e (γ ta) := fun t => by
    change dist e (γ t) - dist e b = dist e (γ t) - dist e (γ ta); rw [hγta, htie]
  -- a site with the odd sign
  obtain ⟨t₁, ht₁, ht₁pos⟩ : ∃ t₁ ∈ Ioo α₁ β₁, 0 < σ0 * (dist e (γ t₁) - dist e (γ ta)) := by
    by_contra hall
    push Not at hall
    apply hne
    have hO : γ '' Ioo α₁ β₁ ∈ 𝓝 a :=
      (hγ.isOpen_image_Ioo hT hα₁ hβ₁).mem_nhds ⟨ta, hta, hγta⟩
    by_cases hev' : Even N₀
    · have hσ : σ0 = -1 := ite_eq_left hev'
      have hmin : IsLocalMin (dist e) a := Filter.mem_of_superset hO (by
        rintro _ ⟨t, ht, rfl⟩
        have := hall t ht; rw [hσ] at this
        change dist e a ≤ dist e (γ t); rw [← hγta]; linarith)
      exact (hmin.isLocalMinOn _).isExtrFilter
    · have hσ : σ0 = 1 := ite_eq_right hev'
      have hmax : IsLocalMax (dist e) a := Filter.mem_of_superset hO (by
        rintro _ ⟨t, ht, rfl⟩
        have := hall t ht; rw [hσ] at this
        change dist e (γ t) ≤ dist e a; rw [← hγta]; linarith)
      exact (hmax.isLocalMaxOn _).isExtrFilter
  have hta' : ta ≠ t₁ := fun h => by
    rw [h, sub_self, mul_zero] at ht₁pos; exact lt_irrefl _ ht₁pos
  have hfroz : ∀ s ∈ γ '' Icc (min ta t₁) (max ta t₁),
      (∀ u ∈ vertices T, u ≠ e → sgnf s b u ≠ 0) ∧
      (0 < σ0 * sgnf s b e → IsStrictPair s b ∧ Odd (oddCount s b)) ∧
      seg s b ⊆ γ '' Icc 0 1 ∪ closure (connectedComponentIn (vertices T)ᶜ b) ∧ s ≠ b := by
    rintro _ ⟨t, ht, rfl⟩
    have htI : t ∈ Ioo α₁ β₁ := ⟨lt_of_lt_of_le (lt_min hta.1 ht₁.1) ht.1,
      lt_of_le_of_lt ht.2 (max_lt hta.2 ht₁.2)⟩
    exact ⟨hfu t htI, hodd t htI, hloc t htI, hsb t htI⟩
  rcases lt_or_gt_of_ne hta' with hlt | hgt
  · rw [min_eq_left hlt.le, max_eq_right hlt.le] at hfroz
    exact noflip_core hT hDMP hbr he hγ (by linarith [hta.1]) hlt (by linarith [ht₁.2]) hb
      (by rw [hγta]; exact htie) (by rw [hsgn]; exact ht₁pos) hfroz
  · rw [min_eq_right hgt.le, max_eq_left hgt.le] at hfroz
    refine noflip_core hT hDMP hbr he hγ.symm (ta := 1 - ta) (t₁ := 1 - t₁)
      (by linarith [hta.2]) (by linarith) (by linarith [ht₁.1]) hb
      (by simp only [sub_sub_cancel]; rw [hγta]; exact htie)
      (by simp only [sub_sub_cancel]; rw [hsgn]; exact ht₁pos) ?_
    simp only [image_symm_Icc, sub_sub_cancel, sub_zero, sub_self]
    exact hfroz

omit [CompactSpace T] [ConnectedSpace T] [LocallyConnectedSpace T] [Nontrivial T] hT in
theorem strictMonoOn_Icc_of_Ioo {f : ℝ → ℝ} (hf : Continuous f) {a b : ℝ}
    (h : StrictMonoOn f (Ioo a b)) : StrictMonoOn f (Icc a b) := by
  intro x hx y hy hxy
  set m₁ := (2 * x + y) / 3
  set m₂ := (x + 2 * y) / 3
  have hm₁ : m₁ ∈ Ioo a b :=
    ⟨by simp only [m₁]; linarith [hx.1], by simp only [m₁]; linarith [hy.2]⟩
  have hm₂ : m₂ ∈ Ioo a b :=
    ⟨by simp only [m₂]; linarith [hx.1], by simp only [m₂]; linarith [hy.2]⟩
  have hm₁₂ : m₁ < m₂ := by simp only [m₁, m₂]; linarith
  have hxm : f x ≤ f m₁ := by
    have hsub : Icc x m₁ ⊆ {s | f s ≤ f m₁} := by
      rw [← closure_Ioo (show x ≠ m₁ by simp only [m₁]; intro h; linarith)]
      exact closure_minimal (fun s hs => (h ⟨by linarith [hx.1, hs.1], by linarith [hs.2, hm₁.2]⟩
        hm₁ hs.2).le) (isClosed_le hf continuous_const)
    exact hsub ⟨le_rfl, by simp only [m₁]; linarith⟩
  have hmy : f m₂ ≤ f y := by
    have hsub : Icc m₂ y ⊆ {s | f m₂ ≤ f s} := by
      rw [← closure_Ioo (show m₂ ≠ y by simp only [m₂]; intro h; linarith)]
      exact closure_minimal (fun s hs =>
        (h hm₂ ⟨by linarith [hs.1, hm₂.1], by linarith [hy.2, hs.2]⟩
        hs.1).le) (isClosed_le continuous_const hf)
    exact hsub ⟨by simp only [m₂]; linarith, le_rfl⟩
  linarith [h hm₁ hm₂ hm₁₂]

omit [CompactSpace T] [ConnectedSpace T] [LocallyConnectedSpace T] [Nontrivial T] hT in
theorem strictAntiOn_Icc_of_Ioo {f : ℝ → ℝ} (hf : Continuous f) {a b : ℝ}
    (h : StrictAntiOn f (Ioo a b)) : StrictAntiOn f (Icc a b) := by
  have h' : StrictMonoOn (fun x => -f x) (Ioo a b) := fun x hx y hy hxy => by
    have := h hx hy hxy; simp only; linarith
  intro x hx y hy hxy
  have key : -f x < -f y := strictMonoOn_Icc_of_Ioo (f := fun x => -f x) hf.neg h' hx hy hxy
  linarith

/-- **Proposition 8.2 (a).** Let `e` be a tip of the branched tree `T`. Then `h_e` is injective
(equivalently, strictly monotone) on every edge. -/
theorem prop_8_2_a (hDMP : HasDMP T) (hbr : ∃ v : T, IsBranchPoint v) {e : T} (he : IsTip e)
    {ℓ : Set T} (hℓ : IsEdge ℓ) : InjOn (dist e) ℓ := by
  obtain ⟨γ, hγ, rfl⟩ := exists_param_of_isEdge hT hℓ
  set φ := fun t => dist e (γ t)
  have hφc : Continuous φ := continuous_const.dist hγ.arc.1
  have hinj : InjOn φ (Ioo 0 1) := by
    intro t₁ ht₁ t₂ ht₂ heq
    by_contra hne
    wlog hlt : t₁ < t₂ generalizing t₁ t₂
    · exact this ht₂ ht₁ heq.symm (Ne.symm hne) (lt_of_le_of_ne (not_lt.1 hlt) (Ne.symm hne))
    obtain ⟨t, ht, hφt⟩ : ∃ t ∈ Ioo t₁ t₂, φ t ≠ φ t₁ := by
      by_contra hall
      push Not at hall
      obtain ⟨I, r, hI⟩ := mem_centers_of_const hγ.arc ht₁.1.le hlt ht₂.2.le
        (fun y hy y' hy' => (hall y hy).trans (hall y' hy').symm)
      exact lemma_7_1 hT hDMP he hI
    obtain ⟨lv, hlv, hlvS⟩ := exists_mem_Ioo_notMem (lemma_2_8_i φ) (min_lt_max.2 hφt.symm)
    have hlv' : lv ∈ uIcc (φ t₁) (φ t) := by
      rw [← Icc_min_max]; exact Ioo_subset_Icc_self hlv
    have hne₁ : lv ≠ φ t₁ := fun h => by
      rw [h] at hlv; rcases le_total (φ t₁) (φ t) with h' | h'
      · rw [min_eq_left h'] at hlv; exact lt_irrefl _ hlv.1
      · rw [max_eq_left h'] at hlv; exact lt_irrefl _ hlv.2
    have hne₂ : lv ≠ φ t := fun h => by
      rw [h] at hlv; rcases le_total (φ t₁) (φ t) with h' | h'
      · rw [max_eq_right h'] at hlv; exact lt_irrefl _ hlv.2
      · rw [min_eq_right h'] at hlv; exact lt_irrefl _ hlv.1
    obtain ⟨a, ha, hφa⟩ := intermediate_value_uIcc hφc.continuousOn hlv'
    obtain ⟨b, hb, hφb⟩ := intermediate_value_uIcc (a := t) (b := t₂) hφc.continuousOn
      (show lv ∈ uIcc (φ t) (φ t₂) by rw [← heq, uIcc_comm]; exact hlv')
    rw [uIcc_of_le ht.1.le] at ha
    rw [uIcc_of_le ht.2.le] at hb
    have ha' : a ∈ Ioo t₁ t := ⟨lt_of_le_of_ne ha.1 fun h => hne₁ (by rw [← hφa, ← h]),
      lt_of_le_of_ne ha.2 fun h => hne₂ (by rw [← hφa, h])⟩
    have hb' : b ∈ Ioo t t₂ := ⟨lt_of_le_of_ne hb.1 fun h => hne₂ (by rw [← hφb, ← h]),
      lt_of_le_of_ne hb.2 fun h => hne₁ (by rw [← hφb, h, heq])⟩
    have ha01 : a ∈ Ioo (0 : ℝ) 1 := ⟨by linarith [ha'.1, ht₁.1], by linarith [ha'.2, ht.2, ht₂.2]⟩
    have hb01 : b ∈ Ioo (0 : ℝ) 1 := ⟨by linarith [hb'.1, ht.1, ht₁.1], by linarith [hb'.2, ht₂.2]⟩
    have hγab : γ a ≠ γ b := fun h => by
      have := hγ.arc.2 (Ioo_subset_Icc_self ha01) (Ioo_subset_Icc_self hb01) h
      linarith [ha'.2, hb'.1]
    -- the midset of `(γ a, γ b)` is `{e, y}` with `y` an edge point
    have hsign : ∀ u ∈ vertices T, u ≠ e → sgnf (γ a) (γ b) u ≠ 0 := by
      intro u hu hue h0
      obtain ⟨ρ, hρ, hρ0⟩ := exists_zero_Ioo (continuous_sgnf (γ a) (γ b)) hγ.arc.1
        (show a < b by linarith [ha'.2, hb'.1])
        (mul_neg_of_neg_of_pos (sgnf_left_neg hγab) (sgnf_right_pos hγab))
      have hρ01 : ρ ∈ Ioo (0 : ℝ) 1 := ⟨by linarith [hρ.1, ha01.1], by linarith [hρ.2, hb01.2]⟩
      have heρ : e ≠ γ ρ := fun h => hγ.interior ρ hρ01 (h ▸ Or.inl he)
      have hM : midset (γ a) (γ b) = {e, γ ρ} := by
        have hsub : ({e, γ ρ} : Set T) ⊆ midset (γ a) (γ b) := by
          rintro w (rfl | rfl)
          · change dist w (γ a) = dist w (γ b); exact hφa.trans hφb.symm
          · exact sgnf_eq_zero_iff.1 hρ0
        exact ((toFinite _).eq_of_subset_of_encard_le hsub
          (by rw [hDMP _ _ hγab, encard_pair heρ])).symm
      have huM : u ∈ midset (γ a) (γ b) := sgnf_eq_zero_iff.1 h0
      rw [hM] at huM
      rcases huM with h | h
      · exact hue h
      · rw [mem_singleton_iff] at h; exact hγ.interior ρ hρ01 (h ▸ hu)
    have hext := lemma_8_1 hT hDMP hbr he hγab (hγ.interior a ha01) (hγ.interior b hb01)
      (Or.inl ⟨γ '' Ioo 0 1, ⟨γ a, hγ.interior a ha01, hγ.image_Ioo_eq hT ha01⟩,
        ⟨a, ha01, rfl⟩, ⟨b, hb01, rfl⟩⟩) (hφa.trans hφb.symm) hsign
    have hloc := IsLocalExtrOn.param (isOpen_openEdge hT _) hγ.arc.1
      (mem_connectedComponentIn (hγ.interior a ha01)) hext
    exact hlvS ⟨a, hloc, hφa⟩
  have hext : StrictMonoOn φ (Icc 0 1) ∨ StrictAntiOn φ (Icc 0 1) := by
    rcases hφc.continuousOn.strictMonoOn_of_injOn_Ioo zero_lt_one hinj with h | h
    · exact Or.inl (strictMonoOn_Icc_of_Ioo hφc h)
    · exact Or.inr (strictAntiOn_Icc_of_Ioo hφc h)
  rintro _ ⟨s, hs, rfl⟩ _ ⟨s', hs', rfl⟩ h
  rcases hext with hm | hm
  · exact congrArg γ (hm.injOn hs hs' h)
  · exact congrArg γ (hm.injOn hs hs' h)

omit [Nontrivial T] in
/-- The arc from an interior point of an edge to an end contains no other vertex. -/
theorem vertex_on_seg_to_end {δ : ℝ → T} (hδ : IsEdgeParam δ) {s : ℝ} (hs : s ∈ Ioo (0 : ℝ) 1)
    {v : T} (hv : v ∈ δ '' Icc 0 1) (hvV : v ∈ vertices T) {w : T} (hw : w ∈ seg (δ s) v)
    (hwV : w ∈ vertices T) : w = v := by
  have hv' : v ∈ ({δ 0, δ 1} : Set T) := by rw [← hδ.inter_vertices]; exact ⟨hv, hvV⟩
  rcases hv' with rfl | hv'
  · rw [hδ.arc.seg_image hT (Ioo_subset_Icc_self hs) ⟨le_rfl, zero_le_one⟩,
      uIcc_of_ge hs.1.le] at hw
    obtain ⟨u, hu, rfl⟩ := hw
    rcases eq_or_lt_of_le hu.1 with h | h
    · rw [← h]
    · exact absurd hwV (hδ.interior u ⟨h, by linarith [hu.2, hs.2]⟩)
  · rw [mem_singleton_iff] at hv'; subst hv'
    rw [hδ.arc.seg_image hT (Ioo_subset_Icc_self hs) ⟨zero_le_one, le_rfl⟩,
      uIcc_of_le hs.2.le] at hw
    obtain ⟨u, hu, rfl⟩ := hw
    rcases eq_or_lt_of_le hu.2 with h | h
    · rw [h]
    · exact absurd hwV (hδ.interior u ⟨by linarith [hu.1, hs.1], h⟩)

/-- **Proposition 8.2 (b).** If `v` is a branch point and `a, b` lie in two distinct open edges
at `v` with `h_e(a) = h_e(b)` for a tip `e`, then `h_v(a) = h_v(b)`. -/
theorem prop_8_2_b (hDMP : HasDMP T) (hbr : ∃ v : T, IsBranchPoint v) {e : T} (he : IsTip e)
    {v : T} (hv : IsBranchPoint v) {a b : T} (ha : a ∉ vertices T) (hb : b ∉ vertices T)
    (hab : connectedComponentIn (vertices T)ᶜ a ≠ connectedComponentIn (vertices T)ᶜ b)
    (hva : v ∈ closure (connectedComponentIn (vertices T)ᶜ a))
    (hvb : v ∈ closure (connectedComponentIn (vertices T)ᶜ b))
    (htie : dist e a = dist e b) : dist v a = dist v b := by
  by_contra hne
  have hvV : v ∈ vertices T := Or.inr hv
  have hab' : a ≠ b := fun h => hab (h ▸ rfl)
  obtain ⟨γ, sa, hsa, hγ, hγa, -, hcla⟩ := exists_edgeParam hT ha
  obtain ⟨κ, sb, hsb, hκ, hκb, -, hclb⟩ := exists_edgeParam hT hb
  have hva' : v ∈ γ '' Icc 0 1 := by rw [hcla]; exact hva
  have hvb' : v ∈ κ '' Icc 0 1 := by rw [hclb]; exact hvb
  obtain ⟨m, hm, hmim, hm0, hm1⟩ := (seg_isArcBetween hab').exists_param
  obtain ⟨ρ, hρ, hρ0⟩ := exists_zero_Ioo (continuous_sgnf a b) hm.1 zero_lt_one
    (by rw [hm0, hm1]; exact mul_neg_of_neg_of_pos (sgnf_left_neg hab') (sgnf_right_pos hab'))
  have hyseg : m ρ ∈ seg a b := hmim ▸ ⟨ρ, Ioo_subset_Icc_self hρ, rfl⟩
  have hya : m ρ ≠ a := fun e' => by
    have := hm.2 (Ioo_subset_Icc_self hρ) ⟨le_rfl, zero_le_one⟩ (e'.trans hm0.symm)
    linarith [hρ.1]
  have hyb : m ρ ≠ b := fun e' => by
    have := hm.2 (Ioo_subset_Icc_self hρ) ⟨zero_le_one, le_rfl⟩ (e'.trans hm1.symm)
    linarith [hρ.2]
  have hye : m ρ ≠ e := fun e' => by
    have h2o := two_le_order_of_mem_arc hT.noSCC (seg_isArcBetween hab') hyseg hya hyb
    have h1o : order e = 1 := he
    rw [e', h1o] at h2o; exact absurd h2o (by decide)
  have hyv : m ρ ≠ v := fun e' => hne (by
    have := sgnf_eq_zero_iff.1 hρ0; rw [e'] at this; exact this)
  have hsegsub : seg a b ⊆ seg a v ∪ seg b v := by
    have hu : IsPreconnected (seg a v ∪ seg b v) :=
      (isConnected_seg a v).isPreconnected.union v (right_mem_seg hT.noSCC a v)
        (right_mem_seg hT.noSCC b v) (isConnected_seg b v).isPreconnected
    exact seg_subset hT.noSCC hu (Or.inl (left_mem_seg a v)) (Or.inr (left_mem_seg b v))
  have hyV : m ρ ∉ vertices T := by
    intro hyV
    rcases hsegsub hyseg with h | h
    · rw [← hγa] at h; exact hyv (vertex_on_seg_to_end hT hγ hsa hva' hvV h hyV)
    · rw [← hκb] at h; exact hyv (vertex_on_seg_to_end hT hκ hsb hvb' hvV h hyV)
  have hM : midset a b = {e, m ρ} := by
    have hsub : ({e, m ρ} : Set T) ⊆ midset a b := by
      rintro w (rfl | rfl)
      exacts [htie, sgnf_eq_zero_iff.1 hρ0]
    exact ((toFinite _).eq_of_subset_of_encard_le hsub
      (by rw [hDMP _ _ hab', encard_pair (Ne.symm hye)])).symm
  have hsign : ∀ u ∈ vertices T, u ≠ e → sgnf a b u ≠ 0 := by
    intro u hu hue h0
    have huM : u ∈ midset a b := sgnf_eq_zero_iff.1 h0
    rw [hM] at huM
    rcases huM with h | h
    · exact hue h
    · rw [mem_singleton_iff] at h; exact hyV (h ▸ hu)
  have hext := lemma_8_1 hT hDMP hbr he hab' ha hb (Or.inr ⟨v, hvV, hva, hvb⟩) htie hsign
  -- but `h_e` is strictly monotone on the edge of `a`
  have hinj := prop_8_2_a hT hDMP hbr he (hγ.isEdge hT)
  have hφinj : InjOn (fun t => dist e (γ t)) (Icc 0 1) := fun s hs s' hs' h =>
    hγ.arc.2 hs hs' (hinj ⟨s, hs, rfl⟩ ⟨s', hs', rfl⟩ h)
  have hmono := (continuous_const.dist hγ.arc.1).continuousOn.strictMonoOn_of_injOn_Icc'
    zero_le_one hφinj
  rw [← hγa] at hext
  have hloc := IsLocalExtrOn.param (isOpen_openEdge hT _) hγ.arc.1
    (mem_connectedComponentIn (hγ.interior sa hsa)) hext
  exact not_isLocalExtr_of_strictMono hsa hmono hloc

end TopologyByExample.DoubleMidset

end
end _Consolidated_002

-- Source: DoubleMidset/Count.lean
section _Consolidated_003

/-!
# Counting tips (Section 9)

* `lemma_9_2`: at a branch point no pair of edges is used by two distinct tips;
* `prop_9_3`: a branched finite tree with the DMP is a simple triod.

## Provenance

Adapted from Lucas Alves de Almeida, *The Double Midset Conjecture for Metric Continua*
(preprint, Zenodo doi:10.5281/zenodo.24447758, Palomar `PALOMAR-2026-11-22-000025` v1),
repository https://github.com/LucasAlves8Sp/Double-midset-conjecture-for-metric-continua,
commit `b675cf4ad3986e7ae48e7bebefa9d78e93b98d39`,
file `lean/DoubleMidset/Count.lean`, released under the Apache License 2.0.
Changes: ported from Lean `v4.35.0-rc2` and Mathlib `v4.35.0-rc2` to this repository's pinned Lean
and Mathlib; namespace `DoubleMidset` moved to `TopologyByExample.DoubleMidset`; `push_neg`
updated to `push Not`; deprecated Mathlib names updated; goal-changing `show` replaced by
`change`; long lines wrapped to 100 columns; no statement of the paper changed.

Per the upstream `AI_DISCLOSURE.md`, the upstream Lean code was written by Claude Opus 5.5 at the
request of Lucas Alves de Almeida (the mathematical proof and paper were developed with extensive
assistance from Claude Opus 5.5, ChatGPT Astra 6.2, and ChatGPT Sol 6.1). This port was made by
Antigravity (Google's AI model) working under the direction of David R. MacIver, following Lucas
Wiman's (`lucaswiman`) identification of the formalization; the upstream author has not reviewed
this port.
-/

@[expose] public section

open Set Topology Function Metric Filter

namespace TopologyByExample.DoubleMidset

universe u

variable {T : Type u} [MetricSpace T] [CompactSpace T] [ConnectedSpace T]
  [LocallyConnectedSpace T] [Nontrivial T] (hT : TreeHyp T)
include hT

/-- An edge through a vertex `v` has an edge parametrization starting at `v`. -/
theorem edge_param_from {ℓ : Set T} (hℓ : IsEdge ℓ) {v : T} (hv : v ∈ ℓ)
    (hvV : v ∈ vertices T) : ∃ κ : ℝ → T, IsEdgeParam κ ∧ κ '' Icc 0 1 = ℓ ∧ κ 0 = v := by
  obtain ⟨γ, hγ, rfl⟩ := exists_param_of_isEdge hT hℓ
  have hv' : v ∈ ({γ 0, γ 1} : Set T) := by rw [← hγ.inter_vertices]; exact ⟨hv, hvV⟩
  rcases hv' with rfl | hv'
  · exact ⟨γ, hγ, rfl, rfl⟩
  · rw [mem_singleton_iff] at hv'; subst hv'
    refine ⟨_, hγ.symm, ?_, by simp only [sub_zero]⟩
    rw [image_symm_Icc]; simp only [sub_self, sub_zero]

/-- Along an edge, the distance from a tip is strictly monotone. -/
theorem tip_strictMono (hDMP : HasDMP T) (hbr : ∃ v : T, IsBranchPoint v) {e : T}
    (he : IsTip e) {κ : ℝ → T} (hκ : IsEdgeParam κ) :
    StrictMonoOn (fun t => dist e (κ t)) (Icc 0 1) ∨
      StrictAntiOn (fun t => dist e (κ t)) (Icc 0 1) := by
  have hinj := prop_8_2_a hT hDMP hbr he (hκ.isEdge hT)
  refine (continuous_const.dist hκ.arc.1).continuousOn.strictMonoOn_of_injOn_Icc' zero_le_one
    fun s hs s' hs' h => hκ.arc.2 hs hs' (hinj ⟨s, hs, rfl⟩ ⟨s', hs', rfl⟩ h)

/-- **Lemma 9.2 (distinct tips use disjoint pairs).** Let `T` be branched. At a branch point `v`,
no pair of edges is used by two distinct tips. -/
theorem lemma_9_2 (hDMP : HasDMP T) (hbr : ∃ v : T, IsBranchPoint v) {v : T}
    (hv : IsBranchPoint v) {ℓ ℓ' : Set T} (hℓ : IsEdge ℓ) (hℓ' : IsEdge ℓ') (hvℓ : v ∈ ℓ)
    (hvℓ' : v ∈ ℓ') (hne : ℓ ≠ ℓ') {e e' : T} (he : IsTip e) (he' : IsTip e') (hee' : e ≠ e') :
    ¬ (UsesPair e v ℓ ℓ' ∧ UsesPair e' v ℓ ℓ') := by
  rintro ⟨hu, hu'⟩
  have hD2 : MidsetsAtMostTwo T := fun p q hpq => (hDMP p q hpq).le
  have hvV : v ∈ vertices T := Or.inr hv
  obtain ⟨κ, hκ, hκℓ, hκ0⟩ := edge_param_from hT hℓ hvℓ hvV
  obtain ⟨κ', hκ', hκℓ', hκ'0⟩ := edge_param_from hT hℓ' hvℓ' hvV
  set φ := fun t => dist v (κ t)
  set ψ := fun t => dist v (κ' t)
  have hφc : Continuous φ := continuous_const.dist hκ.arc.1
  have hψc : Continuous ψ := continuous_const.dist hκ'.arc.1
  have hφm : MonotoneOn φ (Icc 0 1) := lemma_4_3 hT.noSCC hD2 hv hκ.arc hκ0
  have hψm : MonotoneOn ψ (Icc 0 1) := lemma_4_3 hT.noSCC hD2 hv hκ'.arc hκ'0
  have hφ0 : φ 0 = 0 := by simp only [φ, hκ0, dist_self]
  have hψ0 : ψ 0 = 0 := by simp only [ψ, hκ'0, dist_self]
  have hφ1 : 0 < φ 1 := dist_pos.2 (by rw [← hκ0]; exact hκ.arc.ne)
  have hψ1 : 0 < ψ 1 := dist_pos.2 (by rw [← hκ'0]; exact hκ'.arc.ne)
  -- countably many flat levels
  set C := φ '' {s | IsLocalExtr φ s} ∪ ψ '' {s | IsLocalExtr ψ s}
  have hC : C.Countable := (lemma_2_8_i φ).union (lemma_2_8_i ψ)
  have huniq : ∀ f : ℝ → ℝ, MonotoneOn f (Icc 0 1) → (f '' {s | IsLocalExtr f s} ⊆ C) →
      ∀ ρ ∉ C, ∀ t ∈ Icc (0 : ℝ) 1, ∀ t' ∈ Icc (0 : ℝ) 1, f t = ρ → f t' = ρ → t = t' := by
    intro f hfm hfC ρ hρ t ht t' ht' h1 h2
    by_contra hne'
    wlog hlt : t < t' generalizing t t'
    · exact this t' ht' t ht h2 h1 (Ne.symm hne') (lt_of_le_of_ne (not_lt.1 hlt) (Ne.symm hne'))
    have hflat : ∀ y ∈ Icc t t', f y = ρ := fun y hy => by
      have hyI : y ∈ Icc (0 : ℝ) 1 := ⟨ht.1.trans hy.1, hy.2.trans ht'.2⟩
      exact le_antisymm (h2 ▸ hfm hyI ht' hy.2) (h1 ▸ hfm ht hyI hy.1)
    apply hρ
    refine hfC ⟨(t + t') / 2, ?_, hflat _ ⟨by linarith, by linarith⟩⟩
    left
    filter_upwards [Ioo_mem_nhds (show t < (t + t') / 2 by linarith)
      (show (t + t') / 2 < t' by linarith)] with y hy
    rw [hflat _ ⟨by linarith, by linarith⟩, hflat y ⟨hy.1.le, hy.2.le⟩]
  have huniqφ := huniq φ hφm subset_union_left
  have huniqψ := huniq ψ hψm subset_union_right
  -- radial levels `ρ n → 0` avoiding `C`
  have hR : 0 < min (φ 1) (ψ 1) := lt_min hφ1 hψ1
  have hρn : ∀ n : ℕ, ∃ ρ ∈ Ioo 0 (min (min (φ 1) (ψ 1)) (1 / ((n : ℝ) + 1))), ρ ∉ C :=
    fun n => exists_mem_Ioo_notMem hC (lt_min hR (by positivity))
  choose ρ hρ hρC using hρn
  have hρ1 : ∀ n, ρ n < φ 1 := fun n =>
    (hρ n).2.trans_le ((min_le_left _ _).trans (min_le_left _ _))
  have hρ2 : ∀ n, ρ n < ψ 1 := fun n =>
    (hρ n).2.trans_le ((min_le_left _ _).trans (min_le_right _ _))
  have hlev : ∀ n, ∃ t ∈ Ioo (0 : ℝ) 1, φ t = ρ n := fun n => by
    obtain ⟨t, ht, h⟩ := intermediate_value_Ioo zero_le_one hφc.continuousOn
      (show ρ n ∈ Ioo (φ 0) (φ 1) by rw [hφ0]; exact ⟨(hρ n).1, hρ1 n⟩)
    exact ⟨t, ht, h⟩
  have hlev' : ∀ n, ∃ s ∈ Ioo (0 : ℝ) 1, ψ s = ρ n := fun n => by
    obtain ⟨s, hs, h⟩ := intermediate_value_Ioo zero_le_one hψc.continuousOn
      (show ρ n ∈ Ioo (ψ 0) (ψ 1) by rw [hψ0]; exact ⟨(hρ n).1, hρ2 n⟩)
    exact ⟨s, hs, h⟩
  choose t ht hφt using hlev
  choose s hs hψs using hlev'
  have htend : Tendsto (fun n => κ (t n)) atTop (𝓝 v) := by
    rw [tendsto_iff_dist_tendsto_zero]
    refine squeeze_zero (fun n => dist_nonneg) (fun n => ?_)
      tendsto_one_div_add_atTop_nhds_zero_nat
    rw [dist_comm]; exact (hφt n).le.trans ((hρ n).2.le.trans (min_le_right _ _))
  -- points of the open edges
  have hκV : ∀ t ∈ Ioo (0 : ℝ) 1, κ t ∉ vertices T := fun t ht => hκ.interior t ht
  have hκ'V : ∀ t ∈ Ioo (0 : ℝ) 1, κ' t ∉ vertices T := fun t ht => hκ'.interior t ht
  have hκℓmem : ∀ t ∈ Icc (0 : ℝ) 1, κ t ∈ ℓ := fun t ht => hκℓ ▸ ⟨t, ht, rfl⟩
  have hκ'ℓmem : ∀ t ∈ Icc (0 : ℝ) 1, κ' t ∈ ℓ' := fun t ht => hκℓ' ▸ ⟨t, ht, rfl⟩
  have hclℓ : ∀ t ∈ Ioo (0 : ℝ) 1, ℓ = closure (connectedComponentIn (vertices T)ᶜ (κ t)) :=
    fun t ht => edge_eq_closure_cc hT hℓ (hκℓmem t (Ioo_subset_Icc_self ht)) (hκV t ht)
  have hclℓ' : ∀ t ∈ Ioo (0 : ℝ) 1, ℓ' = closure (connectedComponentIn (vertices T)ᶜ (κ' t)) :=
    fun t ht => edge_eq_closure_cc hT hℓ' (hκ'ℓmem t (Ioo_subset_Icc_self ht)) (hκ'V t ht)
  -- the `e`-matching preserves the radial level
  have hmatch : ∀ e : T, IsTip e → UsesPair e v ℓ ℓ' →
      ∀ᶠ n in atTop, dist e (κ (t n)) = dist e (κ' (s n)) := by
    intro e he hue
    have hm1 := tip_strictMono hT hDMP hbr he hκ
    have hm2 := tip_strictMono hT hDMP hbr he hκ'
    have hne1 : dist e (κ' 1) ≠ dist e v := fun h => by
      rw [← hκ'0] at h
      have := hm2.elim (fun h' => h'.injOn) (fun h' => h'.injOn) ⟨zero_le_one, le_rfl⟩
        ⟨le_rfl, zero_le_one⟩ h
      norm_num at this
    have hD : 0 < |dist e (κ' 1) - dist e v| := abs_pos.2 (sub_ne_zero.2 hne1)
    have hlim : Tendsto (fun n => dist e (κ (t n))) atTop (𝓝 (dist e v)) :=
      tendsto_const_nhds.dist htend
    have hev := (Metric.tendsto_nhds.1 hlim) _ hD
    filter_upwards [hev] with n hn
    rw [Real.dist_eq] at hn
    have htn : t n ∈ Icc (0 : ℝ) 1 := Ioo_subset_Icc_self (ht n)
    have hne2 : dist e (κ (t n)) ≠ dist e v := fun h => by
      rw [← hκ0] at h
      have := hm1.elim (fun h' => h'.injOn) (fun h' => h'.injOn) htn ⟨le_rfl, zero_le_one⟩ h
      linarith [(ht n).1]
    have hav : κ (t n) ≠ v := fun h => hne2 (by rw [h])
    have hu'v : κ' 1 ≠ v := fun h => hne1 (by rw [h])
    have hside := hue _ (hκℓmem _ htn) _ (hκ'ℓmem 1 ⟨zero_le_one, le_rfl⟩) hav hu'v
    -- the value lies strictly between `h_e(v)` and `h_e(u')`
    have hval : dist e (κ (t n)) ∈ Ioo (min (dist e (κ' 0)) (dist e (κ' 1)))
        (max (dist e (κ' 0)) (dist e (κ' 1))) := by
      rw [hκ'0]
      rcases lt_or_gt_of_ne hne1 with h | h
      · have h1 : dist e (κ (t n)) < dist e v := by
          by_contra hc; push Not at hc
          exact (not_lt.2 h.le) (hside.1 (lt_of_le_of_ne hc (Ne.symm hne2)))
        have habs : |dist e (κ' 1) - dist e v| = dist e v - dist e (κ' 1) := by
          rw [abs_sub_comm]; exact abs_of_pos (by linarith)
        rw [habs, abs_lt] at hn
        rw [min_eq_right h.le, max_eq_left h.le]
        exact ⟨by linarith [hn.1], h1⟩
      · have h1 : dist e v < dist e (κ (t n)) := hside.2 h
        have habs : |dist e (κ' 1) - dist e v| = dist e (κ' 1) - dist e v :=
          abs_of_pos (by linarith)
        rw [habs, abs_lt] at hn
        rw [min_eq_left h.le, max_eq_right h.le]
        exact ⟨h1, by linarith [hn.2]⟩
    obtain ⟨σ, hσ, hχσ⟩ : ∃ σ ∈ Ioo (0 : ℝ) 1, dist e (κ' σ) = dist e (κ (t n)) := by
      have hχ : ContinuousOn (fun s => dist e (κ' s)) (uIcc 0 1) :=
        (continuous_const.dist hκ'.arc.1).continuousOn
      obtain ⟨σ, hσ, h⟩ := intermediate_value_uIcc hχ
        (show dist e (κ (t n)) ∈ uIcc (dist e (κ' 0)) (dist e (κ' 1)) by
          rw [← Icc_min_max]; exact Ioo_subset_Icc_self hval)
      rw [uIcc_of_le zero_le_one] at hσ
      have h'' : dist e (κ' σ) = dist e (κ (t n)) := h
      refine ⟨σ, ⟨lt_of_le_of_ne hσ.1 fun h0 => ?_, lt_of_le_of_ne hσ.2 fun h1 => ?_⟩, h⟩
      · rw [← h0] at h''; rw [← h''] at hval
        rcases le_total (dist e (κ' 0)) (dist e (κ' 1)) with h' | h'
        · rw [min_eq_left h'] at hval; exact lt_irrefl _ hval.1
        · rw [max_eq_left h'] at hval; exact lt_irrefl _ hval.2
      · rw [h1] at h''; rw [← h''] at hval
        rcases le_total (dist e (κ' 0)) (dist e (κ' 1)) with h' | h'
        · rw [max_eq_right h'] at hval; exact lt_irrefl _ hval.2
        · rw [min_eq_right h'] at hval; exact lt_irrefl _ hval.1
    -- Proposition 8.2 (b)
    have hcc : connectedComponentIn (vertices T)ᶜ (κ (t n)) ≠
        connectedComponentIn (vertices T)ᶜ (κ' σ) := fun h =>
      hne ((hclℓ _ (ht n)).trans (h ▸ (hclℓ' σ hσ).symm))
    have hvv := prop_8_2_b hT hDMP hbr he hv (hκV _ (ht n)) (hκ'V σ hσ) hcc
      (by rw [← hclℓ _ (ht n)]; exact hvℓ) (by rw [← hclℓ' σ hσ]; exact hvℓ') hχσ.symm
    have hσs : σ = s n := huniqψ (ρ n) (hρC n) σ (Ioo_subset_Icc_self hσ) (s n)
      (Ioo_subset_Icc_self (hs n)) (by change dist v (κ' σ) = ρ n; rw [← hvv]; exact hφt n)
      (hψs n)
    rw [← hσs, hχσ]
  obtain ⟨n, hn1, hn2⟩ := ((hmatch e he hu).and (hmatch e' he' hu')).exists
  have hab : κ (t n) ≠ κ' (s n) := fun h => by
    have := edge_inter_subset hT.noSCC hT.bfin hℓ hℓ' hne
      ⟨hκℓmem _ (Ioo_subset_Icc_self (ht n)), h ▸ hκ'ℓmem _ (Ioo_subset_Icc_self (hs n))⟩
    exact hκV _ (ht n) this
  have hvM : v ∈ midset (κ (t n)) (κ' (s n)) := by
    change dist v (κ (t n)) = dist v (κ' (s n)); exact (hφt n).trans (hψs n).symm
  have hve : v ≠ e := fun h => by
    have h3 : 3 ≤ order v := hv
    have h1 : order e = 1 := he
    rw [h, h1] at h3; exact absurd h3 (by decide)
  have hve' : v ≠ e' := fun h => by
    have h3 : 3 ≤ order v := hv
    have h1 : order e' = 1 := he'
    rw [h, h1] at h3; exact absurd h3 (by decide)
  exact false_of_three hab hD2 (three_le_encard_midset hvM hn1 hn2 hve hve' hee')

omit hT in
theorem choose_bound {m k : ℕ} (hm3 : 3 ≤ m) (hm4 : m ≤ 4) (hk : k ≤ m) :
    m - 2 ≤ k.choose 2 + (m - k).choose 2 := by
  interval_cases m <;> interval_cases k <;> decide

/-- A tip has a direction on every edge at `v`. -/
theorem tip_direction (hDMP : HasDMP T) (hbr : ∃ v : T, IsBranchPoint v) {e : T} (he : IsTip e)
    {v : T} (hvV : v ∈ vertices T) {ℓ : Set T} (hℓ : IsEdge ℓ) (hvℓ : v ∈ ℓ) :
    (∀ a ∈ ℓ, a ≠ v → dist e v < dist e a) ∨ (∀ a ∈ ℓ, a ≠ v → dist e a < dist e v) := by
  obtain ⟨κ, hκ, rfl, hκ0⟩ := edge_param_from hT hℓ hvℓ hvV
  have hpos : ∀ t ∈ Icc (0 : ℝ) 1, κ t ≠ v → 0 < t := fun t ht h =>
    lt_of_le_of_ne ht.1 fun h0 => h (by rw [← h0, hκ0])
  rcases tip_strictMono hT hDMP hbr he hκ with hm | hm
  · left; rintro _ ⟨t, ht, rfl⟩ h
    have : dist e (κ 0) < dist e (κ t) := hm ⟨le_rfl, zero_le_one⟩ ht (hpos t ht h)
    rw [hκ0] at this; exact this
  · right; rintro _ ⟨t, ht, rfl⟩ h
    have : dist e (κ t) < dist e (κ 0) := hm ⟨le_rfl, zero_le_one⟩ ht (hpos t ht h)
    rw [hκ0] at this; exact this

/-- An edge through a vertex `v` is the arc from `v` to its other end. -/
theorem edge_from_vertex {ℓ : Set T} (hℓ : IsEdge ℓ) {v : T} (hv : v ∈ ℓ) (hvV : v ∈ vertices T) :
    ∃ c, c ∈ vertices T ∧ v ≠ c ∧ seg v c = ℓ ∧ ℓ ∩ vertices T = {v, c} := by
  obtain ⟨a, b, hab, hseg, hV⟩ := edge_isArc hT.noSCC hT.bfin hℓ
  have : v ∈ ℓ ∩ vertices T := ⟨hv, hvV⟩
  rw [hV] at this
  rcases this with rfl | h
  · refine ⟨b, ?_, hab, hseg, hV⟩
    have : b ∈ ℓ ∩ vertices T := by rw [hV]; exact Or.inr rfl
    exact this.2
  · rw [mem_singleton_iff] at h; subst h
    refine ⟨a, ?_, hab.symm, by rw [seg_symm hT.noSCC]; exact hseg, by rw [hV, pair_comm]⟩
    have : a ∈ ℓ ∩ vertices T := by rw [hV]; exact Or.inl rfl
    exact this.2

/-- The structure behind **Proposition 9.3**: a branched finite tree with the DMP has exactly one
branch point `v`, of degree three, and exactly three edges, all at `v`. -/
theorem triod_structure (hDMP : HasDMP T) (hbr : ∃ v : T, IsBranchPoint v) :
    ∃ v : T, IsBranchPoint v ∧ branchSet T = {v} ∧ degree v = 3 ∧
      ∃ ℓ₁ ℓ₂ ℓ₃ : Set T, ℓ₁ ≠ ℓ₂ ∧ ℓ₁ ≠ ℓ₃ ∧ ℓ₂ ≠ ℓ₃ ∧
        {ℓ : Set T | IsEdge ℓ} = {ℓ₁, ℓ₂, ℓ₃} ∧ ∀ ℓ ∈ ({ℓ₁, ℓ₂, ℓ₃} : Set (Set T)),
          IsEdge ℓ ∧ v ∈ ℓ := by
  classical
  have hD2 : MidsetsAtMostTwo T := fun p q hpq => (hDMP p q hpq).le
  have htf : {p : T | IsTip p}.Finite := hT.vertices_finite.subset fun p hp => Or.inl hp
  -- at most three tips, seen from any branch point
  have htips : ∀ v : T, IsBranchPoint v →
      {p : T | IsTip p}.ncard ≤ 3 ∧ 3 ≤ degree v ∧ degree v ≤ 4 := by
    intro v hv
    have hvV : v ∈ vertices T := Or.inr hv
    have hm := order_eq_degree hT hvV
    have hm3 : 3 ≤ degree v := by
      have : (3 : ℕ∞) ≤ (degree v : ℕ∞) := hm ▸ hv; exact_mod_cast this
    have hm4 : degree v ≤ 4 := by
      have : (degree v : ℕ∞) ≤ (4 : ℕ) := hm ▸ lemma_4_4 hT.noSCC hD2 v; exact_mod_cast this
    refine ⟨?_, hm3, hm4⟩
    set Ev := hT.edges_finite.toFinset.filter (v ∈ ·)
    have hEv : Ev.card = degree v := (degree_eq_card hT hvV).symm
    have hEvmem : ∀ ℓ ∈ Ev, IsEdge ℓ ∧ v ∈ ℓ := fun ℓ hℓ => by
      rw [Finset.mem_filter, Finite.mem_toFinset] at hℓ; exact hℓ
    set P := Ev.powersetCard 2
    set tipsF := htf.toFinset
    set used : T → Finset (Finset (Set T)) := fun e =>
      P.filter fun p => ∀ ℓ ∈ p, ∀ ℓ' ∈ p, ℓ ≠ ℓ' → UsesPair e v ℓ ℓ'
    -- distinct tips use disjoint pairs
    have hdisj : (tipsF : Set T).PairwiseDisjoint used := by
      intro e he e' he' hee'
      rw [Function.onFun, Finset.disjoint_left]
      intro p hp hp'
      rw [Finset.mem_filter] at hp hp'
      obtain ⟨ℓ, ℓ', hℓℓ', rfl⟩ := Finset.card_eq_two.1 (Finset.mem_powersetCard.1 hp.1).2
      have hsub := (Finset.mem_powersetCard.1 hp.1).1
      have h1 := hEvmem ℓ (hsub (Finset.mem_insert_self _ _))
      have h2 := hEvmem ℓ' (hsub (Finset.mem_insert_of_mem (Finset.mem_singleton_self _)))
      have he1 : IsTip e := (Finite.mem_toFinset htf).1 he
      have he2 : IsTip e' := (Finite.mem_toFinset htf).1 he'
      exact lemma_9_2 hT hDMP hbr hv h1.1 h2.1 h1.2 h2.2 hℓℓ' he1 he2 hee'
        ⟨hp.2 ℓ (Finset.mem_insert_self _ _) ℓ' (Finset.mem_insert_of_mem
          (Finset.mem_singleton_self _)) hℓℓ',
         hp'.2 ℓ (Finset.mem_insert_self _ _) ℓ' (Finset.mem_insert_of_mem
          (Finset.mem_singleton_self _)) hℓℓ'⟩
    -- each tip uses at least `m - 2` pairs
    have hlb : ∀ e ∈ tipsF, degree v - 2 ≤ (used e).card := by
      intro e he
      have he1 : IsTip e := (Finite.mem_toFinset htf).1 he
      set inc : Set T → Prop := fun ℓ => ∀ a ∈ ℓ, a ≠ v → dist e v < dist e a
      set I := Ev.filter inc
      set D := Ev.filter fun ℓ => ¬ inc ℓ
      have hID : I.card + D.card = degree v := by
        rw [← hEv]; exact Finset.card_filter_add_card_filter_not _
      have hdec : ∀ ℓ ∈ D, ∀ a ∈ ℓ, a ≠ v → dist e a < dist e v := by
        intro ℓ hℓ
        rw [Finset.mem_filter] at hℓ
        have := hEvmem ℓ hℓ.1
        exact (tip_direction hT hDMP hbr he1 hvV this.1 this.2).resolve_left hℓ.2
      have hsubI : I.powersetCard 2 ⊆ used e := by
        intro p hp
        rw [Finset.mem_powersetCard] at hp
        refine Finset.mem_filter.2 ⟨Finset.mem_powersetCard.2
          ⟨hp.1.trans (Finset.filter_subset _ _), hp.2⟩, fun ℓ hℓ ℓ' hℓ' _ => ?_⟩
        have h1 := (Finset.mem_filter.1 (hp.1 hℓ)).2
        have h2 := (Finset.mem_filter.1 (hp.1 hℓ')).2
        intro a ha a' ha' hav ha'v
        exact ⟨fun _ => h2 a' ha' ha'v, fun _ => h1 a ha hav⟩
      have hsubD : D.powersetCard 2 ⊆ used e := by
        intro p hp
        rw [Finset.mem_powersetCard] at hp
        refine Finset.mem_filter.2 ⟨Finset.mem_powersetCard.2
          ⟨hp.1.trans (Finset.filter_subset _ _), hp.2⟩, fun ℓ hℓ ℓ' hℓ' _ => ?_⟩
        intro a ha a' ha' hav ha'v
        have h1 := hdec ℓ (hp.1 hℓ) a ha hav
        have h2 := hdec ℓ' (hp.1 hℓ') a' ha' ha'v
        exact ⟨fun h => absurd h (not_lt.2 h1.le), fun h => absurd h (not_lt.2 h2.le)⟩
      have hdisjID : Disjoint (I.powersetCard 2) (D.powersetCard 2) := by
        rw [Finset.disjoint_left]
        intro p hp hp'
        rw [Finset.mem_powersetCard] at hp hp'
        obtain ⟨ℓ, ℓ', -, rfl⟩ := Finset.card_eq_two.1 hp.2
        have h1 := (Finset.mem_filter.1 (hp.1 (Finset.mem_insert_self _ _))).2
        have h2 := (Finset.mem_filter.1 (hp'.1 (Finset.mem_insert_self _ _))).2
        exact h2 h1
      have hcard := Finset.card_le_card (Finset.union_subset hsubI hsubD)
      rw [Finset.card_union_of_disjoint hdisjID, Finset.card_powersetCard,
        Finset.card_powersetCard] at hcard
      have hD' : D.card = degree v - I.card := by omega
      rw [hD'] at hcard
      exact (choose_bound hm3 hm4 (by omega)).trans hcard
    have hsum : ∑ e ∈ tipsF, (used e).card ≤ P.card := by
      rw [← Finset.card_biUnion hdisj]
      exact Finset.card_le_card (Finset.biUnion_subset.2 fun e _ => Finset.filter_subset _ _)
    have hnsmul := Finset.card_nsmul_le_sum tipsF (fun e => (used e).card) (degree v - 2) hlb
    rw [Finset.card_powersetCard, hEv, smul_eq_mul] at *
    rw [ncard_eq_toFinset_card _ htf]
    change tipsF.card ≤ 3
    have := hnsmul.trans hsum
    rcases (show degree v = 3 ∨ degree v = 4 by omega) with h | h
    · rw [h, show Nat.choose 3 2 = 3 by decide] at this; omega
    · rw [h, show Nat.choose 4 2 = 6 by decide] at this; omega
  obtain ⟨v, hv⟩ := hbr
  obtain ⟨ht3, hm3, -⟩ := htips v hv
  -- the tips formula forces one branch point of degree three
  have hform := tips_formula hT
  set Bf := hT.bfin.toFinset
  have hvB : v ∈ Bf := (Finite.mem_toFinset _).2 hv
  have hsum : (degree v - 2) + (Bf.erase v).card ≤ ∑ u ∈ Bf, (degree u - 2) := by
    rw [← Finset.add_sum_erase _ _ hvB]
    refine Nat.add_le_add_left ?_ _
    have := Finset.card_nsmul_le_sum (Bf.erase v) (fun u => degree u - 2) 1 (fun u hu => by
      have hu' : IsBranchPoint u := (Finite.mem_toFinset hT.bfin).1 (Finset.mem_of_mem_erase hu)
      have := (htips u hu').2.1; omega)
    simpa only [ge_iff_le, Nat.nsmul_eq_mul, mul_one] using this
  have hcard := Finset.card_erase_add_one hvB
  have hdeg : degree v = 3 := by omega
  have hBcard : Bf.card = 1 := by omega
  have htips3 : {p : T | IsTip p}.ncard = 3 := by omega
  -- vertices and edges
  have hBset : branchSet T = {v} := by
    obtain ⟨w, hw⟩ := Finset.card_eq_one.1 hBcard
    have : v = w := by rw [hw] at hvB; exact Finset.mem_singleton.1 hvB
    subst this
    ext p; constructor
    · intro hp
      have : p ∈ Bf := (Finite.mem_toFinset _).2 hp
      rw [hw] at this; exact Finset.mem_singleton.1 this
    · rintro rfl; exact hv
  have hVsplit : vertices T = {p : T | IsTip p} ∪ branchSet T := by
    ext p; simp only [vertices, branchSet, mem_ofPred_eq, mem_union]
  have hdisjTB : Disjoint {p : T | IsTip p} (branchSet T) := by
    rw [Set.disjoint_left]
    intro p hp hp'
    have h1 : order p = 1 := hp
    have h3 : 3 ≤ order p := hp'
    rw [h1] at h3; exact absurd h3 (by decide)
  have hVcard : (vertices T).ncard = 4 := by
    rw [hVsplit, ncard_union_eq hdisjTB htf hT.bfin, htips3, hBset, ncard_singleton]
  have hEcard : {ℓ : Set T | IsEdge ℓ}.ncard = 3 := by
    have := ncard_edges_add_one hT.noSCC hT.bfin hT.bord; omega
  have hvV : v ∈ vertices T := Or.inr hv
  have hEv : {ℓ : Set T | IsEdge ℓ ∧ v ∈ ℓ} = {ℓ : Set T | IsEdge ℓ} := by
    refine eq_of_subset_of_ncard_le (fun ℓ hℓ => hℓ.1) ?_ hT.edges_finite
    have h := order_eq_encard_edges hT.noSCC hT.bfin hT.bord hvV
    rw [order_eq_degree hT hvV, hdeg] at h
    have hfin : {ℓ : Set T | IsEdge ℓ ∧ v ∈ ℓ}.Finite :=
      hT.edges_finite.subset fun ℓ hℓ => hℓ.1
    rw [hEcard, ← hfin.cast_ncard_eq] at *
    have : ({ℓ : Set T | IsEdge ℓ ∧ v ∈ ℓ}.ncard : ℕ∞) = 3 := h.symm
    exact_mod_cast this.ge
  obtain ⟨ℓ₁, ℓ₂, ℓ₃, h12, h13, h23, hE⟩ := ncard_eq_three.1 hEcard
  have hmem : ∀ ℓ ∈ ({ℓ₁, ℓ₂, ℓ₃} : Set (Set T)), IsEdge ℓ ∧ v ∈ ℓ := by
    intro ℓ hℓ
    rw [← hE, ← hEv] at hℓ; exact hℓ
  have hm1 := hmem ℓ₁ (mem_insert _ _)
  have hm2 := hmem ℓ₂ (mem_insert_of_mem _ (mem_insert _ _))
  have hm3' := hmem ℓ₃ (mem_insert_of_mem _ (mem_insert_of_mem _ rfl))
  exact ⟨v, hv, hBset, hdeg, ℓ₁, ℓ₂, ℓ₃, h12, h13, h23, hE, hmem⟩

/-- **Proposition 9.3 (reduction to the triod).** A branched finite tree with the DMP is a
simple triod. -/
theorem prop_9_3 (hDMP : HasDMP T) (hbr : ∃ v : T, IsBranchPoint v) :
    IsSimpleTriod (univ : Set T) := by
  obtain ⟨v, hv, -, -, ℓ₁, ℓ₂, ℓ₃, h12, h13, h23, hE, hmem⟩ := triod_structure hT hDMP hbr
  have hvV : v ∈ vertices T := Or.inr hv
  have hm1 := hmem ℓ₁ (mem_insert _ _)
  have hm2 := hmem ℓ₂ (mem_insert_of_mem _ (mem_insert _ _))
  have hm3' := hmem ℓ₃ (mem_insert_of_mem _ (mem_insert_of_mem _ rfl))
  obtain ⟨c₁, -, hc₁, hs₁, -⟩ := edge_from_vertex hT hm1.1 hm1.2 hvV
  obtain ⟨c₂, -, hc₂, hs₂, -⟩ := edge_from_vertex hT hm2.1 hm2.2 hvV
  obtain ⟨c₃, -, hc₃, hs₃, -⟩ := edge_from_vertex hT hm3'.1 hm3'.2 hvV
  have hint : ∀ ℓ ℓ' : Set T, IsEdge ℓ ∧ v ∈ ℓ → IsEdge ℓ' ∧ v ∈ ℓ' → ℓ ≠ ℓ' → ℓ ∩ ℓ' = {v} :=
    fun ℓ ℓ' h h' hne => (edge_inter_subsingleton hT.noSCC hT.bfin h.1 h'.1 hne).eq_singleton_of_mem
      ⟨h.2, h'.2⟩
  refine ⟨v, c₁, c₂, c₃, ℓ₁, ℓ₂, ℓ₃, hs₁ ▸ seg_isArcBetween hc₁, hs₂ ▸ seg_isArcBetween hc₂,
    hs₃ ▸ seg_isArcBetween hc₃, hint _ _ hm1 hm2 h12, hint _ _ hm1 hm3' h13,
    hint _ _ hm2 hm3' h23, ?_⟩
  rw [← sUnion_edges hT.noSCC hT.bfin hT.bord, hE, sUnion_insert, sUnion_insert,
    sUnion_singleton, union_assoc]

end TopologyByExample.DoubleMidset

end
end _Consolidated_003

-- Source: DoubleMidset/Triod.lean
section _Consolidated_004

/-!
# The simple triod (Section 10)

`not_hasDMP_of_branched`: a branched finite tree carries no DMP metric. By Proposition 9.3 it would
be a simple triod; the proof of Theorem 10.1 then fills the `3 × 3` direction table of the tips
along the legs and derives the impossible cycle `r₁ > r₂ > r₃ > r₁`.

## Provenance

Adapted from Lucas Alves de Almeida, *The Double Midset Conjecture for Metric Continua*
(preprint, Zenodo doi:10.5281/zenodo.24447758, Palomar `PALOMAR-2026-11-22-000025` v1),
repository https://github.com/LucasAlves8Sp/Double-midset-conjecture-for-metric-continua,
commit `b675cf4ad3986e7ae48e7bebefa9d78e93b98d39`,
file `lean/DoubleMidset/Triod.lean`, released under the Apache License 2.0.
Changes: ported from Lean `v4.35.0-rc2` and Mathlib `v4.35.0-rc2` to this repository's pinned Lean
and Mathlib; namespace `DoubleMidset` moved to `TopologyByExample.DoubleMidset`; `push_neg`
updated to `push Not`; deprecated Mathlib names updated; goal-changing `show` replaced by
`change`; long lines wrapped to 100 columns; no statement of the paper changed.

Per the upstream `AI_DISCLOSURE.md`, the upstream Lean code was written by Claude Opus 5.5 at the
request of Lucas Alves de Almeida (the mathematical proof and paper were developed with extensive
assistance from Claude Opus 5.5, ChatGPT Astra 6.2, and ChatGPT Sol 6.1). This port was made by
Antigravity (Google's AI model) working under the direction of David R. MacIver, following Lucas
Wiman's (`lucaswiman`) identification of the formalization; the upstream author has not reviewed
this port.
-/

@[expose] public section

open Set Topology Function Metric Filter

namespace TopologyByExample.DoubleMidset

universe u

variable {T : Type u} [MetricSpace T] [CompactSpace T] [ConnectedSpace T]
  [LocallyConnectedSpace T] [Nontrivial T] (hT : TreeHyp T)
include hT

omit [CompactSpace T] [ConnectedSpace T] [LocallyConnectedSpace T] [Nontrivial T] hT in
theorem vertex_cases {v u : T} (hB : branchSet T = {v}) (hu : u ∈ vertices T) :
    u = v ∨ IsTip u := by
  rcases hu with h | h
  · exact Or.inr h
  · left; have : u ∈ branchSet T := h; rw [hB] at this; exact this

/-- **Step (ii) of Theorem 10.1**: two edge points `p` before `q` on a leg with `h_v(p) < h_v(q)`
form a strict pair with `N(p, q)` even. -/
theorem column_even (hDMP : HasDMP T) (hbr : ∃ v : T, IsBranchPoint v) {v : T}
    (hB : branchSet T = {v}) {κ : ℝ → T} (hκ : IsEdgeParam κ) (hκ0 : κ 0 = v)
    {tp tq : ℝ} (h0 : 0 < tp) (h1 : tp < tq) (h2 : tq < 1)
    (hvpq : dist v (κ tp) < dist v (κ tq)) :
    IsStrictPair (κ tp) (κ tq) ∧ Even (oddCount (κ tp) (κ tq)) := by
  have hD2 : MidsetsAtMostTwo T := fun p q hpq => (hDMP p q hpq).le
  have hv : IsBranchPoint v := by
    have : v ∈ branchSet T := by rw [hB]; rfl
    exact this
  have hI : ∀ t, 0 < t → t < 1 → t ∈ Icc (0 : ℝ) 1 := fun t ht ht' => ⟨ht.le, ht'.le⟩
  have hne : κ tp ≠ κ tq := fun h => by
    have := hκ.arc.2 (hI tp h0 (by linarith)) (hI tq (by linarith) h2) h; linarith
  have hstr : IsStrictPair (κ tp) (κ tq) := by
    refine ⟨hne, fun u hu h0' => ?_⟩
    rcases vertex_cases hB hu with rfl | hut
    · have : dist u (κ tp) - dist u (κ tq) = 0 := h0'; linarith
    · have hinj := tip_strictMono hT hDMP hbr hut hκ
      have : dist u (κ tp) = dist u (κ tq) := by
        have : dist u (κ tp) - dist u (κ tq) = 0 := h0'; linarith
      have := hinj.elim (fun h => h.injOn) (fun h => h.injOn) (hI tp h0 (by linarith))
        (hI tq (by linarith) h2) this
      linarith
  refine ⟨hstr, ?_⟩
  by_contra hodd
  rw [Nat.not_even_iff_odd] at hodd
  obtain ⟨c, ⟨ρ, hρ, P, Q, hP, -, hpP, -, -, -, hsph, -⟩, hcV, -⟩ :=
    cor_6_7 hT hDMP hstr (hκ.interior tp ⟨h0, by linarith⟩) (hκ.interior tq ⟨by linarith, h2⟩)
      hodd
  obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.1 (hP.1.preimage hκ.arc.1) tp hpP
  set δ' := min (δ / 2) ((1 - tp) / 2)
  have hδ' : 0 < δ' := lt_min (by linarith) (by linarith)
  have e1 : δ' ≤ δ / 2 := min_le_left _ _
  have e2 : δ' ≤ (1 - tp) / 2 := min_le_right _ _
  have hIs : κ '' Icc tp (tp + δ') ⊆ sphere c ρ := by
    rintro _ ⟨t, ht, rfl⟩
    exact hsph (Or.inl (hball (by
      rw [mem_ball, Real.dist_eq, abs_lt]; constructor <;> linarith [ht.1, ht.2])))
  have hne' : κ tp ≠ κ (tp + δ') := fun h => by
    have := hκ.arc.2 (hI tp h0 (by linarith)) (hI (tp + δ') (by linarith) (by linarith)) h
    linarith
  set K := connectedComponentIn (sphere c ρ) (κ tp)
  have hIK : κ '' Icc tp (tp + δ') ⊆ K :=
    hκ.arc.isPreconnected_image.subset_connectedComponentIn ⟨tp, ⟨le_rfl, by linarith⟩, rfl⟩ hIs
  obtain ⟨-, -, hpairs⟩ :=
    lemma_7_2 hT hDMP hcV hρ ⟨κ tp, hIs ⟨tp, ⟨le_rfl, by linarith⟩, rfl⟩, rfl⟩
    ⟨κ tp, hIK ⟨tp, ⟨le_rfl, by linarith⟩, rfl⟩, κ (tp + δ'), hIK ⟨tp + δ', ⟨by linarith, le_rfl⟩,
      rfl⟩, hne'⟩
  obtain ⟨-, heven, -⟩ := hpairs _ (hIK ⟨tp, ⟨le_rfl, by linarith⟩, rfl⟩) _
    (hIK ⟨tp + δ', ⟨by linarith, le_rfl⟩, rfl⟩) hne'
  -- the vertex signs of `(p, q')` and `(p, q)` agree
  have hvq' : dist v (κ tp) < dist v (κ (tp + δ')) := by
    have hmono := lemma_4_3 hT.noSCC hD2 hv hκ.arc hκ0
    have hle : dist v (κ tp) ≤ dist v (κ (tp + δ')) :=
      hmono (hI tp h0 (by linarith)) (hI (tp + δ') (by linarith) (by linarith)) (by linarith)
    have hsa : IsSphericalArc (κ '' Icc tp (tp + δ')) c ρ :=
      ⟨(hκ.arc.isArcBetween_Icc h0.le (by linarith) (by linarith)).isArc, hρ, hIs⟩
    have hvI : v ∉ κ '' Icc tp (tp + δ') := by
      rintro ⟨t, ht, he⟩
      exact hκ.interior t ⟨by linarith [ht.1], by linarith [ht.2]⟩ (he ▸ Or.inr hv)
    have hvc : v ≠ c := fun h => hcV (h ▸ Or.inr hv)
    have hinj := (lemma_6_2 hT hD2 hsa).1 v hvI hvc
    exact lt_of_le_of_ne hle fun h => hne' (hinj ⟨tp, ⟨le_rfl, by linarith⟩, rfl⟩
      ⟨tp + δ', ⟨by linarith, le_rfl⟩, rfl⟩ h)
  have hsame : oddCount (κ tp) (κ (tp + δ')) = oddCount (κ tp) (κ tq) := by
    unfold oddCount; congr 1; ext u
    simp only [mem_ofPred_eq]
    refine and_congr_right fun hu => ?_
    rcases vertex_cases hB hu.1 with rfl | hut
    · constructor
      · intro _; change dist u (κ tp) - dist u (κ tq) < 0; linarith
      · intro _; change dist u (κ tp) - dist u (κ (tp + δ')) < 0; linarith
    · exact sub_neg_iff_of_strictMono (tip_strictMono hT hDMP hbr hut hκ)
        (hI tp h0 (by linarith)) (hI (tp + δ') (by linarith) (by linarith))
        (hI tp h0 (by linarith)) (hI tq (by linarith) h2) (by linarith) (by linarith)
        ⟨fun _ => h1, fun _ => by linarith⟩
  rw [hsame] at heven
  exact (Nat.not_even_iff_odd.2 hodd) heven

/-- Two equal directions give a used pair. -/
theorem uses_of_same (hDMP : HasDMP T) (hbr : ∃ v : T, IsBranchPoint v) {e v : T}
    (he : IsTip e) {κ κ' : ℝ → T} (hκ : IsEdgeParam κ) (hκ' : IsEdgeParam κ') (hκ0 : κ 0 = v)
    (hκ'0 : κ' 0 = v)
    (hsame : (dist e (κ 1) < dist e v ↔ dist e (κ' 1) < dist e v)) :
    UsesPair e v (κ '' Icc 0 1) (κ' '' Icc 0 1) := by
  have key : ∀ {k : ℝ → T}, IsEdgeParam k → k 0 = v →
      ((dist e (k 1) < dist e v) ↔ ∀ a ∈ k '' Icc 0 1, a ≠ v → ¬ (dist e v < dist e a)) := by
    intro k hk hk0
    have hpos : ∀ t ∈ Icc (0 : ℝ) 1, k t ≠ v → 0 < t := fun t ht h =>
      lt_of_le_of_ne ht.1 fun h0 => h (by rw [← h0, hk0])
    have h1v : k 1 ≠ v := by rw [← hk0]; exact hk.arc.ne.symm
    rcases tip_strictMono hT hDMP hbr he hk with hm | hm
    · have hlt : dist e v < dist e (k 1) := by
        have : dist e (k 0) < dist e (k 1) := hm ⟨le_rfl, zero_le_one⟩ ⟨zero_le_one, le_rfl⟩
          zero_lt_one
        rwa [hk0] at this
      exact ⟨fun h => absurd h (not_lt.2 hlt.le),
        fun h => absurd hlt (h _ ⟨1, ⟨zero_le_one, le_rfl⟩, rfl⟩ h1v)⟩
    · have hlt : dist e (k 1) < dist e v := by
        have : dist e (k 1) < dist e (k 0) := hm ⟨le_rfl, zero_le_one⟩ ⟨zero_le_one, le_rfl⟩
          zero_lt_one
        rwa [hk0] at this
      refine ⟨fun _ => ?_, fun _ => hlt⟩
      rintro _ ⟨t, ht, rfl⟩ h
      have : dist e (k t) < dist e (k 0) := hm ⟨le_rfl, zero_le_one⟩ ht (hpos t ht h)
      rw [hk0] at this; exact not_lt.2 this.le
  have hk := key hκ hκ0
  have hk' := key hκ' hκ'0
  intro a ha a' ha' hav ha'v
  by_cases h : dist e (κ 1) < dist e v
  · exact ⟨fun h' => absurd h' (hk.1 h a ha hav),
      fun h' => absurd h' (hk'.1 (hsame.1 h) a' ha' ha'v)⟩
  · have h' : ¬ dist e (κ' 1) < dist e v := fun h'' => h (hsame.2 h'')
    -- both increasing
    have inc : ∀ {k : ℝ → T}, IsEdgeParam k → k 0 = v → ¬ dist e (k 1) < dist e v →
        ∀ b ∈ k '' Icc 0 1, b ≠ v → dist e v < dist e b := by
      intro k hk hk0 hn
      rcases tip_strictMono hT hDMP hbr he hk with hm | hm
      · rintro _ ⟨t, ht, rfl⟩ hb
        have hpos : 0 < t := lt_of_le_of_ne ht.1 fun h0 => hb (by rw [← h0, hk0])
        have : dist e (k 0) < dist e (k t) := hm ⟨le_rfl, zero_le_one⟩ ht hpos
        rwa [hk0] at this
      · exfalso; apply hn
        have : dist e (k 1) < dist e (k 0) := hm ⟨le_rfl, zero_le_one⟩ ⟨zero_le_one, le_rfl⟩
          zero_lt_one
        rwa [hk0] at this
    exact ⟨fun _ => inc hκ' hκ'0 h' a' ha' ha'v, fun _ => inc hκ hκ0 h a ha hav⟩

/-- Sign of a tip along a leg, read from its direction. -/
theorem sign_tip_leg (hDMP : HasDMP T) (hbr : ∃ v : T, IsBranchPoint v) {a v : T} (ha : IsTip a)
    {κ : ℝ → T} (hκ : IsEdgeParam κ) (hκ0 : κ 0 = v) {tp tq : ℝ} (h0 : 0 ≤ tp) (h1 : tp < tq)
    (h2 : tq ≤ 1) : sgnf (κ tp) (κ tq) a < 0 ↔ ¬ dist a (κ 1) < dist a v := by
  have hI1 : tp ∈ Icc (0 : ℝ) 1 := ⟨h0, by linarith⟩
  have hI2 : tq ∈ Icc (0 : ℝ) 1 := ⟨by linarith, h2⟩
  change dist a (κ tp) - dist a (κ tq) < 0 ↔ _
  rcases tip_strictMono hT hDMP hbr ha hκ with hm | hm
  · have := hm hI1 hI2 h1
    have h01 : dist a (κ 0) < dist a (κ 1) := hm ⟨le_rfl, zero_le_one⟩ ⟨zero_le_one, le_rfl⟩
      zero_lt_one
    rw [hκ0] at h01
    exact ⟨fun _ => not_lt.2 h01.le, fun _ => by linarith⟩
  · have := hm hI1 hI2 h1
    have h01 : dist a (κ 1) < dist a (κ 0) := hm ⟨le_rfl, zero_le_one⟩ ⟨zero_le_one, le_rfl⟩
      zero_lt_one
    rw [hκ0] at h01
    exact ⟨fun h => by linarith, fun h => absurd h01 h⟩

omit [CompactSpace T] [ConnectedSpace T] [LocallyConnectedSpace T]
  [Nontrivial T] hT [MetricSpace T] in
/-- Parity of a count over four points. -/
theorem count_four {v c a b : T} (hvc : v ≠ c) (hva : v ≠ a) (hvb : v ≠ b) (hca : c ≠ a)
    (hcb : c ≠ b) (hab : a ≠ b) (P : T → Prop) (hv : P v) (hc : ¬ P c)
    (hev : Even {u | u ∈ ({v, c, a, b} : Set T) ∧ P u}.ncard) : (P a ↔ ¬ P b) := by
  by_contra h
  have hcases : (P a ∧ P b) ∨ (¬ P a ∧ ¬ P b) := by tauto
  rcases hcases with ⟨ha, hb⟩ | ⟨ha, hb⟩
  · have : {u | u ∈ ({v, c, a, b} : Set T) ∧ P u} = {v, a, b} := by
      ext u; simp only [mem_ofPred_eq, mem_insert_iff, mem_singleton_iff]
      constructor
      · rintro ⟨h1 | h1 | h1 | h1, h2⟩
        · exact Or.inl h1
        · exact absurd (h1 ▸ h2) hc
        · exact Or.inr (Or.inl h1)
        · exact Or.inr (Or.inr h1)
      · rintro (rfl | rfl | rfl)
        · exact ⟨Or.inl rfl, hv⟩
        · exact ⟨Or.inr (Or.inr (Or.inl rfl)), ha⟩
        · exact ⟨Or.inr (Or.inr (Or.inr rfl)), hb⟩
    rw [this, ncard_insert_of_notMem (by simp [hva, hvb]), ncard_pair hab] at hev
    exact (by decide : ¬ Even 3) hev
  · have : {u | u ∈ ({v, c, a, b} : Set T) ∧ P u} = {v} := by
      ext u; simp only [mem_ofPred_eq, mem_insert_iff, mem_singleton_iff]
      constructor
      · rintro ⟨h1 | h1 | h1 | h1, h2⟩
        · exact h1
        · exact absurd (h1 ▸ h2) hc
        · exact absurd (h1 ▸ h2) ha
        · exact absurd (h1 ▸ h2) hb
      · rintro rfl; exact ⟨Or.inl rfl, hv⟩
    rw [this, ncard_singleton] at hev
    exact (by decide : ¬ Even 1) hev

/-- **Step (i) of Theorem 10.1**: no tip has three decreasing legs. -/
theorem row_lemma (hDMP : HasDMP T) (hbr : ∃ v : T, IsBranchPoint v) {v : T}
    (hv : IsBranchPoint v) {κ₁ κ₂ κ₃ : ℝ → T} (hκ₁ : IsEdgeParam κ₁) (hκ₂ : IsEdgeParam κ₂)
    (hκ₃ : IsEdgeParam κ₃) (h₁ : κ₁ 0 = v) (h₂ : κ₂ 0 = v) (h₃ : κ₃ 0 = v)
    (h12 : κ₁ '' Icc 0 1 ≠ κ₂ '' Icc 0 1) (h13 : κ₁ '' Icc 0 1 ≠ κ₃ '' Icc 0 1)
    (h23 : κ₂ '' Icc 0 1 ≠ κ₃ '' Icc 0 1) {e e' : T} (he : IsTip e) (he' : IsTip e')
    (hee' : e ≠ e') :
    ¬ (dist e (κ₁ 1) < dist e v ∧ dist e (κ₂ 1) < dist e v ∧ dist e (κ₃ 1) < dist e v) := by
  rintro ⟨d1, d2, d3⟩
  have hmem : ∀ {κ : ℝ → T}, κ 0 = v → v ∈ κ '' Icc 0 1 := fun h =>
    ⟨0, ⟨le_rfl, zero_le_one⟩, h⟩
  have pair : ∀ {k k' : ℝ → T}, IsEdgeParam k → IsEdgeParam k' → k 0 = v → k' 0 = v →
      k '' Icc 0 1 ≠ k' '' Icc 0 1 → dist e (k 1) < dist e v → dist e (k' 1) < dist e v →
      (dist e' (k 1) < dist e' v ↔ dist e' (k' 1) < dist e' v) → False :=
    fun hk hk' hk0 hk'0 hne d d' hsame =>
      lemma_9_2 hT hDMP hbr hv (hk.isEdge hT) (hk'.isEdge hT) (hmem hk0) (hmem hk'0) hne he he'
        hee' ⟨uses_of_same hT hDMP hbr he hk hk' hk0 hk'0 ⟨fun _ => d', fun _ => d⟩,
          uses_of_same hT hDMP hbr he' hk hk' hk0 hk'0 hsame⟩
  by_cases s12 : (dist e' (κ₁ 1) < dist e' v ↔ dist e' (κ₂ 1) < dist e' v)
  · exact pair hκ₁ hκ₂ h₁ h₂ h12 d1 d2 s12
  by_cases s13 : (dist e' (κ₁ 1) < dist e' v ↔ dist e' (κ₃ 1) < dist e' v)
  · exact pair hκ₁ hκ₃ h₁ h₃ h13 d1 d3 s13
  exact pair hκ₂ hκ₃ h₂ h₃ h23 d2 d3 (by tauto)

/-- **Theorem 10.1, in tree form.** A branched finite tree admits no DMP metric. -/
theorem not_hasDMP_of_branched (hbr : ∃ v : T, IsBranchPoint v) : ¬ HasDMP T := by
  intro hDMP
  have hD2 : MidsetsAtMostTwo T := fun p q hpq => (hDMP p q hpq).le
  obtain ⟨v, hv, hB, hdeg, ℓ₁, ℓ₂, ℓ₃, h12, h13, h23, hE, hmem⟩ := triod_structure hT hDMP hbr
  have hvV : v ∈ vertices T := Or.inr hv
  have hleg : ∀ ℓ ∈ ({ℓ₁, ℓ₂, ℓ₃} : Set (Set T)), ∃ (c : T) (κ : ℝ → T), IsTip c ∧ seg v c = ℓ ∧
      ℓ ∩ vertices T = {v, c} ∧ IsEdgeParam κ ∧ κ '' Icc 0 1 = ℓ ∧ κ 0 = v ∧ κ 1 = c := by
    intro ℓ hℓ
    obtain ⟨hℓe, hvℓ⟩ := hmem ℓ hℓ
    obtain ⟨c, hcV, hvc, hseg, hcap⟩ := edge_from_vertex hT hℓe hvℓ hvV
    obtain ⟨κ, hκ, hκℓ, hκ0⟩ := edge_param_from hT hℓe hvℓ hvV
    have hct : IsTip c := (vertex_cases hB hcV).resolve_left (Ne.symm hvc)
    have hκ1 : κ 1 = c := by
      have : κ 1 ∈ ℓ ∩ vertices T := ⟨hκℓ ▸ ⟨1, ⟨zero_le_one, le_rfl⟩, rfl⟩, hκ.end1⟩
      rw [hcap] at this
      rcases this with h | h
      · exact absurd (h.trans hκ0.symm) hκ.arc.ne.symm
      · exact h
    exact ⟨c, κ, hct, hseg, hcap, hκ, hκℓ, hκ0, hκ1⟩
  obtain ⟨c₁, κ₁, ht₁, hs₁, hcap₁, hκ₁, hκℓ₁, hκ₁0, hκ₁1⟩ := hleg ℓ₁ (mem_insert _ _)
  obtain ⟨c₂, κ₂, ht₂, hs₂, hcap₂, hκ₂, hκℓ₂, hκ₂0, hκ₂1⟩ :=
    hleg ℓ₂ (mem_insert_of_mem _ (mem_insert _ _))
  obtain ⟨c₃, κ₃, ht₃, hs₃, hcap₃, hκ₃, hκℓ₃, hκ₃0, hκ₃1⟩ :=
    hleg ℓ₃ (mem_insert_of_mem _ (mem_insert_of_mem _ rfl))
  have hc12 : c₁ ≠ c₂ := fun h => h12 (by rw [← hs₁, ← hs₂, h])
  have hc13 : c₁ ≠ c₃ := fun h => h13 (by rw [← hs₁, ← hs₃, h])
  have hc23 : c₂ ≠ c₃ := fun h => h23 (by rw [← hs₂, ← hs₃, h])
  have hvt : ∀ {c : T}, IsTip c → v ≠ c := by
    intro c hc h
    have h3 : 3 ≤ order v := hv
    have h1 : order c = 1 := hc
    rw [h, h1] at h3; exact absurd h3 (by decide)
  -- the odd vertices
  have hV : vertices T = {v, c₁, c₂, c₃} := by
    ext u; constructor
    · intro hu
      obtain ⟨ℓ, hℓ, huℓ⟩ : u ∈ ⋃₀ {ℓ : Set T | IsEdge ℓ} := by
        rw [sUnion_edges hT.noSCC hT.bfin hT.bord]; trivial
      rw [hE] at hℓ
      rcases hℓ with rfl | rfl | rfl
      · have : u ∈ ℓ ∩ vertices T := ⟨huℓ, hu⟩
        rw [hcap₁] at this
        rcases this with h | h
        · exact Or.inl h
        · exact Or.inr (Or.inl h)
      · have : u ∈ ℓ ∩ vertices T := ⟨huℓ, hu⟩
        rw [hcap₂] at this
        rcases this with h | h
        · exact Or.inl h
        · exact Or.inr (Or.inr (Or.inl h))
      · have : u ∈ ℓ ∩ vertices T := ⟨huℓ, hu⟩
        rw [hcap₃] at this
        rcases this with h | h
        · exact Or.inl h
        · exact Or.inr (Or.inr (Or.inr h))
    · rintro (rfl | rfl | rfl | rfl)
      · exact hvV
      · exact Or.inl ht₁
      · exact Or.inl ht₂
      · exact Or.inl ht₃
  have hOdd : oddVertices T = {v, c₁, c₂, c₃} := by
    rw [← hV]; ext u
    refine ⟨fun h => h.1, fun hu => ⟨hu, ?_⟩⟩
    rcases vertex_cases hB hu with rfl | hut
    · exact ⟨3, by rw [order_eq_degree hT hvV, hdeg], by decide⟩
    · exact ⟨1, by exact_mod_cast hut, odd_one⟩
  -- columns: every column has exactly two `↓`
  have hcolumn : ∀ {κ : ℝ → T} {cj a b : T}, IsEdgeParam κ → κ 0 = v → κ 1 = cj → IsTip cj →
      IsTip a → IsTip b → cj ≠ a → cj ≠ b → a ≠ b →
      ({v, c₁, c₂, c₃} : Set T) = {v, cj, a, b} →
      (dist a cj < dist a v ↔ ¬ dist b cj < dist b v) := by
    intro κ cj a b hκ hκ0 hκ1 hcj ha hb hca hcb hab hset
    set φ := fun t => dist v (κ t)
    have hφc : Continuous φ := continuous_const.dist hκ.arc.1
    have hφ0 : φ 0 = 0 := by simp only [φ, hκ0, dist_self]
    have hφ1 : 0 < φ 1 := dist_pos.2 (by rw [← hκ0]; exact hκ.arc.ne)
    obtain ⟨tp, htp, hp⟩ := intermediate_value_Ioo zero_le_one hφc.continuousOn
      (show φ 1 / 3 ∈ Ioo (φ 0) (φ 1) by rw [hφ0]; constructor <;> linarith)
    obtain ⟨tq, htq, hq⟩ := intermediate_value_Ioo zero_le_one hφc.continuousOn
      (show 2 * φ 1 / 3 ∈ Ioo (φ 0) (φ 1) by rw [hφ0]; constructor <;> linarith)
    have hmono : MonotoneOn φ (Icc 0 1) := lemma_4_3 hT.noSCC hD2 hv hκ.arc hκ0
    have hpq : tp < tq := by
      by_contra hc; push Not at hc
      have := hmono (Ioo_subset_Icc_self htq) (Ioo_subset_Icc_self htp) hc
      simp only [φ] at hp hq this; linarith
    have hvpq : dist v (κ tp) < dist v (κ tq) := by
      have h1 : φ tp = φ 1 / 3 := hp
      have h2 : φ tq = 2 * φ 1 / 3 := hq
      change φ tp < φ tq; rw [h1, h2]; linarith
    obtain ⟨-, heven⟩ := column_even hT hDMP hbr hB hκ hκ0 htp.1 hpq htq.2 hvpq
    unfold oddCount at heven
    rw [hOdd, hset] at heven
    have hP := count_four (hvt hcj) (hvt ha) (hvt hb) hca hcb hab
      (fun u => sgnf (κ tp) (κ tq) u < 0) (by change dist v (κ tp) - dist v (κ tq) < 0; linarith)
      (by
        show ¬ sgnf (κ tp) (κ tq) cj < 0
        rw [sign_tip_leg hT hDMP hbr hcj hκ hκ0 htp.1.le hpq htq.2.le, hκ1, dist_self,
          not_not]
        exact dist_pos.2 (hvt hcj).symm)
      heven
    rw [sign_tip_leg hT hDMP hbr ha hκ hκ0 htp.1.le hpq htq.2.le,
      sign_tip_leg hT hDMP hbr hb hκ hκ0 htp.1.le hpq htq.2.le, hκ1, not_not] at hP
    tauto
  have col1 := hcolumn hκ₁ hκ₁0 hκ₁1 ht₁ ht₂ ht₃ hc12 hc13 hc23 rfl
  have col2 := hcolumn hκ₂ hκ₂0 hκ₂1 ht₂ ht₁ ht₃ hc12.symm hc23 hc13 (by
    ext u; simp only [mem_insert_iff, mem_singleton_iff]; tauto)
  have col3 := hcolumn hκ₃ hκ₃0 hκ₃1 ht₃ ht₁ ht₂ hc13.symm hc23.symm hc12 (by
    ext u; simp only [mem_insert_iff, mem_singleton_iff]; tauto)
  -- rows: no tip has three `↓`
  have hne₁₂ : κ₁ '' Icc 0 1 ≠ κ₂ '' Icc 0 1 := by rw [hκℓ₁, hκℓ₂]; exact h12
  have hne₁₃ : κ₁ '' Icc 0 1 ≠ κ₃ '' Icc 0 1 := by rw [hκℓ₁, hκℓ₃]; exact h13
  have hne₂₃ : κ₂ '' Icc 0 1 ≠ κ₃ '' Icc 0 1 := by rw [hκℓ₂, hκℓ₃]; exact h23
  have row := fun {e e' : T} (he : IsTip e) (he' : IsTip e') (hee' : e ≠ e') =>
    row_lemma hT hDMP hbr hv hκ₁ hκ₂ hκ₃ hκ₁0 hκ₂0 hκ₃0 hne₁₂ hne₁₃ hne₂₃ he he' hee'
  rw [hκ₁1, hκ₂1, hκ₃1] at row
  have row1 := row ht₁ ht₂ hc12
  have row2 := row ht₂ ht₁ hc12.symm
  have row3 := row ht₃ ht₁ hc13.symm
  have diag : ∀ {c : T}, IsTip c → dist c c < dist c v := by
    intro c hc; rw [dist_self]; exact dist_pos.2 (hvt hc).symm
  -- strictness of `↑`
  have strict : ∀ {c c' : T} {κ : ℝ → T}, IsTip c → IsEdgeParam κ → κ 0 = v → κ 1 = c' →
      ¬ dist c c' < dist c v → dist c v < dist c c' := by
    intro c c' κ hc hκ hκ0 hκ1 h
    rcases lt_or_eq_of_le (not_lt.1 h) with h' | h'
    · exact h'
    · exfalso
      have hinj := prop_8_2_a hT hDMP hbr hc (hκ.isEdge hT)
      have := hinj ⟨0, ⟨le_rfl, zero_le_one⟩, rfl⟩ ⟨1, ⟨zero_le_one, le_rfl⟩, rfl⟩
        (by rw [hκ0, hκ1]; exact h')
      exact hκ.arc.ne this
  have s12 := fun h => strict ht₁ hκ₂ hκ₂0 hκ₂1 h
  have s13 := fun h => strict ht₁ hκ₃ hκ₃0 hκ₃1 h
  have s21 := fun h => strict ht₂ hκ₁ hκ₁0 hκ₁1 h
  have s23 := fun h => strict ht₂ hκ₃ hκ₃0 hκ₃1 h
  have s31 := fun h => strict ht₃ hκ₁ hκ₁0 hκ₁1 h
  have s32 := fun h => strict ht₃ hκ₂ hκ₂0 hκ₂1 h
  have d12 := dist_comm c₁ c₂
  have d13 := dist_comm c₁ c₃
  have d23 := dist_comm c₂ c₃
  have dv1 := dist_comm c₁ v
  have dv2 := dist_comm c₂ v
  have dv3 := dist_comm c₃ v
  -- (iii) the cycle
  by_cases D21 : dist c₂ c₁ < dist c₂ v
  · have nD31 : ¬ dist c₃ c₁ < dist c₃ v := col1.1 D21
    have nD23 : ¬ dist c₂ c₃ < dist c₂ v := fun h => row2 ⟨D21, diag ht₂, h⟩
    have D13 : dist c₁ c₃ < dist c₁ v := col3.2 nD23
    have nD12 : ¬ dist c₁ c₂ < dist c₁ v := fun h => row1 ⟨diag ht₁, h, D13⟩
    have D32 : dist c₃ c₂ < dist c₃ v := by
      by_contra h; exact nD12 (col2.2 h)
    linarith [s12 nD12, s31 nD31, s23 nD23]
  · have D31 : dist c₃ c₁ < dist c₃ v := by by_contra h; exact D21 (col1.2 h)
    have nD32 : ¬ dist c₃ c₂ < dist c₃ v := fun h => row3 ⟨D31, h, diag ht₃⟩
    have D12 : dist c₁ c₂ < dist c₁ v := col2.2 nD32
    have nD13 : ¬ dist c₁ c₃ < dist c₁ v := fun h => row1 ⟨diag ht₁, D12, h⟩
    have D23 : dist c₂ c₃ < dist c₂ v := by by_contra h; exact nD13 (col3.2 h)
    linarith [s21 D21, s13 nD13, s32 nD32]

end TopologyByExample.DoubleMidset

end
end _Consolidated_004

-- Source: DoubleMidset/ArcCase.lean
section _Consolidated_005

/-!
# The arc (Section 11)

`not_hasDMP_of_unbranched`: a finite tree without branch points (an arc) carries no DMP metric.

## Provenance

Adapted from Lucas Alves de Almeida, *The Double Midset Conjecture for Metric Continua*
(preprint, Zenodo doi:10.5281/zenodo.24447758, Palomar `PALOMAR-2026-11-22-000025` v1),
repository https://github.com/LucasAlves8Sp/Double-midset-conjecture-for-metric-continua,
commit `b675cf4ad3986e7ae48e7bebefa9d78e93b98d39`,
file `lean/DoubleMidset/ArcCase.lean`, released under the Apache License 2.0.
Changes: ported from Lean `v4.35.0-rc2` and Mathlib `v4.35.0-rc2` to this repository's pinned Lean
and Mathlib; namespace `DoubleMidset` moved to `TopologyByExample.DoubleMidset`; `push_neg`
updated to `push Not`; deprecated Mathlib names updated; goal-changing `show` replaced by
`change`; `set_option linter.longDeclaration false in` added to declarations over 200 lines; long
lines wrapped to 100 columns; no statement of the paper changed.

Per the upstream `AI_DISCLOSURE.md`, the upstream Lean code was written by Claude Opus 5.5 at the
request of Lucas Alves de Almeida (the mathematical proof and paper were developed with extensive
assistance from Claude Opus 5.5, ChatGPT Astra 6.2, and ChatGPT Sol 6.1). This port was made by
Antigravity (Google's AI model) working under the direction of David R. MacIver, following Lucas
Wiman's (`lucaswiman`) identification of the formalization; the upstream author has not reviewed
this port.
-/

@[expose] public section

open Set Topology Function Metric Filter

namespace TopologyByExample.DoubleMidset

universe u

variable {T : Type u} [MetricSpace T] [CompactSpace T] [ConnectedSpace T]
  [LocallyConnectedSpace T] [Nontrivial T] (hT : TreeHyp T)
include hT

/-- An unbranched finite tree is a single edge whose two ends are tips. -/
theorem arc_structure (hnb : ∀ v : T, ¬ IsBranchPoint v) :
    ∃ γ : ℝ → T, IsEdgeParam γ ∧ γ '' Icc 0 1 = univ ∧ IsTip (γ 0) ∧ IsTip (γ 1) ∧
      oddVertices T = {γ 0, γ 1} := by
  have hBe : branchSet T = ∅ := eq_empty_of_forall_notMem fun v hv => hnb v hv
  have hform := tips_formula hT
  have hBf : hT.bfin.toFinset = ∅ := by
    rw [Finite.toFinset_eq_empty]; exact hBe
  rw [hBf, Finset.sum_empty, add_zero] at hform
  have hVt : vertices T = {p : T | IsTip p} := by
    ext p; simp only [vertices, mem_ofPred_eq]
    exact ⟨fun h => h.resolve_right (hnb p), Or.inl⟩
  have hEcard : {ℓ : Set T | IsEdge ℓ}.ncard = 1 := by
    have := ncard_edges_add_one hT.noSCC hT.bfin hT.bord
    rw [hVt, hform] at this; omega
  obtain ⟨ℓ, hℓ⟩ := ncard_eq_one.1 hEcard
  have hℓe : IsEdge ℓ := by
    have : ℓ ∈ {ℓ : Set T | IsEdge ℓ} := by rw [hℓ]; rfl
    exact this
  obtain ⟨γ, hγ, hγℓ⟩ := exists_param_of_isEdge hT hℓe
  have huniv : γ '' Icc 0 1 = univ := by
    rw [hγℓ, ← sUnion_singleton ℓ, ← hℓ, sUnion_edges hT.noSCC hT.bfin hT.bord]
  have h0 : IsTip (γ 0) := hγ.end0.resolve_right (hnb _)
  have h1 : IsTip (γ 1) := hγ.end1.resolve_right (hnb _)
  refine ⟨γ, hγ, huniv, h0, h1, ?_⟩
  have hV : vertices T = {γ 0, γ 1} := by
    rw [← hγ.inter_vertices, huniv, univ_inter]
  rw [← hV]; ext u
  refine ⟨fun h => h.1, fun hu => ⟨hu, 1, ?_, odd_one⟩⟩
  have : IsTip u := hu.resolve_right (hnb u)
  exact_mod_cast this

omit [CompactSpace T] [ConnectedSpace T] [LocallyConnectedSpace T] [Nontrivial T] hT in
/-- A point of an open subset of a sphere inside a parameter window is interior to a spherical
parameter subarc inside the window. -/
theorem good_of_open {γ : ℝ → T} (hγ : IsArcParam γ) {O : Set T} (hO : IsOpen O) {t lo hi : ℝ}
    (hlo : lo < t) (hhi : t < hi) (ht : γ t ∈ O) :
    ∃ σ σ', lo < σ ∧ σ < t ∧ t < σ' ∧ σ' < hi ∧ γ '' Icc σ σ' ⊆ O := by
  obtain ⟨η, hη, hball⟩ := Metric.isOpen_iff.1 (hO.preimage hγ.1) t ht
  set η' := min (η / 2) (min ((t - lo) / 2) ((hi - t) / 2))
  have hη' : 0 < η' := lt_min (by linarith) (lt_min (by linarith) (by linarith))
  have e1 : η' ≤ η / 2 := min_le_left _ _
  have e2 : η' ≤ (t - lo) / 2 := (min_le_right _ _).trans (min_le_left _ _)
  have e3 : η' ≤ (hi - t) / 2 := (min_le_right _ _).trans (min_le_right _ _)
  refine ⟨t - η', t + η', by linarith, by linarith, by linarith, by linarith, ?_⟩
  rintro _ ⟨s, hs, rfl⟩
  exact hball (by rw [mem_ball, Real.dist_eq, abs_lt]; constructor <;> linarith [hs.1, hs.2])

set_option linter.longDeclaration false in
/-- **Theorem 11.1, in tree form.** An unbranched finite tree admits no DMP metric. -/
theorem not_hasDMP_of_unbranched (hnb : ∀ v : T, ¬ IsBranchPoint v) : ¬ HasDMP T := by
  intro hDMP
  have hD2 : MidsetsAtMostTwo T := fun p q hpq => (hDMP p q hpq).le
  obtain ⟨γ, hγ, huniv, h0, h1, hOdd⟩ := arc_structure hT hnb
  have hℓ : IsEdge (γ '' Icc 0 1) := hγ.isEdge hT
  have hγne : γ 0 ≠ γ 1 := hγ.arc.ne
  have hI : ∀ t, 0 ≤ t → t ≤ 1 → t ∈ Icc (0 : ℝ) 1 := fun t h h' => ⟨h, h'⟩
  -- a sphere: sites near the two tips
  set D := dist (γ 0) (γ 1)
  have hD : 0 < D := dist_pos.2 hγne
  obtain ⟨ε₀, hε₀, hb0⟩ := Metric.continuous_iff.1 hγ.arc.1 0 (D / 3) (by linarith)
  obtain ⟨ε₁, hε₁, hb1⟩ := Metric.continuous_iff.1 hγ.arc.1 1 (D / 3) (by linarith)
  set ε := min (min ε₀ ε₁) (1 / 2) / 2
  have hε : 0 < ε := by positivity
  have m1 := min_le_left (min ε₀ ε₁) (1 / 2)
  have m2 := min_le_left ε₀ ε₁
  have m3 := min_le_right ε₀ ε₁
  have m4 := min_le_right (min ε₀ ε₁) (1 / 2)
  have hε0 : ε < ε₀ := by simp only [ε]; linarith
  have hε1 : ε < ε₁ := by simp only [ε]; linarith
  have hε2 : ε ≤ 1 / 4 := by simp only [ε]; linarith
  have ha0 : dist (γ ε) (γ 0) < D / 3 :=
    hb0 ε (by rw [Real.dist_eq, sub_zero, abs_of_pos hε]; exact hε0)
  have hb1' : dist (γ (1 - ε)) (γ 1) < D / 3 := hb1 (1 - ε) (by
    rw [Real.dist_eq, show 1 - ε - 1 = -ε by ring, abs_neg, abs_of_pos hε]; exact hε1)
  have hab : γ ε ≠ γ (1 - ε) := fun h => by
    have := hγ.arc.2 (hI ε hε.le (by linarith)) (hI (1 - ε) (by linarith) (by linarith)) h
    linarith
  have hT0 := dist_triangle (γ 0) (γ (1 - ε)) (γ 1)
  have hT1 := dist_triangle (γ 1) (γ ε) (γ 0)
  have hf0 : sgnf (γ ε) (γ (1 - ε)) (γ 0) < 0 := by
    change dist (γ 0) (γ ε) - dist (γ 0) (γ (1 - ε)) < 0
    rw [dist_comm (γ 0) (γ ε)]; rw [dist_comm (γ 1)] at hT1
    linarith [dist_comm (γ (1 - ε)) (γ 1)]
  have hf1 : 0 < sgnf (γ ε) (γ (1 - ε)) (γ 1) := by
    change 0 < dist (γ 1) (γ ε) - dist (γ 1) (γ (1 - ε))
    rw [dist_comm (γ 1) (γ (1 - ε))]
    linarith [dist_comm (γ 0) (γ 1), dist_comm (γ ε) (γ 0), dist_comm (γ 1) (γ 0)]
  have hVall : ∀ u ∈ vertices T, u = γ 0 ∨ u = γ 1 := fun u hu => by
    have : u ∈ γ '' Icc 0 1 ∩ vertices T := ⟨by rw [huniv]; trivial, hu⟩
    rw [hγ.inter_vertices] at this; exact this
  have hstr : IsStrictPair (γ ε) (γ (1 - ε)) := ⟨hab, fun u hu h0' => by
    rcases hVall u hu with rfl | rfl
    · linarith
    · linarith⟩
  have hodd : Odd (oddCount (γ ε) (γ (1 - ε))) := by
    have : {u | u ∈ oddVertices T ∧ sgnf (γ ε) (γ (1 - ε)) u < 0} = {γ 0} := by
      rw [hOdd]; ext u; simp only [mem_ofPred_eq, mem_insert_iff, mem_singleton_iff]
      constructor
      · rintro ⟨rfl | rfl, h⟩
        · rfl
        · linarith
      · rintro rfl; exact ⟨Or.inl rfl, hf0⟩
    unfold oddCount; rw [this, ncard_singleton]; exact odd_one
  have hεV : γ ε ∉ vertices T := hγ.interior ε ⟨hε, by linarith⟩
  have h1εV : γ (1 - ε) ∉ vertices T := hγ.interior (1 - ε) ⟨by linarith, by linarith⟩
  obtain ⟨x, ⟨r, hr, U, V, hU, hV, haU, hbV, -, -, hsph, -⟩, hxV, -⟩ :=
    cor_6_7 hT hDMP hstr hεV h1εV hodd
  obtain ⟨ξ, hξ, rfl⟩ := hγ.mem_Ioo (by rw [huniv]; trivial) hxV
  set Sph := sphere (γ ξ) r
  have hxSph : γ ξ ∉ Sph := fun h => by
    rw [mem_sphere, dist_self] at h; linarith
  -- good points on the two sides of the center
  set GL : ℝ → Prop := fun s => ∃ σ σ', 0 < σ ∧ σ < s ∧ s < σ' ∧ σ' < ξ ∧ γ '' Icc σ σ' ⊆ Sph
  set GR : ℝ → Prop := fun s => ∃ σ' σ, ξ < σ' ∧ σ' < s ∧ s < σ ∧ σ < 1 ∧ γ '' Icc σ' σ ⊆ Sph
  have hγ' : IsEdgeParam fun t => γ (1 - t) := hγ.symm
  have hℓ' : (fun t => γ (1 - t)) '' Icc 0 1 = γ '' Icc 0 1 := by
    rw [image_symm_Icc]; simp only [sub_self, sub_zero]
  -- Step 1: matching to the right
  have step1 : ∀ s, GL s → ∃ s', GR s' ∧ dist (γ 1) (γ s') = dist (γ 1) (γ s) ∧
      dist (γ 0) (γ s) < dist (γ 0) (γ s') := by
    rintro s ⟨σ, σ', hσ, hσs, hsσ', hσ'ξ, hIs⟩
    obtain ⟨-, ⟨hZo, hmatch⟩, ⟨hZsub, hMid⟩⟩ :=
      lemma_7_3 hT hDMP hℓ hγ.arc.1 hγ.arc.2 rfl h1 hσ (hσs.trans hsσ') hσ'ξ hξ.2 hr hIs
    obtain ⟨b, hbZ, hbe⟩ := hmatch (γ s) ⟨s, ⟨hσs, hsσ'⟩, rfl⟩
    obtain ⟨hbSph, ⟨sb, hsb, rfl⟩⟩ := hZsub hbZ
    obtain ⟨σ₁, σ₂, h1', h2', h3', h4', hsub⟩ := good_of_open hγ.arc hZo hsb.1 hsb.2 hbZ
    refine ⟨sb, ⟨σ₁, σ₂, h1', h2', h3', h4', fun z hz => (hZsub (hsub hz)).1⟩, hbe, ?_⟩
    have hM := hMid _ hbZ (γ s) ⟨s, ⟨hσs, hsσ'⟩, rfl⟩ hbe.symm
    have hne : γ s ≠ γ sb := fun h => by
      have := hγ.arc.2 (hI s (by linarith) (by linarith)) (hI sb (by linarith [hsb.1])
        hsb.2.le) h
      linarith [hsb.1]
    have hfc : Continuous fun t => sgnf (γ s) (γ sb) (γ t) := (continuous_sgnf _ _).comp hγ.arc.1
    have hnz : ∀ t ∈ Icc (0 : ℝ) s, (fun t => sgnf (γ s) (γ sb) (γ t)) t ≠ 0 := by
      intro t ht h0'
      have : γ t ∈ midset (γ s) (γ sb) := sgnf_eq_zero_iff.1 h0'
      rw [hM] at this
      rcases this with h | h
      · have := hγ.arc.2 (hI t ht.1 (by linarith [ht.2])) ⟨zero_le_one, le_rfl⟩ h
        linarith [ht.2]
      · rw [mem_singleton_iff] at h
        have := hγ.arc.2 (hI t ht.1 (by linarith [ht.2])) (hI ξ hξ.1.le hξ.2.le) h
        linarith [ht.2]
    have hprod : 0 < sgnf (γ s) (γ sb) (γ 0) * sgnf (γ s) (γ sb) (γ s) :=
      const_sign isPreconnected_Icc hfc.continuousOn hnz 0 ⟨le_rfl, by linarith⟩ s
        ⟨by linarith, le_rfl⟩
    have hfs : sgnf (γ s) (γ sb) (γ s) < 0 := sgnf_left_neg hne
    have hf0' : sgnf (γ s) (γ sb) (γ 0) < 0 := by
      by_contra hc; push Not at hc
      have : sgnf (γ s) (γ sb) (γ 0) * sgnf (γ s) (γ sb) (γ s) ≤ 0 :=
        mul_nonpos_of_nonneg_of_nonpos hc hfs.le
      linarith
    have : dist (γ 0) (γ s) - dist (γ 0) (γ sb) < 0 := hf0'
    linarith
  -- Step 2: matching to the left
  have step2 : ∀ s, GR s → ∃ s', GL s' ∧ dist (γ 0) (γ s') = dist (γ 0) (γ s) := by
    rintro s ⟨σ', σ, hξσ', hσ's, hsσ, hσ1, hIs⟩
    have hIs' : (fun t => γ (1 - t)) '' Icc (1 - σ) (1 - σ') ⊆
        sphere ((fun t => γ (1 - t)) (1 - ξ)) r := by
      rw [image_symm_Icc]; simpa only [sub_sub_cancel, image_subset_iff] using hIs
    obtain ⟨-, ⟨hZo, hmatch⟩, ⟨hZsub, -⟩⟩ :=
      lemma_7_3 hT hDMP (hℓ'.symm ▸ hℓ) hγ'.arc.1 hγ'.arc.2 rfl (by simpa only [sub_self] using h0)
        (σ := 1 - σ) (σ' := 1 - σ') (ξ := 1 - ξ) (by linarith) (by linarith) (by linarith)
        (by linarith [hξ.1]) hr hIs'
    obtain ⟨a', ha'Z, ha'e⟩ := hmatch (γ s) ⟨1 - s, ⟨by linarith, by linarith⟩, by simp⟩
    obtain ⟨-, ⟨t', ht', rfl⟩⟩ := hZsub ha'Z
    obtain ⟨σ₁, σ₂, h1', h2', h3', h4', hsub⟩ := good_of_open hγ'.arc hZo ht'.1 ht'.2 ha'Z
    refine ⟨1 - t', ⟨1 - σ₂, 1 - σ₁, by linarith, by linarith, by linarith, by linarith, ?_⟩,
      by simpa only [sub_self] using ha'e⟩
    intro z hz
    have hz' : z ∈ (fun t => γ (1 - t)) '' Icc σ₁ σ₂ := by
      rw [image_symm_Icc]; exact hz
    have := (hZsub (hsub hz')).1
    exact mem_sphere.2 (by simpa only [sub_sub_cancel, mem_sphere] using this)
  -- a first good point on the left
  have hstart : ∃ s₀, GL s₀ := by
    have hεξ : ε ≠ ξ := fun h => hxSph (by rw [← h]; exact hsph (Or.inl haU))
    rcases lt_or_gt_of_ne hεξ with h | h
    · obtain ⟨σ, σ', h1', h2', h3', h4', hsub⟩ := good_of_open hγ.arc hU.1 hε h haU
      exact ⟨ε, σ, σ', h1', h2', h3', h4', hsub.trans (subset_union_left.trans hsph)⟩
    · obtain ⟨σ', σ, h1', h2', h3', h4', hsub⟩ := good_of_open hγ.arc hV.1
        (show ξ < 1 - ε by linarith) (show 1 - ε < 1 by linarith) hbV
      obtain ⟨s₀, hs₀, -⟩ := step2 (1 - ε)
        ⟨σ', σ, h1', h2', h3', h4', hsub.trans (subset_union_right.trans hsph)⟩
      exact ⟨s₀, hs₀⟩
  obtain ⟨s₀, hs₀⟩ := hstart
  -- the alternating sequences
  choose! gR hgR using step1
  choose! gL hgL using step2
  let seq : ℕ → ℝ := fun n => Nat.rec s₀ (fun _ s => gL (gR s)) n
  have hseqS : ∀ n, seq (n + 1) = gL (gR (seq n)) := fun n => rfl
  have hGL : ∀ n, GL (seq n) := by
    intro n
    induction n with
    | zero => exact hs₀
    | succ n ih => rw [hseqS]; exact (hgL _ (hgR _ ih).1).1
  have hGR : ∀ n, GR (gR (seq n)) := fun n => (hgR _ (hGL n)).1
  have hh1 : ∀ n, dist (γ 1) (γ (gR (seq n))) = dist (γ 1) (γ (seq n)) := fun n =>
    (hgR _ (hGL n)).2.1
  have hlt : ∀ n, dist (γ 0) (γ (seq n)) < dist (γ 0) (γ (gR (seq n))) := fun n =>
    (hgR _ (hGL n)).2.2
  have hstepA : ∀ n, dist (γ 0) (γ (seq (n + 1))) = dist (γ 0) (γ (gR (seq n))) := fun n => by
    rw [hseqS]; exact (hgL _ (hGR n)).2
  -- `A_n = h_0(a_n)` increases to a limit
  set A : ℕ → ℝ := fun n => dist (γ 0) (γ (seq n))
  have hAmono : Monotone A := monotone_nat_of_le_succ fun n => by
    change dist (γ 0) (γ (seq n)) ≤ dist (γ 0) (γ (seq (n + 1)))
    rw [hstepA]; exact (hlt n).le
  have hAbdd : BddAbove (range A) := by
    obtain ⟨M, hM⟩ := isCompact_univ.bddAbove_image
      (f := fun z : T => dist (γ 0) z) (continuous_const.dist continuous_id).continuousOn
    exact ⟨M, by rintro _ ⟨n, rfl⟩; exact hM ⟨γ (seq n), trivial, rfl⟩⟩
  have hAconv := tendsto_atTop_ciSup hAmono hAbdd
  have hdiff : Tendsto (fun n => dist (γ 0) (γ (gR (seq n))) - dist (γ 0) (γ (seq n))) atTop
      (𝓝 0) := by
    have h1 : Tendsto (fun n => A (n + 1)) atTop (𝓝 (⨆ n, A n)) :=
      hAconv.comp (tendsto_add_atTop_nat 1)
    have := h1.sub hAconv
    rw [sub_self] at this
    refine this.congr fun n => ?_
    change dist (γ 0) (γ (seq (n + 1))) - dist (γ 0) (γ (seq n)) = _
    rw [hstepA]
  -- a convergent subsequence of pairs
  obtain ⟨⟨a₀, b₀⟩, -, φ, hφ, hlim⟩ := isCompact_univ.tendsto_subseq
    (x := fun n => (γ (seq n), γ (gR (seq n)))) (fun n => trivial)
  have hla : Tendsto (fun n => γ (seq (φ n))) atTop (𝓝 a₀) :=
    (continuous_fst.tendsto _).comp hlim
  have hlb : Tendsto (fun n => γ (gR (seq (φ n)))) atTop (𝓝 b₀) :=
    (continuous_snd.tendsto _).comp hlim
  have hSc : IsClosed Sph := isClosed_sphere
  have haS : ∀ n, γ (seq n) ∈ Sph := fun n => by
    obtain ⟨σ, σ', _, h2', h3', _, hsub⟩ := hGL n
    exact hsub ⟨seq n, ⟨h2'.le, h3'.le⟩, rfl⟩
  have hbS : ∀ n, γ (gR (seq n)) ∈ Sph := fun n => by
    obtain ⟨σ', σ, _, h2', h3', _, hsub⟩ := hGR n
    exact hsub ⟨gR (seq n), ⟨h2'.le, h3'.le⟩, rfl⟩
  have haL : ∀ n, γ (seq n) ∈ γ '' Icc 0 ξ := fun n => by
    obtain ⟨σ, σ', h1', h2', h3', h4', _⟩ := hGL n
    exact ⟨seq n, ⟨by linarith, by linarith⟩, rfl⟩
  have hbR : ∀ n, γ (gR (seq n)) ∈ γ '' Icc ξ 1 := fun n => by
    obtain ⟨σ', σ, h1', h2', h3', h4', _⟩ := hGR n
    exact ⟨gR (seq n), ⟨by linarith, by linarith⟩, rfl⟩
  have ha₀S : a₀ ∈ Sph := hSc.mem_of_tendsto hla (Eventually.of_forall fun n => haS _)
  have hb₀S : b₀ ∈ Sph := hSc.mem_of_tendsto hlb (Eventually.of_forall fun n => hbS _)
  have ha₀L : a₀ ∈ γ '' Icc 0 ξ := hγ.arc.isCompact_image.isClosed.mem_of_tendsto hla
    (Eventually.of_forall fun n => haL _)
  have hb₀R : b₀ ∈ γ '' Icc ξ 1 := hγ.arc.isCompact_image.isClosed.mem_of_tendsto hlb
    (Eventually.of_forall fun n => hbR _)
  obtain ⟨ta, hta, rfl⟩ := ha₀L
  obtain ⟨tb, htb, rfl⟩ := hb₀R
  have hta' : ta < ξ := lt_of_le_of_ne hta.2 fun h => hxSph (by rw [← h]; exact ha₀S)
  have htb' : ξ < tb := lt_of_le_of_ne htb.1 fun h => hxSph (by rw [h]; exact hb₀S)
  have hab₀ : γ ta ≠ γ tb := fun h => by
    have := hγ.arc.2 (hI ta hta.1 (by linarith [hξ.2])) (hI tb (by linarith [hξ.1]) htb.2) h
    linarith
  -- the limiting pair is equidistant from `0`, `x` and `1`
  have e1 : dist (γ 1) (γ ta) = dist (γ 1) (γ tb) := by
    have h₁ : Tendsto (fun n => dist (γ 1) (γ (seq (φ n)))) atTop (𝓝 (dist (γ 1) (γ ta))) :=
      tendsto_const_nhds.dist hla
    have h₂ : Tendsto (fun n => dist (γ 1) (γ (seq (φ n)))) atTop (𝓝 (dist (γ 1) (γ tb))) :=
      (tendsto_const_nhds.dist hlb).congr fun n => hh1 _
    exact tendsto_nhds_unique h₁ h₂
  have e0 : dist (γ 0) (γ ta) = dist (γ 0) (γ tb) := by
    have h₁ : Tendsto (fun n => dist (γ 0) (γ (gR (seq (φ n)))) - dist (γ 0) (γ (seq (φ n))))
        atTop (𝓝 (dist (γ 0) (γ tb) - dist (γ 0) (γ ta))) :=
      (tendsto_const_nhds.dist hlb).sub (tendsto_const_nhds.dist hla)
    have h₂ := tendsto_nhds_unique h₁ (hdiff.comp hφ.tendsto_atTop)
    linarith
  have ex : dist (γ ξ) (γ ta) = dist (γ ξ) (γ tb) := by
    rw [mem_sphere, dist_comm] at ha₀S hb₀S; rw [ha₀S, hb₀S]
  have h0ξ : γ 0 ≠ γ ξ := fun h => by
    have := hγ.arc.2 ⟨le_rfl, zero_le_one⟩ (hI ξ hξ.1.le hξ.2.le) h; linarith [hξ.1]
  have h1ξ : γ 1 ≠ γ ξ := fun h => by
    have := hγ.arc.2 ⟨zero_le_one, le_rfl⟩ (hI ξ hξ.1.le hξ.2.le) h; linarith [hξ.2]
  exact false_of_three hab₀ hD2 (three_le_encard_midset (x := γ 0) (y := γ 1) (z := γ ξ) e0 e1 ex
    hγne h0ξ h1ξ)

end TopologyByExample.DoubleMidset

end
end _Consolidated_005

-- Source: DoubleMidset/Main.lean
section _Consolidated_006

/-!
# Proofs of the main theorems (Section 12)

* `theorem_B`: no finite tree admits a compatible metric with the DMP;
* `theorem_A`: a nondegenerate compact connected metric space with the DMP is homeomorphic to
  the circle;
* `circle_hasDMP`: the unit circle with the Euclidean metric has the DMP;
* `theorem_A_iff`: a nondegenerate metrizable continuum admits a compatible metric with the DMP
  if and only if it is a simple closed curve.

## Provenance

Adapted from Lucas Alves de Almeida, *The Double Midset Conjecture for Metric Continua*
(preprint, Zenodo doi:10.5281/zenodo.24447758, Palomar `PALOMAR-2026-11-22-000025` v1),
repository https://github.com/LucasAlves8Sp/Double-midset-conjecture-for-metric-continua,
commit `b675cf4ad3986e7ae48e7bebefa9d78e93b98d39`,
file `lean/DoubleMidset/Main.lean`, released under the Apache License 2.0.
Changes: ported from Lean `v4.35.0-rc2` and Mathlib `v4.35.0-rc2` to this repository's pinned Lean
and Mathlib; namespace `DoubleMidset` moved to `TopologyByExample.DoubleMidset`; `push_neg`
updated to `push Not`; goal-changing `show` replaced by `change`; `haveI`/`letI` replaced by
`have`/`let`; long lines wrapped to 100 columns; no statement of the paper changed.

Per the upstream `AI_DISCLOSURE.md`, the upstream Lean code was written by Claude Opus 5.5 at the
request of Lucas Alves de Almeida (the mathematical proof and paper were developed with extensive
assistance from Claude Opus 5.5, ChatGPT Astra 6.2, and ChatGPT Sol 6.1). This port was made by
Antigravity (Google's AI model) working under the direction of David R. MacIver, following Lucas
Wiman's (`lucaswiman`) identification of the formalization; the upstream author has not reviewed
this port.
-/

@[expose] public section

open Set Topology Function Metric Filter

namespace TopologyByExample.DoubleMidset

universe u

/-- **Theorem B.** No finite tree admits a compatible metric with the double midset
property. -/
theorem theorem_B {X : Type u} [MetricSpace X] (hX : IsFiniteTree X) : ¬ HasDMP X := by
  obtain ⟨⟨⟨hc, hconn, hnt, -⟩, hlc, hD⟩, hBf, hBo⟩ := hX
  have hT : TreeHyp X := ⟨hD, hBf, hBo⟩
  by_cases hbr : ∃ v : X, IsBranchPoint v
  · exact not_hasDMP_of_branched hT hbr
  · push Not at hbr
    exact not_hasDMP_of_unbranched hT hbr

/-- **Theorem A.** Let `(X, d)` be a nondegenerate compact connected metric space. If
`|M(a, b)| = 2` for all distinct `a, b ∈ X`, then `X` is homeomorphic to `S¹`. -/
theorem theorem_A {X : Type u} [MetricSpace X] [CompactSpace X] [ConnectedSpace X]
    [Nontrivial X] (h : HasDMP X) : Nonempty (X ≃ₜ Circle) := by
  rcases cor_3_4 h with h' | h'
  · exact h'
  · exact absurd h (theorem_B (cor_4_6 h' fun a b hab => (h a b hab).le))

theorem norm_sq_eq_re_im (z : ℂ) : ‖z‖ ^ 2 = z.re ^ 2 + z.im ^ 2 := by
  rw [Complex.sq_norm, Complex.normSq_apply]; ring

theorem circle_dist (z a : Circle) : dist z a = ‖(z : ℂ) - a‖ := by
  rw [← Complex.dist_eq]; rfl

theorem circle_unit (z : Circle) : (z : ℂ).re ^ 2 + (z : ℂ).im ^ 2 = 1 := by
  rw [← norm_sq_eq_re_im, Circle.norm_coe, one_pow]

theorem circle_dist_eq_iff (z a b : Circle) :
    dist z a = dist z b ↔
      (z : ℂ).re * ((a : ℂ).re - (b : ℂ).re) + (z : ℂ).im * ((a : ℂ).im - (b : ℂ).im) = 0 := by
  rw [circle_dist, circle_dist, ← pow_left_inj₀ (norm_nonneg _) (norm_nonneg _) two_ne_zero,
    norm_sq_eq_re_im, norm_sq_eq_re_im]
  have hz := circle_unit z
  have ha := circle_unit a
  have hb := circle_unit b
  simp only [Complex.sub_re, Complex.sub_im]
  constructor <;> intro h <;> nlinarith

/-- The unit circle with the Euclidean metric has the double midset property: for distinct
`a, b`, the midset is the intersection of the circle with the perpendicular bisector of `ab`, a
line through the center. -/
theorem circle_hasDMP : HasDMP Circle := by
  intro a b hab
  have hA := circle_unit a
  have hB := circle_unit b
  set w1 := (a : ℂ).re - (b : ℂ).re
  set w2 := (a : ℂ).im - (b : ℂ).im
  have hw : 0 < w1 ^ 2 + w2 ^ 2 := by
    by_contra h
    push Not at h
    have h1 : w1 = 0 := by nlinarith [sq_nonneg w1, sq_nonneg w2]
    have h2 : w2 = 0 := by nlinarith [sq_nonneg w1, sq_nonneg w2]
    exact hab (Circle.ext (Complex.ext (by simp only [w1] at h1; linarith)
      (by simp only [w2] at h2; linarith)))
  set n := Real.sqrt (w1 ^ 2 + w2 ^ 2)
  have hn : 0 < n := Real.sqrt_pos.2 hw
  have hn2 : n ^ 2 = w1 ^ 2 + w2 ^ 2 := Real.sq_sqrt hw.le
  set p : ℂ := ⟨-w2 / n, w1 / n⟩
  have hp : ‖p‖ = 1 := by
    have hsq : ‖p‖ ^ 2 = 1 ^ 2 := by
      rw [norm_sq_eq_re_im, one_pow]
      change (-w2 / n) ^ 2 + (w1 / n) ^ 2 = 1
      rw [div_pow, div_pow, neg_sq, ← add_div, add_comm, ← hn2, div_self (by positivity)]
    exact (pow_left_inj₀ (norm_nonneg _) zero_le_one two_ne_zero).1 hsq
  set P : Circle := ⟨p, mem_sphere_zero_iff_norm.2 hp⟩
  have hPre : (P : ℂ).re = -w2 / n := rfl
  have hPim : (P : ℂ).im = w1 / n := rfl
  have hPne : P ≠ -P := by
    intro h
    have h1 : (P : ℂ) = -(P : ℂ) := by rw [← Circle.coe_neg, ← h]
    have h0 : (P : ℂ) = 0 := by linear_combination h1 / 2
    have := Circle.norm_coe P
    rw [h0, norm_zero] at this
    exact zero_ne_one this
  have hM : midset a b = {P, -P} := by
    ext z
    change dist z a = dist z b ↔ _
    rw [circle_dist_eq_iff, mem_insert_iff, mem_singleton_iff]
    have hZ := circle_unit z
    constructor
    · intro h
      set x := (z : ℂ).re
      set y := (z : ℂ).im
      have hs2 : (y * w1 - x * w2) ^ 2 = n ^ 2 := by
        rw [hn2]; linear_combination (w1 ^ 2 + w2 ^ 2) * hZ - (x * w1 + y * w2) * h
      have hx : x * n ^ 2 = -w2 * (y * w1 - x * w2) := by
        rw [hn2]; linear_combination w1 * h
      have hy : y * n ^ 2 = w1 * (y * w1 - x * w2) := by
        rw [hn2]; linear_combination w2 * h
      have hsn : (y * w1 - x * w2 - n) * (y * w1 - x * w2 + n) = 0 := by
        linear_combination hs2
      rcases mul_eq_zero.1 hsn with hs | hs
      · left
        have hs' : y * w1 - x * w2 = n := by linarith
        rw [hs'] at hx hy
        apply Circle.ext; apply Complex.ext
        · change x = -w2 / n
          rw [eq_div_iff hn.ne']
          have : (x * n + w2) * n = 0 := by linear_combination hx
          rcases mul_eq_zero.1 this with h1 | h1
          · linarith
          · exact absurd h1 hn.ne'
        · change y = w1 / n
          rw [eq_div_iff hn.ne']
          have : (y * n - w1) * n = 0 := by linear_combination hy
          rcases mul_eq_zero.1 this with h1 | h1
          · linarith
          · exact absurd h1 hn.ne'
      · right
        have hs' : y * w1 - x * w2 = -n := by linarith
        rw [hs'] at hx hy
        apply Circle.ext; apply Complex.ext
        · change x = -(-w2 / n)
          rw [neg_div, neg_neg, eq_div_iff hn.ne']
          have : (x * n - w2) * n = 0 := by linear_combination hx
          rcases mul_eq_zero.1 this with h1 | h1
          · linarith
          · exact absurd h1 hn.ne'
        · change y = -(w1 / n)
          rw [← neg_div, eq_div_iff hn.ne']
          have : (y * n + w1) * n = 0 := by linear_combination hy
          rcases mul_eq_zero.1 this with h1 | h1
          · linarith
          · exact absurd h1 hn.ne'
    · rintro (rfl | rfl)
      · rw [hPre, hPim]; ring
      · rw [Circle.coe_neg, Complex.neg_re, Complex.neg_im, hPre, hPim]; ring
  rw [hM, encard_pair hPne]

/-- **Theorem A (converse and characterization).** A nondegenerate metrizable continuum admits
a compatible metric with the double midset property if and only if it is a simple closed
curve. -/
theorem theorem_A_iff {X : Type u} [t : TopologicalSpace X] (hX : IsContinuum X) :
    (∃ m : MetricSpace X, m.toUniformSpace.toTopologicalSpace = t ∧ @HasDMP X m) ↔
      Nonempty (X ≃ₜ Circle) := by
  constructor
  · rintro ⟨m, rfl, hd⟩
    obtain ⟨hc, hconn, hnt, -⟩ := hX
    exact @theorem_A X m hc hconn hnt hd
  · rintro ⟨e⟩
    let m : MetricSpace X := MetricSpace.induced e e.injective inferInstance
    refine ⟨m, ?_, ?_⟩
    · rw [e.isInducing.eq_induced]; rfl
    · intro a b hab
      change (e ⁻¹' midset (e a) (e b)).encard = 2
      rw [← e.injective.encard_image, image_preimage_eq _ e.surjective]
      exact circle_hasDMP (e a) (e b) (e.injective.ne hab)

end TopologyByExample.DoubleMidset

end
end _Consolidated_006
