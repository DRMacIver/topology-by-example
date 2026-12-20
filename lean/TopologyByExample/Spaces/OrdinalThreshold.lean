/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames

/-!
# An ordinal space separating cover selections from strategies

The countable ordinals are isolated. At each added point indexed by a natural number,
a neighbourhood must contain certain isolated points determined by the finite initial
segments of finite-to-one codes for ordinals. All countable sets are closed. The space is
ω-Rothberger and the second player has no winning Menger strategy.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample

/-- Countable ordinals with countably many extra points indexed by thresholds. -/
inductive OrdinalThreshold
  /-- Isolated points indexed by countable ordinals. -/
  | isolated (β : OmegaOne)
  /-- Extra points indexed by the possible thresholds. -/
  | level (n : ℕ)

namespace OrdinalThreshold

open CoverGames OmegaOne

instance : Nontrivial OrdinalThreshold := ⟨_, _, show level 0 ≠ isolated ⊥ by nofun⟩

/-- At level `n` one may exclude the isolated points whose codes at most `n`
refer only to ordinals below a fixed bound. -/
instance : TopologicalSpace OrdinalThreshold where
  IsOpen U := ∀ n, level n ∈ U → ∃ α : OmegaOne,
    ∀ β γ, α ≤ γ → γ < β → coherentSeq β γ ≤ n → isolated β ∈ U
  isOpen_univ _ _ := ⟨⊥, fun _ _ _ _ _ ↦ mem_univ _⟩
  isOpen_inter _ _ hu hv n h := by
    obtain ⟨a, ha⟩ := hu n h.1
    obtain ⟨b, hb⟩ := hv n h.2
    exact ⟨max a b, fun β γ hγ hβ hn ↦ ⟨ha β γ (max_le_iff.mp hγ).1 hβ hn,
      hb β γ (max_le_iff.mp hγ).2 hβ hn⟩⟩
  isOpen_sUnion _ hu n h := by
    obtain ⟨u, hmem, hn⟩ := mem_sUnion.mp h
    obtain ⟨a, ha⟩ := hu u hmem n hn
    exact ⟨a, fun β γ hγ hβ hn ↦ mem_sUnion.mpr ⟨u, hmem, ha β γ hγ hβ hn⟩⟩

/-- Countably many isolated points may be excluded by increasing the bound. -/
theorem closed : CountableSetsClosed OrdinalThreshold := by
  constructor
  intro s hs
  have hinj : Function.Injective isolated := fun _ _ h ↦ isolated.inj h
  obtain ⟨a, ha⟩ := bddAbove_of_countable (hs.preimage hinj)
  exact isOpen_compl_iff.mp fun _ _ ↦
    ⟨a, fun _ _ hγ hβ _ hs' ↦ (hγ.trans_lt hβ).not_ge (ha hs')⟩

private theorem block (D : Finset OrdinalThreshold) (U : ℕ → Set (Set OrdinalThreshold))
    (hu : ∀ j, Legal .omega (U j)) :
    ∃ (f : ℕ → Set OrdinalThreshold) (g : ℕ → OrdinalThreshold),
      (∀ j, f j ∈ U j ∧ ↑D ⊆ f j) ∧
      ∀ s : Finset OrdinalThreshold, ∃ j, ∀ x ∈ s, x ∈ f j ∨ x ∈ range g := by
  classical
  choose f hf hd using fun j ↦ (hu j).2.2.2 _ (D.finite_toSet.insert (level j))
  have hopen (j : ℕ) : IsOpen (f j) := (hu j).2.1 _ (hf j)
  choose a ha using fun j ↦ hopen j j (hd j (mem_insert _ _))
  obtain ⟨b, hb⟩ := bddAbove_of_countable (countable_range a)
  let E := range level ∪ isolated '' Iic b
  have he : E.Countable := (countable_range level).union ((countable_Iic b).image _)
  obtain ⟨g, hg⟩ := he.exists_eq_range ⟨_, Or.inl (mem_range_self 0)⟩
  let tag : OrdinalThreshold → ℕ
    | isolated β => coherentSeq β b
    | level _ => 0
  refine ⟨f, g, fun j ↦ ⟨hf j, fun _ h ↦ hd j (Or.inr h)⟩, fun s ↦ ⟨s.sup tag, ?_⟩⟩
  intro x hx
  rw [← hg]
  cases x with
  | level n => exact Or.inr (Or.inl (mem_range_self _))
  | isolated β =>
    rcases le_or_gt β b with h | h
    · exact Or.inr (Or.inr ⟨β, h, rfl⟩)
    exact Or.inl (ha _ β b (hb (mem_range_self _)) h (Finset.le_sup (f := tag) hx))

private def requested [DecidableEq OrdinalThreshold]
    (g : List ℕ → Finset OrdinalThreshold → ℕ → OrdinalThreshold) :
    List ℕ → Finset OrdinalThreshold
  | [] => ∅
  | i :: a => insert (g a (requested g a) i) (requested g a)

private theorem select (U : ℕ → Set (Set OrdinalThreshold))
    (hu : ∀ j, Legal .omega (U j)) :
    ∃ F : ℕ → Set OrdinalThreshold, (∀ j, F j ∈ U j) ∧
      ∀ s : Finset OrdinalThreshold, ∃ j, ↑s ⊆ F j := by
  classical
  let e := Denumerable.eqv (List ℕ × ℕ)
  choose f g hf hc using fun (a : List ℕ) (D : Finset OrdinalThreshold) ↦
    block D (fun j ↦ U (e (a, j))) (fun j ↦ hu _)
  let F (j : ℕ) := f (e.symm j).1 (requested g (e.symm j).1) (e.symm j).2
  have hit (s : Finset OrdinalThreshold) (a : List ℕ) :
      ∃ j, ↑s ∪ (requested g a : Set OrdinalThreshold) ⊆ F j := by
    induction s using Finset.strongInductionOn generalizing a with
    | _ s ih =>
      obtain ⟨j, hj⟩ := hc a (requested g a) s
      by_cases h : ↑s ⊆ f a (requested g a) j
      · refine ⟨e (a, j), ?_⟩
        simp only [F, Equiv.symm_apply_apply]
        exact union_subset h (hf a _ j).2
      obtain ⟨x, hx, ho⟩ := not_subset.mp h
      obtain ⟨i, hi⟩ := (hj x hx).resolve_left ho
      obtain ⟨l, hl⟩ := ih _ (Finset.erase_ssubset hx) (i :: a)
      rw [requested, hi, Finset.coe_insert] at hl
      refine ⟨l, fun y hy ↦ hl ?_⟩
      rcases hy with hy | hy
      · by_cases he : y = x
        · exact Or.inr (Or.inl he)
        · exact Or.inl (Finset.mem_erase.mpr ⟨he, hy⟩)
      · exact Or.inr (Or.inr hy)
  refine ⟨F, fun j ↦ ?_, fun s ↦ ?_⟩
  · simpa only [F, Prod.mk.eta, Equiv.apply_symm_apply] using
      (hf (e.symm j).1 (requested g (e.symm j).1) (e.symm j).2).1
  obtain ⟨j, hj⟩ := hit s []
  exact ⟨j, subset_union_left.trans hj⟩

/-- A single selection per ω-cover can cover all finite subsets. -/
theorem omega : Wins .omega .one .sequence OrdinalThreshold := by
  classical
  choose! F hf hc using select
  refine ⟨fun U j ↦ {F U j}, fun U V _ he ↦ ?_, fun U hu ↦ ?_⟩
  · rw [show U = V from funext fun i ↦ he i trivial]
  refine ⟨fun j ↦ ⟨singleton_subset_iff.mpr (hf U hu j), _, rfl⟩, fun s hs ↦ ?_⟩
  change s.Finite at hs
  obtain ⟨j, hj⟩ := hc U hu hs.toFinset
  exact ⟨_, mem_iUnion.mpr ⟨j, rfl⟩, by simpa only [Finite.coe_toFinset] using hj⟩

private def basic (α : OmegaOne) (j : ℕ) : Set OrdinalThreshold :=
  {x | match x with
    | level n => n ≤ j
    | isolated β => β ≤ α ∨ ∃ γ, α ≤ γ ∧ γ < β ∧ coherentSeq β γ ≤ j}

private def family (α : OmegaOne) := range (basic α)

private theorem legal (α : OmegaOne) : Legal .point (family α) := by
  refine ⟨range_nonempty _, ?_, fun h ↦ (h rfl).elim, ?_⟩
  · rintro _ ⟨j, rfl⟩ n hn
    exact ⟨α, fun β γ hγ hβ h ↦ Or.inr ⟨γ, hγ, hβ, h.trans hn⟩⟩
  rintro _ ⟨x, rfl⟩
  cases x with
  | level n => exact ⟨_, ⟨n, rfl⟩, singleton_subset_iff.mpr (show n ≤ n from le_rfl)⟩
  | isolated β =>
    refine ⟨_, ⟨coherentSeq β α, rfl⟩, singleton_subset_iff.mpr ?_⟩
    exact (le_or_gt β α).imp_right fun h ↦ ⟨α, le_rfl, h, le_rfl⟩

private theorem unbounded_fiber (f : OmegaOne → ℕ) :
    ∃ m, ∀ a, ∃ b, a < b ∧ f b = m := by
  by_contra! h
  choose d hd using h
  obtain ⟨x, -, hx⟩ := exists_gt_and_forall_gt ⊥ d
  exact hd _ _ (hx (f x)) rfl

private theorem bound_moves (q : (n : ℕ) → (Fin n → OmegaOne) → OmegaOne → OmegaOne)
    (a : OmegaOne) : ∃ b, a < b ∧ ∀ n (p : Fin n → OmegaOne),
      (∀ i, p i ≤ a) → q n p a < b := by
  have : Countable (Iic a) := (countable_Iic a).to_subtype
  let d (n : ℕ) (p : Fin n → Iic a) := q n (fun i ↦ (p i).val) a
  have hc : (⋃ n, range (d n)).Countable := countable_iUnion fun n ↦ countable_range _
  obtain ⟨x, hx⟩ := bddAbove_of_countable (hc.insert a)
  obtain ⟨b, hb⟩ := exists_gt x
  refine ⟨b, (hx (mem_insert _ _)).trans_lt hb, fun n p hp ↦ ?_⟩
  exact (hx (mem_insert_of_mem _ (mem_iUnion.mpr
    ⟨n, ⟨fun i ↦ ⟨p i, hp i⟩, rfl⟩⟩))).trans_lt hb

private theorem escape (f : (n : ℕ) → (Fin n → OmegaOne) → OmegaOne → ℕ) :
    ∃ (β : OmegaOne) (x : ℕ → OmegaOne), ∀ n,
      isolated β ∉ basic (x n) (f n (fun i ↦ x i) (x n)) := by
  choose m hm using fun n p ↦ unbounded_fiber (f n p)
  choose q hq hval using hm
  choose d hd hbound using bound_moves q
  let a : ℕ → OmegaOne := Nat.rec ⊥ (fun _ x ↦ d x)
  have ha : StrictMono a := strictMono_nat_of_lt_succ fun n ↦ hd (a n)
  have hbdd := bddAbove_of_countable (countable_range a)
  let β := ⨆ k, a k
  have hlt (n : ℕ) : a n < β := (ha (Nat.lt_succ_self n)).trans_le (le_ciSup hbdd (n + 1))
  have hstep (n : ℕ) (p : Fin n → Iio β) :
      ∃ x : Iio β, isolated β ∉ basic x.val (f n (fun i ↦ (p i).val) x.val) := by
    let r (i : Fin n) := (p i).val
    have hc := (finite_coherentSeq_le β (m n r)).union (finite_range r)
    obtain ⟨c, hcβ, hle⟩ := exists_lt_forall_le_of_finite
      (bot_le.trans_lt (hlt 0)) hc (by
        rintro y (hy | ⟨i, rfl⟩)
        · exact hy.1
        exact (p i).property)
    obtain ⟨k, hk⟩ := exists_lt_of_lt_ciSup hcβ
    have hqβ : q n r (a k) < β :=
      (hbound (a k) n r fun i ↦ (hle _ (Or.inr (mem_range_self i))).trans hk.le).trans
        (hlt (k + 1))
    refine ⟨⟨_, hqβ⟩, ?_⟩
    change isolated β ∉ basic (q n r (a k)) (f n r (q n r (a k)))
    rw [hval]
    rintro (h | ⟨γ, hγ, hβ, hp⟩)
    · exact hqβ.not_ge h
    exact (hk.trans (hq n r (a k))).not_ge (hγ.trans (hle _ (Or.inl ⟨hβ, hp⟩)))
  let pick (n : ℕ) (g : (i : ℕ) → i < n → Iio β) :=
    (hstep n fun i ↦ g i.val i.isLt).choose
  let x (n : ℕ) : Iio β := Nat.strongRecOn n pick
  refine ⟨β, fun n ↦ (x n).val, fun n ↦ ?_⟩
  have he : x n = pick n (fun i _ ↦ x i) := Nat.strongRecOn_eq pick n
  dsimp only
  rw [he]
  exact (hstep n (fun i ↦ x i)).choose_spec

private theorem selection_bound {α : OmegaOne} {V : Set (Set OrdinalThreshold)}
    (hsub : V ⊆ family α) (hfin : V.Finite) :
    ∃ m, ∀ u ∈ V, u ⊆ basic α m := by
  classical
  have h (u : Set OrdinalThreshold) (hu : u ∈ V) : ∃ j, basic α j = u := hsub hu
  choose! j hj using h
  obtain ⟨m, hm⟩ := (hfin.image j).bddAbove
  refine ⟨m, fun u hu ↦ ?_⟩
  have hle : j u ≤ m := hm (mem_image_of_mem _ hu)
  rw [← hj u hu]
  intro y hy
  cases y with
  | level n => exact le_trans hy hle
  | isolated β =>
    rcases hy with h | ⟨γ, hγ, hβ, h⟩
    · exact Or.inl h
    exact Or.inr ⟨γ, hγ, hβ, h.trans hle⟩

/-- No strategy for the second player wins the Menger game. -/
theorem not_strategic : ¬Wins .point .fin .history OrdinalThreshold := by
  classical
  rintro ⟨F, agree, wins⟩
  let play (n : ℕ) (p : Fin n → OmegaOne) (a : OmegaOne) (i : ℕ) :=
    family (if h : i < n then p ⟨i, h⟩ else a)
  have hb (n : ℕ) (p : Fin n → OmegaOne) (a : OmegaOne) :
      ∃ m, ∀ u ∈ F (play n p a) n, u ⊆ basic a m := by
    obtain ⟨hs, hf⟩ := (wins (play n p a) (fun _ ↦ legal _)).1 n
    rw [show play n p a n = family a from congrArg family (dite_eq_right (lt_irrefl n))] at hs
    exact selection_bound hs hf
  choose f hf using hb
  obtain ⟨β, x, hx⟩ := escape f
  obtain ⟨u, hu, hs⟩ := (wins (fun i ↦ family (x i)) (fun _ ↦ legal _)).2
    {isolated β} ⟨_, rfl⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hu
  let p (i : Fin n) := x i
  have he : F (fun i ↦ family (x i)) n = F (play n p (x n)) n := by
    apply agree
    intro i hi
    rcases (show i ≤ n from hi).eq_or_lt with rfl | h
    · simp only [play, lt_self_iff_false, dite_false]
    simp only [play, dite_eq_left h, p]
  rw [he] at hn
  exact hx n (hf n p (x n) _ hn (hs (mem_singleton _)))

end OrdinalThreshold

end TopologyByExample
