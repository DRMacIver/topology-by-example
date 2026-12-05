/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11

/-!
# Halbeisen 11.6: Ramsey, partition and happy ultrafilters

The item says that for a free ultrafilter on `ω` three conditions are equivalent: the ultrafilter is Ramsey;
every infinite partition of `ω` either has a piece in the ultrafilter or is met by some set of the ultrafilter
in at most one point of each piece; and the ultrafilter is a happy family. The three conditions are stated
together as a list of propositions with `List.TFAE`.

The statement uses the glossary notions: `IsFreeUltrafilter` and `IsRamseyUltrafilter` for the first condition,
`IsIndexedPartition` (a family of sets indexed by `ω` that covers `ω` with pairwise disjoint pieces) for the
partition, and `IsHappyFamily` applied to the family of members of the ultrafilter for the third. The book's
"at most one point" is `Set.Subsingleton` of the intersection, which is the same condition for a set of
naturals. The book's "unique" index is stated with `∃!`. The pieces of a partition are not required to be
nonempty, as the glossary records. The hypothesis that the ultrafilter is free is the book's standing
hypothesis for this item.

The proof runs the cycle Ramsey, then partition, then happy, then Ramsey. From a Ramsey ultrafilter, the
colouring "two points lie in a common piece" gives the partition property. From the partition property, a
decreasing sequence of members of the ultrafilter admits a selection: either its intersection is a member, or
the pieces cut out by the decreasing sequence, together with a subsingleton set, produce a set of the
ultrafilter enumerated with a gap growing at least as fast as a chosen function, and every such enumeration
selects. Selections give the diagonalisation that happiness asks for. Finally a happy family gives a Ramsey
ultrafilter by reading the colours of the pairs off a diagonal set.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-! ### Helpers on free ultrafilters -/

private lemma inf_of_mem {U : Ultrafilter ℕ} (hU : IsFreeUltrafilter U) {x : Set ℕ}
    (hx : x ∈ (U : Filter ℕ)) : x.Infinite :=
  ((isFreeFilter_iff _).1 hU).1 x hx

private lemma cofinite_mem {U : Ultrafilter ℕ} (hU : IsFreeUltrafilter U) {s : Set ℕ}
    (hs : sᶜ.Finite) : s ∈ (U : Filter ℕ) :=
  ((isFreeFilter_iff _).1 hU).2 s hs

private lemma finite_not_mem {U : Ultrafilter ℕ} (hU : IsFreeUltrafilter U) {s : Set ℕ}
    (hs : s.Finite) : s ∉ (U : Filter ℕ) :=
  fun h => inf_of_mem hU h hs

private lemma Ioi_mem {U : Ultrafilter ℕ} (hU : IsFreeUltrafilter U) (m : ℕ) :
    Set.Ioi m ∈ (U : Filter ℕ) :=
  cofinite_mem hU (by rw [Set.compl_Ioi]; exact Set.finite_Iic m)

private lemma find_first {P : ℕ → Prop} (h : ∃ j, P j) : ∃ j, P j ∧ ∀ k < j, ¬ P k := by
  classical
  exact ⟨Nat.find h, Nat.find_spec h, fun k hk => Nat.find_min h hk⟩

/-! ### Pair colourings for the Ramsey property -/

open scoped Classical in
/-- The colouring of finite sets that is `0` when the set lies inside one piece of `u` and `1` otherwise. -/
private noncomputable def pairColour (u : ℕ → Set ℕ) (s : Finset ℕ) : Fin 2 :=
  if ∃ i, ∀ a ∈ s, a ∈ u i then 0 else 1

private lemma pairColour_eq_zero {u : ℕ → Set ℕ} {s : Finset ℕ} (h : ∃ i, ∀ a ∈ s, a ∈ u i) :
    pairColour u s = 0 := by
  simp [pairColour, h]

private lemma exists_of_pairColour_eq_zero {u : ℕ → Set ℕ} {s : Finset ℕ}
    (h : pairColour u s = 0) : ∃ i, ∀ a ∈ s, a ∈ u i := by
  by_contra hex
  simp [pairColour, hex] at h

/-! ### Ramsey implies partition -/

private lemma partition_of_ramsey {U : Ultrafilter ℕ} (hU : IsFreeUltrafilter U)
    (hR : IsRamseyUltrafilter U) :
    ∀ u : ℕ → Set ℕ, IsIndexedPartition u →
      ((∃! i, u i ∈ (U : Filter ℕ)) ∨ ∃ x ∈ (U : Filter ℕ), ∀ i, (x ∩ u i).Subsingleton) := by
  intro u hu
  obtain ⟨hcover, hdisj⟩ := hu
  have hcov : ∀ p, ∃ i, p ∈ u i := fun p => by
    have hp : p ∈ ⋃ n, u n := by rw [hcover]; trivial
    exact Set.mem_iUnion.1 hp
  have same : ∀ i j a, a ∈ u i → a ∈ u j → i = j := by
    intro i j a hi hj
    by_contra hne
    have hmem : a ∈ u i ∩ u j := ⟨hi, hj⟩
    rw [hdisj i j hne] at hmem
    simp at hmem
  have hpair : ∀ x : Set ℕ, ∀ m n, m ∈ x → n ∈ x → m ≠ n → ({m, n} : Finset ℕ) ∈ finSubsets x 2 := by
    intro x m n hm hn hmn
    refine ⟨fun a ha => ?_, Finset.card_pair hmn⟩
    have ha2 : a ∈ ({m, n} : Finset ℕ) := Finset.mem_coe.1 ha
    rcases Finset.mem_insert.1 ha2 with h | h
    · rw [h]; exact hm
    · rw [Finset.mem_singleton.1 h]; exact hn
  obtain ⟨x, hxU, hR2⟩ := hR.2 (pairColour u)
  unfold IsHomogeneous IsMonochromatic at hR2
  obtain ⟨c, hc⟩ := hR2
  by_cases hc0 : c = 0
  · left
    obtain ⟨m, hm⟩ := (inf_of_mem hU hxU).nonempty
    obtain ⟨i0, hi0⟩ := hcov m
    have hsub : x ⊆ u i0 := by
      intro n hn
      by_cases hnm : n = m
      · rw [hnm]; exact hi0
      · have h0 : pairColour u {m, n} = 0 :=
          (hc _ (hpair x m n hm hn (fun h => hnm h.symm))).trans hc0
        obtain ⟨i, hi⟩ := exists_of_pairColour_eq_zero h0
        have hmi : m ∈ u i := hi m (Finset.mem_insert_self m _)
        have hni : n ∈ u i := hi n (Finset.mem_insert_of_mem (Finset.mem_singleton_self n))
        have hii0 : i = i0 := same i i0 m hmi hi0
        rw [← hii0]; exact hni
    have hi0U : u i0 ∈ (U : Filter ℕ) := Filter.mem_of_superset hxU hsub
    refine ⟨i0, hi0U, fun j hj => ?_⟩
    obtain ⟨a, ha⟩ := (inf_of_mem hU (Filter.inter_mem hj hi0U)).nonempty
    exact same j i0 a ha.1 ha.2
  · right
    refine ⟨x, hxU, fun i => ?_⟩
    intro p hp q hq
    by_contra hpq
    have h0 : pairColour u {p, q} = 0 := by
      apply pairColour_eq_zero
      refine ⟨i, fun a ha => ?_⟩
      have ha2 : a ∈ ({p, q} : Finset ℕ) := ha
      rcases Finset.mem_insert.1 ha2 with h | h
      · rw [h]; exact hp.2
      · rw [Finset.mem_singleton.1 h]; exact hq.2
    have hq' := hc _ (hpair x p q hp.1 hq.1 hpq)
    exact hc0 (hq'.symm.trans h0)

/-! ### Happy implies Ramsey -/

private lemma ramsey_of_happy {U : Ultrafilter ℕ} (hU : IsFreeUltrafilter U)
    (hC : IsHappyFamily (U : Filter ℕ).sets) : IsRamseyUltrafilter U := by
  classical
  refine ⟨hU, fun π => ?_⟩
  have h01 : ∀ a : Fin 2, a = 0 ∨ a = 1 := by decide
  have hrow : ∀ m : ℕ, ∃ i : Fin 2, {k | m < k ∧ π {m, k} = i} ∈ (U : Filter ℕ) := by
    intro m
    have hsplit : Set.Ioi m = {k | m < k ∧ π {m, k} = 0} ∪ {k | m < k ∧ π {m, k} = 1} := by
      ext k
      simp only [Set.mem_Ioi, Set.mem_union, Set.mem_ofPred_eq]
      constructor
      · intro hk
        rcases h01 (π {m, k}) with h | h
        · exact Or.inl ⟨hk, h⟩
        · exact Or.inr ⟨hk, h⟩
      · rintro (h | h)
        · exact h.1
        · exact h.1
    have hmem := Ioi_mem hU m
    rw [hsplit] at hmem
    rcases Ultrafilter.union_mem_iff.1 hmem with h | h
    · exact ⟨0, h⟩
    · exact ⟨1, h⟩
  choose c hc using hrow
  obtain ⟨B, hB⟩ : ∃ B : ℕ → Set ℕ, ∀ m, B m = {k | m < k ∧ π {m, k} = c m} :=
    ⟨_, fun m => rfl⟩
  have hBU : ∀ m, B m ∈ (U : Filter ℕ) := fun m => by rw [hB]; exact hc m
  obtain ⟨F, hF⟩ : ∃ F : Finset ℕ → Set ℕ, ∀ s, F s = ⋂ m ∈ s, B m := ⟨_, fun s => rfl⟩
  have hFU : ∀ s, F s ∈ (U : Filter ℕ) := fun s => by
    rw [hF]
    exact (Filter.biInter_finset_mem s).2 (fun m _ => hBU m)
  have hFinf : ∀ s, (F s).Infinite := fun s => inf_of_mem hU (hFU s)
  have hsub : ∀ y ∈ fil (Set.range F), y ∈ (U : Filter ℕ).sets := by
    have key : ∀ y, Filter.GenerateSets (Set.range F) y → y ∈ (U : Filter ℕ) := by
      intro y hy
      induction hy with
      | basic h => obtain ⟨s, rfl⟩ := h; exact hFU s
      | univ => exact Filter.univ_mem
      | superset _ hst ih => exact Filter.mem_of_superset ih hst
      | inter _ _ ih1 ih2 => exact Filter.inter_mem ih1 ih2
    intro y hy
    exact key y hy
  obtain ⟨x, hxU, hD⟩ := hC.2 F hFinf hsub
  obtain ⟨-, hD2⟩ := hD
  have hkey : ∀ n ∈ x, ∀ k ∈ x, n < k → π {n, k} = c n := by
    intro n hn k hk hnk
    have hbar : bar {n} = n := by simp [bar]
    have hnb : bar {n} ∈ x := by rw [hbar]; exact hn
    have hsubF := hD2 {n} hnb ⟨hk, fun h => by rw [Set.mem_Iio, hbar] at h; omega⟩
    have hFn : F {n} = B n := by rw [hF]; simp
    rw [hFn, hB] at hsubF
    have hkB := hsubF
    rw [Set.mem_ofPred_eq] at hkB
    exact hkB.2
  have hcolour : ∃ i : Fin 2, {m | c m = i} ∈ (U : Filter ℕ) := by
    have huniv : ({m | c m = 0} ∪ {m | c m = 1} : Set ℕ) ∈ (U : Filter ℕ) := by
      have heq : ({m | c m = 0} ∪ {m | c m = 1} : Set ℕ) = Set.univ := by
        ext m
        simp only [Set.mem_union, Set.mem_ofPred_eq, Set.mem_univ, iff_true]
        exact h01 (c m)
      rw [heq]
      exact Filter.univ_mem
    rcases Ultrafilter.union_mem_iff.1 huniv with h | h
    · exact ⟨0, h⟩
    · exact ⟨1, h⟩
  obtain ⟨i, hi⟩ := hcolour
  refine ⟨x ∩ {m | c m = i}, Filter.inter_mem hxU hi, ?_⟩
  unfold IsHomogeneous IsMonochromatic
  refine ⟨i, fun z hz => ?_⟩
  obtain ⟨hzsub, hzcard⟩ := hz
  obtain ⟨a, b, hab, rfl⟩ := Finset.card_eq_two.1 hzcard
  have ha : a ∈ x ∩ {m | c m = i} :=
    hzsub (Finset.mem_coe.2 (Finset.mem_insert_self a {b}))
  have hb : b ∈ x ∩ {m | c m = i} :=
    hzsub (Finset.mem_coe.2 (Finset.mem_insert_of_mem (Finset.mem_singleton_self b)))
  have hca : c a = i := ha.2
  have hcb : c b = i := hb.2
  rcases lt_or_gt_of_ne hab with h | h
  · rw [hkey a ha.1 b hb.1 h, hca]
  · rw [Finset.pair_comm, hkey b hb.1 a ha.1 h, hcb]

/-! ### Partitions from decreasing sequences -/

/-- The pieces of the partition built from a decreasing sequence `y`: the first piece is the complement of
`y 0` together with the intersection of the sequence, and the piece `y m \ y (m + 1)` follows `y m`. -/
private def selPiece (y : ℕ → Set ℕ) : ℕ → Set ℕ
  | 0 => (y 0)ᶜ ∪ ⋂ n, y n
  | m + 1 => y m \ y (m + 1)

private lemma exists_selPiece_le (y : ℕ → Set ℕ) {p n : ℕ} (hpn : p ∉ y n) :
    ∃ i ≤ n, p ∈ selPiece y i := by
  classical
  obtain ⟨j, hjn, hj, hjmin⟩ : ∃ j, j ≤ n ∧ p ∉ y j ∧ ∀ k < j, p ∈ y k := by
    obtain ⟨j, hj, hmin⟩ := find_first (P := fun j => p ∉ y j) ⟨n, hpn⟩
    refine ⟨j, ?_, hj, fun k hk => not_not.1 (hmin k hk)⟩
    by_contra hlt
    exact (hmin n (by omega)) hpn
  cases j with
  | zero => exact ⟨0, Nat.zero_le _, Or.inl hj⟩
  | succ m =>
    exact ⟨m + 1, hjn, show p ∈ y m \ y (m + 1) from ⟨hjmin m (Nat.lt_succ_self m), hj⟩⟩

private lemma selPiece_isIndexedPartition {y : ℕ → Set ℕ} (hdec : Antitone y) :
    IsIndexedPartition (selPiece y) := by
  classical
  constructor
  · apply Set.eq_univ_of_forall
    intro p
    by_cases hY : ∃ n, p ∉ y n
    · obtain ⟨n, hn⟩ := hY
      obtain ⟨i, -, hi⟩ := exists_selPiece_le y hn
      exact Set.mem_iUnion.2 ⟨i, hi⟩
    · simp only [not_exists, not_not] at hY
      exact Set.mem_iUnion.2 ⟨0, show p ∈ (y 0)ᶜ ∪ ⋂ n, y n from Or.inr (Set.mem_iInter.2 hY)⟩
  · intro m n hmn
    ext p
    refine ⟨fun hp => ?_, fun hp => by simp at hp⟩
    obtain ⟨hm, hn⟩ := hp
    exfalso
    rcases m with _ | m <;> rcases n with _ | n
    · exact hmn rfl
    · change p ∈ (y 0)ᶜ ∪ ⋂ k, y k at hm
      change p ∈ y n \ y (n + 1) at hn
      rcases hm with hm | hm
      · exact hm (hdec (Nat.zero_le n) hn.1)
      · exact hn.2 (Set.mem_iInter.1 hm (n + 1))
    · change p ∈ y m \ y (m + 1) at hm
      change p ∈ (y 0)ᶜ ∪ ⋂ k, y k at hn
      rcases hn with hn | hn
      · exact hn (hdec (Nat.zero_le m) hm.1)
      · exact hm.2 (Set.mem_iInter.1 hn (m + 1))
    · change p ∈ y m \ y (m + 1) at hm
      change p ∈ y n \ y (n + 1) at hn
      rcases lt_or_gt_of_ne (show m ≠ n from fun h => hmn (by rw [h])) with h | h
      · exact hm.2 (hdec (show m + 1 ≤ n by omega) hn.1)
      · exact hn.2 (hdec (show n + 1 ≤ m by omega) hm.1)

/-! ### Selections from a partition property -/

private lemma selection_of_partition {U : Ultrafilter ℕ} (hU : IsFreeUltrafilter U)
    (hB : ∀ u : ℕ → Set ℕ, IsIndexedPartition u →
      ((∃! i, u i ∈ (U : Filter ℕ)) ∨ ∃ x ∈ (U : Filter ℕ), ∀ i, (x ∩ u i).Subsingleton))
    {y : ℕ → Set ℕ} (hyU : ∀ n, y n ∈ (U : Filter ℕ)) (hdec : Antitone y) :
    ∃ f : ℕ → ℕ, Set.range f ∈ (U : Filter ℕ) ∧ f 0 ∈ y 0 ∧ ∀ n, f (n + 1) ∈ y (f n) := by
  classical
  by_cases hY : (⋂ n, y n) ∈ (U : Filter ℕ)
  · have hinf : (⋂ n, y n).Infinite := inf_of_mem hU hY
    have hmem : ∀ k, incEnum (⋂ n, y n) k ∈ ⋂ n, y n := fun k => by
      have hk : incEnum (⋂ n, y n) k ∈ Set.range (incEnum (⋂ n, y n)) := ⟨k, rfl⟩
      rwa [range_incEnum hinf] at hk
    refine ⟨incEnum (⋂ n, y n), ?_, Set.mem_iInter.1 (hmem 0) 0, fun n =>
      Set.mem_iInter.1 (hmem (n + 1)) (incEnum (⋂ n, y n) n)⟩
    rw [range_incEnum hinf]
    exact hY
  · have hPart := selPiece_isIndexedPartition hdec
    rcases hB (selPiece y) hPart with ⟨i, hi, -⟩ | ⟨x, hxU, hx⟩
    · exfalso
      cases i with
      | zero =>
        apply hY
        have hi' : (y 0)ᶜ ∪ ⋂ n, y n ∈ (U : Filter ℕ) := hi
        have heq : (((y 0)ᶜ ∪ ⋂ n, y n) ∩ y 0) = ⋂ n, y n := by
          ext p
          constructor
          · rintro ⟨hp0 | hp0, hp1⟩
            · exact absurd hp1 hp0
            · exact hp0
          · intro hp
            exact ⟨Or.inr hp, Set.mem_iInter.1 hp 0⟩
        rw [← heq]
        exact Filter.inter_mem hi' (hyU 0)
      | succ m =>
        refine finite_not_mem hU Set.finite_empty ?_
        have hi' : y m \ y (m + 1) ∈ (U : Filter ℕ) := hi
        have hcon := Filter.inter_mem hi' (hyU (m + 1))
        rwa [Set.sdiff_inter_self] at hcon
    · have hfin : ∀ n, {p | p ∈ x ∧ p ∉ y n}.Finite := by
        intro n
        refine Set.Finite.subset ((Set.finite_Iic n).biUnion fun i _ => (hx i).finite) ?_
        intro p hp
        obtain ⟨i, hi, hpi⟩ := exists_selPiece_le y hp.2
        exact Set.mem_iUnion₂.2 ⟨i, hi, ⟨hp.1, hpi⟩⟩
      have hbd : ∀ n, ∃ b : ℕ, ∀ p, p ∈ x → p ∉ y n → p < b := by
        intro n
        obtain ⟨M, hM⟩ := (hfin n).bddAbove
        exact ⟨M + 1, fun p hpx hpn => Nat.lt_succ_of_le (hM ⟨hpx, hpn⟩)⟩
      choose b hb using hbd
      obtain ⟨g, hg⟩ : ∃ g : ℕ → ℕ, ∀ n, g n = ∑ k ∈ Finset.range (n + 1), (b k + 1) :=
        ⟨_, fun n => rfl⟩
      have hgsucc : ∀ n, g (n + 1) = g n + (b (n + 1) + 1) := by
        intro n
        rw [hg, hg, Finset.sum_range_succ]
      have hgb : ∀ n, b n < g n := by
        intro n
        have h1 : b n + 1 ≤ g n := by
          rw [hg]
          exact Finset.single_le_sum (f := fun k => b k + 1) (fun _ _ => Nat.zero_le _)
            (Finset.self_mem_range_succ n)
        omega
      have hgmono : StrictMono g := strictMono_nat_of_lt_succ (fun n => by rw [hgsucc]; omega)
      have hgn : ∀ n, n < g n := by
        intro n
        induction n with
        | zero => have := hgb 0; omega
        | succ n ih => rw [hgsucc]; have := hgb (n + 1); omega
      obtain ⟨G, hG0, hGs⟩ : ∃ G : ℕ → ℕ, G 0 = 0 ∧ ∀ k, G (k + 1) = g (G k) :=
        ⟨fun k => Nat.rec (motive := fun _ => ℕ) 0 (fun _ a => g a) k, rfl, fun k => rfl⟩
      have hGmono : StrictMono G := strictMono_nat_of_lt_succ (fun k => by rw [hGs]; exact hgn _)
      have hGid : ∀ k, k ≤ G k := fun k => hGmono.id_le k
      obtain ⟨J, hJ⟩ : ∃ J : ℕ → Set ℕ, ∀ k, J k = Set.Ico (G k) (G (k + 1)) := ⟨_, fun k => rfl⟩
      have hJmem : ∀ k p, p ∈ J k ↔ G k ≤ p ∧ p < G (k + 1) := fun k p => by
        rw [hJ, Set.mem_Ico]
      have hJcov : ∀ p, ∃ k, p ∈ J k := by
        intro p
        obtain ⟨j, hjp, hjmin⟩ := find_first (P := fun j => p < G j)
          ⟨p + 1, lt_of_lt_of_le (Nat.lt_succ_self p) (hGid (p + 1))⟩
        cases j with
        | zero =>
          rw [hG0] at hjp
          exact absurd hjp (Nat.not_lt_zero p)
        | succ k =>
          exact ⟨k, (hJmem k p).2 ⟨not_lt.1 (hjmin k (Nat.lt_succ_self k)), hjp⟩⟩
      have hJuniq : ∀ p a b, p ∈ J a → p ∈ J b → a = b := by
        intro p a b ha hb'
        by_contra hne
        rw [hJmem] at ha hb'
        rcases lt_or_gt_of_ne hne with h | h
        · have := hGmono.monotone (show a + 1 ≤ b by omega)
          omega
        · have := hGmono.monotone (show b + 1 ≤ a by omega)
          omega
      have hJdisj : ∀ m n, m ≠ n → J m ∩ J n = ∅ := by
        intro m n hmn
        ext p
        simp only [Set.mem_inter_iff, Set.mem_empty_iff_false, iff_false, not_and]
        intro hm hn
        rw [hJmem] at hm hn
        rcases lt_or_gt_of_ne hmn with h | h
        · have := hGmono.monotone (show m + 1 ≤ n by omega)
          omega
        · have := hGmono.monotone (show n + 1 ≤ m by omega)
          omega
      have hJP : IsIndexedPartition J :=
        ⟨Set.eq_univ_of_forall fun p => Set.mem_iUnion.2 (hJcov p), hJdisj⟩
      rcases hB J hJP with ⟨i, hi, -⟩ | ⟨z, hzU, hz⟩
      · exact absurd hi (finite_not_mem hU (by rw [hJ]; exact Set.finite_Ico _ _))
      · have hpar : ∃ r : ℕ, {p | ∀ a, p ∈ J a → a % 2 = r} ∈ (U : Filter ℕ) := by
          have huniv : ({p | ∀ a, p ∈ J a → a % 2 = 0} ∪ {p | ∀ a, p ∈ J a → a % 2 = 1} : Set ℕ)
              ∈ (U : Filter ℕ) := by
            have heq : ({p | ∀ a, p ∈ J a → a % 2 = 0} ∪ {p | ∀ a, p ∈ J a → a % 2 = 1} : Set ℕ)
                = Set.univ := by
              apply Set.eq_univ_of_forall
              intro p
              obtain ⟨a, ha⟩ := hJcov p
              by_cases h : a % 2 = 0
              · exact Or.inl (fun b hb => by rw [hJuniq p b a hb ha]; exact h)
              · exact Or.inr (fun b hb => by rw [hJuniq p b a hb ha]; omega)
            rw [heq]
            exact Filter.univ_mem
          rcases Ultrafilter.union_mem_iff.1 huniv with h | h
          · exact ⟨0, h⟩
          · exact ⟨1, h⟩
        obtain ⟨r, hr⟩ := hpar
        obtain ⟨S, hSdef⟩ : ∃ S : Set ℕ,
            S = z ∩ x ∩ y 0 ∩ {p | ∀ a, p ∈ J a → a % 2 = r} := ⟨_, rfl⟩
        have hSU : S ∈ (U : Filter ℕ) := by
          rw [hSdef]
          exact Filter.inter_mem (Filter.inter_mem (Filter.inter_mem hzU hxU) (hyU 0)) hr
        have hSmem : ∀ p ∈ S, p ∈ z ∧ p ∈ x ∧ p ∈ y 0 ∧ ∀ a, p ∈ J a → a % 2 = r := by
          intro p hp
          rw [hSdef] at hp
          exact ⟨hp.1.1.1, hp.1.1.2, hp.1.2, hp.2⟩
        have hSinf : S.Infinite := inf_of_mem hU hSU
        have gap : ∀ p ∈ S, ∀ q ∈ S, p < q → g p < q := by
          intro p hp q hq hpq
          obtain ⟨hpz, hpx, hpy, hpr⟩ := hSmem p hp
          obtain ⟨hqz, hqx, hqy, hqr⟩ := hSmem q hq
          obtain ⟨a, ha⟩ := hJcov p
          obtain ⟨b, hb⟩ := hJcov q
          have hab : a ≠ b := by
            rintro rfl
            have heq := hz a ⟨hpz, ha⟩ ⟨hqz, hb⟩
            exact absurd heq (ne_of_lt hpq)
          have hA : a % 2 = r := hpr a ha
          have hB' : b % 2 = r := hqr b hb
          rw [hJmem] at ha hb
          rcases lt_or_gt_of_ne hab with h | h
          · have h2 : a + 2 ≤ b := by omega
            have hGb : G (a + 2) ≤ G b := hGmono.monotone h2
            have hGa : G (a + 2) = g (G (a + 1)) := hGs (a + 1)
            have hgp : g p < g (G (a + 1)) := hgmono ha.2
            omega
          · have := hGmono.monotone (show b + 1 ≤ a by omega)
            omega
        have hxy : ∀ m p, p ∈ x → g m ≤ p → p ∈ y m := by
          intro m p hpx hgp
          by_contra hpn
          have h1 := hb m p hpx hpn
          have h2 := hgb m
          omega
        have hmemS : ∀ k, incEnum S k ∈ S := fun k => by
          have hk : incEnum S k ∈ Set.range (incEnum S) := ⟨k, rfl⟩
          rwa [range_incEnum hSinf] at hk
        refine ⟨incEnum S, ?_, (hSmem _ (hmemS 0)).2.2.1, fun n => ?_⟩
        · rw [range_incEnum hSinf]
          exact hSU
        · have hlt : incEnum S n < incEnum S (n + 1) := strictMono_incEnum hSinf (Nat.lt_succ_self n)
          have hgap := gap _ (hmemS n) _ (hmemS (n + 1)) hlt
          have hx' := (hSmem _ (hmemS (n + 1))).2.1
          exact hxy _ _ hx' (le_of_lt hgap)

/-! ### Happy families from partitions -/

private lemma happy_of_partition {U : Ultrafilter ℕ} (hU : IsFreeUltrafilter U)
    (hB : ∀ u : ℕ → Set ℕ, IsIndexedPartition u →
      ((∃! i, u i ∈ (U : Filter ℕ)) ∨ ∃ x ∈ (U : Filter ℕ), ∀ i, (x ∩ u i).Subsingleton)) :
    IsHappyFamily (U : Filter ℕ).sets := by
  classical
  refine ⟨⟨(U : Filter ℕ), hU, ?_⟩, ?_⟩
  · ext x
    show x ∈ (U : Filter ℕ) ↔ xᶜ ∉ (U : Filter ℕ)
    exact ⟨fun hx hc => Ultrafilter.compl_mem_iff_notMem.1 hc hx,
      fun hnc => by_contra fun hx => hnc (Ultrafilter.compl_mem_iff_notMem.2 hx)⟩
  · intro F _hFinf hsub
    have hFU : ∀ s, F s ∈ (U : Filter ℕ) := fun s =>
      hsub (F s) (Filter.GenerateSets.basic (Set.mem_range_self s))
    obtain ⟨Z, hZ⟩ : ∃ Z : ℕ → Set ℕ, ∀ m, Z m = ⋂ s ∈ (Finset.range (m + 1)).powerset, F s :=
      ⟨_, fun m => rfl⟩
    have hZU : ∀ m, Z m ∈ (U : Filter ℕ) := fun m => by
      rw [hZ]
      exact (Filter.biInter_finset_mem _).2 (fun s _ => hFU s)
    have hZF : ∀ m s, bar s ≤ m → Z m ⊆ F s := by
      intro m s hs p hp
      rw [hZ] at hp
      refine Set.mem_iInter₂.1 hp s (Finset.mem_powerset.2 ?_)
      intro a ha
      have h1 : a ≤ bar s := Finset.le_sup (f := id) ha
      exact Finset.mem_range.2 (by omega)
    have hZmono : ∀ m, Z (m + 1) ⊆ Z m := by
      intro m p hp
      rw [hZ] at hp ⊢
      refine Set.mem_iInter₂.2 fun s hs => Set.mem_iInter₂.1 hp s (Finset.mem_powerset.2 ?_)
      exact Finset.Subset.trans (Finset.mem_powerset.1 hs)
        (fun a ha => Finset.mem_range.2 (by have := Finset.mem_range.1 ha; omega))
    obtain ⟨y, hy⟩ : ∃ y : ℕ → Set ℕ, ∀ m, y m = Z m ∩ Set.Ioi m := ⟨_, fun m => rfl⟩
    have hyU : ∀ m, y m ∈ (U : Filter ℕ) := fun m => by
      rw [hy]
      exact Filter.inter_mem (hZU m) (Ioi_mem hU m)
    have hdec : Antitone y := antitone_nat_of_succ_le fun m => by
      rw [hy, hy]
      exact Set.inter_subset_inter (hZmono m) (Set.Ioi_subset_Ioi (Nat.le_succ m))
    obtain ⟨f, hfU, -, hfs⟩ := selection_of_partition hU hB hyU hdec
    have hfy : ∀ n, f n < f (n + 1) := fun n => by
      have hm := hfs n
      rw [hy] at hm
      exact hm.2
    have hfmono : StrictMono f := strictMono_nat_of_lt_succ hfy
    refine ⟨Set.range f ∩ F ∅, Filter.inter_mem hfU (hFU ∅), ?_⟩
    unfold Diagonalises
    refine ⟨Set.inter_subset_right, fun s hs p hp => ?_⟩
    obtain ⟨k, hk⟩ := hs.1
    obtain ⟨⟨⟨j, rfl⟩, -⟩, hpI⟩ := hp
    have hlt : bar s < f j := by
      have h2 := hpI
      rw [Set.mem_Iio, not_lt] at h2
      omega
    have hkj : k < j := hfmono.lt_iff_lt.1 (by rw [hk]; exact hlt)
    obtain ⟨i, rfl⟩ : ∃ i, j = i + 1 := ⟨j - 1, by omega⟩
    have hle : bar s ≤ f i := by
      have h3 := hfmono.monotone (show k ≤ i by omega)
      rw [hk] at h3
      exact h3
    have hmem := hfs i
    rw [hy] at hmem
    exact hZF (f i) s hle hmem.1

/-- Halbeisen 11.6. For a free ultrafilter `U` on `ω`, the following are equivalent: `U` is a Ramsey
ultrafilter; for every infinite indexed partition of `ω`, either exactly one piece lies in `U`, or some set in
`U` meets each piece in at most one point; and `U` is a happy family. -/
theorem ramsey_iff_partition_iff_happy (U : Ultrafilter ℕ) (hU : IsFreeUltrafilter U) :
    List.TFAE
      [ IsRamseyUltrafilter U,
        ∀ u : ℕ → Set ℕ, IsIndexedPartition u →
          ((∃! i, u i ∈ (U : Filter ℕ)) ∨ ∃ x ∈ (U : Filter ℕ), ∀ i, (x ∩ u i).Subsingleton),
        IsHappyFamily (U : Filter ℕ).sets ] := by
  tfae_have 1 → 2 := fun hR => partition_of_ramsey hU hR
  tfae_have 2 → 3 := fun hB => happy_of_partition hU hB
  tfae_have 3 → 1 := fun hC => ramsey_of_happy hU hC
  tfae_finish

end Halbeisen
