/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.SetTheoryFoundation
import TopologyByExample.Spaces.CompactHausdorffBatch13SuslinNSV
import TopologyByExample.Theorems.RothbergerBounds

/-!
# Bell's theorem

If `κ` is an infinite cardinal less than `𝔭` then Martin's axiom for `σ`-centred posets holds
at `κ`.

First replace the poset by a subset `Q` of size `κ` on which the dense sets remain dense and which
is still a union of countably many centred sets `F n`. Consider finite sequences of natural
numbers, and call `n` a good successor of a sequence with last term `m` for a dense set `d` if
`F n` meets `d` and contains the element of `d` chosen so far in `F m`. Finitely many dense sets
have a common good successor. Since `κ < 𝔭`, there is a choice of successors which is good for
each dense set at all but finitely many sequences. Along the resulting infinite sequence `σ` the
chosen element of each dense set is eventually constant. The elements which lie in `F (σ m)` for
all large `m` form the filter.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal Filter Set

namespace TopologyByExample.SetTheory

open CardinalCharacteristics

section Small

variable {Q : Type} [Preorder Q]

/-- The element of `e` chosen along a finite sequence. It is kept as long as possible. -/
private noncomputable def chosen (q₀ : Q) (F : ℕ → Set Q) (e : Set Q) : List ℕ → Q
  | [] => q₀
  | k :: s => open Classical in
      if chosen q₀ F e s ∈ e ∧ chosen q₀ F e s ∈ F k then chosen q₀ F e s
      else if h : (F k ∩ e).Nonempty then h.some else q₀

omit [Preorder Q] in
private theorem chosen_mem {q₀ : Q} {F : ℕ → Set Q} {e : Set Q} {k : ℕ} (s : List ℕ)
    (h : (F k ∩ e).Nonempty) : chosen q₀ F e (k :: s) ∈ F k ∩ e := by
  rw [chosen]
  split_ifs with h1
  exacts [⟨h1.2, h1.1⟩, h.some_mem]

omit [Preorder Q] in
private theorem chosen_eq {q₀ : Q} {F : ℕ → Set Q} {e : Set Q} {k : ℕ} {s : List ℕ}
    (h1 : chosen q₀ F e s ∈ e) (h2 : chosen q₀ F e s ∈ F k) :
    chosen q₀ F e (k :: s) = chosen q₀ F e s := by
  rw [chosen, ite_eq_left ⟨h1, h2⟩]

/-- For a small poset, the filter. -/
private theorem exists_genericFilter_of_small [Nonempty Q] {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ)
    (hp : κ < pseudoIntersectionNumber) (hQ : #Q ≤ κ) (hsc : IsSigmaCentred Q)
    {D : Set (Set Q)} (hD : ∀ d ∈ D, IsCofinal d) (hDκ : #D ≤ κ) :
    ∃ G : Set Q, IsGenericFilter D G := by
  classical
  obtain ⟨q₀⟩ := ‹Nonempty Q›
  obtain ⟨𝒞, hc, hcen, hcov⟩ := hsc
  have h𝒞 : 𝒞.Nonempty := by
    obtain ⟨c, hc, -⟩ := mem_sUnion.mp (hcov ▸ mem_univ q₀)
    exact ⟨c, hc⟩
  obtain ⟨c, rfl⟩ := hc.exists_eq_range h𝒞
  let F (n : ℕ) : Set Q := {p | ∃ q ∈ c n, p ≤ q}
  have hF (n : ℕ) (J : Finset Q) (hJ : ∀ p ∈ J, p ∈ F n) : ∃ r, ∀ p ∈ J, p ≤ r := by
    choose! u hu hle using hJ
    obtain ⟨r, hr⟩ := hcen _ ⟨n, rfl⟩ (J.image u) (by
      intro x hx
      obtain ⟨p, hp, rfl⟩ := Finset.mem_image.mp hx
      exact hu p hp)
    exact ⟨r, fun p hp ↦ (hle p hp).trans (hr _ (Finset.mem_image_of_mem u hp))⟩
  have hcovF (p : Q) : ∃ n, p ∈ F n := by
    obtain ⟨_, ⟨n, rfl⟩, hn⟩ := mem_sUnion.mp (hcov ▸ mem_univ p)
    exact ⟨n, p, hn, le_rfl⟩
  let e : D ⊕ Q × Q → Set Q := Sum.elim Subtype.val
    fun z ↦ {r | (z.1 ≤ r ∧ z.2 ≤ r) ∨ ¬∃ t, z.1 ≤ t ∧ z.2 ≤ t ∧ r ≤ t}
  have he (i : D ⊕ Q × Q) (p : Q) : ∃ q ∈ e i, p ≤ q := by
    rcases i with d | ⟨a, b⟩
    · exact hD d d.property p
    · by_cases h : ∃ t, a ≤ t ∧ b ≤ t ∧ p ≤ t
      · obtain ⟨t, h1, h2, h3⟩ := h
        exact ⟨t, Or.inl ⟨h1, h2⟩, h3⟩
      · exact ⟨p, Or.inr h, le_rfl⟩
  have heJ (J : Finset (D ⊕ Q × Q)) (p : Q) : ∃ t, p ≤ t ∧ ∀ i ∈ J, ∃ u ∈ e i, u ≤ t := by
    induction J using Finset.induction_on with
    | empty => exact ⟨p, le_rfl, by simp⟩
    | insert i J _ ih =>
      obtain ⟨t, hpt, ht⟩ := ih
      obtain ⟨q, hq, htq⟩ := he i t
      refine ⟨q, hpt.trans htq, fun j hj ↦ ?_⟩
      rcases Finset.mem_insert.mp hj with rfl | hj
      · exact ⟨q, hq, le_rfl⟩
      · obtain ⟨u, hu, hut⟩ := ht j hj
        exact ⟨u, hu, hut.trans htq⟩
  let R (i : D ⊕ Q × Q) := chosen q₀ F (e i)
  let Good (i : D ⊕ Q × Q) (s : List ℕ) (n : ℕ) : Prop :=
    (F n ∩ e i).Nonempty ∧ (R i s ∈ F (s.headD 0) → R i s ∈ F n)
  have hgood (s : List ℕ) (J : Finset (D ⊕ Q × Q)) : ∃ n, ∀ i ∈ J, Good i s n := by
    obtain ⟨r, hr⟩ := hF (s.headD 0) ((J.image fun i ↦ R i s).filter (· ∈ F (s.headD 0)))
      fun p hp ↦ (Finset.mem_filter.mp hp).2
    obtain ⟨t, hrt, ht⟩ := heJ J r
    obtain ⟨n, q, hq, htq⟩ := hcovF t
    refine ⟨n, fun i hi ↦ ⟨?_, fun h ↦ ⟨q, hq, ?_⟩⟩⟩
    · obtain ⟨u, hu, hut⟩ := ht i hi
      exact ⟨u, ⟨q, hq, hut.trans htq⟩, hu⟩
    · exact ((hr _ (Finset.mem_filter.mpr ⟨Finset.mem_image_of_mem _ hi, h⟩)).trans hrt).trans htq
  have hι : #(D ⊕ Q × Q) < pseudoIntersectionNumber := by
    refine lt_of_le_of_lt ?_ hp
    simp only [mk_sum, mk_prod, lift_id]
    exact add_le_of_le hκ hDκ (mul_le_of_le hκ hQ hQ)
  let E := Denumerable.eqv (List ℕ)
  obtain ⟨g, hg⟩ := exists_diagonal_of_lt_pseudoIntersectionNumber hι
    (fun i m n ↦ Good i (E.symm m) n) fun m J ↦ hgood _ J
  let b (m : ℕ) : List ℕ := Nat.rec [] (fun _ s ↦ g (E s) :: s) m
  have hb (m : ℕ) : b (m + 1) = g (E (b m)) :: b m := rfl
  have hlen (m : ℕ) : (b m).length = m := by
    induction m with
    | zero => rfl
    | succ m ih => rw [hb, List.length_cons, ih]
  have hinj : Function.Injective fun m ↦ E (b m) := fun m n h ↦ by
    rw [← hlen m, ← hlen n, E.injective h]
  have hlim (i : D ⊕ Q × Q) : ∃ r ∈ e i, ∀ᶠ m in atTop, r ∈ F ((b m).headD 0) := by
    obtain ⟨M, hM⟩ := eventually_atTop.mp (hinj.nat_tendsto_atTop.eventually (hg i))
    have hM (m : ℕ) (h : M ≤ m) : Good i (b m) (g (E (b m))) := by simpa using hM m h
    have hmem (m : ℕ) (h : M ≤ m) :
        R i (b (m + 1)) ∈ F ((b (m + 1)).headD 0) ∩ e i := by
      rw [hb]
      exact chosen_mem _ (hM m h).1
    have hconst (m : ℕ) (h : M + 1 ≤ m) : R i (b m) = R i (b (M + 1)) := by
      induction m, h using Nat.le_induction with
      | base => rfl
      | succ m hm ih =>
        obtain ⟨k, rfl⟩ : ∃ k, m = k + 1 := ⟨m - 1, by omega⟩
        have h1 := hmem k (by omega)
        rw [← ih, hb (k + 1)]
        exact chosen_eq h1.2 ((hM (k + 1) (by omega)).2 h1.1)
    refine ⟨R i (b (M + 1)), (hmem M le_rfl).2, eventually_atTop.mpr ⟨M + 1, fun m hm ↦ ?_⟩⟩
    obtain ⟨k, rfl⟩ : ∃ k, m = k + 1 := ⟨m - 1, by omega⟩
    rw [← hconst _ hm]
    exact (hmem k (by omega)).1
  refine ⟨{p | ∀ᶠ m in atTop, p ∈ F ((b m).headD 0)}, ⟨?_, ?_, ?_⟩, fun d hd ↦ ?_⟩
  · obtain ⟨r, -, hr⟩ := hlim (.inr (q₀, q₀))
    exact ⟨r, hr⟩
  · intro p hp q hq
    obtain ⟨r, hre, hr⟩ := hlim (.inr (p, q))
    obtain ⟨m, h1, h2, h3⟩ := (hp.and (hq.and hr)).exists
    obtain ⟨t, ht⟩ := hF _ {p, q, r} fun x hx ↦ by
      simp only [Finset.mem_insert, Finset.mem_singleton] at hx
      rcases hx with rfl | rfl | rfl <;> assumption
    rcases hre with h | h
    · exact ⟨r, hr, h⟩
    · exact (h ⟨t, ht p (by simp), ht q (by simp), ht r (by simp)⟩).elim
  · exact fun p q hqp hp ↦ hp.mono fun m ⟨r, hr, h⟩ ↦ ⟨r, hr, hqp.trans h⟩
  · obtain ⟨r, hre, hr⟩ := hlim (.inl ⟨d, hd⟩)
    exact ⟨r, hr, hre⟩

end Small

/-- **Bell's theorem.** Martin's axiom for `σ`-centred posets holds at every infinite cardinal
less than `𝔭`. -/
theorem martinsAxiomSigmaCentred_of_lt_pseudoIntersectionNumber {κ : Cardinal.{0}}
    (hκ : ℵ₀ ≤ κ) (hp : κ < pseudoIntersectionNumber) : MartinsAxiomSigmaCentred κ := by
  classical
  rw [martinsAxiomSigmaCentred_iff_cofinal]
  intro P _ _ hsc D hD hDκ
  let I : Set (Set P) := insert Set.univ D
  have hop (d : I) (J : Finset P) : ∃ r ∈ d.val, (∃ t, ∀ q ∈ J, q ≤ t) → ∀ q ∈ J, q ≤ r := by
    have hd (p : P) : ∃ q ∈ d.val, p ≤ q := by
      rcases d.property with h | h
      · exact ⟨p, h ▸ mem_univ p, le_rfl⟩
      · exact hD _ h p
    by_cases h : ∃ t, ∀ q ∈ J, q ≤ t
    · obtain ⟨t, ht⟩ := h
      obtain ⟨r, hr, htr⟩ := hd t
      exact ⟨r, hr, fun _ q hq ↦ (ht q hq).trans htr⟩
    · obtain ⟨r, hr, -⟩ := hd (Classical.arbitrary P)
      exact ⟨r, hr, fun h' ↦ (h h').elim⟩
  choose op hopd hople using hop
  -- Close under the operations.
  let step (S : Set P) : Set P := S ∪ range fun z : I × Finset S ↦ op z.1 (z.2.map ⟨_,
    Subtype.val_injective⟩)
  let T (n : ℕ) : Set P := step^[n] ∅
  have hTs (n : ℕ) : T (n + 1) = step (T n) := Function.iterate_succ_apply' step n ∅
  have hTm : Monotone T := monotone_nat_of_le_succ fun n ↦ by
    rw [hTs]
    exact subset_union_left
  let S : Set P := ⋃ n, T n
  have hSop (d : I) (J : Finset P) (hJ : ∀ q ∈ J, q ∈ S) : op d J ∈ S := by
    have : ∃ n, ∀ q ∈ J, q ∈ T n := by
      choose! n hn using fun q hq ↦ mem_iUnion.mp (hJ q hq)
      exact ⟨J.sup n, fun q hq ↦ hTm (Finset.le_sup hq) (hn q hq)⟩
    obtain ⟨n, hn⟩ := this
    refine mem_iUnion.mpr ⟨n + 1, ?_⟩
    rw [hTs]
    refine Or.inr ⟨(d, J.subtype (· ∈ T n)), congrArg (op d) ?_⟩
    exact Finset.subtype_map_of_mem hn
  have hIκ : #I ≤ κ := mk_insert_le.trans (add_le_of_le hκ hDκ (one_le_aleph0.trans hκ))
  have hTκ (n : ℕ) : #(T n) ≤ κ := by
    induction n with
    | zero => simp [T]
    | succ n ih =>
      rw [hTs]
      refine (mk_union_le _ _).trans (add_le_of_le hκ ih (mk_range_le.trans ?_))
      rw [mk_prod, lift_id, lift_id]
      refine mul_le_of_le hκ hIκ ?_
      rcases finite_or_infinite (T n) with h | h
      · exact (mk_le_aleph0 (α := Finset (T n))).trans hκ
      · rwa [mk_finset_of_infinite]
  have hSκ : #S ≤ κ := (mk_iUnion_le _).trans
    (mul_le_of_le hκ (by rwa [mk_nat]) (ciSup_le' hTκ))
  have hext (d : I) (p : S) : ∃ q : S, q.val ∈ d.val ∧ p ≤ q :=
    ⟨⟨op d {p.val}, hSop d _ (by simp)⟩, hopd _ _, hople d {p.val} ⟨p, by simp⟩ _ (by simp)⟩
  have : Nonempty S := ⟨⟨op ⟨Set.univ, mem_insert _ _⟩ ∅, hSop _ _ (by simp)⟩⟩
  have hsS : IsSigmaCentred S := by
    obtain ⟨𝒞, hc, hcen, hcov⟩ := hsc
    refine ⟨(fun c ↦ Subtype.val ⁻¹' c) '' 𝒞, hc.image _, ?_, eq_univ_of_forall fun p ↦ ?_⟩
    · rintro _ ⟨c, hcc, rfl⟩ J hJ
      obtain ⟨t, ht⟩ := hcen c hcc (J.image Subtype.val) (by
        intro x hx
        obtain ⟨q, hq, rfl⟩ := Finset.mem_image.mp hx
        exact hJ hq)
      refine ⟨⟨op ⟨Set.univ, mem_insert _ _⟩ (J.image Subtype.val), hSop _ _ fun q hq ↦ ?_⟩,
        fun q hq ↦ hople _ _ ⟨t, ht⟩ _ (Finset.mem_image_of_mem _ hq)⟩
      obtain ⟨x, -, rfl⟩ := Finset.mem_image.mp hq
      exact x.property
    · obtain ⟨c, hcc, hp⟩ := mem_sUnion.mp (hcov ▸ mem_univ p.val)
      exact ⟨_, ⟨c, hcc, rfl⟩, hp⟩
  obtain ⟨G, ⟨hne, hdir, -⟩, hG⟩ := exists_genericFilter_of_small hκ hp hSκ hsS
    (D := (fun d ↦ Subtype.val ⁻¹' d) '' D)
    (by rintro _ ⟨d, hd, rfl⟩ p; exact hext ⟨d, mem_insert_of_mem _ hd⟩ p)
    (mk_image_le.trans hDκ)
  refine ⟨{p | ∃ q ∈ G, p ≤ q.val}, ⟨?_, ?_, ?_⟩, fun d hd ↦ ?_⟩
  · exact hne.elim fun q hq ↦ ⟨q, q, hq, le_rfl⟩
  · rintro p ⟨a, ha, hpa⟩ q ⟨b, hb, hqb⟩
    obtain ⟨c, hc, hac, hbc⟩ := hdir a ha b hb
    exact ⟨c, ⟨c, hc, le_rfl⟩, hpa.trans hac, hqb.trans hbc⟩
  · exact fun p q hqp ⟨r, hr, h⟩ ↦ ⟨r, hr, hqp.trans h⟩
  · obtain ⟨q, hq, hqd⟩ := hG _ ⟨d, hd, rfl⟩
    exact ⟨q, ⟨q, hq, le_rfl⟩, hqd⟩

end TopologyByExample.SetTheory
