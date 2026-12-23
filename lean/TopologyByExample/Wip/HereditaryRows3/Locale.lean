/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.HereditaryRows3.NormalBook
import TopologyByExample.Forcing.CohenSymmetry.Finite
import TopologyByExample.Forcing.Examples.NSVGammaNDefs
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Wip.HereditaryRows3.CountableClosure
import all TopologyByExample.Forcing.HechlerSplitting.Twin

/-!
# Countable sets of stages closed under the names of the relations

An iteration of normal copies has countable sets `E` of stages, with countable ordinals `δ`, such
that `δ` is closed under the coding and the restrictions to `δ` of the relations at the stages in
`E` depend only on the coordinates of the generic filter in `E`, restricted to `δ`. Every countable
set of stages is contained in such a set.

* `Locale`, `NormalBook.exists_locale`: these sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- The set `E` of stages and the countable ordinal `δ` are closed under the coding and the names of
the relations. -/
structure Locale (M : CTM.{u}) (B : Book M) (J L E δ : ZFSet.{u}) : Prop where
  countable : E ∈ cntSubsetsIn M.carrier (aleph2In M.carrier)
  closed : ClosedAt (aleph1In M.carrier) J L δ
  support : ∀ β ∈ E, ∀ ζ ∈ δ, ∀ η ∈ δ, ∀ t ∈ fsDomain M.carrier β,
    t ∈ apply (apply B.f β) (ZFSet.pair ζ η) → ∀ ε i, ZFSet.pair ε i ∈ t → ε ∈ E ∧ i ∈ δ

section Requirements

variable {M : Set ZFSet.{u}} [TransitiveModel M] {F J L Q : ZFSet.{u}}

private theorem aleph1_sub : aleph1In M ⊆ aleph2In M :=
  isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In

private theorem empty_cnt {X : ZFSet.{u}} (hX : X ∈ M) : ∅ ∈ cntSubsetsIn M X :=
  (mem_cntSubsetsIn hX).mpr ⟨empty_mem M, ZFSet.empty_subset _, isCountableIn_empty⟩

private theorem singleton_cnt {X x : ZFSet.{u}} (hX : X ∈ M) (hx : x ∈ X) :
    {x} ∈ cntSubsetsIn M X :=
  (mem_cntSubsetsIn hX).mpr ⟨singleton_mem (trans hX hx), fun _ h ↦
    ZFSet.mem_singleton.mp h ▸ hx, isCountableIn_singleton (trans hX hx)⟩

private theorem mem_cnt {i : ZFSet.{u}} (hi : i ∈ aleph1In M) :
    i ∈ cntSubsetsIn M (aleph2In M) :=
  (mem_cntSubsetsIn aleph2In_mem).mpr ⟨trans aleph1In_mem hi,
    (isOrdinal_aleph1In.isTransitive _ hi).trans aleph1_sub, isCountableIn_of_mem_aleph1In hi⟩

private theorem req_trans : Requirement M (aleph2In M) fun s t ↦ ∀ i ∈ s, i ∈ aleph1In M →
    i ⊆ t where
  definable := by
    have h1 := aleph1In_mem (M := M)
    zfdef
  mono _ _ _ ht h i hi hi1 := (h i hi hi1).trans ht
  total s hs := by
    have h1 := aleph1In_mem (M := M)
    have h2 := aleph2In_mem (M := M)
    obtain ⟨hs, -, hc⟩ := (mem_cntSubsetsIn h2).mp hs
    refine Requirement.common h2 hs hc (by zfdef) (fun _ _ _ h h' hi ↦ (h' hi).trans h)
      fun i _ ↦ ?_
    by_cases hi : i ∈ aleph1In M
    · exact ⟨i, mem_cnt hi, fun _ _ h ↦ h⟩
    · exact ⟨∅, empty_cnt h2, fun h ↦ (hi h).elim⟩

private theorem fin_cnt {a : ZFSet.{u}} (ha : a ⊆ aleph1In M) (hf : {x | x ∈ a}.Finite) :
    a ∈ cntSubsetsIn M (aleph2In M) := by
  obtain ⟨b, hb, hbf, hbm⟩ := CohenSymmetry.realise_finite (M := M) hf fun x hx ↦
    trans aleph1In_mem (ha hx)
  obtain rfl : b = a := ZFSet.ext hbm
  exact (mem_cntSubsetsIn aleph2In_mem).mpr ⟨hb, ha.trans aleph1_sub,
    isCountableIn_of_isFiniteIn hb hbf⟩

private theorem req_down (hc : Coding (aleph1In M) J L) (hJ : J ∈ M) (hQ : Q ∈ M)
    (hQm : ∀ a, a ∈ Q ↔ a ⊆ aleph1In M ∧ {x | x ∈ a}.Finite) :
    Requirement M (aleph2In M) fun s t ↦ ∀ ζ ∈ s, ∀ a ∈ Q, ∀ i ∈ aleph1In M,
      ZFSet.pair ζ (ZFSet.pair a i) ∈ J → a ⊆ t ∧ i ∈ t where
  definable := by
    have h1 := aleph1In_mem (M := M)
    zfdef
  mono _ _ _ ht h ζ hζ a ha i hi hJ :=
    ⟨(h ζ hζ a ha i hi hJ).1.trans ht, ht (h ζ hζ a ha i hi hJ).2⟩
  total s hs := by
    have h1 := aleph1In_mem (M := M)
    have h2 := aleph2In_mem (M := M)
    obtain ⟨hs, -, hsc⟩ := (mem_cntSubsetsIn h2).mp hs
    refine Requirement.common h2 hs hsc (by zfdef) (fun ζ _ _ h h' a ha i hi hJ ↦
      ⟨(h' a ha i hi hJ).1.trans h, h (h' a ha i hi hJ).2⟩) fun ζ _ ↦ ?_
    by_cases hζ : ∃ a ∈ Q, ∃ i ∈ aleph1In M, ZFSet.pair ζ (ZFSet.pair a i) ∈ J
    · obtain ⟨a, ha, i, hi, h⟩ := hζ
      refine ⟨a ∪ {i}, Requirement.union_mem_cnt h2 (fin_cnt ((hQm a).mp ha).1 ((hQm a).mp ha).2)
        (singleton_cnt h2 (aleph1_sub hi)), fun a' _ i' _ h' ↦ ?_⟩
      obtain ⟨rfl, rfl⟩ := hc.uniq _ _ _ _ _ h h'
      exact ⟨fun _ h ↦ ZFSet.mem_union.mpr (.inl h),
        ZFSet.mem_union.mpr (.inr (ZFSet.mem_singleton.mpr rfl))⟩
    · exact ⟨∅, empty_cnt h2, fun a ha i hi h ↦ (hζ ⟨a, ha, i, hi, h⟩).elim⟩

private theorem mem_fin {s a : ZFSet.{u}} (hs : s ∈ M) (has : a ⊆ s)
    (hf : {x | x ∈ a}.Finite) : a ∈ nsvFinSubsetsIn M s := by
  obtain ⟨b, hb, hbf, hbm⟩ := CohenSymmetry.realise_finite (M := M) hf fun x hx ↦ trans hs (has hx)
  obtain rfl : b = a := ZFSet.ext hbm
  exact (mem_nsvFinSubsetsIn hs).mpr ⟨hb, has, hbf⟩

private theorem req_up (hc : Coding (aleph1In M) J L) (hJ : J ∈ M) (hL : L ∈ M) (hQ : Q ∈ M)
    (hQm : ∀ a, a ∈ Q ↔ a ⊆ aleph1In M ∧ {x | x ∈ a}.Finite) :
    Requirement M (aleph2In M) fun s t ↦ ∀ a ∈ Q, a ⊆ s → ∀ σ ∈ Hechler.FS.{u},
      ∀ i ∈ aleph1In M, i ∈ s → ∃ ζ ∈ aleph1In M, ζ ∈ t ∧ ZFSet.pair ζ (ZFSet.pair a i) ∈ J ∧
        ZFSet.pair ζ (ZFSet.pair σ i) ∈ L where
  definable := by
    have h1 := aleph1In_mem (M := M)
    have hF := Hechler.FS_mem (N := M)
    zfdef
  mono _ _ _ ht h a ha has σ hσ i hi his := by
    obtain ⟨ζ, h1, h2, h3⟩ := h a ha has σ hσ i hi his
    exact ⟨ζ, h1, ht h2, h3⟩
  total s hs := by
    have h1 := aleph1In_mem (M := M)
    have h2 := aleph2In_mem (M := M)
    have hF := Hechler.FS_mem (N := M)
    obtain ⟨hs, -, hsc⟩ := (mem_cntSubsetsIn h2).mp hs
    have hfs := nsvFinSubsetsIn_mem hs
    have hI := prod_mem hfs (prod_mem hF hs)
    obtain ⟨t, ht, h⟩ := Requirement.common (P := fun z t ↦ ∀ a ∈ Q, ∀ σ ∈ Hechler.FS.{u},
      ∀ i ∈ aleph1In M, z = ZFSet.pair a (ZFSet.pair σ i) → ∃ ζ ∈ aleph1In M, ζ ∈ t ∧
        ZFSet.pair ζ (ZFSet.pair a i) ∈ J ∧ ZFSet.pair ζ (ZFSet.pair σ i) ∈ L) h2 hI
      (isCountableIn_prod hfs (prod_mem hF hs) (isCountableIn_nsvFinSubsetsIn hs hsc)
        (isCountableIn_prod hF hs isCountableIn_finSeqs_omega hsc)) (by zfdef)
      (fun z _ _ ht h a ha σ hσ i hi hz ↦ by
        obtain ⟨ζ, h1, h2, h3⟩ := h a ha σ hσ i hi hz
        exact ⟨ζ, h1, ht h2, h3⟩) fun z _ ↦ by
      by_cases hz : ∃ a ∈ Q, ∃ σ ∈ Hechler.FS.{u}, ∃ i ∈ aleph1In M,
        z = ZFSet.pair a (ZFSet.pair σ i)
      · obtain ⟨a, ha, σ, hσ, i, hi, rfl⟩ := hz
        obtain ⟨ζ, hζ, h3⟩ := hc.surj a ((hQm a).mp ha).1 ((hQm a).mp ha).2 σ hσ i hi
        refine ⟨{ζ}, singleton_cnt h2 (aleph1_sub hζ), fun a' _ σ' _ i' _ he ↦ ?_⟩
        obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp he
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
        exact ⟨ζ, hζ, ZFSet.mem_singleton.mpr rfl, h3⟩
      · exact ⟨∅, empty_cnt h2, fun a ha σ hσ i hi h ↦ (hz ⟨a, ha, σ, hσ, i, hi, h⟩).elim⟩
    exact ⟨t, ht, fun a ha has σ hσ i hi his ↦ h _ (ZFSet.pair_mem_prod.mpr
      ⟨mem_fin hs has ((hQm a).mp ha).2, ZFSet.pair_mem_prod.mpr ⟨hσ, his⟩⟩) a ha σ hσ i hi rfl⟩

/-- Each finite set has a code which contains it. -/
private theorem exists_test (hc : Coding (aleph1In M) J L) (hJ : J ∈ M) {c : ZFSet.{u}}
    (hcs : c ⊆ aleph1In M) (hcf : {x | x ∈ c}.Finite) :
    ∃ i ∈ aleph1In M, c ⊆ i ∧ ∃ j ∈ aleph1In M, ZFSet.pair i (ZFSet.pair c j) ∈ J := by
  have h1 := aleph1In_mem (M := M)
  have hO := isOrdinal_aleph1In (M := M)
  obtain ⟨hcM, -, hcc⟩ := (mem_cntSubsetsIn aleph2In_mem).mp (fin_cnt hcs hcf)
  obtain ⟨η, hη, hb⟩ := exists_bound_of_isCountableIn_aleph1 hcM (fun _ h ↦ hcs h) hcc
  have hηM := trans h1 hη
  obtain ⟨α, hα, h⟩ := exists_countable_bound hηM (isCountableIn_of_mem_aleph1In hη)
    (R := fun i γ ↦ ∀ j ∈ aleph1In M, ZFSet.pair i (ZFSet.pair c j) ∈ J → j = γ) (by zfdef)
    fun i _ ↦ by
      by_cases hi : ∃ j ∈ aleph1In M, ZFSet.pair i (ZFSet.pair c j) ∈ J
      · obtain ⟨j, hj, h⟩ := hi
        exact ⟨j, hj, fun j' _ h' ↦ (hc.uniq _ _ _ _ _ h' h).2⟩
      · exact ⟨∅, omega_subset_aleph1In ZFSet.omega_zero, fun j hj h ↦ (hi ⟨j, hj, h⟩).elim⟩
  obtain ⟨i, hi, hiJ, -⟩ := hc.surj c hcs hcf ∅ empty_mem_finSeqs_omega α hα
  refine ⟨i, hi, ?_, α, hα, hiJ⟩
  have hni : i ∉ η := fun hiη ↦ by
    obtain ⟨γ, hγ, h'⟩ := h i hiη
    exact ZFSet.mem_irrefl γ (h' α hα hiJ ▸ hγ)
  exact fun x hx ↦ ((hO.mem hi).notMem_iff_subset (hO.mem hη)).mp hni (hb x hx)

private theorem req_test (hc : Coding (aleph1In M) J L) (hJ : J ∈ M) (hQ : Q ∈ M)
    (hQm : ∀ a, a ∈ Q ↔ a ⊆ aleph1In M ∧ {x | x ∈ a}.Finite) :
    Requirement M (aleph2In M) fun s t ↦ ∀ c ∈ Q, c ⊆ s → ∃ i ∈ aleph1In M, i ∈ t ∧ c ⊆ i ∧
      ∃ j ∈ aleph1In M, ZFSet.pair i (ZFSet.pair c j) ∈ J where
  definable := by
    have h1 := aleph1In_mem (M := M)
    zfdef
  mono _ _ _ ht h c hc hcs := by
    obtain ⟨i, h1, h2, h3⟩ := h c hc hcs
    exact ⟨i, h1, ht h2, h3⟩
  total s hs := by
    have h1 := aleph1In_mem (M := M)
    have h2 := aleph2In_mem (M := M)
    obtain ⟨hs, -, hsc⟩ := (mem_cntSubsetsIn h2).mp hs
    obtain ⟨t, ht, h⟩ := Requirement.common (P := fun c t ↦ c ∈ Q → ∃ i ∈ aleph1In M, i ∈ t ∧
      c ⊆ i ∧ ∃ j ∈ aleph1In M, ZFSet.pair i (ZFSet.pair c j) ∈ J) h2 (nsvFinSubsetsIn_mem hs)
      (isCountableIn_nsvFinSubsetsIn hs hsc) (by zfdef) (fun c _ _ ht h hc ↦ by
        obtain ⟨i, h1, h2, h3⟩ := h hc
        exact ⟨i, h1, ht h2, h3⟩) fun c _ ↦ by
      by_cases hcQ : c ∈ Q
      · obtain ⟨i, hi, h3⟩ := exists_test hc hJ ((hQm c).mp hcQ).1 ((hQm c).mp hcQ).2
        exact ⟨{i}, singleton_cnt h2 (aleph1_sub hi), fun _ ↦
          ⟨i, hi, ZFSet.mem_singleton.mpr rfl, h3⟩⟩
      · exact ⟨∅, empty_cnt h2, fun h ↦ (hcQ h).elim⟩
    exact ⟨t, ht, fun c hc hcs ↦ h c (mem_fin hs hcs ((hQm c).mp hc).2) hc⟩

private theorem req_support (hF : F ∈ M)
    (hFc : ∀ β ∈ aleph2In M, ∀ ζ ∈ aleph1In M, ∀ η ∈ aleph1In M,
      ∃ W ∈ cntSubsetsIn M (fsDomain M (aleph2In M)), ∀ t ∈ fsDomain M (aleph2In M),
        ZFSet.pair (ZFSet.pair (ZFSet.pair β ζ) η) t ∈ F → t ∈ W) :
    Requirement M (aleph2In M) fun s t ↦ ∀ β ∈ s, ∀ ζ ∈ s, ∀ η ∈ s, ζ ∈ aleph1In M →
      η ∈ aleph1In M → ∀ p ∈ fsDomain M (aleph2In M),
        ZFSet.pair (ZFSet.pair (ZFSet.pair β ζ) η) p ∈ F → ∀ ε ∈ aleph2In M, ∀ i ∈ aleph1In M,
          ZFSet.pair ε i ∈ p → ε ∈ t ∧ i ∈ t := by
  have h1 := aleph1In_mem (M := M)
  have h2 := aleph2In_mem (M := M)
  obtain ⟨P, hP⟩ : ∃ P, P = fsDomain M (aleph2In M) := ⟨_, rfl⟩
  have hPM : P ∈ M := hP ▸ fsDomain_mem h2
  rw [← hP] at hFc ⊢
  refine ⟨by zfdef, fun _ _ _ ht h β hβ ζ hζ η hη hζ1 hη1 p hp hpF ε hε i hi hpi ↦ ?_,
    fun s hs ↦ ?_⟩
  · have := h β hβ ζ hζ η hη hζ1 hη1 p hp hpF ε hε i hi hpi
    exact ⟨ht this.1, ht this.2⟩
  obtain ⟨hs, hs2, hsc⟩ := (mem_cntSubsetsIn h2).mp hs
  have hss := prod_mem hs hs
  obtain ⟨W, hW, hWF⟩ := Requirement.common (P := fun z W ↦ ∀ β ∈ s, ∀ ζ ∈ aleph1In M,
    ∀ η ∈ aleph1In M, z = ZFSet.pair (ZFSet.pair β ζ) η → ∀ p ∈ P, ZFSet.pair z p ∈ F → p ∈ W)
    hPM (prod_mem hss hs) (isCountableIn_prod hss hs (isCountableIn_prod hs hs hsc hsc) hsc)
    (by zfdef) (fun z _ _ ht h β hβ ζ hζ η hη hz p hp hpF ↦ ht (h β hβ ζ hζ η hη hz p hp hpF))
    fun z _ ↦ by
      by_cases hz : ∃ β ∈ s, ∃ ζ ∈ aleph1In M, ∃ η ∈ aleph1In M,
        z = ZFSet.pair (ZFSet.pair β ζ) η
      · obtain ⟨β, hβ, ζ, hζ, η, hη, rfl⟩ := hz
        obtain ⟨W, hW, h⟩ := hFc β (hs2 hβ) ζ hζ η hη
        exact ⟨W, hW, fun _ _ _ _ _ _ _ p hp hpF ↦ h p hp hpF⟩
      · exact ⟨∅, empty_cnt hPM, fun β hβ ζ hζ η hη h ↦ (hz ⟨β, hβ, ζ, hζ, η, hη, h⟩).elim⟩
  obtain ⟨hWM, hWP, hWc⟩ := (mem_cntSubsetsIn hPM).mp hW
  obtain ⟨t, ht, h⟩ := Requirement.common (P := fun p t ↦ ∀ ε ∈ aleph2In M, ∀ i ∈ aleph1In M,
    ZFSet.pair ε i ∈ p → ε ∈ t ∧ i ∈ t) h2 hWM hWc (by zfdef)
    (fun p _ _ ht h ε hε i hi hp ↦ ⟨ht (h ε hε i hi hp).1, ht (h ε hε i hi hp).2⟩) fun p hp ↦ by
      obtain ⟨hpM, hps, hpf, hpd⟩ := (mem_fsDomain h2).mp (hP ▸ hWP hp)
      have hd := isCountableIn_of_isFiniteIn (dom_mem hpM) hpd
      refine ⟨dom p ∪ ran p, Requirement.union_mem_cnt h2 ((mem_cntSubsetsIn h2).mpr
        ⟨dom_mem hpM, fun x hx ↦ ?_, hd⟩) ((mem_cntSubsetsIn h2).mpr ⟨ran_mem hpM, fun x hx ↦ ?_,
          countable_ran_of_isFunction hpM hpf hd⟩), fun ε _ i _ h ↦
            ⟨ZFSet.mem_union.mpr (.inl (mem_dom.mpr ⟨_, h⟩)),
              ZFSet.mem_union.mpr (.inr (mem_ran.mpr ⟨_, h⟩))⟩⟩
      · obtain ⟨y, hy⟩ := mem_dom.mp hx
        exact (ZFSet.pair_mem_prod.mp (hps hy)).1
      · obtain ⟨y, hy⟩ := mem_ran.mp hx
        exact aleph1_sub (ZFSet.pair_mem_prod.mp (hps hy)).2
  exact ⟨t, ht, fun β hβ ζ hζ η hη hζ1 hη1 p hp hpF ↦ h p (hWF _ (ZFSet.pair_mem_prod.mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨hβ, hζ⟩, hη⟩) β hβ ζ hζ1 η hη1 rfl p hp hpF)⟩

end Requirements

/-- A finite subset of the union of an increasing sequence is contained in a term. -/
private theorem exists_term {y : ℕ → ZFSet.{u}} (hm : Monotone y) {a : ZFSet.{u}}
    (hf : {x | x ∈ a}.Finite) (h : ∀ x ∈ a, ∃ n, x ∈ y n) : ∃ n, a ⊆ y n := by
  choose! k hk using h
  obtain ⟨n, hn⟩ := (hf.image k).bddAbove
  exact ⟨n, fun x hx ↦ hm (hn (Set.mem_image_of_mem k hx)) (hk x hx)⟩

/-- **Closed sets of stages.** Every countable set is contained in a closed one. -/
theorem NormalBook.exists_locale {M : CTM.{u}} {B : Book M} {J L Q s₀ : ZFSet.{u}}
    (h : NormalBook M B J L Q) (hs : s₀ ∈ cntSubsetsIn M.carrier (aleph2In M.carrier)) :
    ∃ E δ, Locale M B J L E δ ∧ s₀ ⊆ E ∧ ∀ i ∈ s₀, i ∈ aleph1In M.carrier → i ∈ δ := by
  have h1 := aleph1In_mem (M := M.carrier)
  have h2 := aleph2In_mem (M := M.carrier)
  have hO := isOrdinal_aleph1In (M := M.carrier)
  have hP := fsDomain_mem (M := M.carrier) h2
  obtain ⟨F, hF, hFl⟩ := Book.exists_flat B B.index_top
  have hc := h.coding
  have hr := (((req_trans (M := M.carrier)).and h2 (req_down hc h.J_mem h.Q_mem h.finite)).and h2
    ((req_up hc h.J_mem h.L_mem h.Q_mem h.finite).and h2 (req_test hc h.J_mem h.Q_mem
      h.finite))).and h2 (req_support hF fun β hβ ζ hζ η hη ↦ ⟨apply (apply B.f β) (ZFSet.pair ζ η),
        apply_mem_codomain ((mem_funsIn (prod_mem h1 h1) (cntSubsetsIn_mem hP)).mp
          (Book.name_mem (B := B) hβ)).2 (ZFSet.pair_mem_prod.mpr ⟨hζ, hη⟩), fun t _ ht ↦
            ((hFl β hβ ζ hζ η hη t).mp ht).2⟩)
  have h0 : (∅ : ZFSet.{u}) ∈ aleph2In M.carrier :=
    aleph1_sub (omega_subset_aleph1In ZFSet.omega_zero)
  obtain ⟨E, hE, y, hy0, hym, hy, hEy⟩ := hr.exists_closed h2
    (Requirement.union_mem_cnt h2 hs (singleton_cnt h2 h0))
  obtain ⟨hEM, hE2, hEc⟩ := (mem_cntSubsetsIn h2).mp hE
  let δ := ZFSet.sep (· ∈ aleph1In M.carrier) E
  have hδm {x : ZFSet.{u}} : x ∈ δ ↔ x ∈ E ∧ x ∈ aleph1In M.carrier := ZFSet.mem_sep
  have hδM : δ ∈ M.carrier := sep_mem_of_definable (by zfdef) hEM
  have htr : ∀ i ∈ δ, i ⊆ δ := fun i hi x hx ↦ by
    obtain ⟨hiE, hi1⟩ := hδm.mp hi
    obtain ⟨n, hn⟩ := (hEy i).mp hiE
    exact hδm.mpr ⟨(hEy x).mpr ⟨n + 1, (hy n).2.1.1.1 i hn hi1 hx⟩, hO.isTransitive _ hi1 hx⟩
  have hδ1 : δ ∈ aleph1In M.carrier := by
    have hδO : ZFSet.IsOrdinal δ := ⟨fun i hi ↦ htr i hi, fun {a b c} hab hbc hc ↦
      (hO.mem (hδm.mp hc).2).isTransitive _ hbc hab⟩
    obtain ⟨γ, hγ, hb⟩ := exists_bound_of_isCountableIn_aleph1 hδM (fun _ h ↦ (hδm.mp h).2)
      (isCountableIn_of_subset hδM hEM ZFSet.sep_subset hEc)
    by_contra hn
    exact ZFSet.mem_irrefl γ (hb γ ((hδO.notMem_iff_subset hO).mp hn hγ))
  have hfin {a : ZFSet.{u}} (ha : a ⊆ δ) (hf : {x | x ∈ a}.Finite) : ∃ n, a ⊆ y n :=
    exists_term hym hf fun x hx ↦ (hEy x).mp (hδm.mp (ha hx)).1
  have h0E : ∅ ∈ E := (hEy ∅).mpr
    ⟨0, hy0 (ZFSet.mem_union.mpr (.inr (ZFSet.mem_singleton.mpr rfl)))⟩
  have hsE : s₀ ⊆ E := fun x hx ↦ (hEy x).mpr ⟨0, hy0 (ZFSet.mem_union.mpr (.inl hx))⟩
  refine ⟨E, δ, ⟨hE, ⟨hδ1, hδm.mpr ⟨h0E, omega_subset_aleph1In ZFSet.omega_zero⟩, htr, ?_, ?_, ?_⟩,
    ?_⟩, hsE, fun i hi hi1 ↦ hδm.mpr ⟨hsE hi, hi1⟩⟩
  · intro ζ hζ a i hJ
    obtain ⟨n, hn⟩ := (hEy ζ).mp (hδm.mp hζ).1
    obtain ⟨a', ha', hf', _, -, i', hi', hJ', -⟩ := hc.total ζ (hδm.mp hζ).2
    obtain ⟨rfl, rfl⟩ := hc.uniq _ _ _ _ _ hJ hJ'
    obtain ⟨h3, h4⟩ := (hy n).2.1.1.2 ζ hn a ((h.finite a).mpr ⟨ha', hf'⟩) i hi' hJ
    exact ⟨fun x hx ↦ hδm.mpr ⟨(hEy x).mpr ⟨_, h3 hx⟩, ha' hx⟩, hδm.mpr ⟨(hEy i).mpr ⟨_, h4⟩, hi'⟩⟩
  · intro a ha haf s hs i hi
    obtain ⟨n, hn⟩ := hfin ha haf
    obtain ⟨m, hm⟩ := (hEy i).mp (hδm.mp hi).1
    obtain ⟨ζ, hζ1, hζ, h3⟩ := (hy (max n m)).2.1.2.1 a ((h.finite a).mpr ⟨fun x hx ↦
      (hδm.mp (ha hx)).2, haf⟩) (hn.trans (hym (le_max_left _ _))) s hs i (hδm.mp hi).2
        (hym (le_max_right _ _) hm)
    exact ⟨ζ, hδm.mpr ⟨(hEy ζ).mpr ⟨_, hζ⟩, hζ1⟩, h3⟩
  · intro c hcδ hcf
    obtain ⟨n, hn⟩ := hfin hcδ hcf
    obtain ⟨i, hi1, hi, h3⟩ := (hy n).2.1.2.2 c ((h.finite c).mpr ⟨fun x hx ↦
      (hδm.mp (hcδ hx)).2, hcf⟩) hn
    exact ⟨i, hδm.mpr ⟨(hEy i).mpr ⟨_, hi⟩, hi1⟩, h3⟩
  · intro β hβ ζ hζ η hη t ht htF ε i hεi
    have hβ2 := hE2 hβ
    obtain ⟨n, hn⟩ := (hEy β).mp hβ
    obtain ⟨m, hm⟩ := (hEy ζ).mp (hδm.mp hζ).1
    obtain ⟨k, hk⟩ := (hEy η).mp (hδm.mp hη).1
    have hβi := B.index_lt hβ2
    have hd := Book.pair_mem_condition hβi ht hεi
    have h3 := (hy (n + m + k)).2.2 β (hym (by omega) hn) ζ (hym (by omega) hm) η
      (hym (by omega) hk) (hδm.mp hζ).2 (hδm.mp hη).2 t
      (Book.domain_mono B.index_top hβi (B.index_subset hβi) ht)
      ((hFl β hβ2 ζ (hδm.mp hζ).2 η (hδm.mp hη).2 t).mpr ⟨ht, htF⟩) ε
      (B.index_subset hβi hd.1) i hd.2.1 hεi
    exact ⟨(hEy ε).mpr ⟨_, h3.1⟩, hδm.mpr ⟨(hEy i).mpr ⟨_, h3.2⟩, hd.2.1⟩⟩

end TopologyByExample.Forcing
