/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Inequalities
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import TopologyByExample.OpenProblems.Resolved.InitialCompactColors
import all TopologyByExample.OpenProblems.Resolved.InitialCompactProducts

/-!
# Productivity of initial compactness under GCH

For regular infinite κ with 2^κ = κ⁺, take the two subspaces of βκ given by the
two colours in the simultaneous colouring lemma. Both include every ultrafilter
concentrated on a bounded set. In addition each includes the ultrafilters containing
all sufficiently late classes of its colour.

A net with at most κ terms has a cluster point in the space. If the bounded supports
remain unbounded on every tail, the colouring lemma supplies an ultralimit containing
all sufficiently late classes. Otherwise a single initial segment absorbs all bounded
supports on some tail, and any ultralimit works. The product fails initial compactness
because a diagonal cluster point at infinity would contain both colours.

This proves the positive consistency direction of Nyikos's question (TBE-OP-0593),
which Pearl's *Problems from Topology Proceedings*, C37, attributes to E. van Douwen.
We use Evgenii Pavlov's net criterion and his formalisation of the singular strong limit
theorem of Stephenson and Vaughan from the solution of TBE-OP-2108.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter Topology Order Cardinal
open TopologyByExample.OpenProblems.PearlTopologyProceedings1

namespace TopologyByExample.OpenProblems.Resolved.InitialCompactGCH

open InitialCompactProducts InitialCompactColors

variable {D J E : Type} [LinearOrder D] [LinearOrder J]

private def Small (p : Ultrafilter D) : Prop := ∃ m, Iic m ∈ p

private abbrev Y (c : J → Set D) (b : Bool) :=
  {p : Ultrafilter D // Small p ∨ ∃ a, ∀ j ≥ a, side (c j) b ∈ p}

/-- If every finite list of conditions can be attained on every tail,
some ultrafilter extending the tails attains all of them. -/
private theorem refineTails [SemilatticeSup E] [Nonempty E] {I : Type}
    (P : I → E → Prop) (h : ∀ e : E, ∀ F : Finset I, ∃ f ≥ e, ∀ i ∈ F, P i f) :
    ∃ p : Ultrafilter E, (p : Filter E) ≤ atTop ∧ ∀ i, ∀ᶠ e in p, P i e := by
  classical
  choose f hf hp using h
  let g : E × Finset I → E := fun z ↦ f z.1 z.2
  let q := Ultrafilter.of (atTop : Filter (E × Finset I))
  have hq : (q : Filter (E × Finset I)) ≤ atTop := Ultrafilter.of_le _
  refine ⟨q.map g, ?_, fun i ↦ ?_⟩
  · change Tendsto g q atTop
    refine tendsto_atTop.mpr fun e ↦ ?_
    filter_upwards [(eventually_ge_atTop (e, (∅ : Finset I))).filter_mono hq] with z hz
    exact hz.1.trans (hf _ _)
  · obtain ⟨e⟩ := ‹Nonempty E›
    change ∀ᶠ z in q, P i (g z)
    filter_upwards [(eventually_ge_atTop (e, ({i} : Finset I))).filter_mono hq] with z hz
    exact hp _ _ i (hz.2 (Finset.mem_singleton_self i))

private def Splits (c : J → Set D) : Prop :=
  ∀ t, Blocks t → ∃ a, ∀ (F : Finset J), (∀ j ∈ F, a ≤ j) →
    ∀ (b : Bool) (m : D), ∃ d ≥ m, ∀ j ∈ F, t d ⊆ side (c j) b

variable [SemilatticeSup E] [Nonempty E] {c : J → Set D} {b : Bool}

/-- Whenever the small terms escape every bound, choose one block per bound on each tail. -/
private theorem escaping [Nonempty D] (hc : Splits c) (he : #E < cof J) (u : E → Ultrafilter D)
    (h : ∀ e : E, ∀ i, ∃ f ≥ e, Small (u f) ∧ Iic i ∉ u f) :
    ∃ (p : Ultrafilter E), (p : Filter E) ≤ atTop ∧
      ∃ a, ∀ j ≥ a, ∀ᶠ e in p, side (c j) b ∈ u e := by
  classical
  choose f hf hs hm using h
  choose l hl using fun e i ↦ hs e i
  let t (e : E) (i : D) := Iic (l e i) \ Iic i
  have ht (e : E) : Blocks (t e) :=
    fun i ↦ ⟨⟨l e i, fun _ hx ↦ hx.1⟩, fun _ hx ↦ lt_of_not_ge hx.2⟩
  have hmem (e : E) (i : D) : t e i ∈ u (f e i) :=
    inter_mem (hl e i) (Ultrafilter.compl_mem_iff_notMem.mpr (hm e i))
  choose a ha using fun e ↦ hc (t e) (ht e)
  obtain ⟨k, hk⟩ := bounded he a
  let P (j : Ici k) (e : E) := side (c j) b ∈ u e
  have test (e : E) (F : Finset (Ici k)) : ∃ f ≥ e, ∀ j ∈ F, P j f := by
    have late : ∀ j ∈ F.image Subtype.val, a e ≤ j := by
      intro j hj
      obtain ⟨w, -, rfl⟩ := Finset.mem_image.mp hj
      exact (hk e).le.trans w.property
    obtain ⟨i, -, hi⟩ := ha e _ late b (Classical.arbitrary D)
    refine ⟨f e i, hf e i, fun j hj ↦ ?_⟩
    exact mem_of_superset (hmem e i) (hi j (Finset.mem_image_of_mem _ hj))
  obtain ⟨p, hp, hP⟩ := refineTails P test
  exact ⟨p, hp, k, fun j hj ↦ hP ⟨j, hj⟩⟩

/-- One initial segment may be added to the colour classes without affecting the conclusion. -/
private theorem conditions [Nonempty D] [Nonempty J] (hc : Splits c) (he : #E < cof J)
    (u : E → Y c b) :
    ∃ (p : Ultrafilter E), (p : Filter E) ≤ atTop ∧
      ∃ m a, ∀ j ≥ a, ∀ᶠ e in p, Iic m ∪ side (c j) b ∈ (u e).val := by
  classical
  by_cases ht : ∃ e : E, ∃ i, ∀ f ≥ e, Small (u f).val → Iic i ∈ (u f).val
  · obtain ⟨e, m, hm⟩ := ht
    have late (f : E) : ∃ a, ∀ j ≥ a, Small (u f).val ∨ side (c j) b ∈ (u f).val := by
      rcases (u f).property with h | ⟨a, ha⟩
      · exact ⟨Classical.arbitrary J, fun _ _ ↦ Or.inl h⟩
      · exact ⟨a, fun j hj ↦ Or.inr (ha j hj)⟩
    choose a ha using late
    obtain ⟨k, hk⟩ := bounded he a
    refine ⟨Ultrafilter.of atTop, Ultrafilter.of_le _, m, k, fun j hj ↦ ?_⟩
    filter_upwards [(eventually_ge_atTop e).filter_mono (Ultrafilter.of_le _)] with f hf
    exact Ultrafilter.union_mem_iff.mpr ((ha f j ((hk f).le.trans hj)).imp_left (hm f hf))
  · push Not at ht
    obtain ⟨p, hp, a, ha⟩ := escaping (b := b) hc he (fun e ↦ (u e).val) ht
    refine ⟨p, hp, Classical.arbitrary D, a, fun j hj ↦ ?_⟩
    filter_upwards [ha j hj] with f hf
    exact Ultrafilter.union_mem_iff.mpr (Or.inr hf)

private theorem factor [Nonempty D] [Nonempty J] (hc : Splits c) (hd : ℵ₀ ≤ #D)
    (hj : #D < cof J) (b : Bool) : IsInitiallyKappaCompact (Y c b) #D := by
  classical
  apply of_nets
  intro ι hi u
  have he : #(Finset ι) ≤ #D := by
    cases finite_or_infinite ι with
    | inl hfin => exact (lt_aleph0_of_finite _).le.trans hd
    | inr hinf => exact (mk_finset_of_infinite _).trans_le hi
  obtain ⟨p, hp, m, a, ha⟩ := conditions hc (he.trans_lt hj) u
  let v := fun e ↦ (u e).val
  let q := (p.map v).lim
  have hq : Tendsto v p (𝓝 q) := (p.map v).le_nhds_lim
  have hmem : Small q ∨ ∃ k, ∀ j ≥ k, side (c j) b ∈ q := by
    by_cases h : Iic m ∈ q
    · exact Or.inl ⟨m, h⟩
    refine Or.inr ⟨a, fun j hj' ↦ ?_⟩
    have H : Iic m ∪ side (c j) b ∈ q :=
      (ultrafilter_isClosed_basic _).mem_of_tendsto hq (ha j hj')
    exact (Ultrafilter.union_mem_iff.mp H).resolve_left h
  exact ⟨⟨q, hmem⟩, p, hp, tendsto_subtype_rng.mpr hq⟩

/-- A cluster point of the diagonal would contain both colours at a late stage. -/
private theorem product [Nonempty D] [NoMaxOrder D] (c : J → Set D) :
    ¬ IsInitiallyKappaCompact (∀ b, Y c b) #D := by
  intro h
  let d (i : D) (b : Bool) : Y c b :=
    ⟨pure i, Or.inl ⟨i, Ultrafilter.mem_pure.mpr le_rfl⟩⟩
  obtain ⟨y, hy⟩ := cluster (atTop_basis.map d) h le_rfl
  obtain ⟨p, hp, hl⟩ := mapClusterPt_iff_ultrafilter.mp hy
  have hlarge : ¬ Small p := by
    rintro ⟨i, hi⟩
    have ha := (eventually_gt_atTop i).filter_mono hp
    exact Ultrafilter.compl_mem_iff_notMem.mp
      (show (Iic i)ᶜ ∈ p from ha.mono fun _ hx ↦ hx.not_ge) hi
  have late (b : Bool) : ∃ a, ∀ j ≥ a, side (c j) b ∈ p := by
    have ht : Tendsto (pure : D → Ultrafilter D) p (𝓝 (y b).val) :=
      tendsto_subtype_rng.mp (tendsto_pi_nhds.mp hl b)
    have he := tendsto_nhds_unique p.tendsto_pure_self ht
    have H := (y b).property
    rw [← he] at H
    exact H.resolve_left hlarge
  obtain ⟨a, ha⟩ := late false
  obtain ⟨k, hk⟩ := late true
  exact Ultrafilter.compl_mem_iff_notMem.mp
    (show (c (max a k))ᶜ ∈ p from ha _ (le_max_left _ _)) (hk _ (le_max_right _ _))

/-- At a regular infinite cardinal it suffices to assume GCH at that cardinal alone. -/
public theorem bad_pair {κ : Cardinal.{0}} (hr : κ.IsRegular) (hpow : 2 ^ κ = succ κ) :
    ∃ (X : Bool → Type) (_ : ∀ b, TopologicalSpace (X b)),
      (∀ b, IsInitiallyKappaCompact (X b) κ) ∧ ¬ IsInitiallyKappaCompact (∀ b, X b) κ := by
  let D := κ.ord.ToType
  let J := (succ κ).ord.ToType
  have hd : #D = κ := mk_ord_toType _
  have hj : #J = succ κ := mk_ord_toType _
  have hi : ℵ₀ ≤ #D := hr.aleph0_le.trans_eq hd.symm
  have hs : ℵ₀ ≤ #J := hi.trans (hd.trans_le ((le_succ κ).trans_eq hj.symm))
  have : Infinite D := aleph0_le_mk_iff.mp hi
  have : Infinite J := aleph0_le_mk_iff.mp hs
  have : NoMaxOrder D := Cardinal.noMaxOrder hr.aleph0_le
  have hreg : cof D = κ := (Ordinal.cof_toType _).trans hr.cof_ord
  have ht : cof J = succ κ := (Ordinal.cof_toType _).trans (isRegular_succ hr.aleph0_le).cof_ord
  have hle (j : J) : #(Iic j) ≤ #D := by
    rw [hd, ← lt_succ_iff]
    exact (mk_Iic_lt j (by rw [hj, Ordinal.type_toType]) hs).trans_eq hj
  obtain ⟨c, hc⟩ := simultaneous hi (hd.trans_le hreg.ge) hle (by rw [hd, hj, hpow])
  refine ⟨Y c, inferInstance, ?_, ?_⟩
  · simpa only [hd] using factor hc hi (by rw [hd, ht]; exact lt_succ _)
  · simpa only [hd] using product c

/-- The positive consistency direction of TBE-OP-0593. -/
public theorem of_gch (g : Cardinals.GCH.{0}) :
    PearlC37InitialKappaCompactProductiveIffStrongLim := by
  intro κ hk
  constructor
  · intro all
    have hs : κ.ord.cof < κ := by
      by_contra! h
      obtain ⟨X, t, hx, hp⟩ := bad_pair ⟨hk, h⟩ (g κ hk)
      exact hp (all Bool X t hx)
    refine ⟨hs, fun μ hμ ↦ ?_⟩
    rcases lt_or_ge μ ℵ₀ with h | h
    · exact (power_lt_aleph0 (by simp) h).trans_le hk
    rw [g μ h]
    refine lt_of_le_of_ne (succ_le_of_lt hμ) ?_
    rintro rfl
    exact hs.ne (isRegular_succ h).cof_ord
  · rintro ⟨hs, hl⟩ I X t hx
    exact singular_product hk hs hl X hx

end TopologyByExample.OpenProblems.Resolved.InitialCompactGCH
