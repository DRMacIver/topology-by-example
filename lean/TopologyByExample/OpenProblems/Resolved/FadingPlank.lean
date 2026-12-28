/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.OmegaOne

import Mathlib.Topology.Algebra.Order.LiminfLimsup
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Topology.MetricSpace.HausdorffAlexandroff
import Mathlib.Topology.UnitInterval
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.SparseTwin012

/-!
# A compactification by the unit interval in which clopen sets have trivial traces

Let `q` be a continuous map of the Cantor set onto the unit interval. In the product of two copies
of `ω₁ + 1` with the set of all pairs `(u, v)` with `q u = q v` we forget the point `u` if the
first ordinal is `ω₁`, and the point `v` if the second ordinal is `ω₁`, but we keep the common
value `q u`. The resulting compact Hausdorff space contains the unit interval as the set of the
points for which both ordinals are `ω₁`. The complement of the unit interval is dense,
zero-dimensional and countably compact. If `V` is an open set of the compact space and the boundary
of `V` is contained in the unit interval, then either `V` misses the unit interval or the closure
of `V` contains it. Indeed, by the usual interleaving argument for `ω₁ × ω₁`, the set `V`
determines a clopen subset of the unit interval.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.FadingPlank

/-- The ordinals up to `ω₁`. -/
private abbrev A : Type := WithTop OmegaOne

private instance : CompactSpace A := compactSpace_withTop_of_wellFoundedLT

/-- The Cantor set. -/
private abbrev Z : Type := ℕ → Bool

private theorem tendsto_coe : Tendsto ((↑) : OmegaOne → A) atTop (𝓝 ⊤) := by
  refine tendsto_order.mpr ⟨fun x hx => ?_, fun x hx => absurd hx not_top_lt⟩
  obtain ⟨y, rfl⟩ := WithTop.ne_top_iff_exists.mp hx.ne
  filter_upwards [eventually_gt_atTop y] with z hz using WithTop.coe_lt_coe.mpr hz

private theorem continuous_coe : Continuous ((↑) : OmegaOne → A) := WithTop.continuous_coe

/-- The interleaving argument. -/
private theorem interleave {W₁ W₂ : Set (A × A)} (h₁ : IsOpen W₁) (h₂ : IsOpen W₂)
    (hd : Disjoint W₁ W₂) (hc : ∀ p : A × A, p ≠ (⊤, ⊤) → p ∈ W₁ ∨ p ∈ W₂)
    (ha : ∃ᶠ a : OmegaOne in atTop, ((a : A), (⊤ : A)) ∈ W₁)
    (hb : ∃ᶠ b : OmegaOne in atTop, ((⊤ : A), (b : A)) ∈ W₂) : False := by
  have step (b : {b : OmegaOne // ((⊤ : A), (b : A)) ∈ W₂}) :
      ∃ (a : OmegaOne) (b' : {b : OmegaOne // ((⊤ : A), (b : A)) ∈ W₂}),
        b.val < a ∧ a < b'.val ∧ ((a : A), (b.val : A)) ∈ W₂ ∧ ((a : A), (b'.val : A)) ∈ W₁ := by
    have h3 : ∀ᶠ a : OmegaOne in atTop, ((a : A), (b.val : A)) ∈ W₂ :=
      (tendsto_coe.prodMk_nhds tendsto_const_nhds).eventually (h₂.mem_nhds b.property)
    obtain ⟨a, ha1, ha2, ha3⟩ := (ha.and_eventually (h3.and (eventually_gt_atTop b.val))).exists
    have h4 : ∀ᶠ c : OmegaOne in atTop, ((a : A), (c : A)) ∈ W₁ :=
      (tendsto_const_nhds.prodMk_nhds tendsto_coe).eventually (h₁.mem_nhds ha1)
    obtain ⟨c, hc1, hc2, hc3⟩ := (hb.and_eventually (h4.and (eventually_gt_atTop a))).exists
    exact ⟨a, ⟨c, hc1⟩, ha3, hc3, ha2, hc2⟩
  choose f g h3 h4 h5 h6 using step
  obtain ⟨b₀, hb₀⟩ := hb.exists
  let b (n : ℕ) : {b : OmegaOne // ((⊤ : A), (b : A)) ∈ W₂} := g^[n] ⟨b₀, hb₀⟩
  have hbs (n : ℕ) : b (n + 1) = g (b n) := iterate_succ_apply' g n _
  have hmono : StrictMono fun n => (b n).val := strictMono_nat_of_lt_succ fun n => by
    rw [hbs]
    exact (h3 _).trans (h4 _)
  have hbdd := OmegaOne.bddAbove_of_countable (countable_range fun n => (b n).val)
  have hlim := tendsto_atTop_ciSup hmono.monotone hbdd
  set δ : OmegaOne := ⨆ n, (b n).val
  have hlim' : Tendsto (fun n => (b (n + 1)).val) atTop (𝓝 δ) :=
    hlim.comp (tendsto_add_atTop_nat 1)
  have hlimf : Tendsto (fun n => f (b n)) atTop (𝓝 δ) :=
    tendsto_of_tendsto_of_tendsto_of_le_of_le hlim hlim' (fun n => (h3 _).le) fun n => by
      dsimp only
      rw [hbs]
      exact (h4 _).le
  have h7 := ((continuous_coe.tendsto _).comp hlimf).prodMk_nhds
    ((continuous_coe.tendsto _).comp hlim)
  have h8 := ((continuous_coe.tendsto _).comp hlimf).prodMk_nhds
    ((continuous_coe.tendsto _).comp hlim')
  rcases hc ((δ : A), (δ : A)) (by simp) with h | h
  · obtain ⟨n, hn⟩ := (h7.eventually (h₁.mem_nhds h)).exists
    exact disjoint_left.mp hd hn (h5 (b n))
  · obtain ⟨n, hn⟩ := (h8.eventually (h₂.mem_nhds h)).exists
    refine disjoint_left.mp hd (h6 (b n)) ?_
    rw [← hbs]
    exact hn

/-- The point of the Cantor set, as long as the ordinal is less than `ω₁`. -/
private noncomputable def fade (a : A) (u : Z) (α : OmegaOne) (n : ℕ) : Bool := by
  classical
  exact decide (a ≤ α) && u n

private theorem isClopen_le (α : OmegaOne) : IsClopen {a : A | a ≤ α} := by
  refine ⟨isClosed_Iic, ?_⟩
  have h : {a : A | a ≤ α} = Iio ((Order.succ α : OmegaOne) : A) := by
    ext a
    induction a using WithTop.recTopCoe with
    | top => simp
    | coe a => simp
  rw [h]
  exact isOpen_Iio

private theorem continuous_fade : Continuous fun p : A × Z => fade p.1 p.2 := by
  classical
  refine continuous_pi fun α => continuous_pi fun n => ?_
  have h : Continuous fun a : A => decide (a ≤ α) := by
    refine (continuous_bool_rng true).mpr ?_
    convert isClopen_le α using 1
    ext a
    simp
  have h1 : Continuous fun p : Bool × Bool => p.1 && p.2 := continuous_of_discreteTopology
  exact h1.comp ((h.comp continuous_fst).prodMk ((continuous_apply n).comp continuous_snd))

private theorem fade_top (u : Z) : fade ⊤ u = fun _ _ => false := by
  ext α n
  simp [fade]

private theorem fade_injective {a : A} (ha : a ≠ ⊤) {u v : Z} (h : fade a u = fade a v) :
    u = v := by
  obtain ⟨α, rfl⟩ := WithTop.ne_top_iff_exists.mp ha
  ext1 n
  have h1 := congrFun (congrFun h α) n
  simpa [fade] using h1

/-- The product that contains the compact space. -/
private abbrev Amb : Type :=
  A × A × (OmegaOne → ℕ → Bool) × (OmegaOne → ℕ → Bool) × unitInterval

section Space

variable (q : (ℕ → Bool) → unitInterval)

/-- The map that forgets points of the Cantor set. -/
private noncomputable def emb (p : A × A × Z × Z) : Amb :=
  (p.1, p.2.1, fade p.1 p.2.2.1, fade p.2.1 p.2.2.2, q p.2.2.1)

/-- The compact space. -/
private noncomputable def spc : Set Amb := emb q '' {p | q p.2.2.1 = q p.2.2.2}

variable {q}

private theorem continuous_emb (hq : Continuous q) : Continuous (emb q) := by
  have h1 : Continuous fun p : A × A × Z × Z => fade p.1 p.2.2.1 :=
    continuous_fade.comp (f := fun p : A × A × Z × Z => (p.1, p.2.2.1)) (by fun_prop)
  have h2 : Continuous fun p : A × A × Z × Z => fade p.2.1 p.2.2.2 :=
    continuous_fade.comp (f := fun p : A × A × Z × Z => (p.2.1, p.2.2.2)) (by fun_prop)
  unfold emb
  fun_prop

/-- The points of the compact space. -/
private noncomputable def pt (a b : A) {u v : Z} (h : q u = q v) : spc q :=
  ⟨emb q (a, b, u, v), _, h, rfl⟩

private theorem exists_pt (l : spc q) : ∃ (a b : A) (u v : Z) (h : q u = q v), l = pt a b h := by
  obtain ⟨_, ⟨a, b, u, v⟩, h, rfl⟩ := l
  exact ⟨a, b, u, v, h, rfl⟩

/-- The unit interval in the compact space. -/
private def rem (q : Z → unitInterval) : Set (spc q) := {l | l.val.1 = ⊤ ∧ l.val.2.1 = ⊤}

private theorem pt_mem_rem {a b : A} {u v : Z} (h : q u = q v) :
    pt a b h ∈ rem q ↔ a = ⊤ ∧ b = ⊤ := Iff.rfl

private theorem pt_top_right (a : A) {u v : Z} (h : q u = q v) :
    pt a ⊤ h = pt a ⊤ (rfl : q u = q u) :=
  Subtype.ext (by simp [pt, emb, fade_top])

private theorem pt_top_left (b : A) {u v : Z} (h : q u = q v) :
    pt ⊤ b h = pt ⊤ b (rfl : q v = q v) :=
  Subtype.ext (by simp [pt, emb, fade_top, h])

private theorem continuous_pt (hq : Continuous q) {u v : Z} (h : q u = q v) :
    Continuous fun p : A × A => pt p.1 p.2 h :=
  ((continuous_emb hq).comp (f := fun p : A × A => (p.1, p.2, u, v)) (by fun_prop)).subtype_mk _

private theorem continuous_pt' (hq : Continuous q) (a : A) :
    Continuous fun u : Z => pt a ⊤ (rfl : q u = q u) :=
  ((continuous_emb hq).comp (f := fun u : Z => (a, ⊤, u, u)) (by fun_prop)).subtype_mk _

private theorem isCompact_spc (hq : Continuous q) : IsCompact (spc q) := by
  have h : IsClosed {p : A × A × Z × Z | q p.2.2.1 = q p.2.2.2} :=
    isClosed_eq (by fun_prop) (by fun_prop)
  exact h.isCompact.image (continuous_emb hq)

/-- An open set and the complement of its closure cannot both meet the unit interval if they cover
the rest of the space. -/
private theorem no_partition (hq : Continuous q) (hs : Surjective q) {V₁ V₂ : Set (spc q)}
    (h₁ : IsOpen V₁) (h₂ : IsOpen V₂) (hd : Disjoint V₁ V₂) (hc : ∀ l ∉ rem q, l ∈ V₁ ∨ l ∈ V₂)
    {z y : spc q} (hz : z ∈ rem q) (hzV : z ∈ V₁) (hy : y ∈ rem q) (hyV : y ∈ V₂) : False := by
  let Fr (V : Set (spc q)) (u : Z) : Prop :=
    ∃ᶠ a : OmegaOne in atTop, pt a ⊤ (rfl : q u = q u) ∈ V
  let Fr' (V : Set (spc q)) (v : Z) : Prop :=
    ∃ᶠ b : OmegaOne in atTop, pt ⊤ b (rfl : q v = q v) ∈ V
  have cross {V₁ V₂ : Set (spc q)} (h₁ : IsOpen V₁) (h₂ : IsOpen V₂) (hd : Disjoint V₁ V₂)
      (hc : ∀ l ∉ rem q, l ∈ V₁ ∨ l ∈ V₂) {u v : Z} (h : q u = q v) (hu : Fr V₁ u)
      (hv : Fr' V₂ v) : False := by
    refine interleave (h₁.preimage (continuous_pt hq h)) (h₂.preimage (continuous_pt hq h))
      (hd.preimage _) (fun p hp => hc _ fun h1 => hp ?_) ?_ ?_
    · exact Prod.ext ((pt_mem_rem h).mp h1).1 ((pt_mem_rem h).mp h1).2
    · exact hu.mono fun a ha => by
        change pt a ⊤ h ∈ V₁
        rwa [pt_top_right]
    · exact hv.mono fun b hb => by
        change pt ⊤ b h ∈ V₂
        rwa [pt_top_left]
  have hFr (u : Z) : Fr V₁ u ∨ Fr V₂ u :=
    frequently_or_distrib.mp (Frequently.of_forall fun a => hc _ fun h => by
      simpa using ((pt_mem_rem _).mp h).1)
  have hFr' (u : Z) : Fr' V₁ u ∨ Fr' V₂ u :=
    frequently_or_distrib.mp (Frequently.of_forall fun a => hc _ fun h => by
      simpa using ((pt_mem_rem _).mp h).2)
  have key {u v : Z} (h : q u = q v) (hu : Fr V₁ u) : Fr V₁ v ∧ ¬ Fr V₂ v := by
    have h3 : Fr' V₁ v := (hFr' v).resolve_right fun h3 => cross h₁ h₂ hd hc h hu h3
    have h4 : ¬ Fr V₂ v := fun h4 => cross h₂ h₁ hd.symm (fun l hl => (hc l hl).symm) rfl h4 h3
    exact ⟨(hFr v).resolve_right h4, h4⟩
  have hopen {V : Set (spc q)} (hV : IsOpen V) : IsOpen {u | Fr V u} := by
    rw [← isClosed_compl_iff]
    refine IsSeqClosed.isClosed fun x u hx hu hFu => ?_
    have h3 (n : ℕ) : ∃ c : OmegaOne, ∀ a ≥ c, pt (a : A) ⊤ (rfl : q (x n) = q (x n)) ∉ V :=
      eventually_atTop.mp (not_frequently.mp (show ¬ Fr V (x n) from hx n))
    choose c hc using h3
    obtain ⟨b, -, hb⟩ := OmegaOne.exists_gt_and_forall_gt ⊥ c
    obtain ⟨a, ha, hab⟩ := (hFu.and_eventually (eventually_ge_atTop b)).exists
    have h4 := (((continuous_pt' hq a).tendsto u).comp hu).eventually (hV.mem_nhds ha)
    obtain ⟨n, hn⟩ := h4.exists
    exact hc n a ((hb n).le.trans hab) hn
  have hcl : IsClopen {u | Fr V₁ u} := by
    refine ⟨?_, hopen h₁⟩
    have h3 : {u | Fr V₁ u} = {u | Fr V₂ u}ᶜ := by
      ext u
      exact ⟨fun h => (key rfl h).2, fun h => (hFr u).resolve_right h⟩
    rw [h3]
    exact (hopen h₂).isClosed_compl
  let T : Set unitInterval := {r | ∃ u, q u = r ∧ Fr V₁ u}
  have hT : q ⁻¹' T = {u | Fr V₁ u} := by
    ext u
    exact ⟨fun ⟨v, hv, h⟩ => (key hv h).1, fun h => ⟨u, rfl, h⟩⟩
  have hTc : IsClopen T := by
    have h3 : IsQuotientMap q := hq.isClosedMap.isQuotientMap hq hs
    rw [← h3.isClopen_preimage, hT]
    exact hcl
  have hlim {l : spc q} (hl : l ∈ rem q) {V : Set (spc q)} (hV : IsOpen V) (hlV : l ∈ V) :
      ∃ u, Fr V u := by
    obtain ⟨a, b, u, v, h, rfl⟩ := exists_pt l
    obtain ⟨rfl, rfl⟩ := (pt_mem_rem h).mp hl
    refine ⟨u, Eventually.frequently ?_⟩
    rw [pt_top_right] at hlV
    exact (((continuous_pt hq (rfl : q u = q u)).tendsto (⊤, ⊤)).comp
      (tendsto_coe.prodMk_nhds tendsto_const_nhds)).eventually (hV.mem_nhds hlV)
  obtain ⟨u, hu⟩ := hlim hz h₁ hzV
  obtain ⟨v, hv⟩ := hlim hy h₂ hyV
  rcases isClopen_iff.mp hTc with h | h
  · exact (h ▸ ⟨u, rfl, hu⟩ : q u ∈ (∅ : Set unitInterval))
  · have h4 : v ∈ q ⁻¹' T := by
      rw [h]
      exact mem_univ _
    rw [hT] at h4
    exact (key rfl h4).2 hv

end Space

/-- A compact Hausdorff space with a closed subset `Y` whose complement is dense, zero-dimensional
and countably compact, such that no open set that meets `Y` and whose closure does not contain `Y`
has its boundary in `Y`. -/
theorem exists_space : ∃ (L : Type) (_ : TopologicalSpace L) (Y : Set L),
    CompactSpace L ∧ T2Space L ∧ Dense Yᶜ ∧ ZeroDimensionalSpace ↥Yᶜ ∧
    (∀ s : ℕ → L, (∀ n, s n ∉ Y) → ∃ r ∉ Y, MapClusterPt r atTop s) ∧ Y.Nontrivial ∧
    ∀ V : Set L, IsOpen V → ∀ z ∈ Y, z ∈ V → ∀ y ∈ Y, y ∉ closure V → ∃ s ∈ frontier V, s ∉ Y := by
  obtain ⟨q, hq, hs⟩ := exists_nat_bool_continuous_surjective_of_compact unitInterval
  have hcomp : CompactSpace (spc q) := isCompact_iff_compactSpace.mp (isCompact_spc hq)
  have hc1 : Continuous fun l : spc q => l.val.1 := continuous_fst.comp continuous_subtypeVal
  have hc2 : Continuous fun l : spc q => l.val.2.1 := by fun_prop
  have hclosed : IsClosed (rem q) :=
    (isClosed_eq hc1 continuous_const).inter (isClosed_eq hc2 continuous_const)
  refine ⟨spc q, inferInstance, rem q, hcomp, inferInstance, ?_, ?_, ?_, ?_, ?_⟩
  · intro l
    by_cases hl : l ∈ rem q
    · obtain ⟨a, b, u, v, h, rfl⟩ := exists_pt l
      obtain ⟨rfl, rfl⟩ := (pt_mem_rem h).mp hl
      refine mem_closure_of_tendsto (((continuous_pt hq h).tendsto (⊤, ⊤)).comp
        (tendsto_coe.prodMk_nhds tendsto_const_nhds)) (Eventually.of_forall fun a h1 => ?_)
      simpa using ((pt_mem_rem h).mp h1).1
    · exact subset_closure hl
  · have hloc : LocallyCompactSpace ↥(rem q)ᶜ := hclosed.isOpen_compl.locallyCompactSpace
    have hA : TotallySeparatedSpace A := totallySeparatedSpace_of_wellFoundedLT
    let k (l : ↥(rem q)ᶜ) : A × A × (OmegaOne → ℕ → Bool) × (OmegaOne → ℕ → Bool) :=
      (l.val.val.1, l.val.val.2.1, l.val.val.2.2.1, l.val.val.2.2.2.1)
    have hk : Continuous k := by fun_prop
    have hinj : Injective k := by
      rintro ⟨l, hl⟩ ⟨l', hl'⟩ h
      obtain ⟨a, b, u, v, h1, rfl⟩ := exists_pt l
      obtain ⟨a', b', u', v', h2, rfl⟩ := exists_pt l'
      obtain rfl : a = a' := congrArg (fun p => p.1) h
      obtain rfl : b = b' := congrArg (fun p => p.2.1) h
      have h3 : fade a u = fade a u' := congrArg (fun p => p.2.2.1) h
      have h4 : fade b v = fade b v' := congrArg (fun p => p.2.2.2) h
      have h5 : q u = q u' := by
        by_cases ha : a = ⊤
        · have hb : b ≠ ⊤ := fun hb => hl ((pt_mem_rem h1).mpr ⟨ha, hb⟩)
          rw [h1, h2, fade_injective hb h4]
        · rw [fade_injective ha h3]
      refine Subtype.ext (Subtype.ext ?_)
      simp only [pt, emb, h3, h4, h5]
    have htd : TotallyDisconnectedSpace ↥(rem q)ᶜ := totallyDisconnectedSpace_of_injective hk hinj
    infer_instance
  · intro s hs
    have h1 (n : ℕ) : ∃ α : OmegaOne, (s n).val.1 ≤ α ∨ (s n).val.2.1 ≤ α := by
      by_cases h2 : (s n).val.1 = ⊤
      · obtain ⟨α, hα⟩ := WithTop.ne_top_iff_exists.mp fun h3 => hs n ⟨h2, h3⟩
        exact ⟨α, Or.inr hα.ge⟩
      · obtain ⟨α, hα⟩ := WithTop.ne_top_iff_exists.mp h2
        exact ⟨α, Or.inl hα.ge⟩
    choose c hc using h1
    obtain ⟨b, -, hb⟩ := OmegaOne.exists_gt_and_forall_gt ⊥ c
    have hQ : IsClosed {l : spc q | l.val.1 ≤ (b : A) ∨ l.val.2.1 ≤ (b : A)} :=
      (isClosed_le hc1 continuous_const).union (isClosed_le hc2 continuous_const)
    have h2 (n : ℕ) : s n ∈ {l : spc q | l.val.1 ≤ (b : A) ∨ l.val.2.1 ≤ (b : A)} :=
      (hc n).imp (fun h => h.trans (WithTop.coe_le_coe.mpr (hb n).le))
        fun h => h.trans (WithTop.coe_le_coe.mpr (hb n).le)
    obtain ⟨r, hr, hr'⟩ := hQ.isCompact.exists_mapClusterPt_of_frequently
      (l := atTop) (f := s) (Frequently.of_forall h2)
    refine ⟨r, fun h => ?_, hr'⟩
    rcases hr with h3 | h3
    · rw [h.1] at h3
      exact WithTop.not_top_le_coe b h3
    · rw [h.2] at h3
      exact WithTop.not_top_le_coe b h3
  · obtain ⟨u, hu⟩ := hs 0
    obtain ⟨v, hv⟩ := hs 1
    refine ⟨pt ⊤ ⊤ (rfl : q u = q u), ⟨rfl, rfl⟩, pt ⊤ ⊤ (rfl : q v = q v), ⟨rfl, rfl⟩, fun h => ?_⟩
    have h1 : q u = q v := congrArg (fun l => l.val.2.2.2.2) h
    rw [hu, hv] at h1
    exact zero_ne_one h1
  · intro V hV z hz hzV y hy hyV
    by_contra! h
    refine no_partition hq hs hV isClosed_closure.isOpen_compl
      (disjoint_compl_right.mono_left subset_closure) (fun l hl => ?_) hz hzV hy hyV
    by_contra! h1
    exact hl (h l ⟨not_notMem.mp h1.2, fun h2 => h1.1 (interior_subset h2)⟩)

end TopologyByExample.OpenProblems.Resolved.FadingPlank
