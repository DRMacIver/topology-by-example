/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.CH
public import TopologyByExample.Axioms.Independence.MartinAxiomAleph1
public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory

/-!
# The finite-clique restriction of Martin’s axiom

These results concern the finite-clique restriction of Martin’s axiom that was previously
associated with TBE-OP-3393. It asks for a filter meeting at most `ℵ₁` dense sets in the ccc
poset of finite monochromatic cliques of a symmetric two-coloring.

* **Positive under `MA(ℵ₁)` (`of_maAlephOne`):** every finite-clique poset `P` ordered by inclusion
  is a nonempty ccc preorder (containing `∅`), so Martin's axiom at `ℵ₁` directly yields a filter
  meeting any family of at most `ℵ₁` dense sets.
* **Negative under `CH` (`not_of_ch`):** Cohen forcing `Add(ω, 1)` is realised as the clique poset
  of the compatibility graph `c (n₁, b₁) (n₂, b₂) := decide (n₁ ≠ n₂ ∨ b₁ = b₂)` on `ℕ × Bool`.
  This poset is countable (hence ccc), and under `CH` the family of dense sets fixing each domain
  coordinate `n : ℕ` together with the dense sets disagreeing with each total function
  `f : ℕ → Bool` has size at most `𝔠 = ℵ₁`, yet admits no generic filter.
* Both `MA(ℵ₁)` and `CH` are certified consistent with ZFC as first-order sentences faithful at the
  ambient universe `ZFSet.{0}` (`split`).

Todorčević’s question concerns reflection of the existence of an uncountable homogeneous set
from a forcing extension. The independent split below is for the finite-clique principle.

## Main results

* `of_maAlephOne`: `MartinsAxiomKappa (Cardinal.aleph 1) → FiniteCliqueForcingAxiom`.
* `not_of_ch`: `Cardinal.continuum.{0} = Cardinal.aleph 1 → ¬ FiniteCliqueForcingAxiom`.
* `split`: `SplitByConsistentHypotheses FiniteCliqueForcingAxiom`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3393

open Cardinal Set TopologyByExample.Forcing TopologyByExample.SetTheory
open TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory

/-- Martin’s axiom for at most `ℵ₁` dense sets in ccc posets of finite monochromatic cliques. -/
def FiniteCliqueForcingAxiom : Prop :=
  ∀ (X : Type) (c : X → X → Bool), (∀ x y, c x y = c y x) →
    let P := {F : Finset X // ∀ x ∈ F, ∀ y ∈ F, x ≠ y → c x y = true}
    let le (p q : P) : Prop := q.val ⊆ p.val
    (∀ A : Set P, (∀ p ∈ A, ∀ q ∈ A, p ≠ q → ¬ ∃ r : P, le r p ∧ le r q) → A.Countable) →
    ∀ 𝒟 : Set (Set P), #𝒟 ≤ ℵ₁ →
      (∀ D ∈ 𝒟, ∀ p : P, ∃ d ∈ D, le d p) →
      ∃ G : Set P, G.Nonempty ∧
        (∀ p ∈ G, ∀ q ∈ G, ∃ r ∈ G, le r p ∧ le r q) ∧
        (∀ p ∈ G, ∀ q : P, le p q → q ∈ G) ∧
        ∀ D ∈ 𝒟, (G ∩ D).Nonempty

/-- Under `MA(ℵ₁)`, the finite-clique forcing axiom holds: each ccc finite-clique poset is a
nonempty ccc preorder under inclusion, so `MA(ℵ₁)` directly supplies a generic filter. -/
theorem of_maAlephOne (hMA : MartinsAxiomKappa (Cardinal.aleph 1)) :
    FiniteCliqueForcingAxiom := by
  intro X c _hc P le hccc 𝒟 h𝒟card h𝒟dense
  let : Preorder P :=
    { le := fun p q => p.val ⊆ q.val
      le_refl := fun _ => subset_rfl
      le_trans := fun _ _ _ h1 h2 => h1.trans h2 }
  have : Nonempty P := ⟨⟨∅, fun _ h => (Finset.notMem_empty _ h).elim⟩⟩
  have hCCC : CCC P := fun A hA =>
    hccc A fun p hp q hq hpq ⟨r, hrp, hrq⟩ => hA p hp q hq hpq ⟨r, hrp, hrq⟩
  have hCof : ∀ D ∈ 𝒟, IsCofinal D := fun D hD p => by
    obtain ⟨d, hdD, hdp⟩ := h𝒟dense D hD p
    exact ⟨d, hdD, hdp⟩
  obtain ⟨G, ⟨hGne, hGdir, hGlow⟩, hGmeet⟩ :=
    (martinsAxiomKappa_iff_cofinal (Cardinal.aleph 1)).mp hMA P hCCC 𝒟 hCof h𝒟card
  exact ⟨G, hGne,
    fun p hp q hq => by
      obtain ⟨r, hrG, hpr, hqr⟩ := hGdir p hp q hq
      exact ⟨r, hrG, hpr, hqr⟩,
    fun p hp q hpq => hGlow hpq hp,
    hGmeet⟩

/-- Under `CH`, the finite-clique forcing axiom fails: the compatibility graph on `ℕ × Bool`
realises Cohen forcing `Add(ω, 1)` as a countable (hence ccc) clique poset whose `𝔠 = ℵ₁` dense
sets forcing domain totality and disagreement with every `f : ℕ → Bool` admit no filter. -/
theorem not_of_ch (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ FiniteCliqueForcingAxiom := by
  classical
  intro hRFA
  let c : (ℕ × Bool) → (ℕ × Bool) → Bool := fun a b => decide (a.1 ≠ b.1 ∨ a.2 = b.2)
  have hc : ∀ a b, c a b = c b a := fun a b => by
    simp only [c, ne_comm, eq_comm]
  let P := {F : Finset (ℕ × Bool) // ∀ x ∈ F, ∀ y ∈ F, x ≠ y → c x y = true}
  let le (p q : P) : Prop := q.val ⊆ p.val
  have hccc : ∀ A : Set P, (∀ p ∈ A, ∀ q ∈ A, p ≠ q → ¬ ∃ r : P, le r p ∧ le r q) →
      A.Countable := fun A _ => Set.to_countable A
  let domDense (n : ℕ) : Set P := {p | ∃ b : Bool, (n, b) ∈ p.val}
  let avoidDense (f : ℕ → Bool) : Set P := {p | ∃ n : ℕ, ∃ b : Bool, (n, b) ∈ p.val ∧ b ≠ f n}
  let 𝒟 : Set (Set P) := Set.range domDense ∪ Set.range avoidDense
  have h𝒟card : #𝒟 ≤ Cardinal.aleph 1 := by
    have h1 : #(Set.range domDense) ≤ Cardinal.aleph0 :=
      (Cardinal.mk_range_le (f := domDense)).trans (by simp)
    have h2 : #(Set.range avoidDense) ≤ Cardinal.continuum.{0} := by
      refine (Cardinal.mk_range_le (f := avoidDense)).trans ?_
      simp [Cardinal.two_power_aleph0]
    refine (Cardinal.mk_union_le _ _).trans ?_
    rw [hCH] at h2
    calc #(Set.range domDense) + #(Set.range avoidDense)
        ≤ Cardinal.aleph0 + Cardinal.aleph 1 := add_le_add h1 h2
      _ = Cardinal.aleph 1 := Cardinal.add_eq_right (Cardinal.aleph0_le_aleph 1)
            (Cardinal.aleph0_le_aleph 1)
  have h𝒟dense : ∀ D ∈ 𝒟, ∀ p : P, ∃ d ∈ D, le d p := by
    intro D hD p
    rcases hD with ⟨n, rfl⟩ | ⟨f, rfl⟩
    · by_cases hmem : ∃ b : Bool, (n, b) ∈ p.val
      · exact ⟨p, hmem, Subset.rfl⟩
      · refine ⟨⟨insert (n, false) p.val, ?_⟩, ⟨false, Finset.mem_insert_self _ _⟩,
          Finset.subset_insert _ _⟩
        intro x hx y hy hxy
        rcases Finset.mem_insert.mp hx with rfl | hxp <;>
          rcases Finset.mem_insert.mp hy with rfl | hyp
        · exact (hxy rfl).elim
        · simp only [c, decide_eq_true_eq]
          left
          intro heq
          exact hmem ⟨y.2, by simpa [heq] using hyp⟩
        · simp only [c, decide_eq_true_eq]
          left
          intro heq
          exact hmem ⟨x.2, by simpa [heq.symm] using hxp⟩
        · exact p.property x hxp y hyp hxy
    · obtain ⟨n, hn⟩ : ∃ n : ℕ, ∀ b : Bool, (n, b) ∉ p.val := by
        obtain ⟨n, hn⟩ := Infinite.exists_notMem_finset (p.val.image Prod.fst)
        exact ⟨n, fun b hb => hn (Finset.mem_image.mpr ⟨(n, b), hb, rfl⟩)⟩
      refine ⟨⟨insert (n, !(f n)) p.val, ?_⟩,
        ⟨n, !(f n), Finset.mem_insert_self _ _, Bool.not_ne_self _⟩,
        Finset.subset_insert _ _⟩
      intro x hx y hy hxy
      rcases Finset.mem_insert.mp hx with rfl | hxp <;>
        rcases Finset.mem_insert.mp hy with rfl | hyp
      · exact (hxy rfl).elim
      · simp only [c, decide_eq_true_eq]
        left
        intro heq
        exact hn y.2 (by simpa [heq] using hyp)
      · simp only [c, decide_eq_true_eq]
        left
        intro heq
        exact hn x.2 (by simpa [heq.symm] using hxp)
      · exact p.property x hxp y hyp hxy
  obtain ⟨G, -, hGdir, -, hGmeet⟩ := hRFA (ℕ × Bool) c hc hccc 𝒟 h𝒟card h𝒟dense
  have hdom : ∀ n : ℕ, ∃ p ∈ G, ∃ b : Bool, (n, b) ∈ p.val := fun n => by
    obtain ⟨p, hpG, hpD⟩ := hGmeet (domDense n) (Or.inl ⟨n, rfl⟩)
    exact ⟨p, hpG, hpD⟩
  let g : ℕ → Bool := fun n => (hdom n).choose_spec.2.choose
  have hg : ∀ n : ℕ, ∃ p ∈ G, (n, g n) ∈ p.val := fun n =>
    ⟨(hdom n).choose, (hdom n).choose_spec.1, (hdom n).choose_spec.2.choose_spec⟩
  obtain ⟨q, hqG, n, b, hnbq, hne⟩ := hGmeet (avoidDense g) (Or.inr ⟨g, rfl⟩)
  obtain ⟨p, hpG, hngp⟩ := hg n
  obtain ⟨r, -, hrp, hrq⟩ := hGdir p hpG q hqG
  have h1 : (n, g n) ∈ r.val := hrp hngp
  have h2 : (n, b) ∈ r.val := hrq hnbq
  have hnePair : (n, g n) ≠ (n, b) := fun h => hne (congrArg Prod.snd h).symm
  have hcompat := r.property (n, g n) h1 (n, b) h2 hnePair
  simp only [c, ne_eq, not_true_eq_false, false_or, decide_eq_true_eq] at hcompat
  exact hne hcompat.symm

/-- The finite-clique forcing axiom holds under `MA(ℵ₁)` and fails under `CH`.
Both hypotheses are certified consistent with ZFC. -/
def split : SplitByConsistentHypotheses FiniteCliqueForcingAxiom where
  pos := MartinsAxiomKappa (Cardinal.aleph 1)
  neg := Cardinal.continuum.{0} = Cardinal.aleph 1
  posConsistent := martinAxiomAleph1IndependentOfZFC.toConsistentWithZFC
  negConsistent := chIndependentOfZFC.toConsistentWithZFC
  of_pos := of_maAlephOne
  not_of_neg := not_of_ch

end TopologyByExample.OpenProblems.Solutions.TbeOp3393
