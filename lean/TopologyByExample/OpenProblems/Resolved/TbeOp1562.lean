/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
import Mathlib.Tactic

/-!
# The stated Definable Ideal Axiom is false (TBE-OP-1562 and TBE-OP-1563)

The catalogue predicate `IsProjectiveTopNat t` closes its class of codes under closed sets and
continuous images taken in the product topology induced by `t` itself.  If `t` has two distinct
topologically indistinguishable points, every subset of `ℕ → ℕ` belongs to each such class, so
`t` counts as projective.  A transfinite construction of length `ω₁` then gives such a space
violating the conclusion of `DefinableIdealAxiom`: it has sets `A α` increasing modulo finite
sets and pairwise almost disjoint sets `B α`, each almost disjoint from every `A β`, such that
for every `α` and `m` all but finitely many `β < α` have a point of `A α ∩ B β` above `m`.

Hence the common premise of the two catalogue implications is refutable in ZFC, and both hold
vacuously.  This says nothing about the intended questions, where projectivity refers to the usual
Baire space of codes.

This file was written by Claude Sonnet 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology Function
open TopologyByExample.OpenProblems.QagtPartQ3

namespace TopologyByExample.OpenProblems.Resolved.TbeOp1562

/-- A space with two distinct indistinguishable points is projective in the catalogue sense. -/
private theorem projective_of_inseparable (t : TopologicalSpace ℕ) {a b : ℕ} (hab : a ≠ b)
    (h : ∀ U : Set ℕ, @IsOpen ℕ t U → (a ∈ U ↔ b ∈ U)) : IsProjectiveTopNat t := by
  intro 𝒞 hclosed hcompl himage
  let : TopologicalSpace ℕ := t
  have hins : Inseparable a b := inseparable_iff_forall_isOpen.2 h
  suffices ∀ F : Set (ℕ → ℕ), F ∈ 𝒞 from this _
  intro F
  classical
  let tail : (ℕ → ℕ) → (ℕ → ℕ) := fun z n ↦ z (n + 1)
  let φ : (ℕ → ℕ) → (ℕ → ℕ) := fun z ↦
    if tail z ∈ F ∧ z 0 = b then update z 0 a else z
  have hφ : ∀ z, Inseparable (φ z) z := by
    intro z
    refine inseparable_pi.2 fun i ↦ ?_
    by_cases hz : tail z ∈ F ∧ z 0 = b
    · simp only [φ, ite_eq_left hz]
      by_cases hi : i = 0
      · subst hi
        rw [update_self, hz.2]
        exact hins
      · rw [update_of_ne hi]
    · simp only [φ, ite_eq_right hz, Inseparable.refl]
  have hφc : Continuous φ := by
    refine continuous_def.2 fun U hU ↦ ?_
    have : φ ⁻¹' U = U := by
      ext z
      exact (hφ z).mem_open_iff hU
    rwa [this]
  have htail : Continuous tail := continuous_pi fun n ↦ continuous_apply (n + 1)
  have hrange : (φ '' univ)ᶜ = {w | tail w ∈ F ∧ w 0 = b} := by
    ext w
    constructor
    · intro hw
      by_contra hn
      exact hw ⟨w, mem_univ _, ite_eq_right hn⟩
    · rintro hw ⟨z, -, rfl⟩
      by_cases hz : tail z ∈ F ∧ z 0 = b
      · have := hw.2
        simp only [φ, ite_eq_left hz, update_self] at this
        exact hab this
      · simp only [φ, ite_eq_right hz] at hw
        exact hz hw
  have himg : tail '' {w | tail w ∈ F ∧ w 0 = b} = F := by
    ext u
    constructor
    · rintro ⟨w, hw, rfl⟩
      exact hw.1
    · intro hu
      exact ⟨fun n ↦ Nat.casesOn n b u, ⟨hu, rfl⟩, rfl⟩
  rw [← himg, ← hrange]
  exact himage _ (hcompl _ (himage _ (hclosed _ isClosed_univ) φ hφc)) tail htail

/-- One step of the construction, over a countable family of earlier pairs. -/
private theorem step {κ : Type} [Countable κ] (A B : κ → Set ℕ)
    (hAB : ∀ β γ, (A β ∩ B γ).Finite) (hBB : ∀ β γ, β ≠ γ → (B β ∩ B γ).Finite)
    (hB : ∀ β, (B β).Infinite)
    (hco : ∀ s : Set κ, s.Finite → {k | ∀ β ∈ s, k ∉ A β ∪ B β}.Infinite) :
    ∃ P Q : Set ℕ, (∀ β, (P ∩ B β).Finite) ∧ (∀ β, (Q ∩ A β).Finite ∧ (Q ∩ B β).Finite) ∧
      (P ∩ Q).Finite ∧ Q.Infinite ∧ (∀ β, (A β \ P).Finite) ∧
      (∀ m, {β | ¬ ∃ k, m < k ∧ k ∈ P ∧ k ∈ B β}.Finite) ∧
      ∀ s : Set κ, s.Finite → {k | k ∉ P ∪ Q ∧ ∀ β ∈ s, k ∉ A β ∪ B β}.Infinite := by
  obtain ⟨f, hf⟩ := Countable.exists_injective_nat κ
  have hle (m : ℕ) : {β | f β ≤ m}.Finite := (finite_Iic m).preimage hf.injOn
  have hlt (m : ℕ) : {β | f β < m}.Finite := (hle m).subset fun _ h ↦ le_of_lt (α := ℕ) h
  obtain ⟨x, hx, hxm⟩ : ∃ x : ℕ → ℕ, StrictMono x ∧
      ∀ m β, f β ≤ m → x m ∉ A β ∪ B β :=
    extraction_forall_of_frequently (P := fun m k ↦ ∀ β, f β ≤ m → k ∉ A β ∪ B β)
      fun m ↦ Nat.frequently_atTop_iff_infinite.2 (hco _ (hle m))
  have hN (β : κ) : ∃ N, f β ≤ N ∧ x (f β) ≤ N ∧
      ∀ γ, f γ ≤ f β → ∀ k ∈ A β, k ∈ B γ → k ≤ N := by
    obtain ⟨M, hM⟩ := ((hle (f β)).biUnion fun γ _ ↦ hAB β γ).bddAbove
    refine ⟨max M (max (f β) (x (f β))), by omega, by omega, fun γ hγ k hk hk' ↦ ?_⟩
    exact le_trans (hM (mem_biUnion (x := γ) hγ ⟨hk, hk'⟩)) (le_max_left _ _)
  choose N hNf hNx hNAB using hN
  have hy (β : κ) : ∃ y, y ∈ B β ∧ N β < y ∧ ∀ γ, f γ < f β → y ∉ B γ := by
    have hfin : (B β ∩ ⋃ γ ∈ {γ | f γ < f β}, B γ).Finite := by
      rw [inter_iUnion₂]
      refine (hlt (f β)).biUnion fun γ hγ ↦ hBB β γ ?_
      rintro rfl
      exact lt_irrefl (f β) hγ
    have hinf : (B β \ ⋃ γ ∈ {γ | f γ < f β}, B γ).Infinite := by
      rw [← sdiff_self_inter]
      exact (hB β).sdiff hfin
    obtain ⟨y, hy, hgt⟩ := hinf.exists_gt (N β)
    exact ⟨y, hy.1, hgt, fun γ hγ h ↦ hy.2 (mem_biUnion (x := γ) hγ h)⟩
  choose y hyB hyN hyn using hy
  let P : Set ℕ := {k | ∃ β, (k ∈ A β ∧ N β < k) ∨ k = y β}
  let Q : Set ℕ := range fun m ↦ x (2 * m)
  have hxP (m : ℕ) : x m ∉ P := by
    rintro ⟨β, ⟨hA, hlarge⟩ | he⟩
    · rcases le_total (f β) m with h | h
      · exact hxm m β h (Or.inl hA)
      · have := hx.monotone h
        have := hNx β
        omega
    · rcases le_or_gt (f β) m with h | h
      · exact hxm m β h (Or.inr (he ▸ hyB β))
      · have := hx.monotone h.le
        have := hNx β
        have := hyN β
        omega
  refine ⟨P, Q, fun γ ↦ ?_, fun γ ↦ ⟨?_, ?_⟩, ?_, ?_, fun β ↦ ?_, fun m ↦ ?_, fun s hs ↦ ?_⟩
  · refine (((hlt (f γ)).biUnion fun β _ ↦ hAB β γ).union ((hle (f γ)).image y)).subset ?_
    rintro k ⟨⟨β, ⟨hA, hlarge⟩ | rfl⟩, hk⟩
    · refine Or.inl (mem_biUnion (x := β) ?_ ⟨hA, hk⟩)
      by_contra h
      exact hlarge.not_ge (hNAB β γ (not_lt.1 h) k hA hk)
    · refine Or.inr ⟨β, ?_, rfl⟩
      by_contra h
      exact hyn β γ (not_le.1 h) hk
  · refine ((finite_Iio (f γ)).image fun m ↦ x (2 * m)).subset ?_
    rintro _ ⟨⟨m, rfl⟩, hk⟩
    refine ⟨m, ?_, rfl⟩
    by_contra h
    exact hxm (2 * m) γ (by simp only [mem_Iio] at h; omega) (Or.inl hk)
  · refine ((finite_Iio (f γ)).image fun m ↦ x (2 * m)).subset ?_
    rintro _ ⟨⟨m, rfl⟩, hk⟩
    refine ⟨m, ?_, rfl⟩
    by_contra h
    exact hxm (2 * m) γ (by simp only [mem_Iio] at h; omega) (Or.inr hk)
  · refine finite_empty.subset ?_
    rintro _ ⟨hP, m, rfl⟩
    exact hxP _ hP
  · exact infinite_range_of_injective (hx.injective.comp fun a b (h : 2 * a = 2 * b) ↦ by omega)
  · refine (finite_Iic (N β)).subset fun k hk ↦ ?_
    by_contra h
    exact hk.2 ⟨β, Or.inl ⟨hk.1, not_le.1 h⟩⟩
  · refine (hle m).subset fun β hβ ↦ ?_
    by_contra h
    have h' : m < f β := not_le.1 h
    exact hβ ⟨y β, h'.trans_le ((hNf β).trans (hyN β).le), ⟨β, Or.inr rfl⟩, hyB β⟩
  · obtain ⟨M, hM⟩ := (hs.image f).bddAbove
    have hinj : Injective fun m ↦ x (2 * m + 1) :=
      hx.injective.comp fun a b (h : 2 * a + 1 = 2 * b + 1) ↦ by omega
    refine ((Ici_infinite M).image hinj.injOn).mono ?_
    rintro _ ⟨m, hm, rfl⟩
    refine ⟨?_, fun β hβ ↦ hxm _ β ?_⟩
    · rintro (h | ⟨j, hj⟩)
      · exact hxP _ h
      · have := hx.injective hj
        omega
    · have h1 : f β ≤ M := hM (mem_image_of_mem f hβ)
      have h2 : M ≤ m := hm
      omega

variable (ι : Type) [LinearOrder ι] [WellFoundedLT ι]

/-- The pair built at stage `α` is compatible with the earlier ones. -/
private def Good (α : ι) (p : Set ℕ × Set ℕ) (g : Iio α → Set ℕ × Set ℕ) : Prop :=
  (∀ β, (p.1 ∩ (g β).2).Finite) ∧
    (∀ β, (p.2 ∩ (g β).1).Finite ∧ (p.2 ∩ (g β).2).Finite) ∧
    (p.1 ∩ p.2).Finite ∧ p.2.Infinite ∧ (∀ β, ((g β).1 \ p.1).Finite) ∧
    (∀ m, {β | ¬ ∃ k, m < k ∧ k ∈ p.1 ∧ k ∈ (g β).2}.Finite) ∧
    ∀ s : Set (Iio α), s.Finite →
      {k | k ∉ p.1 ∪ p.2 ∧ ∀ β ∈ s, k ∉ (g β).1 ∪ (g β).2}.Infinite

private theorem exists_system (hc : ∀ α : ι, (Iio α).Countable) :
    ∃ F : ι → Set ℕ × Set ℕ, ∀ α, Good ι α (F α) fun β ↦ F β := by
  let F : ι → Set ℕ × Set ℕ := wellFounded_lt.fix fun α ih ↦
    Classical.epsilon fun p ↦ Good ι α p fun β ↦ ih β β.property
  refine ⟨F, fun α ↦ ?_⟩
  induction α using WellFoundedLT.induction with
  | ind α ih =>
    have hF : F α = Classical.epsilon fun p ↦ Good ι α p fun β ↦ F β :=
      wellFounded_lt.fix_eq _ α
    rw [hF]
    refine Classical.epsilon_spec (p := fun p ↦ Good ι α p fun β ↦ F β) ?_
    have : Countable (Iio α) := (hc α).to_subtype
    have hAB (β γ : Iio α) : ((F β).1 ∩ (F γ).2).Finite := by
      rcases lt_trichotomy (β : ι) γ with h | h | h
      · rw [inter_comm]
        exact ((ih γ γ.property).2.1 ⟨β, h⟩).1
      · obtain rfl := Subtype.ext h
        exact (ih β β.property).2.2.1
      · exact (ih β β.property).1 ⟨γ, h⟩
    have hBB (β γ : Iio α) (hne : β ≠ γ) : ((F β).2 ∩ (F γ).2).Finite := by
      rcases lt_or_gt_of_ne (Subtype.coe_injective.ne hne) with h | h
      · rw [inter_comm]
        exact ((ih γ γ.property).2.1 ⟨β, h⟩).2
      · exact ((ih β β.property).2.1 ⟨γ, h⟩).2
    have hco (s : Set (Iio α)) (hs : s.Finite) :
        {k | ∀ β ∈ s, k ∉ (F β).1 ∪ (F β).2}.Infinite := by
      rcases s.eq_empty_or_nonempty with rfl | hne
      · simpa using infinite_univ
      obtain ⟨β, hβ, hmax⟩ := exists_max_image s Subtype.val hs hne
      let t : Set (Iio (β : ι)) :=
        (fun γ ↦ ⟨γ, lt_trans γ.property β.property⟩ : Iio (β : ι) → Iio α) ⁻¹' s
      have ht : t.Finite := hs.preimage fun a _ b _ h ↦
        Subtype.ext (congrArg (fun z : Iio α ↦ (z : ι)) h)
      refine ((ih β β.property).2.2.2.2.2.2 t ht).mono fun k hk γ hγ ↦ ?_
      rcases (hmax γ hγ).lt_or_eq with h | h
      · exact hk.2 ⟨γ, h⟩ hγ
      · obtain rfl := Subtype.ext h
        exact hk.1
    obtain ⟨P, Q, h⟩ := step (fun β : Iio α ↦ (F β).1) (fun β ↦ (F β).2) hAB hBB
      (fun β ↦ (ih β β.property).2.2.2.1) hco
    exact ⟨(P, Q), h⟩

/-- The stated Definable Ideal Axiom is refutable. -/
private theorem not_dia : ¬ DefinableIdealAxiom := by
  intro dia
  let ι := (Cardinal.aleph 1).ord.ToType
  have hc (α : ι) : (Iio α).Countable := by
    rw [← Cardinal.le_aleph0_iff_set_countable, ← Order.lt_succ_iff, Cardinal.succ_aleph0]
    refine (Cardinal.mk_Iio_lt α ?_).trans_eq (Cardinal.mk_ord_toType _)
    rw [Cardinal.mk_ord_toType, Ordinal.type_toType]
  have hunc : ¬ (univ : Set ι).Countable := by
    rw [← Cardinal.le_aleph0_iff_set_countable, Cardinal.mk_univ, Cardinal.mk_ord_toType]
    exact not_le.2 Cardinal.aleph0_lt_aleph_one
  have hne : Nonempty ι := by
    by_contra h
    rw [not_nonempty_iff] at h
    exact hunc (to_countable _)
  have hbdd (s : Set ι) (hs : s.Countable) : ∃ α, ∀ β ∈ s, β < α := by
    by_contra h
    push Not at h
    refine hunc (((hs.biUnion fun β _ ↦ (hc β).union (countable_singleton β))).mono ?_)
    intro α _
    obtain ⟨β, hβ, hle⟩ := h α
    refine mem_biUnion (x := β) hβ ?_
    exact hle.lt_or_eq.imp id id
  obtain ⟨F, hF⟩ := exists_system ι hc
  let A (α : ι) := (F α).1
  let B (α : ι) := (F α).2
  have hAB (α β : ι) : (A α ∩ B β).Finite := by
    rcases lt_trichotomy α β with h | rfl | h
    · rw [inter_comm]
      exact ((hF β).2.1 ⟨α, h⟩).1
    · exact (hF α).2.2.1
    · exact (hF α).1 ⟨β, h⟩
  have hmono (α γ : ι) (h : α < γ) : (A α \ A γ).Finite := (hF γ).2.2.2.2.1 ⟨α, h⟩
  have hmeet (α : ι) (m : ℕ) : {β | β < α ∧ ¬ ∃ k, m < k ∧ k ∈ A α ∧ k ∈ B β}.Finite := by
    refine (((hF α).2.2.2.2.2.1 m).image Subtype.val).subset ?_
    rintro β ⟨hβ, h⟩
    exact ⟨⟨β, hβ⟩, h, rfl⟩
  have hle (α γ : ι) (h : α ≤ γ) : (A α \ A γ).Finite := by
    rcases h.lt_or_eq with h | rfl
    · exact hmono α γ h
    · simp
  -- the topology: `0` and `1` are indistinguishable, the other points are isolated
  let top : TopologicalSpace ℕ :=
    { IsOpen := fun U ↦ (0 ∈ U ↔ 1 ∈ U) ∧ (0 ∈ U → ∃ α, ∀ᶠ n in atTop, n ∉ A α → n + 2 ∈ U)
      isOpen_univ := by
        obtain ⟨α⟩ := hne
        exact ⟨by simp, fun _ ↦ ⟨α, Eventually.of_forall fun _ _ ↦ mem_univ _⟩⟩
      isOpen_inter := by
        intro U V hU hV
        refine ⟨and_congr hU.1 hV.1, fun h0 ↦ ?_⟩
        obtain ⟨α, hα⟩ := hU.2 h0.1
        obtain ⟨β, hβ⟩ := hV.2 h0.2
        refine ⟨max α β, ?_⟩
        have h1 := (hle α _ (le_max_left α β)).eventually_cofinite_notMem
        have h2 := (hle β _ (le_max_right α β)).eventually_cofinite_notMem
        rw [Nat.cofinite_eq_atTop] at h1 h2
        filter_upwards [hα, hβ, h1, h2] with n hn hm hn1 hn2 hA
        exact ⟨hn fun h ↦ hn1 ⟨h, hA⟩, hm fun h ↦ hn2 ⟨h, hA⟩⟩
      isOpen_sUnion := by
        intro S hS
        constructor
        · exact ⟨fun ⟨U, hU, h⟩ ↦ ⟨U, hU, (hS U hU).1.1 h⟩,
            fun ⟨U, hU, h⟩ ↦ ⟨U, hU, (hS U hU).1.2 h⟩⟩
        rintro ⟨U, hU, h0⟩
        obtain ⟨α, hα⟩ := (hS U hU).2 h0
        exact ⟨α, hα.mono fun n hn hA ↦ ⟨U, hU, hn hA⟩⟩ }
  have hproj : IsProjectiveTopNat top :=
    projective_of_inseparable top Nat.zero_ne_one fun _ hU ↦ hU.1
  let I : Set (Set ℕ) := {S | ∀ α, {n | n + 2 ∈ S ∧ n ∈ A α}.Finite}
  have hempty : ∅ ∈ I := fun α ↦ by simp
  have hdown : ∀ S ∈ I, ∀ T ⊆ S, T ∈ I := fun S hS T hT α ↦
    (hS α).subset fun n hn ↦ ⟨hT hn.1, hn.2⟩
  have hunion : ∀ S ∈ I, ∀ T ∈ I, S ∪ T ∈ I := by
    intro S hS T hT α
    refine ((hS α).union (hT α)).subset fun n hn ↦ ?_
    exact hn.1.imp (fun h ↦ ⟨h, hn.2⟩) fun h ↦ ⟨h, hn.2⟩
  rcases dia top hproj I hempty hdown hunion 0 with ⟨S, hS, hSI, hcap⟩ | ⟨H, hH, hpos, hnet⟩
  · obtain ⟨e, he⟩ := (hS.insert ∅).exists_eq_range (insert_nonempty _ _)
    have heI (i : ℕ) : e i ∈ I := by
      have : e i ∈ insert ∅ S := he ▸ mem_range_self i
      rcases this with h | h
      · exact h ▸ hempty
      · exact hSI h
    let T (s : Finset ℕ) : Set ℕ := {n | ∃ i ∈ s, n + 2 ∈ e i}
    have hT (s : Finset ℕ) (α : ι) : (T s ∩ A α).Finite := by
      refine (s.finite_toSet.biUnion fun i _ ↦ heI i α).subset ?_
      rintro n ⟨⟨i, hi, hn⟩, hA⟩
      exact mem_biUnion (x := i) hi ⟨hn, hA⟩
    have hbad (s : Finset ℕ) : {β | (B β \ T s).Finite}.Countable := by
      have hm (m : ℕ) : {β | ∀ k ∈ B β, m < k → k ∈ T s}.Countable := by
        by_contra hu
        have hinf : {β | ∀ k ∈ B β, m < k → k ∈ T s}.Infinite := fun h ↦ hu h.countable
        let u := hinf.natEmbedding
        have hu' : (range fun n ↦ (u n : ι)).Infinite :=
          infinite_range_of_injective (Subtype.coe_injective.comp u.injective)
        obtain ⟨α, hα⟩ := hbdd _ (countable_range fun n ↦ (u n : ι))
        obtain ⟨M, hM⟩ := (hT s α).bddAbove
        obtain ⟨β, hβ, hn⟩ := hu'.exists_notMem_finset (hmeet α (max m M)).toFinset
        have : ∃ k, max m M < k ∧ k ∈ A α ∧ k ∈ B β := by
          by_contra h
          exact hn ((Finite.mem_toFinset _).2 ⟨hα β hβ, h⟩)
        obtain ⟨k, hk, hkA, hkB⟩ := this
        obtain ⟨n, rfl⟩ := hβ
        have hkT : k ∈ T s := (u n).property k hkB (lt_of_le_of_lt (le_max_left _ _) hk)
        have : k ≤ M := hM ⟨hkT, hkA⟩
        omega
      refine (countable_iUnion hm).mono fun β hβ ↦ ?_
      obtain ⟨m, hm⟩ := Finite.bddAbove (show (B β \ T s).Finite from hβ)
      refine mem_iUnion.2 ⟨m, fun k hk hlt ↦ ?_⟩
      by_contra h
      exact absurd (hm ⟨hk, h⟩) (not_le.2 hlt)
    obtain ⟨β, hβ⟩ : ∃ β, ∀ s : Finset ℕ, (B β \ T s).Infinite := by
      by_contra h
      push Not at h
      refine hunc ((countable_iUnion hbad).mono fun β _ ↦ ?_)
      obtain ⟨s, hs⟩ := h β
      exact mem_iUnion.2 ⟨s, hs⟩
    obtain ⟨d, hd, hdm⟩ : ∃ d : ℕ → ℕ, StrictMono d ∧ ∀ n, d n ∈ B β \ T (Finset.range (n + 1)) :=
      extraction_forall_of_frequently (P := fun n k ↦ k ∈ B β \ T (Finset.range (n + 1)))
        fun n ↦ Nat.frequently_atTop_iff_infinite.2 (hβ _)
    have hinj : Injective fun n ↦ d n + 2 := fun a b h ↦ hd.injective (Nat.add_right_cancel h)
    have htend : Tendsto (fun n ↦ d n + 2) atTop (@nhds ℕ top 0) := by
      let : TopologicalSpace ℕ := top
      refine tendsto_nhds.2 fun U hU h0 ↦ ?_
      obtain ⟨α, hα⟩ := hU.2 h0
      have h1 := ((hAB α β).preimage hd.injective.injOn).eventually_cofinite_notMem
      rw [Nat.cofinite_eq_atTop] at h1
      filter_upwards [hd.tendsto_atTop.eventually hα, h1] with n hn hn'
      exact hn fun h ↦ hn' ⟨h, (hdm n).1⟩
    obtain ⟨Y, hY, hinf⟩ := hcap _ hinj htend
    obtain ⟨i, hi⟩ : Y ∈ range e := he ▸ mem_insert_of_mem _ hY
    refine hinf (((finite_Iio i).image fun n ↦ d n + 2).subset ?_)
    rintro _ ⟨⟨n, rfl⟩, hn⟩
    refine ⟨n, ?_, rfl⟩
    by_contra h
    refine (hdm n).2 ⟨i, Finset.mem_range.2 ?_, hi ▸ hn⟩
    simp only [mem_Iio] at h
    omega
  · have hwit (Y : H) : ∃ α, {n | n + 2 ∈ (Y : Set ℕ) ∧ n ∈ A α}.Infinite := by
      by_contra h
      push Not at h
      exact hpos Y Y.property h
    choose w hw using hwit
    have : Countable H := hH.to_subtype
    obtain ⟨γ, hγ⟩ := hbdd _ (countable_range w)
    let U : Set ℕ := {k | ∀ n, k = n + 2 → n ∉ A γ}
    have h0 : (0 : ℕ) ∈ U := fun n h ↦ by omega
    have h1 : (1 : ℕ) ∈ U := fun n h ↦ by omega
    have hU : @IsOpen ℕ top U := by
      refine ⟨iff_of_true h0 h1, fun _ ↦ ⟨γ, Eventually.of_forall fun n hn m hm ↦ ?_⟩⟩
      obtain rfl : n = m := by omega
      exact hn
    obtain ⟨Y, hY, hYU⟩ := hnet U hU h0
    refine hw ⟨Y, hY⟩ ?_
    refine ((hYU γ).union (hmono _ γ (hγ _ (mem_range_self ⟨Y, hY⟩)))).subset ?_
    rintro n ⟨hnY, hnA⟩
    by_cases h : n ∈ A γ
    · exact Or.inl ⟨⟨hnY, fun hn ↦ hn n rfl h⟩, h⟩
    · exact Or.inr ⟨hnA, h⟩

/-- TBE-OP-1562: the implication holds because its premise is false. -/
public theorem proved1562 : HrusakShibakovProjectiveRemotelySeqGroupC1OrKOmega :=
  fun h ↦ (not_dia h).elim

/-- TBE-OP-1563: the implication holds because its premise is false. -/
public theorem proved1563 : HrusakShibakovProjectiveStronglyGroomedGroupCoreflection :=
  fun h ↦ (not_dia h).elim

end TopologyByExample.OpenProblems.Resolved.TbeOp1562
