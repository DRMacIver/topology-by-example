/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RudinManifoldStrips

/-!
# The recursive charts of Rudin’s first manifold

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.RudinManifold


open Panel Req

/-- The inductively available data at a single abscissa. -/
structure Chart (a : I) where
  /-- The family of vertical parametrisations. -/
  p : Panel
  /-- Regularity in the collapsed coordinates. -/
  good : Good p
  /-- At the centre, use the entire lower fibre with unchanged coordinate. -/
  anchor : p a = (true, id)

/-- A chart honours a requirement if the prescribed points are hit at the midpoint. -/
def Hits (p : Panel) (r : Req) : Prop :=
  ∃ w : Witness r, ∀ n, (p (w.d n).1).1 = r.kind ∧ (p (w.d n).1).2 mid = (w.d n).2

/-- The local parametrisation is inherited through a vertical order isomorphism. -/
def Inherits (p q : Panel) (x : I) : Prop :=
  ∃ e : I ≃o I, p =ᶠ[𝓝 x] reparam q e

/-- Changes of vertical coordinate compose on a common neighbourhood. -/
theorem Inherits.trans {p q s : Panel} {x : I} (h : Inherits p q x) (h' : Inherits q s x) :
    Inherits p s x := by
  obtain ⟨e, he⟩ := h
  obtain ⟨f, hf⟩ := h'
  refine ⟨e.trans f, ?_⟩
  filter_upwards [he, hf] with t ht ht'
  rw [ht]
  unfold reparam
  rw [ht']
  rfl

private theorem upper_panel (v : I) (n : ℕ) (h : v.val < bound (n + 1)) :
    ∃ p : Panel, Good p ∧ (∀ x, (p x).1 = false ∧ (p x).2 mid = v) ∧
      ∀ x y, level p x y < bound n := by
  have hh : bound (n + 1) = bound n * (1 / 2) := pow_succ _ _
  have hv := v.property.1
  have hm (y : I) : 0 < v.val * (y.val + 1 / 2) ∧ v.val * (y.val + 1 / 2) < bound n := by
    have hy := y.property.1
    exact ⟨by positivity, by nlinarith [y.property.2]⟩
  let g : I → I := fun y ↦ ⟨_, (hm y).1, (hm y).2.trans_le (bound_le n)⟩
  let p : Panel := fun _ ↦ (false, g)
  refine ⟨p, ?_, fun _ ↦ ⟨rfl, Subtype.ext (by norm_num [p, g, mid])⟩, fun _ y ↦ (hm y).2⟩
  refine ⟨fun _ y z hy ↦ mul_lt_mul_of_pos_left
    (add_lt_add_left (show y.val < z.val from hy) _) hv, ?_, ?_, ?_⟩
  · simp [supp, p]
  · simp only [level, p, g, Bool.false_eq_true, ↓reduceIte]
    fun_prop
  · simp [supp, p]


private theorem lower_strips {r : Req} (w : Witness r) (c : ∀ n, Chart (w.d n).1) :
    ∃ s : Strips r.tag, ∀ n, (w.d n).1 ∈ Icc (s.l n) (s.r n) ∧
      s.p n = reparam (c n).p (changeHeight (w.d n).2) := by
  let z (n : ℕ) := (w.d n).1
  let p (n : ℕ) := reparam (c n).p (changeHeight (w.d n).2)
  have good (n) : Good (p n) := (c n).good.reparam_good _
  have small (n) : {t | ∀ y, level (p n) t y < bound n} ∈ 𝓝 (z n) := by
    apply (good n).thin _ _ _ (bound_pos n)
    simp [supp, p, z, reparam, (c n).anchor]
  choose u v hu hv using fun n ↦ mem_nhds_iff_exists_Ioo_subset.mp (small n)
  have hz (n : ℕ) : z n < z (n + 1) := w.inc (Nat.lt_succ_self n)
  choose b hb hb' using fun n ↦ (good n).gap (lt_min (hu n).2 (hz n))
  have hb₁ (n) : z n < b n := (hb n).1
  have hb₂ (n) : b n < z (n + 1) := (hb n).2.trans_le (min_le_right _ _)
  have ex (n : ℕ) :
      ∃ a ∈ Ioo (u n) (z n), (p n a).1 = false ∧ ∀ m, n = m + 1 → b m < a := by
    cases n with
    | zero =>
      obtain ⟨a, ha, ha'⟩ := (good 0).gap (hu 0).1
      exact ⟨a, ha, ha', by simp⟩
    | succ n =>
      obtain ⟨a, ha, ha'⟩ := (good (n + 1)).gap (max_lt (hu (n + 1)).1 (hb₂ n))
      refine ⟨a, ⟨(le_max_left _ _).trans_lt ha.1, ha.2⟩, ha', fun m hm ↦ ?_⟩
      cases Nat.succ.inj hm
      exact (le_max_right _ _).trans_lt ha.1
  choose a ha ha' hg using ex
  have hlim : Tendsto b atTop (𝓝 r.tag) := tendsto_of_tendsto_of_tendsto_of_le_of_le
    w.lim tendsto_const_nhds (fun n ↦ (hb₁ n).le) (fun n ↦ ((hb₂ n).trans (w.lt _)).le)
  have hs (n) (x) (hx : x ∈ Icc (a n) (b n)) (y) : level (p n) x y < bound n :=
    hv n ⟨(ha n).1.trans_le hx.1,
      hx.2.trans_lt ((hb n).2.trans_le (min_le_left _ _))⟩ y
  exact ⟨⟨p, a, b, good, fun n ↦ ((ha n).2.trans (hb₁ n)).le,
    fun n ↦ hg _ n rfl, fun n ↦ (hb₂ n).trans (w.lt _), hlim, ha', hb', hs⟩,
    fun n ↦ ⟨⟨(ha n).2.le, (hb₁ n).le⟩, rfl⟩⟩

/-- The successor step of the chart construction. -/
theorem next_chart (a : I) (old : ∀ b, Prior b a → Chart b) :
    ∃ c : Chart a, (∀ r : Req, r.tag = a → Hits c.p r) ∧
      ∀ x ∈ supp c.p, x ≠ a → ∃ b, ∃ h : Prior b a, Inherits c.p (old b h).p x := by
  by_cases h : ∃ r, tag r = a
  · obtain ⟨r, rfl⟩ := h
    obtain ⟨w⟩ := witness_exists r
    suffices ∃ c : Chart r.tag, Hits c.p r ∧ ∀ x ∈ supp c.p, x ≠ r.tag →
        ∃ b, ∃ h : Prior b r.tag, Inherits c.p (old b h).p x by
      obtain ⟨c, hc, ht⟩ := this
      exact ⟨c, fun s hs ↦ (tag_inj hs).symm ▸ hc, ht⟩
    cases hk : r.kind with
    | false =>
      have h₁ (n) : (w.d n).2.val < bound (n + 1) := by
        simpa [place, hk] using w.height n
      choose p hp he hh using fun n ↦ upper_panel _ n (h₁ n)
      let z (n : ℕ) := (w.d n).1
      let s : Strips r.tag := ⟨p, z, z, hp, fun _ ↦ le_rfl, fun n ↦ w.inc (Nat.lt_succ_self n),
        w.lt, w.lim, fun _ ↦ (he _ _).1, fun _ ↦ (he _ _).1, fun n x _ ↦ hh n x⟩
      refine ⟨⟨s.assemble, s.assemble_good, s.anchor⟩, ⟨w, fun n ↦ ?_⟩, ?_⟩
      · have hz : s.assemble (w.d n).1 = p n (w.d n).1 :=
          s.assemble_strip (n := n) ⟨le_rfl, le_rfl⟩
        simp only [hz, hk]
        exact he _ _
      · intro x hx hn
        obtain ⟨n, hn, -⟩ := s.lower hx hn
        exact (Bool.false_ne_true ((he n x).1.symm.trans hn)).elim
    | true =>
      let c (n) := old _ (w.prior n)
      obtain ⟨s, hs⟩ := lower_strips w c
      refine ⟨⟨s.assemble, s.assemble_good, s.anchor⟩, ⟨w, fun n ↦ ?_⟩, ?_⟩
      · change (s.assemble _).1 = _ ∧ (s.assemble _).2 _ = _
        rw [s.assemble_strip (hs n).1, (hs n).2]
        simp [reparam, hk, (c n).anchor, changeHeight_mid]
      · intro x hx hn
        obtain ⟨n, -, he⟩ := s.lower hx hn
        rw [(hs n).2] at he
        exact ⟨_, w.prior n, _, he⟩
  · refine ⟨⟨basic a, basic_good a, basic_at a⟩, fun r hr ↦ (h ⟨r, hr⟩).elim, ?_⟩
    intro x hx hn
    change x ∈ supp (basic a) at hx
    simp [supp, basic, hn] at hx

/-- The charts of the manifold. -/
def chart : ∀ a, Chart a :=
  prior_wf.fix fun a old ↦ (next_chart a old).choose

private theorem chart_spec (a : I) :
    (∀ r : Req, r.tag = a → Hits (chart a).p r) ∧
    ∀ x ∈ supp (chart a).p, x ≠ a →
      ∃ b, ∃ _ : Prior b a, Inherits (chart a).p (chart b).p x := by
  have he : chart a = (next_chart a fun b _ ↦ chart b).choose := by
    rw [chart, WellFounded.fix_eq]
  rw [he]
  exact (next_chart a fun b _ ↦ chart b).choose_spec

/-- The stage tagged by a requirement fulfils it. -/
theorem hits (r : Req) : Hits (chart r.tag).p r := (chart_spec _).1 _ rfl

/-- At every lower fibre, the parametrisation agrees locally with the chart
centred there, up to a fixed vertical change of coordinate. -/
theorem inherits (a x : I) (h : x ∈ supp (chart a).p) :
    Inherits (chart a).p (chart x).p x := by
  induction a using prior_wf.induction with
  | h a ih =>
    by_cases he : x = a
    · subst x
      exact ⟨OrderIso.refl _, EventuallyEq.rfl⟩
    obtain ⟨b, hb, e⟩ := (chart_spec a).2 x h he
    apply e.trans
    apply ih b hb
    obtain ⟨f, hf⟩ := e
    change ((chart a).p x).1 = true at h
    rw [hf.eq_of_nhds] at h
    exact h

end TopologyByExample.RudinManifold
