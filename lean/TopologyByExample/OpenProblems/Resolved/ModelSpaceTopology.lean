/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Order.Filter.CountablyGenerated
public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.Topology.Clopen
public import Mathlib.Topology.Separation.Hausdorff

/-!
# A space from sets indexed by points and numbers

Let `K` be a well-order and let `H α n` be sets of points below `α`. We put a copy of the Cantor
set at each point of `K`. The sets `H α 0` give compact open neighbourhoods of the copy at `α`, and
the sets `H α n` divide these neighbourhoods between the halves of the Cantor set. This is the
topology used by Juhász, Koszmider and Soukup in "A first countable, initially ω₁-compact but
non-compact space" (Topology and its Applications, 2009).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.GenericSpace

open Set Topology Cardinal
open Filter (Tendsto le_principal_iff tendsto_iff_comap mem_of_superset
  le_iff_ultrafilter isCountablyGenerated_biInf_principal)

/-- The combinatorial properties of the sets `H α n`. -/
structure IsGood {K : Type*} [LinearOrder K] (H : K → ℕ → Set K) : Prop where
  /-- There is no largest point. -/
  top : ∀ x : K, ∃ y, x < y
  /-- Some point has uncountably many points below it. -/
  unc : ∃ ι : K, ¬(Iio ι).Countable
  /-- A point belongs to its sets. -/
  self : ∀ α n, α ∈ H α n
  /-- The set with number `0` is the largest one. -/
  zero : ∀ α n, H α n ⊆ H α 0
  /-- The sets of a point lie below the point. -/
  le : ∀ α, H α 0 ⊆ Iic α
  /-- The points of `H α 0` that are separated from `α` by `H β n` are covered by finitely many
  sets of smaller points. -/
  fin : ∀ α β n, α < β → ∃ s : Set K, s.Finite ∧ s ⊆ Iio α ∧
    ((α ∈ H β n ∧ ∀ x ∈ H α 0, x ∈ H β n ∨ ∃ e ∈ s, x ∈ H e 0) ∨
      (α ∉ H β n ∧ ∀ x ∈ H α 0, x ∈ H β n → ∃ e ∈ s, x ∈ H e 0))
  /-- For each set of numbers countably many sets of smaller points cover the points below `α`
  whose membership in the sets of `α` is given by the set of numbers. -/
  base : ∀ α (R : Set ℕ), ∃ s : Set K, s.Countable ∧ s ⊆ Iio α ∧ ∀ γ < α,
    (∃ e ∈ s, γ ∈ H e 0) ∨ γ ∉ H α 0 ∨ (∃ n ∈ R, γ ∉ H α n) ∨ ∃ n ∉ R, γ ∈ H α n
  /-- Some set contains unboundedly many terms of a given sequence. -/
  reach : ∀ (ι : K) (g : K → K), ∃ β, ∀ ζ < ι, ∃ ζ', ζ ≤ ζ' ∧ ζ' < ι ∧ g ζ' ∈ H β 0

variable {K : Type*} [LinearOrder K]

/-- The points of the space: a copy of the Cantor set at each point of `K`. -/
structure Pt (H : K → ℕ → Set K) where
  /-- The point of the order. -/
  pt : K
  /-- The point of the Cantor set. -/
  seq : ℕ → Bool

variable {H : K → ℕ → Set K}

/-- The compact open neighbourhood of the copy of the Cantor set at `α`. -/
def nb (H : K → ℕ → Set K) (α : K) : Set (Pt H) := {p | p.pt ∈ H α 0}

/-- The part of the neighbourhood that belongs to one half of the Cantor set. -/
def part (H : K → ℕ → Set K) (α : K) (n : ℕ) : Set (Pt H) :=
  {p | (p.pt ≠ α ∧ p.pt ∈ H α n) ∨ (p.pt = α ∧ p.seq n = true)}

open Classical in
/-- The characteristic functions of all neighbourhoods and their parts. -/
noncomputable def code (p : Pt H) : (K → Bool) × (K → ℕ → Bool) :=
  (fun α ↦ decide (p ∈ nb H α), fun α n ↦ decide (p ∈ part H α n))

/-- The topology in which the neighbourhoods and their parts are open and closed. -/
noncomputable instance instTopologicalSpacePt : TopologicalSpace (Pt H) :=
  .induced code inferInstance

omit [LinearOrder K] in
theorem isClopen_nb (α : K) : IsClopen (nb H α) := by
  have h : Continuous fun p : Pt H ↦ (code p).1 α :=
    (continuous_apply α).comp (continuous_fst.comp continuous_induced_dom)
  convert (isClopen_discrete {true}).preimage h
  ext p
  simp [code]

omit [LinearOrder K] in
theorem isClopen_part (α : K) (n : ℕ) : IsClopen (part H α n) := by
  have h : Continuous fun p : Pt H ↦ (code p).2 α n := (continuous_apply n).comp
    ((continuous_apply α).comp (continuous_snd.comp continuous_induced_dom))
  convert (isClopen_discrete {true}).preimage h
  ext p
  simp [code]

omit [LinearOrder K] in
theorem ultrafilter_le_nhds (F : Ultrafilter (Pt H)) (p : Pt H)
    (h₁ : ∀ α, nb H α ∈ F ↔ p ∈ nb H α) (h₂ : ∀ α n, part H α n ∈ F ↔ p ∈ part H α n) :
    (F : Filter (Pt H)) ≤ 𝓝 p := by
  rw [nhds_induced, ← tendsto_iff_comap, nhds_prod_eq]
  refine Tendsto.prodMk (tendsto_pi_nhds.mpr fun α ↦ ?_)
    (tendsto_pi_nhds.mpr fun α ↦ tendsto_pi_nhds.mpr fun n ↦ ?_)
  · refine tendsto_nhds_of_eventually_eq ?_
    by_cases hp : p ∈ nb H α
    · filter_upwards [(h₁ α).mpr hp] with q hq
      exact decide_eq_decide.mpr (iff_of_true hq hp)
    · filter_upwards [Ultrafilter.compl_mem_iff_notMem.mpr fun h ↦ hp ((h₁ α).mp h)] with q hq
      exact decide_eq_decide.mpr (iff_of_false hq hp)
  · refine tendsto_nhds_of_eventually_eq ?_
    by_cases hp : p ∈ part H α n
    · filter_upwards [(h₂ α n).mpr hp] with q hq
      exact decide_eq_decide.mpr (iff_of_true hq hp)
    · filter_upwards [Ultrafilter.compl_mem_iff_notMem.mpr fun h ↦ hp ((h₂ α n).mp h)] with q hq
      exact decide_eq_decide.mpr (iff_of_false hq hp)

namespace IsGood

variable (hH : IsGood H)

include hH

theorem mem_nb (p : Pt H) : p ∈ nb H p.pt := hH.self _ _

theorem part_subset (α : K) (n : ℕ) : part H α n ⊆ nb H α := by
  rintro p (⟨-, h⟩ | ⟨h, -⟩)
  · exact hH.zero α n h
  · exact h ▸ hH.self _ _

theorem t2Space : T2Space (Pt H) := by
  have hinj : Function.Injective (code (H := H)) := by
    have key (p q : Pt H) (h : code p = code q) : q.pt ≤ p.pt := by
      have h₁ := congrFun (congrArg Prod.fst h) p.pt
      have h₂ : q ∈ nb H p.pt := by simpa [code, hH.mem_nb p] using h₁
      exact hH.le _ h₂
    intro p q h
    have h₁ := le_antisymm (key q p h.symm) (key p q h)
    obtain ⟨α, x⟩ := p
    obtain ⟨β, y⟩ := q
    obtain rfl : α = β := h₁
    congr 1
    ext n
    have h₂ := congrFun (congrFun (congrArg Prod.snd h) α) n
    simpa [code, part] using h₂
  exact T2Space.of_injective_continuous hinj continuous_induced_dom

theorem isCompact_nb [WellFoundedLT K] (α : K) : IsCompact (nb H α) := by
  induction α using WellFoundedLT.induction with
  | ind α ih =>
  rw [isCompact_iff_ultrafilter_le_nhds]
  intro F hF
  rw [le_principal_iff] at hF
  by_cases hex : ∃ ξ < α, nb H ξ ∈ F
  · obtain ⟨ξ, hξ, hξF⟩ := hex
    obtain ⟨p, -, hp⟩ := isCompact_iff_ultrafilter_le_nhds.mp (ih ξ hξ) F
      (le_principal_iff.mpr hξF)
    exact ⟨p, (isClopen_nb α).isClosed.mem_of_tendsto (f := id) hp hF, hp⟩
  push Not at hex
  classical
  let p : Pt H := ⟨α, fun n ↦ decide (part H α n ∈ F)⟩
  have hsm {s : Set K} (hs : s.Finite) (hsα : s ⊆ Iio α) : (⋃ e ∈ s, nb H e) ∉ F := by
    rw [Ultrafilter.finite_biUnion_mem_iff hs]
    rintro ⟨e, he, h⟩
    exact hex e (hsα he) h
  have hbig (β : K) (n : ℕ) (hβ : α < β) :
      {q : Pt H | q.pt ∈ H β n} ∈ F ↔ α ∈ H β n := by
    obtain ⟨s, hs, hsα, ⟨h₁, h₂⟩ | ⟨h₁, h₂⟩⟩ := hH.fin α β n hβ
    · refine iff_of_true ?_ h₁
      by_contra hn
      refine hsm hs hsα ?_
      filter_upwards [hF, Ultrafilter.compl_mem_iff_notMem.mpr hn] with q hq hqn
      obtain ⟨e, he, h⟩ := (h₂ _ hq).resolve_left hqn
      exact mem_biUnion he h
    · refine iff_of_false (fun hn ↦ hsm hs hsα ?_) h₁
      filter_upwards [hF, hn] with q hq hqn
      obtain ⟨e, he, h⟩ := h₂ _ hq hqn
      exact mem_biUnion he h
  refine ⟨p, hH.self α 0, ultrafilter_le_nhds F p (fun β ↦ ?_) fun β n ↦ ?_⟩
  · rcases lt_trichotomy β α with h | rfl | h
    · exact iff_of_false (hex β h) fun hp ↦ (hH.le β hp).not_gt h
    · exact iff_of_true hF (hH.self _ _)
    · exact hbig β 0 h
  · rcases lt_trichotomy β α with h | rfl | h
    · exact iff_of_false (fun hp ↦ hex β h (mem_of_superset hp (hH.part_subset β n)))
        fun hp ↦ (hH.le β (hH.part_subset β n hp)).not_gt h
    · have h₁ : p ∈ part H β n ↔ part H β n ∈ F := by
        simp [p, part.eq_1 H β n]
      exact h₁.symm
    · have h₁ : p ∈ part H β n ↔ α ∈ H β n := by simp [p, part, h.ne]
      rw [h₁, ← hbig β n h]
      have h₂ : {q : Pt H | q.pt ≠ β} ∈ F := by
        filter_upwards [hF] with q hq
        exact ((hH.le α hq).trans_lt h).ne
      constructor
      · intro hp
        filter_upwards [hp, h₂] with q hq hne
        exact (hq.resolve_right fun h ↦ hne h.1).2
      · intro hp
        filter_upwards [hp, h₂] with q hq hne
        exact Or.inl ⟨hne, hq⟩

theorem not_compactSpace [Nonempty K] : ¬CompactSpace (Pt H) := by
  intro h
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover (nb H) (fun α ↦ (isClopen_nb α).isOpen)
    fun p _ ↦ mem_iUnion.mpr ⟨p.pt, hH.mem_nb p⟩
  have hK (t : Finset K) : ∃ y, ∀ x ∈ t, x < y := by
    induction t using Finset.induction_on with
    | empty => exact ⟨Classical.arbitrary K, by simp⟩
    | insert a t _ ih =>
      obtain ⟨y, hy⟩ := ih
      obtain ⟨z, hz⟩ := hH.top (max a y)
      refine ⟨z, fun x hx ↦ ?_⟩
      rcases Finset.mem_insert.mp hx with rfl | hx
      · exact (le_max_left _ _).trans_lt hz
      · exact (hy x hx).trans ((le_max_right _ _).trans_lt hz)
  obtain ⟨y, hy⟩ := hK t
  obtain ⟨α, hα, h⟩ := mem_iUnion₂.mp (ht (mem_univ (⟨y, fun _ ↦ true⟩ : Pt H)))
  exact (hH.le α h).not_gt (hy α hα)

theorem firstCountable [WellFoundedLT K] : FirstCountableTopology (Pt H) := by
  refine ⟨fun p ↦ ?_⟩
  obtain ⟨s, hs, hsα, hb⟩ := hH.base p.pt {n | p.seq n = true}
  let W : Set (Set (Pt H)) := insert (nb H p.pt) (((fun e ↦ (nb H e)ᶜ) '' s) ∪
    ((fun n ↦ part H p.pt n) '' {n | p.seq n = true} ∪
      (fun n ↦ (part H p.pt n)ᶜ) '' {n | p.seq n ≠ true}))
  have hWc : W.Countable := ((hs.image _).union (((to_countable _).image _).union
    ((to_countable _).image _))).insert _
  have hW : ∀ w ∈ W, IsClopen w ∧ p ∈ w := by
    rintro w (rfl | ⟨e, he, rfl⟩ | ⟨n, hn, rfl⟩ | ⟨n, hn, rfl⟩)
    · exact ⟨isClopen_nb _, hH.mem_nb p⟩
    · exact ⟨(isClopen_nb _).compl, fun h ↦ (hH.le e h).not_gt (hsα he)⟩
    · exact ⟨isClopen_part _ _, Or.inr ⟨rfl, hn⟩⟩
    · exact ⟨(isClopen_part _ _).compl, fun h ↦ h.elim (fun h ↦ h.1 rfl) fun h ↦ hn h.2⟩
  have hone (q : Pt H) (hq : ∀ w ∈ W, q ∈ w) : q = p := by
    have h₀ : q ∈ nb H p.pt := hq _ (Or.inl rfl)
    have h₁ (e : K) (he : e ∈ s) : q ∉ nb H e := hq _ (Or.inr (Or.inl ⟨e, he, rfl⟩))
    have h₂ (n : ℕ) (hn : p.seq n = true) : q ∈ part H p.pt n :=
      hq _ (Or.inr (Or.inr (Or.inl ⟨n, hn, rfl⟩)))
    have h₃ (n : ℕ) (hn : p.seq n ≠ true) : q ∉ part H p.pt n :=
      hq _ (Or.inr (Or.inr (Or.inr ⟨n, hn, rfl⟩)))
    rcases (hH.le _ h₀).lt_or_eq with hlt | heq
    · exfalso
      rcases hb q.pt hlt with ⟨e, he, h⟩ | h | ⟨n, hn, h⟩ | ⟨n, hn, h⟩
      · exact h₁ e he h
      · exact h h₀
      · exact ((h₂ n hn).elim (fun h' ↦ h h'.2) fun h' ↦ hlt.ne h'.1)
      · exact h₃ n hn (Or.inl ⟨hlt.ne, h⟩)
    · obtain ⟨α, x⟩ := p
      obtain ⟨β, y⟩ := q
      obtain rfl : β = α := heq
      congr 1
      ext n : 1
      by_cases hn : x n = true
      · have := (h₂ n hn).resolve_left fun h ↦ h.1 rfl
        exact this.2.trans hn.symm
      · have h' : y n ≠ true := fun h ↦ h₃ n hn (Or.inr ⟨rfl, h⟩)
        simp only [Bool.not_eq_true] at hn h'
        rw [hn, h']
  have hnh : 𝓝 p = ⨅ w ∈ W, Filter.principal w := by
    refine le_antisymm (le_iInf₂ fun w hw ↦ le_principal_iff.mpr
      ((hW w hw).1.isOpen.mem_nhds (hW w hw).2)) ?_
    refine le_iff_ultrafilter.mpr fun F hF ↦ ?_
    have hF' (w) (hw : w ∈ W) : w ∈ F := le_principal_iff.mp (hF.trans (iInf₂_le w hw))
    obtain ⟨q, -, hq⟩ := isCompact_iff_ultrafilter_le_nhds.mp (hH.isCompact_nb p.pt) F
      (le_principal_iff.mpr (hF' _ (Or.inl rfl)))
    rwa [hone q fun w hw ↦ (hW w hw).1.isClosed.mem_of_tendsto (f := id) hq (hF' w hw)] at hq
  rw [hnh]
  exact isCountablyGenerated_biInf_principal hWc

theorem exists_initial_cover [WellFoundedLT K] {ι : K} {O : K → Set (Pt H)}
    (hO : ∀ ζ < ι, IsOpen (O ζ)) (hc : ∀ p, ∃ ζ < ι, p ∈ O ζ) :
    ∃ ζ < ι, ∀ p, ∃ η ≤ ζ, p ∈ O η := by
  by_contra! h
  have h' (ζ : K) : ∃ p, ζ < ι → ∀ η ≤ ζ, p ∉ O η := by
    by_cases hζ : ζ < ι
    · obtain ⟨p, hp⟩ := h ζ hζ
      exact ⟨p, fun _ ↦ hp⟩
    · exact ⟨⟨ζ, fun _ ↦ true⟩, fun h ↦ (hζ h).elim⟩
  choose p hp using h'
  obtain ⟨β, hβ⟩ := hH.reach ι fun ζ ↦ (p ζ).pt
  obtain ⟨t, htι, ht, hcov⟩ := (hH.isCompact_nb β).elim_finite_subcover_image (b := Iio ι)
    (c := O) hO fun q _ ↦ by simpa using hc q
  obtain ⟨ζ₀, hζ₀, -⟩ := hc ⟨β, fun _ ↦ true⟩
  obtain ⟨ζ, hζ, hle⟩ : ∃ ζ < ι, ∀ η ∈ t, η ≤ ζ := by
    rcases t.eq_empty_or_nonempty with rfl | hne
    · exact ⟨ζ₀, hζ₀, by simp⟩
    · exact ⟨_, htι (ht.exists_maximal hne).choose_spec.1,
        fun η hη ↦ le_of_not_gt fun hlt ↦ ((ht.exists_maximal hne).choose_spec.not_gt hη) hlt⟩
  obtain ⟨ζ', h₁, h₂, h₃⟩ := hβ ζ hζ
  obtain ⟨η, hη, h₄⟩ := mem_iUnion₂.mp (hcov (show p ζ' ∈ nb H β from h₃))
  exact hp ζ' h₂ η ((hle η hη).trans h₁) h₄

end IsGood

/-- Every open cover with at most `ℵ₁` elements has a finite subcover. -/
theorem IsGood.exists_finite_subcover {K : Type} [LinearOrder K] [WellFoundedLT K]
    {H : K → ℕ → Set K} (hH : IsGood H) (𝒰 : Set (Set (Pt H)))
    (hc : #𝒰 ≤ (ℵ₁ : Cardinal.{0})) (ho : ∀ U ∈ 𝒰, IsOpen U) (hu : ⋃₀ 𝒰 = Set.univ) :
    ∃ 𝒱 ⊆ 𝒰, 𝒱.Finite ∧ ⋃₀ 𝒱 = Set.univ := by
  obtain ⟨ι₀, hι₀⟩ := hH.unc
  let Q : K → Prop := fun ι ↦ ∃ O : K → Set (Pt H), (∀ ζ < ι, O ζ ∈ 𝒰) ∧ ∀ p, ∃ ζ < ι, p ∈ O ζ
  obtain ⟨U₀, hU₀, -⟩ : ∃ U ∈ 𝒰, (⟨ι₀, fun _ ↦ true⟩ : Pt H) ∈ U := by
    rw [← mem_sUnion, hu]
    trivial
  have key (S : Set K) (hS : #𝒰 ≤ #S) : ∃ O : K → Set (Pt H), (∀ ζ ∈ S, O ζ ∈ 𝒰) ∧
      ∀ U ∈ 𝒰, ∃ ζ ∈ S, O ζ = U := by
    obtain ⟨f⟩ : Nonempty (𝒰 ↪ S) := hS
    classical
    refine ⟨fun ζ ↦ if h : ∃ U : 𝒰, (f U : K) = ζ then h.choose.val else U₀, fun ζ _ ↦ ?_,
      fun U hU ↦ ⟨f ⟨U, hU⟩, (f ⟨U, hU⟩).property, ?_⟩⟩
    · dsimp only
      split_ifs with h
      · exact h.choose.property
      · exact hU₀
    · have h : ∃ V : 𝒰, (f V : K) = f ⟨U, hU⟩ := ⟨_, rfl⟩
      dsimp only
      rw [dite_eq_left h]
      exact congrArg Subtype.val (f.injective (Subtype.ext h.choose_spec))
  have hQ₀ : Q ι₀ := by
    obtain ⟨O, h₁, h₂⟩ := key (Iio ι₀) (hc.trans (by
      rw [← not_lt, lt_aleph_one_iff, le_aleph0_iff_set_countable]
      exact hι₀))
    refine ⟨O, h₁, fun p ↦ ?_⟩
    obtain ⟨U, hU, hp⟩ : ∃ U ∈ 𝒰, p ∈ U := by
      rw [← mem_sUnion, hu]
      trivial
    obtain ⟨ζ, hζ, rfl⟩ := h₂ U hU
    exact ⟨ζ, hζ, hp⟩
  obtain ⟨ι, ⟨O, h₁, h₂⟩, hmin⟩ := WellFounded.has_min (wellFounded_lt (α := K)) {ι | Q ι}
    ⟨ι₀, hQ₀⟩
  obtain ⟨ζ, hζ, h₃⟩ := hH.exists_initial_cover (fun η hη ↦ ho _ (h₁ η hη)) h₂
  by_cases hfin : (Iic ζ).Finite
  · refine ⟨O '' Iic ζ, ?_, hfin.image _, ?_⟩
    · rintro _ ⟨η, hη, rfl⟩
      exact h₁ η (lt_of_le_of_lt hη hζ)
    · refine Set.eq_univ_of_forall fun p ↦ ?_
      obtain ⟨η, hη, hp⟩ := h₃ p
      exact ⟨_, ⟨η, hη, rfl⟩, hp⟩
  exfalso
  have hinf : (Iio ζ).Infinite := fun h ↦ hfin (by
    rw [← insert_Iio]
    exact h.insert ζ)
  have hcard : #(Iic ζ) = #(Iio ζ) := by
    have := hinf.to_subtype
    rw [← insert_Iio, mk_insert (by simp), add_one_eq (aleph0_le_mk _)]
  obtain ⟨e⟩ := Cardinal.eq.mp hcard
  classical
  refine hmin ζ ⟨fun η ↦ if h : η < ζ then O (e.symm ⟨η, h⟩) else U₀, fun η hη ↦ ?_,
    fun p ↦ ?_⟩ hζ
  · dsimp only
    rw [dite_eq_left hη]
    exact h₁ _ (lt_of_le_of_lt (e.symm ⟨η, hη⟩).property hζ)
  · obtain ⟨η, hη, hp⟩ := h₃ p
    have h₄ : (e ⟨η, hη⟩ : K) < ζ := (e ⟨η, hη⟩).property
    refine ⟨e ⟨η, hη⟩, h₄, ?_⟩
    dsimp only
    rw [dite_eq_left h₄]
    simpa using hp

/-- The combinatorial properties give a first countable Hausdorff space that is not compact and in
which every open cover with at most `ℵ₁` elements has a finite subcover. -/
theorem IsGood.exists_space {K : Type} [LinearOrder K] [WellFoundedLT K] [Nonempty K]
    {H : K → ℕ → Set K} (hH : IsGood H) :
    ∃ (X : Type) (_ : TopologicalSpace X),
      T2Space X ∧ FirstCountableTopology X ∧ ¬CompactSpace X ∧
      ∀ 𝒰 : Set (Set X), #𝒰 ≤ (ℵ₁ : Cardinal.{0}) → (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = Set.univ →
        ∃ 𝒱 ⊆ 𝒰, 𝒱.Finite ∧ ⋃₀ 𝒱 = Set.univ :=
  ⟨Pt H, inferInstance, hH.t2Space, hH.firstCountable, hH.not_compactSpace,
    hH.exists_finite_subcover⟩

end TopologyByExample.OpenProblems.Resolved.GenericSpace
