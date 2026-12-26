/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.StoneCechRemainder
public import TopologyByExample.Theorems.CompleteProperties
import Mathlib.Order.Filter.Cocardinal
import Mathlib.SetTheory.Cardinal.Regular

/-!
# A subspace of a Stonean space which is not strongly zero-dimensional

Build finite chains of labels in spaces of ultrafilters. For every colouring
of the points with the two ends of a chain differently coloured, the two
colour closures meet at a point near which only adjacent labels occur.
The induction appends a label using graph lifts of ultrafilters. The choice
of an ultrafilter on all families of such lifts lets one propagate a colour
along a chain even when points with the same label receive different colours.

Take the chains together in the ultrafilters on the disjoint union of their
underlying sets, scaling the labels of each chain to lie between zero and one.
Keep all points where these values have a unique limit. This gives a nowhere
dense subspace, since the construction avoids the principal ultrafilters.
A limit of the crossings belongs to the subspace because adjacent values get
closer and closer. Consequently the zero and one fibres have no clopen separator.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Filter Topology

namespace TopologyByExample.SubspaceExperiment.StoneanChains

variable {Ω I D Γ : Type}

/-- The point p belongs to the closure of the labels whose indices lie in R. -/
private def Sees (e : D → Ultrafilter Ω) (R : Set D) (p : Ultrafilter Ω) : Prop :=
  ∀ W ∈ p, ∃ d ∈ R, W ∈ e d

/-- A basic clopen neighbourhood of p misses the whole family r. -/
private def Away (r : I → Ultrafilter Ω) (p : Ultrafilter Ω) : Prop :=
  ∃ W ∈ p, ∀ i, W ∉ r i

private theorem mem_limit {μ : Ultrafilter I} {r : I → Ultrafilter Ω} {W : Set Ω} :
    W ∈ μ.bind r ↔ ∀ᶠ i in μ, W ∈ r i := Iff.rfl

private theorem Away.ne_limit {r : I → Ultrafilter Ω} {p : Ultrafilter Ω}
    (h : Away r p) (μ : Ultrafilter I) : p ≠ μ.bind r := by
  obtain ⟨W, hw, hm⟩ := h
  intro he
  obtain ⟨i, hi⟩ := (mem_limit.mp (he ▸ hw)).exists
  exact hm i hi

private theorem distinguish {p q : Ultrafilter Ω} (h : p ≠ q) : ∃ W ∈ p, W ∉ q := by
  by_contra! hn
  exact h (Ultrafilter.eq_of_le (show q.toFilter ≤ p.toFilter from fun W hw ↦ hn W hw)).symm

/-- A crossing of the two colour closures near which at most two consecutive
heights occur. Later labels will be added over the family r, which must be avoided. -/
private def Crossing (e : D → Ultrafilter Ω) (l : D → ℕ) (r : I → Ultrafilter Ω)
    (R : Set D) : Prop :=
  ∃ p, Sees e R p ∧ Sees e Rᶜ p ∧ Away r p ∧
    ∃ W ∈ p, ∃ k : ℕ, ∀ d, W ∈ e d → l d = k ∨ l d = k + 1

/-- At the end of the chain the auxiliary points r see only the top height.
Starting with red at zero, either there is a crossing or almost every r sees red. -/
private structure Chain (n : ℕ) where
  Ω : Type
  I : Type
  D : Type
  e : D → Ultrafilter Ω
  l : D → ℕ
  r : I → Ultrafilter Ω
  μ : Ultrafilter I
  bound : ∀ d, l d ≤ n
  free : 0 < n → ∀ d x, {x} ∉ e d
  outgoing_free : ∀ i x, {x} ∉ r i
  localLabel : ∀ d, ∃ W ∈ e d, ∀ d', W ∈ e d' → l d' = l d
  away : ∀ d, Away r (e d)
  distinct : ∀ i, r i ≠ μ.bind r
  last : ∀ i, ∃ W ∈ r i, ∀ d, W ∈ e d → l d = n
  propagate : ∀ R : Set D, (∀ d, l d = 0 → d ∈ R) →
    Crossing e l r R ∨ ∀ᶠ i in μ, Sees e R (r i)

open StoneCechRemainder in
private theorem base : Nonempty (Chain 0) := by
  let r (i : ℕ) := (columnPoint i).val
  have hm (i : ℕ) : natPairColumn i ∈ r i := by
    apply Ultrafilter.mem_map.mpr
    rw [natPairColumn, preimage_range]
    exact univ_mem
  refine ⟨⟨ℕ, ℕ, ℕ, pure, fun _ ↦ 0, r, hyperfilter ℕ, fun _ ↦ le_rfl,
    fun h ↦ (lt_irrefl 0 h).elim,
    fun i _ ↦ notMem_of_finite (columnPoint i) (finite_singleton _),
    fun d ↦ ⟨univ, univ_mem, fun _ _ ↦ rfl⟩,
    fun d ↦ ⟨{d}, Ultrafilter.mem_pure.mpr rfl, fun i ↦
      notMem_of_finite (columnPoint i) (finite_singleton _)⟩, ?_,
    fun i ↦ ⟨univ, univ_mem, fun _ _ ↦ rfl⟩, ?_⟩⟩
  · intro i he
    have h : ∀ᶠ j in hyperfilter ℕ, natPairColumn i ∈ r j := mem_limit.mp (he ▸ hm i)
    refine (finite_singleton i).notMem_hyperfilter (h.mono fun j hj ↦ ?_)
    obtain ⟨_, h₁, h₂⟩ := Filter.nonempty_of_mem (inter_mem (hm j) hj)
    exact by_contra fun hne ↦ disjoint_left.mp (disjoint_natPairColumn hne) h₁ h₂
  · intro R hr
    refine Or.inr (.of_forall fun i W hw ↦ ?_)
    obtain ⟨d, hd⟩ := Ultrafilter.nonempty_of_mem hw
    exact ⟨d, hr d rfl, Ultrafilter.mem_pure.mpr hd⟩

open Cardinal in
/-- A fresh coordinate with an ultrafilter avoiding all sets of previously used size. -/
private theorem fresh (J : Type) :
    ∃ (Γ : Type) (q : Ultrafilter Γ), ∀ g : J → Γ, range g ∉ q := by
  let c := max ℵ₀ (#J)
  let Γ := (Order.succ c).out
  let F := cocardinal Γ (isRegular_succ (show ℵ₀ ≤ c from le_max_left _ _))
  have : F.NeBot := by
    refine ⟨fun h ↦ ?_⟩
    have hm := mem_cocardinal.mp (show (∅ : Set Γ) ∈ F from empty_mem_iff_bot.mpr h)
    rw [compl_empty, mk_univ, mk_out] at hm
    exact lt_irrefl _ hm
  refine ⟨Γ, Ultrafilter.of F, fun g ↦ Ultrafilter.compl_mem_iff_notMem.mp ?_⟩
  exact Ultrafilter.of_le F (compl_mem_cocardinal_of_card_lt
    (mk_range_le.trans_lt ((le_max_right _ _).trans_lt (Order.lt_succ c))))

/-! ## Lifting the old labels along a product projection -/

private def liftPoint (q : Ultrafilter Γ) (p : Ultrafilter Ω) : Ultrafilter (Ω × Γ) :=
  p.bind fun a ↦ q.map (Prod.mk a)

private def graph (p : Ultrafilter Ω) (g : Ω → Γ) : Ultrafilter (Ω × Γ) :=
  p.map fun a ↦ (a, g a)

private def outgoing (μ : Ultrafilter I) (r : I → Ultrafilter Ω) (F : I → Ω → Γ) :
    Ultrafilter (Ω × Γ) :=
  μ.bind fun i ↦ graph (r i) (F i)

variable {q : Ultrafilter Γ} {p : Ultrafilter Ω} {r : I → Ultrafilter Ω} {μ : Ultrafilter I}

private theorem mem_lift {W : Set (Ω × Γ)} :
    W ∈ liftPoint q p ↔ {a | Prod.mk a ⁻¹' W ∈ q} ∈ p := Iff.rfl

private theorem fst_lift {U : Set Ω} :
    Prod.fst ⁻¹' U ∈ liftPoint q p ↔ U ∈ p := by
  have he : {a | Prod.mk a ⁻¹' Prod.fst ⁻¹' U ∈ q} = U := by
    ext a
    by_cases h : a ∈ U <;> simp [h, preimage]
    exact univ_mem
  rw [mem_lift, he]

private theorem snd_lift {V : Set Γ} :
    Prod.snd ⁻¹' V ∈ liftPoint q p ↔ V ∈ q := by
  rw [mem_lift]
  change {_a : Ω | V ∈ q} ∈ p ↔ _
  by_cases h : V ∈ q <;> simp [h]
  exact univ_mem

private theorem fst_graph {U : Set Ω} {g : Ω → Γ} :
    Prod.fst ⁻¹' U ∈ graph p g ↔ U ∈ p := Iff.rfl

private theorem fst_outgoing {U : Set Ω} {F : I → Ω → Γ} :
    Prod.fst ⁻¹' U ∈ outgoing μ r F ↔ U ∈ μ.bind r := Iff.rfl

private theorem away_outgoing (μ : Ultrafilter I) (r : I → Ultrafilter Ω)
    (x : Ultrafilter (Ω × Γ)) (hx : ∀ U ∈ p, Prod.fst ⁻¹' U ∈ x)
    (hne : p ≠ μ.bind r) : Away (outgoing μ r) x := by
  obtain ⟨U, hu, hu'⟩ := distinguish hne
  exact ⟨_, hx U hu, fun _ h ↦ hu' (fst_outgoing.mp h)⟩

private theorem graph_hits {W : Set (Ω × Γ)} (hw : W ∈ liftPoint q p) :
    ∃ g : Ω → Γ, W ∈ graph p g := by
  have : Nonempty Γ := (Ultrafilter.nonempty_of_mem (univ_mem : univ ∈ q)).to_type
  choose! g hg using fun a (h : Prod.mk a ⁻¹' W ∈ q) ↦ Ultrafilter.nonempty_of_mem h
  refine ⟨g, Ultrafilter.mem_map.mpr ?_⟩
  exact mem_of_superset (mem_lift.mp hw) fun a ha ↦ hg a ha

private def boxFilter (q : Ultrafilter Γ) (r : I → Ultrafilter Ω) : Filter (I → Ω → Γ) where
  sets := {S | ∃ V : I → Set (Ω × Γ), (∀ i, V i ∈ liftPoint q (r i)) ∧
    ∀ F, (∀ i, V i ∈ graph (r i) (F i)) → F ∈ S}
  univ_sets := ⟨fun _ ↦ univ, fun _ ↦ univ_mem, fun _ _ ↦ trivial⟩
  sets_of_superset := by
    rintro _ _ ⟨V, hv, h⟩ hs
    exact ⟨V, hv, fun F hf ↦ hs (h F hf)⟩
  inter_sets := by
    rintro _ _ ⟨V, hv, h⟩ ⟨W, hw, h'⟩
    refine ⟨fun i ↦ V i ∩ W i, fun i ↦ inter_mem (hv i) (hw i), fun F hf ↦ ?_⟩
    exact ⟨h F fun i ↦ mem_of_superset (hf i) inter_subset_left,
      h' F fun i ↦ mem_of_superset (hf i) inter_subset_right⟩

/-- One selector can simultaneously meet a prescribed neighbourhood over every i.
The resulting ultrafilter handles every such prescription, one at a time. -/
private theorem selectors (q : Ultrafilter Γ) (r : I → Ultrafilter Ω) :
    ∃ ν : Ultrafilter (I → Ω → Γ), ∀ V : I → Set (Ω × Γ), (∀ i, V i ∈ liftPoint q (r i)) →
      ∀ᶠ F in ν.toFilter, ∀ i, V i ∈ graph (r i) (F i) := by
  have : (boxFilter q r).NeBot := by
    refine ⟨fun h ↦ ?_⟩
    obtain ⟨V, hv, he⟩ := show ∅ ∈ (boxFilter q r).sets from empty_mem_iff_bot.mpr h
    choose F hf using fun i ↦ graph_hits (hv i)
    exact he F hf
  exact ⟨Ultrafilter.of _, fun V hv ↦ Ultrafilter.of_le (boxFilter q r)
    ⟨V, hv, fun _ h ↦ h⟩⟩

/-- All graphs of a single selector use a small set of second coordinates,
so a common clopen separates them from the lifted copy. -/
private theorem small_range (r : I → Ultrafilter Ω) (hq : ∀ g : I × Ω → Γ, range g ∉ q)
    (F : I → Ω → Γ) :
    ∃ W : Set (Ω × Γ), (∀ i, W ∈ graph (r i) (F i)) ∧ ∀ x, W ∉ liftPoint q x := by
  let g : I × Ω → Γ := Function.uncurry F
  refine ⟨Prod.snd ⁻¹' range g, fun i ↦ Ultrafilter.mem_map.mpr ?_,
    fun _ hw ↦ hq g (snd_lift.mp hw)⟩
  exact mem_of_superset univ_mem fun a _ ↦ ⟨(i, a), rfl⟩

private theorem distinct_outgoing (μ : Ultrafilter I) (r : I → Ultrafilter Ω)
    (hq : ∀ g : I × Ω → Γ, range g ∉ q) {ν : Ultrafilter (I → Ω → Γ)}
    (hν : ∀ V : I → Set (Ω × Γ), (∀ i, V i ∈ liftPoint q (r i)) →
      ∀ᶠ F in ν.toFilter, ∀ i, V i ∈ graph (r i) (F i)) (F : I → Ω → Γ) :
    outgoing μ r F ≠ ν.bind (outgoing μ r) := by
  obtain ⟨W, hw, ha⟩ := small_range r hq F
  have h₁ : W ∈ outgoing μ r F := mem_limit.mpr (.of_forall hw)
  have h₂ : Wᶜ ∈ ν.bind (outgoing μ r) := mem_limit.mpr
    ((hν (fun _ ↦ Wᶜ) (fun _ ↦ Ultrafilter.compl_mem_iff_notMem.mpr (ha _))).mono
      fun _ h ↦ mem_limit.mpr (.of_forall h))
  exact fun he ↦ Ultrafilter.compl_mem_iff_notMem.mp h₂ (he ▸ h₁)

/-! ## Appending a label -/

variable {n : ℕ} (c : Chain n)

private abbrev More (c : Chain n) (G : Type) : Type :=
  Sum (Chain.D c) (Prod (Chain.I c) (Chain.Ω c → G))

private def points (q : Ultrafilter Γ) : More c Γ → Ultrafilter (c.Ω × Γ)
  | .inl d => liftPoint q (c.e d)
  | .inr (i, g) => graph (c.r i) g

private def label : More c Γ → ℕ
  | .inl d => c.l d
  | .inr _ => n + 1

private theorem points_free (hq : ∀ g : c.I × c.Ω → Γ, range g ∉ q)
    (d : More c Γ) (x : c.Ω × Γ) : {x} ∉ points c q d := by
  intro hx
  rcases d with d | ⟨i, g⟩
  · obtain ⟨i, -⟩ := Ultrafilter.nonempty_of_mem (univ_mem : univ ∈ c.μ)
    have h : {x.2} ∈ q := snd_lift.mp (mem_of_superset hx (singleton_subset_iff.mpr rfl))
    exact hq (fun _ ↦ x.2) (mem_of_superset h (singleton_subset_iff.mpr ⟨(i, x.1), rfl⟩))
  exact c.outgoing_free i x.1 (fst_graph.mp (mem_of_superset hx (singleton_subset_iff.mpr rfl)))

private theorem outgoing_free (F : c.I → c.Ω → Γ) (x : c.Ω × Γ) :
    {x} ∉ outgoing c.μ c.r F := by
  intro hx
  have h : {x.1} ∈ c.μ.bind c.r :=
    fst_outgoing.mp (mem_of_superset hx (singleton_subset_iff.mpr rfl))
  obtain ⟨i, hi⟩ := (mem_limit.mp h).exists
  exact c.outgoing_free i x.1 hi

private theorem local_label (hq : ∀ g : c.I × c.Ω → Γ, range g ∉ q) (d : More c Γ) :
    ∃ W ∈ points c q d, ∀ d', W ∈ points c q d' → label c d' = label c d := by
  cases d with
  | inl d =>
    obtain ⟨U, hu, hloc⟩ := c.localLabel d
    obtain ⟨V, hv, hav⟩ := c.away d
    refine ⟨Prod.fst ⁻¹' (U ∩ V), fst_lift.mpr (inter_mem hu hv), ?_⟩
    rintro (d' | ⟨i, g⟩) hd'
    · exact hloc d' (mem_of_superset (fst_lift.mp hd') inter_subset_left)
    exact (hav i (mem_of_superset (fst_graph.mp hd') inter_subset_right)).elim
  | inr z =>
    obtain ⟨W, hw, ha⟩ := small_range c.r hq (fun _ ↦ z.2)
    refine ⟨W, hw z.1, ?_⟩
    rintro (d | z') hd
    · exact (ha _ hd).elim
    rfl

private theorem points_away (q : Ultrafilter Γ) (d : More c Γ) :
    Away (outgoing c.μ c.r) (points c q d) := by
  rcases d with d | ⟨i, g⟩
  · exact away_outgoing c.μ c.r _ (fun _ h ↦ fst_lift.mpr h) ((c.away d).ne_limit c.μ)
  exact away_outgoing c.μ c.r _ (fun _ h ↦ fst_graph.mpr h) (c.distinct i)

private theorem outgoing_label (hq : ∀ g : c.I × c.Ω → Γ, range g ∉ q)
    (F : c.I → c.Ω → Γ) :
    ∃ W ∈ outgoing c.μ c.r F, ∀ d, W ∈ points c q d → label c d = n + 1 := by
  obtain ⟨W, hw, ha⟩ := small_range c.r hq F
  refine ⟨W, mem_limit.mpr (.of_forall hw), ?_⟩
  rintro (d | z) hd
  · exact (ha _ hd).elim
  rfl

private theorem lift_sees {R : Set (More c Γ)} {x : Ultrafilter c.Ω}
    (h : Sees c.e (Sum.inl ⁻¹' R) x) :
    Sees (points c q) R (liftPoint q x) := by
  intro W hw
  obtain ⟨d, hd, hd'⟩ := h _ (mem_lift.mp hw)
  exact ⟨.inl d, hd, mem_lift.mpr hd'⟩

/-- An earlier crossing has a neighbourhood missing the outgoing family. Over that
neighbourhood no new label appears, so the crossing persists. -/
private theorem lift_crossing {R : Set (More c Γ)}
    (h : Crossing c.e c.l c.r (Sum.inl ⁻¹' R)) :
    Crossing (points c q) (label c) (outgoing c.μ c.r) R := by
  obtain ⟨x, hr, hb, ha, U, hu, k, hk⟩ := h
  refine ⟨liftPoint q x, lift_sees c hr, lift_sees c (R := Rᶜ) hb,
    away_outgoing c.μ c.r _ (fun _ h ↦ fst_lift.mpr h) (ha.ne_limit c.μ), ?_⟩
  obtain ⟨V, hv, hav⟩ := ha
  refine ⟨_, fst_lift.mpr (inter_mem hu hv), k, ?_⟩
  rintro (d | ⟨i, g⟩) hd
  · exact hk d (mem_of_superset (fst_lift.mp hd) inter_subset_left)
  exact (hav i (mem_of_superset (fst_graph.mp hd) inter_subset_right)).elim

/-- The lifted outgoing points see only heights n and n+1. In the absence of a
crossing, the product of the neighbourhood tests transfers red to the next family. -/
private theorem propagate (q : Ultrafilter Γ) {ν : Ultrafilter (c.I → c.Ω → Γ)}
    (hν : ∀ V : c.I → Set (c.Ω × Γ), (∀ i, V i ∈ liftPoint q (c.r i)) →
      ∀ᶠ F in ν.toFilter, ∀ i, V i ∈ graph (c.r i) (F i))
    (R : Set (More c Γ)) (h₀ : ∀ d, label c d = 0 → d ∈ R) :
    Crossing (points c q) (label c) (outgoing c.μ c.r) R ∨
      ∀ᶠ F in ν.toFilter, Sees (points c q) R (outgoing c.μ c.r F) := by
  rcases c.propagate (Sum.inl ⁻¹' R) (fun d hd ↦ h₀ (.inl d) hd) with h | h
  · exact Or.inl (lift_crossing c h)
  let red (i : c.I) := Sees c.e (Sum.inl ⁻¹' R) (c.r i)
  by_cases hc : ∃ i, red i ∧ Sees (points c q) Rᶜ (liftPoint q (c.r i))
  · obtain ⟨i, hr, hb⟩ := hc
    obtain ⟨U, hu, hl⟩ := c.last i
    refine Or.inl ⟨_, lift_sees c hr, hb,
      away_outgoing c.μ c.r _ (fun _ h ↦ fst_lift.mpr h) (c.distinct i),
      _, fst_lift.mpr hu, n, ?_⟩
    rintro (d | z) hd
    · exact Or.inl (hl d (fst_lift.mp hd))
    exact Or.inr rfl
  have aux (i : c.I) : ∃ V ∈ liftPoint q (c.r i),
      red i → ∀ d, V ∈ points c q d → d ∈ R := by
    by_cases hr : red i
    · by_contra! hn
      refine hc ⟨i, hr, fun V hv ↦ ?_⟩
      obtain ⟨d, hd, hnot⟩ := (hn V hv).2
      exact ⟨d, hnot, hd⟩
    exact ⟨univ, univ_mem, fun h ↦ (hr h).elim⟩
  choose V hv ht using aux
  refine Or.inr ((hν V hv).mono fun F hf W hw ↦ ?_)
  obtain ⟨i, hi, hw'⟩ := (h.and (mem_limit.mp hw)).exists
  exact ⟨.inr (i, F i), ht i hi _ (hf i), hw'⟩

private theorem successor : Nonempty (Chain n) → Nonempty (Chain (n + 1)) := by
  rintro ⟨c⟩
  obtain ⟨Γ, q, hq⟩ := fresh (c.I × c.Ω)
  obtain ⟨ν, hν⟩ := selectors q c.r
  refine ⟨⟨c.Ω × Γ, c.I → c.Ω → Γ, More c Γ, points c q, label c,
    outgoing c.μ c.r, ν, ?_, fun _ ↦ points_free c hq, outgoing_free c,
    local_label c hq, points_away c q,
    distinct_outgoing c.μ c.r hq hν, outgoing_label c hq, propagate c q hν⟩⟩
  rintro (d | z)
  · exact (c.bound d).trans n.le_succ
  exact le_rfl

private theorem chain (m : ℕ) : Nonempty (Chain m) :=
  Nat.rec base (fun _ h ↦ successor h) m

private theorem crossing_of_endpoints (m : ℕ) (a : Chain m) (R : Set a.D)
    (h₀ : ∀ d, a.l d = 0 → d ∈ R) (hm : ∀ d, a.l d = m → d ∉ R) :
    Crossing a.e a.l a.r R := by
  rcases a.propagate R h₀ with h | h
  · exact h
  obtain ⟨i, hi⟩ := h.exists
  obtain ⟨W, hw, ht⟩ := a.last i
  obtain ⟨d, hd, hd'⟩ := hi W hw
  exact (hm d (ht d hd') hd).elim

/-! ## A continuous function determined by the values on the labels -/

section Limits

variable (e : D → Ultrafilter Ω) (h : D → ℝ)

/-- The labels near p have heights tending to t. -/
private def NearValue (p : Ultrafilter Ω) (t : ℝ) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ W ∈ p, ∀ d, W ∈ e d → dist (h d) t < ε

/-- Keep the points in the closure of the labels at which their heights converge. -/
private def locus : Set (Ultrafilter Ω) :=
  {p | Sees e univ p ∧ ∃ t, NearValue e h p t}

private noncomputable def limHeight (x : locus e h) : ℝ :=
  x.property.2.choose

/-- Neighbourhood tests at x and a nearby y have a common label. Comparing
its height with the two limit values gives continuity. -/
private theorem continuous_limHeight : Continuous (limHeight e h) := by
  refine continuous_iff_continuousAt.mpr fun x ↦ Metric.tendsto_nhds.mpr fun ε hε ↦ ?_
  obtain ⟨W, hw, hx⟩ := x.property.2.choose_spec _ (half_pos hε)
  filter_upwards [((ultrafilter_isOpen_basic W).preimage continuous_subtypeVal).mem_nhds
    (show x ∈ Subtype.val ⁻¹' {p : Ultrafilter Ω | W ∈ p} from hw)] with y hy
  obtain ⟨V, hv, hy'⟩ := y.property.2.choose_spec _ (half_pos hε)
  obtain ⟨d, -, hd⟩ := y.property.1 _ (inter_mem (show W ∈ y.val from hy) hv)
  refine (dist_triangle _ (h d) _).trans_lt ?_
  rw [dist_comm _ (h d)]
  exact (add_lt_add (hy' d (mem_of_superset hd inter_subset_right))
    (hx d (mem_of_superset hd inter_subset_left))).trans_eq (add_halves ε)

variable (hl : ∀ d, ∃ W ∈ e d, ∀ d', W ∈ e d' → h d' = h d)

private def atLabel (hl : ∀ d, ∃ W ∈ e d, ∀ d', W ∈ e d' → h d' = h d)
    (d : D) : locus e h := by
  refine ⟨e d, fun W hw ↦ ⟨d, trivial, hw⟩, h d, fun ε hε ↦ ?_⟩
  obtain ⟨W, hw, he⟩ := hl d
  exact ⟨W, hw, fun d' hd' ↦ by simpa [he d' hd']⟩

private theorem limHeight_atLabel (d : D) : limHeight e h (atLabel e h hl d) = h d := by
  by_contra hne
  obtain ⟨W, hw, he⟩ := (atLabel e h hl d).property.2.choose_spec _ (dist_pos.mpr (Ne.symm hne))
  exact lt_irrefl _ (he d hw)

private theorem hit_relative {x : locus e h} {R : Set D} (hr : Sees e R x.val)
    {U : Set (locus e h)} (hu : IsOpen U) (hx : x ∈ U) :
    ∃ d ∈ R, atLabel e h hl d ∈ U := by
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hu
  obtain ⟨_, ⟨W, rfl⟩, hw, hs⟩ :=
    ultrafilterBasis_is_basis.mem_nhds_iff.mp (hv.mem_nhds (show x.val ∈ V from hx))
  obtain ⟨d, hd, hw'⟩ := hr W hw
  exact ⟨d, hd, hs (show e d ∈ {p : Ultrafilter Ω | W ∈ p} from hw')⟩

include hl in
private theorem not_strong_of_crossings
    (hbad : ∀ R : Set D, (∀ d, h d = 0 → d ∈ R) → (∀ d, h d = 1 → d ∉ R) →
      ∃ p, Sees e R p ∧ Sees e Rᶜ p ∧ ∃ t, NearValue e h p t) :
    ¬ StronglyZeroDimensionalSpace (locus e h) := by
  intro hs
  let f := limHeight e h
  have hf : Continuous f := continuous_limHeight e h
  obtain ⟨U, hu, ha, hb⟩ := hs.out _ _
    ⟨f, hf, rfl⟩ ⟨fun x ↦ f x - 1, hf.sub continuous_const, rfl⟩
    (disjoint_left.mpr fun {z} (h : f z = 0) (h' : f z - 1 = 0) ↦
      zero_ne_one (h.symm.trans (sub_eq_zero.mp h')))
  let R := atLabel e h hl ⁻¹' U
  obtain ⟨p, hr, hb', ht⟩ := hbad R
    (fun d hd ↦ ha ((limHeight_atLabel e h hl d).trans hd))
    (fun d hd ↦ hb (sub_eq_zero.mpr ((limHeight_atLabel e h hl d).trans hd)))
  have hp : Sees e univ p := by
    intro W hw
    obtain ⟨d, -, hd⟩ := hr W hw
    exact ⟨d, trivial, hd⟩
  let x : locus e h := ⟨p, hp, ht⟩
  by_cases hx : x ∈ U
  · obtain ⟨d, hd, hd'⟩ := hit_relative e h hl hb' hu.isOpen hx
    exact hd hd'
  obtain ⟨d, hd, hd'⟩ := hit_relative e h hl hr hu.isClosed.isOpen_compl (mem_compl hx)
  exact hd' hd

end Limits

/-! ## Combining chains of increasing lengths -/

private noncomputable def scaled (m k : ℕ) : ℝ := (k : ℝ) / ((m : ℝ) + 1)

private theorem scaled_mem {m k : ℕ} (hk : k ≤ m + 1) : scaled m k ∈ Icc (0 : ℝ) 1 := by
  unfold scaled
  refine ⟨by positivity, (div_le_one (by positivity)).mpr ?_⟩
  exact_mod_cast hk

private theorem scaled_close {m k j : ℕ} (hj : j = k ∨ j = k + 1) :
    dist (scaled m j) (scaled m k) ≤ 1 / ((m : ℝ) + 1) := by
  rcases hj with rfl | rfl
  · rw [dist_self]
    positivity
  simp only [Real.dist_eq, scaled, Nat.cast_add, Nat.cast_one, add_div, add_sub_cancel_left]
  exact (abs_of_pos (by positivity)).le

private theorem scaled_limit (k : ℕ → ℕ) (hk : ∀ m, k m ≤ m + 1) :
    ∃ t : ℝ, Tendsto (fun m ↦ scaled m (k m)) (hyperfilter ℕ) (𝓝 t) := by
  let f (m : ℕ) := scaled m (k m)
  have h : Icc (0 : ℝ) 1 ∈ (hyperfilter ℕ).map f :=
    Ultrafilter.mem_map.mpr (mem_of_superset univ_mem fun m _ ↦ scaled_mem (hk m))
  obtain ⟨t, -, ht⟩ := isCompact_Icc.ultrafilter_le_nhds' _ h
  exact ⟨t, ht⟩

variable (a : ∀ m : ℕ, Chain (m + 1))

private abbrev Carriers := Σ m : ℕ, (a m).Ω

private abbrev Labels := Σ m : ℕ, (a m).D

private def inLabel (m : ℕ) (d : (a m).D) : Labels a := ⟨m, d⟩

private def allPoints (d : Labels a) : Ultrafilter (Carriers a) :=
  ((a d.1).e d.2).map (Sigma.mk d.1)

private noncomputable def allHeights (d : Labels a) : ℝ :=
  scaled d.1 ((a d.1).l d.2)

private theorem all_free (d : Labels a) (x : Carriers a) : {x} ∉ allPoints a d := by
  intro hx
  obtain ⟨y, hy⟩ := Ultrafilter.nonempty_of_mem (Ultrafilter.mem_map.mp hx)
  refine (a d.1).free (Nat.succ_pos _) d.2 y (mem_of_superset (Ultrafilter.mem_map.mp hx) ?_)
  intro z hz
  have he : (⟨d.1, z⟩ : Carriers a) = ⟨d.1, y⟩ :=
    (show (⟨d.1, z⟩ : Carriers a) = x from hz).trans
      (show (⟨d.1, y⟩ : Carriers a) = x from hy).symm
  cases he
  rfl

private theorem locus_nowhereDense : IsNowhereDense (locus (allPoints a) (allHeights a)) := by
  rw [isNowhereDense_iff_forall_notMem_nhds]
  intro p _ hp
  obtain ⟨_, ⟨W, rfl⟩, hw, hs⟩ := ultrafilterBasis_is_basis.mem_nhds_iff.mp hp
  obtain ⟨x, hx⟩ := Ultrafilter.nonempty_of_mem (show W ∈ p from hw)
  have hc := hs (show pure x ∈ {u : Ultrafilter (Carriers a) | W ∈ u} from
    Ultrafilter.mem_pure.mpr hx)
  obtain ⟨u, hu, hu'⟩ := mem_closure_iff.mp hc _ (ultrafilter_isOpen_basic {x})
    (Ultrafilter.mem_pure.mpr rfl)
  obtain ⟨d, -, hd⟩ := hu'.1 {x} hu
  exact all_free a d x hd

private theorem all_local (d : Labels a) :
    ∃ W ∈ allPoints a d, ∀ d', W ∈ allPoints a d' → allHeights a d' = allHeights a d := by
  obtain ⟨m, d⟩ := d
  obtain ⟨W, hw, hl⟩ := (a m).localLabel d
  refine ⟨Sigma.mk m '' W, Ultrafilter.mem_map.mpr (mem_of_superset hw
    fun _ ha ↦ mem_image_of_mem _ ha), ?_⟩
  rintro ⟨j, d'⟩ hd'
  obtain ⟨_, _, _, he⟩ := Ultrafilter.nonempty_of_mem (Ultrafilter.mem_map.mp hd')
  have : m = j := congrArg Sigma.fst he
  subst j
  refine congrArg (scaled m) (hl d' (mem_of_superset (Ultrafilter.mem_map.mp hd') ?_))
  rintro x ⟨y, hy, he'⟩
  cases he'
  exact hy

private noncomputable def across (p : ∀ m, Ultrafilter (a m).Ω) : Ultrafilter (Carriers a) :=
  (hyperfilter ℕ).bind fun m ↦ (p m).map (Sigma.mk m)

private theorem sees_across {R : Set (Labels a)} {p : ∀ m, Ultrafilter (a m).Ω}
    (hr : ∀ m, Sees (a m).e (inLabel a m ⁻¹' R) (p m)) :
    Sees (allPoints a) R (across a p) := by
  intro W hw
  obtain ⟨m, hm⟩ := (mem_limit.mp hw).exists
  obtain ⟨d, hd, hd'⟩ := hr m _ (Ultrafilter.mem_map.mp hm)
  exact ⟨⟨m, d⟩, hd, Ultrafilter.mem_map.mpr hd'⟩

/-- A single basic clopen can impose an arbitrary test in each block. The test
is empty on exceptional blocks. Thus the limit of the crossings lies in the
subspace where the heights converge. -/
private theorem near_across {p : ∀ m, Ultrafilter (a m).Ω} {W : ∀ m, Set (a m).Ω}
    (hw : ∀ m, W m ∈ p m) {k : ℕ → ℕ}
    (hk : ∀ m d, W m ∈ (a m).e d → (a m).l d = k m ∨ (a m).l d = k m + 1)
    {t : ℝ} (ht : Tendsto (fun m ↦ scaled m (k m)) (hyperfilter ℕ) (𝓝 t)) :
    NearValue (allPoints a) (allHeights a) (across a p) t := by
  intro ε hε
  let good (m : ℕ) := dist (scaled m (k m)) t < ε / 2 ∧ 1 / ((m : ℝ) + 1) < ε / 2
  have step : Tendsto (fun m : ℕ ↦ 1 / ((m : ℝ) + 1)) (hyperfilter ℕ) (𝓝 0) :=
    tendsto_one_div_add_atTop_nhds_zero_nat.mono_left Nat.hyperfilter_le_atTop
  have hg : ∀ᶠ m in hyperfilter ℕ, good m :=
    (Metric.tendsto_nhds.mp ht _ (half_pos hε)).and
      (step.eventually (gt_mem_nhds (half_pos hε)))
  let T : Set (Carriers a) := {x | x.2 ∈ W x.1 ∧ good x.1}
  refine ⟨T, mem_limit.mpr (hg.mono fun m hm ↦ Ultrafilter.mem_map.mpr
    (mem_of_superset (hw m) fun x hx ↦ ⟨hx, hm⟩)), ?_⟩
  rintro ⟨m, d⟩ hd
  have hd' : {x ∈ W m | good m} ∈ (a m).e d := Ultrafilter.mem_map.mp hd
  obtain ⟨_, -, h₁, h₂⟩ := Ultrafilter.nonempty_of_mem hd'
  have hl := hk m d (mem_of_superset hd' fun _ h ↦ h.1)
  refine (dist_triangle _ (scaled m (k m)) _).trans_lt ?_
  exact (add_lt_add ((scaled_close hl).trans_lt h₂) h₁).trans_eq (add_halves ε)

private theorem combined_crossing (R : Set (Labels a))
    (h₀ : ∀ d, allHeights a d = 0 → d ∈ R) (h₁ : ∀ d, allHeights a d = 1 → d ∉ R) :
    ∃ p, Sees (allPoints a) R p ∧ Sees (allPoints a) Rᶜ p ∧
      ∃ t, NearValue (allPoints a) (allHeights a) p t := by
  have hc (m : ℕ) : Crossing (a m).e (a m).l (a m).r (inLabel a m ⁻¹' R) := by
    refine crossing_of_endpoints _ _ _ (fun d hd ↦ h₀ ⟨m, d⟩ ?_) (fun d hd ↦ h₁ ⟨m, d⟩ ?_)
    · simp [allHeights, scaled, hd]
    simp only [allHeights, scaled, hd, Nat.cast_add, Nat.cast_one]
    exact div_self (by positivity)
  unfold Crossing at hc
  choose p hr hb _ W hw k hk using hc
  have hbound (m : ℕ) : k m ≤ m + 1 := by
    obtain ⟨d, -, hd⟩ := hr m _ (hw m)
    have h := (a m).bound d
    rcases hk m d hd with he | he <;> omega
  obtain ⟨t, ht⟩ := scaled_limit k hbound
  exact ⟨_, sees_across a hr, sees_across a (R := Rᶜ) hb, t, near_across a hw hk ht⟩

/-- A Stonean compactum can have a nowhere dense subspace failing strong zero-dimensionality. -/
public theorem exists_stonean_not_stronglyZeroDimensional :
    ∃ (Ω : Type) (Y : Set (Ultrafilter Ω)),
      (CompactSpace (Ultrafilter Ω) ∧ T2Space (Ultrafilter Ω) ∧
        ExtremallyDisconnected (Ultrafilter Ω)) ∧ IsNowhereDense Y ∧
        ¬ StronglyZeroDimensionalSpace Y := by
  let a (m : ℕ) := Classical.choice (chain (m + 1))
  exact ⟨Carriers a, locus (allPoints a) (allHeights a),
    ⟨inferInstance, inferInstance, extremallyDisconnected_ultrafilter _⟩, locus_nowhereDense a,
    not_strong_of_crossings _ _ (all_local a) (combined_crossing a)⟩

end TopologyByExample.SubspaceExperiment.StoneanChains
