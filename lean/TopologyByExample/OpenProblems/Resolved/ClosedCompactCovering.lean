/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
import TopologyByExample.Cardinals.Inequalities

/-!
# Closed maps on spaces with a `σ`-point-discrete `sn`-network under CH

Let `X` be a regular space with a `σ`-point-discrete `sn`-network, and let `f` be a closed
continuous map from `X` onto a space `Y`. Under the continuum hypothesis `f` is compact-covering.

The main step concerns a countable subset `S` of `X` such that every infinite subset of `S` has an
accumulation point. If no infinite subset of `S` converged, then for each of the point-discrete
families `ℱ` some infinite subset of `S` would have accumulation points in countably many members of
`ℱ` only. By a diagonal construction we get an infinite set whose infinite subsets all accumulate
at the same members, and this set converges.

This gives one direction of Question 5.5 in the survey of S. Lin and J. Zhang on point-countable
covers: a positive answer is consistent with ZFC.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.ClosedCompactCovering

open SpmAndArxivSurveys

/-! ### Choices and diagonal sets -/

/-- Injective choice from sets that are at least as large as the index set. -/
private theorem exists_choice {ι α : Type} (A : ι → Set α) (h : ∀ i, #ι ≤ #(A i)) :
    ∃ c : ι → α, Function.Injective c ∧ ∀ i, c i ∈ A i := by
  classical
  obtain ⟨_, _, hord⟩ := exists_ord_eq_type_lt ι
  have hex (i : ι) (p : ∀ j, j < i → α) : ∃ x ∈ A i, ∀ j (hj : j < i), p j hj ≠ x := by
    by_contra! H
    have h1 : A i ⊆ range fun j : Iio i ↦ p j.val j.property := fun x hx ↦ by
      obtain ⟨j, hj, h⟩ := H x hx
      exact ⟨⟨j, hj⟩, h⟩
    exact absurd ((mk_le_mk_of_subset h1).trans mk_range_le)
      (not_le.mpr ((mk_Iio_lt i hord).trans_le (h i)))
  choose g hg hne using hex
  let c : ι → α := WellFoundedLT.fix g
  have hc (i : ι) : c i = g i fun j _ ↦ c j := WellFoundedLT.fix_eq g i
  have hlt {i j : ι} (hij : i < j) : c i ≠ c j := by
    have h := hne j (fun k _ ↦ c k) i hij
    rwa [← hc j] at h
  refine ⟨c, fun i j hij ↦ ?_, fun i ↦ by rw [hc i]; exact hg _ _⟩
  by_contra h
  rcases lt_or_gt_of_ne h with h | h
  exacts [hlt h hij, hlt h hij.symm]

/-- Countably many dense and open conditions on infinite sets can be met at the same time. -/
private theorem exists_diagonal {α : Type} (P : ℕ → Set α → Prop) {T : Set α} (hT : T.Infinite)
    (hd : ∀ n, ∀ T' ⊆ T, T'.Infinite → ∃ T'' ⊆ T', T''.Infinite ∧ P n T'')
    (ho : ∀ n T' T'', P n T' → (T'' \ T').Finite → P n T'') :
    ∃ T' ⊆ T, T'.Infinite ∧ ∀ n, P n T' := by
  let Q := {T' : Set α // T' ⊆ T ∧ T'.Infinite}
  have hstep (n : ℕ) (q : Q) : ∃ q' : Q, q'.val ⊆ q.val ∧ P n q'.val := by
    obtain ⟨T'', h1, h2, h3⟩ := hd n q.val q.property.1 q.property.2
    exact ⟨⟨T'', h1.trans q.property.1, h2⟩, h1, h3⟩
  choose s hs hsP using hstep
  let R (n : ℕ) : Q := Nat.rec ⟨T, subset_rfl, hT⟩ s n
  have hR (n : ℕ) : R (n + 1) = s n (R n) := rfl
  have hanti : Antitone fun n ↦ (R n).val := antitone_nat_of_succ_le fun n ↦ hs n (R n)
  obtain ⟨c, hc, hcR⟩ := exists_choice (fun n ↦ (R n).val) fun n ↦ by
    rw [mk_nat]
    exact infinite_iff.mp (infinite_coe_iff.mpr (R n).property.2)
  refine ⟨range c, range_subset_iff.mpr fun n ↦ (R n).property.1 (hcR n),
    infinite_range_of_injective hc, fun n ↦ ho n _ _ (hsP n (R n)) ?_⟩
  refine ((finite_Iio (n + 1)).image c).subset ?_
  rintro _ ⟨⟨k, rfl⟩, hk⟩
  refine ⟨k, ?_, rfl⟩
  by_contra h
  exact hk (hanti (not_lt.mp h) (hcR k))

/-! ### Accumulation points -/

variable {X : Type} [TopologicalSpace X]

/-- The points whose neighbourhoods contain infinitely many points of the set. -/
private def Acc (T : Set X) : Set X := {x | ∀ U, IsOpen U → x ∈ U → (T ∩ U).Infinite}

/-- The set converges to the point. -/
private def Conv (T : Set X) (z : X) : Prop := ∀ U, IsOpen U → z ∈ U → (T \ U).Finite

private theorem Acc.mono {T T' : Set X} (h : (T \ T').Finite) : Acc T ⊆ Acc T' := by
  intro x hx U hU hxU
  refine fun hf ↦ hx U hU hxU ((h.union hf).subset fun y hy ↦ ?_)
  by_cases hy' : y ∈ T'
  exacts [.inr ⟨hy', hy.2⟩, .inl ⟨hy.1, hy'⟩]

/-- All subsets of the set are closed. -/
private def Scattered (D : Set X) : Prop := ∀ S ⊆ D, IsClosed S

private theorem Scattered.not_acc {D : Set X} (hD : Scattered D) {x : X} : x ∉ Acc D := fun hx ↦ by
  refine hx (D \ {x})ᶜ (hD _ sdiff_subset).isOpen_compl (fun h ↦ h.2 rfl)
    ((finite_singleton x).subset fun y hy ↦ ?_)
  by_contra h
  exact hy.2 ⟨hy.1, h⟩

private theorem scattered_of_not_acc [T1Space X] {D : Set X} (hD : Acc D = ∅) : Scattered D := by
  refine fun S hS ↦ isOpen_compl_iff.mp (isOpen_iff_forall_mem_open.mpr fun x hx ↦ ?_)
  have h1 : x ∉ Acc D := hD ▸ notMem_empty x
  simp only [Acc, mem_ofPred_eq, not_forall, not_infinite] at h1
  obtain ⟨U, hU, hxU, hf⟩ := h1
  exact ⟨U \ (S ∩ U), fun y hy hyS ↦ hy.2 ⟨hyS, hy.1⟩,
    hU.sdiff (hf.subset (inter_subset_inter_left _ hS)).isClosed, hxU, fun h ↦ hx h.1⟩

private theorem Scattered.finite {D K : Set X} (hD : Scattered D) (hK : IsCompact K) (h : D ⊆ K) :
    D.Finite := by
  by_contra hinf
  obtain ⟨x, -, hx⟩ := Set.Infinite.exists_accPt_of_subset_isCompact hinf hK h
  have h1 := accPt_iff_nhds.mp hx _ ((hD _ (sdiff_subset (t := {x}))).isOpen_compl.mem_nhds
    fun h ↦ h.2 rfl)
  obtain ⟨y, hy, hyx⟩ := h1
  exact hy.1 ⟨hy.2, hyx⟩

/-- Points chosen from distinct members of a point-discrete family. -/
private theorem scattered_choice {ℱ : Set (Set X)} (hℱ : IsPointDiscreteFamily ℱ) {ι : Type}
    {G : ι → Set X} (hG : Function.Injective G) (hGℱ : ∀ i, G i ∈ ℱ) {p : ι → X}
    (hp : ∀ i, p i ∈ G i) : Scattered (range p) := by
  classical
  have hne (P : ↥(ℱ \ {∅})) : P.val.Nonempty := ne_empty_iff_nonempty.mp P.property.2
  let q : ↥(ℱ \ {∅}) → X := fun P ↦ if h : ∃ i, G i = P.val then p h.choose else (hne P).some
  have hq (P) : q P ∈ P.val := by
    by_cases h : ∃ i, G i = P.val
    · have h1 : q P = p h.choose := dite_eq_left h
      have h2 := hp h.choose
      rw [h.choose_spec] at h2
      rwa [h1]
    · have h1 : q P = (hne P).some := dite_eq_right h
      rw [h1]
      exact (hne P).some_mem
  obtain ⟨hcl, hd⟩ := hℱ q hq
  have hsub : range p ⊆ range q := by
    rintro _ ⟨i, rfl⟩
    have h : ∃ j, G j = G i := ⟨i, rfl⟩
    refine ⟨⟨G i, hGℱ i, ne_empty_iff_nonempty.mpr ⟨_, hp i⟩⟩, ?_⟩
    have h1 : q ⟨G i, hGℱ i, ne_empty_iff_nonempty.mpr ⟨_, hp i⟩⟩ = p h.choose := dite_eq_left h
    rw [h1, hG h.choose_spec]
  intro S hS
  refine isClosed_of_closure_subset fun x hx ↦ ?_
  have hxq : x ∈ range q := closure_minimal (hS.trans hsub) hcl hx
  obtain ⟨U, hU, hUq⟩ := isOpen_inter_eq_singleton_of_mem_discrete hd hxq
  obtain ⟨y, hyU, hyS⟩ := mem_closure_iff.mp hx U hU (hUq.ge rfl).1
  have : y = x := hUq.le ⟨hyU, hsub (hS hyS)⟩
  exact this ▸ hyS

/-! ### Convergent subsets -/

section

variable [RegularSpace X] {ℬ : X → Set (Set X)} {ℱ : ℕ → Set (Set X)}

/-- If no infinite subset converges, then some infinite subset accumulates only at countably many
members of a given point-discrete family. -/
private theorem exists_countable_trace (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) {𝒢 : Set (Set X)}
    (h𝒢 : IsPointDiscreteFamily 𝒢) {T : Set X} (hTc : T.Countable) (hT : T.Infinite)
    (hconv : ∀ T' ⊆ T, T'.Infinite → ∀ z, ¬ Conv T' z) :
    ∃ T' ⊆ T, T'.Infinite ∧ {G ∈ 𝒢 | (Acc T' ∩ G).Nonempty}.Countable := by
  by_contra! H
  let ι := {T' : Set X // T' ⊆ T ∧ T'.Infinite}
  have hι : #ι ≤ ℵ₁ := by
    refine le_trans ?_ hCH.le
    have h1 : #ι ≤ #(𝒫 T) := mk_subtype_mono fun T' h ↦ h.1
    refine h1.trans ?_
    rw [mk_powerset]
    exact (power_le_power_left two_ne_zero (mk_le_aleph0_iff.mpr hTc.to_subtype)).trans
      two_power_aleph0.le
  obtain ⟨G, hG, hG𝒢⟩ := exists_choice (fun T' : ι ↦ {G ∈ 𝒢 | (Acc T'.val ∩ G).Nonempty})
    fun T' ↦ hι.trans (by
      have h1 := H T'.val T'.property.1 T'.property.2
      rw [← le_aleph0_iff_set_countable, not_le, ← Order.succ_le_iff, succ_aleph0] at h1
      exact h1)
  choose z hz hzG using fun T' ↦ (hG𝒢 T').2
  have hE := scattered_choice h𝒢 hG (fun T' ↦ (hG𝒢 T').1) hzG
  let t : ι := ⟨T, subset_rfl, hT⟩
  have ho : IsOpen (range z \ {z t})ᶜ := (hE _ sdiff_subset).isOpen_compl
  obtain ⟨V, hV, hzV, hVU⟩ : ∃ V, IsOpen V ∧ z t ∈ V ∧
      closure V ⊆ (range z \ {z t})ᶜ := by
    obtain ⟨C, hC, hCc, hCU⟩ := exists_mem_nhds_isClosed_subset
      (ho.mem_nhds fun h ↦ h.2 rfl : (range z \ {z t})ᶜ ∈ 𝓝 (z t))
    exact ⟨interior C, isOpen_interior, mem_interior_iff_mem_nhds.mpr hC,
      (closure_minimal interior_subset hCc).trans hCU⟩
  have h1 := hconv (T ∩ V) inter_subset_left (hz t V hV hzV) (z t)
  simp only [Conv, not_forall] at h1
  obtain ⟨W, hW, hzW, hinf⟩ := h1
  let t' : ι := ⟨(T ∩ V) \ W, sdiff_subset.trans inter_subset_left, hinf⟩
  have h2 : z t' ∈ closure V := by
    refine mem_closure_iff.mpr fun O hO hzO ↦ ?_
    obtain ⟨y, hy, hyO⟩ := (hz t' O hO hzO).nonempty
    exact ⟨y, hyO, hy.1.2⟩
  have h3 : z t' = z t := by
    by_contra h
    exact hVU h2 ⟨mem_range_self _, h⟩
  refine hz t' W hW (h3 ▸ hzW) (finite_empty.subset ?_)
  rintro y ⟨hy, hyW⟩
  exact hy.2 hyW

/-- A countable infinite set all of whose infinite subsets have accumulation points contains an
infinite set that converges. -/
private theorem exists_conv (hCH : 𝔠 = (ℵ₁ : Cardinal.{0}))
    (hℬ : IsSnNetwork ℬ) (hℱ : (⋃ x, ℬ x) = ⋃ n, ℱ n)
    (hd : ∀ n, IsPointDiscreteFamily (ℱ n)) {S : Set X} (hSc : S.Countable) (hS : S.Infinite)
    (hacc : ∀ T ⊆ S, T.Infinite → (Acc T).Nonempty) :
    ∃ T ⊆ S, T.Infinite ∧ ∃ z, Conv T z := by
  by_contra! H
  obtain ⟨T, hTS, hT, hTc⟩ := exists_diagonal
    (fun n T ↦ {G ∈ ℱ n | (Acc T ∩ G).Nonempty}.Countable) hS
    (fun n T hTS hT ↦ exists_countable_trace hCH (hd n) (hSc.mono hTS) hT
      fun T' h ↦ H T' (h.trans hTS))
    (fun n T' T'' h hf ↦ Countable.mono
      (fun G (hG : G ∈ ℱ n ∧ (Acc T'' ∩ G).Nonempty) ↦
        (⟨hG.1, hG.2.mono (inter_subset_inter_left _ (Acc.mono hf))⟩ :
          G ∈ ℱ n ∧ (Acc T' ∩ G).Nonempty)) h)
  have h𝒢 : (⋃ n, {G ∈ ℱ n | (Acc T ∩ G).Nonempty}).Countable := countable_iUnion hTc
  obtain ⟨z₀, hz₀⟩ := hacc T hTS hT
  have hmem {z : X} (hz : z ∈ Acc T) {G : Set X} (hG : G ∈ ℬ z) :
      G ∈ ⋃ n, {G ∈ ℱ n | (Acc T ∩ G).Nonempty} := by
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hℱ.le (mem_iUnion.mpr ⟨z, hG⟩))
    exact mem_iUnion.mpr ⟨n, hn, z, hz, (hℬ.1 z).2.1 G hG⟩
  obtain ⟨G₀, hG₀⟩ := (hℬ.1 z₀).1
  obtain ⟨e, he⟩ := h𝒢.exists_eq_range ⟨G₀, hmem hz₀ hG₀⟩
  obtain ⟨T', hT'T, hT', hP⟩ := exists_diagonal (fun n T' ↦ Acc T' ∩ e n = ∅ ∨
      ∀ T'' : Set X, T''.Infinite → (T'' \ T').Finite → (Acc T'' ∩ e n).Nonempty) hT
    (fun n T' _ hT' ↦ by
      by_cases h : ∃ T'' ⊆ T', T''.Infinite ∧ Acc T'' ∩ e n = ∅
      · obtain ⟨T'', h1, h2, h3⟩ := h
        exact ⟨T'', h1, h2, .inl h3⟩
      · push Not at h
        refine ⟨T', subset_rfl, hT', .inr fun T'' h1 h2 ↦ ?_⟩
        have h3 : (T'' ∩ T').Infinite := fun hf ↦ h1 ((hf.union h2).subset fun y hy ↦ by
          by_cases hy' : y ∈ T'
          exacts [.inl ⟨hy, hy'⟩, .inr ⟨hy, hy'⟩])
        exact (h _ inter_subset_right h3).mono (inter_subset_inter_left _
          (Acc.mono (by rw [sdiff_eq_empty.mpr inter_subset_left]; exact finite_empty))))
    (fun n T' T'' h hf ↦ h.imp
      (fun h ↦ subset_empty_iff.mp ((inter_subset_inter_left _ (Acc.mono hf)).trans h.le))
      fun h T₃ h1 h2 ↦ h T₃ h1 ((h2.union hf).subset fun y hy ↦ by
        by_cases hy' : y ∈ T''
        exacts [.inr ⟨hy', hy.2⟩, .inl ⟨hy.1, hy'⟩]))
  obtain ⟨z, hz⟩ := hacc T' (hT'T.trans hTS) hT'
  refine H T' (hT'T.trans hTS) hT' z fun U hU hzU ↦ ?_
  obtain ⟨G, hG, hGU⟩ := hℬ.2.2 z U hU hzU
  obtain ⟨n, rfl⟩ := he.le (hmem (Acc.mono
    (by rw [sdiff_eq_empty.mpr hT'T]; exact finite_empty) hz) hG)
  have hzG := (hℬ.1 z).2.1 _ hG
  by_contra hinf
  rcases hP n with h | h
  · exact notMem_empty z (h.le ⟨hz, hzG⟩)
  · obtain ⟨y, hy, hyG⟩ := h _ hinf (by
      rw [sdiff_eq_empty.mpr sdiff_subset]
      exact finite_empty)
    refine hy U hU (hGU hyG) (finite_empty.subset ?_)
    rintro w ⟨hw, hwU⟩
    exact hw.2 hwU

/-- The points of a countable set and the limits of its convergent subsets form a compact set if
every infinite subset has an accumulation point. -/
private theorem exists_compact (hCH : 𝔠 = (ℵ₁ : Cardinal.{0}))
    (hℬ : IsSnNetwork ℬ) (hℱ : (⋃ x, ℬ x) = ⋃ n, ℱ n)
    (hd : ∀ n, IsPointDiscreteFamily (ℱ n)) {D : Set X} (hDc : D.Countable)
    (hacc : ∀ T ⊆ D, T.Infinite → (Acc T).Nonempty) : ∃ Z, D ⊆ Z ∧ IsCompact Z := by
  let Z : Set X := D ∪ {z | ∃ T ⊆ D, T.Infinite ∧ Conv T z}
  have hZD : Z ⊆ closure D := by
    rintro z (hz | ⟨T, hTD, hT, hz⟩)
    · exact subset_closure hz
    · refine mem_closure_iff.mpr fun O hO hzO ↦ ?_
      by_contra h
      refine hT ((hz O hO hzO).subset fun y hy ↦ ⟨hy, fun hyO ↦ h ⟨y, hyO, hTD hy⟩⟩)
  have h𝒢 (n : ℕ) : {G ∈ ℱ n | (D ∩ G).Infinite}.Finite := by
    by_contra hinf
    let e := (show {G ∈ ℱ n | (D ∩ G).Infinite}.Infinite from hinf).natEmbedding
    obtain ⟨c, hc, hcG⟩ := exists_choice (fun k ↦ D ∩ (e k).val) fun k ↦ by
      rw [mk_nat]
      exact infinite_iff.mp (infinite_coe_iff.mpr (e k).property.2)
    have h1 := scattered_choice (hd n) (G := fun k ↦ (e k).val)
      (Subtype.val_injective.comp e.injective) (fun k ↦ (e k).property.1) fun k ↦ (hcG k).2
    obtain ⟨x, hx⟩ := hacc (range c) (range_subset_iff.mpr fun k ↦ (hcG k).1)
      (infinite_range_of_injective hc)
    exact h1.not_acc hx
  refine ⟨Z, subset_union_left, isCompact_of_finite_subcover fun {ι} U hU hZU ↦ ?_⟩
  rcases Z.eq_empty_or_nonempty with hZ | hZ
  · exact ⟨∅, by simp [hZ]⟩
  have hreg (z : Z) : ∃ V, IsOpen V ∧ z.val ∈ V ∧ ∃ i, closure V ⊆ U i := by
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hZU z.property)
    obtain ⟨C, hC, hCc, hCU⟩ := exists_mem_nhds_isClosed_subset ((hU i).mem_nhds hi)
    exact ⟨interior C, isOpen_interior, mem_interior_iff_mem_nhds.mpr hC, i,
      (closure_minimal interior_subset hCc).trans hCU⟩
  choose V hVo hzV i hVU using hreg
  -- countably many of the sets `V z` cover `Z`
  let 𝒩 : Set (Set X) := (⋃ n, {G ∈ ℱ n | (D ∩ G).Infinite}) ∪ (fun d ↦ {d}) '' D
  have h𝒩 : 𝒩.Countable := (countable_iUnion fun n ↦ (h𝒢 n).countable).union (hDc.image _)
  have hnet (z : Z) : ∃ N ∈ 𝒩, z.val ∈ N ∧ N ⊆ V z := by
    obtain ⟨z, hz | ⟨T, hTD, hT, hz⟩⟩ := z
    · exact ⟨{z}, .inr ⟨z, hz, rfl⟩, rfl, singleton_subset_iff.mpr (hzV _)⟩
    · let z' : Z := ⟨z, .inr ⟨T, hTD, hT, hz⟩⟩
      obtain ⟨G, hG, hGV⟩ := hℬ.2.2 z (V z') (hVo z') (hzV z')
      obtain ⟨n, hn⟩ := mem_iUnion.mp (hℱ.le (mem_iUnion.mpr ⟨z, hG⟩))
      refine ⟨G, .inl (mem_iUnion.mpr ⟨n, hn, fun hf ↦ ?_⟩), (hℬ.1 z).2.1 G hG, hGV⟩
      -- the infinitely many points of `T` outside `G` form a sequence that converges to `z`
      have hinf : (T \ G).Infinite := fun h' ↦ hT ((h'.union hf).subset fun y hy ↦ by
        by_cases hyG : y ∈ G
        exacts [.inr ⟨hTD hy, hyG⟩, .inl ⟨hy, hyG⟩])
      let s := hinf.natEmbedding
      have hs : Tendsto (fun k ↦ (s k).val) atTop (𝓝 z) := by
        refine tendsto_nhds.mpr fun O hO hzO ↦ ?_
        have h1 := ((hz O hO hzO).preimage
          (Subtype.val_injective.comp s.injective).injOn).compl_mem_cofinite
        rw [Nat.cofinite_eq_atTop] at h1
        filter_upwards [h1] with k hk
        by_contra hkO
        exact hk ⟨(s k).property.1, hkO⟩
      obtain ⟨k, hk⟩ := (hℬ.2.1 z G hG _ hs).exists
      exact (s k).property.2 hk
  obtain ⟨A, hAc, hAZ⟩ : ∃ A : Set Z, A.Countable ∧ Z ⊆ ⋃ z ∈ A, V z := by
    choose N hN hzN hNV using hnet
    have h1 : (range N).Countable := h𝒩.mono (range_subset_iff.mpr hN)
    choose w hw using fun M : range N ↦ M.property
    refine ⟨range w, @countable_range _ _ h1.to_subtype w, fun z hz ↦ ?_⟩
    refine mem_iUnion₂.mpr ⟨_, mem_range_self ⟨_, mem_range_self ⟨z, hz⟩⟩, hNV _ ?_⟩
    rw [hw]
    exact hzN ⟨z, hz⟩
  obtain ⟨a, ha⟩ := hAc.exists_eq_range (by
    obtain ⟨z, hz⟩ := hZ
    obtain ⟨a, ha, -⟩ := mem_iUnion₂.mp (hAZ hz)
    exact ⟨a, ha⟩)
  have haZ (z : X) (hz : z ∈ Z) : ∃ k, z ∈ V (a k) := by
    obtain ⟨b, hb, hzb⟩ := mem_iUnion₂.mp (hAZ hz)
    obtain ⟨k, rfl⟩ := ha.le hb
    exact ⟨k, hzb⟩
  classical
  by_contra! H
  have hpt (k : ℕ) : ∃ d ∈ D, ∀ j ≤ k, d ∉ V (a j) := by
    have h1 := H ((Finset.range (k + 1)).image fun j ↦ i (a j))
    obtain ⟨z, hz, hzU⟩ := not_subset.mp h1
    have h2 : IsOpen (⋂ j ∈ Finset.range (k + 1), (closure (V (a j)))ᶜ) :=
      isOpen_biInter_finset fun j _ ↦ isClosed_closure.isOpen_compl
    obtain ⟨d, hd, hdD⟩ := mem_closure_iff.mp (hZD hz) _ h2 (mem_iInter₂.mpr fun j hj hzj ↦
      hzU (mem_iUnion₂.mpr ⟨_, Finset.mem_image_of_mem _ hj, hVU _ hzj⟩))
    exact ⟨d, hdD, fun j hj hdj ↦ mem_iInter₂.mp hd j
      (Finset.mem_range.mpr (Nat.lt_succ_of_le hj)) (subset_closure hdj)⟩
  choose d hdD hdV using hpt
  have hfin (k : ℕ) : (range d ∩ V (a k)).Finite := by
    refine ((finite_Iio k).image d).subset ?_
    rintro _ ⟨⟨j, rfl⟩, hj⟩
    exact ⟨j, not_le.mp fun h ↦ hdV j k h hj, rfl⟩
  have hinf : (range d).Infinite := fun hf ↦ by
    choose k hk using fun x : range d ↦ haZ x.val (.inl (range_subset_iff.mpr hdD x.property))
    have := hf.to_subtype
    obtain ⟨m, hm⟩ := (finite_range k).bddAbove
    exact hdV m _ (hm (mem_range_self ⟨d m, mem_range_self m⟩)) (hk _)
  have hrD : range d ⊆ D := range_subset_iff.mpr hdD
  obtain ⟨T, hTd, hT, z, hz⟩ := exists_conv hCH hℬ hℱ hd (countable_range d) hinf
    fun T hT ↦ hacc T (hT.trans hrD)
  obtain ⟨k, hk⟩ := haZ z (.inr ⟨T, hTd.trans hrD, hT, hz⟩)
  exact hT (((hz _ (hVo _) hk).union (hfin k)).subset fun y hy ↦ by
    by_cases hyV : y ∈ V (a k)
    exacts [.inr ⟨hTd hy, hyV⟩, .inl ⟨hy, hyV⟩])

end

/-! ### The theorem -/

/-- Under the continuum hypothesis, closed maps on regular spaces with a `σ`-point-discrete
`sn`-network are compact-covering. -/
public theorem op4371_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    LinZhangClosedMapRegularSigmaPointDiscreteSnCompactCovering := by
  classical
  intro X Y _ _ _ f hf hfc hfs ⟨ℬ, hℬ, ℱ, hℱ, hd⟩
  have hT1 : T1Space X := ⟨fun x ↦ by
    obtain ⟨G, hG⟩ := (hℬ.1 x).1
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hℱ.le (mem_iUnion.mpr ⟨x, hG⟩))
    exact scattered_choice (hd n) (ι := Unit) (G := fun _ ↦ G) (fun _ _ _ ↦ rfl) (fun _ ↦ hn)
      (p := fun _ ↦ x) (fun _ ↦ (hℬ.1 x).2.1 G hG) _ (by rintro _ rfl; exact ⟨(), rfl⟩)⟩
  have hT3 : T3Space X := {}
  have hT2 : T2Space X := @T25Space.t2Space X _ (@T3Space.t25Space X _ hT3)
  have hT1Y : T1Space Y := ⟨fun y ↦ by
    obtain ⟨x, rfl⟩ := hfs y
    simpa using hfc _ (isClosed_singleton (x := x))⟩
  have hsc {D : Set X} (hD : Scattered D) : Scattered (f '' D) := fun S hS ↦ by
    have h1 : f '' (D ∩ f ⁻¹' S) = S := by
      rw [image_inter_preimage, inter_eq_right.mpr hS]
    rw [← h1]
    exact hfc _ (hD _ inter_subset_left)
  refine ⟨hf, hfs, fun K hK ↦ ?_⟩
  -- distinct members of `ℱ n` with distinct values in `K`
  have hfinite (n : ℕ) {ι : Type} {G : ι → Set X} (hG : Function.Injective G)
      (hGℱ : ∀ i, G i ∈ ℱ n) {y : ι → Y} (hy : Function.Injective y)
      (hyG : ∀ i, y i ∈ f '' G i ∩ K) : Finite ι := by
    choose x hx hxy using fun i ↦ (hyG i).1
    have h1 := hsc (scattered_choice (hd n) hG hGℱ hx)
    rw [← range_comp, show f ∘ x = y from funext hxy] at h1
    have := (h1.finite hK (range_subset_iff.mpr fun i ↦ (hyG i).2)).to_subtype
    exact Finite.of_injective_finite_range hy
  have h𝒢 (n : ℕ) : {G ∈ ℱ n | (f '' G ∩ K).Infinite}.Finite := by
    by_contra hinf
    let e := (show {G ∈ ℱ n | (f '' G ∩ K).Infinite}.Infinite from hinf).natEmbedding
    obtain ⟨c, hc, hcG⟩ := exists_choice (fun k ↦ f '' (e k).val ∩ K) fun k ↦ by
      rw [mk_nat]
      exact infinite_iff.mp (infinite_coe_iff.mpr (e k).property.2)
    have := hfinite n (G := fun k ↦ (e k).val) (Subtype.val_injective.comp e.injective)
      (fun k ↦ (e k).property.1) hc hcG
    exact not_finite ℕ
  let J (n : ℕ) : Set Y := {y | ∃ G ∈ ℱ n, (f '' G ∩ K).Finite ∧ y ∈ f '' G ∩ K}
  have hJ (n : ℕ) : (J n).Finite := by
    choose G hG hGf hyG using fun y : J n ↦ y.property
    choose w hw using fun M : range G ↦ M.property
    have h1 := hfinite n (ι := range G) (G := Subtype.val) Subtype.val_injective
      (by rintro ⟨_, y, rfl⟩; exact hG y) (y := fun M ↦ (w M).val)
      (Subtype.val_injective.comp (Function.LeftInverse.injective (g := fun y ↦ ⟨G y, y, rfl⟩)
        fun M ↦ Subtype.ext (hw M)))
      fun M ↦ by have := hyG (w M); rwa [hw M] at this
    refine ((toFinite (range G)).biUnion (t := fun M ↦ {y | (f '' M ∩ K).Finite ∧ y ∈ f '' M ∩ K})
      ?_).subset fun y hy ↦ mem_iUnion₂.mpr ⟨_, ⟨⟨y, hy⟩, rfl⟩, hGf ⟨y, hy⟩, hyG ⟨y, hy⟩⟩
    rintro _ ⟨y, rfl⟩
    exact (hGf y).subset fun z hz ↦ hz.2
  -- a countable dense subset of `K`
  obtain ⟨Q, hQc, hQK, hKQ⟩ : ∃ Q : Set Y, Q.Countable ∧ Q ⊆ K ∧ K ⊆ closure Q := by
    let 𝒜 : Set (Set X) := ⋃ n, {G ∈ ℱ n | (f '' G ∩ K).Infinite}
    have hne (G : 𝒜) : (f '' G.val ∩ K).Nonempty := by
      obtain ⟨n, hn⟩ := mem_iUnion.mp G.property
      exact hn.2.nonempty
    have h𝒜 : 𝒜.Countable := countable_iUnion fun n ↦ (h𝒢 n).countable
    have := h𝒜.to_subtype
    choose y hy using hne
    refine ⟨range y ∪ ⋃ n, J n, (countable_range y).union
      (countable_iUnion fun n ↦ (hJ n).countable), union_subset
        (range_subset_iff.mpr fun G ↦ (hy G).2) (iUnion_subset fun n ↦ ?_), fun q hq ↦ ?_⟩
    · rintro z ⟨G, -, -, hz⟩
      exact hz.2
    · refine mem_closure_iff.mpr fun O hO hqO ↦ ?_
      obtain ⟨x, rfl⟩ := hfs q
      obtain ⟨G, hG, hGO⟩ := hℬ.2.2 x _ (hO.preimage hf) hqO
      obtain ⟨n, hn⟩ := mem_iUnion.mp (hℱ.le (mem_iUnion.mpr ⟨x, hG⟩))
      by_cases hfin : (f '' G ∩ K).Finite
      · exact ⟨f x, hqO, .inr (mem_iUnion.mpr
          ⟨n, G, hn, hfin, ⟨x, (hℬ.1 x).2.1 G hG, rfl⟩, hq⟩)⟩
      · let M : 𝒜 := ⟨G, mem_iUnion.mpr ⟨n, hn, hfin⟩⟩
        obtain ⟨w, hw, hwy⟩ := (hy M).1
        exact ⟨y M, hwy ▸ hGO hw, .inl ⟨M, rfl⟩⟩
  -- lift it, and take the compact set given by the lifted points
  choose g hg using hfs
  have hacc (T : Set X) (hT : T ⊆ g '' Q) (hinf : T.Infinite) : (Acc T).Nonempty := by
    by_contra h
    have h1 := hsc (scattered_of_not_acc (not_nonempty_iff_eq_empty.mp h))
    have hinj : InjOn f T := fun a ha b hb hab ↦ by
      obtain ⟨p, -, rfl⟩ := hT ha
      obtain ⟨q, -, rfl⟩ := hT hb
      rw [hg, hg] at hab
      rw [hab]
    refine hinf (Finite.of_finite_image (h1.finite hK ?_) hinj)
    rintro _ ⟨a, ha, rfl⟩
    obtain ⟨p, hp, rfl⟩ := hT ha
    rw [hg]
    exact hQK hp
  obtain ⟨Z, hQZ, hZ⟩ := exists_compact hCH hℬ hℱ hd (hQc.image g) hacc
  have hZc : IsClosed Z := hZ.isClosed
  have hKZ : K ⊆ f '' Z := hKQ.trans (closure_minimal
    (fun q hq ↦ ⟨g q, hQZ ⟨q, hq, rfl⟩, hg q⟩) (hfc _ hZc))
  -- `K` is closed in the image of the compact set
  have hsep (y : Y) (hy : y ∉ K) : ∃ B, IsOpen B ∧ y ∈ B ∧ ∀ k ∈ K, k ∉ B := by
    have h1 (k : K) : ∃ A B : Set Y, IsOpen A ∧ IsOpen B ∧ k.val ∈ A ∧ y ∈ B ∧
        ∀ w ∈ f '' Z, w ∈ A → w ∉ B := by
      have hfib (w : Y) : IsCompact (Z ∩ f ⁻¹' {w}) :=
        hZ.inter_right (isClosed_singleton.preimage hf)
      obtain ⟨O, O', hO, hO', hkO, hyO, hdis⟩ := SeparatedNhds.of_isCompact_isCompact
        (hfib k.val) (hfib y) (disjoint_left.mpr fun x hx hx' ↦
          hy ((hx.2.symm.trans hx'.2 : k.val = y) ▸ k.property))
      refine ⟨(f '' (Z \ O))ᶜ, (f '' (Z \ O'))ᶜ, (hfc _ (hZc.sdiff hO)).isOpen_compl,
        (hfc _ (hZc.sdiff hO')).isOpen_compl, ?_, ?_, ?_⟩
      · rintro ⟨x, hx, hxk⟩
        exact hx.2 (hkO ⟨hx.1, hxk⟩)
      · rintro ⟨x, hx, hxk⟩
        exact hx.2 (hyO ⟨hx.1, hxk⟩)
      · rintro _ ⟨x, hx, rfl⟩ hA hB
        have hxO : x ∈ O := by_contra fun h ↦ hA ⟨x, ⟨hx, h⟩, rfl⟩
        have hxO' : x ∈ O' := by_contra fun h ↦ hB ⟨x, ⟨hx, h⟩, rfl⟩
        exact disjoint_left.mp hdis hxO hxO'
    choose A B hA hB hkA hyB hAB using h1
    obtain ⟨t, ht⟩ := hK.elim_finite_subcover A hA fun k hk ↦ mem_iUnion.mpr ⟨⟨k, hk⟩, hkA _⟩
    refine ⟨⋂ k ∈ t, B k, isOpen_biInter_finset fun k _ ↦ hB k, mem_iInter₂.mpr fun k _ ↦ hyB k,
      fun k hk hkB ↦ ?_⟩
    obtain ⟨l, hl, hkl⟩ := mem_iUnion₂.mp (ht hk)
    exact hAB l k (hKZ hk) hkl (mem_iInter₂.mp hkB l hl)
  have hKc : IsClosed K := isOpen_compl_iff.mp (isOpen_iff_forall_mem_open.mpr fun y hy ↦ by
    obtain ⟨B, hB, hyB, hKB⟩ := hsep y hy
    exact ⟨B, fun w hw hwK ↦ hKB w hwK hw, hB, hyB⟩)
  exact ⟨Z ∩ f ⁻¹' K, hZ.inter_right (hKc.preimage hf), by
    rw [image_inter_preimage, inter_eq_right.mpr hKZ]⟩

end TopologyByExample.OpenProblems.Resolved.ClosedCompactCovering
