/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LastPositions.Steps

/-!
# A simultaneous diagonal preserving labelled patches

Preserve all available labels for each of the first finitely many patches.
As the list grows, protect a chosen witness for each label and each earlier
prefix of choices. This extra condition ensures that the limiting patch
still realizes every protected label on the countable core itself.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter Topology

namespace TopologyByExample.LastPositions

private theorem schedule {I : Type} [Countable I] (P : I → (ℕ → ℕ) → ℕ → ℕ → Prop)
    (hp : ∀ i k n, ∀ᶠ m in atTop, P i k n m)
    (he : ∀ i a b n m, (∀ j < n, a j = b j) → P i a n m → P i b n m) :
    ∃ k, ∀ i, ∀ᶠ n in atTop, P i k n (k n) := by
  obtain ⟨e, hei⟩ := Countable.exists_injective_nat I
  have step (a : ℕ → ℕ) (n : ℕ) : ∃ m, ∀ i ∈ e ⁻¹' Iic n, P i a n m :=
    (eventually_all_finite ((finite_Iic n).preimage hei.injOn) |>.mpr
      fun i _ ↦ hp i a n).exists
  choose next hn using step
  let k : ℕ → ℕ := wellFounded_lt.fix fun n old ↦
    next (fun j ↦ if h : j < n then old j h else 0) n
  let pre (n j : ℕ) : ℕ := if j < n then k j else 0
  have hk (n) : k n = next (pre n) n := by
    have h : k n = next (fun j ↦ if _ : j < n then k j else 0) n :=
      WellFounded.fix_eq _ _ _
    simpa only [dite_eq_ite] using h
  refine ⟨k, fun i ↦ ?_⟩
  filter_upwards [eventually_ge_atTop (e i)] with n h
  rw [hk n]
  exact he i _ _ _ _ (fun j hj ↦ by simp [pre, hj]) (hn (pre n) n i h)

private abbrev Task (G : Set Test) := {A // Patch G A} × Finset ℕ × ℕ

variable {G : Set Test} {M : Matrix}

private def trace (M : Matrix) (t : Task G) (k : ℕ → ℕ) (n : ℕ) :=
  core t.1.val t.2.1 ∩ window M k t.2.2 n

private def keep (M : Matrix) (t : Task G) (k : ℕ → ℕ) (n m : ℕ) :=
  (∀ q, Fresh t.2.1 q → Hits (trace M t k n) q →
    Hits (trace M t k n ∩ (M n m).val) q) ∧
  ∀ i ≤ n, ∀ q ≤ n, ∀ h : Hits (trace M t k i) q, h.choose ∈ (M n m).val

private theorem keep_eventually (hc : G.Countable) (hv : Valid G) (hr : Rich G)
    (hm : Active G M) (t : Task G) (k : ℕ → ℕ) (n : ℕ) :
    ∀ᶠ m in atTop, keep M t k n m := by
  apply Eventually.and (preserve hc hv hr hm _ t.1.property t.2.1 k t.2.2 n)
  apply (eventually_all_finite (finite_Iic n)).mpr
  intro i _
  apply (eventually_all_finite (finite_Iic n)).mpr
  intro q _
  by_cases h : Hits (trace M t k i) q
  · have hx : h.choose ∈ D := h.choose_spec.1.1.1
    exact (hm n h.choose (fun o ho ↦ (hv o ho).2 _ hx)).mono fun _ hy _ ↦ hy
  exact Eventually.of_forall fun _ hn ↦ (h hn).elim

private theorem keep_congr (t : Task G) (a b : ℕ → ℕ) (n m : ℕ)
    (he : ∀ j < n, a j = b j) : keep M t a n m → keep M t b n m := by
  have eq (i) (hi : i ≤ n) : trace M t b i = trace M t a i := by
    unfold trace
    apply congrArg (fun T : Set C ↦ core t.1.val t.2.1 ∩ T)
    ext x
    constructor <;> intro h j hj hl
    · rw [selected, he j (hl.trans_le hi)]
      exact h j hj hl
    · rw [selected, ← he j (hl.trans_le hi)]
      exact h j hj hl
  intro h
  refine ⟨?_, fun i hi q hq ↦ ?_⟩
  · rw [eq n le_rfl]
    exact h.1
  rw [eq i hi]
  exact h.2 i hi q hq

private theorem keep_limit {t : Task G} {k : ℕ → ℕ} {L : ℕ}
    (hk : ∀ n ≥ L, keep M t k n (k n)) {q : ℕ}
    (hf : Fresh t.2.1 q) (hh : Hits (trace M t k L) q) :
    Hits (core (t.1.val ∩ tail (selected M k) t.2.2) t.2.1) q := by
  have hprop (n : ℕ) (hn : L ≤ n) : Hits (trace M t k n) q := by
    induction n, hn using Nat.le_induction with
    | base => exact hh
    | succ n hn ih =>
      obtain ⟨x, ⟨⟨hx, hw⟩, hm⟩, hq⟩ := (hk n hn).1 q hf ih
      refine ⟨x, ⟨hx, ?_⟩, hq⟩
      intro j hj hl
      rcases (Nat.le_of_lt_succ hl).eq_or_lt with he | he
      · exact he.symm ▸ hm
      exact hw j hj he
  let i := max q L
  have hi := hprop i (le_max_right _ _)
  obtain ⟨⟨⟨hd, ha, hs⟩, hw⟩, hq⟩ := hi.choose_spec
  refine ⟨hi.choose, ⟨hd, ⟨ha, ?_⟩, hs⟩, hq⟩
  intro n hn
  rcases lt_or_ge n i with hlt | hge
  · exact hw n hn hlt
  exact (hk n ((le_max_right _ _).trans hge)).2 i hge q
    ((le_max_left _ _).trans hge) hi

private theorem keep_rich (hr : Rich G) (k : ℕ → ℕ) (t : Task G)
    (hk : ∀ᶠ n in atTop, keep M t k n (k n))
    (hn : (core (t.1.val ∩ tail (selected M k) t.2.2) t.2.1).Nonempty) :
    ∀ᶠ q in atTop, Fresh t.2.1 q →
      Hits (core (t.1.val ∩ tail (selected M k) t.2.2) t.2.1) q := by
  obtain ⟨L, hL⟩ := eventually_atTop.mp hk
  obtain ⟨x, hd, ⟨ha, ht⟩, hs⟩ := hn
  have hwin : window M k t.2.2 L ∈ 𝓝 x := by
    have hf : ∀ᶠ y in 𝓝 x, ∀ j ∈ Ico t.2.2 L, y ∈ selected M k j :=
      (eventually_all_finite (finite_Ico _ _)).mpr fun j hj ↦
        (M j (k j)).property.2 x hd (ht j hj.1)
    exact hf.mono fun _ h j hj hl ↦ h j ⟨hj, hl⟩
  obtain ⟨V, hvs, hvo, hxv⟩ := mem_nhds_iff.mp hwin
  obtain ⟨U, hu, hxu, hus⟩ := exists_isClopen_mem_of_isOpen hvo hxv
  have he : (core (t.1.val ∩ U) t.2.1).Nonempty := ⟨x, hd, ⟨ha, hxu⟩, hs⟩
  filter_upwards [hr _ (t.1.property.restrict hu) t.2.1 he] with q hq hf
  obtain ⟨y, ⟨hyd, ⟨hya, hyu⟩, hys⟩, hyl⟩ := hq hf
  exact keep_limit hL hf ⟨y, ⟨⟨hyd, hya, hys⟩, hvs (hus hyu)⟩, hyl⟩

/-- On countably many prescribed points, select eventually without losing
richness after any cutoff on any one old patch. -/
public theorem diagonal (hc : G.Countable) (hv : Valid G) (hr : Rich G)
    (hm : Active G M) (S : Set C) (hs : S.Countable) (hx : ∀ x ∈ S, Eligible G x) :
    ∃ k : ℕ → ℕ, (∀ x ∈ S, ∀ᶠ n in atTop, x ∈ selected M k n) ∧
      ∀ A, Patch G A → ∀ s N, (core (A ∩ tail (selected M k) N) s).Nonempty →
        ∀ᶠ q in atTop, Fresh s q → Hits (core (A ∩ tail (selected M k) N) s) q := by
  have : Countable S := hs.to_subtype
  have : Countable {A // Patch G A} := (countable_patches hc).to_subtype
  let P : S ⊕ Task G → (ℕ → ℕ) → ℕ → ℕ → Prop :=
    Sum.elim (fun x _ n m ↦ x.val ∈ (M n m).val) (keep M)
  have hp (i) (k) (n) : ∀ᶠ m in atTop, P i k n m := by
    cases i with
    | inl x => exact hm n _ (hx x.val x.property)
    | inr t => exact keep_eventually hc hv hr hm t k n
  have he (i) (a b : ℕ → ℕ) (n m) (h : ∀ j < n, a j = b j) :
      P i a n m → P i b n m := by
    cases i with
    | inl x => exact id
    | inr t => exact keep_congr t a b n m h
  obtain ⟨k, hk⟩ := schedule P hp he
  exact ⟨k, fun x hx ↦ hk (.inl ⟨x, hx⟩), fun A hA s N ↦
    keep_rich hr k (⟨A, hA⟩, s, N) (hk (.inr (⟨A, hA⟩, s, N)))⟩

end TopologyByExample.LastPositions
