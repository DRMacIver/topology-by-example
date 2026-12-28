/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import Mathlib.Order.PiLex
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Countable

/-!
# Nodes of a coherent tree of rational sequences

Let `e d`, for `d < ω₁`, be a coherent sequence of finite-to-one functions from `d` to the natural
numbers. A node of level `d` is a function `t` from the countable ordinals to the rational numbers
which differs from `e d` at only finitely many places below `d` and vanishes from `d` on. The
functions are ordered lexicographically. This file proves the facts on nodes that are used to
build an ordered continuum: there are countably many nodes at each level, they are densely
ordered without end points, nodes of large level are dense among all nodes, and there is no
uncountable branch.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set TopologyByExample.OmegaOne

namespace TopologyByExample.OpenProblems.Resolved.CoherentLine

/-- The rational sequences of length `ω₁` with the lexicographic order. -/
public abbrev Seq : Type := Lex (OmegaOne → ℚ)

public theorem lt_iff {a b : Seq} : a < b ↔ ∃ i, (∀ j < i, a j = b j) ∧ a i < b i := Iff.rfl

/-- The nodes of level `d`. -/
@[expose] public def Node (d : OmegaOne) : Set Seq :=
  {t | {ξ | ξ < d ∧ t ξ ≠ coherentSeq d ξ}.Finite ∧ ∀ ξ, d ≤ ξ → t ξ = 0}

private theorem coherent {d η : OmegaOne} (h : d ≤ η) :
    {ξ | ξ < d ∧ coherentSeq η ξ ≠ coherentSeq d ξ}.Finite := by
  rcases h.eq_or_lt with rfl | h
  · simp
  · exact finite_coherentSeq_ne h

private theorem restrict {f : OmegaOne → ℚ} {d η : OmegaOne} (h : d ≤ η)
    (hf : {ξ | ξ < η ∧ f ξ ≠ coherentSeq η ξ}.Finite) :
    {ξ | ξ < d ∧ f ξ ≠ coherentSeq d ξ}.Finite := by
  refine (hf.union (coherent h)).subset fun ξ hξ ↦ ?_
  by_cases h1 : f ξ = coherentSeq η ξ
  · exact Or.inr ⟨hξ.1, fun h2 ↦ hξ.2 (by rw [h1, h2])⟩
  · exact Or.inl ⟨hξ.1.trans_le h, h1⟩

/-! ### Truncation and replacement of an initial segment -/

/-- The sequence that agrees with `t` below `d` and with `a` from `d` on. -/
@[expose] public noncomputable def splice (d : OmegaOne) (t a : Seq) : Seq :=
  toLex fun ξ ↦ if ξ < d then t ξ else a ξ

/-- The truncation of a sequence at `d`. -/
@[expose] public noncomputable def trunc (d : OmegaOne) (a : Seq) : Seq :=
  splice d a (toLex fun _ ↦ 0)

public theorem splice_of_lt {d ξ : OmegaOne} (t a : Seq) (h : ξ < d) : splice d t a ξ = t ξ :=
  ite_eq_left h

public theorem splice_of_le {d ξ : OmegaOne} (t a : Seq) (h : d ≤ ξ) : splice d t a ξ = a ξ :=
  ite_eq_right h.not_gt

public theorem trunc_of_lt {d ξ : OmegaOne} (a : Seq) (h : ξ < d) : trunc d a ξ = a ξ :=
  splice_of_lt a _ h

public theorem trunc_of_le {d ξ : OmegaOne} (a : Seq) (h : d ≤ ξ) : trunc d a ξ = 0 :=
  splice_of_le a _ h

public theorem splice_mem {d η : OmegaOne} {t a : Seq} (h : d ≤ η) (ht : t ∈ Node d)
    (ha : a ∈ Node η) : splice d t a ∈ Node η := by
  refine ⟨((ht.1.union (coherent h)).union ha.1).subset fun ξ hξ ↦ ?_, fun ξ hξ ↦ ?_⟩
  · rcases lt_or_ge ξ d with h1 | h1
    · refine Or.inl ?_
      by_cases h2 : t ξ = coherentSeq d ξ
      · refine Or.inr ⟨h1, fun h3 ↦ hξ.2 ?_⟩
        rw [splice_of_lt t a h1, h2, h3]
      · exact Or.inl ⟨h1, h2⟩
    · refine Or.inr ⟨hξ.1, fun h2 ↦ hξ.2 ?_⟩
      rw [splice_of_le t a h1, h2]
  · rw [splice_of_le t a (h.trans hξ)]
    exact ha.2 ξ hξ

public theorem trunc_mem {d η : OmegaOne} {a : Seq} (h : d ≤ η) (ha : a ∈ Node η) :
    trunc d a ∈ Node d := by
  refine ⟨(restrict h ha.1).subset fun ξ hξ ↦ ⟨hξ.1, ?_⟩, fun ξ hξ ↦ trunc_of_le a hξ⟩
  rw [← trunc_of_lt a hξ.1]
  exact hξ.2

public theorem trunc_eq {d : OmegaOne} {t : Seq} (ht : t ∈ Node d) : trunc d t = t :=
  funext fun ξ ↦ (lt_or_ge ξ d).elim (trunc_of_lt t) fun h ↦ (trunc_of_le t h).trans (ht.2 ξ h).symm

public theorem trunc_splice {d : OmegaOne} {t a : Seq} (ht : t ∈ Node d) :
    trunc d (splice d t a) = t :=
  funext fun ξ ↦ (lt_or_ge ξ d).elim
    (fun h ↦ (trunc_of_lt _ h).trans (splice_of_lt t a h))
    fun h ↦ (trunc_of_le _ h).trans (ht.2 ξ h).symm

public theorem splice_trunc {d : OmegaOne} (t a : Seq) (h : t = trunc d a) :
    splice d t a = a :=
  funext fun ξ ↦ (lt_or_ge ξ d).elim
    (fun h1 ↦ by rw [splice_of_lt t a h1, h, trunc_of_lt a h1]) (splice_of_le t a)

public theorem splice_splice {d : OmegaOne} (s t a : Seq) :
    splice d s (splice d t a) = splice d s a :=
  funext fun ξ ↦ (lt_or_ge ξ d).elim
    (fun h ↦ (splice_of_lt _ _ h).trans (splice_of_lt _ _ h).symm)
    fun h ↦ (splice_of_le _ _ h).trans ((splice_of_le _ _ h).trans (splice_of_le _ _ h).symm)

public theorem trunc_eq_or_lt (d : OmegaOne) {a b : Seq} (h : a < b) :
    trunc d a = trunc d b ∨ trunc d a < trunc d b := by
  obtain ⟨i, hi, hab⟩ := lt_iff.1 h
  rcases lt_or_ge i d with hid | hid
  · refine Or.inr (lt_iff.2 ⟨i, fun j hj ↦ ?_, ?_⟩)
    · rw [trunc_of_lt a (hj.trans hid), trunc_of_lt b (hj.trans hid), hi j hj]
    · rwa [trunc_of_lt a hid, trunc_of_lt b hid]
  · refine Or.inl (funext fun ξ ↦ (lt_or_ge ξ d).elim (fun h1 ↦ ?_) fun h1 ↦ ?_)
    · rw [trunc_of_lt a h1, trunc_of_lt b h1, hi ξ (h1.trans_le hid)]
    · rw [trunc_of_le a h1, trunc_of_le b h1]

/-- Replacing the initial segments of length `d` by means of an increasing map preserves the
order. -/
public theorem splice_lt {d : OmegaOne} {f : Node d → Node d} (hf : StrictMono f) {a b : Seq}
    (ha : trunc d a ∈ Node d) (hb : trunc d b ∈ Node d) (h : a < b) :
    splice d (f ⟨_, ha⟩) a < splice d (f ⟨_, hb⟩) b := by
  rcases trunc_eq_or_lt d h with h1 | h1
  · obtain ⟨i, hi, hab⟩ := lt_iff.1 h
    have hid : d ≤ i := by
      by_contra! hid
      have := congrFun h1 i
      rw [trunc_of_lt a hid, trunc_of_lt b hid] at this
      exact hab.ne this
    have h2 : f ⟨_, ha⟩ = f ⟨_, hb⟩ := congrArg f (Subtype.ext h1)
    rw [h2]
    refine lt_iff.2 ⟨i, fun j hj ↦ ?_, ?_⟩
    · rcases lt_or_ge j d with hjd | hjd
      · rw [splice_of_lt _ _ hjd, splice_of_lt _ _ hjd]
      · rw [splice_of_le _ _ hjd, splice_of_le _ _ hjd, hi j hj]
    · rwa [splice_of_le _ _ hid, splice_of_le _ _ hid]
  · have h2 : f ⟨_, ha⟩ < f ⟨_, hb⟩ := hf h1
    obtain ⟨i, hi, hab⟩ := lt_iff.1 h2
    have hid : i < d := by
      by_contra! hid
      rw [(f ⟨_, ha⟩).property.2 i hid, (f ⟨_, hb⟩).property.2 i hid] at hab
      exact hab.false
    refine lt_iff.2 ⟨i, fun j hj ↦ ?_, ?_⟩
    · rw [splice_of_lt _ _ (hj.trans hid), splice_of_lt _ _ (hj.trans hid), hi j hj]
    · rwa [splice_of_lt _ _ hid, splice_of_lt _ _ hid]

/-! ### Changing one value -/

/-- The sequence `t` with the value at `ξ` replaced by `r`. -/
@[expose] public noncomputable def change (t : Seq) (ξ : OmegaOne) (r : ℚ) : Seq :=
  toLex fun η ↦ if η = ξ then r else t η

public theorem change_self (t : Seq) (ξ : OmegaOne) (r : ℚ) : change t ξ r ξ = r :=
  ite_eq_left rfl

public theorem change_of_ne (t : Seq) {ξ η : OmegaOne} (r : ℚ) (h : η ≠ ξ) :
    change t ξ r η = t η :=
  ite_eq_right h

public theorem change_mem {d ξ : OmegaOne} {t : Seq} (ht : t ∈ Node d) (h : ξ < d) (r : ℚ) :
    change t ξ r ∈ Node d := by
  refine ⟨(ht.1.union (finite_singleton ξ)).subset fun η hη ↦ ?_, fun η hη ↦ ?_⟩
  · by_cases h1 : η = ξ
    · exact Or.inr h1
    · exact Or.inl ⟨hη.1, by rw [← change_of_ne t r h1]; exact hη.2⟩
  · rw [change_of_ne t r (h.trans_le hη).ne']
    exact ht.2 η hη

public theorem change_succ_mem {d : OmegaOne} {t : Seq} (ht : t ∈ Node d) (r : ℚ) :
    change t d r ∈ Node (Order.succ d) := by
  refine ⟨((ht.1.union (coherent (Order.le_succ d))).union (finite_singleton d)).subset
    fun η hη ↦ ?_, fun η hη ↦ ?_⟩
  · by_cases h1 : η = d
    · exact Or.inr h1
    · have h2 : η < d := (Order.lt_succ_iff.1 hη.1).lt_of_ne h1
      refine Or.inl ?_
      by_cases h3 : t η = coherentSeq d η
      · refine Or.inr ⟨h2, fun h4 ↦ hη.2 ?_⟩
        rw [change_of_ne t r h1, h3, h4]
      · exact Or.inl ⟨h2, h3⟩
  · have h1 : d < η := (Order.lt_succ d).trans_le hη
    rw [change_of_ne t r h1.ne']
    exact ht.2 η h1.le

public theorem lt_change {t : Seq} {ξ : OmegaOne} {r : ℚ} (h : t ξ < r) : t < change t ξ r :=
  lt_iff.2 ⟨ξ, fun _ hj ↦ (change_of_ne t r hj.ne).symm, by rwa [change_self]⟩

public theorem change_lt {t : Seq} {ξ : OmegaOne} {r : ℚ} (h : r < t ξ) : change t ξ r < t :=
  lt_iff.2 ⟨ξ, fun _ hj ↦ change_of_ne t r hj.ne, by rwa [change_self]⟩

/-! ### Density and countability -/

public instance (d : OmegaOne) : DenselyOrdered (Node d) := by
  refine ⟨fun s t h ↦ ?_⟩
  obtain ⟨i, hi, hst⟩ := lt_iff.1 (show (s : Seq) < t from h)
  have hid : i < d := by
    by_contra! hid
    rw [s.property.2 i hid, t.property.2 i hid] at hst
    exact hst.false
  obtain ⟨r, hr, hr'⟩ := exists_between hst
  have h1 : change s i r < t := lt_iff.2
    ⟨i, fun j hj ↦ (change_of_ne _ r hj.ne).trans (hi j hj), by rwa [change_self]⟩
  exact ⟨⟨_, change_mem s.property hid r⟩, lt_change (t := s) hr, h1⟩

public instance (d : OmegaOne) : Countable (Node d) := by
  let P : Set (OmegaOne × ℚ) := Iio d ×ˢ univ
  have hP : P.Countable := (countable_Iio d).prod countable_univ
  let g : Seq → Set (OmegaOne × ℚ) := fun t ↦ {p | p.1 < d ∧ t p.1 = p.2 ∧
    p.2 ≠ coherentSeq d p.1}
  refine Set.MapsTo.countable_of_injOn (f := g)
    (t := {s | s.Finite ∧ s ⊆ P}) (fun t ht ↦ ⟨?_, fun p hp ↦ ⟨hp.1, mem_univ _⟩⟩)
    (fun s hs t ht hst ↦ funext fun ξ ↦ ?_) (Set.countable_ofPred_finite_subset hP)
  · refine (ht.1.image fun ξ ↦ (ξ, t ξ)).subset ?_
    rintro ⟨ξ, r⟩ ⟨h1, h2, h3⟩
    simp only at h1 h2 h3
    subst h2
    exact ⟨ξ, ⟨h1, h3⟩, rfl⟩
  · rcases lt_or_ge ξ d with h | h
    · by_cases h1 : s ξ = coherentSeq d ξ
      · by_contra h2
        have h3 : (ξ, t ξ) ∈ g t := ⟨h, rfl, fun h4 ↦ h2 (h1.trans h4.symm)⟩
        rw [← hst] at h3
        exact h2 h3.2.1
      · have h3 : (ξ, s ξ) ∈ g s := ⟨h, rfl, h1⟩
        rw [hst] at h3
        exact h3.2.1.symm
    · rw [hs.2 ξ h, ht.2 ξ h]

/-- A node of level `d`. -/
public theorem exists_node (d : OmegaOne) : (Node d).Nonempty := by
  refine ⟨toLex fun ξ ↦ if ξ < d then (coherentSeq d ξ : ℚ) else 0, ?_, fun ξ hξ ↦ ?_⟩
  · refine finite_empty.subset fun ξ hξ ↦ hξ.2 (ite_eq_left hξ.1)
  · exact ite_eq_right hξ.not_gt

/-- Between any two nodes there is a node of large level together with all its extensions. -/
public theorem exists_between_nodes {α β : OmegaOne} {a b : Seq} (ha : a ∈ Node α)
    (hb : b ∈ Node β) (h : a < b) (d : OmegaOne) :
    ∃ η, d ≤ η ∧ ∃ c ∈ Node η, ∀ c' : Seq, (∀ j < η, c' j = c j) → a < c' ∧ c' < b := by
  obtain ⟨i, hi, hab⟩ := lt_iff.1 h
  have hfin : {ξ | ξ < i ∧ a ξ ≠ coherentSeq i ξ}.Finite := by
    rcases le_or_gt i α with h1 | h1
    · exact restrict h1 ha.1
    rcases le_or_gt i β with h2 | h2
    · refine (restrict h2 hb.1).subset fun ξ hξ ↦ ⟨hξ.1, ?_⟩
      rw [← hi ξ hξ.1]
      exact hξ.2
    · rw [ha.2 i h1.le, hb.2 i h2.le] at hab
      exact (hab.false).elim
  obtain ⟨r, hr, hr'⟩ := exists_between hab
  let η := max d (Order.succ i)
  have hiη : i < η := (Order.lt_succ i).trans_le (le_max_right _ _)
  obtain ⟨t, ht⟩ := exists_node η
  let a' : Seq := trunc i a
  have ha' : a' ∈ Node i :=
    ⟨hfin.subset fun ξ hξ ↦ ⟨hξ.1, by rw [← trunc_of_lt a hξ.1]; exact hξ.2⟩,
      fun ξ hξ ↦ trunc_of_le a hξ⟩
  have hv : ∀ j < i, change (splice i a' t) i r j = a j := fun j hj ↦
    (change_of_ne _ r hj.ne).trans ((splice_of_lt _ _ hj).trans (trunc_of_lt a hj))
  refine ⟨η, le_max_left _ _, change (splice i a' t) i r,
    change_mem (splice_mem hiη.le ha' ht) hiη r, fun c' hc' ↦ ⟨lt_iff.2 ⟨i, fun j hj ↦ ?_, ?_⟩,
      lt_iff.2 ⟨i, fun j hj ↦ ?_, ?_⟩⟩⟩
  · rw [hc' j (hj.trans hiη), hv j hj]
  · rw [hc' i hiη, change_self]; exact hr
  · rw [hc' j (hj.trans hiη), hv j hj, hi j hj]
  · rw [hc' i hiη, change_self]; exact hr'

/-! ### Branches -/

private theorem no_branch (b : OmegaOne → ℚ)
    (hb : ∀ d, {ξ | ξ < d ∧ b ξ ≠ coherentSeq d ξ}.Finite) : False := by
  obtain ⟨r, hr⟩ : ∃ r, ¬ (b ⁻¹' {r}).Countable := by
    by_contra! h
    refine not_countable_univ (α := OmegaOne) ?_
    rw [← preimage_univ (f := b), ← iUnion_of_singleton ℚ, preimage_iUnion]
    exact countable_iUnion h
  have hinf : (b ⁻¹' {r}).Infinite := fun h ↦ hr h.countable
  let f := hinf.natEmbedding
  obtain ⟨d, hd⟩ := bddAbove_of_countable (countable_range fun n ↦ (f n : OmegaOne))
  have h1 : ∀ n, (f n : OmegaOne) < Order.succ d := fun n ↦ Order.lt_succ_iff.2 (hd ⟨n, rfl⟩)
  have h2 : (range fun n ↦ (f n : OmegaOne)).Infinite :=
    infinite_range_of_injective (Subtype.val_injective.comp f.injective)
  refine h2 (((hb (Order.succ d)).union (finite_coherentSeq_le (Order.succ d) ⌈r⌉₊)).subset ?_)
  rintro _ ⟨n, rfl⟩
  by_cases h3 : b (f n) = coherentSeq (Order.succ d) (f n)
  · refine Or.inr ⟨h1 n, ?_⟩
    have h4 : b (f n) = r := (f n).property
    have h5 : ((coherentSeq (Order.succ d) (f n) : ℕ) : ℚ) ≤ (⌈r⌉₊ : ℕ) := by
      rw [← h3, h4]
      exact Nat.le_ceil r
    exact Nat.cast_le.1 h5
  · exact Or.inl ⟨h1 n, h3⟩

/-- Among nodes with unboundedly many levels, two split below both levels. -/
public theorem exists_split {F : Set OmegaOne} (hF : ∀ d, ∃ α ∈ F, d < α) {z : OmegaOne → Seq}
    (hz : ∀ α ∈ F, z α ∈ Node α) : ∃ α ∈ F, ∃ β ∈ F, α < β ∧
      ∃ i < α, (∀ j < i, z α j = z β j) ∧ z α i ≠ z β i := by
  have key : ∃ α ∈ F, ∃ β ∈ F, α < β ∧ ∃ i < α, z α i ≠ z β i := by
    by_contra! h
    have h1 : ∀ α ∈ F, ∀ β ∈ F, ∀ i < α, i < β → z α i = z β i := fun α hα β hβ i h2 h3 ↦ by
      rcases lt_trichotomy α β with h4 | rfl | h4
      · exact h α hα β hβ h4 i h2
      · rfl
      · exact (h β hβ α hα h4 i h3).symm
    choose g hg hg' using hF
    refine no_branch (fun ξ ↦ z (g ξ) ξ) fun d ↦ ?_
    refine (restrict (hg' d).le (hz _ (hg d)).1).subset fun ξ hξ ↦ ⟨hξ.1, ?_⟩
    rw [← h1 _ (hg ξ) _ (hg d) ξ (hg' ξ) (hξ.1.trans (hg' d))]
    exact hξ.2
  obtain ⟨α, hα, β, hβ, hαβ, i, hi, hne⟩ := key
  have hS : {j | z α j ≠ z β j}.Nonempty := ⟨i, hne⟩
  refine ⟨α, hα, β, hβ, hαβ, wellFounded_lt.min _ hS, ?_, fun j hj ↦ ?_,
    wellFounded_lt.min_mem _ hS⟩
  · exact (not_lt.1 (wellFounded_lt.not_lt_min _ (show i ∈ {j | z α j ≠ z β j} from hne))).trans_lt
      hi
  · by_contra h
    exact wellFounded_lt.not_lt_min _ (show j ∈ {j | z α j ≠ z β j} from h) hj

end TopologyByExample.OpenProblems.Resolved.CoherentLine
