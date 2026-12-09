/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.WeakSelections.Basic

/-!
# Ray-local uniformity on sequentially compact spaces

Let `R` be a tournament with the separation property (`Basic.lean`) on a sequentially compact
space. We prove `rayLU`: if `R c a` with `c ≠ a`, then `a` has a neighbourhood `V` such that
every `p` with `R p c` lies strictly below all of `V` or strictly above all of `V`.

This is the case of Motooka's Lemma 3.1 (*Weak selections and countable compactness*, Topology
Proc. 53 (2019), proof read in full) in which the given neighbourhood of `a` is the open ray
above `c`. It is exactly the case used in the closedness step of the Motooka–Yamauchi
construction (`Order.lean`), whose general hypothesis, local uniformity with respect to the
selection topology, is only ever applied to such rays. We follow Motooka's argument with one
departure: Motooka uses the regularity of the selection topology (Gutev and Nogura) to choose
neighbourhoods with small closures; for a ray this is not needed, since the separation property
directly gives a neighbourhood of `a` whose closure lies above `c`
(`Sep.exists_nhds_closure`), and the later closures only need to lie in closed rays.

The argument: if no such `V` exists, choose a decreasing sequence of neighbourhoods `V n` of `a`
inside such a small neighbourhood `Q`, points `p n` with `R (p n) c`, and `y n ∈ V n` on the
other side of `p n` from the next neighbourhood `V (n + 1)` (which lies in the open ray of
`p n` containing `a`). Along a subsequence on which the side is constant, the limits `u` of
`p` and `v` of `y` satisfy both `R u v` and `R v u`, so `u = v`; but `u` lies below `c` and `v`
above it.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.WeakSelections

variable {X : Type*} [TopologicalSpace X] {R : X → X → Prop}

/-- *Ray-local uniformity* of a relation: whenever `R c a` and `c ≠ a`, the point `a` has a
neighbourhood `V` such that each `p` with `R p c` lies strictly below every point of `V` or
strictly above every point of `V`. -/
def RayLU (R : X → X → Prop) : Prop :=
  ∀ c a, R c a → c ≠ a → ∃ V ∈ 𝓝 a, ∀ p, R p c →
    (∀ v ∈ V, R p v ∧ p ≠ v) ∨ (∀ v ∈ V, R v p ∧ v ≠ p)

/-- The limit argument behind `rayLU`: there are no sequences `p` in a closed set `K` and `y` in
a set `Q` whose closure misses `K` with `R (p n) (y n)` for all `n` and `R (y n) (p m)` for
`m < n`. -/
theorem false_of_seq [SeqCompactSpace X] (hR : IsTourn R) (hS : Sep R) {K Q : Set X}
    (hK : IsClosed K) (hKQ : ∀ v ∈ closure Q, v ∉ K) {p y : ℕ → X} (hp : ∀ n, p n ∈ K)
    (hy : ∀ n, y n ∈ Q) (h1 : ∀ n, R (p n) (y n)) (h2 : ∀ m n, m < n → R (y n) (p m)) :
    False := by
  obtain ⟨u, φ, hφ, hu⟩ := SeqCompactSpace.tendsto_subseq p
  obtain ⟨v, ψ, hψ, hv⟩ := SeqCompactSpace.tendsto_subseq (y ∘ φ)
  have hu' : Tendsto (p ∘ (φ ∘ ψ)) atTop (𝓝 u) := hu.comp hψ.tendsto_atTop
  have hθ : StrictMono (φ ∘ ψ) := hφ.comp hψ
  have huK : u ∈ K := hK.mem_of_tendsto hu' (Eventually.of_forall fun n => hp _)
  have hvQ : v ∈ closure Q := mem_closure_of_tendsto hv (Eventually.of_forall fun n => hy _)
  have huv : R u v :=
    (hS.isClosed_graph hR).mem_of_tendsto (hu'.prodMk_nhds hv)
      (Eventually.of_forall fun n => h1 _)
  have hvp : ∀ m, R v (p ((φ ∘ ψ) m)) := fun m =>
    (hS.isClosed_le hR _).mem_of_tendsto hv
      ((eventually_gt_atTop m).mono fun n hn => h2 _ _ (hθ hn))
  have hvu : R v u := (hS.isClosed_ge hR v).mem_of_tendsto hu' (Eventually.of_forall hvp)
  have := hR.antisymm u v huv hvu
  subst this
  exact hKQ u hvQ huK

/-- **Ray-local uniformity** (Motooka's Lemma 3.1 for rays). On a sequentially compact space, a
tournament with the separation property is ray-locally uniform. -/
theorem rayLU [SeqCompactSpace X] (hR : IsTourn R) (hS : Sep R) : RayLU R := by
  classical
  intro c a hca hne
  obtain ⟨Q, hQ, hQc⟩ := hS.exists_nhds_closure hR hca hne
  have hKQ : ∀ v ∈ closure Q, v ∉ {w | R w c} := fun v hv hvc =>
    (hQc v hv).2 (hR.antisymm _ _ (hQc v hv).1 hvc)
  by_contra hcon
  have key0 : ∀ V, V ∈ 𝓝 a → V ⊆ Q → ∃ p y₁ y₂, R p c ∧ y₁ ∈ V ∧ (R y₁ p ∧ y₁ ≠ p) ∧
      y₂ ∈ V ∧ (R p y₂ ∧ p ≠ y₂) := by
    intro V hV hVQ
    by_contra hk
    refine hcon ⟨V, hV, fun p hp => ?_⟩
    have hpV : p ∉ V := fun hpV => hKQ p (subset_closure (hVQ hpV)) hp
    by_contra hno
    rw [not_or, not_forall, not_forall] at hno
    obtain ⟨⟨v₂, hv₂⟩, ⟨v₁, hv₁⟩⟩ := hno
    rw [Classical.not_imp] at hv₁ hv₂
    have hp₂ : v₂ ≠ p := fun h => hpV (h ▸ hv₂.1)
    have hp₁ : p ≠ v₁ := fun h => hpV (h.symm ▸ hv₁.1)
    refine hk ⟨p, v₂, v₁, hp, hv₂.1, ⟨?_, hp₂⟩, hv₁.1, ⟨?_, hp₁⟩⟩
    · by_contra h
      exact hv₂.2 ⟨(hR.total v₂ p).resolve_left h, hp₂.symm⟩
    · by_contra h
      exact hv₁.2 ⟨(hR.total p v₁).resolve_left h, hp₁.symm⟩
  have key : ∀ V : Set X, ∃ p y₁ y₂ : X, V ∈ 𝓝 a → V ⊆ Q → R p c ∧ y₁ ∈ V ∧
      (R y₁ p ∧ y₁ ≠ p) ∧ y₂ ∈ V ∧ (R p y₂ ∧ p ≠ y₂) := by
    intro V
    by_cases hV : V ∈ 𝓝 a ∧ V ⊆ Q
    · obtain ⟨p, y₁, y₂, h⟩ := key0 V hV.1 hV.2
      exact ⟨p, y₁, y₂, fun _ _ => h⟩
    · exact ⟨a, a, a, fun h1 h2 => absurd ⟨h1, h2⟩ hV⟩
  choose P Y₁ Y₂ hkey using key
  have hPc : ∀ V, V ∈ 𝓝 a → V ⊆ Q → R (P V) c := fun V h1 h2 => (hkey V h1 h2).1
  have hY₁V : ∀ V, V ∈ 𝓝 a → V ⊆ Q → Y₁ V ∈ V := fun V h1 h2 => (hkey V h1 h2).2.1
  have hY₁ : ∀ V, V ∈ 𝓝 a → V ⊆ Q → R (Y₁ V) (P V) ∧ Y₁ V ≠ P V := fun V h1 h2 =>
    (hkey V h1 h2).2.2.1
  have hY₂V : ∀ V, V ∈ 𝓝 a → V ⊆ Q → Y₂ V ∈ V := fun V h1 h2 => (hkey V h1 h2).2.2.2.1
  have hY₂ : ∀ V, V ∈ 𝓝 a → V ⊆ Q → R (P V) (Y₂ V) ∧ P V ≠ Y₂ V := fun V h1 h2 =>
    (hkey V h1 h2).2.2.2.2
  -- the open ray of `p` containing `a`
  let ray : X → Set X := fun p => if R a p then {w | R w p ∧ w ≠ p} else {w | R p w ∧ w ≠ p}
  have hray : ∀ p, R p c → ray p ∈ 𝓝 a := by
    intro p hp
    have hap : a ≠ p := by
      rintro rfl
      exact hne (hR.antisymm _ _ hca hp)
    by_cases h : R a p
    · simp only [ray, h, ↓reduceIte]
      exact hS.lt_mem_nhds h hap
    · simp only [ray, h, ↓reduceIte]
      exact hS.flip.lt_mem_nhds ((hR.total a p).resolve_left h) hap
  let V : ℕ → Set X := fun n => Nat.rec Q (fun _ W => W ∩ ray (P W)) n
  have hVsucc : ∀ n, V (n + 1) = V n ∩ ray (P (V n)) := fun n => rfl
  have hVgood : ∀ n, V n ∈ 𝓝 a ∧ V n ⊆ Q := by
    intro n
    induction n with
    | zero => exact ⟨hQ, subset_rfl⟩
    | succ n ih =>
      rw [hVsucc]
      exact ⟨inter_mem ih.1 (hray _ (hPc _ ih.1 ih.2)), inter_subset_left.trans ih.2⟩
  have hVanti : Antitone V := antitone_nat_of_succ_le fun n => by
    rw [hVsucc]; exact inter_subset_left
  set p : ℕ → X := fun n => P (V n)
  have hpc : ∀ n, R (p n) c := fun n => hPc _ (hVgood n).1 (hVgood n).2
  have hstep : ∀ m n, m < n → ∀ w ∈ V n, w ∈ ray (p m) := fun m n hmn w hw => by
    have := hVanti (Nat.succ_le_of_lt hmn) hw
    rw [hVsucc] at this
    exact this.2
  by_cases hfr : ∃ᶠ n in atTop, R a (p n)
  · obtain ⟨φ, hφ, hφa⟩ := extraction_of_frequently_atTop hfr
    refine false_of_seq hR hS (hS.isClosed_le hR c) hKQ (p := p ∘ φ)
      (y := fun n => Y₂ (V (φ n))) (fun n => hpc _)
      (fun n => (hVgood _).2 (hY₂V _ (hVgood _).1 (hVgood _).2))
      (fun n => (hY₂ _ (hVgood _).1 (hVgood _).2).1) fun m n hmn => ?_
    have := hstep _ _ (hφ hmn) _ (hY₂V _ (hVgood _).1 (hVgood _).2)
    simp only [ray, Function.comp, hφa m, ↓reduceIte] at this ⊢
    exact this.1
  · rw [not_frequently] at hfr
    obtain ⟨φ, hφ, hφa⟩ := extraction_of_frequently_atTop hfr.frequently
    refine false_of_seq hR.flip hS.flip (hS.isClosed_le hR c) hKQ (p := p ∘ φ)
      (y := fun n => Y₁ (V (φ n))) (fun n => hpc _)
      (fun n => (hVgood _).2 (hY₁V _ (hVgood _).1 (hVgood _).2))
      (fun n => (hY₁ _ (hVgood _).1 (hVgood _).2).1) fun m n hmn => ?_
    have := hstep _ _ (hφ hmn) _ (hY₁V _ (hVgood _).1 (hVgood _).2)
    simp only [ray, Function.comp, hφa m, ↓reduceIte] at this ⊢
    exact this.1

/-- The dual form of ray-local uniformity, for the reversed relation. -/
theorem rayLU_flip [SeqCompactSpace X] (hR : IsTourn R) (hS : Sep R) : RayLU (flip R) :=
  rayLU hR.flip hS.flip

end TopologyByExample.OpenProblems.Solutions.WeakSelections
