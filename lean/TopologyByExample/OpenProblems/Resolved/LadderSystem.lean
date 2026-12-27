/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.PLots

/-!
# A recursive construction of neighbourhood systems on `ω₂`

We construct, by recursion on `α < ω₂`, decreasing `ω₁`-sequences `N α i` of subsets of `α + 1`
containing `α`, together with functions `T α : ℕ → ℕ`, such that the sets `N α i` are the basic
neighbourhoods of the points of a Hausdorff `P`-space in which each `N α i` is Lindelöf and
`T β ≤ T α` for `β ∈ N α i`. At stage `α` a prescribed task is carried out: either `T α` is a
given function, or a given `ω₁`-sequence below `α` gets an accumulation point. The second kind of
task uses that every family of `ℵ₁` functions from `ℕ` to `ℕ` is bounded modulo finite sets.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Cardinal

namespace TopologyByExample.OpenProblems.Resolved.LadderSystem

open PLotsSpace

/-- Recursion along a well-order with a condition relating each value to the earlier ones. -/
theorem exists_rec {ι D : Type} [LinearOrder ι] [WellFoundedLT ι] [Nonempty D]
    (G : (ι → D) → ι → D → Prop)
    (congr : ∀ f f' α d, (∀ β < α, f β = f' β) → G f α d → G f' α d)
    (step : ∀ f α, (∀ β < α, G f β (f β)) → ∃ d, G f α d) :
    ∃ f : ι → D, ∀ α, G f α (f α) := by
  classical
  let ext : ∀ α, (∀ β, β < α → D) → ι → D := fun α ih β ↦
    if h : β < α then ih β h else Classical.arbitrary D
  let F : ∀ α, (∀ β, β < α → D) → D := fun α ih ↦ Classical.epsilon fun d ↦ G (ext α ih) α d
  let f : ι → D := (wellFounded_lt (α := ι)).fix F
  have hf : ∀ α, f α = F α fun β _ ↦ f β := fun α ↦ WellFounded.fix_eq _ _ _
  have he : ∀ α β, β < α → ext α (fun β _ ↦ f β) β = f β := fun α β h ↦ dite_eq_left h
  refine ⟨f, fun α ↦ ?_⟩
  induction α using (wellFounded_lt (α := ι)).induction with
  | h α ih =>
    obtain ⟨d, hd⟩ := step f α ih
    have h1 : G (ext α fun β _ ↦ f β) α d := congr _ _ _ _ (fun β h ↦ (he α β h).symm) hd
    have h2 := Classical.epsilon_spec (p := fun d ↦ G (ext α fun β _ ↦ f β) α d) ⟨d, h1⟩
    rw [hf α]
    exact congr _ _ _ _ (fun β h ↦ he α β h) h2

/-- The value at a point: a function on `ℕ` and a sequence of neighbourhoods. -/
abbrev Datum : Type := (ℕ → ℕ) × (OmegaOne → Set OmegaTwo)

/-- The conditions on the value `d` at `α`, given the values `f β` for `β < α` and the tasks
`E`. -/
structure Good (E : OmegaTwo → (ℕ → ℕ) ⊕ (OmegaOne → OmegaTwo)) (f : OmegaTwo → Datum)
    (α : OmegaTwo) (d : Datum) : Prop where
  anti : Antitone d.2
  mem : ∀ i, α ∈ d.2 i
  sub : ∀ i, d.2 i ⊆ Iic α
  op : ∀ i, ∀ β ∈ d.2 i, β < α → ∃ j, (f β).2 j ⊆ d.2 i
  le : ∀ i, ∀ β ∈ d.2 i, β < α → (f β).1 ≤ d.1
  lin : ∀ i j, ∀ c : OmegaTwo → OmegaOne, ∃ C : Set OmegaTwo, C.Countable ∧
    C ⊆ d.2 i ∩ Iio α ∧ d.2 i ⊆ d.2 j ∪ ⋃ γ ∈ C, (f γ).2 (c γ)
  sep : ∀ β < α, ∃ i j, Disjoint ((f β).2 i) (d.2 j)
  tar : ∀ g, E α = .inl g → d.1 = g
  acc : ∀ s, E α = .inr s → Function.Injective s → (∀ ξ, s ξ < α) →
    (∃ γ < α, ∀ i, (((f γ).2 i ∩ range s) \ {γ}).Nonempty) ∨ ∀ i, (d.2 i ∩ range s).Nonempty

variable {E : OmegaTwo → (ℕ → ℕ) ⊕ (OmegaOne → OmegaTwo)} {f : OmegaTwo → Datum}

/-- The conditions at `α` involve only the values below `α`. -/
theorem Good.congr {f' : OmegaTwo → Datum} {α : OmegaTwo} {d : Datum}
    (h : ∀ β < α, f β = f' β) (H : Good E f α d) : Good E f' α d where
  anti := H.anti
  mem := H.mem
  sub := H.sub
  op i _ hβ hα := h _ hα ▸ H.op i _ hβ hα
  le i _ hβ hα := h _ hα ▸ H.le i _ hβ hα
  lin i j c := by
    obtain ⟨C, hC, h1, h2⟩ := H.lin i j c
    refine ⟨C, hC, h1, h2.trans_eq (congrArg _ (iUnion₂_congr fun γ hγ ↦ ?_))⟩
    rw [h γ (h1 hγ).2]
  sep β hβ := h β hβ ▸ H.sep β hβ
  tar := H.tar
  acc s h1 h2 h3 := (H.acc s h1 h2 h3).imp_left fun ⟨γ, hγ, h4⟩ ↦ ⟨γ, hγ, h γ hγ ▸ h4⟩

section System

variable {S : Set OmegaTwo}

/-- The neighbourhoods are open. -/
theorem exists_subset (H : ∀ β ∈ S, Good E f β (f β)) {β γ : OmegaTwo} {i : OmegaOne}
    (hβ : β ∈ S) (hγ : γ ∈ (f β).2 i) : ∃ j, (f γ).2 j ⊆ (f β).2 i := by
  rcases (mem_Iic.1 ((H β hβ).sub i hγ)).eq_or_lt with rfl | h
  · exact ⟨i, Subset.rfl⟩
  · exact (H β hβ).op i γ hγ h

/-- The functions are largest at the centre of a neighbourhood. -/
theorem le_of_mem (H : ∀ β ∈ S, Good E f β (f β)) {β γ : OmegaTwo} {i : OmegaOne}
    (hβ : β ∈ S) (hγ : γ ∈ (f β).2 i) : (f γ).1 ≤ (f β).1 := by
  rcases (mem_Iic.1 ((H β hβ).sub i hγ)).eq_or_lt with rfl | h
  · exact le_rfl
  · exact (H β hβ).le i γ hγ h

/-- The neighbourhoods are Lindelöf. -/
theorem exists_cover (H : ∀ β ∈ S, Good E f β (f β)) {β : OmegaTwo} (hβ : β ∈ S)
    (i : OmegaOne) (c : OmegaTwo → OmegaOne) : ∃ C : Set OmegaTwo, C.Countable ∧
      C ⊆ (f β).2 i ∧ (f β).2 i ⊆ ⋃ γ ∈ C, (f γ).2 (c γ) := by
  obtain ⟨C, hC, h1, h2⟩ := (H β hβ).lin i (c β) c
  refine ⟨insert β C, hC.insert β, insert_subset ((H β hβ).mem i) fun x hx ↦ (h1 hx).1, ?_⟩
  rw [biUnion_insert]
  exact h2

/-- Different points have disjoint neighbourhoods. -/
theorem exists_disjoint (H : ∀ β ∈ S, Good E f β (f β)) {β γ : OmegaTwo} (hβ : β ∈ S)
    (hγ : γ ∈ S) (h : β ≠ γ) : ∃ i j, Disjoint ((f β).2 i) ((f γ).2 j) := by
  rcases h.lt_or_gt with h | h
  · exact (H γ hγ).sep β h
  · obtain ⟨i, j, h⟩ := (H β hβ).sep γ h
    exact ⟨j, i, h.symm⟩

/-- The neighbourhoods are closed. -/
theorem exists_disjoint_of_notMem (H : ∀ β ∈ S, Good E f β (f β)) (hS : IsLowerSet S)
    {β γ : OmegaTwo} (hβ : β ∈ S) (hγ : γ ∈ S) {i : OmegaOne} (h : γ ∉ (f β).2 i) :
    ∃ j, Disjoint ((f γ).2 j) ((f β).2 i) := by
  have h1 : ∀ x, ∃ a b, x ∈ (f β).2 i → Disjoint ((f x).2 a) ((f γ).2 b) := fun x ↦ by
    by_cases hx : x ∈ (f β).2 i
    · obtain ⟨a, b, h2⟩ := exists_disjoint H (hS ((H β hβ).sub i hx) hβ) hγ
        fun h3 ↦ h (h3 ▸ hx)
      exact ⟨a, b, fun _ ↦ h2⟩
    · exact ⟨⊥, ⊥, fun h ↦ (hx h).elim⟩
  choose a b hab using h1
  obtain ⟨C, hC, h2, h3⟩ := exists_cover H hβ i a
  obtain ⟨j, hj⟩ := OmegaOne.bddAbove_of_countable (hC.image b)
  refine ⟨j, disjoint_left.2 fun x hx hxβ ↦ ?_⟩
  obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.1 (h3 hxβ)
  exact disjoint_left.1 (hab y (h2 hy)) hxy
    ((H γ hγ).anti (hj (mem_image_of_mem b hy)) hx)

end System

/-- The cardinality of `ω₂`. -/
theorem mk_omegaTwo : #OmegaTwo = Order.succ (ℵ₁ : Cardinal.{0}) := by
  rw [OmegaTwo, mk_toType, card_ord]

/-- An initial segment of `ω₂` is an image of `ω₁`. -/
theorem exists_enum {α : OmegaTwo} (h : (Iio α).Nonempty) :
    ∃ e : OmegaOne → OmegaTwo, range e = Iio α := by
  have h1 : #(Iio α) < Order.succ (ℵ₁ : Cardinal.{0}) :=
    mk_omegaTwo ▸ Cardinal.mk_Iio_lt α (by
      rw [mk_omegaTwo]
      exact (Ordinal.type_toType ordTwo).symm)
  have h2 : #OmegaOne = ℵ₁ := by rw [OmegaOne, mk_toType, Ordinal.card_omega]
  obtain ⟨g⟩ : Nonempty (Iio α ↪ OmegaOne) :=
    Cardinal.le_def _ _ |>.1 ((Order.lt_succ_iff.1 h1).trans_eq h2.symm)
  have := h.to_subtype
  refine ⟨fun i ↦ (Function.invFun g i).val, ?_⟩
  have h3 := (Function.invFun_surjective g.injective).range_eq
  rw [range_comp' Subtype.val, h3, image_univ, Subtype.range_coe]

/-- `OmegaOne` is not a countable set. -/
theorem not_countable_univ : ¬ (Set.univ : Set OmegaOne).Countable := fun h ↦
  not_countable (countable_univ_iff.1 h)

/-- A closed discrete `ω₁`-sequence has a subsequence of size `ℵ₁` with a discrete family of
neighbourhoods on which the functions are bounded. -/
theorem exists_ladder {α : OmegaTwo} (H : ∀ β ∈ Iio α, Good E f β (f β))
    (hb : ∀ F : OmegaOne → ℕ → ℕ, ∃ h : ℕ → ℕ, ∀ ξ, ∃ m, ∀ n, F ξ n ≤ h n + m)
    {s : OmegaOne → OmegaTwo} (hs : Function.Injective s) (hsα : ∀ ξ, s ξ < α)
    (hd : ∀ γ < α, ∃ i, (f γ).2 i ∩ range s ⊆ {γ}) :
    ∃ (t : ℕ → ℕ) (J : Set OmegaOne) (b : OmegaOne → OmegaTwo) (k : OmegaOne → OmegaOne)
      (ρ : OmegaTwo → OmegaOne), ¬ J.Countable ∧
      (∀ r ∈ J, b r ∈ range s ∧ (f (b r)).1 ≤ t ∧ ∀ x ∈ (f (b r)).2 (k r), ρ x = r) ∧
      ∀ γ < α, ∃ j, ∀ x ∈ (f γ).2 j, ρ x = ρ γ := by
  have hd' : ∀ γ, ∃ i, γ < α → (f γ).2 i ∩ range s ⊆ {γ} := fun γ ↦ by
    by_cases h : γ < α
    · exact (hd γ h).imp fun i hi _ ↦ hi
    · exact ⟨⊥, fun h' ↦ (h h').elim⟩
  choose c hc using hd'
  obtain ⟨h, hh⟩ := hb fun ξ ↦ (f (s ξ)).1
  choose m hm using hh
  obtain ⟨M, hM⟩ : ∃ M, ¬ {ξ | m ξ = M}.Countable := by
    by_contra! h1
    exact not_countable_univ ((countable_iUnion h1).mono fun ξ _ ↦ mem_iUnion.2 ⟨m ξ, rfl⟩)
  obtain ⟨e, he⟩ := exists_enum ⟨s ⊥, hsα ⊥⟩
  have heα : ∀ r, e r ∈ Iio α := fun r ↦ he ▸ mem_range_self r
  let ρ : OmegaTwo → OmegaOne := fun γ ↦ sInf {r | γ ∈ (f (e r)).2 ⊥}
  have hρne : ∀ γ < α, {r | γ ∈ (f (e r)).2 ⊥}.Nonempty := fun γ hγ ↦ by
    obtain ⟨r, hr⟩ : γ ∈ range e := he ▸ hγ
    refine ⟨r, ?_⟩
    have h1 := (H (e r) (heα r)).mem ⊥
    exact (congrArg (· ∈ (f (e r)).2 ⊥) hr).mp h1
  have hρ : ∀ γ < α, γ ∈ (f (e (ρ γ))).2 ⊥ := fun γ hγ ↦ csInf_mem (hρne γ hγ)
  have hloc : ∀ γ < α, ∃ j, ∀ x ∈ (f γ).2 j, ρ x = ρ γ := fun γ hγ ↦ by
    obtain ⟨j₁, hj₁⟩ := exists_subset H (heα (ρ γ)) (hρ γ hγ)
    have h1 : ∀ r, ∃ j, r < ρ γ → Disjoint ((f γ).2 j) ((f (e r)).2 ⊥) := fun r ↦ by
      by_cases hr : r < ρ γ
      · obtain ⟨j, hj⟩ := exists_disjoint_of_notMem H (IsLowerSet.Iio α) (heα r) hγ
          (i := ⊥) fun h2 ↦ hr.not_ge (csInf_le (OrderBot.bddBelow _) h2)
        exact ⟨j, fun _ ↦ hj⟩
      · exact ⟨⊥, fun h ↦ (hr h).elim⟩
    choose j hj using h1
    obtain ⟨j₂, hj₂⟩ := OmegaOne.bddAbove_of_countable
      ((OmegaOne.countable_Iio (ρ γ)).image j)
    refine ⟨max j₁ j₂, fun x hx ↦ ?_⟩
    have h2 : x ∈ (f (e (ρ γ))).2 ⊥ := hj₁ ((H γ hγ).anti (le_max_left _ _) hx)
    refine le_antisymm (csInf_le (OrderBot.bddBelow _) h2) (le_csInf ⟨_, h2⟩ fun r hr ↦ ?_)
    by_contra hlt
    exact disjoint_left.1 (hj r (not_le.1 hlt)) ((H γ hγ).anti
      ((hj₂ (mem_image_of_mem j (not_le.1 hlt))).trans (le_max_right _ _)) hx) hr
  have hfib : ∀ r, {ξ | ρ (s ξ) = r}.Countable := fun r ↦ by
    obtain ⟨C, hC, h1, h2⟩ := exists_cover H (heα r) ⊥ c
    refine (hC.preimage hs).mono fun ξ hξ ↦ ?_
    have h3 : s ξ ∈ (f (e r)).2 ⊥ := by
      have h4 := hρ (s ξ) (hsα ξ)
      rwa [show ρ (s ξ) = r from hξ] at h4
    obtain ⟨γ, hγ, h4⟩ := mem_iUnion₂.1 (h2 h3)
    have h5 : s ξ = γ := hc γ (((H _ (heα r)).sub ⊥ (h1 hγ)).trans_lt (heα r))
      ⟨h4, mem_range_self ξ⟩
    exact mem_preimage.2 (h5 ▸ hγ)
  choose! k hk using hloc
  have hJ : ∀ r, ∃ ξ, r ∈ (fun ξ ↦ ρ (s ξ)) '' {ξ | m ξ = M} → m ξ = M ∧ ρ (s ξ) = r :=
    fun r ↦ by
      by_cases hr : r ∈ (fun ξ ↦ ρ (s ξ)) '' {ξ | m ξ = M}
      · obtain ⟨ξ, h1, h2⟩ := hr
        exact ⟨ξ, fun _ ↦ ⟨h1, h2⟩⟩
      · exact ⟨⊥, fun h ↦ (hr h).elim⟩
  choose b hb' using hJ
  refine ⟨fun n ↦ h n + M, (fun ξ ↦ ρ (s ξ)) '' {ξ | m ξ = M}, fun r ↦ s (b r),
    fun r ↦ k (s (b r)), ρ, fun hJc ↦ hM ?_, fun r hr ↦ ⟨mem_range_self _, fun n ↦ ?_,
    fun x hx ↦ ?_⟩, fun γ hγ ↦ ⟨k γ, hk γ hγ⟩⟩
  · exact (hJc.biUnion fun r _ ↦ hfib r).mono fun ξ hξ ↦
      mem_biUnion (mem_image_of_mem _ hξ) rfl
  · exact (hm (b r) n).trans_eq (by rw [(hb' r hr).1])
  · exact (hk _ (hsα _) x hx).trans (hb' r hr).2

/-- An isolated point satisfies the conditions, apart from the tasks. -/
theorem good_isolated {α : OmegaTwo} (H : ∀ β ∈ Iio α, Good E f β (f β)) (t : ℕ → ℕ)
    (h1 : ∀ g, E α = .inl g → t = g)
    (h2 : ∀ s, E α = .inr s → Function.Injective s → (∀ ξ, s ξ < α) →
      ∃ γ < α, ∀ i, (((f γ).2 i ∩ range s) \ {γ}).Nonempty) :
    Good E f α (t, fun _ ↦ {α}) where
  anti _ _ _ := Subset.rfl
  mem _ := rfl
  sub _ := singleton_subset_iff.2 (mem_Iic.2 le_rfl)
  op _ _ hβ hα := (hα.ne hβ).elim
  le _ _ hβ hα := (hα.ne hβ).elim
  lin _ _ _ := ⟨∅, countable_empty, empty_subset _, subset_union_left⟩
  sep β hβ := ⟨⊥, ⊥, disjoint_singleton_right.2 fun h ↦ (((H β hβ).sub ⊥ h).trans_lt hβ).false⟩
  tar := h1
  acc s h3 h4 h5 := .inl (h2 s h3 h4 h5)

/-- The recursion step. -/
theorem exists_good {α : OmegaTwo} (H : ∀ β ∈ Iio α, Good E f β (f β))
    (hb : ∀ F : OmegaOne → ℕ → ℕ, ∃ h : ℕ → ℕ, ∀ ξ, ∃ m, ∀ n, F ξ n ≤ h n + m) :
    ∃ d, Good E f α d := by
  rcases hE : E α with g | s
  · refine ⟨_, good_isolated H g (fun g' h ↦ ?_) fun s h ↦ ?_⟩
    · exact Sum.inl_injective (hE.symm.trans h)
    · exact (Sum.inl_ne_inr (hE.symm.trans h)).elim
  by_cases hs : Function.Injective s ∧ (∀ ξ, s ξ < α) ∧
      ∀ γ < α, ∃ i, (f γ).2 i ∩ range s ⊆ {γ}
  swap
  · refine ⟨_, good_isolated H 0 (fun g' h ↦ ?_) fun s' h h1 h2 ↦ ?_⟩
    · exact (Sum.inl_ne_inr (h.symm.trans hE)).elim
    · obtain rfl := Sum.inr_injective (hE.symm.trans h)
      by_contra! h3
      exact hs ⟨h1, h2, fun γ hγ ↦ (h3 γ hγ).imp fun i hi ↦ sdiff_eq_empty.1 hi⟩
  obtain ⟨h1, h2, h3⟩ := hs
  obtain ⟨t, J, b, k, ρ, hJ, hbk, hρ⟩ := exists_ladder H hb h1 h2 h3
  have hbα : ∀ r ∈ J, b r ∈ Iio α := fun r hr ↦ by
    obtain ⟨ξ, hξ⟩ := (hbk r hr).1
    exact hξ ▸ h2 ξ
  have hKα : ∀ r ∈ J, (f (b r)).2 (k r) ⊆ Iio α := fun r hr x hx ↦
    mem_Iio.2 ((mem_Iic.1 ((H _ (hbα r hr)).sub _ hx)).trans_lt (hbα r hr))
  refine ⟨(t, fun i ↦ {α} ∪ ⋃ r ∈ J ∩ Ici i, (f (b r)).2 (k r)), ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_,
    ?_⟩
  · exact fun i j hij ↦ union_subset_union_right _
      (biUnion_subset_biUnion_left (inter_subset_inter_right J (Ici_subset_Ici.2 hij)))
  · exact fun i ↦ .inl rfl
  · exact fun i ↦ union_subset (singleton_subset_iff.2 (mem_Iic.2 le_rfl))
      (iUnion₂_subset fun r hr ↦ (hKα r hr.1).trans Iio_subset_Iic_self)
  · rintro i β (hβ | hβ) hα
    · exact (hα.ne hβ).elim
    · obtain ⟨r, hr, hβ⟩ := mem_iUnion₂.1 hβ
      obtain ⟨j, hj⟩ := exists_subset H (hbα r hr.1) hβ
      exact ⟨j, hj.trans ((subset_biUnion_of_mem (u := fun r ↦ (f (b r)).2 (k r)) hr).trans
        subset_union_right)⟩
  · rintro i β (hβ | hβ) hα
    · exact (hα.ne hβ).elim
    · obtain ⟨r, hr, hβ⟩ := mem_iUnion₂.1 hβ
      exact (le_of_mem H (hbα r hr.1) hβ).trans (hbk r hr.1).2.1
  · intro i j c
    have h4 : ∀ r, ∃ C : Set OmegaTwo, r ∈ J → C.Countable ∧ C ⊆ (f (b r)).2 (k r) ∧
        (f (b r)).2 (k r) ⊆ ⋃ γ ∈ C, (f γ).2 (c γ) := fun r ↦ by
      by_cases hr : r ∈ J
      · exact (exists_cover H (hbα r hr) (k r) c).imp fun C hC _ ↦ hC
      · exact ⟨∅, fun h ↦ (hr h).elim⟩
    choose C hC using h4
    refine ⟨⋃ r ∈ (J ∩ Ici i) ∩ Iio j, C r, ?_, ?_, ?_⟩
    · exact ((OmegaOne.countable_Iio j).mono inter_subset_right).biUnion
        fun r hr ↦ (hC r hr.1.1).1
    · refine iUnion₂_subset fun r hr x hx ↦ ?_
      have h5 := (hC r hr.1.1).2.1 hx
      exact ⟨.inr (mem_biUnion hr.1 h5), hKα r hr.1.1 h5⟩
    · rintro x (hx | hx)
      · exact .inl (.inl hx)
      · obtain ⟨r, hr, hx⟩ := mem_iUnion₂.1 hx
        rcases lt_or_ge r j with hrj | hrj
        · obtain ⟨γ, hγ, hx⟩ := mem_iUnion₂.1 ((hC r hr.1).2.2 hx)
          exact .inr (mem_biUnion (mem_biUnion ⟨hr, hrj⟩ hγ) hx)
        · exact .inl (.inr (mem_biUnion ⟨hr.1, hrj⟩ hx))
  · intro β hβ
    obtain ⟨j, hj⟩ := hρ β hβ
    refine ⟨j, Order.succ (ρ β), disjoint_left.2 ?_⟩
    rintro x hx (hxα | hx')
    · exact (((H β hβ).sub j hx).trans_lt hβ).ne hxα
    · obtain ⟨r, hr, hx'⟩ := mem_iUnion₂.1 hx'
      have h5 := ((hbk r hr.1).2.2 x hx').symm.trans (hj x hx)
      exact (Order.lt_succ (ρ β)).not_ge (h5 ▸ hr.2)
  · exact fun g h ↦ (Sum.inl_ne_inr (h.symm.trans hE)).elim
  · intro s' h _ _
    obtain rfl := Sum.inr_injective (hE.symm.trans h)
    refine .inr fun i ↦ ?_
    obtain ⟨r, hr, hri⟩ : ∃ r ∈ J, i ≤ r := by
      by_contra! h4
      exact hJ ((OmegaOne.countable_Iio i).mono fun r hr ↦ mem_Iio.2 (h4 r hr))
    exact ⟨b r, .inr (mem_biUnion ⟨hr, hri⟩ ((H _ (hbα r hr)).mem _)), (hbk r hr).1⟩

/-- The recursive construction. -/
theorem exists_system (E : OmegaTwo → (ℕ → ℕ) ⊕ (OmegaOne → OmegaTwo))
    (hb : ∀ F : OmegaOne → ℕ → ℕ, ∃ h : ℕ → ℕ, ∀ ξ, ∃ m, ∀ n, F ξ n ≤ h n + m) :
    ∃ f : OmegaTwo → Datum, ∀ α, Good E f α (f α) :=
  exists_rec (Good E) (fun _ _ _ _ h H ↦ H.congr h) fun _ _ H ↦ exists_good H hb

end TopologyByExample.OpenProblems.Resolved.LadderSystem

end
