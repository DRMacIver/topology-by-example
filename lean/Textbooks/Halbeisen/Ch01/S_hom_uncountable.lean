/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch01

/-!
# Halbeisen 1.S.hom_uncountable: the homogeneous number is uncountable

The item records that the homogeneous number `𝔥𝔬𝔪`, the least cardinality of a family of infinite subsets of
the naturals that contains an infinite homogeneous set for every two-colouring of the pairs, is uncountable. The
statement is about the glossary's named object `Halbeisen.homogeneityNumber` (Chapter 9), and uncountable means
strictly above `Cardinal.aleph0`. The glossary definition already requires the members of the family to be infinite
and each homogeneous set to be a member, so the infiniteness clause the book attaches to "homogeneous" is carried
by the object itself and no extra hypothesis is added.

The item also asserts an independence result: that the axioms of set theory (ZFC) do not settle
whether `𝔥𝔬𝔪` equals `𝔠`, with a pointer to Chapter 18. That is an independence claim about models
and provability, so it is not formalized here (deferred, class `DEFERRED_META`). The item's
comparison with the reaping number is an analogy and carries no claim of its own.

The book leaves the proof to the reader. The argument formalized here has two parts. First, the family of all
infinite subsets of the naturals has the homogeneity property, by Ramsey's theorem for pairs, which is proved
below by a recursive selection of infinite sets; so the family in the definition is nonempty and the least
cardinality is attained. Second, a family that is countable cannot have the property: enumerate it, and build a
two-colouring of pairs step by step, so that the pairs chosen for the `n`-th member are fresh and receive both
colours. Every member of the enumeration then fails to be homogeneous.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

/-- Two distinct two-element sets inside an infinite set `T`, avoiding a given finite family `S`. Take three
points of `T` outside the finitely many points that occur in `S`; the pairs they form are not in `S`. -/
private theorem exists_pairs_avoiding {T : Set ℕ} (hT : T.Infinite) (S : Finset (Finset ℕ)) :
    ∃ p q : Finset ℕ, p ≠ q ∧ (p : Set ℕ) ⊆ T ∧ (q : Set ℕ) ⊆ T ∧ p.card = 2 ∧ q.card = 2 ∧
      p ∉ S ∧ q ∉ S := by
  classical
  set U : Finset ℕ := S.biUnion id with hU
  obtain ⟨t, ht, htc⟩ := (hT.sdiff U.finite_toSet).exists_subset_card_eq 3
  obtain ⟨x, y, z, hxy, hxz, hyz, rfl⟩ := Finset.card_eq_three.1 htc
  have hx : x ∈ T \ (U : Set ℕ) := ht (by simp)
  have hy : y ∈ T \ (U : Set ℕ) := ht (by simp)
  have hz : z ∈ T \ (U : Set ℕ) := ht (by simp)
  have hnot : ∀ s ∈ S, ∀ w ∈ s, w ∈ (U : Set ℕ) := fun s hs w hw =>
    Finset.mem_coe.2 (Finset.mem_biUnion.2 ⟨s, hs, hw⟩)
  refine ⟨{x, y}, {x, z}, ?_, ?_, ?_, Finset.card_pair hxy, Finset.card_pair hxz, ?_, ?_⟩
  · intro h
    have hy' : y ∈ ({x, z} : Finset ℕ) := by rw [← h]; simp
    simp only [Finset.mem_insert, Finset.mem_singleton] at hy'
    rcases hy' with h1 | h1
    · exact hxy h1.symm
    · exact hyz h1
  · intro w hw
    simp only [Finset.coe_insert, Finset.coe_singleton, Set.mem_insert_iff, Set.mem_singleton_iff] at hw
    rcases hw with h | h
    · rw [h]; exact hx.1
    · rw [h]; exact hy.1
  · intro w hw
    simp only [Finset.coe_insert, Finset.coe_singleton, Set.mem_insert_iff, Set.mem_singleton_iff] at hw
    rcases hw with h | h
    · rw [h]; exact hx.1
    · rw [h]; exact hz.1
  · intro hp
    exact hx.2 (hnot _ hp x (by simp))
  · intro hq
    exact hx.2 (hnot _ hq x (by simp))

/-- One selection step for Ramsey's theorem for pairs: from an infinite set `A` pick a point `a` of `A` and
an infinite subset `B` of `A` not containing `a`, such that all pairs `{a, b}` with `b ∈ B` have one colour. -/
private theorem ramsey_step (c : Finset ℕ → Fin 2) :
    ∀ A : Set ℕ, ∃ a : ℕ, ∃ i : Fin 2, ∃ B : Set ℕ, A.Infinite →
      (a ∈ A ∧ B ⊆ A ∧ B.Infinite ∧ a ∉ B ∧ ∀ b ∈ B, c {a, b} = i) := by
  intro A
  by_cases hA : A.Infinite
  · obtain ⟨a, ha⟩ := hA.nonempty
    have hR : (A \ {a}).Infinite := hA.sdiff (Set.finite_singleton a)
    have hsplit : ((A \ {a}) ∩ {b | c {a, b} = 0}).Infinite ∨
        ((A \ {a}) ∩ {b | c {a, b} = 1}).Infinite := by
      by_contra hcon
      rw [not_or, Set.not_infinite, Set.not_infinite] at hcon
      refine hR ((hcon.1.union hcon.2).subset ?_)
      intro b hb
      rw [Set.mem_union]
      have hk : ∀ k : Fin 2, k = 0 ∨ k = 1 := by decide
      rcases hk (c {a, b}) with h | h
      · exact Or.inl ⟨hb, h⟩
      · exact Or.inr ⟨hb, h⟩
    rcases hsplit with h0 | h1
    · exact ⟨a, 0, (A \ {a}) ∩ {b | c {a, b} = 0}, fun _ =>
        ⟨ha, fun b hb => hb.1.1, h0, fun hm => hm.1.2 (Set.mem_singleton a), fun b hb => hb.2⟩⟩
    · exact ⟨a, 1, (A \ {a}) ∩ {b | c {a, b} = 1}, fun _ =>
        ⟨ha, fun b hb => hb.1.1, h1, fun hm => hm.1.2 (Set.mem_singleton a), fun b hb => hb.2⟩⟩
  · exact ⟨0, 0, ∅, fun h => absurd h hA⟩

/-- The recursion producing the sets of Ramsey's construction: start from `ℕ` and repeatedly apply `B`. -/
private def ramseySeq (B : Set ℕ → Set ℕ) : ℕ → Set ℕ
  | 0 => Set.univ
  | n + 1 => B (ramseySeq B n)

/-- Ramsey's theorem for pairs over `ℕ`: every two-colouring of the pairs has an infinite homogeneous set. -/
private theorem ramsey_pairs (π : Finset ℕ → Fin 2) : ∃ H : Set ℕ, H.Infinite ∧ IsHomogeneous π 2 H := by
  classical
  choose a i B hstep using ramsey_step π
  have hAinf : ∀ n, (ramseySeq B n).Infinite := by
    intro n
    induction n with
    | zero => exact Set.infinite_univ
    | succ n ih =>
      show (B (ramseySeq B n)).Infinite
      exact (hstep _ ih).2.2.1
  have hsub : ∀ n, ramseySeq B (n + 1) ⊆ ramseySeq B n := fun n => (hstep _ (hAinf n)).2.1
  have hanti : Antitone (ramseySeq B) := antitone_nat_of_succ_le (fun n => hsub n)
  have ham : ∀ n, a (ramseySeq B n) ∈ ramseySeq B n := fun n => (hstep _ (hAinf n)).1
  have hanot : ∀ n, a (ramseySeq B n) ∉ ramseySeq B (n + 1) := fun n => (hstep _ (hAinf n)).2.2.2.1
  have hcol : ∀ n, ∀ b ∈ ramseySeq B (n + 1), π {a (ramseySeq B n), b} = i (ramseySeq B n) :=
    fun n => (hstep _ (hAinf n)).2.2.2.2
  have hdist : ∀ n m, n < m → a (ramseySeq B n) ≠ a (ramseySeq B m) := by
    intro n m hlt heq
    have hm : a (ramseySeq B m) ∈ ramseySeq B (n + 1) := hanti (Nat.succ_le_of_lt hlt) (ham m)
    rw [← heq] at hm
    exact hanot n hm
  have hinj : Function.Injective (fun n => a (ramseySeq B n)) := by
    intro n m h
    rcases lt_trichotomy n m with hl | he | hg
    · exact absurd h (hdist n m hl)
    · exact he
    · exact absurd h.symm (hdist m n hg)
  obtain ⟨j, hj⟩ := Finite.exists_infinite_fiber (fun n => i (ramseySeq B n))
  have hN : ((fun n => i (ramseySeq B n)) ⁻¹' {j} : Set ℕ).Infinite := Set.infinite_coe_iff.1 hj
  refine ⟨(fun n => a (ramseySeq B n)) '' ((fun n => i (ramseySeq B n)) ⁻¹' {j}),
    (Set.infinite_image_iff hinj.injOn).2 hN, ?_⟩
  unfold IsHomogeneous IsMonochromatic
  refine ⟨j, ?_⟩
  intro x hx
  obtain ⟨hxH, hxc⟩ := hx
  obtain ⟨u, v, huv, rfl⟩ := Finset.card_eq_two.1 hxc
  have hu := hxH (show u ∈ ({u, v} : Finset ℕ) by simp)
  have hv := hxH (show v ∈ ({u, v} : Finset ℕ) by simp)
  obtain ⟨n, hn, rfl⟩ := hu
  obtain ⟨m, hm, rfl⟩ := hv
  have hn' : i (ramseySeq B n) = j := hn
  have hm' : i (ramseySeq B m) = j := hm
  rcases lt_trichotomy n m with hl | rfl | hl
  · rw [hcol n (a (ramseySeq B m)) (hanti (Nat.succ_le_of_lt hl) (ham m)), hn']
  · exact absurd rfl huv
  · rw [Finset.pair_comm, hcol m (a (ramseySeq B n)) (hanti (Nat.succ_le_of_lt hl) (ham n)), hm']

/-- The stages of the diagonal construction: the finite set of pairs fixed before stage `n`. -/
private def diagStages (p q : ℕ → Finset (Finset ℕ) → Finset ℕ) : ℕ → Finset (Finset ℕ)
  | 0 => ∅
  | n + 1 => insert (p n (diagStages p q n)) (insert (q n (diagStages p q n)) (diagStages p q n))

private theorem diagStages_succ_subset (p q : ℕ → Finset (Finset ℕ) → Finset ℕ) (n : ℕ) :
    diagStages p q n ⊆ diagStages p q (n + 1) :=
  (Finset.subset_insert _ _).trans (Finset.subset_insert _ _)

/-- Diagonal construction: for any sequence of infinite sets, some two-colouring of the pairs has no
homogeneous member of the sequence. -/
private theorem diagonal_colouring (f : ℕ → Set ℕ) (hf : ∀ n, (f n).Infinite) :
    ∃ π : Finset ℕ → Fin 2, ∀ n, ¬ IsHomogeneous π 2 (f n) := by
  classical
  choose p q hpq using fun (n : ℕ) (S : Finset (Finset ℕ)) => exists_pairs_avoiding (hf n) S
  have hmono : Monotone (diagStages p q) :=
    monotone_nat_of_le_succ (fun n => diagStages_succ_subset p q n)
  have hp_mem : ∀ n, p n (diagStages p q n) ∈ diagStages p q (n + 1) :=
    fun n => Finset.mem_insert_self _ _
  have hq_mem : ∀ n, q n (diagStages p q n) ∈ diagStages p q (n + 1) :=
    fun n => Finset.mem_insert_of_mem (Finset.mem_insert_self _ _)
  have hne : ∀ n, p n (diagStages p q n) ≠ q n (diagStages p q n) := fun n => (hpq n _).1
  have hpT : ∀ n, (p n (diagStages p q n) : Set ℕ) ⊆ f n := fun n => (hpq n _).2.1
  have hqT : ∀ n, (q n (diagStages p q n) : Set ℕ) ⊆ f n := fun n => (hpq n _).2.2.1
  have hpc : ∀ n, (p n (diagStages p q n)).card = 2 := fun n => (hpq n _).2.2.2.1
  have hqc : ∀ n, (q n (diagStages p q n)).card = 2 := fun n => (hpq n _).2.2.2.2.1
  have hpS : ∀ n, p n (diagStages p q n) ∉ diagStages p q n := fun n => (hpq n _).2.2.2.2.2.1
  have hqS : ∀ n, q n (diagStages p q n) ∉ diagStages p q n := fun n => (hpq n _).2.2.2.2.2.2
  have hdisj : ∀ n m, p n (diagStages p q n) ≠ q m (diagStages p q m) := by
    intro n m heq
    rcases lt_trichotomy n m with hl | rfl | hl
    · apply hqS m
      rw [← heq]
      exact hmono (Nat.succ_le_of_lt hl) (hp_mem n)
    · exact hne n heq
    · apply hpS n
      rw [heq]
      exact hmono (Nat.succ_le_of_lt hl) (hq_mem m)
  refine ⟨fun s => if ∃ m, s = q m (diagStages p q m) then 1 else 0, fun n hhom => ?_⟩
  obtain ⟨c, hc⟩ := hhom
  have h1 : p n (diagStages p q n) ∈ finSubsets (f n) 2 := ⟨hpT n, hpc n⟩
  have h2 : q n (diagStages p q n) ∈ finSubsets (f n) 2 := ⟨hqT n, hqc n⟩
  have e1 : (if ∃ m, p n (diagStages p q n) = q m (diagStages p q m) then (1 : Fin 2) else 0) = c :=
    hc _ h1
  have e2 : (if ∃ m, q n (diagStages p q n) = q m (diagStages p q m) then (1 : Fin 2) else 0) = c :=
    hc _ h2
  have hnex : ¬ ∃ m, p n (diagStages p q n) = q m (diagStages p q m) := by
    rintro ⟨m, hm⟩
    exact hdisj n m hm
  have hex : ∃ m, q n (diagStages p q n) = q m (diagStages p q m) := ⟨n, rfl⟩
  have f1 : (if ∃ m, p n (diagStages p q n) = q m (diagStages p q m) then (1 : Fin 2) else 0) = 0 := by
    simp [hnex]
  have f2 : (if ∃ m, q n (diagStages p q n) = q m (diagStages p q m) then (1 : Fin 2) else 0) = 1 := by
    simp [hex]
  exact absurd (f1.symm.trans (e1.trans (e2.symm.trans f2))) (by decide)

/-- A countable family of infinite sets is not homogeneous for every two-colouring of pairs. -/
private theorem exists_colouring_avoiding (F : Set (Set ℕ)) (hinf : ∀ x ∈ F, x.Infinite)
    (hc : F.Countable) : ∃ π : Finset ℕ → Fin 2, ∀ x ∈ F, ¬ IsHomogeneous π 2 x := by
  rcases F.eq_empty_or_nonempty with hF | hF
  · exact ⟨fun _ => 0, fun x hx => by simp [hF] at hx⟩
  · obtain ⟨f, hf⟩ := hc.exists_eq_range hF
    have hfin : ∀ n, (f n).Infinite := fun n => hinf (f n) (by rw [hf]; exact ⟨n, rfl⟩)
    obtain ⟨π, hπ⟩ := diagonal_colouring f hfin
    refine ⟨π, fun x hx => ?_⟩
    rw [hf] at hx
    obtain ⟨n, rfl⟩ := hx
    exact hπ n

/-- Halbeisen 1.S.hom_uncountable. The homogeneous number is uncountable, that is, strictly larger than
`ℵ₀`. -/
theorem homogeneityNumber_uncountable : Cardinal.aleph0 < homogeneityNumber := by
  have hS : Set.Nonempty {κ : Cardinal.{0} | ∃ F : Set (Set ℕ), F ⊆ infSubsets (Set.univ : Set ℕ) ∧
      (∀ π : Finset ℕ → Fin 2, ∃ x ∈ F, IsHomogeneous π 2 x) ∧ Cardinal.mk F = κ} := by
    refine ⟨_, infSubsets (Set.univ : Set ℕ), subset_rfl, fun π => ?_, rfl⟩
    obtain ⟨H, hHinf, hH⟩ := ramsey_pairs π
    exact ⟨H, (mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, hHinf⟩, hH⟩
  unfold homogeneityNumber
  obtain ⟨F, hFsub, hFhom, hFcard⟩ := csInf_mem hS
  rw [← hFcard]
  by_contra hle
  have hle' : Cardinal.mk F ≤ Cardinal.aleph0 := not_lt.1 hle
  have hcount : F.Countable := by
    have : Countable F := Cardinal.mk_le_aleph0_iff.1 hle'
    exact Set.countable_coe_iff.1 this
  obtain ⟨π, hπ⟩ := exists_colouring_avoiding F
    (fun x hx => ((mem_infSubsets_nat _ _).1 (hFsub hx)).2) hcount
  obtain ⟨x, hx, hhom⟩ := hFhom π
  exact hπ x hx hhom

end Halbeisen
